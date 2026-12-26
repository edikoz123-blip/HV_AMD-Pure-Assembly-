; ============================================================================
; AMD SVM (AMD-V) - VMCB State Save Area Offsets (Base: 0x400)
; ============================================================================

VMCB_STATE_BASE             equ 0x400

; --- Segment Registers (Selector: +0, Attrib: +2, Limit: +4, Base: +8) ---
VMCB_STATE_ES_SEL           equ 0x400
VMCB_STATE_ES_ATTRIB        equ 0x402
VMCB_STATE_ES_LIMIT         equ 0x404
VMCB_STATE_ES_BASE          equ 0x408

VMCB_STATE_CS_SEL           equ 0x410
VMCB_STATE_CS_ATTRIB        equ 0x412
VMCB_STATE_CS_LIMIT         equ 0x414
VMCB_STATE_CS_BASE          equ 0x418

VMCB_STATE_SS_SEL           equ 0x420
VMCB_STATE_SS_ATTRIB        equ 0x422
VMCB_STATE_SS_LIMIT         equ 0x424
VMCB_STATE_SS_BASE          equ 0x428

VMCB_STATE_DS_SEL           equ 0x430
VMCB_STATE_DS_ATTRIB        equ 0x432
VMCB_STATE_DS_LIMIT         equ 0x434
VMCB_STATE_DS_BASE          equ 0x438

VMCB_STATE_FS_SEL           equ 0x440
VMCB_STATE_FS_ATTRIB        equ 0x442
VMCB_STATE_FS_LIMIT         equ 0x444
VMCB_STATE_FS_BASE          equ 0x448

VMCB_STATE_GS_SEL           equ 0x450
VMCB_STATE_GS_ATTRIB        equ 0x452
VMCB_STATE_GS_LIMIT         equ 0x454
VMCB_STATE_GS_BASE          equ 0x458

; --- Descriptor Tables & Task Registers ---
VMCB_STATE_GDTR_LIMIT       equ 0x464
VMCB_STATE_GDTR_BASE        equ 0x468

VMCB_STATE_LDTR_SEL         equ 0x470
VMCB_STATE_LDTR_ATTRIB      equ 0x472
VMCB_STATE_LDTR_LIMIT       equ 0x474
VMCB_STATE_LDTR_BASE        equ 0x478

VMCB_STATE_IDTR_LIMIT       equ 0x484
VMCB_STATE_IDTR_BASE        equ 0x488

VMCB_STATE_TR_SEL           equ 0x490
VMCB_STATE_TR_ATTRIB        equ 0x492
VMCB_STATE_TR_LIMIT         equ 0x494
VMCB_STATE_TR_BASE          equ 0x498

; --- Privilege Level & Extended Feature Enable ---
VMCB_STATE_CPL              equ 0x4CB
VMCB_STATE_EFER             equ 0x4D0

; --- Control & Debug Registers ---
VMCB_STATE_CR4              equ 0x548
VMCB_STATE_CR3              equ 0x550
VMCB_STATE_CR0              equ 0x558
VMCB_STATE_DR7              equ 0x560
VMCB_STATE_DR6              equ 0x568

; --- Execution & Stack State ---
VMCB_STATE_RFLAGS           equ 0x570
VMCB_STATE_RIP              equ 0x578
VMCB_STATE_RSP              equ 0x5D8
VMCB_STATE_RAX              equ 0x5F8

; --- Syscall / Sysenter & SwapGS MSRs (Saved/Loaded via VMSAVE/VMLOAD) ---
VMCB_STATE_STAR             equ 0x600
VMCB_STATE_LSTAR            equ 0x608
VMCB_STATE_CSTAR            equ 0x610
VMCB_STATE_SFMASK           equ 0x618
VMCB_STATE_KERNEL_GS_BASE   equ 0x620
VMCB_STATE_SYSENTER_CS      equ 0x628
VMCB_STATE_SYSENTER_ESP     equ 0x630
VMCB_STATE_SYSENTER_EIP     equ 0x638

