# xImageMachine | Windows x64
# EXIF metadata and lossless JPEG comments.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "metadata.s"

# xmeta_is_jpeg(path)
    .def xmeta_is_jpeg; .scl 2; .type 32; .endef
    .text
    .globl xmeta_is_jpeg
    .p2align 2
xmeta_is_jpeg:
    .seh_proc xmeta_is_jpeg
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB0_1
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8d,0x15 ; .long W_jpg_9ba26105-.-4 # lea rdx, [rip + W_jpg_9ba26105]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x40,0xb7,0x01                       # mov dil, 1
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB0_6
    .byte 0x48,0x8d,0x15 ; .long W_jpeg_06becdd4-.-4 # lea rdx, [rip + W_jpeg_06becdd4]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB0_6
    .byte 0x48,0x8d,0x15 ; .long W_jpe_37b75d8c-.-4 # lea rdx, [rip + W_jpe_37b75d8c]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB0_6
    .byte 0x48,0x8d,0x15 ; .long W_jfif_da44865f-.-4 # lea rdx, [rip + W_jfif_da44865f]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x40,0x0f,0x94,0xc7                  # sete dil
    jmp .LBB0_6
.LBB0_1:
    .byte 0x31,0xff                            # xor edi, edi
.LBB0_6:
    .byte 0x89,0xf8                            # mov eax, edi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xmeta_read_jpeg_comment(path, out_buf, cap)
    .def xmeta_read_jpeg_comment; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,xmeta_read_jpeg_comment
    .globl xmeta_read_jpeg_comment
    .p2align 2
xmeta_read_jpeg_comment:
    .seh_proc xmeta_read_jpeg_comment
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
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB1_29
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB1_29
    .byte 0x4d,0x89,0xc4                       # mov r12, r8
    .byte 0x49,0x89,0xd7                       # mov r15, rdx
    .byte 0xc6,0x02,0x00                       # mov byte ptr [rdx], 0
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB1_9
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0xe8 ; .long fseek-.-4               # call fseek
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long fseek-.-4               # call fseek
    .byte 0x83,0xfd,0x03                       # cmp ebp, 3
    jle .LBB1_8
    .byte 0x81,0xfd,0x00,0x00,0x08,0x00        # cmp ebp, 524288
    .byte 0xbf,0x00,0x00,0x08,0x00             # mov edi, 524288
    .byte 0x0f,0x42,0xfd                       # cmovb edi, ebp
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB1_8
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x49,0x39,0xfe                       # cmp r14, rdi
    jne .LBB1_10
    .byte 0x80,0x3e,0xff                       # cmp byte ptr [rsi], -1
    jne .LBB1_27
    .byte 0x80,0x7e,0x01,0xd8                  # cmp byte ptr [rsi + 1], -40
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x83,0xfd,0x06                       # cmp ebp, 6
    .byte 0x0f,0x92,0xc1                       # setb cl
    .byte 0x08,0xc1                            # or cl, al
    je .LBB1_13
.LBB1_27:
    .byte 0x31,0xd2                            # xor edx, edx
.LBB1_28:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xd6                            # mov esi, edx
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x89,0xf0                            # mov eax, esi
    jmp .LBB1_29
.LBB1_8:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB1_9:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB1_29:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB1_10:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB1_29
.LBB1_13:
    .byte 0x48,0x89,0xf8                       # mov rax, rdi
    .byte 0x48,0xf7,0xd8                       # neg rax
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
.LBB1_14:  # loop
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x42,0x80,0x3c,0x06,0xff             # cmp byte ptr [rsi + r8], -1
    jne .LBB1_28
    .byte 0x49,0x39,0xf8                       # cmp r8, rdi
    jae .LBB1_28
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x4c,0x89,0xc1                       # mov rcx, r8
.LBB1_17:                               .byte 0x0f,0xb6,0x54,0x0e,0xff             # movzx edx, byte ptr [rsi + rcx - 1]
    .byte 0x80,0xfa,0xff                       # cmp dl, -1
    jne .LBB1_19
    .byte 0x48,0x8d,0x14,0x08                  # lea rdx, [rax + rcx]
    .byte 0x48,0xff,0xc2                       # inc rdx
    .byte 0x48,0xff,0xc1                       # inc rcx
    .byte 0x48,0x83,0xfa,0x01                  # cmp rdx, 1
    jne .LBB1_17
    jmp .LBB1_27
.LBB1_19:
    .byte 0x44,0x8d,0x42,0x27                  # lea r8d, [rdx + 39]
    .byte 0x41,0x80,0xf8,0x02                  # cmp r8b, 2
    jb .LBB1_27
    .byte 0x41,0x89,0xd0                       # mov r8d, edx
    .byte 0x41,0x80,0xe0,0xf8                  # and r8b, -8
    .byte 0x41,0x80,0xf8,0xd0                  # cmp r8b, -48
    jne .LBB1_22
    .byte 0x49,0x89,0xc8                       # mov r8, rcx
    jmp .LBB1_26
.LBB1_22:
    .byte 0x4c,0x8d,0x41,0x02                  # lea r8, [rcx + 2]
    .byte 0x49,0x39,0xf8                       # cmp r8, rdi
    ja .LBB1_27
    .byte 0x44,0x0f,0xb7,0x04,0x0e             # movzx r8d, word ptr [rsi + rcx]
    .byte 0x66,0x41,0xc1,0xc0,0x08             # rol r8w, 8
    .byte 0x66,0x41,0x83,0xf8,0x02             # cmp r8w, 2
    jb .LBB1_27
    .byte 0x45,0x0f,0xb7,0xc8                  # movzx r9d, r8w
    .byte 0x45,0x89,0xc8                       # mov r8d, r9d
    .byte 0x49,0x01,0xc8                       # add r8, rcx
    .byte 0x49,0x39,0xf8                       # cmp r8, rdi
    ja .LBB1_27
    .byte 0x80,0xfa,0xfe                       # cmp dl, -2
    je .LBB1_34
.LBB1_26:
    .byte 0x49,0x8d,0x48,0x04                  # lea rcx, [r8 + 4]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x39,0xf9                       # cmp rcx, rdi
    jbe .LBB1_14
    jmp .LBB1_28
.LBB1_34:
    .byte 0x41,0x83,0xc1,0xfe                  # add r9d, -2
    .byte 0x49,0x8d,0x7c,0x24,0xff             # lea rdi, [r12 - 1]
    .byte 0x4d,0x39,0xcc                       # cmp r12, r9
    .byte 0x49,0x0f,0x47,0xf9                  # cmova rdi, r9
    .byte 0x48,0x8d,0x14,0x0e                  # lea rdx, [rsi + rcx]
    .byte 0x48,0x83,0xc2,0x02                  # add rdx, 2
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x41,0xc6,0x04,0x3f,0x00             # mov byte ptr [r15 + rdi], 0
    .byte 0xb2,0x01                            # mov dl, 1
    jmp .LBB1_28
    .seh_endproc
    .text

