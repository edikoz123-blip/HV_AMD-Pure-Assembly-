[bits 64]
; ============================================================================
; AMD SVM (AMD-V) - VMCB State Save Area Offsets (Base: 0x400)
; ============================================================================

; ============================================================================
; 1. Physical Memory Layout & Base Offsets (4KB = 0x1000 Aligned)
; ============================================================================
HV_REGION_BASE                  equ 0x4000
OFF_VMCB                        equ 0x0000      ; 0x04000 - 0x04FFF (4KB)
OFF_HSAVE                       equ 0x1000      ; 0x05000 - 0x05FFF (4KB)
OFF_HV_FREE                     equ 0x2000      ; 0x06000 - 0x06FFF (4KB)
OFF_MSRPM                       equ 0x4000      ; 0x08000 - 0x09FFF (8KB)
OFF_IOPM                        equ 0x6000      ; 0x0A000 - 0x0CFFF (12KB)

; ============================================================================
; 2. VMCB State Save Area - Full Addresses (HV_REGION_BASE + OFF_VMCB + Offset)
; ============================================================================

VMCB_STATE_BASE                 equ (HV_REGION_BASE + OFF_VMCB + 0x400)
; --- Segment Registers (Selector: +0, Attrib: +2, Limit: +4, Base: +8) ---
VMCB_STATE_ES_SEL               equ (HV_REGION_BASE + OFF_VMCB + 0x400)
VMCB_STATE_ES_ATTRIB            equ (HV_REGION_BASE + OFF_VMCB + 0x402)
VMCB_STATE_ES_LIMIT             equ (HV_REGION_BASE + OFF_VMCB + 0x404)
VMCB_STATE_ES_BASE              equ (HV_REGION_BASE + OFF_VMCB + 0x408)
VMCB_STATE_CS_SEL               equ (HV_REGION_BASE + OFF_VMCB + 0x410)
VMCB_STATE_CS_ATTRIB            equ (HV_REGION_BASE + OFF_VMCB + 0x412)
VMCB_STATE_CS_LIMIT             equ (HV_REGION_BASE + OFF_VMCB + 0x414)
VMCB_STATE_CS_BASE              equ (HV_REGION_BASE + OFF_VMCB + 0x418)
VMCB_STATE_SS_SEL               equ (HV_REGION_BASE + OFF_VMCB + 0x420)
VMCB_STATE_SS_ATTRIB            equ (HV_REGION_BASE + OFF_VMCB + 0x422)
VMCB_STATE_SS_LIMIT             equ (HV_REGION_BASE + OFF_VMCB + 0x424)
VMCB_STATE_SS_BASE              equ (HV_REGION_BASE + OFF_VMCB + 0x428)
VMCB_STATE_DS_SEL               equ (HV_REGION_BASE + OFF_VMCB + 0x430)
VMCB_STATE_DS_ATTRIB            equ (HV_REGION_BASE + OFF_VMCB + 0x432)
VMCB_STATE_DS_LIMIT             equ (HV_REGION_BASE + OFF_VMCB + 0x434)
VMCB_STATE_DS_BASE              equ (HV_REGION_BASE + OFF_VMCB + 0x438)
VMCB_STATE_FS_SEL               equ (HV_REGION_BASE + OFF_VMCB + 0x440)
VMCB_STATE_FS_ATTRIB            equ (HV_REGION_BASE + OFF_VMCB + 0x442)
VMCB_STATE_FS_LIMIT             equ (HV_REGION_BASE + OFF_VMCB + 0x444)
VMCB_STATE_FS_BASE              equ (HV_REGION_BASE + OFF_VMCB + 0x448)
VMCB_STATE_GS_SEL               equ (HV_REGION_BASE + OFF_VMCB + 0x450)
VMCB_STATE_GS_ATTRIB            equ (HV_REGION_BASE + OFF_VMCB + 0x452)
VMCB_STATE_GS_LIMIT             equ (HV_REGION_BASE + OFF_VMCB + 0x454)
VMCB_STATE_GS_BASE              equ (HV_REGION_BASE + OFF_VMCB + 0x458)
; --- Descriptor Tables & Task Registers ---
VMCB_STATE_GDTR_LIMIT           equ (HV_REGION_BASE + OFF_VMCB + 0x464)
VMCB_STATE_GDTR_BASE            equ (HV_REGION_BASE + OFF_VMCB + 0x468)
VMCB_STATE_LDTR_SEL             equ (HV_REGION_BASE + OFF_VMCB + 0x470)
VMCB_STATE_LDTR_ATTRIB          equ (HV_REGION_BASE + OFF_VMCB + 0x472)
VMCB_STATE_LDTR_LIMIT           equ (HV_REGION_BASE + OFF_VMCB + 0x474)
VMCB_STATE_LDTR_BASE            equ (HV_REGION_BASE + OFF_VMCB + 0x478)
VMCB_STATE_IDTR_LIMIT           equ (HV_REGION_BASE + OFF_VMCB + 0x484)
VMCB_STATE_IDTR_BASE            equ (HV_REGION_BASE + OFF_VMCB + 0x488)
VMCB_STATE_TR_SEL               equ (HV_REGION_BASE + OFF_VMCB + 0x490)
VMCB_STATE_TR_ATTRIB            equ (HV_REGION_BASE + OFF_VMCB + 0x492)
VMCB_STATE_TR_LIMIT             equ (HV_REGION_BASE + OFF_VMCB + 0x494)
VMCB_STATE_TR_BASE              equ (HV_REGION_BASE + OFF_VMCB + 0x498)
; --- Privilege Level & Extended Feature Enable ---
VMCB_STATE_CPL                  equ (HV_REGION_BASE + OFF_VMCB + 0x4CB)
VMCB_STATE_EFER                 equ (HV_REGION_BASE + OFF_VMCB + 0x4D0)
; --- Control & Debug Registers ---
VMCB_STATE_CR4                  equ (HV_REGION_BASE + OFF_VMCB + 0x548)
VMCB_STATE_CR3                  equ (HV_REGION_BASE + OFF_VMCB + 0x550)
VMCB_STATE_CR0                  equ (HV_REGION_BASE + OFF_VMCB + 0x558)
VMCB_STATE_DR7                  equ (HV_REGION_BASE + OFF_VMCB + 0x560)
VMCB_STATE_DR6                  equ (HV_REGION_BASE + OFF_VMCB + 0x568)
; --- Execution & Stack State ---
VMCB_STATE_RFLAGS               equ (HV_REGION_BASE + OFF_VMCB + 0x570)
VMCB_STATE_RIP                  equ (HV_REGION_BASE + OFF_VMCB + 0x578)
VMCB_STATE_RSP                  equ (HV_REGION_BASE + OFF_VMCB + 0x5D8)
VMCB_STATE_RAX                  equ (HV_REGION_BASE + OFF_VMCB + 0x5F8)
; --- Syscall / Sysenter & SwapGS MSRs ---
VMCB_STATE_STAR                 equ (HV_REGION_BASE + OFF_VMCB + 0x600)
VMCB_STATE_LSTAR                equ (HV_REGION_BASE + OFF_VMCB + 0x608)
VMCB_STATE_CSTAR                equ (HV_REGION_BASE + OFF_VMCB + 0x610)
VMCB_STATE_SFMASK               equ (HV_REGION_BASE + OFF_VMCB + 0x618)
VMCB_STATE_KERNEL_GS_BASE       equ (HV_REGION_BASE + OFF_VMCB + 0x620)
VMCB_STATE_SYSENTER_CS          equ (HV_REGION_BASE + OFF_VMCB + 0x628)
VMCB_STATE_SYSENTER_ESP         equ (HV_REGION_BASE + OFF_VMCB + 0x630)
VMCB_STATE_SYSENTER_EIP         equ (HV_REGION_BASE + OFF_VMCB + 0x638)
; --- Page Fault & PAT ---
VMCB_STATE_CR2                  equ (HV_REGION_BASE + OFF_VMCB + 0x640)
VMCB_STATE_G_PAT                equ (HV_REGION_BASE + OFF_VMCB + 0x668)
; --- Debug & LBR Virtualization MSRs ---
VMCB_STATE_DBGCTL               equ (HV_REGION_BASE + OFF_VMCB + 0x670)
VMCB_STATE_BR_FROM              equ (HV_REGION_BASE + OFF_VMCB + 0x678)
VMCB_STATE_BR_TO                equ (HV_REGION_BASE + OFF_VMCB + 0x680)
VMCB_STATE_LASTEXCPFROM         equ (HV_REGION_BASE + OFF_VMCB + 0x688)
VMCB_STATE_LASTEXCPTO           equ (HV_REGION_BASE + OFF_VMCB + 0x690)
; --- SEV-ES / SEV-SNP Encrypted State Area ---
VMCB_STATE_SPEC_CTRL            equ (HV_REGION_BASE + OFF_VMCB + 0x6E0)
VMCB_STATE_PKRU                 equ (HV_REGION_BASE + OFF_VMCB + 0x708)
VMCB_STATE_TSC_AUX              equ (HV_REGION_BASE + OFF_VMCB + 0x70C)
; --- General Purpose Registers (SEV-ES VMSA) ---
VMCB_STATE_SEV_RCX              equ (HV_REGION_BASE + OFF_VMCB + 0x710)
VMCB_STATE_SEV_RDX              equ (HV_REGION_BASE + OFF_VMCB + 0x718)
VMCB_STATE_SEV_RBX              equ (HV_REGION_BASE + OFF_VMCB + 0x720)
VMCB_STATE_SEV_RBP              equ (HV_REGION_BASE + OFF_VMCB + 0x730)
VMCB_STATE_SEV_RSI              equ (HV_REGION_BASE + OFF_VMCB + 0x738)
VMCB_STATE_SEV_RDI              equ (HV_REGION_BASE + OFF_VMCB + 0x740)
VMCB_STATE_SEV_R8               equ (HV_REGION_BASE + OFF_VMCB + 0x748)
VMCB_STATE_SEV_R9               equ (HV_REGION_BASE + OFF_VMCB + 0x750)
VMCB_STATE_SEV_R10              equ (HV_REGION_BASE + OFF_VMCB + 0x758)
VMCB_STATE_SEV_R11              equ (HV_REGION_BASE + OFF_VMCB + 0x760)
VMCB_STATE_SEV_R12              equ (HV_REGION_BASE + OFF_VMCB + 0x768)
VMCB_STATE_SEV_R13              equ (HV_REGION_BASE + OFF_VMCB + 0x770)
VMCB_STATE_SEV_R14              equ (HV_REGION_BASE + OFF_VMCB + 0x778)
VMCB_STATE_SEV_R15              equ (HV_REGION_BASE + OFF_VMCB + 0x780)
VMCB_TOTAL_SIZE                 equ 0x1000
; ============================================================================
; 3. CPUID Leaves & Feature Flags for SVM
; ============================================================================
CPUID_EXT_FEATURES              equ 0x80000001
CPUID_SVM_FEATURE_BIT           equ (1 << 2)
CPUID_SVM_REV_AND_FEATURES      equ 0x8000000A
SVM_FEAT_NP                     equ (1 << 0)
SVM_FEAT_LBR_VIRT               equ (1 << 1)
SVM_FEAT_SVML                   equ (1 << 2)
SVM_FEAT_NRIPS                  equ (1 << 3)
SVM_FEAT_TSC_RATE_MSR           equ (1 << 4)
SVM_FEAT_VMCB_CLEAN             equ (1 << 5)
SVM_FEAT_FLUSH_BY_ASID          equ (1 << 6)
SVM_FEAT_DECODE_ASSISTS         equ (1 << 7)
SVM_FEAT_PAUSE_FILTER           equ (1 << 10)
SVM_FEAT_AVIC                   equ (1 << 13)
SVM_FEAT_VMSAVE_VIRT            equ (1 << 15)
SVM_FEAT_VGIF                   equ (1 << 16)
; ============================================================================
; 4. VMCB Control Area - Full Addresses (HV_REGION_BASE + OFF_VMCB + Offset)
; ============================================================================
VMCB_CTRL_BASE                  equ (HV_REGION_BASE + OFF_VMCB + 0x000)
; --- Intercept Vectors ---
VMCB_CTRL_INTERCEPT_CR_READ     equ (HV_REGION_BASE + OFF_VMCB + 0x000)
VMCB_CTRL_INTERCEPT_CR_WRITE    equ (HV_REGION_BASE + OFF_VMCB + 0x002)
VMCB_CTRL_INTERCEPT_DR_READ     equ (HV_REGION_BASE + OFF_VMCB + 0x004)
VMCB_CTRL_INTERCEPT_DR_WRITE    equ (HV_REGION_BASE + OFF_VMCB + 0x006)
VMCB_CTRL_INTERCEPT_EXCEPTIONS  equ (HV_REGION_BASE + OFF_VMCB + 0x008)
VMCB_CTRL_INTERCEPT_MISC1       equ (HV_REGION_BASE + OFF_VMCB + 0x00C)
VMCB_CTRL_INTERCEPT_MISC2       equ (HV_REGION_BASE + OFF_VMCB + 0x010)
VMCB_CTRL_INTERCEPT_MISC3       equ (HV_REGION_BASE + OFF_VMCB + 0x014)
; --- Filters & Permission Bitmaps ---
VMCB_CTRL_PAUSE_FILTER_THRESH   equ (HV_REGION_BASE + OFF_VMCB + 0x03C)
VMCB_CTRL_PAUSE_FILTER_COUNT    equ (HV_REGION_BASE + OFF_VMCB + 0x03E)
VMCB_CTRL_IOPM_BASE_PA          equ (HV_REGION_BASE + OFF_VMCB + 0x040)
VMCB_CTRL_MSRPM_BASE_PA         equ (HV_REGION_BASE + OFF_VMCB + 0x048)
VMCB_CTRL_TSC_OFFSET            equ (HV_REGION_BASE + OFF_VMCB + 0x050)
; --- Guest ASID & TLB Control ---
VMCB_CTRL_GUEST_ASID            equ (HV_REGION_BASE + OFF_VMCB + 0x058)
VMCB_CTRL_TLB_CONTROL           equ (HV_REGION_BASE + OFF_VMCB + 0x05C)
TLB_CTRL_DO_NOTHING             equ 0x00
TLB_CTRL_FLUSH_ALL              equ 0x01
TLB_CTRL_FLUSH_GUEST_ASID       equ 0x03