; --- Page Fault & PAT ---
VMCB_STATE_CR2              equ 0x640
VMCB_STATE_G_PAT            equ 0x668

; ============================================================================
; AMD SVM (AMD-V) - Additional VMCB State Save Area Offsets (0x670 - 0xFFF)
; ============================================================================

; --- Debug & LBR (Last Branch Record) Virtualization MSRs ---
VMCB_STATE_DBGCTL           equ 0x670   ; 8 bytes - Debug Control MSR
VMCB_STATE_BR_FROM          equ 0x678   ; 8 bytes - Last Branch From IP
VMCB_STATE_BR_TO            equ 0x680   ; 8 bytes - Last Branch To IP
VMCB_STATE_LASTEXCPFROM     equ 0x688   ; 8 bytes - Last Exception From IP
VMCB_STATE_LASTEXCPTO       equ 0x690   ; 8 bytes - Last Exception To IP

; --- SEV-ES / SEV-SNP Encrypted State Area (Optional / Advanced) ---
; Note: The following fields are only used when SEV-ES (Encrypted State) is enabled
VMCB_STATE_SPEC_CTRL        equ 0x6E0   ; 8 bytes - Speculation Control MSR (IBRS/STIBP/SSBD)
VMCB_STATE_PKRU             equ 0x708   ; 4 bytes - Protection Key Rights for User pages
VMCB_STATE_TSC_AUX          equ 0x70C   ; 4 bytes - TSC_AUX MSR (RDTSCP)

; --- General Purpose Registers (USED ONLY IN SEV-ES VMSA!) ---
; Warning: In standard SVM mode (without SEV-ES), the CPU does NOT read or write these in the VMCB!
; In standard mode, you must manually save and restore them on the Host stack or a custom struct.
VMCB_STATE_SEV_RCX          equ 0x710   ; 8 bytes
VMCB_STATE_SEV_RDX          equ 0x718   ; 8 bytes
VMCB_STATE_SEV_RBX          equ 0x720   ; 8 bytes
VMCB_STATE_SEV_RBP          equ 0x730   ; 8 bytes (0x728 is Reserved)
VMCB_STATE_SEV_RSI          equ 0x738   ; 8 bytes
VMCB_STATE_SEV_RDI          equ 0x740   ; 8 bytes
VMCB_STATE_SEV_R8           equ 0x748   ; 8 bytes
VMCB_STATE_SEV_R9           equ 0x750   ; 8 bytes
VMCB_STATE_SEV_R10          equ 0x758   ; 8 bytes
VMCB_STATE_SEV_R11          equ 0x760   ; 8 bytes
VMCB_STATE_SEV_R12          equ 0x768   ; 8 bytes
VMCB_STATE_SEV_R13          equ 0x770   ; 8 bytes
VMCB_STATE_SEV_R14          equ 0x778   ; 8 bytes
VMCB_STATE_SEV_R15          equ 0x780   ; 8 bytes

; --- Total VMCB Size ---
VMCB_TOTAL_SIZE             equ 0x1000  ; 4096 bytes (4KB Page)

; ============================================================================
; AMD SVM (AMD-V) - Pure Hypervisor VMCB & Execution Defines (No MSRs)
; ============================================================================

; ----------------------------------------------------------------------------
; 1. CPUID Leaves & Feature Flags for SVM
; ----------------------------------------------------------------------------
CPUID_EXT_FEATURES              equ 0x80000001  ; ECX Bit 2 = SVM
CPUID_SVM_FEATURE_BIT           equ (1 << 2)