# xmeta_write_jpeg_comment_lossless(path, comment)
    .def xmeta_write_jpeg_comment_lossless; .scl 2; .type 32; .endef
    .globl xmeta_write_jpeg_comment_lossless
    .p2align 2
xmeta_write_jpeg_comment_lossless:
    .seh_proc xmeta_write_jpeg_comment_lossless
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
    .byte 0x48,0x81,0xec,0x68,0x02,0x00,0x00   # sub rsp, 616
    .seh_stackalloc 616
    .seh_endprologue
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x60,0x02,0x00,0x00 # mov qword ptr [rsp + 608], rax
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_38
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x15 ; .long W_jpg_9ba26105-.-4 # lea rdx, [rip + W_jpg_9ba26105]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB2_6
    .byte 0x48,0x8d,0x15 ; .long W_jpeg_06becdd4-.-4 # lea rdx, [rip + W_jpeg_06becdd4]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB2_6
    .byte 0x48,0x8d,0x15 ; .long W_jpe_37b75d8c-.-4 # lea rdx, [rip + W_jpe_37b75d8c]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB2_6
    .byte 0x48,0x8d,0x15 ; .long W_jfif_da44865f-.-4 # lea rdx, [rip + W_jfif_da44865f]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB2_38
.LBB2_6:
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_38
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0xe8 ; .long fseek-.-4               # call fseek
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long fseek-.-4               # call fseek
    .byte 0x83,0xfb,0x03                       # cmp ebx, 3
    jle .LBB2_15
    .byte 0x41,0x89,0xde                       # mov r14d, ebx
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x4d,0x39,0xf4                       # cmp r12, r14
    jne .LBB2_37
    .byte 0x80,0x3b,0xff                       # cmp byte ptr [rbx], -1
    jne .LBB2_37
    .byte 0x80,0x7b,0x01,0xd8                  # cmp byte ptr [rbx + 1], -40
    jne .LBB2_37
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB2_17
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long strlen-.-4              # call strlen
    .byte 0x48,0x3d,0xfd,0xff,0x00,0x00        # cmp rax, 65533
    .byte 0x41,0xbf,0xfd,0xff,0x00,0x00        # mov r15d, 65533
    .byte 0x4c,0x0f,0x42,0xf8                  # cmovb r15, rax
    jmp .LBB2_18
.LBB2_15:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    jmp .LBB2_38
.LBB2_17:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB2_18:
    .byte 0x4b,0x8d,0x0c,0x3e                  # lea rcx, [r14 + r15]
    .byte 0x48,0x83,0xc1,0x10                  # add rcx, 16
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_37
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x66,0xc7,0x00,0xff,0xd8             # mov word ptr [rax], -9985
    .byte 0x4c,0x89,0x7c,0x24,0x48             # mov qword ptr [rsp + 72], r15
    .byte 0x41,0x8d,0x47,0x02                  # lea eax, [r15 + 2]
    .byte 0x89,0x44,0x24,0x3c                  # mov dword ptr [rsp + 60], eax
    .byte 0xc1,0xe8,0x08                       # shr eax, 8
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x4c,0x8d,0x53,0x02                  # lea r10, [rbx + 2]
    .byte 0x4d,0x89,0xf3                       # mov r11, r14
    .byte 0x49,0xf7,0xdb                       # neg r11
    .byte 0x41,0xbc,0x02,0x00,0x00,0x00        # mov r12d, 2
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0xbd,0x02,0x00,0x00,0x00             # mov ebp, 2
.LBB2_20:  # loop
    .byte 0x48,0x8d,0x14,0x2b                  # lea rdx, [rbx + rbp]
    .byte 0x80,0x3c,0x2b,0xff                  # cmp byte ptr [rbx + rbp], -1
    jne .LBB2_47
    .byte 0x4d,0x89,0xe9                       # mov r9, r13
    .byte 0x49,0x39,0xee                       # cmp r14, rbp
    jbe .LBB2_41
    .byte 0x49,0x8d,0x04,0x2a                  # lea rax, [r10 + rbp]
    .byte 0x4d,0x8d,0x04,0x2b                  # lea r8, [r11 + rbp]
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
.LBB2_23:                               .byte 0x42,0x0f,0xb6,0x4c,0x28,0xfe        # movzx ecx, byte ptr [rax + r13 - 2]
    .byte 0x80,0xf9,0xff                       # cmp cl, -1
    jne .LBB2_25
    .byte 0x49,0xff,0xc5                       # inc r13
    .byte 0x4c,0x89,0xc1                       # mov rcx, r8
    .byte 0x4c,0x01,0xe9                       # add rcx, r13
    jne .LBB2_23
    jmp .LBB2_41
.LBB2_25:
    .byte 0x44,0x8d,0x41,0x27                  # lea r8d, [rcx + 39]
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jbe .LBB2_48
    .byte 0x41,0x89,0xc8                       # mov r8d, ecx
    .byte 0x41,0x80,0xe0,0xf8                  # and r8b, -8
    .byte 0x41,0x80,0xf8,0xd0                  # cmp r8b, -48
    jne .LBB2_28
    .byte 0x4e,0x8d,0x3c,0x2d,0x01,0x00,0x00,0x00 # lea r15, [1*r13 + 1]
    .byte 0x49,0x01,0xef                       # add r15, rbp
    .byte 0x4c,0x89,0xcd                       # mov rbp, r9
    .byte 0x4b,0x8d,0x0c,0x21                  # lea rcx, [r9 + r12]
    .byte 0x4d,0x8d,0x45,0x01                  # lea r8, [r13 + 1]
    .byte 0x4c,0x89,0x64,0x24,0x30             # mov qword ptr [rsp + 48], r12
    .byte 0x4d,0x89,0xdc                       # mov r12, r11
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x4d,0x89,0xe3                       # mov r11, r12
    .byte 0x4c,0x8d,0x53,0x02                  # lea r10, [rbx + 2]
    .byte 0x4c,0x8b,0x64,0x24,0x30             # mov r12, qword ptr [rsp + 48]
    .byte 0x4d,0x01,0xec                       # add r12, r13
    .byte 0x49,0xff,0xc4                       # inc r12
    .byte 0x49,0x89,0xed                       # mov r13, rbp
    jmp .LBB2_36