TLB_CTRL_FLUSH_GUEST_NONGLOBAL  equ 0x07
; --- Virtual Interrupts (V_IRQ / V_TPR / GIF) ---
VMCB_CTRL_V_TPR                 equ (HV_REGION_BASE + OFF_VMCB + 0x060)
VMCB_CTRL_V_IRQ                 equ (HV_REGION_BASE + OFF_VMCB + 0x061)
VMCB_CTRL_V_INTR_PRIO           equ (HV_REGION_BASE + OFF_VMCB + 0x062)
VMCB_CTRL_V_IGN_TPR             equ (HV_REGION_BASE + OFF_VMCB + 0x063)
VMCB_CTRL_V_INTR_MASKING        equ (HV_REGION_BASE + OFF_VMCB + 0x064)
VMCB_CTRL_V_GIF                 equ (HV_REGION_BASE + OFF_VMCB + 0x065)
VMCB_CTRL_V_INTR_VECTOR         equ (HV_REGION_BASE + OFF_VMCB + 0x068)
; --- Interrupt Shadow & Exit Information ---
VMCB_CTRL_INTERRUPT_SHADOW      equ (HV_REGION_BASE + OFF_VMCB + 0x06C)
VMCB_CTRL_EXITCODE              equ (HV_REGION_BASE + OFF_VMCB + 0x070)
VMCB_CTRL_EXITINFO1             equ (HV_REGION_BASE + OFF_VMCB + 0x078)
VMCB_CTRL_EXITINFO2             equ (HV_REGION_BASE + OFF_VMCB + 0x080)
VMCB_CTRL_EXITINTINFO           equ (HV_REGION_BASE + OFF_VMCB + 0x088)
; --- Nested Paging (NPT) & AVIC ---
VMCB_CTRL_NP_ENABLE             equ (HV_REGION_BASE + OFF_VMCB + 0x090)
VMCB_CTRL_AVIC_APIC_BAR         equ (HV_REGION_BASE + OFF_VMCB + 0x098)
VMCB_CTRL_GHCB_PA               equ (HV_REGION_BASE + OFF_VMCB + 0x0A0)
; --- Event Injection ---
VMCB_CTRL_EVENTINJ              equ (HV_REGION_BASE + OFF_VMCB + 0x0A8)
EVENTINJ_VALID                  equ (1 << 31)
EVENTINJ_ERRCODE_VALID          equ (1 << 11)
EVENTINJ_TYPE_INTR              equ (0 << 8)
EVENTINJ_TYPE_NMI               equ (2 << 8)
EVENTINJ_TYPE_EXCEPTION         equ (3 << 8)
EVENTINJ_TYPE_SOFT_INT          equ (4 << 8)
VMCB_CTRL_N_CR3                 equ (HV_REGION_BASE + OFF_VMCB + 0x0B0)
; --- LBR Virtualization & VMCB Clean Bits ---
VMCB_CTRL_LBR_VIRT_ENABLE       equ (HV_REGION_BASE + OFF_VMCB + 0x0B8)
VMCB_CTRL_VMCB_CLEAN            equ (HV_REGION_BASE + OFF_VMCB + 0x0C0)
VMCB_CTRL_NRIP                  equ (HV_REGION_BASE + OFF_VMCB + 0x0C8)
; --- Instruction Bytes & APIC Backing ---
VMCB_CTRL_NUM_OF_BYTES_FETCHED  equ (HV_REGION_BASE + OFF_VMCB + 0x0D0)
VMCB_CTRL_GUEST_INST_BYTES      equ (HV_REGION_BASE + OFF_VMCB + 0x0D1)
VMCB_CTRL_AVIC_BACKING_PAGE_PA  equ (HV_REGION_BASE + OFF_VMCB + 0x0E0)
VMCB_CTRL_AVIC_LOGICAL_TABLE_PA equ (HV_REGION_BASE + OFF_VMCB + 0x0F0)
VMCB_CTRL_AVIC_PHYS_TABLE_PA    equ (HV_REGION_BASE + OFF_VMCB + 0x0F8)
VMCB_CTRL_VMSA_PA               equ (HV_REGION_BASE + OFF_VMCB + 0x108)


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


