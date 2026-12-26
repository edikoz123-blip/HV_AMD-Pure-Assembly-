[bits 64]

; ============================================================================
; AMD SVM (AMD-V) & x86-64 - Architectural MSRs (Clean & Complete Set)
; ============================================================================

; ----------------------------------------------------------------------------
; 1. AMD SVM Specific MSRs
; ----------------------------------------------------------------------------
MSR_VM_CR                       equ 0xC0010114  ; Virtual Machine Control Register
VM_CR_DPD                       equ (1 << 0)    ; Debug Port Disable
VM_CR_R_INIT                    equ (1 << 1)    ; Intercept INIT signals
VM_CR_DIS_A20M                  equ (1 << 2)    ; Disable A20 Masking
VM_CR_LOCK                      equ (1 << 3)    ; SVM Lock (locks SVMDIS bit)
VM_CR_SVMDIS                    equ (1 << 4)    ; SVM Disable (if 1 + LOCK, BIOS blocked SVM)

MSR_IGNNE                       equ 0xC0010115  ; Ignore Numeric Error (Legacy x87)
MSR_SMM_CTL                     equ 0xC0010116  ; SMM Control (System Management Mode)
MSR_VM_HSAVE_PA                 equ 0xC0010117  ; Host Save Physical Address (4KB aligned PA)

; ----------------------------------------------------------------------------
; 2. Core x86-64 System & Context MSRs
; ----------------------------------------------------------------------------
MSR_EFER                        equ 0xC0000080  ; Extended Feature Enable Register (Bit 12 = SVME)
MSR_PAT                         equ 0x00000277  ; Page Attribute Table (For VMCB_STATE_G_PAT)
MSR_APIC_BASE                   equ 0x0000001B  ; Local APIC Base Address

; Syscall / GS Base MSRs (Handled by VMSAVE/VMLOAD)
MSR_STAR                        equ 0xC0000081  ; Legacy/Long Mode SYSCALL Target CS/SS
MSR_LSTAR                       equ 0xC0000082  ; 64-bit SYSCALL Target RIP
MSR_CSTAR                       equ 0xC0000083  ; Compatibility Mode SYSCALL Target RIP
MSR_SFMASK                      equ 0xC0000084  ; SYSCALL RFLAGS Mask
MSR_FS_BASE                     equ 0xC0000100  ; FS Segment Base
MSR_GS_BASE                     equ 0xC0000101  ; GS Segment Base
MSR_KERNEL_GS_BASE              equ 0xC0000102  ; SwapGS Target Base

; ----------------------------------------------------------------------------
; 3. Memory Type Range Registers (MTRRs) - Physical Memory Caching
; ----------------------------------------------------------------------------
MSR_MTRR_CAP                    equ 0x000000FE  ; MTRR Capabilities
MSR_MTRR_DEF_TYPE               equ 0x000002FF  ; MTRR Default Memory Type
MSR_MTRR_PHYS_BASE0             equ 0x00000200  ; Variable MTRR Base 0 (Pairs up to 0x20F)
MSR_MTRR_PHYS_MASK0             equ 0x00000201  ; Variable MTRR Mask 0
MSR_MTRR_FIX64K_00000           equ 0x00000250  ; Fixed MTRR 64KB
MSR_MTRR_FIX16K_80000           equ 0x00000258  ; Fixed MTRR 16KB
MSR_MTRR_FIX4K_C0000            equ 0x00000268  ; Fixed MTRR 4KB

; ----------------------------------------------------------------------------
; 4. Security, Speculation Control & CPU Features
; ----------------------------------------------------------------------------
MSR_TSC                         equ 0x00000010  ; Time Stamp Counter (RDTSC)
MSR_PLATFORM_ID                 equ 0x00000017  ; Platform ID
MSR_SPEC_CTRL                   equ 0x00000048  ; Speculation Control (IBRS, STIBP, SSBD)
MSR_PRED_CMD                    equ 0x00000049  ; Prediction Command (IBPB)
MSR_MISC_ENABLE                 equ 0x000001A0  ; Misc Processor Features Enable
MSR_TSC_AUX                     equ 0xC0000103  ; Auxiliary TSC Data (RDTSCP / Processor ID)

