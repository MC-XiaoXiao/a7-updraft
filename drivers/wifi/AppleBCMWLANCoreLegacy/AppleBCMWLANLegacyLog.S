/* Apple Inc. N51 / 16H88 shared log and optional user/kernel copy helper. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_legacy_log
_n51_wifi_legacy_log:
.globl _n51_wifi_core_code_fffffff008030d24
_n51_wifi_core_code_fffffff008030d24:
// 0xfffffff008030d24: sub sp, sp, #0x70
sub sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff008030d28
_n51_wifi_core_code_fffffff008030d28:
// 0xfffffff008030d28: stp x28, x27, [sp, #0x10]
stp x28, x27, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008030d2c
_n51_wifi_core_code_fffffff008030d2c:
// 0xfffffff008030d2c: stp x26, x25, [sp, #0x20]
stp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008030d30
_n51_wifi_core_code_fffffff008030d30:
// 0xfffffff008030d30: stp x24, x23, [sp, #0x30]
stp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008030d34
_n51_wifi_core_code_fffffff008030d34:
// 0xfffffff008030d34: stp x22, x21, [sp, #0x40]
stp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008030d38
_n51_wifi_core_code_fffffff008030d38:
// 0xfffffff008030d38: stp x20, x19, [sp, #0x50]
stp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008030d3c
_n51_wifi_core_code_fffffff008030d3c:
// 0xfffffff008030d3c: stp x29, x30, [sp, #0x60]
stp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008030d40
_n51_wifi_core_code_fffffff008030d40:
// 0xfffffff008030d40: add x29, sp, #0x60
add x29, sp, #0x60
.globl _n51_wifi_core_code_fffffff008030d44
_n51_wifi_core_code_fffffff008030d44:
// 0xfffffff008030d44: mov x26, x7
mov x26, x7
.globl _n51_wifi_core_code_fffffff008030d48
_n51_wifi_core_code_fffffff008030d48:
// 0xfffffff008030d48: mov x23, x6
mov x23, x6
.globl _n51_wifi_core_code_fffffff008030d4c
_n51_wifi_core_code_fffffff008030d4c:
// 0xfffffff008030d4c: mov x24, x5
mov x24, x5
.globl _n51_wifi_core_code_fffffff008030d50
_n51_wifi_core_code_fffffff008030d50:
// 0xfffffff008030d50: mov x25, x4
mov x25, x4
.globl _n51_wifi_core_code_fffffff008030d54
_n51_wifi_core_code_fffffff008030d54:
// 0xfffffff008030d54: mov x22, x1
mov x22, x1
.globl _n51_wifi_core_code_fffffff008030d58
_n51_wifi_core_code_fffffff008030d58:
// 0xfffffff008030d58: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008030d5c
_n51_wifi_core_code_fffffff008030d5c:
// 0xfffffff008030d5c: cmp w6, #0
cmp w6, #0
.globl _n51_wifi_core_code_fffffff008030d60
_n51_wifi_core_code_fffffff008030d60:
// 0xfffffff008030d60: mov w8, #0x800
mov w8, #0x800
.globl _n51_wifi_core_code_fffffff008030d64
_n51_wifi_core_code_fffffff008030d64:
// 0xfffffff008030d64: csel w28, w8, w6, eq
csel w28, w8, w6, eq
.globl _n51_wifi_core_code_fffffff008030d68
_n51_wifi_core_code_fffffff008030d68:
// 0xfffffff008030d68: sxtw x20, w28
sxtw x20, w28
.globl _n51_wifi_core_code_fffffff008030d6c
_n51_wifi_core_code_fffffff008030d6c:
// 0xfffffff008030d6c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008030d70
_n51_wifi_core_code_fffffff008030d70:
// 0xfffffff008030d70: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff008030d74
_n51_wifi_core_code_fffffff008030d74:
// 0xfffffff008030d74: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008030d78
_n51_wifi_core_code_fffffff008030d78:
// 0xfffffff008030d78: cmp x0, #0
cmp x0, #0
.globl _n51_wifi_core_code_fffffff008030d7c
_n51_wifi_core_code_fffffff008030d7c:
// 0xfffffff008030d7c: csel x20, xzr, x20, eq
csel x20, xzr, x20, eq
.globl _n51_wifi_core_code_fffffff008030d80
_n51_wifi_core_code_fffffff008030d80:
// 0xfffffff008030d80: cbz x0, #0xfffffff008030d90
cbz x0, _n51_wifi_core_code_fffffff008030d90
.globl _n51_wifi_core_code_fffffff008030d84
_n51_wifi_core_code_fffffff008030d84:
// 0xfffffff008030d84: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff008030d88
_n51_wifi_core_code_fffffff008030d88:
// 0xfffffff008030d88: mov w27, #1
mov w27, #1
.globl _n51_wifi_core_code_fffffff008030d8c
_n51_wifi_core_code_fffffff008030d8c:
// 0xfffffff008030d8c: b #0xfffffff008030d94
b _n51_wifi_core_code_fffffff008030d94
.globl _n51_wifi_core_code_fffffff008030d90
_n51_wifi_core_code_fffffff008030d90:
// 0xfffffff008030d90: mov w27, #0
mov w27, #0
.globl _n51_wifi_core_code_fffffff008030d94
_n51_wifi_core_code_fffffff008030d94:
// 0xfffffff008030d94: mov w8, #0
mov w8, #0
.globl _n51_wifi_core_code_fffffff008030d98
_n51_wifi_core_code_fffffff008030d98:
// 0xfffffff008030d98: add x9, x29, #0x10
add x9, x29, #0x10
.globl _n51_wifi_core_code_fffffff008030d9c
_n51_wifi_core_code_fffffff008030d9c:
// 0xfffffff008030d9c: str x9, [sp, #8]
str x9, [sp, #8]
.globl _n51_wifi_core_code_fffffff008030da0
_n51_wifi_core_code_fffffff008030da0:
// 0xfffffff008030da0: subs w9, w28, #1
subs w9, w28, #1
.globl _n51_wifi_core_code_fffffff008030da4
_n51_wifi_core_code_fffffff008030da4:
// 0xfffffff008030da4: b.lt #0xfffffff008030dc4
b.lt _n51_wifi_core_code_fffffff008030dc4
.globl _n51_wifi_core_code_fffffff008030da8
_n51_wifi_core_code_fffffff008030da8:
// 0xfffffff008030da8: cbz w27, #0xfffffff008030dc4
cbz w27, _n51_wifi_core_code_fffffff008030dc4
.globl _n51_wifi_core_code_fffffff008030dac
_n51_wifi_core_code_fffffff008030dac:
// 0xfffffff008030dac: sxtw x1, w9
sxtw x1, w9
.globl _n51_wifi_core_code_fffffff008030db0
_n51_wifi_core_code_fffffff008030db0:
// 0xfffffff008030db0: ldr x3, [sp, #8]
ldr x3, [sp, #8]
.globl _n51_wifi_core_code_fffffff008030db4
_n51_wifi_core_code_fffffff008030db4:
// 0xfffffff008030db4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008030db8
_n51_wifi_core_code_fffffff008030db8:
// 0xfffffff008030db8: mov x2, x26
mov x2, x26
.globl _n51_wifi_core_code_fffffff008030dbc
_n51_wifi_core_code_fffffff008030dbc:
// 0xfffffff008030dbc: bl #0xfffffff007aeff50
bl _vsnprintf
.globl _n51_wifi_core_code_fffffff008030dc0
_n51_wifi_core_code_fffffff008030dc0:
// 0xfffffff008030dc0: bic w8, w0, w0, asr #31
bic w8, w0, w0, asr #31
.globl _n51_wifi_core_code_fffffff008030dc4
_n51_wifi_core_code_fffffff008030dc4:
// 0xfffffff008030dc4: cbz x25, #0xfffffff008030e14
cbz x25, _n51_wifi_core_code_fffffff008030e14
.globl _n51_wifi_core_code_fffffff008030dc8
_n51_wifi_core_code_fffffff008030dc8:
// 0xfffffff008030dc8: cbz w27, #0xfffffff008030e54
cbz w27, _n51_wifi_core_code_fffffff008030e54
.globl _n51_wifi_core_code_fffffff008030dcc
_n51_wifi_core_code_fffffff008030dcc:
// 0xfffffff008030dcc: adds x1, x25, w24, sxtw
adds x1, x25, w24, sxtw
.globl _n51_wifi_core_code_fffffff008030dd0
_n51_wifi_core_code_fffffff008030dd0:
// 0xfffffff008030dd0: b.eq #0xfffffff008030e54
b.eq _n51_wifi_core_code_fffffff008030e54
.globl _n51_wifi_core_code_fffffff008030dd4
_n51_wifi_core_code_fffffff008030dd4:
// 0xfffffff008030dd4: cmp w8, w23
cmp w8, w23
.globl _n51_wifi_core_code_fffffff008030dd8
_n51_wifi_core_code_fffffff008030dd8:
// 0xfffffff008030dd8: csel w22, w23, w8, gt
csel w22, w23, w8, gt
.globl _n51_wifi_core_code_fffffff008030ddc
_n51_wifi_core_code_fffffff008030ddc:
// 0xfffffff008030ddc: sxtw x2, w22
sxtw x2, w22
.globl _n51_wifi_core_code_fffffff008030de0
_n51_wifi_core_code_fffffff008030de0:
// 0xfffffff008030de0: mov x8, #-0x2000000001
mov x8, #-0x2000000001
.globl _n51_wifi_core_code_fffffff008030de4
_n51_wifi_core_code_fffffff008030de4:
// 0xfffffff008030de4: cmp x1, x8
cmp x1, x8
.globl _n51_wifi_core_code_fffffff008030de8
_n51_wifi_core_code_fffffff008030de8:
// 0xfffffff008030de8: b.hi #0xfffffff008030e8c
b.hi _n51_wifi_core_code_fffffff008030e8c
.globl _n51_wifi_core_code_fffffff008030dec
_n51_wifi_core_code_fffffff008030dec:
// 0xfffffff008030dec: add x8, x1, w22, sxtw
add x8, x1, w22, sxtw
.globl _n51_wifi_core_code_fffffff008030df0
_n51_wifi_core_code_fffffff008030df0:
// 0xfffffff008030df0: mov x9, #-0x2000000000
mov x9, #-0x2000000000
.globl _n51_wifi_core_code_fffffff008030df4
_n51_wifi_core_code_fffffff008030df4:
// 0xfffffff008030df4: cmp x8, x9
cmp x8, x9
.globl _n51_wifi_core_code_fffffff008030df8
_n51_wifi_core_code_fffffff008030df8:
// 0xfffffff008030df8: b.hs #0xfffffff008030e8c
b.hs _n51_wifi_core_code_fffffff008030e8c
.globl _n51_wifi_core_code_fffffff008030dfc
_n51_wifi_core_code_fffffff008030dfc:
// 0xfffffff008030dfc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008030e00
_n51_wifi_core_code_fffffff008030e00:
// 0xfffffff008030e00: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff008030e04
_n51_wifi_core_code_fffffff008030e04:
// 0xfffffff008030e04: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff008030e08
_n51_wifi_core_code_fffffff008030e08:
// 0xfffffff008030e08: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff008030e0c
_n51_wifi_core_code_fffffff008030e0c:
// 0xfffffff008030e0c: cbnz w0, #0xfffffff008030e58
cbnz w0, _n51_wifi_core_code_fffffff008030e58
.globl _n51_wifi_core_code_fffffff008030e10
_n51_wifi_core_code_fffffff008030e10:
// 0xfffffff008030e10: b #0xfffffff008030e9c
b _n51_wifi_core_code_fffffff008030e9c
.globl _n51_wifi_core_code_fffffff008030e14
_n51_wifi_core_code_fffffff008030e14:
// 0xfffffff008030e14: cbz w27, #0xfffffff008030e54
cbz w27, _n51_wifi_core_code_fffffff008030e54
.globl _n51_wifi_core_code_fffffff008030e18
_n51_wifi_core_code_fffffff008030e18:
// 0xfffffff008030e18: cbz x21, #0xfffffff008030e44
cbz x21, _n51_wifi_core_code_fffffff008030e44
.globl _n51_wifi_core_code_fffffff008030e1c
_n51_wifi_core_code_fffffff008030e1c:
// 0xfffffff008030e1c: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008030e20
_n51_wifi_core_code_fffffff008030e20:
// 0xfffffff008030e20: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008030e24
_n51_wifi_core_code_fffffff008030e24:
// 0xfffffff008030e24: cmp w8, w22
cmp w8, w22
.globl _n51_wifi_core_code_fffffff008030e28
_n51_wifi_core_code_fffffff008030e28:
// 0xfffffff008030e28: b.lt #0xfffffff008030e44
b.lt _n51_wifi_core_code_fffffff008030e44
.globl _n51_wifi_core_code_fffffff008030e2c
_n51_wifi_core_code_fffffff008030e2c:
// 0xfffffff008030e2c: str x19, [sp]
str x19, [sp]
.globl _n51_wifi_core_code_fffffff008030e30
_n51_wifi_core_code_fffffff008030e30:
// 0xfffffff008030e30: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff008030e34
_n51_wifi_core_code_fffffff008030e34:
// 0xfffffff008030e34: add x2, x2, #0x382
adrp x2, L_n51_legacy_log_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_legacy_log_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff008030e38
_n51_wifi_core_code_fffffff008030e38:
// 0xfffffff008030e38: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008030e3c
_n51_wifi_core_code_fffffff008030e3c:
// 0xfffffff008030e3c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008030e40
_n51_wifi_core_code_fffffff008030e40:
// 0xfffffff008030e40: bl #0xfffffff007f69ba0
bl _n51_wifi_log_native_fffffff005f56df8
.globl _n51_wifi_core_code_fffffff008030e44
_n51_wifi_core_code_fffffff008030e44:
// 0xfffffff008030e44: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff008030e48
_n51_wifi_core_code_fffffff008030e48:
// 0xfffffff008030e48: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff008030e4c
_n51_wifi_core_code_fffffff008030e4c:
// 0xfffffff008030e4c: cbnz x19, #0xfffffff008030e5c
cbnz x19, _n51_wifi_core_code_fffffff008030e5c
.globl _n51_wifi_core_code_fffffff008030e50
_n51_wifi_core_code_fffffff008030e50:
// 0xfffffff008030e50: b #0xfffffff008030e68
b _n51_wifi_core_code_fffffff008030e68
.globl _n51_wifi_core_code_fffffff008030e54
_n51_wifi_core_code_fffffff008030e54:
// 0xfffffff008030e54: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff008030e58
_n51_wifi_core_code_fffffff008030e58:
// 0xfffffff008030e58: cbz x19, #0xfffffff008030e68
cbz x19, _n51_wifi_core_code_fffffff008030e68
.globl _n51_wifi_core_code_fffffff008030e5c
_n51_wifi_core_code_fffffff008030e5c:
// 0xfffffff008030e5c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008030e60
_n51_wifi_core_code_fffffff008030e60:
// 0xfffffff008030e60: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008030e64
_n51_wifi_core_code_fffffff008030e64:
// 0xfffffff008030e64: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff008030e68
_n51_wifi_core_code_fffffff008030e68:
// 0xfffffff008030e68: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008030e6c
_n51_wifi_core_code_fffffff008030e6c:
// 0xfffffff008030e6c: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008030e70
_n51_wifi_core_code_fffffff008030e70:
// 0xfffffff008030e70: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008030e74
_n51_wifi_core_code_fffffff008030e74:
// 0xfffffff008030e74: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008030e78
_n51_wifi_core_code_fffffff008030e78:
// 0xfffffff008030e78: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008030e7c
_n51_wifi_core_code_fffffff008030e7c:
// 0xfffffff008030e7c: ldp x26, x25, [sp, #0x20]
ldp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008030e80
_n51_wifi_core_code_fffffff008030e80:
// 0xfffffff008030e80: ldp x28, x27, [sp, #0x10]
ldp x28, x27, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008030e84
_n51_wifi_core_code_fffffff008030e84:
// 0xfffffff008030e84: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff008030e88
_n51_wifi_core_code_fffffff008030e88:
// 0xfffffff008030e88: ret 
ret 
.globl _n51_wifi_core_code_fffffff008030e8c
_n51_wifi_core_code_fffffff008030e8c:
// 0xfffffff008030e8c: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff008030e90
_n51_wifi_core_code_fffffff008030e90:
// 0xfffffff008030e90: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008030e94
_n51_wifi_core_code_fffffff008030e94:
// 0xfffffff008030e94: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff008030e98
_n51_wifi_core_code_fffffff008030e98:
// 0xfffffff008030e98: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff008030e9c
_n51_wifi_core_code_fffffff008030e9c:
// 0xfffffff008030e9c: mov x21, x22
mov x21, x22
.globl _n51_wifi_core_code_fffffff008030ea0
_n51_wifi_core_code_fffffff008030ea0:
// 0xfffffff008030ea0: cbnz x19, #0xfffffff008030e5c
cbnz x19, _n51_wifi_core_code_fffffff008030e5c
.globl _n51_wifi_core_code_fffffff008030ea4
_n51_wifi_core_code_fffffff008030ea4:
// 0xfffffff008030ea4: b #0xfffffff008030e68
b _n51_wifi_core_code_fffffff008030e68
.section __TEXT,__cstring,cstring_literals
L_n51_legacy_log_string_fffffff0071bf382:
.byte 37,115,0