.LBB2_28:
    .byte 0x4e,0x8d,0x04,0x2d,0x03,0x00,0x00,0x00 # lea r8, [1*r13 + 3]
    .byte 0x49,0x01,0xe8                       # add r8, rbp
    .byte 0x4d,0x39,0xf0                       # cmp r8, r14
    ja .LBB2_41
    .byte 0x45,0x0f,0xb6,0x44,0x05,0xff        # movzx r8d, byte ptr [r13 + rax - 1]
    .byte 0x41,0xc1,0xe0,0x08                  # shl r8d, 8
    .byte 0x41,0x0f,0xb6,0x44,0x05,0x00        # movzx eax, byte ptr [r13 + rax]
    .byte 0x44,0x09,0xc0                       # or eax, r8d
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    jb .LBB2_41
    .byte 0x4c,0x8d,0x04,0x28                  # lea r8, [rax + rbp]
    .byte 0x4f,0x8d,0x3c,0x28                  # lea r15, [r8 + r13]
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x4d,0x39,0xf7                       # cmp r15, r14
    ja .LBB2_41
    .byte 0x80,0xf9,0xfe                       # cmp cl, -2
    jne .LBB2_34
    .byte 0x48,0x8b,0x6c,0x24,0x48             # mov rbp, qword ptr [rsp + 72]
    .byte 0x48,0x85,0xed                       # test rbp, rbp
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x0a,0x44,0x24,0x40                  # or al, byte ptr [rsp + 64]
    .byte 0xa8,0x01                            # test al, 1
    je .LBB2_35
    .byte 0x4d,0x89,0xcd                       # mov r13, r9
    jmp .LBB2_36
.LBB2_34:
    .byte 0x4b,0x8d,0x0c,0x21                  # lea rcx, [r9 + r12]
    .byte 0x4e,0x8d,0x04,0x28                  # lea r8, [rax + r13]
    .byte 0x4c,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], r8
    .byte 0x4e,0x8d,0x04,0x28                  # lea r8, [rax + r13]
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x4d,0x89,0xcd                       # mov r13, r9
    .byte 0x4c,0x89,0x64,0x24,0x30             # mov qword ptr [rsp + 48], r12
    .byte 0x4d,0x89,0xd4                       # mov r12, r10
    .byte 0x4c,0x89,0xdd                       # mov rbp, r11
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x49,0x89,0xeb                       # mov r11, rbp
    .byte 0x4d,0x89,0xe2                       # mov r10, r12
    .byte 0x4c,0x8b,0x64,0x24,0x30             # mov r12, qword ptr [rsp + 48]
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x49,0x01,0xc4                       # add r12, rax
    .byte 0x49,0xff,0xc4                       # inc r12
    jmp .LBB2_36
.LBB2_35:
    .byte 0x4d,0x89,0xcd                       # mov r13, r9
    .byte 0x66,0x43,0xc7,0x04,0x21,0xff,0xfe   # mov word ptr [r9 + r12], -257
    .byte 0x8b,0x44,0x24,0x38                  # mov eax, dword ptr [rsp + 56]
    .byte 0x43,0x88,0x44,0x21,0x02             # mov byte ptr [r9 + r12 + 2], al
    .byte 0x8b,0x44,0x24,0x3c                  # mov eax, dword ptr [rsp + 60]
    .byte 0x43,0x88,0x44,0x21,0x03             # mov byte ptr [r9 + r12 + 3], al
    .byte 0x4b,0x8d,0x4c,0x21,0x04             # lea rcx, [r9 + r12 + 4]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xe8                       # mov r8, rbp
    .byte 0x4c,0x89,0x64,0x24,0x30             # mov qword ptr [rsp + 48], r12
    .byte 0x4d,0x89,0xdc                       # mov r12, r11
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x4d,0x89,0xe3                       # mov r11, r12
    .byte 0x4c,0x8d,0x53,0x02                  # lea r10, [rbx + 2]
    .byte 0x4c,0x8b,0x64,0x24,0x30             # mov r12, qword ptr [rsp + 48]
    .byte 0x49,0x01,0xec                       # add r12, rbp
    .byte 0x49,0x83,0xc4,0x04                  # add r12, 4
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
.LBB2_36:
    .byte 0x4c,0x89,0xfd                       # mov rbp, r15
    .byte 0x4d,0x39,0xf7                       # cmp r15, r14
    jb .LBB2_20
    jmp .LBB2_43
.LBB2_37:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long free-.-4                # call free
.LBB2_38:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB2_39:
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 608]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB2_50
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x68,0x02,0x00,0x00   # add rsp, 616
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
.LBB2_41:
    .byte 0x4d,0x89,0xcd                       # mov r13, r9
.LBB2_42:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x01,0xe1                       # add rcx, r12
    .byte 0x49,0x29,0xee                       # sub r14, rbp
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x4d,0x01,0xf4                       # add r12, r14
.LBB2_43:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8d,0x54,0x24,0x58             # lea rdx, [rsp + 88]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xfile_stage-.-4         # call xfile_stage
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_45
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x4c,0x39,0xe0                       # cmp rax, r12
    .byte 0x0f,0x94,0xc3                       # sete bl
    jmp .LBB2_46
.LBB2_45:
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB2_46:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0xc6,0x44,0x24,0x20,0x01             # mov byte ptr [rsp + 32], 1
    .byte 0x48,0x8d,0x54,0x24,0x58             # lea rdx, [rsp + 88]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0x89,0xd9                       # mov r9d, ebx
    .byte 0xe8 ; .long xfile_finish-.-4        # call xfile_finish
    # kill: def $al killed $al def $eax
    jmp .LBB2_39
.LBB2_47:
    .byte 0x4c,0x8b,0x7c,0x24,0x48             # mov r15, qword ptr [rsp + 72]
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x0a,0x44,0x24,0x40                  # or al, byte ptr [rsp + 64]
    .byte 0xa8,0x01                            # test al, 1
    jne .LBB2_42
    jmp .LBB2_49
.LBB2_48:
    .byte 0x4c,0x8b,0x7c,0x24,0x48             # mov r15, qword ptr [rsp + 72]
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x0a,0x44,0x24,0x40                  # or al, byte ptr [rsp + 64]
    .byte 0xa8,0x01                            # test al, 1
    .byte 0x4d,0x89,0xcd                       # mov r13, r9
    jne .LBB2_42
