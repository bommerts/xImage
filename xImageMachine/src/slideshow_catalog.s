# xImageMachine | Windows x64
# Slideshow transitions and per-pixel blending.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "slideshow_catalog.s"

# xslide_get_transition_count
    .def xslide_get_transition_count; .scl 2; .type 32; .endef
    .text
    .globl xslide_get_transition_count
    .p2align 2
xslide_get_transition_count:
    .byte 0xb8,0x9c,0x00,0x00,0x00             # mov eax, 156
    .byte 0xc3                                 # ret

# xslide_get_transition(index)
    .def xslide_get_transition; .scl 2; .type 32; .endef
    .globl xslide_get_transition
    .p2align 2
xslide_get_transition:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x81,0xf9,0x9c,0x00,0x00,0x00        # cmp ecx, 156
    .byte 0x0f,0x42,0xc1                       # cmovb eax, ecx
    .byte 0x48,0x8d,0x04,0x80                  # lea rax, [rax + 4*rax]
    .byte 0x48,0x8d,0x0d ; .long g_transitions-.-4 # lea rcx, [rip + g_transitions]
    .byte 0x48,0x8d,0x04,0xc1                  # lea rax, [rcx + 8*rax]
    .byte 0xc3                                 # ret

# xslide_render(tr, a, b, dst, w, h, t)
    .def xslide_render; .scl 2; .type 32; .endef
    .globl __real@3ff0000000000000

    .section .rdata,"dr",discard,__real@3ff0000000000000
    .p2align 3, 0x0
__real@3ff0000000000000:
    .quad 0x3ff0000000000000              # double 1
    .globl __real@401921fb54442d18

    .section .rdata,"dr",discard,__real@401921fb54442d18
    .p2align 3, 0x0
__real@401921fb54442d18:
    .quad 0x401921fb54442d18              # double 6.2831853071795862
    .globl __real@4076800000000000

    .section .rdata,"dr",discard,__real@4076800000000000
    .p2align 3, 0x0
__real@4076800000000000:
    .quad 0x4076800000000000              # double 360
    .globl __real@3fe0000000000000

    .section .rdata,"dr",discard,__real@3fe0000000000000
    .p2align 3, 0x0
__real@3fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .globl __xmm@7fffffffffffffff7fffffffffffffff

    .section .rdata,"dr",discard,__xmm@7fffffffffffffff7fffffffffffffff
    .p2align 4, 0x0
__xmm@7fffffffffffffff7fffffffffffffff:
    .quad 0x7fffffffffffffff              # double NaN
    .quad 0x7fffffffffffffff              # double NaN
    .globl __xmm@80000000000000008000000000000000

    .section .rdata,"dr",discard,__xmm@80000000000000008000000000000000
    .p2align 4, 0x0
__xmm@80000000000000008000000000000000:
    .quad 0x8000000000000000              # double -0
    .quad 0x8000000000000000              # double -0
    .globl __real@4070000000000000

    .section .rdata,"dr",discard,__real@4070000000000000
    .p2align 3, 0x0
__real@4070000000000000:
    .quad 0x4070000000000000              # double 256
    .globl __real@4008000000000000

    .section .rdata,"dr",discard,__real@4008000000000000
    .p2align 3, 0x0
__real@4008000000000000:
    .quad 0x4008000000000000              # double 3
    .globl __real@bff0000000000000

    .section .rdata,"dr",discard,__real@bff0000000000000
    .p2align 3, 0x0
__real@bff0000000000000:
    .quad 0xbff0000000000000              # double -1
    .globl __real@bfd3333333333333

    .section .rdata,"dr",discard,__real@bfd3333333333333
    .p2align 3, 0x0
__real@bfd3333333333333:
    .quad 0xbfd3333333333333              # double -0.29999999999999999
    .globl __xmm@3ff4cccccccccccd3ff0000000000000

    .section .rdata,"dr",discard,__xmm@3ff4cccccccccccd3ff0000000000000
    .p2align 4, 0x0
__xmm@3ff4cccccccccccd3ff0000000000000:
    .quad 0x3ff0000000000000              # double 1
    .quad 0x3ff4cccccccccccd              # double 1.3
    .globl __xmm@3fe999999999999a3fd3333333333333

    .section .rdata,"dr",discard,__xmm@3fe999999999999a3fd3333333333333
    .p2align 4, 0x0
__xmm@3fe999999999999a3fd3333333333333:
    .quad 0x3fd3333333333333              # double 0.29999999999999999
    .quad 0x3fe999999999999a              # double 0.80000000000000004
    .globl __xmm@40000000000000003fe6666666666666

    .section .rdata,"dr",discard,__xmm@40000000000000003fe6666666666666
    .p2align 4, 0x0
__xmm@40000000000000003fe6666666666666:
    .quad 0x3fe6666666666666              # double 0.69999999999999996
    .quad 0x4000000000000000              # double 2
    .globl __real@3fd0000000000000

    .section .rdata,"dr",discard,__real@3fd0000000000000
    .p2align 3, 0x0
__real@3fd0000000000000:
    .quad 0x3fd0000000000000              # double 0.25
    .globl __xmm@00000000000000004000000000000000

    .section .rdata,"dr",discard,__xmm@00000000000000004000000000000000
    .p2align 4, 0x0
__xmm@00000000000000004000000000000000:
    .quad 0x4000000000000000              # double 2
    .zero 8
    .globl __xmm@00000000000000004530000043300000

    .section .rdata,"dr",discard,__xmm@00000000000000004530000043300000
    .p2align 4, 0x0
__xmm@00000000000000004530000043300000:
    .long 1127219200                      # 0x43300000
    .long 1160773632                      # 0x45300000
    .long 0                               # 0x0
    .long 0                               # 0x0
    .globl __xmm@45300000000000004330000000000000

    .section .rdata,"dr",discard,__xmm@45300000000000004330000000000000
    .p2align 4, 0x0
__xmm@45300000000000004330000000000000:
    .quad 0x4330000000000000              # double 4503599627370496
    .quad 0x4530000000000000              # double 1.9342813113834067E+25
    .globl __real@43e0000000000000

    .section .rdata,"dr",discard,__real@43e0000000000000
    .p2align 3, 0x0
__real@43e0000000000000:
    .quad 0x43e0000000000000              # double 9.2233720368547758E+18
    .globl __xmm@0000000000000000bff0000000000000

    .section .rdata,"dr",discard,__xmm@0000000000000000bff0000000000000
    .p2align 4, 0x0
__xmm@0000000000000000bff0000000000000:
    .quad 0xbff0000000000000              # double -1
    .zero 8
    .globl __real@3f1a36e2eb1c432d

    .section .rdata,"dr",discard,__real@3f1a36e2eb1c432d
    .p2align 3, 0x0
__real@3f1a36e2eb1c432d:
    .quad 0x3f1a36e2eb1c432d              # double 1.0E-4
    .globl __xmm@3fe00000000000003fe0000000000000

    .section .rdata,"dr",discard,__xmm@3fe00000000000003fe0000000000000
    .p2align 4, 0x0
__xmm@3fe00000000000003fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .quad 0x3fe0000000000000              # double 0.5
    .globl __xmm@3ff00000000000003ff0000000000000

    .section .rdata,"dr",discard,__xmm@3ff00000000000003ff0000000000000
    .p2align 4, 0x0
__xmm@3ff00000000000003ff0000000000000:
    .quad 0x3ff0000000000000              # double 1
    .quad 0x3ff0000000000000              # double 1
    .globl __real@3df0000000000000

    .section .rdata,"dr",discard,__real@3df0000000000000
    .p2align 3, 0x0
__real@3df0000000000000:
    .quad 0x3df0000000000000              # double 2.3283064365386963E-10
    .globl __real@3fda827b6fe2e6eb

    .section .rdata,"dr",discard,__real@3fda827b6fe2e6eb
    .p2align 3, 0x0
__real@3fda827b6fe2e6eb:
    .quad 0x3fda827b6fe2e6eb              # double 0.41421400000000003
    .globl __real@3ff6a09edbf8b9bb

    .section .rdata,"dr",discard,__real@3ff6a09edbf8b9bb
    .p2align 3, 0x0
__real@3ff6a09edbf8b9bb:
    .quad 0x3ff6a09edbf8b9bb              # double 1.4142140000000001
    .globl __real@3ffb333333333333

    .section .rdata,"dr",discard,__real@3ffb333333333333
    .p2align 3, 0x0
__real@3ffb333333333333:
    .quad 0x3ffb333333333333              # double 1.7
    .globl __real@400599999999999a

    .section .rdata,"dr",discard,__real@400599999999999a
    .p2align 3, 0x0
__real@400599999999999a:
    .quad 0x400599999999999a              # double 2.7000000000000002
    .globl __real@c018000000000000

    .section .rdata,"dr",discard,__real@c018000000000000
    .p2align 3, 0x0
__real@c018000000000000:
    .quad 0xc018000000000000              # double -6
    .globl __real@401c000000000000

    .section .rdata,"dr",discard,__real@401c000000000000
    .p2align 3, 0x0
__real@401c000000000000:
    .quad 0x401c000000000000              # double 7
    .globl __real@c014000000000000

    .section .rdata,"dr",discard,__real@c014000000000000
    .p2align 3, 0x0
__real@c014000000000000:
    .quad 0xc014000000000000              # double -5
    .globl __real@4018000000000000

    .section .rdata,"dr",discard,__real@4018000000000000
    .p2align 3, 0x0
__real@4018000000000000:
    .quad 0x4018000000000000              # double 6
    .text
    .globl xslide_render
    .p2align 2
xslide_render:
    .seh_proc xslide_render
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
    .byte 0x48,0x81,0xec,0x38,0x04,0x00,0x00   # sub rsp, 1080
    .seh_stackalloc 1080
    .byte 0x66,0x44,0x0f,0x29,0xbc,0x24,0x20,0x04,0x00,0x00 # movapd xmmword ptr [rsp + 1056], xmm15
    .seh_savexmm xmm15, 1056
    .byte 0x66,0x44,0x0f,0x29,0xb4,0x24,0x10,0x04,0x00,0x00 # movapd xmmword ptr [rsp + 1040], xmm14
    .seh_savexmm xmm14, 1040
    .byte 0x66,0x44,0x0f,0x29,0xac,0x24,0x00,0x04,0x00,0x00 # movapd xmmword ptr [rsp + 1024], xmm13
    .seh_savexmm xmm13, 1024
    .byte 0x66,0x44,0x0f,0x29,0xa4,0x24,0xf0,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 1008], xmm12
    .seh_savexmm xmm12, 1008
    .byte 0x66,0x44,0x0f,0x29,0x9c,0x24,0xe0,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 992], xmm11
    .seh_savexmm xmm11, 992
    .byte 0x66,0x44,0x0f,0x29,0x94,0x24,0xd0,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 976], xmm10
    .seh_savexmm xmm10, 976
    .byte 0x66,0x44,0x0f,0x29,0x8c,0x24,0xc0,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 960], xmm9
    .seh_savexmm xmm9, 960
    .byte 0x66,0x44,0x0f,0x29,0x84,0x24,0xb0,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 944], xmm8
    .seh_savexmm xmm8, 944
    .byte 0x66,0x0f,0x29,0xbc,0x24,0xa0,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 928], xmm7
    .seh_savexmm xmm7, 928
    .byte 0x66,0x0f,0x29,0xb4,0x24,0x90,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 912], xmm6
    .seh_savexmm xmm6, 912
    .seh_endprologue
    .byte 0x8b,0xb4,0x24,0xa8,0x04,0x00,0x00   # mov esi, dword ptr [rsp + 1192]
    .byte 0x8b,0x9c,0x24,0xa0,0x04,0x00,0x00   # mov ebx, dword ptr [rsp + 1184]
    .byte 0x48,0x89,0x54,0x24,0x50             # mov qword ptr [rsp + 80], rdx
    .byte 0x66,0x48,0x0f,0x6e,0xc2             # movq xmm0, rdx
    .byte 0x66,0x48,0x0f,0x6e,0xc9             # movq xmm1, rcx
    .byte 0x66,0x0f,0x6c,0xc8                  # punpcklqdq xmm1, xmm0
    .byte 0x66,0x49,0x0f,0x6e,0xc1             # movq xmm0, r9
    .byte 0x4c,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], r8
    .byte 0x66,0x49,0x0f,0x6e,0xd0             # movq xmm2, r8
    .byte 0x66,0x0f,0x6c,0xd0                  # punpcklqdq xmm2, xmm0
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0x85,0xdb                            # test ebx, ebx
    .byte 0x0f,0x9e,0xc0                       # setle al
    .byte 0x85,0xf6                            # test esi, esi
    .byte 0x41,0x0f,0x9e,0xc0                  # setle r8b
    .byte 0x66,0x0f,0x76,0xd0                  # pcmpeqd xmm2, xmm0
    .byte 0x66,0x0f,0x76,0xc8                  # pcmpeqd xmm1, xmm0
    .byte 0x66,0x0f,0x6f,0xc1                  # movdqa xmm0, xmm1
    .byte 0x0f,0xc6,0xc2,0xdd                  # shufps xmm0, xmm2, 221
    .byte 0x0f,0xc6,0xca,0x88                  # shufps xmm1, xmm2, 136
    .byte 0x0f,0x54,0xc8                       # andps xmm1, xmm0
    .byte 0x0f,0x50,0xd1                       # movmskps edx, xmm1
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x41,0x08,0xc0                       # or r8b, al
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    je .LBB2_1
.LBB2_159:
    .byte 0x0f,0x28,0xb4,0x24,0x90,0x03,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 912]
    .byte 0x0f,0x28,0xbc,0x24,0xa0,0x03,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 928]
    .byte 0x44,0x0f,0x28,0x84,0x24,0xb0,0x03,0x00,0x00 # movaps xmm8, xmmword ptr [rsp + 944]
    .byte 0x44,0x0f,0x28,0x8c,0x24,0xc0,0x03,0x00,0x00 # movaps xmm9, xmmword ptr [rsp + 960]
    .byte 0x44,0x0f,0x28,0x94,0x24,0xd0,0x03,0x00,0x00 # movaps xmm10, xmmword ptr [rsp + 976]
    .byte 0x44,0x0f,0x28,0x9c,0x24,0xe0,0x03,0x00,0x00 # movaps xmm11, xmmword ptr [rsp + 992]
    .byte 0x44,0x0f,0x28,0xa4,0x24,0xf0,0x03,0x00,0x00 # movaps xmm12, xmmword ptr [rsp + 1008]
    .byte 0x44,0x0f,0x28,0xac,0x24,0x00,0x04,0x00,0x00 # movaps xmm13, xmmword ptr [rsp + 1024]
    .byte 0x44,0x0f,0x28,0xb4,0x24,0x10,0x04,0x00,0x00 # movaps xmm14, xmmword ptr [rsp + 1040]
    .byte 0x44,0x0f,0x28,0xbc,0x24,0x20,0x04,0x00,0x00 # movaps xmm15, xmmword ptr [rsp + 1056]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x38,0x04,0x00,0x00   # add rsp, 1080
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
.LBB2_1:
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0xf2,0x44,0x0f,0x10,0xac,0x24,0xb0,0x04,0x00,0x00 # movsd xmm13, qword ptr [rsp + 1200]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x66,0x41,0x0f,0x2e,0xc5             # ucomisd xmm0, xmm13
    .byte 0x41,0x89,0xdc                       # mov r12d, ebx
    .byte 0x89,0xf0                            # mov eax, esi
    .byte 0x48,0x89,0x84,0x24,0x00,0x01,0x00,0x00 # mov qword ptr [rsp + 256], rax
    jae .LBB2_7
    .byte 0x66,0x44,0x0f,0x2e,0x2d ; .long __real@3ff0000000000000-.-4 # ucomisd xmm13, qword ptr [rip + 1]
    jae .LBB2_7
    .byte 0x44,0x8b,0x29                       # mov r13d, dword ptr [rcx]
    .byte 0xf2,0x0f,0x2a,0x79,0x1c             # cvtsi2sd xmm7, dword ptr [rcx + 28]
    .byte 0xf2,0x0f,0x59,0x3d ; .long __real@401921fb54442d18-.-4 # mulsd xmm7, qword ptr [rip + 6.28318530717959]
    .byte 0xf2,0x0f,0x5e,0x3d ; .long __real@4076800000000000-.-4 # divsd xmm7, qword ptr [rip + 360]
    .byte 0x83,0x79,0x18,0x09                  # cmp dword ptr [rcx + 24], 9
    .byte 0xf2,0x0f,0x10,0x05 ; .long __real@3ff0000000000000-.-4 # movsd xmm0, qword ptr [rip + 1]
    .byte 0x66,0x44,0x0f,0x28,0xc8             # movapd xmm9, xmm0
    .byte 0xf2,0x45,0x0f,0x5c,0xcd             # subsd xmm9, xmm13
    .byte 0x66,0x41,0x0f,0x28,0xc9             # movapd xmm1, xmm9
    je .LBB2_5
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
.LBB2_5:
    .byte 0xf2,0x0f,0x59,0xf9                  # mulsd xmm7, xmm1
    .byte 0x8b,0x41,0x20                       # mov eax, dword ptr [rcx + 32]
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x48,0x89,0x4c,0x24,0x38             # mov qword ptr [rsp + 56], rcx
    .byte 0x0f,0xb6,0x69,0x24                  # movzx ebp, byte ptr [rcx + 36]
    .byte 0x66,0x0f,0x28,0xc7                  # movapd xmm0, xmm7
    .byte 0xe8 ; .long cos-.-4                 # call cos
    .byte 0x66,0x0f,0x28,0xf0                  # movapd xmm6, xmm0
    .byte 0x66,0x0f,0x28,0xc7                  # movapd xmm0, xmm7
    .byte 0xe8 ; .long sin-.-4                 # call sin
    .byte 0x66,0x0f,0x28,0xf8                  # movapd xmm7, xmm0
    .byte 0x66,0x0f,0x29,0xb4,0x24,0x60,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 352], xmm6
    .byte 0x66,0x0f,0x28,0xc6                  # movapd xmm0, xmm6
    .byte 0xe8 ; .long round-.-4               # call round
    .byte 0x66,0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 128], xmm0
    .byte 0x66,0x0f,0x29,0xbc,0x24,0x50,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 336], xmm7
    .byte 0x66,0x0f,0x28,0xc7                  # movapd xmm0, xmm7
    .byte 0xe8 ; .long round-.-4               # call round
    .byte 0x66,0x0f,0x29,0x84,0x24,0xc0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 448], xmm0
    .byte 0x41,0x83,0xfd,0x51                  # cmp r13d, 81
    .byte 0x40,0x88,0x6c,0x24,0x2d             # mov byte ptr [rsp + 45], bpl
    jne .LBB2_8
    .byte 0xf2,0x44,0x0f,0x10,0x15 ; .long __real@401921fb54442d18-.-4 # movsd xmm10, qword ptr [rip + 6.28318530717959]
    .byte 0xf2,0x45,0x0f,0x59,0xd5             # mulsd xmm10, xmm13
    .byte 0x66,0x41,0x0f,0x28,0xc2             # movapd xmm0, xmm10
    .byte 0xe8 ; .long cos-.-4                 # call cos
    .byte 0x66,0x41,0x0f,0x28,0xc9             # movapd xmm1, xmm9
    .byte 0xf2,0x41,0x0f,0x59,0xc9             # mulsd xmm1, xmm9
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0xf2,0x0f,0x10,0x05 ; .long __real@3ff0000000000000-.-4 # movsd xmm0, qword ptr [rip + 1]
    .byte 0xf2,0x0f,0x5c,0xc1                  # subsd xmm0, xmm1
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x68        # movsd qword ptr [rsp + 104], xmm0
    jmp .LBB2_11
.LBB2_7:
    .byte 0x66,0x41,0x0f,0x2e,0xc5             # ucomisd xmm0, xmm13
    .byte 0x48,0x8b,0x54,0x24,0x48             # mov rdx, qword ptr [rsp + 72]
    .byte 0x48,0x0f,0x43,0x54,0x24,0x50        # cmovae rdx, qword ptr [rsp + 80]
    .byte 0x4c,0x8b,0x84,0x24,0x00,0x01,0x00,0x00 # mov r8, qword ptr [rsp + 256]
    .byte 0x4d,0x0f,0xaf,0xc4                  # imul r8, r12
    .byte 0x49,0xc1,0xe0,0x02                  # shl r8, 2
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x0f,0x28,0xb4,0x24,0x90,0x03,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 912]
    .byte 0x0f,0x28,0xbc,0x24,0xa0,0x03,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 928]
    .byte 0x44,0x0f,0x28,0x84,0x24,0xb0,0x03,0x00,0x00 # movaps xmm8, xmmword ptr [rsp + 944]
    .byte 0x44,0x0f,0x28,0x8c,0x24,0xc0,0x03,0x00,0x00 # movaps xmm9, xmmword ptr [rsp + 960]
    .byte 0x44,0x0f,0x28,0x94,0x24,0xd0,0x03,0x00,0x00 # movaps xmm10, xmmword ptr [rsp + 976]
    .byte 0x44,0x0f,0x28,0x9c,0x24,0xe0,0x03,0x00,0x00 # movaps xmm11, xmmword ptr [rsp + 992]
    .byte 0x44,0x0f,0x28,0xa4,0x24,0xf0,0x03,0x00,0x00 # movaps xmm12, xmmword ptr [rsp + 1008]
    .byte 0x44,0x0f,0x28,0xac,0x24,0x00,0x04,0x00,0x00 # movaps xmm13, xmmword ptr [rsp + 1024]
    .byte 0x44,0x0f,0x28,0xb4,0x24,0x10,0x04,0x00,0x00 # movaps xmm14, xmmword ptr [rsp + 1040]
    .byte 0x44,0x0f,0x28,0xbc,0x24,0x20,0x04,0x00,0x00 # movaps xmm15, xmmword ptr [rsp + 1056]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x38,0x04,0x00,0x00   # add rsp, 1080
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xe9 ; .long memcpy-.-4              # jmp memcpy
.LBB2_8:
    .byte 0xf2,0x44,0x0f,0x11,0x4c,0x24,0x68   # movsd qword ptr [rsp + 104], xmm9
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    jne .LBB2_10
    .byte 0xf2,0x44,0x0f,0x11,0x6c,0x24,0x68   # movsd qword ptr [rsp + 104], xmm13
.LBB2_10:
    .byte 0xf2,0x44,0x0f,0x10,0x15 ; .long __real@401921fb54442d18-.-4 # movsd xmm10, qword ptr [rip + 6.28318530717959]
    .byte 0xf2,0x45,0x0f,0x59,0xd5             # mulsd xmm10, xmm13
.LBB2_11:
    .byte 0xf2,0x44,0x0f,0x2a,0xfb             # cvtsi2sd xmm15, ebx
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc6                  # cvtsi2sd xmm0, esi
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x40        # movsd qword ptr [rsp + 64], xmm0
    .byte 0xf2,0x44,0x0f,0x10,0x05 ; .long __real@3fe0000000000000-.-4 # movsd xmm8, qword ptr [rip + 0.5]
    .byte 0xf2,0x45,0x0f,0x59,0xd0             # mulsd xmm10, xmm8
    .byte 0x66,0x41,0x0f,0x28,0xc2             # movapd xmm0, xmm10
    .byte 0xe8 ; .long cos-.-4                 # call cos
    .byte 0x41,0x83,0xfd,0x0b                  # cmp r13d, 11
    .byte 0x0f,0x9c,0xc0                       # setl al
    .byte 0x41,0x83,0xfd,0x52                  # cmp r13d, 82
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x08,0xc2                            # or dl, al
    .byte 0x66,0x45,0x0f,0x2e,0xc5             # ucomisd xmm8, xmm13
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x0f,0x47,0x44,0x24,0x50        # cmova rax, qword ptr [rsp + 80]
    .byte 0x48,0x89,0x84,0x24,0x28,0x02,0x00,0x00 # mov qword ptr [rsp + 552], rax
    .byte 0x66,0x0f,0x29,0x84,0x24,0x40,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 320], xmm0
    .byte 0x66,0x0f,0x28,0x84,0x24,0x80,0x00,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 128]
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
    .byte 0x66,0x0f,0x57,0x0d ; .long __xmm@80000000000000008000000000000000-.-4 # xorpd xmm1, xmmword ptr [rip + __xmm@80000000000000008000000000000000]
    .byte 0x66,0x0f,0x29,0x8c,0x24,0x90,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 656], xmm1
    .byte 0x66,0x0f,0x2e,0xc1                  # ucomisd xmm0, xmm1
    .byte 0x0f,0x9a,0xc0                       # setp al
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x88,0x4c,0x24,0x2e                  # mov byte ptr [rsp + 46], cl
    .byte 0x66,0x41,0x0f,0x28,0xd9             # movapd xmm3, xmm9
    .byte 0x80,0x7c,0x24,0x2d,0x00             # cmp byte ptr [rsp + 45], 0
    jne .LBB2_13
    .byte 0x66,0x41,0x0f,0x28,0xdd             # movapd xmm3, xmm13
.LBB2_13:
    .byte 0x66,0x0f,0x28,0x05 ; .long __xmm@7fffffffffffffff7fffffffffffffff-.-4 # movapd xmm0, xmmword ptr [rip + __xmm@7fffffffffffffff7fffffffffffffff]
    .byte 0x66,0x41,0x0f,0x28,0xcf             # movapd xmm1, xmm15
    .byte 0xf2,0x0f,0x5e,0x4c,0x24,0x40        # divsd xmm1, qword ptr [rsp + 64]
    .byte 0x66,0x0f,0x29,0x8c,0x24,0xd0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 208], xmm1
    .byte 0x66,0x41,0x0f,0x28,0xcd             # movapd xmm1, xmm13
    .byte 0xf2,0x41,0x0f,0x58,0xcd             # addsd xmm1, xmm13
    .byte 0x66,0x0f,0x29,0x8c,0x24,0xd0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 464], xmm1
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x49,0x89,0xc8                       # mov r8, rcx
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x4c,0x0f,0x45,0xc0                  # cmovne r8, rax
    .byte 0x4c,0x89,0x84,0x24,0xf8,0x00,0x00,0x00 # mov qword ptr [rsp + 248], r8
    .byte 0x48,0x0f,0x45,0xc1                  # cmovne rax, rcx
    .byte 0x48,0x89,0x84,0x24,0x40,0x02,0x00,0x00 # mov qword ptr [rsp + 576], rax
    .byte 0xf2,0x44,0x0f,0x10,0x35 ; .long __real@3ff0000000000000-.-4 # movsd xmm14, qword ptr [rip + 1]
    .byte 0x4c,0x8b,0x54,0x24,0x30             # mov r10, qword ptr [rsp + 48]
    .byte 0x41,0x83,0xfa,0x04                  # cmp r10d, 4
    .byte 0x88,0x54,0x24,0x2c                  # mov byte ptr [rsp + 44], dl
    je .LBB2_15
    .byte 0xf2,0x44,0x0f,0x11,0xb4,0x24,0xe0,0x00,0x00,0x00 # movsd qword ptr [rsp + 224], xmm14
    jmp .LBB2_16
