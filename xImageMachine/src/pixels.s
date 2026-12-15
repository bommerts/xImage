# xImageMachine | Windows x64
# Image allocation, alpha tests, cloning, cropping, flips and rotation.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .file "pixels.s"
    .text
    # An image holds signed width, height and stride at offsets 0, 4 and 8.
    # Offset 16 owns the BGRA pixels, four bytes per pixel. Keep the two blocks
    # separate because the PSD decoder can also transfer an existing pixel buffer.

# ximg_create(w, h)
    .def ximg_create; .scl 2; .type 32; .endef
    .globl ximg_create
    .p2align 2
ximg_create:
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d,1
    jmp .Lallocate

# ximg_create_uninit(w, h)
    .def ximg_create_uninit; .scl 2; .type 32; .endef
    .globl ximg_create_uninit
    .p2align 2
ximg_create_uninit:
    .byte 0x45,0x31,0xc0                       # xor r8d,r8d
.Lallocate:
    .seh_proc .Lallocate
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x31,0xc0                            # xor eax,eax
    .byte 0x85,0xd2                            # test edx,edx
    jle .Lallocated
    .byte 0x44,0x8d,0x49,0xff                  # lea r9d,[rcx-1]
    .byte 0x41,0x81,0xf9,0xfe,0xff,0xff,0x1f   # cmp r9d,0x1ffffffe
    ja .Lallocated
    .byte 0x89,0xce                            # mov esi,ecx
    .byte 0x89,0xd7                            # mov edi,edx
    .byte 0x8d,0x0c,0xb5,0x00,0x00,0x00,0x00   # lea ecx,[rsi*4]
    .byte 0x48,0x0f,0xaf,0xcf                  # imul rcx,rdi
    .byte 0x45,0x85,0xc0                       # test r8d,r8d
    je .Lraw
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx,1
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    jmp .Lheader
.Lraw:
    .byte 0xe8 ; .long malloc-.-4              # call malloc
.Lheader:
    .byte 0x48,0x85,0xc0                       # test rax,rax
    je .Lallocated
    .byte 0x48,0x89,0xc3                       # mov rbx,rax
    .byte 0xb9,0x18,0x00,0x00,0x00             # mov ecx,24
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax,rax
    jne .Lfill
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x31,0xc0                            # xor eax,eax
    jmp .Lallocated
.Lfill:
    .byte 0x89,0x30                            # mov [rax],esi
    .byte 0x89,0x78,0x04                       # mov [rax+4],edi
    .byte 0xc1,0xe6,0x02                       # shl esi,2
    .byte 0x48,0x89,0x70,0x08                  # mov [rax+8],rsi
    .byte 0x48,0x89,0x58,0x10                  # mov [rax+16],rbx
.Lallocated:
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc

# ximg_free(img)
    .def ximg_free; .scl 2; .type 32; .endef
    .globl ximg_free
    .p2align 2
ximg_free:
    .seh_proc ximg_free
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .Lfreed
    .byte 0x48,0x89,0xcb                       # mov rbx,rcx
    .byte 0x48,0x8b,0x49,0x10                  # mov rcx,[rcx+16]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0xe8 ; .long free-.-4                # call free
.Lfreed:
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
    # The thumbnail encoder tolerates alpha 254. Display and export require 255.
    # Compare a vector of four unsigned alpha values, then handle 0 to 3 pixels.

# ximg_has_alpha(img)
    .def ximg_has_alpha; .scl 2; .type 32; .endef
    .globl ximg_has_alpha
    .p2align 2
ximg_has_alpha:
    .byte 0xba,0xff,0x00,0x00,0x00             # mov edx,255
    jmp .Lscan

# img_has_transparency(image)
    .def img_has_transparency; .scl 2; .type 32; .endef
    .globl img_has_transparency
    .p2align 2
img_has_transparency:
    .byte 0xba,0xfe,0x00,0x00,0x00             # mov edx,254
