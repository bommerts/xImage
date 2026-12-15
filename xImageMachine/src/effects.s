# xImageMachine | Windows x64
# SSE2 color effects, nearest-neighbor resampling and the RGB histogram.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .file "effects.s"
    .text
    # Center-aligned nearest-neighbor sampling. Keep the horizontal position as
    # quotient plus remainder over twice the output width. There is no division
    # in the pixel loop and no cumulative floating-point drift.

# machine_nearest(source, width, height)
    .def machine_nearest; .scl 2; .type 32; .endef
    .globl machine_nearest
    .p2align 2
machine_nearest:
    .seh_proc machine_nearest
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
    .byte 0x48,0x83,0xec,0x30                  # sub rsp, 48
    .seh_stackalloc 48
    .seh_endprologue
    .byte 0x31,0xdb                            # xor ebx,ebx
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .LresizeDone
    .byte 0x48,0x83,0x79,0x10,0x00             # cmp qword ptr [rcx+16],0
    je .LresizeDone
    .byte 0x83,0x39,0x00                       # cmp dword ptr [rcx],0
    jle .LresizeDone
    .byte 0x83,0x79,0x04,0x00                  # cmp dword ptr [rcx+4],0
    jle .LresizeDone
    .byte 0x48,0x89,0xce                       # mov rsi,rcx
    .byte 0x41,0x89,0xd4                       # mov r12d,edx
    .byte 0x45,0x89,0xc5                       # mov r13d,r8d
    .byte 0x89,0xd1                            # mov ecx,edx
    .byte 0x44,0x89,0xc2                       # mov edx,r8d
    .byte 0xe8 ; .long ximg_create_uninit-.-4  # call ximg_create_uninit
    .byte 0x48,0x85,0xc0                       # test rax,rax
    je .LresizeDone
    .byte 0x48,0x89,0xc3                       # mov rbx,rax
    .byte 0x48,0x8b,0x78,0x10                  # mov rdi,[rax+16]
    .byte 0x8b,0x06                            # mov eax,[rsi]
    .byte 0x31,0xd2                            # xor edx,edx
    .byte 0x41,0xf7,0xf4                       # div r12d
    .byte 0x41,0x89,0xc6                       # mov r14d,eax
    .byte 0x44,0x8d,0x3c,0x12                  # lea r15d,[rdx+rdx]
    .byte 0xd1,0xe8                            # shr eax,1
    .byte 0x89,0x44,0x24,0x20                  # mov [rsp+32],eax
    jae .LevenStep
    .byte 0x44,0x01,0xe2                       # add edx,r12d
.LevenStep:
    .byte 0x89,0x54,0x24,0x24                  # mov [rsp+36],edx
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp+40],0
    .byte 0x47,0x8d,0x14,0x24                  # lea r10d,[r12+r12]
.LsampleRow:
    .byte 0x8b,0x44,0x24,0x28                  # mov eax,[rsp+40]
    .byte 0x48,0x8d,0x04,0x45,0x01,0x00,0x00,0x00 # lea rax,[rax*2+1]
    .byte 0x8b,0x4e,0x04                       # mov ecx,[rsi+4]
    .byte 0x48,0x0f,0xaf,0xc1                  # imul rax,rcx
    .byte 0x31,0xd2                            # xor edx,edx
    .byte 0x4b,0x8d,0x4c,0x2d,0x00             # lea rcx,[r13+r13]
    .byte 0x48,0xf7,0xf1                       # div rcx
    .byte 0x8b,0x4e,0x08                       # mov ecx,[rsi+8]
    .byte 0x48,0x0f,0xaf,0xc1                  # imul rax,rcx
    .byte 0x48,0x03,0x46,0x10                  # add rax,[rsi+16]
    .byte 0x44,0x8b,0x44,0x24,0x20             # mov r8d,[rsp+32]
    .byte 0x44,0x8b,0x4c,0x24,0x24             # mov r9d,[rsp+36]
    .byte 0x45,0x89,0xe3                       # mov r11d,r12d