;								Hypervisor Memory Structure Coding
; ---------------------------------------------------------------------------------------------------------------
; ============================================================================
; Hypervisor VMCB & Hermetic Isolation Engine - AMD SVM (Ryzen 5 3400G)
; Rules: Zero RET, Zero Indirect JMP, Zero Stack Usage (RSP untouched)
; ============================================================================
section .text

hypervisor_init_vmcb:
mov rbx, HV_REGION_BASE                         ; Anchor base address in RBX

; 1. Hermetic Lock of MSRPM (8KB) & IOPM (12KB) -> 0xFF = Intercept All
lea rdi, [rbx + OFF_MSRPM]
mov eax, 0xFFFFFFFF
mov ecx, (SIZE_8KB / 4)
rep stosd
lea rdi, [rbx + OFF_IOPM]
mov ecx, (SIZE_12KB / 4)                        ; EAX is already 0xFFFFFFFF
rep stosd

; 2. Zero out VMCB (4KB) & Guest Context Buffer
lea rdi, [rbx + OFF_VMCB]
xor eax, eax
mov ecx, (VMCB_TOTAL_SIZE / 8)
rep stosq
lea rdi, [rbx + OFF_HV_FREE]
mov ecx, (CTX_TOTAL_SIZE / 8)                   ; EAX is already 0
rep stosq
lea rsi, [rbx + OFF_VMCB]                       ; RSI = VMCB Base

