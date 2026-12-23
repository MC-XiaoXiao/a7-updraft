/* Apple Inc. N51 16H88 intrusive CommandQueue; native OSObject and lock APIs. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff008052d34
_n51_wifi_core_code_fffffff008052d34:
// 0xfffffff008052d34: b #0xfffffff007bdc7a4
b __ZN8OSObjectD2Ev
.globl _n51_wifi_core_code_fffffff008052d38
_n51_wifi_core_code_fffffff008052d38:
// 0xfffffff008052d38: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008052d3c
_n51_wifi_core_code_fffffff008052d3c:
// 0xfffffff008052d3c: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008052d40
_n51_wifi_core_code_fffffff008052d40:
// 0xfffffff008052d40: bl #0xfffffff007bdc7a4
bl __ZN8OSObjectD2Ev
.globl _n51_wifi_core_code_fffffff008052d44
_n51_wifi_core_code_fffffff008052d44:
// 0xfffffff008052d44: mov w1, #0x58
mov w1, #0x58
.globl _n51_wifi_core_code_fffffff008052d48
_n51_wifi_core_code_fffffff008052d48:
// 0xfffffff008052d48: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008052d4c
_n51_wifi_core_code_fffffff008052d4c:
// 0xfffffff008052d4c: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_core_code_fffffff008052d50
_n51_wifi_core_code_fffffff008052d50:
// 0xfffffff008052d50: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008052d54
_n51_wifi_core_code_fffffff008052d54:
// 0xfffffff008052d54: add x0, x0, #0xb78
adrp x0, _n51_wifi_core_data_fffffff0088e4b78@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4b78@PAGEOFF
.globl _n51_wifi_core_code_fffffff008052d58
_n51_wifi_core_code_fffffff008052d58:
// 0xfffffff008052d58: ret 
ret 
.globl _n51_wifi_core_code_fffffff008052d5c
_n51_wifi_core_code_fffffff008052d5c:
// 0xfffffff008052d5c: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008052d60
_n51_wifi_core_code_fffffff008052d60:
// 0xfffffff008052d60: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052d64
_n51_wifi_core_code_fffffff008052d64:
// 0xfffffff008052d64: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008052d68
_n51_wifi_core_code_fffffff008052d68:
// 0xfffffff008052d68: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008052d6c
_n51_wifi_core_code_fffffff008052d6c:
// 0xfffffff008052d6c: bl #0xfffffff008052ea4
bl _n51_wifi_core_code_fffffff008052ea4
.globl _n51_wifi_core_code_fffffff008052d70
_n51_wifi_core_code_fffffff008052d70:
// 0xfffffff008052d70: ldr x0, [x19, #0x40]
ldr x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff008052d74
_n51_wifi_core_code_fffffff008052d74:
// 0xfffffff008052d74: cbz x0, #0xfffffff008052d84
cbz x0, _n51_wifi_core_code_fffffff008052d84
.globl _n51_wifi_core_code_fffffff008052d78
_n51_wifi_core_code_fffffff008052d78:
// 0xfffffff008052d78: ldr x1, [x19, #0x30]
ldr x1, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008052d7c
_n51_wifi_core_code_fffffff008052d7c:
// 0xfffffff008052d7c: bl #0xfffffff007752260
bl _lck_spin_free
.globl _n51_wifi_core_code_fffffff008052d80
_n51_wifi_core_code_fffffff008052d80:
// 0xfffffff008052d80: str xzr, [x19, #0x40]
str xzr, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff008052d84
_n51_wifi_core_code_fffffff008052d84:
// 0xfffffff008052d84: ldr x0, [x19, #0x38]
ldr x0, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008052d88
_n51_wifi_core_code_fffffff008052d88:
// 0xfffffff008052d88: cbz x0, #0xfffffff008052d94
cbz x0, _n51_wifi_core_code_fffffff008052d94
.globl _n51_wifi_core_code_fffffff008052d8c
_n51_wifi_core_code_fffffff008052d8c:
// 0xfffffff008052d8c: bl #0xfffffff0075faca4
bl _lck_attr_free
.globl _n51_wifi_core_code_fffffff008052d90
_n51_wifi_core_code_fffffff008052d90:
// 0xfffffff008052d90: str xzr, [x19, #0x38]
str xzr, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008052d94
_n51_wifi_core_code_fffffff008052d94:
// 0xfffffff008052d94: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008052d98
_n51_wifi_core_code_fffffff008052d98:
// 0xfffffff008052d98: cbz x0, #0xfffffff008052da4
cbz x0, _n51_wifi_core_code_fffffff008052da4
.globl _n51_wifi_core_code_fffffff008052d9c
_n51_wifi_core_code_fffffff008052d9c:
// 0xfffffff008052d9c: bl #0xfffffff0075fa8fc
bl _lck_grp_free
.globl _n51_wifi_core_code_fffffff008052da0
_n51_wifi_core_code_fffffff008052da0:
// 0xfffffff008052da0: str xzr, [x19, #0x30]
str xzr, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008052da4
_n51_wifi_core_code_fffffff008052da4:
// 0xfffffff008052da4: ldr x0, [x19, #0x28]
ldr x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff008052da8
_n51_wifi_core_code_fffffff008052da8:
// 0xfffffff008052da8: cbz x0, #0xfffffff008052db4
cbz x0, _n51_wifi_core_code_fffffff008052db4
.globl _n51_wifi_core_code_fffffff008052dac
_n51_wifi_core_code_fffffff008052dac:
// 0xfffffff008052dac: bl #0xfffffff0075fa678
bl _lck_grp_attr_free
.globl _n51_wifi_core_code_fffffff008052db0
_n51_wifi_core_code_fffffff008052db0:
// 0xfffffff008052db0: str xzr, [x19, #0x28]
str xzr, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff008052db4
_n51_wifi_core_code_fffffff008052db4:
// 0xfffffff008052db4: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008052db8
_n51_wifi_core_code_fffffff008052db8:
// 0xfffffff008052db8: cbz x0, #0xfffffff008052dcc
cbz x0, _n51_wifi_core_code_fffffff008052dcc
.globl _n51_wifi_core_code_fffffff008052dbc
_n51_wifi_core_code_fffffff008052dbc:
// 0xfffffff008052dbc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008052dc0
_n51_wifi_core_code_fffffff008052dc0:
// 0xfffffff008052dc0: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008052dc4
_n51_wifi_core_code_fffffff008052dc4:
// 0xfffffff008052dc4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008052dc8
_n51_wifi_core_code_fffffff008052dc8:
// 0xfffffff008052dc8: str xzr, [x19, #0x18]
str xzr, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008052dcc
_n51_wifi_core_code_fffffff008052dcc:
// 0xfffffff008052dcc: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008052dd0
_n51_wifi_core_code_fffffff008052dd0:
// 0xfffffff008052dd0: nop 
nop 
.globl _n51_wifi_core_code_fffffff008052dd4
_n51_wifi_core_code_fffffff008052dd4:
// 0xfffffff008052dd4: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008052dd8
_n51_wifi_core_code_fffffff008052dd8:
// 0xfffffff008052dd8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008052ddc
_n51_wifi_core_code_fffffff008052ddc:
// 0xfffffff008052ddc: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052de0
_n51_wifi_core_code_fffffff008052de0:
// 0xfffffff008052de0: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008052de4
_n51_wifi_core_code_fffffff008052de4:
// 0xfffffff008052de4: br x1
br x1
.globl _n51_wifi_core_code_fffffff008052de8
_n51_wifi_core_code_fffffff008052de8:
// 0xfffffff008052de8: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008052dec
_n51_wifi_core_code_fffffff008052dec:
// 0xfffffff008052dec: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052df0
_n51_wifi_core_code_fffffff008052df0:
// 0xfffffff008052df0: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008052df4
_n51_wifi_core_code_fffffff008052df4:
// 0xfffffff008052df4: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008052df8
_n51_wifi_core_code_fffffff008052df8:
// 0xfffffff008052df8: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff008052dfc
_n51_wifi_core_code_fffffff008052dfc:
// 0xfffffff008052dfc: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008052e00
_n51_wifi_core_code_fffffff008052e00:
// 0xfffffff008052e00: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008052e04
_n51_wifi_core_code_fffffff008052e04:
// 0xfffffff008052e04: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008052e08
_n51_wifi_core_code_fffffff008052e08:
// 0xfffffff008052e08: nop 
nop 
.globl _n51_wifi_core_code_fffffff008052e0c
_n51_wifi_core_code_fffffff008052e0c:
// 0xfffffff008052e0c: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008052e10
_n51_wifi_core_code_fffffff008052e10:
// 0xfffffff008052e10: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008052e14
_n51_wifi_core_code_fffffff008052e14:
// 0xfffffff008052e14: cbz w0, #0xfffffff008052e94
cbz w0, _n51_wifi_core_code_fffffff008052e94
.globl _n51_wifi_core_code_fffffff008052e18
_n51_wifi_core_code_fffffff008052e18:
// 0xfffffff008052e18: add x8, x20, #0x48
add x8, x20, #0x48
.globl _n51_wifi_core_code_fffffff008052e1c
_n51_wifi_core_code_fffffff008052e1c:
// 0xfffffff008052e1c: stp x8, x8, [x20, #0x48]
stp x8, x8, [x20, #0x48]
.globl _n51_wifi_core_code_fffffff008052e20
_n51_wifi_core_code_fffffff008052e20:
// 0xfffffff008052e20: cbz x21, #0xfffffff008052e34
cbz x21, _n51_wifi_core_code_fffffff008052e34
.globl _n51_wifi_core_code_fffffff008052e24
_n51_wifi_core_code_fffffff008052e24:
// 0xfffffff008052e24: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008052e28
_n51_wifi_core_code_fffffff008052e28:
// 0xfffffff008052e28: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008052e2c
_n51_wifi_core_code_fffffff008052e2c:
// 0xfffffff008052e2c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008052e30
_n51_wifi_core_code_fffffff008052e30:
// 0xfffffff008052e30: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008052e34
_n51_wifi_core_code_fffffff008052e34:
// 0xfffffff008052e34: str x21, [x20, #0x18]
str x21, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008052e38
_n51_wifi_core_code_fffffff008052e38:
// 0xfffffff008052e38: bl #0xfffffff0075fa604
bl _lck_grp_attr_alloc_init
.globl _n51_wifi_core_code_fffffff008052e3c
_n51_wifi_core_code_fffffff008052e3c:
// 0xfffffff008052e3c: str x0, [x20, #0x28]
str x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008052e40
_n51_wifi_core_code_fffffff008052e40:
// 0xfffffff008052e40: cbz x0, #0xfffffff008052e94
cbz x0, _n51_wifi_core_code_fffffff008052e94
.globl _n51_wifi_core_code_fffffff008052e44
_n51_wifi_core_code_fffffff008052e44:
// 0xfffffff008052e44: bl #0xfffffff0075fa5e8
bl _lck_grp_attr_setdefault
.globl _n51_wifi_core_code_fffffff008052e48
_n51_wifi_core_code_fffffff008052e48:
// 0xfffffff008052e48: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008052e4c
_n51_wifi_core_code_fffffff008052e4c:
// 0xfffffff008052e4c: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff008052e50
_n51_wifi_core_code_fffffff008052e50:
// 0xfffffff008052e50: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008052e54
_n51_wifi_core_code_fffffff008052e54:
// 0xfffffff008052e54: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008052e58
_n51_wifi_core_code_fffffff008052e58:
// 0xfffffff008052e58: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff008052e5c
_n51_wifi_core_code_fffffff008052e5c:
// 0xfffffff008052e5c: ldr x1, [x20, #0x28]
ldr x1, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008052e60
_n51_wifi_core_code_fffffff008052e60:
// 0xfffffff008052e60: bl #0xfffffff0075fa698
bl _lck_grp_alloc_init
.globl _n51_wifi_core_code_fffffff008052e64
_n51_wifi_core_code_fffffff008052e64:
// 0xfffffff008052e64: str x0, [x20, #0x30]
str x0, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff008052e68
_n51_wifi_core_code_fffffff008052e68:
// 0xfffffff008052e68: cbz x0, #0xfffffff008052e94
cbz x0, _n51_wifi_core_code_fffffff008052e94
.globl _n51_wifi_core_code_fffffff008052e6c
_n51_wifi_core_code_fffffff008052e6c:
// 0xfffffff008052e6c: bl #0xfffffff0075fac14
bl _lck_attr_alloc_init
.globl _n51_wifi_core_code_fffffff008052e70
_n51_wifi_core_code_fffffff008052e70:
// 0xfffffff008052e70: str x0, [x20, #0x38]
str x0, [x20, #0x38]
.globl _n51_wifi_core_code_fffffff008052e74
_n51_wifi_core_code_fffffff008052e74:
// 0xfffffff008052e74: cbz x0, #0xfffffff008052e94
cbz x0, _n51_wifi_core_code_fffffff008052e94
.globl _n51_wifi_core_code_fffffff008052e78
_n51_wifi_core_code_fffffff008052e78:
// 0xfffffff008052e78: bl #0xfffffff0075fa5fc
bl _lck_attr_setdefault
.globl _n51_wifi_core_code_fffffff008052e7c
_n51_wifi_core_code_fffffff008052e7c:
// 0xfffffff008052e7c: ldp x0, x1, [x20, #0x30]
ldp x0, x1, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff008052e80
_n51_wifi_core_code_fffffff008052e80:
// 0xfffffff008052e80: bl #0xfffffff0077521a8
bl _lck_spin_alloc_init
.globl _n51_wifi_core_code_fffffff008052e84
_n51_wifi_core_code_fffffff008052e84:
// 0xfffffff008052e84: str x0, [x20, #0x40]
str x0, [x20, #0x40]
.globl _n51_wifi_core_code_fffffff008052e88
_n51_wifi_core_code_fffffff008052e88:
// 0xfffffff008052e88: cbz x0, #0xfffffff008052e94
cbz x0, _n51_wifi_core_code_fffffff008052e94
.globl _n51_wifi_core_code_fffffff008052e8c
_n51_wifi_core_code_fffffff008052e8c:
// 0xfffffff008052e8c: str w19, [x20, #0xc]
str w19, [x20, #0xc]
.globl _n51_wifi_core_code_fffffff008052e90
_n51_wifi_core_code_fffffff008052e90:
// 0xfffffff008052e90: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff008052e94
_n51_wifi_core_code_fffffff008052e94:
// 0xfffffff008052e94: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008052e98
_n51_wifi_core_code_fffffff008052e98:
// 0xfffffff008052e98: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052e9c
_n51_wifi_core_code_fffffff008052e9c:
// 0xfffffff008052e9c: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff008052ea0
_n51_wifi_core_code_fffffff008052ea0:
// 0xfffffff008052ea0: ret 
ret 
.globl _n51_wifi_core_code_fffffff008052ea4
_n51_wifi_core_code_fffffff008052ea4:
// 0xfffffff008052ea4: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008052ea8
_n51_wifi_core_code_fffffff008052ea8:
// 0xfffffff008052ea8: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052eac
_n51_wifi_core_code_fffffff008052eac:
// 0xfffffff008052eac: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008052eb0
_n51_wifi_core_code_fffffff008052eb0:
// 0xfffffff008052eb0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008052eb4
_n51_wifi_core_code_fffffff008052eb4:
// 0xfffffff008052eb4: bl #0xfffffff008052eec
bl _n51_wifi_core_code_fffffff008052eec
.globl _n51_wifi_core_code_fffffff008052eb8
_n51_wifi_core_code_fffffff008052eb8:
// 0xfffffff008052eb8: mov w20, #0
mov w20, #0
.globl _n51_wifi_core_code_fffffff008052ebc
_n51_wifi_core_code_fffffff008052ebc:
// 0xfffffff008052ebc: cbz x0, #0xfffffff008052edc
cbz x0, _n51_wifi_core_code_fffffff008052edc
.globl _n51_wifi_core_code_fffffff008052ec0
_n51_wifi_core_code_fffffff008052ec0:
// 0xfffffff008052ec0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008052ec4
_n51_wifi_core_code_fffffff008052ec4:
// 0xfffffff008052ec4: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008052ec8
_n51_wifi_core_code_fffffff008052ec8:
// 0xfffffff008052ec8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008052ecc
_n51_wifi_core_code_fffffff008052ecc:
// 0xfffffff008052ecc: add w20, w20, #1
add w20, w20, #1
.globl _n51_wifi_core_code_fffffff008052ed0
_n51_wifi_core_code_fffffff008052ed0:
// 0xfffffff008052ed0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008052ed4
_n51_wifi_core_code_fffffff008052ed4:
// 0xfffffff008052ed4: bl #0xfffffff008052eec
bl _n51_wifi_core_code_fffffff008052eec
.globl _n51_wifi_core_code_fffffff008052ed8
_n51_wifi_core_code_fffffff008052ed8:
// 0xfffffff008052ed8: cbnz x0, #0xfffffff008052ec0
cbnz x0, _n51_wifi_core_code_fffffff008052ec0
.globl _n51_wifi_core_code_fffffff008052edc
_n51_wifi_core_code_fffffff008052edc:
// 0xfffffff008052edc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008052ee0
_n51_wifi_core_code_fffffff008052ee0:
// 0xfffffff008052ee0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052ee4
_n51_wifi_core_code_fffffff008052ee4:
// 0xfffffff008052ee4: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008052ee8
_n51_wifi_core_code_fffffff008052ee8:
// 0xfffffff008052ee8: ret 
ret 
.globl _n51_wifi_core_code_fffffff008052eec
_n51_wifi_core_code_fffffff008052eec:
// 0xfffffff008052eec: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008052ef0
_n51_wifi_core_code_fffffff008052ef0:
// 0xfffffff008052ef0: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052ef4
_n51_wifi_core_code_fffffff008052ef4:
// 0xfffffff008052ef4: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008052ef8
_n51_wifi_core_code_fffffff008052ef8:
// 0xfffffff008052ef8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008052efc
_n51_wifi_core_code_fffffff008052efc:
// 0xfffffff008052efc: ldr x19, [x8, #0x48]!
ldr x19, [x8, #0x48]!
.globl _n51_wifi_core_code_fffffff008052f00
_n51_wifi_core_code_fffffff008052f00:
// 0xfffffff008052f00: cmp x8, x19
cmp x8, x19
.globl _n51_wifi_core_code_fffffff008052f04
_n51_wifi_core_code_fffffff008052f04:
// 0xfffffff008052f04: b.eq #0xfffffff008052f44
b.eq _n51_wifi_core_code_fffffff008052f44
.globl _n51_wifi_core_code_fffffff008052f08
_n51_wifi_core_code_fffffff008052f08:
// 0xfffffff008052f08: ldr x9, [x19, #0x10]
ldr x9, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008052f0c
_n51_wifi_core_code_fffffff008052f0c:
// 0xfffffff008052f0c: add x10, x9, #0x18
add x10, x9, #0x18
.globl _n51_wifi_core_code_fffffff008052f10
_n51_wifi_core_code_fffffff008052f10:
// 0xfffffff008052f10: add x11, x0, #0x50
add x11, x0, #0x50
.globl _n51_wifi_core_code_fffffff008052f14
_n51_wifi_core_code_fffffff008052f14:
// 0xfffffff008052f14: cmp x8, x9
cmp x8, x9
.globl _n51_wifi_core_code_fffffff008052f18
_n51_wifi_core_code_fffffff008052f18:
// 0xfffffff008052f18: csel x10, x11, x10, eq
csel x10, x11, x10, eq
.globl _n51_wifi_core_code_fffffff008052f1c
_n51_wifi_core_code_fffffff008052f1c:
// 0xfffffff008052f1c: str x8, [x10]
str x8, [x10]
.globl _n51_wifi_core_code_fffffff008052f20
_n51_wifi_core_code_fffffff008052f20:
// 0xfffffff008052f20: str x9, [x0, #0x48]
str x9, [x0, #0x48]
.globl _n51_wifi_core_code_fffffff008052f24
_n51_wifi_core_code_fffffff008052f24:
// 0xfffffff008052f24: stp xzr, xzr, [x19, #0x10]
stp xzr, xzr, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008052f28
_n51_wifi_core_code_fffffff008052f28:
// 0xfffffff008052f28: add x0, x0, #0x10
add x0, x0, #0x10
.globl _n51_wifi_core_code_fffffff008052f2c
_n51_wifi_core_code_fffffff008052f2c:
// 0xfffffff008052f2c: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_core_code_fffffff008052f30
_n51_wifi_core_code_fffffff008052f30:
// 0xfffffff008052f30: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008052f34
_n51_wifi_core_code_fffffff008052f34:
// 0xfffffff008052f34: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008052f38
_n51_wifi_core_code_fffffff008052f38:
// 0xfffffff008052f38: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008052f3c
_n51_wifi_core_code_fffffff008052f3c:
// 0xfffffff008052f3c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008052f40
_n51_wifi_core_code_fffffff008052f40:
// 0xfffffff008052f40: b #0xfffffff008052f48
b _n51_wifi_core_code_fffffff008052f48
.globl _n51_wifi_core_code_fffffff008052f44
_n51_wifi_core_code_fffffff008052f44:
// 0xfffffff008052f44: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff008052f48
_n51_wifi_core_code_fffffff008052f48:
// 0xfffffff008052f48: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008052f4c
_n51_wifi_core_code_fffffff008052f4c:
// 0xfffffff008052f4c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052f50
_n51_wifi_core_code_fffffff008052f50:
// 0xfffffff008052f50: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008052f54
_n51_wifi_core_code_fffffff008052f54:
// 0xfffffff008052f54: ret 
ret 
.globl _n51_wifi_core_code_fffffff008052f58
_n51_wifi_core_code_fffffff008052f58:
// 0xfffffff008052f58: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008052f5c
_n51_wifi_core_code_fffffff008052f5c:
// 0xfffffff008052f5c: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008052f60
_n51_wifi_core_code_fffffff008052f60:
// 0xfffffff008052f60: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008052f64
_n51_wifi_core_code_fffffff008052f64:
// 0xfffffff008052f64: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052f68
_n51_wifi_core_code_fffffff008052f68:
// 0xfffffff008052f68: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008052f6c
_n51_wifi_core_code_fffffff008052f6c:
// 0xfffffff008052f6c: mov w0, #0x58
mov w0, #0x58
.globl _n51_wifi_core_code_fffffff008052f70
_n51_wifi_core_code_fffffff008052f70:
// 0xfffffff008052f70: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008052f74
_n51_wifi_core_code_fffffff008052f74:
// 0xfffffff008052f74: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008052f78
_n51_wifi_core_code_fffffff008052f78:
// 0xfffffff008052f78: adrp x20, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008052f7c
_n51_wifi_core_code_fffffff008052f7c:
// 0xfffffff008052f7c: add x20, x20, #0xb78
adrp x20, _n51_wifi_core_data_fffffff0088e4b78@PAGE
add x20, x20, _n51_wifi_core_data_fffffff0088e4b78@PAGEOFF
.globl _n51_wifi_core_code_fffffff008052f80
_n51_wifi_core_code_fffffff008052f80:
// 0xfffffff008052f80: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008052f84
_n51_wifi_core_code_fffffff008052f84:
// 0xfffffff008052f84: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008052f88
_n51_wifi_core_code_fffffff008052f88:
// 0xfffffff008052f88: adrp x8, #0xfffffff007487000
nop
.globl _n51_wifi_core_code_fffffff008052f8c
_n51_wifi_core_code_fffffff008052f8c:
// 0xfffffff008052f8c: add x8, x8, #0x2a8
adrp x8, N51_WLAN_COMMAND_QUEUE_VTABLE@PAGE
add x8, x8, N51_WLAN_COMMAND_QUEUE_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008052f90
_n51_wifi_core_code_fffffff008052f90:
// 0xfffffff008052f90: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008052f94
_n51_wifi_core_code_fffffff008052f94:
// 0xfffffff008052f94: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008052f98
_n51_wifi_core_code_fffffff008052f98:
// 0xfffffff008052f98: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008052f9c
_n51_wifi_core_code_fffffff008052f9c:
// 0xfffffff008052f9c: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff008052fa0
_n51_wifi_core_code_fffffff008052fa0:
// 0xfffffff008052fa0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008052fa4
_n51_wifi_core_code_fffffff008052fa4:
// 0xfffffff008052fa4: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008052fa8
_n51_wifi_core_code_fffffff008052fa8:
// 0xfffffff008052fa8: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008052fac
_n51_wifi_core_code_fffffff008052fac:
// 0xfffffff008052fac: ret 
ret 
.globl _n51_wifi_core_code_fffffff008052fb0
_n51_wifi_core_code_fffffff008052fb0:
// 0xfffffff008052fb0: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008052fb4
_n51_wifi_core_code_fffffff008052fb4:
// 0xfffffff008052fb4: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008052fb8
_n51_wifi_core_code_fffffff008052fb8:
// 0xfffffff008052fb8: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008052fbc
_n51_wifi_core_code_fffffff008052fbc:
// 0xfffffff008052fbc: add x0, x0, #0xb78
adrp x0, _n51_wifi_core_data_fffffff0088e4b78@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4b78@PAGEOFF
.globl _n51_wifi_core_code_fffffff008052fc0
_n51_wifi_core_code_fffffff008052fc0:
// 0xfffffff008052fc0: adrp x1, #0xfffffff007256000
nop
.globl _n51_wifi_core_code_fffffff008052fc4
_n51_wifi_core_code_fffffff008052fc4:
// 0xfffffff008052fc4: add x1, x1, #0xd3e
adrp x1, L_n51_queue_string_fffffff007256d3e@PAGE
add x1, x1, L_n51_queue_string_fffffff007256d3e@PAGEOFF
.globl _n51_wifi_core_code_fffffff008052fc8
_n51_wifi_core_code_fffffff008052fc8:
// 0xfffffff008052fc8: adrp x2, #0xfffffff0088dc000
nop
.globl _n51_wifi_core_code_fffffff008052fcc
_n51_wifi_core_code_fffffff008052fcc:
// 0xfffffff008052fcc: add x2, x2, #0x670
adrp x2, __ZN8OSObject10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN8OSObject10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008052fd0
_n51_wifi_core_code_fffffff008052fd0:
// 0xfffffff008052fd0: mov w3, #0x58
mov w3, #0x58
.globl _n51_wifi_core_code_fffffff008052fd4
_n51_wifi_core_code_fffffff008052fd4:
// 0xfffffff008052fd4: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff008052fd8
_n51_wifi_core_code_fffffff008052fd8:
// 0xfffffff008052fd8: adrp x8, #0xfffffff007487000
nop
.globl _n51_wifi_core_code_fffffff008052fdc
_n51_wifi_core_code_fffffff008052fdc:
// 0xfffffff008052fdc: add x8, x8, #0x338
adrp x8, N51_WLAN_COMMAND_QUEUE_META_VTABLE@PAGE
add x8, x8, N51_WLAN_COMMAND_QUEUE_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008052fe0
_n51_wifi_core_code_fffffff008052fe0:
// 0xfffffff008052fe0: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008052fe4
_n51_wifi_core_code_fffffff008052fe4:
// 0xfffffff008052fe4: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008052fe8
_n51_wifi_core_code_fffffff008052fe8:
// 0xfffffff008052fe8: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008052fec
_n51_wifi_core_code_fffffff008052fec:
// 0xfffffff008052fec: ret 
ret 
.globl _n51_wifi_core_code_fffffff008052ff0
_n51_wifi_core_code_fffffff008052ff0:
// 0xfffffff008052ff0: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008052ff4
_n51_wifi_core_code_fffffff008052ff4:
// 0xfffffff008052ff4: add x0, x0, #0xb78
adrp x0, _n51_wifi_core_data_fffffff0088e4b78@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4b78@PAGEOFF
.globl _n51_wifi_core_code_fffffff008052ff8
_n51_wifi_core_code_fffffff008052ff8:
// 0xfffffff008052ff8: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008052ffc
_n51_wifi_core_code_fffffff008052ffc:
// 0xfffffff008052ffc: udf #0
udf #0
.globl _n51_wifi_core_code_fffffff008053000
_n51_wifi_core_code_fffffff008053000:
// 0xfffffff008053000: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008053004
_n51_wifi_core_code_fffffff008053004:
// 0xfffffff008053004: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053008
_n51_wifi_core_code_fffffff008053008:
// 0xfffffff008053008: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00805300c
_n51_wifi_core_code_fffffff00805300c:
// 0xfffffff00805300c: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008053010
_n51_wifi_core_code_fffffff008053010:
// 0xfffffff008053010: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008053014
_n51_wifi_core_code_fffffff008053014:
// 0xfffffff008053014: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008053018
_n51_wifi_core_code_fffffff008053018:
// 0xfffffff008053018: mov w0, #0x58
mov w0, #0x58
.globl _n51_wifi_core_code_fffffff00805301c
_n51_wifi_core_code_fffffff00805301c:
// 0xfffffff00805301c: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008053020
_n51_wifi_core_code_fffffff008053020:
// 0xfffffff008053020: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008053024
_n51_wifi_core_code_fffffff008053024:
// 0xfffffff008053024: adrp x22, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008053028
_n51_wifi_core_code_fffffff008053028:
// 0xfffffff008053028: add x22, x22, #0xb78
adrp x22, _n51_wifi_core_data_fffffff0088e4b78@PAGE
add x22, x22, _n51_wifi_core_data_fffffff0088e4b78@PAGEOFF
.globl _n51_wifi_core_code_fffffff00805302c
_n51_wifi_core_code_fffffff00805302c:
// 0xfffffff00805302c: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008053030
_n51_wifi_core_code_fffffff008053030:
// 0xfffffff008053030: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008053034
_n51_wifi_core_code_fffffff008053034:
// 0xfffffff008053034: adrp x8, #0xfffffff007487000
nop
.globl _n51_wifi_core_code_fffffff008053038
_n51_wifi_core_code_fffffff008053038:
// 0xfffffff008053038: add x8, x8, #0x2a8
adrp x8, N51_WLAN_COMMAND_QUEUE_VTABLE@PAGE
add x8, x8, N51_WLAN_COMMAND_QUEUE_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff00805303c
_n51_wifi_core_code_fffffff00805303c:
// 0xfffffff00805303c: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008053040
_n51_wifi_core_code_fffffff008053040:
// 0xfffffff008053040: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008053044
_n51_wifi_core_code_fffffff008053044:
// 0xfffffff008053044: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008053048
_n51_wifi_core_code_fffffff008053048:
// 0xfffffff008053048: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff00805304c
_n51_wifi_core_code_fffffff00805304c:
// 0xfffffff00805304c: cbz x19, #0xfffffff008053080
cbz x19, _n51_wifi_core_code_fffffff008053080
.globl _n51_wifi_core_code_fffffff008053050
_n51_wifi_core_code_fffffff008053050:
// 0xfffffff008053050: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008053054
_n51_wifi_core_code_fffffff008053054:
// 0xfffffff008053054: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff008053058
_n51_wifi_core_code_fffffff008053058:
// 0xfffffff008053058: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00805305c
_n51_wifi_core_code_fffffff00805305c:
// 0xfffffff00805305c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008053060
_n51_wifi_core_code_fffffff008053060:
// 0xfffffff008053060: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008053064
_n51_wifi_core_code_fffffff008053064:
// 0xfffffff008053064: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008053068
_n51_wifi_core_code_fffffff008053068:
// 0xfffffff008053068: tbnz w0, #0, #0xfffffff008053080
tbnz w0, #0, _n51_wifi_core_code_fffffff008053080
.globl _n51_wifi_core_code_fffffff00805306c
_n51_wifi_core_code_fffffff00805306c:
// 0xfffffff00805306c: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008053070
_n51_wifi_core_code_fffffff008053070:
// 0xfffffff008053070: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008053074
_n51_wifi_core_code_fffffff008053074:
// 0xfffffff008053074: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008053078
_n51_wifi_core_code_fffffff008053078:
// 0xfffffff008053078: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00805307c
_n51_wifi_core_code_fffffff00805307c:
// 0xfffffff00805307c: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff008053080
_n51_wifi_core_code_fffffff008053080:
// 0xfffffff008053080: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008053084
_n51_wifi_core_code_fffffff008053084:
// 0xfffffff008053084: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053088
_n51_wifi_core_code_fffffff008053088:
// 0xfffffff008053088: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00805308c
_n51_wifi_core_code_fffffff00805308c:
// 0xfffffff00805308c: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff008053090
_n51_wifi_core_code_fffffff008053090:
// 0xfffffff008053090: ret 
ret 
.globl _n51_wifi_core_code_fffffff008053094
_n51_wifi_core_code_fffffff008053094:
// 0xfffffff008053094: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008053098
_n51_wifi_core_code_fffffff008053098:
// 0xfffffff008053098: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00805309c
_n51_wifi_core_code_fffffff00805309c:
// 0xfffffff00805309c: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080530a0
_n51_wifi_core_code_fffffff0080530a0:
// 0xfffffff0080530a0: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff0080530a4
_n51_wifi_core_code_fffffff0080530a4:
// 0xfffffff0080530a4: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff0080530a8
_n51_wifi_core_code_fffffff0080530a8:
// 0xfffffff0080530a8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080530ac
_n51_wifi_core_code_fffffff0080530ac:
// 0xfffffff0080530ac: ldr w8, [x0, #0xc]
ldr w8, [x0, #0xc]
.globl _n51_wifi_core_code_fffffff0080530b0
_n51_wifi_core_code_fffffff0080530b0:
// 0xfffffff0080530b0: add x21, x0, #0x10
add x21, x0, #0x10
.globl _n51_wifi_core_code_fffffff0080530b4
_n51_wifi_core_code_fffffff0080530b4:
// 0xfffffff0080530b4: cbz w8, #0xfffffff0080530c4
cbz w8, _n51_wifi_core_code_fffffff0080530c4
.globl _n51_wifi_core_code_fffffff0080530b8
_n51_wifi_core_code_fffffff0080530b8:
// 0xfffffff0080530b8: ldr w9, [x21]
ldr w9, [x21]
.globl _n51_wifi_core_code_fffffff0080530bc
_n51_wifi_core_code_fffffff0080530bc:
// 0xfffffff0080530bc: cmp w9, w8
cmp w9, w8
.globl _n51_wifi_core_code_fffffff0080530c0
_n51_wifi_core_code_fffffff0080530c0:
// 0xfffffff0080530c0: b.hs #0xfffffff00805312c
b.hs _n51_wifi_core_code_fffffff00805312c
.globl _n51_wifi_core_code_fffffff0080530c4
_n51_wifi_core_code_fffffff0080530c4:
// 0xfffffff0080530c4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff0080530c8
_n51_wifi_core_code_fffffff0080530c8:
// 0xfffffff0080530c8: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff0080530cc
_n51_wifi_core_code_fffffff0080530cc:
// 0xfffffff0080530cc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080530d0
_n51_wifi_core_code_fffffff0080530d0:
// 0xfffffff0080530d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080530d4
_n51_wifi_core_code_fffffff0080530d4:
// 0xfffffff0080530d4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080530d8
_n51_wifi_core_code_fffffff0080530d8:
// 0xfffffff0080530d8: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_core_code_fffffff0080530dc
_n51_wifi_core_code_fffffff0080530dc:
// 0xfffffff0080530dc: add x1, x19, #0x48
add x1, x19, #0x48
.globl _n51_wifi_core_code_fffffff0080530e0
_n51_wifi_core_code_fffffff0080530e0:
// 0xfffffff0080530e0: ldr x8, [x19, #0x50]
ldr x8, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff0080530e4
_n51_wifi_core_code_fffffff0080530e4:
// 0xfffffff0080530e4: stp x1, x8, [x20, #0x10]
stp x1, x8, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff0080530e8
_n51_wifi_core_code_fffffff0080530e8:
// 0xfffffff0080530e8: add x9, x8, #0x10
add x9, x8, #0x10
.globl _n51_wifi_core_code_fffffff0080530ec
_n51_wifi_core_code_fffffff0080530ec:
// 0xfffffff0080530ec: cmp x1, x8
cmp x1, x8
.globl _n51_wifi_core_code_fffffff0080530f0
_n51_wifi_core_code_fffffff0080530f0:
// 0xfffffff0080530f0: csel x8, x1, x9, eq
csel x8, x1, x9, eq
.globl _n51_wifi_core_code_fffffff0080530f4
_n51_wifi_core_code_fffffff0080530f4:
// 0xfffffff0080530f4: str x20, [x8]
str x20, [x8]
.globl _n51_wifi_core_code_fffffff0080530f8
_n51_wifi_core_code_fffffff0080530f8:
// 0xfffffff0080530f8: str x20, [x19, #0x50]
str x20, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff0080530fc
_n51_wifi_core_code_fffffff0080530fc:
// 0xfffffff0080530fc: ldr w8, [x19, #0x20]
ldr w8, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008053100
_n51_wifi_core_code_fffffff008053100:
// 0xfffffff008053100: cbz w8, #0xfffffff008053124
cbz w8, _n51_wifi_core_code_fffffff008053124
.globl _n51_wifi_core_code_fffffff008053104
_n51_wifi_core_code_fffffff008053104:
// 0xfffffff008053104: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008053108
_n51_wifi_core_code_fffffff008053108:
// 0xfffffff008053108: cbz x0, #0xfffffff008053124
cbz x0, _n51_wifi_core_code_fffffff008053124
.globl _n51_wifi_core_code_fffffff00805310c
_n51_wifi_core_code_fffffff00805310c:
// 0xfffffff00805310c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008053110
_n51_wifi_core_code_fffffff008053110:
// 0xfffffff008053110: ldr x8, [x8, #0x100]
ldr x8, [x8, #264]
.globl _n51_wifi_core_code_fffffff008053114
_n51_wifi_core_code_fffffff008053114:
// 0xfffffff008053114: mov w19, #1
mov w19, #1
.globl _n51_wifi_core_code_fffffff008053118
_n51_wifi_core_code_fffffff008053118:
// 0xfffffff008053118: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff00805311c
_n51_wifi_core_code_fffffff00805311c:
// 0xfffffff00805311c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008053120
_n51_wifi_core_code_fffffff008053120:
// 0xfffffff008053120: b #0xfffffff008053130
b _n51_wifi_core_code_fffffff008053130
.globl _n51_wifi_core_code_fffffff008053124
_n51_wifi_core_code_fffffff008053124:
// 0xfffffff008053124: mov w19, #1
mov w19, #1
.globl _n51_wifi_core_code_fffffff008053128
_n51_wifi_core_code_fffffff008053128:
// 0xfffffff008053128: b #0xfffffff008053130
b _n51_wifi_core_code_fffffff008053130
.globl _n51_wifi_core_code_fffffff00805312c
_n51_wifi_core_code_fffffff00805312c:
// 0xfffffff00805312c: mov w19, #0
mov w19, #0
.globl _n51_wifi_core_code_fffffff008053130
_n51_wifi_core_code_fffffff008053130:
// 0xfffffff008053130: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008053134
_n51_wifi_core_code_fffffff008053134:
// 0xfffffff008053134: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053138
_n51_wifi_core_code_fffffff008053138:
// 0xfffffff008053138: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00805313c
_n51_wifi_core_code_fffffff00805313c:
// 0xfffffff00805313c: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff008053140
_n51_wifi_core_code_fffffff008053140:
// 0xfffffff008053140: ret 
ret 
.globl _n51_wifi_core_code_fffffff008053144
_n51_wifi_core_code_fffffff008053144:
// 0xfffffff008053144: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008053148
_n51_wifi_core_code_fffffff008053148:
// 0xfffffff008053148: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00805314c
_n51_wifi_core_code_fffffff00805314c:
// 0xfffffff00805314c: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053150
_n51_wifi_core_code_fffffff008053150:
// 0xfffffff008053150: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008053154
_n51_wifi_core_code_fffffff008053154:
// 0xfffffff008053154: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff008053158
_n51_wifi_core_code_fffffff008053158:
// 0xfffffff008053158: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00805315c
_n51_wifi_core_code_fffffff00805315c:
// 0xfffffff00805315c: ldr x0, [x0, #0x40]
ldr x0, [x0, #0x40]
.globl _n51_wifi_core_code_fffffff008053160
_n51_wifi_core_code_fffffff008053160:
// 0xfffffff008053160: str x0, [sp, #8]
str x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008053164
_n51_wifi_core_code_fffffff008053164:
// 0xfffffff008053164: bl #0xfffffff007752370
bl _lck_spin_lock
.globl _n51_wifi_core_code_fffffff008053168
_n51_wifi_core_code_fffffff008053168:
// 0xfffffff008053168: mov w8, #2
mov w8, #2
.globl _n51_wifi_core_code_fffffff00805316c
_n51_wifi_core_code_fffffff00805316c:
// 0xfffffff00805316c: str w8, [sp]
str w8, [sp]
.globl _n51_wifi_core_code_fffffff008053170
_n51_wifi_core_code_fffffff008053170:
// 0xfffffff008053170: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008053174
_n51_wifi_core_code_fffffff008053174:
// 0xfffffff008053174: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008053178
_n51_wifi_core_code_fffffff008053178:
// 0xfffffff008053178: bl #0xfffffff00805319c
bl _n51_wifi_core_code_fffffff00805319c
.globl _n51_wifi_core_code_fffffff00805317c
_n51_wifi_core_code_fffffff00805317c:
// 0xfffffff00805317c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008053180
_n51_wifi_core_code_fffffff008053180:
// 0xfffffff008053180: mov x0, sp
mov x0, sp
.globl _n51_wifi_core_code_fffffff008053184
_n51_wifi_core_code_fffffff008053184:
// 0xfffffff008053184: bl #0xfffffff008053250
bl _n51_wifi_core_code_fffffff008053250
.globl _n51_wifi_core_code_fffffff008053188
_n51_wifi_core_code_fffffff008053188:
// 0xfffffff008053188: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00805318c
_n51_wifi_core_code_fffffff00805318c:
// 0xfffffff00805318c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053190
_n51_wifi_core_code_fffffff008053190:
// 0xfffffff008053190: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053194
_n51_wifi_core_code_fffffff008053194:
// 0xfffffff008053194: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008053198
_n51_wifi_core_code_fffffff008053198:
// 0xfffffff008053198: ret 
ret 
.globl _n51_wifi_core_code_fffffff00805319c
_n51_wifi_core_code_fffffff00805319c:
// 0xfffffff00805319c: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff0080531a0
_n51_wifi_core_code_fffffff0080531a0:
// 0xfffffff0080531a0: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080531a4
_n51_wifi_core_code_fffffff0080531a4:
// 0xfffffff0080531a4: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080531a8
_n51_wifi_core_code_fffffff0080531a8:
// 0xfffffff0080531a8: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff0080531ac
_n51_wifi_core_code_fffffff0080531ac:
// 0xfffffff0080531ac: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff0080531b0
_n51_wifi_core_code_fffffff0080531b0:
// 0xfffffff0080531b0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080531b4
_n51_wifi_core_code_fffffff0080531b4:
// 0xfffffff0080531b4: ldr w8, [x0, #0xc]
ldr w8, [x0, #0xc]
.globl _n51_wifi_core_code_fffffff0080531b8
_n51_wifi_core_code_fffffff0080531b8:
// 0xfffffff0080531b8: add x21, x0, #0x10
add x21, x0, #0x10
.globl _n51_wifi_core_code_fffffff0080531bc
_n51_wifi_core_code_fffffff0080531bc:
// 0xfffffff0080531bc: cbz w8, #0xfffffff0080531cc
cbz w8, _n51_wifi_core_code_fffffff0080531cc
.globl _n51_wifi_core_code_fffffff0080531c0
_n51_wifi_core_code_fffffff0080531c0:
// 0xfffffff0080531c0: ldr w9, [x21]
ldr w9, [x21]
.globl _n51_wifi_core_code_fffffff0080531c4
_n51_wifi_core_code_fffffff0080531c4:
// 0xfffffff0080531c4: cmp w9, w8
cmp w9, w8
.globl _n51_wifi_core_code_fffffff0080531c8
_n51_wifi_core_code_fffffff0080531c8:
// 0xfffffff0080531c8: b.hs #0xfffffff008053238
b.hs _n51_wifi_core_code_fffffff008053238
.globl _n51_wifi_core_code_fffffff0080531cc
_n51_wifi_core_code_fffffff0080531cc:
// 0xfffffff0080531cc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff0080531d0
_n51_wifi_core_code_fffffff0080531d0:
// 0xfffffff0080531d0: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff0080531d4
_n51_wifi_core_code_fffffff0080531d4:
// 0xfffffff0080531d4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080531d8
_n51_wifi_core_code_fffffff0080531d8:
// 0xfffffff0080531d8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080531dc
_n51_wifi_core_code_fffffff0080531dc:
// 0xfffffff0080531dc: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080531e0
_n51_wifi_core_code_fffffff0080531e0:
// 0xfffffff0080531e0: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_core_code_fffffff0080531e4
_n51_wifi_core_code_fffffff0080531e4:
// 0xfffffff0080531e4: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff0080531e8
_n51_wifi_core_code_fffffff0080531e8:
// 0xfffffff0080531e8: ldr x8, [x1, #0x48]!
ldr x8, [x1, #0x48]!
.globl _n51_wifi_core_code_fffffff0080531ec
_n51_wifi_core_code_fffffff0080531ec:
// 0xfffffff0080531ec: add x9, x8, #0x18
add x9, x8, #0x18
.globl _n51_wifi_core_code_fffffff0080531f0
_n51_wifi_core_code_fffffff0080531f0:
// 0xfffffff0080531f0: add x10, x1, #8
add x10, x1, #8
.globl _n51_wifi_core_code_fffffff0080531f4
_n51_wifi_core_code_fffffff0080531f4:
// 0xfffffff0080531f4: cmp x1, x8
cmp x1, x8
.globl _n51_wifi_core_code_fffffff0080531f8
_n51_wifi_core_code_fffffff0080531f8:
// 0xfffffff0080531f8: csel x9, x10, x9, eq
csel x9, x10, x9, eq
.globl _n51_wifi_core_code_fffffff0080531fc
_n51_wifi_core_code_fffffff0080531fc:
// 0xfffffff0080531fc: str x20, [x9]
str x20, [x9]
.globl _n51_wifi_core_code_fffffff008053200
_n51_wifi_core_code_fffffff008053200:
// 0xfffffff008053200: stp x8, x1, [x20, #0x10]
stp x8, x1, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff008053204
_n51_wifi_core_code_fffffff008053204:
// 0xfffffff008053204: str x20, [x1]
str x20, [x1]
.globl _n51_wifi_core_code_fffffff008053208
_n51_wifi_core_code_fffffff008053208:
// 0xfffffff008053208: ldur w8, [x1, #-0x28]
ldur w8, [x1, #-0x28]
.globl _n51_wifi_core_code_fffffff00805320c
_n51_wifi_core_code_fffffff00805320c:
// 0xfffffff00805320c: cbz w8, #0xfffffff008053230
cbz w8, _n51_wifi_core_code_fffffff008053230
.globl _n51_wifi_core_code_fffffff008053210
_n51_wifi_core_code_fffffff008053210:
// 0xfffffff008053210: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008053214
_n51_wifi_core_code_fffffff008053214:
// 0xfffffff008053214: cbz x0, #0xfffffff008053230
cbz x0, _n51_wifi_core_code_fffffff008053230
.globl _n51_wifi_core_code_fffffff008053218
_n51_wifi_core_code_fffffff008053218:
// 0xfffffff008053218: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00805321c
_n51_wifi_core_code_fffffff00805321c:
// 0xfffffff00805321c: ldr x8, [x8, #0x100]
ldr x8, [x8, #264]
.globl _n51_wifi_core_code_fffffff008053220
_n51_wifi_core_code_fffffff008053220:
// 0xfffffff008053220: mov w19, #1
mov w19, #1
.globl _n51_wifi_core_code_fffffff008053224
_n51_wifi_core_code_fffffff008053224:
// 0xfffffff008053224: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff008053228
_n51_wifi_core_code_fffffff008053228:
// 0xfffffff008053228: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00805322c
_n51_wifi_core_code_fffffff00805322c:
// 0xfffffff00805322c: b #0xfffffff00805323c
b _n51_wifi_core_code_fffffff00805323c
.globl _n51_wifi_core_code_fffffff008053230
_n51_wifi_core_code_fffffff008053230:
// 0xfffffff008053230: mov w19, #1
mov w19, #1
.globl _n51_wifi_core_code_fffffff008053234
_n51_wifi_core_code_fffffff008053234:
// 0xfffffff008053234: b #0xfffffff00805323c
b _n51_wifi_core_code_fffffff00805323c
.globl _n51_wifi_core_code_fffffff008053238
_n51_wifi_core_code_fffffff008053238:
// 0xfffffff008053238: mov w19, #0
mov w19, #0
.globl _n51_wifi_core_code_fffffff00805323c
_n51_wifi_core_code_fffffff00805323c:
// 0xfffffff00805323c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008053240
_n51_wifi_core_code_fffffff008053240:
// 0xfffffff008053240: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053244
_n51_wifi_core_code_fffffff008053244:
// 0xfffffff008053244: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053248
_n51_wifi_core_code_fffffff008053248:
// 0xfffffff008053248: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff00805324c
_n51_wifi_core_code_fffffff00805324c:
// 0xfffffff00805324c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008053250
_n51_wifi_core_code_fffffff008053250:
// 0xfffffff008053250: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008053254
_n51_wifi_core_code_fffffff008053254:
// 0xfffffff008053254: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053258
_n51_wifi_core_code_fffffff008053258:
// 0xfffffff008053258: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00805325c
_n51_wifi_core_code_fffffff00805325c:
// 0xfffffff00805325c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008053260
_n51_wifi_core_code_fffffff008053260:
// 0xfffffff008053260: ldr w8, [x0]
ldr w8, [x0]
.globl _n51_wifi_core_code_fffffff008053264
_n51_wifi_core_code_fffffff008053264:
// 0xfffffff008053264: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff008053268
_n51_wifi_core_code_fffffff008053268:
// 0xfffffff008053268: b.eq #0xfffffff008053284
b.eq _n51_wifi_core_code_fffffff008053284
.globl _n51_wifi_core_code_fffffff00805326c
_n51_wifi_core_code_fffffff00805326c:
// 0xfffffff00805326c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008053270
_n51_wifi_core_code_fffffff008053270:
// 0xfffffff008053270: b.eq #0xfffffff008053290
b.eq _n51_wifi_core_code_fffffff008053290
.globl _n51_wifi_core_code_fffffff008053274
_n51_wifi_core_code_fffffff008053274:
// 0xfffffff008053274: cbnz w8, #0xfffffff008053298
cbnz w8, _n51_wifi_core_code_fffffff008053298
.globl _n51_wifi_core_code_fffffff008053278
_n51_wifi_core_code_fffffff008053278:
// 0xfffffff008053278: ldr x0, [x19, #8]
ldr x0, [x19, #8]
.globl _n51_wifi_core_code_fffffff00805327c
_n51_wifi_core_code_fffffff00805327c:
// 0xfffffff00805327c: bl #0xfffffff0077526fc
bl _lck_spin_unlock
.globl _n51_wifi_core_code_fffffff008053280
_n51_wifi_core_code_fffffff008053280:
// 0xfffffff008053280: b #0xfffffff008053298
b _n51_wifi_core_code_fffffff008053298
.globl _n51_wifi_core_code_fffffff008053284
_n51_wifi_core_code_fffffff008053284:
// 0xfffffff008053284: ldr x0, [x19, #8]
ldr x0, [x19, #8]
.globl _n51_wifi_core_code_fffffff008053288
_n51_wifi_core_code_fffffff008053288:
// 0xfffffff008053288: bl #0xfffffff0077526fc
bl _lck_spin_unlock
.globl _n51_wifi_core_code_fffffff00805328c
_n51_wifi_core_code_fffffff00805328c:
// 0xfffffff00805328c: b #0xfffffff008053298
b _n51_wifi_core_code_fffffff008053298
.globl _n51_wifi_core_code_fffffff008053290
_n51_wifi_core_code_fffffff008053290:
// 0xfffffff008053290: ldr x0, [x19, #8]
ldr x0, [x19, #8]
.globl _n51_wifi_core_code_fffffff008053294
_n51_wifi_core_code_fffffff008053294:
// 0xfffffff008053294: bl #0xfffffff0077558d0
bl _lck_mtx_unlock
.globl _n51_wifi_core_code_fffffff008053298
_n51_wifi_core_code_fffffff008053298:
// 0xfffffff008053298: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00805329c
_n51_wifi_core_code_fffffff00805329c:
// 0xfffffff00805329c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080532a0
_n51_wifi_core_code_fffffff0080532a0:
// 0xfffffff0080532a0: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080532a4
_n51_wifi_core_code_fffffff0080532a4:
// 0xfffffff0080532a4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080532a8
_n51_wifi_core_code_fffffff0080532a8:
// 0xfffffff0080532a8: udf #0
udf #0
.globl _n51_wifi_core_code_fffffff0080532ac
_n51_wifi_core_code_fffffff0080532ac:
// 0xfffffff0080532ac: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080532b0
_n51_wifi_core_code_fffffff0080532b0:
// 0xfffffff0080532b0: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080532b4
_n51_wifi_core_code_fffffff0080532b4:
// 0xfffffff0080532b4: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080532b8
_n51_wifi_core_code_fffffff0080532b8:
// 0xfffffff0080532b8: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff0080532bc
_n51_wifi_core_code_fffffff0080532bc:
// 0xfffffff0080532bc: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff0080532c0
_n51_wifi_core_code_fffffff0080532c0:
// 0xfffffff0080532c0: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff0080532c4
_n51_wifi_core_code_fffffff0080532c4:
// 0xfffffff0080532c4: ldr x0, [x0, #0x40]
ldr x0, [x0, #0x40]
.globl _n51_wifi_core_code_fffffff0080532c8
_n51_wifi_core_code_fffffff0080532c8:
// 0xfffffff0080532c8: str x0, [sp, #8]
str x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080532cc
_n51_wifi_core_code_fffffff0080532cc:
// 0xfffffff0080532cc: bl #0xfffffff007752370
bl _lck_spin_lock
.globl _n51_wifi_core_code_fffffff0080532d0
_n51_wifi_core_code_fffffff0080532d0:
// 0xfffffff0080532d0: mov w8, #2
mov w8, #2
.globl _n51_wifi_core_code_fffffff0080532d4
_n51_wifi_core_code_fffffff0080532d4:
// 0xfffffff0080532d4: str w8, [sp]
str w8, [sp]
.globl _n51_wifi_core_code_fffffff0080532d8
_n51_wifi_core_code_fffffff0080532d8:
// 0xfffffff0080532d8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080532dc
_n51_wifi_core_code_fffffff0080532dc:
// 0xfffffff0080532dc: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff0080532e0
_n51_wifi_core_code_fffffff0080532e0:
// 0xfffffff0080532e0: bl #0xfffffff008053094
bl _n51_wifi_core_code_fffffff008053094
.globl _n51_wifi_core_code_fffffff0080532e4
_n51_wifi_core_code_fffffff0080532e4:
// 0xfffffff0080532e4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080532e8
_n51_wifi_core_code_fffffff0080532e8:
// 0xfffffff0080532e8: mov x0, sp
mov x0, sp
.globl _n51_wifi_core_code_fffffff0080532ec
_n51_wifi_core_code_fffffff0080532ec:
// 0xfffffff0080532ec: bl #0xfffffff008053250
bl _n51_wifi_core_code_fffffff008053250
.globl _n51_wifi_core_code_fffffff0080532f0
_n51_wifi_core_code_fffffff0080532f0:
// 0xfffffff0080532f0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080532f4
_n51_wifi_core_code_fffffff0080532f4:
// 0xfffffff0080532f4: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080532f8
_n51_wifi_core_code_fffffff0080532f8:
// 0xfffffff0080532f8: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080532fc
_n51_wifi_core_code_fffffff0080532fc:
// 0xfffffff0080532fc: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008053300
_n51_wifi_core_code_fffffff008053300:
// 0xfffffff008053300: ret 
ret 
.globl _n51_wifi_core_code_fffffff008053304
_n51_wifi_core_code_fffffff008053304:
// 0xfffffff008053304: udf #0
udf #0
.globl _n51_wifi_core_code_fffffff008053308
_n51_wifi_core_code_fffffff008053308:
// 0xfffffff008053308: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00805330c
_n51_wifi_core_code_fffffff00805330c:
// 0xfffffff00805330c: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053310
_n51_wifi_core_code_fffffff008053310:
// 0xfffffff008053310: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053314
_n51_wifi_core_code_fffffff008053314:
// 0xfffffff008053314: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008053318
_n51_wifi_core_code_fffffff008053318:
// 0xfffffff008053318: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00805331c
_n51_wifi_core_code_fffffff00805331c:
// 0xfffffff00805331c: ldr x0, [x0, #0x40]
ldr x0, [x0, #0x40]
.globl _n51_wifi_core_code_fffffff008053320
_n51_wifi_core_code_fffffff008053320:
// 0xfffffff008053320: str x0, [sp, #8]
str x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008053324
_n51_wifi_core_code_fffffff008053324:
// 0xfffffff008053324: bl #0xfffffff007752370
bl _lck_spin_lock
.globl _n51_wifi_core_code_fffffff008053328
_n51_wifi_core_code_fffffff008053328:
// 0xfffffff008053328: mov w8, #2
mov w8, #2
.globl _n51_wifi_core_code_fffffff00805332c
_n51_wifi_core_code_fffffff00805332c:
// 0xfffffff00805332c: str w8, [sp]
str w8, [sp]
.globl _n51_wifi_core_code_fffffff008053330
_n51_wifi_core_code_fffffff008053330:
// 0xfffffff008053330: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008053334
_n51_wifi_core_code_fffffff008053334:
// 0xfffffff008053334: bl #0xfffffff008052eec
bl _n51_wifi_core_code_fffffff008052eec
.globl _n51_wifi_core_code_fffffff008053338
_n51_wifi_core_code_fffffff008053338:
// 0xfffffff008053338: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00805333c
_n51_wifi_core_code_fffffff00805333c:
// 0xfffffff00805333c: mov x0, sp
mov x0, sp
.globl _n51_wifi_core_code_fffffff008053340
_n51_wifi_core_code_fffffff008053340:
// 0xfffffff008053340: bl #0xfffffff008053250
bl _n51_wifi_core_code_fffffff008053250
.globl _n51_wifi_core_code_fffffff008053344
_n51_wifi_core_code_fffffff008053344:
// 0xfffffff008053344: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008053348
_n51_wifi_core_code_fffffff008053348:
// 0xfffffff008053348: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00805334c
_n51_wifi_core_code_fffffff00805334c:
// 0xfffffff00805334c: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053350
_n51_wifi_core_code_fffffff008053350:
// 0xfffffff008053350: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008053354
_n51_wifi_core_code_fffffff008053354:
// 0xfffffff008053354: ret 
ret 
.globl _n51_wifi_core_code_fffffff008053358
_n51_wifi_core_code_fffffff008053358:
// 0xfffffff008053358: udf #0
udf #0
.globl _n51_wifi_core_code_fffffff00805335c
_n51_wifi_core_code_fffffff00805335c:
// 0xfffffff00805335c: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008053360
_n51_wifi_core_code_fffffff008053360:
// 0xfffffff008053360: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053364
_n51_wifi_core_code_fffffff008053364:
// 0xfffffff008053364: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053368
_n51_wifi_core_code_fffffff008053368:
// 0xfffffff008053368: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00805336c
_n51_wifi_core_code_fffffff00805336c:
// 0xfffffff00805336c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008053370
_n51_wifi_core_code_fffffff008053370:
// 0xfffffff008053370: ldr x0, [x0, #0x40]
ldr x0, [x0, #0x40]
.globl _n51_wifi_core_code_fffffff008053374
_n51_wifi_core_code_fffffff008053374:
// 0xfffffff008053374: str x0, [sp, #8]
str x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008053378
_n51_wifi_core_code_fffffff008053378:
// 0xfffffff008053378: bl #0xfffffff007752370
bl _lck_spin_lock
.globl _n51_wifi_core_code_fffffff00805337c
_n51_wifi_core_code_fffffff00805337c:
// 0xfffffff00805337c: mov w8, #2
mov w8, #2
.globl _n51_wifi_core_code_fffffff008053380
_n51_wifi_core_code_fffffff008053380:
// 0xfffffff008053380: str w8, [sp]
str w8, [sp]
.globl _n51_wifi_core_code_fffffff008053384
_n51_wifi_core_code_fffffff008053384:
// 0xfffffff008053384: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008053388
_n51_wifi_core_code_fffffff008053388:
// 0xfffffff008053388: bl #0xfffffff008052ea4
bl _n51_wifi_core_code_fffffff008052ea4
.globl _n51_wifi_core_code_fffffff00805338c
_n51_wifi_core_code_fffffff00805338c:
// 0xfffffff00805338c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008053390
_n51_wifi_core_code_fffffff008053390:
// 0xfffffff008053390: mov x0, sp
mov x0, sp
.globl _n51_wifi_core_code_fffffff008053394
_n51_wifi_core_code_fffffff008053394:
// 0xfffffff008053394: bl #0xfffffff008053250
bl _n51_wifi_core_code_fffffff008053250
.globl _n51_wifi_core_code_fffffff008053398
_n51_wifi_core_code_fffffff008053398:
// 0xfffffff008053398: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00805339c
_n51_wifi_core_code_fffffff00805339c:
// 0xfffffff00805339c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080533a0
_n51_wifi_core_code_fffffff0080533a0:
// 0xfffffff0080533a0: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080533a4
_n51_wifi_core_code_fffffff0080533a4:
// 0xfffffff0080533a4: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080533a8
_n51_wifi_core_code_fffffff0080533a8:
// 0xfffffff0080533a8: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080533ac
_n51_wifi_core_code_fffffff0080533ac:
// 0xfffffff0080533ac: udf #0
udf #0
.globl _n51_wifi_core_code_fffffff0080533b0
_n51_wifi_core_code_fffffff0080533b0:
// 0xfffffff0080533b0: stp x28, x27, [sp, #-0x60]!
stp x28, x27, [sp, #-0x60]!
.globl _n51_wifi_core_code_fffffff0080533b4
_n51_wifi_core_code_fffffff0080533b4:
// 0xfffffff0080533b4: stp x26, x25, [sp, #0x10]
stp x26, x25, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080533b8
_n51_wifi_core_code_fffffff0080533b8:
// 0xfffffff0080533b8: stp x24, x23, [sp, #0x20]
stp x24, x23, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080533bc
_n51_wifi_core_code_fffffff0080533bc:
// 0xfffffff0080533bc: stp x22, x21, [sp, #0x30]
stp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080533c0
_n51_wifi_core_code_fffffff0080533c0:
// 0xfffffff0080533c0: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080533c4
_n51_wifi_core_code_fffffff0080533c4:
// 0xfffffff0080533c4: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080533c8
_n51_wifi_core_code_fffffff0080533c8:
// 0xfffffff0080533c8: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080533cc
_n51_wifi_core_code_fffffff0080533cc:
// 0xfffffff0080533cc: ldr x25, [x1]
ldr x25, [x1]
.globl _n51_wifi_core_code_fffffff0080533d0
_n51_wifi_core_code_fffffff0080533d0:
// 0xfffffff0080533d0: cmp x25, x1
cmp x25, x1
.globl _n51_wifi_core_code_fffffff0080533d4
_n51_wifi_core_code_fffffff0080533d4:
// 0xfffffff0080533d4: b.eq #0xfffffff00805349c
b.eq _n51_wifi_core_code_fffffff00805349c
.globl _n51_wifi_core_code_fffffff0080533d8
_n51_wifi_core_code_fffffff0080533d8:
// 0xfffffff0080533d8: cbz x25, #0xfffffff00805349c
cbz x25, _n51_wifi_core_code_fffffff00805349c
.globl _n51_wifi_core_code_fffffff0080533dc
_n51_wifi_core_code_fffffff0080533dc:
// 0xfffffff0080533dc: mov x22, x4
mov x22, x4
.globl _n51_wifi_core_code_fffffff0080533e0
_n51_wifi_core_code_fffffff0080533e0:
// 0xfffffff0080533e0: mov x23, x3
mov x23, x3
.globl _n51_wifi_core_code_fffffff0080533e4
_n51_wifi_core_code_fffffff0080533e4:
// 0xfffffff0080533e4: mov x24, x2
mov x24, x2
.globl _n51_wifi_core_code_fffffff0080533e8
_n51_wifi_core_code_fffffff0080533e8:
// 0xfffffff0080533e8: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff0080533ec
_n51_wifi_core_code_fffffff0080533ec:
// 0xfffffff0080533ec: add x26, x1, #8
add x26, x1, #8
.globl _n51_wifi_core_code_fffffff0080533f0
_n51_wifi_core_code_fffffff0080533f0:
// 0xfffffff0080533f0: add x21, x0, #0x10
add x21, x0, #0x10
.globl _n51_wifi_core_code_fffffff0080533f4
_n51_wifi_core_code_fffffff0080533f4:
// 0xfffffff0080533f4: mov x20, x25
mov x20, x25
.globl _n51_wifi_core_code_fffffff0080533f8
_n51_wifi_core_code_fffffff0080533f8:
// 0xfffffff0080533f8: adr x28, #0xfffffff008053594
adrp x28, _n51_wifi_core_code_fffffff008053594@PAGE
add x28, x28, _n51_wifi_core_code_fffffff008053594@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080533fc
_n51_wifi_core_code_fffffff0080533fc:
// 0xfffffff0080533fc: nop 
nop 
.globl _n51_wifi_core_code_fffffff008053400
_n51_wifi_core_code_fffffff008053400:
// 0xfffffff008053400: mov x27, x20
mov x27, x20
.globl _n51_wifi_core_code_fffffff008053404
_n51_wifi_core_code_fffffff008053404:
// 0xfffffff008053404: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008053408
_n51_wifi_core_code_fffffff008053408:
// 0xfffffff008053408: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00805340c
_n51_wifi_core_code_fffffff00805340c:
// 0xfffffff00805340c: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008053410
_n51_wifi_core_code_fffffff008053410:
// 0xfffffff008053410: blr x24
blr x24
.globl _n51_wifi_core_code_fffffff008053414
_n51_wifi_core_code_fffffff008053414:
// 0xfffffff008053414: cmp w0, #6
cmp w0, #6
.globl _n51_wifi_core_code_fffffff008053418
_n51_wifi_core_code_fffffff008053418:
// 0xfffffff008053418: b.hi #0xfffffff008053434
b.hi _n51_wifi_core_code_fffffff008053434
.globl _n51_wifi_core_code_fffffff00805341c
_n51_wifi_core_code_fffffff00805341c:
// 0xfffffff00805341c: mov w8, w0
mov w8, w0
.globl _n51_wifi_core_code_fffffff008053420
_n51_wifi_core_code_fffffff008053420:
// 0xfffffff008053420: ldrsw x8, [x28, x8, lsl #2]
ldrsw x8, [x28, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff008053424
_n51_wifi_core_code_fffffff008053424:
// 0xfffffff008053424: add x8, x8, x28
add x8, x8, x28
.globl _n51_wifi_core_code_fffffff008053428
_n51_wifi_core_code_fffffff008053428:
// 0xfffffff008053428: br x8
br x8
.globl _n51_wifi_core_code_fffffff00805342c
_n51_wifi_core_code_fffffff00805342c:
// 0xfffffff00805342c: ldr x20, [x27, #0x10]
ldr x20, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff008053430
_n51_wifi_core_code_fffffff008053430:
// 0xfffffff008053430: b #0xfffffff008053488
b _n51_wifi_core_code_fffffff008053488
.globl _n51_wifi_core_code_fffffff008053434
_n51_wifi_core_code_fffffff008053434:
// 0xfffffff008053434: adrp x0, #0xfffffff007256000
nop
.globl _n51_wifi_core_code_fffffff008053438
_n51_wifi_core_code_fffffff008053438:
// 0xfffffff008053438: add x0, x0, #0xd57
adrp x0, L_n51_queue_string_fffffff007256d57@PAGE
add x0, x0, L_n51_queue_string_fffffff007256d57@PAGEOFF
.globl _n51_wifi_core_code_fffffff00805343c
_n51_wifi_core_code_fffffff00805343c:
// 0xfffffff00805343c: bl #0xfffffff0075e30e8
bl _panic
.globl _n51_wifi_core_code_fffffff008053440
_n51_wifi_core_code_fffffff008053440:
// 0xfffffff008053440: mov x20, x27
mov x20, x27
.globl _n51_wifi_core_code_fffffff008053444
_n51_wifi_core_code_fffffff008053444:
// 0xfffffff008053444: b #0xfffffff008053488
b _n51_wifi_core_code_fffffff008053488
.globl _n51_wifi_core_code_fffffff008053448
_n51_wifi_core_code_fffffff008053448:
// 0xfffffff008053448: ldp x20, x8, [x27, #0x10]
ldp x20, x8, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff00805344c
_n51_wifi_core_code_fffffff00805344c:
// 0xfffffff00805344c: add x9, x20, #0x18
add x9, x20, #0x18
.globl _n51_wifi_core_code_fffffff008053450
_n51_wifi_core_code_fffffff008053450:
// 0xfffffff008053450: cmp x20, x19
cmp x20, x19
.globl _n51_wifi_core_code_fffffff008053454
_n51_wifi_core_code_fffffff008053454:
// 0xfffffff008053454: csel x9, x26, x9, eq
csel x9, x26, x9, eq
.globl _n51_wifi_core_code_fffffff008053458
_n51_wifi_core_code_fffffff008053458:
// 0xfffffff008053458: str x8, [x9]
str x8, [x9]
.globl _n51_wifi_core_code_fffffff00805345c
_n51_wifi_core_code_fffffff00805345c:
// 0xfffffff00805345c: add x9, x8, #0x10
add x9, x8, #0x10
.globl _n51_wifi_core_code_fffffff008053460
_n51_wifi_core_code_fffffff008053460:
// 0xfffffff008053460: cmp x8, x19
cmp x8, x19
.globl _n51_wifi_core_code_fffffff008053464
_n51_wifi_core_code_fffffff008053464:
// 0xfffffff008053464: csel x8, x19, x9, eq
csel x8, x19, x9, eq
.globl _n51_wifi_core_code_fffffff008053468
_n51_wifi_core_code_fffffff008053468:
// 0xfffffff008053468: str x20, [x8]
str x20, [x8]
.globl _n51_wifi_core_code_fffffff00805346c
_n51_wifi_core_code_fffffff00805346c:
// 0xfffffff00805346c: stp xzr, xzr, [x27, #0x10]
stp xzr, xzr, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff008053470
_n51_wifi_core_code_fffffff008053470:
// 0xfffffff008053470: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008053474
_n51_wifi_core_code_fffffff008053474:
// 0xfffffff008053474: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_core_code_fffffff008053478
_n51_wifi_core_code_fffffff008053478:
// 0xfffffff008053478: ldr x8, [x27]
ldr x8, [x27]
.globl _n51_wifi_core_code_fffffff00805347c
_n51_wifi_core_code_fffffff00805347c:
// 0xfffffff00805347c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008053480
_n51_wifi_core_code_fffffff008053480:
// 0xfffffff008053480: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff008053484
_n51_wifi_core_code_fffffff008053484:
// 0xfffffff008053484: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008053488
_n51_wifi_core_code_fffffff008053488:
// 0xfffffff008053488: mov x27, #0
mov x27, #0
.globl _n51_wifi_core_code_fffffff00805348c
_n51_wifi_core_code_fffffff00805348c:
// 0xfffffff00805348c: cbz x20, #0xfffffff0080534a0
cbz x20, _n51_wifi_core_code_fffffff0080534a0
.globl _n51_wifi_core_code_fffffff008053490
_n51_wifi_core_code_fffffff008053490:
// 0xfffffff008053490: cmp x20, x19
cmp x20, x19
.globl _n51_wifi_core_code_fffffff008053494
_n51_wifi_core_code_fffffff008053494:
// 0xfffffff008053494: b.ne #0xfffffff008053400
b.ne _n51_wifi_core_code_fffffff008053400
.globl _n51_wifi_core_code_fffffff008053498
_n51_wifi_core_code_fffffff008053498:
// 0xfffffff008053498: b #0xfffffff0080534a0
b _n51_wifi_core_code_fffffff0080534a0
.globl _n51_wifi_core_code_fffffff00805349c
_n51_wifi_core_code_fffffff00805349c:
// 0xfffffff00805349c: mov x27, #0
mov x27, #0
.globl _n51_wifi_core_code_fffffff0080534a0
_n51_wifi_core_code_fffffff0080534a0:
// 0xfffffff0080534a0: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff0080534a4
_n51_wifi_core_code_fffffff0080534a4:
// 0xfffffff0080534a4: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080534a8
_n51_wifi_core_code_fffffff0080534a8:
// 0xfffffff0080534a8: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080534ac
_n51_wifi_core_code_fffffff0080534ac:
// 0xfffffff0080534ac: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080534b0
_n51_wifi_core_code_fffffff0080534b0:
// 0xfffffff0080534b0: ldp x24, x23, [sp, #0x20]
ldp x24, x23, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080534b4
_n51_wifi_core_code_fffffff0080534b4:
// 0xfffffff0080534b4: ldp x26, x25, [sp, #0x10]
ldp x26, x25, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080534b8
_n51_wifi_core_code_fffffff0080534b8:
// 0xfffffff0080534b8: ldp x28, x27, [sp], #0x60
ldp x28, x27, [sp], #0x60
.globl _n51_wifi_core_code_fffffff0080534bc
_n51_wifi_core_code_fffffff0080534bc:
// 0xfffffff0080534bc: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080534c0
_n51_wifi_core_code_fffffff0080534c0:
// 0xfffffff0080534c0: ldp x8, x9, [x27, #0x10]
ldp x8, x9, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff0080534c4
_n51_wifi_core_code_fffffff0080534c4:
// 0xfffffff0080534c4: add x10, x8, #0x18
add x10, x8, #0x18
.globl _n51_wifi_core_code_fffffff0080534c8
_n51_wifi_core_code_fffffff0080534c8:
// 0xfffffff0080534c8: cmp x8, x19
cmp x8, x19
.globl _n51_wifi_core_code_fffffff0080534cc
_n51_wifi_core_code_fffffff0080534cc:
// 0xfffffff0080534cc: csel x10, x26, x10, eq
csel x10, x26, x10, eq
.globl _n51_wifi_core_code_fffffff0080534d0
_n51_wifi_core_code_fffffff0080534d0:
// 0xfffffff0080534d0: str x9, [x10]
str x9, [x10]
.globl _n51_wifi_core_code_fffffff0080534d4
_n51_wifi_core_code_fffffff0080534d4:
// 0xfffffff0080534d4: add x10, x9, #0x10
add x10, x9, #0x10
.globl _n51_wifi_core_code_fffffff0080534d8
_n51_wifi_core_code_fffffff0080534d8:
// 0xfffffff0080534d8: cmp x9, x19
cmp x9, x19
.globl _n51_wifi_core_code_fffffff0080534dc
_n51_wifi_core_code_fffffff0080534dc:
// 0xfffffff0080534dc: csel x9, x19, x10, eq
csel x9, x19, x10, eq
.globl _n51_wifi_core_code_fffffff0080534e0
_n51_wifi_core_code_fffffff0080534e0:
// 0xfffffff0080534e0: str x8, [x9]
str x8, [x9]
.globl _n51_wifi_core_code_fffffff0080534e4
_n51_wifi_core_code_fffffff0080534e4:
// 0xfffffff0080534e4: stp xzr, xzr, [x27, #0x10]
stp xzr, xzr, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff0080534e8
_n51_wifi_core_code_fffffff0080534e8:
// 0xfffffff0080534e8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080534ec
_n51_wifi_core_code_fffffff0080534ec:
// 0xfffffff0080534ec: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_core_code_fffffff0080534f0
_n51_wifi_core_code_fffffff0080534f0:
// 0xfffffff0080534f0: b #0xfffffff0080534a0
b _n51_wifi_core_code_fffffff0080534a0
.globl _n51_wifi_core_code_fffffff0080534f4
_n51_wifi_core_code_fffffff0080534f4:
// 0xfffffff0080534f4: cmp x27, x25
cmp x27, x25
.globl _n51_wifi_core_code_fffffff0080534f8
_n51_wifi_core_code_fffffff0080534f8:
// 0xfffffff0080534f8: b.eq #0xfffffff00805358c
b.eq _n51_wifi_core_code_fffffff00805358c
.globl _n51_wifi_core_code_fffffff0080534fc
_n51_wifi_core_code_fffffff0080534fc:
// 0xfffffff0080534fc: ldp x8, x9, [x27, #0x10]
ldp x8, x9, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff008053500
_n51_wifi_core_code_fffffff008053500:
// 0xfffffff008053500: add x10, x8, #0x18
add x10, x8, #0x18
.globl _n51_wifi_core_code_fffffff008053504
_n51_wifi_core_code_fffffff008053504:
// 0xfffffff008053504: cmp x8, x19
cmp x8, x19
.globl _n51_wifi_core_code_fffffff008053508
_n51_wifi_core_code_fffffff008053508:
// 0xfffffff008053508: csel x10, x26, x10, eq
csel x10, x26, x10, eq
.globl _n51_wifi_core_code_fffffff00805350c
_n51_wifi_core_code_fffffff00805350c:
// 0xfffffff00805350c: str x9, [x10]
str x9, [x10]
.globl _n51_wifi_core_code_fffffff008053510
_n51_wifi_core_code_fffffff008053510:
// 0xfffffff008053510: add x10, x9, #0x10
add x10, x9, #0x10
.globl _n51_wifi_core_code_fffffff008053514
_n51_wifi_core_code_fffffff008053514:
// 0xfffffff008053514: cmp x9, x19
cmp x9, x19
.globl _n51_wifi_core_code_fffffff008053518
_n51_wifi_core_code_fffffff008053518:
// 0xfffffff008053518: csel x9, x19, x10, eq
csel x9, x19, x10, eq
.globl _n51_wifi_core_code_fffffff00805351c
_n51_wifi_core_code_fffffff00805351c:
// 0xfffffff00805351c: str x8, [x9]
str x8, [x9]
.globl _n51_wifi_core_code_fffffff008053520
_n51_wifi_core_code_fffffff008053520:
// 0xfffffff008053520: stp xzr, xzr, [x27, #0x10]
stp xzr, xzr, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff008053524
_n51_wifi_core_code_fffffff008053524:
// 0xfffffff008053524: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008053528
_n51_wifi_core_code_fffffff008053528:
// 0xfffffff008053528: add x9, x8, #0x18
add x9, x8, #0x18
.globl _n51_wifi_core_code_fffffff00805352c
_n51_wifi_core_code_fffffff00805352c:
// 0xfffffff00805352c: cmp x8, x19
cmp x8, x19
.globl _n51_wifi_core_code_fffffff008053530
_n51_wifi_core_code_fffffff008053530:
// 0xfffffff008053530: csel x9, x26, x9, eq
csel x9, x26, x9, eq
.globl _n51_wifi_core_code_fffffff008053534
_n51_wifi_core_code_fffffff008053534:
// 0xfffffff008053534: str x27, [x9]
str x27, [x9]
.globl _n51_wifi_core_code_fffffff008053538
_n51_wifi_core_code_fffffff008053538:
// 0xfffffff008053538: stp x8, x19, [x27, #0x10]
stp x8, x19, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff00805353c
_n51_wifi_core_code_fffffff00805353c:
// 0xfffffff00805353c: str x27, [x19]
str x27, [x19]
.globl _n51_wifi_core_code_fffffff008053540
_n51_wifi_core_code_fffffff008053540:
// 0xfffffff008053540: b #0xfffffff0080534a0
b _n51_wifi_core_code_fffffff0080534a0
.globl _n51_wifi_core_code_fffffff008053544
_n51_wifi_core_code_fffffff008053544:
// 0xfffffff008053544: ldp x8, x9, [x27, #0x10]
ldp x8, x9, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff008053548
_n51_wifi_core_code_fffffff008053548:
// 0xfffffff008053548: add x10, x8, #0x18
add x10, x8, #0x18
.globl _n51_wifi_core_code_fffffff00805354c
_n51_wifi_core_code_fffffff00805354c:
// 0xfffffff00805354c: cmp x8, x19
cmp x8, x19
.globl _n51_wifi_core_code_fffffff008053550
_n51_wifi_core_code_fffffff008053550:
// 0xfffffff008053550: csel x10, x26, x10, eq
csel x10, x26, x10, eq
.globl _n51_wifi_core_code_fffffff008053554
_n51_wifi_core_code_fffffff008053554:
// 0xfffffff008053554: str x9, [x10]
str x9, [x10]
.globl _n51_wifi_core_code_fffffff008053558
_n51_wifi_core_code_fffffff008053558:
// 0xfffffff008053558: add x10, x9, #0x10
add x10, x9, #0x10
.globl _n51_wifi_core_code_fffffff00805355c
_n51_wifi_core_code_fffffff00805355c:
// 0xfffffff00805355c: cmp x9, x19
cmp x9, x19
.globl _n51_wifi_core_code_fffffff008053560
_n51_wifi_core_code_fffffff008053560:
// 0xfffffff008053560: csel x9, x19, x10, eq
csel x9, x19, x10, eq
.globl _n51_wifi_core_code_fffffff008053564
_n51_wifi_core_code_fffffff008053564:
// 0xfffffff008053564: str x8, [x9]
str x8, [x9]
.globl _n51_wifi_core_code_fffffff008053568
_n51_wifi_core_code_fffffff008053568:
// 0xfffffff008053568: str xzr, [x27, #0x18]
str xzr, [x27, #0x18]
.globl _n51_wifi_core_code_fffffff00805356c
_n51_wifi_core_code_fffffff00805356c:
// 0xfffffff00805356c: ldr x8, [x19, #8]
ldr x8, [x19, #8]
.globl _n51_wifi_core_code_fffffff008053570
_n51_wifi_core_code_fffffff008053570:
// 0xfffffff008053570: stp x19, x8, [x27, #0x10]
stp x19, x8, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff008053574
_n51_wifi_core_code_fffffff008053574:
// 0xfffffff008053574: add x9, x8, #0x10
add x9, x8, #0x10
.globl _n51_wifi_core_code_fffffff008053578
_n51_wifi_core_code_fffffff008053578:
// 0xfffffff008053578: cmp x8, x19
cmp x8, x19
.globl _n51_wifi_core_code_fffffff00805357c
_n51_wifi_core_code_fffffff00805357c:
// 0xfffffff00805357c: csel x8, x19, x9, eq
csel x8, x19, x9, eq
.globl _n51_wifi_core_code_fffffff008053580
_n51_wifi_core_code_fffffff008053580:
// 0xfffffff008053580: str x27, [x8]
str x27, [x8]
.globl _n51_wifi_core_code_fffffff008053584
_n51_wifi_core_code_fffffff008053584:
// 0xfffffff008053584: str x27, [x19, #8]
str x27, [x19, #8]
.globl _n51_wifi_core_code_fffffff008053588
_n51_wifi_core_code_fffffff008053588:
// 0xfffffff008053588: b #0xfffffff0080534a0
b _n51_wifi_core_code_fffffff0080534a0
.globl _n51_wifi_core_code_fffffff00805358c
_n51_wifi_core_code_fffffff00805358c:
// 0xfffffff00805358c: mov x27, x25
mov x27, x25
.globl _n51_wifi_core_code_fffffff008053590
_n51_wifi_core_code_fffffff008053590:
// 0xfffffff008053590: b #0xfffffff0080534a0
b _n51_wifi_core_code_fffffff0080534a0
.section __TEXT_EXEC,__switch,regular
.p2align 2
.globl _n51_wifi_core_code_fffffff008053594
_n51_wifi_core_code_fffffff008053594:
.long _n51_wifi_core_code_fffffff00805342c-_n51_wifi_core_code_fffffff008053594
.long _n51_wifi_core_code_fffffff00805349c-_n51_wifi_core_code_fffffff008053594
.long _n51_wifi_core_code_fffffff0080534a0-_n51_wifi_core_code_fffffff008053594
.long _n51_wifi_core_code_fffffff008053448-_n51_wifi_core_code_fffffff008053594
.long _n51_wifi_core_code_fffffff0080534c0-_n51_wifi_core_code_fffffff008053594
.long _n51_wifi_core_code_fffffff0080534f4-_n51_wifi_core_code_fffffff008053594
.long _n51_wifi_core_code_fffffff008053544-_n51_wifi_core_code_fffffff008053594
.section __TEXT,__text,regular,pure_instructions
.globl _n51_wifi_core_code_fffffff0080535b0
_n51_wifi_core_code_fffffff0080535b0:
// 0xfffffff0080535b0: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff0080535b4
_n51_wifi_core_code_fffffff0080535b4:
// 0xfffffff0080535b4: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080535b8
_n51_wifi_core_code_fffffff0080535b8:
// 0xfffffff0080535b8: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080535bc
_n51_wifi_core_code_fffffff0080535bc:
// 0xfffffff0080535bc: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080535c0
_n51_wifi_core_code_fffffff0080535c0:
// 0xfffffff0080535c0: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080535c4
_n51_wifi_core_code_fffffff0080535c4:
// 0xfffffff0080535c4: mov x19, x3
mov x19, x3
.globl _n51_wifi_core_code_fffffff0080535c8
_n51_wifi_core_code_fffffff0080535c8:
// 0xfffffff0080535c8: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff0080535cc
_n51_wifi_core_code_fffffff0080535cc:
// 0xfffffff0080535cc: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff0080535d0
_n51_wifi_core_code_fffffff0080535d0:
// 0xfffffff0080535d0: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff0080535d4
_n51_wifi_core_code_fffffff0080535d4:
// 0xfffffff0080535d4: ldr x0, [x0, #0x40]
ldr x0, [x0, #0x40]
.globl _n51_wifi_core_code_fffffff0080535d8
_n51_wifi_core_code_fffffff0080535d8:
// 0xfffffff0080535d8: str x0, [sp, #8]
str x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080535dc
_n51_wifi_core_code_fffffff0080535dc:
// 0xfffffff0080535dc: bl #0xfffffff007752370
bl _lck_spin_lock
.globl _n51_wifi_core_code_fffffff0080535e0
_n51_wifi_core_code_fffffff0080535e0:
// 0xfffffff0080535e0: mov w8, #2
mov w8, #2
.globl _n51_wifi_core_code_fffffff0080535e4
_n51_wifi_core_code_fffffff0080535e4:
// 0xfffffff0080535e4: str w8, [sp]
str w8, [sp]
.globl _n51_wifi_core_code_fffffff0080535e8
_n51_wifi_core_code_fffffff0080535e8:
// 0xfffffff0080535e8: add x1, x22, #0x48
add x1, x22, #0x48
.globl _n51_wifi_core_code_fffffff0080535ec
_n51_wifi_core_code_fffffff0080535ec:
// 0xfffffff0080535ec: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080535f0
_n51_wifi_core_code_fffffff0080535f0:
// 0xfffffff0080535f0: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff0080535f4
_n51_wifi_core_code_fffffff0080535f4:
// 0xfffffff0080535f4: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff0080535f8
_n51_wifi_core_code_fffffff0080535f8:
// 0xfffffff0080535f8: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff0080535fc
_n51_wifi_core_code_fffffff0080535fc:
// 0xfffffff0080535fc: bl #0xfffffff0080533b0
bl _n51_wifi_core_code_fffffff0080533b0
.globl _n51_wifi_core_code_fffffff008053600
_n51_wifi_core_code_fffffff008053600:
// 0xfffffff008053600: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008053604
_n51_wifi_core_code_fffffff008053604:
// 0xfffffff008053604: mov x0, sp
mov x0, sp
.globl _n51_wifi_core_code_fffffff008053608
_n51_wifi_core_code_fffffff008053608:
// 0xfffffff008053608: bl #0xfffffff008053250
bl _n51_wifi_core_code_fffffff008053250
.globl _n51_wifi_core_code_fffffff00805360c
_n51_wifi_core_code_fffffff00805360c:
// 0xfffffff00805360c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008053610
_n51_wifi_core_code_fffffff008053610:
// 0xfffffff008053610: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008053614
_n51_wifi_core_code_fffffff008053614:
// 0xfffffff008053614: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053618
_n51_wifi_core_code_fffffff008053618:
// 0xfffffff008053618: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00805361c
_n51_wifi_core_code_fffffff00805361c:
// 0xfffffff00805361c: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008053620
_n51_wifi_core_code_fffffff008053620:
// 0xfffffff008053620: ret 
ret 
.globl _n51_wifi_core_code_fffffff008053624
_n51_wifi_core_code_fffffff008053624:
// 0xfffffff008053624: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008053628
_n51_wifi_core_code_fffffff008053628:
// 0xfffffff008053628: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00805362c
_n51_wifi_core_code_fffffff00805362c:
// 0xfffffff00805362c: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053630
_n51_wifi_core_code_fffffff008053630:
// 0xfffffff008053630: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008053634
_n51_wifi_core_code_fffffff008053634:
// 0xfffffff008053634: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008053638
_n51_wifi_core_code_fffffff008053638:
// 0xfffffff008053638: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff00805363c
_n51_wifi_core_code_fffffff00805363c:
// 0xfffffff00805363c: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff008053640
_n51_wifi_core_code_fffffff008053640:
// 0xfffffff008053640: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff008053644
_n51_wifi_core_code_fffffff008053644:
// 0xfffffff008053644: mov x21, x2
mov x21, x2
.globl _n51_wifi_core_code_fffffff008053648
_n51_wifi_core_code_fffffff008053648:
// 0xfffffff008053648: mov x22, x1
mov x22, x1
.globl _n51_wifi_core_code_fffffff00805364c
_n51_wifi_core_code_fffffff00805364c:
// 0xfffffff00805364c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008053650
_n51_wifi_core_code_fffffff008053650:
// 0xfffffff008053650: ldr x0, [x0, #0x40]
ldr x0, [x0, #0x40]
.globl _n51_wifi_core_code_fffffff008053654
_n51_wifi_core_code_fffffff008053654:
// 0xfffffff008053654: str x0, [sp, #8]
str x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008053658
_n51_wifi_core_code_fffffff008053658:
// 0xfffffff008053658: bl #0xfffffff007752370
bl _lck_spin_lock
.globl _n51_wifi_core_code_fffffff00805365c
_n51_wifi_core_code_fffffff00805365c:
// 0xfffffff00805365c: mov w8, #2
mov w8, #2
.globl _n51_wifi_core_code_fffffff008053660
_n51_wifi_core_code_fffffff008053660:
// 0xfffffff008053660: str w8, [sp]
str w8, [sp]
.globl _n51_wifi_core_code_fffffff008053664
_n51_wifi_core_code_fffffff008053664:
// 0xfffffff008053664: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008053668
_n51_wifi_core_code_fffffff008053668:
// 0xfffffff008053668: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00805366c
_n51_wifi_core_code_fffffff00805366c:
// 0xfffffff00805366c: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff008053670
_n51_wifi_core_code_fffffff008053670:
// 0xfffffff008053670: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff008053674
_n51_wifi_core_code_fffffff008053674:
// 0xfffffff008053674: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff008053678
_n51_wifi_core_code_fffffff008053678:
// 0xfffffff008053678: bl #0xfffffff00805369c
bl _n51_wifi_core_code_fffffff00805369c
.globl _n51_wifi_core_code_fffffff00805367c
_n51_wifi_core_code_fffffff00805367c:
// 0xfffffff00805367c: mov x0, sp
mov x0, sp
.globl _n51_wifi_core_code_fffffff008053680
_n51_wifi_core_code_fffffff008053680:
// 0xfffffff008053680: bl #0xfffffff008053250
bl _n51_wifi_core_code_fffffff008053250
.globl _n51_wifi_core_code_fffffff008053684
_n51_wifi_core_code_fffffff008053684:
// 0xfffffff008053684: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008053688
_n51_wifi_core_code_fffffff008053688:
// 0xfffffff008053688: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00805368c
_n51_wifi_core_code_fffffff00805368c:
// 0xfffffff00805368c: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053690
_n51_wifi_core_code_fffffff008053690:
// 0xfffffff008053690: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053694
_n51_wifi_core_code_fffffff008053694:
// 0xfffffff008053694: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008053698
_n51_wifi_core_code_fffffff008053698:
// 0xfffffff008053698: ret 
ret 
.globl _n51_wifi_core_code_fffffff00805369c
_n51_wifi_core_code_fffffff00805369c:
// 0xfffffff00805369c: stp x28, x27, [sp, #-0x60]!
stp x28, x27, [sp, #-0x60]!
.globl _n51_wifi_core_code_fffffff0080536a0
_n51_wifi_core_code_fffffff0080536a0:
// 0xfffffff0080536a0: stp x26, x25, [sp, #0x10]
stp x26, x25, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080536a4
_n51_wifi_core_code_fffffff0080536a4:
// 0xfffffff0080536a4: stp x24, x23, [sp, #0x20]
stp x24, x23, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080536a8
_n51_wifi_core_code_fffffff0080536a8:
// 0xfffffff0080536a8: stp x22, x21, [sp, #0x30]
stp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080536ac
_n51_wifi_core_code_fffffff0080536ac:
// 0xfffffff0080536ac: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080536b0
_n51_wifi_core_code_fffffff0080536b0:
// 0xfffffff0080536b0: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080536b4
_n51_wifi_core_code_fffffff0080536b4:
// 0xfffffff0080536b4: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080536b8
_n51_wifi_core_code_fffffff0080536b8:
// 0xfffffff0080536b8: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff0080536bc
_n51_wifi_core_code_fffffff0080536bc:
// 0xfffffff0080536bc: ldr x23, [x25, #0x48]!
ldr x23, [x25, #0x48]!
.globl _n51_wifi_core_code_fffffff0080536c0
_n51_wifi_core_code_fffffff0080536c0:
// 0xfffffff0080536c0: cmp x25, x23
cmp x25, x23
.globl _n51_wifi_core_code_fffffff0080536c4
_n51_wifi_core_code_fffffff0080536c4:
// 0xfffffff0080536c4: ccmp x23, #0, #4, ne
ccmp x23, #0, #4, ne
.globl _n51_wifi_core_code_fffffff0080536c8
_n51_wifi_core_code_fffffff0080536c8:
// 0xfffffff0080536c8: b.eq #0xfffffff008053768
b.eq _n51_wifi_core_code_fffffff008053768
.globl _n51_wifi_core_code_fffffff0080536cc
_n51_wifi_core_code_fffffff0080536cc:
// 0xfffffff0080536cc: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff0080536d0
_n51_wifi_core_code_fffffff0080536d0:
// 0xfffffff0080536d0: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff0080536d4
_n51_wifi_core_code_fffffff0080536d4:
// 0xfffffff0080536d4: mov x21, x2
mov x21, x2
.globl _n51_wifi_core_code_fffffff0080536d8
_n51_wifi_core_code_fffffff0080536d8:
// 0xfffffff0080536d8: mov x22, x1
mov x22, x1
.globl _n51_wifi_core_code_fffffff0080536dc
_n51_wifi_core_code_fffffff0080536dc:
// 0xfffffff0080536dc: add x26, x0, #0x50
add x26, x0, #0x50
.globl _n51_wifi_core_code_fffffff0080536e0
_n51_wifi_core_code_fffffff0080536e0:
// 0xfffffff0080536e0: add x24, x0, #0x10
add x24, x0, #0x10
.globl _n51_wifi_core_code_fffffff0080536e4
_n51_wifi_core_code_fffffff0080536e4:
// 0xfffffff0080536e4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080536e8
_n51_wifi_core_code_fffffff0080536e8:
// 0xfffffff0080536e8: mov x1, x23
mov x1, x23
.globl _n51_wifi_core_code_fffffff0080536ec
_n51_wifi_core_code_fffffff0080536ec:
// 0xfffffff0080536ec: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff0080536f0
_n51_wifi_core_code_fffffff0080536f0:
// 0xfffffff0080536f0: blr x22
blr x22
.globl _n51_wifi_core_code_fffffff0080536f4
_n51_wifi_core_code_fffffff0080536f4:
// 0xfffffff0080536f4: ldr x27, [x23, #0x10]
ldr x27, [x23, #0x10]
.globl _n51_wifi_core_code_fffffff0080536f8
_n51_wifi_core_code_fffffff0080536f8:
// 0xfffffff0080536f8: cbz w0, #0xfffffff008053758
cbz w0, _n51_wifi_core_code_fffffff008053758
.globl _n51_wifi_core_code_fffffff0080536fc
_n51_wifi_core_code_fffffff0080536fc:
// 0xfffffff0080536fc: ldr x8, [x23, #0x18]
ldr x8, [x23, #0x18]
.globl _n51_wifi_core_code_fffffff008053700
_n51_wifi_core_code_fffffff008053700:
// 0xfffffff008053700: add x9, x27, #0x18
add x9, x27, #0x18
.globl _n51_wifi_core_code_fffffff008053704
_n51_wifi_core_code_fffffff008053704:
// 0xfffffff008053704: cmp x25, x27
cmp x25, x27
.globl _n51_wifi_core_code_fffffff008053708
_n51_wifi_core_code_fffffff008053708:
// 0xfffffff008053708: csel x9, x26, x9, eq
csel x9, x26, x9, eq
.globl _n51_wifi_core_code_fffffff00805370c
_n51_wifi_core_code_fffffff00805370c:
// 0xfffffff00805370c: str x8, [x9]
str x8, [x9]
.globl _n51_wifi_core_code_fffffff008053710
_n51_wifi_core_code_fffffff008053710:
// 0xfffffff008053710: add x9, x8, #0x10
add x9, x8, #0x10
.globl _n51_wifi_core_code_fffffff008053714
_n51_wifi_core_code_fffffff008053714:
// 0xfffffff008053714: cmp x25, x8
cmp x25, x8
.globl _n51_wifi_core_code_fffffff008053718
_n51_wifi_core_code_fffffff008053718:
// 0xfffffff008053718: csel x8, x25, x9, eq
csel x8, x25, x9, eq
.globl _n51_wifi_core_code_fffffff00805371c
_n51_wifi_core_code_fffffff00805371c:
// 0xfffffff00805371c: str x27, [x8]
str x27, [x8]
.globl _n51_wifi_core_code_fffffff008053720
_n51_wifi_core_code_fffffff008053720:
// 0xfffffff008053720: stp xzr, xzr, [x23, #0x10]
stp xzr, xzr, [x23, #0x10]
.globl _n51_wifi_core_code_fffffff008053724
_n51_wifi_core_code_fffffff008053724:
// 0xfffffff008053724: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008053728
_n51_wifi_core_code_fffffff008053728:
// 0xfffffff008053728: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_core_code_fffffff00805372c
_n51_wifi_core_code_fffffff00805372c:
// 0xfffffff00805372c: ldr x8, [x21, #8]
ldr x8, [x21, #8]
.globl _n51_wifi_core_code_fffffff008053730
_n51_wifi_core_code_fffffff008053730:
// 0xfffffff008053730: stp x21, x8, [x23, #0x10]
stp x21, x8, [x23, #0x10]
.globl _n51_wifi_core_code_fffffff008053734
_n51_wifi_core_code_fffffff008053734:
// 0xfffffff008053734: add x9, x8, #0x10
add x9, x8, #0x10
.globl _n51_wifi_core_code_fffffff008053738
_n51_wifi_core_code_fffffff008053738:
// 0xfffffff008053738: cmp x8, x21
cmp x8, x21
.globl _n51_wifi_core_code_fffffff00805373c
_n51_wifi_core_code_fffffff00805373c:
// 0xfffffff00805373c: csel x8, x21, x9, eq
csel x8, x21, x9, eq
.globl _n51_wifi_core_code_fffffff008053740
_n51_wifi_core_code_fffffff008053740:
// 0xfffffff008053740: str x23, [x8]
str x23, [x8]
.globl _n51_wifi_core_code_fffffff008053744
_n51_wifi_core_code_fffffff008053744:
// 0xfffffff008053744: str x23, [x21, #8]
str x23, [x21, #8]
.globl _n51_wifi_core_code_fffffff008053748
_n51_wifi_core_code_fffffff008053748:
// 0xfffffff008053748: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff00805374c
_n51_wifi_core_code_fffffff00805374c:
// 0xfffffff00805374c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008053750
_n51_wifi_core_code_fffffff008053750:
// 0xfffffff008053750: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008053754
_n51_wifi_core_code_fffffff008053754:
// 0xfffffff008053754: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008053758
_n51_wifi_core_code_fffffff008053758:
// 0xfffffff008053758: cmp x27, x25
cmp x27, x25
.globl _n51_wifi_core_code_fffffff00805375c
_n51_wifi_core_code_fffffff00805375c:
// 0xfffffff00805375c: ccmp x27, #0, #4, ne
ccmp x27, #0, #4, ne
.globl _n51_wifi_core_code_fffffff008053760
_n51_wifi_core_code_fffffff008053760:
// 0xfffffff008053760: mov x23, x27
mov x23, x27
.globl _n51_wifi_core_code_fffffff008053764
_n51_wifi_core_code_fffffff008053764:
// 0xfffffff008053764: b.ne #0xfffffff0080536e4
b.ne _n51_wifi_core_code_fffffff0080536e4
.globl _n51_wifi_core_code_fffffff008053768
_n51_wifi_core_code_fffffff008053768:
// 0xfffffff008053768: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00805376c
_n51_wifi_core_code_fffffff00805376c:
// 0xfffffff00805376c: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008053770
_n51_wifi_core_code_fffffff008053770:
// 0xfffffff008053770: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008053774
_n51_wifi_core_code_fffffff008053774:
// 0xfffffff008053774: ldp x24, x23, [sp, #0x20]
ldp x24, x23, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053778
_n51_wifi_core_code_fffffff008053778:
// 0xfffffff008053778: ldp x26, x25, [sp, #0x10]
ldp x26, x25, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00805377c
_n51_wifi_core_code_fffffff00805377c:
// 0xfffffff00805377c: ldp x28, x27, [sp], #0x60
ldp x28, x27, [sp], #0x60
.globl _n51_wifi_core_code_fffffff008053780
_n51_wifi_core_code_fffffff008053780:
// 0xfffffff008053780: ret 
ret 
#include "NativeWiFiCommandQueueTables.inc"
.section __DATA,__data
.p2align 3
.globl _n51_wifi_core_data_fffffff0088e4b78
_n51_wifi_core_data_fffffff0088e4b78:
.space 40
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff008052fb0
.section __TEXT,__cstring,cstring_literals
L_n51_queue_string_fffffff007256d3e:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,67,111,109,109,97,110,100,81,117,101,117,101,0
L_n51_queue_string_fffffff007256d57:
.byte 34,117,110,107,110,111,119,110,32,109,97,112,32,97,99,116,105,111,110,92,110,34,64,47,66,117,105,108,100,82,111,111,116,47,76,105,98,114,97,114,121,47,67,97,99,104,101,115,47,99,111,109,46,97,112,112,108,101,46,120,98,115,47,83,111,117,114,99,101,115,47,65,112,112,108,101,66,67,77,87,76,65,78,86,50,47,65,112,112,108,101,66,67,77,87,76,65,78,86,50,45,52,54,53,47,65,112,112,108,101,66,67,77,87,76,65,78,67,111,109,109,97,110,100,81,117,101,117,101,46,99,112,112,58,52,54,54,0
