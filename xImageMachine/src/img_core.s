# xImageMachine | Windows x64
# Image loading, codecs, thumbnails, frame handling, export and clipboard.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "img_core.s"

# ximg_is_supported_file(path)
    .def ximg_is_supported_file; .scl 2; .type 32; .endef
    .text
    .globl ximg_is_supported_file
    .p2align 2
ximg_is_supported_file:
    .seh_proc ximg_is_supported_file
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB0_10
    .byte 0x66,0x83,0x39,0x00                  # cmp word ptr [rcx], 0
    je .LBB0_10
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB0_10
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x66,0x83,0x38,0x00                  # cmp word ptr [rax], 0
    je .LBB0_10
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x8d,0x1d ; .long g_supported_exts-.-4 # lea rbx, [rip + g_supported_exts]
    .p2align 4
.LBB0_5:  # inner loop
    .byte 0x48,0x8b,0x14,0x1f                  # mov rdx, qword ptr [rdi + rbx]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc0                       # sete al
    je .LBB0_11
    .byte 0x48,0x81,0xff,0x80,0x01,0x00,0x00   # cmp rdi, 384
    .byte 0x48,0x8d,0x7f,0x08                  # lea rdi, [rdi + 8]
    jne .LBB0_5
    jmp .LBB0_11
.LBB0_10:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB0_11:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xfile_stage(path, tmp)
    .def xfile_stage; .scl 2; .type 32; .endef
    .globl xfile_stage
    .p2align 2
xfile_stage:
    .seh_proc xfile_stage
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x81,0xec,0x38,0x02,0x00,0x00   # sub rsp, 568
    .seh_stackalloc 568
    .seh_endprologue
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x30,0x02,0x00,0x00 # mov qword ptr [rsp + 560], rax
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x4c,0x8d,0x44,0x24,0x28             # lea r8, [rsp + 40]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_GetFullPathNameW-.-4 # call qword ptr [rip + __imp_GetFullPathNameW]
    .byte 0x05,0xfc,0xfe,0xff,0xff             # add eax, -260
    .byte 0x3d,0xfd,0xfe,0xff,0xff             # cmp eax, -259
    jb .LBB1_6
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB1_5
    .byte 0x48,0x8d,0x15 ; .long W_xim_aa8bef9c-.-4 # lea rdx, [rip + W_xim_aa8bef9c]
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xff,0x15 ; .long __imp_GetTempFileNameW-.-4 # call qword ptr [rip + __imp_GetTempFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB1_6
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB1_6
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
.LBB1_5:
    .byte 0x31,0xff                            # xor edi, edi
.LBB1_6:
    .byte 0x48,0x8b,0x84,0x24,0x30,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB1_8
    .byte 0x48,0x89,0xf8                       # mov rax, rdi
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x38,0x02,0x00,0x00   # add rsp, 568
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB1_8:
    .byte 0x48,0x8b,0x8c,0x24,0x30,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xfile_finish(f, tmp, path, ok, replace)
    .def xfile_finish; .scl 2; .type 32; .endef
    .globl xfile_finish
    .p2align 2
xfile_finish:
    .seh_proc xfile_finish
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
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB2_8
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x45,0x84,0xc9                       # test r9b, r9b
    je .LBB2_4
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0xe8 ; .long ferror-.-4              # call ferror
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB2_4
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long fflush-.-4              # call fflush
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB2_5
.LBB2_4:
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB2_7:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
.LBB2_8:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB2_9:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB2_5:
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0xe8 ; .long _fileno-.-4             # call _fileno
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xe8 ; .long _commit-.-4             # call _commit
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x09,0xe8                            # or eax, ebp
    jne .LBB2_7
    .byte 0x44,0x0f,0xb6,0x44,0x24,0x70        # movzx r8d, byte ptr [rsp + 112]
    .byte 0x41,0x83,0xc8,0x08                  # or r8d, 8
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_MoveFileExW-.-4 # call qword ptr [rip + __imp_MoveFileExW]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x85,0xc9                            # test ecx, ecx
    jne .LBB2_9
    jmp .LBB2_7
    .seh_endproc

# ximg_get_frame_count(path)
    .def ximg_get_frame_count; .scl 2; .type 32; .endef
    .globl ximg_get_frame_count
    .p2align 2
ximg_get_frame_count:
    .seh_proc ximg_get_frame_count
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0xe8 ; .long read_frame_count-.-4    # call read_frame_count
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x0f,0x4c,0xc1                       # cmovl eax, ecx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# read_frame_count(path)
    .def read_frame_count; .scl 3; .type 32; .endef
    .p2align 2
read_frame_count:
    .seh_proc read_frame_count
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
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0x4c,0x8d,0x74,0x24,0x38             # lea r14, [rsp + 56]
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x48,0x8d,0x0d ; .long CLSID_WICImagingFactory2-.-4 # lea rcx, [rip + CLSID_WICImagingFactory2]
    .byte 0x4c,0x8d,0x0d ; .long IID_IWICImagingFactory-.-4 # lea r9, [rip + IID_IWICImagingFactory]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x98,0xc0                       # sets al
    .byte 0x48,0x8b,0x74,0x24,0x38             # mov rsi, qword ptr [rsp + 56]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB4_6
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x34,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 0
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x00,0x00,0x00,0x80        # mov r9d, -2147483648
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB4_5
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x54,0x24,0x34             # lea rdx, [rsp + 52]
    .byte 0xff,0x50,0x60                       # call qword ptr [rax + 96]
    .byte 0x85,0xc0                            # test eax, eax
    jns .LBB4_4
    .byte 0xc7,0x44,0x24,0x34,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 0
.LBB4_4:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB4_5:
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    .byte 0x8b,0x5c,0x24,0x34                  # mov ebx, dword ptr [rsp + 52]
.LBB4_6:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB4_8
    .byte 0x89,0xd8                            # mov eax, ebx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB4_8:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# ximg_get_dimensions(path, out_w, out_h)
    .def ximg_get_dimensions; .scl 2; .type 32; .endef
    .globl ximg_get_dimensions
    .p2align 2
ximg_get_dimensions:
    .seh_proc ximg_get_dimensions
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
    .byte 0xb8,0x78,0x00,0x01,0x00             # mov eax, 65656
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 65656
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x70,0x00,0x01,0x00 # mov qword ptr [rsp + 65648], rax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB5_2
    .byte 0xc7,0x02,0x00,0x00,0x00,0x00        # mov dword ptr [rdx], 0
.LBB5_2:
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB5_4
    .byte 0x41,0xc7,0x00,0x00,0x00,0x00,0x00   # mov dword ptr [r8], 0
.LBB5_4:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB5_23
    .byte 0x66,0x83,0x3e,0x00                  # cmp word ptr [rsi], 0
    je .LBB5_23
    .byte 0x49,0x89,0xd7                       # mov r15, rdx
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_45
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8d,0x15 ; .long W_jpg_9ba26105-.-4 # lea rdx, [rip + W_jpg_9ba26105]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_25
    .byte 0x48,0x8d,0x15 ; .long W_jpeg_06becdd4-.-4 # lea rdx, [rip + W_jpeg_06becdd4]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_25
    .byte 0x48,0x8d,0x15 ; .long W_jpe_37b75d8c-.-4 # lea rdx, [rip + W_jpe_37b75d8c]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_25
    .byte 0x48,0x8d,0x15 ; .long W_jfif_da44865f-.-4 # lea rdx, [rip + W_jfif_da44865f]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_25
    .byte 0x48,0x8d,0x15 ; .long W_png_b6f8b36b-.-4 # lea rdx, [rip + W_png_b6f8b36b]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_41
    .byte 0x48,0x8d,0x15 ; .long W_bmp_b86a91ef-.-4 # lea rdx, [rip + W_bmp_b86a91ef]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_37
    .byte 0x48,0x8d,0x15 ; .long W_dib_b59f5c3e-.-4 # lea rdx, [rip + W_dib_b59f5c3e]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_37
    .byte 0x48,0x8d,0x15 ; .long W_tga_5a65b486-.-4 # lea rdx, [rip + W_tga_5a65b486]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_61
    .byte 0x48,0x8d,0x15 ; .long W_psd_63d3e47d-.-4 # lea rdx, [rip + W_psd_63d3e47d]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_17
    .byte 0x48,0x8d,0x15 ; .long W_psb_9f2cb2e3-.-4 # lea rdx, [rip + W_psb_9f2cb2e3]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB5_45
.LBB5_17:
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 3
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x00,0x00,0x80             # mov edx, -2147483648
    .byte 0x41,0xb8,0x07,0x00,0x00,0x00        # mov r8d, 7
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB5_56
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 72], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x54,0x24,0x70             # lea rdx, [rsp + 112]
    .byte 0x4c,0x8d,0x4c,0x24,0x48             # lea r9, [rsp + 72]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb8,0x1a,0x00,0x00,0x00        # mov r8d, 26
    .byte 0xff,0x15 ; .long __imp_ReadFile-.-4 # call qword ptr [rip + __imp_ReadFile]
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x81,0x7c,0x24,0x70,0x38,0x42,0x50,0x53 # cmp dword ptr [rsp + 112], 1397768760
    jne .LBB5_56
    .byte 0x85,0xdb                            # test ebx, ebx
    je .LBB5_56
    .byte 0x83,0x7c,0x24,0x48,0x1a             # cmp dword ptr [rsp + 72], 26
    jne .LBB5_56
    .byte 0x0f,0xb7,0x54,0x24,0x74             # movzx edx, word ptr [rsp + 116]
    .byte 0x66,0xc1,0xc2,0x08                  # rol dx, 8
    .byte 0x8b,0x44,0x24,0x7e                  # mov eax, dword ptr [rsp + 126]
    .byte 0x0f,0xc8                            # bswap eax
    .byte 0x8b,0x8c,0x24,0x82,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 130]
    .byte 0x0f,0xc9                            # bswap ecx
    .byte 0x83,0xc2,0xfd                       # add edx, -3
    .byte 0x66,0x83,0xfa,0xfe                  # cmp dx, -2
    .byte 0x0f,0x92,0xc2                       # setb dl
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0x0f,0x9e,0xc0                  # setle r8b
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x41,0x0f,0x9e,0xc1                  # setle r9b
    .byte 0x45,0x08,0xc1                       # or r9b, r8b
    .byte 0x41,0x08,0xd1                       # or r9b, dl
    je .LBB5_68
.LBB5_23:
    .byte 0x31,0xff                            # xor edi, edi
    jmp .LBB5_56
.LBB5_25:
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x00,0x00,0x80             # mov edx, -2147483648
    .byte 0x41,0xb8,0x07,0x00,0x00,0x00        # mov r8d, 7
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB5_45
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 72], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x54,0x24,0x70             # lea rdx, [rsp + 112]
    .byte 0x4c,0x8d,0x4c,0x24,0x48             # lea r9, [rsp + 72]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb8,0x00,0x00,0x01,0x00        # mov r8d, 65536
    .byte 0xff,0x15 ; .long __imp_ReadFile-.-4 # call qword ptr [rip + __imp_ReadFile]
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x85,0xdb                            # test ebx, ebx
    je .LBB5_28
    .byte 0x8b,0x5c,0x24,0x48                  # mov ebx, dword ptr [rsp + 72]
.LBB5_28:
    .byte 0x83,0xfb,0x11                       # cmp ebx, 17
    jb .LBB5_45
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0x48,0x8d,0x4c,0x24,0x70             # lea rcx, [rsp + 112]
    .byte 0x4c,0x8d,0x44,0x24,0x48             # lea r8, [rsp + 72]
    .byte 0xe8 ; .long fast_jpeg_inspect_buf-.-4 # call fast_jpeg_inspect_buf
    .byte 0x84,0xc0                            # test al, al
    je .LBB5_45
    .byte 0x80,0x7c,0x24,0x68,0x00             # cmp byte ptr [rsp + 104], 0
    je .LBB5_45
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB5_33
    .byte 0x8b,0x44,0x24,0x48                  # mov eax, dword ptr [rsp + 72]
    .byte 0x41,0x89,0x07                       # mov dword ptr [r15], eax
.LBB5_33:
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB5_36
    .byte 0x8b,0x44,0x24,0x4c                  # mov eax, dword ptr [rsp + 76]
.LBB5_35:
    .byte 0x41,0x89,0x06                       # mov dword ptr [r14], eax
.LBB5_36:
    .byte 0x40,0xb7,0x01                       # mov dil, 1
    jmp .LBB5_56
.LBB5_37:
    .byte 0x48,0x8d,0x54,0x24,0x70             # lea rdx, [rsp + 112]
    .byte 0x41,0xb8,0x1a,0x00,0x00,0x00        # mov r8d, 26
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long read_file_head-.-4      # call read_file_head
    .byte 0x83,0xf8,0x1a                       # cmp eax, 26
    jne .LBB5_45
    .byte 0x80,0x7c,0x24,0x70,0x42             # cmp byte ptr [rsp + 112], 66
    jne .LBB5_45
    .byte 0x80,0x7c,0x24,0x71,0x4d             # cmp byte ptr [rsp + 113], 77
    jne .LBB5_45
    .byte 0x8b,0x8c,0x24,0x82,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 130]
    .byte 0x8b,0x94,0x24,0x86,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 134]
    .byte 0x89,0xd0                            # mov eax, edx
    .byte 0xf7,0xd8                            # neg eax
    .byte 0x0f,0x48,0xc2                       # cmovs eax, edx
    jmp .LBB5_44
.LBB5_41:
    .byte 0x48,0x8d,0x54,0x24,0x70             # lea rdx, [rsp + 112]
    .byte 0x41,0xb8,0x18,0x00,0x00,0x00        # mov r8d, 24
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long read_file_head-.-4      # call read_file_head
    .byte 0x66,0x0f,0x70,0x44,0x24,0x70,0xec   # pshufd xmm0, xmmword ptr [rsp + 112], 236
    .byte 0x66,0x48,0x0f,0x7e,0xc1             # movq rcx, xmm0
    .byte 0x48,0xba,0x89,0x50,0x4e,0x47,0x49,0x48,0x44,0x52 # movabs rdx, 5927942489092542601
    .byte 0x48,0x39,0xd1                       # cmp rcx, rdx
    jne .LBB5_45
    .byte 0x83,0xf8,0x18                       # cmp eax, 24
    jne .LBB5_45
    .byte 0x8b,0x8c,0x24,0x80,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 128]
    .byte 0x8b,0x84,0x24,0x84,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 132]
    .byte 0x0f,0xc9                            # bswap ecx
    .byte 0x0f,0xc8                            # bswap eax
.LBB5_44:
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x0f,0x9e,0xc2                       # setle dl
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x41,0x0f,0x9e,0xc0                  # setle r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    je .LBB5_58
.LBB5_45:
    .byte 0x48,0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 112], 0
    .byte 0x4c,0x8d,0x64,0x24,0x70             # lea r12, [rsp + 112]
    .byte 0x4c,0x89,0x64,0x24,0x20             # mov qword ptr [rsp + 32], r12
    .byte 0x48,0x8d,0x0d ; .long CLSID_WICImagingFactory2-.-4 # lea rcx, [rip + CLSID_WICImagingFactory2]
    .byte 0x4c,0x8d,0x0d ; .long IID_IWICImagingFactory-.-4 # lea r9, [rip + IID_IWICImagingFactory]
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x98,0xc0                       # sets al
    .byte 0x48,0x8b,0x5c,0x24,0x70             # mov rbx, qword ptr [rsp + 112]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB5_56
    .byte 0x48,0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 112], 0
    .byte 0x48,0x8b,0x03                       # mov rax, qword ptr [rbx]
    .byte 0x4c,0x89,0x64,0x24,0x28             # mov qword ptr [rsp + 40], r12
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x00,0x00,0x00,0x80        # mov r9d, -2147483648
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB5_55
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x4c,0x8d,0x44,0x24,0x48             # lea r8, [rsp + 72]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x50,0x68                       # call qword ptr [rax + 104]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB5_54
    .byte 0xc7,0x44,0x24,0x44,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 68], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x54,0x24,0x44             # lea rdx, [rsp + 68]
    .byte 0x4c,0x8d,0x44,0x24,0x40             # lea r8, [rsp + 64]
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x99,0xc2                       # setns dl
    .byte 0x8b,0x4c,0x24,0x44                  # mov ecx, dword ptr [rsp + 68]
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x8b,0x44,0x24,0x40                  # mov eax, dword ptr [rsp + 64]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x40,0x0f,0x95,0xc7                  # setne dil
    .byte 0x44,0x20,0xc7                       # and dil, r8b
    .byte 0x40,0x20,0xd7                       # and dil, dl
    .byte 0x40,0x80,0xff,0x01                  # cmp dil, 1
    jne .LBB5_53
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB5_51
    .byte 0x41,0x89,0x0f                       # mov dword ptr [r15], ecx
.LBB5_51:
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB5_53
    .byte 0x41,0x89,0x06                       # mov dword ptr [r14], eax
.LBB5_53:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB5_54:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB5_55:
    .byte 0x48,0x8b,0x03                       # mov rax, qword ptr [rbx]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB5_56:
    .byte 0x48,0x8b,0x84,0x24,0x70,0x00,0x01,0x00 # mov rax, qword ptr [rsp + 65648]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB5_72
    .byte 0x89,0xf8                            # mov eax, edi
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x78,0x00,0x01,0x00   # add rsp, 65656
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB5_58:
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB5_60
    .byte 0x41,0x89,0x0f                       # mov dword ptr [r15], ecx
.LBB5_60:
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    jne .LBB5_35
    jmp .LBB5_36
.LBB5_61:
    .byte 0x48,0x8d,0x54,0x24,0x70             # lea rdx, [rsp + 112]
    .byte 0x41,0xb8,0x12,0x00,0x00,0x00        # mov r8d, 18
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long read_file_head-.-4      # call read_file_head
    .byte 0x83,0xf8,0x12                       # cmp eax, 18
    jne .LBB5_45
    .byte 0x0f,0xb7,0x4c,0x24,0x7c             # movzx ecx, word ptr [rsp + 124]
    .byte 0x85,0xc9                            # test ecx, ecx
    je .LBB5_45
    .byte 0x0f,0xb7,0x44,0x24,0x7e             # movzx eax, word ptr [rsp + 126]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB5_45
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB5_66
    .byte 0x41,0x89,0x0f                       # mov dword ptr [r15], ecx
.LBB5_66:
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB5_36
    .byte 0x0f,0xb7,0xc0                       # movzx eax, ax
    jmp .LBB5_35
.LBB5_68:
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB5_70
    .byte 0x41,0x89,0x0f                       # mov dword ptr [r15], ecx
.LBB5_70:
    .byte 0x40,0xb7,0x01                       # mov dil, 1
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB5_56
    .byte 0x41,0x89,0x06                       # mov dword ptr [r14], eax
    jmp .LBB5_56
.LBB5_72:
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x00,0x01,0x00 # mov rcx, qword ptr [rsp + 65648]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# read_file_head(path, buf, max_bytes)
    .def read_file_head; .scl 3; .type 32; .endef
    .p2align 2
read_file_head:
    .seh_proc read_file_head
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
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 3
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0xba,0x00,0x00,0x00,0x80             # mov edx, -2147483648
    .byte 0x41,0xb8,0x07,0x00,0x00,0x00        # mov r8d, 7
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB6_2
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0xc7,0x44,0x24,0x3c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 60], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x3c             # lea r9, [rsp + 60]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xf0                       # mov r8d, esi
    .byte 0xff,0x15 ; .long __imp_ReadFile-.-4 # call qword ptr [rip + __imp_ReadFile]
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x85,0xdb                            # test ebx, ebx
    .byte 0x0f,0x45,0x5c,0x24,0x3c             # cmovne ebx, dword ptr [rsp + 60]
.LBB6_2:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB6_4
    .byte 0x48,0x89,0xd8                       # mov rax, rbx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB6_4:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fast_jpeg_inspect_buf(buf, len, out)
    .def fast_jpeg_inspect_buf; .scl 3; .type 32; .endef
    .p2align 2
fast_jpeg_inspect_buf:
    .seh_proc fast_jpeg_inspect_buf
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
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x41,0x0f,0x11,0x00                  # movups xmmword ptr [r8], xmm0
    .byte 0x41,0x0f,0x11,0x40,0x10             # movups xmmword ptr [r8 + 16], xmm0
    .byte 0x49,0xc7,0x40,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [r8 + 32], 0
    .byte 0x41,0xc7,0x40,0x08,0x01,0x00,0x00,0x00 # mov dword ptr [r8 + 8], 1
    .byte 0x48,0x83,0xfa,0x10                  # cmp rdx, 16
    jb .LBB7_82
    .byte 0x80,0x39,0xff                       # cmp byte ptr [rcx], -1
    jne .LBB7_82
    .byte 0x80,0x79,0x01,0xd8                  # cmp byte ptr [rcx + 1], -40
    jne .LBB7_82
    .byte 0x4c,0x8d,0x49,0x14                  # lea r9, [rcx + 20]
    .byte 0x41,0xbb,0x02,0x00,0x00,0x00        # mov r11d, 2
    .byte 0x41,0xba,0x45,0x78,0x69,0x66        # mov r10d, 1718188101
.LBB7_6:  # loop
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x42,0x80,0x3c,0x19,0xff             # cmp byte ptr [rcx + r11], -1
    jne .LBB7_83
    .byte 0x49,0x39,0xd3                       # cmp r11, rdx
    jae .LBB7_83
    .byte 0x4f,0x8d,0x34,0x19                  # lea r14, [r9 + r11]
    .p2align 4
.LBB7_9:                                .byte 0x42,0x0f,0xb6,0x1c,0x19             # movzx ebx, byte ptr [rcx + r11]
    .byte 0x80,0xfb,0xff                       # cmp bl, -1
    jne .LBB7_11
    .byte 0x49,0xff,0xc3                       # inc r11
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x49,0x39,0xd3                       # cmp r11, rdx
    jne .LBB7_9
    jmp .LBB7_82
.LBB7_11:
    .byte 0x8d,0x43,0x27                       # lea eax, [rbx + 39]
    .byte 0x3c,0x02                            # cmp al, 2
    jb .LBB7_82
    .byte 0x49,0x8d,0x7b,0x01                  # lea rdi, [r11 + 1]
    .byte 0x89,0xd8                            # mov eax, ebx
    .byte 0x24,0xf8                            # and al, -8
    .byte 0x3c,0xd0                            # cmp al, -48
    jne .LBB7_14
    .byte 0x48,0x89,0xfe                       # mov rsi, rdi
    jmp .LBB7_29
.LBB7_14:
    .byte 0x49,0x8d,0x43,0x03                  # lea rax, [r11 + 3]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    ja .LBB7_82
    .byte 0x42,0x0f,0xb7,0x44,0x19,0x01        # movzx eax, word ptr [rcx + r11 + 1]
    .byte 0x66,0xc1,0xc0,0x08                  # rol ax, 8
    .byte 0x66,0x83,0xf8,0x02                  # cmp ax, 2
    jb .LBB7_82
    .byte 0x0f,0xb7,0xc0                       # movzx eax, ax
    .byte 0x48,0x8d,0x34,0x38                  # lea rsi, [rax + rdi]
    .byte 0x48,0x39,0xd6                       # cmp rsi, rdx
    ja .LBB7_82
    .byte 0x80,0xfb,0xe1                       # cmp bl, -31
    jne .LBB7_25
    .byte 0x83,0xf8,0x0f                       # cmp eax, 15
    jb .LBB7_25
    .byte 0x48,0x01,0xcf                       # add rdi, rcx
    .byte 0x8b,0x5f,0x02                       # mov ebx, dword ptr [rdi + 2]
    .byte 0x44,0x31,0xd3                       # xor ebx, r10d
    .byte 0x0f,0xb7,0x6f,0x06                  # movzx ebp, word ptr [rdi + 6]
    .byte 0x09,0xdd                            # or ebp, ebx
    jne .LBB7_29
    .byte 0x48,0x83,0xf8,0x10                  # cmp rax, 16
    jb .LBB7_29
    .byte 0x4c,0x8d,0x6f,0x08                  # lea r13, [rdi + 8]
    .byte 0x48,0x83,0xc0,0xf8                  # add rax, -8
    .byte 0x41,0x0f,0xb6,0x5d,0x00             # movzx ebx, byte ptr [r13]
    .byte 0x80,0xfb,0x49                       # cmp bl, 73
    jne .LBB7_30
    .byte 0x80,0x7f,0x09,0x49                  # cmp byte ptr [rdi + 9], 73
    jne .LBB7_29
    .byte 0x44,0x8b,0x67,0x0c                  # mov r12d, dword ptr [rdi + 12]
    .byte 0x45,0x8d,0x7c,0x24,0x02             # lea r15d, [r12 + 2]
    .byte 0x4c,0x39,0xf8                       # cmp rax, r15
    jb .LBB7_29
    .byte 0x4c,0x89,0x6c,0x24,0x10             # mov qword ptr [rsp + 16], r13
    .byte 0x43,0x0f,0xb7,0x6c,0x25,0x00        # movzx ebp, word ptr [r13 + r12]
    jmp .LBB7_34
.LBB7_25:
    .byte 0x89,0xdf                            # mov edi, ebx
    .byte 0x40,0x80,0xe7,0xfc                  # and dil, -4
    .byte 0x40,0x80,0xff,0xc0                  # cmp dil, -64
    je .LBB7_28
    .byte 0x0f,0xb6,0xfb                       # movzx edi, bl
    .byte 0x81,0xc7,0x3b,0xff,0xff,0xff        # add edi, -197
    .byte 0x83,0xff,0x06                       # cmp edi, 6
    ja .LBB7_44
    .byte 0x83,0xff,0x03                       # cmp edi, 3
    je .LBB7_44
.LBB7_28:
    .byte 0x83,0xf8,0x07                       # cmp eax, 7
    jae .LBB7_88
.LBB7_29:
    .byte 0x48,0x8d,0x7e,0x04                  # lea rdi, [rsi + 4]
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x49,0x89,0xf3                       # mov r11, rsi
    .byte 0x48,0x39,0xd7                       # cmp rdi, rdx
    jbe .LBB7_6
    jmp .LBB7_83
.LBB7_30:
    .byte 0x80,0xfb,0x4d                       # cmp bl, 77
    jne .LBB7_29
    .byte 0x80,0x7f,0x09,0x4d                  # cmp byte ptr [rdi + 9], 77
    jne .LBB7_29
    .byte 0x8b,0x7f,0x0c                       # mov edi, dword ptr [rdi + 12]
    .byte 0x0f,0xcf                            # bswap edi
    .byte 0x44,0x8d,0x7f,0x02                  # lea r15d, [rdi + 2]
    .byte 0x4c,0x39,0xf8                       # cmp rax, r15
    jb .LBB7_29
    .byte 0x41,0x89,0xfc                       # mov r12d, edi
    .byte 0x4c,0x89,0x6c,0x24,0x10             # mov qword ptr [rsp + 16], r13
    .byte 0x43,0x0f,0xb7,0x6c,0x25,0x00        # movzx ebp, word ptr [r13 + r12]
    .byte 0x66,0xc1,0xc5,0x08                  # rol bp, 8
.LBB7_34:
    .byte 0x66,0x85,0xed                       # test bp, bp
    je .LBB7_46
    .byte 0x49,0x8d,0x7f,0x0c                  # lea rdi, [r15 + 12]
    .byte 0x4d,0x01,0xe6                       # add r14, r12
    .byte 0x41,0x89,0xec                       # mov r12d, ebp
    jmp .LBB7_38
.LBB7_36:
    .byte 0x45,0x0f,0xb7,0xed                  # movzx r13d, r13w
    .byte 0x45,0x89,0x68,0x08                  # mov dword ptr [r8 + 8], r13d
.LBB7_37:
    .byte 0x48,0x83,0xc7,0x0c                  # add rdi, 12
    .byte 0x49,0x83,0xc6,0x0c                  # add r14, 12
    .byte 0x66,0x41,0xff,0xcc                  # dec r12w
    je .LBB7_46
.LBB7_38:                               .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    ja .LBB7_46
    .byte 0x80,0xfb,0x49                       # cmp bl, 73
    jne .LBB7_42
    .byte 0x66,0x41,0x81,0x7e,0xf7,0x12,0x01   # cmp word ptr [r14 - 9], 274
    jne .LBB7_37
    .byte 0x45,0x0f,0xb7,0x6e,0xff             # movzx r13d, word ptr [r14 - 1]
    jmp .LBB7_36
.LBB7_42:
    .byte 0x45,0x0f,0xb7,0x6e,0xf7             # movzx r13d, word ptr [r14 - 9]
    .byte 0x66,0x41,0xc1,0xc5,0x08             # rol r13w, 8
    .byte 0x45,0x0f,0xb7,0xed                  # movzx r13d, r13w
    .byte 0x41,0x81,0xfd,0x12,0x01,0x00,0x00   # cmp r13d, 274
    jne .LBB7_37
    .byte 0x45,0x0f,0xb7,0x6e,0xff             # movzx r13d, word ptr [r14 - 1]
    .byte 0x66,0x41,0xc1,0xc5,0x08             # rol r13w, 8
    jmp .LBB7_36
.LBB7_44:
    .byte 0x80,0xc3,0x33                       # add bl, 51
    .byte 0x80,0xfb,0x02                       # cmp bl, 2
    ja .LBB7_29
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    jbe .LBB7_29
    jmp .LBB7_88
.LBB7_46:
    .byte 0x0f,0xb7,0xfd                       # movzx edi, bp
    .byte 0x48,0x8d,0x3c,0x7f                  # lea rdi, [rdi + 2*rdi]
    .byte 0x49,0x8d,0x3c,0xbf                  # lea rdi, [r15 + 4*rdi]
    .byte 0x4c,0x8d,0x77,0x04                  # lea r14, [rdi + 4]
    .byte 0x49,0x39,0xc6                       # cmp r14, rax
    ja .LBB7_29
    .byte 0x80,0xfb,0x49                       # cmp bl, 73
    jne .LBB7_49
    .byte 0x4c,0x8b,0x64,0x24,0x10             # mov r12, qword ptr [rsp + 16]
    .byte 0x41,0x8b,0x3c,0x3c                  # mov edi, dword ptr [r12 + rdi]
    jmp .LBB7_50
.LBB7_49:
    .byte 0x4c,0x8b,0x64,0x24,0x10             # mov r12, qword ptr [rsp + 16]
    .byte 0x41,0x8b,0x3c,0x3c                  # mov edi, dword ptr [r12 + rdi]
    .byte 0x0f,0xcf                            # bswap edi
.LBB7_50:
    .byte 0x85,0xff                            # test edi, edi
    je .LBB7_29
    .byte 0x44,0x8d,0x77,0x02                  # lea r14d, [rdi + 2]
    .byte 0x4c,0x39,0xf0                       # cmp rax, r14
    jb .LBB7_29
    .byte 0x41,0x89,0xff                       # mov r15d, edi
    .byte 0x80,0xfb,0x49                       # cmp bl, 73
    .byte 0x4c,0x89,0x64,0x24,0x10             # mov qword ptr [rsp + 16], r12
    jne .LBB7_54
    .byte 0x47,0x0f,0xb7,0x2c,0x3c             # movzx r13d, word ptr [r12 + r15]
    jmp .LBB7_55
.LBB7_54:
    .byte 0x47,0x0f,0xb7,0x2c,0x3c             # movzx r13d, word ptr [r12 + r15]
    .byte 0x66,0x41,0xc1,0xc5,0x08             # rol r13w, 8
.LBB7_55:
    .byte 0x66,0x45,0x85,0xed                  # test r13w, r13w
    je .LBB7_29
    .byte 0x49,0x83,0xc6,0x0c                  # add r14, 12
    .byte 0x49,0x01,0xcf                       # add r15, rcx
    .byte 0xc7,0x44,0x24,0x0c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 12], 0
    .byte 0x48,0xc7,0x44,0x24,0x18,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 24], 0
    jmp .LBB7_59
.LBB7_57:
    .byte 0x8b,0x3c,0x24                       # mov edi, dword ptr [rsp]
    # kill: def $edi killed $edi def $rdi
    .byte 0x48,0x89,0x7c,0x24,0x18             # mov qword ptr [rsp + 24], rdi
.LBB7_58:
    .byte 0x49,0x83,0xc6,0x0c                  # add r14, 12
    .byte 0x49,0x83,0xc7,0x0c                  # add r15, 12
    .byte 0x66,0x41,0xff,0xcd                  # dec r13w
    je .LBB7_76
.LBB7_59:                               .byte 0x49,0x39,0xc6                       # cmp r14, rax
    ja .LBB7_76
    .byte 0x80,0xfb,0x49                       # cmp bl, 73
    jne .LBB7_63
    .byte 0x43,0x0f,0xb7,0x6c,0x1f,0x0b        # movzx ebp, word ptr [r15 + r11 + 11]
    .byte 0x66,0x43,0x83,0x7c,0x1f,0x0d,0x03   # cmp word ptr [r15 + r11 + 13], 3
    jne .LBB7_65
    .byte 0x47,0x0f,0xb7,0x64,0x1f,0x13        # movzx r12d, word ptr [r15 + r11 + 19]
    .byte 0x44,0x89,0xe7                       # mov edi, r12d
    .byte 0xc1,0xef,0x08                       # shr edi, 8
    .byte 0x44,0x89,0x64,0x24,0x08             # mov dword ptr [rsp + 8], r12d
    .byte 0x45,0x0f,0xb7,0xe4                  # movzx r12d, r12w
    .byte 0x44,0x89,0x24,0x24                  # mov dword ptr [rsp], r12d
    jmp .LBB7_68
.LBB7_63:
    .byte 0x66,0x44,0x89,0x6c,0x24,0x06        # mov word ptr [rsp + 6], r13w
    .byte 0x43,0x0f,0xb7,0x7c,0x1f,0x0b        # movzx edi, word ptr [r15 + r11 + 11]
    .byte 0x66,0xc1,0xc7,0x08                  # rol di, 8
    .byte 0x66,0x89,0x7c,0x24,0x04             # mov word ptr [rsp + 4], di
    .byte 0x43,0x0f,0xb7,0x6c,0x1f,0x0d        # movzx ebp, word ptr [r15 + r11 + 13]
    .byte 0x66,0xc1,0xc5,0x08                  # rol bp, 8
    .byte 0x43,0x0f,0xb6,0x7c,0x1f,0x13        # movzx edi, byte ptr [r15 + r11 + 19]
    .byte 0x89,0x7c,0x24,0x08                  # mov dword ptr [rsp + 8], edi
    .byte 0x44,0x0f,0xb6,0xe7                  # movzx r12d, dil
    .byte 0x43,0x0f,0xb6,0x7c,0x1f,0x14        # movzx edi, byte ptr [r15 + r11 + 20]
    .byte 0x44,0x0f,0xb6,0xef                  # movzx r13d, dil
    .byte 0x66,0x83,0xfd,0x03                  # cmp bp, 3
    jne .LBB7_66
    .byte 0x41,0x0f,0xb7,0xfc                  # movzx edi, r12w
    .byte 0xc1,0xe7,0x08                       # shl edi, 8
    .byte 0x41,0x0f,0xb7,0xed                  # movzx ebp, r13w
    .byte 0x09,0xfd                            # or ebp, edi
    .byte 0x0f,0xb7,0xfd                       # movzx edi, bp
    .byte 0x89,0x3c,0x24                       # mov dword ptr [rsp], edi
    .byte 0x44,0x89,0xef                       # mov edi, r13d
    # kill: def $r12b killed $r12b killed $r12d def $r12d
    .byte 0x44,0x89,0x64,0x24,0x08             # mov dword ptr [rsp + 8], r12d
    jmp .LBB7_67
.LBB7_65:
    .byte 0x47,0x8b,0x64,0x1f,0x13             # mov r12d, dword ptr [r15 + r11 + 19]
    .byte 0x44,0x89,0xe7                       # mov edi, r12d
    .byte 0xc1,0xef,0x08                       # shr edi, 8
    .byte 0x44,0x89,0x64,0x24,0x08             # mov dword ptr [rsp + 8], r12d
    .byte 0x44,0x89,0x24,0x24                  # mov dword ptr [rsp], r12d
    jmp .LBB7_68
.LBB7_66:
    .byte 0x41,0xc1,0xe4,0x18                  # shl r12d, 24
    .byte 0x41,0xc1,0xe5,0x10                  # shl r13d, 16
    .byte 0x45,0x09,0xe5                       # or r13d, r12d
    .byte 0x43,0x0f,0xb6,0x6c,0x1f,0x15        # movzx ebp, byte ptr [r15 + r11 + 21]
    .byte 0xc1,0xe5,0x08                       # shl ebp, 8
    .byte 0x44,0x09,0xed                       # or ebp, r13d
    .byte 0x47,0x0f,0xb6,0x64,0x1f,0x16        # movzx r12d, byte ptr [r15 + r11 + 22]
    .byte 0x41,0x09,0xec                       # or r12d, ebp
    .byte 0x44,0x89,0x24,0x24                  # mov dword ptr [rsp], r12d
.LBB7_67:
    .byte 0x44,0x0f,0xb7,0x6c,0x24,0x06        # movzx r13d, word ptr [rsp + 6]
    .byte 0x0f,0xb7,0x6c,0x24,0x04             # movzx ebp, word ptr [rsp + 4]
.LBB7_68:
    .byte 0x44,0x0f,0xb7,0xe5                  # movzx r12d, bp
    .byte 0x41,0x81,0xfc,0x12,0x01,0x00,0x00   # cmp r12d, 274
    je .LBB7_72
    .byte 0x41,0x81,0xfc,0x01,0x02,0x00,0x00   # cmp r12d, 513
    je .LBB7_57
    .byte 0x41,0x81,0xfc,0x02,0x02,0x00,0x00   # cmp r12d, 514
    jne .LBB7_58
    .byte 0x8b,0x3c,0x24                       # mov edi, dword ptr [rsp]
    .byte 0x89,0x7c,0x24,0x0c                  # mov dword ptr [rsp + 12], edi
    jmp .LBB7_58
.LBB7_72:
    .byte 0x80,0xfb,0x49                       # cmp bl, 73
    jne .LBB7_74
    .byte 0x43,0x0f,0xb7,0x7c,0x1f,0x13        # movzx edi, word ptr [r15 + r11 + 19]
    jmp .LBB7_75
.LBB7_74:
    .byte 0x0f,0xb6,0x6c,0x24,0x08             # movzx ebp, byte ptr [rsp + 8]
    .byte 0xc1,0xe5,0x08                       # shl ebp, 8
    .byte 0x40,0x0f,0xb6,0xff                  # movzx edi, dil
    .byte 0x09,0xef                            # or edi, ebp
.LBB7_75:
    .byte 0x0f,0xb7,0xff                       # movzx edi, di
    .byte 0x41,0x89,0x78,0x0c                  # mov dword ptr [r8 + 12], edi
    jmp .LBB7_58
.LBB7_76:
    .byte 0x83,0x7c,0x24,0x18,0x00             # cmp dword ptr [rsp + 24], 0
    .byte 0x0f,0x95,0xc3                       # setne bl
    .byte 0x83,0x7c,0x24,0x0c,0x41             # cmp dword ptr [rsp + 12], 65
    .byte 0x40,0x0f,0x93,0xc7                  # setae dil
    .byte 0x40,0x84,0xfb                       # test bl, dil
    je .LBB7_29
    .byte 0x8b,0x7c,0x24,0x18                  # mov edi, dword ptr [rsp + 24]
    .byte 0x8b,0x5c,0x24,0x0c                  # mov ebx, dword ptr [rsp + 12]
    .byte 0x4c,0x8d,0x34,0x3b                  # lea r14, [rbx + rdi]
    .byte 0x49,0x39,0xc6                       # cmp r14, rax
    ja .LBB7_29
    .byte 0x48,0x8b,0x44,0x24,0x10             # mov rax, qword ptr [rsp + 16]
    .byte 0x80,0x3c,0x38,0xff                  # cmp byte ptr [rax + rdi], -1
    jne .LBB7_29
    .byte 0x4c,0x8b,0x74,0x24,0x18             # mov r14, qword ptr [rsp + 24]
    .byte 0x41,0xff,0xc6                       # inc r14d
    .byte 0x48,0x8b,0x44,0x24,0x10             # mov rax, qword ptr [rsp + 16]
    .byte 0x42,0x80,0x3c,0x30,0xd8             # cmp byte ptr [rax + r14], -40
    jne .LBB7_29
    .byte 0x49,0x8d,0x04,0x3b                  # lea rax, [r11 + rdi]
    .byte 0x48,0x83,0xc0,0x09                  # add rax, 9
    .byte 0x49,0x89,0x40,0x10                  # mov qword ptr [r8 + 16], rax
    .byte 0x49,0x89,0x58,0x18                  # mov qword ptr [r8 + 24], rbx
    jmp .LBB7_29
.LBB7_82:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB7_83:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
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
.LBB7_88:
    .byte 0x42,0x0f,0xb7,0x44,0x19,0x04        # movzx eax, word ptr [rcx + r11 + 4]
    .byte 0x66,0xc1,0xc0,0x08                  # rol ax, 8
    .byte 0x0f,0xb7,0xc0                       # movzx eax, ax
    .byte 0x41,0x89,0x40,0x04                  # mov dword ptr [r8 + 4], eax
    .byte 0x42,0x0f,0xb7,0x4c,0x19,0x06        # movzx ecx, word ptr [rcx + r11 + 6]
    .byte 0x66,0xc1,0xc1,0x08                  # rol cx, 8
    .byte 0x0f,0xb7,0xc9                       # movzx ecx, cx
    .byte 0x41,0x89,0x08                       # mov dword ptr [r8], ecx
    .byte 0x66,0x85,0xc9                       # test cx, cx
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x66,0x85,0xc0                       # test ax, ax
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x20,0xc8                            # and al, cl
    .byte 0x41,0x88,0x40,0x20                  # mov byte ptr [r8 + 32], al
    jmp .LBB7_83
    .seh_endproc

# ximg_load(path, frame_index, auto_orient)
    .def ximg_load; .scl 2; .type 32; .endef
    .globl ximg_load
    .p2align 2
ximg_load:
    .seh_proc ximg_load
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
    .byte 0x48,0x81,0xec,0x28,0x01,0x00,0x00   # sub rsp, 296
    .seh_stackalloc 296
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x20,0x01,0x00,0x00 # mov qword ptr [rsp + 288], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB8_19
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x66,0x83,0x39,0x00                  # cmp word ptr [rcx], 0
    je .LBB8_19
    .byte 0x41,0x89,0xd6                       # mov r14d, edx
    .byte 0x44,0x89,0xc5                       # mov ebp, r8d
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_7
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8d,0x15 ; .long W_tga_5a65b486-.-4 # lea rdx, [rip + W_tga_5a65b486]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_22
    .byte 0x48,0x8d,0x15 ; .long W_pcx_d54ed8c1-.-4 # lea rdx, [rip + W_pcx_d54ed8c1]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_39
    .byte 0x48,0x8d,0x15 ; .long W_psd_63d3e47d-.-4 # lea rdx, [rip + W_psd_63d3e47d]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_37
    .byte 0x48,0x8d,0x15 ; .long W_psb_9f2cb2e3-.-4 # lea rdx, [rip + W_psb_9f2cb2e3]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_37
.LBB8_7:
    .byte 0x48,0xc7,0x84,0x24,0xa0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 160], 0
    .byte 0x48,0x8d,0xb4,0x24,0xa0,0x00,0x00,0x00 # lea rsi, [rsp + 160]
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x48,0x8d,0x0d ; .long CLSID_WICImagingFactory2-.-4 # lea rcx, [rip + CLSID_WICImagingFactory2]
    .byte 0x4c,0x8d,0x0d ; .long IID_IWICImagingFactory-.-4 # lea r9, [rip + IID_IWICImagingFactory]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x98,0xc0                       # sets al
    .byte 0x48,0x8b,0x9c,0x24,0xa0,0x00,0x00,0x00 # mov rbx, qword ptr [rsp + 160]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB8_20
    .byte 0x48,0xc7,0x84,0x24,0xa0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 160], 0
    .byte 0x48,0x8b,0x03                       # mov rax, qword ptr [rbx]
    .byte 0x48,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], rsi
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x00,0x00,0x00,0x80        # mov r9d, -2147483648
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB8_13
    .byte 0xc7,0x84,0x24,0x9c,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 156], 0
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 160]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x94,0x24,0x9c,0x00,0x00,0x00 # lea rdx, [rsp + 156]
    .byte 0xff,0x50,0x60                       # call qword ptr [rax + 96]
    .byte 0x8b,0x84,0x24,0x9c,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 156]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_12
    .byte 0x45,0x85,0xf6                       # test r14d, r14d
    .byte 0xba,0x00,0x00,0x00,0x00             # mov edx, 0
    .byte 0x41,0x0f,0x4f,0xd6                  # cmovg edx, r14d
    .byte 0x41,0x39,0xc6                       # cmp r14d, eax
    .byte 0x41,0x0f,0x43,0xd7                  # cmovae edx, r15d
    .byte 0x48,0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 144], 0
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 160]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x4c,0x8d,0x84,0x24,0x90,0x00,0x00,0x00 # lea r8, [rsp + 144]
    .byte 0xff,0x50,0x68                       # call qword ptr [rax + 104]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB8_12
    .byte 0x48,0x8b,0x94,0x24,0x90,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 144]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long decode_wic_frame-.-4    # call decode_wic_frame
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB8_12:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 160]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB8_13:
    .byte 0x48,0x8b,0x03                       # mov rax, qword ptr [rbx]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    je .LBB8_61
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB8_61
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long xmeta_is_jpeg-.-4       # call xmeta_is_jpeg
    .byte 0x84,0xc0                            # test al, al
    je .LBB8_20
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long read_jpeg_exif_orientation-.-4 # call read_jpeg_exif_orientation
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    jb .LBB8_20
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0xe8 ; .long apply_exif_orientation-.-4 # call apply_exif_orientation
    jmp .LBB8_67
.LBB8_22:
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_19
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x00,0x00,0x00 # lea rcx, [rsp + 160]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x12,0x00,0x00,0x00        # mov r8d, 18
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x48,0x83,0xf8,0x12                  # cmp rax, 18
    jne .LBB8_69
    .byte 0x0f,0xb7,0x9c,0x24,0xac,0x00,0x00,0x00 # movzx ebx, word ptr [rsp + 172]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x85,0xdb                            # test ebx, ebx
    je .LBB8_70
    .byte 0x0f,0xb7,0x84,0x24,0xae,0x00,0x00,0x00 # movzx eax, word ptr [rsp + 174]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB8_70
    .byte 0x0f,0xb6,0x94,0x24,0xa0,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 160]
    .byte 0x0f,0xb6,0xb4,0x24,0xa2,0x00,0x00,0x00 # movzx esi, byte ptr [rsp + 162]
    .byte 0x0f,0xb6,0x8c,0x24,0xb1,0x00,0x00,0x00 # movzx ecx, byte ptr [rsp + 177]
    .byte 0x88,0x4c,0x24,0x58                  # mov byte ptr [rsp + 88], cl
    .byte 0x44,0x0f,0xb6,0xb4,0x24,0xb0,0x00,0x00,0x00 # movzx r14d, byte ptr [rsp + 176]
    .byte 0x41,0x83,0xfe,0x20                  # cmp r14d, 32
    je .LBB8_28
    .byte 0x41,0x83,0xfe,0x18                  # cmp r14d, 24
    jne .LBB8_69
.LBB8_28:
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0x80,0xe1,0xf7                       # and cl, -9
    .byte 0x80,0xf9,0x02                       # cmp cl, 2
    jne .LBB8_69
    .byte 0x44,0x0f,0xb7,0xe8                  # movzx r13d, ax
    .byte 0x85,0xd2                            # test edx, edx
    je .LBB8_31
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xe8 ; .long fseek-.-4               # call fseek
.LBB8_31:
    .byte 0x89,0xd9                            # mov ecx, ebx
    .byte 0x44,0x89,0xea                       # mov edx, r13d
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_69
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x44,0x89,0xf0                       # mov eax, r14d
    .byte 0xc1,0xe8,0x03                       # shr eax, 3
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x44,0x89,0xed                       # mov ebp, r13d
    .byte 0x0f,0xaf,0xeb                       # imul ebp, ebx
    .byte 0x40,0x80,0xfe,0x02                  # cmp sil, 2
    jne .LBB8_79
    .byte 0x4c,0x89,0x74,0x24,0x48             # mov qword ptr [rsp + 72], r14
    .byte 0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rsp + 144], -16777216
    .byte 0x85,0xed                            # test ebp, ebp
    jle .LBB8_70
    .byte 0x44,0x0f,0xb6,0x74,0x24,0x50        # movzx r14d, byte ptr [rsp + 80]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
.LBB8_35:  # inner loop
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x00,0x00,0x00 # lea rcx, [rsp + 144]
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x4c,0x39,0xf0                       # cmp rax, r14
    jne .LBB8_70
    .byte 0x44,0x89,0xe0                       # mov eax, r12d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xf7,0xf3                            # div ebx
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xf7,0xd1                            # not ecx
    .byte 0x44,0x01,0xe9                       # add ecx, r13d
    .byte 0xf6,0x44,0x24,0x58,0x20             # test byte ptr [rsp + 88], 32
    .byte 0x0f,0x45,0xc8                       # cmovne ecx, eax
    .byte 0x0f,0xaf,0xcb                       # imul ecx, ebx
    .byte 0x01,0xf1                            # add ecx, esi
    .byte 0xc1,0xe1,0x02                       # shl ecx, 2
    .byte 0x80,0x7c,0x24,0x48,0x20             # cmp byte ptr [rsp + 72], 32
    .byte 0x49,0x8b,0x47,0x10                  # mov rax, qword ptr [r15 + 16]
    .byte 0x48,0x63,0xc9                       # movsxd rcx, ecx
    .byte 0x0f,0xb6,0x94,0x24,0x90,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 144]
    .byte 0x88,0x14,0x08                       # mov byte ptr [rax + rcx], dl
    .byte 0x0f,0xb6,0x94,0x24,0x91,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 145]
    .byte 0x88,0x54,0x08,0x01                  # mov byte ptr [rax + rcx + 1], dl
    .byte 0x0f,0xb6,0x94,0x24,0x92,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 146]
    .byte 0x88,0x54,0x08,0x02                  # mov byte ptr [rax + rcx + 2], dl
    .byte 0x0f,0xb6,0x94,0x24,0x93,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 147]
    .byte 0x41,0xb8,0xff,0x00,0x00,0x00        # mov r8d, 255
    .byte 0x41,0x0f,0x45,0xd0                  # cmovne edx, r8d
    .byte 0x88,0x54,0x08,0x03                  # mov byte ptr [rax + rcx + 3], dl
    .byte 0xff,0xc6                            # inc esi
    .byte 0x39,0xde                            # cmp esi, ebx
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    .byte 0x0f,0x44,0xf0                       # cmove esi, eax
    .byte 0x41,0xff,0xc4                       # inc r12d
    .byte 0x44,0x39,0xe5                       # cmp ebp, r12d
    jne .LBB8_35
    jmp .LBB8_70
.LBB8_37:
    .byte 0x48,0x8b,0x84,0x24,0x20,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 288]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB8_97
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x28,0x01,0x00,0x00   # add rsp, 296
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xe9 ; .long load_psd_native-.-4     # jmp load_psd_native
.LBB8_39:
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_19
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x00,0x00,0x00 # lea rcx, [rsp + 160]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x80,0x00,0x00,0x00        # mov r8d, 128
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x3d,0x80,0x00,0x00,0x00        # cmp rax, 128
    jne .LBB8_77
    .byte 0x80,0xbc,0x24,0xa0,0x00,0x00,0x00,0x0a # cmp byte ptr [rsp + 160], 10
    jne .LBB8_77
    .byte 0x0f,0xb7,0x8c,0x24,0xa4,0x00,0x00,0x00 # movzx ecx, word ptr [rsp + 164]
    .byte 0x0f,0xb7,0x84,0x24,0xa6,0x00,0x00,0x00 # movzx eax, word ptr [rsp + 166]
    .byte 0x0f,0xb7,0xac,0x24,0xa8,0x00,0x00,0x00 # movzx ebp, word ptr [rsp + 168]
    .byte 0x44,0x0f,0xb7,0xa4,0x24,0xaa,0x00,0x00,0x00 # movzx r12d, word ptr [rsp + 170]
    .byte 0x41,0x29,0xc4                       # sub r12d, eax
    .byte 0x89,0x6c,0x24,0x50                  # mov dword ptr [rsp + 80], ebp
    .byte 0x89,0x4c,0x24,0x48                  # mov dword ptr [rsp + 72], ecx
    .byte 0x29,0xcd                            # sub ebp, ecx
    .byte 0x0f,0xb7,0xb4,0x24,0xe2,0x00,0x00,0x00 # movzx esi, word ptr [rsp + 226]
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x44,0x09,0xe0                       # or eax, r12d
    .byte 0x0f,0x99,0xc0                       # setns al
    .byte 0x80,0xbc,0x24,0xe1,0x00,0x00,0x00,0x03 # cmp byte ptr [rsp + 225], 3
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x39,0xf5                            # cmp ebp, esi
    .byte 0x0f,0x9c,0xc0                       # setl al
    .byte 0x20,0xc8                            # and al, cl
    .byte 0x3c,0x01                            # cmp al, 1
    jne .LBB8_75
    .byte 0x41,0x89,0xf6                       # mov r14d, esi
    .byte 0x41,0x8d,0x54,0x24,0x01             # lea edx, [r12 + 1]
    .byte 0xff,0xc5                            # inc ebp
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4b,0x8d,0x1c,0x76                  # lea rbx, [r14 + 2*r14]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB8_74
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_74
    .byte 0x4c,0x89,0xa4,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], r12
    .byte 0x01,0xf6                            # add esi, esi
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x4a,0x8d,0x14,0x30                  # lea rdx, [rax + r14]
    .byte 0x48,0x89,0x94,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rdx
    .byte 0x48,0x8d,0x14,0x30                  # lea rdx, [rax + rsi]
    .byte 0x48,0x89,0x54,0x24,0x78             # mov qword ptr [rsp + 120], rdx
    .byte 0x48,0x89,0x4c,0x24,0x70             # mov qword ptr [rsp + 112], rcx
    # kill: def $ecx killed $ecx killed $rcx def $rcx
    .byte 0x81,0xe1,0xfe,0xff,0xff,0x7f        # and ecx, 2147483646
    .byte 0x48,0x89,0x4c,0x24,0x68             # mov qword ptr [rsp + 104], rcx
    .byte 0x48,0x8d,0x48,0x01                  # lea rcx, [rax + 1]
    .byte 0x48,0x89,0x4c,0x24,0x60             # mov qword ptr [rsp + 96], rcx
    .byte 0x4e,0x8d,0x24,0x30                  # lea r12, [rax + r14]
    .byte 0x49,0xff,0xc4                       # inc r12
    .byte 0x48,0x01,0xc6                       # add rsi, rax
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], r15
    jmp .LBB8_49
.LBB8_19:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB8_20:
    .byte 0x48,0x8b,0x84,0x24,0x20,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 288]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB8_97
    .byte 0x4c,0x89,0xf8                       # mov rax, r15
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x28,0x01,0x00,0x00   # add rsp, 296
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
.LBB8_46:
    .byte 0x31,0xd2                            # xor edx, edx
.LBB8_47:
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x0f,0xb6,0x4c,0x15,0x00             # movzx ecx, byte ptr [rbp + rdx]
    .byte 0x88,0x4c,0x90,0x02                  # mov byte ptr [rax + 4*rdx + 2], cl
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x0f,0xb6,0x0c,0x11                  # movzx ecx, byte ptr [rcx + rdx]
    .byte 0x88,0x4c,0x90,0x01                  # mov byte ptr [rax + 4*rdx + 1], cl
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x0f,0xb6,0x0c,0x11                  # movzx ecx, byte ptr [rcx + rdx]
    .byte 0x88,0x0c,0x90                       # mov byte ptr [rax + 4*rdx], cl
    .byte 0xc6,0x44,0x90,0x03,0xff             # mov byte ptr [rax + 4*rdx + 3], -1
.LBB8_48:
    .byte 0x44,0x3b,0xb4,0x24,0x88,0x00,0x00,0x00 # cmp r14d, dword ptr [rsp + 136]
    .byte 0x41,0x8d,0x46,0x01                  # lea eax, [r14 + 1]
    .byte 0x89,0xc1                            # mov ecx, eax
    je .LBB8_76
.LBB8_49:  # loop
    .byte 0x48,0x89,0x4c,0x24,0x58             # mov qword ptr [rsp + 88], rcx
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB8_52
    .p2align 4
.LBB8_50:
    .byte 0x49,0x63,0xc6                       # movsxd rax, r14d
    .byte 0x41,0xff,0xc6                       # inc r14d
    .byte 0x44,0x88,0x7c,0x05,0x00             # mov byte ptr [rbp + rax], r15b
.LBB8_51:
    .byte 0x41,0x39,0xde                       # cmp r14d, ebx
    jge .LBB8_57
.LBB8_52:                               .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long fgetc-.-4               # call fgetc
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB8_57
    .byte 0x41,0x89,0xc7                       # mov r15d, eax
    .byte 0xf7,0xd0                            # not eax
    .byte 0xa8,0xc0                            # test al, -64
    jne .LBB8_50
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long fgetc-.-4               # call fgetc
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB8_57
    .byte 0x41,0x83,0xe7,0x3f                  # and r15d, 63
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x41,0x39,0xde                       # cmp r14d, ebx
    .byte 0x0f,0x9d,0xc2                       # setge dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB8_51
    .byte 0x49,0x63,0xfe                       # movsxd rdi, r14d
    .byte 0x48,0x8d,0x0c,0x2f                  # lea rcx, [rdi + rbp]
    .byte 0x45,0x89,0xf0                       # mov r8d, r14d
    .byte 0x41,0xf7,0xd0                       # not r8d
    .byte 0x41,0x01,0xd8                       # add r8d, ebx
    .byte 0x41,0xff,0xcf                       # dec r15d
    .byte 0x45,0x39,0xf8                       # cmp r8d, r15d
    .byte 0x45,0x0f,0x43,0xc7                  # cmovae r8d, r15d
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0xf7,0xd7                       # not rdi
    .byte 0x48,0x01,0xdf                       # add rdi, rbx
    .byte 0x4c,0x39,0xff                       # cmp rdi, r15
    .byte 0x49,0x0f,0x43,0xff                  # cmovae rdi, r15
    .byte 0x41,0x01,0xfe                       # add r14d, edi
    .byte 0x41,0xff,0xc6                       # inc r14d
    jmp .LBB8_51
.LBB8_57:
    .byte 0x4c,0x8b,0x7c,0x24,0x40             # mov r15, qword ptr [rsp + 64]
    .byte 0x49,0x8b,0x47,0x10                  # mov rax, qword ptr [r15 + 16]
    .byte 0x41,0x8b,0x4f,0x08                  # mov ecx, dword ptr [r15 + 8]
    .byte 0x4c,0x8b,0x74,0x24,0x58             # mov r14, qword ptr [rsp + 88]
    .byte 0x41,0x0f,0xaf,0xce                  # imul ecx, r14d
    .byte 0x48,0x63,0xc9                       # movsxd rcx, ecx
    .byte 0x8b,0x54,0x24,0x50                  # mov edx, dword ptr [rsp + 80]
    .byte 0x66,0x3b,0x54,0x24,0x48             # cmp dx, word ptr [rsp + 72]
    je .LBB8_46
    .byte 0x4c,0x8d,0x04,0x08                  # lea r8, [rax + rcx]
    .byte 0x49,0x83,0xc0,0x07                  # add r8, 7
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x4c,0x8b,0x54,0x24,0x68             # mov r10, qword ptr [rsp + 104]
    .byte 0x4c,0x8b,0x5c,0x24,0x60             # mov r11, qword ptr [rsp + 96]
    .p2align 4
.LBB8_59:                               .byte 0x45,0x0f,0xb6,0x4c,0x13,0xff        # movzx r9d, byte ptr [r11 + rdx - 1]
    .byte 0x45,0x88,0x4c,0x90,0xfb             # mov byte ptr [r8 + 4*rdx - 5], r9b
    .byte 0x45,0x0f,0xb6,0x4c,0x14,0xff        # movzx r9d, byte ptr [r12 + rdx - 1]
    .byte 0x45,0x88,0x4c,0x90,0xfa             # mov byte ptr [r8 + 4*rdx - 6], r9b
    .byte 0x44,0x0f,0xb6,0x4c,0x16,0xff        # movzx r9d, byte ptr [rsi + rdx - 1]
    .byte 0x45,0x88,0x4c,0x90,0xf9             # mov byte ptr [r8 + 4*rdx - 7], r9b
    .byte 0x41,0xc6,0x44,0x90,0xfc,0xff        # mov byte ptr [r8 + 4*rdx - 4], -1
    .byte 0x45,0x0f,0xb6,0x0c,0x13             # movzx r9d, byte ptr [r11 + rdx]
    .byte 0x45,0x88,0x4c,0x90,0xff             # mov byte ptr [r8 + 4*rdx - 1], r9b
    .byte 0x45,0x0f,0xb6,0x0c,0x14             # movzx r9d, byte ptr [r12 + rdx]
    .byte 0x45,0x88,0x4c,0x90,0xfe             # mov byte ptr [r8 + 4*rdx - 2], r9b
    .byte 0x44,0x0f,0xb6,0x0c,0x16             # movzx r9d, byte ptr [rsi + rdx]
    .byte 0x45,0x88,0x4c,0x90,0xfd             # mov byte ptr [r8 + 4*rdx - 3], r9b
    .byte 0x41,0xc6,0x04,0x90,0xff             # mov byte ptr [r8 + 4*rdx], -1
    .byte 0x48,0x83,0xc2,0x02                  # add rdx, 2
    .byte 0x49,0x39,0xd2                       # cmp r10, rdx
    jne .LBB8_59
    .byte 0xf6,0x44,0x24,0x70,0x01             # test byte ptr [rsp + 112], 1
    jne .LBB8_47
    jmp .LBB8_48
.LBB8_61:
    .byte 0x4d,0x85,0xff                       # test r15, r15
    jne .LBB8_20
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 3
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x00,0x00,0x00,0x80             # mov edx, -2147483648
    .byte 0x41,0xb8,0x07,0x00,0x00,0x00        # mov r8d, 7
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB8_20
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 144], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x94,0x24,0x9c,0x00,0x00,0x00 # lea rdx, [rsp + 156]
    .byte 0x4c,0x8d,0x8c,0x24,0x90,0x00,0x00,0x00 # lea r9, [rsp + 144]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0xff,0x15 ; .long __imp_ReadFile-.-4 # call qword ptr [rip + __imp_ReadFile]
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x81,0xbc,0x24,0x9c,0x00,0x00,0x00,0x38,0x42,0x50,0x53 # cmp dword ptr [rsp + 156], 1397768760
    jne .LBB8_20
    .byte 0x85,0xed                            # test ebp, ebp
    je .LBB8_20
    .byte 0x83,0xbc,0x24,0x90,0x00,0x00,0x00,0x04 # cmp dword ptr [rsp + 144], 4
    jne .LBB8_20
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long load_psd_native-.-4     # call load_psd_native
.LBB8_67:
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    jmp .LBB8_20
.LBB8_69:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB8_70:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    jmp .LBB8_20
.LBB8_74:
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
.LBB8_75:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    jmp .LBB8_77
.LBB8_76:
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long free-.-4                # call free
.LBB8_77:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    jmp .LBB8_20
.LBB8_79:
    .byte 0x85,0xed                            # test ebp, ebp
    jle .LBB8_70
    .byte 0x4c,0x89,0x74,0x24,0x48             # mov qword ptr [rsp + 72], r14
    .byte 0x4c,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], r15
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    jmp .LBB8_84
.LBB8_81:
    .byte 0x41,0x89,0xed                       # mov r13d, ebp
.LBB8_82:
    .byte 0x44,0x89,0xf5                       # mov ebp, r14d
.LBB8_83:
    .byte 0x41,0x39,0xef                       # cmp r15d, ebp
    jge .LBB8_96
.LBB8_84:  # loop
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fgetc-.-4               # call fgetc
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB8_96
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0x83,0xe6,0x7f                       # and esi, 127
    .byte 0x84,0xc0                            # test al, al
    js .LBB8_91
    .byte 0x41,0x39,0xef                       # cmp r15d, ebp
    jge .LBB8_83
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
.LBB8_88:                               .byte 0x41,0x89,0xee                       # mov r14d, ebp
    .byte 0x44,0x89,0xed                       # mov ebp, r13d
    .byte 0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rsp + 144], -16777216
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x00,0x00,0x00 # lea rcx, [rsp + 144]
    .byte 0x4c,0x8b,0x6c,0x24,0x50             # mov r13, qword ptr [rsp + 80]
    .byte 0x4d,0x89,0xe8                       # mov r8, r13
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x4c,0x39,0xe8                       # cmp rax, r13
    jne .LBB8_81
    .byte 0x44,0x89,0xf8                       # mov eax, r15d
    .byte 0x99                                 # cdq
    .byte 0xf7,0xfb                            # idiv ebx
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xf7,0xd1                            # not ecx
    .byte 0x41,0x89,0xed                       # mov r13d, ebp
    .byte 0x01,0xe9                            # add ecx, ebp
    .byte 0xf6,0x44,0x24,0x58,0x20             # test byte ptr [rsp + 88], 32
    .byte 0x0f,0x45,0xc8                       # cmovne ecx, eax
    .byte 0x0f,0xaf,0xcb                       # imul ecx, ebx
    .byte 0x01,0xd1                            # add ecx, edx
    .byte 0xc1,0xe1,0x02                       # shl ecx, 2
    .byte 0x83,0x7c,0x24,0x48,0x20             # cmp dword ptr [rsp + 72], 32
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x40,0x10                  # mov rax, qword ptr [rax + 16]
    .byte 0x48,0x63,0xc9                       # movsxd rcx, ecx
    .byte 0x0f,0xb6,0x94,0x24,0x90,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 144]
    .byte 0x88,0x14,0x08                       # mov byte ptr [rax + rcx], dl
    .byte 0x0f,0xb6,0x94,0x24,0x91,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 145]
    .byte 0x88,0x54,0x08,0x01                  # mov byte ptr [rax + rcx + 1], dl
    .byte 0x0f,0xb6,0x94,0x24,0x92,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 146]
    .byte 0x88,0x54,0x08,0x02                  # mov byte ptr [rax + rcx + 2], dl
    .byte 0x0f,0xb6,0x94,0x24,0x93,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 147]
    .byte 0x41,0xb8,0xff,0x00,0x00,0x00        # mov r8d, 255
    .byte 0x41,0x0f,0x45,0xd0                  # cmovne edx, r8d
    .byte 0x88,0x54,0x08,0x03                  # mov byte ptr [rax + rcx + 3], dl
    .byte 0x41,0xff,0xc7                       # inc r15d
    .byte 0x41,0x39,0xf4                       # cmp r12d, esi
    jae .LBB8_82
    .byte 0x41,0xff,0xc4                       # inc r12d
    .byte 0x44,0x89,0xf5                       # mov ebp, r14d
    .byte 0x45,0x39,0xf7                       # cmp r15d, r14d
    jl .LBB8_88
    jmp .LBB8_83
.LBB8_91:
    .byte 0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rsp + 144], -16777216
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x00,0x00,0x00 # lea rcx, [rsp + 144]
    .byte 0x4c,0x8b,0x64,0x24,0x50             # mov r12, qword ptr [rsp + 80]
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x4c,0x39,0xe0                       # cmp rax, r12
    jne .LBB8_96
    .byte 0x41,0x39,0xef                       # cmp r15d, ebp
    jge .LBB8_83
    .byte 0x83,0x7c,0x24,0x48,0x20             # cmp dword ptr [rsp + 72], 32
    .byte 0x0f,0xb6,0x8c,0x24,0x90,0x00,0x00,0x00 # movzx ecx, byte ptr [rsp + 144]
    .byte 0x44,0x0f,0xb6,0x84,0x24,0x91,0x00,0x00,0x00 # movzx r8d, byte ptr [rsp + 145]
    .byte 0x44,0x0f,0xb6,0x8c,0x24,0x92,0x00,0x00,0x00 # movzx r9d, byte ptr [rsp + 146]
    .byte 0x44,0x0f,0xb6,0x94,0x24,0x93,0x00,0x00,0x00 # movzx r10d, byte ptr [rsp + 147]
    .byte 0xb8,0xff,0x00,0x00,0x00             # mov eax, 255
    .byte 0x44,0x0f,0x45,0xd0                  # cmovne r10d, eax
    .byte 0x45,0x31,0xdb                       # xor r11d, r11d
.LBB8_94:                               .byte 0x44,0x89,0xf8                       # mov eax, r15d
    .byte 0x99                                 # cdq
    .byte 0xf7,0xfb                            # idiv ebx
    .byte 0x41,0x89,0xc4                       # mov r12d, eax
    .byte 0x41,0xf7,0xd4                       # not r12d
    .byte 0x45,0x01,0xec                       # add r12d, r13d
    .byte 0xf6,0x44,0x24,0x58,0x20             # test byte ptr [rsp + 88], 32
    .byte 0x44,0x0f,0x45,0xe0                  # cmovne r12d, eax
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x40,0x10                  # mov rax, qword ptr [rax + 16]
    .byte 0x44,0x0f,0xaf,0xe3                  # imul r12d, ebx
    .byte 0x41,0x01,0xd4                       # add r12d, edx
    .byte 0x41,0xc1,0xe4,0x02                  # shl r12d, 2
    .byte 0x49,0x63,0xd4                       # movsxd rdx, r12d
    .byte 0x88,0x0c,0x10                       # mov byte ptr [rax + rdx], cl
    .byte 0x44,0x88,0x44,0x10,0x01             # mov byte ptr [rax + rdx + 1], r8b
    .byte 0x44,0x88,0x4c,0x10,0x02             # mov byte ptr [rax + rdx + 2], r9b
    .byte 0x44,0x88,0x54,0x10,0x03             # mov byte ptr [rax + rdx + 3], r10b
    .byte 0x41,0xff,0xc7                       # inc r15d
    .byte 0x41,0x39,0xf3                       # cmp r11d, esi
    jae .LBB8_83
    .byte 0x41,0xff,0xc3                       # inc r11d
    .byte 0x41,0x39,0xef                       # cmp r15d, ebp
    jl .LBB8_94
    jmp .LBB8_83
.LBB8_96:
    .byte 0x4c,0x8b,0x7c,0x24,0x40             # mov r15, qword ptr [rsp + 64]
    jmp .LBB8_70
.LBB8_97:
    .byte 0x48,0x8b,0x8c,0x24,0x20,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 288]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# load_psd_native(path)
    .def load_psd_native; .scl 3; .type 32; .endef
    .p2align 2
load_psd_native:
    .seh_proc load_psd_native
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
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0x41,0xb8,0x40,0x00,0x00,0x00        # mov r8d, 64
    .byte 0xe8 ; .long _wfsopen-.-4            # call _wfsopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB9_5
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xc7,0x44,0x24,0x3c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 60], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x44,0x24,0x3c             # lea r8, [rsp + 60]
    .byte 0x4c,0x8d,0x4c,0x24,0x38             # lea r9, [rsp + 56]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0xe8 ; .long xpsd_decode_fp-.-4      # call xpsd_decode_fp
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x8b,0x74,0x24,0x30             # mov rsi, qword ptr [rsp + 48]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x80,0xf3,0x01                       # xor bl, 1
    .byte 0x08,0xc3                            # or bl, al
    .byte 0x8b,0x7c,0x24,0x3c                  # mov edi, dword ptr [rsp + 60]
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x0f,0x9e,0xc0                       # setle al
    .byte 0x8b,0x6c,0x24,0x38                  # mov ebp, dword ptr [rsp + 56]
    .byte 0x85,0xed                            # test ebp, ebp
    .byte 0x0f,0x9e,0xc1                       # setle cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x08,0xd9                            # or cl, bl
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    je .LBB9_4
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0x18,0x00,0x00,0x00             # mov edx, 24
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB9_4
    .byte 0x89,0x38                            # mov dword ptr [rax], edi
    .byte 0x89,0x68,0x04                       # mov dword ptr [rax + 4], ebp
    .byte 0xc1,0xe7,0x02                       # shl edi, 2
    .byte 0x89,0x78,0x08                       # mov dword ptr [rax + 8], edi
    .byte 0x48,0x89,0x70,0x10                  # mov qword ptr [rax + 16], rsi
    jmp .LBB9_6
.LBB9_4:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long free-.-4                # call free
.LBB9_5:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB9_6:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB9_8
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB9_8:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# decode_wic_frame(factory, frame)
    .def decode_wic_frame; .scl 3; .type 32; .endef
    .p2align 2
decode_wic_frame:
    .seh_proc decode_wic_frame
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x50                  # sub rsp, 80
    .seh_stackalloc 80
    .seh_endprologue
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0xc7,0x44,0x24,0x44,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 68], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0x48,0x8b,0x02                       # mov rax, qword ptr [rdx]
    .byte 0x48,0x8d,0x54,0x24,0x44             # lea rdx, [rsp + 68]
    .byte 0x4c,0x8d,0x44,0x24,0x40             # lea r8, [rsp + 64]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB10_11
    .byte 0x83,0x7c,0x24,0x44,0x00             # cmp dword ptr [rsp + 68], 0
    je .LBB10_11
    .byte 0x83,0x7c,0x24,0x40,0x00             # cmp dword ptr [rsp + 64], 0
    je .LBB10_11
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0x48,0x8b,0x03                       # mov rax, qword ptr [rbx]
    .byte 0x48,0x8d,0x54,0x24,0x38             # lea rdx, [rsp + 56]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x50,0x50                       # call qword ptr [rax + 80]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB10_4
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x20             # movups xmmword ptr [rsp + 32], xmm0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x4c,0x8d,0x05 ; .long GUID_WICPixelFormat32bppBGRA-.-4 # lea r8, [rip + GUID_WICPixelFormat32bppBGRA]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x50,0x40                       # call qword ptr [rax + 64]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB10_10
    .byte 0x8b,0x54,0x24,0x40                  # mov edx, dword ptr [rsp + 64]
    .byte 0x8b,0x4c,0x24,0x44                  # mov ecx, dword ptr [rsp + 68]
    .byte 0xe8 ; .long ximg_create_uninit-.-4  # call ximg_create_uninit
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB10_9
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8b,0x56,0x10                  # mov rdx, qword ptr [rsi + 16]
    .byte 0x44,0x8b,0x46,0x08                  # mov r8d, dword ptr [rsi + 8]
    .byte 0x44,0x8b,0x4e,0x04                  # mov r9d, dword ptr [rsi + 4]
    .byte 0x45,0x0f,0xaf,0xc8                  # imul r9d, r8d
    .byte 0x48,0x89,0x54,0x24,0x20             # mov qword ptr [rsp + 32], rdx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x50,0x38                       # call qword ptr [rax + 56]
    .byte 0x85,0xc0                            # test eax, eax
    jns .LBB10_10
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
.LBB10_9:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB10_10:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    jmp .LBB10_11
.LBB10_4:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB10_11:
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB10_13
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x50                  # add rsp, 80
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB10_13:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# read_jpeg_exif_orientation(path)
    .def read_jpeg_exif_orientation; .scl 3; .type 32; .endef
    .p2align 2
read_jpeg_exif_orientation:
    .seh_proc read_jpeg_exif_orientation
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0xb8,0x68,0x00,0x01,0x00             # mov eax, 65640
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 65640
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x60,0x00,0x01,0x00 # mov qword ptr [rsp + 65632], rax
    .byte 0xe8 ; .long xmeta_is_jpeg-.-4       # call xmeta_is_jpeg
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x84,0xc9                            # test cl, cl
    je .LBB11_6
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x00,0x00,0x80             # mov edx, -2147483648
    .byte 0x41,0xb8,0x07,0x00,0x00,0x00        # mov r8d, 7
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x48,0x83,0xfe,0xff                  # cmp rsi, -1
    je .LBB11_6
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x54,0x24,0x60             # lea rdx, [rsp + 96]
    .byte 0x4c,0x8d,0x4c,0x24,0x38             # lea r9, [rsp + 56]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x00,0x00,0x01,0x00        # mov r8d, 65536
    .byte 0xff,0x15 ; .long __imp_ReadFile-.-4 # call qword ptr [rip + __imp_ReadFile]
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x85,0xff                            # test edi, edi
    je .LBB11_4
    .byte 0x8b,0x7c,0x24,0x38                  # mov edi, dword ptr [rsp + 56]
.LBB11_4:
    .byte 0x83,0xff,0x11                       # cmp edi, 17
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jb .LBB11_6
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x48,0x8d,0x4c,0x24,0x60             # lea rcx, [rsp + 96]
    .byte 0x4c,0x8d,0x44,0x24,0x38             # lea r8, [rsp + 56]
    .byte 0xe8 ; .long fast_jpeg_inspect_buf-.-4 # call fast_jpeg_inspect_buf
    .byte 0x8b,0x4c,0x24,0x40                  # mov ecx, dword ptr [rsp + 64]
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x0f,0x4d,0xc1                       # cmovge eax, ecx
.LBB11_6:
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x00,0x01,0x00 # mov rcx, qword ptr [rsp + 65632]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB11_8
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x68,0x00,0x01,0x00   # add rsp, 65640
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB11_8:
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x00,0x01,0x00 # mov rcx, qword ptr [rsp + 65632]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# apply_exif_orientation(img, orientation)
    .def apply_exif_orientation; .scl 3; .type 32; .endef
    .p2align 2
apply_exif_orientation:
    .seh_proc apply_exif_orientation
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    # kill: def $edx killed $edx def $rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x83,0xc2,0xfe                       # add edx, -2
    .byte 0x83,0xfa,0x06                       # cmp edx, 6
    ja .LBB12_10
    .byte 0x48,0x8d,0x05 ; .long .LJTI12_0-.-4 # lea rax, [rip + .LJTI12_0]
    .byte 0x48,0x63,0x0c,0x90                  # movsxd rcx, dword ptr [rax + 4*rdx]
    .byte 0x48,0x01,0xc1                       # add rcx, rax
    .byte 0xff,0xe1                            # jmp rcx
.LBB12_2:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xedit_flip_h-.-4        # call xedit_flip_h
    jmp .LBB12_8
.LBB12_4:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xedit_flip_v-.-4        # call xedit_flip_v
    jmp .LBB12_8
.LBB12_3:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    jmp .LBB12_7
.LBB12_5:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    jmp .LBB12_7
.LBB12_6:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
.LBB12_7:
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
.LBB12_8:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB12_10
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
.LBB12_10:
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI12_0:
    .long .LBB12_2-.LJTI12_0
    .long .LBB12_3-.LJTI12_0
    .long .LBB12_4-.LJTI12_0
    .long .LBB12_10-.LJTI12_0
    .long .LBB12_5-.LJTI12_0
    .long .LBB12_10-.LJTI12_0
    .long .LBB12_6-.LJTI12_0
    .text
    .seh_endproc

# ximg_load_animation(path, out_count)
    .def ximg_load_animation; .scl 2; .type 32; .endef
    .globl ximg_load_animation
    .p2align 2
ximg_load_animation:
    .seh_proc ximg_load_animation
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
    .byte 0x0f,0x29,0xb4,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm6
    .seh_savexmm xmm6, 144
    .seh_endprologue
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x49,0x89,0xce                       # mov r14, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rax
    .byte 0xc7,0x02,0x00,0x00,0x00,0x00        # mov dword ptr [rdx], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0x8d,0x44,0x24,0x50             # lea rax, [rsp + 80]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x0d ; .long CLSID_WICImagingFactory2-.-4 # lea rcx, [rip + CLSID_WICImagingFactory2]
    .byte 0x4c,0x8d,0x0d ; .long IID_IWICImagingFactory-.-4 # lea r9, [rip + IID_IWICImagingFactory]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x98,0xc0                       # sets al
    .byte 0x48,0x8b,0x74,0x24,0x50             # mov rsi, qword ptr [rsp + 80]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB13_21
    .byte 0x48,0xc7,0x84,0x24,0x80,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 128], 0
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x00,0x00,0x00 # lea rcx, [rsp + 128]
    .byte 0x48,0x89,0x4c,0x24,0x28             # mov qword ptr [rsp + 40], rcx
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x00,0x00,0x00,0x80        # mov r9d, -2147483648
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB13_20
    .byte 0xc7,0x44,0x24,0x7c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 124], 0
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x54,0x24,0x7c             # lea rdx, [rsp + 124]
    .byte 0xff,0x50,0x60                       # call qword ptr [rax + 96]
    .byte 0x8b,0x4c,0x24,0x7c                  # mov ecx, dword ptr [rsp + 124]
    .byte 0x8d,0x41,0xfe                       # lea eax, [rcx - 2]
    .byte 0x3d,0xf2,0x01,0x00,0x00             # cmp eax, 498
    ja .LBB13_18
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB13_18
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x48,0x8d,0x7c,0x24,0x70             # lea rdi, [rsp + 112]
    .byte 0x4c,0x8d,0x7c,0x24,0x68             # lea r15, [rsp + 104]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x4c,0x8d,0x64,0x24,0x50             # lea r12, [rsp + 80]
    .byte 0xc7,0x44,0x24,0x34,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 0
    .byte 0x48,0x89,0x74,0x24,0x48             # mov qword ptr [rsp + 72], rsi
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    jmp .LBB13_9
.LBB13_5:
    .byte 0x8b,0x54,0x24,0x34                  # mov edx, dword ptr [rsp + 52]
    .byte 0x48,0x63,0xc2                       # movsxd rax, edx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xe1,0x04                  # shl rcx, 4
    .byte 0x4c,0x89,0x2c,0x0b                  # mov qword ptr [rbx + rcx], r13
    .byte 0xbd,0x5a,0x00,0x00,0x00             # mov ebp, 90
.LBB13_6:
    .byte 0x48,0xc1,0xe0,0x04                  # shl rax, 4
    .byte 0x89,0x6c,0x03,0x08                  # mov dword ptr [rbx + rax + 8], ebp
    .byte 0xff,0xc2                            # inc edx
    .byte 0x89,0x54,0x24,0x34                  # mov dword ptr [rsp + 52], edx
.LBB13_7:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB13_8:
    .byte 0x41,0xff,0xc6                       # inc r14d
    .byte 0x44,0x3b,0x74,0x24,0x7c             # cmp r14d, dword ptr [rsp + 124]
    jae .LBB13_17
.LBB13_9:  # inner loop
    .byte 0x48,0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 112], 0
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xff,0x50,0x68                       # call qword ptr [rax + 104]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB13_8
    .byte 0x48,0x8b,0x54,0x24,0x70             # mov rdx, qword ptr [rsp + 112]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long decode_wic_frame-.-4    # call decode_wic_frame
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB13_7
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0xc7,0x44,0x24,0x68,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 104], 0
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0x50,0x40                       # call qword ptr [rax + 64]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB13_5
    .byte 0x0f,0x29,0x74,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x15 ; .long W_grctlext_Delay_82ad557f-.-4 # lea rdx, [rip + W_grctlext_Delay_82ad557f]
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0xff,0x50,0x28                       # call qword ptr [rax + 40]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB13_14
    .byte 0x48,0x89,0xfb                       # mov rbx, rdi
    .byte 0x0f,0xb7,0x7c,0x24,0x50             # movzx edi, word ptr [rsp + 80]
    .byte 0x0f,0xb7,0x6c,0x24,0x58             # movzx ebp, word ptr [rsp + 88]
    .byte 0x4c,0x89,0xfe                       # mov rsi, r15
    .byte 0x44,0x8d,0x3c,0x6d,0x00,0x00,0x00,0x00 # lea r15d, [2*rbp]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xff,0x15 ; .long __imp_PropVariantClear-.-4 # call qword ptr [rip + __imp_PropVariantClear]
    .byte 0x85,0xed                            # test ebp, ebp
    .byte 0x43,0x8d,0x2c,0xbf                  # lea ebp, [r15 + 4*r15]
    .byte 0x49,0x89,0xf7                       # mov r15, rsi
    .byte 0xb8,0x5a,0x00,0x00,0x00             # mov eax, 90
    .byte 0x0f,0x44,0xe8                       # cmove ebp, eax
    .byte 0x66,0x83,0xff,0x12                  # cmp di, 18
    .byte 0x48,0x89,0xdf                       # mov rdi, rbx
    .byte 0x48,0x8b,0x5c,0x24,0x40             # mov rbx, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x74,0x24,0x48             # mov rsi, qword ptr [rsp + 72]
    .byte 0x0f,0x45,0xe8                       # cmovne ebp, eax
    jmp .LBB13_15
.LBB13_14:
    .byte 0xbd,0x5a,0x00,0x00,0x00             # mov ebp, 90
.LBB13_15:
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    .byte 0x8b,0x54,0x24,0x34                  # mov edx, dword ptr [rsp + 52]
    .byte 0x48,0x63,0xc2                       # movsxd rax, edx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xe1,0x04                  # shl rcx, 4
    .byte 0x4c,0x89,0x2c,0x0b                  # mov qword ptr [rbx + rcx], r13
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    .byte 0xb9,0x50,0x00,0x00,0x00             # mov ecx, 80
    .byte 0x0f,0x42,0xe9                       # cmovb ebp, ecx
    jmp .LBB13_6
.LBB13_18:
    .byte 0x31,0xdb                            # xor ebx, ebx
    jmp .LBB13_19
.LBB13_17:
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x8b,0x4c,0x24,0x34                  # mov ecx, dword ptr [rsp + 52]
    .byte 0x89,0x08                            # mov dword ptr [rax], ecx
.LBB13_19:
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB13_20:
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB13_21:
    .byte 0x48,0x8b,0x84,0x24,0x88,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 136]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB13_23
    .byte 0x48,0x89,0xd8                       # mov rax, rbx
    .byte 0x0f,0x28,0xb4,0x24,0x90,0x00,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 144]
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
.LBB13_23:
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# ximg_free_animation(frames, count)
    .def ximg_free_animation; .scl 2; .type 32; .endef
    .globl ximg_free_animation
    .p2align 2
ximg_free_animation:
    .seh_proc ximg_free_animation
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB14_5
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x85,0xd2                            # test edx, edx
    jle .LBB14_4
    .byte 0x89,0xd7                            # mov edi, edx
    .byte 0x48,0xc1,0xe7,0x04                  # shl rdi, 4
    .byte 0x31,0xdb                            # xor ebx, ebx
    .p2align 4
.LBB14_3:  # inner loop
    .byte 0x48,0x8b,0x0c,0x1e                  # mov rcx, qword ptr [rsi + rbx]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x83,0xc3,0x10                  # add rbx, 16
    .byte 0x48,0x39,0xdf                       # cmp rdi, rbx
    jne .LBB14_3
.LBB14_4:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long free-.-4                # jmp free
.LBB14_5:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# ximg_encode_memory(img, ext, quality, out_size)
    .def ximg_encode_memory; .scl 2; .type 32; .endef
    .globl ximg_encode_memory
    .p2align 2
ximg_encode_memory:
    .seh_proc ximg_encode_memory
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
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    je .LBB15_2
    .byte 0x49,0xc7,0x01,0x00,0x00,0x00,0x00   # mov qword ptr [r9], 0
.LBB15_2:
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB15_7
    .byte 0x48,0x83,0x79,0x10,0x00             # cmp qword ptr [rcx + 16], 0
    je .LBB15_7
    .byte 0x49,0x89,0xce                       # mov r14, rcx
    .byte 0x4d,0x89,0xcc                       # mov r12, r9
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x44,0x89,0xc7                       # mov edi, r8d
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x48,0x8d,0x44,0x24,0x28             # lea rax, [rsp + 40]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x0d ; .long CLSID_WICImagingFactory2-.-4 # lea rcx, [rip + CLSID_WICImagingFactory2]
    .byte 0x4c,0x8d,0x0d ; .long IID_IWICImagingFactory-.-4 # lea r9, [rip + IID_IWICImagingFactory]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x98,0xc0                       # sets al
    .byte 0x4c,0x8b,0x7c,0x24,0x28             # mov r15, qword ptr [rsp + 40]
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB15_8
    .byte 0x4c,0x89,0x64,0x24,0x20             # mov qword ptr [rsp + 32], r12
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0x89,0xf9                       # mov r9d, edi
    .byte 0xe8 ; .long encode_memory_with_factory-.-4 # call encode_memory_with_factory
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x49,0x8b,0x07                       # mov rax, qword ptr [r15]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    jmp .LBB15_8
.LBB15_7:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB15_8:
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB15_10
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB15_10:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# encode_memory_with_factory(factory, img, ext, quality, out_size)
    .def encode_memory_with_factory; .scl 3; .type 32; .endef
    .globl __real@42c80000

    .section .rdata,"dr",discard,__real@42c80000
    .p2align 2, 0x0
__real@42c80000:
    .long 0x42c80000                      # float 100
    .text
    .p2align 2
encode_memory_with_factory:
    .seh_proc encode_memory_with_factory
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
    .byte 0x48,0x81,0xec,0x30,0x01,0x00,0x00   # sub rsp, 304
    .seh_stackalloc 304
    .seh_endprologue
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x4c,0x8b,0xbc,0x24,0x90,0x01,0x00,0x00 # mov r15, qword ptr [rsp + 400]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x28,0x01,0x00,0x00 # mov qword ptr [rsp + 296], rax
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB16_2
    .byte 0x49,0xc7,0x07,0x00,0x00,0x00,0x00   # mov qword ptr [r15], 0
.LBB16_2:
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB16_66
    .byte 0x48,0x83,0x7f,0x10,0x00             # cmp qword ptr [rdi + 16], 0
    je .LBB16_66
    .byte 0x44,0x89,0xcd                       # mov ebp, r9d
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x66,0x41,0x83,0x38,0x2e             # cmp word ptr [r8], 46
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x49,0x8d,0x1c,0x40                  # lea rbx, [r8 + 2*rax]
    .byte 0x48,0x8d,0x15 ; .long W_jpg_7c256e7d-.-4 # lea rdx, [rip + W_jpg_7c256e7d]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x4c,0x8d,0x35 ; .long GUID_ContainerFormatJpeg-.-4 # lea r14, [rip + GUID_ContainerFormatJpeg]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_15
    .byte 0x48,0x8d,0x15 ; .long W_jpeg_c4db5c7e-.-4 # lea rdx, [rip + W_jpeg_c4db5c7e]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_15
    .byte 0x48,0x8d,0x15 ; .long W_jpe_54a6f489-.-4 # lea rdx, [rip + W_jpe_54a6f489]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_15
    .byte 0x48,0x8d,0x15 ; .long W_jfif_67f8ebfd-.-4 # lea rdx, [rip + W_jfif_67f8ebfd]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_15
    .byte 0x48,0x8d,0x15 ; .long W_bmp_470342d9-.-4 # lea rdx, [rip + W_bmp_470342d9]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x4c,0x8d,0x35 ; .long GUID_ContainerFormatBmp-.-4 # lea r14, [rip + GUID_ContainerFormatBmp]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_15
    .byte 0x48,0x8d,0x15 ; .long W_dib_475d0818-.-4 # lea rdx, [rip + W_dib_475d0818]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_15
    .byte 0x48,0x8d,0x15 ; .long W_tif_8a9fee4c-.-4 # lea rdx, [rip + W_tif_8a9fee4c]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x4c,0x8d,0x35 ; .long GUID_ContainerFormatTiff-.-4 # lea r14, [rip + GUID_ContainerFormatTiff]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_15
    .byte 0x48,0x8d,0x15 ; .long W_tiff_1be3e661-.-4 # lea rdx, [rip + W_tiff_1be3e661]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_15
    .byte 0x48,0x8d,0x15 ; .long W_gif_931d1a56-.-4 # lea rdx, [rip + W_gif_931d1a56]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_14
    .byte 0x48,0x8d,0x15 ; .long W_png_14eb3afd-.-4 # lea rdx, [rip + W_png_14eb3afd]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x8d,0x05 ; .long GUID_ContainerFormatPng-.-4 # lea rax, [rip + GUID_ContainerFormatPng]
    .byte 0x4c,0x0f,0x44,0xf0                  # cmove r14, rax
    jmp .LBB16_15
.LBB16_14:
    .byte 0x4c,0x8d,0x35 ; .long GUID_ContainerFormatGif-.-4 # lea r14, [rip + GUID_ContainerFormatGif]
.LBB16_15:
    .byte 0x48,0x63,0x47,0x08                  # movsxd rax, dword ptr [rdi + 8]
    .byte 0x4c,0x63,0x67,0x04                  # movsxd r12, dword ptr [rdi + 4]
    .byte 0x4c,0x0f,0xaf,0xe0                  # imul r12, rax
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0xc1,0xe9,0x20                  # shr rcx, 32
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    je .LBB16_17
    .byte 0x31,0xdb                            # xor ebx, ebx
    jmp .LBB16_66
.LBB16_17:
    .byte 0x48,0xc7,0x84,0x24,0x88,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 136], 0
    .byte 0x48,0xc7,0x84,0x24,0x80,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 128], 0
    .byte 0x48,0xc7,0x44,0x24,0x78,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 120], 0
    .byte 0x48,0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 112], 0
    .byte 0x48,0xc7,0x44,0x24,0x68,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 104], 0
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x0f,0x10,0x05 ; .long GUID_WICPixelFormat32bppBGRA-.-4 # movups xmm0, xmmword ptr [rip + GUID_WICPixelFormat32bppBGRA]
    .byte 0x0f,0x29,0x84,0x24,0x10,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 272], xmm0
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4c,0x8d,0x84,0x24,0x88,0x00,0x00,0x00 # lea r8, [rsp + 136]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_CreateStreamOnHGlobal-.-4 # call qword ptr [rip + __imp_CreateStreamOnHGlobal]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_54
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4c,0x8d,0x8c,0x24,0x80,0x00,0x00,0x00 # lea r9, [rsp + 128]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x50,0x40                       # call qword ptr [rax + 64]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_54
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8b,0x94,0x24,0x88,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 136]
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0x4c,0x8d,0x44,0x24,0x60             # lea r8, [rsp + 96]
    .byte 0xff,0x50,0x50                       # call qword ptr [rax + 80]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0xf3,0x41,0x0f,0x6f,0x06             # movdqu xmm0, xmmword ptr [r14]
    .byte 0xf3,0x0f,0x6f,0x0d ; .long GUID_ContainerFormatJpeg-.-4 # movdqu xmm1, xmmword ptr [rip + GUID_ContainerFormatJpeg]
    .byte 0x66,0x0f,0x74,0xc8                  # pcmpeqb xmm1, xmm0
    .byte 0x66,0x0f,0xd7,0xc1                  # pmovmskb eax, xmm1
    .byte 0x48,0x8b,0x54,0x24,0x60             # mov rdx, qword ptr [rsp + 96]
    .byte 0x3d,0xff,0xff,0x00,0x00             # cmp eax, 65535
    je .LBB16_40
.LBB16_22:
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x8b,0x17                            # mov edx, dword ptr [rdi]
    .byte 0x44,0x8b,0x47,0x04                  # mov r8d, dword ptr [rdi + 4]
    .byte 0xff,0x50,0x20                       # call qword ptr [rax + 32]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x94,0x24,0x10,0x01,0x00,0x00 # lea rdx, [rsp + 272]
    .byte 0xff,0x50,0x30                       # call qword ptr [rax + 48]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0x44,0x8b,0x4f,0x08                  # mov r9d, dword ptr [rdi + 8]
    .byte 0x8b,0x17                            # mov edx, dword ptr [rdi]
    .byte 0x44,0x8b,0x47,0x04                  # mov r8d, dword ptr [rdi + 4]
    .byte 0x4c,0x8d,0x54,0x24,0x70             # lea r10, [rsp + 112]
    .byte 0x4c,0x89,0x54,0x24,0x38             # mov qword ptr [rsp + 56], r10
    .byte 0x48,0x89,0x4c,0x24,0x30             # mov qword ptr [rsp + 48], rcx
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x44,0x89,0x4c,0x24,0x20             # mov dword ptr [rsp + 32], r9d
    .byte 0x4c,0x8d,0x0d ; .long GUID_WICPixelFormat32bppBGRA-.-4 # lea r9, [rip + GUID_WICPixelFormat32bppBGRA]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x90,0xa0,0x00,0x00,0x00        # call qword ptr [rax + 160]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0x48,0x8b,0x54,0x24,0x70             # mov rdx, qword ptr [rsp + 112]
    .byte 0x48,0x8d,0x8c,0x24,0x10,0x01,0x00,0x00 # lea rcx, [rsp + 272]
    .byte 0x4c,0x8d,0x44,0x24,0x68             # lea r8, [rsp + 104]
    .byte 0xe8 ; .long WICConvertBitmapSource-.-4 # call WICConvertBitmapSource
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8b,0x54,0x24,0x68             # mov rdx, qword ptr [rsp + 104]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x50,0x58                       # call qword ptr [rax + 88]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_54
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x60                       # call qword ptr [rax + 96]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x58                       # call qword ptr [rax + 88]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x8d,0x54,0x24,0x40             # lea rdx, [rsp + 64]
    .byte 0xff,0x15 ; .long __imp_GetHGlobalFromStream-.-4 # call qword ptr [rip + __imp_GetHGlobalFromStream]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_54
    .byte 0x48,0x83,0x7c,0x24,0x40,0x00        # cmp qword ptr [rsp + 64], 0
    je .LBB16_54
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x94,0x24,0x90,0x00,0x00,0x00 # lea rdx, [rsp + 144]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x50,0x60                       # call qword ptr [rax + 96]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x99,0xc0                       # setns al
    .byte 0x48,0x8b,0xb4,0x24,0xa0,0x00,0x00,0x00 # mov rsi, qword ptr [rsp + 160]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB16_53
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xff,0x15 ; .long __imp_GlobalLock-.-4 # call qword ptr [rip + __imp_GlobalLock]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB16_53
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB16_37
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB16_37
    .byte 0x49,0x89,0x37                       # mov qword ptr [r15], rsi
.LBB16_37:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
    jmp .LBB16_54
.LBB16_40:
    .byte 0x0f,0x10,0x05 ; .long GUID_WICPixelFormat24bppBGR-.-4 # movups xmm0, xmmword ptr [rip + GUID_WICPixelFormat24bppBGR]
    .byte 0x0f,0x29,0x84,0x24,0x10,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 272], xmm0
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB16_45
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0xf0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 240], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xe0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 224], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x00,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 256], 0
    .byte 0x48,0x8d,0x05 ; .long W_ImageQuality_d926709b-.-4 # lea rax, [rip + W_ImageQuality_d926709b]
    .byte 0x48,0x89,0x84,0x24,0xf0,0x00,0x00,0x00 # mov qword ptr [rsp + 240], rax
    .byte 0x48,0x8d,0x5c,0x24,0x48             # lea rbx, [rsp + 72]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_VariantInit-.-4 # call qword ptr [rip + __imp_VariantInit]
    .byte 0x83,0xfd,0x02                       # cmp ebp, 2
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x0f,0x4d,0xc5                       # cmovge eax, ebp
    .byte 0x83,0xf8,0x64                       # cmp eax, 100
    .byte 0xb9,0x64,0x00,0x00,0x00             # mov ecx, 100
    .byte 0x0f,0x4c,0xc8                       # cmovl ecx, eax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf3,0x0f,0x2a,0xc1                  # cvtsi2ss xmm0, ecx
    .byte 0xf3,0x0f,0x5e,0x05 ; .long __real@42c80000-.-4 # divss xmm0, dword ptr [rip + __real@42c80000]
    .byte 0x66,0xc7,0x44,0x24,0x48,0x04,0x00   # mov word ptr [rsp + 72], 4
    .byte 0xf3,0x0f,0x11,0x44,0x24,0x50        # movss dword ptr [rsp + 80], xmm0
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x4c,0x8d,0x84,0x24,0xe0,0x00,0x00,0x00 # lea r8, [rsp + 224]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0xff,0x50,0x20                       # call qword ptr [rax + 32]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB16_53
    .byte 0x48,0x8b,0x54,0x24,0x60             # mov rdx, qword ptr [rsp + 96]
    jmp .LBB16_22
.LBB16_53:
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB16_54:
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB16_56
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB16_56:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB16_58
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB16_58:
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB16_60
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB16_60:
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB16_62
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB16_62:
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB16_64
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB16_64:
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB16_66
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB16_66:
    .byte 0x48,0x8b,0x84,0x24,0x28,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 296]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB16_68
    .byte 0x48,0x89,0xd8                       # mov rax, rbx
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x30,0x01,0x00,0x00   # add rsp, 304
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB16_45:
    .byte 0x31,0xd2                            # xor edx, edx
    jmp .LBB16_22
.LBB16_68:
    .byte 0x48,0x8b,0x8c,0x24,0x28,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 296]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# ximg_downscale_fast(src, dw, dh)
    .def ximg_downscale_fast; .scl 2; .type 32; .endef
    .globl ximg_downscale_fast
    .p2align 2
ximg_downscale_fast:
    .byte 0xe9 ; .long downscale_bgra_fast-.-4 # jmp downscale_bgra_fast

# downscale_bgra_fast(src, dw, dh)
    .def downscale_bgra_fast; .scl 3; .type 32; .endef
    .p2align 2
downscale_bgra_fast:
    .seh_proc downscale_bgra_fast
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
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_1
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    jle .LBB18_2
    .byte 0x85,0xd2                            # test edx, edx
    jle .LBB18_2
    .byte 0x48,0x83,0x79,0x10,0x00             # cmp qword ptr [rcx + 16], 0
    je .LBB18_2
    .byte 0x39,0x11                            # cmp dword ptr [rcx], edx
    jne .LBB18_8
    .byte 0x44,0x39,0x41,0x04                  # cmp dword ptr [rcx + 4], r8d
    jne .LBB18_8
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
    .byte 0xe9 ; .long ximg_clone-.-4          # jmp ximg_clone
.LBB18_8:
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x89,0xd3                            # mov ebx, edx
    .byte 0x89,0xd1                            # mov ecx, edx
    .byte 0x44,0x89,0xc7                       # mov edi, r8d
    .byte 0x44,0x89,0xc2                       # mov edx, r8d
    .byte 0xe8 ; .long ximg_create_uninit-.-4  # call ximg_create_uninit
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB18_1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x63,0x36                       # movsxd r14, dword ptr [rsi]
    .byte 0x48,0x63,0x46,0x04                  # movsxd rax, dword ptr [rsi + 4]
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0xe8 ; .long ximg_has_alpha-.-4      # call ximg_has_alpha
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x4c,0x89,0xb4,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], r14
    .byte 0x4c,0x89,0xf0                       # mov rax, r14
    .byte 0x48,0xc1,0xe0,0x10                  # shl rax, 16
    .byte 0x41,0x89,0xd9                       # mov r9d, ebx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xe9,0x20                  # shr rcx, 32
    je .LBB18_10
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0xf7,0xf1                       # div r9
    jmp .LBB18_12
.LBB18_1:
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
.LBB18_2:
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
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
.LBB18_10:
    # kill: def $eax killed $eax killed $rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xf7,0xf1                       # div r9d
    # kill: def $eax killed $eax def $rax
.LBB18_12:
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x48,0xc1,0xe0,0x10                  # shl rax, 16
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xe9,0x20                  # shr rcx, 32
    .byte 0x48,0x89,0xb4,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], rsi
    je .LBB18_13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0xf7,0xf0                       # div r8
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    jmp .LBB18_15
.LBB18_13:
    # kill: def $eax killed $eax killed $rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xf7,0xf0                       # div r8d
    .byte 0x89,0xc1                            # mov ecx, eax
.LBB18_15:
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0xd1,0xe8                            # shr eax
    .byte 0x89,0x44,0x24,0x58                  # mov dword ptr [rsp + 88], eax
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0xd1,0xea                            # shr edx
    .byte 0x81,0xc2,0x00,0x80,0xff,0xff        # add edx, -32768
    .byte 0x45,0x31,0xd2                       # xor r10d, r10d
    .byte 0x3d,0x02,0x00,0x01,0x00             # cmp eax, 65538
    .byte 0x41,0x0f,0x42,0xd2                  # cmovb edx, r10d
    .byte 0x89,0x54,0x24,0x54                  # mov dword ptr [rsp + 84], edx
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x89,0x44,0x24,0x50                  # mov dword ptr [rsp + 80], eax
    .byte 0x48,0x8b,0x84,0x24,0x80,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 128]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x89,0x44,0x24,0x6c                  # mov dword ptr [rsp + 108], eax
    .byte 0x45,0x31,0xdb                       # xor r11d, r11d
    .byte 0x4c,0x89,0x4c,0x24,0x78             # mov qword ptr [rsp + 120], r9
    .byte 0x40,0x88,0x6c,0x24,0x2f             # mov byte ptr [rsp + 47], bpl
    .byte 0x4c,0x89,0x84,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], r8
    .byte 0x48,0x89,0x8c,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rcx
    jmp .LBB18_16
    .p2align 4
.LBB18_24:
    .byte 0x4c,0x8b,0x9c,0x24,0xa0,0x00,0x00,0x00 # mov r11, qword ptr [rsp + 160]
    .byte 0x49,0xff,0xc3                       # inc r11
    .byte 0x4c,0x8b,0x84,0x24,0x98,0x00,0x00,0x00 # mov r8, qword ptr [rsp + 152]
    .byte 0x4d,0x39,0xc3                       # cmp r11, r8
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    je .LBB18_2
.LBB18_16:  # loop
    .byte 0x44,0x89,0xd8                       # mov eax, r11d
    .byte 0x0f,0xaf,0xc1                       # imul eax, ecx
    .byte 0x03,0x44,0x24,0x58                  # add eax, dword ptr [rsp + 88]
    .byte 0x2d,0x00,0x80,0x00,0x00             # sub eax, 32768
    .byte 0xb9,0x00,0x00,0x00,0x00             # mov ecx, 0
    .byte 0x0f,0x42,0xc1                       # cmovb eax, ecx
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xe9,0x10                       # shr ecx, 16
    .byte 0x8d,0x51,0x01                       # lea edx, [rcx + 1]
    .byte 0x4c,0x8b,0x44,0x24,0x38             # mov r8, qword ptr [rsp + 56]
    .byte 0x44,0x39,0xc1                       # cmp ecx, r8d
    .byte 0x44,0x8b,0x54,0x24,0x50             # mov r10d, dword ptr [rsp + 80]
    .byte 0x41,0x0f,0x4d,0xca                  # cmovge ecx, r10d
    .byte 0x0f,0xb6,0xc4                       # movzx eax, ah
    .byte 0x44,0x39,0xc2                       # cmp edx, r8d
    .byte 0x41,0x0f,0x4d,0xd2                  # cmovge edx, r10d
    .byte 0x41,0xb8,0x00,0x01,0x00,0x00        # mov r8d, 256
    .byte 0x89,0x44,0x24,0x74                  # mov dword ptr [rsp + 116], eax
    .byte 0x41,0x29,0xc0                       # sub r8d, eax
    .byte 0x44,0x89,0x44,0x24,0x70             # mov dword ptr [rsp + 112], r8d
    .byte 0x4c,0x8b,0x84,0x24,0x90,0x00,0x00,0x00 # mov r8, qword ptr [rsp + 144]
    .byte 0x49,0x8b,0x40,0x10                  # mov rax, qword ptr [r8 + 16]
    .byte 0x4c,0x63,0xe1                       # movsxd r12, ecx
    .byte 0x49,0x63,0x48,0x08                  # movsxd rcx, dword ptr [r8 + 8]
    .byte 0x4c,0x0f,0xaf,0xe1                  # imul r12, rcx
    .byte 0x49,0x01,0xc4                       # add r12, rax
    .byte 0x4c,0x63,0xf2                       # movsxd r14, edx
    .byte 0x4c,0x0f,0xaf,0xf1                  # imul r14, rcx
    .byte 0x49,0x01,0xc6                       # add r14, rax
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x8b,0x41,0x10                  # mov rax, qword ptr [rcx + 16]
    .byte 0x48,0x63,0x49,0x08                  # movsxd rcx, dword ptr [rcx + 8]
    .byte 0x4c,0x89,0x9c,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], r11
    .byte 0x49,0x0f,0xaf,0xcb                  # imul rcx, r11
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0x83,0xc0,0x03                  # add rax, 3
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x8b,0x4c,0x24,0x54                  # mov ecx, dword ptr [rsp + 84]
    jmp .LBB18_17
    .p2align 4
.LBB18_18:
    .byte 0x41,0x0f,0xb6,0x04,0x1c             # movzx eax, byte ptr [r12 + rbx]
    .byte 0x41,0x0f,0xaf,0xc3                  # imul eax, r11d
    .byte 0x47,0x0f,0xb6,0x0c,0x04             # movzx r9d, byte ptr [r12 + r8]
    .byte 0x45,0x0f,0xaf,0xca                  # imul r9d, r10d
    .byte 0x41,0x0f,0xb6,0x34,0x1e             # movzx esi, byte ptr [r14 + rbx]
    .byte 0x0f,0xaf,0xf7                       # imul esi, edi
    .byte 0x01,0xc6                            # add esi, eax
    .byte 0x44,0x01,0xce                       # add esi, r9d
    .byte 0x43,0x0f,0xb6,0x04,0x06             # movzx eax, byte ptr [r14 + r8]
    .byte 0x0f,0xaf,0xc2                       # imul eax, edx
    .byte 0x01,0xf0                            # add eax, esi
    .byte 0x05,0x00,0x80,0x00,0x00             # add eax, 32768
    .byte 0xc1,0xe8,0x10                       # shr eax, 16
    .byte 0x4c,0x8b,0x6c,0x24,0x48             # mov r13, qword ptr [rsp + 72]
    .byte 0x43,0x88,0x44,0xbd,0xfd             # mov byte ptr [r13 + 4*r15 - 3], al
    .byte 0x41,0x0f,0xb6,0x44,0x1c,0x01        # movzx eax, byte ptr [r12 + rbx + 1]
    .byte 0x41,0x0f,0xaf,0xc3                  # imul eax, r11d
    .byte 0x47,0x0f,0xb6,0x4c,0x04,0x01        # movzx r9d, byte ptr [r12 + r8 + 1]
    .byte 0x45,0x0f,0xaf,0xca                  # imul r9d, r10d
    .byte 0x41,0x0f,0xb6,0x74,0x1e,0x01        # movzx esi, byte ptr [r14 + rbx + 1]
    .byte 0x0f,0xaf,0xf7                       # imul esi, edi
    .byte 0x01,0xc6                            # add esi, eax
    .byte 0x44,0x01,0xce                       # add esi, r9d
    .byte 0x43,0x0f,0xb6,0x44,0x06,0x01        # movzx eax, byte ptr [r14 + r8 + 1]
    .byte 0x0f,0xaf,0xc2                       # imul eax, edx
    .byte 0x01,0xf0                            # add eax, esi
    .byte 0x05,0x00,0x80,0x00,0x00             # add eax, 32768
    .byte 0xc1,0xe8,0x10                       # shr eax, 16
    .byte 0x43,0x88,0x44,0xbd,0xfe             # mov byte ptr [r13 + 4*r15 - 2], al
    .byte 0x41,0x0f,0xb6,0x44,0x1c,0x02        # movzx eax, byte ptr [r12 + rbx + 2]
    .byte 0x41,0x0f,0xaf,0xc3                  # imul eax, r11d
    .byte 0x47,0x0f,0xb6,0x4c,0x04,0x02        # movzx r9d, byte ptr [r12 + r8 + 2]
    .byte 0x45,0x0f,0xaf,0xca                  # imul r9d, r10d
    .byte 0x45,0x0f,0xb6,0x54,0x1e,0x02        # movzx r10d, byte ptr [r14 + rbx + 2]
    .byte 0x44,0x0f,0xaf,0xd7                  # imul r10d, edi
    .byte 0x41,0x01,0xc2                       # add r10d, eax
    .byte 0x45,0x01,0xca                       # add r10d, r9d
    .byte 0x4c,0x8b,0x4c,0x24,0x78             # mov r9, qword ptr [rsp + 120]
    .byte 0x43,0x0f,0xb6,0x44,0x06,0x02        # movzx eax, byte ptr [r14 + r8 + 2]
    .byte 0x0f,0xaf,0xc2                       # imul eax, edx
    .byte 0x44,0x01,0xd0                       # add eax, r10d
    .byte 0x05,0x00,0x80,0x00,0x00             # add eax, 32768
    .byte 0xc1,0xe8,0x10                       # shr eax, 16
    .byte 0x43,0x88,0x44,0xbd,0xff             # mov byte ptr [r13 + 4*r15 - 1], al
    .byte 0x43,0xc6,0x44,0xbd,0x00,0xff        # mov byte ptr [r13 + 4*r15], -1
.LBB18_23:
    .byte 0x03,0x4c,0x24,0x40                  # add ecx, dword ptr [rsp + 64]
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x45,0x39,0xf9                       # cmp r9d, r15d
    je .LBB18_24
.LBB18_17:                              .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0xc1,0xe8,0x10                       # shr eax, 16
    .byte 0x44,0x8d,0x40,0x01                  # lea r8d, [rax + 1]
    .byte 0x4c,0x8b,0x94,0x24,0x80,0x00,0x00,0x00 # mov r10, qword ptr [rsp + 128]
    .byte 0x44,0x39,0xd0                       # cmp eax, r10d
    .byte 0x8b,0x54,0x24,0x6c                  # mov edx, dword ptr [rsp + 108]
    .byte 0x0f,0x4d,0xc2                       # cmovge eax, edx
    .byte 0x45,0x39,0xd0                       # cmp r8d, r10d
    .byte 0x44,0x0f,0x4d,0xc2                  # cmovge r8d, edx
    .byte 0x0f,0xb6,0xd5                       # movzx edx, ch
    .byte 0xbf,0x00,0x01,0x00,0x00             # mov edi, 256
    .byte 0x29,0xd7                            # sub edi, edx
    .byte 0x41,0x89,0xfb                       # mov r11d, edi
    .byte 0x8b,0x74,0x24,0x70                  # mov esi, dword ptr [rsp + 112]
    .byte 0x44,0x0f,0xaf,0xde                  # imul r11d, esi
    .byte 0x41,0x89,0xd2                       # mov r10d, edx
    .byte 0x44,0x0f,0xaf,0xd6                  # imul r10d, esi
    .byte 0x8b,0x74,0x24,0x74                  # mov esi, dword ptr [rsp + 116]
    .byte 0x0f,0xaf,0xfe                       # imul edi, esi
    .byte 0x0f,0xaf,0xd6                       # imul edx, esi
    .byte 0xc1,0xe0,0x02                       # shl eax, 2
    .byte 0x48,0x63,0xd8                       # movsxd rbx, eax
    .byte 0x41,0xc1,0xe0,0x02                  # shl r8d, 2
    .byte 0x4d,0x63,0xc0                       # movsxd r8, r8d
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    je .LBB18_18
    .byte 0x41,0x0f,0xb6,0x44,0x1c,0x03        # movzx eax, byte ptr [r12 + rbx + 3]
    .byte 0x44,0x0f,0xaf,0xd8                  # imul r11d, eax
    .byte 0x43,0x0f,0xb6,0x44,0x04,0x03        # movzx eax, byte ptr [r12 + r8 + 3]
    .byte 0x44,0x0f,0xaf,0xd0                  # imul r10d, eax
    .byte 0x41,0x0f,0xb6,0x44,0x1e,0x03        # movzx eax, byte ptr [r14 + rbx + 3]
    .byte 0x0f,0xaf,0xf8                       # imul edi, eax
    .byte 0x43,0x0f,0xb6,0x44,0x06,0x03        # movzx eax, byte ptr [r14 + r8 + 3]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x41,0x8d,0x2c,0x3b                  # lea ebp, [r11 + rdi]
    .byte 0x44,0x01,0xd5                       # add ebp, r10d
    .byte 0x8d,0x04,0x2a                       # lea eax, [rdx + rbp]
    .byte 0x05,0x00,0x80,0x00,0x00             # add eax, 32768
    .byte 0xc1,0xe8,0x10                       # shr eax, 16
    je .LBB18_20
    .byte 0x01,0xd5                            # add ebp, edx
    .byte 0x89,0x44,0x24,0x68                  # mov dword ptr [rsp + 104], eax
    .byte 0x41,0x0f,0xb6,0x04,0x1c             # movzx eax, byte ptr [r12 + rbx]
    .byte 0x41,0x0f,0xaf,0xc3                  # imul eax, r11d
    .byte 0x43,0x0f,0xb6,0x34,0x04             # movzx esi, byte ptr [r12 + r8]
    .byte 0x41,0x0f,0xaf,0xf2                  # imul esi, r10d
    .byte 0x45,0x0f,0xb6,0x0c,0x1e             # movzx r9d, byte ptr [r14 + rbx]
    .byte 0x44,0x0f,0xaf,0xcf                  # imul r9d, edi
    .byte 0x41,0x01,0xf1                       # add r9d, esi
    .byte 0x43,0x0f,0xb6,0x34,0x06             # movzx esi, byte ptr [r14 + r8]
    .byte 0x0f,0xaf,0xf2                       # imul esi, edx
    .byte 0x89,0x74,0x24,0x5c                  # mov dword ptr [rsp + 92], esi
    .byte 0x45,0x0f,0xb6,0x6c,0x1c,0x01        # movzx r13d, byte ptr [r12 + rbx + 1]
    .byte 0x45,0x0f,0xaf,0xeb                  # imul r13d, r11d
    .byte 0x43,0x0f,0xb6,0x74,0x04,0x01        # movzx esi, byte ptr [r12 + r8 + 1]
    .byte 0x41,0x0f,0xaf,0xf2                  # imul esi, r10d
    .byte 0x89,0x74,0x24,0x60                  # mov dword ptr [rsp + 96], esi
    .byte 0x4c,0x89,0xe6                       # mov rsi, r12
    .byte 0x45,0x0f,0xb6,0x64,0x1c,0x02        # movzx r12d, byte ptr [r12 + rbx + 2]
    .byte 0x45,0x0f,0xaf,0xe3                  # imul r12d, r11d
    .byte 0x44,0x89,0x64,0x24,0x64             # mov dword ptr [rsp + 100], r12d
    .byte 0x49,0x89,0xf4                       # mov r12, rsi
    .byte 0x42,0x0f,0xb6,0x74,0x06,0x02        # movzx esi, byte ptr [rsi + r8 + 2]
    .byte 0x41,0x0f,0xaf,0xf2                  # imul esi, r10d
    .byte 0x45,0x0f,0xb6,0x5c,0x1e,0x01        # movzx r11d, byte ptr [r14 + rbx + 1]
    .byte 0x44,0x0f,0xaf,0xdf                  # imul r11d, edi
    .byte 0x45,0x0f,0xb6,0x54,0x1e,0x02        # movzx r10d, byte ptr [r14 + rbx + 2]
    .byte 0x44,0x0f,0xaf,0xd7                  # imul r10d, edi
    .byte 0x43,0x0f,0xb6,0x7c,0x06,0x01        # movzx edi, byte ptr [r14 + r8 + 1]
    .byte 0x0f,0xaf,0xfa                       # imul edi, edx
    .byte 0x47,0x0f,0xb6,0x44,0x06,0x02        # movzx r8d, byte ptr [r14 + r8 + 2]
    .byte 0x44,0x0f,0xaf,0xc2                  # imul r8d, edx
    .byte 0x89,0xeb                            # mov ebx, ebp
    .byte 0xd1,0xeb                            # shr ebx
    .byte 0x01,0xd8                            # add eax, ebx
    .byte 0x44,0x01,0xc8                       # add eax, r9d
    .byte 0x4c,0x8b,0x4c,0x24,0x78             # mov r9, qword ptr [rsp + 120]
    .byte 0x03,0x44,0x24,0x5c                  # add eax, dword ptr [rsp + 92]
    .byte 0x44,0x03,0x5c,0x24,0x60             # add r11d, dword ptr [rsp + 96]
    .byte 0x41,0x01,0xdd                       # add r13d, ebx
    .byte 0x45,0x01,0xeb                       # add r11d, r13d
    .byte 0x41,0x01,0xfb                       # add r11d, edi
    .byte 0x03,0x5c,0x24,0x64                  # add ebx, dword ptr [rsp + 100]
    .byte 0x41,0x01,0xf2                       # add r10d, esi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xf7,0xf5                            # div ebp
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x41,0x01,0xda                       # add r10d, ebx
    .byte 0x44,0x89,0xd8                       # mov eax, r11d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xf7,0xf5                            # div ebp
    .byte 0x41,0x89,0xc3                       # mov r11d, eax
    .byte 0x45,0x01,0xc2                       # add r10d, r8d
    .byte 0x44,0x89,0xd0                       # mov eax, r10d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xf7,0xf5                            # div ebp
    .byte 0x81,0xff,0xff,0x00,0x00,0x00        # cmp edi, 255
    .byte 0xba,0xff,0x00,0x00,0x00             # mov edx, 255
    .byte 0x0f,0x43,0xfa                       # cmovae edi, edx
    .byte 0x4c,0x8b,0x44,0x24,0x48             # mov r8, qword ptr [rsp + 72]
    .byte 0x43,0x88,0x7c,0xb8,0xfd             # mov byte ptr [r8 + 4*r15 - 3], dil
    .byte 0x41,0x81,0xfb,0xff,0x00,0x00,0x00   # cmp r11d, 255
    .byte 0x44,0x0f,0x43,0xda                  # cmovae r11d, edx
    .byte 0x47,0x88,0x5c,0xb8,0xfe             # mov byte ptr [r8 + 4*r15 - 2], r11b
    .byte 0x3d,0xff,0x00,0x00,0x00             # cmp eax, 255
    .byte 0x0f,0x43,0xc2                       # cmovae eax, edx
    .byte 0x43,0x88,0x44,0xb8,0xff             # mov byte ptr [r8 + 4*r15 - 1], al
    .byte 0x81,0xfd,0x00,0x80,0xff,0x00        # cmp ebp, 16744448
    .byte 0x8b,0x44,0x24,0x68                  # mov eax, dword ptr [rsp + 104]
    .byte 0x0f,0x43,0xc2                       # cmovae eax, edx
    .byte 0x43,0x88,0x04,0xb8                  # mov byte ptr [r8 + 4*r15], al
    jmp .LBB18_22
.LBB18_20:
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x42,0xc7,0x44,0xb8,0xfd,0x00,0x00,0x00,0x00 # mov dword ptr [rax + 4*r15 - 3], 0
.LBB18_22:
    .byte 0x0f,0xb6,0x6c,0x24,0x2f             # movzx ebp, byte ptr [rsp + 47]
    jmp .LBB18_23
    .seh_endproc

# ximg_generate_thumbnail_ex(wic_factory, scratch_buf, scratch_cap, cache_io_evt, path, file_size, mtime, max_w, max_h, orig_w, orig_h)
    .def ximg_generate_thumbnail_ex; .scl 2; .type 32; .endef
    .globl __xmm@43300000000000004330000000000000

    .section .rdata,"dr",discard,__xmm@43300000000000004330000000000000
    .p2align 4, 0x0
__xmm@43300000000000004330000000000000:
    .quad 0x4330000000000000              # double 4503599627370496
    .quad 0x4330000000000000              # double 4503599627370496
    .globl __xmm@3fe00000000000003fe0000000000000

    .section .rdata,"dr",discard,__xmm@3fe00000000000003fe0000000000000
    .p2align 4, 0x0
__xmm@3fe00000000000003fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .quad 0x3fe0000000000000              # double 0.5
    .globl __real@3fe0000000000000

    .section .rdata,"dr",discard,__real@3fe0000000000000
    .p2align 3, 0x0
__real@3fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .text
    .globl ximg_generate_thumbnail_ex
    .p2align 2
ximg_generate_thumbnail_ex:
    .seh_proc ximg_generate_thumbnail_ex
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
    .byte 0x48,0x81,0xec,0x28,0x01,0x00,0x00   # sub rsp, 296
    .seh_stackalloc 296
    .seh_endprologue
    .byte 0x48,0x8b,0xb4,0x24,0x90,0x01,0x00,0x00 # mov rsi, qword ptr [rsp + 400]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x20,0x01,0x00,0x00 # mov qword ptr [rsp + 288], rax
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB19_5
    .byte 0x66,0x83,0x3e,0x00                  # cmp word ptr [rsi], 0
    je .LBB19_5
    .byte 0x4d,0x89,0xc4                       # mov r12, r8
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x8b,0xac,0x24,0xb0,0x01,0x00,0x00   # mov ebp, dword ptr [rsp + 432]
    .byte 0x8b,0x84,0x24,0xa8,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 424]
    .byte 0x4c,0x8b,0x84,0x24,0xa0,0x01,0x00,0x00 # mov r8, qword ptr [rsp + 416]
    .byte 0x48,0x8b,0x94,0x24,0x98,0x01,0x00,0x00 # mov rdx, qword ptr [rsp + 408]
    .byte 0x83,0xf8,0x10                       # cmp eax, 16
    .byte 0x41,0xbd,0xa0,0x00,0x00,0x00        # mov r13d, 160
    .byte 0x44,0x0f,0x4d,0xe8                  # cmovge r13d, eax
    .byte 0x83,0xfd,0x10                       # cmp ebp, 16
    .byte 0x41,0x0f,0x4c,0xed                  # cmovl ebp, r13d
    .byte 0x41,0x39,0xed                       # cmp r13d, ebp
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x41,0x0f,0x47,0xc5                  # cmova eax, r13d
    .byte 0x89,0x44,0x24,0x54                  # mov dword ptr [rsp + 84], eax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x0f,0x9f,0xc0                       # setg al
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x4c,0x89,0x8c,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], r9
    jne .LBB19_7
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x4c,0x8d,0x84,0x24,0xf0,0x00,0x00,0x00 # lea r8, [rsp + 240]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesExW-.-4 # call qword ptr [rip + __imp_GetFileAttributesExW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_8
    .byte 0x8b,0x84,0x24,0x10,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 272]
    .byte 0x8b,0x94,0x24,0x0c,0x01,0x00,0x00   # mov edx, dword ptr [rsp + 268]
    .byte 0x48,0xc1,0xe2,0x20                  # shl rdx, 32
    .byte 0x48,0x09,0xc2                       # or rdx, rax
    .byte 0x4c,0x8b,0xbc,0x24,0x04,0x01,0x00,0x00 # mov r15, qword ptr [rsp + 260]
    jmp .LBB19_9
.LBB19_7:
    .byte 0x4c,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], r8
    jmp .LBB19_10
.LBB19_8:
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
.LBB19_9:
    .byte 0x4c,0x89,0x7c,0x24,0x78             # mov qword ptr [rsp + 120], r15
.LBB19_10:
    .byte 0x49,0x89,0xde                       # mov r14, rbx
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x48,0x89,0x54,0x24,0x68             # mov qword ptr [rsp + 104], rdx
    jne .LBB19_12
    .byte 0x48,0xc7,0x84,0x24,0xf0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 240], 0
    .byte 0x48,0x8d,0x84,0x24,0xf0,0x00,0x00,0x00 # lea rax, [rsp + 240]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x0d ; .long CLSID_WICImagingFactory2-.-4 # lea rcx, [rip + CLSID_WICImagingFactory2]
    .byte 0x4c,0x8d,0x0d ; .long IID_IWICImagingFactory-.-4 # lea r9, [rip + IID_IWICImagingFactory]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0x48,0x8b,0x54,0x24,0x68             # mov rdx, qword ptr [rsp + 104]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x98,0xc0                       # sets al
    .byte 0x4c,0x8b,0xb4,0x24,0xf0,0x00,0x00,0x00 # mov r14, qword ptr [rsp + 240]
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB19_116
.LBB19_12:
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    jle .LBB19_19
    .byte 0x48,0xc7,0x84,0x24,0xf0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 240], 0
    .byte 0xc7,0x84,0x24,0xc8,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 200], 0
    .byte 0xc7,0x84,0x24,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 192], 0
    .byte 0xc7,0x84,0x24,0x1c,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 284], 0
    .byte 0x66,0xc7,0x84,0x24,0x18,0x01,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 280], 0
    .byte 0x48,0x8b,0x84,0x24,0x88,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 136]
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x8d,0x84,0x24,0x18,0x01,0x00,0x00 # lea rax, [rsp + 280]
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x48,0x8d,0x84,0x24,0x1c,0x01,0x00,0x00 # lea rax, [rsp + 284]
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x48,0x8d,0x84,0x24,0xc0,0x00,0x00,0x00 # lea rax, [rsp + 192]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x84,0x24,0xc8,0x00,0x00,0x00 # lea rax, [rsp + 200]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x8c,0x24,0xf0,0x00,0x00,0x00 # lea r9, [rsp + 240]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x8b,0x44,0x24,0x78             # mov r8, qword ptr [rsp + 120]
    .byte 0xe8 ; .long xthumb_cache_lookup-.-4 # call xthumb_cache_lookup
    .byte 0x84,0xc0                            # test al, al
    je .LBB19_19
    .byte 0x44,0x8b,0x84,0x24,0xc8,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 200]
    .byte 0x48,0x8b,0x94,0x24,0xf0,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 240]
    .byte 0x89,0x6c,0x24,0x20                  # mov dword ptr [rsp + 32], ebp
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x45,0x89,0xe9                       # mov r9d, r13d
    .byte 0xe8 ; .long decode_memory_blob_scaled-.-4 # call decode_memory_blob_scaled
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 240]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB19_19
    .byte 0x48,0x8b,0x8c,0x24,0xb8,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 440]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_17
    .byte 0x8b,0x84,0x24,0xc0,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 192]
    .byte 0x89,0x01                            # mov dword ptr [rcx], eax
.LBB19_17:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 448]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_114
    .byte 0x8b,0x84,0x24,0x1c,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 284]
    .byte 0x89,0x01                            # mov dword ptr [rcx], eax
    jmp .LBB19_114
.LBB19_19:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0xc7,0x44,0x24,0x70,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 112], 1
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_40
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8d,0x15 ; .long W_psd_63d3e47d-.-4 # lea rdx, [rip + W_psd_63d3e47d]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_22
    .byte 0x48,0x8d,0x15 ; .long W_psb_9f2cb2e3-.-4 # lea rdx, [rip + W_psb_9f2cb2e3]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB19_32
.LBB19_22:
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 400]
    .byte 0x41,0xb8,0x40,0x00,0x00,0x00        # mov r8d, 64
    .byte 0xe8 ; .long _wfsopen-.-4            # call _wfsopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_32
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0xbc,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rdi
    .byte 0x48,0xc7,0x84,0x24,0xf0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 240], 0
    .byte 0xc7,0x84,0x24,0xc8,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 200], 0
    .byte 0xc7,0x84,0x24,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 192], 0
    .byte 0xc7,0x84,0x24,0x1c,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 284], 0
    .byte 0xc7,0x84,0x24,0x18,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 280], 0
    .byte 0xc6,0x84,0x24,0xbc,0x00,0x00,0x00,0x00 # mov byte ptr [rsp + 188], 0
    .byte 0x48,0x8d,0x84,0x24,0xbc,0x00,0x00,0x00 # lea rax, [rsp + 188]
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x48,0x8d,0x84,0x24,0x18,0x01,0x00,0x00 # lea rax, [rsp + 280]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x84,0x24,0x1c,0x01,0x00,0x00 # lea rax, [rsp + 284]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x94,0x24,0xf0,0x00,0x00,0x00 # lea rdx, [rsp + 240]
    .byte 0x4c,0x8d,0x84,0x24,0xc8,0x00,0x00,0x00 # lea r8, [rsp + 200]
    .byte 0x4c,0x8d,0x8c,0x24,0xc0,0x00,0x00,0x00 # lea r9, [rsp + 192]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long xpsd_extract_thumb_jpeg_fp-.-4 # call xpsd_extract_thumb_jpeg_fp
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x49,0x89,0xfa                       # mov r10, rdi
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x4c,0x8b,0xbc,0x24,0xf0,0x00,0x00,0x00 # mov r15, qword ptr [rsp + 240]
    .byte 0x49,0x83,0xff,0x41                  # cmp r15, 65
    .byte 0x0f,0x93,0xc1                       # setae cl
    .byte 0x44,0x8b,0x84,0x24,0x1c,0x01,0x00,0x00 # mov r8d, dword ptr [rsp + 284]
    .byte 0x41,0x83,0xf8,0x60                  # cmp r8d, 96
    .byte 0x0f,0x9d,0xc2                       # setge dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x44,0x8b,0x8c,0x24,0x18,0x01,0x00,0x00 # mov r9d, dword ptr [rsp + 280]
    .byte 0x41,0x83,0xf9,0x60                  # cmp r9d, 96
    .byte 0x0f,0x9d,0xc1                       # setge cl
    .byte 0x20,0xd1                            # and cl, dl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB19_31
    .byte 0x8b,0x44,0x24,0x54                  # mov eax, dword ptr [rsp + 84]
    .byte 0xd1,0xe8                            # shr eax
    .byte 0x41,0x39,0xc0                       # cmp r8d, eax
    .byte 0x0f,0x92,0xc1                       # setb cl
    .byte 0x41,0x39,0xc1                       # cmp r9d, eax
    .byte 0x0f,0x92,0xc0                       # setb al
    .byte 0x84,0xc1                            # test cl, al
    jne .LBB19_31
    .byte 0x8b,0x94,0x24,0xc0,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 192]
    .byte 0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 200]
    .byte 0x4c,0x89,0xd7                       # mov rdi, r10
    .byte 0xe8 ; .long aspect_matches-.-4      # call aspect_matches
    .byte 0x49,0x89,0xfa                       # mov r10, rdi
    .byte 0x84,0xc0                            # test al, al
    je .LBB19_31
    .byte 0x89,0x6c,0x24,0x20                  # mov dword ptr [rsp + 32], ebp
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xd2                       # mov rdx, r10
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x45,0x89,0xe9                       # mov r9d, r13d
    .byte 0xe8 ; .long decode_memory_blob_scaled-.-4 # call decode_memory_blob_scaled
    .byte 0x49,0x89,0xfa                       # mov r10, rdi
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_31
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x80,0xbc,0x24,0xbc,0x00,0x00,0x00,0x01 # cmp byte ptr [rsp + 188], 1
    .byte 0x4c,0x8b,0x9c,0x24,0x90,0x01,0x00,0x00 # mov r11, qword ptr [rsp + 400]
    jne .LBB19_137
    .byte 0x49,0x63,0x07                       # movsxd rax, dword ptr [r15]
    .byte 0x49,0x63,0x4f,0x04                  # movsxd rcx, dword ptr [r15 + 4]
    .byte 0x48,0x0f,0xaf,0xc8                  # imul rcx, rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_137
    .byte 0x48,0x83,0xf9,0x01                  # cmp rcx, 1
    jne .LBB19_133
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB19_136
.LBB19_31:
    .byte 0x4c,0x89,0xd1                       # mov rcx, r10
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0xbc,0x24,0x80,0x00,0x00,0x00 # mov rdi, qword ptr [rsp + 128]
.LBB19_32:
    .byte 0x48,0x8d,0x15 ; .long W_tga_5a65b486-.-4 # lea rdx, [rip + W_tga_5a65b486]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_56
    .byte 0x48,0x8d,0x15 ; .long W_pcx_d54ed8c1-.-4 # lea rdx, [rip + W_pcx_d54ed8c1]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_56
    .byte 0x48,0x8d,0x15 ; .long W_psd_63d3e47d-.-4 # lea rdx, [rip + W_psd_63d3e47d]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_56
    .byte 0x48,0x8d,0x15 ; .long W_psb_9f2cb2e3-.-4 # lea rdx, [rip + W_psb_9f2cb2e3]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_56
    .byte 0x48,0x8d,0x15 ; .long W_jpg_9ba26105-.-4 # lea rdx, [rip + W_jpg_9ba26105]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_77
    .byte 0x48,0x8d,0x15 ; .long W_jpeg_06becdd4-.-4 # lea rdx, [rip + W_jpeg_06becdd4]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_77
    .byte 0x48,0x8d,0x15 ; .long W_jpe_37b75d8c-.-4 # lea rdx, [rip + W_jpe_37b75d8c]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_77
    .byte 0x48,0x8d,0x15 ; .long W_jfif_da44865f-.-4 # lea rdx, [rip + W_jfif_da44865f]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_77
.LBB19_40:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB19_41:
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
.LBB19_42:
    .byte 0x48,0xc7,0x84,0x24,0xf0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 240], 0
    .byte 0x49,0x8b,0x06                       # mov rax, qword ptr [r14]
    .byte 0x48,0x8d,0x8c,0x24,0xf0,0x00,0x00,0x00 # lea rcx, [rsp + 240]
    .byte 0x48,0x89,0x4c,0x24,0x28             # mov qword ptr [rsp + 40], rcx
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8b,0x94,0x24,0x90,0x01,0x00,0x00 # mov rdx, qword ptr [rsp + 400]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x00,0x00,0x00,0x80        # mov r9d, -2147483648
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB19_114
    .byte 0x48,0xc7,0x84,0x24,0xc8,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 200], 0
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 240]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x4c,0x8d,0x84,0x24,0xc8,0x00,0x00,0x00 # lea r8, [rsp + 200]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x50,0x68                       # call qword ptr [rax + 104]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB19_113
    .byte 0xc7,0x84,0x24,0x1c,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 284], 0
    .byte 0xc7,0x84,0x24,0x18,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 280], 0
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 200]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x94,0x24,0x1c,0x01,0x00,0x00 # lea rdx, [rsp + 284]
    .byte 0x4c,0x8d,0x84,0x24,0x18,0x01,0x00,0x00 # lea r8, [rsp + 280]
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x99,0xc0                       # setns al
    .byte 0x8b,0xbc,0x24,0x1c,0x01,0x00,0x00   # mov edi, dword ptr [rsp + 284]
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x44,0x8b,0xbc,0x24,0x18,0x01,0x00,0x00 # mov r15d, dword ptr [rsp + 280]
    .byte 0x45,0x85,0xff                       # test r15d, r15d
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB19_76
    .byte 0x40,0x22,0x35 ; .long g_settings+821-.-4 # and sil, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x89,0xf0                            # mov eax, esi
    .byte 0xf6,0xd0                            # not al
    .byte 0x44,0x08,0xe0                       # or al, r12b
    .byte 0x40,0x84,0xf6                       # test sil, sil
    .byte 0xbe,0x01,0x00,0x00,0x00             # mov esi, 1
    .byte 0x0f,0x45,0x74,0x24,0x70             # cmovne esi, dword ptr [rsp + 112]
    .byte 0xa8,0x01                            # test al, 1
    .byte 0x4c,0x89,0x74,0x24,0x58             # mov qword ptr [rsp + 88], r14
    jne .LBB19_47
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 400]
    .byte 0xe8 ; .long read_jpeg_exif_orientation-.-4 # call read_jpeg_exif_orientation
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0x44,0x8b,0xbc,0x24,0x18,0x01,0x00,0x00 # mov r15d, dword ptr [rsp + 280]
    .byte 0x8b,0xbc,0x24,0x1c,0x01,0x00,0x00   # mov edi, dword ptr [rsp + 284]
.LBB19_47:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 448]
    .byte 0x48,0x8b,0x94,0x24,0xb8,0x01,0x00,0x00 # mov rdx, qword ptr [rsp + 440]
    .byte 0x8d,0x46,0xfa                       # lea eax, [rsi - 6]
    .byte 0xa9,0xfd,0xff,0xff,0xff             # test eax, -3
    .byte 0x89,0xf8                            # mov eax, edi
    .byte 0x41,0x0f,0x44,0xc7                  # cmove eax, r15d
    .byte 0x45,0x89,0xfe                       # mov r14d, r15d
    .byte 0x44,0x0f,0x44,0xf7                  # cmove r14d, edi
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB19_49
    .byte 0x89,0x02                            # mov dword ptr [rdx], eax
.LBB19_49:
    .byte 0x89,0x84,0x24,0x80,0x00,0x00,0x00   # mov dword ptr [rsp + 128], eax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_51
    .byte 0x44,0x89,0x31                       # mov dword ptr [rcx], r14d
.LBB19_51:
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 200]
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 192], 0
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x00,0x00,0x00 # lea rdx, [rsp + 192]
    .byte 0x48,0x89,0x4c,0x24,0x70             # mov qword ptr [rsp + 112], rcx
    .byte 0xff,0x50,0x50                       # call qword ptr [rax + 80]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x99,0xc0                       # setns al
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB19_92
    .byte 0xc7,0x84,0x24,0xbc,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 188], 0
    .byte 0xc7,0x84,0x24,0xb8,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 184], 0
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x94,0x24,0xbc,0x00,0x00,0x00 # lea rdx, [rsp + 188]
    .byte 0x4c,0x8d,0x84,0x24,0xb8,0x00,0x00,0x00 # lea r8, [rsp + 184]
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x99,0xc0                       # setns al
    .byte 0x44,0x8b,0x84,0x24,0xbc,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 188]
    .byte 0x41,0x83,0xf8,0x60                  # cmp r8d, 96
    .byte 0x0f,0x93,0xc1                       # setae cl
    .byte 0x44,0x8b,0xa4,0x24,0xb8,0x00,0x00,0x00 # mov r12d, dword ptr [rsp + 184]
    .byte 0x41,0x83,0xfc,0x60                  # cmp r12d, 96
    .byte 0x0f,0x93,0xc2                       # setae dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB19_91
    .byte 0x8b,0x44,0x24,0x54                  # mov eax, dword ptr [rsp + 84]
    .byte 0xd1,0xe8                            # shr eax
    .byte 0x41,0x39,0xc0                       # cmp r8d, eax
    .byte 0x0f,0x9c,0xc1                       # setl cl
    .byte 0x41,0x39,0xc4                       # cmp r12d, eax
    .byte 0x0f,0x9c,0xc0                       # setl al
    .byte 0x84,0xc1                            # test cl, al
    jne .LBB19_91
    .byte 0x8b,0x94,0x24,0x18,0x01,0x00,0x00   # mov edx, dword ptr [rsp + 280]
    .byte 0x8b,0x8c,0x24,0x1c,0x01,0x00,0x00   # mov ecx, dword ptr [rsp + 284]
    .byte 0x44,0x89,0x84,0x24,0x98,0x00,0x00,0x00 # mov dword ptr [rsp + 152], r8d
    .byte 0x44,0x8b,0x84,0x24,0x98,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 152]
    .byte 0x45,0x89,0xe1                       # mov r9d, r12d
    .byte 0xe8 ; .long aspect_matches-.-4      # call aspect_matches
    .byte 0x8b,0x8c,0x24,0x98,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 152]
    .byte 0x84,0xc0                            # test al, al
    je .LBB19_91
    .byte 0x48,0x8b,0x84,0x24,0xc0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 192]
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x89,0xcf                            # mov edi, ecx
    .byte 0x45,0x89,0xe7                       # mov r15d, r12d
    jmp .LBB19_92
.LBB19_56:
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 400]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_74
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x4c,0x89,0x74,0x24,0x58             # mov qword ptr [rsp + 88], r14
    .byte 0x4c,0x8b,0x20                       # mov r12, qword ptr [rax]
    .byte 0x66,0x49,0x0f,0x6e,0xc4             # movq xmm0, r12
    .byte 0x66,0x0f,0x70,0xc8,0x55             # pshufd xmm1, xmm0, 85
    .byte 0x48,0x8b,0x84,0x24,0xb8,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 440]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_59
    .byte 0x44,0x89,0x20                       # mov dword ptr [rax], r12d
.LBB19_59:
    .byte 0x48,0x89,0x5c,0x24,0x70             # mov qword ptr [rsp + 112], rbx
    .byte 0x66,0x41,0x0f,0x7e,0xce             # movd r14d, xmm1
    .byte 0x48,0x8b,0x84,0x24,0xc0,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 448]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_61
    .byte 0x44,0x89,0x30                       # mov dword ptr [rax], r14d
.LBB19_61:
    .byte 0x8b,0x44,0x24,0x54                  # mov eax, dword ptr [rsp + 84]
    .byte 0x3d,0x01,0x01,0x00,0x00             # cmp eax, 257
    .byte 0xbb,0x00,0x01,0x00,0x00             # mov ebx, 256
    .byte 0x0f,0x43,0xd8                       # cmovae ebx, eax
    .byte 0x45,0x85,0xe4                       # test r12d, r12d
    .byte 0x0f,0x9e,0xc0                       # setle al
    .byte 0x45,0x85,0xf6                       # test r14d, r14d
    .byte 0x41,0x0f,0x9e,0xc7                  # setle r15b
    .byte 0x41,0x08,0xc7                       # or r15b, al
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    jne .LBB19_64
    .byte 0x41,0x39,0xdc                       # cmp r12d, ebx
    .byte 0x0f,0x96,0xc0                       # setbe al
    .byte 0x41,0x39,0xde                       # cmp r14d, ebx
    .byte 0x0f,0x96,0xc1                       # setbe cl
    .byte 0x44,0x89,0xe2                       # mov edx, r12d
    .byte 0x45,0x89,0xf0                       # mov r8d, r14d
    .byte 0x84,0xc8                            # test al, cl
    jne .LBB19_64
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x0f,0x2a,0xcb                  # cvtsi2sd xmm1, ebx
    .byte 0x66,0x0f,0xef,0xd2                  # pxor xmm2, xmm2
    .byte 0x66,0x0f,0x62,0xc2                  # punpckldq xmm0, xmm2
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@43300000000000004330000000000000-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@43300000000000004330000000000000]
    .byte 0x66,0x0f,0xeb,0xc2                  # por xmm0, xmm2
    .byte 0x66,0x0f,0x5c,0xc2                  # subpd xmm0, xmm2
    .byte 0x66,0x0f,0x14,0xc9                  # unpcklpd xmm1, xmm1
    .byte 0x66,0x0f,0x5e,0xc8                  # divpd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x15,0xd1                  # unpckhpd xmm2, xmm1
    .byte 0xf2,0x0f,0x5d,0xca                  # minsd xmm1, xmm2
    .byte 0x66,0x0f,0x14,0xc9                  # unpcklpd xmm1, xmm1
    .byte 0x66,0x0f,0x59,0xc8                  # mulpd xmm1, xmm0
    .byte 0x66,0x0f,0x58,0x0d ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # addpd xmm1, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0x66,0x0f,0xe6,0xc1                  # cvttpd2dq xmm0, xmm1
    .byte 0x66,0x0f,0x7e,0xc2                  # movd edx, xmm0
    .byte 0x83,0xfa,0x02                       # cmp edx, 2
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0x0f,0x4c,0xd0                  # cmovl edx, r8d
    .byte 0x66,0x0f,0x70,0xc8,0x55             # pshufd xmm1, xmm0, 85
    .byte 0x66,0x0f,0x7e,0xc8                  # movd eax, xmm1
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x44,0x0f,0x4d,0xc0                  # cmovge r8d, eax
    .byte 0x66,0x0f,0x6e,0xcb                  # movd xmm1, ebx
    .byte 0x66,0x0f,0x70,0xc9,0x00             # pshufd xmm1, xmm1, 0
    .byte 0x66,0x0f,0x70,0xc0,0x50             # pshufd xmm0, xmm0, 80
    .byte 0x66,0x0f,0x66,0xc1                  # pcmpgtd xmm0, xmm1
    .byte 0x66,0x0f,0x50,0xc0                  # movmskpd eax, xmm0
    .byte 0xa8,0x01                            # test al, 1
    .byte 0x0f,0x45,0xd3                       # cmovne edx, ebx
    .byte 0xa8,0x02                            # test al, 2
    .byte 0x44,0x0f,0x45,0xc3                  # cmovne r8d, ebx
.LBB19_64:
    .byte 0x44,0x39,0xe2                       # cmp edx, r12d
    jne .LBB19_66
    .byte 0x48,0x89,0xfe                       # mov rsi, rdi
    .byte 0x45,0x39,0xf0                       # cmp r8d, r14d
    je .LBB19_67
.LBB19_66:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long downscale_bgra_fast-.-4 # call downscale_bgra_fast
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_86
.LBB19_67:
    .byte 0x48,0x83,0x7c,0x24,0x68,0x00        # cmp qword ptr [rsp + 104], 0
    jle .LBB19_71
    .byte 0x44,0x88,0x7c,0x24,0x54             # mov byte ptr [rsp + 84], r15b
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long img_has_transparency-.-4 # call img_has_transparency
    .byte 0x41,0x89,0xc7                       # mov r15d, eax
    .byte 0x48,0xc7,0x84,0x24,0xf0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 240], 0
    .byte 0x48,0x8d,0x05 ; .long W_png_b6f8b36b-.-4 # lea rax, [rip + W_png_b6f8b36b]
    .byte 0x4c,0x8d,0x05 ; .long W_jpg_9ba26105-.-4 # lea r8, [rip + W_jpg_9ba26105]
    .byte 0x45,0x84,0xff                       # test r15b, r15b
    .byte 0x4c,0x0f,0x45,0xc0                  # cmovne r8, rax
    .byte 0x48,0x8d,0x84,0x24,0xf0,0x00,0x00,0x00 # lea rax, [rsp + 240]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb9,0x52,0x00,0x00,0x00        # mov r9d, 82
    .byte 0xe8 ; .long encode_memory_with_factory-.-4 # call encode_memory_with_factory
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 240]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x41,0x20,0xd0                       # and r8b, dl
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB19_70
    .byte 0x41,0x0f,0xb6,0xd7                  # movzx edx, r15b
    .byte 0x4c,0x8b,0x84,0x24,0x88,0x00,0x00,0x00 # mov r8, qword ptr [rsp + 136]
    .byte 0x4c,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], r8
    .byte 0x66,0x89,0x5c,0x24,0x40             # mov word ptr [rsp + 64], bx
    .byte 0x44,0x89,0x74,0x24,0x30             # mov dword ptr [rsp + 48], r14d
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x66,0x89,0x54,0x24,0x38             # mov word ptr [rsp + 56], dx
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 400]
    .byte 0x48,0x8b,0x54,0x24,0x68             # mov rdx, qword ptr [rsp + 104]
    .byte 0x4c,0x8b,0x44,0x24,0x78             # mov r8, qword ptr [rsp + 120]
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0xe8 ; .long xthumb_cache_store-.-4  # call xthumb_cache_store
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long free-.-4                # call free
.LBB19_70:
    .byte 0x44,0x0f,0xb6,0x7c,0x24,0x54        # movzx r15d, byte ptr [rsp + 84]
.LBB19_71:
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x45,0x84,0xff                       # test r15b, r15b
    .byte 0x48,0x8b,0x5c,0x24,0x70             # mov rbx, qword ptr [rsp + 112]
    jne .LBB19_81
    .byte 0x45,0x39,0xec                       # cmp r12d, r13d
    .byte 0x0f,0x96,0xc0                       # setbe al
    .byte 0x41,0x39,0xee                       # cmp r14d, ebp
    .byte 0x0f,0x96,0xc1                       # setbe cl
    .byte 0x84,0xc8                            # test al, cl
    jne .LBB19_80
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x41,0x0f,0x2a,0xc5             # cvtsi2sd xmm0, r13d
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x41,0x0f,0x2a,0xcc             # cvtsi2sd xmm1, r12d
    .byte 0x0f,0x57,0xd2                       # xorps xmm2, xmm2
    .byte 0xf2,0x0f,0x2a,0xd5                  # cvtsi2sd xmm2, ebp
    .byte 0xf2,0x41,0x0f,0x2a,0xde             # cvtsi2sd xmm3, r14d
    .byte 0x66,0x0f,0x14,0xc2                  # unpcklpd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x14,0xd3                  # unpcklpd xmm2, xmm3
    .byte 0x66,0x0f,0x5e,0xc2                  # divpd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x15,0xd0                  # unpckhpd xmm2, xmm0
    .byte 0xf2,0x0f,0x5d,0xc2                  # minsd xmm0, xmm2
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0xf2,0x0f,0x10,0x15 ; .long __real@3fe0000000000000-.-4 # movsd xmm2, qword ptr [rip + 0.5]
    .byte 0xf2,0x0f,0x58,0xca                  # addsd xmm1, xmm2
    .byte 0xf2,0x0f,0x2c,0xc1                  # cvttsd2si eax, xmm1
    .byte 0xf2,0x0f,0x59,0xc3                  # mulsd xmm0, xmm3
    .byte 0xf2,0x0f,0x58,0xc2                  # addsd xmm0, xmm2
    .byte 0xf2,0x0f,0x2c,0xc8                  # cvttsd2si ecx, xmm0
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x0f,0x4d,0xd0                       # cmovge edx, eax
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    .byte 0x44,0x0f,0x4d,0xc1                  # cmovge r8d, ecx
    .byte 0x41,0x39,0xc5                       # cmp r13d, eax
    .byte 0x41,0x0f,0x4c,0xd5                  # cmovl edx, r13d
    .byte 0x39,0xcd                            # cmp ebp, ecx
    .byte 0x44,0x0f,0x4c,0xc5                  # cmovl r8d, ebp
    jmp .LBB19_81
.LBB19_74:
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB19_79
.LBB19_5:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    jmp .LBB19_116
.LBB19_76:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    jmp .LBB19_112
.LBB19_77:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x49,0x81,0xfc,0x00,0x00,0x01,0x00   # cmp r12, 65536
    .byte 0x0f,0x93,0xc1                       # setae cl
    .byte 0x49,0x81,0xfc,0x00,0x00,0x04,0x00   # cmp r12, 262144
    .byte 0xba,0x00,0x00,0x04,0x00             # mov edx, 262144
    .byte 0x4c,0x0f,0x43,0xe2                  # cmovae r12, rdx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0x84,0xc8                            # test al, cl
    .byte 0x4c,0x0f,0x44,0xe2                  # cmove r12, rdx
    je .LBB19_100
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 400]
    jmp .LBB19_101
.LBB19_79:
    .byte 0x49,0x8b,0x06                       # mov rax, qword ptr [r14]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    jmp .LBB19_116
.LBB19_80:
    .byte 0x44,0x89,0xe2                       # mov edx, r12d
    .byte 0x45,0x89,0xf0                       # mov r8d, r14d
.LBB19_81:
    .byte 0x3b,0x16                            # cmp edx, dword ptr [rsi]
    jne .LBB19_84
    .byte 0x44,0x3b,0x46,0x04                  # cmp r8d, dword ptr [rsi + 4]
    jne .LBB19_84
    .byte 0x49,0x89,0xf7                       # mov r15, rsi
    jmp .LBB19_87
.LBB19_84:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long downscale_bgra_fast-.-4 # call downscale_bgra_fast
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x39,0xf0                       # cmp rax, rsi
    .byte 0x4c,0x8b,0x74,0x24,0x58             # mov r14, qword ptr [rsp + 88]
    je .LBB19_88
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LBB19_88
.LBB19_86:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x8b,0x5c,0x24,0x70             # mov rbx, qword ptr [rsp + 112]
.LBB19_87:
    .byte 0x4c,0x8b,0x74,0x24,0x58             # mov r14, qword ptr [rsp + 88]
.LBB19_88:
    .byte 0x4c,0x39,0xff                       # cmp rdi, r15
    je .LBB19_114
    .byte 0x48,0x39,0xf7                       # cmp rdi, rsi
    je .LBB19_114
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LBB19_114
.LBB19_91:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 192], 0
.LBB19_92:
    .byte 0x8b,0x44,0x24,0x54                  # mov eax, dword ptr [rsp + 84]
    .byte 0x3d,0x01,0x01,0x00,0x00             # cmp eax, 257
    .byte 0x41,0xbc,0x00,0x01,0x00,0x00        # mov r12d, 256
    .byte 0x44,0x0f,0x43,0xe0                  # cmovae r12d, eax
    .byte 0x48,0x8d,0x84,0x24,0xb8,0x00,0x00,0x00 # lea rax, [rsp + 184]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x84,0x24,0xbc,0x00,0x00,0x00 # lea rax, [rsp + 188]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x89,0xf9                            # mov ecx, edi
    .byte 0x44,0x89,0xfa                       # mov edx, r15d
    .byte 0x45,0x89,0xe0                       # mov r8d, r12d
    .byte 0x45,0x89,0xe1                       # mov r9d, r12d
    .byte 0xe8 ; .long fit_thumb_box-.-4       # call fit_thumb_box
    .byte 0x8b,0x84,0x24,0xb8,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 184]
    .byte 0x8b,0x8c,0x24,0xbc,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 188]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x8b,0x54,0x24,0x70             # mov rdx, qword ptr [rsp + 112]
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0x45,0x89,0xf9                       # mov r9d, r15d
    .byte 0xe8 ; .long decode_wic_source_scaled-.-4 # call decode_wic_source_scaled
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_95
    .byte 0x83,0xfe,0x02                       # cmp esi, 2
    jl .LBB19_95
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xf2                            # mov edx, esi
    .byte 0xe8 ; .long apply_exif_orientation-.-4 # call apply_exif_orientation
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8b,0x84,0x24,0x90,0x01,0x00,0x00 # mov r8, qword ptr [rsp + 400]
    .byte 0x4c,0x8b,0x4c,0x24,0x68             # mov r9, qword ptr [rsp + 104]
    jmp .LBB19_96
.LBB19_95:
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x4c,0x8b,0x84,0x24,0x90,0x01,0x00,0x00 # mov r8, qword ptr [rsp + 400]
    .byte 0x4c,0x8b,0x4c,0x24,0x68             # mov r9, qword ptr [rsp + 104]
    je .LBB19_109
.LBB19_96:
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    jle .LBB19_98
    .byte 0x66,0x44,0x89,0x64,0x24,0x40        # mov word ptr [rsp + 64], r12w
    .byte 0x44,0x89,0x74,0x24,0x38             # mov dword ptr [rsp + 56], r14d
    .byte 0x8b,0x84,0x24,0x80,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 128]
    .byte 0x89,0x44,0x24,0x30                  # mov dword ptr [rsp + 48], eax
    .byte 0x4c,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], r15
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x8b,0x94,0x24,0x88,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 136]
    .byte 0xe8 ; .long store_thumb_in_cache-.-4 # call store_thumb_in_cache
.LBB19_98:
    .byte 0x41,0x8b,0x37                       # mov esi, dword ptr [r15]
    .byte 0x41,0x8b,0x7f,0x04                  # mov edi, dword ptr [r15 + 4]
    .byte 0x48,0x8d,0x84,0x24,0xb0,0x00,0x00,0x00 # lea rax, [rsp + 176]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x84,0x24,0xb4,0x00,0x00,0x00 # lea rax, [rsp + 180]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x41,0x89,0xe9                       # mov r9d, ebp
    .byte 0xe8 ; .long fit_thumb_box-.-4       # call fit_thumb_box
    .byte 0x8b,0x94,0x24,0xb4,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 180]
    .byte 0x31,0xd6                            # xor esi, edx
    .byte 0x44,0x8b,0x84,0x24,0xb0,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 176]
    .byte 0x44,0x31,0xc7                       # xor edi, r8d
    .byte 0x09,0xf7                            # or edi, esi
    je .LBB19_110
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long downscale_bgra_fast-.-4 # call downscale_bgra_fast
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x49,0x89,0xf7                       # mov r15, rsi
    jmp .LBB19_110
.LBB19_100:
    .byte 0xb9,0x00,0x00,0x04,0x00             # mov ecx, 262144
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x39,0xf8                       # cmp rax, rdi
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 400]
    je .LBB19_132
.LBB19_101:
    .byte 0x44,0x88,0x84,0x24,0x80,0x00,0x00,0x00 # mov byte ptr [rsp + 128], r8b
    .byte 0x49,0x81,0xfc,0x00,0x00,0x01,0x00   # cmp r12, 65536
    .byte 0xbe,0x00,0x00,0x01,0x00             # mov esi, 65536
    .byte 0x49,0x0f,0x42,0xf4                  # cmovb rsi, r12
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 3
    .byte 0xba,0x00,0x00,0x00,0x80             # mov edx, -2147483648
    .byte 0x41,0xb8,0x07,0x00,0x00,0x00        # mov r8d, 7
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    .byte 0x48,0x89,0x74,0x24,0x70             # mov qword ptr [rsp + 112], rsi
    je .LBB19_104
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0xc7,0x84,0x24,0xf0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 240], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x8c,0x24,0xf0,0x00,0x00,0x00 # lea r9, [rsp + 240]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xf0                       # mov r8d, esi
    .byte 0xff,0x15 ; .long __imp_ReadFile-.-4 # call qword ptr [rip + __imp_ReadFile]
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x85,0xf6                            # test esi, esi
    .byte 0x0f,0x45,0xb4,0x24,0xf0,0x00,0x00,0x00 # cmovne esi, dword ptr [rsp + 240]
    .byte 0x83,0xfe,0x11                       # cmp esi, 17
    jb .LBB19_105
    .byte 0x4c,0x8d,0x84,0x24,0xf0,0x00,0x00,0x00 # lea r8, [rsp + 240]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long fast_jpeg_inspect_buf-.-4 # call fast_jpeg_inspect_buf
    # kill: def $al killed $al def $rax
    jmp .LBB19_106
.LBB19_104:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB19_105:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB19_106:
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xf6,0xd1                            # not cl
    .byte 0x48,0x3b,0x74,0x24,0x70             # cmp rsi, qword ptr [rsp + 112]
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x49,0x81,0xfc,0x01,0x00,0x01,0x00   # cmp r12, 65537
    .byte 0x41,0x0f,0x93,0xc0                  # setae r8b
    .byte 0x41,0x20,0xc8                       # and r8b, cl
    .byte 0x41,0x20,0xd0                       # and r8b, dl
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    jne .LBB19_119
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 400]
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0xe8 ; .long read_file_head-.-4      # call read_file_head
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x83,0xf8,0x11                  # cmp rax, 17
    jb .LBB19_118
    .byte 0x4c,0x8d,0x84,0x24,0xf0,0x00,0x00,0x00 # lea r8, [rsp + 240]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long fast_jpeg_inspect_buf-.-4 # call fast_jpeg_inspect_buf
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    # kill: def $al killed $al def $rax
    jmp .LBB19_119
.LBB19_109:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB19_110:
    .byte 0x4c,0x8b,0x74,0x24,0x58             # mov r14, qword ptr [rsp + 88]
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_112
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB19_112:
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 200]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB19_113:
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 240]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB19_114:
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    jne .LBB19_116
    .byte 0x49,0x8b,0x06                       # mov rax, qword ptr [r14]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB19_116:
    .byte 0x48,0x8b,0x84,0x24,0x20,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 288]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB19_163
    .byte 0x4c,0x89,0xf8                       # mov rax, r15
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x28,0x01,0x00,0x00   # add rsp, 296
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
.LBB19_118:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
.LBB19_119:
    .byte 0x4c,0x89,0x74,0x24,0x58             # mov qword ptr [rsp + 88], r14
    .byte 0x83,0xfe,0x11                       # cmp esi, 17
    .byte 0x0f,0x93,0xc1                       # setae cl
    .byte 0x44,0x8b,0xb4,0x24,0xf8,0x00,0x00,0x00 # mov r14d, dword ptr [rsp + 248]
    .byte 0x45,0x85,0xf6                       # test r14d, r14d
    .byte 0x41,0x0f,0x9f,0xc4                  # setg r12b
    .byte 0x41,0x20,0xcc                       # and r12b, cl
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x41,0x0f,0x45,0xce                  # cmovne ecx, r14d
    .byte 0x89,0x4c,0x24,0x70                  # mov dword ptr [rsp + 112], ecx
    .byte 0x48,0x8b,0xb4,0x24,0x08,0x01,0x00,0x00 # mov rsi, qword ptr [rsp + 264]
    .byte 0x48,0x83,0xfe,0x41                  # cmp rsi, 65
    .byte 0x0f,0x93,0xc1                       # setae cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB19_129
    .byte 0x48,0x8b,0x8c,0x24,0x00,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 256]
    .byte 0x48,0x01,0xd1                       # add rcx, rdx
    .byte 0x4c,0x8d,0x84,0x24,0xc8,0x00,0x00,0x00 # lea r8, [rsp + 200]
    .byte 0x48,0x89,0x8c,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rcx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long fast_jpeg_inspect_buf-.-4 # call fast_jpeg_inspect_buf
    .byte 0x44,0x8b,0x84,0x24,0xc8,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 200]
    .byte 0x44,0x8b,0x8c,0x24,0xcc,0x00,0x00,0x00 # mov r9d, dword ptr [rsp + 204]
    .byte 0x41,0x83,0xf8,0x60                  # cmp r8d, 96
    .byte 0x0f,0x9d,0xc1                       # setge cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x41,0x83,0xf9,0x60                  # cmp r9d, 96
    .byte 0x0f,0x9d,0xc0                       # setge al
    .byte 0x20,0xc8                            # and al, cl
    .byte 0x3c,0x01                            # cmp al, 1
    jne .LBB19_159
    .byte 0x8b,0x44,0x24,0x54                  # mov eax, dword ptr [rsp + 84]
    .byte 0xd1,0xe8                            # shr eax
    .byte 0x41,0x39,0xc0                       # cmp r8d, eax
    .byte 0x0f,0x92,0xc1                       # setb cl
    .byte 0x41,0x39,0xc1                       # cmp r9d, eax
    .byte 0x0f,0x92,0xc0                       # setb al
    .byte 0x84,0xc1                            # test cl, al
    jne .LBB19_159
    .byte 0x8b,0x8c,0x24,0xf0,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 240]
    .byte 0x44,0x8b,0xbc,0x24,0xf4,0x00,0x00,0x00 # mov r15d, dword ptr [rsp + 244]
    .byte 0x89,0x4c,0x24,0x64                  # mov dword ptr [rsp + 100], ecx
    .byte 0x44,0x89,0xfa                       # mov edx, r15d
    .byte 0x44,0x89,0x8c,0x24,0x94,0x00,0x00,0x00 # mov dword ptr [rsp + 148], r9d
    .byte 0x44,0x8b,0x8c,0x24,0x94,0x00,0x00,0x00 # mov r9d, dword ptr [rsp + 148]
    .byte 0x44,0x89,0x84,0x24,0xa4,0x00,0x00,0x00 # mov dword ptr [rsp + 164], r8d
    .byte 0xe8 ; .long aspect_matches-.-4      # call aspect_matches
    .byte 0x84,0xc0                            # test al, al
    je .LBB19_159
    .byte 0x0f,0xb6,0x0d ; .long g_settings+821-.-4 # movzx ecx, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x8b,0x84,0x24,0xfc,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 252]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x41,0x0f,0x4e,0xc6                  # cmovle eax, r14d
    .byte 0x84,0xc9                            # test cl, cl
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x0f,0x45,0xd0                       # cmovne edx, eax
    .byte 0x48,0x89,0x94,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rdx
    .byte 0x8d,0x42,0xfa                       # lea eax, [rdx - 6]
    .byte 0xa9,0xfd,0xff,0xff,0xff             # test eax, -3
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB19_147
    .byte 0x41,0x83,0xfe,0x08                  # cmp r14d, 8
    je .LBB19_126
    .byte 0x8b,0x4c,0x24,0x64                  # mov ecx, dword ptr [rsp + 100]
    .byte 0x41,0x83,0xfe,0x06                  # cmp r14d, 6
    jne .LBB19_127
.LBB19_126:
    .byte 0x44,0x89,0xf9                       # mov ecx, r15d
.LBB19_127:
    .byte 0x41,0x83,0xfe,0x06                  # cmp r14d, 6
    .byte 0x89,0x8c,0x24,0x90,0x00,0x00,0x00   # mov dword ptr [rsp + 144], ecx
    je .LBB19_149
    .byte 0x41,0x83,0xfe,0x08                  # cmp r14d, 8
    je .LBB19_149
    jmp .LBB19_148
.LBB19_129:
    .byte 0x80,0xbc,0x24,0x80,0x00,0x00,0x00,0x00 # cmp byte ptr [rsp + 128], 0
    jne .LBB19_131
.LBB19_130:
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0xe8 ; .long free-.-4                # call free
.LBB19_131:
    .byte 0x40,0xb6,0x01                       # mov sil, 1
    .byte 0x4c,0x8b,0x74,0x24,0x58             # mov r14, qword ptr [rsp + 88]
    jmp .LBB19_42
.LBB19_132:
    .byte 0x40,0xb6,0x01                       # mov sil, 1
    jmp .LBB19_41
.LBB19_133:
    .byte 0x48,0x89,0xca                       # mov rdx, rcx
    .byte 0x48,0x83,0xe2,0xfe                  # and rdx, -2
    .byte 0x31,0xc0                            # xor eax, eax
.LBB19_134:  # inner loop
    .byte 0x4d,0x8b,0x47,0x10                  # mov r8, qword ptr [r15 + 16]
    .byte 0x45,0x0f,0xb6,0x0c,0x80             # movzx r9d, byte ptr [r8 + 4*rax]
    .byte 0x45,0x0f,0xb6,0x54,0x80,0x02        # movzx r10d, byte ptr [r8 + 4*rax + 2]
    .byte 0x45,0x88,0x14,0x80                  # mov byte ptr [r8 + 4*rax], r10b
    .byte 0x45,0x88,0x4c,0x80,0x02             # mov byte ptr [r8 + 4*rax + 2], r9b
    .byte 0x4d,0x8b,0x47,0x10                  # mov r8, qword ptr [r15 + 16]
    .byte 0x45,0x0f,0xb6,0x4c,0x80,0x04        # movzx r9d, byte ptr [r8 + 4*rax + 4]
    .byte 0x45,0x0f,0xb6,0x54,0x80,0x06        # movzx r10d, byte ptr [r8 + 4*rax + 6]
    .byte 0x45,0x88,0x54,0x80,0x04             # mov byte ptr [r8 + 4*rax + 4], r10b
    .byte 0x45,0x88,0x4c,0x80,0x06             # mov byte ptr [r8 + 4*rax + 6], r9b
    .byte 0x48,0x83,0xc0,0x02                  # add rax, 2
    .byte 0x48,0x39,0xc2                       # cmp rdx, rax
    jne .LBB19_134
    .byte 0xf6,0xc1,0x01                       # test cl, 1
    .byte 0x49,0x89,0xfa                       # mov r10, rdi
    je .LBB19_137
.LBB19_136:
    .byte 0x49,0x8b,0x4f,0x10                  # mov rcx, qword ptr [r15 + 16]
    .byte 0x0f,0xb6,0x14,0x81                  # movzx edx, byte ptr [rcx + 4*rax]
    .byte 0x44,0x0f,0xb6,0x44,0x81,0x02        # movzx r8d, byte ptr [rcx + 4*rax + 2]
    .byte 0x44,0x88,0x04,0x81                  # mov byte ptr [rcx + 4*rax], r8b
    .byte 0x88,0x54,0x81,0x02                  # mov byte ptr [rcx + 4*rax + 2], dl
.LBB19_137:
    .byte 0x48,0x8b,0x8c,0x24,0xb8,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 440]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_139
    .byte 0x8b,0x84,0x24,0xc8,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 200]
    .byte 0x89,0x01                            # mov dword ptr [rcx], eax
.LBB19_139:
    .byte 0x48,0x8b,0x94,0x24,0xc0,0x01,0x00,0x00 # mov rdx, qword ptr [rsp + 448]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    je .LBB19_141
    .byte 0x8b,0x84,0x24,0xc0,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 192]
    .byte 0x89,0x02                            # mov dword ptr [rdx], eax
.LBB19_141:
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    jle .LBB19_146
    .byte 0x0f,0xb6,0x84,0x24,0xbc,0x00,0x00,0x00 # movzx eax, byte ptr [rsp + 188]
    .byte 0xf6,0xd0                            # not al
    .byte 0x8b,0x94,0x24,0x1c,0x01,0x00,0x00   # mov edx, dword ptr [rsp + 284]
    .byte 0x81,0xfa,0x1d,0x02,0x00,0x00        # cmp edx, 541
    .byte 0x41,0x0f,0x9c,0xc0                  # setl r8b
    .byte 0x41,0x20,0xc0                       # and r8b, al
    .byte 0x8b,0x84,0x24,0x18,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 280]
    .byte 0x3d,0x1d,0x02,0x00,0x00             # cmp eax, 541
    .byte 0x41,0x0f,0x9c,0xc1                  # setl r9b
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 240]
    .byte 0x48,0x81,0xf9,0x01,0xc0,0x00,0x00   # cmp rcx, 49153
    .byte 0x41,0x0f,0x92,0xc2                  # setb r10b
    .byte 0x45,0x20,0xca                       # and r10b, r9b
    .byte 0x45,0x20,0xc2                       # and r10b, r8b
    .byte 0x41,0x80,0xfa,0x01                  # cmp r10b, 1
    jne .LBB19_144
    .byte 0x39,0xc2                            # cmp edx, eax
    .byte 0x0f,0x4f,0xc2                       # cmovg eax, edx
    .byte 0x8b,0x94,0x24,0xc0,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 192]
    .byte 0x44,0x8b,0x84,0x24,0xc8,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 200]
    .byte 0x4c,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov r9, qword ptr [rsp + 136]
    .byte 0x4c,0x89,0x4c,0x24,0x48             # mov qword ptr [rsp + 72], r9
    .byte 0x89,0x54,0x24,0x30                  # mov dword ptr [rsp + 48], edx
    .byte 0x44,0x89,0x44,0x24,0x28             # mov dword ptr [rsp + 40], r8d
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x66,0x89,0x44,0x24,0x40             # mov word ptr [rsp + 64], ax
    .byte 0x66,0xc7,0x44,0x24,0x38,0x00,0x00   # mov word ptr [rsp + 56], 0
    .byte 0x4c,0x89,0xd9                       # mov rcx, r11
    .byte 0x48,0x8b,0x54,0x24,0x68             # mov rdx, qword ptr [rsp + 104]
    .byte 0x4c,0x8b,0x44,0x24,0x78             # mov r8, qword ptr [rsp + 120]
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long xthumb_cache_store-.-4  # call xthumb_cache_store
    jmp .LBB19_145
.LBB19_144:
    .byte 0x8b,0x84,0x24,0xc0,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 192]
    .byte 0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 200]
    .byte 0x8b,0x54,0x24,0x54                  # mov edx, dword ptr [rsp + 84]
    .byte 0x66,0x89,0x54,0x24,0x40             # mov word ptr [rsp + 64], dx
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x89,0x4c,0x24,0x30                  # mov dword ptr [rsp + 48], ecx
    .byte 0x4c,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], r15
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8b,0x94,0x24,0x88,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 136]
    .byte 0x4d,0x89,0xd8                       # mov r8, r11
    .byte 0x4c,0x8b,0x4c,0x24,0x68             # mov r9, qword ptr [rsp + 104]
    .byte 0xe8 ; .long store_thumb_in_cache-.-4 # call store_thumb_in_cache
.LBB19_145:
    .byte 0x49,0x89,0xfa                       # mov r10, rdi
.LBB19_146:
    .byte 0x4c,0x89,0xd1                       # mov rcx, r10
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB19_114
.LBB19_147:
    .byte 0x8b,0x4c,0x24,0x64                  # mov ecx, dword ptr [rsp + 100]
    .byte 0x89,0x8c,0x24,0x90,0x00,0x00,0x00   # mov dword ptr [rsp + 144], ecx
.LBB19_148:
    .byte 0x44,0x89,0x7c,0x24,0x64             # mov dword ptr [rsp + 100], r15d
.LBB19_149:
    .byte 0x84,0xc0                            # test al, al
    .byte 0x45,0x89,0xe9                       # mov r9d, r13d
    .byte 0x44,0x0f,0x45,0xcd                  # cmovne r9d, ebp
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x41,0x0f,0x45,0xc5                  # cmovne eax, r13d
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x8b,0x94,0x24,0x98,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 152]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long decode_memory_blob_scaled-.-4 # call decode_memory_blob_scaled
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x44,0x8b,0x84,0x24,0x94,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 148]
    .byte 0x44,0x8b,0x8c,0x24,0xa4,0x00,0x00,0x00 # mov r9d, dword ptr [rsp + 164]
    je .LBB19_159
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8b,0xa4,0x24,0xa8,0x00,0x00,0x00 # mov r12, qword ptr [rsp + 168]
    .byte 0x41,0x83,0xfc,0x02                  # cmp r12d, 2
    jl .LBB19_152
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x44,0x89,0xe2                       # mov edx, r12d
    .byte 0xe8 ; .long apply_exif_orientation-.-4 # call apply_exif_orientation
    .byte 0x44,0x8b,0x8c,0x24,0xa4,0x00,0x00,0x00 # mov r9d, dword ptr [rsp + 164]
    .byte 0x44,0x8b,0x84,0x24,0x94,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 148]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
.LBB19_152:
    .byte 0x48,0x8b,0x44,0x24,0x68             # mov rax, qword ptr [rsp + 104]
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 448]
    .byte 0x48,0x8b,0x94,0x24,0xb8,0x01,0x00,0x00 # mov rdx, qword ptr [rsp + 440]
    .byte 0x44,0x8b,0x94,0x24,0x90,0x00,0x00,0x00 # mov r10d, dword ptr [rsp + 144]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB19_154
    .byte 0x44,0x89,0x12                       # mov dword ptr [rdx], r10d
.LBB19_154:
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x4c,0x8b,0x74,0x24,0x58             # mov r14, qword ptr [rsp + 88]
    je .LBB19_156
    .byte 0x8b,0x54,0x24,0x64                  # mov edx, dword ptr [rsp + 100]
    .byte 0x89,0x11                            # mov dword ptr [rcx], edx
.LBB19_156:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jle .LBB19_161
    .byte 0x41,0x83,0xfc,0x02                  # cmp r12d, 2
    .byte 0x0f,0x9c,0xc0                       # setl al
    .byte 0x41,0x81,0xf9,0x1d,0x02,0x00,0x00   # cmp r9d, 541
    .byte 0x0f,0x92,0xc1                       # setb cl
    .byte 0x41,0x81,0xf8,0x1d,0x02,0x00,0x00   # cmp r8d, 541
    .byte 0x0f,0x92,0xc2                       # setb dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x48,0x81,0xfe,0x01,0xc0,0x00,0x00   # cmp rsi, 49153
    .byte 0x0f,0x92,0xc1                       # setb cl
    .byte 0x20,0xd1                            # and cl, dl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB19_160
    .byte 0x45,0x39,0xc1                       # cmp r9d, r8d
    .byte 0x45,0x0f,0x47,0xc1                  # cmova r8d, r9d
    .byte 0x48,0x8b,0x84,0x24,0x88,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 136]
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x8b,0x44,0x24,0x64                  # mov eax, dword ptr [rsp + 100]
    .byte 0x89,0x44,0x24,0x30                  # mov dword ptr [rsp + 48], eax
    .byte 0x44,0x89,0x54,0x24,0x28             # mov dword ptr [rsp + 40], r10d
    .byte 0x89,0x74,0x24,0x20                  # mov dword ptr [rsp + 32], esi
    .byte 0x66,0x44,0x89,0x44,0x24,0x40        # mov word ptr [rsp + 64], r8w
    .byte 0x66,0xc7,0x44,0x24,0x38,0x00,0x00   # mov word ptr [rsp + 56], 0
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 400]
    .byte 0x48,0x8b,0x54,0x24,0x68             # mov rdx, qword ptr [rsp + 104]
    .byte 0x4c,0x8b,0x44,0x24,0x78             # mov r8, qword ptr [rsp + 120]
    .byte 0x4c,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov r9, qword ptr [rsp + 152]
    .byte 0xe8 ; .long xthumb_cache_store-.-4  # call xthumb_cache_store
    jmp .LBB19_161
.LBB19_159:
    .byte 0x80,0xbc,0x24,0x80,0x00,0x00,0x00,0x00 # cmp byte ptr [rsp + 128], 0
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    je .LBB19_130
    jmp .LBB19_131
.LBB19_160:
    .byte 0x8b,0x44,0x24,0x54                  # mov eax, dword ptr [rsp + 84]
    .byte 0x66,0x89,0x44,0x24,0x40             # mov word ptr [rsp + 64], ax
    .byte 0x8b,0x44,0x24,0x64                  # mov eax, dword ptr [rsp + 100]
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x44,0x89,0x54,0x24,0x30             # mov dword ptr [rsp + 48], r10d
    .byte 0x4c,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], r15
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8b,0x94,0x24,0x88,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 136]
    .byte 0x4c,0x8b,0x84,0x24,0x90,0x01,0x00,0x00 # mov r8, qword ptr [rsp + 400]
    .byte 0x4c,0x8b,0x4c,0x24,0x68             # mov r9, qword ptr [rsp + 104]
    .byte 0xe8 ; .long store_thumb_in_cache-.-4 # call store_thumb_in_cache
.LBB19_161:
    .byte 0x80,0xbc,0x24,0x80,0x00,0x00,0x00,0x00 # cmp byte ptr [rsp + 128], 0
    jne .LBB19_114
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB19_114
.LBB19_163:
    .byte 0x48,0x8b,0x8c,0x24,0x20,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 288]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# decode_memory_blob_scaled(factory, blob, blob_len, max_w, max_h)
    .def decode_memory_blob_scaled; .scl 3; .type 32; .endef
    .p2align 2
decode_memory_blob_scaled:
    .seh_proc decode_memory_blob_scaled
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
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x49,0x83,0xf8,0x10                  # cmp r8, 16
    .byte 0x0f,0x92,0xc1                       # setb cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB20_1
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x44,0x89,0xcd                       # mov ebp, r9d
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x48,0x8d,0x54,0x24,0x48             # lea rdx, [rsp + 72]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x50,0x70                       # call qword ptr [rax + 112]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB20_1
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0xff,0x90,0x80,0x00,0x00,0x00        # call qword ptr [rax + 128]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB20_12
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x48,0x8b,0x54,0x24,0x48             # mov rdx, qword ptr [rsp + 72]
    .byte 0x48,0x8d,0x4c,0x24,0x40             # lea rcx, [rsp + 64]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x50,0x20                       # call qword ptr [rax + 32]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB20_16
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x4c,0x8d,0x44,0x24,0x38             # lea r8, [rsp + 56]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x50,0x68                       # call qword ptr [rax + 104]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB20_15
    .byte 0xc7,0x44,0x24,0x34,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x54,0x24,0x34             # lea rdx, [rsp + 52]
    .byte 0x4c,0x8d,0x44,0x24,0x30             # lea r8, [rsp + 48]
    .byte 0xff,0x50,0x18                       # call qword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x99,0xc0                       # setns al
    .byte 0x44,0x8b,0x44,0x24,0x34             # mov r8d, dword ptr [rsp + 52]
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x44,0x8b,0x4c,0x24,0x30             # mov r9d, dword ptr [rsp + 48]
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB20_13
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    .byte 0x0f,0x9e,0xc0                       # setle al
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    .byte 0x0f,0x9e,0xc1                       # setle cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x41,0xba,0x01,0x00,0x00,0x00        # mov r10d, 1
    jne .LBB20_10
    .byte 0x83,0xfd,0x11                       # cmp ebp, 17
    .byte 0xb8,0x10,0x00,0x00,0x00             # mov eax, 16
    .byte 0x0f,0x4c,0xe8                       # cmovl ebp, eax
    .byte 0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 160]
    .byte 0x83,0xf9,0x11                       # cmp ecx, 17
    .byte 0x0f,0x4d,0xc1                       # cmovge eax, ecx
    .byte 0x41,0x39,0xe8                       # cmp r8d, ebp
    .byte 0x0f,0x96,0xc2                       # setbe dl
    .byte 0x41,0x39,0xc1                       # cmp r9d, eax
    .byte 0x41,0x0f,0x96,0xc3                  # setbe r11b
    .byte 0x44,0x89,0xc1                       # mov ecx, r8d
    .byte 0x45,0x89,0xca                       # mov r10d, r9d
    .byte 0x44,0x84,0xda                       # test dl, r11b
    jne .LBB20_10
    .byte 0xf2,0x0f,0x2a,0xc5                  # cvtsi2sd xmm0, ebp
    .byte 0xf2,0x41,0x0f,0x2a,0xc8             # cvtsi2sd xmm1, r8d
    .byte 0xf2,0x0f,0x2a,0xd0                  # cvtsi2sd xmm2, eax
    .byte 0xf2,0x41,0x0f,0x2a,0xd9             # cvtsi2sd xmm3, r9d
    .byte 0x66,0x0f,0x14,0xc2                  # unpcklpd xmm0, xmm2
    .byte 0x66,0x0f,0x14,0xcb                  # unpcklpd xmm1, xmm3
    .byte 0x66,0x0f,0x5e,0xc1                  # divpd xmm0, xmm1
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x15,0xd0                  # unpckhpd xmm2, xmm0
    .byte 0xf2,0x0f,0x5d,0xc2                  # minsd xmm0, xmm2
    .byte 0x66,0x0f,0x14,0xc0                  # unpcklpd xmm0, xmm0
    .byte 0x66,0x0f,0x59,0xc1                  # mulpd xmm0, xmm1
    .byte 0x66,0x0f,0x58,0x05 ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # addpd xmm0, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0xf2,0x0f,0x2c,0xd0                  # cvttsd2si edx, xmm0
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0xf2,0x44,0x0f,0x2c,0xd8             # cvttsd2si r11d, xmm0
    .byte 0x83,0xfa,0x02                       # cmp edx, 2
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x0f,0x4d,0xca                       # cmovge ecx, edx
    .byte 0x41,0xba,0x01,0x00,0x00,0x00        # mov r10d, 1
    .byte 0x41,0x83,0xfb,0x02                  # cmp r11d, 2
    .byte 0x45,0x0f,0x4d,0xd3                  # cmovge r10d, r11d
    .byte 0x39,0xd5                            # cmp ebp, edx
    .byte 0x0f,0x4c,0xcd                       # cmovl ecx, ebp
    .byte 0x44,0x39,0xd8                       # cmp eax, r11d
    .byte 0x44,0x0f,0x4c,0xd0                  # cmovl r10d, eax
.LBB20_10:
    .byte 0x48,0x8b,0x54,0x24,0x38             # mov rdx, qword ptr [rsp + 56]
    .byte 0x44,0x89,0x54,0x24,0x28             # mov dword ptr [rsp + 40], r10d
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long decode_wic_source_scaled-.-4 # call decode_wic_source_scaled
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    jmp .LBB20_14
.LBB20_1:
    .byte 0x31,0xff                            # xor edi, edi
    jmp .LBB20_17
.LBB20_12:
    .byte 0x31,0xff                            # xor edi, edi
    jmp .LBB20_16
.LBB20_13:
    .byte 0x31,0xff                            # xor edi, edi
.LBB20_14:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB20_15:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB20_16:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB20_17:
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB20_19
    .byte 0x48,0x89,0xf8                       # mov rax, rdi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x58                  # add rsp, 88
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB20_19:
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# aspect_matches(w1, h1, w2, h2)
    .def aspect_matches; .scl 3; .type 32; .endef
    .globl __real@3ff3851eb851eb85

    .section .rdata,"dr",discard,__real@3ff3851eb851eb85
    .p2align 3, 0x0
__real@3ff3851eb851eb85:
    .quad 0x3ff3851eb851eb85              # double 1.22
    .text
    .p2align 2
aspect_matches:
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x0f,0x9e,0xc0                       # setle al
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x41,0x0f,0x9e,0xc2                  # setle r10b
    .byte 0x41,0x08,0xc2                       # or r10b, al
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    .byte 0x0f,0x9e,0xc0                       # setle al
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    .byte 0x41,0x0f,0x9e,0xc3                  # setle r11b
    .byte 0x41,0x08,0xc3                       # or r11b, al
    .byte 0x45,0x08,0xd3                       # or r11b, r10b
    je .LBB21_2
    .byte 0x31,0xc0                            # xor eax, eax
    # kill: def $al killed $al killed $eax
    .byte 0xc3                                 # ret
.LBB21_2:
    .byte 0xf2,0x0f,0x2a,0xc1                  # cvtsi2sd xmm0, ecx
    .byte 0xf2,0x0f,0x2a,0xca                  # cvtsi2sd xmm1, edx
    .byte 0xf2,0x41,0x0f,0x2a,0xd0             # cvtsi2sd xmm2, r8d
    .byte 0x66,0x0f,0x14,0xc2                  # unpcklpd xmm0, xmm2
    .byte 0x0f,0x57,0xd2                       # xorps xmm2, xmm2
    .byte 0xf2,0x41,0x0f,0x2a,0xd1             # cvtsi2sd xmm2, r9d
    .byte 0x66,0x0f,0x14,0xca                  # unpcklpd xmm1, xmm2
    .byte 0x66,0x0f,0x5e,0xc1                  # divpd xmm0, xmm1
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
    .byte 0x66,0x0f,0x15,0xc8                  # unpckhpd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0xc6,0xd0,0x01             # shufpd xmm2, xmm0, 1
    .byte 0xf2,0x0f,0xc2,0xc8,0x01             # cmpltsd xmm1, xmm0
    .byte 0x66,0x0f,0x5e,0xc2                  # divpd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x54,0xd0                  # andpd xmm2, xmm0
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0x66,0x0f,0x55,0xc8                  # andnpd xmm1, xmm0
    .byte 0x66,0x0f,0x56,0xca                  # orpd xmm1, xmm2
    .byte 0xf2,0x0f,0x10,0x05 ; .long __real@3ff3851eb851eb85-.-4 # movsd xmm0, qword ptr [rip + 1.22]
    .byte 0x66,0x0f,0x2e,0xc1                  # ucomisd xmm0, xmm1
    .byte 0x0f,0x93,0xc0                       # setae al
    # kill: def $al killed $al killed $eax
    .byte 0xc3                                 # ret

# store_thumb_in_cache(factory, io_evt, path, file_size, mtime, oriented_img, orig_w, orig_h, max_px)
    .def store_thumb_in_cache; .scl 3; .type 32; .endef
    .p2align 2
store_thumb_in_cache:
    .seh_proc store_thumb_in_cache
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
    .byte 0x48,0x83,0xec,0x68                  # sub rsp, 104
    .seh_stackalloc 104
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x60             # mov qword ptr [rsp + 96], rax
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    jle .LBB22_3
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x49,0x89,0xce                       # mov r14, rcx
    .byte 0x4c,0x8b,0xbc,0x24,0xc8,0x00,0x00,0x00 # mov r15, qword ptr [rsp + 200]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long img_has_transparency-.-4 # call img_has_transparency
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0x8d,0x05 ; .long W_png_b6f8b36b-.-4 # lea rax, [rip + W_png_b6f8b36b]
    .byte 0x4c,0x8d,0x05 ; .long W_jpg_9ba26105-.-4 # lea r8, [rip + W_jpg_9ba26105]
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    .byte 0x4c,0x0f,0x45,0xc0                  # cmovne r8, rax
    .byte 0x48,0x8d,0x44,0x24,0x58             # lea rax, [rsp + 88]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x52,0x00,0x00,0x00        # mov r9d, 82
    .byte 0xe8 ; .long encode_memory_with_factory-.-4 # call encode_memory_with_factory
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x41,0x20,0xd0                       # and r8b, dl
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB22_3
    .byte 0x0f,0xb7,0x94,0x24,0xe0,0x00,0x00,0x00 # movzx edx, word ptr [rsp + 224]
    .byte 0x44,0x8b,0x8c,0x24,0xd8,0x00,0x00,0x00 # mov r9d, dword ptr [rsp + 216]
    .byte 0x44,0x8b,0x94,0x24,0xd0,0x00,0x00,0x00 # mov r10d, dword ptr [rsp + 208]
    .byte 0x4c,0x8b,0x84,0x24,0xc0,0x00,0x00,0x00 # mov r8, qword ptr [rsp + 192]
    .byte 0x44,0x0f,0xb6,0xdd                  # movzx r11d, bpl
    .byte 0x48,0x89,0x5c,0x24,0x48             # mov qword ptr [rsp + 72], rbx
    .byte 0x66,0x89,0x54,0x24,0x40             # mov word ptr [rsp + 64], dx
    .byte 0x44,0x89,0x4c,0x24,0x30             # mov dword ptr [rsp + 48], r9d
    .byte 0x44,0x89,0x54,0x24,0x28             # mov dword ptr [rsp + 40], r10d
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x66,0x44,0x89,0x5c,0x24,0x38        # mov word ptr [rsp + 56], r11w
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long xthumb_cache_store-.-4  # call xthumb_cache_store
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long free-.-4                # call free
.LBB22_3:
    .byte 0x48,0x8b,0x44,0x24,0x60             # mov rax, qword ptr [rsp + 96]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB22_5
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x68                  # add rsp, 104
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB22_5:
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fit_thumb_box(sw, sh, max_w, max_h, out_dw, out_dh)
    .def fit_thumb_box; .scl 3; .type 32; .endef
    .p2align 2
fit_thumb_box:
    .seh_proc fit_thumb_box
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .seh_endprologue
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x4c,0x8b,0x54,0x24,0x40             # mov r10, qword ptr [rsp + 64]
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0x0f,0x9e,0xc3                  # setle r11b
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x0f,0x9e,0xc3                       # setle bl
    .byte 0x44,0x08,0xdb                       # or bl, r11b
    .byte 0xbe,0x01,0x00,0x00,0x00             # mov esi, 1
    .byte 0xbf,0x01,0x00,0x00,0x00             # mov edi, 1
    jne .LBB23_4
    .byte 0x41,0x83,0xf8,0x11                  # cmp r8d, 17
    .byte 0x41,0xbb,0x10,0x00,0x00,0x00        # mov r11d, 16
    .byte 0x45,0x0f,0x4c,0xc3                  # cmovl r8d, r11d
    .byte 0x41,0x83,0xf9,0x11                  # cmp r9d, 17
    .byte 0x45,0x0f,0x4d,0xd9                  # cmovge r11d, r9d
    .byte 0x44,0x39,0xc1                       # cmp ecx, r8d
    .byte 0x41,0x0f,0x96,0xc1                  # setbe r9b
    .byte 0x44,0x39,0xda                       # cmp edx, r11d
    .byte 0x0f,0x96,0xc3                       # setbe bl
    .byte 0x41,0x84,0xd9                       # test r9b, bl
    jne .LBB23_2
    .byte 0xf2,0x41,0x0f,0x2a,0xc0             # cvtsi2sd xmm0, r8d
    .byte 0xf2,0x0f,0x2a,0xc9                  # cvtsi2sd xmm1, ecx
    .byte 0xf2,0x41,0x0f,0x2a,0xd3             # cvtsi2sd xmm2, r11d
    .byte 0xf2,0x0f,0x2a,0xda                  # cvtsi2sd xmm3, edx
    .byte 0x66,0x0f,0x14,0xc2                  # unpcklpd xmm0, xmm2
    .byte 0x66,0x0f,0x14,0xcb                  # unpcklpd xmm1, xmm3
    .byte 0x66,0x0f,0x5e,0xc1                  # divpd xmm0, xmm1
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x15,0xd0                  # unpckhpd xmm2, xmm0
    .byte 0xf2,0x0f,0x5d,0xc2                  # minsd xmm0, xmm2
    .byte 0x66,0x0f,0x14,0xc0                  # unpcklpd xmm0, xmm0
    .byte 0x66,0x0f,0x59,0xc1                  # mulpd xmm0, xmm1
    .byte 0x66,0x0f,0x58,0x05 ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # addpd xmm0, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0xf2,0x0f,0x2c,0xc8                  # cvttsd2si ecx, xmm0
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0xf2,0x0f,0x2c,0xd0                  # cvttsd2si edx, xmm0
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    .byte 0x0f,0x4d,0xf1                       # cmovge esi, ecx
    .byte 0x83,0xfa,0x02                       # cmp edx, 2
    .byte 0x0f,0x4d,0xfa                       # cmovge edi, edx
    .byte 0x41,0x39,0xc8                       # cmp r8d, ecx
    .byte 0x41,0x0f,0x4c,0xf0                  # cmovl esi, r8d
    .byte 0x41,0x39,0xd3                       # cmp r11d, edx
    .byte 0x41,0x0f,0x4c,0xfb                  # cmovl edi, r11d
    jmp .LBB23_4
.LBB23_2:
    .byte 0x89,0xce                            # mov esi, ecx
    .byte 0x89,0xd7                            # mov edi, edx
.LBB23_4:
    .byte 0x41,0x89,0x32                       # mov dword ptr [r10], esi
    .byte 0x89,0x38                            # mov dword ptr [rax], edi
    .seh_startepilogue
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# decode_wic_source_scaled(factory, src, src_w, src_h, dst_w, dst_h)
    .def decode_wic_source_scaled; .scl 3; .type 32; .endef
    .p2align 2
decode_wic_source_scaled:
    .seh_proc decode_wic_source_scaled
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x58                  # sub rsp, 88
    .seh_stackalloc 88
    .seh_endprologue
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x8b,0xb4,0x24,0xa8,0x00,0x00,0x00   # mov esi, dword ptr [rsp + 168]
    .byte 0x8b,0xbc,0x24,0xa0,0x00,0x00,0x00   # mov edi, dword ptr [rsp + 160]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x08,0xc2                            # or dl, al
    .byte 0x85,0xf6                            # test esi, esi
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x08,0xd0                            # or al, dl
    je .LBB24_2
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB24_18
.LBB24_2:
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0x41,0x31,0xf8                       # xor r8d, edi
    .byte 0x41,0x31,0xf1                       # xor r9d, esi
    .byte 0x45,0x09,0xc1                       # or r9d, r8d
    je .LBB24_8
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x54,0x24,0x48             # lea rdx, [rsp + 72]
    .byte 0x49,0x89,0xce                       # mov r14, rcx
    .byte 0xff,0x50,0x58                       # call qword ptr [rax + 88]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB24_7
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0x41,0x89,0xf1                       # mov r9d, esi
    .byte 0xff,0x50,0x40                       # call qword ptr [rax + 64]
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB24_6
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    jmp .LBB24_7
.LBB24_6:
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
.LBB24_7:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
.LBB24_8:
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x54,0x24,0x40             # lea rdx, [rsp + 64]
    .byte 0xff,0x50,0x50                       # call qword ptr [rax + 80]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB24_9
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x20             # movups xmmword ptr [rsp + 32], xmm0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x4c,0x8d,0x05 ; .long GUID_WICPixelFormat32bppBGRA-.-4 # lea r8, [rip + GUID_WICPixelFormat32bppBGRA]
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x50,0x40                       # call qword ptr [rax + 64]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB24_15
    .byte 0x89,0xf9                            # mov ecx, edi
    .byte 0x89,0xf2                            # mov edx, esi
    .byte 0xe8 ; .long ximg_create_uninit-.-4  # call ximg_create_uninit
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB24_14
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x49,0x8b,0x56,0x10                  # mov rdx, qword ptr [r14 + 16]
    .byte 0x45,0x8b,0x46,0x08                  # mov r8d, dword ptr [r14 + 8]
    .byte 0x45,0x8b,0x4e,0x04                  # mov r9d, dword ptr [r14 + 4]
    .byte 0x45,0x0f,0xaf,0xc8                  # imul r9d, r8d
    .byte 0x48,0x89,0x54,0x24,0x20             # mov qword ptr [rsp + 32], rdx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x50,0x38                       # call qword ptr [rax + 56]
    .byte 0x85,0xc0                            # test eax, eax
    jns .LBB24_15
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
.LBB24_14:
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
.LBB24_15:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    jmp .LBB24_16
.LBB24_9:
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
.LBB24_16:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB24_18
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB24_18:
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB24_20
    .byte 0x4c,0x89,0xf0                       # mov rax, r14
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x58                  # add rsp, 88
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB24_20:
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# ximg_generate_thumbnail(path, max_size, orig_w, orig_h)
    .def ximg_generate_thumbnail; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,ximg_generate_thumbnail
    .globl ximg_generate_thumbnail
    .p2align 2
ximg_generate_thumbnail:
    .seh_proc ximg_generate_thumbnail
    .byte 0x48,0x83,0xec,0x58                  # sub rsp, 88
    .seh_stackalloc 88
    .seh_endprologue
    .byte 0x83,0xfa,0x10                       # cmp edx, 16
    .byte 0xb8,0xa0,0x00,0x00,0x00             # mov eax, 160
    .byte 0x0f,0x4d,0xc2                       # cmovge eax, edx
    .byte 0x4c,0x89,0x4c,0x24,0x50             # mov qword ptr [rsp + 80], r9
    .byte 0x4c,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], r8
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x28             # movups xmmword ptr [rsp + 40], xmm0
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x89,0x44,0x24,0x40                  # mov dword ptr [rsp + 64], eax
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_generate_thumbnail_ex-.-4 # call ximg_generate_thumbnail_ex
    .byte 0x90                                 # nop
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x58                  # add rsp, 88
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc
    .text

# ximg_save_pdf_pages(pages, count, path, quality)
    .def ximg_save_pdf_pages; .scl 2; .type 32; .endef
    .globl ximg_save_pdf_pages
    .p2align 2
ximg_save_pdf_pages:
    .seh_proc ximg_save_pdf_pages
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0xc6,0x44,0x24,0x20,0x01             # mov byte ptr [rsp + 32], 1
    .byte 0xe8 ; .long save_pdf-.-4            # call save_pdf
    .byte 0x90                                 # nop
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# save_pdf(pages, page_count, pdf_path, jpeg_quality, replace)
    .def save_pdf; .scl 3; .type 32; .endef
    .globl __xmm@40520000000000004052000000000000

    .section .rdata,"dr",discard,__xmm@40520000000000004052000000000000
    .p2align 4, 0x0
__xmm@40520000000000004052000000000000:
    .quad 0x4052000000000000              # double 72
    .quad 0x4052000000000000              # double 72
    .globl __xmm@40580000000000004058000000000000

    .section .rdata,"dr",discard,__xmm@40580000000000004058000000000000
    .p2align 4, 0x0
__xmm@40580000000000004058000000000000:
    .quad 0x4058000000000000              # double 96
    .quad 0x4058000000000000              # double 96
    .text
    .p2align 2
save_pdf:
    .seh_proc save_pdf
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
    .byte 0x48,0x81,0xec,0xc8,0x04,0x00,0x00   # sub rsp, 1224
    .seh_stackalloc 1224
    .byte 0x66,0x44,0x0f,0x29,0x8c,0x24,0xb0,0x04,0x00,0x00 # movapd xmmword ptr [rsp + 1200], xmm9
    .seh_savexmm xmm9, 1200
    .byte 0x66,0x44,0x0f,0x29,0x84,0x24,0xa0,0x04,0x00,0x00 # movapd xmmword ptr [rsp + 1184], xmm8
    .seh_savexmm xmm8, 1184
    .byte 0x66,0x0f,0x29,0xbc,0x24,0x90,0x04,0x00,0x00 # movapd xmmword ptr [rsp + 1168], xmm7
    .seh_savexmm xmm7, 1168
    .byte 0x66,0x0f,0x29,0xb4,0x24,0x80,0x04,0x00,0x00 # movapd xmmword ptr [rsp + 1152], xmm6
    .seh_savexmm xmm6, 1152
    .seh_endprologue
    .byte 0x49,0x89,0xce                       # mov r14, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x78,0x04,0x00,0x00 # mov qword ptr [rsp + 1144], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x0f,0x9e,0xc1                       # setle cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB27_22
    .byte 0x44,0x89,0xcb                       # mov ebx, r9d
    .byte 0x41,0x89,0xd5                       # mov r13d, edx
    .byte 0x48,0x8d,0x84,0x24,0x70,0x02,0x00,0x00 # lea rax, [rsp + 624]
    .byte 0x4c,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], r8
    .byte 0x4c,0x89,0xc1                       # mov rcx, r8
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_GetFullPathNameW-.-4 # call qword ptr [rip + __imp_GetFullPathNameW]
    .byte 0x05,0xfc,0xfe,0xff,0xff             # add eax, -260
    .byte 0x3d,0xfd,0xfe,0xff,0xff             # cmp eax, -259
    jb .LBB27_22
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB27_22
    .byte 0x48,0x8d,0x15 ; .long W_xim_aa8bef9c-.-4 # lea rdx, [rip + W_xim_aa8bef9c]
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0x4c,0x8d,0x4c,0x24,0x68             # lea r9, [rsp + 104]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_GetTempFileNameW-.-4 # call qword ptr [rip + __imp_GetTempFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB27_22
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x8d,0x4c,0x24,0x68             # lea rcx, [rsp + 104]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB27_21
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x43,0x8d,0x74,0x6d,0x03             # lea esi, [r13 + 2*r13 + 3]
    .byte 0x48,0x63,0xce                       # movsxd rcx, esi
    .byte 0xba,0x04,0x00,0x00,0x00             # mov edx, 4
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB27_26
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x89,0x74,0x24,0x3c                  # mov dword ptr [rsp + 60], esi
    .byte 0x43,0x8d,0x44,0x6d,0x02             # lea eax, [r13 + 2*r13 + 2]
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x48,0x8d,0x15 ; .long A_PDF_1_4_n_342_343_317_323_n_06dd2aa6-.-4 # lea rdx, [rip + A_PDF_1_4_n_342_343_317_323_n_06dd2aa6]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x41,0x89,0x47,0x04                  # mov dword ptr [r15 + 4], eax
    .byte 0x48,0x8d,0x0d ; .long A_1_0_obj_n_Type_Catalog_Pages_2_0_7b2f4163-.-4 # lea rcx, [rip + A_1_0_obj_n_Type_Catalog_Pages_2_0_7b2f4163]
    .byte 0xba,0x31,0x00,0x00,0x00             # mov edx, 49
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x4c,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], r15
    .byte 0x41,0x89,0x47,0x08                  # mov dword ptr [r15 + 8], eax
    .byte 0x48,0x8d,0x15 ; .long A_2_0_obj_n_Type_Pages_Count_d_Kid_33d3df99-.-4 # lea rdx, [rip + A_2_0_obj_n_Type_Pages_Count_d_Kid_33d3df99]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xbe,0x03,0x00,0x00,0x00             # mov esi, 3
    .byte 0x48,0x8d,0x2d ; .long A_d_0_R_06a0b69b-.-4 # lea rbp, [rip + A_d_0_R_06a0b69b]
    .byte 0x45,0x89,0xef                       # mov r15d, r13d
    .p2align 4
.LBB27_7:  # inner loop
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x41,0x89,0xf0                       # mov r8d, esi
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0x83,0xc6,0x03                       # add esi, 3
    .byte 0x41,0xff,0xcf                       # dec r15d
    jne .LBB27_7
    .byte 0x48,0x8d,0x0d ; .long A_nendobj_n_a7411691-.-4 # lea rcx, [rip + A_nendobj_n_a7411691]
    .byte 0xba,0x0d,0x00,0x00,0x00             # mov edx, 13
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x44,0x89,0xe8                       # mov eax, r13d
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x41,0xbd,0x05,0x00,0x00,0x00        # mov r13d, 5
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x66,0x0f,0x28,0x3d ; .long __xmm@40520000000000004052000000000000-.-4 # movapd xmm7, xmmword ptr [rip + __xmm@40520000000000004052000000000000]
    .byte 0x66,0x44,0x0f,0x28,0x05 ; .long __xmm@40580000000000004058000000000000-.-4 # movapd xmm8, xmmword ptr [rip + __xmm@40580000000000004058000000000000]
    .byte 0x4c,0x8b,0x7c,0x24,0x40             # mov r15, qword ptr [rsp + 64]
.LBB27_9:  # inner loop
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x49,0x8b,0x2c,0xc6                  # mov rbp, qword ptr [r14 + 8*rax]
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x48,0x85,0xed                       # test rbp, rbp
    je .LBB27_25
    .byte 0x48,0x83,0x7d,0x10,0x00             # cmp qword ptr [rbp + 16], 0
    je .LBB27_25
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x48,0x8d,0x84,0x24,0x70,0x02,0x00,0x00 # lea rax, [rsp + 624]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x0d ; .long CLSID_WICImagingFactory2-.-4 # lea rcx, [rip + CLSID_WICImagingFactory2]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x4c,0x8d,0x0d ; .long IID_IWICImagingFactory-.-4 # lea r9, [rip + IID_IWICImagingFactory]
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB27_25
    .byte 0x4c,0x8b,0xa4,0x24,0x70,0x02,0x00,0x00 # mov r12, qword ptr [rsp + 624]
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    je .LBB27_25
    .byte 0x48,0x8d,0x44,0x24,0x60             # lea rax, [rsp + 96]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x4c,0x8d,0x05 ; .long W_jpg_9ba26105-.-4 # lea r8, [rip + W_jpg_9ba26105]
    .byte 0x41,0x89,0xd9                       # mov r9d, ebx
    .byte 0xe8 ; .long encode_memory_with_factory-.-4 # call encode_memory_with_factory
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x49,0x8b,0x04,0x24                  # mov rax, qword ptr [r12]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB27_25
    .byte 0xf3,0x0f,0xe6,0x75,0x00             # cvtdq2pd xmm6, qword ptr [rbp]
    .byte 0x4d,0x89,0xf7                       # mov r15, r14
    .byte 0x41,0x89,0xde                       # mov r14d, ebx
    .byte 0x41,0x8d,0x5d,0xfe                  # lea ebx, [r13 - 2]
    .byte 0x45,0x8d,0x65,0xff                  # lea r12d, [r13 - 1]
    .byte 0x66,0x0f,0x59,0xf7                  # mulpd xmm6, xmm7
    .byte 0x66,0x41,0x0f,0x5e,0xf0             # divpd xmm6, xmm8
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x4c,0x63,0xc3                       # movsxd r8, ebx
    .byte 0x44,0x89,0xf3                       # mov ebx, r14d
    .byte 0x4d,0x89,0xfe                       # mov r14, r15
    .byte 0x4c,0x8b,0x7c,0x24,0x40             # mov r15, qword ptr [rsp + 64]
    .byte 0x43,0x89,0x04,0x87                  # mov dword ptr [r15 + 4*r8], eax
    .byte 0x44,0x89,0x6c,0x24,0x30             # mov dword ptr [rsp + 48], r13d
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x66,0x0f,0x17,0x74,0x24,0x20        # movhpd qword ptr [rsp + 32], xmm6
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x8d,0x15 ; .long A_d_0_obj_n_Type_Page_Parent_2_0_R_ea8cc189-.-4 # lea rdx, [rip + A_d_0_obj_n_Type_Page_Parent_2_0_R_ea8cc189]
    # kill: def $r8d killed $r8d killed $r8
    .byte 0x66,0x0f,0x28,0xde                  # movapd xmm3, xmm6
    .byte 0x66,0x49,0x0f,0x7e,0xf1             # movq r9, xmm6
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x4d,0x63,0xc4                       # movsxd r8, r12d
    .byte 0x43,0x89,0x04,0x87                  # mov dword ptr [r15 + 4*r8], eax
    .byte 0x4c,0x8b,0x64,0x24,0x60             # mov r12, qword ptr [rsp + 96]
    .byte 0x44,0x8b,0x4d,0x00                  # mov r9d, dword ptr [rbp]
    .byte 0x8b,0x45,0x04                       # mov eax, dword ptr [rbp + 4]
    .byte 0x4c,0x89,0x64,0x24,0x28             # mov qword ptr [rsp + 40], r12
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x8d,0x15 ; .long A_d_0_obj_n_Type_XObject_Subtype_I_973fe33d-.-4 # lea rdx, [rip + A_d_0_obj_n_Type_XObject_Subtype_I_973fe33d]
    # kill: def $r8d killed $r8d killed $r8
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x4c,0x39,0xe5                       # cmp rbp, r12
    jne .LBB27_25
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB27_25
    .byte 0x66,0x44,0x0f,0x28,0xce             # movapd xmm9, xmm6
    .byte 0x66,0x44,0x0f,0x15,0xce             # unpckhpd xmm9, xmm6
    .byte 0xba,0x12,0x00,0x00,0x00             # mov edx, 18
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x48,0x8d,0x0d ; .long A_nendstream_nendobj_n_60b3bbee-.-4 # lea rcx, [rip + A_nendstream_nendobj_n_60b3bbee]
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xf2,0x44,0x0f,0x11,0x4c,0x24,0x20   # movsd qword ptr [rsp + 32], xmm9
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x4c,0x8d,0xa4,0x24,0x70,0x02,0x00,0x00 # lea r12, [rsp + 624]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x8d,0x05 ; .long A_q_n_2f_0_0_2f_0_0_cm_n_Im0_Do_nQ_b056d346-.-4 # lea r8, [rip + A_q_n_2f_0_0_2f_0_0_cm_n_Im0_Do_nQ_b056d346]
    .byte 0x66,0x0f,0x28,0xde                  # movapd xmm3, xmm6
    .byte 0x66,0x49,0x0f,0x7e,0xf1             # movq r9, xmm6
    .byte 0xe8 ; .long snprintf-.-4            # call snprintf
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x49,0x63,0xcd                       # movsxd rcx, r13d
    .byte 0x41,0x89,0x04,0x8f                  # mov dword ptr [r15 + 4*rcx], eax
    .byte 0x4c,0x89,0x64,0x24,0x20             # mov qword ptr [rsp + 32], r12
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x8d,0x15 ; .long A_d_0_obj_n_Length_d_nstream_n_sen_1d593107-.-4 # lea rdx, [rip + A_d_0_obj_n_Length_d_nstream_n_sen_1d593107]
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x41,0x89,0xf1                       # mov r9d, esi
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x41,0x83,0xc5,0x03                  # add r13d, 3
    .byte 0x48,0x39,0x44,0x24,0x48             # cmp qword ptr [rsp + 72], rax
    jne .LBB27_9
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0x48,0x8d,0x15 ; .long A_xref_n0_d_n0000000000_65535_f_n_b56634e9-.-4 # lea rdx, [rip + A_xref_n0_d_n0000000000_65535_f_n_b56634e9]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x8b,0x6c,0x24,0x3c                  # mov ebp, dword ptr [rsp + 60]
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0x44,0x8b,0x64,0x24,0x38             # mov r12d, dword ptr [rsp + 56]
    .byte 0x45,0x85,0xe4                       # test r12d, r12d
    jle .LBB27_20
    .byte 0x41,0xbe,0x01,0x00,0x00,0x00        # mov r14d, 1
    .byte 0x48,0x8d,0x1d ; .long A_010ld_00000_n_n_25927d52-.-4 # lea rbx, [rip + A_010ld_00000_n_n_25927d52]
.LBB27_19:  # inner loop
    .byte 0x4d,0x63,0xf6                       # movsxd r14, r14d
    .byte 0x47,0x8b,0x04,0xb7                  # mov r8d, dword ptr [r15 + 4*r14]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0x41,0xff,0xc6                       # inc r14d
    .byte 0x45,0x39,0xe6                       # cmp r14d, r12d
    jle .LBB27_19
.LBB27_20:
    .byte 0x48,0x8d,0x15 ; .long A_trailer_n_Size_d_Root_1_0_R_nsta_1bc621df-.-4 # lea rdx, [rip + A_trailer_n_Size_d_Root_1_0_R_nsta_1bc621df]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0x41,0x89,0xf1                       # mov r9d, esi
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x85,0xf6                            # test esi, esi
    .byte 0x41,0x0f,0x9f,0xc1                  # setg r9b
    .byte 0x0f,0xb6,0x84,0x24,0x30,0x05,0x00,0x00 # movzx eax, byte ptr [rsp + 1328]
    .byte 0x88,0x44,0x24,0x20                  # mov byte ptr [rsp + 32], al
    .byte 0x48,0x8d,0x54,0x24,0x68             # lea rdx, [rsp + 104]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x4c,0x8b,0x44,0x24,0x58             # mov r8, qword ptr [rsp + 88]
    .byte 0xe8 ; .long xfile_finish-.-4        # call xfile_finish
    # kill: def $al killed $al def $eax
    jmp .LBB27_23
.LBB27_25:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long free-.-4                # call free
.LBB27_26:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB27_21:
    .byte 0x48,0x8d,0x4c,0x24,0x68             # lea rcx, [rsp + 104]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
.LBB27_22:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB27_23:
    .byte 0x48,0x8b,0x8c,0x24,0x78,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1144]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB27_27
    # kill: def $al killed $al killed $eax
    .byte 0x0f,0x28,0xb4,0x24,0x80,0x04,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 1152]
    .byte 0x0f,0x28,0xbc,0x24,0x90,0x04,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 1168]
    .byte 0x44,0x0f,0x28,0x84,0x24,0xa0,0x04,0x00,0x00 # movaps xmm8, xmmword ptr [rsp + 1184]
    .byte 0x44,0x0f,0x28,0x8c,0x24,0xb0,0x04,0x00,0x00 # movaps xmm9, xmmword ptr [rsp + 1200]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x04,0x00,0x00   # add rsp, 1224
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
.LBB27_27:
    .byte 0x48,0x8b,0x8c,0x24,0x78,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1144]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# ximg_save_ex(img, path, quality, replace)
    .def ximg_save_ex; .scl 2; .type 32; .endef
    .globl ximg_save_ex
    .p2align 2
ximg_save_ex:
    .seh_proc ximg_save_ex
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
    .byte 0x48,0x81,0xec,0x48,0x02,0x00,0x00   # sub rsp, 584
    .seh_stackalloc 584
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x40,0x02,0x00,0x00 # mov qword ptr [rsp + 576], rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB28_29
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB28_29
    .byte 0x48,0x83,0x79,0x10,0x00             # cmp qword ptr [rcx + 16], 0
    je .LBB28_29
    .byte 0x66,0x83,0x3a,0x00                  # cmp word ptr [rdx], 0
    je .LBB28_17
    .byte 0x49,0x89,0xce                       # mov r14, rcx
    .byte 0x44,0x89,0xc7                       # mov edi, r8d
    .byte 0x44,0x89,0xcb                       # mov ebx, r9d
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB28_17
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x66,0x83,0x38,0x00                  # cmp word ptr [rax], 0
    je .LBB28_17
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB28_12
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB28_17
    .byte 0x48,0x8d,0x15 ; .long W_gif_58375eac-.-4 # lea rdx, [rip + W_gif_58375eac]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB28_11
    .byte 0x48,0x8d,0x15 ; .long W_tif_0a181207-.-4 # lea rdx, [rip + W_tif_0a181207]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB28_11
    .byte 0x48,0x8d,0x15 ; .long W_tiff_cef5d3ff-.-4 # lea rdx, [rip + W_tiff_cef5d3ff]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB28_12
.LBB28_11:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long read_frame_count-.-4    # call read_frame_count
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jne .LBB28_17
.LBB28_12:
    .byte 0x48,0x8d,0x15 ; .long W_tga_5a65b486-.-4 # lea rdx, [rip + W_tga_5a65b486]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB28_21
    .byte 0x48,0x8d,0x15 ; .long W_pdf_149f6890-.-4 # lea rdx, [rip + W_pdf_149f6890]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB28_23
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x30             # lea r9, [rsp + 48]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0xe8 ; .long ximg_encode_memory-.-4  # call ximg_encode_memory
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x4c,0x8b,0x7c,0x24,0x30             # mov r15, qword ptr [rsp + 48]
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x84,0xc8                            # test al, cl
    je .LBB28_25
    .byte 0x48,0x8d,0x54,0x24,0x38             # lea rdx, [rsp + 56]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xfile_stage-.-4         # call xfile_stage
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB28_26
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x4c,0x39,0xf8                       # cmp rax, r15
    .byte 0x40,0x0f,0x94,0xc5                  # sete bpl
    jmp .LBB28_27
.LBB28_17:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB28_29:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 576]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB28_31
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x02,0x00,0x00   # add rsp, 584
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB28_21:
    .byte 0x48,0x8b,0x84,0x24,0x40,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 576]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB28_31
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0x89,0xd8                       # mov r8d, ebx
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x02,0x00,0x00   # add rsp, 584
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xe9 ; .long save_tga_native-.-4     # jmp save_tga_native
.LBB28_23:
    .byte 0x4c,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], r14
    .byte 0x88,0x5c,0x24,0x20                  # mov byte ptr [rsp + 32], bl
    .byte 0x48,0x8d,0x4c,0x24,0x38             # lea rcx, [rsp + 56]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0x89,0xf9                       # mov r9d, edi
    .byte 0xe8 ; .long save_pdf-.-4            # call save_pdf
    jmp .LBB28_28
.LBB28_25:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB28_29
.LBB28_26:
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB28_27:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x88,0x5c,0x24,0x20                  # mov byte ptr [rsp + 32], bl
    .byte 0x48,0x8d,0x54,0x24,0x38             # lea rdx, [rsp + 56]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0x89,0xe9                       # mov r9d, ebp
    .byte 0xe8 ; .long xfile_finish-.-4        # call xfile_finish
.LBB28_28:
    # kill: def $al killed $al def $eax
    jmp .LBB28_29
.LBB28_31:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 576]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# save_tga_native(img, path, replace)
    .def save_tga_native; .scl 3; .type 32; .endef
    .p2align 2
save_tga_native:
    .seh_proc save_tga_native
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
    .byte 0x48,0x81,0xec,0x48,0x04,0x00,0x00   # sub rsp, 1096
    .seh_stackalloc 1096
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x40,0x04,0x00,0x00 # mov qword ptr [rsp + 1088], rax
    .byte 0x81,0x39,0xff,0xff,0x00,0x00        # cmp dword ptr [rcx], 65535
    jg .LBB29_11
    .byte 0x81,0x79,0x04,0xff,0xff,0x00,0x00   # cmp dword ptr [rcx + 4], 65535
    jg .LBB29_11
    .byte 0x49,0x89,0xce                       # mov r14, rcx
    .byte 0x44,0x89,0xc5                       # mov ebp, r8d
    .byte 0x4c,0x8d,0x84,0x24,0x38,0x02,0x00,0x00 # lea r8, [rsp + 568]
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_GetFullPathNameW-.-4 # call qword ptr [rip + __imp_GetFullPathNameW]
    .byte 0x05,0xfc,0xfe,0xff,0xff             # add eax, -260
    .byte 0x3d,0xfd,0xfe,0xff,0xff             # cmp eax, -259
    jb .LBB29_11
    .byte 0x48,0x8d,0x8c,0x24,0x38,0x02,0x00,0x00 # lea rcx, [rsp + 568]
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB29_11
    .byte 0x48,0x8d,0x15 ; .long W_xim_aa8bef9c-.-4 # lea rdx, [rip + W_xim_aa8bef9c]
    .byte 0x48,0x8d,0x8c,0x24,0x38,0x02,0x00,0x00 # lea rcx, [rsp + 568]
    .byte 0x4c,0x8d,0x4c,0x24,0x30             # lea r9, [rsp + 48]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_GetTempFileNameW-.-4 # call qword ptr [rip + __imp_GetTempFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB29_11
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB29_10
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x84,0x24,0x38,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 568], 0
    .byte 0xc7,0x84,0x24,0x40,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 576], 0
    .byte 0xc6,0x84,0x24,0x3a,0x02,0x00,0x00,0x02 # mov byte ptr [rsp + 570], 2
    .byte 0x41,0x0f,0xb7,0x0e                  # movzx ecx, word ptr [r14]
    .byte 0x66,0x89,0x8c,0x24,0x44,0x02,0x00,0x00 # mov word ptr [rsp + 580], cx
    .byte 0x4d,0x63,0x7e,0x04                  # movsxd r15, dword ptr [r14 + 4]
    .byte 0x66,0x44,0x89,0xbc,0x24,0x46,0x02,0x00,0x00 # mov word ptr [rsp + 582], r15w
    .byte 0x66,0xc7,0x84,0x24,0x48,0x02,0x00,0x00,0x20,0x28 # mov word ptr [rsp + 584], 10272
    .byte 0x49,0x63,0x5e,0x08                  # movsxd rbx, dword ptr [r14 + 8]
    .byte 0x48,0x8d,0x8c,0x24,0x38,0x02,0x00,0x00 # lea rcx, [rsp + 568]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x12,0x00,0x00,0x00        # mov r8d, 18
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x83,0xf8,0x12                  # cmp rax, 18
    jne .LBB29_14
    .byte 0x49,0x0f,0xaf,0xdf                  # imul rbx, r15
    .byte 0x49,0x8b,0x4e,0x10                  # mov rcx, qword ptr [r14 + 16]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x39,0xd8                       # cmp rax, rbx
    .byte 0x41,0x0f,0x94,0xc1                  # sete r9b
    jmp .LBB29_15
.LBB29_10:
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
.LBB29_11:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB29_12:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1088]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB29_16
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x04,0x00,0x00   # add rsp, 1096
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB29_14:
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
.LBB29_15:
    .byte 0x40,0x88,0x6c,0x24,0x20             # mov byte ptr [rsp + 32], bpl
    .byte 0x48,0x8d,0x54,0x24,0x30             # lea rdx, [rsp + 48]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    # kill: def $r9b killed $r9b killed $r9d
    .byte 0xe8 ; .long xfile_finish-.-4        # call xfile_finish
    # kill: def $al killed $al def $eax
    jmp .LBB29_12
.LBB29_16:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1088]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# ximg_save(img, path, quality)
    .def ximg_save; .scl 2; .type 32; .endef
    .globl ximg_save
    .p2align 2
ximg_save:
    .byte 0x41,0xb1,0x01                       # mov r9b, 1
    .byte 0xe9 ; .long ximg_save_ex-.-4        # jmp ximg_save_ex

# ximg_draw_checkerboard(hdc, dx, dy, dw, dh)
    .def ximg_draw_checkerboard; .scl 2; .type 32; .endef
    .globl __xmm@00d4d4d400d4d4d400d4d4d400d4d4d4

    .section .rdata,"dr",discard,__xmm@00d4d4d400d4d4d400d4d4d400d4d4d4
    .p2align 4, 0x0
__xmm@00d4d4d400d4d4d400d4d4d400d4d4d4:
    .long 13948116                        # 0xd4d4d4
    .long 13948116                        # 0xd4d4d4
    .long 13948116                        # 0xd4d4d4
    .long 13948116                        # 0xd4d4d4
    .globl __xmm@80000008800000088000000880000008

    .section .rdata,"dr",discard,__xmm@80000008800000088000000880000008
    .p2align 4, 0x0
__xmm@80000008800000088000000880000008:
    .long 2147483656                      # 0x80000008
    .long 2147483656                      # 0x80000008
    .long 2147483656                      # 0x80000008
    .long 2147483656                      # 0x80000008
    .globl __xmm@80000007800000078000000780000007

    .section .rdata,"dr",discard,__xmm@80000007800000078000000780000007
    .p2align 4, 0x0
__xmm@80000007800000078000000780000007:
    .long 2147483655                      # 0x80000007
    .long 2147483655                      # 0x80000007
    .long 2147483655                      # 0x80000007
    .long 2147483655                      # 0x80000007
    .globl __xmm@00ffffff00ffffff00ffffff00ffffff

    .section .rdata,"dr",discard,__xmm@00ffffff00ffffff00ffffff00ffffff
    .p2align 4, 0x0
__xmm@00ffffff00ffffff00ffffff00ffffff:
    .long 16777215                        # 0xffffff
    .long 16777215                        # 0xffffff
    .long 16777215                        # 0xffffff
    .long 16777215                        # 0xffffff
    .text
    .globl ximg_draw_checkerboard
    .p2align 2
ximg_draw_checkerboard:
    .seh_proc ximg_draw_checkerboard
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
    .byte 0x48,0x81,0xec,0x70,0x04,0x00,0x00   # sub rsp, 1136
    .seh_stackalloc 1136
    .seh_endprologue
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x44,0x8b,0xbc,0x24,0xd0,0x04,0x00,0x00 # mov r15d, dword ptr [rsp + 1232]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x68,0x04,0x00,0x00 # mov qword ptr [rsp + 1128], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    .byte 0x0f,0x9e,0xc1                       # setle cl
    .byte 0x45,0x85,0xff                       # test r15d, r15d
    .byte 0x0f,0x9e,0xc2                       # setle dl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x08,0xd1                            # or cl, dl
    jne .LBB31_5
    .byte 0x44,0x89,0xcb                       # mov ebx, r9d
    .byte 0x44,0x89,0xc7                       # mov edi, r8d
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x54             # movups xmmword ptr [rsp + 84], xmm0
    .byte 0xc7,0x44,0x24,0x64,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 100], 0
    .byte 0x48,0xb8,0x28,0x00,0x00,0x00,0x10,0x00,0x00,0x00 # movabs rax, 68719476776
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0xb8,0xf0,0xff,0xff,0xff,0x01,0x00,0x20,0x00 # movabs rax, 9007207844675568
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 80], 0
    .byte 0x48,0x8d,0x84,0x24,0x98,0x00,0x00,0x00 # lea rax, [rsp + 152]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x66,0x0f,0x6f,0x05 ; .long __xmm@00d4d4d400d4d4d400d4d4d400d4d4d4-.-4 # movdqa xmm0, xmmword ptr [rip + __xmm@00d4d4d400d4d4d400d4d4d400d4d4d4]
    .byte 0x66,0x0f,0x6f,0x0d ; .long __xmm@80000008800000088000000880000008-.-4 # movdqa xmm1, xmmword ptr [rip + __xmm@80000008800000088000000880000008]
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@80000007800000078000000780000007-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@80000007800000078000000780000007]
    .byte 0x66,0x0f,0x6f,0x1d ; .long __xmm@00ffffff00ffffff00ffffff00ffffff-.-4 # movdqa xmm3, xmmword ptr [rip + __xmm@00ffffff00ffffff00ffffff00ffffff]
    .p2align 4
.LBB31_2:  # inner loop
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x83,0xf9,0x08                  # cmp rcx, 8
    .byte 0x0f,0x92,0xc2                       # setb dl
    .byte 0x66,0x0f,0x6e,0xe2                  # movd xmm4, edx
    .byte 0x66,0x0f,0x70,0xe4,0x00             # pshufd xmm4, xmm4, 0
    .byte 0x66,0x0f,0x72,0xf4,0x1f             # pslld xmm4, 31
    .byte 0x66,0x0f,0x72,0xe4,0x1f             # psrad xmm4, 31
    .byte 0x66,0x0f,0x6f,0xec                  # movdqa xmm5, xmm4
    .byte 0x66,0x0f,0xdf,0xe8                  # pandn xmm5, xmm0
    .byte 0x66,0x0f,0x72,0xd4,0x08             # psrld xmm4, 8
    .byte 0x66,0x0f,0xeb,0xe5                  # por xmm4, xmm5
    .byte 0xf3,0x0f,0x7f,0x60,0xe0             # movdqu xmmword ptr [rax - 32], xmm4
    .byte 0xf3,0x0f,0x7f,0x60,0xd0             # movdqu xmmword ptr [rax - 48], xmm4
    .byte 0x66,0x0f,0x6e,0xe1                  # movd xmm4, ecx
    .byte 0x66,0x0f,0x70,0xe4,0x00             # pshufd xmm4, xmm4, 0
    .byte 0x66,0x0f,0xef,0xe1                  # pxor xmm4, xmm1
    .byte 0x66,0x0f,0x66,0xe2                  # pcmpgtd xmm4, xmm2
    .byte 0x66,0x0f,0x6f,0xec                  # movdqa xmm5, xmm4
    .byte 0x66,0x0f,0xdb,0xe8                  # pand xmm5, xmm0
    .byte 0x66,0x0f,0xdf,0xe3                  # pandn xmm4, xmm3
    .byte 0x66,0x0f,0xeb,0xe5                  # por xmm4, xmm5
    .byte 0xf3,0x0f,0x7f,0x60,0xf0             # movdqu xmmword ptr [rax - 16], xmm4
    .byte 0xf3,0x0f,0x7f,0x20                  # movdqu xmmword ptr [rax], xmm4
    .byte 0x48,0xff,0xc1                       # inc rcx
    .byte 0x48,0x83,0xc0,0x40                  # add rax, 64
    .byte 0x48,0x83,0xf9,0x10                  # cmp rcx, 16
    jne .LBB31_2
    .byte 0x48,0x8d,0x4c,0x24,0x40             # lea rcx, [rsp + 64]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CreateDIBPatternBrushPt-.-4 # call qword ptr [rip + __imp_CreateDIBPatternBrushPt]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB31_5
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0x4c,0x8b,0x25 ; .long __imp_SetBrushOrgEx-.-4 # mov r12, qword ptr [rip + __imp_SetBrushOrgEx]
    .byte 0x4c,0x8d,0x4c,0x24,0x38             # lea r9, [rsp + 56]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x6c,0x24,0x28                  # mov dword ptr [rsp + 40], ebp
    .byte 0x89,0x7c,0x24,0x2c                  # mov dword ptr [rsp + 44], edi
    .byte 0x01,0xeb                            # add ebx, ebp
    .byte 0x89,0x5c,0x24,0x30                  # mov dword ptr [rsp + 48], ebx
    .byte 0x41,0x01,0xff                       # add r15d, edi
    .byte 0x44,0x89,0x7c,0x24,0x34             # mov dword ptr [rsp + 52], r15d
    .byte 0x48,0x8d,0x54,0x24,0x28             # lea rdx, [rsp + 40]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x8b,0x54,0x24,0x38                  # mov edx, dword ptr [rsp + 56]
    .byte 0x44,0x8b,0x44,0x24,0x3c             # mov r8d, dword ptr [rsp + 60]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB31_5:
    .byte 0x48,0x8b,0x84,0x24,0x68,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1128]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB31_7
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x70,0x04,0x00,0x00   # add rsp, 1136
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB31_7:
    .byte 0x48,0x8b,0x8c,0x24,0x68,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1128]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# ximg_draw_subrect_to_hdc(hdc, img, dx, dy, dw, dh, sx, sy, sw, sh, smooth, checkerboard)
    .def ximg_draw_subrect_to_hdc; .scl 2; .type 32; .endef
    .globl __xmm@3ffccccccccccccd3ffccccccccccccd

    .section .rdata,"dr",discard,__xmm@3ffccccccccccccd3ffccccccccccccd
    .p2align 4, 0x0
__xmm@3ffccccccccccccd3ffccccccccccccd:
    .quad 0x3ffccccccccccccd              # double 1.8
    .quad 0x3ffccccccccccccd              # double 1.8
    .globl __real@bfe0000000000000

    .section .rdata,"dr",discard,__real@bfe0000000000000
    .p2align 3, 0x0
__real@bfe0000000000000:
    .quad 0xbfe0000000000000              # double -0.5
    .globl __real@bff0000000000000

    .section .rdata,"dr",discard,__real@bff0000000000000
    .p2align 3, 0x0
__real@bff0000000000000:
    .quad 0xbff0000000000000              # double -1
    .globl __real@3ff0000000000000

    .section .rdata,"dr",discard,__real@3ff0000000000000
    .p2align 3, 0x0
__real@3ff0000000000000:
    .quad 0x3ff0000000000000              # double 1
    .globl __real@4070000000000000

    .section .rdata,"dr",discard,__real@4070000000000000
    .p2align 3, 0x0
__real@4070000000000000:
    .quad 0x4070000000000000              # double 256
    .globl __xmm@0000000000000000000000ff00ff00ff

    .section .rdata,"dr",discard,__xmm@0000000000000000000000ff00ff00ff
    .p2align 4, 0x0
__xmm@0000000000000000000000ff00ff00ff:
    .short 255                             # 0xff
    .short 255                             # 0xff
    .short 255                             # 0xff
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .globl __xmm@00000000000000000000000000ffffff

    .section .rdata,"dr",discard,__xmm@00000000000000000000000000ffffff
    .p2align 4, 0x0
__xmm@00000000000000000000000000ffffff:
    .byte 255                             # 0xff
    .byte 255                             # 0xff
    .byte 255                             # 0xff
    .byte 0                               # 0x0
    .zero 1
    .zero 1
    .zero 1
    .zero 1
    .zero 1
    .zero 1
    .zero 1
    .zero 1
    .zero 1
    .zero 1
    .zero 1
    .zero 1
    .globl __xmm@000000000000000000000000ff000000

    .section .rdata,"dr",discard,__xmm@000000000000000000000000ff000000
    .p2align 4, 0x0
__xmm@000000000000000000000000ff000000:
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 255                             # 0xff
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .text
    .globl ximg_draw_subrect_to_hdc
    .p2align 2
ximg_draw_subrect_to_hdc:
    .seh_proc ximg_draw_subrect_to_hdc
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
    .byte 0x48,0x81,0xec,0x08,0x02,0x00,0x00   # sub rsp, 520
    .seh_stackalloc 520
    .byte 0x66,0x44,0x0f,0x29,0xa4,0x24,0xf0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 496], xmm12
    .seh_savexmm xmm12, 496
    .byte 0x66,0x44,0x0f,0x29,0x9c,0x24,0xe0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 480], xmm11
    .seh_savexmm xmm11, 480
    .byte 0x66,0x44,0x0f,0x29,0x94,0x24,0xd0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 464], xmm10
    .seh_savexmm xmm10, 464
    .byte 0x66,0x44,0x0f,0x29,0x8c,0x24,0xc0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 448], xmm9
    .seh_savexmm xmm9, 448
    .byte 0x66,0x44,0x0f,0x29,0x84,0x24,0xb0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 432], xmm8
    .seh_savexmm xmm8, 432
    .byte 0x66,0x0f,0x29,0xbc,0x24,0xa0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 416], xmm7
    .seh_savexmm xmm7, 416
    .byte 0x66,0x0f,0x29,0xb4,0x24,0x90,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 400], xmm6
    .seh_savexmm xmm6, 400
    .seh_endprologue
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x88,0x01,0x00,0x00 # mov qword ptr [rsp + 392], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB32_90
    .byte 0x44,0x8b,0xbc,0x24,0x98,0x02,0x00,0x00 # mov r15d, dword ptr [rsp + 664]
    .byte 0x45,0x85,0xff                       # test r15d, r15d
    jle .LBB32_90
    .byte 0x83,0xbc,0x24,0x90,0x02,0x00,0x00,0x00 # cmp dword ptr [rsp + 656], 0
    jle .LBB32_90
    .byte 0x8b,0x84,0x24,0x78,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 632]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB32_90
    .byte 0x8b,0xbc,0x24,0x70,0x02,0x00,0x00   # mov edi, dword ptr [rsp + 624]
    .byte 0x85,0xff                            # test edi, edi
    jle .LBB32_90
    .byte 0x48,0x89,0xd5                       # mov rbp, rdx
    .byte 0x48,0x83,0x7a,0x10,0x00             # cmp qword ptr [rdx + 16], 0
    je .LBB32_90
    .byte 0x45,0x89,0xcd                       # mov r13d, r9d
    .byte 0x45,0x89,0xc4                       # mov r12d, r8d
    .byte 0x44,0x8b,0xb4,0x24,0x88,0x02,0x00,0x00 # mov r14d, dword ptr [rsp + 648]
    .byte 0x8b,0xb4,0x24,0x80,0x02,0x00,0x00   # mov esi, dword ptr [rsp + 640]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long ximg_has_alpha-.-4      # call ximg_has_alpha
    .byte 0x84,0xc0                            # test al, al
    je .LBB32_82
    .byte 0x48,0x83,0x7d,0x10,0x00             # cmp qword ptr [rbp + 16], 0
    je .LBB32_90
    .byte 0x44,0x01,0xe7                       # add edi, r12d
    .byte 0x8b,0x84,0x24,0x78,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 632]
    .byte 0x42,0x8d,0x34,0x28                  # lea esi, [rax + r13]
    .byte 0x48,0x8d,0x94,0x24,0x1c,0x01,0x00,0x00 # lea rdx, [rsp + 284]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_GetClipBox-.-4 # call qword ptr [rip + __imp_GetClipBox]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB32_9
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    je .LBB32_90
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0x8b,0xb4,0x24,0x1c,0x01,0x00,0x00   # mov esi, dword ptr [rsp + 284]
    .byte 0x44,0x39,0xe6                       # cmp esi, r12d
    .byte 0x41,0x0f,0x4e,0xf4                  # cmovle esi, r12d
    .byte 0x8b,0x94,0x24,0x20,0x01,0x00,0x00   # mov edx, dword ptr [rsp + 288]
    .byte 0x44,0x39,0xea                       # cmp edx, r13d
    .byte 0x41,0x0f,0x4e,0xd5                  # cmovle edx, r13d
    .byte 0x8b,0x84,0x24,0x24,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 292]
    .byte 0x39,0xf8                            # cmp eax, edi
    .byte 0x0f,0x4c,0xf8                       # cmovl edi, eax
    .byte 0x8b,0x84,0x24,0x28,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 296]
    .byte 0x39,0xc8                            # cmp eax, ecx
    .byte 0x0f,0x4c,0xc8                       # cmovl ecx, eax
    jmp .LBB32_12
.LBB32_82:
    .byte 0x66,0x0f,0x57,0xc0                  # xorpd xmm0, xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0x40,0x01,0x00,0x00 # movupd xmmword ptr [rsp + 320], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x50,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 336], 0
    .byte 0xc7,0x84,0x24,0x2c,0x01,0x00,0x00,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 300], 40
    .byte 0x8b,0x4d,0x00                       # mov ecx, dword ptr [rbp]
    .byte 0x89,0x8c,0x24,0x30,0x01,0x00,0x00   # mov dword ptr [rsp + 304], ecx
    .byte 0x8b,0x45,0x04                       # mov eax, dword ptr [rbp + 4]
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0xf7,0xda                            # neg edx
    .byte 0x89,0x94,0x24,0x34,0x01,0x00,0x00   # mov dword ptr [rsp + 308], edx
    .byte 0x48,0xc7,0x84,0x24,0x38,0x01,0x00,0x00,0x01,0x00,0x20,0x00 # mov qword ptr [rsp + 312], 2097153
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0x09,0xf2                            # or edx, esi
    .byte 0x33,0x8c,0x24,0x90,0x02,0x00,0x00   # xor ecx, dword ptr [rsp + 656]
    .byte 0x09,0xd1                            # or ecx, edx
    jne .LBB32_87
    .byte 0x8b,0x8c,0x24,0x78,0x02,0x00,0x00   # mov ecx, dword ptr [rsp + 632]
    .byte 0x39,0xc1                            # cmp ecx, eax
    jne .LBB32_87
    .byte 0x3b,0xbc,0x24,0x90,0x02,0x00,0x00   # cmp edi, dword ptr [rsp + 656]
    jne .LBB32_87
    .byte 0x41,0x39,0xc7                       # cmp r15d, eax
    jne .LBB32_87
    .byte 0x48,0x8b,0x45,0x10                  # mov rax, qword ptr [rbp + 16]
    .byte 0x48,0x8d,0x8c,0x24,0x2c,0x01,0x00,0x00 # lea rcx, [rsp + 300]
    .byte 0x48,0x89,0x4c,0x24,0x50             # mov qword ptr [rsp + 80], rcx
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x44,0x89,0x7c,0x24,0x40             # mov dword ptr [rsp + 64], r15d
    .byte 0x8b,0x84,0x24,0x78,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 632]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x44,0x89,0xe2                       # mov edx, r12d
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x41,0x89,0xf9                       # mov r9d, edi
    .byte 0xff,0x15 ; .long __imp_SetDIBitsToDevice-.-4 # call qword ptr [rip + __imp_SetDIBitsToDevice]
    jmp .LBB32_90
.LBB32_87:
    .byte 0x0f,0xb6,0xbc,0x24,0xa0,0x02,0x00,0x00 # movzx edi, byte ptr [rsp + 672]
    .byte 0x8d,0x57,0x03                       # lea edx, [rdi + 3]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetStretchBltMode-.-4 # call qword ptr [rip + __imp_SetStretchBltMode]
    .byte 0x40,0x84,0xff                       # test dil, dil
    je .LBB32_89
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetBrushOrgEx-.-4 # call qword ptr [rip + __imp_SetBrushOrgEx]
.LBB32_89:
    .byte 0x48,0x8b,0x45,0x10                  # mov rax, qword ptr [rbp + 16]
    .byte 0x8b,0x4d,0x04                       # mov ecx, dword ptr [rbp + 4]
    .byte 0x45,0x01,0xfe                       # add r14d, r15d
    .byte 0x44,0x29,0xf1                       # sub ecx, r14d
    .byte 0x48,0x8d,0x94,0x24,0x2c,0x01,0x00,0x00 # lea rdx, [rsp + 300]
    .byte 0x48,0x89,0x54,0x24,0x50             # mov qword ptr [rsp + 80], rdx
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x44,0x89,0x7c,0x24,0x40             # mov dword ptr [rsp + 64], r15d
    .byte 0x8b,0x84,0x24,0x90,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 656]
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x89,0x4c,0x24,0x30                  # mov dword ptr [rsp + 48], ecx
    .byte 0x89,0x74,0x24,0x28                  # mov dword ptr [rsp + 40], esi
    .byte 0x8b,0x84,0x24,0x78,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 632]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x60,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 96], 13369376
    .byte 0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 0
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x44,0x89,0xe2                       # mov edx, r12d
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x44,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov r9d, dword ptr [rsp + 624]
    # kill: def $r9d killed $r9d killed $r9
    .byte 0xff,0x15 ; .long __imp_StretchDIBits-.-4 # call qword ptr [rip + __imp_StretchDIBits]
.LBB32_90:
    .byte 0x48,0x8b,0x84,0x24,0x88,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 392]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB32_92
    .byte 0x0f,0x28,0xb4,0x24,0x90,0x01,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 400]
    .byte 0x0f,0x28,0xbc,0x24,0xa0,0x01,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 416]
    .byte 0x44,0x0f,0x28,0x84,0x24,0xb0,0x01,0x00,0x00 # movaps xmm8, xmmword ptr [rsp + 432]
    .byte 0x44,0x0f,0x28,0x8c,0x24,0xc0,0x01,0x00,0x00 # movaps xmm9, xmmword ptr [rsp + 448]
    .byte 0x44,0x0f,0x28,0x94,0x24,0xd0,0x01,0x00,0x00 # movaps xmm10, xmmword ptr [rsp + 464]
    .byte 0x44,0x0f,0x28,0x9c,0x24,0xe0,0x01,0x00,0x00 # movaps xmm11, xmmword ptr [rsp + 480]
    .byte 0x44,0x0f,0x28,0xa4,0x24,0xf0,0x01,0x00,0x00 # movaps xmm12, xmmword ptr [rsp + 496]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x08,0x02,0x00,0x00   # add rsp, 520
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
.LBB32_9:
    .byte 0x44,0x89,0xea                       # mov edx, r13d
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0x44,0x89,0xe6                       # mov esi, r12d
.LBB32_12:
    .byte 0x29,0xd1                            # sub ecx, edx
    .byte 0x85,0xc9                            # test ecx, ecx
    jle .LBB32_90
    .byte 0x29,0xf7                            # sub edi, esi
    .byte 0x89,0x7c,0x24,0x74                  # mov dword ptr [rsp + 116], edi
    .byte 0x85,0xff                            # test edi, edi
    jle .LBB32_90
    .byte 0x89,0x54,0x24,0x7c                  # mov dword ptr [rsp + 124], edx
    .byte 0x89,0x4c,0x24,0x78                  # mov dword ptr [rsp + 120], ecx
    .byte 0x80,0xbc,0x24,0xa8,0x02,0x00,0x00,0x00 # cmp byte ptr [rsp + 680], 0
    je .LBB32_16
    .byte 0x8b,0x44,0x24,0x78                  # mov eax, dword ptr [rsp + 120]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x89,0xf2                            # mov edx, esi
    .byte 0x44,0x8b,0x44,0x24,0x7c             # mov r8d, dword ptr [rsp + 124]
    .byte 0x44,0x8b,0x4c,0x24,0x74             # mov r9d, dword ptr [rsp + 116]
    .byte 0xe8 ; .long ximg_draw_checkerboard-.-4 # call ximg_draw_checkerboard
.LBB32_16:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_GetDeviceCaps-.-4 # call qword ptr [rip + __imp_GetDeviceCaps]
    .byte 0x89,0x84,0x24,0xdc,0x00,0x00,0x00   # mov dword ptr [rsp + 220], eax
    .byte 0x66,0x0f,0x57,0xc0                  # xorpd xmm0, xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0x40,0x01,0x00,0x00 # movupd xmmword ptr [rsp + 320], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x50,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 336], 0
    .byte 0xc7,0x84,0x24,0x2c,0x01,0x00,0x00,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 300], 40
    .byte 0x8b,0x44,0x24,0x74                  # mov eax, dword ptr [rsp + 116]
    .byte 0x89,0x84,0x24,0x30,0x01,0x00,0x00   # mov dword ptr [rsp + 304], eax
    .byte 0x8b,0x44,0x24,0x78                  # mov eax, dword ptr [rsp + 120]
    .byte 0xf7,0xd8                            # neg eax
    .byte 0x89,0x84,0x24,0x34,0x01,0x00,0x00   # mov dword ptr [rsp + 308], eax
    .byte 0x48,0xc7,0x84,0x24,0x38,0x01,0x00,0x00,0x01,0x00,0x20,0x00 # mov qword ptr [rsp + 312], 2097153
    .byte 0x48,0xc7,0x84,0x24,0x10,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 272], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x94,0x24,0x2c,0x01,0x00,0x00 # lea rdx, [rsp + 300]
    .byte 0x4c,0x8d,0x8c,0x24,0x10,0x01,0x00,0x00 # lea r9, [rsp + 272]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_CreateDIBSection-.-4 # call qword ptr [rip + __imp_CreateDIBSection]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x48,0x8b,0x8c,0x24,0x10,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 272]
    .byte 0x48,0x89,0x8c,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rcx
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x84,0xca                            # test dl, cl
    je .LBB32_17
    .byte 0x48,0x89,0x9c,0x24,0xe8,0x00,0x00,0x00 # mov qword ptr [rsp + 232], rbx
    .byte 0x48,0x63,0x7d,0x00                  # movsxd rdi, dword ptr [rbp]
    .byte 0x48,0x89,0xac,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rbp
    .byte 0x8b,0x6d,0x04                       # mov ebp, dword ptr [rbp + 4]
    .byte 0x44,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov r9d, dword ptr [rsp + 624]
    .byte 0x44,0x39,0x8c,0x24,0x90,0x02,0x00,0x00 # cmp dword ptr [rsp + 656], r9d
    .byte 0x89,0xb4,0x24,0x8c,0x00,0x00,0x00   # mov dword ptr [rsp + 140], esi
    .byte 0x48,0x89,0x84,0x24,0xe0,0x00,0x00,0x00 # mov qword ptr [rsp + 224], rax
    jne .LBB32_29
    .byte 0x8b,0x8c,0x24,0x78,0x02,0x00,0x00   # mov ecx, dword ptr [rsp + 632]
    .byte 0x41,0x39,0xcf                       # cmp r15d, ecx
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x44,0x89,0xf1                       # mov ecx, r14d
    .byte 0x44,0x8b,0x84,0x24,0x80,0x02,0x00,0x00 # mov r8d, dword ptr [rsp + 640]
    .byte 0x44,0x09,0xc1                       # or ecx, r8d
    .byte 0x0f,0x98,0xc1                       # sets cl
    .byte 0x08,0xd1                            # or cl, dl
    .byte 0x43,0x8d,0x14,0x08                  # lea edx, [r8 + r9]
    .byte 0x39,0xfa                            # cmp edx, edi
    .byte 0x0f,0x9f,0xc2                       # setg dl
    .byte 0x08,0xca                            # or dl, cl
    .byte 0x43,0x8d,0x0c,0x37                  # lea ecx, [r15 + r14]
    .byte 0x39,0xe9                            # cmp ecx, ebp
    .byte 0x0f,0x9f,0xc1                       # setg cl
    .byte 0x08,0xd1                            # or cl, dl
    je .LBB32_20
.LBB32_29:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0x84,0x24,0x90,0x02,0x00,0x00 # cvtsi2sd xmm0, dword ptr [rsp + 656]
    .byte 0xf2,0x41,0x0f,0x2a,0xc9             # cvtsi2sd xmm1, r9d
    .byte 0xf2,0x41,0x0f,0x2a,0xf7             # cvtsi2sd xmm6, r15d
    .byte 0x8b,0x8c,0x24,0x78,0x02,0x00,0x00   # mov ecx, dword ptr [rsp + 632]
    .byte 0xf2,0x0f,0x2a,0xd1                  # cvtsi2sd xmm2, ecx
    .byte 0x66,0x0f,0x14,0xf0                  # unpcklpd xmm6, xmm0
    .byte 0x66,0x0f,0x14,0xd1                  # unpcklpd xmm2, xmm1
    .byte 0x66,0x0f,0x5e,0xf2                  # divpd xmm6, xmm2
    .byte 0x80,0xbc,0x24,0xa0,0x02,0x00,0x00,0x00 # cmp byte ptr [rsp + 672], 0
    .byte 0x8b,0x4c,0x24,0x78                  # mov ecx, dword ptr [rsp + 120]
    .byte 0x8b,0x54,0x24,0x7c                  # mov edx, dword ptr [rsp + 124]
    .byte 0x48,0x89,0xbc,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], rdi
    je .LBB32_30
    .byte 0x66,0x0f,0x28,0x05 ; .long __xmm@3ffccccccccccccd3ffccccccccccccd-.-4 # movapd xmm0, xmmword ptr [rip + __xmm@3ffccccccccccccd3ffccccccccccccd]
    .byte 0x66,0x0f,0xc2,0xc6,0x02             # cmplepd xmm0, xmm6
    .byte 0x66,0x0f,0x50,0xc0                  # movmskpd eax, xmm0
    # kill: def $edx killed $edx def $rdx
    .byte 0x44,0x29,0xea                       # sub edx, r13d
    .byte 0x48,0x89,0x94,0x24,0xf8,0x00,0x00,0x00 # mov qword ptr [rsp + 248], rdx
    .byte 0x8b,0x54,0x24,0x74                  # mov edx, dword ptr [rsp + 116]
    .byte 0x48,0x89,0x94,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], rdx
    .byte 0x48,0x8d,0x14,0x95,0x00,0x00,0x00,0x00 # lea rdx, [4*rdx]
    .byte 0x48,0x89,0x94,0x24,0xf0,0x00,0x00,0x00 # mov qword ptr [rsp + 240], rdx
    .byte 0x89,0xf2                            # mov edx, esi
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x41,0x0f,0x2a,0xc6             # cvtsi2sd xmm0, r14d
    .byte 0x44,0x29,0xe2                       # sub edx, r12d
    .byte 0x48,0x89,0x94,0x24,0x00,0x01,0x00,0x00 # mov qword ptr [rsp + 256], rdx
    .byte 0x8b,0x94,0x24,0x80,0x02,0x00,0x00   # mov edx, dword ptr [rsp + 640]
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x0f,0x2a,0xca                  # cvtsi2sd xmm1, edx
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB32_34
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x48,0x89,0x84,0x24,0xb8,0x00,0x00,0x00 # mov qword ptr [rsp + 184], rax
    .byte 0x66,0x0f,0x28,0xd6                  # movapd xmm2, xmm6
    .byte 0x66,0x0f,0x15,0xd6                  # unpckhpd xmm2, xmm6
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x31,0xd2                            # xor edx, edx
    jmp .LBB32_44
.LBB32_49:
    .byte 0x48,0x8b,0x94,0x24,0xc0,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 192]
    .byte 0x48,0xff,0xc2                       # inc rdx
    .byte 0x48,0x3b,0x94,0x24,0xb8,0x00,0x00,0x00 # cmp rdx, qword ptr [rsp + 184]
    je .LBB32_75
.LBB32_44:  # loop
    .byte 0x48,0x8b,0x84,0x24,0xf8,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 248]
    .byte 0x01,0xd0                            # add eax, edx
    .byte 0x0f,0x57,0xdb                       # xorps xmm3, xmm3
    .byte 0xf2,0x0f,0x2a,0xd8                  # cvtsi2sd xmm3, eax
    .byte 0xf2,0x0f,0x59,0xde                  # mulsd xmm3, xmm6
    .byte 0xf2,0x0f,0x58,0xd8                  # addsd xmm3, xmm0
    .byte 0x66,0x0f,0x28,0xe6                  # movapd xmm4, xmm6
    .byte 0xf2,0x0f,0x58,0xe3                  # addsd xmm4, xmm3
    .byte 0xf2,0x44,0x0f,0x2c,0xdb             # cvttsd2si r11d, xmm3
    .byte 0xf2,0x0f,0x2c,0xc4                  # cvttsd2si eax, xmm4
    .byte 0x66,0x0f,0xe6,0xdc                  # cvttpd2dq xmm3, xmm4
    .byte 0xf3,0x0f,0xe6,0xdb                  # cvtdq2pd xmm3, xmm3
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x66,0x0f,0x2e,0xe3                  # ucomisd xmm4, xmm3
    .byte 0x0f,0x97,0xc1                       # seta cl
    .byte 0x01,0xc1                            # add ecx, eax
    .byte 0x41,0x8d,0x73,0x01                  # lea esi, [r11 + 1]
    .byte 0x44,0x39,0xd9                       # cmp ecx, r11d
    .byte 0x0f,0x4f,0xf1                       # cmovg esi, ecx
    .byte 0x45,0x85,0xdb                       # test r11d, r11d
    .byte 0x45,0x0f,0x4e,0xd8                  # cmovle r11d, r8d
    .byte 0x39,0xee                            # cmp esi, ebp
    .byte 0x0f,0x4d,0xf5                       # cmovge esi, ebp
    .byte 0x48,0x89,0x94,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rdx
    .byte 0x49,0x89,0xd1                       # mov r9, rdx
    .byte 0x4c,0x0f,0xaf,0x8c,0x24,0xf0,0x00,0x00,0x00 # imul r9, qword ptr [rsp + 240]
    .byte 0x4c,0x03,0x8c,0x24,0x80,0x00,0x00,0x00 # add r9, qword ptr [rsp + 128]
    .byte 0x89,0xf0                            # mov eax, esi
    .byte 0x44,0x29,0xd8                       # sub eax, r11d
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xe1,0x08                  # shl rcx, 8
    .byte 0x48,0x29,0xc1                       # sub rcx, rax
    .byte 0x48,0x89,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov qword ptr [rsp + 200], rcx
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4c,0x89,0x9c,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], r11
    .byte 0x4c,0x89,0x8c,0x24,0xd0,0x00,0x00,0x00 # mov qword ptr [rsp + 208], r9
    jmp .LBB32_45
    .p2align 4
.LBB32_47:
    .byte 0x8d,0x04,0x9d,0x00,0x00,0x00,0x00   # lea eax, [4*rbx]
    .byte 0x48,0x98                            # cdqe
    .byte 0x41,0xc7,0x04,0x01,0x00,0x00,0x00,0x00 # mov dword ptr [r9 + rax], 0
.LBB32_48:
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x48,0x3b,0x9c,0x24,0xa0,0x00,0x00,0x00 # cmp rbx, qword ptr [rsp + 160]
    je .LBB32_49
.LBB32_45:                              .byte 0x48,0x8b,0x84,0x24,0x00,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 256]
    .byte 0x01,0xd8                            # add eax, ebx
    .byte 0x0f,0x57,0xdb                       # xorps xmm3, xmm3
    .byte 0xf2,0x0f,0x2a,0xd8                  # cvtsi2sd xmm3, eax
    .byte 0xf2,0x0f,0x59,0xda                  # mulsd xmm3, xmm2
    .byte 0xf2,0x0f,0x58,0xd9                  # addsd xmm3, xmm1
    .byte 0x66,0x0f,0x28,0xe2                  # movapd xmm4, xmm2
    .byte 0xf2,0x0f,0x58,0xe3                  # addsd xmm4, xmm3
    .byte 0xf2,0x0f,0x2c,0xc3                  # cvttsd2si eax, xmm3
    .byte 0xf2,0x0f,0x2c,0xcc                  # cvttsd2si ecx, xmm4
    .byte 0x66,0x0f,0xe6,0xdc                  # cvttpd2dq xmm3, xmm4
    .byte 0xf3,0x0f,0xe6,0xdb                  # cvtdq2pd xmm3, xmm3
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x66,0x0f,0x2e,0xe3                  # ucomisd xmm4, xmm3
    .byte 0x0f,0x97,0xc2                       # seta dl
    .byte 0x01,0xca                            # add edx, ecx
    .byte 0x8d,0x48,0x01                       # lea ecx, [rax + 1]
    .byte 0x39,0xc2                            # cmp edx, eax
    .byte 0x0f,0x4f,0xca                       # cmovg ecx, edx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x41,0x0f,0x4e,0xc0                  # cmovle eax, r8d
    .byte 0x39,0xf9                            # cmp ecx, edi
    .byte 0x41,0x89,0xff                       # mov r15d, edi
    .byte 0x44,0x0f,0x4c,0xf9                  # cmovl r15d, ecx
    .byte 0x41,0x29,0xc7                       # sub r15d, eax
    jle .LBB32_47
    .byte 0x41,0x39,0xf3                       # cmp r11d, esi
    jge .LBB32_47
    .byte 0x48,0x89,0x9c,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rbx
    .byte 0x48,0x8b,0x94,0x24,0xa8,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 168]
    .byte 0x4c,0x8b,0x42,0x10                  # mov r8, qword ptr [rdx + 16]
    .byte 0x48,0x63,0x52,0x08                  # movsxd rdx, dword ptr [rdx + 8]
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x4c,0x89,0xd8                       # mov rax, r11
    .byte 0x48,0x0f,0xaf,0xc2                  # imul rax, rdx
    .byte 0x4d,0x8d,0x2c,0x00                  # lea r13, [r8 + rax]
    .byte 0x49,0x83,0xc5,0x03                  # add r13, 3
    .byte 0x4c,0x63,0xe1                       # movsxd r12, ecx
    .byte 0x4d,0x39,0xcc                       # cmp r12, r9
    .byte 0x4d,0x0f,0x4d,0xe1                  # cmovge r12, r9
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB32_64
    .p2align 4
.LBB32_68:
    .byte 0x49,0xff,0xc3                       # inc r11
    .byte 0x49,0x01,0xd5                       # add r13, rdx
    .byte 0x49,0x39,0xf3                       # cmp r11, rsi
    je .LBB32_50
.LBB32_64:                              .byte 0x49,0x89,0xfa                       # mov r10, rdi
    jmp .LBB32_65
    .p2align 4
.LBB32_67:
    .byte 0x49,0xff,0xc2                       # inc r10
    .byte 0x45,0x39,0xd4                       # cmp r12d, r10d
    je .LBB32_68
.LBB32_65:                              .byte 0x47,0x0f,0xb6,0x74,0x95,0x00        # movzx r14d, byte ptr [r13 + 4*r10]
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB32_67
    .byte 0x43,0x0f,0xb6,0x5c,0x95,0xfd        # movzx ebx, byte ptr [r13 + 4*r10 - 3]
    .byte 0x49,0x0f,0xaf,0xde                  # imul rbx, r14
    .byte 0x49,0x01,0xd9                       # add r9, rbx
    .byte 0x43,0x0f,0xb6,0x5c,0x95,0xfe        # movzx ebx, byte ptr [r13 + 4*r10 - 2]
    .byte 0x49,0x0f,0xaf,0xde                  # imul rbx, r14
    .byte 0x49,0x01,0xd8                       # add r8, rbx
    .byte 0x43,0x0f,0xb6,0x5c,0x95,0xff        # movzx ebx, byte ptr [r13 + 4*r10 - 1]
    .byte 0x49,0x0f,0xaf,0xde                  # imul rbx, r14
    .byte 0x48,0x01,0xd9                       # add rcx, rbx
    .byte 0x44,0x89,0xf3                       # mov ebx, r14d
    .byte 0xc1,0xe3,0x08                       # shl ebx, 8
    .byte 0x4c,0x29,0xf3                       # sub rbx, r14
    .byte 0x48,0x01,0xd8                       # add rax, rbx
    jmp .LBB32_67
    .p2align 4
.LBB32_50:
    .byte 0x4c,0x0f,0xaf,0xbc,0x24,0xc8,0x00,0x00,0x00 # imul r15, qword ptr [rsp + 200]
    .byte 0x4d,0x89,0xfb                       # mov r11, r15
    .byte 0x49,0xd1,0xeb                       # shr r11
    .byte 0x4c,0x01,0xd8                       # add rax, r11
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x4c,0x09,0xfa                       # or rdx, r15
    .byte 0x48,0xc1,0xea,0x20                  # shr rdx, 32
    je .LBB32_51
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0xf7,0xf7                       # div r15
    .byte 0x49,0x89,0xc2                       # mov r10, rax
    jmp .LBB32_53
.LBB32_51:
    # kill: def $eax killed $eax killed $rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xf7,0xf7                       # div r15d
    .byte 0x41,0x89,0xc2                       # mov r10d, eax
.LBB32_53:
    .byte 0x48,0x8b,0xbc,0x24,0xb0,0x00,0x00,0x00 # mov rdi, qword ptr [rsp + 176]
    .byte 0x48,0x8b,0x9c,0x24,0x98,0x00,0x00,0x00 # mov rbx, qword ptr [rsp + 152]
    .byte 0x4d,0x01,0xd9                       # add r9, r11
    .byte 0x4c,0x89,0xc8                       # mov rax, r9
    .byte 0x4c,0x09,0xf8                       # or rax, r15
    .byte 0x48,0xc1,0xe8,0x20                  # shr rax, 32
    je .LBB32_54
    .byte 0x4c,0x89,0xc8                       # mov rax, r9
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0xf7,0xf7                       # div r15
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    jmp .LBB32_56
.LBB32_54:
    .byte 0x44,0x89,0xc8                       # mov eax, r9d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xf7,0xf7                       # div r15d
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
.LBB32_56:
    .byte 0x4d,0x01,0xd8                       # add r8, r11
    .byte 0x4c,0x89,0xc0                       # mov rax, r8
    .byte 0x4c,0x09,0xf8                       # or rax, r15
    .byte 0x48,0xc1,0xe8,0x20                  # shr rax, 32
    je .LBB32_57
    .byte 0x4c,0x89,0xc0                       # mov rax, r8
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0xf7,0xf7                       # div r15
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    jmp .LBB32_59
.LBB32_57:
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xf7,0xf7                       # div r15d
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
.LBB32_59:
    .byte 0x4c,0x01,0xd9                       # add rcx, r11
    .byte 0x48,0x89,0xc8                       # mov rax, rcx
    .byte 0x4c,0x09,0xf8                       # or rax, r15
    .byte 0x48,0xc1,0xe8,0x20                  # shr rax, 32
    je .LBB32_60
    .byte 0x48,0x89,0xc8                       # mov rax, rcx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0xf7,0xf7                       # div r15
    jmp .LBB32_62
.LBB32_60:
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xf7,0xf7                       # div r15d
    # kill: def $eax killed $eax def $rax
.LBB32_62:
    .byte 0x4c,0x8b,0x9c,0x24,0x90,0x00,0x00,0x00 # mov r11, qword ptr [rsp + 144]
    .byte 0x41,0x81,0xfa,0xff,0x00,0x00,0x00   # cmp r10d, 255
    .byte 0xb9,0xff,0x00,0x00,0x00             # mov ecx, 255
    .byte 0x44,0x0f,0x43,0xd1                  # cmovae r10d, ecx
    .byte 0x45,0x39,0xca                       # cmp r10d, r9d
    .byte 0x45,0x0f,0x42,0xca                  # cmovb r9d, r10d
    .byte 0x45,0x39,0xc2                       # cmp r10d, r8d
    .byte 0x45,0x0f,0x42,0xc2                  # cmovb r8d, r10d
    .byte 0x41,0x39,0xc2                       # cmp r10d, eax
    .byte 0x41,0x0f,0x42,0xc2                  # cmovb eax, r10d
    .byte 0x8d,0x0c,0x9d,0x00,0x00,0x00,0x00   # lea ecx, [4*rbx]
    .byte 0x48,0x63,0xc9                       # movsxd rcx, ecx
    .byte 0x48,0x8b,0x94,0x24,0xd0,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 208]
    .byte 0x44,0x88,0x0c,0x0a                  # mov byte ptr [rdx + rcx], r9b
    .byte 0x49,0x89,0xd1                       # mov r9, rdx
    .byte 0x44,0x88,0x44,0x0a,0x01             # mov byte ptr [rdx + rcx + 1], r8b
    .byte 0x88,0x44,0x0a,0x02                  # mov byte ptr [rdx + rcx + 2], al
    .byte 0x44,0x88,0x54,0x0a,0x03             # mov byte ptr [rdx + rcx + 3], r10b
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB32_48
.LBB32_17:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB32_81
    jmp .LBB32_90
.LBB32_30:
    .byte 0xf2,0x41,0x0f,0x2a,0xfe             # cvtsi2sd xmm7, r14d
    .byte 0x89,0xf0                            # mov eax, esi
    .byte 0x89,0xd6                            # mov esi, edx
    .byte 0x44,0x29,0xee                       # sub esi, r13d
    .byte 0x44,0x8b,0x44,0x24,0x74             # mov r8d, dword ptr [rsp + 116]
    .byte 0x8b,0x94,0x24,0x80,0x02,0x00,0x00   # mov edx, dword ptr [rsp + 640]
    .byte 0xf2,0x44,0x0f,0x2a,0xc2             # cvtsi2sd xmm8, edx
    .byte 0x4c,0x89,0x84,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], r8
    .byte 0x4e,0x8d,0x3c,0x85,0x00,0x00,0x00,0x00 # lea r15, [4*r8]
    .byte 0x41,0x89,0xc5                       # mov r13d, eax
    .byte 0x45,0x29,0xe5                       # sub r13d, r12d
    .byte 0x41,0x89,0xcc                       # mov r12d, ecx
    .byte 0x66,0x44,0x0f,0x28,0xce             # movapd xmm9, xmm6
    .byte 0x66,0x44,0x0f,0x15,0xce             # unpckhpd xmm9, xmm6
    .byte 0xf2,0x44,0x0f,0x10,0x15 ; .long __real@3fe0000000000000-.-4 # movsd xmm10, qword ptr [rip + 0.5]
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB32_31
.LBB32_32:
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long memset-.-4              # call memset
.LBB32_74:
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x4d,0x39,0xe6                       # cmp r14, r12
    je .LBB32_75
.LBB32_31:  # loop
    .byte 0x42,0x8d,0x04,0x36                  # lea eax, [rsi + r14]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0xf2,0x41,0x0f,0x58,0xc2             # addsd xmm0, xmm10
    .byte 0xf2,0x0f,0x59,0xc6                  # mulsd xmm0, xmm6
    .byte 0xf2,0x0f,0x58,0xc7                  # addsd xmm0, xmm7
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0x0f,0xaf,0xcf                  # imul rcx, r15
    .byte 0x48,0x03,0x8c,0x24,0x80,0x00,0x00,0x00 # add rcx, qword ptr [rsp + 128]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x99,0xc2                       # setns dl
    .byte 0x39,0xc5                            # cmp ebp, eax
    .byte 0x41,0x0f,0x9f,0xc0                  # setg r8b
    .byte 0x44,0x84,0xc2                       # test dl, r8b
    je .LBB32_32
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0x4c,0x8b,0x84,0x24,0xa8,0x00,0x00,0x00 # mov r8, qword ptr [rsp + 168]
    .byte 0x49,0x63,0x40,0x08                  # movsxd rax, dword ptr [r8 + 8]
    .byte 0x48,0x0f,0xaf,0xc2                  # imul rax, rdx
    .byte 0x49,0x03,0x40,0x10                  # add rax, qword ptr [r8 + 16]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x4c,0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov r9, qword ptr [rsp + 160]
    jmp .LBB32_70
    .p2align 4
.LBB32_72:
    .byte 0x45,0x89,0xd3                       # mov r11d, r10d
    .byte 0x46,0x0f,0xb6,0x54,0x98,0x03        # movzx r10d, byte ptr [rax + 4*r11 + 3]
    .byte 0x42,0x0f,0xb6,0x3c,0x98             # movzx edi, byte ptr [rax + 4*r11]
    .byte 0x41,0x0f,0xaf,0xfa                  # imul edi, r10d
    .byte 0x83,0xc7,0x7f                       # add edi, 127
    .byte 0x0f,0xb7,0xff                       # movzx edi, di
    .byte 0x69,0xff,0x81,0x80,0x00,0x00        # imul edi, edi, 32897
    .byte 0xc1,0xef,0x17                       # shr edi, 23
    .byte 0x48,0x63,0xda                       # movsxd rbx, edx
    .byte 0x40,0x88,0x3c,0x19                  # mov byte ptr [rcx + rbx], dil
    .byte 0x42,0x0f,0xb6,0x7c,0x98,0x01        # movzx edi, byte ptr [rax + 4*r11 + 1]
    .byte 0x41,0x0f,0xaf,0xfa                  # imul edi, r10d
    .byte 0x83,0xc7,0x7f                       # add edi, 127
    .byte 0x0f,0xb7,0xff                       # movzx edi, di
    .byte 0x69,0xff,0x81,0x80,0x00,0x00        # imul edi, edi, 32897
    .byte 0xc1,0xef,0x17                       # shr edi, 23
    .byte 0x40,0x88,0x7c,0x19,0x01             # mov byte ptr [rcx + rbx + 1], dil
    .byte 0x48,0x8b,0xbc,0x24,0xb0,0x00,0x00,0x00 # mov rdi, qword ptr [rsp + 176]
    .byte 0x46,0x0f,0xb6,0x5c,0x98,0x02        # movzx r11d, byte ptr [rax + 4*r11 + 2]
    .byte 0x45,0x0f,0xaf,0xda                  # imul r11d, r10d
    .byte 0x41,0x83,0xc3,0x7f                  # add r11d, 127
    .byte 0x45,0x0f,0xb7,0xdb                  # movzx r11d, r11w
    .byte 0x45,0x69,0xdb,0x81,0x80,0x00,0x00   # imul r11d, r11d, 32897
    .byte 0x41,0xc1,0xeb,0x17                  # shr r11d, 23
    .byte 0x44,0x88,0x5c,0x19,0x02             # mov byte ptr [rcx + rbx + 2], r11b
    .byte 0x44,0x88,0x54,0x19,0x03             # mov byte ptr [rcx + rbx + 3], r10b
.LBB32_73:
    .byte 0x83,0xc2,0x04                       # add edx, 4
    .byte 0x41,0xff,0xc0                       # inc r8d
    .byte 0x49,0xff,0xc9                       # dec r9
    je .LBB32_74
.LBB32_70:                              .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x41,0x0f,0x2a,0xc0             # cvtsi2sd xmm0, r8d
    .byte 0xf2,0x41,0x0f,0x58,0xc2             # addsd xmm0, xmm10
    .byte 0xf2,0x41,0x0f,0x59,0xc1             # mulsd xmm0, xmm9
    .byte 0xf2,0x41,0x0f,0x58,0xc0             # addsd xmm0, xmm8
    .byte 0xf2,0x44,0x0f,0x2c,0xd0             # cvttsd2si r10d, xmm0
    .byte 0x45,0x85,0xd2                       # test r10d, r10d
    .byte 0x41,0x0f,0x99,0xc3                  # setns r11b
    .byte 0x44,0x39,0xd7                       # cmp edi, r10d
    .byte 0x0f,0x9f,0xc3                       # setg bl
    .byte 0x41,0x84,0xdb                       # test r11b, bl
    jne .LBB32_72
    .byte 0x4c,0x63,0xd2                       # movsxd r10, edx
    .byte 0x42,0xc7,0x04,0x11,0x00,0x00,0x00,0x00 # mov dword ptr [rcx + r10], 0
    jmp .LBB32_73
.LBB32_20:
    .byte 0x45,0x29,0xee                       # sub r14d, r13d
    .byte 0x44,0x03,0x74,0x24,0x7c             # add r14d, dword ptr [rsp + 124]
    .byte 0x8b,0x84,0x24,0x80,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 640]
    .byte 0x44,0x29,0xe0                       # sub eax, r12d
    .byte 0x01,0xf0                            # add eax, esi
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0xc1,0xe0,0x02                  # shl rax, 2
    .byte 0x8b,0x4c,0x24,0x74                  # mov ecx, dword ptr [rsp + 116]
    .byte 0x48,0x8d,0x14,0x8d,0x00,0x00,0x00,0x00 # lea rdx, [4*rcx]
    .byte 0x44,0x8b,0x44,0x24,0x78             # mov r8d, dword ptr [rsp + 120]
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    jmp .LBB32_21
.LBB32_28:
    .byte 0x49,0xff,0xc1                       # inc r9
    .byte 0x4d,0x39,0xc1                       # cmp r9, r8
    je .LBB32_75
.LBB32_21:  # loop
    .byte 0x47,0x8d,0x14,0x0e                  # lea r10d, [r14 + r9]
    .byte 0x4d,0x63,0xda                       # movsxd r11, r10d
    .byte 0x48,0x8b,0xb4,0x24,0xa8,0x00,0x00,0x00 # mov rsi, qword ptr [rsp + 168]
    .byte 0x4c,0x63,0x56,0x08                  # movsxd r10, dword ptr [rsi + 8]
    .byte 0x4d,0x0f,0xaf,0xd3                  # imul r10, r11
    .byte 0x4c,0x03,0x56,0x10                  # add r10, qword ptr [rsi + 16]
    .byte 0x49,0x01,0xc2                       # add r10, rax
    .byte 0x49,0x89,0xd3                       # mov r11, rdx
    .byte 0x4d,0x0f,0xaf,0xd9                  # imul r11, r9
    .byte 0x4c,0x03,0x9c,0x24,0x80,0x00,0x00,0x00 # add r11, qword ptr [rsp + 128]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    jmp .LBB32_22
    .p2align 4
.LBB32_25:
    .byte 0x48,0x63,0xfe                       # movsxd rdi, esi
    .byte 0x41,0xc7,0x04,0x3b,0x00,0x00,0x00,0x00 # mov dword ptr [r11 + rdi], 0
.LBB32_27:
    .byte 0x83,0xc6,0x04                       # add esi, 4
    .byte 0x48,0xff,0xcb                       # dec rbx
    je .LBB32_28
.LBB32_22:                              .byte 0x8d,0x7e,0x03                       # lea edi, [rsi + 3]
    .byte 0x48,0x63,0xff                       # movsxd rdi, edi
    .byte 0x41,0x0f,0xb6,0x2c,0x3a             # movzx ebp, byte ptr [r10 + rdi]
    .byte 0x85,0xed                            # test ebp, ebp
    je .LBB32_25
    .byte 0x4c,0x63,0xfe                       # movsxd r15, esi
    .byte 0x81,0xfd,0xff,0x00,0x00,0x00        # cmp ebp, 255
    jne .LBB32_26
    .byte 0x43,0x0f,0xb6,0x2c,0x3a             # movzx ebp, byte ptr [r10 + r15]
    .byte 0x43,0x88,0x2c,0x3b                  # mov byte ptr [r11 + r15], bpl
    .byte 0x8d,0x6e,0x01                       # lea ebp, [rsi + 1]
    .byte 0x4c,0x63,0xfd                       # movsxd r15, ebp
    .byte 0x43,0x0f,0xb6,0x2c,0x3a             # movzx ebp, byte ptr [r10 + r15]
    .byte 0x43,0x88,0x2c,0x3b                  # mov byte ptr [r11 + r15], bpl
    .byte 0x8d,0x6e,0x02                       # lea ebp, [rsi + 2]
    .byte 0x4c,0x63,0xfd                       # movsxd r15, ebp
    .byte 0x43,0x0f,0xb6,0x2c,0x3a             # movzx ebp, byte ptr [r10 + r15]
    .byte 0x43,0x88,0x2c,0x3b                  # mov byte ptr [r11 + r15], bpl
    .byte 0x41,0xc6,0x04,0x3b,0xff             # mov byte ptr [r11 + rdi], -1
    jmp .LBB32_27
    .p2align 4
.LBB32_26:
    .byte 0x47,0x0f,0xb6,0x24,0x3a             # movzx r12d, byte ptr [r10 + r15]
    .byte 0x44,0x0f,0xaf,0xe5                  # imul r12d, ebp
    .byte 0x41,0x83,0xc4,0x7f                  # add r12d, 127
    .byte 0x45,0x0f,0xb7,0xe4                  # movzx r12d, r12w
    .byte 0x45,0x69,0xe4,0x81,0x80,0x00,0x00   # imul r12d, r12d, 32897
    .byte 0x41,0xc1,0xec,0x17                  # shr r12d, 23
    .byte 0x47,0x88,0x24,0x3b                  # mov byte ptr [r11 + r15], r12b
    .byte 0x44,0x8d,0x7e,0x01                  # lea r15d, [rsi + 1]
    .byte 0x4d,0x63,0xff                       # movsxd r15, r15d
    .byte 0x47,0x0f,0xb6,0x24,0x3a             # movzx r12d, byte ptr [r10 + r15]
    .byte 0x44,0x0f,0xaf,0xe5                  # imul r12d, ebp
    .byte 0x41,0x83,0xc4,0x7f                  # add r12d, 127
    .byte 0x45,0x0f,0xb7,0xe4                  # movzx r12d, r12w
    .byte 0x45,0x69,0xe4,0x81,0x80,0x00,0x00   # imul r12d, r12d, 32897
    .byte 0x41,0xc1,0xec,0x17                  # shr r12d, 23
    .byte 0x47,0x88,0x24,0x3b                  # mov byte ptr [r11 + r15], r12b
    .byte 0x44,0x8d,0x7e,0x02                  # lea r15d, [rsi + 2]
    .byte 0x4d,0x63,0xff                       # movsxd r15, r15d
    .byte 0x47,0x0f,0xb6,0x24,0x3a             # movzx r12d, byte ptr [r10 + r15]
    .byte 0x44,0x0f,0xaf,0xe5                  # imul r12d, ebp
    .byte 0x41,0x83,0xc4,0x7f                  # add r12d, 127
    .byte 0x45,0x0f,0xb7,0xe4                  # movzx r12d, r12w
    .byte 0x45,0x69,0xe4,0x81,0x80,0x00,0x00   # imul r12d, r12d, 32897
    .byte 0x41,0xc1,0xec,0x17                  # shr r12d, 23
    .byte 0x47,0x88,0x24,0x3b                  # mov byte ptr [r11 + r15], r12b
    .byte 0x41,0x88,0x2c,0x3b                  # mov byte ptr [r11 + rdi], bpl
    jmp .LBB32_27
.LBB32_34:
    .byte 0x44,0x8d,0x5f,0xff                  # lea r11d, [rdi - 1]
    .byte 0x44,0x8d,0x75,0xff                  # lea r14d, [rbp - 1]
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x48,0x89,0x84,0x24,0x08,0x01,0x00,0x00 # mov qword ptr [rsp + 264], rax
    .byte 0x66,0x0f,0x28,0xd6                  # movapd xmm2, xmm6
    .byte 0x66,0x0f,0x15,0xd6                  # unpckhpd xmm2, xmm6
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0xf2,0x0f,0x10,0x1d ; .long __real@3fe0000000000000-.-4 # movsd xmm3, qword ptr [rip + 0.5]
    .byte 0xf2,0x0f,0x10,0x25 ; .long __real@bfe0000000000000-.-4 # movsd xmm4, qword ptr [rip + -0.5]
    .byte 0xf2,0x0f,0x10,0x2d ; .long __real@bff0000000000000-.-4 # movsd xmm5, qword ptr [rip + -1]
    .byte 0xf2,0x0f,0x10,0x3d ; .long __real@3ff0000000000000-.-4 # movsd xmm7, qword ptr [rip + 1]
    .byte 0xf2,0x44,0x0f,0x10,0x05 ; .long __real@4070000000000000-.-4 # movsd xmm8, qword ptr [rip + 256]
    .byte 0x31,0xc9                            # xor ecx, ecx
    jmp .LBB32_35
.LBB32_42:
    .byte 0x48,0x8b,0x8c,0x24,0xb8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 184]
    .byte 0x48,0xff,0xc1                       # inc rcx
    .byte 0x48,0x3b,0x8c,0x24,0x08,0x01,0x00,0x00 # cmp rcx, qword ptr [rsp + 264]
    je .LBB32_75
.LBB32_35:  # loop
    .byte 0x48,0x8b,0x84,0x24,0xf8,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 248]
    .byte 0x01,0xc8                            # add eax, ecx
    .byte 0xf2,0x44,0x0f,0x2a,0xc8             # cvtsi2sd xmm9, eax
    .byte 0xf2,0x44,0x0f,0x58,0xcb             # addsd xmm9, xmm3
    .byte 0xf2,0x44,0x0f,0x59,0xce             # mulsd xmm9, xmm6
    .byte 0xf2,0x44,0x0f,0x58,0xc8             # addsd xmm9, xmm0
    .byte 0xf2,0x44,0x0f,0x58,0xcc             # addsd xmm9, xmm4
    .byte 0x66,0x45,0x0f,0x28,0xd1             # movapd xmm10, xmm9
    .byte 0xf2,0x44,0x0f,0x58,0xd5             # addsd xmm10, xmm5
    .byte 0x66,0x45,0x0f,0x57,0xdb             # xorpd xmm11, xmm11
    .byte 0xf2,0x45,0x0f,0xc2,0xd9,0x02        # cmplesd xmm11, xmm9
    .byte 0x66,0x45,0x0f,0x28,0xe3             # movapd xmm12, xmm11
    .byte 0x66,0x45,0x0f,0x54,0xe1             # andpd xmm12, xmm9
    .byte 0x66,0x45,0x0f,0x55,0xda             # andnpd xmm11, xmm10
    .byte 0x66,0x45,0x0f,0x56,0xdc             # orpd xmm11, xmm12
    .byte 0xf2,0x41,0x0f,0x2c,0xc3             # cvttsd2si eax, xmm11
    .byte 0x66,0x45,0x0f,0xe6,0xd3             # cvttpd2dq xmm10, xmm11
    .byte 0xf3,0x45,0x0f,0xe6,0xd2             # cvtdq2pd xmm10, xmm10
    .byte 0xf2,0x45,0x0f,0x5c,0xca             # subsd xmm9, xmm10
    .byte 0x66,0x45,0x0f,0x57,0xd2             # xorpd xmm10, xmm10
    .byte 0xf2,0x45,0x0f,0x5f,0xd1             # maxsd xmm10, xmm9
    .byte 0x66,0x44,0x0f,0x28,0xcf             # movapd xmm9, xmm7
    .byte 0xf2,0x45,0x0f,0x5d,0xca             # minsd xmm9, xmm10
    .byte 0x48,0x89,0x84,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rax
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x84,0x24,0x90,0x00,0x00,0x00   # mov dword ptr [rsp + 144], eax
    .byte 0xf2,0x45,0x0f,0x59,0xc8             # mulsd xmm9, xmm8
    .byte 0xf2,0x44,0x0f,0x58,0xcb             # addsd xmm9, xmm3
    .byte 0xf2,0x49,0x0f,0x2c,0xd1             # cvttsd2si rdx, xmm9
    .byte 0x81,0xfa,0x00,0x01,0x00,0x00        # cmp edx, 256
    .byte 0xb8,0x00,0x01,0x00,0x00             # mov eax, 256
    .byte 0x0f,0x43,0xd0                       # cmovae edx, eax
    .byte 0x48,0x89,0x94,0x24,0xd0,0x00,0x00,0x00 # mov qword ptr [rsp + 208], rdx
    .byte 0x29,0xd0                            # sub eax, edx
    .byte 0x89,0x84,0x24,0xc8,0x00,0x00,0x00   # mov dword ptr [rsp + 200], eax
    .byte 0x48,0x89,0x8c,0x24,0xb8,0x00,0x00,0x00 # mov qword ptr [rsp + 184], rcx
    .byte 0x48,0x0f,0xaf,0x8c,0x24,0xf0,0x00,0x00,0x00 # imul rcx, qword ptr [rsp + 240]
    .byte 0x48,0x03,0x8c,0x24,0x80,0x00,0x00,0x00 # add rcx, qword ptr [rsp + 128]
    .byte 0x48,0x89,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rcx
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    jmp .LBB32_36
    .p2align 4
.LBB32_41:
    .byte 0x48,0x05,0x00,0x80,0x7f,0x00        # add rax, 8355840
    .byte 0x48,0xbe,0x81,0x80,0x80,0x80,0x80,0x80,0x80,0x80 # movabs rsi, -9187201950435737471
    .byte 0x48,0xf7,0xe6                       # mul rsi
    .byte 0x49,0x89,0xd2                       # mov r10, rdx
    .byte 0x49,0xc1,0xea,0x17                  # shr r10, 23
    .byte 0x49,0x81,0xc1,0x00,0x80,0x7f,0x00   # add r9, 8355840
    .byte 0x4c,0x89,0xc8                       # mov rax, r9
    .byte 0x48,0xf7,0xe6                       # mul rsi
    .byte 0x49,0x89,0xd1                       # mov r9, rdx
    .byte 0x49,0x81,0xc0,0x00,0x80,0x7f,0x00   # add r8, 8355840
    .byte 0x4c,0x89,0xc0                       # mov rax, r8
    .byte 0x48,0xf7,0xe6                       # mul rsi
    .byte 0x49,0x89,0xd0                       # mov r8, rdx
    .byte 0x49,0xc1,0xe9,0x17                  # shr r9, 23
    .byte 0x49,0xc1,0xe8,0x17                  # shr r8, 23
    .byte 0x48,0x81,0xc1,0x00,0x80,0x7f,0x00   # add rcx, 8355840
    .byte 0x48,0x89,0xc8                       # mov rax, rcx
    .byte 0x48,0xf7,0xe6                       # mul rsi
    .byte 0x48,0xc1,0xea,0x17                  # shr rdx, 23
    .byte 0x41,0x81,0xfa,0xff,0x00,0x00,0x00   # cmp r10d, 255
    .byte 0xb8,0xff,0x00,0x00,0x00             # mov eax, 255
    .byte 0x44,0x0f,0x43,0xd0                  # cmovae r10d, eax
    .byte 0x45,0x39,0xca                       # cmp r10d, r9d
    .byte 0x45,0x0f,0x42,0xca                  # cmovb r9d, r10d
    .byte 0x45,0x39,0xc2                       # cmp r10d, r8d
    .byte 0x45,0x0f,0x42,0xc2                  # cmovb r8d, r10d
    .byte 0x41,0x39,0xd2                       # cmp r10d, edx
    .byte 0x41,0x0f,0x42,0xd2                  # cmovb edx, r10d
    .byte 0x42,0x8d,0x04,0xbd,0x00,0x00,0x00,0x00 # lea eax, [4*r15]
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x44,0x88,0x0c,0x01                  # mov byte ptr [rcx + rax], r9b
    .byte 0x44,0x88,0x44,0x01,0x01             # mov byte ptr [rcx + rax + 1], r8b
    .byte 0x88,0x54,0x01,0x02                  # mov byte ptr [rcx + rax + 2], dl
    .byte 0x44,0x88,0x54,0x01,0x03             # mov byte ptr [rcx + rax + 3], r10b
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x4c,0x3b,0xbc,0x24,0xa0,0x00,0x00,0x00 # cmp r15, qword ptr [rsp + 160]
    je .LBB32_42
.LBB32_36:                              .byte 0x48,0x8b,0x84,0x24,0x00,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 256]
    .byte 0x44,0x01,0xf8                       # add eax, r15d
    .byte 0x45,0x0f,0x57,0xc9                  # xorps xmm9, xmm9
    .byte 0xf2,0x44,0x0f,0x2a,0xc8             # cvtsi2sd xmm9, eax
    .byte 0xf2,0x44,0x0f,0x58,0xcb             # addsd xmm9, xmm3
    .byte 0xf2,0x44,0x0f,0x59,0xca             # mulsd xmm9, xmm2
    .byte 0xf2,0x44,0x0f,0x58,0xc9             # addsd xmm9, xmm1
    .byte 0xf2,0x44,0x0f,0x58,0xcc             # addsd xmm9, xmm4
    .byte 0x66,0x45,0x0f,0x28,0xd1             # movapd xmm10, xmm9
    .byte 0xf2,0x44,0x0f,0x58,0xd5             # addsd xmm10, xmm5
    .byte 0x66,0x45,0x0f,0x57,0xdb             # xorpd xmm11, xmm11
    .byte 0xf2,0x45,0x0f,0xc2,0xd9,0x02        # cmplesd xmm11, xmm9
    .byte 0x66,0x45,0x0f,0x28,0xe3             # movapd xmm12, xmm11
    .byte 0x66,0x45,0x0f,0x54,0xe1             # andpd xmm12, xmm9
    .byte 0x66,0x45,0x0f,0x55,0xda             # andnpd xmm11, xmm10
    .byte 0x66,0x45,0x0f,0x56,0xdc             # orpd xmm11, xmm12
    .byte 0xf2,0x41,0x0f,0x2c,0xc3             # cvttsd2si eax, xmm11
    .byte 0x66,0x45,0x0f,0xe6,0xd3             # cvttpd2dq xmm10, xmm11
    .byte 0xf3,0x45,0x0f,0xe6,0xd2             # cvtdq2pd xmm10, xmm10
    .byte 0xf2,0x45,0x0f,0x5c,0xca             # subsd xmm9, xmm10
    .byte 0x66,0x45,0x0f,0x57,0xd2             # xorpd xmm10, xmm10
    .byte 0xf2,0x45,0x0f,0x5f,0xd1             # maxsd xmm10, xmm9
    .byte 0x66,0x44,0x0f,0x28,0xcf             # movapd xmm9, xmm7
    .byte 0xf2,0x45,0x0f,0x5d,0xca             # minsd xmm9, xmm10
    .byte 0x8d,0x48,0x01                       # lea ecx, [rax + 1]
    .byte 0xf2,0x45,0x0f,0x59,0xc8             # mulsd xmm9, xmm8
    .byte 0xf2,0x44,0x0f,0x58,0xcb             # addsd xmm9, xmm3
    .byte 0xf2,0x49,0x0f,0x2c,0xd1             # cvttsd2si rdx, xmm9
    .byte 0x81,0xfa,0x00,0x01,0x00,0x00        # cmp edx, 256
    .byte 0x41,0xb8,0x00,0x01,0x00,0x00        # mov r8d, 256
    .byte 0x41,0x0f,0x43,0xd0                  # cmovae edx, r8d
    .byte 0x41,0x29,0xd0                       # sub r8d, edx
    .byte 0x45,0x89,0xc1                       # mov r9d, r8d
    .byte 0x44,0x8b,0x94,0x24,0xc8,0x00,0x00,0x00 # mov r10d, dword ptr [rsp + 200]
    .byte 0x45,0x0f,0xaf,0xca                  # imul r9d, r10d
    .byte 0x44,0x89,0x8c,0x24,0x78,0x01,0x00,0x00 # mov dword ptr [rsp + 376], r9d
    .byte 0x41,0x89,0xd1                       # mov r9d, edx
    .byte 0x45,0x0f,0xaf,0xca                  # imul r9d, r10d
    .byte 0x44,0x89,0x8c,0x24,0x7c,0x01,0x00,0x00 # mov dword ptr [rsp + 380], r9d
    .byte 0x4c,0x8b,0x8c,0x24,0xd0,0x00,0x00,0x00 # mov r9, qword ptr [rsp + 208]
    .byte 0x45,0x0f,0xaf,0xc1                  # imul r8d, r9d
    .byte 0x44,0x89,0x84,0x24,0x80,0x01,0x00,0x00 # mov dword ptr [rsp + 384], r8d
    .byte 0x41,0x0f,0xaf,0xd1                  # imul edx, r9d
    .byte 0x89,0x94,0x24,0x84,0x01,0x00,0x00   # mov dword ptr [rsp + 388], edx
    .byte 0x89,0x84,0x24,0x68,0x01,0x00,0x00   # mov dword ptr [rsp + 360], eax
    .byte 0x89,0x8c,0x24,0x6c,0x01,0x00,0x00   # mov dword ptr [rsp + 364], ecx
    .byte 0x89,0x84,0x24,0x70,0x01,0x00,0x00   # mov dword ptr [rsp + 368], eax
    .byte 0x89,0x8c,0x24,0x74,0x01,0x00,0x00   # mov dword ptr [rsp + 372], ecx
    .byte 0x48,0x8b,0x84,0x24,0x98,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 152]
    .byte 0x89,0x84,0x24,0x58,0x01,0x00,0x00   # mov dword ptr [rsp + 344], eax
    .byte 0x89,0x84,0x24,0x5c,0x01,0x00,0x00   # mov dword ptr [rsp + 348], eax
    .byte 0x8b,0x84,0x24,0x90,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 144]
    .byte 0x89,0x84,0x24,0x60,0x01,0x00,0x00   # mov dword ptr [rsp + 352], eax
    .byte 0x89,0x84,0x24,0x64,0x01,0x00,0x00   # mov dword ptr [rsp + 356], eax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    jmp .LBB32_37
    .p2align 4
.LBB32_40:
    .byte 0x48,0xff,0xc2                       # inc rdx
    .byte 0x48,0x83,0xfa,0x04                  # cmp rdx, 4
    je .LBB32_41
.LBB32_37:                              .byte 0x8b,0x9c,0x94,0x68,0x01,0x00,0x00   # mov ebx, dword ptr [rsp + 4*rdx + 360]
    .byte 0x8b,0xbc,0x94,0x58,0x01,0x00,0x00   # mov edi, dword ptr [rsp + 4*rdx + 344]
    .byte 0x3b,0x9c,0x24,0xb0,0x00,0x00,0x00   # cmp ebx, dword ptr [rsp + 176]
    .byte 0x45,0x89,0xda                       # mov r10d, r11d
    .byte 0x44,0x0f,0x4c,0xd3                  # cmovl r10d, ebx
    .byte 0x41,0x0f,0x9f,0xc5                  # setg r13b
    .byte 0x85,0xdb                            # test ebx, ebx
    .byte 0x45,0x0f,0x48,0xd4                  # cmovs r10d, r12d
    .byte 0x39,0xef                            # cmp edi, ebp
    .byte 0x44,0x89,0xf6                       # mov esi, r14d
    .byte 0x0f,0x4c,0xf7                       # cmovl esi, edi
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x41,0x0f,0x48,0xf4                  # cmovs esi, r12d
    .byte 0x83,0xfb,0xff                       # cmp ebx, -1
    .byte 0x0f,0x9c,0xc3                       # setl bl
    .byte 0x44,0x08,0xeb                       # or bl, r13b
    jne .LBB32_40
    .byte 0x83,0xff,0xff                       # cmp edi, -1
    .byte 0x0f,0x9c,0xc3                       # setl bl
    .byte 0x39,0xef                            # cmp edi, ebp
    .byte 0x40,0x0f,0x9f,0xc7                  # setg dil
    .byte 0x40,0x08,0xdf                       # or dil, bl
    jne .LBB32_40
    .byte 0x48,0x63,0xf6                       # movsxd rsi, esi
    .byte 0x48,0x8b,0x9c,0x24,0xa8,0x00,0x00,0x00 # mov rbx, qword ptr [rsp + 168]
    .byte 0x48,0x63,0x7b,0x08                  # movsxd rdi, dword ptr [rbx + 8]
    .byte 0x48,0x0f,0xaf,0xfe                  # imul rdi, rsi
    .byte 0x48,0x03,0x7b,0x10                  # add rdi, qword ptr [rbx + 16]
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x8b,0xb4,0x94,0x78,0x01,0x00,0x00   # mov esi, dword ptr [rsp + 4*rdx + 376]
    .byte 0x42,0x0f,0xb6,0x5c,0x97,0x03        # movzx ebx, byte ptr [rdi + 4*r10 + 3]
    .byte 0x48,0x0f,0xaf,0xde                  # imul rbx, rsi
    .byte 0x42,0x0f,0xb6,0x34,0x97             # movzx esi, byte ptr [rdi + 4*r10]
    .byte 0x48,0x0f,0xaf,0xf3                  # imul rsi, rbx
    .byte 0x49,0x01,0xf1                       # add r9, rsi
    .byte 0x42,0x0f,0xb6,0x74,0x97,0x01        # movzx esi, byte ptr [rdi + 4*r10 + 1]
    .byte 0x48,0x0f,0xaf,0xf3                  # imul rsi, rbx
    .byte 0x49,0x01,0xf0                       # add r8, rsi
    .byte 0x46,0x0f,0xb6,0x54,0x97,0x02        # movzx r10d, byte ptr [rdi + 4*r10 + 2]
    .byte 0x4c,0x0f,0xaf,0xd3                  # imul r10, rbx
    .byte 0x4c,0x01,0xd1                       # add rcx, r10
    .byte 0x49,0x89,0xda                       # mov r10, rbx
    .byte 0x49,0xc1,0xe2,0x08                  # shl r10, 8
    .byte 0x49,0x29,0xda                       # sub r10, rbx
    .byte 0x4c,0x01,0xd0                       # add rax, r10
    jmp .LBB32_40
.LBB32_75:
    .byte 0x83,0xbc,0x24,0xdc,0x00,0x00,0x00,0x02 # cmp dword ptr [rsp + 220], 2
    jne .LBB32_79
    .byte 0x8b,0x4c,0x24,0x74                  # mov ecx, dword ptr [rsp + 116]
    .byte 0x44,0x8b,0x44,0x24,0x78             # mov r8d, dword ptr [rsp + 120]
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0x48,0x0f,0xaf,0xc1                  # imul rax, rcx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xf3,0x0f,0x7e,0x05 ; .long __xmm@0000000000000000000000ff00ff00ff-.-4 # movq xmm0, qword ptr [rip + __xmm@0000000000000000000000ff00ff00ff]
    .byte 0x66,0x0f,0x6e,0x0d ; .long __xmm@00000000000000000000000000ffffff-.-4 # movd xmm1, dword ptr [rip + __xmm@00000000000000000000000000ffffff]
    .byte 0x66,0x0f,0x6e,0x15 ; .long __xmm@000000000000000000000000ff000000-.-4 # movd xmm2, dword ptr [rip + __xmm@000000000000000000000000ff000000]
    .byte 0x48,0x8b,0x8c,0x24,0xe8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 232]
    .byte 0x4c,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov r9, qword ptr [rsp + 128]
    .p2align 4
.LBB32_77:  # inner loop
    .byte 0x66,0x41,0x0f,0x6e,0x1c,0x91        # movd xmm3, dword ptr [r9 + 4*rdx]
    .byte 0x66,0x0f,0x6f,0xe3                  # movdqa xmm4, xmm3
    .byte 0x66,0x0f,0x72,0xd4,0x18             # psrld xmm4, 24
    .byte 0xf2,0x0f,0x70,0xe4,0x40             # pshuflw xmm4, xmm4, 64
    .byte 0x66,0x0f,0xdb,0xe0                  # pand xmm4, xmm0
    .byte 0x66,0x0f,0x67,0xe4                  # packuswb xmm4, xmm4
    .byte 0x66,0x0f,0xef,0xe1                  # pxor xmm4, xmm1
    .byte 0x66,0x0f,0xeb,0xda                  # por xmm3, xmm2
    .byte 0x66,0x0f,0xfc,0xdc                  # paddb xmm3, xmm4
    .byte 0x66,0x41,0x0f,0x7e,0x1c,0x91        # movd dword ptr [r9 + 4*rdx], xmm3
    .byte 0x48,0xff,0xc2                       # inc rdx
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jne .LBB32_77
    .byte 0x48,0x8d,0x84,0x24,0x2c,0x01,0x00,0x00 # lea rax, [rsp + 300]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x4c,0x89,0x4c,0x24,0x48             # mov qword ptr [rsp + 72], r9
    .byte 0x44,0x89,0x44,0x24,0x40             # mov dword ptr [rsp + 64], r8d
    .byte 0x44,0x89,0x44,0x24,0x20             # mov dword ptr [rsp + 32], r8d
    .byte 0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x8b,0x94,0x24,0x8c,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 140]
    .byte 0x44,0x8b,0x44,0x24,0x7c             # mov r8d, dword ptr [rsp + 124]
    .byte 0x44,0x8b,0x4c,0x24,0x74             # mov r9d, dword ptr [rsp + 116]
    .byte 0xff,0x15 ; .long __imp_SetDIBitsToDevice-.-4 # call qword ptr [rip + __imp_SetDIBitsToDevice]
    .byte 0x48,0x8b,0x84,0x24,0xe0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 224]
    jmp .LBB32_81
.LBB32_79:
    .byte 0x48,0x8b,0x9c,0x24,0xe8,0x00,0x00,0x00 # mov rbx, qword ptr [rsp + 232]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x8b,0x84,0x24,0xe0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 224]
    je .LBB32_81
    .byte 0x48,0x8b,0x35 ; .long __imp_SelectObject-.-4 # mov rsi, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x8b,0x44,0x24,0x78                  # mov eax, dword ptr [rsp + 120]
    .byte 0x89,0x44,0x24,0x48                  # mov dword ptr [rsp + 72], eax
    .byte 0x44,0x8b,0x4c,0x24,0x74             # mov r9d, dword ptr [rsp + 116]
    .byte 0x44,0x89,0x4c,0x24,0x40             # mov dword ptr [rsp + 64], r9d
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x50,0x00,0x00,0xff,0x01 # mov dword ptr [rsp + 80], 33488896
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x8b,0x94,0x24,0x8c,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 140]
    .byte 0x44,0x8b,0x44,0x24,0x7c             # mov r8d, dword ptr [rsp + 124]
    .byte 0xff,0x15 ; .long __imp_AlphaBlend-.-4 # call qword ptr [rip + __imp_AlphaBlend]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x4c,0x89,0xf0                       # mov rax, r14
.LBB32_81:
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    jmp .LBB32_90
.LBB32_92:
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 392]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# ximg_draw_to_hdc_ex(hdc, img, dx, dy, dw, dh, smooth, checkerboard)
    .def ximg_draw_to_hdc_ex; .scl 2; .type 32; .endef
    .globl ximg_draw_to_hdc_ex
    .p2align 2
ximg_draw_to_hdc_ex:
    .seh_proc ximg_draw_to_hdc_ex
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x60                  # sub rsp, 96
    .seh_stackalloc 96
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x41,0x0f,0x94,0xc2                  # sete r10b
    .byte 0x41,0x08,0xc2                       # or r10b, al
    jne .LBB33_5
    .byte 0x8b,0x84,0x24,0xa8,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 168]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB33_5
    .byte 0x44,0x8b,0x94,0x24,0xa0,0x00,0x00,0x00 # mov r10d, dword ptr [rsp + 160]
    .byte 0x45,0x85,0xd2                       # test r10d, r10d
    jle .LBB33_5
    .byte 0x48,0x83,0x7a,0x10,0x00             # cmp qword ptr [rdx + 16], 0
    je .LBB33_5
    .byte 0x44,0x0f,0xb6,0x9c,0x24,0xb8,0x00,0x00,0x00 # movzx r11d, byte ptr [rsp + 184]
    .byte 0x0f,0xb6,0x9c,0x24,0xb0,0x00,0x00,0x00 # movzx ebx, byte ptr [rsp + 176]
    .byte 0x8b,0x32                            # mov esi, dword ptr [rdx]
    .byte 0x8b,0x7a,0x04                       # mov edi, dword ptr [rdx + 4]
    .byte 0x44,0x88,0x5c,0x24,0x58             # mov byte ptr [rsp + 88], r11b
    .byte 0x88,0x5c,0x24,0x50                  # mov byte ptr [rsp + 80], bl
    .byte 0x89,0x7c,0x24,0x48                  # mov dword ptr [rsp + 72], edi
    .byte 0x89,0x74,0x24,0x40                  # mov dword ptr [rsp + 64], esi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x44,0x89,0x54,0x24,0x20             # mov dword ptr [rsp + 32], r10d
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xe8 ; .long ximg_draw_subrect_to_hdc-.-4 # call ximg_draw_subrect_to_hdc
    .byte 0x90                                 # nop
.LBB33_5:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x60                  # add rsp, 96
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# ximg_draw_to_hdc(hdc, img, dx, dy, dw, dh, smooth)
    .def ximg_draw_to_hdc; .scl 2; .type 32; .endef
    .globl ximg_draw_to_hdc
    .p2align 2
ximg_draw_to_hdc:
    .seh_proc ximg_draw_to_hdc
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x68                  # sub rsp, 104
    .seh_stackalloc 104
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x41,0x0f,0x94,0xc2                  # sete r10b
    .byte 0x41,0x08,0xc2                       # or r10b, al
    jne .LBB34_5
    .byte 0x8b,0x84,0x24,0xa8,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 168]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB34_5
    .byte 0x44,0x8b,0x94,0x24,0xa0,0x00,0x00,0x00 # mov r10d, dword ptr [rsp + 160]
    .byte 0x45,0x85,0xd2                       # test r10d, r10d
    jle .LBB34_5
    .byte 0x48,0x83,0x7a,0x10,0x00             # cmp qword ptr [rdx + 16], 0
    je .LBB34_5
    .byte 0x44,0x0f,0xb6,0x9c,0x24,0xb0,0x00,0x00,0x00 # movzx r11d, byte ptr [rsp + 176]
    .byte 0x8b,0x32                            # mov esi, dword ptr [rdx]
    .byte 0x8b,0x7a,0x04                       # mov edi, dword ptr [rdx + 4]
    .byte 0x44,0x88,0x5c,0x24,0x50             # mov byte ptr [rsp + 80], r11b
    .byte 0x89,0x7c,0x24,0x48                  # mov dword ptr [rsp + 72], edi
    .byte 0x89,0x74,0x24,0x40                  # mov dword ptr [rsp + 64], esi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x44,0x89,0x54,0x24,0x20             # mov dword ptr [rsp + 32], r10d
    .byte 0xc6,0x44,0x24,0x58,0x01             # mov byte ptr [rsp + 88], 1
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xe8 ; .long ximg_draw_subrect_to_hdc-.-4 # call ximg_draw_subrect_to_hdc
    .byte 0x90                                 # nop
.LBB34_5:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x68                  # add rsp, 104
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# ximg_copy_to_clipboard(owner, img)
    .def ximg_copy_to_clipboard; .scl 2; .type 32; .endef
    .globl ximg_copy_to_clipboard
    .p2align 2
ximg_copy_to_clipboard:
    .seh_proc ximg_copy_to_clipboard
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
    .byte 0x48,0x83,0xec,0x78                  # sub rsp, 120
    .seh_stackalloc 120
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB35_9
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x83,0x7a,0x10,0x00             # cmp qword ptr [rdx + 16], 0
    je .LBB35_9
    .byte 0x8b,0x17                            # mov edx, dword ptr [rdi]
    .byte 0x48,0x89,0x54,0x24,0x30             # mov qword ptr [rsp + 48], rdx
    .byte 0x85,0xd2                            # test edx, edx
    jle .LBB35_9
    .byte 0x48,0x63,0x6f,0x04                  # movsxd rbp, dword ptr [rdi + 4]
    .byte 0x48,0x85,0xed                       # test rbp, rbp
    jle .LBB35_9
    .byte 0x48,0x89,0x4c,0x24,0x50             # mov qword ptr [rsp + 80], rcx
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x8d,0x0c,0x40                  # lea rcx, [rax + 2*rax]
    .byte 0x48,0x89,0x4c,0x24,0x38             # mov qword ptr [rsp + 56], rcx
    .byte 0x8d,0x71,0x03                       # lea esi, [rcx + 3]
    .byte 0x83,0xe6,0xfc                       # and esi, -4
    .byte 0x49,0x89,0xf6                       # mov r14, rsi
    .byte 0x4c,0x0f,0xaf,0xf5                  # imul r14, rbp
    .byte 0x4d,0x8d,0x6e,0x28                  # lea r13, [r14 + 40]
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x48,0xc7,0x44,0x24,0x68,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 104], 0
    .byte 0x48,0x8d,0x44,0x24,0x68             # lea rax, [rsp + 104]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x0d ; .long CLSID_WICImagingFactory2-.-4 # lea rcx, [rip + CLSID_WICImagingFactory2]
    .byte 0x4c,0x8d,0x0d ; .long IID_IWICImagingFactory-.-4 # lea r9, [rip + IID_IWICImagingFactory]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x98,0xc0                       # sets al
    .byte 0x48,0x8b,0x5c,0x24,0x68             # mov rbx, qword ptr [rsp + 104]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x41,0xbc,0x00,0x00,0x00,0x00        # mov r12d, 0
    jne .LBB35_15
    .byte 0x48,0x8d,0x44,0x24,0x60             # lea rax, [rsp + 96]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x05 ; .long W_png_b6f8b36b-.-4 # lea r8, [rip + W_png_b6f8b36b]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
    .byte 0xe8 ; .long encode_memory_with_factory-.-4 # call encode_memory_with_factory
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x8b,0x03                       # mov rax, qword ptr [rbx]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x8b,0x5c,0x24,0x60             # mov rbx, qword ptr [rsp + 96]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB35_14
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xff,0x15 ; .long __imp_GlobalAlloc-.-4 # call qword ptr [rip + __imp_GlobalAlloc]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_14
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GlobalLock-.-4 # call qword ptr [rip + __imp_GlobalLock]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_13
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
    jmp .LBB35_15
.LBB35_9:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB35_44:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB35_46
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x78                  # add rsp, 120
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
.LBB35_13:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xff,0x15 ; .long __imp_GlobalFree-.-4 # call qword ptr [rip + __imp_GlobalFree]
.LBB35_14:
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
.LBB35_15:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0x15 ; .long __imp_GlobalAlloc-.-4 # call qword ptr [rip + __imp_GlobalAlloc]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_33
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GlobalLock-.-4 # call qword ptr [rip + __imp_GlobalLock]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_34
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0x5c,0x24,0x48             # mov qword ptr [rsp + 72], rbx
    .byte 0x4c,0x89,0x64,0x24,0x40             # mov qword ptr [rsp + 64], r12
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x40,0x18                  # movups xmmword ptr [rax + 24], xmm0
    .byte 0xc7,0x00,0x28,0x00,0x00,0x00        # mov dword ptr [rax], 40
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x41,0x89,0x47,0x04                  # mov dword ptr [r15 + 4], eax
    .byte 0x41,0x89,0x6f,0x08                  # mov dword ptr [r15 + 8], ebp
    .byte 0x49,0xc7,0x47,0x0c,0x01,0x00,0x18,0x00 # mov qword ptr [r15 + 12], 1572865
    .byte 0x45,0x89,0x77,0x14                  # mov dword ptr [r15 + 20], r14d
    .byte 0x49,0x83,0xc7,0x28                  # add r15, 40
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
    .byte 0x48,0x2b,0x44,0x24,0x38             # sub rax, qword ptr [rsp + 56]
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB35_19
    .p2align 4
.LBB35_18:
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x49,0x39,0xee                       # cmp r14, rbp
    je .LBB35_28
.LBB35_19:  # loop
    .byte 0x4c,0x89,0xf0                       # mov rax, r14
    .byte 0x48,0xf7,0xd0                       # not rax
    .byte 0x48,0x01,0xe8                       # add rax, rbp
    .byte 0x48,0x63,0x5f,0x08                  # movsxd rbx, dword ptr [rdi + 8]
    .byte 0x48,0x0f,0xaf,0xd8                  # imul rbx, rax
    .byte 0x48,0x03,0x5f,0x10                  # add rbx, qword ptr [rdi + 16]
    .byte 0x49,0x89,0xf4                       # mov r12, rsi
    .byte 0x4d,0x0f,0xaf,0xe6                  # imul r12, r14
    .byte 0x4d,0x01,0xfc                       # add r12, r15
    .byte 0x48,0x3b,0x74,0x24,0x38             # cmp rsi, qword ptr [rsp + 56]
    jbe .LBB35_21
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x49,0x8d,0x0c,0x04                  # lea rcx, [r12 + rax]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x4c,0x8b,0x44,0x24,0x58             # mov r8, qword ptr [rsp + 88]
    .byte 0xe8 ; .long memset-.-4              # call memset
.LBB35_21:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x31,0xd2                            # xor edx, edx
    jmp .LBB35_24
    .p2align 4
.LBB35_22:
    .byte 0x4c,0x63,0xc2                       # movsxd r8, edx
    .byte 0x43,0xc6,0x04,0x04,0xff             # mov byte ptr [r12 + r8], -1
    .byte 0x41,0xff,0xc0                       # inc r8d
    .byte 0x4d,0x63,0xc0                       # movsxd r8, r8d
    .byte 0x43,0xc6,0x04,0x04,0xff             # mov byte ptr [r12 + r8], -1
    .byte 0x41,0xb0,0xff                       # mov r8b, -1
.LBB35_23:
    .byte 0x44,0x8d,0x4a,0x02                  # lea r9d, [rdx + 2]
    .byte 0x4d,0x63,0xc9                       # movsxd r9, r9d
    .byte 0x47,0x88,0x04,0x0c                  # mov byte ptr [r12 + r9], r8b
    .byte 0x83,0xc2,0x03                       # add edx, 3
    .byte 0x83,0xc0,0x04                       # add eax, 4
    .byte 0x48,0xff,0xc9                       # dec rcx
    je .LBB35_18
.LBB35_24:                              .byte 0x4c,0x63,0xc0                       # movsxd r8, eax
    .byte 0x46,0x0f,0xb6,0x4c,0x03,0x03        # movzx r9d, byte ptr [rbx + r8 + 3]
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    je .LBB35_22
    .byte 0x41,0x81,0xf9,0xff,0x00,0x00,0x00   # cmp r9d, 255
    jne .LBB35_27
    .byte 0x46,0x0f,0xb6,0x0c,0x03             # movzx r9d, byte ptr [rbx + r8]
    .byte 0x4c,0x63,0xd2                       # movsxd r10, edx
    .byte 0x47,0x88,0x0c,0x14                  # mov byte ptr [r12 + r10], r9b
    .byte 0x46,0x0f,0xb6,0x4c,0x03,0x01        # movzx r9d, byte ptr [rbx + r8 + 1]
    .byte 0x44,0x8d,0x52,0x01                  # lea r10d, [rdx + 1]
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x47,0x88,0x0c,0x14                  # mov byte ptr [r12 + r10], r9b
    .byte 0x46,0x0f,0xb6,0x44,0x03,0x02        # movzx r8d, byte ptr [rbx + r8 + 2]
    jmp .LBB35_23
    .p2align 4
.LBB35_27:
    .byte 0x45,0x89,0xcb                       # mov r11d, r9d
    .byte 0x41,0x81,0xf3,0xff,0x00,0x00,0x00   # xor r11d, 255
    .byte 0x46,0x0f,0xb6,0x2c,0x03             # movzx r13d, byte ptr [rbx + r8]
    .byte 0x45,0x0f,0xaf,0xe9                  # imul r13d, r9d
    .byte 0x45,0x89,0xda                       # mov r10d, r11d
    .byte 0x41,0xc1,0xe2,0x08                  # shl r10d, 8
    .byte 0x45,0x29,0xda                       # sub r10d, r11d
    .byte 0x47,0x8d,0x1c,0x2a                  # lea r11d, [r10 + r13]
    .byte 0x41,0x83,0xc3,0x7f                  # add r11d, 127
    .byte 0x4d,0x69,0xdb,0x02,0x01,0x01,0x01   # imul r11, r11, 16843010
    .byte 0x49,0xc1,0xeb,0x20                  # shr r11, 32
    .byte 0x4c,0x63,0xea                       # movsxd r13, edx
    .byte 0x47,0x88,0x1c,0x2c                  # mov byte ptr [r12 + r13], r11b
    .byte 0x46,0x0f,0xb6,0x5c,0x03,0x01        # movzx r11d, byte ptr [rbx + r8 + 1]
    .byte 0x45,0x0f,0xaf,0xd9                  # imul r11d, r9d
    .byte 0x45,0x01,0xd3                       # add r11d, r10d
    .byte 0x41,0x83,0xc3,0x7f                  # add r11d, 127
    .byte 0x4d,0x69,0xdb,0x02,0x01,0x01,0x01   # imul r11, r11, 16843010
    .byte 0x49,0xc1,0xeb,0x20                  # shr r11, 32
    .byte 0x44,0x8d,0x6a,0x01                  # lea r13d, [rdx + 1]
    .byte 0x4d,0x63,0xed                       # movsxd r13, r13d
    .byte 0x47,0x88,0x1c,0x2c                  # mov byte ptr [r12 + r13], r11b
    .byte 0x46,0x0f,0xb6,0x44,0x03,0x02        # movzx r8d, byte ptr [rbx + r8 + 2]
    .byte 0x45,0x0f,0xaf,0xc1                  # imul r8d, r9d
    .byte 0x45,0x01,0xd0                       # add r8d, r10d
    .byte 0x41,0x83,0xc0,0x7f                  # add r8d, 127
    .byte 0x4d,0x69,0xc0,0x02,0x01,0x01,0x01   # imul r8, r8, 16843010
    .byte 0x49,0xc1,0xe8,0x20                  # shr r8, 32
    jmp .LBB35_23
.LBB35_28:
    .byte 0x48,0x8b,0x7c,0x24,0x48             # mov rdi, qword ptr [rsp + 72]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0xff,0x15 ; .long __imp_OpenClipboard-.-4 # call qword ptr [rip + __imp_OpenClipboard]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB35_35
    .byte 0xff,0x15 ; .long __imp_EmptyClipboard-.-4 # call qword ptr [rip + __imp_EmptyClipboard]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x4c,0x8b,0x64,0x24,0x40             # mov r12, qword ptr [rsp + 64]
    je .LBB35_36
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    je .LBB35_37
    .byte 0x48,0x8d,0x0d ; .long W_PNG_fc46f528-.-4 # lea rcx, [rip + W_PNG_fc46f528]
    .byte 0xff,0x15 ; .long __imp_RegisterClipboardFormatW-.-4 # call qword ptr [rip + __imp_RegisterClipboardFormatW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB35_38
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0x15 ; .long __imp_SetClipboardData-.-4 # call qword ptr [rip + __imp_SetClipboardData]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x40,0x0f,0x95,0xc6                  # setne sil
    .byte 0x4c,0x0f,0x45,0xe1                  # cmovne r12, rcx
    jmp .LBB35_39
.LBB35_33:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB35_42
.LBB35_34:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_GlobalFree-.-4 # call qword ptr [rip + __imp_GlobalFree]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB35_42
.LBB35_35:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GlobalFree-.-4 # call qword ptr [rip + __imp_GlobalFree]
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x4c,0x8b,0x64,0x24,0x40             # mov r12, qword ptr [rsp + 64]
    jmp .LBB35_42
.LBB35_36:
    .byte 0x31,0xf6                            # xor esi, esi
    jmp .LBB35_41
.LBB35_37:
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
.LBB35_38:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB35_39:
    .byte 0xb9,0x08,0x00,0x00,0x00             # mov ecx, 8
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_SetClipboardData-.-4 # call qword ptr [rip + __imp_SetClipboardData]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_41
    .byte 0xff,0x15 ; .long __imp_CloseClipboard-.-4 # call qword ptr [rip + __imp_CloseClipboard]
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB35_42
.LBB35_41:
    .byte 0xff,0x15 ; .long __imp_CloseClipboard-.-4 # call qword ptr [rip + __imp_CloseClipboard]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GlobalFree-.-4 # call qword ptr [rip + __imp_GlobalFree]
    .byte 0x89,0xf0                            # mov eax, esi
.LBB35_42:
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    je .LBB35_44
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0xff,0x15 ; .long __imp_GlobalFree-.-4 # call qword ptr [rip + __imp_GlobalFree]
    .byte 0x89,0xf0                            # mov eax, esi
    jmp .LBB35_44
.LBB35_46:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# ximg_copy_file_to_clipboard(owner, path)
    .def ximg_copy_file_to_clipboard; .scl 2; .type 32; .endef
    .globl ximg_copy_file_to_clipboard
    .p2align 2
ximg_copy_file_to_clipboard:
    .seh_proc ximg_copy_file_to_clipboard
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
    je .LBB36_10
    .byte 0x66,0x83,0x3a,0x00                  # cmp word ptr [rdx], 0
    je .LBB36_10
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x8d,0x14,0x45,0x18,0x00,0x00,0x00 # lea rdx, [2*rax + 24]
    .byte 0xb9,0x42,0x00,0x00,0x00             # mov ecx, 66
    .byte 0xff,0x15 ; .long __imp_GlobalAlloc-.-4 # call qword ptr [rip + __imp_GlobalAlloc]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB36_10
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GlobalLock-.-4 # call qword ptr [rip + __imp_GlobalLock]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB36_9
    .byte 0x4d,0x01,0xf6                       # add r14, r14
    .byte 0xc7,0x00,0x14,0x00,0x00,0x00        # mov dword ptr [rax], 20
    .byte 0xc7,0x40,0x10,0x01,0x00,0x00,0x00   # mov dword ptr [rax + 16], 1
    .byte 0x48,0x83,0xc0,0x14                  # add rax, 20
    .byte 0x49,0x83,0xc6,0x02                  # add r14, 2
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_OpenClipboard-.-4 # call qword ptr [rip + __imp_OpenClipboard]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB36_9
    .byte 0xff,0x15 ; .long __imp_EmptyClipboard-.-4 # call qword ptr [rip + __imp_EmptyClipboard]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB36_8
    .byte 0xb9,0x0f,0x00,0x00,0x00             # mov ecx, 15
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0x15 ; .long __imp_SetClipboardData-.-4 # call qword ptr [rip + __imp_SetClipboardData]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB36_8
    .byte 0xff,0x15 ; .long __imp_CloseClipboard-.-4 # call qword ptr [rip + __imp_CloseClipboard]
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB36_11
.LBB36_8:
    .byte 0xff,0x15 ; .long __imp_CloseClipboard-.-4 # call qword ptr [rip + __imp_CloseClipboard]
.LBB36_9:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GlobalFree-.-4 # call qword ptr [rip + __imp_GlobalFree]
.LBB36_10:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB36_11:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# ximg_copy_text_to_clipboard(owner, text)
    .def ximg_copy_text_to_clipboard; .scl 2; .type 32; .endef
    .globl ximg_copy_text_to_clipboard
    .p2align 2
ximg_copy_text_to_clipboard:
    .seh_proc ximg_copy_text_to_clipboard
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
    je .LBB37_10
    .byte 0x66,0x83,0x3a,0x00                  # cmp word ptr [rdx], 0
    je .LBB37_10
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x4c,0x8d,0x34,0x45,0x02,0x00,0x00,0x00 # lea r14, [2*rax + 2]
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0x15 ; .long __imp_GlobalAlloc-.-4 # call qword ptr [rip + __imp_GlobalAlloc]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB37_10
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GlobalLock-.-4 # call qword ptr [rip + __imp_GlobalLock]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB37_9
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_OpenClipboard-.-4 # call qword ptr [rip + __imp_OpenClipboard]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB37_9
    .byte 0xff,0x15 ; .long __imp_EmptyClipboard-.-4 # call qword ptr [rip + __imp_EmptyClipboard]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB37_8
    .byte 0xb9,0x0d,0x00,0x00,0x00             # mov ecx, 13
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0x15 ; .long __imp_SetClipboardData-.-4 # call qword ptr [rip + __imp_SetClipboardData]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB37_8
    .byte 0xff,0x15 ; .long __imp_CloseClipboard-.-4 # call qword ptr [rip + __imp_CloseClipboard]
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB37_11
.LBB37_8:
    .byte 0xff,0x15 ; .long __imp_CloseClipboard-.-4 # call qword ptr [rip + __imp_CloseClipboard]
.LBB37_9:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GlobalFree-.-4 # call qword ptr [rip + __imp_GlobalFree]
.LBB37_10:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB37_11:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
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
    jne .LBB39_2
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x40                  # add rsp, 64
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB39_2:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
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
    jne .LBB40_2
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
.LBB40_2:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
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
    .section .rdata,"dr"
    .p2align 4, 0x0
g_supported_exts:
    .quad W_bmp_b86a91ef
    .quad W_dib_b59f5c3e
    .quad W_jpg_9ba26105
    .quad W_jpeg_06becdd4
    .quad W_jpe_37b75d8c
    .quad W_jfif_da44865f
    .quad W_heic_d3fdfc05
    .quad W_heif_30a0531b
    .quad W_webp_51e8bb06
    .quad W_gif_58375eac
    .quad W_jxl_59260056
    .quad W_png_b6f8b36b
    .quad W_pcx_d54ed8c1
    .quad W_pdf_149f6890
    .quad W_psd_63d3e47d
    .quad W_psb_9f2cb2e3
    .quad W_eps_35327374
    .quad W_svg_5e6966f1
    .quad W_tif_0a181207
    .quad W_tiff_cef5d3ff
    .quad W_wmf_96397fd7
    .quad W_emf_0320c202
    .quad W_ico_e7beae2f
    .quad W_cur_6ca89468
    .quad W_tga_5a65b486
    .quad W_avif_764558e5
    .quad W_jp2_93292874
    .quad W_wdp_a8731834
    .quad W_jxr_af263085
    .quad W_dds_76e0abf4
    .quad W_ppm_4bda6beb
    .quad W_pgm_645a19b1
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

    .section .rdata,"dr",discard,W_xim_aa8bef9c
    .globl W_xim_aa8bef9c
    .p2align 1, 0x0
W_xim_aa8bef9c:
    # 'xim'
    .short 120,105,109,0

    .section .rdata,"dr",discard,W_wb_ee8926ad
    .globl W_wb_ee8926ad
    .p2align 2, 0x0
W_wb_ee8926ad:
    # 'wb'
    .short 119,98,0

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

    .section .rdata,"dr",discard,W_grctlext_Delay_82ad557f
    .globl W_grctlext_Delay_82ad557f
    .p2align 1, 0x0
W_grctlext_Delay_82ad557f:
    # '/grctlext/Delay'
    .short 47,103,114,99,116,108,101,120,116,47,68,101,108,97,121,0

    .section .rdata,"dr",discard,W_rb_240a8f29
    .globl W_rb_240a8f29
    .p2align 2, 0x0
W_rb_240a8f29:
    # 'rb'
    .short 114,98,0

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

    .section .rdata,"dr",discard,W_pdf_149f6890
    .globl W_pdf_149f6890
    .p2align 1, 0x0
W_pdf_149f6890:
    # '.pdf'
    .short 46,112,100,102,0

    .section .rdata,"dr",discard,W_PNG_fc46f528
    .globl W_PNG_fc46f528
    .p2align 1, 0x0
W_PNG_fc46f528:
    # 'PNG'
    .short 80,78,71,0
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage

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

    .section .rdata,"dr",discard,W_webp_51e8bb06
    .globl W_webp_51e8bb06
    .p2align 1, 0x0
W_webp_51e8bb06:
    # '.webp'
    .short 46,119,101,98,112,0

    .section .rdata,"dr",discard,W_jxl_59260056
    .globl W_jxl_59260056
    .p2align 1, 0x0
W_jxl_59260056:
    # '.jxl'
    .short 46,106,120,108,0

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

    .section .rdata,"dr",discard,W_eps_35327374
    .globl W_eps_35327374
    .p2align 1, 0x0
W_eps_35327374:
    # '.eps'
    .short 46,101,112,115,0

    .section .rdata,"dr",discard,W_svg_5e6966f1
    .globl W_svg_5e6966f1
    .p2align 1, 0x0
W_svg_5e6966f1:
    # '.svg'
    .short 46,115,118,103,0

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

    .section .rdata,"dr",discard,W_avif_764558e5
    .globl W_avif_764558e5
    .p2align 1, 0x0
W_avif_764558e5:
    # '.avif'
    .short 46,97,118,105,102,0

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

    .section .rdata,"dr",discard,W_ImageQuality_d926709b
    .globl W_ImageQuality_d926709b
    .p2align 1, 0x0
W_ImageQuality_d926709b:
    # 'ImageQuality'
    .short 73,109,97,103,101,81,117,97,108,105,116,121,0

    .section .rdata,"dr",discard,W_jpg_7c256e7d
    .globl W_jpg_7c256e7d
    .p2align 1, 0x0
W_jpg_7c256e7d:
    # 'jpg'
    .short 106,112,103,0

    .section .rdata,"dr",discard,W_jpeg_c4db5c7e
    .globl W_jpeg_c4db5c7e
    .p2align 1, 0x0
W_jpeg_c4db5c7e:
    # 'jpeg'
    .short 106,112,101,103,0

    .section .rdata,"dr",discard,W_jpe_54a6f489
    .globl W_jpe_54a6f489
    .p2align 1, 0x0
W_jpe_54a6f489:
    # 'jpe'
    .short 106,112,101,0

    .section .rdata,"dr",discard,W_jfif_67f8ebfd
    .globl W_jfif_67f8ebfd
    .p2align 1, 0x0
W_jfif_67f8ebfd:
    # 'jfif'
    .short 106,102,105,102,0

    .section .rdata,"dr",discard,W_bmp_470342d9
    .globl W_bmp_470342d9
    .p2align 1, 0x0
W_bmp_470342d9:
    # 'bmp'
    .short 98,109,112,0

    .section .rdata,"dr",discard,W_dib_475d0818
    .globl W_dib_475d0818
    .p2align 1, 0x0
W_dib_475d0818:
    # 'dib'
    .short 100,105,98,0

    .section .rdata,"dr",discard,W_tif_8a9fee4c
    .globl W_tif_8a9fee4c
    .p2align 1, 0x0
W_tif_8a9fee4c:
    # 'tif'
    .short 116,105,102,0

    .section .rdata,"dr",discard,W_tiff_1be3e661
    .globl W_tiff_1be3e661
    .p2align 1, 0x0
W_tiff_1be3e661:
    # 'tiff'
    .short 116,105,102,102,0

    .section .rdata,"dr",discard,W_gif_931d1a56
    .globl W_gif_931d1a56
    .p2align 1, 0x0
W_gif_931d1a56:
    # 'gif'
    .short 103,105,102,0

    .section .rdata,"dr",discard,W_png_14eb3afd
    .globl W_png_14eb3afd
    .p2align 1, 0x0
W_png_14eb3afd:
    # 'png'
    .short 112,110,103,0

    .section .rdata,"dr",discard,A_PDF_1_4_n_342_343_317_323_n_06dd2aa6
    .globl A_PDF_1_4_n_342_343_317_323_n_06dd2aa6
    .p2align 1, 0x0
A_PDF_1_4_n_342_343_317_323_n_06dd2aa6:
    .asciz	"%%PDF-1.4\n%%\342\343\317\323\n"

    .section .rdata,"dr",discard,A_1_0_obj_n_Type_Catalog_Pages_2_0_7b2f4163
    .globl A_1_0_obj_n_Type_Catalog_Pages_2_0_7b2f4163
    .p2align 1, 0x0
A_1_0_obj_n_Type_Catalog_Pages_2_0_7b2f4163:
    .asciz	"1 0 obj\n<< /Type /Catalog /Pages 2 0 R >>\nendobj\n"

    .section .rdata,"dr",discard,A_2_0_obj_n_Type_Pages_Count_d_Kid_33d3df99
    .globl A_2_0_obj_n_Type_Pages_Count_d_Kid_33d3df99
    .p2align 1, 0x0
A_2_0_obj_n_Type_Pages_Count_d_Kid_33d3df99:
    .asciz	"2 0 obj\n<< /Type /Pages /Count %d /Kids ["

    .section .rdata,"dr",discard,A_d_0_R_06a0b69b
    .globl A_d_0_R_06a0b69b
    .p2align 1, 0x0
A_d_0_R_06a0b69b:
    .asciz	" %d 0 R"

    .section .rdata,"dr",discard,A_nendobj_n_a7411691
    .globl A_nendobj_n_a7411691
    .p2align 1, 0x0
A_nendobj_n_a7411691:
    .asciz	" ] >>\nendobj\n"

    .section .rdata,"dr",discard,A_d_0_obj_n_Type_Page_Parent_2_0_R_ea8cc189
    .globl A_d_0_obj_n_Type_Page_Parent_2_0_R_ea8cc189
    .p2align 1, 0x0
A_d_0_obj_n_Type_Page_Parent_2_0_R_ea8cc189:
    .asciz	"%d 0 obj\n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 %.2f %.2f] /Resources << /XObject << /Im0 %d 0 R >> >> /Contents %d 0 R >>\nendobj\n"

    .section .rdata,"dr",discard,A_d_0_obj_n_Type_XObject_Subtype_I_973fe33d
    .globl A_d_0_obj_n_Type_XObject_Subtype_I_973fe33d
    .p2align 1, 0x0
A_d_0_obj_n_Type_XObject_Subtype_I_973fe33d:
    .asciz	"%d 0 obj\n<< /Type /XObject /Subtype /Image /Width %d /Height %d /ColorSpace /DeviceRGB /BitsPerComponent 8 /Filter /DCTDecode /Length %zu >>\nstream\n"

    .section .rdata,"dr",discard,A_nendstream_nendobj_n_60b3bbee
    .globl A_nendstream_nendobj_n_60b3bbee
    .p2align 1, 0x0
A_nendstream_nendobj_n_60b3bbee:
    .asciz	"\nendstream\nendobj\n"

    .section .rdata,"dr",discard,A_q_n_2f_0_0_2f_0_0_cm_n_Im0_Do_nQ_b056d346
    .globl A_q_n_2f_0_0_2f_0_0_cm_n_Im0_Do_nQ_b056d346
    .p2align 1, 0x0
A_q_n_2f_0_0_2f_0_0_cm_n_Im0_Do_nQ_b056d346:
    .asciz	"q\n%.2f 0 0 %.2f 0 0 cm\n/Im0 Do\nQ\n"

    .section .rdata,"dr",discard,A_d_0_obj_n_Length_d_nstream_n_sen_1d593107
    .globl A_d_0_obj_n_Length_d_nstream_n_sen_1d593107
    .p2align 1, 0x0
A_d_0_obj_n_Length_d_nstream_n_sen_1d593107:
    .asciz	"%d 0 obj\n<< /Length %d >>\nstream\n%sendstream\nendobj\n"

    .section .rdata,"dr",discard,A_xref_n0_d_n0000000000_65535_f_n_b56634e9
    .globl A_xref_n0_d_n0000000000_65535_f_n_b56634e9
    .p2align 1, 0x0
A_xref_n0_d_n0000000000_65535_f_n_b56634e9:
    .asciz	"xref\n0 %d\n0000000000 65535 f \n"

    .section .rdata,"dr",discard,A_010ld_00000_n_n_25927d52
    .globl A_010ld_00000_n_n_25927d52
    .p2align 1, 0x0
A_010ld_00000_n_n_25927d52:
    .asciz	"%010ld 00000 n \n"

    .section .rdata,"dr",discard,A_trailer_n_Size_d_Root_1_0_R_nsta_1bc621df
    .globl A_trailer_n_Size_d_Root_1_0_R_nsta_1bc621df
    .p2align 1, 0x0
A_trailer_n_Size_d_Root_1_0_R_nsta_1bc621df:
    .asciz	"trailer\n<< /Size %d /Root 1 0 R >>\nstartxref\n%ld\n%%%%EOF\n"
    .globl _fltused