; 3. VMCB Control Area (0x000 - 0x3FF)
mov word  [rsi + VMCB_CTRL_INTERCEPT_CR_WRITE], 0xFFFF
mov dword [rsi + VMCB_CTRL_INTERCEPT_EXCEPTIONS], (1 << 1) | (1 << 3) | (1 << 6) | (1 << 13) | (1 << 14)
mov dword [rsi + VMCB_CTRL_INTERCEPT_MISC1], INTERCEPT_CPUID | INTERCEPT_HLT | INTERCEPT_IOIO_PROT | INTERCEPT_MSR_PROT | INTERCEPT_SHUTDOWN | INTERCEPT_RDTSC
mov dword [rsi + VMCB_CTRL_INTERCEPT_MISC2], INTERCEPT_VMRUN | INTERCEPT_VMMCALL | INTERCEPT_VMLOAD | INTERCEPT_VMSAVE | INTERCEPT_STGI | INTERCEPT_CLGI

lea rax, [rbx + OFF_IOPM]
mov [rsi + VMCB_CTRL_IOPM_BASE_PA], rax
lea rax, [rbx + OFF_MSRPM]
mov [rsi + VMCB_CTRL_MSRPM_BASE_PA], rax

mov dword [rsi + VMCB_CTRL_GUEST_ASID], 1
mov byte  [rsi + VMCB_CTRL_TLB_CONTROL], TLB_CTRL_FLUSH_ALL
mov qword [rsi + VMCB_CTRL_NP_ENABLE], 1
mov qword [rsi + VMCB_CTRL_N_CR3], MEM_NPT_PML4