.LBB2_15:
    .byte 0x66,0x41,0x0f,0x28,0xce             # movapd xmm1, xmm14
    .byte 0xf2,0x0f,0x5c,0xcb                  # subsd xmm1, xmm3
    .byte 0xf2,0x0f,0x11,0x8c,0x24,0xe0,0x00,0x00,0x00 # movsd qword ptr [rsp + 224], xmm1
.LBB2_16:
    .byte 0x66,0x0f,0x28,0x8c,0x24,0x40,0x01,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 320]
    .byte 0x66,0x0f,0x54,0xc8                  # andpd xmm1, xmm0
    .byte 0x66,0x0f,0x29,0x8c,0x24,0x40,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 320], xmm1
    .byte 0x42,0x8d,0x04,0x55,0xff,0xff,0xff,0xff # lea eax, [2*r10 - 1]
    .byte 0x66,0x0f,0x28,0x8c,0x24,0xc0,0x01,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 448]
    .byte 0x66,0x0f,0x28,0xe1                  # movapd xmm4, xmm1
    .byte 0x66,0x0f,0x28,0x15 ; .long __xmm@80000000000000008000000000000000-.-4 # movapd xmm2, xmmword ptr [rip + __xmm@80000000000000008000000000000000]
    .byte 0x66,0x0f,0x57,0xe2                  # xorpd xmm4, xmm2
    .byte 0x66,0x0f,0x29,0xa4,0x24,0x90,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 400], xmm4
    .byte 0x66,0x0f,0x2e,0xcc                  # ucomisd xmm1, xmm4
    .byte 0x0f,0x9a,0xc1                       # setp cl
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    .byte 0x88,0x54,0x24,0x2f                  # mov byte ptr [rsp + 47], dl
    .byte 0x41,0x83,0xfa,0x03                  # cmp r10d, 3
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0xf2,0x0f,0x10,0x2d ; .long __real@4070000000000000-.-4 # movsd xmm5, qword ptr [rip + 256]
    .byte 0x66,0x41,0x0f,0x28,0xcd             # movapd xmm1, xmm13
    .byte 0xf2,0x0f,0x59,0xcd                  # mulsd xmm1, xmm5
    .byte 0xf2,0x48,0x0f,0x2c,0xd1             # cvttsd2si rdx, xmm1
    .byte 0x48,0x89,0x94,0x24,0x28,0x01,0x00,0x00 # mov qword ptr [rsp + 296], rdx
    .byte 0xc7,0x44,0x24,0x58,0x00,0x01,0x00,0x00 # mov dword ptr [rsp + 88], 256
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@4008000000000000-.-4 # movsd xmm1, qword ptr [rip + 3]
    .byte 0xf2,0x41,0x0f,0x59,0xcd             # mulsd xmm1, xmm13
    .byte 0xf2,0x41,0x0f,0x59,0xc9             # mulsd xmm1, xmm9
    .byte 0xf2,0x0f,0x11,0x8c,0x24,0x18,0x01,0x00,0x00 # movsd qword ptr [rsp + 280], xmm1
    .byte 0xf2,0x0f,0x59,0xcd                  # mulsd xmm1, xmm5
    .byte 0xf2,0x48,0x0f,0x2c,0xd1             # cvttsd2si rdx, xmm1
    .byte 0x41,0x83,0xfd,0x04                  # cmp r13d, 4
    .byte 0x41,0xb8,0xff,0xff,0xff,0x00        # mov r8d, 16777215
    .byte 0x41,0xb9,0x40,0x40,0x40,0x00        # mov r9d, 4210752
    .byte 0x45,0x0f,0x44,0xc8                  # cmove r9d, r8d
    .byte 0x45,0x31,0xdb                       # xor r11d, r11d
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x41,0x83,0xe8,0x03                  # sub r8d, 3
    .byte 0x44,0x89,0x84,0x24,0xcc,0x00,0x00,0x00 # mov dword ptr [rsp + 204], r8d
    .byte 0x41,0xb8,0x00,0x00,0x00,0x00        # mov r8d, 0
    .byte 0x4c,0x89,0x84,0x24,0x38,0x01,0x00,0x00 # mov qword ptr [rsp + 312], r8
    .byte 0x45,0x0f,0x44,0xcb                  # cmove r9d, r11d
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@bff0000000000000-.-4 # movsd xmm1, qword ptr [rip + -1]
    .byte 0x66,0x0f,0x28,0xa4,0x24,0xd0,0x01,0x00,0x00 # movapd xmm4, xmmword ptr [rsp + 464]
    .byte 0xf2,0x0f,0x58,0xcc                  # addsd xmm1, xmm4
    .byte 0xf2,0x0f,0x11,0x8c,0x24,0x10,0x01,0x00,0x00 # movsd qword ptr [rsp + 272], xmm1
    .byte 0xf2,0x0f,0x59,0xcd                  # mulsd xmm1, xmm5
    .byte 0xf2,0x4c,0x0f,0x2c,0xc1             # cvttsd2si r8, xmm1
    .byte 0xbe,0x00,0x01,0x00,0x00             # mov esi, 256
    .byte 0x4c,0x89,0x84,0x24,0x38,0x02,0x00,0x00 # mov qword ptr [rsp + 568], r8
    .byte 0x44,0x29,0xc6                       # sub esi, r8d
    .byte 0x45,0x89,0xc8                       # mov r8d, r9d
    .byte 0x41,0x81,0xe0,0xff,0x00,0xff,0x00   # and r8d, 16711935
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x44,0x89,0x4c,0x24,0x60             # mov dword ptr [rsp + 96], r9d
    .byte 0x41,0x81,0xe1,0x00,0xff,0x00,0x00   # and r9d, 65280
    .byte 0x44,0x89,0xcd                       # mov ebp, r9d
    .byte 0x66,0x0f,0x28,0xcc                  # movapd xmm1, xmm4
    .byte 0xf2,0x0f,0x59,0xcd                  # mulsd xmm1, xmm5
    .byte 0xf2,0x4c,0x0f,0x2c,0xc1             # cvttsd2si r8, xmm1
    .byte 0x66,0x0f,0x28,0xcb                  # movapd xmm1, xmm3
    .byte 0x66,0x0f,0x57,0xca                  # xorpd xmm1, xmm2
    .byte 0x66,0x0f,0x29,0x8c,0x24,0xc0,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 704], xmm1
    .byte 0x66,0x0f,0x28,0x8c,0x24,0x60,0x01,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 352]
    .byte 0x66,0x0f,0x54,0xc8                  # andpd xmm1, xmm0
    .byte 0x66,0x0f,0x29,0x8c,0x24,0xb0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 432], xmm1
    .byte 0x66,0x0f,0x28,0xa4,0x24,0xd0,0x00,0x00,0x00 # movapd xmm4, xmmword ptr [rsp + 208]
    .byte 0x66,0x0f,0x28,0xcc                  # movapd xmm1, xmm4
    .byte 0x66,0x0f,0x16,0x25 ; .long __real@bfd3333333333333-.-4 # movhpd xmm4, qword ptr [rip + -0.3]
    .byte 0x66,0x41,0x0f,0x14,0xcd             # unpcklpd xmm1, xmm13
    .byte 0x66,0x0f,0x59,0xe1                  # mulpd xmm4, xmm1
    .byte 0x66,0x0f,0x58,0x25 ; .long __xmm@3ff4cccccccccccd3ff0000000000000-.-4 # addpd xmm4, xmmword ptr [rip + __xmm@3ff4cccccccccccd3ff0000000000000]
    .byte 0x66,0x0f,0x29,0xa4,0x24,0x80,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 640], xmm4
    .byte 0x66,0x41,0x0f,0x28,0xcd             # movapd xmm1, xmm13
    .byte 0x66,0x41,0x0f,0x14,0xcd             # unpcklpd xmm1, xmm13
    .byte 0x66,0x0f,0x59,0x0d ; .long __xmm@3fe999999999999a3fd3333333333333-.-4 # mulpd xmm1, xmmword ptr [rip + __xmm@3fe999999999999a3fd3333333333333]
    .byte 0x66,0x0f,0x54,0x84,0x24,0x50,0x01,0x00,0x00 # andpd xmm0, xmmword ptr [rsp + 336]
    .byte 0x66,0x0f,0x58,0x0d ; .long __xmm@40000000000000003fe6666666666666-.-4 # addpd xmm1, xmmword ptr [rip + __xmm@40000000000000003fe6666666666666]
    .byte 0x66,0x0f,0x29,0x8c,0x24,0xf0,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 752], xmm1
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@3fd0000000000000-.-4 # movsd xmm1, qword ptr [rip + 0.25]
    .byte 0xf2,0x0f,0x59,0x8c,0x24,0x80,0x00,0x00,0x00 # mulsd xmm1, qword ptr [rsp + 128]
    .byte 0x66,0x0f,0x29,0x8c,0x24,0x00,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 768], xmm1
    .byte 0x66,0x0f,0x57,0xca                  # xorpd xmm1, xmm2
    .byte 0x66,0x0f,0x29,0x8c,0x24,0x80,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 384], xmm1
    .byte 0x41,0x83,0xfa,0x02                  # cmp r10d, 2
    .byte 0x66,0x0f,0x29,0x9c,0x24,0xa0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 416], xmm3
    je .LBB2_18
    .byte 0xf2,0x44,0x0f,0x11,0x84,0x24,0xf0,0x00,0x00,0x00 # movsd qword ptr [rsp + 240], xmm8
    .byte 0xf2,0x44,0x0f,0x11,0x84,0x24,0xe8,0x00,0x00,0x00 # movsd qword ptr [rsp + 232], xmm8
    jmp .LBB2_19
.LBB2_18:
    .byte 0x45,0x8d,0x4d,0xbb                  # lea r9d, [r13 - 69]
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x45,0x01,0xe9                       # add r9d, r13d
    .byte 0x41,0x83,0xc1,0xbb                  # add r9d, -69
    .byte 0x45,0x89,0xca                       # mov r10d, r9d
    .byte 0x41,0x83,0xe2,0xfe                  # and r10d, -2
    .byte 0x41,0xf7,0xda                       # neg r10d
    .byte 0x45,0x89,0xcb                       # mov r11d, r9d
    .byte 0x41,0xd1,0xfb                       # sar r11d
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x45,0x01,0xd9                       # add r9d, r11d
    .byte 0x41,0x83,0xe1,0xfe                  # and r9d, -2
    .byte 0x45,0x29,0xcb                       # sub r11d, r9d
    .byte 0x47,0x8d,0x0c,0x2a                  # lea r9d, [r10 + r13]
    .byte 0x41,0x83,0xc1,0xbb                  # add r9d, -69
    .byte 0x4c,0x8b,0x54,0x24,0x30             # mov r10, qword ptr [rsp + 48]
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x41,0x0f,0x2a,0xc9             # cvtsi2sd xmm1, r9d
    .byte 0xf2,0x0f,0x11,0x8c,0x24,0xf0,0x00,0x00,0x00 # movsd qword ptr [rsp + 240], xmm1
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x41,0x0f,0x2a,0xcb             # cvtsi2sd xmm1, r11d
    .byte 0xf2,0x0f,0x11,0x8c,0x24,0xe8,0x00,0x00,0x00 # movsd qword ptr [rsp + 232], xmm1
.LBB2_19:
    .byte 0x66,0x0f,0x28,0x8c,0x24,0x40,0x01,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 320]
    .byte 0xf2,0x0f,0x58,0xc9                  # addsd xmm1, xmm1
    .byte 0x66,0x0f,0x29,0x8c,0x24,0xb0,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 688], xmm1
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x41,0x0f,0x2a,0xca             # cvtsi2sd xmm1, r10d
    .byte 0xf2,0x0f,0x11,0x4c,0x24,0x78        # movsd qword ptr [rsp + 120], xmm1
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x0f,0x2a,0xc8                  # cvtsi2sd xmm1, eax
    .byte 0xf2,0x0f,0x11,0x8c,0x24,0x30,0x02,0x00,0x00 # movsd qword ptr [rsp + 560], xmm1
    .byte 0x20,0x4c,0x24,0x2f                  # and byte ptr [rsp + 47], cl
    .byte 0x20,0x4c,0x24,0x2e                  # and byte ptr [rsp + 46], cl
    .byte 0xb8,0x00,0x01,0x00,0x00             # mov eax, 256
    .byte 0x2b,0x84,0x24,0x28,0x01,0x00,0x00   # sub eax, dword ptr [rsp + 296]
    .byte 0x89,0x44,0x24,0x64                  # mov dword ptr [rsp + 100], eax
    .byte 0x41,0x8d,0x45,0xf7                  # lea eax, [r13 - 9]
    .byte 0x89,0x84,0x24,0xa0,0x00,0x00,0x00   # mov dword ptr [rsp + 160], eax
    .byte 0xb8,0x00,0x01,0x00,0x00             # mov eax, 256
    .byte 0x29,0xd0                            # sub eax, edx
    .byte 0x89,0x84,0x24,0x9c,0x00,0x00,0x00   # mov dword ptr [rsp + 156], eax
    .byte 0x69,0xc2,0xff,0x00,0xff,0x00        # imul eax, edx, 16711935
    .byte 0x89,0x84,0x24,0x98,0x00,0x00,0x00   # mov dword ptr [rsp + 152], eax
    .byte 0x69,0xc2,0x00,0xff,0x00,0x00        # imul eax, edx, 65280
    .byte 0x89,0x84,0x24,0x94,0x00,0x00,0x00   # mov dword ptr [rsp + 148], eax
    .byte 0x89,0xd8                            # mov eax, ebx
    .byte 0x0f,0xaf,0xc6                       # imul eax, esi
    .byte 0x89,0x84,0x24,0x90,0x00,0x00,0x00   # mov dword ptr [rsp + 144], eax
    .byte 0x0f,0xaf,0xf5                       # imul esi, ebp
    .byte 0x89,0xb4,0x24,0xac,0x00,0x00,0x00   # mov dword ptr [rsp + 172], esi
    .byte 0x44,0x29,0x44,0x24,0x58             # sub dword ptr [rsp + 88], r8d
    .byte 0x41,0x0f,0xaf,0xd8                  # imul ebx, r8d
    .byte 0x89,0x9c,0x24,0xa8,0x00,0x00,0x00   # mov dword ptr [rsp + 168], ebx
    .byte 0x41,0x0f,0xaf,0xe8                  # imul ebp, r8d
    .byte 0x89,0xac,0x24,0xa4,0x00,0x00,0x00   # mov dword ptr [rsp + 164], ebp
    .byte 0x66,0x0f,0x28,0x8c,0x24,0xb0,0x01,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 432]
    .byte 0xf2,0x0f,0x58,0xc8                  # addsd xmm1, xmm0
    .byte 0x66,0x0f,0x29,0x8c,0x24,0xb0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 432], xmm1
    .byte 0x66,0x41,0x0f,0x28,0xc6             # movapd xmm0, xmm14
    .byte 0xf2,0x0f,0x10,0x8c,0x24,0x18,0x01,0x00,0x00 # movsd xmm1, qword ptr [rsp + 280]
    # xmm1 = mem[0],zero
    .byte 0xf2,0x0f,0xc2,0xc1,0x02             # cmplesd xmm0, xmm1
    .byte 0x66,0x45,0x0f,0x57,0xd2             # xorpd xmm10, xmm10
    .byte 0xf2,0x41,0x0f,0xc2,0xca,0x02        # cmplesd xmm1, xmm10
    .byte 0x66,0x0f,0x56,0xc8                  # orpd xmm1, xmm0
    .byte 0xf3,0x0f,0x11,0x8c,0x24,0xbc,0x00,0x00,0x00 # movss dword ptr [rsp + 188], xmm1
    .byte 0x66,0x41,0x0f,0x28,0xc6             # movapd xmm0, xmm14
    .byte 0xf2,0x0f,0x10,0x8c,0x24,0x10,0x01,0x00,0x00 # movsd xmm1, qword ptr [rsp + 272]
    # xmm1 = mem[0],zero
    .byte 0xf2,0x0f,0xc2,0xc1,0x02             # cmplesd xmm0, xmm1
    .byte 0xf2,0x41,0x0f,0xc2,0xca,0x02        # cmplesd xmm1, xmm10
    .byte 0x66,0x0f,0x56,0xc8                  # orpd xmm1, xmm0
    .byte 0xf3,0x0f,0x11,0x8c,0x24,0xb8,0x00,0x00,0x00 # movss dword ptr [rsp + 184], xmm1
    .byte 0x66,0x41,0x0f,0x28,0xc6             # movapd xmm0, xmm14
    .byte 0x66,0x0f,0x28,0x94,0x24,0xd0,0x01,0x00,0x00 # movapd xmm2, xmmword ptr [rsp + 464]
    .byte 0xf2,0x0f,0xc2,0xc2,0x02             # cmplesd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xca                  # movapd xmm1, xmm2
    .byte 0xf2,0x41,0x0f,0xc2,0xca,0x02        # cmplesd xmm1, xmm10
    .byte 0x66,0x0f,0x56,0xc8                  # orpd xmm1, xmm0
    .byte 0xf3,0x0f,0x11,0x8c,0x24,0xb4,0x00,0x00,0x00 # movss dword ptr [rsp + 180], xmm1
    .byte 0x0f,0x28,0x05 ; .long __xmm@00000000000000004000000000000000-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@00000000000000004000000000000000]
    .byte 0x66,0x0f,0x14,0x84,0x24,0xc0,0x01,0x00,0x00 # unpcklpd xmm0, xmmword ptr [rsp + 448]
    # xmm0 = xmm0[0],mem[0]
    .byte 0x0f,0x29,0x84,0x24,0x20,0x03,0x00,0x00 # movaps xmmword ptr [rsp + 800], xmm0
    .byte 0x0f,0x28,0x84,0x24,0xf0,0x02,0x00,0x00 # movaps xmm0, xmmword ptr [rsp + 752]
    .byte 0x0f,0x12,0xc0                       # movhlps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0xe0,0x02,0x00,0x00 # movaps xmmword ptr [rsp + 736], xmm0
    .byte 0x0f,0x28,0x84,0x24,0x80,0x02,0x00,0x00 # movaps xmm0, xmmword ptr [rsp + 640]
    .byte 0x0f,0x12,0xc0                       # movhlps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0x60,0x03,0x00,0x00 # movaps xmmword ptr [rsp + 864], xmm0
    .byte 0x66,0x0f,0x14,0xd2                  # unpcklpd xmm2, xmm2
    .byte 0x66,0x0f,0x29,0x94,0x24,0x10,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 784], xmm2
    .byte 0x66,0x0f,0x28,0x84,0x24,0x90,0x01,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 400]
    .byte 0xf2,0x41,0x0f,0x59,0xc5             # mulsd xmm0, xmm13
    .byte 0x66,0x0f,0x29,0x84,0x24,0x90,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 400], xmm0
    .byte 0xf2,0x0f,0x10,0x3d ; .long __real@bff0000000000000-.-4 # movsd xmm7, qword ptr [rip + -1]
    .byte 0x66,0x0f,0x28,0x84,0x24,0x80,0x01,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 384]
    .byte 0xf2,0x41,0x0f,0x59,0xc5             # mulsd xmm0, xmm13
    .byte 0x66,0x0f,0x29,0x84,0x24,0x80,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 384], xmm0
    .byte 0x4c,0x8b,0x7c,0x24,0x48             # mov r15, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x74,0x24,0x50             # mov rsi, qword ptr [rsp + 80]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xac,0x24,0x30,0x01,0x00,0x00 # mov qword ptr [rsp + 304], r13
    .byte 0x66,0x44,0x0f,0x29,0x8c,0x24,0xe0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 480], xmm9
    jmp .LBB2_21
.LBB2_20:
    .byte 0x48,0x8b,0x8c,0x24,0x78,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 632]
    .byte 0x48,0xff,0xc1                       # inc rcx
    .byte 0x4a,0x8d,0x04,0xa5,0x00,0x00,0x00,0x00 # lea rax, [4*r12]
    .byte 0x48,0x01,0xc6                       # add rsi, rax
    .byte 0x49,0x01,0xc7                       # add r15, rax
    .byte 0x4c,0x01,0xa4,0x24,0x38,0x01,0x00,0x00 # add qword ptr [rsp + 312], r12
    .byte 0x48,0x01,0xc7                       # add rdi, rax
    .byte 0x48,0x3b,0x8c,0x24,0x00,0x01,0x00,0x00 # cmp rcx, qword ptr [rsp + 256]
    .byte 0x66,0x44,0x0f,0x28,0x8c,0x24,0xe0,0x01,0x00,0x00 # movapd xmm9, xmmword ptr [rsp + 480]
    je .LBB2_159
.LBB2_21:  # loop
    .byte 0x66,0x48,0x0f,0x6e,0xc1             # movq xmm0, rcx
    .byte 0x66,0x0f,0x62,0x05 ; .long __xmm@00000000000000004530000043300000-.-4 # punpckldq xmm0, xmmword ptr [rip + __xmm@00000000000000004530000043300000]
    .byte 0x66,0x0f,0x5c,0x05 ; .long __xmm@45300000000000004330000000000000-.-4 # subpd xmm0, xmmword ptr [rip + __xmm@45300000000000004330000000000000]
    .byte 0x66,0x0f,0x28,0xf0                  # movapd xmm6, xmm0
    .byte 0x66,0x0f,0x15,0xf0                  # unpckhpd xmm6, xmm0
    .byte 0xf2,0x0f,0x58,0xf0                  # addsd xmm6, xmm0
    .byte 0xf2,0x41,0x0f,0x58,0xf0             # addsd xmm6, xmm8
    .byte 0xf2,0x0f,0x5e,0x74,0x24,0x40        # divsd xmm6, qword ptr [rsp + 64]
    .byte 0x66,0x0f,0x28,0xc6                  # movapd xmm0, xmm6
    .byte 0x66,0x41,0x0f,0x14,0xc1             # unpcklpd xmm0, xmm9
    .byte 0x66,0x0f,0x59,0x84,0x24,0x20,0x03,0x00,0x00 # mulpd xmm0, xmmword ptr [rsp + 800]
    .byte 0x66,0x44,0x0f,0x28,0x1d ; .long __xmm@0000000000000000bff0000000000000-.-4 # movapd xmm11, xmmword ptr [rip + __xmm@0000000000000000bff0000000000000]
    .byte 0x66,0x44,0x0f,0x14,0xde             # unpcklpd xmm11, xmm6
    .byte 0x66,0x44,0x0f,0x58,0xd8             # addpd xmm11, xmm0
    .byte 0x66,0x41,0x0f,0x28,0xc3             # movapd xmm0, xmm11
    .byte 0x66,0x0f,0x57,0x05 ; .long __xmm@80000000000000008000000000000000-.-4 # xorpd xmm0, xmmword ptr [rip + __xmm@80000000000000008000000000000000]
    .byte 0x66,0x0f,0x29,0x84,0x24,0x70,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 368], xmm0
    .byte 0xf2,0x44,0x0f,0x11,0x9c,0x24,0x20,0x01,0x00,0x00 # movsd qword ptr [rsp + 288], xmm11
    .byte 0x41,0x81,0xfd,0x85,0x00,0x00,0x00   # cmp r13d, 133
    je .LBB2_23
    .byte 0x66,0x0f,0x28,0x84,0x24,0x70,0x01,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 368]
    .byte 0xf2,0x0f,0x11,0x84,0x24,0x20,0x01,0x00,0x00 # movsd qword ptr [rsp + 288], xmm0
.LBB2_23:
    .byte 0x48,0x89,0x8c,0x24,0x78,0x02,0x00,0x00 # mov qword ptr [rsp + 632], rcx
    .byte 0x66,0x44,0x0f,0x29,0x9c,0x24,0xf0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 496], xmm11
    .byte 0x41,0x83,0xfa,0x09                  # cmp r10d, 9
    je .LBB2_25
    .byte 0x66,0x0f,0x28,0x84,0x24,0x70,0x01,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 368]
    .byte 0x66,0x0f,0x29,0x84,0x24,0xf0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 496], xmm0