.LBB2_49:
    .byte 0x66,0x43,0xc7,0x44,0x25,0x00,0xff,0xfe # mov word ptr [r13 + r12], -257
    .byte 0x8b,0x44,0x24,0x38                  # mov eax, dword ptr [rsp + 56]
    .byte 0x43,0x88,0x44,0x25,0x02             # mov byte ptr [r13 + r12 + 2], al
    .byte 0x8b,0x44,0x24,0x3c                  # mov eax, dword ptr [rsp + 60]
    .byte 0x43,0x88,0x44,0x25,0x03             # mov byte ptr [r13 + r12 + 3], al
    .byte 0x4b,0x8d,0x0c,0x2c                  # lea rcx, [r12 + r13]
    .byte 0x48,0x83,0xc1,0x04                  # add rcx, 4
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8d,0x14,0x2b                  # lea rdx, [rbx + rbp]
    .byte 0x4d,0x01,0xfc                       # add r12, r15
    .byte 0x49,0x83,0xc4,0x04                  # add r12, 4
    jmp .LBB2_42
.LBB2_50:
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 608]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xmeta_read(path, out_meta)
    .def xmeta_read; .scl 2; .type 32; .endef
    .globl xmeta_read
    .p2align 2
xmeta_read:
    .seh_proc xmeta_read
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
    .byte 0x48,0x83,0xec,0x58                  # sub rsp, 88
    .seh_stackalloc 88
    .seh_endprologue
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x41,0xb8,0x20,0x09,0x00,0x00        # mov r8d, 2336
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_3
    .byte 0x66,0x83,0x38,0x2e                  # cmp word ptr [rax], 46
    jne .LBB3_3
    .byte 0x48,0x83,0xc0,0x02                  # add rax, 2
    .byte 0x48,0x8d,0x9e,0x18,0x02,0x00,0x00   # lea rbx, [rsi + 536]
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsupr_s-.-4           # call _wcsupr_s
.LBB3_3:
    .byte 0x4c,0x8d,0x44,0x24,0x2c             # lea r8, [rsp + 44]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesExW-.-4 # call qword ptr [rip + __imp_GetFileAttributesExW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_5
    .byte 0x8b,0x44,0x24,0x48                  # mov eax, dword ptr [rsp + 72]
    .byte 0x8b,0x4c,0x24,0x4c                  # mov ecx, dword ptr [rsp + 76]
    .byte 0x48,0xc1,0xe0,0x20                  # shl rax, 32
    .byte 0x48,0x09,0xc8                       # or rax, rcx
    .byte 0x48,0x89,0x86,0x10,0x02,0x00,0x00   # mov qword ptr [rsi + 528], rax
.LBB3_5:
    .byte 0x4c,0x8d,0x86,0x0c,0x02,0x00,0x00   # lea r8, [rsi + 524]
    .byte 0x48,0x8d,0x96,0x08,0x02,0x00,0x00   # lea rdx, [rsi + 520]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_get_dimensions-.-4 # call ximg_get_dimensions
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_42
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x15 ; .long W_jpg_9ba26105-.-4 # lea rdx, [rip + W_jpg_9ba26105]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_10
    .byte 0x48,0x8d,0x15 ; .long W_jpeg_06becdd4-.-4 # lea rdx, [rip + W_jpeg_06becdd4]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_10
    .byte 0x48,0x8d,0x15 ; .long W_jpe_37b75d8c-.-4 # lea rdx, [rip + W_jpe_37b75d8c]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_10
    .byte 0x48,0x8d,0x15 ; .long W_jfif_da44865f-.-4 # lea rdx, [rip + W_jfif_da44865f]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB3_42
.LBB3_10:
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_42
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0xe8 ; .long fseek-.-4               # call fseek
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ftell-.-4               # call ftell
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long fseek-.-4               # call fseek
    .byte 0x83,0xfb,0x0f                       # cmp ebx, 15
    jle .LBB3_12
    .byte 0x81,0xfb,0x00,0x00,0x08,0x00        # cmp ebx, 524288
    .byte 0xbf,0x00,0x00,0x08,0x00             # mov edi, 524288
    .byte 0x0f,0x42,0xfb                       # cmovb edi, ebx
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_12
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x80,0x3b,0xff                       # cmp byte ptr [rbx], -1
    jne .LBB3_41
    .byte 0x80,0x7b,0x01,0xd8                  # cmp byte ptr [rbx + 1], -40
    jne .LBB3_41
    .byte 0x4c,0x8d,0xb6,0x1c,0x05,0x00,0x00   # lea r14, [rsi + 1308]
    .byte 0xb8,0x02,0x00,0x00,0x00             # mov eax, 2
    .byte 0xbd,0x45,0x78,0x69,0x66             # mov ebp, 1718188101
    .byte 0x41,0xbc,0xff,0x03,0x00,0x00        # mov r12d, 1023
.LBB3_17:  # loop
    .byte 0x80,0x3c,0x03,0xff                  # cmp byte ptr [rbx + rax], -1
    jne .LBB3_41
    .byte 0x48,0x39,0xf8                       # cmp rax, rdi
    jae .LBB3_41
    .byte 0x48,0xc7,0xc1,0xff,0xff,0xff,0xff   # mov rcx, -1
    .byte 0x49,0xc7,0xc1,0xfd,0xff,0xff,0xff   # mov r9, -3
    .byte 0x49,0x89,0xfa                       # mov r10, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
.LBB3_20:                               .byte 0x44,0x0f,0xb6,0x04,0x02             # movzx r8d, byte ptr [rdx + rax]
    .byte 0x41,0x80,0xf8,0xff                  # cmp r8b, -1
    jne .LBB3_22
    .byte 0x48,0xff,0xc2                       # inc rdx
    .byte 0x48,0xff,0xc9                       # dec rcx
    .byte 0x49,0xff,0xc9                       # dec r9
    .byte 0x49,0xff,0xca                       # dec r10
    .byte 0x4c,0x39,0xd0                       # cmp rax, r10
    jne .LBB3_20
    jmp .LBB3_41