.Lsample:
    .byte 0x42,0x8b,0x0c,0x80                  # mov ecx,[rax+r8*4]
    .byte 0x89,0x0f                            # mov [rdi],ecx
    .byte 0x48,0x83,0xc7,0x04                  # add rdi,4
    .byte 0x45,0x01,0xf0                       # add r8d,r14d
    .byte 0x45,0x01,0xf9                       # add r9d,r15d
    .byte 0x44,0x89,0xca                       # mov edx,r9d
    .byte 0x44,0x29,0xd2                       # sub edx,r10d
    .byte 0x44,0x0f,0x43,0xca                  # cmovae r9d,edx
    .byte 0x41,0x83,0xd8,0xff                  # sbb r8d,-1
    .byte 0x41,0xff,0xcb                       # dec r11d
    jne .Lsample
    .byte 0xff,0x44,0x24,0x28                  # inc dword ptr [rsp+40]
    .byte 0x44,0x39,0x6c,0x24,0x28             # cmp [rsp+40],r13d
    jb .LsampleRow
.LresizeDone:
    .byte 0x48,0x89,0xd8                       # mov rax,rbx
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x41,0x5f                            # pop r15
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5c                            # pop r12
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
    # Each effect returns its own image. Preserve all alpha bytes, including
    # those of completely transparent pixels with nonzero color channels.

# xedit_color_effect(src, fx)
    .def xedit_color_effect; .scl 2; .type 32; .endef
    .globl xedit_color_effect
    .p2align 2
xedit_color_effect:
    .seh_proc xedit_color_effect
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
    .byte 0x48,0x81,0xec,0x30,0x03,0x00,0x00   # sub rsp, 816
    .seh_stackalloc 816
    .seh_endprologue
    .byte 0x89,0xd7                            # mov edi,edx
    .byte 0xe8 ; .long ximg_clone-.-4          # call ximg_clone
    .byte 0x48,0x89,0xc3                       # mov rbx,rax
    .byte 0x48,0x85,0xc0                       # test rax,rax
    je .Lfinished
    .byte 0x48,0x8b,0x70,0x10                  # mov rsi,[rax+16]
    .byte 0x44,0x8b,0x20                       # mov r12d,[rax]
    .byte 0x8b,0x48,0x04                       # mov ecx,[rax+4]
    .byte 0x4c,0x0f,0xaf,0xe1                  # imul r12,rcx
    .byte 0x83,0xff,0x02                       # cmp edi,2
    jb .Lmatrix
    je .Linvert
    .byte 0x83,0xff,0x04                       # cmp edi,4
    jbe .Lrange
    jmp .Lfinished
.Linvert:
    .byte 0x66,0x0f,0x76,0xc9                  # pcmpeqd xmm1,xmm1
    .byte 0x66,0x0f,0x72,0xd1,0x08             # psrld xmm1,8
    .byte 0x49,0x83,0xfc,0x04                  # cmp r12,4
    jb .LinvertTail
.LinvertFour:
    .byte 0xf3,0x0f,0x6f,0x06                  # movdqu xmm0,[rsi]
    .byte 0x66,0x0f,0xef,0xc1                  # pxor xmm0,xmm1
    .byte 0xf3,0x0f,0x7f,0x06                  # movdqu [rsi],xmm0
    .byte 0x48,0x83,0xc6,0x10                  # add rsi,16
    .byte 0x49,0x83,0xec,0x04                  # sub r12,4
    .byte 0x49,0x83,0xfc,0x04                  # cmp r12,4
    jae .LinvertFour
    .byte 0x4d,0x85,0xe4                       # test r12,r12
    je .Lfinished
.LinvertTail:
    .byte 0x81,0x36,0xff,0xff,0xff,0x00        # xor dword ptr [rsi],0x00ffffff
    .byte 0x48,0x83,0xc6,0x04                  # add rsi,4
    .byte 0x49,0xff,0xcc                       # dec r12
    jne .LinvertTail
    jmp .Lfinished
    # Calculate blue and green in parallel. Red occupies the low lane of xmm3.
    # Round by adding one half before truncation, then saturate to a byte.
.Lmatrix:
    .byte 0x4c,0x8d,0x1d ; .long .Lgray-.-4    # lea r11,[rip+.Lgray]
    .byte 0x4c,0x8d,0x15 ; .long .Lsepia-.-4   # lea r10,[rip+.Lsepia]
    .byte 0x85,0xff                            # test edi,edi
    .byte 0x4d,0x0f,0x45,0xda                  # cmovnz r11,r10
    .byte 0x66,0x0f,0x28,0x2d ; .long .Lhalf-.-4 # movapd xmm5,[rip+.Lhalf]