CPUID_SVM_REV_AND_FEATURES      equ 0x8000000A  ; EAX = SVM Rev, EBX = NASID, EDX = Features
SVM_FEAT_NP                     equ (1 << 0)    ; Nested Paging (NPT)
SVM_FEAT_LBR_VIRT               equ (1 << 1)    ; LBR Virtualization
SVM_FEAT_SVML                   equ (1 << 2)    ; SVM Lock
SVM_FEAT_NRIPS                  equ (1 << 3)    ; Next RIP Save (nRIP)
SVM_FEAT_TSC_RATE_MSR           equ (1 << 4)    ; TSC Ratio MSR
SVM_FEAT_VMCB_CLEAN             equ (1 << 5)    ; VMCB Clean Bits
SVM_FEAT_FLUSH_BY_ASID          equ (1 << 6)    ; Flush by ASID
SVM_FEAT_DECODE_ASSISTS         equ (1 << 7)    ; Decode Assists
SVM_FEAT_PAUSE_FILTER           equ (1 << 10)   ; Pause Intercept Filter
SVM_FEAT_AVIC                   equ (1 << 13)   ; Advanced Virtual Interrupt Controller
SVM_FEAT_VMSAVE_VIRT            equ (1 << 15)   ; Virtualized VMSAVE/VMLOAD
SVM_FEAT_VGIF                   equ (1 << 16)   ; Virtual Global Interrupt Flag

; ----------------------------------------------------------------------------
; 2. VMCB Control Area Offsets (Base: 0x000 - 0x3FF)
; ----------------------------------------------------------------------------
VMCB_CTRL_BASE                  equ 0x000

; --- Intercept Vectors ---
VMCB_CTRL_INTERCEPT_CR_READ     equ 0x000       ; 2 bytes (Bits 0-15: CR0-CR15 Read)
VMCB_CTRL_INTERCEPT_CR_WRITE    equ 0x002       ; 2 bytes (Bits 0-15: CR0-CR15 Write)
VMCB_CTRL_INTERCEPT_DR_READ     equ 0x004       ; 2 bytes (Bits 0-15: DR0-DR15 Read)
VMCB_CTRL_INTERCEPT_DR_WRITE    equ 0x006       ; 2 bytes (Bits 0-15: DR0-DR15 Write)
VMCB_CTRL_INTERCEPT_EXCEPTIONS  equ 0x008       ; 4 bytes (Bits 0-31: Exception Vectors 0-31)
VMCB_CTRL_INTERCEPT_MISC1       equ 0x00C       ; 4 bytes (Misc Instructions 1)
VMCB_CTRL_INTERCEPT_MISC2       equ 0x010       ; 4 bytes (Misc Instructions 2)
VMCB_CTRL_INTERCEPT_MISC3       equ 0x014       ; 4 bytes (Misc Instructions 3)

; --- Filters & Permission Bitmaps ---
VMCB_CTRL_PAUSE_FILTER_THRESH   equ 0x03C       ; 2 bytes - Pause Filter Threshold
VMCB_CTRL_PAUSE_FILTER_COUNT    equ 0x03E       ; 2 bytes - Pause Filter Count
VMCB_CTRL_IOPM_BASE_PA          equ 0x040       ; 8 bytes - Physical Base Address of IOPM (12KB, 4KB aligned)
VMCB_CTRL_MSRPM_BASE_PA         equ 0x048       ; 8 bytes - Physical Base Address of MSRPM (8KB, 4KB aligned)
VMCB_CTRL_TSC_OFFSET            equ 0x050       ; 8 bytes - TSC Offset added to Guest RDTSC

; --- Guest ASID & TLB Control ---
VMCB_CTRL_GUEST_ASID            equ 0x058       ; 4 bytes - Guest Address Space ID (Must be >= 1)
VMCB_CTRL_TLB_CONTROL           equ 0x05C       ; 1 byte  - TLB Flush Control
TLB_CTRL_DO_NOTHING             equ 0x00
TLB_CTRL_FLUSH_ALL              equ 0x01
TLB_CTRL_FLUSH_GUEST_ASID       equ 0x03
TLB_CTRL_FLUSH_GUEST_NONGLOBAL  equ 0x07

