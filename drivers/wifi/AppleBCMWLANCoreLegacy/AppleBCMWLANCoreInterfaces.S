/* Apple Inc. N51 16H88 main Core interface bodies. */
/* Reviewed native parent prefixes; unresolved helpers and global initializers stay external. */
#include "NativeWiFiCoreLayout.h"
#include "NativeWiFiVirtualSizes.h"
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007ffd460
_n51_wifi_core_code_fffffff007ffd460:
// 0xfffffff007ffd460: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007ffd464
_n51_wifi_core_code_fffffff007ffd464:
// 0xfffffff007ffd464: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffd468
_n51_wifi_core_code_fffffff007ffd468:
// 0xfffffff007ffd468: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007ffd46c
_n51_wifi_core_code_fffffff007ffd46c:
// 0xfffffff007ffd46c: cbz x2, #0xfffffff007ffd4ac
cbz x2, _n51_wifi_core_code_fffffff007ffd4ac
.globl _n51_wifi_core_code_fffffff007ffd470
_n51_wifi_core_code_fffffff007ffd470:
// 0xfffffff007ffd470: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff007ffd474
_n51_wifi_core_code_fffffff007ffd474:
// 0xfffffff007ffd474: adrp x8, #0xfffffff00701e000
nop
.globl _n51_wifi_core_code_fffffff007ffd478
_n51_wifi_core_code_fffffff007ffd478:
// 0xfffffff007ffd478: ldr d0, [x8, #0xb80]
adrp x8, L_n51_core_interface_const_fffffff00701eb80@PAGE
add x8, x8, L_n51_core_interface_const_fffffff00701eb80@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff007ffd47c
_n51_wifi_core_code_fffffff007ffd47c:
// 0xfffffff007ffd47c: str d0, [x2]
str d0, [x2]
.globl _n51_wifi_core_code_fffffff007ffd480
_n51_wifi_core_code_fffffff007ffd480:
// 0xfffffff007ffd480: ldr x8, [x0, #0x1ba8]
ldr x8, [x0, #7112]
.globl _n51_wifi_core_code_fffffff007ffd484
_n51_wifi_core_code_fffffff007ffd484:
// 0xfffffff007ffd484: cbz x8, #0xfffffff007ffd4b4
cbz x8, _n51_wifi_core_code_fffffff007ffd4b4
.globl _n51_wifi_core_code_fffffff007ffd488
_n51_wifi_core_code_fffffff007ffd488:
// 0xfffffff007ffd488: ldr w9, [x8, #0x220]
ldr w9, [x8, #552]
.globl _n51_wifi_core_code_fffffff007ffd48c
_n51_wifi_core_code_fffffff007ffd48c:
// 0xfffffff007ffd48c: cbz w9, #0xfffffff007ffd4b4
cbz w9, _n51_wifi_core_code_fffffff007ffd4b4
.globl _n51_wifi_core_code_fffffff007ffd490
_n51_wifi_core_code_fffffff007ffd490:
// 0xfffffff007ffd490: ldr x9, [x8]
ldr x9, [x8]
.globl _n51_wifi_core_code_fffffff007ffd494
_n51_wifi_core_code_fffffff007ffd494:
// 0xfffffff007ffd494: ldr x2, [x9, #0x640]
ldr x2, [x9, #1616]
.globl _n51_wifi_core_code_fffffff007ffd498
_n51_wifi_core_code_fffffff007ffd498:
// 0xfffffff007ffd498: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff007ffd49c
_n51_wifi_core_code_fffffff007ffd49c:
// 0xfffffff007ffd49c: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ffd4a0
_n51_wifi_core_code_fffffff007ffd4a0:
// 0xfffffff007ffd4a0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffd4a4
_n51_wifi_core_code_fffffff007ffd4a4:
// 0xfffffff007ffd4a4: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007ffd4a8
_n51_wifi_core_code_fffffff007ffd4a8:
// 0xfffffff007ffd4a8: br x2
br x2
.globl _n51_wifi_core_code_fffffff007ffd4ac
_n51_wifi_core_code_fffffff007ffd4ac:
// 0xfffffff007ffd4ac: mov w0, #0x16
mov w0, #0x16
.globl _n51_wifi_core_code_fffffff007ffd4b0
_n51_wifi_core_code_fffffff007ffd4b0:
// 0xfffffff007ffd4b0: b #0xfffffff007ffd4e4
b _n51_wifi_core_code_fffffff007ffd4e4
.globl _n51_wifi_core_code_fffffff007ffd4b4
_n51_wifi_core_code_fffffff007ffd4b4:
// 0xfffffff007ffd4b4: ldr x8, [x0, #0xa50]
ldr x8, [x0, #2672]
.globl _n51_wifi_core_code_fffffff007ffd4b8
_n51_wifi_core_code_fffffff007ffd4b8:
// 0xfffffff007ffd4b8: ldr x0, [x8, #0x7c0]
ldr x0, [x8, #0x7c0]
.globl _n51_wifi_core_code_fffffff007ffd4bc
_n51_wifi_core_code_fffffff007ffd4bc:
// 0xfffffff007ffd4bc: cbz x0, #0xfffffff007ffd4e4
cbz x0, _n51_wifi_core_code_fffffff007ffd4e4
.globl _n51_wifi_core_code_fffffff007ffd4c0
_n51_wifi_core_code_fffffff007ffd4c0:
// 0xfffffff007ffd4c0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ffd4c4
_n51_wifi_core_code_fffffff007ffd4c4:
// 0xfffffff007ffd4c4: ldr x8, [x8, #0x120]
ldr x8, [x8, #296]
.globl _n51_wifi_core_code_fffffff007ffd4c8
_n51_wifi_core_code_fffffff007ffd4c8:
// 0xfffffff007ffd4c8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffd4cc
_n51_wifi_core_code_fffffff007ffd4cc:
// 0xfffffff007ffd4cc: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ffd4d0
_n51_wifi_core_code_fffffff007ffd4d0:
// 0xfffffff007ffd4d0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ffd4d4
_n51_wifi_core_code_fffffff007ffd4d4:
// 0xfffffff007ffd4d4: tst w8, #2
tst w8, #2
.globl _n51_wifi_core_code_fffffff007ffd4d8
_n51_wifi_core_code_fffffff007ffd4d8:
// 0xfffffff007ffd4d8: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff007ffd4dc
_n51_wifi_core_code_fffffff007ffd4dc:
// 0xfffffff007ffd4dc: cinc w8, w8, ne
cinc w8, w8, ne
.globl _n51_wifi_core_code_fffffff007ffd4e0
_n51_wifi_core_code_fffffff007ffd4e0:
// 0xfffffff007ffd4e0: str w8, [x19, #4]
str w8, [x19, #4]
.globl _n51_wifi_core_code_fffffff007ffd4e4
_n51_wifi_core_code_fffffff007ffd4e4:
// 0xfffffff007ffd4e4: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffd4e8
_n51_wifi_core_code_fffffff007ffd4e8:
// 0xfffffff007ffd4e8: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007ffd4ec
_n51_wifi_core_code_fffffff007ffd4ec:
// 0xfffffff007ffd4ec: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffde60
_n51_wifi_core_code_fffffff007ffde60:
// 0xfffffff007ffde60: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ffde64
_n51_wifi_core_code_fffffff007ffde64:
// 0xfffffff007ffde64: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffde68
_n51_wifi_core_code_fffffff007ffde68:
// 0xfffffff007ffde68: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ffde6c
_n51_wifi_core_code_fffffff007ffde6c:
// 0xfffffff007ffde6c: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ffde70
_n51_wifi_core_code_fffffff007ffde70:
// 0xfffffff007ffde70: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff007ffde74
_n51_wifi_core_code_fffffff007ffde74:
// 0xfffffff007ffde74: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ffde78
_n51_wifi_core_code_fffffff007ffde78:
// 0xfffffff007ffde78: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ffde7c
_n51_wifi_core_code_fffffff007ffde7c:
// 0xfffffff007ffde7c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffde80
_n51_wifi_core_code_fffffff007ffde80:
// 0xfffffff007ffde80: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ffde84
_n51_wifi_core_code_fffffff007ffde84:
// 0xfffffff007ffde84: stur x8, [x29, #-0x18]
stur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff007ffde88
_n51_wifi_core_code_fffffff007ffde88:
// 0xfffffff007ffde88: ldr x8, [x0, #0x1ba0]
ldr x8, [x0, #7104]
.globl _n51_wifi_core_code_fffffff007ffde8c
_n51_wifi_core_code_fffffff007ffde8c:
// 0xfffffff007ffde8c: cbz x8, #0xfffffff007ffdec0
cbz x8, _n51_wifi_core_code_fffffff007ffdec0
.globl _n51_wifi_core_code_fffffff007ffde90
_n51_wifi_core_code_fffffff007ffde90:
// 0xfffffff007ffde90: ldr w9, [x8, #0x4a0]
ldr w9, [x8, #1192]
.globl _n51_wifi_core_code_fffffff007ffde94
_n51_wifi_core_code_fffffff007ffde94:
// 0xfffffff007ffde94: cbnz w9, #0xfffffff007ffdea4
cbnz w9, _n51_wifi_core_code_fffffff007ffdea4
.globl _n51_wifi_core_code_fffffff007ffde98
_n51_wifi_core_code_fffffff007ffde98:
// 0xfffffff007ffde98: ldr x8, [x8, #0x9e8]
ldr x8, [x8, #2544]
.globl _n51_wifi_core_code_fffffff007ffde9c
_n51_wifi_core_code_fffffff007ffde9c:
// 0xfffffff007ffde9c: ldr w8, [x8, #0x1d6c]
ldr w8, [x8, #0x1d6c]
.globl _n51_wifi_core_code_fffffff007ffdea0
_n51_wifi_core_code_fffffff007ffdea0:
// 0xfffffff007ffdea0: cbz w8, #0xfffffff007ffdec0
cbz w8, _n51_wifi_core_code_fffffff007ffdec0
.globl _n51_wifi_core_code_fffffff007ffdea4
_n51_wifi_core_code_fffffff007ffdea4:
// 0xfffffff007ffdea4: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ffdea8
_n51_wifi_core_code_fffffff007ffdea8:
// 0xfffffff007ffdea8: mov w8, #0x7f
mov w8, #0x7f
.globl _n51_wifi_core_code_fffffff007ffdeac
_n51_wifi_core_code_fffffff007ffdeac:
// 0xfffffff007ffdeac: stur w8, [x29, #-0x28]
stur w8, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff007ffdeb0
_n51_wifi_core_code_fffffff007ffdeb0:
// 0xfffffff007ffdeb0: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007ffdeb4
_n51_wifi_core_code_fffffff007ffdeb4:
// 0xfffffff007ffdeb4: ldr d0, [x8, #0xc80]
adrp x8, L_n51_core_interface_const_fffffff007043c80@PAGE
add x8, x8, L_n51_core_interface_const_fffffff007043c80@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff007ffdeb8
_n51_wifi_core_code_fffffff007ffdeb8:
// 0xfffffff007ffdeb8: stur d0, [x19, #4]
stur d0, [x19, #4]
.globl _n51_wifi_core_code_fffffff007ffdebc
_n51_wifi_core_code_fffffff007ffdebc:
// 0xfffffff007ffdebc: b #0xfffffff007ffdfa4
b _n51_wifi_core_code_fffffff007ffdfa4
.globl _n51_wifi_core_code_fffffff007ffdec0
_n51_wifi_core_code_fffffff007ffdec0:
// 0xfffffff007ffdec0: sub x8, x29, #0x28
sub x8, x29, #0x28
.globl _n51_wifi_core_code_fffffff007ffdec4
_n51_wifi_core_code_fffffff007ffdec4:
// 0xfffffff007ffdec4: mov x9, #0x1000000010
mov x9, #0x1000000010
.globl _n51_wifi_core_code_fffffff007ffdec8
_n51_wifi_core_code_fffffff007ffdec8:
// 0xfffffff007ffdec8: movk x9, #0x10, lsl #16
movk x9, #0x10, lsl #16
.globl _n51_wifi_core_code_fffffff007ffdecc
_n51_wifi_core_code_fffffff007ffdecc:
// 0xfffffff007ffdecc: stp x8, x9, [sp, #0x20]
stp x8, x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ffded0
_n51_wifi_core_code_fffffff007ffded0:
// 0xfffffff007ffded0: ldr x0, [x20, #0xa28]
ldr x0, [x20, #2632]
.globl _n51_wifi_core_code_fffffff007ffded4
_n51_wifi_core_code_fffffff007ffded4:
// 0xfffffff007ffded4: strb wzr, [sp, #0x30]
strb wzr, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffded8
_n51_wifi_core_code_fffffff007ffded8:
// 0xfffffff007ffded8: mov w8, #0x106
mov w8, #0x106
.globl _n51_wifi_core_code_fffffff007ffdedc
_n51_wifi_core_code_fffffff007ffdedc:
// 0xfffffff007ffdedc: str w8, [sp, #0x34]
str w8, [sp, #0x34]
.globl _n51_wifi_core_code_fffffff007ffdee0
_n51_wifi_core_code_fffffff007ffdee0:
// 0xfffffff007ffdee0: adrp x8, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff007ffdee4
_n51_wifi_core_code_fffffff007ffdee4:
// 0xfffffff007ffdee4: add x8, x8, #0x711
adrp x8, L_n51_core_interface_string_fffffff00723d711@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723d711@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffdee8
_n51_wifi_core_code_fffffff007ffdee8:
// 0xfffffff007ffdee8: str x8, [sp, #0x38]
str x8, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff007ffdeec
_n51_wifi_core_code_fffffff007ffdeec:
// 0xfffffff007ffdeec: mov w8, #5
mov w8, #5
.globl _n51_wifi_core_code_fffffff007ffdef0
_n51_wifi_core_code_fffffff007ffdef0:
// 0xfffffff007ffdef0: str w8, [sp, #0x40]
str w8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffdef4
_n51_wifi_core_code_fffffff007ffdef4:
// 0xfffffff007ffdef4: add x8, sp, #0x20
add x8, sp, #0x20
.globl _n51_wifi_core_code_fffffff007ffdef8
_n51_wifi_core_code_fffffff007ffdef8:
// 0xfffffff007ffdef8: add x4, x8, #0xa
add x4, x8, #0xa
.globl _n51_wifi_core_code_fffffff007ffdefc
_n51_wifi_core_code_fffffff007ffdefc:
// 0xfffffff007ffdefc: add x5, x0, #0x100
add x5, x0, #0x100
.globl _n51_wifi_core_code_fffffff007ffdf00
_n51_wifi_core_code_fffffff007ffdf00:
// 0xfffffff007ffdf00: adrp x2, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007ffdf04
_n51_wifi_core_code_fffffff007ffdf04:
// 0xfffffff007ffdf04: add x2, x2, #0x998
adrp x2, L_n51_core_interface_const_fffffff007043998@PAGE
add x2, x2, L_n51_core_interface_const_fffffff007043998@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffdf08
_n51_wifi_core_code_fffffff007ffdf08:
// 0xfffffff007ffdf08: add x1, sp, #0x30
add x1, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ffdf0c
_n51_wifi_core_code_fffffff007ffdf0c:
// 0xfffffff007ffdf0c: add x3, sp, #0x20
add x3, sp, #0x20
.globl _n51_wifi_core_code_fffffff007ffdf10
_n51_wifi_core_code_fffffff007ffdf10:
// 0xfffffff007ffdf10: mov w6, #0
mov w6, #0
.globl _n51_wifi_core_code_fffffff007ffdf14
_n51_wifi_core_code_fffffff007ffdf14:
// 0xfffffff007ffdf14: bl #0xfffffff008073c70
bl _n51_wifi_core_code_fffffff008073c70
.globl _n51_wifi_core_code_fffffff007ffdf18
_n51_wifi_core_code_fffffff007ffdf18:
// 0xfffffff007ffdf18: mov w8, #0x2e3
mov w8, #0x2e3
.globl _n51_wifi_core_code_fffffff007ffdf1c
_n51_wifi_core_code_fffffff007ffdf1c:
// 0xfffffff007ffdf1c: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ffdf20
_n51_wifi_core_code_fffffff007ffdf20:
// 0xfffffff007ffdf20: cmp w0, w8
cmp w0, w8
.globl _n51_wifi_core_code_fffffff007ffdf24
_n51_wifi_core_code_fffffff007ffdf24:
// 0xfffffff007ffdf24: ccmp w0, #0, #4, ne
ccmp w0, #0, #4, ne
.globl _n51_wifi_core_code_fffffff007ffdf28
_n51_wifi_core_code_fffffff007ffdf28:
// 0xfffffff007ffdf28: b.ne #0xfffffff007ffdf90
b.ne _n51_wifi_core_code_fffffff007ffdf90
.globl _n51_wifi_core_code_fffffff007ffdf2c
_n51_wifi_core_code_fffffff007ffdf2c:
// 0xfffffff007ffdf2c: ldur w8, [x29, #-0x28]
ldur w8, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff007ffdf30
_n51_wifi_core_code_fffffff007ffdf30:
// 0xfffffff007ffdf30: and w9, w8, #0x7fffffff
and w9, w8, #0x7fffffff
.globl _n51_wifi_core_code_fffffff007ffdf34
_n51_wifi_core_code_fffffff007ffdf34:
// 0xfffffff007ffdf34: stur w9, [x29, #-0x28]
stur w9, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff007ffdf38
_n51_wifi_core_code_fffffff007ffdf38:
// 0xfffffff007ffdf38: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff007ffdf3c
_n51_wifi_core_code_fffffff007ffdf3c:
// 0xfffffff007ffdf3c: str w9, [x19, #4]
str w9, [x19, #4]
.globl _n51_wifi_core_code_fffffff007ffdf40
_n51_wifi_core_code_fffffff007ffdf40:
// 0xfffffff007ffdf40: and w8, w8, #0xff
and w8, w8, #0xff
.globl _n51_wifi_core_code_fffffff007ffdf44
_n51_wifi_core_code_fffffff007ffdf44:
// 0xfffffff007ffdf44: sub w8, w8, #0x99
sub w8, w8, #0x99
.globl _n51_wifi_core_code_fffffff007ffdf48
_n51_wifi_core_code_fffffff007ffdf48:
// 0xfffffff007ffdf48: cmp w8, #0x27
cmp w8, #0x27
.globl _n51_wifi_core_code_fffffff007ffdf4c
_n51_wifi_core_code_fffffff007ffdf4c:
// 0xfffffff007ffdf4c: b.le #0xfffffff007ffdf58
b.le _n51_wifi_core_code_fffffff007ffdf58
.globl _n51_wifi_core_code_fffffff007ffdf50
_n51_wifi_core_code_fffffff007ffdf50:
// 0xfffffff007ffdf50: mov w8, #0xffff
mov w8, #0xffff
.globl _n51_wifi_core_code_fffffff007ffdf54
_n51_wifi_core_code_fffffff007ffdf54:
// 0xfffffff007ffdf54: b #0xfffffff007ffdf88
b _n51_wifi_core_code_fffffff007ffdf88
.globl _n51_wifi_core_code_fffffff007ffdf58
_n51_wifi_core_code_fffffff007ffdf58:
// 0xfffffff007ffdf58: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff007ffdf5c
_n51_wifi_core_code_fffffff007ffdf5c:
// 0xfffffff007ffdf5c: tbz w8, #0x1f, #0xfffffff007ffdf70
tbz w8, #0x1f, _n51_wifi_core_code_fffffff007ffdf70
.globl _n51_wifi_core_code_fffffff007ffdf60
_n51_wifi_core_code_fffffff007ffdf60:
// 0xfffffff007ffdf60: add w9, w9, w9, lsl #2
add w9, w9, w9, lsl #2
.globl _n51_wifi_core_code_fffffff007ffdf64
_n51_wifi_core_code_fffffff007ffdf64:
// 0xfffffff007ffdf64: lsl w9, w9, #1
lsl w9, w9, #1
.globl _n51_wifi_core_code_fffffff007ffdf68
_n51_wifi_core_code_fffffff007ffdf68:
// 0xfffffff007ffdf68: adds w8, w8, #0x28
adds w8, w8, #0x28
.globl _n51_wifi_core_code_fffffff007ffdf6c
_n51_wifi_core_code_fffffff007ffdf6c:
// 0xfffffff007ffdf6c: b.mi #0xfffffff007ffdf60
b.mi _n51_wifi_core_code_fffffff007ffdf60
.globl _n51_wifi_core_code_fffffff007ffdf70
_n51_wifi_core_code_fffffff007ffdf70:
// 0xfffffff007ffdf70: adrp x10, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007ffdf74
_n51_wifi_core_code_fffffff007ffdf74:
// 0xfffffff007ffdf74: add x10, x10, #0x3d4
adrp x10, L_n51_core_interface_const_fffffff0070433d4@PAGE
add x10, x10, L_n51_core_interface_const_fffffff0070433d4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffdf78
_n51_wifi_core_code_fffffff007ffdf78:
// 0xfffffff007ffdf78: ldrh w8, [x10, w8, sxtw #1]
ldrh w8, [x10, w8, sxtw #1]
.globl _n51_wifi_core_code_fffffff007ffdf7c
_n51_wifi_core_code_fffffff007ffdf7c:
// 0xfffffff007ffdf7c: add w8, w8, w9, lsr #1
add w8, w8, w9, lsr #1
.globl _n51_wifi_core_code_fffffff007ffdf80
_n51_wifi_core_code_fffffff007ffdf80:
// 0xfffffff007ffdf80: udiv w8, w8, w9
udiv w8, w8, w9
.globl _n51_wifi_core_code_fffffff007ffdf84
_n51_wifi_core_code_fffffff007ffdf84:
// 0xfffffff007ffdf84: and w8, w8, #0xffff
and w8, w8, #0xffff
.globl _n51_wifi_core_code_fffffff007ffdf88
_n51_wifi_core_code_fffffff007ffdf88:
// 0xfffffff007ffdf88: str w8, [x19, #8]
str w8, [x19, #8]
.globl _n51_wifi_core_code_fffffff007ffdf8c
_n51_wifi_core_code_fffffff007ffdf8c:
// 0xfffffff007ffdf8c: b #0xfffffff007ffdfa4
b _n51_wifi_core_code_fffffff007ffdfa4
.globl _n51_wifi_core_code_fffffff007ffdf90
_n51_wifi_core_code_fffffff007ffdf90:
// 0xfffffff007ffdf90: ldr x19, [x20, #0x1db0]
ldr x19, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ffdf94
_n51_wifi_core_code_fffffff007ffdf94:
// 0xfffffff007ffdf94: ldr x8, [x19, #0x138]
ldr x8, [x19, #0x138]
.globl _n51_wifi_core_code_fffffff007ffdf98
_n51_wifi_core_code_fffffff007ffdf98:
// 0xfffffff007ffdf98: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffdf9c
_n51_wifi_core_code_fffffff007ffdf9c:
// 0xfffffff007ffdf9c: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ffdfa0
_n51_wifi_core_code_fffffff007ffdfa0:
// 0xfffffff007ffdfa0: b.ge #0xfffffff007ffdfcc
b.ge _n51_wifi_core_code_fffffff007ffdfcc
.globl _n51_wifi_core_code_fffffff007ffdfa4
_n51_wifi_core_code_fffffff007ffdfa4:
// 0xfffffff007ffdfa4: ldur x8, [x29, #-0x18]
ldur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff007ffdfa8
_n51_wifi_core_code_fffffff007ffdfa8:
// 0xfffffff007ffdfa8: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ffdfac
_n51_wifi_core_code_fffffff007ffdfac:
// 0xfffffff007ffdfac: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffdfb0
_n51_wifi_core_code_fffffff007ffdfb0:
// 0xfffffff007ffdfb0: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007ffdfb4
_n51_wifi_core_code_fffffff007ffdfb4:
// 0xfffffff007ffdfb4: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff007ffdfb8
_n51_wifi_core_code_fffffff007ffdfb8:
// 0xfffffff007ffdfb8: b.ne #0xfffffff007ffe010
b.ne _n51_wifi_core_code_fffffff007ffe010
.globl _n51_wifi_core_code_fffffff007ffdfbc
_n51_wifi_core_code_fffffff007ffdfbc:
// 0xfffffff007ffdfbc: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ffdfc0
_n51_wifi_core_code_fffffff007ffdfc0:
// 0xfffffff007ffdfc0: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffdfc4
_n51_wifi_core_code_fffffff007ffdfc4:
// 0xfffffff007ffdfc4: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ffdfc8
_n51_wifi_core_code_fffffff007ffdfc8:
// 0xfffffff007ffdfc8: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffdfcc
_n51_wifi_core_code_fffffff007ffdfcc:
// 0xfffffff007ffdfcc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffdfd0
_n51_wifi_core_code_fffffff007ffdfd0:
// 0xfffffff007ffdfd0: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff007ffdfd4
_n51_wifi_core_code_fffffff007ffdfd4:
// 0xfffffff007ffdfd4: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ffdfd8
_n51_wifi_core_code_fffffff007ffdfd8:
// 0xfffffff007ffdfd8: str w0, [sp, #0x1c]
str w0, [sp, #0x1c]
.globl _n51_wifi_core_code_fffffff007ffdfdc
_n51_wifi_core_code_fffffff007ffdfdc:
// 0xfffffff007ffdfdc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffdfe0
_n51_wifi_core_code_fffffff007ffdfe0:
// 0xfffffff007ffdfe0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffdfe4
_n51_wifi_core_code_fffffff007ffdfe4:
// 0xfffffff007ffdfe4: mov w8, #0x3016
mov w8, #0x3016
.globl _n51_wifi_core_code_fffffff007ffdfe8
_n51_wifi_core_code_fffffff007ffdfe8:
// 0xfffffff007ffdfe8: adrp x9, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffdfec
_n51_wifi_core_code_fffffff007ffdfec:
// 0xfffffff007ffdfec: add x9, x9, #0x9de
adrp x9, L_n51_core_interface_string_fffffff0072449de@PAGE
add x9, x9, L_n51_core_interface_string_fffffff0072449de@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffdff0
_n51_wifi_core_code_fffffff007ffdff0:
// 0xfffffff007ffdff0: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ffdff4
_n51_wifi_core_code_fffffff007ffdff4:
// 0xfffffff007ffdff4: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ffdff8
_n51_wifi_core_code_fffffff007ffdff8:
// 0xfffffff007ffdff8: adrp x1, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffdffc
_n51_wifi_core_code_fffffff007ffdffc:
// 0xfffffff007ffdffc: add x1, x1, #0x9bc
adrp x1, L_n51_core_interface_string_fffffff0072449bc@PAGE
add x1, x1, L_n51_core_interface_string_fffffff0072449bc@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffe000
_n51_wifi_core_code_fffffff007ffe000:
// 0xfffffff007ffe000: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ffe004
_n51_wifi_core_code_fffffff007ffe004:
// 0xfffffff007ffe004: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ffe008
_n51_wifi_core_code_fffffff007ffe008:
// 0xfffffff007ffe008: ldr w0, [sp, #0x1c]
ldr w0, [sp, #0x1c]
.globl _n51_wifi_core_code_fffffff007ffe00c
_n51_wifi_core_code_fffffff007ffe00c:
// 0xfffffff007ffe00c: b #0xfffffff007ffdfa4
b _n51_wifi_core_code_fffffff007ffdfa4
.globl _n51_wifi_core_code_fffffff007ffe010
_n51_wifi_core_code_fffffff007ffe010:
// 0xfffffff007ffe010: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff007ffe52c
_n51_wifi_core_code_fffffff007ffe52c:
// 0xfffffff007ffe52c: ldr x0, [x0, #0x1ba8]
ldr x0, [x0, #7112]
.globl _n51_wifi_core_code_fffffff007ffe530
_n51_wifi_core_code_fffffff007ffe530:
// 0xfffffff007ffe530: cbz x0, #0xfffffff007ffe54c
cbz x0, _n51_wifi_core_code_fffffff007ffe54c
.globl _n51_wifi_core_code_fffffff007ffe534
_n51_wifi_core_code_fffffff007ffe534:
// 0xfffffff007ffe534: ldr w8, [x0, #0x220]
ldr w8, [x0, #552]
.globl _n51_wifi_core_code_fffffff007ffe538
_n51_wifi_core_code_fffffff007ffe538:
// 0xfffffff007ffe538: cbz w8, #0xfffffff007ffe54c
cbz w8, _n51_wifi_core_code_fffffff007ffe54c
.globl _n51_wifi_core_code_fffffff007ffe53c
_n51_wifi_core_code_fffffff007ffe53c:
// 0xfffffff007ffe53c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ffe540
_n51_wifi_core_code_fffffff007ffe540:
// 0xfffffff007ffe540: ldr x3, [x8, #0x658]
ldr x3, [x8, #1640]
.globl _n51_wifi_core_code_fffffff007ffe544
_n51_wifi_core_code_fffffff007ffe544:
// 0xfffffff007ffe544: mov x1, x2
mov x1, x2
.globl _n51_wifi_core_code_fffffff007ffe548
_n51_wifi_core_code_fffffff007ffe548:
// 0xfffffff007ffe548: br x3
br x3
.globl _n51_wifi_core_code_fffffff007ffe54c
_n51_wifi_core_code_fffffff007ffe54c:
// 0xfffffff007ffe54c: mov w0, #0x2c0
mov w0, #0x2c0
.globl _n51_wifi_core_code_fffffff007ffe550
_n51_wifi_core_code_fffffff007ffe550:
// 0xfffffff007ffe550: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ffe554
_n51_wifi_core_code_fffffff007ffe554:
// 0xfffffff007ffe554: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffe998
_n51_wifi_core_code_fffffff007ffe998:
// 0xfffffff007ffe998: sub sp, sp, #0xa0
sub sp, sp, #0xa0
.globl _n51_wifi_core_code_fffffff007ffe99c
_n51_wifi_core_code_fffffff007ffe99c:
// 0xfffffff007ffe99c: stp x20, x19, [sp, #0x80]
stp x20, x19, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007ffe9a0
_n51_wifi_core_code_fffffff007ffe9a0:
// 0xfffffff007ffe9a0: stp x29, x30, [sp, #0x90]
stp x29, x30, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ffe9a4
_n51_wifi_core_code_fffffff007ffe9a4:
// 0xfffffff007ffe9a4: add x29, sp, #0x90
add x29, sp, #0x90
.globl _n51_wifi_core_code_fffffff007ffe9a8
_n51_wifi_core_code_fffffff007ffe9a8:
// 0xfffffff007ffe9a8: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff007ffe9ac
_n51_wifi_core_code_fffffff007ffe9ac:
// 0xfffffff007ffe9ac: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007ffe9b0
_n51_wifi_core_code_fffffff007ffe9b0:
// 0xfffffff007ffe9b0: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ffe9b4
_n51_wifi_core_code_fffffff007ffe9b4:
// 0xfffffff007ffe9b4: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffe9b8
_n51_wifi_core_code_fffffff007ffe9b8:
// 0xfffffff007ffe9b8: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ffe9bc
_n51_wifi_core_code_fffffff007ffe9bc:
// 0xfffffff007ffe9bc: stur x8, [x29, #-0x18]
stur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff007ffe9c0
_n51_wifi_core_code_fffffff007ffe9c0:
// 0xfffffff007ffe9c0: stp xzr, xzr, [x29, #-0x28]
stp xzr, xzr, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff007ffe9c4
_n51_wifi_core_code_fffffff007ffe9c4:
// 0xfffffff007ffe9c4: mov w1, #0x10
mov w1, #0x10
.globl _n51_wifi_core_code_fffffff007ffe9c8
_n51_wifi_core_code_fffffff007ffe9c8:
// 0xfffffff007ffe9c8: sub x0, x29, #0x28
sub x0, x29, #0x28
.globl _n51_wifi_core_code_fffffff007ffe9cc
_n51_wifi_core_code_fffffff007ffe9cc:
// 0xfffffff007ffe9cc: bl #0xfffffff007ab0f80
bl _proc_selfname
.globl _n51_wifi_core_code_fffffff007ffe9d0
_n51_wifi_core_code_fffffff007ffe9d0:
// 0xfffffff007ffe9d0: ldr w8, [x20, #0x10]
ldr w8, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff007ffe9d4
_n51_wifi_core_code_fffffff007ffe9d4:
// 0xfffffff007ffe9d4: cmp w8, #0x21
cmp w8, #0x21
.globl _n51_wifi_core_code_fffffff007ffe9d8
_n51_wifi_core_code_fffffff007ffe9d8:
// 0xfffffff007ffe9d8: b.lo #0xfffffff007ffe9f8
b.lo _n51_wifi_core_code_fffffff007ffe9f8
.globl _n51_wifi_core_code_fffffff007ffe9dc
_n51_wifi_core_code_fffffff007ffe9dc:
// 0xfffffff007ffe9dc: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ffe9e0
_n51_wifi_core_code_fffffff007ffe9e0:
// 0xfffffff007ffe9e0: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffe9e4
_n51_wifi_core_code_fffffff007ffe9e4:
// 0xfffffff007ffe9e4: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ffe9e8
_n51_wifi_core_code_fffffff007ffe9e8:
// 0xfffffff007ffe9e8: cmp w9, #2
cmp w9, #2
.globl _n51_wifi_core_code_fffffff007ffe9ec
_n51_wifi_core_code_fffffff007ffe9ec:
// 0xfffffff007ffe9ec: b.ge #0xfffffff007ffec1c
b.ge _n51_wifi_core_code_fffffff007ffec1c
.globl _n51_wifi_core_code_fffffff007ffe9f0
_n51_wifi_core_code_fffffff007ffe9f0:
// 0xfffffff007ffe9f0: mov w8, #-0x1fffffff
mov w8, #-0x1fffffff
.globl _n51_wifi_core_code_fffffff007ffe9f4
_n51_wifi_core_code_fffffff007ffe9f4:
// 0xfffffff007ffe9f4: b #0xfffffff007ffebf0
b _n51_wifi_core_code_fffffff007ffebf0
.globl _n51_wifi_core_code_fffffff007ffe9f8
_n51_wifi_core_code_fffffff007ffe9f8:
// 0xfffffff007ffe9f8: ldr x9, [x19, #0x1ba0]
ldr x9, [x19, #7104]
.globl _n51_wifi_core_code_fffffff007ffe9fc
_n51_wifi_core_code_fffffff007ffe9fc:
// 0xfffffff007ffe9fc: cbz x9, #0xfffffff007ffea20
cbz x9, _n51_wifi_core_code_fffffff007ffea20
.globl _n51_wifi_core_code_fffffff007ffea00
_n51_wifi_core_code_fffffff007ffea00:
// 0xfffffff007ffea00: mov w8, #0x442
mov w8, #0x442
.globl _n51_wifi_core_code_fffffff007ffea04
_n51_wifi_core_code_fffffff007ffea04:
// 0xfffffff007ffea04: movk w8, #0xe082, lsl #16
movk w8, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff007ffea08
_n51_wifi_core_code_fffffff007ffea08:
// 0xfffffff007ffea08: ldr w10, [x9, #0x4a0]
ldr w10, [x9, #1192]
.globl _n51_wifi_core_code_fffffff007ffea0c
_n51_wifi_core_code_fffffff007ffea0c:
// 0xfffffff007ffea0c: add w8, w8, #0x16
add w8, w8, #0x16
.globl _n51_wifi_core_code_fffffff007ffea10
_n51_wifi_core_code_fffffff007ffea10:
// 0xfffffff007ffea10: cbnz w10, #0xfffffff007ffebf0
cbnz w10, _n51_wifi_core_code_fffffff007ffebf0
.globl _n51_wifi_core_code_fffffff007ffea14
_n51_wifi_core_code_fffffff007ffea14:
// 0xfffffff007ffea14: ldr x9, [x9, #0x9e8]
ldr x9, [x9, #2544]
.globl _n51_wifi_core_code_fffffff007ffea18
_n51_wifi_core_code_fffffff007ffea18:
// 0xfffffff007ffea18: ldr w9, [x9, #0x1d6c]
ldr w9, [x9, #0x1d6c]
.globl _n51_wifi_core_code_fffffff007ffea1c
_n51_wifi_core_code_fffffff007ffea1c:
// 0xfffffff007ffea1c: cbnz w9, #0xfffffff007ffebf0
cbnz w9, _n51_wifi_core_code_fffffff007ffebf0
.globl _n51_wifi_core_code_fffffff007ffea20
_n51_wifi_core_code_fffffff007ffea20:
// 0xfffffff007ffea20: ldr x8, [x19, #0xa80]
ldr x8, [x19, #2720]
.globl _n51_wifi_core_code_fffffff007ffea24
_n51_wifi_core_code_fffffff007ffea24:
// 0xfffffff007ffea24: ldr w8, [x8, #0xed8]
ldr w8, [x8, #0xed8]
.globl _n51_wifi_core_code_fffffff007ffea28
_n51_wifi_core_code_fffffff007ffea28:
// 0xfffffff007ffea28: cbz w8, #0xfffffff007ffea34
cbz w8, _n51_wifi_core_code_fffffff007ffea34
.globl _n51_wifi_core_code_fffffff007ffea2c
_n51_wifi_core_code_fffffff007ffea2c:
// 0xfffffff007ffea2c: mov w8, #0x10
mov w8, #0x10
.globl _n51_wifi_core_code_fffffff007ffea30
_n51_wifi_core_code_fffffff007ffea30:
// 0xfffffff007ffea30: b #0xfffffff007ffebf0
b _n51_wifi_core_code_fffffff007ffebf0
.globl _n51_wifi_core_code_fffffff007ffea34
_n51_wifi_core_code_fffffff007ffea34:
// 0xfffffff007ffea34: ldrb w8, [x20, #0x648]
ldrb w8, [x20, #0x648]
.globl _n51_wifi_core_code_fffffff007ffea38
_n51_wifi_core_code_fffffff007ffea38:
// 0xfffffff007ffea38: tbz w8, #1, #0xfffffff007ffea48
tbz w8, #1, _n51_wifi_core_code_fffffff007ffea48
.globl _n51_wifi_core_code_fffffff007ffea3c
_n51_wifi_core_code_fffffff007ffea3c:
// 0xfffffff007ffea3c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ffea40
_n51_wifi_core_code_fffffff007ffea40:
// 0xfffffff007ffea40: bl #0xfffffff008018a64
bl _n51_wifi_core_code_fffffff008018a64
.globl _n51_wifi_core_code_fffffff007ffea44
_n51_wifi_core_code_fffffff007ffea44:
// 0xfffffff007ffea44: cbz w0, #0xfffffff007ffeab0
cbz w0, _n51_wifi_core_code_fffffff007ffeab0
.globl _n51_wifi_core_code_fffffff007ffea48
_n51_wifi_core_code_fffffff007ffea48:
// 0xfffffff007ffea48: ldr x8, [x19, #0xa48]
ldr x8, [x19, #2664]
.globl _n51_wifi_core_code_fffffff007ffea4c
_n51_wifi_core_code_fffffff007ffea4c:
// 0xfffffff007ffea4c: ldrb w8, [x8, #0x1bc]
ldrb w8, [x8, #0x1bc]
.globl _n51_wifi_core_code_fffffff007ffea50
_n51_wifi_core_code_fffffff007ffea50:
// 0xfffffff007ffea50: tst w8, #0xffffff87
tst w8, #0xffffff87
.globl _n51_wifi_core_code_fffffff007ffea54
_n51_wifi_core_code_fffffff007ffea54:
// 0xfffffff007ffea54: b.ne #0xfffffff007ffea64
b.ne _n51_wifi_core_code_fffffff007ffea64
.globl _n51_wifi_core_code_fffffff007ffea58
_n51_wifi_core_code_fffffff007ffea58:
// 0xfffffff007ffea58: mov w8, #0x1a34
mov w8, #0x1a34
.globl _n51_wifi_core_code_fffffff007ffea5c
_n51_wifi_core_code_fffffff007ffea5c:
// 0xfffffff007ffea5c: ldrb w8, [x19, x8]
add x8, x8, #32
ldrb w8, [x19, x8]
.globl _n51_wifi_core_code_fffffff007ffea60
_n51_wifi_core_code_fffffff007ffea60:
// 0xfffffff007ffea60: cbz w8, #0xfffffff007ffeac0
cbz w8, _n51_wifi_core_code_fffffff007ffeac0
.globl _n51_wifi_core_code_fffffff007ffea64
_n51_wifi_core_code_fffffff007ffea64:
// 0xfffffff007ffea64: mov w8, #0x2401
mov w8, #0x2401
.globl _n51_wifi_core_code_fffffff007ffea68
_n51_wifi_core_code_fffffff007ffea68:
// 0xfffffff007ffea68: movk w8, #0xe082, lsl #16
movk w8, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff007ffea6c
_n51_wifi_core_code_fffffff007ffea6c:
// 0xfffffff007ffea6c: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ffea70
_n51_wifi_core_code_fffffff007ffea70:
// 0xfffffff007ffea70: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffea74
_n51_wifi_core_code_fffffff007ffea74:
// 0xfffffff007ffea74: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ffea78
_n51_wifi_core_code_fffffff007ffea78:
// 0xfffffff007ffea78: cmp w9, #2
cmp w9, #2
.globl _n51_wifi_core_code_fffffff007ffea7c
_n51_wifi_core_code_fffffff007ffea7c:
// 0xfffffff007ffea7c: b.lt #0xfffffff007ffebf0
b.lt _n51_wifi_core_code_fffffff007ffebf0
.globl _n51_wifi_core_code_fffffff007ffea80
_n51_wifi_core_code_fffffff007ffea80:
// 0xfffffff007ffea80: sub x8, x29, #0x28
sub x8, x29, #0x28
.globl _n51_wifi_core_code_fffffff007ffea84
_n51_wifi_core_code_fffffff007ffea84:
// 0xfffffff007ffea84: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffea88
_n51_wifi_core_code_fffffff007ffea88:
// 0xfffffff007ffea88: mov w8, #0x3322
mov w8, #0x3322
.globl _n51_wifi_core_code_fffffff007ffea8c
_n51_wifi_core_code_fffffff007ffea8c:
// 0xfffffff007ffea8c: adrp x9, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffea90
_n51_wifi_core_code_fffffff007ffea90:
// 0xfffffff007ffea90: add x9, x9, #0x6a9
adrp x9, L_n51_core_interface_string_fffffff0072446a9@PAGE
add x9, x9, L_n51_core_interface_string_fffffff0072446a9@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffea94
_n51_wifi_core_code_fffffff007ffea94:
// 0xfffffff007ffea94: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffea98
_n51_wifi_core_code_fffffff007ffea98:
// 0xfffffff007ffea98: adrp x1, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffea9c
_n51_wifi_core_code_fffffff007ffea9c:
// 0xfffffff007ffea9c: add x1, x1, #0x6b5
adrp x1, L_n51_core_interface_string_fffffff0072446b5@PAGE
add x1, x1, L_n51_core_interface_string_fffffff0072446b5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffeaa0
_n51_wifi_core_code_fffffff007ffeaa0:
// 0xfffffff007ffeaa0: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ffeaa4
_n51_wifi_core_code_fffffff007ffeaa4:
// 0xfffffff007ffeaa4: mov w8, #0x2401
mov w8, #0x2401
.globl _n51_wifi_core_code_fffffff007ffeaa8
_n51_wifi_core_code_fffffff007ffeaa8:
// 0xfffffff007ffeaa8: movk w8, #0xe082, lsl #16
movk w8, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff007ffeaac
_n51_wifi_core_code_fffffff007ffeaac:
// 0xfffffff007ffeaac: b #0xfffffff007ffebf0
b _n51_wifi_core_code_fffffff007ffebf0
.globl _n51_wifi_core_code_fffffff007ffeab0
_n51_wifi_core_code_fffffff007ffeab0:
// 0xfffffff007ffeab0: mov w8, #0x442
mov w8, #0x442
.globl _n51_wifi_core_code_fffffff007ffeab4
_n51_wifi_core_code_fffffff007ffeab4:
// 0xfffffff007ffeab4: movk w8, #0xe082, lsl #16
movk w8, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff007ffeab8
_n51_wifi_core_code_fffffff007ffeab8:
// 0xfffffff007ffeab8: add w8, w8, #0x15
add w8, w8, #0x15
.globl _n51_wifi_core_code_fffffff007ffeabc
_n51_wifi_core_code_fffffff007ffeabc:
// 0xfffffff007ffeabc: b #0xfffffff007ffebf0
b _n51_wifi_core_code_fffffff007ffebf0
.globl _n51_wifi_core_code_fffffff007ffeac0
_n51_wifi_core_code_fffffff007ffeac0:
// 0xfffffff007ffeac0: ldr x8, [x19, #0xa40]
ldr x8, [x19, #2656]
.globl _n51_wifi_core_code_fffffff007ffeac4
_n51_wifi_core_code_fffffff007ffeac4:
// 0xfffffff007ffeac4: ldr w9, [x8, #0x894]
ldr w9, [x8, #0x894]
.globl _n51_wifi_core_code_fffffff007ffeac8
_n51_wifi_core_code_fffffff007ffeac8:
// 0xfffffff007ffeac8: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ffeacc
_n51_wifi_core_code_fffffff007ffeacc:
// 0xfffffff007ffeacc: cbz w9, #0xfffffff007ffeb14
cbz w9, _n51_wifi_core_code_fffffff007ffeb14
.globl _n51_wifi_core_code_fffffff007ffead0
_n51_wifi_core_code_fffffff007ffead0:
// 0xfffffff007ffead0: mov w8, #0x442
mov w8, #0x442
.globl _n51_wifi_core_code_fffffff007ffead4
_n51_wifi_core_code_fffffff007ffead4:
// 0xfffffff007ffead4: movk w8, #0xe082, lsl #16
movk w8, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff007ffead8
_n51_wifi_core_code_fffffff007ffead8:
// 0xfffffff007ffead8: ldr x10, [x0, #0x138]
ldr x10, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffeadc
_n51_wifi_core_code_fffffff007ffeadc:
// 0xfffffff007ffeadc: ldr w10, [x10, #8]
ldr w10, [x10, #8]
.globl _n51_wifi_core_code_fffffff007ffeae0
_n51_wifi_core_code_fffffff007ffeae0:
// 0xfffffff007ffeae0: cmp w10, #2
cmp w10, #2
.globl _n51_wifi_core_code_fffffff007ffeae4
_n51_wifi_core_code_fffffff007ffeae4:
// 0xfffffff007ffeae4: b.lt #0xfffffff007ffebf0
b.lt _n51_wifi_core_code_fffffff007ffebf0
.globl _n51_wifi_core_code_fffffff007ffeae8
_n51_wifi_core_code_fffffff007ffeae8:
// 0xfffffff007ffeae8: sub x8, x29, #0x28
sub x8, x29, #0x28
.globl _n51_wifi_core_code_fffffff007ffeaec
_n51_wifi_core_code_fffffff007ffeaec:
// 0xfffffff007ffeaec: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffeaf0
_n51_wifi_core_code_fffffff007ffeaf0:
// 0xfffffff007ffeaf0: mov w8, #0x3325
mov w8, #0x3325
.globl _n51_wifi_core_code_fffffff007ffeaf4
_n51_wifi_core_code_fffffff007ffeaf4:
// 0xfffffff007ffeaf4: adrp x9, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffeaf8
_n51_wifi_core_code_fffffff007ffeaf8:
// 0xfffffff007ffeaf8: add x9, x9, #0x6a9
adrp x9, L_n51_core_interface_string_fffffff0072446a9@PAGE
add x9, x9, L_n51_core_interface_string_fffffff0072446a9@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffeafc
_n51_wifi_core_code_fffffff007ffeafc:
// 0xfffffff007ffeafc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffeb00
_n51_wifi_core_code_fffffff007ffeb00:
// 0xfffffff007ffeb00: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff007ffeb04
_n51_wifi_core_code_fffffff007ffeb04:
// 0xfffffff007ffeb04: add x1, x1, #0x182
adrp x1, L_n51_core_interface_string_fffffff00723d182@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d182@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffeb08
_n51_wifi_core_code_fffffff007ffeb08:
// 0xfffffff007ffeb08: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ffeb0c
_n51_wifi_core_code_fffffff007ffeb0c:
// 0xfffffff007ffeb0c: mov w8, #0x442
mov w8, #0x442
.globl _n51_wifi_core_code_fffffff007ffeb10
_n51_wifi_core_code_fffffff007ffeb10:
// 0xfffffff007ffeb10: b #0xfffffff007ffeaa8
b _n51_wifi_core_code_fffffff007ffeaa8
.globl _n51_wifi_core_code_fffffff007ffeb14
_n51_wifi_core_code_fffffff007ffeb14:
// 0xfffffff007ffeb14: cbz x0, #0xfffffff007ffebc0
cbz x0, _n51_wifi_core_code_fffffff007ffebc0
.globl _n51_wifi_core_code_fffffff007ffeb18
_n51_wifi_core_code_fffffff007ffeb18:
// 0xfffffff007ffeb18: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffeb1c
_n51_wifi_core_code_fffffff007ffeb1c:
// 0xfffffff007ffeb1c: ldrh w9, [x8, #0x20]
ldrh w9, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007ffeb20
_n51_wifi_core_code_fffffff007ffeb20:
// 0xfffffff007ffeb20: mov w10, #0x8040
mov w10, #0x8040
.globl _n51_wifi_core_code_fffffff007ffeb24
_n51_wifi_core_code_fffffff007ffeb24:
// 0xfffffff007ffeb24: tst w9, w10
tst w9, w10
.globl _n51_wifi_core_code_fffffff007ffeb28
_n51_wifi_core_code_fffffff007ffeb28:
// 0xfffffff007ffeb28: b.eq #0xfffffff007ffebc0
b.eq _n51_wifi_core_code_fffffff007ffebc0
.globl _n51_wifi_core_code_fffffff007ffeb2c
_n51_wifi_core_code_fffffff007ffeb2c:
// 0xfffffff007ffeb2c: ldr w2, [x20, #0x10]
ldr w2, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff007ffeb30
_n51_wifi_core_code_fffffff007ffeb30:
// 0xfffffff007ffeb30: cbz w2, #0xfffffff007ffebb4
cbz w2, _n51_wifi_core_code_fffffff007ffebb4
.globl _n51_wifi_core_code_fffffff007ffeb34
_n51_wifi_core_code_fffffff007ffeb34:
// 0xfffffff007ffeb34: strb wzr, [sp, #0x60]
strb wzr, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffeb38
_n51_wifi_core_code_fffffff007ffeb38:
// 0xfffffff007ffeb38: movi v0.16b, #0
movi v0.16b, #0
.globl _n51_wifi_core_code_fffffff007ffeb3c
_n51_wifi_core_code_fffffff007ffeb3c:
// 0xfffffff007ffeb3c: stp q0, q0, [sp, #0x40]
stp q0, q0, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffeb40
_n51_wifi_core_code_fffffff007ffeb40:
// 0xfffffff007ffeb40: add x1, x20, #0x14
add x1, x20, #0x14
.globl _n51_wifi_core_code_fffffff007ffeb44
_n51_wifi_core_code_fffffff007ffeb44:
// 0xfffffff007ffeb44: add x0, sp, #0x40
add x0, sp, #0x40
.globl _n51_wifi_core_code_fffffff007ffeb48
_n51_wifi_core_code_fffffff007ffeb48:
// 0xfffffff007ffeb48: mov w3, #0x21
mov w3, #0x21
.globl _n51_wifi_core_code_fffffff007ffeb4c
_n51_wifi_core_code_fffffff007ffeb4c:
// 0xfffffff007ffeb4c: bl #0xfffffff00771c540
bl ___memcpy_chk
.globl _n51_wifi_core_code_fffffff007ffeb50
_n51_wifi_core_code_fffffff007ffeb50:
// 0xfffffff007ffeb50: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ffeb54
_n51_wifi_core_code_fffffff007ffeb54:
// 0xfffffff007ffeb54: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffeb58
_n51_wifi_core_code_fffffff007ffeb58:
// 0xfffffff007ffeb58: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffeb5c
_n51_wifi_core_code_fffffff007ffeb5c:
// 0xfffffff007ffeb5c: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ffeb60
_n51_wifi_core_code_fffffff007ffeb60:
// 0xfffffff007ffeb60: b.lt #0xfffffff007ffebc0
b.lt _n51_wifi_core_code_fffffff007ffebc0
.globl _n51_wifi_core_code_fffffff007ffeb64
_n51_wifi_core_code_fffffff007ffeb64:
// 0xfffffff007ffeb64: ldrh w8, [x8, #0x20]
ldrh w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007ffeb68
_n51_wifi_core_code_fffffff007ffeb68:
// 0xfffffff007ffeb68: mov w9, #0x8040
mov w9, #0x8040
.globl _n51_wifi_core_code_fffffff007ffeb6c
_n51_wifi_core_code_fffffff007ffeb6c:
// 0xfffffff007ffeb6c: tst w8, w9
tst w8, w9
.globl _n51_wifi_core_code_fffffff007ffeb70
_n51_wifi_core_code_fffffff007ffeb70:
// 0xfffffff007ffeb70: b.eq #0xfffffff007ffebc0
b.eq _n51_wifi_core_code_fffffff007ffebc0
.globl _n51_wifi_core_code_fffffff007ffeb74
_n51_wifi_core_code_fffffff007ffeb74:
// 0xfffffff007ffeb74: ldr w8, [x20, #0x34]
ldr w8, [x20, #0x34]
.globl _n51_wifi_core_code_fffffff007ffeb78
_n51_wifi_core_code_fffffff007ffeb78:
// 0xfffffff007ffeb78: ldr w9, [x20, #4]
ldr w9, [x20, #4]
.globl _n51_wifi_core_code_fffffff007ffeb7c
_n51_wifi_core_code_fffffff007ffeb7c:
// 0xfffffff007ffeb7c: ldr w10, [x20, #0x44]
ldr w10, [x20, #0x44]
.globl _n51_wifi_core_code_fffffff007ffeb80
_n51_wifi_core_code_fffffff007ffeb80:
// 0xfffffff007ffeb80: add x11, sp, #0x40
add x11, sp, #0x40
.globl _n51_wifi_core_code_fffffff007ffeb84
_n51_wifi_core_code_fffffff007ffeb84:
// 0xfffffff007ffeb84: stp x10, x11, [sp, #0x28]
stp x10, x11, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff007ffeb88
_n51_wifi_core_code_fffffff007ffeb88:
// 0xfffffff007ffeb88: stp x8, x9, [sp, #0x18]
stp x8, x9, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff007ffeb8c
_n51_wifi_core_code_fffffff007ffeb8c:
// 0xfffffff007ffeb8c: sub x9, x29, #0x28
sub x9, x29, #0x28
.globl _n51_wifi_core_code_fffffff007ffeb90
_n51_wifi_core_code_fffffff007ffeb90:
// 0xfffffff007ffeb90: str x9, [sp, #0x10]
str x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffeb94
_n51_wifi_core_code_fffffff007ffeb94:
// 0xfffffff007ffeb94: adrp x8, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffeb98
_n51_wifi_core_code_fffffff007ffeb98:
// 0xfffffff007ffeb98: add x8, x8, #0x6a9
adrp x8, L_n51_core_interface_string_fffffff0072446a9@PAGE
add x8, x8, L_n51_core_interface_string_fffffff0072446a9@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffeb9c
_n51_wifi_core_code_fffffff007ffeb9c:
// 0xfffffff007ffeb9c: adrp x2, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffeba0
_n51_wifi_core_code_fffffff007ffeba0:
// 0xfffffff007ffeba0: add x2, x2, #0x6eb
adrp x2, L_n51_core_interface_string_fffffff0072446eb@PAGE
add x2, x2, L_n51_core_interface_string_fffffff0072446eb@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffeba4
_n51_wifi_core_code_fffffff007ffeba4:
// 0xfffffff007ffeba4: mov w9, #0x332e
mov w9, #0x332e
.globl _n51_wifi_core_code_fffffff007ffeba8
_n51_wifi_core_code_fffffff007ffeba8:
// 0xfffffff007ffeba8: mov w1, #0x8040
mov w1, #0x8040
.globl _n51_wifi_core_code_fffffff007ffebac
_n51_wifi_core_code_fffffff007ffebac:
// 0xfffffff007ffebac: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff007ffebb0
_n51_wifi_core_code_fffffff007ffebb0:
// 0xfffffff007ffebb0: b #0xfffffff007ffec84
b _n51_wifi_core_code_fffffff007ffec84
.globl _n51_wifi_core_code_fffffff007ffebb4
_n51_wifi_core_code_fffffff007ffebb4:
// 0xfffffff007ffebb4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffebb8
_n51_wifi_core_code_fffffff007ffebb8:
// 0xfffffff007ffebb8: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ffebbc
_n51_wifi_core_code_fffffff007ffebbc:
// 0xfffffff007ffebbc: b.ge #0xfffffff007ffec50
b.ge _n51_wifi_core_code_fffffff007ffec50
.globl _n51_wifi_core_code_fffffff007ffebc0
_n51_wifi_core_code_fffffff007ffebc0:
// 0xfffffff007ffebc0: adr x1, #0xfffffff008018c28
adrp x1, _n51_wifi_core_code_fffffff008018c28@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008018c28@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ffebc4
_n51_wifi_core_code_fffffff007ffebc4:
// 0xfffffff007ffebc4: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffebc8
_n51_wifi_core_code_fffffff007ffebc8:
// 0xfffffff007ffebc8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ffebcc
_n51_wifi_core_code_fffffff007ffebcc:
// 0xfffffff007ffebcc: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ffebd0
_n51_wifi_core_code_fffffff007ffebd0:
// 0xfffffff007ffebd0: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ffebd4
_n51_wifi_core_code_fffffff007ffebd4:
// 0xfffffff007ffebd4: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff007ffebd8
_n51_wifi_core_code_fffffff007ffebd8:
// 0xfffffff007ffebd8: ldr x0, [x19, #0xa40]
ldr x0, [x19, #2656]
.globl _n51_wifi_core_code_fffffff007ffebdc
_n51_wifi_core_code_fffffff007ffebdc:
// 0xfffffff007ffebdc: ldr w4, [x19, #0x16a0]
ldr w4, [x19, #5824]
.globl _n51_wifi_core_code_fffffff007ffebe0
_n51_wifi_core_code_fffffff007ffebe0:
// 0xfffffff007ffebe0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ffebe4
_n51_wifi_core_code_fffffff007ffebe4:
// 0xfffffff007ffebe4: mov x3, x19
mov x3, x19
.globl _n51_wifi_core_code_fffffff007ffebe8
_n51_wifi_core_code_fffffff007ffebe8:
// 0xfffffff007ffebe8: bl #0xfffffff008034af0
bl _n51_wifi_core_code_fffffff008034af0
.globl _n51_wifi_core_code_fffffff007ffebec
_n51_wifi_core_code_fffffff007ffebec:
// 0xfffffff007ffebec: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ffebf0
_n51_wifi_core_code_fffffff007ffebf0:
// 0xfffffff007ffebf0: ldur x9, [x29, #-0x18]
ldur x9, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff007ffebf4
_n51_wifi_core_code_fffffff007ffebf4:
// 0xfffffff007ffebf4: adrp x10, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ffebf8
_n51_wifi_core_code_fffffff007ffebf8:
// 0xfffffff007ffebf8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffebfc
_n51_wifi_core_code_fffffff007ffebfc:
// 0xfffffff007ffebfc: ldr x10, [x10, #0x80]
adrp x10, ___stack_chk_guard@GOTPAGE
ldr x10, [x10, ___stack_chk_guard@GOTPAGEOFF]
ldr x10, [x10]
.globl _n51_wifi_core_code_fffffff007ffec00
_n51_wifi_core_code_fffffff007ffec00:
// 0xfffffff007ffec00: cmp x10, x9
cmp x10, x9
.globl _n51_wifi_core_code_fffffff007ffec04
_n51_wifi_core_code_fffffff007ffec04:
// 0xfffffff007ffec04: b.ne #0xfffffff007ffec4c
b.ne _n51_wifi_core_code_fffffff007ffec4c
.globl _n51_wifi_core_code_fffffff007ffec08
_n51_wifi_core_code_fffffff007ffec08:
// 0xfffffff007ffec08: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff007ffec0c
_n51_wifi_core_code_fffffff007ffec0c:
// 0xfffffff007ffec0c: ldp x29, x30, [sp, #0x90]
ldp x29, x30, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ffec10
_n51_wifi_core_code_fffffff007ffec10:
// 0xfffffff007ffec10: ldp x20, x19, [sp, #0x80]
ldp x20, x19, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007ffec14
_n51_wifi_core_code_fffffff007ffec14:
// 0xfffffff007ffec14: add sp, sp, #0xa0
add sp, sp, #0xa0
.globl _n51_wifi_core_code_fffffff007ffec18
_n51_wifi_core_code_fffffff007ffec18:
// 0xfffffff007ffec18: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffec1c
_n51_wifi_core_code_fffffff007ffec1c:
// 0xfffffff007ffec1c: mov w9, #0x20
mov w9, #0x20
.globl _n51_wifi_core_code_fffffff007ffec20
_n51_wifi_core_code_fffffff007ffec20:
// 0xfffffff007ffec20: stp x8, x9, [sp, #0x18]
stp x8, x9, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff007ffec24
_n51_wifi_core_code_fffffff007ffec24:
// 0xfffffff007ffec24: sub x9, x29, #0x28
sub x9, x29, #0x28
.globl _n51_wifi_core_code_fffffff007ffec28
_n51_wifi_core_code_fffffff007ffec28:
// 0xfffffff007ffec28: str x9, [sp, #0x10]
str x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffec2c
_n51_wifi_core_code_fffffff007ffec2c:
// 0xfffffff007ffec2c: mov w8, #0x330d
mov w8, #0x330d
.globl _n51_wifi_core_code_fffffff007ffec30
_n51_wifi_core_code_fffffff007ffec30:
// 0xfffffff007ffec30: adrp x9, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffec34
_n51_wifi_core_code_fffffff007ffec34:
// 0xfffffff007ffec34: add x9, x9, #0x6a9
adrp x9, L_n51_core_interface_string_fffffff0072446a9@PAGE
add x9, x9, L_n51_core_interface_string_fffffff0072446a9@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffec38
_n51_wifi_core_code_fffffff007ffec38:
// 0xfffffff007ffec38: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffec3c
_n51_wifi_core_code_fffffff007ffec3c:
// 0xfffffff007ffec3c: adrp x1, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffec40
_n51_wifi_core_code_fffffff007ffec40:
// 0xfffffff007ffec40: add x1, x1, #0x67e
adrp x1, L_n51_core_interface_string_fffffff00724467e@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00724467e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffec44
_n51_wifi_core_code_fffffff007ffec44:
// 0xfffffff007ffec44: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ffec48
_n51_wifi_core_code_fffffff007ffec48:
// 0xfffffff007ffec48: b #0xfffffff007ffe9f0
b _n51_wifi_core_code_fffffff007ffe9f0
.globl _n51_wifi_core_code_fffffff007ffec4c
_n51_wifi_core_code_fffffff007ffec4c:
// 0xfffffff007ffec4c: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff007ffec50
_n51_wifi_core_code_fffffff007ffec50:
// 0xfffffff007ffec50: ldr w8, [x20, #0x34]
ldr w8, [x20, #0x34]
.globl _n51_wifi_core_code_fffffff007ffec54
_n51_wifi_core_code_fffffff007ffec54:
// 0xfffffff007ffec54: ldr w9, [x20, #4]
ldr w9, [x20, #4]
.globl _n51_wifi_core_code_fffffff007ffec58
_n51_wifi_core_code_fffffff007ffec58:
// 0xfffffff007ffec58: ldr w10, [x20, #0x44]
ldr w10, [x20, #0x44]
.globl _n51_wifi_core_code_fffffff007ffec5c
_n51_wifi_core_code_fffffff007ffec5c:
// 0xfffffff007ffec5c: stp x9, x10, [sp, #0x20]
stp x9, x10, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ffec60
_n51_wifi_core_code_fffffff007ffec60:
// 0xfffffff007ffec60: sub x9, x29, #0x28
sub x9, x29, #0x28
.globl _n51_wifi_core_code_fffffff007ffec64
_n51_wifi_core_code_fffffff007ffec64:
// 0xfffffff007ffec64: stp x9, x8, [sp, #0x10]
stp x9, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffec68
_n51_wifi_core_code_fffffff007ffec68:
// 0xfffffff007ffec68: mov w8, #0x3330
mov w8, #0x3330
.globl _n51_wifi_core_code_fffffff007ffec6c
_n51_wifi_core_code_fffffff007ffec6c:
// 0xfffffff007ffec6c: adrp x9, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffec70
_n51_wifi_core_code_fffffff007ffec70:
// 0xfffffff007ffec70: add x9, x9, #0x6a9
adrp x9, L_n51_core_interface_string_fffffff0072446a9@PAGE
add x9, x9, L_n51_core_interface_string_fffffff0072446a9@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffec74
_n51_wifi_core_code_fffffff007ffec74:
// 0xfffffff007ffec74: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffec78
_n51_wifi_core_code_fffffff007ffec78:
// 0xfffffff007ffec78: adrp x2, #0xfffffff007244000
nop
.globl _n51_wifi_core_code_fffffff007ffec7c
_n51_wifi_core_code_fffffff007ffec7c:
// 0xfffffff007ffec7c: add x2, x2, #0x737
adrp x2, L_n51_core_interface_string_fffffff007244737@PAGE
add x2, x2, L_n51_core_interface_string_fffffff007244737@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffec80
_n51_wifi_core_code_fffffff007ffec80:
// 0xfffffff007ffec80: mov w1, #0x8040
mov w1, #0x8040
.globl _n51_wifi_core_code_fffffff007ffec84
_n51_wifi_core_code_fffffff007ffec84:
// 0xfffffff007ffec84: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007ffec88
_n51_wifi_core_code_fffffff007ffec88:
// 0xfffffff007ffec88: b #0xfffffff007ffebc0
b _n51_wifi_core_code_fffffff007ffebc0
.globl _n51_wifi_core_code_fffffff007ffec8c
_n51_wifi_core_code_fffffff007ffec8c:
// 0xfffffff007ffec8c: mov w8, #0x16
mov w8, #0x16
.globl _n51_wifi_core_code_fffffff007ffec90
_n51_wifi_core_code_fffffff007ffec90:
// 0xfffffff007ffec90: cbz x1, #0xfffffff007ffecd8
cbz x1, _n51_wifi_core_code_fffffff007ffecd8
.globl _n51_wifi_core_code_fffffff007ffec94
_n51_wifi_core_code_fffffff007ffec94:
// 0xfffffff007ffec94: cbz x2, #0xfffffff007ffecd8
cbz x2, _n51_wifi_core_code_fffffff007ffecd8
.globl _n51_wifi_core_code_fffffff007ffec98
_n51_wifi_core_code_fffffff007ffec98:
// 0xfffffff007ffec98: ldr x9, [x0, #0x1ba0]
ldr x9, [x0, #7104]
.globl _n51_wifi_core_code_fffffff007ffec9c
_n51_wifi_core_code_fffffff007ffec9c:
// 0xfffffff007ffec9c: cbz x9, #0xfffffff007ffecbc
cbz x9, _n51_wifi_core_code_fffffff007ffecbc
.globl _n51_wifi_core_code_fffffff007ffeca0
_n51_wifi_core_code_fffffff007ffeca0:
// 0xfffffff007ffeca0: mov w8, #0x458
mov w8, #0x458
.globl _n51_wifi_core_code_fffffff007ffeca4
_n51_wifi_core_code_fffffff007ffeca4:
// 0xfffffff007ffeca4: movk w8, #0xe082, lsl #16
movk w8, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff007ffeca8
_n51_wifi_core_code_fffffff007ffeca8:
// 0xfffffff007ffeca8: ldr w10, [x9, #0x4a0]
ldr w10, [x9, #1192]
.globl _n51_wifi_core_code_fffffff007ffecac
_n51_wifi_core_code_fffffff007ffecac:
// 0xfffffff007ffecac: cbnz w10, #0xfffffff007ffecd8
cbnz w10, _n51_wifi_core_code_fffffff007ffecd8
.globl _n51_wifi_core_code_fffffff007ffecb0
_n51_wifi_core_code_fffffff007ffecb0:
// 0xfffffff007ffecb0: ldr x9, [x9, #0x9e8]
ldr x9, [x9, #2544]
.globl _n51_wifi_core_code_fffffff007ffecb4
_n51_wifi_core_code_fffffff007ffecb4:
// 0xfffffff007ffecb4: ldr w9, [x9, #0x1d6c]
ldr w9, [x9, #0x1d6c]
.globl _n51_wifi_core_code_fffffff007ffecb8
_n51_wifi_core_code_fffffff007ffecb8:
// 0xfffffff007ffecb8: cbnz w9, #0xfffffff007ffecd8
cbnz w9, _n51_wifi_core_code_fffffff007ffecd8
.globl _n51_wifi_core_code_fffffff007ffecbc
_n51_wifi_core_code_fffffff007ffecbc:
// 0xfffffff007ffecbc: ldr w8, [x2, #4]
ldr w8, [x2, #4]
.globl _n51_wifi_core_code_fffffff007ffecc0
_n51_wifi_core_code_fffffff007ffecc0:
// 0xfffffff007ffecc0: cmp w8, #0x10
cmp w8, #0x10
.globl _n51_wifi_core_code_fffffff007ffecc4
_n51_wifi_core_code_fffffff007ffecc4:
// 0xfffffff007ffecc4: b.hi #0xfffffff007ffecd4
b.hi _n51_wifi_core_code_fffffff007ffecd4
.globl _n51_wifi_core_code_fffffff007ffecc8
_n51_wifi_core_code_fffffff007ffecc8:
// 0xfffffff007ffecc8: ldr w8, [x2, #0x388]
ldr w8, [x2, #0x388]
.globl _n51_wifi_core_code_fffffff007ffeccc
_n51_wifi_core_code_fffffff007ffeccc:
// 0xfffffff007ffeccc: cmp w8, #0xb4
cmp w8, #0xb4
.globl _n51_wifi_core_code_fffffff007ffecd0
_n51_wifi_core_code_fffffff007ffecd0:
// 0xfffffff007ffecd0: b.ls #0xfffffff007ffece0
b.ls _n51_wifi_core_code_fffffff007ffece0
.globl _n51_wifi_core_code_fffffff007ffecd4
_n51_wifi_core_code_fffffff007ffecd4:
// 0xfffffff007ffecd4: mov w8, #0x16
mov w8, #0x16
.globl _n51_wifi_core_code_fffffff007ffecd8
_n51_wifi_core_code_fffffff007ffecd8:
// 0xfffffff007ffecd8: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff007ffecdc
_n51_wifi_core_code_fffffff007ffecdc:
// 0xfffffff007ffecdc: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffece0
_n51_wifi_core_code_fffffff007ffece0:
// 0xfffffff007ffece0: mov w8, #0x1a23
mov w8, #0x1a23
.globl _n51_wifi_core_code_fffffff007ffece4
_n51_wifi_core_code_fffffff007ffece4:
// 0xfffffff007ffece4: ldrb w8, [x0, x8]
add x8, x8, #32
ldrb w8, [x0, x8]
.globl _n51_wifi_core_code_fffffff007ffece8
_n51_wifi_core_code_fffffff007ffece8:
// 0xfffffff007ffece8: tbnz w8, #3, #0xfffffff007ffecf0
tbnz w8, #3, _n51_wifi_core_code_fffffff007ffecf0
.globl _n51_wifi_core_code_fffffff007ffecec
_n51_wifi_core_code_fffffff007ffecec:
// 0xfffffff007ffecec: str wzr, [x2, #0x388]
str wzr, [x2, #0x388]
.globl _n51_wifi_core_code_fffffff007ffecf0
_n51_wifi_core_code_fffffff007ffecf0:
// 0xfffffff007ffecf0: ldr x0, [x0, #0xa88]
ldr x0, [x0, #2728]
.globl _n51_wifi_core_code_fffffff007ffecf4
_n51_wifi_core_code_fffffff007ffecf4:
// 0xfffffff007ffecf4: mov x1, x2
mov x1, x2
.globl _n51_wifi_core_code_fffffff007ffecf8
_n51_wifi_core_code_fffffff007ffecf8:
// 0xfffffff007ffecf8: b #0xfffffff007ff08ec
b _n51_wifi_core_code_fffffff007ff08ec
.globl _n51_wifi_core_code_fffffff008000548
_n51_wifi_core_code_fffffff008000548:
// 0xfffffff008000548: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff00800054c
_n51_wifi_core_code_fffffff00800054c:
// 0xfffffff00800054c: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008000550
_n51_wifi_core_code_fffffff008000550:
// 0xfffffff008000550: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008000554
_n51_wifi_core_code_fffffff008000554:
// 0xfffffff008000554: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff008000558
_n51_wifi_core_code_fffffff008000558:
// 0xfffffff008000558: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00800055c
_n51_wifi_core_code_fffffff00800055c:
// 0xfffffff00800055c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008000560
_n51_wifi_core_code_fffffff008000560:
// 0xfffffff008000560: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008000564
_n51_wifi_core_code_fffffff008000564:
// 0xfffffff008000564: nop 
nop 
.globl _n51_wifi_core_code_fffffff008000568
_n51_wifi_core_code_fffffff008000568:
// 0xfffffff008000568: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff00800056c
_n51_wifi_core_code_fffffff00800056c:
// 0xfffffff00800056c: stur x8, [x29, #-0x18]
stur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff008000570
_n51_wifi_core_code_fffffff008000570:
// 0xfffffff008000570: stp xzr, xzr, [sp, #0x28]
stp xzr, xzr, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008000574
_n51_wifi_core_code_fffffff008000574:
// 0xfffffff008000574: mov w1, #0x10
mov w1, #0x10
.globl _n51_wifi_core_code_fffffff008000578
_n51_wifi_core_code_fffffff008000578:
// 0xfffffff008000578: add x0, sp, #0x28
add x0, sp, #0x28
.globl _n51_wifi_core_code_fffffff00800057c
_n51_wifi_core_code_fffffff00800057c:
// 0xfffffff00800057c: bl #0xfffffff007ab0f80
bl _proc_selfname
.globl _n51_wifi_core_code_fffffff008000580
_n51_wifi_core_code_fffffff008000580:
// 0xfffffff008000580: mov w8, #0x1a22
mov w8, #0x1a22
.globl _n51_wifi_core_code_fffffff008000584
_n51_wifi_core_code_fffffff008000584:
// 0xfffffff008000584: ldrb w8, [x19, x8]
add x8, x8, #32
ldrb w8, [x19, x8]
.globl _n51_wifi_core_code_fffffff008000588
_n51_wifi_core_code_fffffff008000588:
// 0xfffffff008000588: tbnz w8, #1, #0xfffffff0080005a8
tbnz w8, #1, _n51_wifi_core_code_fffffff0080005a8
.globl _n51_wifi_core_code_fffffff00800058c
_n51_wifi_core_code_fffffff00800058c:
// 0xfffffff00800058c: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008000590
_n51_wifi_core_code_fffffff008000590:
// 0xfffffff008000590: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008000594
_n51_wifi_core_code_fffffff008000594:
// 0xfffffff008000594: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008000598
_n51_wifi_core_code_fffffff008000598:
// 0xfffffff008000598: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00800059c
_n51_wifi_core_code_fffffff00800059c:
// 0xfffffff00800059c: b.ge #0xfffffff008000708
b.ge _n51_wifi_core_code_fffffff008000708
.globl _n51_wifi_core_code_fffffff0080005a0
_n51_wifi_core_code_fffffff0080005a0:
// 0xfffffff0080005a0: mov w0, #0x2d
mov w0, #0x2d
.globl _n51_wifi_core_code_fffffff0080005a4
_n51_wifi_core_code_fffffff0080005a4:
// 0xfffffff0080005a4: b #0xfffffff0080006e0
b _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff0080005a8
_n51_wifi_core_code_fffffff0080005a8:
// 0xfffffff0080005a8: ldr x8, [x19, #0x1ba0]
ldr x8, [x19, #7104]
.globl _n51_wifi_core_code_fffffff0080005ac
_n51_wifi_core_code_fffffff0080005ac:
// 0xfffffff0080005ac: cbz x8, #0xfffffff0080005d0
cbz x8, _n51_wifi_core_code_fffffff0080005d0
.globl _n51_wifi_core_code_fffffff0080005b0
_n51_wifi_core_code_fffffff0080005b0:
// 0xfffffff0080005b0: mov w9, #0x442
mov w9, #0x442
.globl _n51_wifi_core_code_fffffff0080005b4
_n51_wifi_core_code_fffffff0080005b4:
// 0xfffffff0080005b4: movk w9, #0xe082, lsl #16
movk w9, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff0080005b8
_n51_wifi_core_code_fffffff0080005b8:
// 0xfffffff0080005b8: ldr w10, [x8, #0x4a0]
ldr w10, [x8, #1192]
.globl _n51_wifi_core_code_fffffff0080005bc
_n51_wifi_core_code_fffffff0080005bc:
// 0xfffffff0080005bc: add w0, w9, #0x16
add w0, w9, #0x16
.globl _n51_wifi_core_code_fffffff0080005c0
_n51_wifi_core_code_fffffff0080005c0:
// 0xfffffff0080005c0: cbnz w10, #0xfffffff0080006e0
cbnz w10, _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff0080005c4
_n51_wifi_core_code_fffffff0080005c4:
// 0xfffffff0080005c4: ldr x8, [x8, #0x9e8]
ldr x8, [x8, #2544]
.globl _n51_wifi_core_code_fffffff0080005c8
_n51_wifi_core_code_fffffff0080005c8:
// 0xfffffff0080005c8: ldr w8, [x8, #0x1d6c]
ldr w8, [x8, #0x1d6c]
.globl _n51_wifi_core_code_fffffff0080005cc
_n51_wifi_core_code_fffffff0080005cc:
// 0xfffffff0080005cc: cbnz w8, #0xfffffff0080006e0
cbnz w8, _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff0080005d0
_n51_wifi_core_code_fffffff0080005d0:
// 0xfffffff0080005d0: ldr x8, [x19, #0xa48]
ldr x8, [x19, #2664]
.globl _n51_wifi_core_code_fffffff0080005d4
_n51_wifi_core_code_fffffff0080005d4:
// 0xfffffff0080005d4: ldrb w8, [x8, #0x1bc]
ldrb w8, [x8, #0x1bc]
.globl _n51_wifi_core_code_fffffff0080005d8
_n51_wifi_core_code_fffffff0080005d8:
// 0xfffffff0080005d8: tst w8, #0xffffff87
tst w8, #0xffffff87
.globl _n51_wifi_core_code_fffffff0080005dc
_n51_wifi_core_code_fffffff0080005dc:
// 0xfffffff0080005dc: b.eq #0xfffffff00800062c
b.eq _n51_wifi_core_code_fffffff00800062c
.globl _n51_wifi_core_code_fffffff0080005e0
_n51_wifi_core_code_fffffff0080005e0:
// 0xfffffff0080005e0: mov w0, #0x2401
mov w0, #0x2401
.globl _n51_wifi_core_code_fffffff0080005e4
_n51_wifi_core_code_fffffff0080005e4:
// 0xfffffff0080005e4: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff0080005e8
_n51_wifi_core_code_fffffff0080005e8:
// 0xfffffff0080005e8: ldr x8, [x19, #0x1db0]
ldr x8, [x19, #7632]
.globl _n51_wifi_core_code_fffffff0080005ec
_n51_wifi_core_code_fffffff0080005ec:
// 0xfffffff0080005ec: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff0080005f0
_n51_wifi_core_code_fffffff0080005f0:
// 0xfffffff0080005f0: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff0080005f4
_n51_wifi_core_code_fffffff0080005f4:
// 0xfffffff0080005f4: cmp w9, #2
cmp w9, #2
.globl _n51_wifi_core_code_fffffff0080005f8
_n51_wifi_core_code_fffffff0080005f8:
// 0xfffffff0080005f8: b.lt #0xfffffff0080006e0
b.lt _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff0080005fc
_n51_wifi_core_code_fffffff0080005fc:
// 0xfffffff0080005fc: add x9, sp, #0x28
add x9, sp, #0x28
.globl _n51_wifi_core_code_fffffff008000600
_n51_wifi_core_code_fffffff008000600:
// 0xfffffff008000600: str x9, [sp, #0x10]
str x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008000604
_n51_wifi_core_code_fffffff008000604:
// 0xfffffff008000604: mov w9, #0x5710
mov w9, #0x5710
.globl _n51_wifi_core_code_fffffff008000608
_n51_wifi_core_code_fffffff008000608:
// 0xfffffff008000608: adrp x10, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff00800060c
_n51_wifi_core_code_fffffff00800060c:
// 0xfffffff00800060c: add x10, x10, #0x1d8
adrp x10, L_n51_core_interface_string_fffffff00723d1d8@PAGE
add x10, x10, L_n51_core_interface_string_fffffff00723d1d8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000610
_n51_wifi_core_code_fffffff008000610:
// 0xfffffff008000610: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff008000614
_n51_wifi_core_code_fffffff008000614:
// 0xfffffff008000614: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000618
_n51_wifi_core_code_fffffff008000618:
// 0xfffffff008000618: add x1, x1, #0x147
adrp x1, L_n51_core_interface_string_fffffff00723d147@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d147@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800061c
_n51_wifi_core_code_fffffff00800061c:
// 0xfffffff00800061c: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008000620
_n51_wifi_core_code_fffffff008000620:
// 0xfffffff008000620: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff008000624
_n51_wifi_core_code_fffffff008000624:
// 0xfffffff008000624: mov w0, #0x2401
mov w0, #0x2401
.globl _n51_wifi_core_code_fffffff008000628
_n51_wifi_core_code_fffffff008000628:
// 0xfffffff008000628: b #0xfffffff008000680
b _n51_wifi_core_code_fffffff008000680
.globl _n51_wifi_core_code_fffffff00800062c
_n51_wifi_core_code_fffffff00800062c:
// 0xfffffff00800062c: ldr x8, [x19, #0xa40]
ldr x8, [x19, #2656]
.globl _n51_wifi_core_code_fffffff008000630
_n51_wifi_core_code_fffffff008000630:
// 0xfffffff008000630: ldr w9, [x8, #0x894]
ldr w9, [x8, #0x894]
.globl _n51_wifi_core_code_fffffff008000634
_n51_wifi_core_code_fffffff008000634:
// 0xfffffff008000634: cbz w9, #0xfffffff008000688
cbz w9, _n51_wifi_core_code_fffffff008000688
.globl _n51_wifi_core_code_fffffff008000638
_n51_wifi_core_code_fffffff008000638:
// 0xfffffff008000638: mov w0, #0x442
mov w0, #0x442
.globl _n51_wifi_core_code_fffffff00800063c
_n51_wifi_core_code_fffffff00800063c:
// 0xfffffff00800063c: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff008000640
_n51_wifi_core_code_fffffff008000640:
// 0xfffffff008000640: ldr x8, [x19, #0x1db0]
ldr x8, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008000644
_n51_wifi_core_code_fffffff008000644:
// 0xfffffff008000644: ldr x10, [x8, #0x138]
ldr x10, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff008000648
_n51_wifi_core_code_fffffff008000648:
// 0xfffffff008000648: ldr w10, [x10, #8]
ldr w10, [x10, #8]
.globl _n51_wifi_core_code_fffffff00800064c
_n51_wifi_core_code_fffffff00800064c:
// 0xfffffff00800064c: cmp w10, #2
cmp w10, #2
.globl _n51_wifi_core_code_fffffff008000650
_n51_wifi_core_code_fffffff008000650:
// 0xfffffff008000650: b.lt #0xfffffff0080006e0
b.lt _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff008000654
_n51_wifi_core_code_fffffff008000654:
// 0xfffffff008000654: add x10, sp, #0x28
add x10, sp, #0x28
.globl _n51_wifi_core_code_fffffff008000658
_n51_wifi_core_code_fffffff008000658:
// 0xfffffff008000658: stp x10, x9, [sp, #0x10]
stp x10, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00800065c
_n51_wifi_core_code_fffffff00800065c:
// 0xfffffff00800065c: mov w9, #0x5713
mov w9, #0x5713
.globl _n51_wifi_core_code_fffffff008000660
_n51_wifi_core_code_fffffff008000660:
// 0xfffffff008000660: adrp x10, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000664
_n51_wifi_core_code_fffffff008000664:
// 0xfffffff008000664: add x10, x10, #0x1d8
adrp x10, L_n51_core_interface_string_fffffff00723d1d8@PAGE
add x10, x10, L_n51_core_interface_string_fffffff00723d1d8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000668
_n51_wifi_core_code_fffffff008000668:
// 0xfffffff008000668: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff00800066c
_n51_wifi_core_code_fffffff00800066c:
// 0xfffffff00800066c: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000670
_n51_wifi_core_code_fffffff008000670:
// 0xfffffff008000670: add x1, x1, #0x182
adrp x1, L_n51_core_interface_string_fffffff00723d182@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d182@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000674
_n51_wifi_core_code_fffffff008000674:
// 0xfffffff008000674: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008000678
_n51_wifi_core_code_fffffff008000678:
// 0xfffffff008000678: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff00800067c
_n51_wifi_core_code_fffffff00800067c:
// 0xfffffff00800067c: mov w0, #0x442
mov w0, #0x442
.globl _n51_wifi_core_code_fffffff008000680
_n51_wifi_core_code_fffffff008000680:
// 0xfffffff008000680: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff008000684
_n51_wifi_core_code_fffffff008000684:
// 0xfffffff008000684: b #0xfffffff0080006e0
b _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff008000688
_n51_wifi_core_code_fffffff008000688:
// 0xfffffff008000688: ldr x0, [x19, #0xa80]
ldr x0, [x19, #2720]
.globl _n51_wifi_core_code_fffffff00800068c
_n51_wifi_core_code_fffffff00800068c:
// 0xfffffff00800068c: ldr w8, [x0, #0xed8]
ldr w8, [x0, #0xed8]
.globl _n51_wifi_core_code_fffffff008000690
_n51_wifi_core_code_fffffff008000690:
// 0xfffffff008000690: cbz w8, #0xfffffff0080006b0
cbz w8, _n51_wifi_core_code_fffffff0080006b0
.globl _n51_wifi_core_code_fffffff008000694
_n51_wifi_core_code_fffffff008000694:
// 0xfffffff008000694: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008000698
_n51_wifi_core_code_fffffff008000698:
// 0xfffffff008000698: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00800069c
_n51_wifi_core_code_fffffff00800069c:
// 0xfffffff00800069c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080006a0
_n51_wifi_core_code_fffffff0080006a0:
// 0xfffffff0080006a0: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff0080006a4
_n51_wifi_core_code_fffffff0080006a4:
// 0xfffffff0080006a4: b.ge #0xfffffff00800072c
b.ge _n51_wifi_core_code_fffffff00800072c
.globl _n51_wifi_core_code_fffffff0080006a8
_n51_wifi_core_code_fffffff0080006a8:
// 0xfffffff0080006a8: mov w0, #0x10
mov w0, #0x10
.globl _n51_wifi_core_code_fffffff0080006ac
_n51_wifi_core_code_fffffff0080006ac:
// 0xfffffff0080006ac: b #0xfffffff0080006e0
b _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff0080006b0
_n51_wifi_core_code_fffffff0080006b0:
// 0xfffffff0080006b0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080006b4
_n51_wifi_core_code_fffffff0080006b4:
// 0xfffffff0080006b4: bl #0xfffffff007fea6d4
bl _n51_wifi_core_code_fffffff007fea6d4
.globl _n51_wifi_core_code_fffffff0080006b8
_n51_wifi_core_code_fffffff0080006b8:
// 0xfffffff0080006b8: cbnz w0, #0xfffffff0080006e0
cbnz w0, _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff0080006bc
_n51_wifi_core_code_fffffff0080006bc:
// 0xfffffff0080006bc: ldr x0, [x19, #0xa80]
ldr x0, [x19, #2720]
.globl _n51_wifi_core_code_fffffff0080006c0
_n51_wifi_core_code_fffffff0080006c0:
// 0xfffffff0080006c0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080006c4
_n51_wifi_core_code_fffffff0080006c4:
// 0xfffffff0080006c4: bl #0xfffffff007fea93c
bl _n51_wifi_core_code_fffffff007fea93c
.globl _n51_wifi_core_code_fffffff0080006c8
_n51_wifi_core_code_fffffff0080006c8:
// 0xfffffff0080006c8: cbz w0, #0xfffffff0080006e0
cbz w0, _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff0080006cc
_n51_wifi_core_code_fffffff0080006cc:
// 0xfffffff0080006cc: ldr x20, [x19, #0x1db0]
ldr x20, [x19, #7632]
.globl _n51_wifi_core_code_fffffff0080006d0
_n51_wifi_core_code_fffffff0080006d0:
// 0xfffffff0080006d0: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff0080006d4
_n51_wifi_core_code_fffffff0080006d4:
// 0xfffffff0080006d4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080006d8
_n51_wifi_core_code_fffffff0080006d8:
// 0xfffffff0080006d8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080006dc
_n51_wifi_core_code_fffffff0080006dc:
// 0xfffffff0080006dc: b.ge #0xfffffff008000750
b.ge _n51_wifi_core_code_fffffff008000750
.globl _n51_wifi_core_code_fffffff0080006e0
_n51_wifi_core_code_fffffff0080006e0:
// 0xfffffff0080006e0: ldur x8, [x29, #-0x18]
ldur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff0080006e4
_n51_wifi_core_code_fffffff0080006e4:
// 0xfffffff0080006e4: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff0080006e8
_n51_wifi_core_code_fffffff0080006e8:
// 0xfffffff0080006e8: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080006ec
_n51_wifi_core_code_fffffff0080006ec:
// 0xfffffff0080006ec: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff0080006f0
_n51_wifi_core_code_fffffff0080006f0:
// 0xfffffff0080006f0: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff0080006f4
_n51_wifi_core_code_fffffff0080006f4:
// 0xfffffff0080006f4: b.ne #0xfffffff008000794
b.ne _n51_wifi_core_code_fffffff008000794
.globl _n51_wifi_core_code_fffffff0080006f8
_n51_wifi_core_code_fffffff0080006f8:
// 0xfffffff0080006f8: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080006fc
_n51_wifi_core_code_fffffff0080006fc:
// 0xfffffff0080006fc: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008000700
_n51_wifi_core_code_fffffff008000700:
// 0xfffffff008000700: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff008000704
_n51_wifi_core_code_fffffff008000704:
// 0xfffffff008000704: ret 
ret 
.globl _n51_wifi_core_code_fffffff008000708
_n51_wifi_core_code_fffffff008000708:
// 0xfffffff008000708: adrp x8, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff00800070c
_n51_wifi_core_code_fffffff00800070c:
// 0xfffffff00800070c: add x8, x8, #0x1d8
adrp x8, L_n51_core_interface_string_fffffff00723d1d8@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723d1d8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000710
_n51_wifi_core_code_fffffff008000710:
// 0xfffffff008000710: mov w9, #0x5703
mov w9, #0x5703
.globl _n51_wifi_core_code_fffffff008000714
_n51_wifi_core_code_fffffff008000714:
// 0xfffffff008000714: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008000718
_n51_wifi_core_code_fffffff008000718:
// 0xfffffff008000718: stp x9, x8, [sp, #8]
stp x9, x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00800071c
_n51_wifi_core_code_fffffff00800071c:
// 0xfffffff00800071c: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000720
_n51_wifi_core_code_fffffff008000720:
// 0xfffffff008000720: add x1, x1, #0x10c
adrp x1, L_n51_core_interface_string_fffffff00723d10c@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d10c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000724
_n51_wifi_core_code_fffffff008000724:
// 0xfffffff008000724: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008000728
_n51_wifi_core_code_fffffff008000728:
// 0xfffffff008000728: b #0xfffffff0080005a0
b _n51_wifi_core_code_fffffff0080005a0
.globl _n51_wifi_core_code_fffffff00800072c
_n51_wifi_core_code_fffffff00800072c:
// 0xfffffff00800072c: adrp x8, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000730
_n51_wifi_core_code_fffffff008000730:
// 0xfffffff008000730: add x8, x8, #0x1d8
adrp x8, L_n51_core_interface_string_fffffff00723d1d8@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723d1d8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000734
_n51_wifi_core_code_fffffff008000734:
// 0xfffffff008000734: mov w9, #0x5718
mov w9, #0x5718
.globl _n51_wifi_core_code_fffffff008000738
_n51_wifi_core_code_fffffff008000738:
// 0xfffffff008000738: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00800073c
_n51_wifi_core_code_fffffff00800073c:
// 0xfffffff00800073c: stp x9, x8, [sp, #8]
stp x9, x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008000740
_n51_wifi_core_code_fffffff008000740:
// 0xfffffff008000740: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000744
_n51_wifi_core_code_fffffff008000744:
// 0xfffffff008000744: add x1, x1, #0x1e3
adrp x1, L_n51_core_interface_string_fffffff00723d1e3@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d1e3@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000748
_n51_wifi_core_code_fffffff008000748:
// 0xfffffff008000748: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff00800074c
_n51_wifi_core_code_fffffff00800074c:
// 0xfffffff00800074c: b #0xfffffff0080006a8
b _n51_wifi_core_code_fffffff0080006a8
.globl _n51_wifi_core_code_fffffff008000750
_n51_wifi_core_code_fffffff008000750:
// 0xfffffff008000750: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008000754
_n51_wifi_core_code_fffffff008000754:
// 0xfffffff008000754: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff008000758
_n51_wifi_core_code_fffffff008000758:
// 0xfffffff008000758: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff00800075c
_n51_wifi_core_code_fffffff00800075c:
// 0xfffffff00800075c: str w0, [sp, #0x24]
str w0, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff008000760
_n51_wifi_core_code_fffffff008000760:
// 0xfffffff008000760: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008000764
_n51_wifi_core_code_fffffff008000764:
// 0xfffffff008000764: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008000768
_n51_wifi_core_code_fffffff008000768:
// 0xfffffff008000768: mov w8, #0x5724
mov w8, #0x5724
.globl _n51_wifi_core_code_fffffff00800076c
_n51_wifi_core_code_fffffff00800076c:
// 0xfffffff00800076c: adrp x9, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000770
_n51_wifi_core_code_fffffff008000770:
// 0xfffffff008000770: add x9, x9, #0x1d8
adrp x9, L_n51_core_interface_string_fffffff00723d1d8@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723d1d8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000774
_n51_wifi_core_code_fffffff008000774:
// 0xfffffff008000774: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008000778
_n51_wifi_core_code_fffffff008000778:
// 0xfffffff008000778: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff00800077c
_n51_wifi_core_code_fffffff00800077c:
// 0xfffffff00800077c: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000780
_n51_wifi_core_code_fffffff008000780:
// 0xfffffff008000780: add x1, x1, #0x202
adrp x1, L_n51_core_interface_string_fffffff00723d202@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d202@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000784
_n51_wifi_core_code_fffffff008000784:
// 0xfffffff008000784: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008000788
_n51_wifi_core_code_fffffff008000788:
// 0xfffffff008000788: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00800078c
_n51_wifi_core_code_fffffff00800078c:
// 0xfffffff00800078c: ldr w0, [sp, #0x24]
ldr w0, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff008000790
_n51_wifi_core_code_fffffff008000790:
// 0xfffffff008000790: b #0xfffffff0080006e0
b _n51_wifi_core_code_fffffff0080006e0
.globl _n51_wifi_core_code_fffffff008000794
_n51_wifi_core_code_fffffff008000794:
// 0xfffffff008000794: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff008000798
_n51_wifi_core_code_fffffff008000798:
// 0xfffffff008000798: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff00800079c
_n51_wifi_core_code_fffffff00800079c:
// 0xfffffff00800079c: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080007a0
_n51_wifi_core_code_fffffff0080007a0:
// 0xfffffff0080007a0: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080007a4
_n51_wifi_core_code_fffffff0080007a4:
// 0xfffffff0080007a4: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080007a8
_n51_wifi_core_code_fffffff0080007a8:
// 0xfffffff0080007a8: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff0080007ac
_n51_wifi_core_code_fffffff0080007ac:
// 0xfffffff0080007ac: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080007b0
_n51_wifi_core_code_fffffff0080007b0:
// 0xfffffff0080007b0: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff0080007b4
_n51_wifi_core_code_fffffff0080007b4:
// 0xfffffff0080007b4: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080007b8
_n51_wifi_core_code_fffffff0080007b8:
// 0xfffffff0080007b8: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff0080007bc
_n51_wifi_core_code_fffffff0080007bc:
// 0xfffffff0080007bc: stur x8, [x29, #-0x18]
stur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff0080007c0
_n51_wifi_core_code_fffffff0080007c0:
// 0xfffffff0080007c0: stp xzr, xzr, [sp, #0x28]
stp xzr, xzr, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff0080007c4
_n51_wifi_core_code_fffffff0080007c4:
// 0xfffffff0080007c4: mov w1, #0x10
mov w1, #0x10
.globl _n51_wifi_core_code_fffffff0080007c8
_n51_wifi_core_code_fffffff0080007c8:
// 0xfffffff0080007c8: add x0, sp, #0x28
add x0, sp, #0x28
.globl _n51_wifi_core_code_fffffff0080007cc
_n51_wifi_core_code_fffffff0080007cc:
// 0xfffffff0080007cc: bl #0xfffffff007ab0f80
bl _proc_selfname
.globl _n51_wifi_core_code_fffffff0080007d0
_n51_wifi_core_code_fffffff0080007d0:
// 0xfffffff0080007d0: mov w8, #0x1a22
mov w8, #0x1a22
.globl _n51_wifi_core_code_fffffff0080007d4
_n51_wifi_core_code_fffffff0080007d4:
// 0xfffffff0080007d4: ldrb w8, [x19, x8]
add x8, x8, #32
ldrb w8, [x19, x8]
.globl _n51_wifi_core_code_fffffff0080007d8
_n51_wifi_core_code_fffffff0080007d8:
// 0xfffffff0080007d8: tbnz w8, #1, #0xfffffff0080007f8
tbnz w8, #1, _n51_wifi_core_code_fffffff0080007f8
.globl _n51_wifi_core_code_fffffff0080007dc
_n51_wifi_core_code_fffffff0080007dc:
// 0xfffffff0080007dc: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff0080007e0
_n51_wifi_core_code_fffffff0080007e0:
// 0xfffffff0080007e0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080007e4
_n51_wifi_core_code_fffffff0080007e4:
// 0xfffffff0080007e4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080007e8
_n51_wifi_core_code_fffffff0080007e8:
// 0xfffffff0080007e8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080007ec
_n51_wifi_core_code_fffffff0080007ec:
// 0xfffffff0080007ec: b.ge #0xfffffff00800090c
b.ge _n51_wifi_core_code_fffffff00800090c
.globl _n51_wifi_core_code_fffffff0080007f0
_n51_wifi_core_code_fffffff0080007f0:
// 0xfffffff0080007f0: mov w0, #0x2d
mov w0, #0x2d
.globl _n51_wifi_core_code_fffffff0080007f4
_n51_wifi_core_code_fffffff0080007f4:
// 0xfffffff0080007f4: b #0xfffffff0080008e4
b _n51_wifi_core_code_fffffff0080008e4
.globl _n51_wifi_core_code_fffffff0080007f8
_n51_wifi_core_code_fffffff0080007f8:
// 0xfffffff0080007f8: ldr x8, [x19, #0x1ba0]
ldr x8, [x19, #7104]
.globl _n51_wifi_core_code_fffffff0080007fc
_n51_wifi_core_code_fffffff0080007fc:
// 0xfffffff0080007fc: cbz x8, #0xfffffff008000820
cbz x8, _n51_wifi_core_code_fffffff008000820
.globl _n51_wifi_core_code_fffffff008000800
_n51_wifi_core_code_fffffff008000800:
// 0xfffffff008000800: mov w9, #0x442
mov w9, #0x442
.globl _n51_wifi_core_code_fffffff008000804
_n51_wifi_core_code_fffffff008000804:
// 0xfffffff008000804: movk w9, #0xe082, lsl #16
movk w9, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff008000808
_n51_wifi_core_code_fffffff008000808:
// 0xfffffff008000808: ldr w10, [x8, #0x4a0]
ldr w10, [x8, #1192]
.globl _n51_wifi_core_code_fffffff00800080c
_n51_wifi_core_code_fffffff00800080c:
// 0xfffffff00800080c: add w0, w9, #0x16
add w0, w9, #0x16
.globl _n51_wifi_core_code_fffffff008000810
_n51_wifi_core_code_fffffff008000810:
// 0xfffffff008000810: cbnz w10, #0xfffffff0080008e4
cbnz w10, _n51_wifi_core_code_fffffff0080008e4
.globl _n51_wifi_core_code_fffffff008000814
_n51_wifi_core_code_fffffff008000814:
// 0xfffffff008000814: ldr x8, [x8, #0x9e8]
ldr x8, [x8, #2544]
.globl _n51_wifi_core_code_fffffff008000818
_n51_wifi_core_code_fffffff008000818:
// 0xfffffff008000818: ldr w8, [x8, #0x1d6c]
ldr w8, [x8, #0x1d6c]
.globl _n51_wifi_core_code_fffffff00800081c
_n51_wifi_core_code_fffffff00800081c:
// 0xfffffff00800081c: cbnz w8, #0xfffffff0080008e4
cbnz w8, _n51_wifi_core_code_fffffff0080008e4
.globl _n51_wifi_core_code_fffffff008000820
_n51_wifi_core_code_fffffff008000820:
// 0xfffffff008000820: ldr x8, [x19, #0xa48]
ldr x8, [x19, #2664]
.globl _n51_wifi_core_code_fffffff008000824
_n51_wifi_core_code_fffffff008000824:
// 0xfffffff008000824: ldrb w8, [x8, #0x1bc]
ldrb w8, [x8, #0x1bc]
.globl _n51_wifi_core_code_fffffff008000828
_n51_wifi_core_code_fffffff008000828:
// 0xfffffff008000828: tst w8, #0xffffff87
tst w8, #0xffffff87
.globl _n51_wifi_core_code_fffffff00800082c
_n51_wifi_core_code_fffffff00800082c:
// 0xfffffff00800082c: b.eq #0xfffffff00800087c
b.eq _n51_wifi_core_code_fffffff00800087c
.globl _n51_wifi_core_code_fffffff008000830
_n51_wifi_core_code_fffffff008000830:
// 0xfffffff008000830: mov w0, #0x2401
mov w0, #0x2401
.globl _n51_wifi_core_code_fffffff008000834
_n51_wifi_core_code_fffffff008000834:
// 0xfffffff008000834: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff008000838
_n51_wifi_core_code_fffffff008000838:
// 0xfffffff008000838: ldr x8, [x19, #0x1db0]
ldr x8, [x19, #7632]
.globl _n51_wifi_core_code_fffffff00800083c
_n51_wifi_core_code_fffffff00800083c:
// 0xfffffff00800083c: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff008000840
_n51_wifi_core_code_fffffff008000840:
// 0xfffffff008000840: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008000844
_n51_wifi_core_code_fffffff008000844:
// 0xfffffff008000844: cmp w9, #2
cmp w9, #2
.globl _n51_wifi_core_code_fffffff008000848
_n51_wifi_core_code_fffffff008000848:
// 0xfffffff008000848: b.lt #0xfffffff0080008e4
b.lt _n51_wifi_core_code_fffffff0080008e4
.globl _n51_wifi_core_code_fffffff00800084c
_n51_wifi_core_code_fffffff00800084c:
// 0xfffffff00800084c: add x9, sp, #0x28
add x9, sp, #0x28
.globl _n51_wifi_core_code_fffffff008000850
_n51_wifi_core_code_fffffff008000850:
// 0xfffffff008000850: str x9, [sp, #0x10]
str x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008000854
_n51_wifi_core_code_fffffff008000854:
// 0xfffffff008000854: mov w9, #0x56eb
mov w9, #0x56eb
.globl _n51_wifi_core_code_fffffff008000858
_n51_wifi_core_code_fffffff008000858:
// 0xfffffff008000858: adrp x10, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff00800085c
_n51_wifi_core_code_fffffff00800085c:
// 0xfffffff00800085c: add x10, x10, #0x13a
adrp x10, L_n51_core_interface_string_fffffff00723d13a@PAGE
add x10, x10, L_n51_core_interface_string_fffffff00723d13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000860
_n51_wifi_core_code_fffffff008000860:
// 0xfffffff008000860: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff008000864
_n51_wifi_core_code_fffffff008000864:
// 0xfffffff008000864: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000868
_n51_wifi_core_code_fffffff008000868:
// 0xfffffff008000868: add x1, x1, #0x147
adrp x1, L_n51_core_interface_string_fffffff00723d147@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d147@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800086c
_n51_wifi_core_code_fffffff00800086c:
// 0xfffffff00800086c: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008000870
_n51_wifi_core_code_fffffff008000870:
// 0xfffffff008000870: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff008000874
_n51_wifi_core_code_fffffff008000874:
// 0xfffffff008000874: mov w0, #0x2401
mov w0, #0x2401
.globl _n51_wifi_core_code_fffffff008000878
_n51_wifi_core_code_fffffff008000878:
// 0xfffffff008000878: b #0xfffffff0080008d0
b _n51_wifi_core_code_fffffff0080008d0
.globl _n51_wifi_core_code_fffffff00800087c
_n51_wifi_core_code_fffffff00800087c:
// 0xfffffff00800087c: ldr x8, [x19, #0xa40]
ldr x8, [x19, #2656]
.globl _n51_wifi_core_code_fffffff008000880
_n51_wifi_core_code_fffffff008000880:
// 0xfffffff008000880: ldr w9, [x8, #0x894]
ldr w9, [x8, #0x894]
.globl _n51_wifi_core_code_fffffff008000884
_n51_wifi_core_code_fffffff008000884:
// 0xfffffff008000884: cbz w9, #0xfffffff0080008d8
cbz w9, _n51_wifi_core_code_fffffff0080008d8
.globl _n51_wifi_core_code_fffffff008000888
_n51_wifi_core_code_fffffff008000888:
// 0xfffffff008000888: mov w0, #0x442
mov w0, #0x442
.globl _n51_wifi_core_code_fffffff00800088c
_n51_wifi_core_code_fffffff00800088c:
// 0xfffffff00800088c: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff008000890
_n51_wifi_core_code_fffffff008000890:
// 0xfffffff008000890: ldr x8, [x19, #0x1db0]
ldr x8, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008000894
_n51_wifi_core_code_fffffff008000894:
// 0xfffffff008000894: ldr x10, [x8, #0x138]
ldr x10, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff008000898
_n51_wifi_core_code_fffffff008000898:
// 0xfffffff008000898: ldr w10, [x10, #8]
ldr w10, [x10, #8]
.globl _n51_wifi_core_code_fffffff00800089c
_n51_wifi_core_code_fffffff00800089c:
// 0xfffffff00800089c: cmp w10, #2
cmp w10, #2
.globl _n51_wifi_core_code_fffffff0080008a0
_n51_wifi_core_code_fffffff0080008a0:
// 0xfffffff0080008a0: b.lt #0xfffffff0080008e4
b.lt _n51_wifi_core_code_fffffff0080008e4
.globl _n51_wifi_core_code_fffffff0080008a4
_n51_wifi_core_code_fffffff0080008a4:
// 0xfffffff0080008a4: add x10, sp, #0x28
add x10, sp, #0x28
.globl _n51_wifi_core_code_fffffff0080008a8
_n51_wifi_core_code_fffffff0080008a8:
// 0xfffffff0080008a8: stp x10, x9, [sp, #0x10]
stp x10, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080008ac
_n51_wifi_core_code_fffffff0080008ac:
// 0xfffffff0080008ac: mov w9, #0x56ee
mov w9, #0x56ee
.globl _n51_wifi_core_code_fffffff0080008b0
_n51_wifi_core_code_fffffff0080008b0:
// 0xfffffff0080008b0: adrp x10, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff0080008b4
_n51_wifi_core_code_fffffff0080008b4:
// 0xfffffff0080008b4: add x10, x10, #0x13a
adrp x10, L_n51_core_interface_string_fffffff00723d13a@PAGE
add x10, x10, L_n51_core_interface_string_fffffff00723d13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080008b8
_n51_wifi_core_code_fffffff0080008b8:
// 0xfffffff0080008b8: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff0080008bc
_n51_wifi_core_code_fffffff0080008bc:
// 0xfffffff0080008bc: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff0080008c0
_n51_wifi_core_code_fffffff0080008c0:
// 0xfffffff0080008c0: add x1, x1, #0x182
adrp x1, L_n51_core_interface_string_fffffff00723d182@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d182@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080008c4
_n51_wifi_core_code_fffffff0080008c4:
// 0xfffffff0080008c4: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff0080008c8
_n51_wifi_core_code_fffffff0080008c8:
// 0xfffffff0080008c8: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff0080008cc
_n51_wifi_core_code_fffffff0080008cc:
// 0xfffffff0080008cc: mov w0, #0x442
mov w0, #0x442
.globl _n51_wifi_core_code_fffffff0080008d0
_n51_wifi_core_code_fffffff0080008d0:
// 0xfffffff0080008d0: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff0080008d4
_n51_wifi_core_code_fffffff0080008d4:
// 0xfffffff0080008d4: b #0xfffffff0080008e4
b _n51_wifi_core_code_fffffff0080008e4
.globl _n51_wifi_core_code_fffffff0080008d8
_n51_wifi_core_code_fffffff0080008d8:
// 0xfffffff0080008d8: ldr x0, [x19, #0xa80]
ldr x0, [x19, #2720]
.globl _n51_wifi_core_code_fffffff0080008dc
_n51_wifi_core_code_fffffff0080008dc:
// 0xfffffff0080008dc: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080008e0
_n51_wifi_core_code_fffffff0080008e0:
// 0xfffffff0080008e0: bl #0xfffffff007fea6d4
bl _n51_wifi_core_code_fffffff007fea6d4
.globl _n51_wifi_core_code_fffffff0080008e4
_n51_wifi_core_code_fffffff0080008e4:
// 0xfffffff0080008e4: ldur x8, [x29, #-0x18]
ldur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff0080008e8
_n51_wifi_core_code_fffffff0080008e8:
// 0xfffffff0080008e8: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff0080008ec
_n51_wifi_core_code_fffffff0080008ec:
// 0xfffffff0080008ec: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080008f0
_n51_wifi_core_code_fffffff0080008f0:
// 0xfffffff0080008f0: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff0080008f4
_n51_wifi_core_code_fffffff0080008f4:
// 0xfffffff0080008f4: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff0080008f8
_n51_wifi_core_code_fffffff0080008f8:
// 0xfffffff0080008f8: b.ne #0xfffffff008000930
b.ne _n51_wifi_core_code_fffffff008000930
.globl _n51_wifi_core_code_fffffff0080008fc
_n51_wifi_core_code_fffffff0080008fc:
// 0xfffffff0080008fc: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008000900
_n51_wifi_core_code_fffffff008000900:
// 0xfffffff008000900: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008000904
_n51_wifi_core_code_fffffff008000904:
// 0xfffffff008000904: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff008000908
_n51_wifi_core_code_fffffff008000908:
// 0xfffffff008000908: ret 
ret 
.globl _n51_wifi_core_code_fffffff00800090c
_n51_wifi_core_code_fffffff00800090c:
// 0xfffffff00800090c: adrp x8, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000910
_n51_wifi_core_code_fffffff008000910:
// 0xfffffff008000910: add x8, x8, #0x13a
adrp x8, L_n51_core_interface_string_fffffff00723d13a@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723d13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000914
_n51_wifi_core_code_fffffff008000914:
// 0xfffffff008000914: mov w9, #0x56de
mov w9, #0x56de
.globl _n51_wifi_core_code_fffffff008000918
_n51_wifi_core_code_fffffff008000918:
// 0xfffffff008000918: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00800091c
_n51_wifi_core_code_fffffff00800091c:
// 0xfffffff00800091c: stp x9, x8, [sp, #8]
stp x9, x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008000920
_n51_wifi_core_code_fffffff008000920:
// 0xfffffff008000920: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000924
_n51_wifi_core_code_fffffff008000924:
// 0xfffffff008000924: add x1, x1, #0x10c
adrp x1, L_n51_core_interface_string_fffffff00723d10c@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d10c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000928
_n51_wifi_core_code_fffffff008000928:
// 0xfffffff008000928: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00800092c
_n51_wifi_core_code_fffffff00800092c:
// 0xfffffff00800092c: b #0xfffffff0080007f0
b _n51_wifi_core_code_fffffff0080007f0
.globl _n51_wifi_core_code_fffffff008000930
_n51_wifi_core_code_fffffff008000930:
// 0xfffffff008000930: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff0080011e4
_n51_wifi_core_code_fffffff0080011e4:
// 0xfffffff0080011e4: sub sp, sp, #0xc0
sub sp, sp, #0xc0
.globl _n51_wifi_core_code_fffffff0080011e8
_n51_wifi_core_code_fffffff0080011e8:
// 0xfffffff0080011e8: stp x24, x23, [sp, #0x80]
stp x24, x23, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff0080011ec
_n51_wifi_core_code_fffffff0080011ec:
// 0xfffffff0080011ec: stp x22, x21, [sp, #0x90]
stp x22, x21, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff0080011f0
_n51_wifi_core_code_fffffff0080011f0:
// 0xfffffff0080011f0: stp x20, x19, [sp, #0xa0]
stp x20, x19, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff0080011f4
_n51_wifi_core_code_fffffff0080011f4:
// 0xfffffff0080011f4: stp x29, x30, [sp, #0xb0]
stp x29, x30, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff0080011f8
_n51_wifi_core_code_fffffff0080011f8:
// 0xfffffff0080011f8: add x29, sp, #0xb0
add x29, sp, #0xb0
.globl _n51_wifi_core_code_fffffff0080011fc
_n51_wifi_core_code_fffffff0080011fc:
// 0xfffffff0080011fc: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff008001200
_n51_wifi_core_code_fffffff008001200:
// 0xfffffff008001200: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008001204
_n51_wifi_core_code_fffffff008001204:
// 0xfffffff008001204: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008001208
_n51_wifi_core_code_fffffff008001208:
// 0xfffffff008001208: nop 
nop 
.globl _n51_wifi_core_code_fffffff00800120c
_n51_wifi_core_code_fffffff00800120c:
// 0xfffffff00800120c: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff008001210
_n51_wifi_core_code_fffffff008001210:
// 0xfffffff008001210: stur x8, [x29, #-0x38]
stur x8, [x29, #-0x38]
.globl _n51_wifi_core_code_fffffff008001214
_n51_wifi_core_code_fffffff008001214:
// 0xfffffff008001214: ldr w8, [x2, #0xc]
ldr w8, [x2, #0xc]
.globl _n51_wifi_core_code_fffffff008001218
_n51_wifi_core_code_fffffff008001218:
// 0xfffffff008001218: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff00800121c
_n51_wifi_core_code_fffffff00800121c:
// 0xfffffff00800121c: b.ne #0xfffffff008001258
b.ne _n51_wifi_core_code_fffffff008001258
.globl _n51_wifi_core_code_fffffff008001220
_n51_wifi_core_code_fffffff008001220:
// 0xfffffff008001220: stp xzr, xzr, [sp, #0x58]
stp xzr, xzr, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008001224
_n51_wifi_core_code_fffffff008001224:
// 0xfffffff008001224: add x21, sp, #0x58
add x21, sp, #0x58
.globl _n51_wifi_core_code_fffffff008001228
_n51_wifi_core_code_fffffff008001228:
// 0xfffffff008001228: mov w1, #0x10
mov w1, #0x10
.globl _n51_wifi_core_code_fffffff00800122c
_n51_wifi_core_code_fffffff00800122c:
// 0xfffffff00800122c: add x0, sp, #0x58
add x0, sp, #0x58
.globl _n51_wifi_core_code_fffffff008001230
_n51_wifi_core_code_fffffff008001230:
// 0xfffffff008001230: bl #0xfffffff007ab0f80
bl _proc_selfname
.globl _n51_wifi_core_code_fffffff008001234
_n51_wifi_core_code_fffffff008001234:
// 0xfffffff008001234: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008001238
_n51_wifi_core_code_fffffff008001238:
// 0xfffffff008001238: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00800123c
_n51_wifi_core_code_fffffff00800123c:
// 0xfffffff00800123c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008001240
_n51_wifi_core_code_fffffff008001240:
// 0xfffffff008001240: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff008001244
_n51_wifi_core_code_fffffff008001244:
// 0xfffffff008001244: b.ge #0xfffffff008001580
b.ge _n51_wifi_core_code_fffffff008001580
.globl _n51_wifi_core_code_fffffff008001248
_n51_wifi_core_code_fffffff008001248:
// 0xfffffff008001248: ldr x8, [x19, #0x1ba0]
ldr x8, [x19, #7104]
.globl _n51_wifi_core_code_fffffff00800124c
_n51_wifi_core_code_fffffff00800124c:
// 0xfffffff00800124c: cbz x8, #0xfffffff008001298
cbz x8, _n51_wifi_core_code_fffffff008001298
.globl _n51_wifi_core_code_fffffff008001250
_n51_wifi_core_code_fffffff008001250:
// 0xfffffff008001250: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff008001254
_n51_wifi_core_code_fffffff008001254:
// 0xfffffff008001254: b #0xfffffff0080012bc
b _n51_wifi_core_code_fffffff0080012bc
.globl _n51_wifi_core_code_fffffff008001258
_n51_wifi_core_code_fffffff008001258:
// 0xfffffff008001258: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff00800125c
_n51_wifi_core_code_fffffff00800125c:
// 0xfffffff00800125c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008001260
_n51_wifi_core_code_fffffff008001260:
// 0xfffffff008001260: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008001264
_n51_wifi_core_code_fffffff008001264:
// 0xfffffff008001264: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008001268
_n51_wifi_core_code_fffffff008001268:
// 0xfffffff008001268: b.ge #0xfffffff0080015a4
b.ge _n51_wifi_core_code_fffffff0080015a4
.globl _n51_wifi_core_code_fffffff00800126c
_n51_wifi_core_code_fffffff00800126c:
// 0xfffffff00800126c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff008001270
_n51_wifi_core_code_fffffff008001270:
// 0xfffffff008001270: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff008001274
_n51_wifi_core_code_fffffff008001274:
// 0xfffffff008001274: lsl w8, w9, w8
lsl w8, w9, w8
.globl _n51_wifi_core_code_fffffff008001278
_n51_wifi_core_code_fffffff008001278:
// 0xfffffff008001278: mov w9, #0x2c
mov w9, #0x2c
.globl _n51_wifi_core_code_fffffff00800127c
_n51_wifi_core_code_fffffff00800127c:
// 0xfffffff00800127c: and w8, w8, w9
and w8, w8, w9
.globl _n51_wifi_core_code_fffffff008001280
_n51_wifi_core_code_fffffff008001280:
// 0xfffffff008001280: ccmp w8, #0, #4, ls
ccmp w8, #0, #4, ls
.globl _n51_wifi_core_code_fffffff008001284
_n51_wifi_core_code_fffffff008001284:
// 0xfffffff008001284: b.eq #0xfffffff0080013cc
b.eq _n51_wifi_core_code_fffffff0080013cc
.globl _n51_wifi_core_code_fffffff008001288
_n51_wifi_core_code_fffffff008001288:
// 0xfffffff008001288: ldr x8, [x19, #0x1ba8]
ldr x8, [x19, #7112]
.globl _n51_wifi_core_code_fffffff00800128c
_n51_wifi_core_code_fffffff00800128c:
// 0xfffffff00800128c: cbz x8, #0xfffffff008001324
cbz x8, _n51_wifi_core_code_fffffff008001324
.globl _n51_wifi_core_code_fffffff008001290
_n51_wifi_core_code_fffffff008001290:
// 0xfffffff008001290: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff008001294
_n51_wifi_core_code_fffffff008001294:
// 0xfffffff008001294: b #0xfffffff00800154c
b _n51_wifi_core_code_fffffff00800154c
.globl _n51_wifi_core_code_fffffff008001298
_n51_wifi_core_code_fffffff008001298:
// 0xfffffff008001298: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00800129c
_n51_wifi_core_code_fffffff00800129c:
// 0xfffffff00800129c: bl #0xfffffff00800161c
bl _n51_wifi_core_code_fffffff00800161c
.globl _n51_wifi_core_code_fffffff0080012a0
_n51_wifi_core_code_fffffff0080012a0:
// 0xfffffff0080012a0: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080012a4
_n51_wifi_core_code_fffffff0080012a4:
// 0xfffffff0080012a4: cbz w0, #0xfffffff0080012bc
cbz w0, _n51_wifi_core_code_fffffff0080012bc
.globl _n51_wifi_core_code_fffffff0080012a8
_n51_wifi_core_code_fffffff0080012a8:
// 0xfffffff0080012a8: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff0080012ac
_n51_wifi_core_code_fffffff0080012ac:
// 0xfffffff0080012ac: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080012b0
_n51_wifi_core_code_fffffff0080012b0:
// 0xfffffff0080012b0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080012b4
_n51_wifi_core_code_fffffff0080012b4:
// 0xfffffff0080012b4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080012b8
_n51_wifi_core_code_fffffff0080012b8:
// 0xfffffff0080012b8: b.ge #0xfffffff0080015cc
b.ge _n51_wifi_core_code_fffffff0080015cc
.globl _n51_wifi_core_code_fffffff0080012bc
_n51_wifi_core_code_fffffff0080012bc:
// 0xfffffff0080012bc: add x22, x20, #0x10
add x22, x20, #0x10
.globl _n51_wifi_core_code_fffffff0080012c0
_n51_wifi_core_code_fffffff0080012c0:
// 0xfffffff0080012c0: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff0080012c4
_n51_wifi_core_code_fffffff0080012c4:
// 0xfffffff0080012c4: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff0080012c8
_n51_wifi_core_code_fffffff0080012c8:
// 0xfffffff0080012c8: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080012cc
_n51_wifi_core_code_fffffff0080012cc:
// 0xfffffff0080012cc: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff0080012d0
_n51_wifi_core_code_fffffff0080012d0:
// 0xfffffff0080012d0: ldr x0, [x19, #0x1ba0]
ldr x0, [x19, #7104]
.globl _n51_wifi_core_code_fffffff0080012d4
_n51_wifi_core_code_fffffff0080012d4:
// 0xfffffff0080012d4: bl #0xfffffff007fcc330
bl _n51_wifi_core_code_fffffff007fcc330
.globl _n51_wifi_core_code_fffffff0080012d8
_n51_wifi_core_code_fffffff0080012d8:
// 0xfffffff0080012d8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff0080012dc
_n51_wifi_core_code_fffffff0080012dc:
// 0xfffffff0080012dc: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff0080012e0
_n51_wifi_core_code_fffffff0080012e0:
// 0xfffffff0080012e0: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080012e4
_n51_wifi_core_code_fffffff0080012e4:
// 0xfffffff0080012e4: bl #0xfffffff00775b694
bl _strncpy
.globl _n51_wifi_core_code_fffffff0080012e8
_n51_wifi_core_code_fffffff0080012e8:
// 0xfffffff0080012e8: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff0080012ec
_n51_wifi_core_code_fffffff0080012ec:
// 0xfffffff0080012ec: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080012f0
_n51_wifi_core_code_fffffff0080012f0:
// 0xfffffff0080012f0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080012f4
_n51_wifi_core_code_fffffff0080012f4:
// 0xfffffff0080012f4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080012f8
_n51_wifi_core_code_fffffff0080012f8:
// 0xfffffff0080012f8: b.lt #0xfffffff00800154c
b.lt _n51_wifi_core_code_fffffff00800154c
.globl _n51_wifi_core_code_fffffff0080012fc
_n51_wifi_core_code_fffffff0080012fc:
// 0xfffffff0080012fc: ldr w8, [x20, #0xc]
ldr w8, [x20, #0xc]
.globl _n51_wifi_core_code_fffffff008001300
_n51_wifi_core_code_fffffff008001300:
// 0xfffffff008001300: stp x22, x8, [sp, #0x10]
stp x22, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008001304
_n51_wifi_core_code_fffffff008001304:
// 0xfffffff008001304: mov w8, #0x34da
mov w8, #0x34da
.globl _n51_wifi_core_code_fffffff008001308
_n51_wifi_core_code_fffffff008001308:
// 0xfffffff008001308: adrp x9, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff00800130c
_n51_wifi_core_code_fffffff00800130c:
// 0xfffffff00800130c: add x9, x9, #0xb65
adrp x9, L_n51_core_interface_string_fffffff00723cb65@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723cb65@PAGEOFF
.globl _n51_wifi_core_code_fffffff008001310
_n51_wifi_core_code_fffffff008001310:
// 0xfffffff008001310: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008001314
_n51_wifi_core_code_fffffff008001314:
// 0xfffffff008001314: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001318
_n51_wifi_core_code_fffffff008001318:
// 0xfffffff008001318: add x1, x1, #0xba2
adrp x1, L_n51_core_interface_string_fffffff00723cba2@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723cba2@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800131c
_n51_wifi_core_code_fffffff00800131c:
// 0xfffffff00800131c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008001320
_n51_wifi_core_code_fffffff008001320:
// 0xfffffff008001320: b #0xfffffff00800154c
b _n51_wifi_core_code_fffffff00800154c
.globl _n51_wifi_core_code_fffffff008001324
_n51_wifi_core_code_fffffff008001324:
// 0xfffffff008001324: mov x21, x20
mov x21, x20
.globl _n51_wifi_core_code_fffffff008001328
_n51_wifi_core_code_fffffff008001328:
// 0xfffffff008001328: ldrb w8, [x21, #4]!
ldrb w8, [x21, #4]!
.globl _n51_wifi_core_code_fffffff00800132c
_n51_wifi_core_code_fffffff00800132c:
// 0xfffffff00800132c: mov w9, #0x22
mov w9, #0x22
.globl _n51_wifi_core_code_fffffff008001330
_n51_wifi_core_code_fffffff008001330:
// 0xfffffff008001330: orr w9, w8, w9
orr w9, w8, w9
.globl _n51_wifi_core_code_fffffff008001334
_n51_wifi_core_code_fffffff008001334:
// 0xfffffff008001334: add w10, w9, #0x10
add w10, w9, #0x10
.globl _n51_wifi_core_code_fffffff008001338
_n51_wifi_core_code_fffffff008001338:
// 0xfffffff008001338: cmp w9, w8
cmp w9, w8
.globl _n51_wifi_core_code_fffffff00800133c
_n51_wifi_core_code_fffffff00800133c:
// 0xfffffff00800133c: csel w8, w10, w9, eq
csel w8, w10, w9, eq
.globl _n51_wifi_core_code_fffffff008001340
_n51_wifi_core_code_fffffff008001340:
// 0xfffffff008001340: strb w8, [x21]
strb w8, [x21]
.globl _n51_wifi_core_code_fffffff008001344
_n51_wifi_core_code_fffffff008001344:
// 0xfffffff008001344: movi v0.16b, #0
movi v0.16b, #0
.globl _n51_wifi_core_code_fffffff008001348
_n51_wifi_core_code_fffffff008001348:
// 0xfffffff008001348: stur q0, [sp, #0x68]
stur q0, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff00800134c
_n51_wifi_core_code_fffffff00800134c:
// 0xfffffff00800134c: stur q0, [sp, #0x58]
stur q0, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008001350
_n51_wifi_core_code_fffffff008001350:
// 0xfffffff008001350: adrp x0, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001354
_n51_wifi_core_code_fffffff008001354:
// 0xfffffff008001354: add x0, x0, #0xbe3
adrp x0, L_n51_core_interface_string_fffffff00723cbe3@PAGE
add x0, x0, L_n51_core_interface_string_fffffff00723cbe3@PAGEOFF
.globl _n51_wifi_core_code_fffffff008001358
_n51_wifi_core_code_fffffff008001358:
// 0xfffffff008001358: mov w2, #0x20
mov w2, #0x20
.globl _n51_wifi_core_code_fffffff00800135c
_n51_wifi_core_code_fffffff00800135c:
// 0xfffffff00800135c: add x1, sp, #0x58
add x1, sp, #0x58
.globl _n51_wifi_core_code_fffffff008001360
_n51_wifi_core_code_fffffff008001360:
// 0xfffffff008001360: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff008001364
_n51_wifi_core_code_fffffff008001364:
// 0xfffffff008001364: cbz w0, #0xfffffff008001434
cbz w0, _n51_wifi_core_code_fffffff008001434
.globl _n51_wifi_core_code_fffffff008001368
_n51_wifi_core_code_fffffff008001368:
// 0xfffffff008001368: add x1, sp, #0x58
add x1, sp, #0x58
.globl _n51_wifi_core_code_fffffff00800136c
_n51_wifi_core_code_fffffff00800136c:
// 0xfffffff00800136c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008001370
_n51_wifi_core_code_fffffff008001370:
// 0xfffffff008001370: bl #0xfffffff008001950
bl _n51_wifi_core_code_fffffff008001950
.globl _n51_wifi_core_code_fffffff008001374
_n51_wifi_core_code_fffffff008001374:
// 0xfffffff008001374: ldr x22, [x19, #0x1db0]
ldr x22, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008001378
_n51_wifi_core_code_fffffff008001378:
// 0xfffffff008001378: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_core_code_fffffff00800137c
_n51_wifi_core_code_fffffff00800137c:
// 0xfffffff00800137c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008001380
_n51_wifi_core_code_fffffff008001380:
// 0xfffffff008001380: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008001384
_n51_wifi_core_code_fffffff008001384:
// 0xfffffff008001384: cbz w0, #0xfffffff0080013d4
cbz w0, _n51_wifi_core_code_fffffff0080013d4
.globl _n51_wifi_core_code_fffffff008001388
_n51_wifi_core_code_fffffff008001388:
// 0xfffffff008001388: b.lt #0xfffffff008001434
b.lt _n51_wifi_core_code_fffffff008001434
.globl _n51_wifi_core_code_fffffff00800138c
_n51_wifi_core_code_fffffff00800138c:
// 0xfffffff00800138c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008001390
_n51_wifi_core_code_fffffff008001390:
// 0xfffffff008001390: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008001394
_n51_wifi_core_code_fffffff008001394:
// 0xfffffff008001394: ldr x8, [x8, #0x1e0]
ldr x8, [x8, #488]
.globl _n51_wifi_core_code_fffffff008001398
_n51_wifi_core_code_fffffff008001398:
// 0xfffffff008001398: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00800139c
_n51_wifi_core_code_fffffff00800139c:
// 0xfffffff00800139c: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff0080013a0
_n51_wifi_core_code_fffffff0080013a0:
// 0xfffffff0080013a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080013a4
_n51_wifi_core_code_fffffff0080013a4:
// 0xfffffff0080013a4: add x8, sp, #0x58
add x8, sp, #0x58
.globl _n51_wifi_core_code_fffffff0080013a8
_n51_wifi_core_code_fffffff0080013a8:
// 0xfffffff0080013a8: stp x8, x23, [sp, #0x20]
stp x8, x23, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080013ac
_n51_wifi_core_code_fffffff0080013ac:
// 0xfffffff0080013ac: adrp x8, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080013b0
_n51_wifi_core_code_fffffff0080013b0:
// 0xfffffff0080013b0: add x8, x8, #0xb65
adrp x8, L_n51_core_interface_string_fffffff00723cb65@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723cb65@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080013b4
_n51_wifi_core_code_fffffff0080013b4:
// 0xfffffff0080013b4: stp x0, x8, [sp, #0x10]
stp x0, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080013b8
_n51_wifi_core_code_fffffff0080013b8:
// 0xfffffff0080013b8: mov w9, #0x34fd
mov w9, #0x34fd
.globl _n51_wifi_core_code_fffffff0080013bc
_n51_wifi_core_code_fffffff0080013bc:
// 0xfffffff0080013bc: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff0080013c0
_n51_wifi_core_code_fffffff0080013c0:
// 0xfffffff0080013c0: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080013c4
_n51_wifi_core_code_fffffff0080013c4:
// 0xfffffff0080013c4: add x1, x1, #0xc40
adrp x1, L_n51_core_interface_string_fffffff00723cc40@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723cc40@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080013c8
_n51_wifi_core_code_fffffff0080013c8:
// 0xfffffff0080013c8: b #0xfffffff00800142c
b _n51_wifi_core_code_fffffff00800142c
.globl _n51_wifi_core_code_fffffff0080013cc
_n51_wifi_core_code_fffffff0080013cc:
// 0xfffffff0080013cc: mov w21, #-0x1fffffff
mov w21, #-0x1fffffff
.globl _n51_wifi_core_code_fffffff0080013d0
_n51_wifi_core_code_fffffff0080013d0:
// 0xfffffff0080013d0: b #0xfffffff00800154c
b _n51_wifi_core_code_fffffff00800154c
.globl _n51_wifi_core_code_fffffff0080013d4
_n51_wifi_core_code_fffffff0080013d4:
// 0xfffffff0080013d4: b.lt #0xfffffff008001434
b.lt _n51_wifi_core_code_fffffff008001434
.globl _n51_wifi_core_code_fffffff0080013d8
_n51_wifi_core_code_fffffff0080013d8:
// 0xfffffff0080013d8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080013dc
_n51_wifi_core_code_fffffff0080013dc:
// 0xfffffff0080013dc: ldr x8, [x8, #0x1e0]
ldr x8, [x8, #488]
.globl _n51_wifi_core_code_fffffff0080013e0
_n51_wifi_core_code_fffffff0080013e0:
// 0xfffffff0080013e0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080013e4
_n51_wifi_core_code_fffffff0080013e4:
// 0xfffffff0080013e4: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff0080013e8
_n51_wifi_core_code_fffffff0080013e8:
// 0xfffffff0080013e8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080013ec
_n51_wifi_core_code_fffffff0080013ec:
// 0xfffffff0080013ec: ldrb w8, [x20, #4]
ldrb w8, [x20, #4]
.globl _n51_wifi_core_code_fffffff0080013f0
_n51_wifi_core_code_fffffff0080013f0:
// 0xfffffff0080013f0: ldrb w9, [x20, #5]
ldrb w9, [x20, #5]
.globl _n51_wifi_core_code_fffffff0080013f4
_n51_wifi_core_code_fffffff0080013f4:
// 0xfffffff0080013f4: ldrb w10, [x20, #6]
ldrb w10, [x20, #6]
.globl _n51_wifi_core_code_fffffff0080013f8
_n51_wifi_core_code_fffffff0080013f8:
// 0xfffffff0080013f8: ldrb w11, [x20, #7]
ldrb w11, [x20, #7]
.globl _n51_wifi_core_code_fffffff0080013fc
_n51_wifi_core_code_fffffff0080013fc:
// 0xfffffff0080013fc: ldrb w12, [x20, #8]
ldrb w12, [x20, #8]
.globl _n51_wifi_core_code_fffffff008001400
_n51_wifi_core_code_fffffff008001400:
// 0xfffffff008001400: ldrb w13, [x20, #9]
ldrb w13, [x20, #9]
.globl _n51_wifi_core_code_fffffff008001404
_n51_wifi_core_code_fffffff008001404:
// 0xfffffff008001404: stp x12, x13, [sp, #0x40]
stp x12, x13, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008001408
_n51_wifi_core_code_fffffff008001408:
// 0xfffffff008001408: stp x10, x11, [sp, #0x30]
stp x10, x11, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00800140c
_n51_wifi_core_code_fffffff00800140c:
// 0xfffffff00800140c: stp x8, x9, [sp, #0x20]
stp x8, x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008001410
_n51_wifi_core_code_fffffff008001410:
// 0xfffffff008001410: adrp x8, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001414
_n51_wifi_core_code_fffffff008001414:
// 0xfffffff008001414: add x8, x8, #0xb65
adrp x8, L_n51_core_interface_string_fffffff00723cb65@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723cb65@PAGEOFF
.globl _n51_wifi_core_code_fffffff008001418
_n51_wifi_core_code_fffffff008001418:
// 0xfffffff008001418: stp x0, x8, [sp, #0x10]
stp x0, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00800141c
_n51_wifi_core_code_fffffff00800141c:
// 0xfffffff00800141c: mov w9, #0x34fb
mov w9, #0x34fb
.globl _n51_wifi_core_code_fffffff008001420
_n51_wifi_core_code_fffffff008001420:
// 0xfffffff008001420: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001424
_n51_wifi_core_code_fffffff008001424:
// 0xfffffff008001424: add x1, x1, #0xbee
adrp x1, L_n51_core_interface_string_fffffff00723cbee@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723cbee@PAGEOFF
.globl _n51_wifi_core_code_fffffff008001428
_n51_wifi_core_code_fffffff008001428:
// 0xfffffff008001428: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00800142c
_n51_wifi_core_code_fffffff00800142c:
// 0xfffffff00800142c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008001430
_n51_wifi_core_code_fffffff008001430:
// 0xfffffff008001430: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008001434
_n51_wifi_core_code_fffffff008001434:
// 0xfffffff008001434: mov w22, #0x2bc
mov w22, #0x2bc
.globl _n51_wifi_core_code_fffffff008001438
_n51_wifi_core_code_fffffff008001438:
// 0xfffffff008001438: movk w22, #0xe000, lsl #16
movk w22, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00800143c
_n51_wifi_core_code_fffffff00800143c:
// 0xfffffff00800143c: ldr w2, [x20, #0xc]
ldr w2, [x20, #0xc]
.globl _n51_wifi_core_code_fffffff008001440
_n51_wifi_core_code_fffffff008001440:
// 0xfffffff008001440: add x3, x20, #0x10
add x3, x20, #0x10
.globl _n51_wifi_core_code_fffffff008001444
_n51_wifi_core_code_fffffff008001444:
// 0xfffffff008001444: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008001448
_n51_wifi_core_code_fffffff008001448:
// 0xfffffff008001448: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff00800144c
_n51_wifi_core_code_fffffff00800144c:
// 0xfffffff00800144c: bl #0xfffffff00805d1f4
bl _n51_wifi_core_code_fffffff00805d1f4
.globl _n51_wifi_core_code_fffffff008001450
_n51_wifi_core_code_fffffff008001450:
// 0xfffffff008001450: str x0, [x19, #0x1ba8]
str x0, [x19, #7112]
.globl _n51_wifi_core_code_fffffff008001454
_n51_wifi_core_code_fffffff008001454:
// 0xfffffff008001454: cbz x0, #0xfffffff008001498
cbz x0, _n51_wifi_core_code_fffffff008001498
.globl _n51_wifi_core_code_fffffff008001458
_n51_wifi_core_code_fffffff008001458:
// 0xfffffff008001458: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00800145c
_n51_wifi_core_code_fffffff00800145c:
// 0xfffffff00800145c: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008001460
_n51_wifi_core_code_fffffff008001460:
// 0xfffffff008001460: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008001464
_n51_wifi_core_code_fffffff008001464:
// 0xfffffff008001464: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff008001468
_n51_wifi_core_code_fffffff008001468:
// 0xfffffff008001468: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff00800146c
_n51_wifi_core_code_fffffff00800146c:
// 0xfffffff00800146c: b.lt #0xfffffff008001478
b.lt _n51_wifi_core_code_fffffff008001478
.globl _n51_wifi_core_code_fffffff008001470
_n51_wifi_core_code_fffffff008001470:
// 0xfffffff008001470: ldrb w9, [x9, #0x20]
ldrb w9, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff008001474
_n51_wifi_core_code_fffffff008001474:
// 0xfffffff008001474: tbnz w9, #0, #0xfffffff0080015ec
tbnz w9, #0, _n51_wifi_core_code_fffffff0080015ec
.globl _n51_wifi_core_code_fffffff008001478
_n51_wifi_core_code_fffffff008001478:
// 0xfffffff008001478: ldr x8, [x19, #0x1a20]
ldr x8, [x19, #6720]
.globl _n51_wifi_core_code_fffffff00800147c
_n51_wifi_core_code_fffffff00800147c:
// 0xfffffff00800147c: tbz w8, #0xd, #0xfffffff00800148c
tbz w8, #0xd, _n51_wifi_core_code_fffffff00800148c
.globl _n51_wifi_core_code_fffffff008001480
_n51_wifi_core_code_fffffff008001480:
// 0xfffffff008001480: ldr x9, [x19, #0x1ba8]
ldr x9, [x19, #7112]
.globl _n51_wifi_core_code_fffffff008001484
_n51_wifi_core_code_fffffff008001484:
// 0xfffffff008001484: mov w10, #1
mov w10, #1
.globl _n51_wifi_core_code_fffffff008001488
_n51_wifi_core_code_fffffff008001488:
// 0xfffffff008001488: strb w10, [x9, #0x218]
strb w10, [x9, #544]
.globl _n51_wifi_core_code_fffffff00800148c
_n51_wifi_core_code_fffffff00800148c:
// 0xfffffff00800148c: tbnz w8, #0xc, #0xfffffff0080014a0
tbnz w8, #0xc, _n51_wifi_core_code_fffffff0080014a0
.globl _n51_wifi_core_code_fffffff008001490
_n51_wifi_core_code_fffffff008001490:
// 0xfffffff008001490: ldr x0, [x19, #0x1ba8]
ldr x0, [x19, #7112]
.globl _n51_wifi_core_code_fffffff008001494
_n51_wifi_core_code_fffffff008001494:
// 0xfffffff008001494: b #0xfffffff0080014ac
b _n51_wifi_core_code_fffffff0080014ac
.globl _n51_wifi_core_code_fffffff008001498
_n51_wifi_core_code_fffffff008001498:
// 0xfffffff008001498: add w21, w22, #1
add w21, w22, #1
.globl _n51_wifi_core_code_fffffff00800149c
_n51_wifi_core_code_fffffff00800149c:
// 0xfffffff00800149c: b #0xfffffff00800154c
b _n51_wifi_core_code_fffffff00800154c
.globl _n51_wifi_core_code_fffffff0080014a0
_n51_wifi_core_code_fffffff0080014a0:
// 0xfffffff0080014a0: ldr x0, [x19, #0x1ba8]
ldr x0, [x19, #7112]
.globl _n51_wifi_core_code_fffffff0080014a4
_n51_wifi_core_code_fffffff0080014a4:
// 0xfffffff0080014a4: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff0080014a8
_n51_wifi_core_code_fffffff0080014a8:
// 0xfffffff0080014a8: strb w8, [x0, #0x219]
strb w8, [x0, #545]
.globl _n51_wifi_core_code_fffffff0080014ac
_n51_wifi_core_code_fffffff0080014ac:
// 0xfffffff0080014ac: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080014b0
_n51_wifi_core_code_fffffff0080014b0:
// 0xfffffff0080014b0: ldr x8, [x8, #0x358]
ldr x8, [x8, #864]
.globl _n51_wifi_core_code_fffffff0080014b4
_n51_wifi_core_code_fffffff0080014b4:
// 0xfffffff0080014b4: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff0080014b8
_n51_wifi_core_code_fffffff0080014b8:
// 0xfffffff0080014b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080014bc
_n51_wifi_core_code_fffffff0080014bc:
// 0xfffffff0080014bc: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff0080014c0
_n51_wifi_core_code_fffffff0080014c0:
// 0xfffffff0080014c0: ldr x0, [x19, #0x1ba8]
ldr x0, [x19, #7112]
.globl _n51_wifi_core_code_fffffff0080014c4
_n51_wifi_core_code_fffffff0080014c4:
// 0xfffffff0080014c4: tbz w8, #0, #0xfffffff00800150c
tbz w8, #0, _n51_wifi_core_code_fffffff00800150c
.globl _n51_wifi_core_code_fffffff0080014c8
_n51_wifi_core_code_fffffff0080014c8:
// 0xfffffff0080014c8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080014cc
_n51_wifi_core_code_fffffff0080014cc:
// 0xfffffff0080014cc: ldr x8, [x8, #0x2a8]
ldr x8, [x8, #688]
.globl _n51_wifi_core_code_fffffff0080014d0
_n51_wifi_core_code_fffffff0080014d0:
// 0xfffffff0080014d0: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff0080014d4
_n51_wifi_core_code_fffffff0080014d4:
// 0xfffffff0080014d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080014d8
_n51_wifi_core_code_fffffff0080014d8:
// 0xfffffff0080014d8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff0080014dc
_n51_wifi_core_code_fffffff0080014dc:
// 0xfffffff0080014dc: ldr x0, [x19, #0x1ba8]
ldr x0, [x19, #7112]
.globl _n51_wifi_core_code_fffffff0080014e0
_n51_wifi_core_code_fffffff0080014e0:
// 0xfffffff0080014e0: tbz w8, #0, #0xfffffff0080014f8
tbz w8, #0, _n51_wifi_core_code_fffffff0080014f8
.globl _n51_wifi_core_code_fffffff0080014e4
_n51_wifi_core_code_fffffff0080014e4:
// 0xfffffff0080014e4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080014e8
_n51_wifi_core_code_fffffff0080014e8:
// 0xfffffff0080014e8: ldr x8, [x8, #0x298]
ldr x8, [x8, #672]
.globl _n51_wifi_core_code_fffffff0080014ec
_n51_wifi_core_code_fffffff0080014ec:
// 0xfffffff0080014ec: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff0080014f0
_n51_wifi_core_code_fffffff0080014f0:
// 0xfffffff0080014f0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080014f4
_n51_wifi_core_code_fffffff0080014f4:
// 0xfffffff0080014f4: b #0xfffffff008001290
b _n51_wifi_core_code_fffffff008001290
.globl _n51_wifi_core_code_fffffff0080014f8
_n51_wifi_core_code_fffffff0080014f8:
// 0xfffffff0080014f8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080014fc
_n51_wifi_core_code_fffffff0080014fc:
// 0xfffffff0080014fc: ldr x8, [x8, #0x2b0]
ldr x8, [x8, #696]
.globl _n51_wifi_core_code_fffffff008001500
_n51_wifi_core_code_fffffff008001500:
// 0xfffffff008001500: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008001504
_n51_wifi_core_code_fffffff008001504:
// 0xfffffff008001504: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008001508
_n51_wifi_core_code_fffffff008001508:
// 0xfffffff008001508: ldr x0, [x19, #0x1ba8]
ldr x0, [x19, #7112]
.globl _n51_wifi_core_code_fffffff00800150c
_n51_wifi_core_code_fffffff00800150c:
// 0xfffffff00800150c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008001510
_n51_wifi_core_code_fffffff008001510:
// 0xfffffff008001510: ldr x8, [x8, #0x360]
ldr x8, [x8, #872]
.globl _n51_wifi_core_code_fffffff008001514
_n51_wifi_core_code_fffffff008001514:
// 0xfffffff008001514: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008001518
_n51_wifi_core_code_fffffff008001518:
// 0xfffffff008001518: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00800151c
_n51_wifi_core_code_fffffff00800151c:
// 0xfffffff00800151c: ldr x0, [x19, #0x1ba8]
ldr x0, [x19, #7112]
.globl _n51_wifi_core_code_fffffff008001520
_n51_wifi_core_code_fffffff008001520:
// 0xfffffff008001520: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008001524
_n51_wifi_core_code_fffffff008001524:
// 0xfffffff008001524: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008001528
_n51_wifi_core_code_fffffff008001528:
// 0xfffffff008001528: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00800152c
_n51_wifi_core_code_fffffff00800152c:
// 0xfffffff00800152c: str xzr, [x19, #0x1ba8]
str xzr, [x19, #7112]
.globl _n51_wifi_core_code_fffffff008001530
_n51_wifi_core_code_fffffff008001530:
// 0xfffffff008001530: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008001534
_n51_wifi_core_code_fffffff008001534:
// 0xfffffff008001534: ldr x8, [x8, #0x470]
ldr x8, [x8, #1144]
.globl _n51_wifi_core_code_fffffff008001538
_n51_wifi_core_code_fffffff008001538:
// 0xfffffff008001538: mov w1, #0x2bc
mov w1, #0x2bc
.globl _n51_wifi_core_code_fffffff00800153c
_n51_wifi_core_code_fffffff00800153c:
// 0xfffffff00800153c: movk w1, #0xe000, lsl #16
movk w1, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff008001540
_n51_wifi_core_code_fffffff008001540:
// 0xfffffff008001540: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008001544
_n51_wifi_core_code_fffffff008001544:
// 0xfffffff008001544: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008001548
_n51_wifi_core_code_fffffff008001548:
// 0xfffffff008001548: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00800154c
_n51_wifi_core_code_fffffff00800154c:
// 0xfffffff00800154c: ldur x8, [x29, #-0x38]
ldur x8, [x29, #-0x38]
.globl _n51_wifi_core_code_fffffff008001550
_n51_wifi_core_code_fffffff008001550:
// 0xfffffff008001550: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008001554
_n51_wifi_core_code_fffffff008001554:
// 0xfffffff008001554: nop 
nop 
.globl _n51_wifi_core_code_fffffff008001558
_n51_wifi_core_code_fffffff008001558:
// 0xfffffff008001558: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff00800155c
_n51_wifi_core_code_fffffff00800155c:
// 0xfffffff00800155c: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff008001560
_n51_wifi_core_code_fffffff008001560:
// 0xfffffff008001560: b.ne #0xfffffff008001618
b.ne _n51_wifi_core_code_fffffff008001618
.globl _n51_wifi_core_code_fffffff008001564
_n51_wifi_core_code_fffffff008001564:
// 0xfffffff008001564: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008001568
_n51_wifi_core_code_fffffff008001568:
// 0xfffffff008001568: ldp x29, x30, [sp, #0xb0]
ldp x29, x30, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00800156c
_n51_wifi_core_code_fffffff00800156c:
// 0xfffffff00800156c: ldp x20, x19, [sp, #0xa0]
ldp x20, x19, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff008001570
_n51_wifi_core_code_fffffff008001570:
// 0xfffffff008001570: ldp x22, x21, [sp, #0x90]
ldp x22, x21, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008001574
_n51_wifi_core_code_fffffff008001574:
// 0xfffffff008001574: ldp x24, x23, [sp, #0x80]
ldp x24, x23, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008001578
_n51_wifi_core_code_fffffff008001578:
// 0xfffffff008001578: add sp, sp, #0xc0
add sp, sp, #0xc0
.globl _n51_wifi_core_code_fffffff00800157c
_n51_wifi_core_code_fffffff00800157c:
// 0xfffffff00800157c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008001580
_n51_wifi_core_code_fffffff008001580:
// 0xfffffff008001580: mov w8, #0x34ce
mov w8, #0x34ce
.globl _n51_wifi_core_code_fffffff008001584
_n51_wifi_core_code_fffffff008001584:
// 0xfffffff008001584: adrp x9, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001588
_n51_wifi_core_code_fffffff008001588:
// 0xfffffff008001588: add x9, x9, #0xb65
adrp x9, L_n51_core_interface_string_fffffff00723cb65@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723cb65@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800158c
_n51_wifi_core_code_fffffff00800158c:
// 0xfffffff00800158c: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008001590
_n51_wifi_core_code_fffffff008001590:
// 0xfffffff008001590: stp x8, x21, [sp, #8]
stp x8, x21, [sp, #8]
.globl _n51_wifi_core_code_fffffff008001594
_n51_wifi_core_code_fffffff008001594:
// 0xfffffff008001594: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001598
_n51_wifi_core_code_fffffff008001598:
// 0xfffffff008001598: add x1, x1, #0xb55
adrp x1, L_n51_core_interface_string_fffffff00723cb55@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723cb55@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800159c
_n51_wifi_core_code_fffffff00800159c:
// 0xfffffff00800159c: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff0080015a0
_n51_wifi_core_code_fffffff0080015a0:
// 0xfffffff0080015a0: b #0xfffffff008001248
b _n51_wifi_core_code_fffffff008001248
.globl _n51_wifi_core_code_fffffff0080015a4
_n51_wifi_core_code_fffffff0080015a4:
// 0xfffffff0080015a4: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080015a8
_n51_wifi_core_code_fffffff0080015a8:
// 0xfffffff0080015a8: mov w8, #0x34df
mov w8, #0x34df
.globl _n51_wifi_core_code_fffffff0080015ac
_n51_wifi_core_code_fffffff0080015ac:
// 0xfffffff0080015ac: adrp x9, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080015b0
_n51_wifi_core_code_fffffff0080015b0:
// 0xfffffff0080015b0: add x9, x9, #0xb65
adrp x9, L_n51_core_interface_string_fffffff00723cb65@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723cb65@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080015b4
_n51_wifi_core_code_fffffff0080015b4:
// 0xfffffff0080015b4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080015b8
_n51_wifi_core_code_fffffff0080015b8:
// 0xfffffff0080015b8: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080015bc
_n51_wifi_core_code_fffffff0080015bc:
// 0xfffffff0080015bc: add x1, x1, #0xbc5
adrp x1, L_n51_core_interface_string_fffffff00723cbc5@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723cbc5@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080015c0
_n51_wifi_core_code_fffffff0080015c0:
// 0xfffffff0080015c0: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff0080015c4
_n51_wifi_core_code_fffffff0080015c4:
// 0xfffffff0080015c4: ldr w8, [x20, #0xc]
ldr w8, [x20, #0xc]
.globl _n51_wifi_core_code_fffffff0080015c8
_n51_wifi_core_code_fffffff0080015c8:
// 0xfffffff0080015c8: b #0xfffffff00800126c
b _n51_wifi_core_code_fffffff00800126c
.globl _n51_wifi_core_code_fffffff0080015cc
_n51_wifi_core_code_fffffff0080015cc:
// 0xfffffff0080015cc: mov w8, #0x34d4
mov w8, #0x34d4
.globl _n51_wifi_core_code_fffffff0080015d0
_n51_wifi_core_code_fffffff0080015d0:
// 0xfffffff0080015d0: adrp x9, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080015d4
_n51_wifi_core_code_fffffff0080015d4:
// 0xfffffff0080015d4: add x9, x9, #0xb65
adrp x9, L_n51_core_interface_string_fffffff00723cb65@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723cb65@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080015d8
_n51_wifi_core_code_fffffff0080015d8:
// 0xfffffff0080015d8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080015dc
_n51_wifi_core_code_fffffff0080015dc:
// 0xfffffff0080015dc: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080015e0
_n51_wifi_core_code_fffffff0080015e0:
// 0xfffffff0080015e0: add x1, x1, #0xb7a
adrp x1, L_n51_core_interface_string_fffffff00723cb7a@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723cb7a@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080015e4
_n51_wifi_core_code_fffffff0080015e4:
// 0xfffffff0080015e4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff0080015e8
_n51_wifi_core_code_fffffff0080015e8:
// 0xfffffff0080015e8: b #0xfffffff0080012bc
b _n51_wifi_core_code_fffffff0080012bc
.globl _n51_wifi_core_code_fffffff0080015ec
_n51_wifi_core_code_fffffff0080015ec:
// 0xfffffff0080015ec: ldr w8, [x8, #0x230]
ldr w8, [x8, #568]
.globl _n51_wifi_core_code_fffffff0080015f0
_n51_wifi_core_code_fffffff0080015f0:
// 0xfffffff0080015f0: stp xzr, x8, [sp, #0x10]
stp xzr, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080015f4
_n51_wifi_core_code_fffffff0080015f4:
// 0xfffffff0080015f4: mov w8, #0x3507
mov w8, #0x3507
.globl _n51_wifi_core_code_fffffff0080015f8
_n51_wifi_core_code_fffffff0080015f8:
// 0xfffffff0080015f8: adrp x9, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080015fc
_n51_wifi_core_code_fffffff0080015fc:
// 0xfffffff0080015fc: add x9, x9, #0xb65
adrp x9, L_n51_core_interface_string_fffffff00723cb65@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723cb65@PAGEOFF
.globl _n51_wifi_core_code_fffffff008001600
_n51_wifi_core_code_fffffff008001600:
// 0xfffffff008001600: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008001604
_n51_wifi_core_code_fffffff008001604:
// 0xfffffff008001604: adrp x2, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001608
_n51_wifi_core_code_fffffff008001608:
// 0xfffffff008001608: add x2, x2, #0xc7f
adrp x2, L_n51_core_interface_string_fffffff00723cc7f@PAGE
add x2, x2, L_n51_core_interface_string_fffffff00723cc7f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800160c
_n51_wifi_core_code_fffffff00800160c:
// 0xfffffff00800160c: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008001610
_n51_wifi_core_code_fffffff008001610:
// 0xfffffff008001610: bl #0xfffffff007f699cc
bl _n51_wifi_commander_native_fffffff005f56918
.globl _n51_wifi_core_code_fffffff008001614
_n51_wifi_core_code_fffffff008001614:
// 0xfffffff008001614: b #0xfffffff008001478
b _n51_wifi_core_code_fffffff008001478
.globl _n51_wifi_core_code_fffffff008001618
_n51_wifi_core_code_fffffff008001618:
// 0xfffffff008001618: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff00800161c
_n51_wifi_core_code_fffffff00800161c:
// 0xfffffff00800161c: sub sp, sp, #0xb0
sub sp, sp, #0xb0
.globl _n51_wifi_core_code_fffffff008001620
_n51_wifi_core_code_fffffff008001620:
// 0xfffffff008001620: stp x22, x21, [sp, #0x80]
stp x22, x21, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008001624
_n51_wifi_core_code_fffffff008001624:
// 0xfffffff008001624: stp x20, x19, [sp, #0x90]
stp x20, x19, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008001628
_n51_wifi_core_code_fffffff008001628:
// 0xfffffff008001628: stp x29, x30, [sp, #0xa0]
stp x29, x30, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00800162c
_n51_wifi_core_code_fffffff00800162c:
// 0xfffffff00800162c: add x29, sp, #0xa0
add x29, sp, #0xa0
.globl _n51_wifi_core_code_fffffff008001630
_n51_wifi_core_code_fffffff008001630:
// 0xfffffff008001630: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008001634
_n51_wifi_core_code_fffffff008001634:
// 0xfffffff008001634: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008001638
_n51_wifi_core_code_fffffff008001638:
// 0xfffffff008001638: nop 
nop 
.globl _n51_wifi_core_code_fffffff00800163c
_n51_wifi_core_code_fffffff00800163c:
// 0xfffffff00800163c: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff008001640
_n51_wifi_core_code_fffffff008001640:
// 0xfffffff008001640: stur x8, [x29, #-0x28]
stur x8, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff008001644
_n51_wifi_core_code_fffffff008001644:
// 0xfffffff008001644: ldr x8, [x0, #0x1ba0]
ldr x8, [x0, #7104]
.globl _n51_wifi_core_code_fffffff008001648
_n51_wifi_core_code_fffffff008001648:
// 0xfffffff008001648: cbz x8, #0xfffffff008001668
cbz x8, _n51_wifi_core_code_fffffff008001668
.globl _n51_wifi_core_code_fffffff00800164c
_n51_wifi_core_code_fffffff00800164c:
// 0xfffffff00800164c: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008001650
_n51_wifi_core_code_fffffff008001650:
// 0xfffffff008001650: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008001654
_n51_wifi_core_code_fffffff008001654:
// 0xfffffff008001654: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008001658
_n51_wifi_core_code_fffffff008001658:
// 0xfffffff008001658: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00800165c
_n51_wifi_core_code_fffffff00800165c:
// 0xfffffff00800165c: b.ge #0xfffffff008001834
b.ge _n51_wifi_core_code_fffffff008001834
.globl _n51_wifi_core_code_fffffff008001660
_n51_wifi_core_code_fffffff008001660:
// 0xfffffff008001660: mov w20, #0
mov w20, #0
.globl _n51_wifi_core_code_fffffff008001664
_n51_wifi_core_code_fffffff008001664:
// 0xfffffff008001664: b #0xfffffff008001804
b _n51_wifi_core_code_fffffff008001804
.globl _n51_wifi_core_code_fffffff008001668
_n51_wifi_core_code_fffffff008001668:
// 0xfffffff008001668: movi v0.16b, #0
movi v0.16b, #0
.globl _n51_wifi_core_code_fffffff00800166c
_n51_wifi_core_code_fffffff00800166c:
// 0xfffffff00800166c: stur q0, [x29, #-0x38]
stur q0, [x29, #-0x38]
.globl _n51_wifi_core_code_fffffff008001670
_n51_wifi_core_code_fffffff008001670:
// 0xfffffff008001670: stur q0, [x29, #-0x48]
stur q0, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff008001674
_n51_wifi_core_code_fffffff008001674:
// 0xfffffff008001674: adrp x0, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff008001678
_n51_wifi_core_code_fffffff008001678:
// 0xfffffff008001678: add x0, x0, #0xd59
adrp x0, L_n51_core_interface_string_fffffff00725ad59@PAGE
add x0, x0, L_n51_core_interface_string_fffffff00725ad59@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800167c
_n51_wifi_core_code_fffffff00800167c:
// 0xfffffff00800167c: mov w2, #0x20
mov w2, #0x20
.globl _n51_wifi_core_code_fffffff008001680
_n51_wifi_core_code_fffffff008001680:
// 0xfffffff008001680: sub x1, x29, #0x48
sub x1, x29, #0x48
.globl _n51_wifi_core_code_fffffff008001684
_n51_wifi_core_code_fffffff008001684:
// 0xfffffff008001684: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff008001688
_n51_wifi_core_code_fffffff008001688:
// 0xfffffff008001688: cbz w0, #0xfffffff0080016b0
cbz w0, _n51_wifi_core_code_fffffff0080016b0
.globl _n51_wifi_core_code_fffffff00800168c
_n51_wifi_core_code_fffffff00800168c:
// 0xfffffff00800168c: add x0, sp, #0x50
add x0, sp, #0x50
.globl _n51_wifi_core_code_fffffff008001690
_n51_wifi_core_code_fffffff008001690:
// 0xfffffff008001690: sub x1, x29, #0x48
sub x1, x29, #0x48
.globl _n51_wifi_core_code_fffffff008001694
_n51_wifi_core_code_fffffff008001694:
// 0xfffffff008001694: bl #0xfffffff008001950
bl _n51_wifi_core_code_fffffff008001950
.globl _n51_wifi_core_code_fffffff008001698
_n51_wifi_core_code_fffffff008001698:
// 0xfffffff008001698: ldr x20, [x19, #0x1db0]
ldr x20, [x19, #7632]
.globl _n51_wifi_core_code_fffffff00800169c
_n51_wifi_core_code_fffffff00800169c:
// 0xfffffff00800169c: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff0080016a0
_n51_wifi_core_code_fffffff0080016a0:
// 0xfffffff0080016a0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080016a4
_n51_wifi_core_code_fffffff0080016a4:
// 0xfffffff0080016a4: cbz w0, #0xfffffff0080016d8
cbz w0, _n51_wifi_core_code_fffffff0080016d8
.globl _n51_wifi_core_code_fffffff0080016a8
_n51_wifi_core_code_fffffff0080016a8:
// 0xfffffff0080016a8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080016ac
_n51_wifi_core_code_fffffff0080016ac:
// 0xfffffff0080016ac: b.ge #0xfffffff0080018a4
b.ge _n51_wifi_core_code_fffffff0080018a4
.globl _n51_wifi_core_code_fffffff0080016b0
_n51_wifi_core_code_fffffff0080016b0:
// 0xfffffff0080016b0: mov x20, #0
mov x20, #0
.globl _n51_wifi_core_code_fffffff0080016b4
_n51_wifi_core_code_fffffff0080016b4:
// 0xfffffff0080016b4: add x21, sp, #0x50
add x21, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080016b8
_n51_wifi_core_code_fffffff0080016b8:
// 0xfffffff0080016b8: bl #0xfffffff007767828
bl _random
.globl _n51_wifi_core_code_fffffff0080016bc
_n51_wifi_core_code_fffffff0080016bc:
// 0xfffffff0080016bc: strb w0, [x21, x20]
strb w0, [x21, x20]
.globl _n51_wifi_core_code_fffffff0080016c0
_n51_wifi_core_code_fffffff0080016c0:
// 0xfffffff0080016c0: add x20, x20, #1
add x20, x20, #1
.globl _n51_wifi_core_code_fffffff0080016c4
_n51_wifi_core_code_fffffff0080016c4:
// 0xfffffff0080016c4: cmp x20, #6
cmp x20, #6
.globl _n51_wifi_core_code_fffffff0080016c8
_n51_wifi_core_code_fffffff0080016c8:
// 0xfffffff0080016c8: b.ne #0xfffffff0080016b8
b.ne _n51_wifi_core_code_fffffff0080016b8
.globl _n51_wifi_core_code_fffffff0080016cc
_n51_wifi_core_code_fffffff0080016cc:
// 0xfffffff0080016cc: mov w8, #0x1db0
mov w8, #0x1db0
.globl _n51_wifi_core_code_fffffff0080016d0
_n51_wifi_core_code_fffffff0080016d0:
// 0xfffffff0080016d0: add x21, x19, x8
add x21, x19, #1, lsl #12
add x21, x21, #3536
.globl _n51_wifi_core_code_fffffff0080016d4
_n51_wifi_core_code_fffffff0080016d4:
// 0xfffffff0080016d4: b #0xfffffff0080016e8
b _n51_wifi_core_code_fffffff0080016e8
.globl _n51_wifi_core_code_fffffff0080016d8
_n51_wifi_core_code_fffffff0080016d8:
// 0xfffffff0080016d8: mov w9, #0x1db0
mov w9, #0x1db0
.globl _n51_wifi_core_code_fffffff0080016dc
_n51_wifi_core_code_fffffff0080016dc:
// 0xfffffff0080016dc: add x21, x19, x9
add x21, x19, #1, lsl #12
add x21, x21, #3536
.globl _n51_wifi_core_code_fffffff0080016e0
_n51_wifi_core_code_fffffff0080016e0:
// 0xfffffff0080016e0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080016e4
_n51_wifi_core_code_fffffff0080016e4:
// 0xfffffff0080016e4: b.ge #0xfffffff0080018ec
b.ge _n51_wifi_core_code_fffffff0080018ec
.globl _n51_wifi_core_code_fffffff0080016e8
_n51_wifi_core_code_fffffff0080016e8:
// 0xfffffff0080016e8: ldrb w8, [sp, #0x50]
ldrb w8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080016ec
_n51_wifi_core_code_fffffff0080016ec:
// 0xfffffff0080016ec: and w8, w8, #0xfc
and w8, w8, #0xfc
.globl _n51_wifi_core_code_fffffff0080016f0
_n51_wifi_core_code_fffffff0080016f0:
// 0xfffffff0080016f0: orr w8, w8, #2
orr w8, w8, #2
.globl _n51_wifi_core_code_fffffff0080016f4
_n51_wifi_core_code_fffffff0080016f4:
// 0xfffffff0080016f4: strb w8, [sp, #0x50]
strb w8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080016f8
_n51_wifi_core_code_fffffff0080016f8:
// 0xfffffff0080016f8: ldr x0, [x21]
ldr x0, [x21]
.globl _n51_wifi_core_code_fffffff0080016fc
_n51_wifi_core_code_fffffff0080016fc:
// 0xfffffff0080016fc: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008001700
_n51_wifi_core_code_fffffff008001700:
// 0xfffffff008001700: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008001704
_n51_wifi_core_code_fffffff008001704:
// 0xfffffff008001704: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008001708
_n51_wifi_core_code_fffffff008001708:
// 0xfffffff008001708: b.ge #0xfffffff008001854
b.ge _n51_wifi_core_code_fffffff008001854
.globl _n51_wifi_core_code_fffffff00800170c
_n51_wifi_core_code_fffffff00800170c:
// 0xfffffff00800170c: adrp x2, #0xfffffff00725b000
nop
.globl _n51_wifi_core_code_fffffff008001710
_n51_wifi_core_code_fffffff008001710:
// 0xfffffff008001710: add x2, x2, #0x253
adrp x2, L_n51_core_interface_string_fffffff00725b253@PAGE
add x2, x2, L_n51_core_interface_string_fffffff00725b253@PAGEOFF
.globl _n51_wifi_core_code_fffffff008001714
_n51_wifi_core_code_fffffff008001714:
// 0xfffffff008001714: add x1, sp, #0x50
add x1, sp, #0x50
.globl _n51_wifi_core_code_fffffff008001718
_n51_wifi_core_code_fffffff008001718:
// 0xfffffff008001718: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00800171c
_n51_wifi_core_code_fffffff00800171c:
// 0xfffffff00800171c: bl #0xfffffff00806d118
bl _n51_wifi_core_code_fffffff00806d118
.globl _n51_wifi_core_code_fffffff008001720
_n51_wifi_core_code_fffffff008001720:
// 0xfffffff008001720: str x0, [x19, #0x1ba0]
str x0, [x19, #7104]
.globl _n51_wifi_core_code_fffffff008001724
_n51_wifi_core_code_fffffff008001724:
// 0xfffffff008001724: cbz x0, #0xfffffff00800177c
cbz x0, _n51_wifi_core_code_fffffff00800177c
.globl _n51_wifi_core_code_fffffff008001728
_n51_wifi_core_code_fffffff008001728:
// 0xfffffff008001728: bl #0xfffffff00806ac8c
bl _n51_wifi_core_code_fffffff00806ac8c
.globl _n51_wifi_core_code_fffffff00800172c
_n51_wifi_core_code_fffffff00800172c:
// 0xfffffff00800172c: ldr x0, [x19, #0x1ba0]
ldr x0, [x19, #7104]
.globl _n51_wifi_core_code_fffffff008001730
_n51_wifi_core_code_fffffff008001730:
// 0xfffffff008001730: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008001734
_n51_wifi_core_code_fffffff008001734:
// 0xfffffff008001734: ldr x8, [x8, #0x358]
ldr x8, [x8, #864]
.globl _n51_wifi_core_code_fffffff008001738
_n51_wifi_core_code_fffffff008001738:
// 0xfffffff008001738: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00800173c
_n51_wifi_core_code_fffffff00800173c:
// 0xfffffff00800173c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008001740
_n51_wifi_core_code_fffffff008001740:
// 0xfffffff008001740: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008001744
_n51_wifi_core_code_fffffff008001744:
// 0xfffffff008001744: ldr x0, [x19, #0x1ba0]
ldr x0, [x19, #7104]
.globl _n51_wifi_core_code_fffffff008001748
_n51_wifi_core_code_fffffff008001748:
// 0xfffffff008001748: tbz w8, #0, #0xfffffff0080017b8
tbz w8, #0, _n51_wifi_core_code_fffffff0080017b8
.globl _n51_wifi_core_code_fffffff00800174c
_n51_wifi_core_code_fffffff00800174c:
// 0xfffffff00800174c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008001750
_n51_wifi_core_code_fffffff008001750:
// 0xfffffff008001750: ldr x8, [x8, #0x2a8]
ldr x8, [x8, #688]
.globl _n51_wifi_core_code_fffffff008001754
_n51_wifi_core_code_fffffff008001754:
// 0xfffffff008001754: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008001758
_n51_wifi_core_code_fffffff008001758:
// 0xfffffff008001758: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00800175c
_n51_wifi_core_code_fffffff00800175c:
// 0xfffffff00800175c: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008001760
_n51_wifi_core_code_fffffff008001760:
// 0xfffffff008001760: ldr x0, [x19, #0x1ba0]
ldr x0, [x19, #7104]
.globl _n51_wifi_core_code_fffffff008001764
_n51_wifi_core_code_fffffff008001764:
// 0xfffffff008001764: tbz w8, #0, #0xfffffff0080017c4
tbz w8, #0, _n51_wifi_core_code_fffffff0080017c4
.globl _n51_wifi_core_code_fffffff008001768
_n51_wifi_core_code_fffffff008001768:
// 0xfffffff008001768: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00800176c
_n51_wifi_core_code_fffffff00800176c:
// 0xfffffff00800176c: ldr x8, [x8, #0x298]
ldr x8, [x8, #672]
.globl _n51_wifi_core_code_fffffff008001770
_n51_wifi_core_code_fffffff008001770:
// 0xfffffff008001770: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008001774
_n51_wifi_core_code_fffffff008001774:
// 0xfffffff008001774: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008001778
_n51_wifi_core_code_fffffff008001778:
// 0xfffffff008001778: b #0xfffffff008001660
b _n51_wifi_core_code_fffffff008001660
.globl _n51_wifi_core_code_fffffff00800177c
_n51_wifi_core_code_fffffff00800177c:
// 0xfffffff00800177c: mov w20, #0x2bc
mov w20, #0x2bc
.globl _n51_wifi_core_code_fffffff008001780
_n51_wifi_core_code_fffffff008001780:
// 0xfffffff008001780: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff008001784
_n51_wifi_core_code_fffffff008001784:
// 0xfffffff008001784: ldr x0, [x21]
ldr x0, [x21]
.globl _n51_wifi_core_code_fffffff008001788
_n51_wifi_core_code_fffffff008001788:
// 0xfffffff008001788: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00800178c
_n51_wifi_core_code_fffffff00800178c:
// 0xfffffff00800178c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008001790
_n51_wifi_core_code_fffffff008001790:
// 0xfffffff008001790: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008001794
_n51_wifi_core_code_fffffff008001794:
// 0xfffffff008001794: b.lt #0xfffffff008001804
b.lt _n51_wifi_core_code_fffffff008001804
.globl _n51_wifi_core_code_fffffff008001798
_n51_wifi_core_code_fffffff008001798:
// 0xfffffff008001798: mov w8, #0x2964
mov w8, #0x2964
.globl _n51_wifi_core_code_fffffff00800179c
_n51_wifi_core_code_fffffff00800179c:
// 0xfffffff00800179c: adrp x9, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080017a0
_n51_wifi_core_code_fffffff0080017a0:
// 0xfffffff0080017a0: add x9, x9, #0xcc9
adrp x9, L_n51_core_interface_string_fffffff00723ccc9@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723ccc9@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080017a4
_n51_wifi_core_code_fffffff0080017a4:
// 0xfffffff0080017a4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080017a8
_n51_wifi_core_code_fffffff0080017a8:
// 0xfffffff0080017a8: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080017ac
_n51_wifi_core_code_fffffff0080017ac:
// 0xfffffff0080017ac: add x1, x1, #0xd9c
adrp x1, L_n51_core_interface_string_fffffff00723cd9c@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723cd9c@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080017b0
_n51_wifi_core_code_fffffff0080017b0:
// 0xfffffff0080017b0: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff0080017b4
_n51_wifi_core_code_fffffff0080017b4:
// 0xfffffff0080017b4: b #0xfffffff008001804
b _n51_wifi_core_code_fffffff008001804
.globl _n51_wifi_core_code_fffffff0080017b8
_n51_wifi_core_code_fffffff0080017b8:
// 0xfffffff0080017b8: mov w20, #0x2bc
mov w20, #0x2bc
.globl _n51_wifi_core_code_fffffff0080017bc
_n51_wifi_core_code_fffffff0080017bc:
// 0xfffffff0080017bc: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff0080017c0
_n51_wifi_core_code_fffffff0080017c0:
// 0xfffffff0080017c0: b #0xfffffff0080017e0
b _n51_wifi_core_code_fffffff0080017e0
.globl _n51_wifi_core_code_fffffff0080017c4
_n51_wifi_core_code_fffffff0080017c4:
// 0xfffffff0080017c4: mov w20, #0x2bc
mov w20, #0x2bc
.globl _n51_wifi_core_code_fffffff0080017c8
_n51_wifi_core_code_fffffff0080017c8:
// 0xfffffff0080017c8: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff0080017cc
_n51_wifi_core_code_fffffff0080017cc:
// 0xfffffff0080017cc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080017d0
_n51_wifi_core_code_fffffff0080017d0:
// 0xfffffff0080017d0: ldr x8, [x8, #0x2b0]
ldr x8, [x8, #696]
.globl _n51_wifi_core_code_fffffff0080017d4
_n51_wifi_core_code_fffffff0080017d4:
// 0xfffffff0080017d4: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff0080017d8
_n51_wifi_core_code_fffffff0080017d8:
// 0xfffffff0080017d8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080017dc
_n51_wifi_core_code_fffffff0080017dc:
// 0xfffffff0080017dc: ldr x0, [x19, #0x1ba0]
ldr x0, [x19, #7104]
.globl _n51_wifi_core_code_fffffff0080017e0
_n51_wifi_core_code_fffffff0080017e0:
// 0xfffffff0080017e0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080017e4
_n51_wifi_core_code_fffffff0080017e4:
// 0xfffffff0080017e4: ldr x8, [x8, #0x360]
ldr x8, [x8, #872]
.globl _n51_wifi_core_code_fffffff0080017e8
_n51_wifi_core_code_fffffff0080017e8:
// 0xfffffff0080017e8: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff0080017ec
_n51_wifi_core_code_fffffff0080017ec:
// 0xfffffff0080017ec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080017f0
_n51_wifi_core_code_fffffff0080017f0:
// 0xfffffff0080017f0: ldr x0, [x19, #0x1ba0]
ldr x0, [x19, #7104]
.globl _n51_wifi_core_code_fffffff0080017f4
_n51_wifi_core_code_fffffff0080017f4:
// 0xfffffff0080017f4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080017f8
_n51_wifi_core_code_fffffff0080017f8:
// 0xfffffff0080017f8: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff0080017fc
_n51_wifi_core_code_fffffff0080017fc:
// 0xfffffff0080017fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008001800
_n51_wifi_core_code_fffffff008001800:
// 0xfffffff008001800: str xzr, [x19, #0x1ba0]
str xzr, [x19, #7104]
.globl _n51_wifi_core_code_fffffff008001804
_n51_wifi_core_code_fffffff008001804:
// 0xfffffff008001804: ldur x8, [x29, #-0x28]
ldur x8, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff008001808
_n51_wifi_core_code_fffffff008001808:
// 0xfffffff008001808: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff00800180c
_n51_wifi_core_code_fffffff00800180c:
// 0xfffffff00800180c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008001810
_n51_wifi_core_code_fffffff008001810:
// 0xfffffff008001810: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff008001814
_n51_wifi_core_code_fffffff008001814:
// 0xfffffff008001814: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff008001818
_n51_wifi_core_code_fffffff008001818:
// 0xfffffff008001818: b.ne #0xfffffff00800194c
b.ne _n51_wifi_core_code_fffffff00800194c
.globl _n51_wifi_core_code_fffffff00800181c
_n51_wifi_core_code_fffffff00800181c:
// 0xfffffff00800181c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008001820
_n51_wifi_core_code_fffffff008001820:
// 0xfffffff008001820: ldp x29, x30, [sp, #0xa0]
ldp x29, x30, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff008001824
_n51_wifi_core_code_fffffff008001824:
// 0xfffffff008001824: ldp x20, x19, [sp, #0x90]
ldp x20, x19, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008001828
_n51_wifi_core_code_fffffff008001828:
// 0xfffffff008001828: ldp x22, x21, [sp, #0x80]
ldp x22, x21, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00800182c
_n51_wifi_core_code_fffffff00800182c:
// 0xfffffff00800182c: add sp, sp, #0xb0
add sp, sp, #0xb0
.globl _n51_wifi_core_code_fffffff008001830
_n51_wifi_core_code_fffffff008001830:
// 0xfffffff008001830: ret 
ret 
.globl _n51_wifi_core_code_fffffff008001834
_n51_wifi_core_code_fffffff008001834:
// 0xfffffff008001834: mov w8, #0x2947
mov w8, #0x2947
.globl _n51_wifi_core_code_fffffff008001838
_n51_wifi_core_code_fffffff008001838:
// 0xfffffff008001838: adrp x9, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff00800183c
_n51_wifi_core_code_fffffff00800183c:
// 0xfffffff00800183c: add x9, x9, #0xcc9
adrp x9, L_n51_core_interface_string_fffffff00723ccc9@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723ccc9@PAGEOFF
.globl _n51_wifi_core_code_fffffff008001840
_n51_wifi_core_code_fffffff008001840:
// 0xfffffff008001840: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008001844
_n51_wifi_core_code_fffffff008001844:
// 0xfffffff008001844: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001848
_n51_wifi_core_code_fffffff008001848:
// 0xfffffff008001848: add x1, x1, #0xcb1
adrp x1, L_n51_core_interface_string_fffffff00723ccb1@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723ccb1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800184c
_n51_wifi_core_code_fffffff00800184c:
// 0xfffffff00800184c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008001850
_n51_wifi_core_code_fffffff008001850:
// 0xfffffff008001850: b #0xfffffff008001660
b _n51_wifi_core_code_fffffff008001660
.globl _n51_wifi_core_code_fffffff008001854
_n51_wifi_core_code_fffffff008001854:
// 0xfffffff008001854: ldrb w9, [sp, #0x51]
ldrb w9, [sp, #0x51]
.globl _n51_wifi_core_code_fffffff008001858
_n51_wifi_core_code_fffffff008001858:
// 0xfffffff008001858: ldrb w10, [sp, #0x53]
ldrb w10, [sp, #0x53]
.globl _n51_wifi_core_code_fffffff00800185c
_n51_wifi_core_code_fffffff00800185c:
// 0xfffffff00800185c: ldrb w11, [sp, #0x54]
ldrb w11, [sp, #0x54]
.globl _n51_wifi_core_code_fffffff008001860
_n51_wifi_core_code_fffffff008001860:
// 0xfffffff008001860: ldrb w12, [sp, #0x55]
ldrb w12, [sp, #0x55]
.globl _n51_wifi_core_code_fffffff008001864
_n51_wifi_core_code_fffffff008001864:
// 0xfffffff008001864: ldr x13, [x19, #0xa50]
ldr x13, [x19, #2672]
.globl _n51_wifi_core_code_fffffff008001868
_n51_wifi_core_code_fffffff008001868:
// 0xfffffff008001868: ldr x13, [x13, #0x7c0]
ldr x13, [x13, #0x7c0]
.globl _n51_wifi_core_code_fffffff00800186c
_n51_wifi_core_code_fffffff00800186c:
// 0xfffffff00800186c: cmp x13, #0
cmp x13, #0
.globl _n51_wifi_core_code_fffffff008001870
_n51_wifi_core_code_fffffff008001870:
// 0xfffffff008001870: cset w13, ne
cset w13, ne
.globl _n51_wifi_core_code_fffffff008001874
_n51_wifi_core_code_fffffff008001874:
// 0xfffffff008001874: stp x11, x12, [sp, #0x30]
stp x11, x12, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008001878
_n51_wifi_core_code_fffffff008001878:
// 0xfffffff008001878: stp x10, x10, [sp, #0x20]
stp x10, x10, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00800187c
_n51_wifi_core_code_fffffff00800187c:
// 0xfffffff00800187c: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008001880
_n51_wifi_core_code_fffffff008001880:
// 0xfffffff008001880: adrp x8, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001884
_n51_wifi_core_code_fffffff008001884:
// 0xfffffff008001884: add x8, x8, #0xcc9
adrp x8, L_n51_core_interface_string_fffffff00723ccc9@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723ccc9@PAGEOFF
.globl _n51_wifi_core_code_fffffff008001888
_n51_wifi_core_code_fffffff008001888:
// 0xfffffff008001888: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff00800188c
_n51_wifi_core_code_fffffff00800188c:
// 0xfffffff00800188c: add x1, x1, #0xd65
adrp x1, L_n51_core_interface_string_fffffff00723cd65@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723cd65@PAGEOFF
.globl _n51_wifi_core_code_fffffff008001890
_n51_wifi_core_code_fffffff008001890:
// 0xfffffff008001890: mov w9, #0x2960
mov w9, #0x2960
.globl _n51_wifi_core_code_fffffff008001894
_n51_wifi_core_code_fffffff008001894:
// 0xfffffff008001894: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff008001898
_n51_wifi_core_code_fffffff008001898:
// 0xfffffff008001898: str x13, [sp, #0x40]
str x13, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00800189c
_n51_wifi_core_code_fffffff00800189c:
// 0xfffffff00800189c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff0080018a0
_n51_wifi_core_code_fffffff0080018a0:
// 0xfffffff0080018a0: b #0xfffffff00800170c
b _n51_wifi_core_code_fffffff00800170c
.globl _n51_wifi_core_code_fffffff0080018a4
_n51_wifi_core_code_fffffff0080018a4:
// 0xfffffff0080018a4: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080018a8
_n51_wifi_core_code_fffffff0080018a8:
// 0xfffffff0080018a8: ldr x8, [x8, #0x1e0]
ldr x8, [x8, #488]
.globl _n51_wifi_core_code_fffffff0080018ac
_n51_wifi_core_code_fffffff0080018ac:
// 0xfffffff0080018ac: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080018b0
_n51_wifi_core_code_fffffff0080018b0:
// 0xfffffff0080018b0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080018b4
_n51_wifi_core_code_fffffff0080018b4:
// 0xfffffff0080018b4: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff0080018b8
_n51_wifi_core_code_fffffff0080018b8:
// 0xfffffff0080018b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080018bc
_n51_wifi_core_code_fffffff0080018bc:
// 0xfffffff0080018bc: sub x8, x29, #0x48
sub x8, x29, #0x48
.globl _n51_wifi_core_code_fffffff0080018c0
_n51_wifi_core_code_fffffff0080018c0:
// 0xfffffff0080018c0: stp x8, x21, [sp, #0x20]
stp x8, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080018c4
_n51_wifi_core_code_fffffff0080018c4:
// 0xfffffff0080018c4: adrp x8, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080018c8
_n51_wifi_core_code_fffffff0080018c8:
// 0xfffffff0080018c8: add x8, x8, #0xcc9
adrp x8, L_n51_core_interface_string_fffffff00723ccc9@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723ccc9@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080018cc
_n51_wifi_core_code_fffffff0080018cc:
// 0xfffffff0080018cc: stp x0, x8, [sp, #0x10]
stp x0, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080018d0
_n51_wifi_core_code_fffffff0080018d0:
// 0xfffffff0080018d0: mov w9, #0x2953
mov w9, #0x2953
.globl _n51_wifi_core_code_fffffff0080018d4
_n51_wifi_core_code_fffffff0080018d4:
// 0xfffffff0080018d4: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff0080018d8
_n51_wifi_core_code_fffffff0080018d8:
// 0xfffffff0080018d8: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff0080018dc
_n51_wifi_core_code_fffffff0080018dc:
// 0xfffffff0080018dc: add x1, x1, #0xd2d
adrp x1, L_n51_core_interface_string_fffffff00723cd2d@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723cd2d@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080018e0
_n51_wifi_core_code_fffffff0080018e0:
// 0xfffffff0080018e0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080018e4
_n51_wifi_core_code_fffffff0080018e4:
// 0xfffffff0080018e4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff0080018e8
_n51_wifi_core_code_fffffff0080018e8:
// 0xfffffff0080018e8: b #0xfffffff0080016b0
b _n51_wifi_core_code_fffffff0080016b0
.globl _n51_wifi_core_code_fffffff0080018ec
_n51_wifi_core_code_fffffff0080018ec:
// 0xfffffff0080018ec: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080018f0
_n51_wifi_core_code_fffffff0080018f0:
// 0xfffffff0080018f0: ldr x8, [x8, #0x1e0]
ldr x8, [x8, #488]
.globl _n51_wifi_core_code_fffffff0080018f4
_n51_wifi_core_code_fffffff0080018f4:
// 0xfffffff0080018f4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080018f8
_n51_wifi_core_code_fffffff0080018f8:
// 0xfffffff0080018f8: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff0080018fc
_n51_wifi_core_code_fffffff0080018fc:
// 0xfffffff0080018fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008001900
_n51_wifi_core_code_fffffff008001900:
// 0xfffffff008001900: ldrb w8, [sp, #0x50]
ldrb w8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008001904
_n51_wifi_core_code_fffffff008001904:
// 0xfffffff008001904: ldrb w9, [sp, #0x51]
ldrb w9, [sp, #0x51]
.globl _n51_wifi_core_code_fffffff008001908
_n51_wifi_core_code_fffffff008001908:
// 0xfffffff008001908: ldrb w10, [sp, #0x52]
ldrb w10, [sp, #0x52]
.globl _n51_wifi_core_code_fffffff00800190c
_n51_wifi_core_code_fffffff00800190c:
// 0xfffffff00800190c: ldrb w11, [sp, #0x53]
ldrb w11, [sp, #0x53]
.globl _n51_wifi_core_code_fffffff008001910
_n51_wifi_core_code_fffffff008001910:
// 0xfffffff008001910: ldrb w12, [sp, #0x54]
ldrb w12, [sp, #0x54]
.globl _n51_wifi_core_code_fffffff008001914
_n51_wifi_core_code_fffffff008001914:
// 0xfffffff008001914: ldrb w13, [sp, #0x55]
ldrb w13, [sp, #0x55]
.globl _n51_wifi_core_code_fffffff008001918
_n51_wifi_core_code_fffffff008001918:
// 0xfffffff008001918: stp x12, x13, [sp, #0x40]
stp x12, x13, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00800191c
_n51_wifi_core_code_fffffff00800191c:
// 0xfffffff00800191c: stp x10, x11, [sp, #0x30]
stp x10, x11, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008001920
_n51_wifi_core_code_fffffff008001920:
// 0xfffffff008001920: stp x8, x9, [sp, #0x20]
stp x8, x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008001924
_n51_wifi_core_code_fffffff008001924:
// 0xfffffff008001924: adrp x8, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001928
_n51_wifi_core_code_fffffff008001928:
// 0xfffffff008001928: add x8, x8, #0xcc9
adrp x8, L_n51_core_interface_string_fffffff00723ccc9@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723ccc9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800192c
_n51_wifi_core_code_fffffff00800192c:
// 0xfffffff00800192c: stp x0, x8, [sp, #0x10]
stp x0, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008001930
_n51_wifi_core_code_fffffff008001930:
// 0xfffffff008001930: mov w9, #0x2951
mov w9, #0x2951
.globl _n51_wifi_core_code_fffffff008001934
_n51_wifi_core_code_fffffff008001934:
// 0xfffffff008001934: adrp x1, #0xfffffff00723c000
nop
.globl _n51_wifi_core_code_fffffff008001938
_n51_wifi_core_code_fffffff008001938:
// 0xfffffff008001938: add x1, x1, #0xcdd
adrp x1, L_n51_core_interface_string_fffffff00723ccdd@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723ccdd@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800193c
_n51_wifi_core_code_fffffff00800193c:
// 0xfffffff00800193c: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff008001940
_n51_wifi_core_code_fffffff008001940:
// 0xfffffff008001940: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008001944
_n51_wifi_core_code_fffffff008001944:
// 0xfffffff008001944: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008001948
_n51_wifi_core_code_fffffff008001948:
// 0xfffffff008001948: b #0xfffffff0080016e8
b _n51_wifi_core_code_fffffff0080016e8
.globl _n51_wifi_core_code_fffffff00800194c
_n51_wifi_core_code_fffffff00800194c:
// 0xfffffff00800194c: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff00805d1f4
_n51_wifi_core_code_fffffff00805d1f4:
// 0xfffffff00805d1f4: sub sp, sp, #0x20
sub sp, sp, #0x20
.globl _n51_wifi_core_code_fffffff00805d1f8
_n51_wifi_core_code_fffffff00805d1f8:
// 0xfffffff00805d1f8: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00805d1fc
_n51_wifi_core_code_fffffff00805d1fc:
// 0xfffffff00805d1fc: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00805d200
_n51_wifi_core_code_fffffff00805d200:
// 0xfffffff00805d200: sub w8, w2, #2
sub w8, w2, #2
.globl _n51_wifi_core_code_fffffff00805d204
_n51_wifi_core_code_fffffff00805d204:
// 0xfffffff00805d204: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff00805d208
_n51_wifi_core_code_fffffff00805d208:
// 0xfffffff00805d208: b.hs #0xfffffff00805d228
b.hs _n51_wifi_core_code_fffffff00805d228
.globl _n51_wifi_core_code_fffffff00805d20c
_n51_wifi_core_code_fffffff00805d20c:
// 0xfffffff00805d20c: mov w8, w2
mov w8, w2
.globl _n51_wifi_core_code_fffffff00805d210
_n51_wifi_core_code_fffffff00805d210:
// 0xfffffff00805d210: adrp x9, #0xfffffff007259000
nop
.globl _n51_wifi_core_code_fffffff00805d214
_n51_wifi_core_code_fffffff00805d214:
// 0xfffffff00805d214: add x9, x9, #0x56c
adrp x9, L_n51_core_interface_string_fffffff00725956c@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00725956c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00805d218
_n51_wifi_core_code_fffffff00805d218:
// 0xfffffff00805d218: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00805d21c
_n51_wifi_core_code_fffffff00805d21c:
// 0xfffffff00805d21c: adrp x0, #0xfffffff007259000
nop
.globl _n51_wifi_core_code_fffffff00805d220
_n51_wifi_core_code_fffffff00805d220:
// 0xfffffff00805d220: add x0, x0, #0x50d
adrp x0, L_n51_core_interface_string_fffffff00725950d@PAGE
add x0, x0, L_n51_core_interface_string_fffffff00725950d@PAGEOFF
.globl _n51_wifi_core_code_fffffff00805d224
_n51_wifi_core_code_fffffff00805d224:
// 0xfffffff00805d224: b #0xfffffff00805d250
b _n51_wifi_core_code_fffffff00805d250
.globl _n51_wifi_core_code_fffffff00805d228
_n51_wifi_core_code_fffffff00805d228:
// 0xfffffff00805d228: cmp w2, #5
cmp w2, #5
.globl _n51_wifi_core_code_fffffff00805d22c
_n51_wifi_core_code_fffffff00805d22c:
// 0xfffffff00805d22c: b.ne #0xfffffff00805d238
b.ne _n51_wifi_core_code_fffffff00805d238
.globl _n51_wifi_core_code_fffffff00805d230
_n51_wifi_core_code_fffffff00805d230:
// 0xfffffff00805d230: bl #0xfffffff008062c38
bl _n51_wifi_core_code_fffffff008062c38
.globl _n51_wifi_core_code_fffffff00805d234
_n51_wifi_core_code_fffffff00805d234:
// 0xfffffff00805d234: b #0xfffffff00805d258
b _n51_wifi_core_code_fffffff00805d258
.globl _n51_wifi_core_code_fffffff00805d238
_n51_wifi_core_code_fffffff00805d238:
// 0xfffffff00805d238: mov w8, w2
mov w8, w2
.globl _n51_wifi_core_code_fffffff00805d23c
_n51_wifi_core_code_fffffff00805d23c:
// 0xfffffff00805d23c: adrp x9, #0xfffffff007259000
nop
.globl _n51_wifi_core_code_fffffff00805d240
_n51_wifi_core_code_fffffff00805d240:
// 0xfffffff00805d240: add x9, x9, #0x56c
adrp x9, L_n51_core_interface_string_fffffff00725956c@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00725956c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00805d244
_n51_wifi_core_code_fffffff00805d244:
// 0xfffffff00805d244: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00805d248
_n51_wifi_core_code_fffffff00805d248:
// 0xfffffff00805d248: adrp x0, #0xfffffff007259000
nop
.globl _n51_wifi_core_code_fffffff00805d24c
_n51_wifi_core_code_fffffff00805d24c:
// 0xfffffff00805d24c: add x0, x0, #0x578
adrp x0, L_n51_core_interface_string_fffffff007259578@PAGE
add x0, x0, L_n51_core_interface_string_fffffff007259578@PAGEOFF
.globl _n51_wifi_core_code_fffffff00805d250
_n51_wifi_core_code_fffffff00805d250:
// 0xfffffff00805d250: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff00805d254
_n51_wifi_core_code_fffffff00805d254:
// 0xfffffff00805d254: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff00805d258
_n51_wifi_core_code_fffffff00805d258:
// 0xfffffff00805d258: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00805d25c
_n51_wifi_core_code_fffffff00805d25c:
// 0xfffffff00805d25c: add sp, sp, #0x20
add sp, sp, #0x20
.globl _n51_wifi_core_code_fffffff00805d260
_n51_wifi_core_code_fffffff00805d260:
// 0xfffffff00805d260: ret 
ret 
.globl _n51_wifi_core_code_fffffff008062c38
_n51_wifi_core_code_fffffff008062c38:
// 0xfffffff008062c38: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff008062c3c
_n51_wifi_core_code_fffffff008062c3c:
// 0xfffffff008062c3c: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008062c40
_n51_wifi_core_code_fffffff008062c40:
// 0xfffffff008062c40: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008062c44
_n51_wifi_core_code_fffffff008062c44:
// 0xfffffff008062c44: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008062c48
_n51_wifi_core_code_fffffff008062c48:
// 0xfffffff008062c48: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff008062c4c
_n51_wifi_core_code_fffffff008062c4c:
// 0xfffffff008062c4c: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff008062c50
_n51_wifi_core_code_fffffff008062c50:
// 0xfffffff008062c50: mov x23, x2
mov x23, x2
.globl _n51_wifi_core_code_fffffff008062c54
_n51_wifi_core_code_fffffff008062c54:
// 0xfffffff008062c54: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008062c58
_n51_wifi_core_code_fffffff008062c58:
// 0xfffffff008062c58: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008062c5c
_n51_wifi_core_code_fffffff008062c5c:
// 0xfffffff008062c5c: mov w0, #0x2d8
mov w0, #N51_AppleBCMWLANIO80211APSTAInterface_BYTES
.globl _n51_wifi_core_code_fffffff008062c60
_n51_wifi_core_code_fffffff008062c60:
// 0xfffffff008062c60: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008062c64
_n51_wifi_core_code_fffffff008062c64:
// 0xfffffff008062c64: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008062c68
_n51_wifi_core_code_fffffff008062c68:
// 0xfffffff008062c68: adrp x24, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008062c6c
_n51_wifi_core_code_fffffff008062c6c:
// 0xfffffff008062c6c: add x24, x24, #0xc40
adrp x24, _n51_wifi_core_data_fffffff0088e4c40@GOTPAGE
ldr x24, [x24, _n51_wifi_core_data_fffffff0088e4c40@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008062c70
_n51_wifi_core_code_fffffff008062c70:
// 0xfffffff008062c70: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff008062c74
_n51_wifi_core_code_fffffff008062c74:
// 0xfffffff008062c74: bl #0xfffffff007fc4a6c
bl _n51_wifi_interface_parent_c2
.globl _n51_wifi_core_code_fffffff008062c78
_n51_wifi_core_code_fffffff008062c78:
// 0xfffffff008062c78: adrp x8, #0xfffffff007488000
nop
.globl _n51_wifi_core_code_fffffff008062c7c
_n51_wifi_core_code_fffffff008062c7c:
// 0xfffffff008062c7c: add x8, x8, #0x380
adrp x8, _n51_wifi_core_data_fffffff007488380@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff007488380@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008062c80
_n51_wifi_core_code_fffffff008062c80:
// 0xfffffff008062c80: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008062c84
_n51_wifi_core_code_fffffff008062c84:
// 0xfffffff008062c84: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008062c88
_n51_wifi_core_code_fffffff008062c88:
// 0xfffffff008062c88: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008062c8c
_n51_wifi_core_code_fffffff008062c8c:
// 0xfffffff008062c8c: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff008062c90
_n51_wifi_core_code_fffffff008062c90:
// 0xfffffff008062c90: cbz x19, #0xfffffff008062ccc
cbz x19, _n51_wifi_core_code_fffffff008062ccc
.globl _n51_wifi_core_code_fffffff008062c94
_n51_wifi_core_code_fffffff008062c94:
// 0xfffffff008062c94: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008062c98
_n51_wifi_core_code_fffffff008062c98:
// 0xfffffff008062c98: ldr x8, [x8, #0x898]
ldr x8, [x8, #2216]
.globl _n51_wifi_core_code_fffffff008062c9c
_n51_wifi_core_code_fffffff008062c9c:
// 0xfffffff008062c9c: mov x3, x23
mov x3, x23
.globl _n51_wifi_core_code_fffffff008062ca0
_n51_wifi_core_code_fffffff008062ca0:
// 0xfffffff008062ca0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008062ca4
_n51_wifi_core_code_fffffff008062ca4:
// 0xfffffff008062ca4: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008062ca8
_n51_wifi_core_code_fffffff008062ca8:
// 0xfffffff008062ca8: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff008062cac
_n51_wifi_core_code_fffffff008062cac:
// 0xfffffff008062cac: mov x4, x20
mov x4, x20
.globl _n51_wifi_core_code_fffffff008062cb0
_n51_wifi_core_code_fffffff008062cb0:
// 0xfffffff008062cb0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062cb4
_n51_wifi_core_code_fffffff008062cb4:
// 0xfffffff008062cb4: tbnz w0, #0, #0xfffffff008062ccc
tbnz w0, #0, _n51_wifi_core_code_fffffff008062ccc
.globl _n51_wifi_core_code_fffffff008062cb8
_n51_wifi_core_code_fffffff008062cb8:
// 0xfffffff008062cb8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008062cbc
_n51_wifi_core_code_fffffff008062cbc:
// 0xfffffff008062cbc: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008062cc0
_n51_wifi_core_code_fffffff008062cc0:
// 0xfffffff008062cc0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008062cc4
_n51_wifi_core_code_fffffff008062cc4:
// 0xfffffff008062cc4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008062cc8
_n51_wifi_core_code_fffffff008062cc8:
// 0xfffffff008062cc8: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff008062ccc
_n51_wifi_core_code_fffffff008062ccc:
// 0xfffffff008062ccc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008062cd0
_n51_wifi_core_code_fffffff008062cd0:
// 0xfffffff008062cd0: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008062cd4
_n51_wifi_core_code_fffffff008062cd4:
// 0xfffffff008062cd4: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008062cd8
_n51_wifi_core_code_fffffff008062cd8:
// 0xfffffff008062cd8: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008062cdc
_n51_wifi_core_code_fffffff008062cdc:
// 0xfffffff008062cdc: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff008062ce0
_n51_wifi_core_code_fffffff008062ce0:
// 0xfffffff008062ce0: ret 
ret 
.globl _n51_wifi_core_code_fffffff00806d118
_n51_wifi_core_code_fffffff00806d118:
// 0xfffffff00806d118: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff00806d11c
_n51_wifi_core_code_fffffff00806d11c:
// 0xfffffff00806d11c: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00806d120
_n51_wifi_core_code_fffffff00806d120:
// 0xfffffff00806d120: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00806d124
_n51_wifi_core_code_fffffff00806d124:
// 0xfffffff00806d124: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00806d128
_n51_wifi_core_code_fffffff00806d128:
// 0xfffffff00806d128: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00806d12c
_n51_wifi_core_code_fffffff00806d12c:
// 0xfffffff00806d12c: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00806d130
_n51_wifi_core_code_fffffff00806d130:
// 0xfffffff00806d130: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff00806d134
_n51_wifi_core_code_fffffff00806d134:
// 0xfffffff00806d134: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff00806d138
_n51_wifi_core_code_fffffff00806d138:
// 0xfffffff00806d138: mov w0, #0xa00
mov w0, #N51_AppleBCMWLANProximityInterface_BYTES
.globl _n51_wifi_core_code_fffffff00806d13c
_n51_wifi_core_code_fffffff00806d13c:
// 0xfffffff00806d13c: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff00806d140
_n51_wifi_core_code_fffffff00806d140:
// 0xfffffff00806d140: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00806d144
_n51_wifi_core_code_fffffff00806d144:
// 0xfffffff00806d144: adrp x23, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff00806d148
_n51_wifi_core_code_fffffff00806d148:
// 0xfffffff00806d148: add x23, x23, #0xce0
adrp x23, _n51_wifi_core_data_fffffff0088e4ce0@GOTPAGE
ldr x23, [x23, _n51_wifi_core_data_fffffff0088e4ce0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00806d14c
_n51_wifi_core_code_fffffff00806d14c:
// 0xfffffff00806d14c: mov x1, x23
mov x1, x23
.globl _n51_wifi_core_code_fffffff00806d150
_n51_wifi_core_code_fffffff00806d150:
// 0xfffffff00806d150: bl #0xfffffff007fc4a6c
bl _n51_wifi_interface_parent_c2
.globl _n51_wifi_core_code_fffffff00806d154
_n51_wifi_core_code_fffffff00806d154:
// 0xfffffff00806d154: adrp x8, #0xfffffff007488000
nop
.globl _n51_wifi_core_code_fffffff00806d158
_n51_wifi_core_code_fffffff00806d158:
// 0xfffffff00806d158: add x8, x8, #0xff8
adrp x8, _n51_wifi_core_data_fffffff007488ff8@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff007488ff8@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00806d15c
_n51_wifi_core_code_fffffff00806d15c:
// 0xfffffff00806d15c: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00806d160
_n51_wifi_core_code_fffffff00806d160:
// 0xfffffff00806d160: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff00806d164
_n51_wifi_core_code_fffffff00806d164:
// 0xfffffff00806d164: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00806d168
_n51_wifi_core_code_fffffff00806d168:
// 0xfffffff00806d168: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff00806d16c
_n51_wifi_core_code_fffffff00806d16c:
// 0xfffffff00806d16c: cbz x19, #0xfffffff00806d1a8
cbz x19, _n51_wifi_core_code_fffffff00806d1a8
.globl _n51_wifi_core_code_fffffff00806d170
_n51_wifi_core_code_fffffff00806d170:
// 0xfffffff00806d170: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00806d174
_n51_wifi_core_code_fffffff00806d174:
// 0xfffffff00806d174: ldr x8, [x8, #0x898]
ldr x8, [x8, #2216]
.globl _n51_wifi_core_code_fffffff00806d178
_n51_wifi_core_code_fffffff00806d178:
// 0xfffffff00806d178: mov w3, #4
mov w3, #4
.globl _n51_wifi_core_code_fffffff00806d17c
_n51_wifi_core_code_fffffff00806d17c:
// 0xfffffff00806d17c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806d180
_n51_wifi_core_code_fffffff00806d180:
// 0xfffffff00806d180: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00806d184
_n51_wifi_core_code_fffffff00806d184:
// 0xfffffff00806d184: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00806d188
_n51_wifi_core_code_fffffff00806d188:
// 0xfffffff00806d188: mov x4, x20
mov x4, x20
.globl _n51_wifi_core_code_fffffff00806d18c
_n51_wifi_core_code_fffffff00806d18c:
// 0xfffffff00806d18c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806d190
_n51_wifi_core_code_fffffff00806d190:
// 0xfffffff00806d190: tbnz w0, #0, #0xfffffff00806d1a8
tbnz w0, #0, _n51_wifi_core_code_fffffff00806d1a8
.globl _n51_wifi_core_code_fffffff00806d194
_n51_wifi_core_code_fffffff00806d194:
// 0xfffffff00806d194: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00806d198
_n51_wifi_core_code_fffffff00806d198:
// 0xfffffff00806d198: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff00806d19c
_n51_wifi_core_code_fffffff00806d19c:
// 0xfffffff00806d19c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806d1a0
_n51_wifi_core_code_fffffff00806d1a0:
// 0xfffffff00806d1a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806d1a4
_n51_wifi_core_code_fffffff00806d1a4:
// 0xfffffff00806d1a4: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff00806d1a8
_n51_wifi_core_code_fffffff00806d1a8:
// 0xfffffff00806d1a8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806d1ac
_n51_wifi_core_code_fffffff00806d1ac:
// 0xfffffff00806d1ac: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00806d1b0
_n51_wifi_core_code_fffffff00806d1b0:
// 0xfffffff00806d1b0: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00806d1b4
_n51_wifi_core_code_fffffff00806d1b4:
// 0xfffffff00806d1b4: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00806d1b8
_n51_wifi_core_code_fffffff00806d1b8:
// 0xfffffff00806d1b8: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff00806d1bc
_n51_wifi_core_code_fffffff00806d1bc:
// 0xfffffff00806d1bc: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fcc330
_n51_wifi_core_code_fffffff007fcc330:
// 0xfffffff007fcc330: add x0, x0, #0xd0
add x0, x0, #N51_WLAN_VIRTUAL_NAME
.globl _n51_wifi_core_code_fffffff007fcc334
_n51_wifi_core_code_fffffff007fcc334:
// 0xfffffff007fcc334: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffa048
_n51_wifi_core_code_fffffff007ffa048:
// 0xfffffff007ffa048: sub sp, sp, #0x70
sub sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ffa04c
_n51_wifi_core_code_fffffff007ffa04c:
// 0xfffffff007ffa04c: stp x24, x23, [sp, #0x30]
stp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffa050
_n51_wifi_core_code_fffffff007ffa050:
// 0xfffffff007ffa050: stp x22, x21, [sp, #0x40]
stp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffa054
_n51_wifi_core_code_fffffff007ffa054:
// 0xfffffff007ffa054: stp x20, x19, [sp, #0x50]
stp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffa058
_n51_wifi_core_code_fffffff007ffa058:
// 0xfffffff007ffa058: stp x29, x30, [sp, #0x60]
stp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffa05c
_n51_wifi_core_code_fffffff007ffa05c:
// 0xfffffff007ffa05c: add x29, sp, #0x60
add x29, sp, #0x60
.globl _n51_wifi_core_code_fffffff007ffa060
_n51_wifi_core_code_fffffff007ffa060:
// 0xfffffff007ffa060: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff007ffa064
_n51_wifi_core_code_fffffff007ffa064:
// 0xfffffff007ffa064: mov x21, x3
mov x21, x3
.globl _n51_wifi_core_code_fffffff007ffa068
_n51_wifi_core_code_fffffff007ffa068:
// 0xfffffff007ffa068: mov x23, x2
mov x23, x2
.globl _n51_wifi_core_code_fffffff007ffa06c
_n51_wifi_core_code_fffffff007ffa06c:
// 0xfffffff007ffa06c: mov x24, x1
mov x24, x1
.globl _n51_wifi_core_code_fffffff007ffa070
_n51_wifi_core_code_fffffff007ffa070:
// 0xfffffff007ffa070: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ffa074
_n51_wifi_core_code_fffffff007ffa074:
// 0xfffffff007ffa074: mov x1, x2
mov x1, x2
.globl _n51_wifi_core_code_fffffff007ffa078
_n51_wifi_core_code_fffffff007ffa078:
// 0xfffffff007ffa078: bl #0xfffffff008018fe4
bl _n51_wifi_core_code_fffffff008018fe4
.globl _n51_wifi_core_code_fffffff007ffa07c
_n51_wifi_core_code_fffffff007ffa07c:
// 0xfffffff007ffa07c: cbz w0, #0xfffffff007ffa0b4
cbz w0, _n51_wifi_core_code_fffffff007ffa0b4
.globl _n51_wifi_core_code_fffffff007ffa080
_n51_wifi_core_code_fffffff007ffa080:
// 0xfffffff007ffa080: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007ffa084
_n51_wifi_core_code_fffffff007ffa084:
// 0xfffffff007ffa084: ldr x19, [x20, #0x1db0]
ldr x19, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ffa088
_n51_wifi_core_code_fffffff007ffa088:
// 0xfffffff007ffa088: ldr x8, [x19, #0x138]
ldr x8, [x19, #0x138]
.globl _n51_wifi_core_code_fffffff007ffa08c
_n51_wifi_core_code_fffffff007ffa08c:
// 0xfffffff007ffa08c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffa090
_n51_wifi_core_code_fffffff007ffa090:
// 0xfffffff007ffa090: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff007ffa094
_n51_wifi_core_code_fffffff007ffa094:
// 0xfffffff007ffa094: b.ge #0xfffffff007ffa7bc
b.ge _n51_wifi_core_code_fffffff007ffa7bc
.globl _n51_wifi_core_code_fffffff007ffa098
_n51_wifi_core_code_fffffff007ffa098:
// 0xfffffff007ffa098: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ffa09c
_n51_wifi_core_code_fffffff007ffa09c:
// 0xfffffff007ffa09c: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffa0a0
_n51_wifi_core_code_fffffff007ffa0a0:
// 0xfffffff007ffa0a0: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffa0a4
_n51_wifi_core_code_fffffff007ffa0a4:
// 0xfffffff007ffa0a4: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffa0a8
_n51_wifi_core_code_fffffff007ffa0a8:
// 0xfffffff007ffa0a8: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffa0ac
_n51_wifi_core_code_fffffff007ffa0ac:
// 0xfffffff007ffa0ac: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ffa0b0
_n51_wifi_core_code_fffffff007ffa0b0:
// 0xfffffff007ffa0b0: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffa0b4
_n51_wifi_core_code_fffffff007ffa0b4:
// 0xfffffff007ffa0b4: mov w8, #0x69c8
mov w8, #0x69c8
.globl _n51_wifi_core_code_fffffff007ffa0b8
_n51_wifi_core_code_fffffff007ffa0b8:
// 0xfffffff007ffa0b8: movk w8, #0x8028, lsl #16
movk w8, #0x8028, lsl #16
.globl _n51_wifi_core_code_fffffff007ffa0bc
_n51_wifi_core_code_fffffff007ffa0bc:
// 0xfffffff007ffa0bc: cmp w24, w8
cmp w24, w8
.globl _n51_wifi_core_code_fffffff007ffa0c0
_n51_wifi_core_code_fffffff007ffa0c0:
// 0xfffffff007ffa0c0: b.eq #0xfffffff007ffa10c
b.eq _n51_wifi_core_code_fffffff007ffa10c
.globl _n51_wifi_core_code_fffffff007ffa0c4
_n51_wifi_core_code_fffffff007ffa0c4:
// 0xfffffff007ffa0c4: mov w8, #0x69c9
mov w8, #0x69c9
.globl _n51_wifi_core_code_fffffff007ffa0c8
_n51_wifi_core_code_fffffff007ffa0c8:
// 0xfffffff007ffa0c8: movk w8, #0xc028, lsl #16
movk w8, #0xc028, lsl #16
.globl _n51_wifi_core_code_fffffff007ffa0cc
_n51_wifi_core_code_fffffff007ffa0cc:
// 0xfffffff007ffa0cc: cmp w24, w8
cmp w24, w8
.globl _n51_wifi_core_code_fffffff007ffa0d0
_n51_wifi_core_code_fffffff007ffa0d0:
// 0xfffffff007ffa0d0: b.ne #0xfffffff007ffa740
b.ne _n51_wifi_core_code_fffffff007ffa740
.globl _n51_wifi_core_code_fffffff007ffa0d4
_n51_wifi_core_code_fffffff007ffa0d4:
// 0xfffffff007ffa0d4: mov w22, #0x66
mov w22, #0x66
.globl _n51_wifi_core_code_fffffff007ffa0d8
_n51_wifi_core_code_fffffff007ffa0d8:
// 0xfffffff007ffa0d8: cmp w23, #0x41
cmp w23, #0x41
.globl _n51_wifi_core_code_fffffff007ffa0dc
_n51_wifi_core_code_fffffff007ffa0dc:
// 0xfffffff007ffa0dc: b.gt #0xfffffff007ffa180
b.gt _n51_wifi_core_code_fffffff007ffa180
.globl _n51_wifi_core_code_fffffff007ffa0e0
_n51_wifi_core_code_fffffff007ffa0e0:
// 0xfffffff007ffa0e0: sub w8, w23, #1
sub w8, w23, #1
.globl _n51_wifi_core_code_fffffff007ffa0e4
_n51_wifi_core_code_fffffff007ffa0e4:
// 0xfffffff007ffa0e4: cmp w8, #0x32
cmp w8, #0x32
.globl _n51_wifi_core_code_fffffff007ffa0e8
_n51_wifi_core_code_fffffff007ffa0e8:
// 0xfffffff007ffa0e8: b.hi #0xfffffff007ffa098
b.hi _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa0ec
_n51_wifi_core_code_fffffff007ffa0ec:
// 0xfffffff007ffa0ec: adr x9, #0xfffffff007ffa940
adrp x9, _n51_wifi_core_code_fffffff007ffa940@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffa940@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa0f0
_n51_wifi_core_code_fffffff007ffa0f0:
// 0xfffffff007ffa0f0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffa0f4
_n51_wifi_core_code_fffffff007ffa0f4:
// 0xfffffff007ffa0f4: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffa0f8
_n51_wifi_core_code_fffffff007ffa0f8:
// 0xfffffff007ffa0f8: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffa0fc
_n51_wifi_core_code_fffffff007ffa0fc:
// 0xfffffff007ffa0fc: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffa100
_n51_wifi_core_code_fffffff007ffa100:
// 0xfffffff007ffa100: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa104
_n51_wifi_core_code_fffffff007ffa104:
// 0xfffffff007ffa104: ldr x3, [x8, #0x928]
ldr x3, [x8, #2424]
.globl _n51_wifi_core_code_fffffff007ffa108
_n51_wifi_core_code_fffffff007ffa108:
// 0xfffffff007ffa108: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa10c
_n51_wifi_core_code_fffffff007ffa10c:
// 0xfffffff007ffa10c: mov w22, #0x66
mov w22, #0x66
.globl _n51_wifi_core_code_fffffff007ffa110
_n51_wifi_core_code_fffffff007ffa110:
// 0xfffffff007ffa110: cmp w23, #0x32
cmp w23, #0x32
.globl _n51_wifi_core_code_fffffff007ffa114
_n51_wifi_core_code_fffffff007ffa114:
// 0xfffffff007ffa114: b.gt #0xfffffff007ffa144
b.gt _n51_wifi_core_code_fffffff007ffa144
.globl _n51_wifi_core_code_fffffff007ffa118
_n51_wifi_core_code_fffffff007ffa118:
// 0xfffffff007ffa118: sub w8, w23, #1
sub w8, w23, #1
.globl _n51_wifi_core_code_fffffff007ffa11c
_n51_wifi_core_code_fffffff007ffa11c:
// 0xfffffff007ffa11c: cmp w8, #0x1c
cmp w8, #0x1c
.globl _n51_wifi_core_code_fffffff007ffa120
_n51_wifi_core_code_fffffff007ffa120:
// 0xfffffff007ffa120: b.hi #0xfffffff007ffa2d0
b.hi _n51_wifi_core_code_fffffff007ffa2d0
.globl _n51_wifi_core_code_fffffff007ffa124
_n51_wifi_core_code_fffffff007ffa124:
// 0xfffffff007ffa124: adr x9, #0xfffffff007ffa8a4
adrp x9, _n51_wifi_core_code_fffffff007ffa8a4@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffa8a4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa128
_n51_wifi_core_code_fffffff007ffa128:
// 0xfffffff007ffa128: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffa12c
_n51_wifi_core_code_fffffff007ffa12c:
// 0xfffffff007ffa12c: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffa130
_n51_wifi_core_code_fffffff007ffa130:
// 0xfffffff007ffa130: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffa134
_n51_wifi_core_code_fffffff007ffa134:
// 0xfffffff007ffa134: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffa138
_n51_wifi_core_code_fffffff007ffa138:
// 0xfffffff007ffa138: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa13c
_n51_wifi_core_code_fffffff007ffa13c:
// 0xfffffff007ffa13c: ldr x3, [x8, #0xac8]
ldr x3, [x8, #2840]
.globl _n51_wifi_core_code_fffffff007ffa140
_n51_wifi_core_code_fffffff007ffa140:
// 0xfffffff007ffa140: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa144
_n51_wifi_core_code_fffffff007ffa144:
// 0xfffffff007ffa144: cmp w23, #0x99
cmp w23, #0x99
.globl _n51_wifi_core_code_fffffff007ffa148
_n51_wifi_core_code_fffffff007ffa148:
// 0xfffffff007ffa148: b.gt #0xfffffff007ffa1bc
b.gt _n51_wifi_core_code_fffffff007ffa1bc
.globl _n51_wifi_core_code_fffffff007ffa14c
_n51_wifi_core_code_fffffff007ffa14c:
// 0xfffffff007ffa14c: cmp w23, #0x54
cmp w23, #0x54
.globl _n51_wifi_core_code_fffffff007ffa150
_n51_wifi_core_code_fffffff007ffa150:
// 0xfffffff007ffa150: b.le #0xfffffff007ffa288
b.le _n51_wifi_core_code_fffffff007ffa288
.globl _n51_wifi_core_code_fffffff007ffa154
_n51_wifi_core_code_fffffff007ffa154:
// 0xfffffff007ffa154: sub w8, w23, #0x55
sub w8, w23, #0x55
.globl _n51_wifi_core_code_fffffff007ffa158
_n51_wifi_core_code_fffffff007ffa158:
// 0xfffffff007ffa158: cmp w8, #9
cmp w8, #9
.globl _n51_wifi_core_code_fffffff007ffa15c
_n51_wifi_core_code_fffffff007ffa15c:
// 0xfffffff007ffa15c: b.hi #0xfffffff007ffa3c4
b.hi _n51_wifi_core_code_fffffff007ffa3c4
.globl _n51_wifi_core_code_fffffff007ffa160
_n51_wifi_core_code_fffffff007ffa160:
// 0xfffffff007ffa160: adr x9, #0xfffffff007ffa918
adrp x9, _n51_wifi_core_code_fffffff007ffa918@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffa918@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa164
_n51_wifi_core_code_fffffff007ffa164:
// 0xfffffff007ffa164: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffa168
_n51_wifi_core_code_fffffff007ffa168:
// 0xfffffff007ffa168: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffa16c
_n51_wifi_core_code_fffffff007ffa16c:
// 0xfffffff007ffa16c: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffa170
_n51_wifi_core_code_fffffff007ffa170:
// 0xfffffff007ffa170: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffa174
_n51_wifi_core_code_fffffff007ffa174:
// 0xfffffff007ffa174: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa178
_n51_wifi_core_code_fffffff007ffa178:
// 0xfffffff007ffa178: ldr x3, [x8, #0xb30]
ldr x3, [x8, #2944]
.globl _n51_wifi_core_code_fffffff007ffa17c
_n51_wifi_core_code_fffffff007ffa17c:
// 0xfffffff007ffa17c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa180
_n51_wifi_core_code_fffffff007ffa180:
// 0xfffffff007ffa180: cmp w23, #0xa4
cmp w23, #0xa4
.globl _n51_wifi_core_code_fffffff007ffa184
_n51_wifi_core_code_fffffff007ffa184:
// 0xfffffff007ffa184: b.le #0xfffffff007ffa204
b.le _n51_wifi_core_code_fffffff007ffa204
.globl _n51_wifi_core_code_fffffff007ffa188
_n51_wifi_core_code_fffffff007ffa188:
// 0xfffffff007ffa188: cmp w23, #0xd6
cmp w23, #0xd6
.globl _n51_wifi_core_code_fffffff007ffa18c
_n51_wifi_core_code_fffffff007ffa18c:
// 0xfffffff007ffa18c: b.gt #0xfffffff007ffa25c
b.gt _n51_wifi_core_code_fffffff007ffa25c
.globl _n51_wifi_core_code_fffffff007ffa190
_n51_wifi_core_code_fffffff007ffa190:
// 0xfffffff007ffa190: cmp w23, #0xb4
cmp w23, #0xb4
.globl _n51_wifi_core_code_fffffff007ffa194
_n51_wifi_core_code_fffffff007ffa194:
// 0xfffffff007ffa194: b.le #0xfffffff007ffa324
b.le _n51_wifi_core_code_fffffff007ffa324
.globl _n51_wifi_core_code_fffffff007ffa198
_n51_wifi_core_code_fffffff007ffa198:
// 0xfffffff007ffa198: cmp w23, #0xb5
cmp w23, #0xb5
.globl _n51_wifi_core_code_fffffff007ffa19c
_n51_wifi_core_code_fffffff007ffa19c:
// 0xfffffff007ffa19c: b.eq #0xfffffff007ffa66c
b.eq _n51_wifi_core_code_fffffff007ffa66c
.globl _n51_wifi_core_code_fffffff007ffa1a0
_n51_wifi_core_code_fffffff007ffa1a0:
// 0xfffffff007ffa1a0: cmp w23, #0xc8
cmp w23, #0xc8
.globl _n51_wifi_core_code_fffffff007ffa1a4
_n51_wifi_core_code_fffffff007ffa1a4:
// 0xfffffff007ffa1a4: b.eq #0xfffffff007ffa678
b.eq _n51_wifi_core_code_fffffff007ffa678
.globl _n51_wifi_core_code_fffffff007ffa1a8
_n51_wifi_core_code_fffffff007ffa1a8:
// 0xfffffff007ffa1a8: cmp w23, #0xd6
cmp w23, #0xd6
.globl _n51_wifi_core_code_fffffff007ffa1ac
_n51_wifi_core_code_fffffff007ffa1ac:
// 0xfffffff007ffa1ac: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa1b0
_n51_wifi_core_code_fffffff007ffa1b0:
// 0xfffffff007ffa1b0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa1b4
_n51_wifi_core_code_fffffff007ffa1b4:
// 0xfffffff007ffa1b4: ldr x2, [x8, #0xa48]
ldr x2, [x8, #2712]
.globl _n51_wifi_core_code_fffffff007ffa1b8
_n51_wifi_core_code_fffffff007ffa1b8:
// 0xfffffff007ffa1b8: b #0xfffffff007ffa6c8
b _n51_wifi_core_code_fffffff007ffa6c8
.globl _n51_wifi_core_code_fffffff007ffa1bc
_n51_wifi_core_code_fffffff007ffa1bc:
// 0xfffffff007ffa1bc: cmp w23, #0xc6
cmp w23, #0xc6
.globl _n51_wifi_core_code_fffffff007ffa1c0
_n51_wifi_core_code_fffffff007ffa1c0:
// 0xfffffff007ffa1c0: b.gt #0xfffffff007ffa238
b.gt _n51_wifi_core_code_fffffff007ffa238
.globl _n51_wifi_core_code_fffffff007ffa1c4
_n51_wifi_core_code_fffffff007ffa1c4:
// 0xfffffff007ffa1c4: cmp w23, #0xc4
cmp w23, #0xc4
.globl _n51_wifi_core_code_fffffff007ffa1c8
_n51_wifi_core_code_fffffff007ffa1c8:
// 0xfffffff007ffa1c8: b.gt #0xfffffff007ffa2ec
b.gt _n51_wifi_core_code_fffffff007ffa2ec
.globl _n51_wifi_core_code_fffffff007ffa1cc
_n51_wifi_core_code_fffffff007ffa1cc:
// 0xfffffff007ffa1cc: cmp w23, #0x9a
cmp w23, #0x9a
.globl _n51_wifi_core_code_fffffff007ffa1d0
_n51_wifi_core_code_fffffff007ffa1d0:
// 0xfffffff007ffa1d0: b.eq #0xfffffff007ffa4f8
b.eq _n51_wifi_core_code_fffffff007ffa4f8
.globl _n51_wifi_core_code_fffffff007ffa1d4
_n51_wifi_core_code_fffffff007ffa1d4:
// 0xfffffff007ffa1d4: cmp w23, #0x9d
cmp w23, #0x9d
.globl _n51_wifi_core_code_fffffff007ffa1d8
_n51_wifi_core_code_fffffff007ffa1d8:
// 0xfffffff007ffa1d8: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa1dc
_n51_wifi_core_code_fffffff007ffa1dc:
// 0xfffffff007ffa1dc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffa1e0
_n51_wifi_core_code_fffffff007ffa1e0:
// 0xfffffff007ffa1e0: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ffa1e4
_n51_wifi_core_code_fffffff007ffa1e4:
// 0xfffffff007ffa1e4: bl #0xfffffff00800251c
bl _n51_wifi_core_debug13
.globl _n51_wifi_core_code_fffffff007ffa1e8
_n51_wifi_core_code_fffffff007ffa1e8:
// 0xfffffff007ffa1e8: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007ffa1ec
_n51_wifi_core_code_fffffff007ffa1ec:
// 0xfffffff007ffa1ec: cbz x21, #0xfffffff007ffa098
cbz x21, _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa1f0
_n51_wifi_core_code_fffffff007ffa1f0:
// 0xfffffff007ffa1f0: cmp w22, #0x13
cmp w22, #0x13
.globl _n51_wifi_core_code_fffffff007ffa1f4
_n51_wifi_core_code_fffffff007ffa1f4:
// 0xfffffff007ffa1f4: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa1f8
_n51_wifi_core_code_fffffff007ffa1f8:
// 0xfffffff007ffa1f8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffa1fc
_n51_wifi_core_code_fffffff007ffa1fc:
// 0xfffffff007ffa1fc: ldr x2, [x8, #0x708]
ldr x2, [x8, #1808]
.globl _n51_wifi_core_code_fffffff007ffa200
_n51_wifi_core_code_fffffff007ffa200:
// 0xfffffff007ffa200: b #0xfffffff007ffa4d8
b _n51_wifi_core_code_fffffff007ffa4d8
.globl _n51_wifi_core_code_fffffff007ffa204
_n51_wifi_core_code_fffffff007ffa204:
// 0xfffffff007ffa204: cmp w23, #0x66
cmp w23, #0x66
.globl _n51_wifi_core_code_fffffff007ffa208
_n51_wifi_core_code_fffffff007ffa208:
// 0xfffffff007ffa208: b.le #0xfffffff007ffa2ac
b.le _n51_wifi_core_code_fffffff007ffa2ac
.globl _n51_wifi_core_code_fffffff007ffa20c
_n51_wifi_core_code_fffffff007ffa20c:
// 0xfffffff007ffa20c: cmp w23, #0x72
cmp w23, #0x72
.globl _n51_wifi_core_code_fffffff007ffa210
_n51_wifi_core_code_fffffff007ffa210:
// 0xfffffff007ffa210: b.le #0xfffffff007ffa35c
b.le _n51_wifi_core_code_fffffff007ffa35c
.globl _n51_wifi_core_code_fffffff007ffa214
_n51_wifi_core_code_fffffff007ffa214:
// 0xfffffff007ffa214: cmp w23, #0x73
cmp w23, #0x73
.globl _n51_wifi_core_code_fffffff007ffa218
_n51_wifi_core_code_fffffff007ffa218:
// 0xfffffff007ffa218: b.eq #0xfffffff007ffa684
b.eq _n51_wifi_core_code_fffffff007ffa684
.globl _n51_wifi_core_code_fffffff007ffa21c
_n51_wifi_core_code_fffffff007ffa21c:
// 0xfffffff007ffa21c: cmp w23, #0x9a
cmp w23, #0x9a
.globl _n51_wifi_core_code_fffffff007ffa220
_n51_wifi_core_code_fffffff007ffa220:
// 0xfffffff007ffa220: b.eq #0xfffffff007ffa690
b.eq _n51_wifi_core_code_fffffff007ffa690
.globl _n51_wifi_core_code_fffffff007ffa224
_n51_wifi_core_code_fffffff007ffa224:
// 0xfffffff007ffa224: cmp w23, #0x9c
cmp w23, #0x9c
.globl _n51_wifi_core_code_fffffff007ffa228
_n51_wifi_core_code_fffffff007ffa228:
// 0xfffffff007ffa228: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa22c
_n51_wifi_core_code_fffffff007ffa22c:
// 0xfffffff007ffa22c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa230
_n51_wifi_core_code_fffffff007ffa230:
// 0xfffffff007ffa230: ldr x3, [x8, #0xa30]
ldr x3, [x8, #2688]
.globl _n51_wifi_core_code_fffffff007ffa234
_n51_wifi_core_code_fffffff007ffa234:
// 0xfffffff007ffa234: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa238
_n51_wifi_core_code_fffffff007ffa238:
// 0xfffffff007ffa238: cmp w23, #0xe3
cmp w23, #0xe3
.globl _n51_wifi_core_code_fffffff007ffa23c
_n51_wifi_core_code_fffffff007ffa23c:
// 0xfffffff007ffa23c: b.gt #0xfffffff007ffa308
b.gt _n51_wifi_core_code_fffffff007ffa308
.globl _n51_wifi_core_code_fffffff007ffa240
_n51_wifi_core_code_fffffff007ffa240:
// 0xfffffff007ffa240: cmp w23, #0xc7
cmp w23, #0xc7
.globl _n51_wifi_core_code_fffffff007ffa244
_n51_wifi_core_code_fffffff007ffa244:
// 0xfffffff007ffa244: b.eq #0xfffffff007ffa504
b.eq _n51_wifi_core_code_fffffff007ffa504
.globl _n51_wifi_core_code_fffffff007ffa248
_n51_wifi_core_code_fffffff007ffa248:
// 0xfffffff007ffa248: cmp w23, #0xd6
cmp w23, #0xd6
.globl _n51_wifi_core_code_fffffff007ffa24c
_n51_wifi_core_code_fffffff007ffa24c:
// 0xfffffff007ffa24c: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa250
_n51_wifi_core_code_fffffff007ffa250:
// 0xfffffff007ffa250: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa254
_n51_wifi_core_code_fffffff007ffa254:
// 0xfffffff007ffa254: ldr x2, [x8, #0xa50]
ldr x2, [x8, #2720]
.globl _n51_wifi_core_code_fffffff007ffa258
_n51_wifi_core_code_fffffff007ffa258:
// 0xfffffff007ffa258: b #0xfffffff007ffa6c8
b _n51_wifi_core_code_fffffff007ffa6c8
.globl _n51_wifi_core_code_fffffff007ffa25c
_n51_wifi_core_code_fffffff007ffa25c:
// 0xfffffff007ffa25c: cmp w23, #0xe3
cmp w23, #0xe3
.globl _n51_wifi_core_code_fffffff007ffa260
_n51_wifi_core_code_fffffff007ffa260:
// 0xfffffff007ffa260: b.le #0xfffffff007ffa378
b.le _n51_wifi_core_code_fffffff007ffa378
.globl _n51_wifi_core_code_fffffff007ffa264
_n51_wifi_core_code_fffffff007ffa264:
// 0xfffffff007ffa264: cmp w23, #0xe4
cmp w23, #0xe4
.globl _n51_wifi_core_code_fffffff007ffa268
_n51_wifi_core_code_fffffff007ffa268:
// 0xfffffff007ffa268: b.eq #0xfffffff007ffa69c
b.eq _n51_wifi_core_code_fffffff007ffa69c
.globl _n51_wifi_core_code_fffffff007ffa26c
_n51_wifi_core_code_fffffff007ffa26c:
// 0xfffffff007ffa26c: cmp w23, #0xe6
cmp w23, #0xe6
.globl _n51_wifi_core_code_fffffff007ffa270
_n51_wifi_core_code_fffffff007ffa270:
// 0xfffffff007ffa270: b.eq #0xfffffff007ffa6a8
b.eq _n51_wifi_core_code_fffffff007ffa6a8
.globl _n51_wifi_core_code_fffffff007ffa274
_n51_wifi_core_code_fffffff007ffa274:
// 0xfffffff007ffa274: cmp w23, #0xfe
cmp w23, #0xfe
.globl _n51_wifi_core_code_fffffff007ffa278
_n51_wifi_core_code_fffffff007ffa278:
// 0xfffffff007ffa278: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa27c
_n51_wifi_core_code_fffffff007ffa27c:
// 0xfffffff007ffa27c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa280
_n51_wifi_core_code_fffffff007ffa280:
// 0xfffffff007ffa280: ldr x3, [x8, #0xa08]
ldr x3, [x8, #2648]
.globl _n51_wifi_core_code_fffffff007ffa284
_n51_wifi_core_code_fffffff007ffa284:
// 0xfffffff007ffa284: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa288
_n51_wifi_core_code_fffffff007ffa288:
// 0xfffffff007ffa288: cmp w23, #0x33
cmp w23, #0x33
.globl _n51_wifi_core_code_fffffff007ffa28c
_n51_wifi_core_code_fffffff007ffa28c:
// 0xfffffff007ffa28c: b.eq #0xfffffff007ffa510
b.eq _n51_wifi_core_code_fffffff007ffa510
.globl _n51_wifi_core_code_fffffff007ffa290
_n51_wifi_core_code_fffffff007ffa290:
// 0xfffffff007ffa290: cmp w23, #0x46
cmp w23, #0x46
.globl _n51_wifi_core_code_fffffff007ffa294
_n51_wifi_core_code_fffffff007ffa294:
// 0xfffffff007ffa294: b.eq #0xfffffff007ffa51c
b.eq _n51_wifi_core_code_fffffff007ffa51c
.globl _n51_wifi_core_code_fffffff007ffa298
_n51_wifi_core_code_fffffff007ffa298:
// 0xfffffff007ffa298: cmp w23, #0x48
cmp w23, #0x48
.globl _n51_wifi_core_code_fffffff007ffa29c
_n51_wifi_core_code_fffffff007ffa29c:
// 0xfffffff007ffa29c: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa2a0
_n51_wifi_core_code_fffffff007ffa2a0:
// 0xfffffff007ffa2a0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa2a4
_n51_wifi_core_code_fffffff007ffa2a4:
// 0xfffffff007ffa2a4: ldr x3, [x8, #0xb08]
ldr x3, [x8, #2904]
.globl _n51_wifi_core_code_fffffff007ffa2a8
_n51_wifi_core_code_fffffff007ffa2a8:
// 0xfffffff007ffa2a8: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa2ac
_n51_wifi_core_code_fffffff007ffa2ac:
// 0xfffffff007ffa2ac: cmp w23, #0x47
cmp w23, #0x47
.globl _n51_wifi_core_code_fffffff007ffa2b0
_n51_wifi_core_code_fffffff007ffa2b0:
// 0xfffffff007ffa2b0: b.gt #0xfffffff007ffa3a8
b.gt _n51_wifi_core_code_fffffff007ffa3a8
.globl _n51_wifi_core_code_fffffff007ffa2b4
_n51_wifi_core_code_fffffff007ffa2b4:
// 0xfffffff007ffa2b4: cmp w23, #0x42
cmp w23, #0x42
.globl _n51_wifi_core_code_fffffff007ffa2b8
_n51_wifi_core_code_fffffff007ffa2b8:
// 0xfffffff007ffa2b8: b.eq #0xfffffff007ffa6b4
b.eq _n51_wifi_core_code_fffffff007ffa6b4
.globl _n51_wifi_core_code_fffffff007ffa2bc
_n51_wifi_core_code_fffffff007ffa2bc:
// 0xfffffff007ffa2bc: cmp w23, #0x46
cmp w23, #0x46
.globl _n51_wifi_core_code_fffffff007ffa2c0
_n51_wifi_core_code_fffffff007ffa2c0:
// 0xfffffff007ffa2c0: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa2c4
_n51_wifi_core_code_fffffff007ffa2c4:
// 0xfffffff007ffa2c4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa2c8
_n51_wifi_core_code_fffffff007ffa2c8:
// 0xfffffff007ffa2c8: ldr x3, [x8, #0xa18]
ldr x3, [x8, #2664]
.globl _n51_wifi_core_code_fffffff007ffa2cc
_n51_wifi_core_code_fffffff007ffa2cc:
// 0xfffffff007ffa2cc: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa2d0
_n51_wifi_core_code_fffffff007ffa2d0:
// 0xfffffff007ffa2d0: cmp w23, #0x2e
cmp w23, #0x2e
.globl _n51_wifi_core_code_fffffff007ffa2d4
_n51_wifi_core_code_fffffff007ffa2d4:
// 0xfffffff007ffa2d4: b.eq #0xfffffff007ffa540
b.eq _n51_wifi_core_code_fffffff007ffa540
.globl _n51_wifi_core_code_fffffff007ffa2d8
_n51_wifi_core_code_fffffff007ffa2d8:
// 0xfffffff007ffa2d8: cmp w23, #0x2f
cmp w23, #0x2f
.globl _n51_wifi_core_code_fffffff007ffa2dc
_n51_wifi_core_code_fffffff007ffa2dc:
// 0xfffffff007ffa2dc: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa2e0
_n51_wifi_core_code_fffffff007ffa2e0:
// 0xfffffff007ffa2e0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa2e4
_n51_wifi_core_code_fffffff007ffa2e4:
// 0xfffffff007ffa2e4: ldr x3, [x8, #0xa88]
ldr x3, [x8, #2776]
.globl _n51_wifi_core_code_fffffff007ffa2e8
_n51_wifi_core_code_fffffff007ffa2e8:
// 0xfffffff007ffa2e8: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa2ec
_n51_wifi_core_code_fffffff007ffa2ec:
// 0xfffffff007ffa2ec: cmp w23, #0xc5
cmp w23, #0xc5
.globl _n51_wifi_core_code_fffffff007ffa2f0
_n51_wifi_core_code_fffffff007ffa2f0:
// 0xfffffff007ffa2f0: b.eq #0xfffffff007ffa528
b.eq _n51_wifi_core_code_fffffff007ffa528
.globl _n51_wifi_core_code_fffffff007ffa2f4
_n51_wifi_core_code_fffffff007ffa2f4:
// 0xfffffff007ffa2f4: cmp w23, #0xc6
cmp w23, #0xc6
.globl _n51_wifi_core_code_fffffff007ffa2f8
_n51_wifi_core_code_fffffff007ffa2f8:
// 0xfffffff007ffa2f8: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa2fc
_n51_wifi_core_code_fffffff007ffa2fc:
// 0xfffffff007ffa2fc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa300
_n51_wifi_core_code_fffffff007ffa300:
// 0xfffffff007ffa300: ldr x3, [x8, #0xb48]
ldr x3, [x8, #2968]
.globl _n51_wifi_core_code_fffffff007ffa304
_n51_wifi_core_code_fffffff007ffa304:
// 0xfffffff007ffa304: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa308
_n51_wifi_core_code_fffffff007ffa308:
// 0xfffffff007ffa308: cmp w23, #0xe4
cmp w23, #0xe4
.globl _n51_wifi_core_code_fffffff007ffa30c
_n51_wifi_core_code_fffffff007ffa30c:
// 0xfffffff007ffa30c: b.eq #0xfffffff007ffa534
b.eq _n51_wifi_core_code_fffffff007ffa534
.globl _n51_wifi_core_code_fffffff007ffa310
_n51_wifi_core_code_fffffff007ffa310:
// 0xfffffff007ffa310: cmp w23, #0xe6
cmp w23, #0xe6
.globl _n51_wifi_core_code_fffffff007ffa314
_n51_wifi_core_code_fffffff007ffa314:
// 0xfffffff007ffa314: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa318
_n51_wifi_core_code_fffffff007ffa318:
// 0xfffffff007ffa318: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa31c
_n51_wifi_core_code_fffffff007ffa31c:
// 0xfffffff007ffa31c: ldr x3, [x8, #0xae8]
ldr x3, [x8, #2872]
.globl _n51_wifi_core_code_fffffff007ffa320
_n51_wifi_core_code_fffffff007ffa320:
// 0xfffffff007ffa320: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa324
_n51_wifi_core_code_fffffff007ffa324:
// 0xfffffff007ffa324: cmp w23, #0xa5
cmp w23, #0xa5
.globl _n51_wifi_core_code_fffffff007ffa328
_n51_wifi_core_code_fffffff007ffa328:
// 0xfffffff007ffa328: b.eq #0xfffffff007ffa6c0
b.eq _n51_wifi_core_code_fffffff007ffa6c0
.globl _n51_wifi_core_code_fffffff007ffa32c
_n51_wifi_core_code_fffffff007ffa32c:
// 0xfffffff007ffa32c: cmp w23, #0xa6
cmp w23, #0xa6
.globl _n51_wifi_core_code_fffffff007ffa330
_n51_wifi_core_code_fffffff007ffa330:
// 0xfffffff007ffa330: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa334
_n51_wifi_core_code_fffffff007ffa334:
// 0xfffffff007ffa334: ldr x8, [x20, #0xa50]
ldr x8, [x20, #2672]
.globl _n51_wifi_core_code_fffffff007ffa338
_n51_wifi_core_code_fffffff007ffa338:
// 0xfffffff007ffa338: cbz x8, #0xfffffff007ffa740
cbz x8, _n51_wifi_core_code_fffffff007ffa740
.globl _n51_wifi_core_code_fffffff007ffa33c
_n51_wifi_core_code_fffffff007ffa33c:
// 0xfffffff007ffa33c: ldr x0, [x8, #0x7c0]
ldr x0, [x8, #0x7c0]
.globl _n51_wifi_core_code_fffffff007ffa340
_n51_wifi_core_code_fffffff007ffa340:
// 0xfffffff007ffa340: cbz x0, #0xfffffff007ffa7b0
cbz x0, _n51_wifi_core_code_fffffff007ffa7b0
.globl _n51_wifi_core_code_fffffff007ffa344
_n51_wifi_core_code_fffffff007ffa344:
// 0xfffffff007ffa344: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ffa348
_n51_wifi_core_code_fffffff007ffa348:
// 0xfffffff007ffa348: ldr x8, [x8, #0x118]
ldr x8, [x8, #288]
.globl _n51_wifi_core_code_fffffff007ffa34c
_n51_wifi_core_code_fffffff007ffa34c:
// 0xfffffff007ffa34c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffa350
_n51_wifi_core_code_fffffff007ffa350:
// 0xfffffff007ffa350: mov w22, #0
mov w22, #0
.globl _n51_wifi_core_code_fffffff007ffa354
_n51_wifi_core_code_fffffff007ffa354:
// 0xfffffff007ffa354: str w0, [x19, #4]
str w0, [x19, #4]
.globl _n51_wifi_core_code_fffffff007ffa358
_n51_wifi_core_code_fffffff007ffa358:
// 0xfffffff007ffa358: b #0xfffffff007ffa098
b _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa35c
_n51_wifi_core_code_fffffff007ffa35c:
// 0xfffffff007ffa35c: cmp w23, #0x67
cmp w23, #0x67
.globl _n51_wifi_core_code_fffffff007ffa360
_n51_wifi_core_code_fffffff007ffa360:
// 0xfffffff007ffa360: b.eq #0xfffffff007ffa6e8
b.eq _n51_wifi_core_code_fffffff007ffa6e8
.globl _n51_wifi_core_code_fffffff007ffa364
_n51_wifi_core_code_fffffff007ffa364:
// 0xfffffff007ffa364: cmp w23, #0x6a
cmp w23, #0x6a
.globl _n51_wifi_core_code_fffffff007ffa368
_n51_wifi_core_code_fffffff007ffa368:
// 0xfffffff007ffa368: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa36c
_n51_wifi_core_code_fffffff007ffa36c:
// 0xfffffff007ffa36c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa370
_n51_wifi_core_code_fffffff007ffa370:
// 0xfffffff007ffa370: ldr x3, [x8, #0x9f8]
ldr x3, [x8, #2632]
.globl _n51_wifi_core_code_fffffff007ffa374
_n51_wifi_core_code_fffffff007ffa374:
// 0xfffffff007ffa374: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa378
_n51_wifi_core_code_fffffff007ffa378:
// 0xfffffff007ffa378: cmp w23, #0xd7
cmp w23, #0xd7
.globl _n51_wifi_core_code_fffffff007ffa37c
_n51_wifi_core_code_fffffff007ffa37c:
// 0xfffffff007ffa37c: b.eq #0xfffffff007ffa6f4
b.eq _n51_wifi_core_code_fffffff007ffa6f4
.globl _n51_wifi_core_code_fffffff007ffa380
_n51_wifi_core_code_fffffff007ffa380:
// 0xfffffff007ffa380: cmp w23, #0xe3
cmp w23, #0xe3
.globl _n51_wifi_core_code_fffffff007ffa384
_n51_wifi_core_code_fffffff007ffa384:
// 0xfffffff007ffa384: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa388
_n51_wifi_core_code_fffffff007ffa388:
// 0xfffffff007ffa388: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffa38c
_n51_wifi_core_code_fffffff007ffa38c:
// 0xfffffff007ffa38c: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ffa390
_n51_wifi_core_code_fffffff007ffa390:
// 0xfffffff007ffa390: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffa394
_n51_wifi_core_code_fffffff007ffa394:
// 0xfffffff007ffa394: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffa398
_n51_wifi_core_code_fffffff007ffa398:
// 0xfffffff007ffa398: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffa39c
_n51_wifi_core_code_fffffff007ffa39c:
// 0xfffffff007ffa39c: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffa3a0
_n51_wifi_core_code_fffffff007ffa3a0:
// 0xfffffff007ffa3a0: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ffa3a4
_n51_wifi_core_code_fffffff007ffa3a4:
// 0xfffffff007ffa3a4: b #0xfffffff0080190dc
b _n51_wifi_core_code_fffffff0080190dc
.globl _n51_wifi_core_code_fffffff007ffa3a8
_n51_wifi_core_code_fffffff007ffa3a8:
// 0xfffffff007ffa3a8: cmp w23, #0x48
cmp w23, #0x48
.globl _n51_wifi_core_code_fffffff007ffa3ac
_n51_wifi_core_code_fffffff007ffa3ac:
// 0xfffffff007ffa3ac: b.eq #0xfffffff007ffa700
b.eq _n51_wifi_core_code_fffffff007ffa700
.globl _n51_wifi_core_code_fffffff007ffa3b0
_n51_wifi_core_code_fffffff007ffa3b0:
// 0xfffffff007ffa3b0: cmp w23, #0x66
cmp w23, #0x66
.globl _n51_wifi_core_code_fffffff007ffa3b4
_n51_wifi_core_code_fffffff007ffa3b4:
// 0xfffffff007ffa3b4: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa3b8
_n51_wifi_core_code_fffffff007ffa3b8:
// 0xfffffff007ffa3b8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa3bc
_n51_wifi_core_code_fffffff007ffa3bc:
// 0xfffffff007ffa3bc: ldr x3, [x8, #0x9e8]
ldr x3, [x8, #2616]
.globl _n51_wifi_core_code_fffffff007ffa3c0
_n51_wifi_core_code_fffffff007ffa3c0:
// 0xfffffff007ffa3c0: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa3c4
_n51_wifi_core_code_fffffff007ffa3c4:
// 0xfffffff007ffa3c4: cmp w23, #0x66
cmp w23, #0x66
.globl _n51_wifi_core_code_fffffff007ffa3c8
_n51_wifi_core_code_fffffff007ffa3c8:
// 0xfffffff007ffa3c8: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa3cc
_n51_wifi_core_code_fffffff007ffa3cc:
// 0xfffffff007ffa3cc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa3d0
_n51_wifi_core_code_fffffff007ffa3d0:
// 0xfffffff007ffa3d0: ldr x3, [x8, #0xb10]
ldr x3, [x8, #2912]
.globl _n51_wifi_core_code_fffffff007ffa3d4
_n51_wifi_core_code_fffffff007ffa3d4:
// 0xfffffff007ffa3d4: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa3d8
_n51_wifi_core_code_fffffff007ffa3d8:
// 0xfffffff007ffa3d8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa3dc
_n51_wifi_core_code_fffffff007ffa3dc:
// 0xfffffff007ffa3dc: ldr x3, [x8, #0xb28]
ldr x3, [x8, #2936]
.globl _n51_wifi_core_code_fffffff007ffa3e0
_n51_wifi_core_code_fffffff007ffa3e0:
// 0xfffffff007ffa3e0: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa3e4
_n51_wifi_core_code_fffffff007ffa3e4:
// 0xfffffff007ffa3e4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa3e8
_n51_wifi_core_code_fffffff007ffa3e8:
// 0xfffffff007ffa3e8: ldr x3, [x8, #0xb90]
ldr x3, [x8, #3040]
.globl _n51_wifi_core_code_fffffff007ffa3ec
_n51_wifi_core_code_fffffff007ffa3ec:
// 0xfffffff007ffa3ec: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa3f0
_n51_wifi_core_code_fffffff007ffa3f0:
// 0xfffffff007ffa3f0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa3f4
_n51_wifi_core_code_fffffff007ffa3f4:
// 0xfffffff007ffa3f4: ldr x3, [x8, #0xb98]
ldr x3, [x8, #3048]
.globl _n51_wifi_core_code_fffffff007ffa3f8
_n51_wifi_core_code_fffffff007ffa3f8:
// 0xfffffff007ffa3f8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffa3fc
_n51_wifi_core_code_fffffff007ffa3fc:
// 0xfffffff007ffa3fc: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff007ffa400
_n51_wifi_core_code_fffffff007ffa400:
// 0xfffffff007ffa400: b #0xfffffff007ffa710
b _n51_wifi_core_code_fffffff007ffa710
.globl _n51_wifi_core_code_fffffff007ffa404
_n51_wifi_core_code_fffffff007ffa404:
// 0xfffffff007ffa404: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa408
_n51_wifi_core_code_fffffff007ffa408:
// 0xfffffff007ffa408: ldr x3, [x8, #0xab0]
ldr x3, [x8, #2816]
.globl _n51_wifi_core_code_fffffff007ffa40c
_n51_wifi_core_code_fffffff007ffa40c:
// 0xfffffff007ffa40c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa410
_n51_wifi_core_code_fffffff007ffa410:
// 0xfffffff007ffa410: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa414
_n51_wifi_core_code_fffffff007ffa414:
// 0xfffffff007ffa414: ldr x3, [x8, #0xaa8]
ldr x3, [x8, #2808]
.globl _n51_wifi_core_code_fffffff007ffa418
_n51_wifi_core_code_fffffff007ffa418:
// 0xfffffff007ffa418: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa41c
_n51_wifi_core_code_fffffff007ffa41c:
// 0xfffffff007ffa41c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa420
_n51_wifi_core_code_fffffff007ffa420:
// 0xfffffff007ffa420: ldr x3, [x8, #0xad8]
ldr x3, [x8, #2856]
.globl _n51_wifi_core_code_fffffff007ffa424
_n51_wifi_core_code_fffffff007ffa424:
// 0xfffffff007ffa424: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa428
_n51_wifi_core_code_fffffff007ffa428:
// 0xfffffff007ffa428: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa42c
_n51_wifi_core_code_fffffff007ffa42c:
// 0xfffffff007ffa42c: ldr x3, [x8, #0xaf0]
ldr x3, [x8, #2880]
.globl _n51_wifi_core_code_fffffff007ffa430
_n51_wifi_core_code_fffffff007ffa430:
// 0xfffffff007ffa430: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa434
_n51_wifi_core_code_fffffff007ffa434:
// 0xfffffff007ffa434: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa438
_n51_wifi_core_code_fffffff007ffa438:
// 0xfffffff007ffa438: ldr x3, [x8, #0xaf8]
ldr x3, [x8, #2888]
.globl _n51_wifi_core_code_fffffff007ffa43c
_n51_wifi_core_code_fffffff007ffa43c:
// 0xfffffff007ffa43c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa440
_n51_wifi_core_code_fffffff007ffa440:
// 0xfffffff007ffa440: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa444
_n51_wifi_core_code_fffffff007ffa444:
// 0xfffffff007ffa444: ldr x3, [x8, #0xa80]
ldr x3, [x8, #2768]
.globl _n51_wifi_core_code_fffffff007ffa448
_n51_wifi_core_code_fffffff007ffa448:
// 0xfffffff007ffa448: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa44c
_n51_wifi_core_code_fffffff007ffa44c:
// 0xfffffff007ffa44c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa450
_n51_wifi_core_code_fffffff007ffa450:
// 0xfffffff007ffa450: ldr x3, [x8, #0xaa0]
ldr x3, [x8, #2800]
.globl _n51_wifi_core_code_fffffff007ffa454
_n51_wifi_core_code_fffffff007ffa454:
// 0xfffffff007ffa454: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa458
_n51_wifi_core_code_fffffff007ffa458:
// 0xfffffff007ffa458: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa45c
_n51_wifi_core_code_fffffff007ffa45c:
// 0xfffffff007ffa45c: ldr x3, [x8, #0xa90]
ldr x3, [x8, #2784]
.globl _n51_wifi_core_code_fffffff007ffa460
_n51_wifi_core_code_fffffff007ffa460:
// 0xfffffff007ffa460: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa464
_n51_wifi_core_code_fffffff007ffa464:
// 0xfffffff007ffa464: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa468
_n51_wifi_core_code_fffffff007ffa468:
// 0xfffffff007ffa468: ldr x2, [x8, #0xab8]
ldr x2, [x8, #2824]
.globl _n51_wifi_core_code_fffffff007ffa46c
_n51_wifi_core_code_fffffff007ffa46c:
// 0xfffffff007ffa46c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffa470
_n51_wifi_core_code_fffffff007ffa470:
// 0xfffffff007ffa470: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ffa474
_n51_wifi_core_code_fffffff007ffa474:
// 0xfffffff007ffa474: b #0xfffffff007ffa6d0
b _n51_wifi_core_code_fffffff007ffa6d0
.globl _n51_wifi_core_code_fffffff007ffa478
_n51_wifi_core_code_fffffff007ffa478:
// 0xfffffff007ffa478: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa47c
_n51_wifi_core_code_fffffff007ffa47c:
// 0xfffffff007ffa47c: ldr x3, [x8, #0xa98]
ldr x3, [x8, #2792]
.globl _n51_wifi_core_code_fffffff007ffa480
_n51_wifi_core_code_fffffff007ffa480:
// 0xfffffff007ffa480: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa484
_n51_wifi_core_code_fffffff007ffa484:
// 0xfffffff007ffa484: ldr x21, [x20, #0x1ba8]
ldr x21, [x20, #7112]
.globl _n51_wifi_core_code_fffffff007ffa488
_n51_wifi_core_code_fffffff007ffa488:
// 0xfffffff007ffa488: cbz x21, #0xfffffff007ffa72c
cbz x21, _n51_wifi_core_code_fffffff007ffa72c
.globl _n51_wifi_core_code_fffffff007ffa48c
_n51_wifi_core_code_fffffff007ffa48c:
// 0xfffffff007ffa48c: ldr w8, [x21, #0x220]
ldr w8, [x21, #552]
.globl _n51_wifi_core_code_fffffff007ffa490
_n51_wifi_core_code_fffffff007ffa490:
// 0xfffffff007ffa490: cbz x19, #0xfffffff007ffa748
cbz x19, _n51_wifi_core_code_fffffff007ffa748
.globl _n51_wifi_core_code_fffffff007ffa494
_n51_wifi_core_code_fffffff007ffa494:
// 0xfffffff007ffa494: cbnz w8, #0xfffffff007ffa740
cbnz w8, _n51_wifi_core_code_fffffff007ffa740
.globl _n51_wifi_core_code_fffffff007ffa498
_n51_wifi_core_code_fffffff007ffa498:
// 0xfffffff007ffa498: ldr x0, [x20, #0x1ba0]
ldr x0, [x20, #7104]
.globl _n51_wifi_core_code_fffffff007ffa49c
_n51_wifi_core_code_fffffff007ffa49c:
// 0xfffffff007ffa49c: cbz x0, #0xfffffff007ffa4d0
cbz x0, _n51_wifi_core_code_fffffff007ffa4d0
.globl _n51_wifi_core_code_fffffff007ffa4a0
_n51_wifi_core_code_fffffff007ffa4a0:
// 0xfffffff007ffa4a0: ldr x8, [x20, #0x1db0]
ldr x8, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ffa4a4
_n51_wifi_core_code_fffffff007ffa4a4:
// 0xfffffff007ffa4a4: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff007ffa4a8
_n51_wifi_core_code_fffffff007ffa4a8:
// 0xfffffff007ffa4a8: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ffa4ac
_n51_wifi_core_code_fffffff007ffa4ac:
// 0xfffffff007ffa4ac: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ffa4b0
_n51_wifi_core_code_fffffff007ffa4b0:
// 0xfffffff007ffa4b0: b.ge #0xfffffff007ffa820
b.ge _n51_wifi_core_code_fffffff007ffa820
.globl _n51_wifi_core_code_fffffff007ffa4b4
_n51_wifi_core_code_fffffff007ffa4b4:
// 0xfffffff007ffa4b4: bl #0xfffffff00806ae00
bl _n51_wifi_core_code_fffffff00806ae00
.globl _n51_wifi_core_code_fffffff007ffa4b8
_n51_wifi_core_code_fffffff007ffa4b8:
// 0xfffffff007ffa4b8: cbz w0, #0xfffffff007ffa4d0
cbz w0, _n51_wifi_core_code_fffffff007ffa4d0
.globl _n51_wifi_core_code_fffffff007ffa4bc
_n51_wifi_core_code_fffffff007ffa4bc:
// 0xfffffff007ffa4bc: ldr x22, [x20, #0x1db0]
ldr x22, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ffa4c0
_n51_wifi_core_code_fffffff007ffa4c0:
// 0xfffffff007ffa4c0: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_core_code_fffffff007ffa4c4
_n51_wifi_core_code_fffffff007ffa4c4:
// 0xfffffff007ffa4c4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffa4c8
_n51_wifi_core_code_fffffff007ffa4c8:
// 0xfffffff007ffa4c8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ffa4cc
_n51_wifi_core_code_fffffff007ffa4cc:
// 0xfffffff007ffa4cc: b.ge #0xfffffff007ffa868
b.ge _n51_wifi_core_code_fffffff007ffa868
.globl _n51_wifi_core_code_fffffff007ffa4d0
_n51_wifi_core_code_fffffff007ffa4d0:
// 0xfffffff007ffa4d0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffa4d4
_n51_wifi_core_code_fffffff007ffa4d4:
// 0xfffffff007ffa4d4: ldr x2, [x8, #0x758]
ldr x2, [x8, #1896]
.globl _n51_wifi_core_code_fffffff007ffa4d8
_n51_wifi_core_code_fffffff007ffa4d8:
// 0xfffffff007ffa4d8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffa4dc
_n51_wifi_core_code_fffffff007ffa4dc:
// 0xfffffff007ffa4dc: b #0xfffffff007ffa6cc
b _n51_wifi_core_code_fffffff007ffa6cc
.globl _n51_wifi_core_code_fffffff007ffa4e0
_n51_wifi_core_code_fffffff007ffa4e0:
// 0xfffffff007ffa4e0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa4e4
_n51_wifi_core_code_fffffff007ffa4e4:
// 0xfffffff007ffa4e4: ldr x3, [x8, #0xad0]
ldr x3, [x8, #2848]
.globl _n51_wifi_core_code_fffffff007ffa4e8
_n51_wifi_core_code_fffffff007ffa4e8:
// 0xfffffff007ffa4e8: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa4ec
_n51_wifi_core_code_fffffff007ffa4ec:
// 0xfffffff007ffa4ec: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa4f0
_n51_wifi_core_code_fffffff007ffa4f0:
// 0xfffffff007ffa4f0: ldr x3, [x8, #0xac0]
ldr x3, [x8, #2832]
.globl _n51_wifi_core_code_fffffff007ffa4f4
_n51_wifi_core_code_fffffff007ffa4f4:
// 0xfffffff007ffa4f4: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa4f8
_n51_wifi_core_code_fffffff007ffa4f8:
// 0xfffffff007ffa4f8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa4fc
_n51_wifi_core_code_fffffff007ffa4fc:
// 0xfffffff007ffa4fc: ldr x2, [x8, #0xa40]
ldr x2, [x8, #2704]
.globl _n51_wifi_core_code_fffffff007ffa500
_n51_wifi_core_code_fffffff007ffa500:
// 0xfffffff007ffa500: b #0xfffffff007ffa6c8
b _n51_wifi_core_code_fffffff007ffa6c8
.globl _n51_wifi_core_code_fffffff007ffa504
_n51_wifi_core_code_fffffff007ffa504:
// 0xfffffff007ffa504: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa508
_n51_wifi_core_code_fffffff007ffa508:
// 0xfffffff007ffa508: ldr x3, [x8, #0xb50]
ldr x3, [x8, #2976]
.globl _n51_wifi_core_code_fffffff007ffa50c
_n51_wifi_core_code_fffffff007ffa50c:
// 0xfffffff007ffa50c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa510
_n51_wifi_core_code_fffffff007ffa510:
// 0xfffffff007ffa510: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa514
_n51_wifi_core_code_fffffff007ffa514:
// 0xfffffff007ffa514: ldr x3, [x8, #0xb38]
ldr x3, [x8, #2952]
.globl _n51_wifi_core_code_fffffff007ffa518
_n51_wifi_core_code_fffffff007ffa518:
// 0xfffffff007ffa518: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa51c
_n51_wifi_core_code_fffffff007ffa51c:
// 0xfffffff007ffa51c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa520
_n51_wifi_core_code_fffffff007ffa520:
// 0xfffffff007ffa520: ldr x3, [x8, #0xb20]
ldr x3, [x8, #2928]
.globl _n51_wifi_core_code_fffffff007ffa524
_n51_wifi_core_code_fffffff007ffa524:
// 0xfffffff007ffa524: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa528
_n51_wifi_core_code_fffffff007ffa528:
// 0xfffffff007ffa528: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa52c
_n51_wifi_core_code_fffffff007ffa52c:
// 0xfffffff007ffa52c: ldr x3, [x8, #0xb40]
ldr x3, [x8, #2960]
.globl _n51_wifi_core_code_fffffff007ffa530
_n51_wifi_core_code_fffffff007ffa530:
// 0xfffffff007ffa530: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa534
_n51_wifi_core_code_fffffff007ffa534:
// 0xfffffff007ffa534: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa538
_n51_wifi_core_code_fffffff007ffa538:
// 0xfffffff007ffa538: ldr x3, [x8, #0xae0]
ldr x3, [x8, #2864]
.globl _n51_wifi_core_code_fffffff007ffa53c
_n51_wifi_core_code_fffffff007ffa53c:
// 0xfffffff007ffa53c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa540
_n51_wifi_core_code_fffffff007ffa540:
// 0xfffffff007ffa540: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa544
_n51_wifi_core_code_fffffff007ffa544:
// 0xfffffff007ffa544: ldr x3, [x8, #0xb18]
ldr x3, [x8, #2920]
.globl _n51_wifi_core_code_fffffff007ffa548
_n51_wifi_core_code_fffffff007ffa548:
// 0xfffffff007ffa548: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa54c
_n51_wifi_core_code_fffffff007ffa54c:
// 0xfffffff007ffa54c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa550
_n51_wifi_core_code_fffffff007ffa550:
// 0xfffffff007ffa550: ldr x3, [x8, #0x9b8]
ldr x3, [x8, #2568]
.globl _n51_wifi_core_code_fffffff007ffa554
_n51_wifi_core_code_fffffff007ffa554:
// 0xfffffff007ffa554: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa558
_n51_wifi_core_code_fffffff007ffa558:
// 0xfffffff007ffa558: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa55c
_n51_wifi_core_code_fffffff007ffa55c:
// 0xfffffff007ffa55c: ldr x3, [x8, #0x930]
ldr x3, [x8, #2432]
.globl _n51_wifi_core_code_fffffff007ffa560
_n51_wifi_core_code_fffffff007ffa560:
// 0xfffffff007ffa560: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa564
_n51_wifi_core_code_fffffff007ffa564:
// 0xfffffff007ffa564: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa568
_n51_wifi_core_code_fffffff007ffa568:
// 0xfffffff007ffa568: ldr x3, [x8, #0x9b0]
ldr x3, [x8, #2560]
.globl _n51_wifi_core_code_fffffff007ffa56c
_n51_wifi_core_code_fffffff007ffa56c:
// 0xfffffff007ffa56c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa570
_n51_wifi_core_code_fffffff007ffa570:
// 0xfffffff007ffa570: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa574
_n51_wifi_core_code_fffffff007ffa574:
// 0xfffffff007ffa574: ldr x3, [x8, #0x9d8]
ldr x3, [x8, #2600]
.globl _n51_wifi_core_code_fffffff007ffa578
_n51_wifi_core_code_fffffff007ffa578:
// 0xfffffff007ffa578: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa57c
_n51_wifi_core_code_fffffff007ffa57c:
// 0xfffffff007ffa57c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa580
_n51_wifi_core_code_fffffff007ffa580:
// 0xfffffff007ffa580: ldr x3, [x8, #0x988]
ldr x3, [x8, #2520]
.globl _n51_wifi_core_code_fffffff007ffa584
_n51_wifi_core_code_fffffff007ffa584:
// 0xfffffff007ffa584: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa588
_n51_wifi_core_code_fffffff007ffa588:
// 0xfffffff007ffa588: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa58c
_n51_wifi_core_code_fffffff007ffa58c:
// 0xfffffff007ffa58c: ldr x3, [x8, #0x938]
ldr x3, [x8, #2440]
.globl _n51_wifi_core_code_fffffff007ffa590
_n51_wifi_core_code_fffffff007ffa590:
// 0xfffffff007ffa590: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa594
_n51_wifi_core_code_fffffff007ffa594:
// 0xfffffff007ffa594: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa598
_n51_wifi_core_code_fffffff007ffa598:
// 0xfffffff007ffa598: ldr x3, [x8, #0x970]
ldr x3, [x8, #2496]
.globl _n51_wifi_core_code_fffffff007ffa59c
_n51_wifi_core_code_fffffff007ffa59c:
// 0xfffffff007ffa59c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa5a0
_n51_wifi_core_code_fffffff007ffa5a0:
// 0xfffffff007ffa5a0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa5a4
_n51_wifi_core_code_fffffff007ffa5a4:
// 0xfffffff007ffa5a4: ldr x3, [x8, #0x940]
ldr x3, [x8, #2448]
.globl _n51_wifi_core_code_fffffff007ffa5a8
_n51_wifi_core_code_fffffff007ffa5a8:
// 0xfffffff007ffa5a8: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa5ac
_n51_wifi_core_code_fffffff007ffa5ac:
// 0xfffffff007ffa5ac: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa5b0
_n51_wifi_core_code_fffffff007ffa5b0:
// 0xfffffff007ffa5b0: ldr x3, [x8, #0x950]
ldr x3, [x8, #2464]
.globl _n51_wifi_core_code_fffffff007ffa5b4
_n51_wifi_core_code_fffffff007ffa5b4:
// 0xfffffff007ffa5b4: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa5b8
_n51_wifi_core_code_fffffff007ffa5b8:
// 0xfffffff007ffa5b8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa5bc
_n51_wifi_core_code_fffffff007ffa5bc:
// 0xfffffff007ffa5bc: ldr x3, [x8, #0x948]
ldr x3, [x8, #2456]
.globl _n51_wifi_core_code_fffffff007ffa5c0
_n51_wifi_core_code_fffffff007ffa5c0:
// 0xfffffff007ffa5c0: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa5c4
_n51_wifi_core_code_fffffff007ffa5c4:
// 0xfffffff007ffa5c4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa5c8
_n51_wifi_core_code_fffffff007ffa5c8:
// 0xfffffff007ffa5c8: ldr x3, [x8, #0x958]
ldr x3, [x8, #2472]
.globl _n51_wifi_core_code_fffffff007ffa5cc
_n51_wifi_core_code_fffffff007ffa5cc:
// 0xfffffff007ffa5cc: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa5d0
_n51_wifi_core_code_fffffff007ffa5d0:
// 0xfffffff007ffa5d0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa5d4
_n51_wifi_core_code_fffffff007ffa5d4:
// 0xfffffff007ffa5d4: ldr x3, [x8, #0x960]
ldr x3, [x8, #2480]
.globl _n51_wifi_core_code_fffffff007ffa5d8
_n51_wifi_core_code_fffffff007ffa5d8:
// 0xfffffff007ffa5d8: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa5dc
_n51_wifi_core_code_fffffff007ffa5dc:
// 0xfffffff007ffa5dc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa5e0
_n51_wifi_core_code_fffffff007ffa5e0:
// 0xfffffff007ffa5e0: ldr x3, [x8, #0x968]
ldr x3, [x8, #2488]
.globl _n51_wifi_core_code_fffffff007ffa5e4
_n51_wifi_core_code_fffffff007ffa5e4:
// 0xfffffff007ffa5e4: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa5e8
_n51_wifi_core_code_fffffff007ffa5e8:
// 0xfffffff007ffa5e8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa5ec
_n51_wifi_core_code_fffffff007ffa5ec:
// 0xfffffff007ffa5ec: ldr x3, [x8, #0x990]
ldr x3, [x8, #2528]
.globl _n51_wifi_core_code_fffffff007ffa5f0
_n51_wifi_core_code_fffffff007ffa5f0:
// 0xfffffff007ffa5f0: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa5f4
_n51_wifi_core_code_fffffff007ffa5f4:
// 0xfffffff007ffa5f4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa5f8
_n51_wifi_core_code_fffffff007ffa5f8:
// 0xfffffff007ffa5f8: ldr x3, [x8, #0xa00]
ldr x3, [x8, #2640]
.globl _n51_wifi_core_code_fffffff007ffa5fc
_n51_wifi_core_code_fffffff007ffa5fc:
// 0xfffffff007ffa5fc: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa600
_n51_wifi_core_code_fffffff007ffa600:
// 0xfffffff007ffa600: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa604
_n51_wifi_core_code_fffffff007ffa604:
// 0xfffffff007ffa604: ldr x3, [x8, #0x980]
ldr x3, [x8, #2512]
.globl _n51_wifi_core_code_fffffff007ffa608
_n51_wifi_core_code_fffffff007ffa608:
// 0xfffffff007ffa608: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa60c
_n51_wifi_core_code_fffffff007ffa60c:
// 0xfffffff007ffa60c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa610
_n51_wifi_core_code_fffffff007ffa610:
// 0xfffffff007ffa610: ldr x3, [x8, #0x998]
ldr x3, [x8, #2536]
.globl _n51_wifi_core_code_fffffff007ffa614
_n51_wifi_core_code_fffffff007ffa614:
// 0xfffffff007ffa614: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa618
_n51_wifi_core_code_fffffff007ffa618:
// 0xfffffff007ffa618: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa61c
_n51_wifi_core_code_fffffff007ffa61c:
// 0xfffffff007ffa61c: ldr x3, [x8, #0xa20]
ldr x3, [x8, #2672]
.globl _n51_wifi_core_code_fffffff007ffa620
_n51_wifi_core_code_fffffff007ffa620:
// 0xfffffff007ffa620: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa624
_n51_wifi_core_code_fffffff007ffa624:
// 0xfffffff007ffa624: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa628
_n51_wifi_core_code_fffffff007ffa628:
// 0xfffffff007ffa628: ldr x3, [x8, #0x918]
ldr x3, [x8, #2408]
.globl _n51_wifi_core_code_fffffff007ffa62c
_n51_wifi_core_code_fffffff007ffa62c:
// 0xfffffff007ffa62c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa630
_n51_wifi_core_code_fffffff007ffa630:
// 0xfffffff007ffa630: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa634
_n51_wifi_core_code_fffffff007ffa634:
// 0xfffffff007ffa634: ldr x3, [x8, #0x920]
ldr x3, [x8, #2416]
.globl _n51_wifi_core_code_fffffff007ffa638
_n51_wifi_core_code_fffffff007ffa638:
// 0xfffffff007ffa638: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa63c
_n51_wifi_core_code_fffffff007ffa63c:
// 0xfffffff007ffa63c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa640
_n51_wifi_core_code_fffffff007ffa640:
// 0xfffffff007ffa640: ldr x3, [x8, #0xa10]
ldr x3, [x8, #2656]
.globl _n51_wifi_core_code_fffffff007ffa644
_n51_wifi_core_code_fffffff007ffa644:
// 0xfffffff007ffa644: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa648
_n51_wifi_core_code_fffffff007ffa648:
// 0xfffffff007ffa648: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa64c
_n51_wifi_core_code_fffffff007ffa64c:
// 0xfffffff007ffa64c: ldr x3, [x8, #0x9c0]
ldr x3, [x8, #2576]
.globl _n51_wifi_core_code_fffffff007ffa650
_n51_wifi_core_code_fffffff007ffa650:
// 0xfffffff007ffa650: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa654
_n51_wifi_core_code_fffffff007ffa654:
// 0xfffffff007ffa654: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa658
_n51_wifi_core_code_fffffff007ffa658:
// 0xfffffff007ffa658: ldr x3, [x8, #0x978]
ldr x3, [x8, #2504]
.globl _n51_wifi_core_code_fffffff007ffa65c
_n51_wifi_core_code_fffffff007ffa65c:
// 0xfffffff007ffa65c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa660
_n51_wifi_core_code_fffffff007ffa660:
// 0xfffffff007ffa660: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa664
_n51_wifi_core_code_fffffff007ffa664:
// 0xfffffff007ffa664: ldr x2, [x8, #0xa60]
ldr x2, [x8, #2736]
.globl _n51_wifi_core_code_fffffff007ffa668
_n51_wifi_core_code_fffffff007ffa668:
// 0xfffffff007ffa668: b #0xfffffff007ffa6c8
b _n51_wifi_core_code_fffffff007ffa6c8
.globl _n51_wifi_core_code_fffffff007ffa66c
_n51_wifi_core_code_fffffff007ffa66c:
// 0xfffffff007ffa66c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa670
_n51_wifi_core_code_fffffff007ffa670:
// 0xfffffff007ffa670: ldr x3, [x8, #0x9a8]
ldr x3, [x8, #2552]
.globl _n51_wifi_core_code_fffffff007ffa674
_n51_wifi_core_code_fffffff007ffa674:
// 0xfffffff007ffa674: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa678
_n51_wifi_core_code_fffffff007ffa678:
// 0xfffffff007ffa678: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa67c
_n51_wifi_core_code_fffffff007ffa67c:
// 0xfffffff007ffa67c: ldr x3, [x8, #0xa58]
ldr x3, [x8, #2728]
.globl _n51_wifi_core_code_fffffff007ffa680
_n51_wifi_core_code_fffffff007ffa680:
// 0xfffffff007ffa680: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa684
_n51_wifi_core_code_fffffff007ffa684:
// 0xfffffff007ffa684: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa688
_n51_wifi_core_code_fffffff007ffa688:
// 0xfffffff007ffa688: ldr x3, [x8, #0xa28]
ldr x3, [x8, #2680]
.globl _n51_wifi_core_code_fffffff007ffa68c
_n51_wifi_core_code_fffffff007ffa68c:
// 0xfffffff007ffa68c: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa690
_n51_wifi_core_code_fffffff007ffa690:
// 0xfffffff007ffa690: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa694
_n51_wifi_core_code_fffffff007ffa694:
// 0xfffffff007ffa694: ldr x2, [x8, #0xa38]
ldr x2, [x8, #2696]
.globl _n51_wifi_core_code_fffffff007ffa698
_n51_wifi_core_code_fffffff007ffa698:
// 0xfffffff007ffa698: b #0xfffffff007ffa6c8
b _n51_wifi_core_code_fffffff007ffa6c8
.globl _n51_wifi_core_code_fffffff007ffa69c
_n51_wifi_core_code_fffffff007ffa69c:
// 0xfffffff007ffa69c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa6a0
_n51_wifi_core_code_fffffff007ffa6a0:
// 0xfffffff007ffa6a0: ldr x3, [x8, #0x9c8]
ldr x3, [x8, #2584]
.globl _n51_wifi_core_code_fffffff007ffa6a4
_n51_wifi_core_code_fffffff007ffa6a4:
// 0xfffffff007ffa6a4: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa6a8
_n51_wifi_core_code_fffffff007ffa6a8:
// 0xfffffff007ffa6a8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa6ac
_n51_wifi_core_code_fffffff007ffa6ac:
// 0xfffffff007ffa6ac: ldr x3, [x8, #0x9d0]
ldr x3, [x8, #2592]
.globl _n51_wifi_core_code_fffffff007ffa6b0
_n51_wifi_core_code_fffffff007ffa6b0:
// 0xfffffff007ffa6b0: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa6b4
_n51_wifi_core_code_fffffff007ffa6b4:
// 0xfffffff007ffa6b4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa6b8
_n51_wifi_core_code_fffffff007ffa6b8:
// 0xfffffff007ffa6b8: ldr x3, [x8, #0x9a0]
ldr x3, [x8, #2544]
.globl _n51_wifi_core_code_fffffff007ffa6bc
_n51_wifi_core_code_fffffff007ffa6bc:
// 0xfffffff007ffa6bc: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa6c0
_n51_wifi_core_code_fffffff007ffa6c0:
// 0xfffffff007ffa6c0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa6c4
_n51_wifi_core_code_fffffff007ffa6c4:
// 0xfffffff007ffa6c4: ldr x2, [x8, #0xa68]
ldr x2, [x8, #2744]
.globl _n51_wifi_core_code_fffffff007ffa6c8
_n51_wifi_core_code_fffffff007ffa6c8:
// 0xfffffff007ffa6c8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffa6cc
_n51_wifi_core_code_fffffff007ffa6cc:
// 0xfffffff007ffa6cc: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ffa6d0
_n51_wifi_core_code_fffffff007ffa6d0:
// 0xfffffff007ffa6d0: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffa6d4
_n51_wifi_core_code_fffffff007ffa6d4:
// 0xfffffff007ffa6d4: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffa6d8
_n51_wifi_core_code_fffffff007ffa6d8:
// 0xfffffff007ffa6d8: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffa6dc
_n51_wifi_core_code_fffffff007ffa6dc:
// 0xfffffff007ffa6dc: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffa6e0
_n51_wifi_core_code_fffffff007ffa6e0:
// 0xfffffff007ffa6e0: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ffa6e4
_n51_wifi_core_code_fffffff007ffa6e4:
// 0xfffffff007ffa6e4: br x2
br x2
.globl _n51_wifi_core_code_fffffff007ffa6e8
_n51_wifi_core_code_fffffff007ffa6e8:
// 0xfffffff007ffa6e8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa6ec
_n51_wifi_core_code_fffffff007ffa6ec:
// 0xfffffff007ffa6ec: ldr x3, [x8, #0x9f0]
ldr x3, [x8, #2624]
.globl _n51_wifi_core_code_fffffff007ffa6f0
_n51_wifi_core_code_fffffff007ffa6f0:
// 0xfffffff007ffa6f0: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa6f4
_n51_wifi_core_code_fffffff007ffa6f4:
// 0xfffffff007ffa6f4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa6f8
_n51_wifi_core_code_fffffff007ffa6f8:
// 0xfffffff007ffa6f8: ldr x3, [x8, #0xa78]
ldr x3, [x8, #2760]
.globl _n51_wifi_core_code_fffffff007ffa6fc
_n51_wifi_core_code_fffffff007ffa6fc:
// 0xfffffff007ffa6fc: b #0xfffffff007ffa708
b _n51_wifi_core_code_fffffff007ffa708
.globl _n51_wifi_core_code_fffffff007ffa700
_n51_wifi_core_code_fffffff007ffa700:
// 0xfffffff007ffa700: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa704
_n51_wifi_core_code_fffffff007ffa704:
// 0xfffffff007ffa704: ldr x3, [x8, #0x9e0]
ldr x3, [x8, #2608]
.globl _n51_wifi_core_code_fffffff007ffa708
_n51_wifi_core_code_fffffff007ffa708:
// 0xfffffff007ffa708: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffa70c
_n51_wifi_core_code_fffffff007ffa70c:
// 0xfffffff007ffa70c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ffa710
_n51_wifi_core_code_fffffff007ffa710:
// 0xfffffff007ffa710: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff007ffa714
_n51_wifi_core_code_fffffff007ffa714:
// 0xfffffff007ffa714: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffa718
_n51_wifi_core_code_fffffff007ffa718:
// 0xfffffff007ffa718: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffa71c
_n51_wifi_core_code_fffffff007ffa71c:
// 0xfffffff007ffa71c: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffa720
_n51_wifi_core_code_fffffff007ffa720:
// 0xfffffff007ffa720: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffa724
_n51_wifi_core_code_fffffff007ffa724:
// 0xfffffff007ffa724: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ffa728
_n51_wifi_core_code_fffffff007ffa728:
// 0xfffffff007ffa728: br x3
br x3
.globl _n51_wifi_core_code_fffffff007ffa72c
_n51_wifi_core_code_fffffff007ffa72c:
// 0xfffffff007ffa72c: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ffa730
_n51_wifi_core_code_fffffff007ffa730:
// 0xfffffff007ffa730: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffa734
_n51_wifi_core_code_fffffff007ffa734:
// 0xfffffff007ffa734: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffa738
_n51_wifi_core_code_fffffff007ffa738:
// 0xfffffff007ffa738: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ffa73c
_n51_wifi_core_code_fffffff007ffa73c:
// 0xfffffff007ffa73c: b.ge #0xfffffff007ffa800
b.ge _n51_wifi_core_code_fffffff007ffa800
.globl _n51_wifi_core_code_fffffff007ffa740
_n51_wifi_core_code_fffffff007ffa740:
// 0xfffffff007ffa740: mov w22, #0x66
mov w22, #0x66
.globl _n51_wifi_core_code_fffffff007ffa744
_n51_wifi_core_code_fffffff007ffa744:
// 0xfffffff007ffa744: b #0xfffffff007ffa098
b _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa748
_n51_wifi_core_code_fffffff007ffa748:
// 0xfffffff007ffa748: cbz w8, #0xfffffff007ffa740
cbz w8, _n51_wifi_core_code_fffffff007ffa740
.globl _n51_wifi_core_code_fffffff007ffa74c
_n51_wifi_core_code_fffffff007ffa74c:
// 0xfffffff007ffa74c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffa750
_n51_wifi_core_code_fffffff007ffa750:
// 0xfffffff007ffa750: ldr x8, [x8, #0x758]
ldr x8, [x8, #1896]
.globl _n51_wifi_core_code_fffffff007ffa754
_n51_wifi_core_code_fffffff007ffa754:
// 0xfffffff007ffa754: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffa758
_n51_wifi_core_code_fffffff007ffa758:
// 0xfffffff007ffa758: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff007ffa75c
_n51_wifi_core_code_fffffff007ffa75c:
// 0xfffffff007ffa75c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffa760
_n51_wifi_core_code_fffffff007ffa760:
// 0xfffffff007ffa760: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007ffa764
_n51_wifi_core_code_fffffff007ffa764:
// 0xfffffff007ffa764: ldr x8, [x20, #0x1ba0]
ldr x8, [x20, #7104]
.globl _n51_wifi_core_code_fffffff007ffa768
_n51_wifi_core_code_fffffff007ffa768:
// 0xfffffff007ffa768: cbz x8, #0xfffffff007ffa098
cbz x8, _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa76c
_n51_wifi_core_code_fffffff007ffa76c:
// 0xfffffff007ffa76c: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ffa770
_n51_wifi_core_code_fffffff007ffa770:
// 0xfffffff007ffa770: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffa774
_n51_wifi_core_code_fffffff007ffa774:
// 0xfffffff007ffa774: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffa778
_n51_wifi_core_code_fffffff007ffa778:
// 0xfffffff007ffa778: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ffa77c
_n51_wifi_core_code_fffffff007ffa77c:
// 0xfffffff007ffa77c: b.ge #0xfffffff007ffa848
b.ge _n51_wifi_core_code_fffffff007ffa848
.globl _n51_wifi_core_code_fffffff007ffa780
_n51_wifi_core_code_fffffff007ffa780:
// 0xfffffff007ffa780: mov w8, #0x1a2c
mov w8, #0x1a2c
.globl _n51_wifi_core_code_fffffff007ffa784
_n51_wifi_core_code_fffffff007ffa784:
// 0xfffffff007ffa784: ldrb w8, [x20, x8]
add x8, x8, #32
ldrb w8, [x20, x8]
.globl _n51_wifi_core_code_fffffff007ffa788
_n51_wifi_core_code_fffffff007ffa788:
// 0xfffffff007ffa788: tbz w8, #0, #0xfffffff007ffa098
tbz w8, #0, _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa78c
_n51_wifi_core_code_fffffff007ffa78c:
// 0xfffffff007ffa78c: ldr w8, [x20, #0x1a30]
ldr w8, [x20, #6736]
.globl _n51_wifi_core_code_fffffff007ffa790
_n51_wifi_core_code_fffffff007ffa790:
// 0xfffffff007ffa790: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ffa794
_n51_wifi_core_code_fffffff007ffa794:
// 0xfffffff007ffa794: b.eq #0xfffffff007ffa7a0
b.eq _n51_wifi_core_code_fffffff007ffa7a0
.globl _n51_wifi_core_code_fffffff007ffa798
_n51_wifi_core_code_fffffff007ffa798:
// 0xfffffff007ffa798: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ffa79c
_n51_wifi_core_code_fffffff007ffa79c:
// 0xfffffff007ffa79c: b.ne #0xfffffff007ffa098
b.ne _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa7a0
_n51_wifi_core_code_fffffff007ffa7a0:
// 0xfffffff007ffa7a0: ldr x0, [x20, #0x1ba0]
ldr x0, [x20, #7104]
.globl _n51_wifi_core_code_fffffff007ffa7a4
_n51_wifi_core_code_fffffff007ffa7a4:
// 0xfffffff007ffa7a4: bl #0xfffffff00806abc8
bl _n51_wifi_core_code_fffffff00806abc8
.globl _n51_wifi_core_code_fffffff007ffa7a8
_n51_wifi_core_code_fffffff007ffa7a8:
// 0xfffffff007ffa7a8: mov w22, #0
mov w22, #0
.globl _n51_wifi_core_code_fffffff007ffa7ac
_n51_wifi_core_code_fffffff007ffa7ac:
// 0xfffffff007ffa7ac: b #0xfffffff007ffa098
b _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa7b0
_n51_wifi_core_code_fffffff007ffa7b0:
// 0xfffffff007ffa7b0: mov w22, #0x2403
mov w22, #0x2403
.globl _n51_wifi_core_code_fffffff007ffa7b4
_n51_wifi_core_code_fffffff007ffa7b4:
// 0xfffffff007ffa7b4: movk w22, #0xe082, lsl #16
movk w22, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff007ffa7b8
_n51_wifi_core_code_fffffff007ffa7b8:
// 0xfffffff007ffa7b8: b #0xfffffff007ffa098
b _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa7bc
_n51_wifi_core_code_fffffff007ffa7bc:
// 0xfffffff007ffa7bc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa7c0
_n51_wifi_core_code_fffffff007ffa7c0:
// 0xfffffff007ffa7c0: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff007ffa7c4
_n51_wifi_core_code_fffffff007ffa7c4:
// 0xfffffff007ffa7c4: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff007ffa7c8
_n51_wifi_core_code_fffffff007ffa7c8:
// 0xfffffff007ffa7c8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffa7cc
_n51_wifi_core_code_fffffff007ffa7cc:
// 0xfffffff007ffa7cc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffa7d0
_n51_wifi_core_code_fffffff007ffa7d0:
// 0xfffffff007ffa7d0: ldr w8, [x20, #0x1a2c]
ldr w8, [x20, #6732]
.globl _n51_wifi_core_code_fffffff007ffa7d4
_n51_wifi_core_code_fffffff007ffa7d4:
// 0xfffffff007ffa7d4: stp x0, x8, [sp, #0x20]
stp x0, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ffa7d8
_n51_wifi_core_code_fffffff007ffa7d8:
// 0xfffffff007ffa7d8: stp x23, x22, [sp, #0x10]
stp x23, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffa7dc
_n51_wifi_core_code_fffffff007ffa7dc:
// 0xfffffff007ffa7dc: mov w8, #0x2c9a
mov w8, #0x2c9a
.globl _n51_wifi_core_code_fffffff007ffa7e0
_n51_wifi_core_code_fffffff007ffa7e0:
// 0xfffffff007ffa7e0: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa7e4
_n51_wifi_core_code_fffffff007ffa7e4:
// 0xfffffff007ffa7e4: add x9, x9, #0x387
adrp x9, L_n51_core_interface_string_fffffff007245387@PAGE
add x9, x9, L_n51_core_interface_string_fffffff007245387@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa7e8
_n51_wifi_core_code_fffffff007ffa7e8:
// 0xfffffff007ffa7e8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffa7ec
_n51_wifi_core_code_fffffff007ffa7ec:
// 0xfffffff007ffa7ec: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa7f0
_n51_wifi_core_code_fffffff007ffa7f0:
// 0xfffffff007ffa7f0: add x1, x1, #0x22e
adrp x1, L_n51_core_interface_string_fffffff00724522e@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00724522e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa7f4
_n51_wifi_core_code_fffffff007ffa7f4:
// 0xfffffff007ffa7f4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ffa7f8
_n51_wifi_core_code_fffffff007ffa7f8:
// 0xfffffff007ffa7f8: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff007ffa7fc
_n51_wifi_core_code_fffffff007ffa7fc:
// 0xfffffff007ffa7fc: b #0xfffffff007ffa098
b _n51_wifi_core_code_fffffff007ffa098
.globl _n51_wifi_core_code_fffffff007ffa800
_n51_wifi_core_code_fffffff007ffa800:
// 0xfffffff007ffa800: mov w8, #0x2da7
mov w8, #0x2da7
.globl _n51_wifi_core_code_fffffff007ffa804
_n51_wifi_core_code_fffffff007ffa804:
// 0xfffffff007ffa804: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa808
_n51_wifi_core_code_fffffff007ffa808:
// 0xfffffff007ffa808: add x9, x9, #0x387
adrp x9, L_n51_core_interface_string_fffffff007245387@PAGE
add x9, x9, L_n51_core_interface_string_fffffff007245387@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa80c
_n51_wifi_core_code_fffffff007ffa80c:
// 0xfffffff007ffa80c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffa810
_n51_wifi_core_code_fffffff007ffa810:
// 0xfffffff007ffa810: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa814
_n51_wifi_core_code_fffffff007ffa814:
// 0xfffffff007ffa814: add x1, x1, #0x3c5
adrp x1, L_n51_core_interface_string_fffffff0072453c5@PAGE
add x1, x1, L_n51_core_interface_string_fffffff0072453c5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa818
_n51_wifi_core_code_fffffff007ffa818:
// 0xfffffff007ffa818: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ffa81c
_n51_wifi_core_code_fffffff007ffa81c:
// 0xfffffff007ffa81c: b #0xfffffff007ffa740
b _n51_wifi_core_code_fffffff007ffa740
.globl _n51_wifi_core_code_fffffff007ffa820
_n51_wifi_core_code_fffffff007ffa820:
// 0xfffffff007ffa820: mov w9, #0x2d8e
mov w9, #0x2d8e
.globl _n51_wifi_core_code_fffffff007ffa824
_n51_wifi_core_code_fffffff007ffa824:
// 0xfffffff007ffa824: adrp x10, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa828
_n51_wifi_core_code_fffffff007ffa828:
// 0xfffffff007ffa828: add x10, x10, #0x387
adrp x10, L_n51_core_interface_string_fffffff007245387@PAGE
add x10, x10, L_n51_core_interface_string_fffffff007245387@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa82c
_n51_wifi_core_code_fffffff007ffa82c:
// 0xfffffff007ffa82c: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff007ffa830
_n51_wifi_core_code_fffffff007ffa830:
// 0xfffffff007ffa830: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa834
_n51_wifi_core_code_fffffff007ffa834:
// 0xfffffff007ffa834: add x1, x1, #0x2d7
adrp x1, L_n51_core_interface_string_fffffff0072452d7@PAGE
add x1, x1, L_n51_core_interface_string_fffffff0072452d7@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa838
_n51_wifi_core_code_fffffff007ffa838:
// 0xfffffff007ffa838: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff007ffa83c
_n51_wifi_core_code_fffffff007ffa83c:
// 0xfffffff007ffa83c: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ffa840
_n51_wifi_core_code_fffffff007ffa840:
// 0xfffffff007ffa840: ldr x0, [x20, #0x1ba0]
ldr x0, [x20, #7104]
.globl _n51_wifi_core_code_fffffff007ffa844
_n51_wifi_core_code_fffffff007ffa844:
// 0xfffffff007ffa844: b #0xfffffff007ffa4b4
b _n51_wifi_core_code_fffffff007ffa4b4
.globl _n51_wifi_core_code_fffffff007ffa848
_n51_wifi_core_code_fffffff007ffa848:
// 0xfffffff007ffa848: mov w8, #0x2d9c
mov w8, #0x2d9c
.globl _n51_wifi_core_code_fffffff007ffa84c
_n51_wifi_core_code_fffffff007ffa84c:
// 0xfffffff007ffa84c: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa850
_n51_wifi_core_code_fffffff007ffa850:
// 0xfffffff007ffa850: add x9, x9, #0x387
adrp x9, L_n51_core_interface_string_fffffff007245387@PAGE
add x9, x9, L_n51_core_interface_string_fffffff007245387@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa854
_n51_wifi_core_code_fffffff007ffa854:
// 0xfffffff007ffa854: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffa858
_n51_wifi_core_code_fffffff007ffa858:
// 0xfffffff007ffa858: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa85c
_n51_wifi_core_code_fffffff007ffa85c:
// 0xfffffff007ffa85c: add x1, x1, #0x399
adrp x1, L_n51_core_interface_string_fffffff007245399@PAGE
add x1, x1, L_n51_core_interface_string_fffffff007245399@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa860
_n51_wifi_core_code_fffffff007ffa860:
// 0xfffffff007ffa860: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ffa864
_n51_wifi_core_code_fffffff007ffa864:
// 0xfffffff007ffa864: b #0xfffffff007ffa780
b _n51_wifi_core_code_fffffff007ffa780
.globl _n51_wifi_core_code_fffffff007ffa868
_n51_wifi_core_code_fffffff007ffa868:
// 0xfffffff007ffa868: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffa86c
_n51_wifi_core_code_fffffff007ffa86c:
// 0xfffffff007ffa86c: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff007ffa870
_n51_wifi_core_code_fffffff007ffa870:
// 0xfffffff007ffa870: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ffa874
_n51_wifi_core_code_fffffff007ffa874:
// 0xfffffff007ffa874: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffa878
_n51_wifi_core_code_fffffff007ffa878:
// 0xfffffff007ffa878: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffa87c
_n51_wifi_core_code_fffffff007ffa87c:
// 0xfffffff007ffa87c: mov w8, #0x2d92
mov w8, #0x2d92
.globl _n51_wifi_core_code_fffffff007ffa880
_n51_wifi_core_code_fffffff007ffa880:
// 0xfffffff007ffa880: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa884
_n51_wifi_core_code_fffffff007ffa884:
// 0xfffffff007ffa884: add x9, x9, #0x387
adrp x9, L_n51_core_interface_string_fffffff007245387@PAGE
add x9, x9, L_n51_core_interface_string_fffffff007245387@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa888
_n51_wifi_core_code_fffffff007ffa888:
// 0xfffffff007ffa888: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ffa88c
_n51_wifi_core_code_fffffff007ffa88c:
// 0xfffffff007ffa88c: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ffa890
_n51_wifi_core_code_fffffff007ffa890:
// 0xfffffff007ffa890: adrp x1, #0xfffffff007242000
nop
.globl _n51_wifi_core_code_fffffff007ffa894
_n51_wifi_core_code_fffffff007ffa894:
// 0xfffffff007ffa894: add x1, x1, #0xea2
adrp x1, L_n51_core_interface_string_fffffff007242ea2@PAGE
add x1, x1, L_n51_core_interface_string_fffffff007242ea2@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa898
_n51_wifi_core_code_fffffff007ffa898:
// 0xfffffff007ffa898: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ffa89c
_n51_wifi_core_code_fffffff007ffa89c:
// 0xfffffff007ffa89c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ffa8a0
_n51_wifi_core_code_fffffff007ffa8a0:
// 0xfffffff007ffa8a0: b #0xfffffff007ffa4d0
b _n51_wifi_core_code_fffffff007ffa4d0
.globl _n51_wifi_core_code_fffffff007ffaa0c
_n51_wifi_core_code_fffffff007ffaa0c:
// 0xfffffff007ffaa0c: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ffaa10
_n51_wifi_core_code_fffffff007ffaa10:
// 0xfffffff007ffaa10: stp x26, x25, [sp, #0x30]
stp x26, x25, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffaa14
_n51_wifi_core_code_fffffff007ffaa14:
// 0xfffffff007ffaa14: stp x24, x23, [sp, #0x40]
stp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffaa18
_n51_wifi_core_code_fffffff007ffaa18:
// 0xfffffff007ffaa18: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffaa1c
_n51_wifi_core_code_fffffff007ffaa1c:
// 0xfffffff007ffaa1c: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffaa20
_n51_wifi_core_code_fffffff007ffaa20:
// 0xfffffff007ffaa20: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ffaa24
_n51_wifi_core_code_fffffff007ffaa24:
// 0xfffffff007ffaa24: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ffaa28
_n51_wifi_core_code_fffffff007ffaa28:
// 0xfffffff007ffaa28: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff007ffaa2c
_n51_wifi_core_code_fffffff007ffaa2c:
// 0xfffffff007ffaa2c: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff007ffaa30
_n51_wifi_core_code_fffffff007ffaa30:
// 0xfffffff007ffaa30: mov x24, x2
mov x24, x2
.globl _n51_wifi_core_code_fffffff007ffaa34
_n51_wifi_core_code_fffffff007ffaa34:
// 0xfffffff007ffaa34: mov x25, x1
mov x25, x1
.globl _n51_wifi_core_code_fffffff007ffaa38
_n51_wifi_core_code_fffffff007ffaa38:
// 0xfffffff007ffaa38: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007ffaa3c
_n51_wifi_core_code_fffffff007ffaa3c:
// 0xfffffff007ffaa3c: ldr x22, [x0, #0x1b98]
ldr x22, [x0, #7096]
.globl _n51_wifi_core_code_fffffff007ffaa40
_n51_wifi_core_code_fffffff007ffaa40:
// 0xfffffff007ffaa40: mov x1, x2
mov x1, x2
.globl _n51_wifi_core_code_fffffff007ffaa44
_n51_wifi_core_code_fffffff007ffaa44:
// 0xfffffff007ffaa44: bl #0xfffffff008018fe4
bl _n51_wifi_core_code_fffffff008018fe4
.globl _n51_wifi_core_code_fffffff007ffaa48
_n51_wifi_core_code_fffffff007ffaa48:
// 0xfffffff007ffaa48: cbz w0, #0xfffffff007ffaa84
cbz w0, _n51_wifi_core_code_fffffff007ffaa84
.globl _n51_wifi_core_code_fffffff007ffaa4c
_n51_wifi_core_code_fffffff007ffaa4c:
// 0xfffffff007ffaa4c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ffaa50
_n51_wifi_core_code_fffffff007ffaa50:
// 0xfffffff007ffaa50: ldr x19, [x21, #0x1db0]
ldr x19, [x21, #7632]
.globl _n51_wifi_core_code_fffffff007ffaa54
_n51_wifi_core_code_fffffff007ffaa54:
// 0xfffffff007ffaa54: ldr x8, [x19, #0x138]
ldr x8, [x19, #0x138]
.globl _n51_wifi_core_code_fffffff007ffaa58
_n51_wifi_core_code_fffffff007ffaa58:
// 0xfffffff007ffaa58: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffaa5c
_n51_wifi_core_code_fffffff007ffaa5c:
// 0xfffffff007ffaa5c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff007ffaa60
_n51_wifi_core_code_fffffff007ffaa60:
// 0xfffffff007ffaa60: b.ge #0xfffffff007ffb360
b.ge _n51_wifi_core_code_fffffff007ffb360
.globl _n51_wifi_core_code_fffffff007ffaa64
_n51_wifi_core_code_fffffff007ffaa64:
// 0xfffffff007ffaa64: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ffaa68
_n51_wifi_core_code_fffffff007ffaa68:
// 0xfffffff007ffaa68: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ffaa6c
_n51_wifi_core_code_fffffff007ffaa6c:
// 0xfffffff007ffaa6c: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffaa70
_n51_wifi_core_code_fffffff007ffaa70:
// 0xfffffff007ffaa70: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffaa74
_n51_wifi_core_code_fffffff007ffaa74:
// 0xfffffff007ffaa74: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffaa78
_n51_wifi_core_code_fffffff007ffaa78:
// 0xfffffff007ffaa78: ldp x26, x25, [sp, #0x30]
ldp x26, x25, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffaa7c
_n51_wifi_core_code_fffffff007ffaa7c:
// 0xfffffff007ffaa7c: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ffaa80
_n51_wifi_core_code_fffffff007ffaa80:
// 0xfffffff007ffaa80: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffaa84
_n51_wifi_core_code_fffffff007ffaa84:
// 0xfffffff007ffaa84: mov w8, #0x69c8
mov w8, #0x69c8
.globl _n51_wifi_core_code_fffffff007ffaa88
_n51_wifi_core_code_fffffff007ffaa88:
// 0xfffffff007ffaa88: movk w8, #0x8028, lsl #16
movk w8, #0x8028, lsl #16
.globl _n51_wifi_core_code_fffffff007ffaa8c
_n51_wifi_core_code_fffffff007ffaa8c:
// 0xfffffff007ffaa8c: cmp w25, w8
cmp w25, w8
.globl _n51_wifi_core_code_fffffff007ffaa90
_n51_wifi_core_code_fffffff007ffaa90:
// 0xfffffff007ffaa90: b.eq #0xfffffff007ffaae4
b.eq _n51_wifi_core_code_fffffff007ffaae4
.globl _n51_wifi_core_code_fffffff007ffaa94
_n51_wifi_core_code_fffffff007ffaa94:
// 0xfffffff007ffaa94: mov w8, #0x69c9
mov w8, #0x69c9
.globl _n51_wifi_core_code_fffffff007ffaa98
_n51_wifi_core_code_fffffff007ffaa98:
// 0xfffffff007ffaa98: movk w8, #0xc028, lsl #16
movk w8, #0xc028, lsl #16
.globl _n51_wifi_core_code_fffffff007ffaa9c
_n51_wifi_core_code_fffffff007ffaa9c:
// 0xfffffff007ffaa9c: mov w23, #0x66
mov w23, #0x66
.globl _n51_wifi_core_code_fffffff007ffaaa0
_n51_wifi_core_code_fffffff007ffaaa0:
// 0xfffffff007ffaaa0: cmp w25, w8
cmp w25, w8
.globl _n51_wifi_core_code_fffffff007ffaaa4
_n51_wifi_core_code_fffffff007ffaaa4:
// 0xfffffff007ffaaa4: b.ne #0xfffffff007ffaa64
b.ne _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffaaa8
_n51_wifi_core_code_fffffff007ffaaa8:
// 0xfffffff007ffaaa8: cmp w24, #0x65
cmp w24, #0x65
.globl _n51_wifi_core_code_fffffff007ffaaac
_n51_wifi_core_code_fffffff007ffaaac:
// 0xfffffff007ffaaac: b.le #0xfffffff007ffab1c
b.le _n51_wifi_core_code_fffffff007ffab1c
.globl _n51_wifi_core_code_fffffff007ffaab0
_n51_wifi_core_code_fffffff007ffaab0:
// 0xfffffff007ffaab0: cmp w24, #0x9a
cmp w24, #0x9a
.globl _n51_wifi_core_code_fffffff007ffaab4
_n51_wifi_core_code_fffffff007ffaab4:
// 0xfffffff007ffaab4: b.gt #0xfffffff007ffab7c
b.gt _n51_wifi_core_code_fffffff007ffab7c
.globl _n51_wifi_core_code_fffffff007ffaab8
_n51_wifi_core_code_fffffff007ffaab8:
// 0xfffffff007ffaab8: sub w8, w24, #0x66
sub w8, w24, #0x66
.globl _n51_wifi_core_code_fffffff007ffaabc
_n51_wifi_core_code_fffffff007ffaabc:
// 0xfffffff007ffaabc: cmp w8, #0x2b
cmp w8, #0x2b
.globl _n51_wifi_core_code_fffffff007ffaac0
_n51_wifi_core_code_fffffff007ffaac0:
// 0xfffffff007ffaac0: b.hi #0xfffffff007ffad14
b.hi _n51_wifi_core_code_fffffff007ffad14
.globl _n51_wifi_core_code_fffffff007ffaac4
_n51_wifi_core_code_fffffff007ffaac4:
// 0xfffffff007ffaac4: adr x9, #0xfffffff007ffb794
adrp x9, _n51_wifi_core_code_fffffff007ffb794@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffb794@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffaac8
_n51_wifi_core_code_fffffff007ffaac8:
// 0xfffffff007ffaac8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffaacc
_n51_wifi_core_code_fffffff007ffaacc:
// 0xfffffff007ffaacc: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffaad0
_n51_wifi_core_code_fffffff007ffaad0:
// 0xfffffff007ffaad0: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffaad4
_n51_wifi_core_code_fffffff007ffaad4:
// 0xfffffff007ffaad4: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffaad8
_n51_wifi_core_code_fffffff007ffaad8:
// 0xfffffff007ffaad8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffaadc
_n51_wifi_core_code_fffffff007ffaadc:
// 0xfffffff007ffaadc: ldr x3, [x8, #0x9e8]
ldr x3, [x8, #2616]
.globl _n51_wifi_core_code_fffffff007ffaae0
_n51_wifi_core_code_fffffff007ffaae0:
// 0xfffffff007ffaae0: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffaae4
_n51_wifi_core_code_fffffff007ffaae4:
// 0xfffffff007ffaae4: mov w23, #0x66
mov w23, #0x66
.globl _n51_wifi_core_code_fffffff007ffaae8
_n51_wifi_core_code_fffffff007ffaae8:
// 0xfffffff007ffaae8: cmp w24, #0x65
cmp w24, #0x65
.globl _n51_wifi_core_code_fffffff007ffaaec
_n51_wifi_core_code_fffffff007ffaaec:
// 0xfffffff007ffaaec: b.le #0xfffffff007ffab48
b.le _n51_wifi_core_code_fffffff007ffab48
.globl _n51_wifi_core_code_fffffff007ffaaf0
_n51_wifi_core_code_fffffff007ffaaf0:
// 0xfffffff007ffaaf0: sub w8, w24, #0x74
sub w8, w24, #0x74
.globl _n51_wifi_core_code_fffffff007ffaaf4
_n51_wifi_core_code_fffffff007ffaaf4:
// 0xfffffff007ffaaf4: cmp w8, #0x33
cmp w8, #0x33
.globl _n51_wifi_core_code_fffffff007ffaaf8
_n51_wifi_core_code_fffffff007ffaaf8:
// 0xfffffff007ffaaf8: b.hi #0xfffffff007ffabb0
b.hi _n51_wifi_core_code_fffffff007ffabb0
.globl _n51_wifi_core_code_fffffff007ffaafc
_n51_wifi_core_code_fffffff007ffaafc:
// 0xfffffff007ffaafc: adr x9, #0xfffffff007ffb570
adrp x9, _n51_wifi_core_code_fffffff007ffb570@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffb570@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffab00
_n51_wifi_core_code_fffffff007ffab00:
// 0xfffffff007ffab00: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffab04
_n51_wifi_core_code_fffffff007ffab04:
// 0xfffffff007ffab04: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffab08
_n51_wifi_core_code_fffffff007ffab08:
// 0xfffffff007ffab08: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffab0c
_n51_wifi_core_code_fffffff007ffab0c:
// 0xfffffff007ffab0c: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffab10
_n51_wifi_core_code_fffffff007ffab10:
// 0xfffffff007ffab10: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffab14
_n51_wifi_core_code_fffffff007ffab14:
// 0xfffffff007ffab14: ldr x2, [x8, #0x7b0]
ldr x2, [x8, #1984]
.globl _n51_wifi_core_code_fffffff007ffab18
_n51_wifi_core_code_fffffff007ffab18:
// 0xfffffff007ffab18: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffab1c
_n51_wifi_core_code_fffffff007ffab1c:
// 0xfffffff007ffab1c: sub w8, w24, #1
sub w8, w24, #1
.globl _n51_wifi_core_code_fffffff007ffab20
_n51_wifi_core_code_fffffff007ffab20:
// 0xfffffff007ffab20: cmp w8, #0x32
cmp w8, #0x32
.globl _n51_wifi_core_code_fffffff007ffab24
_n51_wifi_core_code_fffffff007ffab24:
// 0xfffffff007ffab24: b.hi #0xfffffff007ffac30
b.hi _n51_wifi_core_code_fffffff007ffac30
.globl _n51_wifi_core_code_fffffff007ffab28
_n51_wifi_core_code_fffffff007ffab28:
// 0xfffffff007ffab28: adr x9, #0xfffffff007ffb6a4
adrp x9, _n51_wifi_core_code_fffffff007ffb6a4@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffb6a4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffab2c
_n51_wifi_core_code_fffffff007ffab2c:
// 0xfffffff007ffab2c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffab30
_n51_wifi_core_code_fffffff007ffab30:
// 0xfffffff007ffab30: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffab34
_n51_wifi_core_code_fffffff007ffab34:
// 0xfffffff007ffab34: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffab38
_n51_wifi_core_code_fffffff007ffab38:
// 0xfffffff007ffab38: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffab3c
_n51_wifi_core_code_fffffff007ffab3c:
// 0xfffffff007ffab3c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffab40
_n51_wifi_core_code_fffffff007ffab40:
// 0xfffffff007ffab40: ldr x2, [x8, #0x600]
ldr x2, [x8, #1552]
.globl _n51_wifi_core_code_fffffff007ffab44
_n51_wifi_core_code_fffffff007ffab44:
// 0xfffffff007ffab44: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffab48
_n51_wifi_core_code_fffffff007ffab48:
// 0xfffffff007ffab48: cmp w24, #0x2d
cmp w24, #0x2d
.globl _n51_wifi_core_code_fffffff007ffab4c
_n51_wifi_core_code_fffffff007ffab4c:
// 0xfffffff007ffab4c: b.gt #0xfffffff007ffabdc
b.gt _n51_wifi_core_code_fffffff007ffabdc
.globl _n51_wifi_core_code_fffffff007ffab50
_n51_wifi_core_code_fffffff007ffab50:
// 0xfffffff007ffab50: sub w8, w24, #1
sub w8, w24, #1
.globl _n51_wifi_core_code_fffffff007ffab54
_n51_wifi_core_code_fffffff007ffab54:
// 0xfffffff007ffab54: cmp w8, #0x1c
cmp w8, #0x1c
.globl _n51_wifi_core_code_fffffff007ffab58
_n51_wifi_core_code_fffffff007ffab58:
// 0xfffffff007ffab58: b.hi #0xfffffff007ffaa64
b.hi _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffab5c
_n51_wifi_core_code_fffffff007ffab5c:
// 0xfffffff007ffab5c: adr x9, #0xfffffff007ffb4a4
adrp x9, _n51_wifi_core_code_fffffff007ffb4a4@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffb4a4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffab60
_n51_wifi_core_code_fffffff007ffab60:
// 0xfffffff007ffab60: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffab64
_n51_wifi_core_code_fffffff007ffab64:
// 0xfffffff007ffab64: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffab68
_n51_wifi_core_code_fffffff007ffab68:
// 0xfffffff007ffab68: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffab6c
_n51_wifi_core_code_fffffff007ffab6c:
// 0xfffffff007ffab6c: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffab70
_n51_wifi_core_code_fffffff007ffab70:
// 0xfffffff007ffab70: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffab74
_n51_wifi_core_code_fffffff007ffab74:
// 0xfffffff007ffab74: ldr x2, [x8, #0x760]
ldr x2, [x8, #1904]
.globl _n51_wifi_core_code_fffffff007ffab78
_n51_wifi_core_code_fffffff007ffab78:
// 0xfffffff007ffab78: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffab7c
_n51_wifi_core_code_fffffff007ffab7c:
// 0xfffffff007ffab7c: cmp w24, #0xdb
cmp w24, #0xdb
.globl _n51_wifi_core_code_fffffff007ffab80
_n51_wifi_core_code_fffffff007ffab80:
// 0xfffffff007ffab80: b.gt #0xfffffff007ffac08
b.gt _n51_wifi_core_code_fffffff007ffac08
.globl _n51_wifi_core_code_fffffff007ffab84
_n51_wifi_core_code_fffffff007ffab84:
// 0xfffffff007ffab84: sub w8, w24, #0xcd
sub w8, w24, #0xcd
.globl _n51_wifi_core_code_fffffff007ffab88
_n51_wifi_core_code_fffffff007ffab88:
// 0xfffffff007ffab88: cmp w8, #9
cmp w8, #9
.globl _n51_wifi_core_code_fffffff007ffab8c
_n51_wifi_core_code_fffffff007ffab8c:
// 0xfffffff007ffab8c: b.hi #0xfffffff007ffac5c
b.hi _n51_wifi_core_code_fffffff007ffac5c
.globl _n51_wifi_core_code_fffffff007ffab90
_n51_wifi_core_code_fffffff007ffab90:
// 0xfffffff007ffab90: adr x9, #0xfffffff007ffb844
adrp x9, _n51_wifi_core_code_fffffff007ffb844@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffb844@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffab94
_n51_wifi_core_code_fffffff007ffab94:
// 0xfffffff007ffab94: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffab98
_n51_wifi_core_code_fffffff007ffab98:
// 0xfffffff007ffab98: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffab9c
_n51_wifi_core_code_fffffff007ffab9c:
// 0xfffffff007ffab9c: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffaba0
_n51_wifi_core_code_fffffff007ffaba0:
// 0xfffffff007ffaba0: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffaba4
_n51_wifi_core_code_fffffff007ffaba4:
// 0xfffffff007ffaba4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaba8
_n51_wifi_core_code_fffffff007ffaba8:
// 0xfffffff007ffaba8: ldr x2, [x8, #0x6c0]
ldr x2, [x8, #1744]
.globl _n51_wifi_core_code_fffffff007ffabac
_n51_wifi_core_code_fffffff007ffabac:
// 0xfffffff007ffabac: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffabb0
_n51_wifi_core_code_fffffff007ffabb0:
// 0xfffffff007ffabb0: sub w8, w24, #0xcd
sub w8, w24, #0xcd
.globl _n51_wifi_core_code_fffffff007ffabb4
_n51_wifi_core_code_fffffff007ffabb4:
// 0xfffffff007ffabb4: cmp w8, #0x18
cmp w8, #0x18
.globl _n51_wifi_core_code_fffffff007ffabb8
_n51_wifi_core_code_fffffff007ffabb8:
// 0xfffffff007ffabb8: b.hi #0xfffffff007ffad00
b.hi _n51_wifi_core_code_fffffff007ffad00
.globl _n51_wifi_core_code_fffffff007ffabbc
_n51_wifi_core_code_fffffff007ffabbc:
// 0xfffffff007ffabbc: adr x9, #0xfffffff007ffb640
adrp x9, _n51_wifi_core_code_fffffff007ffb640@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffb640@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffabc0
_n51_wifi_core_code_fffffff007ffabc0:
// 0xfffffff007ffabc0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffabc4
_n51_wifi_core_code_fffffff007ffabc4:
// 0xfffffff007ffabc4: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffabc8
_n51_wifi_core_code_fffffff007ffabc8:
// 0xfffffff007ffabc8: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffabcc
_n51_wifi_core_code_fffffff007ffabcc:
// 0xfffffff007ffabcc: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffabd0
_n51_wifi_core_code_fffffff007ffabd0:
// 0xfffffff007ffabd0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffabd4
_n51_wifi_core_code_fffffff007ffabd4:
// 0xfffffff007ffabd4: ldr x2, [x8, #0x800]
ldr x2, [x8, #2064]
.globl _n51_wifi_core_code_fffffff007ffabd8
_n51_wifi_core_code_fffffff007ffabd8:
// 0xfffffff007ffabd8: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffabdc
_n51_wifi_core_code_fffffff007ffabdc:
// 0xfffffff007ffabdc: sub w8, w24, #0x46
sub w8, w24, #0x46
.globl _n51_wifi_core_code_fffffff007ffabe0
_n51_wifi_core_code_fffffff007ffabe0:
// 0xfffffff007ffabe0: cmp w8, #0x15
cmp w8, #0x15
.globl _n51_wifi_core_code_fffffff007ffabe4
_n51_wifi_core_code_fffffff007ffabe4:
// 0xfffffff007ffabe4: b.hi #0xfffffff007ffac94
b.hi _n51_wifi_core_code_fffffff007ffac94
.globl _n51_wifi_core_code_fffffff007ffabe8
_n51_wifi_core_code_fffffff007ffabe8:
// 0xfffffff007ffabe8: adr x9, #0xfffffff007ffb518
adrp x9, _n51_wifi_core_code_fffffff007ffb518@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffb518@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffabec
_n51_wifi_core_code_fffffff007ffabec:
// 0xfffffff007ffabec: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffabf0
_n51_wifi_core_code_fffffff007ffabf0:
// 0xfffffff007ffabf0: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffabf4
_n51_wifi_core_code_fffffff007ffabf4:
// 0xfffffff007ffabf4: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffabf8
_n51_wifi_core_code_fffffff007ffabf8:
// 0xfffffff007ffabf8: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffabfc
_n51_wifi_core_code_fffffff007ffabfc:
// 0xfffffff007ffabfc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffac00
_n51_wifi_core_code_fffffff007ffac00:
// 0xfffffff007ffac00: ldr x2, [x8, #0x790]
ldr x2, [x8, #1952]
.globl _n51_wifi_core_code_fffffff007ffac04
_n51_wifi_core_code_fffffff007ffac04:
// 0xfffffff007ffac04: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffac08
_n51_wifi_core_code_fffffff007ffac08:
// 0xfffffff007ffac08: cmp w24, #0xf6
cmp w24, #0xf6
.globl _n51_wifi_core_code_fffffff007ffac0c
_n51_wifi_core_code_fffffff007ffac0c:
// 0xfffffff007ffac0c: b.gt #0xfffffff007ffac78
b.gt _n51_wifi_core_code_fffffff007ffac78
.globl _n51_wifi_core_code_fffffff007ffac10
_n51_wifi_core_code_fffffff007ffac10:
// 0xfffffff007ffac10: cmp w24, #0xdc
cmp w24, #0xdc
.globl _n51_wifi_core_code_fffffff007ffac14
_n51_wifi_core_code_fffffff007ffac14:
// 0xfffffff007ffac14: b.eq #0xfffffff007fface4
b.eq _n51_wifi_core_code_fffffff007fface4
.globl _n51_wifi_core_code_fffffff007ffac18
_n51_wifi_core_code_fffffff007ffac18:
// 0xfffffff007ffac18: cmp w24, #0xe2
cmp w24, #0xe2
.globl _n51_wifi_core_code_fffffff007ffac1c
_n51_wifi_core_code_fffffff007ffac1c:
// 0xfffffff007ffac1c: b.ne #0xfffffff007ffaa64
b.ne _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffac20
_n51_wifi_core_code_fffffff007ffac20:
// 0xfffffff007ffac20: cbz x20, #0xfffffff007ffb40c
cbz x20, _n51_wifi_core_code_fffffff007ffb40c
.globl _n51_wifi_core_code_fffffff007ffac24
_n51_wifi_core_code_fffffff007ffac24:
// 0xfffffff007ffac24: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffac28
_n51_wifi_core_code_fffffff007ffac28:
// 0xfffffff007ffac28: ldr x2, [x8, #0x860]
ldr x2, [x8, #2160]
.globl _n51_wifi_core_code_fffffff007ffac2c
_n51_wifi_core_code_fffffff007ffac2c:
// 0xfffffff007ffac2c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffac30
_n51_wifi_core_code_fffffff007ffac30:
// 0xfffffff007ffac30: sub w8, w24, #0x46
sub w8, w24, #0x46
.globl _n51_wifi_core_code_fffffff007ffac34
_n51_wifi_core_code_fffffff007ffac34:
// 0xfffffff007ffac34: cmp w8, #8
cmp w8, #8
.globl _n51_wifi_core_code_fffffff007ffac38
_n51_wifi_core_code_fffffff007ffac38:
// 0xfffffff007ffac38: b.hi #0xfffffff007ffaa64
b.hi _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffac3c
_n51_wifi_core_code_fffffff007ffac3c:
// 0xfffffff007ffac3c: adr x9, #0xfffffff007ffb770
adrp x9, _n51_wifi_core_code_fffffff007ffb770@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007ffb770@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffac40
_n51_wifi_core_code_fffffff007ffac40:
// 0xfffffff007ffac40: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffac44
_n51_wifi_core_code_fffffff007ffac44:
// 0xfffffff007ffac44: ldrsw x8, [x9, x8, lsl #2]
ldrsw x8, [x9, x8, lsl #2]
.globl _n51_wifi_core_code_fffffff007ffac48
_n51_wifi_core_code_fffffff007ffac48:
// 0xfffffff007ffac48: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff007ffac4c
_n51_wifi_core_code_fffffff007ffac4c:
// 0xfffffff007ffac4c: br x8
br x8
.globl _n51_wifi_core_code_fffffff007ffac50
_n51_wifi_core_code_fffffff007ffac50:
// 0xfffffff007ffac50: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffac54
_n51_wifi_core_code_fffffff007ffac54:
// 0xfffffff007ffac54: ldr x3, [x8, #0xa18]
ldr x3, [x8, #2664]
.globl _n51_wifi_core_code_fffffff007ffac58
_n51_wifi_core_code_fffffff007ffac58:
// 0xfffffff007ffac58: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffac5c
_n51_wifi_core_code_fffffff007ffac5c:
// 0xfffffff007ffac5c: cmp w24, #0x9b
cmp w24, #0x9b
.globl _n51_wifi_core_code_fffffff007ffac60
_n51_wifi_core_code_fffffff007ffac60:
// 0xfffffff007ffac60: b.eq #0xfffffff007ffad28
b.eq _n51_wifi_core_code_fffffff007ffad28
.globl _n51_wifi_core_code_fffffff007ffac64
_n51_wifi_core_code_fffffff007ffac64:
// 0xfffffff007ffac64: cmp w24, #0x9e
cmp w24, #0x9e
.globl _n51_wifi_core_code_fffffff007ffac68
_n51_wifi_core_code_fffffff007ffac68:
// 0xfffffff007ffac68: b.ne #0xfffffff007ffaa64
b.ne _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffac6c
_n51_wifi_core_code_fffffff007ffac6c:
// 0xfffffff007ffac6c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffac70
_n51_wifi_core_code_fffffff007ffac70:
// 0xfffffff007ffac70: ldr x2, [x8, #0x6e0]
ldr x2, [x8, #1776]
.globl _n51_wifi_core_code_fffffff007ffac74
_n51_wifi_core_code_fffffff007ffac74:
// 0xfffffff007ffac74: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffac78
_n51_wifi_core_code_fffffff007ffac78:
// 0xfffffff007ffac78: cmp w24, #0xf7
cmp w24, #0xf7
.globl _n51_wifi_core_code_fffffff007ffac7c
_n51_wifi_core_code_fffffff007ffac7c:
// 0xfffffff007ffac7c: b.eq #0xfffffff007ffacf0
b.eq _n51_wifi_core_code_fffffff007ffacf0
.globl _n51_wifi_core_code_fffffff007ffac80
_n51_wifi_core_code_fffffff007ffac80:
// 0xfffffff007ffac80: cmp w24, #0xfe
cmp w24, #0xfe
.globl _n51_wifi_core_code_fffffff007ffac84
_n51_wifi_core_code_fffffff007ffac84:
// 0xfffffff007ffac84: b.ne #0xfffffff007ffaa64
b.ne _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffac88
_n51_wifi_core_code_fffffff007ffac88:
// 0xfffffff007ffac88: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffac8c
_n51_wifi_core_code_fffffff007ffac8c:
// 0xfffffff007ffac8c: ldr x3, [x8, #0xa08]
ldr x3, [x8, #2648]
.globl _n51_wifi_core_code_fffffff007ffac90
_n51_wifi_core_code_fffffff007ffac90:
// 0xfffffff007ffac90: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffac94
_n51_wifi_core_code_fffffff007ffac94:
// 0xfffffff007ffac94: cmp w24, #0x2e
cmp w24, #0x2e
.globl _n51_wifi_core_code_fffffff007ffac98
_n51_wifi_core_code_fffffff007ffac98:
// 0xfffffff007ffac98: b.eq #0xfffffff007ffb0f8
b.eq _n51_wifi_core_code_fffffff007ffb0f8
.globl _n51_wifi_core_code_fffffff007ffac9c
_n51_wifi_core_code_fffffff007ffac9c:
// 0xfffffff007ffac9c: cmp w24, #0x2f
cmp w24, #0x2f
.globl _n51_wifi_core_code_fffffff007ffaca0
_n51_wifi_core_code_fffffff007ffaca0:
// 0xfffffff007ffaca0: b.ne #0xfffffff007ffaa64
b.ne _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffaca4
_n51_wifi_core_code_fffffff007ffaca4:
// 0xfffffff007ffaca4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffaca8
_n51_wifi_core_code_fffffff007ffaca8:
// 0xfffffff007ffaca8: ldr x3, [x8, #0xa88]
ldr x3, [x8, #2776]
.globl _n51_wifi_core_code_fffffff007ffacac
_n51_wifi_core_code_fffffff007ffacac:
// 0xfffffff007ffacac: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffacb0
_n51_wifi_core_code_fffffff007ffacb0:
// 0xfffffff007ffacb0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffacb4
_n51_wifi_core_code_fffffff007ffacb4:
// 0xfffffff007ffacb4: ldr x2, [x8, #0xa70]
ldr x2, [x8, #2752]
.globl _n51_wifi_core_code_fffffff007ffacb8
_n51_wifi_core_code_fffffff007ffacb8:
// 0xfffffff007ffacb8: b #0xfffffff007ffb2c8
b _n51_wifi_core_code_fffffff007ffb2c8
.globl _n51_wifi_core_code_fffffff007ffacbc
_n51_wifi_core_code_fffffff007ffacbc:
// 0xfffffff007ffacbc: cbz x20, #0xfffffff007ffb40c
cbz x20, _n51_wifi_core_code_fffffff007ffb40c
.globl _n51_wifi_core_code_fffffff007ffacc0
_n51_wifi_core_code_fffffff007ffacc0:
// 0xfffffff007ffacc0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffacc4
_n51_wifi_core_code_fffffff007ffacc4:
// 0xfffffff007ffacc4: ldr x2, [x8, #0x6c8]
ldr x2, [x8, #1752]
.globl _n51_wifi_core_code_fffffff007ffacc8
_n51_wifi_core_code_fffffff007ffacc8:
// 0xfffffff007ffacc8: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaccc
_n51_wifi_core_code_fffffff007ffaccc:
// 0xfffffff007ffaccc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffacd0
_n51_wifi_core_code_fffffff007ffacd0:
// 0xfffffff007ffacd0: ldr x2, [x8, #0x6b0]
ldr x2, [x8, #1728]
.globl _n51_wifi_core_code_fffffff007ffacd4
_n51_wifi_core_code_fffffff007ffacd4:
// 0xfffffff007ffacd4: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffacd8
_n51_wifi_core_code_fffffff007ffacd8:
// 0xfffffff007ffacd8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffacdc
_n51_wifi_core_code_fffffff007ffacdc:
// 0xfffffff007ffacdc: ldr x2, [x8, #0xa48]
ldr x2, [x8, #2712]
.globl _n51_wifi_core_code_fffffff007fface0
_n51_wifi_core_code_fffffff007fface0:
// 0xfffffff007fface0: b #0xfffffff007ffb2c8
b _n51_wifi_core_code_fffffff007ffb2c8
.globl _n51_wifi_core_code_fffffff007fface4
_n51_wifi_core_code_fffffff007fface4:
// 0xfffffff007fface4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007fface8
_n51_wifi_core_code_fffffff007fface8:
// 0xfffffff007fface8: ldr x2, [x8, #0x838]
ldr x2, [x8, #2120]
.globl _n51_wifi_core_code_fffffff007ffacec
_n51_wifi_core_code_fffffff007ffacec:
// 0xfffffff007ffacec: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffacf0
_n51_wifi_core_code_fffffff007ffacf0:
// 0xfffffff007ffacf0: cbz x20, #0xfffffff007ffb40c
cbz x20, _n51_wifi_core_code_fffffff007ffb40c
.globl _n51_wifi_core_code_fffffff007ffacf4
_n51_wifi_core_code_fffffff007ffacf4:
// 0xfffffff007ffacf4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffacf8
_n51_wifi_core_code_fffffff007ffacf8:
// 0xfffffff007ffacf8: ldr x2, [x8, #0x6d0]
ldr x2, [x8, #1760]
.globl _n51_wifi_core_code_fffffff007ffacfc
_n51_wifi_core_code_fffffff007ffacfc:
// 0xfffffff007ffacfc: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffad00
_n51_wifi_core_code_fffffff007ffad00:
// 0xfffffff007ffad00: cmp w24, #0x66
cmp w24, #0x66
.globl _n51_wifi_core_code_fffffff007ffad04
_n51_wifi_core_code_fffffff007ffad04:
// 0xfffffff007ffad04: b.ne #0xfffffff007ffaa64
b.ne _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffad08
_n51_wifi_core_code_fffffff007ffad08:
// 0xfffffff007ffad08: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffad0c
_n51_wifi_core_code_fffffff007ffad0c:
// 0xfffffff007ffad0c: ldr x3, [x8, #0xb10]
ldr x3, [x8, #2912]
.globl _n51_wifi_core_code_fffffff007ffad10
_n51_wifi_core_code_fffffff007ffad10:
// 0xfffffff007ffad10: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffad14
_n51_wifi_core_code_fffffff007ffad14:
// 0xfffffff007ffad14: cmp w24, #0x9a
cmp w24, #0x9a
.globl _n51_wifi_core_code_fffffff007ffad18
_n51_wifi_core_code_fffffff007ffad18:
// 0xfffffff007ffad18: b.ne #0xfffffff007ffaa64
b.ne _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffad1c
_n51_wifi_core_code_fffffff007ffad1c:
// 0xfffffff007ffad1c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffad20
_n51_wifi_core_code_fffffff007ffad20:
// 0xfffffff007ffad20: ldr x2, [x8, #0xa38]
ldr x2, [x8, #2696]
.globl _n51_wifi_core_code_fffffff007ffad24
_n51_wifi_core_code_fffffff007ffad24:
// 0xfffffff007ffad24: b #0xfffffff007ffb2c8
b _n51_wifi_core_code_fffffff007ffb2c8
.globl _n51_wifi_core_code_fffffff007ffad28
_n51_wifi_core_code_fffffff007ffad28:
// 0xfffffff007ffad28: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffad2c
_n51_wifi_core_code_fffffff007ffad2c:
// 0xfffffff007ffad2c: ldr x2, [x8, #0x6a8]
ldr x2, [x8, #1720]
.globl _n51_wifi_core_code_fffffff007ffad30
_n51_wifi_core_code_fffffff007ffad30:
// 0xfffffff007ffad30: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffad34
_n51_wifi_core_code_fffffff007ffad34:
// 0xfffffff007ffad34: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffad38
_n51_wifi_core_code_fffffff007ffad38:
// 0xfffffff007ffad38: ldr x3, [x8, #0x9b8]
ldr x3, [x8, #2568]
.globl _n51_wifi_core_code_fffffff007ffad3c
_n51_wifi_core_code_fffffff007ffad3c:
// 0xfffffff007ffad3c: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffad40
_n51_wifi_core_code_fffffff007ffad40:
// 0xfffffff007ffad40: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffad44
_n51_wifi_core_code_fffffff007ffad44:
// 0xfffffff007ffad44: ldr x2, [x8, #0x608]
ldr x2, [x8, #1560]
.globl _n51_wifi_core_code_fffffff007ffad48
_n51_wifi_core_code_fffffff007ffad48:
// 0xfffffff007ffad48: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffad4c
_n51_wifi_core_code_fffffff007ffad4c:
// 0xfffffff007ffad4c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffad50
_n51_wifi_core_code_fffffff007ffad50:
// 0xfffffff007ffad50: ldr x3, [x8, #0x9b0]
ldr x3, [x8, #2560]
.globl _n51_wifi_core_code_fffffff007ffad54
_n51_wifi_core_code_fffffff007ffad54:
// 0xfffffff007ffad54: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffad58
_n51_wifi_core_code_fffffff007ffad58:
// 0xfffffff007ffad58: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffad5c
_n51_wifi_core_code_fffffff007ffad5c:
// 0xfffffff007ffad5c: ldr x3, [x8, #0x9d8]
ldr x3, [x8, #2600]
.globl _n51_wifi_core_code_fffffff007ffad60
_n51_wifi_core_code_fffffff007ffad60:
// 0xfffffff007ffad60: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffad64
_n51_wifi_core_code_fffffff007ffad64:
// 0xfffffff007ffad64: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffad68
_n51_wifi_core_code_fffffff007ffad68:
// 0xfffffff007ffad68: ldr x3, [x8, #0x988]
ldr x3, [x8, #2520]
.globl _n51_wifi_core_code_fffffff007ffad6c
_n51_wifi_core_code_fffffff007ffad6c:
// 0xfffffff007ffad6c: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffad70
_n51_wifi_core_code_fffffff007ffad70:
// 0xfffffff007ffad70: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffad74
_n51_wifi_core_code_fffffff007ffad74:
// 0xfffffff007ffad74: ldr x2, [x8, #0x5f8]
ldr x2, [x8, #1544]
.globl _n51_wifi_core_code_fffffff007ffad78
_n51_wifi_core_code_fffffff007ffad78:
// 0xfffffff007ffad78: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffad7c
_n51_wifi_core_code_fffffff007ffad7c:
// 0xfffffff007ffad7c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffad80
_n51_wifi_core_code_fffffff007ffad80:
// 0xfffffff007ffad80: ldr x3, [x8, #0x970]
ldr x3, [x8, #2496]
.globl _n51_wifi_core_code_fffffff007ffad84
_n51_wifi_core_code_fffffff007ffad84:
// 0xfffffff007ffad84: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffad88
_n51_wifi_core_code_fffffff007ffad88:
// 0xfffffff007ffad88: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffad8c
_n51_wifi_core_code_fffffff007ffad8c:
// 0xfffffff007ffad8c: ldr x3, [x8, #0x940]
ldr x3, [x8, #2448]
.globl _n51_wifi_core_code_fffffff007ffad90
_n51_wifi_core_code_fffffff007ffad90:
// 0xfffffff007ffad90: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffad94
_n51_wifi_core_code_fffffff007ffad94:
// 0xfffffff007ffad94: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffad98
_n51_wifi_core_code_fffffff007ffad98:
// 0xfffffff007ffad98: ldr x2, [x8, #0x610]
ldr x2, [x8, #1568]
.globl _n51_wifi_core_code_fffffff007ffad9c
_n51_wifi_core_code_fffffff007ffad9c:
// 0xfffffff007ffad9c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffada0
_n51_wifi_core_code_fffffff007ffada0:
// 0xfffffff007ffada0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffada4
_n51_wifi_core_code_fffffff007ffada4:
// 0xfffffff007ffada4: ldr x2, [x8, #0x640]
ldr x2, [x8, #1616]
.globl _n51_wifi_core_code_fffffff007ffada8
_n51_wifi_core_code_fffffff007ffada8:
// 0xfffffff007ffada8: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffadac
_n51_wifi_core_code_fffffff007ffadac:
// 0xfffffff007ffadac: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffadb0
_n51_wifi_core_code_fffffff007ffadb0:
// 0xfffffff007ffadb0: ldr x3, [x8, #0x958]
ldr x3, [x8, #2472]
.globl _n51_wifi_core_code_fffffff007ffadb4
_n51_wifi_core_code_fffffff007ffadb4:
// 0xfffffff007ffadb4: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffadb8
_n51_wifi_core_code_fffffff007ffadb8:
// 0xfffffff007ffadb8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffadbc
_n51_wifi_core_code_fffffff007ffadbc:
// 0xfffffff007ffadbc: ldr x3, [x8, #0x960]
ldr x3, [x8, #2480]
.globl _n51_wifi_core_code_fffffff007ffadc0
_n51_wifi_core_code_fffffff007ffadc0:
// 0xfffffff007ffadc0: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffadc4
_n51_wifi_core_code_fffffff007ffadc4:
// 0xfffffff007ffadc4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffadc8
_n51_wifi_core_code_fffffff007ffadc8:
// 0xfffffff007ffadc8: ldr x3, [x8, #0x968]
ldr x3, [x8, #2488]
.globl _n51_wifi_core_code_fffffff007ffadcc
_n51_wifi_core_code_fffffff007ffadcc:
// 0xfffffff007ffadcc: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffadd0
_n51_wifi_core_code_fffffff007ffadd0:
// 0xfffffff007ffadd0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffadd4
_n51_wifi_core_code_fffffff007ffadd4:
// 0xfffffff007ffadd4: ldr x3, [x8, #0x990]
ldr x3, [x8, #2528]
.globl _n51_wifi_core_code_fffffff007ffadd8
_n51_wifi_core_code_fffffff007ffadd8:
// 0xfffffff007ffadd8: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffaddc
_n51_wifi_core_code_fffffff007ffaddc:
// 0xfffffff007ffaddc: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffade0
_n51_wifi_core_code_fffffff007ffade0:
// 0xfffffff007ffade0: ldr x3, [x8, #0xa00]
ldr x3, [x8, #2640]
.globl _n51_wifi_core_code_fffffff007ffade4
_n51_wifi_core_code_fffffff007ffade4:
// 0xfffffff007ffade4: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffade8
_n51_wifi_core_code_fffffff007ffade8:
// 0xfffffff007ffade8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffadec
_n51_wifi_core_code_fffffff007ffadec:
// 0xfffffff007ffadec: ldr x3, [x8, #0x980]
ldr x3, [x8, #2512]
.globl _n51_wifi_core_code_fffffff007ffadf0
_n51_wifi_core_code_fffffff007ffadf0:
// 0xfffffff007ffadf0: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffadf4
_n51_wifi_core_code_fffffff007ffadf4:
// 0xfffffff007ffadf4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffadf8
_n51_wifi_core_code_fffffff007ffadf8:
// 0xfffffff007ffadf8: ldr x3, [x8, #0x998]
ldr x3, [x8, #2536]
.globl _n51_wifi_core_code_fffffff007ffadfc
_n51_wifi_core_code_fffffff007ffadfc:
// 0xfffffff007ffadfc: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffae00
_n51_wifi_core_code_fffffff007ffae00:
// 0xfffffff007ffae00: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffae04
_n51_wifi_core_code_fffffff007ffae04:
// 0xfffffff007ffae04: ldr x2, [x8, #0x658]
ldr x2, [x8, #1640]
.globl _n51_wifi_core_code_fffffff007ffae08
_n51_wifi_core_code_fffffff007ffae08:
// 0xfffffff007ffae08: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffae0c
_n51_wifi_core_code_fffffff007ffae0c:
// 0xfffffff007ffae0c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffae10
_n51_wifi_core_code_fffffff007ffae10:
// 0xfffffff007ffae10: ldr x3, [x8, #0x918]
ldr x3, [x8, #2408]
.globl _n51_wifi_core_code_fffffff007ffae14
_n51_wifi_core_code_fffffff007ffae14:
// 0xfffffff007ffae14: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffae18
_n51_wifi_core_code_fffffff007ffae18:
// 0xfffffff007ffae18: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffae1c
_n51_wifi_core_code_fffffff007ffae1c:
// 0xfffffff007ffae1c: ldr x3, [x8, #0xa10]
ldr x3, [x8, #2656]
.globl _n51_wifi_core_code_fffffff007ffae20
_n51_wifi_core_code_fffffff007ffae20:
// 0xfffffff007ffae20: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffae24
_n51_wifi_core_code_fffffff007ffae24:
// 0xfffffff007ffae24: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffae28
_n51_wifi_core_code_fffffff007ffae28:
// 0xfffffff007ffae28: ldr x3, [x8, #0x9c0]
ldr x3, [x8, #2576]
.globl _n51_wifi_core_code_fffffff007ffae2c
_n51_wifi_core_code_fffffff007ffae2c:
// 0xfffffff007ffae2c: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffae30
_n51_wifi_core_code_fffffff007ffae30:
// 0xfffffff007ffae30: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffae34
_n51_wifi_core_code_fffffff007ffae34:
// 0xfffffff007ffae34: ldr x3, [x8, #0x978]
ldr x3, [x8, #2504]
.globl _n51_wifi_core_code_fffffff007ffae38
_n51_wifi_core_code_fffffff007ffae38:
// 0xfffffff007ffae38: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffae3c
_n51_wifi_core_code_fffffff007ffae3c:
// 0xfffffff007ffae3c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffae40
_n51_wifi_core_code_fffffff007ffae40:
// 0xfffffff007ffae40: ldr x2, [x8, #0xa60]
ldr x2, [x8, #2736]
.globl _n51_wifi_core_code_fffffff007ffae44
_n51_wifi_core_code_fffffff007ffae44:
// 0xfffffff007ffae44: b #0xfffffff007ffb2c8
b _n51_wifi_core_code_fffffff007ffb2c8
.globl _n51_wifi_core_code_fffffff007ffae48
_n51_wifi_core_code_fffffff007ffae48:
// 0xfffffff007ffae48: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffae4c
_n51_wifi_core_code_fffffff007ffae4c:
// 0xfffffff007ffae4c: ldr x3, [x8, #0x9e0]
ldr x3, [x8, #2608]
.globl _n51_wifi_core_code_fffffff007ffae50
_n51_wifi_core_code_fffffff007ffae50:
// 0xfffffff007ffae50: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffae54
_n51_wifi_core_code_fffffff007ffae54:
// 0xfffffff007ffae54: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffae58
_n51_wifi_core_code_fffffff007ffae58:
// 0xfffffff007ffae58: ldr x2, [x8, #0x648]
ldr x2, [x8, #1624]
.globl _n51_wifi_core_code_fffffff007ffae5c
_n51_wifi_core_code_fffffff007ffae5c:
// 0xfffffff007ffae5c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffae60
_n51_wifi_core_code_fffffff007ffae60:
// 0xfffffff007ffae60: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffae64
_n51_wifi_core_code_fffffff007ffae64:
// 0xfffffff007ffae64: ldr x2, [x8, #0x650]
ldr x2, [x8, #1632]
.globl _n51_wifi_core_code_fffffff007ffae68
_n51_wifi_core_code_fffffff007ffae68:
// 0xfffffff007ffae68: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffae6c
_n51_wifi_core_code_fffffff007ffae6c:
// 0xfffffff007ffae6c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffae70
_n51_wifi_core_code_fffffff007ffae70:
// 0xfffffff007ffae70: ldr x3, [x8, #0xb20]
ldr x3, [x8, #2928]
.globl _n51_wifi_core_code_fffffff007ffae74
_n51_wifi_core_code_fffffff007ffae74:
// 0xfffffff007ffae74: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffae78
_n51_wifi_core_code_fffffff007ffae78:
// 0xfffffff007ffae78: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffae7c
_n51_wifi_core_code_fffffff007ffae7c:
// 0xfffffff007ffae7c: ldr x3, [x8, #0xb08]
ldr x3, [x8, #2904]
.globl _n51_wifi_core_code_fffffff007ffae80
_n51_wifi_core_code_fffffff007ffae80:
// 0xfffffff007ffae80: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffae84
_n51_wifi_core_code_fffffff007ffae84:
// 0xfffffff007ffae84: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffae88
_n51_wifi_core_code_fffffff007ffae88:
// 0xfffffff007ffae88: ldr x2, [x8, #0x780]
ldr x2, [x8, #1936]
.globl _n51_wifi_core_code_fffffff007ffae8c
_n51_wifi_core_code_fffffff007ffae8c:
// 0xfffffff007ffae8c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffae90
_n51_wifi_core_code_fffffff007ffae90:
// 0xfffffff007ffae90: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffae94
_n51_wifi_core_code_fffffff007ffae94:
// 0xfffffff007ffae94: ldr x2, [x8, #0x778]
ldr x2, [x8, #1928]
.globl _n51_wifi_core_code_fffffff007ffae98
_n51_wifi_core_code_fffffff007ffae98:
// 0xfffffff007ffae98: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffae9c
_n51_wifi_core_code_fffffff007ffae9c:
// 0xfffffff007ffae9c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffaea0
_n51_wifi_core_code_fffffff007ffaea0:
// 0xfffffff007ffaea0: ldr x3, [x8, #0xb30]
ldr x3, [x8, #2944]
.globl _n51_wifi_core_code_fffffff007ffaea4
_n51_wifi_core_code_fffffff007ffaea4:
// 0xfffffff007ffaea4: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffaea8
_n51_wifi_core_code_fffffff007ffaea8:
// 0xfffffff007ffaea8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffaeac
_n51_wifi_core_code_fffffff007ffaeac:
// 0xfffffff007ffaeac: ldr x3, [x8, #0xb28]
ldr x3, [x8, #2936]
.globl _n51_wifi_core_code_fffffff007ffaeb0
_n51_wifi_core_code_fffffff007ffaeb0:
// 0xfffffff007ffaeb0: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffaeb4
_n51_wifi_core_code_fffffff007ffaeb4:
// 0xfffffff007ffaeb4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffaeb8
_n51_wifi_core_code_fffffff007ffaeb8:
// 0xfffffff007ffaeb8: ldr x3, [x8, #0xb90]
ldr x3, [x8, #3040]
.globl _n51_wifi_core_code_fffffff007ffaebc
_n51_wifi_core_code_fffffff007ffaebc:
// 0xfffffff007ffaebc: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffaec0
_n51_wifi_core_code_fffffff007ffaec0:
// 0xfffffff007ffaec0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffaec4
_n51_wifi_core_code_fffffff007ffaec4:
// 0xfffffff007ffaec4: ldr x3, [x8, #0x9f0]
ldr x3, [x8, #2624]
.globl _n51_wifi_core_code_fffffff007ffaec8
_n51_wifi_core_code_fffffff007ffaec8:
// 0xfffffff007ffaec8: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffaecc
_n51_wifi_core_code_fffffff007ffaecc:
// 0xfffffff007ffaecc: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffaed0
_n51_wifi_core_code_fffffff007ffaed0:
// 0xfffffff007ffaed0: ldr x3, [x8, #0x9f8]
ldr x3, [x8, #2632]
.globl _n51_wifi_core_code_fffffff007ffaed4
_n51_wifi_core_code_fffffff007ffaed4:
// 0xfffffff007ffaed4: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffaed8
_n51_wifi_core_code_fffffff007ffaed8:
// 0xfffffff007ffaed8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaedc
_n51_wifi_core_code_fffffff007ffaedc:
// 0xfffffff007ffaedc: ldr x2, [x8, #0x668]
ldr x2, [x8, #1656]
.globl _n51_wifi_core_code_fffffff007ffaee0
_n51_wifi_core_code_fffffff007ffaee0:
// 0xfffffff007ffaee0: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaee4
_n51_wifi_core_code_fffffff007ffaee4:
// 0xfffffff007ffaee4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaee8
_n51_wifi_core_code_fffffff007ffaee8:
// 0xfffffff007ffaee8: ldr x2, [x8, #0x670]
ldr x2, [x8, #1664]
.globl _n51_wifi_core_code_fffffff007ffaeec
_n51_wifi_core_code_fffffff007ffaeec:
// 0xfffffff007ffaeec: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaef0
_n51_wifi_core_code_fffffff007ffaef0:
// 0xfffffff007ffaef0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaef4
_n51_wifi_core_code_fffffff007ffaef4:
// 0xfffffff007ffaef4: ldr x2, [x8, #0x678]
ldr x2, [x8, #1672]
.globl _n51_wifi_core_code_fffffff007ffaef8
_n51_wifi_core_code_fffffff007ffaef8:
// 0xfffffff007ffaef8: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaefc
_n51_wifi_core_code_fffffff007ffaefc:
// 0xfffffff007ffaefc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf00
_n51_wifi_core_code_fffffff007ffaf00:
// 0xfffffff007ffaf00: ldr x2, [x8, #0x698]
ldr x2, [x8, #1704]
.globl _n51_wifi_core_code_fffffff007ffaf04
_n51_wifi_core_code_fffffff007ffaf04:
// 0xfffffff007ffaf04: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf08
_n51_wifi_core_code_fffffff007ffaf08:
// 0xfffffff007ffaf08: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf0c
_n51_wifi_core_code_fffffff007ffaf0c:
// 0xfffffff007ffaf0c: ldr x2, [x8, #0x710]
ldr x2, [x8, #1824]
.globl _n51_wifi_core_code_fffffff007ffaf10
_n51_wifi_core_code_fffffff007ffaf10:
// 0xfffffff007ffaf10: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf14
_n51_wifi_core_code_fffffff007ffaf14:
// 0xfffffff007ffaf14: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf18
_n51_wifi_core_code_fffffff007ffaf18:
// 0xfffffff007ffaf18: ldr x2, [x8, #0x6a0]
ldr x2, [x8, #1712]
.globl _n51_wifi_core_code_fffffff007ffaf1c
_n51_wifi_core_code_fffffff007ffaf1c:
// 0xfffffff007ffaf1c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf20
_n51_wifi_core_code_fffffff007ffaf20:
// 0xfffffff007ffaf20: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf24
_n51_wifi_core_code_fffffff007ffaf24:
// 0xfffffff007ffaf24: ldr x2, [x8, #0x690]
ldr x2, [x8, #1696]
.globl _n51_wifi_core_code_fffffff007ffaf28
_n51_wifi_core_code_fffffff007ffaf28:
// 0xfffffff007ffaf28: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf2c
_n51_wifi_core_code_fffffff007ffaf2c:
// 0xfffffff007ffaf2c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf30
_n51_wifi_core_code_fffffff007ffaf30:
// 0xfffffff007ffaf30: ldr x2, [x8, #0x660]
ldr x2, [x8, #1648]
.globl _n51_wifi_core_code_fffffff007ffaf34
_n51_wifi_core_code_fffffff007ffaf34:
// 0xfffffff007ffaf34: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf38
_n51_wifi_core_code_fffffff007ffaf38:
// 0xfffffff007ffaf38: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf3c
_n51_wifi_core_code_fffffff007ffaf3c:
// 0xfffffff007ffaf3c: ldr x2, [x8, #0x6b8]
ldr x2, [x8, #1736]
.globl _n51_wifi_core_code_fffffff007ffaf40
_n51_wifi_core_code_fffffff007ffaf40:
// 0xfffffff007ffaf40: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf44
_n51_wifi_core_code_fffffff007ffaf44:
// 0xfffffff007ffaf44: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf48
_n51_wifi_core_code_fffffff007ffaf48:
// 0xfffffff007ffaf48: ldr x2, [x8, #0x688]
ldr x2, [x8, #1688]
.globl _n51_wifi_core_code_fffffff007ffaf4c
_n51_wifi_core_code_fffffff007ffaf4c:
// 0xfffffff007ffaf4c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf50
_n51_wifi_core_code_fffffff007ffaf50:
// 0xfffffff007ffaf50: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf54
_n51_wifi_core_code_fffffff007ffaf54:
// 0xfffffff007ffaf54: ldr x2, [x8, #0x6f0]
ldr x2, [x8, #1792]
.globl _n51_wifi_core_code_fffffff007ffaf58
_n51_wifi_core_code_fffffff007ffaf58:
// 0xfffffff007ffaf58: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf5c
_n51_wifi_core_code_fffffff007ffaf5c:
// 0xfffffff007ffaf5c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf60
_n51_wifi_core_code_fffffff007ffaf60:
// 0xfffffff007ffaf60: ldr x2, [x8, #0x680]
ldr x2, [x8, #1680]
.globl _n51_wifi_core_code_fffffff007ffaf64
_n51_wifi_core_code_fffffff007ffaf64:
// 0xfffffff007ffaf64: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf68
_n51_wifi_core_code_fffffff007ffaf68:
// 0xfffffff007ffaf68: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf6c
_n51_wifi_core_code_fffffff007ffaf6c:
// 0xfffffff007ffaf6c: ldr x2, [x8, #0x708]
ldr x2, [x8, #1816]
.globl _n51_wifi_core_code_fffffff007ffaf70
_n51_wifi_core_code_fffffff007ffaf70:
// 0xfffffff007ffaf70: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf74
_n51_wifi_core_code_fffffff007ffaf74:
// 0xfffffff007ffaf74: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf78
_n51_wifi_core_code_fffffff007ffaf78:
// 0xfffffff007ffaf78: ldr x2, [x8, #0x6f8]
ldr x2, [x8, #1800]
.globl _n51_wifi_core_code_fffffff007ffaf7c
_n51_wifi_core_code_fffffff007ffaf7c:
// 0xfffffff007ffaf7c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf80
_n51_wifi_core_code_fffffff007ffaf80:
// 0xfffffff007ffaf80: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf84
_n51_wifi_core_code_fffffff007ffaf84:
// 0xfffffff007ffaf84: ldr x2, [x8, #0x6d8]
ldr x2, [x8, #1768]
.globl _n51_wifi_core_code_fffffff007ffaf88
_n51_wifi_core_code_fffffff007ffaf88:
// 0xfffffff007ffaf88: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaf8c
_n51_wifi_core_code_fffffff007ffaf8c:
// 0xfffffff007ffaf8c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffaf90
_n51_wifi_core_code_fffffff007ffaf90:
// 0xfffffff007ffaf90: ldr x3, [x8, #0xab0]
ldr x3, [x8, #2816]
.globl _n51_wifi_core_code_fffffff007ffaf94
_n51_wifi_core_code_fffffff007ffaf94:
// 0xfffffff007ffaf94: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffaf98
_n51_wifi_core_code_fffffff007ffaf98:
// 0xfffffff007ffaf98: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaf9c
_n51_wifi_core_code_fffffff007ffaf9c:
// 0xfffffff007ffaf9c: ldr x2, [x8, #0x788]
ldr x2, [x8, #1944]
.globl _n51_wifi_core_code_fffffff007ffafa0
_n51_wifi_core_code_fffffff007ffafa0:
// 0xfffffff007ffafa0: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffafa4
_n51_wifi_core_code_fffffff007ffafa4:
// 0xfffffff007ffafa4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffafa8
_n51_wifi_core_code_fffffff007ffafa8:
// 0xfffffff007ffafa8: ldr x2, [x8, #0x768]
ldr x2, [x8, #1912]
.globl _n51_wifi_core_code_fffffff007ffafac
_n51_wifi_core_code_fffffff007ffafac:
// 0xfffffff007ffafac: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffafb0
_n51_wifi_core_code_fffffff007ffafb0:
// 0xfffffff007ffafb0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffafb4
_n51_wifi_core_code_fffffff007ffafb4:
// 0xfffffff007ffafb4: ldr x3, [x8, #0xad8]
ldr x3, [x8, #2856]
.globl _n51_wifi_core_code_fffffff007ffafb8
_n51_wifi_core_code_fffffff007ffafb8:
// 0xfffffff007ffafb8: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffafbc
_n51_wifi_core_code_fffffff007ffafbc:
// 0xfffffff007ffafbc: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffafc0
_n51_wifi_core_code_fffffff007ffafc0:
// 0xfffffff007ffafc0: ldr x3, [x8, #0xaf0]
ldr x3, [x8, #2880]
.globl _n51_wifi_core_code_fffffff007ffafc4
_n51_wifi_core_code_fffffff007ffafc4:
// 0xfffffff007ffafc4: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffafc8
_n51_wifi_core_code_fffffff007ffafc8:
// 0xfffffff007ffafc8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffafcc
_n51_wifi_core_code_fffffff007ffafcc:
// 0xfffffff007ffafcc: ldr x3, [x8, #0xaf8]
ldr x3, [x8, #2888]
.globl _n51_wifi_core_code_fffffff007ffafd0
_n51_wifi_core_code_fffffff007ffafd0:
// 0xfffffff007ffafd0: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffafd4
_n51_wifi_core_code_fffffff007ffafd4:
// 0xfffffff007ffafd4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffafd8
_n51_wifi_core_code_fffffff007ffafd8:
// 0xfffffff007ffafd8: ldr x3, [x8, #0xa80]
ldr x3, [x8, #2768]
.globl _n51_wifi_core_code_fffffff007ffafdc
_n51_wifi_core_code_fffffff007ffafdc:
// 0xfffffff007ffafdc: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffafe0
_n51_wifi_core_code_fffffff007ffafe0:
// 0xfffffff007ffafe0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffafe4
_n51_wifi_core_code_fffffff007ffafe4:
// 0xfffffff007ffafe4: ldr x3, [x8, #0xaa0]
ldr x3, [x8, #2800]
.globl _n51_wifi_core_code_fffffff007ffafe8
_n51_wifi_core_code_fffffff007ffafe8:
// 0xfffffff007ffafe8: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffafec
_n51_wifi_core_code_fffffff007ffafec:
// 0xfffffff007ffafec: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffaff0
_n51_wifi_core_code_fffffff007ffaff0:
// 0xfffffff007ffaff0: ldr x2, [x8, #0x770]
ldr x2, [x8, #1920]
.globl _n51_wifi_core_code_fffffff007ffaff4
_n51_wifi_core_code_fffffff007ffaff4:
// 0xfffffff007ffaff4: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffaff8
_n51_wifi_core_code_fffffff007ffaff8:
// 0xfffffff007ffaff8: cbz x20, #0xfffffff007ffb01c
cbz x20, _n51_wifi_core_code_fffffff007ffb01c
.globl _n51_wifi_core_code_fffffff007ffaffc
_n51_wifi_core_code_fffffff007ffaffc:
// 0xfffffff007ffaffc: ldr x8, [x21, #0x1ba0]
ldr x8, [x21, #7104]
.globl _n51_wifi_core_code_fffffff007ffb000
_n51_wifi_core_code_fffffff007ffb000:
// 0xfffffff007ffb000: cmp x8, x20
cmp x8, x20
.globl _n51_wifi_core_code_fffffff007ffb004
_n51_wifi_core_code_fffffff007ffb004:
// 0xfffffff007ffb004: b.ne #0xfffffff007ffb01c
b.ne _n51_wifi_core_code_fffffff007ffb01c
.globl _n51_wifi_core_code_fffffff007ffb008
_n51_wifi_core_code_fffffff007ffb008:
// 0xfffffff007ffb008: ldr x0, [x21, #0x1db0]
ldr x0, [x21, #7632]
.globl _n51_wifi_core_code_fffffff007ffb00c
_n51_wifi_core_code_fffffff007ffb00c:
// 0xfffffff007ffb00c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffb010
_n51_wifi_core_code_fffffff007ffb010:
// 0xfffffff007ffb010: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffb014
_n51_wifi_core_code_fffffff007ffb014:
// 0xfffffff007ffb014: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ffb018
_n51_wifi_core_code_fffffff007ffb018:
// 0xfffffff007ffb018: b.ge #0xfffffff007ffb464
b.ge _n51_wifi_core_code_fffffff007ffb464
.globl _n51_wifi_core_code_fffffff007ffb01c
_n51_wifi_core_code_fffffff007ffb01c:
// 0xfffffff007ffb01c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffb020
_n51_wifi_core_code_fffffff007ffb020:
// 0xfffffff007ffb020: ldr x2, [x8, #0xab8]
ldr x2, [x8, #2824]
.globl _n51_wifi_core_code_fffffff007ffb024
_n51_wifi_core_code_fffffff007ffb024:
// 0xfffffff007ffb024: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffb028
_n51_wifi_core_code_fffffff007ffb028:
// 0xfffffff007ffb028: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff007ffb02c
_n51_wifi_core_code_fffffff007ffb02c:
// 0xfffffff007ffb02c: b #0xfffffff007ffb344
b _n51_wifi_core_code_fffffff007ffb344
.globl _n51_wifi_core_code_fffffff007ffb030
_n51_wifi_core_code_fffffff007ffb030:
// 0xfffffff007ffb030: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffb034
_n51_wifi_core_code_fffffff007ffb034:
// 0xfffffff007ffb034: ldr x3, [x8, #0xa98]
ldr x3, [x8, #2792]
.globl _n51_wifi_core_code_fffffff007ffb038
_n51_wifi_core_code_fffffff007ffb038:
// 0xfffffff007ffb038: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffb03c
_n51_wifi_core_code_fffffff007ffb03c:
// 0xfffffff007ffb03c: ldr x0, [x21, #0x1db0]
ldr x0, [x21, #7632]
.globl _n51_wifi_core_code_fffffff007ffb040
_n51_wifi_core_code_fffffff007ffb040:
// 0xfffffff007ffb040: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffb044
_n51_wifi_core_code_fffffff007ffb044:
// 0xfffffff007ffb044: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffb048
_n51_wifi_core_code_fffffff007ffb048:
// 0xfffffff007ffb048: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ffb04c
_n51_wifi_core_code_fffffff007ffb04c:
// 0xfffffff007ffb04c: b.ge #0xfffffff007ffb3a4
b.ge _n51_wifi_core_code_fffffff007ffb3a4
.globl _n51_wifi_core_code_fffffff007ffb050
_n51_wifi_core_code_fffffff007ffb050:
// 0xfffffff007ffb050: cbz x19, #0xfffffff007ffb3c4
cbz x19, _n51_wifi_core_code_fffffff007ffb3c4
.globl _n51_wifi_core_code_fffffff007ffb054
_n51_wifi_core_code_fffffff007ffb054:
// 0xfffffff007ffb054: ldr w8, [x19, #0x18]
ldr w8, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff007ffb058
_n51_wifi_core_code_fffffff007ffb058:
// 0xfffffff007ffb058: cmp w8, #0
cmp w8, #0
.globl _n51_wifi_core_code_fffffff007ffb05c
_n51_wifi_core_code_fffffff007ffb05c:
// 0xfffffff007ffb05c: cset w25, ne
cset w25, ne
.globl _n51_wifi_core_code_fffffff007ffb060
_n51_wifi_core_code_fffffff007ffb060:
// 0xfffffff007ffb060: mov w9, #0x1ba0
mov w9, #0x1ba0
.globl _n51_wifi_core_code_fffffff007ffb064
_n51_wifi_core_code_fffffff007ffb064:
// 0xfffffff007ffb064: add x24, x21, x9
add x24, x21, #1, lsl #12
add x24, x24, #3008
.globl _n51_wifi_core_code_fffffff007ffb068
_n51_wifi_core_code_fffffff007ffb068:
// 0xfffffff007ffb068: ldr x0, [x21, #0x1ba0]
ldr x0, [x21, #7104]
.globl _n51_wifi_core_code_fffffff007ffb06c
_n51_wifi_core_code_fffffff007ffb06c:
// 0xfffffff007ffb06c: cbz x0, #0xfffffff007ffb3d0
cbz x0, _n51_wifi_core_code_fffffff007ffb3d0
.globl _n51_wifi_core_code_fffffff007ffb070
_n51_wifi_core_code_fffffff007ffb070:
// 0xfffffff007ffb070: cbz w8, #0xfffffff007ffb3d0
cbz w8, _n51_wifi_core_code_fffffff007ffb3d0
.globl _n51_wifi_core_code_fffffff007ffb074
_n51_wifi_core_code_fffffff007ffb074:
// 0xfffffff007ffb074: ldr x8, [x21, #0x1db0]
ldr x8, [x21, #7632]
.globl _n51_wifi_core_code_fffffff007ffb078
_n51_wifi_core_code_fffffff007ffb078:
// 0xfffffff007ffb078: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff007ffb07c
_n51_wifi_core_code_fffffff007ffb07c:
// 0xfffffff007ffb07c: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ffb080
_n51_wifi_core_code_fffffff007ffb080:
// 0xfffffff007ffb080: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ffb084
_n51_wifi_core_code_fffffff007ffb084:
// 0xfffffff007ffb084: b.ge #0xfffffff007ffb43c
b.ge _n51_wifi_core_code_fffffff007ffb43c
.globl _n51_wifi_core_code_fffffff007ffb088
_n51_wifi_core_code_fffffff007ffb088:
// 0xfffffff007ffb088: bl #0xfffffff00806ae00
bl _n51_wifi_core_code_fffffff00806ae00
.globl _n51_wifi_core_code_fffffff007ffb08c
_n51_wifi_core_code_fffffff007ffb08c:
// 0xfffffff007ffb08c: cbz w0, #0xfffffff007ffb3d0
cbz w0, _n51_wifi_core_code_fffffff007ffb3d0
.globl _n51_wifi_core_code_fffffff007ffb090
_n51_wifi_core_code_fffffff007ffb090:
// 0xfffffff007ffb090: ldr x22, [x21, #0x1db0]
ldr x22, [x21, #7632]
.globl _n51_wifi_core_code_fffffff007ffb094
_n51_wifi_core_code_fffffff007ffb094:
// 0xfffffff007ffb094: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_core_code_fffffff007ffb098
_n51_wifi_core_code_fffffff007ffb098:
// 0xfffffff007ffb098: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffb09c
_n51_wifi_core_code_fffffff007ffb09c:
// 0xfffffff007ffb09c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ffb0a0
_n51_wifi_core_code_fffffff007ffb0a0:
// 0xfffffff007ffb0a0: b.lt #0xfffffff007ffb3d0
b.lt _n51_wifi_core_code_fffffff007ffb3d0
.globl _n51_wifi_core_code_fffffff007ffb0a4
_n51_wifi_core_code_fffffff007ffb0a4:
// 0xfffffff007ffb0a4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffb0a8
_n51_wifi_core_code_fffffff007ffb0a8:
// 0xfffffff007ffb0a8: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff007ffb0ac
_n51_wifi_core_code_fffffff007ffb0ac:
// 0xfffffff007ffb0ac: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ffb0b0
_n51_wifi_core_code_fffffff007ffb0b0:
// 0xfffffff007ffb0b0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffb0b4
_n51_wifi_core_code_fffffff007ffb0b4:
// 0xfffffff007ffb0b4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffb0b8
_n51_wifi_core_code_fffffff007ffb0b8:
// 0xfffffff007ffb0b8: mov w8, #0x2bf3
mov w8, #0x2bf3
.globl _n51_wifi_core_code_fffffff007ffb0bc
_n51_wifi_core_code_fffffff007ffb0bc:
// 0xfffffff007ffb0bc: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb0c0
_n51_wifi_core_code_fffffff007ffb0c0:
// 0xfffffff007ffb0c0: add x9, x9, #0x267
adrp x9, L_n51_core_interface_string_fffffff007245267@PAGE
add x9, x9, L_n51_core_interface_string_fffffff007245267@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb0c4
_n51_wifi_core_code_fffffff007ffb0c4:
// 0xfffffff007ffb0c4: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ffb0c8
_n51_wifi_core_code_fffffff007ffb0c8:
// 0xfffffff007ffb0c8: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ffb0cc
_n51_wifi_core_code_fffffff007ffb0cc:
// 0xfffffff007ffb0cc: adrp x1, #0xfffffff007242000
nop
.globl _n51_wifi_core_code_fffffff007ffb0d0
_n51_wifi_core_code_fffffff007ffb0d0:
// 0xfffffff007ffb0d0: add x1, x1, #0xea2
adrp x1, L_n51_core_interface_string_fffffff007242ea2@PAGE
add x1, x1, L_n51_core_interface_string_fffffff007242ea2@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb0d4
_n51_wifi_core_code_fffffff007ffb0d4:
// 0xfffffff007ffb0d4: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ffb0d8
_n51_wifi_core_code_fffffff007ffb0d8:
// 0xfffffff007ffb0d8: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ffb0dc
_n51_wifi_core_code_fffffff007ffb0dc:
// 0xfffffff007ffb0dc: b #0xfffffff007ffb3d0
b _n51_wifi_core_code_fffffff007ffb3d0
.globl _n51_wifi_core_code_fffffff007ffb0e0
_n51_wifi_core_code_fffffff007ffb0e0:
// 0xfffffff007ffb0e0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffb0e4
_n51_wifi_core_code_fffffff007ffb0e4:
// 0xfffffff007ffb0e4: ldr x3, [x8, #0xad0]
ldr x3, [x8, #2848]
.globl _n51_wifi_core_code_fffffff007ffb0e8
_n51_wifi_core_code_fffffff007ffb0e8:
// 0xfffffff007ffb0e8: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffb0ec
_n51_wifi_core_code_fffffff007ffb0ec:
// 0xfffffff007ffb0ec: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffb0f0
_n51_wifi_core_code_fffffff007ffb0f0:
// 0xfffffff007ffb0f0: ldr x3, [x8, #0xac0]
ldr x3, [x8, #2832]
.globl _n51_wifi_core_code_fffffff007ffb0f4
_n51_wifi_core_code_fffffff007ffb0f4:
// 0xfffffff007ffb0f4: b #0xfffffff007ffb100
b _n51_wifi_core_code_fffffff007ffb100
.globl _n51_wifi_core_code_fffffff007ffb0f8
_n51_wifi_core_code_fffffff007ffb0f8:
// 0xfffffff007ffb0f8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffb0fc
_n51_wifi_core_code_fffffff007ffb0fc:
// 0xfffffff007ffb0fc: ldr x3, [x8, #0xb18]
ldr x3, [x8, #2920]
.globl _n51_wifi_core_code_fffffff007ffb100
_n51_wifi_core_code_fffffff007ffb100:
// 0xfffffff007ffb100: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffb104
_n51_wifi_core_code_fffffff007ffb104:
// 0xfffffff007ffb104: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff007ffb108
_n51_wifi_core_code_fffffff007ffb108:
// 0xfffffff007ffb108: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff007ffb10c
_n51_wifi_core_code_fffffff007ffb10c:
// 0xfffffff007ffb10c: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ffb110
_n51_wifi_core_code_fffffff007ffb110:
// 0xfffffff007ffb110: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffb114
_n51_wifi_core_code_fffffff007ffb114:
// 0xfffffff007ffb114: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffb118
_n51_wifi_core_code_fffffff007ffb118:
// 0xfffffff007ffb118: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffb11c
_n51_wifi_core_code_fffffff007ffb11c:
// 0xfffffff007ffb11c: ldp x26, x25, [sp, #0x30]
ldp x26, x25, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffb120
_n51_wifi_core_code_fffffff007ffb120:
// 0xfffffff007ffb120: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ffb124
_n51_wifi_core_code_fffffff007ffb124:
// 0xfffffff007ffb124: br x3
br x3
.globl _n51_wifi_core_code_fffffff007ffb128
_n51_wifi_core_code_fffffff007ffb128:
// 0xfffffff007ffb128: ldr x8, [x21, #0x1ba8]
ldr x8, [x21, #7112]
.globl _n51_wifi_core_code_fffffff007ffb12c
_n51_wifi_core_code_fffffff007ffb12c:
// 0xfffffff007ffb12c: cbz x8, #0xfffffff007ffb334
cbz x8, _n51_wifi_core_code_fffffff007ffb334
.globl _n51_wifi_core_code_fffffff007ffb130
_n51_wifi_core_code_fffffff007ffb130:
// 0xfffffff007ffb130: ldr w9, [x8, #0x220]
ldr w9, [x8, #552]
.globl _n51_wifi_core_code_fffffff007ffb134
_n51_wifi_core_code_fffffff007ffb134:
// 0xfffffff007ffb134: cbz w9, #0xfffffff007ffb334
cbz w9, _n51_wifi_core_code_fffffff007ffb334
.globl _n51_wifi_core_code_fffffff007ffb138
_n51_wifi_core_code_fffffff007ffb138:
// 0xfffffff007ffb138: ldr w8, [x8, #0x230]
ldr w8, [x8, #568]
.globl _n51_wifi_core_code_fffffff007ffb13c
_n51_wifi_core_code_fffffff007ffb13c:
// 0xfffffff007ffb13c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff007ffb140
_n51_wifi_core_code_fffffff007ffb140:
// 0xfffffff007ffb140: b.ne #0xfffffff007ffb334
b.ne _n51_wifi_core_code_fffffff007ffb334
.globl _n51_wifi_core_code_fffffff007ffb144
_n51_wifi_core_code_fffffff007ffb144:
// 0xfffffff007ffb144: ldr x0, [x21, #0x1db0]
ldr x0, [x21, #7632]
.globl _n51_wifi_core_code_fffffff007ffb148
_n51_wifi_core_code_fffffff007ffb148:
// 0xfffffff007ffb148: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffb14c
_n51_wifi_core_code_fffffff007ffb14c:
// 0xfffffff007ffb14c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffb150
_n51_wifi_core_code_fffffff007ffb150:
// 0xfffffff007ffb150: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ffb154
_n51_wifi_core_code_fffffff007ffb154:
// 0xfffffff007ffb154: b.ge #0xfffffff007ffb484
b.ge _n51_wifi_core_code_fffffff007ffb484
.globl _n51_wifi_core_code_fffffff007ffb158
_n51_wifi_core_code_fffffff007ffb158:
// 0xfffffff007ffb158: mov w23, #0x10
mov w23, #0x10
.globl _n51_wifi_core_code_fffffff007ffb15c
_n51_wifi_core_code_fffffff007ffb15c:
// 0xfffffff007ffb15c: b #0xfffffff007ffaa64
b _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffb160
_n51_wifi_core_code_fffffff007ffb160:
// 0xfffffff007ffb160: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb164
_n51_wifi_core_code_fffffff007ffb164:
// 0xfffffff007ffb164: ldr x2, [x8, #0x7d8]
ldr x2, [x8, #2024]
.globl _n51_wifi_core_code_fffffff007ffb168
_n51_wifi_core_code_fffffff007ffb168:
// 0xfffffff007ffb168: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb16c
_n51_wifi_core_code_fffffff007ffb16c:
// 0xfffffff007ffb16c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb170
_n51_wifi_core_code_fffffff007ffb170:
// 0xfffffff007ffb170: ldr x2, [x8, #0x798]
ldr x2, [x8, #1960]
.globl _n51_wifi_core_code_fffffff007ffb174
_n51_wifi_core_code_fffffff007ffb174:
// 0xfffffff007ffb174: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb178
_n51_wifi_core_code_fffffff007ffb178:
// 0xfffffff007ffb178: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb17c
_n51_wifi_core_code_fffffff007ffb17c:
// 0xfffffff007ffb17c: ldr x2, [x8, #0x730]
ldr x2, [x8, #1856]
.globl _n51_wifi_core_code_fffffff007ffb180
_n51_wifi_core_code_fffffff007ffb180:
// 0xfffffff007ffb180: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb184
_n51_wifi_core_code_fffffff007ffb184:
// 0xfffffff007ffb184: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb188
_n51_wifi_core_code_fffffff007ffb188:
// 0xfffffff007ffb188: ldr x2, [x8, #0x750]
ldr x2, [x8, #1888]
.globl _n51_wifi_core_code_fffffff007ffb18c
_n51_wifi_core_code_fffffff007ffb18c:
// 0xfffffff007ffb18c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb190
_n51_wifi_core_code_fffffff007ffb190:
// 0xfffffff007ffb190: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb194
_n51_wifi_core_code_fffffff007ffb194:
// 0xfffffff007ffb194: ldr x2, [x8, #0x7c0]
ldr x2, [x8, #2000]
.globl _n51_wifi_core_code_fffffff007ffb198
_n51_wifi_core_code_fffffff007ffb198:
// 0xfffffff007ffb198: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb19c
_n51_wifi_core_code_fffffff007ffb19c:
// 0xfffffff007ffb19c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb1a0
_n51_wifi_core_code_fffffff007ffb1a0:
// 0xfffffff007ffb1a0: ldr x2, [x8, #0x738]
ldr x2, [x8, #1864]
.globl _n51_wifi_core_code_fffffff007ffb1a4
_n51_wifi_core_code_fffffff007ffb1a4:
// 0xfffffff007ffb1a4: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb1a8
_n51_wifi_core_code_fffffff007ffb1a8:
// 0xfffffff007ffb1a8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb1ac
_n51_wifi_core_code_fffffff007ffb1ac:
// 0xfffffff007ffb1ac: ldr x2, [x8, #0x720]
ldr x2, [x8, #1840]
.globl _n51_wifi_core_code_fffffff007ffb1b0
_n51_wifi_core_code_fffffff007ffb1b0:
// 0xfffffff007ffb1b0: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb1b4
_n51_wifi_core_code_fffffff007ffb1b4:
// 0xfffffff007ffb1b4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb1b8
_n51_wifi_core_code_fffffff007ffb1b8:
// 0xfffffff007ffb1b8: ldr x2, [x8, #0x7f8]
ldr x2, [x8, #2056]
.globl _n51_wifi_core_code_fffffff007ffb1bc
_n51_wifi_core_code_fffffff007ffb1bc:
// 0xfffffff007ffb1bc: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb1c0
_n51_wifi_core_code_fffffff007ffb1c0:
// 0xfffffff007ffb1c0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb1c4
_n51_wifi_core_code_fffffff007ffb1c4:
// 0xfffffff007ffb1c4: ldr x2, [x8, #0x7f0]
ldr x2, [x8, #2048]
.globl _n51_wifi_core_code_fffffff007ffb1c8
_n51_wifi_core_code_fffffff007ffb1c8:
// 0xfffffff007ffb1c8: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb1cc
_n51_wifi_core_code_fffffff007ffb1cc:
// 0xfffffff007ffb1cc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb1d0
_n51_wifi_core_code_fffffff007ffb1d0:
// 0xfffffff007ffb1d0: ldr x2, [x8, #0x6e8]
ldr x2, [x8, #1784]
.globl _n51_wifi_core_code_fffffff007ffb1d4
_n51_wifi_core_code_fffffff007ffb1d4:
// 0xfffffff007ffb1d4: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb1d8
_n51_wifi_core_code_fffffff007ffb1d8:
// 0xfffffff007ffb1d8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb1dc
_n51_wifi_core_code_fffffff007ffb1dc:
// 0xfffffff007ffb1dc: ldr x2, [x8, #0x7d0]
ldr x2, [x8, #2016]
.globl _n51_wifi_core_code_fffffff007ffb1e0
_n51_wifi_core_code_fffffff007ffb1e0:
// 0xfffffff007ffb1e0: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb1e4
_n51_wifi_core_code_fffffff007ffb1e4:
// 0xfffffff007ffb1e4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb1e8
_n51_wifi_core_code_fffffff007ffb1e8:
// 0xfffffff007ffb1e8: ldr x2, [x8, #0x748]
ldr x2, [x8, #1880]
.globl _n51_wifi_core_code_fffffff007ffb1ec
_n51_wifi_core_code_fffffff007ffb1ec:
// 0xfffffff007ffb1ec: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb1f0
_n51_wifi_core_code_fffffff007ffb1f0:
// 0xfffffff007ffb1f0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb1f4
_n51_wifi_core_code_fffffff007ffb1f4:
// 0xfffffff007ffb1f4: ldr x2, [x8, #0x808]
ldr x2, [x8, #2072]
.globl _n51_wifi_core_code_fffffff007ffb1f8
_n51_wifi_core_code_fffffff007ffb1f8:
// 0xfffffff007ffb1f8: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb1fc
_n51_wifi_core_code_fffffff007ffb1fc:
// 0xfffffff007ffb1fc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb200
_n51_wifi_core_code_fffffff007ffb200:
// 0xfffffff007ffb200: ldr x2, [x8, #0x7c8]
ldr x2, [x8, #2008]
.globl _n51_wifi_core_code_fffffff007ffb204
_n51_wifi_core_code_fffffff007ffb204:
// 0xfffffff007ffb204: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb208
_n51_wifi_core_code_fffffff007ffb208:
// 0xfffffff007ffb208: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb20c
_n51_wifi_core_code_fffffff007ffb20c:
// 0xfffffff007ffb20c: ldr x2, [x8, #0x7a0]
ldr x2, [x8, #1968]
.globl _n51_wifi_core_code_fffffff007ffb210
_n51_wifi_core_code_fffffff007ffb210:
// 0xfffffff007ffb210: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb214
_n51_wifi_core_code_fffffff007ffb214:
// 0xfffffff007ffb214: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb218
_n51_wifi_core_code_fffffff007ffb218:
// 0xfffffff007ffb218: ldr x2, [x8, #0x7e0]
ldr x2, [x8, #2032]
.globl _n51_wifi_core_code_fffffff007ffb21c
_n51_wifi_core_code_fffffff007ffb21c:
// 0xfffffff007ffb21c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb220
_n51_wifi_core_code_fffffff007ffb220:
// 0xfffffff007ffb220: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb224
_n51_wifi_core_code_fffffff007ffb224:
// 0xfffffff007ffb224: ldr x2, [x8, #0x820]
ldr x2, [x8, #2096]
.globl _n51_wifi_core_code_fffffff007ffb228
_n51_wifi_core_code_fffffff007ffb228:
// 0xfffffff007ffb228: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb22c
_n51_wifi_core_code_fffffff007ffb22c:
// 0xfffffff007ffb22c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb230
_n51_wifi_core_code_fffffff007ffb230:
// 0xfffffff007ffb230: ldr x2, [x8, #0x718]
ldr x2, [x8, #1832]
.globl _n51_wifi_core_code_fffffff007ffb234
_n51_wifi_core_code_fffffff007ffb234:
// 0xfffffff007ffb234: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb238
_n51_wifi_core_code_fffffff007ffb238:
// 0xfffffff007ffb238: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffb23c
_n51_wifi_core_code_fffffff007ffb23c:
// 0xfffffff007ffb23c: ldr x2, [x8, #0xa40]
ldr x2, [x8, #2704]
.globl _n51_wifi_core_code_fffffff007ffb240
_n51_wifi_core_code_fffffff007ffb240:
// 0xfffffff007ffb240: b #0xfffffff007ffb2c8
b _n51_wifi_core_code_fffffff007ffb2c8
.globl _n51_wifi_core_code_fffffff007ffb244
_n51_wifi_core_code_fffffff007ffb244:
// 0xfffffff007ffb244: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb248
_n51_wifi_core_code_fffffff007ffb248:
// 0xfffffff007ffb248: ldr x2, [x8, #0x728]
ldr x2, [x8, #1848]
.globl _n51_wifi_core_code_fffffff007ffb24c
_n51_wifi_core_code_fffffff007ffb24c:
// 0xfffffff007ffb24c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb250
_n51_wifi_core_code_fffffff007ffb250:
// 0xfffffff007ffb250: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffb254
_n51_wifi_core_code_fffffff007ffb254:
// 0xfffffff007ffb254: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ffb258
_n51_wifi_core_code_fffffff007ffb258:
// 0xfffffff007ffb258: bl #0xfffffff00800251c
bl _n51_wifi_core_debug13
.globl _n51_wifi_core_code_fffffff007ffb25c
_n51_wifi_core_code_fffffff007ffb25c:
// 0xfffffff007ffb25c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ffb260
_n51_wifi_core_code_fffffff007ffb260:
// 0xfffffff007ffb260: cbz x20, #0xfffffff007ffaa64
cbz x20, _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffb264
_n51_wifi_core_code_fffffff007ffb264:
// 0xfffffff007ffb264: cmp w23, #0x13
cmp w23, #0x13
.globl _n51_wifi_core_code_fffffff007ffb268
_n51_wifi_core_code_fffffff007ffb268:
// 0xfffffff007ffb268: b.ne #0xfffffff007ffaa64
b.ne _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffb26c
_n51_wifi_core_code_fffffff007ffb26c:
// 0xfffffff007ffb26c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb270
_n51_wifi_core_code_fffffff007ffb270:
// 0xfffffff007ffb270: ldr x2, [x8, #0x590]
adrp x2, _n51_wifi_family_virtual_debug13@PAGE
add x2, x2, _n51_wifi_family_virtual_debug13@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb274
_n51_wifi_core_code_fffffff007ffb274:
// 0xfffffff007ffb274: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb278
_n51_wifi_core_code_fffffff007ffb278:
// 0xfffffff007ffb278: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb27c
_n51_wifi_core_code_fffffff007ffb27c:
// 0xfffffff007ffb27c: ldr x2, [x8, #0x850]
ldr x2, [x8, #2144]
.globl _n51_wifi_core_code_fffffff007ffb280
_n51_wifi_core_code_fffffff007ffb280:
// 0xfffffff007ffb280: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb284
_n51_wifi_core_code_fffffff007ffb284:
// 0xfffffff007ffb284: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb288
_n51_wifi_core_code_fffffff007ffb288:
// 0xfffffff007ffb288: ldr x2, [x8, #0x828]
ldr x2, [x8, #2104]
.globl _n51_wifi_core_code_fffffff007ffb28c
_n51_wifi_core_code_fffffff007ffb28c:
// 0xfffffff007ffb28c: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb290
_n51_wifi_core_code_fffffff007ffb290:
// 0xfffffff007ffb290: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb294
_n51_wifi_core_code_fffffff007ffb294:
// 0xfffffff007ffb294: ldr x2, [x8, #0x7a8]
ldr x2, [x8, #1976]
.globl _n51_wifi_core_code_fffffff007ffb298
_n51_wifi_core_code_fffffff007ffb298:
// 0xfffffff007ffb298: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb29c
_n51_wifi_core_code_fffffff007ffb29c:
// 0xfffffff007ffb29c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb2a0
_n51_wifi_core_code_fffffff007ffb2a0:
// 0xfffffff007ffb2a0: ldr x2, [x8, #0x810]
ldr x2, [x8, #2080]
.globl _n51_wifi_core_code_fffffff007ffb2a4
_n51_wifi_core_code_fffffff007ffb2a4:
// 0xfffffff007ffb2a4: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb2a8
_n51_wifi_core_code_fffffff007ffb2a8:
// 0xfffffff007ffb2a8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb2ac
_n51_wifi_core_code_fffffff007ffb2ac:
// 0xfffffff007ffb2ac: ldr x2, [x8, #0x740]
ldr x2, [x8, #1872]
.globl _n51_wifi_core_code_fffffff007ffb2b0
_n51_wifi_core_code_fffffff007ffb2b0:
// 0xfffffff007ffb2b0: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb2b4
_n51_wifi_core_code_fffffff007ffb2b4:
// 0xfffffff007ffb2b4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb2b8
_n51_wifi_core_code_fffffff007ffb2b8:
// 0xfffffff007ffb2b8: ldr x2, [x8, #0x818]
ldr x2, [x8, #2088]
.globl _n51_wifi_core_code_fffffff007ffb2bc
_n51_wifi_core_code_fffffff007ffb2bc:
// 0xfffffff007ffb2bc: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb2c0
_n51_wifi_core_code_fffffff007ffb2c0:
// 0xfffffff007ffb2c0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffb2c4
_n51_wifi_core_code_fffffff007ffb2c4:
// 0xfffffff007ffb2c4: ldr x2, [x8, #0xa50]
ldr x2, [x8, #2720]
.globl _n51_wifi_core_code_fffffff007ffb2c8
_n51_wifi_core_code_fffffff007ffb2c8:
// 0xfffffff007ffb2c8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffb2cc
_n51_wifi_core_code_fffffff007ffb2cc:
// 0xfffffff007ffb2cc: b #0xfffffff007ffb340
b _n51_wifi_core_code_fffffff007ffb340
.globl _n51_wifi_core_code_fffffff007ffb2d0
_n51_wifi_core_code_fffffff007ffb2d0:
// 0xfffffff007ffb2d0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb2d4
_n51_wifi_core_code_fffffff007ffb2d4:
// 0xfffffff007ffb2d4: ldr x2, [x8, #0x848]
ldr x2, [x8, #2136]
.globl _n51_wifi_core_code_fffffff007ffb2d8
_n51_wifi_core_code_fffffff007ffb2d8:
// 0xfffffff007ffb2d8: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb2dc
_n51_wifi_core_code_fffffff007ffb2dc:
// 0xfffffff007ffb2dc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb2e0
_n51_wifi_core_code_fffffff007ffb2e0:
// 0xfffffff007ffb2e0: ldr x2, [x8, #0x840]
ldr x2, [x8, #2128]
.globl _n51_wifi_core_code_fffffff007ffb2e4
_n51_wifi_core_code_fffffff007ffb2e4:
// 0xfffffff007ffb2e4: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb2e8
_n51_wifi_core_code_fffffff007ffb2e8:
// 0xfffffff007ffb2e8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb2ec
_n51_wifi_core_code_fffffff007ffb2ec:
// 0xfffffff007ffb2ec: ldr x1, [x8, #0x830]
ldr x1, [x8, #2112]
.globl _n51_wifi_core_code_fffffff007ffb2f0
_n51_wifi_core_code_fffffff007ffb2f0:
// 0xfffffff007ffb2f0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffb2f4
_n51_wifi_core_code_fffffff007ffb2f4:
// 0xfffffff007ffb2f4: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ffb2f8
_n51_wifi_core_code_fffffff007ffb2f8:
// 0xfffffff007ffb2f8: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffb2fc
_n51_wifi_core_code_fffffff007ffb2fc:
// 0xfffffff007ffb2fc: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffb300
_n51_wifi_core_code_fffffff007ffb300:
// 0xfffffff007ffb300: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffb304
_n51_wifi_core_code_fffffff007ffb304:
// 0xfffffff007ffb304: ldp x26, x25, [sp, #0x30]
ldp x26, x25, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffb308
_n51_wifi_core_code_fffffff007ffb308:
// 0xfffffff007ffb308: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ffb30c
_n51_wifi_core_code_fffffff007ffb30c:
// 0xfffffff007ffb30c: br x1
br x1
.globl _n51_wifi_core_code_fffffff007ffb310
_n51_wifi_core_code_fffffff007ffb310:
// 0xfffffff007ffb310: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb314
_n51_wifi_core_code_fffffff007ffb314:
// 0xfffffff007ffb314: ldr x2, [x8, #0x7e8]
ldr x2, [x8, #2040]
.globl _n51_wifi_core_code_fffffff007ffb318
_n51_wifi_core_code_fffffff007ffb318:
// 0xfffffff007ffb318: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb31c
_n51_wifi_core_code_fffffff007ffb31c:
// 0xfffffff007ffb31c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb320
_n51_wifi_core_code_fffffff007ffb320:
// 0xfffffff007ffb320: ldr x2, [x8, #0x858]
ldr x2, [x8, #2152]
.globl _n51_wifi_core_code_fffffff007ffb324
_n51_wifi_core_code_fffffff007ffb324:
// 0xfffffff007ffb324: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb328
_n51_wifi_core_code_fffffff007ffb328:
// 0xfffffff007ffb328: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb32c
_n51_wifi_core_code_fffffff007ffb32c:
// 0xfffffff007ffb32c: ldr x2, [x8, #0x868]
ldr x2, [x8, #2168]
.globl _n51_wifi_core_code_fffffff007ffb330
_n51_wifi_core_code_fffffff007ffb330:
// 0xfffffff007ffb330: b #0xfffffff007ffb33c
b _n51_wifi_core_code_fffffff007ffb33c
.globl _n51_wifi_core_code_fffffff007ffb334
_n51_wifi_core_code_fffffff007ffb334:
// 0xfffffff007ffb334: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb338
_n51_wifi_core_code_fffffff007ffb338:
// 0xfffffff007ffb338: ldr x2, [x8, #0x7b8]
ldr x2, [x8, #1992]
.globl _n51_wifi_core_code_fffffff007ffb33c
_n51_wifi_core_code_fffffff007ffb33c:
// 0xfffffff007ffb33c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffb340
_n51_wifi_core_code_fffffff007ffb340:
// 0xfffffff007ffb340: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ffb344
_n51_wifi_core_code_fffffff007ffb344:
// 0xfffffff007ffb344: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ffb348
_n51_wifi_core_code_fffffff007ffb348:
// 0xfffffff007ffb348: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffb34c
_n51_wifi_core_code_fffffff007ffb34c:
// 0xfffffff007ffb34c: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffb350
_n51_wifi_core_code_fffffff007ffb350:
// 0xfffffff007ffb350: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffb354
_n51_wifi_core_code_fffffff007ffb354:
// 0xfffffff007ffb354: ldp x26, x25, [sp, #0x30]
ldp x26, x25, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffb358
_n51_wifi_core_code_fffffff007ffb358:
// 0xfffffff007ffb358: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ffb35c
_n51_wifi_core_code_fffffff007ffb35c:
// 0xfffffff007ffb35c: br x2
br x2
.globl _n51_wifi_core_code_fffffff007ffb360
_n51_wifi_core_code_fffffff007ffb360:
// 0xfffffff007ffb360: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ffb364
_n51_wifi_core_code_fffffff007ffb364:
// 0xfffffff007ffb364: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff007ffb368
_n51_wifi_core_code_fffffff007ffb368:
// 0xfffffff007ffb368: mov x1, x23
mov x1, x23
.globl _n51_wifi_core_code_fffffff007ffb36c
_n51_wifi_core_code_fffffff007ffb36c:
// 0xfffffff007ffb36c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffb370
_n51_wifi_core_code_fffffff007ffb370:
// 0xfffffff007ffb370: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffb374
_n51_wifi_core_code_fffffff007ffb374:
// 0xfffffff007ffb374: ldr w8, [x21, #0x1a2c]
ldr w8, [x21, #6732]
.globl _n51_wifi_core_code_fffffff007ffb378
_n51_wifi_core_code_fffffff007ffb378:
// 0xfffffff007ffb378: stp x0, x8, [sp, #0x20]
stp x0, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ffb37c
_n51_wifi_core_code_fffffff007ffb37c:
// 0xfffffff007ffb37c: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffb380
_n51_wifi_core_code_fffffff007ffb380:
// 0xfffffff007ffb380: mov w8, #0x2adc
mov w8, #0x2adc
.globl _n51_wifi_core_code_fffffff007ffb384
_n51_wifi_core_code_fffffff007ffb384:
// 0xfffffff007ffb384: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb388
_n51_wifi_core_code_fffffff007ffb388:
// 0xfffffff007ffb388: add x9, x9, #0x267
adrp x9, L_n51_core_interface_string_fffffff007245267@PAGE
add x9, x9, L_n51_core_interface_string_fffffff007245267@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb38c
_n51_wifi_core_code_fffffff007ffb38c:
// 0xfffffff007ffb38c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffb390
_n51_wifi_core_code_fffffff007ffb390:
// 0xfffffff007ffb390: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb394
_n51_wifi_core_code_fffffff007ffb394:
// 0xfffffff007ffb394: add x1, x1, #0x22e
adrp x1, L_n51_core_interface_string_fffffff00724522e@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00724522e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb398
_n51_wifi_core_code_fffffff007ffb398:
// 0xfffffff007ffb398: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ffb39c
_n51_wifi_core_code_fffffff007ffb39c:
// 0xfffffff007ffb39c: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff007ffb3a0
_n51_wifi_core_code_fffffff007ffb3a0:
// 0xfffffff007ffb3a0: b #0xfffffff007ffaa64
b _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffb3a4
_n51_wifi_core_code_fffffff007ffb3a4:
// 0xfffffff007ffb3a4: mov w8, #0x2beb
mov w8, #0x2beb
.globl _n51_wifi_core_code_fffffff007ffb3a8
_n51_wifi_core_code_fffffff007ffb3a8:
// 0xfffffff007ffb3a8: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb3ac
_n51_wifi_core_code_fffffff007ffb3ac:
// 0xfffffff007ffb3ac: add x9, x9, #0x267
adrp x9, L_n51_core_interface_string_fffffff007245267@PAGE
add x9, x9, L_n51_core_interface_string_fffffff007245267@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb3b0
_n51_wifi_core_code_fffffff007ffb3b0:
// 0xfffffff007ffb3b0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffb3b4
_n51_wifi_core_code_fffffff007ffb3b4:
// 0xfffffff007ffb3b4: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb3b8
_n51_wifi_core_code_fffffff007ffb3b8:
// 0xfffffff007ffb3b8: add x1, x1, #0x2b1
adrp x1, L_n51_core_interface_string_fffffff0072452b1@PAGE
add x1, x1, L_n51_core_interface_string_fffffff0072452b1@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb3bc
_n51_wifi_core_code_fffffff007ffb3bc:
// 0xfffffff007ffb3bc: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ffb3c0
_n51_wifi_core_code_fffffff007ffb3c0:
// 0xfffffff007ffb3c0: cbnz x19, #0xfffffff007ffb054
cbnz x19, _n51_wifi_core_code_fffffff007ffb054
.globl _n51_wifi_core_code_fffffff007ffb3c4
_n51_wifi_core_code_fffffff007ffb3c4:
// 0xfffffff007ffb3c4: mov w25, #0
mov w25, #0
.globl _n51_wifi_core_code_fffffff007ffb3c8
_n51_wifi_core_code_fffffff007ffb3c8:
// 0xfffffff007ffb3c8: mov w8, #0x1ba0
mov w8, #0x1ba0
.globl _n51_wifi_core_code_fffffff007ffb3cc
_n51_wifi_core_code_fffffff007ffb3cc:
// 0xfffffff007ffb3cc: add x24, x21, x8
add x24, x21, #1, lsl #12
add x24, x24, #3008
.globl _n51_wifi_core_code_fffffff007ffb3d0
_n51_wifi_core_code_fffffff007ffb3d0:
// 0xfffffff007ffb3d0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ffb3d4
_n51_wifi_core_code_fffffff007ffb3d4:
// 0xfffffff007ffb3d4: ldr x8, [x8, #0x758]
ldr x8, [x8, #1896]
.globl _n51_wifi_core_code_fffffff007ffb3d8
_n51_wifi_core_code_fffffff007ffb3d8:
// 0xfffffff007ffb3d8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffb3dc
_n51_wifi_core_code_fffffff007ffb3dc:
// 0xfffffff007ffb3dc: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ffb3e0
_n51_wifi_core_code_fffffff007ffb3e0:
// 0xfffffff007ffb3e0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffb3e4
_n51_wifi_core_code_fffffff007ffb3e4:
// 0xfffffff007ffb3e4: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ffb3e8
_n51_wifi_core_code_fffffff007ffb3e8:
// 0xfffffff007ffb3e8: tbnz w25, #0, #0xfffffff007ffaa64
tbnz w25, #0, _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffb3ec
_n51_wifi_core_code_fffffff007ffb3ec:
// 0xfffffff007ffb3ec: ldr x0, [x24]
ldr x0, [x24]
.globl _n51_wifi_core_code_fffffff007ffb3f0
_n51_wifi_core_code_fffffff007ffb3f0:
// 0xfffffff007ffb3f0: cbz x0, #0xfffffff007ffaa64
cbz x0, _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffb3f4
_n51_wifi_core_code_fffffff007ffb3f4:
// 0xfffffff007ffb3f4: ldr x8, [x21, #0x1db0]
ldr x8, [x21, #7632]
.globl _n51_wifi_core_code_fffffff007ffb3f8
_n51_wifi_core_code_fffffff007ffb3f8:
// 0xfffffff007ffb3f8: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff007ffb3fc
_n51_wifi_core_code_fffffff007ffb3fc:
// 0xfffffff007ffb3fc: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ffb400
_n51_wifi_core_code_fffffff007ffb400:
// 0xfffffff007ffb400: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ffb404
_n51_wifi_core_code_fffffff007ffb404:
// 0xfffffff007ffb404: b.ge #0xfffffff007ffb414
b.ge _n51_wifi_core_code_fffffff007ffb414
.globl _n51_wifi_core_code_fffffff007ffb408
_n51_wifi_core_code_fffffff007ffb408:
// 0xfffffff007ffb408: bl #0xfffffff00806abc8
bl _n51_wifi_core_code_fffffff00806abc8
.globl _n51_wifi_core_code_fffffff007ffb40c
_n51_wifi_core_code_fffffff007ffb40c:
// 0xfffffff007ffb40c: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007ffb410
_n51_wifi_core_code_fffffff007ffb410:
// 0xfffffff007ffb410: b #0xfffffff007ffaa64
b _n51_wifi_core_code_fffffff007ffaa64
.globl _n51_wifi_core_code_fffffff007ffb414
_n51_wifi_core_code_fffffff007ffb414:
// 0xfffffff007ffb414: mov w9, #0x2bfa
mov w9, #0x2bfa
.globl _n51_wifi_core_code_fffffff007ffb418
_n51_wifi_core_code_fffffff007ffb418:
// 0xfffffff007ffb418: adrp x10, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb41c
_n51_wifi_core_code_fffffff007ffb41c:
// 0xfffffff007ffb41c: add x10, x10, #0x267
adrp x10, L_n51_core_interface_string_fffffff007245267@PAGE
add x10, x10, L_n51_core_interface_string_fffffff007245267@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb420
_n51_wifi_core_code_fffffff007ffb420:
// 0xfffffff007ffb420: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff007ffb424
_n51_wifi_core_code_fffffff007ffb424:
// 0xfffffff007ffb424: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb428
_n51_wifi_core_code_fffffff007ffb428:
// 0xfffffff007ffb428: add x1, x1, #0x30a
adrp x1, L_n51_core_interface_string_fffffff00724530a@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00724530a@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb42c
_n51_wifi_core_code_fffffff007ffb42c:
// 0xfffffff007ffb42c: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff007ffb430
_n51_wifi_core_code_fffffff007ffb430:
// 0xfffffff007ffb430: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ffb434
_n51_wifi_core_code_fffffff007ffb434:
// 0xfffffff007ffb434: ldr x0, [x24]
ldr x0, [x24]
.globl _n51_wifi_core_code_fffffff007ffb438
_n51_wifi_core_code_fffffff007ffb438:
// 0xfffffff007ffb438: b #0xfffffff007ffb408
b _n51_wifi_core_code_fffffff007ffb408
.globl _n51_wifi_core_code_fffffff007ffb43c
_n51_wifi_core_code_fffffff007ffb43c:
// 0xfffffff007ffb43c: mov w9, #0x2bef
mov w9, #0x2bef
.globl _n51_wifi_core_code_fffffff007ffb440
_n51_wifi_core_code_fffffff007ffb440:
// 0xfffffff007ffb440: adrp x10, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb444
_n51_wifi_core_code_fffffff007ffb444:
// 0xfffffff007ffb444: add x10, x10, #0x267
adrp x10, L_n51_core_interface_string_fffffff007245267@PAGE
add x10, x10, L_n51_core_interface_string_fffffff007245267@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb448
_n51_wifi_core_code_fffffff007ffb448:
// 0xfffffff007ffb448: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff007ffb44c
_n51_wifi_core_code_fffffff007ffb44c:
// 0xfffffff007ffb44c: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb450
_n51_wifi_core_code_fffffff007ffb450:
// 0xfffffff007ffb450: add x1, x1, #0x2d7
adrp x1, L_n51_core_interface_string_fffffff0072452d7@PAGE
add x1, x1, L_n51_core_interface_string_fffffff0072452d7@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb454
_n51_wifi_core_code_fffffff007ffb454:
// 0xfffffff007ffb454: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff007ffb458
_n51_wifi_core_code_fffffff007ffb458:
// 0xfffffff007ffb458: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ffb45c
_n51_wifi_core_code_fffffff007ffb45c:
// 0xfffffff007ffb45c: ldr x0, [x24]
ldr x0, [x24]
.globl _n51_wifi_core_code_fffffff007ffb460
_n51_wifi_core_code_fffffff007ffb460:
// 0xfffffff007ffb460: b #0xfffffff007ffb088
b _n51_wifi_core_code_fffffff007ffb088
.globl _n51_wifi_core_code_fffffff007ffb464
_n51_wifi_core_code_fffffff007ffb464:
// 0xfffffff007ffb464: mov w8, #0x2bb1
mov w8, #0x2bb1
.globl _n51_wifi_core_code_fffffff007ffb468
_n51_wifi_core_code_fffffff007ffb468:
// 0xfffffff007ffb468: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb46c
_n51_wifi_core_code_fffffff007ffb46c:
// 0xfffffff007ffb46c: add x9, x9, #0x267
adrp x9, L_n51_core_interface_string_fffffff007245267@PAGE
add x9, x9, L_n51_core_interface_string_fffffff007245267@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb470
_n51_wifi_core_code_fffffff007ffb470:
// 0xfffffff007ffb470: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffb474
_n51_wifi_core_code_fffffff007ffb474:
// 0xfffffff007ffb474: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb478
_n51_wifi_core_code_fffffff007ffb478:
// 0xfffffff007ffb478: add x1, x1, #0x280
adrp x1, L_n51_core_interface_string_fffffff007245280@PAGE
add x1, x1, L_n51_core_interface_string_fffffff007245280@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb47c
_n51_wifi_core_code_fffffff007ffb47c:
// 0xfffffff007ffb47c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ffb480
_n51_wifi_core_code_fffffff007ffb480:
// 0xfffffff007ffb480: b #0xfffffff007ffb01c
b _n51_wifi_core_code_fffffff007ffb01c
.globl _n51_wifi_core_code_fffffff007ffb484
_n51_wifi_core_code_fffffff007ffb484:
// 0xfffffff007ffb484: mov w8, #0x2c10
mov w8, #0x2c10
.globl _n51_wifi_core_code_fffffff007ffb488
_n51_wifi_core_code_fffffff007ffb488:
// 0xfffffff007ffb488: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb48c
_n51_wifi_core_code_fffffff007ffb48c:
// 0xfffffff007ffb48c: add x9, x9, #0x267
adrp x9, L_n51_core_interface_string_fffffff007245267@PAGE
add x9, x9, L_n51_core_interface_string_fffffff007245267@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb490
_n51_wifi_core_code_fffffff007ffb490:
// 0xfffffff007ffb490: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffb494
_n51_wifi_core_code_fffffff007ffb494:
// 0xfffffff007ffb494: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb498
_n51_wifi_core_code_fffffff007ffb498:
// 0xfffffff007ffb498: add x1, x1, #0x336
adrp x1, L_n51_core_interface_string_fffffff007245336@PAGE
add x1, x1, L_n51_core_interface_string_fffffff007245336@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb49c
_n51_wifi_core_code_fffffff007ffb49c:
// 0xfffffff007ffb49c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ffb4a0
_n51_wifi_core_code_fffffff007ffb4a0:
// 0xfffffff007ffb4a0: b #0xfffffff007ffb158
b _n51_wifi_core_code_fffffff007ffb158
.globl _n51_wifi_core_code_fffffff00800003c
_n51_wifi_core_code_fffffff00800003c:
// 0xfffffff00800003c: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff008000040
_n51_wifi_core_code_fffffff008000040:
// 0xfffffff008000040: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008000044
_n51_wifi_core_code_fffffff008000044:
// 0xfffffff008000044: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008000048
_n51_wifi_core_code_fffffff008000048:
// 0xfffffff008000048: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00800004c
_n51_wifi_core_code_fffffff00800004c:
// 0xfffffff00800004c: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff008000050
_n51_wifi_core_code_fffffff008000050:
// 0xfffffff008000050: mov x21, x2
mov x21, x2
.globl _n51_wifi_core_code_fffffff008000054
_n51_wifi_core_code_fffffff008000054:
// 0xfffffff008000054: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008000058
_n51_wifi_core_code_fffffff008000058:
// 0xfffffff008000058: bl #0xfffffff0080019f4
bl _n51_wifi_core_code_fffffff0080019f4
.globl _n51_wifi_core_code_fffffff00800005c
_n51_wifi_core_code_fffffff00800005c:
// 0xfffffff00800005c: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008000060
_n51_wifi_core_code_fffffff008000060:
// 0xfffffff008000060: ldrb w8, [x21, #4]!
ldrb w8, [x21, #4]!
.globl _n51_wifi_core_code_fffffff008000064
_n51_wifi_core_code_fffffff008000064:
// 0xfffffff008000064: cbz w8, #0xfffffff008000078
cbz w8, _n51_wifi_core_code_fffffff008000078
.globl _n51_wifi_core_code_fffffff008000068
_n51_wifi_core_code_fffffff008000068:
// 0xfffffff008000068: cmp w8, #0x78
cmp w8, #0x78
.globl _n51_wifi_core_code_fffffff00800006c
_n51_wifi_core_code_fffffff00800006c:
// 0xfffffff00800006c: b.eq #0xfffffff008000078
b.eq _n51_wifi_core_code_fffffff008000078
.globl _n51_wifi_core_code_fffffff008000070
_n51_wifi_core_code_fffffff008000070:
// 0xfffffff008000070: cmp w8, #0x58
cmp w8, #0x58
.globl _n51_wifi_core_code_fffffff008000074
_n51_wifi_core_code_fffffff008000074:
// 0xfffffff008000074: b.ne #0xfffffff0080000f4
b.ne _n51_wifi_core_code_fffffff0080000f4
.globl _n51_wifi_core_code_fffffff008000078
_n51_wifi_core_code_fffffff008000078:
// 0xfffffff008000078: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00800007c
_n51_wifi_core_code_fffffff00800007c:
// 0xfffffff00800007c: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff008000080
_n51_wifi_core_code_fffffff008000080:
// 0xfffffff008000080: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008000084
_n51_wifi_core_code_fffffff008000084:
// 0xfffffff008000084: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008000088
_n51_wifi_core_code_fffffff008000088:
// 0xfffffff008000088: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00800008c
_n51_wifi_core_code_fffffff00800008c:
// 0xfffffff00800008c: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff008000090
_n51_wifi_core_code_fffffff008000090:
// 0xfffffff008000090: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008000094
_n51_wifi_core_code_fffffff008000094:
// 0xfffffff008000094: cbz w0, #0xfffffff0080000d0
cbz w0, _n51_wifi_core_code_fffffff0080000d0
.globl _n51_wifi_core_code_fffffff008000098
_n51_wifi_core_code_fffffff008000098:
// 0xfffffff008000098: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff00800009c
_n51_wifi_core_code_fffffff00800009c:
// 0xfffffff00800009c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080000a0
_n51_wifi_core_code_fffffff0080000a0:
// 0xfffffff0080000a0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080000a4
_n51_wifi_core_code_fffffff0080000a4:
// 0xfffffff0080000a4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080000a8
_n51_wifi_core_code_fffffff0080000a8:
// 0xfffffff0080000a8: b.ge #0xfffffff008000420
b.ge _n51_wifi_core_code_fffffff008000420
.globl _n51_wifi_core_code_fffffff0080000ac
_n51_wifi_core_code_fffffff0080000ac:
// 0xfffffff0080000ac: ldr x0, [x19, #0xe30]
ldr x0, [x19, #3664]
.globl _n51_wifi_core_code_fffffff0080000b0
_n51_wifi_core_code_fffffff0080000b0:
// 0xfffffff0080000b0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080000b4
_n51_wifi_core_code_fffffff0080000b4:
// 0xfffffff0080000b4: ldr x2, [x8, #0xe8]
ldr x2, [x8, #240]
.globl _n51_wifi_core_code_fffffff0080000b8
_n51_wifi_core_code_fffffff0080000b8:
// 0xfffffff0080000b8: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff0080000bc
_n51_wifi_core_code_fffffff0080000bc:
// 0xfffffff0080000bc: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff0080000c0
_n51_wifi_core_code_fffffff0080000c0:
// 0xfffffff0080000c0: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff0080000c4
_n51_wifi_core_code_fffffff0080000c4:
// 0xfffffff0080000c4: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080000c8
_n51_wifi_core_code_fffffff0080000c8:
// 0xfffffff0080000c8: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff0080000cc
_n51_wifi_core_code_fffffff0080000cc:
// 0xfffffff0080000cc: br x2
br x2
.globl _n51_wifi_core_code_fffffff0080000d0
_n51_wifi_core_code_fffffff0080000d0:
// 0xfffffff0080000d0: mov w8, #0
mov w8, #0
.globl _n51_wifi_core_code_fffffff0080000d4
_n51_wifi_core_code_fffffff0080000d4:
// 0xfffffff0080000d4: add x9, x19, #0xe40
add x9, x19, #3680
.globl _n51_wifi_core_code_fffffff0080000d8
_n51_wifi_core_code_fffffff0080000d8:
// 0xfffffff0080000d8: ldrb w10, [x19, #0xe40]
ldrb w10, [x19, #3680]
.globl _n51_wifi_core_code_fffffff0080000dc
_n51_wifi_core_code_fffffff0080000dc:
// 0xfffffff0080000dc: add x11, x19, #0xe38
add x11, x19, #3672
.globl _n51_wifi_core_code_fffffff0080000e0
_n51_wifi_core_code_fffffff0080000e0:
// 0xfffffff0080000e0: cmp w10, #0
cmp w10, #0
.globl _n51_wifi_core_code_fffffff0080000e4
_n51_wifi_core_code_fffffff0080000e4:
// 0xfffffff0080000e4: csel x9, x11, x9, eq
csel x9, x11, x9, eq
.globl _n51_wifi_core_code_fffffff0080000e8
_n51_wifi_core_code_fffffff0080000e8:
// 0xfffffff0080000e8: ldr w9, [x9]
ldr w9, [x9]
.globl _n51_wifi_core_code_fffffff0080000ec
_n51_wifi_core_code_fffffff0080000ec:
// 0xfffffff0080000ec: str w9, [x19, #0xe3c]
str w9, [x19, #3676]
.globl _n51_wifi_core_code_fffffff0080000f0
_n51_wifi_core_code_fffffff0080000f0:
// 0xfffffff0080000f0: b #0xfffffff008000174
b _n51_wifi_core_code_fffffff008000174
.globl _n51_wifi_core_code_fffffff0080000f4
_n51_wifi_core_code_fffffff0080000f4:
// 0xfffffff0080000f4: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080000f8
_n51_wifi_core_code_fffffff0080000f8:
// 0xfffffff0080000f8: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff0080000fc
_n51_wifi_core_code_fffffff0080000fc:
// 0xfffffff0080000fc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008000100
_n51_wifi_core_code_fffffff008000100:
// 0xfffffff008000100: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008000104
_n51_wifi_core_code_fffffff008000104:
// 0xfffffff008000104: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008000108
_n51_wifi_core_code_fffffff008000108:
// 0xfffffff008000108: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff00800010c
_n51_wifi_core_code_fffffff00800010c:
// 0xfffffff00800010c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008000110
_n51_wifi_core_code_fffffff008000110:
// 0xfffffff008000110: cbz w0, #0xfffffff00800015c
cbz w0, _n51_wifi_core_code_fffffff00800015c
.globl _n51_wifi_core_code_fffffff008000114
_n51_wifi_core_code_fffffff008000114:
// 0xfffffff008000114: mov w0, #0x2801
mov w0, #0x2801
.globl _n51_wifi_core_code_fffffff008000118
_n51_wifi_core_code_fffffff008000118:
// 0xfffffff008000118: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff00800011c
_n51_wifi_core_code_fffffff00800011c:
// 0xfffffff00800011c: ldr x8, [x19, #0x1db0]
ldr x8, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008000120
_n51_wifi_core_code_fffffff008000120:
// 0xfffffff008000120: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff008000124
_n51_wifi_core_code_fffffff008000124:
// 0xfffffff008000124: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008000128
_n51_wifi_core_code_fffffff008000128:
// 0xfffffff008000128: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00800012c
_n51_wifi_core_code_fffffff00800012c:
// 0xfffffff00800012c: b.lt #0xfffffff00800050c
b.lt _n51_wifi_core_code_fffffff00800050c
.globl _n51_wifi_core_code_fffffff008000130
_n51_wifi_core_code_fffffff008000130:
// 0xfffffff008000130: mov w9, #0x38f4
mov w9, #0x38f4
.globl _n51_wifi_core_code_fffffff008000134
_n51_wifi_core_code_fffffff008000134:
// 0xfffffff008000134: adrp x10, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000138
_n51_wifi_core_code_fffffff008000138:
// 0xfffffff008000138: add x10, x10, #0x277
adrp x10, L_n51_core_interface_string_fffffff00723d277@PAGE
add x10, x10, L_n51_core_interface_string_fffffff00723d277@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800013c
_n51_wifi_core_code_fffffff00800013c:
// 0xfffffff00800013c: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff008000140
_n51_wifi_core_code_fffffff008000140:
// 0xfffffff008000140: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000144
_n51_wifi_core_code_fffffff008000144:
// 0xfffffff008000144: add x1, x1, #0x286
adrp x1, L_n51_core_interface_string_fffffff00723d286@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d286@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000148
_n51_wifi_core_code_fffffff008000148:
// 0xfffffff008000148: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff00800014c
_n51_wifi_core_code_fffffff00800014c:
// 0xfffffff00800014c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008000150
_n51_wifi_core_code_fffffff008000150:
// 0xfffffff008000150: mov w0, #0x2801
mov w0, #0x2801
.globl _n51_wifi_core_code_fffffff008000154
_n51_wifi_core_code_fffffff008000154:
// 0xfffffff008000154: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff008000158
_n51_wifi_core_code_fffffff008000158:
// 0xfffffff008000158: b #0xfffffff00800050c
b _n51_wifi_core_code_fffffff00800050c
.globl _n51_wifi_core_code_fffffff00800015c
_n51_wifi_core_code_fffffff00800015c:
// 0xfffffff00800015c: ldrh w8, [x21]
ldrh w8, [x21]
.globl _n51_wifi_core_code_fffffff008000160
_n51_wifi_core_code_fffffff008000160:
// 0xfffffff008000160: ldrb w9, [x21, #2]
ldrb w9, [x21, #2]
.globl _n51_wifi_core_code_fffffff008000164
_n51_wifi_core_code_fffffff008000164:
// 0xfffffff008000164: strb w9, [x19, #0xe3e]
strb w9, [x19, #3678]
.globl _n51_wifi_core_code_fffffff008000168
_n51_wifi_core_code_fffffff008000168:
// 0xfffffff008000168: strh w8, [x19, #0xe3c]
strh w8, [x19, #3676]
.globl _n51_wifi_core_code_fffffff00800016c
_n51_wifi_core_code_fffffff00800016c:
// 0xfffffff00800016c: strb wzr, [x19, #0xe3f]
strb wzr, [x19, #3679]
.globl _n51_wifi_core_code_fffffff008000170
_n51_wifi_core_code_fffffff008000170:
// 0xfffffff008000170: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008000174
_n51_wifi_core_code_fffffff008000174:
// 0xfffffff008000174: mov w9, #0x165c
mov w9, #0x165c
.globl _n51_wifi_core_code_fffffff008000178
_n51_wifi_core_code_fffffff008000178:
// 0xfffffff008000178: strb w8, [x19, x9]
add x9, x9, #32
strb w8, [x19, x9]
sub x9, x9, #32
.globl _n51_wifi_core_code_fffffff00800017c
_n51_wifi_core_code_fffffff00800017c:
// 0xfffffff00800017c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008000180
_n51_wifi_core_code_fffffff008000180:
// 0xfffffff008000180: bl #0xfffffff0080019f4
bl _n51_wifi_core_code_fffffff0080019f4
.globl _n51_wifi_core_code_fffffff008000184
_n51_wifi_core_code_fffffff008000184:
// 0xfffffff008000184: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008000188
_n51_wifi_core_code_fffffff008000188:
// 0xfffffff008000188: ldr x0, [x19, #0xe30]
ldr x0, [x19, #3664]
.globl _n51_wifi_core_code_fffffff00800018c
_n51_wifi_core_code_fffffff00800018c:
// 0xfffffff00800018c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008000190
_n51_wifi_core_code_fffffff008000190:
// 0xfffffff008000190: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff008000194
_n51_wifi_core_code_fffffff008000194:
// 0xfffffff008000194: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008000198
_n51_wifi_core_code_fffffff008000198:
// 0xfffffff008000198: eor w8, w20, w21
eor w8, w20, w21
.globl _n51_wifi_core_code_fffffff00800019c
_n51_wifi_core_code_fffffff00800019c:
// 0xfffffff00800019c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080001a0
_n51_wifi_core_code_fffffff0080001a0:
// 0xfffffff0080001a0: b.ne #0xfffffff0080004e8
b.ne _n51_wifi_core_code_fffffff0080004e8
.globl _n51_wifi_core_code_fffffff0080001a4
_n51_wifi_core_code_fffffff0080001a4:
// 0xfffffff0080001a4: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff0080001a8
_n51_wifi_core_code_fffffff0080001a8:
// 0xfffffff0080001a8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080001ac
_n51_wifi_core_code_fffffff0080001ac:
// 0xfffffff0080001ac: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080001b0
_n51_wifi_core_code_fffffff0080001b0:
// 0xfffffff0080001b0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080001b4
_n51_wifi_core_code_fffffff0080001b4:
// 0xfffffff0080001b4: b.ge #0xfffffff008000440
b.ge _n51_wifi_core_code_fffffff008000440
.globl _n51_wifi_core_code_fffffff0080001b8
_n51_wifi_core_code_fffffff0080001b8:
// 0xfffffff0080001b8: cbz w21, #0xfffffff008000490
cbz w21, _n51_wifi_core_code_fffffff008000490
.globl _n51_wifi_core_code_fffffff0080001bc
_n51_wifi_core_code_fffffff0080001bc:
// 0xfffffff0080001bc: ldr x8, [x19, #0xa50]
ldr x8, [x19, #2672]
.globl _n51_wifi_core_code_fffffff0080001c0
_n51_wifi_core_code_fffffff0080001c0:
// 0xfffffff0080001c0: ldr x8, [x8, #0x7c0]
ldr x8, [x8, #0x7c0]
.globl _n51_wifi_core_code_fffffff0080001c4
_n51_wifi_core_code_fffffff0080001c4:
// 0xfffffff0080001c4: cbz x8, #0xfffffff008000270
cbz x8, _n51_wifi_core_code_fffffff008000270
.globl _n51_wifi_core_code_fffffff0080001c8
_n51_wifi_core_code_fffffff0080001c8:
// 0xfffffff0080001c8: add x20, x19, #0xa28
add x20, x19, #2632
.globl _n51_wifi_core_code_fffffff0080001cc
_n51_wifi_core_code_fffffff0080001cc:
// 0xfffffff0080001cc: str wzr, [sp, #0x24]
str wzr, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff0080001d0
_n51_wifi_core_code_fffffff0080001d0:
// 0xfffffff0080001d0: add x8, sp, #0x24
add x8, sp, #0x24
.globl _n51_wifi_core_code_fffffff0080001d4
_n51_wifi_core_code_fffffff0080001d4:
// 0xfffffff0080001d4: mov w9, #4
mov w9, #4
.globl _n51_wifi_core_code_fffffff0080001d8
_n51_wifi_core_code_fffffff0080001d8:
// 0xfffffff0080001d8: stp x8, x9, [sp, #0x28]
stp x8, x9, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff0080001dc
_n51_wifi_core_code_fffffff0080001dc:
// 0xfffffff0080001dc: ldr x0, [x20]
ldr x0, [x20]
.globl _n51_wifi_core_code_fffffff0080001e0
_n51_wifi_core_code_fffffff0080001e0:
// 0xfffffff0080001e0: strb wzr, [sp, #0x38]
strb wzr, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff0080001e4
_n51_wifi_core_code_fffffff0080001e4:
// 0xfffffff0080001e4: mov w8, #0x107
mov w8, #0x107
.globl _n51_wifi_core_code_fffffff0080001e8
_n51_wifi_core_code_fffffff0080001e8:
// 0xfffffff0080001e8: str w8, [sp, #0x3c]
str w8, [sp, #0x3c]
.globl _n51_wifi_core_code_fffffff0080001ec
_n51_wifi_core_code_fffffff0080001ec:
// 0xfffffff0080001ec: adrp x8, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff0080001f0
_n51_wifi_core_code_fffffff0080001f0:
// 0xfffffff0080001f0: add x8, x8, #0x3a6
adrp x8, L_n51_core_interface_string_fffffff00723d3a6@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723d3a6@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080001f4
_n51_wifi_core_code_fffffff0080001f4:
// 0xfffffff0080001f4: str x8, [sp, #0x40]
str x8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080001f8
_n51_wifi_core_code_fffffff0080001f8:
// 0xfffffff0080001f8: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff0080001fc
_n51_wifi_core_code_fffffff0080001fc:
// 0xfffffff0080001fc: str w8, [sp, #0x48]
str w8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008000200
_n51_wifi_core_code_fffffff008000200:
// 0xfffffff008000200: add x5, x0, #0x100
add x5, x0, #0x100
.globl _n51_wifi_core_code_fffffff008000204
_n51_wifi_core_code_fffffff008000204:
// 0xfffffff008000204: adrp x4, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008000208
_n51_wifi_core_code_fffffff008000208:
// 0xfffffff008000208: add x4, x4, #0x990
adrp x4, L_n51_core_interface_const_fffffff007043990@PAGE
add x4, x4, L_n51_core_interface_const_fffffff007043990@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800020c
_n51_wifi_core_code_fffffff00800020c:
// 0xfffffff00800020c: add x1, sp, #0x38
add x1, sp, #0x38
.globl _n51_wifi_core_code_fffffff008000210
_n51_wifi_core_code_fffffff008000210:
// 0xfffffff008000210: add x2, sp, #0x28
add x2, sp, #0x28
.globl _n51_wifi_core_code_fffffff008000214
_n51_wifi_core_code_fffffff008000214:
// 0xfffffff008000214: mov w6, #0
mov w6, #0
.globl _n51_wifi_core_code_fffffff008000218
_n51_wifi_core_code_fffffff008000218:
// 0xfffffff008000218: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff00800021c
_n51_wifi_core_code_fffffff00800021c:
// 0xfffffff00800021c: bl #0xfffffff008073c70
bl _n51_wifi_core_code_fffffff008073c70
.globl _n51_wifi_core_code_fffffff008000220
_n51_wifi_core_code_fffffff008000220:
// 0xfffffff008000220: cbz w0, #0xfffffff0080004e8
cbz w0, _n51_wifi_core_code_fffffff0080004e8
.globl _n51_wifi_core_code_fffffff008000224
_n51_wifi_core_code_fffffff008000224:
// 0xfffffff008000224: ldr x20, [x19, #0x1db0]
ldr x20, [x19, #7632]
.globl _n51_wifi_core_code_fffffff008000228
_n51_wifi_core_code_fffffff008000228:
// 0xfffffff008000228: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff00800022c
_n51_wifi_core_code_fffffff00800022c:
// 0xfffffff00800022c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008000230
_n51_wifi_core_code_fffffff008000230:
// 0xfffffff008000230: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008000234
_n51_wifi_core_code_fffffff008000234:
// 0xfffffff008000234: b.lt #0xfffffff00800050c
b.lt _n51_wifi_core_code_fffffff00800050c
.globl _n51_wifi_core_code_fffffff008000238
_n51_wifi_core_code_fffffff008000238:
// 0xfffffff008000238: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00800023c
_n51_wifi_core_code_fffffff00800023c:
// 0xfffffff00800023c: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff008000240
_n51_wifi_core_code_fffffff008000240:
// 0xfffffff008000240: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008000244
_n51_wifi_core_code_fffffff008000244:
// 0xfffffff008000244: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008000248
_n51_wifi_core_code_fffffff008000248:
// 0xfffffff008000248: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00800024c
_n51_wifi_core_code_fffffff00800024c:
// 0xfffffff00800024c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008000250
_n51_wifi_core_code_fffffff008000250:
// 0xfffffff008000250: mov w8, #0x392a
mov w8, #0x392a
.globl _n51_wifi_core_code_fffffff008000254
_n51_wifi_core_code_fffffff008000254:
// 0xfffffff008000254: adrp x9, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000258
_n51_wifi_core_code_fffffff008000258:
// 0xfffffff008000258: add x9, x9, #0x277
adrp x9, L_n51_core_interface_string_fffffff00723d277@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723d277@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800025c
_n51_wifi_core_code_fffffff00800025c:
// 0xfffffff00800025c: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008000260
_n51_wifi_core_code_fffffff008000260:
// 0xfffffff008000260: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008000264
_n51_wifi_core_code_fffffff008000264:
// 0xfffffff008000264: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000268
_n51_wifi_core_code_fffffff008000268:
// 0xfffffff008000268: add x1, x1, #0x3bc
adrp x1, L_n51_core_interface_string_fffffff00723d3bc@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d3bc@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800026c
_n51_wifi_core_code_fffffff00800026c:
// 0xfffffff00800026c: b #0xfffffff008000410
b _n51_wifi_core_code_fffffff008000410
.globl _n51_wifi_core_code_fffffff008000270
_n51_wifi_core_code_fffffff008000270:
// 0xfffffff008000270: ldr x8, [x19, #0xa78]
ldr x8, [x19, #2712]
.globl _n51_wifi_core_code_fffffff008000274
_n51_wifi_core_code_fffffff008000274:
// 0xfffffff008000274: ldrb w8, [x8, #0x2ea]
ldrb w8, [x8, #0x2ea]
.globl _n51_wifi_core_code_fffffff008000278
_n51_wifi_core_code_fffffff008000278:
// 0xfffffff008000278: cbz w8, #0xfffffff008000328
cbz w8, _n51_wifi_core_code_fffffff008000328
.globl _n51_wifi_core_code_fffffff00800027c
_n51_wifi_core_code_fffffff00800027c:
// 0xfffffff00800027c: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008000280
_n51_wifi_core_code_fffffff008000280:
// 0xfffffff008000280: str w8, [sp, #0x24]
str w8, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff008000284
_n51_wifi_core_code_fffffff008000284:
// 0xfffffff008000284: add x8, sp, #0x24
add x8, sp, #0x24
.globl _n51_wifi_core_code_fffffff008000288
_n51_wifi_core_code_fffffff008000288:
// 0xfffffff008000288: mov w9, #4
mov w9, #4
.globl _n51_wifi_core_code_fffffff00800028c
_n51_wifi_core_code_fffffff00800028c:
// 0xfffffff00800028c: stp x8, x9, [sp, #0x28]
stp x8, x9, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008000290
_n51_wifi_core_code_fffffff008000290:
// 0xfffffff008000290: ldr x0, [x19, #0xa28]
ldr x0, [x19, #2632]
.globl _n51_wifi_core_code_fffffff008000294
_n51_wifi_core_code_fffffff008000294:
// 0xfffffff008000294: strb wzr, [sp, #0x38]
strb wzr, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff008000298
_n51_wifi_core_code_fffffff008000298:
// 0xfffffff008000298: mov w8, #0x107
mov w8, #0x107
.globl _n51_wifi_core_code_fffffff00800029c
_n51_wifi_core_code_fffffff00800029c:
// 0xfffffff00800029c: str w8, [sp, #0x3c]
str w8, [sp, #0x3c]
.globl _n51_wifi_core_code_fffffff0080002a0
_n51_wifi_core_code_fffffff0080002a0:
// 0xfffffff0080002a0: adrp x8, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff0080002a4
_n51_wifi_core_code_fffffff0080002a4:
// 0xfffffff0080002a4: add x8, x8, #0x186
adrp x8, L_n51_core_interface_string_fffffff00725a186@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00725a186@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080002a8
_n51_wifi_core_code_fffffff0080002a8:
// 0xfffffff0080002a8: str x8, [sp, #0x40]
str x8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080002ac
_n51_wifi_core_code_fffffff0080002ac:
// 0xfffffff0080002ac: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff0080002b0
_n51_wifi_core_code_fffffff0080002b0:
// 0xfffffff0080002b0: str w8, [sp, #0x48]
str w8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff0080002b4
_n51_wifi_core_code_fffffff0080002b4:
// 0xfffffff0080002b4: add x5, x0, #0x100
add x5, x0, #0x100
.globl _n51_wifi_core_code_fffffff0080002b8
_n51_wifi_core_code_fffffff0080002b8:
// 0xfffffff0080002b8: adrp x4, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080002bc
_n51_wifi_core_code_fffffff0080002bc:
// 0xfffffff0080002bc: add x4, x4, #0x990
adrp x4, L_n51_core_interface_const_fffffff007043990@PAGE
add x4, x4, L_n51_core_interface_const_fffffff007043990@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080002c0
_n51_wifi_core_code_fffffff0080002c0:
// 0xfffffff0080002c0: add x1, sp, #0x38
add x1, sp, #0x38
.globl _n51_wifi_core_code_fffffff0080002c4
_n51_wifi_core_code_fffffff0080002c4:
// 0xfffffff0080002c4: add x2, sp, #0x28
add x2, sp, #0x28
.globl _n51_wifi_core_code_fffffff0080002c8
_n51_wifi_core_code_fffffff0080002c8:
// 0xfffffff0080002c8: mov w6, #0
mov w6, #0
.globl _n51_wifi_core_code_fffffff0080002cc
_n51_wifi_core_code_fffffff0080002cc:
// 0xfffffff0080002cc: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff0080002d0
_n51_wifi_core_code_fffffff0080002d0:
// 0xfffffff0080002d0: bl #0xfffffff008073c70
bl _n51_wifi_core_code_fffffff008073c70
.globl _n51_wifi_core_code_fffffff0080002d4
_n51_wifi_core_code_fffffff0080002d4:
// 0xfffffff0080002d4: cbz w0, #0xfffffff008000328
cbz w0, _n51_wifi_core_code_fffffff008000328
.globl _n51_wifi_core_code_fffffff0080002d8
_n51_wifi_core_code_fffffff0080002d8:
// 0xfffffff0080002d8: ldr x20, [x19, #0x1db0]
ldr x20, [x19, #7632]
.globl _n51_wifi_core_code_fffffff0080002dc
_n51_wifi_core_code_fffffff0080002dc:
// 0xfffffff0080002dc: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff0080002e0
_n51_wifi_core_code_fffffff0080002e0:
// 0xfffffff0080002e0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080002e4
_n51_wifi_core_code_fffffff0080002e4:
// 0xfffffff0080002e4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080002e8
_n51_wifi_core_code_fffffff0080002e8:
// 0xfffffff0080002e8: b.lt #0xfffffff00800050c
b.lt _n51_wifi_core_code_fffffff00800050c
.globl _n51_wifi_core_code_fffffff0080002ec
_n51_wifi_core_code_fffffff0080002ec:
// 0xfffffff0080002ec: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080002f0
_n51_wifi_core_code_fffffff0080002f0:
// 0xfffffff0080002f0: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff0080002f4
_n51_wifi_core_code_fffffff0080002f4:
// 0xfffffff0080002f4: ldr w22, [sp, #0x24]
ldr w22, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff0080002f8
_n51_wifi_core_code_fffffff0080002f8:
// 0xfffffff0080002f8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff0080002fc
_n51_wifi_core_code_fffffff0080002fc:
// 0xfffffff0080002fc: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008000300
_n51_wifi_core_code_fffffff008000300:
// 0xfffffff008000300: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008000304
_n51_wifi_core_code_fffffff008000304:
// 0xfffffff008000304: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008000308
_n51_wifi_core_code_fffffff008000308:
// 0xfffffff008000308: stp x22, x0, [sp, #0x10]
stp x22, x0, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00800030c
_n51_wifi_core_code_fffffff00800030c:
// 0xfffffff00800030c: mov w8, #0x3915
mov w8, #0x3915
.globl _n51_wifi_core_code_fffffff008000310
_n51_wifi_core_code_fffffff008000310:
// 0xfffffff008000310: adrp x9, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000314
_n51_wifi_core_code_fffffff008000314:
// 0xfffffff008000314: add x9, x9, #0x277
adrp x9, L_n51_core_interface_string_fffffff00723d277@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723d277@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000318
_n51_wifi_core_code_fffffff008000318:
// 0xfffffff008000318: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00800031c
_n51_wifi_core_code_fffffff00800031c:
// 0xfffffff00800031c: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000320
_n51_wifi_core_code_fffffff008000320:
// 0xfffffff008000320: add x1, x1, #0x33a
adrp x1, L_n51_core_interface_string_fffffff00723d33a@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d33a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000324
_n51_wifi_core_code_fffffff008000324:
// 0xfffffff008000324: b #0xfffffff008000410
b _n51_wifi_core_code_fffffff008000410
.globl _n51_wifi_core_code_fffffff008000328
_n51_wifi_core_code_fffffff008000328:
// 0xfffffff008000328: add x20, x19, #0xa28
add x20, x19, #2632
.globl _n51_wifi_core_code_fffffff00800032c
_n51_wifi_core_code_fffffff00800032c:
// 0xfffffff00800032c: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008000330
_n51_wifi_core_code_fffffff008000330:
// 0xfffffff008000330: str w8, [sp, #0x24]
str w8, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff008000334
_n51_wifi_core_code_fffffff008000334:
// 0xfffffff008000334: add x8, sp, #0x24
add x8, sp, #0x24
.globl _n51_wifi_core_code_fffffff008000338
_n51_wifi_core_code_fffffff008000338:
// 0xfffffff008000338: mov w9, #4
mov w9, #4
.globl _n51_wifi_core_code_fffffff00800033c
_n51_wifi_core_code_fffffff00800033c:
// 0xfffffff00800033c: stp x8, x9, [sp, #0x28]
stp x8, x9, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008000340
_n51_wifi_core_code_fffffff008000340:
// 0xfffffff008000340: ldr x0, [x20]
ldr x0, [x20]
.globl _n51_wifi_core_code_fffffff008000344
_n51_wifi_core_code_fffffff008000344:
// 0xfffffff008000344: strb wzr, [sp, #0x38]
strb wzr, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff008000348
_n51_wifi_core_code_fffffff008000348:
// 0xfffffff008000348: mov w8, #0x107
mov w8, #0x107
.globl _n51_wifi_core_code_fffffff00800034c
_n51_wifi_core_code_fffffff00800034c:
// 0xfffffff00800034c: str w8, [sp, #0x3c]
str w8, [sp, #0x3c]
.globl _n51_wifi_core_code_fffffff008000350
_n51_wifi_core_code_fffffff008000350:
// 0xfffffff008000350: adrp x8, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff008000354
_n51_wifi_core_code_fffffff008000354:
// 0xfffffff008000354: add x8, x8, #0x1c5
adrp x8, L_n51_core_interface_string_fffffff00725a1c5@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00725a1c5@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000358
_n51_wifi_core_code_fffffff008000358:
// 0xfffffff008000358: str x8, [sp, #0x40]
str x8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00800035c
_n51_wifi_core_code_fffffff00800035c:
// 0xfffffff00800035c: mov w21, #6
mov w21, #6
.globl _n51_wifi_core_code_fffffff008000360
_n51_wifi_core_code_fffffff008000360:
// 0xfffffff008000360: str w21, [sp, #0x48]
str w21, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008000364
_n51_wifi_core_code_fffffff008000364:
// 0xfffffff008000364: add x5, x0, #0x100
add x5, x0, #0x100
.globl _n51_wifi_core_code_fffffff008000368
_n51_wifi_core_code_fffffff008000368:
// 0xfffffff008000368: adrp x4, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00800036c
_n51_wifi_core_code_fffffff00800036c:
// 0xfffffff00800036c: add x4, x4, #0x990
adrp x4, L_n51_core_interface_const_fffffff007043990@PAGE
add x4, x4, L_n51_core_interface_const_fffffff007043990@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000370
_n51_wifi_core_code_fffffff008000370:
// 0xfffffff008000370: add x1, sp, #0x38
add x1, sp, #0x38
.globl _n51_wifi_core_code_fffffff008000374
_n51_wifi_core_code_fffffff008000374:
// 0xfffffff008000374: add x2, sp, #0x28
add x2, sp, #0x28
.globl _n51_wifi_core_code_fffffff008000378
_n51_wifi_core_code_fffffff008000378:
// 0xfffffff008000378: mov w6, #0
mov w6, #0
.globl _n51_wifi_core_code_fffffff00800037c
_n51_wifi_core_code_fffffff00800037c:
// 0xfffffff00800037c: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff008000380
_n51_wifi_core_code_fffffff008000380:
// 0xfffffff008000380: bl #0xfffffff008073c70
bl _n51_wifi_core_code_fffffff008073c70
.globl _n51_wifi_core_code_fffffff008000384
_n51_wifi_core_code_fffffff008000384:
// 0xfffffff008000384: cbz w0, #0xfffffff0080001cc
cbz w0, _n51_wifi_core_code_fffffff0080001cc
.globl _n51_wifi_core_code_fffffff008000388
_n51_wifi_core_code_fffffff008000388:
// 0xfffffff008000388: ldr x0, [x20]
ldr x0, [x20]
.globl _n51_wifi_core_code_fffffff00800038c
_n51_wifi_core_code_fffffff00800038c:
// 0xfffffff00800038c: strb wzr, [sp, #0x38]
strb wzr, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff008000390
_n51_wifi_core_code_fffffff008000390:
// 0xfffffff008000390: mov w8, #0x2f
mov w8, #0x2f
.globl _n51_wifi_core_code_fffffff008000394
_n51_wifi_core_code_fffffff008000394:
// 0xfffffff008000394: str w8, [sp, #0x3c]
str w8, [sp, #0x3c]
.globl _n51_wifi_core_code_fffffff008000398
_n51_wifi_core_code_fffffff008000398:
// 0xfffffff008000398: str xzr, [sp, #0x40]
str xzr, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00800039c
_n51_wifi_core_code_fffffff00800039c:
// 0xfffffff00800039c: str w21, [sp, #0x48]
str w21, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff0080003a0
_n51_wifi_core_code_fffffff0080003a0:
// 0xfffffff0080003a0: add x5, x0, #0x100
add x5, x0, #0x100
.globl _n51_wifi_core_code_fffffff0080003a4
_n51_wifi_core_code_fffffff0080003a4:
// 0xfffffff0080003a4: adrp x4, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080003a8
_n51_wifi_core_code_fffffff0080003a8:
// 0xfffffff0080003a8: add x4, x4, #0x990
adrp x4, L_n51_core_interface_const_fffffff007043990@PAGE
add x4, x4, L_n51_core_interface_const_fffffff007043990@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080003ac
_n51_wifi_core_code_fffffff0080003ac:
// 0xfffffff0080003ac: add x1, sp, #0x38
add x1, sp, #0x38
.globl _n51_wifi_core_code_fffffff0080003b0
_n51_wifi_core_code_fffffff0080003b0:
// 0xfffffff0080003b0: add x2, sp, #0x28
add x2, sp, #0x28
.globl _n51_wifi_core_code_fffffff0080003b4
_n51_wifi_core_code_fffffff0080003b4:
// 0xfffffff0080003b4: mov w6, #0
mov w6, #0
.globl _n51_wifi_core_code_fffffff0080003b8
_n51_wifi_core_code_fffffff0080003b8:
// 0xfffffff0080003b8: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff0080003bc
_n51_wifi_core_code_fffffff0080003bc:
// 0xfffffff0080003bc: bl #0xfffffff008073c70
bl _n51_wifi_core_code_fffffff008073c70
.globl _n51_wifi_core_code_fffffff0080003c0
_n51_wifi_core_code_fffffff0080003c0:
// 0xfffffff0080003c0: cbz w0, #0xfffffff0080001cc
cbz w0, _n51_wifi_core_code_fffffff0080001cc
.globl _n51_wifi_core_code_fffffff0080003c4
_n51_wifi_core_code_fffffff0080003c4:
// 0xfffffff0080003c4: ldr x20, [x19, #0x1db0]
ldr x20, [x19, #7632]
.globl _n51_wifi_core_code_fffffff0080003c8
_n51_wifi_core_code_fffffff0080003c8:
// 0xfffffff0080003c8: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff0080003cc
_n51_wifi_core_code_fffffff0080003cc:
// 0xfffffff0080003cc: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080003d0
_n51_wifi_core_code_fffffff0080003d0:
// 0xfffffff0080003d0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080003d4
_n51_wifi_core_code_fffffff0080003d4:
// 0xfffffff0080003d4: b.lt #0xfffffff00800050c
b.lt _n51_wifi_core_code_fffffff00800050c
.globl _n51_wifi_core_code_fffffff0080003d8
_n51_wifi_core_code_fffffff0080003d8:
// 0xfffffff0080003d8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080003dc
_n51_wifi_core_code_fffffff0080003dc:
// 0xfffffff0080003dc: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff0080003e0
_n51_wifi_core_code_fffffff0080003e0:
// 0xfffffff0080003e0: ldr w22, [sp, #0x24]
ldr w22, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff0080003e4
_n51_wifi_core_code_fffffff0080003e4:
// 0xfffffff0080003e4: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff0080003e8
_n51_wifi_core_code_fffffff0080003e8:
// 0xfffffff0080003e8: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080003ec
_n51_wifi_core_code_fffffff0080003ec:
// 0xfffffff0080003ec: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080003f0
_n51_wifi_core_code_fffffff0080003f0:
// 0xfffffff0080003f0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080003f4
_n51_wifi_core_code_fffffff0080003f4:
// 0xfffffff0080003f4: stp x22, x0, [sp, #0x10]
stp x22, x0, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080003f8
_n51_wifi_core_code_fffffff0080003f8:
// 0xfffffff0080003f8: mov w8, #0x3920
mov w8, #0x3920
.globl _n51_wifi_core_code_fffffff0080003fc
_n51_wifi_core_code_fffffff0080003fc:
// 0xfffffff0080003fc: adrp x9, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000400
_n51_wifi_core_code_fffffff008000400:
// 0xfffffff008000400: add x9, x9, #0x277
adrp x9, L_n51_core_interface_string_fffffff00723d277@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723d277@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000404
_n51_wifi_core_code_fffffff008000404:
// 0xfffffff008000404: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008000408
_n51_wifi_core_code_fffffff008000408:
// 0xfffffff008000408: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff00800040c
_n51_wifi_core_code_fffffff00800040c:
// 0xfffffff00800040c: add x1, x1, #0x370
adrp x1, L_n51_core_interface_string_fffffff00723d370@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d370@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000410
_n51_wifi_core_code_fffffff008000410:
// 0xfffffff008000410: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008000414
_n51_wifi_core_code_fffffff008000414:
// 0xfffffff008000414: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008000418
_n51_wifi_core_code_fffffff008000418:
// 0xfffffff008000418: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00800041c
_n51_wifi_core_code_fffffff00800041c:
// 0xfffffff00800041c: b #0xfffffff00800050c
b _n51_wifi_core_code_fffffff00800050c
.globl _n51_wifi_core_code_fffffff008000420
_n51_wifi_core_code_fffffff008000420:
// 0xfffffff008000420: mov w8, #0x38e9
mov w8, #0x38e9
.globl _n51_wifi_core_code_fffffff008000424
_n51_wifi_core_code_fffffff008000424:
// 0xfffffff008000424: adrp x9, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000428
_n51_wifi_core_code_fffffff008000428:
// 0xfffffff008000428: add x9, x9, #0x277
adrp x9, L_n51_core_interface_string_fffffff00723d277@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723d277@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800042c
_n51_wifi_core_code_fffffff00800042c:
// 0xfffffff00800042c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008000430
_n51_wifi_core_code_fffffff008000430:
// 0xfffffff008000430: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000434
_n51_wifi_core_code_fffffff008000434:
// 0xfffffff008000434: add x1, x1, #0x221
adrp x1, L_n51_core_interface_string_fffffff00723d221@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d221@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000438
_n51_wifi_core_code_fffffff008000438:
// 0xfffffff008000438: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00800043c
_n51_wifi_core_code_fffffff00800043c:
// 0xfffffff00800043c: b #0xfffffff0080000ac
b _n51_wifi_core_code_fffffff0080000ac
.globl _n51_wifi_core_code_fffffff008000440
_n51_wifi_core_code_fffffff008000440:
// 0xfffffff008000440: adrp x8, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000444
_n51_wifi_core_code_fffffff008000444:
// 0xfffffff008000444: add x8, x8, #0x2dd
adrp x8, L_n51_core_interface_string_fffffff00723d2dd@PAGE
add x8, x8, L_n51_core_interface_string_fffffff00723d2dd@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000448
_n51_wifi_core_code_fffffff008000448:
// 0xfffffff008000448: adrp x9, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff00800044c
_n51_wifi_core_code_fffffff00800044c:
// 0xfffffff00800044c: add x9, x9, #0x2d5
adrp x9, L_n51_core_interface_string_fffffff00723d2d5@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723d2d5@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000450
_n51_wifi_core_code_fffffff008000450:
// 0xfffffff008000450: cmp w21, #0
cmp w21, #0
.globl _n51_wifi_core_code_fffffff008000454
_n51_wifi_core_code_fffffff008000454:
// 0xfffffff008000454: csel x8, x9, x8, ne
csel x8, x9, x8, ne
.globl _n51_wifi_core_code_fffffff008000458
_n51_wifi_core_code_fffffff008000458:
// 0xfffffff008000458: adrp x9, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff00800045c
_n51_wifi_core_code_fffffff00800045c:
// 0xfffffff00800045c: add x9, x9, #0x2ef
adrp x9, L_n51_core_interface_string_fffffff00723d2ef@PAGE
add x9, x9, L_n51_core_interface_string_fffffff00723d2ef@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000460
_n51_wifi_core_code_fffffff008000460:
// 0xfffffff008000460: adrp x10, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000464
_n51_wifi_core_code_fffffff008000464:
// 0xfffffff008000464: add x10, x10, #0x2e6
adrp x10, L_n51_core_interface_string_fffffff00723d2e6@PAGE
add x10, x10, L_n51_core_interface_string_fffffff00723d2e6@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000468
_n51_wifi_core_code_fffffff008000468:
// 0xfffffff008000468: csel x9, x10, x9, ne
csel x9, x10, x9, ne
.globl _n51_wifi_core_code_fffffff00800046c
_n51_wifi_core_code_fffffff00800046c:
// 0xfffffff00800046c: mov w10, #0x3904
mov w10, #0x3904
.globl _n51_wifi_core_code_fffffff008000470
_n51_wifi_core_code_fffffff008000470:
// 0xfffffff008000470: adrp x11, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000474
_n51_wifi_core_code_fffffff008000474:
// 0xfffffff008000474: add x11, x11, #0x277
adrp x11, L_n51_core_interface_string_fffffff00723d277@PAGE
add x11, x11, L_n51_core_interface_string_fffffff00723d277@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000478
_n51_wifi_core_code_fffffff008000478:
// 0xfffffff008000478: stp x11, x10, [sp]
stp x11, x10, [sp]
.globl _n51_wifi_core_code_fffffff00800047c
_n51_wifi_core_code_fffffff00800047c:
// 0xfffffff00800047c: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008000480
_n51_wifi_core_code_fffffff008000480:
// 0xfffffff008000480: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000484
_n51_wifi_core_code_fffffff008000484:
// 0xfffffff008000484: add x1, x1, #0x2f9
adrp x1, L_n51_core_interface_string_fffffff00723d2f9@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d2f9@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000488
_n51_wifi_core_code_fffffff008000488:
// 0xfffffff008000488: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00800048c
_n51_wifi_core_code_fffffff00800048c:
// 0xfffffff00800048c: cbnz w21, #0xfffffff0080001bc
cbnz w21, _n51_wifi_core_code_fffffff0080001bc
.globl _n51_wifi_core_code_fffffff008000490
_n51_wifi_core_code_fffffff008000490:
// 0xfffffff008000490: ldr x0, [x19, #0xa50]
ldr x0, [x19, #2672]
.globl _n51_wifi_core_code_fffffff008000494
_n51_wifi_core_code_fffffff008000494:
// 0xfffffff008000494: ldr x8, [x0, #0x7c0]
ldr x8, [x0, #0x7c0]
.globl _n51_wifi_core_code_fffffff008000498
_n51_wifi_core_code_fffffff008000498:
// 0xfffffff008000498: cbz x8, #0xfffffff0080004bc
cbz x8, _n51_wifi_core_code_fffffff0080004bc
.globl _n51_wifi_core_code_fffffff00800049c
_n51_wifi_core_code_fffffff00800049c:
// 0xfffffff00800049c: ldr x8, [x19, #0x1db0]
ldr x8, [x19, #7632]
.globl _n51_wifi_core_code_fffffff0080004a0
_n51_wifi_core_code_fffffff0080004a0:
// 0xfffffff0080004a0: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff0080004a4
_n51_wifi_core_code_fffffff0080004a4:
// 0xfffffff0080004a4: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff0080004a8
_n51_wifi_core_code_fffffff0080004a8:
// 0xfffffff0080004a8: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff0080004ac
_n51_wifi_core_code_fffffff0080004ac:
// 0xfffffff0080004ac: b.ge #0xfffffff008000520
b.ge _n51_wifi_core_code_fffffff008000520
.globl _n51_wifi_core_code_fffffff0080004b0
_n51_wifi_core_code_fffffff0080004b0:
// 0xfffffff0080004b0: mov w1, #8
mov w1, #8
.globl _n51_wifi_core_code_fffffff0080004b4
_n51_wifi_core_code_fffffff0080004b4:
// 0xfffffff0080004b4: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff0080004b8
_n51_wifi_core_code_fffffff0080004b8:
// 0xfffffff0080004b8: bl #0xfffffff00804314c
bl _n51_wifi_core_code_fffffff00804314c
.globl _n51_wifi_core_code_fffffff0080004bc
_n51_wifi_core_code_fffffff0080004bc:
// 0xfffffff0080004bc: ldr x20, [x19, #0xa40]
ldr x20, [x19, #2656]
.globl _n51_wifi_core_code_fffffff0080004c0
_n51_wifi_core_code_fffffff0080004c0:
// 0xfffffff0080004c0: ldr x0, [x20, #0x58]
ldr x0, [x20, #0x58]
.globl _n51_wifi_core_code_fffffff0080004c4
_n51_wifi_core_code_fffffff0080004c4:
// 0xfffffff0080004c4: cbz x0, #0xfffffff0080004d4
cbz x0, _n51_wifi_core_code_fffffff0080004d4
.globl _n51_wifi_core_code_fffffff0080004c8
_n51_wifi_core_code_fffffff0080004c8:
// 0xfffffff0080004c8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080004cc
_n51_wifi_core_code_fffffff0080004cc:
// 0xfffffff0080004cc: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff0080004d0
_n51_wifi_core_code_fffffff0080004d0:
// 0xfffffff0080004d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080004d4
_n51_wifi_core_code_fffffff0080004d4:
// 0xfffffff0080004d4: ldr x0, [x20, #0x60]
ldr x0, [x20, #0x60]
.globl _n51_wifi_core_code_fffffff0080004d8
_n51_wifi_core_code_fffffff0080004d8:
// 0xfffffff0080004d8: cbz x0, #0xfffffff0080004e8
cbz x0, _n51_wifi_core_code_fffffff0080004e8
.globl _n51_wifi_core_code_fffffff0080004dc
_n51_wifi_core_code_fffffff0080004dc:
// 0xfffffff0080004dc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080004e0
_n51_wifi_core_code_fffffff0080004e0:
// 0xfffffff0080004e0: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff0080004e4
_n51_wifi_core_code_fffffff0080004e4:
// 0xfffffff0080004e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080004e8
_n51_wifi_core_code_fffffff0080004e8:
// 0xfffffff0080004e8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080004ec
_n51_wifi_core_code_fffffff0080004ec:
// 0xfffffff0080004ec: bl #0xfffffff0080019f4
bl _n51_wifi_core_code_fffffff0080019f4
.globl _n51_wifi_core_code_fffffff0080004f0
_n51_wifi_core_code_fffffff0080004f0:
// 0xfffffff0080004f0: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080004f4
_n51_wifi_core_code_fffffff0080004f4:
// 0xfffffff0080004f4: cbz w0, #0xfffffff008000500
cbz w0, _n51_wifi_core_code_fffffff008000500
.globl _n51_wifi_core_code_fffffff0080004f8
_n51_wifi_core_code_fffffff0080004f8:
// 0xfffffff0080004f8: ldr x8, [x8, #0x908]
ldr x8, [x8, #2392]
.globl _n51_wifi_core_code_fffffff0080004fc
_n51_wifi_core_code_fffffff0080004fc:
// 0xfffffff0080004fc: b #0xfffffff008000504
b _n51_wifi_core_code_fffffff008000504
.globl _n51_wifi_core_code_fffffff008000500
_n51_wifi_core_code_fffffff008000500:
// 0xfffffff008000500: ldr x8, [x8, #0x900]
ldr x8, [x8, #2384]
.globl _n51_wifi_core_code_fffffff008000504
_n51_wifi_core_code_fffffff008000504:
// 0xfffffff008000504: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008000508
_n51_wifi_core_code_fffffff008000508:
// 0xfffffff008000508: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00800050c
_n51_wifi_core_code_fffffff00800050c:
// 0xfffffff00800050c: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008000510
_n51_wifi_core_code_fffffff008000510:
// 0xfffffff008000510: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008000514
_n51_wifi_core_code_fffffff008000514:
// 0xfffffff008000514: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008000518
_n51_wifi_core_code_fffffff008000518:
// 0xfffffff008000518: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff00800051c
_n51_wifi_core_code_fffffff00800051c:
// 0xfffffff00800051c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008000520
_n51_wifi_core_code_fffffff008000520:
// 0xfffffff008000520: mov w9, #0x3930
mov w9, #0x3930
.globl _n51_wifi_core_code_fffffff008000524
_n51_wifi_core_code_fffffff008000524:
// 0xfffffff008000524: adrp x10, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000528
_n51_wifi_core_code_fffffff008000528:
// 0xfffffff008000528: add x10, x10, #0x277
adrp x10, L_n51_core_interface_string_fffffff00723d277@PAGE
add x10, x10, L_n51_core_interface_string_fffffff00723d277@PAGEOFF
.globl _n51_wifi_core_code_fffffff00800052c
_n51_wifi_core_code_fffffff00800052c:
// 0xfffffff00800052c: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff008000530
_n51_wifi_core_code_fffffff008000530:
// 0xfffffff008000530: adrp x1, #0xfffffff00723d000
nop
.globl _n51_wifi_core_code_fffffff008000534
_n51_wifi_core_code_fffffff008000534:
// 0xfffffff008000534: add x1, x1, #0x3f7
adrp x1, L_n51_core_interface_string_fffffff00723d3f7@PAGE
add x1, x1, L_n51_core_interface_string_fffffff00723d3f7@PAGEOFF
.globl _n51_wifi_core_code_fffffff008000538
_n51_wifi_core_code_fffffff008000538:
// 0xfffffff008000538: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff00800053c
_n51_wifi_core_code_fffffff00800053c:
// 0xfffffff00800053c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008000540
_n51_wifi_core_code_fffffff008000540:
// 0xfffffff008000540: ldr x0, [x19, #0xa50]
ldr x0, [x19, #2672]
.globl _n51_wifi_core_code_fffffff008000544
_n51_wifi_core_code_fffffff008000544:
// 0xfffffff008000544: b #0xfffffff0080004b0
b _n51_wifi_core_code_fffffff0080004b0
.section __TEXT_EXEC,__switch,regular
.p2align 2
.globl _n51_wifi_core_code_fffffff007ffa940
_n51_wifi_core_code_fffffff007ffa940:
.long _n51_wifi_core_code_fffffff007ffa100-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa944
_n51_wifi_core_code_fffffff007ffa944:
.long _n51_wifi_core_code_fffffff007ffa54c-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa948
_n51_wifi_core_code_fffffff007ffa948:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa94c
_n51_wifi_core_code_fffffff007ffa94c:
.long _n51_wifi_core_code_fffffff007ffa558-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa950
_n51_wifi_core_code_fffffff007ffa950:
.long _n51_wifi_core_code_fffffff007ffa564-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa954
_n51_wifi_core_code_fffffff007ffa954:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa958
_n51_wifi_core_code_fffffff007ffa958:
.long _n51_wifi_core_code_fffffff007ffa570-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa95c
_n51_wifi_core_code_fffffff007ffa95c:
.long _n51_wifi_core_code_fffffff007ffa57c-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa960
_n51_wifi_core_code_fffffff007ffa960:
.long _n51_wifi_core_code_fffffff007ffa588-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa964
_n51_wifi_core_code_fffffff007ffa964:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa968
_n51_wifi_core_code_fffffff007ffa968:
.long _n51_wifi_core_code_fffffff007ffa594-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa96c
_n51_wifi_core_code_fffffff007ffa96c:
.long _n51_wifi_core_code_fffffff007ffa5a0-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa970
_n51_wifi_core_code_fffffff007ffa970:
.long _n51_wifi_core_code_fffffff007ffa5ac-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa974
_n51_wifi_core_code_fffffff007ffa974:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa978
_n51_wifi_core_code_fffffff007ffa978:
.long _n51_wifi_core_code_fffffff007ffa5b8-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa97c
_n51_wifi_core_code_fffffff007ffa97c:
.long _n51_wifi_core_code_fffffff007ffa5c4-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa980
_n51_wifi_core_code_fffffff007ffa980:
.long _n51_wifi_core_code_fffffff007ffa5d0-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa984
_n51_wifi_core_code_fffffff007ffa984:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa988
_n51_wifi_core_code_fffffff007ffa988:
.long _n51_wifi_core_code_fffffff007ffa5dc-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa98c
_n51_wifi_core_code_fffffff007ffa98c:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa990
_n51_wifi_core_code_fffffff007ffa990:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa994
_n51_wifi_core_code_fffffff007ffa994:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa998
_n51_wifi_core_code_fffffff007ffa998:
.long _n51_wifi_core_code_fffffff007ffa5e8-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa99c
_n51_wifi_core_code_fffffff007ffa99c:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9a0
_n51_wifi_core_code_fffffff007ffa9a0:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9a4
_n51_wifi_core_code_fffffff007ffa9a4:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9a8
_n51_wifi_core_code_fffffff007ffa9a8:
.long _n51_wifi_core_code_fffffff007ffa5f4-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9ac
_n51_wifi_core_code_fffffff007ffa9ac:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9b0
_n51_wifi_core_code_fffffff007ffa9b0:
.long _n51_wifi_core_code_fffffff007ffa600-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9b4
_n51_wifi_core_code_fffffff007ffa9b4:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9b8
_n51_wifi_core_code_fffffff007ffa9b8:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9bc
_n51_wifi_core_code_fffffff007ffa9bc:
.long _n51_wifi_core_code_fffffff007ffa60c-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9c0
_n51_wifi_core_code_fffffff007ffa9c0:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9c4
_n51_wifi_core_code_fffffff007ffa9c4:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9c8
_n51_wifi_core_code_fffffff007ffa9c8:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9cc
_n51_wifi_core_code_fffffff007ffa9cc:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9d0
_n51_wifi_core_code_fffffff007ffa9d0:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9d4
_n51_wifi_core_code_fffffff007ffa9d4:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9d8
_n51_wifi_core_code_fffffff007ffa9d8:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9dc
_n51_wifi_core_code_fffffff007ffa9dc:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9e0
_n51_wifi_core_code_fffffff007ffa9e0:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9e4
_n51_wifi_core_code_fffffff007ffa9e4:
.long _n51_wifi_core_code_fffffff007ffa618-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9e8
_n51_wifi_core_code_fffffff007ffa9e8:
.long _n51_wifi_core_code_fffffff007ffa624-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9ec
_n51_wifi_core_code_fffffff007ffa9ec:
.long _n51_wifi_core_code_fffffff007ffa630-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9f0
_n51_wifi_core_code_fffffff007ffa9f0:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9f4
_n51_wifi_core_code_fffffff007ffa9f4:
.long _n51_wifi_core_code_fffffff007ffa63c-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9f8
_n51_wifi_core_code_fffffff007ffa9f8:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa9fc
_n51_wifi_core_code_fffffff007ffa9fc:
.long _n51_wifi_core_code_fffffff007ffa648-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffaa00
_n51_wifi_core_code_fffffff007ffaa00:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffaa04
_n51_wifi_core_code_fffffff007ffaa04:
.long _n51_wifi_core_code_fffffff007ffa654-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffaa08
_n51_wifi_core_code_fffffff007ffaa08:
.long _n51_wifi_core_code_fffffff007ffa660-_n51_wifi_core_code_fffffff007ffa940
.globl _n51_wifi_core_code_fffffff007ffa8a4
_n51_wifi_core_code_fffffff007ffa8a4:
.long _n51_wifi_core_code_fffffff007ffa138-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8a8
_n51_wifi_core_code_fffffff007ffa8a8:
.long _n51_wifi_core_code_fffffff007ffa404-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8ac
_n51_wifi_core_code_fffffff007ffa8ac:
.long _n51_wifi_core_code_fffffff007ffa410-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8b0
_n51_wifi_core_code_fffffff007ffa8b0:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8b4
_n51_wifi_core_code_fffffff007ffa8b4:
.long _n51_wifi_core_code_fffffff007ffa41c-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8b8
_n51_wifi_core_code_fffffff007ffa8b8:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8bc
_n51_wifi_core_code_fffffff007ffa8bc:
.long _n51_wifi_core_code_fffffff007ffa428-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8c0
_n51_wifi_core_code_fffffff007ffa8c0:
.long _n51_wifi_core_code_fffffff007ffa434-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8c4
_n51_wifi_core_code_fffffff007ffa8c4:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8c8
_n51_wifi_core_code_fffffff007ffa8c8:
.long _n51_wifi_core_code_fffffff007ffa440-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8cc
_n51_wifi_core_code_fffffff007ffa8cc:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8d0
_n51_wifi_core_code_fffffff007ffa8d0:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8d4
_n51_wifi_core_code_fffffff007ffa8d4:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8d8
_n51_wifi_core_code_fffffff007ffa8d8:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8dc
_n51_wifi_core_code_fffffff007ffa8dc:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8e0
_n51_wifi_core_code_fffffff007ffa8e0:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8e4
_n51_wifi_core_code_fffffff007ffa8e4:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8e8
_n51_wifi_core_code_fffffff007ffa8e8:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8ec
_n51_wifi_core_code_fffffff007ffa8ec:
.long _n51_wifi_core_code_fffffff007ffa44c-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8f0
_n51_wifi_core_code_fffffff007ffa8f0:
.long _n51_wifi_core_code_fffffff007ffa458-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8f4
_n51_wifi_core_code_fffffff007ffa8f4:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8f8
_n51_wifi_core_code_fffffff007ffa8f8:
.long _n51_wifi_core_code_fffffff007ffa464-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa8fc
_n51_wifi_core_code_fffffff007ffa8fc:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa900
_n51_wifi_core_code_fffffff007ffa900:
.long _n51_wifi_core_code_fffffff007ffa478-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa904
_n51_wifi_core_code_fffffff007ffa904:
.long _n51_wifi_core_code_fffffff007ffa484-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa908
_n51_wifi_core_code_fffffff007ffa908:
.long _n51_wifi_core_code_fffffff007ffa4e0-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa90c
_n51_wifi_core_code_fffffff007ffa90c:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa910
_n51_wifi_core_code_fffffff007ffa910:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa914
_n51_wifi_core_code_fffffff007ffa914:
.long _n51_wifi_core_code_fffffff007ffa4ec-_n51_wifi_core_code_fffffff007ffa8a4
.globl _n51_wifi_core_code_fffffff007ffa918
_n51_wifi_core_code_fffffff007ffa918:
.long _n51_wifi_core_code_fffffff007ffa174-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffa91c
_n51_wifi_core_code_fffffff007ffa91c:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffa920
_n51_wifi_core_code_fffffff007ffa920:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffa924
_n51_wifi_core_code_fffffff007ffa924:
.long _n51_wifi_core_code_fffffff007ffa3d8-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffa928
_n51_wifi_core_code_fffffff007ffa928:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffa92c
_n51_wifi_core_code_fffffff007ffa92c:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffa930
_n51_wifi_core_code_fffffff007ffa930:
.long _n51_wifi_core_code_fffffff007ffa3e4-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffa934
_n51_wifi_core_code_fffffff007ffa934:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffa938
_n51_wifi_core_code_fffffff007ffa938:
.long _n51_wifi_core_code_fffffff007ffa098-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffa93c
_n51_wifi_core_code_fffffff007ffa93c:
.long _n51_wifi_core_code_fffffff007ffa3f0-_n51_wifi_core_code_fffffff007ffa918
.globl _n51_wifi_core_code_fffffff007ffb794
_n51_wifi_core_code_fffffff007ffb794:
.long _n51_wifi_core_code_fffffff007ffaad8-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb798
_n51_wifi_core_code_fffffff007ffb798:
.long _n51_wifi_core_code_fffffff007ffaec0-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb79c
_n51_wifi_core_code_fffffff007ffb79c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7a0
_n51_wifi_core_code_fffffff007ffb7a0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7a4
_n51_wifi_core_code_fffffff007ffb7a4:
.long _n51_wifi_core_code_fffffff007ffaecc-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7a8
_n51_wifi_core_code_fffffff007ffb7a8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7ac
_n51_wifi_core_code_fffffff007ffb7ac:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7b0
_n51_wifi_core_code_fffffff007ffb7b0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7b4
_n51_wifi_core_code_fffffff007ffb7b4:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7b8
_n51_wifi_core_code_fffffff007ffb7b8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7bc
_n51_wifi_core_code_fffffff007ffb7bc:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7c0
_n51_wifi_core_code_fffffff007ffb7c0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7c4
_n51_wifi_core_code_fffffff007ffb7c4:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7c8
_n51_wifi_core_code_fffffff007ffb7c8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7cc
_n51_wifi_core_code_fffffff007ffb7cc:
.long _n51_wifi_core_code_fffffff007ffaed8-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7d0
_n51_wifi_core_code_fffffff007ffb7d0:
.long _n51_wifi_core_code_fffffff007ffaee4-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7d4
_n51_wifi_core_code_fffffff007ffb7d4:
.long _n51_wifi_core_code_fffffff007ffaef0-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7d8
_n51_wifi_core_code_fffffff007ffb7d8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7dc
_n51_wifi_core_code_fffffff007ffb7dc:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7e0
_n51_wifi_core_code_fffffff007ffb7e0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7e4
_n51_wifi_core_code_fffffff007ffb7e4:
.long _n51_wifi_core_code_fffffff007ffaefc-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7e8
_n51_wifi_core_code_fffffff007ffb7e8:
.long _n51_wifi_core_code_fffffff007ffaf08-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7ec
_n51_wifi_core_code_fffffff007ffb7ec:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7f0
_n51_wifi_core_code_fffffff007ffb7f0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7f4
_n51_wifi_core_code_fffffff007ffb7f4:
.long _n51_wifi_core_code_fffffff007ffaf14-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7f8
_n51_wifi_core_code_fffffff007ffb7f8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb7fc
_n51_wifi_core_code_fffffff007ffb7fc:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb800
_n51_wifi_core_code_fffffff007ffb800:
.long _n51_wifi_core_code_fffffff007ffaf20-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb804
_n51_wifi_core_code_fffffff007ffb804:
.long _n51_wifi_core_code_fffffff007ffaf2c-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb808
_n51_wifi_core_code_fffffff007ffb808:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb80c
_n51_wifi_core_code_fffffff007ffb80c:
.long _n51_wifi_core_code_fffffff007ffaf38-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb810
_n51_wifi_core_code_fffffff007ffb810:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb814
_n51_wifi_core_code_fffffff007ffb814:
.long _n51_wifi_core_code_fffffff007ffaf44-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb818
_n51_wifi_core_code_fffffff007ffb818:
.long _n51_wifi_core_code_fffffff007ffaf50-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb81c
_n51_wifi_core_code_fffffff007ffb81c:
.long _n51_wifi_core_code_fffffff007ffaf5c-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb820
_n51_wifi_core_code_fffffff007ffb820:
.long _n51_wifi_core_code_fffffff007ffaf68-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb824
_n51_wifi_core_code_fffffff007ffb824:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb828
_n51_wifi_core_code_fffffff007ffb828:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb82c
_n51_wifi_core_code_fffffff007ffb82c:
.long _n51_wifi_core_code_fffffff007ffaf74-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb830
_n51_wifi_core_code_fffffff007ffb830:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb834
_n51_wifi_core_code_fffffff007ffb834:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb838
_n51_wifi_core_code_fffffff007ffb838:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb83c
_n51_wifi_core_code_fffffff007ffb83c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb840
_n51_wifi_core_code_fffffff007ffb840:
.long _n51_wifi_core_code_fffffff007ffaf80-_n51_wifi_core_code_fffffff007ffb794
.globl _n51_wifi_core_code_fffffff007ffb570
_n51_wifi_core_code_fffffff007ffb570:
.long _n51_wifi_core_code_fffffff007ffab10-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb574
_n51_wifi_core_code_fffffff007ffb574:
.long _n51_wifi_core_code_fffffff007ffb128-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb578
_n51_wifi_core_code_fffffff007ffb578:
.long _n51_wifi_core_code_fffffff007ffb160-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb57c
_n51_wifi_core_code_fffffff007ffb57c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb580
_n51_wifi_core_code_fffffff007ffb580:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb584
_n51_wifi_core_code_fffffff007ffb584:
.long _n51_wifi_core_code_fffffff007ffb16c-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb588
_n51_wifi_core_code_fffffff007ffb588:
.long _n51_wifi_core_code_fffffff007ffb178-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb58c
_n51_wifi_core_code_fffffff007ffb58c:
.long _n51_wifi_core_code_fffffff007ffb184-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb590
_n51_wifi_core_code_fffffff007ffb590:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb594
_n51_wifi_core_code_fffffff007ffb594:
.long _n51_wifi_core_code_fffffff007ffb190-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb598
_n51_wifi_core_code_fffffff007ffb598:
.long _n51_wifi_core_code_fffffff007ffb19c-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb59c
_n51_wifi_core_code_fffffff007ffb59c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5a0
_n51_wifi_core_code_fffffff007ffb5a0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5a4
_n51_wifi_core_code_fffffff007ffb5a4:
.long _n51_wifi_core_code_fffffff007ffb1a8-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5a8
_n51_wifi_core_code_fffffff007ffb5a8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5ac
_n51_wifi_core_code_fffffff007ffb5ac:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5b0
_n51_wifi_core_code_fffffff007ffb5b0:
.long _n51_wifi_core_code_fffffff007ffb1b4-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5b4
_n51_wifi_core_code_fffffff007ffb5b4:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5b8
_n51_wifi_core_code_fffffff007ffb5b8:
.long _n51_wifi_core_code_fffffff007ffb1c0-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5bc
_n51_wifi_core_code_fffffff007ffb5bc:
.long _n51_wifi_core_code_fffffff007ffb1cc-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5c0
_n51_wifi_core_code_fffffff007ffb5c0:
.long _n51_wifi_core_code_fffffff007ffb1d8-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5c4
_n51_wifi_core_code_fffffff007ffb5c4:
.long _n51_wifi_core_code_fffffff007ffb1e4-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5c8
_n51_wifi_core_code_fffffff007ffb5c8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5cc
_n51_wifi_core_code_fffffff007ffb5cc:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5d0
_n51_wifi_core_code_fffffff007ffb5d0:
.long _n51_wifi_core_code_fffffff007ffb1f0-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5d4
_n51_wifi_core_code_fffffff007ffb5d4:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5d8
_n51_wifi_core_code_fffffff007ffb5d8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5dc
_n51_wifi_core_code_fffffff007ffb5dc:
.long _n51_wifi_core_code_fffffff007ffb1fc-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5e0
_n51_wifi_core_code_fffffff007ffb5e0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5e4
_n51_wifi_core_code_fffffff007ffb5e4:
.long _n51_wifi_core_code_fffffff007ffb208-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5e8
_n51_wifi_core_code_fffffff007ffb5e8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5ec
_n51_wifi_core_code_fffffff007ffb5ec:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5f0
_n51_wifi_core_code_fffffff007ffb5f0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5f4
_n51_wifi_core_code_fffffff007ffb5f4:
.long _n51_wifi_core_code_fffffff007ffb214-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5f8
_n51_wifi_core_code_fffffff007ffb5f8:
.long _n51_wifi_core_code_fffffff007ffb220-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb5fc
_n51_wifi_core_code_fffffff007ffb5fc:
.long _n51_wifi_core_code_fffffff007ffb22c-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb600
_n51_wifi_core_code_fffffff007ffb600:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb604
_n51_wifi_core_code_fffffff007ffb604:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb608
_n51_wifi_core_code_fffffff007ffb608:
.long _n51_wifi_core_code_fffffff007ffb238-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb60c
_n51_wifi_core_code_fffffff007ffb60c:
.long _n51_wifi_core_code_fffffff007ffb244-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb610
_n51_wifi_core_code_fffffff007ffb610:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb614
_n51_wifi_core_code_fffffff007ffb614:
.long _n51_wifi_core_code_fffffff007ffb250-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb618
_n51_wifi_core_code_fffffff007ffb618:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb61c
_n51_wifi_core_code_fffffff007ffb61c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb620
_n51_wifi_core_code_fffffff007ffb620:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb624
_n51_wifi_core_code_fffffff007ffb624:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb628
_n51_wifi_core_code_fffffff007ffb628:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb62c
_n51_wifi_core_code_fffffff007ffb62c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb630
_n51_wifi_core_code_fffffff007ffb630:
.long _n51_wifi_core_code_fffffff007ffb278-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb634
_n51_wifi_core_code_fffffff007ffb634:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb638
_n51_wifi_core_code_fffffff007ffb638:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb63c
_n51_wifi_core_code_fffffff007ffb63c:
.long _n51_wifi_core_code_fffffff007ffb284-_n51_wifi_core_code_fffffff007ffb570
.globl _n51_wifi_core_code_fffffff007ffb6a4
_n51_wifi_core_code_fffffff007ffb6a4:
.long _n51_wifi_core_code_fffffff007ffab3c-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6a8
_n51_wifi_core_code_fffffff007ffb6a8:
.long _n51_wifi_core_code_fffffff007ffad34-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6ac
_n51_wifi_core_code_fffffff007ffb6ac:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6b0
_n51_wifi_core_code_fffffff007ffb6b0:
.long _n51_wifi_core_code_fffffff007ffad40-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6b4
_n51_wifi_core_code_fffffff007ffb6b4:
.long _n51_wifi_core_code_fffffff007ffad4c-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6b8
_n51_wifi_core_code_fffffff007ffb6b8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6bc
_n51_wifi_core_code_fffffff007ffb6bc:
.long _n51_wifi_core_code_fffffff007ffad58-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6c0
_n51_wifi_core_code_fffffff007ffb6c0:
.long _n51_wifi_core_code_fffffff007ffad64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6c4
_n51_wifi_core_code_fffffff007ffb6c4:
.long _n51_wifi_core_code_fffffff007ffad70-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6c8
_n51_wifi_core_code_fffffff007ffb6c8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6cc
_n51_wifi_core_code_fffffff007ffb6cc:
.long _n51_wifi_core_code_fffffff007ffad7c-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6d0
_n51_wifi_core_code_fffffff007ffb6d0:
.long _n51_wifi_core_code_fffffff007ffad88-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6d4
_n51_wifi_core_code_fffffff007ffb6d4:
.long _n51_wifi_core_code_fffffff007ffad94-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6d8
_n51_wifi_core_code_fffffff007ffb6d8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6dc
_n51_wifi_core_code_fffffff007ffb6dc:
.long _n51_wifi_core_code_fffffff007ffada0-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6e0
_n51_wifi_core_code_fffffff007ffb6e0:
.long _n51_wifi_core_code_fffffff007ffadac-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6e4
_n51_wifi_core_code_fffffff007ffb6e4:
.long _n51_wifi_core_code_fffffff007ffadb8-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6e8
_n51_wifi_core_code_fffffff007ffb6e8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6ec
_n51_wifi_core_code_fffffff007ffb6ec:
.long _n51_wifi_core_code_fffffff007ffadc4-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6f0
_n51_wifi_core_code_fffffff007ffb6f0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6f4
_n51_wifi_core_code_fffffff007ffb6f4:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6f8
_n51_wifi_core_code_fffffff007ffb6f8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb6fc
_n51_wifi_core_code_fffffff007ffb6fc:
.long _n51_wifi_core_code_fffffff007ffadd0-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb700
_n51_wifi_core_code_fffffff007ffb700:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb704
_n51_wifi_core_code_fffffff007ffb704:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb708
_n51_wifi_core_code_fffffff007ffb708:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb70c
_n51_wifi_core_code_fffffff007ffb70c:
.long _n51_wifi_core_code_fffffff007ffaddc-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb710
_n51_wifi_core_code_fffffff007ffb710:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb714
_n51_wifi_core_code_fffffff007ffb714:
.long _n51_wifi_core_code_fffffff007ffade8-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb718
_n51_wifi_core_code_fffffff007ffb718:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb71c
_n51_wifi_core_code_fffffff007ffb71c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb720
_n51_wifi_core_code_fffffff007ffb720:
.long _n51_wifi_core_code_fffffff007ffadf4-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb724
_n51_wifi_core_code_fffffff007ffb724:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb728
_n51_wifi_core_code_fffffff007ffb728:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb72c
_n51_wifi_core_code_fffffff007ffb72c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb730
_n51_wifi_core_code_fffffff007ffb730:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb734
_n51_wifi_core_code_fffffff007ffb734:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb738
_n51_wifi_core_code_fffffff007ffb738:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb73c
_n51_wifi_core_code_fffffff007ffb73c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb740
_n51_wifi_core_code_fffffff007ffb740:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb744
_n51_wifi_core_code_fffffff007ffb744:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb748
_n51_wifi_core_code_fffffff007ffb748:
.long _n51_wifi_core_code_fffffff007ffae00-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb74c
_n51_wifi_core_code_fffffff007ffb74c:
.long _n51_wifi_core_code_fffffff007ffae0c-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb750
_n51_wifi_core_code_fffffff007ffb750:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb754
_n51_wifi_core_code_fffffff007ffb754:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb758
_n51_wifi_core_code_fffffff007ffb758:
.long _n51_wifi_core_code_fffffff007ffae18-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb75c
_n51_wifi_core_code_fffffff007ffb75c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb760
_n51_wifi_core_code_fffffff007ffb760:
.long _n51_wifi_core_code_fffffff007ffae24-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb764
_n51_wifi_core_code_fffffff007ffb764:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb768
_n51_wifi_core_code_fffffff007ffb768:
.long _n51_wifi_core_code_fffffff007ffae30-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb76c
_n51_wifi_core_code_fffffff007ffb76c:
.long _n51_wifi_core_code_fffffff007ffae3c-_n51_wifi_core_code_fffffff007ffb6a4
.globl _n51_wifi_core_code_fffffff007ffb4a4
_n51_wifi_core_code_fffffff007ffb4a4:
.long _n51_wifi_core_code_fffffff007ffab70-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4a8
_n51_wifi_core_code_fffffff007ffb4a8:
.long _n51_wifi_core_code_fffffff007ffaf8c-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4ac
_n51_wifi_core_code_fffffff007ffb4ac:
.long _n51_wifi_core_code_fffffff007ffaf98-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4b0
_n51_wifi_core_code_fffffff007ffb4b0:
.long _n51_wifi_core_code_fffffff007ffafa4-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4b4
_n51_wifi_core_code_fffffff007ffb4b4:
.long _n51_wifi_core_code_fffffff007ffafb0-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4b8
_n51_wifi_core_code_fffffff007ffb4b8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4bc
_n51_wifi_core_code_fffffff007ffb4bc:
.long _n51_wifi_core_code_fffffff007ffafbc-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4c0
_n51_wifi_core_code_fffffff007ffb4c0:
.long _n51_wifi_core_code_fffffff007ffafc8-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4c4
_n51_wifi_core_code_fffffff007ffb4c4:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4c8
_n51_wifi_core_code_fffffff007ffb4c8:
.long _n51_wifi_core_code_fffffff007ffafd4-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4cc
_n51_wifi_core_code_fffffff007ffb4cc:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4d0
_n51_wifi_core_code_fffffff007ffb4d0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4d4
_n51_wifi_core_code_fffffff007ffb4d4:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4d8
_n51_wifi_core_code_fffffff007ffb4d8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4dc
_n51_wifi_core_code_fffffff007ffb4dc:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4e0
_n51_wifi_core_code_fffffff007ffb4e0:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4e4
_n51_wifi_core_code_fffffff007ffb4e4:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4e8
_n51_wifi_core_code_fffffff007ffb4e8:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4ec
_n51_wifi_core_code_fffffff007ffb4ec:
.long _n51_wifi_core_code_fffffff007ffafe0-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4f0
_n51_wifi_core_code_fffffff007ffb4f0:
.long _n51_wifi_core_code_fffffff007ffafec-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4f4
_n51_wifi_core_code_fffffff007ffb4f4:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4f8
_n51_wifi_core_code_fffffff007ffb4f8:
.long _n51_wifi_core_code_fffffff007ffaff8-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb4fc
_n51_wifi_core_code_fffffff007ffb4fc:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb500
_n51_wifi_core_code_fffffff007ffb500:
.long _n51_wifi_core_code_fffffff007ffb030-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb504
_n51_wifi_core_code_fffffff007ffb504:
.long _n51_wifi_core_code_fffffff007ffb03c-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb508
_n51_wifi_core_code_fffffff007ffb508:
.long _n51_wifi_core_code_fffffff007ffb0e0-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb50c
_n51_wifi_core_code_fffffff007ffb50c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb510
_n51_wifi_core_code_fffffff007ffb510:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb514
_n51_wifi_core_code_fffffff007ffb514:
.long _n51_wifi_core_code_fffffff007ffb0ec-_n51_wifi_core_code_fffffff007ffb4a4
.globl _n51_wifi_core_code_fffffff007ffb844
_n51_wifi_core_code_fffffff007ffb844:
.long _n51_wifi_core_code_fffffff007ffaba4-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb848
_n51_wifi_core_code_fffffff007ffb848:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb84c
_n51_wifi_core_code_fffffff007ffb84c:
.long _n51_wifi_core_code_fffffff007ffacb0-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb850
_n51_wifi_core_code_fffffff007ffb850:
.long _n51_wifi_core_code_fffffff007ffacbc-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb854
_n51_wifi_core_code_fffffff007ffb854:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb858
_n51_wifi_core_code_fffffff007ffb858:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb85c
_n51_wifi_core_code_fffffff007ffb85c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb860
_n51_wifi_core_code_fffffff007ffb860:
.long _n51_wifi_core_code_fffffff007ffaccc-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb864
_n51_wifi_core_code_fffffff007ffb864:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb868
_n51_wifi_core_code_fffffff007ffb868:
.long _n51_wifi_core_code_fffffff007ffacd8-_n51_wifi_core_code_fffffff007ffb844
.globl _n51_wifi_core_code_fffffff007ffb640
_n51_wifi_core_code_fffffff007ffb640:
.long _n51_wifi_core_code_fffffff007ffabd0-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb644
_n51_wifi_core_code_fffffff007ffb644:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb648
_n51_wifi_core_code_fffffff007ffb648:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb64c
_n51_wifi_core_code_fffffff007ffb64c:
.long _n51_wifi_core_code_fffffff007ffb290-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb650
_n51_wifi_core_code_fffffff007ffb650:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb654
_n51_wifi_core_code_fffffff007ffb654:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb658
_n51_wifi_core_code_fffffff007ffb658:
.long _n51_wifi_core_code_fffffff007ffb29c-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb65c
_n51_wifi_core_code_fffffff007ffb65c:
.long _n51_wifi_core_code_fffffff007ffb2a8-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb660
_n51_wifi_core_code_fffffff007ffb660:
.long _n51_wifi_core_code_fffffff007ffb2b4-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb664
_n51_wifi_core_code_fffffff007ffb664:
.long _n51_wifi_core_code_fffffff007ffb2c0-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb668
_n51_wifi_core_code_fffffff007ffb668:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb66c
_n51_wifi_core_code_fffffff007ffb66c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb670
_n51_wifi_core_code_fffffff007ffb670:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb674
_n51_wifi_core_code_fffffff007ffb674:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb678
_n51_wifi_core_code_fffffff007ffb678:
.long _n51_wifi_core_code_fffffff007ffb2d0-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb67c
_n51_wifi_core_code_fffffff007ffb67c:
.long _n51_wifi_core_code_fffffff007ffb2dc-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb680
_n51_wifi_core_code_fffffff007ffb680:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb684
_n51_wifi_core_code_fffffff007ffb684:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb688
_n51_wifi_core_code_fffffff007ffb688:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb68c
_n51_wifi_core_code_fffffff007ffb68c:
.long _n51_wifi_core_code_fffffff007ffb2e8-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb690
_n51_wifi_core_code_fffffff007ffb690:
.long _n51_wifi_core_code_fffffff007ffb310-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb694
_n51_wifi_core_code_fffffff007ffb694:
.long _n51_wifi_core_code_fffffff007ffb31c-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb698
_n51_wifi_core_code_fffffff007ffb698:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb69c
_n51_wifi_core_code_fffffff007ffb69c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb6a0
_n51_wifi_core_code_fffffff007ffb6a0:
.long _n51_wifi_core_code_fffffff007ffb328-_n51_wifi_core_code_fffffff007ffb640
.globl _n51_wifi_core_code_fffffff007ffb518
_n51_wifi_core_code_fffffff007ffb518:
.long _n51_wifi_core_code_fffffff007ffae6c-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb51c
_n51_wifi_core_code_fffffff007ffb51c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb520
_n51_wifi_core_code_fffffff007ffb520:
.long _n51_wifi_core_code_fffffff007ffae78-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb524
_n51_wifi_core_code_fffffff007ffb524:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb528
_n51_wifi_core_code_fffffff007ffb528:
.long _n51_wifi_core_code_fffffff007ffae84-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb52c
_n51_wifi_core_code_fffffff007ffb52c:
.long _n51_wifi_core_code_fffffff007ffabfc-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb530
_n51_wifi_core_code_fffffff007ffb530:
.long _n51_wifi_core_code_fffffff007ffabfc-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb534
_n51_wifi_core_code_fffffff007ffb534:
.long _n51_wifi_core_code_fffffff007ffae90-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb538
_n51_wifi_core_code_fffffff007ffb538:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb53c
_n51_wifi_core_code_fffffff007ffb53c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb540
_n51_wifi_core_code_fffffff007ffb540:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb544
_n51_wifi_core_code_fffffff007ffb544:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb548
_n51_wifi_core_code_fffffff007ffb548:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb54c
_n51_wifi_core_code_fffffff007ffb54c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb550
_n51_wifi_core_code_fffffff007ffb550:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb554
_n51_wifi_core_code_fffffff007ffb554:
.long _n51_wifi_core_code_fffffff007ffae9c-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb558
_n51_wifi_core_code_fffffff007ffb558:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb55c
_n51_wifi_core_code_fffffff007ffb55c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb560
_n51_wifi_core_code_fffffff007ffb560:
.long _n51_wifi_core_code_fffffff007ffaea8-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb564
_n51_wifi_core_code_fffffff007ffb564:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb568
_n51_wifi_core_code_fffffff007ffb568:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb56c
_n51_wifi_core_code_fffffff007ffb56c:
.long _n51_wifi_core_code_fffffff007ffaeb4-_n51_wifi_core_code_fffffff007ffb518
.globl _n51_wifi_core_code_fffffff007ffb770
_n51_wifi_core_code_fffffff007ffb770:
.long _n51_wifi_core_code_fffffff007ffac50-_n51_wifi_core_code_fffffff007ffb770
.globl _n51_wifi_core_code_fffffff007ffb774
_n51_wifi_core_code_fffffff007ffb774:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb770
.globl _n51_wifi_core_code_fffffff007ffb778
_n51_wifi_core_code_fffffff007ffb778:
.long _n51_wifi_core_code_fffffff007ffae48-_n51_wifi_core_code_fffffff007ffb770
.globl _n51_wifi_core_code_fffffff007ffb77c
_n51_wifi_core_code_fffffff007ffb77c:
.long _n51_wifi_core_code_fffffff007ffae54-_n51_wifi_core_code_fffffff007ffb770
.globl _n51_wifi_core_code_fffffff007ffb780
_n51_wifi_core_code_fffffff007ffb780:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb770
.globl _n51_wifi_core_code_fffffff007ffb784
_n51_wifi_core_code_fffffff007ffb784:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb770
.globl _n51_wifi_core_code_fffffff007ffb788
_n51_wifi_core_code_fffffff007ffb788:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb770
.globl _n51_wifi_core_code_fffffff007ffb78c
_n51_wifi_core_code_fffffff007ffb78c:
.long _n51_wifi_core_code_fffffff007ffaa64-_n51_wifi_core_code_fffffff007ffb770
.globl _n51_wifi_core_code_fffffff007ffb790
_n51_wifi_core_code_fffffff007ffb790:
.long _n51_wifi_core_code_fffffff007ffae60-_n51_wifi_core_code_fffffff007ffb770
.section __TEXT,__const
.p2align 4
L_n51_core_interface_const_fffffff00701eb80:
.byte 1,0,0,0,0,0,0,0
L_n51_core_interface_const_fffffff0070433d4:
.byte 27,26,167,27,75,29,7,31,222,32,209,34,225,36,16,39,97,41,212,43,109,46,45,49,23,52,45,55,114,58,233,61,148,65,119,69,148,73,241,77,143,82,115,87,162,92,31,98,239,103,24,110,158,116,135,123,217,130,153,138,208,146,131,155,186,164,124,174,211,184,199,195,96,207,170,219,174,232,120,246
L_n51_core_interface_const_fffffff007043990:
.byte 0,0,0,0
L_n51_core_interface_const_fffffff007043998:
.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
L_n51_core_interface_const_fffffff007043c80:
.byte 1,0,0,0,216,5,0,0
.section __DATA_CONST,__const
.p2align 3
.section __TEXT,__cstring,cstring_literals
L_n51_core_interface_string_fffffff00723cb55:
.byte 37,115,64,37,100,58,32,102,114,111,109,32,37,115,10,0
L_n51_core_interface_string_fffffff00723cb65:
.byte 115,101,116,86,73,82,84,85,65,76,95,73,70,95,67,82,69,65,84,69,0
L_n51_core_interface_string_fffffff00723cb7a:
.byte 37,115,64,37,100,58,32,102,97,105,108,101,100,32,116,111,32,99,114,101,97,116,101,32,65,87,68,76,32,105,110,116,101,114,102,97,99,101,10,0
L_n51_core_interface_string_fffffff00723cba2:
.byte 37,115,64,37,100,58,32,99,114,101,97,116,101,32,118,105,114,116,105,102,32,60,37,115,62,32,114,111,108,101,32,37,117,10,0
L_n51_core_interface_string_fffffff00723cbc5:
.byte 37,115,64,37,100,58,32,99,114,101,97,116,101,32,118,105,114,116,105,102,32,114,111,108,101,32,37,117,10,0
L_n51_core_interface_string_fffffff00723cbe3:
.byte 115,111,102,116,97,112,95,109,97,99,0
L_n51_core_interface_string_fffffff00723cbee:
.byte 37,115,64,37,100,58,37,115,58,58,37,115,40,41,32,98,111,111,116,45,97,114,103,115,32,115,101,116,32,83,111,102,116,65,80,32,77,65,67,32,97,100,100,114,101,115,115,32,116,111,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_core_interface_string_fffffff00723cc40:
.byte 37,115,64,37,100,58,37,115,58,58,37,115,40,41,32,99,111,117,108,100,110,39,116,32,112,97,114,115,101,32,83,111,102,116,65,80,32,77,65,67,32,97,100,100,114,101,115,115,32,60,37,115,62,32,114,101,116,32,37,100,32,10,0
L_n51_core_interface_string_fffffff00723cc7f:
.byte 37,115,64,37,100,58,32,67,114,101,97,116,101,100,32,86,105,114,116,117,97,108,32,105,110,116,101,114,102,97,99,101,32,105,100,32,37,108,117,32,114,111,108,101,32,37,108,117,10,0
L_n51_core_interface_string_fffffff00723ccb1:
.byte 37,115,64,37,100,58,32,97,108,114,101,97,100,121,32,99,114,101,97,116,101,100,10,0
L_n51_core_interface_string_fffffff00723ccc9:
.byte 99,114,101,97,116,101,80,114,111,120,73,110,116,101,114,102,97,99,101,0
L_n51_core_interface_string_fffffff00723ccdd:
.byte 37,115,64,37,100,58,37,115,58,58,37,115,40,41,32,98,111,111,116,45,97,114,103,115,32,115,101,116,32,65,87,68,76,32,77,65,67,32,97,100,100,114,101,115,115,32,116,111,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_core_interface_string_fffffff00723cd2d:
.byte 37,115,64,37,100,58,37,115,58,58,37,115,40,41,32,99,111,117,108,100,110,39,116,32,112,97,114,115,101,32,77,65,67,32,97,100,100,114,101,115,115,32,60,37,115,62,32,114,101,116,32,37,100,32,10,0
L_n51_core_interface_string_fffffff00723cd65:
.byte 37,115,64,37,100,58,32,109,97,32,37,48,50,88,58,37,48,50,88,58,37,48,50,88,58,37,48,50,88,58,37,48,50,88,58,37,48,50,88,32,97,115,115,111,99,105,97,116,101,100,32,37,117,10,0
L_n51_core_interface_string_fffffff00723cd9c:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,97,119,100,108,32,105,110,116,101,114,102,97,99,101,32,10,0
L_n51_core_interface_string_fffffff00723d10c:
.byte 37,115,64,37,100,58,37,115,58,32,65,78,81,80,32,79,102,102,108,111,97,100,32,68,105,115,97,98,108,101,100,10,0
L_n51_core_interface_string_fffffff00723d13a:
.byte 115,101,116,71,65,83,95,81,85,69,82,89,0
L_n51_core_interface_string_fffffff00723d147:
.byte 37,115,64,37,100,58,32,91,37,115,93,58,32,74,111,105,110,32,105,110,32,112,114,111,103,114,101,115,115,44,32,114,101,102,117,115,105,110,103,32,71,65,83,32,81,117,101,114,121,32,97,116,116,101,109,112,116,10,0
L_n51_core_interface_string_fffffff00723d182:
.byte 37,115,64,37,100,58,32,91,37,115,93,58,32,83,99,97,110,32,97,108,114,101,97,100,121,32,105,110,32,112,114,111,103,114,101,115,115,32,40,115,116,97,116,101,32,61,32,37,100,41,44,32,114,101,102,117,115,105,110,103,32,97,100,100,105,116,105,111,110,97,108,32,115,99,97,110,32,97,116,116,101,109,112,116,10,0
L_n51_core_interface_string_fffffff00723d1d8:
.byte 115,101,116,71,65,83,95,82,69,81,0
L_n51_core_interface_string_fffffff00723d1e3:
.byte 37,115,64,37,100,58,37,115,58,32,71,65,83,32,77,97,110,97,103,101,114,32,105,115,32,98,117,115,121,10,0
L_n51_core_interface_string_fffffff00723d202:
.byte 37,115,64,37,100,58,115,116,97,114,116,71,65,83,81,117,101,114,121,32,70,97,105,108,101,100,32,37,115,10,0
L_n51_core_interface_string_fffffff00723d221:
.byte 37,115,64,37,100,58,32,68,105,115,97,98,108,105,110,103,32,104,111,115,116,32,99,111,117,110,116,114,121,32,99,111,100,101,32,102,114,111,109,32,119,111,114,107,108,111,111,112,32,116,104,114,101,97,100,46,32,68,101,102,101,114,114,105,110,103,32,116,111,32,116,105,109,101,114,32,99,111,110,116,101,120,116,46,10,0
L_n51_core_interface_string_fffffff00723d277:
.byte 115,101,116,67,111,117,110,116,114,121,67,111,100,101,0
L_n51_core_interface_string_fffffff00723d286:
.byte 37,115,64,37,100,58,32,83,101,116,116,105,110,103,32,99,111,117,110,116,114,121,32,99,111,100,101,32,102,114,111,109,32,119,111,114,107,108,111,111,112,32,116,104,114,101,97,100,32,105,115,32,110,111,116,32,115,117,112,112,111,114,116,101,100,46,32,82,101,106,101,99,116,105,110,103,46,10,0
L_n51_core_interface_string_fffffff00723d2d5:
.byte 76,101,97,118,105,110,103,0
L_n51_core_interface_string_fffffff00723d2dd:
.byte 69,110,116,101,114,105,110,103,0
L_n51_core_interface_string_fffffff00723d2e6:
.byte 69,110,97,98,108,105,110,103,0
L_n51_core_interface_string_fffffff00723d2ef:
.byte 68,105,115,97,98,108,105,110,103,0
L_n51_core_interface_string_fffffff00723d2f9:
.byte 37,115,64,37,100,58,32,37,115,32,114,101,115,116,114,105,99,116,101,100,32,114,101,103,117,108,97,116,111,114,121,32,100,111,109,97,105,110,46,32,37,115,32,97,117,116,111,99,111,117,110,116,114,121,32,115,101,116,116,105,110,103,115,10,0
L_n51_core_interface_string_fffffff00723d33a:
.byte 37,115,64,37,100,58,32,69,114,114,111,114,58,32,85,110,97,98,108,101,32,116,111,32,101,110,97,98,108,101,32,99,99,111,100,101,95,112,114,95,50,103,32,34,37,100,34,32,58,32,37,115,10,0
L_n51_core_interface_string_fffffff00723d370:
.byte 37,115,64,37,100,58,32,69,114,114,111,114,58,32,85,110,97,98,108,101,32,116,111,32,101,110,97,98,108,101,32,97,117,116,111,99,111,117,110,116,114,121,32,34,37,100,34,32,58,32,37,115,10,0
L_n51_core_interface_string_fffffff00723d3a6:
.byte 112,97,115,115,105,118,101,95,111,110,95,114,101,115,116,114,105,99,116,101,100,0
L_n51_core_interface_string_fffffff00723d3bc:
.byte 37,115,64,37,100,58,32,105,111,118,97,114,32,115,101,116,32,112,97,115,115,105,118,101,95,111,110,95,114,101,115,116,114,105,99,116,101,100,32,99,111,109,109,97,110,100,32,102,97,105,108,101,100,58,32,37,115,10,0
L_n51_core_interface_string_fffffff00723d3f7:
.byte 37,115,64,37,100,58,32,68,105,115,97,115,115,111,99,105,97,116,105,110,103,32,98,101,102,111,114,101,32,112,101,114,102,111,114,109,105,110,103,32,99,111,117,110,116,114,121,32,115,101,116,116,105,110,103,115,10,0
L_n51_core_interface_string_fffffff00723d711:
.byte 113,116,120,112,111,119,101,114,0
L_n51_core_interface_string_fffffff007242ea2:
.byte 37,115,64,37,100,58,85,110,97,98,108,101,32,116,111,32,113,117,105,101,115,99,101,32,65,87,68,76,58,32,37,115,10,0
L_n51_core_interface_string_fffffff00724467e:
.byte 37,115,64,37,100,58,32,91,37,115,93,58,32,85,110,101,120,112,101,99,116,101,100,32,115,115,105,100,32,108,101,110,40,37,100,44,32,37,100,41,32,10,0
L_n51_core_interface_string_fffffff0072446a9:
.byte 115,101,116,83,67,65,78,95,82,69,81,0
L_n51_core_interface_string_fffffff0072446b5:
.byte 37,115,64,37,100,58,32,91,37,115,93,58,32,74,111,105,110,32,105,110,32,112,114,111,103,114,101,115,115,44,32,114,101,102,117,115,105,110,103,32,115,99,97,110,32,97,116,116,101,109,112,116,10,0
L_n51_core_interface_string_fffffff0072446eb:
.byte 37,115,64,37,100,58,32,91,37,115,93,58,32,115,99,97,110,95,116,121,112,101,32,61,32,37,100,44,32,98,115,115,95,116,121,112,101,32,61,32,37,100,44,32,110,117,109,95,99,104,97,110,110,101,108,115,32,61,32,37,117,44,32,115,115,105,100,32,61,32,34,37,115,34,10,0
L_n51_core_interface_string_fffffff007244737:
.byte 37,115,64,37,100,58,32,91,37,115,93,58,32,115,99,97,110,95,116,121,112,101,32,61,32,37,100,44,32,98,115,115,95,116,121,112,101,32,61,32,37,100,44,32,110,117,109,95,99,104,97,110,110,101,108,115,32,61,32,37,117,10,0
L_n51_core_interface_string_fffffff0072449bc:
.byte 37,115,64,37,100,58,32,113,116,120,112,111,119,101,114,32,102,97,105,108,101,100,44,32,101,114,114,111,114,32,37,115,10,0
L_n51_core_interface_string_fffffff0072449de:
.byte 103,101,116,84,88,80,79,87,69,82,0
L_n51_core_interface_string_fffffff00724522e:
.byte 37,115,64,37,100,58,32,82,101,106,101,99,116,105,110,103,32,105,111,99,116,108,32,37,100,44,32,101,114,114,111,114,32,48,120,37,120,40,37,115,41,32,40,115,116,97,116,101,32,48,120,37,108,120,41,10,0
L_n51_core_interface_string_fffffff007245267:
.byte 97,112,112,108,101,56,48,50,49,49,86,105,114,116,117,97,108,82,101,113,117,101,115,116,0
L_n51_core_interface_string_fffffff007245280:
.byte 37,115,64,37,100,58,32,100,105,115,97,115,115,111,99,105,97,116,101,32,111,110,32,112,114,111,120,32,105,110,116,101,114,102,97,99,101,32,45,62,32,105,103,110,111,114,101,10,0
L_n51_core_interface_string_fffffff0072452b1:
.byte 37,115,64,37,100,58,65,80,80,76,69,56,48,50,49,49,95,73,79,67,95,72,79,83,84,95,65,80,95,77,79,68,69,32,45,45,10,0
L_n51_core_interface_string_fffffff0072452d7:
.byte 37,115,64,37,100,58,84,101,97,114,105,110,103,32,100,111,119,110,32,65,87,68,76,32,98,101,102,111,114,101,32,98,114,105,110,103,105,110,103,32,117,112,32,115,111,102,116,65,80,10,0
L_n51_core_interface_string_fffffff00724530a:
.byte 37,115,64,37,100,58,115,111,102,116,65,80,32,101,110,100,101,100,59,32,98,114,105,110,103,105,110,103,32,85,80,32,65,87,68,76,32,97,103,97,105,110,10,0
L_n51_core_interface_string_fffffff007245336:
.byte 37,115,64,37,100,58,83,111,102,116,65,80,32,105,110,116,101,114,102,97,99,101,32,105,115,32,85,80,44,32,104,101,110,99,101,32,99,97,110,110,111,116,32,115,101,116,32,65,80,80,76,69,56,48,50,49,49,95,73,79,67,95,65,87,68,76,95,83,89,78,67,95,69,78,65,66,76,69,68,10,0
L_n51_core_interface_string_fffffff007245387:
.byte 97,112,112,108,101,56,48,50,49,49,82,101,113,117,101,115,116,0
L_n51_core_interface_string_fffffff007245399:
.byte 37,115,64,37,100,58,115,111,102,116,65,80,32,101,110,100,101,100,59,32,98,114,105,110,103,105,110,103,32,117,112,32,65,87,68,76,32,97,103,97,105,110,10,0
L_n51_core_interface_string_fffffff0072453c5:
.byte 37,115,64,37,100,58,32,78,111,32,65,80,32,105,110,116,101,114,102,97,99,101,32,102,111,117,110,100,59,32,68,111,101,115,32,116,104,105,115,32,112,108,97,116,102,111,114,109,32,115,117,112,112,111,114,116,32,65,80,32,109,111,100,101,63,10,0
L_n51_core_interface_string_fffffff00725950d:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,73,79,56,48,50,49,49,86,105,114,116,117,97,108,73,110,116,101,114,102,97,99,101,58,58,37,115,40,41,58,32,85,110,115,117,112,112,111,114,116,101,100,32,114,111,108,101,32,65,80,80,76,69,56,48,50,49,49,95,86,73,82,84,95,73,70,95,82,79,76,69,95,80,50,80,42,32,40,37,108,100,41,0
L_n51_core_interface_string_fffffff00725956c:
.byte 119,105,116,104,79,112,116,105,111,110,115,0
L_n51_core_interface_string_fffffff007259578:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,73,79,56,48,50,49,49,86,105,114,116,117,97,108,73,110,116,101,114,102,97,99,101,58,58,37,115,40,41,58,85,110,107,110,111,119,110,32,114,111,108,101,44,32,99,97,110,39,116,32,99,114,101,97,116,101,32,105,110,116,101,114,102,97,99,101,32,40,37,108,100,41,0
L_n51_core_interface_string_fffffff00725a186:
.byte 99,99,111,100,101,95,112,114,95,50,103,0
L_n51_core_interface_string_fffffff00725a1c5:
.byte 97,117,116,111,99,111,117,110,116,114,121,0
L_n51_core_interface_string_fffffff00725ad59:
.byte 97,119,100,108,95,109,97,99,0
L_n51_core_interface_string_fffffff00725b253:
.byte 97,119,100,108,0
