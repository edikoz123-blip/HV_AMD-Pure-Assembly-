
vmrun

; ============================================================================
; AMD SVM (AMD-V) - VMCB Diagnostic Decoding & Hardware Fault EQU Definitions
; ============================================================================

; ----------------------------------------------------------------------------
; 1. Nested Page Fault (VMEXIT_NPF @ 0x400) -> EXITINFO1 (0x078) Bitmasks
; ----------------------------------------------------------------------------
NPF_ERR_PRESENT                 equ (1 << 0)    ; 0 = Page not present, 1 = Protection violation
NPF_ERR_WRITE                   equ (1 << 1)    ; 0 = Read access, 1 = Write access
NPF_ERR_USER                    equ (1 << 2)    ; 1 = User-mode access (Always 1 in AMD NPT)
NPF_ERR_RSVD                    equ (1 << 3)    ; 1 = Reserved bit set to 1 in NPT entry
NPF_ERR_FETCH                   equ (1 << 4)    ; 1 = Instruction fetch (NX violation)
NPF_ERR_GUEST_PAGE_WALK         equ (1 << 32)   ; 1 = Fault occurred while walking Guest CR3 tables
NPF_ERR_GUEST_FINAL_TRANS       equ (1 << 33)   ; 1 = Fault occurred on final Guest Physical translation

; ----------------------------------------------------------------------------
; 2. MSR Exit (VMEXIT_MSR @ 0x07C) -> EXITINFO1 (0x078) Decoding
; ----------------------------------------------------------------------------
MSR_EXIT_READ                   equ 0           ; 0 = RDMSR caused the VMEXIT
MSR_EXIT_WRITE                  equ 1           ; 1 = WRMSR caused the VMEXIT

; ----------------------------------------------------------------------------
; 3. I/O Exit (VMEXIT_IOIO @ 0x07B) -> EXITINFO1 (0x078) Bitmasks
; ----------------------------------------------------------------------------
IOIO_TYPE_IN                    equ (1 << 0)    ; 1 = IN instruction, 0 = OUT instruction
IOIO_STR_INSTR                  equ (1 << 2)    ; 1 = String I/O (INS/OUTS)
IOIO_REP_PREFIX                 equ (1 << 3)    ; 1 = REP prefix used
IOIO_SZ_8                       equ (1 << 4)    ; 8-bit operand size
IOIO_SZ_16                      equ (1 << 5)    ; 16-bit operand size
IOIO_SZ_32                      equ (1 << 6)    ; 32-bit operand size
IOIO_PORT_SHIFT                 equ 16          ; Bits [31:16] = I/O Port Number (shr eax, 16)
IOIO_PORT_MASK                  equ 0xFFFF0000

; ----------------------------------------------------------------------------
; 4. EXITINTINFO (0x088) - Interrupted Event Decoding
; ----------------------------------------------------------------------------
EXITINT_VECTOR_MASK             equ 0xFF        ; Bits [7:0] = Vector number (0-255)
EXITINT_TYPE_SHIFT              equ 8           ; Bits [10:8] = Event Type (0=INTR, 2=NMI, 3=EXCP)
EXITINT_TYPE_MASK               equ (0x07 << 8)
EXITINT_ERRCODE_VALID           equ (1 << 11)   ; Bit 11 = Error code is valid in Bits [63:32]
EXITINT_VALID                   equ (1 << 31)   ; Bit 31 = Event was pending/active on VMEXIT

; ----------------------------------------------------------------------------
; 5. Hardware Machine Check (MCA) Diagnostic MSRs & Status Bits
; ----------------------------------------------------------------------------
; Global Machine Check Status (MSR_MCG_STATUS = 0x0000017A)
MCG_STAT_RIPV                   equ (1 << 0)    ; Restart IP Valid (Safe to resume execution)
MCG_STAT_EIPV                   equ (1 << 1)    ; Error IP Valid (RIP points to faulting instruction)
MCG_STAT_MCIP                   equ (1 << 2)    ; Machine Check In Progress

; Per-Bank Machine Check MSRs (Bank 0 Base = 0x00000400, Stride = +4 per bank)
MSR_MC0_CTL                     equ 0x00000400  ; Bank 0 Control
MSR_MC0_STATUS                  equ 0x00000401  ; Bank 0 Status (Read this to inspect CPU fault)
MSR_MC0_ADDR                    equ 0x00000402  ; Bank 0 Faulting Physical Address
MSR_MC0_MISC                    equ 0x00000403  ; Bank 0 Miscellaneous Error Info
MCA_BANK_STRIDE                 equ 4           ; Next Bank = Base + (Bank_Index * 4)

; MCi_STATUS (0x401 + 4*i) High 32-bit Flags (Returned in EDX after RDMSR)
MCA_STAT_EDX_MCA_ERR_MASK       equ 0x0000FFFF  ; Bits [15:0] (of full 64-bit) = MCA Error Code
MCA_STAT_EDX_OVERFLOW           equ (1 << 30)   ; Bit 62 = Error Overflow (Multiple faults occurred)
MCA_STAT_EDX_VALID              equ (1 << 31)   ; Bit 63 = Status Register Valid (1 = Fault logged!)

; ============================================================================
; Hypervisor Diagnostic Document (Flight Recorder) Layout @ 0x0F100
; ============================================================================
LOG_DOC_BASE                    equ (MEM_HV_FREE + 0x100)   ; 0x0000F100
LOG_DOC_MAGIC                   equ 0x474F4C5648            ; "HVLOG" Signature (64-bit)

; --- Header Offsets (First 64 Bytes @ 0x0F100 - 0x0F13F) ---
LOG_HDR_MAGIC                   equ 0x00                    ; 8 bytes: "HVLOG"
LOG_HDR_ENTRY_COUNT             equ 0x08                    ; 8 bytes: Number of logged events
LOG_HDR_WRITE_PTR               equ 0x10                    ; 8 bytes: Current physical write offset
LOG_HDR_LAST_FATAL              equ 0x18                    ; 8 bytes: Last fatal EXITCODE (if any)

; --- Per-Event Record Offsets (64 Bytes per entry, starting @ 0x0F140) ---
LOG_ENTRIES_START               equ (LOG_DOC_BASE + 0x40)   ; 0x0000F140
LOG_ENTRY_SIZE                  equ 0x40                    ; 64 bytes per event record
LOG_MAX_ENTRIES                 equ 60                      ; Fits cleanly up to 0x0FFFF (4KB boundary)

LOG_REC_SEQ_NUM                 equ 0x00                    ; 8 bytes: Event sequence # (1, 2, 3...)
LOG_REC_EXITCODE                equ 0x08                    ; 8 bytes: VMCB_CTRL_EXITCODE (0x070)
LOG_REC_EXITINFO1               equ 0x10                    ; 8 bytes: VMCB_CTRL_EXITINFO1 (0x078)
LOG_REC_EXITINFO2               equ 0x18                    ; 8 bytes: VMCB_CTRL_EXITINFO2 (0x080)
LOG_REC_EXITINTINFO             equ 0x20                    ; 8 bytes: VMCB_CTRL_EXITINTINFO (0x088)
LOG_REC_GUEST_RIP               equ 0x28                    ; 8 bytes: VMCB_STATE_RIP (0x578)
LOG_REC_GUEST_RAX               equ 0x30                    ; 8 bytes: VMCB_STATE_RAX (0x5F8)
LOG_REC_MCG_STATUS              equ 0x38                    ; 8 bytes: MSR_MCG_STATUS (0x17A)




AMD_Handler_Hypervisor:









