; --- Virtual Interrupts (V_IRQ / V_TPR / GIF) ---
VMCB_CTRL_V_TPR                 equ 0x060       ; 1 byte  - Virtual TPR (Bits 3:0)
VMCB_CTRL_V_IRQ                 equ 0x061       ; 1 byte  - Virtual IRQ pending (Bit 0)
VMCB_CTRL_V_INTR_PRIO           equ 0x062       ; 1 byte  - Virtual Interrupt Priority (Bits 3:0)
VMCB_CTRL_V_IGN_TPR             equ 0x063       ; 1 byte  - Virtual Ignore TPR (Bit 0)
VMCB_CTRL_V_INTR_MASKING        equ 0x064       ; 1 byte  - Virtualize RFLAGS.IF / CR8 (Bit 0)
VMCB_CTRL_V_GIF                 equ 0x065       ; 1 byte  - Virtual GIF (Bit 0)
VMCB_CTRL_V_INTR_VECTOR         equ 0x068       ; 1 byte  - Virtual Interrupt Vector (Bits 7:0)

; --- Interrupt Shadow & Exit Information ---
VMCB_CTRL_INTERRUPT_SHADOW      equ 0x06C       ; 8 bytes - Bit 0 = Guest in Interrupt Shadow (STI/MOV SS)
VMCB_CTRL_EXITCODE              equ 0x070       ; 8 bytes - VMEXIT Reason Code
VMCB_CTRL_EXITINFO1             equ 0x078       ; 8 bytes - Exit Info 1
VMCB_CTRL_EXITINFO2             equ 0x080       ; 8 bytes - Exit Info 2
VMCB_CTRL_EXITINTINFO           equ 0x088       ; 8 bytes - Exit Interrupt Info

; --- Nested Paging (NPT) & AVIC ---
VMCB_CTRL_NP_ENABLE             equ 0x090       ; 8 bytes - Bit 0 = Enable Nested Paging (NPT)
VMCB_CTRL_AVIC_APIC_BAR         equ 0x098       ; 8 bytes - AVIC APIC BAR
VMCB_CTRL_GHCB_PA               equ 0x0A0       ; 8 bytes - Guest-Host Communication Block PA

; --- Event Injection ---
VMCB_CTRL_EVENTINJ              equ 0x0A8       ; 8 bytes - Event Injection Field
EVENTINJ_VALID                  equ (1 << 31)   ; Valid bit
EVENTINJ_ERRCODE_VALID          equ (1 << 11)   ; Error code valid bit
EVENTINJ_TYPE_INTR              equ (0 << 8)
EVENTINJ_TYPE_NMI               equ (2 << 8)
EVENTINJ_TYPE_EXCEPTION         equ (3 << 8)
EVENTINJ_TYPE_SOFT_INT          equ (4 << 8)

VMCB_CTRL_N_CR3                 equ 0x0B0       ; 8 bytes - Nested Page Table CR3 (Host PML4 PA)

; --- LBR Virtualization & VMCB Clean Bits ---
VMCB_CTRL_LBR_VIRT_ENABLE       equ 0x0B8       ; 8 bytes - Bit 0 = Enable LBR Virtualization
VMCB_CTRL_VMCB_CLEAN            equ 0x0C0       ; 4 bytes - VMCB Clean Bits (0 = Reload all)
VMCB_CTRL_NRIP                  equ 0x0C8       ; 8 bytes - Next Sequential RIP

; --- Instruction Bytes & APIC Backing ---
VMCB_CTRL_NUM_OF_BYTES_FETCHED  equ 0x0D0       ; 1 byte  - Number of guest instruction bytes fetched
VMCB_CTRL_GUEST_INST_BYTES      equ 0x0D1       ; 15 bytes - Fetched guest instruction bytes
VMCB_CTRL_AVIC_BACKING_PAGE_PA  equ 0x0E0       ; 8 bytes - AVIC Backing Page PA
VMCB_CTRL_AVIC_LOGICAL_TABLE_PA equ 0x0F0       ; 8 bytes - AVIC Logical APIC ID Table PA
VMCB_CTRL_AVIC_PHYS_TABLE_PA    equ 0x0F8       ; 8 bytes - AVIC Physical APIC ID Table PA
VMCB_CTRL_VMSA_PA               equ 0x108       ; 8 bytes - VMSA Physical Address (SEV-ES)