.LBB2_25:
    .byte 0x66,0x0f,0x28,0x8c,0x24,0x90,0x01,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 400]
    .byte 0xf2,0x0f,0x58,0xce                  # addsd xmm1, xmm6
    .byte 0x66,0x0f,0x28,0xc1                  # movapd xmm0, xmm1
    .byte 0xf2,0x0f,0x10,0x5c,0x24,0x40        # movsd xmm3, qword ptr [rsp + 64]
    # xmm3 = mem[0],zero
    .byte 0xf2,0x0f,0x59,0xc3                  # mulsd xmm0, xmm3
    .byte 0xf2,0x48,0x0f,0x2c,0xc8             # cvttsd2si rcx, xmm0
    .byte 0xf2,0x0f,0x10,0x25 ; .long __real@43e0000000000000-.-4 # movsd xmm4, qword ptr [rip + 9.22337203685478e+18]
    .byte 0xf2,0x0f,0x5c,0xc4                  # subsd xmm0, xmm4
    .byte 0xf2,0x48,0x0f,0x2c,0xc0             # cvttsd2si rax, xmm0
    .byte 0x66,0x41,0x0f,0x28,0xc3             # movapd xmm0, xmm11
    .byte 0x66,0x0f,0x28,0xac,0x24,0x70,0x01,0x00,0x00 # movapd xmm5, xmmword ptr [rsp + 368]
    .byte 0xf2,0x0f,0xc2,0xc5,0x01             # cmpltsd xmm0, xmm5
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x54,0x94,0x24,0xa0,0x01,0x00,0x00 # andpd xmm2, xmmword ptr [rsp + 416]
    .byte 0x66,0x0f,0x55,0x84,0x24,0xc0,0x02,0x00,0x00 # andnpd xmm0, xmmword ptr [rsp + 704]
    .byte 0x66,0x0f,0x56,0xc2                  # orpd xmm0, xmm2
    .byte 0xf2,0x41,0x0f,0x59,0xc0             # mulsd xmm0, xmm8
    .byte 0xf2,0x0f,0x58,0xc6                  # addsd xmm0, xmm6
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0xf2,0x0f,0x59,0xd3                  # mulsd xmm2, xmm3
    .byte 0xf2,0x4c,0x0f,0x2c,0xc2             # cvttsd2si r8, xmm2
    .byte 0xf2,0x0f,0x5c,0xd4                  # subsd xmm2, xmm4
    .byte 0xf2,0x48,0x0f,0x2c,0xd2             # cvttsd2si rdx, xmm2
    .byte 0x66,0x0f,0x28,0xd6                  # movapd xmm2, xmm6
    .byte 0xf2,0x0f,0x59,0x54,0x24,0x78        # mulsd xmm2, qword ptr [rsp + 120]
    .byte 0x66,0x0f,0x29,0x94,0x24,0xd0,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 720], xmm2
    .byte 0x66,0x0f,0xe6,0xd2                  # cvttpd2dq xmm2, xmm2
    .byte 0xf3,0x0f,0xe6,0xd2                  # cvtdq2pd xmm2, xmm2
    .byte 0x0f,0x29,0x94,0x24,0x40,0x03,0x00,0x00 # movaps xmmword ptr [rsp + 832], xmm2
    .byte 0x66,0x41,0x0f,0x28,0xd6             # movapd xmm2, xmm14
    .byte 0xf2,0x0f,0xc2,0xd1,0x02             # cmplesd xmm2, xmm1
    .byte 0xf2,0x41,0x0f,0xc2,0xca,0x01        # cmpltsd xmm1, xmm10
    .byte 0x66,0x0f,0x56,0xca                  # orpd xmm1, xmm2
    .byte 0xf3,0x0f,0x11,0x4c,0x24,0x5c        # movss dword ptr [rsp + 92], xmm1
    .byte 0x66,0x41,0x0f,0x28,0xcb             # movapd xmm1, xmm11
    .byte 0xf2,0x0f,0x5e,0x8c,0x24,0xb0,0x02,0x00,0x00 # divsd xmm1, qword ptr [rsp + 688]
    .byte 0x66,0x0f,0x29,0x8c,0x24,0x10,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 528], xmm1
    .byte 0x66,0x0f,0x28,0x94,0x24,0x50,0x01,0x00,0x00 # movapd xmm2, xmmword ptr [rsp + 336]
    .byte 0xf2,0x0f,0x59,0xd5                  # mulsd xmm2, xmm5
    .byte 0x66,0x45,0x0f,0x28,0xcb             # movapd xmm9, xmm11
    .byte 0x66,0x44,0x0f,0x54,0x0d ; .long __xmm@7fffffffffffffff7fffffffffffffff-.-4 # andpd xmm9, xmmword ptr [rip + __xmm@7fffffffffffffff7fffffffffffffff]
    .byte 0x66,0x41,0x0f,0x28,0xce             # movapd xmm1, xmm14
    .byte 0xf2,0x0f,0xc2,0xc8,0x02             # cmplesd xmm1, xmm0
    .byte 0xf2,0x41,0x0f,0xc2,0xc2,0x01        # cmpltsd xmm0, xmm10
    .byte 0x66,0x0f,0x56,0xc1                  # orpd xmm0, xmm1
    .byte 0xf3,0x0f,0x11,0x84,0x24,0xb0,0x00,0x00,0x00 # movss dword ptr [rsp + 176], xmm0
    .byte 0x66,0x41,0x0f,0x28,0xc3             # movapd xmm0, xmm11
    .byte 0xf2,0x41,0x0f,0x59,0xc3             # mulsd xmm0, xmm11
    .byte 0x66,0x0f,0x29,0x84,0x24,0xa0,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 672], xmm0
    .byte 0xf2,0x41,0x0f,0x59,0xc1             # mulsd xmm0, xmm9
    .byte 0x66,0x0f,0x29,0x84,0x24,0x00,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 512], xmm0
    .byte 0x66,0x0f,0x28,0xc6                  # movapd xmm0, xmm6
    .byte 0x80,0x7c,0x24,0x2e,0x00             # cmp byte ptr [rsp + 46], 0
    jne .LBB2_27
    .byte 0x66,0x0f,0x28,0xc6                  # movapd xmm0, xmm6
    .byte 0xf2,0x0f,0x10,0x8c,0x24,0xe8,0x00,0x00,0x00 # movsd xmm1, qword ptr [rsp + 232]
    # xmm1 = mem[0],zero
    .byte 0xf2,0x0f,0x5c,0xc1                  # subsd xmm0, xmm1
    .byte 0xf2,0x0f,0x5e,0x44,0x24,0x68        # divsd xmm0, qword ptr [rsp + 104]
    .byte 0xf2,0x0f,0x58,0xc1                  # addsd xmm0, xmm1
.LBB2_27:
    .byte 0xf2,0x0f,0x5e,0x94,0x24,0xd0,0x00,0x00,0x00 # divsd xmm2, qword ptr [rsp + 208]
    .byte 0x66,0x0f,0x28,0x8c,0x24,0x60,0x01,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 352]
    .byte 0xf2,0x41,0x0f,0x59,0xcb             # mulsd xmm1, xmm11
    .byte 0x66,0x0f,0x14,0xd1                  # unpcklpd xmm2, xmm1
    .byte 0x66,0x0f,0x29,0x94,0x24,0x50,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 848], xmm2
    .byte 0x66,0x41,0x0f,0x28,0xcb             # movapd xmm1, xmm11
    .byte 0x66,0x41,0x0f,0x15,0xcb             # unpckhpd xmm1, xmm11
    .byte 0x66,0x41,0x0f,0x28,0xd6             # movapd xmm2, xmm14
    .byte 0xf2,0x0f,0xc2,0xd1,0x02             # cmplesd xmm2, xmm1
    .byte 0x66,0x0f,0x28,0xd9                  # movapd xmm3, xmm1
    .byte 0xf2,0x41,0x0f,0xc2,0xda,0x01        # cmpltsd xmm3, xmm10
    .byte 0x66,0x0f,0x56,0xda                  # orpd xmm3, xmm2
    .byte 0xf3,0x0f,0x11,0x9c,0x24,0xc0,0x00,0x00,0x00 # movss dword ptr [rsp + 192], xmm3
    .byte 0xf2,0x0f,0x10,0x64,0x24,0x40        # movsd xmm4, qword ptr [rsp + 64]
    # xmm4 = mem[0],zero
    .byte 0xf2,0x0f,0x59,0xcc                  # mulsd xmm1, xmm4
    .byte 0xf2,0x4c,0x0f,0x2c,0xc9             # cvttsd2si r9, xmm1
    .byte 0xf2,0x0f,0x10,0x2d ; .long __real@43e0000000000000-.-4 # movsd xmm5, qword ptr [rip + 9.22337203685478e+18]
    .byte 0xf2,0x0f,0x5c,0xcd                  # subsd xmm1, xmm5
    .byte 0xf2,0x4c,0x0f,0x2c,0xd1             # cvttsd2si r10, xmm1
    .byte 0x66,0x41,0x0f,0x28,0xd3             # movapd xmm2, xmm11
    .byte 0xf2,0x0f,0x5e,0x94,0x24,0xe0,0x02,0x00,0x00 # divsd xmm2, qword ptr [rsp + 736]
    .byte 0xf2,0x41,0x0f,0x58,0xd0             # addsd xmm2, xmm8
    .byte 0x66,0x41,0x0f,0x28,0xde             # movapd xmm3, xmm14
    .byte 0xf2,0x0f,0xc2,0xda,0x02             # cmplesd xmm3, xmm2
    .byte 0x66,0x0f,0x28,0xca                  # movapd xmm1, xmm2
    .byte 0xf2,0x41,0x0f,0xc2,0xca,0x01        # cmpltsd xmm1, xmm10
    .byte 0x66,0x0f,0x56,0xcb                  # orpd xmm1, xmm3
    .byte 0x49,0x89,0xcb                       # mov r11, rcx
    .byte 0x49,0xc1,0xfb,0x3f                  # sar r11, 63
    .byte 0x4c,0x21,0xd8                       # and rax, r11
    .byte 0x48,0x09,0xc8                       # or rax, rcx
    .byte 0x49,0x0f,0xaf,0xc4                  # imul rax, r12
    .byte 0x4c,0x89,0xc1                       # mov rcx, r8
    .byte 0x48,0xc1,0xf9,0x3f                  # sar rcx, 63
    .byte 0x48,0x21,0xca                       # and rdx, rcx
    .byte 0x4c,0x09,0xc2                       # or rdx, r8
    .byte 0x49,0x0f,0xaf,0xd4                  # imul rdx, r12
    .byte 0xf2,0x0f,0x2c,0x8c,0x24,0xd0,0x02,0x00,0x00 # cvttsd2si ecx, qword ptr [rsp + 720]
    .byte 0x48,0x89,0x4c,0x24,0x70             # mov qword ptr [rsp + 112], rcx
    .byte 0x48,0x8b,0x5c,0x24,0x50             # mov rbx, qword ptr [rsp + 80]
    .byte 0x48,0x8d,0x04,0x83                  # lea rax, [rbx + 4*rax]
    .byte 0x48,0x89,0x84,0x24,0x08,0x01,0x00,0x00 # mov qword ptr [rsp + 264], rax
    .byte 0x66,0x0f,0x28,0x9c,0x24,0x10,0x02,0x00,0x00 # movapd xmm3, xmmword ptr [rsp + 528]
    .byte 0xf2,0x41,0x0f,0x58,0xd8             # addsd xmm3, xmm8
    .byte 0x66,0x0f,0x29,0x9c,0x24,0x10,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 528], xmm3
    .byte 0xf2,0x0f,0x59,0xd4                  # mulsd xmm2, xmm4
    .byte 0xf2,0x48,0x0f,0x2c,0xc2             # cvttsd2si rax, xmm2
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 248]
    .byte 0x48,0x8d,0x0c,0x91                  # lea rcx, [rcx + 4*rdx]
    .byte 0x48,0x89,0x8c,0x24,0x48,0x02,0x00,0x00 # mov qword ptr [rsp + 584], rcx
    .byte 0xf2,0x0f,0x5c,0xd5                  # subsd xmm2, xmm5
    .byte 0xf2,0x48,0x0f,0x2c,0xca             # cvttsd2si rcx, xmm2
    .byte 0x66,0x0f,0x28,0xd6                  # movapd xmm2, xmm6
    .byte 0xf2,0x0f,0x59,0xd4                  # mulsd xmm2, xmm4
    .byte 0xf2,0x48,0x0f,0x2c,0xd2             # cvttsd2si rdx, xmm2
    .byte 0x66,0x0f,0x28,0x9c,0x24,0x00,0x02,0x00,0x00 # movapd xmm3, xmmword ptr [rsp + 512]
    .byte 0xf2,0x41,0x0f,0x59,0xd9             # mulsd xmm3, xmm9
    .byte 0x66,0x0f,0x29,0x9c,0x24,0x00,0x02,0x00,0x00 # movapd xmmword ptr [rsp + 512], xmm3
    .byte 0xf2,0x0f,0x5c,0xd5                  # subsd xmm2, xmm5
    .byte 0xf2,0x4c,0x0f,0x2c,0xc2             # cvttsd2si r8, xmm2
    .byte 0xf3,0x0f,0x11,0x8c,0x24,0xc4,0x00,0x00,0x00 # movss dword ptr [rsp + 196], xmm1
    .byte 0x66,0x41,0x0f,0x28,0xd6             # movapd xmm2, xmm14
    .byte 0xf2,0x0f,0xc2,0xd0,0x02             # cmplesd xmm2, xmm0
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
    .byte 0xf2,0x41,0x0f,0xc2,0xca,0x01        # cmpltsd xmm1, xmm10
    .byte 0x66,0x0f,0x56,0xca                  # orpd xmm1, xmm2
    .byte 0x66,0x0f,0x28,0x94,0x24,0xf0,0x01,0x00,0x00 # movapd xmm2, xmmword ptr [rsp + 496]
    .byte 0x66,0x0f,0x57,0x15 ; .long __xmm@80000000000000008000000000000000-.-4 # xorpd xmm2, xmmword ptr [rip + __xmm@80000000000000008000000000000000]
    .byte 0x66,0x0f,0x29,0x94,0x24,0x30,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 816], xmm2
    .byte 0x4d,0x89,0xcb                       # mov r11, r9
    .byte 0x49,0xc1,0xfb,0x3f                  # sar r11, 63
    .byte 0x4d,0x21,0xda                       # and r10, r11
    .byte 0x4d,0x09,0xca                       # or r10, r9
    .byte 0x4d,0x0f,0xaf,0xd4                  # imul r10, r12
    .byte 0x4c,0x8b,0x5c,0x24,0x48             # mov r11, qword ptr [rsp + 72]
    .byte 0x4f,0x8d,0x0c,0x93                  # lea r9, [r11 + 4*r10]
    .byte 0x4c,0x89,0x8c,0x24,0x60,0x02,0x00,0x00 # mov qword ptr [rsp + 608], r9
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x49,0xc1,0xf9,0x3f                  # sar r9, 63
    .byte 0x4c,0x21,0xc9                       # and rcx, r9
    .byte 0xf2,0x0f,0x59,0xc4                  # mulsd xmm0, xmm4
    .byte 0xf2,0x4c,0x0f,0x2c,0xc8             # cvttsd2si r9, xmm0
    .byte 0xf2,0x0f,0x5c,0xc5                  # subsd xmm0, xmm5
    .byte 0xf2,0x4c,0x0f,0x2c,0xd0             # cvttsd2si r10, xmm0
    .byte 0x66,0x0f,0x28,0x84,0x24,0x50,0x01,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 336]
    .byte 0xf2,0x41,0x0f,0x59,0xc3             # mulsd xmm0, xmm11
    .byte 0x66,0x0f,0x29,0x84,0x24,0x70,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 880], xmm0
    .byte 0x48,0x09,0xc1                       # or rcx, rax
    .byte 0x49,0x0f,0xaf,0xcc                  # imul rcx, r12
    .byte 0x48,0x8d,0x04,0x8b                  # lea rax, [rbx + 4*rcx]
    .byte 0x48,0x89,0x84,0x24,0x68,0x02,0x00,0x00 # mov qword ptr [rsp + 616], rax
    .byte 0x48,0x89,0xd0                       # mov rax, rdx
    .byte 0x48,0xc1,0xf8,0x3f                  # sar rax, 63
    .byte 0x49,0x21,0xc0                       # and r8, rax
    .byte 0x49,0x09,0xd0                       # or r8, rdx
    .byte 0x4d,0x0f,0xaf,0xc4                  # imul r8, r12
    .byte 0x4a,0x8d,0x04,0x83                  # lea rax, [rbx + 4*r8]
    .byte 0x48,0x89,0x84,0x24,0x58,0x02,0x00,0x00 # mov qword ptr [rsp + 600], rax
    .byte 0x4b,0x8d,0x04,0x83                  # lea rax, [r11 + 4*r8]
    .byte 0x48,0x89,0x84,0x24,0x50,0x02,0x00,0x00 # mov qword ptr [rsp + 592], rax
    .byte 0x4c,0x89,0xc8                       # mov rax, r9
    .byte 0x48,0xc1,0xf8,0x3f                  # sar rax, 63
    .byte 0x49,0x21,0xc2                       # and r10, rax
    .byte 0xf3,0x0f,0x11,0x8c,0x24,0xc8,0x00,0x00,0x00 # movss dword ptr [rsp + 200], xmm1
    .byte 0x4d,0x09,0xca                       # or r10, r9
    .byte 0x4d,0x0f,0xaf,0xd4                  # imul r10, r12
    .byte 0x48,0x8b,0x84,0x24,0x40,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 576]
    .byte 0x4a,0x8d,0x04,0x90                  # lea rax, [rax + 4*r10]
    .byte 0x48,0x89,0x84,0x24,0x70,0x02,0x00,0x00 # mov qword ptr [rsp + 624], rax
    .byte 0x66,0x41,0x0f,0x14,0xc3             # unpcklpd xmm0, xmm11
    .byte 0x66,0x0f,0x29,0x84,0x24,0x80,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 896], xmm0
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x4c,0x8b,0x4c,0x24,0x38             # mov r9, qword ptr [rsp + 56]
    .byte 0x4c,0x8b,0x54,0x24,0x30             # mov r10, qword ptr [rsp + 48]
    .byte 0x44,0x0f,0xb6,0x5c,0x24,0x2d        # movzx r11d, byte ptr [rsp + 45]
    .byte 0x44,0x0f,0xb6,0x44,0x24,0x2c        # movzx r8d, byte ptr [rsp + 44]
    jmp .LBB2_31
.LBB2_28:
    .byte 0x66,0x45,0x0f,0x2e,0xec             # ucomisd xmm13, xmm12
    .byte 0x0f,0x47,0xdd                       # cmova ebx, ebp
.LBB2_29:
    .byte 0x42,0x89,0x1c,0xb7                  # mov dword ptr [rdi + 4*r14], ebx
.LBB2_30:
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x4d,0x39,0xf4                       # cmp r12, r14
    je .LBB2_20
.LBB2_31:                               .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x41,0x0f,0x2a,0xce             # cvtsi2sd xmm1, r14d
    .byte 0xf2,0x41,0x0f,0x58,0xc8             # addsd xmm1, xmm8
    .byte 0xf2,0x41,0x0f,0x5e,0xcf             # divsd xmm1, xmm15
    .byte 0x66,0x0f,0x28,0xc1                  # movapd xmm0, xmm1
    .byte 0xf2,0x0f,0x58,0xc1                  # addsd xmm0, xmm1
    .byte 0xf2,0x0f,0x58,0xc7                  # addsd xmm0, xmm7
    .byte 0x42,0x8b,0x1c,0xb6                  # mov ebx, dword ptr [rsi + 4*r14]
    .byte 0x43,0x8b,0x2c,0xb7                  # mov ebp, dword ptr [r15 + 4*r14]
    .byte 0x45,0x84,0xc0                       # test r8b, r8b
    je .LBB2_36
    .byte 0x41,0x83,0xfd,0x02                  # cmp r13d, 2
    jne .LBB2_43
    .byte 0x48,0x8b,0x84,0x24,0x38,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 312]
    .byte 0x44,0x01,0xf0                       # add eax, r14d
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xe9,0x10                       # shr ecx, 16
    .byte 0x31,0xc1                            # xor ecx, eax
    .byte 0x69,0xc1,0x2d,0x35,0xeb,0x7f        # imul eax, ecx, 2146121005
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xe9,0x0f                       # shr ecx, 15
    .byte 0x31,0xc1                            # xor ecx, eax
    .byte 0x69,0xc1,0x8b,0xa6,0x6c,0x84        # imul eax, ecx, -2073254261
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xe9,0x10                       # shr ecx, 16
    .byte 0x31,0xc1                            # xor ecx, eax
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x48,0x0f,0x2a,0xc9             # cvtsi2sd xmm1, rcx
    .byte 0xf2,0x0f,0x59,0x0d ; .long __real@3df0000000000000-.-4 # mulsd xmm1, qword ptr [rip + 2.3283064365387e-10]
    .byte 0xf2,0x0f,0x59,0x0d ; .long __real@c014000000000000-.-4 # mulsd xmm1, qword ptr [rip + -5]
    .byte 0x66,0x41,0x0f,0x28,0xc5             # movapd xmm0, xmm13
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@4018000000000000-.-4 # mulsd xmm0, qword ptr [rip + 6]
    .byte 0xf2,0x0f,0x58,0xc1                  # addsd xmm0, xmm1
    .byte 0x66,0x44,0x0f,0x2e,0xd0             # ucomisd xmm10, xmm0
    jae .LBB2_29
    .byte 0x66,0x41,0x0f,0x2e,0xc6             # ucomisd xmm0, xmm14
    jae .LBB2_42
.LBB2_35:
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@4070000000000000-.-4 # mulsd xmm0, qword ptr [rip + 256]
    .byte 0xf2,0x48,0x0f,0x2c,0xc0             # cvttsd2si rax, xmm0
    .byte 0xb9,0x00,0x01,0x00,0x00             # mov ecx, 256
    .byte 0x29,0xc1                            # sub ecx, eax
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0x81,0xe2,0xff,0x00,0xff,0x00        # and edx, 16711935
    .byte 0x0f,0xaf,0xd1                       # imul edx, ecx
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0x41,0x81,0xe0,0xff,0x00,0xff,0x00   # and r8d, 16711935
    .byte 0x44,0x0f,0xaf,0xc0                  # imul r8d, eax
    .byte 0x41,0x01,0xd0                       # add r8d, edx
    .byte 0x41,0xc1,0xe8,0x08                  # shr r8d, 8
    .byte 0x81,0xe3,0x00,0xff,0x00,0x00        # and ebx, 65280
    .byte 0x0f,0xaf,0xd9                       # imul ebx, ecx
    .byte 0x81,0xe5,0x00,0xff,0x00,0x00        # and ebp, 65280
    .byte 0x0f,0xaf,0xe8                       # imul ebp, eax
    .byte 0x01,0xdd                            # add ebp, ebx
    .byte 0xc1,0xed,0x08                       # shr ebp, 8
    .byte 0x41,0x81,0xe0,0xff,0x00,0xff,0x00   # and r8d, 16711935
    .byte 0x81,0xe5,0x00,0xff,0x00,0x00        # and ebp, 65280
    .byte 0x41,0x8d,0x1c,0x28                  # lea ebx, [r8 + rbp]
    .byte 0x81,0xc3,0x00,0x00,0x00,0xff        # add ebx, -16777216
    .byte 0x44,0x0f,0xb6,0x44,0x24,0x2c        # movzx r8d, byte ptr [rsp + 44]
    jmp .LBB2_29
.LBB2_36:
    .byte 0x41,0x8b,0x41,0x18                  # mov eax, dword ptr [r9 + 24]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x83,0xf8,0x08                       # cmp eax, 8
    ja .LBB2_126
    .byte 0x48,0x8d,0x0d ; .long .LJTI2_0-.-4  # lea rcx, [rip + .LJTI2_0]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB2_38:
    .byte 0xf2,0x0f,0x59,0x84,0x24,0x60,0x01,0x00,0x00 # mulsd xmm0, qword ptr [rsp + 352]
    .byte 0xf2,0x0f,0x58,0x84,0x24,0x70,0x03,0x00,0x00 # addsd xmm0, qword ptr [rsp + 880]
    .byte 0xf2,0x41,0x0f,0x59,0xc0             # mulsd xmm0, xmm8
    .byte 0xf2,0x0f,0x5e,0x84,0x24,0xb0,0x01,0x00,0x00 # divsd xmm0, qword ptr [rsp + 432]
    .byte 0x66,0x44,0x0f,0x28,0xe0             # movapd xmm12, xmm0
    .byte 0xf2,0x45,0x0f,0x58,0xe0             # addsd xmm12, xmm8
    .byte 0x41,0x83,0xfa,0x04                  # cmp r10d, 4
    je .LBB2_108
    .byte 0x41,0x83,0xfa,0x02                  # cmp r10d, 2
    jne .LBB2_110
    .byte 0xf2,0x44,0x0f,0x59,0x25 ; .long __real@c018000000000000-.-4 # mulsd xmm12, qword ptr [rip + -6]
    .byte 0x66,0x41,0x0f,0x28,0xc5             # movapd xmm0, xmm13
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@401c000000000000-.-4 # mulsd xmm0, qword ptr [rip + 7]
    .byte 0xf2,0x41,0x0f,0x58,0xc4             # addsd xmm0, xmm12
    .byte 0x66,0x44,0x0f,0x2e,0xd0             # ucomisd xmm10, xmm0
    jae .LBB2_29
    .byte 0x66,0x41,0x0f,0x2e,0xc6             # ucomisd xmm0, xmm14
    jb .LBB2_35
.LBB2_42:
    .byte 0x89,0xeb                            # mov ebx, ebp
    jmp .LBB2_29
.LBB2_43:
    .byte 0x83,0xbc,0x24,0xcc,0x00,0x00,0x00,0x02 # cmp dword ptr [rsp + 204], 2
    ja .LBB2_47
    .byte 0x66,0x45,0x0f,0x2e,0xc5             # ucomisd xmm8, xmm13
    jbe .LBB2_56
    .byte 0x66,0x44,0x0f,0x2e,0x94,0x24,0xd0,0x01,0x00,0x00 # ucomisd xmm10, qword ptr [rsp + 464]
    .byte 0x8b,0x44,0x24,0x60                  # mov eax, dword ptr [rsp + 96]
    .byte 0x0f,0x43,0xc3                       # cmovae eax, ebx
    .byte 0xf6,0x84,0x24,0xb4,0x00,0x00,0x00,0x01 # test byte ptr [rsp + 180], 1
    jne .LBB2_58
    .byte 0x89,0xd8                            # mov eax, ebx
    .byte 0x25,0xff,0x00,0xff,0x00             # and eax, 16711935
    .byte 0x8b,0x4c,0x24,0x58                  # mov ecx, dword ptr [rsp + 88]
    .byte 0x0f,0xaf,0xc1                       # imul eax, ecx
    .byte 0x03,0x84,0x24,0xa8,0x00,0x00,0x00   # add eax, dword ptr [rsp + 168]
    .byte 0xc1,0xe8,0x08                       # shr eax, 8
    .byte 0x81,0xe3,0x00,0xff,0x00,0x00        # and ebx, 65280
    .byte 0x0f,0xaf,0xd9                       # imul ebx, ecx
    .byte 0x03,0x9c,0x24,0xa4,0x00,0x00,0x00   # add ebx, dword ptr [rsp + 164]
    .byte 0xc1,0xeb,0x08                       # shr ebx, 8
    .byte 0x25,0xff,0x00,0xff,0x00             # and eax, 16711935
    .byte 0x81,0xe3,0x00,0xff,0x00,0x00        # and ebx, 65280
    .byte 0x01,0xd8                            # add eax, ebx
    .byte 0x05,0x00,0x00,0x00,0xff             # add eax, -16777216
    .byte 0x42,0x89,0x04,0xb7                  # mov dword ptr [rdi + 4*r14], eax
    jmp .LBB2_30
.LBB2_47:
    .byte 0x66,0x0f,0x28,0x94,0x24,0xf0,0x02,0x00,0x00 # movapd xmm2, xmmword ptr [rsp + 752]
    .byte 0x41,0x83,0xfd,0x07                  # cmp r13d, 7
    je .LBB2_51
    .byte 0x41,0x83,0xfd,0x52                  # cmp r13d, 82
    je .LBB2_50
    .byte 0x41,0x83,0xfd,0x08                  # cmp r13d, 8
    jne .LBB2_84
.LBB2_50:
    .byte 0x66,0x0f,0x28,0x94,0x24,0x60,0x03,0x00,0x00 # movapd xmm2, xmmword ptr [rsp + 864]