; 4. VMCB Guest State Save Area - Segments (CS=0x08, Data=0x10, TR=0x18)
mov word  [rsi + VMCB_STATE_CS_SEL], 0x08
mov word  [rsi + VMCB_STATE_CS_ATTRIB], SEG_ATTR_64BIT_CS
mov dword [rsi + VMCB_STATE_CS_LIMIT], 0xFFFFFFFF
mov word  [rsi + VMCB_STATE_DS_SEL], 0x10
mov word  [rsi + VMCB_STATE_DS_ATTRIB], SEG_ATTR_64BIT_DS
mov dword [rsi + VMCB_STATE_DS_LIMIT], 0xFFFFFFFF
mov word  [rsi + VMCB_STATE_ES_SEL], 0x10
mov word  [rsi + VMCB_STATE_ES_ATTRIB], SEG_ATTR_64BIT_DS
mov dword [rsi + VMCB_STATE_ES_LIMIT], 0xFFFFFFFF
mov word  [rsi + VMCB_STATE_SS_SEL], 0x10
mov word  [rsi + VMCB_STATE_SS_ATTRIB], SEG_ATTR_64BIT_DS
mov dword [rsi + VMCB_STATE_SS_LIMIT], 0xFFFFFFFF
mov word  [rsi + VMCB_STATE_FS_SEL], 0x10
mov word  [rsi + VMCB_STATE_FS_ATTRIB], SEG_ATTR_64BIT_DS
mov dword [rsi + VMCB_STATE_FS_LIMIT], 0xFFFFFFFF
mov word  [rsi + VMCB_STATE_GS_SEL], 0x10
mov word  [rsi + VMCB_STATE_GS_ATTRIB], SEG_ATTR_64BIT_DS
mov dword [rsi + VMCB_STATE_GS_LIMIT], 0xFFFFFFFF
mov word  [rsi + VMCB_STATE_TR_SEL], 0x18
mov word  [rsi + VMCB_STATE_TR_ATTRIB], (SEG_ATTR_TYPE_TSS_AVAIL | SEG_ATTR_P)
mov dword [rsi + VMCB_STATE_TR_LIMIT], 0x67