.LBB3_22:
    .byte 0x45,0x8d,0x50,0x27                  # lea r10d, [r8 + 39]
    .byte 0x41,0x80,0xfa,0x02                  # cmp r10b, 2
    jb .LBB3_41
    .byte 0x45,0x89,0xc2                       # mov r10d, r8d
    .byte 0x41,0x80,0xe2,0xf8                  # and r10b, -8
    .byte 0x41,0x80,0xfa,0xd0                  # cmp r10b, -48
    jne .LBB3_25
    .byte 0x48,0x29,0xc8                       # sub rax, rcx
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    jmp .LBB3_40
.LBB3_25:
    .byte 0x49,0x89,0xc2                       # mov r10, rax
    .byte 0x4d,0x29,0xca                       # sub r10, r9
    .byte 0x49,0x39,0xfa                       # cmp r10, rdi
    ja .LBB3_41
    .byte 0x44,0x0f,0xb7,0x4c,0x02,0x01        # movzx r9d, word ptr [rdx + rax + 1]
    .byte 0x66,0x41,0xc1,0xc1,0x08             # rol r9w, 8
    .byte 0x66,0x41,0x83,0xf9,0x02             # cmp r9w, 2
    jb .LBB3_41
    .byte 0x45,0x0f,0xb7,0xf9                  # movzx r15d, r9w
    .byte 0x45,0x89,0xfd                       # mov r13d, r15d
    .byte 0x49,0x01,0xc5                       # add r13, rax
    .byte 0x49,0x29,0xcd                       # sub r13, rcx
    .byte 0x49,0x39,0xfd                       # cmp r13, rdi
    ja .LBB3_41
    .byte 0x41,0x80,0xf8,0xe1                  # cmp r8b, -31
    jne .LBB3_37
    .byte 0x41,0x83,0xff,0x0f                  # cmp r15d, 15
    jb .LBB3_37
    .byte 0x8b,0x4c,0x02,0x03                  # mov ecx, dword ptr [rdx + rax + 3]
    .byte 0x31,0xe9                            # xor ecx, ebp
    .byte 0x44,0x0f,0xb7,0x44,0x02,0x07        # movzx r8d, word ptr [rdx + rax + 7]
    .byte 0x41,0x09,0xc8                       # or r8d, ecx
    jne .LBB3_40
    .byte 0x41,0x83,0xff,0x10                  # cmp r15d, 16
    jb .LBB3_40
    .byte 0x48,0x8d,0x0c,0x02                  # lea rcx, [rdx + rax]
    .byte 0x48,0x83,0xc1,0x09                  # add rcx, 9
    .byte 0x80,0x39,0x49                       # cmp byte ptr [rcx], 73
    jne .LBB3_35
    .byte 0x80,0x7c,0x02,0x0a,0x49             # cmp byte ptr [rdx + rax + 10], 73
    jne .LBB3_35
    .byte 0x44,0x8b,0x44,0x02,0x0d             # mov r8d, dword ptr [rdx + rax + 13]
    .byte 0x41,0xb1,0x01                       # mov r9b, 1
    jmp .LBB3_36
.LBB3_37:
    .byte 0x41,0x80,0xf8,0xfe                  # cmp r8b, -2
    jne .LBB3_40
    .byte 0x41,0x80,0x3e,0x00                  # cmp byte ptr [r14], 0
    jne .LBB3_40
    .byte 0x41,0x83,0xc7,0xfe                  # add r15d, -2
    .byte 0x41,0x81,0xff,0xff,0x03,0x00,0x00   # cmp r15d, 1023
    .byte 0x45,0x0f,0x43,0xfc                  # cmovae r15d, r12d
    .byte 0x48,0x01,0xc2                       # add rdx, rax
    .byte 0x48,0x83,0xc2,0x03                  # add rdx, 3
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x43,0xc6,0x04,0x3e,0x00             # mov byte ptr [r14 + r15], 0
    jmp .LBB3_40
.LBB3_35:
    .byte 0x44,0x8b,0x44,0x02,0x0d             # mov r8d, dword ptr [rdx + rax + 13]
    .byte 0x41,0x0f,0xc8                       # bswap r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
.LBB3_36:
    .byte 0x41,0x83,0xc7,0xf8                  # add r15d, -8
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    # kill: def $r9b killed $r9b killed $r9d
    .byte 0xe8 ; .long parse_exif_ifd-.-4      # call parse_exif_ifd
.LBB3_40:
    .byte 0x49,0x8d,0x4d,0x04                  # lea rcx, [r13 + 4]
    .byte 0x4c,0x89,0xe8                       # mov rax, r13
    .byte 0x48,0x39,0xf9                       # cmp rcx, rdi
    jbe .LBB3_17
.LBB3_41:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB3_42
.LBB3_12:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB3_42:
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB3_44
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x58                  # add rsp, 88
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
.LBB3_44:
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# parse_exif_ifd(tiff, tiff_len, ifd_off, le, meta)
    .def parse_exif_ifd; .scl 3; .type 32; .endef
    .p2align 2
parse_exif_ifd:
    .seh_proc parse_exif_ifd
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
    .byte 0x48,0x83,0xec,0x68                  # sub rsp, 104
    .seh_stackalloc 104
    .seh_endprologue
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x8d,0x48,0x02                       # lea ecx, [rax + 2]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jb .LBB4_102
    .byte 0x44,0x89,0xcb                       # mov ebx, r9d
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0x45,0x84,0xc9                       # test r9b, r9b
    je .LBB4_3
    .byte 0x44,0x0f,0xb7,0x24,0x17             # movzx r12d, word ptr [rdi + rdx]
    jmp .LBB4_4
.LBB4_3:
    .byte 0x44,0x0f,0xb7,0x24,0x17             # movzx r12d, word ptr [rdi + rdx]
    .byte 0x66,0x41,0xc1,0xc4,0x08             # rol r12w, 8
.LBB4_4:
    .byte 0x66,0x45,0x85,0xe4                  # test r12w, r12w
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x83,0xc0,0x0e                       # add eax, 14
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    .byte 0x41,0x0f,0x93,0xc0                  # setae r8b
    .byte 0x41,0x20,0xd0                       # and r8b, dl
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB4_102
    .byte 0x48,0x8b,0x94,0x24,0xd0,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 208]
    .byte 0x4c,0x8d,0x82,0xd8,0x04,0x00,0x00   # lea r8, [rdx + 1240]
    .byte 0x4c,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], r8
    .byte 0x4c,0x8d,0x82,0x98,0x04,0x00,0x00   # lea r8, [rdx + 1176]
    .byte 0x4c,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], r8
    .byte 0x4c,0x8d,0x82,0x58,0x04,0x00,0x00   # lea r8, [rdx + 1112]
    .byte 0x4c,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], r8
    .byte 0x4c,0x8d,0x82,0xd8,0x03,0x00,0x00   # lea r8, [rdx + 984]
    .byte 0x4c,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], r8
    .byte 0x4c,0x8d,0x82,0x58,0x03,0x00,0x00   # lea r8, [rdx + 856]
    .byte 0x4c,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], r8
    .byte 0x4c,0x8d,0x82,0xd8,0x02,0x00,0x00   # lea r8, [rdx + 728]
    .byte 0x4c,0x89,0x44,0x24,0x60             # mov qword ptr [rsp + 96], r8
    .byte 0x48,0x81,0xc2,0x58,0x02,0x00,0x00   # add rdx, 600
    .byte 0x48,0x89,0x54,0x24,0x58             # mov qword ptr [rsp + 88], rdx
    .byte 0x41,0x89,0xcf                       # mov r15d, ecx
    .byte 0x48,0xbd,0x00,0x24,0x00,0x00,0x01,0x00,0x00,0x00 # movabs rbp, 4294976512
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
.LBB4_6:  # loop
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x49,0x01,0xf8                       # add r8, rdi
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB4_8
    .byte 0x45,0x0f,0xb7,0x08                  # movzx r9d, word ptr [r8]
    .byte 0x41,0x0f,0xb7,0x50,0x02             # movzx edx, word ptr [r8 + 2]
    .byte 0x45,0x8b,0x50,0x04                  # mov r10d, dword ptr [r8 + 4]
    .byte 0x41,0x8b,0x40,0x08                  # mov eax, dword ptr [r8 + 8]
    .byte 0x49,0x83,0xc0,0x08                  # add r8, 8
    jmp .LBB4_9
