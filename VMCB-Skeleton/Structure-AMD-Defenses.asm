; ============================================================================
; Modular Physical Memory Map (Base + Relative Offsets)
; Architecture: x86-64 / AMD SVM (4KB Page Aligned, Zero Overlap)
; ============================================================================
; ----------------------------------------------------------------------------
; 0. Standard Block Sizes
; ----------------------------------------------------------------------------
SIZE_4KB                        equ 0x00001000
SIZE_8KB                        equ 0x00002000
SIZE_12KB                       equ 0x00003000
SIZE_16KB                       equ 0x00004000
SIZE_64KB                       equ 0x00010000
SIZE_2MB                        equ 0x00200000
SIZE_1GB                        equ 0x40000000

; ============================================================================
; REGION A: Host Paging & Hypervisor Core (Base = 0x00004000 - 0x0001FFFF)
; ============================================================================
HV_REGION_BASE                  equ 0x00004000  ; Anchor for the entire Hypervisor (RBX)
; Relative Offsets inside HV_REGION_BASE
OFF_HOST_PML4                   equ 0x00000000  ; +0KB   (4KB: 0x04000 - 0x04FFF)
OFF_HOST_PDPT                   equ 0x00001000  ; +4KB   (4KB: 0x05000 - 0x05FFF)
OFF_HOST_PD                     equ 0x00002000  ; +8KB   (4KB: 0x06000 - 0x06FFF)
OFF_HV_GUARD_0                  equ 0x00003000  ; +12KB  (4KB: 0x07000 - 0x07FFF Guard Page)
OFF_VMCB                        equ 0x00004000  ; +16KB  (4KB: 0x08000 - 0x08FFF)
OFF_HSAVE                       equ 0x00005000  ; +20KB  (4KB: 0x09000 - 0x09FFF)
OFF_MSRPM                       equ 0x00006000  ; +24KB  (8KB: 0x0A000 - 0x0BFFF)
OFF_IOPM                        equ 0x00008000  ; +32KB  (12KB: 0x0C000 - 0x0EFFF)
OFF_HV_FREE                     equ 0x0000B000  ; +44KB  (4KB: 0x0F000 - 0x0FFFF Guest GPR Context)
OFF_HV_CODE                     equ 0x0000C000  ; +48KB  (64KB: 0x10000 - 0x1FFFF Hypervisor Code)
; Resolved Physical Addresses (Automatic calculation from HV_REGION_BASE)
MEM_HOST_PML4                   equ (HV_REGION_BASE + OFF_HOST_PML4)    ; 0x04000
MEM_HOST_PDPT                   equ (HV_REGION_BASE + OFF_HOST_PDPT)    ; 0x05000
MEM_HOST_PD                     equ (HV_REGION_BASE + OFF_HOST_PD)      ; 0x06000
MEM_VMCB                        equ (HV_REGION_BASE + OFF_VMCB)         ; 0x08000
MEM_HSAVE                       equ (HV_REGION_BASE + OFF_HSAVE)        ; 0x09000
MEM_MSRPM                       equ (HV_REGION_BASE + OFF_MSRPM)        ; 0x0A000
MEM_IOPM                        equ (HV_REGION_BASE + OFF_IOPM)         ; 0x0C000
MEM_HV_FREE                     equ (HV_REGION_BASE + OFF_HV_FREE)      ; 0x0F000
MEM_HV_CODE                     equ (HV_REGION_BASE + OFF_HV_CODE)      ; 0x10000

; ============================================================================
; REGION B: Guest Nested Page Tables - NPT (Base = 0x00020000 - 0x0002FFFF)
; ============================================================================
NPT_REGION_BASE                 equ 0x00020000  ; Anchor for NPT Tables
; Relative Offsets inside NPT_REGION_BASE
OFF_NPT_PML4                    equ 0x00000000  ; +0KB   (4KB: 0x20000 - 0x20FFF)
OFF_NPT_PDPT                    equ 0x00001000  ; +4KB   (4KB: 0x21000 - 0x21FFF)
OFF_NPT_PD                      equ 0x00002000  ; +8KB   (4KB: 0x22000 - 0x22FFF)
OFF_NPT_PT                      equ 0x00003000  ; +12KB  (4KB: 0x23000 - 0x23FFF)
; (0x24000 - 0x2FFFF: 48KB Reserved for future NPT expansion)
; Resolved Physical Addresses (Automatic calculation from NPT_REGION_BASE)
MEM_NPT_PML4                    equ (NPT_REGION_BASE + OFF_NPT_PML4)    ; 0x20000
MEM_NPT_PDPT                    equ (NPT_REGION_BASE + OFF_NPT_PDPT)    ; 0x21000
MEM_NPT_PD                      equ (NPT_REGION_BASE + OFF_NPT_PD)      ; 0x22000
MEM_NPT_PT                      equ (NPT_REGION_BASE + OFF_NPT_PT)      ; 0x23000