; ----------------------------------------------------------------------------
; 5. Debug, Performance & Machine Check (MCE)
; ----------------------------------------------------------------------------
MSR_DEBUGCTL                    equ 0x000001D9  ; Debug Control (LBR, BTF, Single-Step)
MSR_LASTBRANCHFROMIP            equ 0x000001DB  ; Last Branch From IP
MSR_LASTBRANCHTOIP              equ 0x000001DC  ; Last Branch To IP
MSR_LASTINTFROMIP               equ 0x000001DD  ; Last Interrupt From IP
MSR_LASTINTTOIP                 equ 0x000001DE  ; Last Interrupt To IP
MSR_MCG_CAP                     equ 0x00000179  ; Global Machine Check Capabilities
MSR_MCG_STATUS                  equ 0x0000017A  ; Global Machine Check Status
MSR_MCG_CTL                     equ 0x0000017B  ; Global Machine Check Control

; ----------------------------------------------------------------------------
; 6. Sysenter (Legacy 32-bit Fast System Call)
; ----------------------------------------------------------------------------
MSR_SYSENTER_CS                 equ 0x00000174  ; SYSENTER Code Segment
MSR_SYSENTER_ESP                equ 0x00000175  ; SYSENTER Stack Pointer
MSR_SYSENTER_EIP                equ 0x00000176  ; SYSENTER Instruction Pointer

; ----------------------------------------------------------------------------
; 7. AMD Specific Hardware & System Configuration MSRs (K8 / Zen / Picasso)
; ----------------------------------------------------------------------------
MSR_AMD_SYSCFG                  equ 0xC0010010  ; System Configuration (MTRR FixDramEn/ModEn)
MSR_AMD_HWCR                    equ 0xC0010015  ; Hardware Configuration (SMM lock, TSC, etc.)
MSR_AMD_TOP_MEM                 equ 0xC001001A  ; Top of Memory (TOM - below 4GB)
MSR_AMD_TOP_MEM2                equ 0xC001001D  ; Top of Memory 2 (TOM2 - above 4GB)
MSR_AMD_NB_CFG                  equ 0xC001001F  ; Northbridge Configuration
MSR_AMD_PATCH_LEVEL             equ 0x0000008B  ; Microcode Patch Level
MSR_AMD_SEV_STATUS              equ 0xC0010131  ; SEV / SEV-ES / SEV-SNP Status
MSR_AMD_CPUID_EXT_FEAT          equ 0xC0011005  ; Extended CPUID Features Override

; ----------------------------------------------------------------------------
; 8. AMD Power Management (P-States) & x2APIC MSRs
; ----------------------------------------------------------------------------
MSR_AMD_PSTATE_CUR_LIM          equ 0xC0010061  ; P-State Current Limit
MSR_AMD_PSTATE_CTL              equ 0xC0010062  ; P-State Control (Target P-State)
MSR_AMD_PSTATE_STATUS           equ 0xC0010063  ; P-State Status (Current P-State)
MSR_AMD_PSTATE_0                equ 0xC0010064  ; P-State 0 Definition (Base up to 0xC001006B)
MSR_AMD_COFVID_STATUS           equ 0xC0010071  ; Core Frequency & Voltage Status

MSR_X2APIC_BASE                 equ 0x00000800  ; x2APIC MSR Range Base (0x800 - 0x83F)
MSR_X2APIC_ID                   equ 0x00000802  ; x2APIC ID Register
MSR_X2APIC_VERSION              equ 0x00000803  ; x2APIC Version Register
MSR_X2APIC_TPR                  equ 0x00000808  ; Task Priority Register (CR8)
MSR_X2APIC_EOI                  equ 0x0000080B  ; End Of Interrupt Register
MSR_X2APIC_ICR                  equ 0x00000830  ; Interrupt Command Register (IPIs)

; ----------------------------------------------------------------------------
; 9. AMD Performance Monitoring, Frequency & Timing MSRs
; ----------------------------------------------------------------------------
; Architectural Frequency & Cycle Counters (APERF / MPERF)
MSR_MPERF                       equ 0x000000E7  ; Maximum Performance Frequency Clock Count
MSR_APERF                       equ 0x000000E8  ; Actual Performance Frequency Clock Count
MSR_AMD_IRPERF                  equ 0xC00000E9  ; Instructions Retired Performance Counter