.LBB4_8:
    .byte 0x45,0x0f,0xb7,0x08                  # movzx r9d, word ptr [r8]
    .byte 0x66,0x41,0xc1,0xc1,0x08             # rol r9w, 8
    .byte 0x41,0x0f,0xb7,0x50,0x02             # movzx edx, word ptr [r8 + 2]
    .byte 0x66,0xc1,0xc2,0x08                  # rol dx, 8
    .byte 0x45,0x8b,0x50,0x04                  # mov r10d, dword ptr [r8 + 4]
    .byte 0x41,0x0f,0xca                       # bswap r10d
    .byte 0x41,0x8b,0x40,0x08                  # mov eax, dword ptr [r8 + 8]
    .byte 0x49,0x83,0xc0,0x08                  # add r8, 8
    .byte 0x0f,0xc8                            # bswap eax
.LBB4_9:
    .byte 0x8d,0x4a,0xff                       # lea ecx, [rdx - 1]
    .byte 0x66,0x83,0xf9,0x09                  # cmp cx, 9
    .byte 0x41,0x0f,0x92,0xc3                  # setb r11b
    .byte 0x41,0xbd,0x4f,0x01,0x00,0x00        # mov r13d, 335
    .byte 0x41,0xd3,0xed                       # shr r13d, cl
    .byte 0x45,0x84,0xeb                       # test r11b, r13b
    je .LBB4_10
    .byte 0x0f,0xb7,0xc9                       # movzx ecx, cx
    .byte 0x4c,0x8d,0x1d ; .long .Lswitch.table.parse_exif_ifd-.-4 # lea r11, [rip + .Lswitch.table.parse_exif_ifd]
    .byte 0x46,0x0f,0xb6,0x1c,0x19             # movzx r11d, byte ptr [rcx + r11]
    jmp .LBB4_12
.LBB4_10:
    .byte 0x66,0x83,0xfa,0x0a                  # cmp dx, 10
    .byte 0x41,0xbb,0x01,0x00,0x00,0x00        # mov r11d, 1
    .byte 0xb9,0x08,0x00,0x00,0x00             # mov ecx, 8
    .byte 0x4c,0x0f,0x44,0xd9                  # cmove r11, rcx
    .byte 0x66,0x83,0xfa,0x05                  # cmp dx, 5
    .byte 0x4c,0x0f,0x44,0xd9                  # cmove r11, rcx
.LBB4_12:
    .byte 0x44,0x89,0xd1                       # mov ecx, r10d
    .byte 0x49,0x0f,0xaf,0xcb                  # imul rcx, r11
    .byte 0x48,0x83,0xf9,0x05                  # cmp rcx, 5
    jb .LBB4_15
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x4e,0x8d,0x1c,0x01                  # lea r11, [rcx + r8]
    .byte 0x49,0x39,0xf3                       # cmp r11, rsi
    ja .LBB4_100
    .byte 0x49,0x01,0xf8                       # add r8, rdi
.LBB4_15:
    .byte 0x45,0x0f,0xb7,0xc9                  # movzx r9d, r9w
    .byte 0x41,0x81,0xf9,0x9c,0x82,0x00,0x00   # cmp r9d, 33436
    jg .LBB4_23
    .byte 0x41,0x8d,0x81,0xf1,0xfe,0xff,0xff   # lea eax, [r9 - 271]
    .byte 0x83,0xf8,0x23                       # cmp eax, 35
    ja .LBB4_17
    .byte 0x4c,0x8d,0x0d ; .long .LJTI4_0-.-4  # lea r9, [rip + .LJTI4_0]
    .byte 0x49,0x63,0x04,0x81                  # movsxd rax, dword ptr [r9 + 4*rax]
    .byte 0x4c,0x01,0xc8                       # add rax, r9
    .byte 0xff,0xe0                            # jmp rax
.LBB4_36:
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x45,0x85,0xd2                       # test r10d, r10d
    je .LBB4_47
    .byte 0x31,0xc0                            # xor eax, eax
.LBB4_38:                               .byte 0x41,0x80,0x3c,0x00,0x00             # cmp byte ptr [r8 + rax], 0
    je .LBB4_41
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB4_38
    .byte 0x48,0x89,0xc8                       # mov rax, rcx
    jmp .LBB4_42
.LBB4_23:
    .byte 0x41,0x81,0xf9,0x26,0x88,0x00,0x00   # cmp r9d, 34854
    jle .LBB4_24
    .byte 0x41,0x81,0xf9,0x27,0x88,0x00,0x00   # cmp r9d, 34855
    je .LBB4_91
    .byte 0x41,0x81,0xf9,0x03,0x90,0x00,0x00   # cmp r9d, 36867
    je .LBB4_66
    .byte 0x41,0x81,0xf9,0x0a,0x92,0x00,0x00   # cmp r9d, 37386
    jne .LBB4_100
    .byte 0x66,0x83,0xfa,0x05                  # cmp dx, 5
    jne .LBB4_100
    .byte 0x48,0x83,0xf9,0x08                  # cmp rcx, 8
    jb .LBB4_100
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB4_96
    .byte 0x41,0x8b,0x08                       # mov ecx, dword ptr [r8]
    .byte 0x41,0x8b,0x40,0x04                  # mov eax, dword ptr [r8 + 4]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB4_98
    jmp .LBB4_100
