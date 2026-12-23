/* Apple Inc. N51 16H88 Core control paths; native Core prefix and reviewed interface IDs. */
#include "NativeWiFiCoreLayout.h"
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007ffb8c0
_n51_wifi_core_code_fffffff007ffb8c0:
// 0xfffffff007ffb8c0: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ffb8c4
_n51_wifi_core_code_fffffff007ffb8c4:
// 0xfffffff007ffb8c4: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffb8c8
_n51_wifi_core_code_fffffff007ffb8c8:
// 0xfffffff007ffb8c8: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ffb8cc
_n51_wifi_core_code_fffffff007ffb8cc:
// 0xfffffff007ffb8cc: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff007ffb8d0
_n51_wifi_core_code_fffffff007ffb8d0:
// 0xfffffff007ffb8d0: str x1, [sp, #8]
str x1, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ffb8d4
_n51_wifi_core_code_fffffff007ffb8d4:
// 0xfffffff007ffb8d4: ldr x8, [x0, #0xa30]
ldr x8, [x0, #2640]
.globl _n51_wifi_core_code_fffffff007ffb8d8
_n51_wifi_core_code_fffffff007ffb8d8:
// 0xfffffff007ffb8d8: cbz x8, #0xfffffff007ffb91c
cbz x8, _n51_wifi_core_code_fffffff007ffb91c
.globl _n51_wifi_core_code_fffffff007ffb8dc
_n51_wifi_core_code_fffffff007ffb8dc:
// 0xfffffff007ffb8dc: ldrb w8, [x0, #0x520]
ldrb w8, [x0, #1344]
.globl _n51_wifi_core_code_fffffff007ffb8e0
_n51_wifi_core_code_fffffff007ffb8e0:
// 0xfffffff007ffb8e0: cbz w8, #0xfffffff007ffb91c
cbz w8, _n51_wifi_core_code_fffffff007ffb91c
.globl _n51_wifi_core_code_fffffff007ffb8e4
_n51_wifi_core_code_fffffff007ffb8e4:
// 0xfffffff007ffb8e4: ldr x19, [x0, #0xad0]
ldr x19, [x0, #2800]
.globl _n51_wifi_core_code_fffffff007ffb8e8
_n51_wifi_core_code_fffffff007ffb8e8:
// 0xfffffff007ffb8e8: adr x1, #0xfffffff008018fc0
adrp x1, _n51_wifi_core_code_fffffff008018fc0@PAGE
add x1, x1, _n51_wifi_core_code_fffffff008018fc0@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb8ec
_n51_wifi_core_code_fffffff007ffb8ec:
// 0xfffffff007ffb8ec: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffb8f0
_n51_wifi_core_code_fffffff007ffb8f0:
// 0xfffffff007ffb8f0: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ffb8f4
_n51_wifi_core_code_fffffff007ffb8f4:
// 0xfffffff007ffb8f4: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ffb8f8
_n51_wifi_core_code_fffffff007ffb8f8:
// 0xfffffff007ffb8f8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ffb8fc
_n51_wifi_core_code_fffffff007ffb8fc:
// 0xfffffff007ffb8fc: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ffb900
_n51_wifi_core_code_fffffff007ffb900:
// 0xfffffff007ffb900: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ffb904
_n51_wifi_core_code_fffffff007ffb904:
// 0xfffffff007ffb904: add x2, sp, #8
add x2, sp, #8
.globl _n51_wifi_core_code_fffffff007ffb908
_n51_wifi_core_code_fffffff007ffb908:
// 0xfffffff007ffb908: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ffb90c
_n51_wifi_core_code_fffffff007ffb90c:
// 0xfffffff007ffb90c: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ffb910
_n51_wifi_core_code_fffffff007ffb910:
// 0xfffffff007ffb910: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ffb914
_n51_wifi_core_code_fffffff007ffb914:
// 0xfffffff007ffb914: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ffb918
_n51_wifi_core_code_fffffff007ffb918:
// 0xfffffff007ffb918: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ffb91c
_n51_wifi_core_code_fffffff007ffb91c:
// 0xfffffff007ffb91c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ffb920
_n51_wifi_core_code_fffffff007ffb920:
// 0xfffffff007ffb920: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffb924
_n51_wifi_core_code_fffffff007ffb924:
// 0xfffffff007ffb924: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ffb928
_n51_wifi_core_code_fffffff007ffb928:
// 0xfffffff007ffb928: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb95c
_n51_wifi_core_code_fffffff007ffb95c:
// 0xfffffff007ffb95c: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff007ffb960
_n51_wifi_core_code_fffffff007ffb960:
// 0xfffffff007ffb960: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffb964
_n51_wifi_core_code_fffffff007ffb964:
// 0xfffffff007ffb964: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ffb968
_n51_wifi_core_code_fffffff007ffb968:
// 0xfffffff007ffb968: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffb96c
_n51_wifi_core_code_fffffff007ffb96c:
// 0xfffffff007ffb96c: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ffb970
_n51_wifi_core_code_fffffff007ffb970:
// 0xfffffff007ffb970: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff007ffb974
_n51_wifi_core_code_fffffff007ffb974:
// 0xfffffff007ffb974: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007ffb978
_n51_wifi_core_code_fffffff007ffb978:
// 0xfffffff007ffb978: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007ffb97c
_n51_wifi_core_code_fffffff007ffb97c:
// 0xfffffff007ffb97c: adrp x23, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff007ffb980
_n51_wifi_core_code_fffffff007ffb980:
// 0xfffffff007ffb980: add x23, x23, #0x190
adrp x23, _gIOServicePlane@GOTPAGE
ldr x23, [x23, _gIOServicePlane@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ffb984
_n51_wifi_core_code_fffffff007ffb984:
// 0xfffffff007ffb984: ldr x1, [x23]
ldr x1, [x23]
.globl _n51_wifi_core_code_fffffff007ffb988
_n51_wifi_core_code_fffffff007ffb988:
// 0xfffffff007ffb988: adrp x2, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb98c
_n51_wifi_core_code_fffffff007ffb98c:
// 0xfffffff007ffb98c: add x2, x2, #0x204
adrp x2, L_n51_core_control_string_fffffff007245204@PAGE
add x2, x2, L_n51_core_control_string_fffffff007245204@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb990
_n51_wifi_core_code_fffffff007ffb990:
// 0xfffffff007ffb990: mov w3, #0
mov w3, #0
.globl _n51_wifi_core_code_fffffff007ffb994
_n51_wifi_core_code_fffffff007ffb994:
// 0xfffffff007ffb994: bl #0xfffffff00804e5c8
bl _n51_wifi_core_code_fffffff00804e5c8
.globl _n51_wifi_core_code_fffffff007ffb998
_n51_wifi_core_code_fffffff007ffb998:
// 0xfffffff007ffb998: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007ffb99c
_n51_wifi_core_code_fffffff007ffb99c:
// 0xfffffff007ffb99c: and w24, w0, #0xffff
and w24, w0, #0xffff
.globl _n51_wifi_core_code_fffffff007ffb9a0
_n51_wifi_core_code_fffffff007ffb9a0:
// 0xfffffff007ffb9a0: ldr x1, [x23]
ldr x1, [x23]
.globl _n51_wifi_core_code_fffffff007ffb9a4
_n51_wifi_core_code_fffffff007ffb9a4:
// 0xfffffff007ffb9a4: adrp x2, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffb9a8
_n51_wifi_core_code_fffffff007ffb9a8:
// 0xfffffff007ffb9a8: add x2, x2, #0x218
adrp x2, L_n51_core_control_string_fffffff007245218@PAGE
add x2, x2, L_n51_core_control_string_fffffff007245218@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffb9ac
_n51_wifi_core_code_fffffff007ffb9ac:
// 0xfffffff007ffb9ac: mov w3, #0
mov w3, #0
.globl _n51_wifi_core_code_fffffff007ffb9b0
_n51_wifi_core_code_fffffff007ffb9b0:
// 0xfffffff007ffb9b0: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ffb9b4
_n51_wifi_core_code_fffffff007ffb9b4:
// 0xfffffff007ffb9b4: bl #0xfffffff00804e5c8
bl _n51_wifi_core_code_fffffff00804e5c8
.globl _n51_wifi_core_code_fffffff007ffb9b8
_n51_wifi_core_code_fffffff007ffb9b8:
// 0xfffffff007ffb9b8: cmp w24, #0
cmp w24, #0
.globl _n51_wifi_core_code_fffffff007ffb9bc
_n51_wifi_core_code_fffffff007ffb9bc:
// 0xfffffff007ffb9bc: and w9, w0, #0xffff
and w9, w0, #0xffff
.globl _n51_wifi_core_code_fffffff007ffb9c0
_n51_wifi_core_code_fffffff007ffb9c0:
// 0xfffffff007ffb9c0: ccmp w9, #0, #4, ne
ccmp w9, #0, #4, ne
.globl _n51_wifi_core_code_fffffff007ffb9c4
_n51_wifi_core_code_fffffff007ffb9c4:
// 0xfffffff007ffb9c4: b.ne #0xfffffff007ffb9d4
b.ne _n51_wifi_core_code_fffffff007ffb9d4
.globl _n51_wifi_core_code_fffffff007ffb9c8
_n51_wifi_core_code_fffffff007ffb9c8:
// 0xfffffff007ffb9c8: mov w0, #0x2c7
mov w0, #0x2c7
.globl _n51_wifi_core_code_fffffff007ffb9cc
_n51_wifi_core_code_fffffff007ffb9cc:
// 0xfffffff007ffb9cc: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ffb9d0
_n51_wifi_core_code_fffffff007ffb9d0:
// 0xfffffff007ffb9d0: b #0xfffffff007ffb9e4
b _n51_wifi_core_code_fffffff007ffb9e4
.globl _n51_wifi_core_code_fffffff007ffb9d4
_n51_wifi_core_code_fffffff007ffb9d4:
// 0xfffffff007ffb9d4: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ffb9d8
_n51_wifi_core_code_fffffff007ffb9d8:
// 0xfffffff007ffb9d8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ffb9dc
_n51_wifi_core_code_fffffff007ffb9dc:
// 0xfffffff007ffb9dc: strh w21, [x20]
strh w21, [x20]
.globl _n51_wifi_core_code_fffffff007ffb9e0
_n51_wifi_core_code_fffffff007ffb9e0:
// 0xfffffff007ffb9e0: strh w8, [x19]
strh w8, [x19]
.globl _n51_wifi_core_code_fffffff007ffb9e4
_n51_wifi_core_code_fffffff007ffb9e4:
// 0xfffffff007ffb9e4: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffb9e8
_n51_wifi_core_code_fffffff007ffb9e8:
// 0xfffffff007ffb9e8: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ffb9ec
_n51_wifi_core_code_fffffff007ffb9ec:
// 0xfffffff007ffb9ec: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffb9f0
_n51_wifi_core_code_fffffff007ffb9f0:
// 0xfffffff007ffb9f0: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff007ffb9f4
_n51_wifi_core_code_fffffff007ffb9f4:
// 0xfffffff007ffb9f4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffba10
_n51_wifi_core_code_fffffff007ffba10:
// 0xfffffff007ffba10: sub sp, sp, #0xd0
sub sp, sp, #0xd0
.globl _n51_wifi_core_code_fffffff007ffba14
_n51_wifi_core_code_fffffff007ffba14:
// 0xfffffff007ffba14: stp x26, x25, [sp, #0x80]
stp x26, x25, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007ffba18
_n51_wifi_core_code_fffffff007ffba18:
// 0xfffffff007ffba18: stp x24, x23, [sp, #0x90]
stp x24, x23, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ffba1c
_n51_wifi_core_code_fffffff007ffba1c:
// 0xfffffff007ffba1c: stp x22, x21, [sp, #0xa0]
stp x22, x21, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff007ffba20
_n51_wifi_core_code_fffffff007ffba20:
// 0xfffffff007ffba20: stp x20, x19, [sp, #0xb0]
stp x20, x19, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff007ffba24
_n51_wifi_core_code_fffffff007ffba24:
// 0xfffffff007ffba24: stp x29, x30, [sp, #0xc0]
stp x29, x30, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff007ffba28
_n51_wifi_core_code_fffffff007ffba28:
// 0xfffffff007ffba28: add x29, sp, #0xc0
add x29, sp, #0xc0
.globl _n51_wifi_core_code_fffffff007ffba2c
_n51_wifi_core_code_fffffff007ffba2c:
// 0xfffffff007ffba2c: mov x24, x5
mov x24, x5
.globl _n51_wifi_core_code_fffffff007ffba30
_n51_wifi_core_code_fffffff007ffba30:
// 0xfffffff007ffba30: mov x23, x4
mov x23, x4
.globl _n51_wifi_core_code_fffffff007ffba34
_n51_wifi_core_code_fffffff007ffba34:
// 0xfffffff007ffba34: mov x21, x3
mov x21, x3
.globl _n51_wifi_core_code_fffffff007ffba38
_n51_wifi_core_code_fffffff007ffba38:
// 0xfffffff007ffba38: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff007ffba3c
_n51_wifi_core_code_fffffff007ffba3c:
// 0xfffffff007ffba3c: mov x25, x1
mov x25, x1
.globl _n51_wifi_core_code_fffffff007ffba40
_n51_wifi_core_code_fffffff007ffba40:
// 0xfffffff007ffba40: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ffba44
_n51_wifi_core_code_fffffff007ffba44:
// 0xfffffff007ffba44: adr x1, #0xfffffff008018f74
adrp x1, _n51_wifi_core_code_fffffff008018f74@PAGE
add x1, x1, _n51_wifi_core_code_fffffff008018f74@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffba48
_n51_wifi_core_code_fffffff007ffba48:
// 0xfffffff007ffba48: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ffba4c
_n51_wifi_core_code_fffffff007ffba4c:
// 0xfffffff007ffba4c: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ffba50
_n51_wifi_core_code_fffffff007ffba50:
// 0xfffffff007ffba50: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ffba54
_n51_wifi_core_code_fffffff007ffba54:
// 0xfffffff007ffba54: stp x0, x20, [sp, #0x60]
stp x0, x20, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ffba58
_n51_wifi_core_code_fffffff007ffba58:
// 0xfffffff007ffba58: stp xzr, xzr, [sp, #0x70]
stp xzr, xzr, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ffba5c
_n51_wifi_core_code_fffffff007ffba5c:
// 0xfffffff007ffba5c: mov w0, #0x28
mov w0, #0x28
.globl _n51_wifi_core_code_fffffff007ffba60
_n51_wifi_core_code_fffffff007ffba60:
// 0xfffffff007ffba60: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff007ffba64
_n51_wifi_core_code_fffffff007ffba64:
// 0xfffffff007ffba64: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007ffba68
_n51_wifi_core_code_fffffff007ffba68:
// 0xfffffff007ffba68: cbz x0, #0xfffffff007ffbb28
cbz x0, _n51_wifi_core_code_fffffff007ffbb28
.globl _n51_wifi_core_code_fffffff007ffba6c
_n51_wifi_core_code_fffffff007ffba6c:
// 0xfffffff007ffba6c: str w25, [x19]
str w25, [x19]
.globl _n51_wifi_core_code_fffffff007ffba70
_n51_wifi_core_code_fffffff007ffba70:
// 0xfffffff007ffba70: stp xzr, x21, [x19, #8]
stp xzr, x21, [x19, #8]
.globl _n51_wifi_core_code_fffffff007ffba74
_n51_wifi_core_code_fffffff007ffba74:
// 0xfffffff007ffba74: cbz x24, #0xfffffff007ffbaa0
cbz x24, _n51_wifi_core_code_fffffff007ffbaa0
.globl _n51_wifi_core_code_fffffff007ffba78
_n51_wifi_core_code_fffffff007ffba78:
// 0xfffffff007ffba78: ldr x8, [x20, #0x1b98]
ldr x8, [x20, #7096]
.globl _n51_wifi_core_code_fffffff007ffba7c
_n51_wifi_core_code_fffffff007ffba7c:
// 0xfffffff007ffba7c: cmp x8, x24
cmp x8, x24
.globl _n51_wifi_core_code_fffffff007ffba80
_n51_wifi_core_code_fffffff007ffba80:
// 0xfffffff007ffba80: b.eq #0xfffffff007ffbab4
b.eq _n51_wifi_core_code_fffffff007ffbab4
.globl _n51_wifi_core_code_fffffff007ffba84
_n51_wifi_core_code_fffffff007ffba84:
// 0xfffffff007ffba84: ldr x8, [x20, #0x1ba0]
ldr x8, [x20, #7104]
.globl _n51_wifi_core_code_fffffff007ffba88
_n51_wifi_core_code_fffffff007ffba88:
// 0xfffffff007ffba88: cmp x8, x24
cmp x8, x24
.globl _n51_wifi_core_code_fffffff007ffba8c
_n51_wifi_core_code_fffffff007ffba8c:
// 0xfffffff007ffba8c: b.eq #0xfffffff007ffbae4
b.eq _n51_wifi_core_code_fffffff007ffbae4
.globl _n51_wifi_core_code_fffffff007ffba90
_n51_wifi_core_code_fffffff007ffba90:
// 0xfffffff007ffba90: ldr x8, [x20, #0x1ba8]
ldr x8, [x20, #7112]
.globl _n51_wifi_core_code_fffffff007ffba94
_n51_wifi_core_code_fffffff007ffba94:
// 0xfffffff007ffba94: cmp x8, x24
cmp x8, x24
.globl _n51_wifi_core_code_fffffff007ffba98
_n51_wifi_core_code_fffffff007ffba98:
// 0xfffffff007ffba98: b.ne #0xfffffff007ffbb14
b.ne _n51_wifi_core_code_fffffff007ffbb14
.globl _n51_wifi_core_code_fffffff007ffba9c
_n51_wifi_core_code_fffffff007ffba9c:
// 0xfffffff007ffba9c: b #0xfffffff007ffbae4
b _n51_wifi_core_code_fffffff007ffbae4
.globl _n51_wifi_core_code_fffffff007ffbaa0
_n51_wifi_core_code_fffffff007ffbaa0:
// 0xfffffff007ffbaa0: ldr x8, [x20, #0x1b98]
ldr x8, [x20, #7096]
.globl _n51_wifi_core_code_fffffff007ffbaa4
_n51_wifi_core_code_fffffff007ffbaa4:
// 0xfffffff007ffbaa4: cbz x8, #0xfffffff007ffbabc
cbz x8, _n51_wifi_core_code_fffffff007ffbabc
.globl _n51_wifi_core_code_fffffff007ffbaa8
_n51_wifi_core_code_fffffff007ffbaa8:
// 0xfffffff007ffbaa8: ldr w9, [x8, #0x1f4]
ldr w9, [x8, #0x1f4]
.globl _n51_wifi_core_code_fffffff007ffbaac
_n51_wifi_core_code_fffffff007ffbaac:
// 0xfffffff007ffbaac: cmp w9, w23
cmp w9, w23
.globl _n51_wifi_core_code_fffffff007ffbab0
_n51_wifi_core_code_fffffff007ffbab0:
// 0xfffffff007ffbab0: b.ne #0xfffffff007ffbabc
b.ne _n51_wifi_core_code_fffffff007ffbabc
.globl _n51_wifi_core_code_fffffff007ffbab4
_n51_wifi_core_code_fffffff007ffbab4:
// 0xfffffff007ffbab4: mov w9, #0
mov w9, #0
.globl _n51_wifi_core_code_fffffff007ffbab8
_n51_wifi_core_code_fffffff007ffbab8:
// 0xfffffff007ffbab8: b #0xfffffff007ffbae8
b _n51_wifi_core_code_fffffff007ffbae8
.globl _n51_wifi_core_code_fffffff007ffbabc
_n51_wifi_core_code_fffffff007ffbabc:
// 0xfffffff007ffbabc: ldr x8, [x20, #0x1ba0]
ldr x8, [x20, #7104]
.globl _n51_wifi_core_code_fffffff007ffbac0
_n51_wifi_core_code_fffffff007ffbac0:
// 0xfffffff007ffbac0: cbz x8, #0xfffffff007ffbad0
cbz x8, _n51_wifi_core_code_fffffff007ffbad0
.globl _n51_wifi_core_code_fffffff007ffbac4
_n51_wifi_core_code_fffffff007ffbac4:
// 0xfffffff007ffbac4: ldr w9, [x8, #0xe0]
ldr w9, [x8, #N51_WLAN_VIRTUAL_ID]
.globl _n51_wifi_core_code_fffffff007ffbac8
_n51_wifi_core_code_fffffff007ffbac8:
// 0xfffffff007ffbac8: cmp w9, w23
cmp w9, w23
.globl _n51_wifi_core_code_fffffff007ffbacc
_n51_wifi_core_code_fffffff007ffbacc:
// 0xfffffff007ffbacc: b.eq #0xfffffff007ffbae4
b.eq _n51_wifi_core_code_fffffff007ffbae4
.globl _n51_wifi_core_code_fffffff007ffbad0
_n51_wifi_core_code_fffffff007ffbad0:
// 0xfffffff007ffbad0: ldr x8, [x20, #0x1ba8]
ldr x8, [x20, #7112]
.globl _n51_wifi_core_code_fffffff007ffbad4
_n51_wifi_core_code_fffffff007ffbad4:
// 0xfffffff007ffbad4: cbz x8, #0xfffffff007ffbb14
cbz x8, _n51_wifi_core_code_fffffff007ffbb14
.globl _n51_wifi_core_code_fffffff007ffbad8
_n51_wifi_core_code_fffffff007ffbad8:
// 0xfffffff007ffbad8: ldr w9, [x8, #0xe0]
ldr w9, [x8, #N51_WLAN_VIRTUAL_ID]
.globl _n51_wifi_core_code_fffffff007ffbadc
_n51_wifi_core_code_fffffff007ffbadc:
// 0xfffffff007ffbadc: cmp w9, w23
cmp w9, w23
.globl _n51_wifi_core_code_fffffff007ffbae0
_n51_wifi_core_code_fffffff007ffbae0:
// 0xfffffff007ffbae0: b.ne #0xfffffff007ffbb14
b.ne _n51_wifi_core_code_fffffff007ffbb14
.globl _n51_wifi_core_code_fffffff007ffbae4
_n51_wifi_core_code_fffffff007ffbae4:
// 0xfffffff007ffbae4: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff007ffbae8
_n51_wifi_core_code_fffffff007ffbae8:
// 0xfffffff007ffbae8: str x8, [x19, #0x18]
str x8, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff007ffbaec
_n51_wifi_core_code_fffffff007ffbaec:
// 0xfffffff007ffbaec: strb w9, [x19, #0x20]
strb w9, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff007ffbaf0
_n51_wifi_core_code_fffffff007ffbaf0:
// 0xfffffff007ffbaf0: cbz x21, #0xfffffff007ffbbb8
cbz x21, _n51_wifi_core_code_fffffff007ffbbb8
.globl _n51_wifi_core_code_fffffff007ffbaf4
_n51_wifi_core_code_fffffff007ffbaf4:
// 0xfffffff007ffbaf4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffbaf8
_n51_wifi_core_code_fffffff007ffbaf8:
// 0xfffffff007ffbaf8: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff007ffbafc
_n51_wifi_core_code_fffffff007ffbafc:
// 0xfffffff007ffbafc: str x0, [x19, #8]
str x0, [x19, #8]
.globl _n51_wifi_core_code_fffffff007ffbb00
_n51_wifi_core_code_fffffff007ffbb00:
// 0xfffffff007ffbb00: cbz x0, #0xfffffff007ffbb28
cbz x0, _n51_wifi_core_code_fffffff007ffbb28
.globl _n51_wifi_core_code_fffffff007ffbb04
_n51_wifi_core_code_fffffff007ffbb04:
// 0xfffffff007ffbb04: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff007ffbb08
_n51_wifi_core_code_fffffff007ffbb08:
// 0xfffffff007ffbb08: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff007ffbb0c
_n51_wifi_core_code_fffffff007ffbb0c:
// 0xfffffff007ffbb0c: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff007ffbb10
_n51_wifi_core_code_fffffff007ffbb10:
// 0xfffffff007ffbb10: b #0xfffffff007ffbbbc
b _n51_wifi_core_code_fffffff007ffbbbc
.globl _n51_wifi_core_code_fffffff007ffbb14
_n51_wifi_core_code_fffffff007ffbb14:
// 0xfffffff007ffbb14: ldr x21, [x20, #0x1db0]
ldr x21, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ffbb18
_n51_wifi_core_code_fffffff007ffbb18:
// 0xfffffff007ffbb18: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff007ffbb1c
_n51_wifi_core_code_fffffff007ffbb1c:
// 0xfffffff007ffbb1c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ffbb20
_n51_wifi_core_code_fffffff007ffbb20:
// 0xfffffff007ffbb20: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ffbb24
_n51_wifi_core_code_fffffff007ffbb24:
// 0xfffffff007ffbb24: b.ge #0xfffffff007ffbc2c
b.ge _n51_wifi_core_code_fffffff007ffbc2c
.globl _n51_wifi_core_code_fffffff007ffbb28
_n51_wifi_core_code_fffffff007ffbb28:
// 0xfffffff007ffbb28: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff007ffbb2c
_n51_wifi_core_code_fffffff007ffbb2c:
// 0xfffffff007ffbb2c: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007ffbb30
_n51_wifi_core_code_fffffff007ffbb30:
// 0xfffffff007ffbb30: ldr x8, [x20, #0x428]
ldr x8, [x20, #1096]
.globl _n51_wifi_core_code_fffffff007ffbb34
_n51_wifi_core_code_fffffff007ffbb34:
// 0xfffffff007ffbb34: sub x0, x0, x8
sub x0, x0, x8
.globl _n51_wifi_core_code_fffffff007ffbb38
_n51_wifi_core_code_fffffff007ffbb38:
// 0xfffffff007ffbb38: add x1, sp, #0x58
add x1, sp, #0x58
.globl _n51_wifi_core_code_fffffff007ffbb3c
_n51_wifi_core_code_fffffff007ffbb3c:
// 0xfffffff007ffbb3c: bl #0xfffffff00775f214
bl _absolutetime_to_nanoseconds
.globl _n51_wifi_core_code_fffffff007ffbb40
_n51_wifi_core_code_fffffff007ffbb40:
// 0xfffffff007ffbb40: ldr w8, [x20, #0x430]
ldr w8, [x20, #1104]
.globl _n51_wifi_core_code_fffffff007ffbb44
_n51_wifi_core_code_fffffff007ffbb44:
// 0xfffffff007ffbb44: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff007ffbb48
_n51_wifi_core_code_fffffff007ffbb48:
// 0xfffffff007ffbb48: str w8, [x20, #0x430]
str w8, [x20, #1104]
.globl _n51_wifi_core_code_fffffff007ffbb4c
_n51_wifi_core_code_fffffff007ffbb4c:
// 0xfffffff007ffbb4c: ldr x9, [sp, #0x58]
ldr x9, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff007ffbb50
_n51_wifi_core_code_fffffff007ffbb50:
// 0xfffffff007ffbb50: mov x10, #0xf200
mov x10, #0xf200
.globl _n51_wifi_core_code_fffffff007ffbb54
_n51_wifi_core_code_fffffff007ffbb54:
// 0xfffffff007ffbb54: movk x10, #0x2a05, lsl #16
movk x10, #0x2a05, lsl #16
.globl _n51_wifi_core_code_fffffff007ffbb58
_n51_wifi_core_code_fffffff007ffbb58:
// 0xfffffff007ffbb58: movk x10, #1, lsl #32
movk x10, #1, lsl #32
.globl _n51_wifi_core_code_fffffff007ffbb5c
_n51_wifi_core_code_fffffff007ffbb5c:
// 0xfffffff007ffbb5c: cmp x9, x10
cmp x9, x10
.globl _n51_wifi_core_code_fffffff007ffbb60
_n51_wifi_core_code_fffffff007ffbb60:
// 0xfffffff007ffbb60: b.lo #0xfffffff007ffbbf4
b.lo _n51_wifi_core_code_fffffff007ffbbf4
.globl _n51_wifi_core_code_fffffff007ffbb64
_n51_wifi_core_code_fffffff007ffbb64:
// 0xfffffff007ffbb64: str x21, [x20, #0x428]
str x21, [x20, #1096]
.globl _n51_wifi_core_code_fffffff007ffbb68
_n51_wifi_core_code_fffffff007ffbb68:
// 0xfffffff007ffbb68: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ffbb6c
_n51_wifi_core_code_fffffff007ffbb6c:
// 0xfffffff007ffbb6c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffbb70
_n51_wifi_core_code_fffffff007ffbb70:
// 0xfffffff007ffbb70: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ffbb74
_n51_wifi_core_code_fffffff007ffbb74:
// 0xfffffff007ffbb74: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ffbb78
_n51_wifi_core_code_fffffff007ffbb78:
// 0xfffffff007ffbb78: b.ge #0xfffffff007ffbc68
b.ge _n51_wifi_core_code_fffffff007ffbc68
.globl _n51_wifi_core_code_fffffff007ffbb7c
_n51_wifi_core_code_fffffff007ffbb7c:
// 0xfffffff007ffbb7c: str wzr, [x20, #0x430]
str wzr, [x20, #1104]
.globl _n51_wifi_core_code_fffffff007ffbb80
_n51_wifi_core_code_fffffff007ffbb80:
// 0xfffffff007ffbb80: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007ffbb84
_n51_wifi_core_code_fffffff007ffbb84:
// 0xfffffff007ffbb84: ldr d0, [x8, #0xc78]
adrp x8, L_n51_core_control_constant_fffffff007043c78@PAGE
add x8, x8, L_n51_core_control_constant_fffffff007043c78@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff007ffbb88
_n51_wifi_core_code_fffffff007ffbb88:
// 0xfffffff007ffbb88: str d0, [sp, #0x30]
str d0, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ffbb8c
_n51_wifi_core_code_fffffff007ffbb8c:
// 0xfffffff007ffbb8c: str xzr, [sp, #0x38]
str xzr, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff007ffbb90
_n51_wifi_core_code_fffffff007ffbb90:
// 0xfffffff007ffbb90: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff007ffbb94
_n51_wifi_core_code_fffffff007ffbb94:
// 0xfffffff007ffbb94: str w8, [sp, #0x40]
str w8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ffbb98
_n51_wifi_core_code_fffffff007ffbb98:
// 0xfffffff007ffbb98: str xzr, [sp, #0x48]
str xzr, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ffbb9c
_n51_wifi_core_code_fffffff007ffbb9c:
// 0xfffffff007ffbb9c: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff007ffbba0
_n51_wifi_core_code_fffffff007ffbba0:
// 0xfffffff007ffbba0: str w0, [sp, #0x50]
str w0, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ffbba4
_n51_wifi_core_code_fffffff007ffbba4:
// 0xfffffff007ffbba4: add x1, sp, #0x30
add x1, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ffbba8
_n51_wifi_core_code_fffffff007ffbba8:
// 0xfffffff007ffbba8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ffbbac
_n51_wifi_core_code_fffffff007ffbbac:
// 0xfffffff007ffbbac: bl #0xfffffff00800caf0
bl _n51_wifi_core_code_fffffff00800caf0
.globl _n51_wifi_core_code_fffffff007ffbbb0
_n51_wifi_core_code_fffffff007ffbbb0:
// 0xfffffff007ffbbb0: cbnz x19, #0xfffffff007ffbc0c
cbnz x19, _n51_wifi_core_code_fffffff007ffbc0c
.globl _n51_wifi_core_code_fffffff007ffbbb4
_n51_wifi_core_code_fffffff007ffbbb4:
// 0xfffffff007ffbbb4: b #0xfffffff007ffbbd8
b _n51_wifi_core_code_fffffff007ffbbd8
.globl _n51_wifi_core_code_fffffff007ffbbb8
_n51_wifi_core_code_fffffff007ffbbb8:
// 0xfffffff007ffbbb8: str xzr, [x19, #8]
str xzr, [x19, #8]
.globl _n51_wifi_core_code_fffffff007ffbbbc
_n51_wifi_core_code_fffffff007ffbbbc:
// 0xfffffff007ffbbbc: str x19, [sp, #0x70]
str x19, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ffbbc0
_n51_wifi_core_code_fffffff007ffbbc0:
// 0xfffffff007ffbbc0: ldr x0, [x20, #0xa20]
ldr x0, [x20, #2624]
.globl _n51_wifi_core_code_fffffff007ffbbc4
_n51_wifi_core_code_fffffff007ffbbc4:
// 0xfffffff007ffbbc4: add x1, sp, #0x60
add x1, sp, #0x60
.globl _n51_wifi_core_code_fffffff007ffbbc8
_n51_wifi_core_code_fffffff007ffbbc8:
// 0xfffffff007ffbbc8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ffbbcc
_n51_wifi_core_code_fffffff007ffbbcc:
// 0xfffffff007ffbbcc: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ffbbd0
_n51_wifi_core_code_fffffff007ffbbd0:
// 0xfffffff007ffbbd0: bl #0xfffffff008063390
bl _n51_wifi_core_code_fffffff008063390
.globl _n51_wifi_core_code_fffffff007ffbbd4
_n51_wifi_core_code_fffffff007ffbbd4:
// 0xfffffff007ffbbd4: cbnz w0, #0xfffffff007ffbb28
cbnz w0, _n51_wifi_core_code_fffffff007ffbb28
.globl _n51_wifi_core_code_fffffff007ffbbd8
_n51_wifi_core_code_fffffff007ffbbd8:
// 0xfffffff007ffbbd8: ldp x29, x30, [sp, #0xc0]
ldp x29, x30, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff007ffbbdc
_n51_wifi_core_code_fffffff007ffbbdc:
// 0xfffffff007ffbbdc: ldp x20, x19, [sp, #0xb0]
ldp x20, x19, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff007ffbbe0
_n51_wifi_core_code_fffffff007ffbbe0:
// 0xfffffff007ffbbe0: ldp x22, x21, [sp, #0xa0]
ldp x22, x21, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff007ffbbe4
_n51_wifi_core_code_fffffff007ffbbe4:
// 0xfffffff007ffbbe4: ldp x24, x23, [sp, #0x90]
ldp x24, x23, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ffbbe8
_n51_wifi_core_code_fffffff007ffbbe8:
// 0xfffffff007ffbbe8: ldp x26, x25, [sp, #0x80]
ldp x26, x25, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007ffbbec
_n51_wifi_core_code_fffffff007ffbbec:
// 0xfffffff007ffbbec: add sp, sp, #0xd0
add sp, sp, #0xd0
.globl _n51_wifi_core_code_fffffff007ffbbf0
_n51_wifi_core_code_fffffff007ffbbf0:
// 0xfffffff007ffbbf0: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffbbf4
_n51_wifi_core_code_fffffff007ffbbf4:
// 0xfffffff007ffbbf4: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ffbbf8
_n51_wifi_core_code_fffffff007ffbbf8:
// 0xfffffff007ffbbf8: ldr x10, [x0, #0x138]
ldr x10, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ffbbfc
_n51_wifi_core_code_fffffff007ffbbfc:
// 0xfffffff007ffbbfc: ldr w10, [x10, #8]
ldr w10, [x10, #8]
.globl _n51_wifi_core_code_fffffff007ffbc00
_n51_wifi_core_code_fffffff007ffbc00:
// 0xfffffff007ffbc00: cmp w10, #5
cmp w10, #5
.globl _n51_wifi_core_code_fffffff007ffbc04
_n51_wifi_core_code_fffffff007ffbc04:
// 0xfffffff007ffbc04: b.ge #0xfffffff007ffbc8c
b.ge _n51_wifi_core_code_fffffff007ffbc8c
.globl _n51_wifi_core_code_fffffff007ffbc08
_n51_wifi_core_code_fffffff007ffbc08:
// 0xfffffff007ffbc08: cbz x19, #0xfffffff007ffbbd8
cbz x19, _n51_wifi_core_code_fffffff007ffbbd8
.globl _n51_wifi_core_code_fffffff007ffbc0c
_n51_wifi_core_code_fffffff007ffbc0c:
// 0xfffffff007ffbc0c: ldr x0, [x19, #8]
ldr x0, [x19, #8]
.globl _n51_wifi_core_code_fffffff007ffbc10
_n51_wifi_core_code_fffffff007ffbc10:
// 0xfffffff007ffbc10: cbz x0, #0xfffffff007ffbc1c
cbz x0, _n51_wifi_core_code_fffffff007ffbc1c
.globl _n51_wifi_core_code_fffffff007ffbc14
_n51_wifi_core_code_fffffff007ffbc14:
// 0xfffffff007ffbc14: ldr x1, [x19, #0x10]
ldr x1, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff007ffbc18
_n51_wifi_core_code_fffffff007ffbc18:
// 0xfffffff007ffbc18: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff007ffbc1c
_n51_wifi_core_code_fffffff007ffbc1c:
// 0xfffffff007ffbc1c: mov w1, #0x28
mov w1, #0x28
.globl _n51_wifi_core_code_fffffff007ffbc20
_n51_wifi_core_code_fffffff007ffbc20:
// 0xfffffff007ffbc20: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ffbc24
_n51_wifi_core_code_fffffff007ffbc24:
// 0xfffffff007ffbc24: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff007ffbc28
_n51_wifi_core_code_fffffff007ffbc28:
// 0xfffffff007ffbc28: b #0xfffffff007ffbbd8
b _n51_wifi_core_code_fffffff007ffbbd8
.globl _n51_wifi_core_code_fffffff007ffbc2c
_n51_wifi_core_code_fffffff007ffbc2c:
// 0xfffffff007ffbc2c: mov w22, w25
mov w22, w25
.globl _n51_wifi_core_code_fffffff007ffbc30
_n51_wifi_core_code_fffffff007ffbc30:
// 0xfffffff007ffbc30: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ffbc34
_n51_wifi_core_code_fffffff007ffbc34:
// 0xfffffff007ffbc34: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff007ffbc38
_n51_wifi_core_code_fffffff007ffbc38:
// 0xfffffff007ffbc38: mov w8, w23
mov w8, w23
.globl _n51_wifi_core_code_fffffff007ffbc3c
_n51_wifi_core_code_fffffff007ffbc3c:
// 0xfffffff007ffbc3c: stp x0, x8, [sp, #0x18]
stp x0, x8, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff007ffbc40
_n51_wifi_core_code_fffffff007ffbc40:
// 0xfffffff007ffbc40: mov w8, #0x7b7
mov w8, #0x7b7
.globl _n51_wifi_core_code_fffffff007ffbc44
_n51_wifi_core_code_fffffff007ffbc44:
// 0xfffffff007ffbc44: adrp x9, #0xfffffff007228000
nop
.globl _n51_wifi_core_code_fffffff007ffbc48
_n51_wifi_core_code_fffffff007ffbc48:
// 0xfffffff007ffbc48: add x9, x9, #0x4a6
adrp x9, L_n51_core_control_string_fffffff0072284a6@PAGE
add x9, x9, L_n51_core_control_string_fffffff0072284a6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffbc4c
_n51_wifi_core_code_fffffff007ffbc4c:
// 0xfffffff007ffbc4c: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ffbc50
_n51_wifi_core_code_fffffff007ffbc50:
// 0xfffffff007ffbc50: stp x8, x22, [sp, #8]
stp x8, x22, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ffbc54
_n51_wifi_core_code_fffffff007ffbc54:
// 0xfffffff007ffbc54: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffbc58
_n51_wifi_core_code_fffffff007ffbc58:
// 0xfffffff007ffbc58: add x1, x1, #0xf1
adrp x1, L_n51_core_control_string_fffffff0072450f1@PAGE
add x1, x1, L_n51_core_control_string_fffffff0072450f1@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffbc5c
_n51_wifi_core_code_fffffff007ffbc5c:
// 0xfffffff007ffbc5c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ffbc60
_n51_wifi_core_code_fffffff007ffbc60:
// 0xfffffff007ffbc60: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ffbc64
_n51_wifi_core_code_fffffff007ffbc64:
// 0xfffffff007ffbc64: b #0xfffffff007ffbb28
b _n51_wifi_core_code_fffffff007ffbb28
.globl _n51_wifi_core_code_fffffff007ffbc68
_n51_wifi_core_code_fffffff007ffbc68:
// 0xfffffff007ffbc68: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffbc6c
_n51_wifi_core_code_fffffff007ffbc6c:
// 0xfffffff007ffbc6c: mov w8, #0x7da
mov w8, #0x7da
.globl _n51_wifi_core_code_fffffff007ffbc70
_n51_wifi_core_code_fffffff007ffbc70:
// 0xfffffff007ffbc70: adrp x9, #0xfffffff007228000
nop
.globl _n51_wifi_core_code_fffffff007ffbc74
_n51_wifi_core_code_fffffff007ffbc74:
// 0xfffffff007ffbc74: add x9, x9, #0x4a6
adrp x9, L_n51_core_control_string_fffffff0072284a6@PAGE
add x9, x9, L_n51_core_control_string_fffffff0072284a6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffbc78
_n51_wifi_core_code_fffffff007ffbc78:
// 0xfffffff007ffbc78: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffbc7c
_n51_wifi_core_code_fffffff007ffbc7c:
// 0xfffffff007ffbc7c: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffbc80
_n51_wifi_core_code_fffffff007ffbc80:
// 0xfffffff007ffbc80: add x1, x1, #0x12d
adrp x1, L_n51_core_control_string_fffffff00724512d@PAGE
add x1, x1, L_n51_core_control_string_fffffff00724512d@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffbc84
_n51_wifi_core_code_fffffff007ffbc84:
// 0xfffffff007ffbc84: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ffbc88
_n51_wifi_core_code_fffffff007ffbc88:
// 0xfffffff007ffbc88: b #0xfffffff007ffbb7c
b _n51_wifi_core_code_fffffff007ffbb7c
.globl _n51_wifi_core_code_fffffff007ffbc8c
_n51_wifi_core_code_fffffff007ffbc8c:
// 0xfffffff007ffbc8c: lsr x10, x9, #9
lsr x10, x9, #9
.globl _n51_wifi_core_code_fffffff007ffbc90
_n51_wifi_core_code_fffffff007ffbc90:
// 0xfffffff007ffbc90: mov x11, #0x5a53
mov x11, #0x5a53
.globl _n51_wifi_core_code_fffffff007ffbc94
_n51_wifi_core_code_fffffff007ffbc94:
// 0xfffffff007ffbc94: movk x11, #0xa09b, lsl #16
movk x11, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff007ffbc98
_n51_wifi_core_code_fffffff007ffbc98:
// 0xfffffff007ffbc98: movk x11, #0xb82f, lsl #32
movk x11, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff007ffbc9c
_n51_wifi_core_code_fffffff007ffbc9c:
// 0xfffffff007ffbc9c: movk x11, #0x44, lsl #48
movk x11, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff007ffbca0
_n51_wifi_core_code_fffffff007ffbca0:
// 0xfffffff007ffbca0: umulh x10, x10, x11
umulh x10, x10, x11
.globl _n51_wifi_core_code_fffffff007ffbca4
_n51_wifi_core_code_fffffff007ffbca4:
// 0xfffffff007ffbca4: lsr x10, x10, #0xb
lsr x10, x10, #0xb
.globl _n51_wifi_core_code_fffffff007ffbca8
_n51_wifi_core_code_fffffff007ffbca8:
// 0xfffffff007ffbca8: mov x11, #-0xca00
mov x11, #-0xca00
.globl _n51_wifi_core_code_fffffff007ffbcac
_n51_wifi_core_code_fffffff007ffbcac:
// 0xfffffff007ffbcac: movk x11, #0xc465, lsl #16
movk x11, #0xc465, lsl #16
.globl _n51_wifi_core_code_fffffff007ffbcb0
_n51_wifi_core_code_fffffff007ffbcb0:
// 0xfffffff007ffbcb0: madd x9, x10, x11, x9
madd x9, x10, x11, x9
.globl _n51_wifi_core_code_fffffff007ffbcb4
_n51_wifi_core_code_fffffff007ffbcb4:
// 0xfffffff007ffbcb4: lsr x9, x9, #3
lsr x9, x9, #3
.globl _n51_wifi_core_code_fffffff007ffbcb8
_n51_wifi_core_code_fffffff007ffbcb8:
// 0xfffffff007ffbcb8: mov x11, #0xf7cf
mov x11, #0xf7cf
.globl _n51_wifi_core_code_fffffff007ffbcbc
_n51_wifi_core_code_fffffff007ffbcbc:
// 0xfffffff007ffbcbc: movk x11, #0xe353, lsl #16
movk x11, #0xe353, lsl #16
.globl _n51_wifi_core_code_fffffff007ffbcc0
_n51_wifi_core_code_fffffff007ffbcc0:
// 0xfffffff007ffbcc0: movk x11, #0x9ba5, lsl #32
movk x11, #0x9ba5, lsl #32
.globl _n51_wifi_core_code_fffffff007ffbcc4
_n51_wifi_core_code_fffffff007ffbcc4:
// 0xfffffff007ffbcc4: movk x11, #0x20c4, lsl #48
movk x11, #0x20c4, lsl #48
.globl _n51_wifi_core_code_fffffff007ffbcc8
_n51_wifi_core_code_fffffff007ffbcc8:
// 0xfffffff007ffbcc8: umulh x9, x9, x11
umulh x9, x9, x11
.globl _n51_wifi_core_code_fffffff007ffbccc
_n51_wifi_core_code_fffffff007ffbccc:
// 0xfffffff007ffbccc: lsr x9, x9, #4
lsr x9, x9, #4
.globl _n51_wifi_core_code_fffffff007ffbcd0
_n51_wifi_core_code_fffffff007ffbcd0:
// 0xfffffff007ffbcd0: mov w11, #0x7df
mov w11, #0x7df
.globl _n51_wifi_core_code_fffffff007ffbcd4
_n51_wifi_core_code_fffffff007ffbcd4:
// 0xfffffff007ffbcd4: adrp x12, #0xfffffff007228000
nop
.globl _n51_wifi_core_code_fffffff007ffbcd8
_n51_wifi_core_code_fffffff007ffbcd8:
// 0xfffffff007ffbcd8: add x12, x12, #0x4a6
adrp x12, L_n51_core_control_string_fffffff0072284a6@PAGE
add x12, x12, L_n51_core_control_string_fffffff0072284a6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffbcdc
_n51_wifi_core_code_fffffff007ffbcdc:
// 0xfffffff007ffbcdc: stp x12, x11, [sp]
stp x12, x11, [sp]
.globl _n51_wifi_core_code_fffffff007ffbce0
_n51_wifi_core_code_fffffff007ffbce0:
// 0xfffffff007ffbce0: stp x8, x10, [sp, #0x10]
stp x8, x10, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffbce4
_n51_wifi_core_code_fffffff007ffbce4:
// 0xfffffff007ffbce4: str x9, [sp, #0x20]
str x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ffbce8
_n51_wifi_core_code_fffffff007ffbce8:
// 0xfffffff007ffbce8: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffbcec
_n51_wifi_core_code_fffffff007ffbcec:
// 0xfffffff007ffbcec: add x1, x1, #0x1c4
adrp x1, L_n51_core_control_string_fffffff0072451c4@PAGE
add x1, x1, L_n51_core_control_string_fffffff0072451c4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffbcf0
_n51_wifi_core_code_fffffff007ffbcf0:
// 0xfffffff007ffbcf0: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff007ffbcf4
_n51_wifi_core_code_fffffff007ffbcf4:
// 0xfffffff007ffbcf4: cbnz x19, #0xfffffff007ffbc0c
cbnz x19, _n51_wifi_core_code_fffffff007ffbc0c
.globl _n51_wifi_core_code_fffffff007ffbcf8
_n51_wifi_core_code_fffffff007ffbcf8:
// 0xfffffff007ffbcf8: b #0xfffffff007ffbbd8
b _n51_wifi_core_code_fffffff007ffbbd8
.globl _n51_wifi_core_code_fffffff008018f74
_n51_wifi_core_code_fffffff008018f74:
// 0xfffffff008018f74: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008018f78
_n51_wifi_core_code_fffffff008018f78:
// 0xfffffff008018f78: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008018f7c
_n51_wifi_core_code_fffffff008018f7c:
// 0xfffffff008018f7c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008018f80
_n51_wifi_core_code_fffffff008018f80:
// 0xfffffff008018f80: ldr x19, [x2]
ldr x19, [x2]
.globl _n51_wifi_core_code_fffffff008018f84
_n51_wifi_core_code_fffffff008018f84:
// 0xfffffff008018f84: ldr w1, [x19]
ldr w1, [x19]
.globl _n51_wifi_core_code_fffffff008018f88
_n51_wifi_core_code_fffffff008018f88:
// 0xfffffff008018f88: ldp x2, x3, [x19, #8]
ldp x2, x3, [x19, #8]
.globl _n51_wifi_core_code_fffffff008018f8c
_n51_wifi_core_code_fffffff008018f8c:
// 0xfffffff008018f8c: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008018f90
_n51_wifi_core_code_fffffff008018f90:
// 0xfffffff008018f90: ldrb w8, [x19, #0x20]
ldrb w8, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008018f94
_n51_wifi_core_code_fffffff008018f94:
// 0xfffffff008018f94: cbz w8, #0xfffffff008018fa0
cbz w8, _n51_wifi_core_code_fffffff008018fa0
.globl _n51_wifi_core_code_fffffff008018f98
_n51_wifi_core_code_fffffff008018f98:
// 0xfffffff008018f98: bl #0xfffffff007fcc4e0
bl _n51_wifi_family_post_virtual12
.globl _n51_wifi_core_code_fffffff008018f9c
_n51_wifi_core_code_fffffff008018f9c:
// 0xfffffff008018f9c: b #0xfffffff008018fa4
b _n51_wifi_core_code_fffffff008018fa4
.globl _n51_wifi_core_code_fffffff008018fa0
_n51_wifi_core_code_fffffff008018fa0:
// 0xfffffff008018fa0: bl #0xfffffff007fbd45c
bl _n51_wifi_family_post_primary12
.globl _n51_wifi_core_code_fffffff008018fa4
_n51_wifi_core_code_fffffff008018fa4:
// 0xfffffff008018fa4: ldp x0, x1, [x19, #8]
ldp x0, x1, [x19, #8]
.globl _n51_wifi_core_code_fffffff008018fa8
_n51_wifi_core_code_fffffff008018fa8:
// 0xfffffff008018fa8: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff008018fac
_n51_wifi_core_code_fffffff008018fac:
// 0xfffffff008018fac: mov w1, #0x28
mov w1, #0x28
.globl _n51_wifi_core_code_fffffff008018fb0
_n51_wifi_core_code_fffffff008018fb0:
// 0xfffffff008018fb0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008018fb4
_n51_wifi_core_code_fffffff008018fb4:
// 0xfffffff008018fb4: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008018fb8
_n51_wifi_core_code_fffffff008018fb8:
// 0xfffffff008018fb8: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008018fbc
_n51_wifi_core_code_fffffff008018fbc:
// 0xfffffff008018fbc: b #0xfffffff007c22794
b _IOFree
.globl _n51_wifi_core_code_fffffff008018fc0
_n51_wifi_core_code_fffffff008018fc0:
// 0xfffffff008018fc0: ldr x0, [x0, #0xa30]
ldr x0, [x0, #2640]
.globl _n51_wifi_core_code_fffffff008018fc4
_n51_wifi_core_code_fffffff008018fc4:
// 0xfffffff008018fc4: ldrb w8, [x1, #5]
ldrb w8, [x1, #5]
.globl _n51_wifi_core_code_fffffff008018fc8
_n51_wifi_core_code_fffffff008018fc8:
// 0xfffffff008018fc8: tbnz w8, #7, #0xfffffff008018fd8
tbnz w8, #7, _n51_wifi_core_code_fffffff008018fd8
.globl _n51_wifi_core_code_fffffff008018fcc
_n51_wifi_core_code_fffffff008018fcc:
// 0xfffffff008018fcc: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008018fd0
_n51_wifi_core_code_fffffff008018fd0:
// 0xfffffff008018fd0: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008018fd4
_n51_wifi_core_code_fffffff008018fd4:
// 0xfffffff008018fd4: b #0xfffffff00807042c
b _n51_wifi_core_code_fffffff00807042c
.globl _n51_wifi_core_code_fffffff008018fd8
_n51_wifi_core_code_fffffff008018fd8:
// 0xfffffff008018fd8: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008018fdc
_n51_wifi_core_code_fffffff008018fdc:
// 0xfffffff008018fdc: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008018fe0
_n51_wifi_core_code_fffffff008018fe0:
// 0xfffffff008018fe0: b #0xfffffff0080700b8
b _n51_wifi_core_code_fffffff0080700b8
.globl _n51_wifi_core_code_fffffff00804e5c8
_n51_wifi_core_code_fffffff00804e5c8:
// 0xfffffff00804e5c8: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804e5cc
_n51_wifi_core_code_fffffff00804e5cc:
// 0xfffffff00804e5cc: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804e5d0
_n51_wifi_core_code_fffffff00804e5d0:
// 0xfffffff00804e5d0: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804e5d4
_n51_wifi_core_code_fffffff00804e5d4:
// 0xfffffff00804e5d4: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804e5d8
_n51_wifi_core_code_fffffff00804e5d8:
// 0xfffffff00804e5d8: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00804e5dc
_n51_wifi_core_code_fffffff00804e5dc:
// 0xfffffff00804e5dc: mov x22, x3
mov x22, x3
.globl _n51_wifi_core_code_fffffff00804e5e0
_n51_wifi_core_code_fffffff00804e5e0:
// 0xfffffff00804e5e0: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00804e5e4
_n51_wifi_core_code_fffffff00804e5e4:
// 0xfffffff00804e5e4: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff00804e5e8
_n51_wifi_core_code_fffffff00804e5e8:
// 0xfffffff00804e5e8: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00804e5ec
_n51_wifi_core_code_fffffff00804e5ec:
// 0xfffffff00804e5ec: str w3, [sp, #0xc]
str w3, [sp, #0xc]
.globl _n51_wifi_core_code_fffffff00804e5f0
_n51_wifi_core_code_fffffff00804e5f0:
// 0xfffffff00804e5f0: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff00804e5f4
_n51_wifi_core_code_fffffff00804e5f4:
// 0xfffffff00804e5f4: add x1, sp, #0xc
add x1, sp, #0xc
.globl _n51_wifi_core_code_fffffff00804e5f8
_n51_wifi_core_code_fffffff00804e5f8:
// 0xfffffff00804e5f8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804e5fc
_n51_wifi_core_code_fffffff00804e5fc:
// 0xfffffff00804e5fc: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff00804e600
_n51_wifi_core_code_fffffff00804e600:
// 0xfffffff00804e600: cbnz w0, #0xfffffff00804e658
cbnz w0, _n51_wifi_core_code_fffffff00804e658
.globl _n51_wifi_core_code_fffffff00804e604
_n51_wifi_core_code_fffffff00804e604:
// 0xfffffff00804e604: str w22, [sp, #0xc]
str w22, [sp, #0xc]
.globl _n51_wifi_core_code_fffffff00804e608
_n51_wifi_core_code_fffffff00804e608:
// 0xfffffff00804e608: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804e60c
_n51_wifi_core_code_fffffff00804e60c:
// 0xfffffff00804e60c: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff00804e610
_n51_wifi_core_code_fffffff00804e610:
// 0xfffffff00804e610: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff00804e614
_n51_wifi_core_code_fffffff00804e614:
// 0xfffffff00804e614: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804e618
_n51_wifi_core_code_fffffff00804e618:
// 0xfffffff00804e618: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804e61c
_n51_wifi_core_code_fffffff00804e61c:
// 0xfffffff00804e61c: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff00804e620
_n51_wifi_core_code_fffffff00804e620:
// 0xfffffff00804e620: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804e624
_n51_wifi_core_code_fffffff00804e624:
// 0xfffffff00804e624: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00804e628
_n51_wifi_core_code_fffffff00804e628:
// 0xfffffff00804e628: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804e62c
_n51_wifi_core_code_fffffff00804e62c:
// 0xfffffff00804e62c: ldr x1, [x8, #0x928]
adrp x1, __ZN6OSData10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN6OSData10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804e630
_n51_wifi_core_code_fffffff00804e630:
// 0xfffffff00804e630: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00804e634
_n51_wifi_core_code_fffffff00804e634:
// 0xfffffff00804e634: cbz x0, #0xfffffff00804e658
cbz x0, _n51_wifi_core_code_fffffff00804e658
.globl _n51_wifi_core_code_fffffff00804e638
_n51_wifi_core_code_fffffff00804e638:
// 0xfffffff00804e638: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804e63c
_n51_wifi_core_code_fffffff00804e63c:
// 0xfffffff00804e63c: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff00804e640
_n51_wifi_core_code_fffffff00804e640:
// 0xfffffff00804e640: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff00804e644
_n51_wifi_core_code_fffffff00804e644:
// 0xfffffff00804e644: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00804e648
_n51_wifi_core_code_fffffff00804e648:
// 0xfffffff00804e648: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804e64c
_n51_wifi_core_code_fffffff00804e64c:
// 0xfffffff00804e64c: cbz x0, #0xfffffff00804e658
cbz x0, _n51_wifi_core_code_fffffff00804e658
.globl _n51_wifi_core_code_fffffff00804e650
_n51_wifi_core_code_fffffff00804e650:
// 0xfffffff00804e650: ldr w8, [x0]
ldr w8, [x0]
.globl _n51_wifi_core_code_fffffff00804e654
_n51_wifi_core_code_fffffff00804e654:
// 0xfffffff00804e654: str w8, [sp, #0xc]
str w8, [sp, #0xc]
.globl _n51_wifi_core_code_fffffff00804e658
_n51_wifi_core_code_fffffff00804e658:
// 0xfffffff00804e658: ldr w0, [sp, #0xc]
ldr w0, [sp, #0xc]
.globl _n51_wifi_core_code_fffffff00804e65c
_n51_wifi_core_code_fffffff00804e65c:
// 0xfffffff00804e65c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804e660
_n51_wifi_core_code_fffffff00804e660:
// 0xfffffff00804e660: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804e664
_n51_wifi_core_code_fffffff00804e664:
// 0xfffffff00804e664: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804e668
_n51_wifi_core_code_fffffff00804e668:
// 0xfffffff00804e668: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804e66c
_n51_wifi_core_code_fffffff00804e66c:
// 0xfffffff00804e66c: ret 
ret 
.section __TEXT,__const
.p2align 3
L_n51_core_control_constant_fffffff007043c78:
.byte 33,133,255,227,0,0,0,0
.section __TEXT,__cstring,cstring_literals
L_n51_core_control_string_fffffff0072284a6:
.byte 112,111,115,116,77,101,115,115,97,103,101,0
L_n51_core_control_string_fffffff0072450f1:
.byte 37,115,64,37,100,58,32,58,32,109,115,103,61,37,108,117,32,99,97,110,116,32,102,105,110,100,32,109,121,32,105,110,116,101,114,102,97,99,101,32,105,102,110,101,116,61,37,112,44,32,105,102,73,100,61,37,108,117,10,0
L_n51_core_control_string_fffffff00724512d:
.byte 37,115,64,37,100,58,70,97,105,108,101,100,32,116,111,32,97,108,108,111,99,97,116,101,32,77,101,109,111,114,121,32,102,111,114,32,80,111,115,116,77,101,115,115,97,103,101,32,112,97,114,97,109,115,32,111,114,32,110,111,32,115,112,97,99,101,32,105,110,32,84,97,115,107,77,97,115,116,101,114,32,113,117,101,117,101,32,40,104,97,112,112,101,110,101,100,32,37,100,32,116,105,109,101,115,32,115,105,110,99,101,32,108,97,115,116,32,108,111,103,32,112,114,105,110,116,41,32,45,62,32,69,118,101,110,116,32,110,111,116,32,104,97,110,100,108,101,100,33,10,0
L_n51_core_control_string_fffffff0072451c4:
.byte 37,115,64,37,100,58,70,97,105,108,44,32,69,114,114,111,114,67,111,117,110,116,101,114,32,37,100,32,115,107,105,112,32,100,117,109,112,44,32,108,97,115,116,32,100,117,109,112,32,105,115,32,37,100,46,37,100,115,32,97,103,111,10,0
L_n51_core_control_string_fffffff007245204:
.byte 119,108,97,110,46,99,111,97,108,101,115,99,101,46,113,115,105,122,101,0
L_n51_core_control_string_fffffff007245218:
.byte 119,108,97,110,46,99,111,97,108,101,115,99,101,46,116,105,109,101,111,117,116,0
