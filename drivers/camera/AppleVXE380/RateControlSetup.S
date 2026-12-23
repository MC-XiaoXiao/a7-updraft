/* AppleVXE380 445.6.0 / N51 16H88 rate-control setup routines.
 * The instruction bodies preserve the donor register and record layout.
 * Branches, jump-table offsets and read-only data use local symbols.
 * printf and stack protection bind to the 17H35 kernel ABI.
 */

.section __TEXT,__text,regular,pure_instructions
.p2align 2

// 0xfffffff0086ff9f4
// Default FWSetUp receives control, video parameters, future-frame settings, frame, two picture
// commands and the override count in x0–x6.
.globl __Z22VXE380EncodeDefaultERCPvS_S_S_P23VXE380PictureManagementS1_Pj
__Z22VXE380EncodeDefaultERCPvS_S_S_P23VXE380PictureManagementS1_Pj:
    sub sp, sp, #0xf0
    stp d13, d12, [sp, #0x60]
    stp d11, d10, [sp, #0x70]
    stp d9, d8, [sp, #0x80]
    stp x28, x27, [sp, #0x90]
    stp x26, x25, [sp, #0xa0]
    stp x24, x23, [sp, #0xb0]
    stp x22, x21, [sp, #0xc0]
    stp x20, x19, [sp, #0xd0]
    stp x29, x30, [sp, #0xe0]
    add x29, sp, #0xe0
    str wzr, [x6]
    cbz x3, LercDefaultSetup_05c
    mov x19, x4
    cbz x4, LercDefaultSetup_068
    mov x20, x3
    ldr w21, [x3, #0x10]
    cmp w21, #2
    b.lo LercDefaultSetup_0a8
    str x21, [sp]
    adrp x0, LercLogDefaultInvalidPass@PAGE
    add x0, x0, LercLogDefaultInvalidPass@PAGEOFF
    b LercDefaultSetup_070
LercDefaultSetup_05c:
    adrp x0, LercLogDefaultNullFrame@PAGE
    add x0, x0, LercLogDefaultNullFrame@PAGEOFF
    b LercDefaultSetup_070
LercDefaultSetup_068:
    adrp x0, LercLogDefaultNullPictureCommand@PAGE
    add x0, x0, LercLogDefaultNullPictureCommand@PAGEOFF
LercDefaultSetup_070:
    bl _printf
    mov w24, #0x65
LercDefaultSetup_078:
    mov x0, x24
    ldp x29, x30, [sp, #0xe0]
    ldp x20, x19, [sp, #0xd0]
    ldp x22, x21, [sp, #0xc0]
    ldp x24, x23, [sp, #0xb0]
    ldp x26, x25, [sp, #0xa0]
    ldp x28, x27, [sp, #0x90]
    ldp d9, d8, [sp, #0x80]
    ldp d11, d10, [sp, #0x70]
    ldp d13, d12, [sp, #0x60]
    add sp, sp, #0xf0
    ret
LercDefaultSetup_0a8:
    mov x25, x5
    mov x24, x2
    mov x27, x1
    mov x22, x0
    ldr w26, [x20, #0x18]
    and x23, x26, #0x1ff
    orr w8, wzr, #0x78
    madd x28, x23, x8, x0
    ldr w8, [x28, #0x6c0]
    cmp w8, #3
    ccmp w8, #0, #4, ne
    b.ne LercDefaultSetup_19c
    ldr w9, [x20, #0xda4]
    sub w10, w9, #5
    cmp w8, w9
    ccmp w10, #4, #0, ne
    b.lo LercDefaultSetup_104
LercDefaultSetup_0ec:
    stp x8, x9, [sp, #0x10]
    orr w8, wzr, #0x200
    stp x26, x8, [sp]
    adrp x0, LercLogDefaultFrameTypeMismatch@PAGE
    add x0, x0, LercLogDefaultFrameTypeMismatch@PAGEOFF
    bl _printf
LercDefaultSetup_104:
    ldrb w8, [x22, #0xa8]
    cbz w8, LercDefaultSetup_158
    ldrb w8, [x24, #0x88]
    cbz w8, LercDefaultSetup_13c
    ldr d0, [x20, #0x418]
    fcmp d0, #0.0
    b.eq LercDefaultSetup_13c
    ldr w8, [x20, #0xda4]
    cmp w8, #3
    cset w9, eq
    cmp w8, #8
    cset w8, eq
    orr w9, w9, w8
    b LercDefaultSetup_140
LercDefaultSetup_13c:
    mov w9, #0
LercDefaultSetup_140:
    ldrb w8, [x24, #0x89]
    cbz w8, LercDefaultSetup_1ac
    ldr w8, [x20, #0x18]
    cmp w8, #0
    cset w10, eq
    b LercDefaultSetup_1b0
LercDefaultSetup_158:
    adrp x8, LercFixedQuantizerPictureCommand@PAGE
    ldr d0, [x8, LercFixedQuantizerPictureCommand@PAGEOFF]
    str d0, [x19]
    orr w8, wzr, #7
    str w8, [x25]
    ldr w8, [x22, #0x28]
    str w8, [x25, #8]
    ldr w8, [x20, #0xda4]
    cmp w8, #3
    b.hi LercDefaultSetup_504
LercDefaultFixedQuantizerBase:
    adrp x9, LercDefaultFixedQuantizerCases@PAGE
    add x9, x9, LercDefaultFixedQuantizerCases@PAGEOFF
    ldrsw x8, [x9, x8, lsl #2]
    adr x9, LercDefaultFixedQuantizerBase
    add x8, x8, x9
    br x8
LercDefaultSetup_194:
    add x8, x22, #0x9c
    b LercDefaultSetup_518
LercDefaultSetup_19c:
    ldr w9, [x20, #0xda4]
    cmp w8, w9
    b.ne LercDefaultSetup_0ec
    b LercDefaultSetup_104
LercDefaultSetup_1ac:
    mov w10, #0
LercDefaultSetup_1b0:
    mov w8, #0xf708
    orr w11, w9, w10
    cmp w11, #1
    b.ne LercDefaultSetup_208
    cmp w9, #0
    mov w9, #0x17
    orr w11, wzr, #0x20
    csel w9, w11, w9, ne
    add w11, w9, #5
    cmp w10, #0
    csel w9, w11, w9, ne
    sub w10, w9, #7
    sub w11, w9, #0x106
    mov w12, #0x8081
    movk w12, #0x8080, lsl #16
    umull x11, w11, w12
    lsr x11, x11, #0x27
    add w11, w9, w11
    cmp w10, #0xff
    csinc w9, w9, w11, lo
    add w9, w9, #1
    b LercDefaultSetup_20c
LercDefaultSetup_208:
    mov w9, #0
LercDefaultSetup_20c:
    str w9, [x22, #0x168]
    strb wzr, [x22, #0x288]
    str xzr, [x22, #0x298]
    ldrb w9, [x20, #0x49c]
    cbz w9, LercDefaultSetup_228
    ldrb w9, [x20, #0xc]
    cbz w9, LercDefaultSetup_4bc
LercDefaultSetup_228:
    stp x25, x28, [sp, #0x40]
    add x28, x22, x8
    ldr w8, [x20, #0xda4]
    sub w8, w8, #7
    cmp w8, #2
    cset w8, lo
    adrp x9, LercDefaultFirstIntraComplexity@PAGE
    add x9, x9, LercDefaultFirstIntraComplexity@PAGEOFF
    ldr d0, [x9, w8, uxtw #3]
    str d0, [x22, #0x2b8]
    mov x8, #0x4035000000000000
    str x8, [x22, #0x2c0]
    ldr w24, [x22, #0xe4]
    ldr s1, [x22, #0x28]
    ucvtf d1, d1
    ldr s2, [x22, #0xfc]
    ucvtf d2, d2
    fdiv d3, d1, d2
    fcmp d3, d0
    b.pl LercDefaultSetup_2a8
    fmov d3, #21.00000000
    fmul d1, d1, d3
    fdiv d1, d1, d2
    fmul d2, d0, d3
    fsub d1, d2, d1
    fmov d2, #0.50000000
    fmul d2, d0, d2
    fadd d1, d2, d1
    fdiv d0, d1, d0
    fcvtzu w8, d0
    cmp w24, w8
    csel w24, w24, w8, hi
LercDefaultSetup_2a8:
    mov x0, x24
    bl LercScaleForQuantizer
    str d0, [x22, #0x2c8]
    mov x0, x24
    bl LercScaleForQuantizer
    str d0, [x22, #0x2d0]
    stp x26, x21, [sp, #0x50]
    cbz w21, LercDefaultSetup_4ac
    stp x23, x27, [sp, #0x30]
    sub w27, w21, #1
    mov w8, #0xfd98
    add x8, x22, x8
    add x21, x8, w27, uxtw #3
    ldr d0, [x21, #0x17c0]
    add x8, x8, w27, uxtw #2
    ldr s1, [x8, #0x17d0]
    ucvtf d1, d1
    fdiv d8, d0, d1
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    mov x24, x0
    ldr d0, [x21, #0x17e8]
    bl LercQuantizerForScale
    mov x25, x0
    ldr x8, [x22, #0x2c8]
    add x9, x22, #0x2d8
    str x9, [sp, #0x28]
    str x8, [x22, #0x2d8]
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    mov x26, x0
    ldr d0, [x21, #0x17e8]
    bl LercQuantizerForScale
    cmp w26, w0
    ldr x26, [sp, #0x50]
    b.le LercDefaultSetup_400
    sub w25, w24, w25
    cmp w25, #3
    b.lo LercDefaultSetup_398
    ldr x9, [sp, #0x28]
    ldr d1, [x9]
    adrp x8, LercConstant_7179140@PAGE
    ldr d0, [x8, LercConstant_7179140@PAGEOFF]
    fmul d1, d1, d0
    str d1, [x9]
    cmp w25, #6
    b.lo LercDefaultSetup_398
    fmul d1, d1, d0
    ldr x8, [sp, #0x28]
    str d1, [x8]
    cmp w25, #8
    b.lo LercDefaultSetup_398
    fmul d1, d1, d0
    ldr x8, [sp, #0x28]
    str d1, [x8]
    cmp w25, #0xa
    b.lo LercDefaultSetup_398
    fmul d0, d1, d0
    ldr x8, [sp, #0x28]
    str d0, [x8]
LercDefaultSetup_398:
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    mov x24, x0
    add x8, x22, x27, lsl #3
    mov w9, #0x1570
    movk w9, #1, lsl #16
    add x23, x8, x9
    ldr d0, [x23]
    bl LercQuantizerForScale
    cmp w24, w0
    b.ge LercDefaultSetup_400
    ldr d0, [x23]
    bl LercQuantizerForScale
    mov x24, x0
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    sub w8, w24, w0
    cmp w25, #9
    ccmp w8, #8, #0, ls
    b.lo LercDefaultSetup_400
    ldr x9, [sp, #0x28]
    ldr d0, [x9]
    adrp x8, LercConstant_7179140@PAGE
    ldr d1, [x8, LercConstant_7179140@PAGEOFF]
    fmul d0, d0, d1
    str d0, [x9]
LercDefaultSetup_400:
    ldr x9, [x22, #0x2d8]
    str x9, [x22, #0x2e0]
    cbnz w26, LercDefaultSetup_bac
    mov w10, #0x17e8
    mov w8, #0xfd98
    add x12, x22, x8
    add x13, x12, x27, lsl #3
    mov w8, #0x17f8
    add x11, x13, x8
    ldr d0, [x13, #0x17f8]
    mov w8, #0x1808
    add x8, x13, x8
    ldr d1, [x13, #0x1808]
    fdiv d0, d0, d1
    adrp x13, LercConstant_7042f70@PAGE
    ldr d1, [x13, LercConstant_7042f70@PAGEOFF]
    fmul d2, d0, d1
    mov w13, #0xfd68
    str d2, [x22, x13]
    add x12, x12, x27, lsl #2
    ldr w14, [x12, #0x10]
    cmp w14, #2
    b.lo LercDefaultSetup_644
    add x13, x22, x27, lsl #3
    mov w12, #0xfdb0
    add x12, x13, x12
    mov w15, #0xfdc0
    add x13, x13, x15
    lsr w15, w14, #1
    cbz w15, LercDefaultSetup_590
    mov x0, #0
    mov w14, #0
    mov w16, #0xfdd0
    add x17, x22, x16
LercDefaultSetup_488:
    add x16, x0, #1
    cmp w16, #0x5dc
    b.hi LercDefaultSetup_594
    ldr w0, [x17, x0, lsl #2]
    add w14, w0, w14
    mov x0, x16
    cmp w14, w15
    b.lo LercDefaultSetup_488
    b LercDefaultSetup_594
LercDefaultSetup_4ac:
    fmov d8, xzr
    fmov d9, xzr
    fmov d10, xzr
    b LercDefaultSetup_ce4
LercDefaultSetup_4bc:
    ldr w9, [x20, #0x4a0]
    cmp w9, #1
    b.lt LercDefaultSetup_228
    ldr w10, [x22, #0x28]
    cmp w9, w10
    b.eq LercDefaultSetup_228
    orr w11, wzr, #1
    strb w11, [x22, #0x288]
    cset w11, hi
    strb w11, [x22, #0x289]
    ldr w11, [x20, #0x390]
    cbz w11, LercDefaultSetup_6a8
    ldr x12, [x20, #0x380]
    ldr x13, [x22, #0x198]
    sub x12, x12, x13
    scvtf d0, x12
    scvtf d1, w11
    b LercDefaultSetup_6bc
LercDefaultSetup_504:
    add x8, x22, #0x98
    b LercDefaultSetup_518
LercDefaultSetup_50c:
    add x8, x22, #0xa0
    b LercDefaultSetup_518
LercDefaultSetup_514:
    add x8, x22, #0xa4
LercDefaultSetup_518:
    ldr w9, [x8]
    ubfiz w9, w9, #0x10, #8
    str w9, [x19, #0xc]
    ldr w24, [x8]
    ldrb w8, [x22, #0x50]
    cbz w8, LercDefaultSetup_078
    ldr w8, [x20, #0xda4]
    lsl w8, w8, #0x18
    ldr w10, [x27, #0xc8]
    bfi w8, w10, #8, #8
    ldrb w10, [x27, #0xc4]
    orr w8, w8, w10
    orr w8, w8, w9
    str w8, [x19, #0xc]
    ldr w8, [x27, #0xdc]
    ubfiz w8, w8, #0x18, #6
    ldp w10, w9, [x27, #0xd0]
    bfi w8, w9, #0x10, #4
    ldr w9, [x27, #0xcc]
    bfi w8, w10, #8, #6
    bfxil w8, w9, #0, #4
    str w8, [x19, #0x10]
    ldr w8, [x27, #0xc0]
    ldr w9, [x27, #0xe0]
    and w9, w9, #3
    bfi w9, w8, #8, #8
    str w9, [x19, #0x14]
    ldrb w8, [x27, #0xbc]
    str w8, [x19, #0x18]
    b LercDefaultSetup_078
LercDefaultSetup_590:
    mov w16, #0
LercDefaultSetup_594:
    lsl w14, w16, #1
    ucvtf d0, w14
    mov w17, #0xfd70
    str d0, [x22, x17]
    mov v3.16b, v0.16b
    cmp w16, #0x5dc
    b.hi LercDefaultSetup_60c
    add w15, w15, w15, lsl #2
    lsl w17, w15, #2
    mov v3.16b, v0.16b
    cmp w17, #0x64
    b.lo LercDefaultSetup_60c
    mov w15, #0
    mov w0, #0x851f
    movk w0, #0x51eb, lsl #16
    umull x17, w17, w0
    lsr x17, x17, #0x25
    mov w0, #0xfdd0
    add x0, x22, x0
    mov w16, w16
LercDefaultSetup_5e4:
    add x1, x16, #1
    add w14, w14, #2
    cmp w1, #0x5dc
    b.hi LercDefaultSetup_608
    ldr w16, [x0, x16, lsl #2]
    add w15, w16, w15
    mov x16, x1
    cmp w15, w17
    b.lo LercDefaultSetup_5e4
LercDefaultSetup_608:
    ucvtf d3, w14
LercDefaultSetup_60c:
    mov w14, #0xfd78
    str d3, [x22, x14]
    mov w14, #0xfd80
    str d0, [x22, x14]
    ldr d0, [x12]
    ldr d3, [x13]
    fsub d0, d0, d3
    mov w13, #0xfd88
    str d0, [x22, x13]
    ldr d3, [x12]
    fdiv d0, d0, d3
    fmul d0, d0, d1
    mov w12, #0xfd90
    str d0, [x22, x12]
LercDefaultSetup_644:
    add x21, x21, x10
    fmov d0, x9
    ldr d3, [x11]
    adrp x9, LercConstant_7179148@PAGE
    ldr d4, [x9, LercConstant_7179148@PAGEOFF]
    fcmp d2, d4
    b.mi LercDefaultSetup_778
    adrp x9, LercConstant_7179150@PAGE
    ldr d4, [x9, LercConstant_7179150@PAGEOFF]
    fcmp d2, d4
    b.pl LercDefaultSetup_678
    fdiv d2, d3, d1
    b LercDefaultSetup_774
LercDefaultSetup_678:
    adrp x9, LercConstant_7179158@PAGE
    ldr d4, [x9, LercConstant_7179158@PAGEOFF]
    fcmp d2, d4
    b.pl LercDefaultSetup_690
    fadd d2, d3, d3
    b LercDefaultSetup_770
LercDefaultSetup_690:
    adrp x9, LercConstant_7179160@PAGE
    ldr d4, [x9, LercConstant_7179160@PAGEOFF]
    fcmp d2, d4
    b.pl LercDefaultSetup_748
    fmov d2, #3.00000000
    b LercDefaultSetup_76c
LercDefaultSetup_6a8:
    ldr x11, [x22, #0x190]
    sub x11, x26, x11
    scvtf d0, x11
    ldr s1, [x22, #0x34]
    ucvtf d1, d1
LercDefaultSetup_6bc:
    fdiv d0, d0, d1
    ucvtf d1, w10
    fmul d0, d0, d1
    str d0, [x22, #0x298]
    str w9, [x22, #0x28]
    orr w10, wzr, #0x78
    madd x11, x23, x10, x22
    add x10, x11, #0x688
    ldr x11, [x11, #0x688]
    str x11, [x22, #0x290]
    ldr d1, [x22, #0x1e0]
    fmov d0, xzr
    fcmp d1, #0.0
    b.le LercDefaultSetup_6fc
    ucvtf d0, w9
    fdiv d0, d0, d1
LercDefaultSetup_6fc:
    mov x9, #0
    str d0, [x10]
    add x10, x22, x21, lsl #3
    mov w11, #0x1590
    movk w11, #1, lsl #16
    str xzr, [x10, x11]
    str xzr, [x22, #0x210]
    adrp x10, LercConstant_7043190@PAGE
    ldr q0, [x10, LercConstant_7043190@PAGEOFF]
    str q0, [x22, #0x220]
    str xzr, [x22, #0x238]
    add x10, x22, #0x680
LercDefaultSetup_72c:
    str wzr, [x10, x9]
    add x9, x9, #0x78
    cmp x9, #0xf, lsl #12
    b.ne LercDefaultSetup_72c
    ldr x9, [x22, #0x2a0]
    str x9, [x22, #0x198]
    b LercDefaultSetup_228
LercDefaultSetup_748:
    adrp x9, LercConstant_7179168@PAGE
    ldr d4, [x9, LercConstant_7179168@PAGEOFF]
    fcmp d2, d4
    b.mi LercDefaultSetup_760
    fcmp d2, d1
    b.pl LercDefaultSetup_768
LercDefaultSetup_760:
    fmov d2, #4.00000000
    b LercDefaultSetup_76c
LercDefaultSetup_768:
    fmov d2, #5.00000000
LercDefaultSetup_76c:
    fmul d2, d3, d2
LercDefaultSetup_770:
    fdiv d2, d2, d1
LercDefaultSetup_774:
    fadd d3, d3, d2
LercDefaultSetup_778:
    ldr d2, [x8]
    fcmp d3, d2
    b.le LercDefaultSetup_a00
    fsub d3, d3, d2
    fmul d1, d3, d1
    fdiv d1, d1, d2
    str d1, [x28, #0x2f8]
    bl LercQuantizerForScale
    mov x24, x0
    ldr d0, [x21]
    bl LercQuantizerForScale
    cmp w24, w0
    ldr x8, [sp, #0x28]
    csel x8, x8, x21, gt
    ldr d0, [x8]
    bl LercQuantizerForScale
    mov x24, x0
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    mov x9, #0
    sub w8, w0, w24
    cmp w8, #1
    csinc w8, w8, wzr, gt
    mul w10, w8, w8
    scvtf d0, w10
    mov w10, #0xfa08
    add x10, x22, x10
    fmov d1, #1.25000000
    fmov d9, #1.00000000
    adrp x11, LercConstant_701eaa8@PAGE
    ldr d10, [x11, LercConstant_701eaa8@PAGEOFF]
LercDefaultSetup_7f4:
    mul w11, w9, w9
    scvtf d2, w11
    fmul d3, d2, d1
    fdiv d3, d3, d0
    fdiv d2, d2, d0
    fsub d2, d9, d2
    fmul d2, d2, d10
    fadd d2, d3, d2
    str d2, [x10, x9, lsl #3]
    add x11, x9, #1
    cmp x9, x8
    mov x9, x11
    b.lo LercDefaultSetup_7f4
    cmp w8, #0x33
    b.hi LercDefaultSetup_850
    mov w9, #0xfa08
    add x9, x22, x9
    add x10, x9, x8, lsl #3
LercDefaultSetup_83c:
    ldr x11, [x10]
    str x11, [x9, x8, lsl #3]
    add x8, x8, #1
    cmp x8, #0x34
    b.lo LercDefaultSetup_83c
LercDefaultSetup_850:
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    cmp w0, #1
    b.lt LercDefaultSetup_8ac
    mov x21, #0
    mov x24, #0
    mov w8, #0xfba8
    add x25, x22, x8
    mov w26, #0xfa08
LercDefaultSetup_874:
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    add x8, x21, w0, sxtw
    add x8, x22, x8, lsl #3
    ldr d0, [x8, x26]
    ldr d1, [x28, #0x2f8]
    fmul d0, d0, d1
    str d0, [x25, x24, lsl #3]
    add x24, x24, #1
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    sub x21, x21, #1
    cmp x24, w0, sxtw
    b.lt LercDefaultSetup_874
LercDefaultSetup_8ac:
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    mov x24, x0
    add x8, x22, x27, lsl #3
    mov w9, #0x1570
    movk w9, #1, lsl #16
    ldr d0, [x8, x9]
    bl LercQuantizerForScale
    mov x8, #0
    add w10, w0, #2
    cmp w10, #0x33
    mov w9, #0x33
    str w10, [sp, #0x28]
    csel w26, w10, w9, lt
    sub w9, w26, w24
    cmp w9, #1
    csinc w21, w9, wzr, gt
    mul w9, w21, w21
    scvtf d0, w9
    adrp x9, LercConstant_701eaa0@PAGE
    ldr d1, [x9, LercConstant_701eaa0@PAGEOFF]
    mov w9, #0xfa08
    add x9, x22, x9
LercDefaultSetup_908:
    mul w10, w8, w8
    scvtf d2, w10
    fmul d3, d2, d10
    fdiv d3, d3, d0
    fdiv d2, d2, d0
    fsub d2, d9, d2
    fmul d2, d2, d1
    fadd d2, d3, d2
    str d2, [x9, x8, lsl #3]
    add x10, x8, #1
    cmp x8, x21
    mov x8, x10
    b.lo LercDefaultSetup_908
    cmp w21, #0x33
    b.hi LercDefaultSetup_968
    mov w8, #0xfa08
    add x8, x22, x8
    add x9, x8, x21, lsl #3
    mov x10, x21
LercDefaultSetup_954:
    ldr x11, [x9]
    str x11, [x8, x10, lsl #3]
    add x10, x10, #1
    cmp x10, #0x34
    b.lo LercDefaultSetup_954
LercDefaultSetup_968:
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    cmp w0, w26
    b.gt LercDefaultSetup_9c4
    sxtw x24, w0
    sxtw x26, w26
    sub w27, w21, w0
    mov w8, #0xfba8
    add x25, x22, x8
    mov w23, #0xfa08
LercDefaultSetup_990:
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    add w8, w0, w27
    add x8, x22, w8, sxtw #3
    ldr d0, [x8, x23]
    ldr d1, [x28, #0x2f8]
    fmul d0, d0, d1
    str d0, [x25, x24, lsl #3]
    add x8, x24, #1
    sub w27, w27, #1
    cmp x24, x26
    mov x24, x8
    b.lt LercDefaultSetup_990
LercDefaultSetup_9c4:
    ldr w8, [sp, #0x28]
    cmp w8, #0x33
    ldr x26, [sp, #0x50]
    b.ge LercDefaultSetup_b64
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    add w8, w0, w21
    cmp w8, #0x32
    b.gt LercDefaultSetup_b38
    mov v0.16b, v8.16b
    bl LercQuantizerForScale
    add w8, w0, w21
    cmp w8, #0x33
    b.le LercDefaultSetup_b3c
    b LercDefaultSetup_b64
LercDefaultSetup_a00:
    fsub d2, d2, d3
    fmul d1, d2, d1
    fdiv d1, d1, d3
    str d1, [x28, #0x2f8]
    bl LercQuantizerForScale
    mov x24, x0
    ldr d0, [x21]
    bl LercQuantizerForScale
    cmp w24, w0
    ldr x8, [sp, #0x28]
    csel x8, x8, x21, gt
    ldr d0, [x8]
    bl LercQuantizerForScale
    mov x24, x0
    add x8, x22, x27, lsl #3
    mov w9, #0x1570
    movk w9, #1, lsl #16
    ldr d0, [x8, x9]
    bl LercQuantizerForScale
    mov x9, #0
    sub w8, w0, w24
    cmp w8, #1
    csinc w8, w8, wzr, gt
    mul w10, w8, w8
    scvtf d0, w10
    mov w10, #0xfa08
    add x10, x22, x10
    fmov d1, #1.00000000
    fmov d2, #0.75000000
LercDefaultSetup_a74:
    mul w11, w9, w9
    scvtf d3, w11
    fdiv d3, d3, d0
    fsub d4, d1, d3
    fmul d4, d4, d2
    fadd d3, d3, d4
    str d3, [x10, x9, lsl #3]
    add x11, x9, #1
    cmp x9, x8
    mov x9, x11
    b.lo LercDefaultSetup_a74
    cmp w8, #0x33
    b.hi LercDefaultSetup_ac8
    mov w9, #0xfa08
    add x9, x22, x9
    add x10, x9, x8, lsl #3
LercDefaultSetup_ab4:
    ldr x11, [x10]
    str x11, [x9, x8, lsl #3]
    add x8, x8, #1
    cmp x8, #0x34
    b.lo LercDefaultSetup_ab4
LercDefaultSetup_ac8:
    cmp w24, #0
    b.le LercDefaultSetup_b00
    mov w8, #0xfa08
    ldr d0, [x22, x8]
    mov w8, w24
    mov w9, #0xfba8
    add x9, x22, x9
LercDefaultSetup_ae4:
    ldr d1, [x28, #0x2f8]
    fnmul d1, d0, d1
    str d1, [x9], #8
    subs x8, x8, #1
    b.ne LercDefaultSetup_ae4
    cmp w24, #0x33
    b.gt LercDefaultSetup_bac
LercDefaultSetup_b00:
    sxtw x8, w24
    mov w9, #0xfba8
    add x9, x22, x9
    mov w10, #0x34
    sub x10, x10, w24, sxtw
LercDefaultSetup_b14:
    sub x11, x9, #0x1a0
    ldr d0, [x11]
    ldr d1, [x28, #0x2f8]
    fnmul d0, d0, d1
    str d0, [x9, x8, lsl #3]
    add x9, x9, #8
    subs x10, x10, #1
    b.ne LercDefaultSetup_b14
    b LercDefaultSetup_bac
LercDefaultSetup_b38:
    mov w8, #0x33
LercDefaultSetup_b3c:
    sxtw x8, w8
    mov w9, #0xfba8
    add x9, x22, x9
LercDefaultSetup_b48:
    ldr d0, [x28, #0x300]
    ldr d1, [x28, #0x2f8]
    fmul d0, d0, d1
    str d0, [x9, x8, lsl #3]
    add x8, x8, #1
    cmp x8, #0x34
    b.ne LercDefaultSetup_b48
LercDefaultSetup_b64:
    mov w8, #0xfba8
    add x8, x22, x8
    mov w9, #0x34
    mov x10, #0xc00000000000
    movk x10, #0x4058, lsl #48
    dup v0.2d, x10
LercDefaultSetup_b7c:
    ldr q1, [x8]
    fcmgt v1.2d, v1.2d, v0.2d
    xtn v1.2s, v1.2d
    fmov w11, s1
    tbz w11, #0, LercDefaultSetup_b94
    str x10, [x8]
LercDefaultSetup_b94:
    mov w11, v1.s[1]
    tbz w11, #0, LercDefaultSetup_ba0
    str x10, [x8, #8]
LercDefaultSetup_ba0:
    add x8, x8, #0x10
    subs x9, x9, #2
    b.ne LercDefaultSetup_b7c
LercDefaultSetup_bac:
    add x24, x20, #0xce0
    mov w1, #0x12
    orr w2, wzr, #3
    orr w3, wzr, #8
    mov w4, #0
    mov x0, x24
    bl LercVariance
    fcvt s0, d0
    bl LercSquareRoot
    fcvt d9, s0
    orr w21, wzr, #1
    orr w25, wzr, #4
    mov v10.16b, v9.16b
    ldr x27, [sp, #0x38]
LercDefaultSetup_be4:
    mov w1, #0x12
    orr w3, wzr, #8
    mov x2, x25
    mov w4, #0
    mov x0, x24
    bl LercVariance
    fcvt s0, d0
    bl LercSquareRoot
    fcmp s0, #0.0
    b.eq LercDefaultSetup_c18
    fcvt d0, s0
    fadd d10, d10, d0
    add w21, w21, #1
LercDefaultSetup_c18:
    add w25, w25, #1
    cmp w25, #7
    b.ne LercDefaultSetup_be4
    ucvtf d0, w21
    fdiv d10, d10, d0
    ldrb w8, [x22, #0x74]
    cbz w8, LercDefaultSetup_c38
    str d10, [x20, #0x7d8]
LercDefaultSetup_c38:
    orr w21, wzr, #1
    orr w25, wzr, #4
    ldr x23, [sp, #0x30]
LercDefaultSetup_c44:
    mov w1, #0x12
    orr w3, wzr, #8
    mov x2, x25
    mov w4, #0
    mov x0, x24
    bl LercVariance
    fcvt s0, d0
    bl LercSquareRoot
    fcmp s0, #0.0
    b.eq LercDefaultSetup_c78
    fcvt d0, s0
    fadd d9, d9, d0
    add w21, w21, #1
LercDefaultSetup_c78:
    add w25, w25, #1
    cmp w25, #0xb
    b.ne LercDefaultSetup_c44
    ucvtf d0, w21
    fdiv d9, d9, d0
    ldrb w8, [x22, #0x74]
    cbz w8, LercDefaultSetup_ccc
    str d9, [x20, #0x7e0]
    fcmp d10, d9
    fcsel d0, d9, d10, gt
    fcsel d1, d10, d9, gt
    cmp w26, #0
    fcsel d10, d1, d0, eq
    str d10, [x20, #0x7d0]
    ldr x8, [x22, #0x208]
    str x8, [x20, #0x7f8]
    ldr q0, [x20, #0xc00]
    str q0, [x20, #0x800]
    ldr x8, [x20, #0xc10]
    str x8, [x20, #0x810]
    b LercDefaultSetup_ce0
LercDefaultSetup_ccc:
    fcmp d10, d9
    fcsel d0, d9, d10, gt
    fcsel d1, d10, d9, gt
    cmp w26, #0
    fcsel d10, d1, d0, eq
LercDefaultSetup_ce0:
    ldr x21, [sp, #0x58]
LercDefaultSetup_ce4:
    ldr x8, [sp, #0x48]
    add x25, x8, #0x678
    cbz w26, LercDefaultSetup_e88
    ldr w8, [x22, #0x2c]
    cbz w8, LercDefaultSetup_d80
    ldr w8, [x20, #0xda4]
    cmp w8, #2
    b.ne LercDefaultSetup_d80
    ldr w9, [x22, #0x154]
    fmov d7, xzr
    cbz w9, LercDefaultSetup_1a30
    orr w8, wzr, #1
    orr w11, wzr, #0x78
    ldr x28, [sp, #0x40]
LercDefaultSetup_d1c:
    add w10, w26, w8
    and w10, w10, #0x1ff
    umaddl x12, w10, w11, x22
    ldr w12, [x12, #0x6c0]
    cmp w12, #2
    b.ne LercDefaultSetup_1aa4
    add w12, w8, #1
    cmp w8, w9
    mov x8, x12
    b.lo LercDefaultSetup_d1c
    sub w8, w12, #1
    scvtf d3, w8
    orr w8, wzr, #0x78
    umaddl x8, w10, w8, x22
    ldr d6, [x8, #0x678]
    ldr d0, [x8, #0x6d0]
    ldr d2, [x8, #0x6d8]
    ldr d1, [x8, #0x6e0]
    ldr w8, [x8, #0x6e8]
    cbnz w9, LercDefaultSetup_1ac4
    fmov d16, xzr
    fmov d17, xzr
    fmov d4, xzr
    fmov d5, xzr
    b LercDefaultSetup_1b18
LercDefaultSetup_d80:
    ldrb w8, [x22, #0x52]
    cbz w8, LercDefaultSetup_d98
    ldr w8, [x20, #0xda4]
    sub w8, w8, #7
    cmp w8, #2
    b.lo LercDefaultSetup_e4c
LercDefaultSetup_d98:
    ldr w8, [x22, #0x550]
    sub w0, w8, #1
    add x1, x22, #0x500
    mov w8, #0xf720
    add x3, x22, x8
    mov w8, #0xf768
    add x4, x22, x8
    mov w8, #0xf678
    add x5, x22, x8
    orr w2, wzr, #8
    bl LercPredictComplexity
    mov w8, #0xf718
    str d0, [x22, x8]
    fmov d1, xzr
    fmax d0, d0, d1
    ldr d1, [x28]
    fmov d2, #0.50000000
    fmul d1, d1, d2
    fadd d1, d0, d1
    str d1, [x28]
    mov w8, #0xf710
    ldr d0, [x22, x8]
    fmul d0, d0, d2
    fmov d2, #1.00000000
    fadd d0, d0, d2
    str d0, [x22, x8]
    fdiv d3, d1, d0
    fmov d4, #4.00000000
    fcmp d3, d4
    mov v2.16b, v3.16b
    b.pl LercDefaultSetup_e1c
    fmul d1, d0, d4
    fdiv d2, d1, d0
LercDefaultSetup_e1c:
    fcmp d3, d4
    b.mi LercDefaultSetup_e34
    adrp x8, LercConstant_7179170@PAGE
    ldr d3, [x8, LercConstant_7179170@PAGEOFF]
    fcmp d2, d3
    b.le LercDefaultSetup_e4c
LercDefaultSetup_e34:
    adrp x8, LercConstant_7179170@PAGE
    ldr d3, [x8, LercConstant_7179170@PAGEOFF]
    fmul d0, d0, d3
    fcmp d2, d3
    fcsel d0, d0, d1, gt
    str d0, [x28]
LercDefaultSetup_e4c:
    ldrb w8, [x22, #0x52]
    cbz w8, LercDefaultSetup_e64
    ldr w8, [x20, #0xda4]
    sub w8, w8, #7
    cmp w8, #2
    b.lo LercDefaultSetup_11b4
LercDefaultSetup_e64:
    ldr w8, [x20, #0x390]
    cbz w8, LercDefaultSetup_1068
    mov x24, x23
    ldr x9, [x20, #0x380]
    ldr x10, [x22, #0x198]
    sub x9, x9, x10
    scvtf d0, x9
    scvtf d1, w8
    b LercDefaultSetup_1080
LercDefaultSetup_e88:
    ldrb w8, [x20, #0x494]
    cbz w8, LercDefaultSetup_ea4
    ldr w8, [x20, #0x498]
    cbz w8, LercDefaultSetup_ea4
    str w8, [x22, #0x34]
    ucvtf d0, w8
    str d0, [x22, #0x1e0]
LercDefaultSetup_ea4:
    cbz w21, LercDefaultSetup_f68
    ldr d0, [x20, #0xb50]
    fmov d1, #0.50000000
    fadd d0, d0, d1
    fcvtzu w8, d0
    ldr w9, [x20, #0xb40]
    sub w10, w8, #0x28
    lsr w10, w10, #1
    cmp w10, #0xa
    mov w11, #0xa
    csel w10, w10, w11, lo
    mul w10, w10, w9
    mov w12, #0x851f
    movk w12, #0x51eb, lsl #16
    umull x10, w10, w12
    lsr x10, x10, #0x25
    add w10, w10, w9
    mov w13, #0x28
    sub w13, w13, w8
    lsr w13, w13, #1
    cmp w13, #0xa
    csel w11, w13, w11, lo
    mul w11, w11, w9
    umull x11, w11, w12
    lsr x11, x11, #0x25
    sub w9, w9, w11
    cmp w8, #0x28
    csel w8, w10, w9, hi
    ucvtf d0, w8
    ldr d1, [x20, #0xbb0]
    fmul d0, d1, d0
    ldr w8, [x20, #0xbd0]
    add w8, w8, w8, lsl #1
    ucvtf d1, w8
    fdiv d0, d0, d1
    bl LercQuantizerForScale
    ldr w8, [x20, #0xbac]
    add w8, w8, #3
    cmp w0, w8
    csel w8, w8, w0, hi
    fmov d0, #8.00000000
    fcmp d10, d0
    b.pl LercDefaultSetup_104c
    mov w9, #0xf9f0
    str wzr, [x22, x9]
    sub w9, w8, #1
    cmp w8, #0
    csel w8, wzr, w9, eq
    b LercDefaultSetup_1d5c
LercDefaultSetup_f68:
    ldr w8, [x22, #0x28]
    ldr w9, [x22, #0xfc]
    udiv w10, w8, w9
    cmp w10, #0x578
    b.lo LercDefaultSetup_f84
    ldrb w10, [x22, #0x130]
    cbz w10, LercDefaultSetup_1fa4
LercDefaultSetup_f84:
    ldr s0, [x22, #0x34]
    ucvtf s0, s0
    fmov s1, #30.00000000
    fdiv s0, s0, s1
    fmul s2, s0, s0
    adrp x10, LercConstant_7179278@PAGE
    ldr d1, [x10, LercConstant_7179278@PAGEOFF]
LercDefaultSetup_fa0:
    ldr x28, [sp, #0x40]
    fmul s2, s0, s2
    fmul s2, s0, s2
    fmul s2, s0, s2
    fmul s2, s0, s2
    fmul s2, s0, s2
    fmul s2, s0, s2
    fmul s8, s0, s2
    ldrb w10, [x22, #0x51]
    cmp w10, #0
    adrp x10, LercConstant_7179280@PAGE
    ldr d0, [x10, LercConstant_7179280@PAGEOFF]
    fcsel d9, d0, d1, eq
    ucvtf s0, w8
    ucvtf s1, w9
    fdiv s0, s0, s1
    bl LercSquareRoot
    fcvt d0, s0
    adrp x8, LercConstant_7179288@PAGE
    ldr d1, [x8, LercConstant_7179288@PAGEOFF]
    fmul d10, d0, d1
    fmov s0, #1.00000000
    fdiv s0, s0, s8
    bl LercSquareRoot
    bl LercSquareRoot
    bl LercSquareRoot
    bl LercSquareRoot
    bl LercSquareRoot
    fcvt d0, s0
    fmul d0, d10, d0
    fadd d0, d9, d0
    fcvt s0, d0
    fmov s1, wzr
    fmax s0, s0, s1
    fcvtzs w21, s0
    str w21, [x22, #0xf8]
    ldr d0, [x22, #0x2c8]
    bl LercQuantizerForScale
    cmp w0, w21
    b.ls LercDefaultSetup_1a60
    ldr d0, [x22, #0x2c8]
    bl LercQuantizerForScale
    b LercDefaultSetup_1a64
LercDefaultSetup_104c:
    fmov d0, #18.00000000
    fcmp d10, d0
    b.pl LercDefaultSetup_1d38
    mov w9, #0xf9f0
    orr w10, wzr, #1
    str w10, [x22, x9]
    b LercDefaultSetup_1d5c
LercDefaultSetup_1068:
    mov x24, x23
    ldr x8, [x22, #0x190]
    sub x8, x26, x8
    scvtf d0, x8
    ldr s1, [x22, #0x34]
    ucvtf d1, d1
LercDefaultSetup_1080:
    fdiv d0, d0, d1
    str d0, [x22, #0x1a0]
    ldr s1, [x22, #0x28]
    ucvtf d1, d1
    fmul d2, d0, d1
    ldr x8, [sp, #0x58]
    add x21, x22, x8, lsl #3
    mov w8, #0x15a0
    movk w8, #1, lsl #16
    add x23, x21, x8
    str d2, [x23]
    add x8, x22, #0x1a8
    fmov d11, #1.00000000
    fmov d2, #1.50000000
    fmov d3, #2.00000000
    fcmp d0, d3
    add x9, x22, #0x1c0
    add x10, x22, #0x1b8
    csel x9, x9, x10, pl
    add x10, x22, #0x1b0
    fcmp d0, d2
    csel x9, x9, x10, pl
    fcmp d0, d11
    csel x9, x9, x8, pl
    ldr x10, [sp, #0x58]
    cmp w10, #0
    csel x8, x8, x9, eq
    ldr d2, [x8]
    fmul d12, d2, d1
    fcvt s0, d0
    bl LercSquareRoot
    fmov s1, #1.00000000
    fmax s0, s0, s1
    fcvt d0, s0
    fmul d1, d12, d0
    str d1, [x22, #0x1c8]
    ldr d2, [x22, #0x210]
    fmov d0, #0.50000000
    fmul d2, d2, d0
    mov w8, #0x1590
    movk w8, #1, lsl #16
    ldr d3, [x21, x8]
    ldr d4, [x23]
    fsub d3, d3, d4
    fdiv d1, d3, d1
    fadd d1, d2, d1
    str d1, [x22, #0x210]
    ldr d2, [x22, #0x218]
    fmul d2, d2, d0
    fadd d2, d2, d11
    str d2, [x22, #0x218]
    ldr d3, [x22, #0x220]
    fmul d3, d3, d0
    ldr d4, [x21, x8]
    ldr x21, [sp, #0x58]
    ldr d5, [x23]
    fsub d4, d4, d5
    fdiv d4, d4, d5
    fmul d4, d4, d0
    fadd d3, d3, d4
    str d3, [x22, #0x220]
    fdiv d2, d1, d2
    fmov d1, #-0.50000000
    fmax d2, d2, d1
    fmin d2, d2, d0
    fadd d2, d2, d11
    str d2, [x22, #0x228]
    orr w8, wzr, #0x78
    mov x23, x24
    madd x8, x24, x8, x22
    str d2, [x8, #0x6d8]
    cbz w21, LercDefaultSetup_1354
LercDefaultSetup_11a0:
    orr x8, xzr, #0x3fe0000000000000
    str x8, [x22, #0x240]
LercDefaultSetup_11a8:
    orr w9, wzr, #0x78
    madd x9, x23, x9, x22
    str x8, [x9, #0x6e0]
LercDefaultSetup_11b4:
    ldrb w8, [x22, #0x74]
    cbz w8, LercDefaultSetup_11fc
    ldr x8, [x22, #0x1a0]
    str x8, [x20, #0x710]
    add x8, x22, x21, lsl #3
    mov w9, #0x15a0
    movk w9, #1, lsl #16
    ldr x8, [x8, x9]
    str x8, [x20, #0x700]
    ldr x8, [x22, #0x228]
    str x8, [x20, #0x718]
    ldr d0, [x22, #0x220]
    adrp x8, LercConstant_7042f70@PAGE
    ldr d1, [x8, LercConstant_7042f70@PAGEOFF]
    fmul d0, d0, d1
    str d0, [x20, #0x728]
    ldr x8, [x22, #0x240]
    str x8, [x20, #0x720]
LercDefaultSetup_11fc:
    ldrb w8, [x22, #0x52]
    cbz w8, LercDefaultSetup_1214
    ldr w8, [x20, #0xda4]
    sub w8, w8, #7
    cmp w8, #2
    b.lo LercDefaultSetup_126c
LercDefaultSetup_1214:
    ldr w8, [x22, #0x4f8]
    sub w0, w8, #1
    add x1, x22, #0x3d8
    mov w8, #0xf858
    add x3, x22, x8
    mov w8, #0xf8a0
    add x4, x22, x8
    mov w8, #0xf7b0
    add x5, x22, x8
    orr w2, wzr, #0x10
    bl LercPredictComplexity
    mov w8, #0xf850
    str d0, [x22, x8]
    fmov d1, #1.00000000
    fmax d0, d0, d1
    ldr q1, [x22, #0xf840]
    fmov v2.2d, #0.50000000
    fmul v1.2d, v1.2d, v2.2d
    fmov v2.2d, #1.00000000
    mov v2.d[0], v0.d[0]
    fadd v0.2d, v2.2d, v1.2d
    str q0, [x22, #0xf840]
LercDefaultSetup_126c:
    ldrb w8, [x22, #0x288]
    ldr d0, [x22, #0x208]
    fmov d1, #5.00000000
    fcmp d0, d1
    cbz w8, LercDefaultSetup_129c
    b.le LercDefaultSetup_1300
    ldr d1, [x22, #0x298]
    ldr d2, [x22, #0x200]
    fdiv d1, d1, d2
    fdiv d0, d0, d1
    str d0, [x22, #0x270]
    b LercDefaultSetup_130c
LercDefaultSetup_129c:
    b.le LercDefaultSetup_1464
    add x8, x22, x21, lsl #3
    mov w9, #0x15a0
    movk w9, #1, lsl #16
    ldr d1, [x8, x9]
    ldr d2, [x22, #0x200]
    fdiv d1, d1, d2
    fdiv d0, d0, d1
    str d0, [x22, #0x270]
    cbz w21, LercDefaultSetup_1510
    mov x0, x22
    mov x1, x20
    bl LercDefaultMultiPassComplexity
    mov w8, #0xfd58
    ldr d1, [x22, x8]
    mov w8, #0xfd48
    ldr d0, [x22, x8]
    ldr d2, [x22, #0x200]
    fdiv d0, d0, d2
    fdiv d0, d1, d0
    str d0, [x22, #0x270]
    ldrb w8, [x22, #0x74]
    cbz w8, LercDefaultSetup_1474
    str d1, [x20, #0x7f0]
    b LercDefaultSetup_1474
LercDefaultSetup_1300:
    ldr x8, [x22, #0x268]
    str x8, [x22, #0x270]
    fmov d0, x8
LercDefaultSetup_130c:
    ldrb w8, [x22, #0x289]
    ldr d1, [x22, #0x290]
    orr w9, wzr, #0x78
    madd x9, x23, x9, x22
    ldr d2, [x9, #0x688]
    fcmp d1, d2
    cbz w8, LercDefaultSetup_1420
    b.pl LercDefaultSetup_1450
    adrp x8, LercConstant_7179140@PAGE
    ldr d3, [x8, LercConstant_7179140@PAGEOFF]
    nop
    ldr d4, [x8, LercConstant_7179178@PAGEOFF]
LercDefaultSetup_133c:
    fdiv d0, d0, d3
    fmul d5, d1, d4
    fadd d1, d1, d5
    fcmp d1, d2
    b.mi LercDefaultSetup_133c
    b LercDefaultSetup_1448
LercDefaultSetup_1354:
    subs w8, w26, #2
    b.lo LercDefaultSetup_11a0
    ldr w12, [x20, #0x390]
    cbz w12, LercDefaultSetup_11a0
    sub w9, w26, #1
    and w11, w9, #0x1ff
    orr w10, wzr, #0x78
    umaddl x9, w11, w10, x22
    ldr w9, [x9, #0x6c4]
    cbz w9, LercDefaultSetup_13d4
    mov w9, #0
    madd x13, x23, x10, x22
    ldr d2, [x13, #0x6b0]
    scvtf d3, w12
    orr w12, wzr, #2
LercDefaultSetup_1390:
    add x13, x22, #0x678
    madd x11, x11, x10, x13
    ldr w14, [x11, #8]
    add w9, w14, w9
    cmp w12, #0x1ff
    b.hi LercDefaultSetup_13d4
    ldr d4, [x11, #0x38]
    fsub d4, d2, d4
    fdiv d4, d4, d3
    and w11, w8, #0x1ff
    umaddl x13, w11, w10, x13
    ldr w13, [x13, #0x4c]
    sub w8, w8, #1
    add w12, w12, #1
    fcmp d4, d11
    ccmp w13, #0, #4, ls
    b.ne LercDefaultSetup_1390
LercDefaultSetup_13d4:
    ucvtf d2, w9
    ldr w8, [x22, #0x28]
    ucvtf d3, w8
    fsub d2, d2, d3
    lsl w8, w8, #1
    ucvtf d3, w8
    fdiv d2, d2, d3
    ldr d3, [x22, #0x238]
    fmul d3, d3, d0
    fmul d2, d2, d0
    fadd d2, d3, d2
    fmax d1, d2, d1
    fmin d0, d1, d0
    str d0, [x22, #0x238]
    fadd d0, d0, d11
    fmin d0, d0, d11
    str d0, [x22, #0x240]
    fmov x8, d0
    b LercDefaultSetup_11a8
LercDefaultSetup_1420:
    b.le LercDefaultSetup_1450
    adrp x8, LercConstant_7179140@PAGE
    ldr d3, [x8, LercConstant_7179140@PAGEOFF]
    nop
    ldr d4, [x8, LercConstant_7179180@PAGEOFF]
LercDefaultSetup_1434:
    fmul d0, d0, d3
    fmul d5, d1, d4
    fadd d1, d1, d5
    fcmp d1, d2
    b.gt LercDefaultSetup_1434
LercDefaultSetup_1448:
    str d0, [x22, #0x270]
    str d1, [x22, #0x290]
LercDefaultSetup_1450:
    str xzr, [x22, #0x290]
    orr x8, xzr, #0x3ff0000000000000
    str x8, [x22, #0x200]
    cbnz w21, LercDefaultSetup_1474
    b LercDefaultSetup_1510
LercDefaultSetup_1464:
    ldr x8, [x22, #0x268]
    str x8, [x22, #0x270]
    fmov d0, x8
    cbz w21, LercDefaultSetup_1510
LercDefaultSetup_1474:
    ldrb w8, [x20, #0xb58]
    cbnz w8, LercDefaultSetup_1484
    ldrb w8, [x20, #0xb59]
    cbz w8, LercDefaultSetup_1e4c
LercDefaultSetup_1484:
    mov x0, x22
    mov x1, x20
    bl LercDefaultMultiPassBudgetFactor
    ldr w8, [x20, #0xb40]
    ldr d1, [x20, #0xd70]
    fmov d2, #0.50000000
    fadd d1, d1, d2
    fcvtzu w9, d1
    mov w10, #0x64
    sub w9, w10, w9
    mul w9, w9, w8
    mov w10, #0x851f
    movk w10, #0x51eb, lsl #16
    umull x9, w9, w10
    lsr x9, x9, #0x26
    add w8, w9, w8
    ucvtf d1, w8
    ldr d2, [x20, #0xbb0]
    fmul d1, d2, d1
    ldr s2, [x20, #0xbd0]
    ucvtf d2, d2
    fmul d0, d0, d2
    fdiv d0, d1, d0
    ldr d1, [x22, #0xb0]
    fmul d0, d1, d0
    str d0, [x22, #0x270]
    ldr d1, [x22, #0x228]
    adrp x8, LercConstant_7179188@PAGE
    ldr d2, [x8, LercConstant_7179188@PAGEOFF]
    fcmp d1, d2
    b.pl LercDefaultSetup_1510
LercDefaultSetup_1500:
    adrp x8, LercConstant_7179140@PAGE
    ldr d1, [x8, LercConstant_7179140@PAGEOFF]
    fdiv d0, d0, d1
    str d0, [x22, #0x270]
LercDefaultSetup_1510:
    ldr d1, [x22, #0x278]
    fmov d11, #0.50000000
    fmul d1, d1, d11
    add x24, x22, #0x270
    fmul d2, d0, d11
    fadd d1, d1, d2
    fmul d3, d1, d11
    fadd d2, d2, d3
    fcmp d0, d1
    fcsel d1, d2, d1, gt
    str d1, [x22, #0x278]
    ldrb w8, [x22, #0x52]
    cbz w8, LercDefaultSetup_1614
    ldr w8, [x20, #0xda4]
    sub w8, w8, #5
    cmp w8, #1
    b.hi LercDefaultSetup_15c0
    bl LercQuantizerForScale
    cmp w0, #0x25
    b.lt LercDefaultSetup_1574
    ldr d0, [x24]
    adrp x8, LercConstant_7179140@PAGE
    ldr d1, [x8, LercConstant_7179140@PAGEOFF]
    fdiv d0, d0, d1
    str d0, [x24]
LercDefaultSetup_1574:
    ldr d0, [x22, #0x228]
    adrp x8, LercConstant_7179190@PAGE
    ldr d1, [x8, LercConstant_7179190@PAGEOFF]
    fcmp d0, d1
    b.pl LercDefaultSetup_15ac
    ldr d0, [x24]
    bl LercQuantizerForScale
    cmp w0, #0x23
    b.lt LercDefaultSetup_15ac
    ldr d0, [x24]
    adrp x8, LercConstant_7179140@PAGE
    ldr d1, [x8, LercConstant_7179140@PAGEOFF]
    fdiv d0, d0, d1
    str d0, [x24]
LercDefaultSetup_15ac:
    mov x8, #0xc00000000000
    movk x8, #0x3fec, lsl #48
    str x8, [x22, #0x230]
    ldrb w8, [x22, #0x52]
    cbz w8, LercDefaultSetup_1614
LercDefaultSetup_15c0:
    ldr w8, [x20, #0xda4]
    sub w8, w8, #7
    cmp w8, #1
    b.hi LercDefaultSetup_1614
    ldr d0, [x24]
    mov w8, #5
    adrp x9, LercConstant_7179140@PAGE
    ldr d1, [x9, LercConstant_7179140@PAGEOFF]
LercDefaultSetup_15e0:
    fdiv d0, d0, d1
    subs w8, w8, #1
    b.ne LercDefaultSetup_15e0
    str d0, [x24]
    bl LercQuantizerForScale
    cmp w0, #0x1d
    b.le LercDefaultSetup_1608
    mov w0, #0x1d
    bl LercScaleForQuantizer
    str d0, [x24]
LercDefaultSetup_1608:
    mov x8, #0xc00000000000
    movk x8, #0x3fec, lsl #48
    str x8, [x22, #0x230]
LercDefaultSetup_1614:
    ldrb w8, [x22, #0x560]
    cbz w8, LercDefaultSetup_1630
    mov x8, #0x7765
    movk x8, #0xffe3, lsl #16
    movk x8, #0x28a2, lsl #32
    movk x8, #0x3ff4, lsl #48
    str x8, [x22, #0x230]
LercDefaultSetup_1630:
    ldr w8, [x22, #0x54]
    cbz w8, LercDefaultSetup_1730
    mov w9, #0xaaab
    movk w9, #0xaaaa, lsl #16
    umull x9, w26, w9
    lsr x9, x9, #0x21
    add w9, w9, w9, lsl #1
    cmp w26, w9
    b.eq LercDefaultSetup_169c
    cmp w26, #0x10
    b.lo LercDefaultSetup_173c
    ldr w9, [x22, #0x564]
    ldr w8, [x22, #0x568]
    cbz w9, LercDefaultSetup_1f14
    cmp w8, #6
    orr w9, wzr, #6
    csel w8, w8, w9, lo
    cbz w8, LercDefaultSetup_173c
    mov w9, #0
    ldr d0, [x24]
    adrp x10, LercConstant_7179140@PAGE
    ldr d1, [x10, LercConstant_7179140@PAGEOFF]
LercDefaultSetup_1688:
    fmul d0, d0, d1
    add w9, w9, #1
    cmp w9, w8
    b.lo LercDefaultSetup_1688
    b LercDefaultSetup_1f50
LercDefaultSetup_169c:
    cmp w26, #0xf
    b.ls LercDefaultSetup_1730
    ldr d0, [x22, #0x350]
    ldr d1, [x22, #0x458]
    fdiv d0, d0, d1
    adrp x9, LercConstant_7179198@PAGE
    ldr d1, [x9, LercConstant_7179198@PAGEOFF]
    fcmp d0, d1
    b.gt LercDefaultSetup_1730
    ldr w9, [x20, #0xda4]
    cmp w9, #8
    b.hi LercDefaultSetup_2c80
    orr w10, wzr, #1
    lsl w10, w10, w9
    mov w11, #9
    tst w10, w11
    b.ne LercDefaultSetup_1730
    tst w10, #0x60
    b.ne LercDefaultSetup_2c34
    orr w10, wzr, #1
    lsl w9, w10, w9
    tst w9, #0x180
    b.eq LercDefaultSetup_2c80
    cmp w8, #1
    b.eq LercDefaultSetup_1724
    ldr d0, [x24]
    bl LercQuantizerForScale
    cmp w0, #0x1c
    b.lt LercDefaultSetup_1724
    ldr d0, [x24]
    adrp x8, LercConstant_7179140@PAGE
    ldr d1, [x8, LercConstant_7179140@PAGEOFF]
    fdiv d0, d0, d1
    str d0, [x24]
LercDefaultSetup_1724:
    orr w8, wzr, #2
    str w8, [x22, #0x564]
    b LercDefaultSetup_173c
LercDefaultSetup_1730:
    add x8, x22, #0x564
    movi d0, #0000000000000000
    str d0, [x8]
LercDefaultSetup_173c:
    mov w8, #0xcdcd
    movk w8, #0xcdcd, lsl #16
    strb wzr, [x22, #0x160]
    ldr w9, [x22, #0x58]
    cmp w9, w8
    b.eq LercDefaultSetup_17e8
    ldr d0, [x22, #0x158]
    mov w9, #0xf708
    ldr d1, [x22, x9]
    mov w9, #0xf710
    ldr d2, [x22, x9]
    fdiv d1, d1, d2
    fadd d1, d1, d11
    fcvtzu w9, d1
    ldr w10, [x27, #0xcc]
    mov v1.16b, v0.16b
    cmp w10, w9
    b.lo LercDefaultSetup_17a0
    adrp x11, LercConstant_7179140@PAGE
    ldr d2, [x11, LercConstant_7179140@PAGEOFF]
    mov v1.16b, v0.16b
LercDefaultSetup_1790:
    add w9, w9, #1
    fdiv d1, d1, d2
    cmp w9, w10
    b.ls LercDefaultSetup_1790
LercDefaultSetup_17a0:
    ldr w9, [x20, #0xda4]
    sub w9, w9, #7
    ldr d2, [x24]
    cmp w9, #1
    b.hi LercDefaultSetup_17d4
    fmov d1, #-5.00000000
    fadd d0, d0, d1
    fmov d1, xzr
    fmin d0, d0, d1
    fcmp d2, d0
    b.pl LercDefaultSetup_17e8
    str d0, [x22, #0x270]
    b LercDefaultSetup_17e0
LercDefaultSetup_17d4:
    fcmp d2, d1
    b.pl LercDefaultSetup_17e8
    str d1, [x22, #0x270]
LercDefaultSetup_17e0:
    orr w9, wzr, #1
    strb w9, [x22, #0x160]
LercDefaultSetup_17e8:
    ldr w9, [x22, #0xac]
    cmp w9, w8
    b.eq LercDefaultSetup_1814
    mov x0, x22
    mov x1, x20
    bl __Z25VXE380DefaultNonReferencePvS_
    cbz w0, LercDefaultSetup_1814
    ldr d0, [x22, #0xc0]
    ldr d1, [x22, #0x270]
    fmul d0, d0, d1
    str d0, [x22, #0x270]
LercDefaultSetup_1814:
    ldrb w8, [x22, #0x74]
    cbz w8, LercDefaultSetup_1858
    ldr d0, [x22, #0x200]
    add x9, x22, x21, lsl #3
    mov w10, #0x15a0
    movk w10, #1, lsl #16
    ldr d1, [x9, x10]
    fdiv d0, d0, d1
    str d0, [x20, #0x750]
    ldr x9, [x22, #0x270]
    str x9, [x20, #0x758]
    mov w9, #0xf840
    ldr d0, [x22, x9]
    mov w9, #0xf848
    ldr d1, [x22, x9]
    fdiv d0, d0, d1
    str d0, [x20, #0x730]
LercDefaultSetup_1858:
    ldrb w9, [x22, #0x160]
    cbz w9, LercDefaultSetup_18c4
    ldr d0, [x22, #0x228]
    adrp x9, LercConstant_71791a0@PAGE
    ldr d1, [x9, LercConstant_71791a0@PAGEOFF]
    fcmp d0, d1
    b.pl LercDefaultSetup_18c0
    ldr d1, [x22, #0x1c8]
    adrp x9, LercConstant_71791a8@PAGE
    ldr d2, [x9, LercConstant_71791a8@PAGEOFF]
    fmul d2, d1, d2
    add x9, x22, x21, lsl #3
    mov w10, #0x15a0
    movk w10, #1, lsl #16
    ldr d1, [x9, x10]
    fadd d2, d1, d2
    mov w10, #0x1590
    movk w10, #1, lsl #16
    ldr d3, [x9, x10]
    fcmp d2, d3
    fccmp d2, d1, #2, ge
    b.ls LercDefaultSetup_1a9c
    fcmp d2, d3
    b.pl LercDefaultSetup_1e60
    mov w9, #0
    b LercDefaultSetup_1e68
LercDefaultSetup_18c0:
    mov w9, #0
LercDefaultSetup_18c4:
    str wzr, [x22, #0x164]
LercDefaultSetup_18c8:
    orr w10, wzr, #0x78
    madd x10, x23, x10, x22
    str w9, [x10, #0x6e8]
    cbz w8, LercDefaultSetup_18dc
    str w9, [x20, #0x6f8]
LercDefaultSetup_18dc:
    ldr w9, [x20, #0xda4]
    sxtw x8, w9
    sub w10, w9, #7
    cmp w10, #2
    b.lo LercDefaultSetup_1914
    cmp w9, #3
    b.eq LercDefaultSetup_18fc
    cbnz w9, LercDefaultSetup_1948
LercDefaultSetup_18fc:
    ldr w9, [x22, #0x38]
    cmp w9, #1
    b.ne LercDefaultSetup_1938
    cmp w8, #3
    b.eq LercDefaultSetup_1914
    cbnz w8, LercDefaultSetup_1948
LercDefaultSetup_1914:
    ldr w9, [x22, #0x38]
    cmp w9, #1
    b.eq LercDefaultSetup_1948
    ldr d0, [x24]
    adrp x9, LercConstant_7179140@PAGE
    ldr d1, [x9, LercConstant_7179140@PAGEOFF]
    fdiv d0, d0, d1
    str d0, [x24]
    b LercDefaultSetup_1948
LercDefaultSetup_1938:
    ldr d0, [x22, #0xb0]
    ldr d1, [x22, #0x270]
    fdiv d0, d1, d0
    str d0, [x22, #0x270]
LercDefaultSetup_1948:
    ldr d0, [x22, #0x228]
    ldr d1, [x22, #0x240]
    fcmp d0, d1
    fcsel d0, d0, d1, gt
    cmp w8, #9
    cbz w21, LercDefaultSetup_1970
    b.hs LercDefaultSetup_1984
    adrp x9, LercDefaultSecondPassScaleFloors@PAGE
    add x9, x9, LercDefaultSecondPassScaleFloors@PAGEOFF
    b LercDefaultSetup_197c
LercDefaultSetup_1970:
    b.hs LercDefaultSetup_1990
    adrp x9, LercDefaultFirstPassScaleFloors@PAGE
    add x9, x9, LercDefaultFirstPassScaleFloors@PAGEOFF
LercDefaultSetup_197c:
    ldr d1, [x9, x8, lsl #3]
    b LercDefaultSetup_1998
LercDefaultSetup_1984:
    adrp x9, LercConstant_7179188@PAGE
    ldr d1, [x9, LercConstant_7179188@PAGEOFF]
    b LercDefaultSetup_1998
LercDefaultSetup_1990:
    adrp x9, LercConstant_71791b8@PAGE
    ldr d1, [x9, LercConstant_71791b8@PAGEOFF]
LercDefaultSetup_1998:
    fcmp d0, d1
    fcsel d1, d1, d0, mi
    ldr d2, [x22, #0x230]
    adrp x9, LercConstant_71791c0@PAGE
    ldr d11, [x9, LercConstant_71791c0@PAGEOFF]
    fcmp d2, d11
    b.ne LercDefaultSetup_19bc
    fminnm d0, d1, d11
    b LercDefaultSetup_19d8
LercDefaultSetup_19bc:
    adrp x9, LercConstant_71791c8@PAGE
    ldr d3, [x9, LercConstant_71791c8@PAGEOFF]
    fcmp d2, d3
    b.ne LercDefaultSetup_1ce4
    fmov d1, #1.00000000
    fmax d0, d0, d1
    fmin d0, d0, d3
LercDefaultSetup_19d8:
    ldr d1, [x24]
    fmul d0, d0, d1
    str d0, [x24]
    cbz w21, LercDefaultSetup_2278
LercDefaultSetup_19e8:
    ldrb w10, [x20, #0xbe8]
    cbnz w10, LercDefaultSetup_19f8
    ldrb w9, [x20, #0xbe9]
    cbz w9, LercDefaultSetup_1a08
LercDefaultSetup_19f8:
    adrp x9, LercConstant_7179140@PAGE
    ldr d1, [x9, LercConstant_7179140@PAGEOFF]
    fmul d0, d0, d1
    str d0, [x24]
LercDefaultSetup_1a08:
    ldr w9, [x28, #0x2e8]
    cmp w9, #3
    b.hi LercDefaultSetup_1fe0
LercDefaultIntraScaleBase:
    adrp x11, LercDefaultIntraScaleCases@PAGE
    add x11, x11, LercDefaultIntraScaleCases@PAGEOFF
    ldrsw x12, [x11, x9, lsl #2]
    adr x11, LercDefaultIntraScaleBase
    add x11, x12, x11
    br x11
LercDefaultSetup_1a28:
    fmov d1, #10.00000000
    b LercDefaultSetup_1e00
LercDefaultSetup_1a30:
    mov w8, #0
    fmov d1, xzr
    fmov d2, xzr
    fmov d0, xzr
    fmov d6, xzr
    fmov d3, xzr
    fmov d16, xzr
    fmov d17, xzr
    fmov d4, xzr
    fmov d5, xzr
    ldr x28, [sp, #0x40]
    b LercDefaultSetup_1b18
LercDefaultSetup_1a60:
    ldr w0, [x22, #0xf8]
LercDefaultSetup_1a64:
    cmp w0, #0x2d
    mov w8, #0x2d
    csel w8, w0, w8, lo
    cmp w8, #0xc
    orr w9, wzr, #0xc
    csel w24, w8, w9, hi
    str w24, [x22, #0xf8]
    mov x0, x24
    bl LercScaleForQuantizer
    str d0, [x22, #0x278]
    mov x0, x24
    bl LercScaleForQuantizer
    str d0, [x22, #0x270]
    b LercDefaultSetup_1f64
LercDefaultSetup_1a9c:
    fsub d1, d2, d3
    b LercDefaultSetup_1e64
LercDefaultSetup_1aa4:
    scvtf d3, w8
    orr w8, wzr, #0x78
    umaddl x8, w10, w8, x22
    ldr d6, [x8, #0x678]
    ldr d0, [x8, #0x6d0]
    ldr d2, [x8, #0x6d8]
    ldr d1, [x8, #0x6e0]
    ldr w8, [x8, #0x6e8]
LercDefaultSetup_1ac4:
    sub w10, w26, #1
    orr w14, wzr, #1
    orr w11, wzr, #0x78
LercDefaultSetup_1ad0:
    mov x12, x14
    and w13, w10, #0x1ff
    umaddl x14, w13, w11, x22
    ldr w14, [x14, #0x6c0]
    cmp w14, #2
    b.ne LercDefaultSetup_1af8
    add w14, w12, #1
    sub w10, w10, #1
    cmp w12, w9
    b.lo LercDefaultSetup_1ad0
LercDefaultSetup_1af8:
    scvtf d7, w12
    orr w9, wzr, #0x78
    umaddl x9, w13, w9, x22
    ldr d16, [x9, #0x678]
    ldr d17, [x9, #0x6d0]
    ldr d4, [x9, #0x6d8]
    ldr d5, [x9, #0x6e0]
    ldr w9, [x9, #0x6e8]
LercDefaultSetup_1b18:
    fcmp d16, d6
    fcsel d18, d16, d6, gt
    str d18, [x22, #0x270]
    fdiv d6, d17, d7
    fdiv d16, d0, d3
    fcvtzu w10, d18, #0x10
    str w10, [x19, #0x20]
    ldr d0, [x22, #0xb8]
    ldr d17, [x22, #0x270]
    fmul d0, d0, d17
    fmov d17, #1.00000000
    fdiv d7, d17, d7
    str d0, [x22, #0x270]
    ldr w10, [x20, #0x390]
    fdiv d17, d17, d3
    cbz w10, LercDefaultSetup_1b90
    ldr x11, [x20, #0x380]
    ldr x12, [x22, #0x198]
    sub x11, x11, x12
    scvtf d3, x11
    scvtf d18, w10
    fdiv d3, d3, d18
    add w10, w26, #1
    and w10, w10, #0x1ff
    orr w11, wzr, #0x78
    umaddl x10, w10, w11, x22
    ldr d19, [x10, #0x6b0]
    scvtf d20, x12
    fsub d19, d19, d20
    b LercDefaultSetup_1bb4
LercDefaultSetup_1b90:
    ldr x10, [x22, #0x190]
    sub x11, x26, x10
    scvtf d3, x11
    ldr s18, [x22, #0x34]
    ucvtf d18, d18
    fdiv d3, d3, d18
    add w11, w26, #1
    sub x10, x11, x10
    scvtf d19, x10
LercDefaultSetup_1bb4:
    fdiv d19, d19, d18
    fadd d18, d16, d6
    fadd d7, d17, d7
    fmov d6, #0.50000000
    ldr s16, [x22, #0x28]
    ucvtf d16, d16
    fmul d16, d19, d16
    cmp w26, #1
    b.ne LercDefaultSetup_1bf4
    add x10, x22, x21, lsl #3
    mov w11, #0x1590
    movk w11, #1, lsl #16
    ldr d17, [x10, x11]
    fsub d17, d17, d16
    fdiv d16, d17, d16
    b LercDefaultSetup_1c1c
LercDefaultSetup_1bf4:
    ldr d17, [x22, #0x220]
    add x10, x22, x21, lsl #3
    mov w11, #0x1590
    movk w11, #1, lsl #16
    ldr d19, [x10, x11]
    fmul d17, d17, d6
    fsub d19, d19, d16
    fdiv d16, d19, d16
    fmul d16, d16, d6
    fadd d16, d17, d16
LercDefaultSetup_1c1c:
    str d16, [x22, #0x220]
    fdiv d7, d18, d7
    fcmp d4, d2
    fcsel d2, d4, d2, gt
    str d2, [x22, #0x228]
    fcmp d5, d1
    fcsel d1, d5, d1, gt
    str d1, [x22, #0x240]
    orr w10, wzr, #0x78
    madd x10, x23, x10, x22
    str d2, [x10, #0x6d8]
    orr w10, w9, w8
    cmp w8, w9
    csel w8, w8, w9, hi
    cmp w10, #0
    csel w8, wzr, w8, eq
    str w8, [x22, #0x164]
    ldrb w9, [x22, #0x74]
    cbz w9, LercDefaultSetup_1ca8
    str d3, [x20, #0x710]
    add x9, x22, x21, lsl #3
    mov w10, #0x15a0
    movk w10, #1, lsl #16
    ldr x9, [x9, x10]
    str x9, [x20, #0x700]
    str d2, [x20, #0x718]
    adrp x9, LercConstant_7042f70@PAGE
    ldr d2, [x9, LercConstant_7042f70@PAGEOFF]
    fmul d2, d16, d2
    str d2, [x20, #0x728]
    str d1, [x20, #0x720]
    str w8, [x20, #0x6f8]
    mov w8, #0xfd58
    ldr x8, [x22, x8]
    str x8, [x20, #0x7f0]
LercDefaultSetup_1ca8:
    fadd d1, d7, d6
    ldr d2, [x22, #0x248]
    fcmp d0, d2
    b.pl LercDefaultSetup_1cc0
    str d2, [x22, #0x270]
    mov v0.16b, v2.16b
LercDefaultSetup_1cc0:
    fcvtzu w26, d1
    ldr d1, [x22, #0x250]
    fcmp d0, d1
    b.le LercDefaultSetup_1cd8
    str d1, [x22, #0x270]
    mov v0.16b, v1.16b
LercDefaultSetup_1cd8:
    bl LercQuantizerForScale
    mov x24, x0
    b LercDefaultSetup_2708
LercDefaultSetup_1ce4:
    cbz w21, LercDefaultSetup_1fc4
    ldrb w9, [x20, #0xb58]
    cbnz w9, LercDefaultSetup_1cf8
    ldrb w9, [x20, #0xb59]
    cbz w9, LercDefaultSetup_1d28
LercDefaultSetup_1cf8:
    fmov d1, #1.00000000
    fcmp d0, d1
    b.le LercDefaultSetup_1d1c
    adrp x9, LercConstant_7179140@PAGE
    ldr d2, [x9, LercConstant_7179140@PAGEOFF]
    fdiv d0, d0, d2
    fcmp d0, d1
    b.pl LercDefaultSetup_1d1c
    mov v0.16b, v1.16b
LercDefaultSetup_1d1c:
    adrp x9, LercConstant_7179140@PAGE
    ldr d1, [x9, LercConstant_7179140@PAGEOFF]
    fmin d1, d0, d1
LercDefaultSetup_1d28:
    ldr d0, [x24]
    fmul d0, d1, d0
    str d0, [x24]
    b LercDefaultSetup_19e8
LercDefaultSetup_1d38:
    adrp x9, LercConstant_71791d8@PAGE
    ldr d0, [x9, LercConstant_71791d8@PAGEOFF]
    fcmp d10, d0
    orr w9, wzr, #3
    orr w10, wzr, #2
    csel w9, w10, w9, mi
    mov w10, #0xf9f0
    str w9, [x22, x10]
    add w8, w8, #1
LercDefaultSetup_1d5c:
    cmp w8, #0x2d
    mov w9, #0x2d
    csel w8, w8, w9, lo
    cmp w8, #0xc
    orr w9, wzr, #0xc
    csel w24, w8, w9, hi
    str w24, [x22, #0xf8]
    mov x0, x24
    bl LercScaleForQuantizer
    str d0, [x22, #0x278]
    mov x0, x24
    bl LercScaleForQuantizer
    str d0, [x22, #0x270]
    sub w8, w21, #1
    mov w9, #0xfd98
    add x9, x22, x9
    add x10, x9, w8, uxtw #3
    ldr d1, [x10, #0x17c0]
    add x8, x9, w8, uxtw #2
    ldr s2, [x8, #0x17d0]
    ucvtf d2, d2
    fdiv d1, d1, d2
    adrp x8, LercConstant_7179140@PAGE
    ldr d2, [x8, LercConstant_7179140@PAGEOFF]
    fmul d3, d1, d2
    fcmp d0, d3
    b.le LercDefaultSetup_1dd0
    movi v0.2s, #4
    b LercDefaultSetup_1ddc
LercDefaultSetup_1dd0:
    fcmp d0, d1
    b.le LercDefaultSetup_1de8
    movi v0.2s, #3
LercDefaultSetup_1ddc:
    mov w8, #0xfd60
    str d0, [x22, x8]
    b LercDefaultSetup_1f60
LercDefaultSetup_1de8:
    fdiv d1, d1, d2
    fcmp d0, d1
    b.le LercDefaultSetup_1f58
    movi v0.2s, #2
    b LercDefaultSetup_1f5c
LercDefaultSetup_1dfc:
    fmov d1, #8.00000000
LercDefaultSetup_1e00:
    fcmp d10, d1
    b.mi LercDefaultSetup_1e40
    fmov d1, #20.00000000
    b LercDefaultSetup_1e20
LercDefaultSetup_1e10:
    fmov d1, #8.00000000
    fcmp d10, d1
    b.mi LercDefaultSetup_1e40
    fmov d1, #18.00000000
LercDefaultSetup_1e20:
    fcmp d10, d1
    b.mi LercDefaultSetup_1f98
    adrp x11, LercConstant_71791d8@PAGE
    ldr d1, [x11, LercConstant_71791d8@PAGEOFF]
    b LercDefaultSetup_1fd8
LercDefaultSetup_1e34:
    fmov d1, #8.00000000
    fcmp d10, d1
    b.pl LercDefaultSetup_1f8c
LercDefaultSetup_1e40:
    mov w11, #0
    cbnz w10, LercDefaultSetup_2064
    b LercDefaultSetup_2004
LercDefaultSetup_1e4c:
    ldrb w8, [x20, #0xb5a]
    cbz w8, LercDefaultSetup_1510
    ldr d1, [x22, #0xb0]
    fmul d0, d1, d0
    b LercDefaultSetup_1500
LercDefaultSetup_1e60:
    fsub d1, d1, d3
LercDefaultSetup_1e64:
    fcvtzu w9, d1
LercDefaultSetup_1e68:
    str w9, [x22, #0x164]
    ldr d1, [x22, #0x208]
    fcvtzu w10, d1
    cmp w10, #0x13
    b.hi LercDefaultSetup_1eb0
    ucvtf d1, w9
    orr w11, wzr, #0x78
    madd x11, x23, x11, x22
    ldr d0, [x11, #0x688]
    adrp x11, LercDefaultIntraBitPercentages@PAGE
    add x11, x11, LercDefaultIntraBitPercentages@PAGEOFF
    ldr s2, [x11, w10, uxtw #2]
    ucvtf d2, d2
    fmul d0, d0, d2
    adrp x10, LercConstant_7042f70@PAGE
    ldr d2, [x10, LercConstant_7042f70@PAGEOFF]
    fdiv d0, d0, d2
    b LercDefaultSetup_1f00
LercDefaultSetup_1eb0:
    fmax d0, d0, d11
    fmov d1, #-0.50000000
    fadd d0, d0, d1
    adrp x10, LercConstant_71791b0@PAGE
    ldr d1, [x10, LercConstant_71791b0@PAGEOFF]
    fmul d0, d0, d1
    adrp x10, LercConstant_7042f70@PAGE
    ldr d1, [x10, LercConstant_7042f70@PAGEOFF]
    fadd d2, d0, d1
    orr w10, wzr, #0x78
    madd x10, x23, x10, x22
    ldr d0, [x10, #0x688]
    fmul d2, d2, d0
    fdiv d1, d2, d1
    fcvtzu w10, d1
    cmp w9, w10
    b.ls LercDefaultSetup_1efc
    str w10, [x22, #0x164]
    mov x9, x10
LercDefaultSetup_1efc:
    ucvtf d1, w9
LercDefaultSetup_1f00:
    fcmp d0, d1
    b.pl LercDefaultSetup_18c8
    fcvtzu w9, d0
    str w9, [x22, #0x164]
    b LercDefaultSetup_18c8
LercDefaultSetup_1f14:
    cmp w8, #1
    cset w9, hi
    sub w8, w8, w9
    cmp w8, #5
    mov w9, #5
    csel w8, w8, w9, lo
    cbz w8, LercDefaultSetup_173c
    mov w9, #0
    ldr d0, [x24]
    adrp x10, LercConstant_7179140@PAGE
    ldr d1, [x10, LercConstant_7179140@PAGEOFF]
LercDefaultSetup_1f40:
    fmul d0, d0, d1
    add w9, w9, #1
    cmp w9, w8
    b.lo LercDefaultSetup_1f40
LercDefaultSetup_1f50:
    str d0, [x24]
    b LercDefaultSetup_173c
LercDefaultSetup_1f58:
    movi v0.2s, #1
LercDefaultSetup_1f5c:
    str d0, [x28, #0x658]
LercDefaultSetup_1f60:
    ldr x28, [sp, #0x40]
LercDefaultSetup_1f64:
    orr x8, xzr, #0x3ff0000000000000
    str x8, [x22, #0x228]
    ldrb w8, [x22, #0x74]
    cbz w8, LercDefaultSetup_2704
    mov w26, #0
    add x8, x20, #0x718
    adrp x9, LercConstant_71793e0@PAGE
    ldr q0, [x9, LercConstant_71793e0@PAGEOFF]
    str q0, [x8]
    b LercDefaultSetup_2708
LercDefaultSetup_1f8c:
    fmov d1, #18.00000000
    fcmp d10, d1
    b.pl LercDefaultSetup_1fd0
LercDefaultSetup_1f98:
    orr w11, wzr, #1
    cbnz w10, LercDefaultSetup_2064
    b LercDefaultSetup_2004
LercDefaultSetup_1fa4:
    ldr s0, [x22, #0x34]
    ucvtf s0, s0
    fmov s1, #30.00000000
    fdiv s0, s0, s1
    fmul s2, s0, s0
    adrp x10, LercConstant_7179270@PAGE
    ldr d1, [x10, LercConstant_7179270@PAGEOFF]
    b LercDefaultSetup_fa0
LercDefaultSetup_1fc4:
    ldr d0, [x24]
    fmul d0, d1, d0
    b LercDefaultSetup_2274
LercDefaultSetup_1fd0:
    adrp x11, LercConstant_71791d0@PAGE
    ldr d1, [x11, LercConstant_71791d0@PAGEOFF]
LercDefaultSetup_1fd8:
    fcmp d10, d1
    b.pl LercDefaultSetup_1fec
LercDefaultSetup_1fe0:
    orr w11, wzr, #2
    cbnz w10, LercDefaultSetup_2064
    b LercDefaultSetup_2004
LercDefaultSetup_1fec:
    ldrb w11, [x20, #0xb58]
    cbnz w11, LercDefaultSetup_1ffc
    ldrb w11, [x20, #0xb59]
    cbz w11, LercDefaultSetup_2ce8
LercDefaultSetup_1ffc:
    orr w11, wzr, #3
    cbnz w10, LercDefaultSetup_2064
LercDefaultSetup_2004:
    ldrb w10, [x20, #0xbe9]
    cbnz w10, LercDefaultSetup_2064
    fmov d1, #10.00000000
    fcmp d9, d1
    b.ls LercDefaultSetup_2038
    cbz w11, LercDefaultSetup_2038
LercDefaultSetup_201c:
    cmp w11, w9
    b.hs LercDefaultSetup_2064
    ldrb w8, [x20, #0xb58]
    cbnz w8, LercDefaultSetup_2064
    ldrb w8, [x20, #0xb59]
    cbnz w8, LercDefaultSetup_2064
    b LercDefaultSetup_2054
LercDefaultSetup_2038:
    cmp w8, #8
    b.hi LercDefaultSetup_201c
    orr w10, wzr, #1
    lsl w8, w10, w8
    mov w10, #0x189
    tst w8, w10
    b.eq LercDefaultSetup_201c
LercDefaultSetup_2054:
    adrp x8, LercConstant_7179140@PAGE
    ldr d1, [x8, LercConstant_7179140@PAGEOFF]
    fdiv d0, d0, d1
    str d0, [x24]
LercDefaultSetup_2064:
    str w11, [x28, #0x2e8]
    orr w8, wzr, #0x78
    madd x21, x23, x8, x22
    ldr d9, [x21, #0x688]
    ldr d0, [x25]
    bl LercQuantizerForScale
    add x8, x22, w0, sxtw #3
    mov w9, #0xfba8
    ldr d0, [x8, x9]
    fmul d1, d9, d0
    adrp x8, LercConstant_7042f70@PAGE
    ldr d0, [x8, LercConstant_7042f70@PAGEOFF]
    fdiv d1, d1, d0
    ldr d2, [x21, #0x688]
    fcvtzu w8, d2
    fcmp d1, #0.0
    b.pl LercDefaultSetup_20b0
    fcvtzs w9, d1
    sub w8, w8, w9, lsl #1
LercDefaultSetup_20b0:
    ucvtf d1, w8
    fadd d2, d1, d1
    fcvtzu w9, d2
    ldr w8, [x20, #0xb40]
    cmp w8, w9
    ldr x15, [sp, #0x58]
    b.ls LercDefaultSetup_20ec
    ldr w9, [x20, #0xb44]
    cmp w9, #8
    b.hi LercDefaultSetup_2aa0
    orr w10, wzr, #1
    lsl w9, w10, w9
    mov w10, #0x189
    tst w9, w10
    b.eq LercDefaultSetup_2aa0
LercDefaultSetup_20ec:
    sub w8, w15, #1
    add x9, x22, w8, uxtw #2
    mov w10, #0xfda8
    ldr w9, [x9, x10]
    cmp w9, #2
    b.lo LercDefaultSetup_2278
    mov w9, #0xfd70
    ldr d1, [x22, x9]
    mov w9, #0xfd80
    ldr d3, [x22, x9]
    mov w9, #0xfd58
    ldr d2, [x22, x9]
    cmp w26, #0x15
    b.lo LercDefaultSetup_2228
    mov w9, #0xfd78
    ldr d4, [x22, x9]
    fcmp d2, d4
    b.le LercDefaultSetup_22b4
    mov w9, #0xfd90
    ldr d3, [x22, x9]
    adrp x9, LercConstant_7179228@PAGE
    ldr d4, [x9, LercConstant_7179228@PAGEOFF]
    fcmp d3, d4
    cset w9, mi
    adrp x10, LercDefaultIntraScaleFactors@PAGE
    add x10, x10, LercDefaultIntraScaleFactors@PAGEOFF
    ldr d3, [x10, w9, uxtw #3]
    mov w9, #0xfd68
    ldr d4, [x22, x9]
    fcmp d4, d0
    ldr x28, [sp, #0x40]
    b.pl LercDefaultSetup_2188
    ldr d0, [x22, #0x228]
    fmov d5, #1.00000000
    fcmp d0, d5
    b.pl LercDefaultSetup_2188
    adrp x9, LercConstant_7179230@PAGE
    ldr d0, [x9, LercConstant_7179230@PAGEOFF]
    fmul d3, d3, d0
LercDefaultSetup_2188:
    adrp x9, LercConstant_7179160@PAGE
    ldr d0, [x9, LercConstant_7179160@PAGEOFF]
    fcmp d4, d0
    b.pl LercDefaultSetup_21b4
    ldr d0, [x22, #0x228]
    fmov d4, #1.00000000
    fcmp d0, d4
    b.pl LercDefaultSetup_21b4
    adrp x9, LercConstant_7179230@PAGE
    ldr d0, [x9, LercConstant_7179230@PAGEOFF]
    fmul d3, d3, d0
LercDefaultSetup_21b4:
    add x9, x22, x8, lsl #2
    mov w10, #0x1750
    movk w10, #1, lsl #16
    ldr w9, [x9, x10]
    cmp w9, w26
    b.hs LercDefaultSetup_21ec
    ldr d0, [x22, #0x220]
    adrp x9, LercConstant_7179238@PAGE
    ldr d4, [x9, LercConstant_7179238@PAGEOFF]
    fcmp d0, d4
    b.le LercDefaultSetup_21ec
    adrp x9, LercConstant_7179230@PAGE
    ldr d0, [x9, LercConstant_7179230@PAGEOFF]
    fdiv d3, d3, d0
LercDefaultSetup_21ec:
    fmov d0, #-1.00000000
    fadd d0, d3, d0
    fsub d2, d2, d1
    add x8, x22, x8, lsl #3
    mov w9, #0xfdb0
    ldr d3, [x8, x9]
    fsub d1, d3, d1
    fdiv d1, d2, d1
    fmul d0, d0, d1
    fmov d1, #1.00000000
    fadd d0, d0, d1
    ldr d1, [x22, #0x270]
    fdiv d0, d1, d0
    str d0, [x22, #0x270]
    b LercDefaultSetup_2308
LercDefaultSetup_2228:
    fcmp d2, d3
    b.pl LercDefaultSetup_2278
    ldr w8, [x20, #0xb44]
    cmp w8, #8
    b.hi LercDefaultSetup_2250
    orr w9, wzr, #1
    lsl w8, w9, w8
    mov w9, #0x189
    tst w8, w9
    b.ne LercDefaultSetup_2278
LercDefaultSetup_2250:
    fsub d0, d1, d2
    fdiv d0, d0, d1
    adrp x8, LercConstant_7179208@PAGE
    ldr d1, [x8, LercConstant_7179208@PAGEOFF]
    fmul d0, d0, d1
    fmov d1, #1.00000000
    fadd d0, d0, d1
    ldr d1, [x24]
    fmul d0, d0, d1
LercDefaultSetup_2274:
    str d0, [x24]
LercDefaultSetup_2278:
    add x21, x22, #0x2e8
    fmov v0.2d, #1.00000000
    str q0, [x21]
    cmp w26, #5
    ldr x28, [sp, #0x40]
    b.hi LercDefaultSetup_2314
    adrp x8, LercConstant_71793a0@PAGE
    ldr q0, [x8, LercConstant_71793a0@PAGEOFF]
    str q0, [x21]
    ldrb w8, [x22, #0x288]
    adrp x9, LercConstant_7179210@PAGE
    ldr d0, [x9, LercConstant_7179210@PAGEOFF]
    nop
    ldr d1, [x9, LercConstant_7179218@PAGEOFF]
    b LercDefaultSetup_23e0
LercDefaultSetup_22b4:
    fcmp d2, d3
    ldr x28, [sp, #0x40]
    b.pl LercDefaultSetup_2308
    ldr w8, [x20, #0xb44]
    cmp w8, #8
    b.hi LercDefaultSetup_22e0
    orr w9, wzr, #1
    lsl w8, w9, w8
    mov w9, #0x189
    tst w8, w9
    b.ne LercDefaultSetup_2308
LercDefaultSetup_22e0:
    fsub d0, d1, d2
    fdiv d0, d0, d1
    adrp x8, LercConstant_7179220@PAGE
    ldr d1, [x8, LercConstant_7179220@PAGEOFF]
    fmul d0, d0, d1
    fmov d1, #1.00000000
    fadd d0, d0, d1
    ldr d1, [x24]
    fmul d0, d0, d1
    str d0, [x24]
LercDefaultSetup_2308:
    add x21, x22, #0x2e8
    fmov v0.2d, #1.00000000
    str q0, [x21]
LercDefaultSetup_2314:
    ldr d9, [x22, #0x268]
    mov w0, #0x16
    bl LercScaleForQuantizer
    fcmp d9, d0
    cset w8, mi
    adrp x9, LercDefaultInterForwardScaleFactors@PAGE
    add x9, x9, LercDefaultInterForwardScaleFactors@PAGEOFF
    ldr d0, [x9, w8, uxtw #3]
    str d0, [x22, #0x2e8]
    mov x8, #0xa00000000000
    movk x8, #0x3fe6, lsl #48
    str x8, [x22, #0x2f0]
    ldrb w8, [x22, #0x288]
    cbz w8, LercDefaultSetup_2380
    mov x9, #0x751f
    movk x9, #0x1db5, lsl #16
    movk x9, #0x823e, lsl #32
    movk x9, #0x3ffc, lsl #48
    str x9, [x21]
    mov x9, #0xe00000000000
    movk x9, #0x3fe1, lsl #48
    str x9, [x22, #0x2f0]
    adrp x9, LercConstant_7179240@PAGE
    ldr d0, [x9, LercConstant_7179240@PAGEOFF]
    nop
    ldr d1, [x9, LercConstant_7179248@PAGEOFF]
    b LercDefaultSetup_2388
LercDefaultSetup_2380:
    adrp x9, LercConstant_7179218@PAGE
    ldr d1, [x9, LercConstant_7179218@PAGEOFF]
LercDefaultSetup_2388:
    ldr w9, [x22, #0x564]
    cmp w9, #1
    b.eq LercDefaultSetup_23b0
    cmp w9, #2
    b.ne LercDefaultSetup_23c0
    adrp x9, LercConstant_7179140@PAGE
    ldr d2, [x9, LercConstant_7179140@PAGEOFF]
    fdiv d1, d1, d2
    str d1, [x22, #0x2f0]
    b LercDefaultSetup_23c0
LercDefaultSetup_23b0:
    adrp x9, LercConstant_7179140@PAGE
    ldr d2, [x9, LercConstant_7179140@PAGEOFF]
    fmul d0, d0, d2
    str d0, [x21]
LercDefaultSetup_23c0:
    mov w9, #0xf9f8
    ldrb w9, [x22, x9]
    cbz w9, LercDefaultSetup_23e0
    adrp x9, LercConstant_7179140@PAGE
    ldr d2, [x9, LercConstant_7179140@PAGEOFF]
    fmul d0, d0, d2
    fmul d0, d0, d2
    str d0, [x21]
LercDefaultSetup_23e0:
    ldr x11, [sp, #0x58]
    add x9, x22, #0x2f8
    fmov v2.2d, #1.00000000
    str q2, [x9]
    add x10, x22, #0x308
    str q2, [x10]
    cbz w8, LercDefaultSetup_24a8
    mov x8, #0x751f
    movk x8, #0x1db5, lsl #16
    movk x8, #0x823e, lsl #32
    movk x8, #0x3ffc, lsl #48
    str x8, [x9]
    adrp x8, LercConstant_7179240@PAGE
    ldr d4, [x8, LercConstant_7179240@PAGEOFF]
    nop
    ldr d5, [x8, LercConstant_7179248@PAGEOFF]
LercDefaultSetup_2420:
    mov v2.16b, v5.16b
LercDefaultSetup_2424:
    mov v3.16b, v4.16b
LercDefaultSetup_2428:
    str d5, [x22, #0x300]
    str d4, [x22, #0x308]
    str d2, [x22, #0x310]
    ldr w8, [x20, #0xda4]
    cmp w8, #8
    b.hi LercDefaultSetup_2460
    orr w9, wzr, #1
    lsl w9, w9, w8
    mov w10, #0x189
    tst w9, w10
    b.eq LercDefaultSetup_2460
    ldr w9, [x22, #0x38]
    cmp w9, #1
    b.ne LercDefaultSetup_2474
LercDefaultSetup_2460:
    ldr d5, [x22, #0x268]
    fmul d3, d5, d0
    str d3, [x22, #0x260]
    fmul d1, d5, d1
    b LercDefaultSetup_2484
LercDefaultSetup_2474:
    ldr d0, [x22, #0x268]
    fmul d3, d0, d3
    str d3, [x22, #0x260]
    fmul d1, d0, d5
LercDefaultSetup_2484:
    str d1, [x22, #0x258]
    ldr d0, [x22, #0x230]
    adrp x9, LercConstant_71791c8@PAGE
    ldr d5, [x9, LercConstant_71791c8@PAGEOFF]
    fcmp d0, d5
    b.ne LercDefaultSetup_24f4
LercDefaultSetup_249c:
    fmul d3, d4, d3
    str d3, [x22, #0x260]
    b LercDefaultSetup_252c
LercDefaultSetup_24a8:
    cbz w11, LercDefaultSetup_25b0
    ldrb w8, [x20, #0xb58]
    cbnz w8, LercDefaultSetup_24bc
    ldrb w8, [x20, #0xb59]
    cbz w8, LercDefaultSetup_25b0
LercDefaultSetup_24bc:
    ldr w8, [x20, #0xda4]
    cmp w8, #3
    b.eq LercDefaultSetup_24cc
    cbnz w8, LercDefaultSetup_25b0
LercDefaultSetup_24cc:
    mov x8, #0x87b4
    movk x8, #0xd789, lsl #16
    movk x8, #0xf59a, lsl #32
    movk x8, #0x4001, lsl #48
    str x8, [x9]
    adrp x8, LercConstant_7179250@PAGE
    ldr d4, [x8, LercConstant_7179250@PAGEOFF]
    nop
    ldr d5, [x8, LercConstant_7179258@PAGEOFF]
    b LercDefaultSetup_2420
LercDefaultSetup_24f4:
    fcmp d0, d11
    b.ne LercDefaultSetup_2a70
LercDefaultSetup_24fc:
    mov w9, #0xf9f4
    ldr w9, [x22, x9]
    cbz w9, LercDefaultSetup_2524
    cmp w8, #8
    b.hi LercDefaultSetup_252c
    orr w9, wzr, #1
    lsl w9, w9, w8
    mov w10, #0x189
    tst w9, w10
    b.eq LercDefaultSetup_252c
LercDefaultSetup_2524:
    fmul d1, d2, d1
    str d1, [x22, #0x258]
LercDefaultSetup_252c:
    ldr d4, [x24]
    fcmp d4, d1
    fcsel d2, d1, d4, mi
    fcmp d2, d3
    fcsel d0, d3, d2, gt
    fcmp d4, d1
    b.mi LercDefaultSetup_2550
    fcmp d2, d3
    b.le LercDefaultSetup_2554
LercDefaultSetup_2550:
    str d0, [x24]
LercDefaultSetup_2554:
    fmov x9, d0
    cbz w11, LercDefaultSetup_260c
    cmp w8, #3
    b.eq LercDefaultSetup_2568
    cbnz w8, LercDefaultSetup_2620
LercDefaultSetup_2568:
    ldr d2, [x22, #0x2e0]
    adrp x10, LercConstant_7179140@PAGE
    ldr d1, [x10, LercConstant_7179140@PAGEOFF]
    fdiv d4, d2, d1
    str d4, [x22, #0x2e0]
    ldr d2, [x22, #0x2d0]
    fdiv d2, d2, d1
    str d2, [x22, #0x2d0]
    fdiv d3, d4, d1
    fdiv d5, d3, d1
    fdiv d5, d5, d1
    fdiv d5, d5, d1
    fcmp d0, d5
    b.pl LercDefaultSetup_25e8
    str d3, [x22, #0x2e0]
    fdiv d2, d2, d1
    str d2, [x22, #0x2d0]
    b LercDefaultSetup_25ec
LercDefaultSetup_25b0:
    ldrb w8, [x22, #0x52]
    cbz w8, LercDefaultSetup_2bec
    ldrb w8, [x22, #0x560]
    cbz w8, LercDefaultSetup_2b94
    mov x8, #0xa00000000000
    movk x8, #0x3ff6, lsl #48
    str x8, [x9]
    fmov d4, #4.00000000
    adrp x8, LercConstant_7179210@PAGE
    ldr d3, [x8, LercConstant_7179210@PAGEOFF]
    nop
    ldr d5, [x8, LercConstant_7179218@PAGEOFF]
    mov v2.16b, v5.16b
    b LercDefaultSetup_2428
LercDefaultSetup_25e8:
    mov v3.16b, v4.16b
LercDefaultSetup_25ec:
    ldrb w10, [x20, #0xb58]
    cbnz w10, LercDefaultSetup_25fc
    ldrb w10, [x20, #0xb59]
    cbz w10, LercDefaultSetup_260c
LercDefaultSetup_25fc:
    fdiv d3, d3, d1
    str d3, [x22, #0x2e0]
    fdiv d1, d2, d1
    str d1, [x22, #0x2d0]
LercDefaultSetup_260c:
    cmp w8, #3
    b.eq LercDefaultSetup_2618
    cbnz w8, LercDefaultSetup_2620
LercDefaultSetup_2618:
    ldr d1, [x22, #0x2d0]
    b LercDefaultSetup_2624
LercDefaultSetup_2620:
    ldr d1, [x22, #0x2c8]
LercDefaultSetup_2624:
    fcmp d0, d1
    b.pl LercDefaultSetup_2638
    str d1, [x24]
    fmov x9, d1
    mov v0.16b, v1.16b
LercDefaultSetup_2638:
    cbz w11, LercDefaultSetup_2668
    cmp w8, #3
    b.eq LercDefaultSetup_2648
    cbnz w8, LercDefaultSetup_2650
LercDefaultSetup_2648:
    ldr d1, [x22, #0x2e0]
    b LercDefaultSetup_2654
LercDefaultSetup_2650:
    ldr d1, [x22, #0x2d8]
LercDefaultSetup_2654:
    fcmp d0, d1
    b.pl LercDefaultSetup_2668
    str d1, [x24]
    fmov x9, d1
    mov v0.16b, v1.16b
LercDefaultSetup_2668:
    ldr d1, [x22, #0x248]
    fcmp d0, d1
    b.pl LercDefaultSetup_2680
    str d1, [x24]
    fmov x9, d1
    mov v0.16b, v1.16b
LercDefaultSetup_2680:
    ldr d1, [x22, #0x250]
    fcmp d0, d1
    b.le LercDefaultSetup_2698
    str d1, [x24]
    fmov x9, d1
    mov v0.16b, v1.16b
LercDefaultSetup_2698:
    ldr w8, [x22, #0x564]
    cbz w8, LercDefaultSetup_26a8
    sub w8, w8, #1
    str w8, [x22, #0x564]
LercDefaultSetup_26a8:
    ldrb w8, [x22, #0x74]
    cbz w8, LercDefaultSetup_26e8
    ldr d1, [x22, #0x200]
    add x8, x22, x11, lsl #3
    mov w10, #0x15a0
    movk w10, #1, lsl #16
    ldr d2, [x8, x10]
    fdiv d1, d1, d2
    str d1, [x20, #0x750]
    str x9, [x20, #0x758]
    mov w8, #0xf840
    ldr d1, [x22, x8]
    mov w8, #0xf848
    ldr d2, [x22, x8]
    fdiv d1, d1, d2
    str d1, [x20, #0x730]
LercDefaultSetup_26e8:
    cbz w11, LercDefaultSetup_26f4
    fcmp d0, d8
    b.ge LercDefaultSetup_26fc
LercDefaultSetup_26f4:
    bl LercQuantizerForScale
    b LercDefaultSetup_2700
LercDefaultSetup_26fc:
    bl LercThresholdQuantizerForScale
LercDefaultSetup_2700:
    mov x24, x0
LercDefaultSetup_2704:
    mov w26, #0
LercDefaultSetup_2708:
    ldr w8, [x20, #0xda4]
    cmp w8, #8
    b.hi LercDefaultSetup_29d0
    orr w9, wzr, #1
    lsl w9, w9, w8
    mov w10, #0x189
    tst w9, w10
    b.eq LercDefaultSetup_29b8
    ldr d0, [x22, #0x270]
    ldr d1, [x22, #0xb0]
    fmul d0, d0, d1
LercDefaultSetup_2734:
    str d0, [x25]
LercDefaultSetup_2738:
    adrp x8, LercUnrestrictedBitrateCommand@PAGE
    ldr d0, [x8, LercUnrestrictedBitrateCommand@PAGEOFF]
    str d0, [x28]
    ldr w8, [x22, #0x28]
    str w8, [x28, #8]
    ldr d0, [x22, #0xb0]
    adrp x8, LercConstant_7179298@PAGE
    ldr d1, [x8, LercConstant_7179298@PAGEOFF]
    fdiv d2, d1, d0
    fcvtzu w8, d2
    fcvtzu w9, d0, #8
    bfi w9, w8, #0x10, #0x10
    str w9, [x28, #0xc]
    ldr d0, [x22, #0xb8]
    fdiv d1, d1, d0
    fcvtzu w8, d1
    fcvtzu w9, d0, #8
    bfi w9, w8, #0x10, #0x10
    str w9, [x28, #0x10]
    ldr w8, [x22, #0x2c]
    mov w9, #0x87
    bfi w9, w8, #8, #8
    str w9, [x28, #0x14]
    ldr d0, [x22, #0x2b8]
    fcvtzu w8, d0
    str w8, [x28, #0x20]
    ldr d0, [x22, #0x2c0]
    fcvtzu w8, d0
    str w8, [x28, #0x24]
    mov w8, #0xe4
    movk w8, #0x11f, lsl #16
    dup v0.2s, w8
    str d0, [x28, #0x18]
    orr w8, wzr, #0x78
    madd x21, x23, x8, x22
    ldr d0, [x21, #0x688]
    fcvtzu w8, d0
    str w8, [x19, #8]
    str wzr, [x19, #0x30]
    ldrb w8, [x27, #0xbc]
    str w8, [x19, #0x18]
    ldr d0, [x22, #0x2e8]
    fcvtzu w9, d0, #0x10
    lsr w9, w9, #1
    ldr d0, [x22, #0x2f0]
    fcvtzu w10, d0, #0x10
    bfi w8, w9, #0x10, #8
    bfi w8, w10, #8, #8
    str w8, [x19, #0x18]
    ldr d0, [x22, #0x2f8]
    fcvtzu w8, d0, #0x10
    lsl w8, w8, #0x16
    and w8, w8, #0xff000000
    ldr d0, [x22, #0x300]
    fcvtzu w9, d0, #0x10
    bfi w8, w9, #0x10, #8
    ldr d0, [x22, #0x308]
    fcvtzu w9, d0, #0x10
    lsl w9, w9, #6
    bfxil w8, w9, #0, #0x10
    ldr d0, [x22, #0x310]
    fcvtzu w9, d0, #0x10
    bfxil w8, w9, #0, #8
    str w8, [x19, #0x1c]
    ldr x8, [sp, #0x50]
    str w8, [x19, #0x28]
    ldr d0, [x22, #0x228]
    fcvtzs w8, d0, #0x10
    str w8, [x19, #0x24]
    adrp x8, LercDefaultPictureCommand8@PAGE
    ldr d0, [x8, LercDefaultPictureCommand8@PAGEOFF]
    str d0, [x19]
    ldrb w8, [x22, #0xc8]
    cmp w8, #0
    orr w8, wzr, #0xc
    orr w9, wzr, #8
    csel w8, w9, w8, eq
    str w8, [x19, #4]
    ldr w8, [x20, #0xda4]
    sub w9, w8, #5
    cmp w9, #4
    b.hs LercDefaultSetup_2890
    adrp x8, LercDefaultReencodedFrameTypeWords@PAGE
    add x8, x8, LercDefaultReencodedFrameTypeWords@PAGEOFF
    ldr w8, [x8, w9, sxtw #2]
    b LercDefaultSetup_2894
LercDefaultSetup_2890:
    lsl w8, w8, #0x18
LercDefaultSetup_2894:
    ubfiz w9, w24, #0x10, #8
    orr w8, w8, w9
    ldr w9, [x27, #0xc8]
    ubfiz w9, w9, #8, #8
    orr w8, w8, w9
    ldrb w9, [x27, #0xc4]
    orr w8, w8, w9
    str w8, [x19, #0xc]
    ldr x8, [sp, #0x58]
    cbz w8, LercDefaultSetup_298c
    ldr d0, [x20, #0xb50]
    fmov d1, #0.50000000
    fadd d0, d0, d1
    fcvtzu w8, d0
LercDefaultSetup_28cc:
    ldr w9, [x20, #0xda4]
    sub w9, w9, #7
    cmp w9, #1
    b.hi LercDefaultSetup_2914
    ucvtf d0, w8
    ldr d1, [x22, #0x558]
    fmul d1, d1, d0
    adrp x8, LercConstant_7179078@PAGE
    ldr d2, [x8, LercConstant_7179078@PAGEOFF]
    fdiv d1, d1, d2
    fadd d0, d0, d1
    fcvtzu w8, d0
    cmp w8, #4
    orr w9, wzr, #4
    csel w8, w8, w9, hi
    cmp w8, #0xfc
    orr w9, wzr, #0xfc
    csel w8, w8, w9, lo
LercDefaultSetup_2914:
    orr w9, wzr, #3
    bfi w9, w8, #8, #0x18
    str w9, [x19, #0x14]
    ucvtf d0, w8
    orr w8, wzr, #0x78
    madd x8, x23, x8, x22
    str d0, [x8, #0x6d0]
    ldr w25, [x27, #0xd4]
    ldr w23, [x27, #0xcc]
    ldr w8, [x20, #0xda4]
    sub w8, w8, #7
    cmp w8, #1
    b.hi LercDefaultSetup_2970
    ldr d0, [x22, #0x268]
    bl LercQuantizerForScale
    cmp w0, #0x15
    b.lt LercDefaultSetup_2a14
    ldr d0, [x22, #0x268]
    bl LercQuantizerForScale
    cmp w0, #0x16
    b.gt LercDefaultSetup_2a10
    add w25, w25, #1
    b LercDefaultSetup_2a14
LercDefaultSetup_2970:
    ldr w8, [x22, #0x564]
    cmp w8, #2
    b.ne LercDefaultSetup_2a14
    sub w8, w25, #1
    cmp w25, #0
    csel w25, wzr, w8, eq
    b LercDefaultSetup_2a14
LercDefaultSetup_298c:
    ldr w8, [x22, #0x2c]
    cbz w8, LercDefaultSetup_29dc
    ldr w9, [x20, #0xda4]
    cmp w9, #2
    mov w8, #0x28
    csel w8, w26, w8, eq
    ldr x10, [sp, #0x50]
    cbz w10, LercDefaultSetup_2914
    cmp w9, #2
    b.ne LercDefaultSetup_29e4
    b LercDefaultSetup_2914
LercDefaultSetup_29b8:
    cmp w8, #2
    b.ne LercDefaultSetup_29d0
    ldr d0, [x22, #0x270]
    ldr d1, [x22, #0xb8]
    fdiv d0, d0, d1
    b LercDefaultSetup_2734
LercDefaultSetup_29d0:
    ldr x8, [x22, #0x270]
    str x8, [x25]
    b LercDefaultSetup_2738
LercDefaultSetup_29dc:
    ldr x8, [sp, #0x50]
    cbz w8, LercDefaultSetup_2a98
LercDefaultSetup_29e4:
    mov w8, #0xf708
    ldr d0, [x22, x8]
    mov w8, #0xf710
    ldr d1, [x22, x8]
    fdiv d0, d0, d1
    fmov d1, #0.50000000
    fadd d0, d0, d1
    fcvtzu w8, d0
    ldrb w9, [x22, #0x52]
    cbnz w9, LercDefaultSetup_28cc
    b LercDefaultSetup_2914
LercDefaultSetup_2a10:
    add w25, w25, #2
LercDefaultSetup_2a14:
    add x8, x21, #0x688
    ldr w9, [x27, #0xd8]
    ldr w10, [x22, #0x2c]
    cmp w10, #2
    b.lo LercDefaultSetup_2a38
    mov w11, #0xfd50
    ldr w11, [x22, x11]
    cmp w11, w10
    csel w9, w25, w9, eq
LercDefaultSetup_2a38:
    ldr w10, [x20, #0xda4]
    cmp w10, #2
    csel w9, w9, w25, eq
    and w10, w23, #0xf
    bfi w10, w9, #0x10, #4
    mov w9, #0x1900
    movk w9, #0x1900, lsl #16
    orr w9, w10, w9
    str w9, [x19, #0x10]
    ldr d0, [x8]
    fcvtzu w8, d0
    str w8, [x20, #0xe30]
    str xzr, [x22, #0x230]
    b LercDefaultSetup_078
LercDefaultSetup_2a70:
    ldr d0, [x22, #0x228]
    adrp x9, LercConstant_701eaa8@PAGE
    ldr d5, [x9, LercConstant_701eaa8@PAGEOFF]
    fcmp d0, d5
    b.ge LercDefaultSetup_249c
    adrp x9, LercConstant_7179268@PAGE
    ldr d4, [x9, LercConstant_7179268@PAGEOFF]
    fcmp d0, d4
    b.ls LercDefaultSetup_24fc
    b LercDefaultSetup_252c
LercDefaultSetup_2a98:
    mov w8, #0x28
    b LercDefaultSetup_2914
LercDefaultSetup_2aa0:
    ldr w9, [x20, #0xda4]
    cmp w9, #8
    b.hi LercDefaultSetup_2ac0
    orr w10, wzr, #1
    lsl w9, w10, w9
    mov w10, #0x189
    tst w9, w10
    b.ne LercDefaultSetup_20ec
LercDefaultSetup_2ac0:
    adrp x9, LercConstant_71791e8@PAGE
    ldr d2, [x9, LercConstant_71791e8@PAGEOFF]
    fmul d2, d1, d2
    fadd d2, d2, d1
    fcvtzu w9, d2
    adrp x10, LercConstant_71791f0@PAGE
    ldr d2, [x10, LercConstant_71791f0@PAGEOFF]
    fmul d2, d1, d2
    fadd d2, d2, d1
    fcvtzu w10, d2
    adrp x11, LercConstant_71791f8@PAGE
    ldr d2, [x11, LercConstant_71791f8@PAGEOFF]
    fmul d2, d1, d2
    fadd d2, d2, d1
    fcvtzu w11, d2
    adrp x12, LercConstant_7179200@PAGE
    ldr d2, [x12, LercConstant_7179200@PAGEOFF]
    fmul d2, d1, d2
    fadd d2, d2, d1
    fcvtzu w12, d2
    fmov d2, #1.75000000
    fmul d2, d1, d2
    fadd d1, d2, d1
    fcvtzu w13, d1
    ldr d2, [x22, #0x270]
    ldr d1, [x20, #0xbb0]
    fcmp d2, d1
    fcsel d1, d1, d2, gt
    ldr d3, [x22, #0x2c8]
    fcmp d1, d3
    fcsel d1, d1, d3, gt
    adrp x14, LercConstant_7179140@PAGE
    ldr d3, [x14, LercConstant_7179140@PAGEOFF]
    fmul d1, d1, d3
    fmul d4, d1, d3
    cmp w8, w9
    fcsel d1, d4, d1, hi
    fmul d4, d1, d3
    cmp w8, w10
    fcsel d1, d4, d1, hi
    fmul d4, d1, d3
    cmp w8, w11
    fcsel d1, d4, d1, hi
    fmul d4, d1, d3
    cmp w8, w12
    fcsel d1, d4, d1, hi
    fmul d3, d1, d3
    cmp w8, w13
    fcsel d1, d3, d1, hi
    fcmp d1, d2
    b.le LercDefaultSetup_20ec
    str d1, [x24]
    b LercDefaultSetup_20ec
LercDefaultSetup_2b94:
    ldr w8, [x20, #0xda4]
    sub w10, w8, #5
    cmp w10, #1
    b.hi LercDefaultSetup_2bb8
    mov x8, #0xa00000000000
    movk x8, #0x3ff6, lsl #48
    str x8, [x9]
    fmov d2, #0.31250000
    b LercDefaultSetup_2bd8
LercDefaultSetup_2bb8:
    sub w8, w8, #7
    cmp w8, #1
    b.hi LercDefaultSetup_2bec
    mov x8, #0xa00000000000
    movk x8, #0x3ff6, lsl #48
    str x8, [x9]
    adrp x8, LercConstant_7179260@PAGE
    ldr d2, [x8, LercConstant_7179260@PAGEOFF]
LercDefaultSetup_2bd8:
    adrp x8, LercConstant_7179210@PAGE
    ldr d4, [x8, LercConstant_7179210@PAGEOFF]
    nop
    ldr d5, [x8, LercConstant_7179218@PAGEOFF]
    b LercDefaultSetup_2424
LercDefaultSetup_2bec:
    ldr w8, [x22, #0x564]
    cmp w8, #0
    cset w8, eq
    mov x9, #0xa00000000000
    movk x9, #0x3ff6, lsl #48
    str x9, [x22, #0x2f8]
    adrp x9, LercDefaultInterBackwardScaleFactors@PAGE
    add x9, x9, LercDefaultInterBackwardScaleFactors@PAGEOFF
    ldr d5, [x9, w8, uxtw #3]
    adrp x8, LercConstant_7179210@PAGE
    ldr d3, [x8, LercConstant_7179210@PAGEOFF]
    fmov d2, #4.00000000
    fcsel d4, d3, d2, eq
    nop
    ldr d2, [x8, LercConstant_7179218@PAGEOFF]
    fmov d6, #0.25000000
    fcsel d2, d2, d6, eq
    b LercDefaultSetup_2428
LercDefaultSetup_2c34:
    sub w8, w8, #1
    cmp w8, #4
    orr w9, wzr, #4
    csel w21, w8, w9, lo
    cbz w21, LercDefaultSetup_2cd8
    mov w26, #0
    ldr d0, [x24]
    adrp x8, LercConstant_7179140@PAGE
    ldr d12, [x8, LercConstant_7179140@PAGEOFF]
LercDefaultSetup_2c58:
    bl LercQuantizerForScale
    cmp w0, #0x1c
    b.lt LercDefaultSetup_2cd8
    ldr d0, [x24]
    fdiv d0, d0, d12
    str d0, [x24]
    add w26, w26, #1
    cmp w26, w21
    b.lo LercDefaultSetup_2c58
    b LercDefaultSetup_2cd8
LercDefaultSetup_2c80:
    cmp w8, #7
    orr w9, wzr, #7
    csel w21, w8, w9, lo
    str wzr, [x22, #0x568]
    cbz w21, LercDefaultSetup_2cd8
    mov w26, #0
    ldr d0, [x24]
    adrp x8, LercConstant_7179140@PAGE
    ldr d12, [x8, LercConstant_7179140@PAGEOFF]
LercDefaultSetup_2ca4:
    bl LercQuantizerForScale
    cmp w0, #0x1b
    b.lt LercDefaultSetup_2cd8
    ldr d0, [x24]
    fdiv d0, d0, d12
    str d0, [x24]
    cbz w26, LercDefaultSetup_2ccc
    ldr w8, [x22, #0x568]
    add w8, w8, #1
    str w8, [x22, #0x568]
LercDefaultSetup_2ccc:
    add w26, w26, #1
    cmp w26, w21
    b.lo LercDefaultSetup_2ca4
LercDefaultSetup_2cd8:
    orr w8, wzr, #2
    str w8, [x22, #0x564]
    ldp x26, x21, [sp, #0x50]
    b LercDefaultSetup_173c
LercDefaultSetup_2ce8:
    adrp x8, LercConstant_7179140@PAGE
    ldr d1, [x8, LercConstant_7179140@PAGEOFF]
    fmul d0, d0, d1
    str d0, [x24]
    nop
    ldr d2, [x8, LercConstant_71791e0@PAGEOFF]
    fcmp d10, d2
    b.lt LercDefaultSetup_2d10
    fmul d0, d0, d1
    str d0, [x24]
LercDefaultSetup_2d10:
    orr w11, wzr, #3
    b LercDefaultSetup_2064

// 0xfffffff00870272c
// Update the multipass complexity estimate from the current frame.
LercDefaultMultiPassComplexity:
    sub sp, sp, #0x20
    stp x29, x30, [sp, #0x10]
    add x29, sp, #0x10
    cbz x1, LercDefaultMultiPassComplexity_02c
    ldr w8, [x1, #0x10]
    cmp w8, #2
    b.lo LercDefaultMultiPassComplexity_03c
    str x8, [sp]
    adrp x0, LercLogDefaultComplexityInvalidPass@PAGE
    add x0, x0, LercLogDefaultComplexityInvalidPass@PAGEOFF
    b LercDefaultMultiPassComplexity_034
LercDefaultMultiPassComplexity_02c:
    adrp x0, LercLogDefaultComplexityNullFrame@PAGE
    add x0, x0, LercLogDefaultComplexityNullFrame@PAGEOFF
LercDefaultMultiPassComplexity_034:
    bl _printf
    b LercDefaultMultiPassComplexity_10c
LercDefaultMultiPassComplexity_03c:
    sub w8, w8, #1
    mov w9, #0xfd98
    add x9, x0, x9
    add x10, x9, w8, uxtw #3
    ldr d0, [x10, #0x17c0]
    add x8, x9, w8, uxtw #2
    ldr s1, [x8, #0x17d0]
    ucvtf d1, d1
    mov w8, #0xfd60
    add x8, x0, x8
    ldr w9, [x8]
    mov w10, #0xfd64
    str w9, [x0, x10]
    fdiv d1, d0, d1
    ldr d0, [x0, #0x270]
    adrp x9, LercConstant_7179140@PAGE
    ldr d2, [x9, LercConstant_7179140@PAGEOFF]
    fmul d3, d1, d2
    fcmp d0, d3
    b.le LercDefaultMultiPassComplexity_0b8
    orr w9, wzr, #4
    str w9, [x8]
    ldr d0, [x0, #0x208]
    ldr d1, [x1, #0xc00]
    fcmp d0, d1
    fcsel d0, d1, d0, gt
    ldr d1, [x1, #0xc08]
    fcmp d0, d1
    fcsel d0, d1, d0, gt
    ldr d1, [x1, #0xc10]
    b LercDefaultMultiPassComplexity_0fc
LercDefaultMultiPassComplexity_0b8:
    fcmp d0, d1
    b.le LercDefaultMultiPassComplexity_0e0
    orr w9, wzr, #3
    str w9, [x8]
    ldr d0, [x0, #0x208]
    ldr d1, [x1, #0xc00]
    fcmp d0, d1
    fcsel d0, d1, d0, gt
    ldr d1, [x1, #0xc08]
    b LercDefaultMultiPassComplexity_0fc
LercDefaultMultiPassComplexity_0e0:
    fdiv d1, d1, d2
    fcmp d0, d1
    b.le LercDefaultMultiPassComplexity_118
    orr w9, wzr, #2
    str w9, [x8]
    ldr d0, [x0, #0x208]
    ldr d1, [x1, #0xc00]
LercDefaultMultiPassComplexity_0fc:
    fcmp d0, d1
    fcsel d0, d1, d0, gt
    mov w8, #0xfd58
    str d0, [x0, x8]
LercDefaultMultiPassComplexity_10c:
    ldp x29, x30, [sp, #0x10]
    add sp, sp, #0x20
    ret
LercDefaultMultiPassComplexity_118:
    orr w9, wzr, #1
    str w9, [x8]
    ldr x8, [x0, #0x208]
    mov w9, #0xfd58
    str x8, [x0, x9]
    b LercDefaultMultiPassComplexity_10c

// 0xfffffff00870285c
// Choose the multipass budget factor from the active block count and complexity samples.
LercDefaultMultiPassBudgetFactor:
    mov x8, #0
    add x9, x1, #0xd78
    fmov d0, xzr
LercDefaultMultiPassBudgetFactor_00c:
    ldr s1, [x9, x8]
    ucvtf d1, d1
    fadd d0, d0, d1
    add x8, x8, #4
    cmp x8, #0x20
    b.ne LercDefaultMultiPassBudgetFactor_00c
    ldrb w8, [x1, #0xbe8]
    cbz w8, LercDefaultMultiPassBudgetFactor_034
    fmov d0, #2.50000000
    ret
LercDefaultMultiPassBudgetFactor_034:
    ldrb w9, [x1, #0xbe9]
    cbz w9, LercDefaultMultiPassBudgetFactor_044
    fmov d0, #2.50000000
    b LercDefaultMultiPassBudgetFactor_10c
LercDefaultMultiPassBudgetFactor_044:
    fmov d1, #0.12500000
    fmul d0, d0, d1
    adrp x9, LercConstant_7042f70@PAGE
    ldr d1, [x9, LercConstant_7042f70@PAGEOFF]
    fmul d0, d0, d1
    ldr s1, [x0, #0xfc]
    ucvtf d1, d1
    fdiv d2, d0, d1
    adrp x9, LercConstant_71792a0@PAGE
    ldr d0, [x9, LercConstant_71792a0@PAGEOFF]
    fcmp d2, d0
    b.ge LercDefaultMultiPassBudgetFactor_0b8
    ldr d0, [x1, #0xc18]
    fmov d1, #3.00000000
    fcmp d0, d1
    b.ls LercDefaultMultiPassBudgetFactor_0c0
    adrp x9, LercConstant_70b2660@PAGE
    ldr d3, [x9, LercConstant_70b2660@PAGEOFF]
    fcmp d2, d3
    b.ge LercDefaultMultiPassBudgetFactor_0f0
    fmov d2, #4.00000000
    fmov d3, #5.00000000
    fmov d4, #8.00000000
    fcmp d0, d4
    fmov d4, #3.50000000
    fcsel d1, d1, d4, hi
    fcmp d0, d3
    fcsel d0, d2, d1, ls
    b LercDefaultMultiPassBudgetFactor_10c
LercDefaultMultiPassBudgetFactor_0b8:
    fmov d0, #6.00000000
    b LercDefaultMultiPassBudgetFactor_10c
LercDefaultMultiPassBudgetFactor_0c0:
    mov w9, #0x185
    fmov d0, #2.00000000
LercDefaultMultiPassBudgetFactor_0c8:
    ldr d1, [x1, x9, lsl #3]
    fcmp d1, d0
    b.gt LercDefaultMultiPassBudgetFactor_0f8
    add x10, x9, #1
    sub x11, x9, #0x183
    mov x9, x10
    cmp x11, #6
    b.lo LercDefaultMultiPassBudgetFactor_0c8
    sub w9, w10, #0x184
    b LercDefaultMultiPassBudgetFactor_0fc
LercDefaultMultiPassBudgetFactor_0f0:
    fmov d0, #5.00000000
    b LercDefaultMultiPassBudgetFactor_10c
LercDefaultMultiPassBudgetFactor_0f8:
    sub w9, w9, #0x184
LercDefaultMultiPassBudgetFactor_0fc:
    cmp w9, #6
    fmov d0, #5.00000000
    fmov d1, #6.00000000
    fcsel d0, d1, d0, eq
LercDefaultMultiPassBudgetFactor_10c:
    ldr d1, [x1, #0xb50]
    fmov d2, #9.00000000
    fcmp d1, d2
    ccmp w8, #0, #0, ls
    b.ne LercDefaultMultiPassBudgetFactor_13c
    ldrb w8, [x1, #0xbe9]
    cmp w8, #0
    fmov d1, #4.00000000
    fccmp d0, d1, #2, eq
    fmov d1, #1.00000000
    fadd d1, d0, d1
    fcsel d0, d1, d0, ls
LercDefaultMultiPassBudgetFactor_13c:
    ret

// 0xfffffff00870299c
// Cache the default nonreference decision by frame number.
.globl __Z25VXE380DefaultNonReferencePvS_
__Z25VXE380DefaultNonReferencePvS_:
    sub sp, sp, #0xb0
    stp d11, d10, [sp, #0x50]
    stp d9, d8, [sp, #0x60]
    stp x24, x23, [sp, #0x70]
    stp x22, x21, [sp, #0x80]
    stp x20, x19, [sp, #0x90]
    stp x29, x30, [sp, #0xa0]
    add x29, sp, #0xa0
    mov x20, x1
    cbz x1, LercDefaultNonReference_17c
    mov x19, x0
    ldr w21, [x20, #0x18]
    cbz w21, LercDefaultNonReference_03c
    ldr x8, [x20, #0x380]
    cbz x8, LercDefaultNonReference_134
LercDefaultNonReference_03c:
    ldr w9, [x20, #0x390]
    cmp w9, #0
    cset w10, ne
    ldr w8, [x19, #0xac]
    mov w11, #0xcdcd
    movk w11, #0xcdcd, lsl #16
    cmp w8, w11
    ccmp w9, #0, #4, ne
    b.eq LercDefaultNonReference_13c
    ldr d0, [x19, #0x1e8]
    ucvtf d2, w8
    fsub d1, d0, d2
    fcmp d1, #0.0
    b.le LercDefaultNonReference_084
    cbz w21, LercDefaultNonReference_1a0
    ldr d3, [x19, #0x1d8]
    fcmp d3, #0.0
    b.gt LercDefaultNonReference_1a0
LercDefaultNonReference_084:
    add x9, x19, w21, uxtb
    mov w10, #0xf8e8
    orr w11, wzr, #1
    strb w11, [x9, x10]
    ldrb w9, [x19, #0x6e]
    tbz w9, #7, LercDefaultNonReference_124
    fcvtzs w9, d1
    scvtf d2, w9
    fsub d2, d1, d2
    adrp x10, LercConstant_701ec80@PAGE
    ldr d3, [x10, LercConstant_701ec80@PAGEOFF]
    fmul d2, d2, d3
    fcvtzs w10, d2
    fmov d2, #-1.00000000
    fcmp d1, d2
    fcvtzs w11, d0
    scvtf d1, w11
    cneg w10, w10, lt
    fsub d1, d0, d1
    fmul d1, d1, d3
    fcvtzs w12, d1
    fcmp d0, d2
    cneg w12, w12, lt
    ldr d0, [x19, #0x1d8]
    fcvtzs w13, d0
    scvtf d1, w13
    fsub d1, d0, d1
    fmul d1, d1, d3
    fcvtzs w14, d1
    fcmp d0, d2
    cneg w14, w14, lt
    orr w15, wzr, #1
    stp x14, x15, [sp, #0x38]
    stp x12, x8, [sp, #0x20]
    stp x10, x11, [sp, #0x10]
    stp x21, x9, [sp]
    adrp x0, LercLogDefaultNonReferenceRateDifference@PAGE
    add x0, x0, LercLogDefaultNonReferenceRateDifference@PAGEOFF
    str x13, [sp, #0x30]
    bl _printf
LercDefaultNonReference_124:
    mov w20, #0
    mov w8, #0xf9e8
    str xzr, [x19, x8]
    b LercDefaultNonReference_17c
LercDefaultNonReference_134:
    mov w10, #0
    ldr w8, [x19, #0xac]
LercDefaultNonReference_13c:
    ldrb w9, [x19, #0x6e]
    tbz w9, #7, LercDefaultNonReference_178
    stp x8, x10, [sp, #8]
    str x21, [sp]
    adrp x0, LercLogDefaultReferenceRateAndTiming@PAGE
    add x0, x0, LercLogDefaultReferenceRateAndTiming@PAGEOFF
    bl _printf
    ldrb w8, [x19, #0x131]
    ldr x9, [x20, #0x380]
    ldr w10, [x20, #0x390]
    stp x10, x9, [sp, #0x10]
    stp x21, x8, [sp]
    adrp x0, LercLogDefaultNonReferenceTimestamp@PAGE
    add x0, x0, LercLogDefaultNonReferenceTimestamp@PAGEOFF
LercDefaultNonReference_174:
    bl _printf
LercDefaultNonReference_178:
    mov w20, #0
LercDefaultNonReference_17c:
    mov x0, x20
    ldp x29, x30, [sp, #0xa0]
    ldp x20, x19, [sp, #0x90]
    ldp x22, x21, [sp, #0x80]
    ldp x24, x23, [sp, #0x70]
    ldp d9, d8, [sp, #0x60]
    ldp d11, d10, [sp, #0x50]
    add sp, sp, #0xb0
    ret
LercDefaultNonReference_1a0:
    add x8, x19, w21, uxtb
    mov w10, #0xf8e8
    add x22, x8, x10
    ldrb w8, [x22]
    cmp w8, #0x63
    b.eq LercDefaultNonReference_568
    cbnz w8, LercDefaultNonReference_178
    ldr d1, [x19, #0x1d0]
    scvtf d3, w9
    fdiv d3, d1, d3
    fmul d8, d0, d3
    fdiv d9, d0, d2
    ldrb w8, [x19, #0x6e]
    tbz w8, #7, LercDefaultNonReference_2f4
    ldp d4, d2, [x19, #0x1d8]
    fcvtzs w8, d2
    scvtf d3, w8
    fsub d3, d2, d3
    adrp x10, LercConstant_701ec80@PAGE
    ldr d10, [x10, LercConstant_701ec80@PAGEOFF]
    fmul d3, d3, d10
    fcvtzs w10, d3
    fcvtzs w11, d0
    scvtf d3, w11
    fsub d3, d0, d3
    fmul d3, d3, d10
    fcvtzs w12, d3
    fmov d11, #-1.00000000
    fcmp d2, d11
    cneg w10, w10, lt
    fcmp d0, d11
    cneg w12, w12, lt
    fcvtzs w13, d1
    scvtf d0, w13
    fsub d0, d1, d0
    fmul d0, d0, d10
    fcvtzs w14, d0
    fcmp d1, d11
    cneg w14, w14, lt
    fcvtzs w15, d4
    scvtf d0, w15
    fsub d0, d4, d0
    fmul d0, d0, d10
    fcvtzs w16, d0
    fcmp d4, d11
    cneg w16, w16, lt
    stp x12, x9, [sp, #0x20]
    stp x10, x11, [sp, #0x10]
    stp x21, x8, [sp]
    stp x13, x14, [sp, #0x30]
    adrp x0, LercLogDefaultAverageReferenceRate@PAGE
    add x0, x0, LercLogDefaultAverageReferenceRate@PAGEOFF
    stp x15, x16, [sp, #0x40]
    bl _printf
    fcvtzs w8, d9
    scvtf d0, w8
    fsub d0, d9, d0
    fmul d0, d0, d10
    fcvtzs w9, d0
    fcmp d9, d11
    mov w10, #0xf9e8
    ldr d0, [x19, x10]
    fcvtzs w10, d0
    scvtf d1, w10
    cneg w9, w9, lt
    fsub d1, d0, d1
    fmul d1, d1, d10
    fcvtzs w11, d1
    fcmp d0, d11
    cneg w11, w11, lt
    fcvtzs w12, d8
    scvtf d0, w12
    fsub d0, d8, d0
    fmul d0, d0, d10
    fcvtzs w13, d0
    fcmp d8, d11
    cneg w13, w13, lt
    ldr x14, [x20, #0x380]
    stp x13, x14, [sp, #0x30]
    stp x11, x12, [sp, #0x20]
    stp x9, x10, [sp, #0x10]
    adrp x0, LercLogDefaultFramesBetweenDrops@PAGE
    add x0, x0, LercLogDefaultFramesBetweenDrops@PAGEOFF
    stp x21, x8, [sp]
    bl _printf
LercDefaultNonReference_2f4:
    ldr w8, [x20, #0xda4]
    cmp w8, #8
    b.hi LercDefaultNonReference_3e0
    orr w9, wzr, #1
    lsl w9, w9, w8
    mov w10, #0x189
    tst w9, w10
    b.eq LercDefaultNonReference_398
    ldrb w8, [x19, #0x6e]
    tbz w8, #7, LercDefaultNonReference_32c
    str x21, [sp]
    adrp x0, LercLogDefaultNonReferenceIntra@PAGE
    add x0, x0, LercLogDefaultNonReferenceIntra@PAGEOFF
    bl _printf
LercDefaultNonReference_32c:
    orr w8, wzr, #1
    strb w8, [x22]
    cbz w21, LercDefaultNonReference_348
    mov w8, #0xf9e8
    ldr d0, [x19, x8]
    fsub d0, d0, d9
    str d0, [x19, x8]
LercDefaultNonReference_348:
    ldrb w8, [x19, #0x6e]
    tbz w8, #7, LercDefaultNonReference_37c
    ldrb w8, [x22]
    adrp x9, LercLogDefaultDropped@PAGE
    add x9, x9, LercLogDefaultDropped@PAGEOFF
    adrp x10, LercLogDefaultKept@PAGE
    add x10, x10, LercLogDefaultKept@PAGEOFF
    cmp w8, #1
    csel x8, x10, x9, eq
    str x8, [sp]
    adrp x0, LercLogDefaultNonReferenceDecision@PAGE
    add x0, x0, LercLogDefaultNonReferenceDecision@PAGEOFF
    bl _printf
LercDefaultNonReference_37c:
    mov w8, #0xf9e8
    add x8, x19, x8
    ldr d0, [x8]
    mov w20, #0
    cbz w21, LercDefaultNonReference_3d0
    fadd d0, d8, d0
    b LercDefaultNonReference_3d8
LercDefaultNonReference_398:
    tst w9, #0x60
    b.eq LercDefaultNonReference_3b4
    ldrb w8, [x19, #0x6e]
    tbnz w8, #7, LercDefaultNonReference_3f4
    mov w20, #0
    strb wzr, [x22]
    b LercDefaultNonReference_17c
LercDefaultNonReference_3b4:
    cmp w8, #2
    b.ne LercDefaultNonReference_3e0
    ldrb w8, [x19, #0x6e]
    tbnz w8, #7, LercDefaultNonReference_520
    mov w8, #0x63
    strb w8, [x22]
    b LercDefaultNonReference_558
LercDefaultNonReference_3d0:
    fmov d1, #1.00000000
    fadd d0, d0, d1
LercDefaultNonReference_3d8:
    str d0, [x8]
    b LercDefaultNonReference_17c
LercDefaultNonReference_3e0:
    ldrb w8, [x19, #0x6e]
    tbnz w8, #7, LercDefaultNonReference_420
    mov w8, #0xf9e8
    add x23, x19, x8
    b LercDefaultNonReference_4ac
LercDefaultNonReference_3f4:
    str x21, [sp]
    adrp x0, LercLogDefaultNonReferencePendingInter@PAGE
    add x0, x0, LercLogDefaultNonReferencePendingInter@PAGEOFF
    bl _printf
    mov w20, #0
    ldr w8, [x19, #0x6c]
    strb wzr, [x22]
    tbz w8, #0x17, LercDefaultNonReference_17c
    adrp x0, LercLogDefaultNonReferenceUndefined@PAGE
    add x0, x0, LercLogDefaultNonReferenceUndefined@PAGEOFF
    b LercDefaultNonReference_174
LercDefaultNonReference_420:
    fcvtzs w8, d9
    scvtf d0, w8
    fsub d0, d9, d0
    adrp x9, LercConstant_701ec80@PAGE
    ldr d1, [x9, LercConstant_701ec80@PAGEOFF]
    fmul d0, d0, d1
    fcvtzs w9, d0
    fmov d0, #-1.00000000
    fcmp d9, d0
    mov w10, #0xf9e8
    add x23, x19, x10
    ldr d2, [x23]
    fcvtzs w10, d2
    scvtf d3, w10
    cneg w9, w9, lt
    fsub d3, d2, d3
    fmul d3, d3, d1
    fcvtzs w11, d3
    fcmp d2, d0
    cneg w11, w11, lt
    fsub d2, d9, d2
    fcvtzs w12, d2
    scvtf d3, w12
    fsub d3, d2, d3
    fmul d1, d3, d1
    fcvtzs w13, d1
    fcmp d2, d0
    cneg w13, w13, lt
    stp x9, x10, [sp, #0x10]
    stp x21, x8, [sp]
    stp x11, x12, [sp, #0x20]
    adrp x0, LercLogDefaultNonReferenceDropBalance@PAGE
    add x0, x0, LercLogDefaultNonReferenceDropBalance@PAGEOFF
    str x13, [sp, #0x30]
    bl _printf
LercDefaultNonReference_4ac:
    ldr d0, [x23]
    fcmp d0, d9
    cset w20, lt
    b.ge LercDefaultNonReference_4c8
    mov w8, #0x63
    strb w8, [x22]
    b LercDefaultNonReference_4dc
LercDefaultNonReference_4c8:
    orr w8, wzr, #1
    strb w8, [x22]
    ldr d0, [x23]
    fsub d0, d0, d9
    str d0, [x23]
LercDefaultNonReference_4dc:
    ldrb w8, [x19, #0x6e]
    tbz w8, #7, LercDefaultNonReference_510
    ldrb w8, [x22]
    adrp x9, LercLogDefaultDropped@PAGE
    add x9, x9, LercLogDefaultDropped@PAGEOFF
    adrp x10, LercLogDefaultKept@PAGE
    add x10, x10, LercLogDefaultKept@PAGEOFF
    cmp w8, #1
    csel x8, x10, x9, eq
    str x8, [sp]
    adrp x0, LercLogDefaultNonReferenceDecision@PAGE
    add x0, x0, LercLogDefaultNonReferenceDecision@PAGEOFF
    bl _printf
LercDefaultNonReference_510:
    ldr d0, [x23]
    fadd d0, d8, d0
    str d0, [x23]
    b LercDefaultNonReference_17c
LercDefaultNonReference_520:
    str x21, [sp]
    adrp x0, LercLogDefaultNonReferenceB@PAGE
    add x0, x0, LercLogDefaultNonReferenceB@PAGEOFF
    bl _printf
    ldr w8, [x19, #0x6c]
    mov w9, #0x63
    strb w9, [x22]
    tbz w8, #0x17, LercDefaultNonReference_558
    adrp x8, LercLogDefaultDropped@PAGE
    add x8, x8, LercLogDefaultDropped@PAGEOFF
    str x8, [sp]
    adrp x0, LercLogDefaultNonReferenceDecision@PAGE
    add x0, x0, LercLogDefaultNonReferenceDecision@PAGEOFF
    bl _printf
LercDefaultNonReference_558:
    mov w8, #0xf9e8
    ldr d0, [x19, x8]
    fadd d0, d8, d0
    str d0, [x19, x8]
LercDefaultNonReference_568:
    orr w20, wzr, #1
    b LercDefaultNonReference_17c

// 0xfffffff0087055ac
// Streaming FWSetUp uses the same arguments except future-frame settings.
.globl __Z24VXE380EncodeStreamingERCPvS_S_P23VXE380PictureManagementS1_Pj
__Z24VXE380EncodeStreamingERCPvS_S_P23VXE380PictureManagementS1_Pj:
    sub sp, sp, #0x80
    stp x28, x27, [sp, #0x20]
    stp x26, x25, [sp, #0x30]
    stp x24, x23, [sp, #0x40]
    stp x22, x21, [sp, #0x50]
    stp x20, x19, [sp, #0x60]
    stp x29, x30, [sp, #0x70]
    add x29, sp, #0x70
    str wzr, [x5]
    cbz x2, LercStreamingSetup_058
    mov x22, x3
    mov x19, x2
    ldr w21, [x2, #0x18]
    cbz x3, LercStreamingSetup_064
    mov x24, x4
    mov x23, x1
    mov x20, x0
    ldrb w8, [x0, #0x110]
    cbz w8, LercStreamingSetup_09c
    ldr d0, [x19, #0x380]
    scvtf d0, d0
    b LercStreamingSetup_0a0
LercStreamingSetup_058:
    adrp x0, LercLogStreamingNullFrame@PAGE
    add x0, x0, LercLogStreamingNullFrame@PAGEOFF
    b LercStreamingSetup_070
LercStreamingSetup_064:
    str x21, [sp]
    adrp x0, LercLogStreamingNullPictureCommand@PAGE
    add x0, x0, LercLogStreamingNullPictureCommand@PAGEOFF
LercStreamingSetup_070:
    bl _printf
LercStreamingSetup_074:
    mov w25, #0x65
LercStreamingSetup_078:
    mov x0, x25
    ldp x29, x30, [sp, #0x70]
    ldp x20, x19, [sp, #0x60]
    ldp x22, x21, [sp, #0x50]
    ldp x24, x23, [sp, #0x40]
    ldp x26, x25, [sp, #0x30]
    ldp x28, x27, [sp, #0x20]
    add sp, sp, #0x80
    ret
LercStreamingSetup_09c:
    ucvtf d0, w21
LercStreamingSetup_0a0:
    and x8, x21, #0xff
    orr w9, wzr, #0x78
    madd x8, x8, x9, x20
    str d0, [x8, #0x1a0]
    cbnz w21, LercStreamingSetup_0d0
    add x8, x20, #0x218
    mov x9, #-0x7788
LercStreamingSetup_0bc:
    ldr x10, [x20, #0x1a0]
    add x11, x8, x9
    str x10, [x11, #0x7788]
    adds x9, x9, #0x78
    b.ne LercStreamingSetup_0bc
LercStreamingSetup_0d0:
    ldrb w8, [x19, #0x420]
    orr w9, wzr, #0x7c00
    strb w8, [x20, x9]
    ldrb w9, [x19, #0x421]
    mov w10, #0x7c01
    strb w9, [x20, x10]
    orr w8, w9, w8
    tst w8, #0xff
    b.eq LercStreamingSetup_0f8
    str wzr, [x20, #0x120]
LercStreamingSetup_0f8:
    ldrb w8, [x20, #0xa8]
    cbz w8, LercStreamingSetup_130
    mov w8, #0x7968
    add x27, x20, x8
    ldrb w8, [x19, #0x49c]
    cbnz w8, LercStreamingSetup_118
    ldrb w9, [x19, #0x4a4]
    cbz w9, LercStreamingSetup_204
LercStreamingSetup_118:
    mov w9, #0x7bb8
    ldr w9, [x20, x9]
    cbnz w9, LercStreamingSetup_204
    cbz w8, LercStreamingSetup_174
    ldr w8, [x19, #0x4a0]
    b LercStreamingSetup_178
LercStreamingSetup_130:
    adrp x8, LercFixedQuantizerPictureCommand@PAGE
    ldr d0, [x8, LercFixedQuantizerPictureCommand@PAGEOFF]
    str d0, [x22]
    orr w8, wzr, #7
    str w8, [x24]
    ldr w8, [x20, #0x28]
    str w8, [x24, #8]
    ldr w8, [x19, #0xda4]
    cmp w8, #3
    b.hi LercStreamingSetup_64c
LercStreamingFixedQuantizerBase:
    adrp x9, LercStreamingFixedQuantizerCases@PAGE
    add x9, x9, LercStreamingFixedQuantizerCases@PAGEOFF
    ldrsw x8, [x9, x8, lsl #2]
    adr x9, LercStreamingFixedQuantizerBase
    add x8, x8, x9
    br x8
LercStreamingSetup_16c:
    add x8, x20, #0x9c
    b LercStreamingSetup_660
LercStreamingSetup_174:
    orr w8, wzr, #0x7fffffff
LercStreamingSetup_178:
    ldrb w9, [x19, #0x4a4]
    cbz w9, LercStreamingSetup_1c4
    mov x9, #0
    fmov d0, #8.00000000
LercStreamingSetup_188:
    add x10, x19, x9
    ldr d1, [x10, #0x4a8]
    fcmp d1, #0.0
    b.eq LercStreamingSetup_1b8
    ldr d2, [x10, #0x4e8]
    fcmp d2, #0.0
    b.eq LercStreamingSetup_1b8
    fmul d1, d1, d0
    fdiv d1, d1, d2
    fcvtzs w10, d1
    cmp w8, w10
    csel w8, w10, w8, gt
LercStreamingSetup_1b8:
    add x9, x9, #8
    cmp x9, #0x40
    b.ne LercStreamingSetup_188
LercStreamingSetup_1c4:
    cmp w8, #1
    b.lt LercStreamingSetup_204
    orr w9, wzr, #0x7fffffff
    cmp w8, w9
    b.eq LercStreamingSetup_204
    ldr w9, [x20, #0x150]
    scvtf d0, w9
    scvtf d1, w8
    fmul d0, d1, d0
    mov w9, #0x7968
    ldr w10, [x20, x9]
    scvtf d1, w10
    fdiv d0, d0, d1
    fcvtzs w10, d0
    str w10, [x20, #0x150]
    str w8, [x20, x9]
LercStreamingSetup_204:
    ldrb w8, [x19, #0x494]
    cbz w8, LercStreamingSetup_244
    ldrb w8, [x20, #0x84]
    cbz w8, LercStreamingSetup_244
    mov w8, #0x7bb8
    ldr w8, [x20, x8]
    cbnz w8, LercStreamingSetup_244
    ldr w8, [x19, #0x498]
    str w8, [x20, #0x34]
    ucvtf d0, w8
    ldr d1, [x20, #0x79b0]
    fmul d1, d1, d0
    str d1, [x20, #0x79a8]
    ldr d1, [x20, #0x79c0]
    fmul d0, d1, d0
    str d0, [x20, #0x79b8]
LercStreamingSetup_244:
    sub w26, w21, #1
    ldr w8, [x27, #0x250]
    cbnz w8, LercStreamingSetup_2e4
    mov x0, x20
    mov x1, x19
    bl LercStreamingFrameRate
    mov x0, x20
    mov x1, x19
    bl LercStreamingBudget
    mov x0, x20
    mov x1, x19
    bl LercStreamingLimitFrame
    cbz w0, LercStreamingSetup_2e4
    and x8, x21, #0xff
    orr w11, wzr, #0x78
    add x12, x20, #0x168
    madd x10, x8, x11, x12
    and w9, w26, #0xff
    umaddl x11, w9, w11, x12
    ldp q0, q1, [x11]
    ldp q2, q3, [x11, #0x20]
    str q0, [x10]
    ldp q0, q4, [x11, #0x40]
    ldr q5, [x11, #0x60]
    ldr x11, [x11, #0x70]
    str wzr, [x10, #8]!
    stur q2, [x10, #0x18]
    stur q3, [x10, #0x28]
    stur q1, [x10, #8]
    str x11, [x10, #0x68]
    stur q5, [x10, #0x58]
    stur q4, [x10, #0x48]
    stur q0, [x10, #0x38]
    mov x11, x10
    str wzr, [x11, #0x20]!
    ldrb w12, [x20, #0x110]
    cbz w12, LercStreamingSetup_6d8
    ldr d0, [x19, #0x380]
    scvtf d0, d0
    b LercStreamingSetup_6dc
LercStreamingSetup_2e4:
    cbz w21, LercStreamingSetup_344
    ldr w8, [x19, #0x390]
    cbz w8, LercStreamingSetup_310
    ldrb w9, [x20, #0x110]
    cbz w9, LercStreamingSetup_310
    ldr x9, [x19, #0x380]
    ldr x10, [x20, #0x138]
    sub x9, x9, x10
    scvtf d0, x9
    scvtf d1, w8
    b LercStreamingSetup_324
LercStreamingSetup_310:
    ldr x8, [x20, #0x138]
    sub x8, x21, x8
    scvtf d0, x8
    ldr s1, [x20, #0x34]
    ucvtf d1, d1
LercStreamingSetup_324:
    fdiv d0, d0, d1
    str d0, [x20, #0x148]
    orr w8, wzr, #0x100
    str w8, [x22, #0x24]
    ldr w8, [x27, #0x250]
    cbz w8, LercStreamingSetup_378
    mov x2, x21
    b LercStreamingSetup_37c
LercStreamingSetup_344:
    ldr w8, [x27, #0x250]
    ldr w25, [x20, #0xf8]
    cbz w8, LercStreamingSetup_364
    add w8, w25, #2
    cmp w25, #0x22
    mov w9, #0x23
    csel w25, w8, w9, hi
    str w25, [x20, #0xf8]
LercStreamingSetup_364:
    mov x0, x25
    bl LercScaleForQuantizer
    str d0, [x20, #0x79e8]
    str d0, [x20, #0x7bb0]
    b LercStreamingSetup_3a4
LercStreamingSetup_378:
    mov x2, x26
LercStreamingSetup_37c:
    mov x0, x20
    bl LercStreamingRecentComplexity
    mov x0, x20
    mov x1, x23
    mov x2, x19
    bl LercStreamingSelectScale
    ldr d0, [x20, #0x79e8]
    fcvtzu w8, d0, #0x10
    str w8, [x22, #0x20]
    mov w25, #0x65
LercStreamingSetup_3a4:
    adrp x8, LercUnrestrictedBitrateCommand@PAGE
    ldr d0, [x8, LercUnrestrictedBitrateCommand@PAGEOFF]
    str d0, [x24]
    ldr w8, [x27]
    str w8, [x24, #8]
    ldr d0, [x20, #0x118]
    adrp x8, LercConstant_7179298@PAGE
    ldr d1, [x8, LercConstant_7179298@PAGEOFF]
    fdiv d1, d1, d0
    fcvtzu w8, d1
    fcvtzu w9, d0, #8
    bfi w9, w8, #0x10, #0x10
    str w9, [x24, #0xc]
    mov w8, #0xcb
    movk w8, #0x11f, lsl #16
    cbz w21, LercStreamingSetup_3f8
    ldrb w9, [x20, #0x7d]
    cbz w9, LercStreamingSetup_3f4
    add w8, w8, #0x230, lsl #12
    b LercStreamingSetup_3f8
LercStreamingSetup_3f4:
    add w8, w8, #0x4b0, lsl #12
LercStreamingSetup_3f8:
    str w8, [x24, #0x18]
    adrp x8, LercStreamingWindowCommand@PAGE
    ldr d0, [x8, LercStreamingWindowCommand@PAGEOFF]
    stur d0, [x24, #0x1c]
    mov w8, #0x12
    str w8, [x24, #0x24]
    orr w8, wzr, #4
    str w8, [x22]
    mov w8, #0x79c8
    ldr w8, [x20, x8]
    str w8, [x22, #8]
    ldr w8, [x19, #0xda4]
    ubfiz w9, w25, #0x10, #8
    bfi w9, w8, #0x18, #8
    ldr w8, [x23, #0xc8]
    bfi w9, w8, #8, #8
    ldrb w8, [x23, #0xc4]
    orr w8, w9, w8
    str w8, [x22, #0xc]
    mov w8, #0x7d60
    ldr w8, [x20, x8]
    ldr w9, [x23, #0xcc]
    and w9, w9, #0xf
    bfi w9, w8, #0x10, #4
    mov w8, #0x1900
    movk w8, #0x1900, lsl #16
    orr w8, w9, w8
    str w8, [x22, #0x10]
    cbz w21, LercStreamingSetup_4d8
    ldr w8, [x27, #0x250]
    cbz w8, LercStreamingSetup_4ec
    ldr d0, [x20, #0x7cb8]
    ldr d1, [x20, #0x7cc0]
    fdiv d0, d0, d1
    and x8, x21, #0xff
    orr w9, wzr, #0x78
    madd x8, x8, x9, x20
    ldr d1, [x8, #0x1b8]
    fadd d0, d0, d1
    fmov d1, #0.50000000
    fmul d0, d0, d1
    fadd d0, d0, d1
    fcvtzu w8, d0
    cmp w8, #4
    orr w9, wzr, #4
    csel w8, w8, w9, hi
    cmp w8, #0xfc
    orr w9, wzr, #0xfc
    csel w8, w8, w9, lo
    mov w9, #0x7b08
    ldr w9, [x20, x9]
    ubfiz w8, w8, #8, #8
    bfi w8, w9, #0x10, #8
    orr w8, w8, #3
    str w8, [x22, #0x14]
    b LercStreamingSetup_5c0
LercStreamingSetup_4d8:
    mov w8, #0x2803
    str w8, [x22, #0x14]
    mov x8, #0x4044000000000000
    str x8, [x20, #0x1c0]
    b LercStreamingSetup_5c0
LercStreamingSetup_4ec:
    mov w8, #0x7aa8
    add x1, x20, x8
    mov w8, #0x7cd0
    add x3, x20, x8
    mov w8, #0x7d18
    add x4, x20, x8
    mov w8, #0x7c28
    add x5, x20, x8
    orr w2, wzr, #8
    mov x0, x26
    bl LercPredictComplexity
    str d0, [x20, #0x7cc8]
    fmov d1, xzr
    fmax d1, d0, d1
    ldr d2, [x20, #0x7cb8]
    fmov d0, #0.50000000
    fmul d2, d2, d0
    fadd d1, d1, d2
    str d1, [x20, #0x7cb8]
    ldr d2, [x20, #0x7cc0]
    fmul d2, d2, d0
    fmov d3, #1.00000000
    fadd d5, d2, d3
    str d5, [x20, #0x7cc0]
    fdiv d2, d1, d5
    fmov d3, #4.00000000
    fcmp d2, d3
    mov v4.16b, v2.16b
    b.pl LercStreamingSetup_568
    fmul d1, d5, d3
    fdiv d4, d1, d5
LercStreamingSetup_568:
    adrp x8, LercConstant_7179170@PAGE
    ldr d7, [x8, LercConstant_7179170@PAGEOFF]
    fcmp d4, d7
    mov v6.16b, v4.16b
    b.le LercStreamingSetup_584
    fmul d1, d5, d7
    fdiv d6, d1, d5
LercStreamingSetup_584:
    fcmp d2, d3
    b.mi LercStreamingSetup_594
    fcmp d4, d7
    b.le LercStreamingSetup_598
LercStreamingSetup_594:
    str d1, [x20, #0x7cb8]
LercStreamingSetup_598:
    fadd d0, d6, d0
    fcvtzu w8, d0
    orr w9, wzr, #3
    bfi w9, w8, #8, #0x18
    str w9, [x22, #0x14]
    ucvtf d0, w8
    and x8, x21, #0xff
    orr w9, wzr, #0x78
    madd x8, x8, x9, x20
    str d0, [x8, #0x1c0]
LercStreamingSetup_5c0:
    str wzr, [x22, #0x30]
    ldrb w8, [x23, #0xbc]
    mov w9, #0xb500
    movk w9, #0xb5, lsl #16
    orr w8, w8, w9
    mov w9, #0x66a1
    movk w9, #0x66a1, lsl #16
    stp w8, w9, [x22, #0x18]
    str w21, [x22, #0x28]
    ldr d0, [x20, #0x7a78]
    adrp x8, LercConstant_70662b0@PAGE
    ldr d1, [x8, LercConstant_70662b0@PAGEOFF]
    fmul d0, d0, d1
    ldr d1, [x20, #0x7a80]
    fdiv d0, d0, d1
    fcvtzu w8, d0
    str w8, [x22, #0x2c]
    mov w8, #0x1a
    str w8, [x22, #4]
    ldrb w9, [x20, #0xc8]
    cmp w9, #0
    orr w9, wzr, #0x1e
    csel w8, w8, w9, eq
    str w8, [x22, #4]
    ldrb w8, [x20, #0x74]
    cbz w8, LercStreamingSetup_078
    str xzr, [x19, #0x750]
    ldr x8, [x20, #0x79e8]
    str x8, [x19, #0x758]
    ldr x8, [x20, #0x148]
    str x8, [x19, #0x710]
    ldr w8, [x27]
    str w8, [x19, #0x818]
    str xzr, [x19, #0x688]
    b LercStreamingSetup_078
LercStreamingSetup_64c:
    add x8, x20, #0x98
    b LercStreamingSetup_660
LercStreamingSetup_654:
    add x8, x20, #0xa0
    b LercStreamingSetup_660
LercStreamingSetup_65c:
    add x8, x20, #0xa4
LercStreamingSetup_660:
    ldr w9, [x8]
    ubfiz w9, w9, #0x10, #8
    str w9, [x22, #0xc]
    ldr w25, [x8]
    ldrb w8, [x20, #0x50]
    cbz w8, LercStreamingSetup_078
    ldr w8, [x19, #0xda4]
    lsl w8, w8, #0x18
    ldr w10, [x23, #0xc8]
    bfi w8, w10, #8, #8
    ldrb w10, [x23, #0xc4]
    orr w8, w8, w10
    orr w8, w8, w9
    str w8, [x22, #0xc]
    ldr w8, [x23, #0xdc]
    ubfiz w8, w8, #0x18, #6
    ldp w10, w9, [x23, #0xd0]
    bfi w8, w9, #0x10, #4
    ldr w9, [x23, #0xcc]
    bfi w8, w10, #8, #6
    bfxil w8, w9, #0, #4
    str w8, [x22, #0x10]
    ldr w8, [x23, #0xc0]
    ldr w9, [x23, #0xe0]
    and w9, w9, #3
    bfi w9, w8, #8, #8
    str w9, [x22, #0x14]
    ldrb w8, [x23, #0xbc]
    str w8, [x22, #0x18]
    b LercStreamingSetup_078
LercStreamingSetup_6d8:
    ucvtf d0, w21
LercStreamingSetup_6dc:
    orr w12, wzr, #0x78
    add x13, x20, #0x168
    madd x8, x8, x12, x13
    str d0, [x8, #0x38]
    str wzr, [x10]
    madd x9, x9, x12, x13
    ldur q0, [x9, #0x18]
    stur q0, [x8, #0x18]
    str wzr, [x11]
    ldr x9, [x9, #0x40]
    str x9, [x8, #0x40]
    and w8, w26, #7
    mov w9, #0x7ae8
    add x9, x20, x9
    ldr w10, [x9, w8, uxtw #2]
    and x11, x21, #7
    str w10, [x9, x11, lsl #2]
    mov w9, #0x7aa8
    add x9, x20, x9
    ldr x8, [x9, w8, uxtw #3]
    str x8, [x9, x11, lsl #3]
    ldr w8, [x27, #0x254]
    add w8, w8, #1
    str w8, [x27, #0x254]
    ldr w8, [x27, #0x260]
    add w8, w8, #1
    str w8, [x27, #0x260]
    ldrb w8, [x20, #0x74]
    cbz w8, LercStreamingSetup_774
    str xzr, [x19, #0x750]
    ldr x8, [x20, #0x79e8]
    str x8, [x19, #0x758]
    ldr x8, [x20, #0x148]
    str x8, [x19, #0x710]
    mov w8, #0x7968
    ldr w8, [x20, x8]
    str w8, [x19, #0x818]
    str xzr, [x19, #0x688]
LercStreamingSetup_774:
    orr w8, wzr, #4
    str w8, [x19, #0xda4]
    ldrb w8, [x20, #0x6d]
    tbz w8, #0, LercStreamingSetup_074
    ldr w8, [x27, #0x260]
    ldr w9, [x27, #0x254]
    stp x8, x9, [sp, #8]
    str x21, [sp]
    adrp x0, LercLogStreamingConsecutiveDrops@PAGE
    add x0, x0, LercLogStreamingConsecutiveDrops@PAGEOFF
    b LercStreamingSetup_070

// 0xfffffff008705d5c
// Update instantaneous and filtered frame rates.
LercStreamingFrameRate:
    sub sp, sp, #0x60
    stp d9, d8, [sp, #0x20]
    stp x22, x21, [sp, #0x30]
    stp x20, x19, [sp, #0x40]
    stp x29, x30, [sp, #0x50]
    add x29, sp, #0x50
    mov x19, x1
    mov x20, x0
    ldr w21, [x1, #0x18]
    cbz w21, LercStreamingFrameRate_070
    ldrb w8, [x20, #0x110]
    cbz w8, LercStreamingFrameRate_070
    add w8, w21, #0xff
    and x9, x21, #0xff
    orr w10, wzr, #0x78
    add x11, x20, #0x168
    madd x9, x9, x10, x11
    ldr d0, [x9, #0x38]
    and w8, w8, #0xff
    umaddl x8, w8, w10, x11
    ldr d1, [x8, #0x38]
    fsub d8, d0, d1
    fcmp d8, #0.0
    b.ls LercStreamingFrameRate_0a4
    ldr w8, [x19, #0x390]
    scvtf d0, w8
    fdiv d1, d0, d8
    b LercStreamingFrameRate_0c8
LercStreamingFrameRate_070:
    ldr x8, [x20, #0x7970]
    str x8, [x20, #0x79a8]
    orr x9, xzr, #0x3ff0000000000000
    str x9, [x20, #0x79b0]
    str x8, [x20, #0x79b8]
    str x9, [x20, #0x79c0]
    fmov d1, x8
    add x22, x20, #0x74
    fmov d8, xzr
    fmov d3, #1.00000000
    mov v4.16b, v3.16b
    mov v2.16b, v1.16b
    b LercStreamingFrameRate_1f0
LercStreamingFrameRate_0a4:
    ldr d0, [x20, #0x7970]
    fmov d1, #10.00000000
    fmul d0, d0, d1
    fcvtzu w8, d0
    stp x21, x8, [sp]
    adrp x0, LercLogStreamingZeroTimestampDelta@PAGE
    add x0, x0, LercLogStreamingZeroTimestampDelta@PAGEOFF
    bl _printf
    ldr d1, [x20, #0x7970]
LercStreamingFrameRate_0c8:
    mov x22, x20
    ldrb w8, [x22, #0x74]!
    cbz w8, LercStreamingFrameRate_0d8
    str d1, [x19, #0x790]
LercStreamingFrameRate_0d8:
    ldr w8, [x20, #0x34]
    ucvtf d0, w8
    fcmp d1, d0
    b.le LercStreamingFrameRate_11c
    ldrb w9, [x20, #0x6c]
    tbz w9, #5, LercStreamingFrameRate_120
    fmov d0, #10.00000000
    fmul d0, d1, d0
    fcvtzu w9, d0
    stp x9, x8, [sp, #8]
    str x21, [sp]
    adrp x0, LercLogStreamingFrameRateClamped@PAGE
    add x0, x0, LercLogStreamingFrameRateClamped@PAGEOFF
    bl _printf
    ldr w8, [x20, #0x34]
    ucvtf d0, w8
    b LercStreamingFrameRate_120
LercStreamingFrameRate_11c:
    mov v0.16b, v1.16b
LercStreamingFrameRate_120:
    ldrb w9, [x20, #0x85]
    cbz w9, LercStreamingFrameRate_178
    mov w9, #0x7bc4
    ldr w9, [x20, x9]
    cmp w9, #0x15
    b.lo LercStreamingFrameRate_178
    ldrb w10, [x19, #0x422]
    cbnz w10, LercStreamingFrameRate_178
    ldrb w10, [x20, #0x6c]
    tbz w10, #5, LercStreamingFrameRate_174
    fmov d1, #10.00000000
    fmul d0, d0, d1
    fcvtzu w10, d0
    add w8, w8, w8, lsl #2
    lsl w8, w8, #1
    stp x21, x9, [sp]
    stp x10, x8, [sp, #0x10]
    adrp x0, LercLogStreamingRepeatedFrameRate@PAGE
    add x0, x0, LercLogStreamingRepeatedFrameRate@PAGEOFF
    bl _printf
    ldr w8, [x20, #0x34]
LercStreamingFrameRate_174:
    ucvtf d0, w8
LercStreamingFrameRate_178:
    ldr d1, [x20, #0x79a8]
    fmov d3, #0.50000000
    fmul d1, d1, d3
    fadd d2, d0, d1
    str d2, [x20, #0x79a8]
    ldr d1, [x20, #0x79b0]
    fmul d1, d1, d3
    fmov d3, #1.00000000
    fadd d4, d1, d3
    str d4, [x20, #0x79b0]
    ldr d1, [x20, #0x79b8]
    adrp x8, LercConstant_7179268@PAGE
    ldr d5, [x8, LercConstant_7179268@PAGEOFF]
    fmul d1, d1, d5
    fadd d1, d0, d1
    str d1, [x20, #0x79b8]
    ldr d6, [x20, #0x79c0]
    fmul d5, d6, d5
    fadd d3, d5, d3
    str d3, [x20, #0x79c0]
    fdiv d5, d2, d4
    fcmp d5, d0
    b.pl LercStreamingFrameRate_1dc
    fmul d2, d0, d4
    str d2, [x20, #0x79a8]
LercStreamingFrameRate_1dc:
    fdiv d5, d1, d3
    fcmp d5, d0
    b.pl LercStreamingFrameRate_1f0
    fmul d1, d0, d3
    str d1, [x20, #0x79b8]
LercStreamingFrameRate_1f0:
    ldrb w8, [x22]
    cbz w8, LercStreamingFrameRate_208
    fdiv d0, d2, d4
    str d0, [x19, #0x798]
    fdiv d0, d1, d3
    str d0, [x19, #0x7a0]
LercStreamingFrameRate_208:
    fdiv d0, d1, d3
    str d0, [x20, #0x7970]
    ldr w9, [x20, #0x34]
    ucvtf d1, w9
    fmov d9, #1.00000000
    fadd d1, d1, d9
    fcmp d0, d1
    b.le LercStreamingFrameRate_278
    fmov d1, #10.00000000
    fmul d0, d0, d1
    fcvtzu w8, d0
    add w9, w9, w9, lsl #2
    lsl w9, w9, #1
    ldr w10, [x19, #0x390]
    mov v0.16b, v8.16b
    cbz w10, LercStreamingFrameRate_25c
    scvtf d0, w10
    fdiv d0, d8, d0
    adrp x10, LercConstant_70662a8@PAGE
    ldr d1, [x10, LercConstant_70662a8@PAGEOFF]
    fmul d0, d0, d1
LercStreamingFrameRate_25c:
    fcvtzu w10, d0
    stp x21, x8, [sp]
    stp x9, x10, [sp, #0x10]
    adrp x0, LercLogStreamingFrameRateAboveTarget@PAGE
    add x0, x0, LercLogStreamingFrameRateAboveTarget@PAGEOFF
    bl _printf
    ldr d0, [x20, #0x7970]
LercStreamingFrameRate_278:
    fcmp d0, d9
    b.pl LercStreamingFrameRate_2c4
    fmov d1, #10.00000000
    fmul d0, d0, d1
    fcvtzu w8, d0
    ldr w9, [x19, #0x390]
    cbz w9, LercStreamingFrameRate_2a8
    scvtf d0, w9
    fdiv d0, d8, d0
    adrp x9, LercConstant_70662a8@PAGE
    ldr d1, [x9, LercConstant_70662a8@PAGEOFF]
    fmul d8, d0, d1
LercStreamingFrameRate_2a8:
    fcvtzu w9, d8
    mov w10, #0xa
    stp x21, x8, [sp]
    stp x10, x9, [sp, #0x10]
    adrp x0, LercLogStreamingFrameRateBelowMinimum@PAGE
    add x0, x0, LercLogStreamingFrameRateBelowMinimum@PAGEOFF
    bl _printf
LercStreamingFrameRate_2c4:
    ldp x29, x30, [sp, #0x50]
    ldp x20, x19, [sp, #0x40]
    ldp x22, x21, [sp, #0x30]
    ldp d9, d8, [sp, #0x20]
    add sp, sp, #0x60
    ret

// 0xfffffff008706038
// Account for frame rate, transport overhead and the transmission buffer.
LercStreamingBudget:
    sub sp, sp, #0x80
    stp x24, x23, [sp, #0x40]
    stp x22, x21, [sp, #0x50]
    stp x20, x19, [sp, #0x60]
    stp x29, x30, [sp, #0x70]
    add x29, sp, #0x70
    mov x19, x1
    mov x20, x0
    ldr w21, [x1, #0x18]
    cmp w21, #1
    b.hi LercStreamingBudget_05c
    ldr w8, [x19, #0x430]
    scvtf d0, w8
    str d0, [x20, #0x7a88]
    orr x8, xzr, #0x3ff0000000000000
    str x8, [x20, #0x7a90]
    ldr w9, [x19, #0x42c]
    scvtf d1, w9
    str d1, [x20, #0x7a98]
    str x8, [x20, #0x7aa0]
    fmov d3, #1.00000000
    mov v2.16b, v3.16b
    b LercStreamingBudget_0b4
LercStreamingBudget_05c:
    ldr d0, [x20, #0x7a88]
    fmov d3, #0.50000000
    fmul d0, d0, d3
    ldr w8, [x19, #0x430]
    scvtf d1, w8
    fadd d0, d0, d1
    str d0, [x20, #0x7a88]
    ldr d1, [x20, #0x7a90]
    fmul d1, d1, d3
    fmov d4, #1.00000000
    fadd d2, d1, d4
    str d2, [x20, #0x7a90]
    ldr d1, [x20, #0x7a98]
    fmul d1, d1, d3
    ldr w8, [x19, #0x42c]
    scvtf d5, w8
    fadd d1, d1, d5
    str d1, [x20, #0x7a98]
    ldr d5, [x20, #0x7aa0]
    fmul d3, d5, d3
    fadd d3, d3, d4
    str d3, [x20, #0x7aa0]
LercStreamingBudget_0b4:
    fdiv d0, d0, d2
    fdiv d1, d1, d3
    fadd d0, d0, d1
    fcvtzs w8, d0
    and x24, x21, #0xff
    orr w9, wzr, #0x78
    madd x9, x24, x9, x20
    str w8, [x9, #0x190]
    ldr d1, [x20, #0x7970]
    fcmp d1, #0.0
    b.eq LercStreamingBudget_0f4
    mov w8, #0x7968
    add x22, x20, x8
    ldr w8, [x22]
    scvtf d0, w8
    b LercStreamingBudget_120
LercStreamingBudget_0f4:
    fcvtzu w8, d1
    str x8, [sp]
    adrp x0, LercLogStreamingFrameRateRecovery@PAGE
    add x0, x0, LercLogStreamingFrameRateRecovery@PAGEOFF
    bl _printf
    mov w8, #0x7968
    add x22, x20, x8
    ldr w8, [x22]
    scvtf d0, w8
    ldr s1, [x20, #0x34]
    ucvtf d1, d1
LercStreamingBudget_120:
    fdiv d1, d0, d1
    fcvtzs w23, d1
    orr w9, wzr, #0x78
    madd x9, x24, x9, x20
    str w23, [x9, #0x194]
    ldr w10, [x20, #0x64]
    mul w10, w10, w23
    add w10, w10, #0x32
    mov w11, #0x851f
    movk w11, #0x51eb, lsl #16
    umull x10, w10, w11
    lsr x10, x10, #0x25
    str w10, [x9, #0x198]
    ldr w9, [x20, #0x150]
    sub w9, w9, w23
    bic w9, w9, w9, asr #31
    str w9, [x20, #0x150]
    ldr d1, [x20, #0x158]
    fmul d0, d1, d0
    fcvtzs w10, d0
    sub w10, w10, w9
    str w10, [x20, #0x154]
    cmp w10, #0
    b.gt LercStreamingBudget_1cc
    ldrb w11, [x20, #0x6c]
    tbz w11, #5, LercStreamingBudget_1cc
    adrp x11, LercConstant_7043c90@PAGE
    ldr d0, [x11, LercConstant_7043c90@PAGEOFF]
    fmul d0, d1, d0
    fcvtzu w11, d0
    ldr d0, [x20, #0x7970]
    adrp x12, LercConstant_7042f70@PAGE
    ldr d1, [x12, LercConstant_7042f70@PAGEOFF]
    fmul d0, d0, d1
    fcvtzs w12, d0
    stp x12, x23, [sp, #0x28]
    stp x21, x10, [sp]
    stp x11, x8, [sp, #0x18]
    adrp x0, LercLogStreamingTransmitBufferFull@PAGE
    add x0, x0, LercLogStreamingTransmitBufferFull@PAGEOFF
    str x9, [sp, #0x10]
    bl _printf
    ldr w10, [x20, #0x154]
LercStreamingBudget_1cc:
    bic w8, w10, w10, asr #31
    str w8, [x20, #0x154]
    ldrb w8, [x20, #0x74]
    cbz w8, LercStreamingBudget_230
    ldr d0, [x20, #0x7a88]
    ldr d1, [x20, #0x7a90]
    fdiv d0, d0, d1
    fcvtzu w8, d0
    str w8, [x19, #0x7bc]
    ldr d0, [x20, #0x7a98]
    ldr d1, [x20, #0x7aa0]
    fdiv d0, d0, d1
    fcvtzu w8, d0
    str w8, [x19, #0x7b8]
    str w23, [x19, #0xe30]
    ldr w8, [x20, #0x150]
    str w8, [x19, #0x860]
    ldr w8, [x20, #0x154]
    str w8, [x19, #0x884]
    ldr d0, [x20, #0x158]
    ldr w8, [x22]
    scvtf d1, w8
    fmul d0, d0, d1
    fcvtzs w8, d0
    str w8, [x19, #0x83c]
LercStreamingBudget_230:
    ldp x29, x30, [sp, #0x70]
    ldp x20, x19, [sp, #0x60]
    ldp x22, x21, [sp, #0x50]
    ldp x24, x23, [sp, #0x40]
    add sp, sp, #0x80
    ret

// 0xfffffff008706280
// Apply the rolling frame budgets and decide whether to drop the frame.
LercStreamingLimitFrame:
    sub sp, sp, #0xf0
    stp d9, d8, [sp, #0x80]
    stp x28, x27, [sp, #0x90]
    stp x26, x25, [sp, #0xa0]
    stp x24, x23, [sp, #0xb0]
    stp x22, x21, [sp, #0xc0]
    stp x20, x19, [sp, #0xd0]
    stp x29, x30, [sp, #0xe0]
    add x29, sp, #0xe0
    mov x25, x1
    mov x20, x0
    ldr w24, [x1, #0x18]
    and x23, x24, #0xff
    orr w8, wzr, #0x78
    madd x19, x23, x8, x0
    ldr w9, [x19, #0x198]
    ldr w10, [x0, #0x160]
    cmp w24, #3
    ccmp w10, #2, #8, hs
    b.ge LercStreamingLimitFrame_058
    mov x26, x9
    b LercStreamingLimitFrame_10c
LercStreamingLimitFrame_058:
    sxtw x10, w10
    sub w11, w24, #1
    orr w13, wzr, #2
    orr w12, wzr, #1
    mov w14, #0x851f
    movk w14, #0x51eb, lsl #16
    mov x26, x9
    adrp x15, LercStreamingBufferFloorPercentages@PAGE
    add x15, x15, LercStreamingBufferFloorPercentages@PAGEOFF
LercStreamingLimitFrame_07c:
    mov w17, #0
    mov w16, #0
    mov x0, x12
    mov x1, x11
LercStreamingLimitFrame_08c:
    and w2, w1, #0xff
    umaddl x2, w2, w8, x20
    ldr w3, [x2, #0x198]
    add w16, w3, w16
    ldr w3, [x2, #0x170]
    add w17, w3, w17
    ldr w2, [x2, #0x190]
    add w17, w17, w2
    sub w1, w1, #1
    subs x0, x0, #1
    b.ne LercStreamingLimitFrame_08c
    add w16, w16, w9
    sub w16, w16, w17
    add x17, x15, x13, lsl #2
    add x0, x15, #0x18
    cmp x13, #6
    csel x17, x0, x17, hi
    ldr w17, [x17]
    mul w17, w17, w9
    umull x17, w17, w14
    lsr x17, x17, #0x25
    cmp w16, w17
    csel w16, w17, w16, lt
    cmp w26, w16
    csel w26, w16, w26, gt
    add x16, x13, #1
    cmp x16, x24
    b.hs LercStreamingLimitFrame_10c
    add x12, x12, #1
    cmp x13, x10
    mov x13, x16
    b.lt LercStreamingLimitFrame_07c
LercStreamingLimitFrame_10c:
    ldr w8, [x20, #0x154]
    lsl w8, w8, #2
    mov w9, #0x6667
    movk w9, #0x6666, lsl #16
    smull x8, w8, w9
    lsr x9, x8, #0x3f
    asr x8, x8, #0x21
    add w21, w8, w9
    ldrb w8, [x20, #0x86]
    cbz w8, LercStreamingLimitFrame_160
    cmp w21, w26
    b.ge LercStreamingLimitFrame_1c8
    ldrb w8, [x20, #0x6d]
    tbz w8, #0, LercStreamingLimitFrame_158
    stp x21, x26, [sp, #8]
    str x24, [sp]
    adrp x0, LercLogStreamingBufferDrop@PAGE
    add x0, x0, LercLogStreamingBufferDrop@PAGEOFF
LercStreamingLimitFrame_154:
    bl _printf
LercStreamingLimitFrame_158:
    orr w0, wzr, #1
    b LercStreamingLimitFrame_a84
LercStreamingLimitFrame_160:
    orr w8, wzr, #0x78
    madd x9, x23, x8, x20
    ldr w8, [x9, #0x194]
    cmp w21, w8
    b.ge LercStreamingLimitFrame_198
    ldrb w10, [x20, #0x6c]
    tbz w10, #5, LercStreamingLimitFrame_198
    add x22, x9, #0x194
    stp x21, x8, [sp, #8]
    str x24, [sp]
    adrp x0, LercLogStreamingBufferRestriction@PAGE
    add x0, x0, LercLogStreamingBufferRestriction@PAGEOFF
    bl _printf
    ldr w8, [x22]
LercStreamingLimitFrame_198:
    mov w9, #0x46
    mul w8, w8, w9
    mov w9, #0x851f
    movk w9, #0x51eb, lsl #16
    smull x8, w8, w9
    lsr x9, x8, #0x3f
    asr x8, x8, #0x25
    add w8, w8, w9
    cmp w21, w8
    csel w21, w8, w21, lt
    cmp w21, w26
    csel w26, w21, w26, lt
LercStreamingLimitFrame_1c8:
    mov w8, #0x79c8
    add x9, x20, x8
    str w21, [x9, #0x1c]
    ldrb w8, [x20, #0x74]
    cbz w8, LercStreamingLimitFrame_1e4
    str w26, [x25, #0x6d0]
    str w21, [x25, #0x8a8]
LercStreamingLimitFrame_1e4:
    ldrb w8, [x20, #0x110]
    str x23, [sp, #0x40]
    stp x9, x24, [sp, #0x68]
    cbz w8, LercStreamingLimitFrame_864
    mov x28, #0
    add x8, x19, #0x198
    str x8, [sp, #0x58]
    cmp w24, #0x100
    orr w8, wzr, #0x100
    csel w22, w24, w8, lo
    orr w8, wzr, #0x78
    madd x8, x23, x8, x20
    add x9, x8, #0x1a0
    str x9, [sp, #0x50]
    add x8, x8, #0x194
    stur x8, [x29, #-0x68]
    sub w8, w24, #1
    str w8, [sp, #0x4c]
    fmov d8, #8.00000000
    adrp x8, LercConstant_7043c90@PAGE
    ldr d9, [x8, LercConstant_7043c90@PAGEOFF]
    str x25, [sp, #0x60]
LercStreamingLimitFrame_23c:
    add x27, x25, x28, lsl #3
    ldr d0, [x27, #0x4a8]
    fcmp d0, #0.0
    b.eq LercStreamingLimitFrame_2d4
    ldr d1, [x27, #0x4e8]
    fcmp d1, #0.0
    b.eq LercStreamingLimitFrame_2d4
    cbz w22, LercStreamingLimitFrame_2dc
    mov w23, #0
    mov w19, #0
    ldr x8, [sp, #0x50]
    ldr d3, [x8]
    ldr w8, [x25, #0x390]
    scvtf d4, w8
    orr w8, wzr, #1
    ldr w9, [sp, #0x4c]
    orr w13, wzr, #0x78
    mov w21, #0x851f
    movk w21, #0x51eb, lsl #16
LercStreamingLimitFrame_288:
    and w10, w9, #0xff
    umaddl x10, w10, w13, x20
    ldr w11, [x10, #0x194]
    add w19, w11, w19
    ldr w11, [x10, #0x170]
    add w11, w11, w23
    ldr w12, [x10, #0x190]
    add w23, w11, w12
    ldr d2, [x10, #0x1a0]
    fsub d2, d3, d2
    fdiv d2, d2, d4
    fcmp d2, d1
    b.ge LercStreamingLimitFrame_2f8
    add w10, w8, #1
    sub w9, w9, #1
    cmp w8, w22
    mov x8, x10
    b.lo LercStreamingLimitFrame_288
    b LercStreamingLimitFrame_2fc
LercStreamingLimitFrame_2d4:
    mov x21, x26
    b LercStreamingLimitFrame_850
LercStreamingLimitFrame_2dc:
    mov w19, #0
    mov w23, #0
    fmov d2, xzr
    orr w10, wzr, #1
    mov w21, #0x851f
    movk w21, #0x51eb, lsl #16
    b LercStreamingLimitFrame_2fc
LercStreamingLimitFrame_2f8:
    mov x10, x8
LercStreamingLimitFrame_2fc:
    fcvtzs w8, d0, #3
    cmp w10, #0x100
    b.eq LercStreamingLimitFrame_310
    cmp w19, w8
    b.le LercStreamingLimitFrame_368
LercStreamingLimitFrame_310:
    scvtf d3, w19
    fmul d3, d2, d3
    fdiv d3, d3, d1
    fcvtzs w9, d3
    cmp w8, w9
    b.lt LercStreamingLimitFrame_364
    ldrb w8, [x20, #0x6c]
    tbz w8, #5, LercStreamingLimitFrame_364
    fmul d0, d0, d8
    fcvtzu w8, d0
    fmul d0, d2, d9
    fcvtzu w9, d0
    fmul d0, d1, d9
    fcvtzu w10, d0
    ldr x11, [sp, #0x70]
    stp x11, x19, [sp]
    stp x9, x10, [sp, #0x18]
    str x8, [sp, #0x10]
    adrp x0, LercLogStreamingTargetExceedsGivenBits@PAGE
    add x0, x0, LercLogStreamingTargetExceedsGivenBits@PAGEOFF
    bl _printf
LercStreamingLimitFrame_364:
    mov x8, x19
LercStreamingLimitFrame_368:
    ldur x9, [x29, #-0x68]
    ldrsw x9, [x9]
    add x24, x9, w8, sxtw
    sub w19, w24, w23
    cmp w19, #0
    b.gt LercStreamingLimitFrame_3ac
    ldrb w9, [x20, #0x86]
    ldr w8, [x20, #0x6c]
    cbnz w9, LercStreamingLimitFrame_aa8
    tbz w8, #8, LercStreamingLimitFrame_3a8
    stp x24, x23, [sp, #0x10]
    ldr x8, [sp, #0x70]
    stp x8, x19, [sp]
    adrp x0, LercLogStreamingShouldDrop@PAGE
    add x0, x0, LercLogStreamingShouldDrop@PAGEOFF
    bl _printf
LercStreamingLimitFrame_3a8:
    orr w19, wzr, #1
LercStreamingLimitFrame_3ac:
    ldr x9, [sp, #0x68]
    ldr w8, [x9, #0x1c]
    cmp w8, w19
    csel w8, w19, w8, gt
    str w8, [x9, #0x1c]
    ldr w8, [x20, #0x6c]
    cbnz x28, LercStreamingLimitFrame_3cc
    tbnz w8, #0xd, LercStreamingLimitFrame_3d8
LercStreamingLimitFrame_3cc:
    cmp x28, #1
    b.ne LercStreamingLimitFrame_660
    tbz w8, #0xe, LercStreamingLimitFrame_660
LercStreamingLimitFrame_3d8:
    mov w8, #0x5a
    mul w8, w24, w8
    smull x8, w8, w21
    lsr x9, x8, #0x3f
    asr x8, x8, #0x25
    add w8, w8, w9
    cmp w19, w8
    b.le LercStreamingLimitFrame_420
    ldr x8, [sp, #0x58]
    ldr w8, [x8]
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar4@PAGE
    add x0, x0, LercLogStreamingRateBar4@PAGEOFF
    b LercStreamingLimitFrame_65c
LercStreamingLimitFrame_420:
    add w8, w24, w24, lsl #2
    lsl w8, w8, #4
    smull x8, w8, w21
    lsr x9, x8, #0x3f
    asr x8, x8, #0x25
    add w8, w8, w9
    cmp w19, w8
    b.le LercStreamingLimitFrame_468
    ldr x8, [sp, #0x58]
    ldr w8, [x8]
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar8@PAGE
    add x0, x0, LercLogStreamingRateBar8@PAGEOFF
    b LercStreamingLimitFrame_65c
LercStreamingLimitFrame_468:
    mov w8, #0x46
    mul w8, w24, w8
    smull x8, w8, w21
    lsr x9, x8, #0x3f
    asr x8, x8, #0x25
    add w8, w8, w9
    cmp w19, w8
    b.le LercStreamingLimitFrame_4b0
    ldr x8, [sp, #0x58]
    ldr w8, [x8]
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar12@PAGE
    add x0, x0, LercLogStreamingRateBar12@PAGEOFF
    b LercStreamingLimitFrame_65c
LercStreamingLimitFrame_4b0:
    orr w8, wzr, #0x3c
    mul w8, w24, w8
    smull x8, w8, w21
    lsr x9, x8, #0x3f
    asr x8, x8, #0x25
    add w8, w8, w9
    cmp w19, w8
    b.le LercStreamingLimitFrame_4f8
    ldr x8, [sp, #0x58]
    ldr w8, [x8]
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar16@PAGE
    add x0, x0, LercLogStreamingRateBar16@PAGEOFF
    b LercStreamingLimitFrame_65c
LercStreamingLimitFrame_4f8:
    cmp w24, #0
    cinc w8, w24, lt
    cmp w19, w8, asr #1
    b.le LercStreamingLimitFrame_530
    ldr x8, [sp, #0x58]
    ldr w8, [x8]
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar20@PAGE
    add x0, x0, LercLogStreamingRateBar20@PAGEOFF
    b LercStreamingLimitFrame_65c
LercStreamingLimitFrame_530:
    add w8, w24, w24, lsl #2
    lsl w8, w8, #3
    smull x8, w8, w21
    lsr x9, x8, #0x3f
    asr x8, x8, #0x25
    add w8, w8, w9
    cmp w19, w8
    b.le LercStreamingLimitFrame_578
    ldr x8, [sp, #0x58]
    ldr w8, [x8]
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar24@PAGE
    add x0, x0, LercLogStreamingRateBar24@PAGEOFF
    b LercStreamingLimitFrame_65c
LercStreamingLimitFrame_578:
    orr w8, wzr, #0x1e
    mul w8, w24, w8
    smull x8, w8, w21
    lsr x9, x8, #0x3f
    asr x8, x8, #0x25
    add w8, w8, w9
    cmp w19, w8
    b.le LercStreamingLimitFrame_5c0
    ldr x8, [sp, #0x58]
    ldr w8, [x8]
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar28@PAGE
    add x0, x0, LercLogStreamingRateBar28@PAGEOFF
    b LercStreamingLimitFrame_65c
LercStreamingLimitFrame_5c0:
    mov w8, #0x6667
    movk w8, #0x6666, lsl #16
    smull x9, w24, w8
    lsr x8, x9, #0x3f
    asr x10, x9, #0x21
    add w10, w10, w8
    cmp w19, w10
    b.le LercStreamingLimitFrame_608
    ldr x8, [sp, #0x58]
    ldr w8, [x8]
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar32@PAGE
    add x0, x0, LercLogStreamingRateBar32@PAGEOFF
    b LercStreamingLimitFrame_65c
LercStreamingLimitFrame_608:
    asr x9, x9, #0x22
    add w9, w9, w8
    ldr x8, [sp, #0x58]
    ldr w8, [x8]
    cmp w19, w9
    b.le LercStreamingLimitFrame_640
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar36@PAGE
    add x0, x0, LercLogStreamingRateBar36@PAGEOFF
    b LercStreamingLimitFrame_65c
LercStreamingLimitFrame_640:
    stp x24, x23, [sp, #0x28]
    stp x8, x19, [sp, #0x18]
    str x28, [sp]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp, #8]
    adrp x0, LercLogStreamingRateBar40@PAGE
    add x0, x0, LercLogStreamingRateBar40@PAGEOFF
LercStreamingLimitFrame_65c:
    bl _printf
LercStreamingLimitFrame_660:
    cbz w24, LercStreamingLimitFrame_674
    mov w8, #0x64
    smull x8, w19, w8
    sdiv x21, x8, x24
    b LercStreamingLimitFrame_678
LercStreamingLimitFrame_674:
    mov x21, #0
LercStreamingLimitFrame_678:
    ldr w8, [x20, #0x6c]
    cbnz x28, LercStreamingLimitFrame_68c
    tbz w8, #0xd, LercStreamingLimitFrame_68c
    cbnz w21, LercStreamingLimitFrame_69c
    b LercStreamingLimitFrame_6bc
LercStreamingLimitFrame_68c:
    cbz w21, LercStreamingLimitFrame_6b4
    cmp x28, #1
    b.ne LercStreamingLimitFrame_6b4
    tbz w8, #0xe, LercStreamingLimitFrame_6b4
LercStreamingLimitFrame_69c:
    stp x28, x21, [sp, #8]
    ldr x8, [sp, #0x70]
    str x8, [sp]
    adrp x0, LercLogStreamingDataRateLimit@PAGE
    add x0, x0, LercLogStreamingDataRateLimit@PAGEOFF
    bl _printf
LercStreamingLimitFrame_6b4:
    cmp w21, #0x3b
    b.gt LercStreamingLimitFrame_6e8
LercStreamingLimitFrame_6bc:
    orr w8, wzr, #0x3c
    subs w8, w8, w21
    cneg w8, w8, mi
    mul w8, w8, w8
    lsr w8, w8, #2
    mov w9, #0xc31
    movk w9, #0x30c3, lsl #16
    umull x8, w8, w9
    lsr x8, x8, #0x22
    add w25, w8, #1
    b LercStreamingLimitFrame_6ec
LercStreamingLimitFrame_6e8:
    mov w25, #0
LercStreamingLimitFrame_6ec:
    ldur x8, [x29, #-0x68]
    ldr w8, [x8]
    cmp w19, w8
    b.ge LercStreamingLimitFrame_738
    ldr w9, [x20, #0x6c]
    cbnz x28, LercStreamingLimitFrame_710
    tbz w9, #0xd, LercStreamingLimitFrame_710
    cbnz w25, LercStreamingLimitFrame_720
    b LercStreamingLimitFrame_738
LercStreamingLimitFrame_710:
    cbz w25, LercStreamingLimitFrame_738
    cmp x28, #1
    b.ne LercStreamingLimitFrame_738
    tbz w9, #0xe, LercStreamingLimitFrame_738
LercStreamingLimitFrame_720:
    stp x19, x8, [sp, #8]
    ldr x8, [sp, #0x70]
    str x8, [sp]
    adrp x0, LercLogStreamingDataRateBelowTarget@PAGE
    add x0, x0, LercLogStreamingDataRateBelowTarget@PAGEOFF
    bl _printf
LercStreamingLimitFrame_738:
    cmp w26, w19
    b.le LercStreamingLimitFrame_758
    ldr w8, [x20, #0x6c]
    cbnz x28, LercStreamingLimitFrame_7b0
    tbz w8, #0xd, LercStreamingLimitFrame_7b0
    mov x21, x19
    cbnz w25, LercStreamingLimitFrame_7cc
    b LercStreamingLimitFrame_810
LercStreamingLimitFrame_758:
    cbz w25, LercStreamingLimitFrame_7e8
    ldr w8, [x20, #0x6c]
    cbnz x28, LercStreamingLimitFrame_768
    tbnz w8, #0xd, LercStreamingLimitFrame_774
LercStreamingLimitFrame_768:
    cmp x28, #1
    b.ne LercStreamingLimitFrame_7f0
    tbz w8, #0xe, LercStreamingLimitFrame_7f0
LercStreamingLimitFrame_774:
    mul w8, w25, w26
    mov w9, #0x851f
    movk w9, #0x51eb, lsl #16
    smull x8, w8, w9
    lsr x9, x8, #0x3f
    asr x8, x8, #0x25
    add w8, w8, w9
    sub w21, w26, w8
    stp x21, x25, [sp, #0x10]
    ldr x8, [sp, #0x70]
    stp x8, x26, [sp]
    adrp x0, LercLogStreamingDataRateLimitChanged@PAGE
    add x0, x0, LercLogStreamingDataRateLimitChanged@PAGEOFF
    bl _printf
    b LercStreamingLimitFrame_810
LercStreamingLimitFrame_7b0:
    mov x21, x19
    cbz w25, LercStreamingLimitFrame_810
    mov x21, x19
    cmp x28, #1
    b.ne LercStreamingLimitFrame_810
    mov x21, x19
    tbz w8, #0xe, LercStreamingLimitFrame_810
LercStreamingLimitFrame_7cc:
    stp x26, x19, [sp, #8]
    str x28, [sp]
    adrp x0, LercLogStreamingDataRateLimitRaised@PAGE
    add x0, x0, LercLogStreamingDataRateLimitRaised@PAGEOFF
    bl _printf
    mov x21, x19
    b LercStreamingLimitFrame_810
LercStreamingLimitFrame_7e8:
    mov x21, x26
    b LercStreamingLimitFrame_810
LercStreamingLimitFrame_7f0:
    mul w8, w25, w26
    mov w9, #0x851f
    movk w9, #0x51eb, lsl #16
    smull x8, w8, w9
    lsr x9, x8, #0x3f
    asr x8, x8, #0x25
    add w8, w8, w9
    sub w21, w26, w8
LercStreamingLimitFrame_810:
    ldrb w8, [x20, #0x74]
    cbz w8, LercStreamingLimitFrame_84c
    add x8, x27, #0x4a8
    ldr x25, [sp, #0x60]
    add x9, x25, x28, lsl #2
    str w19, [x9, #0x6d4]
    str w23, [x9, #0x8cc]
    ldr d0, [x8]
    fcvtzs w8, d0, #3
    str w8, [x9, #0x8ec]
    ldur x8, [x29, #-0x68]
    ldr w8, [x8]
    sub w8, w24, w8
    str w8, [x9, #0x90c]
    b LercStreamingLimitFrame_850
LercStreamingLimitFrame_84c:
    ldr x25, [sp, #0x60]
LercStreamingLimitFrame_850:
    add x28, x28, #1
    mov x26, x21
    cmp x28, #8
    b.lo LercStreamingLimitFrame_23c
    b LercStreamingLimitFrame_868
LercStreamingLimitFrame_864:
    mov x21, x26
LercStreamingLimitFrame_868:
    ldr x24, [sp, #0x70]
    cbz w24, LercStreamingLimitFrame_90c
    mov w8, #0x79d0
    add x19, x20, x8
    ldr d0, [x20, #0x79d0]
    adrp x8, LercConstant_71792e0@PAGE
    ldr d9, [x8, LercConstant_71792e0@PAGEOFF]
    fmul d0, d0, d9
    scvtf d8, w21
    fadd d0, d0, d8
    orr w8, wzr, #0x78
    ldr x23, [sp, #0x40]
    madd x8, x23, x8, x20
    ldr w8, [x8, #0x190]
    scvtf d1, w8
    fsub d0, d0, d1
    str d0, [x20, #0x79d0]
    fcmp d0, #0.0
    ldr x26, [sp, #0x68]
    b.pl LercStreamingLimitFrame_8d8
    fcvtzs w9, d0
    stp x21, x8, [sp, #0x10]
    stp x24, x9, [sp]
    adrp x0, LercLogStreamingNegativeTotalFrameSize@PAGE
    add x0, x0, LercLogStreamingNegativeTotalFrameSize@PAGEOFF
    bl _printf
    str xzr, [x19]
    fmov d0, xzr
LercStreamingLimitFrame_8d8:
    mov w8, #0x79d8
    add x22, x20, x8
    ldr d1, [x20, #0x79d8]
    fmul d1, d1, d9
    fmov d2, #1.00000000
    fadd d1, d1, d2
    str d1, [x20, #0x79d8]
    fdiv d2, d0, d1
    fcmp d2, d8
    b.le LercStreamingLimitFrame_974
    fmul d0, d1, d8
    str d0, [x19]
    b LercStreamingLimitFrame_974
LercStreamingLimitFrame_90c:
    scvtf d0, w21
    orr w8, wzr, #0x78
    ldr x23, [sp, #0x40]
    madd x8, x23, x8, x20
    ldr w8, [x8, #0x190]
    scvtf d1, w8
    fsub d0, d0, d1
    mov w9, #0x79d0
    add x19, x20, x9
    str d0, [x20, #0x79d0]
    fcmp d0, #0.0
    ldr x26, [sp, #0x68]
    b.pl LercStreamingLimitFrame_960
    fcvtzs w9, d0
    stp x21, x8, [sp, #0x10]
    stp xzr, x9, [sp]
    adrp x0, LercLogStreamingNegativeTotalFrameSize@PAGE
    add x0, x0, LercLogStreamingNegativeTotalFrameSize@PAGEOFF
    bl _printf
    str xzr, [x19]
    fmov d0, xzr
LercStreamingLimitFrame_960:
    mov w8, #0x79d8
    add x22, x20, x8
    orr x8, xzr, #0x3ff0000000000000
    str x8, [x20, #0x79d8]
    fmov d1, #1.00000000
LercStreamingLimitFrame_974:
    fdiv d0, d0, d1
    fcvtzs w8, d0
    str w8, [x26]
    cmp w8, #0
    b.gt LercStreamingLimitFrame_9a0
    stp x24, x8, [sp]
    adrp x0, LercLogStreamingNonpositiveFrameSize@PAGE
    add x0, x0, LercLogStreamingNonpositiveFrameSize@PAGEOFF
    bl _printf
    orr w8, wzr, #1
    str w8, [x26]
LercStreamingLimitFrame_9a0:
    orr w8, wzr, #0x78
    madd x8, x23, x8, x20
    ldr w8, [x8, #0x194]
    scvtf d0, w8
    ldr d1, [x20, #0x7988]
    fmul d1, d1, d0
    fcvtzs w8, d1
    str w8, [x26, #0x18]
    ldrb w10, [x20, #0x85]
    cmp w24, #5
    b.lo LercStreamingLimitFrame_9f8
    cbz w10, LercStreamingLimitFrame_9f8
    mov w9, #0x7bc4
    ldr w9, [x20, x9]
    cmp w9, #5
    b.lo LercStreamingLimitFrame_9f4
    scvtf d1, w8
    fmov d2, #2.50000000
    fmul d1, d1, d2
    fcvtzs w8, d1
    str w8, [x26, #0x18]
LercStreamingLimitFrame_9f4:
    orr w10, wzr, #1
LercStreamingLimitFrame_9f8:
    orr w9, wzr, #0x78
    madd x9, x23, x9, x20
    ldr w9, [x9, #0x190]
    sub w8, w8, w9
    bic w8, w8, w8, asr #31
    str w8, [x26, #0x18]
    cbz w10, LercStreamingLimitFrame_a2c
    mov w10, #0x7bc4
    ldr w10, [x20, x10]
    cmp w10, #5
    b.lo LercStreamingLimitFrame_a2c
    ldr w10, [x26, #0x1c]
    b LercStreamingLimitFrame_a48
LercStreamingLimitFrame_a2c:
    ldr w10, [x26, #0x1c]
    ldr d1, [x20, #0x7990]
    fmul d0, d1, d0
    fcvtzs w11, d0
    cmp w10, w11
    csel w10, w11, w10, gt
    str w10, [x26, #0x1c]
LercStreamingLimitFrame_a48:
    sub w9, w10, w9
    bic w9, w9, w9, asr #31
    str w9, [x26, #0x1c]
    ldrb w10, [x20, #0x74]
    cbz w10, LercStreamingLimitFrame_a80
    mov w0, #0
    str w21, [x25, #0x6c4]
    ldr d0, [x19]
    ldr d1, [x22]
    fdiv d0, d0, d1
    str d0, [x25, #0x6c8]
    str w8, [x25, #0x6f4]
    str w9, [x25, #0x6f8]
    b LercStreamingLimitFrame_a84
LercStreamingLimitFrame_a80:
    mov w0, #0
LercStreamingLimitFrame_a84:
    ldp x29, x30, [sp, #0xe0]
    ldp x20, x19, [sp, #0xd0]
    ldp x22, x21, [sp, #0xc0]
    ldp x24, x23, [sp, #0xb0]
    ldp x26, x25, [sp, #0xa0]
    ldp x28, x27, [sp, #0x90]
    ldp d9, d8, [sp, #0x80]
    add sp, sp, #0xf0
    ret
LercStreamingLimitFrame_aa8:
    tbz w8, #8, LercStreamingLimitFrame_158
    stp x24, x23, [sp, #0x10]
    ldr x8, [sp, #0x70]
    stp x8, x19, [sp]
    adrp x0, LercLogStreamingWillDrop@PAGE
    add x0, x0, LercLogStreamingWillDrop@PAGEOFF
    b LercStreamingLimitFrame_154

// 0xfffffff008706d44
// Weight the most recent complexity and bits-per-complexity samples.
LercStreamingRecentComplexity:
    add w8, w2, #1
    cmp w8, #0xa
    mov w8, #0xa
    csinc w8, w8, w2, hs
    cbz w8, LercStreamingRecentComplexity_0cc
    mov x9, #0
    mov w10, #0x7c02
    ldrb w10, [x0, x10]
    mov w11, #0x7c03
    add x11, x0, x11
    mov w12, w8
    movi v0.16b, #0
    fmov d1, xzr
    orr w13, wzr, #0x78
    adrp x14, LercStreamingComplexityWeights@PAGE
    add x14, x14, LercStreamingComplexityWeights@PAGEOFF
    fmov d2, xzr
    adrp x15, LercStreamingForcedComplexityWeights@PAGE
    add x15, x15, LercStreamingForcedComplexityWeights@PAGEOFF
    b LercStreamingRecentComplexity_064
LercStreamingRecentComplexity_050:
    and w16, w2, #0xff
    umaddl x17, w16, w13, x0
    ldr d4, [x17, #0x1a8]
    ldr d3, [x14, x9, lsl #3]
    b LercStreamingRecentComplexity_080
LercStreamingRecentComplexity_064:
    cbnz w10, LercStreamingRecentComplexity_070
    ldrb w16, [x11]
    cbz w16, LercStreamingRecentComplexity_050
LercStreamingRecentComplexity_070:
    and w16, w2, #0xff
    umaddl x17, w16, w13, x0
    ldr d4, [x17, #0x1a8]
    ldr d3, [x15, x9, lsl #3]
LercStreamingRecentComplexity_080:
    fmul d4, d4, d3
    madd x16, x16, x13, x0
    ldr q5, [x16, #0x180]
    ext v5.16b, v5.16b, v5.16b, #8
    fmul v5.2d, v5.2d, v3.d[0]
    fadd v0.2d, v0.2d, v5.2d
    fadd d1, d1, d3
    fadd d2, d2, d4
    add x9, x9, #1
    sub w2, w2, #1
    cmp x9, x12
    b.lo LercStreamingRecentComplexity_064
    cbz w8, LercStreamingRecentComplexity_0cc
    fdiv d2, d2, d1
    str d2, [x0, #0x7a00]
    dup v1.2d, v1.d[0]
    fdiv v0.2d, v0.2d, v1.2d
    str q0, [x0, #0x79f0]
    ret
LercStreamingRecentComplexity_0cc:
    stp x29, x30, [sp, #-0x10]!
    mov x29, sp
    adrp x0, LercLogStreamingEmptyComplexityHistory@PAGE
    add x0, x0, LercLogStreamingEmptyComplexityHistory@PAGEOFF
    bl _printf
    ldp x29, x30, [sp], #0x10
    ret

// 0xfffffff008706e2c
// Select a scale for the first encode or reencode.
LercStreamingSelectScale:
    stp d11, d10, [sp, #-0x50]!
    stp d9, d8, [sp, #0x10]
    stp x22, x21, [sp, #0x20]
    stp x20, x19, [sp, #0x30]
    stp x29, x30, [sp, #0x40]
    add x29, sp, #0x40
    mov x21, x2
    mov x20, x1
    mov x19, x0
    ldr w22, [x2, #0x18]
    mov w8, #0x79c8
    ldr w8, [x0, x8]
    scvtf d8, w8
    ldrb w8, [x0, #0x7d]
    cbnz w8, LercStreamingSelectScale_068
    adrp x8, LercConstant_7042f70@PAGE
    ldr d0, [x8, LercConstant_7042f70@PAGEOFF]
    ldrb w8, [x19, #0xc8]
    cbz w8, LercStreamingSelectScale_058
    adrp x8, LercConstant_7179160@PAGE
    ldr d1, [x8, LercConstant_7179160@PAGEOFF]
    b LercStreamingSelectScale_060
LercStreamingSelectScale_058:
    adrp x8, LercConstant_7179148@PAGE
    ldr d1, [x8, LercConstant_7179148@PAGEOFF]
LercStreamingSelectScale_060:
    fmul d1, d8, d1
    fdiv d8, d1, d0
LercStreamingSelectScale_068:
    mov w8, #0x7bb8
    ldr w8, [x19, x8]
    cbz w8, LercStreamingSelectScale_0ec
    ldr w8, [x21, #0xda4]
    cmp w8, #8
    orr w9, wzr, #1
    lsl w8, w9, w8
    mov w9, #0x189
    and w8, w8, w9
    ccmp w8, #0, #4, ls
    b.eq LercStreamingSelectScale_170
    ldr d0, [x19, #0x7a38]
    mov w8, #0x7a68
    add x0, x19, x8
    mov w8, #0x7a70
    add x1, x19, x8
    fmov d1, xzr
    bl LercUpdateComplexity
    and x8, x22, #0xff
    orr w9, wzr, #0x78
    madd x8, x8, x9, x19
    ldr d1, [x8, #0x1a8]
    adrp x8, LercConstant_71792e8@PAGE
    ldr d2, [x8, LercConstant_71792e8@PAGEOFF]
    fmul d1, d1, d2
    ldr d2, [x19, #0x7a00]
    nop
    ldr d3, [x8, LercConstant_71792f0@PAGEOFF]
    fmul d2, d2, d3
    fadd d1, d1, d2
    fdiv d1, d8, d1
    fdiv d0, d0, d1
    b LercStreamingSelectScale_320
LercStreamingSelectScale_0ec:
    cbz w22, LercStreamingSelectScale_164
    ldr d0, [x19, #0x79f0]
    fmov d1, #5.00000000
    fcmp d0, d1
    b.ls LercStreamingSelectScale_1d0
    mov w8, #0x7bc0
    ldr w8, [x19, x8]
    mov w9, #0x7a00
    add x9, x19, x9
    sub w10, w22, #1
    and w10, w10, #0xff
    orr w11, wzr, #0x78
    umaddl x10, w10, w11, x19
    add x10, x10, #0x1a8
    cmp w8, #1
    csel x8, x9, x10, ne
    ldr d1, [x8]
    fdiv d1, d8, d1
    fdiv d8, d0, d1
    ldrb w8, [x19, #0x85]
    cbz w8, LercStreamingSelectScale_1e0
    ldrb w8, [x21, #0x422]
    cbz w8, LercStreamingSelectScale_1e0
    adrp x8, LercConstant_7179140@PAGE
    ldr d0, [x8, LercConstant_7179140@PAGEOFF]
    ldrb w8, [x19, #0xc8]
    fdiv d8, d8, d0
    cbz w8, LercStreamingSelectScale_1e0
    fdiv d8, d8, d0
    b LercStreamingSelectScale_1e0
LercStreamingSelectScale_164:
    ldr w0, [x19, #0xf8]
    bl LercScaleForQuantizer
    b LercStreamingSelectScale_320
LercStreamingSelectScale_170:
    ldr d9, [x19, #0x7bb0]
    orr w8, wzr, #2
    adrp x9, LercConstant_7179140@PAGE
    ldr d10, [x9, LercConstant_7179140@PAGEOFF]
LercStreamingSelectScale_180:
    fmul d9, d9, d10
    subs w8, w8, #1
    b.ne LercStreamingSelectScale_180
    ldr d0, [x19, #0x79f0]
    fmov d1, #5.00000000
    fcmp d0, d1
    b.ls LercStreamingSelectScale_25c
    ldr d0, [x19, #0x7a40]
    mov w8, #0x7a68
    add x0, x19, x8
    mov w8, #0x7a70
    add x1, x19, x8
    fmov d1, xzr
    bl LercUpdateComplexity
    mov w8, #0x7bc4
    ldr w8, [x19, x8]
    cmp w8, #5
    b.lo LercStreamingSelectScale_264
    ldr d1, [x19, #0x7a48]
    b LercStreamingSelectScale_27c
LercStreamingSelectScale_1d0:
    ldr d0, [x19, #0x7bb0]
    adrp x8, LercConstant_7179140@PAGE
    ldr d1, [x8, LercConstant_7179140@PAGEOFF]
    fdiv d8, d0, d1
LercStreamingSelectScale_1e0:
    ldr w8, [x21, #0xda4]
    cmp w8, #8
    b.hi LercStreamingSelectScale_208
    orr w9, wzr, #1
    lsl w8, w9, w8
    mov w9, #0x189
    tst w8, w9
    b.eq LercStreamingSelectScale_208
    ldr d0, [x19, #0x79a0]
    fmul d8, d8, d0
LercStreamingSelectScale_208:
    ldr d0, [x19, #0x7bb0]
    adrp x8, LercConstant_7179140@PAGE
    ldr d10, [x8, LercConstant_7179140@PAGEOFF]
    fdiv d0, d0, d10
    ldrb w8, [x19, #0xc8]
    fdiv d1, d0, d10
    cmp w8, #0
    fcsel d9, d0, d1, eq
    mov w8, #0x7bc4
    ldr w8, [x19, x8]
    cmp w8, #5
    b.lo LercStreamingSelectScale_250
    fdiv d9, d9, d10
    orr w0, wzr, #0x1e
    bl LercScaleForQuantizer
    fcmp d9, d0
    b.le LercStreamingSelectScale_250
    fdiv d9, d9, d10
LercStreamingSelectScale_250:
    fcmp d8, d9
    fcsel d0, d9, d8, mi
    b LercStreamingSelectScale_320
LercStreamingSelectScale_25c:
    mov v0.16b, v9.16b
    b LercStreamingSelectScale_320
LercStreamingSelectScale_264:
    ldr d1, [x19, #0x7a50]
    ldr d2, [x19, #0x7a48]
    fadd d1, d1, d2
    adrp x8, LercConstant_71792b0@PAGE
    ldr d2, [x8, LercConstant_71792b0@PAGEOFF]
    fadd d1, d1, d2
LercStreamingSelectScale_27c:
    adrp x8, LercConstant_701f428@PAGE
    ldr d2, [x8, LercConstant_701f428@PAGEOFF]
    fmax d1, d1, d2
    fmov d2, #1.00000000
    fmin d1, d1, d2
    and w8, w22, #0xff
    orr w9, wzr, #0x78
    umaddl x8, w8, w9, x19
    ldr d3, [x8, #0x1a8]
    fmul d3, d3, d1
    fsub d1, d2, d1
    ldr d2, [x19, #0x7a00]
    fmul d1, d2, d1
    fadd d1, d3, d1
    fdiv d1, d8, d1
    fdiv d0, d0, d1
    fcmp d0, d9
    b.pl LercStreamingSelectScale_30c
    mov w8, #0x7bec
    ldr w8, [x19, x8]
    mov w9, #0x7be8
    add x22, x19, x9
    cbnz w8, LercStreamingSelectScale_2e4
    adrp x8, LercStreamingRandomSeedAndFlag@PAGE
    ldr d0, [x8, LercStreamingRandomSeedAndFlag@PAGEOFF]
    str d0, [x22]
LercStreamingSelectScale_2e4:
    mov x0, x22
    bl LercNextRandom
    ldr d1, [x19, #0x7bf0]
    fcmp d0, d1
    b.eq LercStreamingSelectScale_2e4
    str d0, [x19, #0x7bf8]
    fmul d1, d9, d10
    fmov d2, #0.50000000
    fcmp d0, d2
    fcsel d0, d1, d9, gt
LercStreamingSelectScale_30c:
    ldrb w8, [x19, #0x85]
    cbz w8, LercStreamingSelectScale_320
    ldrb w8, [x21, #0x422]
    cbz w8, LercStreamingSelectScale_320
    ldr d0, [x19, #0x7bb0]
LercStreamingSelectScale_320:
    str d0, [x19, #0x79e8]
    ldr d1, [x19, #0x7980]
    fcmp d0, d1
    b.pl LercStreamingSelectScale_354
    str d1, [x19, #0x79e8]
    mov w8, #0x7d60
    add x9, x19, x8
    ldr w10, [x9]
    fmov x8, d1
    cbz w10, LercStreamingSelectScale_368
    sub w10, w10, #1
    str w10, [x9]
    b LercStreamingSelectScale_368
LercStreamingSelectScale_354:
    fmov x8, d0
    ldr w9, [x20, #0xd4]
    mov w10, #0x7d60
    str w9, [x19, x10]
    mov v1.16b, v0.16b
LercStreamingSelectScale_368:
    ldr d0, [x19, #0x7978]
    fcmp d1, d0
    b.le LercStreamingSelectScale_37c
    str d0, [x19, #0x79e8]
    fmov x8, d0
LercStreamingSelectScale_37c:
    str x8, [x19, #0x7bb0]
    ldp x29, x30, [sp, #0x40]
    ldp x20, x19, [sp, #0x30]
    ldp x22, x21, [sp, #0x20]
    ldp d9, d8, [sp, #0x10]
    ldp d11, d10, [sp], #0x50
    ret

// 0xfffffff008709874
// Advance the controller's Park–Miller generator.
LercNextRandom:
    ldrsw x8, [x0]
    mov w9, #0x89c9
    movk w9, #0x5e47, lsl #16
    mul x9, x8, x9
    lsr x10, x9, #0x3f
    asr x9, x9, #0x2e
    add w9, w9, w10
    mov w10, #0xadc8
    msub w8, w9, w10, w8
    mov w10, #0xbc8f
    mov w11, #-0xd47
    mul w9, w9, w11
    madd w8, w8, w10, w9
    orr w9, wzr, #0x7fffffff
    add w9, w8, w9
    cmp w8, #0
    csel w8, w8, w9, gt
    str w8, [x0]
    scvtf d0, w8
    adrp x8, LercConstant_7179328@PAGE
    ldr d1, [x8, LercConstant_7179328@PAGEOFF]
    fdiv d0, d0, d1
    ret

// 0xfffffff0087098d0
// Run the donor's single-precision square-root approximation.
LercSquareRoot:
    fmov s1, #0.50000000
    fmul s1, s0, s1
    fmov w8, s0
    mov w9, #0x5a86
    movk w9, #0x5f37, lsl #16
    sub w8, w9, w8, asr #1
    fmov s0, w8
    fmul s2, s1, s0
    fmul s2, s2, s0
    fmov s3, #1.50000000
    fsub s2, s3, s2
    fmul s0, s2, s0
    fmul s2, s1, s0
    fmul s2, s0, s2
    fsub s2, s3, s2
    fmul s0, s0, s2
    fmul s2, s1, s0
    fmul s2, s0, s2
    fsub s2, s3, s2
    fmul s0, s0, s2
    fmul s1, s1, s0
    fmul s1, s0, s1
    fsub s1, s3, s1
    fmul s0, s0, s1
    fmov s1, #1.00000000
    fdiv s0, s1, s0
    ret

// 0xfffffff008709b48
// Compute variance over the circular history with the donor diagnostics.
LercVariance:
    sub sp, sp, #0xc0
    stp d13, d12, [sp, #0x40]
    stp d11, d10, [sp, #0x50]
    stp d9, d8, [sp, #0x60]
    stp x26, x25, [sp, #0x70]
    stp x24, x23, [sp, #0x80]
    stp x22, x21, [sp, #0x90]
    stp x20, x19, [sp, #0xa0]
    stp x29, x30, [sp, #0xb0]
    add x29, sp, #0xb0
    mov x20, x4
    mov x19, x3
    mov x21, x2
    mov x22, x1
    mov x23, x0
    cbz w4, LercVariance_050
    str x20, [sp]
    adrp x0, LercLogVarianceFrame@PAGE
    add x0, x0, LercLogVarianceFrame@PAGEOFF
    bl _printf
LercVariance_050:
    cbz w19, LercVariance_1fc
    mov w26, #0
    mov w25, #0
    fmov d11, xzr
    adrp x8, LercConstant_701ec80@PAGE
    ldr d10, [x8, LercConstant_701ec80@PAGEOFF]
    fmov d9, #-1.00000000
    adrp x24, LercLogVarianceSampleMean@PAGE
    add x24, x24, LercLogVarianceSampleMean@PAGEOFF
LercVariance_074:
    add w8, w21, w26
    udiv w9, w8, w22
    msub w8, w9, w22, w8
    ldr d0, [x23, w8, uxtw #3]
    fcmp d0, #0.0
    cset w8, ne
    fadd d1, d11, d0
    fcsel d11, d1, d11, ne
    add w25, w25, w8
    cbz w20, LercVariance_0e8
    fcvtzs w8, d11
    scvtf d1, w8
    fsub d1, d11, d1
    fmul d1, d1, d10
    fcvtzs w9, d1
    fcmp d11, d9
    cneg w9, w9, lt
    fcvtzs w10, d0
    scvtf d1, w10
    fsub d1, d0, d1
    fmul d1, d1, d10
    fcvtzs w11, d1
    fcmp d0, d9
    cneg w11, w11, lt
    stp x11, x25, [sp, #0x20]
    stp x26, x10, [sp, #0x10]
    stp x8, x9, [sp]
    mov x0, x24
    bl _printf
LercVariance_0e8:
    add w26, w26, #1
    cmp w19, w26
    b.ne LercVariance_074
    cbz w25, LercVariance_1fc
    ucvtf d8, w25
    fdiv d11, d11, d8
    cbz w20, LercVariance_134
    fcvtzs w8, d11
    scvtf d0, w8
    fsub d0, d11, d0
    fmul d0, d0, d10
    fcvtzs w9, d0
    fcmp d11, d9
    cneg w9, w9, lt
    stp x19, x25, [sp, #0x10]
    stp x8, x9, [sp]
    adrp x0, LercLogVarianceMean@PAGE
    add x0, x0, LercLogVarianceMean@PAGEOFF
    bl _printf
LercVariance_134:
    cbz w19, LercVariance_204
    mov w26, #0
    fmov d12, xzr
    adrp x24, LercLogVarianceSample@PAGE
    add x24, x24, LercLogVarianceSample@PAGEOFF
    b LercVariance_158
LercVariance_14c:
    fmov d1, xzr
    cbnz w20, LercVariance_180
    b LercVariance_1ec
LercVariance_158:
    add w8, w21, w26
    udiv w9, w8, w22
    msub w8, w9, w22, w8
    ldr d0, [x23, w8, uxtw #3]
    fcmp d0, #0.0
    b.eq LercVariance_14c
    fsub d1, d11, d0
    fmul d2, d1, d1
    fadd d12, d12, d2
    cbz w20, LercVariance_1ec
LercVariance_180:
    fcvtzs w8, d12
    scvtf d2, w8
    fsub d2, d12, d2
    fmul d2, d2, d10
    fcvtzs w9, d2
    fcmp d12, d9
    cneg w9, w9, lt
    fcvtzs w10, d1
    scvtf d2, w10
    fsub d2, d1, d2
    fmul d2, d2, d10
    fcvtzs w11, d2
    fcmp d1, d9
    cneg w11, w11, lt
    fcvtzs w12, d0
    scvtf d1, w12
    fsub d1, d0, d1
    fmul d1, d1, d10
    fcvtzs w13, d1
    fcmp d0, d9
    cneg w13, w13, lt
    stp x13, x25, [sp, #0x30]
    stp x11, x12, [sp, #0x20]
    stp x26, x10, [sp, #0x10]
    stp x8, x9, [sp]
    mov x0, x24
    bl _printf
LercVariance_1ec:
    add w26, w26, #1
    cmp w19, w26
    b.ne LercVariance_158
    b LercVariance_208
LercVariance_1fc:
    fmov d8, xzr
    b LercVariance_264
LercVariance_204:
    fmov d12, xzr
LercVariance_208:
    fdiv d8, d12, d8
    cbz w20, LercVariance_264
    fcvtzs w8, d8
    scvtf d0, w8
    fsub d0, d8, d0
    fmul d0, d0, d10
    fcvtzs w9, d0
    fcmp d8, d9
    cneg w9, w9, lt
    fdiv d0, d8, d11
    fcvtzs w10, d0
    scvtf d1, w10
    fsub d1, d0, d1
    fmul d1, d1, d10
    fcvtzs w11, d1
    fcmp d0, d9
    cneg w11, w11, lt
    stp x19, x25, [sp, #0x10]
    stp x8, x9, [sp]
    stp x10, x11, [sp, #0x20]
    adrp x0, LercLogVarianceResult@PAGE
    add x0, x0, LercLogVarianceResult@PAGEOFF
    bl _printf
LercVariance_264:
    mov v0.16b, v8.16b
    ldp x29, x30, [sp, #0xb0]
    ldp x20, x19, [sp, #0xa0]
    ldp x22, x21, [sp, #0x90]
    ldp x24, x23, [sp, #0x80]
    ldp x26, x25, [sp, #0x70]
    ldp d9, d8, [sp, #0x60]
    ldp d11, d10, [sp, #0x50]
    ldp d13, d12, [sp, #0x40]
    add sp, sp, #0xc0
    ret

// 0xfffffff008709dd8
// Select the nearest quantizer on the multiplicative scale.
LercQuantizerForScale:
    mov w0, #0
    fcmp d0, #0.0
    b.eq LercQuantizerForScale_054
    adrp x8, LercConstant_7179330@PAGE
    ldr d1, [x8, LercConstant_7179330@PAGEOFF]
    fcmp d0, d1
    b.mi LercQuantizerForScale_054
    mov x8, #0
    adrp x9, LercQuantizerScales@PAGE
    add x9, x9, LercQuantizerScales@PAGEOFF
LercQuantizerForScale_028:
    ldr d1, [x9, x8, lsl #3]
    fcmp d1, d0
    b.hi LercQuantizerForScale_044
    add x10, x9, x8, lsl #3
    ldr d2, [x10, #8]
    fcmp d2, d0
    b.ge LercQuantizerForScale_058
LercQuantizerForScale_044:
    add x8, x8, #1
    cmp x8, #0x33
    b.lo LercQuantizerForScale_028
    mov w0, #0x33
LercQuantizerForScale_054:
    ret
LercQuantizerForScale_058:
    fdiv d1, d0, d1
    fdiv d0, d2, d0
    fcmp d1, d0
    cinc w0, w8, gt
    ret

// 0xfffffff008709e44
// Select the quantizer using the donor's alternate rounding threshold.
LercThresholdQuantizerForScale:
    mov w0, #0
    fcmp d0, #0.0
    b.eq LercThresholdQuantizerForScale_054
    adrp x8, LercConstant_7179330@PAGE
    ldr d1, [x8, LercConstant_7179330@PAGEOFF]
    fcmp d0, d1
    b.mi LercThresholdQuantizerForScale_054
    mov x8, #0
    adrp x9, LercQuantizerScales@PAGE
    add x9, x9, LercQuantizerScales@PAGEOFF
LercThresholdQuantizerForScale_028:
    ldr d1, [x9, x8, lsl #3]
    fcmp d1, d0
    b.hi LercThresholdQuantizerForScale_044
    add x10, x9, x8, lsl #3
    ldr d2, [x10, #8]
    fcmp d2, d0
    b.ge LercThresholdQuantizerForScale_058
LercThresholdQuantizerForScale_044:
    add x8, x8, #1
    cmp x8, #0x33
    b.lo LercThresholdQuantizerForScale_028
    mov w0, #0x33
LercThresholdQuantizerForScale_054:
    ret
LercThresholdQuantizerForScale_058:
    fdiv d0, d0, d1
    adrp x9, LercConstant_7179338@PAGE
    ldr d1, [x9, LercConstant_7179338@PAGEOFF]
    fcmp d0, d1
    cinc w0, w8, gt
    ret

// 0xfffffff008709eb4
// Convert quantizer index to scale, clamped at index 51.
LercScaleForQuantizer:
    cmp w0, #0x33
    mov w8, #0x33
    csel w8, w0, w8, lo
    adrp x9, LercQuantizerScales@PAGE
    add x9, x9, LercQuantizerScales@PAGEOFF
    ldr d0, [x9, w8, uxtw #3]
    ret

// 0xfffffff008709ed0
// Update the decaying complexity sum and approximate its three-quarter power.
LercUpdateComplexity:
    ldr d2, [x0]
    fmul d2, d2, d1
    fadd d0, d2, d0
    str d0, [x0]
    ldr d0, [x1]
    fmul d0, d0, d1
    fmov d1, #1.00000000
    fadd d0, d0, d1
    str d0, [x1]
    ldr d1, [x0]
    fmov d2, #10.00000000
    fcmp d1, d2
    cset w8, ge
    adrp x9, LercConstant_7042f70@PAGE
    ldr d2, [x9, LercConstant_7042f70@PAGEOFF]
    fcmp d1, d2
    orr w9, wzr, #2
    csel x8, x8, x9, lt
    adrp x9, LercConstant_7043c90@PAGE
    ldr d2, [x9, LercConstant_7043c90@PAGEOFF]
    fcmp d1, d2
    orr w9, wzr, #3
    csel x8, x8, x9, lt
    adrp x9, LercConstant_70662a8@PAGE
    ldr d2, [x9, LercConstant_70662a8@PAGEOFF]
    fcmp d1, d2
    orr w9, wzr, #4
    csel x8, x8, x9, lt
    adrp x9, LercConstant_70aa6b0@PAGE
    ldr d2, [x9, LercConstant_70aa6b0@PAGEOFF]
    fcmp d1, d2
    mov w9, #5
    csel x8, x8, x9, lt
    fdiv d0, d1, d0
    fcvt s0, d0
    fcvt d0, s0
    adrp x9, LercConstant_701ec80@PAGE
    ldr d2, [x9, LercConstant_701ec80@PAGEOFF]
    fcmp d1, d2
    orr w9, wzr, #6
    csel x8, x8, x9, lt
    adrp x9, LercConstant_7179340@PAGE
    ldr d2, [x9, LercConstant_7179340@PAGEOFF]
    fcmp d1, d2
    orr w9, wzr, #7
    csel x8, x8, x9, lt
    adrp x9, LercComplexityPowers@PAGE
    add x9, x9, LercComplexityPowers@PAGEOFF
    add x8, x9, x8, lsl #4
    ldp d1, d2, [x8]
    fdiv d0, d0, d1
    fcvt s0, d0
    fmul s1, s0, s0
    fmul s0, s1, s0
    fmov s1, #0.50000000
    fmul s3, s0, s1
    fmov w8, s0
    mov w9, #0x5a86
    movk w9, #0x5f37, lsl #16
    sub w8, w9, w8, asr #1
    fmov s0, w8
    fmul s4, s3, s0
    fmul s4, s4, s0
    fmov s5, #1.50000000
    fsub s4, s5, s4
    fmul s0, s4, s0
    fmul s4, s3, s0
    fmul s4, s0, s4
    fsub s4, s5, s4
    fmul s0, s0, s4
    fmul s4, s3, s0
    fmul s4, s0, s4
    fsub s4, s5, s4
    fmul s0, s0, s4
    fmul s3, s3, s0
    fmul s3, s0, s3
    fsub s3, s5, s3
    fmul s0, s0, s3
    fmov s3, #1.00000000
    fdiv s0, s3, s0
    fmul s1, s0, s1
    fmov w8, s0
    sub w8, w9, w8, asr #1
    fmov s0, w8
    fmul s4, s1, s0
    fmul s4, s4, s0
    fsub s4, s5, s4
    fmul s0, s4, s0
    fmul s4, s1, s0
    fmul s4, s0, s4
    fsub s4, s5, s4
    fmul s0, s0, s4
    fmul s4, s1, s0
    fmul s4, s0, s4
    fsub s4, s5, s4
    fmul s0, s0, s4
    fmul s1, s1, s0
    fmul s1, s0, s1
    fsub s1, s5, s1
    fmul s0, s0, s1
    fdiv s0, s3, s0
    fcvt d0, s0
    fmul d0, d2, d0
    ret

// 0xfffffff00870a070
// Predict complexity using three samples and the controller's coefficients.
LercPredictComplexity:
    sub sp, sp, #0xb0
    stp x29, x30, [sp, #0xa0]
    add x29, sp, #0xa0
    mov x8, #0
    adrp x9, ___stack_chk_guard@GOTPAGE
    ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
    ldr x9, [x9]
    stur x9, [x29, #-8]
LercPredictComplexity_020:
    udiv w9, w0, w2
    msub w9, w9, w2, w0
    ldr x9, [x1, w9, uxtw #3]
    str x9, [x3, x8]
    sub w0, w0, #1
    add x8, x8, #0x18
    cmp x8, #0x48
    b.ne LercPredictComplexity_020
    mov x8, #0
    mov x9, x3
LercPredictComplexity_048:
    ldr x10, [x9], #0x18
    str x10, [x4, x8]
    add x8, x8, #8
    cmp x8, #0x18
    b.ne LercPredictComplexity_048
    mov x8, #0
    add x9, sp, #0x50
LercPredictComplexity_064:
    ldr x10, [x5], #0x18
    str x10, [x9, x8]
    add x8, x8, #8
    cmp x8, #0x18
    b.ne LercPredictComplexity_064
    mov x8, #0
    add x9, sp, #0x50
    orr w10, wzr, #0x18
    add x11, sp, #8
LercPredictComplexity_088:
    mov x12, #0
    mov x13, x3
LercPredictComplexity_090:
    mov x14, #0
    madd x15, x8, x10, x11
    add x15, x15, x12, lsl #3
    str xzr, [x15]
    fmov d0, xzr
    mov x16, x13
LercPredictComplexity_0a8:
    ldr d1, [x9, x14]
    ldr d2, [x16], #0x18
    fmul d1, d1, d2
    fadd d0, d0, d1
    add x14, x14, #8
    cmp x14, #0x18
    b.ne LercPredictComplexity_0a8
    str d0, [x15]
    add x12, x12, #1
    add x13, x13, #8
    cmp x12, #3
    b.ne LercPredictComplexity_090
    add x8, x8, #1
    add x9, x9, #0x18
    cmp x8, #3
    b.ne LercPredictComplexity_088
    ldr d0, [sp, #8]
    ldur x8, [x29, #-8]
    adrp x9, ___stack_chk_guard@GOTPAGE
    ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
    ldr x9, [x9]
    cmp x9, x8
    b.ne LercPredictComplexity_110
    ldp x29, x30, [sp, #0xa0]
    add sp, sp, #0xb0
    ret
LercPredictComplexity_110:
    bl ___stack_chk_fail

// Exact donor coefficients, packed firmware words and history weights.
// Constants loaded through the same ADRP share an aligned block within one page.
.section __TEXT,__const

// Keep both operands of each displacement in __text so it survives prelinking
// when the code and constant sections move independently.
.p2align 2
LercDefaultFixedQuantizerCases:
    .long LercDefaultSetup_194 - LercDefaultFixedQuantizerBase
    .long LercDefaultSetup_50c - LercDefaultFixedQuantizerBase
    .long LercDefaultSetup_514 - LercDefaultFixedQuantizerBase
    .long LercDefaultSetup_194 - LercDefaultFixedQuantizerBase

LercDefaultIntraScaleCases:
    .long LercDefaultSetup_1a28 - LercDefaultIntraScaleBase
    .long LercDefaultSetup_1dfc - LercDefaultIntraScaleBase
    .long LercDefaultSetup_1e10 - LercDefaultIntraScaleBase
    .long LercDefaultSetup_1e34 - LercDefaultIntraScaleBase

LercStreamingFixedQuantizerCases:
    .long LercStreamingSetup_16c - LercStreamingFixedQuantizerBase
    .long LercStreamingSetup_654 - LercStreamingFixedQuantizerBase
    .long LercStreamingSetup_65c - LercStreamingFixedQuantizerBase
    .long LercStreamingSetup_16c - LercStreamingFixedQuantizerBase

.p2align 3
LercConstant_701eaa0:
    .quad 0x3fe999999999999a // 0.8
.p2align 3
LercConstant_701eaa8:
    .quad 0x3ff3333333333333 // 1.2
.p2align 3
LercConstant_701ec80:
    .quad 0x412e848000000000 // 1000000.0
.p2align 3
LercConstant_701f428:
    .quad 0x3fb999999999999a // 0.1
.p2align 3
LercConstant_7042f70:
    .quad 0x4059000000000000 // 100.0
.p2align 4
LercConstant_7043190:
    .quad 0x0000000000000000 // 0.0
    .quad 0x3ff0000000000000 // 1.0
.p2align 3
LercConstant_7043c90:
    .quad 0x408f400000000000 // 1000.0
.p2align 3
LercDefaultPictureCommand8:
    .quad 0x0000000800000004
.p2align 3
LercConstant_70662a8:
    .quad 0x40c3880000000000 // 10000.0
.p2align 3
LercConstant_70662b0:
    .quad 0x40f0000000000000 // 65536.0
.p2align 3
LercConstant_70aa6b0:
    .quad 0x40f86a0000000000 // 100000.0
.p2align 3
LercConstant_70b2660:
    .quad 0x404e000000000000 // 60.0
.p2align 3
LercFixedQuantizerPictureCommand:
    .quad 0x0000002000000004
.p2align 3
LercConstant_7179078:
    .quad 0xc059000000000000 // -100.0
.p2align 5
LercConstant_7179140:
    .quad 0x3ff1f59ac69a5dbd // 1.122462058823529
LercConstant_7179178:
    .quad 0x3fc3333333333333 // 0.15
LercConstant_7179180:
    .quad 0xbfc3333333333333 // -0.15
LercConstant_71791e0:
    .quad 0x4054000000000000 // 80.0
.p2align 3
LercConstant_7179148:
    .quad 0x4057c00000000000 // 95.0
.p2align 3
LercConstant_7179150:
    .quad 0x4058000000000000 // 96.0
.p2align 3
LercConstant_7179158:
    .quad 0x4058400000000000 // 97.0
.p2align 3
LercConstant_7179160:
    .quad 0x4058800000000000 // 98.0
.p2align 3
LercConstant_7179168:
    .quad 0x4058c00000000000 // 99.0
.p2align 3
LercConstant_7179170:
    .quad 0x406f800000000000 // 252.0
.p2align 3
LercConstant_7179188:
    .quad 0x3fec823e02d3d06f // 0.89089870979525
.p2align 3
LercConstant_7179190:
    .quad 0x3ff3600000000000 // 1.2109375
.p2align 3
LercConstant_7179198:
    .quad 0x3fa999999999999a // 0.05
.p2align 3
LercConstant_71791a0:
    .quad 0x3fee666666666666 // 0.95
.p2align 3
LercConstant_71791a8:
    .quad 0xbfa99999999999a0 // -0.050000000000000044
.p2align 3
LercConstant_71791b0:
    .quad 0xc064d55555555556 // -166.66666666666669
.p2align 3
LercConstant_71791b8:
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
.p2align 3
LercConstant_71791c0:
    .quad 0x3fecc00000000000 // 0.8984375
.p2align 3
LercConstant_71791c8:
    .quad 0x3ff428a2ffe37765 // 1.2599210734983555
.p2align 3
LercConstant_71791d0:
    .quad 0x4043000000000000 // 38.0
.p2align 3
LercConstant_71791d8:
    .quad 0x4044000000000000 // 40.0
.p2align 3
LercConstant_71791e8:
    .quad 0x3ff2666666666666 // 1.15
.p2align 3
LercConstant_71791f0:
    .quad 0x3ff4cccccccccccd // 1.3
.p2align 3
LercConstant_71791f8:
    .quad 0x3ff7333333333333 // 1.45
.p2align 3
LercConstant_7179200:
    .quad 0x3ff999999999999a // 1.6
.p2align 3
LercConstant_7179208:
    .quad 0x3fae71f285cec5c0 // 0.059463099321316104
.p2align 4
LercConstant_7179210:
    .quad 0x3ff6a00000000000 // 1.4140625
LercConstant_7179218:
    .quad 0x3fe6a00000000000 // 0.70703125
.p2align 3
LercConstant_7179220:
    .quad 0x3fb1ef4dac886b80 // 0.07005773031452911
.p2align 3
LercConstant_7179228:
    .quad 0x4041800000000000 // 35.0
.p2align 3
LercConstant_7179230:
    .quad 0x3ff0f38f942e762e // 1.059463099321316
.p2align 3
LercConstant_7179238:
    .quad 0x405a800000000000 // 106.0
.p2align 4
LercConstant_7179240:
    .quad 0x3ffc823e1db5751f // 1.78179751973159
LercConstant_7179248:
    .quad 0x3fe1e00000000000 // 0.55859375
.p2align 4
LercConstant_7179250:
    .quad 0x4001f59ad78987b4 // 2.244924243816934
LercConstant_7179258:
    .quad 0x3fd6a09e467e49a2 // 0.35355336078751
.p2align 3
LercConstant_7179260:
    .quad 0x3fc6800000000000 // 0.17578125
.p2align 3
LercConstant_7179268:
    .quad 0x3feccccccccccccd // 0.9
.p2align 3
LercConstant_7179270:
    .quad 0x4042133333333333 // 36.15
.p2align 3
LercConstant_7179278:
    .quad 0x4042933333333333 // 37.15
.p2align 3
LercConstant_7179280:
    .quad 0x4043933333333333 // 39.15
.p2align 3
LercConstant_7179288:
    .quad 0xbfd28f5c28f5c28f // -0.29
.p2align 3
LercUnrestrictedBitrateCommand:
    .quad 0xffffffff00000007
.p2align 3
LercConstant_7179298:
    .quad 0x4070000000000000 // 256.0
.p2align 3
LercConstant_71792a0:
    .quad 0x4051800000000000 // 70.0
.p2align 3
LercConstant_71792b0:
    .quad 0xbfb999999999999a // -0.1
.p2align 3
LercStreamingWindowCommand:
    .quad 0x00002710011f00e4
.p2align 3
LercConstant_71792e0:
    .quad 0x3fd999999999999a // 0.4
.p2align 4
LercConstant_71792e8:
    .quad 0x3fb47ae147ae147b // 0.08
LercConstant_71792f0:
    .quad 0x3fed70a3d70a3d71 // 0.92
.p2align 3
LercStreamingRandomSeedAndFlag:
    .quad 0x00000001008dfb40
.p2align 3
LercConstant_7179328:
    .quad 0x41dfffffffc00000 // 2147483647.0
.p2align 3
LercConstant_7179330:
    .quad 0x3fcb333333333333 // 0.2125
.p2align 3
LercConstant_7179338:
    .quad 0x3ff14a5a21629741 // 1.080652361307742
.p2align 3
LercConstant_7179340:
    .quad 0x416312d000000000 // 10000000.0
.p2align 3
LercDefaultFirstIntraComplexity:
    .quad 0x40c7700000000000 // 12000.0
    .quad 0x40c1940000000000 // 9000.0
.p2align 4
LercConstant_71793a0:
    .quad 0x3ff6a00000000000 // 1.4140625
    .quad 0x3fe6a00000000000 // 0.70703125
.p2align 3
LercDefaultIntraScaleFactors:
    .quad 0x3ff1f59ac69a5dbd // 1.122462058823529
    .quad 0x3ff0f38f942e762e // 1.059463099321316
.p2align 3
LercDefaultInterForwardScaleFactors:
    .quad 0x3ff3800000000000 // 1.21875
    .quad 0x3ff5400000000000 // 1.328125
.p2align 3
LercDefaultInterBackwardScaleFactors:
    .quad 0x3fe1e00000000000 // 0.55859375
    .quad 0x3fe6a00000000000 // 0.70703125
.p2align 4
LercConstant_71793e0:
    .quad 0x3ff0000000000000 // 1.0
    .quad 0x3fe0000000000000 // 0.5
.p2align 2
LercDefaultReencodedFrameTypeWords:
    .long 0x01000000 // 16777216
    .long 0x01000000 // 16777216
    .long 0x00000000 // 0
    .long 0x03000000 // 50331648
.p2align 2
LercDefaultIntraBitPercentages:
    .long 0x00000005 // 5
    .long 0x00000005 // 5
    .long 0x00000005 // 5
    .long 0x00000005 // 5
    .long 0x00000006 // 6
    .long 0x00000008 // 8
    .long 0x0000000a // 10
    .long 0x0000000c // 12
    .long 0x0000000e // 14
    .long 0x00000011 // 17
    .long 0x00000013 // 19
    .long 0x00000016 // 22
    .long 0x00000019 // 25
    .long 0x0000001c // 28
    .long 0x0000001e // 30
    .long 0x00000021 // 33
    .long 0x00000024 // 36
    .long 0x00000027 // 39
    .long 0x0000002a // 42
    .long 0x0000002d // 45
.p2align 3
LercDefaultSecondPassScaleFloors:
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
    .quad 0x3fec823e02d3d06f // 0.89089870979525
    .quad 0x3fec823e02d3d06f // 0.89089870979525
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
    .quad 0x3fec823e02d3d06f // 0.89089870979525
    .quad 0x3fec823e02d3d06f // 0.89089870979525
    .quad 0x3fec823e02d3d06f // 0.89089870979525
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
.p2align 3
LercDefaultFirstPassScaleFloors:
    .quad 0x3fe6a09e5bd44066 // 0.707106761316038
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
    .quad 0x3fe6a09e5bd44066 // 0.707106761316038
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
    .quad 0x3fe965fe9d41d0ab // 0.79370051111484
    .quad 0x3fe6a09e5bd44066 // 0.707106761316038
    .quad 0x3fe6a09e5bd44066 // 0.707106761316038
.p2align 2
LercStreamingBufferFloorPercentages:
    .long 0x0000005a // 90
    .long 0x0000005a // 90
    .long 0x00000050 // 80
    .long 0x00000050 // 80
    .long 0x0000004b // 75
    .long 0x0000004b // 75
    .long 0x00000046 // 70
.p2align 3
LercStreamingForcedComplexityWeights:
    .quad 0x404e000000000000 // 60.0
    .quad 0x403e000000000000 // 30.0
    .quad 0x402e000000000000 // 15.0
    .quad 0x401c000000000000 // 7.0
    .quad 0x4008000000000000 // 3.0
    .quad 0x4000000000000000 // 2.0
    .quad 0x3ff0000000000000 // 1.0
    .quad 0x3ff0000000000000 // 1.0
    .quad 0x3ff0000000000000 // 1.0
    .quad 0x3ff0000000000000 // 1.0
.p2align 3
LercStreamingComplexityWeights:
    .quad 0x4049000000000000 // 50.0
    .quad 0x4041800000000000 // 35.0
    .quad 0x4038000000000000 // 24.0
    .quad 0x402e000000000000 // 15.0
    .quad 0x4024000000000000 // 10.0
    .quad 0x401c000000000000 // 7.0
    .quad 0x4014000000000000 // 5.0
    .quad 0x4008000000000000 // 3.0
    .quad 0x4000000000000000 // 2.0
    .quad 0x3ff0000000000000 // 1.0
.p2align 3
LercQuantizerScales:
    .quad 0x3fcb333333333333 // 0.2125
    .quad 0x3fce87ebf22c01e7 // 0.238523
    .quad 0x3fd1228997c3d684 // 0.267733
    .quad 0x3fd33bb83cf2cf96 // 0.30052
    .quad 0x3fd596b3354c1227 // 0.337323
    .quad 0x3fd83b81b64e0547 // 0.378632
    .quad 0x3fdb333333333333 // 0.425
    .quad 0x3fde87ebf22c01e7 // 0.477046
    .quad 0x3fe1228997c3d684 // 0.535466
    .quad 0x3fe33bba55d1c3ad // 0.601041
    .quad 0x3fe596b11c6d1e11 // 0.674645
    .quad 0x3fe83b81b64e0547 // 0.757264
    .quad 0x3feb333333333333 // 0.85
    .quad 0x3fee87ee0b0af5fd // 0.954093
    .quad 0x3ff1228aa433508f // 1.070933
    .quad 0x3ff33bba55d1c3ad // 1.202082
    .quad 0x3ff596b228dc981c // 1.349291
    .quad 0x3ff83b81b64e0547 // 1.514528
    .quad 0x3ffb333333333333 // 1.7
    .quad 0x3ffe87ecfe9b7bf2 // 1.908185
    .quad 0x4001228aa433508f // 2.141866
    .quad 0x40033bb9cf9a06a7 // 2.404163
    .quad 0x400596b228dc981c // 2.698582
    .quad 0x40083b81b64e0547 // 3.029056
    .quad 0x400b333333333333 // 3.4
    .quad 0x400e87ed84d338f8 // 3.816371
    .quad 0x4011228aa433508f // 4.283732
    .quad 0x40133bb9cf9a06a7 // 4.808326
    .quad 0x401596b228dc981c // 5.397164
    .quad 0x40183b81733226c4 // 6.058111
    .quad 0x401b333333333333 // 6.8
    .quad 0x401e87ed84d338f8 // 7.632742
    .quad 0x4021228a82a5614e // 8.567463
    .quad 0x40233bb9cf9a06a7 // 9.616652
    .quad 0x402596b2074ea8da // 10.794327
    .quad 0x40283b8194c01605 // 12.116223
    .quad 0x402b333333333333 // 13.6
    .quad 0x402e87ed84d338f8 // 15.265484
    .quad 0x4031228a82a5614e // 17.134926
    .quad 0x40333bb9cf9a06a7 // 19.233304
    .quad 0x403596b2074ea8da // 21.588654
    .quad 0x40383b8183f91e64 // 24.232445
    .quad 0x403b333333333333 // 27.2
    .quad 0x403e87ed84d338f8 // 30.530968
    .quad 0x4041228a8b08dd1e // 34.269853
    .quad 0x40433bb9d7fd8277 // 38.466609
    .quad 0x404596b20fb224ab // 43.177309
    .quad 0x40483b8183f91e64 // 48.46489
    .quad 0x404b333333333333 // 54.4
    .quad 0x404e87ed7c6fbd27 // 61.061935
    .quad 0x4051228a86d71f36 // 68.539705
    .quad 0x40533bb9d7fd8277 // 76.933218
.p2align 3
LercComplexityPowers:
    .quad 0x3ff0000000000000 // 1.0
    .quad 0x3ff0000000000000 // 1.0
    .quad 0x4024000000000000 // 10.0
    .quad 0x40167e600b24ee99 // 5.623413252
    .quad 0x4059000000000000 // 100.0
    .quad 0x403f9f6e4989b6ce // 31.6227766
    .quad 0x408f400000000000 // 1000.0
    .quad 0x40663a7e7e1fc090 // 177.827941
    .quad 0x40c3880000000000 // 10000.0
    .quad 0x408f400000000000 // 1000.0
    .quad 0x40f86a0000000000 // 100000.0
    .quad 0x40b5f769cae21102 // 5623.413252
    .quad 0x412e848000000000 // 1000000.0
    .quad 0x40dee1b1b3d07c85 // 31622.7766
    .quad 0x416312d000000000 // 10000000.0
    .quad 0x4105b51f872b020c // 177827.941

.section __TEXT,__cstring,cstring_literals
LercLogDefaultNullFrame:
    .asciz "RC2 ERROR: FrameSettings == NULL\n"
LercLogDefaultNullPictureCommand:
    .asciz "RC2 ERROR: sPicMgmtParams == NULL\n"
LercLogDefaultInvalidPass:
    .asciz "RC2 ERROR: FWSetUp multiPassEndPassCounterRC = %d\n"
LercLogDefaultFrameTypeMismatch:
    .asciz "RC2 WARNING: rc.m_FrameArray[thisFrame (%d) mod RC2_FRAME_ARRAY_BUFFER_SIZE (%d)].type (%d) != FrameSettings->FrameType (%d)\n"
LercLogDefaultComplexityNullFrame:
    .asciz "RC2 ERROR: calcMultiPasslocalcplx FrameSettings == NULL\n"
LercLogDefaultComplexityInvalidPass:
    .asciz "RC2 ERROR: calcMultiPasslocalcplx multiPassEndPassCounterRC = %d\n"
LercLogDefaultAverageReferenceRate:
    .asciz "RC2: NonReference: F %d m_avefps %d.%06d m_avefpsForNonReferences %d.%06d (PTStimescale %d m_FrameDuration %d.%06d m_aveFrameDuration %d.%06d)\n"
LercLogDefaultFramesBetweenDrops:
    .asciz "RC2: NonReference: F %d blockofframeforonedrop %d.%06d Droppableblockofframes %d.%06d blockDuration %d.%06d PTS %d\n"
LercLogDefaultNonReferenceIntra:
    .asciz "RC2: NonReference: F %d INTRA "
LercLogDefaultNonReferenceDecision:
    .asciz " -> %s\n"
LercLogDefaultKept:
    .asciz "NOT_DROPPED"
LercLogDefaultDropped:
    .asciz "DROPPED"
LercLogDefaultNonReferenceB:
    .asciz "RC2: NonReference: F %d B "
LercLogDefaultNonReferencePendingInter:
    .asciz "RC2: NonReference: F %d IMG_INTER_WILL_BE_ "
LercLogDefaultNonReferenceUndefined:
    .asciz " -> UNDEF\n"
LercLogDefaultNonReferenceDropBalance:
    .asciz "RC2: NonReference: F %d blockofframeforonedrop %d.%06d rc.Droppableblockofframes %d.%06d (delta = %d.%06d)"
LercLogDefaultNonReferenceRateDifference:
    .asciz "RC2: NonReference: F %d diff_fps = %d.%06d (m_avefpsForNonReferences %d.%06d AverageNonDroppableFrameRate %d) m_aveFrameDuration = %d.%06d -> %d \n"
LercLogDefaultReferenceRateAndTiming:
    .asciz "RC2: NonReference: F %d rc.m_rc_ctrl.AverageNonDroppableFrameRate %d bTimingInfoInTheStream %d\n"
LercLogDefaultNonReferenceTimestamp:
    .asciz "RC2: NonReference: F %d rc.m_useIntervalDuration %d FrameSettings->PTStimescale %d FrameSettings->PTSvalue %d\n"
LercLogStreamingNullFrame:
    .asciz "VXE380 ERROR: FrameSettings == NULL\n"
LercLogStreamingNullPictureCommand:
    .asciz "VXE380 ERROR: F %d sPicMgmtParams == NULL\n"
LercLogStreamingConsecutiveDrops:
    .asciz "RC3: F %d DROP BEFORE m_ConsecutiveNONReEncode %d m_ConsecutiveFrameDroppedPre %d\n"
LercLogStreamingZeroTimestampDelta:
    .asciz "VXE380 ERROR: F %d PTSdiff = 0 -> default to previous fps %d\n"
LercLogStreamingFrameRateClamped:
    .asciz "VXE380 WARNING: F %d thisFPS = %d > %d -> limit it\n"
LercLogStreamingRepeatedFrameRate:
    .asciz "RC3: F %d m_ConsecutiveRepeatedFrames = %d thisFPS = %d -> go to expected %d\n"
LercLogStreamingFrameRateAboveTarget:
    .asciz "VXE380 ERROR: F %d instant fps = %d > %d (frame duration = %d)\n"
LercLogStreamingFrameRateBelowMinimum:
    .asciz "VXE380 ERROR: F %d instant fps = %d < %d (frame duration = %d)\n"
LercLogStreamingFrameRateRecovery:
    .asciz "VXE ERROR: rc.m_fps = %d -> try to recover\n"
LercLogStreamingTransmitBufferFull:
    .asciz "VXE380 WARNING: F %d m_numBitsLeftInTransmissionBuffer = %d (inbuffer %d delay %d rate %d fps %d target %d)-> we should drop this frame...\n"
LercLogStreamingBufferDrop:
    .asciz "VXE380 WARNING: F %d bufferRestriction < limit_bits_this_frame (%d < %d) -> DROP\n"
LercLogStreamingBufferRestriction:
    .asciz "VXE380 WARNING: F %d bufferRestriction limit %d < target %d -> DANGER!!!\n"
LercLogStreamingTargetExceedsGivenBits:
    .asciz "RC3 WARNING: F %d bits_target %d > given %d (time %d %d) \n"
LercLogStreamingWillDrop:
    .asciz "VXE380 WARNING: F %d limit (%d) = bits_target (%d) - bits_used (%d). WE WILL DROP THIS FRAME WITHOUT ENCODING\n"
LercLogStreamingShouldDrop:
    .asciz "VXE380 WARNING: F %d limit (%d) = bits_target (%d) - bits_used (%d). WE SHOULD DROP THIS FRAME WITHOUT ENCODING\n"
LercLogStreamingRateBar4:
    .asciz "RC3 %d: F %d RATE | ####                                     | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingRateBar8:
    .asciz "RC3 %d: F %d RATE | ########                                 | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingRateBar12:
    .asciz "RC3 %d: F %d RATE | ############                             | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingRateBar16:
    .asciz "RC3 %d: F %d RATE | ################                         | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingRateBar20:
    .asciz "RC3 %d: F %d RATE | ####################                     | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingRateBar24:
    .asciz "RC3 %d: F %d RATE | ########################                 | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingRateBar28:
    .asciz "RC3 %d: F %d RATE | ############################             | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingRateBar32:
    .asciz "RC3 %d: F %d RATE | ################################         | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingRateBar36:
    .asciz "RC3 %d: F %d RATE | ####################################     | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingRateBar40:
    .asciz "RC3 %d: F %d RATE | ######################################## | (limit_bits_this_frame %d target_frame_bits_safe %d)(limit %d = target %d - used %d)\n"
LercLogStreamingDataRateLimit:
    .asciz "VXE380: F %d DataRateLimit set = %d percent %d\n"
LercLogStreamingDataRateBelowTarget:
    .asciz "VXE380 WARNING: F %d DATARATE limit %d < target %d -> DANGER!!!\n"
LercLogStreamingDataRateLimitRaised:
    .asciz "VXE380 WARNING: index %d DATARATE LIMIT MORE: from %d to %d \n"
LercLogStreamingDataRateLimitChanged:
    .asciz "VXE380 WARNING: F %d DATARATE modify limit_bits_this_frame (%d) to %d (percentage %d)\n"
LercLogStreamingNegativeTotalFrameSize:
    .asciz "VXE380 ERROR: F %d m_IdealFrameSizesum %d < 0 (limit %d, extra %d)\n"
LercLogStreamingNonpositiveFrameSize:
    .asciz "VXE380 ERROR: F %d m_IdealFrameSize <= 0 (%d)\n"
LercLogStreamingEmptyComplexityHistory:
    .asciz "RC3: VXE ERROR!!!! count == 0\n"
LercLogVarianceFrame:
    .asciz "\nERC_var_d_mod FRAME %d\n"
LercLogVarianceSampleMean:
    .asciz "ERC_var_d_mod: mean = %d.%06d i %d elem %d.%06d counter %d\n"
LercLogVarianceMean:
    .asciz "ERC_var_d_mod: mean = %d.%06d (samples %d) counter %d\n"
LercLogVarianceSample:
    .asciz "ERC_var_d_mod: var = %d.%06d i %d temp %d.%06d elem %d.%06d counter %d\n"
LercLogVarianceResult:
    .asciz "ERC_var_d_mod: var = %d.%06d (samples %d) counter %d -> RET %d.%06d\n"