.LBB2_51:
    .byte 0x49,0x89,0xfd                       # mov r13, rdi
    .byte 0xf2,0x0f,0x58,0xd2                  # addsd xmm2, xmm2
    .byte 0x66,0x0f,0x28,0x8c,0x24,0x80,0x03,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 896]
    .byte 0xf2,0x0f,0x10,0xc8                  # movsd xmm1, xmm0
    .byte 0x66,0x0f,0x14,0xd2                  # unpcklpd xmm2, xmm2
    .byte 0x66,0x0f,0x5e,0xca                  # divpd xmm1, xmm2
    .byte 0x66,0x0f,0x58,0x0d ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # addpd xmm1, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0x66,0x0f,0x28,0x15 ; .long __xmm@3ff00000000000003ff0000000000000-.-4 # movapd xmm2, xmmword ptr [rip + __xmm@3ff00000000000003ff0000000000000]
    .byte 0x66,0x0f,0xc2,0xd1,0x02             # cmplepd xmm2, xmm1
    .byte 0x66,0x0f,0x28,0xd9                  # movapd xmm3, xmm1
    .byte 0x66,0x0f,0x57,0xe4                  # xorpd xmm4, xmm4
    .byte 0x66,0x0f,0xc2,0xdc,0x01             # cmpltpd xmm3, xmm4
    .byte 0x0f,0xc6,0xd3,0x88                  # shufps xmm2, xmm3, 136
    .byte 0x0f,0x50,0xc2                       # movmskps eax, xmm2
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB2_53
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x15,0xd1                  # unpckhpd xmm2, xmm1
    .byte 0xf2,0x0f,0x59,0x54,0x24,0x40        # mulsd xmm2, qword ptr [rsp + 64]
    .byte 0xf2,0x48,0x0f,0x2c,0xc2             # cvttsd2si rax, xmm2
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xf9,0x3f                  # sar rcx, 63
    .byte 0xf2,0x0f,0x5c,0x15 ; .long __real@43e0000000000000-.-4 # subsd xmm2, qword ptr [rip + 9.22337203685478e+18]
    .byte 0xf2,0x48,0x0f,0x2c,0xd2             # cvttsd2si rdx, xmm2
    .byte 0x48,0x21,0xca                       # and rdx, rcx
    .byte 0x48,0x09,0xc2                       # or rdx, rax
    .byte 0xf2,0x41,0x0f,0x59,0xcf             # mulsd xmm1, xmm15
    .byte 0xf2,0x0f,0x2c,0xc1                  # cvttsd2si eax, xmm1
    .byte 0x49,0x0f,0xaf,0xd4                  # imul rdx, r12
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8d,0x0c,0x91                  # lea rcx, [rcx + 4*rdx]
    .byte 0x8b,0x2c,0x81                       # mov ebp, dword ptr [rcx + 4*rax]
.LBB2_53:
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0x83,0xbc,0x24,0x30,0x01,0x00,0x00,0x52 # cmp dword ptr [rsp + 304], 82
    jne .LBB2_83
    .byte 0x45,0x89,0xd9                       # mov r9d, r11d
    .byte 0xf2,0x0f,0x5e,0x84,0x24,0xe0,0x02,0x00,0x00 # divsd xmm0, qword ptr [rsp + 736]
    .byte 0xf2,0x41,0x0f,0x58,0xc0             # addsd xmm0, xmm8
    .byte 0x66,0x41,0x0f,0x28,0xce             # movapd xmm1, xmm14
    .byte 0xf2,0x0f,0xc2,0xc8,0x02             # cmplesd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0xf2,0x41,0x0f,0xc2,0xd2,0x01        # cmpltsd xmm2, xmm10
    .byte 0x66,0x0f,0x56,0xd1                  # orpd xmm2, xmm1
    .byte 0x66,0x0f,0x7e,0xd0                  # movd eax, xmm2
    .byte 0x0a,0x84,0x24,0xc4,0x00,0x00,0x00   # or al, byte ptr [rsp + 196]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4d,0x89,0xd3                       # mov r11, r10
    .byte 0xa8,0x01                            # test al, 1
    jne .LBB2_93
    .byte 0xf2,0x41,0x0f,0x59,0xc7             # mulsd xmm0, xmm15
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0x68,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 616]
    .byte 0x8b,0x1c,0x81                       # mov ebx, dword ptr [rcx + 4*rax]
    jmp .LBB2_93
.LBB2_56:
    .byte 0x66,0x44,0x0f,0x2e,0x94,0x24,0x10,0x01,0x00,0x00 # ucomisd xmm10, qword ptr [rsp + 272]
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x0f,0x43,0x44,0x24,0x60             # cmovae eax, dword ptr [rsp + 96]
    .byte 0xf6,0x84,0x24,0xb8,0x00,0x00,0x00,0x01 # test byte ptr [rsp + 184], 1
    jne .LBB2_58
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x25,0xff,0x00,0xff,0x00             # and eax, 16711935
    .byte 0x48,0x8b,0x8c,0x24,0x38,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 568]
    .byte 0x0f,0xaf,0xc1                       # imul eax, ecx
    .byte 0x03,0x84,0x24,0x90,0x00,0x00,0x00   # add eax, dword ptr [rsp + 144]
    .byte 0xc1,0xe8,0x08                       # shr eax, 8
    .byte 0x81,0xe5,0x00,0xff,0x00,0x00        # and ebp, 65280
    .byte 0x0f,0xaf,0xe9                       # imul ebp, ecx
    .byte 0x03,0xac,0x24,0xac,0x00,0x00,0x00   # add ebp, dword ptr [rsp + 172]
    .byte 0xc1,0xed,0x08                       # shr ebp, 8
    .byte 0x25,0xff,0x00,0xff,0x00             # and eax, 16711935
    .byte 0x81,0xe5,0x00,0xff,0x00,0x00        # and ebp, 65280
    .byte 0x01,0xe8                            # add eax, ebp
    .byte 0x05,0x00,0x00,0x00,0xff             # add eax, -16777216
.LBB2_58:
    .byte 0x42,0x89,0x04,0xb7                  # mov dword ptr [rdi + 4*r14], eax
    jmp .LBB2_30
.LBB2_59:
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
    .byte 0x66,0x0f,0x54,0x0d ; .long __xmm@7fffffffffffffff7fffffffffffffff-.-4 # andpd xmm1, xmmword ptr [rip + __xmm@7fffffffffffffff7fffffffffffffff]
    .byte 0x66,0x44,0x0f,0x28,0xe1             # movapd xmm12, xmm1
    .byte 0xf2,0x45,0x0f,0x5f,0xe1             # maxsd xmm12, xmm9
    .byte 0x41,0x8d,0x42,0xff                  # lea eax, [r10 - 1]
    .byte 0x83,0xf8,0x09                       # cmp eax, 9
    ja .LBB2_110
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0xf2,0x41,0x0f,0x5d,0xd1             # minsd xmm2, xmm9
    .byte 0x48,0x8d,0x0d ; .long .LJTI2_1-.-4  # lea rcx, [rip + .LJTI2_1]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB2_61:
    .byte 0xf2,0x0f,0x58,0xc9                  # addsd xmm1, xmm1
    .byte 0xf2,0x0f,0x58,0x8c,0x24,0x30,0x03,0x00,0x00 # addsd xmm1, qword ptr [rsp + 816]
    .byte 0x66,0x44,0x0f,0x28,0xa4,0x24,0xf0,0x01,0x00,0x00 # movapd xmm12, xmmword ptr [rsp + 496]
    .byte 0xf2,0x44,0x0f,0x5f,0xe1             # maxsd xmm12, xmm1
    .byte 0xf2,0x44,0x0f,0x5e,0x25 ; .long __real@4008000000000000-.-4 # divsd xmm12, qword ptr [rip + 3]
    jmp .LBB2_110
.LBB2_62:
    .byte 0x80,0x7c,0x24,0x2f,0x00             # cmp byte ptr [rsp + 47], 0
    jne .LBB2_64
    .byte 0xf2,0x0f,0x10,0x84,0x24,0xf0,0x00,0x00,0x00 # movsd xmm0, qword ptr [rsp + 240]
    # xmm0 = mem[0],zero
    .byte 0xf2,0x0f,0x5c,0xc8                  # subsd xmm1, xmm0
    .byte 0xf2,0x0f,0x5e,0x4c,0x24,0x68        # divsd xmm1, qword ptr [rsp + 104]
    .byte 0xf2,0x0f,0x58,0xc8                  # addsd xmm1, xmm0
.LBB2_64:
    .byte 0x45,0x84,0xdb                       # test r11b, r11b
    .byte 0x0f,0x45,0xdd                       # cmovne ebx, ebp
    .byte 0x66,0x41,0x0f,0x28,0xc6             # movapd xmm0, xmm14
    .byte 0xf2,0x0f,0xc2,0xc1,0x02             # cmplesd xmm0, xmm1
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0xf2,0x41,0x0f,0xc2,0xd2,0x01        # cmpltsd xmm2, xmm10
    .byte 0x66,0x0f,0x56,0xd0                  # orpd xmm2, xmm0
    .byte 0x66,0x0f,0x7e,0xd0                  # movd eax, xmm2
    .byte 0x0a,0x84,0x24,0xc8,0x00,0x00,0x00   # or al, byte ptr [rsp + 200]
    .byte 0xa8,0x01                            # test al, 1
    jne .LBB2_29
    .byte 0xf2,0x41,0x0f,0x59,0xcf             # mulsd xmm1, xmm15
    .byte 0xf2,0x0f,0x2c,0xc1                  # cvttsd2si eax, xmm1
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0x8b,0x1c,0x81                       # mov ebx, dword ptr [rcx + 4*rax]
    jmp .LBB2_29
.LBB2_66:
    .byte 0x66,0x44,0x0f,0x28,0xa4,0x24,0xc0,0x01,0x00,0x00 # movapd xmm12, xmmword ptr [rsp + 448]
    .byte 0xf2,0x45,0x0f,0xc2,0xe2,0x04        # cmpneqsd xmm12, xmm10
    .byte 0x66,0x41,0x0f,0x28,0xc4             # movapd xmm0, xmm12
    .byte 0x66,0x0f,0x54,0xc6                  # andpd xmm0, xmm6
    .byte 0x66,0x44,0x0f,0x55,0xe1             # andnpd xmm12, xmm1
    .byte 0x66,0x44,0x0f,0x56,0xe0             # orpd xmm12, xmm0
    .byte 0xf2,0x44,0x0f,0x59,0x64,0x24,0x78   # mulsd xmm12, qword ptr [rsp + 120]
    jmp .LBB2_109
.LBB2_67:
    .byte 0xf2,0x0f,0x59,0x84,0x24,0xd0,0x00,0x00,0x00 # mulsd xmm0, qword ptr [rsp + 208]
    .byte 0x66,0x0f,0x28,0x8c,0x24,0x70,0x01,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 368]
    .byte 0xe8 ; .long atan2-.-4               # call atan2
    .byte 0x66,0x44,0x0f,0x28,0xe0             # movapd xmm12, xmm0
    .byte 0xf2,0x44,0x0f,0x5e,0x25 ; .long __real@401921fb54442d18-.-4 # divsd xmm12, qword ptr [rip + 6.28318530717959]
    .byte 0x41,0x81,0xfd,0x96,0x00,0x00,0x00   # cmp r13d, 150
    jne .LBB2_97
    .byte 0x66,0x44,0x0f,0x54,0x25 ; .long __xmm@7fffffffffffffff7fffffffffffffff-.-4 # andpd xmm12, xmmword ptr [rip + __xmm@7fffffffffffffff7fffffffffffffff]
    .byte 0xf2,0x45,0x0f,0x58,0xe4             # addsd xmm12, xmm12
    jmp .LBB2_98
.LBB2_69:
    .byte 0x41,0x83,0xfa,0x01                  # cmp r10d, 1
    je .LBB2_114
    .byte 0x41,0x83,0xfa,0x02                  # cmp r10d, 2
    je .LBB2_112
    .byte 0x41,0x83,0xfa,0x04                  # cmp r10d, 4
    jne .LBB2_115
    .byte 0x66,0x0f,0x28,0x84,0x24,0x90,0x02,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 656]
    .byte 0xf2,0x41,0x0f,0x59,0xc5             # mulsd xmm0, xmm13
    .byte 0xf2,0x0f,0x58,0xc1                  # addsd xmm0, xmm1
    .byte 0x66,0x41,0x0f,0x28,0xce             # movapd xmm1, xmm14
    .byte 0xf2,0x0f,0xc2,0xc8,0x02             # cmplesd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0xf2,0x41,0x0f,0xc2,0xd2,0x01        # cmpltsd xmm2, xmm10
    .byte 0x66,0x0f,0x56,0xd1                  # orpd xmm2, xmm1
    .byte 0x66,0x0f,0x7e,0xd0                  # movd eax, xmm2
    .byte 0x0a,0x44,0x24,0x5c                  # or al, byte ptr [rsp + 92]
    .byte 0xa8,0x01                            # test al, 1
    jne .LBB2_75
    .byte 0xf2,0x41,0x0f,0x59,0xc7             # mulsd xmm0, xmm15
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0x08,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 264]
    jmp .LBB2_74
.LBB2_76:
    .byte 0x41,0x81,0xfd,0x85,0x00,0x00,0x00   # cmp r13d, 133
    jb .LBB2_99
    .byte 0xf2,0x0f,0x58,0x84,0x24,0x20,0x01,0x00,0x00 # addsd xmm0, qword ptr [rsp + 288]
    .byte 0x66,0x0f,0x54,0x05 ; .long __xmm@7fffffffffffffff7fffffffffffffff-.-4 # andpd xmm0, xmmword ptr [rip + __xmm@7fffffffffffffff7fffffffffffffff]
    .byte 0xf2,0x41,0x0f,0x59,0xc0             # mulsd xmm0, xmm8
    .byte 0x66,0x44,0x0f,0x28,0xe0             # movapd xmm12, xmm0
    jmp .LBB2_110
.LBB2_78:
    .byte 0x66,0x44,0x0f,0x28,0xe1             # movapd xmm12, xmm1
    .byte 0xf2,0x44,0x0f,0x59,0x64,0x24,0x78   # mulsd xmm12, qword ptr [rsp + 120]
    .byte 0xf2,0x41,0x0f,0x2c,0xc4             # cvttsd2si eax, xmm12
    .byte 0x41,0x81,0xfd,0x8a,0x00,0x00,0x00   # cmp r13d, 138
    ja .LBB2_104
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x01,0xc1                            # add ecx, eax
    .byte 0x83,0xe1,0x01                       # and ecx, 1
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc1                  # cvtsi2sd xmm0, ecx
    .byte 0xf2,0x44,0x0f,0x58,0xe0             # addsd xmm12, xmm0
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0xf2,0x44,0x0f,0x5c,0xe0             # subsd xmm12, xmm0
    .byte 0xf2,0x45,0x0f,0x59,0xe0             # mulsd xmm12, xmm8
    jmp .LBB2_110
.LBB2_80:
    .byte 0x41,0x83,0xfa,0x01                  # cmp r10d, 1
    jne .LBB2_106
    .byte 0x66,0x0f,0x28,0x8c,0x24,0x50,0x01,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 336]
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0x94,0x24,0x60,0x01,0x00,0x00 # movapd xmm2, xmmword ptr [rsp + 352]
    .byte 0x66,0x0f,0x14,0xd1                  # unpcklpd xmm2, xmm1
    .byte 0x66,0x0f,0x14,0x84,0x24,0xd0,0x00,0x00,0x00 # unpcklpd xmm0, xmmword ptr [rsp + 208]
    # xmm0 = xmm0[0],mem[0]
    .byte 0x66,0x0f,0x59,0xc2                  # mulpd xmm0, xmm2
    .byte 0x66,0x0f,0x58,0x84,0x24,0x50,0x03,0x00,0x00 # addpd xmm0, xmmword ptr [rsp + 848]
    .byte 0x66,0x0f,0x5e,0x84,0x24,0x10,0x03,0x00,0x00 # divpd xmm0, xmmword ptr [rsp + 784]
    .byte 0x66,0x0f,0x58,0x05 ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # addpd xmm0, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0x66,0x0f,0x28,0x0d ; .long __xmm@3ff00000000000003ff0000000000000-.-4 # movapd xmm1, xmmword ptr [rip + __xmm@3ff00000000000003ff0000000000000]
    .byte 0x66,0x0f,0xc2,0xc8,0x02             # cmplepd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x57,0xdb                  # xorpd xmm3, xmm3
    .byte 0x66,0x0f,0xc2,0xd3,0x01             # cmpltpd xmm2, xmm3
    .byte 0x0f,0xc6,0xca,0x88                  # shufps xmm1, xmm2, 136
    .byte 0x0f,0x50,0xc1                       # movmskps eax, xmm1
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB2_29
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
    .byte 0x66,0x0f,0x15,0xc8                  # unpckhpd xmm1, xmm0
    .byte 0xf2,0x0f,0x59,0x4c,0x24,0x40        # mulsd xmm1, qword ptr [rsp + 64]
    .byte 0xf2,0x48,0x0f,0x2c,0xc1             # cvttsd2si rax, xmm1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xf9,0x3f                  # sar rcx, 63
    .byte 0xf2,0x0f,0x5c,0x0d ; .long __real@43e0000000000000-.-4 # subsd xmm1, qword ptr [rip + 9.22337203685478e+18]
    .byte 0xf2,0x48,0x0f,0x2c,0xd1             # cvttsd2si rdx, xmm1
    .byte 0x48,0x21,0xca                       # and rdx, rcx
    .byte 0x48,0x09,0xc2                       # or rdx, rax
    .byte 0xf2,0x41,0x0f,0x59,0xc7             # mulsd xmm0, xmm15
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x49,0x0f,0xaf,0xd4                  # imul rdx, r12
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8d,0x0c,0x91                  # lea rcx, [rcx + 4*rdx]
    .byte 0x8b,0x1c,0x81                       # mov ebx, dword ptr [rcx + 4*rax]
    jmp .LBB2_29
.LBB2_83:
    .byte 0x45,0x89,0xd9                       # mov r9d, r11d
    .byte 0x4d,0x89,0xd3                       # mov r11, r10
    jmp .LBB2_93
.LBB2_84:
    .byte 0x49,0x89,0xfd                       # mov r13, rdi
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0x45,0x89,0xd9                       # mov r9d, r11d
    .byte 0x4d,0x89,0xd3                       # mov r11, r10
    .byte 0x83,0xbc,0x24,0xa0,0x00,0x00,0x00,0x01 # cmp dword ptr [rsp + 160], 1
    ja .LBB2_93
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x66,0x41,0x0f,0x2e,0xf6             # ucomisd xmm6, xmm14
    .byte 0xbb,0x00,0x00,0x00,0x00             # mov ebx, 0
    jae .LBB2_89
    .byte 0x66,0x0f,0x28,0x84,0x24,0x80,0x01,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 384]
    .byte 0xf2,0x0f,0x58,0xc1                  # addsd xmm0, xmm1
    .byte 0x66,0x44,0x0f,0x2e,0xd0             # ucomisd xmm10, xmm0
    .byte 0xbb,0x00,0x00,0x00,0x00             # mov ebx, 0
    ja .LBB2_89
    .byte 0x66,0x41,0x0f,0x2e,0xc6             # ucomisd xmm0, xmm14
    .byte 0xbb,0x00,0x00,0x00,0x00             # mov ebx, 0
    jae .LBB2_89
    .byte 0xf2,0x41,0x0f,0x59,0xc7             # mulsd xmm0, xmm15
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0x58,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 600]
    .byte 0x8b,0x1c,0x81                       # mov ebx, dword ptr [rcx + 4*rax]
.LBB2_89:
    .byte 0x66,0x41,0x0f,0x2e,0xf6             # ucomisd xmm6, xmm14
    jae .LBB2_93
    .byte 0x66,0x0f,0x28,0x84,0x24,0x00,0x03,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 768]
    .byte 0xf2,0x0f,0x59,0x84,0x24,0xe0,0x01,0x00,0x00 # mulsd xmm0, qword ptr [rsp + 480]
    .byte 0xf2,0x0f,0x58,0xc1                  # addsd xmm0, xmm1
    .byte 0x66,0x44,0x0f,0x2e,0xd0             # ucomisd xmm10, xmm0
    ja .LBB2_93
    .byte 0x66,0x41,0x0f,0x2e,0xc6             # ucomisd xmm0, xmm14
    jae .LBB2_93
    .byte 0xf2,0x41,0x0f,0x59,0xc7             # mulsd xmm0, xmm15
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0x50,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 592]
    .byte 0x8b,0x2c,0x81                       # mov ebp, dword ptr [rcx + 4*rax]
.LBB2_93:
    .byte 0x89,0xd9                            # mov ecx, ebx
    .byte 0x81,0xe1,0xff,0x00,0xff,0x00        # and ecx, 16711935
    .byte 0x44,0x8b,0x54,0x24,0x64             # mov r10d, dword ptr [rsp + 100]
    .byte 0x41,0x0f,0xaf,0xca                  # imul ecx, r10d
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x25,0xff,0x00,0xff,0x00             # and eax, 16711935
    .byte 0x48,0x8b,0x94,0x24,0x28,0x01,0x00,0x00 # mov rdx, qword ptr [rsp + 296]
    .byte 0x0f,0xaf,0xc2                       # imul eax, edx
    .byte 0x01,0xc8                            # add eax, ecx
    .byte 0xc1,0xe8,0x08                       # shr eax, 8
    .byte 0x81,0xe3,0x00,0xff,0x00,0x00        # and ebx, 65280
    .byte 0x41,0x0f,0xaf,0xda                  # imul ebx, r10d
    .byte 0x81,0xe5,0x00,0xff,0x00,0x00        # and ebp, 65280
    .byte 0x0f,0xaf,0xea                       # imul ebp, edx
    .byte 0x01,0xdd                            # add ebp, ebx
    .byte 0xc1,0xed,0x08                       # shr ebp, 8
    .byte 0x25,0xff,0x00,0xff,0x00             # and eax, 16711935
    .byte 0x81,0xe5,0x00,0xff,0x00,0x00        # and ebp, 65280
    .byte 0x8d,0x0c,0x28                       # lea ecx, [rax + rbp]
    .byte 0x81,0xc1,0x00,0x00,0x00,0xff        # add ecx, -16777216
    .byte 0x43,0x89,0x4c,0xb5,0x00             # mov dword ptr [r13 + 4*r14], ecx
    .byte 0x48,0x8b,0x94,0x24,0x30,0x01,0x00,0x00 # mov rdx, qword ptr [rsp + 304]
    .byte 0x83,0xfa,0x06                       # cmp edx, 6
    .byte 0x4d,0x89,0xda                       # mov r10, r11
    .byte 0x45,0x89,0xcb                       # mov r11d, r9d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x4c,0x89,0xef                       # mov rdi, r13
    .byte 0x49,0x89,0xd5                       # mov r13, rdx
    jne .LBB2_30
    .byte 0x66,0x44,0x0f,0x2e,0x94,0x24,0x18,0x01,0x00,0x00 # ucomisd xmm10, qword ptr [rsp + 280]
    .byte 0xba,0xff,0xff,0xff,0x00             # mov edx, 16777215
    .byte 0x0f,0x42,0xca                       # cmovb ecx, edx
    .byte 0xf6,0x84,0x24,0xbc,0x00,0x00,0x00,0x01 # test byte ptr [rsp + 188], 1
    jne .LBB2_96
    .byte 0x8b,0x8c,0x24,0x9c,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 156]
    .byte 0x0f,0xaf,0xc1                       # imul eax, ecx
    .byte 0x03,0x84,0x24,0x98,0x00,0x00,0x00   # add eax, dword ptr [rsp + 152]
    .byte 0xc1,0xe8,0x08                       # shr eax, 8
    .byte 0x0f,0xaf,0xe9                       # imul ebp, ecx
    .byte 0x03,0xac,0x24,0x94,0x00,0x00,0x00   # add ebp, dword ptr [rsp + 148]
    .byte 0xc1,0xed,0x08                       # shr ebp, 8
    .byte 0x25,0xff,0x00,0xff,0x00             # and eax, 16711935
    .byte 0x81,0xe5,0x00,0xff,0x00,0x00        # and ebp, 65280
    .byte 0x8d,0x0c,0x28                       # lea ecx, [rax + rbp]
    .byte 0x81,0xc1,0x00,0x00,0x00,0xff        # add ecx, -16777216
.LBB2_96:
    .byte 0x42,0x89,0x0c,0xb7                  # mov dword ptr [rdi + 4*r14], ecx
    jmp .LBB2_30
.LBB2_97:
    .byte 0xf2,0x44,0x0f,0x59,0x64,0x24,0x78   # mulsd xmm12, qword ptr [rsp + 120]
    .byte 0x66,0x41,0x0f,0x28,0xc4             # movapd xmm0, xmm12
    .byte 0xe8 ; .long floor-.-4               # call floor
    .byte 0xf2,0x44,0x0f,0x5c,0xe0             # subsd xmm12, xmm0
.LBB2_98:
    .byte 0x4c,0x8b,0x4c,0x24,0x38             # mov r9, qword ptr [rsp + 56]
    .byte 0x4c,0x8b,0x54,0x24,0x30             # mov r10, qword ptr [rsp + 48]
    .byte 0x44,0x0f,0xb6,0x5c,0x24,0x2d        # movzx r11d, byte ptr [rsp + 45]
    .byte 0x44,0x0f,0xb6,0x44,0x24,0x2c        # movzx r8d, byte ptr [rsp + 44]
    jmp .LBB2_110
.LBB2_99:
    .byte 0x41,0x81,0xfd,0x83,0x00,0x00,0x00   # cmp r13d, 131
    jb .LBB2_117
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0xf2,0x41,0x0f,0xc2,0xd2,0x01        # cmpltsd xmm2, xmm10
    .byte 0x66,0x0f,0x28,0xda                  # movapd xmm3, xmm2
    .byte 0x66,0x0f,0x28,0xa4,0x24,0xa0,0x01,0x00,0x00 # movapd xmm4, xmmword ptr [rsp + 416]
    .byte 0x66,0x0f,0x54,0xdc                  # andpd xmm3, xmm4
    .byte 0x66,0x0f,0x55,0x94,0x24,0xc0,0x02,0x00,0x00 # andnpd xmm2, xmmword ptr [rsp + 704]
    .byte 0x66,0x0f,0x56,0xd3                  # orpd xmm2, xmm3
    .byte 0xf2,0x41,0x0f,0x59,0xd0             # mulsd xmm2, xmm8
    .byte 0x66,0x0f,0x54,0x05 ; .long __xmm@7fffffffffffffff7fffffffffffffff-.-4 # andpd xmm0, xmmword ptr [rip + __xmm@7fffffffffffffff7fffffffffffffff]
    .byte 0x66,0x0f,0x2e,0xe0                  # ucomisd xmm4, xmm0
    ja .LBB2_119
    .byte 0x66,0x41,0x0f,0x2e,0xe1             # ucomisd xmm4, xmm9
    ja .LBB2_119
    .byte 0xf2,0x0f,0x58,0xd1                  # addsd xmm2, xmm1
    .byte 0x66,0x41,0x0f,0x28,0xc6             # movapd xmm0, xmm14
    .byte 0xf2,0x0f,0xc2,0xc2,0x02             # cmplesd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xca                  # movapd xmm1, xmm2
    .byte 0xf2,0x41,0x0f,0xc2,0xca,0x01        # cmpltsd xmm1, xmm10
    .byte 0x66,0x0f,0x56,0xc8                  # orpd xmm1, xmm0
    .byte 0x66,0x0f,0x7e,0xc8                  # movd eax, xmm1
    .byte 0x0a,0x84,0x24,0xb0,0x00,0x00,0x00   # or al, byte ptr [rsp + 176]
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0xa8,0x01                            # test al, 1
    jne .LBB2_75
    .byte 0xf2,0x41,0x0f,0x59,0xd7             # mulsd xmm2, xmm15
    .byte 0xf2,0x0f,0x2c,0xc2                  # cvttsd2si eax, xmm2
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0x48,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 584]
    jmp .LBB2_74
