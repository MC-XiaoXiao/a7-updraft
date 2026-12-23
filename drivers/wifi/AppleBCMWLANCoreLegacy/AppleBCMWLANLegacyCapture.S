/* Apple Inc. N51 16H88 capture packing helpers; native CCLogPipe ABI. */
/* Retain original 8-bit stream ID and 80-byte comment behavior. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_capture_code_fffffff007f69c34
_n51_wifi_capture_code_fffffff007f69c34:
// 0xfffffff007f69c34: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_capture_code_fffffff007f69c38
_n51_wifi_capture_code_fffffff007f69c38:
// 0xfffffff007f69c38: stp x28, x27, [sp, #0x20]
stp x28, x27, [sp, #0x20]
.globl _n51_wifi_capture_code_fffffff007f69c3c
_n51_wifi_capture_code_fffffff007f69c3c:
// 0xfffffff007f69c3c: stp x26, x25, [sp, #0x30]
stp x26, x25, [sp, #0x30]
.globl _n51_wifi_capture_code_fffffff007f69c40
_n51_wifi_capture_code_fffffff007f69c40:
// 0xfffffff007f69c40: stp x24, x23, [sp, #0x40]
stp x24, x23, [sp, #0x40]
.globl _n51_wifi_capture_code_fffffff007f69c44
_n51_wifi_capture_code_fffffff007f69c44:
// 0xfffffff007f69c44: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_capture_code_fffffff007f69c48
_n51_wifi_capture_code_fffffff007f69c48:
// 0xfffffff007f69c48: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_capture_code_fffffff007f69c4c
_n51_wifi_capture_code_fffffff007f69c4c:
// 0xfffffff007f69c4c: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_capture_code_fffffff007f69c50
_n51_wifi_capture_code_fffffff007f69c50:
// 0xfffffff007f69c50: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_capture_code_fffffff007f69c54
_n51_wifi_capture_code_fffffff007f69c54:
// 0xfffffff007f69c54: mov x21, x7
mov x21, x7
.globl _n51_wifi_capture_code_fffffff007f69c58
_n51_wifi_capture_code_fffffff007f69c58:
// 0xfffffff007f69c58: mov x27, x6
mov x27, x6
.globl _n51_wifi_capture_code_fffffff007f69c5c
_n51_wifi_capture_code_fffffff007f69c5c:
// 0xfffffff007f69c5c: mov x24, x4
mov x24, x4
.globl _n51_wifi_capture_code_fffffff007f69c60
_n51_wifi_capture_code_fffffff007f69c60:
// 0xfffffff007f69c60: mov x25, x3
mov x25, x3
.globl _n51_wifi_capture_code_fffffff007f69c64
_n51_wifi_capture_code_fffffff007f69c64:
// 0xfffffff007f69c64: mov x26, x2
mov x26, x2
.globl _n51_wifi_capture_code_fffffff007f69c68
_n51_wifi_capture_code_fffffff007f69c68:
// 0xfffffff007f69c68: mov x19, x0
mov x19, x0
.globl _n51_wifi_capture_code_fffffff007f69c6c
_n51_wifi_capture_code_fffffff007f69c6c:
// 0xfffffff007f69c6c: ldp x23, x20, [x29, #0x10]
ldp x23, x20, [x29, #0x10]
.globl _n51_wifi_capture_code_fffffff007f69c70
_n51_wifi_capture_code_fffffff007f69c70:
// 0xfffffff007f69c70: cmn x1, #1
cmn x1, #1
.globl _n51_wifi_capture_code_fffffff007f69c74
_n51_wifi_capture_code_fffffff007f69c74:
// 0xfffffff007f69c74: b.eq #0xfffffff007f69c88
b.eq _n51_wifi_capture_code_fffffff007f69c88
.globl _n51_wifi_capture_code_fffffff007f69c78
_n51_wifi_capture_code_fffffff007f69c78:
// 0xfffffff007f69c78: ldr x8, [x19, #0x138]
ldr x8, [x19, #0x138]
.globl _n51_wifi_capture_code_fffffff007f69c7c
_n51_wifi_capture_code_fffffff007f69c7c:
// 0xfffffff007f69c7c: ldr x8, [x8, #0x10]
ldr x8, [x8, #0x10]
.globl _n51_wifi_capture_code_fffffff007f69c80
_n51_wifi_capture_code_fffffff007f69c80:
// 0xfffffff007f69c80: tst x8, x1
tst x8, x1
.globl _n51_wifi_capture_code_fffffff007f69c84
_n51_wifi_capture_code_fffffff007f69c84:
// 0xfffffff007f69c84: b.eq #0xfffffff007f69e48
b.eq _n51_wifi_capture_code_fffffff007f69e48
.globl _n51_wifi_capture_code_fffffff007f69c88
_n51_wifi_capture_code_fffffff007f69c88:
// 0xfffffff007f69c88: cbnz x27, #0xfffffff007f69c90
cbnz x27, _n51_wifi_capture_code_fffffff007f69c90
.globl _n51_wifi_capture_code_fffffff007f69c8c
_n51_wifi_capture_code_fffffff007f69c8c:
// 0xfffffff007f69c8c: cbnz x21, #0xfffffff007f69e28
cbnz x21, _n51_wifi_capture_code_fffffff007f69e28
.globl _n51_wifi_capture_code_fffffff007f69c90
_n51_wifi_capture_code_fffffff007f69c90:
// 0xfffffff007f69c90: cmp x23, #0
cmp x23, #0
.globl _n51_wifi_capture_code_fffffff007f69c94
_n51_wifi_capture_code_fffffff007f69c94:
// 0xfffffff007f69c94: ccmp x20, #0, #4, eq
ccmp x20, #0, #4, eq
.globl _n51_wifi_capture_code_fffffff007f69c98
_n51_wifi_capture_code_fffffff007f69c98:
// 0xfffffff007f69c98: b.ne #0xfffffff007f69e28
b.ne _n51_wifi_capture_code_fffffff007f69e28
.globl _n51_wifi_capture_code_fffffff007f69c9c
_n51_wifi_capture_code_fffffff007f69c9c:
// 0xfffffff007f69c9c: str x5, [sp, #0x10]
str x5, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f69ca0
_n51_wifi_capture_code_fffffff007f69ca0:
// 0xfffffff007f69ca0: mov x22, #0
mov x22, #0
.globl _n51_wifi_capture_code_fffffff007f69ca4
_n51_wifi_capture_code_fffffff007f69ca4:
// 0xfffffff007f69ca4: cbz x26, #0xfffffff007f69cc8
cbz x26, _n51_wifi_capture_code_fffffff007f69cc8
.globl _n51_wifi_capture_code_fffffff007f69ca8
_n51_wifi_capture_code_fffffff007f69ca8:
// 0xfffffff007f69ca8: mov x28, x26
mov x28, x26
.globl _n51_wifi_capture_code_fffffff007f69cac
_n51_wifi_capture_code_fffffff007f69cac:
// 0xfffffff007f69cac: mov x0, x28
mov x0, x28
.globl _n51_wifi_capture_code_fffffff007f69cb0
_n51_wifi_capture_code_fffffff007f69cb0:
// 0xfffffff007f69cb0: bl #0xfffffff007ae2ee4
bl _mbuf_len
.globl _n51_wifi_capture_code_fffffff007f69cb4
_n51_wifi_capture_code_fffffff007f69cb4:
// 0xfffffff007f69cb4: add x22, x0, x22
add x22, x0, x22
.globl _n51_wifi_capture_code_fffffff007f69cb8
_n51_wifi_capture_code_fffffff007f69cb8:
// 0xfffffff007f69cb8: mov x0, x28
mov x0, x28
.globl _n51_wifi_capture_code_fffffff007f69cbc
_n51_wifi_capture_code_fffffff007f69cbc:
// 0xfffffff007f69cbc: bl #0xfffffff007ae2e98
bl _mbuf_next
.globl _n51_wifi_capture_code_fffffff007f69cc0
_n51_wifi_capture_code_fffffff007f69cc0:
// 0xfffffff007f69cc0: mov x28, x0
mov x28, x0
.globl _n51_wifi_capture_code_fffffff007f69cc4
_n51_wifi_capture_code_fffffff007f69cc4:
// 0xfffffff007f69cc4: cbnz x0, #0xfffffff007f69cac
cbnz x0, _n51_wifi_capture_code_fffffff007f69cac
.globl _n51_wifi_capture_code_fffffff007f69cc8
_n51_wifi_capture_code_fffffff007f69cc8:
// 0xfffffff007f69cc8: subs x8, x22, x25
subs x8, x22, x25
.globl _n51_wifi_capture_code_fffffff007f69ccc
_n51_wifi_capture_code_fffffff007f69ccc:
// 0xfffffff007f69ccc: b.lo #0xfffffff007f69e28
b.lo _n51_wifi_capture_code_fffffff007f69e28
.globl _n51_wifi_capture_code_fffffff007f69cd0
_n51_wifi_capture_code_fffffff007f69cd0:
// 0xfffffff007f69cd0: add x9, x24, x25
add x9, x24, x25
.globl _n51_wifi_capture_code_fffffff007f69cd4
_n51_wifi_capture_code_fffffff007f69cd4:
// 0xfffffff007f69cd4: cmp x9, x22
cmp x9, x22
.globl _n51_wifi_capture_code_fffffff007f69cd8
_n51_wifi_capture_code_fffffff007f69cd8:
// 0xfffffff007f69cd8: csel x8, x8, x24, hi
csel x8, x8, x24, hi
.globl _n51_wifi_capture_code_fffffff007f69cdc
_n51_wifi_capture_code_fffffff007f69cdc:
// 0xfffffff007f69cdc: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_capture_code_fffffff007f69ce0
_n51_wifi_capture_code_fffffff007f69ce0:
// 0xfffffff007f69ce0: add x8, x8, x21
add x8, x8, x21
.globl _n51_wifi_capture_code_fffffff007f69ce4
_n51_wifi_capture_code_fffffff007f69ce4:
// 0xfffffff007f69ce4: neg w9, w8
neg w9, w8
.globl _n51_wifi_capture_code_fffffff007f69ce8
_n51_wifi_capture_code_fffffff007f69ce8:
// 0xfffffff007f69ce8: and x9, x9, #3
and x9, x9, #3
.globl _n51_wifi_capture_code_fffffff007f69cec
_n51_wifi_capture_code_fffffff007f69cec:
// 0xfffffff007f69cec: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_capture_code_fffffff007f69cf0
_n51_wifi_capture_code_fffffff007f69cf0:
// 0xfffffff007f69cf0: add x22, x9, x8
add x22, x9, x8
.globl _n51_wifi_capture_code_fffffff007f69cf4
_n51_wifi_capture_code_fffffff007f69cf4:
// 0xfffffff007f69cf4: add x28, x22, x20
add x28, x22, x20
.globl _n51_wifi_capture_code_fffffff007f69cf8
_n51_wifi_capture_code_fffffff007f69cf8:
// 0xfffffff007f69cf8: str xzr, [sp, #0x18]
str xzr, [sp, #0x18]
.globl _n51_wifi_capture_code_fffffff007f69cfc
_n51_wifi_capture_code_fffffff007f69cfc:
// 0xfffffff007f69cfc: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_code_fffffff007f69d00
_n51_wifi_capture_code_fffffff007f69d00:
// 0xfffffff007f69d00: mov w3, #1
mov w3, #1
.globl _n51_wifi_capture_code_fffffff007f69d04
_n51_wifi_capture_code_fffffff007f69d04:
// 0xfffffff007f69d04: add x2, sp, #0x18
add x2, sp, #0x18
.globl _n51_wifi_capture_code_fffffff007f69d08
_n51_wifi_capture_code_fffffff007f69d08:
// 0xfffffff007f69d08: mov x1, x28
mov x1, x28
.globl _n51_wifi_capture_code_fffffff007f69d0c
_n51_wifi_capture_code_fffffff007f69d0c:
// 0xfffffff007f69d0c: bl #0xfffffff007f677d8
bl _n51_wifi_capture_native_fffffff005f535d0
.globl _n51_wifi_capture_code_fffffff007f69d10
_n51_wifi_capture_code_fffffff007f69d10:
// 0xfffffff007f69d10: mov x24, x0
mov x24, x0
.globl _n51_wifi_capture_code_fffffff007f69d14
_n51_wifi_capture_code_fffffff007f69d14:
// 0xfffffff007f69d14: ldr x8, [sp, #0x18]
ldr x8, [sp, #0x18]
.globl _n51_wifi_capture_code_fffffff007f69d18
_n51_wifi_capture_code_fffffff007f69d18:
// 0xfffffff007f69d18: cmp x8, x28
cmp x8, x28
.globl _n51_wifi_capture_code_fffffff007f69d1c
_n51_wifi_capture_code_fffffff007f69d1c:
// 0xfffffff007f69d1c: ccmp x0, #0, #4, hs
ccmp x0, #0, #4, hs
.globl _n51_wifi_capture_code_fffffff007f69d20
_n51_wifi_capture_code_fffffff007f69d20:
// 0xfffffff007f69d20: b.eq #0xfffffff007f69e80
b.eq _n51_wifi_capture_code_fffffff007f69e80
.globl _n51_wifi_capture_code_fffffff007f69d24
_n51_wifi_capture_code_fffffff007f69d24:
// 0xfffffff007f69d24: mov x28, x22
mov x28, x22
.globl _n51_wifi_capture_code_fffffff007f69d28
_n51_wifi_capture_code_fffffff007f69d28:
// 0xfffffff007f69d28: cbz x27, #0xfffffff007f69d3c
cbz x27, _n51_wifi_capture_code_fffffff007f69d3c
.globl _n51_wifi_capture_code_fffffff007f69d2c
_n51_wifi_capture_code_fffffff007f69d2c:
// 0xfffffff007f69d2c: mov x0, x24
mov x0, x24
.globl _n51_wifi_capture_code_fffffff007f69d30
_n51_wifi_capture_code_fffffff007f69d30:
// 0xfffffff007f69d30: mov x1, x27
mov x1, x27
.globl _n51_wifi_capture_code_fffffff007f69d34
_n51_wifi_capture_code_fffffff007f69d34:
// 0xfffffff007f69d34: mov x2, x21
mov x2, x21
.globl _n51_wifi_capture_code_fffffff007f69d38
_n51_wifi_capture_code_fffffff007f69d38:
// 0xfffffff007f69d38: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_capture_code_fffffff007f69d3c
_n51_wifi_capture_code_fffffff007f69d3c:
// 0xfffffff007f69d3c: mov w22, #0x2bc
mov w22, #0x2bc
.globl _n51_wifi_capture_code_fffffff007f69d40
_n51_wifi_capture_code_fffffff007f69d40:
// 0xfffffff007f69d40: movk w22, #0xe000, lsl #16
movk w22, #0xe000, lsl #16
.globl _n51_wifi_capture_code_fffffff007f69d44
_n51_wifi_capture_code_fffffff007f69d44:
// 0xfffffff007f69d44: ldr x27, [sp, #8]
ldr x27, [sp, #8]
.globl _n51_wifi_capture_code_fffffff007f69d48
_n51_wifi_capture_code_fffffff007f69d48:
// 0xfffffff007f69d48: cbz x26, #0xfffffff007f69d64
cbz x26, _n51_wifi_capture_code_fffffff007f69d64
.globl _n51_wifi_capture_code_fffffff007f69d4c
_n51_wifi_capture_code_fffffff007f69d4c:
// 0xfffffff007f69d4c: add x3, x24, x21
add x3, x24, x21
.globl _n51_wifi_capture_code_fffffff007f69d50
_n51_wifi_capture_code_fffffff007f69d50:
// 0xfffffff007f69d50: mov x0, x26
mov x0, x26
.globl _n51_wifi_capture_code_fffffff007f69d54
_n51_wifi_capture_code_fffffff007f69d54:
// 0xfffffff007f69d54: mov x1, x25
mov x1, x25
.globl _n51_wifi_capture_code_fffffff007f69d58
_n51_wifi_capture_code_fffffff007f69d58:
// 0xfffffff007f69d58: mov x2, x27
mov x2, x27
.globl _n51_wifi_capture_code_fffffff007f69d5c
_n51_wifi_capture_code_fffffff007f69d5c:
// 0xfffffff007f69d5c: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_capture_code_fffffff007f69d60
_n51_wifi_capture_code_fffffff007f69d60:
// 0xfffffff007f69d60: cbnz w0, #0xfffffff007f69dec
cbnz w0, _n51_wifi_capture_code_fffffff007f69dec
.globl _n51_wifi_capture_code_fffffff007f69d64
_n51_wifi_capture_code_fffffff007f69d64:
// 0xfffffff007f69d64: mov x22, x28
mov x22, x28
.globl _n51_wifi_capture_code_fffffff007f69d68
_n51_wifi_capture_code_fffffff007f69d68:
// 0xfffffff007f69d68: ldr x25, [sp]
ldr x25, [sp]
.globl _n51_wifi_capture_code_fffffff007f69d6c
_n51_wifi_capture_code_fffffff007f69d6c:
// 0xfffffff007f69d6c: cbz x25, #0xfffffff007f69d84
cbz x25, _n51_wifi_capture_code_fffffff007f69d84
.globl _n51_wifi_capture_code_fffffff007f69d70
_n51_wifi_capture_code_fffffff007f69d70:
// 0xfffffff007f69d70: add x8, x24, x21
add x8, x24, x21
.globl _n51_wifi_capture_code_fffffff007f69d74
_n51_wifi_capture_code_fffffff007f69d74:
// 0xfffffff007f69d74: add x0, x8, x27
add x0, x8, x27
.globl _n51_wifi_capture_code_fffffff007f69d78
_n51_wifi_capture_code_fffffff007f69d78:
// 0xfffffff007f69d78: mov w1, #0
mov w1, #0
.globl _n51_wifi_capture_code_fffffff007f69d7c
_n51_wifi_capture_code_fffffff007f69d7c:
// 0xfffffff007f69d7c: mov x2, x25
mov x2, x25
.globl _n51_wifi_capture_code_fffffff007f69d80
_n51_wifi_capture_code_fffffff007f69d80:
// 0xfffffff007f69d80: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_capture_code_fffffff007f69d84
_n51_wifi_capture_code_fffffff007f69d84:
// 0xfffffff007f69d84: cbz x23, #0xfffffff007f69da0
cbz x23, _n51_wifi_capture_code_fffffff007f69da0
.globl _n51_wifi_capture_code_fffffff007f69d88
_n51_wifi_capture_code_fffffff007f69d88:
// 0xfffffff007f69d88: add x8, x24, x21
add x8, x24, x21
.globl _n51_wifi_capture_code_fffffff007f69d8c
_n51_wifi_capture_code_fffffff007f69d8c:
// 0xfffffff007f69d8c: add x8, x8, x27
add x8, x8, x27
.globl _n51_wifi_capture_code_fffffff007f69d90
_n51_wifi_capture_code_fffffff007f69d90:
// 0xfffffff007f69d90: add x0, x8, x25
add x0, x8, x25
.globl _n51_wifi_capture_code_fffffff007f69d94
_n51_wifi_capture_code_fffffff007f69d94:
// 0xfffffff007f69d94: mov x1, x23
mov x1, x23
.globl _n51_wifi_capture_code_fffffff007f69d98
_n51_wifi_capture_code_fffffff007f69d98:
// 0xfffffff007f69d98: mov x2, x20
mov x2, x20
.globl _n51_wifi_capture_code_fffffff007f69d9c
_n51_wifi_capture_code_fffffff007f69d9c:
// 0xfffffff007f69d9c: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_capture_code_fffffff007f69da0
_n51_wifi_capture_code_fffffff007f69da0:
// 0xfffffff007f69da0: ldr x8, [sp, #0x10]
ldr x8, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f69da4
_n51_wifi_capture_code_fffffff007f69da4:
// 0xfffffff007f69da4: add x4, x21, x8
add x4, x21, x8
.globl _n51_wifi_capture_code_fffffff007f69da8
_n51_wifi_capture_code_fffffff007f69da8:
// 0xfffffff007f69da8: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_code_fffffff007f69dac
_n51_wifi_capture_code_fffffff007f69dac:
// 0xfffffff007f69dac: ldrb w1, [x19, #0x90]
ldrb w1, [x19, #0x90]
.globl _n51_wifi_capture_code_fffffff007f69db0
_n51_wifi_capture_code_fffffff007f69db0:
// 0xfffffff007f69db0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_capture_code_fffffff007f69db4
_n51_wifi_capture_code_fffffff007f69db4:
// 0xfffffff007f69db4: ldr x8, [x8, #0x5a8]
ldr x8, [x8, #1456]
.globl _n51_wifi_capture_code_fffffff007f69db8
_n51_wifi_capture_code_fffffff007f69db8:
// 0xfffffff007f69db8: mov x2, x24
mov x2, x24
.globl _n51_wifi_capture_code_fffffff007f69dbc
_n51_wifi_capture_code_fffffff007f69dbc:
// 0xfffffff007f69dbc: mov x3, x22
mov x3, x22
.globl _n51_wifi_capture_code_fffffff007f69dc0
_n51_wifi_capture_code_fffffff007f69dc0:
// 0xfffffff007f69dc0: mov x5, x20
mov x5, x20
.globl _n51_wifi_capture_code_fffffff007f69dc4
_n51_wifi_capture_code_fffffff007f69dc4:
// 0xfffffff007f69dc4: blr x8
blr x8
.globl _n51_wifi_capture_code_fffffff007f69dc8
_n51_wifi_capture_code_fffffff007f69dc8:
// 0xfffffff007f69dc8: mov x22, x0
mov x22, x0
.globl _n51_wifi_capture_code_fffffff007f69dcc
_n51_wifi_capture_code_fffffff007f69dcc:
// 0xfffffff007f69dcc: ldr x0, [x19, #0x88]
ldr x0, [x19, #0x88]
.globl _n51_wifi_capture_code_fffffff007f69dd0
_n51_wifi_capture_code_fffffff007f69dd0:
// 0xfffffff007f69dd0: mov x1, #0x2020
mov x1, #0x2020
.globl _n51_wifi_capture_code_fffffff007f69dd4
_n51_wifi_capture_code_fffffff007f69dd4:
// 0xfffffff007f69dd4: movk x1, #0x4c20, lsl #16
movk x1, #0x4c20, lsl #16
.globl _n51_wifi_capture_code_fffffff007f69dd8
_n51_wifi_capture_code_fffffff007f69dd8:
// 0xfffffff007f69dd8: movk x1, #0x5320, lsl #32
movk x1, #0x5320, lsl #32
.globl _n51_wifi_capture_code_fffffff007f69ddc
_n51_wifi_capture_code_fffffff007f69ddc:
// 0xfffffff007f69ddc: movk x1, #0x4343, lsl #48
movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_code_fffffff007f69de0
_n51_wifi_capture_code_fffffff007f69de0:
// 0xfffffff007f69de0: mov w2, #1
mov w2, #1
.globl _n51_wifi_capture_code_fffffff007f69de4
_n51_wifi_capture_code_fffffff007f69de4:
// 0xfffffff007f69de4: bl #0xfffffff007cba5f8
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_code_fffffff007f69de8
_n51_wifi_capture_code_fffffff007f69de8:
// 0xfffffff007f69de8: cbz w22, #0xfffffff007f69e14
cbz w22, _n51_wifi_capture_code_fffffff007f69e14
.globl _n51_wifi_capture_code_fffffff007f69dec
_n51_wifi_capture_code_fffffff007f69dec:
// 0xfffffff007f69dec: ldr x20, [x19, #0xe0]
ldr x20, [x19, #0xe0]
.globl _n51_wifi_capture_code_fffffff007f69df0
_n51_wifi_capture_code_fffffff007f69df0:
// 0xfffffff007f69df0: add x0, x20, #0x150
add x0, x20, #0x150
.globl _n51_wifi_capture_code_fffffff007f69df4
_n51_wifi_capture_code_fffffff007f69df4:
// 0xfffffff007f69df4: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_capture_code_fffffff007f69df8
_n51_wifi_capture_code_fffffff007f69df8:
// 0xfffffff007f69df8: ldr x0, [x20, #0x88]
ldr x0, [x20, #0x88]
.globl _n51_wifi_capture_code_fffffff007f69dfc
_n51_wifi_capture_code_fffffff007f69dfc:
// 0xfffffff007f69dfc: mov x1, #0x4442
mov x1, #0x4442
.globl _n51_wifi_capture_code_fffffff007f69e00
_n51_wifi_capture_code_fffffff007f69e00:
// 0xfffffff007f69e00: movk x1, #0x4c4d, lsl #16
movk x1, #0x4c4d, lsl #16
.globl _n51_wifi_capture_code_fffffff007f69e04
_n51_wifi_capture_code_fffffff007f69e04:
// 0xfffffff007f69e04: movk x1, #0x5020, lsl #32
movk x1, #0x5020, lsl #32
.globl _n51_wifi_capture_code_fffffff007f69e08
_n51_wifi_capture_code_fffffff007f69e08:
// 0xfffffff007f69e08: movk x1, #0x4343, lsl #48
movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_code_fffffff007f69e0c
_n51_wifi_capture_code_fffffff007f69e0c:
// 0xfffffff007f69e0c: mov w2, #1
mov w2, #1
.globl _n51_wifi_capture_code_fffffff007f69e10
_n51_wifi_capture_code_fffffff007f69e10:
// 0xfffffff007f69e10: bl #0xfffffff007cba5f8
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_code_fffffff007f69e14
_n51_wifi_capture_code_fffffff007f69e14:
// 0xfffffff007f69e14: cbz x24, #0xfffffff007f69e28
cbz x24, _n51_wifi_capture_code_fffffff007f69e28
.globl _n51_wifi_capture_code_fffffff007f69e18
_n51_wifi_capture_code_fffffff007f69e18:
// 0xfffffff007f69e18: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_code_fffffff007f69e1c
_n51_wifi_capture_code_fffffff007f69e1c:
// 0xfffffff007f69e1c: mov x2, x22
mov x2, x22
.globl _n51_wifi_capture_code_fffffff007f69e20
_n51_wifi_capture_code_fffffff007f69e20:
// 0xfffffff007f69e20: mov x1, x24
mov x1, x24
.globl _n51_wifi_capture_code_fffffff007f69e24
_n51_wifi_capture_code_fffffff007f69e24:
// 0xfffffff007f69e24: bl #0xfffffff007f67a88
bl _n51_wifi_capture_native_fffffff005f538c0
.globl _n51_wifi_capture_code_fffffff007f69e28
_n51_wifi_capture_code_fffffff007f69e28:
// 0xfffffff007f69e28: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_capture_code_fffffff007f69e2c
_n51_wifi_capture_code_fffffff007f69e2c:
// 0xfffffff007f69e2c: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_capture_code_fffffff007f69e30
_n51_wifi_capture_code_fffffff007f69e30:
// 0xfffffff007f69e30: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_capture_code_fffffff007f69e34
_n51_wifi_capture_code_fffffff007f69e34:
// 0xfffffff007f69e34: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_capture_code_fffffff007f69e38
_n51_wifi_capture_code_fffffff007f69e38:
// 0xfffffff007f69e38: ldp x26, x25, [sp, #0x30]
ldp x26, x25, [sp, #0x30]
.globl _n51_wifi_capture_code_fffffff007f69e3c
_n51_wifi_capture_code_fffffff007f69e3c:
// 0xfffffff007f69e3c: ldp x28, x27, [sp, #0x20]
ldp x28, x27, [sp, #0x20]
.globl _n51_wifi_capture_code_fffffff007f69e40
_n51_wifi_capture_code_fffffff007f69e40:
// 0xfffffff007f69e40: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_capture_code_fffffff007f69e44
_n51_wifi_capture_code_fffffff007f69e44:
// 0xfffffff007f69e44: ret 
ret 
.globl _n51_wifi_capture_code_fffffff007f69e48
_n51_wifi_capture_code_fffffff007f69e48:
// 0xfffffff007f69e48: ldr x0, [x19, #0x88]
ldr x0, [x19, #0x88]
.globl _n51_wifi_capture_code_fffffff007f69e4c
_n51_wifi_capture_code_fffffff007f69e4c:
// 0xfffffff007f69e4c: mov x1, #0x4343
mov x1, #0x4343
.globl _n51_wifi_capture_code_fffffff007f69e50
_n51_wifi_capture_code_fffffff007f69e50:
// 0xfffffff007f69e50: movk x1, #0x4c44, lsl #16
movk x1, #0x4c44, lsl #16
.globl _n51_wifi_capture_code_fffffff007f69e54
_n51_wifi_capture_code_fffffff007f69e54:
// 0xfffffff007f69e54: movk x1, #0x5320, lsl #32
movk x1, #0x5320, lsl #32
.globl _n51_wifi_capture_code_fffffff007f69e58
_n51_wifi_capture_code_fffffff007f69e58:
// 0xfffffff007f69e58: movk x1, #0x4343, lsl #48
movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_code_fffffff007f69e5c
_n51_wifi_capture_code_fffffff007f69e5c:
// 0xfffffff007f69e5c: mov w2, #1
mov w2, #1
.globl _n51_wifi_capture_code_fffffff007f69e60
_n51_wifi_capture_code_fffffff007f69e60:
// 0xfffffff007f69e60: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_capture_code_fffffff007f69e64
_n51_wifi_capture_code_fffffff007f69e64:
// 0xfffffff007f69e64: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_capture_code_fffffff007f69e68
_n51_wifi_capture_code_fffffff007f69e68:
// 0xfffffff007f69e68: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_capture_code_fffffff007f69e6c
_n51_wifi_capture_code_fffffff007f69e6c:
// 0xfffffff007f69e6c: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_capture_code_fffffff007f69e70
_n51_wifi_capture_code_fffffff007f69e70:
// 0xfffffff007f69e70: ldp x26, x25, [sp, #0x30]
ldp x26, x25, [sp, #0x30]
.globl _n51_wifi_capture_code_fffffff007f69e74
_n51_wifi_capture_code_fffffff007f69e74:
// 0xfffffff007f69e74: ldp x28, x27, [sp, #0x20]
ldp x28, x27, [sp, #0x20]
.globl _n51_wifi_capture_code_fffffff007f69e78
_n51_wifi_capture_code_fffffff007f69e78:
// 0xfffffff007f69e78: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_capture_code_fffffff007f69e7c
_n51_wifi_capture_code_fffffff007f69e7c:
// 0xfffffff007f69e7c: b #0xfffffff007cba5f8
b __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_code_fffffff007f69e80
_n51_wifi_capture_code_fffffff007f69e80:
// 0xfffffff007f69e80: mov w22, #0x2bc
mov w22, #0x2bc
.globl _n51_wifi_capture_code_fffffff007f69e84
_n51_wifi_capture_code_fffffff007f69e84:
// 0xfffffff007f69e84: movk w22, #0xe000, lsl #16
movk w22, #0xe000, lsl #16
.globl _n51_wifi_capture_code_fffffff007f69e88
_n51_wifi_capture_code_fffffff007f69e88:
// 0xfffffff007f69e88: b #0xfffffff007f69dec
b _n51_wifi_capture_code_fffffff007f69dec
.globl _n51_wifi_capture_code_fffffff007f69e8c
_n51_wifi_capture_code_fffffff007f69e8c:
// 0xfffffff007f69e8c: sub sp, sp, #0x20
sub sp, sp, #0x20
.globl _n51_wifi_capture_code_fffffff007f69e90
_n51_wifi_capture_code_fffffff007f69e90:
// 0xfffffff007f69e90: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f69e94
_n51_wifi_capture_code_fffffff007f69e94:
// 0xfffffff007f69e94: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_capture_code_fffffff007f69e98
_n51_wifi_capture_code_fffffff007f69e98:
// 0xfffffff007f69e98: stp xzr, xzr, [sp]
stp xzr, xzr, [sp]
.globl _n51_wifi_capture_code_fffffff007f69e9c
_n51_wifi_capture_code_fffffff007f69e9c:
// 0xfffffff007f69e9c: bl #0xfffffff007f69c34
bl _n51_wifi_capture_code_fffffff007f69c34
.globl _n51_wifi_capture_code_fffffff007f69ea0
_n51_wifi_capture_code_fffffff007f69ea0:
// 0xfffffff007f69ea0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f69ea4
_n51_wifi_capture_code_fffffff007f69ea4:
// 0xfffffff007f69ea4: add sp, sp, #0x20
add sp, sp, #0x20
.globl _n51_wifi_capture_code_fffffff007f69ea8
_n51_wifi_capture_code_fffffff007f69ea8:
// 0xfffffff007f69ea8: ret 
ret 
.globl _n51_wifi_capture_code_fffffff007f69eac
_n51_wifi_capture_code_fffffff007f69eac:
// 0xfffffff007f69eac: udf #0
udf #0
.globl _n51_wifi_capture_code_fffffff007f69eb0
_n51_wifi_capture_code_fffffff007f69eb0:
// 0xfffffff007f69eb0: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_capture_code_fffffff007f69eb4
_n51_wifi_capture_code_fffffff007f69eb4:
// 0xfffffff007f69eb4: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f69eb8
_n51_wifi_capture_code_fffffff007f69eb8:
// 0xfffffff007f69eb8: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_capture_code_fffffff007f69ebc
_n51_wifi_capture_code_fffffff007f69ebc:
// 0xfffffff007f69ebc: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_capture_code_fffffff007f69ec0
_n51_wifi_capture_code_fffffff007f69ec0:
// 0xfffffff007f69ec0: mov x20, x1
mov x20, x1
.globl _n51_wifi_capture_code_fffffff007f69ec4
_n51_wifi_capture_code_fffffff007f69ec4:
// 0xfffffff007f69ec4: str w2, [sp, #0xc]
str w2, [sp, #0xc]
.globl _n51_wifi_capture_code_fffffff007f69ec8
_n51_wifi_capture_code_fffffff007f69ec8:
// 0xfffffff007f69ec8: cmp x1, #3
cmp x1, #3
.globl _n51_wifi_capture_code_fffffff007f69ecc
_n51_wifi_capture_code_fffffff007f69ecc:
// 0xfffffff007f69ecc: b.hi #0xfffffff007f69ee0
b.hi _n51_wifi_capture_code_fffffff007f69ee0
.globl _n51_wifi_capture_code_fffffff007f69ed0
_n51_wifi_capture_code_fffffff007f69ed0:
// 0xfffffff007f69ed0: str x20, [sp]
str x20, [sp]
.globl _n51_wifi_capture_code_fffffff007f69ed4
_n51_wifi_capture_code_fffffff007f69ed4:
// 0xfffffff007f69ed4: adrp x0, #0xfffffff007215000
nop
.globl _n51_wifi_capture_code_fffffff007f69ed8
_n51_wifi_capture_code_fffffff007f69ed8:
// 0xfffffff007f69ed8: add x0, x0, #0x3f
adrp x0, L_n51_capture_string_fffffff00721503f@PAGE
add x0, x0, L_n51_capture_string_fffffff00721503f@PAGEOFF
.globl _n51_wifi_capture_code_fffffff007f69edc
_n51_wifi_capture_code_fffffff007f69edc:
// 0xfffffff007f69edc: b #0xfffffff007f69f00
b _n51_wifi_capture_code_fffffff007f69f00
.globl _n51_wifi_capture_code_fffffff007f69ee0
_n51_wifi_capture_code_fffffff007f69ee0:
// 0xfffffff007f69ee0: mov x19, x0
mov x19, x0
.globl _n51_wifi_capture_code_fffffff007f69ee4
_n51_wifi_capture_code_fffffff007f69ee4:
// 0xfffffff007f69ee4: cmp x20, #4
cmp x20, #4
.globl _n51_wifi_capture_code_fffffff007f69ee8
_n51_wifi_capture_code_fffffff007f69ee8:
// 0xfffffff007f69ee8: b.ne #0xfffffff007f69f18
b.ne _n51_wifi_capture_code_fffffff007f69f18
.globl _n51_wifi_capture_code_fffffff007f69eec
_n51_wifi_capture_code_fffffff007f69eec:
// 0xfffffff007f69eec: cbz w2, #0xfffffff007f69f18
cbz w2, _n51_wifi_capture_code_fffffff007f69f18
.globl _n51_wifi_capture_code_fffffff007f69ef0
_n51_wifi_capture_code_fffffff007f69ef0:
// 0xfffffff007f69ef0: mov w8, #4
mov w8, #4
.globl _n51_wifi_capture_code_fffffff007f69ef4
_n51_wifi_capture_code_fffffff007f69ef4:
// 0xfffffff007f69ef4: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_capture_code_fffffff007f69ef8
_n51_wifi_capture_code_fffffff007f69ef8:
// 0xfffffff007f69ef8: adrp x0, #0xfffffff007215000
nop
.globl _n51_wifi_capture_code_fffffff007f69efc
_n51_wifi_capture_code_fffffff007f69efc:
// 0xfffffff007f69efc: add x0, x0, #0x86
adrp x0, L_n51_capture_string_fffffff007215086@PAGE
add x0, x0, L_n51_capture_string_fffffff007215086@PAGEOFF
.globl _n51_wifi_capture_code_fffffff007f69f00
_n51_wifi_capture_code_fffffff007f69f00:
// 0xfffffff007f69f00: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_capture_code_fffffff007f69f04
_n51_wifi_capture_code_fffffff007f69f04:
// 0xfffffff007f69f04: mov w0, #-1
mov w0, #-1
.globl _n51_wifi_capture_code_fffffff007f69f08
_n51_wifi_capture_code_fffffff007f69f08:
// 0xfffffff007f69f08: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_capture_code_fffffff007f69f0c
_n51_wifi_capture_code_fffffff007f69f0c:
// 0xfffffff007f69f0c: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f69f10
_n51_wifi_capture_code_fffffff007f69f10:
// 0xfffffff007f69f10: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_capture_code_fffffff007f69f14
_n51_wifi_capture_code_fffffff007f69f14:
// 0xfffffff007f69f14: ret 
ret 
.globl _n51_wifi_capture_code_fffffff007f69f18
_n51_wifi_capture_code_fffffff007f69f18:
// 0xfffffff007f69f18: ldrh w8, [sp, #0xc]
ldrh w8, [sp, #0xc]
.globl _n51_wifi_capture_code_fffffff007f69f1c
_n51_wifi_capture_code_fffffff007f69f1c:
// 0xfffffff007f69f1c: strh w8, [x19]
strh w8, [x19]
.globl _n51_wifi_capture_code_fffffff007f69f20
_n51_wifi_capture_code_fffffff007f69f20:
// 0xfffffff007f69f20: str wzr, [sp, #8]
str wzr, [sp, #8]
.globl _n51_wifi_capture_code_fffffff007f69f24
_n51_wifi_capture_code_fffffff007f69f24:
// 0xfffffff007f69f24: ldr w8, [sp, #0xc]
ldr w8, [sp, #0xc]
.globl _n51_wifi_capture_code_fffffff007f69f28
_n51_wifi_capture_code_fffffff007f69f28:
// 0xfffffff007f69f28: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_capture_code_fffffff007f69f2c
_n51_wifi_capture_code_fffffff007f69f2c:
// 0xfffffff007f69f2c: b.ne #0xfffffff007f69f54
b.ne _n51_wifi_capture_code_fffffff007f69f54
.globl _n51_wifi_capture_code_fffffff007f69f30
_n51_wifi_capture_code_fffffff007f69f30:
// 0xfffffff007f69f30: add x0, x19, #4
add x0, x19, #4
.globl _n51_wifi_capture_code_fffffff007f69f34
_n51_wifi_capture_code_fffffff007f69f34:
// 0xfffffff007f69f34: sxtw x1, w20
sxtw x1, w20
.globl _n51_wifi_capture_code_fffffff007f69f38
_n51_wifi_capture_code_fffffff007f69f38:
// 0xfffffff007f69f38: mov x2, x3
mov x2, x3
.globl _n51_wifi_capture_code_fffffff007f69f3c
_n51_wifi_capture_code_fffffff007f69f3c:
// 0xfffffff007f69f3c: mov x3, x4
mov x3, x4
.globl _n51_wifi_capture_code_fffffff007f69f40
_n51_wifi_capture_code_fffffff007f69f40:
// 0xfffffff007f69f40: bl #0xfffffff007aeff50
bl _vsnprintf
.globl _n51_wifi_capture_code_fffffff007f69f44
_n51_wifi_capture_code_fffffff007f69f44:
// 0xfffffff007f69f44: str w0, [sp, #8]
str w0, [sp, #8]
.globl _n51_wifi_capture_code_fffffff007f69f48
_n51_wifi_capture_code_fffffff007f69f48:
// 0xfffffff007f69f48: cmp w0, w20
cmp w0, w20
.globl _n51_wifi_capture_code_fffffff007f69f4c
_n51_wifi_capture_code_fffffff007f69f4c:
// 0xfffffff007f69f4c: b.ge #0xfffffff007f69fb8
b.ge _n51_wifi_capture_code_fffffff007f69fb8
.globl _n51_wifi_capture_code_fffffff007f69f50
_n51_wifi_capture_code_fffffff007f69f50:
// 0xfffffff007f69f50: tbnz w0, #0x1f, #0xfffffff007f69fc0
tbnz w0, #0x1f, _n51_wifi_capture_code_fffffff007f69fc0
.globl _n51_wifi_capture_code_fffffff007f69f54
_n51_wifi_capture_code_fffffff007f69f54:
// 0xfffffff007f69f54: ldrh w8, [sp, #8]
ldrh w8, [sp, #8]
.globl _n51_wifi_capture_code_fffffff007f69f58
_n51_wifi_capture_code_fffffff007f69f58:
// 0xfffffff007f69f58: strh w8, [x19, #2]
strh w8, [x19, #2]
.globl _n51_wifi_capture_code_fffffff007f69f5c
_n51_wifi_capture_code_fffffff007f69f5c:
// 0xfffffff007f69f5c: ldrsw x8, [sp, #8]
ldrsw x8, [sp, #8]
.globl _n51_wifi_capture_code_fffffff007f69f60
_n51_wifi_capture_code_fffffff007f69f60:
// 0xfffffff007f69f60: add x9, x19, x8
add x9, x19, x8
.globl _n51_wifi_capture_code_fffffff007f69f64
_n51_wifi_capture_code_fffffff007f69f64:
// 0xfffffff007f69f64: add w10, w8, #3
add w10, w8, #3
.globl _n51_wifi_capture_code_fffffff007f69f68
_n51_wifi_capture_code_fffffff007f69f68:
// 0xfffffff007f69f68: cmp w8, #0
cmp w8, #0
.globl _n51_wifi_capture_code_fffffff007f69f6c
_n51_wifi_capture_code_fffffff007f69f6c:
// 0xfffffff007f69f6c: csel w10, w10, w8, lt
csel w10, w10, w8, lt
.globl _n51_wifi_capture_code_fffffff007f69f70
_n51_wifi_capture_code_fffffff007f69f70:
// 0xfffffff007f69f70: and w10, w10, #0xfffffffc
and w10, w10, #0xfffffffc
.globl _n51_wifi_capture_code_fffffff007f69f74
_n51_wifi_capture_code_fffffff007f69f74:
// 0xfffffff007f69f74: sub w8, w8, w10
sub w8, w8, w10
.globl _n51_wifi_capture_code_fffffff007f69f78
_n51_wifi_capture_code_fffffff007f69f78:
// 0xfffffff007f69f78: mov w10, #4
mov w10, #4
.globl _n51_wifi_capture_code_fffffff007f69f7c
_n51_wifi_capture_code_fffffff007f69f7c:
// 0xfffffff007f69f7c: sub w10, w10, w8
sub w10, w10, w8
.globl _n51_wifi_capture_code_fffffff007f69f80
_n51_wifi_capture_code_fffffff007f69f80:
// 0xfffffff007f69f80: mov w11, #7
mov w11, #7
.globl _n51_wifi_capture_code_fffffff007f69f84
_n51_wifi_capture_code_fffffff007f69f84:
// 0xfffffff007f69f84: sub w8, w11, w8
sub w8, w11, w8
.globl _n51_wifi_capture_code_fffffff007f69f88
_n51_wifi_capture_code_fffffff007f69f88:
// 0xfffffff007f69f88: cmp w10, #0
cmp w10, #0
.globl _n51_wifi_capture_code_fffffff007f69f8c
_n51_wifi_capture_code_fffffff007f69f8c:
// 0xfffffff007f69f8c: csel w8, w8, w10, lt
csel w8, w8, w10, lt
.globl _n51_wifi_capture_code_fffffff007f69f90
_n51_wifi_capture_code_fffffff007f69f90:
// 0xfffffff007f69f90: and w8, w8, #0xfffffffc
and w8, w8, #0xfffffffc
.globl _n51_wifi_capture_code_fffffff007f69f94
_n51_wifi_capture_code_fffffff007f69f94:
// 0xfffffff007f69f94: sub w19, w10, w8
sub w19, w10, w8
.globl _n51_wifi_capture_code_fffffff007f69f98
_n51_wifi_capture_code_fffffff007f69f98:
// 0xfffffff007f69f98: add x0, x9, #4
add x0, x9, #4
.globl _n51_wifi_capture_code_fffffff007f69f9c
_n51_wifi_capture_code_fffffff007f69f9c:
// 0xfffffff007f69f9c: sxtw x2, w19
sxtw x2, w19
.globl _n51_wifi_capture_code_fffffff007f69fa0
_n51_wifi_capture_code_fffffff007f69fa0:
// 0xfffffff007f69fa0: mov w1, #0
mov w1, #0
.globl _n51_wifi_capture_code_fffffff007f69fa4
_n51_wifi_capture_code_fffffff007f69fa4:
// 0xfffffff007f69fa4: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_capture_code_fffffff007f69fa8
_n51_wifi_capture_code_fffffff007f69fa8:
// 0xfffffff007f69fa8: ldr w8, [sp, #8]
ldr w8, [sp, #8]
.globl _n51_wifi_capture_code_fffffff007f69fac
_n51_wifi_capture_code_fffffff007f69fac:
// 0xfffffff007f69fac: add w8, w8, w19
add w8, w8, w19
.globl _n51_wifi_capture_code_fffffff007f69fb0
_n51_wifi_capture_code_fffffff007f69fb0:
// 0xfffffff007f69fb0: add w0, w8, #4
add w0, w8, #4
.globl _n51_wifi_capture_code_fffffff007f69fb4
_n51_wifi_capture_code_fffffff007f69fb4:
// 0xfffffff007f69fb4: b #0xfffffff007f69f08
b _n51_wifi_capture_code_fffffff007f69f08
.globl _n51_wifi_capture_code_fffffff007f69fb8
_n51_wifi_capture_code_fffffff007f69fb8:
// 0xfffffff007f69fb8: add w0, w0, #4
add w0, w0, #4
.globl _n51_wifi_capture_code_fffffff007f69fbc
_n51_wifi_capture_code_fffffff007f69fbc:
// 0xfffffff007f69fbc: b #0xfffffff007f69f08
b _n51_wifi_capture_code_fffffff007f69f08
.globl _n51_wifi_capture_code_fffffff007f69fc0
_n51_wifi_capture_code_fffffff007f69fc0:
// 0xfffffff007f69fc0: mov w0, #0
mov w0, #0
.globl _n51_wifi_capture_code_fffffff007f69fc4
_n51_wifi_capture_code_fffffff007f69fc4:
// 0xfffffff007f69fc4: b #0xfffffff007f69f08
b _n51_wifi_capture_code_fffffff007f69f08
.globl _n51_wifi_capture_code_fffffff007f69fc8
_n51_wifi_capture_code_fffffff007f69fc8:
// 0xfffffff007f69fc8: sub sp, sp, #0xd0
sub sp, sp, #0xd0
.globl _n51_wifi_capture_code_fffffff007f69fcc
_n51_wifi_capture_code_fffffff007f69fcc:
// 0xfffffff007f69fcc: stp x28, x27, [sp, #0x70]
stp x28, x27, [sp, #0x70]
.globl _n51_wifi_capture_code_fffffff007f69fd0
_n51_wifi_capture_code_fffffff007f69fd0:
// 0xfffffff007f69fd0: stp x26, x25, [sp, #0x80]
stp x26, x25, [sp, #0x80]
.globl _n51_wifi_capture_code_fffffff007f69fd4
_n51_wifi_capture_code_fffffff007f69fd4:
// 0xfffffff007f69fd4: stp x24, x23, [sp, #0x90]
stp x24, x23, [sp, #0x90]
.globl _n51_wifi_capture_code_fffffff007f69fd8
_n51_wifi_capture_code_fffffff007f69fd8:
// 0xfffffff007f69fd8: stp x22, x21, [sp, #0xa0]
stp x22, x21, [sp, #0xa0]
.globl _n51_wifi_capture_code_fffffff007f69fdc
_n51_wifi_capture_code_fffffff007f69fdc:
// 0xfffffff007f69fdc: stp x20, x19, [sp, #0xb0]
stp x20, x19, [sp, #0xb0]
.globl _n51_wifi_capture_code_fffffff007f69fe0
_n51_wifi_capture_code_fffffff007f69fe0:
// 0xfffffff007f69fe0: stp x29, x30, [sp, #0xc0]
stp x29, x30, [sp, #0xc0]
.globl _n51_wifi_capture_code_fffffff007f69fe4
_n51_wifi_capture_code_fffffff007f69fe4:
// 0xfffffff007f69fe4: add x29, sp, #0xc0
add x29, sp, #0xc0
.globl _n51_wifi_capture_code_fffffff007f69fe8
_n51_wifi_capture_code_fffffff007f69fe8:
// 0xfffffff007f69fe8: mov x19, x7
mov x19, x7
.globl _n51_wifi_capture_code_fffffff007f69fec
_n51_wifi_capture_code_fffffff007f69fec:
// 0xfffffff007f69fec: mov x20, x6
mov x20, x6
.globl _n51_wifi_capture_code_fffffff007f69ff0
_n51_wifi_capture_code_fffffff007f69ff0:
// 0xfffffff007f69ff0: mov x21, x5
mov x21, x5
.globl _n51_wifi_capture_code_fffffff007f69ff4
_n51_wifi_capture_code_fffffff007f69ff4:
// 0xfffffff007f69ff4: mov x22, x4
mov x22, x4
.globl _n51_wifi_capture_code_fffffff007f69ff8
_n51_wifi_capture_code_fffffff007f69ff8:
// 0xfffffff007f69ff8: mov x23, x3
mov x23, x3
.globl _n51_wifi_capture_code_fffffff007f69ffc
_n51_wifi_capture_code_fffffff007f69ffc:
// 0xfffffff007f69ffc: mov x24, x2
mov x24, x2
.globl _n51_wifi_capture_code_fffffff007f6a000
_n51_wifi_capture_code_fffffff007f6a000:
// 0xfffffff007f6a000: mov x25, x1
mov x25, x1
.globl _n51_wifi_capture_code_fffffff007f6a004
_n51_wifi_capture_code_fffffff007f6a004:
// 0xfffffff007f6a004: mov x26, x0
mov x26, x0
.globl _n51_wifi_capture_code_fffffff007f6a008
_n51_wifi_capture_code_fffffff007f6a008:
// 0xfffffff007f6a008: mov x28, sp
mov x28, sp
.globl _n51_wifi_capture_code_fffffff007f6a00c
_n51_wifi_capture_code_fffffff007f6a00c:
// 0xfffffff007f6a00c: ldr x3, [x29, #0x10]
ldr x3, [x29, #0x10]
.globl _n51_wifi_capture_code_fffffff007f6a010
_n51_wifi_capture_code_fffffff007f6a010:
// 0xfffffff007f6a010: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_capture_code_fffffff007f6a014
_n51_wifi_capture_code_fffffff007f6a014:
// 0xfffffff007f6a014: nop 
nop 
.globl _n51_wifi_capture_code_fffffff007f6a018
_n51_wifi_capture_code_fffffff007f6a018:
// 0xfffffff007f6a018: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_capture_code_fffffff007f6a01c
_n51_wifi_capture_code_fffffff007f6a01c:
// 0xfffffff007f6a01c: stur x8, [x29, #-0x58]
stur x8, [x29, #-0x58]
.globl _n51_wifi_capture_code_fffffff007f6a020
_n51_wifi_capture_code_fffffff007f6a020:
// 0xfffffff007f6a020: add x8, x29, #0x18
add x8, x29, #0x18
.globl _n51_wifi_capture_code_fffffff007f6a024
_n51_wifi_capture_code_fffffff007f6a024:
// 0xfffffff007f6a024: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f6a028
_n51_wifi_capture_code_fffffff007f6a028:
// 0xfffffff007f6a028: mov w2, #1
mov w2, #1
.globl _n51_wifi_capture_code_fffffff007f6a02c
_n51_wifi_capture_code_fffffff007f6a02c:
// 0xfffffff007f6a02c: add x0, sp, #0x18
add x0, sp, #0x18
.globl _n51_wifi_capture_code_fffffff007f6a030
_n51_wifi_capture_code_fffffff007f6a030:
// 0xfffffff007f6a030: mov w1, #0x50
mov w1, #0x50
.globl _n51_wifi_capture_code_fffffff007f6a034
_n51_wifi_capture_code_fffffff007f6a034:
// 0xfffffff007f6a034: add x4, x29, #0x18
add x4, x29, #0x18
.globl _n51_wifi_capture_code_fffffff007f6a038
_n51_wifi_capture_code_fffffff007f6a038:
// 0xfffffff007f6a038: bl #0xfffffff007f69eb0
bl _n51_wifi_capture_code_fffffff007f69eb0
.globl _n51_wifi_capture_code_fffffff007f6a03c
_n51_wifi_capture_code_fffffff007f6a03c:
// 0xfffffff007f6a03c: mov x27, x0
mov x27, x0
.globl _n51_wifi_capture_code_fffffff007f6a040
_n51_wifi_capture_code_fffffff007f6a040:
// 0xfffffff007f6a040: cmp w0, #0x4d
cmp w0, #0x4d
.globl _n51_wifi_capture_code_fffffff007f6a044
_n51_wifi_capture_code_fffffff007f6a044:
// 0xfffffff007f6a044: b.lo #0xfffffff007f6a060
b.lo _n51_wifi_capture_code_fffffff007f6a060
.globl _n51_wifi_capture_code_fffffff007f6a048
_n51_wifi_capture_code_fffffff007f6a048:
// 0xfffffff007f6a048: str x27, [sp]
str x27, [sp]
.globl _n51_wifi_capture_code_fffffff007f6a04c
_n51_wifi_capture_code_fffffff007f6a04c:
// 0xfffffff007f6a04c: adrp x0, #0xfffffff007215000
nop
.globl _n51_wifi_capture_code_fffffff007f6a050
_n51_wifi_capture_code_fffffff007f6a050:
// 0xfffffff007f6a050: add x0, x0, #8
adrp x0, L_n51_capture_string_fffffff007215008@PAGE
add x0, x0, L_n51_capture_string_fffffff007215008@PAGEOFF
.globl _n51_wifi_capture_code_fffffff007f6a054
_n51_wifi_capture_code_fffffff007f6a054:
// 0xfffffff007f6a054: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_capture_code_fffffff007f6a058
_n51_wifi_capture_code_fffffff007f6a058:
// 0xfffffff007f6a058: stp xzr, xzr, [sp]
stp xzr, xzr, [sp]
.globl _n51_wifi_capture_code_fffffff007f6a05c
_n51_wifi_capture_code_fffffff007f6a05c:
// 0xfffffff007f6a05c: b #0xfffffff007f6a090
b _n51_wifi_capture_code_fffffff007f6a090
.globl _n51_wifi_capture_code_fffffff007f6a060
_n51_wifi_capture_code_fffffff007f6a060:
// 0xfffffff007f6a060: add x8, sp, #0x18
add x8, sp, #0x18
.globl _n51_wifi_capture_code_fffffff007f6a064
_n51_wifi_capture_code_fffffff007f6a064:
// 0xfffffff007f6a064: add x0, x8, w27, sxtw
add x0, x8, w27, sxtw
.globl _n51_wifi_capture_code_fffffff007f6a068
_n51_wifi_capture_code_fffffff007f6a068:
// 0xfffffff007f6a068: mov w8, #0x50
mov w8, #0x50
.globl _n51_wifi_capture_code_fffffff007f6a06c
_n51_wifi_capture_code_fffffff007f6a06c:
// 0xfffffff007f6a06c: sub x1, x8, w27, sxtw
sub x1, x8, w27, sxtw
.globl _n51_wifi_capture_code_fffffff007f6a070
_n51_wifi_capture_code_fffffff007f6a070:
// 0xfffffff007f6a070: ldr x4, [sp, #0x10]
ldr x4, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f6a074
_n51_wifi_capture_code_fffffff007f6a074:
// 0xfffffff007f6a074: mov w2, #0
mov w2, #0
.globl _n51_wifi_capture_code_fffffff007f6a078
_n51_wifi_capture_code_fffffff007f6a078:
// 0xfffffff007f6a078: mov x3, #0
mov x3, #0
.globl _n51_wifi_capture_code_fffffff007f6a07c
_n51_wifi_capture_code_fffffff007f6a07c:
// 0xfffffff007f6a07c: bl #0xfffffff007f69eb0
bl _n51_wifi_capture_code_fffffff007f69eb0
.globl _n51_wifi_capture_code_fffffff007f6a080
_n51_wifi_capture_code_fffffff007f6a080:
// 0xfffffff007f6a080: add w8, w0, w27
add w8, w0, w27
.globl _n51_wifi_capture_code_fffffff007f6a084
_n51_wifi_capture_code_fffffff007f6a084:
// 0xfffffff007f6a084: sxtw x8, w8
sxtw x8, w8
.globl _n51_wifi_capture_code_fffffff007f6a088
_n51_wifi_capture_code_fffffff007f6a088:
// 0xfffffff007f6a088: add x9, sp, #0x18
add x9, sp, #0x18
.globl _n51_wifi_capture_code_fffffff007f6a08c
_n51_wifi_capture_code_fffffff007f6a08c:
// 0xfffffff007f6a08c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_capture_code_fffffff007f6a090
_n51_wifi_capture_code_fffffff007f6a090:
// 0xfffffff007f6a090: mov x0, x26
mov x0, x26
.globl _n51_wifi_capture_code_fffffff007f6a094
_n51_wifi_capture_code_fffffff007f6a094:
// 0xfffffff007f6a094: mov x1, x25
mov x1, x25
.globl _n51_wifi_capture_code_fffffff007f6a098
_n51_wifi_capture_code_fffffff007f6a098:
// 0xfffffff007f6a098: mov x2, x24
mov x2, x24
.globl _n51_wifi_capture_code_fffffff007f6a09c
_n51_wifi_capture_code_fffffff007f6a09c:
// 0xfffffff007f6a09c: mov x3, x23
mov x3, x23
.globl _n51_wifi_capture_code_fffffff007f6a0a0
_n51_wifi_capture_code_fffffff007f6a0a0:
// 0xfffffff007f6a0a0: mov x4, x22
mov x4, x22
.globl _n51_wifi_capture_code_fffffff007f6a0a4
_n51_wifi_capture_code_fffffff007f6a0a4:
// 0xfffffff007f6a0a4: mov x5, x21
mov x5, x21
.globl _n51_wifi_capture_code_fffffff007f6a0a8
_n51_wifi_capture_code_fffffff007f6a0a8:
// 0xfffffff007f6a0a8: mov x6, x20
mov x6, x20
.globl _n51_wifi_capture_code_fffffff007f6a0ac
_n51_wifi_capture_code_fffffff007f6a0ac:
// 0xfffffff007f6a0ac: mov x7, x19
mov x7, x19
.globl _n51_wifi_capture_code_fffffff007f6a0b0
_n51_wifi_capture_code_fffffff007f6a0b0:
// 0xfffffff007f6a0b0: bl #0xfffffff007f69c34
bl _n51_wifi_capture_code_fffffff007f69c34
.globl _n51_wifi_capture_code_fffffff007f6a0b4
_n51_wifi_capture_code_fffffff007f6a0b4:
// 0xfffffff007f6a0b4: mov sp, x28
mov sp, x28
.globl _n51_wifi_capture_code_fffffff007f6a0b8
_n51_wifi_capture_code_fffffff007f6a0b8:
// 0xfffffff007f6a0b8: ldur x8, [x29, #-0x58]
ldur x8, [x29, #-0x58]
.globl _n51_wifi_capture_code_fffffff007f6a0bc
_n51_wifi_capture_code_fffffff007f6a0bc:
// 0xfffffff007f6a0bc: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_capture_code_fffffff007f6a0c0
_n51_wifi_capture_code_fffffff007f6a0c0:
// 0xfffffff007f6a0c0: nop 
nop 
.globl _n51_wifi_capture_code_fffffff007f6a0c4
_n51_wifi_capture_code_fffffff007f6a0c4:
// 0xfffffff007f6a0c4: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_capture_code_fffffff007f6a0c8
_n51_wifi_capture_code_fffffff007f6a0c8:
// 0xfffffff007f6a0c8: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_capture_code_fffffff007f6a0cc
_n51_wifi_capture_code_fffffff007f6a0cc:
// 0xfffffff007f6a0cc: b.ne #0xfffffff007f6a0f0
b.ne _n51_wifi_capture_code_fffffff007f6a0f0
.globl _n51_wifi_capture_code_fffffff007f6a0d0
_n51_wifi_capture_code_fffffff007f6a0d0:
// 0xfffffff007f6a0d0: ldp x29, x30, [sp, #0xc0]
ldp x29, x30, [sp, #0xc0]
.globl _n51_wifi_capture_code_fffffff007f6a0d4
_n51_wifi_capture_code_fffffff007f6a0d4:
// 0xfffffff007f6a0d4: ldp x20, x19, [sp, #0xb0]
ldp x20, x19, [sp, #0xb0]
.globl _n51_wifi_capture_code_fffffff007f6a0d8
_n51_wifi_capture_code_fffffff007f6a0d8:
// 0xfffffff007f6a0d8: ldp x22, x21, [sp, #0xa0]
ldp x22, x21, [sp, #0xa0]
.globl _n51_wifi_capture_code_fffffff007f6a0dc
_n51_wifi_capture_code_fffffff007f6a0dc:
// 0xfffffff007f6a0dc: ldp x24, x23, [sp, #0x90]
ldp x24, x23, [sp, #0x90]
.globl _n51_wifi_capture_code_fffffff007f6a0e0
_n51_wifi_capture_code_fffffff007f6a0e0:
// 0xfffffff007f6a0e0: ldp x26, x25, [sp, #0x80]
ldp x26, x25, [sp, #0x80]
.globl _n51_wifi_capture_code_fffffff007f6a0e4
_n51_wifi_capture_code_fffffff007f6a0e4:
// 0xfffffff007f6a0e4: ldp x28, x27, [sp, #0x70]
ldp x28, x27, [sp, #0x70]
.globl _n51_wifi_capture_code_fffffff007f6a0e8
_n51_wifi_capture_code_fffffff007f6a0e8:
// 0xfffffff007f6a0e8: add sp, sp, #0xd0
add sp, sp, #0xd0
.globl _n51_wifi_capture_code_fffffff007f6a0ec
_n51_wifi_capture_code_fffffff007f6a0ec:
// 0xfffffff007f6a0ec: ret 
ret 
.globl _n51_wifi_capture_code_fffffff007f6a0f0
_n51_wifi_capture_code_fffffff007f6a0f0:
// 0xfffffff007f6a0f0: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_capture_code_fffffff007f6a0f4
_n51_wifi_capture_code_fffffff007f6a0f4:
// 0xfffffff007f6a0f4: sub sp, sp, #0x20
sub sp, sp, #0x20
.globl _n51_wifi_capture_code_fffffff007f6a0f8
_n51_wifi_capture_code_fffffff007f6a0f8:
// 0xfffffff007f6a0f8: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f6a0fc
_n51_wifi_capture_code_fffffff007f6a0fc:
// 0xfffffff007f6a0fc: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_capture_code_fffffff007f6a100
_n51_wifi_capture_code_fffffff007f6a100:
// 0xfffffff007f6a100: mov x7, x6
mov x7, x6
.globl _n51_wifi_capture_code_fffffff007f6a104
_n51_wifi_capture_code_fffffff007f6a104:
// 0xfffffff007f6a104: mov x6, x5
mov x6, x5
.globl _n51_wifi_capture_code_fffffff007f6a108
_n51_wifi_capture_code_fffffff007f6a108:
// 0xfffffff007f6a108: mov x5, x4
mov x5, x4
.globl _n51_wifi_capture_code_fffffff007f6a10c
_n51_wifi_capture_code_fffffff007f6a10c:
// 0xfffffff007f6a10c: mov x4, x3
mov x4, x3
.globl _n51_wifi_capture_code_fffffff007f6a110
_n51_wifi_capture_code_fffffff007f6a110:
// 0xfffffff007f6a110: mov x3, x2
mov x3, x2
.globl _n51_wifi_capture_code_fffffff007f6a114
_n51_wifi_capture_code_fffffff007f6a114:
// 0xfffffff007f6a114: mov x2, x1
mov x2, x1
.globl _n51_wifi_capture_code_fffffff007f6a118
_n51_wifi_capture_code_fffffff007f6a118:
// 0xfffffff007f6a118: stp xzr, xzr, [sp]
stp xzr, xzr, [sp]
.globl _n51_wifi_capture_code_fffffff007f6a11c
_n51_wifi_capture_code_fffffff007f6a11c:
// 0xfffffff007f6a11c: mov x1, #-1
mov x1, #-1
.globl _n51_wifi_capture_code_fffffff007f6a120
_n51_wifi_capture_code_fffffff007f6a120:
// 0xfffffff007f6a120: bl #0xfffffff007f6a130
bl _n51_wifi_capture_code_fffffff007f6a130
.globl _n51_wifi_capture_code_fffffff007f6a124
_n51_wifi_capture_code_fffffff007f6a124:
// 0xfffffff007f6a124: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f6a128
_n51_wifi_capture_code_fffffff007f6a128:
// 0xfffffff007f6a128: add sp, sp, #0x20
add sp, sp, #0x20
.globl _n51_wifi_capture_code_fffffff007f6a12c
_n51_wifi_capture_code_fffffff007f6a12c:
// 0xfffffff007f6a12c: ret 
ret 
.globl _n51_wifi_capture_code_fffffff007f6a130
_n51_wifi_capture_code_fffffff007f6a130:
// 0xfffffff007f6a130: sub sp, sp, #0x90
sub sp, sp, #0x90
.globl _n51_wifi_capture_code_fffffff007f6a134
_n51_wifi_capture_code_fffffff007f6a134:
// 0xfffffff007f6a134: stp x28, x27, [sp, #0x30]
stp x28, x27, [sp, #0x30]
.globl _n51_wifi_capture_code_fffffff007f6a138
_n51_wifi_capture_code_fffffff007f6a138:
// 0xfffffff007f6a138: stp x26, x25, [sp, #0x40]
stp x26, x25, [sp, #0x40]
.globl _n51_wifi_capture_code_fffffff007f6a13c
_n51_wifi_capture_code_fffffff007f6a13c:
// 0xfffffff007f6a13c: stp x24, x23, [sp, #0x50]
stp x24, x23, [sp, #0x50]
.globl _n51_wifi_capture_code_fffffff007f6a140
_n51_wifi_capture_code_fffffff007f6a140:
// 0xfffffff007f6a140: stp x22, x21, [sp, #0x60]
stp x22, x21, [sp, #0x60]
.globl _n51_wifi_capture_code_fffffff007f6a144
_n51_wifi_capture_code_fffffff007f6a144:
// 0xfffffff007f6a144: stp x20, x19, [sp, #0x70]
stp x20, x19, [sp, #0x70]
.globl _n51_wifi_capture_code_fffffff007f6a148
_n51_wifi_capture_code_fffffff007f6a148:
// 0xfffffff007f6a148: stp x29, x30, [sp, #0x80]
stp x29, x30, [sp, #0x80]
.globl _n51_wifi_capture_code_fffffff007f6a14c
_n51_wifi_capture_code_fffffff007f6a14c:
// 0xfffffff007f6a14c: add x29, sp, #0x80
add x29, sp, #0x80
.globl _n51_wifi_capture_code_fffffff007f6a150
_n51_wifi_capture_code_fffffff007f6a150:
// 0xfffffff007f6a150: mov x21, x7
mov x21, x7
.globl _n51_wifi_capture_code_fffffff007f6a154
_n51_wifi_capture_code_fffffff007f6a154:
// 0xfffffff007f6a154: mov x26, x6
mov x26, x6
.globl _n51_wifi_capture_code_fffffff007f6a158
_n51_wifi_capture_code_fffffff007f6a158:
// 0xfffffff007f6a158: mov x23, x5
mov x23, x5
.globl _n51_wifi_capture_code_fffffff007f6a15c
_n51_wifi_capture_code_fffffff007f6a15c:
// 0xfffffff007f6a15c: mov x24, x4
mov x24, x4
.globl _n51_wifi_capture_code_fffffff007f6a160
_n51_wifi_capture_code_fffffff007f6a160:
// 0xfffffff007f6a160: mov x27, x3
mov x27, x3
.globl _n51_wifi_capture_code_fffffff007f6a164
_n51_wifi_capture_code_fffffff007f6a164:
// 0xfffffff007f6a164: mov x28, x2
mov x28, x2
.globl _n51_wifi_capture_code_fffffff007f6a168
_n51_wifi_capture_code_fffffff007f6a168:
// 0xfffffff007f6a168: mov x19, x0
mov x19, x0
.globl _n51_wifi_capture_code_fffffff007f6a16c
_n51_wifi_capture_code_fffffff007f6a16c:
// 0xfffffff007f6a16c: ldp x25, x20, [x29, #0x10]
ldp x25, x20, [x29, #0x10]
.globl _n51_wifi_capture_code_fffffff007f6a170
_n51_wifi_capture_code_fffffff007f6a170:
// 0xfffffff007f6a170: cmn x1, #1
cmn x1, #1
.globl _n51_wifi_capture_code_fffffff007f6a174
_n51_wifi_capture_code_fffffff007f6a174:
// 0xfffffff007f6a174: b.eq #0xfffffff007f6a188
b.eq _n51_wifi_capture_code_fffffff007f6a188
.globl _n51_wifi_capture_code_fffffff007f6a178
_n51_wifi_capture_code_fffffff007f6a178:
// 0xfffffff007f6a178: ldr x8, [x19, #0x138]
ldr x8, [x19, #0x138]
.globl _n51_wifi_capture_code_fffffff007f6a17c
_n51_wifi_capture_code_fffffff007f6a17c:
// 0xfffffff007f6a17c: ldr x8, [x8, #0x10]
ldr x8, [x8, #0x10]
.globl _n51_wifi_capture_code_fffffff007f6a180
_n51_wifi_capture_code_fffffff007f6a180:
// 0xfffffff007f6a180: tst x8, x1
tst x8, x1
.globl _n51_wifi_capture_code_fffffff007f6a184
_n51_wifi_capture_code_fffffff007f6a184:
// 0xfffffff007f6a184: b.eq #0xfffffff007f6a204
b.eq _n51_wifi_capture_code_fffffff007f6a204
.globl _n51_wifi_capture_code_fffffff007f6a188
_n51_wifi_capture_code_fffffff007f6a188:
// 0xfffffff007f6a188: cbnz x26, #0xfffffff007f6a190
cbnz x26, _n51_wifi_capture_code_fffffff007f6a190
.globl _n51_wifi_capture_code_fffffff007f6a18c
_n51_wifi_capture_code_fffffff007f6a18c:
// 0xfffffff007f6a18c: cbnz x21, #0xfffffff007f6a360
cbnz x21, _n51_wifi_capture_code_fffffff007f6a360
.globl _n51_wifi_capture_code_fffffff007f6a190
_n51_wifi_capture_code_fffffff007f6a190:
// 0xfffffff007f6a190: cmp x25, #0
cmp x25, #0
.globl _n51_wifi_capture_code_fffffff007f6a194
_n51_wifi_capture_code_fffffff007f6a194:
// 0xfffffff007f6a194: cset w8, eq
cset w8, eq
.globl _n51_wifi_capture_code_fffffff007f6a198
_n51_wifi_capture_code_fffffff007f6a198:
// 0xfffffff007f6a198: cmp x20, #0
cmp x20, #0
.globl _n51_wifi_capture_code_fffffff007f6a19c
_n51_wifi_capture_code_fffffff007f6a19c:
// 0xfffffff007f6a19c: cset w9, ne
cset w9, ne
.globl _n51_wifi_capture_code_fffffff007f6a1a0
_n51_wifi_capture_code_fffffff007f6a1a0:
// 0xfffffff007f6a1a0: add x10, x24, x27
add x10, x24, x27
.globl _n51_wifi_capture_code_fffffff007f6a1a4
_n51_wifi_capture_code_fffffff007f6a1a4:
// 0xfffffff007f6a1a4: cmp x10, x23
cmp x10, x23
.globl _n51_wifi_capture_code_fffffff007f6a1a8
_n51_wifi_capture_code_fffffff007f6a1a8:
// 0xfffffff007f6a1a8: b.hi #0xfffffff007f6a360
b.hi _n51_wifi_capture_code_fffffff007f6a360
.globl _n51_wifi_capture_code_fffffff007f6a1ac
_n51_wifi_capture_code_fffffff007f6a1ac:
// 0xfffffff007f6a1ac: and w8, w8, w9
and w8, w8, w9
.globl _n51_wifi_capture_code_fffffff007f6a1b0
_n51_wifi_capture_code_fffffff007f6a1b0:
// 0xfffffff007f6a1b0: tbnz w8, #0, #0xfffffff007f6a360
tbnz w8, #0, _n51_wifi_capture_code_fffffff007f6a360
.globl _n51_wifi_capture_code_fffffff007f6a1b4
_n51_wifi_capture_code_fffffff007f6a1b4:
// 0xfffffff007f6a1b4: add x8, x21, x24
add x8, x21, x24
.globl _n51_wifi_capture_code_fffffff007f6a1b8
_n51_wifi_capture_code_fffffff007f6a1b8:
// 0xfffffff007f6a1b8: neg w9, w8
neg w9, w8
.globl _n51_wifi_capture_code_fffffff007f6a1bc
_n51_wifi_capture_code_fffffff007f6a1bc:
// 0xfffffff007f6a1bc: and x9, x9, #3
and x9, x9, #3
.globl _n51_wifi_capture_code_fffffff007f6a1c0
_n51_wifi_capture_code_fffffff007f6a1c0:
// 0xfffffff007f6a1c0: str x9, [sp, #0x20]
str x9, [sp, #0x20]
.globl _n51_wifi_capture_code_fffffff007f6a1c4
_n51_wifi_capture_code_fffffff007f6a1c4:
// 0xfffffff007f6a1c4: add x8, x9, x8
add x8, x9, x8
.globl _n51_wifi_capture_code_fffffff007f6a1c8
_n51_wifi_capture_code_fffffff007f6a1c8:
// 0xfffffff007f6a1c8: add x22, x8, x20
add x22, x8, x20
.globl _n51_wifi_capture_code_fffffff007f6a1cc
_n51_wifi_capture_code_fffffff007f6a1cc:
// 0xfffffff007f6a1cc: cmp x22, #0x19, lsl #12
cmp x22, #0x19, lsl #12
.globl _n51_wifi_capture_code_fffffff007f6a1d0
_n51_wifi_capture_code_fffffff007f6a1d0:
// 0xfffffff007f6a1d0: b.ls #0xfffffff007f6a23c
b.ls _n51_wifi_capture_code_fffffff007f6a23c
.globl _n51_wifi_capture_code_fffffff007f6a1d4
_n51_wifi_capture_code_fffffff007f6a1d4:
// 0xfffffff007f6a1d4: mov w8, #0x9000
mov w8, #0x9000
.globl _n51_wifi_capture_code_fffffff007f6a1d8
_n51_wifi_capture_code_fffffff007f6a1d8:
// 0xfffffff007f6a1d8: movk w8, #1, lsl #16
movk w8, #1, lsl #16
.globl _n51_wifi_capture_code_fffffff007f6a1dc
_n51_wifi_capture_code_fffffff007f6a1dc:
// 0xfffffff007f6a1dc: stp x22, x8, [sp]
stp x22, x8, [sp]
.globl _n51_wifi_capture_code_fffffff007f6a1e0
_n51_wifi_capture_code_fffffff007f6a1e0:
// 0xfffffff007f6a1e0: adrp x0, #0xfffffff007215000
nop
.globl _n51_wifi_capture_code_fffffff007f6a1e4
_n51_wifi_capture_code_fffffff007f6a1e4:
// 0xfffffff007f6a1e4: add x0, x0, #0xec
adrp x0, L_n51_capture_string_fffffff0072150ec@PAGE
add x0, x0, L_n51_capture_string_fffffff0072150ec@PAGEOFF
.globl _n51_wifi_capture_code_fffffff007f6a1e8
_n51_wifi_capture_code_fffffff007f6a1e8:
// 0xfffffff007f6a1e8: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_capture_code_fffffff007f6a1ec
_n51_wifi_capture_code_fffffff007f6a1ec:
// 0xfffffff007f6a1ec: ldr x8, [x19, #0xe0]
ldr x8, [x19, #0xe0]
.globl _n51_wifi_capture_code_fffffff007f6a1f0
_n51_wifi_capture_code_fffffff007f6a1f0:
// 0xfffffff007f6a1f0: ldr x0, [x8, #0x88]
ldr x0, [x8, #0x88]
.globl _n51_wifi_capture_code_fffffff007f6a1f4
_n51_wifi_capture_code_fffffff007f6a1f4:
// 0xfffffff007f6a1f4: mov x1, #0x4442
mov x1, #0x4442
.globl _n51_wifi_capture_code_fffffff007f6a1f8
_n51_wifi_capture_code_fffffff007f6a1f8:
// 0xfffffff007f6a1f8: movk x1, #0x4c4d, lsl #16
movk x1, #0x4c4d, lsl #16
.globl _n51_wifi_capture_code_fffffff007f6a1fc
_n51_wifi_capture_code_fffffff007f6a1fc:
// 0xfffffff007f6a1fc: movk x1, #0x5020, lsl #32
movk x1, #0x5020, lsl #32
.globl _n51_wifi_capture_code_fffffff007f6a200
_n51_wifi_capture_code_fffffff007f6a200:
// 0xfffffff007f6a200: b #0xfffffff007f6a214
b _n51_wifi_capture_code_fffffff007f6a214
.globl _n51_wifi_capture_code_fffffff007f6a204
_n51_wifi_capture_code_fffffff007f6a204:
// 0xfffffff007f6a204: ldr x0, [x19, #0x88]
ldr x0, [x19, #0x88]
.globl _n51_wifi_capture_code_fffffff007f6a208
_n51_wifi_capture_code_fffffff007f6a208:
// 0xfffffff007f6a208: mov x1, #0x4343
mov x1, #0x4343
.globl _n51_wifi_capture_code_fffffff007f6a20c
_n51_wifi_capture_code_fffffff007f6a20c:
// 0xfffffff007f6a20c: movk x1, #0x4c44, lsl #16
movk x1, #0x4c44, lsl #16
.globl _n51_wifi_capture_code_fffffff007f6a210
_n51_wifi_capture_code_fffffff007f6a210:
// 0xfffffff007f6a210: movk x1, #0x5320, lsl #32
movk x1, #0x5320, lsl #32
.globl _n51_wifi_capture_code_fffffff007f6a214
_n51_wifi_capture_code_fffffff007f6a214:
// 0xfffffff007f6a214: movk x1, #0x4343, lsl #48
movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_code_fffffff007f6a218
_n51_wifi_capture_code_fffffff007f6a218:
// 0xfffffff007f6a218: mov w2, #1
mov w2, #1
.globl _n51_wifi_capture_code_fffffff007f6a21c
_n51_wifi_capture_code_fffffff007f6a21c:
// 0xfffffff007f6a21c: ldp x29, x30, [sp, #0x80]
ldp x29, x30, [sp, #0x80]
.globl _n51_wifi_capture_code_fffffff007f6a220
_n51_wifi_capture_code_fffffff007f6a220:
// 0xfffffff007f6a220: ldp x20, x19, [sp, #0x70]
ldp x20, x19, [sp, #0x70]
.globl _n51_wifi_capture_code_fffffff007f6a224
_n51_wifi_capture_code_fffffff007f6a224:
// 0xfffffff007f6a224: ldp x22, x21, [sp, #0x60]
ldp x22, x21, [sp, #0x60]
.globl _n51_wifi_capture_code_fffffff007f6a228
_n51_wifi_capture_code_fffffff007f6a228:
// 0xfffffff007f6a228: ldp x24, x23, [sp, #0x50]
ldp x24, x23, [sp, #0x50]
.globl _n51_wifi_capture_code_fffffff007f6a22c
_n51_wifi_capture_code_fffffff007f6a22c:
// 0xfffffff007f6a22c: ldp x26, x25, [sp, #0x40]
ldp x26, x25, [sp, #0x40]
.globl _n51_wifi_capture_code_fffffff007f6a230
_n51_wifi_capture_code_fffffff007f6a230:
// 0xfffffff007f6a230: ldp x28, x27, [sp, #0x30]
ldp x28, x27, [sp, #0x30]
.globl _n51_wifi_capture_code_fffffff007f6a234
_n51_wifi_capture_code_fffffff007f6a234:
// 0xfffffff007f6a234: add sp, sp, #0x90
add sp, sp, #0x90
.globl _n51_wifi_capture_code_fffffff007f6a238
_n51_wifi_capture_code_fffffff007f6a238:
// 0xfffffff007f6a238: b #0xfffffff007cba5f8
b __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_code_fffffff007f6a23c
_n51_wifi_capture_code_fffffff007f6a23c:
// 0xfffffff007f6a23c: str x8, [sp, #0x18]
str x8, [sp, #0x18]
.globl _n51_wifi_capture_code_fffffff007f6a240
_n51_wifi_capture_code_fffffff007f6a240:
// 0xfffffff007f6a240: str xzr, [sp, #0x28]
str xzr, [sp, #0x28]
.globl _n51_wifi_capture_code_fffffff007f6a244
_n51_wifi_capture_code_fffffff007f6a244:
// 0xfffffff007f6a244: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_code_fffffff007f6a248
_n51_wifi_capture_code_fffffff007f6a248:
// 0xfffffff007f6a248: mov w3, #1
mov w3, #1
.globl _n51_wifi_capture_code_fffffff007f6a24c
_n51_wifi_capture_code_fffffff007f6a24c:
// 0xfffffff007f6a24c: add x2, sp, #0x28
add x2, sp, #0x28
.globl _n51_wifi_capture_code_fffffff007f6a250
_n51_wifi_capture_code_fffffff007f6a250:
// 0xfffffff007f6a250: mov x1, x22
mov x1, x22
.globl _n51_wifi_capture_code_fffffff007f6a254
_n51_wifi_capture_code_fffffff007f6a254:
// 0xfffffff007f6a254: bl #0xfffffff007f677d8
bl _n51_wifi_capture_native_fffffff005f535d0
.globl _n51_wifi_capture_code_fffffff007f6a258
_n51_wifi_capture_code_fffffff007f6a258:
// 0xfffffff007f6a258: ldr x8, [sp, #0x28]
ldr x8, [sp, #0x28]
.globl _n51_wifi_capture_code_fffffff007f6a25c
_n51_wifi_capture_code_fffffff007f6a25c:
// 0xfffffff007f6a25c: mov w9, #0x2bc
mov w9, #0x2bc
.globl _n51_wifi_capture_code_fffffff007f6a260
_n51_wifi_capture_code_fffffff007f6a260:
// 0xfffffff007f6a260: movk w9, #0xe000, lsl #16
movk w9, #0xe000, lsl #16
.globl _n51_wifi_capture_code_fffffff007f6a264
_n51_wifi_capture_code_fffffff007f6a264:
// 0xfffffff007f6a264: cmp x8, x22
cmp x8, x22
.globl _n51_wifi_capture_code_fffffff007f6a268
_n51_wifi_capture_code_fffffff007f6a268:
// 0xfffffff007f6a268: b.lo #0xfffffff007f6a38c
b.lo _n51_wifi_capture_code_fffffff007f6a38c
.globl _n51_wifi_capture_code_fffffff007f6a26c
_n51_wifi_capture_code_fffffff007f6a26c:
// 0xfffffff007f6a26c: mov x22, x0
mov x22, x0
.globl _n51_wifi_capture_code_fffffff007f6a270
_n51_wifi_capture_code_fffffff007f6a270:
// 0xfffffff007f6a270: cbz x0, #0xfffffff007f6a320
cbz x0, _n51_wifi_capture_code_fffffff007f6a320
.globl _n51_wifi_capture_code_fffffff007f6a274
_n51_wifi_capture_code_fffffff007f6a274:
// 0xfffffff007f6a274: cbz x26, #0xfffffff007f6a288
cbz x26, _n51_wifi_capture_code_fffffff007f6a288
.globl _n51_wifi_capture_code_fffffff007f6a278
_n51_wifi_capture_code_fffffff007f6a278:
// 0xfffffff007f6a278: mov x0, x22
mov x0, x22
.globl _n51_wifi_capture_code_fffffff007f6a27c
_n51_wifi_capture_code_fffffff007f6a27c:
// 0xfffffff007f6a27c: mov x1, x26
mov x1, x26
.globl _n51_wifi_capture_code_fffffff007f6a280
_n51_wifi_capture_code_fffffff007f6a280:
// 0xfffffff007f6a280: mov x2, x21
mov x2, x21
.globl _n51_wifi_capture_code_fffffff007f6a284
_n51_wifi_capture_code_fffffff007f6a284:
// 0xfffffff007f6a284: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_capture_code_fffffff007f6a288
_n51_wifi_capture_code_fffffff007f6a288:
// 0xfffffff007f6a288: cbz x28, #0xfffffff007f6a29c
cbz x28, _n51_wifi_capture_code_fffffff007f6a29c
.globl _n51_wifi_capture_code_fffffff007f6a28c
_n51_wifi_capture_code_fffffff007f6a28c:
// 0xfffffff007f6a28c: add x0, x22, x21
add x0, x22, x21
.globl _n51_wifi_capture_code_fffffff007f6a290
_n51_wifi_capture_code_fffffff007f6a290:
// 0xfffffff007f6a290: add x1, x28, x27
add x1, x28, x27
.globl _n51_wifi_capture_code_fffffff007f6a294
_n51_wifi_capture_code_fffffff007f6a294:
// 0xfffffff007f6a294: mov x2, x24
mov x2, x24
.globl _n51_wifi_capture_code_fffffff007f6a298
_n51_wifi_capture_code_fffffff007f6a298:
// 0xfffffff007f6a298: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_capture_code_fffffff007f6a29c
_n51_wifi_capture_code_fffffff007f6a29c:
// 0xfffffff007f6a29c: ldr x26, [sp, #0x20]
ldr x26, [sp, #0x20]
.globl _n51_wifi_capture_code_fffffff007f6a2a0
_n51_wifi_capture_code_fffffff007f6a2a0:
// 0xfffffff007f6a2a0: cbz x26, #0xfffffff007f6a2b8
cbz x26, _n51_wifi_capture_code_fffffff007f6a2b8
.globl _n51_wifi_capture_code_fffffff007f6a2a4
_n51_wifi_capture_code_fffffff007f6a2a4:
// 0xfffffff007f6a2a4: add x8, x22, x21
add x8, x22, x21
.globl _n51_wifi_capture_code_fffffff007f6a2a8
_n51_wifi_capture_code_fffffff007f6a2a8:
// 0xfffffff007f6a2a8: add x0, x8, x24
add x0, x8, x24
.globl _n51_wifi_capture_code_fffffff007f6a2ac
_n51_wifi_capture_code_fffffff007f6a2ac:
// 0xfffffff007f6a2ac: mov w1, #0
mov w1, #0
.globl _n51_wifi_capture_code_fffffff007f6a2b0
_n51_wifi_capture_code_fffffff007f6a2b0:
// 0xfffffff007f6a2b0: mov x2, x26
mov x2, x26
.globl _n51_wifi_capture_code_fffffff007f6a2b4
_n51_wifi_capture_code_fffffff007f6a2b4:
// 0xfffffff007f6a2b4: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_capture_code_fffffff007f6a2b8
_n51_wifi_capture_code_fffffff007f6a2b8:
// 0xfffffff007f6a2b8: cbz x25, #0xfffffff007f6a2d4
cbz x25, _n51_wifi_capture_code_fffffff007f6a2d4
.globl _n51_wifi_capture_code_fffffff007f6a2bc
_n51_wifi_capture_code_fffffff007f6a2bc:
// 0xfffffff007f6a2bc: add x8, x22, x21
add x8, x22, x21
.globl _n51_wifi_capture_code_fffffff007f6a2c0
_n51_wifi_capture_code_fffffff007f6a2c0:
// 0xfffffff007f6a2c0: add x8, x8, x24
add x8, x8, x24
.globl _n51_wifi_capture_code_fffffff007f6a2c4
_n51_wifi_capture_code_fffffff007f6a2c4:
// 0xfffffff007f6a2c4: add x0, x8, x26
add x0, x8, x26
.globl _n51_wifi_capture_code_fffffff007f6a2c8
_n51_wifi_capture_code_fffffff007f6a2c8:
// 0xfffffff007f6a2c8: mov x1, x25
mov x1, x25
.globl _n51_wifi_capture_code_fffffff007f6a2cc
_n51_wifi_capture_code_fffffff007f6a2cc:
// 0xfffffff007f6a2cc: mov x2, x20
mov x2, x20
.globl _n51_wifi_capture_code_fffffff007f6a2d0
_n51_wifi_capture_code_fffffff007f6a2d0:
// 0xfffffff007f6a2d0: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_capture_code_fffffff007f6a2d4
_n51_wifi_capture_code_fffffff007f6a2d4:
// 0xfffffff007f6a2d4: add x4, x21, x23
add x4, x21, x23
.globl _n51_wifi_capture_code_fffffff007f6a2d8
_n51_wifi_capture_code_fffffff007f6a2d8:
// 0xfffffff007f6a2d8: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_code_fffffff007f6a2dc
_n51_wifi_capture_code_fffffff007f6a2dc:
// 0xfffffff007f6a2dc: ldrb w1, [x19, #0x90]
ldrb w1, [x19, #0x90]
.globl _n51_wifi_capture_code_fffffff007f6a2e0
_n51_wifi_capture_code_fffffff007f6a2e0:
// 0xfffffff007f6a2e0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_capture_code_fffffff007f6a2e4
_n51_wifi_capture_code_fffffff007f6a2e4:
// 0xfffffff007f6a2e4: ldr x8, [x8, #0x5a8]
ldr x8, [x8, #1456]
.globl _n51_wifi_capture_code_fffffff007f6a2e8
_n51_wifi_capture_code_fffffff007f6a2e8:
// 0xfffffff007f6a2e8: mov x2, x22
mov x2, x22
.globl _n51_wifi_capture_code_fffffff007f6a2ec
_n51_wifi_capture_code_fffffff007f6a2ec:
// 0xfffffff007f6a2ec: ldr x3, [sp, #0x18]
ldr x3, [sp, #0x18]
.globl _n51_wifi_capture_code_fffffff007f6a2f0
_n51_wifi_capture_code_fffffff007f6a2f0:
// 0xfffffff007f6a2f0: mov x5, x20
mov x5, x20
.globl _n51_wifi_capture_code_fffffff007f6a2f4
_n51_wifi_capture_code_fffffff007f6a2f4:
// 0xfffffff007f6a2f4: blr x8
blr x8
.globl _n51_wifi_capture_code_fffffff007f6a2f8
_n51_wifi_capture_code_fffffff007f6a2f8:
// 0xfffffff007f6a2f8: mov x20, x0
mov x20, x0
.globl _n51_wifi_capture_code_fffffff007f6a2fc
_n51_wifi_capture_code_fffffff007f6a2fc:
// 0xfffffff007f6a2fc: ldr x0, [x19, #0x88]
ldr x0, [x19, #0x88]
.globl _n51_wifi_capture_code_fffffff007f6a300
_n51_wifi_capture_code_fffffff007f6a300:
// 0xfffffff007f6a300: mov x1, #0x2020
mov x1, #0x2020
.globl _n51_wifi_capture_code_fffffff007f6a304
_n51_wifi_capture_code_fffffff007f6a304:
// 0xfffffff007f6a304: movk x1, #0x4c20, lsl #16
movk x1, #0x4c20, lsl #16
.globl _n51_wifi_capture_code_fffffff007f6a308
_n51_wifi_capture_code_fffffff007f6a308:
// 0xfffffff007f6a308: movk x1, #0x5320, lsl #32
movk x1, #0x5320, lsl #32
.globl _n51_wifi_capture_code_fffffff007f6a30c
_n51_wifi_capture_code_fffffff007f6a30c:
// 0xfffffff007f6a30c: movk x1, #0x4343, lsl #48
movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_code_fffffff007f6a310
_n51_wifi_capture_code_fffffff007f6a310:
// 0xfffffff007f6a310: mov w2, #1
mov w2, #1
.globl _n51_wifi_capture_code_fffffff007f6a314
_n51_wifi_capture_code_fffffff007f6a314:
// 0xfffffff007f6a314: bl #0xfffffff007cba5f8
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_code_fffffff007f6a318
_n51_wifi_capture_code_fffffff007f6a318:
// 0xfffffff007f6a318: mov x9, x20
mov x9, x20
.globl _n51_wifi_capture_code_fffffff007f6a31c
_n51_wifi_capture_code_fffffff007f6a31c:
// 0xfffffff007f6a31c: cbz w20, #0xfffffff007f6a380
cbz w20, _n51_wifi_capture_code_fffffff007f6a380
.globl _n51_wifi_capture_code_fffffff007f6a320
_n51_wifi_capture_code_fffffff007f6a320:
// 0xfffffff007f6a320: ldr x20, [x19, #0xe0]
ldr x20, [x19, #0xe0]
.globl _n51_wifi_capture_code_fffffff007f6a324
_n51_wifi_capture_code_fffffff007f6a324:
// 0xfffffff007f6a324: add x0, x20, #0x150
add x0, x20, #0x150
.globl _n51_wifi_capture_code_fffffff007f6a328
_n51_wifi_capture_code_fffffff007f6a328:
// 0xfffffff007f6a328: mov x21, x9
mov x21, x9
.globl _n51_wifi_capture_code_fffffff007f6a32c
_n51_wifi_capture_code_fffffff007f6a32c:
// 0xfffffff007f6a32c: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_capture_code_fffffff007f6a330
_n51_wifi_capture_code_fffffff007f6a330:
// 0xfffffff007f6a330: ldr x0, [x20, #0x88]
ldr x0, [x20, #0x88]
.globl _n51_wifi_capture_code_fffffff007f6a334
_n51_wifi_capture_code_fffffff007f6a334:
// 0xfffffff007f6a334: mov x1, #0x4442
mov x1, #0x4442
.globl _n51_wifi_capture_code_fffffff007f6a338
_n51_wifi_capture_code_fffffff007f6a338:
// 0xfffffff007f6a338: movk x1, #0x4c4d, lsl #16
movk x1, #0x4c4d, lsl #16
.globl _n51_wifi_capture_code_fffffff007f6a33c
_n51_wifi_capture_code_fffffff007f6a33c:
// 0xfffffff007f6a33c: movk x1, #0x5020, lsl #32
movk x1, #0x5020, lsl #32
.globl _n51_wifi_capture_code_fffffff007f6a340
_n51_wifi_capture_code_fffffff007f6a340:
// 0xfffffff007f6a340: movk x1, #0x4343, lsl #48
movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_code_fffffff007f6a344
_n51_wifi_capture_code_fffffff007f6a344:
// 0xfffffff007f6a344: mov w2, #1
mov w2, #1
.globl _n51_wifi_capture_code_fffffff007f6a348
_n51_wifi_capture_code_fffffff007f6a348:
// 0xfffffff007f6a348: bl #0xfffffff007cba5f8
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_code_fffffff007f6a34c
_n51_wifi_capture_code_fffffff007f6a34c:
// 0xfffffff007f6a34c: mov x2, x21
mov x2, x21
.globl _n51_wifi_capture_code_fffffff007f6a350
_n51_wifi_capture_code_fffffff007f6a350:
// 0xfffffff007f6a350: cbz x22, #0xfffffff007f6a360
cbz x22, _n51_wifi_capture_code_fffffff007f6a360
.globl _n51_wifi_capture_code_fffffff007f6a354
_n51_wifi_capture_code_fffffff007f6a354:
// 0xfffffff007f6a354: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_code_fffffff007f6a358
_n51_wifi_capture_code_fffffff007f6a358:
// 0xfffffff007f6a358: mov x1, x22
mov x1, x22
.globl _n51_wifi_capture_code_fffffff007f6a35c
_n51_wifi_capture_code_fffffff007f6a35c:
// 0xfffffff007f6a35c: bl #0xfffffff007f67a88
bl _n51_wifi_capture_native_fffffff005f538c0
.globl _n51_wifi_capture_code_fffffff007f6a360
_n51_wifi_capture_code_fffffff007f6a360:
// 0xfffffff007f6a360: ldp x29, x30, [sp, #0x80]
ldp x29, x30, [sp, #0x80]
.globl _n51_wifi_capture_code_fffffff007f6a364
_n51_wifi_capture_code_fffffff007f6a364:
// 0xfffffff007f6a364: ldp x20, x19, [sp, #0x70]
ldp x20, x19, [sp, #0x70]
.globl _n51_wifi_capture_code_fffffff007f6a368
_n51_wifi_capture_code_fffffff007f6a368:
// 0xfffffff007f6a368: ldp x22, x21, [sp, #0x60]
ldp x22, x21, [sp, #0x60]
.globl _n51_wifi_capture_code_fffffff007f6a36c
_n51_wifi_capture_code_fffffff007f6a36c:
// 0xfffffff007f6a36c: ldp x24, x23, [sp, #0x50]
ldp x24, x23, [sp, #0x50]
.globl _n51_wifi_capture_code_fffffff007f6a370
_n51_wifi_capture_code_fffffff007f6a370:
// 0xfffffff007f6a370: ldp x26, x25, [sp, #0x40]
ldp x26, x25, [sp, #0x40]
.globl _n51_wifi_capture_code_fffffff007f6a374
_n51_wifi_capture_code_fffffff007f6a374:
// 0xfffffff007f6a374: ldp x28, x27, [sp, #0x30]
ldp x28, x27, [sp, #0x30]
.globl _n51_wifi_capture_code_fffffff007f6a378
_n51_wifi_capture_code_fffffff007f6a378:
// 0xfffffff007f6a378: add sp, sp, #0x90
add sp, sp, #0x90
.globl _n51_wifi_capture_code_fffffff007f6a37c
_n51_wifi_capture_code_fffffff007f6a37c:
// 0xfffffff007f6a37c: ret 
ret 
.globl _n51_wifi_capture_code_fffffff007f6a380
_n51_wifi_capture_code_fffffff007f6a380:
// 0xfffffff007f6a380: mov w2, #0
mov w2, #0
.globl _n51_wifi_capture_code_fffffff007f6a384
_n51_wifi_capture_code_fffffff007f6a384:
// 0xfffffff007f6a384: cbnz x22, #0xfffffff007f6a354
cbnz x22, _n51_wifi_capture_code_fffffff007f6a354
.globl _n51_wifi_capture_code_fffffff007f6a388
_n51_wifi_capture_code_fffffff007f6a388:
// 0xfffffff007f6a388: b #0xfffffff007f6a360
b _n51_wifi_capture_code_fffffff007f6a360
.globl _n51_wifi_capture_code_fffffff007f6a38c
_n51_wifi_capture_code_fffffff007f6a38c:
// 0xfffffff007f6a38c: mov x22, x0
mov x22, x0
.globl _n51_wifi_capture_code_fffffff007f6a390
_n51_wifi_capture_code_fffffff007f6a390:
// 0xfffffff007f6a390: b #0xfffffff007f6a320
b _n51_wifi_capture_code_fffffff007f6a320
.globl _n51_wifi_capture_code_fffffff007f6a394
_n51_wifi_capture_code_fffffff007f6a394:
// 0xfffffff007f6a394: sub sp, sp, #0x20
sub sp, sp, #0x20
.globl _n51_wifi_capture_code_fffffff007f6a398
_n51_wifi_capture_code_fffffff007f6a398:
// 0xfffffff007f6a398: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f6a39c
_n51_wifi_capture_code_fffffff007f6a39c:
// 0xfffffff007f6a39c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_capture_code_fffffff007f6a3a0
_n51_wifi_capture_code_fffffff007f6a3a0:
// 0xfffffff007f6a3a0: stp xzr, xzr, [sp]
stp xzr, xzr, [sp]
.globl _n51_wifi_capture_code_fffffff007f6a3a4
_n51_wifi_capture_code_fffffff007f6a3a4:
// 0xfffffff007f6a3a4: bl #0xfffffff007f6a130
bl _n51_wifi_capture_code_fffffff007f6a130
.globl _n51_wifi_capture_code_fffffff007f6a3a8
_n51_wifi_capture_code_fffffff007f6a3a8:
// 0xfffffff007f6a3a8: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_capture_code_fffffff007f6a3ac
_n51_wifi_capture_code_fffffff007f6a3ac:
// 0xfffffff007f6a3ac: add sp, sp, #0x20
add sp, sp, #0x20
.globl _n51_wifi_capture_code_fffffff007f6a3b0
_n51_wifi_capture_code_fffffff007f6a3b0:
// 0xfffffff007f6a3b0: ret 
ret 
.section __TEXT,__cstring,cstring_literals
L_n51_capture_string_fffffff007215008:
.byte 67,67,76,111,103,83,116,114,101,97,109,58,58,108,111,103,72,101,97,100,101,114,65,110,100,77,98,117,102,32,45,32,67,111,109,109,101,110,116,32,116,111,111,32,108,111,110,103,32,40,37,100,41,10,0
L_n51_capture_string_fffffff00721503f:
.byte 103,101,110,101,114,97,116,101,79,112,116,105,111,110,80,97,99,107,101,116,32,45,32,105,110,115,117,102,102,105,99,105,101,110,116,32,115,112,97,99,101,32,105,110,32,100,101,115,116,105,110,97,116,105,111,110,32,98,117,102,102,101,114,32,40,37,122,100,41,10,0
L_n51_capture_string_fffffff007215086:
.byte 103,101,110,101,114,97,116,101,79,112,116,105,111,110,80,97,99,107,101,116,32,45,32,73,110,115,117,102,102,105,99,105,101,110,116,32,114,111,111,109,32,116,111,32,97,100,100,32,111,112,116,95,101,110,100,111,102,111,112,116,32,116,111,32,116,104,105,115,32,98,117,102,102,101,114,32,105,110,32,115,117,98,115,101,113,117,101,110,116,32,99,97,108,108,32,40,37,122,100,41,10,0
L_n51_capture_string_fffffff0072150ec:
.byte 68,114,111,112,112,105,110,103,32,108,111,103,32,111,102,32,115,105,122,101,32,37,108,100,32,108,97,114,103,101,114,32,116,104,97,110,32,109,97,120,32,97,108,108,111,119,97,98,108,101,32,111,102,32,115,105,122,101,32,37,108,100,10,0