; ============================================================================
; REGION C: Guest Isolated Physical Space (Base = 0x00030000 - 0x3FFFFFFF)
; ============================================================================
GUEST_REGION_BASE               equ 0x00030000  ; First Guest-accessible Physical Frame
; Relative Offsets inside GUEST_REGION_BASE
OFF_GUEST_CODE                  equ 0x00000000  ; +0KB   (0x30000: Guest Entry Point)
OFF_GUEST_DATA                  equ 0x00010000  ; +64KB  (0x40000: Guest Data / GDT / IDT / Stack)
; Resolved Physical Addresses
MEM_GUEST_CODE                  equ (GUEST_REGION_BASE + OFF_GUEST_CODE) ; 0x30000
MEM_GUEST_DATA                  equ (GUEST_REGION_BASE + OFF_GUEST_DATA) ; 0x40000
MEM_GUEST_LIMIT                 equ SIZE_1GB                             ; 0x40000000










; ============================================================================
; AMD SVM (AMD-V) - Memory Key (NPT), Permission Maps & Exit Info Defines
; ============================================================================

; ----------------------------------------------------------------------------
; 6. Nested Page Tables (NPT) Entry Flags (64-bit Page Table Entries)
; ----------------------------------------------------------------------------
NPT_PRESENT                     equ (1 << 0)    ; Page is present in physical memory
NPT_WRITE                       equ (1 << 1)    ; Read/Write permission (0 = Read-Only)
NPT_USER                        equ (1 << 2)    ; MANDATORY for NPT! Must be 1 for Guest access
NPT_PWT                         equ (1 << 3)    ; Page-Level Writethrough
NPT_PCD                         equ (1 << 4)    ; Page-Level Cache Disable
NPT_ACCESSED                    equ (1 << 5)    ; Page was accessed
NPT_DIRTY                       equ (1 << 6)    ; Page was written to
NPT_PAGE_SIZE                   equ (1 << 7)    ; 1 = Huge Page (2MB in PDE, 1GB in PDPTE)
NPT_GLOBAL                      equ (1 << 8)    ; Global page
NPT_NX                          equ (1 << 63)   ; No-Execute (Disable instruction fetch)

; Common NPT Permission Combinations
NPT_RWX                         equ (NPT_PRESENT | NPT_WRITE | NPT_USER)
NPT_RO                          equ (NPT_PRESENT | NPT_USER)
NPT_RW_NX                       equ (NPT_PRESENT | NPT_WRITE | NPT_USER | NPT_NX)
NPT_ADDR_MASK                   equ 0x000FFFFFFFFFF000 ; Physical 4KB aligned address mask

; NPT Exit Error Flags (Written to VMCB_CTRL_EXITINFO1 on VMEXIT_NPF = 0x400)
NPF_ERR_PRESENT                 equ (1 << 0)    ; 0 = Non-present page, 1 = Protection violation
NPF_ERR_WRITE                   equ (1 << 1)    ; 1 = Fault caused by write access
NPF_ERR_USER                    equ (1 << 2)    ; 1 = Fault caused by user-mode access
NPF_ERR_RSVD                    equ (1 << 3)    ; 1 = Reserved bit set in NPT entry
NPF_ERR_FETCH                   equ (1 << 4)    ; 1 = Fault caused by instruction fetch
NPF_ERR_GUEST_PAGE_WALK         equ (1 << 32)   ; 1 = Fault during guest page table walk
NPF_ERR_FINAL_TRANSLATION       equ (1 << 33)   ; 1 = Fault on final GPA -> HPA translation

; ============================================================================
; Hermetic 1GB Nested Page Tables (NPT) Builder - AMD SVM (Ryzen 5 3400G)
; Rules: Zero RET, Zero Indirect JMP, Zero Stack Usage (RSP untouched)
; ============================================================================
MEM_NPT_PML4                    equ 0x20000     ; Level 4: nPML4 (512GB per entry)
MEM_NPT_PDPT                    equ 0x21000     ; Level 3: nPDPT (1GB per entry)
MEM_NPT_PD                      equ 0x22000     ; Level 2: nPD   (2MB per entry)
MEM_NPT_PT                      equ 0x23000     ; Level 1: nPT   (4KB per entry - first 2MB)
NPT_TABLES_TOTAL_SIZE           equ 0x4000      ; 16KB total (4 pages * 4KB)
NPT_HV_GUARD_START_PAGE         equ 0x04        ; 0x04000 (Start of HV_REGION_BASE)
NPT_HV_GUARD_END_PAGE           equ 0x30        ; 0x30000 (Start of MEM_GUEST_CODE)
NPT_2MB_PAGE_SIZE               equ 0x200000    ; 2MB step for PDE Huge Pages