.LBB2_104:
    .byte 0x41,0x81,0xfd,0x8c,0x00,0x00,0x00   # cmp r13d, 140
    ja .LBB2_120
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x01,0xc1                            # add ecx, eax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc1                  # cvtsi2sd xmm0, ecx
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x0f,0x2a,0xc8                  # cvtsi2sd xmm1, eax
    .byte 0xf2,0x44,0x0f,0x5c,0xe1             # subsd xmm12, xmm1
    .byte 0xf2,0x44,0x0f,0x58,0xa4,0x24,0xd0,0x02,0x00,0x00 # addsd xmm12, qword ptr [rsp + 720]
    .byte 0xf2,0x44,0x0f,0x5c,0xa4,0x24,0x40,0x03,0x00,0x00 # subsd xmm12, qword ptr [rsp + 832]
    .byte 0xf2,0x45,0x0f,0x59,0xe0             # mulsd xmm12, xmm8
    .byte 0xf2,0x44,0x0f,0x58,0xe0             # addsd xmm12, xmm0
    .byte 0xf2,0x44,0x0f,0x5e,0xa4,0x24,0x30,0x02,0x00,0x00 # divsd xmm12, qword ptr [rsp + 560]
    jmp .LBB2_110
.LBB2_106:
    .byte 0xf2,0x0f,0x10,0x15 ; .long __real@3f1a36e2eb1c432d-.-4 # movsd xmm2, qword ptr [rip + 0.0001]
    .byte 0x66,0x0f,0x2e,0x94,0x24,0x40,0x01,0x00,0x00 # ucomisd xmm2, qword ptr [rsp + 320]
    jbe .LBB2_127
    .byte 0x42,0xc7,0x04,0xb7,0x00,0x00,0x00,0x00 # mov dword ptr [rdi + 4*r14], 0
    jmp .LBB2_30
.LBB2_108:
    .byte 0xf2,0x45,0x0f,0x58,0xe4             # addsd xmm12, xmm12
.LBB2_109:
    .byte 0x66,0x41,0x0f,0x28,0xc4             # movapd xmm0, xmm12
    .byte 0xe8 ; .long floor-.-4               # call floor
    .byte 0x44,0x0f,0xb6,0x44,0x24,0x2c        # movzx r8d, byte ptr [rsp + 44]
    .byte 0x44,0x0f,0xb6,0x5c,0x24,0x2d        # movzx r11d, byte ptr [rsp + 45]
    .byte 0x4c,0x8b,0x54,0x24,0x30             # mov r10, qword ptr [rsp + 48]
    .byte 0x4c,0x8b,0x4c,0x24,0x38             # mov r9, qword ptr [rsp + 56]
    .byte 0xf2,0x44,0x0f,0x5c,0xe0             # subsd xmm12, xmm0
    jmp .LBB2_110
.LBB2_112:
    .byte 0x66,0x0f,0x28,0x84,0x24,0x90,0x02,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 656]
    .byte 0xf2,0x41,0x0f,0x59,0xc5             # mulsd xmm0, xmm13
    .byte 0xf2,0x0f,0x58,0xc1                  # addsd xmm0, xmm1
    .byte 0x66,0x41,0x0f,0x28,0xd6             # movapd xmm2, xmm14
    .byte 0xf2,0x0f,0xc2,0xd0,0x02             # cmplesd xmm2, xmm0
    .byte 0x66,0x0f,0x28,0xd8                  # movapd xmm3, xmm0
    .byte 0xf2,0x41,0x0f,0xc2,0xda,0x01        # cmpltsd xmm3, xmm10
    .byte 0x66,0x0f,0x56,0xda                  # orpd xmm3, xmm2
    .byte 0x66,0x0f,0x7e,0xd8                  # movd eax, xmm3
    .byte 0x0a,0x44,0x24,0x5c                  # or al, byte ptr [rsp + 92]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0xa8,0x01                            # test al, 1
    jne .LBB2_115
    .byte 0xf2,0x41,0x0f,0x59,0xc7             # mulsd xmm0, xmm15
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0x08,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 264]
    .byte 0x8b,0x1c,0x81                       # mov ebx, dword ptr [rcx + 4*rax]
    jmp .LBB2_115
.LBB2_114:
    .byte 0x89,0xd8                            # mov eax, ebx
    .byte 0x25,0xff,0x00,0xff,0x00             # and eax, 16711935
    .byte 0x8b,0x4c,0x24,0x64                  # mov ecx, dword ptr [rsp + 100]
    .byte 0x0f,0xaf,0xc1                       # imul eax, ecx
    .byte 0xc1,0xe8,0x08                       # shr eax, 8
    .byte 0x81,0xe3,0x00,0xff,0x00,0x00        # and ebx, 65280
    .byte 0x0f,0xaf,0xd9                       # imul ebx, ecx
    .byte 0xc1,0xeb,0x08                       # shr ebx, 8
    .byte 0x25,0xff,0x00,0xff,0x00             # and eax, 16711935
    .byte 0x81,0xe3,0x00,0xff,0x00,0x00        # and ebx, 65280
    .byte 0x01,0xc3                            # add ebx, eax
    .byte 0x81,0xc3,0x00,0x00,0x00,0xff        # add ebx, -16777216
.LBB2_115:
    .byte 0x66,0x0f,0x28,0x84,0x24,0x80,0x00,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 128]
    .byte 0xf2,0x0f,0x59,0x84,0x24,0xe0,0x01,0x00,0x00 # mulsd xmm0, qword ptr [rsp + 480]
    .byte 0xf2,0x0f,0x58,0xc1                  # addsd xmm0, xmm1
    .byte 0x66,0x41,0x0f,0x28,0xce             # movapd xmm1, xmm14
    .byte 0xf2,0x0f,0xc2,0xc8,0x02             # cmplesd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0xf2,0x41,0x0f,0xc2,0xd2,0x01        # cmpltsd xmm2, xmm10
    .byte 0x66,0x0f,0x56,0xd1                  # orpd xmm2, xmm1
    .byte 0x66,0x0f,0x7e,0xd0                  # movd eax, xmm2
    .byte 0x0a,0x84,0x24,0xc0,0x00,0x00,0x00   # or al, byte ptr [rsp + 192]
    .byte 0xa8,0x01                            # test al, 1
    jne .LBB2_29
    .byte 0xf2,0x41,0x0f,0x59,0xc7             # mulsd xmm0, xmm15
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 608]
    .byte 0x8b,0x1c,0x81                       # mov ebx, dword ptr [rcx + 4*rax]
    jmp .LBB2_29
.LBB2_117:
    .byte 0x66,0x0f,0x28,0x94,0x24,0x80,0x00,0x00,0x00 # movapd xmm2, xmmword ptr [rsp + 128]
    .byte 0xf2,0x41,0x0f,0xc2,0xd2,0x04        # cmpneqsd xmm2, xmm10
    .byte 0x66,0x0f,0x54,0xc2                  # andpd xmm0, xmm2
    .byte 0x66,0x41,0x0f,0x55,0xd3             # andnpd xmm2, xmm11
    .byte 0x66,0x0f,0x56,0xd0                  # orpd xmm2, xmm0
    .byte 0x66,0x44,0x0f,0x28,0xe2             # movapd xmm12, xmm2
    .byte 0x66,0x44,0x0f,0x54,0x25 ; .long __xmm@7fffffffffffffff7fffffffffffffff-.-4 # andpd xmm12, xmmword ptr [rip + __xmm@7fffffffffffffff7fffffffffffffff]
    .byte 0x41,0x83,0xfa,0x02                  # cmp r10d, 2
    je .LBB2_110
    .byte 0xf2,0x44,0x0f,0x5c,0xa4,0x24,0xa0,0x01,0x00,0x00 # subsd xmm12, qword ptr [rsp + 416]
    .byte 0xf2,0x44,0x0f,0x5e,0xa4,0x24,0xe0,0x00,0x00,0x00 # divsd xmm12, qword ptr [rsp + 224]
    .byte 0x66,0x45,0x0f,0x2e,0xd4             # ucomisd xmm10, xmm12
    jbe .LBB2_146
.LBB2_119:
    .byte 0x45,0x84,0xdb                       # test r11b, r11b
    .byte 0x0f,0x45,0xeb                       # cmovne ebp, ebx
    .byte 0x42,0x89,0x2c,0xb7                  # mov dword ptr [rdi + 4*r14], ebp
    jmp .LBB2_30
.LBB2_120:
    .byte 0x41,0x81,0xfd,0x8e,0x00,0x00,0x00   # cmp r13d, 142
    ja .LBB2_134
    .byte 0x66,0x0f,0x28,0x84,0x24,0x80,0x00,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 128]
    .byte 0x66,0x41,0x0f,0x2e,0xc2             # ucomisd xmm0, xmm10
    jne .LBB2_124
    jp .LBB2_124
    .byte 0x66,0x0f,0x28,0xce                  # movapd xmm1, xmm6
.LBB2_124:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x0f,0x45,0xc1                       # cmovne eax, ecx
    .byte 0x0f,0x4a,0xc1                       # cmovp eax, ecx
    .byte 0xa8,0x01                            # test al, 1
    jne .LBB2_126
    .byte 0x66,0x41,0x0f,0x28,0xc6             # movapd xmm0, xmm14
    .byte 0xf2,0x0f,0x5c,0xc1                  # subsd xmm0, xmm1
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
.LBB2_126:
    .byte 0x66,0x44,0x0f,0x28,0xe1             # movapd xmm12, xmm1
    jmp .LBB2_110
.LBB2_127:
    .byte 0x41,0x83,0x79,0x1c,0x00             # cmp dword ptr [r9 + 28], 0
    .byte 0xf2,0x0f,0x5e,0x84,0x24,0xb0,0x02,0x00,0x00 # divsd xmm0, qword ptr [rsp + 688]
    .byte 0xf2,0x41,0x0f,0x58,0xc0             # addsd xmm0, xmm8
    .byte 0x66,0x0f,0x28,0xd6                  # movapd xmm2, xmm6
    je .LBB2_129
    .byte 0x66,0x0f,0x28,0xc1                  # movapd xmm0, xmm1
    .byte 0x66,0x0f,0x28,0x94,0x24,0x10,0x02,0x00,0x00 # movapd xmm2, xmmword ptr [rsp + 528]
.LBB2_129:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x66,0x41,0x0f,0x2e,0xd6             # ucomisd xmm2, xmm14
    jae .LBB2_58
    .byte 0x66,0x44,0x0f,0x2e,0xd2             # ucomisd xmm10, xmm2
    ja .LBB2_58
    .byte 0x66,0x44,0x0f,0x2e,0xd0             # ucomisd xmm10, xmm0
    ja .LBB2_58
    .byte 0x66,0x41,0x0f,0x2e,0xc6             # ucomisd xmm0, xmm14
    jae .LBB2_58
    .byte 0xf2,0x0f,0x59,0x54,0x24,0x40        # mulsd xmm2, qword ptr [rsp + 64]
    .byte 0xf2,0x48,0x0f,0x2c,0xc2             # cvttsd2si rax, xmm2
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xf9,0x3f                  # sar rcx, 63
    .byte 0xf2,0x0f,0x5c,0x15 ; .long __real@43e0000000000000-.-4 # subsd xmm2, qword ptr [rip + 9.22337203685478e+18]
    .byte 0xf2,0x48,0x0f,0x2c,0xd2             # cvttsd2si rdx, xmm2
    .byte 0x48,0x21,0xca                       # and rdx, rcx
    .byte 0x48,0x09,0xc2                       # or rdx, rax
    .byte 0xf2,0x41,0x0f,0x59,0xc7             # mulsd xmm0, xmm15
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x49,0x0f,0xaf,0xd4                  # imul rdx, r12
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0x28,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 552]
    .byte 0x48,0x8d,0x0c,0x91                  # lea rcx, [rcx + 4*rdx]
    .byte 0x8b,0x04,0x81                       # mov eax, dword ptr [rcx + 4*rax]
    jmp .LBB2_58
.LBB2_134:
    .byte 0x66,0x0f,0x28,0x84,0x24,0x80,0x00,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 128]
    .byte 0x66,0x41,0x0f,0x2e,0xc2             # ucomisd xmm0, xmm10
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x0f,0x45,0xc1                       # cmovne eax, ecx
    .byte 0x0f,0x4a,0xc1                       # cmovp eax, ecx
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xe9,0x10                       # shr ecx, 16
    .byte 0x31,0xc1                            # xor ecx, eax
    .byte 0x69,0xc1,0x2d,0x35,0xeb,0x7f        # imul eax, ecx, 2146121005
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xe9,0x0f                       # shr ecx, 15
    .byte 0x31,0xc1                            # xor ecx, eax
    .byte 0x69,0xc1,0x8b,0xa6,0x6c,0x84        # imul eax, ecx, -2073254261
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xe9,0x10                       # shr ecx, 16
    .byte 0x31,0xc1                            # xor ecx, eax
    .byte 0x45,0x0f,0x57,0xe4                  # xorps xmm12, xmm12
    .byte 0xf2,0x4c,0x0f,0x2a,0xe1             # cvtsi2sd xmm12, rcx
    .byte 0xf2,0x44,0x0f,0x59,0x25 ; .long __real@3df0000000000000-.-4 # mulsd xmm12, qword ptr [rip + 2.3283064365387e-10]
    jmp .LBB2_110
.LBB2_135:
    .byte 0x66,0x45,0x0f,0x28,0xe1             # movapd xmm12, xmm9
    .byte 0xf2,0x44,0x0f,0x58,0xe1             # addsd xmm12, xmm1
    .byte 0xf2,0x45,0x0f,0x59,0xe0             # mulsd xmm12, xmm8
    jmp .LBB2_110
.LBB2_136:
    .byte 0xf2,0x0f,0x59,0xc0                  # mulsd xmm0, xmm0
    .byte 0xf2,0x0f,0x59,0xc1                  # mulsd xmm0, xmm1
    .byte 0xf2,0x0f,0x59,0xc1                  # mulsd xmm0, xmm1
    .byte 0xf2,0x0f,0x58,0x84,0x24,0x00,0x02,0x00,0x00 # addsd xmm0, qword ptr [rsp + 512]
    .byte 0xf2,0x41,0x0f,0x59,0xc0             # mulsd xmm0, xmm8
    .byte 0x66,0x41,0x0f,0x2e,0xc2             # ucomisd xmm0, xmm10
    jb .LBB2_157
    .byte 0xf2,0x0f,0x51,0xc0                  # sqrtsd xmm0, xmm0
    .byte 0x66,0x41,0x0f,0x2e,0xc2             # ucomisd xmm0, xmm10
    jae .LBB2_158
.LBB2_138:
    .byte 0xe8 ; .long sqrt-.-4                # call sqrt
    .byte 0x66,0x44,0x0f,0x28,0xe0             # movapd xmm12, xmm0
    jmp .LBB2_98
.LBB2_139:
    .byte 0xf2,0x0f,0x59,0xc0                  # mulsd xmm0, xmm0
    .byte 0x66,0x0f,0x28,0x8c,0x24,0xd0,0x00,0x00,0x00 # movapd xmm1, xmmword ptr [rsp + 208]
    .byte 0xf2,0x0f,0x59,0xc1                  # mulsd xmm0, xmm1
    .byte 0xf2,0x0f,0x59,0xc1                  # mulsd xmm0, xmm1
    .byte 0xf2,0x0f,0x58,0x84,0x24,0xa0,0x02,0x00,0x00 # addsd xmm0, qword ptr [rsp + 672]
    .byte 0xf2,0x0f,0x5e,0x84,0x24,0x80,0x02,0x00,0x00 # divsd xmm0, qword ptr [rsp + 640]
    .byte 0x66,0x41,0x0f,0x2e,0xc2             # ucomisd xmm0, xmm10
    jb .LBB2_142
.LBB2_140:
    .byte 0x45,0x0f,0x57,0xe4                  # xorps xmm12, xmm12
    .byte 0xf2,0x44,0x0f,0x51,0xe0             # sqrtsd xmm12, xmm0
    jmp .LBB2_110
.LBB2_141:
    .byte 0xf2,0x0f,0x59,0xc0                  # mulsd xmm0, xmm0
    .byte 0xf2,0x0f,0x58,0x84,0x24,0xa0,0x02,0x00,0x00 # addsd xmm0, qword ptr [rsp + 672]
    .byte 0xf2,0x41,0x0f,0x59,0xc0             # mulsd xmm0, xmm8
    .byte 0x66,0x41,0x0f,0x2e,0xc2             # ucomisd xmm0, xmm10
    jae .LBB2_140
.LBB2_142:
    .byte 0xe8 ; .long sqrt-.-4                # call sqrt
    .byte 0x44,0x0f,0xb6,0x44,0x24,0x2c        # movzx r8d, byte ptr [rsp + 44]
    .byte 0x44,0x0f,0xb6,0x5c,0x24,0x2d        # movzx r11d, byte ptr [rsp + 45]
    .byte 0x4c,0x8b,0x54,0x24,0x30             # mov r10, qword ptr [rsp + 48]
    .byte 0x4c,0x8b,0x4c,0x24,0x38             # mov r9, qword ptr [rsp + 56]
    .byte 0x66,0x44,0x0f,0x28,0xe0             # movapd xmm12, xmm0
    jmp .LBB2_110
.LBB2_143:
    .byte 0xf2,0x0f,0x59,0x15 ; .long __real@3fda827b6fe2e6eb-.-4 # mulsd xmm2, qword ptr [rip + 0.414214]
    .byte 0xf2,0x41,0x0f,0x58,0xd4             # addsd xmm2, xmm12
    .byte 0xf2,0x0f,0x5e,0x15 ; .long __real@3ff6a09edbf8b9bb-.-4 # divsd xmm2, qword ptr [rip + 1.414214]
    jmp .LBB2_145
.LBB2_144:
    .byte 0xf2,0x0f,0x59,0x15 ; .long __real@3ffb333333333333-.-4 # mulsd xmm2, qword ptr [rip + 1.7]
    .byte 0xf2,0x41,0x0f,0x58,0xd4             # addsd xmm2, xmm12
    .byte 0xf2,0x0f,0x5e,0x15 ; .long __real@400599999999999a-.-4 # divsd xmm2, qword ptr [rip + 2.7]
.LBB2_145:
    .byte 0x66,0x44,0x0f,0x28,0xe2             # movapd xmm12, xmm2
.LBB2_110:
    .byte 0x45,0x84,0xdb                       # test r11b, r11b
    je .LBB2_28
    .byte 0x66,0x41,0x0f,0x28,0xc6             # movapd xmm0, xmm14
    .byte 0xf2,0x41,0x0f,0x5c,0xc4             # subsd xmm0, xmm12
    .byte 0x66,0x44,0x0f,0x28,0xe0             # movapd xmm12, xmm0
    jmp .LBB2_28
.LBB2_146:
    .byte 0x66,0x0f,0x28,0x84,0x24,0x80,0x00,0x00,0x00 # movapd xmm0, xmmword ptr [rsp + 128]
    .byte 0x66,0x41,0x0f,0x2e,0xc2             # ucomisd xmm0, xmm10
    .byte 0x66,0x41,0x0f,0x28,0xc4             # movapd xmm0, xmm12
    .byte 0x66,0x0f,0x57,0x05 ; .long __xmm@80000000000000008000000000000000-.-4 # xorpd xmm0, xmmword ptr [rip + __xmm@80000000000000008000000000000000]
    .byte 0xf2,0x41,0x0f,0xc2,0xd2,0x01        # cmpltsd xmm2, xmm10
    .byte 0x66,0x0f,0x54,0xc2                  # andpd xmm0, xmm2
    .byte 0x66,0x41,0x0f,0x55,0xd4             # andnpd xmm2, xmm12
    .byte 0x66,0x0f,0x56,0xd0                  # orpd xmm2, xmm0
    .byte 0xf2,0x41,0x0f,0x59,0xd0             # mulsd xmm2, xmm8
    .byte 0xf2,0x41,0x0f,0x58,0xd0             # addsd xmm2, xmm8
    .byte 0x66,0x0f,0x28,0xc6                  # movapd xmm0, xmm6
    jne .LBB2_149
    .byte 0x66,0x0f,0x28,0xc6                  # movapd xmm0, xmm6
    jp .LBB2_149
    .byte 0x66,0x0f,0x28,0xc2                  # movapd xmm0, xmm2
.LBB2_149:
    jne .LBB2_152
    jp .LBB2_152
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
.LBB2_152:
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x66,0x41,0x0f,0x2e,0xc6             # ucomisd xmm0, xmm14
    jae .LBB2_75
    .byte 0x66,0x44,0x0f,0x2e,0xd0             # ucomisd xmm10, xmm0
    ja .LBB2_75
    .byte 0x66,0x44,0x0f,0x2e,0xd2             # ucomisd xmm10, xmm2
    ja .LBB2_75
    .byte 0x66,0x41,0x0f,0x2e,0xd6             # ucomisd xmm2, xmm14
    jae .LBB2_75
    .byte 0xf2,0x0f,0x59,0x44,0x24,0x40        # mulsd xmm0, qword ptr [rsp + 64]
    .byte 0xf2,0x48,0x0f,0x2c,0xc0             # cvttsd2si rax, xmm0
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xf9,0x3f                  # sar rcx, 63
    .byte 0xf2,0x0f,0x5c,0x05 ; .long __real@43e0000000000000-.-4 # subsd xmm0, qword ptr [rip + 9.22337203685478e+18]
    .byte 0xf2,0x48,0x0f,0x2c,0xd0             # cvttsd2si rdx, xmm0
    .byte 0x48,0x21,0xca                       # and rdx, rcx
    .byte 0x48,0x09,0xc2                       # or rdx, rax
    .byte 0xf2,0x41,0x0f,0x59,0xd7             # mulsd xmm2, xmm15
    .byte 0xf2,0x0f,0x2c,0xc2                  # cvttsd2si eax, xmm2
    .byte 0x49,0x0f,0xaf,0xd4                  # imul rdx, r12
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 248]
    .byte 0x48,0x8d,0x0c,0x91                  # lea rcx, [rcx + 4*rdx]
.LBB2_74:
    .byte 0x8b,0x2c,0x81                       # mov ebp, dword ptr [rcx + 4*rax]
.LBB2_75:
    .byte 0x42,0x89,0x2c,0xb7                  # mov dword ptr [rdi + 4*r14], ebp
    jmp .LBB2_30
.LBB2_157:
    .byte 0xe8 ; .long sqrt-.-4                # call sqrt
    .byte 0x66,0x41,0x0f,0x2e,0xc2             # ucomisd xmm0, xmm10
    jb .LBB2_138
.LBB2_158:
    .byte 0x45,0x0f,0x57,0xe4                  # xorps xmm12, xmm12
    .byte 0xf2,0x44,0x0f,0x51,0xe0             # sqrtsd xmm12, xmm0
    jmp .LBB2_98
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI2_0:
    .long .LBB2_38-.LJTI2_0
    .long .LBB2_69-.LJTI2_0
    .long .LBB2_62-.LJTI2_0
    .long .LBB2_66-.LJTI2_0
    .long .LBB2_59-.LJTI2_0
    .long .LBB2_76-.LJTI2_0
    .long .LBB2_78-.LJTI2_0
    .long .LBB2_67-.LJTI2_0
    .long .LBB2_80-.LJTI2_0
.LJTI2_1:
    .long .LBB2_139-.LJTI2_1
    .long .LBB2_141-.LJTI2_1
    .long .LBB2_110-.LJTI2_1
    .long .LBB2_135-.LJTI2_1
    .long .LBB2_145-.LJTI2_1
    .long .LBB2_144-.LJTI2_1
    .long .LBB2_136-.LJTI2_1
    .long .LBB2_143-.LJTI2_1
    .long .LBB2_61-.LJTI2_1
    .long .LBB2_61-.LJTI2_1
    .text
    .seh_endproc

    .section .rdata,"dr",discard,W_Crossfade_48cac669
    .globl W_Crossfade_48cac669
    .p2align 1, 0x0
W_Crossfade_48cac669:
    # 'Crossfade'
    .short 67,114,111,115,115,102,97,100,101,0

    .section .rdata,"dr",discard,W_Fade_b5a3cfaa
    .globl W_Fade_b5a3cfaa
    .p2align 1, 0x0
W_Fade_b5a3cfaa:
    # 'Fade'
    .short 70,97,100,101,0

    .section .rdata,"dr",discard,W_Smooth_Dissolve_3333c06e
    .globl W_Smooth_Dissolve_3333c06e
    .p2align 1, 0x0
W_Smooth_Dissolve_3333c06e:
    # 'Smooth Dissolve'
    .short 83,109,111,111,116,104,32,68,105,115,115,111,108,118,101,0

    .section .rdata,"dr",discard,W_Fade_Through_Black_81771e47
    .globl W_Fade_Through_Black_81771e47
    .p2align 1, 0x0
W_Fade_Through_Black_81771e47:
    # 'Fade Through Black'
    .short 70,97,100,101,32,84,104,114,111,117,103,104,32,66,108,97
    .short 99,107,0

    .section .rdata,"dr",discard,W_Fade_Through_White_dab6464f
    .globl W_Fade_Through_White_dab6464f
    .p2align 1, 0x0
W_Fade_Through_White_dab6464f:
    # 'Fade Through White'
    .short 70,97,100,101,32,84,104,114,111,117,103,104,32,87,104,105
    .short 116,101,0

    .section .rdata,"dr",discard,W_Fade_Through_Dark_Gray_a6e6f7bf
    .globl W_Fade_Through_Dark_Gray_a6e6f7bf
    .p2align 1, 0x0
W_Fade_Through_Dark_Gray_a6e6f7bf:
    # 'Fade Through Dark Gray'
    .short 70,97,100,101,32,84,104,114,111,117,103,104,32,68,97,114
    .short 107,32,71,114,97,121,0

    .section .rdata,"dr",discard,W_Soft_Flash_Fade_9ac98468
    .globl W_Soft_Flash_Fade_9ac98468
    .p2align 1, 0x0