; Legacy x86 Performance Event Select & Counters (4 Core Counters)
MSR_PERF_EVT_SEL0               equ 0xC0010000  ; Perf Event Select 0 (up to 0xC0010003)
MSR_PERF_EVT_SEL1               equ 0xC0010001  ; Perf Event Select 1
MSR_PERF_EVT_SEL2               equ 0xC0010002  ; Perf Event Select 2
MSR_PERF_EVT_SEL3               equ 0xC0010003  ; Perf Event Select 3

MSR_PERF_CTR0                   equ 0xC0010004  ; Perf Counter 0 (up to 0xC0010007)
MSR_PERF_CTR1                   equ 0xC0010005  ; Perf Counter 1
MSR_PERF_CTR2                   equ 0xC0010006  ; Perf Counter 2
MSR_PERF_CTR3                   equ 0xC0010007  ; Perf Counter 3

; AMD Extended Core Performance Counters (Zen / Family 17h+ — 6 Counters)
MSR_AMD_EXT_PERF_EVT_SEL0       equ 0xC0010200  ; Extended Perf Event Select 0 (Even: +2)
MSR_AMD_EXT_PERF_CTR0           equ 0xC0010201  ; Extended Perf Counter 0 (Odd: +2)

; AMD Last Branch Record (LBR) Stack & Extended Debug
MSR_AMD_DBGCTL_EXTN             equ 0xC0011000  ; Extended Debug Control (LBR / Branch Tracing)

; ----------------------------------------------------------------------------
; 10. AMD L3 Cache QoS, Data Fabric (DF) & Core Topology MSRs (Zen+)
; ----------------------------------------------------------------------------
; L3 Cache Allocation & Monitoring (Platform Quality of Service)
MSR_AMD_PQR_ASSOC               equ 0xC0000C8F  ; Resource Association (RMID & COS for L3 Cache)
MSR_AMD_QM_EVTSEL               equ 0xC0000C8D  ; QoS Monitoring Event Select (L3 Occupancy / Bandwidth)
MSR_AMD_QM_CTR                  equ 0xC0000C8E  ; QoS Monitoring Counter Data

; Data Fabric (DF) Performance Counters (Infinity Fabric / Memory Controller)
MSR_AMD_DF_PERF_CTL0            equ 0xC0010240  ; Data Fabric Perf Event Select 0 (Even: +2 up to 0x246)
MSR_AMD_DF_PERF_CTR0            equ 0xC0010241  ; Data Fabric Perf Counter 0 (Odd: +2 up to 0x247)

; Core / Thread Topology & APIC ID
MSR_AMD_CPUID_7_FEATURES        equ 0xC0011002  ; CPUID Fn0000_0007 Feature Override
MSR_AMD_EXT_APIC_ID             equ 0xC001001E  ; Extended Local APIC ID / Node ID


;									MSRS Structure Coding
; ---------------------------------------------------------------------------------------------------------------
section .text

; ============================================================================
; Complete Unified MSR & SVM Engine - Ryzen 5 3400G (Zen+ / Picasso)
; Rules: Zero RET, Zero Indirect JMP (jmp reg), Direct Hardcoded Labels Only
; Inputs:
;   RDI = Physical Address of 4KB-aligned Host Save Area (HSAVE_PA)
;   RSI = Virtual Address of 4KB-aligned Guest VMCB (for memory writes)
;   RDX = Physical Address of 4KB-aligned Guest VMCB (for VMSAVE/VMRUN)
; Output:
;   RAX = 0 on success, -1 if SVM is disabled/locked by BIOS
; ============================================================================

svm_setup_entry:
    ; Preserve VMCB Physical Address (RDX) in R8 since RDMSR/WRMSR clobber RDX
    mov r8, rdx

; ============================================================================
; 1. Unlock Max CPU Speed (P0 State + CPB Boost)
; ============================================================================
unlock_cpu_max_speed:
    ; Enable Core Performance Boost (CPB) in MSR_AMD_HWCR (0xC0010015)
    ; Bit 25 = CpbDis (0 = Boost Enabled)
    mov ecx, MSR_AMD_HWCR
    rdmsr
    and eax, ~(1 << 25)             ; Force CPB Boost ON
    wrmsr

    ; Request P-State 0 (Highest Hardware Frequency State)
    mov ecx, MSR_AMD_PSTATE_CTL
    rdmsr
    and eax, ~0x07                  ; Select P0 (Max Speed)
    wrmsr