; ----------------------------------------------------------------------------
; 7. Permission Map Sizes & Offsets (IOPM & MSRPM)
; ----------------------------------------------------------------------------
IOPM_SIZE                       equ 0x3000      ; 12KB (3 contiguous 4KB pages)
MSRPM_SIZE                      equ 0x2000      ; 8KB (2 contiguous 4KB pages)

; MSRPM Range Byte Offsets (Each MSR uses 2 bits: Bit 0 = Read, Bit 1 = Write)
MSRPM_RANGE_0_OFFSET            equ 0x0000      ; MSRs 0x00000000 - 0x00001FFF (2KB)
MSRPM_RANGE_1_OFFSET            equ 0x0800      ; MSRs 0xC0000000 - 0xC0001FFF (2KB)
MSRPM_RANGE_2_OFFSET            equ 0x1000      ; MSRs 0xC0010000 - 0xC0011FFF (2KB)
MSRPM_RANGE_3_OFFSET            equ 0x1800      ; Reserved (2KB - set all bits to 1)

; ----------------------------------------------------------------------------
; 8. IOIO Exit Info Flags (VMCB_CTRL_EXITINFO1 on VMEXIT_IOIO = 0x07B)
; ----------------------------------------------------------------------------
IOIO_TYPE_IN                    equ (1 << 0)    ; 1 = IN (Read), 0 = OUT (Write)
IOIO_STR                        equ (1 << 2)    ; 1 = String instruction (INS/OUTS)
IOIO_REP                        equ (1 << 3)    ; 1 = REP prefix present
IOIO_SZ_8                       equ (1 << 4)    ; 8-bit operand size
IOIO_SZ_16                      equ (1 << 5)    ; 16-bit operand size
IOIO_SZ_32                      equ (1 << 6)    ; 32-bit operand size
IOIO_PORT_SHIFT                 equ 16          ; Port number is in bits [31:16]
IOIO_PORT_MASK                  equ 0xFFFF0000

; ----------------------------------------------------------------------------
; 9. x86 Architectural Exception Vectors (For Intercepts & Event Injection)
; ----------------------------------------------------------------------------
EXCP_DE                         equ 0           ; #DE - Divide Error
EXCP_DB                         equ 1           ; #DB - Debug Exception
EXCP_NMI                        equ 2           ; NMI - Non-Maskable Interrupt
EXCP_BP                         equ 3           ; #BP - Breakpoint (INT3)
EXCP_OF                         equ 4           ; #OF - Overflow
EXCP_BR                         equ 5           ; #BR - BOUND Range Exceeded
EXCP_UD                         equ 6           ; #UD - Invalid Opcode
EXCP_NM                         equ 7           ; #NM - Device Not Available
EXCP_DF                         equ 8           ; #DF - Double Fault
EXCP_TS                         equ 10          ; #TS - Invalid TSS
EXCP_NP                         equ 11          ; #NP - Segment Not Present
EXCP_SS                         equ 12          ; #SS - Stack-Segment Fault
EXCP_GP                         equ 13          ; #GP - General Protection Fault
EXCP_PF                         equ 14          ; #PF - Page Fault
EXCP_MF                         equ 16          ; #MF - x87 FPU Floating-Point Error
EXCP_AC                         equ 17          ; #AC - Alignment Check
EXCP_MC                         equ 18          ; #MC - Machine Check
EXCP_XM                         equ 19          ; #XM - SIMD Floating-Point Exception
EXCP_VE                         equ 20          ; #VE - Virtualization Exception


; ============================================================================
; Hermetic 3GB Nested Page Tables (NPT) Builder - AMD SVM (QEMU -m 3G)
; Rules: Zero RET, Zero Indirect JMP, Zero Stack Usage (RSP untouched)
; ============================================================================
; --- Additional NPT Page Directory Offsets inside NPT_REGION_BASE (0x20000) ---
OFF_NPT_PD_1                    equ 0x00004000  ; +16KB (4KB: 0x24000 - 0x24FFF -> Covers 1GB - 2GB)
OFF_NPT_PD_2                    equ 0x00005000  ; +20KB (4KB: 0x25000 - 0x25FFF -> Covers 2GB - 3GB)
NPT_TABLES_TOTAL_SIZE           equ 0x00006000  ; 24KB total (6 tables * 4KB: 0x20000 - 0x25FFF)