.Lscan:
    .byte 0x31,0xc0                            # xor eax,eax
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .Lopaque
    .byte 0x4c,0x8b,0x41,0x10                  # mov r8,[rcx+16]
    .byte 0x4d,0x85,0xc0                       # test r8,r8
    je .Lopaque
    .byte 0x44,0x8b,0x09                       # mov r9d,[rcx]
    .byte 0x45,0x85,0xc9                       # test r9d,r9d
    jle .Lopaque
    .byte 0x8b,0x49,0x04                       # mov ecx,[rcx+4]
    .byte 0x85,0xc9                            # test ecx,ecx
    jle .Lopaque
    .byte 0x49,0x0f,0xaf,0xc9                  # imul rcx,r9
    .byte 0x66,0x0f,0x6e,0xd2                  # movd xmm2,edx
    .byte 0x66,0x0f,0x70,0xd2,0x00             # pshufd xmm2,xmm2,0
    .byte 0x48,0x83,0xf9,0x04                  # cmp rcx,4
    jb .LsingleAlpha
.LalphaQuad:
    .byte 0xf3,0x41,0x0f,0x6f,0x00             # movdqu xmm0,[r8]
    .byte 0x66,0x0f,0x72,0xd0,0x18             # psrld xmm0,24
    .byte 0x66,0x0f,0x6f,0xca                  # movdqa xmm1,xmm2
    .byte 0x66,0x0f,0x66,0xc8                  # pcmpgtd xmm1,xmm0
    .byte 0x66,0x44,0x0f,0xd7,0xc9             # pmovmskb r9d,xmm1
    .byte 0x45,0x85,0xc9                       # test r9d,r9d
    jne .Ltransparent
    .byte 0x49,0x83,0xc0,0x10                  # add r8,16
    .byte 0x48,0x83,0xe9,0x04                  # sub rcx,4
    .byte 0x48,0x83,0xf9,0x04                  # cmp rcx,4
    jae .LalphaQuad
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .Lopaque
.LsingleAlpha:
    .byte 0x41,0x38,0x50,0x03                  # cmp byte ptr [r8+3],dl
    jb .Ltransparent
    .byte 0x49,0x83,0xc0,0x04                  # add r8,4
    .byte 0x48,0xff,0xc9                       # dec rcx
    jne .LsingleAlpha
.Lopaque:
    .byte 0xc3                                 # ret
.Ltransparent:
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax,1
    .byte 0xc3                                 # ret
    # R11 bits select horizontal and vertical reflection. A half turn sets both.
    # Copies and crops share the same bounds checks and never write to the input.

# ximg_clone(src)
    .def ximg_clone; .scl 2; .type 32; .endef
    .globl ximg_clone
    .p2align 2
ximg_clone:
    .byte 0x45,0x31,0xdb                       # xor r11d,r11d
    jmp .Lwhole

# xedit_flip_h(src)
    .def xedit_flip_h; .scl 2; .type 32; .endef
    .globl xedit_flip_h
    .p2align 2
xedit_flip_h:
    .byte 0x41,0xbb,0x01,0x00,0x00,0x00        # mov r11d,1
    jmp .Lwhole

# xedit_flip_v(src)
    .def xedit_flip_v; .scl 2; .type 32; .endef
    .globl xedit_flip_v
    .p2align 2
xedit_flip_v:
    .byte 0x41,0xbb,0x02,0x00,0x00,0x00        # mov r11d,2
.Lwhole:
    .byte 0x31,0xd2                            # xor edx,edx
    .byte 0x45,0x31,0xc0                       # xor r8d,r8d
    .byte 0x41,0xb9,0xff,0xff,0xff,0x7f        # mov r9d,0x7fffffff
    .byte 0x45,0x89,0xca                       # mov r10d,r9d
    jmp .Lrows

# xedit_crop(src, x, y, w, h)
    .def xedit_crop; .scl 2; .type 32; .endef
    .globl xedit_crop
    .p2align 2
xedit_crop:
    .byte 0x44,0x8b,0x54,0x24,0x28             # mov r10d,[rsp+40]
    .byte 0x45,0x31,0xdb                       # xor r11d,r11d
.Lrows:
    .seh_proc .Lrows
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x31,0xdb                            # xor ebx,ebx
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .LrowsDone
    .byte 0x48,0x8b,0x71,0x10                  # mov rsi,[rcx+16]
    .byte 0x48,0x85,0xf6                       # test rsi,rsi
    je .LrowsDone
    .byte 0x44,0x8b,0x21                       # mov r12d,[rcx]
    .byte 0x44,0x8b,0x71,0x04                  # mov r14d,[rcx+4]
    .byte 0x45,0x85,0xe4                       # test r12d,r12d
    jle .LrowsDone
    .byte 0x45,0x85,0xf6                       # test r14d,r14d
    jle .LrowsDone
    .byte 0x44,0x8b,0x69,0x08                  # mov r13d,[rcx+8]
    .byte 0x45,0x89,0xdf                       # mov r15d,r11d
    # Clamp the origin to valid pixels, then limit the extents to what remains.
    .byte 0x31,0xc0                            # xor eax,eax
    .byte 0x85,0xd2                            # test edx,edx
    .byte 0x0f,0x4c,0xd0                       # cmovl edx,eax
    .byte 0x45,0x85,0xc0                       # test r8d,r8d
    .byte 0x44,0x0f,0x4c,0xc0                  # cmovl r8d,eax
    .byte 0x41,0x8d,0x44,0x24,0xff             # lea eax,[r12-1]
    .byte 0x39,0xc2                            # cmp edx,eax
    .byte 0x0f,0x4f,0xd0                       # cmovg edx,eax
    .byte 0x41,0x8d,0x46,0xff                  # lea eax,[r14-1]
    .byte 0x41,0x39,0xc0                       # cmp r8d,eax
    .byte 0x44,0x0f,0x4f,0xc0                  # cmovg r8d,eax
    .byte 0x41,0x29,0xd4                       # sub r12d,edx
    .byte 0x45,0x29,0xc6                       # sub r14d,r8d
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax,1
    .byte 0x41,0x39,0xc1                       # cmp r9d,eax
    .byte 0x44,0x0f,0x4c,0xc8                  # cmovl r9d,eax
    .byte 0x41,0x39,0xc2                       # cmp r10d,eax
    .byte 0x44,0x0f,0x4c,0xd0                  # cmovl r10d,eax
    .byte 0x45,0x39,0xcc                       # cmp r12d,r9d
    .byte 0x45,0x0f,0x4f,0xe1                  # cmovg r12d,r9d
    .byte 0x45,0x39,0xd6                       # cmp r14d,r10d
    .byte 0x45,0x0f,0x4f,0xf2                  # cmovg r14d,r10d
    .byte 0x48,0x8d,0x34,0x96                  # lea rsi,[rsi+rdx*4]
    .byte 0x4d,0x0f,0xaf,0xc5                  # imul r8,r13
    .byte 0x4c,0x01,0xc6                       # add rsi,r8
    .byte 0x44,0x89,0xe1                       # mov ecx,r12d
    .byte 0x44,0x89,0xf2                       # mov edx,r14d
    .byte 0xe8 ; .long ximg_create_uninit-.-4  # call ximg_create_uninit
    .byte 0x48,0x85,0xc0                       # test rax,rax
    je .LrowsDone
    .byte 0x48,0x89,0xc3                       # mov rbx,rax
    .byte 0x48,0x8b,0x78,0x10                  # mov rdi,[rax+16]
    .byte 0x49,0xc1,0xe4,0x02                  # shl r12,2
    .byte 0x41,0xf6,0xc7,0x02                  # test r15b,2
    je .Lforward
    .byte 0x41,0x8d,0x46,0xff                  # lea eax,[r14-1]
    .byte 0x49,0x0f,0xaf,0xc5                  # imul rax,r13
    .byte 0x48,0x01,0xc6                       # add rsi,rax
    .byte 0x49,0xf7,0xdd                       # neg r13