; ----------------------------------------------------------------------------
; 3. Intercept Vector Bitmasks (MISC1 @ 0x00C, MISC2 @ 0x010)
; ----------------------------------------------------------------------------
; MISC1 (0x00C)
INTERCEPT_INTR                  equ (1 << 0)
INTERCEPT_NMI                   equ (1 << 1)
INTERCEPT_SMI                   equ (1 << 2)
INTERCEPT_INIT                  equ (1 << 3)
INTERCEPT_VINTR                 equ (1 << 4)
INTERCEPT_CR0_SEL_WRITE         equ (1 << 5)
INTERCEPT_IDTR_READ             equ (1 << 6)
INTERCEPT_GDTR_READ             equ (1 << 7)
INTERCEPT_LDTR_READ             equ (1 << 8)
INTERCEPT_TR_READ               equ (1 << 9)
INTERCEPT_IDTR_WRITE            equ (1 << 10)
INTERCEPT_GDTR_WRITE            equ (1 << 11)
INTERCEPT_LDTR_WRITE            equ (1 << 12)
INTERCEPT_TR_WRITE              equ (1 << 13)
INTERCEPT_RDTSC                 equ (1 << 14)
INTERCEPT_RDPMC                 equ (1 << 15)
INTERCEPT_PUSHF                 equ (1 << 16)
INTERCEPT_POPF                  equ (1 << 17)
INTERCEPT_CPUID                 equ (1 << 18)
INTERCEPT_RSM                   equ (1 << 19)
INTERCEPT_IRET                  equ (1 << 20)
INTERCEPT_INTN                  equ (1 << 21)
INTERCEPT_INVD                  equ (1 << 22)
INTERCEPT_PAUSE                 equ (1 << 23)
INTERCEPT_HLT                   equ (1 << 24)
INTERCEPT_INVLPG                equ (1 << 25)
INTERCEPT_INVLPGA               equ (1 << 26)
INTERCEPT_IOIO_PROT             equ (1 << 27)
INTERCEPT_MSR_PROT              equ (1 << 28)
INTERCEPT_TASK_SWITCH           equ (1 << 29)
INTERCEPT_FERR_FREEZE           equ (1 << 30)
INTERCEPT_SHUTDOWN              equ (1 << 31)

; MISC2 (0x010)
INTERCEPT_VMRUN                 equ (1 << 0)
INTERCEPT_VMMCALL               equ (1 << 1)
INTERCEPT_VMLOAD                equ (1 << 2)
INTERCEPT_VMSAVE                equ (1 << 3)
INTERCEPT_STGI                  equ (1 << 4)
INTERCEPT_CLGI                  equ (1 << 5)
INTERCEPT_SKINIT                equ (1 << 6)
INTERCEPT_RDTSCP                equ (1 << 7)
INTERCEPT_ICEBP                 equ (1 << 8)
INTERCEPT_WBINVD                equ (1 << 9)
INTERCEPT_MONITOR               equ (1 << 10)
INTERCEPT_MWAIT                 equ (1 << 11)
INTERCEPT_MWAIT_COND            equ (1 << 12)
INTERCEPT_XSETBV                equ (1 << 13)
INTERCEPT_RDPRU                 equ (1 << 14)