.LBB4_24:
    .byte 0x41,0x81,0xf9,0x9d,0x82,0x00,0x00   # cmp r9d, 33437
    je .LBB4_84
    .byte 0x41,0x81,0xf9,0x69,0x87,0x00,0x00   # cmp r9d, 34665
    jne .LBB4_100
    .byte 0x66,0x83,0xfa,0x04                  # cmp dx, 4
    jne .LBB4_100
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x48,0x39,0xce                       # cmp rsi, rcx
    jbe .LBB4_100
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 208]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x41,0x89,0xd9                       # mov r9d, ebx
    .byte 0xe8 ; .long parse_exif_ifd-.-4      # call parse_exif_ifd
    jmp .LBB4_100
.LBB4_66:
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x66,0x83,0x38,0x00                  # cmp word ptr [rax], 0
    jne .LBB4_100
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x45,0x85,0xd2                       # test r10d, r10d
    je .LBB4_78
    .byte 0x31,0xc0                            # xor eax, eax
.LBB4_69:                               .byte 0x41,0x80,0x3c,0x00,0x00             # cmp byte ptr [r8 + rax], 0
    je .LBB4_72
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB4_69
    .byte 0x48,0x89,0xc8                       # mov rax, rcx
    jmp .LBB4_73
.LBB4_17:
    .byte 0x41,0x81,0xf9,0x9a,0x82,0x00,0x00   # cmp r9d, 33434
    jne .LBB4_100
    .byte 0x66,0x83,0xfa,0x05                  # cmp dx, 5
    jne .LBB4_100
    .byte 0x48,0x83,0xf9,0x08                  # cmp rcx, 8
    jb .LBB4_100
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB4_79
    .byte 0x41,0x8b,0x08                       # mov ecx, dword ptr [r8]
    .byte 0x41,0x8b,0x40,0x04                  # mov eax, dword ptr [r8 + 4]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB4_81
    jmp .LBB4_100
.LBB4_61:
    .byte 0x66,0x83,0xfa,0x03                  # cmp dx, 3
    jne .LBB4_100
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB4_64
    .byte 0x41,0x0f,0xb7,0x00                  # movzx eax, word ptr [r8]
    jmp .LBB4_65
.LBB4_49:
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x45,0x85,0xd2                       # test r10d, r10d
    je .LBB4_60
    .byte 0x31,0xc0                            # xor eax, eax
.LBB4_51:                               .byte 0x41,0x80,0x3c,0x00,0x00             # cmp byte ptr [r8 + rax], 0
    je .LBB4_54
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB4_51
    .byte 0x48,0x89,0xc8                       # mov rax, rcx
    jmp .LBB4_55
.LBB4_84:
    .byte 0x66,0x83,0xfa,0x05                  # cmp dx, 5
    jne .LBB4_100
    .byte 0x48,0x83,0xf9,0x08                  # cmp rcx, 8
    jb .LBB4_100
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB4_88
    .byte 0x41,0x8b,0x08                       # mov ecx, dword ptr [r8]
    .byte 0x41,0x8b,0x40,0x04                  # mov eax, dword ptr [r8 + 4]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB4_90
    jmp .LBB4_100
.LBB4_91:
    .byte 0x66,0x83,0xfa,0x03                  # cmp dx, 3
    jne .LBB4_100
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB4_94
    .byte 0x41,0x0f,0xb7,0x00                  # movzx eax, word ptr [r8]
    jmp .LBB4_95
.LBB4_54:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB4_60
.LBB4_55:                               .byte 0x41,0x0f,0xb6,0x4c,0x00,0xff        # movzx ecx, byte ptr [r8 + rax - 1]
    .byte 0x48,0x83,0xf9,0x20                  # cmp rcx, 32
    ja .LBB4_59
    .byte 0x48,0x0f,0xa3,0xcd                  # bt rbp, rcx
    jae .LBB4_59
    .byte 0x48,0xff,0xc8                       # dec rax
    jne .LBB4_55
    .byte 0x31,0xc0                            # xor eax, eax
.LBB4_59:
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
.LBB4_60:
    .byte 0x4c,0x8b,0x6c,0x24,0x60             # mov r13, qword ptr [rsp + 96]
    jmp .LBB4_48
.LBB4_41:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB4_47
.LBB4_42:                               .byte 0x41,0x0f,0xb6,0x4c,0x00,0xff        # movzx ecx, byte ptr [r8 + rax - 1]
    .byte 0x48,0x83,0xf9,0x20                  # cmp rcx, 32
    ja .LBB4_46
    .byte 0x48,0x0f,0xa3,0xcd                  # bt rbp, rcx
    jae .LBB4_46
    .byte 0x48,0xff,0xc8                       # dec rax
    jne .LBB4_42
    .byte 0x31,0xc0                            # xor eax, eax
.LBB4_46:
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
.LBB4_47:
    .byte 0x4c,0x8b,0x6c,0x24,0x58             # mov r13, qword ptr [rsp + 88]
    jmp .LBB4_48
.LBB4_64:
    .byte 0x41,0x0f,0xb7,0x00                  # movzx eax, word ptr [r8]
    .byte 0x66,0xc1,0xc0,0x08                  # rol ax, 8
.LBB4_65:
    .byte 0x0f,0xb7,0xc0                       # movzx eax, ax
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 208]
    .byte 0x89,0x81,0x18,0x05,0x00,0x00        # mov dword ptr [rcx + 1304], eax
    jmp .LBB4_100
.LBB4_88:
    .byte 0x41,0x8b,0x08                       # mov ecx, dword ptr [r8]
    .byte 0x41,0x8b,0x40,0x04                  # mov eax, dword ptr [r8 + 4]
    .byte 0x0f,0xc9                            # bswap ecx
    .byte 0x0f,0xc8                            # bswap eax
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB4_100
.LBB4_90:
    .byte 0x89,0xc9                            # mov ecx, ecx
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x48,0x0f,0x2a,0xc1             # cvtsi2sd xmm0, rcx
    .byte 0x89,0xc0                            # mov eax, eax
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x48,0x0f,0x2a,0xc8             # cvtsi2sd xmm1, rax
    .byte 0xf2,0x0f,0x5e,0xc1                  # divsd xmm0, xmm1
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_f_1f_b35143cd-.-4 # lea r9, [rip + W_f_1f_b35143cd]
    jmp .LBB4_99
.LBB4_94:
    .byte 0x41,0x0f,0xb7,0x00                  # movzx eax, word ptr [r8]
    .byte 0x66,0xc1,0xc0,0x08                  # rol ax, 8
.LBB4_95:
    .byte 0x0f,0xb7,0xc0                       # movzx eax, ax
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_u_e69bbd08-.-4 # lea r9, [rip + W_u_e69bbd08]
    jmp .LBB4_99