.Lshade:
    .byte 0x0f,0xb6,0x46,0x02                  # movzx eax,byte ptr [rsi+2]
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0,eax
    .byte 0x66,0x0f,0x14,0xc0                  # unpcklpd xmm0,xmm0
    .byte 0x66,0x0f,0x28,0xd8                  # movapd xmm3,xmm0
    .byte 0x66,0x41,0x0f,0x59,0x03             # mulpd xmm0,[r11]
    .byte 0xf2,0x41,0x0f,0x59,0x5b,0x30        # mulsd xmm3,[r11+48]
    .byte 0x0f,0xb6,0x46,0x01                  # movzx eax,byte ptr [rsi+1]
    .byte 0xf2,0x0f,0x2a,0xc8                  # cvtsi2sd xmm1,eax
    .byte 0x66,0x0f,0x14,0xc9                  # unpcklpd xmm1,xmm1
    .byte 0x66,0x0f,0x28,0xe1                  # movapd xmm4,xmm1
    .byte 0x66,0x41,0x0f,0x59,0x4b,0x10        # mulpd xmm1,[r11+16]
    .byte 0xf2,0x41,0x0f,0x59,0x63,0x38        # mulsd xmm4,[r11+56]
    .byte 0x66,0x0f,0x58,0xc1                  # addpd xmm0,xmm1
    .byte 0xf2,0x0f,0x58,0xdc                  # addsd xmm3,xmm4
    .byte 0x0f,0xb6,0x06                       # movzx eax,byte ptr [rsi]
    .byte 0xf2,0x0f,0x2a,0xd0                  # cvtsi2sd xmm2,eax
    .byte 0x66,0x0f,0x14,0xd2                  # unpcklpd xmm2,xmm2
    .byte 0x66,0x0f,0x28,0xe2                  # movapd xmm4,xmm2
    .byte 0x66,0x41,0x0f,0x59,0x53,0x20        # mulpd xmm2,[r11+32]
    .byte 0xf2,0x41,0x0f,0x59,0x63,0x40        # mulsd xmm4,[r11+64]
    .byte 0x66,0x0f,0x58,0xc2                  # addpd xmm0,xmm2
    .byte 0xf2,0x0f,0x58,0xdc                  # addsd xmm3,xmm4
    .byte 0x66,0x0f,0x58,0xc5                  # addpd xmm0,xmm5
    .byte 0xf2,0x0f,0x58,0xdd                  # addsd xmm3,xmm5
    .byte 0x66,0x0f,0xe6,0xc0                  # cvttpd2dq xmm0,xmm0
    .byte 0xf2,0x0f,0x2c,0xc3                  # cvttsd2si eax,xmm3
    .byte 0x66,0x0f,0x6b,0xc0                  # packssdw xmm0,xmm0
    .byte 0x66,0x0f,0x67,0xc0                  # packuswb xmm0,xmm0
    .byte 0x66,0x0f,0x7e,0xc2                  # movd edx,xmm0
    .byte 0x66,0x89,0x16                       # mov [rsi],dx
    .byte 0xb9,0xff,0x00,0x00,0x00             # mov ecx,255
    .byte 0x39,0xc8                            # cmp eax,ecx
    .byte 0x0f,0x47,0xc1                       # cmova eax,ecx
    .byte 0x88,0x46,0x02                       # mov [rsi+2],al
    .byte 0x48,0x83,0xc6,0x04                  # add rsi,4
    .byte 0x49,0xff,0xcc                       # dec r12
    jne .Lshade
    jmp .Lfinished
    # Find the extrema of four pixels per load. Reduce each channel separately
    # before processing a short tail so that unused SIMD lanes cannot add zeros.
.Lrange:
    .byte 0x49,0x89,0xf0                       # mov r8,rsi
    .byte 0x4c,0x89,0xe1                       # mov rcx,r12
    .byte 0x66,0x0f,0x74,0xc0                  # pcmpeqb xmm0,xmm0
    .byte 0x66,0x0f,0xef,0xc9                  # pxor xmm1,xmm1
    .byte 0x48,0x83,0xf9,0x04                  # cmp rcx,4
    jb .LrangeTail