; ----------------------------------------------------------------------------
; 4. VMEXIT Codes (VMCB_CTRL_EXITCODE @ 0x070)
; ----------------------------------------------------------------------------
VMEXIT_CR0_READ                 equ 0x000
VMEXIT_CR3_READ                 equ 0x003
VMEXIT_CR4_READ                 equ 0x004
VMEXIT_CR0_WRITE                equ 0x010
VMEXIT_CR3_WRITE                equ 0x013
VMEXIT_CR4_WRITE                equ 0x014
VMEXIT_EXCP_BASE                equ 0x040
VMEXIT_INTR                     equ 0x060
VMEXIT_NMI                      equ 0x061
VMEXIT_SMI                      equ 0x062
VMEXIT_INIT                     equ 0x063
VMEXIT_VINTR                    equ 0x064
VMEXIT_RDTSC                    equ 0x06E
VMEXIT_CPUID                    equ 0x072
VMEXIT_HLT                      equ 0x078
VMEXIT_IOIO                     equ 0x07B
VMEXIT_MSR                      equ 0x07C
VMEXIT_SHUTDOWN                 equ 0x07F
VMEXIT_VMRUN                    equ 0x080
VMEXIT_VMMCALL                  equ 0x081
VMEXIT_VMLOAD                   equ 0x082
VMEXIT_VMSAVE                   equ 0x083
VMEXIT_STGI                     equ 0x084
VMEXIT_CLGI                     equ 0x085
VMEXIT_NPF                      equ 0x400
VMEXIT_INVALID                  equ -1
VMEXIT_BUSY                     equ -2

; ----------------------------------------------------------------------------
; 5. Segment Descriptor Attribute Flags (16-bit VMCB Attrib Format)
; ----------------------------------------------------------------------------
SEG_ATTR_TYPE_CODE_RX           equ 0x000B      ; Execute/Read, Accessed
SEG_ATTR_TYPE_DATA_RW           equ 0x0003      ; Read/Write, Accessed
SEG_ATTR_TYPE_TSS_AVAIL         equ 0x0009      ; 64-bit TSS (Available)
SEG_ATTR_S                      equ (1 << 4)    ; Descriptor type (1 = Code/Data, 0 = System)
SEG_ATTR_DPL_0                  equ (0 << 5)    ; Ring 0
SEG_ATTR_DPL_3                  equ (3 << 5)    ; Ring 3
SEG_ATTR_P                      equ (1 << 7)    ; Present
SEG_ATTR_L                      equ (1 << 9)    ; 64-bit Long Mode (Code segment)
SEG_ATTR_DB                     equ (1 << 10)   ; Default operation size (0 for 64-bit CS)
SEG_ATTR_G                      equ (1 << 11)   ; Granularity (1 = 4KB pages)
; Common Pre-built 64-bit Segment Attributes
SEG_ATTR_64BIT_CS               equ (SEG_ATTR_TYPE_CODE_RX | SEG_ATTR_S | SEG_ATTR_P | SEG_ATTR_L | SEG_ATTR_G) ; 0x0A9B
SEG_ATTR_64BIT_DS               equ (SEG_ATTR_TYPE_DATA_RW | SEG_ATTR_S | SEG_ATTR_P | SEG_ATTR_DB | SEG_ATTR_G); 0x0C93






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
; AMD SVM (AMD-V) - Control Registers, RFLAGS & Host GPR Context Offsets
; ============================================================================

; ----------------------------------------------------------------------------
; 10. Architectural Control Register & RFLAGS Bits (For Guest VMCB State)
; ----------------------------------------------------------------------------
; CR0 Bits
CR0_PE                          equ (1 << 0)    ; Protected Mode Enable (Mandatory for Long Mode)
CR0_MP                          equ (1 << 1)    ; Monitor Coprocessor
CR0_EM                          equ (1 << 2)    ; Emulation
CR0_TS                          equ (1 << 3)    ; Task Switched
CR0_ET                          equ (1 << 4)    ; Extension Type (Hardwired to 1)
CR0_NE                          equ (1 << 5)    ; Numeric Error
CR0_WP                          equ (1 << 16)   ; Write Protect
CR0_AM                          equ (1 << 18)   ; Alignment Mask
CR0_NW                          equ (1 << 29)   ; Not Write-through
CR0_CD                          equ (1 << 30)   ; Cache Disable
CR0_PG                          equ (1 << 31)   ; Paging Enable (Mandatory for Long Mode)