.LBB4_96:
    .byte 0x41,0x8b,0x08                       # mov ecx, dword ptr [r8]
    .byte 0x41,0x8b,0x40,0x04                  # mov eax, dword ptr [r8 + 4]
    .byte 0x0f,0xc9                            # bswap ecx
    .byte 0x0f,0xc8                            # bswap eax
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB4_100
.LBB4_98:
    .byte 0x89,0xc9                            # mov ecx, ecx
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x48,0x0f,0x2a,0xc1             # cvtsi2sd xmm0, rcx
    .byte 0x89,0xc0                            # mov eax, eax
    .byte 0xf2,0x48,0x0f,0x2a,0xc8             # cvtsi2sd xmm1, rax
    .byte 0xf2,0x0f,0x5e,0xc1                  # divsd xmm0, xmm1
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_0f_mm_177956ee-.-4 # lea r9, [rip + W_0f_mm_177956ee]
    jmp .LBB4_99
.LBB4_72:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB4_78
.LBB4_73:                               .byte 0x41,0x0f,0xb6,0x4c,0x00,0xff        # movzx ecx, byte ptr [r8 + rax - 1]
    .byte 0x48,0x83,0xf9,0x20                  # cmp rcx, 32
    ja .LBB4_77
    .byte 0x48,0x0f,0xa3,0xcd                  # bt rbp, rcx
    jae .LBB4_77
    .byte 0x48,0xff,0xc8                       # dec rax
    jne .LBB4_73
    .byte 0x31,0xc0                            # xor eax, eax
.LBB4_77:
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
.LBB4_78:
    .byte 0x4c,0x8b,0x6c,0x24,0x38             # mov r13, qword ptr [rsp + 56]
.LBB4_48:
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0xc7,0x44,0x24,0x28,0x3f,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 63
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_MultiByteToWideChar-.-4 # call qword ptr [rip + __imp_MultiByteToWideChar]
    # kill: def $eax killed $eax def $rax
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0xb9,0x00,0x00,0x00,0x00             # mov ecx, 0
    .byte 0x0f,0x4e,0xc1                       # cmovle eax, ecx
    .byte 0x66,0x41,0xc7,0x44,0x45,0x00,0x00,0x00 # mov word ptr [r13 + 2*rax], 0
    jmp .LBB4_100
.LBB4_79:
    .byte 0x41,0x8b,0x08                       # mov ecx, dword ptr [r8]
    .byte 0x41,0x8b,0x40,0x04                  # mov eax, dword ptr [r8 + 4]
    .byte 0x0f,0xc9                            # bswap ecx
    .byte 0x0f,0xc8                            # bswap eax
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB4_100
.LBB4_81:
    .byte 0x39,0xc1                            # cmp ecx, eax
    .byte 0x0f,0x93,0xc2                       # setae dl
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    jne .LBB4_83
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xf7,0xf1                            # div ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_1_u_s_1d6485a3-.-4 # lea r9, [rip + W_1_u_s_1d6485a3]
    jmp .LBB4_99
.LBB4_83:
    .byte 0x89,0xc9                            # mov ecx, ecx
    .byte 0xf2,0x48,0x0f,0x2a,0xc1             # cvtsi2sd xmm0, rcx
    .byte 0x89,0xc0                            # mov eax, eax
    .byte 0xf2,0x48,0x0f,0x2a,0xc8             # cvtsi2sd xmm1, rax
    .byte 0xf2,0x0f,0x5e,0xc1                  # divsd xmm0, xmm1
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_2f_s_42241c0d-.-4 # lea r9, [rip + W_2f_s_42241c0d]
.LBB4_99:
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
.LBB4_100:
    .byte 0x41,0xff,0xc6                       # inc r14d
    .byte 0x66,0x45,0x39,0xe6                  # cmp r14w, r12w
    jae .LBB4_102
    .byte 0x49,0x8d,0x47,0x0c                  # lea rax, [r15 + 12]
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jae .LBB4_6
.LBB4_102:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x68                  # add rsp, 104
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
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI4_0:
    .long .LBB4_36-.LJTI4_0
    .long .LBB4_49-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_61-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_100-.LJTI4_0
    .long .LBB4_66-.LJTI4_0
    .text
    .seh_endproc

# __local_stdio_printf_options
    .def __local_stdio_printf_options; .scl 2; .type 32; .endef

    .section .text,"xr",discard,__local_stdio_printf_options
    .globl __local_stdio_printf_options
    .p2align 2
__local_stdio_printf_options:
    .byte 0x48,0x8d,0x05 ; .long __local_stdio_printf_options._OptionsStorage-.-4 # lea rax, [rip + __local_stdio_printf_options._OptionsStorage]
    .byte 0xc3                                 # ret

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

    .section .rdata,"dr",discard,W_rb_240a8f29
    .globl W_rb_240a8f29
    .p2align 2, 0x0
W_rb_240a8f29:
    # 'rb'
    .short 114,98,0
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage

    .section .rdata,"dr",discard,W_1_u_s_1d6485a3
    .globl W_1_u_s_1d6485a3
    .p2align 1, 0x0
W_1_u_s_1d6485a3:
    # '1/%u s'
    .short 49,47,37,117,32,115,0

    .section .rdata,"dr",discard,W_2f_s_42241c0d
    .globl W_2f_s_42241c0d
    .p2align 1, 0x0
W_2f_s_42241c0d:
    # '%.2f s'
    .short 37,46,50,102,32,115,0

    .section .rdata,"dr",discard,W_f_1f_b35143cd
    .globl W_f_1f_b35143cd
    .p2align 1, 0x0
W_f_1f_b35143cd:
    # 'f/%.1f'
    .short 102,47,37,46,49,102,0

    .section .rdata,"dr",discard,W_u_e69bbd08
    .globl W_u_e69bbd08
    .p2align 2, 0x0
W_u_e69bbd08:
    # '%u'
    .short 37,117,0

    .section .rdata,"dr",discard,W_0f_mm_177956ee
    .globl W_0f_mm_177956ee
    .p2align 1, 0x0
W_0f_mm_177956ee:
    # '%.0f mm'
    .short 37,46,48,102,32,109,109,0
    .section .rdata,"dr"
    .p2align 3, 0x0
.Lswitch.table.parse_exif_ifd:
    .byte 1                               # 0x1
    .byte 1                               # 0x1
    .byte 2                               # 0x2
    .byte 4                               # 0x4
    .zero 1
    .zero 1
    .byte 1                               # 0x1
    .zero 1
    .byte 4                               # 0x4
    .globl _fltused
