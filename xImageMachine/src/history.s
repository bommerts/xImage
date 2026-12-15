# xImageMachine | Windows x64
# Bounded edit history and thumbnail reordering.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .file "history.s"
    .text
    # Sessions own the active image at 0, 30 undo pointers at 8, and 30 redo
    # pointers at 256. Each stack ends with its own count. The saved depth is
    # -1 once that revision has been evicted or replaced by a new branch.

# xsession_init(s, initial, path)
    .def xsession_init; .scl 2; .type 32; .endef
    .globl xsession_init
    .p2align 2
xsession_init:
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d,1
    jmp .Linit

# xsession_init_take(s, initial_owned, path)
    .def xsession_init_take; .scl 2; .type 32; .endef
    .globl xsession_init_take
    .p2align 2
xsession_init_take:
    .byte 0x45,0x31,0xc9                       # xor r9d,r9d
.Linit:
    .seh_proc .Linit
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x89,0xcb                       # mov rbx,rcx
    .byte 0x48,0x89,0xd6                       # mov rsi,rdx
    .byte 0x4c,0x89,0xc7                       # mov rdi,r8
    .byte 0x45,0x85,0xc9                       # test r9d,r9d
    je .Ltake
    .byte 0x48,0x89,0xd1                       # mov rcx,rdx
    .byte 0xe8 ; .long ximg_clone-.-4          # call ximg_clone
    .byte 0x48,0x89,0xc6                       # mov rsi,rax
.Ltake:
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0x31,0xd2                            # xor edx,edx
    .byte 0x41,0xb8,0x08,0x04,0x00,0x00        # mov r8d,1032
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0x33                       # mov [rbx],rsi
    .byte 0x48,0x85,0xff                       # test rdi,rdi
    je .Lready
    .byte 0x48,0x8d,0x8b,0xf4,0x01,0x00,0x00   # lea rcx,[rbx+500]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx,260
    .byte 0x49,0x89,0xf8                       # mov r8,rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.Lready:
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc

# xsession_mark_saved(s)
    .def xsession_mark_saved; .scl 2; .type 32; .endef
    .globl xsession_mark_saved
    .p2align 2
xsession_mark_saved:
    .byte 0x8b,0x81,0xf8,0x00,0x00,0x00        # mov eax,[rcx+248]
    .byte 0x89,0x81,0x00,0x04,0x00,0x00        # mov [rcx+1024],eax
    .byte 0x66,0xc7,0x81,0xfc,0x03,0x00,0x00,0x00,0x00 # mov word ptr [rcx+1020],0
    .byte 0xc3                                 # ret
    # Empty a stack from its newest entry. Clear each slot before releasing it.
.LdiscardStack:
    .seh_proc .LdiscardStack
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x89,0xcb                       # mov rbx,rcx
.LdiscardOne:
    .byte 0x8b,0x83,0xf0,0x00,0x00,0x00        # mov eax,[rbx+240]
    .byte 0x85,0xc0                            # test eax,eax
    jle .Ldiscarded
    .byte 0xff,0xc8                            # dec eax
    .byte 0x89,0x83,0xf0,0x00,0x00,0x00        # mov [rbx+240],eax
    .byte 0x48,0x8b,0x0c,0xc3                  # mov rcx,[rbx+rax*8]
    .byte 0x48,0xc7,0x04,0xc3,0x00,0x00,0x00,0x00 # mov qword ptr [rbx+rax*8],0
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LdiscardOne
.Ldiscarded:
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc

# xsession_free(s)
    .def xsession_free; .scl 2; .type 32; .endef
    .globl xsession_free
    .p2align 2
xsession_free:
    .seh_proc xsession_free
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .LendSession
    .byte 0x48,0x89,0xcb                       # mov rbx,rcx
    .byte 0x48,0x8b,0x0b                       # mov rcx,[rbx]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8d,0x4b,0x08                  # lea rcx,[rbx+8]
    .byte 0xe8 ; .long .LdiscardStack-.-4      # call .LdiscardStack
    .byte 0x48,0x8d,0x8b,0x00,0x01,0x00,0x00   # lea rcx,[rbx+256]
    .byte 0xe8 ; .long .LdiscardStack-.-4      # call .LdiscardStack
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0x31,0xd2                            # xor edx,edx
    .byte 0x41,0xb8,0x08,0x04,0x00,0x00        # mov r8d,1032
    .byte 0xe8 ; .long memset-.-4              # call memset
.LendSession:
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc

# xsession_commit(s, new_img)
    .def xsession_commit; .scl 2; .type 32; .endef
    .globl xsession_commit
    .p2align 2