; CR4 Bits
CR4_PAE                         equ (1 << 5)    ; Physical Address Extension (Mandatory for 64-bit)
CR4_PGE                         equ (1 << 7)    ; Page Global Enable
CR4_OSFXSR                      equ (1 << 9)    ; OS Support for FXSAVE/FXRSTOR
CR4_OSXMMEXCPT                  equ (1 << 10)   ; OS Support for Unmasked SIMD Exceptions
CR4_FSGSBASE                    equ (1 << 16)   ; Enable RDFSBASE/RDGSBASE/WRFSBASE/WRGSBASE
CR4_OSXSAVE                     equ (1 << 18)   ; XSAVE and Processor Extended States Enable

; RFLAGS Bits
RFLAGS_RESERVED_1               equ (1 << 1)    ; Mandatory! Bit 1 is always 1 in x86 RFLAGS
RFLAGS_IF                       equ (1 << 9)    ; Interrupt Enable Flag
RFLAGS_TF                       equ (1 << 8)    ; Trap Flag (Single-step debugging)

; ----------------------------------------------------------------------------
; 11. Custom Host/Guest GPR Context Stack Offsets (15 GPRs = 120 bytes)
; ----------------------------------------------------------------------------
; Matches push order before VMRUN (RAX is stored in VMCB_STATE_RAX @ 0x5F8)
CTX_R15                         equ 0x00
CTX_R14                         equ 0x08
CTX_R13                         equ 0x10
CTX_R12                         equ 0x18
CTX_R11                         equ 0x20
CTX_R10                         equ 0x28
CTX_R9                          equ 0x30
CTX_R8                          equ 0x38
CTX_RBP                         equ 0x40
CTX_RDI                         equ 0x48
CTX_RSI                         equ 0x50
CTX_RDX                         equ 0x58
CTX_RCX                         equ 0x60
CTX_RBX                         equ 0x68
CTX_TOTAL_SIZE                  equ 0x70        ; 14 GPRs * 8 bytes = 112 bytes (16-byte aligned!)





; ============================================================================
; AMD SVM (AMD-V) - EFER Guest Bits, CR Exit Decoding & Custom Hypercalls
; ============================================================================

; ----------------------------------------------------------------------------
; 12. EFER Architectural Bits (For Guest VMCB_STATE_EFER @ 0x4D0)
; ----------------------------------------------------------------------------
EFER_SCE                        equ (1 << 0)    ; System Call Extensions (SYSCALL/SYSRET)
EFER_LME                        equ (1 << 8)    ; Long Mode Enable (Mandatory for 64-bit)
EFER_LMA                        equ (1 << 10)   ; Long Mode Active (Mandatory for 64-bit)
EFER_NXE                        equ (1 << 11)   ; No-Execute Enable
EFER_SVME                       equ (1 << 12)   ; Secure Virtual Machine Enable (Mandatory in VMCB!)

; Standard 64-bit Guest EFER value
GUEST_64BIT_EFER                equ (EFER_SCE | EFER_LME | EFER_LMA | EFER_NXE | EFER_SVME)

; ----------------------------------------------------------------------------
; 13. CR Read/Write Exit Info Decoding (VMCB_CTRL_EXITINFO1 on VMEXIT_CRx)
; ----------------------------------------------------------------------------
CR_EXIT_GPR_MASK                equ 0x0F        ; Bits [3:0] = GPR index (0=RAX, 1=RCX, 2=RDX, 3=RBX...)
CR_EXIT_MOV_CR                  equ (1 << 63)   ; Bit 63 = 1 if exit was caused by MOV CRx (0 if LMSW/CLTS)

; ----------------------------------------------------------------------------
; 14. Custom Hypercall (VMMCALL) Operation Codes (Passed in RAX or RCX)
; ----------------------------------------------------------------------------
HCALL_PING                      equ 0x1000      ; Test hypervisor presence (returns signature)
HCALL_UNLOAD                    equ 0x1001      ; Gracefully devirtualize and unload hypervisor
HCALL_GET_INFO                  equ 0x1002      ; Query hypervisor status / NPT state