; 5. Guest Registers, Paging & Descriptor Tables (Bases already 0 from rep stosq)
mov qword [rsi + VMCB_STATE_EFER], GUEST_64BIT_EFER
mov qword [rsi + VMCB_STATE_CR0], (CR0_PE | CR0_ET | CR0_WP | CR0_PG)
mov qword [rsi + VMCB_STATE_CR4], (CR4_PAE | CR4_PGE | CR4_OSFXSR | CR4_OSXMMEXCPT)
mov qword [rsi + VMCB_STATE_CR3], MEM_HOST_PML4
mov qword [rsi + VMCB_STATE_DR7], 0x400
mov qword [rsi + VMCB_STATE_DR6], 0xFFFF0FF0
mov qword [rsi + VMCB_STATE_RFLAGS], RFLAGS_RESERVED_1
mov qword [rsi + VMCB_STATE_RIP], MEM_GUEST_CODE
mov qword [rsi + VMCB_STATE_RSP], (MEM_GUEST_DATA + 0xF000)
mov ecx, MSR_PAT
rdmsr
mov [rsi + VMCB_STATE_G_PAT], eax
mov [rsi + VMCB_STATE_G_PAT + 4], edx
mov word  [rsi + VMCB_STATE_GDTR_LIMIT], 0x27
mov qword [rsi + VMCB_STATE_GDTR_BASE], (MEM_GUEST_DATA + 0x1000)
mov word  [rsi + VMCB_STATE_IDTR_LIMIT], 0xFFF
mov qword [rsi + VMCB_STATE_IDTR_BASE], (MEM_GUEST_DATA + 0x2000)