hypervisor_init_npt:
; Anchor NPT_REGION_BASE (0x20000) in RBX
mov rbx, NPT_REGION_BASE

; ------------------------------------------------------------------------
; 1. Zero out all 6 NPT Page Tables (24KB: 0x20000 - 0x25FFF)
; ------------------------------------------------------------------------
lea rdi, [rbx + OFF_NPT_PML4]
xor eax, eax
mov ecx, (NPT_TABLES_TOTAL_SIZE / 8)
rep stosq

; ------------------------------------------------------------------------
; 2. Link nPML4[0] -> nPDPT
; ------------------------------------------------------------------------
lea rax, [rbx + OFF_NPT_PDPT + NPT_RWX]
mov [rbx + OFF_NPT_PML4], rax

; ------------------------------------------------------------------------
; 3. Link nPDPT[0..2] -> nPD_0 (0-1GB), nPD_1 (1-2GB), nPD_2 (2-3GB)
; ------------------------------------------------------------------------
lea rax, [rbx + OFF_NPT_PD + NPT_RWX]
mov [rbx + OFF_NPT_PDPT + 0], rax               ; nPDPT[0] -> 0GB - 1GB
lea rax, [rbx + OFF_NPT_PD_1 + NPT_RWX]
mov [rbx + OFF_NPT_PDPT + 8], rax               ; nPDPT[1] -> 1GB - 2GB
lea rax, [rbx + OFF_NPT_PD_2 + NPT_RWX]
mov [rbx + OFF_NPT_PDPT + 16], rax              ; nPDPT[2] -> 2GB - 3GB

; ------------------------------------------------------------------------
; 4. Link nPD_0[0] -> nPT (4KB granularity for first 2MB)
; ------------------------------------------------------------------------
lea rax, [rbx + OFF_NPT_PT + NPT_RWX]
mov [rbx + OFF_NPT_PD], rax

; ------------------------------------------------------------------------
; 5. Populate nPD_0[1..511] -> 2MB Huge Pages (Covers 2MB up to 1GB)
; ------------------------------------------------------------------------
lea rdi, [rbx + OFF_NPT_PD + 8]                 ; Start at nPD_0[1]
mov ecx, 1                                      ; Entry index 1..511
mov rdx, SIZE_2MB                               ; Start PA = 0x00200000 (2MB)
.map_gb0_2mb_loop:
cmp ecx, 512
jge .map_gb1_gb2_setup
mov rax, rdx
or rax, (NPT_RWX | NPT_PAGE_SIZE)
mov [rdi], rax
add rdi, 8
add rdx, SIZE_2MB
inc ecx
jmp .map_gb0_2mb_loop

; ------------------------------------------------------------------------
; 6. Populate nPD_1 & nPD_2 [0..1023] -> 2MB Huge Pages (Covers 1GB to 3GB)
;    Both tables are contiguous at 0x24000 - 0x25FFF (1024 entries total)
; ------------------------------------------------------------------------
.map_gb1_gb2_setup:
lea rdi, [rbx + OFF_NPT_PD_1]                   ; Start at nPD_1 (0x24000)
xor ecx, ecx                                    ; Counter 0..1023
mov rdx, SIZE_1GB                               ; Start PA = 0x40000000 (1GB)
.map_gb1_gb2_loop:
cmp ecx, 1024
jge .build_first_2mb_pt
mov rax, rdx
or rax, (NPT_RWX | NPT_PAGE_SIZE)
mov [rdi], rax
add rdi, 8
add rdx, SIZE_2MB
inc ecx
jmp .map_gb1_gb2_loop

; ------------------------------------------------------------------------
; 7. Populate nPT[0..511] -> 4KB Pages (First 2MB with HV Isolation)
; ------------------------------------------------------------------------
.build_first_2mb_pt:
lea rdi, [rbx + OFF_NPT_PT]                     ; Pointer to nPT (0x23000)
xor ecx, ecx                                    ; Page index 0..511
xor edx, edx                                    ; Current PA = 0x00000
.map_4kb_loop:
cmp ecx, 512
jge .npt_build_done

; Isolate Hypervisor & NPT Regions (0x04000 - 0x2FFFF)
cmp ecx, NPT_HV_GUARD_START_PAGE
jl .map_page_rwx                                ; 0x00000 - 0x03FFF -> Allow
cmp ecx, NPT_HV_GUARD_END_PAGE
jl .skip_protected_page                         ; 0x04000 - 0x2FFFF -> Leave 0 (BLOCKED!)
.map_page_rwx:
mov rax, rdx
or rax, NPT_RWX
mov [rdi], rax
.skip_protected_page:
add rdi, 8
add rdx, SIZE_4KB
inc ecx
jmp .map_4kb_loop
.npt_build_done:
