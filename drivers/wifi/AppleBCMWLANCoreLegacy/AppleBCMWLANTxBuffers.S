/* Apple Inc. N51 16H88 TxBuffer and TxCommandBuffer; original72/96-byte layouts. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff008032b80
_n51_wifi_core_code_fffffff008032b80:
// 0xfffffff008032b80: b #0xfffffff007c712ec
b __ZN9IOCommandD2Ev
.globl _n51_wifi_core_code_fffffff008032b84
_n51_wifi_core_code_fffffff008032b84:
// 0xfffffff008032b84: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008032b88
_n51_wifi_core_code_fffffff008032b88:
// 0xfffffff008032b88: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008032b8c
_n51_wifi_core_code_fffffff008032b8c:
// 0xfffffff008032b8c: bl #0xfffffff007c712ec
bl __ZN9IOCommandD2Ev
.globl _n51_wifi_core_code_fffffff008032b90
_n51_wifi_core_code_fffffff008032b90:
// 0xfffffff008032b90: mov w1, #0x48
mov w1, #0x48
.globl _n51_wifi_core_code_fffffff008032b94
_n51_wifi_core_code_fffffff008032b94:
// 0xfffffff008032b94: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008032b98
_n51_wifi_core_code_fffffff008032b98:
// 0xfffffff008032b98: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_core_code_fffffff008032b9c
_n51_wifi_core_code_fffffff008032b9c:
// 0xfffffff008032b9c: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008032ba0
_n51_wifi_core_code_fffffff008032ba0:
// 0xfffffff008032ba0: add x0, x0, #0x930
adrp x0, _n51_wifi_core_data_fffffff0088e4930@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4930@PAGEOFF
.globl _n51_wifi_core_code_fffffff008032ba4
_n51_wifi_core_code_fffffff008032ba4:
// 0xfffffff008032ba4: ret 
ret 
.globl _n51_wifi_core_code_fffffff008032ba8
_n51_wifi_core_code_fffffff008032ba8:
// 0xfffffff008032ba8: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008032bac
_n51_wifi_core_code_fffffff008032bac:
// 0xfffffff008032bac: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008032bb0
_n51_wifi_core_code_fffffff008032bb0:
// 0xfffffff008032bb0: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008032bb4
_n51_wifi_core_code_fffffff008032bb4:
// 0xfffffff008032bb4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008032bb8
_n51_wifi_core_code_fffffff008032bb8:
// 0xfffffff008032bb8: str xzr, [x0, #0x28]
str xzr, [x0, #0x28]
.globl _n51_wifi_core_code_fffffff008032bbc
_n51_wifi_core_code_fffffff008032bbc:
// 0xfffffff008032bbc: ldr x0, [x0, #0x20]
ldr x0, [x0, #0x20]
.globl _n51_wifi_core_code_fffffff008032bc0
_n51_wifi_core_code_fffffff008032bc0:
// 0xfffffff008032bc0: cbz x0, #0xfffffff008032be8
cbz x0, _n51_wifi_core_code_fffffff008032be8
.globl _n51_wifi_core_code_fffffff008032bc4
_n51_wifi_core_code_fffffff008032bc4:
// 0xfffffff008032bc4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008032bc8
_n51_wifi_core_code_fffffff008032bc8:
// 0xfffffff008032bc8: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008032bcc
_n51_wifi_core_code_fffffff008032bcc:
// 0xfffffff008032bcc: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008032bd0
_n51_wifi_core_code_fffffff008032bd0:
// 0xfffffff008032bd0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008032bd4
_n51_wifi_core_code_fffffff008032bd4:
// 0xfffffff008032bd4: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008032bd8
_n51_wifi_core_code_fffffff008032bd8:
// 0xfffffff008032bd8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008032bdc
_n51_wifi_core_code_fffffff008032bdc:
// 0xfffffff008032bdc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008032be0
_n51_wifi_core_code_fffffff008032be0:
// 0xfffffff008032be0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008032be4
_n51_wifi_core_code_fffffff008032be4:
// 0xfffffff008032be4: str xzr, [x19, #0x20]
str xzr, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008032be8
_n51_wifi_core_code_fffffff008032be8:
// 0xfffffff008032be8: adrp x8, #0xfffffff0073e5000
nop
.globl _n51_wifi_core_code_fffffff008032bec
_n51_wifi_core_code_fffffff008032bec:
// 0xfffffff008032bec: nop 
nop 
.globl _n51_wifi_core_code_fffffff008032bf0
_n51_wifi_core_code_fffffff008032bf0:
// 0xfffffff008032bf0: ldr x1, [x8, #0x898]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008032bf4
_n51_wifi_core_code_fffffff008032bf4:
// 0xfffffff008032bf4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008032bf8
_n51_wifi_core_code_fffffff008032bf8:
// 0xfffffff008032bf8: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008032bfc
_n51_wifi_core_code_fffffff008032bfc:
// 0xfffffff008032bfc: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008032c00
_n51_wifi_core_code_fffffff008032c00:
// 0xfffffff008032c00: br x1
br x1
.globl _n51_wifi_core_code_fffffff008032c04
_n51_wifi_core_code_fffffff008032c04:
// 0xfffffff008032c04: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008032c08
_n51_wifi_core_code_fffffff008032c08:
// 0xfffffff008032c08: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008032c0c
_n51_wifi_core_code_fffffff008032c0c:
// 0xfffffff008032c0c: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008032c10
_n51_wifi_core_code_fffffff008032c10:
// 0xfffffff008032c10: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008032c14
_n51_wifi_core_code_fffffff008032c14:
// 0xfffffff008032c14: mov x21, x2
mov x21, x2
.globl _n51_wifi_core_code_fffffff008032c18
_n51_wifi_core_code_fffffff008032c18:
// 0xfffffff008032c18: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008032c1c
_n51_wifi_core_code_fffffff008032c1c:
// 0xfffffff008032c1c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008032c20
_n51_wifi_core_code_fffffff008032c20:
// 0xfffffff008032c20: adrp x8, #0xfffffff0073e5000
nop
.globl _n51_wifi_core_code_fffffff008032c24
_n51_wifi_core_code_fffffff008032c24:
// 0xfffffff008032c24: nop 
nop 
.globl _n51_wifi_core_code_fffffff008032c28
_n51_wifi_core_code_fffffff008032c28:
// 0xfffffff008032c28: ldr x8, [x8, #0x890]
adrp x8, __ZN9IOCommand4initEv@GOTPAGE
ldr x8, [x8, __ZN9IOCommand4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008032c2c
_n51_wifi_core_code_fffffff008032c2c:
// 0xfffffff008032c2c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008032c30
_n51_wifi_core_code_fffffff008032c30:
// 0xfffffff008032c30: cbz w0, #0xfffffff008032cf8
cbz w0, _n51_wifi_core_code_fffffff008032cf8
.globl _n51_wifi_core_code_fffffff008032c34
_n51_wifi_core_code_fffffff008032c34:
// 0xfffffff008032c34: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008032c38
_n51_wifi_core_code_fffffff008032c38:
// 0xfffffff008032c38: cbz x20, #0xfffffff008032cf8
cbz x20, _n51_wifi_core_code_fffffff008032cf8
.globl _n51_wifi_core_code_fffffff008032c3c
_n51_wifi_core_code_fffffff008032c3c:
// 0xfffffff008032c3c: cbz x21, #0xfffffff008032cf8
cbz x21, _n51_wifi_core_code_fffffff008032cf8
.globl _n51_wifi_core_code_fffffff008032c40
_n51_wifi_core_code_fffffff008032c40:
// 0xfffffff008032c40: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008032c44
_n51_wifi_core_code_fffffff008032c44:
// 0xfffffff008032c44: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff008032c48
_n51_wifi_core_code_fffffff008032c48:
// 0xfffffff008032c48: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008032c4c
_n51_wifi_core_code_fffffff008032c4c:
// 0xfffffff008032c4c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008032c50
_n51_wifi_core_code_fffffff008032c50:
// 0xfffffff008032c50: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008032c54
_n51_wifi_core_code_fffffff008032c54:
// 0xfffffff008032c54: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008032c58
_n51_wifi_core_code_fffffff008032c58:
// 0xfffffff008032c58: ldr x8, [x8, #0x5a8]
ldr x8, [x8, #1456]
.globl _n51_wifi_core_code_fffffff008032c5c
_n51_wifi_core_code_fffffff008032c5c:
// 0xfffffff008032c5c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008032c60
_n51_wifi_core_code_fffffff008032c60:
// 0xfffffff008032c60: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008032c64
_n51_wifi_core_code_fffffff008032c64:
// 0xfffffff008032c64: add x8, x0, x22
add x8, x0, x22
.globl _n51_wifi_core_code_fffffff008032c68
_n51_wifi_core_code_fffffff008032c68:
// 0xfffffff008032c68: cmp x8, x21
cmp x8, x21
.globl _n51_wifi_core_code_fffffff008032c6c
_n51_wifi_core_code_fffffff008032c6c:
// 0xfffffff008032c6c: b.hs #0xfffffff008032c78
b.hs _n51_wifi_core_code_fffffff008032c78
.globl _n51_wifi_core_code_fffffff008032c70
_n51_wifi_core_code_fffffff008032c70:
// 0xfffffff008032c70: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008032c74
_n51_wifi_core_code_fffffff008032c74:
// 0xfffffff008032c74: b #0xfffffff008032cf8
b _n51_wifi_core_code_fffffff008032cf8
.globl _n51_wifi_core_code_fffffff008032c78
_n51_wifi_core_code_fffffff008032c78:
// 0xfffffff008032c78: add x22, x19, #0x28
add x22, x19, #0x28
.globl _n51_wifi_core_code_fffffff008032c7c
_n51_wifi_core_code_fffffff008032c7c:
// 0xfffffff008032c7c: adrp x8, #0xfffffff008895000
nop
.globl _n51_wifi_core_code_fffffff008032c80
_n51_wifi_core_code_fffffff008032c80:
// 0xfffffff008032c80: nop 
nop 
.globl _n51_wifi_core_code_fffffff008032c84
_n51_wifi_core_code_fffffff008032c84:
// 0xfffffff008032c84: ldr x4, [x8, #0x200]
adrp x8, _kernel_task@GOTPAGE
ldr x8, [x8, _kernel_task@GOTPAGEOFF]
ldr x4, [x8]
.globl _n51_wifi_core_code_fffffff008032c88
_n51_wifi_core_code_fffffff008032c88:
// 0xfffffff008032c88: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008032c8c
_n51_wifi_core_code_fffffff008032c8c:
// 0xfffffff008032c8c: ldr x8, [x8, #0x580]
ldr x8, [x8, #1416]
.globl _n51_wifi_core_code_fffffff008032c90
_n51_wifi_core_code_fffffff008032c90:
// 0xfffffff008032c90: mov w2, #2
mov w2, #2
.globl _n51_wifi_core_code_fffffff008032c94
_n51_wifi_core_code_fffffff008032c94:
// 0xfffffff008032c94: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008032c98
_n51_wifi_core_code_fffffff008032c98:
// 0xfffffff008032c98: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008032c9c
_n51_wifi_core_code_fffffff008032c9c:
// 0xfffffff008032c9c: mov x3, x22
mov x3, x22
.globl _n51_wifi_core_code_fffffff008032ca0
_n51_wifi_core_code_fffffff008032ca0:
// 0xfffffff008032ca0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008032ca4
_n51_wifi_core_code_fffffff008032ca4:
// 0xfffffff008032ca4: str x0, [x19, #0x20]
str x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008032ca8
_n51_wifi_core_code_fffffff008032ca8:
// 0xfffffff008032ca8: cbz x0, #0xfffffff008032cf8
cbz x0, _n51_wifi_core_code_fffffff008032cf8
.globl _n51_wifi_core_code_fffffff008032cac
_n51_wifi_core_code_fffffff008032cac:
// 0xfffffff008032cac: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008032cb0
_n51_wifi_core_code_fffffff008032cb0:
// 0xfffffff008032cb0: cbz x8, #0xfffffff008032c70
cbz x8, _n51_wifi_core_code_fffffff008032c70
.globl _n51_wifi_core_code_fffffff008032cb4
_n51_wifi_core_code_fffffff008032cb4:
// 0xfffffff008032cb4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008032cb8
_n51_wifi_core_code_fffffff008032cb8:
// 0xfffffff008032cb8: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff008032cbc
_n51_wifi_core_code_fffffff008032cbc:
// 0xfffffff008032cbc: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008032cc0
_n51_wifi_core_code_fffffff008032cc0:
// 0xfffffff008032cc0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008032cc4
_n51_wifi_core_code_fffffff008032cc4:
// 0xfffffff008032cc4: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008032cc8
_n51_wifi_core_code_fffffff008032cc8:
// 0xfffffff008032cc8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008032ccc
_n51_wifi_core_code_fffffff008032ccc:
// 0xfffffff008032ccc: cbnz w8, #0xfffffff008032cf8
cbnz w8, _n51_wifi_core_code_fffffff008032cf8
.globl _n51_wifi_core_code_fffffff008032cd0
_n51_wifi_core_code_fffffff008032cd0:
// 0xfffffff008032cd0: ldr x0, [x19, #0x28]
ldr x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff008032cd4
_n51_wifi_core_code_fffffff008032cd4:
// 0xfffffff008032cd4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008032cd8
_n51_wifi_core_code_fffffff008032cd8:
// 0xfffffff008032cd8: bl #0xfffffff0075996c0
bl _bzero
.globl _n51_wifi_core_code_fffffff008032cdc
_n51_wifi_core_code_fffffff008032cdc:
// 0xfffffff008032cdc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008032ce0
_n51_wifi_core_code_fffffff008032ce0:
// 0xfffffff008032ce0: ldr x8, [x8, #0x5a8]
ldr x8, [x8, #1456]
.globl _n51_wifi_core_code_fffffff008032ce4
_n51_wifi_core_code_fffffff008032ce4:
// 0xfffffff008032ce4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008032ce8
_n51_wifi_core_code_fffffff008032ce8:
// 0xfffffff008032ce8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008032cec
_n51_wifi_core_code_fffffff008032cec:
// 0xfffffff008032cec: mov w8, #-0x1fffffff
mov w8, #-0x1fffffff
.globl _n51_wifi_core_code_fffffff008032cf0
_n51_wifi_core_code_fffffff008032cf0:
// 0xfffffff008032cf0: stp w0, w8, [x19, #0x38]
stp w0, w8, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008032cf4
_n51_wifi_core_code_fffffff008032cf4:
// 0xfffffff008032cf4: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff008032cf8
_n51_wifi_core_code_fffffff008032cf8:
// 0xfffffff008032cf8: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008032cfc
_n51_wifi_core_code_fffffff008032cfc:
// 0xfffffff008032cfc: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008032d00
_n51_wifi_core_code_fffffff008032d00:
// 0xfffffff008032d00: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff008032d04
_n51_wifi_core_code_fffffff008032d04:
// 0xfffffff008032d04: ret 
ret 
.globl _n51_wifi_core_code_fffffff008032d08
_n51_wifi_core_code_fffffff008032d08:
// 0xfffffff008032d08: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008032d0c
_n51_wifi_core_code_fffffff008032d0c:
// 0xfffffff008032d0c: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008032d10
_n51_wifi_core_code_fffffff008032d10:
// 0xfffffff008032d10: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008032d14
_n51_wifi_core_code_fffffff008032d14:
// 0xfffffff008032d14: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008032d18
_n51_wifi_core_code_fffffff008032d18:
// 0xfffffff008032d18: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008032d1c
_n51_wifi_core_code_fffffff008032d1c:
// 0xfffffff008032d1c: mov w0, #0x48
mov w0, #0x48
.globl _n51_wifi_core_code_fffffff008032d20
_n51_wifi_core_code_fffffff008032d20:
// 0xfffffff008032d20: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008032d24
_n51_wifi_core_code_fffffff008032d24:
// 0xfffffff008032d24: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008032d28
_n51_wifi_core_code_fffffff008032d28:
// 0xfffffff008032d28: adrp x20, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008032d2c
_n51_wifi_core_code_fffffff008032d2c:
// 0xfffffff008032d2c: add x20, x20, #0x930
adrp x20, _n51_wifi_core_data_fffffff0088e4930@PAGE
add x20, x20, _n51_wifi_core_data_fffffff0088e4930@PAGEOFF
.globl _n51_wifi_core_code_fffffff008032d30
_n51_wifi_core_code_fffffff008032d30:
// 0xfffffff008032d30: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008032d34
_n51_wifi_core_code_fffffff008032d34:
// 0xfffffff008032d34: bl #0xfffffff007c712b4
bl __ZN9IOCommandC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008032d38
_n51_wifi_core_code_fffffff008032d38:
// 0xfffffff008032d38: adrp x8, #0xfffffff007485000
nop
.globl _n51_wifi_core_code_fffffff008032d3c
_n51_wifi_core_code_fffffff008032d3c:
// 0xfffffff008032d3c: add x8, x8, #0xd58
adrp x8, N51_WLAN_TXBUFFER_VTABLE@PAGE
add x8, x8, N51_WLAN_TXBUFFER_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008032d40
_n51_wifi_core_code_fffffff008032d40:
// 0xfffffff008032d40: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008032d44
_n51_wifi_core_code_fffffff008032d44:
// 0xfffffff008032d44: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008032d48
_n51_wifi_core_code_fffffff008032d48:
// 0xfffffff008032d48: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008032d4c
_n51_wifi_core_code_fffffff008032d4c:
// 0xfffffff008032d4c: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff008032d50
_n51_wifi_core_code_fffffff008032d50:
// 0xfffffff008032d50: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008032d54
_n51_wifi_core_code_fffffff008032d54:
// 0xfffffff008032d54: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008032d58
_n51_wifi_core_code_fffffff008032d58:
// 0xfffffff008032d58: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008032d5c
_n51_wifi_core_code_fffffff008032d5c:
// 0xfffffff008032d5c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008032d60
_n51_wifi_core_code_fffffff008032d60:
// 0xfffffff008032d60: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008032d64
_n51_wifi_core_code_fffffff008032d64:
// 0xfffffff008032d64: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008032d68
_n51_wifi_core_code_fffffff008032d68:
// 0xfffffff008032d68: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008032d6c
_n51_wifi_core_code_fffffff008032d6c:
// 0xfffffff008032d6c: add x0, x0, #0x9ee
adrp x0, L_n51_tx_buffer_string_fffffff00725f9ee@PAGE
add x0, x0, L_n51_tx_buffer_string_fffffff00725f9ee@PAGEOFF
.globl _n51_wifi_core_code_fffffff008032d70
_n51_wifi_core_code_fffffff008032d70:
// 0xfffffff008032d70: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff008032d74
_n51_wifi_core_code_fffffff008032d74:
// 0xfffffff008032d74: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff008032d78
_n51_wifi_core_code_fffffff008032d78:
// 0xfffffff008032d78: str x0, [x8, #0x168]
adrp x8, _n51_wifi_core_data_fffffff00893c168@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c168@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff008032d7c
_n51_wifi_core_code_fffffff008032d7c:
// 0xfffffff008032d7c: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008032d80
_n51_wifi_core_code_fffffff008032d80:
// 0xfffffff008032d80: add x0, x0, #0x930
adrp x0, _n51_wifi_core_data_fffffff0088e4930@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4930@PAGEOFF
.globl _n51_wifi_core_code_fffffff008032d84
_n51_wifi_core_code_fffffff008032d84:
// 0xfffffff008032d84: adrp x1, #0xfffffff00724e000
nop
.globl _n51_wifi_core_code_fffffff008032d88
_n51_wifi_core_code_fffffff008032d88:
// 0xfffffff008032d88: add x1, x1, #0x800
adrp x1, L_n51_tx_buffer_string_fffffff00724e800@PAGE
add x1, x1, L_n51_tx_buffer_string_fffffff00724e800@PAGEOFF
.globl _n51_wifi_core_code_fffffff008032d8c
_n51_wifi_core_code_fffffff008032d8c:
// 0xfffffff008032d8c: adrp x2, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff008032d90
_n51_wifi_core_code_fffffff008032d90:
// 0xfffffff008032d90: add x2, x2, #0x770
adrp x2, __ZN9IOCommand10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN9IOCommand10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008032d94
_n51_wifi_core_code_fffffff008032d94:
// 0xfffffff008032d94: mov w3, #0x48
mov w3, #0x48
.globl _n51_wifi_core_code_fffffff008032d98
_n51_wifi_core_code_fffffff008032d98:
// 0xfffffff008032d98: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff008032d9c
_n51_wifi_core_code_fffffff008032d9c:
// 0xfffffff008032d9c: adrp x8, #0xfffffff007485000
nop
.globl _n51_wifi_core_code_fffffff008032da0
_n51_wifi_core_code_fffffff008032da0:
// 0xfffffff008032da0: add x8, x8, #0xde8
adrp x8, N51_WLAN_TXBUFFER_META_VTABLE@PAGE
add x8, x8, N51_WLAN_TXBUFFER_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008032da4
_n51_wifi_core_code_fffffff008032da4:
// 0xfffffff008032da4: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008032da8
_n51_wifi_core_code_fffffff008032da8:
// 0xfffffff008032da8: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008032dac
_n51_wifi_core_code_fffffff008032dac:
// 0xfffffff008032dac: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008032db0
_n51_wifi_core_code_fffffff008032db0:
// 0xfffffff008032db0: ret 
ret 
.globl _n51_wifi_core_code_fffffff008032db4
_n51_wifi_core_code_fffffff008032db4:
// 0xfffffff008032db4: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008032db8
_n51_wifi_core_code_fffffff008032db8:
// 0xfffffff008032db8: add x0, x0, #0x930
adrp x0, _n51_wifi_core_data_fffffff0088e4930@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4930@PAGEOFF
.globl _n51_wifi_core_code_fffffff008032dbc
_n51_wifi_core_code_fffffff008032dbc:
// 0xfffffff008032dbc: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008032dc0
_n51_wifi_core_code_fffffff008032dc0:
// 0xfffffff008032dc0: ldr x0, [x0, #0x20]
ldr x0, [x0, #0x20]
.globl _n51_wifi_core_code_fffffff008032dc4
_n51_wifi_core_code_fffffff008032dc4:
// 0xfffffff008032dc4: ret 
ret 
.globl _n51_wifi_core_code_fffffff00806eac0
_n51_wifi_core_code_fffffff00806eac0:
// 0xfffffff00806eac0: b #0xfffffff007c712ec
b __ZN9IOCommandD2Ev
.globl _n51_wifi_core_code_fffffff00806eac4
_n51_wifi_core_code_fffffff00806eac4:
// 0xfffffff00806eac4: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff00806eac8
_n51_wifi_core_code_fffffff00806eac8:
// 0xfffffff00806eac8: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff00806eacc
_n51_wifi_core_code_fffffff00806eacc:
// 0xfffffff00806eacc: bl #0xfffffff007c712ec
bl __ZN9IOCommandD2Ev
.globl _n51_wifi_core_code_fffffff00806ead0
_n51_wifi_core_code_fffffff00806ead0:
// 0xfffffff00806ead0: mov w1, #0x60
mov w1, #0x60
.globl _n51_wifi_core_code_fffffff00806ead4
_n51_wifi_core_code_fffffff00806ead4:
// 0xfffffff00806ead4: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff00806ead8
_n51_wifi_core_code_fffffff00806ead8:
// 0xfffffff00806ead8: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_core_code_fffffff00806eadc
_n51_wifi_core_code_fffffff00806eadc:
// 0xfffffff00806eadc: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff00806eae0
_n51_wifi_core_code_fffffff00806eae0:
// 0xfffffff00806eae0: add x0, x0, #0xd30
adrp x0, _n51_wifi_core_data_fffffff0088e4d30@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4d30@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806eae4
_n51_wifi_core_code_fffffff00806eae4:
// 0xfffffff00806eae4: ret 
ret 
.globl _n51_wifi_core_code_fffffff00806eae8
_n51_wifi_core_code_fffffff00806eae8:
// 0xfffffff00806eae8: b #0xfffffff008032ba8
b _n51_wifi_core_code_fffffff008032ba8
.globl _n51_wifi_core_code_fffffff00806eaec
_n51_wifi_core_code_fffffff00806eaec:
// 0xfffffff00806eaec: b #0xfffffff008032c04
b _n51_wifi_core_code_fffffff008032c04
.globl _n51_wifi_core_code_fffffff00806eaf0
_n51_wifi_core_code_fffffff00806eaf0:
// 0xfffffff00806eaf0: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff00806eaf4
_n51_wifi_core_code_fffffff00806eaf4:
// 0xfffffff00806eaf4: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff00806eaf8
_n51_wifi_core_code_fffffff00806eaf8:
// 0xfffffff00806eaf8: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00806eafc
_n51_wifi_core_code_fffffff00806eafc:
// 0xfffffff00806eafc: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00806eb00
_n51_wifi_core_code_fffffff00806eb00:
// 0xfffffff00806eb00: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00806eb04
_n51_wifi_core_code_fffffff00806eb04:
// 0xfffffff00806eb04: mov w0, #0x60
mov w0, #0x60
.globl _n51_wifi_core_code_fffffff00806eb08
_n51_wifi_core_code_fffffff00806eb08:
// 0xfffffff00806eb08: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff00806eb0c
_n51_wifi_core_code_fffffff00806eb0c:
// 0xfffffff00806eb0c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00806eb10
_n51_wifi_core_code_fffffff00806eb10:
// 0xfffffff00806eb10: adrp x20, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff00806eb14
_n51_wifi_core_code_fffffff00806eb14:
// 0xfffffff00806eb14: add x20, x20, #0xd30
adrp x20, _n51_wifi_core_data_fffffff0088e4d30@PAGE
add x20, x20, _n51_wifi_core_data_fffffff0088e4d30@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806eb18
_n51_wifi_core_code_fffffff00806eb18:
// 0xfffffff00806eb18: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00806eb1c
_n51_wifi_core_code_fffffff00806eb1c:
// 0xfffffff00806eb1c: bl #0xfffffff007c712b4
bl __ZN9IOCommandC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00806eb20
_n51_wifi_core_code_fffffff00806eb20:
// 0xfffffff00806eb20: adrp x8, #0xfffffff007489000
nop
.globl _n51_wifi_core_code_fffffff00806eb24
_n51_wifi_core_code_fffffff00806eb24:
// 0xfffffff00806eb24: add x8, x8, #0xac8
adrp x8, N51_WLAN_TXCOMMANDBUFFER_VTABLE@PAGE
add x8, x8, N51_WLAN_TXCOMMANDBUFFER_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806eb28
_n51_wifi_core_code_fffffff00806eb28:
// 0xfffffff00806eb28: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00806eb2c
_n51_wifi_core_code_fffffff00806eb2c:
// 0xfffffff00806eb2c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff00806eb30
_n51_wifi_core_code_fffffff00806eb30:
// 0xfffffff00806eb30: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00806eb34
_n51_wifi_core_code_fffffff00806eb34:
// 0xfffffff00806eb34: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff00806eb38
_n51_wifi_core_code_fffffff00806eb38:
// 0xfffffff00806eb38: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806eb3c
_n51_wifi_core_code_fffffff00806eb3c:
// 0xfffffff00806eb3c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00806eb40
_n51_wifi_core_code_fffffff00806eb40:
// 0xfffffff00806eb40: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00806eb44
_n51_wifi_core_code_fffffff00806eb44:
// 0xfffffff00806eb44: ret 
ret 
.globl _n51_wifi_core_code_fffffff00806eb48
_n51_wifi_core_code_fffffff00806eb48:
// 0xfffffff00806eb48: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff00806eb4c
_n51_wifi_core_code_fffffff00806eb4c:
// 0xfffffff00806eb4c: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff00806eb50
_n51_wifi_core_code_fffffff00806eb50:
// 0xfffffff00806eb50: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff00806eb54
_n51_wifi_core_code_fffffff00806eb54:
// 0xfffffff00806eb54: add x0, x0, #0xd30
adrp x0, _n51_wifi_core_data_fffffff0088e4d30@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4d30@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806eb58
_n51_wifi_core_code_fffffff00806eb58:
// 0xfffffff00806eb58: adrp x1, #0xfffffff00725d000
nop
.globl _n51_wifi_core_code_fffffff00806eb5c
_n51_wifi_core_code_fffffff00806eb5c:
// 0xfffffff00806eb5c: add x1, x1, #0xd91
adrp x1, L_n51_tx_buffer_string_fffffff00725dd91@PAGE
add x1, x1, L_n51_tx_buffer_string_fffffff00725dd91@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806eb60
_n51_wifi_core_code_fffffff00806eb60:
// 0xfffffff00806eb60: adrp x2, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff00806eb64
_n51_wifi_core_code_fffffff00806eb64:
// 0xfffffff00806eb64: add x2, x2, #0x930
adrp x2, _n51_wifi_core_data_fffffff0088e4930@PAGE
add x2, x2, _n51_wifi_core_data_fffffff0088e4930@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806eb68
_n51_wifi_core_code_fffffff00806eb68:
// 0xfffffff00806eb68: mov w3, #0x60
mov w3, #0x60
.globl _n51_wifi_core_code_fffffff00806eb6c
_n51_wifi_core_code_fffffff00806eb6c:
// 0xfffffff00806eb6c: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff00806eb70
_n51_wifi_core_code_fffffff00806eb70:
// 0xfffffff00806eb70: adrp x8, #0xfffffff007489000
nop
.globl _n51_wifi_core_code_fffffff00806eb74
_n51_wifi_core_code_fffffff00806eb74:
// 0xfffffff00806eb74: add x8, x8, #0xb58
adrp x8, N51_WLAN_TXCOMMANDBUFFER_META_VTABLE@PAGE
add x8, x8, N51_WLAN_TXCOMMANDBUFFER_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806eb78
_n51_wifi_core_code_fffffff00806eb78:
// 0xfffffff00806eb78: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00806eb7c
_n51_wifi_core_code_fffffff00806eb7c:
// 0xfffffff00806eb7c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff00806eb80
_n51_wifi_core_code_fffffff00806eb80:
// 0xfffffff00806eb80: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff00806eb84
_n51_wifi_core_code_fffffff00806eb84:
// 0xfffffff00806eb84: ret 
ret 
.globl _n51_wifi_core_code_fffffff00806eb88
_n51_wifi_core_code_fffffff00806eb88:
// 0xfffffff00806eb88: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff00806eb8c
_n51_wifi_core_code_fffffff00806eb8c:
// 0xfffffff00806eb8c: add x0, x0, #0xd30
adrp x0, _n51_wifi_core_data_fffffff0088e4d30@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4d30@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806eb90
_n51_wifi_core_code_fffffff00806eb90:
// 0xfffffff00806eb90: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff00806eb94
_n51_wifi_core_code_fffffff00806eb94:
// 0xfffffff00806eb94: udf #0
udf #0
.globl _n51_wifi_core_code_fffffff00806eb98
_n51_wifi_core_code_fffffff00806eb98:
// 0xfffffff00806eb98: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff00806eb9c
_n51_wifi_core_code_fffffff00806eb9c:
// 0xfffffff00806eb9c: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00806eba0
_n51_wifi_core_code_fffffff00806eba0:
// 0xfffffff00806eba0: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00806eba4
_n51_wifi_core_code_fffffff00806eba4:
// 0xfffffff00806eba4: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00806eba8
_n51_wifi_core_code_fffffff00806eba8:
// 0xfffffff00806eba8: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff00806ebac
_n51_wifi_core_code_fffffff00806ebac:
// 0xfffffff00806ebac: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00806ebb0
_n51_wifi_core_code_fffffff00806ebb0:
// 0xfffffff00806ebb0: mov w0, #0x60
mov w0, #0x60
.globl _n51_wifi_core_code_fffffff00806ebb4
_n51_wifi_core_code_fffffff00806ebb4:
// 0xfffffff00806ebb4: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff00806ebb8
_n51_wifi_core_code_fffffff00806ebb8:
// 0xfffffff00806ebb8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00806ebbc
_n51_wifi_core_code_fffffff00806ebbc:
// 0xfffffff00806ebbc: adrp x22, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff00806ebc0
_n51_wifi_core_code_fffffff00806ebc0:
// 0xfffffff00806ebc0: add x22, x22, #0xd30
adrp x22, _n51_wifi_core_data_fffffff0088e4d30@PAGE
add x22, x22, _n51_wifi_core_data_fffffff0088e4d30@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806ebc4
_n51_wifi_core_code_fffffff00806ebc4:
// 0xfffffff00806ebc4: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00806ebc8
_n51_wifi_core_code_fffffff00806ebc8:
// 0xfffffff00806ebc8: bl #0xfffffff007c712b4
bl __ZN9IOCommandC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00806ebcc
_n51_wifi_core_code_fffffff00806ebcc:
// 0xfffffff00806ebcc: adrp x8, #0xfffffff007489000
nop
.globl _n51_wifi_core_code_fffffff00806ebd0
_n51_wifi_core_code_fffffff00806ebd0:
// 0xfffffff00806ebd0: add x8, x8, #0xac8
adrp x8, N51_WLAN_TXCOMMANDBUFFER_VTABLE@PAGE
add x8, x8, N51_WLAN_TXCOMMANDBUFFER_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff00806ebd4
_n51_wifi_core_code_fffffff00806ebd4:
// 0xfffffff00806ebd4: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00806ebd8
_n51_wifi_core_code_fffffff00806ebd8:
// 0xfffffff00806ebd8: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff00806ebdc
_n51_wifi_core_code_fffffff00806ebdc:
// 0xfffffff00806ebdc: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00806ebe0
_n51_wifi_core_code_fffffff00806ebe0:
// 0xfffffff00806ebe0: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff00806ebe4
_n51_wifi_core_code_fffffff00806ebe4:
// 0xfffffff00806ebe4: cbz x19, #0xfffffff00806ec18
cbz x19, _n51_wifi_core_code_fffffff00806ec18
.globl _n51_wifi_core_code_fffffff00806ebe8
_n51_wifi_core_code_fffffff00806ebe8:
// 0xfffffff00806ebe8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00806ebec
_n51_wifi_core_code_fffffff00806ebec:
// 0xfffffff00806ebec: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff00806ebf0
_n51_wifi_core_code_fffffff00806ebf0:
// 0xfffffff00806ebf0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806ebf4
_n51_wifi_core_code_fffffff00806ebf4:
// 0xfffffff00806ebf4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff00806ebf8
_n51_wifi_core_code_fffffff00806ebf8:
// 0xfffffff00806ebf8: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff00806ebfc
_n51_wifi_core_code_fffffff00806ebfc:
// 0xfffffff00806ebfc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806ec00
_n51_wifi_core_code_fffffff00806ec00:
// 0xfffffff00806ec00: tbnz w0, #0, #0xfffffff00806ec18
tbnz w0, #0, _n51_wifi_core_code_fffffff00806ec18
.globl _n51_wifi_core_code_fffffff00806ec04
_n51_wifi_core_code_fffffff00806ec04:
// 0xfffffff00806ec04: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00806ec08
_n51_wifi_core_code_fffffff00806ec08:
// 0xfffffff00806ec08: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00806ec0c
_n51_wifi_core_code_fffffff00806ec0c:
// 0xfffffff00806ec0c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806ec10
_n51_wifi_core_code_fffffff00806ec10:
// 0xfffffff00806ec10: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806ec14
_n51_wifi_core_code_fffffff00806ec14:
// 0xfffffff00806ec14: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff00806ec18
_n51_wifi_core_code_fffffff00806ec18:
// 0xfffffff00806ec18: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806ec1c
_n51_wifi_core_code_fffffff00806ec1c:
// 0xfffffff00806ec1c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00806ec20
_n51_wifi_core_code_fffffff00806ec20:
// 0xfffffff00806ec20: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00806ec24
_n51_wifi_core_code_fffffff00806ec24:
// 0xfffffff00806ec24: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff00806ec28
_n51_wifi_core_code_fffffff00806ec28:
// 0xfffffff00806ec28: ret 
ret 
.globl _n51_wifi_core_code_fffffff00806ec2c
_n51_wifi_core_code_fffffff00806ec2c:
// 0xfffffff00806ec2c: add x0, x0, #0x48
add x0, x0, #0x48
.globl _n51_wifi_core_code_fffffff00806ec30
_n51_wifi_core_code_fffffff00806ec30:
// 0xfffffff00806ec30: ret 
ret 
#include "NativeWiFiTxBufferTables.inc"
.section __DATA,__data
.p2align 3
.globl _n51_wifi_core_data_fffffff0088e4930
_n51_wifi_core_data_fffffff0088e4930:
.space 40
.globl _n51_wifi_core_data_fffffff0088e4d30
_n51_wifi_core_data_fffffff0088e4d30:
.space 40
.globl _n51_wifi_core_data_fffffff00893c168
_n51_wifi_core_data_fffffff00893c168:
.space 8
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff008032d60
.quad _n51_wifi_core_code_fffffff00806eb48
.section __DATA_CONST,__mod_term_func,mod_term_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff008032db4
.quad _n51_wifi_core_code_fffffff00806eb88
.section __TEXT,__cstring,cstring_literals
L_n51_tx_buffer_string_fffffff00724e800:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,84,120,66,117,102,102,101,114,0
L_n51_tx_buffer_string_fffffff00725dd91:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,84,120,67,111,109,109,97,110,100,66,117,102,102,101,114,0
L_n51_tx_buffer_string_fffffff00725f9ee:
.byte 70,105,108,101,115,68,66,0