.Lforward:
    .byte 0x41,0xf6,0xc7,0x01                  # test r15b,1
    jne .LreverseRow
    .byte 0x4d,0x29,0xe5                       # sub r13,r12
    jne .LcopyRow
    .byte 0x4c,0x89,0xe1                       # mov rcx,r12
    .byte 0x49,0x0f,0xaf,0xce                  # imul rcx,r14
    .byte 0xf3,0xa4                            # rep movsb
    jmp .LrowsDone
.LcopyRow:
    .byte 0x4c,0x89,0xe1                       # mov rcx,r12
    .byte 0xf3,0xa4                            # rep movsb
    .byte 0x4c,0x01,0xee                       # add rsi,r13
    .byte 0x41,0xff,0xce                       # dec r14d
    jne .LcopyRow
    jmp .LrowsDone
.LreverseRow:
    .byte 0x48,0x89,0xf1                       # mov rcx,rsi
    .byte 0x4c,0x89,0xe2                       # mov rdx,r12
    .byte 0x48,0x83,0xfa,0x10                  # cmp rdx,16
    jb .LreverseTail
.LreverseQuad:
    .byte 0xf3,0x0f,0x6f,0x01                  # movdqu xmm0,[rcx]
    .byte 0x66,0x0f,0x70,0xc0,0x1b             # pshufd xmm0,xmm0,0x1b
    .byte 0x48,0x83,0xea,0x10                  # sub rdx,16
    .byte 0xf3,0x0f,0x7f,0x04,0x17             # movdqu [rdi+rdx],xmm0
    .byte 0x48,0x83,0xc1,0x10                  # add rcx,16
    .byte 0x48,0x83,0xfa,0x10                  # cmp rdx,16
    jae .LreverseQuad
    .byte 0x48,0x85,0xd2                       # test rdx,rdx
    je .LreverseNext
.LreverseTail:
    .byte 0x8b,0x01                            # mov eax,[rcx]
    .byte 0x48,0x83,0xea,0x04                  # sub rdx,4
    .byte 0x89,0x04,0x17                       # mov [rdi+rdx],eax
    .byte 0x48,0x83,0xc1,0x04                  # add rcx,4
    .byte 0x48,0x85,0xd2                       # test rdx,rdx
    jne .LreverseTail
.LreverseNext:
    .byte 0x4c,0x01,0xe7                       # add rdi,r12
    .byte 0x4c,0x01,0xee                       # add rsi,r13
    .byte 0x41,0xff,0xce                       # dec r14d
    jne .LreverseRow
.LrowsDone:
    .byte 0x48,0x89,0xd8                       # mov rax,rbx
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x41,0x5f                            # pop r15
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5c                            # pop r12
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
    # Normalize signed quarter turns with the low two bits. Transpose four rows
    # at a time. Clockwise reverses the input row stride and counterclockwise
    # reverses the output stride. Both directions share the same 4 by 4 kernel.

# xedit_rotate90(src, clockwise_steps)
    .def xedit_rotate90; .scl 2; .type 32; .endef
    .globl xedit_rotate90
    .p2align 2
xedit_rotate90:
    .byte 0x83,0xe2,0x03                       # and edx,3
    .byte 0x0f,0x84 ; .long ximg_clone-.-4     # jz ximg_clone
    .byte 0x83,0xfa,0x02                       # cmp edx,2
    jne .Lquarter
    .byte 0x41,0xbb,0x03,0x00,0x00,0x00        # mov r11d,3
    jmp .Lwhole