W_Soft_Flash_Fade_9ac98468:
    # 'Soft Flash Fade'
    .short 83,111,102,116,32,70,108,97,115,104,32,70,97,100,101,0

    .section .rdata,"dr",discard,W_Fade_Zoom_In_98079f0e
    .globl W_Fade_Zoom_In_98079f0e
    .p2align 1, 0x0
W_Fade_Zoom_In_98079f0e:
    # 'Fade & Zoom In'
    .short 70,97,100,101,32,38,32,90,111,111,109,32,73,110,0

    .section .rdata,"dr",discard,W_Fade_Zoom_Out_5f52b063
    .globl W_Fade_Zoom_Out_5f52b063
    .p2align 1, 0x0
W_Fade_Zoom_Out_5f52b063:
    # 'Fade & Zoom Out'
    .short 70,97,100,101,32,38,32,90,111,111,109,32,79,117,116,0

    .section .rdata,"dr",discard,W_Fade_Pan_Left_3ee96c7c
    .globl W_Fade_Pan_Left_3ee96c7c
    .p2align 1, 0x0
W_Fade_Pan_Left_3ee96c7c:
    # 'Fade & Pan Left'
    .short 70,97,100,101,32,38,32,80,97,110,32,76,101,102,116,0

    .section .rdata,"dr",discard,W_Fade_Pan_Right_390dc450
    .globl W_Fade_Pan_Right_390dc450
    .p2align 1, 0x0
W_Fade_Pan_Right_390dc450:
    # 'Fade & Pan Right'
    .short 70,97,100,101,32,38,32,80,97,110,32,82,105,103,104,116
    .short 0

    .section .rdata,"dr",discard,W_Hard_Wipe_Right_40194208
    .globl W_Hard_Wipe_Right_40194208
    .p2align 1, 0x0
W_Hard_Wipe_Right_40194208:
    # 'Hard Wipe Right'
    .short 72,97,114,100,32,87,105,112,101,32,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Wipe_c48742f4
    .globl W_Wipe_c48742f4
    .p2align 1, 0x0
W_Wipe_c48742f4:
    # 'Wipe'
    .short 87,105,112,101,0

    .section .rdata,"dr",discard,W_Hard_Wipe_Down_Right_dd4d4a10
    .globl W_Hard_Wipe_Down_Right_dd4d4a10
    .p2align 1, 0x0
W_Hard_Wipe_Down_Right_dd4d4a10:
    # 'Hard Wipe Down-Right'
    .short 72,97,114,100,32,87,105,112,101,32,68,111,119,110,45,82
    .short 105,103,104,116,0

    .section .rdata,"dr",discard,W_Hard_Wipe_Down_7954d767
    .globl W_Hard_Wipe_Down_7954d767
    .p2align 1, 0x0
W_Hard_Wipe_Down_7954d767:
    # 'Hard Wipe Down'
    .short 72,97,114,100,32,87,105,112,101,32,68,111,119,110,0

    .section .rdata,"dr",discard,W_Hard_Wipe_Down_Left_a6bd6e5f
    .globl W_Hard_Wipe_Down_Left_a6bd6e5f
    .p2align 1, 0x0
W_Hard_Wipe_Down_Left_a6bd6e5f:
    # 'Hard Wipe Down-Left'
    .short 72,97,114,100,32,87,105,112,101,32,68,111,119,110,45,76
    .short 101,102,116,0

    .section .rdata,"dr",discard,W_Hard_Wipe_Left_b9a548d3
    .globl W_Hard_Wipe_Left_b9a548d3
    .p2align 1, 0x0
W_Hard_Wipe_Left_b9a548d3:
    # 'Hard Wipe Left'
    .short 72,97,114,100,32,87,105,112,101,32,76,101,102,116,0

    .section .rdata,"dr",discard,W_Hard_Wipe_Up_Left_ee86ce19
    .globl W_Hard_Wipe_Up_Left_ee86ce19
    .p2align 1, 0x0
W_Hard_Wipe_Up_Left_ee86ce19:
    # 'Hard Wipe Up-Left'
    .short 72,97,114,100,32,87,105,112,101,32,85,112,45,76,101,102
    .short 116,0

    .section .rdata,"dr",discard,W_Hard_Wipe_Up_13b7439f
    .globl W_Hard_Wipe_Up_13b7439f
    .p2align 1, 0x0
W_Hard_Wipe_Up_13b7439f:
    # 'Hard Wipe Up'
    .short 72,97,114,100,32,87,105,112,101,32,85,112,0

    .section .rdata,"dr",discard,W_Hard_Wipe_Up_Right_8a97920b
    .globl W_Hard_Wipe_Up_Right_8a97920b
    .p2align 1, 0x0
W_Hard_Wipe_Up_Right_8a97920b:
    # 'Hard Wipe Up-Right'
    .short 72,97,114,100,32,87,105,112,101,32,85,112,45,82,105,103
    .short 104,116,0

    .section .rdata,"dr",discard,W_Soft_Wipe_Right_f4179f62
    .globl W_Soft_Wipe_Right_f4179f62
    .p2align 1, 0x0
W_Soft_Wipe_Right_f4179f62:
    # 'Soft Wipe Right'
    .short 83,111,102,116,32,87,105,112,101,32,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Soft_Wipe_Down_Right_7694bcce
    .globl W_Soft_Wipe_Down_Right_7694bcce
    .p2align 1, 0x0
W_Soft_Wipe_Down_Right_7694bcce:
    # 'Soft Wipe Down-Right'
    .short 83,111,102,116,32,87,105,112,101,32,68,111,119,110,45,82
    .short 105,103,104,116,0

    .section .rdata,"dr",discard,W_Soft_Wipe_Down_4b769fe6
    .globl W_Soft_Wipe_Down_4b769fe6
    .p2align 1, 0x0
W_Soft_Wipe_Down_4b769fe6:
    # 'Soft Wipe Down'
    .short 83,111,102,116,32,87,105,112,101,32,68,111,119,110,0

    .section .rdata,"dr",discard,W_Soft_Wipe_Down_Left_9847d2a7
    .globl W_Soft_Wipe_Down_Left_9847d2a7
    .p2align 1, 0x0
W_Soft_Wipe_Down_Left_9847d2a7:
    # 'Soft Wipe Down-Left'
    .short 83,111,102,116,32,87,105,112,101,32,68,111,119,110,45,76
    .short 101,102,116,0

    .section .rdata,"dr",discard,W_Soft_Wipe_Left_9dd0fbae
    .globl W_Soft_Wipe_Left_9dd0fbae
    .p2align 1, 0x0
W_Soft_Wipe_Left_9dd0fbae:
    # 'Soft Wipe Left'
    .short 83,111,102,116,32,87,105,112,101,32,76,101,102,116,0

    .section .rdata,"dr",discard,W_Soft_Wipe_Up_Left_c335ccb3
    .globl W_Soft_Wipe_Up_Left_c335ccb3
    .p2align 1, 0x0
W_Soft_Wipe_Up_Left_c335ccb3:
    # 'Soft Wipe Up-Left'
    .short 83,111,102,116,32,87,105,112,101,32,85,112,45,76,101,102
    .short 116,0

    .section .rdata,"dr",discard,W_Soft_Wipe_Up_42e2772d
    .globl W_Soft_Wipe_Up_42e2772d
    .p2align 1, 0x0
W_Soft_Wipe_Up_42e2772d:
    # 'Soft Wipe Up'
    .short 83,111,102,116,32,87,105,112,101,32,85,112,0

    .section .rdata,"dr",discard,W_Soft_Wipe_Up_Right_0d783dff
    .globl W_Soft_Wipe_Up_Right_0d783dff
    .p2align 1, 0x0
W_Soft_Wipe_Up_Right_0d783dff:
    # 'Soft Wipe Up-Right'
    .short 83,111,102,116,32,87,105,112,101,32,85,112,45,82,105,103
    .short 104,116,0

    .section .rdata,"dr",discard,W_Double_Band_Wipe_Right_bc112aa9
    .globl W_Double_Band_Wipe_Right_bc112aa9
    .p2align 1, 0x0
W_Double_Band_Wipe_Right_bc112aa9:
    # 'Double Band Wipe Right'
    .short 68,111,117,98,108,101,32,66,97,110,100,32,87,105,112,101
    .short 32,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Double_Band_Wipe_Down_Right_d2b3df8a
    .globl W_Double_Band_Wipe_Down_Right_d2b3df8a
    .p2align 1, 0x0
W_Double_Band_Wipe_Down_Right_d2b3df8a:
    # 'Double Band Wipe Down-Right'
    .short 68,111,117,98,108,101,32,66,97,110,100,32,87,105,112,101
    .short 32,68,111,119,110,45,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Double_Band_Wipe_Down_a71f9630
    .globl W_Double_Band_Wipe_Down_a71f9630
    .p2align 1, 0x0
W_Double_Band_Wipe_Down_a71f9630:
    # 'Double Band Wipe Down'
    .short 68,111,117,98,108,101,32,66,97,110,100,32,87,105,112,101
    .short 32,68,111,119,110,0

    .section .rdata,"dr",discard,W_Double_Band_Wipe_Down_Left_5e26ca4a
    .globl W_Double_Band_Wipe_Down_Left_5e26ca4a
    .p2align 1, 0x0
W_Double_Band_Wipe_Down_Left_5e26ca4a:
    # 'Double Band Wipe Down-Left'
    .short 68,111,117,98,108,101,32,66,97,110,100,32,87,105,112,101
    .short 32,68,111,119,110,45,76,101,102,116,0

    .section .rdata,"dr",discard,W_Double_Band_Wipe_Left_e532770c
    .globl W_Double_Band_Wipe_Left_e532770c
    .p2align 1, 0x0
W_Double_Band_Wipe_Left_e532770c:
    # 'Double Band Wipe Left'
    .short 68,111,117,98,108,101,32,66,97,110,100,32,87,105,112,101
    .short 32,76,101,102,116,0

    .section .rdata,"dr",discard,W_Double_Band_Wipe_Up_Left_de273b95
    .globl W_Double_Band_Wipe_Up_Left_de273b95
    .p2align 1, 0x0
W_Double_Band_Wipe_Up_Left_de273b95:
    # 'Double Band Wipe Up-Left'
    .short 68,111,117,98,108,101,32,66,97,110,100,32,87,105,112,101
    .short 32,85,112,45,76,101,102,116,0

    .section .rdata,"dr",discard,W_Double_Band_Wipe_Up_a2fa06e0
    .globl W_Double_Band_Wipe_Up_a2fa06e0
    .p2align 1, 0x0
W_Double_Band_Wipe_Up_a2fa06e0:
    # 'Double Band Wipe Up'
    .short 68,111,117,98,108,101,32,66,97,110,100,32,87,105,112,101
    .short 32,85,112,0

    .section .rdata,"dr",discard,W_Double_Band_Wipe_Up_Right_ee8ab7bd
    .globl W_Double_Band_Wipe_Up_Right_ee8ab7bd
    .p2align 1, 0x0
W_Double_Band_Wipe_Up_Right_ee8ab7bd:
    # 'Double Band Wipe Up-Right'
    .short 68,111,117,98,108,101,32,66,97,110,100,32,87,105,112,101
    .short 32,85,112,45,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Slide_In_Right_6637532b
    .globl W_Slide_In_Right_6637532b
    .p2align 1, 0x0
W_Slide_In_Right_6637532b:
    # 'Slide In Right'
    .short 83,108,105,100,101,32,73,110,32,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Slide_bfb647a9
    .globl W_Slide_bfb647a9
    .p2align 1, 0x0
W_Slide_bfb647a9:
    # 'Slide'
    .short 83,108,105,100,101,0

    .section .rdata,"dr",discard,W_Slide_In_Down_Right_af283fa7
    .globl W_Slide_In_Down_Right_af283fa7
    .p2align 1, 0x0
W_Slide_In_Down_Right_af283fa7:
    # 'Slide In Down-Right'
    .short 83,108,105,100,101,32,73,110,32,68,111,119,110,45,82,105
    .short 103,104,116,0

    .section .rdata,"dr",discard,W_Slide_In_Down_b5c4a6b0
    .globl W_Slide_In_Down_b5c4a6b0
    .p2align 1, 0x0
W_Slide_In_Down_b5c4a6b0:
    # 'Slide In Down'
    .short 83,108,105,100,101,32,73,110,32,68,111,119,110,0

    .section .rdata,"dr",discard,W_Slide_In_Down_Left_4c077926
    .globl W_Slide_In_Down_Left_4c077926
    .p2align 1, 0x0
W_Slide_In_Down_Left_4c077926:
    # 'Slide In Down-Left'
    .short 83,108,105,100,101,32,73,110,32,68,111,119,110,45,76,101
    .short 102,116,0

    .section .rdata,"dr",discard,W_Slide_In_Left_b180a377
    .globl W_Slide_In_Left_b180a377
    .p2align 1, 0x0
W_Slide_In_Left_b180a377:
    # 'Slide In Left'
    .short 83,108,105,100,101,32,73,110,32,76,101,102,116,0

    .section .rdata,"dr",discard,W_Slide_In_Up_Left_ce661a6a
    .globl W_Slide_In_Up_Left_ce661a6a
    .p2align 1, 0x0
W_Slide_In_Up_Left_ce661a6a:
    # 'Slide In Up-Left'
    .short 83,108,105,100,101,32,73,110,32,85,112,45,76,101,102,116
    .short 0

    .section .rdata,"dr",discard,W_Slide_In_Up_1536559c
    .globl W_Slide_In_Up_1536559c
    .p2align 1, 0x0
W_Slide_In_Up_1536559c:
    # 'Slide In Up'
    .short 83,108,105,100,101,32,73,110,32,85,112,0

    .section .rdata,"dr",discard,W_Slide_In_Up_Right_70573a92
    .globl W_Slide_In_Up_Right_70573a92
    .p2align 1, 0x0
W_Slide_In_Up_Right_70573a92:
    # 'Slide In Up-Right'
    .short 83,108,105,100,101,32,73,110,32,85,112,45,82,105,103,104
    .short 116,0

    .section .rdata,"dr",discard,W_Push_Right_ee7fb267
    .globl W_Push_Right_ee7fb267
    .p2align 1, 0x0
W_Push_Right_ee7fb267:
    # 'Push Right'
    .short 80,117,115,104,32,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Push_22874504
    .globl W_Push_22874504
    .p2align 1, 0x0
W_Push_22874504:
    # 'Push'
    .short 80,117,115,104,0

    .section .rdata,"dr",discard,W_Push_Down_Right_f9099900
    .globl W_Push_Down_Right_f9099900
    .p2align 1, 0x0
W_Push_Down_Right_f9099900:
    # 'Push Down-Right'
    .short 80,117,115,104,32,68,111,119,110,45,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Push_Down_4656cdfe
    .globl W_Push_Down_4656cdfe
    .p2align 1, 0x0
W_Push_Down_4656cdfe:
    # 'Push Down'
    .short 80,117,115,104,32,68,111,119,110,0

    .section .rdata,"dr",discard,W_Push_Down_Left_b65f5e08
    .globl W_Push_Down_Left_b65f5e08
    .p2align 1, 0x0
W_Push_Down_Left_b65f5e08:
    # 'Push Down-Left'
    .short 80,117,115,104,32,68,111,119,110,45,76,101,102,116,0

    .section .rdata,"dr",discard,W_Push_Left_47d363cf
    .globl W_Push_Left_47d363cf
    .p2align 1, 0x0
W_Push_Left_47d363cf:
    # 'Push Left'
    .short 80,117,115,104,32,76,101,102,116,0

    .section .rdata,"dr",discard,W_Push_Up_Left_33a42e53
    .globl W_Push_Up_Left_33a42e53
    .p2align 1, 0x0
W_Push_Up_Left_33a42e53:
    # 'Push Up-Left'
    .short 80,117,115,104,32,85,112,45,76,101,102,116,0

    .section .rdata,"dr",discard,W_Push_Up_92bb19cf
    .globl W_Push_Up_92bb19cf
    .p2align 1, 0x0
W_Push_Up_92bb19cf:
    # 'Push Up'
    .short 80,117,115,104,32,85,112,0

    .section .rdata,"dr",discard,W_Push_Up_Right_12d78ce9
    .globl W_Push_Up_Right_12d78ce9
    .p2align 1, 0x0
W_Push_Up_Right_12d78ce9:
    # 'Push Up-Right'
    .short 80,117,115,104,32,85,112,45,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Cover_Right_cb8a2956
    .globl W_Cover_Right_cb8a2956
    .p2align 1, 0x0
W_Cover_Right_cb8a2956:
    # 'Cover Right'
    .short 67,111,118,101,114,32,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Cover_b1d1003c
    .globl W_Cover_b1d1003c
    .p2align 1, 0x0
W_Cover_b1d1003c:
    # 'Cover'
    .short 67,111,118,101,114,0

    .section .rdata,"dr",discard,W_Cover_Down_Right_12c3f867
    .globl W_Cover_Down_Right_12c3f867
    .p2align 1, 0x0
W_Cover_Down_Right_12c3f867:
    # 'Cover Down-Right'
    .short 67,111,118,101,114,32,68,111,119,110,45,82,105,103,104,116
    .short 0

    .section .rdata,"dr",discard,W_Cover_Down_58137196
    .globl W_Cover_Down_58137196
    .p2align 1, 0x0
W_Cover_Down_58137196:
    # 'Cover Down'
    .short 67,111,118,101,114,32,68,111,119,110,0

    .section .rdata,"dr",discard,W_Cover_Down_Left_0525a84f
    .globl W_Cover_Down_Left_0525a84f
    .p2align 1, 0x0
W_Cover_Down_Left_0525a84f:
    # 'Cover Down-Left'
    .short 67,111,118,101,114,32,68,111,119,110,45,76,101,102,116,0

    .section .rdata,"dr",discard,W_Cover_Left_96fa966c
    .globl W_Cover_Left_96fa966c
    .p2align 1, 0x0
W_Cover_Left_96fa966c:
    # 'Cover Left'
    .short 67,111,118,101,114,32,76,101,102,116,0

    .section .rdata,"dr",discard,W_Cover_Up_Left_078d1dbf
    .globl W_Cover_Up_Left_078d1dbf
    .p2align 1, 0x0
W_Cover_Up_Left_078d1dbf:
    # 'Cover Up-Left'
    .short 67,111,118,101,114,32,85,112,45,76,101,102,116,0

    .section .rdata,"dr",discard,W_Cover_Up_1dde22e8
    .globl W_Cover_Up_1dde22e8
    .p2align 1, 0x0
W_Cover_Up_1dde22e8:
    # 'Cover Up'
    .short 67,111,118,101,114,32,85,112,0

    .section .rdata,"dr",discard,W_Cover_Up_Right_e6a335f7
    .globl W_Cover_Up_Right_e6a335f7
    .p2align 1, 0x0
W_Cover_Up_Right_e6a335f7:
    # 'Cover Up-Right'
    .short 67,111,118,101,114,32,85,112,45,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Uncover_Right_94eb75cd
    .globl W_Uncover_Right_94eb75cd
    .p2align 1, 0x0
W_Uncover_Right_94eb75cd:
    # 'Uncover Right'
    .short 85,110,99,111,118,101,114,32,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Uncover_cef578fb
    .globl W_Uncover_cef578fb
    .p2align 1, 0x0
W_Uncover_cef578fb:
    # 'Uncover'
    .short 85,110,99,111,118,101,114,0

    .section .rdata,"dr",discard,W_Uncover_Down_Right_2970b70f
    .globl W_Uncover_Down_Right_2970b70f
    .p2align 1, 0x0
W_Uncover_Down_Right_2970b70f:
    # 'Uncover Down-Right'
    .short 85,110,99,111,118,101,114,32,68,111,119,110,45,82,105,103
    .short 104,116,0

    .section .rdata,"dr",discard,W_Uncover_Down_42a3a721
    .globl W_Uncover_Down_42a3a721
    .p2align 1, 0x0
W_Uncover_Down_42a3a721:
    # 'Uncover Down'
    .short 85,110,99,111,118,101,114,32,68,111,119,110,0

    .section .rdata,"dr",discard,W_Uncover_Down_Left_09eafa95
    .globl W_Uncover_Down_Left_09eafa95
    .p2align 1, 0x0
W_Uncover_Down_Left_09eafa95:
    # 'Uncover Down-Left'
    .short 85,110,99,111,118,101,114,32,68,111,119,110,45,76,101,102
    .short 116,0

    .section .rdata,"dr",discard,W_Uncover_Left_846e374a
    .globl W_Uncover_Left_846e374a
    .p2align 1, 0x0
W_Uncover_Left_846e374a:
    # 'Uncover Left'
    .short 85,110,99,111,118,101,114,32,76,101,102,116,0

    .section .rdata,"dr",discard,W_Uncover_Up_Left_7b1003c7
    .globl W_Uncover_Up_Left_7b1003c7
    .p2align 1, 0x0
W_Uncover_Up_Left_7b1003c7:
    # 'Uncover Up-Left'
    .short 85,110,99,111,118,101,114,32,85,112,45,76,101,102,116,0

    .section .rdata,"dr",discard,W_Uncover_Up_23305c8f
    .globl W_Uncover_Up_23305c8f
    .p2align 1, 0x0
W_Uncover_Up_23305c8f:
    # 'Uncover Up'
    .short 85,110,99,111,118,101,114,32,85,112,0

    .section .rdata,"dr",discard,W_Uncover_Up_Right_c058a009
    .globl W_Uncover_Up_Right_c058a009
    .p2align 1, 0x0
W_Uncover_Up_Right_c058a009:
    # 'Uncover Up-Right'
    .short 85,110,99,111,118,101,114,32,85,112,45,82,105,103,104,116
    .short 0

    .section .rdata,"dr",discard,W_Zoom_In_Center_2cc386e4
    .globl W_Zoom_In_Center_2cc386e4
    .p2align 1, 0x0
W_Zoom_In_Center_2cc386e4:
    # 'Zoom In Center'
    .short 90,111,111,109,32,73,110,32,67,101,110,116,101,114,0

    .section .rdata,"dr",discard,W_Zoom_96615f7d
    .globl W_Zoom_96615f7d
    .p2align 1, 0x0
W_Zoom_96615f7d:
    # 'Zoom'
    .short 90,111,111,109,0

    .section .rdata,"dr",discard,W_Zoom_Out_Center_e01f29ea
    .globl W_Zoom_Out_Center_e01f29ea
    .p2align 1, 0x0
W_Zoom_Out_Center_e01f29ea:
    # 'Zoom Out Center'
    .short 90,111,111,109,32,79,117,116,32,67,101,110,116,101,114,0

    .section .rdata,"dr",discard,W_Zoom_In_Top_Left_f6e94cc3
    .globl W_Zoom_In_Top_Left_f6e94cc3
    .p2align 1, 0x0
W_Zoom_In_Top_Left_f6e94cc3:
    # 'Zoom In Top-Left'
    .short 90,111,111,109,32,73,110,32,84,111,112,45,76,101,102,116
    .short 0

    .section .rdata,"dr",discard,W_Zoom_In_Top_Right_0913d774
    .globl W_Zoom_In_Top_Right_0913d774
    .p2align 1, 0x0
W_Zoom_In_Top_Right_0913d774:
    # 'Zoom In Top-Right'
    .short 90,111,111,109,32,73,110,32,84,111,112,45,82,105,103,104
    .short 116,0

    .section .rdata,"dr",discard,W_Zoom_In_Bottom_Left_14691d25
    .globl W_Zoom_In_Bottom_Left_14691d25
    .p2align 1, 0x0
W_Zoom_In_Bottom_Left_14691d25:
    # 'Zoom In Bottom-Left'
    .short 90,111,111,109,32,73,110,32,66,111,116,116,111,109,45,76
    .short 101,102,116,0

    .section .rdata,"dr",discard,W_Zoom_In_Bottom_Right_5fcf47d4
    .globl W_Zoom_In_Bottom_Right_5fcf47d4
    .p2align 1, 0x0
W_Zoom_In_Bottom_Right_5fcf47d4:
    # 'Zoom In Bottom-Right'
    .short 90,111,111,109,32,73,110,32,66,111,116,116,111,109,45,82
    .short 105,103,104,116,0

    .section .rdata,"dr",discard,W_Zoom_Out_Top_Left_ca41b6d9
    .globl W_Zoom_Out_Top_Left_ca41b6d9
    .p2align 1, 0x0
W_Zoom_Out_Top_Left_ca41b6d9:
    # 'Zoom Out Top-Left'
    .short 90,111,111,109,32,79,117,116,32,84,111,112,45,76,101,102
    .short 116,0

    .section .rdata,"dr",discard,W_Zoom_Out_Top_Right_29d5466d
    .globl W_Zoom_Out_Top_Right_29d5466d
    .p2align 1, 0x0
W_Zoom_Out_Top_Right_29d5466d:
    # 'Zoom Out Top-Right'
    .short 90,111,111,109,32,79,117,116,32,84,111,112,45,82,105,103
    .short 104,116,0

    .section .rdata,"dr",discard,W_Zoom_Out_Bottom_Left_dda5126e
    .globl W_Zoom_Out_Bottom_Left_dda5126e
    .p2align 1, 0x0
W_Zoom_Out_Bottom_Left_dda5126e:
    # 'Zoom Out Bottom-Left'
    .short 90,111,111,109,32,79,117,116,32,66,111,116,116,111,109,45
    .short 76,101,102,116,0

    .section .rdata,"dr",discard,W_Zoom_Out_Bottom_Right_617cd129
    .globl W_Zoom_Out_Bottom_Right_617cd129
    .p2align 1, 0x0
W_Zoom_Out_Bottom_Right_617cd129:
    # 'Zoom Out Bottom-Right'
    .short 90,111,111,109,32,79,117,116,32,66,111,116,116,111,109,45
    .short 82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Horizontal_Stretch_In_2c96e858
    .globl W_Horizontal_Stretch_In_2c96e858
    .p2align 1, 0x0
W_Horizontal_Stretch_In_2c96e858:
    # 'Horizontal Stretch In'
    .short 72,111,114,105,122,111,110,116,97,108,32,83,116,114,101,116
    .short 99,104,32,73,110,0

    .section .rdata,"dr",discard,W_Vertical_Stretch_In_b79a5a34
    .globl W_Vertical_Stretch_In_b79a5a34
    .p2align 1, 0x0
W_Vertical_Stretch_In_b79a5a34:
    # 'Vertical Stretch In'
    .short 86,101,114,116,105,99,97,108,32,83,116,114,101,116,99,104
    .short 32,73,110,0

    .section .rdata,"dr",discard,W_Horizontal_Squeeze_Out_71b65308
    .globl W_Horizontal_Squeeze_Out_71b65308
    .p2align 1, 0x0