xsession_commit:
    .seh_proc xsession_commit
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .Lcommitted
    .byte 0x48,0x85,0xd2                       # test rdx,rdx
    je .Lcommitted
    .byte 0x48,0x89,0xcb                       # mov rbx,rcx
    .byte 0x48,0x89,0xd6                       # mov rsi,rdx
    .byte 0x8b,0xbb,0xf8,0x00,0x00,0x00        # mov edi,[rbx+248]
    .byte 0x3b,0xbb,0x00,0x04,0x00,0x00        # cmp edi,[rbx+1024]
    jge .LkeepSaved
    .byte 0xc7,0x83,0x00,0x04,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rbx+1024],-1
.LkeepSaved:
    .byte 0x48,0x83,0x3b,0x00                  # cmp qword ptr [rbx],0
    je .LsetCurrent
    .byte 0x83,0xff,0x1e                       # cmp edi,30
    jb .LsaveOld
    .byte 0x48,0x8b,0x4b,0x08                  # mov rcx,[rbx+8]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8d,0x4b,0x08                  # lea rcx,[rbx+8]
    .byte 0x48,0x8d,0x53,0x10                  # lea rdx,[rbx+16]
    .byte 0x41,0xb8,0xe8,0x00,0x00,0x00        # mov r8d,232
    .byte 0xe8 ; .long memmove-.-4             # call memmove
    .byte 0xbf,0x1d,0x00,0x00,0x00             # mov edi,29
    .byte 0x83,0xbb,0x00,0x04,0x00,0x00,0x00   # cmp dword ptr [rbx+1024],0
    jl .LsaveOld
    .byte 0xff,0x8b,0x00,0x04,0x00,0x00        # dec dword ptr [rbx+1024]
.LsaveOld:
    .byte 0x48,0x8b,0x03                       # mov rax,[rbx]
    .byte 0x48,0x89,0x44,0xfb,0x08             # mov [rbx+rdi*8+8],rax
    .byte 0xff,0xc7                            # inc edi
    .byte 0x89,0xbb,0xf8,0x00,0x00,0x00        # mov [rbx+248],edi
.LsetCurrent:
    .byte 0x48,0x89,0x33                       # mov [rbx],rsi
    .byte 0xc6,0x83,0xfc,0x03,0x00,0x00,0x01   # mov byte ptr [rbx+1020],1
    .byte 0x48,0x8d,0x8b,0x00,0x01,0x00,0x00   # lea rcx,[rbx+256]
    .byte 0xe8 ; .long .LdiscardStack-.-4      # call .LdiscardStack
.Lcommitted:
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
    # Undo and redo swap the roles of two identical stacks. Recompute the dirty
    # flag from the resulting undo depth on both paths.

# xsession_undo(s)
    .def xsession_undo; .scl 2; .type 32; .endef
    .globl xsession_undo
    .p2align 2
xsession_undo:
    .byte 0x48,0x8d,0x51,0x08                  # lea rdx,[rcx+8]
    .byte 0x4c,0x8d,0x81,0x00,0x01,0x00,0x00   # lea r8,[rcx+256]
    jmp .Ltransfer

# xsession_redo(s)
    .def xsession_redo; .scl 2; .type 32; .endef
    .globl xsession_redo
    .p2align 2
xsession_redo:
    .byte 0x48,0x8d,0x91,0x00,0x01,0x00,0x00   # lea rdx,[rcx+256]
    .byte 0x4c,0x8d,0x41,0x08                  # lea r8,[rcx+8]
.Ltransfer:
    .seh_proc .Ltransfer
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
    .byte 0x48,0x85,0xc9                       # test rcx,rcx
    je .Ltransferred
    .byte 0x83,0xba,0xf0,0x00,0x00,0x00,0x00   # cmp dword ptr [rdx+240],0
    jle .Ltransferred
    .byte 0x48,0x89,0xcb                       # mov rbx,rcx
    .byte 0x48,0x89,0xd6                       # mov rsi,rdx
    .byte 0x4c,0x89,0xc7                       # mov rdi,r8
    .byte 0x8b,0x97,0xf0,0x00,0x00,0x00        # mov edx,[rdi+240]
    .byte 0x48,0x8b,0x0b                       # mov rcx,[rbx]
    .byte 0x83,0xfa,0x1e                       # cmp edx,30
    jae .Lfull
    .byte 0x48,0x89,0x0c,0xd7                  # mov [rdi+rdx*8],rcx
    .byte 0xff,0x87,0xf0,0x00,0x00,0x00        # inc dword ptr [rdi+240]
    jmp .Lpop