.Lquarter:
    .seh_proc .Lquarter
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x31,0xdb                            # xor ebx,ebx
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .Lturned
    .byte 0x48,0x8b,0x71,0x10                  # mov rsi,[rcx+16]
    .byte 0x48,0x85,0xf6                       # test rsi,rsi
    je .Lturned
    .byte 0x44,0x8b,0x61,0x08                  # mov r12d,[rcx+8]
    .byte 0x44,0x8b,0x31                       # mov r14d,[rcx]
    .byte 0x44,0x8b,0x79,0x04                  # mov r15d,[rcx+4]
    .byte 0x89,0xd7                            # mov edi,edx
    .byte 0x44,0x89,0xf9                       # mov ecx,r15d
    .byte 0x44,0x89,0xf2                       # mov edx,r14d
    .byte 0xe8 ; .long ximg_create_uninit-.-4  # call ximg_create_uninit
    .byte 0x48,0x85,0xc0                       # test rax,rax
    je .Lturned
    .byte 0x48,0x89,0xc3                       # mov rbx,rax
    .byte 0x44,0x8b,0x68,0x08                  # mov r13d,[rax+8]
    .byte 0x48,0x8b,0x40,0x10                  # mov rax,[rax+16]
    .byte 0x83,0xff,0x01                       # cmp edi,1
    .byte 0x48,0x89,0xc7                       # mov rdi,rax
    jne .Lcounterclockwise
    .byte 0x41,0x8d,0x47,0xff                  # lea eax,[r15-1]
    .byte 0x49,0x0f,0xaf,0xc4                  # imul rax,r12
    .byte 0x48,0x01,0xc6                       # add rsi,rax
    .byte 0x49,0xf7,0xdc                       # neg r12
    jmp .Ltranspose
.Lcounterclockwise:
    .byte 0x41,0x8d,0x46,0xff                  # lea eax,[r14-1]
    .byte 0x49,0x0f,0xaf,0xc5                  # imul rax,r13
    .byte 0x48,0x01,0xc7                       # add rdi,rax
    .byte 0x49,0xf7,0xdd                       # neg r13
.Ltranspose:
    .byte 0x4f,0x8d,0x0c,0x64                  # lea r9,[r12+r12*2]
    .byte 0x4f,0x8d,0x54,0x6d,0x00             # lea r10,[r13+r13*2]
    .byte 0x41,0x83,0xff,0x04                  # cmp r15d,4
    jb .LlastRows
.Lband:
    .byte 0x48,0x89,0xf1                       # mov rcx,rsi
    .byte 0x48,0x89,0xfa                       # mov rdx,rdi
    .byte 0x45,0x89,0xf0                       # mov r8d,r14d
    .byte 0x41,0x83,0xf8,0x04                  # cmp r8d,4
    jb .LlastColumns