W_Horizontal_Squeeze_Out_71b65308:
    # 'Horizontal Squeeze Out'
    .short 72,111,114,105,122,111,110,116,97,108,32,83,113,117,101,101
    .short 122,101,32,79,117,116,0

    .section .rdata,"dr",discard,W_Vertical_Squeeze_Out_11b98500
    .globl W_Vertical_Squeeze_Out_11b98500
    .p2align 1, 0x0
W_Vertical_Squeeze_Out_11b98500:
    # 'Vertical Squeeze Out'
    .short 86,101,114,116,105,99,97,108,32,83,113,117,101,101,122,101
    .short 32,79,117,116,0

    .section .rdata,"dr",discard,W_Elastic_Pop_In_9033f468
    .globl W_Elastic_Pop_In_9033f468
    .p2align 1, 0x0
W_Elastic_Pop_In_9033f468:
    # 'Elastic Pop In'
    .short 69,108,97,115,116,105,99,32,80,111,112,32,73,110,0

    .section .rdata,"dr",discard,W_Ken_Burns_Cross_Zoom_23fb6bc5
    .globl W_Ken_Burns_Cross_Zoom_23fb6bc5
    .p2align 1, 0x0
W_Ken_Burns_Cross_Zoom_23fb6bc5:
    # 'Ken Burns Cross-Zoom'
    .short 75,101,110,32,66,117,114,110,115,32,67,114,111,115,115,45
    .short 90,111,111,109,0

    .section .rdata,"dr",discard,W_Horizontal_Blinds_4_a2ec1eab
    .globl W_Horizontal_Blinds_4_a2ec1eab
    .p2align 1, 0x0
W_Horizontal_Blinds_4_a2ec1eab:
    # 'Horizontal Blinds (4)'
    .short 72,111,114,105,122,111,110,116,97,108,32,66,108,105,110,100
    .short 115,32,40,52,41,0

    .section .rdata,"dr",discard,W_Blinds_da2ba211
    .globl W_Blinds_da2ba211
    .p2align 1, 0x0
W_Blinds_da2ba211:
    # 'Blinds'
    .short 66,108,105,110,100,115,0

    .section .rdata,"dr",discard,W_Horizontal_Blinds_6_1189c487
    .globl W_Horizontal_Blinds_6_1189c487
    .p2align 1, 0x0
W_Horizontal_Blinds_6_1189c487:
    # 'Horizontal Blinds (6)'
    .short 72,111,114,105,122,111,110,116,97,108,32,66,108,105,110,100
    .short 115,32,40,54,41,0

    .section .rdata,"dr",discard,W_Horizontal_Blinds_8_a70d86a8
    .globl W_Horizontal_Blinds_8_a70d86a8
    .p2align 1, 0x0
W_Horizontal_Blinds_8_a70d86a8:
    # 'Horizontal Blinds (8)'
    .short 72,111,114,105,122,111,110,116,97,108,32,66,108,105,110,100
    .short 115,32,40,56,41,0

    .section .rdata,"dr",discard,W_Horizontal_Blinds_12_824a5951
    .globl W_Horizontal_Blinds_12_824a5951
    .p2align 1, 0x0
W_Horizontal_Blinds_12_824a5951:
    # 'Horizontal Blinds (12)'
    .short 72,111,114,105,122,111,110,116,97,108,32,66,108,105,110,100
    .short 115,32,40,49,50,41,0

    .section .rdata,"dr",discard,W_Vertical_Blinds_4_b31aa9ce
    .globl W_Vertical_Blinds_4_b31aa9ce
    .p2align 1, 0x0
W_Vertical_Blinds_4_b31aa9ce:
    # 'Vertical Blinds (4)'
    .short 86,101,114,116,105,99,97,108,32,66,108,105,110,100,115,32
    .short 40,52,41,0

    .section .rdata,"dr",discard,W_Vertical_Blinds_6_9d67884d
    .globl W_Vertical_Blinds_6_9d67884d
    .p2align 1, 0x0
W_Vertical_Blinds_6_9d67884d:
    # 'Vertical Blinds (6)'
    .short 86,101,114,116,105,99,97,108,32,66,108,105,110,100,115,32
    .short 40,54,41,0

    .section .rdata,"dr",discard,W_Vertical_Blinds_8_f2807581
    .globl W_Vertical_Blinds_8_f2807581
    .p2align 1, 0x0
W_Vertical_Blinds_8_f2807581:
    # 'Vertical Blinds (8)'
    .short 86,101,114,116,105,99,97,108,32,66,108,105,110,100,115,32
    .short 40,56,41,0

    .section .rdata,"dr",discard,W_Vertical_Blinds_12_b79151e2
    .globl W_Vertical_Blinds_12_b79151e2
    .p2align 1, 0x0
W_Vertical_Blinds_12_b79151e2:
    # 'Vertical Blinds (12)'
    .short 86,101,114,116,105,99,97,108,32,66,108,105,110,100,115,32
    .short 40,49,50,41,0

    .section .rdata,"dr",discard,W_Rev_Horizontal_Blinds_4_4e1fa42e
    .globl W_Rev_Horizontal_Blinds_4_4e1fa42e
    .p2align 1, 0x0
W_Rev_Horizontal_Blinds_4_4e1fa42e:
    # 'Rev Horizontal Blinds (4)'
    .short 82,101,118,32,72,111,114,105,122,111,110,116,97,108,32,66
    .short 108,105,110,100,115,32,40,52,41,0

    .section .rdata,"dr",discard,W_Rev_Horizontal_Blinds_6_977b81a6
    .globl W_Rev_Horizontal_Blinds_6_977b81a6
    .p2align 1, 0x0
W_Rev_Horizontal_Blinds_6_977b81a6:
    # 'Rev Horizontal Blinds (6)'
    .short 82,101,118,32,72,111,114,105,122,111,110,116,97,108,32,66
    .short 108,105,110,100,115,32,40,54,41,0

    .section .rdata,"dr",discard,W_Rev_Horizontal_Blinds_8_cf4d12fc
    .globl W_Rev_Horizontal_Blinds_8_cf4d12fc
    .p2align 1, 0x0
W_Rev_Horizontal_Blinds_8_cf4d12fc:
    # 'Rev Horizontal Blinds (8)'
    .short 82,101,118,32,72,111,114,105,122,111,110,116,97,108,32,66
    .short 108,105,110,100,115,32,40,56,41,0

    .section .rdata,"dr",discard,W_Rev_Horizontal_Blinds_12_a5ba3943
    .globl W_Rev_Horizontal_Blinds_12_a5ba3943
    .p2align 1, 0x0
W_Rev_Horizontal_Blinds_12_a5ba3943:
    # 'Rev Horizontal Blinds (12)'
    .short 82,101,118,32,72,111,114,105,122,111,110,116,97,108,32,66
    .short 108,105,110,100,115,32,40,49,50,41,0

    .section .rdata,"dr",discard,W_Rev_Vertical_Blinds_4_b3f985ba
    .globl W_Rev_Vertical_Blinds_4_b3f985ba
    .p2align 1, 0x0
W_Rev_Vertical_Blinds_4_b3f985ba:
    # 'Rev Vertical Blinds (4)'
    .short 82,101,118,32,86,101,114,116,105,99,97,108,32,66,108,105
    .short 110,100,115,32,40,52,41,0

    .section .rdata,"dr",discard,W_Rev_Vertical_Blinds_6_bb868f27
    .globl W_Rev_Vertical_Blinds_6_bb868f27
    .p2align 1, 0x0
W_Rev_Vertical_Blinds_6_bb868f27:
    # 'Rev Vertical Blinds (6)'
    .short 82,101,118,32,86,101,114,116,105,99,97,108,32,66,108,105
    .short 110,100,115,32,40,54,41,0

    .section .rdata,"dr",discard,W_Rev_Vertical_Blinds_8_05de2114
    .globl W_Rev_Vertical_Blinds_8_05de2114
    .p2align 1, 0x0
W_Rev_Vertical_Blinds_8_05de2114:
    # 'Rev Vertical Blinds (8)'
    .short 82,101,118,32,86,101,114,116,105,99,97,108,32,66,108,105
    .short 110,100,115,32,40,56,41,0

    .section .rdata,"dr",discard,W_Rev_Vertical_Blinds_12_7276633a
    .globl W_Rev_Vertical_Blinds_12_7276633a
    .p2align 1, 0x0
W_Rev_Vertical_Blinds_12_7276633a:
    # 'Rev Vertical Blinds (12)'
    .short 82,101,118,32,86,101,114,116,105,99,97,108,32,66,108,105
    .short 110,100,115,32,40,49,50,41,0

    .section .rdata,"dr",discard,W_Circle_Iris_Open_40aba610
    .globl W_Circle_Iris_Open_40aba610
    .p2align 1, 0x0
W_Circle_Iris_Open_40aba610:
    # 'Circle Iris Open'
    .short 67,105,114,99,108,101,32,73,114,105,115,32,79,112,101,110
    .short 0

    .section .rdata,"dr",discard,W_Iris_32b0cf73
    .globl W_Iris_32b0cf73
    .p2align 1, 0x0
W_Iris_32b0cf73:
    # 'Iris'
    .short 73,114,105,115,0

    .section .rdata,"dr",discard,W_Ellipse_Iris_Open_327b147e
    .globl W_Ellipse_Iris_Open_327b147e
    .p2align 1, 0x0
W_Ellipse_Iris_Open_327b147e:
    # 'Ellipse Iris Open'
    .short 69,108,108,105,112,115,101,32,73,114,105,115,32,79,112,101
    .short 110,0

    .section .rdata,"dr",discard,W_Box_Iris_Open_a901990a
    .globl W_Box_Iris_Open_a901990a
    .p2align 1, 0x0
W_Box_Iris_Open_a901990a:
    # 'Box Iris Open'
    .short 66,111,120,32,73,114,105,115,32,79,112,101,110,0

    .section .rdata,"dr",discard,W_Diamond_Iris_Open_7f28eb1b
    .globl W_Diamond_Iris_Open_7f28eb1b
    .p2align 1, 0x0
W_Diamond_Iris_Open_7f28eb1b:
    # 'Diamond Iris Open'
    .short 68,105,97,109,111,110,100,32,73,114,105,115,32,79,112,101
    .short 110,0

    .section .rdata,"dr",discard,W_Cross_Iris_Open_bed79102
    .globl W_Cross_Iris_Open_bed79102
    .p2align 1, 0x0
W_Cross_Iris_Open_bed79102:
    # 'Cross Iris Open'
    .short 67,114,111,115,115,32,73,114,105,115,32,79,112,101,110,0

    .section .rdata,"dr",discard,W_Star_Iris_Open_be81cccf
    .globl W_Star_Iris_Open_be81cccf
    .p2align 1, 0x0
W_Star_Iris_Open_be81cccf:
    # 'Star Iris Open'
    .short 83,116,97,114,32,73,114,105,115,32,79,112,101,110,0

    .section .rdata,"dr",discard,W_Rounded_Box_Open_1c4f591a
    .globl W_Rounded_Box_Open_1c4f591a
    .p2align 1, 0x0
W_Rounded_Box_Open_1c4f591a:
    # 'Rounded Box Open'
    .short 82,111,117,110,100,101,100,32,66,111,120,32,79,112,101,110
    .short 0

    .section .rdata,"dr",discard,W_Octagon_Iris_Open_9b9568a5
    .globl W_Octagon_Iris_Open_9b9568a5
    .p2align 1, 0x0
W_Octagon_Iris_Open_9b9568a5:
    # 'Octagon Iris Open'
    .short 79,99,116,97,103,111,110,32,73,114,105,115,32,79,112,101
    .short 110,0

    .section .rdata,"dr",discard,W_Triangle_Up_Open_14a920e3
    .globl W_Triangle_Up_Open_14a920e3
    .p2align 1, 0x0
W_Triangle_Up_Open_14a920e3:
    # 'Triangle Up Open'
    .short 84,114,105,97,110,103,108,101,32,85,112,32,79,112,101,110
    .short 0

    .section .rdata,"dr",discard,W_Triangle_Down_Open_492afcb1
    .globl W_Triangle_Down_Open_492afcb1
    .p2align 1, 0x0
W_Triangle_Down_Open_492afcb1:
    # 'Triangle Down Open'
    .short 84,114,105,97,110,103,108,101,32,68,111,119,110,32,79,112
    .short 101,110,0

    .section .rdata,"dr",discard,W_Circle_Iris_Close_f3ba56db
    .globl W_Circle_Iris_Close_f3ba56db
    .p2align 1, 0x0
W_Circle_Iris_Close_f3ba56db:
    # 'Circle Iris Close'
    .short 67,105,114,99,108,101,32,73,114,105,115,32,67,108,111,115
    .short 101,0

    .section .rdata,"dr",discard,W_Ellipse_Iris_Close_86686c54
    .globl W_Ellipse_Iris_Close_86686c54
    .p2align 1, 0x0
W_Ellipse_Iris_Close_86686c54:
    # 'Ellipse Iris Close'
    .short 69,108,108,105,112,115,101,32,73,114,105,115,32,67,108,111
    .short 115,101,0

    .section .rdata,"dr",discard,W_Box_Iris_Close_70f02c12
    .globl W_Box_Iris_Close_70f02c12
    .p2align 1, 0x0
W_Box_Iris_Close_70f02c12:
    # 'Box Iris Close'
    .short 66,111,120,32,73,114,105,115,32,67,108,111,115,101,0

    .section .rdata,"dr",discard,W_Diamond_Iris_Close_b6133932
    .globl W_Diamond_Iris_Close_b6133932
    .p2align 1, 0x0
W_Diamond_Iris_Close_b6133932:
    # 'Diamond Iris Close'
    .short 68,105,97,109,111,110,100,32,73,114,105,115,32,67,108,111
    .short 115,101,0

    .section .rdata,"dr",discard,W_Cross_Iris_Close_b6c005aa
    .globl W_Cross_Iris_Close_b6c005aa
    .p2align 1, 0x0
W_Cross_Iris_Close_b6c005aa:
    # 'Cross Iris Close'
    .short 67,114,111,115,115,32,73,114,105,115,32,67,108,111,115,101
    .short 0

    .section .rdata,"dr",discard,W_Star_Iris_Close_9282344a
    .globl W_Star_Iris_Close_9282344a
    .p2align 1, 0x0
W_Star_Iris_Close_9282344a:
    # 'Star Iris Close'
    .short 83,116,97,114,32,73,114,105,115,32,67,108,111,115,101,0

    .section .rdata,"dr",discard,W_Rounded_Box_Close_95cf9cfc
    .globl W_Rounded_Box_Close_95cf9cfc
    .p2align 1, 0x0
W_Rounded_Box_Close_95cf9cfc:
    # 'Rounded Box Close'
    .short 82,111,117,110,100,101,100,32,66,111,120,32,67,108,111,115
    .short 101,0

    .section .rdata,"dr",discard,W_Octagon_Iris_Close_1f2a006f
    .globl W_Octagon_Iris_Close_1f2a006f
    .p2align 1, 0x0
W_Octagon_Iris_Close_1f2a006f:
    # 'Octagon Iris Close'
    .short 79,99,116,97,103,111,110,32,73,114,105,115,32,67,108,111
    .short 115,101,0

    .section .rdata,"dr",discard,W_Triangle_Up_Close_66832980
    .globl W_Triangle_Up_Close_66832980
    .p2align 1, 0x0
W_Triangle_Up_Close_66832980:
    # 'Triangle Up Close'
    .short 84,114,105,97,110,103,108,101,32,85,112,32,67,108,111,115
    .short 101,0

    .section .rdata,"dr",discard,W_Triangle_Down_Close_b0235981
    .globl W_Triangle_Down_Close_b0235981
    .p2align 1, 0x0
W_Triangle_Down_Close_b0235981:
    # 'Triangle Down Close'
    .short 84,114,105,97,110,103,108,101,32,68,111,119,110,32,67,108
    .short 111,115,101,0

    .section .rdata,"dr",discard,W_Horizontal_Split_Out_f4cdad36
    .globl W_Horizontal_Split_Out_f4cdad36
    .p2align 1, 0x0
W_Horizontal_Split_Out_f4cdad36:
    # 'Horizontal Split Out'
    .short 72,111,114,105,122,111,110,116,97,108,32,83,112,108,105,116
    .short 32,79,117,116,0

    .section .rdata,"dr",discard,W_Split_35488321
    .globl W_Split_35488321
    .p2align 1, 0x0
W_Split_35488321:
    # 'Split'
    .short 83,112,108,105,116,0

    .section .rdata,"dr",discard,W_Horizontal_Split_In_084848ec
    .globl W_Horizontal_Split_In_084848ec
    .p2align 1, 0x0
W_Horizontal_Split_In_084848ec:
    # 'Horizontal Split In'
    .short 72,111,114,105,122,111,110,116,97,108,32,83,112,108,105,116
    .short 32,73,110,0

    .section .rdata,"dr",discard,W_Vertical_Split_Out_4666737c
    .globl W_Vertical_Split_Out_4666737c
    .p2align 1, 0x0
W_Vertical_Split_Out_4666737c:
    # 'Vertical Split Out'
    .short 86,101,114,116,105,99,97,108,32,83,112,108,105,116,32,79
    .short 117,116,0

    .section .rdata,"dr",discard,W_Vertical_Split_In_0803e395
    .globl W_Vertical_Split_In_0803e395
    .p2align 1, 0x0
W_Vertical_Split_In_0803e395:
    # 'Vertical Split In'
    .short 86,101,114,116,105,99,97,108,32,83,112,108,105,116,32,73
    .short 110,0

    .section .rdata,"dr",discard,W_Barn_Doors_Open_Horiz_e74483cc
    .globl W_Barn_Doors_Open_Horiz_e74483cc
    .p2align 1, 0x0
W_Barn_Doors_Open_Horiz_e74483cc:
    # 'Barn Doors Open Horiz'
    .short 66,97,114,110,32,68,111,111,114,115,32,79,112,101,110,32
    .short 72,111,114,105,122,0

    .section .rdata,"dr",discard,W_Barn_Doors_Close_Horiz_0541b146
    .globl W_Barn_Doors_Close_Horiz_0541b146
    .p2align 1, 0x0
W_Barn_Doors_Close_Horiz_0541b146:
    # 'Barn Doors Close Horiz'
    .short 66,97,114,110,32,68,111,111,114,115,32,67,108,111,115,101
    .short 32,72,111,114,105,122,0

    .section .rdata,"dr",discard,W_Barn_Doors_Open_Vert_85ba021c
    .globl W_Barn_Doors_Open_Vert_85ba021c
    .p2align 1, 0x0
W_Barn_Doors_Open_Vert_85ba021c:
    # 'Barn Doors Open Vert'
    .short 66,97,114,110,32,68,111,111,114,115,32,79,112,101,110,32
    .short 86,101,114,116,0

    .section .rdata,"dr",discard,W_Barn_Doors_Close_Vert_f3c88dfc
    .globl W_Barn_Doors_Close_Vert_f3c88dfc
    .p2align 1, 0x0
W_Barn_Doors_Close_Vert_f3c88dfc:
    # 'Barn Doors Close Vert'
    .short 66,97,114,110,32,68,111,111,114,115,32,67,108,111,115,101
    .short 32,86,101,114,116,0

    .section .rdata,"dr",discard,W_Curtain_Open_Left_Right_b1c7989f
    .globl W_Curtain_Open_Left_Right_b1c7989f
    .p2align 1, 0x0
W_Curtain_Open_Left_Right_b1c7989f:
    # 'Curtain Open Left-Right'
    .short 67,117,114,116,97,105,110,32,79,112,101,110,32,76,101,102
    .short 116,45,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Curtain_Close_Left_Right_8d9f8ebc
    .globl W_Curtain_Close_Left_Right_8d9f8ebc
    .p2align 1, 0x0
W_Curtain_Close_Left_Right_8d9f8ebc:
    # 'Curtain Close Left-Right'
    .short 67,117,114,116,97,105,110,32,67,108,111,115,101,32,76,101
    .short 102,116,45,82,105,103,104,116,0

    .section .rdata,"dr",discard,W_Curtain_Open_Top_Bottom_95a55564
    .globl W_Curtain_Open_Top_Bottom_95a55564
    .p2align 1, 0x0
W_Curtain_Open_Top_Bottom_95a55564:
    # 'Curtain Open Top-Bottom'
    .short 67,117,114,116,97,105,110,32,79,112,101,110,32,84,111,112
    .short 45,66,111,116,116,111,109,0

    .section .rdata,"dr",discard,W_Curtain_Close_Top_Bottom_90df875d
    .globl W_Curtain_Close_Top_Bottom_90df875d
    .p2align 1, 0x0
W_Curtain_Close_Top_Bottom_90df875d:
    # 'Curtain Close Top-Bottom'
    .short 67,117,114,116,97,105,110,32,67,108,111,115,101,32,84,111
    .short 112,45,66,111,116,116,111,109,0

    .section .rdata,"dr",discard,W_Quad_Split_Open_5177caa5
    .globl W_Quad_Split_Open_5177caa5
    .p2align 1, 0x0
W_Quad_Split_Open_5177caa5:
    # 'Quad Split Open'
    .short 81,117,97,100,32,83,112,108,105,116,32,79,112,101,110,0

    .section .rdata,"dr",discard,W_Quad_Split_Close_5a014470
    .globl W_Quad_Split_Close_5a014470
    .p2align 1, 0x0
W_Quad_Split_Close_5a014470:
    # 'Quad Split Close'
    .short 81,117,97,100,32,83,112,108,105,116,32,67,108,111,115,101
    .short 0

    .section .rdata,"dr",discard,W_Diagonal_Split_NE_SW_9b3003dd
    .globl W_Diagonal_Split_NE_SW_9b3003dd
    .p2align 1, 0x0
W_Diagonal_Split_NE_SW_9b3003dd:
    # 'Diagonal Split NE-SW'
    .short 68,105,97,103,111,110,97,108,32,83,112,108,105,116,32,78
    .short 69,45,83,87,0

    .section .rdata,"dr",discard,W_Diagonal_Split_NW_SE_c48081d5
    .globl W_Diagonal_Split_NW_SE_c48081d5
    .p2align 1, 0x0
W_Diagonal_Split_NW_SE_c48081d5:
    # 'Diagonal Split NW-SE'
    .short 68,105,97,103,111,110,97,108,32,83,112,108,105,116,32,78
    .short 87,45,83,69,0

    .section .rdata,"dr",discard,W_Checkerboard_4x4_521697b7
    .globl W_Checkerboard_4x4_521697b7
    .p2align 1, 0x0
W_Checkerboard_4x4_521697b7:
    # 'Checkerboard 4x4'
    .short 67,104,101,99,107,101,114,98,111,97,114,100,32,52,120,52
    .short 0

    .section .rdata,"dr",discard,W_Mosaic_c446c8cc
    .globl W_Mosaic_c446c8cc
    .p2align 1, 0x0
W_Mosaic_c446c8cc:
    # 'Mosaic'
    .short 77,111,115,97,105,99,0

    .section .rdata,"dr",discard,W_Checkerboard_6x6_18b35d85
    .globl W_Checkerboard_6x6_18b35d85
    .p2align 1, 0x0
W_Checkerboard_6x6_18b35d85:
    # 'Checkerboard 6x6'
    .short 67,104,101,99,107,101,114,98,111,97,114,100,32,54,120,54
    .short 0

    .section .rdata,"dr",discard,W_Checkerboard_8x8_c3bee92a
    .globl W_Checkerboard_8x8_c3bee92a
    .p2align 1, 0x0
W_Checkerboard_8x8_c3bee92a:
    # 'Checkerboard 8x8'
    .short 67,104,101,99,107,101,114,98,111,97,114,100,32,56,120,56
    .short 0

    .section .rdata,"dr",discard,W_Checkerboard_12x12_c7b29884
    .globl W_Checkerboard_12x12_c7b29884
    .p2align 1, 0x0
W_Checkerboard_12x12_c7b29884:
    # 'Checkerboard 12x12'
    .short 67,104,101,99,107,101,114,98,111,97,114,100,32,49,50,120
    .short 49,50,0

    .section .rdata,"dr",discard,W_Diagonal_Tiles_4x4_1432aaef
    .globl W_Diagonal_Tiles_4x4_1432aaef
    .p2align 1, 0x0
W_Diagonal_Tiles_4x4_1432aaef:
    # 'Diagonal Tiles 4x4'
    .short 68,105,97,103,111,110,97,108,32,84,105,108,101,115,32,52
    .short 120,52,0

    .section .rdata,"dr",discard,W_Diagonal_Tiles_8x8_f8d46d2d
    .globl W_Diagonal_Tiles_8x8_f8d46d2d
    .p2align 1, 0x0
W_Diagonal_Tiles_8x8_f8d46d2d:
    # 'Diagonal Tiles 8x8'
    .short 68,105,97,103,111,110,97,108,32,84,105,108,101,115,32,56
    .short 120,56,0

    .section .rdata,"dr",discard,W_Horizontal_Comb_6_e5024a9a
    .globl W_Horizontal_Comb_6_e5024a9a
    .p2align 1, 0x0
W_Horizontal_Comb_6_e5024a9a:
    # 'Horizontal Comb 6'
    .short 72,111,114,105,122,111,110,116,97,108,32,67,111,109,98,32
    .short 54,0

    .section .rdata,"dr",discard,W_Vertical_Comb_6_edcc19d4
    .globl W_Vertical_Comb_6_edcc19d4
    .p2align 1, 0x0
W_Vertical_Comb_6_edcc19d4:
    # 'Vertical Comb 6'
    .short 86,101,114,116,105,99,97,108,32,67,111,109,98,32,54,0

    .section .rdata,"dr",discard,W_Random_Horizontal_Bars_a89ca272
    .globl W_Random_Horizontal_Bars_a89ca272
    .p2align 1, 0x0
W_Random_Horizontal_Bars_a89ca272:
    # 'Random Horizontal Bars'
    .short 82,97,110,100,111,109,32,72,111,114,105,122,111,110,116,97
    .short 108,32,66,97,114,115,0

    .section .rdata,"dr",discard,W_Random_Vertical_Bars_6a752c00
    .globl W_Random_Vertical_Bars_6a752c00
    .p2align 1, 0x0
W_Random_Vertical_Bars_6a752c00:
    # 'Random Vertical Bars'
    .short 82,97,110,100,111,109,32,86,101,114,116,105,99,97,108,32
    .short 66,97,114,115,0

    .section .rdata,"dr",discard,W_Clock_Sweep_CW_138cad0c
    .globl W_Clock_Sweep_CW_138cad0c
    .p2align 1, 0x0
W_Clock_Sweep_CW_138cad0c:
    # 'Clock Sweep CW'
    .short 67,108,111,99,107,32,83,119,101,101,112,32,67,87,0

    .section .rdata,"dr",discard,W_Radial_86f2c8b8
    .globl W_Radial_86f2c8b8
    .p2align 1, 0x0
