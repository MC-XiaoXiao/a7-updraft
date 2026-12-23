/* Apple Inc. AppleVXE380 445.6.0, N51 16H88 0xfffffff0086e92c4.
 * The context entry keeps the ARM64 instruction order and the donor control
 * record layout. Address operands resolve to local data and linked methods.
 */

#include "VXEAllocator.h"

.section __TEXT,__text,regular,pure_instructions
.p2align 2
#if !VXE_HAS_KERN_OS_MALLOC
// XNU operator new uses the zeroed libkern heap. Preserve malloc(0).
.private_extern _n51_vxe_alloc
_n51_vxe_alloc:
    cbz x0, 1f
    b __Znwm
1:  ret
#endif
.globl __ZN17AppleVXE380Driver19createClientContextEPKvPv
__ZN17AppleVXE380Driver19createClientContextEPKvPv:
    sub sp, sp, #0x1b0
    stp d9, d8, [sp, #0x140]
    stp x28, x27, [sp, #0x150]
    stp x26, x25, [sp, #0x160]
    stp x24, x23, [sp, #0x170]
    stp x22, x21, [sp, #0x180]
    stp x20, x19, [sp, #0x190]
    stp x29, x30, [sp, #0x1a0]
    add x29, sp, #0x1a0
    ldrb w8, [x0, #0xc9]
    cmp w8, #1
    b.ne LDriverNotPowered
    mov x23, x2
    cbz x2, LMissingFrameInfo
    mov x19, x0
    ldr x21, [x0, #0x120]
    cbz x21, LMissingClient
    mov x22, x1
    mov w8, #0x23ac

LFindClient:
    ldr x20, [x21]
    cmp x20, x22
    b.eq LFoundClient
    ldr x21, [x21, #0x2b60]
    cbnz x21, LFindClient

LMissingClient:
    adrp x0, LMissingClientMessage@PAGE
    add x0, x0, LMissingClientMessage@PAGEOFF
    bl _printf
    brk #1

LFoundClient:
    add x25, x21, x8
    ldrb w8, [x19, #0xf8]
    cbz w8, LRecordHistory
    adrp x3, LCreateContextReason@PAGE
    add x3, x3, LCreateContextReason@PAGEOFF
    orr w1, wzr, #1
    mov w2, #0
    mov x0, x19
    bl __ZN17AppleVXE380Driver15clockOnHardwareEjjPKc

    // Record the CREATE_CTXT event in the driver history ring.
LRecordHistory:
    mov w8, #0x48e8
    add x8, x19, x8
    ldr w9, [x8]
    add w10, w9, #0xff
    cmp w9, #0
    csel w10, w10, w9, lt
    and w10, w10, #0xffffff00
    sub w11, w9, w10
    sxtw x10, w11
    orr w12, wzr, #0x38
    smaddl x11, w11, w12, x19
    str x21, [x11, #0x10f8]
    str x22, [x11, #0x10e8]
    str wzr, [x11, #0x10f0]
    adrp x12, LCreateHistoryTag@PAGE
    ldr d0, [x12, LCreateHistoryTag@PAGEOFF]
    str d0, [x11, #0x1100]
    str wzr, [x11, #0x1108]
    ldr w12, [x23, #0x18]
    str w12, [x11, #0x110c]
    ldr w12, [x23, #0x20]
    str w12, [x11, #0x1110]
    ldr x12, [x19, #0x120]
    cbz x12, LNoActiveClients
    mov w11, #0
    mov w13, #0x2b30

LSumActiveClients:
    ldrb w14, [x12, x13]
    add w11, w11, w14
    ldr x12, [x12, #0x2b60]
    cbnz x12, LSumActiveClients
    b LFinishHistory

LNoActiveClients:
    mov w11, #0

LFinishHistory:
    str x23, [sp, #0x30]
    orr w12, wzr, #0x38
    madd x10, x10, x12, x19
    str w11, [x10, #0x1114]
    mov w11, #9
    str w11, [x10, #0x1118]
    add w9, w9, #1
    str w9, [x8]
    mov w0, #0xd70
    bl VXE_ALLOC
    mov x23, x0
    ldrh w24, [x25, #0xbc]
    str x25, [sp, #0x38]
    ldrh w25, [x25, #0xbe]
    ldr w26, [x21, #0x26b0]
    ldr w27, [x21, #0x26b4]
    ldr x8, [x19, #0x120]
    cbz x8, LFirstClient
    mov w28, #0

LFindClientIndex:
    ldr x9, [x8]
    cmp x9, x22
    b.eq LConstructDPB
    add w28, w28, #1
    ldr x8, [x8, #0x2b60]
    cbnz x8, LFindClientIndex
    b LConstructDPB

LFirstClient:
    mov w28, #0

LConstructDPB:
    mov w22, #0x2bc
    movk w22, #0xe000, lsl #16
    ldr x0, [x19, #0x100]
    ldrb w1, [x19, #0xc9]
    ldrb w2, [x19, #0xca]
    bl __ZN16VXE380DeviceInfo13getDeviceTypeEbb
    mov x1, x24
    mov x2, x25
    mov x3, x26
    mov x4, x27
    mov x5, x28
    mov x6, x0
    mov x0, x23
    bl __ZN9VXE380DPBC1Ejjjjjj
    str x23, [x21, #0x2780]
    cbz x23, LMissingDPB
    str xzr, [x21, #0x2788]
    movi v0.16b, #0
    mov w8, #0x2798
    str q0, [x21, x8]
    str xzr, [x21, #0x27a8]
    ldr w8, [x21, #0x228c]
    cmp w8, #3
    ldr x28, [sp, #0x30]
    b.eq LBuildERCControl
    cmp w8, #6
    b.ne LCheckPreinitialized
    mov w8, #0x227c
    ldrh w8, [x21, x8]
    cbz w8, LCreateSoftwareRC
    str x8, [sp]
    adrp x0, LSoftwareRCBFramesMessage@PAGE
    add x0, x0, LSoftwareRCBFramesMessage@PAGEOFF
    b LFailWithError

LMissingDPB:
    adrp x0, LMissingDPBMessage@PAGE
    add x0, x0, LMissingDPBMessage@PAGEOFF
    bl _printf
    mov w24, #0x2bc
    movk w24, #0xe000, lsl #16
    ldr x28, [sp, #0x30]
    b LSendFailureCompletion

    // Construct the 248-byte ERC control record at sp + 0x40.
LBuildERCControl:
    ldr x0, [x19, #0x100]
    ldrb w1, [x19, #0xc9]
    ldrb w2, [x19, #0xca]
    bl __ZN16VXE380DeviceInfo13getDeviceTypeEbb
    str w0, [sp, #0x40]
    ldr x8, [x19, #0xb0]
    str x8, [sp, #0x48]
    ldr x8, [x21, #0x2600]
    str x8, [sp, #0x50]
    mov w8, #0x2460
    ldrb w8, [x21, x8]
    str w8, [sp, #0x58]
    ldr w8, [x21, #0x2464]
    str w8, [sp, #0x5c]
    mov w8, #0x246a
    ldrh w8, [x21, x8]
    mov w9, #0x2468
    ldrh w9, [x21, x9]
    fmov s0, w9
    mov v0.s[1], w8
    str d0, [sp, #0x60]
    ldr w8, [x21, #0x2248]
    str w8, [sp, #0x68]
    mov w8, #0x227c
    ldrh w8, [x21, x8]
    str w8, [sp, #0x6c]
    mov w8, #0x22a0
    ldrb w8, [x21, x8]
    cmp w8, #0
    cset w8, ne
    strb w8, [sp, #0x70]
    ldr w8, [x21, #0x2258]
    str w8, [sp, #0x74]
    mov w8, #0x249c
    ldr x8, [x21, x8]
    str x8, [sp, #0x78]
    ldr x8, [x21, #0x2360]
    str x8, [sp, #0x88]
    ldr w8, [x21, #0x237c]
    str w8, [sp, #0x80]
    mov w8, #0x2512
    ldrh w8, [x21, x8]
    cmp w8, #0
    cset w8, ne
    strb w8, [sp, #0x90]
    mov w8, #0x22a1
    ldrb w8, [x21, x8]
    cmp w8, #0
    cset w8, ne
    strb w8, [sp, #0x91]
    mov w8, #0x22a2
    ldrb w8, [x21, x8]
    cmp w8, #0
    cset w8, ne
    strb w8, [sp, #0x92]
    mov w8, #0x22a4
    ldr q0, [x21, x8]
    stur q0, [sp, #0x94]
    ldr w8, [x21, #0x22b4]
    str w8, [sp, #0xa4]
    ldr w8, [x21, #0x2374]
    ldr w9, [x19, #0xf0]
    stp w8, w9, [sp, #0xa8]
    ldr w9, [x19, #0xf4]
    str w9, [sp, #0xb0]
    mov w9, #0x2618
    ldrb w9, [x21, x9]
    cmp w9, #0
    cset w9, ne
    strb w9, [sp, #0xb4]
    ldr x9, [x21, #0x2780]
    ldr w9, [x9, #4]
    str w9, [sp, #0xb8]
    mov w9, #0x2378
    ldrb w9, [x21, x9]
    strb w9, [sp, #0xbc]
    mov w9, #0x23b8
    ldrb w9, [x21, x9]
    strb w9, [sp, #0xbd]
    ldr w9, [x21, #0x23bc]
    str w9, [sp, #0xc0]
    mov w9, #0x23c0
    ldrb w9, [x21, x9]
    strb w9, [sp, #0xc4]
    mov w9, #0x23c1
    ldrb w9, [x21, x9]
    strb w9, [sp, #0xc5]
    mov w9, #0x23c2
    ldrb w9, [x21, x9]
    strb w9, [sp, #0xc6]
    ldr w9, [x21, #0x23c4]
    str w9, [sp, #0xc8]
    mov w9, #0x260c
    ldr x9, [x21, x9]
    add x10, sp, #0x40
    stur x9, [x10, #0x8c]
    ldr w9, [x21, #0x2614]
    str w9, [sp, #0xd4]
    ldr w9, [x21, #0x2250]
    str w9, [sp, #0xd8]
    mov w9, #0x2294
    ldr x9, [x21, x9]
    stur x9, [x10, #0x9c]
    ldr w9, [x21, #0x229c]
    str w9, [sp, #0xe4]
    mov w9, #0x2451
    ldrb w9, [x21, x9]
    strb w9, [sp, #0xe8]
    ldr w9, [x21, #0x22b8]
    str w9, [sp, #0xec]
    ldr q0, [x21, #0x22c0]
    str q0, [sp, #0xf0]
    ldr x9, [x21, #0x22d0]
    str x9, [sp, #0x100]
    mov w9, #0x22bc
    ldrb w9, [x21, x9]
    strb w9, [sp, #0x108]
    mov w9, #0x2550
    ldrb w9, [x21, x9]
    cmp w9, #0
    cset w9, ne
    strb w9, [sp, #0x109]
    mov w9, #0x2551
    ldrb w9, [x21, x9]
    str w9, [sp, #0x10c]
    mov w9, #0x2554
    ldr q0, [x21, x9]
    str q0, [sp, #0x110]
    mov w9, #0x2564
    ldrb w9, [x21, x9]
    cmp w9, #0
    cset w9, ne
    strb w9, [sp, #0x120]
    ldr x9, [x21, #0x2268]
    stur x9, [x10, #0xe4]
    ldr w9, [x21, #0x22d8]
    str w9, [sp, #0x12c]
    mov w9, #0x2452
    ldrb w9, [x21, x9]
    strb w9, [sp, #0x130]
    mov w9, #0x2619
    ldrb w9, [x21, x9]
    cmp w9, #0
    cset w9, ne
    strb w9, [sp, #0x131]
    cmp w8, #0x24
    b.le LCheckDefaultERC
    cmp w8, #0x25
    b.eq LCreateStreamingERC
    mov w9, #0x1614
    movk w9, #5, lsl #16
    cmp w8, w9
    b.eq LCreateStreamingERC
    mov w9, #0x1615
    movk w9, #5, lsl #16
    cmp w8, w9
    b.ne LUnsupportedERCUsage
    orr w0, wzr, #0x100
    bl VXE_ALLOC
    bl LControllerConstructor
    str x0, [x21, #0x27a8]
    cbz x0, LMissingCaptureERC
    add x1, sp, #0x40
    bl _VXE380InitializeCaptureERC
    cbz w0, LCheckPreinitialized
    adrp x0, LCaptureERCInitMessage@PAGE
    add x0, x0, LCaptureERCInitMessage@PAGEOFF
    b LFailWithNoMemory

LCheckDefaultERC:
    cbz w8, LCreateDefaultERC
    cmp w8, #0x14
    b.ne LUnsupportedERCUsage

LCreateStreamingERC:
    mov w0, #0x8078
    bl VXE_ALLOC
    bl _VXE380ConstructStreamingERC
    str x0, [x21, #0x27a0]
    cbz x0, LMissingStreamingERC
    add x1, sp, #0x40
    bl _VXE380InitializeStreamingERC
    cbz w0, LCheckPreinitialized
    adrp x0, LStreamingERCInitMessage@PAGE
    add x0, x0, LStreamingERCInitMessage@PAGEOFF
    b LFailWithNoMemory

    // Construct the software rate controller and map its optional MB QP surface.
LCreateSoftwareRC:
    mov w0, #0x90
    bl VXE_ALLOC
    bl _VXE380ConstructSoftwareRC
    str x0, [x21, #0x2788]
    cbz x0, LMissingSoftwareRC
    mov w8, #0x246a
    ldrh w8, [x21, x8]
    mov w9, #0x2468
    ldrh w9, [x21, x9]
    fmov s0, w9
    mov v0.s[1], w8
    stur d0, [sp, #0x44]
    ldr w8, [x21, #0x24a0]
    str w8, [sp, #0x40]
    ldr w8, [x21, #0x2374]
    str w8, [sp, #0x4c]
    mov w8, #0x2379
    ldrb w8, [x21, x8]
    strb w8, [sp, #0x50]
    mov w9, #0x2378
    ldrb w9, [x21, x9]
    strb w9, [sp, #0x51]
    mov w9, #0x23c8
    ldrb w9, [x21, x9]
    strb w9, [sp, #0x68]
    mov w9, #0x23c9
    ldrb w9, [x21, x9]
    strb w9, [sp, #0x69]
    ldr w9, [x21, #0x23cc]
    str w9, [sp, #0x6c]
    mov w9, #0x2450
    ldrb w9, [x21, x9]
    strb w9, [sp, #0x70]
    cbz w8, LNoComplexityMap
    mov w0, #0x58
    bl VXE_ALLOC
    bl __ZN16H264IOSurfaceBufC1Ev
    str x0, [x21, #0x2790]
    cbz x0, LMissingComplexityBuffer
    ldr x1, [x20, #0x158]
    ldr x2, [x19, #0xb8]
    ldr x4, [x19, #0x90]
    ldr w8, [x19, #0xf0]
    adrp x9, LComplexityMapName@PAGE
    add x9, x9, LComplexityMapName@PAGEOFF
    str x9, [sp, #8]
    str w8, [sp, #4]
    strb wzr, [sp]
    orr w5, wzr, #1
    mov w6, #0
    mov w7, #0
    mov x3, x19
    bl __ZN16H264IOSurfaceBuf25createBufferFromIOSurfaceEP9IOSurfaceP13IOSurfaceRootP9IOServiceP13IOCommandGatejhhhjPKc
    cbz w0, LUseComplexityMap
    adrp x0, LMapComplexitySurfaceMessage@PAGE
    add x0, x0, LMapComplexitySurfaceMessage@PAGEOFF
    b LFailWithNoMemory

LMissingStreamingERC:
    adrp x0, LMissingStreamingERCMessage@PAGE
    add x0, x0, LMissingStreamingERCMessage@PAGEOFF
    b LFailWithError

LCreateDefaultERC:
    mov w0, #0x1758
    movk w0, #1, lsl #16
    bl VXE_ALLOC
    bl LControllerConstructor
    str x0, [x21, #0x2798]
    cbz x0, LMissingDefaultERC
    add x1, sp, #0x40
    bl _VXE380InitializeDefaultERC
    cbz w0, LCheckPreinitialized
    adrp x0, LDefaultERCInitMessage@PAGE
    add x0, x0, LDefaultERCInitMessage@PAGEOFF
    b LFailWithNoMemory

LUnsupportedERCUsage:
    str x8, [sp]
    adrp x0, LUnsupportedERCUsageMessage@PAGE
    add x0, x0, LUnsupportedERCUsageMessage@PAGEOFF
    b LFailWithError

LMissingSoftwareRC:
    adrp x0, LMissingSoftwareRCMessage@PAGE
    add x0, x0, LMissingSoftwareRCMessage@PAGEOFF
    b LFailWithError

LNoComplexityMap:
    str xzr, [sp, #0x58]
    str wzr, [sp, #0x60]
    b LInitializeSoftwareRC

LMissingCaptureERC:
    adrp x0, LMissingCaptureERCMessage@PAGE
    add x0, x0, LMissingCaptureERCMessage@PAGEOFF
    b LFailWithError

LMissingDefaultERC:
    adrp x0, LMissingDefaultERCMessage@PAGE
    add x0, x0, LMissingDefaultERCMessage@PAGEOFF

LFailWithError:
    bl _printf
    mov w24, #0x2bc
    movk w24, #0xe000, lsl #16
    b LSendFailureCompletion

LMissingComplexityBuffer:
    adrp x0, LMissingComplexityBufferMessage@PAGE
    add x0, x0, LMissingComplexityBufferMessage@PAGEOFF

LFailWithNoMemory:
    bl _printf
    add w24, w22, #1
    b LSendFailureCompletion

LUseComplexityMap:
    ldr x8, [x21, #0x2790]
    ldr x8, [x8, #0x40]
    str x8, [sp, #0x58]
    ldr w8, [x21, #0x238c]
    str w8, [sp, #0x60]
    ldr x0, [x21, #0x2788]

LInitializeSoftwareRC:
    ldr x8, [x21, #0x2780]
    ldr w8, [x8, #4]
    str w8, [sp, #0x64]
    add x1, sp, #0x40
    bl _VXE380InitializeSoftwareRC

LCheckPreinitialized:
    ldr w8, [x21, #0x261c]
    cbz w8, LPreinitializeContext

    // Use the client recon surfaces in software RC preinit mode.
LSelectReferenceSurfaces:
    ldr w8, [x21, #0x228c]
    cmp w8, #6
    b.ne LSelectReferenceCount
    mov w8, #0x23c9
    ldrb w8, [x21, x8]
    cbz w8, LSelectReferenceCount
    ldr w22, [x21, #0x23cc]
    cbz w22, LSelectReferenceCount
    mov x23, #0
    add x24, x21, #0x118

LReleaseReferencePair:
    mov x25, #0

LReleaseReferenceSurface:
    add x1, x24, x25
    mov x0, x19
    bl __ZN17AppleVXE380Driver17releaseMemoryInfoEP16VXE380MemoryInfo
    add x25, x25, #0x28
    cmp x25, #0x50
    b.ne LReleaseReferenceSurface
    add x23, x23, #1
    add x24, x24, #0x50
    cmp x23, #0x10
    b.ne LReleaseReferencePair
    sub w22, w22, #1
    mov w8, #-1

LCountProvidedReferences:
    add w8, w8, #1
    cmp w8, w22
    b.ls LCountProvidedReferences
    mov x27, #0
    mov w28, w22
    add x20, x20, #0x1a0
    add x23, x21, #0x118
    adrp x25, LReferenceSurfaceName@PAGE
    add x25, x25, LReferenceSurfaceName@PAGEOFF
    movi v8.2s, #0x3f
    orr w8, wzr, #0x1ffc0
    dup v9.2s, w8

LMapProvidedReference:
    ldur x2, [x20, #-8]
    mov w3, #0
    mov x0, x19
    mov x1, x23
    mov x4, x25
    bl __ZN17AppleVXE380Driver25fillMemoryInfoFromSurfaceEP16VXE380MemoryInfoP9IOSurfacejPKc
    cbnz w0, LPrimaryReferenceMappingFailed
    ldr x10, [sp, #0x38]
    ldrh w8, [x10, #0xbc]
    fmov s0, w8
    ldrh w8, [x10, #0xbe]
    mov v0.s[1], w8
    add v0.2s, v0.2s, v8.2s
    and v0.8b, v0.8b, v9.8b
    mov w8, v0.s[1]
    fmov w9, s0
    mul w8, w9, w8
    add w8, w8, w8, lsl #1
    lsr w26, w8, #1
    ldr x8, [x23, #0x20]
    cmp x8, x26
    b.lo LReferenceSurfaceTooSmall
    ldrb w8, [x10]
    cbz w8, LNextProvidedReference
    add x1, x23, #0x28
    ldr x2, [x20]
    mov w3, #0
    mov x0, x19
    adrp x4, LPairedReferenceSurfaceName@PAGE
    add x4, x4, LPairedReferenceSurfaceName@PAGEOFF
    bl __ZN17AppleVXE380Driver25fillMemoryInfoFromSurfaceEP16VXE380MemoryInfoP9IOSurfacejPKc
    cbnz w0, LSecondaryReferenceMappingFailed
    ldr x8, [x23, #0x48]
    cmp x8, x26
    b.lo LReferenceSurfaceTooSmall

LNextProvidedReference:
    add x8, x27, #1
    add x20, x20, #0x10
    add x23, x23, #0x50
    cmp x27, x28
    mov x27, x8
    b.lo LMapProvidedReference
    mov x23, x22
    b LInitializeEncoderContext

    // Derive reference counts for the hardware and rate-control mode.
LSelectReferenceCount:
    ldr x0, [x19, #0x100]
    ldrb w1, [x19, #0xc9]
    ldrb w2, [x19, #0xca]
    bl __ZN16VXE380DeviceInfo13getDeviceTypeEbb
    mov w8, #0x227c
    ldrh w8, [x21, x8]
    cmp w8, #0
    orr w8, wzr, #6
    csinc w8, w8, wzr, ne
    orr w10, wzr, #1
    cinc w9, w10, ne
    cmp w0, #0xf4
    csel w22, w8, w9, eq
    ldr w8, [x21, #0x228c]
    cmp w8, #3
    b.eq LSelectERCReferenceCount
    cmp w8, #6
    b.ne LAllocateReferenceSurfaces
    ldr x0, [x21, #0x2788]
    bl _VXE380SoftwareRCReferenceCount
    mov x22, x0
    ldr x0, [x21, #0x2788]
    bl _VXE380SoftwareRCReferenceCount
    b LSetDPBReferenceCount

LPreinitializeContext:
    mov w22, #0x68
    movk w22, #0x31c0, lsl #16
    add w0, w22, #0x20
    mov x1, #0
    mov x2, #0
    mov x3, #0
    mov x4, #0
    mov x5, #0
    bl _kernel_debug
    ldr x8, [sp, #0x38]
    ldrh w2, [x8, #0xbc]
    ldrh w3, [x8, #0xbe]
    mov w8, #0x227e
    ldrh w4, [x21, x8]
    ldr w5, [x21, #0x2600]
    mov w8, #0x253c
    mov w9, #0x253d
    mov w10, #0x24c2
    mov w11, #0x24c1
    mov w12, #0x24c0
    ldrb w6, [x21, x8]
    ldrb w7, [x21, x9]
    ldrb w8, [x21, x10]
    ldrb w9, [x21, x11]
    ldrb w10, [x21, x12]
    strb w10, [sp, #2]
    strb w9, [sp, #1]
    strb w8, [sp]
    mov x0, x19
    mov x1, x21
    bl __ZN17AppleVXE380Driver20preinitializeContextEPvtttjhhhhh
    cbz w0, LPreinitializeSucceeded
    adrp x0, LPreinitializeFailedMessage@PAGE
    add x0, x0, LPreinitializeFailedMessage@PAGEOFF
    b LFailContextCreation

LSelectERCReferenceCount:
    ldr w8, [x21, #0x2374]
    orr w10, wzr, #1
    cmp w8, #0x24
    b.le LUseDefaultOrStreamingReferenceCount
    cmp w8, #0x25
    b.eq LGetStreamingReferenceCount
    mov w9, #0x1614
    movk w9, #5, lsl #16
    cmp w8, w9
    b.eq LGetStreamingReferenceCount
    mov w9, #0x1615
    movk w9, #5, lsl #16
    cmp w8, w9
    b.eq LAddMultipleReferences
    b LAllocateReferenceSurfaces

LPreinitializeSucceeded:
    add w0, w22, #0x24
    mov x1, #0
    mov x2, #0
    mov x3, #0
    mov x4, #0
    mov x5, #0
    bl _kernel_debug
    b LSelectReferenceSurfaces

LUseDefaultOrStreamingReferenceCount:
    cbz w8, LAddMultipleReferences
    cmp w8, #0x14
    b.ne LAllocateReferenceSurfaces

LGetStreamingReferenceCount:
    ldr x0, [x21, #0x27a0]
    bl _VXE380StreamingERCReferenceCount
    mov x22, x0
    ldr x0, [x21, #0x27a0]
    bl _VXE380StreamingERCReferenceCount

LSetDPBReferenceCount:
    mov x10, x0

LCheckReferenceCount:
    cmp w22, #0x10
    b.lo LCheckDPBReferenceCount
    adrp x0, LTooManyReferencesMessage@PAGE
    add x0, x0, LTooManyReferencesMessage@PAGEOFF
    b LFailContextCreation

LCheckDPBReferenceCount:
    cmp w10, #0x10
    b.lo LCheckNonzeroReferenceCounts
    adrp x0, LTooManyDPBReferencesMessage@PAGE
    add x0, x0, LTooManyDPBReferencesMessage@PAGEOFF
    b LFailContextCreation

LCheckNonzeroReferenceCounts:
    cbz w22, LNoReferenceFrames
    cbnz w10, LAllocateReferenceSurfaces
    adrp x0, LNoDPBReferencesMessage@PAGE
    add x0, x0, LNoDPBReferencesMessage@PAGEOFF
    b LFailContextCreation

LAddMultipleReferences:
    ldr x0, [x19, #0x100]
    ldrb w1, [x19, #0xc9]
    ldrb w2, [x19, #0xca]
    bl __ZN16VXE380DeviceInfo13getDeviceTypeEbb
    cmp w0, #0xf4
    b.eq LUseOneDPBReference
    mov w8, #0x2550
    ldrb w8, [x21, x8]
    cmp w8, #1
    b.ne LUseOneDPBReference
    mov w8, #0x2551
    ldrb w8, [x21, x8]
    add w22, w22, w8
    add w10, w8, #1
    b LCheckReferenceCount

LReferenceSurfaceTooSmall:
    stp x8, x26, [sp, #0x10]
    stp x27, xzr, [sp]
    adrp x0, LReferenceSurfaceSizeMessage@PAGE
    add x0, x0, LReferenceSurfaceSizeMessage@PAGEOFF

LReportAndReturnZero:
    bl _printf
    mov w24, #0
    b LFinishContextCreation

LUseOneDPBReference:
    orr w10, wzr, #1

    // Allocate any extra recon surfaces beyond the preinitialized pair.
LAllocateReferenceSurfaces:
    str w10, [sp, #0x2c]
    ldr x9, [sp, #0x38]
    ldrh w8, [x9, #0xbc]
    add w8, w8, #0x3f
    and w8, w8, #0x1ffc0
    ldrh w9, [x9, #0xbe]
    add w9, w9, #0x3f
    and w9, w9, #0x1ffc0
    mul w8, w8, w9
    add w8, w8, w8, lsl #1
    lsr w25, w8, #1
    mov w20, w22
    add x26, x21, #0x140
    mov x23, #-1
    adrp x27, LPairedReferenceSurfaceName@PAGE
    add x27, x27, LPairedReferenceSurfaceName@PAGEOFF
    adrp x28, LReferenceSurfaceName@PAGE
    add x28, x28, LReferenceSurfaceName@PAGEOFF

LAllocateReferencePair:
    add x8, x23, #1
    cmp x8, #2
    b.lo LCheckPairedReference
    sub x1, x26, #0x28
    orr w4, wzr, #1
    mov x2, x25
    mov w3, #0
    mov x0, x19
    mov x5, x28
    bl __ZN17AppleVXE380Driver16createMemoryInfoEP16VXE380MemoryInfojjjPKc
    cbnz w0, LReferenceAllocationFailed

LCheckPairedReference:
    ldr w8, [x21, #0x228c]
    cmp w8, #6
    b.ne LNextReferencePair
    ldr x8, [sp, #0x38]
    ldrb w8, [x8]
    cbz w8, LNextReferencePair
    orr w4, wzr, #1
    mov x2, x25
    mov w3, #0
    mov x0, x19
    mov x1, x26
    mov x5, x27
    bl __ZN17AppleVXE380Driver16createMemoryInfoEP16VXE380MemoryInfojjjPKc
    cbnz w0, LReferenceAllocationFailed

LNextReferencePair:
    add x23, x23, #1
    add x26, x26, #0x50
    cmp x23, x20
    b.lo LAllocateReferencePair
    ldr w23, [sp, #0x2c]

    // Populate the firmware context, then initialize its DPB reference records.
LInitializeEncoderContext:
    mov w8, #0x2458
    add x25, x21, x8
    mov w8, #0x2248
    add x26, x21, x8
    add x27, x21, #0x10
    mov w8, #0x2638
    add x5, x21, x8
    mov x0, x19
    mov x1, x21
    mov x2, x27
    mov x3, x25
    mov x4, x26
    ldr x28, [sp, #0x30]
    mov x6, x28
    bl _VXE380InitializeEncoderContext
    cbz w0, LCreateDPBReferenceFrames
    adrp x0, LInitializeContextMessage@PAGE
    add x0, x0, LInitializeContextMessage@PAGEOFF

LFailContextCreation:
    bl _printf
    mov w24, #0x2bc
    movk w24, #0xe000, lsl #16
    b LSetCompletionError

LReferenceAllocationFailed:
    mov x24, x0
    adrp x0, LAllocateReferenceSurfaceMessage@PAGE
    add x0, x0, LAllocateReferenceSurfaceMessage@PAGEOFF
    b LReportReferenceMappingError

LCreateDPBReferenceFrames:
    ldr x0, [x21, #0x2780]
    add x2, x21, #0x118
    ldr w8, [x21, #0x228c]
    cmp w8, #6
    b.ne LNoPairedReferences
    mov w8, #0x23ac
    ldrb w8, [x21, x8]
    cmp w8, #0
    cset w3, ne
    b LSetDPBReferences

LNoPairedReferences:
    mov w3, #0

LSetDPBReferences:
    mov x1, x23
    bl __ZN9VXE380DPB21createReferenceFramesEjP16VXE380MemoryInfoj
    cbz w0, LPrepareSequenceHeader
    mov x24, x0
    adrp x0, LCreateDPBReferencesMessage@PAGE
    add x0, x0, LCreateDPBReferencesMessage@PAGEOFF
    bl _printf
    b LSetCompletionError

LPrimaryReferenceMappingFailed:
    mov x24, x0
    adrp x0, LPrimaryReferenceMappingMessage@PAGE
    add x0, x0, LPrimaryReferenceMappingMessage@PAGEOFF
    b LReportReferenceMappingError

LNoReferenceFrames:
    adrp x0, LNoReferencesMessage@PAGE
    add x0, x0, LNoReferencesMessage@PAGEOFF
    b LFailContextCreation

    // Prepare the firmware SPS/PPS buffers.
LPrepareSequenceHeader:
    mov w8, #0x26b0
    add x7, x21, x8
    ldr x20, [sp, #0x38]
    ldrb w8, [x20, #0x26d]
    cbnz w8, LSetSequenceHeaderArguments
    mov w9, #0x26bb
    strb w22, [x21, x9]

LSetSequenceHeaderArguments:
    ldrh w9, [x20, #0xbc]
    lsr w2, w9, #4
    ldrh w9, [x20, #0xbe]
    lsr w3, w9, #4
    mov w9, #0x26be
    ldrb w4, [x21, x9]
    mov w9, #0x26c4
    add x5, x21, x9
    mov w9, #0x273c
    add x6, x21, x9
    strb w8, [sp]
    mov x0, x19
    mov x1, x27
    bl __Z27VXE380PrepareSequenceHeaderP17AppleVXE380DriverPvjjhS1_S1_S1_h
    cbz w0, LPreparePictureHeader
    adrp x0, LPrepareSPSMessage@PAGE
    add x0, x0, LPrepareSPSMessage@PAGEOFF
    b LFailContextCreation

LSecondaryReferenceMappingFailed:
    mov x24, x0
    adrp x0, LSecondaryReferenceMappingMessage@PAGE
    add x0, x0, LSecondaryReferenceMappingMessage@PAGEOFF

LReportReferenceMappingError:
    bl _printf
    ldr x28, [sp, #0x30]

LSetCompletionError:
    mov w22, #0x2bc
    movk w22, #0xe000, lsl #16

    // Complete the failed request before releasing the hardware clock.
LSendFailureCompletion:
    ldr x0, [x21]
    ldr w1, [x28, #8]
    add w3, w22, #2
    ldr w2, [x28, #0x14]
    bl __ZN21AppleVXE380UserClient9sendFrameEjji

LFinishContextCreation:
    ldrb w8, [x19, #0xf8]
    cbz w8, LReturnContextStatus
    adrp x2, LCreateContextReason@PAGE
    add x2, x2, LCreateContextReason@PAGEOFF
    orr w1, wzr, #1
    mov x0, x19
    bl __ZN17AppleVXE380Driver16clockOffHardwareEjPKc

LReturnContextStatus:
    mov x0, x24
    ldp x29, x30, [sp, #0x1a0]
    ldp x20, x19, [sp, #0x190]
    ldp x22, x21, [sp, #0x180]
    ldp x24, x23, [sp, #0x170]
    ldp x26, x25, [sp, #0x160]
    ldp x28, x27, [sp, #0x150]
    ldp d9, d8, [sp, #0x140]
    add sp, sp, #0x1b0
    ret

LPreparePictureHeader:
    mov w8, #0x2280
    ldrsb w4, [x21, x8]
    ldrb w5, [x20, #0x26d]
    mov x0, x19
    mov x1, x27
    mov x2, x26
    mov x3, x25
    bl __Z26VXE380PreparePictureHeaderP17AppleVXE380DriverPvS1_S1_ih
    cbz w0, LDumpContextIfEnabled
    adrp x0, LPreparePPSMessage@PAGE
    add x0, x0, LPreparePPSMessage@PAGEOFF
    b LFailContextCreation

LDumpContextIfEnabled:
    ldrb w8, [x19, #0xf0]
    tbz w8, #7, LSelectHardwareSetup
    mov x2, x22
    mov x3, x23
    mov x1, x21
    bl LDumpClientInfo
    mov x0, x19
    bl __ZN17AppleVXE380Driver14dumpDriverInfoEv

    // Program the two H4 banks or finish the newer firmware handshake.
LSelectHardwareSetup:
    ldr x0, [x19, #0x100]
    ldrb w1, [x19, #0xc9]
    ldrb w2, [x19, #0xca]
    bl __ZN16VXE380DeviceInfo13getDeviceTypeEbb
    cmp w0, #0xf4
    b.ne LCheckFirmwareHandshake
    ldr x20, [x21, #0xbc8]
    mov w22, #0x2bc
    movk w22, #0xe000, lsl #16
    cbz x20, LMissingIDRSliceParams
    ldr w3, [x20, #0xc]
    orr w1, wzr, #0x1000
    mov w2, #0x154
    mov x0, x19
    bl __ZN17AppleVXE380Driver13writeRegisterEjjj
    ldr w3, [x20, #0xc]
    orr w1, wzr, #0x2000
    mov w2, #0x154
    mov x0, x19
    bl __ZN17AppleVXE380Driver13writeRegisterEjjj
    b LFlushAndPublishCodedSurfaces

LCheckFirmwareHandshake:
    ldrb w8, [x19, #0x119]
    mov w22, #0x2bc
    movk w22, #0xe000, lsl #16
    cbz w8, LFlushAndPublishCodedSurfaces
    orr w8, wzr, #1
    strb w8, [sp]
    mov w2, #0x104
    orr w3, wzr, #-0x10000
    mov w4, #0xed5
    mov w5, #0xed5
    mov w6, #0x3e8
    mov w7, #0x1f4
    mov w1, #0
    mov x0, x19
    bl __ZN17AppleVXE380Driver12pollRegisterEjjiyyjyh
    cbz w0, LFinishFirmwareHandshake
    mov x24, x0
    mov x0, x19
    mov x1, #0
    bl __ZN17AppleVXE380Driver13debugSnapshotEPKv
    adrp x0, LFirmwareHandshakeMessage@PAGE
    add x0, x0, LFirmwareHandshakeMessage@PAGEOFF
    bl _printf
    b LSendFailureCompletion

LMissingIDRSliceParams:
    adrp x0, LMissingIDRSliceMessage@PAGE
    add x0, x0, LMissingIDRSliceMessage@PAGEOFF
    b LFailWithError

LFinishFirmwareHandshake:
    mov w2, #0x104
    mov w1, #0
    mov w3, #0
    mov x0, x19
    bl __ZN17AppleVXE380Driver13writeRegisterEjjj
    mov w0, #0x68
    movk w0, #0x31c0, lsl #16
    mov x1, #0
    mov x2, #0
    mov x3, #0
    mov x4, #0
    mov x5, #0
    bl _kernel_debug
    ldrb w8, [x19, #0x118]
    cbz w8, LClearHandshakeFlag
    ldr w1, [x19, #0x288]
    mov w2, #0x94
    mov w3, #1
    movk w3, #0xfff, lsl #16
    mov x0, x19
    bl __ZN17AppleVXE380Driver13writeRegisterEjjj

LClearHandshakeFlag:
    strb wzr, [x19, #0x119]

    // Publish coded IOSurface IDs and the initial DPB snapshot.
LFlushAndPublishCodedSurfaces:
    mov x0, x19
    bl __ZN17AppleVXE380Driver13flushMMUCacheEv
    ldr w8, [x21, #0x2600]
    cbz w8, LSnapshotDPB
    mov x20, #0
    lsl w22, w8, #1
    mov w8, #0x1888
    add x23, x21, x8
    add x24, x28, #0x4c

LPublishCodedSurfaceID:
    ldr x0, [x23]
    cbz x0, LMissingCodedSurface
    bl __ZN16H264IOSurfaceBuf12getSurfaceIDEv
    str w0, [x24, x20, lsl #2]
    add x20, x20, #1
    add x23, x23, #0x28
    cmp x20, x22
    b.lo LPublishCodedSurfaceID

LSnapshotDPB:
    ldr x0, [x21, #0x2780]
    cbz x0, LSendSuccessCompletion
    add x1, x28, #0x68
    ldr w2, [x28, #0x18]
    adrp x3, LCreateSnapshotReason@PAGE
    add x3, x3, LCreateSnapshotReason@PAGEOFF
    bl __Z14VXESnapshotDPBPvS_jPKc

LSendSuccessCompletion:
    ldr x0, [x21]
    ldr w1, [x28, #8]
    ldr w2, [x28, #0x14]
    mov w3, #0
    bl __ZN21AppleVXE380UserClient9sendFrameEjji
    mov w24, #0
    mov w8, #0x2b35
    orr w9, wzr, #1
    strb w9, [x21, x8]
    b LFinishContextCreation

LMissingCodedSurface:
    str x20, [sp]
    adrp x0, LMissingCodedSurfaceMessage@PAGE
    add x0, x0, LMissingCodedSurfaceMessage@PAGEOFF
    b LReportAndReturnZero

LDriverNotPowered:
    adrp x0, LDriverNotPoweredMessage@PAGE
    add x0, x0, LDriverNotPoweredMessage@PAGEOFF
    bl _printf
    brk #1

LMissingFrameInfo:
    adrp x0, LMissingFrameInfoMessage@PAGE
    add x0, x0, LMissingFrameInfoMessage@PAGEOFF
    bl _printf
    brk #1

// The original capture and default ERC constructors are both an inert RET.
LControllerConstructor:
    ret

// The shared diagnostic function takes the client as its first argument.
LDumpClientInfo:
    mov x0, x1
    mov w1, w2
    mov w2, w3
    b __Z25AppleVXE380DumpClientInfoPvjj

.section __TEXT,__const
.p2align 3
LCreateHistoryTag:
    .quad 0x0000000000777777

.section __TEXT,__cstring,cstring_literals
LCreateSnapshotReason:
    .asciz "INIT"
LMissingComplexityBufferMessage:
    .asciz "VXE380D ERROR: new IOSurfaceBufferMngr failed\n"
LDriverNotPoweredMessage:
    .asciz "VXE380D ERROR: CreateContext with driver not powered\n"
LMissingFrameInfoMessage:
    .asciz "VXE380D ERROR: FrameInfo == NULL\n"
LMissingClientMessage:
    .asciz "VXE380D ERROR: FindUserClientInfo CreateContext failed\n"
LCreateContextReason:
    .asciz "CREATE_CTXT"
LMissingDPBMessage:
    .asciz "VXE380D ERROR: CurrentClient->m_DPB == NULL\n"
LSoftwareRCBFramesMessage:
    .asciz "VXE380D ERROR: ui16BFrames = %d not supprted with SW rate controller yet...\n"
LMissingSoftwareRCMessage:
    .asciz "VXE380D ERROR: CurrentClient->SoftwareRC == NULL\n"
LComplexityMapName:
    .asciz "MBqpMap"
LMapComplexitySurfaceMessage:
    .asciz "VXE380D ERROR: CreateBufferFromCSID failed\n"
LMissingDefaultERCMessage:
    .asciz "VXE380 ERROR: CurrentClient->DefaultERC == NULL\n"
LDefaultERCInitMessage:
    .asciz "VXE380 ERROR: DefaultERC->init failed\n"
LMissingStreamingERCMessage:
    .asciz "VXE380 ERROR: CurrentClient->StreamingERC == NULL\n"
LStreamingERCInitMessage:
    .asciz "VXE380 ERROR: StreamingERC->init failed\n"
LMissingCaptureERCMessage:
    .asciz "VXE380 ERROR: CurrentClient->CaptureERC == NULL\n"
LCaptureERCInitMessage:
    .asciz "VXE380 ERROR: CaptureERC->init failed\n"
LUnsupportedERCUsageMessage:
    .asciz "VXE380 ERROR: CurrentClient->IMG_RCSettings.ui32RCUsage not supported (%d)\n"
LPreinitializeFailedMessage:
    .asciz "VXE380D ERROR: IMG_V_PreInitCreateContext failed\n"
LReferenceSurfaceName:
    .asciz "apsReconPictures"
LPrimaryReferenceMappingMessage:
    .asciz "VXE380 ERROR: FillMemoryInfoFromCSID failed RVRA_ORIG\n"
LReferenceSurfaceSizeMessage:
    .asciz "VXE380 ERROR: apsReconPictures[%d][%d].size (%d) < size should be allocated (%d)\n"
LPairedReferenceSurfaceName:
    .asciz "apsReconPictures2"
LSecondaryReferenceMappingMessage:
    .asciz "VXE380 ERROR: FillMemoryInfoFromCSID failed RVRA_FIRST\n"
LTooManyReferencesMessage:
    .asciz "VXE380 ERROR: TotalReferenceFrames >= H264VIDEOENCODER_MaxDpbSize\n"
LTooManyDPBReferencesMessage:
    .asciz "VXE380 ERROR: TotalReferenceFramesDPB >= H264VIDEOENCODER_MaxDpbSize\n"
LNoReferencesMessage:
    .asciz "VXE380 ERROR: TotalReferenceFrames < 1\n"
LNoDPBReferencesMessage:
    .asciz "VXE380 ERROR: TotalReferenceFramesDPB < 1\n"
LAllocateReferenceSurfaceMessage:
    .asciz "VXE380 ERROR: CreateAndFillMemoryInfo failed\n"
LInitializeContextMessage:
    .asciz "VXE380D ERROR: IMG_V_CreateContext failed\n"
LCreateDPBReferencesMessage:
    .asciz "VXE380D ERROR: CurrentClient->m_DPB->CreateReferenceFrames failed\n"
LPrepareSPSMessage:
    .asciz "VXE380D ERROR: IMG_V_H264_PrepareSequenceHeader failed\n"
LPreparePPSMessage:
    .asciz "VXE380D ERROR: IMG_V_H264_PrepareVideoPictureHeader failed\n"
LMissingIDRSliceMessage:
    .asciz "VXE380 ERROR: psIdrSliceParams = NULL\n"
LFirmwareHandshakeMessage:
    .asciz "VXE380D ERROR: TAL_Poll failed\n"
LMissingCodedSurfaceMessage:
    .asciz "VXE380D ERROR: CurrentClient->EncContext.psVideo.apsCoded[%d].IOSurfaceBuffer == NULL\n"
