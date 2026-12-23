/* Apple Inc. 16H88 virtual-interface event flow over proved iOS13 fields. */
/* Preserve original gated delivery, wire fallback and errno mapping. */
#include "NativeWiFiCoreLayout.h"
.section __TEXT,__text,regular,pure_instructions
.p2align 2

.globl _n51_wifi_family_virtual_debug13
_n51_wifi_family_virtual_debug13:
#if N51_WLAN_VIRTUAL_STAGED_DEBUG_METHOD
// The native VIF owns the staged output buffer and the formatter context.
ldr x8, [x0]
ldr x8, [x8, #N51_WLAN_VIRTUAL_STAGED_DEBUG_METHOD]
br x8
#else
// 16H88 virtual-interface debug command handling over the 17H35 request.
sub sp, sp, #0xa0
stp x22, x21, [sp, #0x70]
stp x20, x19, [sp, #0x80]
stp x29, x30, [sp, #0x90]
add x29, sp, #0x90
mov x20, x0
movi v0.16b, #0
stp q0, q0, [sp, #0x50]
stp q0, q0, [sp, #0x30]
stp q0, q0, [sp, #0x10]
ldr x9, [x1, #1472]
str x9, [sp, #8]
ldr x8, [x1, #1464]
str w8, [sp, #0x28]
ldrh w10, [x1, #4]
str w10, [sp, #0x3c]
ldr w10, [x1, #1480]
str w10, [sp, #0x30]
ldrh w10, [x1, #8]
strh w10, [sp, #0x68]
mov w0, #22
cbz x9, L_n51_wifi_virtual_debug_return
cbz x8, L_n51_wifi_virtual_debug_return
mov x19, x1
mov x21, x1
ldrb w8, [x21, #10]!
cbz w8, L_n51_wifi_virtual_debug_list
mov w1, #0x3d
mov x0, x21
bl _strchr
cbz x0, L_n51_wifi_virtual_debug_full_name
sub x2, x0, x21
adrp x1, L_n51_wifi_virtual_debug_name@PAGE
add x1, x1, L_n51_wifi_virtual_debug_name@PAGEOFF
mov x0, x21
bl _strncmp
cbz w0, L_n51_wifi_virtual_debug_print
L_n51_wifi_virtual_debug_full_name:
mov x0, x21
bl _strlen
mov x22, x0
adrp x0, L_n51_wifi_virtual_debug_name@PAGE
add x0, x0, L_n51_wifi_virtual_debug_name@PAGEOFF
bl _strlen
cmp x22, x0
b.ne L_n51_wifi_virtual_debug_backend
adrp x1, L_n51_wifi_virtual_debug_name@PAGE
add x1, x1, L_n51_wifi_virtual_debug_name@PAGEOFF
mov x0, x21
mov x2, x22
bl _strncmp
cbnz w0, L_n51_wifi_virtual_debug_backend
L_n51_wifi_virtual_debug_print:
mov x0, x20
bl _n51_wifi_family_native_vif_print_entitlements
b L_n51_wifi_virtual_debug_backend
L_n51_wifi_virtual_debug_list:
adrp x8, L_n51_wifi_virtual_debug_name@PAGE
add x8, x8, L_n51_wifi_virtual_debug_name@PAGEOFF
str x8, [sp]
adrp x1, L_n51_wifi_virtual_debug_format@PAGE
add x1, x1, L_n51_wifi_virtual_debug_format@PAGEOFF
add x0, sp, #8
bl _n51_wifi_family_native_debug_append
L_n51_wifi_virtual_debug_backend:
ldr x0, [x20, #176]
cbz x0, L_n51_wifi_virtual_debug_no_backend
ldr x8, [x0]
ldr x8, [x8, #480]
mov x1, x19
blr x8
b L_n51_wifi_virtual_debug_return
L_n51_wifi_virtual_debug_no_backend:
mov w0, #45
L_n51_wifi_virtual_debug_return:
ldp x29, x30, [sp, #0x90]
ldp x20, x19, [sp, #0x80]
ldp x22, x21, [sp, #0x70]
add sp, sp, #0xa0
ret

.section __TEXT,__cstring,cstring_literals
L_n51_wifi_virtual_debug_name:
.asciz "print_entitlement"
L_n51_wifi_virtual_debug_format:
.asciz "%s\n"
#endif

.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_family_code_fffffff007fcbf2c
_n51_wifi_family_code_fffffff007fcbf2c:
// 0xfffffff007fcbf2c: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_family_code_fffffff007fcbf30
_n51_wifi_family_code_fffffff007fcbf30:
// 0xfffffff007fcbf30: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_family_code_fffffff007fcbf34
_n51_wifi_family_code_fffffff007fcbf34:
// 0xfffffff007fcbf34: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_family_code_fffffff007fcbf38
_n51_wifi_family_code_fffffff007fcbf38:
// 0xfffffff007fcbf38: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_family_code_fffffff007fcbf3c
_n51_wifi_family_code_fffffff007fcbf3c:
// 0xfffffff007fcbf3c: mov x19, x2
mov x19, x2
.globl _n51_wifi_family_code_fffffff007fcbf40
_n51_wifi_family_code_fffffff007fcbf40:
// 0xfffffff007fcbf40: mov x20, x0
mov x20, x0
.globl _n51_wifi_family_code_fffffff007fcbf44
_n51_wifi_family_code_fffffff007fcbf44:
// 0xfffffff007fcbf44: ldr w21, [x1]
ldr w21, [x1]
.globl _n51_wifi_family_code_fffffff007fcbf48
_n51_wifi_family_code_fffffff007fcbf48:
// 0xfffffff007fcbf48: cbz x3, #0xfffffff007fcbf58
cbz x3, _n51_wifi_family_code_fffffff007fcbf58
.globl _n51_wifi_family_code_fffffff007fcbf4c
_n51_wifi_family_code_fffffff007fcbf4c:
// 0xfffffff007fcbf4c: ldr x22, [x3]
ldr x22, [x3]
.globl _n51_wifi_family_code_fffffff007fcbf50
_n51_wifi_family_code_fffffff007fcbf50:
// 0xfffffff007fcbf50: cbnz x20, #0xfffffff007fcbf60
cbnz x20, _n51_wifi_family_code_fffffff007fcbf60
.globl _n51_wifi_family_code_fffffff007fcbf54
_n51_wifi_family_code_fffffff007fcbf54:
// 0xfffffff007fcbf54: b #0xfffffff007fcbf98
b _n51_wifi_family_code_fffffff007fcbf98
.globl _n51_wifi_family_code_fffffff007fcbf58
_n51_wifi_family_code_fffffff007fcbf58:
// 0xfffffff007fcbf58: mov x22, #0
mov x22, #0
.globl _n51_wifi_family_code_fffffff007fcbf5c
_n51_wifi_family_code_fffffff007fcbf5c:
// 0xfffffff007fcbf5c: cbz x20, #0xfffffff007fcbf98
cbz x20, _n51_wifi_family_code_fffffff007fcbf98
.globl _n51_wifi_family_code_fffffff007fcbf60
_n51_wifi_family_code_fffffff007fcbf60:
// 0xfffffff007fcbf60: ldr x0, [x20, #0xa8]
ldr x0, [x20, #176]
.globl _n51_wifi_family_code_fffffff007fcbf64
_n51_wifi_family_code_fffffff007fcbf64:
// 0xfffffff007fcbf64: cbz x0, #0xfffffff007fcbf84
cbz x0, _n51_wifi_family_code_fffffff007fcbf84
.globl _n51_wifi_family_code_fffffff007fcbf68
_n51_wifi_family_code_fffffff007fcbf68:
// 0xfffffff007fcbf68: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_family_code_fffffff007fcbf6c
_n51_wifi_family_code_fffffff007fcbf6c:
// 0xfffffff007fcbf6c: ldr x8, [x8, #0x168]
ldr x8, [x8, #416]
.globl _n51_wifi_family_code_fffffff007fcbf70
_n51_wifi_family_code_fffffff007fcbf70:
// 0xfffffff007fcbf70: mov x1, x21
mov x1, x21
.globl _n51_wifi_family_code_fffffff007fcbf74
_n51_wifi_family_code_fffffff007fcbf74:
// 0xfffffff007fcbf74: mov x2, x19
mov x2, x19
.globl _n51_wifi_family_code_fffffff007fcbf78
_n51_wifi_family_code_fffffff007fcbf78:
// 0xfffffff007fcbf78: mov x3, x22
mov x3, x22
.globl _n51_wifi_family_code_fffffff007fcbf7c
_n51_wifi_family_code_fffffff007fcbf7c:
// 0xfffffff007fcbf7c: blr x8
blr x8
.globl _n51_wifi_family_code_fffffff007fcbf80
_n51_wifi_family_code_fffffff007fcbf80:
// 0xfffffff007fcbf80: cbz w0, #0xfffffff007fcbf98
cbz w0, _n51_wifi_family_code_fffffff007fcbf98
.globl _n51_wifi_family_code_fffffff007fcbf84
_n51_wifi_family_code_fffffff007fcbf84:
// 0xfffffff007fcbf84: mov x1, x21
mov x1, x21
.globl _n51_wifi_family_code_fffffff007fcbf88
_n51_wifi_family_code_fffffff007fcbf88:
// 0xfffffff007fcbf88: mov x0, x20
mov x0, x20
.globl _n51_wifi_family_code_fffffff007fcbf8c
_n51_wifi_family_code_fffffff007fcbf8c:
// 0xfffffff007fcbf8c: mov x2, x19
mov x2, x19
.globl _n51_wifi_family_code_fffffff007fcbf90
_n51_wifi_family_code_fffffff007fcbf90:
// 0xfffffff007fcbf90: mov x3, x22
mov x3, x22
.globl _n51_wifi_family_code_fffffff007fcbf94
_n51_wifi_family_code_fffffff007fcbf94:
// 0xfffffff007fcbf94: bl #0xfffffff007fcbfac
bl _n51_wifi_family_code_fffffff007fcbfac
.globl _n51_wifi_family_code_fffffff007fcbf98
_n51_wifi_family_code_fffffff007fcbf98:
// 0xfffffff007fcbf98: mov w0, #0
mov w0, #0
.globl _n51_wifi_family_code_fffffff007fcbf9c
_n51_wifi_family_code_fffffff007fcbf9c:
// 0xfffffff007fcbf9c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_family_code_fffffff007fcbfa0
_n51_wifi_family_code_fffffff007fcbfa0:
// 0xfffffff007fcbfa0: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_family_code_fffffff007fcbfa4
_n51_wifi_family_code_fffffff007fcbfa4:
// 0xfffffff007fcbfa4: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_family_code_fffffff007fcbfa8
_n51_wifi_family_code_fffffff007fcbfa8:
// 0xfffffff007fcbfa8: ret 
ret 
.globl _n51_wifi_family_code_fffffff007fcbfac
_n51_wifi_family_code_fffffff007fcbfac:
// 0xfffffff007fcbfac: sub sp, sp, #0x170
sub sp, sp, #0x170
.globl _n51_wifi_family_code_fffffff007fcbfb0
_n51_wifi_family_code_fffffff007fcbfb0:
// 0xfffffff007fcbfb0: stp x24, x23, [sp, #0x130]
stp x24, x23, [sp, #0x130]
.globl _n51_wifi_family_code_fffffff007fcbfb4
_n51_wifi_family_code_fffffff007fcbfb4:
// 0xfffffff007fcbfb4: stp x22, x21, [sp, #0x140]
stp x22, x21, [sp, #0x140]
.globl _n51_wifi_family_code_fffffff007fcbfb8
_n51_wifi_family_code_fffffff007fcbfb8:
// 0xfffffff007fcbfb8: stp x20, x19, [sp, #0x150]
stp x20, x19, [sp, #0x150]
.globl _n51_wifi_family_code_fffffff007fcbfbc
_n51_wifi_family_code_fffffff007fcbfbc:
// 0xfffffff007fcbfbc: stp x29, x30, [sp, #0x160]
stp x29, x30, [sp, #0x160]
.globl _n51_wifi_family_code_fffffff007fcbfc0
_n51_wifi_family_code_fffffff007fcbfc0:
// 0xfffffff007fcbfc0: add x29, sp, #0x160
add x29, sp, #0x160
.globl _n51_wifi_family_code_fffffff007fcbfc4
_n51_wifi_family_code_fffffff007fcbfc4:
// 0xfffffff007fcbfc4: mov x21, x3
mov x21, x3
.globl _n51_wifi_family_code_fffffff007fcbfc8
_n51_wifi_family_code_fffffff007fcbfc8:
// 0xfffffff007fcbfc8: mov x22, x1
mov x22, x1
.globl _n51_wifi_family_code_fffffff007fcbfcc
_n51_wifi_family_code_fffffff007fcbfcc:
// 0xfffffff007fcbfcc: mov x20, x0
mov x20, x0
.globl _n51_wifi_family_code_fffffff007fcbfd0
_n51_wifi_family_code_fffffff007fcbfd0:
// 0xfffffff007fcbfd0: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_family_code_fffffff007fcbfd4
_n51_wifi_family_code_fffffff007fcbfd4:
// 0xfffffff007fcbfd4: nop 
nop 
.globl _n51_wifi_family_code_fffffff007fcbfd8
_n51_wifi_family_code_fffffff007fcbfd8:
// 0xfffffff007fcbfd8: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_family_code_fffffff007fcbfdc
_n51_wifi_family_code_fffffff007fcbfdc:
// 0xfffffff007fcbfdc: stur x8, [x29, #-0x38]
stur x8, [x29, #-0x38]
.globl _n51_wifi_family_code_fffffff007fcbfe0
_n51_wifi_family_code_fffffff007fcbfe0:
// 0xfffffff007fcbfe0: add x0, x0, #0xd0
add x0, x0, #216
.globl _n51_wifi_family_code_fffffff007fcbfe4
_n51_wifi_family_code_fffffff007fcbfe4:
// 0xfffffff007fcbfe4: ldr x4, [x20, #0xc0]
ldr x4, [x20, #200]
.globl _n51_wifi_family_code_fffffff007fcbfe8
_n51_wifi_family_code_fffffff007fcbfe8:
// 0xfffffff007fcbfe8: bl #0xfffffff007fc2c98
bl _n51_wifi_family_native_post_wire
.globl _n51_wifi_family_code_fffffff007fcbfec
_n51_wifi_family_code_fffffff007fcbfec:
// 0xfffffff007fcbfec: mov x23, x0
mov x23, x0
.globl _n51_wifi_family_code_fffffff007fcbff0
_n51_wifi_family_code_fffffff007fcbff0:
// 0xfffffff007fcbff0: cbz w0, #0xfffffff007fcc0d0
cbz w0, _n51_wifi_family_code_fffffff007fcc0d0
.globl _n51_wifi_family_code_fffffff007fcbff4
_n51_wifi_family_code_fffffff007fcbff4:
// 0xfffffff007fcbff4: mov w8, #0x2bc
mov w8, #0x2bc
.globl _n51_wifi_family_code_fffffff007fcbff8
_n51_wifi_family_code_fffffff007fcbff8:
// 0xfffffff007fcbff8: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_family_code_fffffff007fcbffc
_n51_wifi_family_code_fffffff007fcbffc:
// 0xfffffff007fcbffc: cmp w23, #0x28
cmp w23, #0x28
.globl _n51_wifi_family_code_fffffff007fcc000
_n51_wifi_family_code_fffffff007fcc000:
// 0xfffffff007fcc000: add w9, w8, #0x25
add w9, w8, #0x25
.globl _n51_wifi_family_code_fffffff007fcc004
_n51_wifi_family_code_fffffff007fcc004:
// 0xfffffff007fcc004: csel w9, w8, w9, ne
csel w9, w8, w9, ne
.globl _n51_wifi_family_code_fffffff007fcc008
_n51_wifi_family_code_fffffff007fcc008:
// 0xfffffff007fcc008: cmp w23, #0xc
cmp w23, #0xc
.globl _n51_wifi_family_code_fffffff007fcc00c
_n51_wifi_family_code_fffffff007fcc00c:
// 0xfffffff007fcc00c: csinc w19, w9, w8, ne
csinc w19, w9, w8, ne
.globl _n51_wifi_family_code_fffffff007fcc010
_n51_wifi_family_code_fffffff007fcc010:
// 0xfffffff007fcc010: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_family_code_fffffff007fcc014
_n51_wifi_family_code_fffffff007fcc014:
// 0xfffffff007fcc014: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_family_code_fffffff007fcc018
_n51_wifi_family_code_fffffff007fcc018:
// 0xfffffff007fcc018: mov x1, x19
mov x1, x19
.globl _n51_wifi_family_code_fffffff007fcc01c
_n51_wifi_family_code_fffffff007fcc01c:
// 0xfffffff007fcc01c: mov x0, x20
mov x0, x20
.globl _n51_wifi_family_code_fffffff007fcc020
_n51_wifi_family_code_fffffff007fcc020:
// 0xfffffff007fcc020: blr x8
blr x8
.globl _n51_wifi_family_code_fffffff007fcc024
_n51_wifi_family_code_fffffff007fcc024:
// 0xfffffff007fcc024: stp x23, x0, [sp, #0x10]
stp x23, x0, [sp, #0x10]
.globl _n51_wifi_family_code_fffffff007fcc028
_n51_wifi_family_code_fffffff007fcc028:
// 0xfffffff007fcc028: stp x22, x21, [sp]
stp x22, x21, [sp]
.globl _n51_wifi_family_code_fffffff007fcc02c
_n51_wifi_family_code_fffffff007fcc02c:
// 0xfffffff007fcc02c: adrp x2, #0xfffffff007232000
nop
.globl _n51_wifi_family_code_fffffff007fcc030
_n51_wifi_family_code_fffffff007fcc030:
// 0xfffffff007fcc030: add x2, x2, #0x5a5
adrp x2, L_n51_family_event_string_fffffff0072325a5@PAGE
add x2, x2, L_n51_family_event_string_fffffff0072325a5@PAGEOFF
.globl _n51_wifi_family_code_fffffff007fcc034
_n51_wifi_family_code_fffffff007fcc034:
// 0xfffffff007fcc034: add x0, sp, #0x28
add x0, sp, #0x28
.globl _n51_wifi_family_code_fffffff007fcc038
_n51_wifi_family_code_fffffff007fcc038:
// 0xfffffff007fcc038: mov w1, #0x100
mov w1, #0x100
.globl _n51_wifi_family_code_fffffff007fcc03c
_n51_wifi_family_code_fffffff007fcc03c:
// 0xfffffff007fcc03c: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_family_code_fffffff007fcc040
_n51_wifi_family_code_fffffff007fcc040:
// 0xfffffff007fcc040: ldr x0, [x20, #0xc0]
ldr x0, [x20, #200]
.globl _n51_wifi_family_code_fffffff007fcc044
_n51_wifi_family_code_fffffff007fcc044:
// 0xfffffff007fcc044: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_family_code_fffffff007fcc048
_n51_wifi_family_code_fffffff007fcc048:
// 0xfffffff007fcc048: ldr x8, [x8, #0x8b0]
ldr x8, [x8, #2256]
.globl _n51_wifi_family_code_fffffff007fcc04c
_n51_wifi_family_code_fffffff007fcc04c:
// 0xfffffff007fcc04c: mov w1, #0x2805
mov w1, #0x2805
.globl _n51_wifi_family_code_fffffff007fcc050
_n51_wifi_family_code_fffffff007fcc050:
// 0xfffffff007fcc050: movk w1, #0xe082, lsl #16
movk w1, #0xe082, lsl #16
.globl _n51_wifi_family_code_fffffff007fcc054
_n51_wifi_family_code_fffffff007fcc054:
// 0xfffffff007fcc054: add x2, sp, #0x28
add x2, sp, #0x28
.globl _n51_wifi_family_code_fffffff007fcc058
_n51_wifi_family_code_fffffff007fcc058:
// 0xfffffff007fcc058: mov w3, #0
mov w3, #0
.globl _n51_wifi_family_code_fffffff007fcc05c
_n51_wifi_family_code_fffffff007fcc05c:
// 0xfffffff007fcc05c: blr x8
blr x8
.globl _n51_wifi_family_code_fffffff007fcc060
_n51_wifi_family_code_fffffff007fcc060:
// 0xfffffff007fcc060: ldr w8, [x20, #0xf8]
ldr w8, [x20, #256]
.globl _n51_wifi_family_code_fffffff007fcc064
_n51_wifi_family_code_fffffff007fcc064:
// 0xfffffff007fcc064: cbnz w8, #0xfffffff007fcc0a0
cbnz w8, _n51_wifi_family_code_fffffff007fcc0a0
.globl _n51_wifi_family_code_fffffff007fcc068
_n51_wifi_family_code_fffffff007fcc068:
// 0xfffffff007fcc068: str wzr, [sp, #0x24]
str wzr, [sp, #0x24]
.globl _n51_wifi_family_code_fffffff007fcc06c
_n51_wifi_family_code_fffffff007fcc06c:
// 0xfffffff007fcc06c: adrp x0, #0xfffffff007232000
nop
.globl _n51_wifi_family_code_fffffff007fcc070
_n51_wifi_family_code_fffffff007fcc070:
// 0xfffffff007fcc070: add x0, x0, #0x5e1
adrp x0, L_n51_family_event_string_fffffff0072325e1@PAGE
add x0, x0, L_n51_family_event_string_fffffff0072325e1@PAGEOFF
.globl _n51_wifi_family_code_fffffff007fcc074
_n51_wifi_family_code_fffffff007fcc074:
// 0xfffffff007fcc074: mov w2, #4
mov w2, #4
.globl _n51_wifi_family_code_fffffff007fcc078
_n51_wifi_family_code_fffffff007fcc078:
// 0xfffffff007fcc078: add x1, sp, #0x24
add x1, sp, #0x24
.globl _n51_wifi_family_code_fffffff007fcc07c
_n51_wifi_family_code_fffffff007fcc07c:
// 0xfffffff007fcc07c: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_family_code_fffffff007fcc080
_n51_wifi_family_code_fffffff007fcc080:
// 0xfffffff007fcc080: cbz w0, #0xfffffff007fcc098
cbz w0, _n51_wifi_family_code_fffffff007fcc098
.globl _n51_wifi_family_code_fffffff007fcc084
_n51_wifi_family_code_fffffff007fcc084:
// 0xfffffff007fcc084: ldr w8, [sp, #0x24]
ldr w8, [sp, #0x24]
.globl _n51_wifi_family_code_fffffff007fcc088
_n51_wifi_family_code_fffffff007fcc088:
// 0xfffffff007fcc088: cbz w8, #0xfffffff007fcc098
cbz w8, _n51_wifi_family_code_fffffff007fcc098
.globl _n51_wifi_family_code_fffffff007fcc08c
_n51_wifi_family_code_fffffff007fcc08c:
// 0xfffffff007fcc08c: adrp x0, #0xfffffff00722d000
nop
.globl _n51_wifi_family_code_fffffff007fcc090
_n51_wifi_family_code_fffffff007fcc090:
// 0xfffffff007fcc090: add x0, x0, #0x3fe
adrp x0, L_n51_family_event_string_fffffff00722d3fe@PAGE
add x0, x0, L_n51_family_event_string_fffffff00722d3fe@PAGEOFF
.globl _n51_wifi_family_code_fffffff007fcc094
_n51_wifi_family_code_fffffff007fcc094:
// 0xfffffff007fcc094: bl #0xfffffff0075e30e8
bl _panic
.globl _n51_wifi_family_code_fffffff007fcc098
_n51_wifi_family_code_fffffff007fcc098:
// 0xfffffff007fcc098: mov w8, #1
mov w8, #1
.globl _n51_wifi_family_code_fffffff007fcc09c
_n51_wifi_family_code_fffffff007fcc09c:
// 0xfffffff007fcc09c: str w8, [x20, #0xf8]
str w8, [x20, #256]
.globl _n51_wifi_family_code_fffffff007fcc0a0
_n51_wifi_family_code_fffffff007fcc0a0:
// 0xfffffff007fcc0a0: ldr x20, [x20, #0xc0]
ldr x20, [x20, #200]
.globl _n51_wifi_family_code_fffffff007fcc0a4
_n51_wifi_family_code_fffffff007fcc0a4:
// 0xfffffff007fcc0a4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_family_code_fffffff007fcc0a8
_n51_wifi_family_code_fffffff007fcc0a8:
// 0xfffffff007fcc0a8: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_family_code_fffffff007fcc0ac
_n51_wifi_family_code_fffffff007fcc0ac:
// 0xfffffff007fcc0ac: mov x1, x19
mov x1, x19
.globl _n51_wifi_family_code_fffffff007fcc0b0
_n51_wifi_family_code_fffffff007fcc0b0:
// 0xfffffff007fcc0b0: mov x0, x20
mov x0, x20
.globl _n51_wifi_family_code_fffffff007fcc0b4
_n51_wifi_family_code_fffffff007fcc0b4:
// 0xfffffff007fcc0b4: blr x8
blr x8
.globl _n51_wifi_family_code_fffffff007fcc0b8
_n51_wifi_family_code_fffffff007fcc0b8:
// 0xfffffff007fcc0b8: str x0, [sp]
str x0, [sp]
.globl _n51_wifi_family_code_fffffff007fcc0bc
_n51_wifi_family_code_fffffff007fcc0bc:
// 0xfffffff007fcc0bc: adrp x1, #0xfffffff00722d000
nop
.globl _n51_wifi_family_code_fffffff007fcc0c0
_n51_wifi_family_code_fffffff007fcc0c0:
// 0xfffffff007fcc0c0: add x1, x1, #0x495
adrp x1, L_n51_family_event_string_fffffff00722d495@PAGE
add x1, x1, L_n51_family_event_string_fffffff00722d495@PAGEOFF
.globl _n51_wifi_family_code_fffffff007fcc0c4
_n51_wifi_family_code_fffffff007fcc0c4:
// 0xfffffff007fcc0c4: mov x0, x20
mov x0, x20
.globl _n51_wifi_family_code_fffffff007fcc0c8
_n51_wifi_family_code_fffffff007fcc0c8:
// 0xfffffff007fcc0c8: bl #0xfffffff007fb7fa0
bl _n51_wifi_family_native_controller_log
.globl _n51_wifi_family_code_fffffff007fcc0cc
_n51_wifi_family_code_fffffff007fcc0cc:
// 0xfffffff007fcc0cc: b #0xfffffff007fcc0d4
b _n51_wifi_family_code_fffffff007fcc0d4
.globl _n51_wifi_family_code_fffffff007fcc0d0
_n51_wifi_family_code_fffffff007fcc0d0:
// 0xfffffff007fcc0d0: mov x19, x23
mov x19, x23
.globl _n51_wifi_family_code_fffffff007fcc0d4
_n51_wifi_family_code_fffffff007fcc0d4:
// 0xfffffff007fcc0d4: ldur x8, [x29, #-0x38]
ldur x8, [x29, #-0x38]
.globl _n51_wifi_family_code_fffffff007fcc0d8
_n51_wifi_family_code_fffffff007fcc0d8:
// 0xfffffff007fcc0d8: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_family_code_fffffff007fcc0dc
_n51_wifi_family_code_fffffff007fcc0dc:
// 0xfffffff007fcc0dc: nop 
nop 
.globl _n51_wifi_family_code_fffffff007fcc0e0
_n51_wifi_family_code_fffffff007fcc0e0:
// 0xfffffff007fcc0e0: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_family_code_fffffff007fcc0e4
_n51_wifi_family_code_fffffff007fcc0e4:
// 0xfffffff007fcc0e4: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_family_code_fffffff007fcc0e8
_n51_wifi_family_code_fffffff007fcc0e8:
// 0xfffffff007fcc0e8: b.ne #0xfffffff007fcc108
b.ne _n51_wifi_family_code_fffffff007fcc108
.globl _n51_wifi_family_code_fffffff007fcc0ec
_n51_wifi_family_code_fffffff007fcc0ec:
// 0xfffffff007fcc0ec: mov x0, x19
mov x0, x19
.globl _n51_wifi_family_code_fffffff007fcc0f0
_n51_wifi_family_code_fffffff007fcc0f0:
// 0xfffffff007fcc0f0: ldp x29, x30, [sp, #0x160]
ldp x29, x30, [sp, #0x160]
.globl _n51_wifi_family_code_fffffff007fcc0f4
_n51_wifi_family_code_fffffff007fcc0f4:
// 0xfffffff007fcc0f4: ldp x20, x19, [sp, #0x150]
ldp x20, x19, [sp, #0x150]
.globl _n51_wifi_family_code_fffffff007fcc0f8
_n51_wifi_family_code_fffffff007fcc0f8:
// 0xfffffff007fcc0f8: ldp x22, x21, [sp, #0x140]
ldp x22, x21, [sp, #0x140]
.globl _n51_wifi_family_code_fffffff007fcc0fc
_n51_wifi_family_code_fffffff007fcc0fc:
// 0xfffffff007fcc0fc: ldp x24, x23, [sp, #0x130]
ldp x24, x23, [sp, #0x130]
.globl _n51_wifi_family_code_fffffff007fcc100
_n51_wifi_family_code_fffffff007fcc100:
// 0xfffffff007fcc100: add sp, sp, #0x170
add sp, sp, #0x170
.globl _n51_wifi_family_code_fffffff007fcc104
_n51_wifi_family_code_fffffff007fcc104:
// 0xfffffff007fcc104: ret 
ret 
.globl _n51_wifi_family_code_fffffff007fcc108
_n51_wifi_family_code_fffffff007fcc108:
// 0xfffffff007fcc108: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_family_code_fffffff007fcc10c
_n51_wifi_family_code_fffffff007fcc10c:
// 0xfffffff007fcc10c: udf #0
udf #0
.globl _n51_wifi_family_code_fffffff007fcc4e0
_n51_wifi_family_code_fffffff007fcc4e0:
// 0xfffffff007fcc4e0: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_family_code_fffffff007fcc4e4
_n51_wifi_family_code_fffffff007fcc4e4:
// 0xfffffff007fcc4e4: stp x22, x21, [sp, #0x30]
stp x22, x21, [sp, #0x30]
.globl _n51_wifi_family_code_fffffff007fcc4e8
_n51_wifi_family_code_fffffff007fcc4e8:
// 0xfffffff007fcc4e8: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_family_code_fffffff007fcc4ec
_n51_wifi_family_code_fffffff007fcc4ec:
// 0xfffffff007fcc4ec: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_family_code_fffffff007fcc4f0
_n51_wifi_family_code_fffffff007fcc4f0:
// 0xfffffff007fcc4f0: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_family_code_fffffff007fcc4f4
_n51_wifi_family_code_fffffff007fcc4f4:
// 0xfffffff007fcc4f4: mov x21, x3
mov x21, x3
.globl _n51_wifi_family_code_fffffff007fcc4f8
_n51_wifi_family_code_fffffff007fcc4f8:
// 0xfffffff007fcc4f8: mov x19, x2
mov x19, x2
.globl _n51_wifi_family_code_fffffff007fcc4fc
_n51_wifi_family_code_fffffff007fcc4fc:
// 0xfffffff007fcc4fc: mov x22, x1
mov x22, x1
.globl _n51_wifi_family_code_fffffff007fcc500
_n51_wifi_family_code_fffffff007fcc500:
// 0xfffffff007fcc500: mov x20, x0
mov x20, x0
.globl _n51_wifi_family_code_fffffff007fcc504
_n51_wifi_family_code_fffffff007fcc504:
// 0xfffffff007fcc504: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_family_code_fffffff007fcc508
_n51_wifi_family_code_fffffff007fcc508:
// 0xfffffff007fcc508: nop 
nop 
.globl _n51_wifi_family_code_fffffff007fcc50c
_n51_wifi_family_code_fffffff007fcc50c:
// 0xfffffff007fcc50c: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_family_code_fffffff007fcc510
_n51_wifi_family_code_fffffff007fcc510:
// 0xfffffff007fcc510: str x8, [sp, #0x28]
str x8, [sp, #0x28]
.globl _n51_wifi_family_code_fffffff007fcc514
_n51_wifi_family_code_fffffff007fcc514:
// 0xfffffff007fcc514: ldr x8, [x0, #0xc0]
ldr x8, [x0, #200]
.globl _n51_wifi_family_code_fffffff007fcc518
_n51_wifi_family_code_fffffff007fcc518:
// 0xfffffff007fcc518: ldr x8, [x8, #0x190]
ldr x8, [x8, #408]
.globl _n51_wifi_family_code_fffffff007fcc51c
_n51_wifi_family_code_fffffff007fcc51c:
// 0xfffffff007fcc51c: cbz x8, #0xfffffff007fcc574
cbz x8, _n51_wifi_family_code_fffffff007fcc574
.globl _n51_wifi_family_code_fffffff007fcc520
_n51_wifi_family_code_fffffff007fcc520:
// 0xfffffff007fcc520: cbz x21, #0xfffffff007fcc574
cbz x21, _n51_wifi_family_code_fffffff007fcc574
.globl _n51_wifi_family_code_fffffff007fcc524
_n51_wifi_family_code_fffffff007fcc524:
// 0xfffffff007fcc524: cbz x19, #0xfffffff007fcc574
cbz x19, _n51_wifi_family_code_fffffff007fcc574
.globl _n51_wifi_family_code_fffffff007fcc528
_n51_wifi_family_code_fffffff007fcc528:
// 0xfffffff007fcc528: ldr x8, [x8, #0x138]
ldr x8, [x8, #0x138]
.globl _n51_wifi_family_code_fffffff007fcc52c
_n51_wifi_family_code_fffffff007fcc52c:
// 0xfffffff007fcc52c: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_family_code_fffffff007fcc530
_n51_wifi_family_code_fffffff007fcc530:
// 0xfffffff007fcc530: tbz w8, #2, #0xfffffff007fcc574
tbz w8, #2, _n51_wifi_family_code_fffffff007fcc574
.globl _n51_wifi_family_code_fffffff007fcc534
_n51_wifi_family_code_fffffff007fcc534:
// 0xfffffff007fcc534: stp xzr, xzr, [sp, #0x10]
stp xzr, xzr, [sp, #0x10]
.globl _n51_wifi_family_code_fffffff007fcc538
_n51_wifi_family_code_fffffff007fcc538:
// 0xfffffff007fcc538: add x1, x20, #0xd0
add x1, x20, #216
.globl _n51_wifi_family_code_fffffff007fcc53c
_n51_wifi_family_code_fffffff007fcc53c:
// 0xfffffff007fcc53c: str w22, [sp, #0x20]
str w22, [sp, #0x20]
.globl _n51_wifi_family_code_fffffff007fcc540
_n51_wifi_family_code_fffffff007fcc540:
// 0xfffffff007fcc540: add x0, sp, #0x10
add x0, sp, #0x10
.globl _n51_wifi_family_code_fffffff007fcc544
_n51_wifi_family_code_fffffff007fcc544:
// 0xfffffff007fcc544: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_family_code_fffffff007fcc548
_n51_wifi_family_code_fffffff007fcc548:
// 0xfffffff007fcc548: mov w3, #0x10
mov w3, #0x10
.globl _n51_wifi_family_code_fffffff007fcc54c
_n51_wifi_family_code_fffffff007fcc54c:
// 0xfffffff007fcc54c: bl #0xfffffff00771c6d4
bl ___strlcpy_chk
.globl _n51_wifi_family_code_fffffff007fcc550
_n51_wifi_family_code_fffffff007fcc550:
// 0xfffffff007fcc550: ldr x8, [x20, #0xc0]
ldr x8, [x20, #200]
.globl _n51_wifi_family_code_fffffff007fcc554
_n51_wifi_family_code_fffffff007fcc554:
// 0xfffffff007fcc554: ldr x0, [x8, #0x190]
ldr x0, [x8, #408]
.globl _n51_wifi_family_code_fffffff007fcc558
_n51_wifi_family_code_fffffff007fcc558:
// 0xfffffff007fcc558: add x5, sp, #0x10
add x5, sp, #0x10
.globl _n51_wifi_family_code_fffffff007fcc55c
_n51_wifi_family_code_fffffff007fcc55c:
// 0xfffffff007fcc55c: mov w6, #0x14
mov w6, #0x14
.globl _n51_wifi_family_code_fffffff007fcc560
_n51_wifi_family_code_fffffff007fcc560:
// 0xfffffff007fcc560: mov x1, x19
mov x1, x19
.globl _n51_wifi_family_code_fffffff007fcc564
_n51_wifi_family_code_fffffff007fcc564:
// 0xfffffff007fcc564: mov x2, #0
mov x2, #0
.globl _n51_wifi_family_code_fffffff007fcc568
_n51_wifi_family_code_fffffff007fcc568:
// 0xfffffff007fcc568: mov x3, x21
mov x3, x21
.globl _n51_wifi_family_code_fffffff007fcc56c
_n51_wifi_family_code_fffffff007fcc56c:
// 0xfffffff007fcc56c: mov x4, x21
mov x4, x21
.globl _n51_wifi_family_code_fffffff007fcc570
_n51_wifi_family_code_fffffff007fcc570:
// 0xfffffff007fcc570: bl #0xfffffff007f6a0f4
bl _n51_wifi_family_native_log_blob
.globl _n51_wifi_family_code_fffffff007fcc574
_n51_wifi_family_code_fffffff007fcc574:
// 0xfffffff007fcc574: cmp w22, #0x55
cmp w22, #0x55
.globl _n51_wifi_family_code_fffffff007fcc578
_n51_wifi_family_code_fffffff007fcc578:
// 0xfffffff007fcc578: b.eq #0xfffffff007fcc5a4
b.eq _n51_wifi_family_code_fffffff007fcc5a4
.globl _n51_wifi_family_code_fffffff007fcc57c
_n51_wifi_family_code_fffffff007fcc57c:
#if N51_WLAN_RANGING_NOTIFICATION_BYTES
b _n51_wifi_family_code_fffffff007fcc5c0
#else
// 0xfffffff007fcc57c: cmp w22, #0x54
cmp w22, #0x54
.globl _n51_wifi_family_code_fffffff007fcc580
_n51_wifi_family_code_fffffff007fcc580:
// 0xfffffff007fcc580: b.ne #0xfffffff007fcc5c0
b.ne _n51_wifi_family_code_fffffff007fcc5c0
.globl _n51_wifi_family_code_fffffff007fcc584
_n51_wifi_family_code_fffffff007fcc584:
// 0xfffffff007fcc584: cbz x19, #0xfffffff007fcc5c0
cbz x19, _n51_wifi_family_code_fffffff007fcc5c0
.globl _n51_wifi_family_code_fffffff007fcc588
_n51_wifi_family_code_fffffff007fcc588:
// 0xfffffff007fcc588: cmp x21, #0x14
cmp x21, #0x14
.globl _n51_wifi_family_code_fffffff007fcc58c
_n51_wifi_family_code_fffffff007fcc58c:
// 0xfffffff007fcc58c: b.ne #0xfffffff007fcc5c0
b.ne _n51_wifi_family_code_fffffff007fcc5c0
.globl _n51_wifi_family_code_fffffff007fcc590
_n51_wifi_family_code_fffffff007fcc590:
// 0xfffffff007fcc590: ldr x8, [x20, #0xc0]
ldr x8, [x20, #200]
.globl _n51_wifi_family_code_fffffff007fcc594
_n51_wifi_family_code_fffffff007fcc594:
// 0xfffffff007fcc594: ldr x0, [x8, #0x398]
ldr x0, [x8, #952]
.globl _n51_wifi_family_code_fffffff007fcc598
_n51_wifi_family_code_fffffff007fcc598:
// 0xfffffff007fcc598: mov x1, x19
mov x1, x19
.globl _n51_wifi_family_code_fffffff007fcc59c
_n51_wifi_family_code_fffffff007fcc59c:
// 0xfffffff007fcc59c: bl #0xfffffff007fd2568
bl _n51_wifi_family_native_ranging_auth
.globl _n51_wifi_family_code_fffffff007fcc5a0
_n51_wifi_family_code_fffffff007fcc5a0:
// 0xfffffff007fcc5a0: b #0xfffffff007fcc5c0
b _n51_wifi_family_code_fffffff007fcc5c0
#endif
.globl _n51_wifi_family_code_fffffff007fcc5a4
_n51_wifi_family_code_fffffff007fcc5a4:
#if N51_WLAN_RANGING_RECORD_BYTES > 288
b _n51_wifi_family_code_fffffff007fcc5c0
#else
// 0xfffffff007fcc5a4: cbz x19, #0xfffffff007fcc5b0
cbz x19, _n51_wifi_family_code_fffffff007fcc5b0
.globl _n51_wifi_family_code_fffffff007fcc5a8
_n51_wifi_family_code_fffffff007fcc5a8:
// 0xfffffff007fcc5a8: cmp x21, #0x120
cmp x21, #0x120
.globl _n51_wifi_family_code_fffffff007fcc5ac
_n51_wifi_family_code_fffffff007fcc5ac:
// 0xfffffff007fcc5ac: b.ne #0xfffffff007fcc5c0
b.ne _n51_wifi_family_code_fffffff007fcc5c0
.globl _n51_wifi_family_code_fffffff007fcc5b0
_n51_wifi_family_code_fffffff007fcc5b0:
// 0xfffffff007fcc5b0: ldr x8, [x20, #0xc0]
ldr x8, [x20, #200]
.globl _n51_wifi_family_code_fffffff007fcc5b4
_n51_wifi_family_code_fffffff007fcc5b4:
// 0xfffffff007fcc5b4: ldr x0, [x8, #0x398]
ldr x0, [x8, #952]
.globl _n51_wifi_family_code_fffffff007fcc5b8
_n51_wifi_family_code_fffffff007fcc5b8:
// 0xfffffff007fcc5b8: mov x1, x19
mov x1, x19
.globl _n51_wifi_family_code_fffffff007fcc5bc
_n51_wifi_family_code_fffffff007fcc5bc:
// 0xfffffff007fcc5bc: bl #0xfffffff007fd1980
bl _n51_wifi_family_native_ranging_result
#endif
.globl _n51_wifi_family_code_fffffff007fcc5c0
_n51_wifi_family_code_fffffff007fcc5c0:
// 0xfffffff007fcc5c0: ldr x8, [x20, #0xa8]
ldr x8, [x20, #176]
.globl _n51_wifi_family_code_fffffff007fcc5c4
_n51_wifi_family_code_fffffff007fcc5c4:
// 0xfffffff007fcc5c4: cbz x8, #0xfffffff007fcc604
cbz x8, _n51_wifi_family_code_fffffff007fcc604
.globl _n51_wifi_family_code_fffffff007fcc5c8
_n51_wifi_family_code_fffffff007fcc5c8:
// 0xfffffff007fcc5c8: str w22, [sp, #0xc]
str w22, [sp, #0xc]
.globl _n51_wifi_family_code_fffffff007fcc5cc
_n51_wifi_family_code_fffffff007fcc5cc:
// 0xfffffff007fcc5cc: str x21, [sp, #0x10]
str x21, [sp, #0x10]
.globl _n51_wifi_family_code_fffffff007fcc5d0
_n51_wifi_family_code_fffffff007fcc5d0:
// 0xfffffff007fcc5d0: ldr x0, [x20, #0xc0]
ldr x0, [x20, #200]
.globl _n51_wifi_family_code_fffffff007fcc5d4
_n51_wifi_family_code_fffffff007fcc5d4:
// 0xfffffff007fcc5d4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_family_code_fffffff007fcc5d8
_n51_wifi_family_code_fffffff007fcc5d8:
// 0xfffffff007fcc5d8: ldr x8, [x8, #0x538]
ldr x8, [x8, #1344]
.globl _n51_wifi_family_code_fffffff007fcc5dc
_n51_wifi_family_code_fffffff007fcc5dc:
// 0xfffffff007fcc5dc: adr x2, #0xfffffff007fcbf2c
adrp x2, _n51_wifi_family_code_fffffff007fcbf2c@PAGE
add x2, x2, _n51_wifi_family_code_fffffff007fcbf2c@PAGEOFF
.globl _n51_wifi_family_code_fffffff007fcc5e0
_n51_wifi_family_code_fffffff007fcc5e0:
// 0xfffffff007fcc5e0: nop 
nop 
.globl _n51_wifi_family_code_fffffff007fcc5e4
_n51_wifi_family_code_fffffff007fcc5e4:
// 0xfffffff007fcc5e4: add x4, sp, #0xc
add x4, sp, #0xc
.globl _n51_wifi_family_code_fffffff007fcc5e8
_n51_wifi_family_code_fffffff007fcc5e8:
// 0xfffffff007fcc5e8: add x6, sp, #0x10
add x6, sp, #0x10
.globl _n51_wifi_family_code_fffffff007fcc5ec
_n51_wifi_family_code_fffffff007fcc5ec:
// 0xfffffff007fcc5ec: mov x1, x20
mov x1, x20
.globl _n51_wifi_family_code_fffffff007fcc5f0
_n51_wifi_family_code_fffffff007fcc5f0:
// 0xfffffff007fcc5f0: mov x3, x20
mov x3, x20
.globl _n51_wifi_family_code_fffffff007fcc5f4
_n51_wifi_family_code_fffffff007fcc5f4:
// 0xfffffff007fcc5f4: mov x5, x19
mov x5, x19
.globl _n51_wifi_family_code_fffffff007fcc5f8
_n51_wifi_family_code_fffffff007fcc5f8:
// 0xfffffff007fcc5f8: mov x7, #0
mov x7, #0
.globl _n51_wifi_family_code_fffffff007fcc5fc
_n51_wifi_family_code_fffffff007fcc5fc:
// 0xfffffff007fcc5fc: blr x8
blr x8
.globl _n51_wifi_family_code_fffffff007fcc600
_n51_wifi_family_code_fffffff007fcc600:
// 0xfffffff007fcc600: b #0xfffffff007fcc618
b _n51_wifi_family_code_fffffff007fcc618
.globl _n51_wifi_family_code_fffffff007fcc604
_n51_wifi_family_code_fffffff007fcc604:
// 0xfffffff007fcc604: mov x1, x22
mov x1, x22
.globl _n51_wifi_family_code_fffffff007fcc608
_n51_wifi_family_code_fffffff007fcc608:
// 0xfffffff007fcc608: mov x0, x20
mov x0, x20
.globl _n51_wifi_family_code_fffffff007fcc60c
_n51_wifi_family_code_fffffff007fcc60c:
// 0xfffffff007fcc60c: mov x2, x19
mov x2, x19
.globl _n51_wifi_family_code_fffffff007fcc610
_n51_wifi_family_code_fffffff007fcc610:
// 0xfffffff007fcc610: mov x3, x21
mov x3, x21
.globl _n51_wifi_family_code_fffffff007fcc614
_n51_wifi_family_code_fffffff007fcc614:
// 0xfffffff007fcc614: bl #0xfffffff007fcbfac
bl _n51_wifi_family_code_fffffff007fcbfac
.globl _n51_wifi_family_code_fffffff007fcc618
_n51_wifi_family_code_fffffff007fcc618:
// 0xfffffff007fcc618: ldr x8, [sp, #0x28]
ldr x8, [sp, #0x28]
.globl _n51_wifi_family_code_fffffff007fcc61c
_n51_wifi_family_code_fffffff007fcc61c:
// 0xfffffff007fcc61c: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_family_code_fffffff007fcc620
_n51_wifi_family_code_fffffff007fcc620:
// 0xfffffff007fcc620: nop 
nop 
.globl _n51_wifi_family_code_fffffff007fcc624
_n51_wifi_family_code_fffffff007fcc624:
// 0xfffffff007fcc624: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_family_code_fffffff007fcc628
_n51_wifi_family_code_fffffff007fcc628:
// 0xfffffff007fcc628: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_family_code_fffffff007fcc62c
_n51_wifi_family_code_fffffff007fcc62c:
// 0xfffffff007fcc62c: b.ne #0xfffffff007fcc644
b.ne _n51_wifi_family_code_fffffff007fcc644
.globl _n51_wifi_family_code_fffffff007fcc630
_n51_wifi_family_code_fffffff007fcc630:
// 0xfffffff007fcc630: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_family_code_fffffff007fcc634
_n51_wifi_family_code_fffffff007fcc634:
// 0xfffffff007fcc634: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_family_code_fffffff007fcc638
_n51_wifi_family_code_fffffff007fcc638:
// 0xfffffff007fcc638: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_family_code_fffffff007fcc63c
_n51_wifi_family_code_fffffff007fcc63c:
// 0xfffffff007fcc63c: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_family_code_fffffff007fcc640
_n51_wifi_family_code_fffffff007fcc640:
// 0xfffffff007fcc640: ret 
ret 
.globl _n51_wifi_family_code_fffffff007fcc644
_n51_wifi_family_code_fffffff007fcc644:
// 0xfffffff007fcc644: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
#if N51_WLAN_RANGING_RECORD_BYTES > 288
.globl _n51_wifi_family_post_virtual_legacy
.set _n51_wifi_family_post_virtual_legacy, _n51_wifi_family_code_fffffff007fcc4e0
#else
.globl _n51_wifi_family_post_virtual12
.set _n51_wifi_family_post_virtual12, _n51_wifi_family_code_fffffff007fcc4e0
#endif
.section __TEXT,__cstring,cstring_literals
L_n51_family_event_string_fffffff00722d3fe:
.byte 34,107,101,118,95,112,111,115,116,95,109,115,103,32,102,97,105,108,117,114,101,34,64,47,66,117,105,108,100,82,111,111,116,47,76,105,98,114,97,114,121,47,67,97,99,104,101,115,47,99,111,109,46,97,112,112,108,101,46,120,98,115,47,83,111,117,114,99,101,115,47,73,79,56,48,50,49,49,47,73,79,56,48,50,49,49,45,51,50,57,46,49,54,47,73,79,56,48,50,49,49,70,97,109,105,108,121,47,66,97,115,101,67,108,97,115,115,47,73,79,56,48,50,49,49,86,105,114,116,117,97,108,73,110,116,101,114,102,97,99,101,46,99,112,112,58,50,50,52,56,0
L_n51_family_event_string_fffffff00722d495:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,80,111,115,116,77,101,115,115,97,103,101,58,32,114,101,116,117,114,110,101,100,32,37,115,10,0
L_n51_family_event_string_fffffff0072325a5:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,80,111,115,116,77,101,115,115,97,103,101,32,109,115,103,32,37,100,32,108,101,110,32,37,100,32,114,101,116,117,114,110,101,100,32,37,100,32,45,32,37,115,10,0
L_n51_family_event_string_fffffff0072325e1:
.byte 119,108,97,110,46,112,97,110,105,99,46,112,111,115,116,109,101,115,115,97,103,101,0