W_Radial_86f2c8b8:
    # 'Radial'
    .short 82,97,100,105,97,108,0

    .section .rdata,"dr",discard,W_Clock_Sweep_CCW_a53ac213
    .globl W_Clock_Sweep_CCW_a53ac213
    .p2align 1, 0x0
W_Clock_Sweep_CCW_a53ac213:
    # 'Clock Sweep CCW'
    .short 67,108,111,99,107,32,83,119,101,101,112,32,67,67,87,0

    .section .rdata,"dr",discard,W_Double_Wedge_Sweep_7b63ba82
    .globl W_Double_Wedge_Sweep_7b63ba82
    .p2align 1, 0x0
W_Double_Wedge_Sweep_7b63ba82:
    # 'Double Wedge Sweep'
    .short 68,111,117,98,108,101,32,87,101,100,103,101,32,83,119,101
    .short 101,112,0

    .section .rdata,"dr",discard,W_Quad_Wheel_Sweep_44315b61
    .globl W_Quad_Wheel_Sweep_44315b61
    .p2align 1, 0x0
W_Quad_Wheel_Sweep_44315b61:
    # 'Quad Wheel Sweep'
    .short 81,117,97,100,32,87,104,101,101,108,32,83,119,101,101,112
    .short 0

    .section .rdata,"dr",discard,W_Eight_Spoke_Wheel_627c4332
    .globl W_Eight_Spoke_Wheel_627c4332
    .p2align 1, 0x0
W_Eight_Spoke_Wheel_627c4332:
    # 'Eight-Spoke Wheel'
    .short 69,105,103,104,116,45,83,112,111,107,101,32,87,104,101,101
    .short 108,0

    .section .rdata,"dr",discard,W_Fan_Open_Top_98ec46df
    .globl W_Fan_Open_Top_98ec46df
    .p2align 1, 0x0
W_Fan_Open_Top_98ec46df:
    # 'Fan Open Top'
    .short 70,97,110,32,79,112,101,110,32,84,111,112,0

    .section .rdata,"dr",discard,W_Spin_In_CW_90_e53f5da3
    .globl W_Spin_In_CW_90_e53f5da3
    .p2align 1, 0x0
W_Spin_In_CW_90_e53f5da3:
    # 'Spin In CW 90'
    .short 83,112,105,110,32,73,110,32,67,87,32,57,48,0

    .section .rdata,"dr",discard,W_Rotate_1be36e8f
    .globl W_Rotate_1be36e8f
    .p2align 1, 0x0
W_Rotate_1be36e8f:
    # 'Rotate'
    .short 82,111,116,97,116,101,0

    .section .rdata,"dr",discard,W_Spin_In_CCW_90_e071572c
    .globl W_Spin_In_CCW_90_e071572c
    .p2align 1, 0x0
W_Spin_In_CCW_90_e071572c:
    # 'Spin In CCW 90'
    .short 83,112,105,110,32,73,110,32,67,67,87,32,57,48,0

    .section .rdata,"dr",discard,W_Spin_In_180_0167678d
    .globl W_Spin_In_180_0167678d
    .p2align 1, 0x0
W_Spin_In_180_0167678d:
    # 'Spin In 180'
    .short 83,112,105,110,32,73,110,32,49,56,48,0

    .section .rdata,"dr",discard,W_Spin_In_360_69e91ab1
    .globl W_Spin_In_360_69e91ab1
    .p2align 1, 0x0
W_Spin_In_360_69e91ab1:
    # 'Spin In 360'
    .short 83,112,105,110,32,73,110,32,51,54,48,0

    .section .rdata,"dr",discard,W_Flip_Horizontal_a17a7f15
    .globl W_Flip_Horizontal_a17a7f15
    .p2align 1, 0x0
W_Flip_Horizontal_a17a7f15:
    # 'Flip Horizontal'
    .short 70,108,105,112,32,72,111,114,105,122,111,110,116,97,108,0

    .section .rdata,"dr",discard,W_Flip_Vertical_706e3e43
    .globl W_Flip_Vertical_706e3e43
    .p2align 1, 0x0
W_Flip_Vertical_706e3e43:
    # 'Flip Vertical'
    .short 70,108,105,112,32,86,101,114,116,105,99,97,108,0
    .section .rdata,"dr"
    .p2align 4, 0x0
g_transitions:
    # Each 40-byte record holds its ID, padding, two string pointers,
    # the effect, angle, variant and reverse flag.

    # Fade
    .long   1,0 ; .quad W_Crossfade_48cac669,W_Fade_b5a3cfaa ; .long 0,0,1,0
    .long   2,0 ; .quad W_Smooth_Dissolve_3333c06e,W_Fade_b5a3cfaa ; .long 0,0,2,0
    .long   3,0 ; .quad W_Fade_Through_Black_81771e47,W_Fade_b5a3cfaa ; .long 0,0,3,0
    .long   4,0 ; .quad W_Fade_Through_White_dab6464f,W_Fade_b5a3cfaa ; .long 0,0,4,0
    .long   5,0 ; .quad W_Fade_Through_Dark_Gray_a6e6f7bf,W_Fade_b5a3cfaa ; .long 0,0,5,0
    .long   6,0 ; .quad W_Soft_Flash_Fade_9ac98468,W_Fade_b5a3cfaa ; .long 0,0,6,0
    .long   7,0 ; .quad W_Fade_Zoom_In_98079f0e,W_Fade_b5a3cfaa ; .long 3,0,1,0
    .long   8,0 ; .quad W_Fade_Zoom_Out_5f52b063,W_Fade_b5a3cfaa ; .long 3,0,1,1
    .long   9,0 ; .quad W_Fade_Pan_Left_3ee96c7c,W_Fade_b5a3cfaa ; .long 2,180,1,0
    .long  10,0 ; .quad W_Fade_Pan_Right_390dc450,W_Fade_b5a3cfaa ; .long 2,0,1,0

    # Wipe
    .long  11,0 ; .quad W_Hard_Wipe_Right_40194208,W_Wipe_c48742f4 ; .long 1,0,1,0
    .long  12,0 ; .quad W_Hard_Wipe_Down_Right_dd4d4a10,W_Wipe_c48742f4 ; .long 1,45,1,0
    .long  13,0 ; .quad W_Hard_Wipe_Down_7954d767,W_Wipe_c48742f4 ; .long 1,90,1,0
    .long  14,0 ; .quad W_Hard_Wipe_Down_Left_a6bd6e5f,W_Wipe_c48742f4 ; .long 1,135,1,0
    .long  15,0 ; .quad W_Hard_Wipe_Left_b9a548d3,W_Wipe_c48742f4 ; .long 1,180,1,0
    .long  16,0 ; .quad W_Hard_Wipe_Up_Left_ee86ce19,W_Wipe_c48742f4 ; .long 1,225,1,0
    .long  17,0 ; .quad W_Hard_Wipe_Up_13b7439f,W_Wipe_c48742f4 ; .long 1,270,1,0
    .long  18,0 ; .quad W_Hard_Wipe_Up_Right_8a97920b,W_Wipe_c48742f4 ; .long 1,315,1,0
    .long  19,0 ; .quad W_Soft_Wipe_Right_f4179f62,W_Wipe_c48742f4 ; .long 1,0,2,0
    .long  20,0 ; .quad W_Soft_Wipe_Down_Right_7694bcce,W_Wipe_c48742f4 ; .long 1,45,2,0
    .long  21,0 ; .quad W_Soft_Wipe_Down_4b769fe6,W_Wipe_c48742f4 ; .long 1,90,2,0
    .long  22,0 ; .quad W_Soft_Wipe_Down_Left_9847d2a7,W_Wipe_c48742f4 ; .long 1,135,2,0
    .long  23,0 ; .quad W_Soft_Wipe_Left_9dd0fbae,W_Wipe_c48742f4 ; .long 1,180,2,0
    .long  24,0 ; .quad W_Soft_Wipe_Up_Left_c335ccb3,W_Wipe_c48742f4 ; .long 1,225,2,0
    .long  25,0 ; .quad W_Soft_Wipe_Up_42e2772d,W_Wipe_c48742f4 ; .long 1,270,2,0
    .long  26,0 ; .quad W_Soft_Wipe_Up_Right_0d783dff,W_Wipe_c48742f4 ; .long 1,315,2,0
    .long  27,0 ; .quad W_Double_Band_Wipe_Right_bc112aa9,W_Wipe_c48742f4 ; .long 1,0,4,0
    .long  28,0 ; .quad W_Double_Band_Wipe_Down_Right_d2b3df8a,W_Wipe_c48742f4 ; .long 1,45,4,0
    .long  29,0 ; .quad W_Double_Band_Wipe_Down_a71f9630,W_Wipe_c48742f4 ; .long 1,90,4,0
    .long  30,0 ; .quad W_Double_Band_Wipe_Down_Left_5e26ca4a,W_Wipe_c48742f4 ; .long 1,135,4,0
    .long  31,0 ; .quad W_Double_Band_Wipe_Left_e532770c,W_Wipe_c48742f4 ; .long 1,180,4,0
    .long  32,0 ; .quad W_Double_Band_Wipe_Up_Left_de273b95,W_Wipe_c48742f4 ; .long 1,225,4,0
    .long  33,0 ; .quad W_Double_Band_Wipe_Up_a2fa06e0,W_Wipe_c48742f4 ; .long 1,270,4,0
    .long  34,0 ; .quad W_Double_Band_Wipe_Up_Right_ee8ab7bd,W_Wipe_c48742f4 ; .long 1,315,4,0

    # Slide
    .long  35,0 ; .quad W_Slide_In_Right_6637532b,W_Slide_bfb647a9 ; .long 2,0,1,0
    .long  36,0 ; .quad W_Slide_In_Down_Right_af283fa7,W_Slide_bfb647a9 ; .long 2,45,1,0
    .long  37,0 ; .quad W_Slide_In_Down_b5c4a6b0,W_Slide_bfb647a9 ; .long 2,90,1,0
    .long  38,0 ; .quad W_Slide_In_Down_Left_4c077926,W_Slide_bfb647a9 ; .long 2,135,1,0
    .long  39,0 ; .quad W_Slide_In_Left_b180a377,W_Slide_bfb647a9 ; .long 2,180,1,0
    .long  40,0 ; .quad W_Slide_In_Up_Left_ce661a6a,W_Slide_bfb647a9 ; .long 2,225,1,0
    .long  41,0 ; .quad W_Slide_In_Up_1536559c,W_Slide_bfb647a9 ; .long 2,270,1,0
    .long  42,0 ; .quad W_Slide_In_Up_Right_70573a92,W_Slide_bfb647a9 ; .long 2,315,1,0

    # Push
    .long  43,0 ; .quad W_Push_Right_ee7fb267,W_Push_22874504 ; .long 2,0,2,0
    .long  44,0 ; .quad W_Push_Down_Right_f9099900,W_Push_22874504 ; .long 2,45,2,0
    .long  45,0 ; .quad W_Push_Down_4656cdfe,W_Push_22874504 ; .long 2,90,2,0
    .long  46,0 ; .quad W_Push_Down_Left_b65f5e08,W_Push_22874504 ; .long 2,135,2,0
    .long  47,0 ; .quad W_Push_Left_47d363cf,W_Push_22874504 ; .long 2,180,2,0
    .long  48,0 ; .quad W_Push_Up_Left_33a42e53,W_Push_22874504 ; .long 2,225,2,0
    .long  49,0 ; .quad W_Push_Up_92bb19cf,W_Push_22874504 ; .long 2,270,2,0
    .long  50,0 ; .quad W_Push_Up_Right_12d78ce9,W_Push_22874504 ; .long 2,315,2,0

    # Cover
    .long  51,0 ; .quad W_Cover_Right_cb8a2956,W_Cover_b1d1003c ; .long 2,0,3,0
    .long  52,0 ; .quad W_Cover_Down_Right_12c3f867,W_Cover_b1d1003c ; .long 2,45,3,0
    .long  53,0 ; .quad W_Cover_Down_58137196,W_Cover_b1d1003c ; .long 2,90,3,0
    .long  54,0 ; .quad W_Cover_Down_Left_0525a84f,W_Cover_b1d1003c ; .long 2,135,3,0
    .long  55,0 ; .quad W_Cover_Left_96fa966c,W_Cover_b1d1003c ; .long 2,180,3,0
    .long  56,0 ; .quad W_Cover_Up_Left_078d1dbf,W_Cover_b1d1003c ; .long 2,225,3,0
    .long  57,0 ; .quad W_Cover_Up_1dde22e8,W_Cover_b1d1003c ; .long 2,270,3,0
    .long  58,0 ; .quad W_Cover_Up_Right_e6a335f7,W_Cover_b1d1003c ; .long 2,315,3,0

    # Uncover
    .long  59,0 ; .quad W_Uncover_Right_94eb75cd,W_Uncover_cef578fb ; .long 2,0,4,1
    .long  60,0 ; .quad W_Uncover_Down_Right_2970b70f,W_Uncover_cef578fb ; .long 2,45,4,1
    .long  61,0 ; .quad W_Uncover_Down_42a3a721,W_Uncover_cef578fb ; .long 2,90,4,1
    .long  62,0 ; .quad W_Uncover_Down_Left_09eafa95,W_Uncover_cef578fb ; .long 2,135,4,1
    .long  63,0 ; .quad W_Uncover_Left_846e374a,W_Uncover_cef578fb ; .long 2,180,4,1
    .long  64,0 ; .quad W_Uncover_Up_Left_7b1003c7,W_Uncover_cef578fb ; .long 2,225,4,1
    .long  65,0 ; .quad W_Uncover_Up_23305c8f,W_Uncover_cef578fb ; .long 2,270,4,1
    .long  66,0 ; .quad W_Uncover_Up_Right_c058a009,W_Uncover_cef578fb ; .long 2,315,4,1

    # Zoom
    .long  67,0 ; .quad W_Zoom_In_Center_2cc386e4,W_Zoom_96615f7d ; .long 3,0,1,0
    .long  68,0 ; .quad W_Zoom_Out_Center_e01f29ea,W_Zoom_96615f7d ; .long 3,0,1,1
    .long  69,0 ; .quad W_Zoom_In_Top_Left_f6e94cc3,W_Zoom_96615f7d ; .long 3,315,2,0
    .long  70,0 ; .quad W_Zoom_In_Top_Right_0913d774,W_Zoom_96615f7d ; .long 3,45,2,0
    .long  71,0 ; .quad W_Zoom_In_Bottom_Left_14691d25,W_Zoom_96615f7d ; .long 3,225,2,0
    .long  72,0 ; .quad W_Zoom_In_Bottom_Right_5fcf47d4,W_Zoom_96615f7d ; .long 3,135,2,0
    .long  73,0 ; .quad W_Zoom_Out_Top_Left_ca41b6d9,W_Zoom_96615f7d ; .long 3,315,2,1
    .long  74,0 ; .quad W_Zoom_Out_Top_Right_29d5466d,W_Zoom_96615f7d ; .long 3,45,2,1
    .long  75,0 ; .quad W_Zoom_Out_Bottom_Left_dda5126e,W_Zoom_96615f7d ; .long 3,225,2,1
    .long  76,0 ; .quad W_Zoom_Out_Bottom_Right_617cd129,W_Zoom_96615f7d ; .long 3,135,2,1
    .long  77,0 ; .quad W_Horizontal_Stretch_In_2c96e858,W_Zoom_96615f7d ; .long 3,0,3,0
    .long  78,0 ; .quad W_Vertical_Stretch_In_b79a5a34,W_Zoom_96615f7d ; .long 3,90,3,0
    .long  79,0 ; .quad W_Horizontal_Squeeze_Out_71b65308,W_Zoom_96615f7d ; .long 3,0,3,1
    .long  80,0 ; .quad W_Vertical_Squeeze_Out_11b98500,W_Zoom_96615f7d ; .long 3,90,3,1
    .long  81,0 ; .quad W_Elastic_Pop_In_9033f468,W_Zoom_96615f7d ; .long 3,0,4,0
    .long  82,0 ; .quad W_Ken_Burns_Cross_Zoom_23fb6bc5,W_Zoom_96615f7d ; .long 3,0,5,0

    # Blinds
    .long  83,0 ; .quad W_Horizontal_Blinds_4_a2ec1eab,W_Blinds_da2ba211 ; .long 4,90,4,0
    .long  84,0 ; .quad W_Horizontal_Blinds_6_1189c487,W_Blinds_da2ba211 ; .long 4,90,6,0
    .long  85,0 ; .quad W_Horizontal_Blinds_8_a70d86a8,W_Blinds_da2ba211 ; .long 4,90,8,0
    .long  86,0 ; .quad W_Horizontal_Blinds_12_824a5951,W_Blinds_da2ba211 ; .long 4,90,12,0
    .long  87,0 ; .quad W_Vertical_Blinds_4_b31aa9ce,W_Blinds_da2ba211 ; .long 4,0,4,0
    .long  88,0 ; .quad W_Vertical_Blinds_6_9d67884d,W_Blinds_da2ba211 ; .long 4,0,6,0
    .long  89,0 ; .quad W_Vertical_Blinds_8_f2807581,W_Blinds_da2ba211 ; .long 4,0,8,0
    .long  90,0 ; .quad W_Vertical_Blinds_12_b79151e2,W_Blinds_da2ba211 ; .long 4,0,12,0
    .long  91,0 ; .quad W_Rev_Horizontal_Blinds_4_4e1fa42e,W_Blinds_da2ba211 ; .long 4,270,4,1
    .long  92,0 ; .quad W_Rev_Horizontal_Blinds_6_977b81a6,W_Blinds_da2ba211 ; .long 4,270,6,1
    .long  93,0 ; .quad W_Rev_Horizontal_Blinds_8_cf4d12fc,W_Blinds_da2ba211 ; .long 4,270,8,1
    .long  94,0 ; .quad W_Rev_Horizontal_Blinds_12_a5ba3943,W_Blinds_da2ba211 ; .long 4,270,12,1
    .long  95,0 ; .quad W_Rev_Vertical_Blinds_4_b3f985ba,W_Blinds_da2ba211 ; .long 4,180,4,1
    .long  96,0 ; .quad W_Rev_Vertical_Blinds_6_bb868f27,W_Blinds_da2ba211 ; .long 4,180,6,1
    .long  97,0 ; .quad W_Rev_Vertical_Blinds_8_05de2114,W_Blinds_da2ba211 ; .long 4,180,8,1
    .long  98,0 ; .quad W_Rev_Vertical_Blinds_12_7276633a,W_Blinds_da2ba211 ; .long 4,180,12,1

    # Iris
    .long  99,0 ; .quad W_Circle_Iris_Open_40aba610,W_Iris_32b0cf73 ; .long 5,0,1,0
    .long 100,0 ; .quad W_Ellipse_Iris_Open_327b147e,W_Iris_32b0cf73 ; .long 5,0,2,0
    .long 101,0 ; .quad W_Box_Iris_Open_a901990a,W_Iris_32b0cf73 ; .long 5,0,3,0
    .long 102,0 ; .quad W_Diamond_Iris_Open_7f28eb1b,W_Iris_32b0cf73 ; .long 5,0,4,0
    .long 103,0 ; .quad W_Cross_Iris_Open_bed79102,W_Iris_32b0cf73 ; .long 5,0,5,0
    .long 104,0 ; .quad W_Star_Iris_Open_be81cccf,W_Iris_32b0cf73 ; .long 5,0,6,0
    .long 105,0 ; .quad W_Rounded_Box_Open_1c4f591a,W_Iris_32b0cf73 ; .long 5,0,7,0
    .long 106,0 ; .quad W_Octagon_Iris_Open_9b9568a5,W_Iris_32b0cf73 ; .long 5,0,8,0
    .long 107,0 ; .quad W_Triangle_Up_Open_14a920e3,W_Iris_32b0cf73 ; .long 5,0,9,0
    .long 108,0 ; .quad W_Triangle_Down_Open_492afcb1,W_Iris_32b0cf73 ; .long 5,0,10,0
    .long 109,0 ; .quad W_Circle_Iris_Close_f3ba56db,W_Iris_32b0cf73 ; .long 5,0,1,1
    .long 110,0 ; .quad W_Ellipse_Iris_Close_86686c54,W_Iris_32b0cf73 ; .long 5,0,2,1
    .long 111,0 ; .quad W_Box_Iris_Close_70f02c12,W_Iris_32b0cf73 ; .long 5,0,3,1
    .long 112,0 ; .quad W_Diamond_Iris_Close_b6133932,W_Iris_32b0cf73 ; .long 5,0,4,1
    .long 113,0 ; .quad W_Cross_Iris_Close_b6c005aa,W_Iris_32b0cf73 ; .long 5,0,5,1
    .long 114,0 ; .quad W_Star_Iris_Close_9282344a,W_Iris_32b0cf73 ; .long 5,0,6,1
    .long 115,0 ; .quad W_Rounded_Box_Close_95cf9cfc,W_Iris_32b0cf73 ; .long 5,0,7,1
    .long 116,0 ; .quad W_Octagon_Iris_Close_1f2a006f,W_Iris_32b0cf73 ; .long 5,0,8,1
    .long 117,0 ; .quad W_Triangle_Up_Close_66832980,W_Iris_32b0cf73 ; .long 5,0,9,1
    .long 118,0 ; .quad W_Triangle_Down_Close_b0235981,W_Iris_32b0cf73 ; .long 5,0,10,1

    # Split
    .long 119,0 ; .quad W_Horizontal_Split_Out_f4cdad36,W_Split_35488321 ; .long 6,90,2,0
    .long 120,0 ; .quad W_Horizontal_Split_In_084848ec,W_Split_35488321 ; .long 6,90,2,1
    .long 121,0 ; .quad W_Vertical_Split_Out_4666737c,W_Split_35488321 ; .long 6,0,2,0
    .long 122,0 ; .quad W_Vertical_Split_In_0803e395,W_Split_35488321 ; .long 6,0,2,1
    .long 123,0 ; .quad W_Barn_Doors_Open_Horiz_e74483cc,W_Split_35488321 ; .long 6,0,3,0
    .long 124,0 ; .quad W_Barn_Doors_Close_Horiz_0541b146,W_Split_35488321 ; .long 6,0,3,1
    .long 125,0 ; .quad W_Barn_Doors_Open_Vert_85ba021c,W_Split_35488321 ; .long 6,90,3,0
    .long 126,0 ; .quad W_Barn_Doors_Close_Vert_f3c88dfc,W_Split_35488321 ; .long 6,90,3,1
    .long 127,0 ; .quad W_Curtain_Open_Left_Right_b1c7989f,W_Split_35488321 ; .long 6,0,4,0
    .long 128,0 ; .quad W_Curtain_Close_Left_Right_8d9f8ebc,W_Split_35488321 ; .long 6,0,4,1
    .long 129,0 ; .quad W_Curtain_Open_Top_Bottom_95a55564,W_Split_35488321 ; .long 6,90,4,0
    .long 130,0 ; .quad W_Curtain_Close_Top_Bottom_90df875d,W_Split_35488321 ; .long 6,90,4,1
    .long 131,0 ; .quad W_Quad_Split_Open_5177caa5,W_Split_35488321 ; .long 6,45,4,0
    .long 132,0 ; .quad W_Quad_Split_Close_5a014470,W_Split_35488321 ; .long 6,45,4,1
    .long 133,0 ; .quad W_Diagonal_Split_NE_SW_9b3003dd,W_Split_35488321 ; .long 6,45,2,0
    .long 134,0 ; .quad W_Diagonal_Split_NW_SE_c48081d5,W_Split_35488321 ; .long 6,135,2,0

    # Mosaic
    .long 135,0 ; .quad W_Checkerboard_4x4_521697b7,W_Mosaic_c446c8cc ; .long 7,0,4,0
    .long 136,0 ; .quad W_Checkerboard_6x6_18b35d85,W_Mosaic_c446c8cc ; .long 7,0,6,0
    .long 137,0 ; .quad W_Checkerboard_8x8_c3bee92a,W_Mosaic_c446c8cc ; .long 7,0,8,0
    .long 138,0 ; .quad W_Checkerboard_12x12_c7b29884,W_Mosaic_c446c8cc ; .long 7,0,12,0
    .long 139,0 ; .quad W_Diagonal_Tiles_4x4_1432aaef,W_Mosaic_c446c8cc ; .long 7,45,4,0
    .long 140,0 ; .quad W_Diagonal_Tiles_8x8_f8d46d2d,W_Mosaic_c446c8cc ; .long 7,45,8,0
    .long 141,0 ; .quad W_Horizontal_Comb_6_e5024a9a,W_Mosaic_c446c8cc ; .long 7,0,6,1
    .long 142,0 ; .quad W_Vertical_Comb_6_edcc19d4,W_Mosaic_c446c8cc ; .long 7,90,6,1
    .long 143,0 ; .quad W_Random_Horizontal_Bars_a89ca272,W_Mosaic_c446c8cc ; .long 7,0,16,0
    .long 144,0 ; .quad W_Random_Vertical_Bars_6a752c00,W_Mosaic_c446c8cc ; .long 7,90,16,0

    # Radial
    .long 145,0 ; .quad W_Clock_Sweep_CW_138cad0c,W_Radial_86f2c8b8 ; .long 8,0,1,0
    .long 146,0 ; .quad W_Clock_Sweep_CCW_a53ac213,W_Radial_86f2c8b8 ; .long 8,0,1,1
    .long 147,0 ; .quad W_Double_Wedge_Sweep_7b63ba82,W_Radial_86f2c8b8 ; .long 8,0,2,0
    .long 148,0 ; .quad W_Quad_Wheel_Sweep_44315b61,W_Radial_86f2c8b8 ; .long 8,0,4,0
    .long 149,0 ; .quad W_Eight_Spoke_Wheel_627c4332,W_Radial_86f2c8b8 ; .long 8,0,8,0
    .long 150,0 ; .quad W_Fan_Open_Top_98ec46df,W_Radial_86f2c8b8 ; .long 8,270,2,0

    # Rotate
    .long 151,0 ; .quad W_Spin_In_CW_90_e53f5da3,W_Rotate_1be36e8f ; .long 9,90,1,0
    .long 152,0 ; .quad W_Spin_In_CCW_90_e071572c,W_Rotate_1be36e8f ; .long 9,-90,1,0
    .long 153,0 ; .quad W_Spin_In_180_0167678d,W_Rotate_1be36e8f ; .long 9,180,1,0
    .long 154,0 ; .quad W_Spin_In_360_69e91ab1,W_Rotate_1be36e8f ; .long 9,360,1,0
    .long 155,0 ; .quad W_Flip_Horizontal_a17a7f15,W_Rotate_1be36e8f ; .long 9,0,2,0
    .long 156,0 ; .quad W_Flip_Vertical_706e3e43,W_Rotate_1be36e8f ; .long 9,90,2,0
    .globl _fltused
