[bits 16]
[org 0x7C00]

boot_entry:
    cli
    cld
    xor ax, ax
    mov es, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7C00

    mov [boot_drive], dl

    ; Load 64 sectors (32KB) from Sector 2 (LBA 1) to PA 0x10000
    mov si, dap
    mov ah, 0x42
    mov dl, [boot_drive]
    int 0x13
    jc disk_error

    ; Enable A20 cleanly via BIOS INT 15h
    mov ax, 0x2401
    int 0x15

    ; Switch to 32-bit Protected Mode
    lgdt [gdt_descriptor]
    mov eax, cr0
    or eax, 1
    mov cr0, eax
    jmp 0x08:entry_32bit

disk_error:
    cli
    hlt
    jmp disk_error

align 4
dap:
    db 0x10
    db 0
    dw 64
    dw 0x0000
    dw 0x1000
    dq 1

boot_drive: db 0

[bits 32]
entry_32bit:
    cld
    mov ax, 0x10
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov esp, 0x03F00

    ; Zero Host Page Tables ONLY (0x04000 - 0x06FFF, stops safely below 0x7C00 bootloader!)
    mov edi, 0x04000
    xor eax, eax
    mov ecx, (0x3000 / 4)
    rep stosd

    ; Identity Map first 1GB (PML4 @ 0x4000 -> PDPT @ 0x5000 -> PD @ 0x6000)
    mov dword [0x04000], 0x05003
    mov dword [0x05000], 0x06003

    mov edi, 0x06000
    mov eax, 0x00000083
    mov ecx, 512
.build_pd:
    mov [edi], eax
    add eax, 0x00200000
    add edi, 8
    loop .build_pd

    mov eax, 0x04000
    mov cr3, eax

    ; Enable PAE
    mov eax, cr4
    or eax, (1 << 5)
    mov cr4, eax

    ; Enable LME (Bit 8), NXE (Bit 11) & SVME (Bit 12) in EFER
    mov ecx, 0xC0000080
    rdmsr
    or eax, (1 << 8) | (1 << 11) | (1 << 12)
    wrmsr

    ; Enable Paging -> Long Mode Active
    mov eax, cr0
    or eax, (1 << 31)
    mov cr0, eax

    ; Direct 32-bit Far Jump into 64-bit Code Segment (0x18)
    jmp dword 0x18:entry_64bit

[bits 64]
entry_64bit:
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov rsp, 0x03F00

    ; Print "64 MODE" to COM1 (0x3F8) using 64-bit R8/R8B registers
    mov r8,  0x45444F4D203436   ; "64 MODE"
    mov dx, 0x3F8
    mov ecx, 7
.print_loop:
    mov al, r8b
    out dx, al
    shr r8, 8
    loop .print_loop

.halt_64:
    hlt
    jmp .halt_64

align 8
gdt_start:
    dq 0x0000000000000000           ; 0x00: Null
    dq 0x00cf9a000000ffff           ; 0x08: 32-bit Code
    dq 0x00cf92000000ffff           ; 0x10: Data
    dq 0x00209a0000000000           ; 0x18: 64-bit Code
gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1
    dd gdt_start

times 510 - ($ - $$) db 0
dw 0xAA55
