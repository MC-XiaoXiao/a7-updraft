/* Apple Inc. N51 16H88 firmware entry points; native Core prefix and bus virtual ABI. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff008005b80
_n51_wifi_core_code_fffffff008005b80:
// 0xfffffff008005b80: sub sp, sp, #0x120
sub sp, sp, #0x120
.globl _n51_wifi_core_code_fffffff008005b84
_n51_wifi_core_code_fffffff008005b84:
// 0xfffffff008005b84: stp x24, x23, [sp, #0xe0]
stp x24, x23, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008005b88
_n51_wifi_core_code_fffffff008005b88:
// 0xfffffff008005b88: stp x22, x21, [sp, #0xf0]
stp x22, x21, [sp, #0xf0]
.globl _n51_wifi_core_code_fffffff008005b8c
_n51_wifi_core_code_fffffff008005b8c:
// 0xfffffff008005b8c: stp x20, x19, [sp, #0x100]
stp x20, x19, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff008005b90
_n51_wifi_core_code_fffffff008005b90:
// 0xfffffff008005b90: stp x29, x30, [sp, #0x110]
stp x29, x30, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff008005b94
_n51_wifi_core_code_fffffff008005b94:
// 0xfffffff008005b94: add x29, sp, #0x110
add x29, sp, #0x110
.globl _n51_wifi_core_code_fffffff008005b98
_n51_wifi_core_code_fffffff008005b98:
// 0xfffffff008005b98: mov x22, x1
mov x22, x1
.globl _n51_wifi_core_code_fffffff008005b9c
_n51_wifi_core_code_fffffff008005b9c:
// 0xfffffff008005b9c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008005ba0
_n51_wifi_core_code_fffffff008005ba0:
// 0xfffffff008005ba0: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008005ba4
_n51_wifi_core_code_fffffff008005ba4:
// 0xfffffff008005ba4: nop 
nop 
.globl _n51_wifi_core_code_fffffff008005ba8
_n51_wifi_core_code_fffffff008005ba8:
// 0xfffffff008005ba8: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff008005bac
_n51_wifi_core_code_fffffff008005bac:
// 0xfffffff008005bac: stur x8, [x29, #-0x38]
stur x8, [x29, #-0x38]
.globl _n51_wifi_core_code_fffffff008005bb0
_n51_wifi_core_code_fffffff008005bb0:
// 0xfffffff008005bb0: ldr x0, [x0, #0x1db0]
ldr x0, [x0, #7632]
.globl _n51_wifi_core_code_fffffff008005bb4
_n51_wifi_core_code_fffffff008005bb4:
// 0xfffffff008005bb4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008005bb8
_n51_wifi_core_code_fffffff008005bb8:
// 0xfffffff008005bb8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008005bbc
_n51_wifi_core_code_fffffff008005bbc:
// 0xfffffff008005bbc: mov w9, #0x1a2c
mov w9, #0x1a2c
.globl _n51_wifi_core_code_fffffff008005bc0
_n51_wifi_core_code_fffffff008005bc0:
// 0xfffffff008005bc0: add x21, x19, x9
add x21, x19, #1, lsl #12
add x21, x21, #2636
.globl _n51_wifi_core_code_fffffff008005bc4
_n51_wifi_core_code_fffffff008005bc4:
// 0xfffffff008005bc4: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff008005bc8
_n51_wifi_core_code_fffffff008005bc8:
// 0xfffffff008005bc8: b.ge #0xfffffff008005d14
b.ge _n51_wifi_core_code_fffffff008005d14
.globl _n51_wifi_core_code_fffffff008005bcc
_n51_wifi_core_code_fffffff008005bcc:
// 0xfffffff008005bcc: mov w20, #0x2c5
mov w20, #0x2c5
.globl _n51_wifi_core_code_fffffff008005bd0
_n51_wifi_core_code_fffffff008005bd0:
// 0xfffffff008005bd0: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff008005bd4
_n51_wifi_core_code_fffffff008005bd4:
// 0xfffffff008005bd4: ldr w8, [x21]
ldr w8, [x21]
.globl _n51_wifi_core_code_fffffff008005bd8
_n51_wifi_core_code_fffffff008005bd8:
// 0xfffffff008005bd8: tbnz w8, #0xd, #0xfffffff008005cdc
tbnz w8, #0xd, _n51_wifi_core_code_fffffff008005cdc
.globl _n51_wifi_core_code_fffffff008005bdc
_n51_wifi_core_code_fffffff008005bdc:
// 0xfffffff008005bdc: tbnz w8, #4, #0xfffffff008005ce0
tbnz w8, #4, _n51_wifi_core_code_fffffff008005ce0
.globl _n51_wifi_core_code_fffffff008005be0
_n51_wifi_core_code_fffffff008005be0:
// 0xfffffff008005be0: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008005be4
_n51_wifi_core_code_fffffff008005be4:
// 0xfffffff008005be4: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008005be8
_n51_wifi_core_code_fffffff008005be8:
// 0xfffffff008005be8: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008005bec
_n51_wifi_core_code_fffffff008005bec:
// 0xfffffff008005bec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008005bf0
_n51_wifi_core_code_fffffff008005bf0:
// 0xfffffff008005bf0: mov w0, #0x10
mov w0, #0x10
.globl _n51_wifi_core_code_fffffff008005bf4
_n51_wifi_core_code_fffffff008005bf4:
// 0xfffffff008005bf4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008005bf8
_n51_wifi_core_code_fffffff008005bf8:
// 0xfffffff008005bf8: bl #0xfffffff007bd7e0c
bl _OSBitOrAtomic
.globl _n51_wifi_core_code_fffffff008005bfc
_n51_wifi_core_code_fffffff008005bfc:
// 0xfffffff008005bfc: ldr x0, [x19, #0x690]
ldr x0, [x19, #1712]
.globl _n51_wifi_core_code_fffffff008005c00
_n51_wifi_core_code_fffffff008005c00:
// 0xfffffff008005c00: cbz x0, #0xfffffff008005c10
cbz x0, _n51_wifi_core_code_fffffff008005c10
.globl _n51_wifi_core_code_fffffff008005c04
_n51_wifi_core_code_fffffff008005c04:
// 0xfffffff008005c04: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008005c08
_n51_wifi_core_code_fffffff008005c08:
// 0xfffffff008005c08: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008005c0c
_n51_wifi_core_code_fffffff008005c0c:
// 0xfffffff008005c0c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008005c10
_n51_wifi_core_code_fffffff008005c10:
// 0xfffffff008005c10: str x22, [x19, #0x690]
str x22, [x19, #1712]
.globl _n51_wifi_core_code_fffffff008005c14
_n51_wifi_core_code_fffffff008005c14:
// 0xfffffff008005c14: mov w23, #1
mov w23, #1
.globl _n51_wifi_core_code_fffffff008005c18
_n51_wifi_core_code_fffffff008005c18:
// 0xfffffff008005c18: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008005c1c
_n51_wifi_core_code_fffffff008005c1c:
// 0xfffffff008005c1c: bl #0xfffffff008005a28
bl _n51_wifi_core_code_fffffff008005a28
.globl _n51_wifi_core_code_fffffff008005c20
_n51_wifi_core_code_fffffff008005c20:
// 0xfffffff008005c20: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008005c24
_n51_wifi_core_code_fffffff008005c24:
// 0xfffffff008005c24: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008005c28
_n51_wifi_core_code_fffffff008005c28:
// 0xfffffff008005c28: bl #0xfffffff0080062b4
bl _n51_wifi_core_code_fffffff0080062b4
.globl _n51_wifi_core_code_fffffff008005c2c
_n51_wifi_core_code_fffffff008005c2c:
// 0xfffffff008005c2c: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008005c30
_n51_wifi_core_code_fffffff008005c30:
// 0xfffffff008005c30: cbz w0, #0xfffffff008005c44
cbz w0, _n51_wifi_core_code_fffffff008005c44
.globl _n51_wifi_core_code_fffffff008005c34
_n51_wifi_core_code_fffffff008005c34:
// 0xfffffff008005c34: add w8, w23, #1
add w8, w23, #1
.globl _n51_wifi_core_code_fffffff008005c38
_n51_wifi_core_code_fffffff008005c38:
// 0xfffffff008005c38: cmp w23, #3
cmp w23, #3
.globl _n51_wifi_core_code_fffffff008005c3c
_n51_wifi_core_code_fffffff008005c3c:
// 0xfffffff008005c3c: mov x23, x8
mov x23, x8
.globl _n51_wifi_core_code_fffffff008005c40
_n51_wifi_core_code_fffffff008005c40:
// 0xfffffff008005c40: b.lo #0xfffffff008005c18
b.lo _n51_wifi_core_code_fffffff008005c18
.globl _n51_wifi_core_code_fffffff008005c44
_n51_wifi_core_code_fffffff008005c44:
// 0xfffffff008005c44: mov w0, #-0x11
mov w0, #-0x11
.globl _n51_wifi_core_code_fffffff008005c48
_n51_wifi_core_code_fffffff008005c48:
// 0xfffffff008005c48: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008005c4c
_n51_wifi_core_code_fffffff008005c4c:
// 0xfffffff008005c4c: bl #0xfffffff007bd7df4
bl _OSBitAndAtomic
.globl _n51_wifi_core_code_fffffff008005c50
_n51_wifi_core_code_fffffff008005c50:
// 0xfffffff008005c50: cbnz w20, #0xfffffff008005ccc
cbnz w20, _n51_wifi_core_code_fffffff008005ccc
.globl _n51_wifi_core_code_fffffff008005c54
_n51_wifi_core_code_fffffff008005c54:
// 0xfffffff008005c54: ldr w8, [x21]
ldr w8, [x21]
.globl _n51_wifi_core_code_fffffff008005c58
_n51_wifi_core_code_fffffff008005c58:
// 0xfffffff008005c58: tbnz w8, #7, #0xfffffff008005cc0
tbnz w8, #7, _n51_wifi_core_code_fffffff008005cc0
.globl _n51_wifi_core_code_fffffff008005c5c
_n51_wifi_core_code_fffffff008005c5c:
// 0xfffffff008005c5c: movi v0.16b, #0
movi v0.16b, #0
.globl _n51_wifi_core_code_fffffff008005c60
_n51_wifi_core_code_fffffff008005c60:
// 0xfffffff008005c60: stp q0, q0, [sp, #0x20]
stp q0, q0, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008005c64
_n51_wifi_core_code_fffffff008005c64:
// 0xfffffff008005c64: stp q0, q0, [sp, #0x40]
stp q0, q0, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008005c68
_n51_wifi_core_code_fffffff008005c68:
// 0xfffffff008005c68: str xzr, [sp, #0xd0]
str xzr, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff008005c6c
_n51_wifi_core_code_fffffff008005c6c:
// 0xfffffff008005c6c: stp q0, q0, [sp, #0xb0]
stp q0, q0, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff008005c70
_n51_wifi_core_code_fffffff008005c70:
// 0xfffffff008005c70: stp q0, q0, [sp, #0x90]
stp q0, q0, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008005c74
_n51_wifi_core_code_fffffff008005c74:
// 0xfffffff008005c74: stp q0, q0, [sp, #0x70]
stp q0, q0, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008005c78
_n51_wifi_core_code_fffffff008005c78:
// 0xfffffff008005c78: str q0, [sp, #0x60]
str q0, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008005c7c
_n51_wifi_core_code_fffffff008005c7c:
// 0xfffffff008005c7c: mov w8, #3
mov w8, #3
.globl _n51_wifi_core_code_fffffff008005c80
_n51_wifi_core_code_fffffff008005c80:
// 0xfffffff008005c80: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff008005c84
_n51_wifi_core_code_fffffff008005c84:
// 0xfffffff008005c84: str w9, [sp, #0x28]
str w9, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008005c88
_n51_wifi_core_code_fffffff008005c88:
// 0xfffffff008005c88: str w8, [sp, #0x20]
str w8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008005c8c
_n51_wifi_core_code_fffffff008005c8c:
// 0xfffffff008005c8c: mov w8, #0x2803
mov w8, #0x2803
.globl _n51_wifi_core_code_fffffff008005c90
_n51_wifi_core_code_fffffff008005c90:
// 0xfffffff008005c90: movk w8, #0xe082, lsl #16
movk w8, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff008005c94
_n51_wifi_core_code_fffffff008005c94:
// 0xfffffff008005c94: str w8, [sp, #0x30]
str w8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008005c98
_n51_wifi_core_code_fffffff008005c98:
// 0xfffffff008005c98: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008005c9c
_n51_wifi_core_code_fffffff008005c9c:
// 0xfffffff008005c9c: ldr x8, [x8, #0x8f8]
ldr x8, [x8, #2376]
.globl _n51_wifi_core_code_fffffff008005ca0
_n51_wifi_core_code_fffffff008005ca0:
// 0xfffffff008005ca0: mov w1, #0x37
mov w1, #0x37
.globl _n51_wifi_core_code_fffffff008005ca4
_n51_wifi_core_code_fffffff008005ca4:
// 0xfffffff008005ca4: add x2, sp, #0x20
add x2, sp, #0x20
.globl _n51_wifi_core_code_fffffff008005ca8
_n51_wifi_core_code_fffffff008005ca8:
// 0xfffffff008005ca8: mov w3, #0xb8
mov w3, #0xb8
.globl _n51_wifi_core_code_fffffff008005cac
_n51_wifi_core_code_fffffff008005cac:
// 0xfffffff008005cac: mov w4, #0
mov w4, #0
.globl _n51_wifi_core_code_fffffff008005cb0
_n51_wifi_core_code_fffffff008005cb0:
// 0xfffffff008005cb0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008005cb4
_n51_wifi_core_code_fffffff008005cb4:
// 0xfffffff008005cb4: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff008005cb8
_n51_wifi_core_code_fffffff008005cb8:
// 0xfffffff008005cb8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008005cbc
_n51_wifi_core_code_fffffff008005cbc:
// 0xfffffff008005cbc: ldr w8, [x19, #0x1a2c]
ldr w8, [x19, #6732]
.globl _n51_wifi_core_code_fffffff008005cc0
_n51_wifi_core_code_fffffff008005cc0:
// 0xfffffff008005cc0: tbnz w8, #7, #0xfffffff008005ccc
tbnz w8, #7, _n51_wifi_core_code_fffffff008005ccc
.globl _n51_wifi_core_code_fffffff008005cc4
_n51_wifi_core_code_fffffff008005cc4:
// 0xfffffff008005cc4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008005cc8
_n51_wifi_core_code_fffffff008005cc8:
// 0xfffffff008005cc8: bl #0xfffffff008005ee4
bl _n51_wifi_core_code_fffffff008005ee4
.globl _n51_wifi_core_code_fffffff008005ccc
_n51_wifi_core_code_fffffff008005ccc:
// 0xfffffff008005ccc: ldr x0, [x19, #0xa08]
ldr x0, [x19, #2600]
.globl _n51_wifi_core_code_fffffff008005cd0
_n51_wifi_core_code_fffffff008005cd0:
// 0xfffffff008005cd0: cbz x0, #0xfffffff008005ce0
cbz x0, _n51_wifi_core_code_fffffff008005ce0
.globl _n51_wifi_core_code_fffffff008005cd4
_n51_wifi_core_code_fffffff008005cd4:
// 0xfffffff008005cd4: bl #0xfffffff008063bf8
bl _n51_wifi_core_code_fffffff008063bf8
.globl _n51_wifi_core_code_fffffff008005cd8
_n51_wifi_core_code_fffffff008005cd8:
// 0xfffffff008005cd8: b #0xfffffff008005ce0
b _n51_wifi_core_code_fffffff008005ce0
.globl _n51_wifi_core_code_fffffff008005cdc
_n51_wifi_core_code_fffffff008005cdc:
// 0xfffffff008005cdc: add w20, w20, #0x1d
add w20, w20, #0x1d
.globl _n51_wifi_core_code_fffffff008005ce0
_n51_wifi_core_code_fffffff008005ce0:
// 0xfffffff008005ce0: ldur x8, [x29, #-0x38]
ldur x8, [x29, #-0x38]
.globl _n51_wifi_core_code_fffffff008005ce4
_n51_wifi_core_code_fffffff008005ce4:
// 0xfffffff008005ce4: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008005ce8
_n51_wifi_core_code_fffffff008005ce8:
// 0xfffffff008005ce8: nop 
nop 
.globl _n51_wifi_core_code_fffffff008005cec
_n51_wifi_core_code_fffffff008005cec:
// 0xfffffff008005cec: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff008005cf0
_n51_wifi_core_code_fffffff008005cf0:
// 0xfffffff008005cf0: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff008005cf4
_n51_wifi_core_code_fffffff008005cf4:
// 0xfffffff008005cf4: b.ne #0xfffffff008005d3c
b.ne _n51_wifi_core_code_fffffff008005d3c
.globl _n51_wifi_core_code_fffffff008005cf8
_n51_wifi_core_code_fffffff008005cf8:
// 0xfffffff008005cf8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008005cfc
_n51_wifi_core_code_fffffff008005cfc:
// 0xfffffff008005cfc: ldp x29, x30, [sp, #0x110]
ldp x29, x30, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff008005d00
_n51_wifi_core_code_fffffff008005d00:
// 0xfffffff008005d00: ldp x20, x19, [sp, #0x100]
ldp x20, x19, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff008005d04
_n51_wifi_core_code_fffffff008005d04:
// 0xfffffff008005d04: ldp x22, x21, [sp, #0xf0]
ldp x22, x21, [sp, #0xf0]
.globl _n51_wifi_core_code_fffffff008005d08
_n51_wifi_core_code_fffffff008005d08:
// 0xfffffff008005d08: ldp x24, x23, [sp, #0xe0]
ldp x24, x23, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008005d0c
_n51_wifi_core_code_fffffff008005d0c:
// 0xfffffff008005d0c: add sp, sp, #0x120
add sp, sp, #0x120
.globl _n51_wifi_core_code_fffffff008005d10
_n51_wifi_core_code_fffffff008005d10:
// 0xfffffff008005d10: ret 
ret 
.globl _n51_wifi_core_code_fffffff008005d14
_n51_wifi_core_code_fffffff008005d14:
// 0xfffffff008005d14: ldr w8, [x21]
ldr w8, [x21]
.globl _n51_wifi_core_code_fffffff008005d18
_n51_wifi_core_code_fffffff008005d18:
// 0xfffffff008005d18: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008005d1c
_n51_wifi_core_code_fffffff008005d1c:
// 0xfffffff008005d1c: mov w8, #0xa7a
mov w8, #0xa7a
.globl _n51_wifi_core_code_fffffff008005d20
_n51_wifi_core_code_fffffff008005d20:
// 0xfffffff008005d20: adrp x9, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008005d24
_n51_wifi_core_code_fffffff008005d24:
// 0xfffffff008005d24: add x9, x9, #0xf5a
adrp x9, L_n51_image_string_fffffff00723df5a@PAGE
add x9, x9, L_n51_image_string_fffffff00723df5a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008005d28
_n51_wifi_core_code_fffffff008005d28:
// 0xfffffff008005d28: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008005d2c
_n51_wifi_core_code_fffffff008005d2c:
// 0xfffffff008005d2c: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008005d30
_n51_wifi_core_code_fffffff008005d30:
// 0xfffffff008005d30: add x1, x1, #0xf46
adrp x1, L_n51_image_string_fffffff00723df46@PAGE
add x1, x1, L_n51_image_string_fffffff00723df46@PAGEOFF
.globl _n51_wifi_core_code_fffffff008005d34
_n51_wifi_core_code_fffffff008005d34:
// 0xfffffff008005d34: bl #0xfffffff007f69ad0
bl _n51_wifi_image_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff008005d38
_n51_wifi_core_code_fffffff008005d38:
// 0xfffffff008005d38: b #0xfffffff008005bcc
b _n51_wifi_core_code_fffffff008005bcc
.globl _n51_wifi_core_code_fffffff008005d3c
_n51_wifi_core_code_fffffff008005d3c:
// 0xfffffff008005d3c: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff008005ee4
_n51_wifi_core_code_fffffff008005ee4:
// 0xfffffff008005ee4: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008005ee8
_n51_wifi_core_code_fffffff008005ee8:
// 0xfffffff008005ee8: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008005eec
_n51_wifi_core_code_fffffff008005eec:
// 0xfffffff008005eec: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008005ef0
_n51_wifi_core_code_fffffff008005ef0:
// 0xfffffff008005ef0: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008005ef4
_n51_wifi_core_code_fffffff008005ef4:
// 0xfffffff008005ef4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008005ef8
_n51_wifi_core_code_fffffff008005ef8:
// 0xfffffff008005ef8: add x0, sp, #8
add x0, sp, #8
.globl _n51_wifi_core_code_fffffff008005efc
_n51_wifi_core_code_fffffff008005efc:
// 0xfffffff008005efc: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff008005f00
_n51_wifi_core_code_fffffff008005f00:
// 0xfffffff008005f00: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008005f04
_n51_wifi_core_code_fffffff008005f04:
// 0xfffffff008005f04: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff008005f08
_n51_wifi_core_code_fffffff008005f08:
// 0xfffffff008005f08: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008005f0c
_n51_wifi_core_code_fffffff008005f0c:
// 0xfffffff008005f0c: str w8, [sp, #8]
str w8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008005f10
_n51_wifi_core_code_fffffff008005f10:
// 0xfffffff008005f10: ldr x5, [x19, #0x1b98]
ldr x5, [x19, #7096]
.globl _n51_wifi_core_code_fffffff008005f14
_n51_wifi_core_code_fffffff008005f14:
// 0xfffffff008005f14: cbz x5, #0xfffffff008005f38
cbz x5, _n51_wifi_core_code_fffffff008005f38
.globl _n51_wifi_core_code_fffffff008005f18
_n51_wifi_core_code_fffffff008005f18:
// 0xfffffff008005f18: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008005f1c
_n51_wifi_core_code_fffffff008005f1c:
// 0xfffffff008005f1c: ldr x8, [x8, #0x8f8]
ldr x8, [x8, #2376]
.globl _n51_wifi_core_code_fffffff008005f20
_n51_wifi_core_code_fffffff008005f20:
// 0xfffffff008005f20: mov w1, #0x31
mov w1, #0x31
.globl _n51_wifi_core_code_fffffff008005f24
_n51_wifi_core_code_fffffff008005f24:
// 0xfffffff008005f24: add x2, sp, #8
add x2, sp, #8
.globl _n51_wifi_core_code_fffffff008005f28
_n51_wifi_core_code_fffffff008005f28:
// 0xfffffff008005f28: mov w3, #4
mov w3, #4
.globl _n51_wifi_core_code_fffffff008005f2c
_n51_wifi_core_code_fffffff008005f2c:
// 0xfffffff008005f2c: mov w4, #0
mov w4, #0
.globl _n51_wifi_core_code_fffffff008005f30
_n51_wifi_core_code_fffffff008005f30:
// 0xfffffff008005f30: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008005f34
_n51_wifi_core_code_fffffff008005f34:
// 0xfffffff008005f34: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008005f38
_n51_wifi_core_code_fffffff008005f38:
// 0xfffffff008005f38: ldr x5, [x19, #0x1ba0]
ldr x5, [x19, #7104]
.globl _n51_wifi_core_code_fffffff008005f3c
_n51_wifi_core_code_fffffff008005f3c:
// 0xfffffff008005f3c: cbz x5, #0xfffffff008005f60
cbz x5, _n51_wifi_core_code_fffffff008005f60
.globl _n51_wifi_core_code_fffffff008005f40
_n51_wifi_core_code_fffffff008005f40:
// 0xfffffff008005f40: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008005f44
_n51_wifi_core_code_fffffff008005f44:
// 0xfffffff008005f44: ldr x8, [x8, #0x8f8]
ldr x8, [x8, #2376]
.globl _n51_wifi_core_code_fffffff008005f48
_n51_wifi_core_code_fffffff008005f48:
// 0xfffffff008005f48: mov w1, #0x31
mov w1, #0x31
.globl _n51_wifi_core_code_fffffff008005f4c
_n51_wifi_core_code_fffffff008005f4c:
// 0xfffffff008005f4c: add x2, sp, #8
add x2, sp, #8
.globl _n51_wifi_core_code_fffffff008005f50
_n51_wifi_core_code_fffffff008005f50:
// 0xfffffff008005f50: mov w3, #4
mov w3, #4
.globl _n51_wifi_core_code_fffffff008005f54
_n51_wifi_core_code_fffffff008005f54:
// 0xfffffff008005f54: mov w4, #0
mov w4, #0
.globl _n51_wifi_core_code_fffffff008005f58
_n51_wifi_core_code_fffffff008005f58:
// 0xfffffff008005f58: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008005f5c
_n51_wifi_core_code_fffffff008005f5c:
// 0xfffffff008005f5c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008005f60
_n51_wifi_core_code_fffffff008005f60:
// 0xfffffff008005f60: ldr x5, [x19, #0x1ba8]
ldr x5, [x19, #7112]
.globl _n51_wifi_core_code_fffffff008005f64
_n51_wifi_core_code_fffffff008005f64:
// 0xfffffff008005f64: cbz x5, #0xfffffff008005f88
cbz x5, _n51_wifi_core_code_fffffff008005f88
.globl _n51_wifi_core_code_fffffff008005f68
_n51_wifi_core_code_fffffff008005f68:
// 0xfffffff008005f68: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008005f6c
_n51_wifi_core_code_fffffff008005f6c:
// 0xfffffff008005f6c: ldr x8, [x8, #0x8f8]
ldr x8, [x8, #2376]
.globl _n51_wifi_core_code_fffffff008005f70
_n51_wifi_core_code_fffffff008005f70:
// 0xfffffff008005f70: mov w1, #0x31
mov w1, #0x31
.globl _n51_wifi_core_code_fffffff008005f74
_n51_wifi_core_code_fffffff008005f74:
// 0xfffffff008005f74: add x2, sp, #8
add x2, sp, #8
.globl _n51_wifi_core_code_fffffff008005f78
_n51_wifi_core_code_fffffff008005f78:
// 0xfffffff008005f78: mov w3, #4
mov w3, #4
.globl _n51_wifi_core_code_fffffff008005f7c
_n51_wifi_core_code_fffffff008005f7c:
// 0xfffffff008005f7c: mov w4, #0
mov w4, #0
.globl _n51_wifi_core_code_fffffff008005f80
_n51_wifi_core_code_fffffff008005f80:
// 0xfffffff008005f80: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008005f84
_n51_wifi_core_code_fffffff008005f84:
// 0xfffffff008005f84: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008005f88
_n51_wifi_core_code_fffffff008005f88:
// 0xfffffff008005f88: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008005f8c
_n51_wifi_core_code_fffffff008005f8c:
// 0xfffffff008005f8c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008005f90
_n51_wifi_core_code_fffffff008005f90:
// 0xfffffff008005f90: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008005f94
_n51_wifi_core_code_fffffff008005f94:
// 0xfffffff008005f94: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008005f98
_n51_wifi_core_code_fffffff008005f98:
// 0xfffffff008005f98: ret 
ret 
.globl _n51_wifi_core_code_fffffff00802a1c8
_n51_wifi_core_code_fffffff00802a1c8:
// 0xfffffff00802a1c8: sub sp, sp, #0x70
sub sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff00802a1cc
_n51_wifi_core_code_fffffff00802a1cc:
// 0xfffffff00802a1cc: stp x24, x23, [sp, #0x30]
stp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00802a1d0
_n51_wifi_core_code_fffffff00802a1d0:
// 0xfffffff00802a1d0: stp x22, x21, [sp, #0x40]
stp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00802a1d4
_n51_wifi_core_code_fffffff00802a1d4:
// 0xfffffff00802a1d4: stp x20, x19, [sp, #0x50]
stp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00802a1d8
_n51_wifi_core_code_fffffff00802a1d8:
// 0xfffffff00802a1d8: stp x29, x30, [sp, #0x60]
stp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00802a1dc
_n51_wifi_core_code_fffffff00802a1dc:
// 0xfffffff00802a1dc: add x29, sp, #0x60
add x29, sp, #0x60
.globl _n51_wifi_core_code_fffffff00802a1e0
_n51_wifi_core_code_fffffff00802a1e0:
// 0xfffffff00802a1e0: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff00802a1e4
_n51_wifi_core_code_fffffff00802a1e4:
// 0xfffffff00802a1e4: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff00802a1e8
_n51_wifi_core_code_fffffff00802a1e8:
// 0xfffffff00802a1e8: mov x21, x2
mov x21, x2
.globl _n51_wifi_core_code_fffffff00802a1ec
_n51_wifi_core_code_fffffff00802a1ec:
// 0xfffffff00802a1ec: mov x22, x1
mov x22, x1
.globl _n51_wifi_core_code_fffffff00802a1f0
_n51_wifi_core_code_fffffff00802a1f0:
// 0xfffffff00802a1f0: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff00802a1f4
_n51_wifi_core_code_fffffff00802a1f4:
// 0xfffffff00802a1f4: ldr x0, [x0, #0x1db0]
ldr x0, [x0, #7632]
.globl _n51_wifi_core_code_fffffff00802a1f8
_n51_wifi_core_code_fffffff00802a1f8:
// 0xfffffff00802a1f8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802a1fc
_n51_wifi_core_code_fffffff00802a1fc:
// 0xfffffff00802a1fc: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802a200
_n51_wifi_core_code_fffffff00802a200:
// 0xfffffff00802a200: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00802a204
_n51_wifi_core_code_fffffff00802a204:
// 0xfffffff00802a204: b.lt #0xfffffff00802a210
b.lt _n51_wifi_core_code_fffffff00802a210
.globl _n51_wifi_core_code_fffffff00802a208
_n51_wifi_core_code_fffffff00802a208:
// 0xfffffff00802a208: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00802a20c
_n51_wifi_core_code_fffffff00802a20c:
// 0xfffffff00802a20c: tbnz w8, #7, #0xfffffff00802a244
tbnz w8, #7, _n51_wifi_core_code_fffffff00802a244
.globl _n51_wifi_core_code_fffffff00802a210
_n51_wifi_core_code_fffffff00802a210:
// 0xfffffff00802a210: ldr x0, [x23, #0xa10]
ldr x0, [x23, #2608]
.globl _n51_wifi_core_code_fffffff00802a214
_n51_wifi_core_code_fffffff00802a214:
// 0xfffffff00802a214: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00802a218
_n51_wifi_core_code_fffffff00802a218:
// 0xfffffff00802a218: ldr x5, [x8, #0x548]
ldr x5, [x8, #1360]
.globl _n51_wifi_core_code_fffffff00802a21c
_n51_wifi_core_code_fffffff00802a21c:
// 0xfffffff00802a21c: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00802a220
_n51_wifi_core_code_fffffff00802a220:
// 0xfffffff00802a220: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00802a224
_n51_wifi_core_code_fffffff00802a224:
// 0xfffffff00802a224: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff00802a228
_n51_wifi_core_code_fffffff00802a228:
// 0xfffffff00802a228: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff00802a22c
_n51_wifi_core_code_fffffff00802a22c:
// 0xfffffff00802a22c: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00802a230
_n51_wifi_core_code_fffffff00802a230:
// 0xfffffff00802a230: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00802a234
_n51_wifi_core_code_fffffff00802a234:
// 0xfffffff00802a234: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00802a238
_n51_wifi_core_code_fffffff00802a238:
// 0xfffffff00802a238: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00802a23c
_n51_wifi_core_code_fffffff00802a23c:
// 0xfffffff00802a23c: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff00802a240
_n51_wifi_core_code_fffffff00802a240:
// 0xfffffff00802a240: br x5
br x5
.globl _n51_wifi_core_code_fffffff00802a244
_n51_wifi_core_code_fffffff00802a244:
// 0xfffffff00802a244: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a248
_n51_wifi_core_code_fffffff00802a248:
// 0xfffffff00802a248: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a24c
_n51_wifi_core_code_fffffff00802a24c:
// 0xfffffff00802a24c: mov w8, #0xa21
mov w8, #0xa21
.globl _n51_wifi_core_code_fffffff00802a250
_n51_wifi_core_code_fffffff00802a250:
// 0xfffffff00802a250: adrp x9, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a254
_n51_wifi_core_code_fffffff00802a254:
// 0xfffffff00802a254: add x9, x9, #0x949
adrp x9, L_n51_image_string_fffffff00724b949@PAGE
add x9, x9, L_n51_image_string_fffffff00724b949@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a258
_n51_wifi_core_code_fffffff00802a258:
// 0xfffffff00802a258: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802a25c
_n51_wifi_core_code_fffffff00802a25c:
// 0xfffffff00802a25c: adrp x2, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a260
_n51_wifi_core_code_fffffff00802a260:
// 0xfffffff00802a260: add x2, x2, #0x908
adrp x2, L_n51_image_string_fffffff00724b908@PAGE
add x2, x2, L_n51_image_string_fffffff00724b908@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a264
_n51_wifi_core_code_fffffff00802a264:
// 0xfffffff00802a264: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00802a268
_n51_wifi_core_code_fffffff00802a268:
// 0xfffffff00802a268: bl #0xfffffff007f69b04
bl _n51_wifi_image_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00802a26c
_n51_wifi_core_code_fffffff00802a26c:
// 0xfffffff00802a26c: b #0xfffffff00802a210
b _n51_wifi_core_code_fffffff00802a210
.globl _n51_wifi_core_code_fffffff00802a270
_n51_wifi_core_code_fffffff00802a270:
// 0xfffffff00802a270: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00802a274
_n51_wifi_core_code_fffffff00802a274:
// 0xfffffff00802a274: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a278
_n51_wifi_core_code_fffffff00802a278:
// 0xfffffff00802a278: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a27c
_n51_wifi_core_code_fffffff00802a27c:
// 0xfffffff00802a27c: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00802a280
_n51_wifi_core_code_fffffff00802a280:
// 0xfffffff00802a280: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00802a284
_n51_wifi_core_code_fffffff00802a284:
// 0xfffffff00802a284: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff00802a288
_n51_wifi_core_code_fffffff00802a288:
// 0xfffffff00802a288: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00802a28c
_n51_wifi_core_code_fffffff00802a28c:
// 0xfffffff00802a28c: ldr x0, [x0, #0x1db0]
ldr x0, [x0, #7632]
.globl _n51_wifi_core_code_fffffff00802a290
_n51_wifi_core_code_fffffff00802a290:
// 0xfffffff00802a290: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802a294
_n51_wifi_core_code_fffffff00802a294:
// 0xfffffff00802a294: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802a298
_n51_wifi_core_code_fffffff00802a298:
// 0xfffffff00802a298: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00802a29c
_n51_wifi_core_code_fffffff00802a29c:
// 0xfffffff00802a29c: b.lt #0xfffffff00802a2a8
b.lt _n51_wifi_core_code_fffffff00802a2a8
.globl _n51_wifi_core_code_fffffff00802a2a0
_n51_wifi_core_code_fffffff00802a2a0:
// 0xfffffff00802a2a0: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00802a2a4
_n51_wifi_core_code_fffffff00802a2a4:
// 0xfffffff00802a2a4: tbnz w8, #7, #0xfffffff00802a314
tbnz w8, #7, _n51_wifi_core_code_fffffff00802a314
.globl _n51_wifi_core_code_fffffff00802a2a8
_n51_wifi_core_code_fffffff00802a2a8:
// 0xfffffff00802a2a8: ldr x21, [x20, #0xa18]
ldr x21, [x20, #2616]
.globl _n51_wifi_core_code_fffffff00802a2ac
_n51_wifi_core_code_fffffff00802a2ac:
// 0xfffffff00802a2ac: adr x1, #0xfffffff00804c0bc
adrp x1, _n51_wifi_core_code_fffffff00804c0bc@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00804c0bc@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00802a2b0
_n51_wifi_core_code_fffffff00802a2b0:
// 0xfffffff00802a2b0: nop 
nop 
.globl _n51_wifi_core_code_fffffff00802a2b4
_n51_wifi_core_code_fffffff00802a2b4:
// 0xfffffff00802a2b4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00802a2b8
_n51_wifi_core_code_fffffff00802a2b8:
// 0xfffffff00802a2b8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00802a2bc
_n51_wifi_core_code_fffffff00802a2bc:
// 0xfffffff00802a2bc: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00802a2c0
_n51_wifi_core_code_fffffff00802a2c0:
// 0xfffffff00802a2c0: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00802a2c4
_n51_wifi_core_code_fffffff00802a2c4:
// 0xfffffff00802a2c4: ldr x1, [x19, #0x18]
ldr x1, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00802a2c8
_n51_wifi_core_code_fffffff00802a2c8:
// 0xfffffff00802a2c8: add x2, x19, #0x20
add x2, x19, #0x20
.globl _n51_wifi_core_code_fffffff00802a2cc
_n51_wifi_core_code_fffffff00802a2cc:
// 0xfffffff00802a2cc: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00802a2d0
_n51_wifi_core_code_fffffff00802a2d0:
// 0xfffffff00802a2d0: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff00802a2d4
_n51_wifi_core_code_fffffff00802a2d4:
// 0xfffffff00802a2d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00802a2d8
_n51_wifi_core_code_fffffff00802a2d8:
// 0xfffffff00802a2d8: cbz w0, #0xfffffff00802a2f0
cbz w0, _n51_wifi_core_code_fffffff00802a2f0
.globl _n51_wifi_core_code_fffffff00802a2dc
_n51_wifi_core_code_fffffff00802a2dc:
// 0xfffffff00802a2dc: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00802a2e0
_n51_wifi_core_code_fffffff00802a2e0:
// 0xfffffff00802a2e0: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a2e4
_n51_wifi_core_code_fffffff00802a2e4:
// 0xfffffff00802a2e4: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a2e8
_n51_wifi_core_code_fffffff00802a2e8:
// 0xfffffff00802a2e8: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00802a2ec
_n51_wifi_core_code_fffffff00802a2ec:
// 0xfffffff00802a2ec: ret 
ret 
.globl _n51_wifi_core_code_fffffff00802a2f0
_n51_wifi_core_code_fffffff00802a2f0:
// 0xfffffff00802a2f0: ldr x0, [x20, #0xa10]
ldr x0, [x20, #2608]
.globl _n51_wifi_core_code_fffffff00802a2f4
_n51_wifi_core_code_fffffff00802a2f4:
// 0xfffffff00802a2f4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00802a2f8
_n51_wifi_core_code_fffffff00802a2f8:
// 0xfffffff00802a2f8: ldr x2, [x8, #0x550]
ldr x2, [x8, #1368]
.globl _n51_wifi_core_code_fffffff00802a2fc
_n51_wifi_core_code_fffffff00802a2fc:
// 0xfffffff00802a2fc: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00802a300
_n51_wifi_core_code_fffffff00802a300:
// 0xfffffff00802a300: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00802a304
_n51_wifi_core_code_fffffff00802a304:
// 0xfffffff00802a304: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a308
_n51_wifi_core_code_fffffff00802a308:
// 0xfffffff00802a308: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a30c
_n51_wifi_core_code_fffffff00802a30c:
// 0xfffffff00802a30c: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00802a310
_n51_wifi_core_code_fffffff00802a310:
// 0xfffffff00802a310: br x2
br x2
.globl _n51_wifi_core_code_fffffff00802a314
_n51_wifi_core_code_fffffff00802a314:
// 0xfffffff00802a314: mov w8, #0xa2c
mov w8, #0xa2c
.globl _n51_wifi_core_code_fffffff00802a318
_n51_wifi_core_code_fffffff00802a318:
// 0xfffffff00802a318: adrp x9, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a31c
_n51_wifi_core_code_fffffff00802a31c:
// 0xfffffff00802a31c: add x9, x9, #0x958
adrp x9, L_n51_image_string_fffffff00724b958@PAGE
add x9, x9, L_n51_image_string_fffffff00724b958@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a320
_n51_wifi_core_code_fffffff00802a320:
// 0xfffffff00802a320: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802a324
_n51_wifi_core_code_fffffff00802a324:
// 0xfffffff00802a324: adrp x2, #0xfffffff00725d000
nop
.globl _n51_wifi_core_code_fffffff00802a328
_n51_wifi_core_code_fffffff00802a328:
// 0xfffffff00802a328: add x2, x2, #0xed0
adrp x2, L_n51_image_string_fffffff00725ded0@PAGE
add x2, x2, L_n51_image_string_fffffff00725ded0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a32c
_n51_wifi_core_code_fffffff00802a32c:
// 0xfffffff00802a32c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00802a330
_n51_wifi_core_code_fffffff00802a330:
// 0xfffffff00802a330: bl #0xfffffff007f69b04
bl _n51_wifi_image_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00802a334
_n51_wifi_core_code_fffffff00802a334:
// 0xfffffff00802a334: b #0xfffffff00802a2a8
b _n51_wifi_core_code_fffffff00802a2a8
.globl _n51_wifi_core_code_fffffff00802a338
_n51_wifi_core_code_fffffff00802a338:
// 0xfffffff00802a338: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00802a33c
_n51_wifi_core_code_fffffff00802a33c:
// 0xfffffff00802a33c: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a340
_n51_wifi_core_code_fffffff00802a340:
// 0xfffffff00802a340: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a344
_n51_wifi_core_code_fffffff00802a344:
// 0xfffffff00802a344: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00802a348
_n51_wifi_core_code_fffffff00802a348:
// 0xfffffff00802a348: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00802a34c
_n51_wifi_core_code_fffffff00802a34c:
// 0xfffffff00802a34c: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff00802a350
_n51_wifi_core_code_fffffff00802a350:
// 0xfffffff00802a350: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00802a354
_n51_wifi_core_code_fffffff00802a354:
// 0xfffffff00802a354: ldr x0, [x0, #0x1db0]
ldr x0, [x0, #7632]
.globl _n51_wifi_core_code_fffffff00802a358
_n51_wifi_core_code_fffffff00802a358:
// 0xfffffff00802a358: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802a35c
_n51_wifi_core_code_fffffff00802a35c:
// 0xfffffff00802a35c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802a360
_n51_wifi_core_code_fffffff00802a360:
// 0xfffffff00802a360: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00802a364
_n51_wifi_core_code_fffffff00802a364:
// 0xfffffff00802a364: b.lt #0xfffffff00802a370
b.lt _n51_wifi_core_code_fffffff00802a370
.globl _n51_wifi_core_code_fffffff00802a368
_n51_wifi_core_code_fffffff00802a368:
// 0xfffffff00802a368: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00802a36c
_n51_wifi_core_code_fffffff00802a36c:
// 0xfffffff00802a36c: tbnz w8, #7, #0xfffffff00802a4a0
tbnz w8, #7, _n51_wifi_core_code_fffffff00802a4a0
.globl _n51_wifi_core_code_fffffff00802a370
_n51_wifi_core_code_fffffff00802a370:
// 0xfffffff00802a370: ldr x22, [x20, #0xa18]
ldr x22, [x20, #2616]
.globl _n51_wifi_core_code_fffffff00802a374
_n51_wifi_core_code_fffffff00802a374:
// 0xfffffff00802a374: adr x1, #0xfffffff00804d7f4
adrp x1, _n51_wifi_core_code_fffffff00804d7f4@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00804d7f4@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00802a378
_n51_wifi_core_code_fffffff00802a378:
// 0xfffffff00802a378: nop 
nop 
.globl _n51_wifi_core_code_fffffff00802a37c
_n51_wifi_core_code_fffffff00802a37c:
// 0xfffffff00802a37c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00802a380
_n51_wifi_core_code_fffffff00802a380:
// 0xfffffff00802a380: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00802a384
_n51_wifi_core_code_fffffff00802a384:
// 0xfffffff00802a384: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00802a388
_n51_wifi_core_code_fffffff00802a388:
// 0xfffffff00802a388: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00802a38c
_n51_wifi_core_code_fffffff00802a38c:
// 0xfffffff00802a38c: ldr x1, [x19, #0x18]
ldr x1, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00802a390
_n51_wifi_core_code_fffffff00802a390:
// 0xfffffff00802a390: add x21, x19, #0x20
add x21, x19, #0x20
.globl _n51_wifi_core_code_fffffff00802a394
_n51_wifi_core_code_fffffff00802a394:
// 0xfffffff00802a394: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00802a398
_n51_wifi_core_code_fffffff00802a398:
// 0xfffffff00802a398: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00802a39c
_n51_wifi_core_code_fffffff00802a39c:
// 0xfffffff00802a39c: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff00802a3a0
_n51_wifi_core_code_fffffff00802a3a0:
// 0xfffffff00802a3a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00802a3a4
_n51_wifi_core_code_fffffff00802a3a4:
// 0xfffffff00802a3a4: tbz w0, #0, #0xfffffff00802a434
tbz w0, #0, _n51_wifi_core_code_fffffff00802a434
.globl _n51_wifi_core_code_fffffff00802a3a8
_n51_wifi_core_code_fffffff00802a3a8:
// 0xfffffff00802a3a8: ldr x22, [x20, #0xa18]
ldr x22, [x20, #2616]
.globl _n51_wifi_core_code_fffffff00802a3ac
_n51_wifi_core_code_fffffff00802a3ac:
// 0xfffffff00802a3ac: adr x1, #0xfffffff00804d798
adrp x1, _n51_wifi_core_code_fffffff00804d798@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00804d798@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00802a3b0
_n51_wifi_core_code_fffffff00802a3b0:
// 0xfffffff00802a3b0: nop 
nop 
.globl _n51_wifi_core_code_fffffff00802a3b4
_n51_wifi_core_code_fffffff00802a3b4:
// 0xfffffff00802a3b4: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00802a3b8
_n51_wifi_core_code_fffffff00802a3b8:
// 0xfffffff00802a3b8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00802a3bc
_n51_wifi_core_code_fffffff00802a3bc:
// 0xfffffff00802a3bc: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00802a3c0
_n51_wifi_core_code_fffffff00802a3c0:
// 0xfffffff00802a3c0: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00802a3c4
_n51_wifi_core_code_fffffff00802a3c4:
// 0xfffffff00802a3c4: ldr x1, [x19, #0x18]
ldr x1, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00802a3c8
_n51_wifi_core_code_fffffff00802a3c8:
// 0xfffffff00802a3c8: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00802a3cc
_n51_wifi_core_code_fffffff00802a3cc:
// 0xfffffff00802a3cc: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00802a3d0
_n51_wifi_core_code_fffffff00802a3d0:
// 0xfffffff00802a3d0: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff00802a3d4
_n51_wifi_core_code_fffffff00802a3d4:
// 0xfffffff00802a3d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00802a3d8
_n51_wifi_core_code_fffffff00802a3d8:
// 0xfffffff00802a3d8: tbz w0, #0, #0xfffffff00802a44c
tbz w0, #0, _n51_wifi_core_code_fffffff00802a44c
.globl _n51_wifi_core_code_fffffff00802a3dc
_n51_wifi_core_code_fffffff00802a3dc:
// 0xfffffff00802a3dc: ldr x22, [x20, #0xa18]
ldr x22, [x20, #2616]
.globl _n51_wifi_core_code_fffffff00802a3e0
_n51_wifi_core_code_fffffff00802a3e0:
// 0xfffffff00802a3e0: adr x1, #0xfffffff00804d73c
adrp x1, _n51_wifi_core_code_fffffff00804d73c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00804d73c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00802a3e4
_n51_wifi_core_code_fffffff00802a3e4:
// 0xfffffff00802a3e4: nop 
nop 
.globl _n51_wifi_core_code_fffffff00802a3e8
_n51_wifi_core_code_fffffff00802a3e8:
// 0xfffffff00802a3e8: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00802a3ec
_n51_wifi_core_code_fffffff00802a3ec:
// 0xfffffff00802a3ec: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00802a3f0
_n51_wifi_core_code_fffffff00802a3f0:
// 0xfffffff00802a3f0: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00802a3f4
_n51_wifi_core_code_fffffff00802a3f4:
// 0xfffffff00802a3f4: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00802a3f8
_n51_wifi_core_code_fffffff00802a3f8:
// 0xfffffff00802a3f8: ldr x1, [x19, #0x18]
ldr x1, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00802a3fc
_n51_wifi_core_code_fffffff00802a3fc:
// 0xfffffff00802a3fc: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00802a400
_n51_wifi_core_code_fffffff00802a400:
// 0xfffffff00802a400: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00802a404
_n51_wifi_core_code_fffffff00802a404:
// 0xfffffff00802a404: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff00802a408
_n51_wifi_core_code_fffffff00802a408:
// 0xfffffff00802a408: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00802a40c
_n51_wifi_core_code_fffffff00802a40c:
// 0xfffffff00802a40c: tbz w0, #0, #0xfffffff00802a478
tbz w0, #0, _n51_wifi_core_code_fffffff00802a478
.globl _n51_wifi_core_code_fffffff00802a410
_n51_wifi_core_code_fffffff00802a410:
// 0xfffffff00802a410: ldr x0, [x20, #0xa10]
ldr x0, [x20, #2608]
.globl _n51_wifi_core_code_fffffff00802a414
_n51_wifi_core_code_fffffff00802a414:
// 0xfffffff00802a414: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00802a418
_n51_wifi_core_code_fffffff00802a418:
// 0xfffffff00802a418: ldr x2, [x8, #0x558]
ldr x2, [x8, #1376]
.globl _n51_wifi_core_code_fffffff00802a41c
_n51_wifi_core_code_fffffff00802a41c:
// 0xfffffff00802a41c: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00802a420
_n51_wifi_core_code_fffffff00802a420:
// 0xfffffff00802a420: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00802a424
_n51_wifi_core_code_fffffff00802a424:
// 0xfffffff00802a424: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a428
_n51_wifi_core_code_fffffff00802a428:
// 0xfffffff00802a428: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a42c
_n51_wifi_core_code_fffffff00802a42c:
// 0xfffffff00802a42c: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00802a430
_n51_wifi_core_code_fffffff00802a430:
// 0xfffffff00802a430: br x2
br x2
.globl _n51_wifi_core_code_fffffff00802a434
_n51_wifi_core_code_fffffff00802a434:
// 0xfffffff00802a434: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff00802a438
_n51_wifi_core_code_fffffff00802a438:
// 0xfffffff00802a438: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802a43c
_n51_wifi_core_code_fffffff00802a43c:
// 0xfffffff00802a43c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802a440
_n51_wifi_core_code_fffffff00802a440:
// 0xfffffff00802a440: tbz w8, #0x1f, #0xfffffff00802a4c4
tbz w8, #0x1f, _n51_wifi_core_code_fffffff00802a4c4
.globl _n51_wifi_core_code_fffffff00802a444
_n51_wifi_core_code_fffffff00802a444:
// 0xfffffff00802a444: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00802a448
_n51_wifi_core_code_fffffff00802a448:
// 0xfffffff00802a448: b #0xfffffff00802a48c
b _n51_wifi_core_code_fffffff00802a48c
.globl _n51_wifi_core_code_fffffff00802a44c
_n51_wifi_core_code_fffffff00802a44c:
// 0xfffffff00802a44c: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff00802a450
_n51_wifi_core_code_fffffff00802a450:
// 0xfffffff00802a450: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802a454
_n51_wifi_core_code_fffffff00802a454:
// 0xfffffff00802a454: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802a458
_n51_wifi_core_code_fffffff00802a458:
// 0xfffffff00802a458: tbnz w8, #0x1f, #0xfffffff00802a488
tbnz w8, #0x1f, _n51_wifi_core_code_fffffff00802a488
.globl _n51_wifi_core_code_fffffff00802a45c
_n51_wifi_core_code_fffffff00802a45c:
// 0xfffffff00802a45c: mov w8, #0xa4e
mov w8, #0xa4e
.globl _n51_wifi_core_code_fffffff00802a460
_n51_wifi_core_code_fffffff00802a460:
// 0xfffffff00802a460: adrp x9, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a464
_n51_wifi_core_code_fffffff00802a464:
// 0xfffffff00802a464: add x9, x9, #0x96a
adrp x9, L_n51_image_string_fffffff00724b96a@PAGE
add x9, x9, L_n51_image_string_fffffff00724b96a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a468
_n51_wifi_core_code_fffffff00802a468:
// 0xfffffff00802a468: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802a46c
_n51_wifi_core_code_fffffff00802a46c:
// 0xfffffff00802a46c: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a470
_n51_wifi_core_code_fffffff00802a470:
// 0xfffffff00802a470: add x1, x1, #0x9a0
adrp x1, L_n51_image_string_fffffff00724b9a0@PAGE
add x1, x1, L_n51_image_string_fffffff00724b9a0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a474
_n51_wifi_core_code_fffffff00802a474:
// 0xfffffff00802a474: b #0xfffffff00802a4fc
b _n51_wifi_core_code_fffffff00802a4fc
.globl _n51_wifi_core_code_fffffff00802a478
_n51_wifi_core_code_fffffff00802a478:
// 0xfffffff00802a478: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff00802a47c
_n51_wifi_core_code_fffffff00802a47c:
// 0xfffffff00802a47c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802a480
_n51_wifi_core_code_fffffff00802a480:
// 0xfffffff00802a480: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802a484
_n51_wifi_core_code_fffffff00802a484:
// 0xfffffff00802a484: tbz w8, #0x1f, #0xfffffff00802a4e4
tbz w8, #0x1f, _n51_wifi_core_code_fffffff00802a4e4
.globl _n51_wifi_core_code_fffffff00802a488
_n51_wifi_core_code_fffffff00802a488:
// 0xfffffff00802a488: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00802a48c
_n51_wifi_core_code_fffffff00802a48c:
// 0xfffffff00802a48c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00802a490
_n51_wifi_core_code_fffffff00802a490:
// 0xfffffff00802a490: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a494
_n51_wifi_core_code_fffffff00802a494:
// 0xfffffff00802a494: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a498
_n51_wifi_core_code_fffffff00802a498:
// 0xfffffff00802a498: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00802a49c
_n51_wifi_core_code_fffffff00802a49c:
// 0xfffffff00802a49c: ret 
ret 
.globl _n51_wifi_core_code_fffffff00802a4a0
_n51_wifi_core_code_fffffff00802a4a0:
// 0xfffffff00802a4a0: mov w8, #0xa40
mov w8, #0xa40
.globl _n51_wifi_core_code_fffffff00802a4a4
_n51_wifi_core_code_fffffff00802a4a4:
// 0xfffffff00802a4a4: adrp x9, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a4a8
_n51_wifi_core_code_fffffff00802a4a8:
// 0xfffffff00802a4a8: add x9, x9, #0x96a
adrp x9, L_n51_image_string_fffffff00724b96a@PAGE
add x9, x9, L_n51_image_string_fffffff00724b96a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a4ac
_n51_wifi_core_code_fffffff00802a4ac:
// 0xfffffff00802a4ac: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802a4b0
_n51_wifi_core_code_fffffff00802a4b0:
// 0xfffffff00802a4b0: adrp x2, #0xfffffff00725d000
nop
.globl _n51_wifi_core_code_fffffff00802a4b4
_n51_wifi_core_code_fffffff00802a4b4:
// 0xfffffff00802a4b4: add x2, x2, #0xed0
adrp x2, L_n51_image_string_fffffff00725ded0@PAGE
add x2, x2, L_n51_image_string_fffffff00725ded0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a4b8
_n51_wifi_core_code_fffffff00802a4b8:
// 0xfffffff00802a4b8: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00802a4bc
_n51_wifi_core_code_fffffff00802a4bc:
// 0xfffffff00802a4bc: bl #0xfffffff007f69b04
bl _n51_wifi_image_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00802a4c0
_n51_wifi_core_code_fffffff00802a4c0:
// 0xfffffff00802a4c0: b #0xfffffff00802a370
b _n51_wifi_core_code_fffffff00802a370
.globl _n51_wifi_core_code_fffffff00802a4c4
_n51_wifi_core_code_fffffff00802a4c4:
// 0xfffffff00802a4c4: mov w8, #0xa46
mov w8, #0xa46
.globl _n51_wifi_core_code_fffffff00802a4c8
_n51_wifi_core_code_fffffff00802a4c8:
// 0xfffffff00802a4c8: adrp x9, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a4cc
_n51_wifi_core_code_fffffff00802a4cc:
// 0xfffffff00802a4cc: add x9, x9, #0x96a
adrp x9, L_n51_image_string_fffffff00724b96a@PAGE
add x9, x9, L_n51_image_string_fffffff00724b96a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a4d0
_n51_wifi_core_code_fffffff00802a4d0:
// 0xfffffff00802a4d0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802a4d4
_n51_wifi_core_code_fffffff00802a4d4:
// 0xfffffff00802a4d4: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a4d8
_n51_wifi_core_code_fffffff00802a4d8:
// 0xfffffff00802a4d8: add x1, x1, #0x97c
adrp x1, L_n51_image_string_fffffff00724b97c@PAGE
add x1, x1, L_n51_image_string_fffffff00724b97c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a4dc
_n51_wifi_core_code_fffffff00802a4dc:
// 0xfffffff00802a4dc: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff00802a4e0
_n51_wifi_core_code_fffffff00802a4e0:
// 0xfffffff00802a4e0: b #0xfffffff00802a444
b _n51_wifi_core_code_fffffff00802a444
.globl _n51_wifi_core_code_fffffff00802a4e4
_n51_wifi_core_code_fffffff00802a4e4:
// 0xfffffff00802a4e4: mov w8, #0xa56
mov w8, #0xa56
.globl _n51_wifi_core_code_fffffff00802a4e8
_n51_wifi_core_code_fffffff00802a4e8:
// 0xfffffff00802a4e8: adrp x9, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a4ec
_n51_wifi_core_code_fffffff00802a4ec:
// 0xfffffff00802a4ec: add x9, x9, #0x96a
adrp x9, L_n51_image_string_fffffff00724b96a@PAGE
add x9, x9, L_n51_image_string_fffffff00724b96a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a4f0
_n51_wifi_core_code_fffffff00802a4f0:
// 0xfffffff00802a4f0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802a4f4
_n51_wifi_core_code_fffffff00802a4f4:
// 0xfffffff00802a4f4: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a4f8
_n51_wifi_core_code_fffffff00802a4f8:
// 0xfffffff00802a4f8: add x1, x1, #0x9c3
adrp x1, L_n51_image_string_fffffff00724b9c3@PAGE
add x1, x1, L_n51_image_string_fffffff00724b9c3@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a4fc
_n51_wifi_core_code_fffffff00802a4fc:
// 0xfffffff00802a4fc: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff00802a500
_n51_wifi_core_code_fffffff00802a500:
// 0xfffffff00802a500: b #0xfffffff00802a488
b _n51_wifi_core_code_fffffff00802a488
.globl _n51_wifi_core_code_fffffff00802a504
_n51_wifi_core_code_fffffff00802a504:
// 0xfffffff00802a504: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00802a508
_n51_wifi_core_code_fffffff00802a508:
// 0xfffffff00802a508: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a50c
_n51_wifi_core_code_fffffff00802a50c:
// 0xfffffff00802a50c: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a510
_n51_wifi_core_code_fffffff00802a510:
// 0xfffffff00802a510: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00802a514
_n51_wifi_core_code_fffffff00802a514:
// 0xfffffff00802a514: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff00802a518
_n51_wifi_core_code_fffffff00802a518:
// 0xfffffff00802a518: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00802a51c
_n51_wifi_core_code_fffffff00802a51c:
// 0xfffffff00802a51c: ldr x0, [x0, #0x1db0]
ldr x0, [x0, #7632]
.globl _n51_wifi_core_code_fffffff00802a520
_n51_wifi_core_code_fffffff00802a520:
// 0xfffffff00802a520: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802a524
_n51_wifi_core_code_fffffff00802a524:
// 0xfffffff00802a524: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802a528
_n51_wifi_core_code_fffffff00802a528:
// 0xfffffff00802a528: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00802a52c
_n51_wifi_core_code_fffffff00802a52c:
// 0xfffffff00802a52c: b.lt #0xfffffff00802a538
b.lt _n51_wifi_core_code_fffffff00802a538
.globl _n51_wifi_core_code_fffffff00802a530
_n51_wifi_core_code_fffffff00802a530:
// 0xfffffff00802a530: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00802a534
_n51_wifi_core_code_fffffff00802a534:
// 0xfffffff00802a534: tbnz w8, #7, #0xfffffff00802a574
tbnz w8, #7, _n51_wifi_core_code_fffffff00802a574
.globl _n51_wifi_core_code_fffffff00802a538
_n51_wifi_core_code_fffffff00802a538:
// 0xfffffff00802a538: ldr x20, [x20, #0xa18]
ldr x20, [x20, #2616]
.globl _n51_wifi_core_code_fffffff00802a53c
_n51_wifi_core_code_fffffff00802a53c:
// 0xfffffff00802a53c: adr x1, #0xfffffff00804d5d8
adrp x1, _n51_wifi_core_code_fffffff00804d5d8@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00804d5d8@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00802a540
_n51_wifi_core_code_fffffff00802a540:
// 0xfffffff00802a540: nop 
nop 
.globl _n51_wifi_core_code_fffffff00802a544
_n51_wifi_core_code_fffffff00802a544:
// 0xfffffff00802a544: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00802a548
_n51_wifi_core_code_fffffff00802a548:
// 0xfffffff00802a548: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00802a54c
_n51_wifi_core_code_fffffff00802a54c:
// 0xfffffff00802a54c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00802a550
_n51_wifi_core_code_fffffff00802a550:
// 0xfffffff00802a550: mov x4, x0
mov x4, x0
.globl _n51_wifi_core_code_fffffff00802a554
_n51_wifi_core_code_fffffff00802a554:
// 0xfffffff00802a554: ldr x1, [x19, #0x18]
ldr x1, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00802a558
_n51_wifi_core_code_fffffff00802a558:
// 0xfffffff00802a558: add x2, x19, #0x20
add x2, x19, #0x20
.globl _n51_wifi_core_code_fffffff00802a55c
_n51_wifi_core_code_fffffff00802a55c:
// 0xfffffff00802a55c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00802a560
_n51_wifi_core_code_fffffff00802a560:
// 0xfffffff00802a560: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff00802a564
_n51_wifi_core_code_fffffff00802a564:
// 0xfffffff00802a564: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a568
_n51_wifi_core_code_fffffff00802a568:
// 0xfffffff00802a568: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a56c
_n51_wifi_core_code_fffffff00802a56c:
// 0xfffffff00802a56c: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00802a570
_n51_wifi_core_code_fffffff00802a570:
// 0xfffffff00802a570: br x4
br x4
.globl _n51_wifi_core_code_fffffff00802a574
_n51_wifi_core_code_fffffff00802a574:
// 0xfffffff00802a574: mov w8, #0xa61
mov w8, #0xa61
.globl _n51_wifi_core_code_fffffff00802a578
_n51_wifi_core_code_fffffff00802a578:
// 0xfffffff00802a578: adrp x9, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a57c
_n51_wifi_core_code_fffffff00802a57c:
// 0xfffffff00802a57c: add x9, x9, #0x9e2
adrp x9, L_n51_image_string_fffffff00724b9e2@PAGE
add x9, x9, L_n51_image_string_fffffff00724b9e2@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a580
_n51_wifi_core_code_fffffff00802a580:
// 0xfffffff00802a580: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802a584
_n51_wifi_core_code_fffffff00802a584:
// 0xfffffff00802a584: adrp x2, #0xfffffff00725d000
nop
.globl _n51_wifi_core_code_fffffff00802a588
_n51_wifi_core_code_fffffff00802a588:
// 0xfffffff00802a588: add x2, x2, #0xed0
adrp x2, L_n51_image_string_fffffff00725ded0@PAGE
add x2, x2, L_n51_image_string_fffffff00725ded0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a58c
_n51_wifi_core_code_fffffff00802a58c:
// 0xfffffff00802a58c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00802a590
_n51_wifi_core_code_fffffff00802a590:
// 0xfffffff00802a590: bl #0xfffffff007f69b04
bl _n51_wifi_image_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00802a594
_n51_wifi_core_code_fffffff00802a594:
// 0xfffffff00802a594: b #0xfffffff00802a538
b _n51_wifi_core_code_fffffff00802a538
.globl _n51_wifi_core_code_fffffff00802a598
_n51_wifi_core_code_fffffff00802a598:
// 0xfffffff00802a598: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00802a59c
_n51_wifi_core_code_fffffff00802a59c:
// 0xfffffff00802a59c: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a5a0
_n51_wifi_core_code_fffffff00802a5a0:
// 0xfffffff00802a5a0: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a5a4
_n51_wifi_core_code_fffffff00802a5a4:
// 0xfffffff00802a5a4: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00802a5a8
_n51_wifi_core_code_fffffff00802a5a8:
// 0xfffffff00802a5a8: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff00802a5ac
_n51_wifi_core_code_fffffff00802a5ac:
// 0xfffffff00802a5ac: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00802a5b0
_n51_wifi_core_code_fffffff00802a5b0:
// 0xfffffff00802a5b0: ldr x0, [x0, #0x1db0]
ldr x0, [x0, #7632]
.globl _n51_wifi_core_code_fffffff00802a5b4
_n51_wifi_core_code_fffffff00802a5b4:
// 0xfffffff00802a5b4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802a5b8
_n51_wifi_core_code_fffffff00802a5b8:
// 0xfffffff00802a5b8: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802a5bc
_n51_wifi_core_code_fffffff00802a5bc:
// 0xfffffff00802a5bc: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00802a5c0
_n51_wifi_core_code_fffffff00802a5c0:
// 0xfffffff00802a5c0: b.lt #0xfffffff00802a5cc
b.lt _n51_wifi_core_code_fffffff00802a5cc
.globl _n51_wifi_core_code_fffffff00802a5c4
_n51_wifi_core_code_fffffff00802a5c4:
// 0xfffffff00802a5c4: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00802a5c8
_n51_wifi_core_code_fffffff00802a5c8:
// 0xfffffff00802a5c8: tbnz w8, #7, #0xfffffff00802a614
tbnz w8, #7, _n51_wifi_core_code_fffffff00802a614
.globl _n51_wifi_core_code_fffffff00802a5cc
_n51_wifi_core_code_fffffff00802a5cc:
// 0xfffffff00802a5cc: cbz x0, #0xfffffff00802a5f4
cbz x0, _n51_wifi_core_code_fffffff00802a5f4
.globl _n51_wifi_core_code_fffffff00802a5d0
_n51_wifi_core_code_fffffff00802a5d0:
// 0xfffffff00802a5d0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802a5d4
_n51_wifi_core_code_fffffff00802a5d4:
// 0xfffffff00802a5d4: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802a5d8
_n51_wifi_core_code_fffffff00802a5d8:
// 0xfffffff00802a5d8: cmp w9, #6
cmp w9, #6
.globl _n51_wifi_core_code_fffffff00802a5dc
_n51_wifi_core_code_fffffff00802a5dc:
// 0xfffffff00802a5dc: b.lt #0xfffffff00802a5f4
b.lt _n51_wifi_core_code_fffffff00802a5f4
.globl _n51_wifi_core_code_fffffff00802a5e0
_n51_wifi_core_code_fffffff00802a5e0:
// 0xfffffff00802a5e0: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00802a5e4
_n51_wifi_core_code_fffffff00802a5e4:
// 0xfffffff00802a5e4: tbz w8, #7, #0xfffffff00802a5f4
tbz w8, #7, _n51_wifi_core_code_fffffff00802a5f4
.globl _n51_wifi_core_code_fffffff00802a5e8
_n51_wifi_core_code_fffffff00802a5e8:
// 0xfffffff00802a5e8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00802a5ec
_n51_wifi_core_code_fffffff00802a5ec:
// 0xfffffff00802a5ec: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00802a5f0
_n51_wifi_core_code_fffffff00802a5f0:
// 0xfffffff00802a5f0: bl #0xfffffff00802a504
bl _n51_wifi_core_code_fffffff00802a504
.globl _n51_wifi_core_code_fffffff00802a5f4
_n51_wifi_core_code_fffffff00802a5f4:
// 0xfffffff00802a5f4: ldr x0, [x20, #0xa10]
ldr x0, [x20, #2608]
.globl _n51_wifi_core_code_fffffff00802a5f8
_n51_wifi_core_code_fffffff00802a5f8:
// 0xfffffff00802a5f8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00802a5fc
_n51_wifi_core_code_fffffff00802a5fc:
// 0xfffffff00802a5fc: ldr x2, [x8, #0x560]
ldr x2, [x8, #1384]
.globl _n51_wifi_core_code_fffffff00802a600
_n51_wifi_core_code_fffffff00802a600:
// 0xfffffff00802a600: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00802a604
_n51_wifi_core_code_fffffff00802a604:
// 0xfffffff00802a604: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802a608
_n51_wifi_core_code_fffffff00802a608:
// 0xfffffff00802a608: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802a60c
_n51_wifi_core_code_fffffff00802a60c:
// 0xfffffff00802a60c: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00802a610
_n51_wifi_core_code_fffffff00802a610:
// 0xfffffff00802a610: br x2
br x2
.globl _n51_wifi_core_code_fffffff00802a614
_n51_wifi_core_code_fffffff00802a614:
// 0xfffffff00802a614: mov w8, #0xa6b
mov w8, #0xa6b
.globl _n51_wifi_core_code_fffffff00802a618
_n51_wifi_core_code_fffffff00802a618:
// 0xfffffff00802a618: adrp x9, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff00802a61c
_n51_wifi_core_code_fffffff00802a61c:
// 0xfffffff00802a61c: add x9, x9, #0x9ef
adrp x9, L_n51_image_string_fffffff00724b9ef@PAGE
add x9, x9, L_n51_image_string_fffffff00724b9ef@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a620
_n51_wifi_core_code_fffffff00802a620:
// 0xfffffff00802a620: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802a624
_n51_wifi_core_code_fffffff00802a624:
// 0xfffffff00802a624: adrp x2, #0xfffffff00725d000
nop
.globl _n51_wifi_core_code_fffffff00802a628
_n51_wifi_core_code_fffffff00802a628:
// 0xfffffff00802a628: add x2, x2, #0xed0
adrp x2, L_n51_image_string_fffffff00725ded0@PAGE
add x2, x2, L_n51_image_string_fffffff00725ded0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802a62c
_n51_wifi_core_code_fffffff00802a62c:
// 0xfffffff00802a62c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00802a630
_n51_wifi_core_code_fffffff00802a630:
// 0xfffffff00802a630: bl #0xfffffff007f69b04
bl _n51_wifi_image_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00802a634
_n51_wifi_core_code_fffffff00802a634:
// 0xfffffff00802a634: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff00802a638
_n51_wifi_core_code_fffffff00802a638:
// 0xfffffff00802a638: cbnz x0, #0xfffffff00802a5d0
cbnz x0, _n51_wifi_core_code_fffffff00802a5d0
.globl _n51_wifi_core_code_fffffff008063b1c
_n51_wifi_core_code_fffffff008063b1c:
// 0xfffffff008063b1c: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008063b20
_n51_wifi_core_code_fffffff008063b20:
// 0xfffffff008063b20: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063b24
_n51_wifi_core_code_fffffff008063b24:
// 0xfffffff008063b24: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063b28
_n51_wifi_core_code_fffffff008063b28:
// 0xfffffff008063b28: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff008063b2c
_n51_wifi_core_code_fffffff008063b2c:
// 0xfffffff008063b2c: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff008063b30
_n51_wifi_core_code_fffffff008063b30:
// 0xfffffff008063b30: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008063b34
_n51_wifi_core_code_fffffff008063b34:
// 0xfffffff008063b34: ldr x0, [x0, #0x18]
ldr x0, [x0, #0x18]
.globl _n51_wifi_core_code_fffffff008063b38
_n51_wifi_core_code_fffffff008063b38:
// 0xfffffff008063b38: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008063b3c
_n51_wifi_core_code_fffffff008063b3c:
// 0xfffffff008063b3c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008063b40
_n51_wifi_core_code_fffffff008063b40:
// 0xfffffff008063b40: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff008063b44
_n51_wifi_core_code_fffffff008063b44:
// 0xfffffff008063b44: b.ge #0xfffffff008063b64
b.ge _n51_wifi_core_code_fffffff008063b64
.globl _n51_wifi_core_code_fffffff008063b48
_n51_wifi_core_code_fffffff008063b48:
// 0xfffffff008063b48: ldr x2, [x20, #0x28]
ldr x2, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008063b4c
_n51_wifi_core_code_fffffff008063b4c:
// 0xfffffff008063b4c: ldr x0, [x20, #0x10]
ldr x0, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff008063b50
_n51_wifi_core_code_fffffff008063b50:
// 0xfffffff008063b50: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008063b54
_n51_wifi_core_code_fffffff008063b54:
// 0xfffffff008063b54: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063b58
_n51_wifi_core_code_fffffff008063b58:
// 0xfffffff008063b58: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063b5c
_n51_wifi_core_code_fffffff008063b5c:
// 0xfffffff008063b5c: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008063b60
_n51_wifi_core_code_fffffff008063b60:
// 0xfffffff008063b60: br x2
br x2
.globl _n51_wifi_core_code_fffffff008063b64
_n51_wifi_core_code_fffffff008063b64:
// 0xfffffff008063b64: mov w8, #0xbf
mov w8, #0xbf
.globl _n51_wifi_core_code_fffffff008063b68
_n51_wifi_core_code_fffffff008063b68:
// 0xfffffff008063b68: adrp x9, #0xfffffff007226000
nop
.globl _n51_wifi_core_code_fffffff008063b6c
_n51_wifi_core_code_fffffff008063b6c:
// 0xfffffff008063b6c: add x9, x9, #0xb74
adrp x9, L_n51_image_string_fffffff007226b74@PAGE
add x9, x9, L_n51_image_string_fffffff007226b74@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063b70
_n51_wifi_core_code_fffffff008063b70:
// 0xfffffff008063b70: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008063b74
_n51_wifi_core_code_fffffff008063b74:
// 0xfffffff008063b74: stp x8, x19, [sp, #8]
stp x8, x19, [sp, #8]
.globl _n51_wifi_core_code_fffffff008063b78
_n51_wifi_core_code_fffffff008063b78:
// 0xfffffff008063b78: adrp x1, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff008063b7c
_n51_wifi_core_code_fffffff008063b7c:
// 0xfffffff008063b7c: add x1, x1, #0xa2d
adrp x1, L_n51_image_string_fffffff00725aa2d@PAGE
add x1, x1, L_n51_image_string_fffffff00725aa2d@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063b80
_n51_wifi_core_code_fffffff008063b80:
// 0xfffffff008063b80: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff008063b84
_n51_wifi_core_code_fffffff008063b84:
// 0xfffffff008063b84: b #0xfffffff008063b48
b _n51_wifi_core_code_fffffff008063b48
.globl _n51_wifi_core_code_fffffff008063b88
_n51_wifi_core_code_fffffff008063b88:
// 0xfffffff008063b88: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008063b8c
_n51_wifi_core_code_fffffff008063b8c:
// 0xfffffff008063b8c: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063b90
_n51_wifi_core_code_fffffff008063b90:
// 0xfffffff008063b90: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063b94
_n51_wifi_core_code_fffffff008063b94:
// 0xfffffff008063b94: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff008063b98
_n51_wifi_core_code_fffffff008063b98:
// 0xfffffff008063b98: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff008063b9c
_n51_wifi_core_code_fffffff008063b9c:
// 0xfffffff008063b9c: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008063ba0
_n51_wifi_core_code_fffffff008063ba0:
// 0xfffffff008063ba0: ldr x0, [x0, #0x18]
ldr x0, [x0, #0x18]
.globl _n51_wifi_core_code_fffffff008063ba4
_n51_wifi_core_code_fffffff008063ba4:
// 0xfffffff008063ba4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008063ba8
_n51_wifi_core_code_fffffff008063ba8:
// 0xfffffff008063ba8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008063bac
_n51_wifi_core_code_fffffff008063bac:
// 0xfffffff008063bac: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff008063bb0
_n51_wifi_core_code_fffffff008063bb0:
// 0xfffffff008063bb0: b.ge #0xfffffff008063bd4
b.ge _n51_wifi_core_code_fffffff008063bd4
.globl _n51_wifi_core_code_fffffff008063bb4
_n51_wifi_core_code_fffffff008063bb4:
// 0xfffffff008063bb4: ldr x0, [x20, #0x30]
ldr x0, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff008063bb8
_n51_wifi_core_code_fffffff008063bb8:
// 0xfffffff008063bb8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008063bbc
_n51_wifi_core_code_fffffff008063bbc:
// 0xfffffff008063bbc: ldr x2, [x8, #0x560]
ldr x2, [x8, #1384]
.globl _n51_wifi_core_code_fffffff008063bc0
_n51_wifi_core_code_fffffff008063bc0:
// 0xfffffff008063bc0: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008063bc4
_n51_wifi_core_code_fffffff008063bc4:
// 0xfffffff008063bc4: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063bc8
_n51_wifi_core_code_fffffff008063bc8:
// 0xfffffff008063bc8: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063bcc
_n51_wifi_core_code_fffffff008063bcc:
// 0xfffffff008063bcc: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008063bd0
_n51_wifi_core_code_fffffff008063bd0:
// 0xfffffff008063bd0: br x2
br x2
.globl _n51_wifi_core_code_fffffff008063bd4
_n51_wifi_core_code_fffffff008063bd4:
// 0xfffffff008063bd4: mov w8, #0xa2
mov w8, #0xa2
.globl _n51_wifi_core_code_fffffff008063bd8
_n51_wifi_core_code_fffffff008063bd8:
// 0xfffffff008063bd8: adrp x9, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff008063bdc
_n51_wifi_core_code_fffffff008063bdc:
// 0xfffffff008063bdc: add x9, x9, #0xa98
adrp x9, L_n51_image_string_fffffff00725aa98@PAGE
add x9, x9, L_n51_image_string_fffffff00725aa98@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063be0
_n51_wifi_core_code_fffffff008063be0:
// 0xfffffff008063be0: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008063be4
_n51_wifi_core_code_fffffff008063be4:
// 0xfffffff008063be4: stp x8, x19, [sp, #8]
stp x8, x19, [sp, #8]
.globl _n51_wifi_core_code_fffffff008063be8
_n51_wifi_core_code_fffffff008063be8:
// 0xfffffff008063be8: adrp x1, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff008063bec
_n51_wifi_core_code_fffffff008063bec:
// 0xfffffff008063bec: add x1, x1, #0xa7f
adrp x1, L_n51_image_string_fffffff00725aa7f@PAGE
add x1, x1, L_n51_image_string_fffffff00725aa7f@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063bf0
_n51_wifi_core_code_fffffff008063bf0:
// 0xfffffff008063bf0: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff008063bf4
_n51_wifi_core_code_fffffff008063bf4:
// 0xfffffff008063bf4: b #0xfffffff008063bb4
b _n51_wifi_core_code_fffffff008063bb4
.globl _n51_wifi_core_code_fffffff008063bf8
_n51_wifi_core_code_fffffff008063bf8:
// 0xfffffff008063bf8: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008063bfc
_n51_wifi_core_code_fffffff008063bfc:
// 0xfffffff008063bfc: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063c00
_n51_wifi_core_code_fffffff008063c00:
// 0xfffffff008063c00: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063c04
_n51_wifi_core_code_fffffff008063c04:
// 0xfffffff008063c04: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff008063c08
_n51_wifi_core_code_fffffff008063c08:
// 0xfffffff008063c08: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008063c0c
_n51_wifi_core_code_fffffff008063c0c:
// 0xfffffff008063c0c: ldr x0, [x0, #0x30]
ldr x0, [x0, #0x30]
.globl _n51_wifi_core_code_fffffff008063c10
_n51_wifi_core_code_fffffff008063c10:
// 0xfffffff008063c10: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008063c14
_n51_wifi_core_code_fffffff008063c14:
// 0xfffffff008063c14: ldr x8, [x8, #0x568]
ldr x8, [x8, #1392]
.globl _n51_wifi_core_code_fffffff008063c18
_n51_wifi_core_code_fffffff008063c18:
// 0xfffffff008063c18: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008063c1c
_n51_wifi_core_code_fffffff008063c1c:
// 0xfffffff008063c1c: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008063c20
_n51_wifi_core_code_fffffff008063c20:
// 0xfffffff008063c20: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008063c24
_n51_wifi_core_code_fffffff008063c24:
// 0xfffffff008063c24: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008063c28
_n51_wifi_core_code_fffffff008063c28:
// 0xfffffff008063c28: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008063c2c
_n51_wifi_core_code_fffffff008063c2c:
// 0xfffffff008063c2c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff008063c30
_n51_wifi_core_code_fffffff008063c30:
// 0xfffffff008063c30: b.ge #0xfffffff008063c4c
b.ge _n51_wifi_core_code_fffffff008063c4c
.globl _n51_wifi_core_code_fffffff008063c34
_n51_wifi_core_code_fffffff008063c34:
// 0xfffffff008063c34: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008063c38
_n51_wifi_core_code_fffffff008063c38:
// 0xfffffff008063c38: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008063c3c
_n51_wifi_core_code_fffffff008063c3c:
// 0xfffffff008063c3c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063c40
_n51_wifi_core_code_fffffff008063c40:
// 0xfffffff008063c40: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063c44
_n51_wifi_core_code_fffffff008063c44:
// 0xfffffff008063c44: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008063c48
_n51_wifi_core_code_fffffff008063c48:
// 0xfffffff008063c48: b #0xfffffff008063b1c
b _n51_wifi_core_code_fffffff008063b1c
.globl _n51_wifi_core_code_fffffff008063c4c
_n51_wifi_core_code_fffffff008063c4c:
// 0xfffffff008063c4c: mov w8, #0xae
mov w8, #0xae
.globl _n51_wifi_core_code_fffffff008063c50
_n51_wifi_core_code_fffffff008063c50:
// 0xfffffff008063c50: adrp x9, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff008063c54
_n51_wifi_core_code_fffffff008063c54:
// 0xfffffff008063c54: add x9, x9, #0xada
adrp x9, L_n51_image_string_fffffff00725aada@PAGE
add x9, x9, L_n51_image_string_fffffff00725aada@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063c58
_n51_wifi_core_code_fffffff008063c58:
// 0xfffffff008063c58: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008063c5c
_n51_wifi_core_code_fffffff008063c5c:
// 0xfffffff008063c5c: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff008063c60
_n51_wifi_core_code_fffffff008063c60:
// 0xfffffff008063c60: adrp x1, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff008063c64
_n51_wifi_core_code_fffffff008063c64:
// 0xfffffff008063c64: add x1, x1, #0xaaa
adrp x1, L_n51_image_string_fffffff00725aaaa@PAGE
add x1, x1, L_n51_image_string_fffffff00725aaaa@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063c68
_n51_wifi_core_code_fffffff008063c68:
// 0xfffffff008063c68: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff008063c6c
_n51_wifi_core_code_fffffff008063c6c:
// 0xfffffff008063c6c: b #0xfffffff008063c34
b _n51_wifi_core_code_fffffff008063c34
.section __TEXT,__cstring,cstring_literals
L_n51_image_string_fffffff007226b74:
.byte 115,101,116,76,111,103,70,108,97,103,115,0
L_n51_image_string_fffffff00723df46:
.byte 37,115,64,37,100,58,32,115,116,97,116,101,32,48,120,37,108,88,10,0
L_n51_image_string_fffffff00723df5a:
.byte 98,111,111,116,67,104,105,112,73,109,97,103,101,0
L_n51_image_string_fffffff00724b908:
.byte 37,115,64,37,100,58,32,102,119,32,115,105,122,101,32,37,108,108,117,44,32,110,118,32,115,105,122,101,32,37,108,108,117,44,32,114,101,103,83,105,122,101,32,37,108,108,117,44,32,116,120,99,97,112,83,105,122,101,32,37,108,108,117,10,0
L_n51_image_string_fffffff00724b949:
.byte 97,108,108,111,99,67,104,105,112,73,109,97,103,101,0
L_n51_image_string_fffffff00724b958:
.byte 103,101,110,101,114,97,116,101,67,104,105,112,73,109,97,103,101,0
L_n51_image_string_fffffff00724b96a:
.byte 118,97,108,105,100,97,116,101,67,104,105,112,73,109,97,103,101,0
L_n51_image_string_fffffff00724b97c:
.byte 37,115,64,37,100,58,99,104,101,99,107,78,111,114,109,97,108,105,122,101,100,78,86,82,65,77,32,102,97,105,108,101,100,33,10,0
L_n51_image_string_fffffff00724b9a0:
.byte 37,115,64,37,100,58,99,104,101,99,107,82,101,103,117,108,97,116,111,114,84,97,98,108,101,32,102,97,105,108,101,100,33,10,0
L_n51_image_string_fffffff00724b9c3:
.byte 37,115,64,37,100,58,99,104,101,99,107,84,120,67,97,112,84,97,98,108,101,32,102,97,105,108,101,100,33,10,0
L_n51_image_string_fffffff00724b9e2:
.byte 108,111,103,67,104,105,112,73,109,97,103,101,0
L_n51_image_string_fffffff00724b9ef:
.byte 99,111,109,112,108,101,116,101,67,104,105,112,73,109,97,103,101,0
L_n51_image_string_fffffff00725aa2d:
.byte 37,115,64,37,100,58,83,101,116,116,105,110,103,32,108,111,103,32,102,108,97,103,115,32,116,111,32,48,120,37,108,108,120,10,0
L_n51_image_string_fffffff00725aa7f:
.byte 37,115,64,37,100,58,32,67,67,70,108,97,103,115,58,32,48,120,37,108,108,120,32,10,0
L_n51_image_string_fffffff00725aa98:
.byte 115,101,116,67,67,83,116,114,101,97,109,115,70,108,97,103,115,0
L_n51_image_string_fffffff00725aaaa:
.byte 37,115,64,37,100,58,102,67,104,105,112,84,114,97,99,101,72,105,115,116,111,114,121,83,116,114,101,97,109,32,67,67,70,108,97,103,115,58,32,48,120,37,108,108,120,32,10,0
L_n51_image_string_fffffff00725aada:
.byte 114,101,97,112,112,108,121,67,67,83,116,114,101,97,109,115,70,108,97,103,115,0
L_n51_image_string_fffffff00725ded0:
.byte 37,115,64,37,100,58,10,0