; 6. VMEXIT Dispatch (Direct CMPs only - Zero Indirect JMP)
vmexit_dispatch_block:
mov rax, [rsi + VMCB_CTRL_EXITCODE]
cmp rax, VMEXIT_CR0_WRITE
je .decode_cr_write
cmp rax, VMEXIT_CR3_WRITE
je .decode_cr_write
cmp rax, VMEXIT_CR4_WRITE
je .decode_cr_write
cmp rax, VMEXIT_VMMCALL
je .dispatch_hypercall
cmp rax, VMEXIT_CPUID
je .handle_cpuid_exit
cmp rax, VMEXIT_NPF
je .handle_npf_exit
jmp .hermetic_halt                              ; Catches INVALID, BUSY, MSR, IOIO, HLT, etc.
.decode_cr_write:
mov rdx, [rsi + VMCB_CTRL_EXITINFO1]
test rdx, CR_EXIT_MOV_CR
jz .hermetic_halt
and rdx, CR_EXIT_GPR_MASK
jmp .hermetic_halt
.dispatch_hypercall:
mov rax, [rsi + VMCB_STATE_RAX]
cmp rax, HCALL_PING
je .hcall_ping_ok
cmp rax, HCALL_GET_INFO
je .hcall_get_info
jmp .hermetic_halt                              ; Includes HCALL_UNLOAD & unknown calls
.hcall_ping_ok:
mov qword [rsi + VMCB_STATE_RAX], 0x48564F4B    ; 'HVOK'
jmp .advance_nrip
.hcall_get_info:
mov rax, [rsi + VMCB_CTRL_NP_ENABLE]
mov [rsi + VMCB_STATE_RAX], rax
jmp .advance_nrip
.handle_cpuid_exit:
mov eax, [rsi + VMCB_STATE_RAX]
mov ecx, [rbx + OFF_HV_FREE + CTX_RCX]
cpuid
mov [rsi + VMCB_STATE_RAX], rax
mov [rbx + OFF_HV_FREE + CTX_RBX], rbx
mov [rbx + OFF_HV_FREE + CTX_RCX], rcx
mov [rbx + OFF_HV_FREE + CTX_RDX], rdx
mov rbx, HV_REGION_BASE                         ; Restore anchor clobbered by CPUID
jmp .advance_nrip
.handle_npf_exit:
mov rdx, [rsi + VMCB_CTRL_EXITINFO2]            ; Faulting gPA
jmp .hermetic_halt
.advance_nrip:
mov rax, [rsi + VMCB_CTRL_NRIP]
mov [rsi + VMCB_STATE_RIP], rax

; NOTE: Should jump back to VMRUN loop here once VMRUN block is wired in
.hermetic_halt:




