.Ltile:
    .byte 0xf3,0x0f,0x6f,0x01                  # movdqu xmm0,[rcx]
    .byte 0xf3,0x42,0x0f,0x6f,0x0c,0x21        # movdqu xmm1,[rcx+r12]
    .byte 0xf3,0x42,0x0f,0x6f,0x14,0x61        # movdqu xmm2,[rcx+r12*2]
    .byte 0xf3,0x42,0x0f,0x6f,0x1c,0x09        # movdqu xmm3,[rcx+r9]
    .byte 0x66,0x0f,0x6f,0xe0                  # movdqa xmm4,xmm0
    .byte 0x66,0x0f,0x6f,0xea                  # movdqa xmm5,xmm2
    .byte 0x66,0x0f,0x62,0xc1                  # punpckldq xmm0,xmm1
    .byte 0x66,0x0f,0x6a,0xe1                  # punpckhdq xmm4,xmm1
    .byte 0x66,0x0f,0x62,0xd3                  # punpckldq xmm2,xmm3
    .byte 0x66,0x0f,0x6a,0xeb                  # punpckhdq xmm5,xmm3
    .byte 0x66,0x0f,0x6f,0xc8                  # movdqa xmm1,xmm0
    .byte 0x66,0x0f,0x6f,0xdc                  # movdqa xmm3,xmm4
    .byte 0x66,0x0f,0x6c,0xc2                  # punpcklqdq xmm0,xmm2
    .byte 0x66,0x0f,0x6d,0xca                  # punpckhqdq xmm1,xmm2
    .byte 0x66,0x0f,0x6c,0xe5                  # punpcklqdq xmm4,xmm5
    .byte 0x66,0x0f,0x6d,0xdd                  # punpckhqdq xmm3,xmm5
    .byte 0xf3,0x0f,0x7f,0x02                  # movdqu [rdx],xmm0
    .byte 0xf3,0x42,0x0f,0x7f,0x0c,0x2a        # movdqu [rdx+r13],xmm1
    .byte 0xf3,0x42,0x0f,0x7f,0x24,0x6a        # movdqu [rdx+r13*2],xmm4
    .byte 0xf3,0x42,0x0f,0x7f,0x1c,0x12        # movdqu [rdx+r10],xmm3
    .byte 0x48,0x83,0xc1,0x10                  # add rcx,16
    .byte 0x4a,0x8d,0x14,0xaa                  # lea rdx,[rdx+r13*4]
    .byte 0x41,0x83,0xe8,0x04                  # sub r8d,4
    .byte 0x41,0x83,0xf8,0x04                  # cmp r8d,4
    jae .Ltile
    .byte 0x45,0x85,0xc0                       # test r8d,r8d
    je .LbandDone
.LlastColumns:
    .byte 0x8b,0x01                            # mov eax,[rcx]
    .byte 0x89,0x02                            # mov [rdx],eax
    .byte 0x42,0x8b,0x04,0x21                  # mov eax,[rcx+r12]
    .byte 0x89,0x42,0x04                       # mov [rdx+4],eax
    .byte 0x42,0x8b,0x04,0x61                  # mov eax,[rcx+r12*2]
    .byte 0x89,0x42,0x08                       # mov [rdx+8],eax
    .byte 0x42,0x8b,0x04,0x09                  # mov eax,[rcx+r9]
    .byte 0x89,0x42,0x0c                       # mov [rdx+12],eax
    .byte 0x48,0x83,0xc1,0x04                  # add rcx,4
    .byte 0x4c,0x01,0xea                       # add rdx,r13
    .byte 0x41,0xff,0xc8                       # dec r8d
    jne .LlastColumns
.LbandDone:
    .byte 0x4a,0x8d,0x34,0xa6                  # lea rsi,[rsi+r12*4]
    .byte 0x48,0x83,0xc7,0x10                  # add rdi,16
    .byte 0x41,0x83,0xef,0x04                  # sub r15d,4
    .byte 0x41,0x83,0xff,0x04                  # cmp r15d,4
    jae .Lband
    .byte 0x45,0x85,0xff                       # test r15d,r15d
    je .Lturned
.LlastRows:
    .byte 0x48,0x89,0xf1                       # mov rcx,rsi
    .byte 0x48,0x89,0xfa                       # mov rdx,rdi
    .byte 0x45,0x89,0xf0                       # mov r8d,r14d
.LlastPixel:
    .byte 0x8b,0x01                            # mov eax,[rcx]
    .byte 0x89,0x02                            # mov [rdx],eax
    .byte 0x48,0x83,0xc1,0x04                  # add rcx,4
    .byte 0x4c,0x01,0xea                       # add rdx,r13
    .byte 0x41,0xff,0xc8                       # dec r8d
    jne .LlastPixel
    .byte 0x4c,0x01,0xe6                       # add rsi,r12
    .byte 0x48,0x83,0xc7,0x04                  # add rdi,4
    .byte 0x41,0xff,0xcf                       # dec r15d
    jne .LlastRows
.Lturned:
    .byte 0x48,0x89,0xd8                       # mov rax,rbx
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x41,0x5f                            # pop r15
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5c                            # pop r12
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
