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

    ; Load 16 sectors (8KB) from LBA 1 (Sector 2) to staging buffer at PA 0x10000
    mov si, dap
    mov ah, 0x42
    mov dl, [boot_drive]
    int 0x13
    jnc .disk_ok

    ; Fallback: Legacy CHS Read (INT 13h, AH=02h)
    mov ax, 0x1000
    mov es, ax
    xor bx, bx
    mov ah, 0x02
    mov al, 16                      ; 16 sectors = 8,192 bytes
    mov ch, 0                       ; Cylinder 0
    mov cl, 2                       ; Sector 2
    mov dh, 0                       ; Head 0
    mov dl, [boot_drive]
    int 0x13
    jc disk_error

.disk_ok:
    xor ax, ax
    mov es, ax

    ; Enable A20 cleanly via BIOS INT 15h + Fast A20 fallback
    mov ax, 0x2401
    int 0x15
    in al, 0x92
    test al, 2
    jnz .a20_done
    or al, 2
    and al, 0xFE
    out 0x92, al

.a20_done:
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
    db 0x10                         ; Size of DAP (16 bytes)
    db 0                            ; Reserved (0)
    dw 16                           ; Number of sectors to read (16 * 512 = 8KB)
    dw 0x0000                       ; Offset: 0x0000
    dw 0x1000                       ; Segment: 0x1000 -> Linear PA 0x10000
    dq 1                            ; Starting LBA: 1 (immediately after LBA 0 boot sector)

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

    ; Copy 8KB Hypervisor Core from staging buffer (0x10000) to MEM_HV_CODE (0x112000)
    mov esi, 0x00010000
    mov edi, 0x00112000
    mov ecx, (8192 / 4)
    rep movsd

    ; Wipe staging buffer at 0x10000 so low memory stays completely clean
    mov edi, 0x00010000
    xor eax, eax
    mov ecx, (8192 / 4)
    rep stosd

    ; Zero Host Page Tables (0x04000 - 0x05FFF, stops safely below 0x7C00 bootloader)
    mov edi, 0x00004000
    xor eax, eax
    mov ecx, (0x2000 / 4)
    rep stosd

    ; Identity Map 0GB - 4GB using 1GB Huge Pages (PML4 @ 0x4000 -> PDPT @ 0x5000)
    mov dword [0x00004000], 0x00005003          ; PML4[0] -> PDPT (Present + RW)
    mov dword [0x00005000], 0x00000083          ; PDPT[0] -> 0GB - 1GB (1GB Page)
    mov dword [0x00005008], 0x40000083          ; PDPT[1] -> 1GB - 2GB (1GB Page)
    mov dword [0x00005010], 0x80000083          ; PDPT[2] -> 2GB - 3GB (1GB Page)
    mov dword [0x00005018], 0xC0000083          ; PDPT[3] -> 3GB - 4GB (1GB Page)

    mov eax, 0x00004000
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

    ; Hand off control to Hypervisor Core at MEM_HV_CODE (0x112000)
    mov rbx, 0x00100000             ; HV_REGION_BASE (1MB)
    mov rsi, 0x00100000             ; MEM_VMCB
    mov rdi, 0x00103000             ; MEM_HSAVE
    mov rax, 0x00112000             ; MEM_HV_CODE
    jmp rax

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