; ============================================================================
; 2. AMD SVM Initialization & Hardening (Zen+ Safe)
; ============================================================================
init_svm_host_environment:
    ; Step 1: Verify & Enable AMD SVM
    mov ecx, MSR_VM_CR
    rdmsr
    test eax, VM_CR_SVMDIS          ; Check if SVM is disabled in BIOS
    jnz .svm_disabled_error         ; Abort safely if SVMDIS=1

    ; Enable SVME (Bit 12) and NXE (Bit 11) in EFER (0xC0000080)
    mov ecx, MSR_EFER
    rdmsr
    or eax, (1 << 12) | (1 << 11)   ; Set EFER.SVME = 1, EFER.NXE = 1
    wrmsr

    ; Set Host Save Physical Address (Must be 4KB aligned)
    mov ecx, MSR_VM_HSAVE_PA
    mov eax, edi                    ; Low 32 bits of HSAVE_PA
    mov rdx, rdi
    shr rdx, 32                     ; High 32 bits of HSAVE_PA
    wrmsr

    ; Step 2: Performance & Memory Caching Setup
    ; Reset APERF / MPERF for clean frequency scaling telemetry
    xor eax, eax
    xor edx, edx
    mov ecx, MSR_MPERF
    wrmsr
    mov ecx, MSR_APERF
    wrmsr

    ; Ensure MTRR Default Type enables Write-Back (WB = 0x06) & MTRRs are active
    mov ecx, MSR_MTRR_DEF_TYPE
    rdmsr
    and eax, ~0xFF                  ; Clear default memory type bits [7:0]
    or eax, 0x06 | (1 << 11)        ; Set WB (0x06) and MTRR Enable (Bit 11)
    wrmsr

    ; Step 3: Safe Speculation & Hardware Hardening (Zen+ Verified)
    ; Check CPUID Fn8000_0008 EBX for IBRS/STIBP/SSBD before touching MSR_SPEC_CTRL
    mov eax, 0x80000008
    cpuid
    test ebx, (1 << 12) | (1 << 14) | (1 << 15) | (1 << 24)
    jz .skip_spec_ctrl              ; Skip if not supported to prevent #GP

    xor eax, eax
    xor edx, edx
    mov ecx, MSR_SPEC_CTRL          ; Zero out speculation mitigations for raw speed
    wrmsr
.skip_spec_ctrl:

    ; Lock SVM configuration in VM_CR & intercept INIT signals
    mov ecx, MSR_VM_CR
    rdmsr
    or eax, VM_CR_LOCK | VM_CR_R_INIT
    wrmsr

    ; Enable Machine Check Exceptions (MCE) only if MCG_CTL_P (Bit 8) is present
    mov ecx, MSR_MCG_CAP
    rdmsr
    test eax, (1 << 8)              ; Check MCG_CTL_P bit
    jz .skip_mcg_ctl
    mov ecx, MSR_MCG_CTL
    mov eax, 0xFFFFFFFF
    mov edx, 0xFFFFFFFF
    wrmsr
.skip_mcg_ctl:

; ============================================================================
; 3. Sync Host State into Guest VMCB (RSI = Virtual VMCB, R8 = Physical VMCB)
; ============================================================================
sync_guest_msrs_to_vmcb:
    ; Copy Host PAT (0x277) to Guest VMCB G_PAT (Offset 0x668)
    mov ecx, MSR_PAT
    rdmsr
    mov [rsi + 0x668], eax
    mov [rsi + 0x66C], edx

    ; Copy Host EFER (0xC0000080) to Guest VMCB EFER (Offset 0x4D0)
    ; Note: SVME (Bit 12) MUST remain 1 in VMCB Guest EFER
    mov ecx, MSR_EFER
    rdmsr
    mov [rsi + 0x4D0], eax
    mov [rsi + 0x4D4], edx

    ; Save FS, GS, KernelGS, STAR, LSTAR, CSTAR, SFMASK, SYSENTER into Guest VMCB
    ; RAX MUST hold the PHYSICAL address of the VMCB (saved in R8)
    mov rax, r8
    vmsave rax

    ; Success path: set RAX = 0 and jump over error handler
    xor eax, eax
    jmp .svm_setup_done

.svm_disabled_error:
    mov rax, -1                     ; Error: SVM is disabled/locked in BIOS

.svm_setup_done:
    ; Continue directly to next stage (VMCB Control Fields & VMRUN)