.Lminmax:
    .byte 0xf3,0x41,0x0f,0x6f,0x10             # movdqu xmm2,[r8]
    .byte 0x66,0x0f,0xda,0xc2                  # pminub xmm0,xmm2
    .byte 0x66,0x0f,0xde,0xca                  # pmaxub xmm1,xmm2
    .byte 0x49,0x83,0xc0,0x10                  # add r8,16
    .byte 0x48,0x83,0xe9,0x04                  # sub rcx,4
    .byte 0x48,0x83,0xf9,0x04                  # cmp rcx,4
    jae .Lminmax
    .byte 0x66,0x0f,0x70,0xd0,0x4e             # pshufd xmm2,xmm0,0x4e
    .byte 0x66,0x0f,0x70,0xd9,0x4e             # pshufd xmm3,xmm1,0x4e
    .byte 0x66,0x0f,0xda,0xc2                  # pminub xmm0,xmm2
    .byte 0x66,0x0f,0xde,0xcb                  # pmaxub xmm1,xmm3
    .byte 0x66,0x0f,0x70,0xd0,0xb1             # pshufd xmm2,xmm0,0xb1
    .byte 0x66,0x0f,0x70,0xd9,0xb1             # pshufd xmm3,xmm1,0xb1
    .byte 0x66,0x0f,0xda,0xc2                  # pminub xmm0,xmm2
    .byte 0x66,0x0f,0xde,0xcb                  # pmaxub xmm1,xmm3
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .Lextrema
.LrangeTail:
    .byte 0x66,0x41,0x0f,0x6e,0x10             # movd xmm2,[r8]
    .byte 0x66,0x0f,0xda,0xc2                  # pminub xmm0,xmm2
    .byte 0x66,0x0f,0xde,0xca                  # pmaxub xmm1,xmm2
    .byte 0x49,0x83,0xc0,0x04                  # add r8,4
    .byte 0x48,0xff,0xc9                       # dec rcx
    jne .LrangeTail
.Lextrema:
    .byte 0x66,0x0f,0x7e,0x44,0x24,0x20        # movd [rsp+32],xmm0
    .byte 0x66,0x0f,0x7e,0x4c,0x24,0x24        # movd [rsp+36],xmm1
    .byte 0x83,0xff,0x04                       # cmp edi,4
    jne .Ltables
    # Auto contrast uses a common range for blue, green and red.
    .byte 0x0f,0xb6,0x4c,0x24,0x20             # movzx ecx,byte ptr [rsp+32]
    .byte 0x0f,0xb6,0x54,0x24,0x21             # movzx edx,byte ptr [rsp+33]
    .byte 0x39,0xd1                            # cmp ecx,edx
    .byte 0x0f,0x47,0xca                       # cmova ecx,edx
    .byte 0x0f,0xb6,0x54,0x24,0x22             # movzx edx,byte ptr [rsp+34]
    .byte 0x39,0xd1                            # cmp ecx,edx
    .byte 0x0f,0x47,0xca                       # cmova ecx,edx
    .byte 0x69,0xc9,0x01,0x01,0x01,0x00        # imul ecx,ecx,0x010101
    .byte 0x89,0x4c,0x24,0x20                  # mov [rsp+32],ecx
    .byte 0x0f,0xb6,0x4c,0x24,0x24             # movzx ecx,byte ptr [rsp+36]
    .byte 0x0f,0xb6,0x54,0x24,0x25             # movzx edx,byte ptr [rsp+37]
    .byte 0x39,0xd1                            # cmp ecx,edx
    .byte 0x0f,0x42,0xca                       # cmovb ecx,edx
    .byte 0x0f,0xb6,0x54,0x24,0x26             # movzx edx,byte ptr [rsp+38]
    .byte 0x39,0xd1                            # cmp ecx,edx
    .byte 0x0f,0x42,0xca                       # cmovb ecx,edx
    .byte 0x69,0xc9,0x01,0x01,0x01,0x00        # imul ecx,ecx,0x010101
    .byte 0x89,0x4c,0x24,0x24                  # mov [rsp+36],ecx
.Ltables:
    # Three fixed 256-byte tables. Populate only values in the observed range.
    .byte 0x45,0x31,0xed                       # xor r13d,r13d
    .byte 0x4c,0x8d,0x44,0x24,0x30             # lea r8,[rsp+48]
.Lchannel:
    .byte 0x46,0x0f,0xb6,0x4c,0x2c,0x20        # movzx r9d,byte ptr [rsp+r13+32]
    .byte 0x46,0x0f,0xb6,0x54,0x2c,0x24        # movzx r10d,byte ptr [rsp+r13+36]
    .byte 0x45,0x29,0xca                       # sub r10d,r9d
    jne .Lramp
    .byte 0x47,0x88,0x0c,0x08                  # mov [r8+r9],r9b
    jmp .LnextChannel
