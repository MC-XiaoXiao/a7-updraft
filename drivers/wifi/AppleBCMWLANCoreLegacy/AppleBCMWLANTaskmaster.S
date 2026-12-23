/* Apple Inc. N51 16H88 WorkOrder128 and Taskmaster96, original shared initializer. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff008062d08
_n51_wifi_core_code_fffffff008062d08:
// 0xfffffff008062d08: b #0xfffffff007c712ec
b __ZN9IOCommandD2Ev
.globl _n51_wifi_core_code_fffffff008062d0c
_n51_wifi_core_code_fffffff008062d0c:
// 0xfffffff008062d0c: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008062d10
_n51_wifi_core_code_fffffff008062d10:
// 0xfffffff008062d10: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008062d14
_n51_wifi_core_code_fffffff008062d14:
// 0xfffffff008062d14: bl #0xfffffff007c712ec
bl __ZN9IOCommandD2Ev
.globl _n51_wifi_core_code_fffffff008062d18
_n51_wifi_core_code_fffffff008062d18:
// 0xfffffff008062d18: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff008062d1c
_n51_wifi_core_code_fffffff008062d1c:
// 0xfffffff008062d1c: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008062d20
_n51_wifi_core_code_fffffff008062d20:
// 0xfffffff008062d20: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_core_code_fffffff008062d24
_n51_wifi_core_code_fffffff008062d24:
// 0xfffffff008062d24: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008062d28
_n51_wifi_core_code_fffffff008062d28:
// 0xfffffff008062d28: add x0, x0, #0xc68
adrp x0, _n51_wifi_core_data_fffffff0088e4c68@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4c68@PAGEOFF
.globl _n51_wifi_core_code_fffffff008062d2c
_n51_wifi_core_code_fffffff008062d2c:
// 0xfffffff008062d2c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008062d30
_n51_wifi_core_code_fffffff008062d30:
// 0xfffffff008062d30: adrp x8, #0xfffffff0073e5000
nop
.globl _n51_wifi_core_code_fffffff008062d34
_n51_wifi_core_code_fffffff008062d34:
// 0xfffffff008062d34: nop 
nop 
.globl _n51_wifi_core_code_fffffff008062d38
_n51_wifi_core_code_fffffff008062d38:
// 0xfffffff008062d38: ldr x1, [x8, #0x898]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008062d3c
_n51_wifi_core_code_fffffff008062d3c:
// 0xfffffff008062d3c: br x1
br x1
.globl _n51_wifi_core_code_fffffff008062d40
_n51_wifi_core_code_fffffff008062d40:
// 0xfffffff008062d40: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008062d44
_n51_wifi_core_code_fffffff008062d44:
// 0xfffffff008062d44: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008062d48
_n51_wifi_core_code_fffffff008062d48:
// 0xfffffff008062d48: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008062d4c
_n51_wifi_core_code_fffffff008062d4c:
// 0xfffffff008062d4c: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff008062d50
_n51_wifi_core_code_fffffff008062d50:
// 0xfffffff008062d50: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008062d54
_n51_wifi_core_code_fffffff008062d54:
// 0xfffffff008062d54: adrp x8, #0xfffffff0073e5000
nop
.globl _n51_wifi_core_code_fffffff008062d58
_n51_wifi_core_code_fffffff008062d58:
// 0xfffffff008062d58: nop 
nop 
.globl _n51_wifi_core_code_fffffff008062d5c
_n51_wifi_core_code_fffffff008062d5c:
// 0xfffffff008062d5c: ldr x8, [x8, #0x890]
adrp x8, __ZN9IOCommand4initEv@GOTPAGE
ldr x8, [x8, __ZN9IOCommand4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008062d60
_n51_wifi_core_code_fffffff008062d60:
// 0xfffffff008062d60: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062d64
_n51_wifi_core_code_fffffff008062d64:
// 0xfffffff008062d64: cbz w0, #0xfffffff008062d70
cbz w0, _n51_wifi_core_code_fffffff008062d70
.globl _n51_wifi_core_code_fffffff008062d68
_n51_wifi_core_code_fffffff008062d68:
// 0xfffffff008062d68: str w19, [x20, #0x5c]
str w19, [x20, #0x5c]
.globl _n51_wifi_core_code_fffffff008062d6c
_n51_wifi_core_code_fffffff008062d6c:
// 0xfffffff008062d6c: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff008062d70
_n51_wifi_core_code_fffffff008062d70:
// 0xfffffff008062d70: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008062d74
_n51_wifi_core_code_fffffff008062d74:
// 0xfffffff008062d74: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008062d78
_n51_wifi_core_code_fffffff008062d78:
// 0xfffffff008062d78: ret 
ret 
.globl _n51_wifi_core_code_fffffff008062d7c
_n51_wifi_core_code_fffffff008062d7c:
// 0xfffffff008062d7c: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008062d80
_n51_wifi_core_code_fffffff008062d80:
// 0xfffffff008062d80: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008062d84
_n51_wifi_core_code_fffffff008062d84:
// 0xfffffff008062d84: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008062d88
_n51_wifi_core_code_fffffff008062d88:
// 0xfffffff008062d88: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008062d8c
_n51_wifi_core_code_fffffff008062d8c:
// 0xfffffff008062d8c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008062d90
_n51_wifi_core_code_fffffff008062d90:
// 0xfffffff008062d90: mov w0, #0x80
mov w0, #0x80
.globl _n51_wifi_core_code_fffffff008062d94
_n51_wifi_core_code_fffffff008062d94:
// 0xfffffff008062d94: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008062d98
_n51_wifi_core_code_fffffff008062d98:
// 0xfffffff008062d98: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008062d9c
_n51_wifi_core_code_fffffff008062d9c:
// 0xfffffff008062d9c: adrp x20, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008062da0
_n51_wifi_core_code_fffffff008062da0:
// 0xfffffff008062da0: add x20, x20, #0xc68
adrp x20, _n51_wifi_core_data_fffffff0088e4c68@PAGE
add x20, x20, _n51_wifi_core_data_fffffff0088e4c68@PAGEOFF
.globl _n51_wifi_core_code_fffffff008062da4
_n51_wifi_core_code_fffffff008062da4:
// 0xfffffff008062da4: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008062da8
_n51_wifi_core_code_fffffff008062da8:
// 0xfffffff008062da8: bl #0xfffffff007c712b4
bl __ZN9IOCommandC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008062dac
_n51_wifi_core_code_fffffff008062dac:
// 0xfffffff008062dac: adrp x8, #0xfffffff007488000
nop
.globl _n51_wifi_core_code_fffffff008062db0
_n51_wifi_core_code_fffffff008062db0:
// 0xfffffff008062db0: add x8, x8, #0xcd0
adrp x8, N51_WLAN_WORKORDER_VTABLE@PAGE
add x8, x8, N51_WLAN_WORKORDER_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008062db4
_n51_wifi_core_code_fffffff008062db4:
// 0xfffffff008062db4: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008062db8
_n51_wifi_core_code_fffffff008062db8:
// 0xfffffff008062db8: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008062dbc
_n51_wifi_core_code_fffffff008062dbc:
// 0xfffffff008062dbc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008062dc0
_n51_wifi_core_code_fffffff008062dc0:
// 0xfffffff008062dc0: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff008062dc4
_n51_wifi_core_code_fffffff008062dc4:
// 0xfffffff008062dc4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008062dc8
_n51_wifi_core_code_fffffff008062dc8:
// 0xfffffff008062dc8: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008062dcc
_n51_wifi_core_code_fffffff008062dcc:
// 0xfffffff008062dcc: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008062dd0
_n51_wifi_core_code_fffffff008062dd0:
// 0xfffffff008062dd0: ret 
ret 
.globl _n51_wifi_core_code_fffffff008062dd4
_n51_wifi_core_code_fffffff008062dd4:
// 0xfffffff008062dd4: b #0xfffffff007bdc7a4
b __ZN8OSObjectD2Ev
.globl _n51_wifi_core_code_fffffff008062dd8
_n51_wifi_core_code_fffffff008062dd8:
// 0xfffffff008062dd8: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008062ddc
_n51_wifi_core_code_fffffff008062ddc:
// 0xfffffff008062ddc: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008062de0
_n51_wifi_core_code_fffffff008062de0:
// 0xfffffff008062de0: bl #0xfffffff007bdc7a4
bl __ZN8OSObjectD2Ev
.globl _n51_wifi_core_code_fffffff008062de4
_n51_wifi_core_code_fffffff008062de4:
// 0xfffffff008062de4: mov w1, #0x60
mov w1, #0x60
.globl _n51_wifi_core_code_fffffff008062de8
_n51_wifi_core_code_fffffff008062de8:
// 0xfffffff008062de8: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008062dec
_n51_wifi_core_code_fffffff008062dec:
// 0xfffffff008062dec: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_core_code_fffffff008062df0
_n51_wifi_core_code_fffffff008062df0:
// 0xfffffff008062df0: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008062df4
_n51_wifi_core_code_fffffff008062df4:
// 0xfffffff008062df4: add x0, x0, #0xc90
adrp x0, _n51_wifi_core_data_fffffff0088e4c90@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4c90@PAGEOFF
.globl _n51_wifi_core_code_fffffff008062df8
_n51_wifi_core_code_fffffff008062df8:
// 0xfffffff008062df8: ret 
ret 
.globl _n51_wifi_core_code_fffffff008062dfc
_n51_wifi_core_code_fffffff008062dfc:
// 0xfffffff008062dfc: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008062e00
_n51_wifi_core_code_fffffff008062e00:
// 0xfffffff008062e00: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008062e04
_n51_wifi_core_code_fffffff008062e04:
// 0xfffffff008062e04: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008062e08
_n51_wifi_core_code_fffffff008062e08:
// 0xfffffff008062e08: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008062e0c
_n51_wifi_core_code_fffffff008062e0c:
// 0xfffffff008062e0c: ldr x0, [x0, #0x38]
ldr x0, [x0, #0x38]
.globl _n51_wifi_core_code_fffffff008062e10
_n51_wifi_core_code_fffffff008062e10:
// 0xfffffff008062e10: cbz x0, #0xfffffff008062e48
cbz x0, _n51_wifi_core_code_fffffff008062e48
.globl _n51_wifi_core_code_fffffff008062e14
_n51_wifi_core_code_fffffff008062e14:
// 0xfffffff008062e14: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062e18
_n51_wifi_core_code_fffffff008062e18:
// 0xfffffff008062e18: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff008062e1c
_n51_wifi_core_code_fffffff008062e1c:
// 0xfffffff008062e1c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062e20
_n51_wifi_core_code_fffffff008062e20:
// 0xfffffff008062e20: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008062e24
_n51_wifi_core_code_fffffff008062e24:
// 0xfffffff008062e24: ldr x1, [x19, #0x38]
ldr x1, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008062e28
_n51_wifi_core_code_fffffff008062e28:
// 0xfffffff008062e28: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062e2c
_n51_wifi_core_code_fffffff008062e2c:
// 0xfffffff008062e2c: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008062e30
_n51_wifi_core_code_fffffff008062e30:
// 0xfffffff008062e30: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062e34
_n51_wifi_core_code_fffffff008062e34:
// 0xfffffff008062e34: ldr x0, [x19, #0x38]
ldr x0, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008062e38
_n51_wifi_core_code_fffffff008062e38:
// 0xfffffff008062e38: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062e3c
_n51_wifi_core_code_fffffff008062e3c:
// 0xfffffff008062e3c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008062e40
_n51_wifi_core_code_fffffff008062e40:
// 0xfffffff008062e40: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062e44
_n51_wifi_core_code_fffffff008062e44:
// 0xfffffff008062e44: str xzr, [x19, #0x38]
str xzr, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008062e48
_n51_wifi_core_code_fffffff008062e48:
// 0xfffffff008062e48: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008062e4c
_n51_wifi_core_code_fffffff008062e4c:
// 0xfffffff008062e4c: cbz x0, #0xfffffff008062e60
cbz x0, _n51_wifi_core_code_fffffff008062e60
.globl _n51_wifi_core_code_fffffff008062e50
_n51_wifi_core_code_fffffff008062e50:
// 0xfffffff008062e50: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062e54
_n51_wifi_core_code_fffffff008062e54:
// 0xfffffff008062e54: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008062e58
_n51_wifi_core_code_fffffff008062e58:
// 0xfffffff008062e58: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062e5c
_n51_wifi_core_code_fffffff008062e5c:
// 0xfffffff008062e5c: str xzr, [x19, #0x20]
str xzr, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008062e60
_n51_wifi_core_code_fffffff008062e60:
// 0xfffffff008062e60: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008062e64
_n51_wifi_core_code_fffffff008062e64:
// 0xfffffff008062e64: cbz x0, #0xfffffff008062e78
cbz x0, _n51_wifi_core_code_fffffff008062e78
.globl _n51_wifi_core_code_fffffff008062e68
_n51_wifi_core_code_fffffff008062e68:
// 0xfffffff008062e68: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062e6c
_n51_wifi_core_code_fffffff008062e6c:
// 0xfffffff008062e6c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008062e70
_n51_wifi_core_code_fffffff008062e70:
// 0xfffffff008062e70: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062e74
_n51_wifi_core_code_fffffff008062e74:
// 0xfffffff008062e74: str xzr, [x19, #0x30]
str xzr, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008062e78
_n51_wifi_core_code_fffffff008062e78:
// 0xfffffff008062e78: ldr x1, [x19, #0x18]
ldr x1, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008062e7c
_n51_wifi_core_code_fffffff008062e7c:
// 0xfffffff008062e7c: cbz x1, #0xfffffff008062ea4
cbz x1, _n51_wifi_core_code_fffffff008062ea4
.globl _n51_wifi_core_code_fffffff008062e80
_n51_wifi_core_code_fffffff008062e80:
// 0xfffffff008062e80: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008062e84
_n51_wifi_core_code_fffffff008062e84:
// 0xfffffff008062e84: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062e88
_n51_wifi_core_code_fffffff008062e88:
// 0xfffffff008062e88: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008062e8c
_n51_wifi_core_code_fffffff008062e8c:
// 0xfffffff008062e8c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062e90
_n51_wifi_core_code_fffffff008062e90:
// 0xfffffff008062e90: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008062e94
_n51_wifi_core_code_fffffff008062e94:
// 0xfffffff008062e94: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062e98
_n51_wifi_core_code_fffffff008062e98:
// 0xfffffff008062e98: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008062e9c
_n51_wifi_core_code_fffffff008062e9c:
// 0xfffffff008062e9c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062ea0
_n51_wifi_core_code_fffffff008062ea0:
// 0xfffffff008062ea0: str xzr, [x19, #0x18]
str xzr, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008062ea4
_n51_wifi_core_code_fffffff008062ea4:
// 0xfffffff008062ea4: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008062ea8
_n51_wifi_core_code_fffffff008062ea8:
// 0xfffffff008062ea8: cbz x0, #0xfffffff008062ebc
cbz x0, _n51_wifi_core_code_fffffff008062ebc
.globl _n51_wifi_core_code_fffffff008062eac
_n51_wifi_core_code_fffffff008062eac:
// 0xfffffff008062eac: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062eb0
_n51_wifi_core_code_fffffff008062eb0:
// 0xfffffff008062eb0: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008062eb4
_n51_wifi_core_code_fffffff008062eb4:
// 0xfffffff008062eb4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062eb8
_n51_wifi_core_code_fffffff008062eb8:
// 0xfffffff008062eb8: str xzr, [x19, #0x10]
str xzr, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008062ebc
_n51_wifi_core_code_fffffff008062ebc:
// 0xfffffff008062ebc: ldr x0, [x19, #0x40]
ldr x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff008062ec0
_n51_wifi_core_code_fffffff008062ec0:
// 0xfffffff008062ec0: cbz x0, #0xfffffff008062ecc
cbz x0, _n51_wifi_core_code_fffffff008062ecc
.globl _n51_wifi_core_code_fffffff008062ec4
_n51_wifi_core_code_fffffff008062ec4:
// 0xfffffff008062ec4: bl #0xfffffff007c24954
bl _IOLockFree
.globl _n51_wifi_core_code_fffffff008062ec8
_n51_wifi_core_code_fffffff008062ec8:
// 0xfffffff008062ec8: str xzr, [x19, #0x40]
str xzr, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff008062ecc
_n51_wifi_core_code_fffffff008062ecc:
// 0xfffffff008062ecc: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008062ed0
_n51_wifi_core_code_fffffff008062ed0:
// 0xfffffff008062ed0: nop 
nop 
.globl _n51_wifi_core_code_fffffff008062ed4
_n51_wifi_core_code_fffffff008062ed4:
// 0xfffffff008062ed4: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008062ed8
_n51_wifi_core_code_fffffff008062ed8:
// 0xfffffff008062ed8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008062edc
_n51_wifi_core_code_fffffff008062edc:
// 0xfffffff008062edc: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008062ee0
_n51_wifi_core_code_fffffff008062ee0:
// 0xfffffff008062ee0: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008062ee4
_n51_wifi_core_code_fffffff008062ee4:
// 0xfffffff008062ee4: br x1
br x1
.globl _n51_wifi_core_code_fffffff008062ee8
_n51_wifi_core_code_fffffff008062ee8:
// 0xfffffff008062ee8: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008062eec
_n51_wifi_core_code_fffffff008062eec:
// 0xfffffff008062eec: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008062ef0
_n51_wifi_core_code_fffffff008062ef0:
// 0xfffffff008062ef0: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008062ef4
_n51_wifi_core_code_fffffff008062ef4:
// 0xfffffff008062ef4: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008062ef8
_n51_wifi_core_code_fffffff008062ef8:
// 0xfffffff008062ef8: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff008062efc
_n51_wifi_core_code_fffffff008062efc:
// 0xfffffff008062efc: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff008062f00
_n51_wifi_core_code_fffffff008062f00:
// 0xfffffff008062f00: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008062f04
_n51_wifi_core_code_fffffff008062f04:
// 0xfffffff008062f04: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008062f08
_n51_wifi_core_code_fffffff008062f08:
// 0xfffffff008062f08: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008062f0c
_n51_wifi_core_code_fffffff008062f0c:
// 0xfffffff008062f0c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008062f10
_n51_wifi_core_code_fffffff008062f10:
// 0xfffffff008062f10: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008062f14
_n51_wifi_core_code_fffffff008062f14:
// 0xfffffff008062f14: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062f18
_n51_wifi_core_code_fffffff008062f18:
// 0xfffffff008062f18: cbz w0, #0xfffffff008063058
cbz w0, _n51_wifi_core_code_fffffff008063058
.globl _n51_wifi_core_code_fffffff008062f1c
_n51_wifi_core_code_fffffff008062f1c:
// 0xfffffff008062f1c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008062f20
_n51_wifi_core_code_fffffff008062f20:
// 0xfffffff008062f20: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008062f24
_n51_wifi_core_code_fffffff008062f24:
// 0xfffffff008062f24: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008062f28
_n51_wifi_core_code_fffffff008062f28:
// 0xfffffff008062f28: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062f2c
_n51_wifi_core_code_fffffff008062f2c:
// 0xfffffff008062f2c: str x21, [x19, #0x10]
str x21, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008062f30
_n51_wifi_core_code_fffffff008062f30:
// 0xfffffff008062f30: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008062f34
_n51_wifi_core_code_fffffff008062f34:
// 0xfffffff008062f34: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff008062f38
_n51_wifi_core_code_fffffff008062f38:
// 0xfffffff008062f38: bl #0xfffffff007c706f0
bl __ZN13IOCommandGate11commandGateEP8OSObjectPFiS1_PvS2_S2_S2_E
.globl _n51_wifi_core_code_fffffff008062f3c
_n51_wifi_core_code_fffffff008062f3c:
// 0xfffffff008062f3c: str x0, [x19, #0x18]
str x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008062f40
_n51_wifi_core_code_fffffff008062f40:
// 0xfffffff008062f40: cbz x0, #0xfffffff008063058
cbz x0, _n51_wifi_core_code_fffffff008063058
.globl _n51_wifi_core_code_fffffff008062f44
_n51_wifi_core_code_fffffff008062f44:
// 0xfffffff008062f44: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008062f48
_n51_wifi_core_code_fffffff008062f48:
// 0xfffffff008062f48: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008062f4c
_n51_wifi_core_code_fffffff008062f4c:
// 0xfffffff008062f4c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062f50
_n51_wifi_core_code_fffffff008062f50:
// 0xfffffff008062f50: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008062f54
_n51_wifi_core_code_fffffff008062f54:
// 0xfffffff008062f54: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062f58
_n51_wifi_core_code_fffffff008062f58:
// 0xfffffff008062f58: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008062f5c
_n51_wifi_core_code_fffffff008062f5c:
// 0xfffffff008062f5c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008062f60
_n51_wifi_core_code_fffffff008062f60:
// 0xfffffff008062f60: bl #0xfffffff008053000
bl _n51_wifi_core_code_fffffff008053000
.globl _n51_wifi_core_code_fffffff008062f64
_n51_wifi_core_code_fffffff008062f64:
// 0xfffffff008062f64: str x0, [x19, #0x30]
str x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008062f68
_n51_wifi_core_code_fffffff008062f68:
// 0xfffffff008062f68: cbz x0, #0xfffffff008063058
cbz x0, _n51_wifi_core_code_fffffff008063058
.globl _n51_wifi_core_code_fffffff008062f6c
_n51_wifi_core_code_fffffff008062f6c:
// 0xfffffff008062f6c: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008062f70
_n51_wifi_core_code_fffffff008062f70:
// 0xfffffff008062f70: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008062f74
_n51_wifi_core_code_fffffff008062f74:
// 0xfffffff008062f74: bl #0xfffffff008053000
bl _n51_wifi_core_code_fffffff008053000
.globl _n51_wifi_core_code_fffffff008062f78
_n51_wifi_core_code_fffffff008062f78:
// 0xfffffff008062f78: str x0, [x19, #0x20]
str x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008062f7c
_n51_wifi_core_code_fffffff008062f7c:
// 0xfffffff008062f7c: cbz x0, #0xfffffff008063058
cbz x0, _n51_wifi_core_code_fffffff008063058
.globl _n51_wifi_core_code_fffffff008062f80
_n51_wifi_core_code_fffffff008062f80:
// 0xfffffff008062f80: cbz w20, #0xfffffff008062fb4
cbz w20, _n51_wifi_core_code_fffffff008062fb4
.globl _n51_wifi_core_code_fffffff008062f84
_n51_wifi_core_code_fffffff008062f84:
// 0xfffffff008062f84: mov w22, #0
mov w22, #0
.globl _n51_wifi_core_code_fffffff008062f88
_n51_wifi_core_code_fffffff008062f88:
// 0xfffffff008062f88: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008062f8c
_n51_wifi_core_code_fffffff008062f8c:
// 0xfffffff008062f8c: bl #0xfffffff00806306c
bl _n51_wifi_core_code_fffffff00806306c
.globl _n51_wifi_core_code_fffffff008062f90
_n51_wifi_core_code_fffffff008062f90:
// 0xfffffff008062f90: cbz x0, #0xfffffff008063058
cbz x0, _n51_wifi_core_code_fffffff008063058
.globl _n51_wifi_core_code_fffffff008062f94
_n51_wifi_core_code_fffffff008062f94:
// 0xfffffff008062f94: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008062f98
_n51_wifi_core_code_fffffff008062f98:
// 0xfffffff008062f98: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008062f9c
_n51_wifi_core_code_fffffff008062f9c:
// 0xfffffff008062f9c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008062fa0
_n51_wifi_core_code_fffffff008062fa0:
// 0xfffffff008062fa0: bl #0xfffffff008053094
bl _n51_wifi_core_code_fffffff008053094
.globl _n51_wifi_core_code_fffffff008062fa4
_n51_wifi_core_code_fffffff008062fa4:
// 0xfffffff008062fa4: tbz w0, #0, #0xfffffff008063044
tbz w0, #0, _n51_wifi_core_code_fffffff008063044
.globl _n51_wifi_core_code_fffffff008062fa8
_n51_wifi_core_code_fffffff008062fa8:
// 0xfffffff008062fa8: add w22, w22, #1
add w22, w22, #1
.globl _n51_wifi_core_code_fffffff008062fac
_n51_wifi_core_code_fffffff008062fac:
// 0xfffffff008062fac: cmp w22, w20
cmp w22, w20
.globl _n51_wifi_core_code_fffffff008062fb0
_n51_wifi_core_code_fffffff008062fb0:
// 0xfffffff008062fb0: b.lo #0xfffffff008062f88
b.lo _n51_wifi_core_code_fffffff008062f88
.globl _n51_wifi_core_code_fffffff008062fb4
_n51_wifi_core_code_fffffff008062fb4:
// 0xfffffff008062fb4: bl #0xfffffff007c248d4
bl _IOLockAlloc
.globl _n51_wifi_core_code_fffffff008062fb8
_n51_wifi_core_code_fffffff008062fb8:
// 0xfffffff008062fb8: str x0, [x19, #0x40]
str x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff008062fbc
_n51_wifi_core_code_fffffff008062fbc:
// 0xfffffff008062fbc: cbz x0, #0xfffffff008063014
cbz x0, _n51_wifi_core_code_fffffff008063014
.globl _n51_wifi_core_code_fffffff008062fc0
_n51_wifi_core_code_fffffff008062fc0:
// 0xfffffff008062fc0: adr x1, #0xfffffff0080630f8
adrp x1, _n51_wifi_core_code_fffffff0080630f8@PAGE
add x1, x1, _n51_wifi_core_code_fffffff0080630f8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008062fc4
_n51_wifi_core_code_fffffff008062fc4:
// 0xfffffff008062fc4: nop 
nop 
.globl _n51_wifi_core_code_fffffff008062fc8
_n51_wifi_core_code_fffffff008062fc8:
// 0xfffffff008062fc8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008062fcc
_n51_wifi_core_code_fffffff008062fcc:
// 0xfffffff008062fcc: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff008062fd0
_n51_wifi_core_code_fffffff008062fd0:
// 0xfffffff008062fd0: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff008062fd4
_n51_wifi_core_code_fffffff008062fd4:
// 0xfffffff008062fd4: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008062fd8
_n51_wifi_core_code_fffffff008062fd8:
// 0xfffffff008062fd8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008062fdc
_n51_wifi_core_code_fffffff008062fdc:
// 0xfffffff008062fdc: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff008062fe0
_n51_wifi_core_code_fffffff008062fe0:
// 0xfffffff008062fe0: str x0, [x19, #0x38]
str x0, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008062fe4
_n51_wifi_core_code_fffffff008062fe4:
// 0xfffffff008062fe4: cbz x0, #0xfffffff008063058
cbz x0, _n51_wifi_core_code_fffffff008063058
.globl _n51_wifi_core_code_fffffff008062fe8
_n51_wifi_core_code_fffffff008062fe8:
// 0xfffffff008062fe8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008062fec
_n51_wifi_core_code_fffffff008062fec:
// 0xfffffff008062fec: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008062ff0
_n51_wifi_core_code_fffffff008062ff0:
// 0xfffffff008062ff0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008062ff4
_n51_wifi_core_code_fffffff008062ff4:
// 0xfffffff008062ff4: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008062ff8
_n51_wifi_core_code_fffffff008062ff8:
// 0xfffffff008062ff8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062ffc
_n51_wifi_core_code_fffffff008062ffc:
// 0xfffffff008062ffc: ldr x0, [x19, #0x38]
ldr x0, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008063000
_n51_wifi_core_code_fffffff008063000:
// 0xfffffff008063000: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008063004
_n51_wifi_core_code_fffffff008063004:
// 0xfffffff008063004: ldr x8, [x8, #0xa8]
ldr x8, [x8, #176]
.globl _n51_wifi_core_code_fffffff008063008
_n51_wifi_core_code_fffffff008063008:
// 0xfffffff008063008: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806300c
_n51_wifi_core_code_fffffff00806300c:
// 0xfffffff00806300c: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff008063010
_n51_wifi_core_code_fffffff008063010:
// 0xfffffff008063010: b #0xfffffff008063058
b _n51_wifi_core_code_fffffff008063058
.globl _n51_wifi_core_code_fffffff008063014
_n51_wifi_core_code_fffffff008063014:
// 0xfffffff008063014: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008063018
_n51_wifi_core_code_fffffff008063018:
// 0xfffffff008063018: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff00806301c
_n51_wifi_core_code_fffffff00806301c:
// 0xfffffff00806301c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008063020
_n51_wifi_core_code_fffffff008063020:
// 0xfffffff008063020: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008063024
_n51_wifi_core_code_fffffff008063024:
// 0xfffffff008063024: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff008063028
_n51_wifi_core_code_fffffff008063028:
// 0xfffffff008063028: adrp x8, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff00806302c
_n51_wifi_core_code_fffffff00806302c:
// 0xfffffff00806302c: add x8, x8, #0x898
adrp x8, L_n51_taskmaster_string_fffffff00725a898@PAGE
add x8, x8, L_n51_taskmaster_string_fffffff00725a898@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063030
_n51_wifi_core_code_fffffff008063030:
// 0xfffffff008063030: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff008063034
_n51_wifi_core_code_fffffff008063034:
// 0xfffffff008063034: adrp x0, #0xfffffff007213000
nop
.globl _n51_wifi_core_code_fffffff008063038
_n51_wifi_core_code_fffffff008063038:
// 0xfffffff008063038: add x0, x0, #0x9a0
adrp x0, L_n51_taskmaster_string_fffffff0072139a0@PAGE
add x0, x0, L_n51_taskmaster_string_fffffff0072139a0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806303c
_n51_wifi_core_code_fffffff00806303c:
// 0xfffffff00806303c: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff008063040
_n51_wifi_core_code_fffffff008063040:
// 0xfffffff008063040: b #0xfffffff008063054
b _n51_wifi_core_code_fffffff008063054
.globl _n51_wifi_core_code_fffffff008063044
_n51_wifi_core_code_fffffff008063044:
// 0xfffffff008063044: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008063048
_n51_wifi_core_code_fffffff008063048:
// 0xfffffff008063048: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00806304c
_n51_wifi_core_code_fffffff00806304c:
// 0xfffffff00806304c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008063050
_n51_wifi_core_code_fffffff008063050:
// 0xfffffff008063050: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008063054
_n51_wifi_core_code_fffffff008063054:
// 0xfffffff008063054: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008063058
_n51_wifi_core_code_fffffff008063058:
// 0xfffffff008063058: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00806305c
_n51_wifi_core_code_fffffff00806305c:
// 0xfffffff00806305c: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063060
_n51_wifi_core_code_fffffff008063060:
// 0xfffffff008063060: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063064
_n51_wifi_core_code_fffffff008063064:
// 0xfffffff008063064: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008063068
_n51_wifi_core_code_fffffff008063068:
// 0xfffffff008063068: ret 
ret 
.globl _n51_wifi_core_code_fffffff00806306c
_n51_wifi_core_code_fffffff00806306c:
// 0xfffffff00806306c: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008063070
_n51_wifi_core_code_fffffff008063070:
// 0xfffffff008063070: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063074
_n51_wifi_core_code_fffffff008063074:
// 0xfffffff008063074: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063078
_n51_wifi_core_code_fffffff008063078:
// 0xfffffff008063078: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00806307c
_n51_wifi_core_code_fffffff00806307c:
// 0xfffffff00806307c: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008063080
_n51_wifi_core_code_fffffff008063080:
// 0xfffffff008063080: mov w0, #0x80
mov w0, #0x80
.globl _n51_wifi_core_code_fffffff008063084
_n51_wifi_core_code_fffffff008063084:
// 0xfffffff008063084: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008063088
_n51_wifi_core_code_fffffff008063088:
// 0xfffffff008063088: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00806308c
_n51_wifi_core_code_fffffff00806308c:
// 0xfffffff00806308c: adrp x21, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008063090
_n51_wifi_core_code_fffffff008063090:
// 0xfffffff008063090: add x21, x21, #0xc68
adrp x21, _n51_wifi_core_data_fffffff0088e4c68@PAGE
add x21, x21, _n51_wifi_core_data_fffffff0088e4c68@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063094
_n51_wifi_core_code_fffffff008063094:
// 0xfffffff008063094: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008063098
_n51_wifi_core_code_fffffff008063098:
// 0xfffffff008063098: bl #0xfffffff007c712b4
bl __ZN9IOCommandC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00806309c
_n51_wifi_core_code_fffffff00806309c:
// 0xfffffff00806309c: adrp x8, #0xfffffff007488000
nop
.globl _n51_wifi_core_code_fffffff0080630a0
_n51_wifi_core_code_fffffff0080630a0:
// 0xfffffff0080630a0: add x8, x8, #0xcd0
adrp x8, N51_WLAN_WORKORDER_VTABLE@PAGE
add x8, x8, N51_WLAN_WORKORDER_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080630a4
_n51_wifi_core_code_fffffff0080630a4:
// 0xfffffff0080630a4: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff0080630a8
_n51_wifi_core_code_fffffff0080630a8:
// 0xfffffff0080630a8: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff0080630ac
_n51_wifi_core_code_fffffff0080630ac:
// 0xfffffff0080630ac: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080630b0
_n51_wifi_core_code_fffffff0080630b0:
// 0xfffffff0080630b0: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff0080630b4
_n51_wifi_core_code_fffffff0080630b4:
// 0xfffffff0080630b4: cbz x19, #0xfffffff0080630e4
cbz x19, _n51_wifi_core_code_fffffff0080630e4
.globl _n51_wifi_core_code_fffffff0080630b8
_n51_wifi_core_code_fffffff0080630b8:
// 0xfffffff0080630b8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080630bc
_n51_wifi_core_code_fffffff0080630bc:
// 0xfffffff0080630bc: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff0080630c0
_n51_wifi_core_code_fffffff0080630c0:
// 0xfffffff0080630c0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080630c4
_n51_wifi_core_code_fffffff0080630c4:
// 0xfffffff0080630c4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080630c8
_n51_wifi_core_code_fffffff0080630c8:
// 0xfffffff0080630c8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080630cc
_n51_wifi_core_code_fffffff0080630cc:
// 0xfffffff0080630cc: tbnz w0, #0, #0xfffffff0080630e4
tbnz w0, #0, _n51_wifi_core_code_fffffff0080630e4
.globl _n51_wifi_core_code_fffffff0080630d0
_n51_wifi_core_code_fffffff0080630d0:
// 0xfffffff0080630d0: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080630d4
_n51_wifi_core_code_fffffff0080630d4:
// 0xfffffff0080630d4: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080630d8
_n51_wifi_core_code_fffffff0080630d8:
// 0xfffffff0080630d8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080630dc
_n51_wifi_core_code_fffffff0080630dc:
// 0xfffffff0080630dc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080630e0
_n51_wifi_core_code_fffffff0080630e0:
// 0xfffffff0080630e0: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff0080630e4
_n51_wifi_core_code_fffffff0080630e4:
// 0xfffffff0080630e4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080630e8
_n51_wifi_core_code_fffffff0080630e8:
// 0xfffffff0080630e8: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080630ec
_n51_wifi_core_code_fffffff0080630ec:
// 0xfffffff0080630ec: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080630f0
_n51_wifi_core_code_fffffff0080630f0:
// 0xfffffff0080630f0: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff0080630f4
_n51_wifi_core_code_fffffff0080630f4:
// 0xfffffff0080630f4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080630f8
_n51_wifi_core_code_fffffff0080630f8:
// 0xfffffff0080630f8: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff0080630fc
_n51_wifi_core_code_fffffff0080630fc:
// 0xfffffff0080630fc: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063100
_n51_wifi_core_code_fffffff008063100:
// 0xfffffff008063100: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063104
_n51_wifi_core_code_fffffff008063104:
// 0xfffffff008063104: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063108
_n51_wifi_core_code_fffffff008063108:
// 0xfffffff008063108: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00806310c
_n51_wifi_core_code_fffffff00806310c:
// 0xfffffff00806310c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008063110
_n51_wifi_core_code_fffffff008063110:
// 0xfffffff008063110: ldr x0, [x0, #0x40]
ldr x0, [x0, #0x40]
.globl _n51_wifi_core_code_fffffff008063114
_n51_wifi_core_code_fffffff008063114:
// 0xfffffff008063114: bl #0xfffffff007754abc
bl _lck_mtx_lock
.globl _n51_wifi_core_code_fffffff008063118
_n51_wifi_core_code_fffffff008063118:
// 0xfffffff008063118: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff00806311c
_n51_wifi_core_code_fffffff00806311c:
// 0xfffffff00806311c: str x0, [x19, #0x58]
str x0, [x19, #0x58]
.globl _n51_wifi_core_code_fffffff008063120
_n51_wifi_core_code_fffffff008063120:
// 0xfffffff008063120: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008063124
_n51_wifi_core_code_fffffff008063124:
// 0xfffffff008063124: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff008063128
_n51_wifi_core_code_fffffff008063128:
// 0xfffffff008063128: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00806312c
_n51_wifi_core_code_fffffff00806312c:
// 0xfffffff00806312c: ldr x0, [x19, #0x40]
ldr x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff008063130
_n51_wifi_core_code_fffffff008063130:
// 0xfffffff008063130: bl #0xfffffff0077558d0
bl _lck_mtx_unlock
.globl _n51_wifi_core_code_fffffff008063134
_n51_wifi_core_code_fffffff008063134:
// 0xfffffff008063134: cbz x20, #0xfffffff0080631fc
cbz x20, _n51_wifi_core_code_fffffff0080631fc
.globl _n51_wifi_core_code_fffffff008063138
_n51_wifi_core_code_fffffff008063138:
// 0xfffffff008063138: mov w22, #2
mov w22, #2
.globl _n51_wifi_core_code_fffffff00806313c
_n51_wifi_core_code_fffffff00806313c:
// 0xfffffff00806313c: mov w23, #4
mov w23, #4
.globl _n51_wifi_core_code_fffffff008063140
_n51_wifi_core_code_fffffff008063140:
// 0xfffffff008063140: mov w24, #5
mov w24, #5
.globl _n51_wifi_core_code_fffffff008063144
_n51_wifi_core_code_fffffff008063144:
// 0xfffffff008063144: str w22, [x20, #0x60]
str w22, [x20, #0x60]
.globl _n51_wifi_core_code_fffffff008063148
_n51_wifi_core_code_fffffff008063148:
// 0xfffffff008063148: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff00806314c
_n51_wifi_core_code_fffffff00806314c:
// 0xfffffff00806314c: str x0, [x20, #0x70]
str x0, [x20, #0x70]
.globl _n51_wifi_core_code_fffffff008063150
_n51_wifi_core_code_fffffff008063150:
// 0xfffffff008063150: ldp x8, x0, [x20, #0x20]
ldp x8, x0, [x20, #0x20]
.globl _n51_wifi_core_code_fffffff008063154
_n51_wifi_core_code_fffffff008063154:
// 0xfffffff008063154: ldr x1, [x20, #0x50]
ldr x1, [x20, #0x50]
.globl _n51_wifi_core_code_fffffff008063158
_n51_wifi_core_code_fffffff008063158:
// 0xfffffff008063158: add x2, x20, #0x30
add x2, x20, #0x30
.globl _n51_wifi_core_code_fffffff00806315c
_n51_wifi_core_code_fffffff00806315c:
// 0xfffffff00806315c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008063160
_n51_wifi_core_code_fffffff008063160:
// 0xfffffff008063160: str w0, [x20, #0x58]
str w0, [x20, #0x58]
.globl _n51_wifi_core_code_fffffff008063164
_n51_wifi_core_code_fffffff008063164:
// 0xfffffff008063164: ldr x21, [x19, #0x18]
ldr x21, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008063168
_n51_wifi_core_code_fffffff008063168:
// 0xfffffff008063168: str w23, [x20, #0x60]
str w23, [x20, #0x60]
.globl _n51_wifi_core_code_fffffff00806316c
_n51_wifi_core_code_fffffff00806316c:
// 0xfffffff00806316c: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff008063170
_n51_wifi_core_code_fffffff008063170:
// 0xfffffff008063170: str x0, [x20, #0x78]
str x0, [x20, #0x78]
.globl _n51_wifi_core_code_fffffff008063174
_n51_wifi_core_code_fffffff008063174:
// 0xfffffff008063174: ldr w8, [x20, #0x64]
ldr w8, [x20, #0x64]
.globl _n51_wifi_core_code_fffffff008063178
_n51_wifi_core_code_fffffff008063178:
// 0xfffffff008063178: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00806317c
_n51_wifi_core_code_fffffff00806317c:
// 0xfffffff00806317c: b.ne #0xfffffff0080631a0
b.ne _n51_wifi_core_code_fffffff0080631a0
.globl _n51_wifi_core_code_fffffff008063180
_n51_wifi_core_code_fffffff008063180:
// 0xfffffff008063180: ldr x8, [x20, #0x40]
ldr x8, [x20, #0x40]
.globl _n51_wifi_core_code_fffffff008063184
_n51_wifi_core_code_fffffff008063184:
// 0xfffffff008063184: cbz x8, #0xfffffff0080631a0
cbz x8, _n51_wifi_core_code_fffffff0080631a0
.globl _n51_wifi_core_code_fffffff008063188
_n51_wifi_core_code_fffffff008063188:
// 0xfffffff008063188: ldr x0, [x20, #0x48]
ldr x0, [x20, #0x48]
.globl _n51_wifi_core_code_fffffff00806318c
_n51_wifi_core_code_fffffff00806318c:
// 0xfffffff00806318c: cbz x0, #0xfffffff0080631a0
cbz x0, _n51_wifi_core_code_fffffff0080631a0
.globl _n51_wifi_core_code_fffffff008063190
_n51_wifi_core_code_fffffff008063190:
// 0xfffffff008063190: ldr x1, [x20, #0x50]
ldr x1, [x20, #0x50]
.globl _n51_wifi_core_code_fffffff008063194
_n51_wifi_core_code_fffffff008063194:
// 0xfffffff008063194: ldr w2, [x20, #0x58]
ldr w2, [x20, #0x58]
.globl _n51_wifi_core_code_fffffff008063198
_n51_wifi_core_code_fffffff008063198:
// 0xfffffff008063198: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806319c
_n51_wifi_core_code_fffffff00806319c:
// 0xfffffff00806319c: b #0xfffffff0080631b8
b _n51_wifi_core_code_fffffff0080631b8
.globl _n51_wifi_core_code_fffffff0080631a0
_n51_wifi_core_code_fffffff0080631a0:
// 0xfffffff0080631a0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff0080631a4
_n51_wifi_core_code_fffffff0080631a4:
// 0xfffffff0080631a4: ldr x8, [x8, #0x100]
ldr x8, [x8, #264]
.globl _n51_wifi_core_code_fffffff0080631a8
_n51_wifi_core_code_fffffff0080631a8:
// 0xfffffff0080631a8: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff0080631ac
_n51_wifi_core_code_fffffff0080631ac:
// 0xfffffff0080631ac: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080631b0
_n51_wifi_core_code_fffffff0080631b0:
// 0xfffffff0080631b0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080631b4
_n51_wifi_core_code_fffffff0080631b4:
// 0xfffffff0080631b4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080631b8
_n51_wifi_core_code_fffffff0080631b8:
// 0xfffffff0080631b8: str w24, [x20, #0x60]
str w24, [x20, #0x60]
.globl _n51_wifi_core_code_fffffff0080631bc
_n51_wifi_core_code_fffffff0080631bc:
// 0xfffffff0080631bc: ldr w8, [x20, #0x64]
ldr w8, [x20, #0x64]
.globl _n51_wifi_core_code_fffffff0080631c0
_n51_wifi_core_code_fffffff0080631c0:
// 0xfffffff0080631c0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080631c4
_n51_wifi_core_code_fffffff0080631c4:
// 0xfffffff0080631c4: b.ne #0xfffffff0080631d4
b.ne _n51_wifi_core_code_fffffff0080631d4
.globl _n51_wifi_core_code_fffffff0080631c8
_n51_wifi_core_code_fffffff0080631c8:
// 0xfffffff0080631c8: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff0080631cc
_n51_wifi_core_code_fffffff0080631cc:
// 0xfffffff0080631cc: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080631d0
_n51_wifi_core_code_fffffff0080631d0:
// 0xfffffff0080631d0: bl #0xfffffff0080532ac
bl _n51_wifi_core_code_fffffff0080532ac
.globl _n51_wifi_core_code_fffffff0080631d4
_n51_wifi_core_code_fffffff0080631d4:
// 0xfffffff0080631d4: ldr x0, [x19, #0x40]
ldr x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff0080631d8
_n51_wifi_core_code_fffffff0080631d8:
// 0xfffffff0080631d8: bl #0xfffffff007754abc
bl _lck_mtx_lock
.globl _n51_wifi_core_code_fffffff0080631dc
_n51_wifi_core_code_fffffff0080631dc:
// 0xfffffff0080631dc: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff0080631e0
_n51_wifi_core_code_fffffff0080631e0:
// 0xfffffff0080631e0: str x0, [x19, #0x58]
str x0, [x19, #0x58]
.globl _n51_wifi_core_code_fffffff0080631e4
_n51_wifi_core_code_fffffff0080631e4:
// 0xfffffff0080631e4: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff0080631e8
_n51_wifi_core_code_fffffff0080631e8:
// 0xfffffff0080631e8: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff0080631ec
_n51_wifi_core_code_fffffff0080631ec:
// 0xfffffff0080631ec: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff0080631f0
_n51_wifi_core_code_fffffff0080631f0:
// 0xfffffff0080631f0: ldr x0, [x19, #0x40]
ldr x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff0080631f4
_n51_wifi_core_code_fffffff0080631f4:
// 0xfffffff0080631f4: bl #0xfffffff0077558d0
bl _lck_mtx_unlock
.globl _n51_wifi_core_code_fffffff0080631f8
_n51_wifi_core_code_fffffff0080631f8:
// 0xfffffff0080631f8: cbnz x20, #0xfffffff008063144
cbnz x20, _n51_wifi_core_code_fffffff008063144
.globl _n51_wifi_core_code_fffffff0080631fc
_n51_wifi_core_code_fffffff0080631fc:
// 0xfffffff0080631fc: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063200
_n51_wifi_core_code_fffffff008063200:
// 0xfffffff008063200: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063204
_n51_wifi_core_code_fffffff008063204:
// 0xfffffff008063204: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063208
_n51_wifi_core_code_fffffff008063208:
// 0xfffffff008063208: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff00806320c
_n51_wifi_core_code_fffffff00806320c:
// 0xfffffff00806320c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008063210
_n51_wifi_core_code_fffffff008063210:
// 0xfffffff008063210: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008063214
_n51_wifi_core_code_fffffff008063214:
// 0xfffffff008063214: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008063218
_n51_wifi_core_code_fffffff008063218:
// 0xfffffff008063218: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00806321c
_n51_wifi_core_code_fffffff00806321c:
// 0xfffffff00806321c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063220
_n51_wifi_core_code_fffffff008063220:
// 0xfffffff008063220: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008063224
_n51_wifi_core_code_fffffff008063224:
// 0xfffffff008063224: mov w0, #0x60
mov w0, #0x60
.globl _n51_wifi_core_code_fffffff008063228
_n51_wifi_core_code_fffffff008063228:
// 0xfffffff008063228: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff00806322c
_n51_wifi_core_code_fffffff00806322c:
// 0xfffffff00806322c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008063230
_n51_wifi_core_code_fffffff008063230:
// 0xfffffff008063230: adrp x20, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008063234
_n51_wifi_core_code_fffffff008063234:
// 0xfffffff008063234: add x20, x20, #0xc90
adrp x20, _n51_wifi_core_data_fffffff0088e4c90@PAGE
add x20, x20, _n51_wifi_core_data_fffffff0088e4c90@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063238
_n51_wifi_core_code_fffffff008063238:
// 0xfffffff008063238: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00806323c
_n51_wifi_core_code_fffffff00806323c:
// 0xfffffff00806323c: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008063240
_n51_wifi_core_code_fffffff008063240:
// 0xfffffff008063240: adrp x8, #0xfffffff007488000
nop
.globl _n51_wifi_core_code_fffffff008063244
_n51_wifi_core_code_fffffff008063244:
// 0xfffffff008063244: add x8, x8, #0xde0
adrp x8, N51_WLAN_TASKMASTER_VTABLE@PAGE
add x8, x8, N51_WLAN_TASKMASTER_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063248
_n51_wifi_core_code_fffffff008063248:
// 0xfffffff008063248: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00806324c
_n51_wifi_core_code_fffffff00806324c:
// 0xfffffff00806324c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008063250
_n51_wifi_core_code_fffffff008063250:
// 0xfffffff008063250: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008063254
_n51_wifi_core_code_fffffff008063254:
// 0xfffffff008063254: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff008063258
_n51_wifi_core_code_fffffff008063258:
// 0xfffffff008063258: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806325c
_n51_wifi_core_code_fffffff00806325c:
// 0xfffffff00806325c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063260
_n51_wifi_core_code_fffffff008063260:
// 0xfffffff008063260: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008063264
_n51_wifi_core_code_fffffff008063264:
// 0xfffffff008063264: ret 
ret 
.globl _n51_wifi_core_code_fffffff008063268
_n51_wifi_core_code_fffffff008063268:
// 0xfffffff008063268: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff00806326c
_n51_wifi_core_code_fffffff00806326c:
// 0xfffffff00806326c: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008063270
_n51_wifi_core_code_fffffff008063270:
// 0xfffffff008063270: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008063274
_n51_wifi_core_code_fffffff008063274:
// 0xfffffff008063274: add x0, x0, #0xc68
adrp x0, _n51_wifi_core_data_fffffff0088e4c68@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4c68@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063278
_n51_wifi_core_code_fffffff008063278:
// 0xfffffff008063278: adrp x1, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff00806327c
_n51_wifi_core_code_fffffff00806327c:
// 0xfffffff00806327c: add x1, x1, #0x8a9
adrp x1, L_n51_taskmaster_string_fffffff00725a8a9@PAGE
add x1, x1, L_n51_taskmaster_string_fffffff00725a8a9@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063280
_n51_wifi_core_code_fffffff008063280:
// 0xfffffff008063280: adrp x2, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff008063284
_n51_wifi_core_code_fffffff008063284:
// 0xfffffff008063284: add x2, x2, #0x770
adrp x2, __ZN9IOCommand10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN9IOCommand10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008063288
_n51_wifi_core_code_fffffff008063288:
// 0xfffffff008063288: mov w3, #0x80
mov w3, #0x80
.globl _n51_wifi_core_code_fffffff00806328c
_n51_wifi_core_code_fffffff00806328c:
// 0xfffffff00806328c: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff008063290
_n51_wifi_core_code_fffffff008063290:
// 0xfffffff008063290: adrp x8, #0xfffffff007488000
nop
.globl _n51_wifi_core_code_fffffff008063294
_n51_wifi_core_code_fffffff008063294:
// 0xfffffff008063294: add x8, x8, #0xd60
adrp x8, N51_WLAN_WORKORDER_META_VTABLE@PAGE
add x8, x8, N51_WLAN_WORKORDER_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063298
_n51_wifi_core_code_fffffff008063298:
// 0xfffffff008063298: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00806329c
_n51_wifi_core_code_fffffff00806329c:
// 0xfffffff00806329c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff0080632a0
_n51_wifi_core_code_fffffff0080632a0:
// 0xfffffff0080632a0: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff0080632a4
_n51_wifi_core_code_fffffff0080632a4:
// 0xfffffff0080632a4: add x0, x0, #0xc90
adrp x0, _n51_wifi_core_data_fffffff0088e4c90@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4c90@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080632a8
_n51_wifi_core_code_fffffff0080632a8:
// 0xfffffff0080632a8: adrp x1, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff0080632ac
_n51_wifi_core_code_fffffff0080632ac:
// 0xfffffff0080632ac: add x1, x1, #0x8bf
adrp x1, L_n51_taskmaster_string_fffffff00725a8bf@PAGE
add x1, x1, L_n51_taskmaster_string_fffffff00725a8bf@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080632b0
_n51_wifi_core_code_fffffff0080632b0:
// 0xfffffff0080632b0: adrp x2, #0xfffffff0088dc000
nop
.globl _n51_wifi_core_code_fffffff0080632b4
_n51_wifi_core_code_fffffff0080632b4:
// 0xfffffff0080632b4: add x2, x2, #0x670
adrp x2, __ZN8OSObject10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN8OSObject10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080632b8
_n51_wifi_core_code_fffffff0080632b8:
// 0xfffffff0080632b8: mov w3, #0x60
mov w3, #0x60
.globl _n51_wifi_core_code_fffffff0080632bc
_n51_wifi_core_code_fffffff0080632bc:
// 0xfffffff0080632bc: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff0080632c0
_n51_wifi_core_code_fffffff0080632c0:
// 0xfffffff0080632c0: adrp x8, #0xfffffff007488000
nop
.globl _n51_wifi_core_code_fffffff0080632c4
_n51_wifi_core_code_fffffff0080632c4:
// 0xfffffff0080632c4: add x8, x8, #0xe70
adrp x8, N51_WLAN_TASKMASTER_META_VTABLE@PAGE
add x8, x8, N51_WLAN_TASKMASTER_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080632c8
_n51_wifi_core_code_fffffff0080632c8:
// 0xfffffff0080632c8: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff0080632cc
_n51_wifi_core_code_fffffff0080632cc:
// 0xfffffff0080632cc: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff0080632d0
_n51_wifi_core_code_fffffff0080632d0:
// 0xfffffff0080632d0: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff0080632d4
_n51_wifi_core_code_fffffff0080632d4:
// 0xfffffff0080632d4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080632d8
_n51_wifi_core_code_fffffff0080632d8:
// 0xfffffff0080632d8: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff0080632dc
_n51_wifi_core_code_fffffff0080632dc:
// 0xfffffff0080632dc: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff0080632e0
_n51_wifi_core_code_fffffff0080632e0:
// 0xfffffff0080632e0: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff0080632e4
_n51_wifi_core_code_fffffff0080632e4:
// 0xfffffff0080632e4: add x0, x0, #0xc90
adrp x0, _n51_wifi_core_data_fffffff0088e4c90@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4c90@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080632e8
_n51_wifi_core_code_fffffff0080632e8:
// 0xfffffff0080632e8: bl #0xfffffff007bd97b4
bl __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff0080632ec
_n51_wifi_core_code_fffffff0080632ec:
// 0xfffffff0080632ec: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff0080632f0
_n51_wifi_core_code_fffffff0080632f0:
// 0xfffffff0080632f0: add x0, x0, #0xc68
adrp x0, _n51_wifi_core_data_fffffff0088e4c68@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4c68@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080632f4
_n51_wifi_core_code_fffffff0080632f4:
// 0xfffffff0080632f4: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff0080632f8
_n51_wifi_core_code_fffffff0080632f8:
// 0xfffffff0080632f8: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff0080632fc
_n51_wifi_core_code_fffffff0080632fc:
// 0xfffffff0080632fc: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008063300
_n51_wifi_core_code_fffffff008063300:
// 0xfffffff008063300: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063304
_n51_wifi_core_code_fffffff008063304:
// 0xfffffff008063304: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063308
_n51_wifi_core_code_fffffff008063308:
// 0xfffffff008063308: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00806330c
_n51_wifi_core_code_fffffff00806330c:
// 0xfffffff00806330c: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008063310
_n51_wifi_core_code_fffffff008063310:
// 0xfffffff008063310: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008063314
_n51_wifi_core_code_fffffff008063314:
// 0xfffffff008063314: mov w0, #0x60
mov w0, #0x60
.globl _n51_wifi_core_code_fffffff008063318
_n51_wifi_core_code_fffffff008063318:
// 0xfffffff008063318: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff00806331c
_n51_wifi_core_code_fffffff00806331c:
// 0xfffffff00806331c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008063320
_n51_wifi_core_code_fffffff008063320:
// 0xfffffff008063320: adrp x22, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008063324
_n51_wifi_core_code_fffffff008063324:
// 0xfffffff008063324: add x22, x22, #0xc90
adrp x22, _n51_wifi_core_data_fffffff0088e4c90@PAGE
add x22, x22, _n51_wifi_core_data_fffffff0088e4c90@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063328
_n51_wifi_core_code_fffffff008063328:
// 0xfffffff008063328: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00806332c
_n51_wifi_core_code_fffffff00806332c:
// 0xfffffff00806332c: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008063330
_n51_wifi_core_code_fffffff008063330:
// 0xfffffff008063330: adrp x8, #0xfffffff007488000
nop
.globl _n51_wifi_core_code_fffffff008063334
_n51_wifi_core_code_fffffff008063334:
// 0xfffffff008063334: add x8, x8, #0xde0
adrp x8, N51_WLAN_TASKMASTER_VTABLE@PAGE
add x8, x8, N51_WLAN_TASKMASTER_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008063338
_n51_wifi_core_code_fffffff008063338:
// 0xfffffff008063338: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00806333c
_n51_wifi_core_code_fffffff00806333c:
// 0xfffffff00806333c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008063340
_n51_wifi_core_code_fffffff008063340:
// 0xfffffff008063340: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008063344
_n51_wifi_core_code_fffffff008063344:
// 0xfffffff008063344: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff008063348
_n51_wifi_core_code_fffffff008063348:
// 0xfffffff008063348: cbz x19, #0xfffffff00806337c
cbz x19, _n51_wifi_core_code_fffffff00806337c
.globl _n51_wifi_core_code_fffffff00806334c
_n51_wifi_core_code_fffffff00806334c:
// 0xfffffff00806334c: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008063350
_n51_wifi_core_code_fffffff008063350:
// 0xfffffff008063350: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff008063354
_n51_wifi_core_code_fffffff008063354:
// 0xfffffff008063354: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff008063358
_n51_wifi_core_code_fffffff008063358:
// 0xfffffff008063358: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806335c
_n51_wifi_core_code_fffffff00806335c:
// 0xfffffff00806335c: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008063360
_n51_wifi_core_code_fffffff008063360:
// 0xfffffff008063360: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008063364
_n51_wifi_core_code_fffffff008063364:
// 0xfffffff008063364: tbnz w0, #0, #0xfffffff00806337c
tbnz w0, #0, _n51_wifi_core_code_fffffff00806337c
.globl _n51_wifi_core_code_fffffff008063368
_n51_wifi_core_code_fffffff008063368:
// 0xfffffff008063368: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00806336c
_n51_wifi_core_code_fffffff00806336c:
// 0xfffffff00806336c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008063370
_n51_wifi_core_code_fffffff008063370:
// 0xfffffff008063370: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008063374
_n51_wifi_core_code_fffffff008063374:
// 0xfffffff008063374: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008063378
_n51_wifi_core_code_fffffff008063378:
// 0xfffffff008063378: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff00806337c
_n51_wifi_core_code_fffffff00806337c:
// 0xfffffff00806337c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008063380
_n51_wifi_core_code_fffffff008063380:
// 0xfffffff008063380: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063384
_n51_wifi_core_code_fffffff008063384:
// 0xfffffff008063384: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063388
_n51_wifi_core_code_fffffff008063388:
// 0xfffffff008063388: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff00806338c
_n51_wifi_core_code_fffffff00806338c:
// 0xfffffff00806338c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008063390
_n51_wifi_core_code_fffffff008063390:
// 0xfffffff008063390: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff008063394
_n51_wifi_core_code_fffffff008063394:
// 0xfffffff008063394: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063398
_n51_wifi_core_code_fffffff008063398:
// 0xfffffff008063398: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00806339c
_n51_wifi_core_code_fffffff00806339c:
// 0xfffffff00806339c: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080633a0
_n51_wifi_core_code_fffffff0080633a0:
// 0xfffffff0080633a0: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080633a4
_n51_wifi_core_code_fffffff0080633a4:
// 0xfffffff0080633a4: mov x21, x3
mov x21, x3
.globl _n51_wifi_core_code_fffffff0080633a8
_n51_wifi_core_code_fffffff0080633a8:
// 0xfffffff0080633a8: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff0080633ac
_n51_wifi_core_code_fffffff0080633ac:
// 0xfffffff0080633ac: mov x23, x1
mov x23, x1
.globl _n51_wifi_core_code_fffffff0080633b0
_n51_wifi_core_code_fffffff0080633b0:
// 0xfffffff0080633b0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080633b4
_n51_wifi_core_code_fffffff0080633b4:
// 0xfffffff0080633b4: ldr x0, [x0, #0x20]
ldr x0, [x0, #0x20]
.globl _n51_wifi_core_code_fffffff0080633b8
_n51_wifi_core_code_fffffff0080633b8:
// 0xfffffff0080633b8: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff0080633bc
_n51_wifi_core_code_fffffff0080633bc:
// 0xfffffff0080633bc: cbz x0, #0xfffffff0080633f8
cbz x0, _n51_wifi_core_code_fffffff0080633f8
.globl _n51_wifi_core_code_fffffff0080633c0
_n51_wifi_core_code_fffffff0080633c0:
// 0xfffffff0080633c0: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff0080633c4
_n51_wifi_core_code_fffffff0080633c4:
// 0xfffffff0080633c4: mov w5, #1
mov w5, #1
.globl _n51_wifi_core_code_fffffff0080633c8
_n51_wifi_core_code_fffffff0080633c8:
// 0xfffffff0080633c8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080633cc
_n51_wifi_core_code_fffffff0080633cc:
// 0xfffffff0080633cc: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080633d0
_n51_wifi_core_code_fffffff0080633d0:
// 0xfffffff0080633d0: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff0080633d4
_n51_wifi_core_code_fffffff0080633d4:
// 0xfffffff0080633d4: mov x3, x22
mov x3, x22
.globl _n51_wifi_core_code_fffffff0080633d8
_n51_wifi_core_code_fffffff0080633d8:
// 0xfffffff0080633d8: mov x4, x21
mov x4, x21
.globl _n51_wifi_core_code_fffffff0080633dc
_n51_wifi_core_code_fffffff0080633dc:
// 0xfffffff0080633dc: bl #0xfffffff008063418
bl _n51_wifi_core_code_fffffff008063418
.globl _n51_wifi_core_code_fffffff0080633e0
_n51_wifi_core_code_fffffff0080633e0:
// 0xfffffff0080633e0: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080633e4
_n51_wifi_core_code_fffffff0080633e4:
// 0xfffffff0080633e4: cbz w0, #0xfffffff008063400
cbz w0, _n51_wifi_core_code_fffffff008063400
.globl _n51_wifi_core_code_fffffff0080633e8
_n51_wifi_core_code_fffffff0080633e8:
// 0xfffffff0080633e8: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff0080633ec
_n51_wifi_core_code_fffffff0080633ec:
// 0xfffffff0080633ec: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080633f0
_n51_wifi_core_code_fffffff0080633f0:
// 0xfffffff0080633f0: bl #0xfffffff0080532ac
bl _n51_wifi_core_code_fffffff0080532ac
.globl _n51_wifi_core_code_fffffff0080633f4
_n51_wifi_core_code_fffffff0080633f4:
// 0xfffffff0080633f4: b #0xfffffff008063400
b _n51_wifi_core_code_fffffff008063400
.globl _n51_wifi_core_code_fffffff0080633f8
_n51_wifi_core_code_fffffff0080633f8:
// 0xfffffff0080633f8: mov w21, #0x2be
mov w21, #0x2be
.globl _n51_wifi_core_code_fffffff0080633fc
_n51_wifi_core_code_fffffff0080633fc:
// 0xfffffff0080633fc: movk w21, #0xe000, lsl #16
movk w21, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff008063400
_n51_wifi_core_code_fffffff008063400:
// 0xfffffff008063400: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008063404
_n51_wifi_core_code_fffffff008063404:
// 0xfffffff008063404: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063408
_n51_wifi_core_code_fffffff008063408:
// 0xfffffff008063408: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00806340c
_n51_wifi_core_code_fffffff00806340c:
// 0xfffffff00806340c: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063410
_n51_wifi_core_code_fffffff008063410:
// 0xfffffff008063410: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff008063414
_n51_wifi_core_code_fffffff008063414:
// 0xfffffff008063414: ret 
ret 
.globl _n51_wifi_core_code_fffffff008063418
_n51_wifi_core_code_fffffff008063418:
// 0xfffffff008063418: stp x26, x25, [sp, #-0x50]!
stp x26, x25, [sp, #-0x50]!
.globl _n51_wifi_core_code_fffffff00806341c
_n51_wifi_core_code_fffffff00806341c:
// 0xfffffff00806341c: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063420
_n51_wifi_core_code_fffffff008063420:
// 0xfffffff008063420: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063424
_n51_wifi_core_code_fffffff008063424:
// 0xfffffff008063424: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008063428
_n51_wifi_core_code_fffffff008063428:
// 0xfffffff008063428: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00806342c
_n51_wifi_core_code_fffffff00806342c:
// 0xfffffff00806342c: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff008063430
_n51_wifi_core_code_fffffff008063430:
// 0xfffffff008063430: mov x21, x5
mov x21, x5
.globl _n51_wifi_core_code_fffffff008063434
_n51_wifi_core_code_fffffff008063434:
// 0xfffffff008063434: mov x23, x4
mov x23, x4
.globl _n51_wifi_core_code_fffffff008063438
_n51_wifi_core_code_fffffff008063438:
// 0xfffffff008063438: mov x22, x3
mov x22, x3
.globl _n51_wifi_core_code_fffffff00806343c
_n51_wifi_core_code_fffffff00806343c:
// 0xfffffff00806343c: mov x24, x2
mov x24, x2
.globl _n51_wifi_core_code_fffffff008063440
_n51_wifi_core_code_fffffff008063440:
// 0xfffffff008063440: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008063444
_n51_wifi_core_code_fffffff008063444:
// 0xfffffff008063444: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008063448
_n51_wifi_core_code_fffffff008063448:
// 0xfffffff008063448: add x0, x0, #0x28
add x0, x0, #0x28
.globl _n51_wifi_core_code_fffffff00806344c
_n51_wifi_core_code_fffffff00806344c:
// 0xfffffff00806344c: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_core_code_fffffff008063450
_n51_wifi_core_code_fffffff008063450:
// 0xfffffff008063450: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff008063454
_n51_wifi_core_code_fffffff008063454:
// 0xfffffff008063454: str wzr, [x20, #0x60]
str wzr, [x20, #0x60]
.globl _n51_wifi_core_code_fffffff008063458
_n51_wifi_core_code_fffffff008063458:
// 0xfffffff008063458: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff00806345c
_n51_wifi_core_code_fffffff00806345c:
// 0xfffffff00806345c: str x0, [x20, #0x68]
str x0, [x20, #0x68]
.globl _n51_wifi_core_code_fffffff008063460
_n51_wifi_core_code_fffffff008063460:
// 0xfffffff008063460: str w25, [x20, #0x5c]
str w25, [x20, #0x5c]
.globl _n51_wifi_core_code_fffffff008063464
_n51_wifi_core_code_fffffff008063464:
// 0xfffffff008063464: ldp q0, q1, [x24]
ldp q0, q1, [x24]
.globl _n51_wifi_core_code_fffffff008063468
_n51_wifi_core_code_fffffff008063468:
// 0xfffffff008063468: stp q0, q1, [x20, #0x20]
stp q0, q1, [x20, #0x20]
.globl _n51_wifi_core_code_fffffff00806346c
_n51_wifi_core_code_fffffff00806346c:
// 0xfffffff00806346c: str x23, [x20, #0x50]
str x23, [x20, #0x50]
.globl _n51_wifi_core_code_fffffff008063470
_n51_wifi_core_code_fffffff008063470:
// 0xfffffff008063470: add x0, x20, #0x40
add x0, x20, #0x40
.globl _n51_wifi_core_code_fffffff008063474
_n51_wifi_core_code_fffffff008063474:
// 0xfffffff008063474: cbz x22, #0xfffffff008063484
cbz x22, _n51_wifi_core_code_fffffff008063484
.globl _n51_wifi_core_code_fffffff008063478
_n51_wifi_core_code_fffffff008063478:
// 0xfffffff008063478: ldr q0, [x22]
ldr q0, [x22]
.globl _n51_wifi_core_code_fffffff00806347c
_n51_wifi_core_code_fffffff00806347c:
// 0xfffffff00806347c: str q0, [x0]
str q0, [x0]
.globl _n51_wifi_core_code_fffffff008063480
_n51_wifi_core_code_fffffff008063480:
// 0xfffffff008063480: b #0xfffffff00806348c
b _n51_wifi_core_code_fffffff00806348c
.globl _n51_wifi_core_code_fffffff008063484
_n51_wifi_core_code_fffffff008063484:
// 0xfffffff008063484: mov w1, #0x10
mov w1, #0x10
.globl _n51_wifi_core_code_fffffff008063488
_n51_wifi_core_code_fffffff008063488:
// 0xfffffff008063488: bl #0xfffffff0075996c0
bl _bzero
.globl _n51_wifi_core_code_fffffff00806348c
_n51_wifi_core_code_fffffff00806348c:
// 0xfffffff00806348c: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008063490
_n51_wifi_core_code_fffffff008063490:
// 0xfffffff008063490: stp w8, w21, [x20, #0x60]
stp w8, w21, [x20, #0x60]
.globl _n51_wifi_core_code_fffffff008063494
_n51_wifi_core_code_fffffff008063494:
// 0xfffffff008063494: ldr x0, [x19, #0x40]
ldr x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff008063498
_n51_wifi_core_code_fffffff008063498:
// 0xfffffff008063498: bl #0xfffffff007754abc
bl _lck_mtx_lock
.globl _n51_wifi_core_code_fffffff00806349c
_n51_wifi_core_code_fffffff00806349c:
// 0xfffffff00806349c: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff0080634a0
_n51_wifi_core_code_fffffff0080634a0:
// 0xfffffff0080634a0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080634a4
_n51_wifi_core_code_fffffff0080634a4:
// 0xfffffff0080634a4: bl #0xfffffff0080532ac
bl _n51_wifi_core_code_fffffff0080532ac
.globl _n51_wifi_core_code_fffffff0080634a8
_n51_wifi_core_code_fffffff0080634a8:
// 0xfffffff0080634a8: tbz w0, #0, #0xfffffff0080634e8
tbz w0, #0, _n51_wifi_core_code_fffffff0080634e8
.globl _n51_wifi_core_code_fffffff0080634ac
_n51_wifi_core_code_fffffff0080634ac:
// 0xfffffff0080634ac: ldr x8, [x19, #0x30]
ldr x8, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff0080634b0
_n51_wifi_core_code_fffffff0080634b0:
// 0xfffffff0080634b0: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff0080634b4
_n51_wifi_core_code_fffffff0080634b4:
// 0xfffffff0080634b4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080634b8
_n51_wifi_core_code_fffffff0080634b8:
// 0xfffffff0080634b8: b.ne #0xfffffff0080634d8
b.ne _n51_wifi_core_code_fffffff0080634d8
.globl _n51_wifi_core_code_fffffff0080634bc
_n51_wifi_core_code_fffffff0080634bc:
// 0xfffffff0080634bc: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff0080634c0
_n51_wifi_core_code_fffffff0080634c0:
// 0xfffffff0080634c0: str x0, [x19, #0x50]
str x0, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff0080634c4
_n51_wifi_core_code_fffffff0080634c4:
// 0xfffffff0080634c4: ldr x0, [x19, #0x38]
ldr x0, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff0080634c8
_n51_wifi_core_code_fffffff0080634c8:
// 0xfffffff0080634c8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080634cc
_n51_wifi_core_code_fffffff0080634cc:
// 0xfffffff0080634cc: ldr x8, [x8, #0xe8]
ldr x8, [x8, #240]
.globl _n51_wifi_core_code_fffffff0080634d0
_n51_wifi_core_code_fffffff0080634d0:
// 0xfffffff0080634d0: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff0080634d4
_n51_wifi_core_code_fffffff0080634d4:
// 0xfffffff0080634d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080634d8
_n51_wifi_core_code_fffffff0080634d8:
// 0xfffffff0080634d8: ldr x0, [x19, #0x40]
ldr x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff0080634dc
_n51_wifi_core_code_fffffff0080634dc:
// 0xfffffff0080634dc: bl #0xfffffff0077558d0
bl _lck_mtx_unlock
.globl _n51_wifi_core_code_fffffff0080634e0
_n51_wifi_core_code_fffffff0080634e0:
// 0xfffffff0080634e0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080634e4
_n51_wifi_core_code_fffffff0080634e4:
// 0xfffffff0080634e4: b #0xfffffff008063504
b _n51_wifi_core_code_fffffff008063504
.globl _n51_wifi_core_code_fffffff0080634e8
_n51_wifi_core_code_fffffff0080634e8:
// 0xfffffff0080634e8: ldr w8, [x19, #0x48]
ldr w8, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff0080634ec
_n51_wifi_core_code_fffffff0080634ec:
// 0xfffffff0080634ec: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff0080634f0
_n51_wifi_core_code_fffffff0080634f0:
// 0xfffffff0080634f0: str w8, [x19, #0x48]
str w8, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff0080634f4
_n51_wifi_core_code_fffffff0080634f4:
// 0xfffffff0080634f4: ldr x0, [x19, #0x40]
ldr x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff0080634f8
_n51_wifi_core_code_fffffff0080634f8:
// 0xfffffff0080634f8: bl #0xfffffff0077558d0
bl _lck_mtx_unlock
.globl _n51_wifi_core_code_fffffff0080634fc
_n51_wifi_core_code_fffffff0080634fc:
// 0xfffffff0080634fc: mov w0, #0x2db
mov w0, #0x2db
.globl _n51_wifi_core_code_fffffff008063500
_n51_wifi_core_code_fffffff008063500:
// 0xfffffff008063500: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff008063504
_n51_wifi_core_code_fffffff008063504:
// 0xfffffff008063504: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008063508
_n51_wifi_core_code_fffffff008063508:
// 0xfffffff008063508: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00806350c
_n51_wifi_core_code_fffffff00806350c:
// 0xfffffff00806350c: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008063510
_n51_wifi_core_code_fffffff008063510:
// 0xfffffff008063510: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063514
_n51_wifi_core_code_fffffff008063514:
// 0xfffffff008063514: ldp x26, x25, [sp], #0x50
ldp x26, x25, [sp], #0x50
.globl _n51_wifi_core_code_fffffff008063518
_n51_wifi_core_code_fffffff008063518:
// 0xfffffff008063518: ret 
ret 
.globl _n51_wifi_core_code_fffffff00806351c
_n51_wifi_core_code_fffffff00806351c:
// 0xfffffff00806351c: udf #0
udf #0
#include "NativeWiFiTaskmasterTables.inc"
.section __DATA,__data
.p2align 3
.globl _n51_wifi_core_data_fffffff0088e4c68
_n51_wifi_core_data_fffffff0088e4c68:
.space 40
.globl _n51_wifi_core_data_fffffff0088e4c90
_n51_wifi_core_data_fffffff0088e4c90:
.space 40
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff008063268
.section __DATA_CONST,__mod_term_func,mod_term_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff0080632d8
.section __TEXT,__cstring,cstring_literals
L_n51_taskmaster_string_fffffff0072139a0:
.byte 37,115,58,58,37,115,40,41,32,102,97,105,108,101,100,32,116,111,32,99,114,101,97,116,101,32,95,108,111,99,107,10,0
L_n51_taskmaster_string_fffffff00725a898:
.byte 105,110,105,116,87,105,116,104,87,111,114,107,108,111,111,112,0
L_n51_taskmaster_string_fffffff00725a8a9:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,87,111,114,107,79,114,100,101,114,0
L_n51_taskmaster_string_fffffff00725a8bf:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,84,97,115,107,109,97,115,116,101,114,0
