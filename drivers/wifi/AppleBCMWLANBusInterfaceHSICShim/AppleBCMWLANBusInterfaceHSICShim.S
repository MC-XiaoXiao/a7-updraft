/* Apple Inc. N51 16H88 HSIC shim, adapted to the selected kernel/USB ABI. */
#include "NativeWiFiShim.h"
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_shim_code_fffffff0080adbe8
_n51_wifi_shim_code_fffffff0080adbe8:
// 0xfffffff0080adbe8: b #0xfffffff007c449cc
b __ZN9IOServiceD2Ev
.globl _n51_wifi_shim_code_fffffff0080adbec
_n51_wifi_shim_code_fffffff0080adbec:
// 0xfffffff0080adbec: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_shim_code_fffffff0080adbf0
_n51_wifi_shim_code_fffffff0080adbf0:
// 0xfffffff0080adbf0: mov x29, sp
mov x29, sp
.globl _n51_wifi_shim_code_fffffff0080adbf4
_n51_wifi_shim_code_fffffff0080adbf4:
// 0xfffffff0080adbf4: bl #0xfffffff007c449cc
bl __ZN9IOServiceD2Ev
.globl _n51_wifi_shim_code_fffffff0080adbf8
_n51_wifi_shim_code_fffffff0080adbf8:
// 0xfffffff0080adbf8: mov w1, #0xe8
mov w1, #0xe8
.globl _n51_wifi_shim_code_fffffff0080adbfc
_n51_wifi_shim_code_fffffff0080adbfc:
// 0xfffffff0080adbfc: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_shim_code_fffffff0080adc00
_n51_wifi_shim_code_fffffff0080adc00:
// 0xfffffff0080adc00: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_shim_code_fffffff0080adc04
_n51_wifi_shim_code_fffffff0080adc04:
// 0xfffffff0080adc04: adrp x0, #0xfffffff0088e5000
nop
.globl _n51_wifi_shim_code_fffffff0080adc08
_n51_wifi_shim_code_fffffff0080adc08:
// 0xfffffff0080adc08: add x0, x0, #0x3c8
adrp x0, N51_WLAN_SHIM_META@PAGE
add x0, x0, N51_WLAN_SHIM_META@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080adc0c
_n51_wifi_shim_code_fffffff0080adc0c:
// 0xfffffff0080adc0c: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080adc10
_n51_wifi_shim_code_fffffff0080adc10:
// 0xfffffff0080adc10: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080adc14
_n51_wifi_shim_code_fffffff0080adc14:
// 0xfffffff0080adc14: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080adc18
_n51_wifi_shim_code_fffffff0080adc18:
// 0xfffffff0080adc18: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080adc1c
_n51_wifi_shim_code_fffffff0080adc1c:
// 0xfffffff0080adc1c: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080adc20
_n51_wifi_shim_code_fffffff0080adc20:
// 0xfffffff0080adc20: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080adc24
_n51_wifi_shim_code_fffffff0080adc24:
// 0xfffffff0080adc24: str w8, [x0, #0xb4]
str w8, [x0, #0xb4]
.globl _n51_wifi_shim_code_fffffff0080adc28
_n51_wifi_shim_code_fffffff0080adc28:
// 0xfffffff0080adc28: mov w8, #0x100e
mov w8, #0x100e
.globl _n51_wifi_shim_code_fffffff0080adc2c
_n51_wifi_shim_code_fffffff0080adc2c:
// 0xfffffff0080adc2c: str w8, [x0, #0xb0]
str w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080adc30
_n51_wifi_shim_code_fffffff0080adc30:
// 0xfffffff0080adc30: bl #0xfffffff0080ae1dc
bl _n51_wifi_shim_code_fffffff0080ae1dc
.globl _n51_wifi_shim_code_fffffff0080adc34
_n51_wifi_shim_code_fffffff0080adc34:
// 0xfffffff0080adc34: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_shim_code_fffffff0080adc38
_n51_wifi_shim_code_fffffff0080adc38:
// 0xfffffff0080adc38: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080adc3c
_n51_wifi_shim_code_fffffff0080adc3c:
// 0xfffffff0080adc3c: ldr x1, [x8, #0x4a8]
adrp x1, _n51_wifi_shim_service_slot_14@GOTPAGE
ldr x1, [x1, _n51_wifi_shim_service_slot_14@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080adc40
_n51_wifi_shim_code_fffffff0080adc40:
// 0xfffffff0080adc40: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080adc44
_n51_wifi_shim_code_fffffff0080adc44:
// 0xfffffff0080adc44: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080adc48
_n51_wifi_shim_code_fffffff0080adc48:
// 0xfffffff0080adc48: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080adc4c
_n51_wifi_shim_code_fffffff0080adc4c:
// 0xfffffff0080adc4c: br x1
br x1
.globl _n51_wifi_shim_code_fffffff0080adc50
_n51_wifi_shim_code_fffffff0080adc50:
// 0xfffffff0080adc50: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_shim_code_fffffff0080adc54
_n51_wifi_shim_code_fffffff0080adc54:
// 0xfffffff0080adc54: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080adc58
_n51_wifi_shim_code_fffffff0080adc58:
// 0xfffffff0080adc58: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080adc5c
_n51_wifi_shim_code_fffffff0080adc5c:
// 0xfffffff0080adc5c: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080adc60
_n51_wifi_shim_code_fffffff0080adc60:
// 0xfffffff0080adc60: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_shim_code_fffffff0080adc64
_n51_wifi_shim_code_fffffff0080adc64:
// 0xfffffff0080adc64: mov x20, x2
mov x20, x2
.globl _n51_wifi_shim_code_fffffff0080adc68
_n51_wifi_shim_code_fffffff0080adc68:
// 0xfffffff0080adc68: mov x19, x1
mov x19, x1
.globl _n51_wifi_shim_code_fffffff0080adc6c
_n51_wifi_shim_code_fffffff0080adc6c:
// 0xfffffff0080adc6c: mov x21, x0
mov x21, x0
.globl _n51_wifi_shim_code_fffffff0080adc70
_n51_wifi_shim_code_fffffff0080adc70:
// 0xfffffff0080adc70: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080adc74
_n51_wifi_shim_code_fffffff0080adc74:
// 0xfffffff0080adc74: str w8, [x0, #0xb4]
str w8, [x0, #0xb4]
.globl _n51_wifi_shim_code_fffffff0080adc78
_n51_wifi_shim_code_fffffff0080adc78:
// 0xfffffff0080adc78: mov w8, #0x100a
mov w8, #0x100a
.globl _n51_wifi_shim_code_fffffff0080adc7c
_n51_wifi_shim_code_fffffff0080adc7c:
// 0xfffffff0080adc7c: str w8, [x0, #0xb0]
str w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080adc80
_n51_wifi_shim_code_fffffff0080adc80:
// 0xfffffff0080adc80: mov w1, #1
mov w1, #1
.globl _n51_wifi_shim_code_fffffff0080adc84
_n51_wifi_shim_code_fffffff0080adc84:
// 0xfffffff0080adc84: bl #0xfffffff0080ae250
bl _n51_wifi_shim_code_fffffff0080ae250
.globl _n51_wifi_shim_code_fffffff0080adc88
_n51_wifi_shim_code_fffffff0080adc88:
// 0xfffffff0080adc88: mov x22, x21
mov x22, x21
.globl _n51_wifi_shim_code_fffffff0080adc8c
_n51_wifi_shim_code_fffffff0080adc8c:
// 0xfffffff0080adc8c: ldr w8, [x22, #0xb8]!
ldr w8, [x22, #0xb8]!
.globl _n51_wifi_shim_code_fffffff0080adc90
_n51_wifi_shim_code_fffffff0080adc90:
// 0xfffffff0080adc90: cbz w8, #0xfffffff0080adcc8
cbz w8, _n51_wifi_shim_code_fffffff0080adcc8
.globl _n51_wifi_shim_code_fffffff0080adc94
_n51_wifi_shim_code_fffffff0080adc94:
// 0xfffffff0080adc94: mov w23, #-5
mov w23, #-5
.globl _n51_wifi_shim_code_fffffff0080adc98
_n51_wifi_shim_code_fffffff0080adc98:
// 0xfffffff0080adc98: cbz w23, #0xfffffff0080adcc8
cbz w23, _n51_wifi_shim_code_fffffff0080adcc8
.globl _n51_wifi_shim_code_fffffff0080adc9c
_n51_wifi_shim_code_fffffff0080adc9c:
// 0xfffffff0080adc9c: ldr x0, [x21, #0xa0]
ldr x0, [x21, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080adca0
_n51_wifi_shim_code_fffffff0080adca0:
// 0xfffffff0080adca0: cbz x0, #0xfffffff0080adcc8
cbz x0, _n51_wifi_shim_code_fffffff0080adcc8
.globl _n51_wifi_shim_code_fffffff0080adca4
_n51_wifi_shim_code_fffffff0080adca4:
// 0xfffffff0080adca4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080adca8
_n51_wifi_shim_code_fffffff0080adca8:
// 0xfffffff0080adca8: ldr x8, [x8, #0x108]
// IOCommandGate: virtual slot 33 -> 34
ldr x8, [x8, #272]
.globl _n51_wifi_shim_code_fffffff0080adcac
_n51_wifi_shim_code_fffffff0080adcac:
// 0xfffffff0080adcac: mov w2, #0xbb8
mov w2, #0xbb8
.globl _n51_wifi_shim_code_fffffff0080adcb0
_n51_wifi_shim_code_fffffff0080adcb0:
// 0xfffffff0080adcb0: mov w3, #0
mov w3, #0
.globl _n51_wifi_shim_code_fffffff0080adcb4
_n51_wifi_shim_code_fffffff0080adcb4:
// 0xfffffff0080adcb4: mov x1, x22
mov x1, x22
.globl _n51_wifi_shim_code_fffffff0080adcb8
_n51_wifi_shim_code_fffffff0080adcb8:
// 0xfffffff0080adcb8: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080adcbc
_n51_wifi_shim_code_fffffff0080adcbc:
// 0xfffffff0080adcbc: ldr w8, [x22]
ldr w8, [x22]
.globl _n51_wifi_shim_code_fffffff0080adcc0
_n51_wifi_shim_code_fffffff0080adcc0:
// 0xfffffff0080adcc0: add w23, w23, #1
add w23, w23, #1
.globl _n51_wifi_shim_code_fffffff0080adcc4
_n51_wifi_shim_code_fffffff0080adcc4:
// 0xfffffff0080adcc4: cbnz w8, #0xfffffff0080adc98
cbnz w8, _n51_wifi_shim_code_fffffff0080adc98
.globl _n51_wifi_shim_code_fffffff0080adcc8
_n51_wifi_shim_code_fffffff0080adcc8:
// 0xfffffff0080adcc8: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080adccc
_n51_wifi_shim_code_fffffff0080adccc:
// 0xfffffff0080adccc: bl #0xfffffff0080ae128
bl _n51_wifi_shim_code_fffffff0080ae128
.globl _n51_wifi_shim_code_fffffff0080adcd0
_n51_wifi_shim_code_fffffff0080adcd0:
// 0xfffffff0080adcd0: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_shim_code_fffffff0080adcd4
_n51_wifi_shim_code_fffffff0080adcd4:
// 0xfffffff0080adcd4: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080adcd8
_n51_wifi_shim_code_fffffff0080adcd8:
// 0xfffffff0080adcd8: ldr x3, [x8, #0x698]
adrp x3, _n51_wifi_shim_service_slot_76@GOTPAGE
ldr x3, [x3, _n51_wifi_shim_service_slot_76@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080adcdc
_n51_wifi_shim_code_fffffff0080adcdc:
// 0xfffffff0080adcdc: mov x2, x20
mov x2, x20
.globl _n51_wifi_shim_code_fffffff0080adce0
_n51_wifi_shim_code_fffffff0080adce0:
// 0xfffffff0080adce0: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080adce4
_n51_wifi_shim_code_fffffff0080adce4:
// 0xfffffff0080adce4: mov x1, x19
mov x1, x19
.globl _n51_wifi_shim_code_fffffff0080adce8
_n51_wifi_shim_code_fffffff0080adce8:
// 0xfffffff0080adce8: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080adcec
_n51_wifi_shim_code_fffffff0080adcec:
// 0xfffffff0080adcec: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080adcf0
_n51_wifi_shim_code_fffffff0080adcf0:
// 0xfffffff0080adcf0: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080adcf4
_n51_wifi_shim_code_fffffff0080adcf4:
// 0xfffffff0080adcf4: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_shim_code_fffffff0080adcf8
_n51_wifi_shim_code_fffffff0080adcf8:
// 0xfffffff0080adcf8: br x3
br x3
.globl _n51_wifi_shim_code_fffffff0080adcfc
_n51_wifi_shim_code_fffffff0080adcfc:
// 0xfffffff0080adcfc: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080add00
_n51_wifi_shim_code_fffffff0080add00:
// 0xfffffff0080add00: str w8, [x0, #0xb4]
str w8, [x0, #0xb4]
.globl _n51_wifi_shim_code_fffffff0080add04
_n51_wifi_shim_code_fffffff0080add04:
// 0xfffffff0080add04: mov w8, #0x100b
mov w8, #0x100b
.globl _n51_wifi_shim_code_fffffff0080add08
_n51_wifi_shim_code_fffffff0080add08:
// 0xfffffff0080add08: adrp x9, #0xfffffff0073e2000
nop
.globl _n51_wifi_shim_code_fffffff0080add0c
_n51_wifi_shim_code_fffffff0080add0c:
// 0xfffffff0080add0c: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080add10
_n51_wifi_shim_code_fffffff0080add10:
// 0xfffffff0080add10: str w8, [x0, #0xb0]
str w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080add14
_n51_wifi_shim_code_fffffff0080add14:
// 0xfffffff0080add14: ldr x4, [x9, #0x6a0]
adrp x4, _n51_wifi_shim_service_slot_77@GOTPAGE
ldr x4, [x4, _n51_wifi_shim_service_slot_77@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080add18
_n51_wifi_shim_code_fffffff0080add18:
// 0xfffffff0080add18: br x4
br x4
.globl _n51_wifi_shim_code_fffffff0080add1c
_n51_wifi_shim_code_fffffff0080add1c:
// 0xfffffff0080add1c: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_shim_code_fffffff0080add20
_n51_wifi_shim_code_fffffff0080add20:
// 0xfffffff0080add20: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080add24
_n51_wifi_shim_code_fffffff0080add24:
// 0xfffffff0080add24: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080add28
_n51_wifi_shim_code_fffffff0080add28:
// 0xfffffff0080add28: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080add2c
_n51_wifi_shim_code_fffffff0080add2c:
// 0xfffffff0080add2c: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_shim_code_fffffff0080add30
_n51_wifi_shim_code_fffffff0080add30:
// 0xfffffff0080add30: mov x20, x1
mov x20, x1
.globl _n51_wifi_shim_code_fffffff0080add34
_n51_wifi_shim_code_fffffff0080add34:
// 0xfffffff0080add34: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080add38
_n51_wifi_shim_code_fffffff0080add38:
// 0xfffffff0080add38: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_shim_code_fffffff0080add3c
_n51_wifi_shim_code_fffffff0080add3c:
// 0xfffffff0080add3c: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080add40
_n51_wifi_shim_code_fffffff0080add40:
// 0xfffffff0080add40: ldr x8, [x8, #0x6e8]
adrp x8, _n51_wifi_shim_service_slot_86@GOTPAGE
ldr x8, [x8, _n51_wifi_shim_service_slot_86@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080add44
_n51_wifi_shim_code_fffffff0080add44:
// 0xfffffff0080add44: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080add48
_n51_wifi_shim_code_fffffff0080add48:
// 0xfffffff0080add48: tbz w0, #0, #0xfffffff0080ade50
tbz w0, #0, _n51_wifi_shim_code_fffffff0080ade50
.globl _n51_wifi_shim_code_fffffff0080add4c
_n51_wifi_shim_code_fffffff0080add4c:
// 0xfffffff0080add4c: ldr w8, [x19, #0xb0]
ldr w8, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080add50
_n51_wifi_shim_code_fffffff0080add50:
// 0xfffffff0080add50: str w8, [x19, #0xb4]
str w8, [x19, #0xb4]
.globl _n51_wifi_shim_code_fffffff0080add54
_n51_wifi_shim_code_fffffff0080add54:
// 0xfffffff0080add54: mov w8, #2
mov w8, #2
.globl _n51_wifi_shim_code_fffffff0080add58
_n51_wifi_shim_code_fffffff0080add58:
// 0xfffffff0080add58: str w8, [x19, #0xb0]
str w8, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080add5c
_n51_wifi_shim_code_fffffff0080add5c:
// 0xfffffff0080add5c: adrp x8, #0xfffffff00742e000
nop
.globl _n51_wifi_shim_code_fffffff0080add60
_n51_wifi_shim_code_fffffff0080add60:
// 0xfffffff0080add60: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080add64
_n51_wifi_shim_code_fffffff0080add64:
// 0xfffffff0080add64: ldr x1, [x8, #0xac0]
adrp x1, __ZN18IOUSBHostInterface10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN18IOUSBHostInterface10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080add68
_n51_wifi_shim_code_fffffff0080add68:
// 0xfffffff0080add68: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080add6c
_n51_wifi_shim_code_fffffff0080add6c:
// 0xfffffff0080add6c: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_shim_code_fffffff0080add70
_n51_wifi_shim_code_fffffff0080add70:
// 0xfffffff0080add70: str x0, [x19, #0x90]
str x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080add74
_n51_wifi_shim_code_fffffff0080add74:
// 0xfffffff0080add74: cbz x0, #0xfffffff0080ade80
cbz x0, _n51_wifi_shim_code_fffffff0080ade80
.globl _n51_wifi_shim_code_fffffff0080add78
_n51_wifi_shim_code_fffffff0080add78:
// 0xfffffff0080add78: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080add7c
_n51_wifi_shim_code_fffffff0080add7c:
// 0xfffffff0080add7c: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_shim_code_fffffff0080add80
_n51_wifi_shim_code_fffffff0080add80:
// 0xfffffff0080add80: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080add84
_n51_wifi_shim_code_fffffff0080add84:
// 0xfffffff0080add84: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080add88
_n51_wifi_shim_code_fffffff0080add88:
// 0xfffffff0080add88: mov x1, #0
mov x1, #0
.globl _n51_wifi_shim_code_fffffff0080add8c
_n51_wifi_shim_code_fffffff0080add8c:
// 0xfffffff0080add8c: bl #0xfffffff007c706f0
bl __ZN13IOCommandGate11commandGateEP8OSObjectPFiS1_PvS2_S2_S2_E
.globl _n51_wifi_shim_code_fffffff0080add90
_n51_wifi_shim_code_fffffff0080add90:
// 0xfffffff0080add90: str x0, [x19, #0xa0]
str x0, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080add94
_n51_wifi_shim_code_fffffff0080add94:
// 0xfffffff0080add94: cbz x0, #0xfffffff0080ade8c
cbz x0, _n51_wifi_shim_code_fffffff0080ade8c
.globl _n51_wifi_shim_code_fffffff0080add98
_n51_wifi_shim_code_fffffff0080add98:
// 0xfffffff0080add98: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080add9c
_n51_wifi_shim_code_fffffff0080add9c:
// 0xfffffff0080add9c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080adda0
_n51_wifi_shim_code_fffffff0080adda0:
// 0xfffffff0080adda0: ldr x8, [x8, #0x370]
// IOUSBHostInterface: virtual slot 110 -> 111
ldr x8, [x8, #888]
.globl _n51_wifi_shim_code_fffffff0080adda4
_n51_wifi_shim_code_fffffff0080adda4:
// 0xfffffff0080adda4: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080adda8
_n51_wifi_shim_code_fffffff0080adda8:
// 0xfffffff0080adda8: ldr x1, [x19, #0xa0]
ldr x1, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080addac
_n51_wifi_shim_code_fffffff0080addac:
// 0xfffffff0080addac: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080addb0
_n51_wifi_shim_code_fffffff0080addb0:
// 0xfffffff0080addb0: ldr x8, [x8, #0x98]
// IOWorkLoop: virtual slot 19 -> 20
ldr x8, [x8, #160]
.globl _n51_wifi_shim_code_fffffff0080addb4
_n51_wifi_shim_code_fffffff0080addb4:
// 0xfffffff0080addb4: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080addb8
_n51_wifi_shim_code_fffffff0080addb8:
// 0xfffffff0080addb8: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080addbc
_n51_wifi_shim_code_fffffff0080addbc:
// 0xfffffff0080addbc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080addc0
_n51_wifi_shim_code_fffffff0080addc0:
// 0xfffffff0080addc0: ldr x8, [x8, #0x2b8]
// IOUSBHostInterface: virtual slot 87 -> 88
ldr x8, [x8, #704]
.globl _n51_wifi_shim_code_fffffff0080addc4
_n51_wifi_shim_code_fffffff0080addc4:
// 0xfffffff0080addc4: mov w2, #0
mov w2, #0
.globl _n51_wifi_shim_code_fffffff0080addc8
_n51_wifi_shim_code_fffffff0080addc8:
// 0xfffffff0080addc8: mov x1, x19
mov x1, x19
.globl _n51_wifi_shim_code_fffffff0080addcc
_n51_wifi_shim_code_fffffff0080addcc:
// 0xfffffff0080addcc: mov x3, #0
mov x3, #0
.globl _n51_wifi_shim_code_fffffff0080addd0
_n51_wifi_shim_code_fffffff0080addd0:
// 0xfffffff0080addd0: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080addd4
_n51_wifi_shim_code_fffffff0080addd4:
// 0xfffffff0080addd4: tbz w0, #0, #0xfffffff0080ade98
tbz w0, #0, _n51_wifi_shim_code_fffffff0080ade98
.globl _n51_wifi_shim_code_fffffff0080addd8
_n51_wifi_shim_code_fffffff0080addd8:
// 0xfffffff0080addd8: mov w20, #1
mov w20, #1
.globl _n51_wifi_shim_code_fffffff0080adddc
_n51_wifi_shim_code_fffffff0080adddc:
// 0xfffffff0080adddc: strb w20, [x19, #0x88]
strb w20, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080adde0
_n51_wifi_shim_code_fffffff0080adde0:
// 0xfffffff0080adde0: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080adde4
_n51_wifi_shim_code_fffffff0080adde4:
// 0xfffffff0080adde4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080adde8
_n51_wifi_shim_code_fffffff0080adde8:
// 0xfffffff0080adde8: ldr x8, [x8, #0x5f8]
// IOUSBHostInterface: virtual slot 191 -> 192
ldr x8, [x8, #1536]
.globl _n51_wifi_shim_code_fffffff0080addec
_n51_wifi_shim_code_fffffff0080addec:
// 0xfffffff0080addec: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080addf0
_n51_wifi_shim_code_fffffff0080addf0:
// 0xfffffff0080addf0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080addf4
_n51_wifi_shim_code_fffffff0080addf4:
// 0xfffffff0080addf4: ldr x8, [x8, #0x5e0]
// IOUSBHostDevice: virtual slot 188 -> 189
ldr x8, [x8, #1512]
.globl _n51_wifi_shim_code_fffffff0080addf8
_n51_wifi_shim_code_fffffff0080addf8:
// 0xfffffff0080addf8: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080addfc
_n51_wifi_shim_code_fffffff0080addfc:
// 0xfffffff0080addfc: ldrh w8, [x0, #0xa]
ldrh w8, [x0, #0xa]
.globl _n51_wifi_shim_code_fffffff0080ade00
_n51_wifi_shim_code_fffffff0080ade00:
// 0xfffffff0080ade00: mov w9, #-0x4324
mov w9, #-0x4324
.globl _n51_wifi_shim_code_fffffff0080ade04
_n51_wifi_shim_code_fffffff0080ade04:
// 0xfffffff0080ade04: add w8, w8, w9
add w8, w8, w9
.globl _n51_wifi_shim_code_fffffff0080ade08
_n51_wifi_shim_code_fffffff0080ade08:
// 0xfffffff0080ade08: cmp w8, #0x10
cmp w8, #0x10
.globl _n51_wifi_shim_code_fffffff0080ade0c
_n51_wifi_shim_code_fffffff0080ade0c:
// 0xfffffff0080ade0c: lsl w8, w20, w8
lsl w8, w20, w8
.globl _n51_wifi_shim_code_fffffff0080ade10
_n51_wifi_shim_code_fffffff0080ade10:
// 0xfffffff0080ade10: mov w9, #0x1001
mov w9, #0x1001
.globl _n51_wifi_shim_code_fffffff0080ade14
_n51_wifi_shim_code_fffffff0080ade14:
// 0xfffffff0080ade14: movk w9, #1, lsl #16
movk w9, #1, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ade18
_n51_wifi_shim_code_fffffff0080ade18:
// 0xfffffff0080ade18: and w8, w8, w9
and w8, w8, w9
.globl _n51_wifi_shim_code_fffffff0080ade1c
_n51_wifi_shim_code_fffffff0080ade1c:
// 0xfffffff0080ade1c: ccmp w8, #0, #4, ls
ccmp w8, #0, #4, ls
.globl _n51_wifi_shim_code_fffffff0080ade20
_n51_wifi_shim_code_fffffff0080ade20:
// 0xfffffff0080ade20: b.eq #0xfffffff0080adec4
b.eq _n51_wifi_shim_code_fffffff0080adec4
.globl _n51_wifi_shim_code_fffffff0080ade24
_n51_wifi_shim_code_fffffff0080ade24:
// 0xfffffff0080ade24: ldr w8, [x19, #0xb0]
ldr w8, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ade28
_n51_wifi_shim_code_fffffff0080ade28:
// 0xfffffff0080ade28: str w8, [x19, #0xb4]
str w8, [x19, #0xb4]
.globl _n51_wifi_shim_code_fffffff0080ade2c
_n51_wifi_shim_code_fffffff0080ade2c:
// 0xfffffff0080ade2c: mov w8, #0x704
mov w8, #0x704
.globl _n51_wifi_shim_code_fffffff0080ade30
_n51_wifi_shim_code_fffffff0080ade30:
// 0xfffffff0080ade30: str w8, [x19, #0xb0]
str w8, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ade34
_n51_wifi_shim_code_fffffff0080ade34:
// 0xfffffff0080ade34: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_shim_code_fffffff0080ade38
_n51_wifi_shim_code_fffffff0080ade38:
// 0xfffffff0080ade38: ldr x8, [x8, #0x298]
// Shim: virtual slot 83 -> 84
ldr x8, [x8, #672]
.globl _n51_wifi_shim_code_fffffff0080ade3c
_n51_wifi_shim_code_fffffff0080ade3c:
// 0xfffffff0080ade3c: mov w1, #8
mov w1, #8
.globl _n51_wifi_shim_code_fffffff0080ade40
_n51_wifi_shim_code_fffffff0080ade40:
// 0xfffffff0080ade40: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080ade44
_n51_wifi_shim_code_fffffff0080ade44:
// 0xfffffff0080ade44: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ade48
_n51_wifi_shim_code_fffffff0080ade48:
// 0xfffffff0080ade48: mov w0, #1
mov w0, #1
.globl _n51_wifi_shim_code_fffffff0080ade4c
_n51_wifi_shim_code_fffffff0080ade4c:
// 0xfffffff0080ade4c: b #0xfffffff0080adeb0
b _n51_wifi_shim_code_fffffff0080adeb0
.globl _n51_wifi_shim_code_fffffff0080ade50
_n51_wifi_shim_code_fffffff0080ade50:
// 0xfffffff0080ade50: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_shim_code_fffffff0080ade54
_n51_wifi_shim_code_fffffff0080ade54:
// 0xfffffff0080ade54: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_shim_code_fffffff0080ade58
_n51_wifi_shim_code_fffffff0080ade58:
// 0xfffffff0080ade58: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080ade5c
_n51_wifi_shim_code_fffffff0080ade5c:
// 0xfffffff0080ade5c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ade60
_n51_wifi_shim_code_fffffff0080ade60:
// 0xfffffff0080ade60: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_shim_code_fffffff0080ade64
_n51_wifi_shim_code_fffffff0080ade64:
// 0xfffffff0080ade64: adrp x8, #0xfffffff0071bf000
nop
.globl _n51_wifi_shim_code_fffffff0080ade68
_n51_wifi_shim_code_fffffff0080ade68:
// 0xfffffff0080ade68: add x8, x8, #0xe78
adrp x8, L_n51_wifi_shim_string_fffffff0071bfe78@PAGE
add x8, x8, L_n51_wifi_shim_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ade6c
_n51_wifi_shim_code_fffffff0080ade6c:
// 0xfffffff0080ade6c: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_shim_code_fffffff0080ade70
_n51_wifi_shim_code_fffffff0080ade70:
// 0xfffffff0080ade70: adrp x0, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ade74
_n51_wifi_shim_code_fffffff0080ade74:
// 0xfffffff0080ade74: add x0, x0, #0xa47
adrp x0, L_n51_wifi_shim_string_fffffff00726da47@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00726da47@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ade78
_n51_wifi_shim_code_fffffff0080ade78:
// 0xfffffff0080ade78: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_shim_code_fffffff0080ade7c
_n51_wifi_shim_code_fffffff0080ade7c:
// 0xfffffff0080ade7c: b #0xfffffff0080adeac
b _n51_wifi_shim_code_fffffff0080adeac
.globl _n51_wifi_shim_code_fffffff0080ade80
_n51_wifi_shim_code_fffffff0080ade80:
// 0xfffffff0080ade80: adrp x0, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ade84
_n51_wifi_shim_code_fffffff0080ade84:
// 0xfffffff0080ade84: add x0, x0, #0xa69
adrp x0, L_n51_wifi_shim_string_fffffff00726da69@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00726da69@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ade88
_n51_wifi_shim_code_fffffff0080ade88:
// 0xfffffff0080ade88: b #0xfffffff0080adea0
b _n51_wifi_shim_code_fffffff0080adea0
.globl _n51_wifi_shim_code_fffffff0080ade8c
_n51_wifi_shim_code_fffffff0080ade8c:
// 0xfffffff0080ade8c: adrp x0, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ade90
_n51_wifi_shim_code_fffffff0080ade90:
// 0xfffffff0080ade90: add x0, x0, #0xa78
adrp x0, L_n51_wifi_shim_string_fffffff00726da78@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00726da78@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ade94
_n51_wifi_shim_code_fffffff0080ade94:
// 0xfffffff0080ade94: b #0xfffffff0080adea0
b _n51_wifi_shim_code_fffffff0080adea0
.globl _n51_wifi_shim_code_fffffff0080ade98
_n51_wifi_shim_code_fffffff0080ade98:
// 0xfffffff0080ade98: adrp x0, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ade9c
_n51_wifi_shim_code_fffffff0080ade9c:
// 0xfffffff0080ade9c: add x0, x0, #0xa9a
adrp x0, L_n51_wifi_shim_string_fffffff00726da9a@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00726da9a@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080adea0
_n51_wifi_shim_code_fffffff0080adea0:
// 0xfffffff0080adea0: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_shim_code_fffffff0080adea4
_n51_wifi_shim_code_fffffff0080adea4:
// 0xfffffff0080adea4: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080adea8
_n51_wifi_shim_code_fffffff0080adea8:
// 0xfffffff0080adea8: bl #0xfffffff0080ae1dc
bl _n51_wifi_shim_code_fffffff0080ae1dc
.globl _n51_wifi_shim_code_fffffff0080adeac
_n51_wifi_shim_code_fffffff0080adeac:
// 0xfffffff0080adeac: mov w0, #0
mov w0, #0
.globl _n51_wifi_shim_code_fffffff0080adeb0
_n51_wifi_shim_code_fffffff0080adeb0:
// 0xfffffff0080adeb0: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080adeb4
_n51_wifi_shim_code_fffffff0080adeb4:
// 0xfffffff0080adeb4: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080adeb8
_n51_wifi_shim_code_fffffff0080adeb8:
// 0xfffffff0080adeb8: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080adebc
_n51_wifi_shim_code_fffffff0080adebc:
// 0xfffffff0080adebc: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_shim_code_fffffff0080adec0
_n51_wifi_shim_code_fffffff0080adec0:
// 0xfffffff0080adec0: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080adec4
_n51_wifi_shim_code_fffffff0080adec4:
// 0xfffffff0080adec4: mov x20, #0
mov x20, #0
.globl _n51_wifi_shim_code_fffffff0080adec8
_n51_wifi_shim_code_fffffff0080adec8:
// 0xfffffff0080adec8: b #0xfffffff0080adfac
b _n51_wifi_shim_code_fffffff0080adfac
.globl _n51_wifi_shim_code_fffffff0080adecc
_n51_wifi_shim_code_fffffff0080adecc:
// 0xfffffff0080adecc: mov x20, x0
mov x20, x0
.globl _n51_wifi_shim_code_fffffff0080aded0
_n51_wifi_shim_code_fffffff0080aded0:
// 0xfffffff0080aded0: cbnz x8, #0xfffffff0080adf18
cbnz x8, _n51_wifi_shim_code_fffffff0080adf18
.globl _n51_wifi_shim_code_fffffff0080aded4
_n51_wifi_shim_code_fffffff0080aded4:
// 0xfffffff0080aded4: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080aded8
_n51_wifi_shim_code_fffffff0080aded8:
// 0xfffffff0080aded8: bl #0xfffffff007e0e780
bl _n51_wifi_shim_native_fffffff0061a17f8
.globl _n51_wifi_shim_code_fffffff0080adedc
_n51_wifi_shim_code_fffffff0080adedc:
// 0xfffffff0080adedc: cmp w0, #3
cmp w0, #3
.globl _n51_wifi_shim_code_fffffff0080adee0
_n51_wifi_shim_code_fffffff0080adee0:
// 0xfffffff0080adee0: b.ne #0xfffffff0080adf18
b.ne _n51_wifi_shim_code_fffffff0080adf18
.globl _n51_wifi_shim_code_fffffff0080adee4
_n51_wifi_shim_code_fffffff0080adee4:
// 0xfffffff0080adee4: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080adee8
_n51_wifi_shim_code_fffffff0080adee8:
// 0xfffffff0080adee8: bl #0xfffffff007e0e760
bl _n51_wifi_shim_native_fffffff0061a17d8
.globl _n51_wifi_shim_code_fffffff0080adeec
_n51_wifi_shim_code_fffffff0080adeec:
// 0xfffffff0080adeec: cmp w0, #1
cmp w0, #1
.globl _n51_wifi_shim_code_fffffff0080adef0
_n51_wifi_shim_code_fffffff0080adef0:
// 0xfffffff0080adef0: b.ne #0xfffffff0080adf18
b.ne _n51_wifi_shim_code_fffffff0080adf18
.globl _n51_wifi_shim_code_fffffff0080adef4
_n51_wifi_shim_code_fffffff0080adef4:
// 0xfffffff0080adef4: ldr x21, [x19, #0x90]
ldr x21, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080adef8
_n51_wifi_shim_code_fffffff0080adef8:
// 0xfffffff0080adef8: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080adefc
_n51_wifi_shim_code_fffffff0080adefc:
// 0xfffffff0080adefc: bl #0xfffffff007e0e7a0
bl _n51_wifi_shim_native_fffffff0061a1804
.globl _n51_wifi_shim_code_fffffff0080adf00
_n51_wifi_shim_code_fffffff0080adf00:
// 0xfffffff0080adf00: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_shim_code_fffffff0080adf04
_n51_wifi_shim_code_fffffff0080adf04:
// 0xfffffff0080adf04: ldr x8, [x8, #0x588]
// IOUSBHostInterface: virtual slot 177 -> 178
ldr x8, [x8, #1424]
.globl _n51_wifi_shim_code_fffffff0080adf08
_n51_wifi_shim_code_fffffff0080adf08:
// 0xfffffff0080adf08: mov x1, x0
mov x1, x0
.globl _n51_wifi_shim_code_fffffff0080adf0c
_n51_wifi_shim_code_fffffff0080adf0c:
// 0xfffffff0080adf0c: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080adf10
_n51_wifi_shim_code_fffffff0080adf10:
// 0xfffffff0080adf10: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080adf14
_n51_wifi_shim_code_fffffff0080adf14:
// 0xfffffff0080adf14: str x0, [x19, #0xd0]
str x0, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080adf18
_n51_wifi_shim_code_fffffff0080adf18:
// 0xfffffff0080adf18: ldr x8, [x19, #0xd8]
ldr x8, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080adf1c
_n51_wifi_shim_code_fffffff0080adf1c:
// 0xfffffff0080adf1c: cbnz x8, #0xfffffff0080adf64
cbnz x8, _n51_wifi_shim_code_fffffff0080adf64
.globl _n51_wifi_shim_code_fffffff0080adf20
_n51_wifi_shim_code_fffffff0080adf20:
// 0xfffffff0080adf20: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080adf24
_n51_wifi_shim_code_fffffff0080adf24:
// 0xfffffff0080adf24: bl #0xfffffff007e0e780
bl _n51_wifi_shim_native_fffffff0061a17f8
.globl _n51_wifi_shim_code_fffffff0080adf28
_n51_wifi_shim_code_fffffff0080adf28:
// 0xfffffff0080adf28: cmp w0, #2
cmp w0, #2
.globl _n51_wifi_shim_code_fffffff0080adf2c
_n51_wifi_shim_code_fffffff0080adf2c:
// 0xfffffff0080adf2c: b.ne #0xfffffff0080adf64
b.ne _n51_wifi_shim_code_fffffff0080adf64
.globl _n51_wifi_shim_code_fffffff0080adf30
_n51_wifi_shim_code_fffffff0080adf30:
// 0xfffffff0080adf30: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080adf34
_n51_wifi_shim_code_fffffff0080adf34:
// 0xfffffff0080adf34: bl #0xfffffff007e0e760
bl _n51_wifi_shim_native_fffffff0061a17d8
.globl _n51_wifi_shim_code_fffffff0080adf38
_n51_wifi_shim_code_fffffff0080adf38:
// 0xfffffff0080adf38: cmp w0, #1
cmp w0, #1
.globl _n51_wifi_shim_code_fffffff0080adf3c
_n51_wifi_shim_code_fffffff0080adf3c:
// 0xfffffff0080adf3c: b.ne #0xfffffff0080adf64
b.ne _n51_wifi_shim_code_fffffff0080adf64
.globl _n51_wifi_shim_code_fffffff0080adf40
_n51_wifi_shim_code_fffffff0080adf40:
// 0xfffffff0080adf40: ldr x21, [x19, #0x90]
ldr x21, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080adf44
_n51_wifi_shim_code_fffffff0080adf44:
// 0xfffffff0080adf44: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080adf48
_n51_wifi_shim_code_fffffff0080adf48:
// 0xfffffff0080adf48: bl #0xfffffff007e0e7a0
bl _n51_wifi_shim_native_fffffff0061a1804
.globl _n51_wifi_shim_code_fffffff0080adf4c
_n51_wifi_shim_code_fffffff0080adf4c:
// 0xfffffff0080adf4c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_shim_code_fffffff0080adf50
_n51_wifi_shim_code_fffffff0080adf50:
// 0xfffffff0080adf50: ldr x8, [x8, #0x588]
// IOUSBHostInterface: virtual slot 177 -> 178
ldr x8, [x8, #1424]
.globl _n51_wifi_shim_code_fffffff0080adf54
_n51_wifi_shim_code_fffffff0080adf54:
// 0xfffffff0080adf54: mov x1, x0
mov x1, x0
.globl _n51_wifi_shim_code_fffffff0080adf58
_n51_wifi_shim_code_fffffff0080adf58:
// 0xfffffff0080adf58: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080adf5c
_n51_wifi_shim_code_fffffff0080adf5c:
// 0xfffffff0080adf5c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080adf60
_n51_wifi_shim_code_fffffff0080adf60:
// 0xfffffff0080adf60: str x0, [x19, #0xd8]
str x0, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080adf64
_n51_wifi_shim_code_fffffff0080adf64:
// 0xfffffff0080adf64: ldr x8, [x19, #0xe0]
ldr x8, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080adf68
_n51_wifi_shim_code_fffffff0080adf68:
// 0xfffffff0080adf68: cbnz x8, #0xfffffff0080adfac
cbnz x8, _n51_wifi_shim_code_fffffff0080adfac
.globl _n51_wifi_shim_code_fffffff0080adf6c
_n51_wifi_shim_code_fffffff0080adf6c:
// 0xfffffff0080adf6c: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080adf70
_n51_wifi_shim_code_fffffff0080adf70:
// 0xfffffff0080adf70: bl #0xfffffff007e0e780
bl _n51_wifi_shim_native_fffffff0061a17f8
.globl _n51_wifi_shim_code_fffffff0080adf74
_n51_wifi_shim_code_fffffff0080adf74:
// 0xfffffff0080adf74: cmp w0, #2
cmp w0, #2
.globl _n51_wifi_shim_code_fffffff0080adf78
_n51_wifi_shim_code_fffffff0080adf78:
// 0xfffffff0080adf78: b.ne #0xfffffff0080adfac
b.ne _n51_wifi_shim_code_fffffff0080adfac
.globl _n51_wifi_shim_code_fffffff0080adf7c
_n51_wifi_shim_code_fffffff0080adf7c:
// 0xfffffff0080adf7c: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080adf80
_n51_wifi_shim_code_fffffff0080adf80:
// 0xfffffff0080adf80: bl #0xfffffff007e0e760
bl _n51_wifi_shim_native_fffffff0061a17d8
.globl _n51_wifi_shim_code_fffffff0080adf84
_n51_wifi_shim_code_fffffff0080adf84:
// 0xfffffff0080adf84: cbnz w0, #0xfffffff0080adfac
cbnz w0, _n51_wifi_shim_code_fffffff0080adfac
.globl _n51_wifi_shim_code_fffffff0080adf88
_n51_wifi_shim_code_fffffff0080adf88:
// 0xfffffff0080adf88: ldr x21, [x19, #0x90]
ldr x21, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080adf8c
_n51_wifi_shim_code_fffffff0080adf8c:
// 0xfffffff0080adf8c: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080adf90
_n51_wifi_shim_code_fffffff0080adf90:
// 0xfffffff0080adf90: bl #0xfffffff007e0e7a0
bl _n51_wifi_shim_native_fffffff0061a1804
.globl _n51_wifi_shim_code_fffffff0080adf94
_n51_wifi_shim_code_fffffff0080adf94:
// 0xfffffff0080adf94: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_shim_code_fffffff0080adf98
_n51_wifi_shim_code_fffffff0080adf98:
// 0xfffffff0080adf98: ldr x8, [x8, #0x588]
// IOUSBHostInterface: virtual slot 177 -> 178
ldr x8, [x8, #1424]
.globl _n51_wifi_shim_code_fffffff0080adf9c
_n51_wifi_shim_code_fffffff0080adf9c:
// 0xfffffff0080adf9c: mov x1, x0
mov x1, x0
.globl _n51_wifi_shim_code_fffffff0080adfa0
_n51_wifi_shim_code_fffffff0080adfa0:
// 0xfffffff0080adfa0: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080adfa4
_n51_wifi_shim_code_fffffff0080adfa4:
// 0xfffffff0080adfa4: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080adfa8
_n51_wifi_shim_code_fffffff0080adfa8:
// 0xfffffff0080adfa8: str x0, [x19, #0xe0]
str x0, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080adfac
_n51_wifi_shim_code_fffffff0080adfac:
// 0xfffffff0080adfac: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080adfb0
_n51_wifi_shim_code_fffffff0080adfb0:
// 0xfffffff0080adfb0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080adfb4
_n51_wifi_shim_code_fffffff0080adfb4:
// 0xfffffff0080adfb4: ldr x8, [x8, #0x560]
// IOUSBHostInterface: virtual slot 172 -> 173
ldr x8, [x8, #1384]
.globl _n51_wifi_shim_code_fffffff0080adfb8
_n51_wifi_shim_code_fffffff0080adfb8:
// 0xfffffff0080adfb8: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080adfbc
_n51_wifi_shim_code_fffffff0080adfbc:
// 0xfffffff0080adfbc: mov x21, x0
mov x21, x0
.globl _n51_wifi_shim_code_fffffff0080adfc0
_n51_wifi_shim_code_fffffff0080adfc0:
// 0xfffffff0080adfc0: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080adfc4
_n51_wifi_shim_code_fffffff0080adfc4:
// 0xfffffff0080adfc4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080adfc8
_n51_wifi_shim_code_fffffff0080adfc8:
// 0xfffffff0080adfc8: ldr x8, [x8, #0x568]
// IOUSBHostInterface: virtual slot 173 -> 174
ldr x8, [x8, #1392]
.globl _n51_wifi_shim_code_fffffff0080adfcc
_n51_wifi_shim_code_fffffff0080adfcc:
// 0xfffffff0080adfcc: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080adfd0
_n51_wifi_shim_code_fffffff0080adfd0:
// 0xfffffff0080adfd0: mov x1, x0
mov x1, x0
.globl _n51_wifi_shim_code_fffffff0080adfd4
_n51_wifi_shim_code_fffffff0080adfd4:
// 0xfffffff0080adfd4: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080adfd8
_n51_wifi_shim_code_fffffff0080adfd8:
// 0xfffffff0080adfd8: mov x2, x20
mov x2, x20
.globl _n51_wifi_shim_code_fffffff0080adfdc
_n51_wifi_shim_code_fffffff0080adfdc:
// 0xfffffff0080adfdc: bl #0xfffffff007e0e63c
bl _n51_wifi_shim_native_fffffff0061a149c
.globl _n51_wifi_shim_code_fffffff0080adfe0
_n51_wifi_shim_code_fffffff0080adfe0:
// 0xfffffff0080adfe0: ldr x8, [x19, #0xd0]
ldr x8, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080adfe4
_n51_wifi_shim_code_fffffff0080adfe4:
// 0xfffffff0080adfe4: cbnz x0, #0xfffffff0080adecc
cbnz x0, _n51_wifi_shim_code_fffffff0080adecc
.globl _n51_wifi_shim_code_fffffff0080adfe8
_n51_wifi_shim_code_fffffff0080adfe8:
// 0xfffffff0080adfe8: cbz x8, #0xfffffff0080ae008
cbz x8, _n51_wifi_shim_code_fffffff0080ae008
.globl _n51_wifi_shim_code_fffffff0080adfec
_n51_wifi_shim_code_fffffff0080adfec:
// 0xfffffff0080adfec: ldr x8, [x19, #0xd8]
ldr x8, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080adff0
_n51_wifi_shim_code_fffffff0080adff0:
// 0xfffffff0080adff0: cbz x8, #0xfffffff0080ae014
cbz x8, _n51_wifi_shim_code_fffffff0080ae014
.globl _n51_wifi_shim_code_fffffff0080adff4
_n51_wifi_shim_code_fffffff0080adff4:
// 0xfffffff0080adff4: ldr x8, [x19, #0xe0]
ldr x8, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080adff8
_n51_wifi_shim_code_fffffff0080adff8:
// 0xfffffff0080adff8: cbnz x8, #0xfffffff0080ade24
cbnz x8, _n51_wifi_shim_code_fffffff0080ade24
.globl _n51_wifi_shim_code_fffffff0080adffc
_n51_wifi_shim_code_fffffff0080adffc:
// 0xfffffff0080adffc: adrp x0, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae000
_n51_wifi_shim_code_fffffff0080ae000:
// 0xfffffff0080ae000: add x0, x0, #0xb0d
adrp x0, L_n51_wifi_shim_string_fffffff00726db0d@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00726db0d@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae004
_n51_wifi_shim_code_fffffff0080ae004:
// 0xfffffff0080ae004: b #0xfffffff0080adea0
b _n51_wifi_shim_code_fffffff0080adea0
.globl _n51_wifi_shim_code_fffffff0080ae008
_n51_wifi_shim_code_fffffff0080ae008:
// 0xfffffff0080ae008: adrp x0, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae00c
_n51_wifi_shim_code_fffffff0080ae00c:
// 0xfffffff0080ae00c: add x0, x0, #0xab4
adrp x0, L_n51_wifi_shim_string_fffffff00726dab4@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00726dab4@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae010
_n51_wifi_shim_code_fffffff0080ae010:
// 0xfffffff0080ae010: b #0xfffffff0080adea0
b _n51_wifi_shim_code_fffffff0080adea0
.globl _n51_wifi_shim_code_fffffff0080ae014
_n51_wifi_shim_code_fffffff0080ae014:
// 0xfffffff0080ae014: adrp x0, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae018
_n51_wifi_shim_code_fffffff0080ae018:
// 0xfffffff0080ae018: add x0, x0, #0xae3
adrp x0, L_n51_wifi_shim_string_fffffff00726dae3@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00726dae3@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae01c
_n51_wifi_shim_code_fffffff0080ae01c:
// 0xfffffff0080ae01c: b #0xfffffff0080adea0
b _n51_wifi_shim_code_fffffff0080adea0
.globl _n51_wifi_shim_code_fffffff0080ae020
_n51_wifi_shim_code_fffffff0080ae020:
// 0xfffffff0080ae020: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_shim_code_fffffff0080ae024
_n51_wifi_shim_code_fffffff0080ae024:
// 0xfffffff0080ae024: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae028
_n51_wifi_shim_code_fffffff0080ae028:
// 0xfffffff0080ae028: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080ae02c
_n51_wifi_shim_code_fffffff0080ae02c:
// 0xfffffff0080ae02c: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_shim_code_fffffff0080ae030
_n51_wifi_shim_code_fffffff0080ae030:
// 0xfffffff0080ae030: mov x19, x1
mov x19, x1
.globl _n51_wifi_shim_code_fffffff0080ae034
_n51_wifi_shim_code_fffffff0080ae034:
// 0xfffffff0080ae034: mov x20, x0
mov x20, x0
.globl _n51_wifi_shim_code_fffffff0080ae038
_n51_wifi_shim_code_fffffff0080ae038:
// 0xfffffff0080ae038: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae03c
_n51_wifi_shim_code_fffffff0080ae03c:
// 0xfffffff0080ae03c: str w8, [x0, #0xb4]
str w8, [x0, #0xb4]
.globl _n51_wifi_shim_code_fffffff0080ae040
_n51_wifi_shim_code_fffffff0080ae040:
// 0xfffffff0080ae040: mov w8, #0x100d
mov w8, #0x100d
.globl _n51_wifi_shim_code_fffffff0080ae044
_n51_wifi_shim_code_fffffff0080ae044:
// 0xfffffff0080ae044: str w8, [x0, #0xb0]
str w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae048
_n51_wifi_shim_code_fffffff0080ae048:
// 0xfffffff0080ae048: bl #0xfffffff0080ae128
bl _n51_wifi_shim_code_fffffff0080ae128
.globl _n51_wifi_shim_code_fffffff0080ae04c
_n51_wifi_shim_code_fffffff0080ae04c:
// 0xfffffff0080ae04c: ldr x8, [x20, #0xa0]
ldr x8, [x20, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae050
_n51_wifi_shim_code_fffffff0080ae050:
// 0xfffffff0080ae050: cbz x8, #0xfffffff0080ae094
cbz x8, _n51_wifi_shim_code_fffffff0080ae094
.globl _n51_wifi_shim_code_fffffff0080ae054
_n51_wifi_shim_code_fffffff0080ae054:
// 0xfffffff0080ae054: ldr x0, [x20, #0xa8]
ldr x0, [x20, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080ae058
_n51_wifi_shim_code_fffffff0080ae058:
// 0xfffffff0080ae058: cbz x0, #0xfffffff0080ae074
cbz x0, _n51_wifi_shim_code_fffffff0080ae074
.globl _n51_wifi_shim_code_fffffff0080ae05c
_n51_wifi_shim_code_fffffff0080ae05c:
// 0xfffffff0080ae05c: ldr w8, [x20, #0xb8]
ldr w8, [x20, #0xb8]
.globl _n51_wifi_shim_code_fffffff0080ae060
_n51_wifi_shim_code_fffffff0080ae060:
// 0xfffffff0080ae060: cbz w8, #0xfffffff0080ae074
cbz w8, _n51_wifi_shim_code_fffffff0080ae074
.globl _n51_wifi_shim_code_fffffff0080ae064
_n51_wifi_shim_code_fffffff0080ae064:
// 0xfffffff0080ae064: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_shim_code_fffffff0080ae068
_n51_wifi_shim_code_fffffff0080ae068:
// 0xfffffff0080ae068: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_shim_code_fffffff0080ae06c
_n51_wifi_shim_code_fffffff0080ae06c:
// 0xfffffff0080ae06c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_shim_code_fffffff0080ae070
_n51_wifi_shim_code_fffffff0080ae070:
// 0xfffffff0080ae070: b.ge #0xfffffff0080ae0b8
b.ge _n51_wifi_shim_code_fffffff0080ae0b8
.globl _n51_wifi_shim_code_fffffff0080ae074
_n51_wifi_shim_code_fffffff0080ae074:
// 0xfffffff0080ae074: ldr x0, [x20, #0x90]
ldr x0, [x20, #0x90]
.globl _n51_wifi_shim_code_fffffff0080ae078
_n51_wifi_shim_code_fffffff0080ae078:
// 0xfffffff0080ae078: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae07c
_n51_wifi_shim_code_fffffff0080ae07c:
// 0xfffffff0080ae07c: ldr x8, [x8, #0x370]
// IOUSBHostInterface: virtual slot 110 -> 111
ldr x8, [x8, #888]
.globl _n51_wifi_shim_code_fffffff0080ae080
_n51_wifi_shim_code_fffffff0080ae080:
// 0xfffffff0080ae080: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae084
_n51_wifi_shim_code_fffffff0080ae084:
// 0xfffffff0080ae084: ldr x1, [x20, #0xa0]
ldr x1, [x20, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae088
_n51_wifi_shim_code_fffffff0080ae088:
// 0xfffffff0080ae088: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae08c
_n51_wifi_shim_code_fffffff0080ae08c:
// 0xfffffff0080ae08c: ldr x8, [x8, #0xa0]
// IOWorkLoop: virtual slot 20 -> 21
ldr x8, [x8, #168]
.globl _n51_wifi_shim_code_fffffff0080ae090
_n51_wifi_shim_code_fffffff0080ae090:
// 0xfffffff0080ae090: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae094
_n51_wifi_shim_code_fffffff0080ae094:
// 0xfffffff0080ae094: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_shim_code_fffffff0080ae098
_n51_wifi_shim_code_fffffff0080ae098:
// 0xfffffff0080ae098: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080ae09c
_n51_wifi_shim_code_fffffff0080ae09c:
// 0xfffffff0080ae09c: ldr x2, [x8, #0x6f0]
adrp x2, _n51_wifi_shim_service_slot_87@GOTPAGE
ldr x2, [x2, _n51_wifi_shim_service_slot_87@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080ae0a0
_n51_wifi_shim_code_fffffff0080ae0a0:
// 0xfffffff0080ae0a0: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080ae0a4
_n51_wifi_shim_code_fffffff0080ae0a4:
// 0xfffffff0080ae0a4: mov x1, x19
mov x1, x19
.globl _n51_wifi_shim_code_fffffff0080ae0a8
_n51_wifi_shim_code_fffffff0080ae0a8:
// 0xfffffff0080ae0a8: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080ae0ac
_n51_wifi_shim_code_fffffff0080ae0ac:
// 0xfffffff0080ae0ac: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae0b0
_n51_wifi_shim_code_fffffff0080ae0b0:
// 0xfffffff0080ae0b0: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_shim_code_fffffff0080ae0b4
_n51_wifi_shim_code_fffffff0080ae0b4:
// 0xfffffff0080ae0b4: br x2
br x2
.globl _n51_wifi_shim_code_fffffff0080ae0b8
_n51_wifi_shim_code_fffffff0080ae0b8:
// 0xfffffff0080ae0b8: mov w8, #0x10a
mov w8, #0x10a
.globl _n51_wifi_shim_code_fffffff0080ae0bc
_n51_wifi_shim_code_fffffff0080ae0bc:
// 0xfffffff0080ae0bc: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_shim_code_fffffff0080ae0c0
_n51_wifi_shim_code_fffffff0080ae0c0:
// 0xfffffff0080ae0c0: add x9, x9, #0xe7e
adrp x9, L_n51_wifi_shim_string_fffffff0071bfe7e@PAGE
add x9, x9, L_n51_wifi_shim_string_fffffff0071bfe7e@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae0c4
_n51_wifi_shim_code_fffffff0080ae0c4:
// 0xfffffff0080ae0c4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_shim_code_fffffff0080ae0c8
_n51_wifi_shim_code_fffffff0080ae0c8:
// 0xfffffff0080ae0c8: adrp x1, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae0cc
_n51_wifi_shim_code_fffffff0080ae0cc:
// 0xfffffff0080ae0cc: add x1, x1, #0xa25
adrp x1, L_n51_wifi_shim_string_fffffff00726da25@PAGE
add x1, x1, L_n51_wifi_shim_string_fffffff00726da25@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae0d0
_n51_wifi_shim_code_fffffff0080ae0d0:
// 0xfffffff0080ae0d0: bl #0xfffffff007f69998
bl _n51_wifi_shim_native_fffffff005f568b8
.globl _n51_wifi_shim_code_fffffff0080ae0d4
_n51_wifi_shim_code_fffffff0080ae0d4:
// 0xfffffff0080ae0d4: b #0xfffffff0080ae074
b _n51_wifi_shim_code_fffffff0080ae074
.globl _n51_wifi_shim_code_fffffff0080ae0d8
_n51_wifi_shim_code_fffffff0080ae0d8:
// 0xfffffff0080ae0d8: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae0dc
_n51_wifi_shim_code_fffffff0080ae0dc:
// 0xfffffff0080ae0dc: str w8, [x0, #0xb4]
str w8, [x0, #0xb4]
.globl _n51_wifi_shim_code_fffffff0080ae0e0
_n51_wifi_shim_code_fffffff0080ae0e0:
// 0xfffffff0080ae0e0: mov w8, #0x1009
mov w8, #0x1009
.globl _n51_wifi_shim_code_fffffff0080ae0e4
_n51_wifi_shim_code_fffffff0080ae0e4:
// 0xfffffff0080ae0e4: str w8, [x0, #0xb0]
str w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae0e8
_n51_wifi_shim_code_fffffff0080ae0e8:
// 0xfffffff0080ae0e8: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_shim_code_fffffff0080ae0ec
_n51_wifi_shim_code_fffffff0080ae0ec:
// 0xfffffff0080ae0ec: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080ae0f0
_n51_wifi_shim_code_fffffff0080ae0f0:
// 0xfffffff0080ae0f0: ldr x2, [x8, #0x728]
adrp x2, _n51_wifi_shim_service_slot_94@GOTPAGE
ldr x2, [x2, _n51_wifi_shim_service_slot_94@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080ae0f4
_n51_wifi_shim_code_fffffff0080ae0f4:
// 0xfffffff0080ae0f4: br x2
br x2
.globl _n51_wifi_shim_code_fffffff0080ae0f8
_n51_wifi_shim_code_fffffff0080ae0f8:
// 0xfffffff0080ae0f8: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae0fc
_n51_wifi_shim_code_fffffff0080ae0fc:
// 0xfffffff0080ae0fc: str w8, [x0, #0xb4]
str w8, [x0, #0xb4]
.globl _n51_wifi_shim_code_fffffff0080ae100
_n51_wifi_shim_code_fffffff0080ae100:
// 0xfffffff0080ae100: mov w8, #0x100c
mov w8, #0x100c
.globl _n51_wifi_shim_code_fffffff0080ae104
_n51_wifi_shim_code_fffffff0080ae104:
// 0xfffffff0080ae104: str w8, [x0, #0xb0]
str w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae108
_n51_wifi_shim_code_fffffff0080ae108:
// 0xfffffff0080ae108: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_shim_code_fffffff0080ae10c
_n51_wifi_shim_code_fffffff0080ae10c:
// 0xfffffff0080ae10c: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080ae110
_n51_wifi_shim_code_fffffff0080ae110:
// 0xfffffff0080ae110: ldr x2, [x8, #0x7a0]
adrp x2, _n51_wifi_shim_service_slot_109@GOTPAGE
ldr x2, [x2, _n51_wifi_shim_service_slot_109@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080ae114
_n51_wifi_shim_code_fffffff0080ae114:
// 0xfffffff0080ae114: br x2
br x2
.globl _n51_wifi_shim_code_fffffff0080ae118
_n51_wifi_shim_code_fffffff0080ae118:
// 0xfffffff0080ae118: ldr x0, [x0, #0x90]
ldr x0, [x0, #0x90]
.globl _n51_wifi_shim_code_fffffff0080ae11c
_n51_wifi_shim_code_fffffff0080ae11c:
// 0xfffffff0080ae11c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae120
_n51_wifi_shim_code_fffffff0080ae120:
// 0xfffffff0080ae120: ldr x2, [x8, #0x468]
// IOUSBHostInterface: virtual slot 141 -> 142
ldr x2, [x8, #1136]
.globl _n51_wifi_shim_code_fffffff0080ae124
_n51_wifi_shim_code_fffffff0080ae124:
// 0xfffffff0080ae124: br x2
br x2
.globl _n51_wifi_shim_code_fffffff0080ae128
_n51_wifi_shim_code_fffffff0080ae128:
// 0xfffffff0080ae128: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080ae12c
_n51_wifi_shim_code_fffffff0080ae12c:
// 0xfffffff0080ae12c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae130
_n51_wifi_shim_code_fffffff0080ae130:
// 0xfffffff0080ae130: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080ae134
_n51_wifi_shim_code_fffffff0080ae134:
// 0xfffffff0080ae134: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080ae138
_n51_wifi_shim_code_fffffff0080ae138:
// 0xfffffff0080ae138: bl #0xfffffff0080ae178
bl _n51_wifi_shim_code_fffffff0080ae178
.globl _n51_wifi_shim_code_fffffff0080ae13c
_n51_wifi_shim_code_fffffff0080ae13c:
// 0xfffffff0080ae13c: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080ae140
_n51_wifi_shim_code_fffffff0080ae140:
// 0xfffffff0080ae140: cbz x0, #0xfffffff0080ae16c
cbz x0, _n51_wifi_shim_code_fffffff0080ae16c
.globl _n51_wifi_shim_code_fffffff0080ae144
_n51_wifi_shim_code_fffffff0080ae144:
// 0xfffffff0080ae144: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080ae148
_n51_wifi_shim_code_fffffff0080ae148:
// 0xfffffff0080ae148: cbz w8, #0xfffffff0080ae16c
cbz w8, _n51_wifi_shim_code_fffffff0080ae16c
.globl _n51_wifi_shim_code_fffffff0080ae14c
_n51_wifi_shim_code_fffffff0080ae14c:
// 0xfffffff0080ae14c: strb wzr, [x19, #0x88]
strb wzr, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080ae150
_n51_wifi_shim_code_fffffff0080ae150:
// 0xfffffff0080ae150: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae154
_n51_wifi_shim_code_fffffff0080ae154:
// 0xfffffff0080ae154: ldr x3, [x8, #0x2c0]
// IOUSBHostInterface: virtual slot 88 -> 89
ldr x3, [x8, #712]
.globl _n51_wifi_shim_code_fffffff0080ae158
_n51_wifi_shim_code_fffffff0080ae158:
// 0xfffffff0080ae158: mov w2, #0
mov w2, #0
.globl _n51_wifi_shim_code_fffffff0080ae15c
_n51_wifi_shim_code_fffffff0080ae15c:
// 0xfffffff0080ae15c: mov x1, x19
mov x1, x19
.globl _n51_wifi_shim_code_fffffff0080ae160
_n51_wifi_shim_code_fffffff0080ae160:
// 0xfffffff0080ae160: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae164
_n51_wifi_shim_code_fffffff0080ae164:
// 0xfffffff0080ae164: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080ae168
_n51_wifi_shim_code_fffffff0080ae168:
// 0xfffffff0080ae168: br x3
br x3
.globl _n51_wifi_shim_code_fffffff0080ae16c
_n51_wifi_shim_code_fffffff0080ae16c:
// 0xfffffff0080ae16c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae170
_n51_wifi_shim_code_fffffff0080ae170:
// 0xfffffff0080ae170: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080ae174
_n51_wifi_shim_code_fffffff0080ae174:
// 0xfffffff0080ae174: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080ae178
_n51_wifi_shim_code_fffffff0080ae178:
// 0xfffffff0080ae178: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080ae17c
_n51_wifi_shim_code_fffffff0080ae17c:
// 0xfffffff0080ae17c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae180
_n51_wifi_shim_code_fffffff0080ae180:
// 0xfffffff0080ae180: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080ae184
_n51_wifi_shim_code_fffffff0080ae184:
// 0xfffffff0080ae184: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080ae188
_n51_wifi_shim_code_fffffff0080ae188:
// 0xfffffff0080ae188: ldr x0, [x0, #0xe0]
ldr x0, [x0, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae18c
_n51_wifi_shim_code_fffffff0080ae18c:
// 0xfffffff0080ae18c: cbz x0, #0xfffffff0080ae1a0
cbz x0, _n51_wifi_shim_code_fffffff0080ae1a0
.globl _n51_wifi_shim_code_fffffff0080ae190
_n51_wifi_shim_code_fffffff0080ae190:
// 0xfffffff0080ae190: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae194
_n51_wifi_shim_code_fffffff0080ae194:
// 0xfffffff0080ae194: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae198
_n51_wifi_shim_code_fffffff0080ae198:
// 0xfffffff0080ae198: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae19c
_n51_wifi_shim_code_fffffff0080ae19c:
// 0xfffffff0080ae19c: str xzr, [x19, #0xe0]
str xzr, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae1a0
_n51_wifi_shim_code_fffffff0080ae1a0:
// 0xfffffff0080ae1a0: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080ae1a4
_n51_wifi_shim_code_fffffff0080ae1a4:
// 0xfffffff0080ae1a4: cbz x0, #0xfffffff0080ae1b8
cbz x0, _n51_wifi_shim_code_fffffff0080ae1b8
.globl _n51_wifi_shim_code_fffffff0080ae1a8
_n51_wifi_shim_code_fffffff0080ae1a8:
// 0xfffffff0080ae1a8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae1ac
_n51_wifi_shim_code_fffffff0080ae1ac:
// 0xfffffff0080ae1ac: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae1b0
_n51_wifi_shim_code_fffffff0080ae1b0:
// 0xfffffff0080ae1b0: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae1b4
_n51_wifi_shim_code_fffffff0080ae1b4:
// 0xfffffff0080ae1b4: str xzr, [x19, #0xd8]
str xzr, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080ae1b8
_n51_wifi_shim_code_fffffff0080ae1b8:
// 0xfffffff0080ae1b8: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae1bc
_n51_wifi_shim_code_fffffff0080ae1bc:
// 0xfffffff0080ae1bc: cbz x0, #0xfffffff0080ae1d0
cbz x0, _n51_wifi_shim_code_fffffff0080ae1d0
.globl _n51_wifi_shim_code_fffffff0080ae1c0
_n51_wifi_shim_code_fffffff0080ae1c0:
// 0xfffffff0080ae1c0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae1c4
_n51_wifi_shim_code_fffffff0080ae1c4:
// 0xfffffff0080ae1c4: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae1c8
_n51_wifi_shim_code_fffffff0080ae1c8:
// 0xfffffff0080ae1c8: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae1cc
_n51_wifi_shim_code_fffffff0080ae1cc:
// 0xfffffff0080ae1cc: str xzr, [x19, #0xd0]
str xzr, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae1d0
_n51_wifi_shim_code_fffffff0080ae1d0:
// 0xfffffff0080ae1d0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae1d4
_n51_wifi_shim_code_fffffff0080ae1d4:
// 0xfffffff0080ae1d4: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080ae1d8
_n51_wifi_shim_code_fffffff0080ae1d8:
// 0xfffffff0080ae1d8: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080ae1dc
_n51_wifi_shim_code_fffffff0080ae1dc:
// 0xfffffff0080ae1dc: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080ae1e0
_n51_wifi_shim_code_fffffff0080ae1e0:
// 0xfffffff0080ae1e0: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae1e4
_n51_wifi_shim_code_fffffff0080ae1e4:
// 0xfffffff0080ae1e4: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080ae1e8
_n51_wifi_shim_code_fffffff0080ae1e8:
// 0xfffffff0080ae1e8: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080ae1ec
_n51_wifi_shim_code_fffffff0080ae1ec:
// 0xfffffff0080ae1ec: bl #0xfffffff0080ae178
bl _n51_wifi_shim_code_fffffff0080ae178
.globl _n51_wifi_shim_code_fffffff0080ae1f0
_n51_wifi_shim_code_fffffff0080ae1f0:
// 0xfffffff0080ae1f0: ldr x0, [x19, #0xa0]
ldr x0, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae1f4
_n51_wifi_shim_code_fffffff0080ae1f4:
// 0xfffffff0080ae1f4: cbz x0, #0xfffffff0080ae204
cbz x0, _n51_wifi_shim_code_fffffff0080ae204
.globl _n51_wifi_shim_code_fffffff0080ae1f8
_n51_wifi_shim_code_fffffff0080ae1f8:
// 0xfffffff0080ae1f8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae1fc
_n51_wifi_shim_code_fffffff0080ae1fc:
// 0xfffffff0080ae1fc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae200
_n51_wifi_shim_code_fffffff0080ae200:
// 0xfffffff0080ae200: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae204
_n51_wifi_shim_code_fffffff0080ae204:
// 0xfffffff0080ae204: str xzr, [x19, #0xa0]
str xzr, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae208
_n51_wifi_shim_code_fffffff0080ae208:
// 0xfffffff0080ae208: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080ae20c
_n51_wifi_shim_code_fffffff0080ae20c:
// 0xfffffff0080ae20c: cbz x0, #0xfffffff0080ae244
cbz x0, _n51_wifi_shim_code_fffffff0080ae244
.globl _n51_wifi_shim_code_fffffff0080ae210
_n51_wifi_shim_code_fffffff0080ae210:
// 0xfffffff0080ae210: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080ae214
_n51_wifi_shim_code_fffffff0080ae214:
// 0xfffffff0080ae214: cbz w8, #0xfffffff0080ae234
cbz w8, _n51_wifi_shim_code_fffffff0080ae234
.globl _n51_wifi_shim_code_fffffff0080ae218
_n51_wifi_shim_code_fffffff0080ae218:
// 0xfffffff0080ae218: strb wzr, [x19, #0x88]
strb wzr, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080ae21c
_n51_wifi_shim_code_fffffff0080ae21c:
// 0xfffffff0080ae21c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae220
_n51_wifi_shim_code_fffffff0080ae220:
// 0xfffffff0080ae220: ldr x8, [x8, #0x2c0]
// IOUSBHostInterface: virtual slot 88 -> 89
ldr x8, [x8, #712]
.globl _n51_wifi_shim_code_fffffff0080ae224
_n51_wifi_shim_code_fffffff0080ae224:
// 0xfffffff0080ae224: mov w2, #0
mov w2, #0
.globl _n51_wifi_shim_code_fffffff0080ae228
_n51_wifi_shim_code_fffffff0080ae228:
// 0xfffffff0080ae228: mov x1, x19
mov x1, x19
.globl _n51_wifi_shim_code_fffffff0080ae22c
_n51_wifi_shim_code_fffffff0080ae22c:
// 0xfffffff0080ae22c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae230
_n51_wifi_shim_code_fffffff0080ae230:
// 0xfffffff0080ae230: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080ae234
_n51_wifi_shim_code_fffffff0080ae234:
// 0xfffffff0080ae234: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae238
_n51_wifi_shim_code_fffffff0080ae238:
// 0xfffffff0080ae238: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae23c
_n51_wifi_shim_code_fffffff0080ae23c:
// 0xfffffff0080ae23c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae240
_n51_wifi_shim_code_fffffff0080ae240:
// 0xfffffff0080ae240: str xzr, [x19, #0x90]
str xzr, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080ae244
_n51_wifi_shim_code_fffffff0080ae244:
// 0xfffffff0080ae244: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae248
_n51_wifi_shim_code_fffffff0080ae248:
// 0xfffffff0080ae248: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080ae24c
_n51_wifi_shim_code_fffffff0080ae24c:
// 0xfffffff0080ae24c: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080ae250
_n51_wifi_shim_code_fffffff0080ae250:
// 0xfffffff0080ae250: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080ae254
_n51_wifi_shim_code_fffffff0080ae254:
// 0xfffffff0080ae254: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae258
_n51_wifi_shim_code_fffffff0080ae258:
// 0xfffffff0080ae258: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080ae25c
_n51_wifi_shim_code_fffffff0080ae25c:
// 0xfffffff0080ae25c: mov x20, x1
mov x20, x1
.globl _n51_wifi_shim_code_fffffff0080ae260
_n51_wifi_shim_code_fffffff0080ae260:
// 0xfffffff0080ae260: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080ae264
_n51_wifi_shim_code_fffffff0080ae264:
// 0xfffffff0080ae264: cbz w1, #0xfffffff0080ae270
cbz w1, _n51_wifi_shim_code_fffffff0080ae270
.globl _n51_wifi_shim_code_fffffff0080ae268
_n51_wifi_shim_code_fffffff0080ae268:
// 0xfffffff0080ae268: add x0, x19, #0xb8
add x0, x19, #0xb8
.globl _n51_wifi_shim_code_fffffff0080ae26c
_n51_wifi_shim_code_fffffff0080ae26c:
// 0xfffffff0080ae26c: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae270
_n51_wifi_shim_code_fffffff0080ae270:
// 0xfffffff0080ae270: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae274
_n51_wifi_shim_code_fffffff0080ae274:
// 0xfffffff0080ae274: cbz x0, #0xfffffff0080ae29c
cbz x0, _n51_wifi_shim_code_fffffff0080ae29c
.globl _n51_wifi_shim_code_fffffff0080ae278
_n51_wifi_shim_code_fffffff0080ae278:
// 0xfffffff0080ae278: ldr w8, [x19, #0xc8]
ldr w8, [x19, #0xc8]
.globl _n51_wifi_shim_code_fffffff0080ae27c
_n51_wifi_shim_code_fffffff0080ae27c:
// 0xfffffff0080ae27c: cbz w8, #0xfffffff0080ae29c
cbz w8, _n51_wifi_shim_code_fffffff0080ae29c
.globl _n51_wifi_shim_code_fffffff0080ae280
_n51_wifi_shim_code_fffffff0080ae280:
// 0xfffffff0080ae280: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae284
_n51_wifi_shim_code_fffffff0080ae284:
// 0xfffffff0080ae284: ldr x8, [x8, #0xa0]
// IOUSBHostPipe: virtual slot 20 -> 21
ldr x8, [x8, #168]
.globl _n51_wifi_shim_code_fffffff0080ae288
_n51_wifi_shim_code_fffffff0080ae288:
// 0xfffffff0080ae288: mov w2, #0x2eb
mov w2, #0x2eb
.globl _n51_wifi_shim_code_fffffff0080ae28c
_n51_wifi_shim_code_fffffff0080ae28c:
// 0xfffffff0080ae28c: movk w2, #0xe000, lsl #16
movk w2, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae290
_n51_wifi_shim_code_fffffff0080ae290:
// 0xfffffff0080ae290: mov w1, #0
mov w1, #0
.globl _n51_wifi_shim_code_fffffff0080ae294
_n51_wifi_shim_code_fffffff0080ae294:
// 0xfffffff0080ae294: mov x3, #0
mov x3, #0
.globl _n51_wifi_shim_code_fffffff0080ae298
_n51_wifi_shim_code_fffffff0080ae298:
// 0xfffffff0080ae298: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae29c
_n51_wifi_shim_code_fffffff0080ae29c:
// 0xfffffff0080ae29c: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080ae2a0
_n51_wifi_shim_code_fffffff0080ae2a0:
// 0xfffffff0080ae2a0: cbz x0, #0xfffffff0080ae2c8
cbz x0, _n51_wifi_shim_code_fffffff0080ae2c8
.globl _n51_wifi_shim_code_fffffff0080ae2a4
_n51_wifi_shim_code_fffffff0080ae2a4:
// 0xfffffff0080ae2a4: ldr w8, [x19, #0xc4]
ldr w8, [x19, #0xc4]
.globl _n51_wifi_shim_code_fffffff0080ae2a8
_n51_wifi_shim_code_fffffff0080ae2a8:
// 0xfffffff0080ae2a8: cbz w8, #0xfffffff0080ae2c8
cbz w8, _n51_wifi_shim_code_fffffff0080ae2c8
.globl _n51_wifi_shim_code_fffffff0080ae2ac
_n51_wifi_shim_code_fffffff0080ae2ac:
// 0xfffffff0080ae2ac: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae2b0
_n51_wifi_shim_code_fffffff0080ae2b0:
// 0xfffffff0080ae2b0: ldr x8, [x8, #0xa0]
// IOUSBHostPipe: virtual slot 20 -> 21
ldr x8, [x8, #168]
.globl _n51_wifi_shim_code_fffffff0080ae2b4
_n51_wifi_shim_code_fffffff0080ae2b4:
// 0xfffffff0080ae2b4: mov w2, #0x2eb
mov w2, #0x2eb
.globl _n51_wifi_shim_code_fffffff0080ae2b8
_n51_wifi_shim_code_fffffff0080ae2b8:
// 0xfffffff0080ae2b8: movk w2, #0xe000, lsl #16
movk w2, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae2bc
_n51_wifi_shim_code_fffffff0080ae2bc:
// 0xfffffff0080ae2bc: mov w1, #0
mov w1, #0
.globl _n51_wifi_shim_code_fffffff0080ae2c0
_n51_wifi_shim_code_fffffff0080ae2c0:
// 0xfffffff0080ae2c0: mov x3, #0
mov x3, #0
.globl _n51_wifi_shim_code_fffffff0080ae2c4
_n51_wifi_shim_code_fffffff0080ae2c4:
// 0xfffffff0080ae2c4: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae2c8
_n51_wifi_shim_code_fffffff0080ae2c8:
// 0xfffffff0080ae2c8: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae2cc
_n51_wifi_shim_code_fffffff0080ae2cc:
// 0xfffffff0080ae2cc: cbz x0, #0xfffffff0080ae2f4
cbz x0, _n51_wifi_shim_code_fffffff0080ae2f4
.globl _n51_wifi_shim_code_fffffff0080ae2d0
_n51_wifi_shim_code_fffffff0080ae2d0:
// 0xfffffff0080ae2d0: ldr w8, [x19, #0xc0]
ldr w8, [x19, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080ae2d4
_n51_wifi_shim_code_fffffff0080ae2d4:
// 0xfffffff0080ae2d4: cbz w8, #0xfffffff0080ae2f4
cbz w8, _n51_wifi_shim_code_fffffff0080ae2f4
.globl _n51_wifi_shim_code_fffffff0080ae2d8
_n51_wifi_shim_code_fffffff0080ae2d8:
// 0xfffffff0080ae2d8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae2dc
_n51_wifi_shim_code_fffffff0080ae2dc:
// 0xfffffff0080ae2dc: ldr x8, [x8, #0xa0]
// IOUSBHostPipe: virtual slot 20 -> 21
ldr x8, [x8, #168]
.globl _n51_wifi_shim_code_fffffff0080ae2e0
_n51_wifi_shim_code_fffffff0080ae2e0:
// 0xfffffff0080ae2e0: mov w2, #0x2eb
mov w2, #0x2eb
.globl _n51_wifi_shim_code_fffffff0080ae2e4
_n51_wifi_shim_code_fffffff0080ae2e4:
// 0xfffffff0080ae2e4: movk w2, #0xe000, lsl #16
movk w2, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae2e8
_n51_wifi_shim_code_fffffff0080ae2e8:
// 0xfffffff0080ae2e8: mov w1, #0
mov w1, #0
.globl _n51_wifi_shim_code_fffffff0080ae2ec
_n51_wifi_shim_code_fffffff0080ae2ec:
// 0xfffffff0080ae2ec: mov x3, #0
mov x3, #0
.globl _n51_wifi_shim_code_fffffff0080ae2f0
_n51_wifi_shim_code_fffffff0080ae2f0:
// 0xfffffff0080ae2f0: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae2f4
_n51_wifi_shim_code_fffffff0080ae2f4:
// 0xfffffff0080ae2f4: ldr w8, [x19, #0xbc]
ldr w8, [x19, #0xbc]
.globl _n51_wifi_shim_code_fffffff0080ae2f8
_n51_wifi_shim_code_fffffff0080ae2f8:
// 0xfffffff0080ae2f8: cbz w8, #0xfffffff0080ae310
cbz w8, _n51_wifi_shim_code_fffffff0080ae310
.globl _n51_wifi_shim_code_fffffff0080ae2fc
_n51_wifi_shim_code_fffffff0080ae2fc:
// 0xfffffff0080ae2fc: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080ae300
_n51_wifi_shim_code_fffffff0080ae300:
// 0xfffffff0080ae300: mov w2, #0x2eb
mov w2, #0x2eb
.globl _n51_wifi_shim_code_fffffff0080ae304
_n51_wifi_shim_code_fffffff0080ae304:
// 0xfffffff0080ae304: movk w2, #0xe000, lsl #16
movk w2, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae308
_n51_wifi_shim_code_fffffff0080ae308:
// 0xfffffff0080ae308: mov w1, #0
mov w1, #0
.globl _n51_wifi_shim_code_fffffff0080ae30c
_n51_wifi_shim_code_fffffff0080ae30c:
// 0xfffffff0080ae30c: bl #0xfffffff007e2f988
bl _n51_wifi_shim_native_fffffff0061c75f4
.globl _n51_wifi_shim_code_fffffff0080ae310
_n51_wifi_shim_code_fffffff0080ae310:
// 0xfffffff0080ae310: cbz w20, #0xfffffff0080ae34c
cbz w20, _n51_wifi_shim_code_fffffff0080ae34c
.globl _n51_wifi_shim_code_fffffff0080ae314
_n51_wifi_shim_code_fffffff0080ae314:
// 0xfffffff0080ae314: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080ae318
_n51_wifi_shim_code_fffffff0080ae318:
// 0xfffffff0080ae318: bl #0xfffffff0080ae35c
bl _n51_wifi_shim_code_fffffff0080ae35c
.globl _n51_wifi_shim_code_fffffff0080ae31c
_n51_wifi_shim_code_fffffff0080ae31c:
// 0xfffffff0080ae31c: add x20, x19, #0xb8
add x20, x19, #0xb8
.globl _n51_wifi_shim_code_fffffff0080ae320
_n51_wifi_shim_code_fffffff0080ae320:
// 0xfffffff0080ae320: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080ae324
_n51_wifi_shim_code_fffffff0080ae324:
// 0xfffffff0080ae324: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae328
_n51_wifi_shim_code_fffffff0080ae328:
// 0xfffffff0080ae328: ldr x0, [x19, #0xa0]
ldr x0, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae32c
_n51_wifi_shim_code_fffffff0080ae32c:
// 0xfffffff0080ae32c: cbz x0, #0xfffffff0080ae34c
cbz x0, _n51_wifi_shim_code_fffffff0080ae34c
.globl _n51_wifi_shim_code_fffffff0080ae330
_n51_wifi_shim_code_fffffff0080ae330:
// 0xfffffff0080ae330: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_shim_code_fffffff0080ae334
_n51_wifi_shim_code_fffffff0080ae334:
// 0xfffffff0080ae334: cbz w8, #0xfffffff0080ae34c
cbz w8, _n51_wifi_shim_code_fffffff0080ae34c
.globl _n51_wifi_shim_code_fffffff0080ae338
_n51_wifi_shim_code_fffffff0080ae338:
// 0xfffffff0080ae338: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae33c
_n51_wifi_shim_code_fffffff0080ae33c:
// 0xfffffff0080ae33c: ldr x8, [x8, #0x100]
// IOCommandGate: virtual slot 32 -> 33
ldr x8, [x8, #264]
.globl _n51_wifi_shim_code_fffffff0080ae340
_n51_wifi_shim_code_fffffff0080ae340:
// 0xfffffff0080ae340: mov w2, #0
mov w2, #0
.globl _n51_wifi_shim_code_fffffff0080ae344
_n51_wifi_shim_code_fffffff0080ae344:
// 0xfffffff0080ae344: mov x1, x20
mov x1, x20
.globl _n51_wifi_shim_code_fffffff0080ae348
_n51_wifi_shim_code_fffffff0080ae348:
// 0xfffffff0080ae348: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae34c
_n51_wifi_shim_code_fffffff0080ae34c:
// 0xfffffff0080ae34c: mov w0, #0
mov w0, #0
.globl _n51_wifi_shim_code_fffffff0080ae350
_n51_wifi_shim_code_fffffff0080ae350:
// 0xfffffff0080ae350: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae354
_n51_wifi_shim_code_fffffff0080ae354:
// 0xfffffff0080ae354: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080ae358
_n51_wifi_shim_code_fffffff0080ae358:
// 0xfffffff0080ae358: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080ae35c
_n51_wifi_shim_code_fffffff0080ae35c:
// 0xfffffff0080ae35c: sub sp, sp, #0x100
sub sp, sp, #0x100
.globl _n51_wifi_shim_code_fffffff0080ae360
_n51_wifi_shim_code_fffffff0080ae360:
// 0xfffffff0080ae360: stp x28, x27, [sp, #0xa0]
stp x28, x27, [sp, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae364
_n51_wifi_shim_code_fffffff0080ae364:
// 0xfffffff0080ae364: stp x26, x25, [sp, #0xb0]
stp x26, x25, [sp, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae368
_n51_wifi_shim_code_fffffff0080ae368:
// 0xfffffff0080ae368: stp x24, x23, [sp, #0xc0]
stp x24, x23, [sp, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080ae36c
_n51_wifi_shim_code_fffffff0080ae36c:
// 0xfffffff0080ae36c: stp x22, x21, [sp, #0xd0]
stp x22, x21, [sp, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae370
_n51_wifi_shim_code_fffffff0080ae370:
// 0xfffffff0080ae370: stp x20, x19, [sp, #0xe0]
stp x20, x19, [sp, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae374
_n51_wifi_shim_code_fffffff0080ae374:
// 0xfffffff0080ae374: stp x29, x30, [sp, #0xf0]
stp x29, x30, [sp, #0xf0]
.globl _n51_wifi_shim_code_fffffff0080ae378
_n51_wifi_shim_code_fffffff0080ae378:
// 0xfffffff0080ae378: add x29, sp, #0xf0
add x29, sp, #0xf0
.globl _n51_wifi_shim_code_fffffff0080ae37c
_n51_wifi_shim_code_fffffff0080ae37c:
// 0xfffffff0080ae37c: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae380
_n51_wifi_shim_code_fffffff0080ae380:
// 0xfffffff0080ae380: mov w9, #0x100b
mov w9, #0x100b
.globl _n51_wifi_shim_code_fffffff0080ae384
_n51_wifi_shim_code_fffffff0080ae384:
// 0xfffffff0080ae384: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_shim_code_fffffff0080ae388
_n51_wifi_shim_code_fffffff0080ae388:
// 0xfffffff0080ae388: b.le #0xfffffff0080ae394
b.le _n51_wifi_shim_code_fffffff0080ae394
.globl _n51_wifi_shim_code_fffffff0080ae38c
_n51_wifi_shim_code_fffffff0080ae38c:
// 0xfffffff0080ae38c: mov w20, #0
mov w20, #0
.globl _n51_wifi_shim_code_fffffff0080ae390
_n51_wifi_shim_code_fffffff0080ae390:
// 0xfffffff0080ae390: b #0xfffffff0080ae668
b _n51_wifi_shim_code_fffffff0080ae668
.globl _n51_wifi_shim_code_fffffff0080ae394
_n51_wifi_shim_code_fffffff0080ae394:
// 0xfffffff0080ae394: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080ae398
_n51_wifi_shim_code_fffffff0080ae398:
// 0xfffffff0080ae398: mov w20, #0x2bc
mov w20, #0x2bc
.globl _n51_wifi_shim_code_fffffff0080ae39c
_n51_wifi_shim_code_fffffff0080ae39c:
// 0xfffffff0080ae39c: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae3a0
_n51_wifi_shim_code_fffffff0080ae3a0:
// 0xfffffff0080ae3a0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae3a4
_n51_wifi_shim_code_fffffff0080ae3a4:
// 0xfffffff0080ae3a4: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_shim_code_fffffff0080ae3a8
_n51_wifi_shim_code_fffffff0080ae3a8:
// 0xfffffff0080ae3a8: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae3ac
_n51_wifi_shim_code_fffffff0080ae3ac:
// 0xfffffff0080ae3ac: ldr x8, [x19, #0xe0]
ldr x8, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae3b0
_n51_wifi_shim_code_fffffff0080ae3b0:
// 0xfffffff0080ae3b0: cbz x8, #0xfffffff0080ae418
cbz x8, _n51_wifi_shim_code_fffffff0080ae418
.globl _n51_wifi_shim_code_fffffff0080ae3b4
_n51_wifi_shim_code_fffffff0080ae3b4:
// 0xfffffff0080ae3b4: add x23, x19, #0xc8
add x23, x19, #0xc8
.globl _n51_wifi_shim_code_fffffff0080ae3b8
_n51_wifi_shim_code_fffffff0080ae3b8:
// 0xfffffff0080ae3b8: add x22, x19, #0xb8
add x22, x19, #0xb8
.globl _n51_wifi_shim_code_fffffff0080ae3bc
_n51_wifi_shim_code_fffffff0080ae3bc:
// 0xfffffff0080ae3bc: ldr w8, [x23]
ldr w8, [x23]
.globl _n51_wifi_shim_code_fffffff0080ae3c0
_n51_wifi_shim_code_fffffff0080ae3c0:
// 0xfffffff0080ae3c0: cbz w8, #0xfffffff0080ae418
cbz w8, _n51_wifi_shim_code_fffffff0080ae418
.globl _n51_wifi_shim_code_fffffff0080ae3c4
_n51_wifi_shim_code_fffffff0080ae3c4:
// 0xfffffff0080ae3c4: mov w0, #0xbb8
mov w0, #0xbb8
.globl _n51_wifi_shim_code_fffffff0080ae3c8
_n51_wifi_shim_code_fffffff0080ae3c8:
// 0xfffffff0080ae3c8: mov w1, #0x4240
mov w1, #0x4240
.globl _n51_wifi_shim_code_fffffff0080ae3cc
_n51_wifi_shim_code_fffffff0080ae3cc:
// 0xfffffff0080ae3cc: movk w1, #0xf, lsl #16
movk w1, #0xf, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae3d0
_n51_wifi_shim_code_fffffff0080ae3d0:
// 0xfffffff0080ae3d0: sub x2, x29, #0x60
sub x2, x29, #0x60
.globl _n51_wifi_shim_code_fffffff0080ae3d4
_n51_wifi_shim_code_fffffff0080ae3d4:
// 0xfffffff0080ae3d4: bl #0xfffffff0075dca88
bl _clock_interval_to_deadline
.globl _n51_wifi_shim_code_fffffff0080ae3d8
_n51_wifi_shim_code_fffffff0080ae3d8:
// 0xfffffff0080ae3d8: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae3dc
_n51_wifi_shim_code_fffffff0080ae3dc:
// 0xfffffff0080ae3dc: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae3e0
_n51_wifi_shim_code_fffffff0080ae3e0:
// 0xfffffff0080ae3e0: ldr x0, [x19, #0xa0]
ldr x0, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae3e4
_n51_wifi_shim_code_fffffff0080ae3e4:
// 0xfffffff0080ae3e4: cbz x0, #0xfffffff0080ae420
cbz x0, _n51_wifi_shim_code_fffffff0080ae420
.globl _n51_wifi_shim_code_fffffff0080ae3e8
_n51_wifi_shim_code_fffffff0080ae3e8:
// 0xfffffff0080ae3e8: ldur x2, [x29, #-0x60]
ldur x2, [x29, #-0x60]
.globl _n51_wifi_shim_code_fffffff0080ae3ec
_n51_wifi_shim_code_fffffff0080ae3ec:
// 0xfffffff0080ae3ec: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae3f0
_n51_wifi_shim_code_fffffff0080ae3f0:
// 0xfffffff0080ae3f0: ldr x8, [x8, #0x108]
// IOCommandGate: virtual slot 33 -> 34
ldr x8, [x8, #272]
.globl _n51_wifi_shim_code_fffffff0080ae3f4
_n51_wifi_shim_code_fffffff0080ae3f4:
// 0xfffffff0080ae3f4: mov w3, #0
mov w3, #0
.globl _n51_wifi_shim_code_fffffff0080ae3f8
_n51_wifi_shim_code_fffffff0080ae3f8:
// 0xfffffff0080ae3f8: mov x1, x23
mov x1, x23
.globl _n51_wifi_shim_code_fffffff0080ae3fc
_n51_wifi_shim_code_fffffff0080ae3fc:
// 0xfffffff0080ae3fc: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae400
_n51_wifi_shim_code_fffffff0080ae400:
// 0xfffffff0080ae400: mov x21, x0
mov x21, x0
.globl _n51_wifi_shim_code_fffffff0080ae404
_n51_wifi_shim_code_fffffff0080ae404:
// 0xfffffff0080ae404: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae408
_n51_wifi_shim_code_fffffff0080ae408:
// 0xfffffff0080ae408: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae40c
_n51_wifi_shim_code_fffffff0080ae40c:
// 0xfffffff0080ae40c: cbnz w21, #0xfffffff0080ae42c
cbnz w21, _n51_wifi_shim_code_fffffff0080ae42c
.globl _n51_wifi_shim_code_fffffff0080ae410
_n51_wifi_shim_code_fffffff0080ae410:
// 0xfffffff0080ae410: ldr x8, [x19, #0xe0]
ldr x8, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae414
_n51_wifi_shim_code_fffffff0080ae414:
// 0xfffffff0080ae414: cbnz x8, #0xfffffff0080ae3bc
cbnz x8, _n51_wifi_shim_code_fffffff0080ae3bc
.globl _n51_wifi_shim_code_fffffff0080ae418
_n51_wifi_shim_code_fffffff0080ae418:
// 0xfffffff0080ae418: mov w24, #0
mov w24, #0
.globl _n51_wifi_shim_code_fffffff0080ae41c
_n51_wifi_shim_code_fffffff0080ae41c:
// 0xfffffff0080ae41c: b #0xfffffff0080ae44c
b _n51_wifi_shim_code_fffffff0080ae44c
.globl _n51_wifi_shim_code_fffffff0080ae420
_n51_wifi_shim_code_fffffff0080ae420:
// 0xfffffff0080ae420: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae424
_n51_wifi_shim_code_fffffff0080ae424:
// 0xfffffff0080ae424: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae428
_n51_wifi_shim_code_fffffff0080ae428:
// 0xfffffff0080ae428: add w21, w20, #0xd
add w21, w20, #0xd
.globl _n51_wifi_shim_code_fffffff0080ae42c
_n51_wifi_shim_code_fffffff0080ae42c:
// 0xfffffff0080ae42c: ldr x22, [x19, #0xa8]
ldr x22, [x19, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080ae430
_n51_wifi_shim_code_fffffff0080ae430:
// 0xfffffff0080ae430: cbz x22, #0xfffffff0080ae444
cbz x22, _n51_wifi_shim_code_fffffff0080ae444
.globl _n51_wifi_shim_code_fffffff0080ae434
_n51_wifi_shim_code_fffffff0080ae434:
// 0xfffffff0080ae434: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_shim_code_fffffff0080ae438
_n51_wifi_shim_code_fffffff0080ae438:
// 0xfffffff0080ae438: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_shim_code_fffffff0080ae43c
_n51_wifi_shim_code_fffffff0080ae43c:
// 0xfffffff0080ae43c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_shim_code_fffffff0080ae440
_n51_wifi_shim_code_fffffff0080ae440:
// 0xfffffff0080ae440: b.ge #0xfffffff0080ae72c
b.ge _n51_wifi_shim_code_fffffff0080ae72c
.globl _n51_wifi_shim_code_fffffff0080ae444
_n51_wifi_shim_code_fffffff0080ae444:
// 0xfffffff0080ae444: mov w24, #0x2bc
mov w24, #0x2bc
.globl _n51_wifi_shim_code_fffffff0080ae448
_n51_wifi_shim_code_fffffff0080ae448:
// 0xfffffff0080ae448: movk w24, #0xe000, lsl #16
movk w24, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae44c
_n51_wifi_shim_code_fffffff0080ae44c:
// 0xfffffff0080ae44c: ldr x8, [x19, #0xd8]
ldr x8, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080ae450
_n51_wifi_shim_code_fffffff0080ae450:
// 0xfffffff0080ae450: cbz x8, #0xfffffff0080ae4e8
cbz x8, _n51_wifi_shim_code_fffffff0080ae4e8
.globl _n51_wifi_shim_code_fffffff0080ae454
_n51_wifi_shim_code_fffffff0080ae454:
// 0xfffffff0080ae454: add x23, x19, #0xc4
add x23, x19, #0xc4
.globl _n51_wifi_shim_code_fffffff0080ae458
_n51_wifi_shim_code_fffffff0080ae458:
// 0xfffffff0080ae458: add x22, x19, #0xb8
add x22, x19, #0xb8
.globl _n51_wifi_shim_code_fffffff0080ae45c
_n51_wifi_shim_code_fffffff0080ae45c:
// 0xfffffff0080ae45c: ldr w8, [x23]
ldr w8, [x23]
.globl _n51_wifi_shim_code_fffffff0080ae460
_n51_wifi_shim_code_fffffff0080ae460:
// 0xfffffff0080ae460: cbz w8, #0xfffffff0080ae4e8
cbz w8, _n51_wifi_shim_code_fffffff0080ae4e8
.globl _n51_wifi_shim_code_fffffff0080ae464
_n51_wifi_shim_code_fffffff0080ae464:
// 0xfffffff0080ae464: mov w0, #0xbb8
mov w0, #0xbb8
.globl _n51_wifi_shim_code_fffffff0080ae468
_n51_wifi_shim_code_fffffff0080ae468:
// 0xfffffff0080ae468: mov w1, #0x4240
mov w1, #0x4240
.globl _n51_wifi_shim_code_fffffff0080ae46c
_n51_wifi_shim_code_fffffff0080ae46c:
// 0xfffffff0080ae46c: movk w1, #0xf, lsl #16
movk w1, #0xf, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae470
_n51_wifi_shim_code_fffffff0080ae470:
// 0xfffffff0080ae470: sub x2, x29, #0x60
sub x2, x29, #0x60
.globl _n51_wifi_shim_code_fffffff0080ae474
_n51_wifi_shim_code_fffffff0080ae474:
// 0xfffffff0080ae474: bl #0xfffffff0075dca88
bl _clock_interval_to_deadline
.globl _n51_wifi_shim_code_fffffff0080ae478
_n51_wifi_shim_code_fffffff0080ae478:
// 0xfffffff0080ae478: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae47c
_n51_wifi_shim_code_fffffff0080ae47c:
// 0xfffffff0080ae47c: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae480
_n51_wifi_shim_code_fffffff0080ae480:
// 0xfffffff0080ae480: ldr x0, [x19, #0xa0]
ldr x0, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae484
_n51_wifi_shim_code_fffffff0080ae484:
// 0xfffffff0080ae484: cbz x0, #0xfffffff0080ae4bc
cbz x0, _n51_wifi_shim_code_fffffff0080ae4bc
.globl _n51_wifi_shim_code_fffffff0080ae488
_n51_wifi_shim_code_fffffff0080ae488:
// 0xfffffff0080ae488: ldur x2, [x29, #-0x60]
ldur x2, [x29, #-0x60]
.globl _n51_wifi_shim_code_fffffff0080ae48c
_n51_wifi_shim_code_fffffff0080ae48c:
// 0xfffffff0080ae48c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae490
_n51_wifi_shim_code_fffffff0080ae490:
// 0xfffffff0080ae490: ldr x8, [x8, #0x108]
// IOCommandGate: virtual slot 33 -> 34
ldr x8, [x8, #272]
.globl _n51_wifi_shim_code_fffffff0080ae494
_n51_wifi_shim_code_fffffff0080ae494:
// 0xfffffff0080ae494: mov w3, #0
mov w3, #0
.globl _n51_wifi_shim_code_fffffff0080ae498
_n51_wifi_shim_code_fffffff0080ae498:
// 0xfffffff0080ae498: mov x1, x23
mov x1, x23
.globl _n51_wifi_shim_code_fffffff0080ae49c
_n51_wifi_shim_code_fffffff0080ae49c:
// 0xfffffff0080ae49c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae4a0
_n51_wifi_shim_code_fffffff0080ae4a0:
// 0xfffffff0080ae4a0: mov x21, x0
mov x21, x0
.globl _n51_wifi_shim_code_fffffff0080ae4a4
_n51_wifi_shim_code_fffffff0080ae4a4:
// 0xfffffff0080ae4a4: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae4a8
_n51_wifi_shim_code_fffffff0080ae4a8:
// 0xfffffff0080ae4a8: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae4ac
_n51_wifi_shim_code_fffffff0080ae4ac:
// 0xfffffff0080ae4ac: cbnz w21, #0xfffffff0080ae4c8
cbnz w21, _n51_wifi_shim_code_fffffff0080ae4c8
.globl _n51_wifi_shim_code_fffffff0080ae4b0
_n51_wifi_shim_code_fffffff0080ae4b0:
// 0xfffffff0080ae4b0: ldr x8, [x19, #0xd8]
ldr x8, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080ae4b4
_n51_wifi_shim_code_fffffff0080ae4b4:
// 0xfffffff0080ae4b4: cbnz x8, #0xfffffff0080ae45c
cbnz x8, _n51_wifi_shim_code_fffffff0080ae45c
.globl _n51_wifi_shim_code_fffffff0080ae4b8
_n51_wifi_shim_code_fffffff0080ae4b8:
// 0xfffffff0080ae4b8: b #0xfffffff0080ae4e8
b _n51_wifi_shim_code_fffffff0080ae4e8
.globl _n51_wifi_shim_code_fffffff0080ae4bc
_n51_wifi_shim_code_fffffff0080ae4bc:
// 0xfffffff0080ae4bc: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae4c0
_n51_wifi_shim_code_fffffff0080ae4c0:
// 0xfffffff0080ae4c0: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae4c4
_n51_wifi_shim_code_fffffff0080ae4c4:
// 0xfffffff0080ae4c4: add w21, w20, #0xd
add w21, w20, #0xd
.globl _n51_wifi_shim_code_fffffff0080ae4c8
_n51_wifi_shim_code_fffffff0080ae4c8:
// 0xfffffff0080ae4c8: ldr x22, [x19, #0xa8]
ldr x22, [x19, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080ae4cc
_n51_wifi_shim_code_fffffff0080ae4cc:
// 0xfffffff0080ae4cc: cbz x22, #0xfffffff0080ae4e0
cbz x22, _n51_wifi_shim_code_fffffff0080ae4e0
.globl _n51_wifi_shim_code_fffffff0080ae4d0
_n51_wifi_shim_code_fffffff0080ae4d0:
// 0xfffffff0080ae4d0: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_shim_code_fffffff0080ae4d4
_n51_wifi_shim_code_fffffff0080ae4d4:
// 0xfffffff0080ae4d4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_shim_code_fffffff0080ae4d8
_n51_wifi_shim_code_fffffff0080ae4d8:
// 0xfffffff0080ae4d8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_shim_code_fffffff0080ae4dc
_n51_wifi_shim_code_fffffff0080ae4dc:
// 0xfffffff0080ae4dc: b.ge #0xfffffff0080ae7cc
b.ge _n51_wifi_shim_code_fffffff0080ae7cc
.globl _n51_wifi_shim_code_fffffff0080ae4e0
_n51_wifi_shim_code_fffffff0080ae4e0:
// 0xfffffff0080ae4e0: mov w24, #0x2bc
mov w24, #0x2bc
.globl _n51_wifi_shim_code_fffffff0080ae4e4
_n51_wifi_shim_code_fffffff0080ae4e4:
// 0xfffffff0080ae4e4: movk w24, #0xe000, lsl #16
movk w24, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae4e8
_n51_wifi_shim_code_fffffff0080ae4e8:
// 0xfffffff0080ae4e8: ldr x8, [x19, #0xd0]
ldr x8, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae4ec
_n51_wifi_shim_code_fffffff0080ae4ec:
// 0xfffffff0080ae4ec: cbz x8, #0xfffffff0080ae584
cbz x8, _n51_wifi_shim_code_fffffff0080ae584
.globl _n51_wifi_shim_code_fffffff0080ae4f0
_n51_wifi_shim_code_fffffff0080ae4f0:
// 0xfffffff0080ae4f0: add x23, x19, #0xc0
add x23, x19, #0xc0
.globl _n51_wifi_shim_code_fffffff0080ae4f4
_n51_wifi_shim_code_fffffff0080ae4f4:
// 0xfffffff0080ae4f4: add x22, x19, #0xb8
add x22, x19, #0xb8
.globl _n51_wifi_shim_code_fffffff0080ae4f8
_n51_wifi_shim_code_fffffff0080ae4f8:
// 0xfffffff0080ae4f8: ldr w8, [x23]
ldr w8, [x23]
.globl _n51_wifi_shim_code_fffffff0080ae4fc
_n51_wifi_shim_code_fffffff0080ae4fc:
// 0xfffffff0080ae4fc: cbz w8, #0xfffffff0080ae584
cbz w8, _n51_wifi_shim_code_fffffff0080ae584
.globl _n51_wifi_shim_code_fffffff0080ae500
_n51_wifi_shim_code_fffffff0080ae500:
// 0xfffffff0080ae500: mov w0, #0xbb8
mov w0, #0xbb8
.globl _n51_wifi_shim_code_fffffff0080ae504
_n51_wifi_shim_code_fffffff0080ae504:
// 0xfffffff0080ae504: mov w1, #0x4240
mov w1, #0x4240
.globl _n51_wifi_shim_code_fffffff0080ae508
_n51_wifi_shim_code_fffffff0080ae508:
// 0xfffffff0080ae508: movk w1, #0xf, lsl #16
movk w1, #0xf, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae50c
_n51_wifi_shim_code_fffffff0080ae50c:
// 0xfffffff0080ae50c: sub x2, x29, #0x60
sub x2, x29, #0x60
.globl _n51_wifi_shim_code_fffffff0080ae510
_n51_wifi_shim_code_fffffff0080ae510:
// 0xfffffff0080ae510: bl #0xfffffff0075dca88
bl _clock_interval_to_deadline
.globl _n51_wifi_shim_code_fffffff0080ae514
_n51_wifi_shim_code_fffffff0080ae514:
// 0xfffffff0080ae514: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae518
_n51_wifi_shim_code_fffffff0080ae518:
// 0xfffffff0080ae518: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae51c
_n51_wifi_shim_code_fffffff0080ae51c:
// 0xfffffff0080ae51c: ldr x0, [x19, #0xa0]
ldr x0, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae520
_n51_wifi_shim_code_fffffff0080ae520:
// 0xfffffff0080ae520: cbz x0, #0xfffffff0080ae558
cbz x0, _n51_wifi_shim_code_fffffff0080ae558
.globl _n51_wifi_shim_code_fffffff0080ae524
_n51_wifi_shim_code_fffffff0080ae524:
// 0xfffffff0080ae524: ldur x2, [x29, #-0x60]
ldur x2, [x29, #-0x60]
.globl _n51_wifi_shim_code_fffffff0080ae528
_n51_wifi_shim_code_fffffff0080ae528:
// 0xfffffff0080ae528: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae52c
_n51_wifi_shim_code_fffffff0080ae52c:
// 0xfffffff0080ae52c: ldr x8, [x8, #0x108]
// IOCommandGate: virtual slot 33 -> 34
ldr x8, [x8, #272]
.globl _n51_wifi_shim_code_fffffff0080ae530
_n51_wifi_shim_code_fffffff0080ae530:
// 0xfffffff0080ae530: mov w3, #0
mov w3, #0
.globl _n51_wifi_shim_code_fffffff0080ae534
_n51_wifi_shim_code_fffffff0080ae534:
// 0xfffffff0080ae534: mov x1, x23
mov x1, x23
.globl _n51_wifi_shim_code_fffffff0080ae538
_n51_wifi_shim_code_fffffff0080ae538:
// 0xfffffff0080ae538: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae53c
_n51_wifi_shim_code_fffffff0080ae53c:
// 0xfffffff0080ae53c: mov x21, x0
mov x21, x0
.globl _n51_wifi_shim_code_fffffff0080ae540
_n51_wifi_shim_code_fffffff0080ae540:
// 0xfffffff0080ae540: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae544
_n51_wifi_shim_code_fffffff0080ae544:
// 0xfffffff0080ae544: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae548
_n51_wifi_shim_code_fffffff0080ae548:
// 0xfffffff0080ae548: cbnz w21, #0xfffffff0080ae564
cbnz w21, _n51_wifi_shim_code_fffffff0080ae564
.globl _n51_wifi_shim_code_fffffff0080ae54c
_n51_wifi_shim_code_fffffff0080ae54c:
// 0xfffffff0080ae54c: ldr x8, [x19, #0xd0]
ldr x8, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae550
_n51_wifi_shim_code_fffffff0080ae550:
// 0xfffffff0080ae550: cbnz x8, #0xfffffff0080ae4f8
cbnz x8, _n51_wifi_shim_code_fffffff0080ae4f8
.globl _n51_wifi_shim_code_fffffff0080ae554
_n51_wifi_shim_code_fffffff0080ae554:
// 0xfffffff0080ae554: b #0xfffffff0080ae584
b _n51_wifi_shim_code_fffffff0080ae584
.globl _n51_wifi_shim_code_fffffff0080ae558
_n51_wifi_shim_code_fffffff0080ae558:
// 0xfffffff0080ae558: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae55c
_n51_wifi_shim_code_fffffff0080ae55c:
// 0xfffffff0080ae55c: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae560
_n51_wifi_shim_code_fffffff0080ae560:
// 0xfffffff0080ae560: add w21, w20, #0xd
add w21, w20, #0xd
.globl _n51_wifi_shim_code_fffffff0080ae564
_n51_wifi_shim_code_fffffff0080ae564:
// 0xfffffff0080ae564: ldr x22, [x19, #0xa8]
ldr x22, [x19, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080ae568
_n51_wifi_shim_code_fffffff0080ae568:
// 0xfffffff0080ae568: cbz x22, #0xfffffff0080ae57c
cbz x22, _n51_wifi_shim_code_fffffff0080ae57c
.globl _n51_wifi_shim_code_fffffff0080ae56c
_n51_wifi_shim_code_fffffff0080ae56c:
// 0xfffffff0080ae56c: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_shim_code_fffffff0080ae570
_n51_wifi_shim_code_fffffff0080ae570:
// 0xfffffff0080ae570: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_shim_code_fffffff0080ae574
_n51_wifi_shim_code_fffffff0080ae574:
// 0xfffffff0080ae574: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_shim_code_fffffff0080ae578
_n51_wifi_shim_code_fffffff0080ae578:
// 0xfffffff0080ae578: b.ge #0xfffffff0080ae86c
b.ge _n51_wifi_shim_code_fffffff0080ae86c
.globl _n51_wifi_shim_code_fffffff0080ae57c
_n51_wifi_shim_code_fffffff0080ae57c:
// 0xfffffff0080ae57c: mov w24, #0x2bc
mov w24, #0x2bc
.globl _n51_wifi_shim_code_fffffff0080ae580
_n51_wifi_shim_code_fffffff0080ae580:
// 0xfffffff0080ae580: movk w24, #0xe000, lsl #16
movk w24, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae584
_n51_wifi_shim_code_fffffff0080ae584:
// 0xfffffff0080ae584: mov x22, x19
mov x22, x19
.globl _n51_wifi_shim_code_fffffff0080ae588
_n51_wifi_shim_code_fffffff0080ae588:
// 0xfffffff0080ae588: ldr w8, [x22, #0xbc]!
ldr w8, [x22, #0xbc]!
.globl _n51_wifi_shim_code_fffffff0080ae58c
_n51_wifi_shim_code_fffffff0080ae58c:
// 0xfffffff0080ae58c: cbz w8, #0xfffffff0080ae5e8
cbz w8, _n51_wifi_shim_code_fffffff0080ae5e8
.globl _n51_wifi_shim_code_fffffff0080ae590
_n51_wifi_shim_code_fffffff0080ae590:
// 0xfffffff0080ae590: add x23, x19, #0xb8
add x23, x19, #0xb8
.globl _n51_wifi_shim_code_fffffff0080ae594
_n51_wifi_shim_code_fffffff0080ae594:
// 0xfffffff0080ae594: mov w0, #0xbb8
mov w0, #0xbb8
.globl _n51_wifi_shim_code_fffffff0080ae598
_n51_wifi_shim_code_fffffff0080ae598:
// 0xfffffff0080ae598: mov w1, #0x4240
mov w1, #0x4240
.globl _n51_wifi_shim_code_fffffff0080ae59c
_n51_wifi_shim_code_fffffff0080ae59c:
// 0xfffffff0080ae59c: movk w1, #0xf, lsl #16
movk w1, #0xf, lsl #16
.globl _n51_wifi_shim_code_fffffff0080ae5a0
_n51_wifi_shim_code_fffffff0080ae5a0:
// 0xfffffff0080ae5a0: sub x2, x29, #0x60
sub x2, x29, #0x60
.globl _n51_wifi_shim_code_fffffff0080ae5a4
_n51_wifi_shim_code_fffffff0080ae5a4:
// 0xfffffff0080ae5a4: bl #0xfffffff0075dca88
bl _clock_interval_to_deadline
.globl _n51_wifi_shim_code_fffffff0080ae5a8
_n51_wifi_shim_code_fffffff0080ae5a8:
// 0xfffffff0080ae5a8: mov x0, x23
mov x0, x23
.globl _n51_wifi_shim_code_fffffff0080ae5ac
_n51_wifi_shim_code_fffffff0080ae5ac:
// 0xfffffff0080ae5ac: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae5b0
_n51_wifi_shim_code_fffffff0080ae5b0:
// 0xfffffff0080ae5b0: ldr x0, [x19, #0xa0]
ldr x0, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae5b4
_n51_wifi_shim_code_fffffff0080ae5b4:
// 0xfffffff0080ae5b4: cbz x0, #0xfffffff0080ae610
cbz x0, _n51_wifi_shim_code_fffffff0080ae610
.globl _n51_wifi_shim_code_fffffff0080ae5b8
_n51_wifi_shim_code_fffffff0080ae5b8:
// 0xfffffff0080ae5b8: ldur x2, [x29, #-0x60]
ldur x2, [x29, #-0x60]
.globl _n51_wifi_shim_code_fffffff0080ae5bc
_n51_wifi_shim_code_fffffff0080ae5bc:
// 0xfffffff0080ae5bc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae5c0
_n51_wifi_shim_code_fffffff0080ae5c0:
// 0xfffffff0080ae5c0: ldr x8, [x8, #0x108]
// IOCommandGate: virtual slot 33 -> 34
ldr x8, [x8, #272]
.globl _n51_wifi_shim_code_fffffff0080ae5c4
_n51_wifi_shim_code_fffffff0080ae5c4:
// 0xfffffff0080ae5c4: mov w3, #0
mov w3, #0
.globl _n51_wifi_shim_code_fffffff0080ae5c8
_n51_wifi_shim_code_fffffff0080ae5c8:
// 0xfffffff0080ae5c8: mov x1, x22
mov x1, x22
.globl _n51_wifi_shim_code_fffffff0080ae5cc
_n51_wifi_shim_code_fffffff0080ae5cc:
// 0xfffffff0080ae5cc: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae5d0
_n51_wifi_shim_code_fffffff0080ae5d0:
// 0xfffffff0080ae5d0: mov x21, x0
mov x21, x0
.globl _n51_wifi_shim_code_fffffff0080ae5d4
_n51_wifi_shim_code_fffffff0080ae5d4:
// 0xfffffff0080ae5d4: mov x0, x23
mov x0, x23
.globl _n51_wifi_shim_code_fffffff0080ae5d8
_n51_wifi_shim_code_fffffff0080ae5d8:
// 0xfffffff0080ae5d8: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae5dc
_n51_wifi_shim_code_fffffff0080ae5dc:
// 0xfffffff0080ae5dc: cbnz w21, #0xfffffff0080ae61c
cbnz w21, _n51_wifi_shim_code_fffffff0080ae61c
.globl _n51_wifi_shim_code_fffffff0080ae5e0
_n51_wifi_shim_code_fffffff0080ae5e0:
// 0xfffffff0080ae5e0: ldr w8, [x22]
ldr w8, [x22]
.globl _n51_wifi_shim_code_fffffff0080ae5e4
_n51_wifi_shim_code_fffffff0080ae5e4:
// 0xfffffff0080ae5e4: cbnz w8, #0xfffffff0080ae594
cbnz w8, _n51_wifi_shim_code_fffffff0080ae594
.globl _n51_wifi_shim_code_fffffff0080ae5e8
_n51_wifi_shim_code_fffffff0080ae5e8:
// 0xfffffff0080ae5e8: mov x20, x24
mov x20, x24
.globl _n51_wifi_shim_code_fffffff0080ae5ec
_n51_wifi_shim_code_fffffff0080ae5ec:
// 0xfffffff0080ae5ec: cbnz w24, #0xfffffff0080ae634
cbnz w24, _n51_wifi_shim_code_fffffff0080ae634
.globl _n51_wifi_shim_code_fffffff0080ae5f0
_n51_wifi_shim_code_fffffff0080ae5f0:
// 0xfffffff0080ae5f0: ldr w8, [x19, #0xb0]
ldr w8, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae5f4
_n51_wifi_shim_code_fffffff0080ae5f4:
// 0xfffffff0080ae5f4: mov w9, #0x1009
mov w9, #0x1009
.globl _n51_wifi_shim_code_fffffff0080ae5f8
_n51_wifi_shim_code_fffffff0080ae5f8:
// 0xfffffff0080ae5f8: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_shim_code_fffffff0080ae5fc
_n51_wifi_shim_code_fffffff0080ae5fc:
// 0xfffffff0080ae5fc: b.lt #0xfffffff0080ae608
b.lt _n51_wifi_shim_code_fffffff0080ae608
.globl _n51_wifi_shim_code_fffffff0080ae600
_n51_wifi_shim_code_fffffff0080ae600:
// 0xfffffff0080ae600: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080ae604
_n51_wifi_shim_code_fffffff0080ae604:
// 0xfffffff0080ae604: bl #0xfffffff0080ae128
bl _n51_wifi_shim_code_fffffff0080ae128
.globl _n51_wifi_shim_code_fffffff0080ae608
_n51_wifi_shim_code_fffffff0080ae608:
// 0xfffffff0080ae608: mov w20, #0
mov w20, #0
.globl _n51_wifi_shim_code_fffffff0080ae60c
_n51_wifi_shim_code_fffffff0080ae60c:
// 0xfffffff0080ae60c: b #0xfffffff0080ae634
b _n51_wifi_shim_code_fffffff0080ae634
.globl _n51_wifi_shim_code_fffffff0080ae610
_n51_wifi_shim_code_fffffff0080ae610:
// 0xfffffff0080ae610: mov x0, x23
mov x0, x23
.globl _n51_wifi_shim_code_fffffff0080ae614
_n51_wifi_shim_code_fffffff0080ae614:
// 0xfffffff0080ae614: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080ae618
_n51_wifi_shim_code_fffffff0080ae618:
// 0xfffffff0080ae618: add w21, w20, #0xd
add w21, w20, #0xd
.globl _n51_wifi_shim_code_fffffff0080ae61c
_n51_wifi_shim_code_fffffff0080ae61c:
// 0xfffffff0080ae61c: ldr x22, [x19, #0xa8]
ldr x22, [x19, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080ae620
_n51_wifi_shim_code_fffffff0080ae620:
// 0xfffffff0080ae620: cbz x22, #0xfffffff0080ae634
cbz x22, _n51_wifi_shim_code_fffffff0080ae634
.globl _n51_wifi_shim_code_fffffff0080ae624
_n51_wifi_shim_code_fffffff0080ae624:
// 0xfffffff0080ae624: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_shim_code_fffffff0080ae628
_n51_wifi_shim_code_fffffff0080ae628:
// 0xfffffff0080ae628: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_shim_code_fffffff0080ae62c
_n51_wifi_shim_code_fffffff0080ae62c:
// 0xfffffff0080ae62c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_shim_code_fffffff0080ae630
_n51_wifi_shim_code_fffffff0080ae630:
// 0xfffffff0080ae630: b.ge #0xfffffff0080ae68c
b.ge _n51_wifi_shim_code_fffffff0080ae68c
.globl _n51_wifi_shim_code_fffffff0080ae634
_n51_wifi_shim_code_fffffff0080ae634:
// 0xfffffff0080ae634: ldr x0, [x19, #0xa0]
ldr x0, [x19, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae638
_n51_wifi_shim_code_fffffff0080ae638:
// 0xfffffff0080ae638: cbz x0, #0xfffffff0080ae658
cbz x0, _n51_wifi_shim_code_fffffff0080ae658
.globl _n51_wifi_shim_code_fffffff0080ae63c
_n51_wifi_shim_code_fffffff0080ae63c:
// 0xfffffff0080ae63c: mov x1, x19
mov x1, x19
.globl _n51_wifi_shim_code_fffffff0080ae640
_n51_wifi_shim_code_fffffff0080ae640:
// 0xfffffff0080ae640: ldr w8, [x1, #0xb8]!
ldr w8, [x1, #0xb8]!
.globl _n51_wifi_shim_code_fffffff0080ae644
_n51_wifi_shim_code_fffffff0080ae644:
// 0xfffffff0080ae644: cbz w8, #0xfffffff0080ae658
cbz w8, _n51_wifi_shim_code_fffffff0080ae658
.globl _n51_wifi_shim_code_fffffff0080ae648
_n51_wifi_shim_code_fffffff0080ae648:
// 0xfffffff0080ae648: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae64c
_n51_wifi_shim_code_fffffff0080ae64c:
// 0xfffffff0080ae64c: ldr x8, [x8, #0x100]
// IOCommandGate: virtual slot 32 -> 33
ldr x8, [x8, #264]
.globl _n51_wifi_shim_code_fffffff0080ae650
_n51_wifi_shim_code_fffffff0080ae650:
// 0xfffffff0080ae650: mov w2, #0
mov w2, #0
.globl _n51_wifi_shim_code_fffffff0080ae654
_n51_wifi_shim_code_fffffff0080ae654:
// 0xfffffff0080ae654: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae658
_n51_wifi_shim_code_fffffff0080ae658:
// 0xfffffff0080ae658: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_shim_code_fffffff0080ae65c
_n51_wifi_shim_code_fffffff0080ae65c:
// 0xfffffff0080ae65c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae660
_n51_wifi_shim_code_fffffff0080ae660:
// 0xfffffff0080ae660: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080ae664
_n51_wifi_shim_code_fffffff0080ae664:
// 0xfffffff0080ae664: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae668
_n51_wifi_shim_code_fffffff0080ae668:
// 0xfffffff0080ae668: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080ae66c
_n51_wifi_shim_code_fffffff0080ae66c:
// 0xfffffff0080ae66c: ldp x29, x30, [sp, #0xf0]
ldp x29, x30, [sp, #0xf0]
.globl _n51_wifi_shim_code_fffffff0080ae670
_n51_wifi_shim_code_fffffff0080ae670:
// 0xfffffff0080ae670: ldp x20, x19, [sp, #0xe0]
ldp x20, x19, [sp, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae674
_n51_wifi_shim_code_fffffff0080ae674:
// 0xfffffff0080ae674: ldp x22, x21, [sp, #0xd0]
ldp x22, x21, [sp, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae678
_n51_wifi_shim_code_fffffff0080ae678:
// 0xfffffff0080ae678: ldp x24, x23, [sp, #0xc0]
ldp x24, x23, [sp, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080ae67c
_n51_wifi_shim_code_fffffff0080ae67c:
// 0xfffffff0080ae67c: ldp x26, x25, [sp, #0xb0]
ldp x26, x25, [sp, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae680
_n51_wifi_shim_code_fffffff0080ae680:
// 0xfffffff0080ae680: ldp x28, x27, [sp, #0xa0]
ldp x28, x27, [sp, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080ae684
_n51_wifi_shim_code_fffffff0080ae684:
// 0xfffffff0080ae684: add sp, sp, #0x100
add sp, sp, #0x100
.globl _n51_wifi_shim_code_fffffff0080ae688
_n51_wifi_shim_code_fffffff0080ae688:
// 0xfffffff0080ae688: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080ae68c
_n51_wifi_shim_code_fffffff0080ae68c:
// 0xfffffff0080ae68c: ldr w8, [x19, #0xbc]
ldr w8, [x19, #0xbc]
.globl _n51_wifi_shim_code_fffffff0080ae690
_n51_wifi_shim_code_fffffff0080ae690:
// 0xfffffff0080ae690: stur x8, [x29, #-0x68]
stur x8, [x29, #-0x68]
.globl _n51_wifi_shim_code_fffffff0080ae694
_n51_wifi_shim_code_fffffff0080ae694:
// 0xfffffff0080ae694: ldr w8, [x19, #0xc0]
ldr w8, [x19, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080ae698
_n51_wifi_shim_code_fffffff0080ae698:
// 0xfffffff0080ae698: stur x8, [x29, #-0x70]
stur x8, [x29, #-0x70]
.globl _n51_wifi_shim_code_fffffff0080ae69c
_n51_wifi_shim_code_fffffff0080ae69c:
// 0xfffffff0080ae69c: ldr w8, [x19, #0xc4]
ldr w8, [x19, #0xc4]
.globl _n51_wifi_shim_code_fffffff0080ae6a0
_n51_wifi_shim_code_fffffff0080ae6a0:
// 0xfffffff0080ae6a0: str x8, [sp, #0x78]
str x8, [sp, #0x78]
.globl _n51_wifi_shim_code_fffffff0080ae6a4
_n51_wifi_shim_code_fffffff0080ae6a4:
// 0xfffffff0080ae6a4: ldr w28, [x19, #0xc8]
ldr w28, [x19, #0xc8]
.globl _n51_wifi_shim_code_fffffff0080ae6a8
_n51_wifi_shim_code_fffffff0080ae6a8:
// 0xfffffff0080ae6a8: ldr w25, [x19, #0xb8]
ldr w25, [x19, #0xb8]
.globl _n51_wifi_shim_code_fffffff0080ae6ac
_n51_wifi_shim_code_fffffff0080ae6ac:
// 0xfffffff0080ae6ac: ldrb w26, [x19, #0x88]
ldrb w26, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080ae6b0
_n51_wifi_shim_code_fffffff0080ae6b0:
// 0xfffffff0080ae6b0: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae6b4
_n51_wifi_shim_code_fffffff0080ae6b4:
// 0xfffffff0080ae6b4: ldp w8, w27, [x19, #0xb0]
ldp w8, w27, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae6b8
_n51_wifi_shim_code_fffffff0080ae6b8:
// 0xfffffff0080ae6b8: str x8, [sp, #0x70]
str x8, [sp, #0x70]
.globl _n51_wifi_shim_code_fffffff0080ae6bc
_n51_wifi_shim_code_fffffff0080ae6bc:
// 0xfffffff0080ae6bc: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae6c0
_n51_wifi_shim_code_fffffff0080ae6c0:
// 0xfffffff0080ae6c0: mov x23, x0
mov x23, x0
.globl _n51_wifi_shim_code_fffffff0080ae6c4
_n51_wifi_shim_code_fffffff0080ae6c4:
// 0xfffffff0080ae6c4: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080ae6c8
_n51_wifi_shim_code_fffffff0080ae6c8:
// 0xfffffff0080ae6c8: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae6cc
_n51_wifi_shim_code_fffffff0080ae6cc:
// 0xfffffff0080ae6cc: mov x24, x0
mov x24, x0
.globl _n51_wifi_shim_code_fffffff0080ae6d0
_n51_wifi_shim_code_fffffff0080ae6d0:
// 0xfffffff0080ae6d0: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae6d4
_n51_wifi_shim_code_fffffff0080ae6d4:
// 0xfffffff0080ae6d4: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae6d8
_n51_wifi_shim_code_fffffff0080ae6d8:
// 0xfffffff0080ae6d8: stp x24, x0, [sp, #0x60]
stp x24, x0, [sp, #0x60]
.globl _n51_wifi_shim_code_fffffff0080ae6dc
_n51_wifi_shim_code_fffffff0080ae6dc:
// 0xfffffff0080ae6dc: stp x26, x23, [sp, #0x50]
stp x26, x23, [sp, #0x50]
.globl _n51_wifi_shim_code_fffffff0080ae6e0
_n51_wifi_shim_code_fffffff0080ae6e0:
// 0xfffffff0080ae6e0: stp x28, x25, [sp, #0x40]
stp x28, x25, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080ae6e4
_n51_wifi_shim_code_fffffff0080ae6e4:
// 0xfffffff0080ae6e4: ldur x8, [x29, #-0x70]
ldur x8, [x29, #-0x70]
.globl _n51_wifi_shim_code_fffffff0080ae6e8
_n51_wifi_shim_code_fffffff0080ae6e8:
// 0xfffffff0080ae6e8: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080ae6ec
_n51_wifi_shim_code_fffffff0080ae6ec:
// 0xfffffff0080ae6ec: ldr x8, [sp, #0x78]
ldr x8, [sp, #0x78]
.globl _n51_wifi_shim_code_fffffff0080ae6f0
_n51_wifi_shim_code_fffffff0080ae6f0:
// 0xfffffff0080ae6f0: str x8, [sp, #0x38]
str x8, [sp, #0x38]
.globl _n51_wifi_shim_code_fffffff0080ae6f4
_n51_wifi_shim_code_fffffff0080ae6f4:
// 0xfffffff0080ae6f4: str x27, [sp, #0x20]
str x27, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080ae6f8
_n51_wifi_shim_code_fffffff0080ae6f8:
// 0xfffffff0080ae6f8: ldur x8, [x29, #-0x68]
ldur x8, [x29, #-0x68]
.globl _n51_wifi_shim_code_fffffff0080ae6fc
_n51_wifi_shim_code_fffffff0080ae6fc:
// 0xfffffff0080ae6fc: str x8, [sp, #0x28]
str x8, [sp, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae700
_n51_wifi_shim_code_fffffff0080ae700:
// 0xfffffff0080ae700: ldr x8, [sp, #0x70]
ldr x8, [sp, #0x70]
.globl _n51_wifi_shim_code_fffffff0080ae704
_n51_wifi_shim_code_fffffff0080ae704:
// 0xfffffff0080ae704: stp x21, x8, [sp, #0x10]
stp x21, x8, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae708
_n51_wifi_shim_code_fffffff0080ae708:
// 0xfffffff0080ae708: mov w8, #0x30e
mov w8, #0x30e
.globl _n51_wifi_shim_code_fffffff0080ae70c
_n51_wifi_shim_code_fffffff0080ae70c:
// 0xfffffff0080ae70c: adrp x9, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae710
_n51_wifi_shim_code_fffffff0080ae710:
// 0xfffffff0080ae710: add x9, x9, #0xbce
adrp x9, L_n51_wifi_shim_string_fffffff00726dbce@PAGE
add x9, x9, L_n51_wifi_shim_string_fffffff00726dbce@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae714
_n51_wifi_shim_code_fffffff0080ae714:
// 0xfffffff0080ae714: adrp x1, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae718
_n51_wifi_shim_code_fffffff0080ae718:
// 0xfffffff0080ae718: add x1, x1, #0xd09
adrp x1, L_n51_wifi_shim_string_fffffff00726dd09@PAGE
add x1, x1, L_n51_wifi_shim_string_fffffff00726dd09@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae71c
_n51_wifi_shim_code_fffffff0080ae71c:
// 0xfffffff0080ae71c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_shim_code_fffffff0080ae720
_n51_wifi_shim_code_fffffff0080ae720:
// 0xfffffff0080ae720: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae724
_n51_wifi_shim_code_fffffff0080ae724:
// 0xfffffff0080ae724: bl #0xfffffff007f69998
bl _n51_wifi_shim_native_fffffff005f568b8
.globl _n51_wifi_shim_code_fffffff0080ae728
_n51_wifi_shim_code_fffffff0080ae728:
// 0xfffffff0080ae728: b #0xfffffff0080ae634
b _n51_wifi_shim_code_fffffff0080ae634
.globl _n51_wifi_shim_code_fffffff0080ae72c
_n51_wifi_shim_code_fffffff0080ae72c:
// 0xfffffff0080ae72c: ldr w8, [x19, #0xbc]
ldr w8, [x19, #0xbc]
.globl _n51_wifi_shim_code_fffffff0080ae730
_n51_wifi_shim_code_fffffff0080ae730:
// 0xfffffff0080ae730: stur x8, [x29, #-0x68]
stur x8, [x29, #-0x68]
.globl _n51_wifi_shim_code_fffffff0080ae734
_n51_wifi_shim_code_fffffff0080ae734:
// 0xfffffff0080ae734: ldr w8, [x19, #0xc0]
ldr w8, [x19, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080ae738
_n51_wifi_shim_code_fffffff0080ae738:
// 0xfffffff0080ae738: stur x8, [x29, #-0x70]
stur x8, [x29, #-0x70]
.globl _n51_wifi_shim_code_fffffff0080ae73c
_n51_wifi_shim_code_fffffff0080ae73c:
// 0xfffffff0080ae73c: ldr w8, [x19, #0xc4]
ldr w8, [x19, #0xc4]
.globl _n51_wifi_shim_code_fffffff0080ae740
_n51_wifi_shim_code_fffffff0080ae740:
// 0xfffffff0080ae740: str x8, [sp, #0x78]
str x8, [sp, #0x78]
.globl _n51_wifi_shim_code_fffffff0080ae744
_n51_wifi_shim_code_fffffff0080ae744:
// 0xfffffff0080ae744: ldr w28, [x19, #0xc8]
ldr w28, [x19, #0xc8]
.globl _n51_wifi_shim_code_fffffff0080ae748
_n51_wifi_shim_code_fffffff0080ae748:
// 0xfffffff0080ae748: ldr w25, [x19, #0xb8]
ldr w25, [x19, #0xb8]
.globl _n51_wifi_shim_code_fffffff0080ae74c
_n51_wifi_shim_code_fffffff0080ae74c:
// 0xfffffff0080ae74c: ldrb w26, [x19, #0x88]
ldrb w26, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080ae750
_n51_wifi_shim_code_fffffff0080ae750:
// 0xfffffff0080ae750: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae754
_n51_wifi_shim_code_fffffff0080ae754:
// 0xfffffff0080ae754: ldp w8, w27, [x19, #0xb0]
ldp w8, w27, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae758
_n51_wifi_shim_code_fffffff0080ae758:
// 0xfffffff0080ae758: str x8, [sp, #0x70]
str x8, [sp, #0x70]
.globl _n51_wifi_shim_code_fffffff0080ae75c
_n51_wifi_shim_code_fffffff0080ae75c:
// 0xfffffff0080ae75c: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae760
_n51_wifi_shim_code_fffffff0080ae760:
// 0xfffffff0080ae760: mov x23, x0
mov x23, x0
.globl _n51_wifi_shim_code_fffffff0080ae764
_n51_wifi_shim_code_fffffff0080ae764:
// 0xfffffff0080ae764: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080ae768
_n51_wifi_shim_code_fffffff0080ae768:
// 0xfffffff0080ae768: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae76c
_n51_wifi_shim_code_fffffff0080ae76c:
// 0xfffffff0080ae76c: mov x24, x0
mov x24, x0
.globl _n51_wifi_shim_code_fffffff0080ae770
_n51_wifi_shim_code_fffffff0080ae770:
// 0xfffffff0080ae770: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae774
_n51_wifi_shim_code_fffffff0080ae774:
// 0xfffffff0080ae774: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae778
_n51_wifi_shim_code_fffffff0080ae778:
// 0xfffffff0080ae778: stp x24, x0, [sp, #0x60]
stp x24, x0, [sp, #0x60]
.globl _n51_wifi_shim_code_fffffff0080ae77c
_n51_wifi_shim_code_fffffff0080ae77c:
// 0xfffffff0080ae77c: stp x26, x23, [sp, #0x50]
stp x26, x23, [sp, #0x50]
.globl _n51_wifi_shim_code_fffffff0080ae780
_n51_wifi_shim_code_fffffff0080ae780:
// 0xfffffff0080ae780: stp x28, x25, [sp, #0x40]
stp x28, x25, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080ae784
_n51_wifi_shim_code_fffffff0080ae784:
// 0xfffffff0080ae784: ldur x8, [x29, #-0x70]
ldur x8, [x29, #-0x70]
.globl _n51_wifi_shim_code_fffffff0080ae788
_n51_wifi_shim_code_fffffff0080ae788:
// 0xfffffff0080ae788: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080ae78c
_n51_wifi_shim_code_fffffff0080ae78c:
// 0xfffffff0080ae78c: ldr x8, [sp, #0x78]
ldr x8, [sp, #0x78]
.globl _n51_wifi_shim_code_fffffff0080ae790
_n51_wifi_shim_code_fffffff0080ae790:
// 0xfffffff0080ae790: str x8, [sp, #0x38]
str x8, [sp, #0x38]
.globl _n51_wifi_shim_code_fffffff0080ae794
_n51_wifi_shim_code_fffffff0080ae794:
// 0xfffffff0080ae794: str x27, [sp, #0x20]
str x27, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080ae798
_n51_wifi_shim_code_fffffff0080ae798:
// 0xfffffff0080ae798: ldur x8, [x29, #-0x68]
ldur x8, [x29, #-0x68]
.globl _n51_wifi_shim_code_fffffff0080ae79c
_n51_wifi_shim_code_fffffff0080ae79c:
// 0xfffffff0080ae79c: str x8, [sp, #0x28]
str x8, [sp, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae7a0
_n51_wifi_shim_code_fffffff0080ae7a0:
// 0xfffffff0080ae7a0: ldr x8, [sp, #0x70]
ldr x8, [sp, #0x70]
.globl _n51_wifi_shim_code_fffffff0080ae7a4
_n51_wifi_shim_code_fffffff0080ae7a4:
// 0xfffffff0080ae7a4: stp x21, x8, [sp, #0x10]
stp x21, x8, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae7a8
_n51_wifi_shim_code_fffffff0080ae7a8:
// 0xfffffff0080ae7a8: mov w8, #0x2e7
mov w8, #0x2e7
.globl _n51_wifi_shim_code_fffffff0080ae7ac
_n51_wifi_shim_code_fffffff0080ae7ac:
// 0xfffffff0080ae7ac: adrp x9, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae7b0
_n51_wifi_shim_code_fffffff0080ae7b0:
// 0xfffffff0080ae7b0: add x9, x9, #0xbce
adrp x9, L_n51_wifi_shim_string_fffffff00726dbce@PAGE
add x9, x9, L_n51_wifi_shim_string_fffffff00726dbce@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae7b4
_n51_wifi_shim_code_fffffff0080ae7b4:
// 0xfffffff0080ae7b4: adrp x1, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae7b8
_n51_wifi_shim_code_fffffff0080ae7b8:
// 0xfffffff0080ae7b8: add x1, x1, #0xb38
adrp x1, L_n51_wifi_shim_string_fffffff00726db38@PAGE
add x1, x1, L_n51_wifi_shim_string_fffffff00726db38@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae7bc
_n51_wifi_shim_code_fffffff0080ae7bc:
// 0xfffffff0080ae7bc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_shim_code_fffffff0080ae7c0
_n51_wifi_shim_code_fffffff0080ae7c0:
// 0xfffffff0080ae7c0: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae7c4
_n51_wifi_shim_code_fffffff0080ae7c4:
// 0xfffffff0080ae7c4: bl #0xfffffff007f69998
bl _n51_wifi_shim_native_fffffff005f568b8
.globl _n51_wifi_shim_code_fffffff0080ae7c8
_n51_wifi_shim_code_fffffff0080ae7c8:
// 0xfffffff0080ae7c8: b #0xfffffff0080ae444
b _n51_wifi_shim_code_fffffff0080ae444
.globl _n51_wifi_shim_code_fffffff0080ae7cc
_n51_wifi_shim_code_fffffff0080ae7cc:
// 0xfffffff0080ae7cc: ldr w8, [x19, #0xbc]
ldr w8, [x19, #0xbc]
.globl _n51_wifi_shim_code_fffffff0080ae7d0
_n51_wifi_shim_code_fffffff0080ae7d0:
// 0xfffffff0080ae7d0: stur x8, [x29, #-0x68]
stur x8, [x29, #-0x68]
.globl _n51_wifi_shim_code_fffffff0080ae7d4
_n51_wifi_shim_code_fffffff0080ae7d4:
// 0xfffffff0080ae7d4: ldr w8, [x19, #0xc0]
ldr w8, [x19, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080ae7d8
_n51_wifi_shim_code_fffffff0080ae7d8:
// 0xfffffff0080ae7d8: stur x8, [x29, #-0x70]
stur x8, [x29, #-0x70]
.globl _n51_wifi_shim_code_fffffff0080ae7dc
_n51_wifi_shim_code_fffffff0080ae7dc:
// 0xfffffff0080ae7dc: ldr w8, [x19, #0xc4]
ldr w8, [x19, #0xc4]
.globl _n51_wifi_shim_code_fffffff0080ae7e0
_n51_wifi_shim_code_fffffff0080ae7e0:
// 0xfffffff0080ae7e0: str x8, [sp, #0x78]
str x8, [sp, #0x78]
.globl _n51_wifi_shim_code_fffffff0080ae7e4
_n51_wifi_shim_code_fffffff0080ae7e4:
// 0xfffffff0080ae7e4: ldr w28, [x19, #0xc8]
ldr w28, [x19, #0xc8]
.globl _n51_wifi_shim_code_fffffff0080ae7e8
_n51_wifi_shim_code_fffffff0080ae7e8:
// 0xfffffff0080ae7e8: ldr w25, [x19, #0xb8]
ldr w25, [x19, #0xb8]
.globl _n51_wifi_shim_code_fffffff0080ae7ec
_n51_wifi_shim_code_fffffff0080ae7ec:
// 0xfffffff0080ae7ec: ldrb w26, [x19, #0x88]
ldrb w26, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080ae7f0
_n51_wifi_shim_code_fffffff0080ae7f0:
// 0xfffffff0080ae7f0: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae7f4
_n51_wifi_shim_code_fffffff0080ae7f4:
// 0xfffffff0080ae7f4: ldp w8, w27, [x19, #0xb0]
ldp w8, w27, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae7f8
_n51_wifi_shim_code_fffffff0080ae7f8:
// 0xfffffff0080ae7f8: str x8, [sp, #0x70]
str x8, [sp, #0x70]
.globl _n51_wifi_shim_code_fffffff0080ae7fc
_n51_wifi_shim_code_fffffff0080ae7fc:
// 0xfffffff0080ae7fc: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae800
_n51_wifi_shim_code_fffffff0080ae800:
// 0xfffffff0080ae800: mov x23, x0
mov x23, x0
.globl _n51_wifi_shim_code_fffffff0080ae804
_n51_wifi_shim_code_fffffff0080ae804:
// 0xfffffff0080ae804: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080ae808
_n51_wifi_shim_code_fffffff0080ae808:
// 0xfffffff0080ae808: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae80c
_n51_wifi_shim_code_fffffff0080ae80c:
// 0xfffffff0080ae80c: mov x24, x0
mov x24, x0
.globl _n51_wifi_shim_code_fffffff0080ae810
_n51_wifi_shim_code_fffffff0080ae810:
// 0xfffffff0080ae810: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae814
_n51_wifi_shim_code_fffffff0080ae814:
// 0xfffffff0080ae814: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae818
_n51_wifi_shim_code_fffffff0080ae818:
// 0xfffffff0080ae818: stp x24, x0, [sp, #0x60]
stp x24, x0, [sp, #0x60]
.globl _n51_wifi_shim_code_fffffff0080ae81c
_n51_wifi_shim_code_fffffff0080ae81c:
// 0xfffffff0080ae81c: stp x26, x23, [sp, #0x50]
stp x26, x23, [sp, #0x50]
.globl _n51_wifi_shim_code_fffffff0080ae820
_n51_wifi_shim_code_fffffff0080ae820:
// 0xfffffff0080ae820: stp x28, x25, [sp, #0x40]
stp x28, x25, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080ae824
_n51_wifi_shim_code_fffffff0080ae824:
// 0xfffffff0080ae824: ldur x8, [x29, #-0x70]
ldur x8, [x29, #-0x70]
.globl _n51_wifi_shim_code_fffffff0080ae828
_n51_wifi_shim_code_fffffff0080ae828:
// 0xfffffff0080ae828: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080ae82c
_n51_wifi_shim_code_fffffff0080ae82c:
// 0xfffffff0080ae82c: ldr x8, [sp, #0x78]
ldr x8, [sp, #0x78]
.globl _n51_wifi_shim_code_fffffff0080ae830
_n51_wifi_shim_code_fffffff0080ae830:
// 0xfffffff0080ae830: str x8, [sp, #0x38]
str x8, [sp, #0x38]
.globl _n51_wifi_shim_code_fffffff0080ae834
_n51_wifi_shim_code_fffffff0080ae834:
// 0xfffffff0080ae834: str x27, [sp, #0x20]
str x27, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080ae838
_n51_wifi_shim_code_fffffff0080ae838:
// 0xfffffff0080ae838: ldur x8, [x29, #-0x68]
ldur x8, [x29, #-0x68]
.globl _n51_wifi_shim_code_fffffff0080ae83c
_n51_wifi_shim_code_fffffff0080ae83c:
// 0xfffffff0080ae83c: str x8, [sp, #0x28]
str x8, [sp, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae840
_n51_wifi_shim_code_fffffff0080ae840:
// 0xfffffff0080ae840: ldr x8, [sp, #0x70]
ldr x8, [sp, #0x70]
.globl _n51_wifi_shim_code_fffffff0080ae844
_n51_wifi_shim_code_fffffff0080ae844:
// 0xfffffff0080ae844: stp x21, x8, [sp, #0x10]
stp x21, x8, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae848
_n51_wifi_shim_code_fffffff0080ae848:
// 0xfffffff0080ae848: mov w8, #0x2f4
mov w8, #0x2f4
.globl _n51_wifi_shim_code_fffffff0080ae84c
_n51_wifi_shim_code_fffffff0080ae84c:
// 0xfffffff0080ae84c: adrp x9, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae850
_n51_wifi_shim_code_fffffff0080ae850:
// 0xfffffff0080ae850: add x9, x9, #0xbce
adrp x9, L_n51_wifi_shim_string_fffffff00726dbce@PAGE
add x9, x9, L_n51_wifi_shim_string_fffffff00726dbce@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae854
_n51_wifi_shim_code_fffffff0080ae854:
// 0xfffffff0080ae854: adrp x1, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae858
_n51_wifi_shim_code_fffffff0080ae858:
// 0xfffffff0080ae858: add x1, x1, #0xbd8
adrp x1, L_n51_wifi_shim_string_fffffff00726dbd8@PAGE
add x1, x1, L_n51_wifi_shim_string_fffffff00726dbd8@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae85c
_n51_wifi_shim_code_fffffff0080ae85c:
// 0xfffffff0080ae85c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_shim_code_fffffff0080ae860
_n51_wifi_shim_code_fffffff0080ae860:
// 0xfffffff0080ae860: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae864
_n51_wifi_shim_code_fffffff0080ae864:
// 0xfffffff0080ae864: bl #0xfffffff007f69998
bl _n51_wifi_shim_native_fffffff005f568b8
.globl _n51_wifi_shim_code_fffffff0080ae868
_n51_wifi_shim_code_fffffff0080ae868:
// 0xfffffff0080ae868: b #0xfffffff0080ae4e0
b _n51_wifi_shim_code_fffffff0080ae4e0
.globl _n51_wifi_shim_code_fffffff0080ae86c
_n51_wifi_shim_code_fffffff0080ae86c:
// 0xfffffff0080ae86c: ldr w8, [x19, #0xbc]
ldr w8, [x19, #0xbc]
.globl _n51_wifi_shim_code_fffffff0080ae870
_n51_wifi_shim_code_fffffff0080ae870:
// 0xfffffff0080ae870: stur x8, [x29, #-0x68]
stur x8, [x29, #-0x68]
.globl _n51_wifi_shim_code_fffffff0080ae874
_n51_wifi_shim_code_fffffff0080ae874:
// 0xfffffff0080ae874: ldr w8, [x19, #0xc0]
ldr w8, [x19, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080ae878
_n51_wifi_shim_code_fffffff0080ae878:
// 0xfffffff0080ae878: stur x8, [x29, #-0x70]
stur x8, [x29, #-0x70]
.globl _n51_wifi_shim_code_fffffff0080ae87c
_n51_wifi_shim_code_fffffff0080ae87c:
// 0xfffffff0080ae87c: ldr w8, [x19, #0xc4]
ldr w8, [x19, #0xc4]
.globl _n51_wifi_shim_code_fffffff0080ae880
_n51_wifi_shim_code_fffffff0080ae880:
// 0xfffffff0080ae880: str x8, [sp, #0x78]
str x8, [sp, #0x78]
.globl _n51_wifi_shim_code_fffffff0080ae884
_n51_wifi_shim_code_fffffff0080ae884:
// 0xfffffff0080ae884: ldr w28, [x19, #0xc8]
ldr w28, [x19, #0xc8]
.globl _n51_wifi_shim_code_fffffff0080ae888
_n51_wifi_shim_code_fffffff0080ae888:
// 0xfffffff0080ae888: ldr w25, [x19, #0xb8]
ldr w25, [x19, #0xb8]
.globl _n51_wifi_shim_code_fffffff0080ae88c
_n51_wifi_shim_code_fffffff0080ae88c:
// 0xfffffff0080ae88c: ldrb w26, [x19, #0x88]
ldrb w26, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080ae890
_n51_wifi_shim_code_fffffff0080ae890:
// 0xfffffff0080ae890: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080ae894
_n51_wifi_shim_code_fffffff0080ae894:
// 0xfffffff0080ae894: ldp w8, w27, [x19, #0xb0]
ldp w8, w27, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080ae898
_n51_wifi_shim_code_fffffff0080ae898:
// 0xfffffff0080ae898: str x8, [sp, #0x70]
str x8, [sp, #0x70]
.globl _n51_wifi_shim_code_fffffff0080ae89c
_n51_wifi_shim_code_fffffff0080ae89c:
// 0xfffffff0080ae89c: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae8a0
_n51_wifi_shim_code_fffffff0080ae8a0:
// 0xfffffff0080ae8a0: mov x23, x0
mov x23, x0
.globl _n51_wifi_shim_code_fffffff0080ae8a4
_n51_wifi_shim_code_fffffff0080ae8a4:
// 0xfffffff0080ae8a4: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080ae8a8
_n51_wifi_shim_code_fffffff0080ae8a8:
// 0xfffffff0080ae8a8: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae8ac
_n51_wifi_shim_code_fffffff0080ae8ac:
// 0xfffffff0080ae8ac: mov x24, x0
mov x24, x0
.globl _n51_wifi_shim_code_fffffff0080ae8b0
_n51_wifi_shim_code_fffffff0080ae8b0:
// 0xfffffff0080ae8b0: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080ae8b4
_n51_wifi_shim_code_fffffff0080ae8b4:
// 0xfffffff0080ae8b4: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080ae8b8
_n51_wifi_shim_code_fffffff0080ae8b8:
// 0xfffffff0080ae8b8: stp x24, x0, [sp, #0x60]
stp x24, x0, [sp, #0x60]
.globl _n51_wifi_shim_code_fffffff0080ae8bc
_n51_wifi_shim_code_fffffff0080ae8bc:
// 0xfffffff0080ae8bc: stp x26, x23, [sp, #0x50]
stp x26, x23, [sp, #0x50]
.globl _n51_wifi_shim_code_fffffff0080ae8c0
_n51_wifi_shim_code_fffffff0080ae8c0:
// 0xfffffff0080ae8c0: stp x28, x25, [sp, #0x40]
stp x28, x25, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080ae8c4
_n51_wifi_shim_code_fffffff0080ae8c4:
// 0xfffffff0080ae8c4: ldur x8, [x29, #-0x70]
ldur x8, [x29, #-0x70]
.globl _n51_wifi_shim_code_fffffff0080ae8c8
_n51_wifi_shim_code_fffffff0080ae8c8:
// 0xfffffff0080ae8c8: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080ae8cc
_n51_wifi_shim_code_fffffff0080ae8cc:
// 0xfffffff0080ae8cc: ldr x8, [sp, #0x78]
ldr x8, [sp, #0x78]
.globl _n51_wifi_shim_code_fffffff0080ae8d0
_n51_wifi_shim_code_fffffff0080ae8d0:
// 0xfffffff0080ae8d0: str x8, [sp, #0x38]
str x8, [sp, #0x38]
.globl _n51_wifi_shim_code_fffffff0080ae8d4
_n51_wifi_shim_code_fffffff0080ae8d4:
// 0xfffffff0080ae8d4: str x27, [sp, #0x20]
str x27, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080ae8d8
_n51_wifi_shim_code_fffffff0080ae8d8:
// 0xfffffff0080ae8d8: ldur x8, [x29, #-0x68]
ldur x8, [x29, #-0x68]
.globl _n51_wifi_shim_code_fffffff0080ae8dc
_n51_wifi_shim_code_fffffff0080ae8dc:
// 0xfffffff0080ae8dc: str x8, [sp, #0x28]
str x8, [sp, #0x28]
.globl _n51_wifi_shim_code_fffffff0080ae8e0
_n51_wifi_shim_code_fffffff0080ae8e0:
// 0xfffffff0080ae8e0: ldr x8, [sp, #0x70]
ldr x8, [sp, #0x70]
.globl _n51_wifi_shim_code_fffffff0080ae8e4
_n51_wifi_shim_code_fffffff0080ae8e4:
// 0xfffffff0080ae8e4: stp x21, x8, [sp, #0x10]
stp x21, x8, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae8e8
_n51_wifi_shim_code_fffffff0080ae8e8:
// 0xfffffff0080ae8e8: mov w8, #0x301
mov w8, #0x301
.globl _n51_wifi_shim_code_fffffff0080ae8ec
_n51_wifi_shim_code_fffffff0080ae8ec:
// 0xfffffff0080ae8ec: adrp x9, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae8f0
_n51_wifi_shim_code_fffffff0080ae8f0:
// 0xfffffff0080ae8f0: add x9, x9, #0xbce
adrp x9, L_n51_wifi_shim_string_fffffff00726dbce@PAGE
add x9, x9, L_n51_wifi_shim_string_fffffff00726dbce@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae8f4
_n51_wifi_shim_code_fffffff0080ae8f4:
// 0xfffffff0080ae8f4: adrp x1, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae8f8
_n51_wifi_shim_code_fffffff0080ae8f8:
// 0xfffffff0080ae8f8: add x1, x1, #0xc6d
adrp x1, L_n51_wifi_shim_string_fffffff00726dc6d@PAGE
add x1, x1, L_n51_wifi_shim_string_fffffff00726dc6d@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae8fc
_n51_wifi_shim_code_fffffff0080ae8fc:
// 0xfffffff0080ae8fc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_shim_code_fffffff0080ae900
_n51_wifi_shim_code_fffffff0080ae900:
// 0xfffffff0080ae900: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080ae904
_n51_wifi_shim_code_fffffff0080ae904:
// 0xfffffff0080ae904: bl #0xfffffff007f69998
bl _n51_wifi_shim_native_fffffff005f568b8
.globl _n51_wifi_shim_code_fffffff0080ae908
_n51_wifi_shim_code_fffffff0080ae908:
// 0xfffffff0080ae908: b #0xfffffff0080ae57c
b _n51_wifi_shim_code_fffffff0080ae57c
.globl _n51_wifi_shim_code_fffffff0080ae90c
_n51_wifi_shim_code_fffffff0080ae90c:
// 0xfffffff0080ae90c: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_shim_code_fffffff0080ae910
_n51_wifi_shim_code_fffffff0080ae910:
// 0xfffffff0080ae910: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_shim_code_fffffff0080ae914
_n51_wifi_shim_code_fffffff0080ae914:
// 0xfffffff0080ae914: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080ae918
_n51_wifi_shim_code_fffffff0080ae918:
// 0xfffffff0080ae918: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae91c
_n51_wifi_shim_code_fffffff0080ae91c:
// 0xfffffff0080ae91c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080ae920
_n51_wifi_shim_code_fffffff0080ae920:
// 0xfffffff0080ae920: mov w0, #0xe8
mov w0, #0xe8
.globl _n51_wifi_shim_code_fffffff0080ae924
_n51_wifi_shim_code_fffffff0080ae924:
// 0xfffffff0080ae924: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_shim_code_fffffff0080ae928
_n51_wifi_shim_code_fffffff0080ae928:
// 0xfffffff0080ae928: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080ae92c
_n51_wifi_shim_code_fffffff0080ae92c:
// 0xfffffff0080ae92c: adrp x20, #0xfffffff0088e5000
nop
.globl _n51_wifi_shim_code_fffffff0080ae930
_n51_wifi_shim_code_fffffff0080ae930:
// 0xfffffff0080ae930: add x20, x20, #0x3c8
adrp x20, N51_WLAN_SHIM_META@PAGE
add x20, x20, N51_WLAN_SHIM_META@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae934
_n51_wifi_shim_code_fffffff0080ae934:
// 0xfffffff0080ae934: mov x1, x20
mov x1, x20
.globl _n51_wifi_shim_code_fffffff0080ae938
_n51_wifi_shim_code_fffffff0080ae938:
// 0xfffffff0080ae938: bl #0xfffffff007c44994
bl __ZN9IOServiceC2EPK11OSMetaClass
.globl _n51_wifi_shim_code_fffffff0080ae93c
_n51_wifi_shim_code_fffffff0080ae93c:
// 0xfffffff0080ae93c: adrp x8, #0xfffffff007490000
nop
.globl _n51_wifi_shim_code_fffffff0080ae940
_n51_wifi_shim_code_fffffff0080ae940:
// 0xfffffff0080ae940: add x8, x8, #0xab0
adrp x8, N51_WLAN_SHIM_VTABLE@PAGE
add x8, x8, N51_WLAN_SHIM_VTABLE@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae944
_n51_wifi_shim_code_fffffff0080ae944:
// 0xfffffff0080ae944: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_shim_code_fffffff0080ae948
_n51_wifi_shim_code_fffffff0080ae948:
// 0xfffffff0080ae948: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae94c
_n51_wifi_shim_code_fffffff0080ae94c:
// 0xfffffff0080ae94c: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080ae950
_n51_wifi_shim_code_fffffff0080ae950:
// 0xfffffff0080ae950: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_shim_code_fffffff0080ae954
_n51_wifi_shim_code_fffffff0080ae954:
// 0xfffffff0080ae954: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080ae958
_n51_wifi_shim_code_fffffff0080ae958:
// 0xfffffff0080ae958: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080ae95c
_n51_wifi_shim_code_fffffff0080ae95c:
// 0xfffffff0080ae95c: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080ae960
_n51_wifi_shim_code_fffffff0080ae960:
// 0xfffffff0080ae960: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080ae964
_n51_wifi_shim_code_fffffff0080ae964:
// 0xfffffff0080ae964: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_shim_code_fffffff0080ae968
_n51_wifi_shim_code_fffffff0080ae968:
// 0xfffffff0080ae968: mov x29, sp
mov x29, sp
.globl _n51_wifi_shim_code_fffffff0080ae96c
_n51_wifi_shim_code_fffffff0080ae96c:
// 0xfffffff0080ae96c: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_shim_code_fffffff0080ae970
_n51_wifi_shim_code_fffffff0080ae970:
// 0xfffffff0080ae970: add x0, x0, #0x9ee
adrp x0, L_n51_wifi_shim_string_fffffff00725f9ee@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00725f9ee@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae974
_n51_wifi_shim_code_fffffff0080ae974:
// 0xfffffff0080ae974: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_shim_code_fffffff0080ae978
_n51_wifi_shim_code_fffffff0080ae978:
// 0xfffffff0080ae978: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_shim_code_fffffff0080ae97c
_n51_wifi_shim_code_fffffff0080ae97c:
// 0xfffffff0080ae97c: str x0, [x8, #0x2b0]
adrp x8, N51_WLAN_SHIM_FILES_DB@PAGE
add x8, x8, N51_WLAN_SHIM_FILES_DB@PAGEOFF
str x0, [x8]
.globl _n51_wifi_shim_code_fffffff0080ae980
_n51_wifi_shim_code_fffffff0080ae980:
// 0xfffffff0080ae980: adrp x0, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae984
_n51_wifi_shim_code_fffffff0080ae984:
// 0xfffffff0080ae984: add x0, x0, #0xda3
adrp x0, L_n51_wifi_shim_string_fffffff00726dda3@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00726dda3@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae988
_n51_wifi_shim_code_fffffff0080ae988:
// 0xfffffff0080ae988: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_shim_code_fffffff0080ae98c
_n51_wifi_shim_code_fffffff0080ae98c:
// 0xfffffff0080ae98c: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_shim_code_fffffff0080ae990
_n51_wifi_shim_code_fffffff0080ae990:
// 0xfffffff0080ae990: str x0, [x8, #0x2b8]
adrp x8, N51_WLAN_SHIM_PRODUCT_INFO@PAGE
add x8, x8, N51_WLAN_SHIM_PRODUCT_INFO@PAGEOFF
str x0, [x8]
.globl _n51_wifi_shim_code_fffffff0080ae994
_n51_wifi_shim_code_fffffff0080ae994:
// 0xfffffff0080ae994: adrp x0, #0xfffffff0088e5000
nop
.globl _n51_wifi_shim_code_fffffff0080ae998
_n51_wifi_shim_code_fffffff0080ae998:
// 0xfffffff0080ae998: add x0, x0, #0x3c8
adrp x0, N51_WLAN_SHIM_META@PAGE
add x0, x0, N51_WLAN_SHIM_META@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae99c
_n51_wifi_shim_code_fffffff0080ae99c:
// 0xfffffff0080ae99c: adrp x1, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080ae9a0
_n51_wifi_shim_code_fffffff0080ae9a0:
// 0xfffffff0080ae9a0: add x1, x1, #0xdb3
adrp x1, L_n51_wifi_shim_string_fffffff00726ddb3@PAGE
add x1, x1, L_n51_wifi_shim_string_fffffff00726ddb3@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae9a4
_n51_wifi_shim_code_fffffff0080ae9a4:
// 0xfffffff0080ae9a4: adrp x2, #0xfffffff0088dd000
nop
.globl _n51_wifi_shim_code_fffffff0080ae9a8
_n51_wifi_shim_code_fffffff0080ae9a8:
// 0xfffffff0080ae9a8: add x2, x2, #0x158
adrp x2, __ZN9IOService10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN9IOService10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080ae9ac
_n51_wifi_shim_code_fffffff0080ae9ac:
// 0xfffffff0080ae9ac: mov w3, #0xe8
mov w3, #0xe8
.globl _n51_wifi_shim_code_fffffff0080ae9b0
_n51_wifi_shim_code_fffffff0080ae9b0:
// 0xfffffff0080ae9b0: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_shim_code_fffffff0080ae9b4
_n51_wifi_shim_code_fffffff0080ae9b4:
// 0xfffffff0080ae9b4: adrp x8, #0xfffffff007491000
nop
.globl _n51_wifi_shim_code_fffffff0080ae9b8
_n51_wifi_shim_code_fffffff0080ae9b8:
// 0xfffffff0080ae9b8: add x8, x8, #0
adrp x8, N51_WLAN_SHIM_META_VTABLE@PAGE
add x8, x8, N51_WLAN_SHIM_META_VTABLE@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae9bc
_n51_wifi_shim_code_fffffff0080ae9bc:
// 0xfffffff0080ae9bc: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_shim_code_fffffff0080ae9c0
_n51_wifi_shim_code_fffffff0080ae9c0:
// 0xfffffff0080ae9c0: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae9c4
_n51_wifi_shim_code_fffffff0080ae9c4:
// 0xfffffff0080ae9c4: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_shim_code_fffffff0080ae9c8
_n51_wifi_shim_code_fffffff0080ae9c8:
// 0xfffffff0080ae9c8: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080ae9cc
_n51_wifi_shim_code_fffffff0080ae9cc:
// 0xfffffff0080ae9cc: adrp x0, #0xfffffff0088e5000
nop
.globl _n51_wifi_shim_code_fffffff0080ae9d0
_n51_wifi_shim_code_fffffff0080ae9d0:
// 0xfffffff0080ae9d0: add x0, x0, #0x3c8
adrp x0, N51_WLAN_SHIM_META@PAGE
add x0, x0, N51_WLAN_SHIM_META@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080ae9d4
_n51_wifi_shim_code_fffffff0080ae9d4:
// 0xfffffff0080ae9d4: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_shim_code_fffffff0080ae9d8
_n51_wifi_shim_code_fffffff0080ae9d8:
// 0xfffffff0080ae9d8: udf #0
udf #0
.globl _n51_wifi_shim_code_fffffff0080ae9dc
_n51_wifi_shim_code_fffffff0080ae9dc:
// 0xfffffff0080ae9dc: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_shim_code_fffffff0080ae9e0
_n51_wifi_shim_code_fffffff0080ae9e0:
// 0xfffffff0080ae9e0: mov x29, sp
mov x29, sp
.globl _n51_wifi_shim_code_fffffff0080ae9e4
_n51_wifi_shim_code_fffffff0080ae9e4:
// 0xfffffff0080ae9e4: ldr x0, [x0, #0x90]
ldr x0, [x0, #0x90]
.globl _n51_wifi_shim_code_fffffff0080ae9e8
_n51_wifi_shim_code_fffffff0080ae9e8:
// 0xfffffff0080ae9e8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae9ec
_n51_wifi_shim_code_fffffff0080ae9ec:
// 0xfffffff0080ae9ec: ldr x8, [x8, #0x5f8]
// IOUSBHostInterface: virtual slot 191 -> 192
ldr x8, [x8, #1536]
.globl _n51_wifi_shim_code_fffffff0080ae9f0
_n51_wifi_shim_code_fffffff0080ae9f0:
// 0xfffffff0080ae9f0: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080ae9f4
_n51_wifi_shim_code_fffffff0080ae9f4:
// 0xfffffff0080ae9f4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080ae9f8
_n51_wifi_shim_code_fffffff0080ae9f8:
// 0xfffffff0080ae9f8: ldr x8, [x8, #0x5e0]
// IOUSBHostDevice: virtual slot 188 -> 189
ldr x8, [x8, #1512]
.globl _n51_wifi_shim_code_fffffff0080ae9fc
_n51_wifi_shim_code_fffffff0080ae9fc:
// 0xfffffff0080ae9fc: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aea00
_n51_wifi_shim_code_fffffff0080aea00:
// 0xfffffff0080aea00: ldrh w8, [x0, #0xa]
ldrh w8, [x0, #0xa]
.globl _n51_wifi_shim_code_fffffff0080aea04
_n51_wifi_shim_code_fffffff0080aea04:
// 0xfffffff0080aea04: mov w9, #-0x4324
mov w9, #-0x4324
.globl _n51_wifi_shim_code_fffffff0080aea08
_n51_wifi_shim_code_fffffff0080aea08:
// 0xfffffff0080aea08: add w8, w8, w9
add w8, w8, w9
.globl _n51_wifi_shim_code_fffffff0080aea0c
_n51_wifi_shim_code_fffffff0080aea0c:
// 0xfffffff0080aea0c: cmp w8, #0x10
cmp w8, #0x10
.globl _n51_wifi_shim_code_fffffff0080aea10
_n51_wifi_shim_code_fffffff0080aea10:
// 0xfffffff0080aea10: b.hi #0xfffffff0080aea2c
b.hi _n51_wifi_shim_code_fffffff0080aea2c
.globl _n51_wifi_shim_code_fffffff0080aea14
_n51_wifi_shim_code_fffffff0080aea14:
// 0xfffffff0080aea14: mov w9, #0x1001
mov w9, #0x1001
.globl _n51_wifi_shim_code_fffffff0080aea18
_n51_wifi_shim_code_fffffff0080aea18:
// 0xfffffff0080aea18: movk w9, #1, lsl #16
movk w9, #1, lsl #16
.globl _n51_wifi_shim_code_fffffff0080aea1c
_n51_wifi_shim_code_fffffff0080aea1c:
// 0xfffffff0080aea1c: lsr w8, w9, w8
lsr w8, w9, w8
.globl _n51_wifi_shim_code_fffffff0080aea20
_n51_wifi_shim_code_fffffff0080aea20:
// 0xfffffff0080aea20: and w0, w8, #1
and w0, w8, #1
.globl _n51_wifi_shim_code_fffffff0080aea24
_n51_wifi_shim_code_fffffff0080aea24:
// 0xfffffff0080aea24: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_shim_code_fffffff0080aea28
_n51_wifi_shim_code_fffffff0080aea28:
// 0xfffffff0080aea28: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aea2c
_n51_wifi_shim_code_fffffff0080aea2c:
// 0xfffffff0080aea2c: mov w0, #0
mov w0, #0
.globl _n51_wifi_shim_code_fffffff0080aea30
_n51_wifi_shim_code_fffffff0080aea30:
// 0xfffffff0080aea30: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_shim_code_fffffff0080aea34
_n51_wifi_shim_code_fffffff0080aea34:
// 0xfffffff0080aea34: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aea38
_n51_wifi_shim_code_fffffff0080aea38:
// 0xfffffff0080aea38: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_shim_code_fffffff0080aea3c
_n51_wifi_shim_code_fffffff0080aea3c:
// 0xfffffff0080aea3c: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aea40
_n51_wifi_shim_code_fffffff0080aea40:
// 0xfffffff0080aea40: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aea44
_n51_wifi_shim_code_fffffff0080aea44:
// 0xfffffff0080aea44: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_shim_code_fffffff0080aea48
_n51_wifi_shim_code_fffffff0080aea48:
// 0xfffffff0080aea48: mov x20, x1
mov x20, x1
.globl _n51_wifi_shim_code_fffffff0080aea4c
_n51_wifi_shim_code_fffffff0080aea4c:
// 0xfffffff0080aea4c: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080aea50
_n51_wifi_shim_code_fffffff0080aea50:
// 0xfffffff0080aea50: ldr x0, [x0, #0x90]
ldr x0, [x0, #0x90]
.globl _n51_wifi_shim_code_fffffff0080aea54
_n51_wifi_shim_code_fffffff0080aea54:
// 0xfffffff0080aea54: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aea58
_n51_wifi_shim_code_fffffff0080aea58:
// 0xfffffff0080aea58: ldr x8, [x8, #0x5f8]
// IOUSBHostInterface: virtual slot 191 -> 192
ldr x8, [x8, #1536]
.globl _n51_wifi_shim_code_fffffff0080aea5c
_n51_wifi_shim_code_fffffff0080aea5c:
// 0xfffffff0080aea5c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aea60
_n51_wifi_shim_code_fffffff0080aea60:
// 0xfffffff0080aea60: str x0, [x19, #0x98]
str x0, [x19, #0x98]
.globl _n51_wifi_shim_code_fffffff0080aea64
_n51_wifi_shim_code_fffffff0080aea64:
// 0xfffffff0080aea64: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aea68
_n51_wifi_shim_code_fffffff0080aea68:
// 0xfffffff0080aea68: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aea6c
_n51_wifi_shim_code_fffffff0080aea6c:
// 0xfffffff0080aea6c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aea70
_n51_wifi_shim_code_fffffff0080aea70:
// 0xfffffff0080aea70: ldr x0, [x19, #0x98]
ldr x0, [x19, #0x98]
.globl _n51_wifi_shim_code_fffffff0080aea74
_n51_wifi_shim_code_fffffff0080aea74:
// 0xfffffff0080aea74: mov x1, x20
mov x1, x20
.globl _n51_wifi_shim_code_fffffff0080aea78
_n51_wifi_shim_code_fffffff0080aea78:
// 0xfffffff0080aea78: bl #0xfffffff007c5af5c
bl __ZN9IOService24registerInterestedDriverEPS_
.globl _n51_wifi_shim_code_fffffff0080aea7c
_n51_wifi_shim_code_fffffff0080aea7c:
// 0xfffffff0080aea7c: ldr x0, [x20, #0xa8]
ldr x0, [x20, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080aea80
_n51_wifi_shim_code_fffffff0080aea80:
// 0xfffffff0080aea80: str x0, [x19, #0xa8]
str x0, [x19, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080aea84
_n51_wifi_shim_code_fffffff0080aea84:
// 0xfffffff0080aea84: cbz x0, #0xfffffff0080aea98
cbz x0, _n51_wifi_shim_code_fffffff0080aea98
.globl _n51_wifi_shim_code_fffffff0080aea88
_n51_wifi_shim_code_fffffff0080aea88:
// 0xfffffff0080aea88: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aea8c
_n51_wifi_shim_code_fffffff0080aea8c:
// 0xfffffff0080aea8c: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aea90
_n51_wifi_shim_code_fffffff0080aea90:
// 0xfffffff0080aea90: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aea94
_n51_wifi_shim_code_fffffff0080aea94:
// 0xfffffff0080aea94: b #0xfffffff0080aeac4
b _n51_wifi_shim_code_fffffff0080aeac4
.globl _n51_wifi_shim_code_fffffff0080aea98
_n51_wifi_shim_code_fffffff0080aea98:
// 0xfffffff0080aea98: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_shim_code_fffffff0080aea9c
_n51_wifi_shim_code_fffffff0080aea9c:
// 0xfffffff0080aea9c: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_shim_code_fffffff0080aeaa0
_n51_wifi_shim_code_fffffff0080aeaa0:
// 0xfffffff0080aeaa0: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080aeaa4
_n51_wifi_shim_code_fffffff0080aeaa4:
// 0xfffffff0080aeaa4: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aeaa8
_n51_wifi_shim_code_fffffff0080aeaa8:
// 0xfffffff0080aeaa8: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_shim_code_fffffff0080aeaac
_n51_wifi_shim_code_fffffff0080aeaac:
// 0xfffffff0080aeaac: adrp x8, #0xfffffff00723a000
nop
.globl _n51_wifi_shim_code_fffffff0080aeab0
_n51_wifi_shim_code_fffffff0080aeab0:
// 0xfffffff0080aeab0: add x8, x8, #0xa4a
adrp x8, L_n51_wifi_shim_string_fffffff00723aa4a@PAGE
add x8, x8, L_n51_wifi_shim_string_fffffff00723aa4a@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080aeab4
_n51_wifi_shim_code_fffffff0080aeab4:
// 0xfffffff0080aeab4: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_shim_code_fffffff0080aeab8
_n51_wifi_shim_code_fffffff0080aeab8:
// 0xfffffff0080aeab8: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_shim_code_fffffff0080aeabc
_n51_wifi_shim_code_fffffff0080aeabc:
// 0xfffffff0080aeabc: add x0, x0, #0xa59
adrp x0, L_n51_wifi_shim_string_fffffff00723aa59@PAGE
add x0, x0, L_n51_wifi_shim_string_fffffff00723aa59@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080aeac0
_n51_wifi_shim_code_fffffff0080aeac0:
// 0xfffffff0080aeac0: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_shim_code_fffffff0080aeac4
_n51_wifi_shim_code_fffffff0080aeac4:
// 0xfffffff0080aeac4: mov w0, #0
mov w0, #0
.globl _n51_wifi_shim_code_fffffff0080aeac8
_n51_wifi_shim_code_fffffff0080aeac8:
// 0xfffffff0080aeac8: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aeacc
_n51_wifi_shim_code_fffffff0080aeacc:
// 0xfffffff0080aeacc: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aead0
_n51_wifi_shim_code_fffffff0080aead0:
// 0xfffffff0080aead0: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_shim_code_fffffff0080aead4
_n51_wifi_shim_code_fffffff0080aead4:
// 0xfffffff0080aead4: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aead8
_n51_wifi_shim_code_fffffff0080aead8:
// 0xfffffff0080aead8: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080aeadc
_n51_wifi_shim_code_fffffff0080aeadc:
// 0xfffffff0080aeadc: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aeae0
_n51_wifi_shim_code_fffffff0080aeae0:
// 0xfffffff0080aeae0: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080aeae4
_n51_wifi_shim_code_fffffff0080aeae4:
// 0xfffffff0080aeae4: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080aeae8
_n51_wifi_shim_code_fffffff0080aeae8:
// 0xfffffff0080aeae8: ldr x0, [x0, #0x98]
ldr x0, [x0, #0x98]
.globl _n51_wifi_shim_code_fffffff0080aeaec
_n51_wifi_shim_code_fffffff0080aeaec:
// 0xfffffff0080aeaec: cbz x0, #0xfffffff0080aeb08
cbz x0, _n51_wifi_shim_code_fffffff0080aeb08
.globl _n51_wifi_shim_code_fffffff0080aeaf0
_n51_wifi_shim_code_fffffff0080aeaf0:
// 0xfffffff0080aeaf0: bl #0xfffffff007c5b1c0
bl __ZN9IOService26deRegisterInterestedDriverEPS_
.globl _n51_wifi_shim_code_fffffff0080aeaf4
_n51_wifi_shim_code_fffffff0080aeaf4:
// 0xfffffff0080aeaf4: ldr x0, [x19, #0x98]
ldr x0, [x19, #0x98]
.globl _n51_wifi_shim_code_fffffff0080aeaf8
_n51_wifi_shim_code_fffffff0080aeaf8:
// 0xfffffff0080aeaf8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aeafc
_n51_wifi_shim_code_fffffff0080aeafc:
// 0xfffffff0080aeafc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_shim_code_fffffff0080aeb00
_n51_wifi_shim_code_fffffff0080aeb00:
// 0xfffffff0080aeb00: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aeb04
_n51_wifi_shim_code_fffffff0080aeb04:
// 0xfffffff0080aeb04: str xzr, [x19, #0x98]
str xzr, [x19, #0x98]
.globl _n51_wifi_shim_code_fffffff0080aeb08
_n51_wifi_shim_code_fffffff0080aeb08:
// 0xfffffff0080aeb08: ldr x0, [x19, #0xa8]
ldr x0, [x19, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080aeb0c
_n51_wifi_shim_code_fffffff0080aeb0c:
// 0xfffffff0080aeb0c: cbz x0, #0xfffffff0080aeb1c
cbz x0, _n51_wifi_shim_code_fffffff0080aeb1c
.globl _n51_wifi_shim_code_fffffff0080aeb10
_n51_wifi_shim_code_fffffff0080aeb10:
// 0xfffffff0080aeb10: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aeb14
_n51_wifi_shim_code_fffffff0080aeb14:
// 0xfffffff0080aeb14: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_shim_code_fffffff0080aeb18
_n51_wifi_shim_code_fffffff0080aeb18:
// 0xfffffff0080aeb18: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aeb1c
_n51_wifi_shim_code_fffffff0080aeb1c:
// 0xfffffff0080aeb1c: str xzr, [x19, #0xa8]
str xzr, [x19, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080aeb20
_n51_wifi_shim_code_fffffff0080aeb20:
// 0xfffffff0080aeb20: mov w0, #0
mov w0, #0
.globl _n51_wifi_shim_code_fffffff0080aeb24
_n51_wifi_shim_code_fffffff0080aeb24:
// 0xfffffff0080aeb24: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aeb28
_n51_wifi_shim_code_fffffff0080aeb28:
// 0xfffffff0080aeb28: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080aeb2c
_n51_wifi_shim_code_fffffff0080aeb2c:
// 0xfffffff0080aeb2c: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aeb30
_n51_wifi_shim_code_fffffff0080aeb30:
// 0xfffffff0080aeb30: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aeb34
_n51_wifi_shim_code_fffffff0080aeb34:
// 0xfffffff0080aeb34: mov w9, #0x1007
mov w9, #0x1007
.globl _n51_wifi_shim_code_fffffff0080aeb38
_n51_wifi_shim_code_fffffff0080aeb38:
// 0xfffffff0080aeb38: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_shim_code_fffffff0080aeb3c
_n51_wifi_shim_code_fffffff0080aeb3c:
// 0xfffffff0080aeb3c: b.gt #0xfffffff0080aeb48
b.gt _n51_wifi_shim_code_fffffff0080aeb48
.globl _n51_wifi_shim_code_fffffff0080aeb40
_n51_wifi_shim_code_fffffff0080aeb40:
// 0xfffffff0080aeb40: mov w9, #0x1006
mov w9, #0x1006
.globl _n51_wifi_shim_code_fffffff0080aeb44
_n51_wifi_shim_code_fffffff0080aeb44:
// 0xfffffff0080aeb44: stp w9, w8, [x0, #0xb0]
stp w9, w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aeb48
_n51_wifi_shim_code_fffffff0080aeb48:
// 0xfffffff0080aeb48: mov w0, #0
mov w0, #0
.globl _n51_wifi_shim_code_fffffff0080aeb4c
_n51_wifi_shim_code_fffffff0080aeb4c:
// 0xfffffff0080aeb4c: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aeb50
_n51_wifi_shim_code_fffffff0080aeb50:
// 0xfffffff0080aeb50: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aeb54
_n51_wifi_shim_code_fffffff0080aeb54:
// 0xfffffff0080aeb54: mov w9, #0x1007
mov w9, #0x1007
.globl _n51_wifi_shim_code_fffffff0080aeb58
_n51_wifi_shim_code_fffffff0080aeb58:
// 0xfffffff0080aeb58: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_shim_code_fffffff0080aeb5c
_n51_wifi_shim_code_fffffff0080aeb5c:
// 0xfffffff0080aeb5c: b.gt #0xfffffff0080aeb64
b.gt _n51_wifi_shim_code_fffffff0080aeb64
.globl _n51_wifi_shim_code_fffffff0080aeb60
_n51_wifi_shim_code_fffffff0080aeb60:
// 0xfffffff0080aeb60: stp w9, w8, [x0, #0xb0]
stp w9, w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aeb64
_n51_wifi_shim_code_fffffff0080aeb64:
// 0xfffffff0080aeb64: mov w0, #0
mov w0, #0
.globl _n51_wifi_shim_code_fffffff0080aeb68
_n51_wifi_shim_code_fffffff0080aeb68:
// 0xfffffff0080aeb68: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aeb6c
_n51_wifi_shim_code_fffffff0080aeb6c:
// 0xfffffff0080aeb6c: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080aeb70
_n51_wifi_shim_code_fffffff0080aeb70:
// 0xfffffff0080aeb70: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aeb74
_n51_wifi_shim_code_fffffff0080aeb74:
// 0xfffffff0080aeb74: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080aeb78
_n51_wifi_shim_code_fffffff0080aeb78:
// 0xfffffff0080aeb78: mov x19, x1
mov x19, x1
.globl _n51_wifi_shim_code_fffffff0080aeb7c
_n51_wifi_shim_code_fffffff0080aeb7c:
// 0xfffffff0080aeb7c: mov x20, x0
mov x20, x0
.globl _n51_wifi_shim_code_fffffff0080aeb80
_n51_wifi_shim_code_fffffff0080aeb80:
// 0xfffffff0080aeb80: mov x0, x1
mov x0, x1
.globl _n51_wifi_shim_code_fffffff0080aeb84
_n51_wifi_shim_code_fffffff0080aeb84:
// 0xfffffff0080aeb84: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_shim_code_fffffff0080aeb88
_n51_wifi_shim_code_fffffff0080aeb88:
// 0xfffffff0080aeb88: ldr w8, [x20, #0xb8]
ldr w8, [x20, #0xb8]
.globl _n51_wifi_shim_code_fffffff0080aeb8c
_n51_wifi_shim_code_fffffff0080aeb8c:
// 0xfffffff0080aeb8c: cbz w8, #0xfffffff0080aebb4
cbz w8, _n51_wifi_shim_code_fffffff0080aebb4
.globl _n51_wifi_shim_code_fffffff0080aeb90
_n51_wifi_shim_code_fffffff0080aeb90:
// 0xfffffff0080aeb90: ldr x0, [x20, #0xa0]
ldr x0, [x20, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080aeb94
_n51_wifi_shim_code_fffffff0080aeb94:
// 0xfffffff0080aeb94: cbz x0, #0xfffffff0080aebb4
cbz x0, _n51_wifi_shim_code_fffffff0080aebb4
.globl _n51_wifi_shim_code_fffffff0080aeb98
_n51_wifi_shim_code_fffffff0080aeb98:
// 0xfffffff0080aeb98: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aeb9c
_n51_wifi_shim_code_fffffff0080aeb9c:
// 0xfffffff0080aeb9c: ldr x3, [x8, #0x100]
// IOCommandGate: virtual slot 32 -> 33
ldr x3, [x8, #264]
.globl _n51_wifi_shim_code_fffffff0080aeba0
_n51_wifi_shim_code_fffffff0080aeba0:
// 0xfffffff0080aeba0: mov w2, #0
mov w2, #0
.globl _n51_wifi_shim_code_fffffff0080aeba4
_n51_wifi_shim_code_fffffff0080aeba4:
// 0xfffffff0080aeba4: mov x1, x19
mov x1, x19
.globl _n51_wifi_shim_code_fffffff0080aeba8
_n51_wifi_shim_code_fffffff0080aeba8:
// 0xfffffff0080aeba8: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aebac
_n51_wifi_shim_code_fffffff0080aebac:
// 0xfffffff0080aebac: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080aebb0
_n51_wifi_shim_code_fffffff0080aebb0:
// 0xfffffff0080aebb0: br x3
br x3
.globl _n51_wifi_shim_code_fffffff0080aebb4
_n51_wifi_shim_code_fffffff0080aebb4:
// 0xfffffff0080aebb4: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aebb8
_n51_wifi_shim_code_fffffff0080aebb8:
// 0xfffffff0080aebb8: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080aebbc
_n51_wifi_shim_code_fffffff0080aebbc:
// 0xfffffff0080aebbc: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aebc0
_n51_wifi_shim_code_fffffff0080aebc0:
// 0xfffffff0080aebc0: add x1, x0, #0xbc
add x1, x0, #0xbc
.globl _n51_wifi_shim_code_fffffff0080aebc4
_n51_wifi_shim_code_fffffff0080aebc4:
// 0xfffffff0080aebc4: b #0xfffffff0080aeb6c
b _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080aebc8
_n51_wifi_shim_code_fffffff0080aebc8:
// 0xfffffff0080aebc8: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080aebcc
_n51_wifi_shim_code_fffffff0080aebcc:
// 0xfffffff0080aebcc: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aebd0
_n51_wifi_shim_code_fffffff0080aebd0:
// 0xfffffff0080aebd0: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080aebd4
_n51_wifi_shim_code_fffffff0080aebd4:
// 0xfffffff0080aebd4: mov x20, x1
mov x20, x1
.globl _n51_wifi_shim_code_fffffff0080aebd8
_n51_wifi_shim_code_fffffff0080aebd8:
// 0xfffffff0080aebd8: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080aebdc
_n51_wifi_shim_code_fffffff0080aebdc:
// 0xfffffff0080aebdc: add x1, x0, #0xc0
add x1, x0, #0xc0
.globl _n51_wifi_shim_code_fffffff0080aebe0
_n51_wifi_shim_code_fffffff0080aebe0:
// 0xfffffff0080aebe0: bl #0xfffffff0080aeb6c
bl _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080aebe4
_n51_wifi_shim_code_fffffff0080aebe4:
// 0xfffffff0080aebe4: mov w8, #0x2ed
mov w8, #0x2ed
.globl _n51_wifi_shim_code_fffffff0080aebe8
_n51_wifi_shim_code_fffffff0080aebe8:
// 0xfffffff0080aebe8: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080aebec
_n51_wifi_shim_code_fffffff0080aebec:
// 0xfffffff0080aebec: cmp w20, w8
cmp w20, w8
.globl _n51_wifi_shim_code_fffffff0080aebf0
_n51_wifi_shim_code_fffffff0080aebf0:
// 0xfffffff0080aebf0: b.ne #0xfffffff0080aec2c
b.ne _n51_wifi_shim_code_fffffff0080aec2c
.globl _n51_wifi_shim_code_fffffff0080aebf4
_n51_wifi_shim_code_fffffff0080aebf4:
// 0xfffffff0080aebf4: ldr w8, [x19, #0xb0]
ldr w8, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aebf8
_n51_wifi_shim_code_fffffff0080aebf8:
// 0xfffffff0080aebf8: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080aebfc
_n51_wifi_shim_code_fffffff0080aebfc:
// 0xfffffff0080aebfc: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080aec00
_n51_wifi_shim_code_fffffff0080aec00:
// 0xfffffff0080aec00: b.hi #0xfffffff0080aec2c
b.hi _n51_wifi_shim_code_fffffff0080aec2c
.globl _n51_wifi_shim_code_fffffff0080aec04
_n51_wifi_shim_code_fffffff0080aec04:
// 0xfffffff0080aec04: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080aec08
_n51_wifi_shim_code_fffffff0080aec08:
// 0xfffffff0080aec08: cbz w8, #0xfffffff0080aec2c
cbz w8, _n51_wifi_shim_code_fffffff0080aec2c
.globl _n51_wifi_shim_code_fffffff0080aec0c
_n51_wifi_shim_code_fffffff0080aec0c:
// 0xfffffff0080aec0c: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080aec10
_n51_wifi_shim_code_fffffff0080aec10:
// 0xfffffff0080aec10: cbz x0, #0xfffffff0080aec2c
cbz x0, _n51_wifi_shim_code_fffffff0080aec2c
.globl _n51_wifi_shim_code_fffffff0080aec14
_n51_wifi_shim_code_fffffff0080aec14:
// 0xfffffff0080aec14: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aec18
_n51_wifi_shim_code_fffffff0080aec18:
// 0xfffffff0080aec18: ldr x2, [x8, #0x138]
// IOUSBHostPipe: virtual slot 39 -> 42
ldr x2, [x8, #N51_SHIM_PIPE_OFFSET(6)]
.globl _n51_wifi_shim_code_fffffff0080aec1c
_n51_wifi_shim_code_fffffff0080aec1c:
// 0xfffffff0080aec1c: mov w1, #1
mov w1, #1
.globl _n51_wifi_shim_code_fffffff0080aec20
_n51_wifi_shim_code_fffffff0080aec20:
// 0xfffffff0080aec20: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aec24
_n51_wifi_shim_code_fffffff0080aec24:
// 0xfffffff0080aec24: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080aec28
_n51_wifi_shim_code_fffffff0080aec28:
// 0xfffffff0080aec28: br x2
br x2
.globl _n51_wifi_shim_code_fffffff0080aec2c
_n51_wifi_shim_code_fffffff0080aec2c:
// 0xfffffff0080aec2c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aec30
_n51_wifi_shim_code_fffffff0080aec30:
// 0xfffffff0080aec30: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080aec34
_n51_wifi_shim_code_fffffff0080aec34:
// 0xfffffff0080aec34: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aec38
_n51_wifi_shim_code_fffffff0080aec38:
// 0xfffffff0080aec38: udf #0
udf #0
.globl _n51_wifi_shim_code_fffffff0080aec3c
_n51_wifi_shim_code_fffffff0080aec3c:
// 0xfffffff0080aec3c: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080aec40
_n51_wifi_shim_code_fffffff0080aec40:
// 0xfffffff0080aec40: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aec44
_n51_wifi_shim_code_fffffff0080aec44:
// 0xfffffff0080aec44: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080aec48
_n51_wifi_shim_code_fffffff0080aec48:
// 0xfffffff0080aec48: mov x20, x1
mov x20, x1
.globl _n51_wifi_shim_code_fffffff0080aec4c
_n51_wifi_shim_code_fffffff0080aec4c:
// 0xfffffff0080aec4c: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080aec50
_n51_wifi_shim_code_fffffff0080aec50:
// 0xfffffff0080aec50: add x1, x0, #0xc4
add x1, x0, #0xc4
.globl _n51_wifi_shim_code_fffffff0080aec54
_n51_wifi_shim_code_fffffff0080aec54:
// 0xfffffff0080aec54: bl #0xfffffff0080aeb6c
bl _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080aec58
_n51_wifi_shim_code_fffffff0080aec58:
// 0xfffffff0080aec58: mov w8, #0x2ed
mov w8, #0x2ed
.globl _n51_wifi_shim_code_fffffff0080aec5c
_n51_wifi_shim_code_fffffff0080aec5c:
// 0xfffffff0080aec5c: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080aec60
_n51_wifi_shim_code_fffffff0080aec60:
// 0xfffffff0080aec60: cmp w20, w8
cmp w20, w8
.globl _n51_wifi_shim_code_fffffff0080aec64
_n51_wifi_shim_code_fffffff0080aec64:
// 0xfffffff0080aec64: b.ne #0xfffffff0080aeca0
b.ne _n51_wifi_shim_code_fffffff0080aeca0
.globl _n51_wifi_shim_code_fffffff0080aec68
_n51_wifi_shim_code_fffffff0080aec68:
// 0xfffffff0080aec68: ldr w8, [x19, #0xb0]
ldr w8, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aec6c
_n51_wifi_shim_code_fffffff0080aec6c:
// 0xfffffff0080aec6c: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080aec70
_n51_wifi_shim_code_fffffff0080aec70:
// 0xfffffff0080aec70: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080aec74
_n51_wifi_shim_code_fffffff0080aec74:
// 0xfffffff0080aec74: b.hi #0xfffffff0080aeca0
b.hi _n51_wifi_shim_code_fffffff0080aeca0
.globl _n51_wifi_shim_code_fffffff0080aec78
_n51_wifi_shim_code_fffffff0080aec78:
// 0xfffffff0080aec78: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080aec7c
_n51_wifi_shim_code_fffffff0080aec7c:
// 0xfffffff0080aec7c: cbz w8, #0xfffffff0080aeca0
cbz w8, _n51_wifi_shim_code_fffffff0080aeca0
.globl _n51_wifi_shim_code_fffffff0080aec80
_n51_wifi_shim_code_fffffff0080aec80:
// 0xfffffff0080aec80: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080aec84
_n51_wifi_shim_code_fffffff0080aec84:
// 0xfffffff0080aec84: cbz x0, #0xfffffff0080aeca0
cbz x0, _n51_wifi_shim_code_fffffff0080aeca0
.globl _n51_wifi_shim_code_fffffff0080aec88
_n51_wifi_shim_code_fffffff0080aec88:
// 0xfffffff0080aec88: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aec8c
_n51_wifi_shim_code_fffffff0080aec8c:
// 0xfffffff0080aec8c: ldr x2, [x8, #0x138]
// IOUSBHostPipe: virtual slot 39 -> 42
ldr x2, [x8, #N51_SHIM_PIPE_OFFSET(6)]
.globl _n51_wifi_shim_code_fffffff0080aec90
_n51_wifi_shim_code_fffffff0080aec90:
// 0xfffffff0080aec90: mov w1, #1
mov w1, #1
.globl _n51_wifi_shim_code_fffffff0080aec94
_n51_wifi_shim_code_fffffff0080aec94:
// 0xfffffff0080aec94: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aec98
_n51_wifi_shim_code_fffffff0080aec98:
// 0xfffffff0080aec98: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080aec9c
_n51_wifi_shim_code_fffffff0080aec9c:
// 0xfffffff0080aec9c: br x2
br x2
.globl _n51_wifi_shim_code_fffffff0080aeca0
_n51_wifi_shim_code_fffffff0080aeca0:
// 0xfffffff0080aeca0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aeca4
_n51_wifi_shim_code_fffffff0080aeca4:
// 0xfffffff0080aeca4: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080aeca8
_n51_wifi_shim_code_fffffff0080aeca8:
// 0xfffffff0080aeca8: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aecac
_n51_wifi_shim_code_fffffff0080aecac:
// 0xfffffff0080aecac: udf #0
udf #0
.globl _n51_wifi_shim_code_fffffff0080aecb0
_n51_wifi_shim_code_fffffff0080aecb0:
// 0xfffffff0080aecb0: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_shim_code_fffffff0080aecb4
_n51_wifi_shim_code_fffffff0080aecb4:
// 0xfffffff0080aecb4: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aecb8
_n51_wifi_shim_code_fffffff0080aecb8:
// 0xfffffff0080aecb8: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_shim_code_fffffff0080aecbc
_n51_wifi_shim_code_fffffff0080aecbc:
// 0xfffffff0080aecbc: mov x20, x1
mov x20, x1
.globl _n51_wifi_shim_code_fffffff0080aecc0
_n51_wifi_shim_code_fffffff0080aecc0:
// 0xfffffff0080aecc0: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080aecc4
_n51_wifi_shim_code_fffffff0080aecc4:
// 0xfffffff0080aecc4: add x1, x0, #0xc8
add x1, x0, #0xc8
.globl _n51_wifi_shim_code_fffffff0080aecc8
_n51_wifi_shim_code_fffffff0080aecc8:
// 0xfffffff0080aecc8: bl #0xfffffff0080aeb6c
bl _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080aeccc
_n51_wifi_shim_code_fffffff0080aeccc:
// 0xfffffff0080aeccc: mov w8, #0x2ed
mov w8, #0x2ed
.globl _n51_wifi_shim_code_fffffff0080aecd0
_n51_wifi_shim_code_fffffff0080aecd0:
// 0xfffffff0080aecd0: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080aecd4
_n51_wifi_shim_code_fffffff0080aecd4:
// 0xfffffff0080aecd4: cmp w20, w8
cmp w20, w8
.globl _n51_wifi_shim_code_fffffff0080aecd8
_n51_wifi_shim_code_fffffff0080aecd8:
// 0xfffffff0080aecd8: b.ne #0xfffffff0080aed14
b.ne _n51_wifi_shim_code_fffffff0080aed14
.globl _n51_wifi_shim_code_fffffff0080aecdc
_n51_wifi_shim_code_fffffff0080aecdc:
// 0xfffffff0080aecdc: ldr w8, [x19, #0xb0]
ldr w8, [x19, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aece0
_n51_wifi_shim_code_fffffff0080aece0:
// 0xfffffff0080aece0: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080aece4
_n51_wifi_shim_code_fffffff0080aece4:
// 0xfffffff0080aece4: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080aece8
_n51_wifi_shim_code_fffffff0080aece8:
// 0xfffffff0080aece8: b.hi #0xfffffff0080aed14
b.hi _n51_wifi_shim_code_fffffff0080aed14
.globl _n51_wifi_shim_code_fffffff0080aecec
_n51_wifi_shim_code_fffffff0080aecec:
// 0xfffffff0080aecec: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080aecf0
_n51_wifi_shim_code_fffffff0080aecf0:
// 0xfffffff0080aecf0: cbz w8, #0xfffffff0080aed14
cbz w8, _n51_wifi_shim_code_fffffff0080aed14
.globl _n51_wifi_shim_code_fffffff0080aecf4
_n51_wifi_shim_code_fffffff0080aecf4:
// 0xfffffff0080aecf4: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080aecf8
_n51_wifi_shim_code_fffffff0080aecf8:
// 0xfffffff0080aecf8: cbz x0, #0xfffffff0080aed14
cbz x0, _n51_wifi_shim_code_fffffff0080aed14
.globl _n51_wifi_shim_code_fffffff0080aecfc
_n51_wifi_shim_code_fffffff0080aecfc:
// 0xfffffff0080aecfc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aed00
_n51_wifi_shim_code_fffffff0080aed00:
// 0xfffffff0080aed00: ldr x2, [x8, #0x138]
// IOUSBHostPipe: virtual slot 39 -> 42
ldr x2, [x8, #N51_SHIM_PIPE_OFFSET(6)]
.globl _n51_wifi_shim_code_fffffff0080aed04
_n51_wifi_shim_code_fffffff0080aed04:
// 0xfffffff0080aed04: mov w1, #1
mov w1, #1
.globl _n51_wifi_shim_code_fffffff0080aed08
_n51_wifi_shim_code_fffffff0080aed08:
// 0xfffffff0080aed08: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aed0c
_n51_wifi_shim_code_fffffff0080aed0c:
// 0xfffffff0080aed0c: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080aed10
_n51_wifi_shim_code_fffffff0080aed10:
// 0xfffffff0080aed10: br x2
br x2
.globl _n51_wifi_shim_code_fffffff0080aed14
_n51_wifi_shim_code_fffffff0080aed14:
// 0xfffffff0080aed14: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aed18
_n51_wifi_shim_code_fffffff0080aed18:
// 0xfffffff0080aed18: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_shim_code_fffffff0080aed1c
_n51_wifi_shim_code_fffffff0080aed1c:
// 0xfffffff0080aed1c: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aed20
_n51_wifi_shim_code_fffffff0080aed20:
// 0xfffffff0080aed20: udf #0
udf #0
.globl _n51_wifi_shim_code_fffffff0080aed24
_n51_wifi_shim_code_fffffff0080aed24:
// 0xfffffff0080aed24: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_shim_code_fffffff0080aed28
_n51_wifi_shim_code_fffffff0080aed28:
// 0xfffffff0080aed28: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aed2c
_n51_wifi_shim_code_fffffff0080aed2c:
// 0xfffffff0080aed2c: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aed30
_n51_wifi_shim_code_fffffff0080aed30:
// 0xfffffff0080aed30: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080aed34
_n51_wifi_shim_code_fffffff0080aed34:
// 0xfffffff0080aed34: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080aed38
_n51_wifi_shim_code_fffffff0080aed38:
// 0xfffffff0080aed38: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_shim_code_fffffff0080aed3c
_n51_wifi_shim_code_fffffff0080aed3c:
// 0xfffffff0080aed3c: mov w22, #0x8301
mov w22, #0x8301
.globl _n51_wifi_shim_code_fffffff0080aed40
_n51_wifi_shim_code_fffffff0080aed40:
// 0xfffffff0080aed40: movk w22, #0xe3ff, lsl #16
movk w22, #0xe3ff, lsl #16
.globl _n51_wifi_shim_code_fffffff0080aed44
_n51_wifi_shim_code_fffffff0080aed44:
// 0xfffffff0080aed44: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aed48
_n51_wifi_shim_code_fffffff0080aed48:
// 0xfffffff0080aed48: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080aed4c
_n51_wifi_shim_code_fffffff0080aed4c:
// 0xfffffff0080aed4c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080aed50
_n51_wifi_shim_code_fffffff0080aed50:
// 0xfffffff0080aed50: b.hi #0xfffffff0080aedf4
b.hi _n51_wifi_shim_code_fffffff0080aedf4
.globl _n51_wifi_shim_code_fffffff0080aed54
_n51_wifi_shim_code_fffffff0080aed54:
// 0xfffffff0080aed54: mov x21, x2
mov x21, x2
.globl _n51_wifi_shim_code_fffffff0080aed58
_n51_wifi_shim_code_fffffff0080aed58:
// 0xfffffff0080aed58: mov x23, x1
mov x23, x1
.globl _n51_wifi_shim_code_fffffff0080aed5c
_n51_wifi_shim_code_fffffff0080aed5c:
// 0xfffffff0080aed5c: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080aed60
_n51_wifi_shim_code_fffffff0080aed60:
// 0xfffffff0080aed60: add x20, x0, #0xbc
add x20, x0, #0xbc
.globl _n51_wifi_shim_code_fffffff0080aed64
_n51_wifi_shim_code_fffffff0080aed64:
// 0xfffffff0080aed64: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080aed68
_n51_wifi_shim_code_fffffff0080aed68:
// 0xfffffff0080aed68: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080aed6c
_n51_wifi_shim_code_fffffff0080aed6c:
// 0xfffffff0080aed6c: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080aed70
_n51_wifi_shim_code_fffffff0080aed70:
// 0xfffffff0080aed70: cbz w8, #0xfffffff0080aede8
cbz w8, _n51_wifi_shim_code_fffffff0080aede8
.globl _n51_wifi_shim_code_fffffff0080aed74
_n51_wifi_shim_code_fffffff0080aed74:
// 0xfffffff0080aed74: ldrb w8, [x23]
ldrb w8, [x23]
.globl _n51_wifi_shim_code_fffffff0080aed78
_n51_wifi_shim_code_fffffff0080aed78:
// 0xfffffff0080aed78: strb w8, [sp, #8]
strb w8, [sp, #8]
.globl _n51_wifi_shim_code_fffffff0080aed7c
_n51_wifi_shim_code_fffffff0080aed7c:
// 0xfffffff0080aed7c: ldrb w8, [x23, #1]
ldrb w8, [x23, #1]
.globl _n51_wifi_shim_code_fffffff0080aed80
_n51_wifi_shim_code_fffffff0080aed80:
// 0xfffffff0080aed80: strb w8, [sp, #9]
strb w8, [sp, #9]
.globl _n51_wifi_shim_code_fffffff0080aed84
_n51_wifi_shim_code_fffffff0080aed84:
// 0xfffffff0080aed84: ldrh w8, [x23, #2]
ldrh w8, [x23, #2]
.globl _n51_wifi_shim_code_fffffff0080aed88
_n51_wifi_shim_code_fffffff0080aed88:
// 0xfffffff0080aed88: strh w8, [sp, #0xa]
strh w8, [sp, #0xa]
.globl _n51_wifi_shim_code_fffffff0080aed8c
_n51_wifi_shim_code_fffffff0080aed8c:
// 0xfffffff0080aed8c: ldrh w8, [x23, #4]
ldrh w8, [x23, #4]
.globl _n51_wifi_shim_code_fffffff0080aed90
_n51_wifi_shim_code_fffffff0080aed90:
// 0xfffffff0080aed90: strh w8, [sp, #0xc]
strh w8, [sp, #0xc]
.globl _n51_wifi_shim_code_fffffff0080aed94
_n51_wifi_shim_code_fffffff0080aed94:
// 0xfffffff0080aed94: ldrh w8, [x23, #6]
ldrh w8, [x23, #6]
.globl _n51_wifi_shim_code_fffffff0080aed98
_n51_wifi_shim_code_fffffff0080aed98:
// 0xfffffff0080aed98: strh w8, [sp, #0xe]
strh w8, [sp, #0xe]
.globl _n51_wifi_shim_code_fffffff0080aed9c
_n51_wifi_shim_code_fffffff0080aed9c:
// 0xfffffff0080aed9c: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080aeda0
_n51_wifi_shim_code_fffffff0080aeda0:
// 0xfffffff0080aeda0: ldr x2, [x23, #8]
ldr x2, [x23, #8]
.globl _n51_wifi_shim_code_fffffff0080aeda4
_n51_wifi_shim_code_fffffff0080aeda4:
// 0xfffffff0080aeda4: cbz x21, #0xfffffff0080aedcc
cbz x21, _n51_wifi_shim_code_fffffff0080aedcc
.globl _n51_wifi_shim_code_fffffff0080aeda8
_n51_wifi_shim_code_fffffff0080aeda8:
// 0xfffffff0080aeda8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aedac
_n51_wifi_shim_code_fffffff0080aedac:
// 0xfffffff0080aedac: ldr x8, [x8, #0x590]
// IOUSBHostInterface: virtual slot 178 -> 179
ldr x8, [x8, #1432]
.globl _n51_wifi_shim_code_fffffff0080aedb0
_n51_wifi_shim_code_fffffff0080aedb0:
// 0xfffffff0080aedb0: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_shim_code_fffffff0080aedb4
_n51_wifi_shim_code_fffffff0080aedb4:
// 0xfffffff0080aedb4: mov w4, #0
mov w4, #0
.globl _n51_wifi_shim_code_fffffff0080aedb8
_n51_wifi_shim_code_fffffff0080aedb8:
// 0xfffffff0080aedb8: mov x3, x21
mov x3, x21
.globl _n51_wifi_shim_code_fffffff0080aedbc
_n51_wifi_shim_code_fffffff0080aedbc:
// 0xfffffff0080aedbc: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aedc0
_n51_wifi_shim_code_fffffff0080aedc0:
// 0xfffffff0080aedc0: mov x22, x0
mov x22, x0
.globl _n51_wifi_shim_code_fffffff0080aedc4
_n51_wifi_shim_code_fffffff0080aedc4:
// 0xfffffff0080aedc4: cbnz w0, #0xfffffff0080aede8
cbnz w0, _n51_wifi_shim_code_fffffff0080aede8
.globl _n51_wifi_shim_code_fffffff0080aedc8
_n51_wifi_shim_code_fffffff0080aedc8:
// 0xfffffff0080aedc8: b #0xfffffff0080aedf4
b _n51_wifi_shim_code_fffffff0080aedf4
.globl _n51_wifi_shim_code_fffffff0080aedcc
_n51_wifi_shim_code_fffffff0080aedcc:
// 0xfffffff0080aedcc: add x3, x23, #0x10
add x3, x23, #0x10
.globl _n51_wifi_shim_code_fffffff0080aedd0
_n51_wifi_shim_code_fffffff0080aedd0:
// 0xfffffff0080aedd0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aedd4
_n51_wifi_shim_code_fffffff0080aedd4:
// 0xfffffff0080aedd4: ldr x8, [x8, #0x5a0]
// IOUSBHostInterface: virtual slot 180 -> 181
ldr x8, [x8, #1448]
.globl _n51_wifi_shim_code_fffffff0080aedd8
_n51_wifi_shim_code_fffffff0080aedd8:
// 0xfffffff0080aedd8: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_shim_code_fffffff0080aeddc
_n51_wifi_shim_code_fffffff0080aeddc:
// 0xfffffff0080aeddc: mov w4, #0
mov w4, #0
.globl _n51_wifi_shim_code_fffffff0080aede0
_n51_wifi_shim_code_fffffff0080aede0:
// 0xfffffff0080aede0: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aede4
_n51_wifi_shim_code_fffffff0080aede4:
// 0xfffffff0080aede4: mov x22, x0
mov x22, x0
.globl _n51_wifi_shim_code_fffffff0080aede8
_n51_wifi_shim_code_fffffff0080aede8:
// 0xfffffff0080aede8: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080aedec
_n51_wifi_shim_code_fffffff0080aedec:
// 0xfffffff0080aedec: mov x1, x20
mov x1, x20
.globl _n51_wifi_shim_code_fffffff0080aedf0
_n51_wifi_shim_code_fffffff0080aedf0:
// 0xfffffff0080aedf0: bl #0xfffffff0080aeb6c
bl _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080aedf4
_n51_wifi_shim_code_fffffff0080aedf4:
// 0xfffffff0080aedf4: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080aedf8
_n51_wifi_shim_code_fffffff0080aedf8:
// 0xfffffff0080aedf8: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080aedfc
_n51_wifi_shim_code_fffffff0080aedfc:
// 0xfffffff0080aedfc: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080aee00
_n51_wifi_shim_code_fffffff0080aee00:
// 0xfffffff0080aee00: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aee04
_n51_wifi_shim_code_fffffff0080aee04:
// 0xfffffff0080aee04: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aee08
_n51_wifi_shim_code_fffffff0080aee08:
// 0xfffffff0080aee08: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_shim_code_fffffff0080aee0c
_n51_wifi_shim_code_fffffff0080aee0c:
// 0xfffffff0080aee0c: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aee10
_n51_wifi_shim_code_fffffff0080aee10:
// 0xfffffff0080aee10: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_shim_code_fffffff0080aee14
_n51_wifi_shim_code_fffffff0080aee14:
// 0xfffffff0080aee14: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aee18
_n51_wifi_shim_code_fffffff0080aee18:
// 0xfffffff0080aee18: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aee1c
_n51_wifi_shim_code_fffffff0080aee1c:
// 0xfffffff0080aee1c: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080aee20
_n51_wifi_shim_code_fffffff0080aee20:
// 0xfffffff0080aee20: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080aee24
_n51_wifi_shim_code_fffffff0080aee24:
// 0xfffffff0080aee24: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_shim_code_fffffff0080aee28
_n51_wifi_shim_code_fffffff0080aee28:
// 0xfffffff0080aee28: mov w22, #0x8301
mov w22, #0x8301
.globl _n51_wifi_shim_code_fffffff0080aee2c
_n51_wifi_shim_code_fffffff0080aee2c:
// 0xfffffff0080aee2c: movk w22, #0xe3ff, lsl #16
movk w22, #0xe3ff, lsl #16
.globl _n51_wifi_shim_code_fffffff0080aee30
_n51_wifi_shim_code_fffffff0080aee30:
// 0xfffffff0080aee30: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aee34
_n51_wifi_shim_code_fffffff0080aee34:
// 0xfffffff0080aee34: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080aee38
_n51_wifi_shim_code_fffffff0080aee38:
// 0xfffffff0080aee38: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080aee3c
_n51_wifi_shim_code_fffffff0080aee3c:
// 0xfffffff0080aee3c: b.hi #0xfffffff0080aeee0
b.hi _n51_wifi_shim_code_fffffff0080aeee0
.globl _n51_wifi_shim_code_fffffff0080aee40
_n51_wifi_shim_code_fffffff0080aee40:
// 0xfffffff0080aee40: mov x21, x2
mov x21, x2
.globl _n51_wifi_shim_code_fffffff0080aee44
_n51_wifi_shim_code_fffffff0080aee44:
// 0xfffffff0080aee44: mov x23, x1
mov x23, x1
.globl _n51_wifi_shim_code_fffffff0080aee48
_n51_wifi_shim_code_fffffff0080aee48:
// 0xfffffff0080aee48: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080aee4c
_n51_wifi_shim_code_fffffff0080aee4c:
// 0xfffffff0080aee4c: add x20, x0, #0xbc
add x20, x0, #0xbc
.globl _n51_wifi_shim_code_fffffff0080aee50
_n51_wifi_shim_code_fffffff0080aee50:
// 0xfffffff0080aee50: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080aee54
_n51_wifi_shim_code_fffffff0080aee54:
// 0xfffffff0080aee54: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080aee58
_n51_wifi_shim_code_fffffff0080aee58:
// 0xfffffff0080aee58: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080aee5c
_n51_wifi_shim_code_fffffff0080aee5c:
// 0xfffffff0080aee5c: cbz w8, #0xfffffff0080aeed4
cbz w8, _n51_wifi_shim_code_fffffff0080aeed4
.globl _n51_wifi_shim_code_fffffff0080aee60
_n51_wifi_shim_code_fffffff0080aee60:
// 0xfffffff0080aee60: ldrb w8, [x23]
ldrb w8, [x23]
.globl _n51_wifi_shim_code_fffffff0080aee64
_n51_wifi_shim_code_fffffff0080aee64:
// 0xfffffff0080aee64: strb w8, [sp, #8]
strb w8, [sp, #8]
.globl _n51_wifi_shim_code_fffffff0080aee68
_n51_wifi_shim_code_fffffff0080aee68:
// 0xfffffff0080aee68: ldrb w8, [x23, #1]
ldrb w8, [x23, #1]
.globl _n51_wifi_shim_code_fffffff0080aee6c
_n51_wifi_shim_code_fffffff0080aee6c:
// 0xfffffff0080aee6c: strb w8, [sp, #9]
strb w8, [sp, #9]
.globl _n51_wifi_shim_code_fffffff0080aee70
_n51_wifi_shim_code_fffffff0080aee70:
// 0xfffffff0080aee70: ldrh w8, [x23, #2]
ldrh w8, [x23, #2]
.globl _n51_wifi_shim_code_fffffff0080aee74
_n51_wifi_shim_code_fffffff0080aee74:
// 0xfffffff0080aee74: strh w8, [sp, #0xa]
strh w8, [sp, #0xa]
.globl _n51_wifi_shim_code_fffffff0080aee78
_n51_wifi_shim_code_fffffff0080aee78:
// 0xfffffff0080aee78: ldrh w8, [x23, #4]
ldrh w8, [x23, #4]
.globl _n51_wifi_shim_code_fffffff0080aee7c
_n51_wifi_shim_code_fffffff0080aee7c:
// 0xfffffff0080aee7c: strh w8, [sp, #0xc]
strh w8, [sp, #0xc]
.globl _n51_wifi_shim_code_fffffff0080aee80
_n51_wifi_shim_code_fffffff0080aee80:
// 0xfffffff0080aee80: ldrh w8, [x23, #6]
ldrh w8, [x23, #6]
.globl _n51_wifi_shim_code_fffffff0080aee84
_n51_wifi_shim_code_fffffff0080aee84:
// 0xfffffff0080aee84: strh w8, [sp, #0xe]
strh w8, [sp, #0xe]
.globl _n51_wifi_shim_code_fffffff0080aee88
_n51_wifi_shim_code_fffffff0080aee88:
// 0xfffffff0080aee88: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080aee8c
_n51_wifi_shim_code_fffffff0080aee8c:
// 0xfffffff0080aee8c: ldr x2, [x23, #8]
ldr x2, [x23, #8]
.globl _n51_wifi_shim_code_fffffff0080aee90
_n51_wifi_shim_code_fffffff0080aee90:
// 0xfffffff0080aee90: cbz x21, #0xfffffff0080aeeb8
cbz x21, _n51_wifi_shim_code_fffffff0080aeeb8
.globl _n51_wifi_shim_code_fffffff0080aee94
_n51_wifi_shim_code_fffffff0080aee94:
// 0xfffffff0080aee94: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aee98
_n51_wifi_shim_code_fffffff0080aee98:
// 0xfffffff0080aee98: ldr x8, [x8, #0x598]
// IOUSBHostInterface: virtual slot 179 -> 180
ldr x8, [x8, #1440]
.globl _n51_wifi_shim_code_fffffff0080aee9c
_n51_wifi_shim_code_fffffff0080aee9c:
// 0xfffffff0080aee9c: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_shim_code_fffffff0080aeea0
_n51_wifi_shim_code_fffffff0080aeea0:
// 0xfffffff0080aeea0: mov w4, #0
mov w4, #0
.globl _n51_wifi_shim_code_fffffff0080aeea4
_n51_wifi_shim_code_fffffff0080aeea4:
// 0xfffffff0080aeea4: mov x3, x21
mov x3, x21
.globl _n51_wifi_shim_code_fffffff0080aeea8
_n51_wifi_shim_code_fffffff0080aeea8:
// 0xfffffff0080aeea8: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aeeac
_n51_wifi_shim_code_fffffff0080aeeac:
// 0xfffffff0080aeeac: mov x22, x0
mov x22, x0
.globl _n51_wifi_shim_code_fffffff0080aeeb0
_n51_wifi_shim_code_fffffff0080aeeb0:
// 0xfffffff0080aeeb0: cbnz w0, #0xfffffff0080aeed4
cbnz w0, _n51_wifi_shim_code_fffffff0080aeed4
.globl _n51_wifi_shim_code_fffffff0080aeeb4
_n51_wifi_shim_code_fffffff0080aeeb4:
// 0xfffffff0080aeeb4: b #0xfffffff0080aeee0
b _n51_wifi_shim_code_fffffff0080aeee0
.globl _n51_wifi_shim_code_fffffff0080aeeb8
_n51_wifi_shim_code_fffffff0080aeeb8:
// 0xfffffff0080aeeb8: add x3, x23, #0x10
add x3, x23, #0x10
.globl _n51_wifi_shim_code_fffffff0080aeebc
_n51_wifi_shim_code_fffffff0080aeebc:
// 0xfffffff0080aeebc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aeec0
_n51_wifi_shim_code_fffffff0080aeec0:
// 0xfffffff0080aeec0: ldr x8, [x8, #0x5a8]
// IOUSBHostInterface: virtual slot 181 -> 182
ldr x8, [x8, #1456]
.globl _n51_wifi_shim_code_fffffff0080aeec4
_n51_wifi_shim_code_fffffff0080aeec4:
// 0xfffffff0080aeec4: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_shim_code_fffffff0080aeec8
_n51_wifi_shim_code_fffffff0080aeec8:
// 0xfffffff0080aeec8: mov w4, #0
mov w4, #0
.globl _n51_wifi_shim_code_fffffff0080aeecc
_n51_wifi_shim_code_fffffff0080aeecc:
// 0xfffffff0080aeecc: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aeed0
_n51_wifi_shim_code_fffffff0080aeed0:
// 0xfffffff0080aeed0: mov x22, x0
mov x22, x0
.globl _n51_wifi_shim_code_fffffff0080aeed4
_n51_wifi_shim_code_fffffff0080aeed4:
// 0xfffffff0080aeed4: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080aeed8
_n51_wifi_shim_code_fffffff0080aeed8:
// 0xfffffff0080aeed8: mov x1, x20
mov x1, x20
.globl _n51_wifi_shim_code_fffffff0080aeedc
_n51_wifi_shim_code_fffffff0080aeedc:
// 0xfffffff0080aeedc: bl #0xfffffff0080aeb6c
bl _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080aeee0
_n51_wifi_shim_code_fffffff0080aeee0:
// 0xfffffff0080aeee0: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080aeee4
_n51_wifi_shim_code_fffffff0080aeee4:
// 0xfffffff0080aeee4: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080aeee8
_n51_wifi_shim_code_fffffff0080aeee8:
// 0xfffffff0080aeee8: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080aeeec
_n51_wifi_shim_code_fffffff0080aeeec:
// 0xfffffff0080aeeec: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aeef0
_n51_wifi_shim_code_fffffff0080aeef0:
// 0xfffffff0080aeef0: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aeef4
_n51_wifi_shim_code_fffffff0080aeef4:
// 0xfffffff0080aeef4: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_shim_code_fffffff0080aeef8
_n51_wifi_shim_code_fffffff0080aeef8:
// 0xfffffff0080aeef8: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aeefc
_n51_wifi_shim_code_fffffff0080aeefc:
// 0xfffffff0080aeefc: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_shim_code_fffffff0080aef00
_n51_wifi_shim_code_fffffff0080aef00:
// 0xfffffff0080aef00: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aef04
_n51_wifi_shim_code_fffffff0080aef04:
// 0xfffffff0080aef04: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aef08
_n51_wifi_shim_code_fffffff0080aef08:
// 0xfffffff0080aef08: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080aef0c
_n51_wifi_shim_code_fffffff0080aef0c:
// 0xfffffff0080aef0c: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080aef10
_n51_wifi_shim_code_fffffff0080aef10:
// 0xfffffff0080aef10: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_shim_code_fffffff0080aef14
_n51_wifi_shim_code_fffffff0080aef14:
// 0xfffffff0080aef14: mov w23, #0x8301
mov w23, #0x8301
.globl _n51_wifi_shim_code_fffffff0080aef18
_n51_wifi_shim_code_fffffff0080aef18:
// 0xfffffff0080aef18: movk w23, #0xe3ff, lsl #16
movk w23, #0xe3ff, lsl #16
.globl _n51_wifi_shim_code_fffffff0080aef1c
_n51_wifi_shim_code_fffffff0080aef1c:
// 0xfffffff0080aef1c: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080aef20
_n51_wifi_shim_code_fffffff0080aef20:
// 0xfffffff0080aef20: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080aef24
_n51_wifi_shim_code_fffffff0080aef24:
// 0xfffffff0080aef24: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080aef28
_n51_wifi_shim_code_fffffff0080aef28:
// 0xfffffff0080aef28: b.hi #0xfffffff0080aefd0
b.hi _n51_wifi_shim_code_fffffff0080aefd0
.globl _n51_wifi_shim_code_fffffff0080aef2c
_n51_wifi_shim_code_fffffff0080aef2c:
// 0xfffffff0080aef2c: mov x22, x4
mov x22, x4
.globl _n51_wifi_shim_code_fffffff0080aef30
_n51_wifi_shim_code_fffffff0080aef30:
// 0xfffffff0080aef30: mov x21, x3
mov x21, x3
.globl _n51_wifi_shim_code_fffffff0080aef34
_n51_wifi_shim_code_fffffff0080aef34:
// 0xfffffff0080aef34: mov x24, x1
mov x24, x1
.globl _n51_wifi_shim_code_fffffff0080aef38
_n51_wifi_shim_code_fffffff0080aef38:
// 0xfffffff0080aef38: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080aef3c
_n51_wifi_shim_code_fffffff0080aef3c:
// 0xfffffff0080aef3c: add x20, x0, #0xbc
add x20, x0, #0xbc
.globl _n51_wifi_shim_code_fffffff0080aef40
_n51_wifi_shim_code_fffffff0080aef40:
// 0xfffffff0080aef40: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080aef44
_n51_wifi_shim_code_fffffff0080aef44:
// 0xfffffff0080aef44: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080aef48
_n51_wifi_shim_code_fffffff0080aef48:
// 0xfffffff0080aef48: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080aef4c
_n51_wifi_shim_code_fffffff0080aef4c:
// 0xfffffff0080aef4c: cbz w8, #0xfffffff0080aefc4
cbz w8, _n51_wifi_shim_code_fffffff0080aefc4
.globl _n51_wifi_shim_code_fffffff0080aef50
_n51_wifi_shim_code_fffffff0080aef50:
// 0xfffffff0080aef50: ldrb w8, [x24]
ldrb w8, [x24]
.globl _n51_wifi_shim_code_fffffff0080aef54
_n51_wifi_shim_code_fffffff0080aef54:
// 0xfffffff0080aef54: strb w8, [sp, #8]
strb w8, [sp, #8]
.globl _n51_wifi_shim_code_fffffff0080aef58
_n51_wifi_shim_code_fffffff0080aef58:
// 0xfffffff0080aef58: ldrb w8, [x24, #1]
ldrb w8, [x24, #1]
.globl _n51_wifi_shim_code_fffffff0080aef5c
_n51_wifi_shim_code_fffffff0080aef5c:
// 0xfffffff0080aef5c: strb w8, [sp, #9]
strb w8, [sp, #9]
.globl _n51_wifi_shim_code_fffffff0080aef60
_n51_wifi_shim_code_fffffff0080aef60:
// 0xfffffff0080aef60: ldrh w8, [x24, #2]
ldrh w8, [x24, #2]
.globl _n51_wifi_shim_code_fffffff0080aef64
_n51_wifi_shim_code_fffffff0080aef64:
// 0xfffffff0080aef64: strh w8, [sp, #0xa]
strh w8, [sp, #0xa]
.globl _n51_wifi_shim_code_fffffff0080aef68
_n51_wifi_shim_code_fffffff0080aef68:
// 0xfffffff0080aef68: ldrh w8, [x24, #4]
ldrh w8, [x24, #4]
.globl _n51_wifi_shim_code_fffffff0080aef6c
_n51_wifi_shim_code_fffffff0080aef6c:
// 0xfffffff0080aef6c: strh w8, [sp, #0xc]
strh w8, [sp, #0xc]
.globl _n51_wifi_shim_code_fffffff0080aef70
_n51_wifi_shim_code_fffffff0080aef70:
// 0xfffffff0080aef70: ldrh w8, [x24, #6]
ldrh w8, [x24, #6]
.globl _n51_wifi_shim_code_fffffff0080aef74
_n51_wifi_shim_code_fffffff0080aef74:
// 0xfffffff0080aef74: strh w8, [sp, #0xe]
strh w8, [sp, #0xe]
.globl _n51_wifi_shim_code_fffffff0080aef78
_n51_wifi_shim_code_fffffff0080aef78:
// 0xfffffff0080aef78: ldr x0, [x19, #0x90]
ldr x0, [x19, #0x90]
.globl _n51_wifi_shim_code_fffffff0080aef7c
_n51_wifi_shim_code_fffffff0080aef7c:
// 0xfffffff0080aef7c: ldr x2, [x24, #8]
ldr x2, [x24, #8]
.globl _n51_wifi_shim_code_fffffff0080aef80
_n51_wifi_shim_code_fffffff0080aef80:
// 0xfffffff0080aef80: cbz x22, #0xfffffff0080aefa8
cbz x22, _n51_wifi_shim_code_fffffff0080aefa8
.globl _n51_wifi_shim_code_fffffff0080aef84
_n51_wifi_shim_code_fffffff0080aef84:
// 0xfffffff0080aef84: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aef88
_n51_wifi_shim_code_fffffff0080aef88:
// 0xfffffff0080aef88: ldr x8, [x8, #0x598]
// IOUSBHostInterface: virtual slot 179 -> 180
ldr x8, [x8, #1440]
.globl _n51_wifi_shim_code_fffffff0080aef8c
_n51_wifi_shim_code_fffffff0080aef8c:
// 0xfffffff0080aef8c: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_shim_code_fffffff0080aef90
_n51_wifi_shim_code_fffffff0080aef90:
// 0xfffffff0080aef90: mov x4, x21
mov x4, x21
.globl _n51_wifi_shim_code_fffffff0080aef94
_n51_wifi_shim_code_fffffff0080aef94:
// 0xfffffff0080aef94: mov x3, x22
mov x3, x22
.globl _n51_wifi_shim_code_fffffff0080aef98
_n51_wifi_shim_code_fffffff0080aef98:
// 0xfffffff0080aef98: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aef9c
_n51_wifi_shim_code_fffffff0080aef9c:
// 0xfffffff0080aef9c: mov x23, x0
mov x23, x0
.globl _n51_wifi_shim_code_fffffff0080aefa0
_n51_wifi_shim_code_fffffff0080aefa0:
// 0xfffffff0080aefa0: cbnz w0, #0xfffffff0080aefc4
cbnz w0, _n51_wifi_shim_code_fffffff0080aefc4
.globl _n51_wifi_shim_code_fffffff0080aefa4
_n51_wifi_shim_code_fffffff0080aefa4:
// 0xfffffff0080aefa4: b #0xfffffff0080aefd0
b _n51_wifi_shim_code_fffffff0080aefd0
.globl _n51_wifi_shim_code_fffffff0080aefa8
_n51_wifi_shim_code_fffffff0080aefa8:
// 0xfffffff0080aefa8: add x3, x24, #0x10
add x3, x24, #0x10
.globl _n51_wifi_shim_code_fffffff0080aefac
_n51_wifi_shim_code_fffffff0080aefac:
// 0xfffffff0080aefac: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080aefb0
_n51_wifi_shim_code_fffffff0080aefb0:
// 0xfffffff0080aefb0: ldr x8, [x8, #0x5a8]
// IOUSBHostInterface: virtual slot 181 -> 182
ldr x8, [x8, #1456]
.globl _n51_wifi_shim_code_fffffff0080aefb4
_n51_wifi_shim_code_fffffff0080aefb4:
// 0xfffffff0080aefb4: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_shim_code_fffffff0080aefb8
_n51_wifi_shim_code_fffffff0080aefb8:
// 0xfffffff0080aefb8: mov x4, x21
mov x4, x21
.globl _n51_wifi_shim_code_fffffff0080aefbc
_n51_wifi_shim_code_fffffff0080aefbc:
// 0xfffffff0080aefbc: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080aefc0
_n51_wifi_shim_code_fffffff0080aefc0:
// 0xfffffff0080aefc0: mov x23, x0
mov x23, x0
.globl _n51_wifi_shim_code_fffffff0080aefc4
_n51_wifi_shim_code_fffffff0080aefc4:
// 0xfffffff0080aefc4: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080aefc8
_n51_wifi_shim_code_fffffff0080aefc8:
// 0xfffffff0080aefc8: mov x1, x20
mov x1, x20
.globl _n51_wifi_shim_code_fffffff0080aefcc
_n51_wifi_shim_code_fffffff0080aefcc:
// 0xfffffff0080aefcc: bl #0xfffffff0080aeb6c
bl _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080aefd0
_n51_wifi_shim_code_fffffff0080aefd0:
// 0xfffffff0080aefd0: mov x0, x23
mov x0, x23
.globl _n51_wifi_shim_code_fffffff0080aefd4
_n51_wifi_shim_code_fffffff0080aefd4:
// 0xfffffff0080aefd4: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080aefd8
_n51_wifi_shim_code_fffffff0080aefd8:
// 0xfffffff0080aefd8: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080aefdc
_n51_wifi_shim_code_fffffff0080aefdc:
// 0xfffffff0080aefdc: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aefe0
_n51_wifi_shim_code_fffffff0080aefe0:
// 0xfffffff0080aefe0: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aefe4
_n51_wifi_shim_code_fffffff0080aefe4:
// 0xfffffff0080aefe4: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_shim_code_fffffff0080aefe8
_n51_wifi_shim_code_fffffff0080aefe8:
// 0xfffffff0080aefe8: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080aefec
_n51_wifi_shim_code_fffffff0080aefec:
// 0xfffffff0080aefec: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_shim_code_fffffff0080aeff0
_n51_wifi_shim_code_fffffff0080aeff0:
// 0xfffffff0080aeff0: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080aeff4
_n51_wifi_shim_code_fffffff0080aeff4:
// 0xfffffff0080aeff4: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080aeff8
_n51_wifi_shim_code_fffffff0080aeff8:
// 0xfffffff0080aeff8: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080aeffc
_n51_wifi_shim_code_fffffff0080aeffc:
// 0xfffffff0080aeffc: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_shim_code_fffffff0080af000
_n51_wifi_shim_code_fffffff0080af000:
// 0xfffffff0080af000: mov w21, #0x8301
mov w21, #0x8301
.globl _n51_wifi_shim_code_fffffff0080af004
_n51_wifi_shim_code_fffffff0080af004:
// 0xfffffff0080af004: movk w21, #0xe3ff, lsl #16
movk w21, #0xe3ff, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af008
_n51_wifi_shim_code_fffffff0080af008:
// 0xfffffff0080af008: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af00c
_n51_wifi_shim_code_fffffff0080af00c:
// 0xfffffff0080af00c: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080af010
_n51_wifi_shim_code_fffffff0080af010:
// 0xfffffff0080af010: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080af014
_n51_wifi_shim_code_fffffff0080af014:
// 0xfffffff0080af014: b.hi #0xfffffff0080af0d8
b.hi _n51_wifi_shim_code_fffffff0080af0d8
.globl _n51_wifi_shim_code_fffffff0080af018
_n51_wifi_shim_code_fffffff0080af018:
// 0xfffffff0080af018: mov x20, x2
mov x20, x2
.globl _n51_wifi_shim_code_fffffff0080af01c
_n51_wifi_shim_code_fffffff0080af01c:
// 0xfffffff0080af01c: mov x22, x1
mov x22, x1
.globl _n51_wifi_shim_code_fffffff0080af020
_n51_wifi_shim_code_fffffff0080af020:
// 0xfffffff0080af020: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080af024
_n51_wifi_shim_code_fffffff0080af024:
// 0xfffffff0080af024: add x24, x0, #0xc4
add x24, x0, #0xc4
.globl _n51_wifi_shim_code_fffffff0080af028
_n51_wifi_shim_code_fffffff0080af028:
// 0xfffffff0080af028: mov x0, x24
mov x0, x24
.globl _n51_wifi_shim_code_fffffff0080af02c
_n51_wifi_shim_code_fffffff0080af02c:
// 0xfffffff0080af02c: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080af030
_n51_wifi_shim_code_fffffff0080af030:
// 0xfffffff0080af030: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080af034
_n51_wifi_shim_code_fffffff0080af034:
// 0xfffffff0080af034: cbz w8, #0xfffffff0080af0cc
cbz w8, _n51_wifi_shim_code_fffffff0080af0cc
.globl _n51_wifi_shim_code_fffffff0080af038
_n51_wifi_shim_code_fffffff0080af038:
// 0xfffffff0080af038: ldr x23, [x19, #0xd8]
ldr x23, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080af03c
_n51_wifi_shim_code_fffffff0080af03c:
// 0xfffffff0080af03c: cbz x23, #0xfffffff0080af0cc
cbz x23, _n51_wifi_shim_code_fffffff0080af0cc
.globl _n51_wifi_shim_code_fffffff0080af040
_n51_wifi_shim_code_fffffff0080af040:
// 0xfffffff0080af040: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_shim_code_fffffff0080af044
_n51_wifi_shim_code_fffffff0080af044:
// 0xfffffff0080af044: ldr x8, [x8, #0xa8]
// IOMemoryDescriptor: virtual slot 21 -> 22
ldr x8, [x8, #176]
.globl _n51_wifi_shim_code_fffffff0080af048
_n51_wifi_shim_code_fffffff0080af048:
// 0xfffffff0080af048: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080af04c
_n51_wifi_shim_code_fffffff0080af04c:
// 0xfffffff0080af04c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af050
_n51_wifi_shim_code_fffffff0080af050:
// 0xfffffff0080af050: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_shim_code_fffffff0080af054
_n51_wifi_shim_code_fffffff0080af054:
// 0xfffffff0080af054: ldr x8, [x8, #0xf0]
// IOUSBHostPipe: async transfer, virtual slot 30 -> 31
ldr x8, [x8, #N51_SHIM_PIPE_OFFSET(-5)]
.globl _n51_wifi_shim_code_fffffff0080af058
_n51_wifi_shim_code_fffffff0080af058:
// 0xfffffff0080af058: mov x2, x0
mov x2, x0
.globl _n51_wifi_shim_code_fffffff0080af05c
_n51_wifi_shim_code_fffffff0080af05c:
// 0xfffffff0080af05c: mov w4, #0
mov w4, #0
.globl _n51_wifi_shim_code_fffffff0080af060
_n51_wifi_shim_code_fffffff0080af060:
// 0xfffffff0080af060: mov x0, x23
mov x0, x23
.globl _n51_wifi_shim_code_fffffff0080af064
_n51_wifi_shim_code_fffffff0080af064:
// 0xfffffff0080af064: mov x1, x22
mov x1, x22
.globl _n51_wifi_shim_code_fffffff0080af068
_n51_wifi_shim_code_fffffff0080af068:
// 0xfffffff0080af068: mov x3, x20
mov x3, x20
.globl _n51_wifi_shim_code_fffffff0080af06c
_n51_wifi_shim_code_fffffff0080af06c:
// 0xfffffff0080af06c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af070
_n51_wifi_shim_code_fffffff0080af070:
// 0xfffffff0080af070: mov x22, x0
mov x22, x0
.globl _n51_wifi_shim_code_fffffff0080af074
_n51_wifi_shim_code_fffffff0080af074:
// 0xfffffff0080af074: cbz x20, #0xfffffff0080af080
cbz x20, _n51_wifi_shim_code_fffffff0080af080
.globl _n51_wifi_shim_code_fffffff0080af078
_n51_wifi_shim_code_fffffff0080af078:
// 0xfffffff0080af078: mov w21, #0
mov w21, #0
.globl _n51_wifi_shim_code_fffffff0080af07c
_n51_wifi_shim_code_fffffff0080af07c:
// 0xfffffff0080af07c: cbz w22, #0xfffffff0080af0d8
cbz w22, _n51_wifi_shim_code_fffffff0080af0d8
.globl _n51_wifi_shim_code_fffffff0080af080
_n51_wifi_shim_code_fffffff0080af080:
// 0xfffffff0080af080: mov w20, #0x5000
mov w20, #0x5000
.globl _n51_wifi_shim_code_fffffff0080af084
_n51_wifi_shim_code_fffffff0080af084:
// 0xfffffff0080af084: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af088
_n51_wifi_shim_code_fffffff0080af088:
// 0xfffffff0080af088: mov x1, x22
mov x1, x22
.globl _n51_wifi_shim_code_fffffff0080af08c
_n51_wifi_shim_code_fffffff0080af08c:
// 0xfffffff0080af08c: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af090
_n51_wifi_shim_code_fffffff0080af090:
// 0xfffffff0080af090: bl #0xfffffff0080aec3c
bl _n51_wifi_shim_code_fffffff0080aec3c
.globl _n51_wifi_shim_code_fffffff0080af094
_n51_wifi_shim_code_fffffff0080af094:
// 0xfffffff0080af094: mov x21, x22
mov x21, x22
.globl _n51_wifi_shim_code_fffffff0080af098
_n51_wifi_shim_code_fffffff0080af098:
// 0xfffffff0080af098: cmp w22, w20
cmp w22, w20
.globl _n51_wifi_shim_code_fffffff0080af09c
_n51_wifi_shim_code_fffffff0080af09c:
// 0xfffffff0080af09c: b.ne #0xfffffff0080af0d8
b.ne _n51_wifi_shim_code_fffffff0080af0d8
.globl _n51_wifi_shim_code_fffffff0080af0a0
_n51_wifi_shim_code_fffffff0080af0a0:
// 0xfffffff0080af0a0: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080af0a4
_n51_wifi_shim_code_fffffff0080af0a4:
// 0xfffffff0080af0a4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af0a8
_n51_wifi_shim_code_fffffff0080af0a8:
// 0xfffffff0080af0a8: ldr x8, [x8, #0xa0]
// IOUSBHostPipe: virtual slot 20 -> 21
ldr x8, [x8, #168]
.globl _n51_wifi_shim_code_fffffff0080af0ac
_n51_wifi_shim_code_fffffff0080af0ac:
// 0xfffffff0080af0ac: mov w2, #0x2eb
mov w2, #0x2eb
.globl _n51_wifi_shim_code_fffffff0080af0b0
_n51_wifi_shim_code_fffffff0080af0b0:
// 0xfffffff0080af0b0: movk w2, #0xe000, lsl #16
movk w2, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af0b4
_n51_wifi_shim_code_fffffff0080af0b4:
// 0xfffffff0080af0b4: mov w1, #0
mov w1, #0
.globl _n51_wifi_shim_code_fffffff0080af0b8
_n51_wifi_shim_code_fffffff0080af0b8:
// 0xfffffff0080af0b8: mov x3, #0
mov x3, #0
.globl _n51_wifi_shim_code_fffffff0080af0bc
_n51_wifi_shim_code_fffffff0080af0bc:
// 0xfffffff0080af0bc: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af0c0
_n51_wifi_shim_code_fffffff0080af0c0:
// 0xfffffff0080af0c0: mov w21, #0x5000
mov w21, #0x5000
.globl _n51_wifi_shim_code_fffffff0080af0c4
_n51_wifi_shim_code_fffffff0080af0c4:
// 0xfffffff0080af0c4: movk w21, #0xe000, lsl #16
movk w21, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af0c8
_n51_wifi_shim_code_fffffff0080af0c8:
// 0xfffffff0080af0c8: b #0xfffffff0080af0d8
b _n51_wifi_shim_code_fffffff0080af0d8
.globl _n51_wifi_shim_code_fffffff0080af0cc
_n51_wifi_shim_code_fffffff0080af0cc:
// 0xfffffff0080af0cc: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af0d0
_n51_wifi_shim_code_fffffff0080af0d0:
// 0xfffffff0080af0d0: mov x1, x24
mov x1, x24
.globl _n51_wifi_shim_code_fffffff0080af0d4
_n51_wifi_shim_code_fffffff0080af0d4:
// 0xfffffff0080af0d4: bl #0xfffffff0080aeb6c
bl _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080af0d8
_n51_wifi_shim_code_fffffff0080af0d8:
// 0xfffffff0080af0d8: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080af0dc
_n51_wifi_shim_code_fffffff0080af0dc:
// 0xfffffff0080af0dc: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080af0e0
_n51_wifi_shim_code_fffffff0080af0e0:
// 0xfffffff0080af0e0: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af0e4
_n51_wifi_shim_code_fffffff0080af0e4:
// 0xfffffff0080af0e4: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af0e8
_n51_wifi_shim_code_fffffff0080af0e8:
// 0xfffffff0080af0e8: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_shim_code_fffffff0080af0ec
_n51_wifi_shim_code_fffffff0080af0ec:
// 0xfffffff0080af0ec: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af0f0
_n51_wifi_shim_code_fffffff0080af0f0:
// 0xfffffff0080af0f0: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_shim_code_fffffff0080af0f4
_n51_wifi_shim_code_fffffff0080af0f4:
// 0xfffffff0080af0f4: stp x26, x25, [sp, #0x10]
stp x26, x25, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af0f8
_n51_wifi_shim_code_fffffff0080af0f8:
// 0xfffffff0080af0f8: stp x24, x23, [sp, #0x20]
stp x24, x23, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af0fc
_n51_wifi_shim_code_fffffff0080af0fc:
// 0xfffffff0080af0fc: stp x22, x21, [sp, #0x30]
stp x22, x21, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080af100
_n51_wifi_shim_code_fffffff0080af100:
// 0xfffffff0080af100: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080af104
_n51_wifi_shim_code_fffffff0080af104:
// 0xfffffff0080af104: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_shim_code_fffffff0080af108
_n51_wifi_shim_code_fffffff0080af108:
// 0xfffffff0080af108: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_shim_code_fffffff0080af10c
_n51_wifi_shim_code_fffffff0080af10c:
// 0xfffffff0080af10c: mov w20, #0x8301
mov w20, #0x8301
.globl _n51_wifi_shim_code_fffffff0080af110
_n51_wifi_shim_code_fffffff0080af110:
// 0xfffffff0080af110: movk w20, #0xe3ff, lsl #16
movk w20, #0xe3ff, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af114
_n51_wifi_shim_code_fffffff0080af114:
// 0xfffffff0080af114: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af118
_n51_wifi_shim_code_fffffff0080af118:
// 0xfffffff0080af118: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080af11c
_n51_wifi_shim_code_fffffff0080af11c:
// 0xfffffff0080af11c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080af120
_n51_wifi_shim_code_fffffff0080af120:
// 0xfffffff0080af120: b.hi #0xfffffff0080af1d0
b.hi _n51_wifi_shim_code_fffffff0080af1d0
.globl _n51_wifi_shim_code_fffffff0080af124
_n51_wifi_shim_code_fffffff0080af124:
// 0xfffffff0080af124: mov x24, x5
mov x24, x5
.globl _n51_wifi_shim_code_fffffff0080af128
_n51_wifi_shim_code_fffffff0080af128:
// 0xfffffff0080af128: mov x23, x4
mov x23, x4
.globl _n51_wifi_shim_code_fffffff0080af12c
_n51_wifi_shim_code_fffffff0080af12c:
// 0xfffffff0080af12c: mov x22, x3
mov x22, x3
.globl _n51_wifi_shim_code_fffffff0080af130
_n51_wifi_shim_code_fffffff0080af130:
// 0xfffffff0080af130: mov x21, x1
mov x21, x1
.globl _n51_wifi_shim_code_fffffff0080af134
_n51_wifi_shim_code_fffffff0080af134:
// 0xfffffff0080af134: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080af138
_n51_wifi_shim_code_fffffff0080af138:
// 0xfffffff0080af138: add x25, x0, #0xc8
add x25, x0, #0xc8
.globl _n51_wifi_shim_code_fffffff0080af13c
_n51_wifi_shim_code_fffffff0080af13c:
// 0xfffffff0080af13c: mov x0, x25
mov x0, x25
.globl _n51_wifi_shim_code_fffffff0080af140
_n51_wifi_shim_code_fffffff0080af140:
// 0xfffffff0080af140: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080af144
_n51_wifi_shim_code_fffffff0080af144:
// 0xfffffff0080af144: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080af148
_n51_wifi_shim_code_fffffff0080af148:
// 0xfffffff0080af148: cbz w8, #0xfffffff0080af180
cbz w8, _n51_wifi_shim_code_fffffff0080af180
.globl _n51_wifi_shim_code_fffffff0080af14c
_n51_wifi_shim_code_fffffff0080af14c:
// 0xfffffff0080af14c: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080af150
_n51_wifi_shim_code_fffffff0080af150:
// 0xfffffff0080af150: cbz x0, #0xfffffff0080af180
cbz x0, _n51_wifi_shim_code_fffffff0080af180
.globl _n51_wifi_shim_code_fffffff0080af154
_n51_wifi_shim_code_fffffff0080af154:
// 0xfffffff0080af154: cbz x24, #0xfffffff0080af190
cbz x24, _n51_wifi_shim_code_fffffff0080af190
.globl _n51_wifi_shim_code_fffffff0080af158
_n51_wifi_shim_code_fffffff0080af158:
// 0xfffffff0080af158: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af15c
_n51_wifi_shim_code_fffffff0080af15c:
// 0xfffffff0080af15c: ldr x8, [x8, #0xf0]
// IOUSBHostPipe: async transfer, virtual slot 30 -> 31
ldr x8, [x8, #N51_SHIM_PIPE_OFFSET(-5)]
.globl _n51_wifi_shim_code_fffffff0080af160
_n51_wifi_shim_code_fffffff0080af160:
// 0xfffffff0080af160: mov x2, x23
mov x2, x23
.globl _n51_wifi_shim_code_fffffff0080af164
_n51_wifi_shim_code_fffffff0080af164:
// 0xfffffff0080af164: mov x4, x22
mov x4, x22
.globl _n51_wifi_shim_code_fffffff0080af168
_n51_wifi_shim_code_fffffff0080af168:
// 0xfffffff0080af168: mov x1, x21
mov x1, x21
.globl _n51_wifi_shim_code_fffffff0080af16c
_n51_wifi_shim_code_fffffff0080af16c:
// 0xfffffff0080af16c: mov x3, x24
mov x3, x24
.globl _n51_wifi_shim_code_fffffff0080af170
_n51_wifi_shim_code_fffffff0080af170:
// 0xfffffff0080af170: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af174
_n51_wifi_shim_code_fffffff0080af174:
// 0xfffffff0080af174: mov x20, x0
mov x20, x0
.globl _n51_wifi_shim_code_fffffff0080af178
_n51_wifi_shim_code_fffffff0080af178:
// 0xfffffff0080af178: cbnz w0, #0xfffffff0080af1b4
cbnz w0, _n51_wifi_shim_code_fffffff0080af1b4
.globl _n51_wifi_shim_code_fffffff0080af17c
_n51_wifi_shim_code_fffffff0080af17c:
// 0xfffffff0080af17c: b #0xfffffff0080af1d0
b _n51_wifi_shim_code_fffffff0080af1d0
.globl _n51_wifi_shim_code_fffffff0080af180
_n51_wifi_shim_code_fffffff0080af180:
// 0xfffffff0080af180: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af184
_n51_wifi_shim_code_fffffff0080af184:
// 0xfffffff0080af184: mov x1, x25
mov x1, x25
.globl _n51_wifi_shim_code_fffffff0080af188
_n51_wifi_shim_code_fffffff0080af188:
// 0xfffffff0080af188: bl #0xfffffff0080aeb6c
bl _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080af18c
_n51_wifi_shim_code_fffffff0080af18c:
// 0xfffffff0080af18c: b #0xfffffff0080af1d0
b _n51_wifi_shim_code_fffffff0080af1d0
.globl _n51_wifi_shim_code_fffffff0080af190
_n51_wifi_shim_code_fffffff0080af190:
// 0xfffffff0080af190: str w23, [sp, #0xc]
str w23, [sp, #0xc]
.globl _n51_wifi_shim_code_fffffff0080af194
_n51_wifi_shim_code_fffffff0080af194:
// 0xfffffff0080af194: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af198
_n51_wifi_shim_code_fffffff0080af198:
// 0xfffffff0080af198: ldr x8, [x8, #0xf8]
// IOUSBHostPipe: synchronous transfer, virtual slot 31 -> 32
ldr x8, [x8, #N51_SHIM_PIPE_OFFSET(-4)]
.globl _n51_wifi_shim_code_fffffff0080af19c
_n51_wifi_shim_code_fffffff0080af19c:
// 0xfffffff0080af19c: add x3, sp, #0xc
add x3, sp, #0xc
.globl _n51_wifi_shim_code_fffffff0080af1a0
_n51_wifi_shim_code_fffffff0080af1a0:
// 0xfffffff0080af1a0: mov x2, x23
mov x2, x23
.globl _n51_wifi_shim_code_fffffff0080af1a4
_n51_wifi_shim_code_fffffff0080af1a4:
// 0xfffffff0080af1a4: mov x4, x22
mov x4, x22
.globl _n51_wifi_shim_code_fffffff0080af1a8
_n51_wifi_shim_code_fffffff0080af1a8:
// 0xfffffff0080af1a8: mov x1, x21
mov x1, x21
.globl _n51_wifi_shim_code_fffffff0080af1ac
_n51_wifi_shim_code_fffffff0080af1ac:
// 0xfffffff0080af1ac: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af1b0
_n51_wifi_shim_code_fffffff0080af1b0:
// 0xfffffff0080af1b0: mov x20, x0
mov x20, x0
.globl _n51_wifi_shim_code_fffffff0080af1b4
_n51_wifi_shim_code_fffffff0080af1b4:
// 0xfffffff0080af1b4: mov w21, #0x5000
mov w21, #0x5000
.globl _n51_wifi_shim_code_fffffff0080af1b8
_n51_wifi_shim_code_fffffff0080af1b8:
// 0xfffffff0080af1b8: movk w21, #0xe000, lsl #16
movk w21, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af1bc
_n51_wifi_shim_code_fffffff0080af1bc:
// 0xfffffff0080af1bc: mov x1, x20
mov x1, x20
.globl _n51_wifi_shim_code_fffffff0080af1c0
_n51_wifi_shim_code_fffffff0080af1c0:
// 0xfffffff0080af1c0: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af1c4
_n51_wifi_shim_code_fffffff0080af1c4:
// 0xfffffff0080af1c4: bl #0xfffffff0080aecb0
bl _n51_wifi_shim_code_fffffff0080aecb0
.globl _n51_wifi_shim_code_fffffff0080af1c8
_n51_wifi_shim_code_fffffff0080af1c8:
// 0xfffffff0080af1c8: cmp w20, w21
cmp w20, w21
.globl _n51_wifi_shim_code_fffffff0080af1cc
_n51_wifi_shim_code_fffffff0080af1cc:
// 0xfffffff0080af1cc: b.eq #0xfffffff0080af1f0
b.eq _n51_wifi_shim_code_fffffff0080af1f0
.globl _n51_wifi_shim_code_fffffff0080af1d0
_n51_wifi_shim_code_fffffff0080af1d0:
// 0xfffffff0080af1d0: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080af1d4
_n51_wifi_shim_code_fffffff0080af1d4:
// 0xfffffff0080af1d4: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_shim_code_fffffff0080af1d8
_n51_wifi_shim_code_fffffff0080af1d8:
// 0xfffffff0080af1d8: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080af1dc
_n51_wifi_shim_code_fffffff0080af1dc:
// 0xfffffff0080af1dc: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080af1e0
_n51_wifi_shim_code_fffffff0080af1e0:
// 0xfffffff0080af1e0: ldp x24, x23, [sp, #0x20]
ldp x24, x23, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af1e4
_n51_wifi_shim_code_fffffff0080af1e4:
// 0xfffffff0080af1e4: ldp x26, x25, [sp, #0x10]
ldp x26, x25, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af1e8
_n51_wifi_shim_code_fffffff0080af1e8:
// 0xfffffff0080af1e8: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_shim_code_fffffff0080af1ec
_n51_wifi_shim_code_fffffff0080af1ec:
// 0xfffffff0080af1ec: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af1f0
_n51_wifi_shim_code_fffffff0080af1f0:
// 0xfffffff0080af1f0: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080af1f4
_n51_wifi_shim_code_fffffff0080af1f4:
// 0xfffffff0080af1f4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af1f8
_n51_wifi_shim_code_fffffff0080af1f8:
// 0xfffffff0080af1f8: ldr x8, [x8, #0xa0]
// IOUSBHostPipe: virtual slot 20 -> 21
ldr x8, [x8, #168]
.globl _n51_wifi_shim_code_fffffff0080af1fc
_n51_wifi_shim_code_fffffff0080af1fc:
// 0xfffffff0080af1fc: mov w2, #0x2eb
mov w2, #0x2eb
.globl _n51_wifi_shim_code_fffffff0080af200
_n51_wifi_shim_code_fffffff0080af200:
// 0xfffffff0080af200: movk w2, #0xe000, lsl #16
movk w2, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af204
_n51_wifi_shim_code_fffffff0080af204:
// 0xfffffff0080af204: mov w1, #0
mov w1, #0
.globl _n51_wifi_shim_code_fffffff0080af208
_n51_wifi_shim_code_fffffff0080af208:
// 0xfffffff0080af208: mov x3, #0
mov x3, #0
.globl _n51_wifi_shim_code_fffffff0080af20c
_n51_wifi_shim_code_fffffff0080af20c:
// 0xfffffff0080af20c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af210
_n51_wifi_shim_code_fffffff0080af210:
// 0xfffffff0080af210: mov w20, #0x5000
mov w20, #0x5000
.globl _n51_wifi_shim_code_fffffff0080af214
_n51_wifi_shim_code_fffffff0080af214:
// 0xfffffff0080af214: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af218
_n51_wifi_shim_code_fffffff0080af218:
// 0xfffffff0080af218: b #0xfffffff0080af1d0
b _n51_wifi_shim_code_fffffff0080af1d0
.globl _n51_wifi_shim_code_fffffff0080af21c
_n51_wifi_shim_code_fffffff0080af21c:
// 0xfffffff0080af21c: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_shim_code_fffffff0080af220
_n51_wifi_shim_code_fffffff0080af220:
// 0xfffffff0080af220: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af224
_n51_wifi_shim_code_fffffff0080af224:
// 0xfffffff0080af224: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af228
_n51_wifi_shim_code_fffffff0080af228:
// 0xfffffff0080af228: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080af22c
_n51_wifi_shim_code_fffffff0080af22c:
// 0xfffffff0080af22c: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_shim_code_fffffff0080af230
_n51_wifi_shim_code_fffffff0080af230:
// 0xfffffff0080af230: mov w21, #0x8301
mov w21, #0x8301
.globl _n51_wifi_shim_code_fffffff0080af234
_n51_wifi_shim_code_fffffff0080af234:
// 0xfffffff0080af234: movk w21, #0xe3ff, lsl #16
movk w21, #0xe3ff, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af238
_n51_wifi_shim_code_fffffff0080af238:
// 0xfffffff0080af238: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af23c
_n51_wifi_shim_code_fffffff0080af23c:
// 0xfffffff0080af23c: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080af240
_n51_wifi_shim_code_fffffff0080af240:
// 0xfffffff0080af240: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080af244
_n51_wifi_shim_code_fffffff0080af244:
// 0xfffffff0080af244: b.hi #0xfffffff0080af308
b.hi _n51_wifi_shim_code_fffffff0080af308
.globl _n51_wifi_shim_code_fffffff0080af248
_n51_wifi_shim_code_fffffff0080af248:
// 0xfffffff0080af248: mov x20, x2
mov x20, x2
.globl _n51_wifi_shim_code_fffffff0080af24c
_n51_wifi_shim_code_fffffff0080af24c:
// 0xfffffff0080af24c: mov x22, x1
mov x22, x1
.globl _n51_wifi_shim_code_fffffff0080af250
_n51_wifi_shim_code_fffffff0080af250:
// 0xfffffff0080af250: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080af254
_n51_wifi_shim_code_fffffff0080af254:
// 0xfffffff0080af254: add x24, x0, #0xc0
add x24, x0, #0xc0
.globl _n51_wifi_shim_code_fffffff0080af258
_n51_wifi_shim_code_fffffff0080af258:
// 0xfffffff0080af258: mov x0, x24
mov x0, x24
.globl _n51_wifi_shim_code_fffffff0080af25c
_n51_wifi_shim_code_fffffff0080af25c:
// 0xfffffff0080af25c: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_shim_code_fffffff0080af260
_n51_wifi_shim_code_fffffff0080af260:
// 0xfffffff0080af260: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_shim_code_fffffff0080af264
_n51_wifi_shim_code_fffffff0080af264:
// 0xfffffff0080af264: cbz w8, #0xfffffff0080af2fc
cbz w8, _n51_wifi_shim_code_fffffff0080af2fc
.globl _n51_wifi_shim_code_fffffff0080af268
_n51_wifi_shim_code_fffffff0080af268:
// 0xfffffff0080af268: ldr x23, [x19, #0xd0]
ldr x23, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080af26c
_n51_wifi_shim_code_fffffff0080af26c:
// 0xfffffff0080af26c: cbz x23, #0xfffffff0080af2fc
cbz x23, _n51_wifi_shim_code_fffffff0080af2fc
.globl _n51_wifi_shim_code_fffffff0080af270
_n51_wifi_shim_code_fffffff0080af270:
// 0xfffffff0080af270: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_shim_code_fffffff0080af274
_n51_wifi_shim_code_fffffff0080af274:
// 0xfffffff0080af274: ldr x8, [x8, #0xa8]
// IOMemoryDescriptor: virtual slot 21 -> 22
ldr x8, [x8, #176]
.globl _n51_wifi_shim_code_fffffff0080af278
_n51_wifi_shim_code_fffffff0080af278:
// 0xfffffff0080af278: mov x0, x22
mov x0, x22
.globl _n51_wifi_shim_code_fffffff0080af27c
_n51_wifi_shim_code_fffffff0080af27c:
// 0xfffffff0080af27c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af280
_n51_wifi_shim_code_fffffff0080af280:
// 0xfffffff0080af280: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_shim_code_fffffff0080af284
_n51_wifi_shim_code_fffffff0080af284:
// 0xfffffff0080af284: ldr x8, [x8, #0xf0]
// IOUSBHostPipe: async transfer, virtual slot 30 -> 31
ldr x8, [x8, #N51_SHIM_PIPE_OFFSET(-5)]
.globl _n51_wifi_shim_code_fffffff0080af288
_n51_wifi_shim_code_fffffff0080af288:
// 0xfffffff0080af288: mov x2, x0
mov x2, x0
.globl _n51_wifi_shim_code_fffffff0080af28c
_n51_wifi_shim_code_fffffff0080af28c:
// 0xfffffff0080af28c: mov w4, #0
mov w4, #0
.globl _n51_wifi_shim_code_fffffff0080af290
_n51_wifi_shim_code_fffffff0080af290:
// 0xfffffff0080af290: mov x0, x23
mov x0, x23
.globl _n51_wifi_shim_code_fffffff0080af294
_n51_wifi_shim_code_fffffff0080af294:
// 0xfffffff0080af294: mov x1, x22
mov x1, x22
.globl _n51_wifi_shim_code_fffffff0080af298
_n51_wifi_shim_code_fffffff0080af298:
// 0xfffffff0080af298: mov x3, x20
mov x3, x20
.globl _n51_wifi_shim_code_fffffff0080af29c
_n51_wifi_shim_code_fffffff0080af29c:
// 0xfffffff0080af29c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af2a0
_n51_wifi_shim_code_fffffff0080af2a0:
// 0xfffffff0080af2a0: mov x22, x0
mov x22, x0
.globl _n51_wifi_shim_code_fffffff0080af2a4
_n51_wifi_shim_code_fffffff0080af2a4:
// 0xfffffff0080af2a4: cbz x20, #0xfffffff0080af2b0
cbz x20, _n51_wifi_shim_code_fffffff0080af2b0
.globl _n51_wifi_shim_code_fffffff0080af2a8
_n51_wifi_shim_code_fffffff0080af2a8:
// 0xfffffff0080af2a8: mov w21, #0
mov w21, #0
.globl _n51_wifi_shim_code_fffffff0080af2ac
_n51_wifi_shim_code_fffffff0080af2ac:
// 0xfffffff0080af2ac: cbz w22, #0xfffffff0080af308
cbz w22, _n51_wifi_shim_code_fffffff0080af308
.globl _n51_wifi_shim_code_fffffff0080af2b0
_n51_wifi_shim_code_fffffff0080af2b0:
// 0xfffffff0080af2b0: mov w20, #0x5000
mov w20, #0x5000
.globl _n51_wifi_shim_code_fffffff0080af2b4
_n51_wifi_shim_code_fffffff0080af2b4:
// 0xfffffff0080af2b4: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af2b8
_n51_wifi_shim_code_fffffff0080af2b8:
// 0xfffffff0080af2b8: mov x1, x22
mov x1, x22
.globl _n51_wifi_shim_code_fffffff0080af2bc
_n51_wifi_shim_code_fffffff0080af2bc:
// 0xfffffff0080af2bc: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af2c0
_n51_wifi_shim_code_fffffff0080af2c0:
// 0xfffffff0080af2c0: bl #0xfffffff0080aebc8
bl _n51_wifi_shim_code_fffffff0080aebc8
.globl _n51_wifi_shim_code_fffffff0080af2c4
_n51_wifi_shim_code_fffffff0080af2c4:
// 0xfffffff0080af2c4: mov x21, x22
mov x21, x22
.globl _n51_wifi_shim_code_fffffff0080af2c8
_n51_wifi_shim_code_fffffff0080af2c8:
// 0xfffffff0080af2c8: cmp w22, w20
cmp w22, w20
.globl _n51_wifi_shim_code_fffffff0080af2cc
_n51_wifi_shim_code_fffffff0080af2cc:
// 0xfffffff0080af2cc: b.ne #0xfffffff0080af308
b.ne _n51_wifi_shim_code_fffffff0080af308
.globl _n51_wifi_shim_code_fffffff0080af2d0
_n51_wifi_shim_code_fffffff0080af2d0:
// 0xfffffff0080af2d0: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080af2d4
_n51_wifi_shim_code_fffffff0080af2d4:
// 0xfffffff0080af2d4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af2d8
_n51_wifi_shim_code_fffffff0080af2d8:
// 0xfffffff0080af2d8: ldr x8, [x8, #0xa0]
// IOUSBHostPipe: virtual slot 20 -> 21
ldr x8, [x8, #168]
.globl _n51_wifi_shim_code_fffffff0080af2dc
_n51_wifi_shim_code_fffffff0080af2dc:
// 0xfffffff0080af2dc: mov w2, #0x2eb
mov w2, #0x2eb
.globl _n51_wifi_shim_code_fffffff0080af2e0
_n51_wifi_shim_code_fffffff0080af2e0:
// 0xfffffff0080af2e0: movk w2, #0xe000, lsl #16
movk w2, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af2e4
_n51_wifi_shim_code_fffffff0080af2e4:
// 0xfffffff0080af2e4: mov w1, #0
mov w1, #0
.globl _n51_wifi_shim_code_fffffff0080af2e8
_n51_wifi_shim_code_fffffff0080af2e8:
// 0xfffffff0080af2e8: mov x3, #0
mov x3, #0
.globl _n51_wifi_shim_code_fffffff0080af2ec
_n51_wifi_shim_code_fffffff0080af2ec:
// 0xfffffff0080af2ec: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af2f0
_n51_wifi_shim_code_fffffff0080af2f0:
// 0xfffffff0080af2f0: mov w21, #0x5000
mov w21, #0x5000
.globl _n51_wifi_shim_code_fffffff0080af2f4
_n51_wifi_shim_code_fffffff0080af2f4:
// 0xfffffff0080af2f4: movk w21, #0xe000, lsl #16
movk w21, #0xe000, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af2f8
_n51_wifi_shim_code_fffffff0080af2f8:
// 0xfffffff0080af2f8: b #0xfffffff0080af308
b _n51_wifi_shim_code_fffffff0080af308
.globl _n51_wifi_shim_code_fffffff0080af2fc
_n51_wifi_shim_code_fffffff0080af2fc:
// 0xfffffff0080af2fc: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af300
_n51_wifi_shim_code_fffffff0080af300:
// 0xfffffff0080af300: mov x1, x24
mov x1, x24
.globl _n51_wifi_shim_code_fffffff0080af304
_n51_wifi_shim_code_fffffff0080af304:
// 0xfffffff0080af304: bl #0xfffffff0080aeb6c
bl _n51_wifi_shim_code_fffffff0080aeb6c
.globl _n51_wifi_shim_code_fffffff0080af308
_n51_wifi_shim_code_fffffff0080af308:
// 0xfffffff0080af308: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080af30c
_n51_wifi_shim_code_fffffff0080af30c:
// 0xfffffff0080af30c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080af310
_n51_wifi_shim_code_fffffff0080af310:
// 0xfffffff0080af310: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af314
_n51_wifi_shim_code_fffffff0080af314:
// 0xfffffff0080af314: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af318
_n51_wifi_shim_code_fffffff0080af318:
// 0xfffffff0080af318: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_shim_code_fffffff0080af31c
_n51_wifi_shim_code_fffffff0080af31c:
// 0xfffffff0080af31c: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af320
_n51_wifi_shim_code_fffffff0080af320:
// 0xfffffff0080af320: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_shim_code_fffffff0080af324
_n51_wifi_shim_code_fffffff0080af324:
// 0xfffffff0080af324: mov x29, sp
mov x29, sp
.globl _n51_wifi_shim_code_fffffff0080af328
_n51_wifi_shim_code_fffffff0080af328:
// 0xfffffff0080af328: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_shim_code_fffffff0080af32c
_n51_wifi_shim_code_fffffff0080af32c:
// 0xfffffff0080af32c: ldr x1, [x8, #0x2b8]
adrp x8, N51_WLAN_SHIM_PRODUCT_INFO@PAGE
add x8, x8, N51_WLAN_SHIM_PRODUCT_INFO@PAGEOFF
ldr x1, [x8]
.globl _n51_wifi_shim_code_fffffff0080af330
_n51_wifi_shim_code_fffffff0080af330:
// 0xfffffff0080af330: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af334
_n51_wifi_shim_code_fffffff0080af334:
// 0xfffffff0080af334: ldr x8, [x8, #0x100]
// Shim: virtual slot 32 -> 33
ldr x8, [x8, #264]
.globl _n51_wifi_shim_code_fffffff0080af338
_n51_wifi_shim_code_fffffff0080af338:
// 0xfffffff0080af338: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af33c
_n51_wifi_shim_code_fffffff0080af33c:
// 0xfffffff0080af33c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_shim_code_fffffff0080af340
_n51_wifi_shim_code_fffffff0080af340:
// 0xfffffff0080af340: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080af344
_n51_wifi_shim_code_fffffff0080af344:
// 0xfffffff0080af344: ldr x1, [x8, #0xad8]
adrp x1, __ZN12OSDictionary10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN12OSDictionary10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_shim_code_fffffff0080af348
_n51_wifi_shim_code_fffffff0080af348:
// 0xfffffff0080af348: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_shim_code_fffffff0080af34c
_n51_wifi_shim_code_fffffff0080af34c:
// 0xfffffff0080af34c: b #0xfffffff007bd8c40
b __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_shim_code_fffffff0080af350
_n51_wifi_shim_code_fffffff0080af350:
// 0xfffffff0080af350: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_shim_code_fffffff0080af354
_n51_wifi_shim_code_fffffff0080af354:
// 0xfffffff0080af354: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af358
_n51_wifi_shim_code_fffffff0080af358:
// 0xfffffff0080af358: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af35c
_n51_wifi_shim_code_fffffff0080af35c:
// 0xfffffff0080af35c: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080af360
_n51_wifi_shim_code_fffffff0080af360:
// 0xfffffff0080af360: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_shim_code_fffffff0080af364
_n51_wifi_shim_code_fffffff0080af364:
// 0xfffffff0080af364: mov x19, x4
mov x19, x4
.globl _n51_wifi_shim_code_fffffff0080af368
_n51_wifi_shim_code_fffffff0080af368:
// 0xfffffff0080af368: mov x21, x3
mov x21, x3
.globl _n51_wifi_shim_code_fffffff0080af36c
_n51_wifi_shim_code_fffffff0080af36c:
// 0xfffffff0080af36c: mov x23, x2
mov x23, x2
.globl _n51_wifi_shim_code_fffffff0080af370
_n51_wifi_shim_code_fffffff0080af370:
// 0xfffffff0080af370: mov x24, x1
mov x24, x1
.globl _n51_wifi_shim_code_fffffff0080af374
_n51_wifi_shim_code_fffffff0080af374:
// 0xfffffff0080af374: mov x22, x0
mov x22, x0
.globl _n51_wifi_shim_code_fffffff0080af378
_n51_wifi_shim_code_fffffff0080af378:
// 0xfffffff0080af378: mov w20, #0x8301
mov w20, #0x8301
.globl _n51_wifi_shim_code_fffffff0080af37c
_n51_wifi_shim_code_fffffff0080af37c:
// 0xfffffff0080af37c: movk w20, #0xe3ff, lsl #16
movk w20, #0xe3ff, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af380
_n51_wifi_shim_code_fffffff0080af380:
// 0xfffffff0080af380: ldr x0, [x0, #0x90]
ldr x0, [x0, #0x90]
.globl _n51_wifi_shim_code_fffffff0080af384
_n51_wifi_shim_code_fffffff0080af384:
// 0xfffffff0080af384: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af388
_n51_wifi_shim_code_fffffff0080af388:
// 0xfffffff0080af388: ldr x8, [x8, #0x5f8]
// IOUSBHostInterface: virtual slot 191 -> 192
ldr x8, [x8, #1536]
.globl _n51_wifi_shim_code_fffffff0080af38c
_n51_wifi_shim_code_fffffff0080af38c:
// 0xfffffff0080af38c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af390
_n51_wifi_shim_code_fffffff0080af390:
// 0xfffffff0080af390: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af394
_n51_wifi_shim_code_fffffff0080af394:
// 0xfffffff0080af394: ldr x8, [x8, #0x5e0]
// IOUSBHostDevice: virtual slot 188 -> 189
ldr x8, [x8, #1512]
.globl _n51_wifi_shim_code_fffffff0080af398
_n51_wifi_shim_code_fffffff0080af398:
// 0xfffffff0080af398: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af39c
_n51_wifi_shim_code_fffffff0080af39c:
// 0xfffffff0080af39c: ldrb w8, [x0, #7]
ldrb w8, [x0, #7]
.globl _n51_wifi_shim_code_fffffff0080af3a0
_n51_wifi_shim_code_fffffff0080af3a0:
// 0xfffffff0080af3a0: strh w8, [x24]
strh w8, [x24]
.globl _n51_wifi_shim_code_fffffff0080af3a4
_n51_wifi_shim_code_fffffff0080af3a4:
// 0xfffffff0080af3a4: ldr x0, [x22, #0xd0]
ldr x0, [x22, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080af3a8
_n51_wifi_shim_code_fffffff0080af3a8:
// 0xfffffff0080af3a8: cbz x0, #0xfffffff0080af408
cbz x0, _n51_wifi_shim_code_fffffff0080af408
.globl _n51_wifi_shim_code_fffffff0080af3ac
_n51_wifi_shim_code_fffffff0080af3ac:
// 0xfffffff0080af3ac: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af3b0
_n51_wifi_shim_code_fffffff0080af3b0:
// 0xfffffff0080af3b0: ldr x8, [x8, #0x110]
// IOUSBHostPipe: virtual slot 34 -> 37
ldr x8, [x8, #N51_SHIM_PIPE_OFFSET(1)]
.globl _n51_wifi_shim_code_fffffff0080af3b4
_n51_wifi_shim_code_fffffff0080af3b4:
// 0xfffffff0080af3b4: mov w1, #1
mov w1, #1
.globl _n51_wifi_shim_code_fffffff0080af3b8
_n51_wifi_shim_code_fffffff0080af3b8:
// 0xfffffff0080af3b8: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af3bc
_n51_wifi_shim_code_fffffff0080af3bc:
// 0xfffffff0080af3bc: ldrh w8, [x0, #4]
ldrh w8, [x0, #4]
.globl _n51_wifi_shim_code_fffffff0080af3c0
_n51_wifi_shim_code_fffffff0080af3c0:
// 0xfffffff0080af3c0: strh w8, [x23]
strh w8, [x23]
.globl _n51_wifi_shim_code_fffffff0080af3c4
_n51_wifi_shim_code_fffffff0080af3c4:
// 0xfffffff0080af3c4: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080af3c8
_n51_wifi_shim_code_fffffff0080af3c8:
// 0xfffffff0080af3c8: cbz x0, #0xfffffff0080af408
cbz x0, _n51_wifi_shim_code_fffffff0080af408
.globl _n51_wifi_shim_code_fffffff0080af3cc
_n51_wifi_shim_code_fffffff0080af3cc:
// 0xfffffff0080af3cc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af3d0
_n51_wifi_shim_code_fffffff0080af3d0:
// 0xfffffff0080af3d0: ldr x8, [x8, #0x110]
// IOUSBHostPipe: virtual slot 34 -> 37
ldr x8, [x8, #N51_SHIM_PIPE_OFFSET(1)]
.globl _n51_wifi_shim_code_fffffff0080af3d4
_n51_wifi_shim_code_fffffff0080af3d4:
// 0xfffffff0080af3d4: mov w1, #1
mov w1, #1
.globl _n51_wifi_shim_code_fffffff0080af3d8
_n51_wifi_shim_code_fffffff0080af3d8:
// 0xfffffff0080af3d8: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af3dc
_n51_wifi_shim_code_fffffff0080af3dc:
// 0xfffffff0080af3dc: ldrh w8, [x0, #4]
ldrh w8, [x0, #4]
.globl _n51_wifi_shim_code_fffffff0080af3e0
_n51_wifi_shim_code_fffffff0080af3e0:
// 0xfffffff0080af3e0: strh w8, [x21]
strh w8, [x21]
.globl _n51_wifi_shim_code_fffffff0080af3e4
_n51_wifi_shim_code_fffffff0080af3e4:
// 0xfffffff0080af3e4: ldr x0, [x22, #0xd8]
ldr x0, [x22, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080af3e8
_n51_wifi_shim_code_fffffff0080af3e8:
// 0xfffffff0080af3e8: cbz x0, #0xfffffff0080af408
cbz x0, _n51_wifi_shim_code_fffffff0080af408
.globl _n51_wifi_shim_code_fffffff0080af3ec
_n51_wifi_shim_code_fffffff0080af3ec:
// 0xfffffff0080af3ec: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af3f0
_n51_wifi_shim_code_fffffff0080af3f0:
// 0xfffffff0080af3f0: ldr x8, [x8, #0x110]
// IOUSBHostPipe: virtual slot 34 -> 37
ldr x8, [x8, #N51_SHIM_PIPE_OFFSET(1)]
.globl _n51_wifi_shim_code_fffffff0080af3f4
_n51_wifi_shim_code_fffffff0080af3f4:
// 0xfffffff0080af3f4: mov w1, #1
mov w1, #1
.globl _n51_wifi_shim_code_fffffff0080af3f8
_n51_wifi_shim_code_fffffff0080af3f8:
// 0xfffffff0080af3f8: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af3fc
_n51_wifi_shim_code_fffffff0080af3fc:
// 0xfffffff0080af3fc: mov w20, #0
mov w20, #0
.globl _n51_wifi_shim_code_fffffff0080af400
_n51_wifi_shim_code_fffffff0080af400:
// 0xfffffff0080af400: ldrh w8, [x0, #4]
ldrh w8, [x0, #4]
.globl _n51_wifi_shim_code_fffffff0080af404
_n51_wifi_shim_code_fffffff0080af404:
// 0xfffffff0080af404: strh w8, [x19]
strh w8, [x19]
.globl _n51_wifi_shim_code_fffffff0080af408
_n51_wifi_shim_code_fffffff0080af408:
// 0xfffffff0080af408: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080af40c
_n51_wifi_shim_code_fffffff0080af40c:
// 0xfffffff0080af40c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080af410
_n51_wifi_shim_code_fffffff0080af410:
// 0xfffffff0080af410: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af414
_n51_wifi_shim_code_fffffff0080af414:
// 0xfffffff0080af414: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af418
_n51_wifi_shim_code_fffffff0080af418:
// 0xfffffff0080af418: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_shim_code_fffffff0080af41c
_n51_wifi_shim_code_fffffff0080af41c:
// 0xfffffff0080af41c: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af420
_n51_wifi_shim_code_fffffff0080af420:
// 0xfffffff0080af420: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af424
_n51_wifi_shim_code_fffffff0080af424:
// 0xfffffff0080af424: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080af428
_n51_wifi_shim_code_fffffff0080af428:
// 0xfffffff0080af428: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080af42c
_n51_wifi_shim_code_fffffff0080af42c:
// 0xfffffff0080af42c: cset w0, hi
cset w0, hi
.globl _n51_wifi_shim_code_fffffff0080af430
_n51_wifi_shim_code_fffffff0080af430:
// 0xfffffff0080af430: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af434
_n51_wifi_shim_code_fffffff0080af434:
// 0xfffffff0080af434: ldrb w0, [x0, #0xb0]
ldrb w0, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af438
_n51_wifi_shim_code_fffffff0080af438:
// 0xfffffff0080af438: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af43c
_n51_wifi_shim_code_fffffff0080af43c:
// 0xfffffff0080af43c: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af440
_n51_wifi_shim_code_fffffff0080af440:
// 0xfffffff0080af440: cmp w8, #0x704
cmp w8, #0x704
.globl _n51_wifi_shim_code_fffffff0080af444
_n51_wifi_shim_code_fffffff0080af444:
// 0xfffffff0080af444: cset w0, lt
cset w0, lt
.globl _n51_wifi_shim_code_fffffff0080af448
_n51_wifi_shim_code_fffffff0080af448:
// 0xfffffff0080af448: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af44c
_n51_wifi_shim_code_fffffff0080af44c:
// 0xfffffff0080af44c: udf #0
udf #0
.globl _n51_wifi_shim_code_fffffff0080af450
_n51_wifi_shim_code_fffffff0080af450:
// 0xfffffff0080af450: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af454
_n51_wifi_shim_code_fffffff0080af454:
// 0xfffffff0080af454: cmp w8, #0xf05
cmp w8, #0xf05
.globl _n51_wifi_shim_code_fffffff0080af458
_n51_wifi_shim_code_fffffff0080af458:
// 0xfffffff0080af458: cset w0, eq
cset w0, eq
.globl _n51_wifi_shim_code_fffffff0080af45c
_n51_wifi_shim_code_fffffff0080af45c:
// 0xfffffff0080af45c: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af460
_n51_wifi_shim_code_fffffff0080af460:
// 0xfffffff0080af460: udf #0
udf #0
.globl _n51_wifi_shim_code_fffffff0080af464
_n51_wifi_shim_code_fffffff0080af464:
// 0xfffffff0080af464: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af468
_n51_wifi_shim_code_fffffff0080af468:
// 0xfffffff0080af468: and w9, w8, #0xfe
and w9, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080af46c
_n51_wifi_shim_code_fffffff0080af46c:
// 0xfffffff0080af46c: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_shim_code_fffffff0080af470
_n51_wifi_shim_code_fffffff0080af470:
// 0xfffffff0080af470: b.hi #0xfffffff0080af478
b.hi _n51_wifi_shim_code_fffffff0080af478
.globl _n51_wifi_shim_code_fffffff0080af474
_n51_wifi_shim_code_fffffff0080af474:
// 0xfffffff0080af474: stp w1, w8, [x0, #0xb0]
stp w1, w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af478
_n51_wifi_shim_code_fffffff0080af478:
// 0xfffffff0080af478: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af47c
_n51_wifi_shim_code_fffffff0080af47c:
// 0xfffffff0080af47c: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_shim_code_fffffff0080af480
_n51_wifi_shim_code_fffffff0080af480:
// 0xfffffff0080af480: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af484
_n51_wifi_shim_code_fffffff0080af484:
// 0xfffffff0080af484: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080af488
_n51_wifi_shim_code_fffffff0080af488:
// 0xfffffff0080af488: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080af48c
_n51_wifi_shim_code_fffffff0080af48c:
// 0xfffffff0080af48c: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_shim_code_fffffff0080af490
_n51_wifi_shim_code_fffffff0080af490:
// 0xfffffff0080af490: mov w19, #0x8301
mov w19, #0x8301
.globl _n51_wifi_shim_code_fffffff0080af494
_n51_wifi_shim_code_fffffff0080af494:
// 0xfffffff0080af494: movk w19, #0xe3ff, lsl #16
movk w19, #0xe3ff, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af498
_n51_wifi_shim_code_fffffff0080af498:
// 0xfffffff0080af498: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af49c
_n51_wifi_shim_code_fffffff0080af49c:
// 0xfffffff0080af49c: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080af4a0
_n51_wifi_shim_code_fffffff0080af4a0:
// 0xfffffff0080af4a0: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080af4a4
_n51_wifi_shim_code_fffffff0080af4a4:
// 0xfffffff0080af4a4: b.hi #0xfffffff0080af51c
b.hi _n51_wifi_shim_code_fffffff0080af51c
.globl _n51_wifi_shim_code_fffffff0080af4a8
_n51_wifi_shim_code_fffffff0080af4a8:
// 0xfffffff0080af4a8: mov x20, x0
mov x20, x0
.globl _n51_wifi_shim_code_fffffff0080af4ac
_n51_wifi_shim_code_fffffff0080af4ac:
// 0xfffffff0080af4ac: ldrb w8, [x0, #0x88]
ldrb w8, [x0, #0x88]
.globl _n51_wifi_shim_code_fffffff0080af4b0
_n51_wifi_shim_code_fffffff0080af4b0:
// 0xfffffff0080af4b0: cbz w8, #0xfffffff0080af504
cbz w8, _n51_wifi_shim_code_fffffff0080af504
.globl _n51_wifi_shim_code_fffffff0080af4b4
_n51_wifi_shim_code_fffffff0080af4b4:
// 0xfffffff0080af4b4: mov x21, x2
mov x21, x2
.globl _n51_wifi_shim_code_fffffff0080af4b8
_n51_wifi_shim_code_fffffff0080af4b8:
// 0xfffffff0080af4b8: ldr x0, [x20, #0x90]
ldr x0, [x20, #0x90]
.globl _n51_wifi_shim_code_fffffff0080af4bc
_n51_wifi_shim_code_fffffff0080af4bc:
// 0xfffffff0080af4bc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af4c0
_n51_wifi_shim_code_fffffff0080af4c0:
// 0xfffffff0080af4c0: ldr x8, [x8, #0x550]
// IOUSBHostInterface: virtual slot 170 -> 171
ldr x8, [x8, #1368]
.globl _n51_wifi_shim_code_fffffff0080af4c4
_n51_wifi_shim_code_fffffff0080af4c4:
// 0xfffffff0080af4c4: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af4c8
_n51_wifi_shim_code_fffffff0080af4c8:
// 0xfffffff0080af4c8: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080af4cc
_n51_wifi_shim_code_fffffff0080af4cc:
// 0xfffffff0080af4cc: ldr x0, [x20, #0xd8]
ldr x0, [x20, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080af4d0
_n51_wifi_shim_code_fffffff0080af4d0:
// 0xfffffff0080af4d0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af4d4
_n51_wifi_shim_code_fffffff0080af4d4:
// 0xfffffff0080af4d4: ldr x8, [x8, #0x128]
// IOUSBHostPipe: virtual slot 37 -> 40
ldr x8, [x8, #N51_SHIM_PIPE_OFFSET(4)]
.globl _n51_wifi_shim_code_fffffff0080af4d8
_n51_wifi_shim_code_fffffff0080af4d8:
// 0xfffffff0080af4d8: mov x1, x21
mov x1, x21
.globl _n51_wifi_shim_code_fffffff0080af4dc
_n51_wifi_shim_code_fffffff0080af4dc:
// 0xfffffff0080af4dc: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af4e0
_n51_wifi_shim_code_fffffff0080af4e0:
// 0xfffffff0080af4e0: ldr x0, [x20, #0xd0]
ldr x0, [x20, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080af4e4
_n51_wifi_shim_code_fffffff0080af4e4:
// 0xfffffff0080af4e4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af4e8
_n51_wifi_shim_code_fffffff0080af4e8:
// 0xfffffff0080af4e8: ldr x8, [x8, #0x128]
// IOUSBHostPipe: virtual slot 37 -> 40
ldr x8, [x8, #N51_SHIM_PIPE_OFFSET(4)]
.globl _n51_wifi_shim_code_fffffff0080af4ec
_n51_wifi_shim_code_fffffff0080af4ec:
// 0xfffffff0080af4ec: mov x1, x21
mov x1, x21
.globl _n51_wifi_shim_code_fffffff0080af4f0
_n51_wifi_shim_code_fffffff0080af4f0:
// 0xfffffff0080af4f0: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af4f4
_n51_wifi_shim_code_fffffff0080af4f4:
// 0xfffffff0080af4f4: cmp w19, #0
cmp w19, #0
.globl _n51_wifi_shim_code_fffffff0080af4f8
_n51_wifi_shim_code_fffffff0080af4f8:
// 0xfffffff0080af4f8: mov w8, #0x1008
mov w8, #0x1008
.globl _n51_wifi_shim_code_fffffff0080af4fc
_n51_wifi_shim_code_fffffff0080af4fc:
// 0xfffffff0080af4fc: ccmp w19, w8, #4, ne
ccmp w19, w8, #4, ne
.globl _n51_wifi_shim_code_fffffff0080af500
_n51_wifi_shim_code_fffffff0080af500:
// 0xfffffff0080af500: b.eq #0xfffffff0080af51c
b.eq _n51_wifi_shim_code_fffffff0080af51c
.globl _n51_wifi_shim_code_fffffff0080af504
_n51_wifi_shim_code_fffffff0080af504:
// 0xfffffff0080af504: ldr x21, [x20, #0xa8]
ldr x21, [x20, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080af508
_n51_wifi_shim_code_fffffff0080af508:
// 0xfffffff0080af508: cbz x21, #0xfffffff0080af51c
cbz x21, _n51_wifi_shim_code_fffffff0080af51c
.globl _n51_wifi_shim_code_fffffff0080af50c
_n51_wifi_shim_code_fffffff0080af50c:
// 0xfffffff0080af50c: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_shim_code_fffffff0080af510
_n51_wifi_shim_code_fffffff0080af510:
// 0xfffffff0080af510: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_shim_code_fffffff0080af514
_n51_wifi_shim_code_fffffff0080af514:
// 0xfffffff0080af514: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_shim_code_fffffff0080af518
_n51_wifi_shim_code_fffffff0080af518:
// 0xfffffff0080af518: b.ge #0xfffffff0080af534
b.ge _n51_wifi_shim_code_fffffff0080af534
.globl _n51_wifi_shim_code_fffffff0080af51c
_n51_wifi_shim_code_fffffff0080af51c:
// 0xfffffff0080af51c: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af520
_n51_wifi_shim_code_fffffff0080af520:
// 0xfffffff0080af520: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_shim_code_fffffff0080af524
_n51_wifi_shim_code_fffffff0080af524:
// 0xfffffff0080af524: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_shim_code_fffffff0080af528
_n51_wifi_shim_code_fffffff0080af528:
// 0xfffffff0080af528: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af52c
_n51_wifi_shim_code_fffffff0080af52c:
// 0xfffffff0080af52c: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_shim_code_fffffff0080af530
_n51_wifi_shim_code_fffffff0080af530:
// 0xfffffff0080af530: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af534
_n51_wifi_shim_code_fffffff0080af534:
// 0xfffffff0080af534: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_shim_code_fffffff0080af538
_n51_wifi_shim_code_fffffff0080af538:
// 0xfffffff0080af538: ldr x8, [x8, #0x468]
// Shim: virtual slot 141 -> 142
ldr x8, [x8, #1136]
.globl _n51_wifi_shim_code_fffffff0080af53c
_n51_wifi_shim_code_fffffff0080af53c:
// 0xfffffff0080af53c: mov x1, x19
mov x1, x19
.globl _n51_wifi_shim_code_fffffff0080af540
_n51_wifi_shim_code_fffffff0080af540:
// 0xfffffff0080af540: mov x0, x20
mov x0, x20
.globl _n51_wifi_shim_code_fffffff0080af544
_n51_wifi_shim_code_fffffff0080af544:
// 0xfffffff0080af544: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af548
_n51_wifi_shim_code_fffffff0080af548:
// 0xfffffff0080af548: stp x19, x0, [sp, #0x10]
stp x19, x0, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af54c
_n51_wifi_shim_code_fffffff0080af54c:
// 0xfffffff0080af54c: mov w8, #0x3ad
mov w8, #0x3ad
.globl _n51_wifi_shim_code_fffffff0080af550
_n51_wifi_shim_code_fffffff0080af550:
// 0xfffffff0080af550: adrp x9, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080af554
_n51_wifi_shim_code_fffffff0080af554:
// 0xfffffff0080af554: add x9, x9, #0xe14
adrp x9, L_n51_wifi_shim_string_fffffff00726de14@PAGE
add x9, x9, L_n51_wifi_shim_string_fffffff00726de14@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080af558
_n51_wifi_shim_code_fffffff0080af558:
// 0xfffffff0080af558: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_shim_code_fffffff0080af55c
_n51_wifi_shim_code_fffffff0080af55c:
// 0xfffffff0080af55c: adrp x1, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080af560
_n51_wifi_shim_code_fffffff0080af560:
// 0xfffffff0080af560: add x1, x1, #0xdd4
adrp x1, L_n51_wifi_shim_string_fffffff00726ddd4@PAGE
add x1, x1, L_n51_wifi_shim_string_fffffff00726ddd4@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080af564
_n51_wifi_shim_code_fffffff0080af564:
// 0xfffffff0080af564: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080af568
_n51_wifi_shim_code_fffffff0080af568:
// 0xfffffff0080af568: bl #0xfffffff007f69998
bl _n51_wifi_shim_native_fffffff005f568b8
.globl _n51_wifi_shim_code_fffffff0080af56c
_n51_wifi_shim_code_fffffff0080af56c:
// 0xfffffff0080af56c: b #0xfffffff0080af51c
b _n51_wifi_shim_code_fffffff0080af51c
.globl _n51_wifi_shim_code_fffffff0080af570
_n51_wifi_shim_code_fffffff0080af570:
// 0xfffffff0080af570: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_shim_code_fffffff0080af574
_n51_wifi_shim_code_fffffff0080af574:
// 0xfffffff0080af574: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af578
_n51_wifi_shim_code_fffffff0080af578:
// 0xfffffff0080af578: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af57c
_n51_wifi_shim_code_fffffff0080af57c:
// 0xfffffff0080af57c: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_shim_code_fffffff0080af580
_n51_wifi_shim_code_fffffff0080af580:
// 0xfffffff0080af580: ldr w8, [x0, #0xb0]
ldr w8, [x0, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af584
_n51_wifi_shim_code_fffffff0080af584:
// 0xfffffff0080af584: and w8, w8, #0xfe
and w8, w8, #0xfe
.globl _n51_wifi_shim_code_fffffff0080af588
_n51_wifi_shim_code_fffffff0080af588:
// 0xfffffff0080af588: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_shim_code_fffffff0080af58c
_n51_wifi_shim_code_fffffff0080af58c:
// 0xfffffff0080af58c: b.hi #0xfffffff0080af5e8
b.hi _n51_wifi_shim_code_fffffff0080af5e8
.globl _n51_wifi_shim_code_fffffff0080af590
_n51_wifi_shim_code_fffffff0080af590:
// 0xfffffff0080af590: ldrb w8, [x0, #0x88]
ldrb w8, [x0, #0x88]
.globl _n51_wifi_shim_code_fffffff0080af594
_n51_wifi_shim_code_fffffff0080af594:
// 0xfffffff0080af594: cbz w8, #0xfffffff0080af5e8
cbz w8, _n51_wifi_shim_code_fffffff0080af5e8
.globl _n51_wifi_shim_code_fffffff0080af598
_n51_wifi_shim_code_fffffff0080af598:
// 0xfffffff0080af598: ldr x21, [x0, #0xa0]
ldr x21, [x0, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080af59c
_n51_wifi_shim_code_fffffff0080af59c:
// 0xfffffff0080af59c: cbz x21, #0xfffffff0080af5e8
cbz x21, _n51_wifi_shim_code_fffffff0080af5e8
.globl _n51_wifi_shim_code_fffffff0080af5a0
_n51_wifi_shim_code_fffffff0080af5a0:
// 0xfffffff0080af5a0: mov x19, x2
mov x19, x2
.globl _n51_wifi_shim_code_fffffff0080af5a4
_n51_wifi_shim_code_fffffff0080af5a4:
// 0xfffffff0080af5a4: mov x20, x1
mov x20, x1
.globl _n51_wifi_shim_code_fffffff0080af5a8
_n51_wifi_shim_code_fffffff0080af5a8:
// 0xfffffff0080af5a8: adr x1, #0xfffffff0080af47c
adrp x1, _n51_wifi_shim_code_fffffff0080af47c@PAGE
add x1, x1, _n51_wifi_shim_code_fffffff0080af47c@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080af5ac
_n51_wifi_shim_code_fffffff0080af5ac:
// 0xfffffff0080af5ac: nop 
nop 
.globl _n51_wifi_shim_code_fffffff0080af5b0
_n51_wifi_shim_code_fffffff0080af5b0:
// 0xfffffff0080af5b0: mov x2, #0
mov x2, #0
.globl _n51_wifi_shim_code_fffffff0080af5b4
_n51_wifi_shim_code_fffffff0080af5b4:
// 0xfffffff0080af5b4: bl #0xfffffff007bd8c2c
bl N51_SHIM_MEMBER_FUNCTION
.globl _n51_wifi_shim_code_fffffff0080af5b8
_n51_wifi_shim_code_fffffff0080af5b8:
// 0xfffffff0080af5b8: mov x1, x0
mov x1, x0
.globl _n51_wifi_shim_code_fffffff0080af5bc
_n51_wifi_shim_code_fffffff0080af5bc:
// 0xfffffff0080af5bc: mov w2, w20
mov w2, w20
.globl _n51_wifi_shim_code_fffffff0080af5c0
_n51_wifi_shim_code_fffffff0080af5c0:
// 0xfffffff0080af5c0: mov w3, w19
mov w3, w19
.globl _n51_wifi_shim_code_fffffff0080af5c4
_n51_wifi_shim_code_fffffff0080af5c4:
// 0xfffffff0080af5c4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_shim_code_fffffff0080af5c8
_n51_wifi_shim_code_fffffff0080af5c8:
// 0xfffffff0080af5c8: ldr x6, [x8, #0xe0]
// IOCommandGate: virtual slot 28 -> 29
ldr x6, [x8, #232]
.globl _n51_wifi_shim_code_fffffff0080af5cc
_n51_wifi_shim_code_fffffff0080af5cc:
// 0xfffffff0080af5cc: mov x0, x21
mov x0, x21
.globl _n51_wifi_shim_code_fffffff0080af5d0
_n51_wifi_shim_code_fffffff0080af5d0:
// 0xfffffff0080af5d0: mov x4, #0
mov x4, #0
.globl _n51_wifi_shim_code_fffffff0080af5d4
_n51_wifi_shim_code_fffffff0080af5d4:
// 0xfffffff0080af5d4: mov x5, #0
mov x5, #0
.globl _n51_wifi_shim_code_fffffff0080af5d8
_n51_wifi_shim_code_fffffff0080af5d8:
// 0xfffffff0080af5d8: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af5dc
_n51_wifi_shim_code_fffffff0080af5dc:
// 0xfffffff0080af5dc: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af5e0
_n51_wifi_shim_code_fffffff0080af5e0:
// 0xfffffff0080af5e0: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_shim_code_fffffff0080af5e4
_n51_wifi_shim_code_fffffff0080af5e4:
// 0xfffffff0080af5e4: br x6
br x6
.globl _n51_wifi_shim_code_fffffff0080af5e8
_n51_wifi_shim_code_fffffff0080af5e8:
// 0xfffffff0080af5e8: mov w0, #0x8301
mov w0, #0x8301
.globl _n51_wifi_shim_code_fffffff0080af5ec
_n51_wifi_shim_code_fffffff0080af5ec:
// 0xfffffff0080af5ec: movk w0, #0xe3ff, lsl #16
movk w0, #0xe3ff, lsl #16
.globl _n51_wifi_shim_code_fffffff0080af5f0
_n51_wifi_shim_code_fffffff0080af5f0:
// 0xfffffff0080af5f0: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af5f4
_n51_wifi_shim_code_fffffff0080af5f4:
// 0xfffffff0080af5f4: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af5f8
_n51_wifi_shim_code_fffffff0080af5f8:
// 0xfffffff0080af5f8: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_shim_code_fffffff0080af5fc
_n51_wifi_shim_code_fffffff0080af5fc:
// 0xfffffff0080af5fc: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af600
_n51_wifi_shim_code_fffffff0080af600:
// 0xfffffff0080af600: sub sp, sp, #0xe0
sub sp, sp, #0xe0
.globl _n51_wifi_shim_code_fffffff0080af604
_n51_wifi_shim_code_fffffff0080af604:
// 0xfffffff0080af604: stp x28, x27, [sp, #0x80]
stp x28, x27, [sp, #0x80]
.globl _n51_wifi_shim_code_fffffff0080af608
_n51_wifi_shim_code_fffffff0080af608:
// 0xfffffff0080af608: stp x26, x25, [sp, #0x90]
stp x26, x25, [sp, #0x90]
.globl _n51_wifi_shim_code_fffffff0080af60c
_n51_wifi_shim_code_fffffff0080af60c:
// 0xfffffff0080af60c: stp x24, x23, [sp, #0xa0]
stp x24, x23, [sp, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080af610
_n51_wifi_shim_code_fffffff0080af610:
// 0xfffffff0080af610: stp x22, x21, [sp, #0xb0]
stp x22, x21, [sp, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af614
_n51_wifi_shim_code_fffffff0080af614:
// 0xfffffff0080af614: stp x20, x19, [sp, #0xc0]
stp x20, x19, [sp, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080af618
_n51_wifi_shim_code_fffffff0080af618:
// 0xfffffff0080af618: stp x29, x30, [sp, #0xd0]
stp x29, x30, [sp, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080af61c
_n51_wifi_shim_code_fffffff0080af61c:
// 0xfffffff0080af61c: add x29, sp, #0xd0
add x29, sp, #0xd0
.globl _n51_wifi_shim_code_fffffff0080af620
_n51_wifi_shim_code_fffffff0080af620:
// 0xfffffff0080af620: stur w3, [x29, #-0x54]
stur w3, [x29, #-0x54]
.globl _n51_wifi_shim_code_fffffff0080af624
_n51_wifi_shim_code_fffffff0080af624:
// 0xfffffff0080af624: stur w2, [x29, #-0x64]
stur w2, [x29, #-0x64]
.globl _n51_wifi_shim_code_fffffff0080af628
_n51_wifi_shim_code_fffffff0080af628:
// 0xfffffff0080af628: stur x1, [x29, #-0x60]
stur x1, [x29, #-0x60]
.globl _n51_wifi_shim_code_fffffff0080af62c
_n51_wifi_shim_code_fffffff0080af62c:
// 0xfffffff0080af62c: mov x22, x0
mov x22, x0
.globl _n51_wifi_shim_code_fffffff0080af630
_n51_wifi_shim_code_fffffff0080af630:
// 0xfffffff0080af630: ldr x8, [x0, #0xa8]
ldr x8, [x0, #0xa8]
.globl _n51_wifi_shim_code_fffffff0080af634
_n51_wifi_shim_code_fffffff0080af634:
// 0xfffffff0080af634: str x8, [sp, #0x60]
str x8, [sp, #0x60]
.globl _n51_wifi_shim_code_fffffff0080af638
_n51_wifi_shim_code_fffffff0080af638:
// 0xfffffff0080af638: ldr w8, [x0, #0xbc]
ldr w8, [x0, #0xbc]
.globl _n51_wifi_shim_code_fffffff0080af63c
_n51_wifi_shim_code_fffffff0080af63c:
// 0xfffffff0080af63c: str x8, [sp, #0x58]
str x8, [sp, #0x58]
.globl _n51_wifi_shim_code_fffffff0080af640
_n51_wifi_shim_code_fffffff0080af640:
// 0xfffffff0080af640: ldr w27, [x0, #0xc0]
ldr w27, [x0, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080af644
_n51_wifi_shim_code_fffffff0080af644:
// 0xfffffff0080af644: ldr w28, [x0, #0xc4]
ldr w28, [x0, #0xc4]
.globl _n51_wifi_shim_code_fffffff0080af648
_n51_wifi_shim_code_fffffff0080af648:
// 0xfffffff0080af648: ldr w19, [x0, #0xc8]
ldr w19, [x0, #0xc8]
.globl _n51_wifi_shim_code_fffffff0080af64c
_n51_wifi_shim_code_fffffff0080af64c:
// 0xfffffff0080af64c: ldr w21, [x0, #0xb8]
ldr w21, [x0, #0xb8]
.globl _n51_wifi_shim_code_fffffff0080af650
_n51_wifi_shim_code_fffffff0080af650:
// 0xfffffff0080af650: ldrb w20, [x0, #0x88]
ldrb w20, [x0, #0x88]
.globl _n51_wifi_shim_code_fffffff0080af654
_n51_wifi_shim_code_fffffff0080af654:
// 0xfffffff0080af654: ldr x0, [x0, #0xe0]
ldr x0, [x0, #0xe0]
.globl _n51_wifi_shim_code_fffffff0080af658
_n51_wifi_shim_code_fffffff0080af658:
// 0xfffffff0080af658: ldp w23, w26, [x22, #0xb0]
ldp w23, w26, [x22, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af65c
_n51_wifi_shim_code_fffffff0080af65c:
// 0xfffffff0080af65c: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080af660
_n51_wifi_shim_code_fffffff0080af660:
// 0xfffffff0080af660: mov x24, x0
mov x24, x0
.globl _n51_wifi_shim_code_fffffff0080af664
_n51_wifi_shim_code_fffffff0080af664:
// 0xfffffff0080af664: ldr x0, [x22, #0xd8]
ldr x0, [x22, #0xd8]
.globl _n51_wifi_shim_code_fffffff0080af668
_n51_wifi_shim_code_fffffff0080af668:
// 0xfffffff0080af668: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080af66c
_n51_wifi_shim_code_fffffff0080af66c:
// 0xfffffff0080af66c: mov x25, x0
mov x25, x0
.globl _n51_wifi_shim_code_fffffff0080af670
_n51_wifi_shim_code_fffffff0080af670:
// 0xfffffff0080af670: ldr x0, [x22, #0xd0]
ldr x0, [x22, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080af674
_n51_wifi_shim_code_fffffff0080af674:
// 0xfffffff0080af674: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_shim_code_fffffff0080af678
_n51_wifi_shim_code_fffffff0080af678:
// 0xfffffff0080af678: stp x25, x0, [sp, #0x48]
stp x25, x0, [sp, #0x48]
.globl _n51_wifi_shim_code_fffffff0080af67c
_n51_wifi_shim_code_fffffff0080af67c:
// 0xfffffff0080af67c: stp x20, x24, [sp, #0x38]
stp x20, x24, [sp, #0x38]
.globl _n51_wifi_shim_code_fffffff0080af680
_n51_wifi_shim_code_fffffff0080af680:
// 0xfffffff0080af680: stp x19, x21, [sp, #0x28]
stp x19, x21, [sp, #0x28]
.globl _n51_wifi_shim_code_fffffff0080af684
_n51_wifi_shim_code_fffffff0080af684:
// 0xfffffff0080af684: stp x27, x28, [sp, #0x18]
stp x27, x28, [sp, #0x18]
.globl _n51_wifi_shim_code_fffffff0080af688
_n51_wifi_shim_code_fffffff0080af688:
// 0xfffffff0080af688: adrp x7, #0xfffffff00726d000
nop
.globl _n51_wifi_shim_code_fffffff0080af68c
_n51_wifi_shim_code_fffffff0080af68c:
// 0xfffffff0080af68c: add x7, x7, #0xe28
adrp x7, L_n51_wifi_shim_string_fffffff00726de28@PAGE
add x7, x7, L_n51_wifi_shim_string_fffffff00726de28@PAGEOFF
.globl _n51_wifi_shim_code_fffffff0080af690
_n51_wifi_shim_code_fffffff0080af690:
// 0xfffffff0080af690: mov w1, #5
mov w1, #5
.globl _n51_wifi_shim_code_fffffff0080af694
_n51_wifi_shim_code_fffffff0080af694:
// 0xfffffff0080af694: mov x2, #-1
mov x2, #-1
.globl _n51_wifi_shim_code_fffffff0080af698
_n51_wifi_shim_code_fffffff0080af698:
// 0xfffffff0080af698: ldp x8, x0, [sp, #0x58]
ldp x8, x0, [sp, #0x58]
.globl _n51_wifi_shim_code_fffffff0080af69c
_n51_wifi_shim_code_fffffff0080af69c:
// 0xfffffff0080af69c: stp x26, x8, [sp, #8]
stp x26, x8, [sp, #8]
.globl _n51_wifi_shim_code_fffffff0080af6a0
_n51_wifi_shim_code_fffffff0080af6a0:
// 0xfffffff0080af6a0: str x23, [sp]
str x23, [sp]
.globl _n51_wifi_shim_code_fffffff0080af6a4
_n51_wifi_shim_code_fffffff0080af6a4:
// 0xfffffff0080af6a4: mov w3, #0
mov w3, #0
.globl _n51_wifi_shim_code_fffffff0080af6a8
_n51_wifi_shim_code_fffffff0080af6a8:
// 0xfffffff0080af6a8: ldur w5, [x29, #-0x64]
ldur w5, [x29, #-0x64]
.globl _n51_wifi_shim_code_fffffff0080af6ac
_n51_wifi_shim_code_fffffff0080af6ac:
// 0xfffffff0080af6ac: ldur w6, [x29, #-0x54]
ldur w6, [x29, #-0x54]
.globl _n51_wifi_shim_code_fffffff0080af6b0
_n51_wifi_shim_code_fffffff0080af6b0:
// 0xfffffff0080af6b0: ldur x4, [x29, #-0x60]
ldur x4, [x29, #-0x60]
.globl _n51_wifi_shim_code_fffffff0080af6b4
_n51_wifi_shim_code_fffffff0080af6b4:
// 0xfffffff0080af6b4: bl #0xfffffff008030d24
bl _n51_wifi_legacy_log
.globl _n51_wifi_shim_code_fffffff0080af6b8
_n51_wifi_shim_code_fffffff0080af6b8:
// 0xfffffff0080af6b8: ldp x29, x30, [sp, #0xd0]
ldp x29, x30, [sp, #0xd0]
.globl _n51_wifi_shim_code_fffffff0080af6bc
_n51_wifi_shim_code_fffffff0080af6bc:
// 0xfffffff0080af6bc: ldp x20, x19, [sp, #0xc0]
ldp x20, x19, [sp, #0xc0]
.globl _n51_wifi_shim_code_fffffff0080af6c0
_n51_wifi_shim_code_fffffff0080af6c0:
// 0xfffffff0080af6c0: ldp x22, x21, [sp, #0xb0]
ldp x22, x21, [sp, #0xb0]
.globl _n51_wifi_shim_code_fffffff0080af6c4
_n51_wifi_shim_code_fffffff0080af6c4:
// 0xfffffff0080af6c4: ldp x24, x23, [sp, #0xa0]
ldp x24, x23, [sp, #0xa0]
.globl _n51_wifi_shim_code_fffffff0080af6c8
_n51_wifi_shim_code_fffffff0080af6c8:
// 0xfffffff0080af6c8: ldp x26, x25, [sp, #0x90]
ldp x26, x25, [sp, #0x90]
.globl _n51_wifi_shim_code_fffffff0080af6cc
_n51_wifi_shim_code_fffffff0080af6cc:
// 0xfffffff0080af6cc: ldp x28, x27, [sp, #0x80]
ldp x28, x27, [sp, #0x80]
.globl _n51_wifi_shim_code_fffffff0080af6d0
_n51_wifi_shim_code_fffffff0080af6d0:
// 0xfffffff0080af6d0: add sp, sp, #0xe0
add sp, sp, #0xe0
.globl _n51_wifi_shim_code_fffffff0080af6d4
_n51_wifi_shim_code_fffffff0080af6d4:
// 0xfffffff0080af6d4: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af6d8
_n51_wifi_shim_code_fffffff0080af6d8:
// 0xfffffff0080af6d8: udf #0
udf #0
.globl _n51_wifi_shim_code_fffffff0080af6dc
_n51_wifi_shim_code_fffffff0080af6dc:
// 0xfffffff0080af6dc: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_shim_code_fffffff0080af6e0
_n51_wifi_shim_code_fffffff0080af6e0:
// 0xfffffff0080af6e0: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af6e4
_n51_wifi_shim_code_fffffff0080af6e4:
// 0xfffffff0080af6e4: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af6e8
_n51_wifi_shim_code_fffffff0080af6e8:
// 0xfffffff0080af6e8: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_shim_code_fffffff0080af6ec
_n51_wifi_shim_code_fffffff0080af6ec:
// 0xfffffff0080af6ec: mov x20, x3
mov x20, x3
.globl _n51_wifi_shim_code_fffffff0080af6f0
_n51_wifi_shim_code_fffffff0080af6f0:
// 0xfffffff0080af6f0: mov x21, x1
mov x21, x1
.globl _n51_wifi_shim_code_fffffff0080af6f4
_n51_wifi_shim_code_fffffff0080af6f4:
// 0xfffffff0080af6f4: ldr x0, [x0, #0x90]
ldr x0, [x0, #0x90]
.globl _n51_wifi_shim_code_fffffff0080af6f8
_n51_wifi_shim_code_fffffff0080af6f8:
// 0xfffffff0080af6f8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_shim_code_fffffff0080af6fc
_n51_wifi_shim_code_fffffff0080af6fc:
// 0xfffffff0080af6fc: ldr x8, [x8, #0x610]
// IOUSBHostInterface: virtual slot 194 -> 195
ldr x8, [x8, #1560]
.globl _n51_wifi_shim_code_fffffff0080af700
_n51_wifi_shim_code_fffffff0080af700:
// 0xfffffff0080af700: mov x1, x2
mov x1, x2
.globl _n51_wifi_shim_code_fffffff0080af704
_n51_wifi_shim_code_fffffff0080af704:
// 0xfffffff0080af704: mov x2, x21
mov x2, x21
.globl _n51_wifi_shim_code_fffffff0080af708
_n51_wifi_shim_code_fffffff0080af708:
// 0xfffffff0080af708: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af70c
_n51_wifi_shim_code_fffffff0080af70c:
// 0xfffffff0080af70c: cbz x0, #0xfffffff0080af74c
cbz x0, _n51_wifi_shim_code_fffffff0080af74c
.globl _n51_wifi_shim_code_fffffff0080af710
_n51_wifi_shim_code_fffffff0080af710:
// 0xfffffff0080af710: mov x19, x0
mov x19, x0
.globl _n51_wifi_shim_code_fffffff0080af714
_n51_wifi_shim_code_fffffff0080af714:
// 0xfffffff0080af714: cbz x20, #0xfffffff0080af760
cbz x20, _n51_wifi_shim_code_fffffff0080af760
.globl _n51_wifi_shim_code_fffffff0080af718
_n51_wifi_shim_code_fffffff0080af718:
// 0xfffffff0080af718: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_shim_code_fffffff0080af71c
_n51_wifi_shim_code_fffffff0080af71c:
// 0xfffffff0080af71c: ldr x8, [x8, #0x148]
// IOMemoryDescriptor: virtual slot 41 -> 42
ldr x8, [x8, #336]
.globl _n51_wifi_shim_code_fffffff0080af720
_n51_wifi_shim_code_fffffff0080af720:
// 0xfffffff0080af720: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af724
_n51_wifi_shim_code_fffffff0080af724:
// 0xfffffff0080af724: mov x1, #0
mov x1, #0
.globl _n51_wifi_shim_code_fffffff0080af728
_n51_wifi_shim_code_fffffff0080af728:
// 0xfffffff0080af728: mov x2, x21
mov x2, x21
.globl _n51_wifi_shim_code_fffffff0080af72c
_n51_wifi_shim_code_fffffff0080af72c:
// 0xfffffff0080af72c: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af730
_n51_wifi_shim_code_fffffff0080af730:
// 0xfffffff0080af730: str x0, [x20]
str x0, [x20]
.globl _n51_wifi_shim_code_fffffff0080af734
_n51_wifi_shim_code_fffffff0080af734:
// 0xfffffff0080af734: cbnz x0, #0xfffffff0080af760
cbnz x0, _n51_wifi_shim_code_fffffff0080af760
.globl _n51_wifi_shim_code_fffffff0080af738
_n51_wifi_shim_code_fffffff0080af738:
// 0xfffffff0080af738: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_shim_code_fffffff0080af73c
_n51_wifi_shim_code_fffffff0080af73c:
// 0xfffffff0080af73c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_shim_code_fffffff0080af740
_n51_wifi_shim_code_fffffff0080af740:
// 0xfffffff0080af740: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af744
_n51_wifi_shim_code_fffffff0080af744:
// 0xfffffff0080af744: blr x8
blr x8
.globl _n51_wifi_shim_code_fffffff0080af748
_n51_wifi_shim_code_fffffff0080af748:
// 0xfffffff0080af748: b #0xfffffff0080af75c
b _n51_wifi_shim_code_fffffff0080af75c
.globl _n51_wifi_shim_code_fffffff0080af74c
_n51_wifi_shim_code_fffffff0080af74c:
// 0xfffffff0080af74c: cbz x20, #0xfffffff0080af75c
cbz x20, _n51_wifi_shim_code_fffffff0080af75c
.globl _n51_wifi_shim_code_fffffff0080af750
_n51_wifi_shim_code_fffffff0080af750:
// 0xfffffff0080af750: mov x19, #0
mov x19, #0
.globl _n51_wifi_shim_code_fffffff0080af754
_n51_wifi_shim_code_fffffff0080af754:
// 0xfffffff0080af754: str xzr, [x20]
str xzr, [x20]
.globl _n51_wifi_shim_code_fffffff0080af758
_n51_wifi_shim_code_fffffff0080af758:
// 0xfffffff0080af758: b #0xfffffff0080af760
b _n51_wifi_shim_code_fffffff0080af760
.globl _n51_wifi_shim_code_fffffff0080af75c
_n51_wifi_shim_code_fffffff0080af75c:
// 0xfffffff0080af75c: mov x19, #0
mov x19, #0
.globl _n51_wifi_shim_code_fffffff0080af760
_n51_wifi_shim_code_fffffff0080af760:
// 0xfffffff0080af760: mov x0, x19
mov x0, x19
.globl _n51_wifi_shim_code_fffffff0080af764
_n51_wifi_shim_code_fffffff0080af764:
// 0xfffffff0080af764: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_shim_code_fffffff0080af768
_n51_wifi_shim_code_fffffff0080af768:
// 0xfffffff0080af768: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_shim_code_fffffff0080af76c
_n51_wifi_shim_code_fffffff0080af76c:
// 0xfffffff0080af76c: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_shim_code_fffffff0080af770
_n51_wifi_shim_code_fffffff0080af770:
// 0xfffffff0080af770: ret 
ret 
.globl _n51_wifi_shim_code_fffffff0080af774
_n51_wifi_shim_code_fffffff0080af774:
// 0xfffffff0080af774: udf #0
udf #0
#include "NativeWiFiShimTables.inc"
.section __DATA,__data
.p2align 3
.globl _n51_wifi_shim_data_fffffff0088e53c8
_n51_wifi_shim_data_fffffff0088e53c8:
N51_WLAN_SHIM_META:
.space 40
N51_WLAN_SHIM_FILES_DB:
.quad 0
N51_WLAN_SHIM_PRODUCT_INFO:
.quad 0
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wifi_shim_code_fffffff0080ae964
.section __TEXT,__cstring,cstring_literals
L_n51_wifi_shim_string_fffffff0071bfe78:
.byte 115,116,97,114,116,0
L_n51_wifi_shim_string_fffffff0071bfe7e:
.byte 115,116,111,112,0
L_n51_wifi_shim_string_fffffff00723aa4a:
.byte 114,101,103,105,115,116,101,114,68,114,105,118,101,114,0
L_n51_wifi_shim_string_fffffff00723aa59:
.byte 37,115,58,58,37,115,40,41,32,117,110,97,98,108,101,32,116,111,32,103,101,116,32,104,97,110,100,108,101,32,116,111,32,108,111,103,103,101,114,10,0
L_n51_wifi_shim_string_fffffff00725f9ee:
.byte 70,105,108,101,115,68,66,0
L_n51_wifi_shim_string_fffffff00726da25:
.byte 37,115,64,37,100,58,32,110,111,116,32,97,108,108,32,119,97,105,116,101,114,115,32,102,105,110,105,115,104,101,100,33,10,0
L_n51_wifi_shim_string_fffffff00726da47:
.byte 37,115,58,58,37,115,40,41,58,32,115,117,112,101,114,32,102,97,105,108,101,100,32,116,111,32,115,116,97,114,116,33,10,0
L_n51_wifi_shim_string_fffffff00726da69:
.byte 32,80,114,111,118,105,100,101,114,63,63,63,63,10,0
L_n51_wifi_shim_string_fffffff00726da78:
.byte 32,85,110,97,98,108,101,32,116,111,32,97,108,108,111,99,97,116,101,32,99,111,109,109,97,110,100,32,103,97,116,101,10,0
L_n51_wifi_shim_string_fffffff00726da9a:
.byte 32,70,97,105,108,101,100,32,116,111,32,111,112,101,110,32,112,114,111,118,105,100,101,114,10,0
L_n51_wifi_shim_string_fffffff00726dab4:
.byte 32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,104,97,110,100,108,101,32,116,111,32,105,110,116,101,114,114,117,112,116,32,73,78,80,85,84,32,112,105,112,101,10,0
L_n51_wifi_shim_string_fffffff00726dae3:
.byte 32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,104,97,110,100,108,101,32,116,111,32,98,117,108,107,32,73,78,80,85,84,32,112,105,112,101,10,0
L_n51_wifi_shim_string_fffffff00726db0d:
.byte 32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,104,97,110,100,108,101,32,116,111,32,98,117,108,107,32,79,85,84,80,85,84,32,112,105,112,101,10,0
L_n51_wifi_shim_string_fffffff00726db38:
.byte 37,115,64,37,100,58,69,114,114,111,114,32,48,120,37,120,32,119,97,105,116,105,110,103,32,102,111,114,32,111,117,116,32,73,47,79,32,91,83,116,97,116,101,58,32,48,120,37,88,32,40,48,120,37,88,41,44,32,73,79,58,32,99,116,108,32,37,108,117,32,105,110,116,32,37,108,117,32,105,110,32,37,108,117,32,111,117,116,32,37,108,117,32,97,98,111,114,116,119,97,105,116,101,114,115,32,37,108,117,44,32,79,112,101,110,58,32,37,100,44,32,80,105,112,101,115,58,32,111,117,116,32,37,112,32,105,110,32,37,112,32,105,110,116,32,37,112,93,10,0
L_n51_wifi_shim_string_fffffff00726dbce:
.byte 113,117,105,101,115,99,101,73,79,0
L_n51_wifi_shim_string_fffffff00726dbd8:
.byte 37,115,64,37,100,58,69,114,114,111,114,32,48,120,37,120,32,119,97,105,116,105,110,103,32,102,111,114,32,105,110,32,73,47,79,32,91,83,116,97,116,101,58,32,48,120,37,88,32,40,48,120,37,88,41,44,32,73,79,58,32,99,116,108,32,37,108,117,32,105,110,116,32,37,108,117,32,105,110,32,37,108,117,32,111,117,116,32,37,108,117,32,97,98,111,114,116,119,97,105,116,101,114,115,32,37,108,117,44,32,79,112,101,110,58,32,37,100,44,32,80,105,112,101,115,58,32,111,117,116,32,37,112,32,105,110,32,37,112,32,105,110,116,32,37,112,93,10,0
L_n51_wifi_shim_string_fffffff00726dc6d:
.byte 37,115,64,37,100,58,69,114,114,111,114,32,48,120,37,120,32,119,97,105,116,105,110,103,32,102,111,114,32,105,110,116,101,114,114,117,112,116,32,73,47,79,32,91,83,116,97,116,101,58,32,48,120,37,88,32,40,48,120,37,88,41,44,32,73,79,58,32,99,116,108,32,37,108,117,32,105,110,116,32,37,108,117,32,105,110,32,37,108,117,32,111,117,116,32,37,108,117,32,97,98,111,114,116,119,97,105,116,101,114,115,32,37,108,117,44,32,79,112,101,110,58,32,37,100,44,32,80,105,112,101,115,58,32,111,117,116,32,37,112,32,105,110,32,37,112,32,105,110,116,32,37,112,93,10,0
L_n51_wifi_shim_string_fffffff00726dd09:
.byte 37,115,64,37,100,58,69,114,114,111,114,32,48,120,37,120,32,119,97,105,116,105,110,103,32,102,111,114,32,99,111,110,116,114,111,108,32,73,47,79,32,91,83,116,97,116,101,58,32,48,120,37,88,32,40,48,120,37,88,41,44,32,73,79,58,32,99,116,108,32,37,108,117,32,105,110,116,32,37,108,117,32,105,110,32,37,108,117,32,111,117,116,32,37,108,117,32,97,98,111,114,116,119,97,105,116,101,114,115,32,37,108,117,44,32,79,112,101,110,58,32,37,100,44,32,80,105,112,101,115,58,32,111,117,116,32,37,112,32,105,110,32,37,112,32,105,110,116,32,37,112,93,10,0
L_n51_wifi_shim_string_fffffff00726dda3:
.byte 72,83,73,67,80,114,111,100,117,99,116,73,110,102,111,0
L_n51_wifi_shim_string_fffffff00726ddb3:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,66,117,115,73,110,116,101,114,102,97,99,101,72,83,73,67,83,104,105,109,0
L_n51_wifi_shim_string_fffffff00726ddd4:
.byte 37,115,64,37,100,58,65,108,101,114,116,32,116,111,32,100,101,98,117,103,32,60,114,100,97,114,58,47,47,112,114,111,98,108,101,109,47,49,49,48,50,57,56,53,52,62,32,101,114,114,110,111,32,48,120,37,120,44,32,37,115,32,10,0
L_n51_wifi_shim_string_fffffff00726de14:
.byte 112,111,115,116,73,100,108,101,80,111,108,105,99,121,71,97,116,101,100,0
L_n51_wifi_shim_string_fffffff00726de28:
.byte 32,91,83,116,97,116,101,58,32,48,120,37,88,32,40,48,120,37,88,41,44,32,73,79,58,32,99,116,108,32,37,108,117,32,105,110,116,32,37,108,117,32,105,110,32,37,108,117,32,111,117,116,32,37,108,117,32,97,98,111,114,116,119,97,105,116,101,114,115,32,37,108,117,44,32,79,112,101,110,58,32,37,100,44,32,80,105,112,101,115,58,32,111,117,116,32,37,112,32,105,110,32,37,112,32,105,110,116,32,37,112,93,10,0