.Lramp:
    .byte 0x45,0x89,0xd3                       # mov r11d,r10d
    .byte 0x41,0xd1,0xeb                       # shr r11d,1
    .byte 0x31,0xc9                            # xor ecx,ecx
.Lentry:
    .byte 0x44,0x89,0xd8                       # mov eax,r11d
    .byte 0x31,0xd2                            # xor edx,edx
    .byte 0x41,0xf7,0xf2                       # div r10d
    .byte 0x43,0x88,0x04,0x08                  # mov [r8+r9],al
    .byte 0x41,0xff,0xc1                       # inc r9d
    .byte 0x41,0x81,0xc3,0xff,0x00,0x00,0x00   # add r11d,255
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x44,0x39,0xd1                       # cmp ecx,r10d
    jbe .Lentry
.LnextChannel:
    .byte 0x49,0x81,0xc0,0x00,0x01,0x00,0x00   # add r8,256
    .byte 0x41,0xff,0xc5                       # inc r13d
    .byte 0x41,0x83,0xfd,0x03                  # cmp r13d,3
    jb .Lchannel
.Lmap:
    .byte 0x0f,0xb6,0x06                       # movzx eax,byte ptr [rsi]
    .byte 0x0f,0xb6,0x56,0x01                  # movzx edx,byte ptr [rsi+1]
    .byte 0x0f,0xb6,0x4e,0x02                  # movzx ecx,byte ptr [rsi+2]
    .byte 0x8a,0x44,0x04,0x30                  # mov al,[rsp+rax+48]
    .byte 0x8a,0x94,0x14,0x30,0x01,0x00,0x00   # mov dl,[rsp+rdx+304]
    .byte 0x8a,0x8c,0x0c,0x30,0x02,0x00,0x00   # mov cl,[rsp+rcx+560]
    .byte 0x88,0x06                            # mov [rsi],al
    .byte 0x88,0x56,0x01                       # mov [rsi+1],dl
    .byte 0x88,0x4e,0x02                       # mov [rsi+2],cl
    .byte 0x48,0x83,0xc6,0x04                  # add rsi,4
    .byte 0x49,0xff,0xcc                       # dec r12
    jne .Lmap
.Lfinished:
    .byte 0x48,0x89,0xd8                       # mov rax,rbx
    .byte 0x48,0x81,0xc4,0x30,0x03,0x00,0x00   # add rsp, 816
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5c                            # pop r12
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
    # Red, green, blue and luminance each have 256 four-byte bins. The bitset
    # has one bit per possible RGB value. BTS returns the previous bit in CF,
    # so SBB increments the unique count only when the color was new.

# xedit_compute_histogram(img, out_hist)
    .def xedit_compute_histogram; .scl 2; .type 32; .endef
    .globl xedit_compute_histogram
    .p2align 2
xedit_compute_histogram:
    .seh_proc xedit_compute_histogram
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
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x89,0xd3                       # mov rbx,rdx
    .byte 0x48,0x85,0xdb                       # test rbx,rbx
    je .LhistDone
    .byte 0x48,0x89,0xce                       # mov rsi,rcx
    .byte 0x48,0x89,0xd1                       # mov rcx,rdx
    .byte 0x31,0xd2                            # xor edx,edx
    .byte 0x41,0xb8,0x18,0x10,0x00,0x00        # mov r8d,4120
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x85,0xf6                       # test rsi,rsi
    je .LhistDone
    .byte 0x48,0x8b,0x7e,0x10                  # mov rdi,[rsi+16]
    .byte 0x48,0x85,0xff                       # test rdi,rdi
    je .LhistDone
    .byte 0x44,0x8b,0x26                       # mov r12d,[rsi]
    .byte 0x8b,0x46,0x04                       # mov eax,[rsi+4]
    .byte 0x45,0x85,0xe4                       # test r12d,r12d
    jle .LhistDone
    .byte 0x85,0xc0                            # test eax,eax
    jle .LhistDone
    .byte 0x4c,0x0f,0xaf,0xe0                  # imul r12,rax
    .byte 0x4c,0x89,0xa3,0x08,0x10,0x00,0x00   # mov [rbx+4104],r12
    .byte 0xb9,0x00,0x00,0x20,0x00             # mov ecx,2097152
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx,1
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x89,0xc6                       # mov rsi,rax
    .byte 0x4e,0x8d,0x14,0xa7                  # lea r10,[rdi+r12*4]
    .byte 0x45,0x31,0xdb                       # xor r11d,r11d
    .byte 0x45,0x31,0xed                       # xor r13d,r13d
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d,-1
    .p2align 4
