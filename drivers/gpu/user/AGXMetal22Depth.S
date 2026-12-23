// 17H35 A8 format 250, expressed in the 16H88 G3 user driver's ABI.
// These leaf routines run inside AGXMetalA7. All data references are PC-relative.
.text
.p2align 3
.globl _AGXD16Format
_AGXD16Format:
    adr x0, Lrecord
    ret

// 17H35 0x1b6b04160 / 0x1b6b04298. The G3 encoder already builds the
// load/store control in x10. Select the 16-bit ZLS load and store formats.
.globl _AGXD16ZLS
_AGXD16ZLS:
    ldr x11, [x19, #0x278]
    cbz x11, LzlsDone
    ldr x11, [x11, #0x20]
    cmp x11, #250
    b.ne LzlsDone
    movk w10, #0x502, lsl #16
LzlsDone:
    ldrsw x11, [x19, #0x2b0]
    ret

// 17H35 0x1b6b04964. w8 holds the G3 command word being assembled.
.globl _AGXD16Attachment
_AGXD16Attachment:
    ldr x9, [x19, #0x278]
    ldr x9, [x9, #0x20]
    cmp x9, #250
    mov w9, #0x32
    b.ne LattachmentDone
    mov w9, #0x27
LattachmentDone:
    ret

// 17H35 0x1b6b05224. Copy the depth aspect as R16Unorm or R32Float.
// The following donor CSEL uses the stencil/depth comparison in NZCV.
.globl _AGXD16Aspect
_AGXD16Aspect:
    ldr x9, [x3, #0x20]
    cmp x9, #250
    mov w9, #55
    b.ne LaspectDone
    mov w9, #20
LaspectDone:
    cmp w2, #0
    ret

// G3 stores depth in 32x32 tiles. Its compact MSAA depth copy returns zero
// on the port. Select the donor's directly addressable tile layout for a
// small Depth16 multisample target. Metal keeps the public usage and logical
// dimensions in MTLIOAccelTexture, independently of this G3 layout object.
.globl _AGXD16TileLayout
_AGXD16TileLayout:
    stp w23, w21, [x19, #0x80]
    cmp w23, #31
    ccmp w21, #31, #0, hi
    b.hi LlayoutDone
    ldp x1, x2, [x19, #0x18]
    cmp x2, #250
    ccmp x1, #4, #0, eq                // MTLTextureType2DMultisample
    b.ne LlayoutDone
    ldr x1, [x19, #0x28]
    cbz x1, Ldirect
    tbz x1, #2, LlayoutDone             // MTLTextureUsageRenderTarget
Ldirect:
    bic x1, x1, #1
    orr x1, x1, #4
    str x1, [x19, #0x28]
LlayoutDone:
    ret

// The sampler must use the physical extents of the same direct ZLS layout.
// Each size field encodes extent - 1. The shader size query continues to
// use the logical texture dimensions. Preserve the format and sample count.
.globl _AGXD16TileSampler
_AGXD16TileSampler:
    ldp x9, x10, [x8, #0x18]
    cmp x10, #250
    ccmp x9, #4, #0, eq
    b.ne LsamplerDone
    ldp w9, w10, [x8, #0x80]
    cmp w9, #31
    ccmp w10, #31, #0, hi
    b.hi LsamplerDone
    ldr x9, [x8, #0x28]
    tbz x9, #2, LsamplerDone
    ldr x9, [x8, #0x158]
    orr x9, x9, #(31 << 34)
    orr x9, x9, #(31 << 48)
    str x9, [x8, #0x158]
LsamplerDone:
    add x8, x8, #0x158
    ret

.p2align 3
Lrecord:
    // 17H35 0x1b6badba8 and G3 Depth32Float/R16Unorm at
    // 0x1a1604378/0x1a1604480. G3 uses its own two capability words.
    .long 0x48000000, 0, 0, 0, 0, 0, 1, 1
    .long 7, 0, 49, 107, 0x205, 0, 4, 0xa00, 0x688, 0, 0, 1, 0, 2
.globl _AGXD16Swizzles
_AGXD16Swizzles:
    // Depth/stencil view indices for pixel formats 250 through 261.
    .quad 23, 0, 23, 23, 0, 0, 0, 0, 0, 0, 23, 23