.Lfull:
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
.Lpop:
    .byte 0xff,0x8e,0xf0,0x00,0x00,0x00        # dec dword ptr [rsi+240]
    .byte 0x8b,0x96,0xf0,0x00,0x00,0x00        # mov edx,[rsi+240]
    .byte 0x48,0x8b,0x0c,0xd6                  # mov rcx,[rsi+rdx*8]
    .byte 0x48,0xc7,0x04,0xd6,0x00,0x00,0x00,0x00 # mov qword ptr [rsi+rdx*8],0
    .byte 0x48,0x89,0x0b                       # mov [rbx],rcx
    .byte 0x8b,0x93,0xf8,0x00,0x00,0x00        # mov edx,[rbx+248]
    .byte 0x3b,0x93,0x00,0x04,0x00,0x00        # cmp edx,[rbx+1024]
    .byte 0x0f,0x95,0x83,0xfc,0x03,0x00,0x00   # setne byte ptr [rbx+1020]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax,1
.Ltransferred:
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
    # Move the index and selection flag together. Only the entries between the
    # two endpoints move. Keep the active item associated with the same image.

# xbrowser_reorder(indices, selected, count, active, from, to)
    .def xbrowser_reorder; .scl 2; .type 32; .endef
    .globl xbrowser_reorder
    .p2align 2
xbrowser_reorder:
    .byte 0x44,0x89,0xc8                       # mov eax,r9d
    .byte 0x45,0x85,0xc0                       # test r8d,r8d
    jle .LreorderDone
    .byte 0x44,0x8b,0x54,0x24,0x28             # mov r10d,[rsp+40]
    .byte 0x44,0x8b,0x5c,0x24,0x30             # mov r11d,[rsp+48]
    .byte 0x45,0x39,0xc2                       # cmp r10d,r8d
    jae .LreorderDone
    .byte 0x45,0x39,0xc3                       # cmp r11d,r8d
    jae .LreorderDone
    .byte 0x45,0x39,0xda                       # cmp r10d,r11d
    je .LreorderDone
    ja .Lbackward
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d,1
    .byte 0x45,0x39,0xd1                       # cmp r9d,r10d
    je .Lselected
    jl .Lmove
    .byte 0x45,0x39,0xd9                       # cmp r9d,r11d
    jg .Lmove
    .byte 0x41,0xff,0xc9                       # dec r9d
    jmp .Lmove
.Lbackward:
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8,-1
    .byte 0x45,0x39,0xd1                       # cmp r9d,r10d
    je .Lselected
    jg .Lmove
    .byte 0x45,0x39,0xd9                       # cmp r9d,r11d
    jl .Lmove
    .byte 0x41,0xff,0xc1                       # inc r9d
    jmp .Lmove
.Lselected:
    .byte 0x45,0x89,0xd9                       # mov r9d,r11d
.Lmove:
    .byte 0x44,0x89,0x4c,0x24,0x10             # mov [rsp+16],r9d
    .byte 0x42,0x8b,0x04,0x91                  # mov eax,[rcx+r10*4]
    .byte 0x89,0x44,0x24,0x08                  # mov [rsp+8],eax
    .byte 0x42,0x8a,0x04,0x12                  # mov al,[rdx+r10]
    .byte 0x88,0x44,0x24,0x0c                  # mov [rsp+12],al
.Lslide:
    .byte 0x4c,0x89,0xd0                       # mov rax,r10
    .byte 0x4d,0x01,0xc2                       # add r10,r8
    .byte 0x46,0x8b,0x0c,0x91                  # mov r9d,[rcx+r10*4]
    .byte 0x44,0x89,0x0c,0x81                  # mov [rcx+rax*4],r9d
    .byte 0x46,0x8a,0x0c,0x12                  # mov r9b,[rdx+r10]
    .byte 0x44,0x88,0x0c,0x02                  # mov [rdx+rax],r9b
    .byte 0x45,0x39,0xda                       # cmp r10d,r11d
    jne .Lslide
    .byte 0x8b,0x44,0x24,0x08                  # mov eax,[rsp+8]
    .byte 0x42,0x89,0x04,0x99                  # mov [rcx+r11*4],eax
    .byte 0x8a,0x44,0x24,0x0c                  # mov al,[rsp+12]
    .byte 0x42,0x88,0x04,0x1a                  # mov [rdx+r11],al
    .byte 0x8b,0x44,0x24,0x10                  # mov eax,[rsp+16]
.LreorderDone:
    .byte 0xc3                                 # ret
