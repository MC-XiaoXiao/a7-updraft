/* Apple Inc. 432.70 N51 instructions, recovered from 16H88. */
/* Native layouts and imports come from the selected provider. */
#include "NativeAudioSymbols.h"
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_audio_code_fffffff008635490
_n51_audio_code_fffffff008635490:
b _n51_audio_import_fffffff007bd97b4
udf #0
.globl _n51_audio_code_fffffff008635498
_n51_audio_code_fffffff008635498:
b _n51_audio_import_fffffff007f0bcc0
.globl _n51_audio_code_fffffff00863549c
_n51_audio_code_fffffff00863549c:
stp x29, x30, [sp, #-0x10]!
mov x29, sp
bl _n51_audio_import_fffffff007f0bcc0
mov w1, #N51_AUDIO_CODEC_SIZE
ldp x29, x30, [sp], #0x10
b _n51_audio_import_fffffff007bdc7b0
.globl _n51_audio_code_fffffff0086354b4
_n51_audio_code_fffffff0086354b4:
nop
adrp x0, _n51_audio_data_fffffff00890e1d8@PAGE
add x0, x0, _n51_audio_data_fffffff00890e1d8@PAGEOFF
ret 
.globl _n51_audio_code_fffffff0086354c0
_n51_audio_code_fffffff0086354c0:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov w0, #N51_AUDIO_CODEC_SIZE
bl _n51_audio_import_fffffff007bdc8a0
mov x19, x0
nop
adrp x20, _n51_audio_data_fffffff00890e1d8@PAGE
add x20, x20, _n51_audio_data_fffffff00890e1d8@PAGEOFF
mov x1, x20
bl _n51_audio_import_fffffff007f0bc9c
nop
adrp x8, _n51_audio_data_fffffff00756ee70@PAGE
add x8, x8, _n51_audio_data_fffffff00756ee70@PAGEOFF
add x8, x8, #0x10
str x8, [x0]
mov x0, x20
bl _n51_audio_import_fffffff007bda200
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff008635510
_n51_audio_code_fffffff008635510:
nop
adrp x8, _n51_audio_data_fffffff00745e6a0@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff00745e6a0@GOTPAGEOFF]
adrp x8, _n51_audio_data_fffffff00745f108@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff00745f108@GOTPAGEOFF]
ldr x3, [x8]
nop
adrp x2, _n51_audio_data_fffffff007157d00@PAGE
add x2, x2, _n51_audio_data_fffffff007157d00@PAGEOFF
br x3
.globl _n51_audio_code_fffffff008635528
_n51_audio_code_fffffff008635528:
sub sp, sp, #0x90
stp x28, x27, [sp, #0x30]
stp x26, x25, [sp, #0x40]
stp x24, x23, [sp, #0x50]
stp x22, x21, [sp, #0x60]
stp x20, x19, [sp, #0x70]
stp x29, x30, [sp, #0x80]
add x29, sp, #0x80
mov x20, x1
mov x19, x0
nop
nop 
adrp x8, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x8, [x8]
str x8, [sp, #0x28]
adr x1, _n51_audio_code_fffffff008635980
nop 
mov x2, #0
bl _n51_audio_import_fffffff007bd8c2c
mov x1, x0
mov w3, #0
mov x0, x19
mov x2, x20
bl _n51_audio_import_fffffff007c6f1c8
str x0, [x19, #N51_AUDIO_CODEC_PRIVATE(144)]
cbz x0, L_n51_audio_code_fffffff008635944
ldr x8, [x19]
// 0xfffffff008635590: Codec virtual slot 110 -> 111
ldr x8, [x8, #888]
mov x0, x19
blr x8
ldr x1, [x19, #N51_AUDIO_CODEC_PRIVATE(144)]
ldr x8, [x0]
// 0xfffffff0086355a4: Generic virtual slot 19 -> 20
ldr x8, [x8, #160]
blr x8
ldr x8, [x20]
// 0xfffffff0086355b0: Generic virtual slot 34 -> 35
ldr x8, [x8, #280]
nop
adrp x1, _n51_audio_data_fffffff007362639@PAGE
add x1, x1, _n51_audio_data_fffffff007362639@PAGEOFF
mov x0, x20
blr x8
cmp x0, #0
cset w8, ne
strb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(20)]
ldr x8, [x20]
// 0xfffffff0086355d4: Generic virtual slot 34 -> 35
ldr x8, [x8, #280]
nop
adrp x1, _n51_audio_data_fffffff007362644@PAGE
add x1, x1, _n51_audio_data_fffffff007362644@PAGEOFF
mov x0, x20
blr x8
cmp x0, #0
cset w8, ne
strb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(21)]
ldr x8, [x20]
// 0xfffffff0086355f8: Generic virtual slot 34 -> 35
ldr x8, [x8, #280]
nop
adrp x1, _n51_audio_data_fffffff00736264e@PAGE
add x1, x1, _n51_audio_data_fffffff00736264e@PAGEOFF
mov x0, x20
blr x8
cmp x0, #0
cset w8, ne
strb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(19)]
ldr x8, [x20]
// 0xfffffff00863561c: Generic virtual slot 34 -> 35
ldr x8, [x8, #280]
nop
adrp x1, _n51_audio_data_fffffff00736265f@PAGE
add x1, x1, _n51_audio_data_fffffff00736265f@PAGEOFF
mov x0, x20
blr x8
cmp x0, #0
cset w8, ne
strb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(18)]
ldr x8, [x20]
// 0xfffffff008635640: Generic virtual slot 34 -> 35
ldr x8, [x8, #280]
nop
adrp x1, _n51_audio_data_fffffff007362668@PAGE
add x1, x1, _n51_audio_data_fffffff007362668@PAGEOFF
mov x0, x20
blr x8
cmp x0, #0
cset w8, ne
strb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(23)]
ldr x8, [x20]
// 0xfffffff008635664: Generic virtual slot 34 -> 35
ldr x8, [x8, #280]
nop
adrp x1, _n51_audio_data_fffffff007362676@PAGE
add x1, x1, _n51_audio_data_fffffff007362676@PAGEOFF
mov x0, x20
blr x8
cmp x0, #0
cset w8, ne
strb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(22)]
str xzr, [x19, #N51_AUDIO_CODEC_PRIVATE(160)]
nop
adrp x1, _n51_audio_data_fffffff007362682@PAGE
add x1, x1, _n51_audio_data_fffffff007362682@PAGEOFF
mov x0, x20
bl _n51_audio_import_fffffff007d3fab0
mov x25, #0
str x0, [x19, #N51_AUDIO_CODEC_PRIVATE(120)]
cmp x0, #0
cset w8, ne
strb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(112)]
nop
nop 
adrp x8, _n51_audio_import_fffffff0073e0928@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff0073e0928@GOTPAGEOFF]
ldr x21, [x8]
nop
adrp x26, _n51_audio_data_fffffff00756f9a0@PAGE
add x26, x26, _n51_audio_data_fffffff00756f9a0@PAGEOFF
add x27, x19, #N51_AUDIO_CODEC_PRIVATE(68)
nop
adrp x22, _n51_audio_data_fffffff0073626db@PAGE
add x22, x22, _n51_audio_data_fffffff0073626db@PAGEOFF
nop
adrp x23, _n51_audio_data_fffffff0073626e5@PAGE
add x23, x23, _n51_audio_data_fffffff0073626e5@PAGEOFF
L_n51_audio_code_fffffff0086356d4:
ldr x28, [x26, x25]
str x28, [sp]
add x0, sp, #8
mov w1, #0x20
mov x2, x22
bl _n51_audio_import_fffffff007aefec4
ldr x8, [x20]
// 0xfffffff0086356f0: Generic virtual slot 34 -> 35
ldr x8, [x8, #280]
add x1, sp, #8
mov x0, x20
blr x8
mov x1, x21
bl _n51_audio_import_fffffff007bd8c40
cbz x0, L_n51_audio_code_fffffff008635748
mov x24, x0
ldr x8, [x0]
// 0xfffffff008635714: Generic virtual slot 19 -> 20
ldr x8, [x8, #160]
blr x8
cmp w0, #4
b.ne L_n51_audio_code_fffffff00863573c
ldr x8, [x24]
// 0xfffffff008635728: Generic virtual slot 26 -> 27
ldr x8, [x8, #216]
mov x0, x24
blr x8
ldr w8, [x0]
b L_n51_audio_code_fffffff008635744
L_n51_audio_code_fffffff00863573c:
mov w8, #0x6963
movk w8, #0x696d, lsl #16
L_n51_audio_code_fffffff008635744:
stur w8, [x27, #-0x2c]
L_n51_audio_code_fffffff008635748:
str x28, [sp]
add x0, sp, #8
mov w1, #0x20
mov x2, x23
bl _n51_audio_import_fffffff007aefec4
ldr x8, [x20]
// 0xfffffff008635760: Generic virtual slot 34 -> 35
ldr x8, [x8, #280]
add x1, sp, #8
mov x0, x20
blr x8
mov x1, x21
bl _n51_audio_import_fffffff007bd8c40
cbz x0, L_n51_audio_code_fffffff0086357b8
mov x24, x0
ldr x8, [x0]
// 0xfffffff008635784: Generic virtual slot 19 -> 20
ldr x8, [x8, #160]
blr x8
cmp w0, #4
b.ne L_n51_audio_code_fffffff0086357b0
ldr x8, [x24]
// 0xfffffff008635798: Generic virtual slot 26 -> 27
ldr x8, [x8, #216]
mov x0, x24
blr x8
ldr w8, [x0]
str w8, [x27]
b L_n51_audio_code_fffffff0086357b8
L_n51_audio_code_fffffff0086357b0:
mov w8, #0xffff
strh w8, [x27]
L_n51_audio_code_fffffff0086357b8:
add x27, x27, #4
add x25, x25, #8
cmp x25, #0x58
b.ne L_n51_audio_code_fffffff0086356d4
nop
adrp x24, _n51_audio_data_fffffff00890e200@PAGE
add x24, x24, _n51_audio_data_fffffff00890e200@PAGEOFF
ldr x1, [x24]
mov x0, x19
bl _n51_audio_import_fffffff007f08c80
strb w0, [x19, #N51_AUDIO_CODEC_PRIVATE(136)]
nop
adrp x8, _n51_audio_data_fffffff00890e208@PAGE
add x8, x8, _n51_audio_data_fffffff00890e208@PAGEOFF
ldr x1, [x8]
mov x0, x19
bl _n51_audio_import_fffffff007f08c80
strb w0, [x19, #N51_AUDIO_CODEC_PRIVATE(137)]
ldrb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(112)]
cbz w8, L_n51_audio_code_fffffff0086358b0
mov w0, #0x4f0
bl _n51_audio_import_fffffff007bdc8a0
mov x22, x0
nop
adrp x23, _n51_audio_data_fffffff00890e950@PAGE
add x23, x23, _n51_audio_data_fffffff00890e950@PAGEOFF
mov x1, x23
bl _n51_audio_import_fffffff00863d8b8
nop
adrp x8, _n51_audio_data_fffffff007570338@PAGE
add x8, x8, _n51_audio_data_fffffff007570338@PAGEOFF
add x8, x8, #0x10
str x8, [x0]
mov x0, x23
bl _n51_audio_import_fffffff007bda200
str x22, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
ldrb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(136)]
cbz w8, L_n51_audio_code_fffffff008635854
adrp x24, _n51_audio_data_fffffff00890e200@PAGE
add x24, x24, _n51_audio_data_fffffff00890e200@PAGEOFF
ldr x1, [x24]
mov x0, x19
bl _n51_audio_import_fffffff007f088d4
mov x3, x0
ldr x22, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
cbnz x22, L_n51_audio_code_fffffff00863585c
b L_n51_audio_code_fffffff008635894
L_n51_audio_code_fffffff008635854:
mov x3, #0
cbz x22, L_n51_audio_code_fffffff008635894
L_n51_audio_code_fffffff00863585c:
ldr x4, [x19, #N51_AUDIO_CODEC_PRIVATE(120)]
ldr x8, [x22]
// 0xfffffff008635864: Bus virtual slot 317 -> 318
ldr x8, [x8, #2544]
mov w2, #0x400
mov x0, x22
mov x1, #0
blr x8
cbz w0, L_n51_audio_code_fffffff008635894
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
ldr x8, [x0]
// 0xfffffff008635884: Bus virtual slot 107 -> 108
ldr x8, [x8, #864]
mov x1, x19
blr x8
tbnz w0, #0, L_n51_audio_code_fffffff0086358b0
L_n51_audio_code_fffffff008635894:
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
cbz x0, L_n51_audio_code_fffffff0086358a8
ldr x8, [x0]
ldr x8, [x8, #0x28]
blr x8
L_n51_audio_code_fffffff0086358a8:
str xzr, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
strb wzr, [x19, #N51_AUDIO_CODEC_PRIVATE(112)]
L_n51_audio_code_fffffff0086358b0:
ldr x8, [x20]
// 0xfffffff0086358b4: Generic virtual slot 34 -> 35
ldr x8, [x8, #280]
nop
adrp x1, _n51_audio_data_fffffff0073626ed@PAGE
add x1, x1, _n51_audio_data_fffffff0073626ed@PAGEOFF
mov x0, x20
blr x8
mov x1, x21
bl _n51_audio_import_fffffff007bd8c40
cbz x0, L_n51_audio_code_fffffff00863593c
ldr x8, [x0]
// 0xfffffff0086358d8: Generic virtual slot 26 -> 27
ldr x8, [x8, #216]
blr x8
ldr w8, [x0]
str w8, [x19, #N51_AUDIO_CODEC_PRIVATE(0)]
cbz w8, L_n51_audio_code_fffffff008635940
adr x1, _n51_audio_code_fffffff0086359d4
nop 
mov x0, x19
mov x2, #0
bl _n51_audio_import_fffffff007bd8c2c
mov x1, x0
mov x0, x19
bl _n51_audio_import_fffffff007c760dc
str x0, [x19, #N51_AUDIO_CODEC_PRIVATE(8)]
cbz x0, L_n51_audio_code_fffffff008635944
ldr x8, [x19]
// 0xfffffff008635918: Codec virtual slot 110 -> 111
ldr x8, [x8, #888]
mov x0, x19
blr x8
ldr x1, [x19, #N51_AUDIO_CODEC_PRIVATE(8)]
ldr x8, [x0]
// 0xfffffff00863592c: Generic virtual slot 19 -> 20
ldr x8, [x8, #160]
blr x8
strb wzr, [x19, #N51_AUDIO_CODEC_PRIVATE(16)]
b L_n51_audio_code_fffffff008635940
L_n51_audio_code_fffffff00863593c:
str wzr, [x19, #N51_AUDIO_CODEC_PRIVATE(0)]
L_n51_audio_code_fffffff008635940:
mov w0, #1
L_n51_audio_code_fffffff008635944:
ldr x8, [sp, #0x28]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff00863597c
ldp x29, x30, [sp, #0x80]
ldp x20, x19, [sp, #0x70]
ldp x22, x21, [sp, #0x60]
ldp x24, x23, [sp, #0x50]
ldp x26, x25, [sp, #0x40]
ldp x28, x27, [sp, #0x30]
add sp, sp, #0x90
ret 
L_n51_audio_code_fffffff00863597c:
bl _n51_audio_import_fffffff0075a84d0
.globl _n51_audio_code_fffffff008635980
_n51_audio_code_fffffff008635980:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
ldr x8, [x1]
// 0xfffffff008635994: Generic virtual slot 23 -> 24
ldr x8, [x8, #192]
mov x0, x1
blr x8
cbz w0, L_n51_audio_code_fffffff0086359c8
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
bl _n51_audio_import_fffffff007f1ece0
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
cbz x0, L_n51_audio_code_fffffff0086359c8
ldr x8, [x0]
// 0xfffffff0086359b8: Bus virtual slot 306 -> 307
ldr x1, [x8, #2456]
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x1
L_n51_audio_code_fffffff0086359c8:
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff0086359d4
_n51_audio_code_fffffff0086359d4:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
strb wzr, [x0, #N51_AUDIO_CODEC_PRIVATE(16)]
bl _n51_audio_code_fffffff008635ef4
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(8)]
ldr x8, [x0]
// 0xfffffff0086359f4: Generic virtual slot 38 -> 39
ldr x1, [x8, #312]
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x1
.globl _n51_audio_code_fffffff008635a04
_n51_audio_code_fffffff008635a04:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
nop
nop 
adrp x8, _n51_audio_data_fffffff00745e958@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff00745e958@GOTPAGEOFF]
ldr x8, [x8]
blr x8
cbz w0, L_n51_audio_code_fffffff008635a64
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
cbz x0, L_n51_audio_code_fffffff008635a60
ldr x8, [x0]
// 0xfffffff008635a34: Bus virtual slot 85 -> 86
ldr x8, [x8, #688]
mov x1, x19
blr x8
tbnz w0, #0, L_n51_audio_code_fffffff008635a60
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
cbz x0, L_n51_audio_code_fffffff008635a58
ldr x8, [x0]
ldr x8, [x8, #0x28]
blr x8
L_n51_audio_code_fffffff008635a58:
str xzr, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
strb wzr, [x19, #N51_AUDIO_CODEC_PRIVATE(112)]
L_n51_audio_code_fffffff008635a60:
mov w0, #1
L_n51_audio_code_fffffff008635a64:
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff008635a70
_n51_audio_code_fffffff008635a70:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x19, x0
mov w0, #N51_AUDIO_MIKEY_SIZE
bl _n51_audio_import_fffffff007bdc8a0
mov x20, x0
nop
adrp x21, _n51_audio_data_fffffff00890e928@PAGE
add x21, x21, _n51_audio_data_fffffff00890e928@PAGEOFF
mov x1, x21
bl _n51_audio_import_fffffff007f1f794
nop
adrp x8, _n51_audio_data_fffffff00756f9f8@PAGE
add x8, x8, _n51_audio_data_fffffff00756f9f8@PAGEOFF
add x8, x8, #0x10
str x8, [x0]
mov x0, x21
bl _n51_audio_import_fffffff007bda200
str x20, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
cbz x20, L_n51_audio_code_fffffff008635b30
ldr x8, [x20]
// 0xfffffff008635ac4: Mikey virtual slot 20 -> 21
ldr x8, [x8, #168]
mov x0, x20
mov x1, #0
blr x8
cbz w0, L_n51_audio_code_fffffff008635b1c
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
ldr x8, [x0]
// 0xfffffff008635ae0: Mikey virtual slot 107 -> 108
ldr x8, [x8, #864]
mov x1, x19
blr x8
cbz w0, L_n51_audio_code_fffffff008635b1c
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
ldr x8, [x0]
// 0xfffffff008635af8: Mikey virtual slot 85 -> 86
ldr x8, [x8, #688]
mov x1, x19
blr x8
cbz w0, L_n51_audio_code_fffffff008635b1c
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
L_n51_audio_code_fffffff008635b1c:
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
ldr x8, [x0]
ldr x8, [x8, #0x28]
blr x8
str xzr, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
L_n51_audio_code_fffffff008635b30:
nop
nop 
adrp x8, _n51_audio_data_fffffff00745ec50@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff00745ec50@GOTPAGEOFF]
ldr x1, [x8]
mov x0, x19
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x1
.globl _n51_audio_code_fffffff008635b50
_n51_audio_code_fffffff008635b50:
sub sp, sp, #0x40
stp x22, x21, [sp, #0x10]
stp x20, x19, [sp, #0x20]
stp x29, x30, [sp, #0x30]
add x29, sp, #0x30
mov x19, x0
ldr x8, [x0]
// 0xfffffff008635b6c: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #7
blr x8
mov x20, x0
ldr x8, [x19]
// 0xfffffff008635b80: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w2, w0, #0x7f
mov w1, #7
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635b98: Codec virtual slot 335 -> 339
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_335]
mov w1, #1
mov w4, #1
add x2, sp, #0xd
mov w3, #3
mov x0, x19
blr x8
mov x21, x0
ldr x8, [x19]
// 0xfffffff008635bbc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #7
mov x2, x20
mov x0, x19
blr x8
mov w0, #0
cbnz w21, L_n51_audio_code_fffffff008635c08
ldrb w8, [sp, #0xd]
cmp w8, #0x42
b.ne L_n51_audio_code_fffffff008635c08
ldrb w8, [sp, #0xe]
cmp w8, #0xa6
b.ne L_n51_audio_code_fffffff008635c04
ldrb w8, [sp, #0xf]
and w8, w8, #0xf0
cmp w8, #0x70
cset w0, eq
b L_n51_audio_code_fffffff008635c08
L_n51_audio_code_fffffff008635c04:
mov w0, #0
L_n51_audio_code_fffffff008635c08:
ldp x29, x30, [sp, #0x30]
ldp x20, x19, [sp, #0x20]
ldp x22, x21, [sp, #0x10]
add sp, sp, #0x40
ret 
.globl _n51_audio_code_fffffff008635c1c
_n51_audio_code_fffffff008635c1c:
sub sp, sp, #0x30
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x20, x1
mov x19, x0
ldr x8, [x0]
// 0xfffffff008635c38: Codec virtual slot 255 -> 259
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_255]
blr x8
mov w8, #0x1b00
movk w8, #0xb7, lsl #16
cmp w0, w8
b.ne L_n51_audio_code_fffffff008635c6c
ldr x8, [x19]
// 0xfffffff008635c54: Codec virtual slot 262 -> 266
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_262]
mov w1, #1
mov x0, x19
blr x8
cbz w20, L_n51_audio_code_fffffff008635c94
b L_n51_audio_code_fffffff008635ccc
L_n51_audio_code_fffffff008635c6c:
ldr x8, [x19]
// 0xfffffff008635c70: Codec virtual slot 60 -> 61
ldr x8, [x8, #488]
mov x0, x19
mov x1, #0
blr x8
str x0, [sp]
nop
adrp x0, _n51_audio_data_fffffff0073626fe@PAGE
add x0, x0, _n51_audio_data_fffffff0073626fe@PAGEOFF
bl _n51_audio_import_fffffff0075e30e8
cbnz w20, L_n51_audio_code_fffffff008635ccc
L_n51_audio_code_fffffff008635c94:
ldr x8, [x19]
// 0xfffffff008635c98: Codec virtual slot 182 -> 186
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_182]
mov w1, #0
mov w2, #0
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635cb0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x9901
mov w2, #0xa5
mov x0, x19
blr x8
mov w0, #0xa
bl _n51_audio_import_fffffff007c24200
L_n51_audio_code_fffffff008635ccc:
ldr x8, [x19]
// 0xfffffff008635cd0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x9901
mov w2, #0
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635ce8: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #5
mov x0, x19
blr x8
strb w0, [x19, #N51_AUDIO_CODEC_PRIVATE(17)]
ldr x8, [x19]
// 0xfffffff008635d00: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0xc952
mov w2, #0x88
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635d18: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #7
mov w2, #0xc4
mov w3, #4
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635d34: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x11
mov w2, #0x11
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635d4c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x14
mov w2, #0x11
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635d64: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x2f
mov w2, #0
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635d7c: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x13
mov w2, #0x80
mov w3, #0
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635d98: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x2e
mov w2, #0x80
mov w3, #0
mov x0, x19
blr x8
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
mov x1, x20
bl _n51_audio_import_fffffff007f1fb10
ldr x8, [x19]
// 0xfffffff008635dc0: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #6
mov w2, #0x80
mov w3, #0
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635ddc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x201
mov w2, #0xe0
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635df4: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x202
mov w2, #0
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635e0c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x239
mov w2, #0
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635e24: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x243
mov w2, #0x20
mov w3, #0x20
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008635e40: Codec virtual slot 221 -> 225
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_221]
mov x0, x19
blr x8
mov x1, x0
ldr x8, [x19]
// 0xfffffff008635e54: Codec virtual slot 193 -> 197
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_193]
mov x0, x19
blr x8
// Adapt the donor control ID to the selected audio engine.
mov w1, #N51_AUDIO_BLOCK_BASE
mov x0, x19
bl _n51_audio_import_fffffff007f07554
mov x20, x0
cbnz x0, L_n51_audio_code_fffffff008635e98
ldr x8, [x19]
// 0xfffffff008635e78: Codec virtual slot 60 -> 61
ldr x8, [x8, #488]
mov x0, x19
mov x1, #0
blr x8
str x0, [sp]
nop
adrp x0, _n51_audio_data_fffffff007362799@PAGE
add x0, x0, _n51_audio_data_fffffff007362799@PAGEOFF
bl _n51_audio_import_fffffff0075e30e8
L_n51_audio_code_fffffff008635e98:
ldr x8, [x19]
// 0xfffffff008635e9c: Codec virtual slot 284 -> 288
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_284]
// Adapt the donor control ID to the selected audio engine.
mov w1, #N51_AUDIO_BLOCK_BASE
mov w2, #2
mov x0, x19
mov x3, x20
blr x8
ldr x8, [x19]
// 0xfffffff008635eb8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x130
mov w2, #0xa0
mov x0, x19
blr x8
mov x0, x19
bl _n51_audio_code_fffffff008635ef4
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
mov w1, #1
bl _n51_audio_import_fffffff007f1da90
mov w0, #0
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
add sp, sp, #0x30
ret 
.globl _n51_audio_code_fffffff008635ef4
_n51_audio_code_fffffff008635ef4:
sub sp, sp, #0x140
stp x28, x27, [sp, #0xe0]
stp x26, x25, [sp, #0xf0]
stp x24, x23, [sp, #0x100]
stp x22, x21, [sp, #0x110]
stp x20, x19, [sp, #0x120]
stp x29, x30, [sp, #0x130]
add x29, sp, #0x130
mov x19, x0
nop
nop 
adrp x8, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x8, [x8]
stur x8, [x29, #-0x60]
nop
adrp x20, _n51_audio_data_fffffff00890e200@PAGE
add x20, x20, _n51_audio_data_fffffff00890e200@PAGEOFF
ldr x1, [x20]
bl _n51_audio_import_fffffff007f08e14
cbz w0, L_n51_audio_code_fffffff008635f4c
adrp x20, _n51_audio_data_fffffff00890e200@PAGE
add x20, x20, _n51_audio_data_fffffff00890e200@PAGEOFF
ldr x1, [x20]
mov x0, x19
bl _n51_audio_import_fffffff007f08e8c
mov x23, x0
b L_n51_audio_code_fffffff008635f50
L_n51_audio_code_fffffff008635f4c:
mov w23, #0
L_n51_audio_code_fffffff008635f50:
nop
adrp x20, _n51_audio_data_fffffff00890e208@PAGE
add x20, x20, _n51_audio_data_fffffff00890e208@PAGEOFF
ldr x1, [x20]
mov x0, x19
bl _n51_audio_import_fffffff007f08e14
cbz w0, L_n51_audio_code_fffffff008635f78
adrp x20, _n51_audio_data_fffffff00890e208@PAGE
add x20, x20, _n51_audio_data_fffffff00890e208@PAGEOFF
ldr x1, [x20]
mov x0, x19
bl _n51_audio_import_fffffff007f08e8c
mov x24, x0
b L_n51_audio_code_fffffff008635f7c
L_n51_audio_code_fffffff008635f78:
mov w24, #0
L_n51_audio_code_fffffff008635f7c:
ldrb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(112)]
cbz w8, L_n51_audio_code_fffffff008635fb0
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
bl _n51_audio_import_fffffff00863d850
stur x0, [x29, #-0x88]
cbz x0, L_n51_audio_code_fffffff008635fb0
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
mov w8, #1
str w8, [sp, #0x5c]
mov w1, #1
bl _n51_audio_import_fffffff00863d858
mov x23, x0
b L_n51_audio_code_fffffff008635fb8
L_n51_audio_code_fffffff008635fb0:
str wzr, [sp, #0x5c]
stur xzr, [x29, #-0x88]
L_n51_audio_code_fffffff008635fb8:
ldr x8, [x19]
// 0xfffffff008635fbc: Codec virtual slot 223 -> 227
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_223]
mov w1, #2
mov x0, x19
blr x8
mov x21, x0
ldr x8, [x19]
// 0xfffffff008635fd4: Codec virtual slot 223 -> 227
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_223]
mov w1, #1
mov x0, x19
blr x8
str w0, [sp, #0x20]
ldr x8, [x19]
// 0xfffffff008635fec: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x133
mov w2, #1
mov x0, x19
blr x8
mov x20, x0
cmp w0, #0
cset w8, eq
str w8, [sp, #0x1c]
ldr x8, [x19]
// 0xfffffff008636014: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x135
mov w2, #1
mov x0, x19
blr x8
str w0, [sp, #0x18]
ldr x8, [x19]
// 0xfffffff008636030: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x138
mov w2, #1
mov x0, x19
blr x8
str w0, [sp, #0x14]
ldr x8, [x19]
// 0xfffffff00863604c: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x13e
mov w2, #1
mov x0, x19
blr x8
str w0, [sp, #0x2c]
ldr x8, [x19]
// 0xfffffff008636068: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x185
mov w2, #0
mov x0, x19
blr x8
str w0, [sp, #0x80]
ldr w8, [x19, #N51_AUDIO_CODEC_PRIVATE(0)]
str w21, [sp, #0x48]
cbz w8, L_n51_audio_code_fffffff008636120
cmp w20, #0
cset w8, ne
eor w9, w21, #1
orr w8, w9, w8
tbnz w8, #0, L_n51_audio_code_fffffff0086360c8
strb wzr, [x19, #N51_AUDIO_CODEC_PRIVATE(16)]
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(8)]
ldr x8, [x0]
// 0xfffffff0086360ac: Generic virtual slot 38 -> 39
ldr x8, [x8, #312]
blr x8
mov w8, #1
str w8, [sp, #0x1c]
mov w8, #1
str w8, [sp, #0x48]
b L_n51_audio_code_fffffff008636120
L_n51_audio_code_fffffff0086360c8:
ldr x8, [x19]
// 0xfffffff0086360cc: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x242
mov x0, x19
blr x8
ldrb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(16)]
cmp w8, #0
cset w9, ne
tbnz w0, #5, L_n51_audio_code_fffffff008636108
cmp w8, #0
cset w8, ne
ldr w10, [sp, #0x48]
orr w10, w10, w8
str w10, [sp, #0x48]
str w9, [sp, #0x1c]
b L_n51_audio_code_fffffff008636120
L_n51_audio_code_fffffff008636108:
cbz w8, L_n51_audio_code_fffffff008636120
strb wzr, [x19, #N51_AUDIO_CODEC_PRIVATE(16)]
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(8)]
ldr x8, [x0]
// 0xfffffff008636118: Generic virtual slot 38 -> 39
ldr x8, [x8, #312]
blr x8
L_n51_audio_code_fffffff008636120:
str wzr, [sp, #0x74]
stur wzr, [x29, #-0x94]
str wzr, [sp, #0x70]
str wzr, [sp, #0x8c]
str wzr, [sp, #0x60]
str wzr, [sp, #0x84]
str wzr, [sp, #0x38]
stp wzr, wzr, [sp, #0x24]
str wzr, [sp, #0x78]
mov w11, #0
and w8, w23, #1
str w8, [sp, #0x4c]
and w8, w24, #1
str w8, [sp, #0x54]
and w8, w23, #2
str w8, [sp, #0x50]
and w8, w24, #2
str w8, [sp, #0x58]
sturb wzr, [x29, #-0x66]
sturh wzr, [x29, #-0x68]
stur xzr, [x29, #-0x70]
ldr w8, [sp, #0x80]
cmp w8, #0
mov w9, #0x20
mov w8, #0x3b
csel w8, w8, w9, ne
str w8, [sp, #0x6c]
add x8, x19, #N51_AUDIO_CODEC_PRIVATE(24)
str x8, [sp, #0x40]
mov w8, #0xc6
str w8, [sp, #0x3c]
mov w8, #0xc6
str w8, [sp, #0x7c]
str x8, [sp, #0x30]
b L_n51_audio_code_fffffff008636258
L_n51_audio_code_fffffff0086361ac:
mov x8, #-0x830000000001
movk x8, #0, lsl #48
cmp x20, x8
b.gt L_n51_audio_code_fffffff008636204
mov x8, #0x562200000000
cmp x20, x8
b.eq L_n51_audio_code_fffffff008636234
mov x8, #0x5dc000000000
cmp x20, x8
b.ne L_n51_audio_code_fffffff008636394
mov w23, #0x80
mov w2, #8
b L_n51_audio_code_fffffff008636394
L_n51_audio_code_fffffff0086361e0:
mov x8, #0x2ee000000000
cmp x20, x8
b.eq L_n51_audio_code_fffffff008636240
mov x8, #0x3e8000000000
cmp x20, x8
b.ne L_n51_audio_code_fffffff008636394
mov w23, #0x80
mov w2, #5
b L_n51_audio_code_fffffff008636394
L_n51_audio_code_fffffff008636204:
mov x8, #0x7d0000000000
cmp x20, x8
b.eq L_n51_audio_code_fffffff00863624c
mov x8, #0xac4400000000
cmp x20, x8
b.ne L_n51_audio_code_fffffff008636394
mov w23, #0x80
mov w2, #0xa
b L_n51_audio_code_fffffff008636394
L_n51_audio_code_fffffff008636228:
mov w23, #0x80
mov w2, #1
b L_n51_audio_code_fffffff008636394
L_n51_audio_code_fffffff008636234:
mov w23, #0x80
mov w2, #6
b L_n51_audio_code_fffffff008636394
L_n51_audio_code_fffffff008636240:
mov w23, #0x80
mov w2, #4
b L_n51_audio_code_fffffff008636394
L_n51_audio_code_fffffff00863624c:
mov w23, #0x80
mov w2, #9
b L_n51_audio_code_fffffff008636394
L_n51_audio_code_fffffff008636258:
cmp w11, #0
cset w8, eq
mov w9, #0x14b
mov w10, #0x141
csel w9, w10, w9, eq
str w9, [sp, #0x98]
mov w9, #0x30
mov w10, #0x16
csel w9, w10, w9, eq
stur w9, [x29, #-0x7c]
mov w9, #0x3e
mov w10, #0x24
csel w24, w10, w9, eq
ldr w9, [sp, #0x58]
ldr w10, [sp, #0x50]
csel w27, w10, w9, eq
ldr w9, [sp, #0x54]
ldr w10, [sp, #0x4c]
csel w22, w10, w9, eq
nop
adrp x9, _n51_audio_data_fffffff00890e200@PAGE
add x9, x9, _n51_audio_data_fffffff00890e200@PAGEOFF
nop
adrp x10, _n51_audio_data_fffffff00890e208@PAGE
add x10, x10, _n51_audio_data_fffffff00890e208@PAGEOFF
csel x9, x9, x10, eq
ldr x25, [x9]
ldr w9, [sp, #0x5c]
and w21, w9, w8
cmp w21, #1
str w11, [sp, #0x90]
b.ne L_n51_audio_code_fffffff0086362e0
ldur x0, [x29, #-0x88]
bl _n51_audio_import_fffffff00863ece8
lsr w26, w0, #3
b L_n51_audio_code_fffffff00863630c
L_n51_audio_code_fffffff0086362e0:
mov x20, x11
mov x0, x19
mov x1, x25
bl _n51_audio_import_fffffff007f088d4
ldr x8, [x0]
// 0xfffffff0086362f4: AppleARMIISDevice virtual slot 187 -> 188
ldr x8, [x8, #1504]
blr x8
lsr w26, w0, #3
cbz w20, L_n51_audio_code_fffffff00863630c
mov w20, #1
b L_n51_audio_code_fffffff0086363c8
L_n51_audio_code_fffffff00863630c:
orr w8, w22, w27
cbz w8, L_n51_audio_code_fffffff008636cd0
ldr w8, [sp, #0x5c]
cbz w8, L_n51_audio_code_fffffff00863638c
ldur x23, [x29, #-0x88]
mov x0, x23
bl _n51_audio_import_fffffff007efecbc
mov x20, x0
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
mov x1, x23
mov x2, x20
bl _n51_audio_import_fffffff00863d7a8
cbz w0, L_n51_audio_code_fffffff00863638c
mov w23, #0x80
mov w2, #0xc
mov x8, #-0xa9de00000001
movk x8, #0, lsl #48
cmp x20, x8
b.gt L_n51_audio_code_fffffff0086361ac
mov x8, #-0xd12000000001
movk x8, #0, lsl #48
cmp x20, x8
b.gt L_n51_audio_code_fffffff0086361e0
mov x8, #0x1f4000000000
cmp x20, x8
b.eq L_n51_audio_code_fffffff008636228
mov x8, #0x2b1100000000
cmp x20, x8
b.ne L_n51_audio_code_fffffff008636394
mov w23, #0x80
mov w2, #2
b L_n51_audio_code_fffffff008636394
L_n51_audio_code_fffffff00863638c:
mov w23, #0
mov w2, #0xc
L_n51_audio_code_fffffff008636394:
ldr x8, [x19]
// 0xfffffff008636398: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x15e
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086363ac: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x15
mov w2, #0x80
mov x3, x23
mov x0, x19
blr x8
mov w20, #0
L_n51_audio_code_fffffff0086363c8:
str w27, [sp, #0x88]
stur x25, [x29, #-0x90]
cbz w22, L_n51_audio_code_fffffff008636718
mov w27, #0
lsl w8, w26, #5
add w28, w8, #0xe0
mov w22, #1
mov w25, #0x10
L_n51_audio_code_fffffff0086363e8:
sub w3, w22, #1
cbz w21, L_n51_audio_code_fffffff008636404
mov w1, #2
mov x2, x3
ldur x0, [x29, #-0x88]
bl _n51_audio_import_fffffff00863ec78
b L_n51_audio_code_fffffff008636418
L_n51_audio_code_fffffff008636404:
mov w2, #2
mov w4, #1
mov x0, x19
ldur x1, [x29, #-0x90]
bl _n51_audio_import_fffffff007f08f18
L_n51_audio_code_fffffff008636418:
mov x23, x0
add w8, w24, w22
sub w8, w8, #1
orr w9, w27, w28
ldr x10, [x19]
// 0xfffffff00863642c: Codec virtual slot 332 -> 336
ldr x10, [x10, #N51_AUDIO_CODEC_SLOT_332]
and w2, w9, #0xff
and w1, w8, #0xffff
mov x0, x19
blr x10
mov w8, #0xced0
movk w8, #0x929d, lsl #16
add w8, w23, w8
add w8, w8, #0x100
cmp w8, #9
b.hi L_n51_audio_code_fffffff008636470
cmp w22, #1
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff0086364b4
mov w2, #7
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff008636470:
ldr w9, [sp, #0x90]
cbnz w9, L_n51_audio_code_fffffff008636490
mov w8, #0x6963
movk w8, #0x766f, lsl #16
cmp w23, w8
b.ne L_n51_audio_code_fffffff008636490
orr w8, w25, w22
b L_n51_audio_code_fffffff0086364ec
L_n51_audio_code_fffffff008636490:
cbnz w9, L_n51_audio_code_fffffff0086364cc
mov w8, #0x654c
movk w8, #0x7663, lsl #16
cmp w23, w8
b.ne L_n51_audio_code_fffffff0086364cc
ldr w8, [sp, #0x8c]
and w8, w8, #0xfffffff0
orr w8, w8, w22
b L_n51_audio_code_fffffff0086364ec
L_n51_audio_code_fffffff0086364b4:
cmp w22, #2
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff0086364f4
mov w2, #0xa
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff0086364cc:
cbnz w9, L_n51_audio_code_fffffff00863650c
mov w8, #0x654c
movk w8, #0x7663, lsl #16
add w8, w8, #6
cmp w23, w8
b.ne L_n51_audio_code_fffffff00863650c
ldr w8, [sp, #0x8c]
bfi w8, w22, #4, #0x1c
L_n51_audio_code_fffffff0086364ec:
str w8, [sp, #0x8c]
b L_n51_audio_code_fffffff008636704
L_n51_audio_code_fffffff0086364f4:
cmp w22, #3
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff008636550
mov w2, #0xd
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff00863650c:
cbnz w9, L_n51_audio_code_fffffff008636704
mov w8, #0x6465
movk w8, #0x7369, lsl #16
cmp w23, w8
b.ne L_n51_audio_code_fffffff008636704
and w8, w22, #0x7fffffff
sub w8, w8, #1
cmp w8, #8
b.hi L_n51_audio_code_fffffff008636600
mov w2, #0x19
adrp x9, L_n51_audio_code_fffffff008637fb8@PAGE
add x9, x9, L_n51_audio_code_fffffff008637fb8@PAGEOFF
nop 
ldrsw x8, [x9, x8, lsl #2]
add x8, x8, x9
br x8
L_n51_audio_code_fffffff008636548:
mov w2, #0x1a
b L_n51_audio_code_fffffff008636604
L_n51_audio_code_fffffff008636550:
cmp w22, #4
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff008636568
mov w2, #0x10
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff008636568:
cmp w22, #5
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff008636580
mov w2, #0x12
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff008636580:
cmp w22, #6
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff008636598
mov w2, #0x13
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff008636598:
cmp w22, #7
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff0086365b0
mov w2, #0x14
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff0086365b0:
cmp w22, #8
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff00863661c
mov w2, #0x15
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff0086365c8:
mov w2, #0x1b
b L_n51_audio_code_fffffff008636604
L_n51_audio_code_fffffff0086365d0:
mov w2, #0x1d
b L_n51_audio_code_fffffff008636604
L_n51_audio_code_fffffff0086365d8:
mov w2, #0x1e
b L_n51_audio_code_fffffff008636604
L_n51_audio_code_fffffff0086365e0:
mov w2, #0x1f
b L_n51_audio_code_fffffff008636604
L_n51_audio_code_fffffff0086365e8:
mov w2, #0x21
b L_n51_audio_code_fffffff008636604
L_n51_audio_code_fffffff0086365f0:
mov w2, #0x22
b L_n51_audio_code_fffffff008636604
L_n51_audio_code_fffffff0086365f8:
mov w2, #0x23
b L_n51_audio_code_fffffff008636604
L_n51_audio_code_fffffff008636600:
mov w2, #0
L_n51_audio_code_fffffff008636604:
ldr x8, [x19]
// 0xfffffff008636608: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x15d
mov x0, x19
blr x8
b L_n51_audio_code_fffffff008636704
L_n51_audio_code_fffffff00863661c:
cmp w22, #9
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff008636634
mov w2, #0x16
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff008636634:
ldr w8, [sp, #0x90]
cbnz w8, L_n51_audio_code_fffffff00863664c
cmp w22, #1
b.ne L_n51_audio_code_fffffff00863664c
mov w2, #0x19
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff00863664c:
cbnz w8, L_n51_audio_code_fffffff008636660
cmp w22, #2
b.ne L_n51_audio_code_fffffff008636660
mov w2, #0x1a
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff008636660:
cbnz w8, L_n51_audio_code_fffffff008636674
cmp w22, #3
b.ne L_n51_audio_code_fffffff008636674
mov w2, #0x1b
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff008636674:
cbnz w8, L_n51_audio_code_fffffff008636688
cmp w22, #4
b.ne L_n51_audio_code_fffffff008636688
mov w2, #0x1d
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff008636688:
cbnz w8, L_n51_audio_code_fffffff00863669c
cmp w22, #5
b.ne L_n51_audio_code_fffffff00863669c
mov w2, #0x1e
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff00863669c:
cbnz w8, L_n51_audio_code_fffffff0086366b0
cmp w22, #6
b.ne L_n51_audio_code_fffffff0086366b0
mov w2, #0x1f
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff0086366b0:
cbnz w8, L_n51_audio_code_fffffff0086366c4
cmp w22, #7
b.ne L_n51_audio_code_fffffff0086366c4
mov w2, #0x21
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff0086366c4:
cbnz w8, L_n51_audio_code_fffffff0086366d8
cmp w22, #8
b.ne L_n51_audio_code_fffffff0086366d8
mov w2, #0x22
b L_n51_audio_code_fffffff0086366e8
L_n51_audio_code_fffffff0086366d8:
cbnz w8, L_n51_audio_code_fffffff008636704
cmp w22, #9
b.ne L_n51_audio_code_fffffff008636704
mov w2, #0x23
L_n51_audio_code_fffffff0086366e8:
mov w8, #-0x2ef9
add w8, w23, w8
ldr x9, [x19]
// 0xfffffff0086366f4: Codec virtual slot 332 -> 336
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w1, w8, #0xffff
mov x0, x19
blr x9
L_n51_audio_code_fffffff008636704:
add w22, w22, #1
add w25, w25, #0x10
add w27, w27, w26
cmp w22, #0xb
b.ne L_n51_audio_code_fffffff0086363e8
L_n51_audio_code_fffffff008636718:
ldr w11, [sp, #0x90]
ldr w8, [sp, #0x88]
cbz w8, L_n51_audio_code_fffffff008636cd4
mov w22, #0
mov w8, #-1
lsl w8, w8, w26
mvn w8, w8
str w8, [sp, #0x88]
cmp w20, #0
mov w8, #0x20
mov w9, #0x35
csel w8, w9, w8, ne
str w8, [sp, #0x68]
mov w8, #0x24
mov w9, #0x36
csel w8, w9, w8, ne
str w8, [sp, #0x64]
mov w27, #1
b L_n51_audio_code_fffffff0086369b4
L_n51_audio_code_fffffff008636764:
and w9, w8, #0x7fffffff
cmp w9, #0xa
b.hi L_n51_audio_code_fffffff00863683c
and x10, x8, #0x7fffffff
adrp x11, L_n51_audio_code_fffffff008637fdc@PAGE
add x11, x11, L_n51_audio_code_fffffff008637fdc@PAGEOFF
nop 
ldrsw x10, [x11, x10, lsl #2]
add x10, x10, x11
br x10
L_n51_audio_code_fffffff008636788:
ldr w10, [sp, #0x7c]
and w10, w10, #0xffffffbf
str w10, [sp, #0x7c]
mov w23, #2
b L_n51_audio_code_fffffff0086367ec
L_n51_audio_code_fffffff00863679c:
mov w23, #0x29
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086367a4:
mov w23, #0x2a
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086367ac:
mov w23, #0x2b
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086367b4:
mov w23, #0x2d
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086367bc:
mov w23, #0x2e
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086367c4:
mov w23, #0x2f
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086367cc:
mov w23, #0x31
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086367d4:
mov w23, #0x32
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086367dc:
ldr w10, [sp, #0x3c]
and w10, w10, #0xffffffbf
str w10, [sp, #0x3c]
mov w23, #5
L_n51_audio_code_fffffff0086367ec:
mov w10, #4
str x10, [sp, #0x30]
b L_n51_audio_code_fffffff008636840
L_n51_audio_code_fffffff0086367f8:
ldr w10, [sp, #0x3c]
and w10, w10, #0x7f
str w10, [sp, #0x3c]
mov w10, #6
str x10, [sp, #0x30]
mov w23, #6
b L_n51_audio_code_fffffff008636840
L_n51_audio_code_fffffff008636814:
mov w23, #0
ldr w10, [sp, #0x7c]
and w10, w10, #0xfffffffb
str w10, [sp, #0x7c]
b L_n51_audio_code_fffffff008636840
L_n51_audio_code_fffffff008636828:
mov w23, #0
ldr w10, [sp, #0x3c]
and w10, w10, #0xfffffffb
str w10, [sp, #0x3c]
b L_n51_audio_code_fffffff008636840
L_n51_audio_code_fffffff00863683c:
mov w23, #0
L_n51_audio_code_fffffff008636840:
mov w10, #1
sub x11, x29, #0x70
strb w10, [x11, x8]
cmp w9, #0xa
b.hi L_n51_audio_code_fffffff008636c18
and x8, x8, #0x7fffffff
adrp x9, L_n51_audio_code_fffffff008638008@PAGE
add x9, x9, L_n51_audio_code_fffffff008638008@PAGEOFF
nop 
ldrsw x8, [x9, x8, lsl #2]
add x8, x8, x9
br x8
L_n51_audio_code_fffffff00863686c:
mov w8, #3
ldr x9, [sp, #0x30]
lsl w8, w8, w9
ldr w9, [sp, #0x78]
bic w9, w9, w8
str w9, [sp, #0x78]
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636888:
ldr w9, [sp, #0x7c]
and w9, w9, #0x7f
str w9, [sp, #0x7c]
mov w9, #1
sub x10, x29, #0x70
strb w9, [x10, x8]
ldr w8, [sp, #0x78]
orr w8, w8, #0xffffffc0
str w8, [sp, #0x78]
mov w23, #3
mov w8, #6
str x8, [sp, #0x30]
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086368bc:
mov w8, #3
ldr x10, [sp, #0x30]
lsl w8, w8, w10
ldr w9, [sp, #0x78]
bic w8, w9, w8
and w8, w8, #0xff
mov w9, #2
lsl w9, w9, w10
orr w8, w8, w9
b L_n51_audio_code_fffffff008636b34
L_n51_audio_code_fffffff0086368e4:
mov w8, #3
ldr x9, [sp, #0x30]
lsl w8, w8, w9
ldr w9, [sp, #0x38]
bic w9, w9, w8
b L_n51_audio_code_fffffff00863695c
L_n51_audio_code_fffffff0086368fc:
mov w8, #3
ldr x10, [sp, #0x30]
lsl w8, w8, w10
ldr w9, [sp, #0x38]
bic w8, w9, w8
and w8, w8, #0xff
mov w9, #1
b L_n51_audio_code_fffffff008636938
L_n51_audio_code_fffffff00863691c:
mov w8, #3
ldr x10, [sp, #0x30]
lsl w8, w8, w10
ldr w9, [sp, #0x38]
bic w8, w9, w8
and w8, w8, #0xff
mov w9, #2
L_n51_audio_code_fffffff008636938:
lsl w9, w9, w10
orr w8, w8, w9
str w8, [sp, #0x38]
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636948:
mov w8, #3
ldr x9, [sp, #0x30]
lsl w8, w8, w9
ldr w9, [sp, #0x38]
orr w9, w9, w8
L_n51_audio_code_fffffff00863695c:
str w9, [sp, #0x38]
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636964:
ldr w8, [sp, #0x24]
orr w8, w8, #1
str w8, [sp, #0x24]
mov w23, #2
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636978:
ldr w8, [sp, #0x24]
orr w8, w8, #2
str w8, [sp, #0x24]
mov w23, #3
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff00863698c:
ldr w8, [sp, #0x28]
orr w8, w8, #1
str w8, [sp, #0x28]
mov w23, #5
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086369a0:
ldr w8, [sp, #0x28]
orr w8, w8, #2
str w8, [sp, #0x28]
mov w23, #6
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff0086369b4:
sub w28, w27, #1
cbz w21, L_n51_audio_code_fffffff0086369d0
mov w1, #1
mov x2, x28
ldur x0, [x29, #-0x88]
bl _n51_audio_import_fffffff00863ec78
b L_n51_audio_code_fffffff0086369e8
L_n51_audio_code_fffffff0086369d0:
mov w2, #1
mov w4, #1
mov x3, x28
mov x0, x19
ldur x1, [x29, #-0x90]
bl _n51_audio_import_fffffff007f08f18
L_n51_audio_code_fffffff0086369e8:
mov x24, x0
mov w8, #0x6552
movk w8, #0x7663, lsl #16
cmp w0, w8
b.eq L_n51_audio_code_fffffff008636ac4
mov w8, #0x654c
movk w8, #0x7663, lsl #16
cmp w24, w8
b.ne L_n51_audio_code_fffffff008636a2c
L_n51_audio_code_fffffff008636a0c:
ldr x8, [x19]
// 0xfffffff008636a10: Codec virtual slot 218 -> 222
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_218]
mov w1, #0x171
mov w2, #0
mov w3, #0
mov x0, x19
blr x8
mov x24, x0
L_n51_audio_code_fffffff008636a2c:
mov w8, #0x664c
movk w8, #0x7265, lsl #16
cmp w24, w8
b.gt L_n51_audio_code_fffffff008636a8c
mov w8, #0x6963
movk w8, #0x656d, lsl #16
cmp w24, w8
b.eq L_n51_audio_code_fffffff008636b14
mov w8, #0x664c
movk w8, #0x7265, lsl #16
cmp w24, w8
b.ne L_n51_audio_code_fffffff008636aec
ldr w8, [sp, #0x80]
cbnz w8, L_n51_audio_code_fffffff008636ab4
cmp w20, #0
ldur w8, [x29, #-0x94]
mov w9, #2
csel w8, w8, w9, ne
stur w8, [x29, #-0x94]
ldr w8, [sp, #0x74]
orr w8, w20, w8
str w8, [sp, #0x74]
ldr w23, [sp, #0x68]
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636a8c:
mov w8, #0x664d
movk w8, #0x7265, lsl #16
cmp w24, w8
b.eq L_n51_audio_code_fffffff008636b3c
mov w8, #0x6652
movk w8, #0x7265, lsl #16
cmp w24, w8
b.ne L_n51_audio_code_fffffff008636aec
ldr w8, [sp, #0x80]
cbz w8, L_n51_audio_code_fffffff008636b8c
L_n51_audio_code_fffffff008636ab4:
mov w8, #1
str w8, [sp, #0x84]
mov w23, #0x3b
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636ac4:
ldr x8, [x19]
// 0xfffffff008636ac8: Codec virtual slot 218 -> 222
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_218]
mov w1, #0x171
mov w2, #1
mov w3, #0
mov x0, x19
blr x8
mov x24, x0
cbnz w0, L_n51_audio_code_fffffff008636a2c
b L_n51_audio_code_fffffff008636a0c
L_n51_audio_code_fffffff008636aec:
mov w9, #0x436d
movk w9, #0x414e, lsl #16
cmp w24, w9
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff008636b68
mov w8, #1
str w8, [sp, #0x60]
mov w23, #0x33
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636b14:
ldp w9, w8, [sp, #0x78]
and w8, w8, #0x7f
str w8, [sp, #0x7c]
mov w8, #0x40
bfxil w8, w9, #0, #6
mov w9, #1
str w9, [sp, #0x70]
mov w23, #3
L_n51_audio_code_fffffff008636b34:
str w8, [sp, #0x78]
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636b3c:
ldp w8, w9, [sp, #0x80]
cmp w8, #0
cset w8, ne
orr w9, w8, w9
str w9, [sp, #0x84]
ldur w8, [x29, #-0x94]
mov w9, #2
csel w8, w8, w9, ne
stur w8, [x29, #-0x94]
ldr w23, [sp, #0x6c]
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636b68:
add w8, w9, #3
cmp w24, w8
cset w8, eq
and w8, w20, w8
tbz w8, #0, L_n51_audio_code_fffffff008636bb4
mov w8, #1
str w8, [sp, #0x74]
mov w23, #0x35
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636b8c:
cmp w20, #0
ldur w8, [x29, #-0x94]
mov w9, #2
csel w8, w8, w9, ne
stur w8, [x29, #-0x94]
ldr w8, [sp, #0x74]
orr w8, w20, w8
str w8, [sp, #0x74]
ldr w23, [sp, #0x64]
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636bb4:
mov w8, #0xced0
movk w8, #0x929d, lsl #16
add w8, w24, w8
cmp w8, #9
b.hi L_n51_audio_code_fffffff008636bf0
cmp w8, #9
b.hi L_n51_audio_code_fffffff008636c14
mov w23, #0x26
adrp x9, L_n51_audio_code_fffffff008638034@PAGE
add x9, x9, L_n51_audio_code_fffffff008638034@PAGEOFF
nop 
ldrsw x8, [x9, x8, lsl #2]
add x8, x8, x9
br x8
L_n51_audio_code_fffffff008636be8:
mov w23, #0x27
b L_n51_audio_code_fffffff008636c18
L_n51_audio_code_fffffff008636bf0:
cbz w24, L_n51_audio_code_fffffff008636c14
mov x8, #0
ldr x10, [sp, #0x40]
L_n51_audio_code_fffffff008636bfc:
ldr w9, [x10, x8, lsl #2]
cmp w9, w24
b.eq L_n51_audio_code_fffffff008636764
add x8, x8, #1
cmp x8, #0xb
b.lo L_n51_audio_code_fffffff008636bfc
L_n51_audio_code_fffffff008636c14:
mov w23, #0
L_n51_audio_code_fffffff008636c18:
ldur w8, [x29, #-0x7c]
add w8, w28, w8
cmp w24, #0
mov w9, #0x80
csel w9, wzr, w9, ne
mul w25, w28, w26
orr w9, w9, w25
ldr x10, [x19]
// 0xfffffff008636c38: Codec virtual slot 332 -> 336
ldr x10, [x10, #N51_AUDIO_CODEC_SLOT_332]
and w2, w9, #0xff
and w1, w8, #0xffff
mov x0, x19
blr x10
cbz w24, L_n51_audio_code_fffffff008636c7c
ldr w8, [sp, #0x98]
add w8, w28, w8
ldr x9, [x19]
// 0xfffffff008636c5c: Codec virtual slot 332 -> 336
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w1, w8, #0xffff
mov x2, x23
mov x0, x19
blr x9
ldr w8, [sp, #0x88]
lsl w8, w8, w25
orr w22, w8, w22
L_n51_audio_code_fffffff008636c7c:
add w27, w27, #1
cmp w27, #0xb
b.ne L_n51_audio_code_fffffff0086369b4
lsr w8, w22, #0x18
sturb w8, [x29, #-0x74]
lsr w8, w22, #0x10
sturb w8, [x29, #-0x73]
lsr w8, w22, #8
sturb w8, [x29, #-0x72]
sturb w22, [x29, #-0x71]
cmp w20, #0
mov w8, #0x20
mov w9, #0x3a
csel w1, w9, w8, ne
ldr x8, [x19]
// 0xfffffff008636cb8: Codec virtual slot 334 -> 338
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_334]
mov w4, #1
sub x2, x29, #0x74
mov w3, #4
mov x0, x19
blr x8
L_n51_audio_code_fffffff008636cd0:
ldr w11, [sp, #0x90]
L_n51_audio_code_fffffff008636cd4:
add w11, w11, #1
cmp w11, #2
b.ne L_n51_audio_code_fffffff008636258
ldr w23, [sp, #0x48]
ldr w8, [sp, #0x20]
cbz w8, L_n51_audio_code_fffffff008637130
str wzr, [sp, #0x98]
add x8, x19, #N51_AUDIO_CODEC_PRIVATE(24)
str x8, [sp, #0x90]
stur x8, [x29, #-0x90]
mov w20, #1
b L_n51_audio_code_fffffff008636f3c
L_n51_audio_code_fffffff008636d04:
and w10, w9, #0x7fffffff
cmp w10, #0xa
b.hi L_n51_audio_code_fffffff008636dbc
and x11, x9, #0x7fffffff
adrp x12, L_n51_audio_code_fffffff00863805c@PAGE
add x12, x12, L_n51_audio_code_fffffff00863805c@PAGEOFF
nop 
ldrsw x11, [x12, x11, lsl #2]
add x11, x11, x12
br x11
L_n51_audio_code_fffffff008636d28:
stur wzr, [x29, #-0x7c]
ldr w11, [sp, #0x7c]
and w11, w11, #0xffffffbf
str w11, [sp, #0x7c]
b L_n51_audio_code_fffffff008636d50
L_n51_audio_code_fffffff008636d3c:
ldr w11, [sp, #0x3c]
and w11, w11, #0xffffffbf
str w11, [sp, #0x3c]
mov w11, #0x40
stur w11, [x29, #-0x7c]
L_n51_audio_code_fffffff008636d50:
mov w11, #4
b L_n51_audio_code_fffffff008636d70
L_n51_audio_code_fffffff008636d58:
ldr w11, [sp, #0x3c]
and w11, w11, #0x7f
str w11, [sp, #0x3c]
mov w11, #0x60
stur w11, [x29, #-0x7c]
mov w11, #6
L_n51_audio_code_fffffff008636d70:
stur x11, [x29, #-0x90]
b L_n51_audio_code_fffffff008636e28
L_n51_audio_code_fffffff008636d78:
ldr w11, [sp, #0x7c]
eor w11, w11, #4
str w11, [sp, #0x7c]
cmp w20, #1
b.ne L_n51_audio_code_fffffff008636e00
stur wzr, [x29, #-0x7c]
ldr w11, [sp, #0x24]
orr w11, w11, #1
b L_n51_audio_code_fffffff008636e0c
L_n51_audio_code_fffffff008636d9c:
ldr w11, [sp, #0x3c]
eor w11, w11, #4
str w11, [sp, #0x3c]
cmp w20, #1
b.ne L_n51_audio_code_fffffff008636e14
ldr w11, [sp, #0x28]
orr w11, w11, #1
b L_n51_audio_code_fffffff008636e1c
L_n51_audio_code_fffffff008636dbc:
stur wzr, [x29, #-0x7c]
b L_n51_audio_code_fffffff008636e28
L_n51_audio_code_fffffff008636dc4:
mov w26, #0
ldr w10, [sp, #0x7c]
and w10, w10, #0x7f
str w10, [sp, #0x7c]
mov w10, #1
sub x11, x29, #0x70
strb w10, [x11, x9]
ldr w9, [sp, #0x78]
orr w9, w9, #0xffffffc0
str w9, [sp, #0x78]
mov w9, #0x20
stur w9, [x29, #-0x7c]
mov w9, #6
stur x9, [x29, #-0x90]
b L_n51_audio_code_fffffff008637040
L_n51_audio_code_fffffff008636e00:
stur wzr, [x29, #-0x7c]
ldr w11, [sp, #0x24]
orr w11, w11, #2
L_n51_audio_code_fffffff008636e0c:
str w11, [sp, #0x24]
b L_n51_audio_code_fffffff008636e28
L_n51_audio_code_fffffff008636e14:
ldr w11, [sp, #0x28]
orr w11, w11, #2
L_n51_audio_code_fffffff008636e1c:
str w11, [sp, #0x28]
mov w11, #0x40
stur w11, [x29, #-0x7c]
L_n51_audio_code_fffffff008636e28:
mov w26, #0
mov w11, #1
sub x12, x29, #0x70
strb w11, [x12, x9]
cmp w10, #6
b.hi L_n51_audio_code_fffffff008637040
and x9, x9, #0x7fffffff
adrp x10, L_n51_audio_code_fffffff008638088@PAGE
add x10, x10, L_n51_audio_code_fffffff008638088@PAGEOFF
nop 
ldrsw x9, [x10, x9, lsl #2]
add x10, x9, x10
mov x9, x23
br x10
L_n51_audio_code_fffffff008636e5c:
mov w26, #0
mov w9, #3
ldur x10, [x29, #-0x90]
lsl w9, w9, w10
ldr w10, [sp, #0x78]
bic w10, w10, w9
str w10, [sp, #0x78]
b L_n51_audio_code_fffffff008637040
L_n51_audio_code_fffffff008636e7c:
mov w26, #0
mov w9, #3
ldur x11, [x29, #-0x90]
lsl w9, w9, w11
ldr w10, [sp, #0x78]
bic w9, w10, w9
and w9, w9, #0xff
mov w10, #2
lsl w10, w10, w11
orr w9, w9, w10
str w9, [sp, #0x78]
b L_n51_audio_code_fffffff008637040
L_n51_audio_code_fffffff008636eac:
mov w26, #0
mov w9, #3
ldur x10, [x29, #-0x90]
lsl w9, w9, w10
ldr w10, [sp, #0x38]
bic w10, w10, w9
b L_n51_audio_code_fffffff008636f34
L_n51_audio_code_fffffff008636ec8:
mov w26, #0
mov w9, #3
ldur x11, [x29, #-0x90]
lsl w9, w9, w11
ldr w10, [sp, #0x38]
bic w9, w10, w9
and w9, w9, #0xff
mov w10, #1
b L_n51_audio_code_fffffff008636f0c
L_n51_audio_code_fffffff008636eec:
mov w26, #0
mov w9, #3
ldur x11, [x29, #-0x90]
lsl w9, w9, w11
ldr w10, [sp, #0x38]
bic w9, w10, w9
and w9, w9, #0xff
mov w10, #2
L_n51_audio_code_fffffff008636f0c:
lsl w10, w10, w11
orr w9, w9, w10
str w9, [sp, #0x38]
b L_n51_audio_code_fffffff008637040
L_n51_audio_code_fffffff008636f1c:
mov w26, #0
mov w9, #3
ldur x10, [x29, #-0x90]
lsl w9, w9, w10
ldr w10, [sp, #0x38]
orr w10, w10, w9
L_n51_audio_code_fffffff008636f34:
str w10, [sp, #0x38]
b L_n51_audio_code_fffffff008637040
L_n51_audio_code_fffffff008636f3c:
sub w2, w20, #1
ldr x8, [x19]
// 0xfffffff008636f44: Codec virtual slot 218 -> 222
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_218]
mov w1, #0x171
mov w3, #0
mov x0, x19
blr x8
cmp w20, #2
cset w9, eq
lsl w8, w9, #6
mov w23, #0x3f
bfi w23, w9, #6, #1
mov w9, #0x6963
movk w9, #0x656d, lsl #16
cmp w0, w9
b.ne L_n51_audio_code_fffffff008636fbc
mov w26, #0
ldr w9, [sp, #0x7c]
and w9, w9, #0x7f
str w9, [sp, #0x7c]
mov w10, #0x40
ldr w9, [sp, #0x78]
bfxil w10, w9, #0, #6
mov w9, #1
str w9, [sp, #0x70]
mov w9, #0x20
stur w9, [x29, #-0x7c]
mov w9, #6
stur x9, [x29, #-0x90]
mov x9, x23
str w10, [sp, #0x78]
b L_n51_audio_code_fffffff008637044
L_n51_audio_code_fffffff008636fbc:
mov w9, #0xced0
movk w9, #0x929d, lsl #16
add w9, w0, w9
cmp w9, #9
b.hi L_n51_audio_code_fffffff008637014
stur wzr, [x29, #-0x7c]
ldr w9, [sp, #0x98]
and w9, w9, #0xff
cmp w20, #2
and w10, w9, #0xf0
add w11, w0, #0xd1
and w9, w9, #0xf
mov w12, #0xed10
movk w12, #0x29dc, lsl #16
add w12, w12, w0, lsl #4
csel w9, w10, w9, ne
csel w10, w11, w12, ne
orr w9, w10, w9
str w9, [sp, #0x98]
mov w26, #0x3f
mov x9, x8
b L_n51_audio_code_fffffff008637044
L_n51_audio_code_fffffff008637014:
ldr x11, [sp, #0x90]
cbz w0, L_n51_audio_code_fffffff008637038
mov x9, #0
L_n51_audio_code_fffffff008637020:
ldr w10, [x11, x9, lsl #2]
cmp w10, w0
b.eq L_n51_audio_code_fffffff008636d04
add x9, x9, #1
cmp x9, #0xb
b.lo L_n51_audio_code_fffffff008637020
L_n51_audio_code_fffffff008637038:
stur wzr, [x29, #-0x7c]
mov w26, #0x3f
L_n51_audio_code_fffffff008637040:
mov x9, x23
L_n51_audio_code_fffffff008637044:
mov w24, #0
stur w20, [x29, #-0x88]
cmp w20, #2
mov w10, #0x103
mov w11, #0x108
csel w27, w11, w10, eq
add w28, w27, #1
add w22, w27, #2
add w20, w27, #3
orr w21, w27, #4
orr w25, w9, w8
L_n51_audio_code_fffffff008637070:
cbnz w24, L_n51_audio_code_fffffff0086370ec
ldr x8, [x19]
// 0xfffffff008637078: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov x1, x27
ldur w2, [x29, #-0x7c]
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637090: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov x1, x28
mov x2, x26
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086370a8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov x1, x22
mov x2, x23
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086370c0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov x1, x20
mov x2, x23
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086370d8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov x1, x21
mov x2, x25
mov x0, x19
blr x8
L_n51_audio_code_fffffff0086370ec:
add w24, w24, #1
cmp w24, #2
b.ne L_n51_audio_code_fffffff008637070
ldur w20, [x29, #-0x88]
add w20, w20, #1
cmp w20, #3
ldr w23, [sp, #0x48]
ldr w24, [sp, #0x8c]
b.ne L_n51_audio_code_fffffff008636f3c
ldr x8, [x19]
// 0xfffffff008637114: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
ldr w9, [sp, #0x98]
and w2, w9, #0xff
mov w1, #0x101
mov x0, x19
blr x8
b L_n51_audio_code_fffffff008637134
L_n51_audio_code_fffffff008637130:
ldr w24, [sp, #0x8c]
L_n51_audio_code_fffffff008637134:
ldr x8, [x19]
// 0xfffffff008637138: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x186
mov w2, #0
mov x0, x19
blr x8
mov x25, x0
cbz w0, L_n51_audio_code_fffffff00863718c
ldr x8, [x19]
// 0xfffffff008637158: Codec virtual slot 218 -> 222
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_218]
mov w1, #0x171
mov w2, #0
mov w3, #0
mov x0, x19
blr x8
cbz w0, L_n51_audio_code_fffffff00863731c
mov w8, #0x6963
movk w8, #0x656d, lsl #16
cmp w0, w8
b.ne L_n51_audio_code_fffffff0086371e8
mov w20, #3
b L_n51_audio_code_fffffff008637280
L_n51_audio_code_fffffff00863718c:
ldr x8, [x19]
// 0xfffffff008637190: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x121
mov w2, #0
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086371a8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x126
mov w2, #0x20
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086371c0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x12b
mov w2, #0x40
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086371d8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x130
mov w2, #0x60
b L_n51_audio_code_fffffff008637314
L_n51_audio_code_fffffff0086371e8:
mov x21, #0
add x8, x19, #N51_AUDIO_CODEC_PRIVATE(24)
L_n51_audio_code_fffffff0086371f0:
ldr w9, [x8, x21, lsl #2]
cmp w9, w0
b.eq L_n51_audio_code_fffffff00863720c
add x21, x21, #1
cmp x21, #0xb
b.lo L_n51_audio_code_fffffff0086371f0
b L_n51_audio_code_fffffff00863731c
L_n51_audio_code_fffffff00863720c:
and w8, w21, #0x7fffffff
cmp w8, #0xa
b.hi L_n51_audio_code_fffffff00863724c
mov w20, #2
and x8, x21, #0x7fffffff
adrp x9, L_n51_audio_code_fffffff0086380a4@PAGE
add x9, x9, L_n51_audio_code_fffffff0086380a4@PAGEOFF
nop 
ldrsw x8, [x9, x8, lsl #2]
add x8, x8, x9
br x8
L_n51_audio_code_fffffff008637234:
mov w20, #5
b L_n51_audio_code_fffffff008637274
L_n51_audio_code_fffffff00863723c:
mov w20, #6
b L_n51_audio_code_fffffff008637274
L_n51_audio_code_fffffff008637244:
mov w20, #3
b L_n51_audio_code_fffffff008637274
L_n51_audio_code_fffffff00863724c:
ldr x8, [x19]
// 0xfffffff008637250: Codec virtual slot 60 -> 61
ldr x8, [x8, #488]
mov x0, x19
mov x1, #0
blr x8
stp x0, x21, [sp]
nop
adrp x0, _n51_audio_data_fffffff00736289b@PAGE
add x0, x0, _n51_audio_data_fffffff00736289b@PAGEOFF
bl _n51_audio_import_fffffff0075e30e8
mov w20, #2
L_n51_audio_code_fffffff008637274:
sub x8, x29, #0x70
mov w9, #1
strb w9, [x8, x21]
L_n51_audio_code_fffffff008637280:
ldr w8, [sp, #0x18]
cmp w8, #0
cset w21, ne
ldr x8, [x19]
// 0xfffffff008637290: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x15b
mov x2, x20
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086372a8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x15c
mov x2, x20
mov x0, x19
blr x8
ldr w8, [sp, #0x1c]
eor w8, w8, #1
and w8, w21, w8
tbnz w8, #0, L_n51_audio_code_fffffff0086372fc
ldr x8, [x19]
// 0xfffffff0086372d0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x121
mov w2, #0x80
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086372e8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x126
mov w2, #0xa0
mov x0, x19
blr x8
L_n51_audio_code_fffffff0086372fc:
ldr w8, [sp, #0x2c]
cbnz w8, L_n51_audio_code_fffffff00863731c
ldr x8, [x19]
// 0xfffffff008637308: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x130
mov w2, #0xa0
L_n51_audio_code_fffffff008637314:
mov x0, x19
blr x8
L_n51_audio_code_fffffff00863731c:
ldr w8, [sp, #0x80]
cbz w8, L_n51_audio_code_fffffff0086373a0
mov x8, #0
add x9, x19, #N51_AUDIO_CODEC_PRIVATE(24)
mov w10, #0x6963
movk w10, #0x736d, lsl #16
L_n51_audio_code_fffffff008637334:
ldr w11, [x9, x8, lsl #2]
cmp w11, w10
b.eq L_n51_audio_code_fffffff008637350
add x8, x8, #1
cmp x8, #0xb
b.lo L_n51_audio_code_fffffff008637334
b L_n51_audio_code_fffffff00863735c
L_n51_audio_code_fffffff008637350:
sub x9, x29, #0x70
mov w10, #1
strb w10, [x9, x8]
L_n51_audio_code_fffffff00863735c:
mov x8, #0
add x9, x19, #N51_AUDIO_CODEC_PRIVATE(24)
mov w10, #0x6963
movk w10, #0x666d, lsl #16
L_n51_audio_code_fffffff00863736c:
ldr w11, [x9, x8, lsl #2]
cmp w11, w10
b.eq L_n51_audio_code_fffffff008637420
add x8, x8, #1
cmp x8, #0xb
b.lo L_n51_audio_code_fffffff00863736c
cbz w25, L_n51_audio_code_fffffff0086373a0
L_n51_audio_code_fffffff008637388:
ldr x8, [x19]
// 0xfffffff00863738c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x15d
mov w2, #4
mov x0, x19
blr x8
L_n51_audio_code_fffffff0086373a0:
tst w24, #0xff
b.eq L_n51_audio_code_fffffff0086373c0
ldr x8, [x19]
// 0xfffffff0086373ac: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w2, w24, #0xff
mov w1, #0x102
mov x0, x19
blr x8
L_n51_audio_code_fffffff0086373c0:
mov w27, #0
tst w24, #0xff
cset w8, ne
ldr w9, [sp, #0x14]
cmp w9, #0
cset w9, eq
orr w8, w23, w8
ldr w10, [sp, #0x1c]
and w20, w10, w8
ldr w10, [sp, #0x80]
orr w10, w25, w10
cmp w10, #0
cset w10, ne
orr w10, w8, w10
and w26, w9, w10
ldr w9, [sp, #0x18]
cbnz w9, L_n51_audio_code_fffffff008637434
mov x9, x27
cbz w8, L_n51_audio_code_fffffff008637464
ldrb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(19)]
cbz w8, L_n51_audio_code_fffffff00863743c
mov w27, #0
mov w9, #1
b L_n51_audio_code_fffffff008637464
L_n51_audio_code_fffffff008637420:
sub x9, x29, #0x70
mov w10, #1
strb w10, [x9, x8]
cbnz w25, L_n51_audio_code_fffffff008637388
b L_n51_audio_code_fffffff0086373a0
L_n51_audio_code_fffffff008637434:
mov x9, x27
b L_n51_audio_code_fffffff008637464
L_n51_audio_code_fffffff00863743c:
ldrb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(112)]
cbz w8, L_n51_audio_code_fffffff00863745c
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
mov x1, #0
mov x2, #0
bl _n51_audio_import_fffffff00863d42c
mov x27, x0
b L_n51_audio_code_fffffff008637460
L_n51_audio_code_fffffff00863745c:
mov w27, #0
L_n51_audio_code_fffffff008637460:
mov w9, #0
L_n51_audio_code_fffffff008637464:
ldr w8, [sp, #0x2c]
cmp w8, #0
cset w8, eq
stur w20, [x29, #-0x88]
str w9, [sp, #0x98]
orr w9, w20, w9
orr w22, w8, w26
ldr w8, [sp, #0x74]
eor w8, w8, #1
orr w8, w9, w8
orr w8, w22, w8
eor w8, w8, #1
str w9, [sp, #0x90]
orr w8, w9, w8
stur w8, [x29, #-0x7c]
tst w8, #1
mov w8, #8
csel w3, wzr, w8, ne
ldr x8, [x19]
// 0xfffffff0086374b0: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x243
mov w2, #8
mov x0, x19
blr x8
cmp w23, #0
mov w8, #-0x80
csel w8, wzr, w8, ne
ldr w9, [sp, #0x20]
cmp w9, #0
mov w9, #0x40
csel w9, wzr, w9, ne
orr w8, w8, w9
ldr x9, [x19]
// 0xfffffff0086374e8: Codec virtual slot 336 -> 340
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_336]
and w3, w8, #0xc0
mov w1, #0x10
mov w2, #0xc0
mov x0, x19
blr x9
ldp w8, w9, [sp, #0x4c]
lsl w8, w8, #4
bfi w8, w9, #5, #2
mov w20, #0x50
eor w3, w8, w20
ldr x8, [x19]
// 0xfffffff008637518: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x13
mov w2, #0x50
mov x0, x19
blr x8
ldp w8, w9, [sp, #0x54]
lsl w8, w8, #4
bfi w8, w9, #5, #2
eor w3, w8, w20
ldr x8, [x19]
// 0xfffffff008637540: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x2e
mov w2, #0x50
mov x0, x19
blr x8
mov w21, #0x3f
mov w28, #0x3f
cbz w23, L_n51_audio_code_fffffff0086375a8
ldr x8, [x19]
// 0xfffffff008637564: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x130
mov w2, #0
mov x0, x19
blr x8
cbz w0, L_n51_audio_code_fffffff008637584
mov w28, #0x3f
b L_n51_audio_code_fffffff0086375a8
L_n51_audio_code_fffffff008637584:
ldr x8, [x19]
// 0xfffffff008637588: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x131
mov w2, #0
mov x0, x19
blr x8
mov w8, #0x3e
sub w8, w8, w0
and w28, w8, #0x3f
L_n51_audio_code_fffffff0086375a8:
tst w24, #0xff
csel w23, wzr, w21, ne
ldur w8, [x29, #-0x7c]
tst w8, #1
csel w20, w28, w21, ne
csel w21, w23, w21, ne
ldr x8, [x19]
// 0xfffffff0086375c4: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x123
mov x2, x20
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086375dc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x124
mov x2, x21
mov x0, x19
blr x8
orr w2, w20, #0x40
ldr x8, [x19]
// 0xfffffff0086375f8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x128
mov x0, x19
blr x8
orr w2, w21, #0x40
ldr x8, [x19]
// 0xfffffff008637610: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x129
mov x0, x19
blr x8
ldr w8, [sp, #0x2c]
cbnz w8, L_n51_audio_code_fffffff008637668
cbz w25, L_n51_audio_code_fffffff00863764c
ldr x8, [x19]
// 0xfffffff008637630: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x187
mov w2, #0
mov x0, x19
blr x8
add w8, w0, #0x50
b L_n51_audio_code_fffffff008637650
L_n51_audio_code_fffffff00863764c:
mov w8, #0x3f
L_n51_audio_code_fffffff008637650:
ldr x9, [x19]
// 0xfffffff008637654: Codec virtual slot 332 -> 336
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w2, w8, #0xff
mov w1, #0x131
mov x0, x19
blr x9
L_n51_audio_code_fffffff008637668:
stur w25, [x29, #-0x90]
orr w8, w28, #0x80
cmp w22, #0
mov w9, #-0x41
csel w8, w8, w9, ne
ldr x10, [x19]
// 0xfffffff008637680: Codec virtual slot 332 -> 336
ldr x10, [x10, #N51_AUDIO_CODEC_SLOT_332]
and w20, w8, #0xff
orr w8, w23, #0x80
csel w21, w8, w9, ne
mov w1, #0x12d
mov x2, x20
mov x0, x19
blr x10
ldr x8, [x19]
// 0xfffffff0086376a4: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w21, w21, #0xff
mov w1, #0x12e
mov x2, x21
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086376c0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x132
mov x2, x20
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086376d8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x133
mov x2, x21
mov x0, x19
blr x8
ldur w8, [x29, #-0x94]
cmp w8, #0
mov w21, #0x3f
csel w20, w28, w21, ne
csel w22, w23, w21, ne
cmp w8, #1
cset w24, eq
mov x2, x20
bfi w2, w24, #7, #1
ldr x8, [x19]
// 0xfffffff008637714: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w9, #0x40
mov w10, #0x80
csel w25, w10, w9, eq
mov w1, #0x10f
mov x0, x19
blr x8
mov x2, x22
bfi w2, w24, #7, #1
ldr x8, [x19]
// 0xfffffff00863773c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x110
mov x0, x19
blr x8
orr w2, w20, w25
ldr x8, [x19]
// 0xfffffff008637754: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x114
mov x0, x19
blr x8
orr w2, w25, w22
ldr x8, [x19]
// 0xfffffff00863776c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x115
mov x0, x19
blr x8
cmp w27, #0
csel w20, w28, w21, ne
csel w21, w23, w21, ne
ldr x8, [x19]
// 0xfffffff00863778c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x119
mov x2, x20
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086377a4: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x11a
mov x2, x21
mov x0, x19
blr x8
orr w2, w20, #0x40
ldr x8, [x19]
// 0xfffffff0086377c0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x11e
mov x0, x19
blr x8
orr w2, w21, #0x40
ldr x8, [x19]
// 0xfffffff0086377d8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x11f
mov x0, x19
blr x8
ldrb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(112)]
cbz w8, L_n51_audio_code_fffffff008637888
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
sub x1, x29, #0x74
sub x2, x29, #0x75
bl _n51_audio_import_fffffff00863d42c
cbz w0, L_n51_audio_code_fffffff008637888
cbz w27, L_n51_audio_code_fffffff00863786c
ldurb w8, [x29, #-0x74]
add w1, w8, #0x137
ldr x8, [x19]
// 0xfffffff008637814: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w2, #0x28
mov x0, x19
blr x8
ldurb w8, [x29, #-0x75]
add w1, w8, #0x137
ldr x8, [x19]
// 0xfffffff008637830: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w2, #0x2c
mov x0, x19
blr x8
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
bl _n51_audio_code_fffffff00863db58
tbnz w0, #0, L_n51_audio_code_fffffff008637888
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
ldr x8, [x0]
// 0xfffffff008637854: Bus virtual slot 194 -> 195
ldr x8, [x8, #1560]
mov w1, #0x18
mov w2, #0xa0
movk w2, #1, lsl #16
blr x8
b L_n51_audio_code_fffffff008637888
L_n51_audio_code_fffffff00863786c:
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
bl _n51_audio_code_fffffff00863db58
cbz w0, L_n51_audio_code_fffffff008637888
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(128)]
ldr x8, [x0]
// 0xfffffff008637880: Bus virtual slot 195 -> 196
ldr x8, [x8, #1568]
blr x8
L_n51_audio_code_fffffff008637888:
ldr x8, [x19]
// 0xfffffff00863788c: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x188
mov w2, #1
mov x0, x19
blr x8
cmp w0, #0
mov w8, #-0x80
csel w20, wzr, w8, eq
ldr w8, [sp, #0x7c]
and w22, w8, #0xff
mov w21, #0xc4
bics wzr, w21, w22
b.eq L_n51_audio_code_fffffff0086378d8
ldr x8, [x19]
// 0xfffffff0086378c4: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w2, w20, #0xff
mov w1, #0x234
mov x0, x19
blr x8
L_n51_audio_code_fffffff0086378d8:
ldr w8, [sp, #0x3c]
and w27, w8, #0xff
bics wzr, w21, w27
ldur w25, [x29, #-0x90]
b.eq L_n51_audio_code_fffffff008637904
ldr x8, [x19]
// 0xfffffff0086378f0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w2, w20, #0xff
mov w1, #0x235
mov x0, x19
blr x8
L_n51_audio_code_fffffff008637904:
mov x8, #0
mov w23, #0
mov w28, #0
sub x9, x29, #0x70
mov w10, #8
mov w11, #4
mov w12, #1
L_n51_audio_code_fffffff008637920:
ldrb w13, [x9]
cbz w13, L_n51_audio_code_fffffff0086379a0
add x14, x19, x8
ldrsh w13, [x14, #N51_AUDIO_CODEC_PRIVATE(68)]
cmp w13, #4
b.eq L_n51_audio_code_fffffff008637984
cmp w13, #3
b.eq L_n51_audio_code_fffffff00863796c
cmp w13, #1
b.ne L_n51_audio_code_fffffff0086379a0
and w13, w28, #0xfffffffc
add x14, x19, x8
ldrsh w14, [x14, #N51_AUDIO_CODEC_PRIVATE(70)]
cmp w14, #0x8ca
cinc w15, w12, ge
cmp w14, #1
csel w14, wzr, w15, lt
orr w28, w14, w13
b L_n51_audio_code_fffffff0086379a0
L_n51_audio_code_fffffff00863796c:
and w13, w23, #0xfffffffc
add x14, x19, x8
ldrsh w14, [x14, #N51_AUDIO_CODEC_PRIVATE(70)]
cmp w14, #0x8ca
cinc w15, w12, ge
b L_n51_audio_code_fffffff008637994
L_n51_audio_code_fffffff008637984:
and w13, w23, #0xfffffff3
ldrsh w14, [x14, #N51_AUDIO_CODEC_PRIVATE(70)]
cmp w14, #0x8ca
csel w15, w11, w10, lt
L_n51_audio_code_fffffff008637994:
cmp w14, #1
csel w14, wzr, w15, lt
orr w23, w14, w13
L_n51_audio_code_fffffff0086379a0:
add x9, x9, #1
add x8, x8, #4
cmp x8, #0x2c
b.ne L_n51_audio_code_fffffff008637920
ldr x8, [x19]
// 0xfffffff0086379b4: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0xe
mov x0, x19
blr x8
mov x20, x0
ldr x8, [x19]
// 0xfffffff0086379cc: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0xf
mov x0, x19
blr x8
mov x21, x0
and w8, w28, #3
and w9, w23, #0xf
orr w8, w9, w8
cbz w8, L_n51_audio_code_fffffff008637a04
add x2, x19, #N51_AUDIO_CODEC_PRIVATE(160)
mov w0, #0x32
mov w1, #0x4240
movk w1, #0xf, lsl #16
bl _n51_audio_import_fffffff0075dca88
L_n51_audio_code_fffffff008637a04:
eor w8, w20, w28
and w8, w8, #3
and w9, w20, #3
cmp w9, #0
ccmp w8, #0, #4, ne
b.ne L_n51_audio_code_fffffff008637a34
eor w8, w21, w23
and w8, w8, #0xf
and w9, w21, #0xf
cmp w9, #0
ccmp w8, #0, #4, ne
b.eq L_n51_audio_code_fffffff008637a3c
L_n51_audio_code_fffffff008637a34:
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(160)]
bl _n51_audio_import_fffffff0075dc710
L_n51_audio_code_fffffff008637a3c:
ldr x8, [x19]
// 0xfffffff008637a40: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
and w3, w28, #0xff
mov w1, #0xe
mov w2, #3
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637a5c: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
and w3, w23, #0xff
mov w1, #0xf
mov w2, #0xf
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637a78: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
ldr w9, [sp, #0x7c]
and w2, w9, #0xff
mov w1, #0x203
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637a94: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
ldr w9, [sp, #0x24]
and w2, w9, #0xff
mov w1, #0x204
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637ab0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
ldr w9, [sp, #0x78]
and w2, w9, #0xff
mov w1, #0x205
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637acc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
ldr w9, [sp, #0x3c]
and w2, w9, #0xff
mov w1, #0x217
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637ae8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
ldr w9, [sp, #0x28]
and w2, w9, #0xff
mov w1, #0x218
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637b04: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
ldr w9, [sp, #0x38]
and w2, w9, #0xff
mov w1, #0x219
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637b20: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x170
mov w2, #0
mov x0, x19
blr x8
and w8, w0, #0xffff
cmp w8, #0x34
b.lo L_n51_audio_code_fffffff008637b4c
sub w8, w0, #0x28
mov w9, #0x80
b L_n51_audio_code_fffffff008637b60
L_n51_audio_code_fffffff008637b4c:
sub w9, w0, #0x14
cmp w8, #0x1f
cset w10, hi
csel w8, w9, w0, hi
lsl w9, w10, #6
L_n51_audio_code_fffffff008637b60:
add w8, w8, #0x34
and w8, w8, #0x3f
orr w21, w8, w9
ldr x8, [x19]
// 0xfffffff008637b70: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x16f
mov w2, #1
mov x0, x19
blr x8
cmp w0, #0
mov w8, #-0x80
csel w20, wzr, w8, eq
mov w8, #0x44
bics wzr, w8, w22
b.eq L_n51_audio_code_fffffff008637bcc
ldr x8, [x19]
// 0xfffffff008637ba0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x206
mov x2, x21
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637bb8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w2, w20, #0xff
mov w1, #0x208
mov x0, x19
blr x8
L_n51_audio_code_fffffff008637bcc:
mov w8, #0x84
bics wzr, w8, w22
b.eq L_n51_audio_code_fffffff008637c08
ldr x8, [x19]
// 0xfffffff008637bdc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x207
mov x2, x21
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637bf4: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w2, w20, #0xff
mov w1, #0x209
mov x0, x19
blr x8
L_n51_audio_code_fffffff008637c08:
mov w8, #0x44
bics wzr, w8, w27
ldur w22, [x29, #-0x88]
b.eq L_n51_audio_code_fffffff008637c48
ldr x8, [x19]
// 0xfffffff008637c1c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x21a
mov x2, x21
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637c34: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w2, w20, #0xff
mov w1, #0x21c
mov x0, x19
blr x8
L_n51_audio_code_fffffff008637c48:
mov w8, #0x84
bics wzr, w8, w27
b.eq L_n51_audio_code_fffffff008637c84
ldr x8, [x19]
// 0xfffffff008637c58: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x21b
mov x2, x21
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637c70: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w2, w20, #0xff
mov w1, #0x21d
mov x0, x19
blr x8
L_n51_audio_code_fffffff008637c84:
ldr x8, [x19]
// 0xfffffff008637c88: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x301
mov x0, x19
blr x8
mov w8, #0xb3
and w8, w0, w8
cmp w25, #0
mov w9, #4
csel w9, wzr, w9, ne
ldr w10, [sp, #0x60]
tst w10, #1
mov w10, #8
csel w10, wzr, w10, ne
ldr w11, [sp, #0x84]
tst w11, #1
mov w11, #0x40
csel w11, wzr, w11, ne
orr w10, w10, w11
orr w9, w10, w9
orr w2, w9, w8
ldr x8, [x19]
// 0xfffffff008637cdc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x301
mov x0, x19
blr x8
cbz w25, L_n51_audio_code_fffffff008637dac
ldr x8, [x19]
// 0xfffffff008637cf4: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x187
mov w2, #0
mov x0, x19
blr x8
mov x20, x0
cbz w26, L_n51_audio_code_fffffff008637d30
lsl w8, w20, #1
sub w8, w8, #0x58
ldr x9, [x19]
// 0xfffffff008637d1c: Codec virtual slot 332 -> 336
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w2, w8, #0xfe
mov w1, #0x337
mov x0, x19
blr x9
L_n51_audio_code_fffffff008637d30:
mov w8, #0x2c
sub w21, w8, w20
ldr w8, [sp, #0x90]
cbz w8, L_n51_audio_code_fffffff008637d74
ldr x8, [x19]
// 0xfffffff008637d44: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w20, w21, #0xff
mov w1, #0x122
mov x2, x20
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637d60: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x127
mov x2, x20
mov x0, x19
blr x8
L_n51_audio_code_fffffff008637d74:
ldr w8, [sp, #0x2c]
cbnz w8, L_n51_audio_code_fffffff008637d94
ldr x8, [x19]
// 0xfffffff008637d80: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
and w2, w21, #0xff
mov w1, #0x131
mov x0, x19
blr x8
L_n51_audio_code_fffffff008637d94:
ldr x8, [x19]
// 0xfffffff008637d98: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x54
mov w2, #2
mov w3, #0
b L_n51_audio_code_fffffff008637e08
L_n51_audio_code_fffffff008637dac:
ldr x8, [x19]
// 0xfffffff008637db0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x122
mov w2, #0x3f
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637dc8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x127
mov w2, #0x3f
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637de0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x131
mov w2, #0x3f
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008637df8: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x54
mov w2, #2
mov w3, #2
L_n51_audio_code_fffffff008637e08:
mov x0, x19
blr x8
ldr w8, [sp, #0x70]
tbz w8, #0, L_n51_audio_code_fffffff008637e34
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
bl _n51_audio_import_fffffff007f1d7f8
and w8, w0, #3
cmp w8, #2
mov w8, #0x30
csel w3, w8, wzr, eq
b L_n51_audio_code_fffffff008637e38
L_n51_audio_code_fffffff008637e34:
mov w3, #0
L_n51_audio_code_fffffff008637e38:
ldr x8, [x19]
// 0xfffffff008637e3c: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x218
mov w2, #0x30
mov x0, x19
blr x8
ldur w8, [x29, #-0x7c]
tst w8, #1
mov w8, #0x19
csel w2, wzr, w8, ne
ldr x8, [x19]
// 0xfffffff008637e64: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x244
mov x0, x19
blr x8
mov x1, x22
mov x0, x19
bl _n51_audio_code_fffffff0086393f8
ldr w23, [sp, #0x98]
mov x1, x23
mov x0, x19
bl _n51_audio_code_fffffff00863951c
mov x1, x26
mov x0, x19
bl _n51_audio_code_fffffff0086395d0
ldr w8, [sp, #0x2c]
cmp w8, #0
cset w1, eq
mov w8, #0x40
csel w20, wzr, w8, eq
mov x0, x19
bl _n51_audio_code_fffffff008639668
ldr w8, [sp, #0x74]
tst w8, #1
mov w8, #-0x80
csel w8, w8, wzr, ne
cmp w22, #0
mov w21, #0x20
csel w9, wzr, w21, ne
orr w8, w8, w9
cmp w23, #0
mov w9, #8
csel w9, wzr, w9, ne
orr w8, w8, w9
ldr x9, [x19]
// 0xfffffff008637eec: Codec virtual slot 336 -> 340
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_336]
and w3, w8, #0xf8
mov w1, #0x242
mov w2, #0xa8
mov x0, x19
blr x9
cmp w26, #0
csel w8, wzr, w21, ne
orr w3, w8, w20
ldr x8, [x19]
// 0xfffffff008637f14: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x24f
mov w2, #0x60
mov x0, x19
blr x8
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
ldr x8, [x0]
// 0xfffffff008637f30: Mikey virtual slot 275 -> 279
ldr x8, [x8, #N51_AUDIO_MIKEY_SLOT_275]
mov x1, x22
blr x8
cbz w26, L_n51_audio_code_fffffff008637f78
ldr x8, [x19]
// 0xfffffff008637f44: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x18a
mov w2, #0
mov x0, x19
blr x8
cmp w0, #0
cset w3, eq
ldr x8, [x19]
// 0xfffffff008637f64: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x251
mov w2, #3
mov x0, x19
blr x8
L_n51_audio_code_fffffff008637f78:
ldur x8, [x29, #-0x60]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff008637fb4
mov w0, #0
ldp x29, x30, [sp, #0x130]
ldp x20, x19, [sp, #0x120]
ldp x22, x21, [sp, #0x110]
ldp x24, x23, [sp, #0x100]
ldp x26, x25, [sp, #0xf0]
ldp x28, x27, [sp, #0xe0]
add sp, sp, #0x140
ret 
L_n51_audio_code_fffffff008637fb4:
bl _n51_audio_import_fffffff0075a84d0
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff008637fb8:
.long L_n51_audio_code_fffffff008636604 - L_n51_audio_code_fffffff008637fb8
.long L_n51_audio_code_fffffff008636548 - L_n51_audio_code_fffffff008637fb8
.long L_n51_audio_code_fffffff0086365c8 - L_n51_audio_code_fffffff008637fb8
.long L_n51_audio_code_fffffff0086365d0 - L_n51_audio_code_fffffff008637fb8
.long L_n51_audio_code_fffffff0086365d8 - L_n51_audio_code_fffffff008637fb8
.long L_n51_audio_code_fffffff0086365e0 - L_n51_audio_code_fffffff008637fb8
.long L_n51_audio_code_fffffff0086365e8 - L_n51_audio_code_fffffff008637fb8
.long L_n51_audio_code_fffffff0086365f0 - L_n51_audio_code_fffffff008637fb8
.long L_n51_audio_code_fffffff0086365f8 - L_n51_audio_code_fffffff008637fb8
.section __TEXT,__text,regular,pure_instructions
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff008637fdc:
.long L_n51_audio_code_fffffff008636788 - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff008636788 - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff008636888 - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff0086367dc - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff0086367f8 - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff0086367dc - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff0086367f8 - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff008636814 - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff008636814 - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff008636828 - L_n51_audio_code_fffffff008637fdc
.long L_n51_audio_code_fffffff008636828 - L_n51_audio_code_fffffff008637fdc
.section __TEXT,__text,regular,pure_instructions
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff008638008:
.long L_n51_audio_code_fffffff00863686c - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff0086368bc - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff008636c18 - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff0086368e4 - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff0086368fc - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff00863691c - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff008636948 - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff008636964 - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff008636978 - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff00863698c - L_n51_audio_code_fffffff008638008
.long L_n51_audio_code_fffffff0086369a0 - L_n51_audio_code_fffffff008638008
.section __TEXT,__text,regular,pure_instructions
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff008638034:
.long L_n51_audio_code_fffffff008636c18 - L_n51_audio_code_fffffff008638034
.long L_n51_audio_code_fffffff008636be8 - L_n51_audio_code_fffffff008638034
.long L_n51_audio_code_fffffff00863679c - L_n51_audio_code_fffffff008638034
.long L_n51_audio_code_fffffff0086367a4 - L_n51_audio_code_fffffff008638034
.long L_n51_audio_code_fffffff0086367ac - L_n51_audio_code_fffffff008638034
.long L_n51_audio_code_fffffff0086367b4 - L_n51_audio_code_fffffff008638034
.long L_n51_audio_code_fffffff0086367bc - L_n51_audio_code_fffffff008638034
.long L_n51_audio_code_fffffff0086367c4 - L_n51_audio_code_fffffff008638034
.long L_n51_audio_code_fffffff0086367cc - L_n51_audio_code_fffffff008638034
.long L_n51_audio_code_fffffff0086367d4 - L_n51_audio_code_fffffff008638034
.section __TEXT,__text,regular,pure_instructions
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff00863805c:
.long L_n51_audio_code_fffffff008636d28 - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636d28 - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636dc4 - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636d3c - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636d58 - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636d3c - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636d58 - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636d78 - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636d78 - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636d9c - L_n51_audio_code_fffffff00863805c
.long L_n51_audio_code_fffffff008636d9c - L_n51_audio_code_fffffff00863805c
.section __TEXT,__text,regular,pure_instructions
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff008638088:
.long L_n51_audio_code_fffffff008636e5c - L_n51_audio_code_fffffff008638088
.long L_n51_audio_code_fffffff008636e7c - L_n51_audio_code_fffffff008638088
.long L_n51_audio_code_fffffff008637044 - L_n51_audio_code_fffffff008638088
.long L_n51_audio_code_fffffff008636eac - L_n51_audio_code_fffffff008638088
.long L_n51_audio_code_fffffff008636ec8 - L_n51_audio_code_fffffff008638088
.long L_n51_audio_code_fffffff008636eec - L_n51_audio_code_fffffff008638088
.long L_n51_audio_code_fffffff008636f1c - L_n51_audio_code_fffffff008638088
.section __TEXT,__text,regular,pure_instructions
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff0086380a4:
.long L_n51_audio_code_fffffff008637274 - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff008637274 - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff008637244 - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff008637234 - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff00863723c - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff008637234 - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff00863723c - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff008637274 - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff008637244 - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff008637234 - L_n51_audio_code_fffffff0086380a4
.long L_n51_audio_code_fffffff00863723c - L_n51_audio_code_fffffff0086380a4
.section __TEXT,__text,regular,pure_instructions
.globl _n51_audio_code_fffffff0086380d0
_n51_audio_code_fffffff0086380d0:
sub sp, sp, #0x30
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
cbz w1, L_n51_audio_code_fffffff008638220
mov x20, x2
mov x19, x0
ldr x0, [x0, #N51_AUDIO_CODEC_PRIVATE(160)]
bl _n51_audio_import_fffffff0075dc710
ldrb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(16)]
cbz w8, L_n51_audio_code_fffffff008638118
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(8)]
ldr x8, [x0]
// 0xfffffff008638104: Generic virtual slot 38 -> 39
ldr x8, [x8, #312]
blr x8
strb wzr, [x19, #N51_AUDIO_CODEC_PRIVATE(16)]
mov x0, x19
bl _n51_audio_code_fffffff008635ef4
L_n51_audio_code_fffffff008638118:
ldr x8, [x19]
// 0xfffffff00863811c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x246
mov w2, #0x40
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008638134: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x247
mov w2, #0x40
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff00863814c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x248
mov w2, #0x40
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008638164: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x249
mov w2, #0x40
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff00863817c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x244
mov w2, #0x19
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008638194: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x245
mov w2, #0x19
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086381ac: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x252
mov w2, #0x19
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086381c4: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x253
mov w2, #0x19
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086381dc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x242
mov w2, #0x28
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086381f4: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x24f
mov w2, #0x60
mov x0, x19
blr x8
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
cbz w20, L_n51_audio_code_fffffff00863822c
ldr x8, [x0]
// 0xfffffff008638214: Mikey virtual slot 229 -> 233
ldr x8, [x8, #1864]
blr x8
b L_n51_audio_code_fffffff008638234
L_n51_audio_code_fffffff008638220:
mov w0, #0x2d8
movk w0, #0xe000, lsl #16
b L_n51_audio_code_fffffff008638368
L_n51_audio_code_fffffff00863822c:
mov w1, #0
bl _n51_audio_import_fffffff007f1da90
L_n51_audio_code_fffffff008638234:
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
bl _n51_audio_import_fffffff007f1e33c
ldr x8, [x19]
// 0xfffffff008638240: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #6
mov w2, #0x80
mov w3, #0x80
mov x0, x19
blr x8
mov w20, #-1
L_n51_audio_code_fffffff00863825c:
ldr x8, [x19]
// 0xfffffff008638260: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x4b
mov x0, x19
blr x8
sxtb w8, w0
tbnz w8, #0x1f, L_n51_audio_code_fffffff008638308
ldr x8, [x19]
// 0xfffffff00863827c: Codec virtual slot 267 -> 271
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_267]
mov w1, #0xa
mov x0, x19
blr x8
add w20, w20, #1
cmp w20, #0x63
b.lo L_n51_audio_code_fffffff00863825c
ldr x8, [x19]
// 0xfffffff00863829c: Codec virtual slot 60 -> 61
ldr x8, [x8, #488]
mov x0, x19
mov x1, #0
blr x8
ldr x8, [x19]
// 0xfffffff0086382b0: Codec virtual slot 60 -> 61
ldr x8, [x8, #488]
mov x0, x19
mov x1, #0
blr x8
str x0, [sp]
nop
adrp x0, _n51_audio_import_fffffff007004000@GOTPAGE
ldr x0, [x0, _n51_audio_import_fffffff007004000@GOTPAGEOFF]
nop
adrp x1, _n51_audio_import_fffffff0088dc95c@GOTPAGE
ldr x1, [x1, _n51_audio_import_fffffff0088dc95c@GOTPAGEOFF]
nop
adrp x3, _n51_audio_data_fffffff0073ce87f@PAGE
add x3, x3, _n51_audio_data_fffffff0073ce87f@PAGEOFF
mov w2, #0x10
bl _n51_audio_import_fffffff007c14990
ldr x8, [x19]
// 0xfffffff0086382e8: Codec virtual slot 60 -> 61
ldr x8, [x8, #488]
mov x0, x19
mov x1, #0
blr x8
str x0, [sp]
nop
adrp x0, _n51_audio_data_fffffff007362870@PAGE
add x0, x0, _n51_audio_data_fffffff007362870@PAGEOFF
bl _n51_audio_import_fffffff007c242e0
L_n51_audio_code_fffffff008638308:
ldr x8, [x19]
// 0xfffffff00863830c: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #6
mov w2, #0x40
mov w3, #0x40
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008638328: Codec virtual slot 267 -> 271
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_267]
mov w1, #0xa
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff00863833c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x9901
mov w2, #0xa5
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008638354: Codec virtual slot 262 -> 266
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_262]
mov w1, #0
mov x0, x19
blr x8
mov w0, #0
L_n51_audio_code_fffffff008638368:
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
add sp, sp, #0x30
ret 
.globl _n51_audio_code_fffffff008638378
_n51_audio_code_fffffff008638378:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
ldr x8, [x0]
// 0xfffffff00863838c: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x201
blr x8
ldr x8, [x19]
// 0xfffffff00863839c: Codec virtual slot 332 -> 336
ldr x3, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w8, #0x5f
and w2, w0, w8
mov w1, #0x201
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x3
.globl _n51_audio_code_fffffff0086383bc
_n51_audio_code_fffffff0086383bc:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
ldr x8, [x0]
// 0xfffffff0086383d0: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x201
blr x8
mov w8, #0xa0
orr w2, w0, w8
ldr x8, [x19]
// 0xfffffff0086383e8: Codec virtual slot 332 -> 336
ldr x3, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x201
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x3
.globl _n51_audio_code_fffffff008638400
_n51_audio_code_fffffff008638400:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x20, x1
mov x19, x0
ldr x8, [x0]
// 0xfffffff008638418: Codec virtual slot 337 -> 341
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_337]
blr x8
tbnz w20, #0, L_n51_audio_code_fffffff00863842c
mov x0, x19
bl _n51_audio_code_fffffff008638454
L_n51_audio_code_fffffff00863842c:
mov x0, x19
bl _n51_audio_code_fffffff008635ef4
ldr x8, [x19]
// 0xfffffff008638438: Codec virtual slot 338 -> 342
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_338]
mov x0, x19
blr x8
mov w0, #0
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff008638454
_n51_audio_code_fffffff008638454:
sub sp, sp, #0x30
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
strb wzr, [sp, #0xf]
ldr w8, [x0, #N51_AUDIO_CODEC_PRIVATE(0)]
cbz w8, L_n51_audio_code_fffffff0086384b4
mov x19, x0
ldrb w8, [x0, #N51_AUDIO_CODEC_PRIVATE(16)]
cbnz w8, L_n51_audio_code_fffffff0086384b4
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
ldr x8, [x0]
// 0xfffffff008638484: Mikey virtual slot 208 -> 211
ldr x8, [x8, #1688]
add x1, sp, #0xf
blr x8
ldrb w8, [sp, #0xf]
cbz w8, L_n51_audio_code_fffffff0086384b4
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(8)]
ldr w1, [x19, #N51_AUDIO_CODEC_PRIVATE(0)]
ldr x8, [x0]
// 0xfffffff0086384a4: Generic virtual slot 29 -> 30
ldr x8, [x8, #240]
blr x8
mov w8, #1
strb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(16)]
L_n51_audio_code_fffffff0086384b4:
mov w0, #0
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
add sp, sp, #0x30
ret 
.globl _n51_audio_code_fffffff0086384c8
_n51_audio_code_fffffff0086384c8:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x20, x1
mov x19, x0
ldr x8, [x0]
// 0xfffffff0086384e4: Codec virtual slot 337 -> 341
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_337]
blr x8
ldr x8, [x19]
// 0xfffffff0086384f0: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x242
mov x0, x19
blr x8
tbz w0, #5, L_n51_audio_code_fffffff00863852c
mov x21, x0
ldr x0, [x19, #N51_AUDIO_CODEC_PRIVATE(152)]
bl _n51_audio_import_fffffff007f1d7f8
and w2, w21, #0xfe
bfxil w2, w0, #0xa, #1
ldr x8, [x19]
// 0xfffffff00863851c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x242
mov x0, x19
blr x8
L_n51_audio_code_fffffff00863852c:
tbnz w20, #0, L_n51_audio_code_fffffff008638538
mov x0, x19
bl _n51_audio_code_fffffff008638454
L_n51_audio_code_fffffff008638538:
mov x0, x19
bl _n51_audio_code_fffffff008635ef4
ldr x8, [x19]
// 0xfffffff008638544: Codec virtual slot 338 -> 342
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_338]
mov x0, x19
blr x8
mov w0, #0
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
.globl _n51_audio_code_fffffff008638564
_n51_audio_code_fffffff008638564:
nop
adrp x0, _n51_audio_data_fffffff007157d48@PAGE
add x0, x0, _n51_audio_data_fffffff007157d48@PAGEOFF
ret 
.globl _n51_audio_code_fffffff008638570
_n51_audio_code_fffffff008638570:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x1
mov x20, x0
ldr x8, [x0]
// 0xfffffff008638588: Codec virtual slot 190 -> 194
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_190]
// Adapt the donor control ID to the selected audio engine.
mov w2, #N51_AUDIO_BLOCK_BASE
mov w3, #0x6f6b
movk w3, #0x626c, lsl #16
mov w4, #0x7162
movk w4, #0x7365, lsl #16
mov w5, #0x7275
movk w5, #0x7074, lsl #16
mov w6, #0
blr x8
mov x0, x20
mov x1, x19
bl _n51_audio_code_fffffff008638630
ldr x8, [x20]
// 0xfffffff0086385c0: Codec virtual slot 190 -> 194
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_190]
mov w9, #0x656d
movk w9, #0x7472, lsl #16
add w4, w9, #0xcf6
mov w2, #0x18a
mov w3, #0x676c
movk w3, #0x746f, lsl #16
mov w5, #0x7275
movk w5, #0x7074, lsl #16
mov w6, #0
mov x0, x20
mov x1, x19
blr x8
ldr x8, [x20]
// 0xfffffff0086385f8: Codec virtual slot 190 -> 194
ldr x7, [x8, #N51_AUDIO_CODEC_SLOT_190]
mov w2, #0x189
mov w3, #0x766c
movk w3, #0x6c65, lsl #16
mov w4, #0x656d
movk w4, #0x7472, lsl #16
mov w5, #0x7275
movk w5, #0x7074, lsl #16
mov w6, #0
mov x0, x20
mov x1, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x7
.globl _n51_audio_code_fffffff008638630
_n51_audio_code_fffffff008638630:
sub sp, sp, #0xd0
stp x24, x23, [sp, #0x90]
stp x22, x21, [sp, #0xa0]
stp x20, x19, [sp, #0xb0]
stp x29, x30, [sp, #0xc0]
add x29, sp, #0xc0
mov x19, x1
nop
nop 
adrp x8, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x8, [x8]
stur x8, [x29, #-0x38]
ldr x8, [x0]
// 0xfffffff008638660: Codec virtual slot 335 -> 339
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_335]
add x21, sp, #0x15
mov w1, #0x301
mov w4, #1
add x2, sp, #0x15
mov w3, #0x73
blr x8
nop
adrp x22, _n51_audio_data_fffffff00890e230@PAGE
add x22, x22, _n51_audio_data_fffffff00890e230@PAGEOFF
mov x23, #-0xdf
L_n51_audio_code_fffffff008638688:
ldrh w8, [x22, #4]
add x8, x21, x8
sub x8, x8, #0x301
ldrb w9, [x8]
ldrb w8, [x22, #6]
and w10, w8, w9
rbit w9, w8
clz w9, w9
lsr w5, w10, w9
ldr w2, [x22]
sub w10, w8, #1
tst w8, w10
b.eq L_n51_audio_code_fffffff008638700
lsr w7, w8, w9
// Adapt the donor control ID to the selected audio engine.
add w0, w23, #(N51_AUDIO_CUSTOM_BASE + 223)
str xzr, [sp, #8]
str wzr, [sp, #4]
mov w1, #0x6472
movk w1, #0x736c, lsl #16
mov w3, #0x7275
movk w3, #0x7074, lsl #16
strb wzr, [sp]
mov w4, #0
mov w6, #0
bl _n51_audio_code_fffffff007ef703c
mov x20, x0
ldr w1, [x22]
add w2, w1, #1
bl _n51_audio_code_fffffff007ef7620
b L_n51_audio_code_fffffff00863873c
L_n51_audio_code_fffffff008638700:
cmp w5, #0
cset w5, ne
// Adapt the donor control ID to the selected audio engine.
add w0, w23, #(N51_AUDIO_CUSTOM_BASE + 223)
str xzr, [sp]
mov w1, #0x676c
movk w1, #0x746f, lsl #16
mov w3, #0x7275
movk w3, #0x7074, lsl #16
mov w4, #0
mov w6, #0
mov w7, #0
bl _n51_audio_code_fffffff007ef72fc
mov x20, x0
ldr w1, [x22]
bl _n51_audio_code_fffffff007ef7ac8
L_n51_audio_code_fffffff00863873c:
ldr x8, [x19]
// 0xfffffff008638740: Generic virtual slot 28 -> 29
ldr x8, [x8, #232]
mov x0, x19
mov x1, x20
blr x8
ldr x8, [x20]
ldr x8, [x8, #0x28]
mov x0, x20
blr x8
add x22, x22, #8
adds x23, x23, #1
b.ne L_n51_audio_code_fffffff008638688
ldur x8, [x29, #-0x38]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff00863879c
ldp x29, x30, [sp, #0xc0]
ldp x20, x19, [sp, #0xb0]
ldp x22, x21, [sp, #0xa0]
ldp x24, x23, [sp, #0x90]
add sp, sp, #0xd0
ret 
L_n51_audio_code_fffffff00863879c:
bl _n51_audio_import_fffffff0075a84d0
.globl _n51_audio_code_fffffff0086387a0
_n51_audio_code_fffffff0086387a0:
cmp w1, #0x13
b.hi L_n51_audio_code_fffffff0086387c0
cbz w1, L_n51_audio_code_fffffff0086387c8
sub w8, w1, #1
nop
adrp x9, _n51_audio_data_fffffff007157c68@PAGE
add x9, x9, _n51_audio_data_fffffff007157c68@PAGEOFF
ldr x8, [x9, w8, uxtw #3]
b L_n51_audio_code_fffffff0086387cc
L_n51_audio_code_fffffff0086387c0:
mov w0, #0
ret 
L_n51_audio_code_fffffff0086387c8:
mov w8, #7
L_n51_audio_code_fffffff0086387cc:
str x8, [x2]
mov w0, #1
ret 
.globl _n51_audio_code_fffffff0086387d8
_n51_audio_code_fffffff0086387d8:
// Adapt the donor control ID to the selected audio engine.
cmp w1, #N51_AUDIO_BLOCK_BASE
mov w8, #0x98
csel x8, x8, xzr, eq
str x8, [x2]
mov w0, #1
ret 
.globl _n51_audio_code_fffffff0086387f0
_n51_audio_code_fffffff0086387f0:
// Adapt the donor control ID to the selected audio engine.
cmp w1, #N51_AUDIO_BLOCK_BASE
b.ne L_n51_audio_code_fffffff008638830
mov x8, #0
nop
adrp x9, _n51_audio_data_fffffff00701f2e8@PAGE
add x9, x9, _n51_audio_data_fffffff00701f2e8@PAGEOFF
ldr d0, [x9]
str d0, [x2]
nop
adrp x9, _n51_audio_data_fffffff00703ff50@PAGE
add x9, x9, _n51_audio_data_fffffff00703ff50@PAGEOFF
ldr q0, [x9]
L_n51_audio_code_fffffff008638810:
add x9, x2, x8
str wzr, [x9, #8]
str q0, [x9, #0x10]
stp xzr, xzr, [x9, #0x20]
add x8, x8, #0x30
str xzr, [x9, #0x30]
cmp x8, #0x90
b.ne L_n51_audio_code_fffffff008638810
L_n51_audio_code_fffffff008638830:
ret 
.globl _n51_audio_code_fffffff008638834
_n51_audio_code_fffffff008638834:
cmp w1, #1
b.ne L_n51_audio_code_fffffff008638868
stp x29, x30, [sp, #-0x10]!
mov x29, sp
ldr x8, [x0]
// 0xfffffff008638848: Codec virtual slot 219 -> 223
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_219]
mov w1, #0x171
blr x8
cmp w0, #2
ldp x29, x30, [sp], #0x10
b.hs L_n51_audio_code_fffffff008638868
mov w0, #1
ret 
L_n51_audio_code_fffffff008638868:
mov w0, #2
ret 
.globl _n51_audio_code_fffffff008638870
_n51_audio_code_fffffff008638870:
mov x8, #-0xa9de00000001
movk x8, #0, lsl #48
cmp x1, x8
b.le L_n51_audio_code_fffffff0086388bc
mov x8, #-0x830000000001
movk x8, #0, lsl #48
cmp x1, x8
b.le L_n51_audio_code_fffffff0086388ec
mov x8, #0x7d0000000000
cmp x1, x8
b.eq L_n51_audio_code_fffffff00863892c
mov x8, #0xac4400000000
cmp x1, x8
b.eq L_n51_audio_code_fffffff008638934
mov x8, #0xbb8000000000
cmp x1, x8
b.ne L_n51_audio_code_fffffff008638954
mov w3, #9
b L_n51_audio_code_fffffff008638958
L_n51_audio_code_fffffff0086388bc:
mov x8, #-0xd12000000001
movk x8, #0, lsl #48
cmp x1, x8
b.gt L_n51_audio_code_fffffff00863890c
mov x8, #0x1f4000000000
cmp x1, x8
b.eq L_n51_audio_code_fffffff00863893c
mov x8, #0x2b1100000000
cmp x1, x8
b.ne L_n51_audio_code_fffffff008638954
mov w3, #2
b L_n51_audio_code_fffffff008638958
L_n51_audio_code_fffffff0086388ec:
mov x8, #0x562200000000
cmp x1, x8
b.eq L_n51_audio_code_fffffff008638944
mov x8, #0x5dc000000000
cmp x1, x8
b.ne L_n51_audio_code_fffffff008638954
mov w3, #6
b L_n51_audio_code_fffffff008638958
L_n51_audio_code_fffffff00863890c:
mov x8, #0x2ee000000000
cmp x1, x8
b.eq L_n51_audio_code_fffffff00863894c
mov x8, #0x3e8000000000
cmp x1, x8
b.ne L_n51_audio_code_fffffff008638954
mov w3, #4
b L_n51_audio_code_fffffff008638958
L_n51_audio_code_fffffff00863892c:
mov w3, #7
b L_n51_audio_code_fffffff008638958
L_n51_audio_code_fffffff008638934:
mov w3, #8
b L_n51_audio_code_fffffff008638958
L_n51_audio_code_fffffff00863893c:
mov w3, #1
b L_n51_audio_code_fffffff008638958
L_n51_audio_code_fffffff008638944:
mov w3, #5
b L_n51_audio_code_fffffff008638958
L_n51_audio_code_fffffff00863894c:
mov w3, #3
b L_n51_audio_code_fffffff008638958
L_n51_audio_code_fffffff008638954:
mov w3, #0
L_n51_audio_code_fffffff008638958:
stp x29, x30, [sp, #-0x10]!
mov x29, sp
ldr x8, [x0]
// 0xfffffff008638964: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x12
mov w2, #0xf
blr x8
mov w0, #0
ldp x29, x30, [sp], #0x10
ret 
.globl _n51_audio_code_fffffff008638980
_n51_audio_code_fffffff008638980:
mov x8, x0
mov w0, #0
cmp w1, #0x16e
b.gt L_n51_audio_code_fffffff0086389c0
sub w9, w1, #0x130
cmp w9, #8
b.hi L_n51_audio_code_fffffff008638a00
adrp x10, L_n51_audio_code_fffffff008638a5c@PAGE
add x10, x10, L_n51_audio_code_fffffff008638a5c@PAGEOFF
nop 
ldrsw x9, [x10, x9, lsl #2]
add x9, x9, x10
br x9
L_n51_audio_code_fffffff0086389b0:
mov w9, #1
strb w9, [x2]
ldrb w8, [x8, #N51_AUDIO_CODEC_PRIVATE(18)]
b L_n51_audio_code_fffffff008638a38
L_n51_audio_code_fffffff0086389c0:
cmp w1, #0x187
b.gt L_n51_audio_code_fffffff0086389e8
sub w9, w1, #0x185
cmp w9, #2
b.lo L_n51_audio_code_fffffff0086389f8
cmp w1, #0x16f
b.ne L_n51_audio_code_fffffff008638a28
L_n51_audio_code_fffffff0086389dc:
strb wzr, [x2]
mov w0, #1
ret 
L_n51_audio_code_fffffff0086389e8:
cmp w1, #0x188
b.eq L_n51_audio_code_fffffff008638a44
cmp w1, #0x18a
b.ne L_n51_audio_code_fffffff008638a28
L_n51_audio_code_fffffff0086389f8:
strb wzr, [x2]
b L_n51_audio_code_fffffff008638a34
L_n51_audio_code_fffffff008638a00:
cmp w1, #0x13e
b.ne L_n51_audio_code_fffffff008638a28
mov w9, #1
strb w9, [x2]
ldrb w8, [x8, #N51_AUDIO_CODEC_PRIVATE(21)]
b L_n51_audio_code_fffffff008638a38
L_n51_audio_code_fffffff008638a18:
mov w0, #1
strb w0, [x2]
ldrb w9, [x8, #N51_AUDIO_CODEC_PRIVATE(19)]
cbz w9, L_n51_audio_code_fffffff008638a50
L_n51_audio_code_fffffff008638a28:
ret 
L_n51_audio_code_fffffff008638a2c:
mov w9, #1
strb w9, [x2]
L_n51_audio_code_fffffff008638a34:
ldrb w8, [x8, #N51_AUDIO_CODEC_PRIVATE(20)]
L_n51_audio_code_fffffff008638a38:
cmp w8, #0
L_n51_audio_code_fffffff008638a3c:
cset w0, ne
ret 
L_n51_audio_code_fffffff008638a44:
mov w0, #1
strb w0, [x2]
ret 
L_n51_audio_code_fffffff008638a50:
ldr x8, [x8, #N51_AUDIO_CODEC_PRIVATE(120)]
cmp x8, #0
b L_n51_audio_code_fffffff008638a3c
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff008638a5c:
.long L_n51_audio_code_fffffff0086389dc - L_n51_audio_code_fffffff008638a5c
.long L_n51_audio_code_fffffff008638a28 - L_n51_audio_code_fffffff008638a5c
.long L_n51_audio_code_fffffff008638a28 - L_n51_audio_code_fffffff008638a5c
.long L_n51_audio_code_fffffff0086389b0 - L_n51_audio_code_fffffff008638a5c
.long L_n51_audio_code_fffffff008638a28 - L_n51_audio_code_fffffff008638a5c
.long L_n51_audio_code_fffffff008638a18 - L_n51_audio_code_fffffff008638a5c
.long L_n51_audio_code_fffffff008638a28 - L_n51_audio_code_fffffff008638a5c
.long L_n51_audio_code_fffffff008638a28 - L_n51_audio_code_fffffff008638a5c
.long L_n51_audio_code_fffffff008638a2c - L_n51_audio_code_fffffff008638a5c
.section __TEXT,__text,regular,pure_instructions
.globl _n51_audio_code_fffffff008638a80
_n51_audio_code_fffffff008638a80:
sub sp, sp, #0x50
stp x22, x21, [sp, #0x20]
stp x20, x19, [sp, #0x30]
stp x29, x30, [sp, #0x40]
add x29, sp, #0x40
mov x19, x2
nop
nop 
adrp x8, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x8, [x8]
str x8, [sp, #0x18]
cbz w1, L_n51_audio_code_fffffff008638af4
mov x8, #0xff5e00000000
movk x8, #0xffff, lsl #48
sub x1, x8, x19
mov w2, #0x174
mov w3, #-0x80000000
mov w0, #0
bl _n51_audio_code_fffffff007ef71d0
str x0, [sp, #8]
mov w1, #1
add x0, sp, #8
mov w2, #0
bl _n51_audio_import_fffffff007bde37c
mov x19, x0
ldr x0, [sp, #8]
ldr x8, [x0]
ldr x8, [x8, #0x28]
blr x8
b L_n51_audio_code_fffffff008638b6c
L_n51_audio_code_fffffff008638af4:
mov x8, #0xffc400000000
movk x8, #0xffff, lsl #48
sub x1, x8, x19
mov w2, #5
mov x3, #0x200000000
mov w0, #0
bl _n51_audio_code_fffffff007ef71d0
str x0, [sp, #8]
mov x8, #0xffce00000000
movk x8, #0xffff, lsl #48
sub x1, x8, x19
mov w0, #5
mov w2, #0x3e
mov x3, #0x100000000
bl _n51_audio_code_fffffff007ef71d0
str x0, [sp, #0x10]
add x20, sp, #8
mov w1, #2
add x0, sp, #8
mov w2, #0
bl _n51_audio_import_fffffff007bde37c
mov x19, x0
mov x21, #0
L_n51_audio_code_fffffff008638b50:
ldr x0, [x20, x21]
ldr x8, [x0]
ldr x8, [x8, #0x28]
blr x8
add x21, x21, #8
cmp x21, #0x10
b.ne L_n51_audio_code_fffffff008638b50
L_n51_audio_code_fffffff008638b6c:
ldr x8, [sp, #0x18]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff008638b9c
mov x0, x19
ldp x29, x30, [sp, #0x40]
ldp x20, x19, [sp, #0x30]
ldp x22, x21, [sp, #0x20]
add sp, sp, #0x50
ret 
L_n51_audio_code_fffffff008638b9c:
bl _n51_audio_import_fffffff0075a84d0
.globl _n51_audio_code_fffffff008638ba0
_n51_audio_code_fffffff008638ba0:
sub sp, sp, #0x40
stp x22, x21, [sp, #0x10]
stp x20, x19, [sp, #0x20]
stp x29, x30, [sp, #0x30]
add x29, sp, #0x30
mov x19, x3
mov x20, #0
cmp w1, #0x13c
b.gt L_n51_audio_code_fffffff008638c04
sub w8, w1, #0x131
cmp w8, #6
b.hi L_n51_audio_code_fffffff008638d74
adrp x9, L_n51_audio_code_fffffff008638d8c@PAGE
add x9, x9, L_n51_audio_code_fffffff008638d8c@PAGEOFF
nop 
ldrsw x8, [x9, x8, lsl #2]
add x8, x8, x9
br x8
L_n51_audio_code_fffffff008638be4:
mov w8, #0x3e
str w8, [x19]
mov w2, #0x3e
mov x1, #0xffc200000000
movk x1, #0xffff, lsl #48
mov x3, #0x100000000
mov w0, #0
b L_n51_audio_code_fffffff008638d40
L_n51_audio_code_fffffff008638c04:
cmp w1, #0x186
b.gt L_n51_audio_code_fffffff008638c28
cmp w1, #0x13d
b.eq L_n51_audio_code_fffffff008638c80
cmp w1, #0x170
b.ne L_n51_audio_code_fffffff008638d74
mov w2, #0x4c
mov x1, #0xfffa00000000
b L_n51_audio_code_fffffff008638c88
L_n51_audio_code_fffffff008638c28:
cmp w1, #0x187
b.eq L_n51_audio_code_fffffff008638cdc
cmp w1, #0x189
b.ne L_n51_audio_code_fffffff008638d74
mov w21, #8
mov w2, #8
mov x1, #-0x400000000
mov w3, #-0x80000000
mov w0, #0
bl _n51_audio_code_fffffff007ef71d0
str x0, [sp, #8]
mov w1, #1
add x0, sp, #8
mov w2, #0
bl _n51_audio_import_fffffff007bde37c
mov x20, x0
ldr x0, [sp, #8]
ldr x8, [x0]
ldr x8, [x8, #0x28]
blr x8
str w21, [x19]
b L_n51_audio_code_fffffff008638d74
L_n51_audio_code_fffffff008638c80:
mov w2, #0xe4
mov x1, #0xff9a00000000
L_n51_audio_code_fffffff008638c88:
movk x1, #0xffff, lsl #48
mov w3, #-0x80000000
b L_n51_audio_code_fffffff008638cec
L_n51_audio_code_fffffff008638c94:
str wzr, [x19]
ldrb w8, [x0, #N51_AUDIO_CODEC_PRIVATE(18)]
cbz w8, L_n51_audio_code_fffffff008638d70
ldrb w8, [x0, #N51_AUDIO_CODEC_PRIVATE(19)]
cmp w8, #0
cset w1, eq
b L_n51_audio_code_fffffff008638cc4
L_n51_audio_code_fffffff008638cb0:
ldrb w8, [x0, #N51_AUDIO_CODEC_PRIVATE(19)]
cbz w8, L_n51_audio_code_fffffff008638d24
mov w8, #0x37
str w8, [x19]
mov w1, #0
L_n51_audio_code_fffffff008638cc4:
mov x2, #0
ldp x29, x30, [sp, #0x30]
ldp x20, x19, [sp, #0x20]
ldp x22, x21, [sp, #0x10]
add sp, sp, #0x40
b _n51_audio_code_fffffff008638a80
L_n51_audio_code_fffffff008638cdc:
mov w2, #0x2c
mov x1, #0xffc200000000
movk x1, #0xffff, lsl #48
mov x3, #0x100000000
L_n51_audio_code_fffffff008638cec:
mov w0, #0
bl _n51_audio_code_fffffff007ef71d0
str x0, [sp, #8]
mov w1, #1
add x0, sp, #8
mov w2, #0
bl _n51_audio_import_fffffff007bde37c
mov x20, x0
ldr x0, [sp, #8]
ldr x8, [x0]
ldr x8, [x8, #0x28]
blr x8
str wzr, [x19]
b L_n51_audio_code_fffffff008638d74
L_n51_audio_code_fffffff008638d24:
ldr x8, [x0, #N51_AUDIO_CODEC_PRIVATE(120)]
cbz x8, L_n51_audio_code_fffffff008638d70
str wzr, [x19]
mov w0, #0
mov w2, #0
mov x1, #0
mov x3, #0
L_n51_audio_code_fffffff008638d40:
bl _n51_audio_code_fffffff007ef71d0
str x0, [sp, #8]
mov w1, #1
add x0, sp, #8
mov w2, #0
bl _n51_audio_import_fffffff007bde37c
mov x20, x0
ldr x0, [sp, #8]
ldr x8, [x0]
ldr x8, [x8, #0x28]
blr x8
b L_n51_audio_code_fffffff008638d74
L_n51_audio_code_fffffff008638d70:
mov x20, #0
L_n51_audio_code_fffffff008638d74:
mov x0, x20
ldp x29, x30, [sp, #0x30]
ldp x20, x19, [sp, #0x20]
ldp x22, x21, [sp, #0x10]
add sp, sp, #0x40
ret 
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff008638d8c:
.long L_n51_audio_code_fffffff008638be4 - L_n51_audio_code_fffffff008638d8c
.long L_n51_audio_code_fffffff008638c94 - L_n51_audio_code_fffffff008638d8c
.long L_n51_audio_code_fffffff008638d74 - L_n51_audio_code_fffffff008638d8c
.long L_n51_audio_code_fffffff008638cb0 - L_n51_audio_code_fffffff008638d8c
.long L_n51_audio_code_fffffff008638d74 - L_n51_audio_code_fffffff008638d8c
.long L_n51_audio_code_fffffff008638d74 - L_n51_audio_code_fffffff008638d8c
.long L_n51_audio_code_fffffff008638c80 - L_n51_audio_code_fffffff008638d8c
.section __TEXT,__text,regular,pure_instructions
.globl _n51_audio_code_fffffff008638da8
_n51_audio_code_fffffff008638da8:
mov w8, #0x5263
movk w8, #0x534e, lsl #16
cmp w1, w8
b.eq L_n51_audio_code_fffffff008638df8
mov w8, #0x7363
movk w8, #0x6174, lsl #16
cmp w1, w8
b.ne L_n51_audio_code_fffffff008638e58
mov w8, #0x7470
movk w8, #0x6f75, lsl #16
cmp w2, w8
b.ne L_n51_audio_code_fffffff008638e3c
cmp w3, #3
b.ne L_n51_audio_code_fffffff008638e3c
ldrb w8, [x0, #N51_AUDIO_CODEC_PRIVATE(20)]
cbz w8, L_n51_audio_code_fffffff008638e5c
mov w1, #0x7672
movk w1, #0x7263, lsl #16
mov x2, x4
b _n51_audio_import_fffffff007f082b0
L_n51_audio_code_fffffff008638df8:
mov w9, #0x7470
movk w9, #0x6f75, lsl #16
cmp w2, w9
b.ne L_n51_audio_code_fffffff008638e10
cmp w3, #1
b.eq L_n51_audio_code_fffffff008638e2c
L_n51_audio_code_fffffff008638e10:
mov w8, #0
cmp w2, w9
b.ne L_n51_audio_code_fffffff008638e5c
cmp w3, #2
b.ne L_n51_audio_code_fffffff008638e5c
ldrb w8, [x0, #N51_AUDIO_CODEC_PRIVATE(19)]
cbz w8, L_n51_audio_code_fffffff008638e5c
L_n51_audio_code_fffffff008638e2c:
mov x8, #0x6a00000000
str x8, [x4]
mov w8, #1
b L_n51_audio_code_fffffff008638e5c
L_n51_audio_code_fffffff008638e3c:
mov w8, #0x7074
movk w8, #0x696e, lsl #16
cmp w2, w8
b.ne L_n51_audio_code_fffffff008638e58
mov x1, x3
mov x2, x4
b _n51_audio_import_fffffff007f082b0
L_n51_audio_code_fffffff008638e58:
mov w8, #0
L_n51_audio_code_fffffff008638e5c:
mov x0, x8
ret 
.globl _n51_audio_code_fffffff008638e64
_n51_audio_code_fffffff008638e64:
cmp w1, #0x171
b.eq L_n51_audio_code_fffffff008638e80
cmp w1, #0x12e
b.ne L_n51_audio_code_fffffff008638eac
ldr x8, [x0]
// 0xfffffff008638e78: Codec virtual slot 265 -> 269
ldr x1, [x8, #N51_AUDIO_CODEC_SLOT_265]
br x1
L_n51_audio_code_fffffff008638e80:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x2
mov x1, #0
bl _n51_audio_code_fffffff008638eb4
mov w8, #1
strb w8, [x19]
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
L_n51_audio_code_fffffff008638eac:
mov x0, #0
ret 
.globl _n51_audio_code_fffffff008638eb4
_n51_audio_code_fffffff008638eb4:
sub sp, sp, #0xa0
stp x29, x30, [sp, #0x90]
add x29, sp, #0x90
mov x8, x1
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
stur x9, [x29, #-8]
str wzr, [sp, #8]
ldrb w9, [x0, #N51_AUDIO_CODEC_PRIVATE(22)]
cbz w9, L_n51_audio_code_fffffff008638ef4
mov w9, #0x6963
movk w9, #0x656d, lsl #16
str w9, [sp, #0xc]
mov w1, #2
b L_n51_audio_code_fffffff008638ef8
L_n51_audio_code_fffffff008638ef4:
mov w1, #1
L_n51_audio_code_fffffff008638ef8:
ldrb w9, [x0, #N51_AUDIO_CODEC_PRIVATE(23)]
cbz w9, L_n51_audio_code_fffffff008638f18
lsl x9, x1, #2
add w1, w1, #2
nop
adrp x10, _n51_audio_data_fffffff007157bd0@PAGE
add x10, x10, _n51_audio_data_fffffff007157bd0@PAGEOFF
ldr d0, [x10]
add x10, sp, #8
str d0, [x10, x9]
L_n51_audio_code_fffffff008638f18:
ldrb w9, [x0, #N51_AUDIO_CODEC_PRIVATE(112)]
cbz w9, L_n51_audio_code_fffffff008638f4c
mov x9, #0
add x10, sp, #8
add x10, x10, w1, uxtw #2
mov w11, #0x3130
movk w11, #0x6d62, lsl #16
L_n51_audio_code_fffffff008638f34:
add w12, w9, w11
str w12, [x10, x9, lsl #2]
add x9, x9, #1
cmp w9, #0xa
b.ne L_n51_audio_code_fffffff008638f34
add w1, w1, #0xa
L_n51_audio_code_fffffff008638f4c:
mov x9, #0
add x10, x0, #N51_AUDIO_CODEC_PRIVATE(24)
add x11, sp, #8
L_n51_audio_code_fffffff008638f58:
ldr w12, [x10, x9]
cbz w12, L_n51_audio_code_fffffff008638f6c
str w12, [x11, w1, uxtw #2]
add w12, w1, #1
mov x1, x12
L_n51_audio_code_fffffff008638f6c:
add x9, x9, #4
cmp x9, #0x2c
b.ne L_n51_audio_code_fffffff008638f58
cbz x8, L_n51_audio_code_fffffff008638fc4
add w9, w1, #1
add x10, sp, #8
mov w11, #0x654c
movk w11, #0x7663, lsl #16
str w11, [x10, w1, uxtw #2]
add w12, w1, #2
add w11, w11, #6
str w11, [x10, w9, uxtw #2]
add w9, w1, #3
mov w11, #0x664c
movk w11, #0x7265, lsl #16
str w11, [x10, w12, uxtw #2]
add w12, w1, #4
add w13, w11, #6
str w13, [x10, w9, uxtw #2]
add w1, w1, #5
add w9, w11, #1
str w9, [x10, w12, uxtw #2]
L_n51_audio_code_fffffff008638fc4:
nop
adrp x9, _n51_audio_data_fffffff00890e208@PAGE
add x9, x9, _n51_audio_data_fffffff00890e208@PAGEOFF
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff008638ff4
add w8, w1, #1
add x9, sp, #8
mov w10, #0x436d
movk w10, #0x414e, lsl #16
str w10, [x9, w1, uxtw #2]
add w1, w1, #2
add w10, w10, #3
str w10, [x9, w8, uxtw #2]
L_n51_audio_code_fffffff008638ff4:
add x0, sp, #8
bl _n51_audio_import_fffffff007f10abc
ldur x8, [x29, #-8]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff008639020
ldp x29, x30, [sp, #0x90]
add sp, sp, #0xa0
ret 
L_n51_audio_code_fffffff008639020:
bl _n51_audio_import_fffffff0075a84d0
.globl _n51_audio_code_fffffff008639024
_n51_audio_code_fffffff008639024:
sub sp, sp, #0x60
stp x29, x30, [sp, #0x50]
add x29, sp, #0x50
nop
nop 
adrp x8, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x8, [x8]
stur x8, [x29, #-8]
nop
adrp x8, _n51_audio_data_fffffff00890e200@PAGE
add x8, x8, _n51_audio_data_fffffff00890e200@PAGEOFF
ldr x8, [x8]
nop
adrp x9, _n51_audio_data_fffffff00890e208@PAGE
add x9, x9, _n51_audio_data_fffffff00890e208@PAGEOFF
ldr x9, [x9]
cmp x8, x1
ccmp x9, x1, #4, ne
b.ne L_n51_audio_code_fffffff008639090
cmp w2, #2
b.eq L_n51_audio_code_fffffff0086390b8
cmp w2, #1
b.ne L_n51_audio_code_fffffff008639090
ldur x8, [x29, #-8]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff00863911c
ldp x29, x30, [sp, #0x50]
add sp, sp, #0x60
b _n51_audio_code_fffffff008638eb4
L_n51_audio_code_fffffff008639090:
mov x0, #0
L_n51_audio_code_fffffff008639094:
ldur x8, [x29, #-8]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff00863911c
ldp x29, x30, [sp, #0x50]
add sp, sp, #0x60
ret 
L_n51_audio_code_fffffff0086390b8:
str wzr, [sp, #0xc]
cmp x8, x1
b.eq L_n51_audio_code_fffffff0086390cc
mov w1, #1
b L_n51_audio_code_fffffff0086390dc
L_n51_audio_code_fffffff0086390cc:
nop
adrp x8, _n51_audio_data_fffffff007157c00@PAGE
add x8, x8, _n51_audio_data_fffffff007157c00@PAGEOFF
ldr q0, [x8]
stur q0, [sp, #0x10]
mov w1, #5
L_n51_audio_code_fffffff0086390dc:
ldrb w8, [x0, #N51_AUDIO_CODEC_PRIVATE(112)]
cbz w8, L_n51_audio_code_fffffff008639110
mov x8, #0
add x9, sp, #0xc
add x9, x9, w1, uxtw #2
mov w10, #0x3030
movk w10, #0x6d62, lsl #16
L_n51_audio_code_fffffff0086390f8:
add w11, w8, w10
str w11, [x9, x8, lsl #2]
add x8, x8, #1
cmp w8, #0xa
b.ne L_n51_audio_code_fffffff0086390f8
orr w1, w1, w8
L_n51_audio_code_fffffff008639110:
add x0, sp, #0xc
bl _n51_audio_import_fffffff007f10abc
b L_n51_audio_code_fffffff008639094
L_n51_audio_code_fffffff00863911c:
bl _n51_audio_import_fffffff0075a84d0
.globl _n51_audio_code_fffffff008639120
_n51_audio_code_fffffff008639120:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
ldr x8, [x0]
// 0xfffffff008639134: Codec virtual slot 271 -> 275
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_271]
blr x8
cbz w0, L_n51_audio_code_fffffff008639150
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
b _n51_audio_code_fffffff008635ef4
L_n51_audio_code_fffffff008639150:
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff00863915c
_n51_audio_code_fffffff00863915c:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
ldr x8, [x0]
// 0xfffffff008639170: Codec virtual slot 271 -> 275
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_271]
blr x8
cbz w0, L_n51_audio_code_fffffff00863918c
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
b _n51_audio_code_fffffff008635ef4
L_n51_audio_code_fffffff00863918c:
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff008639198
_n51_audio_code_fffffff008639198:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x1
mov x20, x0
ldr x8, [x0]
// 0xfffffff0086391b0: Codec virtual slot 272 -> 276
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_272]
blr x8
cbz w0, L_n51_audio_code_fffffff0086391c4
mov x0, x20
bl _n51_audio_code_fffffff008635ef4
L_n51_audio_code_fffffff0086391c4:
nop
nop 
adrp x8, _n51_audio_data_fffffff00745ee10@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff00745ee10@GOTPAGEOFF]
ldr x2, [x8]
mov x0, x20
mov x1, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x2
.globl _n51_audio_code_fffffff0086391e4
_n51_audio_code_fffffff0086391e4:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x20, x2
mov x19, x1
mov x21, x0
ldr x8, [x0]
// 0xfffffff008639204: Codec virtual slot 271 -> 275
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_271]
blr x8
cbz w0, L_n51_audio_code_fffffff008639218
mov x0, x21
bl _n51_audio_code_fffffff008635ef4
L_n51_audio_code_fffffff008639218:
nop
nop 
adrp x8, _n51_audio_data_fffffff00745ee20@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff00745ee20@GOTPAGEOFF]
ldr x3, [x8]
mov x2, x20
mov x0, x21
mov x1, x19
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x3
.globl _n51_audio_code_fffffff008639240
_n51_audio_code_fffffff008639240:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
sub w8, w1, #0x12e
cmp w8, #0x10
b.hi L_n51_audio_code_fffffff00863928c
adrp x9, L_n51_audio_code_fffffff00863939c@PAGE
add x9, x9, L_n51_audio_code_fffffff00863939c@PAGEOFF
nop 
ldrsw x8, [x9, x8, lsl #2]
add x8, x8, x9
br x8
L_n51_audio_code_fffffff008639270:
ldr x8, [x19]
// 0xfffffff008639274: Codec virtual slot 266 -> 270
ldr x3, [x8, #N51_AUDIO_CODEC_SLOT_266]
mov x1, x2
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x3
L_n51_audio_code_fffffff00863928c:
sub w8, w1, #0x185
cmp w8, #5
b.hi L_n51_audio_code_fffffff0086392b8
adrp x9, L_n51_audio_code_fffffff0086393e0@PAGE
add x9, x9, L_n51_audio_code_fffffff0086393e0@PAGEOFF
nop 
ldrsw x8, [x9, x8, lsl #2]
add x8, x8, x9
br x8
L_n51_audio_code_fffffff0086392ac:
mov x0, x19
bl _n51_audio_code_fffffff008639700
b L_n51_audio_code_fffffff0086392cc
L_n51_audio_code_fffffff0086392b8:
sub w8, w1, #0x16f
cmp w8, #2
b.hs L_n51_audio_code_fffffff0086392dc
L_n51_audio_code_fffffff0086392c4:
mov x0, x19
bl _n51_audio_code_fffffff008635ef4
L_n51_audio_code_fffffff0086392cc:
mov w0, #0
L_n51_audio_code_fffffff0086392d0:
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
L_n51_audio_code_fffffff0086392dc:
// Adapt the donor control ID to the selected audio engine.
sub w1, w1, #N51_AUDIO_CUSTOM_BASE
cmp w1, #0xde
b.hi L_n51_audio_code_fffffff008639390
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
b _n51_audio_code_fffffff00863997c
L_n51_audio_code_fffffff0086392f8:
mov w1, #0
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
b _n51_audio_code_fffffff0086393f8
L_n51_audio_code_fffffff00863930c:
mov w1, #0
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
b _n51_audio_code_fffffff00863951c
L_n51_audio_code_fffffff008639320:
mov w1, #0
mov x0, x19
bl _n51_audio_code_fffffff0086395d0
b L_n51_audio_code_fffffff0086392cc
L_n51_audio_code_fffffff008639330:
mov w1, #0
mov x0, x19
bl _n51_audio_code_fffffff008639668
b L_n51_audio_code_fffffff0086392cc
L_n51_audio_code_fffffff008639340:
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
b _n51_audio_code_fffffff0086398d8
L_n51_audio_code_fffffff008639350:
ldr x8, [x19]
// 0xfffffff008639354: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x18a
mov w2, #0
mov x0, x19
blr x8
cmp w0, #0
cset w3, eq
ldr x8, [x19]
// 0xfffffff008639374: Codec virtual slot 336 -> 340
ldr x4, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x251
mov w2, #3
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x4
L_n51_audio_code_fffffff008639390:
mov w0, #0x2c2
movk w0, #0xe000, lsl #16
b L_n51_audio_code_fffffff0086392d0
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff00863939c:
.long L_n51_audio_code_fffffff008639270 - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392dc - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392c4 - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392c4 - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392f8 - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392c4 - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff00863930c - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392c4 - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392dc - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff008639320 - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392c4 - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392dc - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392dc - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392dc - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392dc - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff008639330 - L_n51_audio_code_fffffff00863939c
.long L_n51_audio_code_fffffff0086392c4 - L_n51_audio_code_fffffff00863939c
.section __TEXT,__text,regular,pure_instructions
.section __TEXT_EXEC,__n51_jumps,regular
L_n51_audio_code_fffffff0086393e0:
.long L_n51_audio_code_fffffff0086392ac - L_n51_audio_code_fffffff0086393e0
.long L_n51_audio_code_fffffff0086392c4 - L_n51_audio_code_fffffff0086393e0
.long L_n51_audio_code_fffffff0086392c4 - L_n51_audio_code_fffffff0086393e0
.long L_n51_audio_code_fffffff0086392c4 - L_n51_audio_code_fffffff0086393e0
.long L_n51_audio_code_fffffff008639340 - L_n51_audio_code_fffffff0086393e0
.long L_n51_audio_code_fffffff008639350 - L_n51_audio_code_fffffff0086393e0
.section __TEXT,__text,regular,pure_instructions
.globl _n51_audio_code_fffffff0086393f8
_n51_audio_code_fffffff0086393f8:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x19, x0
tbnz w1, #0, L_n51_audio_code_fffffff008639428
ldr x8, [x19]
// 0xfffffff008639414: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x242
mov x0, x19
blr x8
tbnz w0, #5, L_n51_audio_code_fffffff008639508
L_n51_audio_code_fffffff008639428:
ldr x8, [x19]
// 0xfffffff00863942c: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x133
mov w2, #1
mov x0, x19
blr x8
mov x20, x0
ldr x8, [x19]
// 0xfffffff008639448: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x132
mov w2, #0
mov x0, x19
blr x8
ldrb w8, [x19, #N51_AUDIO_CODEC_PRIVATE(19)]
cbz w8, L_n51_audio_code_fffffff00863946c
sub w21, w0, #0x37
b L_n51_audio_code_fffffff0086394d8
L_n51_audio_code_fffffff00863946c:
sub w8, w0, #0x144
mov w9, #0xc
mov w10, #-0x32
cmp w8, #0
cinc w11, w8, lt
asr w11, w11, #1
cmn w8, #0x63
csel w10, w10, w11, lt
cmp w8, #0x18
csel w21, w9, w10, gt
subs w8, w8, w21, lsl #1
b.pl L_n51_audio_code_fffffff0086394c0
add w9, w8, #3
cmp w8, #0
csel w9, w9, w8, lt
asr w9, w9, #2
cmn w8, #0x14
mov w10, #5
csneg w9, w10, w9, le
sub w21, w21, w9
add w8, w8, w9, lsl #2
L_n51_audio_code_fffffff0086394c0:
ldr x9, [x19]
// 0xfffffff0086394c4: Codec virtual slot 332 -> 336
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w2, w8, #0xff
mov w1, #0x244
mov x0, x19
blr x9
L_n51_audio_code_fffffff0086394d8:
and w8, w21, #0x7f
cmp w20, #0
mov w9, #0x40
csel w2, w8, w9, eq
ldr x8, [x19]
// 0xfffffff0086394ec: Codec virtual slot 332 -> 336
ldr x3, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x246
mov x0, x19
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x3
L_n51_audio_code_fffffff008639508:
mov w0, #0
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
.globl _n51_audio_code_fffffff00863951c
_n51_audio_code_fffffff00863951c:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
ldrb w8, [x0, #N51_AUDIO_CODEC_PRIVATE(19)]
cbz w8, L_n51_audio_code_fffffff0086395b4
mov x19, x0
tbnz w1, #0, L_n51_audio_code_fffffff008639550
ldr x8, [x19]
// 0xfffffff00863953c: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x242
mov x0, x19
blr x8
tbnz w0, #3, L_n51_audio_code_fffffff0086395c0
L_n51_audio_code_fffffff008639550:
ldr x8, [x19]
// 0xfffffff008639554: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x135
mov w2, #1
mov x0, x19
blr x8
mov x20, x0
ldr x8, [x19]
// 0xfffffff008639570: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x134
mov w2, #0
mov x0, x19
blr x8
add w8, w0, #0x49
and w8, w8, #0x7f
cmp w20, #0
mov w9, #0x40
csel w2, w8, w9, eq
ldr x8, [x19]
// 0xfffffff00863959c: Codec virtual slot 332 -> 336
ldr x3, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x248
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x3
L_n51_audio_code_fffffff0086395b4:
mov w0, #0x2c7
movk w0, #0xe000, lsl #16
b L_n51_audio_code_fffffff0086395c4
L_n51_audio_code_fffffff0086395c0:
mov w0, #0
L_n51_audio_code_fffffff0086395c4:
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff0086395d0
_n51_audio_code_fffffff0086395d0:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
tbnz w1, #0, L_n51_audio_code_fffffff0086395fc
ldr x8, [x19]
// 0xfffffff0086395e8: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x24f
mov x0, x19
blr x8
tbnz w0, #5, L_n51_audio_code_fffffff008639658
L_n51_audio_code_fffffff0086395fc:
ldr x8, [x19]
// 0xfffffff008639600: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x138
mov w2, #1
mov x0, x19
blr x8
mov x20, x0
ldr x8, [x19]
// 0xfffffff00863961c: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x137
mov w2, #0
mov x0, x19
blr x8
add w8, w0, #0x34
cmp w20, #0
mov w9, #0x19
csel w8, w8, w9, eq
ldr x9, [x19]
// 0xfffffff008639644: Codec virtual slot 332 -> 336
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w2, w8, #0xff
mov w1, #0x252
mov x0, x19
blr x9
L_n51_audio_code_fffffff008639658:
mov w0, #0
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff008639668
_n51_audio_code_fffffff008639668:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
tbnz w1, #0, L_n51_audio_code_fffffff008639694
ldr x8, [x19]
// 0xfffffff008639680: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x24f
mov x0, x19
blr x8
tbnz w0, #6, L_n51_audio_code_fffffff0086396f0
L_n51_audio_code_fffffff008639694:
ldr x8, [x19]
// 0xfffffff008639698: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x13e
mov w2, #1
mov x0, x19
blr x8
mov x20, x0
ldr x8, [x19]
// 0xfffffff0086396b4: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x13d
mov w2, #0
mov x0, x19
blr x8
add w8, w0, #0x34
cmp w20, #0
mov w9, #0x19
csel w8, w8, w9, eq
ldr x9, [x19]
// 0xfffffff0086396dc: Codec virtual slot 332 -> 336
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w2, w8, #0xff
mov w1, #0x253
mov x0, x19
blr x9
L_n51_audio_code_fffffff0086396f0:
mov w0, #0
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff008639700
_n51_audio_code_fffffff008639700:
sub sp, sp, #0xd0
stp x26, x25, [sp, #0x80]
stp x24, x23, [sp, #0x90]
stp x22, x21, [sp, #0xa0]
stp x20, x19, [sp, #0xb0]
stp x29, x30, [sp, #0xc0]
add x29, sp, #0xc0
mov x19, x0
nop
nop 
adrp x8, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x8, [x8]
stur x8, [x29, #-0x48]
ldr x8, [x0]
// 0xfffffff008639734: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x185
mov w2, #0
blr x8
mov x20, x0
cbz w0, L_n51_audio_code_fffffff00863985c
ldr x8, [x19]
// 0xfffffff008639750: Codec virtual slot 335 -> 339
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_335]
add x21, sp, #5
mov w1, #0x301
mov w4, #1
add x2, sp, #5
mov w3, #0x73
mov x0, x19
blr x8
nop
adrp x8, _n51_audio_data_fffffff00890e230@PAGE
add x8, x8, _n51_audio_data_fffffff00890e230@PAGEOFF
add x22, x8, #6
mov x23, #-0xdf
L_n51_audio_code_fffffff008639780:
ldr x8, [x19]
// 0xfffffff008639784: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
// Adapt the donor control ID to the selected audio engine.
add w1, w23, #(N51_AUDIO_CUSTOM_BASE + 223)
mov w2, #0
mov x0, x19
blr x8
ldurh w8, [x22, #-2]
add x8, x21, x8
sub x8, x8, #0x301
ldrb w9, [x8]
ldrb w10, [x22], #8
bic w9, w9, w10
rbit w11, w10
clz w11, w11
lsl w11, w0, w11
and w10, w11, w10
orr w9, w10, w9
strb w9, [x8]
adds x23, x23, #1
b.ne L_n51_audio_code_fffffff008639780
ldr x8, [x19]
// 0xfffffff0086397d4: Codec virtual slot 334 -> 338
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_334]
mov w1, #0x301
mov w4, #1
add x2, sp, #5
mov w3, #0x73
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff0086397f4: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x301
mov w2, #0x80
mov w3, #0
mov x0, x19
blr x8
mov x25, #0
nop
adrp x23, _n51_audio_data_fffffff007157c54@PAGE
add x23, x23, _n51_audio_data_fffffff007157c54@PAGEOFF
nop
adrp x24, _n51_audio_data_fffffff007157c68@PAGE
add x24, x24, _n51_audio_data_fffffff007157c68@PAGEOFF
L_n51_audio_code_fffffff008639820:
ldrb w21, [x23, x25]
add x22, x25, #1
mov x1, x22
mov x0, x19
bl _n51_audio_import_fffffff007f074fc
mov x3, x0
ldr x4, [x24, x25, lsl #3]
mov w2, #2
mov x1, x21
mov x0, x19
bl _n51_audio_code_fffffff008639b00
mov x25, x22
cmp x22, #0x13
b.ne L_n51_audio_code_fffffff008639820
b L_n51_audio_code_fffffff008639878
L_n51_audio_code_fffffff00863985c:
ldr x8, [x19]
// 0xfffffff008639860: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w1, #0x301
mov w2, #0x80
mov w3, #0x80
mov x0, x19
blr x8
L_n51_audio_code_fffffff008639878:
cmp w20, #0
cset w2, eq
ldr x8, [x19]
// 0xfffffff008639884: Codec virtual slot 220 -> 224
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_220]
// Adapt the donor control ID to the selected audio engine.
mov w1, #N51_AUDIO_CUSTOM_BASE
mov x0, x19
blr x8
mov x0, x19
bl _n51_audio_code_fffffff008635ef4
ldur x8, [x29, #-0x48]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff0086398d4
mov w0, #0
ldp x29, x30, [sp, #0xc0]
ldp x20, x19, [sp, #0xb0]
ldp x22, x21, [sp, #0xa0]
ldp x24, x23, [sp, #0x90]
ldp x26, x25, [sp, #0x80]
add sp, sp, #0xd0
ret 
L_n51_audio_code_fffffff0086398d4:
bl _n51_audio_import_fffffff0075a84d0
.globl _n51_audio_code_fffffff0086398d8
_n51_audio_code_fffffff0086398d8:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
ldr x8, [x0]
// 0xfffffff0086398ec: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x170
mov w2, #0
blr x8
mov x20, x0
ldr x8, [x19]
// 0xfffffff008639904: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x189
mov w2, #0
mov x0, x19
blr x8
mov w8, #-0x8000000
add w8, w8, w0, lsl #24
add w8, w20, w8, asr #24
and w9, w8, #0xffff
sub w10, w8, #0x14
cmp w9, #0x1f
cset w11, hi
csel w10, w10, w8, hi
lsl w11, w11, #6
sub w8, w8, #0x28
mov w12, #0x80
cmp w9, #0x34
csel w8, w10, w8, lo
csel w9, w11, w12, lo
add w8, w8, #0x34
and w8, w8, #0x3f
orr w2, w8, w9
ldr x8, [x19]
// 0xfffffff008639960: Codec virtual slot 332 -> 336
ldr x3, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x21b
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x3
udf #0
.globl _n51_audio_code_fffffff00863997c
_n51_audio_code_fffffff00863997c:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
cmp w1, #0xde
b.ls L_n51_audio_code_fffffff0086399a0
mov w0, #0x2c2
movk w0, #0xe000, lsl #16
b L_n51_audio_code_fffffff008639a04
L_n51_audio_code_fffffff0086399a0:
mov x20, x2
mov x21, x1
mov x19, x0
ldr x8, [x0]
// 0xfffffff0086399b0: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x185
mov w2, #0
blr x8
cbz w0, L_n51_audio_code_fffffff008639a04
nop
adrp x8, _n51_audio_data_fffffff00890e230@PAGE
add x8, x8, _n51_audio_data_fffffff00890e230@PAGEOFF
add x8, x8, w21, uxtw #3
ldrh w1, [x8, #4]
ldrb w2, [x8, #6]
rbit w8, w2
clz w8, w8
lsl w8, w20, w8
ldr x9, [x19]
// 0xfffffff0086399e8: Codec virtual slot 336 -> 340
ldr x4, [x9, #N51_AUDIO_CODEC_SLOT_336]
and w3, w8, #0xff
mov x0, x19
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x4
L_n51_audio_code_fffffff008639a04:
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
.globl _n51_audio_code_fffffff008639a14
_n51_audio_code_fffffff008639a14:
cmp w1, #0x171
b.ne L_n51_audio_code_fffffff008639a34
stp x29, x30, [sp, #-0x10]!
mov x29, sp
bl _n51_audio_code_fffffff008635ef4
mov w0, #0
ldp x29, x30, [sp], #0x10
ret 
L_n51_audio_code_fffffff008639a34:
mov w0, #0x2c2
movk w0, #0xe000, lsl #16
ret 
.globl _n51_audio_code_fffffff008639a40
_n51_audio_code_fffffff008639a40:
cbz w1, L_n51_audio_code_fffffff008639a6c
cmp w1, #0x13
b.hi L_n51_audio_code_fffffff008639a84
sub w8, w1, #1
nop
adrp x9, _n51_audio_data_fffffff007157c54@PAGE
add x9, x9, _n51_audio_data_fffffff007157c54@PAGEOFF
ldrb w1, [x9, w8, uxtw]
nop
adrp x9, _n51_audio_data_fffffff007157c68@PAGE
add x9, x9, _n51_audio_data_fffffff007157c68@PAGEOFF
ldr x4, [x9, w8, uxtw #3]
b _n51_audio_code_fffffff008639b00
L_n51_audio_code_fffffff008639a6c:
cmp w2, #2
b.ne L_n51_audio_code_fffffff008639a90
mov w8, #0x2c2
movk w8, #0xe000, lsl #16
add w0, w8, #0xd
ret 
L_n51_audio_code_fffffff008639a84:
mov w0, #0x2c2
movk w0, #0xe000, lsl #16
ret 
L_n51_audio_code_fffffff008639a90:
mov x1, x3
b _n51_audio_code_fffffff008639a98
.globl _n51_audio_code_fffffff008639a98
_n51_audio_code_fffffff008639a98:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x20, x1
mov x19, x0
ldr x8, [x0]
// 0xfffffff008639ab0: Codec virtual slot 335 -> 339
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_335]
mov w1, #0x33c
mov w4, #1
mov w3, #3
mov x2, x20
blr x8
cbz w0, L_n51_audio_code_fffffff008639ad8
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
L_n51_audio_code_fffffff008639ad8:
add x2, x20, #3
ldr x8, [x19]
// 0xfffffff008639ae0: Codec virtual slot 335 -> 339
ldr x5, [x8, #N51_AUDIO_CODEC_SLOT_335]
mov w1, #0x340
mov w4, #1
mov w3, #4
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x5
.globl _n51_audio_code_fffffff008639b00
_n51_audio_code_fffffff008639b00:
sub sp, sp, #0x60
stp x24, x23, [sp, #0x20]
stp x22, x21, [sp, #0x30]
stp x20, x19, [sp, #0x40]
stp x29, x30, [sp, #0x50]
add x29, sp, #0x50
mov x20, x4
mov x21, x3
mov x23, x2
mov x22, x1
mov x19, x0
nop
nop 
adrp x8, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x8, [x8]
str x8, [sp, #0x18]
ldr x8, [x0]
// 0xfffffff008639b40: Codec virtual slot 217 -> 221
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_217]
mov w1, #0x185
mov w2, #0
blr x8
cbz w0, L_n51_audio_code_fffffff008639b84
sub w8, w22, #1
cmp w8, #7
b.hs L_n51_audio_code_fffffff008639b6c
mov w9, #0x47
lsr w9, w9, w8
tbnz w9, #0, L_n51_audio_code_fffffff008639bb4
L_n51_audio_code_fffffff008639b6c:
mov x1, x22
mov x2, x23
L_n51_audio_code_fffffff008639b74:
mov x0, x19
mov x3, x21
mov x4, x20
bl _n51_audio_code_fffffff00863a21c
L_n51_audio_code_fffffff008639b84:
ldr x8, [sp, #0x18]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff008639cac
ldp x29, x30, [sp, #0x50]
ldp x20, x19, [sp, #0x40]
ldp x22, x21, [sp, #0x30]
ldp x24, x23, [sp, #0x20]
add sp, sp, #0x60
ret 
L_n51_audio_code_fffffff008639bb4:
cmp w23, #1
b.ne L_n51_audio_code_fffffff008639c3c
and x8, x8, #0xff
lsl x8, x8, #3
mov x9, #0x200
movk x9, #3, lsl #16
movk x9, #1, lsl #48
lsr x8, x9, x8
mov w9, #0x36c
movk w9, #0x45, lsl #16
str w9, [sp, #4]
strb w8, [sp, #8]
nop
adrp x9, _n51_audio_data_fffffff007157bd8@PAGE
add x9, x9, _n51_audio_data_fffffff007157bd8@PAGEOFF
ldr d0, [x9]
stur d0, [sp, #9]
mov w9, #1
strb w9, [sp, #0x11]
orr w9, w8, #0x20
strb w9, [sp, #0x12]
strb w8, [sp, #0x13]
// 0xfffffff008639c04: native AppleCSSPIAudio SPI nub 424 -> 408
ldr x0, [x19, #N51_AUDIO_SPI_NUB]
ldr x8, [x0]
// 0xfffffff008639c0c: AppleARMSPIDevice virtual slot 174 -> 175
ldr x8, [x8, #1400]
add x1, sp, #4
mov w2, #0x10
mov x3, #0
mov x4, #0
mov x5, #0
mov x6, #0
blr x8
cbnz w0, L_n51_audio_code_fffffff008639b84
mov w1, #0xf
mov w2, #1
b L_n51_audio_code_fffffff008639b74
L_n51_audio_code_fffffff008639c3c:
mov w1, #0xf
mov x2, x23
mov x0, x19
mov x3, x21
mov x4, x20
bl _n51_audio_code_fffffff00863a21c
cbnz w0, L_n51_audio_code_fffffff008639b84
mov w8, #0x36c
movk w8, #0x32, lsl #16
str w8, [sp, #4]
and w8, w22, #0x7f
strb w8, [sp, #8]
mov w8, #0x36c
movk w8, #0x145, lsl #16
stur w8, [sp, #9]
mov w8, #0x20
sturh w8, [sp, #0xd]
// 0xfffffff008639c80: native AppleCSSPIAudio SPI nub 424 -> 408
ldr x0, [x19, #N51_AUDIO_SPI_NUB]
ldr x8, [x0]
// 0xfffffff008639c88: AppleARMSPIDevice virtual slot 174 -> 175
ldr x8, [x8, #1400]
add x1, sp, #4
mov w2, #0xb
mov x3, #0
mov x4, #0
mov x5, #0
mov x6, #0
blr x8
b L_n51_audio_code_fffffff008639b84
L_n51_audio_code_fffffff008639cac:
bl _n51_audio_import_fffffff0075a84d0
.globl _n51_audio_code_fffffff008639cb0
_n51_audio_code_fffffff008639cb0:
sub sp, sp, #0xe0
stp d11, d10, [sp, #0x60]
stp d9, d8, [sp, #0x70]
stp x28, x27, [sp, #0x80]
stp x26, x25, [sp, #0x90]
stp x24, x23, [sp, #0xa0]
stp x22, x21, [sp, #0xb0]
stp x20, x19, [sp, #0xc0]
stp x29, x30, [sp, #0xd0]
add x29, sp, #0xd0
nop
nop 
adrp x8, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x8, [x8]
str x8, [sp, #0x58]
// Adapt the donor control ID to the selected audio engine.
cmp w1, #N51_AUDIO_BLOCK_BASE
b.ne L_n51_audio_code_fffffff00863a0a0
mov x20, x3
mov x22, x2
mov x19, x0
ldr x8, [x0]
// 0xfffffff008639d00: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x54
blr x8
mov x21, x0
cmp w22, #1
b.eq L_n51_audio_code_fffffff00863a0ac
cmp w22, #2
b.ne L_n51_audio_code_fffffff00863a190
mov x23, #0
nop
adrp x24, _n51_audio_data_fffffff007157d9c@PAGE
add x24, x24, _n51_audio_data_fffffff007157d9c@PAGEOFF
add x25, sp, #0x3c
add x27, sp, #0x38
nop
adrp x26, _n51_audio_data_fffffff007157da4@PAGE
add x26, x26, _n51_audio_data_fffffff007157da4@PAGEOFF
L_n51_audio_code_fffffff008639d3c:
ldrh w1, [x24, x23, lsl #1]
ldr x8, [x19]
// 0xfffffff008639d44: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov x0, x19
blr x8
strb w0, [x25, x23]
and w8, w0, #0xc0
cmp w8, #0x80
b.ne L_n51_audio_code_fffffff008639d94
ldrh w22, [x26, x23, lsl #1]
ldr x8, [x19]
// 0xfffffff008639d68: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov x1, x22
mov x0, x19
blr x8
strb w0, [x27, x23]
ldr x8, [x19]
// 0xfffffff008639d80: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w2, #0x3f
mov x1, x22
mov x0, x19
blr x8
L_n51_audio_code_fffffff008639d94:
add x23, x23, #1
cmp x23, #4
b.ne L_n51_audio_code_fffffff008639d3c
ldr x8, [x19]
// 0xfffffff008639da4: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x306
mov x0, x19
blr x8
mov x22, x0
orr w2, w0, #0xc0
ldr x8, [x19]
// 0xfffffff008639dc0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x306
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008639dd4: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x337
mov x0, x19
blr x8
str w0, [sp, #0x20]
ldr x8, [x19]
// 0xfffffff008639dec: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x337
mov w2, #0x19
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008639e04: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x15b
mov x0, x19
blr x8
str w0, [sp, #0x10]
ldr x8, [x19]
// 0xfffffff008639e1c: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x15c
mov x0, x19
blr x8
str w0, [sp, #0xc]
ldr x8, [x19]
// 0xfffffff008639e34: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x15b
mov w2, #0x33
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff008639e4c: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x15c
mov w2, #0x33
mov x0, x19
blr x8
and w23, w21, #0x7c
mov w8, #0x81
orr w2, w23, w8
ldr x8, [x19]
// 0xfffffff008639e70: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x54
mov x0, x19
blr x8
orr w2, w23, #0x80
ldr x8, [x19]
// 0xfffffff008639e88: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x54
mov x0, x19
blr x8
mov x27, #0
add x28, x20, #8
mov w23, #0x30
nop
adrp x8, _n51_audio_data_fffffff007157be8@PAGE
add x8, x8, _n51_audio_data_fffffff007157be8@PAGEOFF
ldr d8, [x8]
fmov d9, #-0.50000000
fmov d10, #0.50000000
nop
adrp x8, _n51_audio_data_fffffff00703ff68@PAGE
add x8, x8, _n51_audio_data_fffffff00703ff68@PAGEOFF
ldr d11, [x8]
add x24, sp, #0x40
b L_n51_audio_code_fffffff008639f6c
L_n51_audio_code_fffffff008639ec4:
madd x9, x27, x23, x28
ldr d0, [x9, #8]
fmul d0, d0, d8
fcmp d0, #0.0
fcsel d1, d10, d9, ge
fadd d0, d0, d1
fcvtzs w8, d0
rev w8, w8
str w8, [sp, #0x40]
ldr d0, [x9, #0x10]
fmul d0, d0, d8
fcmp d0, #0.0
fcsel d1, d10, d9, ge
fadd d0, d0, d1
fcvtzs w10, d0
rev w10, w10
str w10, [sp, #0x44]
ldr d0, [x9, #0x18]
fmul d0, d0, d8
fcmp d0, #0.0
fcsel d1, d10, d9, ge
fadd d0, d0, d1
fcvtzs w10, d0
rev w10, w10
str w10, [sp, #0x48]
ldr d0, [x9, #0x20]
fmul d0, d0, d11
fcmp d0, #0.0
fcsel d1, d10, d9, ge
fadd d0, d0, d1
fcvtzs w10, d0
rev w10, w10
str w10, [sp, #0x4c]
ldr d0, [x9, #0x28]
fmul d0, d0, d11
fcmp d0, #0.0
fcsel d1, d10, d9, ge
fadd d0, d0, d1
fcvtzs w9, d0
rev w9, w9
str w9, [sp, #0x50]
b L_n51_audio_code_fffffff008639f98
L_n51_audio_code_fffffff008639f6c:
ldr w8, [x20]
cbnz w8, L_n51_audio_code_fffffff008639f80
mul x8, x27, x23
ldr w8, [x28, x8]
cbz w8, L_n51_audio_code_fffffff008639ec4
L_n51_audio_code_fffffff008639f80:
mov w8, #0x20
str w8, [sp, #0x40]
str wzr, [sp, #0x44]
str wzr, [sp, #0x48]
str wzr, [sp, #0x4c]
str wzr, [sp, #0x50]
L_n51_audio_code_fffffff008639f98:
ldr x9, [x19]
// 0xfffffff008639f9c: Codec virtual slot 332 -> 336
ldr x9, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w2, w8, #0xff
mov w1, #0x55
mov x0, x19
blr x9
mov w25, #1
L_n51_audio_code_fffffff008639fb4:
ldrb w2, [x24, x25]
ldr x8, [x19]
// 0xfffffff008639fbc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x55
mov x0, x19
blr x8
add x25, x25, #1
cmp x25, #0x14
b.ne L_n51_audio_code_fffffff008639fb4
add x27, x27, #1
cmp x27, #3
b.ne L_n51_audio_code_fffffff008639f6c
ldr x8, [x19]
// 0xfffffff008639fe8: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x54
mov x2, x21
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff00863a000: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x337
ldr w2, [sp, #0x20]
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff00863a018: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x306
mov x2, x22
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff00863a030: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x15b
ldr w2, [sp, #0x10]
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff00863a048: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x15c
ldr w2, [sp, #0xc]
mov x0, x19
blr x8
mov x20, #0
add x21, sp, #0x3c
add x22, sp, #0x38
L_n51_audio_code_fffffff00863a068:
ldrb w8, [x21, x20]
and w8, w8, #0xc0
cmp w8, #0x80
b.ne L_n51_audio_code_fffffff00863a090
ldrh w1, [x26, x20, lsl #1]
ldrb w2, [x22, x20]
ldr x8, [x19]
// 0xfffffff00863a084: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov x0, x19
blr x8
L_n51_audio_code_fffffff00863a090:
add x20, x20, #1
cmp x20, #4
b.ne L_n51_audio_code_fffffff00863a068
b L_n51_audio_code_fffffff00863a190
L_n51_audio_code_fffffff00863a0a0:
mov w0, #0x2c7
movk w0, #0xe000, lsl #16
b L_n51_audio_code_fffffff00863a194
L_n51_audio_code_fffffff00863a0ac:
tbnz w21, #1, L_n51_audio_code_fffffff00863a190
and w21, w21, #0x7e
orr w2, w21, #1
ldr x8, [x19]
// 0xfffffff00863a0bc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x54
mov x0, x19
blr x8
ldr x8, [x19]
// 0xfffffff00863a0d0: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x54
mov x2, x21
mov x0, x19
blr x8
mov x21, #0
add x20, x20, #8
add x22, sp, #0x40
mov x8, #0x3e20000000000000
dup v0.2d, x8
str q0, [sp, #0x20]
mov w23, #0x30
nop
adrp x8, _n51_audio_data_fffffff007157be0@PAGE
add x8, x8, _n51_audio_data_fffffff007157be0@PAGEOFF
ldr d8, [x8]
mov x8, #0x3e10000000000000
dup v0.2d, x8
str q0, [sp, #0x10]
L_n51_audio_code_fffffff00863a114:
mov x24, #0
L_n51_audio_code_fffffff00863a118:
ldr x8, [x19]
// 0xfffffff00863a11c: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x56
mov x0, x19
blr x8
strb w0, [x22, x24]
add x24, x24, #1
cmp x24, #0x14
b.ne L_n51_audio_code_fffffff00863a118
madd x8, x21, x23, x20
ldr d0, [sp, #0x40]
sshll v0.2d, v0.2s, #0
scvtf v0.2d, v0.2d
ldr q1, [sp, #0x20]
fmul v0.2d, v0.2d, v1.2d
stur q0, [x8, #8]
ldr w9, [sp, #0x48]
scvtf d0, w9
fmul d0, d0, d8
str d0, [x8, #0x18]
ldur d0, [sp, #0x4c]
neg v0.2s, v0.2s
sshll v0.2d, v0.2s, #0
scvtf v0.2d, v0.2d
ldr q1, [sp, #0x10]
fmul v0.2d, v0.2d, v1.2d
str q0, [x8, #0x20]
add x21, x21, #1
cmp x21, #3
b.ne L_n51_audio_code_fffffff00863a114
L_n51_audio_code_fffffff00863a190:
mov w0, #0
L_n51_audio_code_fffffff00863a194:
ldr x8, [sp, #0x58]
nop
nop 
adrp x9, _n51_audio_import_fffffff008893080@GOTPAGE
ldr x9, [x9, _n51_audio_import_fffffff008893080@GOTPAGEOFF]
ldr x9, [x9]
cmp x9, x8
b.ne L_n51_audio_code_fffffff00863a1d4
ldp x29, x30, [sp, #0xd0]
ldp x20, x19, [sp, #0xc0]
ldp x22, x21, [sp, #0xb0]
ldp x24, x23, [sp, #0xa0]
ldp x26, x25, [sp, #0x90]
ldp x28, x27, [sp, #0x80]
ldp d9, d8, [sp, #0x70]
ldp d11, d10, [sp, #0x60]
add sp, sp, #0xe0
ret 
L_n51_audio_code_fffffff00863a1d4:
bl _n51_audio_import_fffffff0075a84d0
.globl _n51_audio_code_fffffff00863a1d8
_n51_audio_code_fffffff00863a1d8:
mov w1, #0x45
mov w2, #0xa
mov w3, #0x77
mov w4, #0x5300
movk w4, #7, lsl #16
mov x5, #0
b _n51_audio_import_fffffff007f0994c
.globl _n51_audio_code_fffffff00863a1f4
_n51_audio_code_fffffff00863a1f4:
mov w1, #0x1b
mov w2, #0xa
mov w3, #0xc5
mov w4, #0x5300
movk w4, #7, lsl #16
mov x5, #0
b _n51_audio_import_fffffff007f0994c
.globl _n51_audio_code_fffffff00863a210
_n51_audio_code_fffffff00863a210:
nop
adrp x0, _n51_audio_data_fffffff00890e210@PAGE
add x0, x0, _n51_audio_data_fffffff00890e210@PAGEOFF
ret 
.globl _n51_audio_code_fffffff00863a21c
_n51_audio_code_fffffff00863a21c:
sub sp, sp, #0x80
stp x28, x27, [sp, #0x20]
stp x26, x25, [sp, #0x30]
stp x24, x23, [sp, #0x40]
stp x22, x21, [sp, #0x50]
stp x20, x19, [sp, #0x60]
stp x29, x30, [sp, #0x70]
add x29, sp, #0x70
mov x21, x4
mov x22, x3
mov x28, x2
mov x24, x1
mov x20, x0
add x8, x4, #4
cmp x8, #0x14
mov w9, #0x14
csel x8, x8, x9, hi
cmp x8, #0x104
mov w9, #0x104
csel x0, x8, x9, lo
bl _n51_audio_import_fffffff007c03d10
mov x19, x0
nop
adrp x8, _n51_audio_data_fffffff007157bf0@PAGE
add x8, x8, _n51_audio_data_fffffff007157bf0@PAGEOFF
ldr d0, [x8]
str d0, [x0]
mov w8, #0x36c0000
str w8, [x0, #8]
mov w8, #0x32
strh w8, [x0, #0xc]
cmp w28, #2
cset w8, eq
lsl w9, w8, #7
strb w9, [x0, #0xe]
mov w9, #0x36c
movk w9, #0x32, lsl #16
stur w9, [x0, #0xf]
bfi w24, w8, #7, #1
strb w24, [x0, #0x13]
// 0xfffffff00863a2b4: native AppleCSSPIAudio SPI nub 424 -> 408
ldr x0, [x20, #N51_AUDIO_SPI_NUB]
ldr x8, [x0]
// 0xfffffff00863a2bc: AppleARMSPIDevice virtual slot 174 -> 175
ldr x8, [x8, #1400]
mov w2, #0x14
mov x1, x19
mov x3, #0
mov x4, #0
mov x5, #0
mov x6, #0
blr x8
mov x25, x0
cbz w0, L_n51_audio_code_fffffff00863a38c
L_n51_audio_code_fffffff00863a2e4:
ldr x8, [x20]
// 0xfffffff00863a2e8: Codec virtual slot 60 -> 61
ldr x8, [x8, #488]
mov x0, x20
mov x1, #0
blr x8
ldr x8, [x20]
// 0xfffffff00863a2fc: Codec virtual slot 141 -> 142
ldr x8, [x8, #1136]
mov x1, x25
mov x0, x20
blr x8
ldr x8, [x20]
// 0xfffffff00863a310: Codec virtual slot 60 -> 61
ldr x8, [x8, #488]
mov x0, x20
mov x1, #0
blr x8
mov x21, x0
ldr x8, [x20]
// 0xfffffff00863a328: Codec virtual slot 141 -> 142
ldr x8, [x8, #1136]
mov x1, x25
mov x0, x20
blr x8
stp x21, x0, [sp]
nop
adrp x0, _n51_audio_import_fffffff007004000@GOTPAGE
ldr x0, [x0, _n51_audio_import_fffffff007004000@GOTPAGEOFF]
nop
adrp x1, _n51_audio_import_fffffff0088dc95c@GOTPAGE
ldr x1, [x1, _n51_audio_import_fffffff0088dc95c@GOTPAGEOFF]
nop
adrp x3, _n51_audio_data_fffffff0073ce8a9@PAGE
add x3, x3, _n51_audio_data_fffffff0073ce8a9@PAGEOFF
mov w2, #0
bl _n51_audio_import_fffffff007c14990
cbz x19, L_n51_audio_code_fffffff00863a368
L_n51_audio_code_fffffff00863a360:
mov x0, x19
bl _n51_audio_import_fffffff007c03d80
L_n51_audio_code_fffffff00863a368:
mov x0, x25
ldp x29, x30, [sp, #0x70]
ldp x20, x19, [sp, #0x60]
ldp x22, x21, [sp, #0x50]
ldp x24, x23, [sp, #0x40]
ldp x26, x25, [sp, #0x30]
ldp x28, x27, [sp, #0x20]
add sp, sp, #0x80
ret 
L_n51_audio_code_fffffff00863a38c:
str x22, [sp, #0x18]
cbz x21, L_n51_audio_code_fffffff00863a48c
mov x27, #0
add x24, x19, #4
cmp w28, #2
mov w8, #0x6c
cinc w8, w8, ne
str w8, [sp, #0x14]
mov w8, #0x34
cinc w22, w8, ne
mov x8, x21
L_n51_audio_code_fffffff00863a3b8:
ldr w9, [sp, #0x14]
strb w9, [x19]
mov w9, #3
strb w9, [x19, #1]
strb w22, [x19, #2]
subs x23, x8, #0x100
mov w9, #0x100
csel x26, x8, x9, lo
sub w8, w26, #1
strb w8, [x19, #3]
cmp w28, #2
b.ne L_n51_audio_code_fffffff00863a42c
ldr x8, [sp, #0x18]
add x1, x8, x27
mov x0, x24
mov x2, x26
bl _n51_audio_import_fffffff007599510
// 0xfffffff00863a3fc: native AppleCSSPIAudio SPI nub 424 -> 408
ldr x0, [x20, #N51_AUDIO_SPI_NUB]
add x2, x26, #4
ldr x8, [x0]
// 0xfffffff00863a408: AppleARMSPIDevice virtual slot 174 -> 175
ldr x8, [x8, #1400]
mov x1, x19
mov x3, #0
mov x4, #0
mov x5, #0
mov x6, #0
blr x8
cbz w0, L_n51_audio_code_fffffff00863a47c
b L_n51_audio_code_fffffff00863a4d0
L_n51_audio_code_fffffff00863a42c:
mov w1, #0
mov x0, x24
mov x2, x26
bl _n51_audio_import_fffffff007599740
// 0xfffffff00863a43c: native AppleCSSPIAudio SPI nub 424 -> 408
ldr x0, [x20, #N51_AUDIO_SPI_NUB]
add x2, x26, #4
ldr x8, [x0]
// 0xfffffff00863a448: AppleARMSPIDevice virtual slot 174 -> 175
ldr x8, [x8, #1400]
mov x1, x19
mov x3, x19
mov x4, x2
mov x5, #0
mov x6, #0
blr x8
cbnz w0, L_n51_audio_code_fffffff00863a4d0
ldr x8, [sp, #0x18]
add x0, x8, x27
mov x1, x24
mov x2, x26
bl _n51_audio_import_fffffff007599510
L_n51_audio_code_fffffff00863a47c:
add x27, x27, #0x100
mov x8, x23
cmp x27, x21
b.lo L_n51_audio_code_fffffff00863a3b8
L_n51_audio_code_fffffff00863a48c:
mov w8, #0x36c
movk w8, #0x32, lsl #16
str w8, [x19]
strb wzr, [x19, #4]
// 0xfffffff00863a49c: native AppleCSSPIAudio SPI nub 424 -> 408
ldr x0, [x20, #N51_AUDIO_SPI_NUB]
ldr x8, [x0]
// 0xfffffff00863a4a4: AppleARMSPIDevice virtual slot 174 -> 175
ldr x8, [x8, #1400]
mov w2, #5
mov x1, x19
mov x3, #0
mov x4, #0
mov x5, #0
mov x6, #0
blr x8
mov x25, x0
cbnz w0, L_n51_audio_code_fffffff00863a2e4
b L_n51_audio_code_fffffff00863a360
L_n51_audio_code_fffffff00863a4d0:
mov x25, x0
b L_n51_audio_code_fffffff00863a2e4
udf #0
.globl _n51_audio_code_fffffff00863a4dc
_n51_audio_code_fffffff00863a4dc:
b _n51_audio_import_fffffff007bd97b4
udf #0
.globl _n51_audio_code_fffffff00863a4e4
_n51_audio_code_fffffff00863a4e4:
b _n51_audio_import_fffffff007f1f7b8
.globl _n51_audio_code_fffffff00863a4e8
_n51_audio_code_fffffff00863a4e8:
stp x29, x30, [sp, #-0x10]!
mov x29, sp
bl _n51_audio_import_fffffff007f1f7b8
mov w1, #N51_AUDIO_MIKEY_SIZE
ldp x29, x30, [sp], #0x10
b _n51_audio_import_fffffff007bdc7b0
.globl _n51_audio_code_fffffff00863a500
_n51_audio_code_fffffff00863a500:
nop
adrp x0, _n51_audio_data_fffffff00890e928@PAGE
add x0, x0, _n51_audio_data_fffffff00890e928@PAGEOFF
ret 
.globl _n51_audio_code_fffffff00863a50c
_n51_audio_code_fffffff00863a50c:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov w0, #N51_AUDIO_MIKEY_SIZE
bl _n51_audio_import_fffffff007bdc8a0
mov x19, x0
nop
adrp x20, _n51_audio_data_fffffff00890e928@PAGE
add x20, x20, _n51_audio_data_fffffff00890e928@PAGEOFF
mov x1, x20
bl _n51_audio_import_fffffff007f1f794
nop
adrp x8, _n51_audio_data_fffffff00756f9f8@PAGE
add x8, x8, _n51_audio_data_fffffff00756f9f8@PAGEOFF
add x8, x8, #0x10
str x8, [x0]
mov x0, x20
bl _n51_audio_import_fffffff007bda200
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff00863a55c
_n51_audio_code_fffffff00863a55c:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x1
mov x20, x0
nop
adrp x1, _n51_audio_data_fffffff00890e1d8@PAGE
add x1, x1, _n51_audio_data_fffffff00890e1d8@PAGEOFF
mov x0, x19
bl _n51_audio_import_fffffff007bd8c40
str x0, [x20, #N51_AUDIO_MIKEY_CODEC]
cbz x0, L_n51_audio_code_fffffff00863a5a8
nop
nop 
adrp x8, _n51_audio_data_fffffff007463698@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff007463698@GOTPAGEOFF]
ldr x2, [x8]
mov x0, x20
mov x1, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x2
L_n51_audio_code_fffffff00863a5a8:
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff00863a5b4
_n51_audio_code_fffffff00863a5b4:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
nop
nop 
adrp x8, _n51_audio_data_fffffff0074637e8@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff0074637e8@GOTPAGEOFF]
ldr x8, [x8]
blr x8
mov w1, #1
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
b _n51_audio_import_fffffff007f1da90
.globl _n51_audio_code_fffffff00863a5e8
_n51_audio_code_fffffff00863a5e8:
ldr x8, [x0, #N51_AUDIO_MIKEY_CODEC]
ldr x0, [x8, #N51_AUDIO_CODEC_PRIVATE(144)]
ldr x8, [x0]
cbz w1, L_n51_audio_code_fffffff00863a600
// 0xfffffff00863a5f8: Generic virtual slot 21 -> 22
ldr x1, [x8, #176]
br x1
L_n51_audio_code_fffffff00863a600:
// 0xfffffff00863a600: Generic virtual slot 22 -> 23
ldr x1, [x8, #184]
br x1
.globl _n51_audio_code_fffffff00863a608
_n51_audio_code_fffffff00863a608:
ldr x0, [x0, #N51_AUDIO_MIKEY_CODEC]
add w8, w1, #0x6a
ldr x9, [x0]
// 0xfffffff00863a614: Codec virtual slot 333 -> 337
ldr x2, [x9, #N51_AUDIO_CODEC_SLOT_333]
and w1, w8, #0xffff
br x2
.globl _n51_audio_code_fffffff00863a620
_n51_audio_code_fffffff00863a620:
ldr x0, [x0, #N51_AUDIO_MIKEY_CODEC]
add w8, w1, #0x6a
ldr x9, [x0]
// 0xfffffff00863a62c: Codec virtual slot 332 -> 336
ldr x3, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w1, w8, #0xffff
br x3
.globl _n51_audio_code_fffffff00863a638
_n51_audio_code_fffffff00863a638:
ldr x0, [x0, #N51_AUDIO_MIKEY_CODEC]
add w8, w1, #0x6a
ldr x9, [x0]
// 0xfffffff00863a644: Codec virtual slot 336 -> 340
ldr x4, [x9, #N51_AUDIO_CODEC_SLOT_336]
and w1, w8, #0xffff
br x4
.globl _n51_audio_code_fffffff00863a650
_n51_audio_code_fffffff00863a650:
ldr x0, [x0, #N51_AUDIO_MIKEY_CODEC]
add w8, w1, #8
ldr x9, [x0]
// 0xfffffff00863a65c: Codec virtual slot 333 -> 337
ldr x2, [x9, #N51_AUDIO_CODEC_SLOT_333]
and w1, w8, #0xffff
br x2
.globl _n51_audio_code_fffffff00863a668
_n51_audio_code_fffffff00863a668:
ldr x0, [x0, #N51_AUDIO_MIKEY_CODEC]
add w8, w1, #8
ldr x9, [x0]
// 0xfffffff00863a674: Codec virtual slot 332 -> 336
ldr x3, [x9, #N51_AUDIO_CODEC_SLOT_332]
and w1, w8, #0xffff
br x3
.globl _n51_audio_code_fffffff00863a680
_n51_audio_code_fffffff00863a680:
ldr x0, [x0, #N51_AUDIO_MIKEY_CODEC]
add w8, w1, #8
ldr x9, [x0]
// 0xfffffff00863a68c: Codec virtual slot 336 -> 340
ldr x4, [x9, #N51_AUDIO_CODEC_SLOT_336]
and w1, w8, #0xffff
br x4
.globl _n51_audio_code_fffffff00863a698
_n51_audio_code_fffffff00863a698:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
ldr x0, [x0, #N51_AUDIO_MIKEY_CODEC]
cmp w1, #0
mov w8, #0x40
csel w3, wzr, w8, ne
ldr x8, [x0]
// 0xfffffff00863a6bc: Codec virtual slot 336 -> 340
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_336]
mov w9, #0x80
csel w20, wzr, w9, ne
mov w1, #0x242
mov w2, #0x40
blr x8
ldr x0, [x19, #N51_AUDIO_MIKEY_CODEC]
ldr x8, [x0]
// 0xfffffff00863a6dc: Codec virtual slot 332 -> 336
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x9906
mov x2, x20
blr x8
mov w0, #0
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff00863a6fc
_n51_audio_code_fffffff00863a6fc:
stp x29, x30, [sp, #-0x10]!
mov x29, sp
ldr x0, [x0, #N51_AUDIO_MIKEY_CODEC]
ldr x8, [x0]
// 0xfffffff00863a70c: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x4b
blr x8
ubfx w0, w0, #6, #1
ldp x29, x30, [sp], #0x10
ret 
.globl _n51_audio_code_fffffff00863a724
_n51_audio_code_fffffff00863a724:
stp x29, x30, [sp, #-0x10]!
mov x29, sp
ldr x0, [x0, #N51_AUDIO_MIKEY_CODEC]
ldr x8, [x0]
// 0xfffffff00863a734: Codec virtual slot 333 -> 337
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_333]
mov w1, #0x242
blr x8
tst w0, #0x20
cset w0, eq
ldp x29, x30, [sp], #0x10
ret 
.globl _n51_audio_code_fffffff00863a750
_n51_audio_code_fffffff00863a750:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x19, x2
mov x21, x1
mov x20, x0
cbnz w1, L_n51_audio_code_fffffff00863a794
ldr x8, [x20, #N51_AUDIO_MIKEY_CODEC]
ldrb w9, [x8, #N51_AUDIO_CODEC_PRIVATE(16)]
cbz w9, L_n51_audio_code_fffffff00863a794
ldr x0, [x8, #N51_AUDIO_CODEC_PRIVATE(8)]
ldr x8, [x0]
// 0xfffffff00863a784: Generic virtual slot 38 -> 39
ldr x8, [x8, #312]
blr x8
ldr x8, [x20, #N51_AUDIO_MIKEY_CODEC]
strb wzr, [x8, #N51_AUDIO_CODEC_PRIVATE(16)]
L_n51_audio_code_fffffff00863a794:
nop
nop 
adrp x8, _n51_audio_data_fffffff0074638b8@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff0074638b8@GOTPAGEOFF]
ldr x3, [x8]
mov x1, x21
mov x2, x19
mov x0, x20
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x3
.globl _n51_audio_code_fffffff00863a7bc
_n51_audio_code_fffffff00863a7bc:
b _n51_audio_import_fffffff007bd97b4
udf #0
.globl _n51_audio_code_fffffff00863a7c4
_n51_audio_code_fffffff00863a7c4:
b _n51_audio_import_fffffff00863d8dc
.globl _n51_audio_code_fffffff00863a7c8
_n51_audio_code_fffffff00863a7c8:
stp x29, x30, [sp, #-0x10]!
mov x29, sp
bl _n51_audio_import_fffffff00863d8dc
mov w1, #0x4f0
ldp x29, x30, [sp], #0x10
b _n51_audio_import_fffffff007bdc7b0
.globl _n51_audio_code_fffffff00863a7e0
_n51_audio_code_fffffff00863a7e0:
nop
adrp x0, _n51_audio_data_fffffff00890e950@PAGE
add x0, x0, _n51_audio_data_fffffff00890e950@PAGEOFF
ret 
.globl _n51_audio_code_fffffff00863a7ec
_n51_audio_code_fffffff00863a7ec:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov w0, #0x4f0
bl _n51_audio_import_fffffff007bdc8a0
mov x19, x0
nop
adrp x20, _n51_audio_data_fffffff00890e950@PAGE
add x20, x20, _n51_audio_data_fffffff00890e950@PAGEOFF
mov x1, x20
bl _n51_audio_import_fffffff00863d8b8
nop
adrp x8, _n51_audio_data_fffffff007570338@PAGE
add x8, x8, _n51_audio_data_fffffff007570338@PAGEOFF
add x8, x8, #0x10
str x8, [x0]
mov x0, x20
bl _n51_audio_import_fffffff007bda200
mov x0, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff00863a83c
_n51_audio_code_fffffff00863a83c:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x1
mov x20, x0
nop
adrp x1, _n51_audio_data_fffffff00890e1d8@PAGE
add x1, x1, _n51_audio_data_fffffff00890e1d8@PAGEOFF
mov x0, x19
bl _n51_audio_import_fffffff007bd8c40
str x0, [x20, #0x4e8]
cbz x0, L_n51_audio_code_fffffff00863a888
nop
adrp x8, _n51_audio_data_fffffff007570ec8@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff007570ec8@GOTPAGEOFF]
adrp x8, _n51_audio_data_fffffff007571438@GOTPAGE
ldr x8, [x8, _n51_audio_data_fffffff007571438@GOTPAGEOFF]
ldr x2, [x8]
mov x0, x20
mov x1, x19
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
br x2
L_n51_audio_code_fffffff00863a888:
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff00863a894
_n51_audio_code_fffffff00863a894:
mov w0, #1
ret 
.globl _n51_audio_code_fffffff00863a89c
_n51_audio_code_fffffff00863a89c:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x0
ldr x0, [x0, #0x4e8]
ldr x8, [x0]
// 0xfffffff00863a8b4: Codec virtual slot 271 -> 275
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_271]
blr x8
cbz w0, L_n51_audio_code_fffffff00863a8d0
ldr x0, [x19, #0x4e8]
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
b _n51_audio_code_fffffff008635ef4
L_n51_audio_code_fffffff00863a8d0:
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff00863a8dc
_n51_audio_code_fffffff00863a8dc:
ldr x0, [x0, #0x4e8]
cmp w1, #1
mov w8, #7
mov w9, #3
csel w8, w9, w8, eq
cmp w1, #0
mov w9, #2
csel w2, w9, w8, eq
ldr x8, [x0]
// 0xfffffff00863a900: Codec virtual slot 332 -> 336
ldr x3, [x8, #N51_AUDIO_CODEC_SLOT_332]
mov w1, #0x550
br x3
.globl _n51_audio_code_fffffff00863a90c
_n51_audio_code_fffffff00863a90c:
ubfx x10, x3, #0x10, #0x10
and w8, w3, #0xffff
lsl w11, w8, #1
add w9, w11, w3, uxth
lsl w12, w10, #2
add w13, w12, w3, lsr #16
cmp w9, w13, lsl #4
b.eq L_n51_audio_code_fffffff00863a9a0
lsl w14, w8, #2
mov w12, #0x93
mul w12, w10, w12
cmp w14, w12
b.eq L_n51_audio_code_fffffff00863a9a0
add w14, w10, w10, lsl #2
lsl w14, w14, #3
cmp w8, w14
b.eq L_n51_audio_code_fffffff00863a9a0
lsl w13, w13, #4
add w10, w10, w10, lsl #2
cmp w9, w10, lsl #5
cset w14, eq
cmp w11, w12
cset w11, eq
orr w11, w14, w11
cmp w8, w13
cset w13, eq
orr w11, w13, w11
cmp w9, w10, lsl #6
cset w9, eq
orr w9, w9, w11
cmp w8, w12
cset w11, eq
orr w9, w11, w9
cmp w8, w10, lsl #5
cset w8, eq
orr w0, w8, w9
ret 
L_n51_audio_code_fffffff00863a9a0:
mov w0, #1
ret 
.globl _n51_audio_code_fffffff00863a9a8
_n51_audio_code_fffffff00863a9a8:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x20, x0
mov w0, #9
bl _n51_audio_import_fffffff007bde280
mov x19, x0
ldr x0, [x20, #0x4e8]
ldr x8, [x0]
// 0xfffffff00863a9d0: Codec virtual slot 195 -> 199
ldr x8, [x8, #N51_AUDIO_CODEC_SLOT_195]
blr x8
mov x8, x0
ldr x0, [x0]
cbz x0, L_n51_audio_code_fffffff00863aa20
add x21, x8, #8
L_n51_audio_code_fffffff00863a9e8:
mov w1, #0x40
bl _n51_audio_import_fffffff007c01868
mov x20, x0
ldr x8, [x19]
// 0xfffffff00863a9f8: Generic virtual slot 28 -> 29
ldr x8, [x8, #232]
mov x0, x19
mov x1, x20
blr x8
ldr x8, [x20]
ldr x8, [x8, #0x28]
mov x0, x20
blr x8
ldr x0, [x21], #8
cbnz x0, L_n51_audio_code_fffffff00863a9e8
L_n51_audio_code_fffffff00863aa20:
mov x0, x19
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
.globl _n51_audio_code_fffffff00863aa34
_n51_audio_code_fffffff00863aa34:
sub sp, sp, #0x30
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x19, x1
mov x20, x0
cmp w2, #1
b.eq L_n51_audio_code_fffffff00863aa70
cmp w2, #2
b.ne L_n51_audio_code_fffffff00863aa7c
ldr w8, [x3, #0x1c]
cmp w8, #5
b.hs L_n51_audio_code_fffffff00863aa7c
L_n51_audio_code_fffffff00863aa68:
mov w0, #1
b L_n51_audio_code_fffffff00863aa9c
L_n51_audio_code_fffffff00863aa70:
ldr w8, [x3, #0x1c]
cmp w8, #7
b.lo L_n51_audio_code_fffffff00863aa68
L_n51_audio_code_fffffff00863aa7c:
ldr x0, [x3]
add x1, sp, #0xc
bl _n51_audio_import_fffffff007f2661c
cbz w0, L_n51_audio_code_fffffff00863aa9c
ldr w2, [sp, #0xc]
mov x0, x20
mov x1, x19
bl _n51_audio_import_fffffff00863d680
L_n51_audio_code_fffffff00863aa9c:
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
add sp, sp, #0x30
ret 
.globl _n51_audio_code_fffffff00863aaac
_n51_audio_code_fffffff00863aaac:
sub sp, sp, #0x50
stp x24, x23, [sp, #0x10]
stp x22, x21, [sp, #0x20]
stp x20, x19, [sp, #0x30]
stp x29, x30, [sp, #0x40]
add x29, sp, #0x40
mov x19, x4
mov x21, x3
mov x20, x2
mov x23, x1
mov x22, x0
add x1, sp, #0xc
mov x0, x2
bl _n51_audio_import_fffffff007f2661c
ldr w2, [sp, #0xc]
mov x0, x22
mov x1, x23
bl _n51_audio_import_fffffff00863d680
mov x24, x0
cbz w0, L_n51_audio_code_fffffff00863ab04
ldr w2, [sp, #0xc]
b L_n51_audio_code_fffffff00863ab10
L_n51_audio_code_fffffff00863ab04:
mov w2, #0xa0
movk w2, #1, lsl #16
str w2, [sp, #0xc]
L_n51_audio_code_fffffff00863ab10:
ldr x8, [x22]
// 0xfffffff00863ab14: Bus virtual slot 210 -> 211
ldr x8, [x8, #1688]
add x3, sp, #8
add x4, sp, #4
mov x0, x22
mov x1, x23
blr x8
mov x23, x0
ldr x0, [x22, #0x4e8]
ldr w3, [sp, #8]
cbz w24, L_n51_audio_code_fffffff00863ab6c
mov w4, #0xbb80
mov w1, #0
mov w2, #0
mov x5, x20
bl _n51_audio_import_fffffff007f0994c
str w0, [x21]
ldr x0, [x22, #0x4e8]
ldr w3, [sp, #4]
mov w4, #0xbb80
mov w1, #0
mov w2, #0
b L_n51_audio_code_fffffff00863abb4
L_n51_audio_code_fffffff00863ab6c:
mov w24, #0xa
mov w8, #0x1e
madd w3, w3, w24, w8
mov w1, #0x45
mov w2, #0xa
mov w4, #0x5300
movk w4, #7, lsl #16
mov x5, x20
bl _n51_audio_import_fffffff007f0994c
str w0, [x21]
ldr x0, [x22, #0x4e8]
ldr w8, [sp, #4]
mul w8, w8, w24
add w3, w8, #0x8d
mov w1, #0x1b
mov w2, #0xa
mov w4, #0x5300
movk w4, #7, lsl #16
L_n51_audio_code_fffffff00863abb4:
mov x5, x20
bl _n51_audio_import_fffffff007f0994c
str w0, [x19]
mov x0, x23
ldp x29, x30, [sp, #0x40]
ldp x20, x19, [sp, #0x30]
ldp x22, x21, [sp, #0x20]
ldp x24, x23, [sp, #0x10]
add sp, sp, #0x50
ret 
.globl _n51_audio_code_fffffff00863abdc
_n51_audio_code_fffffff00863abdc:
b _n51_audio_import_fffffff007bd97b4
.globl _n51_audio_code_fffffff00863abe0
_n51_audio_code_fffffff00863abe0:
ldr x8, [x0]
// 0xfffffff00863abe4: Codec virtual slot 174 -> 175
ldr x2, [x8, #1400]
mov w1, #0
br x2
.globl _n51_audio_code_fffffff00863abf0
_n51_audio_code_fffffff00863abf0:
ldr w8, [x0, #0x90]
cmp w8, #4
cset w0, eq
ret 
.globl _n51_audio_code_fffffff00863ac00
_n51_audio_code_fffffff00863ac00:
ldr w8, [x0, #0x90]
sub w8, w8, #5
cmp w8, #4
cset w0, lo
ret 
.globl _n51_audio_code_fffffff00863ac14
_n51_audio_code_fffffff00863ac14:
nop
adrp x0, _n51_audio_data_fffffff00736297f@PAGE
add x0, x0, _n51_audio_data_fffffff00736297f@PAGEOFF
ret 
.globl _n51_audio_code_fffffff00863ac20
_n51_audio_code_fffffff00863ac20:
b _n51_audio_import_fffffff007bd97b4
.globl _n51_audio_code_fffffff00863ac24
_n51_audio_code_fffffff00863ac24:
mov w0, #0
ret 
.globl _n51_audio_code_fffffff00863ac2c
_n51_audio_code_fffffff00863ac2c:
b _n51_audio_import_fffffff007bd97b4
.globl _n51_audio_code_fffffff00863ac30
_n51_audio_code_fffffff00863ac30:
mov w0, #0
ret 
.globl _n51_audio_code_fffffff00863ac38
_n51_audio_code_fffffff00863ac38:
stp x26, x25, [sp, #-0x50]!
stp x24, x23, [sp, #0x10]
stp x22, x21, [sp, #0x20]
stp x20, x19, [sp, #0x30]
stp x29, x30, [sp, #0x40]
add x29, sp, #0x40
nop
adrp x0, _n51_audio_data_fffffff00890e1d8@PAGE
add x0, x0, _n51_audio_data_fffffff00890e1d8@PAGEOFF
nop
adrp x1, _n51_audio_data_fffffff00736261f@PAGE
add x1, x1, _n51_audio_data_fffffff00736261f@PAGEOFF
nop
adrp x2, _n51_audio_import_fffffff0088e2af8@GOTPAGE
ldr x2, [x2, _n51_audio_import_fffffff0088e2af8@GOTPAGEOFF]
mov w3, #N51_AUDIO_CODEC_SIZE
bl _n51_audio_import_fffffff007bd8aac
nop
adrp x8, _n51_audio_data_fffffff00756f920@PAGE
add x8, x8, _n51_audio_data_fffffff00756f920@PAGEOFF
add x8, x8, #0x10
str x8, [x0]
nop
adrp x0, _n51_audio_data_fffffff007362631@PAGE
add x0, x0, _n51_audio_data_fffffff007362631@PAGEOFF
bl _n51_audio_import_fffffff007c0b188
nop
adrp x8, _n51_audio_data_fffffff00890e200@PAGE
add x8, x8, _n51_audio_data_fffffff00890e200@PAGEOFF
str x0, [x8]
nop
adrp x0, _n51_audio_data_fffffff007362635@PAGE
add x0, x0, _n51_audio_data_fffffff007362635@PAGEOFF
bl _n51_audio_import_fffffff007c0b188
nop
adrp x8, _n51_audio_data_fffffff00890e208@PAGE
add x8, x8, _n51_audio_data_fffffff00890e208@PAGEOFF
str x0, [x8]
mov w19, #3
mov w21, #0x20
mov w1, #0x20
mov w0, #3
bl _n51_audio_import_fffffff007c01868
nop
adrp x22, _n51_audio_data_fffffff00890e210@PAGE
add x22, x22, _n51_audio_data_fffffff00890e210@PAGEOFF
str x0, [x22]
mov w1, #0x20
mov w0, #0xbb80
bl _n51_audio_import_fffffff007c01868
str x0, [x22, #8]
mov w1, #0x20
mov x0, #-2
bl _n51_audio_import_fffffff007c01868
str x0, [x22, #0x10]
mov w20, #2
mov w1, #0x20
mov w0, #2
bl _n51_audio_import_fffffff007c01868
str x0, [x22, #0x18]
mov w14, #0x3130
movk w14, #0x5e30, lsl #16
add w9, w14, #7
nop
adrp x8, _n51_audio_data_fffffff00890e230@PAGE
add x8, x8, _n51_audio_data_fffffff00890e230@PAGEOFF
str w9, [x8]
mov w9, #0x301
strh w9, [x8, #4]
mov w12, #0x80
strb w12, [x8, #6]
add w10, w14, #1
str w10, [x8, #8]
strh w9, [x8, #0xc]
strb w20, [x8, #0xe]
str w14, [x8, #0x10]
strh w9, [x8, #0x14]
mov w11, #1
strb w11, [x8, #0x16]
add w9, w14, #0x107
str w9, [x8, #0x18]
mov w10, #0x302
strh w10, [x8, #0x1c]
strb w12, [x8, #0x1e]
add w9, w14, #0x106
str w9, [x8, #0x20]
strh w10, [x8, #0x24]
mov w9, #0x40
strb w9, [x8, #0x26]
add w13, w14, #0x105
str w13, [x8, #0x28]
strh w10, [x8, #0x2c]
strb w21, [x8, #0x2e]
add w13, w14, #0x104
str w13, [x8, #0x30]
strh w10, [x8, #0x34]
mov w0, #0x10
strb w0, [x8, #0x36]
add w13, w14, #0x103
str w13, [x8, #0x38]
strh w10, [x8, #0x3c]
mov w1, #8
strb w1, [x8, #0x3e]
add w10, w14, #0x206
str w10, [x8, #0x40]
mov w13, #0x303
strh w13, [x8, #0x44]
mov w10, #0xc0
strb w10, [x8, #0x46]
add w15, w14, #0x204
str w15, [x8, #0x48]
strh w13, [x8, #0x4c]
mov w15, #0x30
strb w15, [x8, #0x4e]
add w15, w14, #0x202
str w15, [x8, #0x50]
strh w13, [x8, #0x54]
mov w15, #0xc
strb w15, [x8, #0x56]
add w15, w14, #0x201
str w15, [x8, #0x58]
strh w13, [x8, #0x5c]
strb w20, [x8, #0x5e]
add w15, w14, #0x200
str w15, [x8, #0x60]
strh w13, [x8, #0x64]
strb w11, [x8, #0x66]
add w13, w14, #0x307
str w13, [x8, #0x68]
mov w13, #0x304
strh w13, [x8, #0x6c]
strb w12, [x8, #0x6e]
add w15, w14, #0x306
str w15, [x8, #0x70]
strh w13, [x8, #0x74]
strb w9, [x8, #0x76]
add w15, w14, #0x305
str w15, [x8, #0x78]
strh w13, [x8, #0x7c]
strb w21, [x8, #0x7e]
add w13, w14, #0x407
str w13, [x8, #0x80]
mov w13, #0x305
strh w13, [x8, #0x84]
strb w12, [x8, #0x86]
add w15, w14, #0x406
str w15, [x8, #0x88]
strh w13, [x8, #0x8c]
strb w9, [x8, #0x8e]
add w15, w14, #0x405
str w15, [x8, #0x90]
strh w13, [x8, #0x94]
strb w21, [x8, #0x96]
add w15, w14, #0x404
str w15, [x8, #0x98]
strh w13, [x8, #0x9c]
strb w0, [x8, #0x9e]
add w15, w14, #0x403
str w15, [x8, #0xa0]
strh w13, [x8, #0xa4]
strb w1, [x8, #0xa6]
add w15, w14, #0x402
str w15, [x8, #0xa8]
strh w13, [x8, #0xac]
mov w3, #4
strb w3, [x8, #0xae]
add w15, w14, #0x401
str w15, [x8, #0xb0]
strh w13, [x8, #0xb4]
strb w20, [x8, #0xb6]
add w15, w14, #0x400
str w15, [x8, #0xb8]
strh w13, [x8, #0xbc]
strb w11, [x8, #0xbe]
add w13, w14, #0x507
str w13, [x8, #0xc0]
mov w13, #0x306
strh w13, [x8, #0xc4]
strb w12, [x8, #0xc6]
add w15, w14, #0x506
str w15, [x8, #0xc8]
strh w13, [x8, #0xcc]
strb w9, [x8, #0xce]
add w15, w14, #0x505
str w15, [x8, #0xd0]
strh w13, [x8, #0xd4]
strb w21, [x8, #0xd6]
add w15, w14, #0x504
str w15, [x8, #0xd8]
strh w13, [x8, #0xdc]
strb w0, [x8, #0xde]
add w15, w14, #0x503
str w15, [x8, #0xe0]
strh w13, [x8, #0xe4]
strb w1, [x8, #0xe6]
add w15, w14, #0x502
str w15, [x8, #0xe8]
strh w13, [x8, #0xec]
strb w3, [x8, #0xee]
add w15, w14, #0x501
str w15, [x8, #0xf0]
strh w13, [x8, #0xf4]
strb w20, [x8, #0xf6]
add w15, w14, #0x500
str w15, [x8, #0xf8]
strh w13, [x8, #0xfc]
strb w11, [x8, #0xfe]
add w13, w14, #0x600
str w13, [x8, #0x100]
mov w13, #0x307
strh w13, [x8, #0x104]
mov w13, #0xff
strb w13, [x8, #0x106]
add w15, w14, #0x700
str w15, [x8, #0x108]
mov w15, #0x308
strh w15, [x8, #0x10c]
strb w13, [x8, #0x10e]
add w15, w14, #0x800
str w15, [x8, #0x110]
mov w15, #0x309
strh w15, [x8, #0x114]
strb w13, [x8, #0x116]
add w14, w14, #1, lsl #12
str w14, [x8, #0x118]
mov w14, #0x30a
strh w14, [x8, #0x11c]
strb w13, [x8, #0x11e]
mov w17, #0x4230
movk w17, #0x5e30, lsl #16
add w14, w17, #4
str w14, [x8, #0x120]
mov w14, #0x30b
strh w14, [x8, #0x124]
mov w16, #0xf0
strb w16, [x8, #0x126]
str w17, [x8, #0x128]
strh w14, [x8, #0x12c]
mov w15, #0xf
strb w15, [x8, #0x12e]
add w14, w17, #0x107
str w14, [x8, #0x130]
mov w14, #0x30c
strh w14, [x8, #0x134]
strb w12, [x8, #0x136]
add w2, w17, #0x106
str w2, [x8, #0x138]
strh w14, [x8, #0x13c]
strb w9, [x8, #0x13e]
add w14, w17, #0x200
str w14, [x8, #0x140]
mov w14, #0x30d
strh w14, [x8, #0x144]
mov w14, #7
strb w14, [x8, #0x146]
add w2, w17, #0x304
str w2, [x8, #0x148]
mov w2, #0x30e
strh w2, [x8, #0x14c]
strb w16, [x8, #0x14e]
add w4, w17, #0x301
str w4, [x8, #0x150]
strh w2, [x8, #0x154]
mov w4, #0xe
strb w4, [x8, #0x156]
add w2, w17, #0x404
str w2, [x8, #0x158]
mov w2, #0x30f
strh w2, [x8, #0x15c]
strb w16, [x8, #0x15e]
add w17, w17, #0x401
str w17, [x8, #0x160]
strh w2, [x8, #0x164]
strb w4, [x8, #0x166]
mov w2, #0x3031
movk w2, #0x5e31, lsl #16
add w17, w2, #3
str w17, [x8, #0x168]
mov w17, #0x310
strh w17, [x8, #0x16c]
strb w16, [x8, #0x16e]
str w2, [x8, #0x170]
strh w17, [x8, #0x174]
strb w4, [x8, #0x176]
add w17, w2, #0x103
str w17, [x8, #0x178]
mov w17, #0x311
strh w17, [x8, #0x17c]
strb w16, [x8, #0x17e]
add w5, w2, #0x100
str w5, [x8, #0x180]
strh w17, [x8, #0x184]
strb w4, [x8, #0x186]
add w17, w2, #0x1ff
str w17, [x8, #0x188]
mov w17, #0x312
strh w17, [x8, #0x18c]
mov w17, #0x7f
strb w17, [x8, #0x18e]
add w5, w2, #0x2ff
str w5, [x8, #0x190]
mov w5, #0x313
strh w5, [x8, #0x194]
strb w13, [x8, #0x196]
add w5, w2, #0x3ff
str w5, [x8, #0x198]
mov w5, #0x314
strh w5, [x8, #0x19c]
strb w17, [x8, #0x19e]
add w5, w2, #0x4ff
str w5, [x8, #0x1a0]
mov w5, #0x315
strh w5, [x8, #0x1a4]
strb w13, [x8, #0x1a6]
add w5, w2, #0x606
str w5, [x8, #0x1a8]
mov w5, #0x316
strh w5, [x8, #0x1ac]
strb w12, [x8, #0x1ae]
add w6, w2, #0x605
str w6, [x8, #0x1b0]
strh w5, [x8, #0x1b4]
strb w9, [x8, #0x1b6]
add w6, w2, #0x604
str w6, [x8, #0x1b8]
strh w5, [x8, #0x1bc]
strb w21, [x8, #0x1be]
add w6, w2, #0x603
str w6, [x8, #0x1c0]
strh w5, [x8, #0x1c4]
strb w0, [x8, #0x1c6]
add w6, w2, #0x602
str w6, [x8, #0x1c8]
strh w5, [x8, #0x1cc]
strb w1, [x8, #0x1ce]
add w6, w2, #0x601
str w6, [x8, #0x1d0]
strh w5, [x8, #0x1d4]
strb w3, [x8, #0x1d6]
add w6, w2, #0x600
str w6, [x8, #0x1d8]
strh w5, [x8, #0x1dc]
strb w20, [x8, #0x1de]
add w2, w2, #0x6ff
str w2, [x8, #0x1e0]
mov w2, #0x317
strh w2, [x8, #0x1e4]
strb w15, [x8, #0x1e6]
mov w5, #0x4130
movk w5, #0x5e31, lsl #16
str w5, [x8, #0x1e8]
mov w2, #0x31a
strh w2, [x8, #0x1ec]
strb w15, [x8, #0x1ee]
add w2, w5, #0x100
str w2, [x8, #0x1f0]
mov w2, #0x31b
strh w2, [x8, #0x1f4]
strb w15, [x8, #0x1f6]
add w2, w5, #0x200
str w2, [x8, #0x1f8]
mov w2, #0x31c
strh w2, [x8, #0x1fc]
strb w15, [x8, #0x1fe]
add w2, w5, #0x307
str w2, [x8, #0x200]
mov w2, #0x31d
strh w2, [x8, #0x204]
strb w12, [x8, #0x206]
add w6, w5, #0x300
str w6, [x8, #0x208]
strh w2, [x8, #0x20c]
strb w15, [x8, #0x20e]
add w2, w5, #0x404
str w2, [x8, #0x210]
mov w6, #0x31e
strh w6, [x8, #0x214]
mov w2, #0x70
strb w2, [x8, #0x216]
add w7, w5, #0x400
str w7, [x8, #0x218]
strh w6, [x8, #0x21c]
strb w14, [x8, #0x21e]
add w5, w5, #0x504
str w5, [x8, #0x220]
mov w5, #0x31f
strh w5, [x8, #0x224]
strb w2, [x8, #0x226]
mov w5, #0x3030
movk w5, #0x5e32, lsl #16
add w6, w5, #4
str w6, [x8, #0x228]
mov w6, #0x320
strh w6, [x8, #0x22c]
strb w16, [x8, #0x22e]
str w5, [x8, #0x230]
strh w6, [x8, #0x234]
strb w15, [x8, #0x236]
add w6, w5, #0x107
str w6, [x8, #0x238]
mov w6, #0x321
strh w6, [x8, #0x23c]
strb w12, [x8, #0x23e]
add w7, w5, #0x102
str w7, [x8, #0x240]
strh w6, [x8, #0x244]
mov w6, #0x7c
strb w6, [x8, #0x246]
add w7, w5, #0x207
str w7, [x8, #0x248]
mov w7, #0x322
strh w7, [x8, #0x24c]
strb w12, [x8, #0x24e]
add w22, w5, #0x202
str w22, [x8, #0x250]
strh w7, [x8, #0x254]
strb w6, [x8, #0x256]
add w6, w5, #0x307
str w6, [x8, #0x258]
mov w6, #0x323
strh w6, [x8, #0x25c]
strb w12, [x8, #0x25e]
add w7, w5, #0x306
str w7, [x8, #0x260]
strh w6, [x8, #0x264]
strb w9, [x8, #0x266]
add w7, w5, #0x305
str w7, [x8, #0x268]
strh w6, [x8, #0x26c]
strb w21, [x8, #0x26e]
add w7, w5, #0x304
str w7, [x8, #0x270]
strh w6, [x8, #0x274]
strb w0, [x8, #0x276]
add w7, w5, #0x300
str w7, [x8, #0x278]
strh w6, [x8, #0x27c]
strb w14, [x8, #0x27e]
add w6, w5, #0x406
str w6, [x8, #0x280]
mov w6, #0x324
strh w6, [x8, #0x284]
strb w10, [x8, #0x286]
add w7, w5, #0x400
str w7, [x8, #0x288]
strh w6, [x8, #0x28c]
mov w6, #0x3f
strb w6, [x8, #0x28e]
add w7, w5, #0x507
str w7, [x8, #0x290]
add w7, w5, #0x506
str w7, [x8, #0x298]
strb w6, [x8, #0x2c6]
add w7, w5, #0x707
str w7, [x8, #0x2c8]
mov w7, #0x3933
movk w7, #0x5e33, lsl #16
mov w22, #0x33d
add w23, w7, #0xafd
str w23, [x8, #0x440]
strh w22, [x8, #0x444]
strb w11, [x8, #0x446]
add w23, w7, #0xc04
str w23, [x8, #0x448]
add w23, w7, #0xb03
strb w21, [x8, #0x436]
add w24, w7, #0xaff
str w24, [x8, #0x438]
strh w22, [x8, #0x43c]
strb w3, [x8, #0x43e]
str w23, [x8, #0x428]
strh w22, [x8, #0x42c]
strb w9, [x8, #0x42e]
add w23, w7, #0xb02
str w23, [x8, #0x430]
strh w22, [x8, #0x434]
mov w23, #0x33c
strb w1, [x8, #0x41e]
add w24, w7, #0xb04
str w24, [x8, #0x420]
strh w22, [x8, #0x424]
strb w12, [x8, #0x426]
strb w12, [x8, #0x406]
strh w23, [x8, #0x414]
strb w0, [x8, #0x416]
add w22, w7, #0xa00
str w22, [x8, #0x418]
strh w23, [x8, #0x41c]
add w22, w7, #0xa03
str w22, [x8, #0x408]
strh w23, [x8, #0x40c]
strb w9, [x8, #0x40e]
add w22, w7, #0xa01
str w22, [x8, #0x410]
mov w22, #0x33b
add w24, w7, #0xa04
str w24, [x8, #0x400]
add w24, w7, #0x8fe
strb w11, [x8, #0x3fe]
strh w23, [x8, #0x404]
str w24, [x8, #0x3f0]
strh w22, [x8, #0x3f4]
strb w20, [x8, #0x3f6]
add w23, w7, #0x8fd
str w23, [x8, #0x3f8]
strh w22, [x8, #0x3fc]
add w23, w7, #0x901
strb w1, [x8, #0x3e6]
add w24, w7, #0x8ff
str w24, [x8, #0x3e8]
strh w22, [x8, #0x3ec]
strb w3, [x8, #0x3ee]
str w23, [x8, #0x3d8]
strh w22, [x8, #0x3dc]
strb w0, [x8, #0x3de]
add w23, w7, #0x900
str w23, [x8, #0x3e0]
strh w22, [x8, #0x3e4]
strh w22, [x8, #0x3cc]
strb w9, [x8, #0x3ce]
add w23, w7, #0x902
str w23, [x8, #0x3d0]
strh w22, [x8, #0x3d4]
strb w21, [x8, #0x3d6]
mov w23, #0x33a
strb w3, [x8, #0x3b6]
strh w22, [x8, #0x3c4]
strb w12, [x8, #0x3c6]
add w22, w7, #0x903
str w22, [x8, #0x3c8]
add w22, w7, #0x7fd
str w22, [x8, #0x3b8]
strh w23, [x8, #0x3bc]
strb w11, [x8, #0x3be]
add w22, w7, #0x904
str w22, [x8, #0x3c0]
mov w22, #0x339
strh w23, [x8, #0x3ac]
strb w21, [x8, #0x3ae]
add w24, w7, #0x7ff
str w24, [x8, #0x3b0]
strh w23, [x8, #0x3b4]
add w24, w7, #0x803
str w24, [x8, #0x3a0]
strh w23, [x8, #0x3a4]
strb w9, [x8, #0x3a6]
add w24, w7, #0x802
str w24, [x8, #0x3a8]
strh w22, [x8, #0x394]
strb w1, [x8, #0x396]
add w24, w7, #0x804
str w24, [x8, #0x398]
strh w23, [x8, #0x39c]
strb w12, [x8, #0x39e]
strb w9, [x8, #0x386]
add w23, w7, #1
str w23, [x8, #0x388]
strh w22, [x8, #0x38c]
strb w0, [x8, #0x38e]
str w7, [x8, #0x390]
mov w23, #0x4130
movk w23, #0x5e32, lsl #16
strh w22, [x8, #0x37c]
strb w12, [x8, #0x37e]
add w24, w7, #3
str w24, [x8, #0x380]
strh w22, [x8, #0x384]
strb w14, [x8, #0x326]
mov w22, #0x32f
strh w22, [x8, #0x374]
strb w15, [x8, #0x376]
add w24, w7, #4
str w24, [x8, #0x378]
add w24, w23, #0x504
str w24, [x8, #0x368]
strh w22, [x8, #0x36c]
strb w16, [x8, #0x36e]
add w22, w23, #0x500
str w22, [x8, #0x370]
mov w22, #0x32e
strb w2, [x8, #0x35e]
add w24, w23, #0x400
str w24, [x8, #0x360]
strh w22, [x8, #0x364]
strb w14, [x8, #0x366]
add w24, w23, #0x404
str w24, [x8, #0x358]
mov w24, #0x32d
strh w24, [x8, #0x354]
strb w14, [x8, #0x356]
strh w22, [x8, #0x35c]
add w22, w23, #0x304
str w22, [x8, #0x348]
strh w24, [x8, #0x34c]
strb w2, [x8, #0x34e]
add w22, w23, #0x300
str w22, [x8, #0x350]
mov w22, #0x32c
strb w2, [x8, #0x33e]
add w24, w23, #0x200
str w24, [x8, #0x340]
strh w22, [x8, #0x344]
strb w14, [x8, #0x346]
add w24, w23, #0x204
str w24, [x8, #0x338]
mov w24, #0x32b
strh w24, [x8, #0x334]
strb w6, [x8, #0x336]
strh w22, [x8, #0x33c]
add w22, w23, #0x106
str w22, [x8, #0x328]
strh w24, [x8, #0x32c]
strb w10, [x8, #0x32e]
add w22, w23, #0x100
str w22, [x8, #0x330]
add w22, w5, #0x700
mov w24, #0x32a
strh w24, [x8, #0x31c]
strb w0, [x8, #0x31e]
str w23, [x8, #0x320]
strh w24, [x8, #0x324]
str w22, [x8, #0x2e8]
add w25, w5, #0x905
strh w24, [x8, #0x314]
strb w12, [x8, #0x316]
add w22, w23, #4
str w22, [x8, #0x318]
mov w24, #0x329
strh w24, [x8, #0x30c]
add w22, w23, #7
str w22, [x8, #0x310]
mov w22, #0x1c
strb w22, [x8, #0x30e]
str w25, [x8, #0x300]
strh w24, [x8, #0x304]
mov w23, #0xe0
strb w23, [x8, #0x306]
add w24, w5, #0x902
str w24, [x8, #0x308]
add w24, w5, #0x800
str w24, [x8, #0x2f8]
mov w24, #0x328
strb w10, [x8, #0x2f6]
strh w24, [x8, #0x2fc]
strb w6, [x8, #0x2fe]
add w6, w5, #0x806
str w6, [x8, #0x2f0]
mov w6, #0x327
strh w6, [x8, #0x2ec]
strb w14, [x8, #0x2ee]
strh w24, [x8, #0x2f4]
add w24, w5, #0x704
str w24, [x8, #0x2e0]
add w24, w5, #0x706
strb w21, [x8, #0x2de]
strh w6, [x8, #0x2e4]
strb w0, [x8, #0x2e6]
str w24, [x8, #0x2d0]
strh w6, [x8, #0x2d4]
strb w9, [x8, #0x2d6]
add w24, w5, #0x705
str w24, [x8, #0x2d8]
strh w6, [x8, #0x2dc]
mov w24, #0x325
strh w24, [x8, #0x294]
strb w12, [x8, #0x296]
strb w0, [x8, #0x2ae]
strh w6, [x8, #0x2cc]
strb w12, [x8, #0x2ce]
add w6, w5, #0x600
str w6, [x8, #0x2c0]
mov w6, #0x326
strh w6, [x8, #0x2bc]
strb w10, [x8, #0x2be]
strh w6, [x8, #0x2c4]
add w6, w5, #0x500
str w6, [x8, #0x2b0]
strh w24, [x8, #0x2b4]
strb w14, [x8, #0x2b6]
add w6, w5, #0x606
str w6, [x8, #0x2b8]
strh w24, [x8, #0x29c]
strh w24, [x8, #0x2a4]
strb w21, [x8, #0x2a6]
add w6, w5, #0x504
str w6, [x8, #0x2a8]
strh w24, [x8, #0x2ac]
strb w9, [x8, #0x29e]
add w5, w5, #0x505
str w5, [x8, #0x2a0]
mov w5, #0x33e
strh w5, [x8, #0x44c]
strb w12, [x8, #0x44e]
add w6, w7, #0xc03
str w6, [x8, #0x450]
strh w5, [x8, #0x454]
strb w9, [x8, #0x456]
add w6, w7, #0xc02
str w6, [x8, #0x458]
strh w5, [x8, #0x45c]
strb w21, [x8, #0x45e]
add w6, w7, #0xc01
str w6, [x8, #0x460]
strh w5, [x8, #0x464]
strb w0, [x8, #0x466]
add w0, w7, #0xc00
str w0, [x8, #0x468]
strh w5, [x8, #0x46c]
strb w1, [x8, #0x46e]
add w0, w7, #0xbff
str w0, [x8, #0x470]
strh w5, [x8, #0x474]
strb w3, [x8, #0x476]
add w0, w7, #0xbfe
str w0, [x8, #0x478]
strh w5, [x8, #0x47c]
strb w20, [x8, #0x47e]
add w0, w7, #0xbfd
str w0, [x8, #0x480]
strh w5, [x8, #0x484]
strb w11, [x8, #0x486]
add w0, w7, #0xcfd
str w0, [x8, #0x488]
mov w0, #0x33f
strh w0, [x8, #0x48c]
strb w13, [x8, #0x48e]
mov w1, #0x3030
movk w1, #0x5e34, lsl #16
str w1, [x8, #0x490]
mov w0, #0x340
strh w0, [x8, #0x494]
strb w13, [x8, #0x496]
add w0, w1, #0x100
str w0, [x8, #0x498]
mov w0, #0x341
strh w0, [x8, #0x49c]
strb w13, [x8, #0x49e]
add w0, w1, #0x200
str w0, [x8, #0x4a0]
mov w0, #0x342
strh w0, [x8, #0x4a4]
strb w13, [x8, #0x4a6]
add w0, w1, #0x300
str w0, [x8, #0x4a8]
mov w0, #0x343
strh w0, [x8, #0x4ac]
strb w13, [x8, #0x4ae]
add w0, w1, #0x407
str w0, [x8, #0x4b0]
mov w3, #0x344
strh w3, [x8, #0x4b4]
strb w12, [x8, #0x4b6]
add w0, w1, #0x406
str w0, [x8, #0x4b8]
strh w3, [x8, #0x4bc]
strb w9, [x8, #0x4be]
add w0, w1, #0x403
str w0, [x8, #0x4c0]
strh w3, [x8, #0x4c4]
mov w0, #0x38
strb w0, [x8, #0x4c6]
add w5, w1, #0x400
str w5, [x8, #0x4c8]
strh w3, [x8, #0x4cc]
strb w14, [x8, #0x4ce]
add w3, w1, #0x505
str w3, [x8, #0x4d0]
mov w3, #0x345
strh w3, [x8, #0x4d4]
strb w21, [x8, #0x4d6]
add w5, w1, #0x500
str w5, [x8, #0x4d8]
strh w3, [x8, #0x4dc]
strb w19, [x8, #0x4de]
add w3, w1, #0x604
str w3, [x8, #0x4e0]
mov w3, #0x346
strh w3, [x8, #0x4e4]
strb w16, [x8, #0x4e6]
add w5, w1, #0x600
str w5, [x8, #0x4e8]
strh w3, [x8, #0x4ec]
strb w15, [x8, #0x4ee]
add w3, w1, #0x705
str w3, [x8, #0x4f0]
mov w3, #0x347
strh w3, [x8, #0x4f4]
strb w23, [x8, #0x4f6]
add w5, w1, #0x702
str w5, [x8, #0x4f8]
strh w3, [x8, #0x4fc]
strb w22, [x8, #0x4fe]
add w3, w1, #0x804
str w3, [x8, #0x500]
mov w3, #0x348
strh w3, [x8, #0x504]
strb w16, [x8, #0x506]
add w5, w1, #0x801
str w5, [x8, #0x508]
strh w3, [x8, #0x50c]
strb w4, [x8, #0x50e]
add w1, w1, #0x900
str w1, [x8, #0x510]
mov w1, #0x349
strh w1, [x8, #0x514]
strb w13, [x8, #0x516]
mov w3, #0x4130
movk w3, #0x5e34, lsl #16
add w1, w3, #7
str w1, [x8, #0x518]
mov w1, #0x34a
strh w1, [x8, #0x51c]
strb w12, [x8, #0x51e]
add w4, w3, #6
str w4, [x8, #0x520]
strh w1, [x8, #0x524]
strb w9, [x8, #0x526]
add w4, w3, #5
str w4, [x8, #0x528]
strh w1, [x8, #0x52c]
strb w21, [x8, #0x52e]
str w3, [x8, #0x530]
strh w1, [x8, #0x534]
mov w1, #0x1f
strb w1, [x8, #0x536]
add w4, w3, #0x100
str w4, [x8, #0x538]
mov w4, #0x34b
strh w4, [x8, #0x53c]
strb w14, [x8, #0x53e]
add w4, w3, #0x200
str w4, [x8, #0x540]
mov w4, #0x34c
strh w4, [x8, #0x544]
strb w13, [x8, #0x546]
add w4, w3, #0x300
str w4, [x8, #0x548]
mov w4, #0x34d
strh w4, [x8, #0x54c]
strb w13, [x8, #0x54e]
add w4, w3, #0x400
str w4, [x8, #0x550]
mov w4, #0x34e
strh w4, [x8, #0x554]
strb w13, [x8, #0x556]
add w3, w3, #0x500
str w3, [x8, #0x558]
mov w3, #0x34f
strh w3, [x8, #0x55c]
strb w13, [x8, #0x55e]
mov w3, #0x3030
movk w3, #0x5e35, lsl #16
add w4, w3, #4
str w4, [x8, #0x560]
mov w4, #0x350
strh w4, [x8, #0x564]
strb w16, [x8, #0x566]
str w3, [x8, #0x568]
strh w4, [x8, #0x56c]
strb w15, [x8, #0x56e]
add w4, w3, #0x104
str w4, [x8, #0x570]
mov w4, #0x351
strh w4, [x8, #0x574]
strb w16, [x8, #0x576]
add w5, w3, #0x100
str w5, [x8, #0x578]
strh w4, [x8, #0x57c]
strb w15, [x8, #0x57e]
add w4, w3, #0x204
str w4, [x8, #0x580]
mov w4, #0x352
strh w4, [x8, #0x584]
strb w16, [x8, #0x586]
add w5, w3, #0x200
str w5, [x8, #0x588]
strh w4, [x8, #0x58c]
strb w15, [x8, #0x58e]
add w4, w3, #0x304
str w4, [x8, #0x590]
mov w4, #0x353
strh w4, [x8, #0x594]
strb w16, [x8, #0x596]
add w5, w3, #0x300
str w5, [x8, #0x598]
strh w4, [x8, #0x59c]
strb w15, [x8, #0x59e]
add w4, w3, #0x404
str w4, [x8, #0x5a0]
mov w4, #0x354
strh w4, [x8, #0x5a4]
strb w16, [x8, #0x5a6]
add w5, w3, #0x400
str w5, [x8, #0x5a8]
strh w4, [x8, #0x5ac]
strb w15, [x8, #0x5ae]
add w4, w3, #0x504
str w4, [x8, #0x5b0]
mov w4, #0x355
strh w4, [x8, #0x5b4]
strb w16, [x8, #0x5b6]
add w5, w3, #0x500
str w5, [x8, #0x5b8]
strh w4, [x8, #0x5bc]
strb w15, [x8, #0x5be]
add w4, w3, #0x604
str w4, [x8, #0x5c0]
mov w4, #0x356
strh w4, [x8, #0x5c4]
strb w16, [x8, #0x5c6]
add w5, w3, #0x600
str w5, [x8, #0x5c8]
strh w4, [x8, #0x5cc]
strb w15, [x8, #0x5ce]
add w4, w3, #0x704
str w4, [x8, #0x5d0]
mov w4, #0x357
strh w4, [x8, #0x5d4]
strb w16, [x8, #0x5d6]
add w5, w3, #0x700
str w5, [x8, #0x5d8]
strh w4, [x8, #0x5dc]
strb w15, [x8, #0x5de]
add w4, w3, #0x804
str w4, [x8, #0x5e0]
mov w4, #0x358
strh w4, [x8, #0x5e4]
strb w16, [x8, #0x5e6]
add w5, w3, #0x800
str w5, [x8, #0x5e8]
strh w4, [x8, #0x5ec]
strb w15, [x8, #0x5ee]
add w4, w3, #0x904
str w4, [x8, #0x5f0]
mov w4, #0x359
strh w4, [x8, #0x5f4]
strb w16, [x8, #0x5f6]
add w3, w3, #0x900
str w3, [x8, #0x5f8]
strh w4, [x8, #0x5fc]
strb w15, [x8, #0x5fe]
mov w3, #0x4130
movk w3, #0x5e35, lsl #16
add w4, w3, #4
str w4, [x8, #0x600]
mov w4, #0x35a
strh w4, [x8, #0x604]
strb w16, [x8, #0x606]
str w3, [x8, #0x608]
strh w4, [x8, #0x60c]
strb w15, [x8, #0x60e]
add w4, w3, #0x104
str w4, [x8, #0x610]
mov w4, #0x35b
strh w4, [x8, #0x614]
strb w16, [x8, #0x616]
add w5, w3, #0x100
str w5, [x8, #0x618]
strh w4, [x8, #0x61c]
strb w15, [x8, #0x61e]
add w4, w3, #0x204
str w4, [x8, #0x620]
mov w4, #0x35c
strh w4, [x8, #0x624]
strb w16, [x8, #0x626]
add w5, w3, #0x200
str w5, [x8, #0x628]
strh w4, [x8, #0x62c]
strb w15, [x8, #0x62e]
add w4, w3, #0x307
str w4, [x8, #0x630]
mov w4, #0x35d
strh w4, [x8, #0x634]
strb w12, [x8, #0x636]
add w12, w3, #0x304
str w12, [x8, #0x638]
strh w4, [x8, #0x63c]
strb w2, [x8, #0x63e]
add w12, w3, #0x300
str w12, [x8, #0x640]
strh w4, [x8, #0x644]
strb w14, [x8, #0x646]
add w12, w3, #0x401
str w12, [x8, #0x648]
mov w12, #0x35e
strh w12, [x8, #0x64c]
strb w20, [x8, #0x64e]
add w3, w3, #0x400
str w3, [x8, #0x650]
strh w12, [x8, #0x654]
strb w11, [x8, #0x656]
mov w11, #0x3030
movk w11, #0x5e36, lsl #16
str w11, [x8, #0x658]
mov w12, #0x360
strh w12, [x8, #0x65c]
strb w1, [x8, #0x65e]
add w12, w11, #0x100
str w12, [x8, #0x660]
mov w12, #0x361
strh w12, [x8, #0x664]
strb w13, [x8, #0x666]
add w12, w11, #0x200
str w12, [x8, #0x668]
mov w12, #0x362
strh w12, [x8, #0x66c]
strb w13, [x8, #0x66e]
add w12, w11, #0x304
str w12, [x8, #0x670]
mov w12, #0x363
strh w12, [x8, #0x674]
strb w16, [x8, #0x676]
add w1, w11, #0x300
str w1, [x8, #0x678]
strh w12, [x8, #0x67c]
strb w15, [x8, #0x67e]
add w12, w11, #0x404
str w12, [x8, #0x680]
mov w12, #0x364
strh w12, [x8, #0x684]
strb w2, [x8, #0x686]
add w1, w11, #0x400
str w1, [x8, #0x688]
strh w12, [x8, #0x68c]
strb w19, [x8, #0x68e]
add w12, w11, #0x506
str w12, [x8, #0x690]
mov w12, #0x365
strh w12, [x8, #0x694]
strb w10, [x8, #0x696]
add w10, w11, #0x503
str w10, [x8, #0x698]
strh w12, [x8, #0x69c]
strb w0, [x8, #0x69e]
add w10, w11, #0x804
str w10, [x8, #0x6a0]
mov w10, #0x368
strh w10, [x8, #0x6a4]
strb w16, [x8, #0x6a6]
add w10, w11, #0x906
str w10, [x8, #0x6a8]
mov w10, #0x369
strh w10, [x8, #0x6ac]
strb w9, [x8, #0x6ae]
mov w9, #0x4130
movk w9, #0x5e36, lsl #16
str w9, [x8, #0x6b0]
mov w10, #0x36a
strh w10, [x8, #0x6b4]
strb w15, [x8, #0x6b6]
add w10, w9, #0x100
str w10, [x8, #0x6b8]
mov w10, #0x36b
strh w10, [x8, #0x6bc]
strb w13, [x8, #0x6be]
add w10, w9, #0x200
str w10, [x8, #0x6c0]
mov w10, #0x36c
strh w10, [x8, #0x6c4]
strb w13, [x8, #0x6c6]
add w10, w9, #0x404
str w10, [x8, #0x6c8]
mov w10, #0x36e
strh w10, [x8, #0x6cc]
strb w2, [x8, #0x6ce]
add w9, w9, #0x400
str w9, [x8, #0x6d0]
strh w10, [x8, #0x6d4]
strb w14, [x8, #0x6d6]
mov w9, #0x3030
movk w9, #0x5e37, lsl #16
str w9, [x8, #0x6d8]
mov w10, #0x370
strh w10, [x8, #0x6dc]
strb w17, [x8, #0x6de]
add w10, w9, #0x100
str w10, [x8, #0x6e0]
mov w10, #0x371
strh w10, [x8, #0x6e4]
strb w13, [x8, #0x6e6]
add w10, w9, #0x200
str w10, [x8, #0x6e8]
mov w10, #0x372
strh w10, [x8, #0x6ec]
strb w17, [x8, #0x6ee]
add w9, w9, #0x300
str w9, [x8, #0x6f0]
mov w9, #0x373
strh w9, [x8, #0x6f4]
strb w13, [x8, #0x6f6]
nop
adrp x0, _n51_audio_data_fffffff00890e928@PAGE
add x0, x0, _n51_audio_data_fffffff00890e928@PAGEOFF
nop
adrp x1, _n51_audio_data_fffffff007362958@PAGE
add x1, x1, _n51_audio_data_fffffff007362958@PAGEOFF
nop
adrp x2, _n51_audio_import_fffffff0088e2da8@GOTPAGE
ldr x2, [x2, _n51_audio_import_fffffff0088e2da8@GOTPAGEOFF]
mov w3, #N51_AUDIO_MIKEY_SIZE
bl _n51_audio_import_fffffff007bd8aac
nop
adrp x8, _n51_audio_data_fffffff0075702b8@PAGE
add x8, x8, _n51_audio_data_fffffff0075702b8@PAGEOFF
add x8, x8, #0x10
str x8, [x0]
nop
adrp x0, _n51_audio_data_fffffff00890e950@PAGE
add x0, x0, _n51_audio_data_fffffff00890e950@PAGEOFF
nop
adrp x1, _n51_audio_data_fffffff00736296a@PAGE
add x1, x1, _n51_audio_data_fffffff00736296a@PAGEOFF
nop
adrp x2, _n51_audio_import_fffffff00890e9c8@GOTPAGE
ldr x2, [x2, _n51_audio_import_fffffff00890e9c8@GOTPAGEOFF]
mov w3, #0x4f0
bl _n51_audio_import_fffffff007bd8aac
nop
adrp x8, _n51_audio_data_fffffff007570d48@PAGE
add x8, x8, _n51_audio_data_fffffff007570d48@PAGEOFF
add x8, x8, #0x10
str x8, [x0]
ldp x29, x30, [sp, #0x40]
ldp x20, x19, [sp, #0x30]
ldp x22, x21, [sp, #0x20]
ldp x24, x23, [sp, #0x10]
ldp x26, x25, [sp], #0x50
ret 
.globl _n51_audio_code_fffffff007ef703c
_n51_audio_code_fffffff007ef703c:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x19, x7
mov x20, x6
mov x22, x5
ldrb w5, [x29, #0x10]
ldr w6, [x29, #0x14]
ldr x7, [x29, #0x18]
bl _n51_audio_code_fffffff007ef6f24
mov x21, x0
cbz x0, L_n51_audio_code_fffffff007ef70ac
nop
adrp x1, _n51_audio_data_fffffff0071d0917@PAGE
add x1, x1, _n51_audio_data_fffffff0071d0917@PAGEOFF
mov x2, x22
mov x0, x21
bl _n51_audio_code_fffffff007ef6d84
nop
adrp x1, _n51_audio_data_fffffff007209ca9@PAGE
add x1, x1, _n51_audio_data_fffffff007209ca9@PAGEOFF
mov x2, x20
mov x0, x21
bl _n51_audio_code_fffffff007ef6d84
nop
adrp x1, _n51_audio_data_fffffff007209cb7@PAGE
add x1, x1, _n51_audio_data_fffffff007209cb7@PAGEOFF
mov x2, x19
mov x0, x21
bl _n51_audio_code_fffffff007ef6d84
L_n51_audio_code_fffffff007ef70ac:
mov x0, x21
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
.globl _n51_audio_code_fffffff007ef7620
_n51_audio_code_fffffff007ef7620:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x21, x2
mov x22, x1
mov x20, x0
mov w0, #2
bl _n51_audio_import_fffffff007bde280
cbz x0, L_n51_audio_code_fffffff007ef76f4
mov x19, x0
mov w0, w22
mov w1, #0x20
bl _n51_audio_import_fffffff007c01868
cbz x0, L_n51_audio_code_fffffff007ef7684
mov x22, x0
ldr x8, [x19]
// 0xfffffff007ef7664: Generic virtual slot 28 -> 29
ldr x8, [x8, #232]
mov x0, x19
mov x1, x22
blr x8
ldr x8, [x22]
ldr x8, [x8, #0x28]
mov x0, x22
blr x8
L_n51_audio_code_fffffff007ef7684:
mov w0, w21
mov w1, #0x20
bl _n51_audio_import_fffffff007c01868
cbz x0, L_n51_audio_code_fffffff007ef76bc
mov x21, x0
ldr x8, [x19]
// 0xfffffff007ef769c: Generic virtual slot 28 -> 29
ldr x8, [x8, #232]
mov x0, x19
mov x1, x21
blr x8
ldr x8, [x21]
ldr x8, [x8, #0x28]
mov x0, x21
blr x8
L_n51_audio_code_fffffff007ef76bc:
ldr x8, [x20]
// 0xfffffff007ef76c0: Generic virtual slot 31 -> 32
ldr x8, [x8, #256]
nop
adrp x1, _n51_audio_data_fffffff007209d0a@PAGE
add x1, x1, _n51_audio_data_fffffff007209d0a@PAGEOFF
mov x0, x20
mov x2, x19
blr x8
ldr x8, [x19]
ldr x1, [x8, #0x28]
mov x0, x19
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x1
L_n51_audio_code_fffffff007ef76f4:
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
.globl _n51_audio_code_fffffff007ef72fc
_n51_audio_code_fffffff007ef72fc:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x8, x7
mov x19, x5
ldr x7, [x29, #0x10]
mov x5, x6
mov x6, x8
bl _n51_audio_code_fffffff007ef6f24
mov x20, x0
cbz x0, L_n51_audio_code_fffffff007ef733c
nop
adrp x1, _n51_audio_data_fffffff0071d0917@PAGE
add x1, x1, _n51_audio_data_fffffff0071d0917@PAGEOFF
mov x2, x19
mov x0, x20
bl _n51_audio_code_fffffff007ef6c94
L_n51_audio_code_fffffff007ef733c:
mov x0, x20
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret 
.globl _n51_audio_code_fffffff007ef7ac8
_n51_audio_code_fffffff007ef7ac8:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x21, x1
mov x20, x0
mov w0, #2
bl _n51_audio_import_fffffff007bde280
cbz x0, L_n51_audio_code_fffffff007ef7b60
mov x19, x0
mov w0, w21
mov w1, #0x20
bl _n51_audio_import_fffffff007c01868
cbz x0, L_n51_audio_code_fffffff007ef7b28
mov x21, x0
ldr x8, [x19]
// 0xfffffff007ef7b08: Generic virtual slot 28 -> 29
ldr x8, [x8, #232]
mov x0, x19
mov x1, x21
blr x8
ldr x8, [x21]
ldr x8, [x8, #0x28]
mov x0, x21
blr x8
L_n51_audio_code_fffffff007ef7b28:
ldr x8, [x20]
// 0xfffffff007ef7b2c: Generic virtual slot 31 -> 32
ldr x8, [x8, #256]
nop
adrp x1, _n51_audio_data_fffffff007209d0a@PAGE
add x1, x1, _n51_audio_data_fffffff007209d0a@PAGEOFF
mov x0, x20
mov x2, x19
blr x8
ldr x8, [x19]
ldr x1, [x8, #0x28]
mov x0, x19
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x1
L_n51_audio_code_fffffff007ef7b60:
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
.globl _n51_audio_code_fffffff007ef71d0
_n51_audio_code_fffffff007ef71d0:
stp x24, x23, [sp, #-0x40]!
stp x22, x21, [sp, #0x10]
stp x20, x19, [sp, #0x20]
stp x29, x30, [sp, #0x30]
add x29, sp, #0x30
mov x19, x3
mov x21, x2
mov x22, x1
mov x23, x0
mov w0, #4
bl _n51_audio_import_fffffff007be51b0
mov x20, x0
cbz x0, L_n51_audio_code_fffffff007ef7254
nop
adrp x1, _n51_audio_data_fffffff007209d1d@PAGE
add x1, x1, _n51_audio_data_fffffff007209d1d@PAGEOFF
mov x2, x23
mov x0, x20
bl _n51_audio_code_fffffff007ef6d84
nop
adrp x1, _n51_audio_data_fffffff007209d2d@PAGE
add x1, x1, _n51_audio_data_fffffff007209d2d@PAGEOFF
mov x0, x20
mov x2, x22
bl _n51_audio_code_fffffff007ef6e74
nop
adrp x1, _n51_audio_data_fffffff007209d3c@PAGE
add x1, x1, _n51_audio_data_fffffff007209d3c@PAGEOFF
mov x2, x21
mov x0, x20
bl _n51_audio_code_fffffff007ef6d84
nop
adrp x1, _n51_audio_data_fffffff007209d4a@PAGE
add x1, x1, _n51_audio_data_fffffff007209d4a@PAGEOFF
mov x0, x20
mov x2, x19
bl _n51_audio_code_fffffff007ef6e74
L_n51_audio_code_fffffff007ef7254:
mov x0, x20
ldp x29, x30, [sp, #0x30]
ldp x20, x19, [sp, #0x20]
ldp x22, x21, [sp, #0x10]
ldp x24, x23, [sp], #0x40
ret 
.globl _n51_audio_code_fffffff00863db58
_n51_audio_code_fffffff00863db58:
ldrb w0, [x0, #0x4e0]
ret 
.globl _n51_audio_code_fffffff007ef6f24
_n51_audio_code_fffffff007ef6f24:
stp x28, x27, [sp, #-0x60]!
stp x26, x25, [sp, #0x10]
stp x24, x23, [sp, #0x20]
stp x22, x21, [sp, #0x30]
stp x20, x19, [sp, #0x40]
stp x29, x30, [sp, #0x50]
add x29, sp, #0x50
mov x19, x7
mov x21, x6
mov x22, x5
mov x23, x4
mov x24, x3
mov x25, x2
mov x26, x1
mov x27, x0
mov w0, #0xc
bl _n51_audio_import_fffffff007be51b0
mov x20, x0
cbz x0, L_n51_audio_code_fffffff007ef701c
nop
adrp x1, _n51_audio_data_fffffff007209c73@PAGE
add x1, x1, _n51_audio_data_fffffff007209c73@PAGEOFF
mov x2, x27
mov x0, x20
bl _n51_audio_code_fffffff007ef6d84
nop
adrp x1, _n51_audio_data_fffffff007209c7e@PAGE
add x1, x1, _n51_audio_data_fffffff007209c7e@PAGEOFF
mov x2, x26
mov x0, x20
bl _n51_audio_code_fffffff007ef6d84
nop
adrp x1, _n51_audio_data_fffffff007204dcc@PAGE
add x1, x1, _n51_audio_data_fffffff007204dcc@PAGEOFF
mov x2, x25
mov x0, x20
bl _n51_audio_code_fffffff007ef6d84
nop
adrp x1, _n51_audio_data_fffffff007209c89@PAGE
add x1, x1, _n51_audio_data_fffffff007209c89@PAGEOFF
mov x2, x24
mov x0, x20
bl _n51_audio_code_fffffff007ef6d84
nop
adrp x1, _n51_audio_data_fffffff007209c8f@PAGE
add x1, x1, _n51_audio_data_fffffff007209c8f@PAGEOFF
mov x2, x23
mov x0, x20
bl _n51_audio_code_fffffff007ef6d84
nop
adrp x1, _n51_audio_data_fffffff007209c97@PAGE
add x1, x1, _n51_audio_data_fffffff007209c97@PAGEOFF
mov x2, x22
mov x0, x20
bl _n51_audio_code_fffffff007ef6c94
nop
adrp x1, _n51_audio_data_fffffff007209ca1@PAGE
add x1, x1, _n51_audio_data_fffffff007209ca1@PAGEOFF
mov x2, x21
mov x0, x20
bl _n51_audio_code_fffffff007ef6d84
cbz x19, L_n51_audio_code_fffffff007ef701c
ldr x8, [x20]
// 0xfffffff007ef7004: Generic virtual slot 31 -> 32
ldr x8, [x8, #256]
nop
adrp x1, _n51_audio_data_fffffff0071c968a@PAGE
add x1, x1, _n51_audio_data_fffffff0071c968a@PAGEOFF
mov x0, x20
mov x2, x19
blr x8
L_n51_audio_code_fffffff007ef701c:
mov x0, x20
ldp x29, x30, [sp, #0x50]
ldp x20, x19, [sp, #0x40]
ldp x22, x21, [sp, #0x30]
ldp x24, x23, [sp, #0x20]
ldp x26, x25, [sp, #0x10]
ldp x28, x27, [sp], #0x60
ret 
.globl _n51_audio_code_fffffff007ef6d84
_n51_audio_code_fffffff007ef6d84:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x21, x2
mov x19, x1
mov x20, x0
ldr x8, [x0]
// 0xfffffff007ef6da4: Generic virtual slot 38 -> 39
ldr x8, [x8, #312]
blr x8
nop
nop 
adrp x8, _n51_audio_import_fffffff0073e1120@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff0073e1120@GOTPAGEOFF]
ldr x1, [x8]
bl _n51_audio_import_fffffff007bd8c40
cbz x0, L_n51_audio_code_fffffff007ef6ddc
mov w1, w21
ldr x8, [x0]
// 0xfffffff007ef6dc8: Generic virtual slot 23 -> 24
ldr x2, [x8, #192]
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x2
L_n51_audio_code_fffffff007ef6ddc:
mov w0, w21
mov w1, #0x20
bl _n51_audio_import_fffffff007c01868
cbz x0, L_n51_audio_code_fffffff007ef6e24
mov x21, x0
ldr x8, [x20]
// 0xfffffff007ef6df4: Generic virtual slot 31 -> 32
ldr x8, [x8, #256]
mov x0, x20
mov x1, x19
mov x2, x21
blr x8
ldr x8, [x21]
ldr x1, [x8, #0x28]
mov x0, x21
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x1
L_n51_audio_code_fffffff007ef6e24:
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
.globl _n51_audio_code_fffffff007ef6c94
_n51_audio_code_fffffff007ef6c94:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x21, x2
mov x19, x1
mov x20, x0
ldr x8, [x0]
// 0xfffffff007ef6cb4: Generic virtual slot 38 -> 39
ldr x8, [x8, #312]
blr x8
nop
nop 
adrp x8, _n51_audio_import_fffffff0073e1120@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff0073e1120@GOTPAGEOFF]
ldr x1, [x8]
bl _n51_audio_import_fffffff007bd8c40
cbz x0, L_n51_audio_code_fffffff007ef6cec
ldr x8, [x0]
// 0xfffffff007ef6cd4: Generic virtual slot 23 -> 24
ldr x2, [x8, #192]
mov x1, x21
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x2
L_n51_audio_code_fffffff007ef6cec:
mov w1, #0x20
mov x0, x21
bl _n51_audio_import_fffffff007c01868
cbz x0, L_n51_audio_code_fffffff007ef6d34
mov x21, x0
ldr x8, [x20]
// 0xfffffff007ef6d04: Generic virtual slot 31 -> 32
ldr x8, [x8, #256]
mov x0, x20
mov x1, x19
mov x2, x21
blr x8
ldr x8, [x21]
ldr x1, [x8, #0x28]
mov x0, x21
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x1
L_n51_audio_code_fffffff007ef6d34:
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
.globl _n51_audio_code_fffffff007ef6e74
_n51_audio_code_fffffff007ef6e74:
stp x22, x21, [sp, #-0x30]!
stp x20, x19, [sp, #0x10]
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
mov x21, x2
mov x19, x1
mov x20, x0
ldr x8, [x0]
// 0xfffffff007ef6e94: Generic virtual slot 38 -> 39
ldr x8, [x8, #312]
blr x8
nop
nop 
adrp x8, _n51_audio_import_fffffff0073e1120@GOTPAGE
ldr x8, [x8, _n51_audio_import_fffffff0073e1120@GOTPAGEOFF]
ldr x1, [x8]
bl _n51_audio_import_fffffff007bd8c40
cbz x0, L_n51_audio_code_fffffff007ef6ecc
ldr x8, [x0]
// 0xfffffff007ef6eb4: Generic virtual slot 23 -> 24
ldr x2, [x8, #192]
mov x1, x21
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x2
L_n51_audio_code_fffffff007ef6ecc:
mov w1, #0x40
mov x0, x21
bl _n51_audio_import_fffffff007c01868
cbz x0, L_n51_audio_code_fffffff007ef6f14
mov x21, x0
ldr x8, [x20]
// 0xfffffff007ef6ee4: Generic virtual slot 31 -> 32
ldr x8, [x8, #256]
mov x0, x20
mov x1, x19
mov x2, x21
blr x8
ldr x8, [x21]
ldr x1, [x8, #0x28]
mov x0, x21
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
br x1
L_n51_audio_code_fffffff007ef6f14:
ldp x29, x30, [sp, #0x20]
ldp x20, x19, [sp, #0x10]
ldp x22, x21, [sp], #0x30
ret 
#include "NativeAudioVTables.inc"
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_audio_code_fffffff00863ac38
.section __DATA,__data
.p2align 3
.globl __ZN17AppleCS42L67Audio10gMetaClassE
__ZN17AppleCS42L67Audio10gMetaClassE:
_n51_audio_data_fffffff00890e1d8:
.quad 0
_n51_audio_data_fffffff00890e1e0:
.quad 0
_n51_audio_data_fffffff00890e1e8:
.quad 0
_n51_audio_data_fffffff00890e1f0:
.quad 0
_n51_audio_data_fffffff00890e1f8:
.quad 0
_n51_audio_data_fffffff00890e200:
.quad 0
_n51_audio_data_fffffff00890e208:
.quad 0
_n51_audio_data_fffffff00890e210:
.quad 0
_n51_audio_data_fffffff00890e218:
.quad 0
_n51_audio_data_fffffff00890e220:
.quad 0
_n51_audio_data_fffffff00890e228:
.quad 0
_n51_audio_data_fffffff00890e230:
.quad 0
_n51_audio_data_fffffff00890e238:
.quad 0
_n51_audio_data_fffffff00890e240:
.quad 0
_n51_audio_data_fffffff00890e248:
.quad 0
_n51_audio_data_fffffff00890e250:
.quad 0
_n51_audio_data_fffffff00890e258:
.quad 0
_n51_audio_data_fffffff00890e260:
.quad 0
_n51_audio_data_fffffff00890e268:
.quad 0
_n51_audio_data_fffffff00890e270:
.quad 0
_n51_audio_data_fffffff00890e278:
.quad 0
_n51_audio_data_fffffff00890e280:
.quad 0
_n51_audio_data_fffffff00890e288:
.quad 0
_n51_audio_data_fffffff00890e290:
.quad 0
_n51_audio_data_fffffff00890e298:
.quad 0
_n51_audio_data_fffffff00890e2a0:
.quad 0
_n51_audio_data_fffffff00890e2a8:
.quad 0
_n51_audio_data_fffffff00890e2b0:
.quad 0
_n51_audio_data_fffffff00890e2b8:
.quad 0
_n51_audio_data_fffffff00890e2c0:
.quad 0
_n51_audio_data_fffffff00890e2c8:
.quad 0
_n51_audio_data_fffffff00890e2d0:
.quad 0
_n51_audio_data_fffffff00890e2d8:
.quad 0
_n51_audio_data_fffffff00890e2e0:
.quad 0
_n51_audio_data_fffffff00890e2e8:
.quad 0
_n51_audio_data_fffffff00890e2f0:
.quad 0
_n51_audio_data_fffffff00890e2f8:
.quad 0
_n51_audio_data_fffffff00890e300:
.quad 0
_n51_audio_data_fffffff00890e308:
.quad 0
_n51_audio_data_fffffff00890e310:
.quad 0
_n51_audio_data_fffffff00890e318:
.quad 0
_n51_audio_data_fffffff00890e320:
.quad 0
_n51_audio_data_fffffff00890e328:
.quad 0
_n51_audio_data_fffffff00890e330:
.quad 0
_n51_audio_data_fffffff00890e338:
.quad 0
_n51_audio_data_fffffff00890e340:
.quad 0
_n51_audio_data_fffffff00890e348:
.quad 0
_n51_audio_data_fffffff00890e350:
.quad 0
_n51_audio_data_fffffff00890e358:
.quad 0
_n51_audio_data_fffffff00890e360:
.quad 0
_n51_audio_data_fffffff00890e368:
.quad 0
_n51_audio_data_fffffff00890e370:
.quad 0
_n51_audio_data_fffffff00890e378:
.quad 0
_n51_audio_data_fffffff00890e380:
.quad 0
_n51_audio_data_fffffff00890e388:
.quad 0
_n51_audio_data_fffffff00890e390:
.quad 0
_n51_audio_data_fffffff00890e398:
.quad 0
_n51_audio_data_fffffff00890e3a0:
.quad 0
_n51_audio_data_fffffff00890e3a8:
.quad 0
_n51_audio_data_fffffff00890e3b0:
.quad 0
_n51_audio_data_fffffff00890e3b8:
.quad 0
_n51_audio_data_fffffff00890e3c0:
.quad 0
_n51_audio_data_fffffff00890e3c8:
.quad 0
_n51_audio_data_fffffff00890e3d0:
.quad 0
_n51_audio_data_fffffff00890e3d8:
.quad 0
_n51_audio_data_fffffff00890e3e0:
.quad 0
_n51_audio_data_fffffff00890e3e8:
.quad 0
_n51_audio_data_fffffff00890e3f0:
.quad 0
_n51_audio_data_fffffff00890e3f8:
.quad 0
_n51_audio_data_fffffff00890e400:
.quad 0
_n51_audio_data_fffffff00890e408:
.quad 0
_n51_audio_data_fffffff00890e410:
.quad 0
_n51_audio_data_fffffff00890e418:
.quad 0
_n51_audio_data_fffffff00890e420:
.quad 0
_n51_audio_data_fffffff00890e428:
.quad 0
_n51_audio_data_fffffff00890e430:
.quad 0
_n51_audio_data_fffffff00890e438:
.quad 0
_n51_audio_data_fffffff00890e440:
.quad 0
_n51_audio_data_fffffff00890e448:
.quad 0
_n51_audio_data_fffffff00890e450:
.quad 0
_n51_audio_data_fffffff00890e458:
.quad 0
_n51_audio_data_fffffff00890e460:
.quad 0
_n51_audio_data_fffffff00890e468:
.quad 0
_n51_audio_data_fffffff00890e470:
.quad 0
_n51_audio_data_fffffff00890e478:
.quad 0
_n51_audio_data_fffffff00890e480:
.quad 0
_n51_audio_data_fffffff00890e488:
.quad 0
_n51_audio_data_fffffff00890e490:
.quad 0
_n51_audio_data_fffffff00890e498:
.quad 0
_n51_audio_data_fffffff00890e4a0:
.quad 0
_n51_audio_data_fffffff00890e4a8:
.quad 0
_n51_audio_data_fffffff00890e4b0:
.quad 0
_n51_audio_data_fffffff00890e4b8:
.quad 0
_n51_audio_data_fffffff00890e4c0:
.quad 0
_n51_audio_data_fffffff00890e4c8:
.quad 0
_n51_audio_data_fffffff00890e4d0:
.quad 0
_n51_audio_data_fffffff00890e4d8:
.quad 0
_n51_audio_data_fffffff00890e4e0:
.quad 0
_n51_audio_data_fffffff00890e4e8:
.quad 0
_n51_audio_data_fffffff00890e4f0:
.quad 0
_n51_audio_data_fffffff00890e4f8:
.quad 0
_n51_audio_data_fffffff00890e500:
.quad 0
_n51_audio_data_fffffff00890e508:
.quad 0
_n51_audio_data_fffffff00890e510:
.quad 0
_n51_audio_data_fffffff00890e518:
.quad 0
_n51_audio_data_fffffff00890e520:
.quad 0
_n51_audio_data_fffffff00890e528:
.quad 0
_n51_audio_data_fffffff00890e530:
.quad 0
_n51_audio_data_fffffff00890e538:
.quad 0
_n51_audio_data_fffffff00890e540:
.quad 0
_n51_audio_data_fffffff00890e548:
.quad 0
_n51_audio_data_fffffff00890e550:
.quad 0
_n51_audio_data_fffffff00890e558:
.quad 0
_n51_audio_data_fffffff00890e560:
.quad 0
_n51_audio_data_fffffff00890e568:
.quad 0
_n51_audio_data_fffffff00890e570:
.quad 0
_n51_audio_data_fffffff00890e578:
.quad 0
_n51_audio_data_fffffff00890e580:
.quad 0
_n51_audio_data_fffffff00890e588:
.quad 0
_n51_audio_data_fffffff00890e590:
.quad 0
_n51_audio_data_fffffff00890e598:
.quad 0
_n51_audio_data_fffffff00890e5a0:
.quad 0
_n51_audio_data_fffffff00890e5a8:
.quad 0
_n51_audio_data_fffffff00890e5b0:
.quad 0
_n51_audio_data_fffffff00890e5b8:
.quad 0
_n51_audio_data_fffffff00890e5c0:
.quad 0
_n51_audio_data_fffffff00890e5c8:
.quad 0
_n51_audio_data_fffffff00890e5d0:
.quad 0
_n51_audio_data_fffffff00890e5d8:
.quad 0
_n51_audio_data_fffffff00890e5e0:
.quad 0
_n51_audio_data_fffffff00890e5e8:
.quad 0
_n51_audio_data_fffffff00890e5f0:
.quad 0
_n51_audio_data_fffffff00890e5f8:
.quad 0
_n51_audio_data_fffffff00890e600:
.quad 0
_n51_audio_data_fffffff00890e608:
.quad 0
_n51_audio_data_fffffff00890e610:
.quad 0
_n51_audio_data_fffffff00890e618:
.quad 0
_n51_audio_data_fffffff00890e620:
.quad 0
_n51_audio_data_fffffff00890e628:
.quad 0
_n51_audio_data_fffffff00890e630:
.quad 0
_n51_audio_data_fffffff00890e638:
.quad 0
_n51_audio_data_fffffff00890e640:
.quad 0
_n51_audio_data_fffffff00890e648:
.quad 0
_n51_audio_data_fffffff00890e650:
.quad 0
_n51_audio_data_fffffff00890e658:
.quad 0
_n51_audio_data_fffffff00890e660:
.quad 0
_n51_audio_data_fffffff00890e668:
.quad 0
_n51_audio_data_fffffff00890e670:
.quad 0
_n51_audio_data_fffffff00890e678:
.quad 0
_n51_audio_data_fffffff00890e680:
.quad 0
_n51_audio_data_fffffff00890e688:
.quad 0
_n51_audio_data_fffffff00890e690:
.quad 0
_n51_audio_data_fffffff00890e698:
.quad 0
_n51_audio_data_fffffff00890e6a0:
.quad 0
_n51_audio_data_fffffff00890e6a8:
.quad 0
_n51_audio_data_fffffff00890e6b0:
.quad 0
_n51_audio_data_fffffff00890e6b8:
.quad 0
_n51_audio_data_fffffff00890e6c0:
.quad 0
_n51_audio_data_fffffff00890e6c8:
.quad 0
_n51_audio_data_fffffff00890e6d0:
.quad 0
_n51_audio_data_fffffff00890e6d8:
.quad 0
_n51_audio_data_fffffff00890e6e0:
.quad 0
_n51_audio_data_fffffff00890e6e8:
.quad 0
_n51_audio_data_fffffff00890e6f0:
.quad 0
_n51_audio_data_fffffff00890e6f8:
.quad 0
_n51_audio_data_fffffff00890e700:
.quad 0
_n51_audio_data_fffffff00890e708:
.quad 0
_n51_audio_data_fffffff00890e710:
.quad 0
_n51_audio_data_fffffff00890e718:
.quad 0
_n51_audio_data_fffffff00890e720:
.quad 0
_n51_audio_data_fffffff00890e728:
.quad 0
_n51_audio_data_fffffff00890e730:
.quad 0
_n51_audio_data_fffffff00890e738:
.quad 0
_n51_audio_data_fffffff00890e740:
.quad 0
_n51_audio_data_fffffff00890e748:
.quad 0
_n51_audio_data_fffffff00890e750:
.quad 0
_n51_audio_data_fffffff00890e758:
.quad 0
_n51_audio_data_fffffff00890e760:
.quad 0
_n51_audio_data_fffffff00890e768:
.quad 0
_n51_audio_data_fffffff00890e770:
.quad 0
_n51_audio_data_fffffff00890e778:
.quad 0
_n51_audio_data_fffffff00890e780:
.quad 0
_n51_audio_data_fffffff00890e788:
.quad 0
_n51_audio_data_fffffff00890e790:
.quad 0
_n51_audio_data_fffffff00890e798:
.quad 0
_n51_audio_data_fffffff00890e7a0:
.quad 0
_n51_audio_data_fffffff00890e7a8:
.quad 0
_n51_audio_data_fffffff00890e7b0:
.quad 0
_n51_audio_data_fffffff00890e7b8:
.quad 0
_n51_audio_data_fffffff00890e7c0:
.quad 0
_n51_audio_data_fffffff00890e7c8:
.quad 0
_n51_audio_data_fffffff00890e7d0:
.quad 0
_n51_audio_data_fffffff00890e7d8:
.quad 0
_n51_audio_data_fffffff00890e7e0:
.quad 0
_n51_audio_data_fffffff00890e7e8:
.quad 0
_n51_audio_data_fffffff00890e7f0:
.quad 0
_n51_audio_data_fffffff00890e7f8:
.quad 0
_n51_audio_data_fffffff00890e800:
.quad 0
_n51_audio_data_fffffff00890e808:
.quad 0
_n51_audio_data_fffffff00890e810:
.quad 0
_n51_audio_data_fffffff00890e818:
.quad 0
_n51_audio_data_fffffff00890e820:
.quad 0
_n51_audio_data_fffffff00890e828:
.quad 0
_n51_audio_data_fffffff00890e830:
.quad 0
_n51_audio_data_fffffff00890e838:
.quad 0
_n51_audio_data_fffffff00890e840:
.quad 0
_n51_audio_data_fffffff00890e848:
.quad 0
_n51_audio_data_fffffff00890e850:
.quad 0
_n51_audio_data_fffffff00890e858:
.quad 0
_n51_audio_data_fffffff00890e860:
.quad 0
_n51_audio_data_fffffff00890e868:
.quad 0
_n51_audio_data_fffffff00890e870:
.quad 0
_n51_audio_data_fffffff00890e878:
.quad 0
_n51_audio_data_fffffff00890e880:
.quad 0
_n51_audio_data_fffffff00890e888:
.quad 0
_n51_audio_data_fffffff00890e890:
.quad 0
_n51_audio_data_fffffff00890e898:
.quad 0
_n51_audio_data_fffffff00890e8a0:
.quad 0
_n51_audio_data_fffffff00890e8a8:
.quad 0
_n51_audio_data_fffffff00890e8b0:
.quad 0
_n51_audio_data_fffffff00890e8b8:
.quad 0
_n51_audio_data_fffffff00890e8c0:
.quad 0
_n51_audio_data_fffffff00890e8c8:
.quad 0
_n51_audio_data_fffffff00890e8d0:
.quad 0
_n51_audio_data_fffffff00890e8d8:
.quad 0
_n51_audio_data_fffffff00890e8e0:
.quad 0
_n51_audio_data_fffffff00890e8e8:
.quad 0
_n51_audio_data_fffffff00890e8f0:
.quad 0
_n51_audio_data_fffffff00890e8f8:
.quad 0
_n51_audio_data_fffffff00890e900:
.quad 0
_n51_audio_data_fffffff00890e908:
.quad 0
_n51_audio_data_fffffff00890e910:
.quad 0
_n51_audio_data_fffffff00890e918:
.quad 0
_n51_audio_data_fffffff00890e920:
.quad 0
.globl __ZN17AppleCS42L67Mikey10gMetaClassE
__ZN17AppleCS42L67Mikey10gMetaClassE:
_n51_audio_data_fffffff00890e928:
.quad 0
_n51_audio_data_fffffff00890e930:
.quad 0
_n51_audio_data_fffffff00890e938:
.quad 0
_n51_audio_data_fffffff00890e940:
.quad 0
_n51_audio_data_fffffff00890e948:
.quad 0
.globl __ZN20AppleCS42L67MikeyBus10gMetaClassE
__ZN20AppleCS42L67MikeyBus10gMetaClassE:
_n51_audio_data_fffffff00890e950:
.quad 0
_n51_audio_data_fffffff00890e958:
.quad 0
_n51_audio_data_fffffff00890e960:
.quad 0
_n51_audio_data_fffffff00890e968:
.quad 0
_n51_audio_data_fffffff00890e970:
.quad 0
.section __TEXT,__const
.p2align 4
_n51_audio_data_fffffff007157bd0:
.byte 76
_n51_audio_data_fffffff007157bd1:
.byte 110
_n51_audio_data_fffffff007157bd2:
.byte 105
_n51_audio_data_fffffff007157bd3:
.byte 108
_n51_audio_data_fffffff007157bd4:
.byte 82
_n51_audio_data_fffffff007157bd5:
.byte 110
_n51_audio_data_fffffff007157bd6:
.byte 105
_n51_audio_data_fffffff007157bd7:
.byte 108
_n51_audio_data_fffffff007157bd8:
.byte 108
_n51_audio_data_fffffff007157bd9:
.byte 3
_n51_audio_data_fffffff007157bda:
.byte 50
_n51_audio_data_fffffff007157bdb:
.byte 0
_n51_audio_data_fffffff007157bdc:
.byte 15
_n51_audio_data_fffffff007157bdd:
.byte 108
_n51_audio_data_fffffff007157bde:
.byte 3
_n51_audio_data_fffffff007157bdf:
.byte 69
_n51_audio_data_fffffff007157be0:
.byte 0
_n51_audio_data_fffffff007157be1:
.byte 0
_n51_audio_data_fffffff007157be2:
.byte 0
_n51_audio_data_fffffff007157be3:
.byte 0
_n51_audio_data_fffffff007157be4:
.byte 0
_n51_audio_data_fffffff007157be5:
.byte 0
_n51_audio_data_fffffff007157be6:
.byte 32
_n51_audio_data_fffffff007157be7:
.byte 62
_n51_audio_data_fffffff007157be8:
.byte 0
_n51_audio_data_fffffff007157be9:
.byte 0
_n51_audio_data_fffffff007157bea:
.byte 0
_n51_audio_data_fffffff007157beb:
.byte 0
_n51_audio_data_fffffff007157bec:
.byte 0
_n51_audio_data_fffffff007157bed:
.byte 0
_n51_audio_data_fffffff007157bee:
.byte 192
_n51_audio_data_fffffff007157bef:
.byte 65
_n51_audio_data_fffffff007157bf0:
.byte 108
_n51_audio_data_fffffff007157bf1:
.byte 3
_n51_audio_data_fffffff007157bf2:
.byte 51
_n51_audio_data_fffffff007157bf3:
.byte 0
_n51_audio_data_fffffff007157bf4:
.byte 1
_n51_audio_data_fffffff007157bf5:
.byte 108
_n51_audio_data_fffffff007157bf6:
.byte 3
_n51_audio_data_fffffff007157bf7:
.byte 51
_n51_audio_data_fffffff007157bf8:
.byte 0
_n51_audio_data_fffffff007157bf9:
.byte 0
_n51_audio_data_fffffff007157bfa:
.byte 0
_n51_audio_data_fffffff007157bfb:
.byte 0
_n51_audio_data_fffffff007157bfc:
.byte 0
_n51_audio_data_fffffff007157bfd:
.byte 0
_n51_audio_data_fffffff007157bfe:
.byte 0
_n51_audio_data_fffffff007157bff:
.byte 0
_n51_audio_data_fffffff007157c00:
.byte 99
_n51_audio_data_fffffff007157c01:
.byte 105
_n51_audio_data_fffffff007157c02:
.byte 111
_n51_audio_data_fffffff007157c03:
.byte 118
_n51_audio_data_fffffff007157c04:
.byte 76
_n51_audio_data_fffffff007157c05:
.byte 101
_n51_audio_data_fffffff007157c06:
.byte 99
_n51_audio_data_fffffff007157c07:
.byte 118
_n51_audio_data_fffffff007157c08:
.byte 82
_n51_audio_data_fffffff007157c09:
.byte 101
_n51_audio_data_fffffff007157c0a:
.byte 99
_n51_audio_data_fffffff007157c0b:
.byte 118
_n51_audio_data_fffffff007157c0c:
.byte 101
_n51_audio_data_fffffff007157c0d:
.byte 100
_n51_audio_data_fffffff007157c0e:
.byte 105
_n51_audio_data_fffffff007157c0f:
.byte 115
_n51_audio_data_fffffff007157c10:
.byte 0
_n51_audio_data_fffffff007157c11:
.byte 1
_n51_audio_data_fffffff007157c12:
.byte 0
_n51_audio_data_fffffff007157c13:
.byte 0
_n51_audio_data_fffffff007157c14:
.byte 2
_n51_audio_data_fffffff007157c15:
.byte 0
_n51_audio_data_fffffff007157c16:
.byte 0
_n51_audio_data_fffffff007157c17:
.byte 3
_n51_audio_data_fffffff007157c18:
.byte 0
_n51_audio_data_fffffff007157c19:
.byte 0
_n51_audio_data_fffffff007157c1a:
.byte 4
_n51_audio_data_fffffff007157c1b:
.byte 0
_n51_audio_data_fffffff007157c1c:
.byte 0
_n51_audio_data_fffffff007157c1d:
.byte 5
_n51_audio_data_fffffff007157c1e:
.byte 0
_n51_audio_data_fffffff007157c1f:
.byte 0
_n51_audio_data_fffffff007157c20:
.byte 6
_n51_audio_data_fffffff007157c21:
.byte 0
_n51_audio_data_fffffff007157c22:
.byte 0
_n51_audio_data_fffffff007157c23:
.byte 7
_n51_audio_data_fffffff007157c24:
.byte 0
_n51_audio_data_fffffff007157c25:
.byte 0
_n51_audio_data_fffffff007157c26:
.byte 8
_n51_audio_data_fffffff007157c27:
.byte 0
_n51_audio_data_fffffff007157c28:
.byte 0
_n51_audio_data_fffffff007157c29:
.byte 9
_n51_audio_data_fffffff007157c2a:
.byte 0
_n51_audio_data_fffffff007157c2b:
.byte 0
_n51_audio_data_fffffff007157c2c:
.byte 254
_n51_audio_data_fffffff007157c2d:
.byte 0
_n51_audio_data_fffffff007157c2e:
.byte 0
_n51_audio_data_fffffff007157c2f:
.byte 10
_n51_audio_data_fffffff007157c30:
.byte 0
_n51_audio_data_fffffff007157c31:
.byte 0
_n51_audio_data_fffffff007157c32:
.byte 11
_n51_audio_data_fffffff007157c33:
.byte 0
_n51_audio_data_fffffff007157c34:
.byte 0
_n51_audio_data_fffffff007157c35:
.byte 12
_n51_audio_data_fffffff007157c36:
.byte 0
_n51_audio_data_fffffff007157c37:
.byte 0
_n51_audio_data_fffffff007157c38:
.byte 13
_n51_audio_data_fffffff007157c39:
.byte 0
_n51_audio_data_fffffff007157c3a:
.byte 0
_n51_audio_data_fffffff007157c3b:
.byte 14
_n51_audio_data_fffffff007157c3c:
.byte 0
_n51_audio_data_fffffff007157c3d:
.byte 0
_n51_audio_data_fffffff007157c3e:
.byte 15
_n51_audio_data_fffffff007157c3f:
.byte 0
_n51_audio_data_fffffff007157c40:
.byte 0
_n51_audio_data_fffffff007157c41:
.byte 16
_n51_audio_data_fffffff007157c42:
.byte 0
_n51_audio_data_fffffff007157c43:
.byte 0
_n51_audio_data_fffffff007157c44:
.byte 17
_n51_audio_data_fffffff007157c45:
.byte 0
_n51_audio_data_fffffff007157c46:
.byte 0
_n51_audio_data_fffffff007157c47:
.byte 18
_n51_audio_data_fffffff007157c48:
.byte 0
_n51_audio_data_fffffff007157c49:
.byte 0
_n51_audio_data_fffffff007157c4a:
.byte 19
_n51_audio_data_fffffff007157c4b:
.byte 0
_n51_audio_data_fffffff007157c4c:
.byte 0
_n51_audio_data_fffffff007157c4d:
.byte 255
_n51_audio_data_fffffff007157c4e:
.byte 0
_n51_audio_data_fffffff007157c4f:
.byte 0
_n51_audio_data_fffffff007157c50:
.byte 0
_n51_audio_data_fffffff007157c51:
.byte 0
_n51_audio_data_fffffff007157c52:
.byte 0
_n51_audio_data_fffffff007157c53:
.byte 0
_n51_audio_data_fffffff007157c54:
.byte 1
_n51_audio_data_fffffff007157c55:
.byte 7
_n51_audio_data_fffffff007157c56:
.byte 2
_n51_audio_data_fffffff007157c57:
.byte 3
_n51_audio_data_fffffff007157c58:
.byte 4
_n51_audio_data_fffffff007157c59:
.byte 5
_n51_audio_data_fffffff007157c5a:
.byte 6
_n51_audio_data_fffffff007157c5b:
.byte 9
_n51_audio_data_fffffff007157c5c:
.byte 12
_n51_audio_data_fffffff007157c5d:
.byte 11
_n51_audio_data_fffffff007157c5e:
.byte 10
_n51_audio_data_fffffff007157c5f:
.byte 8
_n51_audio_data_fffffff007157c60:
.byte 14
_n51_audio_data_fffffff007157c61:
.byte 15
_n51_audio_data_fffffff007157c62:
.byte 19
_n51_audio_data_fffffff007157c63:
.byte 20
_n51_audio_data_fffffff007157c64:
.byte 21
_n51_audio_data_fffffff007157c65:
.byte 23
_n51_audio_data_fffffff007157c66:
.byte 24
_n51_audio_data_fffffff007157c67:
.byte 0
_n51_audio_data_fffffff007157c68:
.byte 0
_n51_audio_data_fffffff007157c69:
.byte 2
_n51_audio_data_fffffff007157c6a:
.byte 0
_n51_audio_data_fffffff007157c6b:
.byte 0
_n51_audio_data_fffffff007157c6c:
.byte 0
_n51_audio_data_fffffff007157c6d:
.byte 0
_n51_audio_data_fffffff007157c6e:
.byte 0
_n51_audio_data_fffffff007157c6f:
.byte 0
_n51_audio_data_fffffff007157c70:
.byte 0
_n51_audio_data_fffffff007157c71:
.byte 2
_n51_audio_data_fffffff007157c72:
.byte 0
_n51_audio_data_fffffff007157c73:
.byte 0
_n51_audio_data_fffffff007157c74:
.byte 0
_n51_audio_data_fffffff007157c75:
.byte 0
_n51_audio_data_fffffff007157c76:
.byte 0
_n51_audio_data_fffffff007157c77:
.byte 0
_n51_audio_data_fffffff007157c78:
.byte 0
_n51_audio_data_fffffff007157c79:
.byte 2
_n51_audio_data_fffffff007157c7a:
.byte 0
_n51_audio_data_fffffff007157c7b:
.byte 0
_n51_audio_data_fffffff007157c7c:
.byte 0
_n51_audio_data_fffffff007157c7d:
.byte 0
_n51_audio_data_fffffff007157c7e:
.byte 0
_n51_audio_data_fffffff007157c7f:
.byte 0
_n51_audio_data_fffffff007157c80:
.byte 0
_n51_audio_data_fffffff007157c81:
.byte 2
_n51_audio_data_fffffff007157c82:
.byte 0
_n51_audio_data_fffffff007157c83:
.byte 0
_n51_audio_data_fffffff007157c84:
.byte 0
_n51_audio_data_fffffff007157c85:
.byte 0
_n51_audio_data_fffffff007157c86:
.byte 0
_n51_audio_data_fffffff007157c87:
.byte 0
_n51_audio_data_fffffff007157c88:
.byte 40
_n51_audio_data_fffffff007157c89:
.byte 0
_n51_audio_data_fffffff007157c8a:
.byte 0
_n51_audio_data_fffffff007157c8b:
.byte 0
_n51_audio_data_fffffff007157c8c:
.byte 0
_n51_audio_data_fffffff007157c8d:
.byte 0
_n51_audio_data_fffffff007157c8e:
.byte 0
_n51_audio_data_fffffff007157c8f:
.byte 0
_n51_audio_data_fffffff007157c90:
.byte 40
_n51_audio_data_fffffff007157c91:
.byte 0
_n51_audio_data_fffffff007157c92:
.byte 0
_n51_audio_data_fffffff007157c93:
.byte 0
_n51_audio_data_fffffff007157c94:
.byte 0
_n51_audio_data_fffffff007157c95:
.byte 0
_n51_audio_data_fffffff007157c96:
.byte 0
_n51_audio_data_fffffff007157c97:
.byte 0
_n51_audio_data_fffffff007157c98:
.byte 40
_n51_audio_data_fffffff007157c99:
.byte 0
_n51_audio_data_fffffff007157c9a:
.byte 0
_n51_audio_data_fffffff007157c9b:
.byte 0
_n51_audio_data_fffffff007157c9c:
.byte 0
_n51_audio_data_fffffff007157c9d:
.byte 0
_n51_audio_data_fffffff007157c9e:
.byte 0
_n51_audio_data_fffffff007157c9f:
.byte 0
_n51_audio_data_fffffff007157ca0:
.byte 40
_n51_audio_data_fffffff007157ca1:
.byte 0
_n51_audio_data_fffffff007157ca2:
.byte 0
_n51_audio_data_fffffff007157ca3:
.byte 0
_n51_audio_data_fffffff007157ca4:
.byte 0
_n51_audio_data_fffffff007157ca5:
.byte 0
_n51_audio_data_fffffff007157ca6:
.byte 0
_n51_audio_data_fffffff007157ca7:
.byte 0
_n51_audio_data_fffffff007157ca8:
.byte 40
_n51_audio_data_fffffff007157ca9:
.byte 0
_n51_audio_data_fffffff007157caa:
.byte 0
_n51_audio_data_fffffff007157cab:
.byte 0
_n51_audio_data_fffffff007157cac:
.byte 0
_n51_audio_data_fffffff007157cad:
.byte 0
_n51_audio_data_fffffff007157cae:
.byte 0
_n51_audio_data_fffffff007157caf:
.byte 0
_n51_audio_data_fffffff007157cb0:
.byte 80
_n51_audio_data_fffffff007157cb1:
.byte 0
_n51_audio_data_fffffff007157cb2:
.byte 0
_n51_audio_data_fffffff007157cb3:
.byte 0
_n51_audio_data_fffffff007157cb4:
.byte 0
_n51_audio_data_fffffff007157cb5:
.byte 0
_n51_audio_data_fffffff007157cb6:
.byte 0
_n51_audio_data_fffffff007157cb7:
.byte 0
_n51_audio_data_fffffff007157cb8:
.byte 80
_n51_audio_data_fffffff007157cb9:
.byte 0
_n51_audio_data_fffffff007157cba:
.byte 0
_n51_audio_data_fffffff007157cbb:
.byte 0
_n51_audio_data_fffffff007157cbc:
.byte 0
_n51_audio_data_fffffff007157cbd:
.byte 0
_n51_audio_data_fffffff007157cbe:
.byte 0
_n51_audio_data_fffffff007157cbf:
.byte 0
_n51_audio_data_fffffff007157cc0:
.byte 40
_n51_audio_data_fffffff007157cc1:
.byte 0
_n51_audio_data_fffffff007157cc2:
.byte 0
_n51_audio_data_fffffff007157cc3:
.byte 0
_n51_audio_data_fffffff007157cc4:
.byte 0
_n51_audio_data_fffffff007157cc5:
.byte 0
_n51_audio_data_fffffff007157cc6:
.byte 0
_n51_audio_data_fffffff007157cc7:
.byte 0
_n51_audio_data_fffffff007157cc8:
.byte 100
_n51_audio_data_fffffff007157cc9:
.byte 0
_n51_audio_data_fffffff007157cca:
.byte 0
_n51_audio_data_fffffff007157ccb:
.byte 0
_n51_audio_data_fffffff007157ccc:
.byte 0
_n51_audio_data_fffffff007157ccd:
.byte 0
_n51_audio_data_fffffff007157cce:
.byte 0
_n51_audio_data_fffffff007157ccf:
.byte 0
_n51_audio_data_fffffff007157cd0:
.byte 0
_n51_audio_data_fffffff007157cd1:
.byte 2
_n51_audio_data_fffffff007157cd2:
.byte 0
_n51_audio_data_fffffff007157cd3:
.byte 0
_n51_audio_data_fffffff007157cd4:
.byte 0
_n51_audio_data_fffffff007157cd5:
.byte 0
_n51_audio_data_fffffff007157cd6:
.byte 0
_n51_audio_data_fffffff007157cd7:
.byte 0
_n51_audio_data_fffffff007157cd8:
.byte 40
_n51_audio_data_fffffff007157cd9:
.byte 0
_n51_audio_data_fffffff007157cda:
.byte 0
_n51_audio_data_fffffff007157cdb:
.byte 0
_n51_audio_data_fffffff007157cdc:
.byte 0
_n51_audio_data_fffffff007157cdd:
.byte 0
_n51_audio_data_fffffff007157cde:
.byte 0
_n51_audio_data_fffffff007157cdf:
.byte 0
_n51_audio_data_fffffff007157ce0:
.byte 100
_n51_audio_data_fffffff007157ce1:
.byte 0
_n51_audio_data_fffffff007157ce2:
.byte 0
_n51_audio_data_fffffff007157ce3:
.byte 0
_n51_audio_data_fffffff007157ce4:
.byte 0
_n51_audio_data_fffffff007157ce5:
.byte 0
_n51_audio_data_fffffff007157ce6:
.byte 0
_n51_audio_data_fffffff007157ce7:
.byte 0
_n51_audio_data_fffffff007157ce8:
.byte 40
_n51_audio_data_fffffff007157ce9:
.byte 0
_n51_audio_data_fffffff007157cea:
.byte 0
_n51_audio_data_fffffff007157ceb:
.byte 0
_n51_audio_data_fffffff007157cec:
.byte 0
_n51_audio_data_fffffff007157ced:
.byte 0
_n51_audio_data_fffffff007157cee:
.byte 0
_n51_audio_data_fffffff007157cef:
.byte 0
_n51_audio_data_fffffff007157cf0:
.byte 40
_n51_audio_data_fffffff007157cf1:
.byte 0
_n51_audio_data_fffffff007157cf2:
.byte 0
_n51_audio_data_fffffff007157cf3:
.byte 0
_n51_audio_data_fffffff007157cf4:
.byte 0
_n51_audio_data_fffffff007157cf5:
.byte 0
_n51_audio_data_fffffff007157cf6:
.byte 0
_n51_audio_data_fffffff007157cf7:
.byte 0
_n51_audio_data_fffffff007157cf8:
.byte 40
_n51_audio_data_fffffff007157cf9:
.byte 0
_n51_audio_data_fffffff007157cfa:
.byte 0
_n51_audio_data_fffffff007157cfb:
.byte 0
_n51_audio_data_fffffff007157cfc:
.byte 0
_n51_audio_data_fffffff007157cfd:
.byte 0
_n51_audio_data_fffffff007157cfe:
.byte 0
_n51_audio_data_fffffff007157cff:
.byte 0
_n51_audio_data_fffffff007157d00:
.byte 1
_n51_audio_data_fffffff007157d01:
.byte 0
_n51_audio_data_fffffff007157d02:
.byte 0
_n51_audio_data_fffffff007157d03:
.byte 0
_n51_audio_data_fffffff007157d04:
.byte 118
_n51_audio_data_fffffff007157d05:
.byte 0
_n51_audio_data_fffffff007157d06:
.byte 0
_n51_audio_data_fffffff007157d07:
.byte 0
_n51_audio_data_fffffff007157d08:
.byte 1
_n51_audio_data_fffffff007157d09:
.byte 1
_n51_audio_data_fffffff007157d0a:
.byte 0
_n51_audio_data_fffffff007157d0b:
.byte 0
_n51_audio_data_fffffff007157d0c:
.byte 94
_n51_audio_data_fffffff007157d0d:
.byte 0
_n51_audio_data_fffffff007157d0e:
.byte 0
_n51_audio_data_fffffff007157d0f:
.byte 0
_n51_audio_data_fffffff007157d10:
.byte 1
_n51_audio_data_fffffff007157d11:
.byte 2
_n51_audio_data_fffffff007157d12:
.byte 0
_n51_audio_data_fffffff007157d13:
.byte 0
_n51_audio_data_fffffff007157d14:
.byte 102
_n51_audio_data_fffffff007157d15:
.byte 0
_n51_audio_data_fffffff007157d16:
.byte 0
_n51_audio_data_fffffff007157d17:
.byte 0
_n51_audio_data_fffffff007157d18:
.byte 1
_n51_audio_data_fffffff007157d19:
.byte 3
_n51_audio_data_fffffff007157d1a:
.byte 0
_n51_audio_data_fffffff007157d1b:
.byte 0
_n51_audio_data_fffffff007157d1c:
.byte 115
_n51_audio_data_fffffff007157d1d:
.byte 0
_n51_audio_data_fffffff007157d1e:
.byte 0
_n51_audio_data_fffffff007157d1f:
.byte 0
_n51_audio_data_fffffff007157d20:
.byte 1
_n51_audio_data_fffffff007157d21:
.byte 4
_n51_audio_data_fffffff007157d22:
.byte 0
_n51_audio_data_fffffff007157d23:
.byte 0
_n51_audio_data_fffffff007157d24:
.byte 72
_n51_audio_data_fffffff007157d25:
.byte 0
_n51_audio_data_fffffff007157d26:
.byte 0
_n51_audio_data_fffffff007157d27:
.byte 0
_n51_audio_data_fffffff007157d28:
.byte 30
_n51_audio_data_fffffff007157d29:
.byte 5
_n51_audio_data_fffffff007157d2a:
.byte 0
_n51_audio_data_fffffff007157d2b:
.byte 0
_n51_audio_data_fffffff007157d2c:
.byte 51
_n51_audio_data_fffffff007157d2d:
.byte 0
_n51_audio_data_fffffff007157d2e:
.byte 0
_n51_audio_data_fffffff007157d2f:
.byte 0
_n51_audio_data_fffffff007157d30:
.byte 1
_n51_audio_data_fffffff007157d31:
.byte 153
_n51_audio_data_fffffff007157d32:
.byte 0
_n51_audio_data_fffffff007157d33:
.byte 0
_n51_audio_data_fffffff007157d34:
.byte 6
_n51_audio_data_fffffff007157d35:
.byte 0
_n51_audio_data_fffffff007157d36:
.byte 0
_n51_audio_data_fffffff007157d37:
.byte 0
_n51_audio_data_fffffff007157d38:
.byte 82
_n51_audio_data_fffffff007157d39:
.byte 201
_n51_audio_data_fffffff007157d3a:
.byte 0
_n51_audio_data_fffffff007157d3b:
.byte 0
_n51_audio_data_fffffff007157d3c:
.byte 1
_n51_audio_data_fffffff007157d3d:
.byte 0
_n51_audio_data_fffffff007157d3e:
.byte 0
_n51_audio_data_fffffff007157d3f:
.byte 0
_n51_audio_data_fffffff007157d40:
.byte 0
_n51_audio_data_fffffff007157d41:
.byte 0
_n51_audio_data_fffffff007157d42:
.byte 0
_n51_audio_data_fffffff007157d43:
.byte 0
_n51_audio_data_fffffff007157d44:
.byte 0
_n51_audio_data_fffffff007157d45:
.byte 0
_n51_audio_data_fffffff007157d46:
.byte 0
_n51_audio_data_fffffff007157d47:
.byte 0
_n51_audio_data_fffffff007157d48:
.byte 0
_n51_audio_data_fffffff007157d49:
.byte 0
_n51_audio_data_fffffff007157d4a:
.byte 0
_n51_audio_data_fffffff007157d4b:
.byte 0
_n51_audio_data_fffffff007157d4c:
.byte 64
_n51_audio_data_fffffff007157d4d:
.byte 31
_n51_audio_data_fffffff007157d4e:
.byte 0
_n51_audio_data_fffffff007157d4f:
.byte 0
_n51_audio_data_fffffff007157d50:
.byte 0
_n51_audio_data_fffffff007157d51:
.byte 0
_n51_audio_data_fffffff007157d52:
.byte 0
_n51_audio_data_fffffff007157d53:
.byte 0
_n51_audio_data_fffffff007157d54:
.byte 17
_n51_audio_data_fffffff007157d55:
.byte 43
_n51_audio_data_fffffff007157d56:
.byte 0
_n51_audio_data_fffffff007157d57:
.byte 0
_n51_audio_data_fffffff007157d58:
.byte 0
_n51_audio_data_fffffff007157d59:
.byte 0
_n51_audio_data_fffffff007157d5a:
.byte 0
_n51_audio_data_fffffff007157d5b:
.byte 0
_n51_audio_data_fffffff007157d5c:
.byte 224
_n51_audio_data_fffffff007157d5d:
.byte 46
_n51_audio_data_fffffff007157d5e:
.byte 0
_n51_audio_data_fffffff007157d5f:
.byte 0
_n51_audio_data_fffffff007157d60:
.byte 0
_n51_audio_data_fffffff007157d61:
.byte 0
_n51_audio_data_fffffff007157d62:
.byte 0
_n51_audio_data_fffffff007157d63:
.byte 0
_n51_audio_data_fffffff007157d64:
.byte 128
_n51_audio_data_fffffff007157d65:
.byte 62
_n51_audio_data_fffffff007157d66:
.byte 0
_n51_audio_data_fffffff007157d67:
.byte 0
_n51_audio_data_fffffff007157d68:
.byte 0
_n51_audio_data_fffffff007157d69:
.byte 0
_n51_audio_data_fffffff007157d6a:
.byte 0
_n51_audio_data_fffffff007157d6b:
.byte 0
_n51_audio_data_fffffff007157d6c:
.byte 34
_n51_audio_data_fffffff007157d6d:
.byte 86
_n51_audio_data_fffffff007157d6e:
.byte 0
_n51_audio_data_fffffff007157d6f:
.byte 0
_n51_audio_data_fffffff007157d70:
.byte 0
_n51_audio_data_fffffff007157d71:
.byte 0
_n51_audio_data_fffffff007157d72:
.byte 0
_n51_audio_data_fffffff007157d73:
.byte 0
_n51_audio_data_fffffff007157d74:
.byte 192
_n51_audio_data_fffffff007157d75:
.byte 93
_n51_audio_data_fffffff007157d76:
.byte 0
_n51_audio_data_fffffff007157d77:
.byte 0
_n51_audio_data_fffffff007157d78:
.byte 0
_n51_audio_data_fffffff007157d79:
.byte 0
_n51_audio_data_fffffff007157d7a:
.byte 0
_n51_audio_data_fffffff007157d7b:
.byte 0
_n51_audio_data_fffffff007157d7c:
.byte 0
_n51_audio_data_fffffff007157d7d:
.byte 125
_n51_audio_data_fffffff007157d7e:
.byte 0
_n51_audio_data_fffffff007157d7f:
.byte 0
_n51_audio_data_fffffff007157d80:
.byte 0
_n51_audio_data_fffffff007157d81:
.byte 0
_n51_audio_data_fffffff007157d82:
.byte 0
_n51_audio_data_fffffff007157d83:
.byte 0
_n51_audio_data_fffffff007157d84:
.byte 68
_n51_audio_data_fffffff007157d85:
.byte 172
_n51_audio_data_fffffff007157d86:
.byte 0
_n51_audio_data_fffffff007157d87:
.byte 0
_n51_audio_data_fffffff007157d88:
.byte 0
_n51_audio_data_fffffff007157d89:
.byte 0
_n51_audio_data_fffffff007157d8a:
.byte 0
_n51_audio_data_fffffff007157d8b:
.byte 0
_n51_audio_data_fffffff007157d8c:
.byte 128
_n51_audio_data_fffffff007157d8d:
.byte 187
_n51_audio_data_fffffff007157d8e:
.byte 0
_n51_audio_data_fffffff007157d8f:
.byte 0
_n51_audio_data_fffffff007157d90:
.byte 0
_n51_audio_data_fffffff007157d91:
.byte 0
_n51_audio_data_fffffff007157d92:
.byte 0
_n51_audio_data_fffffff007157d93:
.byte 0
_n51_audio_data_fffffff007157d94:
.byte 0
_n51_audio_data_fffffff007157d95:
.byte 0
_n51_audio_data_fffffff007157d96:
.byte 0
_n51_audio_data_fffffff007157d97:
.byte 0
_n51_audio_data_fffffff007157d98:
.byte 0
_n51_audio_data_fffffff007157d99:
.byte 0
_n51_audio_data_fffffff007157d9a:
.byte 0
_n51_audio_data_fffffff007157d9b:
.byte 0
_n51_audio_data_fffffff007157d9c:
.byte 33
_n51_audio_data_fffffff007157d9d:
.byte 1
_n51_audio_data_fffffff007157d9e:
.byte 38
_n51_audio_data_fffffff007157d9f:
.byte 1
_n51_audio_data_fffffff007157da0:
.byte 43
_n51_audio_data_fffffff007157da1:
.byte 1
_n51_audio_data_fffffff007157da2:
.byte 48
_n51_audio_data_fffffff007157da3:
.byte 1
_n51_audio_data_fffffff007157da4:
.byte 34
_n51_audio_data_fffffff007157da5:
.byte 1
_n51_audio_data_fffffff007157da6:
.byte 39
_n51_audio_data_fffffff007157da7:
.byte 1
_n51_audio_data_fffffff007157da8:
.byte 44
_n51_audio_data_fffffff007157da9:
.byte 1
_n51_audio_data_fffffff007157daa:
.byte 49
_n51_audio_data_fffffff007157dab:
.byte 1
.section __TEXT,__const
.p2align 4
_n51_audio_data_fffffff00701f2e8:
.byte 1
_n51_audio_data_fffffff00701f2e9:
.byte 0
_n51_audio_data_fffffff00701f2ea:
.byte 0
_n51_audio_data_fffffff00701f2eb:
.byte 0
_n51_audio_data_fffffff00701f2ec:
.byte 3
_n51_audio_data_fffffff00701f2ed:
.byte 0
_n51_audio_data_fffffff00701f2ee:
.byte 0
_n51_audio_data_fffffff00701f2ef:
.byte 0
.section __TEXT,__const
.p2align 4
_n51_audio_data_fffffff00703ff50:
.byte 0
_n51_audio_data_fffffff00703ff51:
.byte 0
_n51_audio_data_fffffff00703ff52:
.byte 0
_n51_audio_data_fffffff00703ff53:
.byte 0
_n51_audio_data_fffffff00703ff54:
.byte 0
_n51_audio_data_fffffff00703ff55:
.byte 0
_n51_audio_data_fffffff00703ff56:
.byte 240
_n51_audio_data_fffffff00703ff57:
.byte 63
_n51_audio_data_fffffff00703ff58:
.byte 0
_n51_audio_data_fffffff00703ff59:
.byte 0
_n51_audio_data_fffffff00703ff5a:
.byte 0
_n51_audio_data_fffffff00703ff5b:
.byte 0
_n51_audio_data_fffffff00703ff5c:
.byte 0
_n51_audio_data_fffffff00703ff5d:
.byte 0
_n51_audio_data_fffffff00703ff5e:
.byte 0
_n51_audio_data_fffffff00703ff5f:
.byte 0
.section __TEXT,__const
.p2align 4
_n51_audio_data_fffffff00703ff68:
.byte 0
_n51_audio_data_fffffff00703ff69:
.byte 0
_n51_audio_data_fffffff00703ff6a:
.byte 0
_n51_audio_data_fffffff00703ff6b:
.byte 0
_n51_audio_data_fffffff00703ff6c:
.byte 0
_n51_audio_data_fffffff00703ff6d:
.byte 0
_n51_audio_data_fffffff00703ff6e:
.byte 208
_n51_audio_data_fffffff00703ff6f:
.byte 193
_n51_audio_data_fffffff00703ff70:
.byte 0
_n51_audio_data_fffffff00703ff71:
.byte 0
_n51_audio_data_fffffff00703ff72:
.byte 0
_n51_audio_data_fffffff00703ff73:
.byte 0
_n51_audio_data_fffffff00703ff74:
.byte 0
_n51_audio_data_fffffff00703ff75:
.byte 0
_n51_audio_data_fffffff00703ff76:
.byte 16
_n51_audio_data_fffffff00703ff77:
.byte 62
.section __DATA_CONST,__const
.p2align 3
_n51_audio_data_fffffff00756f9a0:
.quad _n51_audio_data_fffffff00736269c
_n51_audio_data_fffffff00756f9a8:
.quad _n51_audio_data_fffffff0073626a1
_n51_audio_data_fffffff00756f9b0:
.quad _n51_audio_data_fffffff0073626a6
_n51_audio_data_fffffff00756f9b8:
.quad _n51_audio_data_fffffff0073626ab
_n51_audio_data_fffffff00756f9c0:
.quad _n51_audio_data_fffffff0073626b0
_n51_audio_data_fffffff00756f9c8:
.quad _n51_audio_data_fffffff0073626b5
_n51_audio_data_fffffff00756f9d0:
.quad _n51_audio_data_fffffff0073626ba
_n51_audio_data_fffffff00756f9d8:
.quad _n51_audio_data_fffffff0073626bf
_n51_audio_data_fffffff00756f9e0:
.quad _n51_audio_data_fffffff0073626c6
_n51_audio_data_fffffff00756f9e8:
.quad _n51_audio_data_fffffff0073626cd
_n51_audio_data_fffffff00756f9f0:
.quad _n51_audio_data_fffffff0073626d4
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0071c968a:
.byte 110,97,109,101,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0071d0917:
.byte 118,97,108,117,101,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007204dcc:
.byte 99,108,97,115,115,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209c73:
.byte 99,111,110,116,114,111,108,32,73,68,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209c7e:
.byte 98,97,115,101,32,99,108,97,115,115,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209c89:
.byte 115,99,111,112,101,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209c8f:
.byte 101,108,101,109,101,110,116,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209c97:
.byte 114,101,97,100,32,111,110,108,121,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209ca1:
.byte 118,97,114,105,97,110,116,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209ca9:
.byte 109,105,110,105,109,117,109,32,118,97,108,117,101,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209cb7:
.byte 109,97,120,105,109,117,109,32,118,97,108,117,101,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209d0a:
.byte 112,114,111,112,101,114,116,121,32,115,101,108,101,99,116,111,114,115,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209d1d:
.byte 115,116,97,114,116,32,105,110,116,32,118,97,108,117,101,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209d2d:
.byte 115,116,97,114,116,32,100,98,32,118,97,108,117,101,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209d3c:
.byte 105,110,116,101,103,101,114,32,115,116,101,112,115,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007209d4a:
.byte 100,98,32,112,101,114,32,115,116,101,112,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff00736261f:
.byte 65,112,112,108,101,67,83,52,50,76,54,55,65,117,100,105,111,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362631:
.byte 118,115,112,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362635:
.byte 120,115,112,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362639:
.byte 97,111,117,116,49,45,114,99,118,114,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362644:
.byte 97,111,117,116,50,45,104,97,99,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff00736264e:
.byte 108,105,110,101,111,117,116,49,45,108,105,110,101,111,117,116,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff00736265f:
.byte 104,112,111,117,116,45,104,112,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362668:
.byte 108,105,110,101,105,110,45,108,105,110,101,105,110,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362676:
.byte 97,105,110,50,45,101,120,116,109,105,99,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362682:
.byte 102,117,110,99,116,105,111,110,45,109,98,117,115,95,100,111,99,107,95,112,97,114,101,110,116,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff00736269c:
.byte 97,105,110,49,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626a1:
.byte 97,105,110,51,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626a6:
.byte 97,105,110,52,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626ab:
.byte 97,105,110,53,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626b0:
.byte 97,105,110,54,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626b5:
.byte 97,105,110,55,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626ba:
.byte 97,105,110,56,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626bf:
.byte 100,109,105,99,49,97,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626c6:
.byte 100,109,105,99,49,98,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626cd:
.byte 100,109,105,99,50,97,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626d4:
.byte 100,109,105,99,50,98,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626db:
.byte 37,115,45,105,110,116,109,105,99,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626e5:
.byte 37,115,45,98,105,97,115,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626ed:
.byte 104,115,45,100,105,115,97,98,108,101,45,100,101,108,97,121,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073626fe:
.byte 34,37,115,58,32,110,111,32,115,117,105,116,97,98,108,101,32,99,111,100,101,99,32,99,108,111,99,107,32,102,111,117,110,100,34,64,47,66,117,105,108,100,82,111,111,116,47,76,105,98,114,97,114,121,47,67,97,99,104,101,115,47,99,111,109,46,97,112,112,108,101,46,120,98,115,47,83,111,117,114,99,101,115,47,65,112,112,108,101,69,109,98,101,100,100,101,100,65,117,100,105,111,47,65,112,112,108,101,69,109,98,101,100,100,101,100,65,117,100,105,111,45,52,51,50,46,55,48,47,65,112,112,108,101,67,83,52,50,76,54,55,65,117,100,105,111,46,99,112,112,58,50,55,52,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362799:
.byte 34,37,115,58,58,101,110,97,98,108,101,65,117,100,105,111,40,41,32,103,101,116,66,108,111,99,107,67,111,110,116,114,111,108,66,117,102,102,101,114,40,107,66,108,111,99,107,67,111,110,116,114,111,108,95,69,113,117,97,108,105,122,101,114,67,111,101,102,102,105,99,105,101,110,116,115,46,46,46,41,32,114,101,116,117,114,110,101,100,32,78,85,76,76,34,64,47,66,117,105,108,100,82,111,111,116,47,76,105,98,114,97,114,121,47,67,97,99,104,101,115,47,99,111,109,46,97,112,112,108,101,46,120,98,115,47,83,111,117,114,99,101,115,47,65,112,112,108,101,69,109,98,101,100,100,101,100,65,117,100,105,111,47,65,112,112,108,101,69,109,98,101,100,100,101,100,65,117,100,105,111,45,52,51,50,46,55,48,47,65,112,112,108,101,67,83,52,50,76,54,55,65,117,100,105,111,46,99,112,112,58,51,50,52,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362870:
.byte 37,115,58,32,116,105,109,101,100,32,111,117,116,32,119,97,105,116,105,110,103,32,102,111,114,32,99,111,100,101,99,32,115,104,117,116,100,111,119,110,10,10,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff00736289b:
.byte 34,37,115,58,58,83,101,116,86,111,108,117,109,101,115,32,103,101,116,73,110,116,77,105,99,70,108,97,103,70,114,111,109,83,101,108,101,99,116,111,114,32,114,101,116,117,114,110,101,100,32,119,104,105,99,104,73,110,116,77,105,99,61,37,100,92,110,34,64,47,66,117,105,108,100,82,111,111,116,47,76,105,98,114,97,114,121,47,67,97,99,104,101,115,47,99,111,109,46,97,112,112,108,101,46,120,98,115,47,83,111,117,114,99,101,115,47,65,112,112,108,101,69,109,98,101,100,100,101,100,65,117,100,105,111,47,65,112,112,108,101,69,109,98,101,100,100,101,100,65,117,100,105,111,45,52,51,50,46,55,48,47,65,112,112,108,101,67,83,52,50,76,54,55,65,117,100,105,111,46,99,112,112,58,49,57,51,52,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff007362958:
.byte 65,112,112,108,101,67,83,52,50,76,54,55,77,105,107,101,121,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff00736296a:
.byte 65,112,112,108,101,67,83,52,50,76,54,55,77,105,107,101,121,66,117,115,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff00736297f:
.byte 67,83,52,50,76,54,55,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073ce87f:
.byte 37,115,58,32,116,105,109,101,100,32,111,117,116,32,119,97,105,116,105,110,103,32,102,111,114,32,99,111,100,101,99,32,115,104,117,116,100,111,119,110,10,0
.section __TEXT,__cstring,cstring_literals
_n51_audio_data_fffffff0073ce8a9:
.byte 37,115,58,32,83,80,73,32,99,111,101,102,102,105,99,105,101,110,116,32,119,114,105,116,101,32,102,97,105,108,101,100,58,32,37,115,10,0