.LhistPixel:
    .byte 0x8b,0x07                            # mov eax,[rdi]
    .byte 0x0f,0xb6,0xd0                       # movzx edx,al
    .byte 0x0f,0xb6,0xcc                       # movzx ecx,ah
    .byte 0x44,0x0f,0xb6,0x47,0x02             # movzx r8d,byte ptr [rdi+2]
    .byte 0x25,0xff,0xff,0xff,0x00             # and eax,0x00ffffff
    .byte 0xff,0x84,0x93,0x00,0x08,0x00,0x00   # inc dword ptr [rbx+rdx*4+2048]
    .byte 0xff,0x84,0x8b,0x00,0x04,0x00,0x00   # inc dword ptr [rbx+rcx*4+1024]
    .byte 0x42,0xff,0x04,0x83                  # inc dword ptr [rbx+r8*4]
    .byte 0x6b,0xd2,0x1d                       # imul edx,edx,29
    .byte 0x69,0xc9,0x96,0x00,0x00,0x00        # imul ecx,ecx,150
    .byte 0x45,0x6b,0xc0,0x4d                  # imul r8d,r8d,77
    .byte 0x8d,0x94,0x0a,0x80,0x00,0x00,0x00   # lea edx,[rdx+rcx+128]
    .byte 0x44,0x01,0xc2                       # add edx,r8d
    .byte 0xc1,0xea,0x08                       # shr edx,8
    .byte 0xff,0x84,0x93,0x00,0x0c,0x00,0x00   # inc dword ptr [rbx+rdx*4+3072]
    .byte 0x49,0x01,0xd5                       # add r13,rdx
    .byte 0x48,0x85,0xf6                       # test rsi,rsi
    je .LskipUnique
    .byte 0x44,0x39,0xc8                       # cmp eax,r9d
    je .LskipUnique
    .byte 0x41,0x89,0xc1                       # mov r9d,eax
    .byte 0x0f,0xab,0x06                       # bts dword ptr [rsi],eax
    .byte 0x41,0x83,0xdb,0xff                  # sbb r11d,-1
.LskipUnique:
    .byte 0x48,0x83,0xc7,0x04                  # add rdi,4
    .byte 0x4c,0x39,0xd7                       # cmp rdi,r10
    jb .LhistPixel
    .byte 0x44,0x89,0x9b,0x04,0x10,0x00,0x00   # mov [rbx+4100],r11d
    .byte 0xf2,0x49,0x0f,0x2a,0xc5             # cvtsi2sd xmm0,r13
    .byte 0xf2,0x49,0x0f,0x2a,0xcc             # cvtsi2sd xmm1,r12
    .byte 0xf2,0x0f,0x5e,0xc1                  # divsd xmm0,xmm1
    .byte 0xf2,0x0f,0x11,0x83,0x10,0x10,0x00,0x00 # movsd [rbx+4112],xmm0
    .byte 0x48,0x89,0xf1                       # mov rcx,rsi
    .byte 0xe8 ; .long free-.-4                # call free
    # Compute the tallest bin after counting so the pixel loop stays short.
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax,1
    .byte 0x31,0xc9                            # xor ecx,ecx
.LhistMax:
    .byte 0x8b,0x14,0x8b                       # mov edx,[rbx+rcx*4]
    .byte 0x39,0xc2                            # cmp edx,eax
    .byte 0x0f,0x4f,0xc2                       # cmovg eax,edx
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x81,0xf9,0x00,0x04,0x00,0x00        # cmp ecx,1024
    jb .LhistMax
    .byte 0x89,0x83,0x00,0x10,0x00,0x00        # mov [rbx+4096],eax
.LhistDone:
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5c                            # pop r12
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
    .section .rdata,"dr"
    .p2align 4
.Lhalf:
    .double 0.5,0.5
.Lgray:
    .double 0.299,0.299
    .double 0.587,0.587
    .double 0.114,0.114
    .double 0.299,0.587,0.114
    .p2align 4
.Lsepia:
    .double 0.272,0.349
    .double 0.534,0.686
    .double 0.131,0.168
    .double 0.393,0.769,0.189
