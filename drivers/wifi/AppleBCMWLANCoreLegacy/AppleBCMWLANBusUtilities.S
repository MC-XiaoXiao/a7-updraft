/* Apple Inc. N51 16H88 Legacy bus thread/vendor/OTP utilities. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007fee08c
_n51_wifi_core_code_fffffff007fee08c:
// 0xfffffff007fee08c: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fee090
_n51_wifi_core_code_fffffff007fee090:
// 0xfffffff007fee090: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee094
_n51_wifi_core_code_fffffff007fee094:
// 0xfffffff007fee094: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fee098
_n51_wifi_core_code_fffffff007fee098:
// 0xfffffff007fee098: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff007fee09c
_n51_wifi_core_code_fffffff007fee09c:
// 0xfffffff007fee09c: mov x8, x2
mov x8, x2
.globl _n51_wifi_core_code_fffffff007fee0a0
_n51_wifi_core_code_fffffff007fee0a0:
// 0xfffffff007fee0a0: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff007fee0a4
_n51_wifi_core_code_fffffff007fee0a4:
// 0xfffffff007fee0a4: str xzr, [sp, #8]
str xzr, [sp, #8]
.globl _n51_wifi_core_code_fffffff007fee0a8
_n51_wifi_core_code_fffffff007fee0a8:
// 0xfffffff007fee0a8: add x2, sp, #8
add x2, sp, #8
.globl _n51_wifi_core_code_fffffff007fee0ac
_n51_wifi_core_code_fffffff007fee0ac:
// 0xfffffff007fee0ac: mov x1, x8
mov x1, x8
.globl _n51_wifi_core_code_fffffff007fee0b0
_n51_wifi_core_code_fffffff007fee0b0:
// 0xfffffff007fee0b0: bl #0xfffffff0076312d4
bl _kernel_thread_start
.globl _n51_wifi_core_code_fffffff007fee0b4
_n51_wifi_core_code_fffffff007fee0b4:
// 0xfffffff007fee0b4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fee0b8
_n51_wifi_core_code_fffffff007fee0b8:
// 0xfffffff007fee0b8: cbnz w0, #0xfffffff007fee0c4
cbnz w0, _n51_wifi_core_code_fffffff007fee0c4
.globl _n51_wifi_core_code_fffffff007fee0bc
_n51_wifi_core_code_fffffff007fee0bc:
// 0xfffffff007fee0bc: ldr x0, [sp, #8]
ldr x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff007fee0c0
_n51_wifi_core_code_fffffff007fee0c0:
// 0xfffffff007fee0c0: bl #0xfffffff00762d400
bl _thread_deallocate
.globl _n51_wifi_core_code_fffffff007fee0c4
_n51_wifi_core_code_fffffff007fee0c4:
// 0xfffffff007fee0c4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee0c8
_n51_wifi_core_code_fffffff007fee0c8:
// 0xfffffff007fee0c8: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fee0cc
_n51_wifi_core_code_fffffff007fee0cc:
// 0xfffffff007fee0cc: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee0d0
_n51_wifi_core_code_fffffff007fee0d0:
// 0xfffffff007fee0d0: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fee0d4
_n51_wifi_core_code_fffffff007fee0d4:
// 0xfffffff007fee0d4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fee0d8
_n51_wifi_core_code_fffffff007fee0d8:
// 0xfffffff007fee0d8: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fee0dc
_n51_wifi_core_code_fffffff007fee0dc:
// 0xfffffff007fee0dc: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee0e0
_n51_wifi_core_code_fffffff007fee0e0:
// 0xfffffff007fee0e0: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fee0e4
_n51_wifi_core_code_fffffff007fee0e4:
// 0xfffffff007fee0e4: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fee0e8
_n51_wifi_core_code_fffffff007fee0e8:
// 0xfffffff007fee0e8: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fee0ec
_n51_wifi_core_code_fffffff007fee0ec:
// 0xfffffff007fee0ec: mov w19, #0x2bc
mov w19, #0x2bc
.globl _n51_wifi_core_code_fffffff007fee0f0
_n51_wifi_core_code_fffffff007fee0f0:
// 0xfffffff007fee0f0: movk w19, #0xe000, lsl #16
movk w19, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007fee0f4
_n51_wifi_core_code_fffffff007fee0f4:
// 0xfffffff007fee0f4: cbz x1, #0xfffffff007fee148
cbz x1, _n51_wifi_core_code_fffffff007fee148
.globl _n51_wifi_core_code_fffffff007fee0f8
_n51_wifi_core_code_fffffff007fee0f8:
// 0xfffffff007fee0f8: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff007fee0fc
_n51_wifi_core_code_fffffff007fee0fc:
// 0xfffffff007fee0fc: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007fee100
_n51_wifi_core_code_fffffff007fee100:
// 0xfffffff007fee100: ldr x8, [x1]
ldr x8, [x1]
.globl _n51_wifi_core_code_fffffff007fee104
_n51_wifi_core_code_fffffff007fee104:
// 0xfffffff007fee104: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff007fee108
_n51_wifi_core_code_fffffff007fee108:
// 0xfffffff007fee108: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff007fee10c
_n51_wifi_core_code_fffffff007fee10c:
// 0xfffffff007fee10c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee110
_n51_wifi_core_code_fffffff007fee110:
// 0xfffffff007fee110: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007fee114
_n51_wifi_core_code_fffffff007fee114:
// 0xfffffff007fee114: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007fee118
_n51_wifi_core_code_fffffff007fee118:
// 0xfffffff007fee118: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fee11c
_n51_wifi_core_code_fffffff007fee11c:
// 0xfffffff007fee11c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fee120
_n51_wifi_core_code_fffffff007fee120:
// 0xfffffff007fee120: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee124
_n51_wifi_core_code_fffffff007fee124:
// 0xfffffff007fee124: mov w22, w22
mov w22, w22
.globl _n51_wifi_core_code_fffffff007fee128
_n51_wifi_core_code_fffffff007fee128:
// 0xfffffff007fee128: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee12c
_n51_wifi_core_code_fffffff007fee12c:
// 0xfffffff007fee12c: add x1, x1, #0xd59
adrp x1, L_n51_bus_utility_string_fffffff00723ad59@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff00723ad59@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee130
_n51_wifi_core_code_fffffff007fee130:
// 0xfffffff007fee130: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007fee134
_n51_wifi_core_code_fffffff007fee134:
// 0xfffffff007fee134: bl #0xfffffff00804e674
bl _n51_wifi_core_code_fffffff00804e674
.globl _n51_wifi_core_code_fffffff007fee138
_n51_wifi_core_code_fffffff007fee138:
// 0xfffffff007fee138: cbz x0, #0xfffffff007fee150
cbz x0, _n51_wifi_core_code_fffffff007fee150
.globl _n51_wifi_core_code_fffffff007fee13c
_n51_wifi_core_code_fffffff007fee13c:
// 0xfffffff007fee13c: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee140
_n51_wifi_core_code_fffffff007fee140:
// 0xfffffff007fee140: add x0, x0, #0xdaf
adrp x0, L_n51_bus_utility_string_fffffff00723adaf@PAGE
add x0, x0, L_n51_bus_utility_string_fffffff00723adaf@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee144
_n51_wifi_core_code_fffffff007fee144:
// 0xfffffff007fee144: b #0xfffffff007fee26c
b _n51_wifi_core_code_fffffff007fee26c
.globl _n51_wifi_core_code_fffffff007fee148
_n51_wifi_core_code_fffffff007fee148:
// 0xfffffff007fee148: add w19, w19, #6
add w19, w19, #6
.globl _n51_wifi_core_code_fffffff007fee14c
_n51_wifi_core_code_fffffff007fee14c:
// 0xfffffff007fee14c: b #0xfffffff007fee2e8
b _n51_wifi_core_code_fffffff007fee2e8
.globl _n51_wifi_core_code_fffffff007fee150
_n51_wifi_core_code_fffffff007fee150:
// 0xfffffff007fee150: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007fee154
_n51_wifi_core_code_fffffff007fee154:
// 0xfffffff007fee154: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fee158
_n51_wifi_core_code_fffffff007fee158:
// 0xfffffff007fee158: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fee15c
_n51_wifi_core_code_fffffff007fee15c:
// 0xfffffff007fee15c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee160
_n51_wifi_core_code_fffffff007fee160:
// 0xfffffff007fee160: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee164
_n51_wifi_core_code_fffffff007fee164:
// 0xfffffff007fee164: add x1, x1, #0xd5d
adrp x1, L_n51_bus_utility_string_fffffff00723ad5d@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff00723ad5d@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee168
_n51_wifi_core_code_fffffff007fee168:
// 0xfffffff007fee168: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007fee16c
_n51_wifi_core_code_fffffff007fee16c:
// 0xfffffff007fee16c: bl #0xfffffff00804e674
bl _n51_wifi_core_code_fffffff00804e674
.globl _n51_wifi_core_code_fffffff007fee170
_n51_wifi_core_code_fffffff007fee170:
// 0xfffffff007fee170: cbz x0, #0xfffffff007fee180
cbz x0, _n51_wifi_core_code_fffffff007fee180
.globl _n51_wifi_core_code_fffffff007fee174
_n51_wifi_core_code_fffffff007fee174:
// 0xfffffff007fee174: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee178
_n51_wifi_core_code_fffffff007fee178:
// 0xfffffff007fee178: add x0, x0, #0xdb6
adrp x0, L_n51_bus_utility_string_fffffff00723adb6@PAGE
add x0, x0, L_n51_bus_utility_string_fffffff00723adb6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee17c
_n51_wifi_core_code_fffffff007fee17c:
// 0xfffffff007fee17c: b #0xfffffff007fee26c
b _n51_wifi_core_code_fffffff007fee26c
.globl _n51_wifi_core_code_fffffff007fee180
_n51_wifi_core_code_fffffff007fee180:
// 0xfffffff007fee180: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007fee184
_n51_wifi_core_code_fffffff007fee184:
// 0xfffffff007fee184: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fee188
_n51_wifi_core_code_fffffff007fee188:
// 0xfffffff007fee188: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fee18c
_n51_wifi_core_code_fffffff007fee18c:
// 0xfffffff007fee18c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee190
_n51_wifi_core_code_fffffff007fee190:
// 0xfffffff007fee190: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee194
_n51_wifi_core_code_fffffff007fee194:
// 0xfffffff007fee194: add x1, x1, #0xd61
adrp x1, L_n51_bus_utility_string_fffffff00723ad61@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff00723ad61@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee198
_n51_wifi_core_code_fffffff007fee198:
// 0xfffffff007fee198: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007fee19c
_n51_wifi_core_code_fffffff007fee19c:
// 0xfffffff007fee19c: bl #0xfffffff00804e674
bl _n51_wifi_core_code_fffffff00804e674
.globl _n51_wifi_core_code_fffffff007fee1a0
_n51_wifi_core_code_fffffff007fee1a0:
// 0xfffffff007fee1a0: cbz x0, #0xfffffff007fee1b0
cbz x0, _n51_wifi_core_code_fffffff007fee1b0
.globl _n51_wifi_core_code_fffffff007fee1a4
_n51_wifi_core_code_fffffff007fee1a4:
// 0xfffffff007fee1a4: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee1a8
_n51_wifi_core_code_fffffff007fee1a8:
// 0xfffffff007fee1a8: add x0, x0, #0xdba
adrp x0, L_n51_bus_utility_string_fffffff00723adba@PAGE
add x0, x0, L_n51_bus_utility_string_fffffff00723adba@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee1ac
_n51_wifi_core_code_fffffff007fee1ac:
// 0xfffffff007fee1ac: b #0xfffffff007fee26c
b _n51_wifi_core_code_fffffff007fee26c
.globl _n51_wifi_core_code_fffffff007fee1b0
_n51_wifi_core_code_fffffff007fee1b0:
// 0xfffffff007fee1b0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007fee1b4
_n51_wifi_core_code_fffffff007fee1b4:
// 0xfffffff007fee1b4: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fee1b8
_n51_wifi_core_code_fffffff007fee1b8:
// 0xfffffff007fee1b8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fee1bc
_n51_wifi_core_code_fffffff007fee1bc:
// 0xfffffff007fee1bc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee1c0
_n51_wifi_core_code_fffffff007fee1c0:
// 0xfffffff007fee1c0: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee1c4
_n51_wifi_core_code_fffffff007fee1c4:
// 0xfffffff007fee1c4: add x1, x1, #0xd65
adrp x1, L_n51_bus_utility_string_fffffff00723ad65@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff00723ad65@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee1c8
_n51_wifi_core_code_fffffff007fee1c8:
// 0xfffffff007fee1c8: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007fee1cc
_n51_wifi_core_code_fffffff007fee1cc:
// 0xfffffff007fee1cc: bl #0xfffffff00804e674
bl _n51_wifi_core_code_fffffff00804e674
.globl _n51_wifi_core_code_fffffff007fee1d0
_n51_wifi_core_code_fffffff007fee1d0:
// 0xfffffff007fee1d0: cbz x0, #0xfffffff007fee1e0
cbz x0, _n51_wifi_core_code_fffffff007fee1e0
.globl _n51_wifi_core_code_fffffff007fee1d4
_n51_wifi_core_code_fffffff007fee1d4:
// 0xfffffff007fee1d4: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee1d8
_n51_wifi_core_code_fffffff007fee1d8:
// 0xfffffff007fee1d8: add x0, x0, #0xdc2
adrp x0, L_n51_bus_utility_string_fffffff00723adc2@PAGE
add x0, x0, L_n51_bus_utility_string_fffffff00723adc2@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee1dc
_n51_wifi_core_code_fffffff007fee1dc:
// 0xfffffff007fee1dc: b #0xfffffff007fee26c
b _n51_wifi_core_code_fffffff007fee26c
.globl _n51_wifi_core_code_fffffff007fee1e0
_n51_wifi_core_code_fffffff007fee1e0:
// 0xfffffff007fee1e0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007fee1e4
_n51_wifi_core_code_fffffff007fee1e4:
// 0xfffffff007fee1e4: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fee1e8
_n51_wifi_core_code_fffffff007fee1e8:
// 0xfffffff007fee1e8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fee1ec
_n51_wifi_core_code_fffffff007fee1ec:
// 0xfffffff007fee1ec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee1f0
_n51_wifi_core_code_fffffff007fee1f0:
// 0xfffffff007fee1f0: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee1f4
_n51_wifi_core_code_fffffff007fee1f4:
// 0xfffffff007fee1f4: add x1, x1, #0xd69
adrp x1, L_n51_bus_utility_string_fffffff00723ad69@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff00723ad69@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee1f8
_n51_wifi_core_code_fffffff007fee1f8:
// 0xfffffff007fee1f8: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007fee1fc
_n51_wifi_core_code_fffffff007fee1fc:
// 0xfffffff007fee1fc: bl #0xfffffff00804e674
bl _n51_wifi_core_code_fffffff00804e674
.globl _n51_wifi_core_code_fffffff007fee200
_n51_wifi_core_code_fffffff007fee200:
// 0xfffffff007fee200: cbz x0, #0xfffffff007fee210
cbz x0, _n51_wifi_core_code_fffffff007fee210
.globl _n51_wifi_core_code_fffffff007fee204
_n51_wifi_core_code_fffffff007fee204:
// 0xfffffff007fee204: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee208
_n51_wifi_core_code_fffffff007fee208:
// 0xfffffff007fee208: add x0, x0, #0xdc8
adrp x0, L_n51_bus_utility_string_fffffff00723adc8@PAGE
add x0, x0, L_n51_bus_utility_string_fffffff00723adc8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee20c
_n51_wifi_core_code_fffffff007fee20c:
// 0xfffffff007fee20c: b #0xfffffff007fee26c
b _n51_wifi_core_code_fffffff007fee26c
.globl _n51_wifi_core_code_fffffff007fee210
_n51_wifi_core_code_fffffff007fee210:
// 0xfffffff007fee210: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007fee214
_n51_wifi_core_code_fffffff007fee214:
// 0xfffffff007fee214: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fee218
_n51_wifi_core_code_fffffff007fee218:
// 0xfffffff007fee218: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fee21c
_n51_wifi_core_code_fffffff007fee21c:
// 0xfffffff007fee21c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee220
_n51_wifi_core_code_fffffff007fee220:
// 0xfffffff007fee220: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee224
_n51_wifi_core_code_fffffff007fee224:
// 0xfffffff007fee224: add x1, x1, #0xd6d
adrp x1, L_n51_bus_utility_string_fffffff00723ad6d@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff00723ad6d@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee228
_n51_wifi_core_code_fffffff007fee228:
// 0xfffffff007fee228: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007fee22c
_n51_wifi_core_code_fffffff007fee22c:
// 0xfffffff007fee22c: bl #0xfffffff00804e674
bl _n51_wifi_core_code_fffffff00804e674
.globl _n51_wifi_core_code_fffffff007fee230
_n51_wifi_core_code_fffffff007fee230:
// 0xfffffff007fee230: cbz x0, #0xfffffff007fee240
cbz x0, _n51_wifi_core_code_fffffff007fee240
.globl _n51_wifi_core_code_fffffff007fee234
_n51_wifi_core_code_fffffff007fee234:
// 0xfffffff007fee234: adrp x0, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007fee238
_n51_wifi_core_code_fffffff007fee238:
// 0xfffffff007fee238: add x0, x0, #0x77e
adrp x0, L_n51_bus_utility_string_fffffff0071bf77e@PAGE
add x0, x0, L_n51_bus_utility_string_fffffff0071bf77e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee23c
_n51_wifi_core_code_fffffff007fee23c:
// 0xfffffff007fee23c: b #0xfffffff007fee26c
b _n51_wifi_core_code_fffffff007fee26c
.globl _n51_wifi_core_code_fffffff007fee240
_n51_wifi_core_code_fffffff007fee240:
// 0xfffffff007fee240: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007fee244
_n51_wifi_core_code_fffffff007fee244:
// 0xfffffff007fee244: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fee248
_n51_wifi_core_code_fffffff007fee248:
// 0xfffffff007fee248: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fee24c
_n51_wifi_core_code_fffffff007fee24c:
// 0xfffffff007fee24c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee250
_n51_wifi_core_code_fffffff007fee250:
// 0xfffffff007fee250: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee254
_n51_wifi_core_code_fffffff007fee254:
// 0xfffffff007fee254: add x1, x1, #0xd71
adrp x1, L_n51_bus_utility_string_fffffff00723ad71@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff00723ad71@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee258
_n51_wifi_core_code_fffffff007fee258:
// 0xfffffff007fee258: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007fee25c
_n51_wifi_core_code_fffffff007fee25c:
// 0xfffffff007fee25c: bl #0xfffffff00804e674
bl _n51_wifi_core_code_fffffff00804e674
.globl _n51_wifi_core_code_fffffff007fee260
_n51_wifi_core_code_fffffff007fee260:
// 0xfffffff007fee260: cbz x0, #0xfffffff007fee300
cbz x0, _n51_wifi_core_code_fffffff007fee300
.globl _n51_wifi_core_code_fffffff007fee264
_n51_wifi_core_code_fffffff007fee264:
// 0xfffffff007fee264: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee268
_n51_wifi_core_code_fffffff007fee268:
// 0xfffffff007fee268: add x0, x0, #0xdcc
adrp x0, L_n51_bus_utility_string_fffffff00723adcc@PAGE
add x0, x0, L_n51_bus_utility_string_fffffff00723adcc@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee26c
_n51_wifi_core_code_fffffff007fee26c:
// 0xfffffff007fee26c: bl #0xfffffff007c08cdc
bl __ZN8OSString11withCStringEPKc
.globl _n51_wifi_core_code_fffffff007fee270
_n51_wifi_core_code_fffffff007fee270:
// 0xfffffff007fee270: cbz x0, #0xfffffff007fee2e8
cbz x0, _n51_wifi_core_code_fffffff007fee2e8
.globl _n51_wifi_core_code_fffffff007fee274
_n51_wifi_core_code_fffffff007fee274:
// 0xfffffff007fee274: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007fee278
_n51_wifi_core_code_fffffff007fee278:
// 0xfffffff007fee278: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee27c
_n51_wifi_core_code_fffffff007fee27c:
// 0xfffffff007fee27c: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fee280
_n51_wifi_core_code_fffffff007fee280:
// 0xfffffff007fee280: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee284
_n51_wifi_core_code_fffffff007fee284:
// 0xfffffff007fee284: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff007fee288
_n51_wifi_core_code_fffffff007fee288:
// 0xfffffff007fee288: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007fee28c
_n51_wifi_core_code_fffffff007fee28c:
// 0xfffffff007fee28c: ldr x8, [x8, #0xc8]
ldr x8, [x8, #208]
.globl _n51_wifi_core_code_fffffff007fee290
_n51_wifi_core_code_fffffff007fee290:
// 0xfffffff007fee290: adrp x1, #0xfffffff007200000
nop
.globl _n51_wifi_core_code_fffffff007fee294
_n51_wifi_core_code_fffffff007fee294:
// 0xfffffff007fee294: add x1, x1, #0x210
adrp x1, L_n51_bus_utility_string_fffffff007200210@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff007200210@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee298
_n51_wifi_core_code_fffffff007fee298:
// 0xfffffff007fee298: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fee29c
_n51_wifi_core_code_fffffff007fee29c:
// 0xfffffff007fee29c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee2a0
_n51_wifi_core_code_fffffff007fee2a0:
// 0xfffffff007fee2a0: tbz w0, #0, #0xfffffff007fee2bc
tbz w0, #0, _n51_wifi_core_code_fffffff007fee2bc
.globl _n51_wifi_core_code_fffffff007fee2a4
_n51_wifi_core_code_fffffff007fee2a4:
// 0xfffffff007fee2a4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007fee2a8
_n51_wifi_core_code_fffffff007fee2a8:
// 0xfffffff007fee2a8: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007fee2ac
_n51_wifi_core_code_fffffff007fee2ac:
// 0xfffffff007fee2ac: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fee2b0
_n51_wifi_core_code_fffffff007fee2b0:
// 0xfffffff007fee2b0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee2b4
_n51_wifi_core_code_fffffff007fee2b4:
// 0xfffffff007fee2b4: mov w19, #0
mov w19, #0
.globl _n51_wifi_core_code_fffffff007fee2b8
_n51_wifi_core_code_fffffff007fee2b8:
// 0xfffffff007fee2b8: b #0xfffffff007fee2e8
b _n51_wifi_core_code_fffffff007fee2e8
.globl _n51_wifi_core_code_fffffff007fee2bc
_n51_wifi_core_code_fffffff007fee2bc:
// 0xfffffff007fee2bc: ldr x0, [x20, #0xa8]
ldr x0, [x20, #0xa8]
.globl _n51_wifi_core_code_fffffff007fee2c0
_n51_wifi_core_code_fffffff007fee2c0:
// 0xfffffff007fee2c0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee2c4
_n51_wifi_core_code_fffffff007fee2c4:
// 0xfffffff007fee2c4: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee2c8
_n51_wifi_core_code_fffffff007fee2c8:
// 0xfffffff007fee2c8: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007fee2cc
_n51_wifi_core_code_fffffff007fee2cc:
// 0xfffffff007fee2cc: b.lt #0xfffffff007fee2d8
b.lt _n51_wifi_core_code_fffffff007fee2d8
.globl _n51_wifi_core_code_fffffff007fee2d0
_n51_wifi_core_code_fffffff007fee2d0:
// 0xfffffff007fee2d0: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007fee2d4
_n51_wifi_core_code_fffffff007fee2d4:
// 0xfffffff007fee2d4: tbnz w8, #7, #0xfffffff007fee340
tbnz w8, #7, _n51_wifi_core_code_fffffff007fee340
.globl _n51_wifi_core_code_fffffff007fee2d8
_n51_wifi_core_code_fffffff007fee2d8:
// 0xfffffff007fee2d8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007fee2dc
_n51_wifi_core_code_fffffff007fee2dc:
// 0xfffffff007fee2dc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007fee2e0
_n51_wifi_core_code_fffffff007fee2e0:
// 0xfffffff007fee2e0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fee2e4
_n51_wifi_core_code_fffffff007fee2e4:
// 0xfffffff007fee2e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee2e8
_n51_wifi_core_code_fffffff007fee2e8:
// 0xfffffff007fee2e8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee2ec
_n51_wifi_core_code_fffffff007fee2ec:
// 0xfffffff007fee2ec: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fee2f0
_n51_wifi_core_code_fffffff007fee2f0:
// 0xfffffff007fee2f0: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fee2f4
_n51_wifi_core_code_fffffff007fee2f4:
// 0xfffffff007fee2f4: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee2f8
_n51_wifi_core_code_fffffff007fee2f8:
// 0xfffffff007fee2f8: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fee2fc
_n51_wifi_core_code_fffffff007fee2fc:
// 0xfffffff007fee2fc: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fee300
_n51_wifi_core_code_fffffff007fee300:
// 0xfffffff007fee300: ldr x0, [x20, #0xa8]
ldr x0, [x20, #0xa8]
.globl _n51_wifi_core_code_fffffff007fee304
_n51_wifi_core_code_fffffff007fee304:
// 0xfffffff007fee304: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee308
_n51_wifi_core_code_fffffff007fee308:
// 0xfffffff007fee308: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee30c
_n51_wifi_core_code_fffffff007fee30c:
// 0xfffffff007fee30c: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007fee310
_n51_wifi_core_code_fffffff007fee310:
// 0xfffffff007fee310: b.lt #0xfffffff007fee2e8
b.lt _n51_wifi_core_code_fffffff007fee2e8
.globl _n51_wifi_core_code_fffffff007fee314
_n51_wifi_core_code_fffffff007fee314:
// 0xfffffff007fee314: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007fee318
_n51_wifi_core_code_fffffff007fee318:
// 0xfffffff007fee318: tbz w8, #7, #0xfffffff007fee2e8
tbz w8, #7, _n51_wifi_core_code_fffffff007fee2e8
.globl _n51_wifi_core_code_fffffff007fee31c
_n51_wifi_core_code_fffffff007fee31c:
// 0xfffffff007fee31c: mov w8, #0x154
mov w8, #0x154
.globl _n51_wifi_core_code_fffffff007fee320
_n51_wifi_core_code_fffffff007fee320:
// 0xfffffff007fee320: adrp x9, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee324
_n51_wifi_core_code_fffffff007fee324:
// 0xfffffff007fee324: add x9, x9, #0xd9b
adrp x9, L_n51_bus_utility_string_fffffff00723ad9b@PAGE
add x9, x9, L_n51_bus_utility_string_fffffff00723ad9b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee328
_n51_wifi_core_code_fffffff007fee328:
// 0xfffffff007fee328: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee32c
_n51_wifi_core_code_fffffff007fee32c:
// 0xfffffff007fee32c: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee330
_n51_wifi_core_code_fffffff007fee330:
// 0xfffffff007fee330: add x2, x2, #0xd75
adrp x2, L_n51_bus_utility_string_fffffff00723ad75@PAGE
add x2, x2, L_n51_bus_utility_string_fffffff00723ad75@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee334
_n51_wifi_core_code_fffffff007fee334:
// 0xfffffff007fee334: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff007fee338
_n51_wifi_core_code_fffffff007fee338:
// 0xfffffff007fee338: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007fee33c
_n51_wifi_core_code_fffffff007fee33c:
// 0xfffffff007fee33c: b #0xfffffff007fee2e8
b _n51_wifi_core_code_fffffff007fee2e8
.globl _n51_wifi_core_code_fffffff007fee340
_n51_wifi_core_code_fffffff007fee340:
// 0xfffffff007fee340: mov w8, #0x15a
mov w8, #0x15a
.globl _n51_wifi_core_code_fffffff007fee344
_n51_wifi_core_code_fffffff007fee344:
// 0xfffffff007fee344: adrp x9, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee348
_n51_wifi_core_code_fffffff007fee348:
// 0xfffffff007fee348: add x9, x9, #0xd9b
adrp x9, L_n51_bus_utility_string_fffffff00723ad9b@PAGE
add x9, x9, L_n51_bus_utility_string_fffffff00723ad9b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee34c
_n51_wifi_core_code_fffffff007fee34c:
// 0xfffffff007fee34c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee350
_n51_wifi_core_code_fffffff007fee350:
// 0xfffffff007fee350: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee354
_n51_wifi_core_code_fffffff007fee354:
// 0xfffffff007fee354: add x2, x2, #0xdd2
adrp x2, L_n51_bus_utility_string_fffffff00723add2@PAGE
add x2, x2, L_n51_bus_utility_string_fffffff00723add2@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee358
_n51_wifi_core_code_fffffff007fee358:
// 0xfffffff007fee358: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff007fee35c
_n51_wifi_core_code_fffffff007fee35c:
// 0xfffffff007fee35c: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007fee360
_n51_wifi_core_code_fffffff007fee360:
// 0xfffffff007fee360: b #0xfffffff007fee2d8
b _n51_wifi_core_code_fffffff007fee2d8
.globl _n51_wifi_core_code_fffffff007fee364
_n51_wifi_core_code_fffffff007fee364:
// 0xfffffff007fee364: sub sp, sp, #0x90
sub sp, sp, #0x90
.globl _n51_wifi_core_code_fffffff007fee368
_n51_wifi_core_code_fffffff007fee368:
// 0xfffffff007fee368: stp x28, x27, [sp, #0x30]
stp x28, x27, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fee36c
_n51_wifi_core_code_fffffff007fee36c:
// 0xfffffff007fee36c: stp x26, x25, [sp, #0x40]
stp x26, x25, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fee370
_n51_wifi_core_code_fffffff007fee370:
// 0xfffffff007fee370: stp x24, x23, [sp, #0x50]
stp x24, x23, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007fee374
_n51_wifi_core_code_fffffff007fee374:
// 0xfffffff007fee374: stp x22, x21, [sp, #0x60]
stp x22, x21, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007fee378
_n51_wifi_core_code_fffffff007fee378:
// 0xfffffff007fee378: stp x20, x19, [sp, #0x70]
stp x20, x19, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007fee37c
_n51_wifi_core_code_fffffff007fee37c:
// 0xfffffff007fee37c: stp x29, x30, [sp, #0x80]
stp x29, x30, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007fee380
_n51_wifi_core_code_fffffff007fee380:
// 0xfffffff007fee380: add x29, sp, #0x80
add x29, sp, #0x80
.globl _n51_wifi_core_code_fffffff007fee384
_n51_wifi_core_code_fffffff007fee384:
// 0xfffffff007fee384: mov x21, x4
mov x21, x4
.globl _n51_wifi_core_code_fffffff007fee388
_n51_wifi_core_code_fffffff007fee388:
// 0xfffffff007fee388: mov x22, x3
mov x22, x3
.globl _n51_wifi_core_code_fffffff007fee38c
_n51_wifi_core_code_fffffff007fee38c:
// 0xfffffff007fee38c: mov x23, x2
mov x23, x2
.globl _n51_wifi_core_code_fffffff007fee390
_n51_wifi_core_code_fffffff007fee390:
// 0xfffffff007fee390: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff007fee394
_n51_wifi_core_code_fffffff007fee394:
// 0xfffffff007fee394: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007fee398
_n51_wifi_core_code_fffffff007fee398:
// 0xfffffff007fee398: ldr x8, [x1]
ldr x8, [x1]
.globl _n51_wifi_core_code_fffffff007fee39c
_n51_wifi_core_code_fffffff007fee39c:
// 0xfffffff007fee39c: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff007fee3a0
_n51_wifi_core_code_fffffff007fee3a0:
// 0xfffffff007fee3a0: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff007fee3a4
_n51_wifi_core_code_fffffff007fee3a4:
// 0xfffffff007fee3a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee3a8
_n51_wifi_core_code_fffffff007fee3a8:
// 0xfffffff007fee3a8: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007fee3ac
_n51_wifi_core_code_fffffff007fee3ac:
// 0xfffffff007fee3ac: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fee3b0
_n51_wifi_core_code_fffffff007fee3b0:
// 0xfffffff007fee3b0: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007fee3b4
_n51_wifi_core_code_fffffff007fee3b4:
// 0xfffffff007fee3b4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee3b8
_n51_wifi_core_code_fffffff007fee3b8:
// 0xfffffff007fee3b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee3bc
_n51_wifi_core_code_fffffff007fee3bc:
// 0xfffffff007fee3bc: cbz w0, #0xfffffff007fee4a0
cbz w0, _n51_wifi_core_code_fffffff007fee4a0
.globl _n51_wifi_core_code_fffffff007fee3c0
_n51_wifi_core_code_fffffff007fee3c0:
// 0xfffffff007fee3c0: mov x27, #0
mov x27, #0
.globl _n51_wifi_core_code_fffffff007fee3c4
_n51_wifi_core_code_fffffff007fee3c4:
// 0xfffffff007fee3c4: mov w28, w0
mov w28, w0
.globl _n51_wifi_core_code_fffffff007fee3c8
_n51_wifi_core_code_fffffff007fee3c8:
// 0xfffffff007fee3c8: adrp x25, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee3cc
_n51_wifi_core_code_fffffff007fee3cc:
// 0xfffffff007fee3cc: add x25, x25, #0xdfb
adrp x25, L_n51_bus_utility_string_fffffff00723adfb@PAGE
add x25, x25, L_n51_bus_utility_string_fffffff00723adfb@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee3d0
_n51_wifi_core_code_fffffff007fee3d0:
// 0xfffffff007fee3d0: ldrb w1, [x24, x27]
ldrb w1, [x24, x27]
.globl _n51_wifi_core_code_fffffff007fee3d4
_n51_wifi_core_code_fffffff007fee3d4:
// 0xfffffff007fee3d4: cbz w1, #0xfffffff007fee430
cbz w1, _n51_wifi_core_code_fffffff007fee430
.globl _n51_wifi_core_code_fffffff007fee3d8
_n51_wifi_core_code_fffffff007fee3d8:
// 0xfffffff007fee3d8: cmp w1, #0xff
cmp w1, #0xff
.globl _n51_wifi_core_code_fffffff007fee3dc
_n51_wifi_core_code_fffffff007fee3dc:
// 0xfffffff007fee3dc: b.eq #0xfffffff007fee484
b.eq _n51_wifi_core_code_fffffff007fee484
.globl _n51_wifi_core_code_fffffff007fee3e0
_n51_wifi_core_code_fffffff007fee3e0:
// 0xfffffff007fee3e0: add x9, x27, #2
add x9, x27, #2
.globl _n51_wifi_core_code_fffffff007fee3e4
_n51_wifi_core_code_fffffff007fee3e4:
// 0xfffffff007fee3e4: cmp x9, x28
cmp x9, x28
.globl _n51_wifi_core_code_fffffff007fee3e8
_n51_wifi_core_code_fffffff007fee3e8:
// 0xfffffff007fee3e8: b.hi #0xfffffff007fee4c8
b.hi _n51_wifi_core_code_fffffff007fee4c8
.globl _n51_wifi_core_code_fffffff007fee3ec
_n51_wifi_core_code_fffffff007fee3ec:
// 0xfffffff007fee3ec: add x8, x24, x27
add x8, x24, x27
.globl _n51_wifi_core_code_fffffff007fee3f0
_n51_wifi_core_code_fffffff007fee3f0:
// 0xfffffff007fee3f0: ldrb w2, [x8, #1]
ldrb w2, [x8, #1]
.globl _n51_wifi_core_code_fffffff007fee3f4
_n51_wifi_core_code_fffffff007fee3f4:
// 0xfffffff007fee3f4: add x8, x2, #2
add x8, x2, #2
.globl _n51_wifi_core_code_fffffff007fee3f8
_n51_wifi_core_code_fffffff007fee3f8:
// 0xfffffff007fee3f8: add x26, x8, x27
add x26, x8, x27
.globl _n51_wifi_core_code_fffffff007fee3fc
_n51_wifi_core_code_fffffff007fee3fc:
// 0xfffffff007fee3fc: cmp x26, x28
cmp x26, x28
.globl _n51_wifi_core_code_fffffff007fee400
_n51_wifi_core_code_fffffff007fee400:
// 0xfffffff007fee400: b.hi #0xfffffff007fee510
b.hi _n51_wifi_core_code_fffffff007fee510
.globl _n51_wifi_core_code_fffffff007fee404
_n51_wifi_core_code_fffffff007fee404:
// 0xfffffff007fee404: add x8, x24, x9
add x8, x24, x9
.globl _n51_wifi_core_code_fffffff007fee408
_n51_wifi_core_code_fffffff007fee408:
// 0xfffffff007fee408: cmp w2, #0
cmp w2, #0
.globl _n51_wifi_core_code_fffffff007fee40c
_n51_wifi_core_code_fffffff007fee40c:
// 0xfffffff007fee40c: csel x3, xzr, x8, eq
csel x3, xzr, x8, eq
.globl _n51_wifi_core_code_fffffff007fee410
_n51_wifi_core_code_fffffff007fee410:
// 0xfffffff007fee410: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007fee414
_n51_wifi_core_code_fffffff007fee414:
// 0xfffffff007fee414: mov x4, x21
mov x4, x21
.globl _n51_wifi_core_code_fffffff007fee418
_n51_wifi_core_code_fffffff007fee418:
// 0xfffffff007fee418: blr x22
blr x22
.globl _n51_wifi_core_code_fffffff007fee41c
_n51_wifi_core_code_fffffff007fee41c:
// 0xfffffff007fee41c: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff007fee420
_n51_wifi_core_code_fffffff007fee420:
// 0xfffffff007fee420: csel x27, x26, x27, eq
csel x27, x26, x27, eq
.globl _n51_wifi_core_code_fffffff007fee424
_n51_wifi_core_code_fffffff007fee424:
// 0xfffffff007fee424: csel w19, w19, w0, eq
csel w19, w19, w0, eq
.globl _n51_wifi_core_code_fffffff007fee428
_n51_wifi_core_code_fffffff007fee428:
// 0xfffffff007fee428: cbz w0, #0xfffffff007fee450
cbz w0, _n51_wifi_core_code_fffffff007fee450
.globl _n51_wifi_core_code_fffffff007fee42c
_n51_wifi_core_code_fffffff007fee42c:
// 0xfffffff007fee42c: b #0xfffffff007fee4a4
b _n51_wifi_core_code_fffffff007fee4a4
.globl _n51_wifi_core_code_fffffff007fee430
_n51_wifi_core_code_fffffff007fee430:
// 0xfffffff007fee430: ldr x0, [x20, #0xa8]
ldr x0, [x20, #0xa8]
.globl _n51_wifi_core_code_fffffff007fee434
_n51_wifi_core_code_fffffff007fee434:
// 0xfffffff007fee434: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee438
_n51_wifi_core_code_fffffff007fee438:
// 0xfffffff007fee438: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee43c
_n51_wifi_core_code_fffffff007fee43c:
// 0xfffffff007fee43c: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff007fee440
_n51_wifi_core_code_fffffff007fee440:
// 0xfffffff007fee440: b.lt #0xfffffff007fee44c
b.lt _n51_wifi_core_code_fffffff007fee44c
.globl _n51_wifi_core_code_fffffff007fee444
_n51_wifi_core_code_fffffff007fee444:
// 0xfffffff007fee444: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff007fee448
_n51_wifi_core_code_fffffff007fee448:
// 0xfffffff007fee448: tbnz w8, #2, #0xfffffff007fee45c
tbnz w8, #2, _n51_wifi_core_code_fffffff007fee45c
.globl _n51_wifi_core_code_fffffff007fee44c
_n51_wifi_core_code_fffffff007fee44c:
// 0xfffffff007fee44c: add x27, x27, #1
add x27, x27, #1
.globl _n51_wifi_core_code_fffffff007fee450
_n51_wifi_core_code_fffffff007fee450:
// 0xfffffff007fee450: cmp x27, x28
cmp x27, x28
.globl _n51_wifi_core_code_fffffff007fee454
_n51_wifi_core_code_fffffff007fee454:
// 0xfffffff007fee454: b.lo #0xfffffff007fee3d0
b.lo _n51_wifi_core_code_fffffff007fee3d0
.globl _n51_wifi_core_code_fffffff007fee458
_n51_wifi_core_code_fffffff007fee458:
// 0xfffffff007fee458: b #0xfffffff007fee4a0
b _n51_wifi_core_code_fffffff007fee4a0
.globl _n51_wifi_core_code_fffffff007fee45c
_n51_wifi_core_code_fffffff007fee45c:
// 0xfffffff007fee45c: stp x27, x1, [sp, #0x10]
stp x27, x1, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee460
_n51_wifi_core_code_fffffff007fee460:
// 0xfffffff007fee460: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff007fee464
_n51_wifi_core_code_fffffff007fee464:
// 0xfffffff007fee464: adrp x8, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee468
_n51_wifi_core_code_fffffff007fee468:
// 0xfffffff007fee468: add x8, x8, #0xe1c
adrp x8, L_n51_bus_utility_string_fffffff00723ae1c@PAGE
add x8, x8, L_n51_bus_utility_string_fffffff00723ae1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee46c
_n51_wifi_core_code_fffffff007fee46c:
// 0xfffffff007fee46c: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee470
_n51_wifi_core_code_fffffff007fee470:
// 0xfffffff007fee470: mov w8, #0x188
mov w8, #0x188
.globl _n51_wifi_core_code_fffffff007fee474
_n51_wifi_core_code_fffffff007fee474:
// 0xfffffff007fee474: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff007fee478
_n51_wifi_core_code_fffffff007fee478:
// 0xfffffff007fee478: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff007fee47c
_n51_wifi_core_code_fffffff007fee47c:
// 0xfffffff007fee47c: bl #0xfffffff007f69b6c
bl _n51_wifi_provision_native_fffffff005f56c18
.globl _n51_wifi_core_code_fffffff007fee480
_n51_wifi_core_code_fffffff007fee480:
// 0xfffffff007fee480: b #0xfffffff007fee44c
b _n51_wifi_core_code_fffffff007fee44c
.globl _n51_wifi_core_code_fffffff007fee484
_n51_wifi_core_code_fffffff007fee484:
// 0xfffffff007fee484: ldr x0, [x20, #0xa8]
ldr x0, [x20, #0xa8]
.globl _n51_wifi_core_code_fffffff007fee488
_n51_wifi_core_code_fffffff007fee488:
// 0xfffffff007fee488: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee48c
_n51_wifi_core_code_fffffff007fee48c:
// 0xfffffff007fee48c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee490
_n51_wifi_core_code_fffffff007fee490:
// 0xfffffff007fee490: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007fee494
_n51_wifi_core_code_fffffff007fee494:
// 0xfffffff007fee494: b.lt #0xfffffff007fee4a0
b.lt _n51_wifi_core_code_fffffff007fee4a0
.globl _n51_wifi_core_code_fffffff007fee498
_n51_wifi_core_code_fffffff007fee498:
// 0xfffffff007fee498: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007fee49c
_n51_wifi_core_code_fffffff007fee49c:
// 0xfffffff007fee49c: tbnz w8, #7, #0xfffffff007fee558
tbnz w8, #7, _n51_wifi_core_code_fffffff007fee558
.globl _n51_wifi_core_code_fffffff007fee4a0
_n51_wifi_core_code_fffffff007fee4a0:
// 0xfffffff007fee4a0: mov w19, #0
mov w19, #0
.globl _n51_wifi_core_code_fffffff007fee4a4
_n51_wifi_core_code_fffffff007fee4a4:
// 0xfffffff007fee4a4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee4a8
_n51_wifi_core_code_fffffff007fee4a8:
// 0xfffffff007fee4a8: ldp x29, x30, [sp, #0x80]
ldp x29, x30, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007fee4ac
_n51_wifi_core_code_fffffff007fee4ac:
// 0xfffffff007fee4ac: ldp x20, x19, [sp, #0x70]
ldp x20, x19, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007fee4b0
_n51_wifi_core_code_fffffff007fee4b0:
// 0xfffffff007fee4b0: ldp x22, x21, [sp, #0x60]
ldp x22, x21, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007fee4b4
_n51_wifi_core_code_fffffff007fee4b4:
// 0xfffffff007fee4b4: ldp x24, x23, [sp, #0x50]
ldp x24, x23, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007fee4b8
_n51_wifi_core_code_fffffff007fee4b8:
// 0xfffffff007fee4b8: ldp x26, x25, [sp, #0x40]
ldp x26, x25, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fee4bc
_n51_wifi_core_code_fffffff007fee4bc:
// 0xfffffff007fee4bc: ldp x28, x27, [sp, #0x30]
ldp x28, x27, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fee4c0
_n51_wifi_core_code_fffffff007fee4c0:
// 0xfffffff007fee4c0: add sp, sp, #0x90
add sp, sp, #0x90
.globl _n51_wifi_core_code_fffffff007fee4c4
_n51_wifi_core_code_fffffff007fee4c4:
// 0xfffffff007fee4c4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fee4c8
_n51_wifi_core_code_fffffff007fee4c8:
// 0xfffffff007fee4c8: mov w19, #0x2db
mov w19, #0x2db
.globl _n51_wifi_core_code_fffffff007fee4cc
_n51_wifi_core_code_fffffff007fee4cc:
// 0xfffffff007fee4cc: movk w19, #0xe000, lsl #16
movk w19, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007fee4d0
_n51_wifi_core_code_fffffff007fee4d0:
// 0xfffffff007fee4d0: ldr x0, [x20, #0xa8]
ldr x0, [x20, #0xa8]
.globl _n51_wifi_core_code_fffffff007fee4d4
_n51_wifi_core_code_fffffff007fee4d4:
// 0xfffffff007fee4d4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee4d8
_n51_wifi_core_code_fffffff007fee4d8:
// 0xfffffff007fee4d8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee4dc
_n51_wifi_core_code_fffffff007fee4dc:
// 0xfffffff007fee4dc: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007fee4e0
_n51_wifi_core_code_fffffff007fee4e0:
// 0xfffffff007fee4e0: b.lt #0xfffffff007fee4a4
b.lt _n51_wifi_core_code_fffffff007fee4a4
.globl _n51_wifi_core_code_fffffff007fee4e4
_n51_wifi_core_code_fffffff007fee4e4:
// 0xfffffff007fee4e4: sub x8, x28, x27
sub x8, x28, x27
.globl _n51_wifi_core_code_fffffff007fee4e8
_n51_wifi_core_code_fffffff007fee4e8:
// 0xfffffff007fee4e8: mov w9, #2
mov w9, #2
.globl _n51_wifi_core_code_fffffff007fee4ec
_n51_wifi_core_code_fffffff007fee4ec:
// 0xfffffff007fee4ec: stp x9, x8, [sp, #0x20]
stp x9, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fee4f0
_n51_wifi_core_code_fffffff007fee4f0:
// 0xfffffff007fee4f0: stp x27, x1, [sp, #0x10]
stp x27, x1, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee4f4
_n51_wifi_core_code_fffffff007fee4f4:
// 0xfffffff007fee4f4: mov w8, #0x198
mov w8, #0x198
.globl _n51_wifi_core_code_fffffff007fee4f8
_n51_wifi_core_code_fffffff007fee4f8:
// 0xfffffff007fee4f8: adrp x9, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee4fc
_n51_wifi_core_code_fffffff007fee4fc:
// 0xfffffff007fee4fc: add x9, x9, #0xe1c
adrp x9, L_n51_bus_utility_string_fffffff00723ae1c@PAGE
add x9, x9, L_n51_bus_utility_string_fffffff00723ae1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee500
_n51_wifi_core_code_fffffff007fee500:
// 0xfffffff007fee500: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee504
_n51_wifi_core_code_fffffff007fee504:
// 0xfffffff007fee504: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee508
_n51_wifi_core_code_fffffff007fee508:
// 0xfffffff007fee508: add x1, x1, #0xe4a
adrp x1, L_n51_bus_utility_string_fffffff00723ae4a@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff00723ae4a@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee50c
_n51_wifi_core_code_fffffff007fee50c:
// 0xfffffff007fee50c: b #0xfffffff007fee550
b _n51_wifi_core_code_fffffff007fee550
.globl _n51_wifi_core_code_fffffff007fee510
_n51_wifi_core_code_fffffff007fee510:
// 0xfffffff007fee510: mov w19, #0x2db
mov w19, #0x2db
.globl _n51_wifi_core_code_fffffff007fee514
_n51_wifi_core_code_fffffff007fee514:
// 0xfffffff007fee514: movk w19, #0xe000, lsl #16
movk w19, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007fee518
_n51_wifi_core_code_fffffff007fee518:
// 0xfffffff007fee518: ldr x0, [x20, #0xa8]
ldr x0, [x20, #0xa8]
.globl _n51_wifi_core_code_fffffff007fee51c
_n51_wifi_core_code_fffffff007fee51c:
// 0xfffffff007fee51c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee520
_n51_wifi_core_code_fffffff007fee520:
// 0xfffffff007fee520: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007fee524
_n51_wifi_core_code_fffffff007fee524:
// 0xfffffff007fee524: cmp w9, #2
cmp w9, #2
.globl _n51_wifi_core_code_fffffff007fee528
_n51_wifi_core_code_fffffff007fee528:
// 0xfffffff007fee528: b.lt #0xfffffff007fee4a4
b.lt _n51_wifi_core_code_fffffff007fee4a4
.globl _n51_wifi_core_code_fffffff007fee52c
_n51_wifi_core_code_fffffff007fee52c:
// 0xfffffff007fee52c: sub x9, x28, x27
sub x9, x28, x27
.globl _n51_wifi_core_code_fffffff007fee530
_n51_wifi_core_code_fffffff007fee530:
// 0xfffffff007fee530: stp x8, x9, [sp, #0x20]
stp x8, x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fee534
_n51_wifi_core_code_fffffff007fee534:
// 0xfffffff007fee534: stp x27, x1, [sp, #0x10]
stp x27, x1, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee538
_n51_wifi_core_code_fffffff007fee538:
// 0xfffffff007fee538: mov w8, #0x1a1
mov w8, #0x1a1
.globl _n51_wifi_core_code_fffffff007fee53c
_n51_wifi_core_code_fffffff007fee53c:
// 0xfffffff007fee53c: adrp x9, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee540
_n51_wifi_core_code_fffffff007fee540:
// 0xfffffff007fee540: add x9, x9, #0xe1c
adrp x9, L_n51_bus_utility_string_fffffff00723ae1c@PAGE
add x9, x9, L_n51_bus_utility_string_fffffff00723ae1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee544
_n51_wifi_core_code_fffffff007fee544:
// 0xfffffff007fee544: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee548
_n51_wifi_core_code_fffffff007fee548:
// 0xfffffff007fee548: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee54c
_n51_wifi_core_code_fffffff007fee54c:
// 0xfffffff007fee54c: add x1, x1, #0xe99
adrp x1, L_n51_bus_utility_string_fffffff00723ae99@PAGE
add x1, x1, L_n51_bus_utility_string_fffffff00723ae99@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee550
_n51_wifi_core_code_fffffff007fee550:
// 0xfffffff007fee550: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007fee554
_n51_wifi_core_code_fffffff007fee554:
// 0xfffffff007fee554: b #0xfffffff007fee4a4
b _n51_wifi_core_code_fffffff007fee4a4
.globl _n51_wifi_core_code_fffffff007fee558
_n51_wifi_core_code_fffffff007fee558:
// 0xfffffff007fee558: mov w8, #0xff
mov w8, #0xff
.globl _n51_wifi_core_code_fffffff007fee55c
_n51_wifi_core_code_fffffff007fee55c:
// 0xfffffff007fee55c: stp x27, x8, [sp, #0x10]
stp x27, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee560
_n51_wifi_core_code_fffffff007fee560:
// 0xfffffff007fee560: mov w8, #0x18c
mov w8, #0x18c
.globl _n51_wifi_core_code_fffffff007fee564
_n51_wifi_core_code_fffffff007fee564:
// 0xfffffff007fee564: adrp x9, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee568
_n51_wifi_core_code_fffffff007fee568:
// 0xfffffff007fee568: add x9, x9, #0xe1c
adrp x9, L_n51_bus_utility_string_fffffff00723ae1c@PAGE
add x9, x9, L_n51_bus_utility_string_fffffff00723ae1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee56c
_n51_wifi_core_code_fffffff007fee56c:
// 0xfffffff007fee56c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee570
_n51_wifi_core_code_fffffff007fee570:
// 0xfffffff007fee570: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee574
_n51_wifi_core_code_fffffff007fee574:
// 0xfffffff007fee574: add x2, x2, #0xe29
adrp x2, L_n51_bus_utility_string_fffffff00723ae29@PAGE
add x2, x2, L_n51_bus_utility_string_fffffff00723ae29@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee578
_n51_wifi_core_code_fffffff007fee578:
// 0xfffffff007fee578: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff007fee57c
_n51_wifi_core_code_fffffff007fee57c:
// 0xfffffff007fee57c: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007fee580
_n51_wifi_core_code_fffffff007fee580:
// 0xfffffff007fee580: b #0xfffffff007fee4a0
b _n51_wifi_core_code_fffffff007fee4a0
.globl _n51_wifi_core_code_fffffff00804e674
_n51_wifi_core_code_fffffff00804e674:
// 0xfffffff00804e674: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff00804e678
_n51_wifi_core_code_fffffff00804e678:
// 0xfffffff00804e678: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804e67c
_n51_wifi_core_code_fffffff00804e67c:
// 0xfffffff00804e67c: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804e680
_n51_wifi_core_code_fffffff00804e680:
// 0xfffffff00804e680: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804e684
_n51_wifi_core_code_fffffff00804e684:
// 0xfffffff00804e684: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00804e688
_n51_wifi_core_code_fffffff00804e688:
// 0xfffffff00804e688: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff00804e68c
_n51_wifi_core_code_fffffff00804e68c:
// 0xfffffff00804e68c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804e690
_n51_wifi_core_code_fffffff00804e690:
// 0xfffffff00804e690: ldrb w23, [x20], #1
ldrb w23, [x20], #1
.globl _n51_wifi_core_code_fffffff00804e694
_n51_wifi_core_code_fffffff00804e694:
// 0xfffffff00804e694: cbz w23, #0xfffffff00804e6f4
cbz w23, _n51_wifi_core_code_fffffff00804e6f4
.globl _n51_wifi_core_code_fffffff00804e698
_n51_wifi_core_code_fffffff00804e698:
// 0xfffffff00804e698: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff00804e69c
_n51_wifi_core_code_fffffff00804e69c:
// 0xfffffff00804e69c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804e6a0
_n51_wifi_core_code_fffffff00804e6a0:
// 0xfffffff00804e6a0: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff00804e6a4
_n51_wifi_core_code_fffffff00804e6a4:
// 0xfffffff00804e6a4: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00804e6a8
_n51_wifi_core_code_fffffff00804e6a8:
// 0xfffffff00804e6a8: sub x24, x22, #1
sub x24, x22, #1
.globl _n51_wifi_core_code_fffffff00804e6ac
_n51_wifi_core_code_fffffff00804e6ac:
// 0xfffffff00804e6ac: b #0xfffffff00804e6e8
b _n51_wifi_core_code_fffffff00804e6e8
.globl _n51_wifi_core_code_fffffff00804e6b0
_n51_wifi_core_code_fffffff00804e6b0:
// 0xfffffff00804e6b0: mov x22, x19
mov x22, x19
.globl _n51_wifi_core_code_fffffff00804e6b4
_n51_wifi_core_code_fffffff00804e6b4:
// 0xfffffff00804e6b4: ldrb w8, [x22], #1
ldrb w8, [x22], #1
.globl _n51_wifi_core_code_fffffff00804e6b8
_n51_wifi_core_code_fffffff00804e6b8:
// 0xfffffff00804e6b8: cbz w8, #0xfffffff00804e6f0
cbz w8, _n51_wifi_core_code_fffffff00804e6f0
.globl _n51_wifi_core_code_fffffff00804e6bc
_n51_wifi_core_code_fffffff00804e6bc:
// 0xfffffff00804e6bc: cmp w8, w23
cmp w8, w23
.globl _n51_wifi_core_code_fffffff00804e6c0
_n51_wifi_core_code_fffffff00804e6c0:
// 0xfffffff00804e6c0: b.ne #0xfffffff00804e6e0
b.ne _n51_wifi_core_code_fffffff00804e6e0
.globl _n51_wifi_core_code_fffffff00804e6c4
_n51_wifi_core_code_fffffff00804e6c4:
// 0xfffffff00804e6c4: cmp x21, x24
cmp x21, x24
.globl _n51_wifi_core_code_fffffff00804e6c8
_n51_wifi_core_code_fffffff00804e6c8:
// 0xfffffff00804e6c8: b.hi #0xfffffff00804e6f0
b.hi _n51_wifi_core_code_fffffff00804e6f0
.globl _n51_wifi_core_code_fffffff00804e6cc
_n51_wifi_core_code_fffffff00804e6cc:
// 0xfffffff00804e6cc: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804e6d0
_n51_wifi_core_code_fffffff00804e6d0:
// 0xfffffff00804e6d0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804e6d4
_n51_wifi_core_code_fffffff00804e6d4:
// 0xfffffff00804e6d4: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00804e6d8
_n51_wifi_core_code_fffffff00804e6d8:
// 0xfffffff00804e6d8: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff00804e6dc
_n51_wifi_core_code_fffffff00804e6dc:
// 0xfffffff00804e6dc: cbz w0, #0xfffffff00804e6f4
cbz w0, _n51_wifi_core_code_fffffff00804e6f4
.globl _n51_wifi_core_code_fffffff00804e6e0
_n51_wifi_core_code_fffffff00804e6e0:
// 0xfffffff00804e6e0: sub x24, x24, #1
sub x24, x24, #1
.globl _n51_wifi_core_code_fffffff00804e6e4
_n51_wifi_core_code_fffffff00804e6e4:
// 0xfffffff00804e6e4: mov x19, x22
mov x19, x22
.globl _n51_wifi_core_code_fffffff00804e6e8
_n51_wifi_core_code_fffffff00804e6e8:
// 0xfffffff00804e6e8: cmn x24, #1
cmn x24, #1
.globl _n51_wifi_core_code_fffffff00804e6ec
_n51_wifi_core_code_fffffff00804e6ec:
// 0xfffffff00804e6ec: b.ne #0xfffffff00804e6b0
b.ne _n51_wifi_core_code_fffffff00804e6b0
.globl _n51_wifi_core_code_fffffff00804e6f0
_n51_wifi_core_code_fffffff00804e6f0:
// 0xfffffff00804e6f0: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff00804e6f4
_n51_wifi_core_code_fffffff00804e6f4:
// 0xfffffff00804e6f4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804e6f8
_n51_wifi_core_code_fffffff00804e6f8:
// 0xfffffff00804e6f8: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804e6fc
_n51_wifi_core_code_fffffff00804e6fc:
// 0xfffffff00804e6fc: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804e700
_n51_wifi_core_code_fffffff00804e700:
// 0xfffffff00804e700: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804e704
_n51_wifi_core_code_fffffff00804e704:
// 0xfffffff00804e704: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff00804e708
_n51_wifi_core_code_fffffff00804e708:
// 0xfffffff00804e708: ret 
ret 
.section __TEXT,__cstring,cstring_literals
L_n51_bus_utility_string_fffffff0071bf77e:
.byte 65,112,112,108,101,0
L_n51_bus_utility_string_fffffff007200210:
.byte 118,101,110,100,111,114,45,105,100,0
L_n51_bus_utility_string_fffffff00723ad59:
.byte 86,61,109,0
L_n51_bus_utility_string_fffffff00723ad5d:
.byte 86,61,117,0
L_n51_bus_utility_string_fffffff00723ad61:
.byte 86,61,105,0
L_n51_bus_utility_string_fffffff00723ad65:
.byte 86,61,115,0
L_n51_bus_utility_string_fffffff00723ad69:
.byte 86,61,116,0
L_n51_bus_utility_string_fffffff00723ad6d:
.byte 86,61,97,0
L_n51_bus_utility_string_fffffff00723ad71:
.byte 86,61,121,0
L_n51_bus_utility_string_fffffff00723ad75:
.byte 37,115,64,37,100,58,32,77,97,116,99,104,105,110,103,32,109,111,100,117,108,101,73,110,102,111,32,110,111,116,32,102,111,117,110,100,10,0
L_n51_bus_utility_string_fffffff00723ad9b:
.byte 115,101,116,86,101,110,100,111,114,73,100,80,114,111,112,101,114,116,121,0
L_n51_bus_utility_string_fffffff00723adaf:
.byte 77,117,114,97,116,97,0
L_n51_bus_utility_string_fffffff00723adb6:
.byte 85,83,73,0
L_n51_bus_utility_string_fffffff00723adba:
.byte 77,105,116,115,117,109,105,0
L_n51_bus_utility_string_fffffff00723adc2:
.byte 83,101,109,99,111,0
L_n51_bus_utility_string_fffffff00723adc8:
.byte 84,68,75,0
L_n51_bus_utility_string_fffffff00723adcc:
.byte 84,97,105,121,111,0
L_n51_bus_utility_string_fffffff00723add2:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,115,101,116,32,118,101,110,100,111,114,45,105,100,32,112,114,111,112,101,114,116,121,10,0
L_n51_bus_utility_string_fffffff00723adfb:
.byte 37,115,64,37,100,58,37,108,108,117,32,45,32,78,117,108,108,32,84,117,112,108,101,32,48,120,37,48,50,88,46,10,0
L_n51_bus_utility_string_fffffff00723ae1c:
.byte 112,97,114,115,101,79,84,80,68,97,116,97,0
L_n51_bus_utility_string_fffffff00723ae29:
.byte 37,115,64,37,100,58,37,108,108,117,32,45,32,69,110,100,32,111,102,32,79,84,80,32,48,120,37,48,50,88,46,10,0
L_n51_bus_utility_string_fffffff00723ae4a:
.byte 37,115,64,37,100,58,32,37,108,108,117,45,69,114,114,111,114,33,32,78,111,32,115,112,97,99,101,32,102,111,114,32,108,105,110,107,32,111,102,32,48,120,37,48,50,88,32,40,110,101,101,100,101,100,32,37,108,108,117,44,32,114,101,109,97,105,110,105,110,103,32,37,108,108,117,41,46,10,0
L_n51_bus_utility_string_fffffff00723ae99:
.byte 37,115,64,37,100,58,32,37,108,108,117,45,69,114,114,111,114,33,32,78,111,32,115,112,97,99,101,32,102,111,114,32,98,111,100,121,32,111,102,32,48,120,37,48,50,88,32,40,110,101,101,100,101,100,32,37,108,108,117,44,32,114,101,109,97,105,110,105,110,103,32,37,108,108,117,41,46,10,0
