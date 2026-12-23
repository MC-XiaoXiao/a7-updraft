/* Apple Inc. N51 16H88 ProvisioningManager; native OSObject/IOKit virtual ABI. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff008048098
_n51_wifi_core_code_fffffff008048098:
// 0xfffffff008048098: b #0xfffffff007bdc7a4
b __ZN8OSObjectD2Ev
.globl _n51_wifi_core_code_fffffff00804809c
_n51_wifi_core_code_fffffff00804809c:
// 0xfffffff00804809c: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff0080480a0
_n51_wifi_core_code_fffffff0080480a0:
// 0xfffffff0080480a0: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff0080480a4
_n51_wifi_core_code_fffffff0080480a4:
// 0xfffffff0080480a4: bl #0xfffffff007bdc7a4
bl __ZN8OSObjectD2Ev
.globl _n51_wifi_core_code_fffffff0080480a8
_n51_wifi_core_code_fffffff0080480a8:
// 0xfffffff0080480a8: mov w1, #0x270
mov w1, #0x270
.globl _n51_wifi_core_code_fffffff0080480ac
_n51_wifi_core_code_fffffff0080480ac:
// 0xfffffff0080480ac: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff0080480b0
_n51_wifi_core_code_fffffff0080480b0:
// 0xfffffff0080480b0: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_core_code_fffffff0080480b4
_n51_wifi_core_code_fffffff0080480b4:
// 0xfffffff0080480b4: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff0080480b8
_n51_wifi_core_code_fffffff0080480b8:
// 0xfffffff0080480b8: add x0, x0, #0xa70
adrp x0, _n51_wifi_core_data_fffffff0088e4a70@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4a70@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080480bc
_n51_wifi_core_code_fffffff0080480bc:
// 0xfffffff0080480bc: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080480c0
_n51_wifi_core_code_fffffff0080480c0:
// 0xfffffff0080480c0: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080480c4
_n51_wifi_core_code_fffffff0080480c4:
// 0xfffffff0080480c4: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080480c8
_n51_wifi_core_code_fffffff0080480c8:
// 0xfffffff0080480c8: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080480cc
_n51_wifi_core_code_fffffff0080480cc:
// 0xfffffff0080480cc: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080480d0
_n51_wifi_core_code_fffffff0080480d0:
// 0xfffffff0080480d0: ldr x0, [x0, #0x10]
ldr x0, [x0, #0x10]
.globl _n51_wifi_core_code_fffffff0080480d4
_n51_wifi_core_code_fffffff0080480d4:
// 0xfffffff0080480d4: cbz x0, #0xfffffff0080480e4
cbz x0, _n51_wifi_core_code_fffffff0080480e4
.globl _n51_wifi_core_code_fffffff0080480d8
_n51_wifi_core_code_fffffff0080480d8:
// 0xfffffff0080480d8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080480dc
_n51_wifi_core_code_fffffff0080480dc:
// 0xfffffff0080480dc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080480e0
_n51_wifi_core_code_fffffff0080480e0:
// 0xfffffff0080480e0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080480e4
_n51_wifi_core_code_fffffff0080480e4:
// 0xfffffff0080480e4: str xzr, [x19, #0x10]
str xzr, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff0080480e8
_n51_wifi_core_code_fffffff0080480e8:
// 0xfffffff0080480e8: ldr x0, [x19, #0x28]
ldr x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff0080480ec
_n51_wifi_core_code_fffffff0080480ec:
// 0xfffffff0080480ec: cbz x0, #0xfffffff0080480fc
cbz x0, _n51_wifi_core_code_fffffff0080480fc
.globl _n51_wifi_core_code_fffffff0080480f0
_n51_wifi_core_code_fffffff0080480f0:
// 0xfffffff0080480f0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080480f4
_n51_wifi_core_code_fffffff0080480f4:
// 0xfffffff0080480f4: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080480f8
_n51_wifi_core_code_fffffff0080480f8:
// 0xfffffff0080480f8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080480fc
_n51_wifi_core_code_fffffff0080480fc:
// 0xfffffff0080480fc: str xzr, [x19, #0x28]
str xzr, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff008048100
_n51_wifi_core_code_fffffff008048100:
// 0xfffffff008048100: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008048104
_n51_wifi_core_code_fffffff008048104:
// 0xfffffff008048104: cbz x0, #0xfffffff008048114
cbz x0, _n51_wifi_core_code_fffffff008048114
.globl _n51_wifi_core_code_fffffff008048108
_n51_wifi_core_code_fffffff008048108:
// 0xfffffff008048108: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804810c
_n51_wifi_core_code_fffffff00804810c:
// 0xfffffff00804810c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008048110
_n51_wifi_core_code_fffffff008048110:
// 0xfffffff008048110: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048114
_n51_wifi_core_code_fffffff008048114:
// 0xfffffff008048114: str xzr, [x19, #0x18]
str xzr, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008048118
_n51_wifi_core_code_fffffff008048118:
// 0xfffffff008048118: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804811c
_n51_wifi_core_code_fffffff00804811c:
// 0xfffffff00804811c: cbz x0, #0xfffffff008048140
cbz x0, _n51_wifi_core_code_fffffff008048140
.globl _n51_wifi_core_code_fffffff008048120
_n51_wifi_core_code_fffffff008048120:
// 0xfffffff008048120: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048124
_n51_wifi_core_code_fffffff008048124:
// 0xfffffff008048124: ldr x8, [x8, #0x78]
ldr x8, [x8, #128]
.globl _n51_wifi_core_code_fffffff008048128
_n51_wifi_core_code_fffffff008048128:
// 0xfffffff008048128: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804812c
_n51_wifi_core_code_fffffff00804812c:
// 0xfffffff00804812c: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008048130
_n51_wifi_core_code_fffffff008048130:
// 0xfffffff008048130: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048134
_n51_wifi_core_code_fffffff008048134:
// 0xfffffff008048134: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff008048138
_n51_wifi_core_code_fffffff008048138:
// 0xfffffff008048138: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804813c
_n51_wifi_core_code_fffffff00804813c:
// 0xfffffff00804813c: str xzr, [x19, #0x20]
str xzr, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008048140
_n51_wifi_core_code_fffffff008048140:
// 0xfffffff008048140: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008048144
_n51_wifi_core_code_fffffff008048144:
// 0xfffffff008048144: nop 
nop 
.globl _n51_wifi_core_code_fffffff008048148
_n51_wifi_core_code_fffffff008048148:
// 0xfffffff008048148: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804814c
_n51_wifi_core_code_fffffff00804814c:
// 0xfffffff00804814c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008048150
_n51_wifi_core_code_fffffff008048150:
// 0xfffffff008048150: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008048154
_n51_wifi_core_code_fffffff008048154:
// 0xfffffff008048154: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008048158
_n51_wifi_core_code_fffffff008048158:
// 0xfffffff008048158: br x1
br x1
.globl _n51_wifi_core_code_fffffff00804815c
_n51_wifi_core_code_fffffff00804815c:
// 0xfffffff00804815c: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff008048160
_n51_wifi_core_code_fffffff008048160:
// 0xfffffff008048160: stp x22, x21, [sp, #0x30]
stp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008048164
_n51_wifi_core_code_fffffff008048164:
// 0xfffffff008048164: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008048168
_n51_wifi_core_code_fffffff008048168:
// 0xfffffff008048168: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804816c
_n51_wifi_core_code_fffffff00804816c:
// 0xfffffff00804816c: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff008048170
_n51_wifi_core_code_fffffff008048170:
// 0xfffffff008048170: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff008048174
_n51_wifi_core_code_fffffff008048174:
// 0xfffffff008048174: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008048178
_n51_wifi_core_code_fffffff008048178:
// 0xfffffff008048178: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00804817c
_n51_wifi_core_code_fffffff00804817c:
// 0xfffffff00804817c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008048180
_n51_wifi_core_code_fffffff008048180:
// 0xfffffff008048180: nop 
nop 
.globl _n51_wifi_core_code_fffffff008048184
_n51_wifi_core_code_fffffff008048184:
// 0xfffffff008048184: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008048188
_n51_wifi_core_code_fffffff008048188:
// 0xfffffff008048188: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804818c
_n51_wifi_core_code_fffffff00804818c:
// 0xfffffff00804818c: cbz w0, #0xfffffff0080482d0
cbz w0, _n51_wifi_core_code_fffffff0080482d0
.globl _n51_wifi_core_code_fffffff008048190
_n51_wifi_core_code_fffffff008048190:
// 0xfffffff008048190: str x21, [x20, #0x28]
str x21, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008048194
_n51_wifi_core_code_fffffff008048194:
// 0xfffffff008048194: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008048198
_n51_wifi_core_code_fffffff008048198:
// 0xfffffff008048198: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804819c
_n51_wifi_core_code_fffffff00804819c:
// 0xfffffff00804819c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080481a0
_n51_wifi_core_code_fffffff0080481a0:
// 0xfffffff0080481a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080481a4
_n51_wifi_core_code_fffffff0080481a4:
// 0xfffffff0080481a4: ldr x0, [x19, #0xa8]
ldr x0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff0080481a8
_n51_wifi_core_code_fffffff0080481a8:
// 0xfffffff0080481a8: str x0, [x20, #0x18]
str x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff0080481ac
_n51_wifi_core_code_fffffff0080481ac:
// 0xfffffff0080481ac: cbz x0, #0xfffffff0080482ac
cbz x0, _n51_wifi_core_code_fffffff0080482ac
.globl _n51_wifi_core_code_fffffff0080481b0
_n51_wifi_core_code_fffffff0080481b0:
// 0xfffffff0080481b0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080481b4
_n51_wifi_core_code_fffffff0080481b4:
// 0xfffffff0080481b4: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff0080481b8
_n51_wifi_core_code_fffffff0080481b8:
// 0xfffffff0080481b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080481bc
_n51_wifi_core_code_fffffff0080481bc:
// 0xfffffff0080481bc: stur wzr, [x29, #-0x24]
stur wzr, [x29, #-0x24]
.globl _n51_wifi_core_code_fffffff0080481c0
_n51_wifi_core_code_fffffff0080481c0:
// 0xfffffff0080481c0: adrp x0, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080481c4
_n51_wifi_core_code_fffffff0080481c4:
// 0xfffffff0080481c4: add x0, x0, #0x5a6
adrp x0, L_n51_provision_string_fffffff0072535a6@PAGE
add x0, x0, L_n51_provision_string_fffffff0072535a6@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080481c8
_n51_wifi_core_code_fffffff0080481c8:
// 0xfffffff0080481c8: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff0080481cc
_n51_wifi_core_code_fffffff0080481cc:
// 0xfffffff0080481cc: sub x1, x29, #0x24
sub x1, x29, #0x24
.globl _n51_wifi_core_code_fffffff0080481d0
_n51_wifi_core_code_fffffff0080481d0:
// 0xfffffff0080481d0: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff0080481d4
_n51_wifi_core_code_fffffff0080481d4:
// 0xfffffff0080481d4: cbz w0, #0xfffffff008048208
cbz w0, _n51_wifi_core_code_fffffff008048208
.globl _n51_wifi_core_code_fffffff0080481d8
_n51_wifi_core_code_fffffff0080481d8:
// 0xfffffff0080481d8: ldur w8, [x29, #-0x24]
ldur w8, [x29, #-0x24]
.globl _n51_wifi_core_code_fffffff0080481dc
_n51_wifi_core_code_fffffff0080481dc:
// 0xfffffff0080481dc: cbz w8, #0xfffffff008048208
cbz w8, _n51_wifi_core_code_fffffff008048208
.globl _n51_wifi_core_code_fffffff0080481e0
_n51_wifi_core_code_fffffff0080481e0:
// 0xfffffff0080481e0: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff0080481e4
_n51_wifi_core_code_fffffff0080481e4:
// 0xfffffff0080481e4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080481e8
_n51_wifi_core_code_fffffff0080481e8:
// 0xfffffff0080481e8: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080481ec
_n51_wifi_core_code_fffffff0080481ec:
// 0xfffffff0080481ec: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff0080481f0
_n51_wifi_core_code_fffffff0080481f0:
// 0xfffffff0080481f0: b.lt #0xfffffff0080481fc
b.lt _n51_wifi_core_code_fffffff0080481fc
.globl _n51_wifi_core_code_fffffff0080481f4
_n51_wifi_core_code_fffffff0080481f4:
// 0xfffffff0080481f4: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff0080481f8
_n51_wifi_core_code_fffffff0080481f8:
// 0xfffffff0080481f8: tbnz w8, #7, #0xfffffff00804833c
tbnz w8, #7, _n51_wifi_core_code_fffffff00804833c
.globl _n51_wifi_core_code_fffffff0080481fc
_n51_wifi_core_code_fffffff0080481fc:
// 0xfffffff0080481fc: ldr w8, [x20, #0x26c]
ldr w8, [x20, #0x26c]
.globl _n51_wifi_core_code_fffffff008048200
_n51_wifi_core_code_fffffff008048200:
// 0xfffffff008048200: orr w8, w8, #1
orr w8, w8, #1
.globl _n51_wifi_core_code_fffffff008048204
_n51_wifi_core_code_fffffff008048204:
// 0xfffffff008048204: str w8, [x20, #0x26c]
str w8, [x20, #0x26c]
.globl _n51_wifi_core_code_fffffff008048208
_n51_wifi_core_code_fffffff008048208:
// 0xfffffff008048208: str wzr, [sp, #0x28]
str wzr, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff00804820c
_n51_wifi_core_code_fffffff00804820c:
// 0xfffffff00804820c: adrp x0, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048210
_n51_wifi_core_code_fffffff008048210:
// 0xfffffff008048210: add x0, x0, #0x5f4
adrp x0, L_n51_provision_string_fffffff0072535f4@PAGE
add x0, x0, L_n51_provision_string_fffffff0072535f4@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048214
_n51_wifi_core_code_fffffff008048214:
// 0xfffffff008048214: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff008048218
_n51_wifi_core_code_fffffff008048218:
// 0xfffffff008048218: add x1, sp, #0x28
add x1, sp, #0x28
.globl _n51_wifi_core_code_fffffff00804821c
_n51_wifi_core_code_fffffff00804821c:
// 0xfffffff00804821c: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff008048220
_n51_wifi_core_code_fffffff008048220:
// 0xfffffff008048220: cbz w0, #0xfffffff00804824c
cbz w0, _n51_wifi_core_code_fffffff00804824c
.globl _n51_wifi_core_code_fffffff008048224
_n51_wifi_core_code_fffffff008048224:
// 0xfffffff008048224: ldr w8, [sp, #0x28]
ldr w8, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008048228
_n51_wifi_core_code_fffffff008048228:
// 0xfffffff008048228: cbz w8, #0xfffffff00804824c
cbz w8, _n51_wifi_core_code_fffffff00804824c
.globl _n51_wifi_core_code_fffffff00804822c
_n51_wifi_core_code_fffffff00804822c:
// 0xfffffff00804822c: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048230
_n51_wifi_core_code_fffffff008048230:
// 0xfffffff008048230: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048234
_n51_wifi_core_code_fffffff008048234:
// 0xfffffff008048234: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048238
_n51_wifi_core_code_fffffff008048238:
// 0xfffffff008048238: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804823c
_n51_wifi_core_code_fffffff00804823c:
// 0xfffffff00804823c: b.ge #0xfffffff0080482e4
b.ge _n51_wifi_core_code_fffffff0080482e4
.globl _n51_wifi_core_code_fffffff008048240
_n51_wifi_core_code_fffffff008048240:
// 0xfffffff008048240: ldr w8, [x20, #0x26c]
ldr w8, [x20, #0x26c]
.globl _n51_wifi_core_code_fffffff008048244
_n51_wifi_core_code_fffffff008048244:
// 0xfffffff008048244: orr w8, w8, #2
orr w8, w8, #2
.globl _n51_wifi_core_code_fffffff008048248
_n51_wifi_core_code_fffffff008048248:
// 0xfffffff008048248: str w8, [x20, #0x26c]
str w8, [x20, #0x26c]
.globl _n51_wifi_core_code_fffffff00804824c
_n51_wifi_core_code_fffffff00804824c:
// 0xfffffff00804824c: str wzr, [sp, #0x24]
str wzr, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff008048250
_n51_wifi_core_code_fffffff008048250:
// 0xfffffff008048250: adrp x0, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048254
_n51_wifi_core_code_fffffff008048254:
// 0xfffffff008048254: add x0, x0, #0x633
adrp x0, L_n51_provision_string_fffffff007253633@PAGE
add x0, x0, L_n51_provision_string_fffffff007253633@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048258
_n51_wifi_core_code_fffffff008048258:
// 0xfffffff008048258: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff00804825c
_n51_wifi_core_code_fffffff00804825c:
// 0xfffffff00804825c: add x1, sp, #0x24
add x1, sp, #0x24
.globl _n51_wifi_core_code_fffffff008048260
_n51_wifi_core_code_fffffff008048260:
// 0xfffffff008048260: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff008048264
_n51_wifi_core_code_fffffff008048264:
// 0xfffffff008048264: cbz w0, #0xfffffff008048290
cbz w0, _n51_wifi_core_code_fffffff008048290
.globl _n51_wifi_core_code_fffffff008048268
_n51_wifi_core_code_fffffff008048268:
// 0xfffffff008048268: ldr w8, [sp, #0x24]
ldr w8, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff00804826c
_n51_wifi_core_code_fffffff00804826c:
// 0xfffffff00804826c: cbz w8, #0xfffffff008048290
cbz w8, _n51_wifi_core_code_fffffff008048290
.globl _n51_wifi_core_code_fffffff008048270
_n51_wifi_core_code_fffffff008048270:
// 0xfffffff008048270: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048274
_n51_wifi_core_code_fffffff008048274:
// 0xfffffff008048274: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048278
_n51_wifi_core_code_fffffff008048278:
// 0xfffffff008048278: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804827c
_n51_wifi_core_code_fffffff00804827c:
// 0xfffffff00804827c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008048280
_n51_wifi_core_code_fffffff008048280:
// 0xfffffff008048280: b.ge #0xfffffff008048310
b.ge _n51_wifi_core_code_fffffff008048310
.globl _n51_wifi_core_code_fffffff008048284
_n51_wifi_core_code_fffffff008048284:
// 0xfffffff008048284: ldr w8, [x20, #0x26c]
ldr w8, [x20, #0x26c]
.globl _n51_wifi_core_code_fffffff008048288
_n51_wifi_core_code_fffffff008048288:
// 0xfffffff008048288: orr w8, w8, #0x80
orr w8, w8, #0x80
.globl _n51_wifi_core_code_fffffff00804828c
_n51_wifi_core_code_fffffff00804828c:
// 0xfffffff00804828c: str w8, [x20, #0x26c]
str w8, [x20, #0x26c]
.globl _n51_wifi_core_code_fffffff008048290
_n51_wifi_core_code_fffffff008048290:
// 0xfffffff008048290: str x19, [x20, #0x10]
str x19, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff008048294
_n51_wifi_core_code_fffffff008048294:
// 0xfffffff008048294: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008048298
_n51_wifi_core_code_fffffff008048298:
// 0xfffffff008048298: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804829c
_n51_wifi_core_code_fffffff00804829c:
// 0xfffffff00804829c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080482a0
_n51_wifi_core_code_fffffff0080482a0:
// 0xfffffff0080482a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080482a4
_n51_wifi_core_code_fffffff0080482a4:
// 0xfffffff0080482a4: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff0080482a8
_n51_wifi_core_code_fffffff0080482a8:
// 0xfffffff0080482a8: b #0xfffffff0080482d0
b _n51_wifi_core_code_fffffff0080482d0
.globl _n51_wifi_core_code_fffffff0080482ac
_n51_wifi_core_code_fffffff0080482ac:
// 0xfffffff0080482ac: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff0080482b0
_n51_wifi_core_code_fffffff0080482b0:
// 0xfffffff0080482b0: add x8, x8, #0x888
adrp x8, L_n51_provision_string_fffffff0071af888@PAGE
add x8, x8, L_n51_provision_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080482b4
_n51_wifi_core_code_fffffff0080482b4:
// 0xfffffff0080482b4: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080482b8
_n51_wifi_core_code_fffffff0080482b8:
// 0xfffffff0080482b8: add x9, x9, #0x586
adrp x9, L_n51_provision_string_fffffff007253586@PAGE
add x9, x9, L_n51_provision_string_fffffff007253586@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080482bc
_n51_wifi_core_code_fffffff0080482bc:
// 0xfffffff0080482bc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080482c0
_n51_wifi_core_code_fffffff0080482c0:
// 0xfffffff0080482c0: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080482c4
_n51_wifi_core_code_fffffff0080482c4:
// 0xfffffff0080482c4: add x0, x0, #0xa50
adrp x0, L_n51_provision_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_provision_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080482c8
_n51_wifi_core_code_fffffff0080482c8:
// 0xfffffff0080482c8: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff0080482cc
_n51_wifi_core_code_fffffff0080482cc:
// 0xfffffff0080482cc: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080482d0
_n51_wifi_core_code_fffffff0080482d0:
// 0xfffffff0080482d0: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080482d4
_n51_wifi_core_code_fffffff0080482d4:
// 0xfffffff0080482d4: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080482d8
_n51_wifi_core_code_fffffff0080482d8:
// 0xfffffff0080482d8: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080482dc
_n51_wifi_core_code_fffffff0080482dc:
// 0xfffffff0080482dc: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff0080482e0
_n51_wifi_core_code_fffffff0080482e0:
// 0xfffffff0080482e0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080482e4
_n51_wifi_core_code_fffffff0080482e4:
// 0xfffffff0080482e4: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff0080482e8
_n51_wifi_core_code_fffffff0080482e8:
// 0xfffffff0080482e8: add x8, x8, #0x888
adrp x8, L_n51_provision_string_fffffff0071af888@PAGE
add x8, x8, L_n51_provision_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080482ec
_n51_wifi_core_code_fffffff0080482ec:
// 0xfffffff0080482ec: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080482f0
_n51_wifi_core_code_fffffff0080482f0:
// 0xfffffff0080482f0: add x9, x9, #0x586
adrp x9, L_n51_provision_string_fffffff007253586@PAGE
add x9, x9, L_n51_provision_string_fffffff007253586@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080482f4
_n51_wifi_core_code_fffffff0080482f4:
// 0xfffffff0080482f4: stp x9, x8, [sp, #0x10]
stp x9, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080482f8
_n51_wifi_core_code_fffffff0080482f8:
// 0xfffffff0080482f8: mov w9, #0xdb
mov w9, #0xdb
.globl _n51_wifi_core_code_fffffff0080482fc
_n51_wifi_core_code_fffffff0080482fc:
// 0xfffffff0080482fc: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff008048300
_n51_wifi_core_code_fffffff008048300:
// 0xfffffff008048300: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048304
_n51_wifi_core_code_fffffff008048304:
// 0xfffffff008048304: add x1, x1, #0x607
adrp x1, L_n51_provision_string_fffffff007253607@PAGE
add x1, x1, L_n51_provision_string_fffffff007253607@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048308
_n51_wifi_core_code_fffffff008048308:
// 0xfffffff008048308: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804830c
_n51_wifi_core_code_fffffff00804830c:
// 0xfffffff00804830c: b #0xfffffff008048240
b _n51_wifi_core_code_fffffff008048240
.globl _n51_wifi_core_code_fffffff008048310
_n51_wifi_core_code_fffffff008048310:
// 0xfffffff008048310: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff008048314
_n51_wifi_core_code_fffffff008048314:
// 0xfffffff008048314: add x8, x8, #0x888
adrp x8, L_n51_provision_string_fffffff0071af888@PAGE
add x8, x8, L_n51_provision_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048318
_n51_wifi_core_code_fffffff008048318:
// 0xfffffff008048318: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804831c
_n51_wifi_core_code_fffffff00804831c:
// 0xfffffff00804831c: add x9, x9, #0x586
adrp x9, L_n51_provision_string_fffffff007253586@PAGE
add x9, x9, L_n51_provision_string_fffffff007253586@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048320
_n51_wifi_core_code_fffffff008048320:
// 0xfffffff008048320: stp x9, x8, [sp, #0x10]
stp x9, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008048324
_n51_wifi_core_code_fffffff008048324:
// 0xfffffff008048324: mov w9, #0xe1
mov w9, #0xe1
.globl _n51_wifi_core_code_fffffff008048328
_n51_wifi_core_code_fffffff008048328:
// 0xfffffff008048328: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804832c
_n51_wifi_core_code_fffffff00804832c:
// 0xfffffff00804832c: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048330
_n51_wifi_core_code_fffffff008048330:
// 0xfffffff008048330: add x1, x1, #0x64e
adrp x1, L_n51_provision_string_fffffff00725364e@PAGE
add x1, x1, L_n51_provision_string_fffffff00725364e@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048334
_n51_wifi_core_code_fffffff008048334:
// 0xfffffff008048334: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008048338
_n51_wifi_core_code_fffffff008048338:
// 0xfffffff008048338: b #0xfffffff008048284
b _n51_wifi_core_code_fffffff008048284
.globl _n51_wifi_core_code_fffffff00804833c
_n51_wifi_core_code_fffffff00804833c:
// 0xfffffff00804833c: mov w8, #0xd5
mov w8, #0xd5
.globl _n51_wifi_core_code_fffffff008048340
_n51_wifi_core_code_fffffff008048340:
// 0xfffffff008048340: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff008048344
_n51_wifi_core_code_fffffff008048344:
// 0xfffffff008048344: add x9, x9, #0x888
adrp x9, L_n51_provision_string_fffffff0071af888@PAGE
add x9, x9, L_n51_provision_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048348
_n51_wifi_core_code_fffffff008048348:
// 0xfffffff008048348: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804834c
_n51_wifi_core_code_fffffff00804834c:
// 0xfffffff00804834c: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048350
_n51_wifi_core_code_fffffff008048350:
// 0xfffffff008048350: add x2, x2, #0x5be
adrp x2, L_n51_provision_string_fffffff0072535be@PAGE
add x2, x2, L_n51_provision_string_fffffff0072535be@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048354
_n51_wifi_core_code_fffffff008048354:
// 0xfffffff008048354: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff008048358
_n51_wifi_core_code_fffffff008048358:
// 0xfffffff008048358: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804835c
_n51_wifi_core_code_fffffff00804835c:
// 0xfffffff00804835c: b #0xfffffff0080481fc
b _n51_wifi_core_code_fffffff0080481fc
.globl _n51_wifi_core_code_fffffff008048360
_n51_wifi_core_code_fffffff008048360:
// 0xfffffff008048360: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008048364
_n51_wifi_core_code_fffffff008048364:
// 0xfffffff008048364: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008048368
_n51_wifi_core_code_fffffff008048368:
// 0xfffffff008048368: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00804836c
_n51_wifi_core_code_fffffff00804836c:
// 0xfffffff00804836c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008048370
_n51_wifi_core_code_fffffff008048370:
// 0xfffffff008048370: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008048374
_n51_wifi_core_code_fffffff008048374:
// 0xfffffff008048374: mov w0, #0x270
mov w0, #0x270
.globl _n51_wifi_core_code_fffffff008048378
_n51_wifi_core_code_fffffff008048378:
// 0xfffffff008048378: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff00804837c
_n51_wifi_core_code_fffffff00804837c:
// 0xfffffff00804837c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008048380
_n51_wifi_core_code_fffffff008048380:
// 0xfffffff008048380: adrp x20, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008048384
_n51_wifi_core_code_fffffff008048384:
// 0xfffffff008048384: add x20, x20, #0xa70
adrp x20, _n51_wifi_core_data_fffffff0088e4a70@PAGE
add x20, x20, _n51_wifi_core_data_fffffff0088e4a70@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048388
_n51_wifi_core_code_fffffff008048388:
// 0xfffffff008048388: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804838c
_n51_wifi_core_code_fffffff00804838c:
// 0xfffffff00804838c: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008048390
_n51_wifi_core_code_fffffff008048390:
// 0xfffffff008048390: adrp x8, #0xfffffff007486000
nop
.globl _n51_wifi_core_code_fffffff008048394
_n51_wifi_core_code_fffffff008048394:
// 0xfffffff008048394: add x8, x8, #0xce8
adrp x8, N51_WLAN_PROVISION_VTABLE@PAGE
add x8, x8, N51_WLAN_PROVISION_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048398
_n51_wifi_core_code_fffffff008048398:
// 0xfffffff008048398: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00804839c
_n51_wifi_core_code_fffffff00804839c:
// 0xfffffff00804839c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff0080483a0
_n51_wifi_core_code_fffffff0080483a0:
// 0xfffffff0080483a0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080483a4
_n51_wifi_core_code_fffffff0080483a4:
// 0xfffffff0080483a4: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff0080483a8
_n51_wifi_core_code_fffffff0080483a8:
// 0xfffffff0080483a8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080483ac
_n51_wifi_core_code_fffffff0080483ac:
// 0xfffffff0080483ac: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080483b0
_n51_wifi_core_code_fffffff0080483b0:
// 0xfffffff0080483b0: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080483b4
_n51_wifi_core_code_fffffff0080483b4:
// 0xfffffff0080483b4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080483b8
_n51_wifi_core_code_fffffff0080483b8:
// 0xfffffff0080483b8: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff0080483bc
_n51_wifi_core_code_fffffff0080483bc:
// 0xfffffff0080483bc: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff0080483c0
_n51_wifi_core_code_fffffff0080483c0:
// 0xfffffff0080483c0: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080483c4
_n51_wifi_core_code_fffffff0080483c4:
// 0xfffffff0080483c4: add x0, x0, #0x9ee
adrp x0, L_n51_provision_string_fffffff00725f9ee@PAGE
add x0, x0, L_n51_provision_string_fffffff00725f9ee@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080483c8
_n51_wifi_core_code_fffffff0080483c8:
// 0xfffffff0080483c8: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff0080483cc
_n51_wifi_core_code_fffffff0080483cc:
// 0xfffffff0080483cc: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080483d0
_n51_wifi_core_code_fffffff0080483d0:
// 0xfffffff0080483d0: str x0, [x8, #0x198]
adrp x8, _n51_wifi_core_data_fffffff00893c198@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c198@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff0080483d4
_n51_wifi_core_code_fffffff0080483d4:
// 0xfffffff0080483d4: adrp x0, #0xfffffff007203000
nop
.globl _n51_wifi_core_code_fffffff0080483d8
_n51_wifi_core_code_fffffff0080483d8:
// 0xfffffff0080483d8: add x0, x0, #0xb0a
adrp x0, L_n51_provision_string_fffffff007203b0a@PAGE
add x0, x0, L_n51_provision_string_fffffff007203b0a@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080483dc
_n51_wifi_core_code_fffffff0080483dc:
// 0xfffffff0080483dc: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff0080483e0
_n51_wifi_core_code_fffffff0080483e0:
// 0xfffffff0080483e0: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080483e4
_n51_wifi_core_code_fffffff0080483e4:
// 0xfffffff0080483e4: str x0, [x8, #0x1a0]
adrp x8, _n51_wifi_core_data_fffffff00893c1a0@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c1a0@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff0080483e8
_n51_wifi_core_code_fffffff0080483e8:
// 0xfffffff0080483e8: adrp x0, #0xfffffff007201000
nop
.globl _n51_wifi_core_code_fffffff0080483ec
_n51_wifi_core_code_fffffff0080483ec:
// 0xfffffff0080483ec: add x0, x0, #0xbb
adrp x0, L_n51_provision_string_fffffff0072010bb@PAGE
add x0, x0, L_n51_provision_string_fffffff0072010bb@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080483f0
_n51_wifi_core_code_fffffff0080483f0:
// 0xfffffff0080483f0: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff0080483f4
_n51_wifi_core_code_fffffff0080483f4:
// 0xfffffff0080483f4: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080483f8
_n51_wifi_core_code_fffffff0080483f8:
// 0xfffffff0080483f8: str x0, [x8, #0x1a8]
adrp x8, _n51_wifi_core_data_fffffff00893c1a8@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c1a8@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff0080483fc
_n51_wifi_core_code_fffffff0080483fc:
// 0xfffffff0080483fc: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008048400
_n51_wifi_core_code_fffffff008048400:
// 0xfffffff008048400: add x0, x0, #0xa70
adrp x0, _n51_wifi_core_data_fffffff0088e4a70@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4a70@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048404
_n51_wifi_core_code_fffffff008048404:
// 0xfffffff008048404: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048408
_n51_wifi_core_code_fffffff008048408:
// 0xfffffff008048408: add x1, x1, #0x586
adrp x1, L_n51_provision_string_fffffff007253586@PAGE
add x1, x1, L_n51_provision_string_fffffff007253586@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804840c
_n51_wifi_core_code_fffffff00804840c:
// 0xfffffff00804840c: adrp x2, #0xfffffff0088dc000
nop
.globl _n51_wifi_core_code_fffffff008048410
_n51_wifi_core_code_fffffff008048410:
// 0xfffffff008048410: add x2, x2, #0x670
adrp x2, __ZN8OSObject10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN8OSObject10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008048414
_n51_wifi_core_code_fffffff008048414:
// 0xfffffff008048414: mov w3, #0x270
mov w3, #0x270
.globl _n51_wifi_core_code_fffffff008048418
_n51_wifi_core_code_fffffff008048418:
// 0xfffffff008048418: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff00804841c
_n51_wifi_core_code_fffffff00804841c:
// 0xfffffff00804841c: adrp x8, #0xfffffff007486000
nop
.globl _n51_wifi_core_code_fffffff008048420
_n51_wifi_core_code_fffffff008048420:
// 0xfffffff008048420: add x8, x8, #0xd78
adrp x8, N51_WLAN_PROVISION_META_VTABLE@PAGE
add x8, x8, N51_WLAN_PROVISION_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048424
_n51_wifi_core_code_fffffff008048424:
// 0xfffffff008048424: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008048428
_n51_wifi_core_code_fffffff008048428:
// 0xfffffff008048428: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff00804842c
_n51_wifi_core_code_fffffff00804842c:
// 0xfffffff00804842c: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008048430
_n51_wifi_core_code_fffffff008048430:
// 0xfffffff008048430: ret 
ret 
.globl _n51_wifi_core_code_fffffff008048434
_n51_wifi_core_code_fffffff008048434:
// 0xfffffff008048434: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008048438
_n51_wifi_core_code_fffffff008048438:
// 0xfffffff008048438: add x0, x0, #0xa70
adrp x0, _n51_wifi_core_data_fffffff0088e4a70@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4a70@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804843c
_n51_wifi_core_code_fffffff00804843c:
// 0xfffffff00804843c: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008048440
_n51_wifi_core_code_fffffff008048440:
// 0xfffffff008048440: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008048444
_n51_wifi_core_code_fffffff008048444:
// 0xfffffff008048444: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008048448
_n51_wifi_core_code_fffffff008048448:
// 0xfffffff008048448: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804844c
_n51_wifi_core_code_fffffff00804844c:
// 0xfffffff00804844c: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008048450
_n51_wifi_core_code_fffffff008048450:
// 0xfffffff008048450: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008048454
_n51_wifi_core_code_fffffff008048454:
// 0xfffffff008048454: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008048458
_n51_wifi_core_code_fffffff008048458:
// 0xfffffff008048458: mov w0, #0x270
mov w0, #0x270
.globl _n51_wifi_core_code_fffffff00804845c
_n51_wifi_core_code_fffffff00804845c:
// 0xfffffff00804845c: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008048460
_n51_wifi_core_code_fffffff008048460:
// 0xfffffff008048460: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008048464
_n51_wifi_core_code_fffffff008048464:
// 0xfffffff008048464: adrp x22, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008048468
_n51_wifi_core_code_fffffff008048468:
// 0xfffffff008048468: add x22, x22, #0xa70
adrp x22, _n51_wifi_core_data_fffffff0088e4a70@PAGE
add x22, x22, _n51_wifi_core_data_fffffff0088e4a70@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804846c
_n51_wifi_core_code_fffffff00804846c:
// 0xfffffff00804846c: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008048470
_n51_wifi_core_code_fffffff008048470:
// 0xfffffff008048470: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008048474
_n51_wifi_core_code_fffffff008048474:
// 0xfffffff008048474: adrp x8, #0xfffffff007486000
nop
.globl _n51_wifi_core_code_fffffff008048478
_n51_wifi_core_code_fffffff008048478:
// 0xfffffff008048478: add x8, x8, #0xce8
adrp x8, N51_WLAN_PROVISION_VTABLE@PAGE
add x8, x8, N51_WLAN_PROVISION_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804847c
_n51_wifi_core_code_fffffff00804847c:
// 0xfffffff00804847c: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008048480
_n51_wifi_core_code_fffffff008048480:
// 0xfffffff008048480: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008048484
_n51_wifi_core_code_fffffff008048484:
// 0xfffffff008048484: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048488
_n51_wifi_core_code_fffffff008048488:
// 0xfffffff008048488: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff00804848c
_n51_wifi_core_code_fffffff00804848c:
// 0xfffffff00804848c: cbz x19, #0xfffffff0080484c0
cbz x19, _n51_wifi_core_code_fffffff0080484c0
.globl _n51_wifi_core_code_fffffff008048490
_n51_wifi_core_code_fffffff008048490:
// 0xfffffff008048490: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008048494
_n51_wifi_core_code_fffffff008048494:
// 0xfffffff008048494: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff008048498
_n51_wifi_core_code_fffffff008048498:
// 0xfffffff008048498: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804849c
_n51_wifi_core_code_fffffff00804849c:
// 0xfffffff00804849c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080484a0
_n51_wifi_core_code_fffffff0080484a0:
// 0xfffffff0080484a0: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff0080484a4
_n51_wifi_core_code_fffffff0080484a4:
// 0xfffffff0080484a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080484a8
_n51_wifi_core_code_fffffff0080484a8:
// 0xfffffff0080484a8: tbnz w0, #0, #0xfffffff0080484c0
tbnz w0, #0, _n51_wifi_core_code_fffffff0080484c0
.globl _n51_wifi_core_code_fffffff0080484ac
_n51_wifi_core_code_fffffff0080484ac:
// 0xfffffff0080484ac: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080484b0
_n51_wifi_core_code_fffffff0080484b0:
// 0xfffffff0080484b0: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080484b4
_n51_wifi_core_code_fffffff0080484b4:
// 0xfffffff0080484b4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080484b8
_n51_wifi_core_code_fffffff0080484b8:
// 0xfffffff0080484b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080484bc
_n51_wifi_core_code_fffffff0080484bc:
// 0xfffffff0080484bc: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff0080484c0
_n51_wifi_core_code_fffffff0080484c0:
// 0xfffffff0080484c0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080484c4
_n51_wifi_core_code_fffffff0080484c4:
// 0xfffffff0080484c4: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080484c8
_n51_wifi_core_code_fffffff0080484c8:
// 0xfffffff0080484c8: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080484cc
_n51_wifi_core_code_fffffff0080484cc:
// 0xfffffff0080484cc: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff0080484d0
_n51_wifi_core_code_fffffff0080484d0:
// 0xfffffff0080484d0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080484d4
_n51_wifi_core_code_fffffff0080484d4:
// 0xfffffff0080484d4: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff0080484d8
_n51_wifi_core_code_fffffff0080484d8:
// 0xfffffff0080484d8: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080484dc
_n51_wifi_core_code_fffffff0080484dc:
// 0xfffffff0080484dc: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080484e0
_n51_wifi_core_code_fffffff0080484e0:
// 0xfffffff0080484e0: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080484e4
_n51_wifi_core_code_fffffff0080484e4:
// 0xfffffff0080484e4: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080484e8
_n51_wifi_core_code_fffffff0080484e8:
// 0xfffffff0080484e8: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080484ec
_n51_wifi_core_code_fffffff0080484ec:
// 0xfffffff0080484ec: bl #0xfffffff0080485ac
bl _n51_wifi_core_code_fffffff0080485ac
.globl _n51_wifi_core_code_fffffff0080484f0
_n51_wifi_core_code_fffffff0080484f0:
// 0xfffffff0080484f0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080484f4
_n51_wifi_core_code_fffffff0080484f4:
// 0xfffffff0080484f4: cbnz w0, #0xfffffff008048574
cbnz w0, _n51_wifi_core_code_fffffff008048574
.globl _n51_wifi_core_code_fffffff0080484f8
_n51_wifi_core_code_fffffff0080484f8:
// 0xfffffff0080484f8: adrp x0, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080484fc
_n51_wifi_core_code_fffffff0080484fc:
// 0xfffffff0080484fc: add x0, x0, #0x6aa
adrp x0, L_n51_provision_string_fffffff0072536aa@PAGE
add x0, x0, L_n51_provision_string_fffffff0072536aa@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048500
_n51_wifi_core_code_fffffff008048500:
// 0xfffffff008048500: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff008048504
_n51_wifi_core_code_fffffff008048504:
// 0xfffffff008048504: bl #0xfffffff007c482f4
bl __ZN9IOService12nameMatchingEPKcP12OSDictionary
.globl _n51_wifi_core_code_fffffff008048508
_n51_wifi_core_code_fffffff008048508:
// 0xfffffff008048508: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00804850c
_n51_wifi_core_code_fffffff00804850c:
// 0xfffffff00804850c: adrp x8, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff008048510
_n51_wifi_core_code_fffffff008048510:
// 0xfffffff008048510: nop 
nop 
.globl _n51_wifi_core_code_fffffff008048514
_n51_wifi_core_code_fffffff008048514:
// 0xfffffff008048514: ldr x22, [x8, #0x300]
adrp x8, _gIOFirstPublishNotification@GOTPAGE
ldr x8, [x8, _gIOFirstPublishNotification@GOTPAGEOFF]
ldr x22, [x8]
.globl _n51_wifi_core_code_fffffff008048518
_n51_wifi_core_code_fffffff008048518:
// 0xfffffff008048518: adr x1, #0xfffffff0080486e8
adrp x1, _n51_wifi_core_code_fffffff0080486e8@PAGE
add x1, x1, _n51_wifi_core_code_fffffff0080486e8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804851c
_n51_wifi_core_code_fffffff00804851c:
// 0xfffffff00804851c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008048520
_n51_wifi_core_code_fffffff008048520:
// 0xfffffff008048520: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008048524
_n51_wifi_core_code_fffffff008048524:
// 0xfffffff008048524: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff008048528
_n51_wifi_core_code_fffffff008048528:
// 0xfffffff008048528: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00804852c
_n51_wifi_core_code_fffffff00804852c:
// 0xfffffff00804852c: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff008048530
_n51_wifi_core_code_fffffff008048530:
// 0xfffffff008048530: mov w5, #0
mov w5, #0
.globl _n51_wifi_core_code_fffffff008048534
_n51_wifi_core_code_fffffff008048534:
// 0xfffffff008048534: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048538
_n51_wifi_core_code_fffffff008048538:
// 0xfffffff008048538: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804853c
_n51_wifi_core_code_fffffff00804853c:
// 0xfffffff00804853c: mov x3, x21
mov x3, x21
.globl _n51_wifi_core_code_fffffff008048540
_n51_wifi_core_code_fffffff008048540:
// 0xfffffff008048540: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff008048544
_n51_wifi_core_code_fffffff008048544:
// 0xfffffff008048544: bl #0xfffffff007c47ddc
bl __ZN9IOService23addMatchingNotificationEPK8OSSymbolP12OSDictionaryPFbPvS5_PS_P10IONotifierES5_S5_i
.globl _n51_wifi_core_code_fffffff008048548
_n51_wifi_core_code_fffffff008048548:
// 0xfffffff008048548: str x0, [x21, #0x20]
str x0, [x21, #0x20]
.globl _n51_wifi_core_code_fffffff00804854c
_n51_wifi_core_code_fffffff00804854c:
// 0xfffffff00804854c: cbnz x0, #0xfffffff008048564
cbnz x0, _n51_wifi_core_code_fffffff008048564
.globl _n51_wifi_core_code_fffffff008048550
_n51_wifi_core_code_fffffff008048550:
// 0xfffffff008048550: ldr x0, [x21, #0x18]
ldr x0, [x21, #0x18]
.globl _n51_wifi_core_code_fffffff008048554
_n51_wifi_core_code_fffffff008048554:
// 0xfffffff008048554: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048558
_n51_wifi_core_code_fffffff008048558:
// 0xfffffff008048558: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804855c
_n51_wifi_core_code_fffffff00804855c:
// 0xfffffff00804855c: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff008048560
_n51_wifi_core_code_fffffff008048560:
// 0xfffffff008048560: b.ge #0xfffffff00804858c
b.ge _n51_wifi_core_code_fffffff00804858c
.globl _n51_wifi_core_code_fffffff008048564
_n51_wifi_core_code_fffffff008048564:
// 0xfffffff008048564: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008048568
_n51_wifi_core_code_fffffff008048568:
// 0xfffffff008048568: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804856c
_n51_wifi_core_code_fffffff00804856c:
// 0xfffffff00804856c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008048570
_n51_wifi_core_code_fffffff008048570:
// 0xfffffff008048570: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048574
_n51_wifi_core_code_fffffff008048574:
// 0xfffffff008048574: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008048578
_n51_wifi_core_code_fffffff008048578:
// 0xfffffff008048578: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804857c
_n51_wifi_core_code_fffffff00804857c:
// 0xfffffff00804857c: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008048580
_n51_wifi_core_code_fffffff008048580:
// 0xfffffff008048580: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008048584
_n51_wifi_core_code_fffffff008048584:
// 0xfffffff008048584: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008048588
_n51_wifi_core_code_fffffff008048588:
// 0xfffffff008048588: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804858c
_n51_wifi_core_code_fffffff00804858c:
// 0xfffffff00804858c: mov w8, #0x10e
mov w8, #0x10e
.globl _n51_wifi_core_code_fffffff008048590
_n51_wifi_core_code_fffffff008048590:
// 0xfffffff008048590: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048594
_n51_wifi_core_code_fffffff008048594:
// 0xfffffff008048594: add x9, x9, #0x6d9
adrp x9, L_n51_provision_string_fffffff0072536d9@PAGE
add x9, x9, L_n51_provision_string_fffffff0072536d9@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048598
_n51_wifi_core_code_fffffff008048598:
// 0xfffffff008048598: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804859c
_n51_wifi_core_code_fffffff00804859c:
// 0xfffffff00804859c: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080485a0
_n51_wifi_core_code_fffffff0080485a0:
// 0xfffffff0080485a0: add x1, x1, #0x6b4
adrp x1, L_n51_provision_string_fffffff0072536b4@PAGE
add x1, x1, L_n51_provision_string_fffffff0072536b4@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080485a4
_n51_wifi_core_code_fffffff0080485a4:
// 0xfffffff0080485a4: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff0080485a8
_n51_wifi_core_code_fffffff0080485a8:
// 0xfffffff0080485a8: b #0xfffffff008048564
b _n51_wifi_core_code_fffffff008048564
.globl _n51_wifi_core_code_fffffff0080485ac
_n51_wifi_core_code_fffffff0080485ac:
// 0xfffffff0080485ac: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080485b0
_n51_wifi_core_code_fffffff0080485b0:
// 0xfffffff0080485b0: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080485b4
_n51_wifi_core_code_fffffff0080485b4:
// 0xfffffff0080485b4: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080485b8
_n51_wifi_core_code_fffffff0080485b8:
// 0xfffffff0080485b8: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080485bc
_n51_wifi_core_code_fffffff0080485bc:
// 0xfffffff0080485bc: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff0080485c0
_n51_wifi_core_code_fffffff0080485c0:
// 0xfffffff0080485c0: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff0080485c4
_n51_wifi_core_code_fffffff0080485c4:
// 0xfffffff0080485c4: ldr x19, [x0, #0x10]
ldr x19, [x0, #0x10]
.globl _n51_wifi_core_code_fffffff0080485c8
_n51_wifi_core_code_fffffff0080485c8:
// 0xfffffff0080485c8: adr x1, #0xfffffff008048930
adrp x1, _n51_wifi_core_code_fffffff008048930@PAGE
add x1, x1, _n51_wifi_core_code_fffffff008048930@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080485cc
_n51_wifi_core_code_fffffff0080485cc:
// 0xfffffff0080485cc: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080485d0
_n51_wifi_core_code_fffffff0080485d0:
// 0xfffffff0080485d0: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff0080485d4
_n51_wifi_core_code_fffffff0080485d4:
// 0xfffffff0080485d4: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff0080485d8
_n51_wifi_core_code_fffffff0080485d8:
// 0xfffffff0080485d8: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff0080485dc
_n51_wifi_core_code_fffffff0080485dc:
// 0xfffffff0080485dc: add x21, x20, #0x30
add x21, x20, #0x30
.globl _n51_wifi_core_code_fffffff0080485e0
_n51_wifi_core_code_fffffff0080485e0:
// 0xfffffff0080485e0: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080485e4
_n51_wifi_core_code_fffffff0080485e4:
// 0xfffffff0080485e4: ldr x8, [x8, #0x598]
ldr x8, [x8, #1440]
.globl _n51_wifi_core_code_fffffff0080485e8
_n51_wifi_core_code_fffffff0080485e8:
// 0xfffffff0080485e8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080485ec
_n51_wifi_core_code_fffffff0080485ec:
// 0xfffffff0080485ec: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff0080485f0
_n51_wifi_core_code_fffffff0080485f0:
// 0xfffffff0080485f0: mov x3, x21
mov x3, x21
.globl _n51_wifi_core_code_fffffff0080485f4
_n51_wifi_core_code_fffffff0080485f4:
// 0xfffffff0080485f4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080485f8
_n51_wifi_core_code_fffffff0080485f8:
// 0xfffffff0080485f8: cbz w0, #0xfffffff008048648
cbz w0, _n51_wifi_core_code_fffffff008048648
.globl _n51_wifi_core_code_fffffff0080485fc
_n51_wifi_core_code_fffffff0080485fc:
// 0xfffffff0080485fc: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008048600
_n51_wifi_core_code_fffffff008048600:
// 0xfffffff008048600: ldr x21, [x20, #0x18]
ldr x21, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048604
_n51_wifi_core_code_fffffff008048604:
// 0xfffffff008048604: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008048608
_n51_wifi_core_code_fffffff008048608:
// 0xfffffff008048608: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804860c
_n51_wifi_core_code_fffffff00804860c:
// 0xfffffff00804860c: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff008048610
_n51_wifi_core_code_fffffff008048610:
// 0xfffffff008048610: b.lt #0xfffffff0080486d0
b.lt _n51_wifi_core_code_fffffff0080486d0
.globl _n51_wifi_core_code_fffffff008048614
_n51_wifi_core_code_fffffff008048614:
// 0xfffffff008048614: ldr x0, [x20, #0x10]
ldr x0, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff008048618
_n51_wifi_core_code_fffffff008048618:
// 0xfffffff008048618: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804861c
_n51_wifi_core_code_fffffff00804861c:
// 0xfffffff00804861c: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff008048620
_n51_wifi_core_code_fffffff008048620:
// 0xfffffff008048620: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008048624
_n51_wifi_core_code_fffffff008048624:
// 0xfffffff008048624: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048628
_n51_wifi_core_code_fffffff008048628:
// 0xfffffff008048628: mov w8, #0x122
mov w8, #0x122
.globl _n51_wifi_core_code_fffffff00804862c
_n51_wifi_core_code_fffffff00804862c:
// 0xfffffff00804862c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048630
_n51_wifi_core_code_fffffff008048630:
// 0xfffffff008048630: add x9, x9, #0x79f
adrp x9, L_n51_provision_string_fffffff00725379f@PAGE
add x9, x9, L_n51_provision_string_fffffff00725379f@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048634
_n51_wifi_core_code_fffffff008048634:
// 0xfffffff008048634: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008048638
_n51_wifi_core_code_fffffff008048638:
// 0xfffffff008048638: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804863c
_n51_wifi_core_code_fffffff00804863c:
// 0xfffffff00804863c: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048640
_n51_wifi_core_code_fffffff008048640:
// 0xfffffff008048640: add x1, x1, #0x76c
adrp x1, L_n51_provision_string_fffffff00725376c@PAGE
add x1, x1, L_n51_provision_string_fffffff00725376c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048644
_n51_wifi_core_code_fffffff008048644:
// 0xfffffff008048644: b #0xfffffff0080486b8
b _n51_wifi_core_code_fffffff0080486b8
.globl _n51_wifi_core_code_fffffff008048648
_n51_wifi_core_code_fffffff008048648:
// 0xfffffff008048648: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804864c
_n51_wifi_core_code_fffffff00804864c:
// 0xfffffff00804864c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008048650
_n51_wifi_core_code_fffffff008048650:
// 0xfffffff008048650: bl #0xfffffff008048a78
bl _n51_wifi_core_code_fffffff008048a78
.globl _n51_wifi_core_code_fffffff008048654
_n51_wifi_core_code_fffffff008048654:
// 0xfffffff008048654: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008048658
_n51_wifi_core_code_fffffff008048658:
// 0xfffffff008048658: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff00804865c
_n51_wifi_core_code_fffffff00804865c:
// 0xfffffff00804865c: bl #0xfffffff00804a3d8
bl _n51_wifi_core_code_fffffff00804a3d8
.globl _n51_wifi_core_code_fffffff008048660
_n51_wifi_core_code_fffffff008048660:
// 0xfffffff008048660: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008048664
_n51_wifi_core_code_fffffff008048664:
// 0xfffffff008048664: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008048668
_n51_wifi_core_code_fffffff008048668:
// 0xfffffff008048668: bl #0xfffffff00804a5e4
bl _n51_wifi_core_code_fffffff00804a5e4
.globl _n51_wifi_core_code_fffffff00804866c
_n51_wifi_core_code_fffffff00804866c:
// 0xfffffff00804866c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008048670
_n51_wifi_core_code_fffffff008048670:
// 0xfffffff008048670: cbz w0, #0xfffffff0080486c4
cbz w0, _n51_wifi_core_code_fffffff0080486c4
.globl _n51_wifi_core_code_fffffff008048674
_n51_wifi_core_code_fffffff008048674:
// 0xfffffff008048674: ldr x21, [x20, #0x18]
ldr x21, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048678
_n51_wifi_core_code_fffffff008048678:
// 0xfffffff008048678: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff00804867c
_n51_wifi_core_code_fffffff00804867c:
// 0xfffffff00804867c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048680
_n51_wifi_core_code_fffffff008048680:
// 0xfffffff008048680: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff008048684
_n51_wifi_core_code_fffffff008048684:
// 0xfffffff008048684: b.lt #0xfffffff0080486d0
b.lt _n51_wifi_core_code_fffffff0080486d0
.globl _n51_wifi_core_code_fffffff008048688
_n51_wifi_core_code_fffffff008048688:
// 0xfffffff008048688: ldr x0, [x20, #0x10]
ldr x0, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff00804868c
_n51_wifi_core_code_fffffff00804868c:
// 0xfffffff00804868c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048690
_n51_wifi_core_code_fffffff008048690:
// 0xfffffff008048690: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff008048694
_n51_wifi_core_code_fffffff008048694:
// 0xfffffff008048694: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008048698
_n51_wifi_core_code_fffffff008048698:
// 0xfffffff008048698: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804869c
_n51_wifi_core_code_fffffff00804869c:
// 0xfffffff00804869c: mov w8, #0x134
mov w8, #0x134
.globl _n51_wifi_core_code_fffffff0080486a0
_n51_wifi_core_code_fffffff0080486a0:
// 0xfffffff0080486a0: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080486a4
_n51_wifi_core_code_fffffff0080486a4:
// 0xfffffff0080486a4: add x9, x9, #0x79f
adrp x9, L_n51_provision_string_fffffff00725379f@PAGE
add x9, x9, L_n51_provision_string_fffffff00725379f@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080486a8
_n51_wifi_core_code_fffffff0080486a8:
// 0xfffffff0080486a8: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff0080486ac
_n51_wifi_core_code_fffffff0080486ac:
// 0xfffffff0080486ac: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080486b0
_n51_wifi_core_code_fffffff0080486b0:
// 0xfffffff0080486b0: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080486b4
_n51_wifi_core_code_fffffff0080486b4:
// 0xfffffff0080486b4: add x1, x1, #0x7b6
adrp x1, L_n51_provision_string_fffffff0072537b6@PAGE
add x1, x1, L_n51_provision_string_fffffff0072537b6@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080486b8
_n51_wifi_core_code_fffffff0080486b8:
// 0xfffffff0080486b8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080486bc
_n51_wifi_core_code_fffffff0080486bc:
// 0xfffffff0080486bc: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff0080486c0
_n51_wifi_core_code_fffffff0080486c0:
// 0xfffffff0080486c0: b #0xfffffff0080486d0
b _n51_wifi_core_code_fffffff0080486d0
.globl _n51_wifi_core_code_fffffff0080486c4
_n51_wifi_core_code_fffffff0080486c4:
// 0xfffffff0080486c4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080486c8
_n51_wifi_core_code_fffffff0080486c8:
// 0xfffffff0080486c8: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080486cc
_n51_wifi_core_code_fffffff0080486cc:
// 0xfffffff0080486cc: bl #0xfffffff00804a69c
bl _n51_wifi_core_code_fffffff00804a69c
.globl _n51_wifi_core_code_fffffff0080486d0
_n51_wifi_core_code_fffffff0080486d0:
// 0xfffffff0080486d0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080486d4
_n51_wifi_core_code_fffffff0080486d4:
// 0xfffffff0080486d4: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080486d8
_n51_wifi_core_code_fffffff0080486d8:
// 0xfffffff0080486d8: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080486dc
_n51_wifi_core_code_fffffff0080486dc:
// 0xfffffff0080486dc: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080486e0
_n51_wifi_core_code_fffffff0080486e0:
// 0xfffffff0080486e0: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080486e4
_n51_wifi_core_code_fffffff0080486e4:
// 0xfffffff0080486e4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080486e8
_n51_wifi_core_code_fffffff0080486e8:
// 0xfffffff0080486e8: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff0080486ec
_n51_wifi_core_code_fffffff0080486ec:
// 0xfffffff0080486ec: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080486f0
_n51_wifi_core_code_fffffff0080486f0:
// 0xfffffff0080486f0: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080486f4
_n51_wifi_core_code_fffffff0080486f4:
// 0xfffffff0080486f4: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080486f8
_n51_wifi_core_code_fffffff0080486f8:
// 0xfffffff0080486f8: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080486fc
_n51_wifi_core_code_fffffff0080486fc:
// 0xfffffff0080486fc: mov x19, x3
mov x19, x3
.globl _n51_wifi_core_code_fffffff008048700
_n51_wifi_core_code_fffffff008048700:
// 0xfffffff008048700: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff008048704
_n51_wifi_core_code_fffffff008048704:
// 0xfffffff008048704: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008048708
_n51_wifi_core_code_fffffff008048708:
// 0xfffffff008048708: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff00804870c
_n51_wifi_core_code_fffffff00804870c:
// 0xfffffff00804870c: ldr x0, [x0, #0x10]
ldr x0, [x0, #0x10]
.globl _n51_wifi_core_code_fffffff008048710
_n51_wifi_core_code_fffffff008048710:
// 0xfffffff008048710: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048714
_n51_wifi_core_code_fffffff008048714:
// 0xfffffff008048714: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff008048718
_n51_wifi_core_code_fffffff008048718:
// 0xfffffff008048718: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804871c
_n51_wifi_core_code_fffffff00804871c:
// 0xfffffff00804871c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008048720
_n51_wifi_core_code_fffffff008048720:
// 0xfffffff008048720: adr x1, #0xfffffff008048778
adrp x1, _n51_wifi_core_code_fffffff008048778@PAGE
add x1, x1, _n51_wifi_core_code_fffffff008048778@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048724
_n51_wifi_core_code_fffffff008048724:
// 0xfffffff008048724: nop 
nop 
.globl _n51_wifi_core_code_fffffff008048728
_n51_wifi_core_code_fffffff008048728:
// 0xfffffff008048728: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804872c
_n51_wifi_core_code_fffffff00804872c:
// 0xfffffff00804872c: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff008048730
_n51_wifi_core_code_fffffff008048730:
// 0xfffffff008048730: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff008048734
_n51_wifi_core_code_fffffff008048734:
// 0xfffffff008048734: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008048738
_n51_wifi_core_code_fffffff008048738:
// 0xfffffff008048738: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff00804873c
_n51_wifi_core_code_fffffff00804873c:
// 0xfffffff00804873c: ldr x8, [x8, #0xf8]
ldr x8, [x8, #256]
.globl _n51_wifi_core_code_fffffff008048740
_n51_wifi_core_code_fffffff008048740:
// 0xfffffff008048740: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008048744
_n51_wifi_core_code_fffffff008048744:
// 0xfffffff008048744: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008048748
_n51_wifi_core_code_fffffff008048748:
// 0xfffffff008048748: mov x3, x21
mov x3, x21
.globl _n51_wifi_core_code_fffffff00804874c
_n51_wifi_core_code_fffffff00804874c:
// 0xfffffff00804874c: mov x4, x20
mov x4, x20
.globl _n51_wifi_core_code_fffffff008048750
_n51_wifi_core_code_fffffff008048750:
// 0xfffffff008048750: mov x5, x19
mov x5, x19
.globl _n51_wifi_core_code_fffffff008048754
_n51_wifi_core_code_fffffff008048754:
// 0xfffffff008048754: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008048758
_n51_wifi_core_code_fffffff008048758:
// 0xfffffff008048758: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804875c
_n51_wifi_core_code_fffffff00804875c:
// 0xfffffff00804875c: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff008048760
_n51_wifi_core_code_fffffff008048760:
// 0xfffffff008048760: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff008048764
_n51_wifi_core_code_fffffff008048764:
// 0xfffffff008048764: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008048768
_n51_wifi_core_code_fffffff008048768:
// 0xfffffff008048768: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804876c
_n51_wifi_core_code_fffffff00804876c:
// 0xfffffff00804876c: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008048770
_n51_wifi_core_code_fffffff008048770:
// 0xfffffff008048770: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff008048774
_n51_wifi_core_code_fffffff008048774:
// 0xfffffff008048774: ret 
ret 
.globl _n51_wifi_core_code_fffffff008048778
_n51_wifi_core_code_fffffff008048778:
// 0xfffffff008048778: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff00804877c
_n51_wifi_core_code_fffffff00804877c:
// 0xfffffff00804877c: stp x24, x23, [sp, #0x40]
stp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008048780
_n51_wifi_core_code_fffffff008048780:
// 0xfffffff008048780: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008048784
_n51_wifi_core_code_fffffff008048784:
// 0xfffffff008048784: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008048788
_n51_wifi_core_code_fffffff008048788:
// 0xfffffff008048788: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804878c
_n51_wifi_core_code_fffffff00804878c:
// 0xfffffff00804878c: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff008048790
_n51_wifi_core_code_fffffff008048790:
// 0xfffffff008048790: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff008048794
_n51_wifi_core_code_fffffff008048794:
// 0xfffffff008048794: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008048798
_n51_wifi_core_code_fffffff008048798:
// 0xfffffff008048798: adrp x23, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff00804879c
_n51_wifi_core_code_fffffff00804879c:
// 0xfffffff00804879c: ldr x1, [x23, #0x1a8]
adrp x23, _n51_wifi_core_data_fffffff00893c1a8@PAGE
add x23, x23, _n51_wifi_core_data_fffffff00893c1a8@PAGEOFF
ldr x1, [x23]
.globl _n51_wifi_core_code_fffffff0080487a0
_n51_wifi_core_code_fffffff0080487a0:
// 0xfffffff0080487a0: ldr x8, [x2]
ldr x8, [x2]
.globl _n51_wifi_core_code_fffffff0080487a4
_n51_wifi_core_code_fffffff0080487a4:
// 0xfffffff0080487a4: ldr x8, [x8, #0x100]
ldr x8, [x8, #264]
.globl _n51_wifi_core_code_fffffff0080487a8
_n51_wifi_core_code_fffffff0080487a8:
// 0xfffffff0080487a8: mov x0, x2
mov x0, x2
.globl _n51_wifi_core_code_fffffff0080487ac
_n51_wifi_core_code_fffffff0080487ac:
// 0xfffffff0080487ac: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080487b0
_n51_wifi_core_code_fffffff0080487b0:
// 0xfffffff0080487b0: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff0080487b4
_n51_wifi_core_code_fffffff0080487b4:
// 0xfffffff0080487b4: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080487b8
_n51_wifi_core_code_fffffff0080487b8:
// 0xfffffff0080487b8: ldr x1, [x8, #0x928]
adrp x1, __ZN6OSData10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN6OSData10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080487bc
_n51_wifi_core_code_fffffff0080487bc:
// 0xfffffff0080487bc: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff0080487c0
_n51_wifi_core_code_fffffff0080487c0:
// 0xfffffff0080487c0: cbz x0, #0xfffffff008048860
cbz x0, _n51_wifi_core_code_fffffff008048860
.globl _n51_wifi_core_code_fffffff0080487c4
_n51_wifi_core_code_fffffff0080487c4:
// 0xfffffff0080487c4: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080487c8
_n51_wifi_core_code_fffffff0080487c8:
// 0xfffffff0080487c8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080487cc
_n51_wifi_core_code_fffffff0080487cc:
// 0xfffffff0080487cc: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff0080487d0
_n51_wifi_core_code_fffffff0080487d0:
// 0xfffffff0080487d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080487d4
_n51_wifi_core_code_fffffff0080487d4:
// 0xfffffff0080487d4: cbz x0, #0xfffffff008048860
cbz x0, _n51_wifi_core_code_fffffff008048860
.globl _n51_wifi_core_code_fffffff0080487d8
_n51_wifi_core_code_fffffff0080487d8:
// 0xfffffff0080487d8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff0080487dc
_n51_wifi_core_code_fffffff0080487dc:
// 0xfffffff0080487dc: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff0080487e0
_n51_wifi_core_code_fffffff0080487e0:
// 0xfffffff0080487e0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080487e4
_n51_wifi_core_code_fffffff0080487e4:
// 0xfffffff0080487e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080487e8
_n51_wifi_core_code_fffffff0080487e8:
// 0xfffffff0080487e8: cmp w0, #6
cmp w0, #6
.globl _n51_wifi_core_code_fffffff0080487ec
_n51_wifi_core_code_fffffff0080487ec:
// 0xfffffff0080487ec: b.ne #0xfffffff008048860
b.ne _n51_wifi_core_code_fffffff008048860
.globl _n51_wifi_core_code_fffffff0080487f0
_n51_wifi_core_code_fffffff0080487f0:
// 0xfffffff0080487f0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff0080487f4
_n51_wifi_core_code_fffffff0080487f4:
// 0xfffffff0080487f4: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff0080487f8
_n51_wifi_core_code_fffffff0080487f8:
// 0xfffffff0080487f8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080487fc
_n51_wifi_core_code_fffffff0080487fc:
// 0xfffffff0080487fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048800
_n51_wifi_core_code_fffffff008048800:
// 0xfffffff008048800: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048804
_n51_wifi_core_code_fffffff008048804:
// 0xfffffff008048804: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008048808
_n51_wifi_core_code_fffffff008048808:
// 0xfffffff008048808: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804880c
_n51_wifi_core_code_fffffff00804880c:
// 0xfffffff00804880c: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff008048810
_n51_wifi_core_code_fffffff008048810:
// 0xfffffff008048810: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008048814
_n51_wifi_core_code_fffffff008048814:
// 0xfffffff008048814: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008048818
_n51_wifi_core_code_fffffff008048818:
// 0xfffffff008048818: cbz w0, #0xfffffff008048860
cbz w0, _n51_wifi_core_code_fffffff008048860
.globl _n51_wifi_core_code_fffffff00804881c
_n51_wifi_core_code_fffffff00804881c:
// 0xfffffff00804881c: ldrb w8, [x22]
ldrb w8, [x22]
.globl _n51_wifi_core_code_fffffff008048820
_n51_wifi_core_code_fffffff008048820:
// 0xfffffff008048820: tbnz w8, #0, #0xfffffff008048860
tbnz w8, #0, _n51_wifi_core_code_fffffff008048860
.globl _n51_wifi_core_code_fffffff008048824
_n51_wifi_core_code_fffffff008048824:
// 0xfffffff008048824: add x19, x19, #0x3a
add x19, x19, #0x3a
.globl _n51_wifi_core_code_fffffff008048828
_n51_wifi_core_code_fffffff008048828:
// 0xfffffff008048828: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804882c
_n51_wifi_core_code_fffffff00804882c:
// 0xfffffff00804882c: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff008048830
_n51_wifi_core_code_fffffff008048830:
// 0xfffffff008048830: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008048834
_n51_wifi_core_code_fffffff008048834:
// 0xfffffff008048834: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048838
_n51_wifi_core_code_fffffff008048838:
// 0xfffffff008048838: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00804883c
_n51_wifi_core_code_fffffff00804883c:
// 0xfffffff00804883c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008048840
_n51_wifi_core_code_fffffff008048840:
// 0xfffffff008048840: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008048844
_n51_wifi_core_code_fffffff008048844:
// 0xfffffff008048844: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008048848
_n51_wifi_core_code_fffffff008048848:
// 0xfffffff008048848: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804884c
_n51_wifi_core_code_fffffff00804884c:
// 0xfffffff00804884c: mov w2, w0
mov w2, w0
.globl _n51_wifi_core_code_fffffff008048850
_n51_wifi_core_code_fffffff008048850:
// 0xfffffff008048850: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008048854
_n51_wifi_core_code_fffffff008048854:
// 0xfffffff008048854: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008048858
_n51_wifi_core_code_fffffff008048858:
// 0xfffffff008048858: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff00804885c
_n51_wifi_core_code_fffffff00804885c:
// 0xfffffff00804885c: b #0xfffffff0080488f4
b _n51_wifi_core_code_fffffff0080488f4
.globl _n51_wifi_core_code_fffffff008048860
_n51_wifi_core_code_fffffff008048860:
// 0xfffffff008048860: ldr x0, [x23, #0x1a8]
adrp x23, _n51_wifi_core_data_fffffff00893c1a8@PAGE
add x23, x23, _n51_wifi_core_data_fffffff00893c1a8@PAGEOFF
ldr x0, [x23]
.globl _n51_wifi_core_code_fffffff008048864
_n51_wifi_core_code_fffffff008048864:
// 0xfffffff008048864: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048868
_n51_wifi_core_code_fffffff008048868:
// 0xfffffff008048868: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff00804886c
_n51_wifi_core_code_fffffff00804886c:
// 0xfffffff00804886c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048870
_n51_wifi_core_code_fffffff008048870:
// 0xfffffff008048870: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008048874
_n51_wifi_core_code_fffffff008048874:
// 0xfffffff008048874: add x2, x19, #0x3a
add x2, x19, #0x3a
.globl _n51_wifi_core_code_fffffff008048878
_n51_wifi_core_code_fffffff008048878:
// 0xfffffff008048878: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff00804887c
_n51_wifi_core_code_fffffff00804887c:
// 0xfffffff00804887c: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff008048880
_n51_wifi_core_code_fffffff008048880:
// 0xfffffff008048880: mov w3, #6
mov w3, #6
.globl _n51_wifi_core_code_fffffff008048884
_n51_wifi_core_code_fffffff008048884:
// 0xfffffff008048884: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008048888
_n51_wifi_core_code_fffffff008048888:
// 0xfffffff008048888: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804888c
_n51_wifi_core_code_fffffff00804888c:
// 0xfffffff00804888c: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008048890
_n51_wifi_core_code_fffffff008048890:
// 0xfffffff008048890: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008048894
_n51_wifi_core_code_fffffff008048894:
// 0xfffffff008048894: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048898
_n51_wifi_core_code_fffffff008048898:
// 0xfffffff008048898: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804889c
_n51_wifi_core_code_fffffff00804889c:
// 0xfffffff00804889c: cbz w8, #0xfffffff0080488ec
cbz w8, _n51_wifi_core_code_fffffff0080488ec
.globl _n51_wifi_core_code_fffffff0080488a0
_n51_wifi_core_code_fffffff0080488a0:
// 0xfffffff0080488a0: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff0080488a4
_n51_wifi_core_code_fffffff0080488a4:
// 0xfffffff0080488a4: b.lt #0xfffffff0080488f4
b.lt _n51_wifi_core_code_fffffff0080488f4
.globl _n51_wifi_core_code_fffffff0080488a8
_n51_wifi_core_code_fffffff0080488a8:
// 0xfffffff0080488a8: ldrb w8, [x19, #0x3a]
ldrb w8, [x19, #0x3a]
.globl _n51_wifi_core_code_fffffff0080488ac
_n51_wifi_core_code_fffffff0080488ac:
// 0xfffffff0080488ac: ldrb w9, [x19, #0x3b]
ldrb w9, [x19, #0x3b]
.globl _n51_wifi_core_code_fffffff0080488b0
_n51_wifi_core_code_fffffff0080488b0:
// 0xfffffff0080488b0: ldrb w10, [x19, #0x3c]
ldrb w10, [x19, #0x3c]
.globl _n51_wifi_core_code_fffffff0080488b4
_n51_wifi_core_code_fffffff0080488b4:
// 0xfffffff0080488b4: ldrb w11, [x19, #0x3d]
ldrb w11, [x19, #0x3d]
.globl _n51_wifi_core_code_fffffff0080488b8
_n51_wifi_core_code_fffffff0080488b8:
// 0xfffffff0080488b8: ldrb w12, [x19, #0x3e]
ldrb w12, [x19, #0x3e]
.globl _n51_wifi_core_code_fffffff0080488bc
_n51_wifi_core_code_fffffff0080488bc:
// 0xfffffff0080488bc: ldrb w13, [x19, #0x3f]
ldrb w13, [x19, #0x3f]
.globl _n51_wifi_core_code_fffffff0080488c0
_n51_wifi_core_code_fffffff0080488c0:
// 0xfffffff0080488c0: stp x12, x13, [sp, #0x30]
stp x12, x13, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080488c4
_n51_wifi_core_code_fffffff0080488c4:
// 0xfffffff0080488c4: stp x10, x11, [sp, #0x20]
stp x10, x11, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080488c8
_n51_wifi_core_code_fffffff0080488c8:
// 0xfffffff0080488c8: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080488cc
_n51_wifi_core_code_fffffff0080488cc:
// 0xfffffff0080488cc: mov w8, #0x9b6
mov w8, #0x9b6
.globl _n51_wifi_core_code_fffffff0080488d0
_n51_wifi_core_code_fffffff0080488d0:
// 0xfffffff0080488d0: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080488d4
_n51_wifi_core_code_fffffff0080488d4:
// 0xfffffff0080488d4: add x9, x9, #0x720
adrp x9, L_n51_provision_string_fffffff007253720@PAGE
add x9, x9, L_n51_provision_string_fffffff007253720@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080488d8
_n51_wifi_core_code_fffffff0080488d8:
// 0xfffffff0080488d8: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080488dc
_n51_wifi_core_code_fffffff0080488dc:
// 0xfffffff0080488dc: add x1, x1, #0x6e1
adrp x1, L_n51_provision_string_fffffff0072536e1@PAGE
add x1, x1, L_n51_provision_string_fffffff0072536e1@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080488e0
_n51_wifi_core_code_fffffff0080488e0:
// 0xfffffff0080488e0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080488e4
_n51_wifi_core_code_fffffff0080488e4:
// 0xfffffff0080488e4: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff0080488e8
_n51_wifi_core_code_fffffff0080488e8:
// 0xfffffff0080488e8: b #0xfffffff0080488f4
b _n51_wifi_core_code_fffffff0080488f4
.globl _n51_wifi_core_code_fffffff0080488ec
_n51_wifi_core_code_fffffff0080488ec:
// 0xfffffff0080488ec: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff0080488f0
_n51_wifi_core_code_fffffff0080488f0:
// 0xfffffff0080488f0: b.ge #0xfffffff008048910
b.ge _n51_wifi_core_code_fffffff008048910
.globl _n51_wifi_core_code_fffffff0080488f4
_n51_wifi_core_code_fffffff0080488f4:
// 0xfffffff0080488f4: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080488f8
_n51_wifi_core_code_fffffff0080488f8:
// 0xfffffff0080488f8: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff0080488fc
_n51_wifi_core_code_fffffff0080488fc:
// 0xfffffff0080488fc: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008048900
_n51_wifi_core_code_fffffff008048900:
// 0xfffffff008048900: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008048904
_n51_wifi_core_code_fffffff008048904:
// 0xfffffff008048904: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008048908
_n51_wifi_core_code_fffffff008048908:
// 0xfffffff008048908: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff00804890c
_n51_wifi_core_code_fffffff00804890c:
// 0xfffffff00804890c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008048910
_n51_wifi_core_code_fffffff008048910:
// 0xfffffff008048910: mov w8, #0x9b8
mov w8, #0x9b8
.globl _n51_wifi_core_code_fffffff008048914
_n51_wifi_core_code_fffffff008048914:
// 0xfffffff008048914: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048918
_n51_wifi_core_code_fffffff008048918:
// 0xfffffff008048918: add x9, x9, #0x720
adrp x9, L_n51_provision_string_fffffff007253720@PAGE
add x9, x9, L_n51_provision_string_fffffff007253720@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804891c
_n51_wifi_core_code_fffffff00804891c:
// 0xfffffff00804891c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048920
_n51_wifi_core_code_fffffff008048920:
// 0xfffffff008048920: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048924
_n51_wifi_core_code_fffffff008048924:
// 0xfffffff008048924: add x1, x1, #0x741
adrp x1, L_n51_provision_string_fffffff007253741@PAGE
add x1, x1, L_n51_provision_string_fffffff007253741@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048928
_n51_wifi_core_code_fffffff008048928:
// 0xfffffff008048928: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804892c
_n51_wifi_core_code_fffffff00804892c:
// 0xfffffff00804892c: b #0xfffffff0080488f4
b _n51_wifi_core_code_fffffff0080488f4
.globl _n51_wifi_core_code_fffffff008048930
_n51_wifi_core_code_fffffff008048930:
// 0xfffffff008048930: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008048934
_n51_wifi_core_code_fffffff008048934:
// 0xfffffff008048934: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008048938
_n51_wifi_core_code_fffffff008048938:
// 0xfffffff008048938: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804893c
_n51_wifi_core_code_fffffff00804893c:
// 0xfffffff00804893c: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008048940
_n51_wifi_core_code_fffffff008048940:
// 0xfffffff008048940: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff008048944
_n51_wifi_core_code_fffffff008048944:
// 0xfffffff008048944: mov x20, x4
mov x20, x4
.globl _n51_wifi_core_code_fffffff008048948
_n51_wifi_core_code_fffffff008048948:
// 0xfffffff008048948: mov x21, x3
mov x21, x3
.globl _n51_wifi_core_code_fffffff00804894c
_n51_wifi_core_code_fffffff00804894c:
// 0xfffffff00804894c: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff008048950
_n51_wifi_core_code_fffffff008048950:
// 0xfffffff008048950: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048954
_n51_wifi_core_code_fffffff008048954:
// 0xfffffff008048954: cmp w1, #0x80
cmp w1, #0x80
.globl _n51_wifi_core_code_fffffff008048958
_n51_wifi_core_code_fffffff008048958:
// 0xfffffff008048958: b.eq #0xfffffff008048998
b.eq _n51_wifi_core_code_fffffff008048998
.globl _n51_wifi_core_code_fffffff00804895c
_n51_wifi_core_code_fffffff00804895c:
// 0xfffffff00804895c: cmp w1, #0x22
cmp w1, #0x22
.globl _n51_wifi_core_code_fffffff008048960
_n51_wifi_core_code_fffffff008048960:
// 0xfffffff008048960: b.ne #0xfffffff0080489cc
b.ne _n51_wifi_core_code_fffffff0080489cc
.globl _n51_wifi_core_code_fffffff008048964
_n51_wifi_core_code_fffffff008048964:
// 0xfffffff008048964: ldr x0, [x22, #0x18]
ldr x0, [x22, #0x18]
.globl _n51_wifi_core_code_fffffff008048968
_n51_wifi_core_code_fffffff008048968:
// 0xfffffff008048968: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804896c
_n51_wifi_core_code_fffffff00804896c:
// 0xfffffff00804896c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048970
_n51_wifi_core_code_fffffff008048970:
// 0xfffffff008048970: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008048974
_n51_wifi_core_code_fffffff008048974:
// 0xfffffff008048974: b.lt #0xfffffff008048980
b.lt _n51_wifi_core_code_fffffff008048980
.globl _n51_wifi_core_code_fffffff008048978
_n51_wifi_core_code_fffffff008048978:
// 0xfffffff008048978: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff00804897c
_n51_wifi_core_code_fffffff00804897c:
// 0xfffffff00804897c: tbnz w8, #2, #0xfffffff008048a00
tbnz w8, #2, _n51_wifi_core_code_fffffff008048a00
.globl _n51_wifi_core_code_fffffff008048980
_n51_wifi_core_code_fffffff008048980:
// 0xfffffff008048980: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048984
_n51_wifi_core_code_fffffff008048984:
// 0xfffffff008048984: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008048988
_n51_wifi_core_code_fffffff008048988:
// 0xfffffff008048988: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff00804898c
_n51_wifi_core_code_fffffff00804898c:
// 0xfffffff00804898c: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff008048990
_n51_wifi_core_code_fffffff008048990:
// 0xfffffff008048990: bl #0xfffffff00804ad98
bl _n51_wifi_core_code_fffffff00804ad98
.globl _n51_wifi_core_code_fffffff008048994
_n51_wifi_core_code_fffffff008048994:
// 0xfffffff008048994: b #0xfffffff0080489e8
b _n51_wifi_core_code_fffffff0080489e8
.globl _n51_wifi_core_code_fffffff008048998
_n51_wifi_core_code_fffffff008048998:
// 0xfffffff008048998: ldr x0, [x22, #0x18]
ldr x0, [x22, #0x18]
.globl _n51_wifi_core_code_fffffff00804899c
_n51_wifi_core_code_fffffff00804899c:
// 0xfffffff00804899c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080489a0
_n51_wifi_core_code_fffffff0080489a0:
// 0xfffffff0080489a0: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080489a4
_n51_wifi_core_code_fffffff0080489a4:
// 0xfffffff0080489a4: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff0080489a8
_n51_wifi_core_code_fffffff0080489a8:
// 0xfffffff0080489a8: b.lt #0xfffffff0080489b4
b.lt _n51_wifi_core_code_fffffff0080489b4
.globl _n51_wifi_core_code_fffffff0080489ac
_n51_wifi_core_code_fffffff0080489ac:
// 0xfffffff0080489ac: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff0080489b0
_n51_wifi_core_code_fffffff0080489b0:
// 0xfffffff0080489b0: tbnz w8, #2, #0xfffffff008048a28
tbnz w8, #2, _n51_wifi_core_code_fffffff008048a28
.globl _n51_wifi_core_code_fffffff0080489b4
_n51_wifi_core_code_fffffff0080489b4:
// 0xfffffff0080489b4: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080489b8
_n51_wifi_core_code_fffffff0080489b8:
// 0xfffffff0080489b8: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080489bc
_n51_wifi_core_code_fffffff0080489bc:
// 0xfffffff0080489bc: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff0080489c0
_n51_wifi_core_code_fffffff0080489c0:
// 0xfffffff0080489c0: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff0080489c4
_n51_wifi_core_code_fffffff0080489c4:
// 0xfffffff0080489c4: bl #0xfffffff00804af90
bl _n51_wifi_core_code_fffffff00804af90
.globl _n51_wifi_core_code_fffffff0080489c8
_n51_wifi_core_code_fffffff0080489c8:
// 0xfffffff0080489c8: b #0xfffffff0080489e8
b _n51_wifi_core_code_fffffff0080489e8
.globl _n51_wifi_core_code_fffffff0080489cc
_n51_wifi_core_code_fffffff0080489cc:
// 0xfffffff0080489cc: ldr x0, [x22, #0x18]
ldr x0, [x22, #0x18]
.globl _n51_wifi_core_code_fffffff0080489d0
_n51_wifi_core_code_fffffff0080489d0:
// 0xfffffff0080489d0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080489d4
_n51_wifi_core_code_fffffff0080489d4:
// 0xfffffff0080489d4: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080489d8
_n51_wifi_core_code_fffffff0080489d8:
// 0xfffffff0080489d8: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff0080489dc
_n51_wifi_core_code_fffffff0080489dc:
// 0xfffffff0080489dc: b.lt #0xfffffff0080489e8
b.lt _n51_wifi_core_code_fffffff0080489e8
.globl _n51_wifi_core_code_fffffff0080489e0
_n51_wifi_core_code_fffffff0080489e0:
// 0xfffffff0080489e0: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff0080489e4
_n51_wifi_core_code_fffffff0080489e4:
// 0xfffffff0080489e4: tbnz w8, #2, #0xfffffff008048a50
tbnz w8, #2, _n51_wifi_core_code_fffffff008048a50
.globl _n51_wifi_core_code_fffffff0080489e8
_n51_wifi_core_code_fffffff0080489e8:
// 0xfffffff0080489e8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080489ec
_n51_wifi_core_code_fffffff0080489ec:
// 0xfffffff0080489ec: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080489f0
_n51_wifi_core_code_fffffff0080489f0:
// 0xfffffff0080489f0: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080489f4
_n51_wifi_core_code_fffffff0080489f4:
// 0xfffffff0080489f4: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080489f8
_n51_wifi_core_code_fffffff0080489f8:
// 0xfffffff0080489f8: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080489fc
_n51_wifi_core_code_fffffff0080489fc:
// 0xfffffff0080489fc: ret 
ret 
.globl _n51_wifi_core_code_fffffff008048a00
_n51_wifi_core_code_fffffff008048a00:
// 0xfffffff008048a00: stp x1, x19, [sp, #0x10]
stp x1, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008048a04
_n51_wifi_core_code_fffffff008048a04:
// 0xfffffff008048a04: mov w8, #0x15b
mov w8, #0x15b
.globl _n51_wifi_core_code_fffffff008048a08
_n51_wifi_core_code_fffffff008048a08:
// 0xfffffff008048a08: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008048a0c
_n51_wifi_core_code_fffffff008048a0c:
// 0xfffffff008048a0c: add x9, x9, #0x627
adrp x9, L_n51_provision_string_fffffff007254627@PAGE
add x9, x9, L_n51_provision_string_fffffff007254627@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048a10
_n51_wifi_core_code_fffffff008048a10:
// 0xfffffff008048a10: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048a14
_n51_wifi_core_code_fffffff008048a14:
// 0xfffffff008048a14: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008048a18
_n51_wifi_core_code_fffffff008048a18:
// 0xfffffff008048a18: add x2, x2, #0x5fb
adrp x2, L_n51_provision_string_fffffff0072545fb@PAGE
add x2, x2, L_n51_provision_string_fffffff0072545fb@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048a1c
_n51_wifi_core_code_fffffff008048a1c:
// 0xfffffff008048a1c: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff008048a20
_n51_wifi_core_code_fffffff008048a20:
// 0xfffffff008048a20: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff008048a24
_n51_wifi_core_code_fffffff008048a24:
// 0xfffffff008048a24: b #0xfffffff008048980
b _n51_wifi_core_code_fffffff008048980
.globl _n51_wifi_core_code_fffffff008048a28
_n51_wifi_core_code_fffffff008048a28:
// 0xfffffff008048a28: stp x1, x19, [sp, #0x10]
stp x1, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008048a2c
_n51_wifi_core_code_fffffff008048a2c:
// 0xfffffff008048a2c: mov w8, #0x15f
mov w8, #0x15f
.globl _n51_wifi_core_code_fffffff008048a30
_n51_wifi_core_code_fffffff008048a30:
// 0xfffffff008048a30: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008048a34
_n51_wifi_core_code_fffffff008048a34:
// 0xfffffff008048a34: add x9, x9, #0x627
adrp x9, L_n51_provision_string_fffffff007254627@PAGE
add x9, x9, L_n51_provision_string_fffffff007254627@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048a38
_n51_wifi_core_code_fffffff008048a38:
// 0xfffffff008048a38: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048a3c
_n51_wifi_core_code_fffffff008048a3c:
// 0xfffffff008048a3c: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008048a40
_n51_wifi_core_code_fffffff008048a40:
// 0xfffffff008048a40: add x2, x2, #0x635
adrp x2, L_n51_provision_string_fffffff007254635@PAGE
add x2, x2, L_n51_provision_string_fffffff007254635@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048a44
_n51_wifi_core_code_fffffff008048a44:
// 0xfffffff008048a44: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff008048a48
_n51_wifi_core_code_fffffff008048a48:
// 0xfffffff008048a48: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff008048a4c
_n51_wifi_core_code_fffffff008048a4c:
// 0xfffffff008048a4c: b #0xfffffff0080489b4
b _n51_wifi_core_code_fffffff0080489b4
.globl _n51_wifi_core_code_fffffff008048a50
_n51_wifi_core_code_fffffff008048a50:
// 0xfffffff008048a50: stp x1, x19, [sp, #0x10]
stp x1, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008048a54
_n51_wifi_core_code_fffffff008048a54:
// 0xfffffff008048a54: mov w8, #0x163
mov w8, #0x163
.globl _n51_wifi_core_code_fffffff008048a58
_n51_wifi_core_code_fffffff008048a58:
// 0xfffffff008048a58: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008048a5c
_n51_wifi_core_code_fffffff008048a5c:
// 0xfffffff008048a5c: add x9, x9, #0x627
adrp x9, L_n51_provision_string_fffffff007254627@PAGE
add x9, x9, L_n51_provision_string_fffffff007254627@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048a60
_n51_wifi_core_code_fffffff008048a60:
// 0xfffffff008048a60: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048a64
_n51_wifi_core_code_fffffff008048a64:
// 0xfffffff008048a64: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008048a68
_n51_wifi_core_code_fffffff008048a68:
// 0xfffffff008048a68: add x2, x2, #0x65b
adrp x2, L_n51_provision_string_fffffff00725465b@PAGE
add x2, x2, L_n51_provision_string_fffffff00725465b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048a6c
_n51_wifi_core_code_fffffff008048a6c:
// 0xfffffff008048a6c: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff008048a70
_n51_wifi_core_code_fffffff008048a70:
// 0xfffffff008048a70: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff008048a74
_n51_wifi_core_code_fffffff008048a74:
// 0xfffffff008048a74: b #0xfffffff0080489e8
b _n51_wifi_core_code_fffffff0080489e8
.globl _n51_wifi_core_code_fffffff008048a78
_n51_wifi_core_code_fffffff008048a78:
// 0xfffffff008048a78: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff008048a7c
_n51_wifi_core_code_fffffff008048a7c:
// 0xfffffff008048a7c: stp x24, x23, [sp, #0x40]
stp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008048a80
_n51_wifi_core_code_fffffff008048a80:
// 0xfffffff008048a80: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008048a84
_n51_wifi_core_code_fffffff008048a84:
// 0xfffffff008048a84: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008048a88
_n51_wifi_core_code_fffffff008048a88:
// 0xfffffff008048a88: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008048a8c
_n51_wifi_core_code_fffffff008048a8c:
// 0xfffffff008048a8c: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff008048a90
_n51_wifi_core_code_fffffff008048a90:
// 0xfffffff008048a90: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff008048a94
_n51_wifi_core_code_fffffff008048a94:
// 0xfffffff008048a94: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008048a98
_n51_wifi_core_code_fffffff008048a98:
// 0xfffffff008048a98: ldr x0, [x0, #0x28]
ldr x0, [x0, #0x28]
.globl _n51_wifi_core_code_fffffff008048a9c
_n51_wifi_core_code_fffffff008048a9c:
// 0xfffffff008048a9c: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff008048aa0
_n51_wifi_core_code_fffffff008048aa0:
// 0xfffffff008048aa0: ldr x1, [x8, #0x1a0]
adrp x8, _n51_wifi_core_data_fffffff00893c1a0@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c1a0@PAGEOFF
ldr x1, [x8]
.globl _n51_wifi_core_code_fffffff008048aa4
_n51_wifi_core_code_fffffff008048aa4:
// 0xfffffff008048aa4: adrp x24, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff008048aa8
_n51_wifi_core_code_fffffff008048aa8:
// 0xfffffff008048aa8: add x24, x24, #0x190
adrp x24, _gIOServicePlane@GOTPAGE
ldr x24, [x24, _gIOServicePlane@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008048aac
_n51_wifi_core_code_fffffff008048aac:
// 0xfffffff008048aac: ldr x2, [x24]
ldr x2, [x24]
.globl _n51_wifi_core_code_fffffff008048ab0
_n51_wifi_core_code_fffffff008048ab0:
// 0xfffffff008048ab0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048ab4
_n51_wifi_core_code_fffffff008048ab4:
// 0xfffffff008048ab4: ldr x8, [x8, #0x118]
ldr x8, [x8, #288]
.globl _n51_wifi_core_code_fffffff008048ab8
_n51_wifi_core_code_fffffff008048ab8:
// 0xfffffff008048ab8: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff008048abc
_n51_wifi_core_code_fffffff008048abc:
// 0xfffffff008048abc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048ac0
_n51_wifi_core_code_fffffff008048ac0:
// 0xfffffff008048ac0: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff008048ac4
_n51_wifi_core_code_fffffff008048ac4:
// 0xfffffff008048ac4: nop 
nop 
.globl _n51_wifi_core_code_fffffff008048ac8
_n51_wifi_core_code_fffffff008048ac8:
// 0xfffffff008048ac8: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008048acc
_n51_wifi_core_code_fffffff008048acc:
// 0xfffffff008048acc: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008048ad0
_n51_wifi_core_code_fffffff008048ad0:
// 0xfffffff008048ad0: cbz x0, #0xfffffff008048b48
cbz x0, _n51_wifi_core_code_fffffff008048b48
.globl _n51_wifi_core_code_fffffff008048ad4
_n51_wifi_core_code_fffffff008048ad4:
// 0xfffffff008048ad4: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008048ad8
_n51_wifi_core_code_fffffff008048ad8:
// 0xfffffff008048ad8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048adc
_n51_wifi_core_code_fffffff008048adc:
// 0xfffffff008048adc: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff008048ae0
_n51_wifi_core_code_fffffff008048ae0:
// 0xfffffff008048ae0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048ae4
_n51_wifi_core_code_fffffff008048ae4:
// 0xfffffff008048ae4: cbz w0, #0xfffffff008048ba8
cbz w0, _n51_wifi_core_code_fffffff008048ba8
.globl _n51_wifi_core_code_fffffff008048ae8
_n51_wifi_core_code_fffffff008048ae8:
// 0xfffffff008048ae8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008048aec
_n51_wifi_core_code_fffffff008048aec:
// 0xfffffff008048aec: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008048af0
_n51_wifi_core_code_fffffff008048af0:
// 0xfffffff008048af0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008048af4
_n51_wifi_core_code_fffffff008048af4:
// 0xfffffff008048af4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048af8
_n51_wifi_core_code_fffffff008048af8:
// 0xfffffff008048af8: lsr w8, w0, #7
lsr w8, w0, #7
.globl _n51_wifi_core_code_fffffff008048afc
_n51_wifi_core_code_fffffff008048afc:
// 0xfffffff008048afc: cmp w8, #0x4b
cmp w8, #0x4b
.globl _n51_wifi_core_code_fffffff008048b00
_n51_wifi_core_code_fffffff008048b00:
// 0xfffffff008048b00: b.lo #0xfffffff008048b78
b.lo _n51_wifi_core_code_fffffff008048b78
.globl _n51_wifi_core_code_fffffff008048b04
_n51_wifi_core_code_fffffff008048b04:
// 0xfffffff008048b04: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008048b08
_n51_wifi_core_code_fffffff008048b08:
// 0xfffffff008048b08: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008048b0c
_n51_wifi_core_code_fffffff008048b0c:
// 0xfffffff008048b0c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008048b10
_n51_wifi_core_code_fffffff008048b10:
// 0xfffffff008048b10: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048b14
_n51_wifi_core_code_fffffff008048b14:
// 0xfffffff008048b14: mov w8, #0xcfbf
mov w8, #0xcfbf
.globl _n51_wifi_core_code_fffffff008048b18
_n51_wifi_core_code_fffffff008048b18:
// 0xfffffff008048b18: movk w8, #0x6a, lsl #16
movk w8, #0x6a, lsl #16
.globl _n51_wifi_core_code_fffffff008048b1c
_n51_wifi_core_code_fffffff008048b1c:
// 0xfffffff008048b1c: cmp w0, w8
cmp w0, w8
.globl _n51_wifi_core_code_fffffff008048b20
_n51_wifi_core_code_fffffff008048b20:
// 0xfffffff008048b20: b.hi #0xfffffff008048b78
b.hi _n51_wifi_core_code_fffffff008048b78
.globl _n51_wifi_core_code_fffffff008048b24
_n51_wifi_core_code_fffffff008048b24:
// 0xfffffff008048b24: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008048b28
_n51_wifi_core_code_fffffff008048b28:
// 0xfffffff008048b28: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff008048b2c
_n51_wifi_core_code_fffffff008048b2c:
// 0xfffffff008048b2c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008048b30
_n51_wifi_core_code_fffffff008048b30:
// 0xfffffff008048b30: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048b34
_n51_wifi_core_code_fffffff008048b34:
// 0xfffffff008048b34: str w0, [x19, #0x128]
str w0, [x19, #0x128]
.globl _n51_wifi_core_code_fffffff008048b38
_n51_wifi_core_code_fffffff008048b38:
// 0xfffffff008048b38: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008048b3c
_n51_wifi_core_code_fffffff008048b3c:
// 0xfffffff008048b3c: orr w8, w8, #0x20000
orr w8, w8, #0x20000
.globl _n51_wifi_core_code_fffffff008048b40
_n51_wifi_core_code_fffffff008048b40:
// 0xfffffff008048b40: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff008048b44
_n51_wifi_core_code_fffffff008048b44:
// 0xfffffff008048b44: b #0xfffffff008048bbc
b _n51_wifi_core_code_fffffff008048bbc
.globl _n51_wifi_core_code_fffffff008048b48
_n51_wifi_core_code_fffffff008048b48:
// 0xfffffff008048b48: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048b4c
_n51_wifi_core_code_fffffff008048b4c:
// 0xfffffff008048b4c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048b50
_n51_wifi_core_code_fffffff008048b50:
// 0xfffffff008048b50: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048b54
_n51_wifi_core_code_fffffff008048b54:
// 0xfffffff008048b54: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008048b58
_n51_wifi_core_code_fffffff008048b58:
// 0xfffffff008048b58: b.lt #0xfffffff008048bbc
b.lt _n51_wifi_core_code_fffffff008048bbc
.globl _n51_wifi_core_code_fffffff008048b5c
_n51_wifi_core_code_fffffff008048b5c:
// 0xfffffff008048b5c: mov w8, #0x2ff
mov w8, #0x2ff
.globl _n51_wifi_core_code_fffffff008048b60
_n51_wifi_core_code_fffffff008048b60:
// 0xfffffff008048b60: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048b64
_n51_wifi_core_code_fffffff008048b64:
// 0xfffffff008048b64: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048b68
_n51_wifi_core_code_fffffff008048b68:
// 0xfffffff008048b68: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048b6c
_n51_wifi_core_code_fffffff008048b6c:
// 0xfffffff008048b6c: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048b70
_n51_wifi_core_code_fffffff008048b70:
// 0xfffffff008048b70: add x1, x1, #0xaf0
adrp x1, L_n51_provision_string_fffffff007253af0@PAGE
add x1, x1, L_n51_provision_string_fffffff007253af0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048b74
_n51_wifi_core_code_fffffff008048b74:
// 0xfffffff008048b74: b #0xfffffff00804a170
b _n51_wifi_core_code_fffffff00804a170
.globl _n51_wifi_core_code_fffffff008048b78
_n51_wifi_core_code_fffffff008048b78:
// 0xfffffff008048b78: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048b7c
_n51_wifi_core_code_fffffff008048b7c:
// 0xfffffff008048b7c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048b80
_n51_wifi_core_code_fffffff008048b80:
// 0xfffffff008048b80: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048b84
_n51_wifi_core_code_fffffff008048b84:
// 0xfffffff008048b84: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008048b88
_n51_wifi_core_code_fffffff008048b88:
// 0xfffffff008048b88: b.lt #0xfffffff008048bbc
b.lt _n51_wifi_core_code_fffffff008048bbc
.globl _n51_wifi_core_code_fffffff008048b8c
_n51_wifi_core_code_fffffff008048b8c:
// 0xfffffff008048b8c: mov w8, #0x306
mov w8, #0x306
.globl _n51_wifi_core_code_fffffff008048b90
_n51_wifi_core_code_fffffff008048b90:
// 0xfffffff008048b90: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048b94
_n51_wifi_core_code_fffffff008048b94:
// 0xfffffff008048b94: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048b98
_n51_wifi_core_code_fffffff008048b98:
// 0xfffffff008048b98: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048b9c
_n51_wifi_core_code_fffffff008048b9c:
// 0xfffffff008048b9c: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048ba0
_n51_wifi_core_code_fffffff008048ba0:
// 0xfffffff008048ba0: add x1, x1, #0xb50
adrp x1, L_n51_provision_string_fffffff007253b50@PAGE
add x1, x1, L_n51_provision_string_fffffff007253b50@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048ba4
_n51_wifi_core_code_fffffff008048ba4:
// 0xfffffff008048ba4: b #0xfffffff00804a170
b _n51_wifi_core_code_fffffff00804a170
.globl _n51_wifi_core_code_fffffff008048ba8
_n51_wifi_core_code_fffffff008048ba8:
// 0xfffffff008048ba8: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048bac
_n51_wifi_core_code_fffffff008048bac:
// 0xfffffff008048bac: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048bb0
_n51_wifi_core_code_fffffff008048bb0:
// 0xfffffff008048bb0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048bb4
_n51_wifi_core_code_fffffff008048bb4:
// 0xfffffff008048bb4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008048bb8
_n51_wifi_core_code_fffffff008048bb8:
// 0xfffffff008048bb8: b.ge #0xfffffff00804a158
b.ge _n51_wifi_core_code_fffffff00804a158
.globl _n51_wifi_core_code_fffffff008048bbc
_n51_wifi_core_code_fffffff008048bbc:
// 0xfffffff008048bbc: ldr x0, [x20, #0x28]
ldr x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008048bc0
_n51_wifi_core_code_fffffff008048bc0:
// 0xfffffff008048bc0: ldr x2, [x24]
ldr x2, [x24]
.globl _n51_wifi_core_code_fffffff008048bc4
_n51_wifi_core_code_fffffff008048bc4:
// 0xfffffff008048bc4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048bc8
_n51_wifi_core_code_fffffff008048bc8:
// 0xfffffff008048bc8: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff008048bcc
_n51_wifi_core_code_fffffff008048bcc:
// 0xfffffff008048bcc: adrp x1, #0xfffffff007201000
nop
.globl _n51_wifi_core_code_fffffff008048bd0
_n51_wifi_core_code_fffffff008048bd0:
// 0xfffffff008048bd0: add x1, x1, #0xbb
adrp x1, L_n51_provision_string_fffffff0072010bb@PAGE
add x1, x1, L_n51_provision_string_fffffff0072010bb@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048bd4
_n51_wifi_core_code_fffffff008048bd4:
// 0xfffffff008048bd4: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff008048bd8
_n51_wifi_core_code_fffffff008048bd8:
// 0xfffffff008048bd8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048bdc
_n51_wifi_core_code_fffffff008048bdc:
// 0xfffffff008048bdc: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008048be0
_n51_wifi_core_code_fffffff008048be0:
// 0xfffffff008048be0: nop 
nop 
.globl _n51_wifi_core_code_fffffff008048be4
_n51_wifi_core_code_fffffff008048be4:
// 0xfffffff008048be4: ldr x21, [x8, #0x928]
adrp x21, __ZN6OSData10gMetaClassE@GOTPAGE
ldr x21, [x21, __ZN6OSData10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008048be8
_n51_wifi_core_code_fffffff008048be8:
// 0xfffffff008048be8: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008048bec
_n51_wifi_core_code_fffffff008048bec:
// 0xfffffff008048bec: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008048bf0
_n51_wifi_core_code_fffffff008048bf0:
// 0xfffffff008048bf0: cbz x0, #0xfffffff008048c7c
cbz x0, _n51_wifi_core_code_fffffff008048c7c
.globl _n51_wifi_core_code_fffffff008048bf4
_n51_wifi_core_code_fffffff008048bf4:
// 0xfffffff008048bf4: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048bf8
_n51_wifi_core_code_fffffff008048bf8:
// 0xfffffff008048bf8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048bfc
_n51_wifi_core_code_fffffff008048bfc:
// 0xfffffff008048bfc: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008048c00
_n51_wifi_core_code_fffffff008048c00:
// 0xfffffff008048c00: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048c04
_n51_wifi_core_code_fffffff008048c04:
// 0xfffffff008048c04: cmp w0, #6
cmp w0, #6
.globl _n51_wifi_core_code_fffffff008048c08
_n51_wifi_core_code_fffffff008048c08:
// 0xfffffff008048c08: b.ne #0xfffffff008048cac
b.ne _n51_wifi_core_code_fffffff008048cac
.globl _n51_wifi_core_code_fffffff008048c0c
_n51_wifi_core_code_fffffff008048c0c:
// 0xfffffff008048c0c: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008048c10
_n51_wifi_core_code_fffffff008048c10:
// 0xfffffff008048c10: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff008048c14
_n51_wifi_core_code_fffffff008048c14:
// 0xfffffff008048c14: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048c18
_n51_wifi_core_code_fffffff008048c18:
// 0xfffffff008048c18: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048c1c
_n51_wifi_core_code_fffffff008048c1c:
// 0xfffffff008048c1c: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048c20
_n51_wifi_core_code_fffffff008048c20:
// 0xfffffff008048c20: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048c24
_n51_wifi_core_code_fffffff008048c24:
// 0xfffffff008048c24: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048c28
_n51_wifi_core_code_fffffff008048c28:
// 0xfffffff008048c28: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048c2c
_n51_wifi_core_code_fffffff008048c2c:
// 0xfffffff008048c2c: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008048c30
_n51_wifi_core_code_fffffff008048c30:
// 0xfffffff008048c30: b.lt #0xfffffff008048c3c
b.lt _n51_wifi_core_code_fffffff008048c3c
.globl _n51_wifi_core_code_fffffff008048c34
_n51_wifi_core_code_fffffff008048c34:
// 0xfffffff008048c34: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008048c38
_n51_wifi_core_code_fffffff008048c38:
// 0xfffffff008048c38: tbnz w8, #7, #0xfffffff00804a198
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a198
.globl _n51_wifi_core_code_fffffff008048c3c
_n51_wifi_core_code_fffffff008048c3c:
// 0xfffffff008048c3c: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008048c40
_n51_wifi_core_code_fffffff008048c40:
// 0xfffffff008048c40: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048c44
_n51_wifi_core_code_fffffff008048c44:
// 0xfffffff008048c44: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff008048c48
_n51_wifi_core_code_fffffff008048c48:
// 0xfffffff008048c48: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008048c4c
_n51_wifi_core_code_fffffff008048c4c:
// 0xfffffff008048c4c: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008048c50
_n51_wifi_core_code_fffffff008048c50:
// 0xfffffff008048c50: cbz w0, #0xfffffff008048cdc
cbz w0, _n51_wifi_core_code_fffffff008048cdc
.globl _n51_wifi_core_code_fffffff008048c54
_n51_wifi_core_code_fffffff008048c54:
// 0xfffffff008048c54: ldrb w8, [x22]
ldrb w8, [x22]
.globl _n51_wifi_core_code_fffffff008048c58
_n51_wifi_core_code_fffffff008048c58:
// 0xfffffff008048c58: tbnz w8, #0, #0xfffffff008048cdc
tbnz w8, #0, _n51_wifi_core_code_fffffff008048cdc
.globl _n51_wifi_core_code_fffffff008048c5c
_n51_wifi_core_code_fffffff008048c5c:
// 0xfffffff008048c5c: ldr w8, [x22]
ldr w8, [x22]
.globl _n51_wifi_core_code_fffffff008048c60
_n51_wifi_core_code_fffffff008048c60:
// 0xfffffff008048c60: ldrh w9, [x22, #4]
ldrh w9, [x22, #4]
.globl _n51_wifi_core_code_fffffff008048c64
_n51_wifi_core_code_fffffff008048c64:
// 0xfffffff008048c64: strh w9, [x19, #8]
strh w9, [x19, #8]
.globl _n51_wifi_core_code_fffffff008048c68
_n51_wifi_core_code_fffffff008048c68:
// 0xfffffff008048c68: str w8, [x19, #4]
str w8, [x19, #4]
.globl _n51_wifi_core_code_fffffff008048c6c
_n51_wifi_core_code_fffffff008048c6c:
// 0xfffffff008048c6c: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008048c70
_n51_wifi_core_code_fffffff008048c70:
// 0xfffffff008048c70: orr w8, w8, #0x800
orr w8, w8, #0x800
.globl _n51_wifi_core_code_fffffff008048c74
_n51_wifi_core_code_fffffff008048c74:
// 0xfffffff008048c74: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff008048c78
_n51_wifi_core_code_fffffff008048c78:
// 0xfffffff008048c78: b #0xfffffff008048cf0
b _n51_wifi_core_code_fffffff008048cf0
.globl _n51_wifi_core_code_fffffff008048c7c
_n51_wifi_core_code_fffffff008048c7c:
// 0xfffffff008048c7c: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048c80
_n51_wifi_core_code_fffffff008048c80:
// 0xfffffff008048c80: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048c84
_n51_wifi_core_code_fffffff008048c84:
// 0xfffffff008048c84: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048c88
_n51_wifi_core_code_fffffff008048c88:
// 0xfffffff008048c88: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008048c8c
_n51_wifi_core_code_fffffff008048c8c:
// 0xfffffff008048c8c: b.lt #0xfffffff008048cf0
b.lt _n51_wifi_core_code_fffffff008048cf0
.globl _n51_wifi_core_code_fffffff008048c90
_n51_wifi_core_code_fffffff008048c90:
// 0xfffffff008048c90: mov w8, #0x314
mov w8, #0x314
.globl _n51_wifi_core_code_fffffff008048c94
_n51_wifi_core_code_fffffff008048c94:
// 0xfffffff008048c94: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048c98
_n51_wifi_core_code_fffffff008048c98:
// 0xfffffff008048c98: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048c9c
_n51_wifi_core_code_fffffff008048c9c:
// 0xfffffff008048c9c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048ca0
_n51_wifi_core_code_fffffff008048ca0:
// 0xfffffff008048ca0: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048ca4
_n51_wifi_core_code_fffffff008048ca4:
// 0xfffffff008048ca4: add x1, x1, #0xbaf
adrp x1, L_n51_provision_string_fffffff007253baf@PAGE
add x1, x1, L_n51_provision_string_fffffff007253baf@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048ca8
_n51_wifi_core_code_fffffff008048ca8:
// 0xfffffff008048ca8: b #0xfffffff00804a190
b _n51_wifi_core_code_fffffff00804a190
.globl _n51_wifi_core_code_fffffff008048cac
_n51_wifi_core_code_fffffff008048cac:
// 0xfffffff008048cac: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048cb0
_n51_wifi_core_code_fffffff008048cb0:
// 0xfffffff008048cb0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048cb4
_n51_wifi_core_code_fffffff008048cb4:
// 0xfffffff008048cb4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048cb8
_n51_wifi_core_code_fffffff008048cb8:
// 0xfffffff008048cb8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008048cbc
_n51_wifi_core_code_fffffff008048cbc:
// 0xfffffff008048cbc: b.lt #0xfffffff008048cf0
b.lt _n51_wifi_core_code_fffffff008048cf0
.globl _n51_wifi_core_code_fffffff008048cc0
_n51_wifi_core_code_fffffff008048cc0:
// 0xfffffff008048cc0: mov w8, #0x322
mov w8, #0x322
.globl _n51_wifi_core_code_fffffff008048cc4
_n51_wifi_core_code_fffffff008048cc4:
// 0xfffffff008048cc4: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048cc8
_n51_wifi_core_code_fffffff008048cc8:
// 0xfffffff008048cc8: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048ccc
_n51_wifi_core_code_fffffff008048ccc:
// 0xfffffff008048ccc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048cd0
_n51_wifi_core_code_fffffff008048cd0:
// 0xfffffff008048cd0: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048cd4
_n51_wifi_core_code_fffffff008048cd4:
// 0xfffffff008048cd4: add x1, x1, #0xc6b
adrp x1, L_n51_provision_string_fffffff007253c6b@PAGE
add x1, x1, L_n51_provision_string_fffffff007253c6b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048cd8
_n51_wifi_core_code_fffffff008048cd8:
// 0xfffffff008048cd8: b #0xfffffff00804a190
b _n51_wifi_core_code_fffffff00804a190
.globl _n51_wifi_core_code_fffffff008048cdc
_n51_wifi_core_code_fffffff008048cdc:
// 0xfffffff008048cdc: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048ce0
_n51_wifi_core_code_fffffff008048ce0:
// 0xfffffff008048ce0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048ce4
_n51_wifi_core_code_fffffff008048ce4:
// 0xfffffff008048ce4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048ce8
_n51_wifi_core_code_fffffff008048ce8:
// 0xfffffff008048ce8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008048cec
_n51_wifi_core_code_fffffff008048cec:
// 0xfffffff008048cec: b.ge #0xfffffff00804a178
b.ge _n51_wifi_core_code_fffffff00804a178
.globl _n51_wifi_core_code_fffffff008048cf0
_n51_wifi_core_code_fffffff008048cf0:
// 0xfffffff008048cf0: ldr x0, [x20, #0x28]
ldr x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008048cf4
_n51_wifi_core_code_fffffff008048cf4:
// 0xfffffff008048cf4: ldr x2, [x24]
ldr x2, [x24]
.globl _n51_wifi_core_code_fffffff008048cf8
_n51_wifi_core_code_fffffff008048cf8:
// 0xfffffff008048cf8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048cfc
_n51_wifi_core_code_fffffff008048cfc:
// 0xfffffff008048cfc: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff008048d00
_n51_wifi_core_code_fffffff008048d00:
// 0xfffffff008048d00: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048d04
_n51_wifi_core_code_fffffff008048d04:
// 0xfffffff008048d04: add x1, x1, #0xc9f
adrp x1, L_n51_provision_string_fffffff007253c9f@PAGE
add x1, x1, L_n51_provision_string_fffffff007253c9f@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048d08
_n51_wifi_core_code_fffffff008048d08:
// 0xfffffff008048d08: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff008048d0c
_n51_wifi_core_code_fffffff008048d0c:
// 0xfffffff008048d0c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048d10
_n51_wifi_core_code_fffffff008048d10:
// 0xfffffff008048d10: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008048d14
_n51_wifi_core_code_fffffff008048d14:
// 0xfffffff008048d14: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008048d18
_n51_wifi_core_code_fffffff008048d18:
// 0xfffffff008048d18: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048d1c
_n51_wifi_core_code_fffffff008048d1c:
// 0xfffffff008048d1c: cbnz x0, #0xfffffff008048d50
cbnz x0, _n51_wifi_core_code_fffffff008048d50
.globl _n51_wifi_core_code_fffffff008048d20
_n51_wifi_core_code_fffffff008048d20:
// 0xfffffff008048d20: ldr x0, [x20, #0x28]
ldr x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008048d24
_n51_wifi_core_code_fffffff008048d24:
// 0xfffffff008048d24: ldr x2, [x24]
ldr x2, [x24]
.globl _n51_wifi_core_code_fffffff008048d28
_n51_wifi_core_code_fffffff008048d28:
// 0xfffffff008048d28: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048d2c
_n51_wifi_core_code_fffffff008048d2c:
// 0xfffffff008048d2c: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff008048d30
_n51_wifi_core_code_fffffff008048d30:
// 0xfffffff008048d30: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048d34
_n51_wifi_core_code_fffffff008048d34:
// 0xfffffff008048d34: add x1, x1, #0xcb2
adrp x1, L_n51_provision_string_fffffff007253cb2@PAGE
add x1, x1, L_n51_provision_string_fffffff007253cb2@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048d38
_n51_wifi_core_code_fffffff008048d38:
// 0xfffffff008048d38: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff008048d3c
_n51_wifi_core_code_fffffff008048d3c:
// 0xfffffff008048d3c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048d40
_n51_wifi_core_code_fffffff008048d40:
// 0xfffffff008048d40: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008048d44
_n51_wifi_core_code_fffffff008048d44:
// 0xfffffff008048d44: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008048d48
_n51_wifi_core_code_fffffff008048d48:
// 0xfffffff008048d48: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048d4c
_n51_wifi_core_code_fffffff008048d4c:
// 0xfffffff008048d4c: cbz x0, #0xfffffff008048f40
cbz x0, _n51_wifi_core_code_fffffff008048f40
.globl _n51_wifi_core_code_fffffff008048d50
_n51_wifi_core_code_fffffff008048d50:
// 0xfffffff008048d50: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008048d54
_n51_wifi_core_code_fffffff008048d54:
// 0xfffffff008048d54: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008048d58
_n51_wifi_core_code_fffffff008048d58:
// 0xfffffff008048d58: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048d5c
_n51_wifi_core_code_fffffff008048d5c:
// 0xfffffff008048d5c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048d60
_n51_wifi_core_code_fffffff008048d60:
// 0xfffffff008048d60: cmp w0, #6
cmp w0, #6
.globl _n51_wifi_core_code_fffffff008048d64
_n51_wifi_core_code_fffffff008048d64:
// 0xfffffff008048d64: b.ne #0xfffffff008048e04
b.ne _n51_wifi_core_code_fffffff008048e04
.globl _n51_wifi_core_code_fffffff008048d68
_n51_wifi_core_code_fffffff008048d68:
// 0xfffffff008048d68: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008048d6c
_n51_wifi_core_code_fffffff008048d6c:
// 0xfffffff008048d6c: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008048d70
_n51_wifi_core_code_fffffff008048d70:
// 0xfffffff008048d70: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff008048d74
_n51_wifi_core_code_fffffff008048d74:
// 0xfffffff008048d74: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008048d78
_n51_wifi_core_code_fffffff008048d78:
// 0xfffffff008048d78: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048d7c
_n51_wifi_core_code_fffffff008048d7c:
// 0xfffffff008048d7c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048d80
_n51_wifi_core_code_fffffff008048d80:
// 0xfffffff008048d80: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048d84
_n51_wifi_core_code_fffffff008048d84:
// 0xfffffff008048d84: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008048d88
_n51_wifi_core_code_fffffff008048d88:
// 0xfffffff008048d88: add x1, x1, #0xa3a
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #299
.globl _n51_wifi_core_code_fffffff008048d8c
_n51_wifi_core_code_fffffff008048d8c:
// 0xfffffff008048d8c: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff008048d90
_n51_wifi_core_code_fffffff008048d90:
// 0xfffffff008048d90: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008048d94
_n51_wifi_core_code_fffffff008048d94:
// 0xfffffff008048d94: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008048d98
_n51_wifi_core_code_fffffff008048d98:
// 0xfffffff008048d98: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048d9c
_n51_wifi_core_code_fffffff008048d9c:
// 0xfffffff008048d9c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048da0
_n51_wifi_core_code_fffffff008048da0:
// 0xfffffff008048da0: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff008048da4
_n51_wifi_core_code_fffffff008048da4:
// 0xfffffff008048da4: cbz w8, #0xfffffff008048f1c
cbz w8, _n51_wifi_core_code_fffffff008048f1c
.globl _n51_wifi_core_code_fffffff008048da8
_n51_wifi_core_code_fffffff008048da8:
// 0xfffffff008048da8: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff008048dac
_n51_wifi_core_code_fffffff008048dac:
// 0xfffffff008048dac: b.lt #0xfffffff008048db8
b.lt _n51_wifi_core_code_fffffff008048db8
.globl _n51_wifi_core_code_fffffff008048db0
_n51_wifi_core_code_fffffff008048db0:
// 0xfffffff008048db0: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff008048db4
_n51_wifi_core_code_fffffff008048db4:
// 0xfffffff008048db4: tbnz w8, #7, #0xfffffff00804a1e0
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a1e0
.globl _n51_wifi_core_code_fffffff008048db8
_n51_wifi_core_code_fffffff008048db8:
// 0xfffffff008048db8: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008048dbc
_n51_wifi_core_code_fffffff008048dbc:
// 0xfffffff008048dbc: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008048dc0
_n51_wifi_core_code_fffffff008048dc0:
// 0xfffffff008048dc0: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048dc4
_n51_wifi_core_code_fffffff008048dc4:
// 0xfffffff008048dc4: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008048dc8
_n51_wifi_core_code_fffffff008048dc8:
// 0xfffffff008048dc8: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008048dcc
_n51_wifi_core_code_fffffff008048dcc:
// 0xfffffff008048dcc: mov w5, #6
mov w5, #6
.globl _n51_wifi_core_code_fffffff008048dd0
_n51_wifi_core_code_fffffff008048dd0:
// 0xfffffff008048dd0: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008048dd4
_n51_wifi_core_code_fffffff008048dd4:
// 0xfffffff008048dd4: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff008048dd8
_n51_wifi_core_code_fffffff008048dd8:
// 0xfffffff008048dd8: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008048ddc
_n51_wifi_core_code_fffffff008048ddc:
// 0xfffffff008048ddc: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008048de0
_n51_wifi_core_code_fffffff008048de0:
// 0xfffffff008048de0: ldrh w8, [x22]
ldrh w8, [x22]
.globl _n51_wifi_core_code_fffffff008048de4
_n51_wifi_core_code_fffffff008048de4:
// 0xfffffff008048de4: strh w8, [x19, #0x16]
strh w8, [x19, #0x16]
.globl _n51_wifi_core_code_fffffff008048de8
_n51_wifi_core_code_fffffff008048de8:
// 0xfffffff008048de8: ldrh w8, [x22, #2]
ldrh w8, [x22, #2]
.globl _n51_wifi_core_code_fffffff008048dec
_n51_wifi_core_code_fffffff008048dec:
// 0xfffffff008048dec: strh w8, [x19, #0x18]
strh w8, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008048df0
_n51_wifi_core_code_fffffff008048df0:
// 0xfffffff008048df0: ldrh w8, [x22, #4]
ldrh w8, [x22, #4]
.globl _n51_wifi_core_code_fffffff008048df4
_n51_wifi_core_code_fffffff008048df4:
// 0xfffffff008048df4: strh w8, [x19, #0x1a]
strh w8, [x19, #0x1a]
.globl _n51_wifi_core_code_fffffff008048df8
_n51_wifi_core_code_fffffff008048df8:
// 0xfffffff008048df8: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008048dfc
_n51_wifi_core_code_fffffff008048dfc:
// 0xfffffff008048dfc: orr w8, w8, #1
orr w8, w8, #1
.globl _n51_wifi_core_code_fffffff008048e00
_n51_wifi_core_code_fffffff008048e00:
// 0xfffffff008048e00: b #0xfffffff008048ecc
b _n51_wifi_core_code_fffffff008048ecc
.globl _n51_wifi_core_code_fffffff008048e04
_n51_wifi_core_code_fffffff008048e04:
// 0xfffffff008048e04: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008048e08
_n51_wifi_core_code_fffffff008048e08:
// 0xfffffff008048e08: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008048e0c
_n51_wifi_core_code_fffffff008048e0c:
// 0xfffffff008048e0c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048e10
_n51_wifi_core_code_fffffff008048e10:
// 0xfffffff008048e10: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048e14
_n51_wifi_core_code_fffffff008048e14:
// 0xfffffff008048e14: cmp w0, #0xc
cmp w0, #0xc
.globl _n51_wifi_core_code_fffffff008048e18
_n51_wifi_core_code_fffffff008048e18:
// 0xfffffff008048e18: b.ne #0xfffffff008048ed4
b.ne _n51_wifi_core_code_fffffff008048ed4
.globl _n51_wifi_core_code_fffffff008048e1c
_n51_wifi_core_code_fffffff008048e1c:
// 0xfffffff008048e1c: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008048e20
_n51_wifi_core_code_fffffff008048e20:
// 0xfffffff008048e20: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008048e24
_n51_wifi_core_code_fffffff008048e24:
// 0xfffffff008048e24: mov w2, #0xc
mov w2, #0xc
.globl _n51_wifi_core_code_fffffff008048e28
_n51_wifi_core_code_fffffff008048e28:
// 0xfffffff008048e28: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008048e2c
_n51_wifi_core_code_fffffff008048e2c:
// 0xfffffff008048e2c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048e30
_n51_wifi_core_code_fffffff008048e30:
// 0xfffffff008048e30: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048e34
_n51_wifi_core_code_fffffff008048e34:
// 0xfffffff008048e34: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048e38
_n51_wifi_core_code_fffffff008048e38:
// 0xfffffff008048e38: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008048e3c
_n51_wifi_core_code_fffffff008048e3c:
// 0xfffffff008048e3c: add x1, x1, #0xaac
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #413
.globl _n51_wifi_core_code_fffffff008048e40
_n51_wifi_core_code_fffffff008048e40:
// 0xfffffff008048e40: mov w2, #0xc
mov w2, #0xc
.globl _n51_wifi_core_code_fffffff008048e44
_n51_wifi_core_code_fffffff008048e44:
// 0xfffffff008048e44: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008048e48
_n51_wifi_core_code_fffffff008048e48:
// 0xfffffff008048e48: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008048e4c
_n51_wifi_core_code_fffffff008048e4c:
// 0xfffffff008048e4c: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048e50
_n51_wifi_core_code_fffffff008048e50:
// 0xfffffff008048e50: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048e54
_n51_wifi_core_code_fffffff008048e54:
// 0xfffffff008048e54: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff008048e58
_n51_wifi_core_code_fffffff008048e58:
// 0xfffffff008048e58: cbz w8, #0xfffffff008048f80
cbz w8, _n51_wifi_core_code_fffffff008048f80
.globl _n51_wifi_core_code_fffffff008048e5c
_n51_wifi_core_code_fffffff008048e5c:
// 0xfffffff008048e5c: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff008048e60
_n51_wifi_core_code_fffffff008048e60:
// 0xfffffff008048e60: b.lt #0xfffffff008048e6c
b.lt _n51_wifi_core_code_fffffff008048e6c
.globl _n51_wifi_core_code_fffffff008048e64
_n51_wifi_core_code_fffffff008048e64:
// 0xfffffff008048e64: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff008048e68
_n51_wifi_core_code_fffffff008048e68:
// 0xfffffff008048e68: tbnz w8, #7, #0xfffffff00804a2e8
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a2e8
.globl _n51_wifi_core_code_fffffff008048e6c
_n51_wifi_core_code_fffffff008048e6c:
// 0xfffffff008048e6c: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008048e70
_n51_wifi_core_code_fffffff008048e70:
// 0xfffffff008048e70: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008048e74
_n51_wifi_core_code_fffffff008048e74:
// 0xfffffff008048e74: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048e78
_n51_wifi_core_code_fffffff008048e78:
// 0xfffffff008048e78: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008048e7c
_n51_wifi_core_code_fffffff008048e7c:
// 0xfffffff008048e7c: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008048e80
_n51_wifi_core_code_fffffff008048e80:
// 0xfffffff008048e80: mov w5, #0xc
mov w5, #0xc
.globl _n51_wifi_core_code_fffffff008048e84
_n51_wifi_core_code_fffffff008048e84:
// 0xfffffff008048e84: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008048e88
_n51_wifi_core_code_fffffff008048e88:
// 0xfffffff008048e88: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff008048e8c
_n51_wifi_core_code_fffffff008048e8c:
// 0xfffffff008048e8c: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008048e90
_n51_wifi_core_code_fffffff008048e90:
// 0xfffffff008048e90: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008048e94
_n51_wifi_core_code_fffffff008048e94:
// 0xfffffff008048e94: ldrh w8, [x22]
ldrh w8, [x22]
.globl _n51_wifi_core_code_fffffff008048e98
_n51_wifi_core_code_fffffff008048e98:
// 0xfffffff008048e98: strh w8, [x19, #0x46]
strh w8, [x19, #0x46]
.globl _n51_wifi_core_code_fffffff008048e9c
_n51_wifi_core_code_fffffff008048e9c:
// 0xfffffff008048e9c: ldrh w8, [x22, #2]
ldrh w8, [x22, #2]
.globl _n51_wifi_core_code_fffffff008048ea0
_n51_wifi_core_code_fffffff008048ea0:
// 0xfffffff008048ea0: strh w8, [x19, #0x48]
strh w8, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff008048ea4
_n51_wifi_core_code_fffffff008048ea4:
// 0xfffffff008048ea4: ldrh w8, [x22, #4]
ldrh w8, [x22, #4]
.globl _n51_wifi_core_code_fffffff008048ea8
_n51_wifi_core_code_fffffff008048ea8:
// 0xfffffff008048ea8: strh w8, [x19, #0x4a]
strh w8, [x19, #0x4a]
.globl _n51_wifi_core_code_fffffff008048eac
_n51_wifi_core_code_fffffff008048eac:
// 0xfffffff008048eac: ldrh w8, [x22, #6]
ldrh w8, [x22, #6]
.globl _n51_wifi_core_code_fffffff008048eb0
_n51_wifi_core_code_fffffff008048eb0:
// 0xfffffff008048eb0: strh w8, [x19, #0x4c]
strh w8, [x19, #0x4c]
.globl _n51_wifi_core_code_fffffff008048eb4
_n51_wifi_core_code_fffffff008048eb4:
// 0xfffffff008048eb4: ldrh w8, [x22, #8]
ldrh w8, [x22, #8]
.globl _n51_wifi_core_code_fffffff008048eb8
_n51_wifi_core_code_fffffff008048eb8:
// 0xfffffff008048eb8: strh w8, [x19, #0x4e]
strh w8, [x19, #0x4e]
.globl _n51_wifi_core_code_fffffff008048ebc
_n51_wifi_core_code_fffffff008048ebc:
// 0xfffffff008048ebc: ldrh w8, [x22, #0xa]
ldrh w8, [x22, #0xa]
.globl _n51_wifi_core_code_fffffff008048ec0
_n51_wifi_core_code_fffffff008048ec0:
// 0xfffffff008048ec0: strh w8, [x19, #0x50]
strh w8, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff008048ec4
_n51_wifi_core_code_fffffff008048ec4:
// 0xfffffff008048ec4: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008048ec8
_n51_wifi_core_code_fffffff008048ec8:
// 0xfffffff008048ec8: orr w8, w8, #8
orr w8, w8, #8
.globl _n51_wifi_core_code_fffffff008048ecc
_n51_wifi_core_code_fffffff008048ecc:
// 0xfffffff008048ecc: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff008048ed0
_n51_wifi_core_code_fffffff008048ed0:
// 0xfffffff008048ed0: b #0xfffffff008048f88
b _n51_wifi_core_code_fffffff008048f88
.globl _n51_wifi_core_code_fffffff008048ed4
_n51_wifi_core_code_fffffff008048ed4:
// 0xfffffff008048ed4: ldr x23, [x20, #0x18]
ldr x23, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048ed8
_n51_wifi_core_code_fffffff008048ed8:
// 0xfffffff008048ed8: ldr x8, [x23, #0x138]
ldr x8, [x23, #0x138]
.globl _n51_wifi_core_code_fffffff008048edc
_n51_wifi_core_code_fffffff008048edc:
// 0xfffffff008048edc: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048ee0
_n51_wifi_core_code_fffffff008048ee0:
// 0xfffffff008048ee0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008048ee4
_n51_wifi_core_code_fffffff008048ee4:
// 0xfffffff008048ee4: b.lt #0xfffffff008048f88
b.lt _n51_wifi_core_code_fffffff008048f88
.globl _n51_wifi_core_code_fffffff008048ee8
_n51_wifi_core_code_fffffff008048ee8:
// 0xfffffff008048ee8: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008048eec
_n51_wifi_core_code_fffffff008048eec:
// 0xfffffff008048eec: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008048ef0
_n51_wifi_core_code_fffffff008048ef0:
// 0xfffffff008048ef0: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048ef4
_n51_wifi_core_code_fffffff008048ef4:
// 0xfffffff008048ef4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048ef8
_n51_wifi_core_code_fffffff008048ef8:
// 0xfffffff008048ef8: mov w8, #0x357
mov w8, #0x357
.globl _n51_wifi_core_code_fffffff008048efc
_n51_wifi_core_code_fffffff008048efc:
// 0xfffffff008048efc: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048f00
_n51_wifi_core_code_fffffff008048f00:
// 0xfffffff008048f00: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048f04
_n51_wifi_core_code_fffffff008048f04:
// 0xfffffff008048f04: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008048f08
_n51_wifi_core_code_fffffff008048f08:
// 0xfffffff008048f08: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008048f0c
_n51_wifi_core_code_fffffff008048f0c:
// 0xfffffff008048f0c: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048f10
_n51_wifi_core_code_fffffff008048f10:
// 0xfffffff008048f10: add x1, x1, #0xda5
adrp x1, L_n51_provision_string_fffffff007253da5@PAGE
add x1, x1, L_n51_provision_string_fffffff007253da5@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048f14
_n51_wifi_core_code_fffffff008048f14:
// 0xfffffff008048f14: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008048f18
_n51_wifi_core_code_fffffff008048f18:
// 0xfffffff008048f18: b #0xfffffff00804a2e0
b _n51_wifi_core_code_fffffff00804a2e0
.globl _n51_wifi_core_code_fffffff008048f1c
_n51_wifi_core_code_fffffff008048f1c:
// 0xfffffff008048f1c: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff008048f20
_n51_wifi_core_code_fffffff008048f20:
// 0xfffffff008048f20: b.lt #0xfffffff008048f88
b.lt _n51_wifi_core_code_fffffff008048f88
.globl _n51_wifi_core_code_fffffff008048f24
_n51_wifi_core_code_fffffff008048f24:
// 0xfffffff008048f24: mov w8, #0x342
mov w8, #0x342
.globl _n51_wifi_core_code_fffffff008048f28
_n51_wifi_core_code_fffffff008048f28:
// 0xfffffff008048f28: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048f2c
_n51_wifi_core_code_fffffff008048f2c:
// 0xfffffff008048f2c: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048f30
_n51_wifi_core_code_fffffff008048f30:
// 0xfffffff008048f30: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048f34
_n51_wifi_core_code_fffffff008048f34:
// 0xfffffff008048f34: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048f38
_n51_wifi_core_code_fffffff008048f38:
// 0xfffffff008048f38: add x1, x1, #0xcf8
adrp x1, L_n51_provision_string_fffffff007253cf8@PAGE
add x1, x1, L_n51_provision_string_fffffff007253cf8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048f3c
_n51_wifi_core_code_fffffff008048f3c:
// 0xfffffff008048f3c: b #0xfffffff00804a2e0
b _n51_wifi_core_code_fffffff00804a2e0
.globl _n51_wifi_core_code_fffffff008048f40
_n51_wifi_core_code_fffffff008048f40:
// 0xfffffff008048f40: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008048f44
_n51_wifi_core_code_fffffff008048f44:
// 0xfffffff008048f44: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008048f48
_n51_wifi_core_code_fffffff008048f48:
// 0xfffffff008048f48: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008048f4c
_n51_wifi_core_code_fffffff008048f4c:
// 0xfffffff008048f4c: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008048f50
_n51_wifi_core_code_fffffff008048f50:
// 0xfffffff008048f50: b.lt #0xfffffff008048f88
b.lt _n51_wifi_core_code_fffffff008048f88
.globl _n51_wifi_core_code_fffffff008048f54
_n51_wifi_core_code_fffffff008048f54:
// 0xfffffff008048f54: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008048f58
_n51_wifi_core_code_fffffff008048f58:
// 0xfffffff008048f58: tbz w8, #7, #0xfffffff008048f88
tbz w8, #7, _n51_wifi_core_code_fffffff008048f88
.globl _n51_wifi_core_code_fffffff008048f5c
_n51_wifi_core_code_fffffff008048f5c:
// 0xfffffff008048f5c: mov w8, #0x35a
mov w8, #0x35a
.globl _n51_wifi_core_code_fffffff008048f60
_n51_wifi_core_code_fffffff008048f60:
// 0xfffffff008048f60: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048f64
_n51_wifi_core_code_fffffff008048f64:
// 0xfffffff008048f64: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048f68
_n51_wifi_core_code_fffffff008048f68:
// 0xfffffff008048f68: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008048f6c
_n51_wifi_core_code_fffffff008048f6c:
// 0xfffffff008048f6c: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048f70
_n51_wifi_core_code_fffffff008048f70:
// 0xfffffff008048f70: add x2, x2, #0xde8
adrp x2, L_n51_provision_string_fffffff007253de8@PAGE
add x2, x2, L_n51_provision_string_fffffff007253de8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048f74
_n51_wifi_core_code_fffffff008048f74:
// 0xfffffff008048f74: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff008048f78
_n51_wifi_core_code_fffffff008048f78:
// 0xfffffff008048f78: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff008048f7c
_n51_wifi_core_code_fffffff008048f7c:
// 0xfffffff008048f7c: b #0xfffffff008048f88
b _n51_wifi_core_code_fffffff008048f88
.globl _n51_wifi_core_code_fffffff008048f80
_n51_wifi_core_code_fffffff008048f80:
// 0xfffffff008048f80: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff008048f84
_n51_wifi_core_code_fffffff008048f84:
// 0xfffffff008048f84: b.ge #0xfffffff00804a2c8
b.ge _n51_wifi_core_code_fffffff00804a2c8
.globl _n51_wifi_core_code_fffffff008048f88
_n51_wifi_core_code_fffffff008048f88:
// 0xfffffff008048f88: ldr x0, [x20, #0x28]
ldr x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008048f8c
_n51_wifi_core_code_fffffff008048f8c:
// 0xfffffff008048f8c: ldr x2, [x24]
ldr x2, [x24]
.globl _n51_wifi_core_code_fffffff008048f90
_n51_wifi_core_code_fffffff008048f90:
// 0xfffffff008048f90: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048f94
_n51_wifi_core_code_fffffff008048f94:
// 0xfffffff008048f94: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff008048f98
_n51_wifi_core_code_fffffff008048f98:
// 0xfffffff008048f98: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008048f9c
_n51_wifi_core_code_fffffff008048f9c:
// 0xfffffff008048f9c: add x1, x1, #0xe20
adrp x1, L_n51_provision_string_fffffff007253e20@PAGE
add x1, x1, L_n51_provision_string_fffffff007253e20@PAGEOFF
.globl _n51_wifi_core_code_fffffff008048fa0
_n51_wifi_core_code_fffffff008048fa0:
// 0xfffffff008048fa0: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff008048fa4
_n51_wifi_core_code_fffffff008048fa4:
// 0xfffffff008048fa4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048fa8
_n51_wifi_core_code_fffffff008048fa8:
// 0xfffffff008048fa8: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008048fac
_n51_wifi_core_code_fffffff008048fac:
// 0xfffffff008048fac: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008048fb0
_n51_wifi_core_code_fffffff008048fb0:
// 0xfffffff008048fb0: cbz x0, #0xfffffff008049098
cbz x0, _n51_wifi_core_code_fffffff008049098
.globl _n51_wifi_core_code_fffffff008048fb4
_n51_wifi_core_code_fffffff008048fb4:
// 0xfffffff008048fb4: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048fb8
_n51_wifi_core_code_fffffff008048fb8:
// 0xfffffff008048fb8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008048fbc
_n51_wifi_core_code_fffffff008048fbc:
// 0xfffffff008048fbc: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008048fc0
_n51_wifi_core_code_fffffff008048fc0:
// 0xfffffff008048fc0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048fc4
_n51_wifi_core_code_fffffff008048fc4:
// 0xfffffff008048fc4: cmp w0, #0x12
cmp w0, #0x12
.globl _n51_wifi_core_code_fffffff008048fc8
_n51_wifi_core_code_fffffff008048fc8:
// 0xfffffff008048fc8: b.ne #0xfffffff0080490d8
b.ne _n51_wifi_core_code_fffffff0080490d8
.globl _n51_wifi_core_code_fffffff008048fcc
_n51_wifi_core_code_fffffff008048fcc:
// 0xfffffff008048fcc: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008048fd0
_n51_wifi_core_code_fffffff008048fd0:
// 0xfffffff008048fd0: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008048fd4
_n51_wifi_core_code_fffffff008048fd4:
// 0xfffffff008048fd4: mov w2, #0x12
mov w2, #0x12
.globl _n51_wifi_core_code_fffffff008048fd8
_n51_wifi_core_code_fffffff008048fd8:
// 0xfffffff008048fd8: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008048fdc
_n51_wifi_core_code_fffffff008048fdc:
// 0xfffffff008048fdc: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008048fe0
_n51_wifi_core_code_fffffff008048fe0:
// 0xfffffff008048fe0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008048fe4
_n51_wifi_core_code_fffffff008048fe4:
// 0xfffffff008048fe4: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008048fe8
_n51_wifi_core_code_fffffff008048fe8:
// 0xfffffff008048fe8: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008048fec
_n51_wifi_core_code_fffffff008048fec:
// 0xfffffff008048fec: add x1, x1, #0xa28
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #281
.globl _n51_wifi_core_code_fffffff008048ff0
_n51_wifi_core_code_fffffff008048ff0:
// 0xfffffff008048ff0: mov w2, #0x12
mov w2, #0x12
.globl _n51_wifi_core_code_fffffff008048ff4
_n51_wifi_core_code_fffffff008048ff4:
// 0xfffffff008048ff4: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008048ff8
_n51_wifi_core_code_fffffff008048ff8:
// 0xfffffff008048ff8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008048ffc
_n51_wifi_core_code_fffffff008048ffc:
// 0xfffffff008048ffc: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049000
_n51_wifi_core_code_fffffff008049000:
// 0xfffffff008049000: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008049004
_n51_wifi_core_code_fffffff008049004:
// 0xfffffff008049004: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff008049008
_n51_wifi_core_code_fffffff008049008:
// 0xfffffff008049008: cbz w8, #0xfffffff0080492b8
cbz w8, _n51_wifi_core_code_fffffff0080492b8
.globl _n51_wifi_core_code_fffffff00804900c
_n51_wifi_core_code_fffffff00804900c:
// 0xfffffff00804900c: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff008049010
_n51_wifi_core_code_fffffff008049010:
// 0xfffffff008049010: b.lt #0xfffffff00804901c
b.lt _n51_wifi_core_code_fffffff00804901c
.globl _n51_wifi_core_code_fffffff008049014
_n51_wifi_core_code_fffffff008049014:
// 0xfffffff008049014: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff008049018
_n51_wifi_core_code_fffffff008049018:
// 0xfffffff008049018: tbnz w8, #7, #0xfffffff00804a250
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a250
.globl _n51_wifi_core_code_fffffff00804901c
_n51_wifi_core_code_fffffff00804901c:
// 0xfffffff00804901c: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008049020
_n51_wifi_core_code_fffffff008049020:
// 0xfffffff008049020: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008049024
_n51_wifi_core_code_fffffff008049024:
// 0xfffffff008049024: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049028
_n51_wifi_core_code_fffffff008049028:
// 0xfffffff008049028: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00804902c
_n51_wifi_core_code_fffffff00804902c:
// 0xfffffff00804902c: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049030
_n51_wifi_core_code_fffffff008049030:
// 0xfffffff008049030: mov w5, #0x12
mov w5, #0x12
.globl _n51_wifi_core_code_fffffff008049034
_n51_wifi_core_code_fffffff008049034:
// 0xfffffff008049034: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049038
_n51_wifi_core_code_fffffff008049038:
// 0xfffffff008049038: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff00804903c
_n51_wifi_core_code_fffffff00804903c:
// 0xfffffff00804903c: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049040
_n51_wifi_core_code_fffffff008049040:
// 0xfffffff008049040: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049044
_n51_wifi_core_code_fffffff008049044:
// 0xfffffff008049044: ldrh w8, [x22]
ldrh w8, [x22]
.globl _n51_wifi_core_code_fffffff008049048
_n51_wifi_core_code_fffffff008049048:
// 0xfffffff008049048: strh w8, [x19, #0x1c]
strh w8, [x19, #0x1c]
.globl _n51_wifi_core_code_fffffff00804904c
_n51_wifi_core_code_fffffff00804904c:
// 0xfffffff00804904c: ldrh w8, [x22, #2]
ldrh w8, [x22, #2]
.globl _n51_wifi_core_code_fffffff008049050
_n51_wifi_core_code_fffffff008049050:
// 0xfffffff008049050: strh w8, [x19, #0x1e]
strh w8, [x19, #0x1e]
.globl _n51_wifi_core_code_fffffff008049054
_n51_wifi_core_code_fffffff008049054:
// 0xfffffff008049054: ldrh w8, [x22, #4]
ldrh w8, [x22, #4]
.globl _n51_wifi_core_code_fffffff008049058
_n51_wifi_core_code_fffffff008049058:
// 0xfffffff008049058: strh w8, [x19, #0x20]
strh w8, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804905c
_n51_wifi_core_code_fffffff00804905c:
// 0xfffffff00804905c: ldrh w8, [x22, #6]
ldrh w8, [x22, #6]
.globl _n51_wifi_core_code_fffffff008049060
_n51_wifi_core_code_fffffff008049060:
// 0xfffffff008049060: strh w8, [x19, #0x22]
strh w8, [x19, #0x22]
.globl _n51_wifi_core_code_fffffff008049064
_n51_wifi_core_code_fffffff008049064:
// 0xfffffff008049064: ldrh w8, [x22, #8]
ldrh w8, [x22, #8]
.globl _n51_wifi_core_code_fffffff008049068
_n51_wifi_core_code_fffffff008049068:
// 0xfffffff008049068: strh w8, [x19, #0x24]
strh w8, [x19, #0x24]
.globl _n51_wifi_core_code_fffffff00804906c
_n51_wifi_core_code_fffffff00804906c:
// 0xfffffff00804906c: ldrh w8, [x22, #0xa]
ldrh w8, [x22, #0xa]
.globl _n51_wifi_core_code_fffffff008049070
_n51_wifi_core_code_fffffff008049070:
// 0xfffffff008049070: strh w8, [x19, #0x26]
strh w8, [x19, #0x26]
.globl _n51_wifi_core_code_fffffff008049074
_n51_wifi_core_code_fffffff008049074:
// 0xfffffff008049074: ldrh w8, [x22, #0xc]
ldrh w8, [x22, #0xc]
.globl _n51_wifi_core_code_fffffff008049078
_n51_wifi_core_code_fffffff008049078:
// 0xfffffff008049078: strh w8, [x19, #0x28]
strh w8, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff00804907c
_n51_wifi_core_code_fffffff00804907c:
// 0xfffffff00804907c: ldrh w8, [x22, #0xe]
ldrh w8, [x22, #0xe]
.globl _n51_wifi_core_code_fffffff008049080
_n51_wifi_core_code_fffffff008049080:
// 0xfffffff008049080: strh w8, [x19, #0x2a]
strh w8, [x19, #0x2a]
.globl _n51_wifi_core_code_fffffff008049084
_n51_wifi_core_code_fffffff008049084:
// 0xfffffff008049084: ldrh w8, [x22, #0x10]
ldrh w8, [x22, #0x10]
.globl _n51_wifi_core_code_fffffff008049088
_n51_wifi_core_code_fffffff008049088:
// 0xfffffff008049088: strh w8, [x19, #0x2c]
strh w8, [x19, #0x2c]
.globl _n51_wifi_core_code_fffffff00804908c
_n51_wifi_core_code_fffffff00804908c:
// 0xfffffff00804908c: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008049090
_n51_wifi_core_code_fffffff008049090:
// 0xfffffff008049090: orr w8, w8, #2
orr w8, w8, #2
.globl _n51_wifi_core_code_fffffff008049094
_n51_wifi_core_code_fffffff008049094:
// 0xfffffff008049094: b #0xfffffff008049380
b _n51_wifi_core_code_fffffff008049380
.globl _n51_wifi_core_code_fffffff008049098
_n51_wifi_core_code_fffffff008049098:
// 0xfffffff008049098: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804909c
_n51_wifi_core_code_fffffff00804909c:
// 0xfffffff00804909c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080490a0
_n51_wifi_core_code_fffffff0080490a0:
// 0xfffffff0080490a0: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080490a4
_n51_wifi_core_code_fffffff0080490a4:
// 0xfffffff0080490a4: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff0080490a8
_n51_wifi_core_code_fffffff0080490a8:
// 0xfffffff0080490a8: b.lt #0xfffffff008049384
b.lt _n51_wifi_core_code_fffffff008049384
.globl _n51_wifi_core_code_fffffff0080490ac
_n51_wifi_core_code_fffffff0080490ac:
// 0xfffffff0080490ac: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff0080490b0
_n51_wifi_core_code_fffffff0080490b0:
// 0xfffffff0080490b0: tbz w8, #7, #0xfffffff008049384
tbz w8, #7, _n51_wifi_core_code_fffffff008049384
.globl _n51_wifi_core_code_fffffff0080490b4
_n51_wifi_core_code_fffffff0080490b4:
// 0xfffffff0080490b4: mov w8, #0x3b5
mov w8, #0x3b5
.globl _n51_wifi_core_code_fffffff0080490b8
_n51_wifi_core_code_fffffff0080490b8:
// 0xfffffff0080490b8: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080490bc
_n51_wifi_core_code_fffffff0080490bc:
// 0xfffffff0080490bc: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080490c0
_n51_wifi_core_code_fffffff0080490c0:
// 0xfffffff0080490c0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080490c4
_n51_wifi_core_code_fffffff0080490c4:
// 0xfffffff0080490c4: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff0080490c8
_n51_wifi_core_code_fffffff0080490c8:
// 0xfffffff0080490c8: add x2, x2, #0x19
adrp x2, L_n51_provision_string_fffffff007254019@PAGE
add x2, x2, L_n51_provision_string_fffffff007254019@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080490cc
_n51_wifi_core_code_fffffff0080490cc:
// 0xfffffff0080490cc: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff0080490d0
_n51_wifi_core_code_fffffff0080490d0:
// 0xfffffff0080490d0: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff0080490d4
_n51_wifi_core_code_fffffff0080490d4:
// 0xfffffff0080490d4: b #0xfffffff008049384
b _n51_wifi_core_code_fffffff008049384
.globl _n51_wifi_core_code_fffffff0080490d8
_n51_wifi_core_code_fffffff0080490d8:
// 0xfffffff0080490d8: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080490dc
_n51_wifi_core_code_fffffff0080490dc:
// 0xfffffff0080490dc: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff0080490e0
_n51_wifi_core_code_fffffff0080490e0:
// 0xfffffff0080490e0: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080490e4
_n51_wifi_core_code_fffffff0080490e4:
// 0xfffffff0080490e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080490e8
_n51_wifi_core_code_fffffff0080490e8:
// 0xfffffff0080490e8: cmp w0, #0x24
cmp w0, #0x24
.globl _n51_wifi_core_code_fffffff0080490ec
_n51_wifi_core_code_fffffff0080490ec:
// 0xfffffff0080490ec: b.ne #0xfffffff008049204
b.ne _n51_wifi_core_code_fffffff008049204
.globl _n51_wifi_core_code_fffffff0080490f0
_n51_wifi_core_code_fffffff0080490f0:
// 0xfffffff0080490f0: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080490f4
_n51_wifi_core_code_fffffff0080490f4:
// 0xfffffff0080490f4: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff0080490f8
_n51_wifi_core_code_fffffff0080490f8:
// 0xfffffff0080490f8: mov w2, #0x24
mov w2, #0x24
.globl _n51_wifi_core_code_fffffff0080490fc
_n51_wifi_core_code_fffffff0080490fc:
// 0xfffffff0080490fc: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008049100
_n51_wifi_core_code_fffffff008049100:
// 0xfffffff008049100: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049104
_n51_wifi_core_code_fffffff008049104:
// 0xfffffff008049104: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049108
_n51_wifi_core_code_fffffff008049108:
// 0xfffffff008049108: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff00804910c
_n51_wifi_core_code_fffffff00804910c:
// 0xfffffff00804910c: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008049110
_n51_wifi_core_code_fffffff008049110:
// 0xfffffff008049110: add x1, x1, #0xa40
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #305
.globl _n51_wifi_core_code_fffffff008049114
_n51_wifi_core_code_fffffff008049114:
// 0xfffffff008049114: mov w2, #0x24
mov w2, #0x24
.globl _n51_wifi_core_code_fffffff008049118
_n51_wifi_core_code_fffffff008049118:
// 0xfffffff008049118: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804911c
_n51_wifi_core_code_fffffff00804911c:
// 0xfffffff00804911c: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008049120
_n51_wifi_core_code_fffffff008049120:
// 0xfffffff008049120: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049124
_n51_wifi_core_code_fffffff008049124:
// 0xfffffff008049124: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008049128
_n51_wifi_core_code_fffffff008049128:
// 0xfffffff008049128: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804912c
_n51_wifi_core_code_fffffff00804912c:
// 0xfffffff00804912c: cbz w8, #0xfffffff008049f70
cbz w8, _n51_wifi_core_code_fffffff008049f70
.globl _n51_wifi_core_code_fffffff008049130
_n51_wifi_core_code_fffffff008049130:
// 0xfffffff008049130: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff008049134
_n51_wifi_core_code_fffffff008049134:
// 0xfffffff008049134: b.lt #0xfffffff008049140
b.lt _n51_wifi_core_code_fffffff008049140
.globl _n51_wifi_core_code_fffffff008049138
_n51_wifi_core_code_fffffff008049138:
// 0xfffffff008049138: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff00804913c
_n51_wifi_core_code_fffffff00804913c:
// 0xfffffff00804913c: tbnz w8, #7, #0xfffffff00804a338
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a338
.globl _n51_wifi_core_code_fffffff008049140
_n51_wifi_core_code_fffffff008049140:
// 0xfffffff008049140: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008049144
_n51_wifi_core_code_fffffff008049144:
// 0xfffffff008049144: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008049148
_n51_wifi_core_code_fffffff008049148:
// 0xfffffff008049148: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804914c
_n51_wifi_core_code_fffffff00804914c:
// 0xfffffff00804914c: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008049150
_n51_wifi_core_code_fffffff008049150:
// 0xfffffff008049150: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049154
_n51_wifi_core_code_fffffff008049154:
// 0xfffffff008049154: mov w5, #0x24
mov w5, #0x24
.globl _n51_wifi_core_code_fffffff008049158
_n51_wifi_core_code_fffffff008049158:
// 0xfffffff008049158: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff00804915c
_n51_wifi_core_code_fffffff00804915c:
// 0xfffffff00804915c: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff008049160
_n51_wifi_core_code_fffffff008049160:
// 0xfffffff008049160: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049164
_n51_wifi_core_code_fffffff008049164:
// 0xfffffff008049164: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049168
_n51_wifi_core_code_fffffff008049168:
// 0xfffffff008049168: ldrh w8, [x22]
ldrh w8, [x22]
.globl _n51_wifi_core_code_fffffff00804916c
_n51_wifi_core_code_fffffff00804916c:
// 0xfffffff00804916c: strh w8, [x19, #0x52]
strh w8, [x19, #0x52]
.globl _n51_wifi_core_code_fffffff008049170
_n51_wifi_core_code_fffffff008049170:
// 0xfffffff008049170: ldrh w8, [x22, #2]
ldrh w8, [x22, #2]
.globl _n51_wifi_core_code_fffffff008049174
_n51_wifi_core_code_fffffff008049174:
// 0xfffffff008049174: strh w8, [x19, #0x54]
strh w8, [x19, #0x54]
.globl _n51_wifi_core_code_fffffff008049178
_n51_wifi_core_code_fffffff008049178:
// 0xfffffff008049178: ldrh w8, [x22, #4]
ldrh w8, [x22, #4]
.globl _n51_wifi_core_code_fffffff00804917c
_n51_wifi_core_code_fffffff00804917c:
// 0xfffffff00804917c: strh w8, [x19, #0x56]
strh w8, [x19, #0x56]
.globl _n51_wifi_core_code_fffffff008049180
_n51_wifi_core_code_fffffff008049180:
// 0xfffffff008049180: ldrh w8, [x22, #6]
ldrh w8, [x22, #6]
.globl _n51_wifi_core_code_fffffff008049184
_n51_wifi_core_code_fffffff008049184:
// 0xfffffff008049184: strh w8, [x19, #0x58]
strh w8, [x19, #0x58]
.globl _n51_wifi_core_code_fffffff008049188
_n51_wifi_core_code_fffffff008049188:
// 0xfffffff008049188: ldrh w8, [x22, #8]
ldrh w8, [x22, #8]
.globl _n51_wifi_core_code_fffffff00804918c
_n51_wifi_core_code_fffffff00804918c:
// 0xfffffff00804918c: strh w8, [x19, #0x5a]
strh w8, [x19, #0x5a]
.globl _n51_wifi_core_code_fffffff008049190
_n51_wifi_core_code_fffffff008049190:
// 0xfffffff008049190: ldrh w8, [x22, #0xa]
ldrh w8, [x22, #0xa]
.globl _n51_wifi_core_code_fffffff008049194
_n51_wifi_core_code_fffffff008049194:
// 0xfffffff008049194: strh w8, [x19, #0x5c]
strh w8, [x19, #0x5c]
.globl _n51_wifi_core_code_fffffff008049198
_n51_wifi_core_code_fffffff008049198:
// 0xfffffff008049198: ldrh w8, [x22, #0xc]
ldrh w8, [x22, #0xc]
.globl _n51_wifi_core_code_fffffff00804919c
_n51_wifi_core_code_fffffff00804919c:
// 0xfffffff00804919c: strh w8, [x19, #0x5e]
strh w8, [x19, #0x5e]
.globl _n51_wifi_core_code_fffffff0080491a0
_n51_wifi_core_code_fffffff0080491a0:
// 0xfffffff0080491a0: ldrh w8, [x22, #0xe]
ldrh w8, [x22, #0xe]
.globl _n51_wifi_core_code_fffffff0080491a4
_n51_wifi_core_code_fffffff0080491a4:
// 0xfffffff0080491a4: strh w8, [x19, #0x60]
strh w8, [x19, #0x60]
.globl _n51_wifi_core_code_fffffff0080491a8
_n51_wifi_core_code_fffffff0080491a8:
// 0xfffffff0080491a8: ldrh w8, [x22, #0x10]
ldrh w8, [x22, #0x10]
.globl _n51_wifi_core_code_fffffff0080491ac
_n51_wifi_core_code_fffffff0080491ac:
// 0xfffffff0080491ac: strh w8, [x19, #0x62]
strh w8, [x19, #0x62]
.globl _n51_wifi_core_code_fffffff0080491b0
_n51_wifi_core_code_fffffff0080491b0:
// 0xfffffff0080491b0: ldrh w8, [x22, #0x12]
ldrh w8, [x22, #0x12]
.globl _n51_wifi_core_code_fffffff0080491b4
_n51_wifi_core_code_fffffff0080491b4:
// 0xfffffff0080491b4: strh w8, [x19, #0x64]
strh w8, [x19, #0x64]
.globl _n51_wifi_core_code_fffffff0080491b8
_n51_wifi_core_code_fffffff0080491b8:
// 0xfffffff0080491b8: ldrh w8, [x22, #0x14]
ldrh w8, [x22, #0x14]
.globl _n51_wifi_core_code_fffffff0080491bc
_n51_wifi_core_code_fffffff0080491bc:
// 0xfffffff0080491bc: strh w8, [x19, #0x66]
strh w8, [x19, #0x66]
.globl _n51_wifi_core_code_fffffff0080491c0
_n51_wifi_core_code_fffffff0080491c0:
// 0xfffffff0080491c0: ldrh w8, [x22, #0x16]
ldrh w8, [x22, #0x16]
.globl _n51_wifi_core_code_fffffff0080491c4
_n51_wifi_core_code_fffffff0080491c4:
// 0xfffffff0080491c4: strh w8, [x19, #0x68]
strh w8, [x19, #0x68]
.globl _n51_wifi_core_code_fffffff0080491c8
_n51_wifi_core_code_fffffff0080491c8:
// 0xfffffff0080491c8: ldrh w8, [x22, #0x18]
ldrh w8, [x22, #0x18]
.globl _n51_wifi_core_code_fffffff0080491cc
_n51_wifi_core_code_fffffff0080491cc:
// 0xfffffff0080491cc: strh w8, [x19, #0x6a]
strh w8, [x19, #0x6a]
.globl _n51_wifi_core_code_fffffff0080491d0
_n51_wifi_core_code_fffffff0080491d0:
// 0xfffffff0080491d0: ldrh w8, [x22, #0x1a]
ldrh w8, [x22, #0x1a]
.globl _n51_wifi_core_code_fffffff0080491d4
_n51_wifi_core_code_fffffff0080491d4:
// 0xfffffff0080491d4: strh w8, [x19, #0x6c]
strh w8, [x19, #0x6c]
.globl _n51_wifi_core_code_fffffff0080491d8
_n51_wifi_core_code_fffffff0080491d8:
// 0xfffffff0080491d8: ldrh w8, [x22, #0x1c]
ldrh w8, [x22, #0x1c]
.globl _n51_wifi_core_code_fffffff0080491dc
_n51_wifi_core_code_fffffff0080491dc:
// 0xfffffff0080491dc: strh w8, [x19, #0x6e]
strh w8, [x19, #0x6e]
.globl _n51_wifi_core_code_fffffff0080491e0
_n51_wifi_core_code_fffffff0080491e0:
// 0xfffffff0080491e0: ldrh w8, [x22, #0x1e]
ldrh w8, [x22, #0x1e]
.globl _n51_wifi_core_code_fffffff0080491e4
_n51_wifi_core_code_fffffff0080491e4:
// 0xfffffff0080491e4: strh w8, [x19, #0x70]
strh w8, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff0080491e8
_n51_wifi_core_code_fffffff0080491e8:
// 0xfffffff0080491e8: ldrh w8, [x22, #0x20]
ldrh w8, [x22, #0x20]
.globl _n51_wifi_core_code_fffffff0080491ec
_n51_wifi_core_code_fffffff0080491ec:
// 0xfffffff0080491ec: strh w8, [x19, #0x72]
strh w8, [x19, #0x72]
.globl _n51_wifi_core_code_fffffff0080491f0
_n51_wifi_core_code_fffffff0080491f0:
// 0xfffffff0080491f0: ldrh w8, [x22, #0x22]
ldrh w8, [x22, #0x22]
.globl _n51_wifi_core_code_fffffff0080491f4
_n51_wifi_core_code_fffffff0080491f4:
// 0xfffffff0080491f4: strh w8, [x19, #0x74]
strh w8, [x19, #0x74]
.globl _n51_wifi_core_code_fffffff0080491f8
_n51_wifi_core_code_fffffff0080491f8:
// 0xfffffff0080491f8: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff0080491fc
_n51_wifi_core_code_fffffff0080491fc:
// 0xfffffff0080491fc: orr w8, w8, #0x10
orr w8, w8, #0x10
.globl _n51_wifi_core_code_fffffff008049200
_n51_wifi_core_code_fffffff008049200:
// 0xfffffff008049200: b #0xfffffff008049380
b _n51_wifi_core_code_fffffff008049380
.globl _n51_wifi_core_code_fffffff008049204
_n51_wifi_core_code_fffffff008049204:
// 0xfffffff008049204: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049208
_n51_wifi_core_code_fffffff008049208:
// 0xfffffff008049208: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00804920c
_n51_wifi_core_code_fffffff00804920c:
// 0xfffffff00804920c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049210
_n51_wifi_core_code_fffffff008049210:
// 0xfffffff008049210: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049214
_n51_wifi_core_code_fffffff008049214:
// 0xfffffff008049214: cmp w0, #0x30
cmp w0, #0x30
.globl _n51_wifi_core_code_fffffff008049218
_n51_wifi_core_code_fffffff008049218:
// 0xfffffff008049218: b.ne #0xfffffff0080492dc
b.ne _n51_wifi_core_code_fffffff0080492dc
.globl _n51_wifi_core_code_fffffff00804921c
_n51_wifi_core_code_fffffff00804921c:
// 0xfffffff00804921c: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049220
_n51_wifi_core_code_fffffff008049220:
// 0xfffffff008049220: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008049224
_n51_wifi_core_code_fffffff008049224:
// 0xfffffff008049224: mov w2, #0x30
mov w2, #0x30
.globl _n51_wifi_core_code_fffffff008049228
_n51_wifi_core_code_fffffff008049228:
// 0xfffffff008049228: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00804922c
_n51_wifi_core_code_fffffff00804922c:
// 0xfffffff00804922c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049230
_n51_wifi_core_code_fffffff008049230:
// 0xfffffff008049230: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049234
_n51_wifi_core_code_fffffff008049234:
// 0xfffffff008049234: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008049238
_n51_wifi_core_code_fffffff008049238:
// 0xfffffff008049238: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804923c
_n51_wifi_core_code_fffffff00804923c:
// 0xfffffff00804923c: add x1, x1, #0xa7c
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #365
.globl _n51_wifi_core_code_fffffff008049240
_n51_wifi_core_code_fffffff008049240:
// 0xfffffff008049240: mov w2, #0x30
mov w2, #0x30
.globl _n51_wifi_core_code_fffffff008049244
_n51_wifi_core_code_fffffff008049244:
// 0xfffffff008049244: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008049248
_n51_wifi_core_code_fffffff008049248:
// 0xfffffff008049248: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00804924c
_n51_wifi_core_code_fffffff00804924c:
// 0xfffffff00804924c: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049250
_n51_wifi_core_code_fffffff008049250:
// 0xfffffff008049250: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008049254
_n51_wifi_core_code_fffffff008049254:
// 0xfffffff008049254: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff008049258
_n51_wifi_core_code_fffffff008049258:
// 0xfffffff008049258: cbz w8, #0xfffffff00804a0a8
cbz w8, _n51_wifi_core_code_fffffff00804a0a8
.globl _n51_wifi_core_code_fffffff00804925c
_n51_wifi_core_code_fffffff00804925c:
// 0xfffffff00804925c: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff008049260
_n51_wifi_core_code_fffffff008049260:
// 0xfffffff008049260: b.lt #0xfffffff00804926c
b.lt _n51_wifi_core_code_fffffff00804926c
.globl _n51_wifi_core_code_fffffff008049264
_n51_wifi_core_code_fffffff008049264:
// 0xfffffff008049264: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff008049268
_n51_wifi_core_code_fffffff008049268:
// 0xfffffff008049268: tbnz w8, #7, #0xfffffff00804a388
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a388
.globl _n51_wifi_core_code_fffffff00804926c
_n51_wifi_core_code_fffffff00804926c:
// 0xfffffff00804926c: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008049270
_n51_wifi_core_code_fffffff008049270:
// 0xfffffff008049270: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008049274
_n51_wifi_core_code_fffffff008049274:
// 0xfffffff008049274: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049278
_n51_wifi_core_code_fffffff008049278:
// 0xfffffff008049278: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00804927c
_n51_wifi_core_code_fffffff00804927c:
// 0xfffffff00804927c: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049280
_n51_wifi_core_code_fffffff008049280:
// 0xfffffff008049280: mov w5, #0x30
mov w5, #0x30
.globl _n51_wifi_core_code_fffffff008049284
_n51_wifi_core_code_fffffff008049284:
// 0xfffffff008049284: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049288
_n51_wifi_core_code_fffffff008049288:
// 0xfffffff008049288: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff00804928c
_n51_wifi_core_code_fffffff00804928c:
// 0xfffffff00804928c: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049290
_n51_wifi_core_code_fffffff008049290:
// 0xfffffff008049290: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049294
_n51_wifi_core_code_fffffff008049294:
// 0xfffffff008049294: add x0, x19, #0x76
add x0, x19, #0x76
.globl _n51_wifi_core_code_fffffff008049298
_n51_wifi_core_code_fffffff008049298:
// 0xfffffff008049298: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00804929c
_n51_wifi_core_code_fffffff00804929c:
// 0xfffffff00804929c: bl #0xfffffff00804ab6c
bl _n51_wifi_core_code_fffffff00804ab6c
.globl _n51_wifi_core_code_fffffff0080492a0
_n51_wifi_core_code_fffffff0080492a0:
// 0xfffffff0080492a0: add x0, x19, #0x8e
add x0, x19, #0x8e
.globl _n51_wifi_core_code_fffffff0080492a4
_n51_wifi_core_code_fffffff0080492a4:
// 0xfffffff0080492a4: add x1, x22, #0x18
add x1, x22, #0x18
.globl _n51_wifi_core_code_fffffff0080492a8
_n51_wifi_core_code_fffffff0080492a8:
// 0xfffffff0080492a8: bl #0xfffffff00804ab6c
bl _n51_wifi_core_code_fffffff00804ab6c
.globl _n51_wifi_core_code_fffffff0080492ac
_n51_wifi_core_code_fffffff0080492ac:
// 0xfffffff0080492ac: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff0080492b0
_n51_wifi_core_code_fffffff0080492b0:
// 0xfffffff0080492b0: orr w8, w8, #0x20
orr w8, w8, #0x20
.globl _n51_wifi_core_code_fffffff0080492b4
_n51_wifi_core_code_fffffff0080492b4:
// 0xfffffff0080492b4: b #0xfffffff008049380
b _n51_wifi_core_code_fffffff008049380
.globl _n51_wifi_core_code_fffffff0080492b8
_n51_wifi_core_code_fffffff0080492b8:
// 0xfffffff0080492b8: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff0080492bc
_n51_wifi_core_code_fffffff0080492bc:
// 0xfffffff0080492bc: b.lt #0xfffffff008049384
b.lt _n51_wifi_core_code_fffffff008049384
.globl _n51_wifi_core_code_fffffff0080492c0
_n51_wifi_core_code_fffffff0080492c0:
// 0xfffffff0080492c0: mov w8, #0x379
mov w8, #0x379
.globl _n51_wifi_core_code_fffffff0080492c4
_n51_wifi_core_code_fffffff0080492c4:
// 0xfffffff0080492c4: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080492c8
_n51_wifi_core_code_fffffff0080492c8:
// 0xfffffff0080492c8: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080492cc
_n51_wifi_core_code_fffffff0080492cc:
// 0xfffffff0080492cc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080492d0
_n51_wifi_core_code_fffffff0080492d0:
// 0xfffffff0080492d0: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff0080492d4
_n51_wifi_core_code_fffffff0080492d4:
// 0xfffffff0080492d4: add x1, x1, #0xe68
adrp x1, L_n51_provision_string_fffffff007253e68@PAGE
add x1, x1, L_n51_provision_string_fffffff007253e68@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080492d8
_n51_wifi_core_code_fffffff0080492d8:
// 0xfffffff0080492d8: b #0xfffffff00804a120
b _n51_wifi_core_code_fffffff00804a120
.globl _n51_wifi_core_code_fffffff0080492dc
_n51_wifi_core_code_fffffff0080492dc:
// 0xfffffff0080492dc: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080492e0
_n51_wifi_core_code_fffffff0080492e0:
// 0xfffffff0080492e0: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff0080492e4
_n51_wifi_core_code_fffffff0080492e4:
// 0xfffffff0080492e4: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080492e8
_n51_wifi_core_code_fffffff0080492e8:
// 0xfffffff0080492e8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080492ec
_n51_wifi_core_code_fffffff0080492ec:
// 0xfffffff0080492ec: cmp w0, #0x18
cmp w0, #0x18
.globl _n51_wifi_core_code_fffffff0080492f0
_n51_wifi_core_code_fffffff0080492f0:
// 0xfffffff0080492f0: b.ne #0xfffffff00804a018
b.ne _n51_wifi_core_code_fffffff00804a018
.globl _n51_wifi_core_code_fffffff0080492f4
_n51_wifi_core_code_fffffff0080492f4:
// 0xfffffff0080492f4: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080492f8
_n51_wifi_core_code_fffffff0080492f8:
// 0xfffffff0080492f8: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff0080492fc
_n51_wifi_core_code_fffffff0080492fc:
// 0xfffffff0080492fc: mov w2, #0x18
mov w2, #0x18
.globl _n51_wifi_core_code_fffffff008049300
_n51_wifi_core_code_fffffff008049300:
// 0xfffffff008049300: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008049304
_n51_wifi_core_code_fffffff008049304:
// 0xfffffff008049304: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049308
_n51_wifi_core_code_fffffff008049308:
// 0xfffffff008049308: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804930c
_n51_wifi_core_code_fffffff00804930c:
// 0xfffffff00804930c: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008049310
_n51_wifi_core_code_fffffff008049310:
// 0xfffffff008049310: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008049314
_n51_wifi_core_code_fffffff008049314:
// 0xfffffff008049314: add x1, x1, #0xa64
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #341
.globl _n51_wifi_core_code_fffffff008049318
_n51_wifi_core_code_fffffff008049318:
// 0xfffffff008049318: mov w2, #0x18
mov w2, #0x18
.globl _n51_wifi_core_code_fffffff00804931c
_n51_wifi_core_code_fffffff00804931c:
// 0xfffffff00804931c: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008049320
_n51_wifi_core_code_fffffff008049320:
// 0xfffffff008049320: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008049324
_n51_wifi_core_code_fffffff008049324:
// 0xfffffff008049324: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049328
_n51_wifi_core_code_fffffff008049328:
// 0xfffffff008049328: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804932c
_n51_wifi_core_code_fffffff00804932c:
// 0xfffffff00804932c: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff008049330
_n51_wifi_core_code_fffffff008049330:
// 0xfffffff008049330: cbz w8, #0xfffffff00804a100
cbz w8, _n51_wifi_core_code_fffffff00804a100
.globl _n51_wifi_core_code_fffffff008049334
_n51_wifi_core_code_fffffff008049334:
// 0xfffffff008049334: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff008049338
_n51_wifi_core_code_fffffff008049338:
// 0xfffffff008049338: b.lt #0xfffffff008049344
b.lt _n51_wifi_core_code_fffffff008049344
.globl _n51_wifi_core_code_fffffff00804933c
_n51_wifi_core_code_fffffff00804933c:
// 0xfffffff00804933c: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff008049340
_n51_wifi_core_code_fffffff008049340:
// 0xfffffff008049340: tbnz w8, #7, #0xfffffff00804a3b0
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a3b0
.globl _n51_wifi_core_code_fffffff008049344
_n51_wifi_core_code_fffffff008049344:
// 0xfffffff008049344: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008049348
_n51_wifi_core_code_fffffff008049348:
// 0xfffffff008049348: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff00804934c
_n51_wifi_core_code_fffffff00804934c:
// 0xfffffff00804934c: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049350
_n51_wifi_core_code_fffffff008049350:
// 0xfffffff008049350: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008049354
_n51_wifi_core_code_fffffff008049354:
// 0xfffffff008049354: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049358
_n51_wifi_core_code_fffffff008049358:
// 0xfffffff008049358: mov w5, #0x18
mov w5, #0x18
.globl _n51_wifi_core_code_fffffff00804935c
_n51_wifi_core_code_fffffff00804935c:
// 0xfffffff00804935c: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049360
_n51_wifi_core_code_fffffff008049360:
// 0xfffffff008049360: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff008049364
_n51_wifi_core_code_fffffff008049364:
// 0xfffffff008049364: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049368
_n51_wifi_core_code_fffffff008049368:
// 0xfffffff008049368: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff00804936c
_n51_wifi_core_code_fffffff00804936c:
// 0xfffffff00804936c: add x0, x19, #0x2e
add x0, x19, #0x2e
.globl _n51_wifi_core_code_fffffff008049370
_n51_wifi_core_code_fffffff008049370:
// 0xfffffff008049370: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008049374
_n51_wifi_core_code_fffffff008049374:
// 0xfffffff008049374: bl #0xfffffff00804ab6c
bl _n51_wifi_core_code_fffffff00804ab6c
.globl _n51_wifi_core_code_fffffff008049378
_n51_wifi_core_code_fffffff008049378:
// 0xfffffff008049378: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff00804937c
_n51_wifi_core_code_fffffff00804937c:
// 0xfffffff00804937c: orr w8, w8, #4
orr w8, w8, #4
.globl _n51_wifi_core_code_fffffff008049380
_n51_wifi_core_code_fffffff008049380:
// 0xfffffff008049380: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff008049384
_n51_wifi_core_code_fffffff008049384:
// 0xfffffff008049384: ldr x0, [x20, #0x28]
ldr x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008049388
_n51_wifi_core_code_fffffff008049388:
// 0xfffffff008049388: ldr x2, [x24]
ldr x2, [x24]
.globl _n51_wifi_core_code_fffffff00804938c
_n51_wifi_core_code_fffffff00804938c:
// 0xfffffff00804938c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008049390
_n51_wifi_core_code_fffffff008049390:
// 0xfffffff008049390: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff008049394
_n51_wifi_core_code_fffffff008049394:
// 0xfffffff008049394: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049398
_n51_wifi_core_code_fffffff008049398:
// 0xfffffff008049398: add x1, x1, #0x51
adrp x1, L_n51_provision_string_fffffff007254051@PAGE
add x1, x1, L_n51_provision_string_fffffff007254051@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804939c
_n51_wifi_core_code_fffffff00804939c:
// 0xfffffff00804939c: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff0080493a0
_n51_wifi_core_code_fffffff0080493a0:
// 0xfffffff0080493a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080493a4
_n51_wifi_core_code_fffffff0080493a4:
// 0xfffffff0080493a4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080493a8
_n51_wifi_core_code_fffffff0080493a8:
// 0xfffffff0080493a8: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff0080493ac
_n51_wifi_core_code_fffffff0080493ac:
// 0xfffffff0080493ac: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff0080493b0
_n51_wifi_core_code_fffffff0080493b0:
// 0xfffffff0080493b0: cbnz x0, #0xfffffff0080493e4
cbnz x0, _n51_wifi_core_code_fffffff0080493e4
.globl _n51_wifi_core_code_fffffff0080493b4
_n51_wifi_core_code_fffffff0080493b4:
// 0xfffffff0080493b4: ldr x0, [x20, #0x28]
ldr x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff0080493b8
_n51_wifi_core_code_fffffff0080493b8:
// 0xfffffff0080493b8: ldr x2, [x24]
ldr x2, [x24]
.globl _n51_wifi_core_code_fffffff0080493bc
_n51_wifi_core_code_fffffff0080493bc:
// 0xfffffff0080493bc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080493c0
_n51_wifi_core_code_fffffff0080493c0:
// 0xfffffff0080493c0: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff0080493c4
_n51_wifi_core_code_fffffff0080493c4:
// 0xfffffff0080493c4: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff0080493c8
_n51_wifi_core_code_fffffff0080493c8:
// 0xfffffff0080493c8: add x1, x1, #0x64
adrp x1, L_n51_provision_string_fffffff007254064@PAGE
add x1, x1, L_n51_provision_string_fffffff007254064@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080493cc
_n51_wifi_core_code_fffffff0080493cc:
// 0xfffffff0080493cc: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff0080493d0
_n51_wifi_core_code_fffffff0080493d0:
// 0xfffffff0080493d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080493d4
_n51_wifi_core_code_fffffff0080493d4:
// 0xfffffff0080493d4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080493d8
_n51_wifi_core_code_fffffff0080493d8:
// 0xfffffff0080493d8: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff0080493dc
_n51_wifi_core_code_fffffff0080493dc:
// 0xfffffff0080493dc: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff0080493e0
_n51_wifi_core_code_fffffff0080493e0:
// 0xfffffff0080493e0: cbz x0, #0xfffffff008049868
cbz x0, _n51_wifi_core_code_fffffff008049868
.globl _n51_wifi_core_code_fffffff0080493e4
_n51_wifi_core_code_fffffff0080493e4:
// 0xfffffff0080493e4: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080493e8
_n51_wifi_core_code_fffffff0080493e8:
// 0xfffffff0080493e8: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff0080493ec
_n51_wifi_core_code_fffffff0080493ec:
// 0xfffffff0080493ec: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080493f0
_n51_wifi_core_code_fffffff0080493f0:
// 0xfffffff0080493f0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080493f4
_n51_wifi_core_code_fffffff0080493f4:
// 0xfffffff0080493f4: cmp w0, #0x1b
cmp w0, #0x1b
.globl _n51_wifi_core_code_fffffff0080493f8
_n51_wifi_core_code_fffffff0080493f8:
// 0xfffffff0080493f8: b.ne #0xfffffff008049558
b.ne _n51_wifi_core_code_fffffff008049558
.globl _n51_wifi_core_code_fffffff0080493fc
_n51_wifi_core_code_fffffff0080493fc:
// 0xfffffff0080493fc: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049400
_n51_wifi_core_code_fffffff008049400:
// 0xfffffff008049400: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008049404
_n51_wifi_core_code_fffffff008049404:
// 0xfffffff008049404: mov w2, #0x1b
mov w2, #0x1b
.globl _n51_wifi_core_code_fffffff008049408
_n51_wifi_core_code_fffffff008049408:
// 0xfffffff008049408: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00804940c
_n51_wifi_core_code_fffffff00804940c:
// 0xfffffff00804940c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049410
_n51_wifi_core_code_fffffff008049410:
// 0xfffffff008049410: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049414
_n51_wifi_core_code_fffffff008049414:
// 0xfffffff008049414: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008049418
_n51_wifi_core_code_fffffff008049418:
// 0xfffffff008049418: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804941c
_n51_wifi_core_code_fffffff00804941c:
// 0xfffffff00804941c: add x1, x1, #0xab8
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #425
.globl _n51_wifi_core_code_fffffff008049420
_n51_wifi_core_code_fffffff008049420:
// 0xfffffff008049420: mov w2, #0x1b
mov w2, #0x1b
.globl _n51_wifi_core_code_fffffff008049424
_n51_wifi_core_code_fffffff008049424:
// 0xfffffff008049424: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008049428
_n51_wifi_core_code_fffffff008049428:
// 0xfffffff008049428: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00804942c
_n51_wifi_core_code_fffffff00804942c:
// 0xfffffff00804942c: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049430
_n51_wifi_core_code_fffffff008049430:
// 0xfffffff008049430: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008049434
_n51_wifi_core_code_fffffff008049434:
// 0xfffffff008049434: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff008049438
_n51_wifi_core_code_fffffff008049438:
// 0xfffffff008049438: cbz w8, #0xfffffff008049844
cbz w8, _n51_wifi_core_code_fffffff008049844
.globl _n51_wifi_core_code_fffffff00804943c
_n51_wifi_core_code_fffffff00804943c:
// 0xfffffff00804943c: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff008049440
_n51_wifi_core_code_fffffff008049440:
// 0xfffffff008049440: b.lt #0xfffffff00804944c
b.lt _n51_wifi_core_code_fffffff00804944c
.globl _n51_wifi_core_code_fffffff008049444
_n51_wifi_core_code_fffffff008049444:
// 0xfffffff008049444: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff008049448
_n51_wifi_core_code_fffffff008049448:
// 0xfffffff008049448: tbnz w8, #7, #0xfffffff00804a208
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a208
.globl _n51_wifi_core_code_fffffff00804944c
_n51_wifi_core_code_fffffff00804944c:
// 0xfffffff00804944c: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008049450
_n51_wifi_core_code_fffffff008049450:
// 0xfffffff008049450: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008049454
_n51_wifi_core_code_fffffff008049454:
// 0xfffffff008049454: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049458
_n51_wifi_core_code_fffffff008049458:
// 0xfffffff008049458: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00804945c
_n51_wifi_core_code_fffffff00804945c:
// 0xfffffff00804945c: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049460
_n51_wifi_core_code_fffffff008049460:
// 0xfffffff008049460: mov w5, #0x1b
mov w5, #0x1b
.globl _n51_wifi_core_code_fffffff008049464
_n51_wifi_core_code_fffffff008049464:
// 0xfffffff008049464: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049468
_n51_wifi_core_code_fffffff008049468:
// 0xfffffff008049468: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff00804946c
_n51_wifi_core_code_fffffff00804946c:
// 0xfffffff00804946c: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049470
_n51_wifi_core_code_fffffff008049470:
// 0xfffffff008049470: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049474
_n51_wifi_core_code_fffffff008049474:
// 0xfffffff008049474: ldrb w8, [x22]
ldrb w8, [x22]
.globl _n51_wifi_core_code_fffffff008049478
_n51_wifi_core_code_fffffff008049478:
// 0xfffffff008049478: strb w8, [x19, #0xa6]
strb w8, [x19, #0xa6]
.globl _n51_wifi_core_code_fffffff00804947c
_n51_wifi_core_code_fffffff00804947c:
// 0xfffffff00804947c: ldrb w8, [x22, #1]
ldrb w8, [x22, #1]
.globl _n51_wifi_core_code_fffffff008049480
_n51_wifi_core_code_fffffff008049480:
// 0xfffffff008049480: strb w8, [x19, #0xa7]
strb w8, [x19, #0xa7]
.globl _n51_wifi_core_code_fffffff008049484
_n51_wifi_core_code_fffffff008049484:
// 0xfffffff008049484: ldrb w8, [x22, #2]
ldrb w8, [x22, #2]
.globl _n51_wifi_core_code_fffffff008049488
_n51_wifi_core_code_fffffff008049488:
// 0xfffffff008049488: strb w8, [x19, #0xa8]
strb w8, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff00804948c
_n51_wifi_core_code_fffffff00804948c:
// 0xfffffff00804948c: ldrb w8, [x22, #3]
ldrb w8, [x22, #3]
.globl _n51_wifi_core_code_fffffff008049490
_n51_wifi_core_code_fffffff008049490:
// 0xfffffff008049490: strb w8, [x19, #0xa9]
strb w8, [x19, #0xa9]
.globl _n51_wifi_core_code_fffffff008049494
_n51_wifi_core_code_fffffff008049494:
// 0xfffffff008049494: ldrb w8, [x22, #4]
ldrb w8, [x22, #4]
.globl _n51_wifi_core_code_fffffff008049498
_n51_wifi_core_code_fffffff008049498:
// 0xfffffff008049498: strb w8, [x19, #0xaa]
strb w8, [x19, #0xaa]
.globl _n51_wifi_core_code_fffffff00804949c
_n51_wifi_core_code_fffffff00804949c:
// 0xfffffff00804949c: ldrb w8, [x22, #5]
ldrb w8, [x22, #5]
.globl _n51_wifi_core_code_fffffff0080494a0
_n51_wifi_core_code_fffffff0080494a0:
// 0xfffffff0080494a0: strb w8, [x19, #0xab]
strb w8, [x19, #0xab]
.globl _n51_wifi_core_code_fffffff0080494a4
_n51_wifi_core_code_fffffff0080494a4:
// 0xfffffff0080494a4: ldrb w8, [x22, #6]
ldrb w8, [x22, #6]
.globl _n51_wifi_core_code_fffffff0080494a8
_n51_wifi_core_code_fffffff0080494a8:
// 0xfffffff0080494a8: strb w8, [x19, #0xac]
strb w8, [x19, #0xac]
.globl _n51_wifi_core_code_fffffff0080494ac
_n51_wifi_core_code_fffffff0080494ac:
// 0xfffffff0080494ac: ldrb w8, [x22, #7]
ldrb w8, [x22, #7]
.globl _n51_wifi_core_code_fffffff0080494b0
_n51_wifi_core_code_fffffff0080494b0:
// 0xfffffff0080494b0: strb w8, [x19, #0xad]
strb w8, [x19, #0xad]
.globl _n51_wifi_core_code_fffffff0080494b4
_n51_wifi_core_code_fffffff0080494b4:
// 0xfffffff0080494b4: ldrb w8, [x22, #8]
ldrb w8, [x22, #8]
.globl _n51_wifi_core_code_fffffff0080494b8
_n51_wifi_core_code_fffffff0080494b8:
// 0xfffffff0080494b8: strb w8, [x19, #0xae]
strb w8, [x19, #0xae]
.globl _n51_wifi_core_code_fffffff0080494bc
_n51_wifi_core_code_fffffff0080494bc:
// 0xfffffff0080494bc: ldrb w8, [x22, #9]
ldrb w8, [x22, #9]
.globl _n51_wifi_core_code_fffffff0080494c0
_n51_wifi_core_code_fffffff0080494c0:
// 0xfffffff0080494c0: strb w8, [x19, #0xaf]
strb w8, [x19, #0xaf]
.globl _n51_wifi_core_code_fffffff0080494c4
_n51_wifi_core_code_fffffff0080494c4:
// 0xfffffff0080494c4: ldrb w8, [x22, #0xa]
ldrb w8, [x22, #0xa]
.globl _n51_wifi_core_code_fffffff0080494c8
_n51_wifi_core_code_fffffff0080494c8:
// 0xfffffff0080494c8: strb w8, [x19, #0xb0]
strb w8, [x19, #0xb0]
.globl _n51_wifi_core_code_fffffff0080494cc
_n51_wifi_core_code_fffffff0080494cc:
// 0xfffffff0080494cc: ldrb w8, [x22, #0xb]
ldrb w8, [x22, #0xb]
.globl _n51_wifi_core_code_fffffff0080494d0
_n51_wifi_core_code_fffffff0080494d0:
// 0xfffffff0080494d0: strb w8, [x19, #0xb1]
strb w8, [x19, #0xb1]
.globl _n51_wifi_core_code_fffffff0080494d4
_n51_wifi_core_code_fffffff0080494d4:
// 0xfffffff0080494d4: ldrb w8, [x22, #0xc]
ldrb w8, [x22, #0xc]
.globl _n51_wifi_core_code_fffffff0080494d8
_n51_wifi_core_code_fffffff0080494d8:
// 0xfffffff0080494d8: strb w8, [x19, #0xb2]
strb w8, [x19, #0xb2]
.globl _n51_wifi_core_code_fffffff0080494dc
_n51_wifi_core_code_fffffff0080494dc:
// 0xfffffff0080494dc: ldrb w8, [x22, #0xd]
ldrb w8, [x22, #0xd]
.globl _n51_wifi_core_code_fffffff0080494e0
_n51_wifi_core_code_fffffff0080494e0:
// 0xfffffff0080494e0: strb w8, [x19, #0xb3]
strb w8, [x19, #0xb3]
.globl _n51_wifi_core_code_fffffff0080494e4
_n51_wifi_core_code_fffffff0080494e4:
// 0xfffffff0080494e4: ldrb w8, [x22, #0xe]
ldrb w8, [x22, #0xe]
.globl _n51_wifi_core_code_fffffff0080494e8
_n51_wifi_core_code_fffffff0080494e8:
// 0xfffffff0080494e8: strb w8, [x19, #0xb4]
strb w8, [x19, #0xb4]
.globl _n51_wifi_core_code_fffffff0080494ec
_n51_wifi_core_code_fffffff0080494ec:
// 0xfffffff0080494ec: ldrb w8, [x22, #0xf]
ldrb w8, [x22, #0xf]
.globl _n51_wifi_core_code_fffffff0080494f0
_n51_wifi_core_code_fffffff0080494f0:
// 0xfffffff0080494f0: strb w8, [x19, #0xb5]
strb w8, [x19, #0xb5]
.globl _n51_wifi_core_code_fffffff0080494f4
_n51_wifi_core_code_fffffff0080494f4:
// 0xfffffff0080494f4: ldrb w8, [x22, #0x10]
ldrb w8, [x22, #0x10]
.globl _n51_wifi_core_code_fffffff0080494f8
_n51_wifi_core_code_fffffff0080494f8:
// 0xfffffff0080494f8: strb w8, [x19, #0xb6]
strb w8, [x19, #0xb6]
.globl _n51_wifi_core_code_fffffff0080494fc
_n51_wifi_core_code_fffffff0080494fc:
// 0xfffffff0080494fc: ldrb w8, [x22, #0x11]
ldrb w8, [x22, #0x11]
.globl _n51_wifi_core_code_fffffff008049500
_n51_wifi_core_code_fffffff008049500:
// 0xfffffff008049500: strb w8, [x19, #0xb7]
strb w8, [x19, #0xb7]
.globl _n51_wifi_core_code_fffffff008049504
_n51_wifi_core_code_fffffff008049504:
// 0xfffffff008049504: ldrb w8, [x22, #0x12]
ldrb w8, [x22, #0x12]
.globl _n51_wifi_core_code_fffffff008049508
_n51_wifi_core_code_fffffff008049508:
// 0xfffffff008049508: strb w8, [x19, #0xb8]
strb w8, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff00804950c
_n51_wifi_core_code_fffffff00804950c:
// 0xfffffff00804950c: ldrb w8, [x22, #0x13]
ldrb w8, [x22, #0x13]
.globl _n51_wifi_core_code_fffffff008049510
_n51_wifi_core_code_fffffff008049510:
// 0xfffffff008049510: strb w8, [x19, #0xb9]
strb w8, [x19, #0xb9]
.globl _n51_wifi_core_code_fffffff008049514
_n51_wifi_core_code_fffffff008049514:
// 0xfffffff008049514: ldrb w8, [x22, #0x14]
ldrb w8, [x22, #0x14]
.globl _n51_wifi_core_code_fffffff008049518
_n51_wifi_core_code_fffffff008049518:
// 0xfffffff008049518: strb w8, [x19, #0xba]
strb w8, [x19, #0xba]
.globl _n51_wifi_core_code_fffffff00804951c
_n51_wifi_core_code_fffffff00804951c:
// 0xfffffff00804951c: ldrb w8, [x22, #0x15]
ldrb w8, [x22, #0x15]
.globl _n51_wifi_core_code_fffffff008049520
_n51_wifi_core_code_fffffff008049520:
// 0xfffffff008049520: strb w8, [x19, #0xbb]
strb w8, [x19, #0xbb]
.globl _n51_wifi_core_code_fffffff008049524
_n51_wifi_core_code_fffffff008049524:
// 0xfffffff008049524: ldrb w8, [x22, #0x16]
ldrb w8, [x22, #0x16]
.globl _n51_wifi_core_code_fffffff008049528
_n51_wifi_core_code_fffffff008049528:
// 0xfffffff008049528: strb w8, [x19, #0xbc]
strb w8, [x19, #0xbc]
.globl _n51_wifi_core_code_fffffff00804952c
_n51_wifi_core_code_fffffff00804952c:
// 0xfffffff00804952c: ldrb w8, [x22, #0x17]
ldrb w8, [x22, #0x17]
.globl _n51_wifi_core_code_fffffff008049530
_n51_wifi_core_code_fffffff008049530:
// 0xfffffff008049530: strb w8, [x19, #0xbd]
strb w8, [x19, #0xbd]
.globl _n51_wifi_core_code_fffffff008049534
_n51_wifi_core_code_fffffff008049534:
// 0xfffffff008049534: ldrb w8, [x22, #0x18]
ldrb w8, [x22, #0x18]
.globl _n51_wifi_core_code_fffffff008049538
_n51_wifi_core_code_fffffff008049538:
// 0xfffffff008049538: strb w8, [x19, #0xbe]
strb w8, [x19, #0xbe]
.globl _n51_wifi_core_code_fffffff00804953c
_n51_wifi_core_code_fffffff00804953c:
// 0xfffffff00804953c: ldrb w8, [x22, #0x19]
ldrb w8, [x22, #0x19]
.globl _n51_wifi_core_code_fffffff008049540
_n51_wifi_core_code_fffffff008049540:
// 0xfffffff008049540: strb w8, [x19, #0xbf]
strb w8, [x19, #0xbf]
.globl _n51_wifi_core_code_fffffff008049544
_n51_wifi_core_code_fffffff008049544:
// 0xfffffff008049544: ldrb w8, [x22, #0x1a]
ldrb w8, [x22, #0x1a]
.globl _n51_wifi_core_code_fffffff008049548
_n51_wifi_core_code_fffffff008049548:
// 0xfffffff008049548: strb w8, [x19, #0xc0]
strb w8, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff00804954c
_n51_wifi_core_code_fffffff00804954c:
// 0xfffffff00804954c: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008049550
_n51_wifi_core_code_fffffff008049550:
// 0xfffffff008049550: orr w8, w8, #0x40
orr w8, w8, #0x40
.globl _n51_wifi_core_code_fffffff008049554
_n51_wifi_core_code_fffffff008049554:
// 0xfffffff008049554: b #0xfffffff008049944
b _n51_wifi_core_code_fffffff008049944
.globl _n51_wifi_core_code_fffffff008049558
_n51_wifi_core_code_fffffff008049558:
// 0xfffffff008049558: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff00804955c
_n51_wifi_core_code_fffffff00804955c:
// 0xfffffff00804955c: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008049560
_n51_wifi_core_code_fffffff008049560:
// 0xfffffff008049560: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049564
_n51_wifi_core_code_fffffff008049564:
// 0xfffffff008049564: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049568
_n51_wifi_core_code_fffffff008049568:
// 0xfffffff008049568: cmp w0, #0x36
cmp w0, #0x36
.globl _n51_wifi_core_code_fffffff00804956c
_n51_wifi_core_code_fffffff00804956c:
// 0xfffffff00804956c: b.ne #0xfffffff0080497a4
b.ne _n51_wifi_core_code_fffffff0080497a4
.globl _n51_wifi_core_code_fffffff008049570
_n51_wifi_core_code_fffffff008049570:
// 0xfffffff008049570: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049574
_n51_wifi_core_code_fffffff008049574:
// 0xfffffff008049574: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008049578
_n51_wifi_core_code_fffffff008049578:
// 0xfffffff008049578: mov w2, #0x36
mov w2, #0x36
.globl _n51_wifi_core_code_fffffff00804957c
_n51_wifi_core_code_fffffff00804957c:
// 0xfffffff00804957c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008049580
_n51_wifi_core_code_fffffff008049580:
// 0xfffffff008049580: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049584
_n51_wifi_core_code_fffffff008049584:
// 0xfffffff008049584: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049588
_n51_wifi_core_code_fffffff008049588:
// 0xfffffff008049588: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff00804958c
_n51_wifi_core_code_fffffff00804958c:
// 0xfffffff00804958c: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008049590
_n51_wifi_core_code_fffffff008049590:
// 0xfffffff008049590: add x1, x1, #0xae3
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #468
.globl _n51_wifi_core_code_fffffff008049594
_n51_wifi_core_code_fffffff008049594:
// 0xfffffff008049594: mov w2, #0x36
mov w2, #0x36
.globl _n51_wifi_core_code_fffffff008049598
_n51_wifi_core_code_fffffff008049598:
// 0xfffffff008049598: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804959c
_n51_wifi_core_code_fffffff00804959c:
// 0xfffffff00804959c: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff0080495a0
_n51_wifi_core_code_fffffff0080495a0:
// 0xfffffff0080495a0: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff0080495a4
_n51_wifi_core_code_fffffff0080495a4:
// 0xfffffff0080495a4: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080495a8
_n51_wifi_core_code_fffffff0080495a8:
// 0xfffffff0080495a8: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff0080495ac
_n51_wifi_core_code_fffffff0080495ac:
// 0xfffffff0080495ac: cbz w8, #0xfffffff008049d30
cbz w8, _n51_wifi_core_code_fffffff008049d30
.globl _n51_wifi_core_code_fffffff0080495b0
_n51_wifi_core_code_fffffff0080495b0:
// 0xfffffff0080495b0: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff0080495b4
_n51_wifi_core_code_fffffff0080495b4:
// 0xfffffff0080495b4: b.lt #0xfffffff0080495c0
b.lt _n51_wifi_core_code_fffffff0080495c0
.globl _n51_wifi_core_code_fffffff0080495b8
_n51_wifi_core_code_fffffff0080495b8:
// 0xfffffff0080495b8: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff0080495bc
_n51_wifi_core_code_fffffff0080495bc:
// 0xfffffff0080495bc: tbnz w8, #7, #0xfffffff00804a310
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a310
.globl _n51_wifi_core_code_fffffff0080495c0
_n51_wifi_core_code_fffffff0080495c0:
// 0xfffffff0080495c0: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff0080495c4
_n51_wifi_core_code_fffffff0080495c4:
// 0xfffffff0080495c4: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff0080495c8
_n51_wifi_core_code_fffffff0080495c8:
// 0xfffffff0080495c8: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080495cc
_n51_wifi_core_code_fffffff0080495cc:
// 0xfffffff0080495cc: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff0080495d0
_n51_wifi_core_code_fffffff0080495d0:
// 0xfffffff0080495d0: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff0080495d4
_n51_wifi_core_code_fffffff0080495d4:
// 0xfffffff0080495d4: mov w5, #0x36
mov w5, #0x36
.globl _n51_wifi_core_code_fffffff0080495d8
_n51_wifi_core_code_fffffff0080495d8:
// 0xfffffff0080495d8: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff0080495dc
_n51_wifi_core_code_fffffff0080495dc:
// 0xfffffff0080495dc: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff0080495e0
_n51_wifi_core_code_fffffff0080495e0:
// 0xfffffff0080495e0: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff0080495e4
_n51_wifi_core_code_fffffff0080495e4:
// 0xfffffff0080495e4: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff0080495e8
_n51_wifi_core_code_fffffff0080495e8:
// 0xfffffff0080495e8: ldrb w8, [x22]
ldrb w8, [x22]
.globl _n51_wifi_core_code_fffffff0080495ec
_n51_wifi_core_code_fffffff0080495ec:
// 0xfffffff0080495ec: strb w8, [x19, #0xd1]
strb w8, [x19, #0xd1]
.globl _n51_wifi_core_code_fffffff0080495f0
_n51_wifi_core_code_fffffff0080495f0:
// 0xfffffff0080495f0: ldrb w8, [x22, #1]
ldrb w8, [x22, #1]
.globl _n51_wifi_core_code_fffffff0080495f4
_n51_wifi_core_code_fffffff0080495f4:
// 0xfffffff0080495f4: strb w8, [x19, #0xd2]
strb w8, [x19, #0xd2]
.globl _n51_wifi_core_code_fffffff0080495f8
_n51_wifi_core_code_fffffff0080495f8:
// 0xfffffff0080495f8: ldrb w8, [x22, #2]
ldrb w8, [x22, #2]
.globl _n51_wifi_core_code_fffffff0080495fc
_n51_wifi_core_code_fffffff0080495fc:
// 0xfffffff0080495fc: strb w8, [x19, #0xd3]
strb w8, [x19, #0xd3]
.globl _n51_wifi_core_code_fffffff008049600
_n51_wifi_core_code_fffffff008049600:
// 0xfffffff008049600: ldrb w8, [x22, #3]
ldrb w8, [x22, #3]
.globl _n51_wifi_core_code_fffffff008049604
_n51_wifi_core_code_fffffff008049604:
// 0xfffffff008049604: strb w8, [x19, #0xd4]
strb w8, [x19, #0xd4]
.globl _n51_wifi_core_code_fffffff008049608
_n51_wifi_core_code_fffffff008049608:
// 0xfffffff008049608: ldrb w8, [x22, #4]
ldrb w8, [x22, #4]
.globl _n51_wifi_core_code_fffffff00804960c
_n51_wifi_core_code_fffffff00804960c:
// 0xfffffff00804960c: strb w8, [x19, #0xd5]
strb w8, [x19, #0xd5]
.globl _n51_wifi_core_code_fffffff008049610
_n51_wifi_core_code_fffffff008049610:
// 0xfffffff008049610: ldrb w8, [x22, #5]
ldrb w8, [x22, #5]
.globl _n51_wifi_core_code_fffffff008049614
_n51_wifi_core_code_fffffff008049614:
// 0xfffffff008049614: strb w8, [x19, #0xd6]
strb w8, [x19, #0xd6]
.globl _n51_wifi_core_code_fffffff008049618
_n51_wifi_core_code_fffffff008049618:
// 0xfffffff008049618: ldrb w8, [x22, #6]
ldrb w8, [x22, #6]
.globl _n51_wifi_core_code_fffffff00804961c
_n51_wifi_core_code_fffffff00804961c:
// 0xfffffff00804961c: strb w8, [x19, #0xd7]
strb w8, [x19, #0xd7]
.globl _n51_wifi_core_code_fffffff008049620
_n51_wifi_core_code_fffffff008049620:
// 0xfffffff008049620: ldrb w8, [x22, #7]
ldrb w8, [x22, #7]
.globl _n51_wifi_core_code_fffffff008049624
_n51_wifi_core_code_fffffff008049624:
// 0xfffffff008049624: strb w8, [x19, #0xd8]
strb w8, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008049628
_n51_wifi_core_code_fffffff008049628:
// 0xfffffff008049628: ldrb w8, [x22, #8]
ldrb w8, [x22, #8]
.globl _n51_wifi_core_code_fffffff00804962c
_n51_wifi_core_code_fffffff00804962c:
// 0xfffffff00804962c: strb w8, [x19, #0xd9]
strb w8, [x19, #0xd9]
.globl _n51_wifi_core_code_fffffff008049630
_n51_wifi_core_code_fffffff008049630:
// 0xfffffff008049630: ldrb w8, [x22, #9]
ldrb w8, [x22, #9]
.globl _n51_wifi_core_code_fffffff008049634
_n51_wifi_core_code_fffffff008049634:
// 0xfffffff008049634: strb w8, [x19, #0xec]
strb w8, [x19, #0xec]
.globl _n51_wifi_core_code_fffffff008049638
_n51_wifi_core_code_fffffff008049638:
// 0xfffffff008049638: ldrb w8, [x22, #0xa]
ldrb w8, [x22, #0xa]
.globl _n51_wifi_core_code_fffffff00804963c
_n51_wifi_core_code_fffffff00804963c:
// 0xfffffff00804963c: strb w8, [x19, #0xed]
strb w8, [x19, #0xed]
.globl _n51_wifi_core_code_fffffff008049640
_n51_wifi_core_code_fffffff008049640:
// 0xfffffff008049640: ldrb w8, [x22, #0xb]
ldrb w8, [x22, #0xb]
.globl _n51_wifi_core_code_fffffff008049644
_n51_wifi_core_code_fffffff008049644:
// 0xfffffff008049644: strb w8, [x19, #0xee]
strb w8, [x19, #0xee]
.globl _n51_wifi_core_code_fffffff008049648
_n51_wifi_core_code_fffffff008049648:
// 0xfffffff008049648: ldrb w8, [x22, #0xc]
ldrb w8, [x22, #0xc]
.globl _n51_wifi_core_code_fffffff00804964c
_n51_wifi_core_code_fffffff00804964c:
// 0xfffffff00804964c: strb w8, [x19, #0xef]
strb w8, [x19, #0xef]
.globl _n51_wifi_core_code_fffffff008049650
_n51_wifi_core_code_fffffff008049650:
// 0xfffffff008049650: ldrb w8, [x22, #0xd]
ldrb w8, [x22, #0xd]
.globl _n51_wifi_core_code_fffffff008049654
_n51_wifi_core_code_fffffff008049654:
// 0xfffffff008049654: strb w8, [x19, #0xf0]
strb w8, [x19, #0xf0]
.globl _n51_wifi_core_code_fffffff008049658
_n51_wifi_core_code_fffffff008049658:
// 0xfffffff008049658: ldrb w8, [x22, #0xe]
ldrb w8, [x22, #0xe]
.globl _n51_wifi_core_code_fffffff00804965c
_n51_wifi_core_code_fffffff00804965c:
// 0xfffffff00804965c: strb w8, [x19, #0xf1]
strb w8, [x19, #0xf1]
.globl _n51_wifi_core_code_fffffff008049660
_n51_wifi_core_code_fffffff008049660:
// 0xfffffff008049660: ldrb w8, [x22, #0xf]
ldrb w8, [x22, #0xf]
.globl _n51_wifi_core_code_fffffff008049664
_n51_wifi_core_code_fffffff008049664:
// 0xfffffff008049664: strb w8, [x19, #0xf2]
strb w8, [x19, #0xf2]
.globl _n51_wifi_core_code_fffffff008049668
_n51_wifi_core_code_fffffff008049668:
// 0xfffffff008049668: ldrb w8, [x22, #0x10]
ldrb w8, [x22, #0x10]
.globl _n51_wifi_core_code_fffffff00804966c
_n51_wifi_core_code_fffffff00804966c:
// 0xfffffff00804966c: strb w8, [x19, #0xf3]
strb w8, [x19, #0xf3]
.globl _n51_wifi_core_code_fffffff008049670
_n51_wifi_core_code_fffffff008049670:
// 0xfffffff008049670: ldrb w8, [x22, #0x11]
ldrb w8, [x22, #0x11]
.globl _n51_wifi_core_code_fffffff008049674
_n51_wifi_core_code_fffffff008049674:
// 0xfffffff008049674: strb w8, [x19, #0xf4]
strb w8, [x19, #0xf4]
.globl _n51_wifi_core_code_fffffff008049678
_n51_wifi_core_code_fffffff008049678:
// 0xfffffff008049678: ldrb w8, [x22, #0x12]
ldrb w8, [x22, #0x12]
.globl _n51_wifi_core_code_fffffff00804967c
_n51_wifi_core_code_fffffff00804967c:
// 0xfffffff00804967c: strb w8, [x19, #0xda]
strb w8, [x19, #0xda]
.globl _n51_wifi_core_code_fffffff008049680
_n51_wifi_core_code_fffffff008049680:
// 0xfffffff008049680: ldrb w8, [x22, #0x13]
ldrb w8, [x22, #0x13]
.globl _n51_wifi_core_code_fffffff008049684
_n51_wifi_core_code_fffffff008049684:
// 0xfffffff008049684: strb w8, [x19, #0xdb]
strb w8, [x19, #0xdb]
.globl _n51_wifi_core_code_fffffff008049688
_n51_wifi_core_code_fffffff008049688:
// 0xfffffff008049688: ldrb w8, [x22, #0x14]
ldrb w8, [x22, #0x14]
.globl _n51_wifi_core_code_fffffff00804968c
_n51_wifi_core_code_fffffff00804968c:
// 0xfffffff00804968c: strb w8, [x19, #0xdc]
strb w8, [x19, #0xdc]
.globl _n51_wifi_core_code_fffffff008049690
_n51_wifi_core_code_fffffff008049690:
// 0xfffffff008049690: ldrb w8, [x22, #0x15]
ldrb w8, [x22, #0x15]
.globl _n51_wifi_core_code_fffffff008049694
_n51_wifi_core_code_fffffff008049694:
// 0xfffffff008049694: strb w8, [x19, #0xdd]
strb w8, [x19, #0xdd]
.globl _n51_wifi_core_code_fffffff008049698
_n51_wifi_core_code_fffffff008049698:
// 0xfffffff008049698: ldrb w8, [x22, #0x16]
ldrb w8, [x22, #0x16]
.globl _n51_wifi_core_code_fffffff00804969c
_n51_wifi_core_code_fffffff00804969c:
// 0xfffffff00804969c: strb w8, [x19, #0xde]
strb w8, [x19, #0xde]
.globl _n51_wifi_core_code_fffffff0080496a0
_n51_wifi_core_code_fffffff0080496a0:
// 0xfffffff0080496a0: ldrb w8, [x22, #0x17]
ldrb w8, [x22, #0x17]
.globl _n51_wifi_core_code_fffffff0080496a4
_n51_wifi_core_code_fffffff0080496a4:
// 0xfffffff0080496a4: strb w8, [x19, #0xdf]
strb w8, [x19, #0xdf]
.globl _n51_wifi_core_code_fffffff0080496a8
_n51_wifi_core_code_fffffff0080496a8:
// 0xfffffff0080496a8: ldrb w8, [x22, #0x18]
ldrb w8, [x22, #0x18]
.globl _n51_wifi_core_code_fffffff0080496ac
_n51_wifi_core_code_fffffff0080496ac:
// 0xfffffff0080496ac: strb w8, [x19, #0xe0]
strb w8, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080496b0
_n51_wifi_core_code_fffffff0080496b0:
// 0xfffffff0080496b0: ldrb w8, [x22, #0x19]
ldrb w8, [x22, #0x19]
.globl _n51_wifi_core_code_fffffff0080496b4
_n51_wifi_core_code_fffffff0080496b4:
// 0xfffffff0080496b4: strb w8, [x19, #0xe1]
strb w8, [x19, #0xe1]
.globl _n51_wifi_core_code_fffffff0080496b8
_n51_wifi_core_code_fffffff0080496b8:
// 0xfffffff0080496b8: ldrb w8, [x22, #0x1a]
ldrb w8, [x22, #0x1a]
.globl _n51_wifi_core_code_fffffff0080496bc
_n51_wifi_core_code_fffffff0080496bc:
// 0xfffffff0080496bc: strb w8, [x19, #0xe2]
strb w8, [x19, #0xe2]
.globl _n51_wifi_core_code_fffffff0080496c0
_n51_wifi_core_code_fffffff0080496c0:
// 0xfffffff0080496c0: ldrb w8, [x22, #0x1b]
ldrb w8, [x22, #0x1b]
.globl _n51_wifi_core_code_fffffff0080496c4
_n51_wifi_core_code_fffffff0080496c4:
// 0xfffffff0080496c4: strb w8, [x19, #0xf5]
strb w8, [x19, #0xf5]
.globl _n51_wifi_core_code_fffffff0080496c8
_n51_wifi_core_code_fffffff0080496c8:
// 0xfffffff0080496c8: ldrb w8, [x22, #0x1c]
ldrb w8, [x22, #0x1c]
.globl _n51_wifi_core_code_fffffff0080496cc
_n51_wifi_core_code_fffffff0080496cc:
// 0xfffffff0080496cc: strb w8, [x19, #0xf6]
strb w8, [x19, #0xf6]
.globl _n51_wifi_core_code_fffffff0080496d0
_n51_wifi_core_code_fffffff0080496d0:
// 0xfffffff0080496d0: ldrb w8, [x22, #0x1d]
ldrb w8, [x22, #0x1d]
.globl _n51_wifi_core_code_fffffff0080496d4
_n51_wifi_core_code_fffffff0080496d4:
// 0xfffffff0080496d4: strb w8, [x19, #0xf7]
strb w8, [x19, #0xf7]
.globl _n51_wifi_core_code_fffffff0080496d8
_n51_wifi_core_code_fffffff0080496d8:
// 0xfffffff0080496d8: ldrb w8, [x22, #0x1e]
ldrb w8, [x22, #0x1e]
.globl _n51_wifi_core_code_fffffff0080496dc
_n51_wifi_core_code_fffffff0080496dc:
// 0xfffffff0080496dc: strb w8, [x19, #0xf8]
strb w8, [x19, #0xf8]
.globl _n51_wifi_core_code_fffffff0080496e0
_n51_wifi_core_code_fffffff0080496e0:
// 0xfffffff0080496e0: ldrb w8, [x22, #0x1f]
ldrb w8, [x22, #0x1f]
.globl _n51_wifi_core_code_fffffff0080496e4
_n51_wifi_core_code_fffffff0080496e4:
// 0xfffffff0080496e4: strb w8, [x19, #0xf9]
strb w8, [x19, #0xf9]
.globl _n51_wifi_core_code_fffffff0080496e8
_n51_wifi_core_code_fffffff0080496e8:
// 0xfffffff0080496e8: ldrb w8, [x22, #0x20]
ldrb w8, [x22, #0x20]
.globl _n51_wifi_core_code_fffffff0080496ec
_n51_wifi_core_code_fffffff0080496ec:
// 0xfffffff0080496ec: strb w8, [x19, #0xfa]
strb w8, [x19, #0xfa]
.globl _n51_wifi_core_code_fffffff0080496f0
_n51_wifi_core_code_fffffff0080496f0:
// 0xfffffff0080496f0: ldrb w8, [x22, #0x21]
ldrb w8, [x22, #0x21]
.globl _n51_wifi_core_code_fffffff0080496f4
_n51_wifi_core_code_fffffff0080496f4:
// 0xfffffff0080496f4: strb w8, [x19, #0xfb]
strb w8, [x19, #0xfb]
.globl _n51_wifi_core_code_fffffff0080496f8
_n51_wifi_core_code_fffffff0080496f8:
// 0xfffffff0080496f8: ldrb w8, [x22, #0x22]
ldrb w8, [x22, #0x22]
.globl _n51_wifi_core_code_fffffff0080496fc
_n51_wifi_core_code_fffffff0080496fc:
// 0xfffffff0080496fc: strb w8, [x19, #0xfc]
strb w8, [x19, #0xfc]
.globl _n51_wifi_core_code_fffffff008049700
_n51_wifi_core_code_fffffff008049700:
// 0xfffffff008049700: ldrb w8, [x22, #0x23]
ldrb w8, [x22, #0x23]
.globl _n51_wifi_core_code_fffffff008049704
_n51_wifi_core_code_fffffff008049704:
// 0xfffffff008049704: strb w8, [x19, #0xfd]
strb w8, [x19, #0xfd]
.globl _n51_wifi_core_code_fffffff008049708
_n51_wifi_core_code_fffffff008049708:
// 0xfffffff008049708: ldrb w8, [x22, #0x24]
ldrb w8, [x22, #0x24]
.globl _n51_wifi_core_code_fffffff00804970c
_n51_wifi_core_code_fffffff00804970c:
// 0xfffffff00804970c: strb w8, [x19, #0xe3]
strb w8, [x19, #0xe3]
.globl _n51_wifi_core_code_fffffff008049710
_n51_wifi_core_code_fffffff008049710:
// 0xfffffff008049710: ldrb w8, [x22, #0x25]
ldrb w8, [x22, #0x25]
.globl _n51_wifi_core_code_fffffff008049714
_n51_wifi_core_code_fffffff008049714:
// 0xfffffff008049714: strb w8, [x19, #0xe4]
strb w8, [x19, #0xe4]
.globl _n51_wifi_core_code_fffffff008049718
_n51_wifi_core_code_fffffff008049718:
// 0xfffffff008049718: ldrb w8, [x22, #0x26]
ldrb w8, [x22, #0x26]
.globl _n51_wifi_core_code_fffffff00804971c
_n51_wifi_core_code_fffffff00804971c:
// 0xfffffff00804971c: strb w8, [x19, #0xe5]
strb w8, [x19, #0xe5]
.globl _n51_wifi_core_code_fffffff008049720
_n51_wifi_core_code_fffffff008049720:
// 0xfffffff008049720: ldrb w8, [x22, #0x27]
ldrb w8, [x22, #0x27]
.globl _n51_wifi_core_code_fffffff008049724
_n51_wifi_core_code_fffffff008049724:
// 0xfffffff008049724: strb w8, [x19, #0xe6]
strb w8, [x19, #0xe6]
.globl _n51_wifi_core_code_fffffff008049728
_n51_wifi_core_code_fffffff008049728:
// 0xfffffff008049728: ldrb w8, [x22, #0x28]
ldrb w8, [x22, #0x28]
.globl _n51_wifi_core_code_fffffff00804972c
_n51_wifi_core_code_fffffff00804972c:
// 0xfffffff00804972c: strb w8, [x19, #0xe7]
strb w8, [x19, #0xe7]
.globl _n51_wifi_core_code_fffffff008049730
_n51_wifi_core_code_fffffff008049730:
// 0xfffffff008049730: ldrb w8, [x22, #0x29]
ldrb w8, [x22, #0x29]
.globl _n51_wifi_core_code_fffffff008049734
_n51_wifi_core_code_fffffff008049734:
// 0xfffffff008049734: strb w8, [x19, #0xe8]
strb w8, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff008049738
_n51_wifi_core_code_fffffff008049738:
// 0xfffffff008049738: ldrb w8, [x22, #0x2a]
ldrb w8, [x22, #0x2a]
.globl _n51_wifi_core_code_fffffff00804973c
_n51_wifi_core_code_fffffff00804973c:
// 0xfffffff00804973c: strb w8, [x19, #0xe9]
strb w8, [x19, #0xe9]
.globl _n51_wifi_core_code_fffffff008049740
_n51_wifi_core_code_fffffff008049740:
// 0xfffffff008049740: ldrb w8, [x22, #0x2b]
ldrb w8, [x22, #0x2b]
.globl _n51_wifi_core_code_fffffff008049744
_n51_wifi_core_code_fffffff008049744:
// 0xfffffff008049744: strb w8, [x19, #0xea]
strb w8, [x19, #0xea]
.globl _n51_wifi_core_code_fffffff008049748
_n51_wifi_core_code_fffffff008049748:
// 0xfffffff008049748: ldrb w8, [x22, #0x2c]
ldrb w8, [x22, #0x2c]
.globl _n51_wifi_core_code_fffffff00804974c
_n51_wifi_core_code_fffffff00804974c:
// 0xfffffff00804974c: strb w8, [x19, #0xeb]
strb w8, [x19, #0xeb]
.globl _n51_wifi_core_code_fffffff008049750
_n51_wifi_core_code_fffffff008049750:
// 0xfffffff008049750: ldrb w8, [x22, #0x2d]
ldrb w8, [x22, #0x2d]
.globl _n51_wifi_core_code_fffffff008049754
_n51_wifi_core_code_fffffff008049754:
// 0xfffffff008049754: strb w8, [x19, #0xfe]
strb w8, [x19, #0xfe]
.globl _n51_wifi_core_code_fffffff008049758
_n51_wifi_core_code_fffffff008049758:
// 0xfffffff008049758: ldrb w8, [x22, #0x2e]
ldrb w8, [x22, #0x2e]
.globl _n51_wifi_core_code_fffffff00804975c
_n51_wifi_core_code_fffffff00804975c:
// 0xfffffff00804975c: strb w8, [x19, #0xff]
strb w8, [x19, #0xff]
.globl _n51_wifi_core_code_fffffff008049760
_n51_wifi_core_code_fffffff008049760:
// 0xfffffff008049760: ldrb w8, [x22, #0x2f]
ldrb w8, [x22, #0x2f]
.globl _n51_wifi_core_code_fffffff008049764
_n51_wifi_core_code_fffffff008049764:
// 0xfffffff008049764: strb w8, [x19, #0x100]
strb w8, [x19, #0x100]
.globl _n51_wifi_core_code_fffffff008049768
_n51_wifi_core_code_fffffff008049768:
// 0xfffffff008049768: ldrb w8, [x22, #0x30]
ldrb w8, [x22, #0x30]
.globl _n51_wifi_core_code_fffffff00804976c
_n51_wifi_core_code_fffffff00804976c:
// 0xfffffff00804976c: strb w8, [x19, #0x101]
strb w8, [x19, #0x101]
.globl _n51_wifi_core_code_fffffff008049770
_n51_wifi_core_code_fffffff008049770:
// 0xfffffff008049770: ldrb w8, [x22, #0x31]
ldrb w8, [x22, #0x31]
.globl _n51_wifi_core_code_fffffff008049774
_n51_wifi_core_code_fffffff008049774:
// 0xfffffff008049774: strb w8, [x19, #0x102]
strb w8, [x19, #0x102]
.globl _n51_wifi_core_code_fffffff008049778
_n51_wifi_core_code_fffffff008049778:
// 0xfffffff008049778: ldrb w8, [x22, #0x32]
ldrb w8, [x22, #0x32]
.globl _n51_wifi_core_code_fffffff00804977c
_n51_wifi_core_code_fffffff00804977c:
// 0xfffffff00804977c: strb w8, [x19, #0x103]
strb w8, [x19, #0x103]
.globl _n51_wifi_core_code_fffffff008049780
_n51_wifi_core_code_fffffff008049780:
// 0xfffffff008049780: ldrb w8, [x22, #0x33]
ldrb w8, [x22, #0x33]
.globl _n51_wifi_core_code_fffffff008049784
_n51_wifi_core_code_fffffff008049784:
// 0xfffffff008049784: strb w8, [x19, #0x104]
strb w8, [x19, #0x104]
.globl _n51_wifi_core_code_fffffff008049788
_n51_wifi_core_code_fffffff008049788:
// 0xfffffff008049788: ldrb w8, [x22, #0x34]
ldrb w8, [x22, #0x34]
.globl _n51_wifi_core_code_fffffff00804978c
_n51_wifi_core_code_fffffff00804978c:
// 0xfffffff00804978c: strb w8, [x19, #0x105]
strb w8, [x19, #0x105]
.globl _n51_wifi_core_code_fffffff008049790
_n51_wifi_core_code_fffffff008049790:
// 0xfffffff008049790: ldrb w8, [x22, #0x35]
ldrb w8, [x22, #0x35]
.globl _n51_wifi_core_code_fffffff008049794
_n51_wifi_core_code_fffffff008049794:
// 0xfffffff008049794: strb w8, [x19, #0x106]
strb w8, [x19, #0x106]
.globl _n51_wifi_core_code_fffffff008049798
_n51_wifi_core_code_fffffff008049798:
// 0xfffffff008049798: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff00804979c
_n51_wifi_core_code_fffffff00804979c:
// 0xfffffff00804979c: orr w8, w8, #0x100
orr w8, w8, #0x100
.globl _n51_wifi_core_code_fffffff0080497a0
_n51_wifi_core_code_fffffff0080497a0:
// 0xfffffff0080497a0: b #0xfffffff008049944
b _n51_wifi_core_code_fffffff008049944
.globl _n51_wifi_core_code_fffffff0080497a4
_n51_wifi_core_code_fffffff0080497a4:
// 0xfffffff0080497a4: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080497a8
_n51_wifi_core_code_fffffff0080497a8:
// 0xfffffff0080497a8: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff0080497ac
_n51_wifi_core_code_fffffff0080497ac:
// 0xfffffff0080497ac: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080497b0
_n51_wifi_core_code_fffffff0080497b0:
// 0xfffffff0080497b0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080497b4
_n51_wifi_core_code_fffffff0080497b4:
// 0xfffffff0080497b4: cmp w0, #0x50
cmp w0, #0x50
.globl _n51_wifi_core_code_fffffff0080497b8
_n51_wifi_core_code_fffffff0080497b8:
// 0xfffffff0080497b8: b.ne #0xfffffff0080498a8
b.ne _n51_wifi_core_code_fffffff0080498a8
.globl _n51_wifi_core_code_fffffff0080497bc
_n51_wifi_core_code_fffffff0080497bc:
// 0xfffffff0080497bc: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080497c0
_n51_wifi_core_code_fffffff0080497c0:
// 0xfffffff0080497c0: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff0080497c4
_n51_wifi_core_code_fffffff0080497c4:
// 0xfffffff0080497c4: mov w2, #0x50
mov w2, #0x50
.globl _n51_wifi_core_code_fffffff0080497c8
_n51_wifi_core_code_fffffff0080497c8:
// 0xfffffff0080497c8: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff0080497cc
_n51_wifi_core_code_fffffff0080497cc:
// 0xfffffff0080497cc: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080497d0
_n51_wifi_core_code_fffffff0080497d0:
// 0xfffffff0080497d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080497d4
_n51_wifi_core_code_fffffff0080497d4:
// 0xfffffff0080497d4: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff0080497d8
_n51_wifi_core_code_fffffff0080497d8:
// 0xfffffff0080497d8: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080497dc
_n51_wifi_core_code_fffffff0080497dc:
// 0xfffffff0080497dc: add x1, x1, #0xbc9
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #698
.globl _n51_wifi_core_code_fffffff0080497e0
_n51_wifi_core_code_fffffff0080497e0:
// 0xfffffff0080497e0: mov w2, #0x50
mov w2, #0x50
.globl _n51_wifi_core_code_fffffff0080497e4
_n51_wifi_core_code_fffffff0080497e4:
// 0xfffffff0080497e4: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff0080497e8
_n51_wifi_core_code_fffffff0080497e8:
// 0xfffffff0080497e8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff0080497ec
_n51_wifi_core_code_fffffff0080497ec:
// 0xfffffff0080497ec: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff0080497f0
_n51_wifi_core_code_fffffff0080497f0:
// 0xfffffff0080497f0: cbz w8, #0xfffffff00804a000
cbz w8, _n51_wifi_core_code_fffffff00804a000
.globl _n51_wifi_core_code_fffffff0080497f4
_n51_wifi_core_code_fffffff0080497f4:
// 0xfffffff0080497f4: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff0080497f8
_n51_wifi_core_code_fffffff0080497f8:
// 0xfffffff0080497f8: adrp x3, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff0080497fc
_n51_wifi_core_code_fffffff0080497fc:
// 0xfffffff0080497fc: add x3, x3, #0x179
adrp x3, L_n51_provision_string_fffffff007254179@PAGE
add x3, x3, L_n51_provision_string_fffffff007254179@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049800
_n51_wifi_core_code_fffffff008049800:
// 0xfffffff008049800: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008049804
_n51_wifi_core_code_fffffff008049804:
// 0xfffffff008049804: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049808
_n51_wifi_core_code_fffffff008049808:
// 0xfffffff008049808: mov w5, #0x50
mov w5, #0x50
.globl _n51_wifi_core_code_fffffff00804980c
_n51_wifi_core_code_fffffff00804980c:
// 0xfffffff00804980c: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049810
_n51_wifi_core_code_fffffff008049810:
// 0xfffffff008049810: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff008049814
_n51_wifi_core_code_fffffff008049814:
// 0xfffffff008049814: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049818
_n51_wifi_core_code_fffffff008049818:
// 0xfffffff008049818: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff00804981c
_n51_wifi_core_code_fffffff00804981c:
// 0xfffffff00804981c: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff008049820
_n51_wifi_core_code_fffffff008049820:
// 0xfffffff008049820: add x9, x19, #0x134
add x9, x19, #0x134
.globl _n51_wifi_core_code_fffffff008049824
_n51_wifi_core_code_fffffff008049824:
// 0xfffffff008049824: ldrb w10, [x22, x8]
ldrb w10, [x22, x8]
.globl _n51_wifi_core_code_fffffff008049828
_n51_wifi_core_code_fffffff008049828:
// 0xfffffff008049828: strb w10, [x9, x8]
strb w10, [x9, x8]
.globl _n51_wifi_core_code_fffffff00804982c
_n51_wifi_core_code_fffffff00804982c:
// 0xfffffff00804982c: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff008049830
_n51_wifi_core_code_fffffff008049830:
// 0xfffffff008049830: cmp x8, #0x50
cmp x8, #0x50
.globl _n51_wifi_core_code_fffffff008049834
_n51_wifi_core_code_fffffff008049834:
// 0xfffffff008049834: b.ne #0xfffffff008049824
b.ne _n51_wifi_core_code_fffffff008049824
.globl _n51_wifi_core_code_fffffff008049838
_n51_wifi_core_code_fffffff008049838:
// 0xfffffff008049838: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff00804983c
_n51_wifi_core_code_fffffff00804983c:
// 0xfffffff00804983c: orr w8, w8, #0x1000
orr w8, w8, #0x1000
.globl _n51_wifi_core_code_fffffff008049840
_n51_wifi_core_code_fffffff008049840:
// 0xfffffff008049840: b #0xfffffff008049944
b _n51_wifi_core_code_fffffff008049944
.globl _n51_wifi_core_code_fffffff008049844
_n51_wifi_core_code_fffffff008049844:
// 0xfffffff008049844: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff008049848
_n51_wifi_core_code_fffffff008049848:
// 0xfffffff008049848: b.lt #0xfffffff008049948
b.lt _n51_wifi_core_code_fffffff008049948
.globl _n51_wifi_core_code_fffffff00804984c
_n51_wifi_core_code_fffffff00804984c:
// 0xfffffff00804984c: mov w8, #0x3f2
mov w8, #0x3f2
.globl _n51_wifi_core_code_fffffff008049850
_n51_wifi_core_code_fffffff008049850:
// 0xfffffff008049850: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049854
_n51_wifi_core_code_fffffff008049854:
// 0xfffffff008049854: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049858
_n51_wifi_core_code_fffffff008049858:
// 0xfffffff008049858: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804985c
_n51_wifi_core_code_fffffff00804985c:
// 0xfffffff00804985c: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049860
_n51_wifi_core_code_fffffff008049860:
// 0xfffffff008049860: add x1, x1, #0xb2
adrp x1, L_n51_provision_string_fffffff0072540b2@PAGE
add x1, x1, L_n51_provision_string_fffffff0072540b2@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049864
_n51_wifi_core_code_fffffff008049864:
// 0xfffffff008049864: b #0xfffffff00804a0f8
b _n51_wifi_core_code_fffffff00804a0f8
.globl _n51_wifi_core_code_fffffff008049868
_n51_wifi_core_code_fffffff008049868:
// 0xfffffff008049868: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804986c
_n51_wifi_core_code_fffffff00804986c:
// 0xfffffff00804986c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008049870
_n51_wifi_core_code_fffffff008049870:
// 0xfffffff008049870: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008049874
_n51_wifi_core_code_fffffff008049874:
// 0xfffffff008049874: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008049878
_n51_wifi_core_code_fffffff008049878:
// 0xfffffff008049878: b.lt #0xfffffff008049948
b.lt _n51_wifi_core_code_fffffff008049948
.globl _n51_wifi_core_code_fffffff00804987c
_n51_wifi_core_code_fffffff00804987c:
// 0xfffffff00804987c: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008049880
_n51_wifi_core_code_fffffff008049880:
// 0xfffffff008049880: tbz w8, #7, #0xfffffff008049948
tbz w8, #7, _n51_wifi_core_code_fffffff008049948
.globl _n51_wifi_core_code_fffffff008049884
_n51_wifi_core_code_fffffff008049884:
// 0xfffffff008049884: mov w8, #0x45e
mov w8, #0x45e
.globl _n51_wifi_core_code_fffffff008049888
_n51_wifi_core_code_fffffff008049888:
// 0xfffffff008049888: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804988c
_n51_wifi_core_code_fffffff00804988c:
// 0xfffffff00804988c: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049890
_n51_wifi_core_code_fffffff008049890:
// 0xfffffff008049890: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008049894
_n51_wifi_core_code_fffffff008049894:
// 0xfffffff008049894: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049898
_n51_wifi_core_code_fffffff008049898:
// 0xfffffff008049898: add x2, x2, #0x216
adrp x2, L_n51_provision_string_fffffff007254216@PAGE
add x2, x2, L_n51_provision_string_fffffff007254216@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804989c
_n51_wifi_core_code_fffffff00804989c:
// 0xfffffff00804989c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff0080498a0
_n51_wifi_core_code_fffffff0080498a0:
// 0xfffffff0080498a0: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff0080498a4
_n51_wifi_core_code_fffffff0080498a4:
// 0xfffffff0080498a4: b #0xfffffff008049948
b _n51_wifi_core_code_fffffff008049948
.globl _n51_wifi_core_code_fffffff0080498a8
_n51_wifi_core_code_fffffff0080498a8:
// 0xfffffff0080498a8: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080498ac
_n51_wifi_core_code_fffffff0080498ac:
// 0xfffffff0080498ac: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff0080498b0
_n51_wifi_core_code_fffffff0080498b0:
// 0xfffffff0080498b0: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080498b4
_n51_wifi_core_code_fffffff0080498b4:
// 0xfffffff0080498b4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080498b8
_n51_wifi_core_code_fffffff0080498b8:
// 0xfffffff0080498b8: cmp w0, #0x28
cmp w0, #0x28
.globl _n51_wifi_core_code_fffffff0080498bc
_n51_wifi_core_code_fffffff0080498bc:
// 0xfffffff0080498bc: b.ne #0xfffffff008049fb8
b.ne _n51_wifi_core_code_fffffff008049fb8
.globl _n51_wifi_core_code_fffffff0080498c0
_n51_wifi_core_code_fffffff0080498c0:
// 0xfffffff0080498c0: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080498c4
_n51_wifi_core_code_fffffff0080498c4:
// 0xfffffff0080498c4: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff0080498c8
_n51_wifi_core_code_fffffff0080498c8:
// 0xfffffff0080498c8: mov w2, #0x28
mov w2, #0x28
.globl _n51_wifi_core_code_fffffff0080498cc
_n51_wifi_core_code_fffffff0080498cc:
// 0xfffffff0080498cc: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff0080498d0
_n51_wifi_core_code_fffffff0080498d0:
// 0xfffffff0080498d0: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080498d4
_n51_wifi_core_code_fffffff0080498d4:
// 0xfffffff0080498d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080498d8
_n51_wifi_core_code_fffffff0080498d8:
// 0xfffffff0080498d8: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff0080498dc
_n51_wifi_core_code_fffffff0080498dc:
// 0xfffffff0080498dc: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080498e0
_n51_wifi_core_code_fffffff0080498e0:
// 0xfffffff0080498e0: add x1, x1, #0xb99
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #650
.globl _n51_wifi_core_code_fffffff0080498e4
_n51_wifi_core_code_fffffff0080498e4:
// 0xfffffff0080498e4: mov w2, #0x28
mov w2, #0x28
.globl _n51_wifi_core_code_fffffff0080498e8
_n51_wifi_core_code_fffffff0080498e8:
// 0xfffffff0080498e8: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff0080498ec
_n51_wifi_core_code_fffffff0080498ec:
// 0xfffffff0080498ec: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff0080498f0
_n51_wifi_core_code_fffffff0080498f0:
// 0xfffffff0080498f0: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff0080498f4
_n51_wifi_core_code_fffffff0080498f4:
// 0xfffffff0080498f4: cbz w8, #0xfffffff00804a0d0
cbz w8, _n51_wifi_core_code_fffffff00804a0d0
.globl _n51_wifi_core_code_fffffff0080498f8
_n51_wifi_core_code_fffffff0080498f8:
// 0xfffffff0080498f8: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff0080498fc
_n51_wifi_core_code_fffffff0080498fc:
// 0xfffffff0080498fc: adrp x3, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049900
_n51_wifi_core_code_fffffff008049900:
// 0xfffffff008049900: add x3, x3, #0x179
adrp x3, L_n51_provision_string_fffffff007254179@PAGE
add x3, x3, L_n51_provision_string_fffffff007254179@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049904
_n51_wifi_core_code_fffffff008049904:
// 0xfffffff008049904: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008049908
_n51_wifi_core_code_fffffff008049908:
// 0xfffffff008049908: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804990c
_n51_wifi_core_code_fffffff00804990c:
// 0xfffffff00804990c: mov w5, #0x28
mov w5, #0x28
.globl _n51_wifi_core_code_fffffff008049910
_n51_wifi_core_code_fffffff008049910:
// 0xfffffff008049910: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049914
_n51_wifi_core_code_fffffff008049914:
// 0xfffffff008049914: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff008049918
_n51_wifi_core_code_fffffff008049918:
// 0xfffffff008049918: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff00804991c
_n51_wifi_core_code_fffffff00804991c:
// 0xfffffff00804991c: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049920
_n51_wifi_core_code_fffffff008049920:
// 0xfffffff008049920: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff008049924
_n51_wifi_core_code_fffffff008049924:
// 0xfffffff008049924: add x9, x19, #0x1e4
add x9, x19, #0x1e4
.globl _n51_wifi_core_code_fffffff008049928
_n51_wifi_core_code_fffffff008049928:
// 0xfffffff008049928: ldrb w10, [x22, x8]
ldrb w10, [x22, x8]
.globl _n51_wifi_core_code_fffffff00804992c
_n51_wifi_core_code_fffffff00804992c:
// 0xfffffff00804992c: strb w10, [x9, x8]
strb w10, [x9, x8]
.globl _n51_wifi_core_code_fffffff008049930
_n51_wifi_core_code_fffffff008049930:
// 0xfffffff008049930: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff008049934
_n51_wifi_core_code_fffffff008049934:
// 0xfffffff008049934: cmp x8, #0x28
cmp x8, #0x28
.globl _n51_wifi_core_code_fffffff008049938
_n51_wifi_core_code_fffffff008049938:
// 0xfffffff008049938: b.ne #0xfffffff008049928
b.ne _n51_wifi_core_code_fffffff008049928
.globl _n51_wifi_core_code_fffffff00804993c
_n51_wifi_core_code_fffffff00804993c:
// 0xfffffff00804993c: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008049940
_n51_wifi_core_code_fffffff008049940:
// 0xfffffff008049940: orr w8, w8, #0x4000
orr w8, w8, #0x4000
.globl _n51_wifi_core_code_fffffff008049944
_n51_wifi_core_code_fffffff008049944:
// 0xfffffff008049944: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff008049948
_n51_wifi_core_code_fffffff008049948:
// 0xfffffff008049948: ldr x0, [x20, #0x28]
ldr x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff00804994c
_n51_wifi_core_code_fffffff00804994c:
// 0xfffffff00804994c: ldr x2, [x24]
ldr x2, [x24]
.globl _n51_wifi_core_code_fffffff008049950
_n51_wifi_core_code_fffffff008049950:
// 0xfffffff008049950: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008049954
_n51_wifi_core_code_fffffff008049954:
// 0xfffffff008049954: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff008049958
_n51_wifi_core_code_fffffff008049958:
// 0xfffffff008049958: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804995c
_n51_wifi_core_code_fffffff00804995c:
// 0xfffffff00804995c: add x1, x1, #0x241
adrp x1, L_n51_provision_string_fffffff007254241@PAGE
add x1, x1, L_n51_provision_string_fffffff007254241@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049960
_n51_wifi_core_code_fffffff008049960:
// 0xfffffff008049960: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff008049964
_n51_wifi_core_code_fffffff008049964:
// 0xfffffff008049964: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049968
_n51_wifi_core_code_fffffff008049968:
// 0xfffffff008049968: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff00804996c
_n51_wifi_core_code_fffffff00804996c:
// 0xfffffff00804996c: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008049970
_n51_wifi_core_code_fffffff008049970:
// 0xfffffff008049970: cbz x0, #0xfffffff008049a90
cbz x0, _n51_wifi_core_code_fffffff008049a90
.globl _n51_wifi_core_code_fffffff008049974
_n51_wifi_core_code_fffffff008049974:
// 0xfffffff008049974: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008049978
_n51_wifi_core_code_fffffff008049978:
// 0xfffffff008049978: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804997c
_n51_wifi_core_code_fffffff00804997c:
// 0xfffffff00804997c: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008049980
_n51_wifi_core_code_fffffff008049980:
// 0xfffffff008049980: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049984
_n51_wifi_core_code_fffffff008049984:
// 0xfffffff008049984: cmp w0, #0x10
cmp w0, #0x10
.globl _n51_wifi_core_code_fffffff008049988
_n51_wifi_core_code_fffffff008049988:
// 0xfffffff008049988: b.ne #0xfffffff008049ad0
b.ne _n51_wifi_core_code_fffffff008049ad0
.globl _n51_wifi_core_code_fffffff00804998c
_n51_wifi_core_code_fffffff00804998c:
// 0xfffffff00804998c: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049990
_n51_wifi_core_code_fffffff008049990:
// 0xfffffff008049990: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008049994
_n51_wifi_core_code_fffffff008049994:
// 0xfffffff008049994: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff008049998
_n51_wifi_core_code_fffffff008049998:
// 0xfffffff008049998: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00804999c
_n51_wifi_core_code_fffffff00804999c:
// 0xfffffff00804999c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080499a0
_n51_wifi_core_code_fffffff0080499a0:
// 0xfffffff0080499a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080499a4
_n51_wifi_core_code_fffffff0080499a4:
// 0xfffffff0080499a4: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff0080499a8
_n51_wifi_core_code_fffffff0080499a8:
// 0xfffffff0080499a8: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080499ac
_n51_wifi_core_code_fffffff0080499ac:
// 0xfffffff0080499ac: add x1, x1, #0xad3
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #452
.globl _n51_wifi_core_code_fffffff0080499b0
_n51_wifi_core_code_fffffff0080499b0:
// 0xfffffff0080499b0: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff0080499b4
_n51_wifi_core_code_fffffff0080499b4:
// 0xfffffff0080499b4: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff0080499b8
_n51_wifi_core_code_fffffff0080499b8:
// 0xfffffff0080499b8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff0080499bc
_n51_wifi_core_code_fffffff0080499bc:
// 0xfffffff0080499bc: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff0080499c0
_n51_wifi_core_code_fffffff0080499c0:
// 0xfffffff0080499c0: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080499c4
_n51_wifi_core_code_fffffff0080499c4:
// 0xfffffff0080499c4: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff0080499c8
_n51_wifi_core_code_fffffff0080499c8:
// 0xfffffff0080499c8: cbz w8, #0xfffffff008049d0c
cbz w8, _n51_wifi_core_code_fffffff008049d0c
.globl _n51_wifi_core_code_fffffff0080499cc
_n51_wifi_core_code_fffffff0080499cc:
// 0xfffffff0080499cc: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff0080499d0
_n51_wifi_core_code_fffffff0080499d0:
// 0xfffffff0080499d0: b.lt #0xfffffff0080499dc
b.lt _n51_wifi_core_code_fffffff0080499dc
.globl _n51_wifi_core_code_fffffff0080499d4
_n51_wifi_core_code_fffffff0080499d4:
// 0xfffffff0080499d4: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff0080499d8
_n51_wifi_core_code_fffffff0080499d8:
// 0xfffffff0080499d8: tbnz w8, #7, #0xfffffff00804a278
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a278
.globl _n51_wifi_core_code_fffffff0080499dc
_n51_wifi_core_code_fffffff0080499dc:
// 0xfffffff0080499dc: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff0080499e0
_n51_wifi_core_code_fffffff0080499e0:
// 0xfffffff0080499e0: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff0080499e4
_n51_wifi_core_code_fffffff0080499e4:
// 0xfffffff0080499e4: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080499e8
_n51_wifi_core_code_fffffff0080499e8:
// 0xfffffff0080499e8: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff0080499ec
_n51_wifi_core_code_fffffff0080499ec:
// 0xfffffff0080499ec: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff0080499f0
_n51_wifi_core_code_fffffff0080499f0:
// 0xfffffff0080499f0: mov w5, #0x10
mov w5, #0x10
.globl _n51_wifi_core_code_fffffff0080499f4
_n51_wifi_core_code_fffffff0080499f4:
// 0xfffffff0080499f4: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff0080499f8
_n51_wifi_core_code_fffffff0080499f8:
// 0xfffffff0080499f8: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff0080499fc
_n51_wifi_core_code_fffffff0080499fc:
// 0xfffffff0080499fc: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049a00
_n51_wifi_core_code_fffffff008049a00:
// 0xfffffff008049a00: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049a04
_n51_wifi_core_code_fffffff008049a04:
// 0xfffffff008049a04: ldrb w8, [x22]
ldrb w8, [x22]
.globl _n51_wifi_core_code_fffffff008049a08
_n51_wifi_core_code_fffffff008049a08:
// 0xfffffff008049a08: strb w8, [x19, #0xc1]
strb w8, [x19, #0xc1]
.globl _n51_wifi_core_code_fffffff008049a0c
_n51_wifi_core_code_fffffff008049a0c:
// 0xfffffff008049a0c: ldrb w8, [x22, #1]
ldrb w8, [x22, #1]
.globl _n51_wifi_core_code_fffffff008049a10
_n51_wifi_core_code_fffffff008049a10:
// 0xfffffff008049a10: strb w8, [x19, #0xc2]
strb w8, [x19, #0xc2]
.globl _n51_wifi_core_code_fffffff008049a14
_n51_wifi_core_code_fffffff008049a14:
// 0xfffffff008049a14: ldrb w8, [x22, #2]
ldrb w8, [x22, #2]
.globl _n51_wifi_core_code_fffffff008049a18
_n51_wifi_core_code_fffffff008049a18:
// 0xfffffff008049a18: strb w8, [x19, #0xc3]
strb w8, [x19, #0xc3]
.globl _n51_wifi_core_code_fffffff008049a1c
_n51_wifi_core_code_fffffff008049a1c:
// 0xfffffff008049a1c: ldrb w8, [x22, #3]
ldrb w8, [x22, #3]
.globl _n51_wifi_core_code_fffffff008049a20
_n51_wifi_core_code_fffffff008049a20:
// 0xfffffff008049a20: strb w8, [x19, #0xc4]
strb w8, [x19, #0xc4]
.globl _n51_wifi_core_code_fffffff008049a24
_n51_wifi_core_code_fffffff008049a24:
// 0xfffffff008049a24: ldrb w8, [x22, #4]
ldrb w8, [x22, #4]
.globl _n51_wifi_core_code_fffffff008049a28
_n51_wifi_core_code_fffffff008049a28:
// 0xfffffff008049a28: strb w8, [x19, #0xc5]
strb w8, [x19, #0xc5]
.globl _n51_wifi_core_code_fffffff008049a2c
_n51_wifi_core_code_fffffff008049a2c:
// 0xfffffff008049a2c: ldrb w8, [x22, #5]
ldrb w8, [x22, #5]
.globl _n51_wifi_core_code_fffffff008049a30
_n51_wifi_core_code_fffffff008049a30:
// 0xfffffff008049a30: strb w8, [x19, #0xc6]
strb w8, [x19, #0xc6]
.globl _n51_wifi_core_code_fffffff008049a34
_n51_wifi_core_code_fffffff008049a34:
// 0xfffffff008049a34: ldrb w8, [x22, #6]
ldrb w8, [x22, #6]
.globl _n51_wifi_core_code_fffffff008049a38
_n51_wifi_core_code_fffffff008049a38:
// 0xfffffff008049a38: strb w8, [x19, #0xc7]
strb w8, [x19, #0xc7]
.globl _n51_wifi_core_code_fffffff008049a3c
_n51_wifi_core_code_fffffff008049a3c:
// 0xfffffff008049a3c: ldrb w8, [x22, #7]
ldrb w8, [x22, #7]
.globl _n51_wifi_core_code_fffffff008049a40
_n51_wifi_core_code_fffffff008049a40:
// 0xfffffff008049a40: strb w8, [x19, #0xc8]
strb w8, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff008049a44
_n51_wifi_core_code_fffffff008049a44:
// 0xfffffff008049a44: ldrb w8, [x22, #8]
ldrb w8, [x22, #8]
.globl _n51_wifi_core_code_fffffff008049a48
_n51_wifi_core_code_fffffff008049a48:
// 0xfffffff008049a48: strb w8, [x19, #0xc9]
strb w8, [x19, #0xc9]
.globl _n51_wifi_core_code_fffffff008049a4c
_n51_wifi_core_code_fffffff008049a4c:
// 0xfffffff008049a4c: ldrb w8, [x22, #9]
ldrb w8, [x22, #9]
.globl _n51_wifi_core_code_fffffff008049a50
_n51_wifi_core_code_fffffff008049a50:
// 0xfffffff008049a50: strb w8, [x19, #0xca]
strb w8, [x19, #0xca]
.globl _n51_wifi_core_code_fffffff008049a54
_n51_wifi_core_code_fffffff008049a54:
// 0xfffffff008049a54: ldrb w8, [x22, #0xa]
ldrb w8, [x22, #0xa]
.globl _n51_wifi_core_code_fffffff008049a58
_n51_wifi_core_code_fffffff008049a58:
// 0xfffffff008049a58: strb w8, [x19, #0xcb]
strb w8, [x19, #0xcb]
.globl _n51_wifi_core_code_fffffff008049a5c
_n51_wifi_core_code_fffffff008049a5c:
// 0xfffffff008049a5c: ldrb w8, [x22, #0xb]
ldrb w8, [x22, #0xb]
.globl _n51_wifi_core_code_fffffff008049a60
_n51_wifi_core_code_fffffff008049a60:
// 0xfffffff008049a60: strb w8, [x19, #0xcc]
strb w8, [x19, #0xcc]
.globl _n51_wifi_core_code_fffffff008049a64
_n51_wifi_core_code_fffffff008049a64:
// 0xfffffff008049a64: ldrb w8, [x22, #0xc]
ldrb w8, [x22, #0xc]
.globl _n51_wifi_core_code_fffffff008049a68
_n51_wifi_core_code_fffffff008049a68:
// 0xfffffff008049a68: strb w8, [x19, #0xcd]
strb w8, [x19, #0xcd]
.globl _n51_wifi_core_code_fffffff008049a6c
_n51_wifi_core_code_fffffff008049a6c:
// 0xfffffff008049a6c: ldrb w8, [x22, #0xd]
ldrb w8, [x22, #0xd]
.globl _n51_wifi_core_code_fffffff008049a70
_n51_wifi_core_code_fffffff008049a70:
// 0xfffffff008049a70: strb w8, [x19, #0xce]
strb w8, [x19, #0xce]
.globl _n51_wifi_core_code_fffffff008049a74
_n51_wifi_core_code_fffffff008049a74:
// 0xfffffff008049a74: ldrb w8, [x22, #0xe]
ldrb w8, [x22, #0xe]
.globl _n51_wifi_core_code_fffffff008049a78
_n51_wifi_core_code_fffffff008049a78:
// 0xfffffff008049a78: strb w8, [x19, #0xcf]
strb w8, [x19, #0xcf]
.globl _n51_wifi_core_code_fffffff008049a7c
_n51_wifi_core_code_fffffff008049a7c:
// 0xfffffff008049a7c: ldrb w8, [x22, #0xf]
ldrb w8, [x22, #0xf]
.globl _n51_wifi_core_code_fffffff008049a80
_n51_wifi_core_code_fffffff008049a80:
// 0xfffffff008049a80: strb w8, [x19, #0xd0]
strb w8, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff008049a84
_n51_wifi_core_code_fffffff008049a84:
// 0xfffffff008049a84: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008049a88
_n51_wifi_core_code_fffffff008049a88:
// 0xfffffff008049a88: orr w8, w8, #0x80
orr w8, w8, #0x80
.globl _n51_wifi_core_code_fffffff008049a8c
_n51_wifi_core_code_fffffff008049a8c:
// 0xfffffff008049a8c: b #0xfffffff008049df0
b _n51_wifi_core_code_fffffff008049df0
.globl _n51_wifi_core_code_fffffff008049a90
_n51_wifi_core_code_fffffff008049a90:
// 0xfffffff008049a90: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049a94
_n51_wifi_core_code_fffffff008049a94:
// 0xfffffff008049a94: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008049a98
_n51_wifi_core_code_fffffff008049a98:
// 0xfffffff008049a98: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008049a9c
_n51_wifi_core_code_fffffff008049a9c:
// 0xfffffff008049a9c: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008049aa0
_n51_wifi_core_code_fffffff008049aa0:
// 0xfffffff008049aa0: b.lt #0xfffffff008049df4
b.lt _n51_wifi_core_code_fffffff008049df4
.globl _n51_wifi_core_code_fffffff008049aa4
_n51_wifi_core_code_fffffff008049aa4:
// 0xfffffff008049aa4: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008049aa8
_n51_wifi_core_code_fffffff008049aa8:
// 0xfffffff008049aa8: tbz w8, #7, #0xfffffff008049df4
tbz w8, #7, _n51_wifi_core_code_fffffff008049df4
.globl _n51_wifi_core_code_fffffff008049aac
_n51_wifi_core_code_fffffff008049aac:
// 0xfffffff008049aac: mov w8, #0x4e2
mov w8, #0x4e2
.globl _n51_wifi_core_code_fffffff008049ab0
_n51_wifi_core_code_fffffff008049ab0:
// 0xfffffff008049ab0: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049ab4
_n51_wifi_core_code_fffffff008049ab4:
// 0xfffffff008049ab4: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049ab8
_n51_wifi_core_code_fffffff008049ab8:
// 0xfffffff008049ab8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008049abc
_n51_wifi_core_code_fffffff008049abc:
// 0xfffffff008049abc: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049ac0
_n51_wifi_core_code_fffffff008049ac0:
// 0xfffffff008049ac0: add x2, x2, #0x3eb
adrp x2, L_n51_provision_string_fffffff0072543eb@PAGE
add x2, x2, L_n51_provision_string_fffffff0072543eb@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049ac4
_n51_wifi_core_code_fffffff008049ac4:
// 0xfffffff008049ac4: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff008049ac8
_n51_wifi_core_code_fffffff008049ac8:
// 0xfffffff008049ac8: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff008049acc
_n51_wifi_core_code_fffffff008049acc:
// 0xfffffff008049acc: b #0xfffffff008049df4
b _n51_wifi_core_code_fffffff008049df4
.globl _n51_wifi_core_code_fffffff008049ad0
_n51_wifi_core_code_fffffff008049ad0:
// 0xfffffff008049ad0: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049ad4
_n51_wifi_core_code_fffffff008049ad4:
// 0xfffffff008049ad4: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008049ad8
_n51_wifi_core_code_fffffff008049ad8:
// 0xfffffff008049ad8: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049adc
_n51_wifi_core_code_fffffff008049adc:
// 0xfffffff008049adc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049ae0
_n51_wifi_core_code_fffffff008049ae0:
// 0xfffffff008049ae0: cmp w0, #0x20
cmp w0, #0x20
.globl _n51_wifi_core_code_fffffff008049ae4
_n51_wifi_core_code_fffffff008049ae4:
// 0xfffffff008049ae4: b.ne #0xfffffff008049c6c
b.ne _n51_wifi_core_code_fffffff008049c6c
.globl _n51_wifi_core_code_fffffff008049ae8
_n51_wifi_core_code_fffffff008049ae8:
// 0xfffffff008049ae8: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049aec
_n51_wifi_core_code_fffffff008049aec:
// 0xfffffff008049aec: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008049af0
_n51_wifi_core_code_fffffff008049af0:
// 0xfffffff008049af0: mov w2, #0x20
mov w2, #0x20
.globl _n51_wifi_core_code_fffffff008049af4
_n51_wifi_core_code_fffffff008049af4:
// 0xfffffff008049af4: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008049af8
_n51_wifi_core_code_fffffff008049af8:
// 0xfffffff008049af8: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049afc
_n51_wifi_core_code_fffffff008049afc:
// 0xfffffff008049afc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049b00
_n51_wifi_core_code_fffffff008049b00:
// 0xfffffff008049b00: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008049b04
_n51_wifi_core_code_fffffff008049b04:
// 0xfffffff008049b04: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008049b08
_n51_wifi_core_code_fffffff008049b08:
// 0xfffffff008049b08: add x1, x1, #0xb19
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #522
.globl _n51_wifi_core_code_fffffff008049b0c
_n51_wifi_core_code_fffffff008049b0c:
// 0xfffffff008049b0c: mov w2, #0x20
mov w2, #0x20
.globl _n51_wifi_core_code_fffffff008049b10
_n51_wifi_core_code_fffffff008049b10:
// 0xfffffff008049b10: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008049b14
_n51_wifi_core_code_fffffff008049b14:
// 0xfffffff008049b14: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008049b18
_n51_wifi_core_code_fffffff008049b18:
// 0xfffffff008049b18: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049b1c
_n51_wifi_core_code_fffffff008049b1c:
// 0xfffffff008049b1c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008049b20
_n51_wifi_core_code_fffffff008049b20:
// 0xfffffff008049b20: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff008049b24
_n51_wifi_core_code_fffffff008049b24:
// 0xfffffff008049b24: cbz w8, #0xfffffff008049f94
cbz w8, _n51_wifi_core_code_fffffff008049f94
.globl _n51_wifi_core_code_fffffff008049b28
_n51_wifi_core_code_fffffff008049b28:
// 0xfffffff008049b28: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff008049b2c
_n51_wifi_core_code_fffffff008049b2c:
// 0xfffffff008049b2c: b.lt #0xfffffff008049b38
b.lt _n51_wifi_core_code_fffffff008049b38
.globl _n51_wifi_core_code_fffffff008049b30
_n51_wifi_core_code_fffffff008049b30:
// 0xfffffff008049b30: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff008049b34
_n51_wifi_core_code_fffffff008049b34:
// 0xfffffff008049b34: tbnz w8, #7, #0xfffffff00804a360
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a360
.globl _n51_wifi_core_code_fffffff008049b38
_n51_wifi_core_code_fffffff008049b38:
// 0xfffffff008049b38: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008049b3c
_n51_wifi_core_code_fffffff008049b3c:
// 0xfffffff008049b3c: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008049b40
_n51_wifi_core_code_fffffff008049b40:
// 0xfffffff008049b40: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049b44
_n51_wifi_core_code_fffffff008049b44:
// 0xfffffff008049b44: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008049b48
_n51_wifi_core_code_fffffff008049b48:
// 0xfffffff008049b48: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049b4c
_n51_wifi_core_code_fffffff008049b4c:
// 0xfffffff008049b4c: mov w5, #0x20
mov w5, #0x20
.globl _n51_wifi_core_code_fffffff008049b50
_n51_wifi_core_code_fffffff008049b50:
// 0xfffffff008049b50: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049b54
_n51_wifi_core_code_fffffff008049b54:
// 0xfffffff008049b54: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff008049b58
_n51_wifi_core_code_fffffff008049b58:
// 0xfffffff008049b58: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049b5c
_n51_wifi_core_code_fffffff008049b5c:
// 0xfffffff008049b5c: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049b60
_n51_wifi_core_code_fffffff008049b60:
// 0xfffffff008049b60: ldrb w8, [x22]
ldrb w8, [x22]
.globl _n51_wifi_core_code_fffffff008049b64
_n51_wifi_core_code_fffffff008049b64:
// 0xfffffff008049b64: strb w8, [x19, #0x107]
strb w8, [x19, #0x107]
.globl _n51_wifi_core_code_fffffff008049b68
_n51_wifi_core_code_fffffff008049b68:
// 0xfffffff008049b68: ldrb w8, [x22, #1]
ldrb w8, [x22, #1]
.globl _n51_wifi_core_code_fffffff008049b6c
_n51_wifi_core_code_fffffff008049b6c:
// 0xfffffff008049b6c: strb w8, [x19, #0x108]
strb w8, [x19, #0x108]
.globl _n51_wifi_core_code_fffffff008049b70
_n51_wifi_core_code_fffffff008049b70:
// 0xfffffff008049b70: ldrb w8, [x22, #2]
ldrb w8, [x22, #2]
.globl _n51_wifi_core_code_fffffff008049b74
_n51_wifi_core_code_fffffff008049b74:
// 0xfffffff008049b74: strb w8, [x19, #0x109]
strb w8, [x19, #0x109]
.globl _n51_wifi_core_code_fffffff008049b78
_n51_wifi_core_code_fffffff008049b78:
// 0xfffffff008049b78: ldrb w8, [x22, #3]
ldrb w8, [x22, #3]
.globl _n51_wifi_core_code_fffffff008049b7c
_n51_wifi_core_code_fffffff008049b7c:
// 0xfffffff008049b7c: strb w8, [x19, #0x10a]
strb w8, [x19, #0x10a]
.globl _n51_wifi_core_code_fffffff008049b80
_n51_wifi_core_code_fffffff008049b80:
// 0xfffffff008049b80: ldrb w8, [x22, #4]
ldrb w8, [x22, #4]
.globl _n51_wifi_core_code_fffffff008049b84
_n51_wifi_core_code_fffffff008049b84:
// 0xfffffff008049b84: strb w8, [x19, #0x117]
strb w8, [x19, #0x117]
.globl _n51_wifi_core_code_fffffff008049b88
_n51_wifi_core_code_fffffff008049b88:
// 0xfffffff008049b88: ldrb w8, [x22, #5]
ldrb w8, [x22, #5]
.globl _n51_wifi_core_code_fffffff008049b8c
_n51_wifi_core_code_fffffff008049b8c:
// 0xfffffff008049b8c: strb w8, [x19, #0x118]
strb w8, [x19, #0x118]
.globl _n51_wifi_core_code_fffffff008049b90
_n51_wifi_core_code_fffffff008049b90:
// 0xfffffff008049b90: ldrb w8, [x22, #6]
ldrb w8, [x22, #6]
.globl _n51_wifi_core_code_fffffff008049b94
_n51_wifi_core_code_fffffff008049b94:
// 0xfffffff008049b94: strb w8, [x19, #0x119]
strb w8, [x19, #0x119]
.globl _n51_wifi_core_code_fffffff008049b98
_n51_wifi_core_code_fffffff008049b98:
// 0xfffffff008049b98: ldrb w8, [x22, #7]
ldrb w8, [x22, #7]
.globl _n51_wifi_core_code_fffffff008049b9c
_n51_wifi_core_code_fffffff008049b9c:
// 0xfffffff008049b9c: strb w8, [x19, #0x11a]
strb w8, [x19, #0x11a]
.globl _n51_wifi_core_code_fffffff008049ba0
_n51_wifi_core_code_fffffff008049ba0:
// 0xfffffff008049ba0: ldrb w8, [x22, #8]
ldrb w8, [x22, #8]
.globl _n51_wifi_core_code_fffffff008049ba4
_n51_wifi_core_code_fffffff008049ba4:
// 0xfffffff008049ba4: strb w8, [x19, #0x10b]
strb w8, [x19, #0x10b]
.globl _n51_wifi_core_code_fffffff008049ba8
_n51_wifi_core_code_fffffff008049ba8:
// 0xfffffff008049ba8: ldrb w8, [x22, #9]
ldrb w8, [x22, #9]
.globl _n51_wifi_core_code_fffffff008049bac
_n51_wifi_core_code_fffffff008049bac:
// 0xfffffff008049bac: strb w8, [x19, #0x10c]
strb w8, [x19, #0x10c]
.globl _n51_wifi_core_code_fffffff008049bb0
_n51_wifi_core_code_fffffff008049bb0:
// 0xfffffff008049bb0: ldrb w8, [x22, #0xa]
ldrb w8, [x22, #0xa]
.globl _n51_wifi_core_code_fffffff008049bb4
_n51_wifi_core_code_fffffff008049bb4:
// 0xfffffff008049bb4: strb w8, [x19, #0x10d]
strb w8, [x19, #0x10d]
.globl _n51_wifi_core_code_fffffff008049bb8
_n51_wifi_core_code_fffffff008049bb8:
// 0xfffffff008049bb8: ldrb w8, [x22, #0xb]
ldrb w8, [x22, #0xb]
.globl _n51_wifi_core_code_fffffff008049bbc
_n51_wifi_core_code_fffffff008049bbc:
// 0xfffffff008049bbc: strb w8, [x19, #0x10e]
strb w8, [x19, #0x10e]
.globl _n51_wifi_core_code_fffffff008049bc0
_n51_wifi_core_code_fffffff008049bc0:
// 0xfffffff008049bc0: ldrb w8, [x22, #0xc]
ldrb w8, [x22, #0xc]
.globl _n51_wifi_core_code_fffffff008049bc4
_n51_wifi_core_code_fffffff008049bc4:
// 0xfffffff008049bc4: strb w8, [x19, #0x11b]
strb w8, [x19, #0x11b]
.globl _n51_wifi_core_code_fffffff008049bc8
_n51_wifi_core_code_fffffff008049bc8:
// 0xfffffff008049bc8: ldrb w8, [x22, #0xd]
ldrb w8, [x22, #0xd]
.globl _n51_wifi_core_code_fffffff008049bcc
_n51_wifi_core_code_fffffff008049bcc:
// 0xfffffff008049bcc: strb w8, [x19, #0x11c]
strb w8, [x19, #0x11c]
.globl _n51_wifi_core_code_fffffff008049bd0
_n51_wifi_core_code_fffffff008049bd0:
// 0xfffffff008049bd0: ldrb w8, [x22, #0xe]
ldrb w8, [x22, #0xe]
.globl _n51_wifi_core_code_fffffff008049bd4
_n51_wifi_core_code_fffffff008049bd4:
// 0xfffffff008049bd4: strb w8, [x19, #0x11d]
strb w8, [x19, #0x11d]
.globl _n51_wifi_core_code_fffffff008049bd8
_n51_wifi_core_code_fffffff008049bd8:
// 0xfffffff008049bd8: ldrb w8, [x22, #0xf]
ldrb w8, [x22, #0xf]
.globl _n51_wifi_core_code_fffffff008049bdc
_n51_wifi_core_code_fffffff008049bdc:
// 0xfffffff008049bdc: strb w8, [x19, #0x11e]
strb w8, [x19, #0x11e]
.globl _n51_wifi_core_code_fffffff008049be0
_n51_wifi_core_code_fffffff008049be0:
// 0xfffffff008049be0: ldrb w8, [x22, #0x10]
ldrb w8, [x22, #0x10]
.globl _n51_wifi_core_code_fffffff008049be4
_n51_wifi_core_code_fffffff008049be4:
// 0xfffffff008049be4: strb w8, [x19, #0x10f]
strb w8, [x19, #0x10f]
.globl _n51_wifi_core_code_fffffff008049be8
_n51_wifi_core_code_fffffff008049be8:
// 0xfffffff008049be8: ldrb w8, [x22, #0x11]
ldrb w8, [x22, #0x11]
.globl _n51_wifi_core_code_fffffff008049bec
_n51_wifi_core_code_fffffff008049bec:
// 0xfffffff008049bec: strb w8, [x19, #0x110]
strb w8, [x19, #0x110]
.globl _n51_wifi_core_code_fffffff008049bf0
_n51_wifi_core_code_fffffff008049bf0:
// 0xfffffff008049bf0: ldrb w8, [x22, #0x12]
ldrb w8, [x22, #0x12]
.globl _n51_wifi_core_code_fffffff008049bf4
_n51_wifi_core_code_fffffff008049bf4:
// 0xfffffff008049bf4: strb w8, [x19, #0x111]
strb w8, [x19, #0x111]
.globl _n51_wifi_core_code_fffffff008049bf8
_n51_wifi_core_code_fffffff008049bf8:
// 0xfffffff008049bf8: ldrb w8, [x22, #0x13]
ldrb w8, [x22, #0x13]
.globl _n51_wifi_core_code_fffffff008049bfc
_n51_wifi_core_code_fffffff008049bfc:
// 0xfffffff008049bfc: strb w8, [x19, #0x112]
strb w8, [x19, #0x112]
.globl _n51_wifi_core_code_fffffff008049c00
_n51_wifi_core_code_fffffff008049c00:
// 0xfffffff008049c00: ldrb w8, [x22, #0x14]
ldrb w8, [x22, #0x14]
.globl _n51_wifi_core_code_fffffff008049c04
_n51_wifi_core_code_fffffff008049c04:
// 0xfffffff008049c04: strb w8, [x19, #0x11f]
strb w8, [x19, #0x11f]
.globl _n51_wifi_core_code_fffffff008049c08
_n51_wifi_core_code_fffffff008049c08:
// 0xfffffff008049c08: ldrb w8, [x22, #0x15]
ldrb w8, [x22, #0x15]
.globl _n51_wifi_core_code_fffffff008049c0c
_n51_wifi_core_code_fffffff008049c0c:
// 0xfffffff008049c0c: strb w8, [x19, #0x120]
strb w8, [x19, #0x120]
.globl _n51_wifi_core_code_fffffff008049c10
_n51_wifi_core_code_fffffff008049c10:
// 0xfffffff008049c10: ldrb w8, [x22, #0x16]
ldrb w8, [x22, #0x16]
.globl _n51_wifi_core_code_fffffff008049c14
_n51_wifi_core_code_fffffff008049c14:
// 0xfffffff008049c14: strb w8, [x19, #0x121]
strb w8, [x19, #0x121]
.globl _n51_wifi_core_code_fffffff008049c18
_n51_wifi_core_code_fffffff008049c18:
// 0xfffffff008049c18: ldrb w8, [x22, #0x17]
ldrb w8, [x22, #0x17]
.globl _n51_wifi_core_code_fffffff008049c1c
_n51_wifi_core_code_fffffff008049c1c:
// 0xfffffff008049c1c: strb w8, [x19, #0x122]
strb w8, [x19, #0x122]
.globl _n51_wifi_core_code_fffffff008049c20
_n51_wifi_core_code_fffffff008049c20:
// 0xfffffff008049c20: ldrb w8, [x22, #0x18]
ldrb w8, [x22, #0x18]
.globl _n51_wifi_core_code_fffffff008049c24
_n51_wifi_core_code_fffffff008049c24:
// 0xfffffff008049c24: strb w8, [x19, #0x113]
strb w8, [x19, #0x113]
.globl _n51_wifi_core_code_fffffff008049c28
_n51_wifi_core_code_fffffff008049c28:
// 0xfffffff008049c28: ldrb w8, [x22, #0x19]
ldrb w8, [x22, #0x19]
.globl _n51_wifi_core_code_fffffff008049c2c
_n51_wifi_core_code_fffffff008049c2c:
// 0xfffffff008049c2c: strb w8, [x19, #0x114]
strb w8, [x19, #0x114]
.globl _n51_wifi_core_code_fffffff008049c30
_n51_wifi_core_code_fffffff008049c30:
// 0xfffffff008049c30: ldrb w8, [x22, #0x1a]
ldrb w8, [x22, #0x1a]
.globl _n51_wifi_core_code_fffffff008049c34
_n51_wifi_core_code_fffffff008049c34:
// 0xfffffff008049c34: strb w8, [x19, #0x115]
strb w8, [x19, #0x115]
.globl _n51_wifi_core_code_fffffff008049c38
_n51_wifi_core_code_fffffff008049c38:
// 0xfffffff008049c38: ldrb w8, [x22, #0x1b]
ldrb w8, [x22, #0x1b]
.globl _n51_wifi_core_code_fffffff008049c3c
_n51_wifi_core_code_fffffff008049c3c:
// 0xfffffff008049c3c: strb w8, [x19, #0x116]
strb w8, [x19, #0x116]
.globl _n51_wifi_core_code_fffffff008049c40
_n51_wifi_core_code_fffffff008049c40:
// 0xfffffff008049c40: ldrb w8, [x22, #0x1c]
ldrb w8, [x22, #0x1c]
.globl _n51_wifi_core_code_fffffff008049c44
_n51_wifi_core_code_fffffff008049c44:
// 0xfffffff008049c44: strb w8, [x19, #0x123]
strb w8, [x19, #0x123]
.globl _n51_wifi_core_code_fffffff008049c48
_n51_wifi_core_code_fffffff008049c48:
// 0xfffffff008049c48: ldrb w8, [x22, #0x1d]
ldrb w8, [x22, #0x1d]
.globl _n51_wifi_core_code_fffffff008049c4c
_n51_wifi_core_code_fffffff008049c4c:
// 0xfffffff008049c4c: strb w8, [x19, #0x124]
strb w8, [x19, #0x124]
.globl _n51_wifi_core_code_fffffff008049c50
_n51_wifi_core_code_fffffff008049c50:
// 0xfffffff008049c50: ldrb w8, [x22, #0x1e]
ldrb w8, [x22, #0x1e]
.globl _n51_wifi_core_code_fffffff008049c54
_n51_wifi_core_code_fffffff008049c54:
// 0xfffffff008049c54: strb w8, [x19, #0x125]
strb w8, [x19, #0x125]
.globl _n51_wifi_core_code_fffffff008049c58
_n51_wifi_core_code_fffffff008049c58:
// 0xfffffff008049c58: ldrb w8, [x22, #0x1f]
ldrb w8, [x22, #0x1f]
.globl _n51_wifi_core_code_fffffff008049c5c
_n51_wifi_core_code_fffffff008049c5c:
// 0xfffffff008049c5c: strb w8, [x19, #0x126]
strb w8, [x19, #0x126]
.globl _n51_wifi_core_code_fffffff008049c60
_n51_wifi_core_code_fffffff008049c60:
// 0xfffffff008049c60: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008049c64
_n51_wifi_core_code_fffffff008049c64:
// 0xfffffff008049c64: orr w8, w8, #0x200
orr w8, w8, #0x200
.globl _n51_wifi_core_code_fffffff008049c68
_n51_wifi_core_code_fffffff008049c68:
// 0xfffffff008049c68: b #0xfffffff008049df0
b _n51_wifi_core_code_fffffff008049df0
.globl _n51_wifi_core_code_fffffff008049c6c
_n51_wifi_core_code_fffffff008049c6c:
// 0xfffffff008049c6c: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049c70
_n51_wifi_core_code_fffffff008049c70:
// 0xfffffff008049c70: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008049c74
_n51_wifi_core_code_fffffff008049c74:
// 0xfffffff008049c74: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049c78
_n51_wifi_core_code_fffffff008049c78:
// 0xfffffff008049c78: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049c7c
_n51_wifi_core_code_fffffff008049c7c:
// 0xfffffff008049c7c: cmp w0, #0x60
cmp w0, #0x60
.globl _n51_wifi_core_code_fffffff008049c80
_n51_wifi_core_code_fffffff008049c80:
// 0xfffffff008049c80: b.ne #0xfffffff008049d54
b.ne _n51_wifi_core_code_fffffff008049d54
.globl _n51_wifi_core_code_fffffff008049c84
_n51_wifi_core_code_fffffff008049c84:
// 0xfffffff008049c84: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049c88
_n51_wifi_core_code_fffffff008049c88:
// 0xfffffff008049c88: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008049c8c
_n51_wifi_core_code_fffffff008049c8c:
// 0xfffffff008049c8c: mov w2, #0x60
mov w2, #0x60
.globl _n51_wifi_core_code_fffffff008049c90
_n51_wifi_core_code_fffffff008049c90:
// 0xfffffff008049c90: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008049c94
_n51_wifi_core_code_fffffff008049c94:
// 0xfffffff008049c94: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049c98
_n51_wifi_core_code_fffffff008049c98:
// 0xfffffff008049c98: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049c9c
_n51_wifi_core_code_fffffff008049c9c:
// 0xfffffff008049c9c: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008049ca0
_n51_wifi_core_code_fffffff008049ca0:
// 0xfffffff008049ca0: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008049ca4
_n51_wifi_core_code_fffffff008049ca4:
// 0xfffffff008049ca4: add x1, x1, #0xb39
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #554
.globl _n51_wifi_core_code_fffffff008049ca8
_n51_wifi_core_code_fffffff008049ca8:
// 0xfffffff008049ca8: mov w2, #0x60
mov w2, #0x60
.globl _n51_wifi_core_code_fffffff008049cac
_n51_wifi_core_code_fffffff008049cac:
// 0xfffffff008049cac: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008049cb0
_n51_wifi_core_code_fffffff008049cb0:
// 0xfffffff008049cb0: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008049cb4
_n51_wifi_core_code_fffffff008049cb4:
// 0xfffffff008049cb4: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049cb8
_n51_wifi_core_code_fffffff008049cb8:
// 0xfffffff008049cb8: cbz w8, #0xfffffff00804a0b8
cbz w8, _n51_wifi_core_code_fffffff00804a0b8
.globl _n51_wifi_core_code_fffffff008049cbc
_n51_wifi_core_code_fffffff008049cbc:
// 0xfffffff008049cbc: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008049cc0
_n51_wifi_core_code_fffffff008049cc0:
// 0xfffffff008049cc0: adrp x3, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049cc4
_n51_wifi_core_code_fffffff008049cc4:
// 0xfffffff008049cc4: add x3, x3, #0x352
adrp x3, L_n51_provision_string_fffffff007254352@PAGE
add x3, x3, L_n51_provision_string_fffffff007254352@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049cc8
_n51_wifi_core_code_fffffff008049cc8:
// 0xfffffff008049cc8: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008049ccc
_n51_wifi_core_code_fffffff008049ccc:
// 0xfffffff008049ccc: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049cd0
_n51_wifi_core_code_fffffff008049cd0:
// 0xfffffff008049cd0: mov w5, #0x60
mov w5, #0x60
.globl _n51_wifi_core_code_fffffff008049cd4
_n51_wifi_core_code_fffffff008049cd4:
// 0xfffffff008049cd4: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049cd8
_n51_wifi_core_code_fffffff008049cd8:
// 0xfffffff008049cd8: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff008049cdc
_n51_wifi_core_code_fffffff008049cdc:
// 0xfffffff008049cdc: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049ce0
_n51_wifi_core_code_fffffff008049ce0:
// 0xfffffff008049ce0: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049ce4
_n51_wifi_core_code_fffffff008049ce4:
// 0xfffffff008049ce4: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff008049ce8
_n51_wifi_core_code_fffffff008049ce8:
// 0xfffffff008049ce8: add x9, x19, #0x184
add x9, x19, #0x184
.globl _n51_wifi_core_code_fffffff008049cec
_n51_wifi_core_code_fffffff008049cec:
// 0xfffffff008049cec: ldrb w10, [x22, x8]
ldrb w10, [x22, x8]
.globl _n51_wifi_core_code_fffffff008049cf0
_n51_wifi_core_code_fffffff008049cf0:
// 0xfffffff008049cf0: strb w10, [x9, x8]
strb w10, [x9, x8]
.globl _n51_wifi_core_code_fffffff008049cf4
_n51_wifi_core_code_fffffff008049cf4:
// 0xfffffff008049cf4: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff008049cf8
_n51_wifi_core_code_fffffff008049cf8:
// 0xfffffff008049cf8: cmp x8, #0x60
cmp x8, #0x60
.globl _n51_wifi_core_code_fffffff008049cfc
_n51_wifi_core_code_fffffff008049cfc:
// 0xfffffff008049cfc: b.ne #0xfffffff008049cec
b.ne _n51_wifi_core_code_fffffff008049cec
.globl _n51_wifi_core_code_fffffff008049d00
_n51_wifi_core_code_fffffff008049d00:
// 0xfffffff008049d00: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008049d04
_n51_wifi_core_code_fffffff008049d04:
// 0xfffffff008049d04: orr w8, w8, #0x2000
orr w8, w8, #0x2000
.globl _n51_wifi_core_code_fffffff008049d08
_n51_wifi_core_code_fffffff008049d08:
// 0xfffffff008049d08: b #0xfffffff008049df0
b _n51_wifi_core_code_fffffff008049df0
.globl _n51_wifi_core_code_fffffff008049d0c
_n51_wifi_core_code_fffffff008049d0c:
// 0xfffffff008049d0c: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff008049d10
_n51_wifi_core_code_fffffff008049d10:
// 0xfffffff008049d10: b.lt #0xfffffff008049df4
b.lt _n51_wifi_core_code_fffffff008049df4
.globl _n51_wifi_core_code_fffffff008049d14
_n51_wifi_core_code_fffffff008049d14:
// 0xfffffff008049d14: mov w8, #0x488
mov w8, #0x488
.globl _n51_wifi_core_code_fffffff008049d18
_n51_wifi_core_code_fffffff008049d18:
// 0xfffffff008049d18: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049d1c
_n51_wifi_core_code_fffffff008049d1c:
// 0xfffffff008049d1c: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049d20
_n51_wifi_core_code_fffffff008049d20:
// 0xfffffff008049d20: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008049d24
_n51_wifi_core_code_fffffff008049d24:
// 0xfffffff008049d24: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049d28
_n51_wifi_core_code_fffffff008049d28:
// 0xfffffff008049d28: add x1, x1, #0x291
adrp x1, L_n51_provision_string_fffffff007254291@PAGE
add x1, x1, L_n51_provision_string_fffffff007254291@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049d2c
_n51_wifi_core_code_fffffff008049d2c:
// 0xfffffff008049d2c: b #0xfffffff00804a150
b _n51_wifi_core_code_fffffff00804a150
.globl _n51_wifi_core_code_fffffff008049d30
_n51_wifi_core_code_fffffff008049d30:
// 0xfffffff008049d30: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff008049d34
_n51_wifi_core_code_fffffff008049d34:
// 0xfffffff008049d34: b.lt #0xfffffff008049948
b.lt _n51_wifi_core_code_fffffff008049948
.globl _n51_wifi_core_code_fffffff008049d38
_n51_wifi_core_code_fffffff008049d38:
// 0xfffffff008049d38: mov w8, #0x43f
mov w8, #0x43f
.globl _n51_wifi_core_code_fffffff008049d3c
_n51_wifi_core_code_fffffff008049d3c:
// 0xfffffff008049d3c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049d40
_n51_wifi_core_code_fffffff008049d40:
// 0xfffffff008049d40: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049d44
_n51_wifi_core_code_fffffff008049d44:
// 0xfffffff008049d44: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008049d48
_n51_wifi_core_code_fffffff008049d48:
// 0xfffffff008049d48: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049d4c
_n51_wifi_core_code_fffffff008049d4c:
// 0xfffffff008049d4c: add x1, x1, #0x135
adrp x1, L_n51_provision_string_fffffff007254135@PAGE
add x1, x1, L_n51_provision_string_fffffff007254135@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049d50
_n51_wifi_core_code_fffffff008049d50:
// 0xfffffff008049d50: b #0xfffffff00804a0f8
b _n51_wifi_core_code_fffffff00804a0f8
.globl _n51_wifi_core_code_fffffff008049d54
_n51_wifi_core_code_fffffff008049d54:
// 0xfffffff008049d54: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049d58
_n51_wifi_core_code_fffffff008049d58:
// 0xfffffff008049d58: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008049d5c
_n51_wifi_core_code_fffffff008049d5c:
// 0xfffffff008049d5c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049d60
_n51_wifi_core_code_fffffff008049d60:
// 0xfffffff008049d60: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049d64
_n51_wifi_core_code_fffffff008049d64:
// 0xfffffff008049d64: cmp w0, #0x30
cmp w0, #0x30
.globl _n51_wifi_core_code_fffffff008049d68
_n51_wifi_core_code_fffffff008049d68:
// 0xfffffff008049d68: b.ne #0xfffffff00804a060
b.ne _n51_wifi_core_code_fffffff00804a060
.globl _n51_wifi_core_code_fffffff008049d6c
_n51_wifi_core_code_fffffff008049d6c:
// 0xfffffff008049d6c: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049d70
_n51_wifi_core_code_fffffff008049d70:
// 0xfffffff008049d70: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008049d74
_n51_wifi_core_code_fffffff008049d74:
// 0xfffffff008049d74: mov w2, #0x30
mov w2, #0x30
.globl _n51_wifi_core_code_fffffff008049d78
_n51_wifi_core_code_fffffff008049d78:
// 0xfffffff008049d78: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008049d7c
_n51_wifi_core_code_fffffff008049d7c:
// 0xfffffff008049d7c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049d80
_n51_wifi_core_code_fffffff008049d80:
// 0xfffffff008049d80: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049d84
_n51_wifi_core_code_fffffff008049d84:
// 0xfffffff008049d84: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008049d88
_n51_wifi_core_code_fffffff008049d88:
// 0xfffffff008049d88: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008049d8c
_n51_wifi_core_code_fffffff008049d8c:
// 0xfffffff008049d8c: add x1, x1, #0xb99
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #650
.globl _n51_wifi_core_code_fffffff008049d90
_n51_wifi_core_code_fffffff008049d90:
// 0xfffffff008049d90: mov w2, #0x30
mov w2, #0x30
.globl _n51_wifi_core_code_fffffff008049d94
_n51_wifi_core_code_fffffff008049d94:
// 0xfffffff008049d94: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008049d98
_n51_wifi_core_code_fffffff008049d98:
// 0xfffffff008049d98: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008049d9c
_n51_wifi_core_code_fffffff008049d9c:
// 0xfffffff008049d9c: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049da0
_n51_wifi_core_code_fffffff008049da0:
// 0xfffffff008049da0: cbz w8, #0xfffffff00804a128
cbz w8, _n51_wifi_core_code_fffffff00804a128
.globl _n51_wifi_core_code_fffffff008049da4
_n51_wifi_core_code_fffffff008049da4:
// 0xfffffff008049da4: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008049da8
_n51_wifi_core_code_fffffff008049da8:
// 0xfffffff008049da8: adrp x3, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049dac
_n51_wifi_core_code_fffffff008049dac:
// 0xfffffff008049dac: add x3, x3, #0x352
adrp x3, L_n51_provision_string_fffffff007254352@PAGE
add x3, x3, L_n51_provision_string_fffffff007254352@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049db0
_n51_wifi_core_code_fffffff008049db0:
// 0xfffffff008049db0: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008049db4
_n51_wifi_core_code_fffffff008049db4:
// 0xfffffff008049db4: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049db8
_n51_wifi_core_code_fffffff008049db8:
// 0xfffffff008049db8: mov w5, #0x30
mov w5, #0x30
.globl _n51_wifi_core_code_fffffff008049dbc
_n51_wifi_core_code_fffffff008049dbc:
// 0xfffffff008049dbc: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049dc0
_n51_wifi_core_code_fffffff008049dc0:
// 0xfffffff008049dc0: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff008049dc4
_n51_wifi_core_code_fffffff008049dc4:
// 0xfffffff008049dc4: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049dc8
_n51_wifi_core_code_fffffff008049dc8:
// 0xfffffff008049dc8: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049dcc
_n51_wifi_core_code_fffffff008049dcc:
// 0xfffffff008049dcc: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff008049dd0
_n51_wifi_core_code_fffffff008049dd0:
// 0xfffffff008049dd0: add x9, x19, #0x20c
add x9, x19, #0x20c
.globl _n51_wifi_core_code_fffffff008049dd4
_n51_wifi_core_code_fffffff008049dd4:
// 0xfffffff008049dd4: ldrb w10, [x22, x8]
ldrb w10, [x22, x8]
.globl _n51_wifi_core_code_fffffff008049dd8
_n51_wifi_core_code_fffffff008049dd8:
// 0xfffffff008049dd8: strb w10, [x9, x8]
strb w10, [x9, x8]
.globl _n51_wifi_core_code_fffffff008049ddc
_n51_wifi_core_code_fffffff008049ddc:
// 0xfffffff008049ddc: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff008049de0
_n51_wifi_core_code_fffffff008049de0:
// 0xfffffff008049de0: cmp x8, #0x30
cmp x8, #0x30
.globl _n51_wifi_core_code_fffffff008049de4
_n51_wifi_core_code_fffffff008049de4:
// 0xfffffff008049de4: b.ne #0xfffffff008049dd4
b.ne _n51_wifi_core_code_fffffff008049dd4
.globl _n51_wifi_core_code_fffffff008049de8
_n51_wifi_core_code_fffffff008049de8:
// 0xfffffff008049de8: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008049dec
_n51_wifi_core_code_fffffff008049dec:
// 0xfffffff008049dec: orr w8, w8, #0x8000
orr w8, w8, #0x8000
.globl _n51_wifi_core_code_fffffff008049df0
_n51_wifi_core_code_fffffff008049df0:
// 0xfffffff008049df0: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff008049df4
_n51_wifi_core_code_fffffff008049df4:
// 0xfffffff008049df4: ldr x0, [x20, #0x28]
ldr x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff008049df8
_n51_wifi_core_code_fffffff008049df8:
// 0xfffffff008049df8: ldr x2, [x24]
ldr x2, [x24]
.globl _n51_wifi_core_code_fffffff008049dfc
_n51_wifi_core_code_fffffff008049dfc:
// 0xfffffff008049dfc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008049e00
_n51_wifi_core_code_fffffff008049e00:
// 0xfffffff008049e00: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff008049e04
_n51_wifi_core_code_fffffff008049e04:
// 0xfffffff008049e04: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049e08
_n51_wifi_core_code_fffffff008049e08:
// 0xfffffff008049e08: add x1, x1, #0x41a
adrp x1, L_n51_provision_string_fffffff00725441a@PAGE
add x1, x1, L_n51_provision_string_fffffff00725441a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049e0c
_n51_wifi_core_code_fffffff008049e0c:
// 0xfffffff008049e0c: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff008049e10
_n51_wifi_core_code_fffffff008049e10:
// 0xfffffff008049e10: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049e14
_n51_wifi_core_code_fffffff008049e14:
// 0xfffffff008049e14: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008049e18
_n51_wifi_core_code_fffffff008049e18:
// 0xfffffff008049e18: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008049e1c
_n51_wifi_core_code_fffffff008049e1c:
// 0xfffffff008049e1c: cbz x0, #0xfffffff008049eb8
cbz x0, _n51_wifi_core_code_fffffff008049eb8
.globl _n51_wifi_core_code_fffffff008049e20
_n51_wifi_core_code_fffffff008049e20:
// 0xfffffff008049e20: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008049e24
_n51_wifi_core_code_fffffff008049e24:
// 0xfffffff008049e24: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008049e28
_n51_wifi_core_code_fffffff008049e28:
// 0xfffffff008049e28: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008049e2c
_n51_wifi_core_code_fffffff008049e2c:
// 0xfffffff008049e2c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049e30
_n51_wifi_core_code_fffffff008049e30:
// 0xfffffff008049e30: cmp w0, #1
cmp w0, #1
.globl _n51_wifi_core_code_fffffff008049e34
_n51_wifi_core_code_fffffff008049e34:
// 0xfffffff008049e34: b.ne #0xfffffff008049ef8
b.ne _n51_wifi_core_code_fffffff008049ef8
.globl _n51_wifi_core_code_fffffff008049e38
_n51_wifi_core_code_fffffff008049e38:
// 0xfffffff008049e38: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008049e3c
_n51_wifi_core_code_fffffff008049e3c:
// 0xfffffff008049e3c: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff008049e40
_n51_wifi_core_code_fffffff008049e40:
// 0xfffffff008049e40: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff008049e44
_n51_wifi_core_code_fffffff008049e44:
// 0xfffffff008049e44: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008049e48
_n51_wifi_core_code_fffffff008049e48:
// 0xfffffff008049e48: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008049e4c
_n51_wifi_core_code_fffffff008049e4c:
// 0xfffffff008049e4c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049e50
_n51_wifi_core_code_fffffff008049e50:
// 0xfffffff008049e50: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008049e54
_n51_wifi_core_code_fffffff008049e54:
// 0xfffffff008049e54: ldrb w10, [x0]
ldrb w10, [x0]
.globl _n51_wifi_core_code_fffffff008049e58
_n51_wifi_core_code_fffffff008049e58:
// 0xfffffff008049e58: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049e5c
_n51_wifi_core_code_fffffff008049e5c:
// 0xfffffff008049e5c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008049e60
_n51_wifi_core_code_fffffff008049e60:
// 0xfffffff008049e60: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008049e64
_n51_wifi_core_code_fffffff008049e64:
// 0xfffffff008049e64: cbz w10, #0xfffffff008049f40
cbz w10, _n51_wifi_core_code_fffffff008049f40
.globl _n51_wifi_core_code_fffffff008049e68
_n51_wifi_core_code_fffffff008049e68:
// 0xfffffff008049e68: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008049e6c
_n51_wifi_core_code_fffffff008049e6c:
// 0xfffffff008049e6c: b.lt #0xfffffff008049e78
b.lt _n51_wifi_core_code_fffffff008049e78
.globl _n51_wifi_core_code_fffffff008049e70
_n51_wifi_core_code_fffffff008049e70:
// 0xfffffff008049e70: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008049e74
_n51_wifi_core_code_fffffff008049e74:
// 0xfffffff008049e74: tbnz w8, #7, #0xfffffff00804a2a0
tbnz w8, #7, _n51_wifi_core_code_fffffff00804a2a0
.globl _n51_wifi_core_code_fffffff008049e78
_n51_wifi_core_code_fffffff008049e78:
// 0xfffffff008049e78: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008049e7c
_n51_wifi_core_code_fffffff008049e7c:
// 0xfffffff008049e7c: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008049e80
_n51_wifi_core_code_fffffff008049e80:
// 0xfffffff008049e80: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049e84
_n51_wifi_core_code_fffffff008049e84:
// 0xfffffff008049e84: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008049e88
_n51_wifi_core_code_fffffff008049e88:
// 0xfffffff008049e88: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff008049e8c
_n51_wifi_core_code_fffffff008049e8c:
// 0xfffffff008049e8c: mov w5, #1
mov w5, #1
.globl _n51_wifi_core_code_fffffff008049e90
_n51_wifi_core_code_fffffff008049e90:
// 0xfffffff008049e90: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008049e94
_n51_wifi_core_code_fffffff008049e94:
// 0xfffffff008049e94: mov x4, x21
mov x4, x21
.globl _n51_wifi_core_code_fffffff008049e98
_n51_wifi_core_code_fffffff008049e98:
// 0xfffffff008049e98: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008049e9c
_n51_wifi_core_code_fffffff008049e9c:
// 0xfffffff008049e9c: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008049ea0
_n51_wifi_core_code_fffffff008049ea0:
// 0xfffffff008049ea0: ldrb w8, [x21]
ldrb w8, [x21]
.globl _n51_wifi_core_code_fffffff008049ea4
_n51_wifi_core_code_fffffff008049ea4:
// 0xfffffff008049ea4: strb w8, [x19, #0x127]
strb w8, [x19, #0x127]
.globl _n51_wifi_core_code_fffffff008049ea8
_n51_wifi_core_code_fffffff008049ea8:
// 0xfffffff008049ea8: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff008049eac
_n51_wifi_core_code_fffffff008049eac:
// 0xfffffff008049eac: orr w8, w8, #0x400
orr w8, w8, #0x400
.globl _n51_wifi_core_code_fffffff008049eb0
_n51_wifi_core_code_fffffff008049eb0:
// 0xfffffff008049eb0: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff008049eb4
_n51_wifi_core_code_fffffff008049eb4:
// 0xfffffff008049eb4: b #0xfffffff008049f48
b _n51_wifi_core_code_fffffff008049f48
.globl _n51_wifi_core_code_fffffff008049eb8
_n51_wifi_core_code_fffffff008049eb8:
// 0xfffffff008049eb8: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049ebc
_n51_wifi_core_code_fffffff008049ebc:
// 0xfffffff008049ebc: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008049ec0
_n51_wifi_core_code_fffffff008049ec0:
// 0xfffffff008049ec0: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008049ec4
_n51_wifi_core_code_fffffff008049ec4:
// 0xfffffff008049ec4: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008049ec8
_n51_wifi_core_code_fffffff008049ec8:
// 0xfffffff008049ec8: b.lt #0xfffffff008049f48
b.lt _n51_wifi_core_code_fffffff008049f48
.globl _n51_wifi_core_code_fffffff008049ecc
_n51_wifi_core_code_fffffff008049ecc:
// 0xfffffff008049ecc: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008049ed0
_n51_wifi_core_code_fffffff008049ed0:
// 0xfffffff008049ed0: tbz w8, #7, #0xfffffff008049f48
tbz w8, #7, _n51_wifi_core_code_fffffff008049f48
.globl _n51_wifi_core_code_fffffff008049ed4
_n51_wifi_core_code_fffffff008049ed4:
// 0xfffffff008049ed4: mov w8, #0x4fe
mov w8, #0x4fe
.globl _n51_wifi_core_code_fffffff008049ed8
_n51_wifi_core_code_fffffff008049ed8:
// 0xfffffff008049ed8: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049edc
_n51_wifi_core_code_fffffff008049edc:
// 0xfffffff008049edc: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049ee0
_n51_wifi_core_code_fffffff008049ee0:
// 0xfffffff008049ee0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008049ee4
_n51_wifi_core_code_fffffff008049ee4:
// 0xfffffff008049ee4: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049ee8
_n51_wifi_core_code_fffffff008049ee8:
// 0xfffffff008049ee8: add x2, x2, #0x4e9
adrp x2, L_n51_provision_string_fffffff0072544e9@PAGE
add x2, x2, L_n51_provision_string_fffffff0072544e9@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049eec
_n51_wifi_core_code_fffffff008049eec:
// 0xfffffff008049eec: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff008049ef0
_n51_wifi_core_code_fffffff008049ef0:
// 0xfffffff008049ef0: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff008049ef4
_n51_wifi_core_code_fffffff008049ef4:
// 0xfffffff008049ef4: b #0xfffffff008049f48
b _n51_wifi_core_code_fffffff008049f48
.globl _n51_wifi_core_code_fffffff008049ef8
_n51_wifi_core_code_fffffff008049ef8:
// 0xfffffff008049ef8: ldr x22, [x20, #0x18]
ldr x22, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049efc
_n51_wifi_core_code_fffffff008049efc:
// 0xfffffff008049efc: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_core_code_fffffff008049f00
_n51_wifi_core_code_fffffff008049f00:
// 0xfffffff008049f00: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008049f04
_n51_wifi_core_code_fffffff008049f04:
// 0xfffffff008049f04: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008049f08
_n51_wifi_core_code_fffffff008049f08:
// 0xfffffff008049f08: b.lt #0xfffffff008049f48
b.lt _n51_wifi_core_code_fffffff008049f48
.globl _n51_wifi_core_code_fffffff008049f0c
_n51_wifi_core_code_fffffff008049f0c:
// 0xfffffff008049f0c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008049f10
_n51_wifi_core_code_fffffff008049f10:
// 0xfffffff008049f10: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008049f14
_n51_wifi_core_code_fffffff008049f14:
// 0xfffffff008049f14: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008049f18
_n51_wifi_core_code_fffffff008049f18:
// 0xfffffff008049f18: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049f1c
_n51_wifi_core_code_fffffff008049f1c:
// 0xfffffff008049f1c: mov w8, #0x4fb
mov w8, #0x4fb
.globl _n51_wifi_core_code_fffffff008049f20
_n51_wifi_core_code_fffffff008049f20:
// 0xfffffff008049f20: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049f24
_n51_wifi_core_code_fffffff008049f24:
// 0xfffffff008049f24: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049f28
_n51_wifi_core_code_fffffff008049f28:
// 0xfffffff008049f28: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008049f2c
_n51_wifi_core_code_fffffff008049f2c:
// 0xfffffff008049f2c: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008049f30
_n51_wifi_core_code_fffffff008049f30:
// 0xfffffff008049f30: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049f34
_n51_wifi_core_code_fffffff008049f34:
// 0xfffffff008049f34: add x1, x1, #0x4a2
adrp x1, L_n51_provision_string_fffffff0072544a2@PAGE
add x1, x1, L_n51_provision_string_fffffff0072544a2@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049f38
_n51_wifi_core_code_fffffff008049f38:
// 0xfffffff008049f38: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049f3c
_n51_wifi_core_code_fffffff008049f3c:
// 0xfffffff008049f3c: b #0xfffffff00804a248
b _n51_wifi_core_code_fffffff00804a248
.globl _n51_wifi_core_code_fffffff008049f40
_n51_wifi_core_code_fffffff008049f40:
// 0xfffffff008049f40: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008049f44
_n51_wifi_core_code_fffffff008049f44:
// 0xfffffff008049f44: b.ge #0xfffffff00804a230
b.ge _n51_wifi_core_code_fffffff00804a230
.globl _n51_wifi_core_code_fffffff008049f48
_n51_wifi_core_code_fffffff008049f48:
// 0xfffffff008049f48: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008049f4c
_n51_wifi_core_code_fffffff008049f4c:
// 0xfffffff008049f4c: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008049f50
_n51_wifi_core_code_fffffff008049f50:
// 0xfffffff008049f50: bl #0xfffffff00804abd0
bl _n51_wifi_core_code_fffffff00804abd0
.globl _n51_wifi_core_code_fffffff008049f54
_n51_wifi_core_code_fffffff008049f54:
// 0xfffffff008049f54: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008049f58
_n51_wifi_core_code_fffffff008049f58:
// 0xfffffff008049f58: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008049f5c
_n51_wifi_core_code_fffffff008049f5c:
// 0xfffffff008049f5c: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008049f60
_n51_wifi_core_code_fffffff008049f60:
// 0xfffffff008049f60: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008049f64
_n51_wifi_core_code_fffffff008049f64:
// 0xfffffff008049f64: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008049f68
_n51_wifi_core_code_fffffff008049f68:
// 0xfffffff008049f68: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff008049f6c
_n51_wifi_core_code_fffffff008049f6c:
// 0xfffffff008049f6c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008049f70
_n51_wifi_core_code_fffffff008049f70:
// 0xfffffff008049f70: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff008049f74
_n51_wifi_core_code_fffffff008049f74:
// 0xfffffff008049f74: b.lt #0xfffffff008049384
b.lt _n51_wifi_core_code_fffffff008049384
.globl _n51_wifi_core_code_fffffff008049f78
_n51_wifi_core_code_fffffff008049f78:
// 0xfffffff008049f78: mov w8, #0x397
mov w8, #0x397
.globl _n51_wifi_core_code_fffffff008049f7c
_n51_wifi_core_code_fffffff008049f7c:
// 0xfffffff008049f7c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049f80
_n51_wifi_core_code_fffffff008049f80:
// 0xfffffff008049f80: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049f84
_n51_wifi_core_code_fffffff008049f84:
// 0xfffffff008049f84: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008049f88
_n51_wifi_core_code_fffffff008049f88:
// 0xfffffff008049f88: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049f8c
_n51_wifi_core_code_fffffff008049f8c:
// 0xfffffff008049f8c: add x1, x1, #0xed5
adrp x1, L_n51_provision_string_fffffff007253ed5@PAGE
add x1, x1, L_n51_provision_string_fffffff007253ed5@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049f90
_n51_wifi_core_code_fffffff008049f90:
// 0xfffffff008049f90: b #0xfffffff00804a120
b _n51_wifi_core_code_fffffff00804a120
.globl _n51_wifi_core_code_fffffff008049f94
_n51_wifi_core_code_fffffff008049f94:
// 0xfffffff008049f94: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff008049f98
_n51_wifi_core_code_fffffff008049f98:
// 0xfffffff008049f98: b.lt #0xfffffff008049df4
b.lt _n51_wifi_core_code_fffffff008049df4
.globl _n51_wifi_core_code_fffffff008049f9c
_n51_wifi_core_code_fffffff008049f9c:
// 0xfffffff008049f9c: mov w8, #0x4c3
mov w8, #0x4c3
.globl _n51_wifi_core_code_fffffff008049fa0
_n51_wifi_core_code_fffffff008049fa0:
// 0xfffffff008049fa0: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049fa4
_n51_wifi_core_code_fffffff008049fa4:
// 0xfffffff008049fa4: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049fa8
_n51_wifi_core_code_fffffff008049fa8:
// 0xfffffff008049fa8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008049fac
_n51_wifi_core_code_fffffff008049fac:
// 0xfffffff008049fac: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049fb0
_n51_wifi_core_code_fffffff008049fb0:
// 0xfffffff008049fb0: add x1, x1, #0x310
adrp x1, L_n51_provision_string_fffffff007254310@PAGE
add x1, x1, L_n51_provision_string_fffffff007254310@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049fb4
_n51_wifi_core_code_fffffff008049fb4:
// 0xfffffff008049fb4: b #0xfffffff00804a150
b _n51_wifi_core_code_fffffff00804a150
.globl _n51_wifi_core_code_fffffff008049fb8
_n51_wifi_core_code_fffffff008049fb8:
// 0xfffffff008049fb8: ldr x23, [x20, #0x18]
ldr x23, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff008049fbc
_n51_wifi_core_code_fffffff008049fbc:
// 0xfffffff008049fbc: ldr x8, [x23, #0x138]
ldr x8, [x23, #0x138]
.globl _n51_wifi_core_code_fffffff008049fc0
_n51_wifi_core_code_fffffff008049fc0:
// 0xfffffff008049fc0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008049fc4
_n51_wifi_core_code_fffffff008049fc4:
// 0xfffffff008049fc4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008049fc8
_n51_wifi_core_code_fffffff008049fc8:
// 0xfffffff008049fc8: b.lt #0xfffffff008049948
b.lt _n51_wifi_core_code_fffffff008049948
.globl _n51_wifi_core_code_fffffff008049fcc
_n51_wifi_core_code_fffffff008049fcc:
// 0xfffffff008049fcc: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008049fd0
_n51_wifi_core_code_fffffff008049fd0:
// 0xfffffff008049fd0: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008049fd4
_n51_wifi_core_code_fffffff008049fd4:
// 0xfffffff008049fd4: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008049fd8
_n51_wifi_core_code_fffffff008049fd8:
// 0xfffffff008049fd8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008049fdc
_n51_wifi_core_code_fffffff008049fdc:
// 0xfffffff008049fdc: mov w8, #0x45b
mov w8, #0x45b
.globl _n51_wifi_core_code_fffffff008049fe0
_n51_wifi_core_code_fffffff008049fe0:
// 0xfffffff008049fe0: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff008049fe4
_n51_wifi_core_code_fffffff008049fe4:
// 0xfffffff008049fe4: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049fe8
_n51_wifi_core_code_fffffff008049fe8:
// 0xfffffff008049fe8: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008049fec
_n51_wifi_core_code_fffffff008049fec:
// 0xfffffff008049fec: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008049ff0
_n51_wifi_core_code_fffffff008049ff0:
// 0xfffffff008049ff0: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff008049ff4
_n51_wifi_core_code_fffffff008049ff4:
// 0xfffffff008049ff4: add x1, x1, #0x1cb
adrp x1, L_n51_provision_string_fffffff0072541cb@PAGE
add x1, x1, L_n51_provision_string_fffffff0072541cb@PAGEOFF
.globl _n51_wifi_core_code_fffffff008049ff8
_n51_wifi_core_code_fffffff008049ff8:
// 0xfffffff008049ff8: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008049ffc
_n51_wifi_core_code_fffffff008049ffc:
// 0xfffffff008049ffc: b #0xfffffff00804a0f8
b _n51_wifi_core_code_fffffff00804a0f8
.globl _n51_wifi_core_code_fffffff00804a000
_n51_wifi_core_code_fffffff00804a000:
// 0xfffffff00804a000: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a004
_n51_wifi_core_code_fffffff00804a004:
// 0xfffffff00804a004: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a008
_n51_wifi_core_code_fffffff00804a008:
// 0xfffffff00804a008: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a00c
_n51_wifi_core_code_fffffff00804a00c:
// 0xfffffff00804a00c: b.lt #0xfffffff008049948
b.lt _n51_wifi_core_code_fffffff008049948
.globl _n51_wifi_core_code_fffffff00804a010
_n51_wifi_core_code_fffffff00804a010:
// 0xfffffff00804a010: mov w8, #0x44b
mov w8, #0x44b
.globl _n51_wifi_core_code_fffffff00804a014
_n51_wifi_core_code_fffffff00804a014:
// 0xfffffff00804a014: b #0xfffffff00804a0e4
b _n51_wifi_core_code_fffffff00804a0e4
.globl _n51_wifi_core_code_fffffff00804a018
_n51_wifi_core_code_fffffff00804a018:
// 0xfffffff00804a018: ldr x23, [x20, #0x18]
ldr x23, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a01c
_n51_wifi_core_code_fffffff00804a01c:
// 0xfffffff00804a01c: ldr x8, [x23, #0x138]
ldr x8, [x23, #0x138]
.globl _n51_wifi_core_code_fffffff00804a020
_n51_wifi_core_code_fffffff00804a020:
// 0xfffffff00804a020: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a024
_n51_wifi_core_code_fffffff00804a024:
// 0xfffffff00804a024: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a028
_n51_wifi_core_code_fffffff00804a028:
// 0xfffffff00804a028: b.lt #0xfffffff008049384
b.lt _n51_wifi_core_code_fffffff008049384
.globl _n51_wifi_core_code_fffffff00804a02c
_n51_wifi_core_code_fffffff00804a02c:
// 0xfffffff00804a02c: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff00804a030
_n51_wifi_core_code_fffffff00804a030:
// 0xfffffff00804a030: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00804a034
_n51_wifi_core_code_fffffff00804a034:
// 0xfffffff00804a034: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804a038
_n51_wifi_core_code_fffffff00804a038:
// 0xfffffff00804a038: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a03c
_n51_wifi_core_code_fffffff00804a03c:
// 0xfffffff00804a03c: mov w8, #0x3b2
mov w8, #0x3b2
.globl _n51_wifi_core_code_fffffff00804a040
_n51_wifi_core_code_fffffff00804a040:
// 0xfffffff00804a040: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a044
_n51_wifi_core_code_fffffff00804a044:
// 0xfffffff00804a044: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a048
_n51_wifi_core_code_fffffff00804a048:
// 0xfffffff00804a048: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804a04c
_n51_wifi_core_code_fffffff00804a04c:
// 0xfffffff00804a04c: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804a050
_n51_wifi_core_code_fffffff00804a050:
// 0xfffffff00804a050: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a054
_n51_wifi_core_code_fffffff00804a054:
// 0xfffffff00804a054: add x1, x1, #0xfd8
adrp x1, L_n51_provision_string_fffffff007253fd8@PAGE
add x1, x1, L_n51_provision_string_fffffff007253fd8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a058
_n51_wifi_core_code_fffffff00804a058:
// 0xfffffff00804a058: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00804a05c
_n51_wifi_core_code_fffffff00804a05c:
// 0xfffffff00804a05c: b #0xfffffff00804a120
b _n51_wifi_core_code_fffffff00804a120
.globl _n51_wifi_core_code_fffffff00804a060
_n51_wifi_core_code_fffffff00804a060:
// 0xfffffff00804a060: ldr x23, [x20, #0x18]
ldr x23, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a064
_n51_wifi_core_code_fffffff00804a064:
// 0xfffffff00804a064: ldr x8, [x23, #0x138]
ldr x8, [x23, #0x138]
.globl _n51_wifi_core_code_fffffff00804a068
_n51_wifi_core_code_fffffff00804a068:
// 0xfffffff00804a068: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a06c
_n51_wifi_core_code_fffffff00804a06c:
// 0xfffffff00804a06c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a070
_n51_wifi_core_code_fffffff00804a070:
// 0xfffffff00804a070: b.lt #0xfffffff008049df4
b.lt _n51_wifi_core_code_fffffff008049df4
.globl _n51_wifi_core_code_fffffff00804a074
_n51_wifi_core_code_fffffff00804a074:
// 0xfffffff00804a074: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff00804a078
_n51_wifi_core_code_fffffff00804a078:
// 0xfffffff00804a078: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00804a07c
_n51_wifi_core_code_fffffff00804a07c:
// 0xfffffff00804a07c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804a080
_n51_wifi_core_code_fffffff00804a080:
// 0xfffffff00804a080: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a084
_n51_wifi_core_code_fffffff00804a084:
// 0xfffffff00804a084: mov w8, #0x4df
mov w8, #0x4df
.globl _n51_wifi_core_code_fffffff00804a088
_n51_wifi_core_code_fffffff00804a088:
// 0xfffffff00804a088: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a08c
_n51_wifi_core_code_fffffff00804a08c:
// 0xfffffff00804a08c: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a090
_n51_wifi_core_code_fffffff00804a090:
// 0xfffffff00804a090: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804a094
_n51_wifi_core_code_fffffff00804a094:
// 0xfffffff00804a094: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804a098
_n51_wifi_core_code_fffffff00804a098:
// 0xfffffff00804a098: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804a09c
_n51_wifi_core_code_fffffff00804a09c:
// 0xfffffff00804a09c: add x1, x1, #0x3a2
adrp x1, L_n51_provision_string_fffffff0072543a2@PAGE
add x1, x1, L_n51_provision_string_fffffff0072543a2@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a0a0
_n51_wifi_core_code_fffffff00804a0a0:
// 0xfffffff00804a0a0: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00804a0a4
_n51_wifi_core_code_fffffff00804a0a4:
// 0xfffffff00804a0a4: b #0xfffffff00804a150
b _n51_wifi_core_code_fffffff00804a150
.globl _n51_wifi_core_code_fffffff00804a0a8
_n51_wifi_core_code_fffffff00804a0a8:
// 0xfffffff00804a0a8: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff00804a0ac
_n51_wifi_core_code_fffffff00804a0ac:
// 0xfffffff00804a0ac: b.lt #0xfffffff008049384
b.lt _n51_wifi_core_code_fffffff008049384
.globl _n51_wifi_core_code_fffffff00804a0b0
_n51_wifi_core_code_fffffff00804a0b0:
// 0xfffffff00804a0b0: mov w8, #0x3a3
mov w8, #0x3a3
.globl _n51_wifi_core_code_fffffff00804a0b4
_n51_wifi_core_code_fffffff00804a0b4:
// 0xfffffff00804a0b4: b #0xfffffff00804a10c
b _n51_wifi_core_code_fffffff00804a10c
.globl _n51_wifi_core_code_fffffff00804a0b8
_n51_wifi_core_code_fffffff00804a0b8:
// 0xfffffff00804a0b8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a0bc
_n51_wifi_core_code_fffffff00804a0bc:
// 0xfffffff00804a0bc: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a0c0
_n51_wifi_core_code_fffffff00804a0c0:
// 0xfffffff00804a0c0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a0c4
_n51_wifi_core_code_fffffff00804a0c4:
// 0xfffffff00804a0c4: b.lt #0xfffffff008049df4
b.lt _n51_wifi_core_code_fffffff008049df4
.globl _n51_wifi_core_code_fffffff00804a0c8
_n51_wifi_core_code_fffffff00804a0c8:
// 0xfffffff00804a0c8: mov w8, #0x4cf
mov w8, #0x4cf
.globl _n51_wifi_core_code_fffffff00804a0cc
_n51_wifi_core_code_fffffff00804a0cc:
// 0xfffffff00804a0cc: b #0xfffffff00804a13c
b _n51_wifi_core_code_fffffff00804a13c
.globl _n51_wifi_core_code_fffffff00804a0d0
_n51_wifi_core_code_fffffff00804a0d0:
// 0xfffffff00804a0d0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a0d4
_n51_wifi_core_code_fffffff00804a0d4:
// 0xfffffff00804a0d4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a0d8
_n51_wifi_core_code_fffffff00804a0d8:
// 0xfffffff00804a0d8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a0dc
_n51_wifi_core_code_fffffff00804a0dc:
// 0xfffffff00804a0dc: b.lt #0xfffffff008049948
b.lt _n51_wifi_core_code_fffffff008049948
.globl _n51_wifi_core_code_fffffff00804a0e0
_n51_wifi_core_code_fffffff00804a0e0:
// 0xfffffff00804a0e0: mov w8, #0x457
mov w8, #0x457
.globl _n51_wifi_core_code_fffffff00804a0e4
_n51_wifi_core_code_fffffff00804a0e4:
// 0xfffffff00804a0e4: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a0e8
_n51_wifi_core_code_fffffff00804a0e8:
// 0xfffffff00804a0e8: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a0ec
_n51_wifi_core_code_fffffff00804a0ec:
// 0xfffffff00804a0ec: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a0f0
_n51_wifi_core_code_fffffff00804a0f0:
// 0xfffffff00804a0f0: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804a0f4
_n51_wifi_core_code_fffffff00804a0f4:
// 0xfffffff00804a0f4: add x1, x1, #0x199
adrp x1, L_n51_provision_string_fffffff007254199@PAGE
add x1, x1, L_n51_provision_string_fffffff007254199@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a0f8
_n51_wifi_core_code_fffffff00804a0f8:
// 0xfffffff00804a0f8: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a0fc
_n51_wifi_core_code_fffffff00804a0fc:
// 0xfffffff00804a0fc: b #0xfffffff008049948
b _n51_wifi_core_code_fffffff008049948
.globl _n51_wifi_core_code_fffffff00804a100
_n51_wifi_core_code_fffffff00804a100:
// 0xfffffff00804a100: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff00804a104
_n51_wifi_core_code_fffffff00804a104:
// 0xfffffff00804a104: b.lt #0xfffffff008049384
b.lt _n51_wifi_core_code_fffffff008049384
.globl _n51_wifi_core_code_fffffff00804a108
_n51_wifi_core_code_fffffff00804a108:
// 0xfffffff00804a108: mov w8, #0x3af
mov w8, #0x3af
.globl _n51_wifi_core_code_fffffff00804a10c
_n51_wifi_core_code_fffffff00804a10c:
// 0xfffffff00804a10c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a110
_n51_wifi_core_code_fffffff00804a110:
// 0xfffffff00804a110: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a114
_n51_wifi_core_code_fffffff00804a114:
// 0xfffffff00804a114: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a118
_n51_wifi_core_code_fffffff00804a118:
// 0xfffffff00804a118: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a11c
_n51_wifi_core_code_fffffff00804a11c:
// 0xfffffff00804a11c: add x1, x1, #0xf53
adrp x1, L_n51_provision_string_fffffff007253f53@PAGE
add x1, x1, L_n51_provision_string_fffffff007253f53@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a120
_n51_wifi_core_code_fffffff00804a120:
// 0xfffffff00804a120: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a124
_n51_wifi_core_code_fffffff00804a124:
// 0xfffffff00804a124: b #0xfffffff008049384
b _n51_wifi_core_code_fffffff008049384
.globl _n51_wifi_core_code_fffffff00804a128
_n51_wifi_core_code_fffffff00804a128:
// 0xfffffff00804a128: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a12c
_n51_wifi_core_code_fffffff00804a12c:
// 0xfffffff00804a12c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a130
_n51_wifi_core_code_fffffff00804a130:
// 0xfffffff00804a130: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a134
_n51_wifi_core_code_fffffff00804a134:
// 0xfffffff00804a134: b.lt #0xfffffff008049df4
b.lt _n51_wifi_core_code_fffffff008049df4
.globl _n51_wifi_core_code_fffffff00804a138
_n51_wifi_core_code_fffffff00804a138:
// 0xfffffff00804a138: mov w8, #0x4db
mov w8, #0x4db
.globl _n51_wifi_core_code_fffffff00804a13c
_n51_wifi_core_code_fffffff00804a13c:
// 0xfffffff00804a13c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a140
_n51_wifi_core_code_fffffff00804a140:
// 0xfffffff00804a140: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a144
_n51_wifi_core_code_fffffff00804a144:
// 0xfffffff00804a144: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a148
_n51_wifi_core_code_fffffff00804a148:
// 0xfffffff00804a148: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804a14c
_n51_wifi_core_code_fffffff00804a14c:
// 0xfffffff00804a14c: add x1, x1, #0x370
adrp x1, L_n51_provision_string_fffffff007254370@PAGE
add x1, x1, L_n51_provision_string_fffffff007254370@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a150
_n51_wifi_core_code_fffffff00804a150:
// 0xfffffff00804a150: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a154
_n51_wifi_core_code_fffffff00804a154:
// 0xfffffff00804a154: b #0xfffffff008049df4
b _n51_wifi_core_code_fffffff008049df4
.globl _n51_wifi_core_code_fffffff00804a158
_n51_wifi_core_code_fffffff00804a158:
// 0xfffffff00804a158: mov w8, #0x309
mov w8, #0x309
.globl _n51_wifi_core_code_fffffff00804a15c
_n51_wifi_core_code_fffffff00804a15c:
// 0xfffffff00804a15c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a160
_n51_wifi_core_code_fffffff00804a160:
// 0xfffffff00804a160: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a164
_n51_wifi_core_code_fffffff00804a164:
// 0xfffffff00804a164: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a168
_n51_wifi_core_code_fffffff00804a168:
// 0xfffffff00804a168: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a16c
_n51_wifi_core_code_fffffff00804a16c:
// 0xfffffff00804a16c: add x1, x1, #0xb7c
adrp x1, L_n51_provision_string_fffffff007253b7c@PAGE
add x1, x1, L_n51_provision_string_fffffff007253b7c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a170
_n51_wifi_core_code_fffffff00804a170:
// 0xfffffff00804a170: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a174
_n51_wifi_core_code_fffffff00804a174:
// 0xfffffff00804a174: b #0xfffffff008048bbc
b _n51_wifi_core_code_fffffff008048bbc
.globl _n51_wifi_core_code_fffffff00804a178
_n51_wifi_core_code_fffffff00804a178:
// 0xfffffff00804a178: mov w8, #0x31f
mov w8, #0x31f
.globl _n51_wifi_core_code_fffffff00804a17c
_n51_wifi_core_code_fffffff00804a17c:
// 0xfffffff00804a17c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a180
_n51_wifi_core_code_fffffff00804a180:
// 0xfffffff00804a180: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a184
_n51_wifi_core_code_fffffff00804a184:
// 0xfffffff00804a184: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a188
_n51_wifi_core_code_fffffff00804a188:
// 0xfffffff00804a188: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a18c
_n51_wifi_core_code_fffffff00804a18c:
// 0xfffffff00804a18c: add x1, x1, #0xc3e
adrp x1, L_n51_provision_string_fffffff007253c3e@PAGE
add x1, x1, L_n51_provision_string_fffffff007253c3e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a190
_n51_wifi_core_code_fffffff00804a190:
// 0xfffffff00804a190: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a194
_n51_wifi_core_code_fffffff00804a194:
// 0xfffffff00804a194: b #0xfffffff008048cf0
b _n51_wifi_core_code_fffffff008048cf0
.globl _n51_wifi_core_code_fffffff00804a198
_n51_wifi_core_code_fffffff00804a198:
// 0xfffffff00804a198: ldrb w8, [x22]
ldrb w8, [x22]
.globl _n51_wifi_core_code_fffffff00804a19c
_n51_wifi_core_code_fffffff00804a19c:
// 0xfffffff00804a19c: ldrb w9, [x22, #1]
ldrb w9, [x22, #1]
.globl _n51_wifi_core_code_fffffff00804a1a0
_n51_wifi_core_code_fffffff00804a1a0:
// 0xfffffff00804a1a0: ldrb w10, [x22, #2]
ldrb w10, [x22, #2]
.globl _n51_wifi_core_code_fffffff00804a1a4
_n51_wifi_core_code_fffffff00804a1a4:
// 0xfffffff00804a1a4: ldrb w11, [x22, #3]
ldrb w11, [x22, #3]
.globl _n51_wifi_core_code_fffffff00804a1a8
_n51_wifi_core_code_fffffff00804a1a8:
// 0xfffffff00804a1a8: ldrb w12, [x22, #4]
ldrb w12, [x22, #4]
.globl _n51_wifi_core_code_fffffff00804a1ac
_n51_wifi_core_code_fffffff00804a1ac:
// 0xfffffff00804a1ac: ldrb w13, [x22, #5]
ldrb w13, [x22, #5]
.globl _n51_wifi_core_code_fffffff00804a1b0
_n51_wifi_core_code_fffffff00804a1b0:
// 0xfffffff00804a1b0: stp x12, x13, [sp, #0x30]
stp x12, x13, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804a1b4
_n51_wifi_core_code_fffffff00804a1b4:
// 0xfffffff00804a1b4: stp x10, x11, [sp, #0x20]
stp x10, x11, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804a1b8
_n51_wifi_core_code_fffffff00804a1b8:
// 0xfffffff00804a1b8: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804a1bc
_n51_wifi_core_code_fffffff00804a1bc:
// 0xfffffff00804a1bc: adrp x8, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a1c0
_n51_wifi_core_code_fffffff00804a1c0:
// 0xfffffff00804a1c0: add x8, x8, #0xb3b
adrp x8, L_n51_provision_string_fffffff007253b3b@PAGE
add x8, x8, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a1c4
_n51_wifi_core_code_fffffff00804a1c4:
// 0xfffffff00804a1c4: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a1c8
_n51_wifi_core_code_fffffff00804a1c8:
// 0xfffffff00804a1c8: add x2, x2, #0xbfb
adrp x2, L_n51_provision_string_fffffff007253bfb@PAGE
add x2, x2, L_n51_provision_string_fffffff007253bfb@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a1cc
_n51_wifi_core_code_fffffff00804a1cc:
// 0xfffffff00804a1cc: mov w9, #0x319
mov w9, #0x319
.globl _n51_wifi_core_code_fffffff00804a1d0
_n51_wifi_core_code_fffffff00804a1d0:
// 0xfffffff00804a1d0: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a1d4
_n51_wifi_core_code_fffffff00804a1d4:
// 0xfffffff00804a1d4: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804a1d8
_n51_wifi_core_code_fffffff00804a1d8:
// 0xfffffff00804a1d8: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a1dc
_n51_wifi_core_code_fffffff00804a1dc:
// 0xfffffff00804a1dc: b #0xfffffff008048c3c
b _n51_wifi_core_code_fffffff008048c3c
.globl _n51_wifi_core_code_fffffff00804a1e0
_n51_wifi_core_code_fffffff00804a1e0:
// 0xfffffff00804a1e0: mov w8, #0x33a
mov w8, #0x33a
.globl _n51_wifi_core_code_fffffff00804a1e4
_n51_wifi_core_code_fffffff00804a1e4:
// 0xfffffff00804a1e4: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a1e8
_n51_wifi_core_code_fffffff00804a1e8:
// 0xfffffff00804a1e8: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a1ec
_n51_wifi_core_code_fffffff00804a1ec:
// 0xfffffff00804a1ec: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a1f0
_n51_wifi_core_code_fffffff00804a1f0:
// 0xfffffff00804a1f0: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a1f4
_n51_wifi_core_code_fffffff00804a1f4:
// 0xfffffff00804a1f4: add x2, x2, #0xcc1
adrp x2, L_n51_provision_string_fffffff007253cc1@PAGE
add x2, x2, L_n51_provision_string_fffffff007253cc1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a1f8
_n51_wifi_core_code_fffffff00804a1f8:
// 0xfffffff00804a1f8: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a1fc
_n51_wifi_core_code_fffffff00804a1fc:
// 0xfffffff00804a1fc: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a200
_n51_wifi_core_code_fffffff00804a200:
// 0xfffffff00804a200: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a204
_n51_wifi_core_code_fffffff00804a204:
// 0xfffffff00804a204: b #0xfffffff008048db8
b _n51_wifi_core_code_fffffff008048db8
.globl _n51_wifi_core_code_fffffff00804a208
_n51_wifi_core_code_fffffff00804a208:
// 0xfffffff00804a208: mov w8, #0x3cf
mov w8, #0x3cf
.globl _n51_wifi_core_code_fffffff00804a20c
_n51_wifi_core_code_fffffff00804a20c:
// 0xfffffff00804a20c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a210
_n51_wifi_core_code_fffffff00804a210:
// 0xfffffff00804a210: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a214
_n51_wifi_core_code_fffffff00804a214:
// 0xfffffff00804a214: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a218
_n51_wifi_core_code_fffffff00804a218:
// 0xfffffff00804a218: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804a21c
_n51_wifi_core_code_fffffff00804a21c:
// 0xfffffff00804a21c: add x2, x2, #0x73
adrp x2, L_n51_provision_string_fffffff007254073@PAGE
add x2, x2, L_n51_provision_string_fffffff007254073@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a220
_n51_wifi_core_code_fffffff00804a220:
// 0xfffffff00804a220: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a224
_n51_wifi_core_code_fffffff00804a224:
// 0xfffffff00804a224: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a228
_n51_wifi_core_code_fffffff00804a228:
// 0xfffffff00804a228: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a22c
_n51_wifi_core_code_fffffff00804a22c:
// 0xfffffff00804a22c: b #0xfffffff00804944c
b _n51_wifi_core_code_fffffff00804944c
.globl _n51_wifi_core_code_fffffff00804a230
_n51_wifi_core_code_fffffff00804a230:
// 0xfffffff00804a230: mov w8, #0x4f8
mov w8, #0x4f8
.globl _n51_wifi_core_code_fffffff00804a234
_n51_wifi_core_code_fffffff00804a234:
// 0xfffffff00804a234: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a238
_n51_wifi_core_code_fffffff00804a238:
// 0xfffffff00804a238: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a23c
_n51_wifi_core_code_fffffff00804a23c:
// 0xfffffff00804a23c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a240
_n51_wifi_core_code_fffffff00804a240:
// 0xfffffff00804a240: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804a244
_n51_wifi_core_code_fffffff00804a244:
// 0xfffffff00804a244: add x1, x1, #0x468
adrp x1, L_n51_provision_string_fffffff007254468@PAGE
add x1, x1, L_n51_provision_string_fffffff007254468@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a248
_n51_wifi_core_code_fffffff00804a248:
// 0xfffffff00804a248: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a24c
_n51_wifi_core_code_fffffff00804a24c:
// 0xfffffff00804a24c: b #0xfffffff008049f48
b _n51_wifi_core_code_fffffff008049f48
.globl _n51_wifi_core_code_fffffff00804a250
_n51_wifi_core_code_fffffff00804a250:
// 0xfffffff00804a250: mov w8, #0x36b
mov w8, #0x36b
.globl _n51_wifi_core_code_fffffff00804a254
_n51_wifi_core_code_fffffff00804a254:
// 0xfffffff00804a254: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a258
_n51_wifi_core_code_fffffff00804a258:
// 0xfffffff00804a258: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a25c
_n51_wifi_core_code_fffffff00804a25c:
// 0xfffffff00804a25c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a260
_n51_wifi_core_code_fffffff00804a260:
// 0xfffffff00804a260: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a264
_n51_wifi_core_code_fffffff00804a264:
// 0xfffffff00804a264: add x2, x2, #0xe33
adrp x2, L_n51_provision_string_fffffff007253e33@PAGE
add x2, x2, L_n51_provision_string_fffffff007253e33@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a268
_n51_wifi_core_code_fffffff00804a268:
// 0xfffffff00804a268: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a26c
_n51_wifi_core_code_fffffff00804a26c:
// 0xfffffff00804a26c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a270
_n51_wifi_core_code_fffffff00804a270:
// 0xfffffff00804a270: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a274
_n51_wifi_core_code_fffffff00804a274:
// 0xfffffff00804a274: b #0xfffffff00804901c
b _n51_wifi_core_code_fffffff00804901c
.globl _n51_wifi_core_code_fffffff00804a278
_n51_wifi_core_code_fffffff00804a278:
// 0xfffffff00804a278: mov w8, #0x46f
mov w8, #0x46f
.globl _n51_wifi_core_code_fffffff00804a27c
_n51_wifi_core_code_fffffff00804a27c:
// 0xfffffff00804a27c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a280
_n51_wifi_core_code_fffffff00804a280:
// 0xfffffff00804a280: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a284
_n51_wifi_core_code_fffffff00804a284:
// 0xfffffff00804a284: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a288
_n51_wifi_core_code_fffffff00804a288:
// 0xfffffff00804a288: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804a28c
_n51_wifi_core_code_fffffff00804a28c:
// 0xfffffff00804a28c: add x2, x2, #0x254
adrp x2, L_n51_provision_string_fffffff007254254@PAGE
add x2, x2, L_n51_provision_string_fffffff007254254@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a290
_n51_wifi_core_code_fffffff00804a290:
// 0xfffffff00804a290: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a294
_n51_wifi_core_code_fffffff00804a294:
// 0xfffffff00804a294: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a298
_n51_wifi_core_code_fffffff00804a298:
// 0xfffffff00804a298: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a29c
_n51_wifi_core_code_fffffff00804a29c:
// 0xfffffff00804a29c: b #0xfffffff0080499dc
b _n51_wifi_core_code_fffffff0080499dc
.globl _n51_wifi_core_code_fffffff00804a2a0
_n51_wifi_core_code_fffffff00804a2a0:
// 0xfffffff00804a2a0: mov w8, #0x4f3
mov w8, #0x4f3
.globl _n51_wifi_core_code_fffffff00804a2a4
_n51_wifi_core_code_fffffff00804a2a4:
// 0xfffffff00804a2a4: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a2a8
_n51_wifi_core_code_fffffff00804a2a8:
// 0xfffffff00804a2a8: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a2ac
_n51_wifi_core_code_fffffff00804a2ac:
// 0xfffffff00804a2ac: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a2b0
_n51_wifi_core_code_fffffff00804a2b0:
// 0xfffffff00804a2b0: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804a2b4
_n51_wifi_core_code_fffffff00804a2b4:
// 0xfffffff00804a2b4: add x2, x2, #0x42e
adrp x2, L_n51_provision_string_fffffff00725442e@PAGE
add x2, x2, L_n51_provision_string_fffffff00725442e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a2b8
_n51_wifi_core_code_fffffff00804a2b8:
// 0xfffffff00804a2b8: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a2bc
_n51_wifi_core_code_fffffff00804a2bc:
// 0xfffffff00804a2bc: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a2c0
_n51_wifi_core_code_fffffff00804a2c0:
// 0xfffffff00804a2c0: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a2c4
_n51_wifi_core_code_fffffff00804a2c4:
// 0xfffffff00804a2c4: b #0xfffffff008049e78
b _n51_wifi_core_code_fffffff008049e78
.globl _n51_wifi_core_code_fffffff00804a2c8
_n51_wifi_core_code_fffffff00804a2c8:
// 0xfffffff00804a2c8: mov w8, #0x354
mov w8, #0x354
.globl _n51_wifi_core_code_fffffff00804a2cc
_n51_wifi_core_code_fffffff00804a2cc:
// 0xfffffff00804a2cc: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a2d0
_n51_wifi_core_code_fffffff00804a2d0:
// 0xfffffff00804a2d0: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a2d4
_n51_wifi_core_code_fffffff00804a2d4:
// 0xfffffff00804a2d4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a2d8
_n51_wifi_core_code_fffffff00804a2d8:
// 0xfffffff00804a2d8: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a2dc
_n51_wifi_core_code_fffffff00804a2dc:
// 0xfffffff00804a2dc: add x1, x1, #0xd69
adrp x1, L_n51_provision_string_fffffff007253d69@PAGE
add x1, x1, L_n51_provision_string_fffffff007253d69@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a2e0
_n51_wifi_core_code_fffffff00804a2e0:
// 0xfffffff00804a2e0: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a2e4
_n51_wifi_core_code_fffffff00804a2e4:
// 0xfffffff00804a2e4: b #0xfffffff008048f88
b _n51_wifi_core_code_fffffff008048f88
.globl _n51_wifi_core_code_fffffff00804a2e8
_n51_wifi_core_code_fffffff00804a2e8:
// 0xfffffff00804a2e8: mov w8, #0x347
mov w8, #0x347
.globl _n51_wifi_core_code_fffffff00804a2ec
_n51_wifi_core_code_fffffff00804a2ec:
// 0xfffffff00804a2ec: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a2f0
_n51_wifi_core_code_fffffff00804a2f0:
// 0xfffffff00804a2f0: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a2f4
_n51_wifi_core_code_fffffff00804a2f4:
// 0xfffffff00804a2f4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a2f8
_n51_wifi_core_code_fffffff00804a2f8:
// 0xfffffff00804a2f8: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a2fc
_n51_wifi_core_code_fffffff00804a2fc:
// 0xfffffff00804a2fc: add x2, x2, #0xd2f
adrp x2, L_n51_provision_string_fffffff007253d2f@PAGE
add x2, x2, L_n51_provision_string_fffffff007253d2f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a300
_n51_wifi_core_code_fffffff00804a300:
// 0xfffffff00804a300: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a304
_n51_wifi_core_code_fffffff00804a304:
// 0xfffffff00804a304: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a308
_n51_wifi_core_code_fffffff00804a308:
// 0xfffffff00804a308: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a30c
_n51_wifi_core_code_fffffff00804a30c:
// 0xfffffff00804a30c: b #0xfffffff008048e6c
b _n51_wifi_core_code_fffffff008048e6c
.globl _n51_wifi_core_code_fffffff00804a310
_n51_wifi_core_code_fffffff00804a310:
// 0xfffffff00804a310: mov w8, #0x3f9
mov w8, #0x3f9
.globl _n51_wifi_core_code_fffffff00804a314
_n51_wifi_core_code_fffffff00804a314:
// 0xfffffff00804a314: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a318
_n51_wifi_core_code_fffffff00804a318:
// 0xfffffff00804a318: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a31c
_n51_wifi_core_code_fffffff00804a31c:
// 0xfffffff00804a31c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a320
_n51_wifi_core_code_fffffff00804a320:
// 0xfffffff00804a320: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804a324
_n51_wifi_core_code_fffffff00804a324:
// 0xfffffff00804a324: add x2, x2, #0xf1
adrp x2, L_n51_provision_string_fffffff0072540f1@PAGE
add x2, x2, L_n51_provision_string_fffffff0072540f1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a328
_n51_wifi_core_code_fffffff00804a328:
// 0xfffffff00804a328: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a32c
_n51_wifi_core_code_fffffff00804a32c:
// 0xfffffff00804a32c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a330
_n51_wifi_core_code_fffffff00804a330:
// 0xfffffff00804a330: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a334
_n51_wifi_core_code_fffffff00804a334:
// 0xfffffff00804a334: b #0xfffffff0080495c0
b _n51_wifi_core_code_fffffff0080495c0
.globl _n51_wifi_core_code_fffffff00804a338
_n51_wifi_core_code_fffffff00804a338:
// 0xfffffff00804a338: mov w8, #0x37e
mov w8, #0x37e
.globl _n51_wifi_core_code_fffffff00804a33c
_n51_wifi_core_code_fffffff00804a33c:
// 0xfffffff00804a33c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a340
_n51_wifi_core_code_fffffff00804a340:
// 0xfffffff00804a340: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a344
_n51_wifi_core_code_fffffff00804a344:
// 0xfffffff00804a344: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a348
_n51_wifi_core_code_fffffff00804a348:
// 0xfffffff00804a348: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a34c
_n51_wifi_core_code_fffffff00804a34c:
// 0xfffffff00804a34c: add x2, x2, #0xe9d
adrp x2, L_n51_provision_string_fffffff007253e9d@PAGE
add x2, x2, L_n51_provision_string_fffffff007253e9d@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a350
_n51_wifi_core_code_fffffff00804a350:
// 0xfffffff00804a350: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a354
_n51_wifi_core_code_fffffff00804a354:
// 0xfffffff00804a354: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a358
_n51_wifi_core_code_fffffff00804a358:
// 0xfffffff00804a358: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a35c
_n51_wifi_core_code_fffffff00804a35c:
// 0xfffffff00804a35c: b #0xfffffff008049140
b _n51_wifi_core_code_fffffff008049140
.globl _n51_wifi_core_code_fffffff00804a360
_n51_wifi_core_code_fffffff00804a360:
// 0xfffffff00804a360: mov w8, #0x48e
mov w8, #0x48e
.globl _n51_wifi_core_code_fffffff00804a364
_n51_wifi_core_code_fffffff00804a364:
// 0xfffffff00804a364: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a368
_n51_wifi_core_code_fffffff00804a368:
// 0xfffffff00804a368: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a36c
_n51_wifi_core_code_fffffff00804a36c:
// 0xfffffff00804a36c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a370
_n51_wifi_core_code_fffffff00804a370:
// 0xfffffff00804a370: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804a374
_n51_wifi_core_code_fffffff00804a374:
// 0xfffffff00804a374: add x2, x2, #0x2ce
adrp x2, L_n51_provision_string_fffffff0072542ce@PAGE
add x2, x2, L_n51_provision_string_fffffff0072542ce@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a378
_n51_wifi_core_code_fffffff00804a378:
// 0xfffffff00804a378: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a37c
_n51_wifi_core_code_fffffff00804a37c:
// 0xfffffff00804a37c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a380
_n51_wifi_core_code_fffffff00804a380:
// 0xfffffff00804a380: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a384
_n51_wifi_core_code_fffffff00804a384:
// 0xfffffff00804a384: b #0xfffffff008049b38
b _n51_wifi_core_code_fffffff008049b38
.globl _n51_wifi_core_code_fffffff00804a388
_n51_wifi_core_code_fffffff00804a388:
// 0xfffffff00804a388: mov w8, #0x39c
mov w8, #0x39c
.globl _n51_wifi_core_code_fffffff00804a38c
_n51_wifi_core_code_fffffff00804a38c:
// 0xfffffff00804a38c: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a390
_n51_wifi_core_code_fffffff00804a390:
// 0xfffffff00804a390: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a394
_n51_wifi_core_code_fffffff00804a394:
// 0xfffffff00804a394: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a398
_n51_wifi_core_code_fffffff00804a398:
// 0xfffffff00804a398: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a39c
_n51_wifi_core_code_fffffff00804a39c:
// 0xfffffff00804a39c: add x2, x2, #0xf0f
adrp x2, L_n51_provision_string_fffffff007253f0f@PAGE
add x2, x2, L_n51_provision_string_fffffff007253f0f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a3a0
_n51_wifi_core_code_fffffff00804a3a0:
// 0xfffffff00804a3a0: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a3a4
_n51_wifi_core_code_fffffff00804a3a4:
// 0xfffffff00804a3a4: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a3a8
_n51_wifi_core_code_fffffff00804a3a8:
// 0xfffffff00804a3a8: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a3ac
_n51_wifi_core_code_fffffff00804a3ac:
// 0xfffffff00804a3ac: b #0xfffffff00804926c
b _n51_wifi_core_code_fffffff00804926c
.globl _n51_wifi_core_code_fffffff00804a3b0
_n51_wifi_core_code_fffffff00804a3b0:
// 0xfffffff00804a3b0: mov w8, #0x3a8
mov w8, #0x3a8
.globl _n51_wifi_core_code_fffffff00804a3b4
_n51_wifi_core_code_fffffff00804a3b4:
// 0xfffffff00804a3b4: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a3b8
_n51_wifi_core_code_fffffff00804a3b8:
// 0xfffffff00804a3b8: add x9, x9, #0xb3b
adrp x9, L_n51_provision_string_fffffff007253b3b@PAGE
add x9, x9, L_n51_provision_string_fffffff007253b3b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a3bc
_n51_wifi_core_code_fffffff00804a3bc:
// 0xfffffff00804a3bc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a3c0
_n51_wifi_core_code_fffffff00804a3c0:
// 0xfffffff00804a3c0: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a3c4
_n51_wifi_core_code_fffffff00804a3c4:
// 0xfffffff00804a3c4: add x2, x2, #0xf99
adrp x2, L_n51_provision_string_fffffff007253f99@PAGE
add x2, x2, L_n51_provision_string_fffffff007253f99@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a3c8
_n51_wifi_core_code_fffffff00804a3c8:
// 0xfffffff00804a3c8: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a3cc
_n51_wifi_core_code_fffffff00804a3cc:
// 0xfffffff00804a3cc: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a3d0
_n51_wifi_core_code_fffffff00804a3d0:
// 0xfffffff00804a3d0: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a3d4
_n51_wifi_core_code_fffffff00804a3d4:
// 0xfffffff00804a3d4: b #0xfffffff008049344
b _n51_wifi_core_code_fffffff008049344
.globl _n51_wifi_core_code_fffffff00804a3d8
_n51_wifi_core_code_fffffff00804a3d8:
// 0xfffffff00804a3d8: sub sp, sp, #0x90
sub sp, sp, #0x90
.globl _n51_wifi_core_code_fffffff00804a3dc
_n51_wifi_core_code_fffffff00804a3dc:
// 0xfffffff00804a3dc: stp x24, x23, [sp, #0x50]
stp x24, x23, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804a3e0
_n51_wifi_core_code_fffffff00804a3e0:
// 0xfffffff00804a3e0: stp x22, x21, [sp, #0x60]
stp x22, x21, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804a3e4
_n51_wifi_core_code_fffffff00804a3e4:
// 0xfffffff00804a3e4: stp x20, x19, [sp, #0x70]
stp x20, x19, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804a3e8
_n51_wifi_core_code_fffffff00804a3e8:
// 0xfffffff00804a3e8: stp x29, x30, [sp, #0x80]
stp x29, x30, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804a3ec
_n51_wifi_core_code_fffffff00804a3ec:
// 0xfffffff00804a3ec: add x29, sp, #0x80
add x29, sp, #0x80
.globl _n51_wifi_core_code_fffffff00804a3f0
_n51_wifi_core_code_fffffff00804a3f0:
// 0xfffffff00804a3f0: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff00804a3f4
_n51_wifi_core_code_fffffff00804a3f4:
// 0xfffffff00804a3f4: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00804a3f8
_n51_wifi_core_code_fffffff00804a3f8:
// 0xfffffff00804a3f8: add x21, x1, #4
add x21, x1, #4
.globl _n51_wifi_core_code_fffffff00804a3fc
_n51_wifi_core_code_fffffff00804a3fc:
// 0xfffffff00804a3fc: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804a400
_n51_wifi_core_code_fffffff00804a400:
// 0xfffffff00804a400: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a404
_n51_wifi_core_code_fffffff00804a404:
// 0xfffffff00804a404: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804a408
_n51_wifi_core_code_fffffff00804a408:
// 0xfffffff00804a408: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff00804a40c
_n51_wifi_core_code_fffffff00804a40c:
// 0xfffffff00804a40c: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804a410
_n51_wifi_core_code_fffffff00804a410:
// 0xfffffff00804a410: cbz w0, #0xfffffff00804a41c
cbz w0, _n51_wifi_core_code_fffffff00804a41c
.globl _n51_wifi_core_code_fffffff00804a414
_n51_wifi_core_code_fffffff00804a414:
// 0xfffffff00804a414: ldrb w8, [x21]
ldrb w8, [x21]
.globl _n51_wifi_core_code_fffffff00804a418
_n51_wifi_core_code_fffffff00804a418:
// 0xfffffff00804a418: tbz w8, #0, #0xfffffff00804a4e0
tbz w8, #0, _n51_wifi_core_code_fffffff00804a4e0
.globl _n51_wifi_core_code_fffffff00804a41c
_n51_wifi_core_code_fffffff00804a41c:
// 0xfffffff00804a41c: ldrb w8, [x20, #0x26c]
ldrb w8, [x20, #0x26c]
.globl _n51_wifi_core_code_fffffff00804a420
_n51_wifi_core_code_fffffff00804a420:
// 0xfffffff00804a420: tbz w8, #0, #0xfffffff00804a4e0
tbz w8, #0, _n51_wifi_core_code_fffffff00804a4e0
.globl _n51_wifi_core_code_fffffff00804a424
_n51_wifi_core_code_fffffff00804a424:
// 0xfffffff00804a424: ldr x0, [x20, #0x28]
ldr x0, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff00804a428
_n51_wifi_core_code_fffffff00804a428:
// 0xfffffff00804a428: adrp x8, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff00804a42c
_n51_wifi_core_code_fffffff00804a42c:
// 0xfffffff00804a42c: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804a430
_n51_wifi_core_code_fffffff00804a430:
// 0xfffffff00804a430: ldr x2, [x8, #0x190]
adrp x8, _gIOServicePlane@GOTPAGE
ldr x8, [x8, _gIOServicePlane@GOTPAGEOFF]
ldr x2, [x8]
.globl _n51_wifi_core_code_fffffff00804a434
_n51_wifi_core_code_fffffff00804a434:
// 0xfffffff00804a434: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804a438
_n51_wifi_core_code_fffffff00804a438:
// 0xfffffff00804a438: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff00804a43c
_n51_wifi_core_code_fffffff00804a43c:
// 0xfffffff00804a43c: adrp x1, #0xfffffff0071c6000
nop
.globl _n51_wifi_core_code_fffffff00804a440
_n51_wifi_core_code_fffffff00804a440:
// 0xfffffff00804a440: add x1, x1, #0x525
adrp x1, L_n51_provision_string_fffffff0071c6525@PAGE
add x1, x1, L_n51_provision_string_fffffff0071c6525@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a444
_n51_wifi_core_code_fffffff00804a444:
// 0xfffffff00804a444: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff00804a448
_n51_wifi_core_code_fffffff00804a448:
// 0xfffffff00804a448: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a44c
_n51_wifi_core_code_fffffff00804a44c:
// 0xfffffff00804a44c: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff00804a450
_n51_wifi_core_code_fffffff00804a450:
// 0xfffffff00804a450: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804a454
_n51_wifi_core_code_fffffff00804a454:
// 0xfffffff00804a454: ldr x1, [x8, #0x8f8]
adrp x1, __ZN8OSString10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSString10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804a458
_n51_wifi_core_code_fffffff00804a458:
// 0xfffffff00804a458: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00804a45c
_n51_wifi_core_code_fffffff00804a45c:
// 0xfffffff00804a45c: cbz x0, #0xfffffff00804a4ac
cbz x0, _n51_wifi_core_code_fffffff00804a4ac
.globl _n51_wifi_core_code_fffffff00804a460
_n51_wifi_core_code_fffffff00804a460:
// 0xfffffff00804a460: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff00804a464
_n51_wifi_core_code_fffffff00804a464:
// 0xfffffff00804a464: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804a468
_n51_wifi_core_code_fffffff00804a468:
// 0xfffffff00804a468: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff00804a46c
_n51_wifi_core_code_fffffff00804a46c:
// 0xfffffff00804a46c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a470
_n51_wifi_core_code_fffffff00804a470:
// 0xfffffff00804a470: cbz w0, #0xfffffff00804a4ac
cbz w0, _n51_wifi_core_code_fffffff00804a4ac
.globl _n51_wifi_core_code_fffffff00804a474
_n51_wifi_core_code_fffffff00804a474:
// 0xfffffff00804a474: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff00804a478
_n51_wifi_core_code_fffffff00804a478:
// 0xfffffff00804a478: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff00804a47c
_n51_wifi_core_code_fffffff00804a47c:
// 0xfffffff00804a47c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804a480
_n51_wifi_core_code_fffffff00804a480:
// 0xfffffff00804a480: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a484
_n51_wifi_core_code_fffffff00804a484:
// 0xfffffff00804a484: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff00804a488
_n51_wifi_core_code_fffffff00804a488:
// 0xfffffff00804a488: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff00804a48c
_n51_wifi_core_code_fffffff00804a48c:
// 0xfffffff00804a48c: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff00804a490
_n51_wifi_core_code_fffffff00804a490:
// 0xfffffff00804a490: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804a494
_n51_wifi_core_code_fffffff00804a494:
// 0xfffffff00804a494: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a498
_n51_wifi_core_code_fffffff00804a498:
// 0xfffffff00804a498: mov w2, w0
mov w2, w0
.globl _n51_wifi_core_code_fffffff00804a49c
_n51_wifi_core_code_fffffff00804a49c:
// 0xfffffff00804a49c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804a4a0
_n51_wifi_core_code_fffffff00804a4a0:
// 0xfffffff00804a4a0: mov x1, x23
mov x1, x23
.globl _n51_wifi_core_code_fffffff00804a4a4
_n51_wifi_core_code_fffffff00804a4a4:
// 0xfffffff00804a4a4: bl #0xfffffff00804aad0
bl _n51_wifi_core_code_fffffff00804aad0
.globl _n51_wifi_core_code_fffffff00804a4a8
_n51_wifi_core_code_fffffff00804a4a8:
// 0xfffffff00804a4a8: b #0xfffffff00804a4cc
b _n51_wifi_core_code_fffffff00804a4cc
.globl _n51_wifi_core_code_fffffff00804a4ac
_n51_wifi_core_code_fffffff00804a4ac:
// 0xfffffff00804a4ac: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff00804a4b0
_n51_wifi_core_code_fffffff00804a4b0:
// 0xfffffff00804a4b0: stur x0, [x29, #-0x38]
stur x0, [x29, #-0x38]
.globl _n51_wifi_core_code_fffffff00804a4b4
_n51_wifi_core_code_fffffff00804a4b4:
// 0xfffffff00804a4b4: sub x1, x29, #0x38
sub x1, x29, #0x38
.globl _n51_wifi_core_code_fffffff00804a4b8
_n51_wifi_core_code_fffffff00804a4b8:
// 0xfffffff00804a4b8: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff00804a4bc
_n51_wifi_core_code_fffffff00804a4bc:
// 0xfffffff00804a4bc: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804a4c0
_n51_wifi_core_code_fffffff00804a4c0:
// 0xfffffff00804a4c0: bl #0xfffffff00804aad0
bl _n51_wifi_core_code_fffffff00804aad0
.globl _n51_wifi_core_code_fffffff00804a4c4
_n51_wifi_core_code_fffffff00804a4c4:
// 0xfffffff00804a4c4: mov w8, #0xd2ba
mov w8, #0xd2ba
.globl _n51_wifi_core_code_fffffff00804a4c8
_n51_wifi_core_code_fffffff00804a4c8:
// 0xfffffff00804a4c8: strh w8, [x19, #4]
strh w8, [x19, #4]
.globl _n51_wifi_core_code_fffffff00804a4cc
_n51_wifi_core_code_fffffff00804a4cc:
// 0xfffffff00804a4cc: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a4d0
_n51_wifi_core_code_fffffff00804a4d0:
// 0xfffffff00804a4d0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a4d4
_n51_wifi_core_code_fffffff00804a4d4:
// 0xfffffff00804a4d4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a4d8
_n51_wifi_core_code_fffffff00804a4d8:
// 0xfffffff00804a4d8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a4dc
_n51_wifi_core_code_fffffff00804a4dc:
// 0xfffffff00804a4dc: b.ge #0xfffffff00804a558
b.ge _n51_wifi_core_code_fffffff00804a558
.globl _n51_wifi_core_code_fffffff00804a4e0
_n51_wifi_core_code_fffffff00804a4e0:
// 0xfffffff00804a4e0: add x22, x19, #0xa
add x22, x19, #0xa
.globl _n51_wifi_core_code_fffffff00804a4e4
_n51_wifi_core_code_fffffff00804a4e4:
// 0xfffffff00804a4e4: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804a4e8
_n51_wifi_core_code_fffffff00804a4e8:
// 0xfffffff00804a4e8: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a4ec
_n51_wifi_core_code_fffffff00804a4ec:
// 0xfffffff00804a4ec: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804a4f0
_n51_wifi_core_code_fffffff00804a4f0:
// 0xfffffff00804a4f0: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00804a4f4
_n51_wifi_core_code_fffffff00804a4f4:
// 0xfffffff00804a4f4: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804a4f8
_n51_wifi_core_code_fffffff00804a4f8:
// 0xfffffff00804a4f8: cbz w0, #0xfffffff00804a504
cbz w0, _n51_wifi_core_code_fffffff00804a504
.globl _n51_wifi_core_code_fffffff00804a4fc
_n51_wifi_core_code_fffffff00804a4fc:
// 0xfffffff00804a4fc: ldrb w8, [x22]
ldrb w8, [x22]
.globl _n51_wifi_core_code_fffffff00804a500
_n51_wifi_core_code_fffffff00804a500:
// 0xfffffff00804a500: tbz w8, #0, #0xfffffff00804a53c
tbz w8, #0, _n51_wifi_core_code_fffffff00804a53c
.globl _n51_wifi_core_code_fffffff00804a504
_n51_wifi_core_code_fffffff00804a504:
// 0xfffffff00804a504: ldrh w8, [x21, #4]
ldrh w8, [x21, #4]
.globl _n51_wifi_core_code_fffffff00804a508
_n51_wifi_core_code_fffffff00804a508:
// 0xfffffff00804a508: ldr w9, [x21]
ldr w9, [x21]
.globl _n51_wifi_core_code_fffffff00804a50c
_n51_wifi_core_code_fffffff00804a50c:
// 0xfffffff00804a50c: str w9, [x22]
str w9, [x22]
.globl _n51_wifi_core_code_fffffff00804a510
_n51_wifi_core_code_fffffff00804a510:
// 0xfffffff00804a510: strh w8, [x22, #4]
strh w8, [x22, #4]
.globl _n51_wifi_core_code_fffffff00804a514
_n51_wifi_core_code_fffffff00804a514:
// 0xfffffff00804a514: and w8, w9, #0xff
and w8, w9, #0xff
.globl _n51_wifi_core_code_fffffff00804a518
_n51_wifi_core_code_fffffff00804a518:
// 0xfffffff00804a518: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff00804a51c
_n51_wifi_core_code_fffffff00804a51c:
// 0xfffffff00804a51c: strb w8, [x22]
strb w8, [x22]
.globl _n51_wifi_core_code_fffffff00804a520
_n51_wifi_core_code_fffffff00804a520:
// 0xfffffff00804a520: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a524
_n51_wifi_core_code_fffffff00804a524:
// 0xfffffff00804a524: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a528
_n51_wifi_core_code_fffffff00804a528:
// 0xfffffff00804a528: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804a52c
_n51_wifi_core_code_fffffff00804a52c:
// 0xfffffff00804a52c: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff00804a530
_n51_wifi_core_code_fffffff00804a530:
// 0xfffffff00804a530: b.lt #0xfffffff00804a53c
b.lt _n51_wifi_core_code_fffffff00804a53c
.globl _n51_wifi_core_code_fffffff00804a534
_n51_wifi_core_code_fffffff00804a534:
// 0xfffffff00804a534: ldrb w9, [x9, #0x20]
ldrb w9, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff00804a538
_n51_wifi_core_code_fffffff00804a538:
// 0xfffffff00804a538: tbnz w9, #7, #0xfffffff00804a59c
tbnz w9, #7, _n51_wifi_core_code_fffffff00804a59c
.globl _n51_wifi_core_code_fffffff00804a53c
_n51_wifi_core_code_fffffff00804a53c:
// 0xfffffff00804a53c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00804a540
_n51_wifi_core_code_fffffff00804a540:
// 0xfffffff00804a540: ldp x29, x30, [sp, #0x80]
ldp x29, x30, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804a544
_n51_wifi_core_code_fffffff00804a544:
// 0xfffffff00804a544: ldp x20, x19, [sp, #0x70]
ldp x20, x19, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804a548
_n51_wifi_core_code_fffffff00804a548:
// 0xfffffff00804a548: ldp x22, x21, [sp, #0x60]
ldp x22, x21, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804a54c
_n51_wifi_core_code_fffffff00804a54c:
// 0xfffffff00804a54c: ldp x24, x23, [sp, #0x50]
ldp x24, x23, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804a550
_n51_wifi_core_code_fffffff00804a550:
// 0xfffffff00804a550: add sp, sp, #0x90
add sp, sp, #0x90
.globl _n51_wifi_core_code_fffffff00804a554
_n51_wifi_core_code_fffffff00804a554:
// 0xfffffff00804a554: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804a558
_n51_wifi_core_code_fffffff00804a558:
// 0xfffffff00804a558: ldrb w8, [x19, #4]
ldrb w8, [x19, #4]
.globl _n51_wifi_core_code_fffffff00804a55c
_n51_wifi_core_code_fffffff00804a55c:
// 0xfffffff00804a55c: ldrb w9, [x19, #5]
ldrb w9, [x19, #5]
.globl _n51_wifi_core_code_fffffff00804a560
_n51_wifi_core_code_fffffff00804a560:
// 0xfffffff00804a560: ldrb w10, [x19, #6]
ldrb w10, [x19, #6]
.globl _n51_wifi_core_code_fffffff00804a564
_n51_wifi_core_code_fffffff00804a564:
// 0xfffffff00804a564: ldrb w11, [x19, #7]
ldrb w11, [x19, #7]
.globl _n51_wifi_core_code_fffffff00804a568
_n51_wifi_core_code_fffffff00804a568:
// 0xfffffff00804a568: ldrb w12, [x19, #8]
ldrb w12, [x19, #8]
.globl _n51_wifi_core_code_fffffff00804a56c
_n51_wifi_core_code_fffffff00804a56c:
// 0xfffffff00804a56c: ldrb w13, [x19, #9]
ldrb w13, [x19, #9]
.globl _n51_wifi_core_code_fffffff00804a570
_n51_wifi_core_code_fffffff00804a570:
// 0xfffffff00804a570: stp x12, x13, [sp, #0x30]
stp x12, x13, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804a574
_n51_wifi_core_code_fffffff00804a574:
// 0xfffffff00804a574: stp x10, x11, [sp, #0x20]
stp x10, x11, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804a578
_n51_wifi_core_code_fffffff00804a578:
// 0xfffffff00804a578: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804a57c
_n51_wifi_core_code_fffffff00804a57c:
// 0xfffffff00804a57c: mov w8, #0x53a
mov w8, #0x53a
.globl _n51_wifi_core_code_fffffff00804a580
_n51_wifi_core_code_fffffff00804a580:
// 0xfffffff00804a580: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a584
_n51_wifi_core_code_fffffff00804a584:
// 0xfffffff00804a584: add x9, x9, #0xaa9
adrp x9, L_n51_provision_string_fffffff007253aa9@PAGE
add x9, x9, L_n51_provision_string_fffffff007253aa9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a588
_n51_wifi_core_code_fffffff00804a588:
// 0xfffffff00804a588: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a58c
_n51_wifi_core_code_fffffff00804a58c:
// 0xfffffff00804a58c: add x1, x1, #0xa4d
adrp x1, L_n51_provision_string_fffffff007253a4d@PAGE
add x1, x1, L_n51_provision_string_fffffff007253a4d@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a590
_n51_wifi_core_code_fffffff00804a590:
// 0xfffffff00804a590: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a594
_n51_wifi_core_code_fffffff00804a594:
// 0xfffffff00804a594: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a598
_n51_wifi_core_code_fffffff00804a598:
// 0xfffffff00804a598: b #0xfffffff00804a4e0
b _n51_wifi_core_code_fffffff00804a4e0
.globl _n51_wifi_core_code_fffffff00804a59c
_n51_wifi_core_code_fffffff00804a59c:
// 0xfffffff00804a59c: ldrb w9, [x19, #0xb]
ldrb w9, [x19, #0xb]
.globl _n51_wifi_core_code_fffffff00804a5a0
_n51_wifi_core_code_fffffff00804a5a0:
// 0xfffffff00804a5a0: ldrb w10, [x19, #0xc]
ldrb w10, [x19, #0xc]
.globl _n51_wifi_core_code_fffffff00804a5a4
_n51_wifi_core_code_fffffff00804a5a4:
// 0xfffffff00804a5a4: ldrb w11, [x19, #0xd]
ldrb w11, [x19, #0xd]
.globl _n51_wifi_core_code_fffffff00804a5a8
_n51_wifi_core_code_fffffff00804a5a8:
// 0xfffffff00804a5a8: ldrb w12, [x19, #0xe]
ldrb w12, [x19, #0xe]
.globl _n51_wifi_core_code_fffffff00804a5ac
_n51_wifi_core_code_fffffff00804a5ac:
// 0xfffffff00804a5ac: ldrb w13, [x19, #0xf]
ldrb w13, [x19, #0xf]
.globl _n51_wifi_core_code_fffffff00804a5b0
_n51_wifi_core_code_fffffff00804a5b0:
// 0xfffffff00804a5b0: stp x12, x13, [sp, #0x30]
stp x12, x13, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804a5b4
_n51_wifi_core_code_fffffff00804a5b4:
// 0xfffffff00804a5b4: stp x10, x11, [sp, #0x20]
stp x10, x11, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804a5b8
_n51_wifi_core_code_fffffff00804a5b8:
// 0xfffffff00804a5b8: and x8, x8, #0xff
and x8, x8, #0xff
.globl _n51_wifi_core_code_fffffff00804a5bc
_n51_wifi_core_code_fffffff00804a5bc:
// 0xfffffff00804a5bc: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804a5c0
_n51_wifi_core_code_fffffff00804a5c0:
// 0xfffffff00804a5c0: adrp x8, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a5c4
_n51_wifi_core_code_fffffff00804a5c4:
// 0xfffffff00804a5c4: add x8, x8, #0xaa9
adrp x8, L_n51_provision_string_fffffff007253aa9@PAGE
add x8, x8, L_n51_provision_string_fffffff007253aa9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a5c8
_n51_wifi_core_code_fffffff00804a5c8:
// 0xfffffff00804a5c8: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a5cc
_n51_wifi_core_code_fffffff00804a5cc:
// 0xfffffff00804a5cc: add x2, x2, #0xab6
adrp x2, L_n51_provision_string_fffffff007253ab6@PAGE
add x2, x2, L_n51_provision_string_fffffff007253ab6@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a5d0
_n51_wifi_core_code_fffffff00804a5d0:
// 0xfffffff00804a5d0: mov w9, #0x544
mov w9, #0x544
.globl _n51_wifi_core_code_fffffff00804a5d4
_n51_wifi_core_code_fffffff00804a5d4:
// 0xfffffff00804a5d4: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804a5d8
_n51_wifi_core_code_fffffff00804a5d8:
// 0xfffffff00804a5d8: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804a5dc
_n51_wifi_core_code_fffffff00804a5dc:
// 0xfffffff00804a5dc: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804a5e0
_n51_wifi_core_code_fffffff00804a5e0:
// 0xfffffff00804a5e0: b #0xfffffff00804a53c
b _n51_wifi_core_code_fffffff00804a53c
.globl _n51_wifi_core_code_fffffff00804a5e4
_n51_wifi_core_code_fffffff00804a5e4:
// 0xfffffff00804a5e4: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00804a5e8
_n51_wifi_core_code_fffffff00804a5e8:
// 0xfffffff00804a5e8: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804a5ec
_n51_wifi_core_code_fffffff00804a5ec:
// 0xfffffff00804a5ec: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804a5f0
_n51_wifi_core_code_fffffff00804a5f0:
// 0xfffffff00804a5f0: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00804a5f4
_n51_wifi_core_code_fffffff00804a5f4:
// 0xfffffff00804a5f4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804a5f8
_n51_wifi_core_code_fffffff00804a5f8:
// 0xfffffff00804a5f8: add x20, x1, #4
add x20, x1, #4
.globl _n51_wifi_core_code_fffffff00804a5fc
_n51_wifi_core_code_fffffff00804a5fc:
// 0xfffffff00804a5fc: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804a600
_n51_wifi_core_code_fffffff00804a600:
// 0xfffffff00804a600: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a604
_n51_wifi_core_code_fffffff00804a604:
// 0xfffffff00804a604: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804a608
_n51_wifi_core_code_fffffff00804a608:
// 0xfffffff00804a608: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804a60c
_n51_wifi_core_code_fffffff00804a60c:
// 0xfffffff00804a60c: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804a610
_n51_wifi_core_code_fffffff00804a610:
// 0xfffffff00804a610: cbz w0, #0xfffffff00804a624
cbz w0, _n51_wifi_core_code_fffffff00804a624
.globl _n51_wifi_core_code_fffffff00804a614
_n51_wifi_core_code_fffffff00804a614:
// 0xfffffff00804a614: ldrb w8, [x20]
ldrb w8, [x20]
.globl _n51_wifi_core_code_fffffff00804a618
_n51_wifi_core_code_fffffff00804a618:
// 0xfffffff00804a618: tbnz w8, #0, #0xfffffff00804a624
tbnz w8, #0, _n51_wifi_core_code_fffffff00804a624
.globl _n51_wifi_core_code_fffffff00804a61c
_n51_wifi_core_code_fffffff00804a61c:
// 0xfffffff00804a61c: mov w20, #0
mov w20, #0
.globl _n51_wifi_core_code_fffffff00804a620
_n51_wifi_core_code_fffffff00804a620:
// 0xfffffff00804a620: b #0xfffffff00804a668
b _n51_wifi_core_code_fffffff00804a668
.globl _n51_wifi_core_code_fffffff00804a624
_n51_wifi_core_code_fffffff00804a624:
// 0xfffffff00804a624: ldrb w8, [x19, #0x26c]
ldrb w8, [x19, #0x26c]
.globl _n51_wifi_core_code_fffffff00804a628
_n51_wifi_core_code_fffffff00804a628:
// 0xfffffff00804a628: tbz w8, #1, #0xfffffff00804a64c
tbz w8, #1, _n51_wifi_core_code_fffffff00804a64c
.globl _n51_wifi_core_code_fffffff00804a62c
_n51_wifi_core_code_fffffff00804a62c:
// 0xfffffff00804a62c: adrp x8, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a630
_n51_wifi_core_code_fffffff00804a630:
// 0xfffffff00804a630: add x8, x8, #0x9f9
adrp x8, L_n51_provision_string_fffffff0072539f9@PAGE
add x8, x8, L_n51_provision_string_fffffff0072539f9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a634
_n51_wifi_core_code_fffffff00804a634:
// 0xfffffff00804a634: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a638
_n51_wifi_core_code_fffffff00804a638:
// 0xfffffff00804a638: add x9, x9, #0x586
adrp x9, L_n51_provision_string_fffffff007253586@PAGE
add x9, x9, L_n51_provision_string_fffffff007253586@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a63c
_n51_wifi_core_code_fffffff00804a63c:
// 0xfffffff00804a63c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a640
_n51_wifi_core_code_fffffff00804a640:
// 0xfffffff00804a640: adrp x0, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a644
_n51_wifi_core_code_fffffff00804a644:
// 0xfffffff00804a644: add x0, x0, #0x939
adrp x0, L_n51_provision_string_fffffff007253939@PAGE
add x0, x0, L_n51_provision_string_fffffff007253939@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a648
_n51_wifi_core_code_fffffff00804a648:
// 0xfffffff00804a648: bl #0xfffffff0075e30e8
bl _panic
.globl _n51_wifi_core_code_fffffff00804a64c
_n51_wifi_core_code_fffffff00804a64c:
// 0xfffffff00804a64c: mov w20, #0x2bc
mov w20, #0x2bc
.globl _n51_wifi_core_code_fffffff00804a650
_n51_wifi_core_code_fffffff00804a650:
// 0xfffffff00804a650: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804a654
_n51_wifi_core_code_fffffff00804a654:
// 0xfffffff00804a654: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804a658
_n51_wifi_core_code_fffffff00804a658:
// 0xfffffff00804a658: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a65c
_n51_wifi_core_code_fffffff00804a65c:
// 0xfffffff00804a65c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a660
_n51_wifi_core_code_fffffff00804a660:
// 0xfffffff00804a660: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a664
_n51_wifi_core_code_fffffff00804a664:
// 0xfffffff00804a664: b.ge #0xfffffff00804a67c
b.ge _n51_wifi_core_code_fffffff00804a67c
.globl _n51_wifi_core_code_fffffff00804a668
_n51_wifi_core_code_fffffff00804a668:
// 0xfffffff00804a668: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804a66c
_n51_wifi_core_code_fffffff00804a66c:
// 0xfffffff00804a66c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804a670
_n51_wifi_core_code_fffffff00804a670:
// 0xfffffff00804a670: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804a674
_n51_wifi_core_code_fffffff00804a674:
// 0xfffffff00804a674: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00804a678
_n51_wifi_core_code_fffffff00804a678:
// 0xfffffff00804a678: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804a67c
_n51_wifi_core_code_fffffff00804a67c:
// 0xfffffff00804a67c: mov w8, #0x612
mov w8, #0x612
.globl _n51_wifi_core_code_fffffff00804a680
_n51_wifi_core_code_fffffff00804a680:
// 0xfffffff00804a680: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a684
_n51_wifi_core_code_fffffff00804a684:
// 0xfffffff00804a684: add x9, x9, #0x9f9
adrp x9, L_n51_provision_string_fffffff0072539f9@PAGE
add x9, x9, L_n51_provision_string_fffffff0072539f9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a688
_n51_wifi_core_code_fffffff00804a688:
// 0xfffffff00804a688: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a68c
_n51_wifi_core_code_fffffff00804a68c:
// 0xfffffff00804a68c: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a690
_n51_wifi_core_code_fffffff00804a690:
// 0xfffffff00804a690: add x1, x1, #0xa06
adrp x1, L_n51_provision_string_fffffff007253a06@PAGE
add x1, x1, L_n51_provision_string_fffffff007253a06@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a694
_n51_wifi_core_code_fffffff00804a694:
// 0xfffffff00804a694: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a698
_n51_wifi_core_code_fffffff00804a698:
// 0xfffffff00804a698: b #0xfffffff00804a668
b _n51_wifi_core_code_fffffff00804a668
.globl _n51_wifi_core_code_fffffff00804a69c
_n51_wifi_core_code_fffffff00804a69c:
// 0xfffffff00804a69c: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff00804a6a0
_n51_wifi_core_code_fffffff00804a6a0:
// 0xfffffff00804a6a0: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804a6a4
_n51_wifi_core_code_fffffff00804a6a4:
// 0xfffffff00804a6a4: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804a6a8
_n51_wifi_core_code_fffffff00804a6a8:
// 0xfffffff00804a6a8: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804a6ac
_n51_wifi_core_code_fffffff00804a6ac:
// 0xfffffff00804a6ac: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804a6b0
_n51_wifi_core_code_fffffff00804a6b0:
// 0xfffffff00804a6b0: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff00804a6b4
_n51_wifi_core_code_fffffff00804a6b4:
// 0xfffffff00804a6b4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804a6b8
_n51_wifi_core_code_fffffff00804a6b8:
// 0xfffffff00804a6b8: ldrb w8, [x1, #1]
ldrb w8, [x1, #1]
.globl _n51_wifi_core_code_fffffff00804a6bc
_n51_wifi_core_code_fffffff00804a6bc:
// 0xfffffff00804a6bc: tbnz w8, #3, #0xfffffff00804a738
tbnz w8, #3, _n51_wifi_core_code_fffffff00804a738
.globl _n51_wifi_core_code_fffffff00804a6c0
_n51_wifi_core_code_fffffff00804a6c0:
// 0xfffffff00804a6c0: ldr x0, [x19, #0x28]
ldr x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff00804a6c4
_n51_wifi_core_code_fffffff00804a6c4:
// 0xfffffff00804a6c4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804a6c8
_n51_wifi_core_code_fffffff00804a6c8:
// 0xfffffff00804a6c8: ldr x8, [x8, #0x1e0]
ldr x8, [x8, #488]
.globl _n51_wifi_core_code_fffffff00804a6cc
_n51_wifi_core_code_fffffff00804a6cc:
// 0xfffffff00804a6cc: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff00804a6d0
_n51_wifi_core_code_fffffff00804a6d0:
// 0xfffffff00804a6d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a6d4
_n51_wifi_core_code_fffffff00804a6d4:
// 0xfffffff00804a6d4: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00804a6d8
_n51_wifi_core_code_fffffff00804a6d8:
// 0xfffffff00804a6d8: adrp x22, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00804a6dc
_n51_wifi_core_code_fffffff00804a6dc:
// 0xfffffff00804a6dc: add x22, x22, #0xbfb
adrp x22, L_n51_provision_string_fffffff00725fbfb@PAGE
add x22, x22, L_n51_provision_string_fffffff00725fbfb@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a6e0
_n51_wifi_core_code_fffffff00804a6e0:
// 0xfffffff00804a6e0: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804a6e4
_n51_wifi_core_code_fffffff00804a6e4:
// 0xfffffff00804a6e4: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff00804a6e8
_n51_wifi_core_code_fffffff00804a6e8:
// 0xfffffff00804a6e8: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff00804a6ec
_n51_wifi_core_code_fffffff00804a6ec:
// 0xfffffff00804a6ec: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804a6f0
_n51_wifi_core_code_fffffff00804a6f0:
// 0xfffffff00804a6f0: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00804a6f4
_n51_wifi_core_code_fffffff00804a6f4:
// 0xfffffff00804a6f4: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff00804a6f8
_n51_wifi_core_code_fffffff00804a6f8:
// 0xfffffff00804a6f8: cbz w0, #0xfffffff00804a70c
cbz w0, _n51_wifi_core_code_fffffff00804a70c
.globl _n51_wifi_core_code_fffffff00804a6fc
_n51_wifi_core_code_fffffff00804a6fc:
// 0xfffffff00804a6fc: add x3, x20, #4
add x3, x20, #4
.globl _n51_wifi_core_code_fffffff00804a700
_n51_wifi_core_code_fffffff00804a700:
// 0xfffffff00804a700: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a704
_n51_wifi_core_code_fffffff00804a704:
// 0xfffffff00804a704: add x1, x1, #0x7dc
adrp x1, L_n51_provision_string_fffffff0072537dc@PAGE
add x1, x1, L_n51_provision_string_fffffff0072537dc@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a708
_n51_wifi_core_code_fffffff00804a708:
// 0xfffffff00804a708: b #0xfffffff00804a728
b _n51_wifi_core_code_fffffff00804a728
.globl _n51_wifi_core_code_fffffff00804a70c
_n51_wifi_core_code_fffffff00804a70c:
// 0xfffffff00804a70c: ldr x0, [x19, #0x28]
ldr x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff00804a710
_n51_wifi_core_code_fffffff00804a710:
// 0xfffffff00804a710: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804a714
_n51_wifi_core_code_fffffff00804a714:
// 0xfffffff00804a714: ldr x8, [x8, #0x1e0]
ldr x8, [x8, #488]
.globl _n51_wifi_core_code_fffffff00804a718
_n51_wifi_core_code_fffffff00804a718:
// 0xfffffff00804a718: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff00804a71c
_n51_wifi_core_code_fffffff00804a71c:
// 0xfffffff00804a71c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a720
_n51_wifi_core_code_fffffff00804a720:
// 0xfffffff00804a720: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff00804a724
_n51_wifi_core_code_fffffff00804a724:
// 0xfffffff00804a724: add x3, x20, #4
add x3, x20, #4
.globl _n51_wifi_core_code_fffffff00804a728
_n51_wifi_core_code_fffffff00804a728:
// 0xfffffff00804a728: adrp x2, #0xfffffff007201000
nop
.globl _n51_wifi_core_code_fffffff00804a72c
_n51_wifi_core_code_fffffff00804a72c:
// 0xfffffff00804a72c: add x2, x2, #0xbb
adrp x2, L_n51_provision_string_fffffff0072010bb@PAGE
add x2, x2, L_n51_provision_string_fffffff0072010bb@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a730
_n51_wifi_core_code_fffffff00804a730:
// 0xfffffff00804a730: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804a734
_n51_wifi_core_code_fffffff00804a734:
// 0xfffffff00804a734: bl #0xfffffff00804a7d4
bl _n51_wifi_core_code_fffffff00804a7d4
.globl _n51_wifi_core_code_fffffff00804a738
_n51_wifi_core_code_fffffff00804a738:
// 0xfffffff00804a738: add x20, x20, #0x10
add x20, x20, #0x10
.globl _n51_wifi_core_code_fffffff00804a73c
_n51_wifi_core_code_fffffff00804a73c:
// 0xfffffff00804a73c: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804a740
_n51_wifi_core_code_fffffff00804a740:
// 0xfffffff00804a740: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a744
_n51_wifi_core_code_fffffff00804a744:
// 0xfffffff00804a744: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804a748
_n51_wifi_core_code_fffffff00804a748:
// 0xfffffff00804a748: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804a74c
_n51_wifi_core_code_fffffff00804a74c:
// 0xfffffff00804a74c: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804a750
_n51_wifi_core_code_fffffff00804a750:
// 0xfffffff00804a750: cbz w0, #0xfffffff00804a798
cbz w0, _n51_wifi_core_code_fffffff00804a798
.globl _n51_wifi_core_code_fffffff00804a754
_n51_wifi_core_code_fffffff00804a754:
// 0xfffffff00804a754: ldrb w8, [x20]
ldrb w8, [x20]
.globl _n51_wifi_core_code_fffffff00804a758
_n51_wifi_core_code_fffffff00804a758:
// 0xfffffff00804a758: tbnz w8, #0, #0xfffffff00804a798
tbnz w8, #0, _n51_wifi_core_code_fffffff00804a798
.globl _n51_wifi_core_code_fffffff00804a75c
_n51_wifi_core_code_fffffff00804a75c:
// 0xfffffff00804a75c: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804a760
_n51_wifi_core_code_fffffff00804a760:
// 0xfffffff00804a760: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804a764
_n51_wifi_core_code_fffffff00804a764:
// 0xfffffff00804a764: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff00804a768
_n51_wifi_core_code_fffffff00804a768:
// 0xfffffff00804a768: adrp x21, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a76c
_n51_wifi_core_code_fffffff00804a76c:
// 0xfffffff00804a76c: add x21, x21, #0x7e1
adrp x21, L_n51_provision_string_fffffff0072537e1@PAGE
add x21, x21, L_n51_provision_string_fffffff0072537e1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a770
_n51_wifi_core_code_fffffff00804a770:
// 0xfffffff00804a770: mov w3, #6
mov w3, #6
.globl _n51_wifi_core_code_fffffff00804a774
_n51_wifi_core_code_fffffff00804a774:
// 0xfffffff00804a774: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff00804a778
_n51_wifi_core_code_fffffff00804a778:
// 0xfffffff00804a778: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff00804a77c
_n51_wifi_core_code_fffffff00804a77c:
// 0xfffffff00804a77c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a780
_n51_wifi_core_code_fffffff00804a780:
// 0xfffffff00804a780: tbnz w0, #0, #0xfffffff00804a798
tbnz w0, #0, _n51_wifi_core_code_fffffff00804a798
.globl _n51_wifi_core_code_fffffff00804a784
_n51_wifi_core_code_fffffff00804a784:
// 0xfffffff00804a784: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804a788
_n51_wifi_core_code_fffffff00804a788:
// 0xfffffff00804a788: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a78c
_n51_wifi_core_code_fffffff00804a78c:
// 0xfffffff00804a78c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a790
_n51_wifi_core_code_fffffff00804a790:
// 0xfffffff00804a790: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a794
_n51_wifi_core_code_fffffff00804a794:
// 0xfffffff00804a794: b.ge #0xfffffff00804a7b0
b.ge _n51_wifi_core_code_fffffff00804a7b0
.globl _n51_wifi_core_code_fffffff00804a798
_n51_wifi_core_code_fffffff00804a798:
// 0xfffffff00804a798: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00804a79c
_n51_wifi_core_code_fffffff00804a79c:
// 0xfffffff00804a79c: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804a7a0
_n51_wifi_core_code_fffffff00804a7a0:
// 0xfffffff00804a7a0: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804a7a4
_n51_wifi_core_code_fffffff00804a7a4:
// 0xfffffff00804a7a4: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804a7a8
_n51_wifi_core_code_fffffff00804a7a8:
// 0xfffffff00804a7a8: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff00804a7ac
_n51_wifi_core_code_fffffff00804a7ac:
// 0xfffffff00804a7ac: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804a7b0
_n51_wifi_core_code_fffffff00804a7b0:
// 0xfffffff00804a7b0: mov w8, #0x5d2
mov w8, #0x5d2
.globl _n51_wifi_core_code_fffffff00804a7b4
_n51_wifi_core_code_fffffff00804a7b4:
// 0xfffffff00804a7b4: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a7b8
_n51_wifi_core_code_fffffff00804a7b8:
// 0xfffffff00804a7b8: add x9, x9, #0x81a
adrp x9, L_n51_provision_string_fffffff00725381a@PAGE
add x9, x9, L_n51_provision_string_fffffff00725381a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a7bc
_n51_wifi_core_code_fffffff00804a7bc:
// 0xfffffff00804a7bc: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804a7c0
_n51_wifi_core_code_fffffff00804a7c0:
// 0xfffffff00804a7c0: stp x8, x21, [sp, #8]
stp x8, x21, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804a7c4
_n51_wifi_core_code_fffffff00804a7c4:
// 0xfffffff00804a7c4: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a7c8
_n51_wifi_core_code_fffffff00804a7c8:
// 0xfffffff00804a7c8: add x1, x1, #0x7f6
adrp x1, L_n51_provision_string_fffffff0072537f6@PAGE
add x1, x1, L_n51_provision_string_fffffff0072537f6@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a7cc
_n51_wifi_core_code_fffffff00804a7cc:
// 0xfffffff00804a7cc: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a7d0
_n51_wifi_core_code_fffffff00804a7d0:
// 0xfffffff00804a7d0: b #0xfffffff00804a798
b _n51_wifi_core_code_fffffff00804a798
.globl _n51_wifi_core_code_fffffff00804a7d4
_n51_wifi_core_code_fffffff00804a7d4:
// 0xfffffff00804a7d4: sub sp, sp, #0xc0
sub sp, sp, #0xc0
.globl _n51_wifi_core_code_fffffff00804a7d8
_n51_wifi_core_code_fffffff00804a7d8:
// 0xfffffff00804a7d8: stp x28, x27, [sp, #0x60]
stp x28, x27, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804a7dc
_n51_wifi_core_code_fffffff00804a7dc:
// 0xfffffff00804a7dc: stp x26, x25, [sp, #0x70]
stp x26, x25, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804a7e0
_n51_wifi_core_code_fffffff00804a7e0:
// 0xfffffff00804a7e0: stp x24, x23, [sp, #0x80]
stp x24, x23, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804a7e4
_n51_wifi_core_code_fffffff00804a7e4:
// 0xfffffff00804a7e4: stp x22, x21, [sp, #0x90]
stp x22, x21, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00804a7e8
_n51_wifi_core_code_fffffff00804a7e8:
// 0xfffffff00804a7e8: stp x20, x19, [sp, #0xa0]
stp x20, x19, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804a7ec
_n51_wifi_core_code_fffffff00804a7ec:
// 0xfffffff00804a7ec: stp x29, x30, [sp, #0xb0]
stp x29, x30, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00804a7f0
_n51_wifi_core_code_fffffff00804a7f0:
// 0xfffffff00804a7f0: add x29, sp, #0xb0
add x29, sp, #0xb0
.globl _n51_wifi_core_code_fffffff00804a7f4
_n51_wifi_core_code_fffffff00804a7f4:
// 0xfffffff00804a7f4: mov x21, x3
mov x21, x3
.globl _n51_wifi_core_code_fffffff00804a7f8
_n51_wifi_core_code_fffffff00804a7f8:
// 0xfffffff00804a7f8: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff00804a7fc
_n51_wifi_core_code_fffffff00804a7fc:
// 0xfffffff00804a7fc: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff00804a800
_n51_wifi_core_code_fffffff00804a800:
// 0xfffffff00804a800: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00804a804
_n51_wifi_core_code_fffffff00804a804:
// 0xfffffff00804a804: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff00804a808
_n51_wifi_core_code_fffffff00804a808:
// 0xfffffff00804a808: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804a80c
_n51_wifi_core_code_fffffff00804a80c:
// 0xfffffff00804a80c: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff00804a810
_n51_wifi_core_code_fffffff00804a810:
// 0xfffffff00804a810: str x8, [sp, #0x58]
str x8, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff00804a814
_n51_wifi_core_code_fffffff00804a814:
// 0xfffffff00804a814: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff00804a818
_n51_wifi_core_code_fffffff00804a818:
// 0xfffffff00804a818: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff00804a81c
_n51_wifi_core_code_fffffff00804a81c:
// 0xfffffff00804a81c: bl #0xfffffff007c482f4
bl __ZN9IOService12nameMatchingEPKcP12OSDictionary
.globl _n51_wifi_core_code_fffffff00804a820
_n51_wifi_core_code_fffffff00804a820:
// 0xfffffff00804a820: cbz x0, #0xfffffff00804a910
cbz x0, _n51_wifi_core_code_fffffff00804a910
.globl _n51_wifi_core_code_fffffff00804a824
_n51_wifi_core_code_fffffff00804a824:
// 0xfffffff00804a824: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff00804a828
_n51_wifi_core_code_fffffff00804a828:
// 0xfffffff00804a828: mov x1, #0xc800
mov x1, #0xc800
.globl _n51_wifi_core_code_fffffff00804a82c
_n51_wifi_core_code_fffffff00804a82c:
// 0xfffffff00804a82c: movk x1, #0xa817, lsl #16
movk x1, #0xa817, lsl #16
.globl _n51_wifi_core_code_fffffff00804a830
_n51_wifi_core_code_fffffff00804a830:
// 0xfffffff00804a830: movk x1, #4, lsl #32
movk x1, #4, lsl #32
.globl _n51_wifi_core_code_fffffff00804a834
_n51_wifi_core_code_fffffff00804a834:
// 0xfffffff00804a834: bl #0xfffffff007c3cd78
bl __ZN9IOService22waitForMatchingServiceEP12OSDictionaryy
.globl _n51_wifi_core_code_fffffff00804a838
_n51_wifi_core_code_fffffff00804a838:
// 0xfffffff00804a838: cbz x0, #0xfffffff00804a880
cbz x0, _n51_wifi_core_code_fffffff00804a880
.globl _n51_wifi_core_code_fffffff00804a83c
_n51_wifi_core_code_fffffff00804a83c:
// 0xfffffff00804a83c: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff00804a840
_n51_wifi_core_code_fffffff00804a840:
// 0xfffffff00804a840: str x0, [sp, #0x50]
str x0, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804a844
_n51_wifi_core_code_fffffff00804a844:
// 0xfffffff00804a844: mov w0, #0x20
mov w0, #0x20
.globl _n51_wifi_core_code_fffffff00804a848
_n51_wifi_core_code_fffffff00804a848:
// 0xfffffff00804a848: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff00804a84c
_n51_wifi_core_code_fffffff00804a84c:
// 0xfffffff00804a84c: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff00804a850
_n51_wifi_core_code_fffffff00804a850:
// 0xfffffff00804a850: bl #0xfffffff007c07540
bl __ZN5OSSetC2Ev
.globl _n51_wifi_core_code_fffffff00804a854
_n51_wifi_core_code_fffffff00804a854:
// 0xfffffff00804a854: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804a858
_n51_wifi_core_code_fffffff00804a858:
// 0xfffffff00804a858: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff00804a85c
_n51_wifi_core_code_fffffff00804a85c:
// 0xfffffff00804a85c: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff00804a860
_n51_wifi_core_code_fffffff00804a860:
// 0xfffffff00804a860: mov w3, #1
mov w3, #1
.globl _n51_wifi_core_code_fffffff00804a864
_n51_wifi_core_code_fffffff00804a864:
// 0xfffffff00804a864: add x1, sp, #0x50
add x1, sp, #0x50
.globl _n51_wifi_core_code_fffffff00804a868
_n51_wifi_core_code_fffffff00804a868:
// 0xfffffff00804a868: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a86c
_n51_wifi_core_code_fffffff00804a86c:
// 0xfffffff00804a86c: cbz w0, #0xfffffff00804a894
cbz w0, _n51_wifi_core_code_fffffff00804a894
.globl _n51_wifi_core_code_fffffff00804a870
_n51_wifi_core_code_fffffff00804a870:
// 0xfffffff00804a870: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff00804a874
_n51_wifi_core_code_fffffff00804a874:
// 0xfffffff00804a874: bl #0xfffffff007be0f58
bl __ZN20OSCollectionIterator14withCollectionEPK12OSCollection
.globl _n51_wifi_core_code_fffffff00804a878
_n51_wifi_core_code_fffffff00804a878:
// 0xfffffff00804a878: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff00804a87c
_n51_wifi_core_code_fffffff00804a87c:
// 0xfffffff00804a87c: b #0xfffffff00804a898
b _n51_wifi_core_code_fffffff00804a898
.globl _n51_wifi_core_code_fffffff00804a880
_n51_wifi_core_code_fffffff00804a880:
// 0xfffffff00804a880: adrp x0, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a884
_n51_wifi_core_code_fffffff00804a884:
// 0xfffffff00804a884: add x0, x0, #0x82d
adrp x0, L_n51_provision_string_fffffff00725382d@PAGE
add x0, x0, L_n51_provision_string_fffffff00725382d@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a888
_n51_wifi_core_code_fffffff00804a888:
// 0xfffffff00804a888: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff00804a88c
_n51_wifi_core_code_fffffff00804a88c:
// 0xfffffff00804a88c: mov x23, #0
mov x23, #0
.globl _n51_wifi_core_code_fffffff00804a890
_n51_wifi_core_code_fffffff00804a890:
// 0xfffffff00804a890: b #0xfffffff00804a8b8
b _n51_wifi_core_code_fffffff00804a8b8
.globl _n51_wifi_core_code_fffffff00804a894
_n51_wifi_core_code_fffffff00804a894:
// 0xfffffff00804a894: mov x23, #0
mov x23, #0
.globl _n51_wifi_core_code_fffffff00804a898
_n51_wifi_core_code_fffffff00804a898:
// 0xfffffff00804a898: ldr x8, [x26]
ldr x8, [x26]
.globl _n51_wifi_core_code_fffffff00804a89c
_n51_wifi_core_code_fffffff00804a89c:
// 0xfffffff00804a89c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804a8a0
_n51_wifi_core_code_fffffff00804a8a0:
// 0xfffffff00804a8a0: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff00804a8a4
_n51_wifi_core_code_fffffff00804a8a4:
// 0xfffffff00804a8a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a8a8
_n51_wifi_core_code_fffffff00804a8a8:
// 0xfffffff00804a8a8: ldr x8, [x25]
ldr x8, [x25]
.globl _n51_wifi_core_code_fffffff00804a8ac
_n51_wifi_core_code_fffffff00804a8ac:
// 0xfffffff00804a8ac: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804a8b0
_n51_wifi_core_code_fffffff00804a8b0:
// 0xfffffff00804a8b0: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff00804a8b4
_n51_wifi_core_code_fffffff00804a8b4:
// 0xfffffff00804a8b4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a8b8
_n51_wifi_core_code_fffffff00804a8b8:
// 0xfffffff00804a8b8: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff00804a8bc
_n51_wifi_core_code_fffffff00804a8bc:
// 0xfffffff00804a8bc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804a8c0
_n51_wifi_core_code_fffffff00804a8c0:
// 0xfffffff00804a8c0: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff00804a8c4
_n51_wifi_core_code_fffffff00804a8c4:
// 0xfffffff00804a8c4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a8c8
_n51_wifi_core_code_fffffff00804a8c8:
// 0xfffffff00804a8c8: cbz x23, #0xfffffff00804a910
cbz x23, _n51_wifi_core_code_fffffff00804a910
.globl _n51_wifi_core_code_fffffff00804a8cc
_n51_wifi_core_code_fffffff00804a8cc:
// 0xfffffff00804a8cc: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff00804a8d0
_n51_wifi_core_code_fffffff00804a8d0:
// 0xfffffff00804a8d0: ldr x8, [x8, #0x80]
ldr x8, [x8, #136]
.globl _n51_wifi_core_code_fffffff00804a8d4
_n51_wifi_core_code_fffffff00804a8d4:
// 0xfffffff00804a8d4: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00804a8d8
_n51_wifi_core_code_fffffff00804a8d8:
// 0xfffffff00804a8d8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a8dc
_n51_wifi_core_code_fffffff00804a8dc:
// 0xfffffff00804a8dc: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_core_code_fffffff00804a8e0
_n51_wifi_core_code_fffffff00804a8e0:
// 0xfffffff00804a8e0: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804a8e4
_n51_wifi_core_code_fffffff00804a8e4:
// 0xfffffff00804a8e4: ldr x24, [x8, #0x420]
adrp x24, __ZN9IOService10gMetaClassE@GOTPAGE
ldr x24, [x24, __ZN9IOService10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804a8e8
_n51_wifi_core_code_fffffff00804a8e8:
// 0xfffffff00804a8e8: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff00804a8ec
_n51_wifi_core_code_fffffff00804a8ec:
// 0xfffffff00804a8ec: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00804a8f0
_n51_wifi_core_code_fffffff00804a8f0:
// 0xfffffff00804a8f0: cbz x0, #0xfffffff00804aa7c
cbz x0, _n51_wifi_core_code_fffffff00804aa7c
.globl _n51_wifi_core_code_fffffff00804a8f4
_n51_wifi_core_code_fffffff00804a8f4:
// 0xfffffff00804a8f4: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff00804a8f8
_n51_wifi_core_code_fffffff00804a8f8:
// 0xfffffff00804a8f8: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00804a8fc
_n51_wifi_core_code_fffffff00804a8fc:
// 0xfffffff00804a8fc: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804a900
_n51_wifi_core_code_fffffff00804a900:
// 0xfffffff00804a900: ldr x25, [x8, #0x928]
adrp x25, __ZN6OSData10gMetaClassE@GOTPAGE
ldr x25, [x25, __ZN6OSData10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804a904
_n51_wifi_core_code_fffffff00804a904:
// 0xfffffff00804a904: adrp x28, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804a908
_n51_wifi_core_code_fffffff00804a908:
// 0xfffffff00804a908: add x28, x28, #0x90f
adrp x28, L_n51_provision_constants@PAGE
add x28, x28, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a90c
_n51_wifi_core_code_fffffff00804a90c:
// 0xfffffff00804a90c: b #0xfffffff00804a978
b _n51_wifi_core_code_fffffff00804a978
.globl _n51_wifi_core_code_fffffff00804a910
_n51_wifi_core_code_fffffff00804a910:
// 0xfffffff00804a910: mov w21, #0x2f0
mov w21, #0x2f0
.globl _n51_wifi_core_code_fffffff00804a914
_n51_wifi_core_code_fffffff00804a914:
// 0xfffffff00804a914: movk w21, #0xe000, lsl #16
movk w21, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804a918
_n51_wifi_core_code_fffffff00804a918:
// 0xfffffff00804a918: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a91c
_n51_wifi_core_code_fffffff00804a91c:
// 0xfffffff00804a91c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a920
_n51_wifi_core_code_fffffff00804a920:
// 0xfffffff00804a920: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804a924
_n51_wifi_core_code_fffffff00804a924:
// 0xfffffff00804a924: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804a928
_n51_wifi_core_code_fffffff00804a928:
// 0xfffffff00804a928: b.lt #0xfffffff00804aa90
b.lt _n51_wifi_core_code_fffffff00804aa90
.globl _n51_wifi_core_code_fffffff00804a92c
_n51_wifi_core_code_fffffff00804a92c:
// 0xfffffff00804a92c: mov w8, #0x5ec
mov w8, #0x5ec
.globl _n51_wifi_core_code_fffffff00804a930
_n51_wifi_core_code_fffffff00804a930:
// 0xfffffff00804a930: adrp x9, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a934
_n51_wifi_core_code_fffffff00804a934:
// 0xfffffff00804a934: add x9, x9, #0x8b9
adrp x9, L_n51_provision_string_fffffff0072538b9@PAGE
add x9, x9, L_n51_provision_string_fffffff0072538b9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a938
_n51_wifi_core_code_fffffff00804a938:
// 0xfffffff00804a938: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804a93c
_n51_wifi_core_code_fffffff00804a93c:
// 0xfffffff00804a93c: stp x8, x19, [sp, #8]
stp x8, x19, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804a940
_n51_wifi_core_code_fffffff00804a940:
// 0xfffffff00804a940: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a944
_n51_wifi_core_code_fffffff00804a944:
// 0xfffffff00804a944: add x1, x1, #0x872
adrp x1, L_n51_provision_string_fffffff007253872@PAGE
add x1, x1, L_n51_provision_string_fffffff007253872@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a948
_n51_wifi_core_code_fffffff00804a948:
// 0xfffffff00804a948: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a94c
_n51_wifi_core_code_fffffff00804a94c:
// 0xfffffff00804a94c: b #0xfffffff00804aa90
b _n51_wifi_core_code_fffffff00804aa90
.globl _n51_wifi_core_code_fffffff00804a950
_n51_wifi_core_code_fffffff00804a950:
// 0xfffffff00804a950: stp x22, x19, [sp, #0x10]
stp x22, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804a954
_n51_wifi_core_code_fffffff00804a954:
// 0xfffffff00804a954: adrp x8, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a958
_n51_wifi_core_code_fffffff00804a958:
// 0xfffffff00804a958: add x8, x8, #0x8b9
adrp x8, L_n51_provision_string_fffffff0072538b9@PAGE
add x8, x8, L_n51_provision_string_fffffff0072538b9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a95c
_n51_wifi_core_code_fffffff00804a95c:
// 0xfffffff00804a95c: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804a960
_n51_wifi_core_code_fffffff00804a960:
// 0xfffffff00804a960: mov w8, #0x5f8
mov w8, #0x5f8
.globl _n51_wifi_core_code_fffffff00804a964
_n51_wifi_core_code_fffffff00804a964:
// 0xfffffff00804a964: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804a968
_n51_wifi_core_code_fffffff00804a968:
// 0xfffffff00804a968: adrp x1, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804a96c
_n51_wifi_core_code_fffffff00804a96c:
// 0xfffffff00804a96c: add x1, x1, #0x8cc
adrp x1, L_n51_provision_string_fffffff0072538cc@PAGE
add x1, x1, L_n51_provision_string_fffffff0072538cc@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804a970
_n51_wifi_core_code_fffffff00804a970:
// 0xfffffff00804a970: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804a974
_n51_wifi_core_code_fffffff00804a974:
// 0xfffffff00804a974: b #0xfffffff00804aa5c
b _n51_wifi_core_code_fffffff00804aa5c
.globl _n51_wifi_core_code_fffffff00804a978
_n51_wifi_core_code_fffffff00804a978:
// 0xfffffff00804a978: ldr x8, [x26]
ldr x8, [x26]
.globl _n51_wifi_core_code_fffffff00804a97c
_n51_wifi_core_code_fffffff00804a97c:
// 0xfffffff00804a97c: ldr x8, [x8, #0x110]
ldr x8, [x8, #280]
.globl _n51_wifi_core_code_fffffff00804a980
_n51_wifi_core_code_fffffff00804a980:
// 0xfffffff00804a980: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff00804a984
_n51_wifi_core_code_fffffff00804a984:
// 0xfffffff00804a984: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00804a988
_n51_wifi_core_code_fffffff00804a988:
// 0xfffffff00804a988: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a98c
_n51_wifi_core_code_fffffff00804a98c:
// 0xfffffff00804a98c: mov x1, x25
mov x1, x25
.globl _n51_wifi_core_code_fffffff00804a990
_n51_wifi_core_code_fffffff00804a990:
// 0xfffffff00804a990: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00804a994
_n51_wifi_core_code_fffffff00804a994:
// 0xfffffff00804a994: cbz x0, #0xfffffff00804a9c4
cbz x0, _n51_wifi_core_code_fffffff00804a9c4
.globl _n51_wifi_core_code_fffffff00804a998
_n51_wifi_core_code_fffffff00804a998:
// 0xfffffff00804a998: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804a99c
_n51_wifi_core_code_fffffff00804a99c:
// 0xfffffff00804a99c: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff00804a9a0
_n51_wifi_core_code_fffffff00804a9a0:
// 0xfffffff00804a9a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a9a4
_n51_wifi_core_code_fffffff00804a9a4:
// 0xfffffff00804a9a4: mov x27, x0
mov x27, x0
.globl _n51_wifi_core_code_fffffff00804a9a8
_n51_wifi_core_code_fffffff00804a9a8:
// 0xfffffff00804a9a8: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804a9ac
_n51_wifi_core_code_fffffff00804a9ac:
// 0xfffffff00804a9ac: mov x0, x28
mov x0, x28
.globl _n51_wifi_core_code_fffffff00804a9b0
_n51_wifi_core_code_fffffff00804a9b0:
// 0xfffffff00804a9b0: mov x1, x27
mov x1, x27
.globl _n51_wifi_core_code_fffffff00804a9b4
_n51_wifi_core_code_fffffff00804a9b4:
// 0xfffffff00804a9b4: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804a9b8
_n51_wifi_core_code_fffffff00804a9b8:
// 0xfffffff00804a9b8: cbz w0, #0xfffffff00804a9c4
cbz w0, _n51_wifi_core_code_fffffff00804a9c4
.globl _n51_wifi_core_code_fffffff00804a9bc
_n51_wifi_core_code_fffffff00804a9bc:
// 0xfffffff00804a9bc: ldrb w8, [x27]
ldrb w8, [x27]
.globl _n51_wifi_core_code_fffffff00804a9c0
_n51_wifi_core_code_fffffff00804a9c0:
// 0xfffffff00804a9c0: tbz w8, #0, #0xfffffff00804aa5c
tbz w8, #0, _n51_wifi_core_code_fffffff00804aa5c
.globl _n51_wifi_core_code_fffffff00804a9c4
_n51_wifi_core_code_fffffff00804a9c4:
// 0xfffffff00804a9c4: ldr x8, [x26]
ldr x8, [x26]
.globl _n51_wifi_core_code_fffffff00804a9c8
_n51_wifi_core_code_fffffff00804a9c8:
// 0xfffffff00804a9c8: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff00804a9cc
_n51_wifi_core_code_fffffff00804a9cc:
// 0xfffffff00804a9cc: mov w3, #6
mov w3, #6
.globl _n51_wifi_core_code_fffffff00804a9d0
_n51_wifi_core_code_fffffff00804a9d0:
// 0xfffffff00804a9d0: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff00804a9d4
_n51_wifi_core_code_fffffff00804a9d4:
// 0xfffffff00804a9d4: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00804a9d8
_n51_wifi_core_code_fffffff00804a9d8:
// 0xfffffff00804a9d8: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00804a9dc
_n51_wifi_core_code_fffffff00804a9dc:
// 0xfffffff00804a9dc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804a9e0
_n51_wifi_core_code_fffffff00804a9e0:
// 0xfffffff00804a9e0: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00804a9e4
_n51_wifi_core_code_fffffff00804a9e4:
// 0xfffffff00804a9e4: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804a9e8
_n51_wifi_core_code_fffffff00804a9e8:
// 0xfffffff00804a9e8: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804a9ec
_n51_wifi_core_code_fffffff00804a9ec:
// 0xfffffff00804a9ec: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804a9f0
_n51_wifi_core_code_fffffff00804a9f0:
// 0xfffffff00804a9f0: tbz w8, #0, #0xfffffff00804aa54
tbz w8, #0, _n51_wifi_core_code_fffffff00804aa54
.globl _n51_wifi_core_code_fffffff00804a9f4
_n51_wifi_core_code_fffffff00804a9f4:
// 0xfffffff00804a9f4: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff00804a9f8
_n51_wifi_core_code_fffffff00804a9f8:
// 0xfffffff00804a9f8: b.lt #0xfffffff00804aa5c
b.lt _n51_wifi_core_code_fffffff00804aa5c
.globl _n51_wifi_core_code_fffffff00804a9fc
_n51_wifi_core_code_fffffff00804a9fc:
// 0xfffffff00804a9fc: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff00804aa00
_n51_wifi_core_code_fffffff00804aa00:
// 0xfffffff00804aa00: tbz w8, #7, #0xfffffff00804aa5c
tbz w8, #7, _n51_wifi_core_code_fffffff00804aa5c
.globl _n51_wifi_core_code_fffffff00804aa04
_n51_wifi_core_code_fffffff00804aa04:
// 0xfffffff00804aa04: ldrb w8, [x21]
ldrb w8, [x21]
.globl _n51_wifi_core_code_fffffff00804aa08
_n51_wifi_core_code_fffffff00804aa08:
// 0xfffffff00804aa08: ldrb w9, [x21, #1]
ldrb w9, [x21, #1]
.globl _n51_wifi_core_code_fffffff00804aa0c
_n51_wifi_core_code_fffffff00804aa0c:
// 0xfffffff00804aa0c: ldrb w10, [x21, #2]
ldrb w10, [x21, #2]
.globl _n51_wifi_core_code_fffffff00804aa10
_n51_wifi_core_code_fffffff00804aa10:
// 0xfffffff00804aa10: ldrb w11, [x21, #3]
ldrb w11, [x21, #3]
.globl _n51_wifi_core_code_fffffff00804aa14
_n51_wifi_core_code_fffffff00804aa14:
// 0xfffffff00804aa14: ldrb w12, [x21, #4]
ldrb w12, [x21, #4]
.globl _n51_wifi_core_code_fffffff00804aa18
_n51_wifi_core_code_fffffff00804aa18:
// 0xfffffff00804aa18: ldrb w13, [x21, #5]
ldrb w13, [x21, #5]
.globl _n51_wifi_core_code_fffffff00804aa1c
_n51_wifi_core_code_fffffff00804aa1c:
// 0xfffffff00804aa1c: stp x12, x13, [sp, #0x40]
stp x12, x13, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804aa20
_n51_wifi_core_code_fffffff00804aa20:
// 0xfffffff00804aa20: stp x10, x11, [sp, #0x30]
stp x10, x11, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804aa24
_n51_wifi_core_code_fffffff00804aa24:
// 0xfffffff00804aa24: stp x8, x9, [sp, #0x20]
stp x8, x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804aa28
_n51_wifi_core_code_fffffff00804aa28:
// 0xfffffff00804aa28: stp x22, x19, [sp, #0x10]
stp x22, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804aa2c
_n51_wifi_core_code_fffffff00804aa2c:
// 0xfffffff00804aa2c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804aa30
_n51_wifi_core_code_fffffff00804aa30:
// 0xfffffff00804aa30: adrp x8, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804aa34
_n51_wifi_core_code_fffffff00804aa34:
// 0xfffffff00804aa34: add x8, x8, #0x8b9
adrp x8, L_n51_provision_string_fffffff0072538b9@PAGE
add x8, x8, L_n51_provision_string_fffffff0072538b9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804aa38
_n51_wifi_core_code_fffffff00804aa38:
// 0xfffffff00804aa38: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804aa3c
_n51_wifi_core_code_fffffff00804aa3c:
// 0xfffffff00804aa3c: mov w8, #0x5fd
mov w8, #0x5fd
.globl _n51_wifi_core_code_fffffff00804aa40
_n51_wifi_core_code_fffffff00804aa40:
// 0xfffffff00804aa40: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804aa44
_n51_wifi_core_code_fffffff00804aa44:
// 0xfffffff00804aa44: adrp x2, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff00804aa48
_n51_wifi_core_code_fffffff00804aa48:
// 0xfffffff00804aa48: add x2, x2, #0x8f6
adrp x2, L_n51_provision_string_fffffff0072538f6@PAGE
add x2, x2, L_n51_provision_string_fffffff0072538f6@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804aa4c
_n51_wifi_core_code_fffffff00804aa4c:
// 0xfffffff00804aa4c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804aa50
_n51_wifi_core_code_fffffff00804aa50:
// 0xfffffff00804aa50: b #0xfffffff00804aa5c
b _n51_wifi_core_code_fffffff00804aa5c
.globl _n51_wifi_core_code_fffffff00804aa54
_n51_wifi_core_code_fffffff00804aa54:
// 0xfffffff00804aa54: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff00804aa58
_n51_wifi_core_code_fffffff00804aa58:
// 0xfffffff00804aa58: b.ge #0xfffffff00804a950
b.ge _n51_wifi_core_code_fffffff00804a950
.globl _n51_wifi_core_code_fffffff00804aa5c
_n51_wifi_core_code_fffffff00804aa5c:
// 0xfffffff00804aa5c: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff00804aa60
_n51_wifi_core_code_fffffff00804aa60:
// 0xfffffff00804aa60: ldr x8, [x8, #0x80]
ldr x8, [x8, #136]
.globl _n51_wifi_core_code_fffffff00804aa64
_n51_wifi_core_code_fffffff00804aa64:
// 0xfffffff00804aa64: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00804aa68
_n51_wifi_core_code_fffffff00804aa68:
// 0xfffffff00804aa68: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804aa6c
_n51_wifi_core_code_fffffff00804aa6c:
// 0xfffffff00804aa6c: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff00804aa70
_n51_wifi_core_code_fffffff00804aa70:
// 0xfffffff00804aa70: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00804aa74
_n51_wifi_core_code_fffffff00804aa74:
// 0xfffffff00804aa74: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff00804aa78
_n51_wifi_core_code_fffffff00804aa78:
// 0xfffffff00804aa78: cbnz x0, #0xfffffff00804a978
cbnz x0, _n51_wifi_core_code_fffffff00804a978
.globl _n51_wifi_core_code_fffffff00804aa7c
_n51_wifi_core_code_fffffff00804aa7c:
// 0xfffffff00804aa7c: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff00804aa80
_n51_wifi_core_code_fffffff00804aa80:
// 0xfffffff00804aa80: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804aa84
_n51_wifi_core_code_fffffff00804aa84:
// 0xfffffff00804aa84: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00804aa88
_n51_wifi_core_code_fffffff00804aa88:
// 0xfffffff00804aa88: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804aa8c
_n51_wifi_core_code_fffffff00804aa8c:
// 0xfffffff00804aa8c: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff00804aa90
_n51_wifi_core_code_fffffff00804aa90:
// 0xfffffff00804aa90: ldr x8, [sp, #0x58]
ldr x8, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff00804aa94
_n51_wifi_core_code_fffffff00804aa94:
// 0xfffffff00804aa94: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff00804aa98
_n51_wifi_core_code_fffffff00804aa98:
// 0xfffffff00804aa98: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804aa9c
_n51_wifi_core_code_fffffff00804aa9c:
// 0xfffffff00804aa9c: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff00804aaa0
_n51_wifi_core_code_fffffff00804aaa0:
// 0xfffffff00804aaa0: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff00804aaa4
_n51_wifi_core_code_fffffff00804aaa4:
// 0xfffffff00804aaa4: b.ne #0xfffffff00804aacc
b.ne _n51_wifi_core_code_fffffff00804aacc
.globl _n51_wifi_core_code_fffffff00804aaa8
_n51_wifi_core_code_fffffff00804aaa8:
// 0xfffffff00804aaa8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804aaac
_n51_wifi_core_code_fffffff00804aaac:
// 0xfffffff00804aaac: ldp x29, x30, [sp, #0xb0]
ldp x29, x30, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00804aab0
_n51_wifi_core_code_fffffff00804aab0:
// 0xfffffff00804aab0: ldp x20, x19, [sp, #0xa0]
ldp x20, x19, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804aab4
_n51_wifi_core_code_fffffff00804aab4:
// 0xfffffff00804aab4: ldp x22, x21, [sp, #0x90]
ldp x22, x21, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00804aab8
_n51_wifi_core_code_fffffff00804aab8:
// 0xfffffff00804aab8: ldp x24, x23, [sp, #0x80]
ldp x24, x23, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804aabc
_n51_wifi_core_code_fffffff00804aabc:
// 0xfffffff00804aabc: ldp x26, x25, [sp, #0x70]
ldp x26, x25, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804aac0
_n51_wifi_core_code_fffffff00804aac0:
// 0xfffffff00804aac0: ldp x28, x27, [sp, #0x60]
ldp x28, x27, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804aac4
_n51_wifi_core_code_fffffff00804aac4:
// 0xfffffff00804aac4: add sp, sp, #0xc0
add sp, sp, #0xc0
.globl _n51_wifi_core_code_fffffff00804aac8
_n51_wifi_core_code_fffffff00804aac8:
// 0xfffffff00804aac8: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804aacc
_n51_wifi_core_code_fffffff00804aacc:
// 0xfffffff00804aacc: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff00804aad0
_n51_wifi_core_code_fffffff00804aad0:
// 0xfffffff00804aad0: sub sp, sp, #0xc0
sub sp, sp, #0xc0
.globl _n51_wifi_core_code_fffffff00804aad4
_n51_wifi_core_code_fffffff00804aad4:
// 0xfffffff00804aad4: stp x22, x21, [sp, #0x90]
stp x22, x21, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00804aad8
_n51_wifi_core_code_fffffff00804aad8:
// 0xfffffff00804aad8: stp x20, x19, [sp, #0xa0]
stp x20, x19, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804aadc
_n51_wifi_core_code_fffffff00804aadc:
// 0xfffffff00804aadc: stp x29, x30, [sp, #0xb0]
stp x29, x30, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00804aae0
_n51_wifi_core_code_fffffff00804aae0:
// 0xfffffff00804aae0: add x29, sp, #0xb0
add x29, sp, #0xb0
.globl _n51_wifi_core_code_fffffff00804aae4
_n51_wifi_core_code_fffffff00804aae4:
// 0xfffffff00804aae4: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff00804aae8
_n51_wifi_core_code_fffffff00804aae8:
// 0xfffffff00804aae8: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff00804aaec
_n51_wifi_core_code_fffffff00804aaec:
// 0xfffffff00804aaec: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00804aaf0
_n51_wifi_core_code_fffffff00804aaf0:
// 0xfffffff00804aaf0: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff00804aaf4
_n51_wifi_core_code_fffffff00804aaf4:
// 0xfffffff00804aaf4: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804aaf8
_n51_wifi_core_code_fffffff00804aaf8:
// 0xfffffff00804aaf8: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff00804aafc
_n51_wifi_core_code_fffffff00804aafc:
// 0xfffffff00804aafc: stur x8, [x29, #-0x28]
stur x8, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff00804ab00
_n51_wifi_core_code_fffffff00804ab00:
// 0xfffffff00804ab00: add x0, sp, #8
add x0, sp, #8
.globl _n51_wifi_core_code_fffffff00804ab04
_n51_wifi_core_code_fffffff00804ab04:
// 0xfffffff00804ab04: bl #0xfffffff007c201b4
bl _SHA1Init
.globl _n51_wifi_core_code_fffffff00804ab08
_n51_wifi_core_code_fffffff00804ab08:
// 0xfffffff00804ab08: add x0, sp, #8
add x0, sp, #8
.globl _n51_wifi_core_code_fffffff00804ab0c
_n51_wifi_core_code_fffffff00804ab0c:
// 0xfffffff00804ab0c: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804ab10
_n51_wifi_core_code_fffffff00804ab10:
// 0xfffffff00804ab10: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff00804ab14
_n51_wifi_core_code_fffffff00804ab14:
// 0xfffffff00804ab14: bl #0xfffffff007c20290
bl _SHA1Update
.globl _n51_wifi_core_code_fffffff00804ab18
_n51_wifi_core_code_fffffff00804ab18:
// 0xfffffff00804ab18: sub x0, x29, #0x3c
sub x0, x29, #0x3c
.globl _n51_wifi_core_code_fffffff00804ab1c
_n51_wifi_core_code_fffffff00804ab1c:
// 0xfffffff00804ab1c: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_core_code_fffffff00804ab20
_n51_wifi_core_code_fffffff00804ab20:
// 0xfffffff00804ab20: bl #0xfffffff007c203e0
bl _SHA1Final
.globl _n51_wifi_core_code_fffffff00804ab24
_n51_wifi_core_code_fffffff00804ab24:
// 0xfffffff00804ab24: ldurh w8, [x29, #-0x38]
ldurh w8, [x29, #-0x38]
.globl _n51_wifi_core_code_fffffff00804ab28
_n51_wifi_core_code_fffffff00804ab28:
// 0xfffffff00804ab28: ldur w9, [x29, #-0x3c]
ldur w9, [x29, #-0x3c]
.globl _n51_wifi_core_code_fffffff00804ab2c
_n51_wifi_core_code_fffffff00804ab2c:
// 0xfffffff00804ab2c: str w9, [x21]
str w9, [x21]
.globl _n51_wifi_core_code_fffffff00804ab30
_n51_wifi_core_code_fffffff00804ab30:
// 0xfffffff00804ab30: strh w8, [x21, #4]
strh w8, [x21, #4]
.globl _n51_wifi_core_code_fffffff00804ab34
_n51_wifi_core_code_fffffff00804ab34:
// 0xfffffff00804ab34: mov w8, #0xd1ba
mov w8, #0xd1ba
.globl _n51_wifi_core_code_fffffff00804ab38
_n51_wifi_core_code_fffffff00804ab38:
// 0xfffffff00804ab38: strh w8, [x21]
strh w8, [x21]
.globl _n51_wifi_core_code_fffffff00804ab3c
_n51_wifi_core_code_fffffff00804ab3c:
// 0xfffffff00804ab3c: ldur x8, [x29, #-0x28]
ldur x8, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff00804ab40
_n51_wifi_core_code_fffffff00804ab40:
// 0xfffffff00804ab40: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff00804ab44
_n51_wifi_core_code_fffffff00804ab44:
// 0xfffffff00804ab44: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804ab48
_n51_wifi_core_code_fffffff00804ab48:
// 0xfffffff00804ab48: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff00804ab4c
_n51_wifi_core_code_fffffff00804ab4c:
// 0xfffffff00804ab4c: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff00804ab50
_n51_wifi_core_code_fffffff00804ab50:
// 0xfffffff00804ab50: b.ne #0xfffffff00804ab68
b.ne _n51_wifi_core_code_fffffff00804ab68
.globl _n51_wifi_core_code_fffffff00804ab54
_n51_wifi_core_code_fffffff00804ab54:
// 0xfffffff00804ab54: ldp x29, x30, [sp, #0xb0]
ldp x29, x30, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00804ab58
_n51_wifi_core_code_fffffff00804ab58:
// 0xfffffff00804ab58: ldp x20, x19, [sp, #0xa0]
ldp x20, x19, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804ab5c
_n51_wifi_core_code_fffffff00804ab5c:
// 0xfffffff00804ab5c: ldp x22, x21, [sp, #0x90]
ldp x22, x21, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00804ab60
_n51_wifi_core_code_fffffff00804ab60:
// 0xfffffff00804ab60: add sp, sp, #0xc0
add sp, sp, #0xc0
.globl _n51_wifi_core_code_fffffff00804ab64
_n51_wifi_core_code_fffffff00804ab64:
// 0xfffffff00804ab64: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804ab68
_n51_wifi_core_code_fffffff00804ab68:
// 0xfffffff00804ab68: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff00804ab6c
_n51_wifi_core_code_fffffff00804ab6c:
// 0xfffffff00804ab6c: ldrh w8, [x1]
ldrh w8, [x1]
.globl _n51_wifi_core_code_fffffff00804ab70
_n51_wifi_core_code_fffffff00804ab70:
// 0xfffffff00804ab70: strh w8, [x0, #2]
strh w8, [x0, #2]
.globl _n51_wifi_core_code_fffffff00804ab74
_n51_wifi_core_code_fffffff00804ab74:
// 0xfffffff00804ab74: ldrh w8, [x1, #2]
ldrh w8, [x1, #2]
.globl _n51_wifi_core_code_fffffff00804ab78
_n51_wifi_core_code_fffffff00804ab78:
// 0xfffffff00804ab78: strh w8, [x0, #4]
strh w8, [x0, #4]
.globl _n51_wifi_core_code_fffffff00804ab7c
_n51_wifi_core_code_fffffff00804ab7c:
// 0xfffffff00804ab7c: ldrh w8, [x1, #4]
ldrh w8, [x1, #4]
.globl _n51_wifi_core_code_fffffff00804ab80
_n51_wifi_core_code_fffffff00804ab80:
// 0xfffffff00804ab80: strh w8, [x0]
strh w8, [x0]
.globl _n51_wifi_core_code_fffffff00804ab84
_n51_wifi_core_code_fffffff00804ab84:
// 0xfffffff00804ab84: ldrh w8, [x1, #6]
ldrh w8, [x1, #6]
.globl _n51_wifi_core_code_fffffff00804ab88
_n51_wifi_core_code_fffffff00804ab88:
// 0xfffffff00804ab88: strh w8, [x0, #8]
strh w8, [x0, #8]
.globl _n51_wifi_core_code_fffffff00804ab8c
_n51_wifi_core_code_fffffff00804ab8c:
// 0xfffffff00804ab8c: ldrh w8, [x1, #8]
ldrh w8, [x1, #8]
.globl _n51_wifi_core_code_fffffff00804ab90
_n51_wifi_core_code_fffffff00804ab90:
// 0xfffffff00804ab90: strh w8, [x0, #0xa]
strh w8, [x0, #0xa]
.globl _n51_wifi_core_code_fffffff00804ab94
_n51_wifi_core_code_fffffff00804ab94:
// 0xfffffff00804ab94: ldrh w8, [x1, #0xa]
ldrh w8, [x1, #0xa]
.globl _n51_wifi_core_code_fffffff00804ab98
_n51_wifi_core_code_fffffff00804ab98:
// 0xfffffff00804ab98: strh w8, [x0, #6]
strh w8, [x0, #6]
.globl _n51_wifi_core_code_fffffff00804ab9c
_n51_wifi_core_code_fffffff00804ab9c:
// 0xfffffff00804ab9c: ldrh w8, [x1, #0xc]
ldrh w8, [x1, #0xc]
.globl _n51_wifi_core_code_fffffff00804aba0
_n51_wifi_core_code_fffffff00804aba0:
// 0xfffffff00804aba0: strh w8, [x0, #0xe]
strh w8, [x0, #0xe]
.globl _n51_wifi_core_code_fffffff00804aba4
_n51_wifi_core_code_fffffff00804aba4:
// 0xfffffff00804aba4: ldrh w8, [x1, #0xe]
ldrh w8, [x1, #0xe]
.globl _n51_wifi_core_code_fffffff00804aba8
_n51_wifi_core_code_fffffff00804aba8:
// 0xfffffff00804aba8: strh w8, [x0, #0x10]
strh w8, [x0, #0x10]
.globl _n51_wifi_core_code_fffffff00804abac
_n51_wifi_core_code_fffffff00804abac:
// 0xfffffff00804abac: ldrh w8, [x1, #0x10]
ldrh w8, [x1, #0x10]
.globl _n51_wifi_core_code_fffffff00804abb0
_n51_wifi_core_code_fffffff00804abb0:
// 0xfffffff00804abb0: strh w8, [x0, #0xc]
strh w8, [x0, #0xc]
.globl _n51_wifi_core_code_fffffff00804abb4
_n51_wifi_core_code_fffffff00804abb4:
// 0xfffffff00804abb4: ldrh w8, [x1, #0x12]
ldrh w8, [x1, #0x12]
.globl _n51_wifi_core_code_fffffff00804abb8
_n51_wifi_core_code_fffffff00804abb8:
// 0xfffffff00804abb8: strh w8, [x0, #0x14]
strh w8, [x0, #0x14]
.globl _n51_wifi_core_code_fffffff00804abbc
_n51_wifi_core_code_fffffff00804abbc:
// 0xfffffff00804abbc: ldrh w8, [x1, #0x14]
ldrh w8, [x1, #0x14]
.globl _n51_wifi_core_code_fffffff00804abc0
_n51_wifi_core_code_fffffff00804abc0:
// 0xfffffff00804abc0: strh w8, [x0, #0x16]
strh w8, [x0, #0x16]
.globl _n51_wifi_core_code_fffffff00804abc4
_n51_wifi_core_code_fffffff00804abc4:
// 0xfffffff00804abc4: ldrh w8, [x1, #0x16]
ldrh w8, [x1, #0x16]
.globl _n51_wifi_core_code_fffffff00804abc8
_n51_wifi_core_code_fffffff00804abc8:
// 0xfffffff00804abc8: strh w8, [x0, #0x12]
strh w8, [x0, #0x12]
.globl _n51_wifi_core_code_fffffff00804abcc
_n51_wifi_core_code_fffffff00804abcc:
// 0xfffffff00804abcc: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804abd0
_n51_wifi_core_code_fffffff00804abd0:
// 0xfffffff00804abd0: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff00804abd4
_n51_wifi_core_code_fffffff00804abd4:
// 0xfffffff00804abd4: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804abd8
_n51_wifi_core_code_fffffff00804abd8:
// 0xfffffff00804abd8: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804abdc
_n51_wifi_core_code_fffffff00804abdc:
// 0xfffffff00804abdc: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804abe0
_n51_wifi_core_code_fffffff00804abe0:
// 0xfffffff00804abe0: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804abe4
_n51_wifi_core_code_fffffff00804abe4:
// 0xfffffff00804abe4: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff00804abe8
_n51_wifi_core_code_fffffff00804abe8:
// 0xfffffff00804abe8: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00804abec
_n51_wifi_core_code_fffffff00804abec:
// 0xfffffff00804abec: ldr x0, [x0, #0x28]
ldr x0, [x0, #0x28]
.globl _n51_wifi_core_code_fffffff00804abf0
_n51_wifi_core_code_fffffff00804abf0:
// 0xfffffff00804abf0: adrp x8, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff00804abf4
_n51_wifi_core_code_fffffff00804abf4:
// 0xfffffff00804abf4: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804abf8
_n51_wifi_core_code_fffffff00804abf8:
// 0xfffffff00804abf8: ldr x2, [x8, #0x190]
adrp x8, _gIOServicePlane@GOTPAGE
ldr x8, [x8, _gIOServicePlane@GOTPAGEOFF]
ldr x2, [x8]
.globl _n51_wifi_core_code_fffffff00804abfc
_n51_wifi_core_code_fffffff00804abfc:
// 0xfffffff00804abfc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804ac00
_n51_wifi_core_code_fffffff00804ac00:
// 0xfffffff00804ac00: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff00804ac04
_n51_wifi_core_code_fffffff00804ac04:
// 0xfffffff00804ac04: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ac08
_n51_wifi_core_code_fffffff00804ac08:
// 0xfffffff00804ac08: add x1, x1, #0x519
adrp x1, L_n51_provision_string_fffffff007254519@PAGE
add x1, x1, L_n51_provision_string_fffffff007254519@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ac0c
_n51_wifi_core_code_fffffff00804ac0c:
// 0xfffffff00804ac0c: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff00804ac10
_n51_wifi_core_code_fffffff00804ac10:
// 0xfffffff00804ac10: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804ac14
_n51_wifi_core_code_fffffff00804ac14:
// 0xfffffff00804ac14: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00804ac18
_n51_wifi_core_code_fffffff00804ac18:
// 0xfffffff00804ac18: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804ac1c
_n51_wifi_core_code_fffffff00804ac1c:
// 0xfffffff00804ac1c: ldr x1, [x8, #0x928]
adrp x1, __ZN6OSData10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN6OSData10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804ac20
_n51_wifi_core_code_fffffff00804ac20:
// 0xfffffff00804ac20: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00804ac24
_n51_wifi_core_code_fffffff00804ac24:
// 0xfffffff00804ac24: cbz x0, #0xfffffff00804accc
cbz x0, _n51_wifi_core_code_fffffff00804accc
.globl _n51_wifi_core_code_fffffff00804ac28
_n51_wifi_core_code_fffffff00804ac28:
// 0xfffffff00804ac28: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00804ac2c
_n51_wifi_core_code_fffffff00804ac2c:
// 0xfffffff00804ac2c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804ac30
_n51_wifi_core_code_fffffff00804ac30:
// 0xfffffff00804ac30: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00804ac34
_n51_wifi_core_code_fffffff00804ac34:
// 0xfffffff00804ac34: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804ac38
_n51_wifi_core_code_fffffff00804ac38:
// 0xfffffff00804ac38: cmp w0, #8
cmp w0, #8
.globl _n51_wifi_core_code_fffffff00804ac3c
_n51_wifi_core_code_fffffff00804ac3c:
// 0xfffffff00804ac3c: b.ne #0xfffffff00804ad0c
b.ne _n51_wifi_core_code_fffffff00804ad0c
.globl _n51_wifi_core_code_fffffff00804ac40
_n51_wifi_core_code_fffffff00804ac40:
// 0xfffffff00804ac40: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804ac44
_n51_wifi_core_code_fffffff00804ac44:
// 0xfffffff00804ac44: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff00804ac48
_n51_wifi_core_code_fffffff00804ac48:
// 0xfffffff00804ac48: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff00804ac4c
_n51_wifi_core_code_fffffff00804ac4c:
// 0xfffffff00804ac4c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00804ac50
_n51_wifi_core_code_fffffff00804ac50:
// 0xfffffff00804ac50: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804ac54
_n51_wifi_core_code_fffffff00804ac54:
// 0xfffffff00804ac54: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804ac58
_n51_wifi_core_code_fffffff00804ac58:
// 0xfffffff00804ac58: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00804ac5c
_n51_wifi_core_code_fffffff00804ac5c:
// 0xfffffff00804ac5c: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804ac60
_n51_wifi_core_code_fffffff00804ac60:
// 0xfffffff00804ac60: add x1, x1, #0xc21
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #786
.globl _n51_wifi_core_code_fffffff00804ac64
_n51_wifi_core_code_fffffff00804ac64:
// 0xfffffff00804ac64: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff00804ac68
_n51_wifi_core_code_fffffff00804ac68:
// 0xfffffff00804ac68: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804ac6c
_n51_wifi_core_code_fffffff00804ac6c:
// 0xfffffff00804ac6c: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00804ac70
_n51_wifi_core_code_fffffff00804ac70:
// 0xfffffff00804ac70: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804ac74
_n51_wifi_core_code_fffffff00804ac74:
// 0xfffffff00804ac74: cbz w8, #0xfffffff00804ad54
cbz w8, _n51_wifi_core_code_fffffff00804ad54
.globl _n51_wifi_core_code_fffffff00804ac78
_n51_wifi_core_code_fffffff00804ac78:
// 0xfffffff00804ac78: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff00804ac7c
_n51_wifi_core_code_fffffff00804ac7c:
// 0xfffffff00804ac7c: adrp x3, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ac80
_n51_wifi_core_code_fffffff00804ac80:
// 0xfffffff00804ac80: add x3, x3, #0x519
adrp x3, L_n51_provision_string_fffffff007254519@PAGE
add x3, x3, L_n51_provision_string_fffffff007254519@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ac84
_n51_wifi_core_code_fffffff00804ac84:
// 0xfffffff00804ac84: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00804ac88
_n51_wifi_core_code_fffffff00804ac88:
// 0xfffffff00804ac88: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804ac8c
_n51_wifi_core_code_fffffff00804ac8c:
// 0xfffffff00804ac8c: mov w5, #8
mov w5, #8
.globl _n51_wifi_core_code_fffffff00804ac90
_n51_wifi_core_code_fffffff00804ac90:
// 0xfffffff00804ac90: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff00804ac94
_n51_wifi_core_code_fffffff00804ac94:
// 0xfffffff00804ac94: mov x4, x21
mov x4, x21
.globl _n51_wifi_core_code_fffffff00804ac98
_n51_wifi_core_code_fffffff00804ac98:
// 0xfffffff00804ac98: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff00804ac9c
_n51_wifi_core_code_fffffff00804ac9c:
// 0xfffffff00804ac9c: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff00804aca0
_n51_wifi_core_code_fffffff00804aca0:
// 0xfffffff00804aca0: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff00804aca4
_n51_wifi_core_code_fffffff00804aca4:
// 0xfffffff00804aca4: add x9, x19, #0x12c
add x9, x19, #0x12c
.globl _n51_wifi_core_code_fffffff00804aca8
_n51_wifi_core_code_fffffff00804aca8:
// 0xfffffff00804aca8: ldrb w10, [x21, x8]
ldrb w10, [x21, x8]
.globl _n51_wifi_core_code_fffffff00804acac
_n51_wifi_core_code_fffffff00804acac:
// 0xfffffff00804acac: strb w10, [x9, x8]
strb w10, [x9, x8]
.globl _n51_wifi_core_code_fffffff00804acb0
_n51_wifi_core_code_fffffff00804acb0:
// 0xfffffff00804acb0: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff00804acb4
_n51_wifi_core_code_fffffff00804acb4:
// 0xfffffff00804acb4: cmp x8, #8
cmp x8, #8
.globl _n51_wifi_core_code_fffffff00804acb8
_n51_wifi_core_code_fffffff00804acb8:
// 0xfffffff00804acb8: b.ne #0xfffffff00804aca8
b.ne _n51_wifi_core_code_fffffff00804aca8
.globl _n51_wifi_core_code_fffffff00804acbc
_n51_wifi_core_code_fffffff00804acbc:
// 0xfffffff00804acbc: ldr w8, [x19]
ldr w8, [x19]
.globl _n51_wifi_core_code_fffffff00804acc0
_n51_wifi_core_code_fffffff00804acc0:
// 0xfffffff00804acc0: orr w8, w8, #0x10000
orr w8, w8, #0x10000
.globl _n51_wifi_core_code_fffffff00804acc4
_n51_wifi_core_code_fffffff00804acc4:
// 0xfffffff00804acc4: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff00804acc8
_n51_wifi_core_code_fffffff00804acc8:
// 0xfffffff00804acc8: b #0xfffffff00804ad64
b _n51_wifi_core_code_fffffff00804ad64
.globl _n51_wifi_core_code_fffffff00804accc
_n51_wifi_core_code_fffffff00804accc:
// 0xfffffff00804accc: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804acd0
_n51_wifi_core_code_fffffff00804acd0:
// 0xfffffff00804acd0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804acd4
_n51_wifi_core_code_fffffff00804acd4:
// 0xfffffff00804acd4: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804acd8
_n51_wifi_core_code_fffffff00804acd8:
// 0xfffffff00804acd8: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804acdc
_n51_wifi_core_code_fffffff00804acdc:
// 0xfffffff00804acdc: b.lt #0xfffffff00804ad64
b.lt _n51_wifi_core_code_fffffff00804ad64
.globl _n51_wifi_core_code_fffffff00804ace0
_n51_wifi_core_code_fffffff00804ace0:
// 0xfffffff00804ace0: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804ace4
_n51_wifi_core_code_fffffff00804ace4:
// 0xfffffff00804ace4: tbz w8, #7, #0xfffffff00804ad64
tbz w8, #7, _n51_wifi_core_code_fffffff00804ad64
.globl _n51_wifi_core_code_fffffff00804ace8
_n51_wifi_core_code_fffffff00804ace8:
// 0xfffffff00804ace8: mov w8, #0x523
mov w8, #0x523
.globl _n51_wifi_core_code_fffffff00804acec
_n51_wifi_core_code_fffffff00804acec:
// 0xfffffff00804acec: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804acf0
_n51_wifi_core_code_fffffff00804acf0:
// 0xfffffff00804acf0: add x9, x9, #0x56c
adrp x9, L_n51_provision_string_fffffff00725456c@PAGE
add x9, x9, L_n51_provision_string_fffffff00725456c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804acf4
_n51_wifi_core_code_fffffff00804acf4:
// 0xfffffff00804acf4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804acf8
_n51_wifi_core_code_fffffff00804acf8:
// 0xfffffff00804acf8: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804acfc
_n51_wifi_core_code_fffffff00804acfc:
// 0xfffffff00804acfc: add x2, x2, #0x5c5
adrp x2, L_n51_provision_string_fffffff0072545c5@PAGE
add x2, x2, L_n51_provision_string_fffffff0072545c5@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ad00
_n51_wifi_core_code_fffffff00804ad00:
// 0xfffffff00804ad00: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804ad04
_n51_wifi_core_code_fffffff00804ad04:
// 0xfffffff00804ad04: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804ad08
_n51_wifi_core_code_fffffff00804ad08:
// 0xfffffff00804ad08: b #0xfffffff00804ad64
b _n51_wifi_core_code_fffffff00804ad64
.globl _n51_wifi_core_code_fffffff00804ad0c
_n51_wifi_core_code_fffffff00804ad0c:
// 0xfffffff00804ad0c: ldr x19, [x20, #0x18]
ldr x19, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804ad10
_n51_wifi_core_code_fffffff00804ad10:
// 0xfffffff00804ad10: ldr x8, [x19, #0x138]
ldr x8, [x19, #0x138]
.globl _n51_wifi_core_code_fffffff00804ad14
_n51_wifi_core_code_fffffff00804ad14:
// 0xfffffff00804ad14: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804ad18
_n51_wifi_core_code_fffffff00804ad18:
// 0xfffffff00804ad18: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804ad1c
_n51_wifi_core_code_fffffff00804ad1c:
// 0xfffffff00804ad1c: b.lt #0xfffffff00804ad64
b.lt _n51_wifi_core_code_fffffff00804ad64
.globl _n51_wifi_core_code_fffffff00804ad20
_n51_wifi_core_code_fffffff00804ad20:
// 0xfffffff00804ad20: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804ad24
_n51_wifi_core_code_fffffff00804ad24:
// 0xfffffff00804ad24: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00804ad28
_n51_wifi_core_code_fffffff00804ad28:
// 0xfffffff00804ad28: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804ad2c
_n51_wifi_core_code_fffffff00804ad2c:
// 0xfffffff00804ad2c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804ad30
_n51_wifi_core_code_fffffff00804ad30:
// 0xfffffff00804ad30: mov w8, #0x520
mov w8, #0x520
.globl _n51_wifi_core_code_fffffff00804ad34
_n51_wifi_core_code_fffffff00804ad34:
// 0xfffffff00804ad34: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ad38
_n51_wifi_core_code_fffffff00804ad38:
// 0xfffffff00804ad38: add x9, x9, #0x56c
adrp x9, L_n51_provision_string_fffffff00725456c@PAGE
add x9, x9, L_n51_provision_string_fffffff00725456c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ad3c
_n51_wifi_core_code_fffffff00804ad3c:
// 0xfffffff00804ad3c: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804ad40
_n51_wifi_core_code_fffffff00804ad40:
// 0xfffffff00804ad40: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804ad44
_n51_wifi_core_code_fffffff00804ad44:
// 0xfffffff00804ad44: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ad48
_n51_wifi_core_code_fffffff00804ad48:
// 0xfffffff00804ad48: add x1, x1, #0x580
adrp x1, L_n51_provision_string_fffffff007254580@PAGE
add x1, x1, L_n51_provision_string_fffffff007254580@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ad4c
_n51_wifi_core_code_fffffff00804ad4c:
// 0xfffffff00804ad4c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804ad50
_n51_wifi_core_code_fffffff00804ad50:
// 0xfffffff00804ad50: b #0xfffffff00804ad90
b _n51_wifi_core_code_fffffff00804ad90
.globl _n51_wifi_core_code_fffffff00804ad54
_n51_wifi_core_code_fffffff00804ad54:
// 0xfffffff00804ad54: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804ad58
_n51_wifi_core_code_fffffff00804ad58:
// 0xfffffff00804ad58: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804ad5c
_n51_wifi_core_code_fffffff00804ad5c:
// 0xfffffff00804ad5c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804ad60
_n51_wifi_core_code_fffffff00804ad60:
// 0xfffffff00804ad60: b.ge #0xfffffff00804ad78
b.ge _n51_wifi_core_code_fffffff00804ad78
.globl _n51_wifi_core_code_fffffff00804ad64
_n51_wifi_core_code_fffffff00804ad64:
// 0xfffffff00804ad64: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804ad68
_n51_wifi_core_code_fffffff00804ad68:
// 0xfffffff00804ad68: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804ad6c
_n51_wifi_core_code_fffffff00804ad6c:
// 0xfffffff00804ad6c: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804ad70
_n51_wifi_core_code_fffffff00804ad70:
// 0xfffffff00804ad70: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff00804ad74
_n51_wifi_core_code_fffffff00804ad74:
// 0xfffffff00804ad74: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804ad78
_n51_wifi_core_code_fffffff00804ad78:
// 0xfffffff00804ad78: mov w8, #0x51d
mov w8, #0x51d
.globl _n51_wifi_core_code_fffffff00804ad7c
_n51_wifi_core_code_fffffff00804ad7c:
// 0xfffffff00804ad7c: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ad80
_n51_wifi_core_code_fffffff00804ad80:
// 0xfffffff00804ad80: add x9, x9, #0x56c
adrp x9, L_n51_provision_string_fffffff00725456c@PAGE
add x9, x9, L_n51_provision_string_fffffff00725456c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ad84
_n51_wifi_core_code_fffffff00804ad84:
// 0xfffffff00804ad84: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804ad88
_n51_wifi_core_code_fffffff00804ad88:
// 0xfffffff00804ad88: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ad8c
_n51_wifi_core_code_fffffff00804ad8c:
// 0xfffffff00804ad8c: add x1, x1, #0x533
adrp x1, L_n51_provision_string_fffffff007254533@PAGE
add x1, x1, L_n51_provision_string_fffffff007254533@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ad90
_n51_wifi_core_code_fffffff00804ad90:
// 0xfffffff00804ad90: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804ad94
_n51_wifi_core_code_fffffff00804ad94:
// 0xfffffff00804ad94: b #0xfffffff00804ad64
b _n51_wifi_core_code_fffffff00804ad64
.globl _n51_wifi_core_code_fffffff00804ad98
_n51_wifi_core_code_fffffff00804ad98:
// 0xfffffff00804ad98: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff00804ad9c
_n51_wifi_core_code_fffffff00804ad9c:
// 0xfffffff00804ad9c: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804ada0
_n51_wifi_core_code_fffffff00804ada0:
// 0xfffffff00804ada0: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804ada4
_n51_wifi_core_code_fffffff00804ada4:
// 0xfffffff00804ada4: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804ada8
_n51_wifi_core_code_fffffff00804ada8:
// 0xfffffff00804ada8: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff00804adac
_n51_wifi_core_code_fffffff00804adac:
// 0xfffffff00804adac: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00804adb0
_n51_wifi_core_code_fffffff00804adb0:
// 0xfffffff00804adb0: cbz x2, #0xfffffff00804ae0c
cbz x2, _n51_wifi_core_code_fffffff00804ae0c
.globl _n51_wifi_core_code_fffffff00804adb4
_n51_wifi_core_code_fffffff00804adb4:
// 0xfffffff00804adb4: ldrb w22, [x1]
ldrb w22, [x1]
.globl _n51_wifi_core_code_fffffff00804adb8
_n51_wifi_core_code_fffffff00804adb8:
// 0xfffffff00804adb8: cmp w22, #4
cmp w22, #4
.globl _n51_wifi_core_code_fffffff00804adbc
_n51_wifi_core_code_fffffff00804adbc:
// 0xfffffff00804adbc: b.ne #0xfffffff00804ae40
b.ne _n51_wifi_core_code_fffffff00804ae40
.globl _n51_wifi_core_code_fffffff00804adc0
_n51_wifi_core_code_fffffff00804adc0:
// 0xfffffff00804adc0: sub x8, x2, #7
sub x8, x2, #7
.globl _n51_wifi_core_code_fffffff00804adc4
_n51_wifi_core_code_fffffff00804adc4:
// 0xfffffff00804adc4: cmp x8, #2
cmp x8, #2
.globl _n51_wifi_core_code_fffffff00804adc8
_n51_wifi_core_code_fffffff00804adc8:
// 0xfffffff00804adc8: b.lo #0xfffffff00804ae84
b.lo _n51_wifi_core_code_fffffff00804ae84
.globl _n51_wifi_core_code_fffffff00804adcc
_n51_wifi_core_code_fffffff00804adcc:
// 0xfffffff00804adcc: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804add0
_n51_wifi_core_code_fffffff00804add0:
// 0xfffffff00804add0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804add4
_n51_wifi_core_code_fffffff00804add4:
// 0xfffffff00804add4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804add8
_n51_wifi_core_code_fffffff00804add8:
// 0xfffffff00804add8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804addc
_n51_wifi_core_code_fffffff00804addc:
// 0xfffffff00804addc: b.lt #0xfffffff00804af04
b.lt _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804ade0
_n51_wifi_core_code_fffffff00804ade0:
// 0xfffffff00804ade0: mov w8, #7
mov w8, #7
.globl _n51_wifi_core_code_fffffff00804ade4
_n51_wifi_core_code_fffffff00804ade4:
// 0xfffffff00804ade4: stp x2, x8, [sp, #0x18]
stp x2, x8, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804ade8
_n51_wifi_core_code_fffffff00804ade8:
// 0xfffffff00804ade8: mov w8, #0x193
mov w8, #0x193
.globl _n51_wifi_core_code_fffffff00804adec
_n51_wifi_core_code_fffffff00804adec:
// 0xfffffff00804adec: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804adf0
_n51_wifi_core_code_fffffff00804adf0:
// 0xfffffff00804adf0: add x9, x9, #0xe02
adrp x9, L_n51_provision_string_fffffff007254e02@PAGE
add x9, x9, L_n51_provision_string_fffffff007254e02@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804adf4
_n51_wifi_core_code_fffffff00804adf4:
// 0xfffffff00804adf4: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804adf8
_n51_wifi_core_code_fffffff00804adf8:
// 0xfffffff00804adf8: stp x8, x22, [sp, #8]
stp x8, x22, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804adfc
_n51_wifi_core_code_fffffff00804adfc:
// 0xfffffff00804adfc: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ae00
_n51_wifi_core_code_fffffff00804ae00:
// 0xfffffff00804ae00: add x1, x1, #0xe19
adrp x1, L_n51_provision_string_fffffff007254e19@PAGE
add x1, x1, L_n51_provision_string_fffffff007254e19@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ae04
_n51_wifi_core_code_fffffff00804ae04:
// 0xfffffff00804ae04: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804ae08
_n51_wifi_core_code_fffffff00804ae08:
// 0xfffffff00804ae08: b #0xfffffff00804af04
b _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804ae0c
_n51_wifi_core_code_fffffff00804ae0c:
// 0xfffffff00804ae0c: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804ae10
_n51_wifi_core_code_fffffff00804ae10:
// 0xfffffff00804ae10: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804ae14
_n51_wifi_core_code_fffffff00804ae14:
// 0xfffffff00804ae14: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804ae18
_n51_wifi_core_code_fffffff00804ae18:
// 0xfffffff00804ae18: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff00804ae1c
_n51_wifi_core_code_fffffff00804ae1c:
// 0xfffffff00804ae1c: b.lt #0xfffffff00804af04
b.lt _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804ae20
_n51_wifi_core_code_fffffff00804ae20:
// 0xfffffff00804ae20: mov w8, #0x189
mov w8, #0x189
.globl _n51_wifi_core_code_fffffff00804ae24
_n51_wifi_core_code_fffffff00804ae24:
// 0xfffffff00804ae24: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ae28
_n51_wifi_core_code_fffffff00804ae28:
// 0xfffffff00804ae28: add x9, x9, #0xe02
adrp x9, L_n51_provision_string_fffffff007254e02@PAGE
add x9, x9, L_n51_provision_string_fffffff007254e02@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ae2c
_n51_wifi_core_code_fffffff00804ae2c:
// 0xfffffff00804ae2c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804ae30
_n51_wifi_core_code_fffffff00804ae30:
// 0xfffffff00804ae30: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ae34
_n51_wifi_core_code_fffffff00804ae34:
// 0xfffffff00804ae34: add x1, x1, #0xdda
adrp x1, L_n51_provision_string_fffffff007254dda@PAGE
add x1, x1, L_n51_provision_string_fffffff007254dda@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ae38
_n51_wifi_core_code_fffffff00804ae38:
// 0xfffffff00804ae38: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff00804ae3c
_n51_wifi_core_code_fffffff00804ae3c:
// 0xfffffff00804ae3c: b #0xfffffff00804af04
b _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804ae40
_n51_wifi_core_code_fffffff00804ae40:
// 0xfffffff00804ae40: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804ae44
_n51_wifi_core_code_fffffff00804ae44:
// 0xfffffff00804ae44: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804ae48
_n51_wifi_core_code_fffffff00804ae48:
// 0xfffffff00804ae48: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804ae4c
_n51_wifi_core_code_fffffff00804ae4c:
// 0xfffffff00804ae4c: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804ae50
_n51_wifi_core_code_fffffff00804ae50:
// 0xfffffff00804ae50: b.lt #0xfffffff00804af04
b.lt _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804ae54
_n51_wifi_core_code_fffffff00804ae54:
// 0xfffffff00804ae54: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff00804ae58
_n51_wifi_core_code_fffffff00804ae58:
// 0xfffffff00804ae58: tbz w8, #2, #0xfffffff00804af04
tbz w8, #2, _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804ae5c
_n51_wifi_core_code_fffffff00804ae5c:
// 0xfffffff00804ae5c: stp x22, x2, [sp, #0x10]
stp x22, x2, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804ae60
_n51_wifi_core_code_fffffff00804ae60:
// 0xfffffff00804ae60: mov w8, #0x1a6
mov w8, #0x1a6
.globl _n51_wifi_core_code_fffffff00804ae64
_n51_wifi_core_code_fffffff00804ae64:
// 0xfffffff00804ae64: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ae68
_n51_wifi_core_code_fffffff00804ae68:
// 0xfffffff00804ae68: add x9, x9, #0xe02
adrp x9, L_n51_provision_string_fffffff007254e02@PAGE
add x9, x9, L_n51_provision_string_fffffff007254e02@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ae6c
_n51_wifi_core_code_fffffff00804ae6c:
// 0xfffffff00804ae6c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804ae70
_n51_wifi_core_code_fffffff00804ae70:
// 0xfffffff00804ae70: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ae74
_n51_wifi_core_code_fffffff00804ae74:
// 0xfffffff00804ae74: add x2, x2, #0xeef
adrp x2, L_n51_provision_string_fffffff007254eef@PAGE
add x2, x2, L_n51_provision_string_fffffff007254eef@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ae78
_n51_wifi_core_code_fffffff00804ae78:
// 0xfffffff00804ae78: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff00804ae7c
_n51_wifi_core_code_fffffff00804ae7c:
// 0xfffffff00804ae7c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804ae80
_n51_wifi_core_code_fffffff00804ae80:
// 0xfffffff00804ae80: b #0xfffffff00804af04
b _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804ae84
_n51_wifi_core_code_fffffff00804ae84:
// 0xfffffff00804ae84: mov x19, x3
mov x19, x3
.globl _n51_wifi_core_code_fffffff00804ae88
_n51_wifi_core_code_fffffff00804ae88:
// 0xfffffff00804ae88: add x21, x1, #1
add x21, x1, #1
.globl _n51_wifi_core_code_fffffff00804ae8c
_n51_wifi_core_code_fffffff00804ae8c:
// 0xfffffff00804ae8c: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804ae90
_n51_wifi_core_code_fffffff00804ae90:
// 0xfffffff00804ae90: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804ae94
_n51_wifi_core_code_fffffff00804ae94:
// 0xfffffff00804ae94: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804ae98
_n51_wifi_core_code_fffffff00804ae98:
// 0xfffffff00804ae98: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804ae9c
_n51_wifi_core_code_fffffff00804ae9c:
// 0xfffffff00804ae9c: b.lt #0xfffffff00804aeb4
b.lt _n51_wifi_core_code_fffffff00804aeb4
.globl _n51_wifi_core_code_fffffff00804aea0
_n51_wifi_core_code_fffffff00804aea0:
// 0xfffffff00804aea0: mov w9, #0x80
mov w9, #0x80
.globl _n51_wifi_core_code_fffffff00804aea4
_n51_wifi_core_code_fffffff00804aea4:
// 0xfffffff00804aea4: movk w9, #4, lsl #16
movk w9, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804aea8
_n51_wifi_core_code_fffffff00804aea8:
// 0xfffffff00804aea8: ldr w8, [x8, #0x20]
ldr w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804aeac
_n51_wifi_core_code_fffffff00804aeac:
// 0xfffffff00804aeac: tst w8, w9
tst w8, w9
.globl _n51_wifi_core_code_fffffff00804aeb0
_n51_wifi_core_code_fffffff00804aeb0:
// 0xfffffff00804aeb0: b.ne #0xfffffff00804af18
b.ne _n51_wifi_core_code_fffffff00804af18
.globl _n51_wifi_core_code_fffffff00804aeb4
_n51_wifi_core_code_fffffff00804aeb4:
// 0xfffffff00804aeb4: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804aeb8
_n51_wifi_core_code_fffffff00804aeb8:
// 0xfffffff00804aeb8: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804aebc
_n51_wifi_core_code_fffffff00804aebc:
// 0xfffffff00804aebc: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804aec0
_n51_wifi_core_code_fffffff00804aec0:
// 0xfffffff00804aec0: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff00804aec4
_n51_wifi_core_code_fffffff00804aec4:
// 0xfffffff00804aec4: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804aec8
_n51_wifi_core_code_fffffff00804aec8:
// 0xfffffff00804aec8: cbz w0, #0xfffffff00804aee8
cbz w0, _n51_wifi_core_code_fffffff00804aee8
.globl _n51_wifi_core_code_fffffff00804aecc
_n51_wifi_core_code_fffffff00804aecc:
// 0xfffffff00804aecc: ldrb w8, [x21]
ldrb w8, [x21]
.globl _n51_wifi_core_code_fffffff00804aed0
_n51_wifi_core_code_fffffff00804aed0:
// 0xfffffff00804aed0: tbnz w8, #0, #0xfffffff00804aee8
tbnz w8, #0, _n51_wifi_core_code_fffffff00804aee8
.globl _n51_wifi_core_code_fffffff00804aed4
_n51_wifi_core_code_fffffff00804aed4:
// 0xfffffff00804aed4: ldr w8, [x21]
ldr w8, [x21]
.globl _n51_wifi_core_code_fffffff00804aed8
_n51_wifi_core_code_fffffff00804aed8:
// 0xfffffff00804aed8: ldrh w9, [x21, #4]
ldrh w9, [x21, #4]
.globl _n51_wifi_core_code_fffffff00804aedc
_n51_wifi_core_code_fffffff00804aedc:
// 0xfffffff00804aedc: strh w9, [x19, #8]
strh w9, [x19, #8]
.globl _n51_wifi_core_code_fffffff00804aee0
_n51_wifi_core_code_fffffff00804aee0:
// 0xfffffff00804aee0: str w8, [x19, #4]
str w8, [x19, #4]
.globl _n51_wifi_core_code_fffffff00804aee4
_n51_wifi_core_code_fffffff00804aee4:
// 0xfffffff00804aee4: b #0xfffffff00804af04
b _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804aee8
_n51_wifi_core_code_fffffff00804aee8:
// 0xfffffff00804aee8: ldr x0, [x20, #0x18]
ldr x0, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804aeec
_n51_wifi_core_code_fffffff00804aeec:
// 0xfffffff00804aeec: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804aef0
_n51_wifi_core_code_fffffff00804aef0:
// 0xfffffff00804aef0: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804aef4
_n51_wifi_core_code_fffffff00804aef4:
// 0xfffffff00804aef4: cmp w9, #3
cmp w9, #3
.globl _n51_wifi_core_code_fffffff00804aef8
_n51_wifi_core_code_fffffff00804aef8:
// 0xfffffff00804aef8: b.lt #0xfffffff00804af04
b.lt _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804aefc
_n51_wifi_core_code_fffffff00804aefc:
// 0xfffffff00804aefc: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff00804af00
_n51_wifi_core_code_fffffff00804af00:
// 0xfffffff00804af00: tbnz w8, #2, #0xfffffff00804af68
tbnz w8, #2, _n51_wifi_core_code_fffffff00804af68
.globl _n51_wifi_core_code_fffffff00804af04
_n51_wifi_core_code_fffffff00804af04:
// 0xfffffff00804af04: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804af08
_n51_wifi_core_code_fffffff00804af08:
// 0xfffffff00804af08: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804af0c
_n51_wifi_core_code_fffffff00804af0c:
// 0xfffffff00804af0c: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804af10
_n51_wifi_core_code_fffffff00804af10:
// 0xfffffff00804af10: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff00804af14
_n51_wifi_core_code_fffffff00804af14:
// 0xfffffff00804af14: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804af18
_n51_wifi_core_code_fffffff00804af18:
// 0xfffffff00804af18: ldrb w8, [x1, #1]
ldrb w8, [x1, #1]
.globl _n51_wifi_core_code_fffffff00804af1c
_n51_wifi_core_code_fffffff00804af1c:
// 0xfffffff00804af1c: ldrb w9, [x1, #2]
ldrb w9, [x1, #2]
.globl _n51_wifi_core_code_fffffff00804af20
_n51_wifi_core_code_fffffff00804af20:
// 0xfffffff00804af20: ldrb w10, [x1, #3]
ldrb w10, [x1, #3]
.globl _n51_wifi_core_code_fffffff00804af24
_n51_wifi_core_code_fffffff00804af24:
// 0xfffffff00804af24: ldrb w11, [x1, #4]
ldrb w11, [x1, #4]
.globl _n51_wifi_core_code_fffffff00804af28
_n51_wifi_core_code_fffffff00804af28:
// 0xfffffff00804af28: ldrb w12, [x1, #5]
ldrb w12, [x1, #5]
.globl _n51_wifi_core_code_fffffff00804af2c
_n51_wifi_core_code_fffffff00804af2c:
// 0xfffffff00804af2c: ldrb w13, [x1, #6]
ldrb w13, [x1, #6]
.globl _n51_wifi_core_code_fffffff00804af30
_n51_wifi_core_code_fffffff00804af30:
// 0xfffffff00804af30: stp x12, x13, [sp, #0x38]
stp x12, x13, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff00804af34
_n51_wifi_core_code_fffffff00804af34:
// 0xfffffff00804af34: stp x10, x11, [sp, #0x28]
stp x10, x11, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff00804af38
_n51_wifi_core_code_fffffff00804af38:
// 0xfffffff00804af38: stp x8, x9, [sp, #0x18]
stp x8, x9, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804af3c
_n51_wifi_core_code_fffffff00804af3c:
// 0xfffffff00804af3c: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804af40
_n51_wifi_core_code_fffffff00804af40:
// 0xfffffff00804af40: add x8, x8, #0xe02
adrp x8, L_n51_provision_string_fffffff007254e02@PAGE
add x8, x8, L_n51_provision_string_fffffff007254e02@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804af44
_n51_wifi_core_code_fffffff00804af44:
// 0xfffffff00804af44: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804af48
_n51_wifi_core_code_fffffff00804af48:
// 0xfffffff00804af48: add x2, x2, #0xe62
adrp x2, L_n51_provision_string_fffffff007254e62@PAGE
add x2, x2, L_n51_provision_string_fffffff007254e62@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804af4c
_n51_wifi_core_code_fffffff00804af4c:
// 0xfffffff00804af4c: mov w9, #0x19b
mov w9, #0x19b
.globl _n51_wifi_core_code_fffffff00804af50
_n51_wifi_core_code_fffffff00804af50:
// 0xfffffff00804af50: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804af54
_n51_wifi_core_code_fffffff00804af54:
// 0xfffffff00804af54: movk w1, #4, lsl #16
movk w1, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804af58
_n51_wifi_core_code_fffffff00804af58:
// 0xfffffff00804af58: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804af5c
_n51_wifi_core_code_fffffff00804af5c:
// 0xfffffff00804af5c: stp x9, x22, [sp, #8]
stp x9, x22, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804af60
_n51_wifi_core_code_fffffff00804af60:
// 0xfffffff00804af60: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804af64
_n51_wifi_core_code_fffffff00804af64:
// 0xfffffff00804af64: b #0xfffffff00804aeb4
b _n51_wifi_core_code_fffffff00804aeb4
.globl _n51_wifi_core_code_fffffff00804af68
_n51_wifi_core_code_fffffff00804af68:
// 0xfffffff00804af68: mov w8, #0x1a1
mov w8, #0x1a1
.globl _n51_wifi_core_code_fffffff00804af6c
_n51_wifi_core_code_fffffff00804af6c:
// 0xfffffff00804af6c: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804af70
_n51_wifi_core_code_fffffff00804af70:
// 0xfffffff00804af70: add x9, x9, #0xe02
adrp x9, L_n51_provision_string_fffffff007254e02@PAGE
add x9, x9, L_n51_provision_string_fffffff007254e02@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804af74
_n51_wifi_core_code_fffffff00804af74:
// 0xfffffff00804af74: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804af78
_n51_wifi_core_code_fffffff00804af78:
// 0xfffffff00804af78: stp x8, x22, [sp, #8]
stp x8, x22, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804af7c
_n51_wifi_core_code_fffffff00804af7c:
// 0xfffffff00804af7c: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804af80
_n51_wifi_core_code_fffffff00804af80:
// 0xfffffff00804af80: add x2, x2, #0xeb1
adrp x2, L_n51_provision_string_fffffff007254eb1@PAGE
add x2, x2, L_n51_provision_string_fffffff007254eb1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804af84
_n51_wifi_core_code_fffffff00804af84:
// 0xfffffff00804af84: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff00804af88
_n51_wifi_core_code_fffffff00804af88:
// 0xfffffff00804af88: bl #0xfffffff007f69a9c
bl _n51_wifi_provision_native_fffffff005f56a98
.globl _n51_wifi_core_code_fffffff00804af8c
_n51_wifi_core_code_fffffff00804af8c:
// 0xfffffff00804af8c: b #0xfffffff00804af04
b _n51_wifi_core_code_fffffff00804af04
.globl _n51_wifi_core_code_fffffff00804af90
_n51_wifi_core_code_fffffff00804af90:
// 0xfffffff00804af90: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff00804af94
_n51_wifi_core_code_fffffff00804af94:
// 0xfffffff00804af94: stp x22, x21, [sp, #0x30]
stp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804af98
_n51_wifi_core_code_fffffff00804af98:
// 0xfffffff00804af98: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804af9c
_n51_wifi_core_code_fffffff00804af9c:
// 0xfffffff00804af9c: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804afa0
_n51_wifi_core_code_fffffff00804afa0:
// 0xfffffff00804afa0: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff00804afa4
_n51_wifi_core_code_fffffff00804afa4:
// 0xfffffff00804afa4: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00804afa8
_n51_wifi_core_code_fffffff00804afa8:
// 0xfffffff00804afa8: cbz x2, #0xfffffff00804afe0
cbz x2, _n51_wifi_core_code_fffffff00804afe0
.globl _n51_wifi_core_code_fffffff00804afac
_n51_wifi_core_code_fffffff00804afac:
// 0xfffffff00804afac: mov x19, x3
mov x19, x3
.globl _n51_wifi_core_code_fffffff00804afb0
_n51_wifi_core_code_fffffff00804afb0:
// 0xfffffff00804afb0: ldrb w8, [x1], #1
ldrb w8, [x1], #1
.globl _n51_wifi_core_code_fffffff00804afb4
_n51_wifi_core_code_fffffff00804afb4:
// 0xfffffff00804afb4: subs x20, x2, #1
subs x20, x2, #1
.globl _n51_wifi_core_code_fffffff00804afb8
_n51_wifi_core_code_fffffff00804afb8:
// 0xfffffff00804afb8: csel x22, xzr, x1, eq
csel x22, xzr, x1, eq
.globl _n51_wifi_core_code_fffffff00804afbc
_n51_wifi_core_code_fffffff00804afbc:
// 0xfffffff00804afbc: ldr x0, [x21, #0x18]
ldr x0, [x21, #0x18]
.globl _n51_wifi_core_code_fffffff00804afc0
_n51_wifi_core_code_fffffff00804afc0:
// 0xfffffff00804afc0: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804afc4
_n51_wifi_core_code_fffffff00804afc4:
// 0xfffffff00804afc4: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804afc8
_n51_wifi_core_code_fffffff00804afc8:
// 0xfffffff00804afc8: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff00804afcc
_n51_wifi_core_code_fffffff00804afcc:
// 0xfffffff00804afcc: b.lt #0xfffffff00804afd8
b.lt _n51_wifi_core_code_fffffff00804afd8
.globl _n51_wifi_core_code_fffffff00804afd0
_n51_wifi_core_code_fffffff00804afd0:
// 0xfffffff00804afd0: ldrb w9, [x9, #0x22]
ldrb w9, [x9, #0x22]
.globl _n51_wifi_core_code_fffffff00804afd4
_n51_wifi_core_code_fffffff00804afd4:
// 0xfffffff00804afd4: tbnz w9, #2, #0xfffffff00804b018
tbnz w9, #2, _n51_wifi_core_code_fffffff00804b018
.globl _n51_wifi_core_code_fffffff00804afd8
_n51_wifi_core_code_fffffff00804afd8:
// 0xfffffff00804afd8: mov w9, #0
mov w9, #0
.globl _n51_wifi_core_code_fffffff00804afdc
_n51_wifi_core_code_fffffff00804afdc:
// 0xfffffff00804afdc: b #0xfffffff00804b01c
b _n51_wifi_core_code_fffffff00804b01c
.globl _n51_wifi_core_code_fffffff00804afe0
_n51_wifi_core_code_fffffff00804afe0:
// 0xfffffff00804afe0: ldr x0, [x21, #0x18]
ldr x0, [x21, #0x18]
.globl _n51_wifi_core_code_fffffff00804afe4
_n51_wifi_core_code_fffffff00804afe4:
// 0xfffffff00804afe4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804afe8
_n51_wifi_core_code_fffffff00804afe8:
// 0xfffffff00804afe8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804afec
_n51_wifi_core_code_fffffff00804afec:
// 0xfffffff00804afec: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff00804aff0
_n51_wifi_core_code_fffffff00804aff0:
// 0xfffffff00804aff0: b.lt #0xfffffff00804b0a0
b.lt _n51_wifi_core_code_fffffff00804b0a0
.globl _n51_wifi_core_code_fffffff00804aff4
_n51_wifi_core_code_fffffff00804aff4:
// 0xfffffff00804aff4: mov w8, #0x1bb
mov w8, #0x1bb
.globl _n51_wifi_core_code_fffffff00804aff8
_n51_wifi_core_code_fffffff00804aff8:
// 0xfffffff00804aff8: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804affc
_n51_wifi_core_code_fffffff00804affc:
// 0xfffffff00804affc: add x9, x9, #0x6b0
adrp x9, L_n51_provision_string_fffffff0072546b0@PAGE
add x9, x9, L_n51_provision_string_fffffff0072546b0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b000
_n51_wifi_core_code_fffffff00804b000:
// 0xfffffff00804b000: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804b004
_n51_wifi_core_code_fffffff00804b004:
// 0xfffffff00804b004: stp x8, xzr, [sp, #8]
stp x8, xzr, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b008
_n51_wifi_core_code_fffffff00804b008:
// 0xfffffff00804b008: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b00c
_n51_wifi_core_code_fffffff00804b00c:
// 0xfffffff00804b00c: add x1, x1, #0x686
adrp x1, L_n51_provision_string_fffffff007254686@PAGE
add x1, x1, L_n51_provision_string_fffffff007254686@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b010
_n51_wifi_core_code_fffffff00804b010:
// 0xfffffff00804b010: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff00804b014
_n51_wifi_core_code_fffffff00804b014:
// 0xfffffff00804b014: b #0xfffffff00804b0a0
b _n51_wifi_core_code_fffffff00804b0a0
.globl _n51_wifi_core_code_fffffff00804b018
_n51_wifi_core_code_fffffff00804b018:
// 0xfffffff00804b018: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff00804b01c
_n51_wifi_core_code_fffffff00804b01c:
// 0xfffffff00804b01c: cmp w8, #0x83
cmp w8, #0x83
.globl _n51_wifi_core_code_fffffff00804b020
_n51_wifi_core_code_fffffff00804b020:
// 0xfffffff00804b020: b.ne #0xfffffff00804b074
b.ne _n51_wifi_core_code_fffffff00804b074
.globl _n51_wifi_core_code_fffffff00804b024
_n51_wifi_core_code_fffffff00804b024:
// 0xfffffff00804b024: cbz w9, #0xfffffff00804b050
cbz w9, _n51_wifi_core_code_fffffff00804b050
.globl _n51_wifi_core_code_fffffff00804b028
_n51_wifi_core_code_fffffff00804b028:
// 0xfffffff00804b028: stp x8, x20, [sp, #0x18]
stp x8, x20, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804b02c
_n51_wifi_core_code_fffffff00804b02c:
// 0xfffffff00804b02c: mov w8, #0x1c6
mov w8, #0x1c6
.globl _n51_wifi_core_code_fffffff00804b030
_n51_wifi_core_code_fffffff00804b030:
// 0xfffffff00804b030: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b034
_n51_wifi_core_code_fffffff00804b034:
// 0xfffffff00804b034: add x9, x9, #0x6b0
adrp x9, L_n51_provision_string_fffffff0072546b0@PAGE
add x9, x9, L_n51_provision_string_fffffff0072546b0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b038
_n51_wifi_core_code_fffffff00804b038:
// 0xfffffff00804b038: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804b03c
_n51_wifi_core_code_fffffff00804b03c:
// 0xfffffff00804b03c: stp x8, xzr, [sp, #8]
stp x8, xzr, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b040
_n51_wifi_core_code_fffffff00804b040:
// 0xfffffff00804b040: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b044
_n51_wifi_core_code_fffffff00804b044:
// 0xfffffff00804b044: add x2, x2, #0x6c6
adrp x2, L_n51_provision_string_fffffff0072546c6@PAGE
add x2, x2, L_n51_provision_string_fffffff0072546c6@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b048
_n51_wifi_core_code_fffffff00804b048:
// 0xfffffff00804b048: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff00804b04c
_n51_wifi_core_code_fffffff00804b04c:
// 0xfffffff00804b04c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804b050
_n51_wifi_core_code_fffffff00804b050:
// 0xfffffff00804b050: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804b054
_n51_wifi_core_code_fffffff00804b054:
// 0xfffffff00804b054: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00804b058
_n51_wifi_core_code_fffffff00804b058:
// 0xfffffff00804b058: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff00804b05c
_n51_wifi_core_code_fffffff00804b05c:
// 0xfffffff00804b05c: mov x3, x19
mov x3, x19
.globl _n51_wifi_core_code_fffffff00804b060
_n51_wifi_core_code_fffffff00804b060:
// 0xfffffff00804b060: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804b064
_n51_wifi_core_code_fffffff00804b064:
// 0xfffffff00804b064: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804b068
_n51_wifi_core_code_fffffff00804b068:
// 0xfffffff00804b068: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804b06c
_n51_wifi_core_code_fffffff00804b06c:
// 0xfffffff00804b06c: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff00804b070
_n51_wifi_core_code_fffffff00804b070:
// 0xfffffff00804b070: b #0xfffffff00804b0b4
b _n51_wifi_core_code_fffffff00804b0b4
.globl _n51_wifi_core_code_fffffff00804b074
_n51_wifi_core_code_fffffff00804b074:
// 0xfffffff00804b074: cbz w9, #0xfffffff00804b0a0
cbz w9, _n51_wifi_core_code_fffffff00804b0a0
.globl _n51_wifi_core_code_fffffff00804b078
_n51_wifi_core_code_fffffff00804b078:
// 0xfffffff00804b078: stp x8, x20, [sp, #0x18]
stp x8, x20, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804b07c
_n51_wifi_core_code_fffffff00804b07c:
// 0xfffffff00804b07c: mov w8, #0x1ca
mov w8, #0x1ca
.globl _n51_wifi_core_code_fffffff00804b080
_n51_wifi_core_code_fffffff00804b080:
// 0xfffffff00804b080: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b084
_n51_wifi_core_code_fffffff00804b084:
// 0xfffffff00804b084: add x9, x9, #0x6b0
adrp x9, L_n51_provision_string_fffffff0072546b0@PAGE
add x9, x9, L_n51_provision_string_fffffff0072546b0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b088
_n51_wifi_core_code_fffffff00804b088:
// 0xfffffff00804b088: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804b08c
_n51_wifi_core_code_fffffff00804b08c:
// 0xfffffff00804b08c: stp x8, xzr, [sp, #8]
stp x8, xzr, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b090
_n51_wifi_core_code_fffffff00804b090:
// 0xfffffff00804b090: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b094
_n51_wifi_core_code_fffffff00804b094:
// 0xfffffff00804b094: add x2, x2, #0x6f8
adrp x2, L_n51_provision_string_fffffff0072546f8@PAGE
add x2, x2, L_n51_provision_string_fffffff0072546f8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b098
_n51_wifi_core_code_fffffff00804b098:
// 0xfffffff00804b098: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff00804b09c
_n51_wifi_core_code_fffffff00804b09c:
// 0xfffffff00804b09c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804b0a0
_n51_wifi_core_code_fffffff00804b0a0:
// 0xfffffff00804b0a0: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804b0a4
_n51_wifi_core_code_fffffff00804b0a4:
// 0xfffffff00804b0a4: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804b0a8
_n51_wifi_core_code_fffffff00804b0a8:
// 0xfffffff00804b0a8: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804b0ac
_n51_wifi_core_code_fffffff00804b0ac:
// 0xfffffff00804b0ac: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff00804b0b0
_n51_wifi_core_code_fffffff00804b0b0:
// 0xfffffff00804b0b0: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804b0b4
_n51_wifi_core_code_fffffff00804b0b4:
// 0xfffffff00804b0b4: sub sp, sp, #0xe0
sub sp, sp, #0xe0
.globl _n51_wifi_core_code_fffffff00804b0b8
_n51_wifi_core_code_fffffff00804b0b8:
// 0xfffffff00804b0b8: stp x28, x27, [sp, #0x80]
stp x28, x27, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804b0bc
_n51_wifi_core_code_fffffff00804b0bc:
// 0xfffffff00804b0bc: stp x26, x25, [sp, #0x90]
stp x26, x25, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00804b0c0
_n51_wifi_core_code_fffffff00804b0c0:
// 0xfffffff00804b0c0: stp x24, x23, [sp, #0xa0]
stp x24, x23, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804b0c4
_n51_wifi_core_code_fffffff00804b0c4:
// 0xfffffff00804b0c4: stp x22, x21, [sp, #0xb0]
stp x22, x21, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00804b0c8
_n51_wifi_core_code_fffffff00804b0c8:
// 0xfffffff00804b0c8: stp x20, x19, [sp, #0xc0]
stp x20, x19, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff00804b0cc
_n51_wifi_core_code_fffffff00804b0cc:
// 0xfffffff00804b0cc: stp x29, x30, [sp, #0xd0]
stp x29, x30, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff00804b0d0
_n51_wifi_core_code_fffffff00804b0d0:
// 0xfffffff00804b0d0: add x29, sp, #0xd0
add x29, sp, #0xd0
.globl _n51_wifi_core_code_fffffff00804b0d4
_n51_wifi_core_code_fffffff00804b0d4:
// 0xfffffff00804b0d4: stur x0, [x29, #-0x58]
stur x0, [x29, #-0x58]
.globl _n51_wifi_core_code_fffffff00804b0d8
_n51_wifi_core_code_fffffff00804b0d8:
// 0xfffffff00804b0d8: cbz x2, #0xfffffff00804bca8
cbz x2, _n51_wifi_core_code_fffffff00804bca8
.globl _n51_wifi_core_code_fffffff00804b0dc
_n51_wifi_core_code_fffffff00804b0dc:
// 0xfffffff00804b0dc: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff00804b0e0
_n51_wifi_core_code_fffffff00804b0e0:
// 0xfffffff00804b0e0: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff00804b0e4
_n51_wifi_core_code_fffffff00804b0e4:
// 0xfffffff00804b0e4: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff00804b0e8
_n51_wifi_core_code_fffffff00804b0e8:
// 0xfffffff00804b0e8: mov x25, #0
mov x25, #0
.globl _n51_wifi_core_code_fffffff00804b0ec
_n51_wifi_core_code_fffffff00804b0ec:
// 0xfffffff00804b0ec: ldur x8, [x29, #-0x58]
ldur x8, [x29, #-0x58]
.globl _n51_wifi_core_code_fffffff00804b0f0
_n51_wifi_core_code_fffffff00804b0f0:
// 0xfffffff00804b0f0: add x28, x8, #0x18
add x28, x8, #0x18
.globl _n51_wifi_core_code_fffffff00804b0f4
_n51_wifi_core_code_fffffff00804b0f4:
// 0xfffffff00804b0f4: add x8, x3, #4
add x8, x3, #4
.globl _n51_wifi_core_code_fffffff00804b0f8
_n51_wifi_core_code_fffffff00804b0f8:
// 0xfffffff00804b0f8: stur x8, [x29, #-0x60]
stur x8, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff00804b0fc
_n51_wifi_core_code_fffffff00804b0fc:
// 0xfffffff00804b0fc: add x8, x3, #0xa
add x8, x3, #0xa
.globl _n51_wifi_core_code_fffffff00804b100
_n51_wifi_core_code_fffffff00804b100:
// 0xfffffff00804b100: str x8, [sp, #0x68]
str x8, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff00804b104
_n51_wifi_core_code_fffffff00804b104:
// 0xfffffff00804b104: add x8, x3, #0x10
add x8, x3, #0x10
.globl _n51_wifi_core_code_fffffff00804b108
_n51_wifi_core_code_fffffff00804b108:
// 0xfffffff00804b108: str x8, [sp, #0x60]
str x8, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804b10c
_n51_wifi_core_code_fffffff00804b10c:
// 0xfffffff00804b10c: add x8, x3, #0x2e
add x8, x3, #0x2e
.globl _n51_wifi_core_code_fffffff00804b110
_n51_wifi_core_code_fffffff00804b110:
// 0xfffffff00804b110: str x8, [sp, #0x58]
str x8, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff00804b114
_n51_wifi_core_code_fffffff00804b114:
// 0xfffffff00804b114: mov w26, #1
mov w26, #1
.globl _n51_wifi_core_code_fffffff00804b118
_n51_wifi_core_code_fffffff00804b118:
// 0xfffffff00804b118: adr x23, #0xfffffff00804bcf4
adrp x23, _n51_wifi_core_code_fffffff00804bcf4@PAGE
add x23, x23, _n51_wifi_core_code_fffffff00804bcf4@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b11c
_n51_wifi_core_code_fffffff00804b11c:
// 0xfffffff00804b11c: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804b120
_n51_wifi_core_code_fffffff00804b120:
// 0xfffffff00804b120: ldrb w8, [x21, x25]
ldrb w8, [x21, x25]
.globl _n51_wifi_core_code_fffffff00804b124
_n51_wifi_core_code_fffffff00804b124:
// 0xfffffff00804b124: ands w22, w8, #0x7f
ands w22, w8, #0x7f
.globl _n51_wifi_core_code_fffffff00804b128
_n51_wifi_core_code_fffffff00804b128:
// 0xfffffff00804b128: b.eq #0xfffffff00804b154
b.eq _n51_wifi_core_code_fffffff00804b154
.globl _n51_wifi_core_code_fffffff00804b12c
_n51_wifi_core_code_fffffff00804b12c:
// 0xfffffff00804b12c: cmp w22, #0x7e
cmp w22, #0x7e
.globl _n51_wifi_core_code_fffffff00804b130
_n51_wifi_core_code_fffffff00804b130:
// 0xfffffff00804b130: b.eq #0xfffffff00804bb94
b.eq _n51_wifi_core_code_fffffff00804bb94
.globl _n51_wifi_core_code_fffffff00804b134
_n51_wifi_core_code_fffffff00804b134:
// 0xfffffff00804b134: sxtb w9, w8
sxtb w9, w8
.globl _n51_wifi_core_code_fffffff00804b138
_n51_wifi_core_code_fffffff00804b138:
// 0xfffffff00804b138: tbnz w9, #0x1f, #0xfffffff00804b184
tbnz w9, #0x1f, _n51_wifi_core_code_fffffff00804b184
.globl _n51_wifi_core_code_fffffff00804b13c
_n51_wifi_core_code_fffffff00804b13c:
// 0xfffffff00804b13c: add x8, x25, #2
add x8, x25, #2
.globl _n51_wifi_core_code_fffffff00804b140
_n51_wifi_core_code_fffffff00804b140:
// 0xfffffff00804b140: cmp x8, x19
cmp x8, x19
.globl _n51_wifi_core_code_fffffff00804b144
_n51_wifi_core_code_fffffff00804b144:
// 0xfffffff00804b144: b.hi #0xfffffff00804bc14
b.hi _n51_wifi_core_code_fffffff00804bc14
.globl _n51_wifi_core_code_fffffff00804b148
_n51_wifi_core_code_fffffff00804b148:
// 0xfffffff00804b148: ldrb w24, [x21, x26]
ldrb w24, [x21, x26]
.globl _n51_wifi_core_code_fffffff00804b14c
_n51_wifi_core_code_fffffff00804b14c:
// 0xfffffff00804b14c: mov w10, #2
mov w10, #2
.globl _n51_wifi_core_code_fffffff00804b150
_n51_wifi_core_code_fffffff00804b150:
// 0xfffffff00804b150: b #0xfffffff00804b198
b _n51_wifi_core_code_fffffff00804b198
.globl _n51_wifi_core_code_fffffff00804b154
_n51_wifi_core_code_fffffff00804b154:
// 0xfffffff00804b154: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b158
_n51_wifi_core_code_fffffff00804b158:
// 0xfffffff00804b158: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b15c
_n51_wifi_core_code_fffffff00804b15c:
// 0xfffffff00804b15c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b160
_n51_wifi_core_code_fffffff00804b160:
// 0xfffffff00804b160: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff00804b164
_n51_wifi_core_code_fffffff00804b164:
// 0xfffffff00804b164: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b168
_n51_wifi_core_code_fffffff00804b168:
// 0xfffffff00804b168: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff00804b16c
_n51_wifi_core_code_fffffff00804b16c:
// 0xfffffff00804b16c: tbnz w8, #2, #0xfffffff00804b99c
tbnz w8, #2, _n51_wifi_core_code_fffffff00804b99c
.globl _n51_wifi_core_code_fffffff00804b170
_n51_wifi_core_code_fffffff00804b170:
// 0xfffffff00804b170: mov x25, x26
mov x25, x26
.globl _n51_wifi_core_code_fffffff00804b174
_n51_wifi_core_code_fffffff00804b174:
// 0xfffffff00804b174: add x26, x26, #1
add x26, x26, #1
.globl _n51_wifi_core_code_fffffff00804b178
_n51_wifi_core_code_fffffff00804b178:
// 0xfffffff00804b178: cmp x26, x19
cmp x26, x19
.globl _n51_wifi_core_code_fffffff00804b17c
_n51_wifi_core_code_fffffff00804b17c:
// 0xfffffff00804b17c: b.ls #0xfffffff00804b120
b.ls _n51_wifi_core_code_fffffff00804b120
.globl _n51_wifi_core_code_fffffff00804b180
_n51_wifi_core_code_fffffff00804b180:
// 0xfffffff00804b180: b #0xfffffff00804bca8
b _n51_wifi_core_code_fffffff00804bca8
.globl _n51_wifi_core_code_fffffff00804b184
_n51_wifi_core_code_fffffff00804b184:
// 0xfffffff00804b184: add x8, x25, #3
add x8, x25, #3
.globl _n51_wifi_core_code_fffffff00804b188
_n51_wifi_core_code_fffffff00804b188:
// 0xfffffff00804b188: cmp x8, x19
cmp x8, x19
.globl _n51_wifi_core_code_fffffff00804b18c
_n51_wifi_core_code_fffffff00804b18c:
// 0xfffffff00804b18c: b.hi #0xfffffff00804bc54
b.hi _n51_wifi_core_code_fffffff00804bc54
.globl _n51_wifi_core_code_fffffff00804b190
_n51_wifi_core_code_fffffff00804b190:
// 0xfffffff00804b190: ldrh w24, [x26, x21]
ldrh w24, [x26, x21]
.globl _n51_wifi_core_code_fffffff00804b194
_n51_wifi_core_code_fffffff00804b194:
// 0xfffffff00804b194: mov w10, #3
mov w10, #3
.globl _n51_wifi_core_code_fffffff00804b198
_n51_wifi_core_code_fffffff00804b198:
// 0xfffffff00804b198: add w8, w10, w24
add w8, w10, w24
.globl _n51_wifi_core_code_fffffff00804b19c
_n51_wifi_core_code_fffffff00804b19c:
// 0xfffffff00804b19c: add x26, x25, x8
add x26, x25, x8
.globl _n51_wifi_core_code_fffffff00804b1a0
_n51_wifi_core_code_fffffff00804b1a0:
// 0xfffffff00804b1a0: cmp x26, x19
cmp x26, x19
.globl _n51_wifi_core_code_fffffff00804b1a4
_n51_wifi_core_code_fffffff00804b1a4:
// 0xfffffff00804b1a4: b.hi #0xfffffff00804bbd8
b.hi _n51_wifi_core_code_fffffff00804bbd8
.globl _n51_wifi_core_code_fffffff00804b1a8
_n51_wifi_core_code_fffffff00804b1a8:
// 0xfffffff00804b1a8: add x10, x25, x10
add x10, x25, x10
.globl _n51_wifi_core_code_fffffff00804b1ac
_n51_wifi_core_code_fffffff00804b1ac:
// 0xfffffff00804b1ac: add x10, x21, x10
add x10, x21, x10
.globl _n51_wifi_core_code_fffffff00804b1b0
_n51_wifi_core_code_fffffff00804b1b0:
// 0xfffffff00804b1b0: cmp w24, #0
cmp w24, #0
.globl _n51_wifi_core_code_fffffff00804b1b4
_n51_wifi_core_code_fffffff00804b1b4:
// 0xfffffff00804b1b4: csel x27, xzr, x10, eq
csel x27, xzr, x10, eq
.globl _n51_wifi_core_code_fffffff00804b1b8
_n51_wifi_core_code_fffffff00804b1b8:
// 0xfffffff00804b1b8: and w9, w9, #0x7f
and w9, w9, #0x7f
.globl _n51_wifi_core_code_fffffff00804b1bc
_n51_wifi_core_code_fffffff00804b1bc:
// 0xfffffff00804b1bc: sub w9, w9, #2
sub w9, w9, #2
.globl _n51_wifi_core_code_fffffff00804b1c0
_n51_wifi_core_code_fffffff00804b1c0:
// 0xfffffff00804b1c0: cmp w9, #0xd
cmp w9, #0xd
.globl _n51_wifi_core_code_fffffff00804b1c4
_n51_wifi_core_code_fffffff00804b1c4:
// 0xfffffff00804b1c4: b.hi #0xfffffff00804b2dc
b.hi _n51_wifi_core_code_fffffff00804b2dc
.globl _n51_wifi_core_code_fffffff00804b1c8
_n51_wifi_core_code_fffffff00804b1c8:
// 0xfffffff00804b1c8: ldrsw x9, [x23, x9, lsl #2]
ldrsw x9, [x23, x9, lsl #2]
.globl _n51_wifi_core_code_fffffff00804b1cc
_n51_wifi_core_code_fffffff00804b1cc:
// 0xfffffff00804b1cc: add x9, x9, x23
add x9, x9, x23
.globl _n51_wifi_core_code_fffffff00804b1d0
_n51_wifi_core_code_fffffff00804b1d0:
// 0xfffffff00804b1d0: br x9
br x9
.globl _n51_wifi_core_code_fffffff00804b1d4
_n51_wifi_core_code_fffffff00804b1d4:
// 0xfffffff00804b1d4: cmp w24, #6
cmp w24, #6
.globl _n51_wifi_core_code_fffffff00804b1d8
_n51_wifi_core_code_fffffff00804b1d8:
// 0xfffffff00804b1d8: b.eq #0xfffffff00804b1e4
b.eq _n51_wifi_core_code_fffffff00804b1e4
.globl _n51_wifi_core_code_fffffff00804b1dc
_n51_wifi_core_code_fffffff00804b1dc:
// 0xfffffff00804b1dc: cmp w24, #0xc
cmp w24, #0xc
.globl _n51_wifi_core_code_fffffff00804b1e0
_n51_wifi_core_code_fffffff00804b1e0:
// 0xfffffff00804b1e0: b.ne #0xfffffff00804b758
b.ne _n51_wifi_core_code_fffffff00804b758
.globl _n51_wifi_core_code_fffffff00804b1e4
_n51_wifi_core_code_fffffff00804b1e4:
// 0xfffffff00804b1e4: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b1e8
_n51_wifi_core_code_fffffff00804b1e8:
// 0xfffffff00804b1e8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b1ec
_n51_wifi_core_code_fffffff00804b1ec:
// 0xfffffff00804b1ec: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b1f0
_n51_wifi_core_code_fffffff00804b1f0:
// 0xfffffff00804b1f0: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804b1f4
_n51_wifi_core_code_fffffff00804b1f4:
// 0xfffffff00804b1f4: b.lt #0xfffffff00804b20c
b.lt _n51_wifi_core_code_fffffff00804b20c
.globl _n51_wifi_core_code_fffffff00804b1f8
_n51_wifi_core_code_fffffff00804b1f8:
// 0xfffffff00804b1f8: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804b1fc
_n51_wifi_core_code_fffffff00804b1fc:
// 0xfffffff00804b1fc: mov w9, #0x80
mov w9, #0x80
.globl _n51_wifi_core_code_fffffff00804b200
_n51_wifi_core_code_fffffff00804b200:
// 0xfffffff00804b200: movk w9, #4, lsl #16
movk w9, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b204
_n51_wifi_core_code_fffffff00804b204:
// 0xfffffff00804b204: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff00804b208
_n51_wifi_core_code_fffffff00804b208:
// 0xfffffff00804b208: b.ne #0xfffffff00804ba30
b.ne _n51_wifi_core_code_fffffff00804ba30
.globl _n51_wifi_core_code_fffffff00804b20c
_n51_wifi_core_code_fffffff00804b20c:
// 0xfffffff00804b20c: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff00804b210
_n51_wifi_core_code_fffffff00804b210:
// 0xfffffff00804b210: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00804b214
_n51_wifi_core_code_fffffff00804b214:
// 0xfffffff00804b214: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804b218
_n51_wifi_core_code_fffffff00804b218:
// 0xfffffff00804b218: movk w2, #4, lsl #16
movk w2, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b21c
_n51_wifi_core_code_fffffff00804b21c:
// 0xfffffff00804b21c: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff00804b220
_n51_wifi_core_code_fffffff00804b220:
// 0xfffffff00804b220: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff00804b224
_n51_wifi_core_code_fffffff00804b224:
// 0xfffffff00804b224: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b228
_n51_wifi_core_code_fffffff00804b228:
// 0xfffffff00804b228: mov x4, x27
mov x4, x27
.globl _n51_wifi_core_code_fffffff00804b22c
_n51_wifi_core_code_fffffff00804b22c:
// 0xfffffff00804b22c: mov x5, x24
mov x5, x24
.globl _n51_wifi_core_code_fffffff00804b230
_n51_wifi_core_code_fffffff00804b230:
// 0xfffffff00804b230: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff00804b234
_n51_wifi_core_code_fffffff00804b234:
// 0xfffffff00804b234: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff00804b238
_n51_wifi_core_code_fffffff00804b238:
// 0xfffffff00804b238: cmp w24, #0xc
cmp w24, #0xc
.globl _n51_wifi_core_code_fffffff00804b23c
_n51_wifi_core_code_fffffff00804b23c:
// 0xfffffff00804b23c: b.eq #0xfffffff00804b7ec
b.eq _n51_wifi_core_code_fffffff00804b7ec
.globl _n51_wifi_core_code_fffffff00804b240
_n51_wifi_core_code_fffffff00804b240:
// 0xfffffff00804b240: cmp w24, #6
cmp w24, #6
.globl _n51_wifi_core_code_fffffff00804b244
_n51_wifi_core_code_fffffff00804b244:
// 0xfffffff00804b244: b.ne #0xfffffff00804b840
b.ne _n51_wifi_core_code_fffffff00804b840
.globl _n51_wifi_core_code_fffffff00804b248
_n51_wifi_core_code_fffffff00804b248:
// 0xfffffff00804b248: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804b24c
_n51_wifi_core_code_fffffff00804b24c:
// 0xfffffff00804b24c: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff00804b250
_n51_wifi_core_code_fffffff00804b250:
// 0xfffffff00804b250: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804b254
_n51_wifi_core_code_fffffff00804b254:
// 0xfffffff00804b254: add x1, x1, #0xa3a
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #299
.globl _n51_wifi_core_code_fffffff00804b258
_n51_wifi_core_code_fffffff00804b258:
// 0xfffffff00804b258: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804b25c
_n51_wifi_core_code_fffffff00804b25c:
// 0xfffffff00804b25c: cbz w0, #0xfffffff00804b840
cbz w0, _n51_wifi_core_code_fffffff00804b840
.globl _n51_wifi_core_code_fffffff00804b260
_n51_wifi_core_code_fffffff00804b260:
// 0xfffffff00804b260: ldrh w8, [x27]
ldrh w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b264
_n51_wifi_core_code_fffffff00804b264:
// 0xfffffff00804b264: strh w8, [x20, #0x16]
strh w8, [x20, #0x16]
.globl _n51_wifi_core_code_fffffff00804b268
_n51_wifi_core_code_fffffff00804b268:
// 0xfffffff00804b268: ldrh w8, [x27, #2]
ldrh w8, [x27, #2]
.globl _n51_wifi_core_code_fffffff00804b26c
_n51_wifi_core_code_fffffff00804b26c:
// 0xfffffff00804b26c: strh w8, [x20, #0x18]
strh w8, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804b270
_n51_wifi_core_code_fffffff00804b270:
// 0xfffffff00804b270: ldrh w8, [x27, #4]
ldrh w8, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804b274
_n51_wifi_core_code_fffffff00804b274:
// 0xfffffff00804b274: strh w8, [x20, #0x1a]
strh w8, [x20, #0x1a]
.globl _n51_wifi_core_code_fffffff00804b278
_n51_wifi_core_code_fffffff00804b278:
// 0xfffffff00804b278: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff00804b27c
_n51_wifi_core_code_fffffff00804b27c:
// 0xfffffff00804b27c: orr w8, w8, #1
orr w8, w8, #1
.globl _n51_wifi_core_code_fffffff00804b280
_n51_wifi_core_code_fffffff00804b280:
// 0xfffffff00804b280: b #0xfffffff00804b958
b _n51_wifi_core_code_fffffff00804b958
.globl _n51_wifi_core_code_fffffff00804b284
_n51_wifi_core_code_fffffff00804b284:
// 0xfffffff00804b284: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b288
_n51_wifi_core_code_fffffff00804b288:
// 0xfffffff00804b288: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b28c
_n51_wifi_core_code_fffffff00804b28c:
// 0xfffffff00804b28c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b290
_n51_wifi_core_code_fffffff00804b290:
// 0xfffffff00804b290: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804b294
_n51_wifi_core_code_fffffff00804b294:
// 0xfffffff00804b294: b.lt #0xfffffff00804b2ac
b.lt _n51_wifi_core_code_fffffff00804b2ac
.globl _n51_wifi_core_code_fffffff00804b298
_n51_wifi_core_code_fffffff00804b298:
// 0xfffffff00804b298: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804b29c
_n51_wifi_core_code_fffffff00804b29c:
// 0xfffffff00804b29c: mov w9, #0x80
mov w9, #0x80
.globl _n51_wifi_core_code_fffffff00804b2a0
_n51_wifi_core_code_fffffff00804b2a0:
// 0xfffffff00804b2a0: movk w9, #4, lsl #16
movk w9, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b2a4
_n51_wifi_core_code_fffffff00804b2a4:
// 0xfffffff00804b2a4: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff00804b2a8
_n51_wifi_core_code_fffffff00804b2a8:
// 0xfffffff00804b2a8: b.ne #0xfffffff00804b9c8
b.ne _n51_wifi_core_code_fffffff00804b9c8
.globl _n51_wifi_core_code_fffffff00804b2ac
_n51_wifi_core_code_fffffff00804b2ac:
// 0xfffffff00804b2ac: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff00804b2b0
_n51_wifi_core_code_fffffff00804b2b0:
// 0xfffffff00804b2b0: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00804b2b4
_n51_wifi_core_code_fffffff00804b2b4:
// 0xfffffff00804b2b4: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804b2b8
_n51_wifi_core_code_fffffff00804b2b8:
// 0xfffffff00804b2b8: movk w2, #4, lsl #16
movk w2, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b2bc
_n51_wifi_core_code_fffffff00804b2bc:
// 0xfffffff00804b2bc: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff00804b2c0
_n51_wifi_core_code_fffffff00804b2c0:
// 0xfffffff00804b2c0: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff00804b2c4
_n51_wifi_core_code_fffffff00804b2c4:
// 0xfffffff00804b2c4: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b2c8
_n51_wifi_core_code_fffffff00804b2c8:
// 0xfffffff00804b2c8: mov x4, x27
mov x4, x27
.globl _n51_wifi_core_code_fffffff00804b2cc
_n51_wifi_core_code_fffffff00804b2cc:
// 0xfffffff00804b2cc: mov x5, x24
mov x5, x24
.globl _n51_wifi_core_code_fffffff00804b2d0
_n51_wifi_core_code_fffffff00804b2d0:
// 0xfffffff00804b2d0: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff00804b2d4
_n51_wifi_core_code_fffffff00804b2d4:
// 0xfffffff00804b2d4: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff00804b2d8
_n51_wifi_core_code_fffffff00804b2d8:
// 0xfffffff00804b2d8: b #0xfffffff00804b170
b _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b2dc
_n51_wifi_core_code_fffffff00804b2dc:
// 0xfffffff00804b2dc: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b2e0
_n51_wifi_core_code_fffffff00804b2e0:
// 0xfffffff00804b2e0: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b2e4
_n51_wifi_core_code_fffffff00804b2e4:
// 0xfffffff00804b2e4: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804b2e8
_n51_wifi_core_code_fffffff00804b2e8:
// 0xfffffff00804b2e8: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff00804b2ec
_n51_wifi_core_code_fffffff00804b2ec:
// 0xfffffff00804b2ec: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b2f0
_n51_wifi_core_code_fffffff00804b2f0:
// 0xfffffff00804b2f0: ldrb w9, [x9, #0x22]
ldrb w9, [x9, #0x22]
.globl _n51_wifi_core_code_fffffff00804b2f4
_n51_wifi_core_code_fffffff00804b2f4:
// 0xfffffff00804b2f4: tbz w9, #2, #0xfffffff00804b170
tbz w9, #2, _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b2f8
_n51_wifi_core_code_fffffff00804b2f8:
// 0xfffffff00804b2f8: stp x22, x8, [sp, #0x18]
stp x22, x8, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804b2fc
_n51_wifi_core_code_fffffff00804b2fc:
// 0xfffffff00804b2fc: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff00804b300
_n51_wifi_core_code_fffffff00804b300:
// 0xfffffff00804b300: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b304
_n51_wifi_core_code_fffffff00804b304:
// 0xfffffff00804b304: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b308
_n51_wifi_core_code_fffffff00804b308:
// 0xfffffff00804b308: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b30c
_n51_wifi_core_code_fffffff00804b30c:
// 0xfffffff00804b30c: mov w8, #0x2eb
mov w8, #0x2eb
.globl _n51_wifi_core_code_fffffff00804b310
_n51_wifi_core_code_fffffff00804b310:
// 0xfffffff00804b310: stp x8, x25, [sp, #8]
stp x8, x25, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b314
_n51_wifi_core_code_fffffff00804b314:
// 0xfffffff00804b314: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b318
_n51_wifi_core_code_fffffff00804b318:
// 0xfffffff00804b318: add x2, x2, #0xda9
adrp x2, L_n51_provision_string_fffffff007254da9@PAGE
add x2, x2, L_n51_provision_string_fffffff007254da9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b31c
_n51_wifi_core_code_fffffff00804b31c:
// 0xfffffff00804b31c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804b320
_n51_wifi_core_code_fffffff00804b320:
// 0xfffffff00804b320: b #0xfffffff00804b170
b _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b324
_n51_wifi_core_code_fffffff00804b324:
// 0xfffffff00804b324: cmp w24, #0x12
cmp w24, #0x12
.globl _n51_wifi_core_code_fffffff00804b328
_n51_wifi_core_code_fffffff00804b328:
// 0xfffffff00804b328: b.eq #0xfffffff00804b334
b.eq _n51_wifi_core_code_fffffff00804b334
.globl _n51_wifi_core_code_fffffff00804b32c
_n51_wifi_core_code_fffffff00804b32c:
// 0xfffffff00804b32c: cmp w24, #0x24
cmp w24, #0x24
.globl _n51_wifi_core_code_fffffff00804b330
_n51_wifi_core_code_fffffff00804b330:
// 0xfffffff00804b330: b.ne #0xfffffff00804b7a0
b.ne _n51_wifi_core_code_fffffff00804b7a0
.globl _n51_wifi_core_code_fffffff00804b334
_n51_wifi_core_code_fffffff00804b334:
// 0xfffffff00804b334: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b338
_n51_wifi_core_code_fffffff00804b338:
// 0xfffffff00804b338: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b33c
_n51_wifi_core_code_fffffff00804b33c:
// 0xfffffff00804b33c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b340
_n51_wifi_core_code_fffffff00804b340:
// 0xfffffff00804b340: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804b344
_n51_wifi_core_code_fffffff00804b344:
// 0xfffffff00804b344: b.lt #0xfffffff00804b35c
b.lt _n51_wifi_core_code_fffffff00804b35c
.globl _n51_wifi_core_code_fffffff00804b348
_n51_wifi_core_code_fffffff00804b348:
// 0xfffffff00804b348: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804b34c
_n51_wifi_core_code_fffffff00804b34c:
// 0xfffffff00804b34c: mov w9, #0x80
mov w9, #0x80
.globl _n51_wifi_core_code_fffffff00804b350
_n51_wifi_core_code_fffffff00804b350:
// 0xfffffff00804b350: movk w9, #4, lsl #16
movk w9, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b354
_n51_wifi_core_code_fffffff00804b354:
// 0xfffffff00804b354: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff00804b358
_n51_wifi_core_code_fffffff00804b358:
// 0xfffffff00804b358: b.ne #0xfffffff00804ba64
b.ne _n51_wifi_core_code_fffffff00804ba64
.globl _n51_wifi_core_code_fffffff00804b35c
_n51_wifi_core_code_fffffff00804b35c:
// 0xfffffff00804b35c: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff00804b360
_n51_wifi_core_code_fffffff00804b360:
// 0xfffffff00804b360: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00804b364
_n51_wifi_core_code_fffffff00804b364:
// 0xfffffff00804b364: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804b368
_n51_wifi_core_code_fffffff00804b368:
// 0xfffffff00804b368: movk w2, #4, lsl #16
movk w2, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b36c
_n51_wifi_core_code_fffffff00804b36c:
// 0xfffffff00804b36c: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff00804b370
_n51_wifi_core_code_fffffff00804b370:
// 0xfffffff00804b370: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff00804b374
_n51_wifi_core_code_fffffff00804b374:
// 0xfffffff00804b374: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b378
_n51_wifi_core_code_fffffff00804b378:
// 0xfffffff00804b378: mov x4, x27
mov x4, x27
.globl _n51_wifi_core_code_fffffff00804b37c
_n51_wifi_core_code_fffffff00804b37c:
// 0xfffffff00804b37c: mov x5, x24
mov x5, x24
.globl _n51_wifi_core_code_fffffff00804b380
_n51_wifi_core_code_fffffff00804b380:
// 0xfffffff00804b380: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff00804b384
_n51_wifi_core_code_fffffff00804b384:
// 0xfffffff00804b384: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff00804b388
_n51_wifi_core_code_fffffff00804b388:
// 0xfffffff00804b388: cmp w24, #0x24
cmp w24, #0x24
.globl _n51_wifi_core_code_fffffff00804b38c
_n51_wifi_core_code_fffffff00804b38c:
// 0xfffffff00804b38c: b.eq #0xfffffff00804b878
b.eq _n51_wifi_core_code_fffffff00804b878
.globl _n51_wifi_core_code_fffffff00804b390
_n51_wifi_core_code_fffffff00804b390:
// 0xfffffff00804b390: cmp w24, #0x18
cmp w24, #0x18
.globl _n51_wifi_core_code_fffffff00804b394
_n51_wifi_core_code_fffffff00804b394:
// 0xfffffff00804b394: b.eq #0xfffffff00804b92c
b.eq _n51_wifi_core_code_fffffff00804b92c
.globl _n51_wifi_core_code_fffffff00804b398
_n51_wifi_core_code_fffffff00804b398:
// 0xfffffff00804b398: cmp w24, #0x12
cmp w24, #0x12
.globl _n51_wifi_core_code_fffffff00804b39c
_n51_wifi_core_code_fffffff00804b39c:
// 0xfffffff00804b39c: b.ne #0xfffffff00804b960
b.ne _n51_wifi_core_code_fffffff00804b960
.globl _n51_wifi_core_code_fffffff00804b3a0
_n51_wifi_core_code_fffffff00804b3a0:
// 0xfffffff00804b3a0: mov w2, #0x12
mov w2, #0x12
.globl _n51_wifi_core_code_fffffff00804b3a4
_n51_wifi_core_code_fffffff00804b3a4:
// 0xfffffff00804b3a4: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff00804b3a8
_n51_wifi_core_code_fffffff00804b3a8:
// 0xfffffff00804b3a8: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804b3ac
_n51_wifi_core_code_fffffff00804b3ac:
// 0xfffffff00804b3ac: add x1, x1, #0xa28
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #281
.globl _n51_wifi_core_code_fffffff00804b3b0
_n51_wifi_core_code_fffffff00804b3b0:
// 0xfffffff00804b3b0: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804b3b4
_n51_wifi_core_code_fffffff00804b3b4:
// 0xfffffff00804b3b4: cbz w0, #0xfffffff00804b960
cbz w0, _n51_wifi_core_code_fffffff00804b960
.globl _n51_wifi_core_code_fffffff00804b3b8
_n51_wifi_core_code_fffffff00804b3b8:
// 0xfffffff00804b3b8: ldrh w8, [x27]
ldrh w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b3bc
_n51_wifi_core_code_fffffff00804b3bc:
// 0xfffffff00804b3bc: strh w8, [x20, #0x1c]
strh w8, [x20, #0x1c]
.globl _n51_wifi_core_code_fffffff00804b3c0
_n51_wifi_core_code_fffffff00804b3c0:
// 0xfffffff00804b3c0: ldrh w8, [x27, #2]
ldrh w8, [x27, #2]
.globl _n51_wifi_core_code_fffffff00804b3c4
_n51_wifi_core_code_fffffff00804b3c4:
// 0xfffffff00804b3c4: strh w8, [x20, #0x1e]
strh w8, [x20, #0x1e]
.globl _n51_wifi_core_code_fffffff00804b3c8
_n51_wifi_core_code_fffffff00804b3c8:
// 0xfffffff00804b3c8: ldrh w8, [x27, #4]
ldrh w8, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804b3cc
_n51_wifi_core_code_fffffff00804b3cc:
// 0xfffffff00804b3cc: strh w8, [x20, #0x20]
strh w8, [x20, #0x20]
.globl _n51_wifi_core_code_fffffff00804b3d0
_n51_wifi_core_code_fffffff00804b3d0:
// 0xfffffff00804b3d0: ldrh w8, [x27, #6]
ldrh w8, [x27, #6]
.globl _n51_wifi_core_code_fffffff00804b3d4
_n51_wifi_core_code_fffffff00804b3d4:
// 0xfffffff00804b3d4: strh w8, [x20, #0x22]
strh w8, [x20, #0x22]
.globl _n51_wifi_core_code_fffffff00804b3d8
_n51_wifi_core_code_fffffff00804b3d8:
// 0xfffffff00804b3d8: ldrh w8, [x27, #8]
ldrh w8, [x27, #8]
.globl _n51_wifi_core_code_fffffff00804b3dc
_n51_wifi_core_code_fffffff00804b3dc:
// 0xfffffff00804b3dc: strh w8, [x20, #0x24]
strh w8, [x20, #0x24]
.globl _n51_wifi_core_code_fffffff00804b3e0
_n51_wifi_core_code_fffffff00804b3e0:
// 0xfffffff00804b3e0: ldrh w8, [x27, #0xa]
ldrh w8, [x27, #0xa]
.globl _n51_wifi_core_code_fffffff00804b3e4
_n51_wifi_core_code_fffffff00804b3e4:
// 0xfffffff00804b3e4: strh w8, [x20, #0x26]
strh w8, [x20, #0x26]
.globl _n51_wifi_core_code_fffffff00804b3e8
_n51_wifi_core_code_fffffff00804b3e8:
// 0xfffffff00804b3e8: ldrh w8, [x27, #0xc]
ldrh w8, [x27, #0xc]
.globl _n51_wifi_core_code_fffffff00804b3ec
_n51_wifi_core_code_fffffff00804b3ec:
// 0xfffffff00804b3ec: strh w8, [x20, #0x28]
strh w8, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff00804b3f0
_n51_wifi_core_code_fffffff00804b3f0:
// 0xfffffff00804b3f0: ldrh w8, [x27, #0xe]
ldrh w8, [x27, #0xe]
.globl _n51_wifi_core_code_fffffff00804b3f4
_n51_wifi_core_code_fffffff00804b3f4:
// 0xfffffff00804b3f4: strh w8, [x20, #0x2a]
strh w8, [x20, #0x2a]
.globl _n51_wifi_core_code_fffffff00804b3f8
_n51_wifi_core_code_fffffff00804b3f8:
// 0xfffffff00804b3f8: ldrh w8, [x27, #0x10]
ldrh w8, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff00804b3fc
_n51_wifi_core_code_fffffff00804b3fc:
// 0xfffffff00804b3fc: strh w8, [x20, #0x2c]
strh w8, [x20, #0x2c]
.globl _n51_wifi_core_code_fffffff00804b400
_n51_wifi_core_code_fffffff00804b400:
// 0xfffffff00804b400: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff00804b404
_n51_wifi_core_code_fffffff00804b404:
// 0xfffffff00804b404: orr w8, w8, #2
orr w8, w8, #2
.globl _n51_wifi_core_code_fffffff00804b408
_n51_wifi_core_code_fffffff00804b408:
// 0xfffffff00804b408: b #0xfffffff00804b958
b _n51_wifi_core_code_fffffff00804b958
.globl _n51_wifi_core_code_fffffff00804b40c
_n51_wifi_core_code_fffffff00804b40c:
// 0xfffffff00804b40c: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b410
_n51_wifi_core_code_fffffff00804b410:
// 0xfffffff00804b410: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b414
_n51_wifi_core_code_fffffff00804b414:
// 0xfffffff00804b414: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b418
_n51_wifi_core_code_fffffff00804b418:
// 0xfffffff00804b418: cmp w24, #6
cmp w24, #6
.globl _n51_wifi_core_code_fffffff00804b41c
_n51_wifi_core_code_fffffff00804b41c:
// 0xfffffff00804b41c: b.ne #0xfffffff00804b5dc
b.ne _n51_wifi_core_code_fffffff00804b5dc
.globl _n51_wifi_core_code_fffffff00804b420
_n51_wifi_core_code_fffffff00804b420:
// 0xfffffff00804b420: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804b424
_n51_wifi_core_code_fffffff00804b424:
// 0xfffffff00804b424: b.lt #0xfffffff00804b43c
b.lt _n51_wifi_core_code_fffffff00804b43c
.globl _n51_wifi_core_code_fffffff00804b428
_n51_wifi_core_code_fffffff00804b428:
// 0xfffffff00804b428: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804b42c
_n51_wifi_core_code_fffffff00804b42c:
// 0xfffffff00804b42c: mov w9, #0x80
mov w9, #0x80
.globl _n51_wifi_core_code_fffffff00804b430
_n51_wifi_core_code_fffffff00804b430:
// 0xfffffff00804b430: movk w9, #4, lsl #16
movk w9, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b434
_n51_wifi_core_code_fffffff00804b434:
// 0xfffffff00804b434: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff00804b438
_n51_wifi_core_code_fffffff00804b438:
// 0xfffffff00804b438: b.ne #0xfffffff00804baec
b.ne _n51_wifi_core_code_fffffff00804baec
.globl _n51_wifi_core_code_fffffff00804b43c
_n51_wifi_core_code_fffffff00804b43c:
// 0xfffffff00804b43c: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804b440
_n51_wifi_core_code_fffffff00804b440:
// 0xfffffff00804b440: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804b444
_n51_wifi_core_code_fffffff00804b444:
// 0xfffffff00804b444: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b448
_n51_wifi_core_code_fffffff00804b448:
// 0xfffffff00804b448: mov x1, x27
mov x1, x27
.globl _n51_wifi_core_code_fffffff00804b44c
_n51_wifi_core_code_fffffff00804b44c:
// 0xfffffff00804b44c: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804b450
_n51_wifi_core_code_fffffff00804b450:
// 0xfffffff00804b450: cbz w0, #0xfffffff00804b6ac
cbz w0, _n51_wifi_core_code_fffffff00804b6ac
.globl _n51_wifi_core_code_fffffff00804b454
_n51_wifi_core_code_fffffff00804b454:
// 0xfffffff00804b454: ldrb w8, [x27]
ldrb w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b458
_n51_wifi_core_code_fffffff00804b458:
// 0xfffffff00804b458: tbnz w8, #0, #0xfffffff00804b6ac
tbnz w8, #0, _n51_wifi_core_code_fffffff00804b6ac
.globl _n51_wifi_core_code_fffffff00804b45c
_n51_wifi_core_code_fffffff00804b45c:
// 0xfffffff00804b45c: ldr w8, [x27]
ldr w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b460
_n51_wifi_core_code_fffffff00804b460:
// 0xfffffff00804b460: ldrh w9, [x27, #4]
ldrh w9, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804b464
_n51_wifi_core_code_fffffff00804b464:
// 0xfffffff00804b464: ldr x10, [sp, #0x68]
ldr x10, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff00804b468
_n51_wifi_core_code_fffffff00804b468:
// 0xfffffff00804b468: b #0xfffffff00804b5d0
b _n51_wifi_core_code_fffffff00804b5d0
.globl _n51_wifi_core_code_fffffff00804b46c
_n51_wifi_core_code_fffffff00804b46c:
// 0xfffffff00804b46c: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b470
_n51_wifi_core_code_fffffff00804b470:
// 0xfffffff00804b470: cmp w24, #6
cmp w24, #6
.globl _n51_wifi_core_code_fffffff00804b474
_n51_wifi_core_code_fffffff00804b474:
// 0xfffffff00804b474: b.ne #0xfffffff00804bc98
b.ne _n51_wifi_core_code_fffffff00804bc98
.globl _n51_wifi_core_code_fffffff00804b478
_n51_wifi_core_code_fffffff00804b478:
// 0xfffffff00804b478: cbz x0, #0xfffffff00804b4cc
cbz x0, _n51_wifi_core_code_fffffff00804b4cc
.globl _n51_wifi_core_code_fffffff00804b47c
_n51_wifi_core_code_fffffff00804b47c:
// 0xfffffff00804b47c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b480
_n51_wifi_core_code_fffffff00804b480:
// 0xfffffff00804b480: ldr x9, [x8, #0x20]
ldr x9, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804b484
_n51_wifi_core_code_fffffff00804b484:
// 0xfffffff00804b484: mov w10, #0x80
mov w10, #0x80
.globl _n51_wifi_core_code_fffffff00804b488
_n51_wifi_core_code_fffffff00804b488:
// 0xfffffff00804b488: movk w10, #4, lsl #16
movk w10, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b48c
_n51_wifi_core_code_fffffff00804b48c:
// 0xfffffff00804b48c: tst x9, x10
tst x9, x10
.globl _n51_wifi_core_code_fffffff00804b490
_n51_wifi_core_code_fffffff00804b490:
// 0xfffffff00804b490: b.eq #0xfffffff00804b4cc
b.eq _n51_wifi_core_code_fffffff00804b4cc
.globl _n51_wifi_core_code_fffffff00804b494
_n51_wifi_core_code_fffffff00804b494:
// 0xfffffff00804b494: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b498
_n51_wifi_core_code_fffffff00804b498:
// 0xfffffff00804b498: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff00804b49c
_n51_wifi_core_code_fffffff00804b49c:
// 0xfffffff00804b49c: b.ge #0xfffffff00804b9fc
b.ge _n51_wifi_core_code_fffffff00804b9fc
.globl _n51_wifi_core_code_fffffff00804b4a0
_n51_wifi_core_code_fffffff00804b4a0:
// 0xfffffff00804b4a0: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff00804b4a4
_n51_wifi_core_code_fffffff00804b4a4:
// 0xfffffff00804b4a4: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00804b4a8
_n51_wifi_core_code_fffffff00804b4a8:
// 0xfffffff00804b4a8: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804b4ac
_n51_wifi_core_code_fffffff00804b4ac:
// 0xfffffff00804b4ac: movk w2, #4, lsl #16
movk w2, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b4b0
_n51_wifi_core_code_fffffff00804b4b0:
// 0xfffffff00804b4b0: mov w5, #6
mov w5, #6
.globl _n51_wifi_core_code_fffffff00804b4b4
_n51_wifi_core_code_fffffff00804b4b4:
// 0xfffffff00804b4b4: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff00804b4b8
_n51_wifi_core_code_fffffff00804b4b8:
// 0xfffffff00804b4b8: adrp x3, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff00804b4bc
_n51_wifi_core_code_fffffff00804b4bc:
// 0xfffffff00804b4bc: add x3, x3, #0x73b
adrp x3, L_n51_provision_string_fffffff0071c973b@PAGE
add x3, x3, L_n51_provision_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b4c0
_n51_wifi_core_code_fffffff00804b4c0:
// 0xfffffff00804b4c0: mov x4, x27
mov x4, x27
.globl _n51_wifi_core_code_fffffff00804b4c4
_n51_wifi_core_code_fffffff00804b4c4:
// 0xfffffff00804b4c4: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff00804b4c8
_n51_wifi_core_code_fffffff00804b4c8:
// 0xfffffff00804b4c8: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff00804b4cc
_n51_wifi_core_code_fffffff00804b4cc:
// 0xfffffff00804b4cc: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff00804b4d0
_n51_wifi_core_code_fffffff00804b4d0:
// 0xfffffff00804b4d0: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff00804b4d4
_n51_wifi_core_code_fffffff00804b4d4:
// 0xfffffff00804b4d4: bl #0xfffffff007be2958
bl __ZN6OSData9withBytesEPKvj
.globl _n51_wifi_core_code_fffffff00804b4d8
_n51_wifi_core_code_fffffff00804b4d8:
// 0xfffffff00804b4d8: cbz x0, #0xfffffff00804b678
cbz x0, _n51_wifi_core_code_fffffff00804b678
.globl _n51_wifi_core_code_fffffff00804b4dc
_n51_wifi_core_code_fffffff00804b4dc:
// 0xfffffff00804b4dc: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff00804b4e0
_n51_wifi_core_code_fffffff00804b4e0:
// 0xfffffff00804b4e0: ldur x8, [x29, #-0x58]
ldur x8, [x29, #-0x58]
.globl _n51_wifi_core_code_fffffff00804b4e4
_n51_wifi_core_code_fffffff00804b4e4:
// 0xfffffff00804b4e4: ldr x0, [x8, #0x28]
ldr x0, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804b4e8
_n51_wifi_core_code_fffffff00804b4e8:
// 0xfffffff00804b4e8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804b4ec
_n51_wifi_core_code_fffffff00804b4ec:
// 0xfffffff00804b4ec: ldr x8, [x8, #0xc0]
ldr x8, [x8, #200]
.globl _n51_wifi_core_code_fffffff00804b4f0
_n51_wifi_core_code_fffffff00804b4f0:
// 0xfffffff00804b4f0: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b4f4
_n51_wifi_core_code_fffffff00804b4f4:
// 0xfffffff00804b4f4: add x1, x1, #0x942
adrp x1, L_n51_provision_string_fffffff007254942@PAGE
add x1, x1, L_n51_provision_string_fffffff007254942@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b4f8
_n51_wifi_core_code_fffffff00804b4f8:
// 0xfffffff00804b4f8: mov x2, x24
mov x2, x24
.globl _n51_wifi_core_code_fffffff00804b4fc
_n51_wifi_core_code_fffffff00804b4fc:
// 0xfffffff00804b4fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804b500
_n51_wifi_core_code_fffffff00804b500:
// 0xfffffff00804b500: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff00804b504
_n51_wifi_core_code_fffffff00804b504:
// 0xfffffff00804b504: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00804b508
_n51_wifi_core_code_fffffff00804b508:
// 0xfffffff00804b508: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff00804b50c
_n51_wifi_core_code_fffffff00804b50c:
// 0xfffffff00804b50c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804b510
_n51_wifi_core_code_fffffff00804b510:
// 0xfffffff00804b510: b #0xfffffff00804b170
b _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b514
_n51_wifi_core_code_fffffff00804b514:
// 0xfffffff00804b514: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b518
_n51_wifi_core_code_fffffff00804b518:
// 0xfffffff00804b518: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b51c
_n51_wifi_core_code_fffffff00804b51c:
// 0xfffffff00804b51c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b520
_n51_wifi_core_code_fffffff00804b520:
// 0xfffffff00804b520: cmp w24, #6
cmp w24, #6
.globl _n51_wifi_core_code_fffffff00804b524
_n51_wifi_core_code_fffffff00804b524:
// 0xfffffff00804b524: b.ne #0xfffffff00804b610
b.ne _n51_wifi_core_code_fffffff00804b610
.globl _n51_wifi_core_code_fffffff00804b528
_n51_wifi_core_code_fffffff00804b528:
// 0xfffffff00804b528: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804b52c
_n51_wifi_core_code_fffffff00804b52c:
// 0xfffffff00804b52c: b.lt #0xfffffff00804b544
b.lt _n51_wifi_core_code_fffffff00804b544
.globl _n51_wifi_core_code_fffffff00804b530
_n51_wifi_core_code_fffffff00804b530:
// 0xfffffff00804b530: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804b534
_n51_wifi_core_code_fffffff00804b534:
// 0xfffffff00804b534: mov w9, #0x80
mov w9, #0x80
.globl _n51_wifi_core_code_fffffff00804b538
_n51_wifi_core_code_fffffff00804b538:
// 0xfffffff00804b538: movk w9, #4, lsl #16
movk w9, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b53c
_n51_wifi_core_code_fffffff00804b53c:
// 0xfffffff00804b53c: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff00804b540
_n51_wifi_core_code_fffffff00804b540:
// 0xfffffff00804b540: b.ne #0xfffffff00804ba98
b.ne _n51_wifi_core_code_fffffff00804ba98
.globl _n51_wifi_core_code_fffffff00804b544
_n51_wifi_core_code_fffffff00804b544:
// 0xfffffff00804b544: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804b548
_n51_wifi_core_code_fffffff00804b548:
// 0xfffffff00804b548: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804b54c
_n51_wifi_core_code_fffffff00804b54c:
// 0xfffffff00804b54c: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b550
_n51_wifi_core_code_fffffff00804b550:
// 0xfffffff00804b550: mov x1, x27
mov x1, x27
.globl _n51_wifi_core_code_fffffff00804b554
_n51_wifi_core_code_fffffff00804b554:
// 0xfffffff00804b554: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804b558
_n51_wifi_core_code_fffffff00804b558:
// 0xfffffff00804b558: cbz w0, #0xfffffff00804b6e4
cbz w0, _n51_wifi_core_code_fffffff00804b6e4
.globl _n51_wifi_core_code_fffffff00804b55c
_n51_wifi_core_code_fffffff00804b55c:
// 0xfffffff00804b55c: ldrb w8, [x27]
ldrb w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b560
_n51_wifi_core_code_fffffff00804b560:
// 0xfffffff00804b560: tbnz w8, #0, #0xfffffff00804b6e4
tbnz w8, #0, _n51_wifi_core_code_fffffff00804b6e4
.globl _n51_wifi_core_code_fffffff00804b564
_n51_wifi_core_code_fffffff00804b564:
// 0xfffffff00804b564: ldr w8, [x27]
ldr w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b568
_n51_wifi_core_code_fffffff00804b568:
// 0xfffffff00804b568: ldrh w9, [x27, #4]
ldrh w9, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804b56c
_n51_wifi_core_code_fffffff00804b56c:
// 0xfffffff00804b56c: ldr x10, [sp, #0x60]
ldr x10, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804b570
_n51_wifi_core_code_fffffff00804b570:
// 0xfffffff00804b570: b #0xfffffff00804b5d0
b _n51_wifi_core_code_fffffff00804b5d0
.globl _n51_wifi_core_code_fffffff00804b574
_n51_wifi_core_code_fffffff00804b574:
// 0xfffffff00804b574: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b578
_n51_wifi_core_code_fffffff00804b578:
// 0xfffffff00804b578: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b57c
_n51_wifi_core_code_fffffff00804b57c:
// 0xfffffff00804b57c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b580
_n51_wifi_core_code_fffffff00804b580:
// 0xfffffff00804b580: cmp w24, #6
cmp w24, #6
.globl _n51_wifi_core_code_fffffff00804b584
_n51_wifi_core_code_fffffff00804b584:
// 0xfffffff00804b584: b.ne #0xfffffff00804b644
b.ne _n51_wifi_core_code_fffffff00804b644
.globl _n51_wifi_core_code_fffffff00804b588
_n51_wifi_core_code_fffffff00804b588:
// 0xfffffff00804b588: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804b58c
_n51_wifi_core_code_fffffff00804b58c:
// 0xfffffff00804b58c: b.lt #0xfffffff00804b5a4
b.lt _n51_wifi_core_code_fffffff00804b5a4
.globl _n51_wifi_core_code_fffffff00804b590
_n51_wifi_core_code_fffffff00804b590:
// 0xfffffff00804b590: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00804b594
_n51_wifi_core_code_fffffff00804b594:
// 0xfffffff00804b594: mov w9, #0x80
mov w9, #0x80
.globl _n51_wifi_core_code_fffffff00804b598
_n51_wifi_core_code_fffffff00804b598:
// 0xfffffff00804b598: movk w9, #4, lsl #16
movk w9, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b59c
_n51_wifi_core_code_fffffff00804b59c:
// 0xfffffff00804b59c: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff00804b5a0
_n51_wifi_core_code_fffffff00804b5a0:
// 0xfffffff00804b5a0: b.ne #0xfffffff00804bb40
b.ne _n51_wifi_core_code_fffffff00804bb40
.globl _n51_wifi_core_code_fffffff00804b5a4
_n51_wifi_core_code_fffffff00804b5a4:
// 0xfffffff00804b5a4: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff00804b5a8
_n51_wifi_core_code_fffffff00804b5a8:
// 0xfffffff00804b5a8: adrp x0, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804b5ac
_n51_wifi_core_code_fffffff00804b5ac:
// 0xfffffff00804b5ac: add x0, x0, #0x90f
adrp x0, L_n51_provision_constants@PAGE
add x0, x0, L_n51_provision_constants@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b5b0
_n51_wifi_core_code_fffffff00804b5b0:
// 0xfffffff00804b5b0: mov x1, x27
mov x1, x27
.globl _n51_wifi_core_code_fffffff00804b5b4
_n51_wifi_core_code_fffffff00804b5b4:
// 0xfffffff00804b5b4: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804b5b8
_n51_wifi_core_code_fffffff00804b5b8:
// 0xfffffff00804b5b8: cbz w0, #0xfffffff00804b71c
cbz w0, _n51_wifi_core_code_fffffff00804b71c
.globl _n51_wifi_core_code_fffffff00804b5bc
_n51_wifi_core_code_fffffff00804b5bc:
// 0xfffffff00804b5bc: ldrb w8, [x27]
ldrb w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b5c0
_n51_wifi_core_code_fffffff00804b5c0:
// 0xfffffff00804b5c0: tbnz w8, #0, #0xfffffff00804b71c
tbnz w8, #0, _n51_wifi_core_code_fffffff00804b71c
.globl _n51_wifi_core_code_fffffff00804b5c4
_n51_wifi_core_code_fffffff00804b5c4:
// 0xfffffff00804b5c4: ldr w8, [x27]
ldr w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b5c8
_n51_wifi_core_code_fffffff00804b5c8:
// 0xfffffff00804b5c8: ldrh w9, [x27, #4]
ldrh w9, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804b5cc
_n51_wifi_core_code_fffffff00804b5cc:
// 0xfffffff00804b5cc: ldur x10, [x29, #-0x60]
ldur x10, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff00804b5d0
_n51_wifi_core_code_fffffff00804b5d0:
// 0xfffffff00804b5d0: strh w9, [x10, #4]
strh w9, [x10, #4]
.globl _n51_wifi_core_code_fffffff00804b5d4
_n51_wifi_core_code_fffffff00804b5d4:
// 0xfffffff00804b5d4: str w8, [x10]
str w8, [x10]
.globl _n51_wifi_core_code_fffffff00804b5d8
_n51_wifi_core_code_fffffff00804b5d8:
// 0xfffffff00804b5d8: b #0xfffffff00804b170
b _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b5dc
_n51_wifi_core_code_fffffff00804b5dc:
// 0xfffffff00804b5dc: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00804b5e0
_n51_wifi_core_code_fffffff00804b5e0:
// 0xfffffff00804b5e0: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b5e4
_n51_wifi_core_code_fffffff00804b5e4:
// 0xfffffff00804b5e4: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff00804b5e8
_n51_wifi_core_code_fffffff00804b5e8:
// 0xfffffff00804b5e8: stp x24, x8, [sp, #0x20]
stp x24, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804b5ec
_n51_wifi_core_code_fffffff00804b5ec:
// 0xfffffff00804b5ec: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b5f0
_n51_wifi_core_code_fffffff00804b5f0:
// 0xfffffff00804b5f0: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b5f4
_n51_wifi_core_code_fffffff00804b5f4:
// 0xfffffff00804b5f4: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b5f8
_n51_wifi_core_code_fffffff00804b5f8:
// 0xfffffff00804b5f8: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b5fc
_n51_wifi_core_code_fffffff00804b5fc:
// 0xfffffff00804b5fc: mov w8, #0x259
mov w8, #0x259
.globl _n51_wifi_core_code_fffffff00804b600
_n51_wifi_core_code_fffffff00804b600:
// 0xfffffff00804b600: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b604
_n51_wifi_core_code_fffffff00804b604:
// 0xfffffff00804b604: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b608
_n51_wifi_core_code_fffffff00804b608:
// 0xfffffff00804b608: add x1, x1, #0xa28
adrp x1, L_n51_provision_string_fffffff007254a28@PAGE
add x1, x1, L_n51_provision_string_fffffff007254a28@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b60c
_n51_wifi_core_code_fffffff00804b60c:
// 0xfffffff00804b60c: b #0xfffffff00804b750
b _n51_wifi_core_code_fffffff00804b750
.globl _n51_wifi_core_code_fffffff00804b610
_n51_wifi_core_code_fffffff00804b610:
// 0xfffffff00804b610: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00804b614
_n51_wifi_core_code_fffffff00804b614:
// 0xfffffff00804b614: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b618
_n51_wifi_core_code_fffffff00804b618:
// 0xfffffff00804b618: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff00804b61c
_n51_wifi_core_code_fffffff00804b61c:
// 0xfffffff00804b61c: stp x24, x8, [sp, #0x20]
stp x24, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804b620
_n51_wifi_core_code_fffffff00804b620:
// 0xfffffff00804b620: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b624
_n51_wifi_core_code_fffffff00804b624:
// 0xfffffff00804b624: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b628
_n51_wifi_core_code_fffffff00804b628:
// 0xfffffff00804b628: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b62c
_n51_wifi_core_code_fffffff00804b62c:
// 0xfffffff00804b62c: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b630
_n51_wifi_core_code_fffffff00804b630:
// 0xfffffff00804b630: mov w8, #0x26e
mov w8, #0x26e
.globl _n51_wifi_core_code_fffffff00804b634
_n51_wifi_core_code_fffffff00804b634:
// 0xfffffff00804b634: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b638
_n51_wifi_core_code_fffffff00804b638:
// 0xfffffff00804b638: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b63c
_n51_wifi_core_code_fffffff00804b63c:
// 0xfffffff00804b63c: add x1, x1, #0xafc
adrp x1, L_n51_provision_string_fffffff007254afc@PAGE
add x1, x1, L_n51_provision_string_fffffff007254afc@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b640
_n51_wifi_core_code_fffffff00804b640:
// 0xfffffff00804b640: b #0xfffffff00804b750
b _n51_wifi_core_code_fffffff00804b750
.globl _n51_wifi_core_code_fffffff00804b644
_n51_wifi_core_code_fffffff00804b644:
// 0xfffffff00804b644: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00804b648
_n51_wifi_core_code_fffffff00804b648:
// 0xfffffff00804b648: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b64c
_n51_wifi_core_code_fffffff00804b64c:
// 0xfffffff00804b64c: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff00804b650
_n51_wifi_core_code_fffffff00804b650:
// 0xfffffff00804b650: stp x24, x8, [sp, #0x20]
stp x24, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804b654
_n51_wifi_core_code_fffffff00804b654:
// 0xfffffff00804b654: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b658
_n51_wifi_core_code_fffffff00804b658:
// 0xfffffff00804b658: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b65c
_n51_wifi_core_code_fffffff00804b65c:
// 0xfffffff00804b65c: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b660
_n51_wifi_core_code_fffffff00804b660:
// 0xfffffff00804b660: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b664
_n51_wifi_core_code_fffffff00804b664:
// 0xfffffff00804b664: mov w8, #0x245
mov w8, #0x245
.globl _n51_wifi_core_code_fffffff00804b668
_n51_wifi_core_code_fffffff00804b668:
// 0xfffffff00804b668: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b66c
_n51_wifi_core_code_fffffff00804b66c:
// 0xfffffff00804b66c: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b670
_n51_wifi_core_code_fffffff00804b670:
// 0xfffffff00804b670: add x1, x1, #0x951
adrp x1, L_n51_provision_string_fffffff007254951@PAGE
add x1, x1, L_n51_provision_string_fffffff007254951@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b674
_n51_wifi_core_code_fffffff00804b674:
// 0xfffffff00804b674: b #0xfffffff00804b750
b _n51_wifi_core_code_fffffff00804b750
.globl _n51_wifi_core_code_fffffff00804b678
_n51_wifi_core_code_fffffff00804b678:
// 0xfffffff00804b678: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b67c
_n51_wifi_core_code_fffffff00804b67c:
// 0xfffffff00804b67c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b680
_n51_wifi_core_code_fffffff00804b680:
// 0xfffffff00804b680: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b684
_n51_wifi_core_code_fffffff00804b684:
// 0xfffffff00804b684: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804b688
_n51_wifi_core_code_fffffff00804b688:
// 0xfffffff00804b688: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b68c
_n51_wifi_core_code_fffffff00804b68c:
// 0xfffffff00804b68c: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b690
_n51_wifi_core_code_fffffff00804b690:
// 0xfffffff00804b690: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b694
_n51_wifi_core_code_fffffff00804b694:
// 0xfffffff00804b694: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b698
_n51_wifi_core_code_fffffff00804b698:
// 0xfffffff00804b698: mov w8, #0x23a
mov w8, #0x23a
.globl _n51_wifi_core_code_fffffff00804b69c
_n51_wifi_core_code_fffffff00804b69c:
// 0xfffffff00804b69c: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b6a0
_n51_wifi_core_code_fffffff00804b6a0:
// 0xfffffff00804b6a0: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b6a4
_n51_wifi_core_code_fffffff00804b6a4:
// 0xfffffff00804b6a4: add x1, x1, #0x92f
adrp x1, L_n51_provision_string_fffffff00725492f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725492f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b6a8
_n51_wifi_core_code_fffffff00804b6a8:
// 0xfffffff00804b6a8: b #0xfffffff00804b750
b _n51_wifi_core_code_fffffff00804b750
.globl _n51_wifi_core_code_fffffff00804b6ac
_n51_wifi_core_code_fffffff00804b6ac:
// 0xfffffff00804b6ac: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b6b0
_n51_wifi_core_code_fffffff00804b6b0:
// 0xfffffff00804b6b0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b6b4
_n51_wifi_core_code_fffffff00804b6b4:
// 0xfffffff00804b6b4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b6b8
_n51_wifi_core_code_fffffff00804b6b8:
// 0xfffffff00804b6b8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804b6bc
_n51_wifi_core_code_fffffff00804b6bc:
// 0xfffffff00804b6bc: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b6c0
_n51_wifi_core_code_fffffff00804b6c0:
// 0xfffffff00804b6c0: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b6c4
_n51_wifi_core_code_fffffff00804b6c4:
// 0xfffffff00804b6c4: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b6c8
_n51_wifi_core_code_fffffff00804b6c8:
// 0xfffffff00804b6c8: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b6cc
_n51_wifi_core_code_fffffff00804b6cc:
// 0xfffffff00804b6cc: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b6d0
_n51_wifi_core_code_fffffff00804b6d0:
// 0xfffffff00804b6d0: mov w8, #0x267
mov w8, #0x267
.globl _n51_wifi_core_code_fffffff00804b6d4
_n51_wifi_core_code_fffffff00804b6d4:
// 0xfffffff00804b6d4: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b6d8
_n51_wifi_core_code_fffffff00804b6d8:
// 0xfffffff00804b6d8: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b6dc
_n51_wifi_core_code_fffffff00804b6dc:
// 0xfffffff00804b6dc: add x1, x1, #0xabf
adrp x1, L_n51_provision_string_fffffff007254abf@PAGE
add x1, x1, L_n51_provision_string_fffffff007254abf@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b6e0
_n51_wifi_core_code_fffffff00804b6e0:
// 0xfffffff00804b6e0: b #0xfffffff00804b750
b _n51_wifi_core_code_fffffff00804b750
.globl _n51_wifi_core_code_fffffff00804b6e4
_n51_wifi_core_code_fffffff00804b6e4:
// 0xfffffff00804b6e4: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b6e8
_n51_wifi_core_code_fffffff00804b6e8:
// 0xfffffff00804b6e8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b6ec
_n51_wifi_core_code_fffffff00804b6ec:
// 0xfffffff00804b6ec: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b6f0
_n51_wifi_core_code_fffffff00804b6f0:
// 0xfffffff00804b6f0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804b6f4
_n51_wifi_core_code_fffffff00804b6f4:
// 0xfffffff00804b6f4: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b6f8
_n51_wifi_core_code_fffffff00804b6f8:
// 0xfffffff00804b6f8: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b6fc
_n51_wifi_core_code_fffffff00804b6fc:
// 0xfffffff00804b6fc: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b700
_n51_wifi_core_code_fffffff00804b700:
// 0xfffffff00804b700: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b704
_n51_wifi_core_code_fffffff00804b704:
// 0xfffffff00804b704: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b708
_n51_wifi_core_code_fffffff00804b708:
// 0xfffffff00804b708: mov w8, #0x27c
mov w8, #0x27c
.globl _n51_wifi_core_code_fffffff00804b70c
_n51_wifi_core_code_fffffff00804b70c:
// 0xfffffff00804b70c: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b710
_n51_wifi_core_code_fffffff00804b710:
// 0xfffffff00804b710: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b714
_n51_wifi_core_code_fffffff00804b714:
// 0xfffffff00804b714: add x1, x1, #0xb9f
adrp x1, L_n51_provision_string_fffffff007254b9f@PAGE
add x1, x1, L_n51_provision_string_fffffff007254b9f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b718
_n51_wifi_core_code_fffffff00804b718:
// 0xfffffff00804b718: b #0xfffffff00804b750
b _n51_wifi_core_code_fffffff00804b750
.globl _n51_wifi_core_code_fffffff00804b71c
_n51_wifi_core_code_fffffff00804b71c:
// 0xfffffff00804b71c: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b720
_n51_wifi_core_code_fffffff00804b720:
// 0xfffffff00804b720: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b724
_n51_wifi_core_code_fffffff00804b724:
// 0xfffffff00804b724: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b728
_n51_wifi_core_code_fffffff00804b728:
// 0xfffffff00804b728: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804b72c
_n51_wifi_core_code_fffffff00804b72c:
// 0xfffffff00804b72c: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b730
_n51_wifi_core_code_fffffff00804b730:
// 0xfffffff00804b730: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b734
_n51_wifi_core_code_fffffff00804b734:
// 0xfffffff00804b734: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b738
_n51_wifi_core_code_fffffff00804b738:
// 0xfffffff00804b738: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b73c
_n51_wifi_core_code_fffffff00804b73c:
// 0xfffffff00804b73c: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b740
_n51_wifi_core_code_fffffff00804b740:
// 0xfffffff00804b740: mov w8, #0x252
mov w8, #0x252
.globl _n51_wifi_core_code_fffffff00804b744
_n51_wifi_core_code_fffffff00804b744:
// 0xfffffff00804b744: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b748
_n51_wifi_core_code_fffffff00804b748:
// 0xfffffff00804b748: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b74c
_n51_wifi_core_code_fffffff00804b74c:
// 0xfffffff00804b74c: add x1, x1, #0x9ea
adrp x1, L_n51_provision_string_fffffff0072549ea@PAGE
add x1, x1, L_n51_provision_string_fffffff0072549ea@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b750
_n51_wifi_core_code_fffffff00804b750:
// 0xfffffff00804b750: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804b754
_n51_wifi_core_code_fffffff00804b754:
// 0xfffffff00804b754: b #0xfffffff00804b170
b _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b758
_n51_wifi_core_code_fffffff00804b758:
// 0xfffffff00804b758: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b75c
_n51_wifi_core_code_fffffff00804b75c:
// 0xfffffff00804b75c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b760
_n51_wifi_core_code_fffffff00804b760:
// 0xfffffff00804b760: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b764
_n51_wifi_core_code_fffffff00804b764:
// 0xfffffff00804b764: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff00804b768
_n51_wifi_core_code_fffffff00804b768:
// 0xfffffff00804b768: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b76c
_n51_wifi_core_code_fffffff00804b76c:
// 0xfffffff00804b76c: mov w8, #0xc
mov w8, #0xc
.globl _n51_wifi_core_code_fffffff00804b770
_n51_wifi_core_code_fffffff00804b770:
// 0xfffffff00804b770: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804b774
_n51_wifi_core_code_fffffff00804b774:
// 0xfffffff00804b774: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff00804b778
_n51_wifi_core_code_fffffff00804b778:
// 0xfffffff00804b778: stp x24, x8, [sp, #0x20]
stp x24, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804b77c
_n51_wifi_core_code_fffffff00804b77c:
// 0xfffffff00804b77c: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b780
_n51_wifi_core_code_fffffff00804b780:
// 0xfffffff00804b780: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b784
_n51_wifi_core_code_fffffff00804b784:
// 0xfffffff00804b784: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b788
_n51_wifi_core_code_fffffff00804b788:
// 0xfffffff00804b788: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b78c
_n51_wifi_core_code_fffffff00804b78c:
// 0xfffffff00804b78c: mov w8, #0x283
mov w8, #0x283
.globl _n51_wifi_core_code_fffffff00804b790
_n51_wifi_core_code_fffffff00804b790:
// 0xfffffff00804b790: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b794
_n51_wifi_core_code_fffffff00804b794:
// 0xfffffff00804b794: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b798
_n51_wifi_core_code_fffffff00804b798:
// 0xfffffff00804b798: add x1, x1, #0xbe2
adrp x1, L_n51_provision_string_fffffff007254be2@PAGE
add x1, x1, L_n51_provision_string_fffffff007254be2@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b79c
_n51_wifi_core_code_fffffff00804b79c:
// 0xfffffff00804b79c: b #0xfffffff00804b7e4
b _n51_wifi_core_code_fffffff00804b7e4
.globl _n51_wifi_core_code_fffffff00804b7a0
_n51_wifi_core_code_fffffff00804b7a0:
// 0xfffffff00804b7a0: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b7a4
_n51_wifi_core_code_fffffff00804b7a4:
// 0xfffffff00804b7a4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b7a8
_n51_wifi_core_code_fffffff00804b7a8:
// 0xfffffff00804b7a8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b7ac
_n51_wifi_core_code_fffffff00804b7ac:
// 0xfffffff00804b7ac: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff00804b7b0
_n51_wifi_core_code_fffffff00804b7b0:
// 0xfffffff00804b7b0: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b7b4
_n51_wifi_core_code_fffffff00804b7b4:
// 0xfffffff00804b7b4: mov w8, #0x24
mov w8, #0x24
.globl _n51_wifi_core_code_fffffff00804b7b8
_n51_wifi_core_code_fffffff00804b7b8:
// 0xfffffff00804b7b8: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804b7bc
_n51_wifi_core_code_fffffff00804b7bc:
// 0xfffffff00804b7bc: mov w8, #0x12
mov w8, #0x12
.globl _n51_wifi_core_code_fffffff00804b7c0
_n51_wifi_core_code_fffffff00804b7c0:
// 0xfffffff00804b7c0: stp x24, x8, [sp, #0x20]
stp x24, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804b7c4
_n51_wifi_core_code_fffffff00804b7c4:
// 0xfffffff00804b7c4: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b7c8
_n51_wifi_core_code_fffffff00804b7c8:
// 0xfffffff00804b7c8: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b7cc
_n51_wifi_core_code_fffffff00804b7cc:
// 0xfffffff00804b7cc: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b7d0
_n51_wifi_core_code_fffffff00804b7d0:
// 0xfffffff00804b7d0: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b7d4
_n51_wifi_core_code_fffffff00804b7d4:
// 0xfffffff00804b7d4: mov w8, #0x2b0
mov w8, #0x2b0
.globl _n51_wifi_core_code_fffffff00804b7d8
_n51_wifi_core_code_fffffff00804b7d8:
// 0xfffffff00804b7d8: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b7dc
_n51_wifi_core_code_fffffff00804b7dc:
// 0xfffffff00804b7dc: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b7e0
_n51_wifi_core_code_fffffff00804b7e0:
// 0xfffffff00804b7e0: add x1, x1, #0xce2
adrp x1, L_n51_provision_string_fffffff007254ce2@PAGE
add x1, x1, L_n51_provision_string_fffffff007254ce2@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b7e4
_n51_wifi_core_code_fffffff00804b7e4:
// 0xfffffff00804b7e4: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff00804b7e8
_n51_wifi_core_code_fffffff00804b7e8:
// 0xfffffff00804b7e8: b #0xfffffff00804b170
b _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b7ec
_n51_wifi_core_code_fffffff00804b7ec:
// 0xfffffff00804b7ec: mov w2, #0xc
mov w2, #0xc
.globl _n51_wifi_core_code_fffffff00804b7f0
_n51_wifi_core_code_fffffff00804b7f0:
// 0xfffffff00804b7f0: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff00804b7f4
_n51_wifi_core_code_fffffff00804b7f4:
// 0xfffffff00804b7f4: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804b7f8
_n51_wifi_core_code_fffffff00804b7f8:
// 0xfffffff00804b7f8: add x1, x1, #0xaac
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #413
.globl _n51_wifi_core_code_fffffff00804b7fc
_n51_wifi_core_code_fffffff00804b7fc:
// 0xfffffff00804b7fc: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804b800
_n51_wifi_core_code_fffffff00804b800:
// 0xfffffff00804b800: cbz w0, #0xfffffff00804b840
cbz w0, _n51_wifi_core_code_fffffff00804b840
.globl _n51_wifi_core_code_fffffff00804b804
_n51_wifi_core_code_fffffff00804b804:
// 0xfffffff00804b804: ldrh w8, [x27]
ldrh w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b808
_n51_wifi_core_code_fffffff00804b808:
// 0xfffffff00804b808: strh w8, [x20, #0x46]
strh w8, [x20, #0x46]
.globl _n51_wifi_core_code_fffffff00804b80c
_n51_wifi_core_code_fffffff00804b80c:
// 0xfffffff00804b80c: ldrh w8, [x27, #2]
ldrh w8, [x27, #2]
.globl _n51_wifi_core_code_fffffff00804b810
_n51_wifi_core_code_fffffff00804b810:
// 0xfffffff00804b810: strh w8, [x20, #0x48]
strh w8, [x20, #0x48]
.globl _n51_wifi_core_code_fffffff00804b814
_n51_wifi_core_code_fffffff00804b814:
// 0xfffffff00804b814: ldrh w8, [x27, #4]
ldrh w8, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804b818
_n51_wifi_core_code_fffffff00804b818:
// 0xfffffff00804b818: strh w8, [x20, #0x4a]
strh w8, [x20, #0x4a]
.globl _n51_wifi_core_code_fffffff00804b81c
_n51_wifi_core_code_fffffff00804b81c:
// 0xfffffff00804b81c: ldrh w8, [x27, #6]
ldrh w8, [x27, #6]
.globl _n51_wifi_core_code_fffffff00804b820
_n51_wifi_core_code_fffffff00804b820:
// 0xfffffff00804b820: strh w8, [x20, #0x4c]
strh w8, [x20, #0x4c]
.globl _n51_wifi_core_code_fffffff00804b824
_n51_wifi_core_code_fffffff00804b824:
// 0xfffffff00804b824: ldrh w8, [x27, #8]
ldrh w8, [x27, #8]
.globl _n51_wifi_core_code_fffffff00804b828
_n51_wifi_core_code_fffffff00804b828:
// 0xfffffff00804b828: strh w8, [x20, #0x4e]
strh w8, [x20, #0x4e]
.globl _n51_wifi_core_code_fffffff00804b82c
_n51_wifi_core_code_fffffff00804b82c:
// 0xfffffff00804b82c: ldrh w8, [x27, #0xa]
ldrh w8, [x27, #0xa]
.globl _n51_wifi_core_code_fffffff00804b830
_n51_wifi_core_code_fffffff00804b830:
// 0xfffffff00804b830: strh w8, [x20, #0x50]
strh w8, [x20, #0x50]
.globl _n51_wifi_core_code_fffffff00804b834
_n51_wifi_core_code_fffffff00804b834:
// 0xfffffff00804b834: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff00804b838
_n51_wifi_core_code_fffffff00804b838:
// 0xfffffff00804b838: orr w8, w8, #8
orr w8, w8, #8
.globl _n51_wifi_core_code_fffffff00804b83c
_n51_wifi_core_code_fffffff00804b83c:
// 0xfffffff00804b83c: b #0xfffffff00804b958
b _n51_wifi_core_code_fffffff00804b958
.globl _n51_wifi_core_code_fffffff00804b840
_n51_wifi_core_code_fffffff00804b840:
// 0xfffffff00804b840: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b844
_n51_wifi_core_code_fffffff00804b844:
// 0xfffffff00804b844: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b848
_n51_wifi_core_code_fffffff00804b848:
// 0xfffffff00804b848: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b84c
_n51_wifi_core_code_fffffff00804b84c:
// 0xfffffff00804b84c: cmp w8, #3
cmp w8, #3
.globl _n51_wifi_core_code_fffffff00804b850
_n51_wifi_core_code_fffffff00804b850:
// 0xfffffff00804b850: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b854
_n51_wifi_core_code_fffffff00804b854:
// 0xfffffff00804b854: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b858
_n51_wifi_core_code_fffffff00804b858:
// 0xfffffff00804b858: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b85c
_n51_wifi_core_code_fffffff00804b85c:
// 0xfffffff00804b85c: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b860
_n51_wifi_core_code_fffffff00804b860:
// 0xfffffff00804b860: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b864
_n51_wifi_core_code_fffffff00804b864:
// 0xfffffff00804b864: mov w8, #0x2a0
mov w8, #0x2a0
.globl _n51_wifi_core_code_fffffff00804b868
_n51_wifi_core_code_fffffff00804b868:
// 0xfffffff00804b868: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b86c
_n51_wifi_core_code_fffffff00804b86c:
// 0xfffffff00804b86c: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b870
_n51_wifi_core_code_fffffff00804b870:
// 0xfffffff00804b870: add x1, x1, #0xc70
adrp x1, L_n51_provision_string_fffffff007254c70@PAGE
add x1, x1, L_n51_provision_string_fffffff007254c70@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b874
_n51_wifi_core_code_fffffff00804b874:
// 0xfffffff00804b874: b #0xfffffff00804b994
b _n51_wifi_core_code_fffffff00804b994
.globl _n51_wifi_core_code_fffffff00804b878
_n51_wifi_core_code_fffffff00804b878:
// 0xfffffff00804b878: mov w2, #0x24
mov w2, #0x24
.globl _n51_wifi_core_code_fffffff00804b87c
_n51_wifi_core_code_fffffff00804b87c:
// 0xfffffff00804b87c: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff00804b880
_n51_wifi_core_code_fffffff00804b880:
// 0xfffffff00804b880: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804b884
_n51_wifi_core_code_fffffff00804b884:
// 0xfffffff00804b884: add x1, x1, #0xa40
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #305
.globl _n51_wifi_core_code_fffffff00804b888
_n51_wifi_core_code_fffffff00804b888:
// 0xfffffff00804b888: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804b88c
_n51_wifi_core_code_fffffff00804b88c:
// 0xfffffff00804b88c: cbz w0, #0xfffffff00804b960
cbz w0, _n51_wifi_core_code_fffffff00804b960
.globl _n51_wifi_core_code_fffffff00804b890
_n51_wifi_core_code_fffffff00804b890:
// 0xfffffff00804b890: ldrh w8, [x27]
ldrh w8, [x27]
.globl _n51_wifi_core_code_fffffff00804b894
_n51_wifi_core_code_fffffff00804b894:
// 0xfffffff00804b894: strh w8, [x20, #0x52]
strh w8, [x20, #0x52]
.globl _n51_wifi_core_code_fffffff00804b898
_n51_wifi_core_code_fffffff00804b898:
// 0xfffffff00804b898: ldrh w8, [x27, #2]
ldrh w8, [x27, #2]
.globl _n51_wifi_core_code_fffffff00804b89c
_n51_wifi_core_code_fffffff00804b89c:
// 0xfffffff00804b89c: strh w8, [x20, #0x54]
strh w8, [x20, #0x54]
.globl _n51_wifi_core_code_fffffff00804b8a0
_n51_wifi_core_code_fffffff00804b8a0:
// 0xfffffff00804b8a0: ldrh w8, [x27, #4]
ldrh w8, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804b8a4
_n51_wifi_core_code_fffffff00804b8a4:
// 0xfffffff00804b8a4: strh w8, [x20, #0x56]
strh w8, [x20, #0x56]
.globl _n51_wifi_core_code_fffffff00804b8a8
_n51_wifi_core_code_fffffff00804b8a8:
// 0xfffffff00804b8a8: ldrh w8, [x27, #6]
ldrh w8, [x27, #6]
.globl _n51_wifi_core_code_fffffff00804b8ac
_n51_wifi_core_code_fffffff00804b8ac:
// 0xfffffff00804b8ac: strh w8, [x20, #0x58]
strh w8, [x20, #0x58]
.globl _n51_wifi_core_code_fffffff00804b8b0
_n51_wifi_core_code_fffffff00804b8b0:
// 0xfffffff00804b8b0: ldrh w8, [x27, #8]
ldrh w8, [x27, #8]
.globl _n51_wifi_core_code_fffffff00804b8b4
_n51_wifi_core_code_fffffff00804b8b4:
// 0xfffffff00804b8b4: strh w8, [x20, #0x5a]
strh w8, [x20, #0x5a]
.globl _n51_wifi_core_code_fffffff00804b8b8
_n51_wifi_core_code_fffffff00804b8b8:
// 0xfffffff00804b8b8: ldrh w8, [x27, #0xa]
ldrh w8, [x27, #0xa]
.globl _n51_wifi_core_code_fffffff00804b8bc
_n51_wifi_core_code_fffffff00804b8bc:
// 0xfffffff00804b8bc: strh w8, [x20, #0x5c]
strh w8, [x20, #0x5c]
.globl _n51_wifi_core_code_fffffff00804b8c0
_n51_wifi_core_code_fffffff00804b8c0:
// 0xfffffff00804b8c0: ldrh w8, [x27, #0xc]
ldrh w8, [x27, #0xc]
.globl _n51_wifi_core_code_fffffff00804b8c4
_n51_wifi_core_code_fffffff00804b8c4:
// 0xfffffff00804b8c4: strh w8, [x20, #0x5e]
strh w8, [x20, #0x5e]
.globl _n51_wifi_core_code_fffffff00804b8c8
_n51_wifi_core_code_fffffff00804b8c8:
// 0xfffffff00804b8c8: ldrh w8, [x27, #0xe]
ldrh w8, [x27, #0xe]
.globl _n51_wifi_core_code_fffffff00804b8cc
_n51_wifi_core_code_fffffff00804b8cc:
// 0xfffffff00804b8cc: strh w8, [x20, #0x60]
strh w8, [x20, #0x60]
.globl _n51_wifi_core_code_fffffff00804b8d0
_n51_wifi_core_code_fffffff00804b8d0:
// 0xfffffff00804b8d0: ldrh w8, [x27, #0x10]
ldrh w8, [x27, #0x10]
.globl _n51_wifi_core_code_fffffff00804b8d4
_n51_wifi_core_code_fffffff00804b8d4:
// 0xfffffff00804b8d4: strh w8, [x20, #0x62]
strh w8, [x20, #0x62]
.globl _n51_wifi_core_code_fffffff00804b8d8
_n51_wifi_core_code_fffffff00804b8d8:
// 0xfffffff00804b8d8: ldrh w8, [x27, #0x12]
ldrh w8, [x27, #0x12]
.globl _n51_wifi_core_code_fffffff00804b8dc
_n51_wifi_core_code_fffffff00804b8dc:
// 0xfffffff00804b8dc: strh w8, [x20, #0x64]
strh w8, [x20, #0x64]
.globl _n51_wifi_core_code_fffffff00804b8e0
_n51_wifi_core_code_fffffff00804b8e0:
// 0xfffffff00804b8e0: ldrh w8, [x27, #0x14]
ldrh w8, [x27, #0x14]
.globl _n51_wifi_core_code_fffffff00804b8e4
_n51_wifi_core_code_fffffff00804b8e4:
// 0xfffffff00804b8e4: strh w8, [x20, #0x66]
strh w8, [x20, #0x66]
.globl _n51_wifi_core_code_fffffff00804b8e8
_n51_wifi_core_code_fffffff00804b8e8:
// 0xfffffff00804b8e8: ldrh w8, [x27, #0x16]
ldrh w8, [x27, #0x16]
.globl _n51_wifi_core_code_fffffff00804b8ec
_n51_wifi_core_code_fffffff00804b8ec:
// 0xfffffff00804b8ec: strh w8, [x20, #0x68]
strh w8, [x20, #0x68]
.globl _n51_wifi_core_code_fffffff00804b8f0
_n51_wifi_core_code_fffffff00804b8f0:
// 0xfffffff00804b8f0: ldrh w8, [x27, #0x18]
ldrh w8, [x27, #0x18]
.globl _n51_wifi_core_code_fffffff00804b8f4
_n51_wifi_core_code_fffffff00804b8f4:
// 0xfffffff00804b8f4: strh w8, [x20, #0x6a]
strh w8, [x20, #0x6a]
.globl _n51_wifi_core_code_fffffff00804b8f8
_n51_wifi_core_code_fffffff00804b8f8:
// 0xfffffff00804b8f8: ldrh w8, [x27, #0x1a]
ldrh w8, [x27, #0x1a]
.globl _n51_wifi_core_code_fffffff00804b8fc
_n51_wifi_core_code_fffffff00804b8fc:
// 0xfffffff00804b8fc: strh w8, [x20, #0x6c]
strh w8, [x20, #0x6c]
.globl _n51_wifi_core_code_fffffff00804b900
_n51_wifi_core_code_fffffff00804b900:
// 0xfffffff00804b900: ldrh w8, [x27, #0x1c]
ldrh w8, [x27, #0x1c]
.globl _n51_wifi_core_code_fffffff00804b904
_n51_wifi_core_code_fffffff00804b904:
// 0xfffffff00804b904: strh w8, [x20, #0x6e]
strh w8, [x20, #0x6e]
.globl _n51_wifi_core_code_fffffff00804b908
_n51_wifi_core_code_fffffff00804b908:
// 0xfffffff00804b908: ldrh w8, [x27, #0x1e]
ldrh w8, [x27, #0x1e]
.globl _n51_wifi_core_code_fffffff00804b90c
_n51_wifi_core_code_fffffff00804b90c:
// 0xfffffff00804b90c: strh w8, [x20, #0x70]
strh w8, [x20, #0x70]
.globl _n51_wifi_core_code_fffffff00804b910
_n51_wifi_core_code_fffffff00804b910:
// 0xfffffff00804b910: ldrh w8, [x27, #0x20]
ldrh w8, [x27, #0x20]
.globl _n51_wifi_core_code_fffffff00804b914
_n51_wifi_core_code_fffffff00804b914:
// 0xfffffff00804b914: strh w8, [x20, #0x72]
strh w8, [x20, #0x72]
.globl _n51_wifi_core_code_fffffff00804b918
_n51_wifi_core_code_fffffff00804b918:
// 0xfffffff00804b918: ldrh w8, [x27, #0x22]
ldrh w8, [x27, #0x22]
.globl _n51_wifi_core_code_fffffff00804b91c
_n51_wifi_core_code_fffffff00804b91c:
// 0xfffffff00804b91c: strh w8, [x20, #0x74]
strh w8, [x20, #0x74]
.globl _n51_wifi_core_code_fffffff00804b920
_n51_wifi_core_code_fffffff00804b920:
// 0xfffffff00804b920: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff00804b924
_n51_wifi_core_code_fffffff00804b924:
// 0xfffffff00804b924: orr w8, w8, #0x10
orr w8, w8, #0x10
.globl _n51_wifi_core_code_fffffff00804b928
_n51_wifi_core_code_fffffff00804b928:
// 0xfffffff00804b928: b #0xfffffff00804b958
b _n51_wifi_core_code_fffffff00804b958
.globl _n51_wifi_core_code_fffffff00804b92c
_n51_wifi_core_code_fffffff00804b92c:
// 0xfffffff00804b92c: mov w2, #0x18
mov w2, #0x18
.globl _n51_wifi_core_code_fffffff00804b930
_n51_wifi_core_code_fffffff00804b930:
// 0xfffffff00804b930: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff00804b934
_n51_wifi_core_code_fffffff00804b934:
// 0xfffffff00804b934: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804b938
_n51_wifi_core_code_fffffff00804b938:
// 0xfffffff00804b938: add x1, x1, #0xa64
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #341
.globl _n51_wifi_core_code_fffffff00804b93c
_n51_wifi_core_code_fffffff00804b93c:
// 0xfffffff00804b93c: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804b940
_n51_wifi_core_code_fffffff00804b940:
// 0xfffffff00804b940: cbz w0, #0xfffffff00804b960
cbz w0, _n51_wifi_core_code_fffffff00804b960
.globl _n51_wifi_core_code_fffffff00804b944
_n51_wifi_core_code_fffffff00804b944:
// 0xfffffff00804b944: ldr x0, [sp, #0x58]
ldr x0, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff00804b948
_n51_wifi_core_code_fffffff00804b948:
// 0xfffffff00804b948: mov x1, x27
mov x1, x27
.globl _n51_wifi_core_code_fffffff00804b94c
_n51_wifi_core_code_fffffff00804b94c:
// 0xfffffff00804b94c: bl #0xfffffff00804ab6c
bl _n51_wifi_core_code_fffffff00804ab6c
.globl _n51_wifi_core_code_fffffff00804b950
_n51_wifi_core_code_fffffff00804b950:
// 0xfffffff00804b950: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff00804b954
_n51_wifi_core_code_fffffff00804b954:
// 0xfffffff00804b954: orr w8, w8, #4
orr w8, w8, #4
.globl _n51_wifi_core_code_fffffff00804b958
_n51_wifi_core_code_fffffff00804b958:
// 0xfffffff00804b958: str w8, [x20]
str w8, [x20]
.globl _n51_wifi_core_code_fffffff00804b95c
_n51_wifi_core_code_fffffff00804b95c:
// 0xfffffff00804b95c: b #0xfffffff00804b170
b _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b960
_n51_wifi_core_code_fffffff00804b960:
// 0xfffffff00804b960: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b964
_n51_wifi_core_code_fffffff00804b964:
// 0xfffffff00804b964: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804b968
_n51_wifi_core_code_fffffff00804b968:
// 0xfffffff00804b968: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804b96c
_n51_wifi_core_code_fffffff00804b96c:
// 0xfffffff00804b96c: cmp w8, #3
cmp w8, #3
.globl _n51_wifi_core_code_fffffff00804b970
_n51_wifi_core_code_fffffff00804b970:
// 0xfffffff00804b970: b.lt #0xfffffff00804b170
b.lt _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b974
_n51_wifi_core_code_fffffff00804b974:
// 0xfffffff00804b974: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b978
_n51_wifi_core_code_fffffff00804b978:
// 0xfffffff00804b978: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b97c
_n51_wifi_core_code_fffffff00804b97c:
// 0xfffffff00804b97c: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b980
_n51_wifi_core_code_fffffff00804b980:
// 0xfffffff00804b980: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b984
_n51_wifi_core_code_fffffff00804b984:
// 0xfffffff00804b984: mov w8, #0x2e6
mov w8, #0x2e6
.globl _n51_wifi_core_code_fffffff00804b988
_n51_wifi_core_code_fffffff00804b988:
// 0xfffffff00804b988: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b98c
_n51_wifi_core_code_fffffff00804b98c:
// 0xfffffff00804b98c: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b990
_n51_wifi_core_code_fffffff00804b990:
// 0xfffffff00804b990: add x1, x1, #0xd70
adrp x1, L_n51_provision_string_fffffff007254d70@PAGE
add x1, x1, L_n51_provision_string_fffffff007254d70@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b994
_n51_wifi_core_code_fffffff00804b994:
// 0xfffffff00804b994: bl #0xfffffff007f69a68
bl _n51_wifi_provision_native_fffffff005f56a38
.globl _n51_wifi_core_code_fffffff00804b998
_n51_wifi_core_code_fffffff00804b998:
// 0xfffffff00804b998: b #0xfffffff00804b170
b _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b99c
_n51_wifi_core_code_fffffff00804b99c:
// 0xfffffff00804b99c: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b9a0
_n51_wifi_core_code_fffffff00804b9a0:
// 0xfffffff00804b9a0: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff00804b9a4
_n51_wifi_core_code_fffffff00804b9a4:
// 0xfffffff00804b9a4: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b9a8
_n51_wifi_core_code_fffffff00804b9a8:
// 0xfffffff00804b9a8: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b9ac
_n51_wifi_core_code_fffffff00804b9ac:
// 0xfffffff00804b9ac: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b9b0
_n51_wifi_core_code_fffffff00804b9b0:
// 0xfffffff00804b9b0: mov w8, #0x1fb
mov w8, #0x1fb
.globl _n51_wifi_core_code_fffffff00804b9b4
_n51_wifi_core_code_fffffff00804b9b4:
// 0xfffffff00804b9b4: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b9b8
_n51_wifi_core_code_fffffff00804b9b8:
// 0xfffffff00804b9b8: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b9bc
_n51_wifi_core_code_fffffff00804b9bc:
// 0xfffffff00804b9bc: add x2, x2, #0x73f
adrp x2, L_n51_provision_string_fffffff00725473f@PAGE
add x2, x2, L_n51_provision_string_fffffff00725473f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b9c0
_n51_wifi_core_code_fffffff00804b9c0:
// 0xfffffff00804b9c0: bl #0xfffffff007f69b6c
bl _n51_wifi_provision_native_fffffff005f56c18
.globl _n51_wifi_core_code_fffffff00804b9c4
_n51_wifi_core_code_fffffff00804b9c4:
// 0xfffffff00804b9c4: b #0xfffffff00804b170
b _n51_wifi_core_code_fffffff00804b170
.globl _n51_wifi_core_code_fffffff00804b9c8
_n51_wifi_core_code_fffffff00804b9c8:
// 0xfffffff00804b9c8: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804b9cc
_n51_wifi_core_code_fffffff00804b9cc:
// 0xfffffff00804b9cc: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804b9d0
_n51_wifi_core_code_fffffff00804b9d0:
// 0xfffffff00804b9d0: movk w1, #4, lsl #16
movk w1, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804b9d4
_n51_wifi_core_code_fffffff00804b9d4:
// 0xfffffff00804b9d4: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b9d8
_n51_wifi_core_code_fffffff00804b9d8:
// 0xfffffff00804b9d8: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b9dc
_n51_wifi_core_code_fffffff00804b9dc:
// 0xfffffff00804b9dc: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804b9e0
_n51_wifi_core_code_fffffff00804b9e0:
// 0xfffffff00804b9e0: mov w8, #0x2a9
mov w8, #0x2a9
.globl _n51_wifi_core_code_fffffff00804b9e4
_n51_wifi_core_code_fffffff00804b9e4:
// 0xfffffff00804b9e4: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804b9e8
_n51_wifi_core_code_fffffff00804b9e8:
// 0xfffffff00804b9e8: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804b9ec
_n51_wifi_core_code_fffffff00804b9ec:
// 0xfffffff00804b9ec: add x2, x2, #0xca9
adrp x2, L_n51_provision_string_fffffff007254ca9@PAGE
add x2, x2, L_n51_provision_string_fffffff007254ca9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804b9f0
_n51_wifi_core_code_fffffff00804b9f0:
// 0xfffffff00804b9f0: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804b9f4
_n51_wifi_core_code_fffffff00804b9f4:
// 0xfffffff00804b9f4: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804b9f8
_n51_wifi_core_code_fffffff00804b9f8:
// 0xfffffff00804b9f8: b #0xfffffff00804b2ac
b _n51_wifi_core_code_fffffff00804b2ac
.globl _n51_wifi_core_code_fffffff00804b9fc
_n51_wifi_core_code_fffffff00804b9fc:
// 0xfffffff00804b9fc: stp x22, x24, [sp, #0x18]
stp x22, x24, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804ba00
_n51_wifi_core_code_fffffff00804ba00:
// 0xfffffff00804ba00: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804ba04
_n51_wifi_core_code_fffffff00804ba04:
// 0xfffffff00804ba04: movk w1, #4, lsl #16
movk w1, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804ba08
_n51_wifi_core_code_fffffff00804ba08:
// 0xfffffff00804ba08: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ba0c
_n51_wifi_core_code_fffffff00804ba0c:
// 0xfffffff00804ba0c: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ba10
_n51_wifi_core_code_fffffff00804ba10:
// 0xfffffff00804ba10: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804ba14
_n51_wifi_core_code_fffffff00804ba14:
// 0xfffffff00804ba14: mov w8, #0x234
mov w8, #0x234
.globl _n51_wifi_core_code_fffffff00804ba18
_n51_wifi_core_code_fffffff00804ba18:
// 0xfffffff00804ba18: stp x8, x25, [sp, #8]
stp x8, x25, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804ba1c
_n51_wifi_core_code_fffffff00804ba1c:
// 0xfffffff00804ba1c: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ba20
_n51_wifi_core_code_fffffff00804ba20:
// 0xfffffff00804ba20: add x2, x2, #0x8ec
adrp x2, L_n51_provision_string_fffffff0072548ec@PAGE
add x2, x2, L_n51_provision_string_fffffff0072548ec@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ba24
_n51_wifi_core_code_fffffff00804ba24:
// 0xfffffff00804ba24: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804ba28
_n51_wifi_core_code_fffffff00804ba28:
// 0xfffffff00804ba28: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804ba2c
_n51_wifi_core_code_fffffff00804ba2c:
// 0xfffffff00804ba2c: b #0xfffffff00804b4a0
b _n51_wifi_core_code_fffffff00804b4a0
.globl _n51_wifi_core_code_fffffff00804ba30
_n51_wifi_core_code_fffffff00804ba30:
// 0xfffffff00804ba30: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804ba34
_n51_wifi_core_code_fffffff00804ba34:
// 0xfffffff00804ba34: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804ba38
_n51_wifi_core_code_fffffff00804ba38:
// 0xfffffff00804ba38: movk w1, #4, lsl #16
movk w1, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804ba3c
_n51_wifi_core_code_fffffff00804ba3c:
// 0xfffffff00804ba3c: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ba40
_n51_wifi_core_code_fffffff00804ba40:
// 0xfffffff00804ba40: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ba44
_n51_wifi_core_code_fffffff00804ba44:
// 0xfffffff00804ba44: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804ba48
_n51_wifi_core_code_fffffff00804ba48:
// 0xfffffff00804ba48: mov w8, #0x289
mov w8, #0x289
.globl _n51_wifi_core_code_fffffff00804ba4c
_n51_wifi_core_code_fffffff00804ba4c:
// 0xfffffff00804ba4c: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804ba50
_n51_wifi_core_code_fffffff00804ba50:
// 0xfffffff00804ba50: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ba54
_n51_wifi_core_code_fffffff00804ba54:
// 0xfffffff00804ba54: add x2, x2, #0xc37
adrp x2, L_n51_provision_string_fffffff007254c37@PAGE
add x2, x2, L_n51_provision_string_fffffff007254c37@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ba58
_n51_wifi_core_code_fffffff00804ba58:
// 0xfffffff00804ba58: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804ba5c
_n51_wifi_core_code_fffffff00804ba5c:
// 0xfffffff00804ba5c: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804ba60
_n51_wifi_core_code_fffffff00804ba60:
// 0xfffffff00804ba60: b #0xfffffff00804b20c
b _n51_wifi_core_code_fffffff00804b20c
.globl _n51_wifi_core_code_fffffff00804ba64
_n51_wifi_core_code_fffffff00804ba64:
// 0xfffffff00804ba64: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804ba68
_n51_wifi_core_code_fffffff00804ba68:
// 0xfffffff00804ba68: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804ba6c
_n51_wifi_core_code_fffffff00804ba6c:
// 0xfffffff00804ba6c: movk w1, #4, lsl #16
movk w1, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804ba70
_n51_wifi_core_code_fffffff00804ba70:
// 0xfffffff00804ba70: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ba74
_n51_wifi_core_code_fffffff00804ba74:
// 0xfffffff00804ba74: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ba78
_n51_wifi_core_code_fffffff00804ba78:
// 0xfffffff00804ba78: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804ba7c
_n51_wifi_core_code_fffffff00804ba7c:
// 0xfffffff00804ba7c: mov w8, #0x2b6
mov w8, #0x2b6
.globl _n51_wifi_core_code_fffffff00804ba80
_n51_wifi_core_code_fffffff00804ba80:
// 0xfffffff00804ba80: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804ba84
_n51_wifi_core_code_fffffff00804ba84:
// 0xfffffff00804ba84: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804ba88
_n51_wifi_core_code_fffffff00804ba88:
// 0xfffffff00804ba88: add x2, x2, #0xd37
adrp x2, L_n51_provision_string_fffffff007254d37@PAGE
add x2, x2, L_n51_provision_string_fffffff007254d37@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ba8c
_n51_wifi_core_code_fffffff00804ba8c:
// 0xfffffff00804ba8c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804ba90
_n51_wifi_core_code_fffffff00804ba90:
// 0xfffffff00804ba90: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804ba94
_n51_wifi_core_code_fffffff00804ba94:
// 0xfffffff00804ba94: b #0xfffffff00804b35c
b _n51_wifi_core_code_fffffff00804b35c
.globl _n51_wifi_core_code_fffffff00804ba98
_n51_wifi_core_code_fffffff00804ba98:
// 0xfffffff00804ba98: ldrb w8, [x27]
ldrb w8, [x27]
.globl _n51_wifi_core_code_fffffff00804ba9c
_n51_wifi_core_code_fffffff00804ba9c:
// 0xfffffff00804ba9c: ldrb w9, [x27, #1]
ldrb w9, [x27, #1]
.globl _n51_wifi_core_code_fffffff00804baa0
_n51_wifi_core_code_fffffff00804baa0:
// 0xfffffff00804baa0: ldrb w10, [x27, #2]
ldrb w10, [x27, #2]
.globl _n51_wifi_core_code_fffffff00804baa4
_n51_wifi_core_code_fffffff00804baa4:
// 0xfffffff00804baa4: ldrb w11, [x27, #3]
ldrb w11, [x27, #3]
.globl _n51_wifi_core_code_fffffff00804baa8
_n51_wifi_core_code_fffffff00804baa8:
// 0xfffffff00804baa8: ldrb w12, [x27, #4]
ldrb w12, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804baac
_n51_wifi_core_code_fffffff00804baac:
// 0xfffffff00804baac: ldrb w13, [x27, #5]
ldrb w13, [x27, #5]
.globl _n51_wifi_core_code_fffffff00804bab0
_n51_wifi_core_code_fffffff00804bab0:
// 0xfffffff00804bab0: stp x12, x13, [sp, #0x40]
stp x12, x13, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804bab4
_n51_wifi_core_code_fffffff00804bab4:
// 0xfffffff00804bab4: stp x10, x11, [sp, #0x30]
stp x10, x11, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804bab8
_n51_wifi_core_code_fffffff00804bab8:
// 0xfffffff00804bab8: stp x8, x9, [sp, #0x20]
stp x8, x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804babc
_n51_wifi_core_code_fffffff00804babc:
// 0xfffffff00804babc: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bac0
_n51_wifi_core_code_fffffff00804bac0:
// 0xfffffff00804bac0: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804bac4
_n51_wifi_core_code_fffffff00804bac4:
// 0xfffffff00804bac4: movk w1, #4, lsl #16
movk w1, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804bac8
_n51_wifi_core_code_fffffff00804bac8:
// 0xfffffff00804bac8: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bacc
_n51_wifi_core_code_fffffff00804bacc:
// 0xfffffff00804bacc: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bad0
_n51_wifi_core_code_fffffff00804bad0:
// 0xfffffff00804bad0: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bad4
_n51_wifi_core_code_fffffff00804bad4:
// 0xfffffff00804bad4: mov w8, #0x278
mov w8, #0x278
.globl _n51_wifi_core_code_fffffff00804bad8
_n51_wifi_core_code_fffffff00804bad8:
// 0xfffffff00804bad8: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804badc
_n51_wifi_core_code_fffffff00804badc:
// 0xfffffff00804badc: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bae0
_n51_wifi_core_code_fffffff00804bae0:
// 0xfffffff00804bae0: add x2, x2, #0xb4c
adrp x2, L_n51_provision_string_fffffff007254b4c@PAGE
add x2, x2, L_n51_provision_string_fffffff007254b4c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bae4
_n51_wifi_core_code_fffffff00804bae4:
// 0xfffffff00804bae4: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804bae8
_n51_wifi_core_code_fffffff00804bae8:
// 0xfffffff00804bae8: b #0xfffffff00804b544
b _n51_wifi_core_code_fffffff00804b544
.globl _n51_wifi_core_code_fffffff00804baec
_n51_wifi_core_code_fffffff00804baec:
// 0xfffffff00804baec: ldrb w8, [x27]
ldrb w8, [x27]
.globl _n51_wifi_core_code_fffffff00804baf0
_n51_wifi_core_code_fffffff00804baf0:
// 0xfffffff00804baf0: ldrb w9, [x27, #1]
ldrb w9, [x27, #1]
.globl _n51_wifi_core_code_fffffff00804baf4
_n51_wifi_core_code_fffffff00804baf4:
// 0xfffffff00804baf4: ldrb w10, [x27, #2]
ldrb w10, [x27, #2]
.globl _n51_wifi_core_code_fffffff00804baf8
_n51_wifi_core_code_fffffff00804baf8:
// 0xfffffff00804baf8: ldrb w11, [x27, #3]
ldrb w11, [x27, #3]
.globl _n51_wifi_core_code_fffffff00804bafc
_n51_wifi_core_code_fffffff00804bafc:
// 0xfffffff00804bafc: ldrb w12, [x27, #4]
ldrb w12, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804bb00
_n51_wifi_core_code_fffffff00804bb00:
// 0xfffffff00804bb00: ldrb w13, [x27, #5]
ldrb w13, [x27, #5]
.globl _n51_wifi_core_code_fffffff00804bb04
_n51_wifi_core_code_fffffff00804bb04:
// 0xfffffff00804bb04: stp x12, x13, [sp, #0x40]
stp x12, x13, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804bb08
_n51_wifi_core_code_fffffff00804bb08:
// 0xfffffff00804bb08: stp x10, x11, [sp, #0x30]
stp x10, x11, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804bb0c
_n51_wifi_core_code_fffffff00804bb0c:
// 0xfffffff00804bb0c: stp x8, x9, [sp, #0x20]
stp x8, x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804bb10
_n51_wifi_core_code_fffffff00804bb10:
// 0xfffffff00804bb10: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bb14
_n51_wifi_core_code_fffffff00804bb14:
// 0xfffffff00804bb14: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804bb18
_n51_wifi_core_code_fffffff00804bb18:
// 0xfffffff00804bb18: movk w1, #4, lsl #16
movk w1, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804bb1c
_n51_wifi_core_code_fffffff00804bb1c:
// 0xfffffff00804bb1c: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bb20
_n51_wifi_core_code_fffffff00804bb20:
// 0xfffffff00804bb20: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bb24
_n51_wifi_core_code_fffffff00804bb24:
// 0xfffffff00804bb24: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bb28
_n51_wifi_core_code_fffffff00804bb28:
// 0xfffffff00804bb28: mov w8, #0x263
mov w8, #0x263
.globl _n51_wifi_core_code_fffffff00804bb2c
_n51_wifi_core_code_fffffff00804bb2c:
// 0xfffffff00804bb2c: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804bb30
_n51_wifi_core_code_fffffff00804bb30:
// 0xfffffff00804bb30: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bb34
_n51_wifi_core_code_fffffff00804bb34:
// 0xfffffff00804bb34: add x2, x2, #0xa72
adrp x2, L_n51_provision_string_fffffff007254a72@PAGE
add x2, x2, L_n51_provision_string_fffffff007254a72@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bb38
_n51_wifi_core_code_fffffff00804bb38:
// 0xfffffff00804bb38: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804bb3c
_n51_wifi_core_code_fffffff00804bb3c:
// 0xfffffff00804bb3c: b #0xfffffff00804b43c
b _n51_wifi_core_code_fffffff00804b43c
.globl _n51_wifi_core_code_fffffff00804bb40
_n51_wifi_core_code_fffffff00804bb40:
// 0xfffffff00804bb40: ldrb w8, [x27]
ldrb w8, [x27]
.globl _n51_wifi_core_code_fffffff00804bb44
_n51_wifi_core_code_fffffff00804bb44:
// 0xfffffff00804bb44: ldrb w9, [x27, #1]
ldrb w9, [x27, #1]
.globl _n51_wifi_core_code_fffffff00804bb48
_n51_wifi_core_code_fffffff00804bb48:
// 0xfffffff00804bb48: ldrb w10, [x27, #2]
ldrb w10, [x27, #2]
.globl _n51_wifi_core_code_fffffff00804bb4c
_n51_wifi_core_code_fffffff00804bb4c:
// 0xfffffff00804bb4c: ldrb w11, [x27, #3]
ldrb w11, [x27, #3]
.globl _n51_wifi_core_code_fffffff00804bb50
_n51_wifi_core_code_fffffff00804bb50:
// 0xfffffff00804bb50: ldrb w12, [x27, #4]
ldrb w12, [x27, #4]
.globl _n51_wifi_core_code_fffffff00804bb54
_n51_wifi_core_code_fffffff00804bb54:
// 0xfffffff00804bb54: ldrb w13, [x27, #5]
ldrb w13, [x27, #5]
.globl _n51_wifi_core_code_fffffff00804bb58
_n51_wifi_core_code_fffffff00804bb58:
// 0xfffffff00804bb58: stp x12, x13, [sp, #0x40]
stp x12, x13, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804bb5c
_n51_wifi_core_code_fffffff00804bb5c:
// 0xfffffff00804bb5c: stp x10, x11, [sp, #0x30]
stp x10, x11, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804bb60
_n51_wifi_core_code_fffffff00804bb60:
// 0xfffffff00804bb60: stp x8, x9, [sp, #0x20]
stp x8, x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804bb64
_n51_wifi_core_code_fffffff00804bb64:
// 0xfffffff00804bb64: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bb68
_n51_wifi_core_code_fffffff00804bb68:
// 0xfffffff00804bb68: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804bb6c
_n51_wifi_core_code_fffffff00804bb6c:
// 0xfffffff00804bb6c: movk w1, #4, lsl #16
movk w1, #4, lsl #16
.globl _n51_wifi_core_code_fffffff00804bb70
_n51_wifi_core_code_fffffff00804bb70:
// 0xfffffff00804bb70: adrp x8, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bb74
_n51_wifi_core_code_fffffff00804bb74:
// 0xfffffff00804bb74: add x8, x8, #0x762
adrp x8, L_n51_provision_string_fffffff007254762@PAGE
add x8, x8, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bb78
_n51_wifi_core_code_fffffff00804bb78:
// 0xfffffff00804bb78: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bb7c
_n51_wifi_core_code_fffffff00804bb7c:
// 0xfffffff00804bb7c: mov w8, #0x24e
mov w8, #0x24e
.globl _n51_wifi_core_code_fffffff00804bb80
_n51_wifi_core_code_fffffff00804bb80:
// 0xfffffff00804bb80: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804bb84
_n51_wifi_core_code_fffffff00804bb84:
// 0xfffffff00804bb84: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bb88
_n51_wifi_core_code_fffffff00804bb88:
// 0xfffffff00804bb88: add x2, x2, #0x99c
adrp x2, L_n51_provision_string_fffffff00725499c@PAGE
add x2, x2, L_n51_provision_string_fffffff00725499c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bb8c
_n51_wifi_core_code_fffffff00804bb8c:
// 0xfffffff00804bb8c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804bb90
_n51_wifi_core_code_fffffff00804bb90:
// 0xfffffff00804bb90: b #0xfffffff00804b5a4
b _n51_wifi_core_code_fffffff00804b5a4
.globl _n51_wifi_core_code_fffffff00804bb94
_n51_wifi_core_code_fffffff00804bb94:
// 0xfffffff00804bb94: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804bb98
_n51_wifi_core_code_fffffff00804bb98:
// 0xfffffff00804bb98: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804bb9c
_n51_wifi_core_code_fffffff00804bb9c:
// 0xfffffff00804bb9c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804bba0
_n51_wifi_core_code_fffffff00804bba0:
// 0xfffffff00804bba0: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00804bba4
_n51_wifi_core_code_fffffff00804bba4:
// 0xfffffff00804bba4: b.lt #0xfffffff00804bca8
b.lt _n51_wifi_core_code_fffffff00804bca8
.globl _n51_wifi_core_code_fffffff00804bba8
_n51_wifi_core_code_fffffff00804bba8:
// 0xfffffff00804bba8: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff00804bbac
_n51_wifi_core_code_fffffff00804bbac:
// 0xfffffff00804bbac: tbz w8, #2, #0xfffffff00804bca8
tbz w8, #2, _n51_wifi_core_code_fffffff00804bca8
.globl _n51_wifi_core_code_fffffff00804bbb0
_n51_wifi_core_code_fffffff00804bbb0:
// 0xfffffff00804bbb0: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bbb4
_n51_wifi_core_code_fffffff00804bbb4:
// 0xfffffff00804bbb4: mov w8, #0x1ff
mov w8, #0x1ff
.globl _n51_wifi_core_code_fffffff00804bbb8
_n51_wifi_core_code_fffffff00804bbb8:
// 0xfffffff00804bbb8: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bbbc
_n51_wifi_core_code_fffffff00804bbbc:
// 0xfffffff00804bbbc: add x9, x9, #0x762
adrp x9, L_n51_provision_string_fffffff007254762@PAGE
add x9, x9, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bbc0
_n51_wifi_core_code_fffffff00804bbc0:
// 0xfffffff00804bbc0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bbc4
_n51_wifi_core_code_fffffff00804bbc4:
// 0xfffffff00804bbc4: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bbc8
_n51_wifi_core_code_fffffff00804bbc8:
// 0xfffffff00804bbc8: add x2, x2, #0x777
adrp x2, L_n51_provision_string_fffffff007254777@PAGE
add x2, x2, L_n51_provision_string_fffffff007254777@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bbcc
_n51_wifi_core_code_fffffff00804bbcc:
// 0xfffffff00804bbcc: mov w1, #0x40000
mov w1, #0x40000
.globl _n51_wifi_core_code_fffffff00804bbd0
_n51_wifi_core_code_fffffff00804bbd0:
// 0xfffffff00804bbd0: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804bbd4
_n51_wifi_core_code_fffffff00804bbd4:
// 0xfffffff00804bbd4: b #0xfffffff00804bca8
b _n51_wifi_core_code_fffffff00804bca8
.globl _n51_wifi_core_code_fffffff00804bbd8
_n51_wifi_core_code_fffffff00804bbd8:
// 0xfffffff00804bbd8: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804bbdc
_n51_wifi_core_code_fffffff00804bbdc:
// 0xfffffff00804bbdc: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804bbe0
_n51_wifi_core_code_fffffff00804bbe0:
// 0xfffffff00804bbe0: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804bbe4
_n51_wifi_core_code_fffffff00804bbe4:
// 0xfffffff00804bbe4: cmp w9, #2
cmp w9, #2
.globl _n51_wifi_core_code_fffffff00804bbe8
_n51_wifi_core_code_fffffff00804bbe8:
// 0xfffffff00804bbe8: b.lt #0xfffffff00804bca8
b.lt _n51_wifi_core_code_fffffff00804bca8
.globl _n51_wifi_core_code_fffffff00804bbec
_n51_wifi_core_code_fffffff00804bbec:
// 0xfffffff00804bbec: sub x9, x19, x25
sub x9, x19, x25
.globl _n51_wifi_core_code_fffffff00804bbf0
_n51_wifi_core_code_fffffff00804bbf0:
// 0xfffffff00804bbf0: stp x8, x9, [sp, #0x20]
stp x8, x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804bbf4
_n51_wifi_core_code_fffffff00804bbf4:
// 0xfffffff00804bbf4: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bbf8
_n51_wifi_core_code_fffffff00804bbf8:
// 0xfffffff00804bbf8: mov w8, #0x223
mov w8, #0x223
.globl _n51_wifi_core_code_fffffff00804bbfc
_n51_wifi_core_code_fffffff00804bbfc:
// 0xfffffff00804bbfc: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bc00
_n51_wifi_core_code_fffffff00804bc00:
// 0xfffffff00804bc00: add x9, x9, #0x762
adrp x9, L_n51_provision_string_fffffff007254762@PAGE
add x9, x9, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bc04
_n51_wifi_core_code_fffffff00804bc04:
// 0xfffffff00804bc04: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bc08
_n51_wifi_core_code_fffffff00804bc08:
// 0xfffffff00804bc08: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bc0c
_n51_wifi_core_code_fffffff00804bc0c:
// 0xfffffff00804bc0c: add x1, x1, #0x84f
adrp x1, L_n51_provision_string_fffffff00725484f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725484f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bc10
_n51_wifi_core_code_fffffff00804bc10:
// 0xfffffff00804bc10: b #0xfffffff00804bc90
b _n51_wifi_core_code_fffffff00804bc90
.globl _n51_wifi_core_code_fffffff00804bc14
_n51_wifi_core_code_fffffff00804bc14:
// 0xfffffff00804bc14: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804bc18
_n51_wifi_core_code_fffffff00804bc18:
// 0xfffffff00804bc18: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804bc1c
_n51_wifi_core_code_fffffff00804bc1c:
// 0xfffffff00804bc1c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804bc20
_n51_wifi_core_code_fffffff00804bc20:
// 0xfffffff00804bc20: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff00804bc24
_n51_wifi_core_code_fffffff00804bc24:
// 0xfffffff00804bc24: b.lt #0xfffffff00804bca8
b.lt _n51_wifi_core_code_fffffff00804bca8
.globl _n51_wifi_core_code_fffffff00804bc28
_n51_wifi_core_code_fffffff00804bc28:
// 0xfffffff00804bc28: sub x8, x19, x25
sub x8, x19, x25
.globl _n51_wifi_core_code_fffffff00804bc2c
_n51_wifi_core_code_fffffff00804bc2c:
// 0xfffffff00804bc2c: mov w9, #2
mov w9, #2
.globl _n51_wifi_core_code_fffffff00804bc30
_n51_wifi_core_code_fffffff00804bc30:
// 0xfffffff00804bc30: stp x9, x8, [sp, #0x20]
stp x9, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804bc34
_n51_wifi_core_code_fffffff00804bc34:
// 0xfffffff00804bc34: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bc38
_n51_wifi_core_code_fffffff00804bc38:
// 0xfffffff00804bc38: mov w8, #0x217
mov w8, #0x217
.globl _n51_wifi_core_code_fffffff00804bc3c
_n51_wifi_core_code_fffffff00804bc3c:
// 0xfffffff00804bc3c: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bc40
_n51_wifi_core_code_fffffff00804bc40:
// 0xfffffff00804bc40: add x9, x9, #0x762
adrp x9, L_n51_provision_string_fffffff007254762@PAGE
add x9, x9, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bc44
_n51_wifi_core_code_fffffff00804bc44:
// 0xfffffff00804bc44: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bc48
_n51_wifi_core_code_fffffff00804bc48:
// 0xfffffff00804bc48: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bc4c
_n51_wifi_core_code_fffffff00804bc4c:
// 0xfffffff00804bc4c: add x1, x1, #0x7fb
adrp x1, L_n51_provision_string_fffffff0072547fb@PAGE
add x1, x1, L_n51_provision_string_fffffff0072547fb@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bc50
_n51_wifi_core_code_fffffff00804bc50:
// 0xfffffff00804bc50: b #0xfffffff00804bc90
b _n51_wifi_core_code_fffffff00804bc90
.globl _n51_wifi_core_code_fffffff00804bc54
_n51_wifi_core_code_fffffff00804bc54:
// 0xfffffff00804bc54: ldr x0, [x28]
ldr x0, [x28]
.globl _n51_wifi_core_code_fffffff00804bc58
_n51_wifi_core_code_fffffff00804bc58:
// 0xfffffff00804bc58: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804bc5c
_n51_wifi_core_code_fffffff00804bc5c:
// 0xfffffff00804bc5c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804bc60
_n51_wifi_core_code_fffffff00804bc60:
// 0xfffffff00804bc60: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff00804bc64
_n51_wifi_core_code_fffffff00804bc64:
// 0xfffffff00804bc64: b.lt #0xfffffff00804bca8
b.lt _n51_wifi_core_code_fffffff00804bca8
.globl _n51_wifi_core_code_fffffff00804bc68
_n51_wifi_core_code_fffffff00804bc68:
// 0xfffffff00804bc68: sub x8, x19, x25
sub x8, x19, x25
.globl _n51_wifi_core_code_fffffff00804bc6c
_n51_wifi_core_code_fffffff00804bc6c:
// 0xfffffff00804bc6c: mov w9, #3
mov w9, #3
.globl _n51_wifi_core_code_fffffff00804bc70
_n51_wifi_core_code_fffffff00804bc70:
// 0xfffffff00804bc70: stp x9, x8, [sp, #0x20]
stp x9, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804bc74
_n51_wifi_core_code_fffffff00804bc74:
// 0xfffffff00804bc74: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bc78
_n51_wifi_core_code_fffffff00804bc78:
// 0xfffffff00804bc78: mov w8, #0x20d
mov w8, #0x20d
.globl _n51_wifi_core_code_fffffff00804bc7c
_n51_wifi_core_code_fffffff00804bc7c:
// 0xfffffff00804bc7c: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bc80
_n51_wifi_core_code_fffffff00804bc80:
// 0xfffffff00804bc80: add x9, x9, #0x762
adrp x9, L_n51_provision_string_fffffff007254762@PAGE
add x9, x9, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bc84
_n51_wifi_core_code_fffffff00804bc84:
// 0xfffffff00804bc84: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bc88
_n51_wifi_core_code_fffffff00804bc88:
// 0xfffffff00804bc88: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bc8c
_n51_wifi_core_code_fffffff00804bc8c:
// 0xfffffff00804bc8c: add x1, x1, #0x7a8
adrp x1, L_n51_provision_string_fffffff0072547a8@PAGE
add x1, x1, L_n51_provision_string_fffffff0072547a8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bc90
_n51_wifi_core_code_fffffff00804bc90:
// 0xfffffff00804bc90: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff00804bc94
_n51_wifi_core_code_fffffff00804bc94:
// 0xfffffff00804bc94: b #0xfffffff00804bca8
b _n51_wifi_core_code_fffffff00804bca8
.globl _n51_wifi_core_code_fffffff00804bc98
_n51_wifi_core_code_fffffff00804bc98:
// 0xfffffff00804bc98: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804bc9c
_n51_wifi_core_code_fffffff00804bc9c:
// 0xfffffff00804bc9c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804bca0
_n51_wifi_core_code_fffffff00804bca0:
// 0xfffffff00804bca0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804bca4
_n51_wifi_core_code_fffffff00804bca4:
// 0xfffffff00804bca4: b.ge #0xfffffff00804bcc8
b.ge _n51_wifi_core_code_fffffff00804bcc8
.globl _n51_wifi_core_code_fffffff00804bca8
_n51_wifi_core_code_fffffff00804bca8:
// 0xfffffff00804bca8: ldp x29, x30, [sp, #0xd0]
ldp x29, x30, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff00804bcac
_n51_wifi_core_code_fffffff00804bcac:
// 0xfffffff00804bcac: ldp x20, x19, [sp, #0xc0]
ldp x20, x19, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff00804bcb0
_n51_wifi_core_code_fffffff00804bcb0:
// 0xfffffff00804bcb0: ldp x22, x21, [sp, #0xb0]
ldp x22, x21, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00804bcb4
_n51_wifi_core_code_fffffff00804bcb4:
// 0xfffffff00804bcb4: ldp x24, x23, [sp, #0xa0]
ldp x24, x23, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804bcb8
_n51_wifi_core_code_fffffff00804bcb8:
// 0xfffffff00804bcb8: ldp x26, x25, [sp, #0x90]
ldp x26, x25, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00804bcbc
_n51_wifi_core_code_fffffff00804bcbc:
// 0xfffffff00804bcbc: ldp x28, x27, [sp, #0x80]
ldp x28, x27, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804bcc0
_n51_wifi_core_code_fffffff00804bcc0:
// 0xfffffff00804bcc0: add sp, sp, #0xe0
add sp, sp, #0xe0
.globl _n51_wifi_core_code_fffffff00804bcc4
_n51_wifi_core_code_fffffff00804bcc4:
// 0xfffffff00804bcc4: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804bcc8
_n51_wifi_core_code_fffffff00804bcc8:
// 0xfffffff00804bcc8: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff00804bccc
_n51_wifi_core_code_fffffff00804bccc:
// 0xfffffff00804bccc: stp x8, x24, [sp, #0x20]
stp x8, x24, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804bcd0
_n51_wifi_core_code_fffffff00804bcd0:
// 0xfffffff00804bcd0: stp x25, x22, [sp, #0x10]
stp x25, x22, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bcd4
_n51_wifi_core_code_fffffff00804bcd4:
// 0xfffffff00804bcd4: mov w8, #0x230
mov w8, #0x230
.globl _n51_wifi_core_code_fffffff00804bcd8
_n51_wifi_core_code_fffffff00804bcd8:
// 0xfffffff00804bcd8: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bcdc
_n51_wifi_core_code_fffffff00804bcdc:
// 0xfffffff00804bcdc: add x9, x9, #0x762
adrp x9, L_n51_provision_string_fffffff007254762@PAGE
add x9, x9, L_n51_provision_string_fffffff007254762@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bce0
_n51_wifi_core_code_fffffff00804bce0:
// 0xfffffff00804bce0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bce4
_n51_wifi_core_code_fffffff00804bce4:
// 0xfffffff00804bce4: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bce8
_n51_wifi_core_code_fffffff00804bce8:
// 0xfffffff00804bce8: add x1, x1, #0x89f
adrp x1, L_n51_provision_string_fffffff00725489f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725489f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bcec
_n51_wifi_core_code_fffffff00804bcec:
// 0xfffffff00804bcec: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804bcf0
_n51_wifi_core_code_fffffff00804bcf0:
// 0xfffffff00804bcf0: b #0xfffffff00804bca8
b _n51_wifi_core_code_fffffff00804bca8
.section __TEXT_EXEC,__switch,regular
.p2align 2
.globl _n51_wifi_core_code_fffffff00804bcf4
_n51_wifi_core_code_fffffff00804bcf4:
.long _n51_wifi_core_code_fffffff00804b1d4-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b284-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b2dc-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b324-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b2dc-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b2dc-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b2dc-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b2dc-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b2dc-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b40c-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b46c-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b2dc-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b514-_n51_wifi_core_code_fffffff00804bcf4
.long _n51_wifi_core_code_fffffff00804b574-_n51_wifi_core_code_fffffff00804bcf4
.section __TEXT,__text,regular,pure_instructions
.globl _n51_wifi_core_code_fffffff00804bd2c
_n51_wifi_core_code_fffffff00804bd2c:
// 0xfffffff00804bd2c: sub sp, sp, #0xb0
sub sp, sp, #0xb0
.globl _n51_wifi_core_code_fffffff00804bd30
_n51_wifi_core_code_fffffff00804bd30:
// 0xfffffff00804bd30: stp x24, x23, [sp, #0x70]
stp x24, x23, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804bd34
_n51_wifi_core_code_fffffff00804bd34:
// 0xfffffff00804bd34: stp x22, x21, [sp, #0x80]
stp x22, x21, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804bd38
_n51_wifi_core_code_fffffff00804bd38:
// 0xfffffff00804bd38: stp x20, x19, [sp, #0x90]
stp x20, x19, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00804bd3c
_n51_wifi_core_code_fffffff00804bd3c:
// 0xfffffff00804bd3c: stp x29, x30, [sp, #0xa0]
stp x29, x30, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804bd40
_n51_wifi_core_code_fffffff00804bd40:
// 0xfffffff00804bd40: add x29, sp, #0xa0
add x29, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804bd44
_n51_wifi_core_code_fffffff00804bd44:
// 0xfffffff00804bd44: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff00804bd48
_n51_wifi_core_code_fffffff00804bd48:
// 0xfffffff00804bd48: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804bd4c
_n51_wifi_core_code_fffffff00804bd4c:
// 0xfffffff00804bd4c: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff00804bd50
_n51_wifi_core_code_fffffff00804bd50:
// 0xfffffff00804bd50: stur x8, [x29, #-0x38]
stur x8, [x29, #-0x38]
.globl _n51_wifi_core_code_fffffff00804bd54
_n51_wifi_core_code_fffffff00804bd54:
// 0xfffffff00804bd54: mov w21, #0x2be
mov w21, #0x2be
.globl _n51_wifi_core_code_fffffff00804bd58
_n51_wifi_core_code_fffffff00804bd58:
// 0xfffffff00804bd58: movk w21, #0xe000, lsl #16
movk w21, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804bd5c
_n51_wifi_core_code_fffffff00804bd5c:
// 0xfffffff00804bd5c: cbz x1, #0xfffffff00804bdcc
cbz x1, _n51_wifi_core_code_fffffff00804bdcc
.globl _n51_wifi_core_code_fffffff00804bd60
_n51_wifi_core_code_fffffff00804bd60:
// 0xfffffff00804bd60: mov x19, x3
mov x19, x3
.globl _n51_wifi_core_code_fffffff00804bd64
_n51_wifi_core_code_fffffff00804bd64:
// 0xfffffff00804bd64: mov x22, x1
mov x22, x1
.globl _n51_wifi_core_code_fffffff00804bd68
_n51_wifi_core_code_fffffff00804bd68:
// 0xfffffff00804bd68: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff00804bd6c
_n51_wifi_core_code_fffffff00804bd6c:
// 0xfffffff00804bd6c: ldr x8, [x3]
ldr x8, [x3]
.globl _n51_wifi_core_code_fffffff00804bd70
_n51_wifi_core_code_fffffff00804bd70:
// 0xfffffff00804bd70: ldr x9, [x3, #0x10]
ldr x9, [x3, #0x10]
.globl _n51_wifi_core_code_fffffff00804bd74
_n51_wifi_core_code_fffffff00804bd74:
// 0xfffffff00804bd74: sub x8, x8, x9
sub x8, x8, x9
.globl _n51_wifi_core_code_fffffff00804bd78
_n51_wifi_core_code_fffffff00804bd78:
// 0xfffffff00804bd78: sub x20, x8, #2
sub x20, x8, #2
.globl _n51_wifi_core_code_fffffff00804bd7c
_n51_wifi_core_code_fffffff00804bd7c:
// 0xfffffff00804bd7c: and x8, x2, #0xffff
and x8, x2, #0xffff
.globl _n51_wifi_core_code_fffffff00804bd80
_n51_wifi_core_code_fffffff00804bd80:
// 0xfffffff00804bd80: stp x1, x8, [sp]
stp x1, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bd84
_n51_wifi_core_code_fffffff00804bd84:
// 0xfffffff00804bd84: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bd88
_n51_wifi_core_code_fffffff00804bd88:
// 0xfffffff00804bd88: add x2, x2, #0xf1d
adrp x2, L_n51_provision_string_fffffff007254f1d@PAGE
add x2, x2, L_n51_provision_string_fffffff007254f1d@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bd8c
_n51_wifi_core_code_fffffff00804bd8c:
// 0xfffffff00804bd8c: add x0, sp, #0x28
add x0, sp, #0x28
.globl _n51_wifi_core_code_fffffff00804bd90
_n51_wifi_core_code_fffffff00804bd90:
// 0xfffffff00804bd90: mov w1, #0x40
mov w1, #0x40
.globl _n51_wifi_core_code_fffffff00804bd94
_n51_wifi_core_code_fffffff00804bd94:
// 0xfffffff00804bd94: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804bd98
_n51_wifi_core_code_fffffff00804bd98:
// 0xfffffff00804bd98: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00804bd9c
_n51_wifi_core_code_fffffff00804bd9c:
// 0xfffffff00804bd9c: cmp w0, #0x40
cmp w0, #0x40
.globl _n51_wifi_core_code_fffffff00804bda0
_n51_wifi_core_code_fffffff00804bda0:
// 0xfffffff00804bda0: b.lo #0xfffffff00804bdd4
b.lo _n51_wifi_core_code_fffffff00804bdd4
.globl _n51_wifi_core_code_fffffff00804bda4
_n51_wifi_core_code_fffffff00804bda4:
// 0xfffffff00804bda4: ldr x0, [x23, #0x18]
ldr x0, [x23, #0x18]
.globl _n51_wifi_core_code_fffffff00804bda8
_n51_wifi_core_code_fffffff00804bda8:
// 0xfffffff00804bda8: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804bdac
_n51_wifi_core_code_fffffff00804bdac:
// 0xfffffff00804bdac: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804bdb0
_n51_wifi_core_code_fffffff00804bdb0:
// 0xfffffff00804bdb0: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00804bdb4
_n51_wifi_core_code_fffffff00804bdb4:
// 0xfffffff00804bdb4: b.lt #0xfffffff00804bea4
b.lt _n51_wifi_core_code_fffffff00804bea4
.globl _n51_wifi_core_code_fffffff00804bdb8
_n51_wifi_core_code_fffffff00804bdb8:
// 0xfffffff00804bdb8: stp x8, x20, [sp, #0x18]
stp x8, x20, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804bdbc
_n51_wifi_core_code_fffffff00804bdbc:
// 0xfffffff00804bdbc: add x9, sp, #0x28
add x9, sp, #0x28
.globl _n51_wifi_core_code_fffffff00804bdc0
_n51_wifi_core_code_fffffff00804bdc0:
// 0xfffffff00804bdc0: str x9, [sp, #0x10]
str x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bdc4
_n51_wifi_core_code_fffffff00804bdc4:
// 0xfffffff00804bdc4: mov w8, #0x55c
mov w8, #0x55c
.globl _n51_wifi_core_code_fffffff00804bdc8
_n51_wifi_core_code_fffffff00804bdc8:
// 0xfffffff00804bdc8: b #0xfffffff00804be00
b _n51_wifi_core_code_fffffff00804be00
.globl _n51_wifi_core_code_fffffff00804bdcc
_n51_wifi_core_code_fffffff00804bdcc:
// 0xfffffff00804bdcc: add w21, w21, #4
add w21, w21, #4
.globl _n51_wifi_core_code_fffffff00804bdd0
_n51_wifi_core_code_fffffff00804bdd0:
// 0xfffffff00804bdd0: b #0xfffffff00804bea4
b _n51_wifi_core_code_fffffff00804bea4
.globl _n51_wifi_core_code_fffffff00804bdd4
_n51_wifi_core_code_fffffff00804bdd4:
// 0xfffffff00804bdd4: ldr x0, [x23, #0x18]
ldr x0, [x23, #0x18]
.globl _n51_wifi_core_code_fffffff00804bdd8
_n51_wifi_core_code_fffffff00804bdd8:
// 0xfffffff00804bdd8: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804bddc
_n51_wifi_core_code_fffffff00804bddc:
// 0xfffffff00804bddc: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804bde0
_n51_wifi_core_code_fffffff00804bde0:
// 0xfffffff00804bde0: cmp x20, w8, uxtw
cmp x20, w8, uxtw
.globl _n51_wifi_core_code_fffffff00804bde4
_n51_wifi_core_code_fffffff00804bde4:
// 0xfffffff00804bde4: b.hs #0xfffffff00804be1c
b.hs _n51_wifi_core_code_fffffff00804be1c
.globl _n51_wifi_core_code_fffffff00804bde8
_n51_wifi_core_code_fffffff00804bde8:
// 0xfffffff00804bde8: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff00804bdec
_n51_wifi_core_code_fffffff00804bdec:
// 0xfffffff00804bdec: b.lt #0xfffffff00804bea4
b.lt _n51_wifi_core_code_fffffff00804bea4
.globl _n51_wifi_core_code_fffffff00804bdf0
_n51_wifi_core_code_fffffff00804bdf0:
// 0xfffffff00804bdf0: stp x8, x20, [sp, #0x18]
stp x8, x20, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804bdf4
_n51_wifi_core_code_fffffff00804bdf4:
// 0xfffffff00804bdf4: add x9, sp, #0x28
add x9, sp, #0x28
.globl _n51_wifi_core_code_fffffff00804bdf8
_n51_wifi_core_code_fffffff00804bdf8:
// 0xfffffff00804bdf8: str x9, [sp, #0x10]
str x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bdfc
_n51_wifi_core_code_fffffff00804bdfc:
// 0xfffffff00804bdfc: mov w8, #0x563
mov w8, #0x563
.globl _n51_wifi_core_code_fffffff00804be00
_n51_wifi_core_code_fffffff00804be00:
// 0xfffffff00804be00: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804be04
_n51_wifi_core_code_fffffff00804be04:
// 0xfffffff00804be04: add x9, x9, #0xf57
adrp x9, L_n51_provision_string_fffffff007254f57@PAGE
add x9, x9, L_n51_provision_string_fffffff007254f57@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804be08
_n51_wifi_core_code_fffffff00804be08:
// 0xfffffff00804be08: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804be0c
_n51_wifi_core_code_fffffff00804be0c:
// 0xfffffff00804be0c: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804be10
_n51_wifi_core_code_fffffff00804be10:
// 0xfffffff00804be10: add x1, x1, #0xf27
adrp x1, L_n51_provision_string_fffffff007254f27@PAGE
add x1, x1, L_n51_provision_string_fffffff007254f27@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804be14
_n51_wifi_core_code_fffffff00804be14:
// 0xfffffff00804be14: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804be18
_n51_wifi_core_code_fffffff00804be18:
// 0xfffffff00804be18: b #0xfffffff00804bea4
b _n51_wifi_core_code_fffffff00804bea4
.globl _n51_wifi_core_code_fffffff00804be1c
_n51_wifi_core_code_fffffff00804be1c:
// 0xfffffff00804be1c: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff00804be20
_n51_wifi_core_code_fffffff00804be20:
// 0xfffffff00804be20: b.lt #0xfffffff00804be2c
b.lt _n51_wifi_core_code_fffffff00804be2c
.globl _n51_wifi_core_code_fffffff00804be24
_n51_wifi_core_code_fffffff00804be24:
// 0xfffffff00804be24: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff00804be28
_n51_wifi_core_code_fffffff00804be28:
// 0xfffffff00804be28: tbnz w8, #7, #0xfffffff00804bed8
tbnz w8, #7, _n51_wifi_core_code_fffffff00804bed8
.globl _n51_wifi_core_code_fffffff00804be2c
_n51_wifi_core_code_fffffff00804be2c:
// 0xfffffff00804be2c: ldp x23, x21, [x19, #0x18]
ldp x23, x21, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804be30
_n51_wifi_core_code_fffffff00804be30:
// 0xfffffff00804be30: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00804be34
_n51_wifi_core_code_fffffff00804be34:
// 0xfffffff00804be34: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00804be38
_n51_wifi_core_code_fffffff00804be38:
// 0xfffffff00804be38: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00804be3c
_n51_wifi_core_code_fffffff00804be3c:
// 0xfffffff00804be3c: bl #0xfffffff00804e70c
bl _n51_wifi_core_code_fffffff00804e70c
.globl _n51_wifi_core_code_fffffff00804be40
_n51_wifi_core_code_fffffff00804be40:
// 0xfffffff00804be40: cbz x0, #0xfffffff00804be78
cbz x0, _n51_wifi_core_code_fffffff00804be78
.globl _n51_wifi_core_code_fffffff00804be44
_n51_wifi_core_code_fffffff00804be44:
// 0xfffffff00804be44: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff00804be48
_n51_wifi_core_code_fffffff00804be48:
// 0xfffffff00804be48: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff00804be4c
_n51_wifi_core_code_fffffff00804be4c:
// 0xfffffff00804be4c: add x24, x0, #1
add x24, x0, #1
.globl _n51_wifi_core_code_fffffff00804be50
_n51_wifi_core_code_fffffff00804be50:
// 0xfffffff00804be50: sub x8, x23, x22
sub x8, x23, x22
.globl _n51_wifi_core_code_fffffff00804be54
_n51_wifi_core_code_fffffff00804be54:
// 0xfffffff00804be54: mvn x9, x0
mvn x9, x0
.globl _n51_wifi_core_code_fffffff00804be58
_n51_wifi_core_code_fffffff00804be58:
// 0xfffffff00804be58: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff00804be5c
_n51_wifi_core_code_fffffff00804be5c:
// 0xfffffff00804be5c: add x2, x8, x21
add x2, x8, x21
.globl _n51_wifi_core_code_fffffff00804be60
_n51_wifi_core_code_fffffff00804be60:
// 0xfffffff00804be60: add x1, x22, x24
add x1, x22, x24
.globl _n51_wifi_core_code_fffffff00804be64
_n51_wifi_core_code_fffffff00804be64:
// 0xfffffff00804be64: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804be68
_n51_wifi_core_code_fffffff00804be68:
// 0xfffffff00804be68: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff00804be6c
_n51_wifi_core_code_fffffff00804be6c:
// 0xfffffff00804be6c: ldr x8, [x19, #0x20]
ldr x8, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804be70
_n51_wifi_core_code_fffffff00804be70:
// 0xfffffff00804be70: sub x8, x8, x24
sub x8, x8, x24
.globl _n51_wifi_core_code_fffffff00804be74
_n51_wifi_core_code_fffffff00804be74:
// 0xfffffff00804be74: str x8, [x19, #0x20]
str x8, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804be78
_n51_wifi_core_code_fffffff00804be78:
// 0xfffffff00804be78: ldp x8, x9, [x19, #8]
ldp x8, x9, [x19, #8]
.globl _n51_wifi_core_code_fffffff00804be7c
_n51_wifi_core_code_fffffff00804be7c:
// 0xfffffff00804be7c: add x0, x8, x9
add x0, x8, x9
.globl _n51_wifi_core_code_fffffff00804be80
_n51_wifi_core_code_fffffff00804be80:
// 0xfffffff00804be80: add x1, sp, #0x28
add x1, sp, #0x28
.globl _n51_wifi_core_code_fffffff00804be84
_n51_wifi_core_code_fffffff00804be84:
// 0xfffffff00804be84: mov x3, #-1
mov x3, #-1
.globl _n51_wifi_core_code_fffffff00804be88
_n51_wifi_core_code_fffffff00804be88:
// 0xfffffff00804be88: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff00804be8c
_n51_wifi_core_code_fffffff00804be8c:
// 0xfffffff00804be8c: bl #0xfffffff00771c6d4
bl ___strlcpy_chk
.globl _n51_wifi_core_code_fffffff00804be90
_n51_wifi_core_code_fffffff00804be90:
// 0xfffffff00804be90: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff00804be94
_n51_wifi_core_code_fffffff00804be94:
// 0xfffffff00804be94: ldr x8, [x19, #0x10]
ldr x8, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804be98
_n51_wifi_core_code_fffffff00804be98:
// 0xfffffff00804be98: add x8, x0, x8
add x8, x0, x8
.globl _n51_wifi_core_code_fffffff00804be9c
_n51_wifi_core_code_fffffff00804be9c:
// 0xfffffff00804be9c: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff00804bea0
_n51_wifi_core_code_fffffff00804bea0:
// 0xfffffff00804bea0: str x8, [x19, #0x10]
str x8, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804bea4
_n51_wifi_core_code_fffffff00804bea4:
// 0xfffffff00804bea4: ldur x8, [x29, #-0x38]
ldur x8, [x29, #-0x38]
.globl _n51_wifi_core_code_fffffff00804bea8
_n51_wifi_core_code_fffffff00804bea8:
// 0xfffffff00804bea8: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff00804beac
_n51_wifi_core_code_fffffff00804beac:
// 0xfffffff00804beac: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804beb0
_n51_wifi_core_code_fffffff00804beb0:
// 0xfffffff00804beb0: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff00804beb4
_n51_wifi_core_code_fffffff00804beb4:
// 0xfffffff00804beb4: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff00804beb8
_n51_wifi_core_code_fffffff00804beb8:
// 0xfffffff00804beb8: b.ne #0xfffffff00804bf04
b.ne _n51_wifi_core_code_fffffff00804bf04
.globl _n51_wifi_core_code_fffffff00804bebc
_n51_wifi_core_code_fffffff00804bebc:
// 0xfffffff00804bebc: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804bec0
_n51_wifi_core_code_fffffff00804bec0:
// 0xfffffff00804bec0: ldp x29, x30, [sp, #0xa0]
ldp x29, x30, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804bec4
_n51_wifi_core_code_fffffff00804bec4:
// 0xfffffff00804bec4: ldp x20, x19, [sp, #0x90]
ldp x20, x19, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00804bec8
_n51_wifi_core_code_fffffff00804bec8:
// 0xfffffff00804bec8: ldp x22, x21, [sp, #0x80]
ldp x22, x21, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804becc
_n51_wifi_core_code_fffffff00804becc:
// 0xfffffff00804becc: ldp x24, x23, [sp, #0x70]
ldp x24, x23, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804bed0
_n51_wifi_core_code_fffffff00804bed0:
// 0xfffffff00804bed0: add sp, sp, #0xb0
add sp, sp, #0xb0
.globl _n51_wifi_core_code_fffffff00804bed4
_n51_wifi_core_code_fffffff00804bed4:
// 0xfffffff00804bed4: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804bed8
_n51_wifi_core_code_fffffff00804bed8:
// 0xfffffff00804bed8: add x8, sp, #0x28
add x8, sp, #0x28
.globl _n51_wifi_core_code_fffffff00804bedc
_n51_wifi_core_code_fffffff00804bedc:
// 0xfffffff00804bedc: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804bee0
_n51_wifi_core_code_fffffff00804bee0:
// 0xfffffff00804bee0: mov w8, #0x567
mov w8, #0x567
.globl _n51_wifi_core_code_fffffff00804bee4
_n51_wifi_core_code_fffffff00804bee4:
// 0xfffffff00804bee4: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bee8
_n51_wifi_core_code_fffffff00804bee8:
// 0xfffffff00804bee8: add x9, x9, #0xf57
adrp x9, L_n51_provision_string_fffffff007254f57@PAGE
add x9, x9, L_n51_provision_string_fffffff007254f57@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804beec
_n51_wifi_core_code_fffffff00804beec:
// 0xfffffff00804beec: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804bef0
_n51_wifi_core_code_fffffff00804bef0:
// 0xfffffff00804bef0: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bef4
_n51_wifi_core_code_fffffff00804bef4:
// 0xfffffff00804bef4: add x2, x2, #0xf6b
adrp x2, L_n51_provision_string_fffffff007254f6b@PAGE
add x2, x2, L_n51_provision_string_fffffff007254f6b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bef8
_n51_wifi_core_code_fffffff00804bef8:
// 0xfffffff00804bef8: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804befc
_n51_wifi_core_code_fffffff00804befc:
// 0xfffffff00804befc: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804bf00
_n51_wifi_core_code_fffffff00804bf00:
// 0xfffffff00804bf00: b #0xfffffff00804be2c
b _n51_wifi_core_code_fffffff00804be2c
.globl _n51_wifi_core_code_fffffff00804bf04
_n51_wifi_core_code_fffffff00804bf04:
// 0xfffffff00804bf04: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff00804bf08
_n51_wifi_core_code_fffffff00804bf08:
// 0xfffffff00804bf08: sub sp, sp, #0x90
sub sp, sp, #0x90
.globl _n51_wifi_core_code_fffffff00804bf0c
_n51_wifi_core_code_fffffff00804bf0c:
// 0xfffffff00804bf0c: stp x28, x27, [sp, #0x30]
stp x28, x27, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804bf10
_n51_wifi_core_code_fffffff00804bf10:
// 0xfffffff00804bf10: stp x26, x25, [sp, #0x40]
stp x26, x25, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804bf14
_n51_wifi_core_code_fffffff00804bf14:
// 0xfffffff00804bf14: stp x24, x23, [sp, #0x50]
stp x24, x23, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804bf18
_n51_wifi_core_code_fffffff00804bf18:
// 0xfffffff00804bf18: stp x22, x21, [sp, #0x60]
stp x22, x21, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804bf1c
_n51_wifi_core_code_fffffff00804bf1c:
// 0xfffffff00804bf1c: stp x20, x19, [sp, #0x70]
stp x20, x19, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804bf20
_n51_wifi_core_code_fffffff00804bf20:
// 0xfffffff00804bf20: stp x29, x30, [sp, #0x80]
stp x29, x30, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804bf24
_n51_wifi_core_code_fffffff00804bf24:
// 0xfffffff00804bf24: add x29, sp, #0x80
add x29, sp, #0x80
.globl _n51_wifi_core_code_fffffff00804bf28
_n51_wifi_core_code_fffffff00804bf28:
// 0xfffffff00804bf28: mov w23, #0x2be
mov w23, #0x2be
.globl _n51_wifi_core_code_fffffff00804bf2c
_n51_wifi_core_code_fffffff00804bf2c:
// 0xfffffff00804bf2c: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804bf30
_n51_wifi_core_code_fffffff00804bf30:
// 0xfffffff00804bf30: cbz x1, #0xfffffff00804bfcc
cbz x1, _n51_wifi_core_code_fffffff00804bfcc
.globl _n51_wifi_core_code_fffffff00804bf34
_n51_wifi_core_code_fffffff00804bf34:
// 0xfffffff00804bf34: mov x21, x3
mov x21, x3
.globl _n51_wifi_core_code_fffffff00804bf38
_n51_wifi_core_code_fffffff00804bf38:
// 0xfffffff00804bf38: mov x26, x2
mov x26, x2
.globl _n51_wifi_core_code_fffffff00804bf3c
_n51_wifi_core_code_fffffff00804bf3c:
// 0xfffffff00804bf3c: mov x24, x1
mov x24, x1
.globl _n51_wifi_core_code_fffffff00804bf40
_n51_wifi_core_code_fffffff00804bf40:
// 0xfffffff00804bf40: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff00804bf44
_n51_wifi_core_code_fffffff00804bf44:
// 0xfffffff00804bf44: ldr x22, [x3]
ldr x22, [x3]
.globl _n51_wifi_core_code_fffffff00804bf48
_n51_wifi_core_code_fffffff00804bf48:
// 0xfffffff00804bf48: ldr x27, [x3, #0x10]
ldr x27, [x3, #0x10]
.globl _n51_wifi_core_code_fffffff00804bf4c
_n51_wifi_core_code_fffffff00804bf4c:
// 0xfffffff00804bf4c: mov w20, #0xc8
mov w20, #0xc8
.globl _n51_wifi_core_code_fffffff00804bf50
_n51_wifi_core_code_fffffff00804bf50:
// 0xfffffff00804bf50: mov w0, #0xc8
mov w0, #0xc8
.globl _n51_wifi_core_code_fffffff00804bf54
_n51_wifi_core_code_fffffff00804bf54:
// 0xfffffff00804bf54: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff00804bf58
_n51_wifi_core_code_fffffff00804bf58:
// 0xfffffff00804bf58: cmp x0, #0
cmp x0, #0
.globl _n51_wifi_core_code_fffffff00804bf5c
_n51_wifi_core_code_fffffff00804bf5c:
// 0xfffffff00804bf5c: csel x20, xzr, x20, eq
csel x20, xzr, x20, eq
.globl _n51_wifi_core_code_fffffff00804bf60
_n51_wifi_core_code_fffffff00804bf60:
// 0xfffffff00804bf60: cbz x0, #0xfffffff00804bfd4
cbz x0, _n51_wifi_core_code_fffffff00804bfd4
.globl _n51_wifi_core_code_fffffff00804bf64
_n51_wifi_core_code_fffffff00804bf64:
// 0xfffffff00804bf64: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804bf68
_n51_wifi_core_code_fffffff00804bf68:
// 0xfffffff00804bf68: sub x8, x22, x27
sub x8, x22, x27
.globl _n51_wifi_core_code_fffffff00804bf6c
_n51_wifi_core_code_fffffff00804bf6c:
// 0xfffffff00804bf6c: sub x22, x8, #2
sub x22, x8, #2
.globl _n51_wifi_core_code_fffffff00804bf70
_n51_wifi_core_code_fffffff00804bf70:
// 0xfffffff00804bf70: stp x24, x26, [sp]
stp x24, x26, [sp]
.globl _n51_wifi_core_code_fffffff00804bf74
_n51_wifi_core_code_fffffff00804bf74:
// 0xfffffff00804bf74: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bf78
_n51_wifi_core_code_fffffff00804bf78:
// 0xfffffff00804bf78: add x2, x2, #0xf8d
adrp x2, L_n51_provision_string_fffffff007254f8d@PAGE
add x2, x2, L_n51_provision_string_fffffff007254f8d@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bf7c
_n51_wifi_core_code_fffffff00804bf7c:
// 0xfffffff00804bf7c: mov w1, #0xc8
mov w1, #0xc8
.globl _n51_wifi_core_code_fffffff00804bf80
_n51_wifi_core_code_fffffff00804bf80:
// 0xfffffff00804bf80: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804bf84
_n51_wifi_core_code_fffffff00804bf84:
// 0xfffffff00804bf84: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00804bf88
_n51_wifi_core_code_fffffff00804bf88:
// 0xfffffff00804bf88: ldr x0, [x25, #0x18]
ldr x0, [x25, #0x18]
.globl _n51_wifi_core_code_fffffff00804bf8c
_n51_wifi_core_code_fffffff00804bf8c:
// 0xfffffff00804bf8c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804bf90
_n51_wifi_core_code_fffffff00804bf90:
// 0xfffffff00804bf90: ldr w10, [x9, #8]
ldr w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804bf94
_n51_wifi_core_code_fffffff00804bf94:
// 0xfffffff00804bf94: cmp x22, w8, uxtw
cmp x22, w8, uxtw
.globl _n51_wifi_core_code_fffffff00804bf98
_n51_wifi_core_code_fffffff00804bf98:
// 0xfffffff00804bf98: b.hs #0xfffffff00804bfdc
b.hs _n51_wifi_core_code_fffffff00804bfdc
.globl _n51_wifi_core_code_fffffff00804bf9c
_n51_wifi_core_code_fffffff00804bf9c:
// 0xfffffff00804bf9c: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff00804bfa0
_n51_wifi_core_code_fffffff00804bfa0:
// 0xfffffff00804bfa0: b.lt #0xfffffff00804c064
b.lt _n51_wifi_core_code_fffffff00804c064
.globl _n51_wifi_core_code_fffffff00804bfa4
_n51_wifi_core_code_fffffff00804bfa4:
// 0xfffffff00804bfa4: stp x8, x22, [sp, #0x18]
stp x8, x22, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804bfa8
_n51_wifi_core_code_fffffff00804bfa8:
// 0xfffffff00804bfa8: mov w8, #0x59e
mov w8, #0x59e
.globl _n51_wifi_core_code_fffffff00804bfac
_n51_wifi_core_code_fffffff00804bfac:
// 0xfffffff00804bfac: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bfb0
_n51_wifi_core_code_fffffff00804bfb0:
// 0xfffffff00804bfb0: add x9, x9, #0xf93
adrp x9, L_n51_provision_string_fffffff007254f93@PAGE
add x9, x9, L_n51_provision_string_fffffff007254f93@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bfb4
_n51_wifi_core_code_fffffff00804bfb4:
// 0xfffffff00804bfb4: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804bfb8
_n51_wifi_core_code_fffffff00804bfb8:
// 0xfffffff00804bfb8: stp x8, x19, [sp, #8]
stp x8, x19, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804bfbc
_n51_wifi_core_code_fffffff00804bfbc:
// 0xfffffff00804bfbc: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804bfc0
_n51_wifi_core_code_fffffff00804bfc0:
// 0xfffffff00804bfc0: add x1, x1, #0xf27
adrp x1, L_n51_provision_string_fffffff007254f27@PAGE
add x1, x1, L_n51_provision_string_fffffff007254f27@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804bfc4
_n51_wifi_core_code_fffffff00804bfc4:
// 0xfffffff00804bfc4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804bfc8
_n51_wifi_core_code_fffffff00804bfc8:
// 0xfffffff00804bfc8: b #0xfffffff00804c064
b _n51_wifi_core_code_fffffff00804c064
.globl _n51_wifi_core_code_fffffff00804bfcc
_n51_wifi_core_code_fffffff00804bfcc:
// 0xfffffff00804bfcc: add w23, w23, #4
add w23, w23, #4
.globl _n51_wifi_core_code_fffffff00804bfd0
_n51_wifi_core_code_fffffff00804bfd0:
// 0xfffffff00804bfd0: b #0xfffffff00804c070
b _n51_wifi_core_code_fffffff00804c070
.globl _n51_wifi_core_code_fffffff00804bfd4
_n51_wifi_core_code_fffffff00804bfd4:
// 0xfffffff00804bfd4: sub w23, w23, #1
sub w23, w23, #1
.globl _n51_wifi_core_code_fffffff00804bfd8
_n51_wifi_core_code_fffffff00804bfd8:
// 0xfffffff00804bfd8: b #0xfffffff00804c070
b _n51_wifi_core_code_fffffff00804c070
.globl _n51_wifi_core_code_fffffff00804bfdc
_n51_wifi_core_code_fffffff00804bfdc:
// 0xfffffff00804bfdc: cmp w10, #4
cmp w10, #4
.globl _n51_wifi_core_code_fffffff00804bfe0
_n51_wifi_core_code_fffffff00804bfe0:
// 0xfffffff00804bfe0: b.lt #0xfffffff00804bfec
b.lt _n51_wifi_core_code_fffffff00804bfec
.globl _n51_wifi_core_code_fffffff00804bfe4
_n51_wifi_core_code_fffffff00804bfe4:
// 0xfffffff00804bfe4: ldrb w8, [x9, #0x20]
ldrb w8, [x9, #0x20]
.globl _n51_wifi_core_code_fffffff00804bfe8
_n51_wifi_core_code_fffffff00804bfe8:
// 0xfffffff00804bfe8: tbnz w8, #7, #0xfffffff00804c094
tbnz w8, #7, _n51_wifi_core_code_fffffff00804c094
.globl _n51_wifi_core_code_fffffff00804bfec
_n51_wifi_core_code_fffffff00804bfec:
// 0xfffffff00804bfec: ldp x25, x23, [x21, #0x18]
ldp x25, x23, [x21, #0x18]
.globl _n51_wifi_core_code_fffffff00804bff0
_n51_wifi_core_code_fffffff00804bff0:
// 0xfffffff00804bff0: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff00804bff4
_n51_wifi_core_code_fffffff00804bff4:
// 0xfffffff00804bff4: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff00804bff8
_n51_wifi_core_code_fffffff00804bff8:
// 0xfffffff00804bff8: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff00804bffc
_n51_wifi_core_code_fffffff00804bffc:
// 0xfffffff00804bffc: bl #0xfffffff00804e70c
bl _n51_wifi_core_code_fffffff00804e70c
.globl _n51_wifi_core_code_fffffff00804c000
_n51_wifi_core_code_fffffff00804c000:
// 0xfffffff00804c000: cbz x0, #0xfffffff00804c038
cbz x0, _n51_wifi_core_code_fffffff00804c038
.globl _n51_wifi_core_code_fffffff00804c004
_n51_wifi_core_code_fffffff00804c004:
// 0xfffffff00804c004: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff00804c008
_n51_wifi_core_code_fffffff00804c008:
// 0xfffffff00804c008: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff00804c00c
_n51_wifi_core_code_fffffff00804c00c:
// 0xfffffff00804c00c: add x26, x0, #1
add x26, x0, #1
.globl _n51_wifi_core_code_fffffff00804c010
_n51_wifi_core_code_fffffff00804c010:
// 0xfffffff00804c010: sub x8, x25, x24
sub x8, x25, x24
.globl _n51_wifi_core_code_fffffff00804c014
_n51_wifi_core_code_fffffff00804c014:
// 0xfffffff00804c014: mvn x9, x0
mvn x9, x0
.globl _n51_wifi_core_code_fffffff00804c018
_n51_wifi_core_code_fffffff00804c018:
// 0xfffffff00804c018: add x8, x8, x9
add x8, x8, x9
.globl _n51_wifi_core_code_fffffff00804c01c
_n51_wifi_core_code_fffffff00804c01c:
// 0xfffffff00804c01c: add x2, x8, x23
add x2, x8, x23
.globl _n51_wifi_core_code_fffffff00804c020
_n51_wifi_core_code_fffffff00804c020:
// 0xfffffff00804c020: add x1, x24, x26
add x1, x24, x26
.globl _n51_wifi_core_code_fffffff00804c024
_n51_wifi_core_code_fffffff00804c024:
// 0xfffffff00804c024: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff00804c028
_n51_wifi_core_code_fffffff00804c028:
// 0xfffffff00804c028: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff00804c02c
_n51_wifi_core_code_fffffff00804c02c:
// 0xfffffff00804c02c: ldr x8, [x21, #0x20]
ldr x8, [x21, #0x20]
.globl _n51_wifi_core_code_fffffff00804c030
_n51_wifi_core_code_fffffff00804c030:
// 0xfffffff00804c030: sub x8, x8, x26
sub x8, x8, x26
.globl _n51_wifi_core_code_fffffff00804c034
_n51_wifi_core_code_fffffff00804c034:
// 0xfffffff00804c034: str x8, [x21, #0x20]
str x8, [x21, #0x20]
.globl _n51_wifi_core_code_fffffff00804c038
_n51_wifi_core_code_fffffff00804c038:
// 0xfffffff00804c038: ldp x8, x9, [x21, #8]
ldp x8, x9, [x21, #8]
.globl _n51_wifi_core_code_fffffff00804c03c
_n51_wifi_core_code_fffffff00804c03c:
// 0xfffffff00804c03c: add x0, x8, x9
add x0, x8, x9
.globl _n51_wifi_core_code_fffffff00804c040
_n51_wifi_core_code_fffffff00804c040:
// 0xfffffff00804c040: mov x3, #-1
mov x3, #-1
.globl _n51_wifi_core_code_fffffff00804c044
_n51_wifi_core_code_fffffff00804c044:
// 0xfffffff00804c044: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00804c048
_n51_wifi_core_code_fffffff00804c048:
// 0xfffffff00804c048: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff00804c04c
_n51_wifi_core_code_fffffff00804c04c:
// 0xfffffff00804c04c: bl #0xfffffff00771c6d4
bl ___strlcpy_chk
.globl _n51_wifi_core_code_fffffff00804c050
_n51_wifi_core_code_fffffff00804c050:
// 0xfffffff00804c050: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff00804c054
_n51_wifi_core_code_fffffff00804c054:
// 0xfffffff00804c054: ldr x8, [x21, #0x10]
ldr x8, [x21, #0x10]
.globl _n51_wifi_core_code_fffffff00804c058
_n51_wifi_core_code_fffffff00804c058:
// 0xfffffff00804c058: add x8, x0, x8
add x8, x0, x8
.globl _n51_wifi_core_code_fffffff00804c05c
_n51_wifi_core_code_fffffff00804c05c:
// 0xfffffff00804c05c: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff00804c060
_n51_wifi_core_code_fffffff00804c060:
// 0xfffffff00804c060: str x8, [x21, #0x10]
str x8, [x21, #0x10]
.globl _n51_wifi_core_code_fffffff00804c064
_n51_wifi_core_code_fffffff00804c064:
// 0xfffffff00804c064: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804c068
_n51_wifi_core_code_fffffff00804c068:
// 0xfffffff00804c068: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804c06c
_n51_wifi_core_code_fffffff00804c06c:
// 0xfffffff00804c06c: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff00804c070
_n51_wifi_core_code_fffffff00804c070:
// 0xfffffff00804c070: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00804c074
_n51_wifi_core_code_fffffff00804c074:
// 0xfffffff00804c074: ldp x29, x30, [sp, #0x80]
ldp x29, x30, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804c078
_n51_wifi_core_code_fffffff00804c078:
// 0xfffffff00804c078: ldp x20, x19, [sp, #0x70]
ldp x20, x19, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804c07c
_n51_wifi_core_code_fffffff00804c07c:
// 0xfffffff00804c07c: ldp x22, x21, [sp, #0x60]
ldp x22, x21, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804c080
_n51_wifi_core_code_fffffff00804c080:
// 0xfffffff00804c080: ldp x24, x23, [sp, #0x50]
ldp x24, x23, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804c084
_n51_wifi_core_code_fffffff00804c084:
// 0xfffffff00804c084: ldp x26, x25, [sp, #0x40]
ldp x26, x25, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804c088
_n51_wifi_core_code_fffffff00804c088:
// 0xfffffff00804c088: ldp x28, x27, [sp, #0x30]
ldp x28, x27, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804c08c
_n51_wifi_core_code_fffffff00804c08c:
// 0xfffffff00804c08c: add sp, sp, #0x90
add sp, sp, #0x90
.globl _n51_wifi_core_code_fffffff00804c090
_n51_wifi_core_code_fffffff00804c090:
// 0xfffffff00804c090: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804c094
_n51_wifi_core_code_fffffff00804c094:
// 0xfffffff00804c094: mov w8, #0x5a2
mov w8, #0x5a2
.globl _n51_wifi_core_code_fffffff00804c098
_n51_wifi_core_code_fffffff00804c098:
// 0xfffffff00804c098: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c09c
_n51_wifi_core_code_fffffff00804c09c:
// 0xfffffff00804c09c: add x9, x9, #0xf93
adrp x9, L_n51_provision_string_fffffff007254f93@PAGE
add x9, x9, L_n51_provision_string_fffffff007254f93@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c0a0
_n51_wifi_core_code_fffffff00804c0a0:
// 0xfffffff00804c0a0: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804c0a4
_n51_wifi_core_code_fffffff00804c0a4:
// 0xfffffff00804c0a4: stp x8, x19, [sp, #8]
stp x8, x19, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804c0a8
_n51_wifi_core_code_fffffff00804c0a8:
// 0xfffffff00804c0a8: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c0ac
_n51_wifi_core_code_fffffff00804c0ac:
// 0xfffffff00804c0ac: add x2, x2, #0xf6b
adrp x2, L_n51_provision_string_fffffff007254f6b@PAGE
add x2, x2, L_n51_provision_string_fffffff007254f6b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c0b0
_n51_wifi_core_code_fffffff00804c0b0:
// 0xfffffff00804c0b0: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804c0b4
_n51_wifi_core_code_fffffff00804c0b4:
// 0xfffffff00804c0b4: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00804c0b8
_n51_wifi_core_code_fffffff00804c0b8:
// 0xfffffff00804c0b8: b #0xfffffff00804bfec
b _n51_wifi_core_code_fffffff00804bfec
.globl _n51_wifi_core_code_fffffff00804c0bc
_n51_wifi_core_code_fffffff00804c0bc:
// 0xfffffff00804c0bc: sub sp, sp, #0x1b0
sub sp, sp, #0x1b0
.globl _n51_wifi_core_code_fffffff00804c0c0
_n51_wifi_core_code_fffffff00804c0c0:
// 0xfffffff00804c0c0: stp x28, x27, [sp, #0x150]
stp x28, x27, [sp, #0x150]
.globl _n51_wifi_core_code_fffffff00804c0c4
_n51_wifi_core_code_fffffff00804c0c4:
// 0xfffffff00804c0c4: stp x26, x25, [sp, #0x160]
stp x26, x25, [sp, #0x160]
.globl _n51_wifi_core_code_fffffff00804c0c8
_n51_wifi_core_code_fffffff00804c0c8:
// 0xfffffff00804c0c8: stp x24, x23, [sp, #0x170]
stp x24, x23, [sp, #0x170]
.globl _n51_wifi_core_code_fffffff00804c0cc
_n51_wifi_core_code_fffffff00804c0cc:
// 0xfffffff00804c0cc: stp x22, x21, [sp, #0x180]
stp x22, x21, [sp, #0x180]
.globl _n51_wifi_core_code_fffffff00804c0d0
_n51_wifi_core_code_fffffff00804c0d0:
// 0xfffffff00804c0d0: stp x20, x19, [sp, #0x190]
stp x20, x19, [sp, #0x190]
.globl _n51_wifi_core_code_fffffff00804c0d4
_n51_wifi_core_code_fffffff00804c0d4:
// 0xfffffff00804c0d4: stp x29, x30, [sp, #0x1a0]
stp x29, x30, [sp, #0x1a0]
.globl _n51_wifi_core_code_fffffff00804c0d8
_n51_wifi_core_code_fffffff00804c0d8:
// 0xfffffff00804c0d8: add x29, sp, #0x1a0
add x29, sp, #0x1a0
.globl _n51_wifi_core_code_fffffff00804c0dc
_n51_wifi_core_code_fffffff00804c0dc:
// 0xfffffff00804c0dc: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff00804c0e0
_n51_wifi_core_code_fffffff00804c0e0:
// 0xfffffff00804c0e0: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff00804c0e4
_n51_wifi_core_code_fffffff00804c0e4:
// 0xfffffff00804c0e4: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00804c0e8
_n51_wifi_core_code_fffffff00804c0e8:
// 0xfffffff00804c0e8: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff00804c0ec
_n51_wifi_core_code_fffffff00804c0ec:
// 0xfffffff00804c0ec: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804c0f0
_n51_wifi_core_code_fffffff00804c0f0:
// 0xfffffff00804c0f0: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff00804c0f4
_n51_wifi_core_code_fffffff00804c0f4:
// 0xfffffff00804c0f4: stur x8, [x29, #-0x58]
stur x8, [x29, #-0x58]
.globl _n51_wifi_core_code_fffffff00804c0f8
_n51_wifi_core_code_fffffff00804c0f8:
// 0xfffffff00804c0f8: ldr x2, [x2, #0x18]
ldr x2, [x2, #0x18]
.globl _n51_wifi_core_code_fffffff00804c0fc
_n51_wifi_core_code_fffffff00804c0fc:
// 0xfffffff00804c0fc: str x2, [sp, #0xa0]
str x2, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804c100
_n51_wifi_core_code_fffffff00804c100:
// 0xfffffff00804c100: ldr x1, [x19, #0x10]
ldr x1, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804c104
_n51_wifi_core_code_fffffff00804c104:
// 0xfffffff00804c104: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804c108
_n51_wifi_core_code_fffffff00804c108:
// 0xfffffff00804c108: ldr x8, [x8, #0x148]
ldr x8, [x8, #336]
.globl _n51_wifi_core_code_fffffff00804c10c
_n51_wifi_core_code_fffffff00804c10c:
// 0xfffffff00804c10c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804c110
_n51_wifi_core_code_fffffff00804c110:
// 0xfffffff00804c110: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804c114
_n51_wifi_core_code_fffffff00804c114:
// 0xfffffff00804c114: stp x0, xzr, [sp, #0xa8]
stp x0, xzr, [sp, #0xa8]
.globl _n51_wifi_core_code_fffffff00804c118
_n51_wifi_core_code_fffffff00804c118:
// 0xfffffff00804c118: ldp x1, x2, [x19, #0x20]
ldp x1, x2, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804c11c
_n51_wifi_core_code_fffffff00804c11c:
// 0xfffffff00804c11c: str x2, [sp, #0xc0]
str x2, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff00804c120
_n51_wifi_core_code_fffffff00804c120:
// 0xfffffff00804c120: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804c124
_n51_wifi_core_code_fffffff00804c124:
// 0xfffffff00804c124: ldr x8, [x8, #0x148]
ldr x8, [x8, #336]
.globl _n51_wifi_core_code_fffffff00804c128
_n51_wifi_core_code_fffffff00804c128:
// 0xfffffff00804c128: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804c12c
_n51_wifi_core_code_fffffff00804c12c:
// 0xfffffff00804c12c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804c130
_n51_wifi_core_code_fffffff00804c130:
// 0xfffffff00804c130: str x0, [sp, #0xb8]
str x0, [sp, #0xb8]
.globl _n51_wifi_core_code_fffffff00804c134
_n51_wifi_core_code_fffffff00804c134:
// 0xfffffff00804c134: str wzr, [sp, #0x9c]
str wzr, [sp, #0x9c]
.globl _n51_wifi_core_code_fffffff00804c138
_n51_wifi_core_code_fffffff00804c138:
// 0xfffffff00804c138: ldrb w8, [x20, #0x32]
ldrb w8, [x20, #0x32]
.globl _n51_wifi_core_code_fffffff00804c13c
_n51_wifi_core_code_fffffff00804c13c:
// 0xfffffff00804c13c: tbnz w8, #1, #0xfffffff00804c168
tbnz w8, #1, _n51_wifi_core_code_fffffff00804c168
.globl _n51_wifi_core_code_fffffff00804c140
_n51_wifi_core_code_fffffff00804c140:
// 0xfffffff00804c140: adrp x0, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c144
_n51_wifi_core_code_fffffff00804c144:
// 0xfffffff00804c144: add x0, x0, #0xfa7
adrp x0, L_n51_provision_string_fffffff007254fa7@PAGE
add x0, x0, L_n51_provision_string_fffffff007254fa7@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c148
_n51_wifi_core_code_fffffff00804c148:
// 0xfffffff00804c148: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff00804c14c
_n51_wifi_core_code_fffffff00804c14c:
// 0xfffffff00804c14c: add x1, sp, #0x9c
add x1, sp, #0x9c
.globl _n51_wifi_core_code_fffffff00804c150
_n51_wifi_core_code_fffffff00804c150:
// 0xfffffff00804c150: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff00804c154
_n51_wifi_core_code_fffffff00804c154:
// 0xfffffff00804c154: cbz w0, #0xfffffff00804c228
cbz w0, _n51_wifi_core_code_fffffff00804c228
.globl _n51_wifi_core_code_fffffff00804c158
_n51_wifi_core_code_fffffff00804c158:
// 0xfffffff00804c158: ldr w8, [sp, #0x9c]
ldr w8, [sp, #0x9c]
.globl _n51_wifi_core_code_fffffff00804c15c
_n51_wifi_core_code_fffffff00804c15c:
// 0xfffffff00804c15c: add x22, sp, #0xc8
add x22, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c160
_n51_wifi_core_code_fffffff00804c160:
// 0xfffffff00804c160: cbnz w8, #0xfffffff00804c174
cbnz w8, _n51_wifi_core_code_fffffff00804c174
.globl _n51_wifi_core_code_fffffff00804c164
_n51_wifi_core_code_fffffff00804c164:
// 0xfffffff00804c164: b #0xfffffff00804c16c
b _n51_wifi_core_code_fffffff00804c16c
.globl _n51_wifi_core_code_fffffff00804c168
_n51_wifi_core_code_fffffff00804c168:
// 0xfffffff00804c168: add x22, sp, #0xc8
add x22, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c16c
_n51_wifi_core_code_fffffff00804c16c:
// 0xfffffff00804c16c: ldr w8, [x20, #0x158]
ldr w8, [x20, #0x158]
.globl _n51_wifi_core_code_fffffff00804c170
_n51_wifi_core_code_fffffff00804c170:
// 0xfffffff00804c170: str w8, [sp, #0x9c]
str w8, [sp, #0x9c]
.globl _n51_wifi_core_code_fffffff00804c174
_n51_wifi_core_code_fffffff00804c174:
// 0xfffffff00804c174: mov x10, #0
mov x10, #0
.globl _n51_wifi_core_code_fffffff00804c178
_n51_wifi_core_code_fffffff00804c178:
// 0xfffffff00804c178: mov w12, #0
mov w12, #0
.globl _n51_wifi_core_code_fffffff00804c17c
_n51_wifi_core_code_fffffff00804c17c:
// 0xfffffff00804c17c: mov w9, #0
mov w9, #0
.globl _n51_wifi_core_code_fffffff00804c180
_n51_wifi_core_code_fffffff00804c180:
// 0xfffffff00804c180: adrp x11, #0xfffffff007486000
nop
.globl _n51_wifi_core_code_fffffff00804c184
_n51_wifi_core_code_fffffff00804c184:
// 0xfffffff00804c184: add x11, x11, #0xdf8
adrp x11, L_n51_provision_baud@PAGE
add x11, x11, L_n51_provision_baud@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c188
_n51_wifi_core_code_fffffff00804c188:
// 0xfffffff00804c188: mov x13, x11
mov x13, x11
.globl _n51_wifi_core_code_fffffff00804c18c
_n51_wifi_core_code_fffffff00804c18c:
// 0xfffffff00804c18c: ldr w14, [x13], #0x10
ldr w14, [x13], #0x10
.globl _n51_wifi_core_code_fffffff00804c190
_n51_wifi_core_code_fffffff00804c190:
// 0xfffffff00804c190: sub w15, w14, w8
sub w15, w14, w8
.globl _n51_wifi_core_code_fffffff00804c194
_n51_wifi_core_code_fffffff00804c194:
// 0xfffffff00804c194: subs w14, w8, w14
subs w14, w8, w14
.globl _n51_wifi_core_code_fffffff00804c198
_n51_wifi_core_code_fffffff00804c198:
// 0xfffffff00804c198: csel w14, w14, w15, hi
csel w14, w14, w15, hi
.globl _n51_wifi_core_code_fffffff00804c19c
_n51_wifi_core_code_fffffff00804c19c:
// 0xfffffff00804c19c: cmp w12, #0
cmp w12, #0
.globl _n51_wifi_core_code_fffffff00804c1a0
_n51_wifi_core_code_fffffff00804c1a0:
// 0xfffffff00804c1a0: csel w12, w14, w12, eq
csel w12, w14, w12, eq
.globl _n51_wifi_core_code_fffffff00804c1a4
_n51_wifi_core_code_fffffff00804c1a4:
// 0xfffffff00804c1a4: cmp w12, w14
cmp w12, w14
.globl _n51_wifi_core_code_fffffff00804c1a8
_n51_wifi_core_code_fffffff00804c1a8:
// 0xfffffff00804c1a8: csel w9, w10, w9, hi
csel w9, w10, w9, hi
.globl _n51_wifi_core_code_fffffff00804c1ac
_n51_wifi_core_code_fffffff00804c1ac:
// 0xfffffff00804c1ac: csel w12, w14, w12, hi
csel w12, w14, w12, hi
.globl _n51_wifi_core_code_fffffff00804c1b0
_n51_wifi_core_code_fffffff00804c1b0:
// 0xfffffff00804c1b0: add x10, x10, #1
add x10, x10, #1
.globl _n51_wifi_core_code_fffffff00804c1b4
_n51_wifi_core_code_fffffff00804c1b4:
// 0xfffffff00804c1b4: cmp x10, #8
cmp x10, #8
.globl _n51_wifi_core_code_fffffff00804c1b8
_n51_wifi_core_code_fffffff00804c1b8:
// 0xfffffff00804c1b8: b.ne #0xfffffff00804c18c
b.ne _n51_wifi_core_code_fffffff00804c18c
.globl _n51_wifi_core_code_fffffff00804c1bc
_n51_wifi_core_code_fffffff00804c1bc:
// 0xfffffff00804c1bc: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff00804c1c0
_n51_wifi_core_code_fffffff00804c1c0:
// 0xfffffff00804c1c0: mov w9, w9
mov w9, w9
.globl _n51_wifi_core_code_fffffff00804c1c4
_n51_wifi_core_code_fffffff00804c1c4:
// 0xfffffff00804c1c4: lsl x9, x9, #4
lsl x9, x9, #4
.globl _n51_wifi_core_code_fffffff00804c1c8
_n51_wifi_core_code_fffffff00804c1c8:
// 0xfffffff00804c1c8: ldr w10, [x11, x9]
ldr w10, [x11, x9]
.globl _n51_wifi_core_code_fffffff00804c1cc
_n51_wifi_core_code_fffffff00804c1cc:
// 0xfffffff00804c1cc: add x9, x11, #8
add x9, x11, #8
.globl _n51_wifi_core_code_fffffff00804c1d0
_n51_wifi_core_code_fffffff00804c1d0:
// 0xfffffff00804c1d0: ldur w11, [x9, #-8]
ldur w11, [x9, #-8]
.globl _n51_wifi_core_code_fffffff00804c1d4
_n51_wifi_core_code_fffffff00804c1d4:
// 0xfffffff00804c1d4: cmp w11, w10
cmp w11, w10
.globl _n51_wifi_core_code_fffffff00804c1d8
_n51_wifi_core_code_fffffff00804c1d8:
// 0xfffffff00804c1d8: b.eq #0xfffffff00804c1f4
b.eq _n51_wifi_core_code_fffffff00804c1f4
.globl _n51_wifi_core_code_fffffff00804c1dc
_n51_wifi_core_code_fffffff00804c1dc:
// 0xfffffff00804c1dc: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff00804c1e0
_n51_wifi_core_code_fffffff00804c1e0:
// 0xfffffff00804c1e0: add x9, x9, #0x10
add x9, x9, #0x10
.globl _n51_wifi_core_code_fffffff00804c1e4
_n51_wifi_core_code_fffffff00804c1e4:
// 0xfffffff00804c1e4: cmp x8, #7
cmp x8, #7
.globl _n51_wifi_core_code_fffffff00804c1e8
_n51_wifi_core_code_fffffff00804c1e8:
// 0xfffffff00804c1e8: b.ls #0xfffffff00804c1d0
b.ls _n51_wifi_core_code_fffffff00804c1d0
.globl _n51_wifi_core_code_fffffff00804c1ec
_n51_wifi_core_code_fffffff00804c1ec:
// 0xfffffff00804c1ec: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff00804c1f0
_n51_wifi_core_code_fffffff00804c1f0:
// 0xfffffff00804c1f0: b #0xfffffff00804c1f8
b _n51_wifi_core_code_fffffff00804c1f8
.globl _n51_wifi_core_code_fffffff00804c1f4
_n51_wifi_core_code_fffffff00804c1f4:
// 0xfffffff00804c1f4: ldr x8, [x9]
ldr x8, [x9]
.globl _n51_wifi_core_code_fffffff00804c1f8
_n51_wifi_core_code_fffffff00804c1f8:
// 0xfffffff00804c1f8: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804c1fc
_n51_wifi_core_code_fffffff00804c1fc:
// 0xfffffff00804c1fc: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff00804c200
_n51_wifi_core_code_fffffff00804c200:
// 0xfffffff00804c200: add x2, x2, #0x382
adrp x2, L_n51_provision_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_provision_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c204
_n51_wifi_core_code_fffffff00804c204:
// 0xfffffff00804c204: mov w1, #0xa
mov w1, #0xa
.globl _n51_wifi_core_code_fffffff00804c208
_n51_wifi_core_code_fffffff00804c208:
// 0xfffffff00804c208: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804c20c
_n51_wifi_core_code_fffffff00804c20c:
// 0xfffffff00804c20c: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804c210
_n51_wifi_core_code_fffffff00804c210:
// 0xfffffff00804c210: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c214
_n51_wifi_core_code_fffffff00804c214:
// 0xfffffff00804c214: add x1, x1, #0xfb3
adrp x1, L_n51_provision_string_fffffff007254fb3@PAGE
add x1, x1, L_n51_provision_string_fffffff007254fb3@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c218
_n51_wifi_core_code_fffffff00804c218:
// 0xfffffff00804c218: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c21c
_n51_wifi_core_code_fffffff00804c21c:
// 0xfffffff00804c21c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c220
_n51_wifi_core_code_fffffff00804c220:
// 0xfffffff00804c220: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff00804c224
_n51_wifi_core_code_fffffff00804c224:
// 0xfffffff00804c224: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804c228
_n51_wifi_core_code_fffffff00804c228:
// 0xfffffff00804c228: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804c22c
_n51_wifi_core_code_fffffff00804c22c:
// 0xfffffff00804c22c: tbnz w8, #0, #0xfffffff00804c36c
tbnz w8, #0, _n51_wifi_core_code_fffffff00804c36c
.globl _n51_wifi_core_code_fffffff00804c230
_n51_wifi_core_code_fffffff00804c230:
// 0xfffffff00804c230: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804c234
_n51_wifi_core_code_fffffff00804c234:
// 0xfffffff00804c234: tbnz w8, #1, #0xfffffff00804c3c4
tbnz w8, #1, _n51_wifi_core_code_fffffff00804c3c4
.globl _n51_wifi_core_code_fffffff00804c238
_n51_wifi_core_code_fffffff00804c238:
// 0xfffffff00804c238: tbnz w8, #3, #0xfffffff00804c4c8
tbnz w8, #3, _n51_wifi_core_code_fffffff00804c4c8
.globl _n51_wifi_core_code_fffffff00804c23c
_n51_wifi_core_code_fffffff00804c23c:
// 0xfffffff00804c23c: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804c240
_n51_wifi_core_code_fffffff00804c240:
// 0xfffffff00804c240: tbnz w8, #4, #0xfffffff00804c5cc
tbnz w8, #4, _n51_wifi_core_code_fffffff00804c5cc
.globl _n51_wifi_core_code_fffffff00804c244
_n51_wifi_core_code_fffffff00804c244:
// 0xfffffff00804c244: tbnz w8, #2, #0xfffffff00804c7cc
tbnz w8, #2, _n51_wifi_core_code_fffffff00804c7cc
.globl _n51_wifi_core_code_fffffff00804c248
_n51_wifi_core_code_fffffff00804c248:
// 0xfffffff00804c248: mov w24, #0x2be
mov w24, #0x2be
.globl _n51_wifi_core_code_fffffff00804c24c
_n51_wifi_core_code_fffffff00804c24c:
// 0xfffffff00804c24c: movk w24, #0xe000, lsl #16
movk w24, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804c250
_n51_wifi_core_code_fffffff00804c250:
// 0xfffffff00804c250: tbnz w8, #5, #0xfffffff00804c90c
tbnz w8, #5, _n51_wifi_core_code_fffffff00804c90c
.globl _n51_wifi_core_code_fffffff00804c254
_n51_wifi_core_code_fffffff00804c254:
// 0xfffffff00804c254: tbnz w8, #6, #0xfffffff00804ca10
tbnz w8, #6, _n51_wifi_core_code_fffffff00804ca10
.globl _n51_wifi_core_code_fffffff00804c258
_n51_wifi_core_code_fffffff00804c258:
// 0xfffffff00804c258: tbnz w8, #7, #0xfffffff00804cb68
tbnz w8, #7, _n51_wifi_core_code_fffffff00804cb68
.globl _n51_wifi_core_code_fffffff00804c25c
_n51_wifi_core_code_fffffff00804c25c:
// 0xfffffff00804c25c: ldrb w8, [x20, #0x26c]
ldrb w8, [x20, #0x26c]
.globl _n51_wifi_core_code_fffffff00804c260
_n51_wifi_core_code_fffffff00804c260:
// 0xfffffff00804c260: tbnz w8, #7, #0xfffffff00804c270
tbnz w8, #7, _n51_wifi_core_code_fffffff00804c270
.globl _n51_wifi_core_code_fffffff00804c264
_n51_wifi_core_code_fffffff00804c264:
// 0xfffffff00804c264: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804c268
_n51_wifi_core_code_fffffff00804c268:
// 0xfffffff00804c268: tbnz w8, #8, #0xfffffff00804cfa4
tbnz w8, #8, _n51_wifi_core_code_fffffff00804cfa4
.globl _n51_wifi_core_code_fffffff00804c26c
_n51_wifi_core_code_fffffff00804c26c:
// 0xfffffff00804c26c: tbnz w8, #9, #0xfffffff00804d198
tbnz w8, #9, _n51_wifi_core_code_fffffff00804d198
.globl _n51_wifi_core_code_fffffff00804c270
_n51_wifi_core_code_fffffff00804c270:
// 0xfffffff00804c270: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804c274
_n51_wifi_core_code_fffffff00804c274:
// 0xfffffff00804c274: tbnz w8, #0xa, #0xfffffff00804ccb4
tbnz w8, #0xa, _n51_wifi_core_code_fffffff00804ccb4
.globl _n51_wifi_core_code_fffffff00804c278
_n51_wifi_core_code_fffffff00804c278:
// 0xfffffff00804c278: tbnz w8, #0x10, #0xfffffff00804ccfc
tbnz w8, #0x10, _n51_wifi_core_code_fffffff00804ccfc
.globl _n51_wifi_core_code_fffffff00804c27c
_n51_wifi_core_code_fffffff00804c27c:
// 0xfffffff00804c27c: tbnz w8, #0xc, #0xfffffff00804cd90
tbnz w8, #0xc, _n51_wifi_core_code_fffffff00804cd90
.globl _n51_wifi_core_code_fffffff00804c280
_n51_wifi_core_code_fffffff00804c280:
// 0xfffffff00804c280: tbnz w8, #0xd, #0xfffffff00804ce4c
tbnz w8, #0xd, _n51_wifi_core_code_fffffff00804ce4c
.globl _n51_wifi_core_code_fffffff00804c284
_n51_wifi_core_code_fffffff00804c284:
// 0xfffffff00804c284: tbnz w8, #0xe, #0xfffffff00804cee4
tbnz w8, #0xe, _n51_wifi_core_code_fffffff00804cee4
.globl _n51_wifi_core_code_fffffff00804c288
_n51_wifi_core_code_fffffff00804c288:
// 0xfffffff00804c288: tbz w8, #0xf, #0xfffffff00804c31c
tbz w8, #0xf, _n51_wifi_core_code_fffffff00804c31c
.globl _n51_wifi_core_code_fffffff00804c28c
_n51_wifi_core_code_fffffff00804c28c:
// 0xfffffff00804c28c: add x3, x20, #0x23c
add x3, x20, #0x23c
.globl _n51_wifi_core_code_fffffff00804c290
_n51_wifi_core_code_fffffff00804c290:
// 0xfffffff00804c290: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c294
_n51_wifi_core_code_fffffff00804c294:
// 0xfffffff00804c294: add x5, x5, #0x2b2
adrp x5, L_n51_provision_string_fffffff0072552b2@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552b2@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c298
_n51_wifi_core_code_fffffff00804c298:
// 0xfffffff00804c298: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804c29c
_n51_wifi_core_code_fffffff00804c29c:
// 0xfffffff00804c29c: mov w4, #0xc
mov w4, #0xc
.globl _n51_wifi_core_code_fffffff00804c2a0
_n51_wifi_core_code_fffffff00804c2a0:
// 0xfffffff00804c2a0: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c2a4
_n51_wifi_core_code_fffffff00804c2a4:
// 0xfffffff00804c2a4: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c2a8
_n51_wifi_core_code_fffffff00804c2a8:
// 0xfffffff00804c2a8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c2ac
_n51_wifi_core_code_fffffff00804c2ac:
// 0xfffffff00804c2ac: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804c2b0
_n51_wifi_core_code_fffffff00804c2b0:
// 0xfffffff00804c2b0: add x3, x20, #0x248
add x3, x20, #0x248
.globl _n51_wifi_core_code_fffffff00804c2b4
_n51_wifi_core_code_fffffff00804c2b4:
// 0xfffffff00804c2b4: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c2b8
_n51_wifi_core_code_fffffff00804c2b8:
// 0xfffffff00804c2b8: add x5, x5, #0x2c1
adrp x5, L_n51_provision_string_fffffff0072552c1@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552c1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c2bc
_n51_wifi_core_code_fffffff00804c2bc:
// 0xfffffff00804c2bc: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804c2c0
_n51_wifi_core_code_fffffff00804c2c0:
// 0xfffffff00804c2c0: mov w4, #0xc
mov w4, #0xc
.globl _n51_wifi_core_code_fffffff00804c2c4
_n51_wifi_core_code_fffffff00804c2c4:
// 0xfffffff00804c2c4: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c2c8
_n51_wifi_core_code_fffffff00804c2c8:
// 0xfffffff00804c2c8: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c2cc
_n51_wifi_core_code_fffffff00804c2cc:
// 0xfffffff00804c2cc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c2d0
_n51_wifi_core_code_fffffff00804c2d0:
// 0xfffffff00804c2d0: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804c2d4
_n51_wifi_core_code_fffffff00804c2d4:
// 0xfffffff00804c2d4: add x3, x20, #0x254
add x3, x20, #0x254
.globl _n51_wifi_core_code_fffffff00804c2d8
_n51_wifi_core_code_fffffff00804c2d8:
// 0xfffffff00804c2d8: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c2dc
_n51_wifi_core_code_fffffff00804c2dc:
// 0xfffffff00804c2dc: add x5, x5, #0x2d1
adrp x5, L_n51_provision_string_fffffff0072552d1@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552d1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c2e0
_n51_wifi_core_code_fffffff00804c2e0:
// 0xfffffff00804c2e0: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804c2e4
_n51_wifi_core_code_fffffff00804c2e4:
// 0xfffffff00804c2e4: mov w4, #0xc
mov w4, #0xc
.globl _n51_wifi_core_code_fffffff00804c2e8
_n51_wifi_core_code_fffffff00804c2e8:
// 0xfffffff00804c2e8: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c2ec
_n51_wifi_core_code_fffffff00804c2ec:
// 0xfffffff00804c2ec: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c2f0
_n51_wifi_core_code_fffffff00804c2f0:
// 0xfffffff00804c2f0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c2f4
_n51_wifi_core_code_fffffff00804c2f4:
// 0xfffffff00804c2f4: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804c2f8
_n51_wifi_core_code_fffffff00804c2f8:
// 0xfffffff00804c2f8: add x3, x20, #0x260
add x3, x20, #0x260
.globl _n51_wifi_core_code_fffffff00804c2fc
_n51_wifi_core_code_fffffff00804c2fc:
// 0xfffffff00804c2fc: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c300
_n51_wifi_core_code_fffffff00804c300:
// 0xfffffff00804c300: add x5, x5, #0x2e1
adrp x5, L_n51_provision_string_fffffff0072552e1@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552e1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c304
_n51_wifi_core_code_fffffff00804c304:
// 0xfffffff00804c304: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804c308
_n51_wifi_core_code_fffffff00804c308:
// 0xfffffff00804c308: mov w4, #0xc
mov w4, #0xc
.globl _n51_wifi_core_code_fffffff00804c30c
_n51_wifi_core_code_fffffff00804c30c:
// 0xfffffff00804c30c: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c310
_n51_wifi_core_code_fffffff00804c310:
// 0xfffffff00804c310: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c314
_n51_wifi_core_code_fffffff00804c314:
// 0xfffffff00804c314: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c318
_n51_wifi_core_code_fffffff00804c318:
// 0xfffffff00804c318: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804c31c
_n51_wifi_core_code_fffffff00804c31c:
// 0xfffffff00804c31c: ldr x9, [sp, #0xb0]
ldr x9, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00804c320
_n51_wifi_core_code_fffffff00804c320:
// 0xfffffff00804c320: ldr x10, [sp, #0xa0]
ldr x10, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00804c324
_n51_wifi_core_code_fffffff00804c324:
// 0xfffffff00804c324: subs x22, x10, x9
subs x22, x10, x9
.globl _n51_wifi_core_code_fffffff00804c328
_n51_wifi_core_code_fffffff00804c328:
// 0xfffffff00804c328: b.hs #0xfffffff00804d224
b.hs _n51_wifi_core_code_fffffff00804d224
.globl _n51_wifi_core_code_fffffff00804c32c
_n51_wifi_core_code_fffffff00804c32c:
// 0xfffffff00804c32c: ldr x8, [x20, #0x18]
ldr x8, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804c330
_n51_wifi_core_code_fffffff00804c330:
// 0xfffffff00804c330: ldr x11, [x8, #0x138]
ldr x11, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff00804c334
_n51_wifi_core_code_fffffff00804c334:
// 0xfffffff00804c334: ldr w11, [x11, #8]
ldr w11, [x11, #8]
.globl _n51_wifi_core_code_fffffff00804c338
_n51_wifi_core_code_fffffff00804c338:
// 0xfffffff00804c338: add w0, w24, #0x1d
add w0, w24, #0x1d
.globl _n51_wifi_core_code_fffffff00804c33c
_n51_wifi_core_code_fffffff00804c33c:
// 0xfffffff00804c33c: cmp w11, #1
cmp w11, #1
.globl _n51_wifi_core_code_fffffff00804c340
_n51_wifi_core_code_fffffff00804c340:
// 0xfffffff00804c340: b.lt #0xfffffff00804d1ec
b.lt _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c344
_n51_wifi_core_code_fffffff00804c344:
// 0xfffffff00804c344: stp x9, x10, [sp, #0x10]
stp x9, x10, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804c348
_n51_wifi_core_code_fffffff00804c348:
// 0xfffffff00804c348: mov w9, #0x8ee
mov w9, #0x8ee
.globl _n51_wifi_core_code_fffffff00804c34c
_n51_wifi_core_code_fffffff00804c34c:
// 0xfffffff00804c34c: adrp x10, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c350
_n51_wifi_core_code_fffffff00804c350:
// 0xfffffff00804c350: add x10, x10, #0x34b
adrp x10, L_n51_provision_string_fffffff00725534b@PAGE
add x10, x10, L_n51_provision_string_fffffff00725534b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c354
_n51_wifi_core_code_fffffff00804c354:
// 0xfffffff00804c354: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804c358
_n51_wifi_core_code_fffffff00804c358:
// 0xfffffff00804c358: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c35c
_n51_wifi_core_code_fffffff00804c35c:
// 0xfffffff00804c35c: add x1, x1, #0x2f0
adrp x1, L_n51_provision_string_fffffff0072552f0@PAGE
add x1, x1, L_n51_provision_string_fffffff0072552f0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c360
_n51_wifi_core_code_fffffff00804c360:
// 0xfffffff00804c360: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804c364
_n51_wifi_core_code_fffffff00804c364:
// 0xfffffff00804c364: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff00804c368
_n51_wifi_core_code_fffffff00804c368:
// 0xfffffff00804c368: b #0xfffffff00804d484
b _n51_wifi_core_code_fffffff00804d484
.globl _n51_wifi_core_code_fffffff00804c36c
_n51_wifi_core_code_fffffff00804c36c:
// 0xfffffff00804c36c: mov w9, #0x24
mov w9, #0x24
.globl _n51_wifi_core_code_fffffff00804c370
_n51_wifi_core_code_fffffff00804c370:
// 0xfffffff00804c370: tst w8, w9
tst w8, w9
.globl _n51_wifi_core_code_fffffff00804c374
_n51_wifi_core_code_fffffff00804c374:
// 0xfffffff00804c374: b.eq #0xfffffff00804c574
b.eq _n51_wifi_core_code_fffffff00804c574
.globl _n51_wifi_core_code_fffffff00804c378
_n51_wifi_core_code_fffffff00804c378:
// 0xfffffff00804c378: ldrsh x8, [x20, #0x4a]
ldrsh x8, [x20, #0x4a]
.globl _n51_wifi_core_code_fffffff00804c37c
_n51_wifi_core_code_fffffff00804c37c:
// 0xfffffff00804c37c: ldrsh x9, [x20, #0x46]
ldrsh x9, [x20, #0x46]
.globl _n51_wifi_core_code_fffffff00804c380
_n51_wifi_core_code_fffffff00804c380:
// 0xfffffff00804c380: ldrsh x10, [x20, #0x48]
ldrsh x10, [x20, #0x48]
.globl _n51_wifi_core_code_fffffff00804c384
_n51_wifi_core_code_fffffff00804c384:
// 0xfffffff00804c384: stp x9, x10, [sp, #8]
stp x9, x10, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804c388
_n51_wifi_core_code_fffffff00804c388:
// 0xfffffff00804c388: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804c38c
_n51_wifi_core_code_fffffff00804c38c:
// 0xfffffff00804c38c: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c390
_n51_wifi_core_code_fffffff00804c390:
// 0xfffffff00804c390: add x2, x2, #0xfbb
adrp x2, L_n51_provision_string_fffffff007254fbb@PAGE
add x2, x2, L_n51_provision_string_fffffff007254fbb@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c394
_n51_wifi_core_code_fffffff00804c394:
// 0xfffffff00804c394: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c398
_n51_wifi_core_code_fffffff00804c398:
// 0xfffffff00804c398: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804c39c
_n51_wifi_core_code_fffffff00804c39c:
// 0xfffffff00804c39c: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804c3a0
_n51_wifi_core_code_fffffff00804c3a0:
// 0xfffffff00804c3a0: tbnz w0, #0x1f, #0xfffffff00804c850
tbnz w0, #0x1f, _n51_wifi_core_code_fffffff00804c850
.globl _n51_wifi_core_code_fffffff00804c3a4
_n51_wifi_core_code_fffffff00804c3a4:
// 0xfffffff00804c3a4: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c3a8
_n51_wifi_core_code_fffffff00804c3a8:
// 0xfffffff00804c3a8: add x1, x1, #0xfc4
adrp x1, L_n51_provision_string_fffffff007254fc4@PAGE
add x1, x1, L_n51_provision_string_fffffff007254fc4@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c3ac
_n51_wifi_core_code_fffffff00804c3ac:
// 0xfffffff00804c3ac: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c3b0
_n51_wifi_core_code_fffffff00804c3b0:
// 0xfffffff00804c3b0: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c3b4
_n51_wifi_core_code_fffffff00804c3b4:
// 0xfffffff00804c3b4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c3b8
_n51_wifi_core_code_fffffff00804c3b8:
// 0xfffffff00804c3b8: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804c3bc
_n51_wifi_core_code_fffffff00804c3bc:
// 0xfffffff00804c3bc: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c3c0
_n51_wifi_core_code_fffffff00804c3c0:
// 0xfffffff00804c3c0: b #0xfffffff00804c230
b _n51_wifi_core_code_fffffff00804c230
.globl _n51_wifi_core_code_fffffff00804c3c4
_n51_wifi_core_code_fffffff00804c3c4:
// 0xfffffff00804c3c4: ldrsh w2, [x20, #0x4c]
ldrsh w2, [x20, #0x4c]
.globl _n51_wifi_core_code_fffffff00804c3c8
_n51_wifi_core_code_fffffff00804c3c8:
// 0xfffffff00804c3c8: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c3cc
_n51_wifi_core_code_fffffff00804c3cc:
// 0xfffffff00804c3cc: add x1, x1, #0xfdd
adrp x1, L_n51_provision_string_fffffff007254fdd@PAGE
add x1, x1, L_n51_provision_string_fffffff007254fdd@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c3d0
_n51_wifi_core_code_fffffff00804c3d0:
// 0xfffffff00804c3d0: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c3d4
_n51_wifi_core_code_fffffff00804c3d4:
// 0xfffffff00804c3d4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c3d8
_n51_wifi_core_code_fffffff00804c3d8:
// 0xfffffff00804c3d8: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c3dc
_n51_wifi_core_code_fffffff00804c3dc:
// 0xfffffff00804c3dc: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c3e0
_n51_wifi_core_code_fffffff00804c3e0:
// 0xfffffff00804c3e0: ldrsh w2, [x20, #0x4e]
ldrsh w2, [x20, #0x4e]
.globl _n51_wifi_core_code_fffffff00804c3e4
_n51_wifi_core_code_fffffff00804c3e4:
// 0xfffffff00804c3e4: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c3e8
_n51_wifi_core_code_fffffff00804c3e8:
// 0xfffffff00804c3e8: add x1, x1, #0xfe5
adrp x1, L_n51_provision_string_fffffff007254fe5@PAGE
add x1, x1, L_n51_provision_string_fffffff007254fe5@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c3ec
_n51_wifi_core_code_fffffff00804c3ec:
// 0xfffffff00804c3ec: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c3f0
_n51_wifi_core_code_fffffff00804c3f0:
// 0xfffffff00804c3f0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c3f4
_n51_wifi_core_code_fffffff00804c3f4:
// 0xfffffff00804c3f4: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c3f8
_n51_wifi_core_code_fffffff00804c3f8:
// 0xfffffff00804c3f8: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c3fc
_n51_wifi_core_code_fffffff00804c3fc:
// 0xfffffff00804c3fc: ldrsh w2, [x20, #0x50]
ldrsh w2, [x20, #0x50]
.globl _n51_wifi_core_code_fffffff00804c400
_n51_wifi_core_code_fffffff00804c400:
// 0xfffffff00804c400: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c404
_n51_wifi_core_code_fffffff00804c404:
// 0xfffffff00804c404: add x1, x1, #0xfed
adrp x1, L_n51_provision_string_fffffff007254fed@PAGE
add x1, x1, L_n51_provision_string_fffffff007254fed@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c408
_n51_wifi_core_code_fffffff00804c408:
// 0xfffffff00804c408: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c40c
_n51_wifi_core_code_fffffff00804c40c:
// 0xfffffff00804c40c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c410
_n51_wifi_core_code_fffffff00804c410:
// 0xfffffff00804c410: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c414
_n51_wifi_core_code_fffffff00804c414:
// 0xfffffff00804c414: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c418
_n51_wifi_core_code_fffffff00804c418:
// 0xfffffff00804c418: ldrsh w2, [x20, #0x52]
ldrsh w2, [x20, #0x52]
.globl _n51_wifi_core_code_fffffff00804c41c
_n51_wifi_core_code_fffffff00804c41c:
// 0xfffffff00804c41c: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c420
_n51_wifi_core_code_fffffff00804c420:
// 0xfffffff00804c420: add x1, x1, #0xff5
adrp x1, L_n51_provision_string_fffffff007254ff5@PAGE
add x1, x1, L_n51_provision_string_fffffff007254ff5@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c424
_n51_wifi_core_code_fffffff00804c424:
// 0xfffffff00804c424: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c428
_n51_wifi_core_code_fffffff00804c428:
// 0xfffffff00804c428: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c42c
_n51_wifi_core_code_fffffff00804c42c:
// 0xfffffff00804c42c: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c430
_n51_wifi_core_code_fffffff00804c430:
// 0xfffffff00804c430: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c434
_n51_wifi_core_code_fffffff00804c434:
// 0xfffffff00804c434: ldrsh w2, [x20, #0x54]
ldrsh w2, [x20, #0x54]
.globl _n51_wifi_core_code_fffffff00804c438
_n51_wifi_core_code_fffffff00804c438:
// 0xfffffff00804c438: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c43c
_n51_wifi_core_code_fffffff00804c43c:
// 0xfffffff00804c43c: add x1, x1, #0xffb
adrp x1, L_n51_provision_string_fffffff007254ffb@PAGE
add x1, x1, L_n51_provision_string_fffffff007254ffb@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c440
_n51_wifi_core_code_fffffff00804c440:
// 0xfffffff00804c440: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c444
_n51_wifi_core_code_fffffff00804c444:
// 0xfffffff00804c444: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c448
_n51_wifi_core_code_fffffff00804c448:
// 0xfffffff00804c448: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c44c
_n51_wifi_core_code_fffffff00804c44c:
// 0xfffffff00804c44c: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c450
_n51_wifi_core_code_fffffff00804c450:
// 0xfffffff00804c450: ldrsh w2, [x20, #0x56]
ldrsh w2, [x20, #0x56]
.globl _n51_wifi_core_code_fffffff00804c454
_n51_wifi_core_code_fffffff00804c454:
// 0xfffffff00804c454: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c458
_n51_wifi_core_code_fffffff00804c458:
// 0xfffffff00804c458: add x1, x1, #1
adrp x1, L_n51_provision_string_fffffff007255001@PAGE
add x1, x1, L_n51_provision_string_fffffff007255001@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c45c
_n51_wifi_core_code_fffffff00804c45c:
// 0xfffffff00804c45c: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c460
_n51_wifi_core_code_fffffff00804c460:
// 0xfffffff00804c460: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c464
_n51_wifi_core_code_fffffff00804c464:
// 0xfffffff00804c464: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c468
_n51_wifi_core_code_fffffff00804c468:
// 0xfffffff00804c468: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c46c
_n51_wifi_core_code_fffffff00804c46c:
// 0xfffffff00804c46c: ldrsh w2, [x20, #0x58]
ldrsh w2, [x20, #0x58]
.globl _n51_wifi_core_code_fffffff00804c470
_n51_wifi_core_code_fffffff00804c470:
// 0xfffffff00804c470: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c474
_n51_wifi_core_code_fffffff00804c474:
// 0xfffffff00804c474: add x1, x1, #7
adrp x1, L_n51_provision_string_fffffff007255007@PAGE
add x1, x1, L_n51_provision_string_fffffff007255007@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c478
_n51_wifi_core_code_fffffff00804c478:
// 0xfffffff00804c478: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c47c
_n51_wifi_core_code_fffffff00804c47c:
// 0xfffffff00804c47c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c480
_n51_wifi_core_code_fffffff00804c480:
// 0xfffffff00804c480: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c484
_n51_wifi_core_code_fffffff00804c484:
// 0xfffffff00804c484: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c488
_n51_wifi_core_code_fffffff00804c488:
// 0xfffffff00804c488: ldrsh w2, [x20, #0x5a]
ldrsh w2, [x20, #0x5a]
.globl _n51_wifi_core_code_fffffff00804c48c
_n51_wifi_core_code_fffffff00804c48c:
// 0xfffffff00804c48c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c490
_n51_wifi_core_code_fffffff00804c490:
// 0xfffffff00804c490: add x1, x1, #0xf
adrp x1, L_n51_provision_string_fffffff00725500f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725500f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c494
_n51_wifi_core_code_fffffff00804c494:
// 0xfffffff00804c494: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c498
_n51_wifi_core_code_fffffff00804c498:
// 0xfffffff00804c498: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c49c
_n51_wifi_core_code_fffffff00804c49c:
// 0xfffffff00804c49c: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c4a0
_n51_wifi_core_code_fffffff00804c4a0:
// 0xfffffff00804c4a0: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c4a4
_n51_wifi_core_code_fffffff00804c4a4:
// 0xfffffff00804c4a4: ldrsh w2, [x20, #0x5c]
ldrsh w2, [x20, #0x5c]
.globl _n51_wifi_core_code_fffffff00804c4a8
_n51_wifi_core_code_fffffff00804c4a8:
// 0xfffffff00804c4a8: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c4ac
_n51_wifi_core_code_fffffff00804c4ac:
// 0xfffffff00804c4ac: add x1, x1, #0x17
adrp x1, L_n51_provision_string_fffffff007255017@PAGE
add x1, x1, L_n51_provision_string_fffffff007255017@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c4b0
_n51_wifi_core_code_fffffff00804c4b0:
// 0xfffffff00804c4b0: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c4b4
_n51_wifi_core_code_fffffff00804c4b4:
// 0xfffffff00804c4b4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c4b8
_n51_wifi_core_code_fffffff00804c4b8:
// 0xfffffff00804c4b8: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c4bc
_n51_wifi_core_code_fffffff00804c4bc:
// 0xfffffff00804c4bc: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c4c0
_n51_wifi_core_code_fffffff00804c4c0:
// 0xfffffff00804c4c0: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804c4c4
_n51_wifi_core_code_fffffff00804c4c4:
// 0xfffffff00804c4c4: tbz w8, #3, #0xfffffff00804c23c
tbz w8, #3, _n51_wifi_core_code_fffffff00804c23c
.globl _n51_wifi_core_code_fffffff00804c4c8
_n51_wifi_core_code_fffffff00804c4c8:
// 0xfffffff00804c4c8: mov w9, #0x24
mov w9, #0x24
.globl _n51_wifi_core_code_fffffff00804c4cc
_n51_wifi_core_code_fffffff00804c4cc:
// 0xfffffff00804c4cc: tst w8, w9
tst w8, w9
.globl _n51_wifi_core_code_fffffff00804c4d0
_n51_wifi_core_code_fffffff00804c4d0:
// 0xfffffff00804c4d0: b.eq #0xfffffff00804c860
b.eq _n51_wifi_core_code_fffffff00804c860
.globl _n51_wifi_core_code_fffffff00804c4d4
_n51_wifi_core_code_fffffff00804c4d4:
// 0xfffffff00804c4d4: mov w22, #0x2be
mov w22, #0x2be
.globl _n51_wifi_core_code_fffffff00804c4d8
_n51_wifi_core_code_fffffff00804c4d8:
// 0xfffffff00804c4d8: movk w22, #0xe000, lsl #16
movk w22, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804c4dc
_n51_wifi_core_code_fffffff00804c4dc:
// 0xfffffff00804c4dc: ldrsh x8, [x20, #0x7a]
ldrsh x8, [x20, #0x7a]
.globl _n51_wifi_core_code_fffffff00804c4e0
_n51_wifi_core_code_fffffff00804c4e0:
// 0xfffffff00804c4e0: ldrsh x9, [x20, #0x76]
ldrsh x9, [x20, #0x76]
.globl _n51_wifi_core_code_fffffff00804c4e4
_n51_wifi_core_code_fffffff00804c4e4:
// 0xfffffff00804c4e4: ldrsh x10, [x20, #0x78]
ldrsh x10, [x20, #0x78]
.globl _n51_wifi_core_code_fffffff00804c4e8
_n51_wifi_core_code_fffffff00804c4e8:
// 0xfffffff00804c4e8: stp x9, x10, [sp, #8]
stp x9, x10, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804c4ec
_n51_wifi_core_code_fffffff00804c4ec:
// 0xfffffff00804c4ec: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804c4f0
_n51_wifi_core_code_fffffff00804c4f0:
// 0xfffffff00804c4f0: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c4f4
_n51_wifi_core_code_fffffff00804c4f4:
// 0xfffffff00804c4f4: add x2, x2, #0xfbb
adrp x2, L_n51_provision_string_fffffff007254fbb@PAGE
add x2, x2, L_n51_provision_string_fffffff007254fbb@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c4f8
_n51_wifi_core_code_fffffff00804c4f8:
// 0xfffffff00804c4f8: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c4fc
_n51_wifi_core_code_fffffff00804c4fc:
// 0xfffffff00804c4fc: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804c500
_n51_wifi_core_code_fffffff00804c500:
// 0xfffffff00804c500: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804c504
_n51_wifi_core_code_fffffff00804c504:
// 0xfffffff00804c504: sub w22, w22, #2
sub w22, w22, #2
.globl _n51_wifi_core_code_fffffff00804c508
_n51_wifi_core_code_fffffff00804c508:
// 0xfffffff00804c508: tbnz w0, #0x1f, #0xfffffff00804ccac
tbnz w0, #0x1f, _n51_wifi_core_code_fffffff00804ccac
.globl _n51_wifi_core_code_fffffff00804c50c
_n51_wifi_core_code_fffffff00804c50c:
// 0xfffffff00804c50c: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c510
_n51_wifi_core_code_fffffff00804c510:
// 0xfffffff00804c510: add x1, x1, #0xfc4
adrp x1, L_n51_provision_string_fffffff007254fc4@PAGE
add x1, x1, L_n51_provision_string_fffffff007254fc4@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c514
_n51_wifi_core_code_fffffff00804c514:
// 0xfffffff00804c514: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c518
_n51_wifi_core_code_fffffff00804c518:
// 0xfffffff00804c518: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c51c
_n51_wifi_core_code_fffffff00804c51c:
// 0xfffffff00804c51c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c520
_n51_wifi_core_code_fffffff00804c520:
// 0xfffffff00804c520: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804c524
_n51_wifi_core_code_fffffff00804c524:
// 0xfffffff00804c524: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c528
_n51_wifi_core_code_fffffff00804c528:
// 0xfffffff00804c528: ldrsh x8, [x20, #0x80]
ldrsh x8, [x20, #0x80]
.globl _n51_wifi_core_code_fffffff00804c52c
_n51_wifi_core_code_fffffff00804c52c:
// 0xfffffff00804c52c: ldrsh x9, [x20, #0x7c]
ldrsh x9, [x20, #0x7c]
.globl _n51_wifi_core_code_fffffff00804c530
_n51_wifi_core_code_fffffff00804c530:
// 0xfffffff00804c530: ldrsh x10, [x20, #0x7e]
ldrsh x10, [x20, #0x7e]
.globl _n51_wifi_core_code_fffffff00804c534
_n51_wifi_core_code_fffffff00804c534:
// 0xfffffff00804c534: stp x9, x10, [sp, #8]
stp x9, x10, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804c538
_n51_wifi_core_code_fffffff00804c538:
// 0xfffffff00804c538: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804c53c
_n51_wifi_core_code_fffffff00804c53c:
// 0xfffffff00804c53c: adrp x2, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c540
_n51_wifi_core_code_fffffff00804c540:
// 0xfffffff00804c540: add x2, x2, #0xfbb
adrp x2, L_n51_provision_string_fffffff007254fbb@PAGE
add x2, x2, L_n51_provision_string_fffffff007254fbb@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c544
_n51_wifi_core_code_fffffff00804c544:
// 0xfffffff00804c544: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c548
_n51_wifi_core_code_fffffff00804c548:
// 0xfffffff00804c548: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804c54c
_n51_wifi_core_code_fffffff00804c54c:
// 0xfffffff00804c54c: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804c550
_n51_wifi_core_code_fffffff00804c550:
// 0xfffffff00804c550: tbnz w0, #0x1f, #0xfffffff00804ccac
tbnz w0, #0x1f, _n51_wifi_core_code_fffffff00804ccac
.globl _n51_wifi_core_code_fffffff00804c554
_n51_wifi_core_code_fffffff00804c554:
// 0xfffffff00804c554: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c558
_n51_wifi_core_code_fffffff00804c558:
// 0xfffffff00804c558: add x1, x1, #0x1f
adrp x1, L_n51_provision_string_fffffff00725501f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725501f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c55c
_n51_wifi_core_code_fffffff00804c55c:
// 0xfffffff00804c55c: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c560
_n51_wifi_core_code_fffffff00804c560:
// 0xfffffff00804c560: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c564
_n51_wifi_core_code_fffffff00804c564:
// 0xfffffff00804c564: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c568
_n51_wifi_core_code_fffffff00804c568:
// 0xfffffff00804c568: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804c56c
_n51_wifi_core_code_fffffff00804c56c:
// 0xfffffff00804c56c: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c570
_n51_wifi_core_code_fffffff00804c570:
// 0xfffffff00804c570: b #0xfffffff00804c23c
b _n51_wifi_core_code_fffffff00804c23c
.globl _n51_wifi_core_code_fffffff00804c574
_n51_wifi_core_code_fffffff00804c574:
// 0xfffffff00804c574: ldrsh w2, [x20, #0x46]
ldrsh w2, [x20, #0x46]
.globl _n51_wifi_core_code_fffffff00804c578
_n51_wifi_core_code_fffffff00804c578:
// 0xfffffff00804c578: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c57c
_n51_wifi_core_code_fffffff00804c57c:
// 0xfffffff00804c57c: add x1, x1, #0xfcb
adrp x1, L_n51_provision_string_fffffff007254fcb@PAGE
add x1, x1, L_n51_provision_string_fffffff007254fcb@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c580
_n51_wifi_core_code_fffffff00804c580:
// 0xfffffff00804c580: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c584
_n51_wifi_core_code_fffffff00804c584:
// 0xfffffff00804c584: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c588
_n51_wifi_core_code_fffffff00804c588:
// 0xfffffff00804c588: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c58c
_n51_wifi_core_code_fffffff00804c58c:
// 0xfffffff00804c58c: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c590
_n51_wifi_core_code_fffffff00804c590:
// 0xfffffff00804c590: ldrsh w2, [x20, #0x48]
ldrsh w2, [x20, #0x48]
.globl _n51_wifi_core_code_fffffff00804c594
_n51_wifi_core_code_fffffff00804c594:
// 0xfffffff00804c594: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c598
_n51_wifi_core_code_fffffff00804c598:
// 0xfffffff00804c598: add x1, x1, #0xfd1
adrp x1, L_n51_provision_string_fffffff007254fd1@PAGE
add x1, x1, L_n51_provision_string_fffffff007254fd1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c59c
_n51_wifi_core_code_fffffff00804c59c:
// 0xfffffff00804c59c: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c5a0
_n51_wifi_core_code_fffffff00804c5a0:
// 0xfffffff00804c5a0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c5a4
_n51_wifi_core_code_fffffff00804c5a4:
// 0xfffffff00804c5a4: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c5a8
_n51_wifi_core_code_fffffff00804c5a8:
// 0xfffffff00804c5a8: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c5ac
_n51_wifi_core_code_fffffff00804c5ac:
// 0xfffffff00804c5ac: ldrsh w2, [x20, #0x4a]
ldrsh w2, [x20, #0x4a]
.globl _n51_wifi_core_code_fffffff00804c5b0
_n51_wifi_core_code_fffffff00804c5b0:
// 0xfffffff00804c5b0: adrp x1, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff00804c5b4
_n51_wifi_core_code_fffffff00804c5b4:
// 0xfffffff00804c5b4: add x1, x1, #0xfd7
adrp x1, L_n51_provision_string_fffffff007254fd7@PAGE
add x1, x1, L_n51_provision_string_fffffff007254fd7@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c5b8
_n51_wifi_core_code_fffffff00804c5b8:
// 0xfffffff00804c5b8: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c5bc
_n51_wifi_core_code_fffffff00804c5bc:
// 0xfffffff00804c5bc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c5c0
_n51_wifi_core_code_fffffff00804c5c0:
// 0xfffffff00804c5c0: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c5c4
_n51_wifi_core_code_fffffff00804c5c4:
// 0xfffffff00804c5c4: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c5c8
_n51_wifi_core_code_fffffff00804c5c8:
// 0xfffffff00804c5c8: b #0xfffffff00804c230
b _n51_wifi_core_code_fffffff00804c230
.globl _n51_wifi_core_code_fffffff00804c5cc
_n51_wifi_core_code_fffffff00804c5cc:
// 0xfffffff00804c5cc: ldrsh w2, [x20, #0x82]
ldrsh w2, [x20, #0x82]
.globl _n51_wifi_core_code_fffffff00804c5d0
_n51_wifi_core_code_fffffff00804c5d0:
// 0xfffffff00804c5d0: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c5d4
_n51_wifi_core_code_fffffff00804c5d4:
// 0xfffffff00804c5d4: add x1, x1, #0x5c
adrp x1, L_n51_provision_string_fffffff00725505c@PAGE
add x1, x1, L_n51_provision_string_fffffff00725505c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c5d8
_n51_wifi_core_code_fffffff00804c5d8:
// 0xfffffff00804c5d8: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c5dc
_n51_wifi_core_code_fffffff00804c5dc:
// 0xfffffff00804c5dc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c5e0
_n51_wifi_core_code_fffffff00804c5e0:
// 0xfffffff00804c5e0: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c5e4
_n51_wifi_core_code_fffffff00804c5e4:
// 0xfffffff00804c5e4: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c5e8
_n51_wifi_core_code_fffffff00804c5e8:
// 0xfffffff00804c5e8: ldrsh w2, [x20, #0x84]
ldrsh w2, [x20, #0x84]
.globl _n51_wifi_core_code_fffffff00804c5ec
_n51_wifi_core_code_fffffff00804c5ec:
// 0xfffffff00804c5ec: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c5f0
_n51_wifi_core_code_fffffff00804c5f0:
// 0xfffffff00804c5f0: add x1, x1, #0x66
adrp x1, L_n51_provision_string_fffffff007255066@PAGE
add x1, x1, L_n51_provision_string_fffffff007255066@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c5f4
_n51_wifi_core_code_fffffff00804c5f4:
// 0xfffffff00804c5f4: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c5f8
_n51_wifi_core_code_fffffff00804c5f8:
// 0xfffffff00804c5f8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c5fc
_n51_wifi_core_code_fffffff00804c5fc:
// 0xfffffff00804c5fc: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c600
_n51_wifi_core_code_fffffff00804c600:
// 0xfffffff00804c600: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c604
_n51_wifi_core_code_fffffff00804c604:
// 0xfffffff00804c604: ldrsh w2, [x20, #0x86]
ldrsh w2, [x20, #0x86]
.globl _n51_wifi_core_code_fffffff00804c608
_n51_wifi_core_code_fffffff00804c608:
// 0xfffffff00804c608: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c60c
_n51_wifi_core_code_fffffff00804c60c:
// 0xfffffff00804c60c: add x1, x1, #0x70
adrp x1, L_n51_provision_string_fffffff007255070@PAGE
add x1, x1, L_n51_provision_string_fffffff007255070@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c610
_n51_wifi_core_code_fffffff00804c610:
// 0xfffffff00804c610: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c614
_n51_wifi_core_code_fffffff00804c614:
// 0xfffffff00804c614: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c618
_n51_wifi_core_code_fffffff00804c618:
// 0xfffffff00804c618: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c61c
_n51_wifi_core_code_fffffff00804c61c:
// 0xfffffff00804c61c: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c620
_n51_wifi_core_code_fffffff00804c620:
// 0xfffffff00804c620: ldrsh w2, [x20, #0x88]
ldrsh w2, [x20, #0x88]
.globl _n51_wifi_core_code_fffffff00804c624
_n51_wifi_core_code_fffffff00804c624:
// 0xfffffff00804c624: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c628
_n51_wifi_core_code_fffffff00804c628:
// 0xfffffff00804c628: add x1, x1, #0x7a
adrp x1, L_n51_provision_string_fffffff00725507a@PAGE
add x1, x1, L_n51_provision_string_fffffff00725507a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c62c
_n51_wifi_core_code_fffffff00804c62c:
// 0xfffffff00804c62c: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c630
_n51_wifi_core_code_fffffff00804c630:
// 0xfffffff00804c630: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c634
_n51_wifi_core_code_fffffff00804c634:
// 0xfffffff00804c634: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c638
_n51_wifi_core_code_fffffff00804c638:
// 0xfffffff00804c638: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c63c
_n51_wifi_core_code_fffffff00804c63c:
// 0xfffffff00804c63c: ldrsh w2, [x20, #0x8a]
ldrsh w2, [x20, #0x8a]
.globl _n51_wifi_core_code_fffffff00804c640
_n51_wifi_core_code_fffffff00804c640:
// 0xfffffff00804c640: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c644
_n51_wifi_core_code_fffffff00804c644:
// 0xfffffff00804c644: add x1, x1, #0x83
adrp x1, L_n51_provision_string_fffffff007255083@PAGE
add x1, x1, L_n51_provision_string_fffffff007255083@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c648
_n51_wifi_core_code_fffffff00804c648:
// 0xfffffff00804c648: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c64c
_n51_wifi_core_code_fffffff00804c64c:
// 0xfffffff00804c64c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c650
_n51_wifi_core_code_fffffff00804c650:
// 0xfffffff00804c650: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c654
_n51_wifi_core_code_fffffff00804c654:
// 0xfffffff00804c654: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c658
_n51_wifi_core_code_fffffff00804c658:
// 0xfffffff00804c658: ldrsh w2, [x20, #0x8c]
ldrsh w2, [x20, #0x8c]
.globl _n51_wifi_core_code_fffffff00804c65c
_n51_wifi_core_code_fffffff00804c65c:
// 0xfffffff00804c65c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c660
_n51_wifi_core_code_fffffff00804c660:
// 0xfffffff00804c660: add x1, x1, #0x8c
adrp x1, L_n51_provision_string_fffffff00725508c@PAGE
add x1, x1, L_n51_provision_string_fffffff00725508c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c664
_n51_wifi_core_code_fffffff00804c664:
// 0xfffffff00804c664: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c668
_n51_wifi_core_code_fffffff00804c668:
// 0xfffffff00804c668: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c66c
_n51_wifi_core_code_fffffff00804c66c:
// 0xfffffff00804c66c: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c670
_n51_wifi_core_code_fffffff00804c670:
// 0xfffffff00804c670: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c674
_n51_wifi_core_code_fffffff00804c674:
// 0xfffffff00804c674: ldrsh w2, [x20, #0x8e]
ldrsh w2, [x20, #0x8e]
.globl _n51_wifi_core_code_fffffff00804c678
_n51_wifi_core_code_fffffff00804c678:
// 0xfffffff00804c678: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c67c
_n51_wifi_core_code_fffffff00804c67c:
// 0xfffffff00804c67c: add x1, x1, #0x95
adrp x1, L_n51_provision_string_fffffff007255095@PAGE
add x1, x1, L_n51_provision_string_fffffff007255095@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c680
_n51_wifi_core_code_fffffff00804c680:
// 0xfffffff00804c680: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c684
_n51_wifi_core_code_fffffff00804c684:
// 0xfffffff00804c684: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c688
_n51_wifi_core_code_fffffff00804c688:
// 0xfffffff00804c688: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c68c
_n51_wifi_core_code_fffffff00804c68c:
// 0xfffffff00804c68c: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c690
_n51_wifi_core_code_fffffff00804c690:
// 0xfffffff00804c690: ldrsh w2, [x20, #0x90]
ldrsh w2, [x20, #0x90]
.globl _n51_wifi_core_code_fffffff00804c694
_n51_wifi_core_code_fffffff00804c694:
// 0xfffffff00804c694: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c698
_n51_wifi_core_code_fffffff00804c698:
// 0xfffffff00804c698: add x1, x1, #0x9f
adrp x1, L_n51_provision_string_fffffff00725509f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725509f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c69c
_n51_wifi_core_code_fffffff00804c69c:
// 0xfffffff00804c69c: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c6a0
_n51_wifi_core_code_fffffff00804c6a0:
// 0xfffffff00804c6a0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c6a4
_n51_wifi_core_code_fffffff00804c6a4:
// 0xfffffff00804c6a4: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c6a8
_n51_wifi_core_code_fffffff00804c6a8:
// 0xfffffff00804c6a8: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c6ac
_n51_wifi_core_code_fffffff00804c6ac:
// 0xfffffff00804c6ac: ldrsh w2, [x20, #0x92]
ldrsh w2, [x20, #0x92]
.globl _n51_wifi_core_code_fffffff00804c6b0
_n51_wifi_core_code_fffffff00804c6b0:
// 0xfffffff00804c6b0: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c6b4
_n51_wifi_core_code_fffffff00804c6b4:
// 0xfffffff00804c6b4: add x1, x1, #0xa9
adrp x1, L_n51_provision_string_fffffff0072550a9@PAGE
add x1, x1, L_n51_provision_string_fffffff0072550a9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c6b8
_n51_wifi_core_code_fffffff00804c6b8:
// 0xfffffff00804c6b8: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c6bc
_n51_wifi_core_code_fffffff00804c6bc:
// 0xfffffff00804c6bc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c6c0
_n51_wifi_core_code_fffffff00804c6c0:
// 0xfffffff00804c6c0: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c6c4
_n51_wifi_core_code_fffffff00804c6c4:
// 0xfffffff00804c6c4: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c6c8
_n51_wifi_core_code_fffffff00804c6c8:
// 0xfffffff00804c6c8: ldrsh w2, [x20, #0x94]
ldrsh w2, [x20, #0x94]
.globl _n51_wifi_core_code_fffffff00804c6cc
_n51_wifi_core_code_fffffff00804c6cc:
// 0xfffffff00804c6cc: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c6d0
_n51_wifi_core_code_fffffff00804c6d0:
// 0xfffffff00804c6d0: add x1, x1, #0xb3
adrp x1, L_n51_provision_string_fffffff0072550b3@PAGE
add x1, x1, L_n51_provision_string_fffffff0072550b3@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c6d4
_n51_wifi_core_code_fffffff00804c6d4:
// 0xfffffff00804c6d4: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c6d8
_n51_wifi_core_code_fffffff00804c6d8:
// 0xfffffff00804c6d8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c6dc
_n51_wifi_core_code_fffffff00804c6dc:
// 0xfffffff00804c6dc: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c6e0
_n51_wifi_core_code_fffffff00804c6e0:
// 0xfffffff00804c6e0: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c6e4
_n51_wifi_core_code_fffffff00804c6e4:
// 0xfffffff00804c6e4: ldrsh w2, [x20, #0x96]
ldrsh w2, [x20, #0x96]
.globl _n51_wifi_core_code_fffffff00804c6e8
_n51_wifi_core_code_fffffff00804c6e8:
// 0xfffffff00804c6e8: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c6ec
_n51_wifi_core_code_fffffff00804c6ec:
// 0xfffffff00804c6ec: add x1, x1, #0xbd
adrp x1, L_n51_provision_string_fffffff0072550bd@PAGE
add x1, x1, L_n51_provision_string_fffffff0072550bd@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c6f0
_n51_wifi_core_code_fffffff00804c6f0:
// 0xfffffff00804c6f0: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c6f4
_n51_wifi_core_code_fffffff00804c6f4:
// 0xfffffff00804c6f4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c6f8
_n51_wifi_core_code_fffffff00804c6f8:
// 0xfffffff00804c6f8: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c6fc
_n51_wifi_core_code_fffffff00804c6fc:
// 0xfffffff00804c6fc: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c700
_n51_wifi_core_code_fffffff00804c700:
// 0xfffffff00804c700: ldrsh w2, [x20, #0x98]
ldrsh w2, [x20, #0x98]
.globl _n51_wifi_core_code_fffffff00804c704
_n51_wifi_core_code_fffffff00804c704:
// 0xfffffff00804c704: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c708
_n51_wifi_core_code_fffffff00804c708:
// 0xfffffff00804c708: add x1, x1, #0xc7
adrp x1, L_n51_provision_string_fffffff0072550c7@PAGE
add x1, x1, L_n51_provision_string_fffffff0072550c7@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c70c
_n51_wifi_core_code_fffffff00804c70c:
// 0xfffffff00804c70c: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c710
_n51_wifi_core_code_fffffff00804c710:
// 0xfffffff00804c710: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c714
_n51_wifi_core_code_fffffff00804c714:
// 0xfffffff00804c714: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c718
_n51_wifi_core_code_fffffff00804c718:
// 0xfffffff00804c718: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c71c
_n51_wifi_core_code_fffffff00804c71c:
// 0xfffffff00804c71c: ldrsh w2, [x20, #0x9a]
ldrsh w2, [x20, #0x9a]
.globl _n51_wifi_core_code_fffffff00804c720
_n51_wifi_core_code_fffffff00804c720:
// 0xfffffff00804c720: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c724
_n51_wifi_core_code_fffffff00804c724:
// 0xfffffff00804c724: add x1, x1, #0xd1
adrp x1, L_n51_provision_string_fffffff0072550d1@PAGE
add x1, x1, L_n51_provision_string_fffffff0072550d1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c728
_n51_wifi_core_code_fffffff00804c728:
// 0xfffffff00804c728: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c72c
_n51_wifi_core_code_fffffff00804c72c:
// 0xfffffff00804c72c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c730
_n51_wifi_core_code_fffffff00804c730:
// 0xfffffff00804c730: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c734
_n51_wifi_core_code_fffffff00804c734:
// 0xfffffff00804c734: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c738
_n51_wifi_core_code_fffffff00804c738:
// 0xfffffff00804c738: ldrsh w2, [x20, #0x9c]
ldrsh w2, [x20, #0x9c]
.globl _n51_wifi_core_code_fffffff00804c73c
_n51_wifi_core_code_fffffff00804c73c:
// 0xfffffff00804c73c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c740
_n51_wifi_core_code_fffffff00804c740:
// 0xfffffff00804c740: add x1, x1, #0xda
adrp x1, L_n51_provision_string_fffffff0072550da@PAGE
add x1, x1, L_n51_provision_string_fffffff0072550da@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c744
_n51_wifi_core_code_fffffff00804c744:
// 0xfffffff00804c744: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c748
_n51_wifi_core_code_fffffff00804c748:
// 0xfffffff00804c748: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c74c
_n51_wifi_core_code_fffffff00804c74c:
// 0xfffffff00804c74c: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c750
_n51_wifi_core_code_fffffff00804c750:
// 0xfffffff00804c750: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c754
_n51_wifi_core_code_fffffff00804c754:
// 0xfffffff00804c754: ldrsh w2, [x20, #0x9e]
ldrsh w2, [x20, #0x9e]
.globl _n51_wifi_core_code_fffffff00804c758
_n51_wifi_core_code_fffffff00804c758:
// 0xfffffff00804c758: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c75c
_n51_wifi_core_code_fffffff00804c75c:
// 0xfffffff00804c75c: add x1, x1, #0xe3
adrp x1, L_n51_provision_string_fffffff0072550e3@PAGE
add x1, x1, L_n51_provision_string_fffffff0072550e3@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c760
_n51_wifi_core_code_fffffff00804c760:
// 0xfffffff00804c760: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c764
_n51_wifi_core_code_fffffff00804c764:
// 0xfffffff00804c764: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c768
_n51_wifi_core_code_fffffff00804c768:
// 0xfffffff00804c768: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c76c
_n51_wifi_core_code_fffffff00804c76c:
// 0xfffffff00804c76c: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c770
_n51_wifi_core_code_fffffff00804c770:
// 0xfffffff00804c770: ldrsh w2, [x20, #0xa0]
ldrsh w2, [x20, #0xa0]
.globl _n51_wifi_core_code_fffffff00804c774
_n51_wifi_core_code_fffffff00804c774:
// 0xfffffff00804c774: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c778
_n51_wifi_core_code_fffffff00804c778:
// 0xfffffff00804c778: add x1, x1, #0xec
adrp x1, L_n51_provision_string_fffffff0072550ec@PAGE
add x1, x1, L_n51_provision_string_fffffff0072550ec@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c77c
_n51_wifi_core_code_fffffff00804c77c:
// 0xfffffff00804c77c: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c780
_n51_wifi_core_code_fffffff00804c780:
// 0xfffffff00804c780: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c784
_n51_wifi_core_code_fffffff00804c784:
// 0xfffffff00804c784: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c788
_n51_wifi_core_code_fffffff00804c788:
// 0xfffffff00804c788: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c78c
_n51_wifi_core_code_fffffff00804c78c:
// 0xfffffff00804c78c: ldrsh w2, [x20, #0xa2]
ldrsh w2, [x20, #0xa2]
.globl _n51_wifi_core_code_fffffff00804c790
_n51_wifi_core_code_fffffff00804c790:
// 0xfffffff00804c790: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c794
_n51_wifi_core_code_fffffff00804c794:
// 0xfffffff00804c794: add x1, x1, #0xf6
adrp x1, L_n51_provision_string_fffffff0072550f6@PAGE
add x1, x1, L_n51_provision_string_fffffff0072550f6@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c798
_n51_wifi_core_code_fffffff00804c798:
// 0xfffffff00804c798: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c79c
_n51_wifi_core_code_fffffff00804c79c:
// 0xfffffff00804c79c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c7a0
_n51_wifi_core_code_fffffff00804c7a0:
// 0xfffffff00804c7a0: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c7a4
_n51_wifi_core_code_fffffff00804c7a4:
// 0xfffffff00804c7a4: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c7a8
_n51_wifi_core_code_fffffff00804c7a8:
// 0xfffffff00804c7a8: ldrsh w2, [x20, #0xa4]
ldrsh w2, [x20, #0xa4]
.globl _n51_wifi_core_code_fffffff00804c7ac
_n51_wifi_core_code_fffffff00804c7ac:
// 0xfffffff00804c7ac: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c7b0
_n51_wifi_core_code_fffffff00804c7b0:
// 0xfffffff00804c7b0: add x1, x1, #0x100
adrp x1, L_n51_provision_string_fffffff007255100@PAGE
add x1, x1, L_n51_provision_string_fffffff007255100@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c7b4
_n51_wifi_core_code_fffffff00804c7b4:
// 0xfffffff00804c7b4: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c7b8
_n51_wifi_core_code_fffffff00804c7b8:
// 0xfffffff00804c7b8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c7bc
_n51_wifi_core_code_fffffff00804c7bc:
// 0xfffffff00804c7bc: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c7c0
_n51_wifi_core_code_fffffff00804c7c0:
// 0xfffffff00804c7c0: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c7c4
_n51_wifi_core_code_fffffff00804c7c4:
// 0xfffffff00804c7c4: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804c7c8
_n51_wifi_core_code_fffffff00804c7c8:
// 0xfffffff00804c7c8: tbz w8, #2, #0xfffffff00804c248
tbz w8, #2, _n51_wifi_core_code_fffffff00804c248
.globl _n51_wifi_core_code_fffffff00804c7cc
_n51_wifi_core_code_fffffff00804c7cc:
// 0xfffffff00804c7cc: ldrsh x8, [x20, #0x5e]
ldrsh x8, [x20, #0x5e]
.globl _n51_wifi_core_code_fffffff00804c7d0
_n51_wifi_core_code_fffffff00804c7d0:
// 0xfffffff00804c7d0: ldrsh x9, [x20, #0x60]
ldrsh x9, [x20, #0x60]
.globl _n51_wifi_core_code_fffffff00804c7d4
_n51_wifi_core_code_fffffff00804c7d4:
// 0xfffffff00804c7d4: ldrsh x10, [x20, #0x62]
ldrsh x10, [x20, #0x62]
.globl _n51_wifi_core_code_fffffff00804c7d8
_n51_wifi_core_code_fffffff00804c7d8:
// 0xfffffff00804c7d8: ldrsh x11, [x20, #0x64]
ldrsh x11, [x20, #0x64]
.globl _n51_wifi_core_code_fffffff00804c7dc
_n51_wifi_core_code_fffffff00804c7dc:
// 0xfffffff00804c7dc: ldrsh x12, [x20, #0x66]
ldrsh x12, [x20, #0x66]
.globl _n51_wifi_core_code_fffffff00804c7e0
_n51_wifi_core_code_fffffff00804c7e0:
// 0xfffffff00804c7e0: ldrsh x13, [x20, #0x68]
ldrsh x13, [x20, #0x68]
.globl _n51_wifi_core_code_fffffff00804c7e4
_n51_wifi_core_code_fffffff00804c7e4:
// 0xfffffff00804c7e4: ldrsh x14, [x20, #0x6a]
ldrsh x14, [x20, #0x6a]
.globl _n51_wifi_core_code_fffffff00804c7e8
_n51_wifi_core_code_fffffff00804c7e8:
// 0xfffffff00804c7e8: ldrsh x15, [x20, #0x6c]
ldrsh x15, [x20, #0x6c]
.globl _n51_wifi_core_code_fffffff00804c7ec
_n51_wifi_core_code_fffffff00804c7ec:
// 0xfffffff00804c7ec: ldrsh x16, [x20, #0x6e]
ldrsh x16, [x20, #0x6e]
.globl _n51_wifi_core_code_fffffff00804c7f0
_n51_wifi_core_code_fffffff00804c7f0:
// 0xfffffff00804c7f0: ldrsh x17, [x20, #0x70]
ldrsh x17, [x20, #0x70]
.globl _n51_wifi_core_code_fffffff00804c7f4
_n51_wifi_core_code_fffffff00804c7f4:
// 0xfffffff00804c7f4: ldrsh x0, [x20, #0x72]
ldrsh x0, [x20, #0x72]
.globl _n51_wifi_core_code_fffffff00804c7f8
_n51_wifi_core_code_fffffff00804c7f8:
// 0xfffffff00804c7f8: ldrsh x1, [x20, #0x74]
ldrsh x1, [x20, #0x74]
.globl _n51_wifi_core_code_fffffff00804c7fc
_n51_wifi_core_code_fffffff00804c7fc:
// 0xfffffff00804c7fc: stp x0, x1, [sp, #0x50]
stp x0, x1, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804c800
_n51_wifi_core_code_fffffff00804c800:
// 0xfffffff00804c800: stp x16, x17, [sp, #0x40]
stp x16, x17, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804c804
_n51_wifi_core_code_fffffff00804c804:
// 0xfffffff00804c804: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804c808
_n51_wifi_core_code_fffffff00804c808:
// 0xfffffff00804c808: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804c80c
_n51_wifi_core_code_fffffff00804c80c:
// 0xfffffff00804c80c: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c810
_n51_wifi_core_code_fffffff00804c810:
// 0xfffffff00804c810: add x2, x2, #0x10a
adrp x2, L_n51_provision_string_fffffff00725510a@PAGE
add x2, x2, L_n51_provision_string_fffffff00725510a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c814
_n51_wifi_core_code_fffffff00804c814:
// 0xfffffff00804c814: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804c818
_n51_wifi_core_code_fffffff00804c818:
// 0xfffffff00804c818: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c81c
_n51_wifi_core_code_fffffff00804c81c:
// 0xfffffff00804c81c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804c820
_n51_wifi_core_code_fffffff00804c820:
// 0xfffffff00804c820: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804c824
_n51_wifi_core_code_fffffff00804c824:
// 0xfffffff00804c824: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804c828
_n51_wifi_core_code_fffffff00804c828:
// 0xfffffff00804c828: tbnz w0, #0x1f, #0xfffffff00804c850
tbnz w0, #0x1f, _n51_wifi_core_code_fffffff00804c850
.globl _n51_wifi_core_code_fffffff00804c82c
_n51_wifi_core_code_fffffff00804c82c:
// 0xfffffff00804c82c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c830
_n51_wifi_core_code_fffffff00804c830:
// 0xfffffff00804c830: add x1, x1, #0x12e
adrp x1, L_n51_provision_string_fffffff00725512e@PAGE
add x1, x1, L_n51_provision_string_fffffff00725512e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c834
_n51_wifi_core_code_fffffff00804c834:
// 0xfffffff00804c834: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c838
_n51_wifi_core_code_fffffff00804c838:
// 0xfffffff00804c838: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c83c
_n51_wifi_core_code_fffffff00804c83c:
// 0xfffffff00804c83c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c840
_n51_wifi_core_code_fffffff00804c840:
// 0xfffffff00804c840: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804c844
_n51_wifi_core_code_fffffff00804c844:
// 0xfffffff00804c844: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c848
_n51_wifi_core_code_fffffff00804c848:
// 0xfffffff00804c848: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804c84c
_n51_wifi_core_code_fffffff00804c84c:
// 0xfffffff00804c84c: b #0xfffffff00804c248
b _n51_wifi_core_code_fffffff00804c248
.globl _n51_wifi_core_code_fffffff00804c850
_n51_wifi_core_code_fffffff00804c850:
// 0xfffffff00804c850: mov w8, #0x2be
mov w8, #0x2be
.globl _n51_wifi_core_code_fffffff00804c854
_n51_wifi_core_code_fffffff00804c854:
// 0xfffffff00804c854: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804c858
_n51_wifi_core_code_fffffff00804c858:
// 0xfffffff00804c858: sub w0, w8, #2
sub w0, w8, #2
.globl _n51_wifi_core_code_fffffff00804c85c
_n51_wifi_core_code_fffffff00804c85c:
// 0xfffffff00804c85c: b #0xfffffff00804d1ec
b _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c860
_n51_wifi_core_code_fffffff00804c860:
// 0xfffffff00804c860: ldrsh w2, [x20, #0x76]
ldrsh w2, [x20, #0x76]
.globl _n51_wifi_core_code_fffffff00804c864
_n51_wifi_core_code_fffffff00804c864:
// 0xfffffff00804c864: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c868
_n51_wifi_core_code_fffffff00804c868:
// 0xfffffff00804c868: add x1, x1, #0x26
adrp x1, L_n51_provision_string_fffffff007255026@PAGE
add x1, x1, L_n51_provision_string_fffffff007255026@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c86c
_n51_wifi_core_code_fffffff00804c86c:
// 0xfffffff00804c86c: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c870
_n51_wifi_core_code_fffffff00804c870:
// 0xfffffff00804c870: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c874
_n51_wifi_core_code_fffffff00804c874:
// 0xfffffff00804c874: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c878
_n51_wifi_core_code_fffffff00804c878:
// 0xfffffff00804c878: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c87c
_n51_wifi_core_code_fffffff00804c87c:
// 0xfffffff00804c87c: ldrsh w2, [x20, #0x78]
ldrsh w2, [x20, #0x78]
.globl _n51_wifi_core_code_fffffff00804c880
_n51_wifi_core_code_fffffff00804c880:
// 0xfffffff00804c880: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c884
_n51_wifi_core_code_fffffff00804c884:
// 0xfffffff00804c884: add x1, x1, #0x2f
adrp x1, L_n51_provision_string_fffffff00725502f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725502f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c888
_n51_wifi_core_code_fffffff00804c888:
// 0xfffffff00804c888: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c88c
_n51_wifi_core_code_fffffff00804c88c:
// 0xfffffff00804c88c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c890
_n51_wifi_core_code_fffffff00804c890:
// 0xfffffff00804c890: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c894
_n51_wifi_core_code_fffffff00804c894:
// 0xfffffff00804c894: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c898
_n51_wifi_core_code_fffffff00804c898:
// 0xfffffff00804c898: ldrsh w2, [x20, #0x7a]
ldrsh w2, [x20, #0x7a]
.globl _n51_wifi_core_code_fffffff00804c89c
_n51_wifi_core_code_fffffff00804c89c:
// 0xfffffff00804c89c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c8a0
_n51_wifi_core_code_fffffff00804c8a0:
// 0xfffffff00804c8a0: add x1, x1, #0x38
adrp x1, L_n51_provision_string_fffffff007255038@PAGE
add x1, x1, L_n51_provision_string_fffffff007255038@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c8a4
_n51_wifi_core_code_fffffff00804c8a4:
// 0xfffffff00804c8a4: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c8a8
_n51_wifi_core_code_fffffff00804c8a8:
// 0xfffffff00804c8a8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c8ac
_n51_wifi_core_code_fffffff00804c8ac:
// 0xfffffff00804c8ac: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c8b0
_n51_wifi_core_code_fffffff00804c8b0:
// 0xfffffff00804c8b0: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c8b4
_n51_wifi_core_code_fffffff00804c8b4:
// 0xfffffff00804c8b4: ldrsh w2, [x20, #0x7c]
ldrsh w2, [x20, #0x7c]
.globl _n51_wifi_core_code_fffffff00804c8b8
_n51_wifi_core_code_fffffff00804c8b8:
// 0xfffffff00804c8b8: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c8bc
_n51_wifi_core_code_fffffff00804c8bc:
// 0xfffffff00804c8bc: add x1, x1, #0x41
adrp x1, L_n51_provision_string_fffffff007255041@PAGE
add x1, x1, L_n51_provision_string_fffffff007255041@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c8c0
_n51_wifi_core_code_fffffff00804c8c0:
// 0xfffffff00804c8c0: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c8c4
_n51_wifi_core_code_fffffff00804c8c4:
// 0xfffffff00804c8c4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c8c8
_n51_wifi_core_code_fffffff00804c8c8:
// 0xfffffff00804c8c8: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c8cc
_n51_wifi_core_code_fffffff00804c8cc:
// 0xfffffff00804c8cc: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c8d0
_n51_wifi_core_code_fffffff00804c8d0:
// 0xfffffff00804c8d0: ldrsh w2, [x20, #0x7e]
ldrsh w2, [x20, #0x7e]
.globl _n51_wifi_core_code_fffffff00804c8d4
_n51_wifi_core_code_fffffff00804c8d4:
// 0xfffffff00804c8d4: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c8d8
_n51_wifi_core_code_fffffff00804c8d8:
// 0xfffffff00804c8d8: add x1, x1, #0x4a
adrp x1, L_n51_provision_string_fffffff00725504a@PAGE
add x1, x1, L_n51_provision_string_fffffff00725504a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c8dc
_n51_wifi_core_code_fffffff00804c8dc:
// 0xfffffff00804c8dc: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c8e0
_n51_wifi_core_code_fffffff00804c8e0:
// 0xfffffff00804c8e0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c8e4
_n51_wifi_core_code_fffffff00804c8e4:
// 0xfffffff00804c8e4: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c8e8
_n51_wifi_core_code_fffffff00804c8e8:
// 0xfffffff00804c8e8: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c8ec
_n51_wifi_core_code_fffffff00804c8ec:
// 0xfffffff00804c8ec: ldrsh w2, [x20, #0x80]
ldrsh w2, [x20, #0x80]
.globl _n51_wifi_core_code_fffffff00804c8f0
_n51_wifi_core_code_fffffff00804c8f0:
// 0xfffffff00804c8f0: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c8f4
_n51_wifi_core_code_fffffff00804c8f4:
// 0xfffffff00804c8f4: add x1, x1, #0x53
adrp x1, L_n51_provision_string_fffffff007255053@PAGE
add x1, x1, L_n51_provision_string_fffffff007255053@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c8f8
_n51_wifi_core_code_fffffff00804c8f8:
// 0xfffffff00804c8f8: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c8fc
_n51_wifi_core_code_fffffff00804c8fc:
// 0xfffffff00804c8fc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c900
_n51_wifi_core_code_fffffff00804c900:
// 0xfffffff00804c900: bl #0xfffffff00804bd2c
bl _n51_wifi_core_code_fffffff00804bd2c
.globl _n51_wifi_core_code_fffffff00804c904
_n51_wifi_core_code_fffffff00804c904:
// 0xfffffff00804c904: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c908
_n51_wifi_core_code_fffffff00804c908:
// 0xfffffff00804c908: b #0xfffffff00804c23c
b _n51_wifi_core_code_fffffff00804c23c
.globl _n51_wifi_core_code_fffffff00804c90c
_n51_wifi_core_code_fffffff00804c90c:
// 0xfffffff00804c90c: ldrsh x8, [x20, #0xa6]
ldrsh x8, [x20, #0xa6]
.globl _n51_wifi_core_code_fffffff00804c910
_n51_wifi_core_code_fffffff00804c910:
// 0xfffffff00804c910: ldrsh x9, [x20, #0xa8]
ldrsh x9, [x20, #0xa8]
.globl _n51_wifi_core_code_fffffff00804c914
_n51_wifi_core_code_fffffff00804c914:
// 0xfffffff00804c914: ldrsh x10, [x20, #0xaa]
ldrsh x10, [x20, #0xaa]
.globl _n51_wifi_core_code_fffffff00804c918
_n51_wifi_core_code_fffffff00804c918:
// 0xfffffff00804c918: ldrsh x11, [x20, #0xac]
ldrsh x11, [x20, #0xac]
.globl _n51_wifi_core_code_fffffff00804c91c
_n51_wifi_core_code_fffffff00804c91c:
// 0xfffffff00804c91c: ldrsh x12, [x20, #0xae]
ldrsh x12, [x20, #0xae]
.globl _n51_wifi_core_code_fffffff00804c920
_n51_wifi_core_code_fffffff00804c920:
// 0xfffffff00804c920: ldrsh x13, [x20, #0xb0]
ldrsh x13, [x20, #0xb0]
.globl _n51_wifi_core_code_fffffff00804c924
_n51_wifi_core_code_fffffff00804c924:
// 0xfffffff00804c924: ldrsh x14, [x20, #0xb2]
ldrsh x14, [x20, #0xb2]
.globl _n51_wifi_core_code_fffffff00804c928
_n51_wifi_core_code_fffffff00804c928:
// 0xfffffff00804c928: ldrsh x15, [x20, #0xb4]
ldrsh x15, [x20, #0xb4]
.globl _n51_wifi_core_code_fffffff00804c92c
_n51_wifi_core_code_fffffff00804c92c:
// 0xfffffff00804c92c: ldrsh x16, [x20, #0xb6]
ldrsh x16, [x20, #0xb6]
.globl _n51_wifi_core_code_fffffff00804c930
_n51_wifi_core_code_fffffff00804c930:
// 0xfffffff00804c930: ldrsh x17, [x20, #0xb8]
ldrsh x17, [x20, #0xb8]
.globl _n51_wifi_core_code_fffffff00804c934
_n51_wifi_core_code_fffffff00804c934:
// 0xfffffff00804c934: ldrsh x0, [x20, #0xba]
ldrsh x0, [x20, #0xba]
.globl _n51_wifi_core_code_fffffff00804c938
_n51_wifi_core_code_fffffff00804c938:
// 0xfffffff00804c938: ldrsh x1, [x20, #0xbc]
ldrsh x1, [x20, #0xbc]
.globl _n51_wifi_core_code_fffffff00804c93c
_n51_wifi_core_code_fffffff00804c93c:
// 0xfffffff00804c93c: stp x0, x1, [sp, #0x50]
stp x0, x1, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804c940
_n51_wifi_core_code_fffffff00804c940:
// 0xfffffff00804c940: stp x16, x17, [sp, #0x40]
stp x16, x17, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804c944
_n51_wifi_core_code_fffffff00804c944:
// 0xfffffff00804c944: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804c948
_n51_wifi_core_code_fffffff00804c948:
// 0xfffffff00804c948: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804c94c
_n51_wifi_core_code_fffffff00804c94c:
// 0xfffffff00804c94c: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c950
_n51_wifi_core_code_fffffff00804c950:
// 0xfffffff00804c950: add x2, x2, #0x10a
adrp x2, L_n51_provision_string_fffffff00725510a@PAGE
add x2, x2, L_n51_provision_string_fffffff00725510a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c954
_n51_wifi_core_code_fffffff00804c954:
// 0xfffffff00804c954: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804c958
_n51_wifi_core_code_fffffff00804c958:
// 0xfffffff00804c958: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c95c
_n51_wifi_core_code_fffffff00804c95c:
// 0xfffffff00804c95c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804c960
_n51_wifi_core_code_fffffff00804c960:
// 0xfffffff00804c960: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804c964
_n51_wifi_core_code_fffffff00804c964:
// 0xfffffff00804c964: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804c968
_n51_wifi_core_code_fffffff00804c968:
// 0xfffffff00804c968: sub w22, w24, #2
sub w22, w24, #2
.globl _n51_wifi_core_code_fffffff00804c96c
_n51_wifi_core_code_fffffff00804c96c:
// 0xfffffff00804c96c: tbnz w0, #0x1f, #0xfffffff00804ccac
tbnz w0, #0x1f, _n51_wifi_core_code_fffffff00804ccac
.globl _n51_wifi_core_code_fffffff00804c970
_n51_wifi_core_code_fffffff00804c970:
// 0xfffffff00804c970: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c974
_n51_wifi_core_code_fffffff00804c974:
// 0xfffffff00804c974: add x1, x1, #0x12e
adrp x1, L_n51_provision_string_fffffff00725512e@PAGE
add x1, x1, L_n51_provision_string_fffffff00725512e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c978
_n51_wifi_core_code_fffffff00804c978:
// 0xfffffff00804c978: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c97c
_n51_wifi_core_code_fffffff00804c97c:
// 0xfffffff00804c97c: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c980
_n51_wifi_core_code_fffffff00804c980:
// 0xfffffff00804c980: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804c984
_n51_wifi_core_code_fffffff00804c984:
// 0xfffffff00804c984: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804c988
_n51_wifi_core_code_fffffff00804c988:
// 0xfffffff00804c988: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804c98c
_n51_wifi_core_code_fffffff00804c98c:
// 0xfffffff00804c98c: ldrsh x8, [x20, #0xbe]
ldrsh x8, [x20, #0xbe]
.globl _n51_wifi_core_code_fffffff00804c990
_n51_wifi_core_code_fffffff00804c990:
// 0xfffffff00804c990: ldrsh x9, [x20, #0xc0]
ldrsh x9, [x20, #0xc0]
.globl _n51_wifi_core_code_fffffff00804c994
_n51_wifi_core_code_fffffff00804c994:
// 0xfffffff00804c994: ldrsh x10, [x20, #0xc2]
ldrsh x10, [x20, #0xc2]
.globl _n51_wifi_core_code_fffffff00804c998
_n51_wifi_core_code_fffffff00804c998:
// 0xfffffff00804c998: ldrsh x11, [x20, #0xc4]
ldrsh x11, [x20, #0xc4]
.globl _n51_wifi_core_code_fffffff00804c99c
_n51_wifi_core_code_fffffff00804c99c:
// 0xfffffff00804c99c: ldrsh x12, [x20, #0xc6]
ldrsh x12, [x20, #0xc6]
.globl _n51_wifi_core_code_fffffff00804c9a0
_n51_wifi_core_code_fffffff00804c9a0:
// 0xfffffff00804c9a0: ldrsh x13, [x20, #0xc8]
ldrsh x13, [x20, #0xc8]
.globl _n51_wifi_core_code_fffffff00804c9a4
_n51_wifi_core_code_fffffff00804c9a4:
// 0xfffffff00804c9a4: ldrsh x14, [x20, #0xca]
ldrsh x14, [x20, #0xca]
.globl _n51_wifi_core_code_fffffff00804c9a8
_n51_wifi_core_code_fffffff00804c9a8:
// 0xfffffff00804c9a8: ldrsh x15, [x20, #0xcc]
ldrsh x15, [x20, #0xcc]
.globl _n51_wifi_core_code_fffffff00804c9ac
_n51_wifi_core_code_fffffff00804c9ac:
// 0xfffffff00804c9ac: ldrsh x16, [x20, #0xce]
ldrsh x16, [x20, #0xce]
.globl _n51_wifi_core_code_fffffff00804c9b0
_n51_wifi_core_code_fffffff00804c9b0:
// 0xfffffff00804c9b0: ldrsh x17, [x20, #0xd0]
ldrsh x17, [x20, #0xd0]
.globl _n51_wifi_core_code_fffffff00804c9b4
_n51_wifi_core_code_fffffff00804c9b4:
// 0xfffffff00804c9b4: ldrsh x0, [x20, #0xd2]
ldrsh x0, [x20, #0xd2]
.globl _n51_wifi_core_code_fffffff00804c9b8
_n51_wifi_core_code_fffffff00804c9b8:
// 0xfffffff00804c9b8: ldrsh x1, [x20, #0xd4]
ldrsh x1, [x20, #0xd4]
.globl _n51_wifi_core_code_fffffff00804c9bc
_n51_wifi_core_code_fffffff00804c9bc:
// 0xfffffff00804c9bc: stp x0, x1, [sp, #0x50]
stp x0, x1, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804c9c0
_n51_wifi_core_code_fffffff00804c9c0:
// 0xfffffff00804c9c0: stp x16, x17, [sp, #0x40]
stp x16, x17, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804c9c4
_n51_wifi_core_code_fffffff00804c9c4:
// 0xfffffff00804c9c4: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804c9c8
_n51_wifi_core_code_fffffff00804c9c8:
// 0xfffffff00804c9c8: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804c9cc
_n51_wifi_core_code_fffffff00804c9cc:
// 0xfffffff00804c9cc: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c9d0
_n51_wifi_core_code_fffffff00804c9d0:
// 0xfffffff00804c9d0: add x2, x2, #0x10a
adrp x2, L_n51_provision_string_fffffff00725510a@PAGE
add x2, x2, L_n51_provision_string_fffffff00725510a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c9d4
_n51_wifi_core_code_fffffff00804c9d4:
// 0xfffffff00804c9d4: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804c9d8
_n51_wifi_core_code_fffffff00804c9d8:
// 0xfffffff00804c9d8: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c9dc
_n51_wifi_core_code_fffffff00804c9dc:
// 0xfffffff00804c9dc: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804c9e0
_n51_wifi_core_code_fffffff00804c9e0:
// 0xfffffff00804c9e0: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804c9e4
_n51_wifi_core_code_fffffff00804c9e4:
// 0xfffffff00804c9e4: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804c9e8
_n51_wifi_core_code_fffffff00804c9e8:
// 0xfffffff00804c9e8: tbnz w0, #0x1f, #0xfffffff00804ccac
tbnz w0, #0x1f, _n51_wifi_core_code_fffffff00804ccac
.globl _n51_wifi_core_code_fffffff00804c9ec
_n51_wifi_core_code_fffffff00804c9ec:
// 0xfffffff00804c9ec: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804c9f0
_n51_wifi_core_code_fffffff00804c9f0:
// 0xfffffff00804c9f0: add x1, x1, #0x135
adrp x1, L_n51_provision_string_fffffff007255135@PAGE
add x1, x1, L_n51_provision_string_fffffff007255135@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804c9f4
_n51_wifi_core_code_fffffff00804c9f4:
// 0xfffffff00804c9f4: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804c9f8
_n51_wifi_core_code_fffffff00804c9f8:
// 0xfffffff00804c9f8: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804c9fc
_n51_wifi_core_code_fffffff00804c9fc:
// 0xfffffff00804c9fc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804ca00
_n51_wifi_core_code_fffffff00804ca00:
// 0xfffffff00804ca00: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804ca04
_n51_wifi_core_code_fffffff00804ca04:
// 0xfffffff00804ca04: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804ca08
_n51_wifi_core_code_fffffff00804ca08:
// 0xfffffff00804ca08: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804ca0c
_n51_wifi_core_code_fffffff00804ca0c:
// 0xfffffff00804ca0c: tbz w8, #6, #0xfffffff00804c258
tbz w8, #6, _n51_wifi_core_code_fffffff00804c258
.globl _n51_wifi_core_code_fffffff00804ca10
_n51_wifi_core_code_fffffff00804ca10:
// 0xfffffff00804ca10: ldrsb x8, [x20, #0xd6]
ldrsb x8, [x20, #0xd6]
.globl _n51_wifi_core_code_fffffff00804ca14
_n51_wifi_core_code_fffffff00804ca14:
// 0xfffffff00804ca14: ldrsb x9, [x20, #0xd7]
ldrsb x9, [x20, #0xd7]
.globl _n51_wifi_core_code_fffffff00804ca18
_n51_wifi_core_code_fffffff00804ca18:
// 0xfffffff00804ca18: ldrsb x10, [x20, #0xd8]
ldrsb x10, [x20, #0xd8]
.globl _n51_wifi_core_code_fffffff00804ca1c
_n51_wifi_core_code_fffffff00804ca1c:
// 0xfffffff00804ca1c: ldrsb x11, [x20, #0xd9]
ldrsb x11, [x20, #0xd9]
.globl _n51_wifi_core_code_fffffff00804ca20
_n51_wifi_core_code_fffffff00804ca20:
// 0xfffffff00804ca20: ldrsb x12, [x20, #0xda]
ldrsb x12, [x20, #0xda]
.globl _n51_wifi_core_code_fffffff00804ca24
_n51_wifi_core_code_fffffff00804ca24:
// 0xfffffff00804ca24: ldrsb x13, [x20, #0xdb]
ldrsb x13, [x20, #0xdb]
.globl _n51_wifi_core_code_fffffff00804ca28
_n51_wifi_core_code_fffffff00804ca28:
// 0xfffffff00804ca28: ldrsb x14, [x20, #0xdc]
ldrsb x14, [x20, #0xdc]
.globl _n51_wifi_core_code_fffffff00804ca2c
_n51_wifi_core_code_fffffff00804ca2c:
// 0xfffffff00804ca2c: ldrsb x15, [x20, #0xdd]
ldrsb x15, [x20, #0xdd]
.globl _n51_wifi_core_code_fffffff00804ca30
_n51_wifi_core_code_fffffff00804ca30:
// 0xfffffff00804ca30: ldrsb x16, [x20, #0xde]
ldrsb x16, [x20, #0xde]
.globl _n51_wifi_core_code_fffffff00804ca34
_n51_wifi_core_code_fffffff00804ca34:
// 0xfffffff00804ca34: stp x15, x16, [sp, #0x38]
stp x15, x16, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff00804ca38
_n51_wifi_core_code_fffffff00804ca38:
// 0xfffffff00804ca38: stp x13, x14, [sp, #0x28]
stp x13, x14, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff00804ca3c
_n51_wifi_core_code_fffffff00804ca3c:
// 0xfffffff00804ca3c: stp x11, x12, [sp, #0x18]
stp x11, x12, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804ca40
_n51_wifi_core_code_fffffff00804ca40:
// 0xfffffff00804ca40: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ca44
_n51_wifi_core_code_fffffff00804ca44:
// 0xfffffff00804ca44: add x2, x2, #0x13c
adrp x2, L_n51_provision_string_fffffff00725513c@PAGE
add x2, x2, L_n51_provision_string_fffffff00725513c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ca48
_n51_wifi_core_code_fffffff00804ca48:
// 0xfffffff00804ca48: stp x9, x10, [sp, #8]
stp x9, x10, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804ca4c
_n51_wifi_core_code_fffffff00804ca4c:
// 0xfffffff00804ca4c: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804ca50
_n51_wifi_core_code_fffffff00804ca50:
// 0xfffffff00804ca50: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804ca54
_n51_wifi_core_code_fffffff00804ca54:
// 0xfffffff00804ca54: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804ca58
_n51_wifi_core_code_fffffff00804ca58:
// 0xfffffff00804ca58: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804ca5c
_n51_wifi_core_code_fffffff00804ca5c:
// 0xfffffff00804ca5c: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804ca60
_n51_wifi_core_code_fffffff00804ca60:
// 0xfffffff00804ca60: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804ca64
_n51_wifi_core_code_fffffff00804ca64:
// 0xfffffff00804ca64: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ca68
_n51_wifi_core_code_fffffff00804ca68:
// 0xfffffff00804ca68: add x1, x1, #0x157
adrp x1, L_n51_provision_string_fffffff007255157@PAGE
add x1, x1, L_n51_provision_string_fffffff007255157@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ca6c
_n51_wifi_core_code_fffffff00804ca6c:
// 0xfffffff00804ca6c: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804ca70
_n51_wifi_core_code_fffffff00804ca70:
// 0xfffffff00804ca70: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804ca74
_n51_wifi_core_code_fffffff00804ca74:
// 0xfffffff00804ca74: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804ca78
_n51_wifi_core_code_fffffff00804ca78:
// 0xfffffff00804ca78: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804ca7c
_n51_wifi_core_code_fffffff00804ca7c:
// 0xfffffff00804ca7c: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804ca80
_n51_wifi_core_code_fffffff00804ca80:
// 0xfffffff00804ca80: ldrsb x8, [x20, #0xdf]
ldrsb x8, [x20, #0xdf]
.globl _n51_wifi_core_code_fffffff00804ca84
_n51_wifi_core_code_fffffff00804ca84:
// 0xfffffff00804ca84: ldrsb x9, [x20, #0xe0]
ldrsb x9, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff00804ca88
_n51_wifi_core_code_fffffff00804ca88:
// 0xfffffff00804ca88: ldrsb x10, [x20, #0xe1]
ldrsb x10, [x20, #0xe1]
.globl _n51_wifi_core_code_fffffff00804ca8c
_n51_wifi_core_code_fffffff00804ca8c:
// 0xfffffff00804ca8c: ldrsb x11, [x20, #0xe2]
ldrsb x11, [x20, #0xe2]
.globl _n51_wifi_core_code_fffffff00804ca90
_n51_wifi_core_code_fffffff00804ca90:
// 0xfffffff00804ca90: ldrsb x12, [x20, #0xe3]
ldrsb x12, [x20, #0xe3]
.globl _n51_wifi_core_code_fffffff00804ca94
_n51_wifi_core_code_fffffff00804ca94:
// 0xfffffff00804ca94: ldrsb x13, [x20, #0xe4]
ldrsb x13, [x20, #0xe4]
.globl _n51_wifi_core_code_fffffff00804ca98
_n51_wifi_core_code_fffffff00804ca98:
// 0xfffffff00804ca98: ldrsb x14, [x20, #0xe5]
ldrsb x14, [x20, #0xe5]
.globl _n51_wifi_core_code_fffffff00804ca9c
_n51_wifi_core_code_fffffff00804ca9c:
// 0xfffffff00804ca9c: ldrsb x15, [x20, #0xe6]
ldrsb x15, [x20, #0xe6]
.globl _n51_wifi_core_code_fffffff00804caa0
_n51_wifi_core_code_fffffff00804caa0:
// 0xfffffff00804caa0: ldrsb x16, [x20, #0xe7]
ldrsb x16, [x20, #0xe7]
.globl _n51_wifi_core_code_fffffff00804caa4
_n51_wifi_core_code_fffffff00804caa4:
// 0xfffffff00804caa4: stp x15, x16, [sp, #0x38]
stp x15, x16, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff00804caa8
_n51_wifi_core_code_fffffff00804caa8:
// 0xfffffff00804caa8: stp x13, x14, [sp, #0x28]
stp x13, x14, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff00804caac
_n51_wifi_core_code_fffffff00804caac:
// 0xfffffff00804caac: stp x11, x12, [sp, #0x18]
stp x11, x12, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804cab0
_n51_wifi_core_code_fffffff00804cab0:
// 0xfffffff00804cab0: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cab4
_n51_wifi_core_code_fffffff00804cab4:
// 0xfffffff00804cab4: add x2, x2, #0x13c
adrp x2, L_n51_provision_string_fffffff00725513c@PAGE
add x2, x2, L_n51_provision_string_fffffff00725513c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cab8
_n51_wifi_core_code_fffffff00804cab8:
// 0xfffffff00804cab8: stp x9, x10, [sp, #8]
stp x9, x10, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804cabc
_n51_wifi_core_code_fffffff00804cabc:
// 0xfffffff00804cabc: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cac0
_n51_wifi_core_code_fffffff00804cac0:
// 0xfffffff00804cac0: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804cac4
_n51_wifi_core_code_fffffff00804cac4:
// 0xfffffff00804cac4: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804cac8
_n51_wifi_core_code_fffffff00804cac8:
// 0xfffffff00804cac8: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804cacc
_n51_wifi_core_code_fffffff00804cacc:
// 0xfffffff00804cacc: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804cad0
_n51_wifi_core_code_fffffff00804cad0:
// 0xfffffff00804cad0: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804cad4
_n51_wifi_core_code_fffffff00804cad4:
// 0xfffffff00804cad4: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cad8
_n51_wifi_core_code_fffffff00804cad8:
// 0xfffffff00804cad8: add x1, x1, #0x16a
adrp x1, L_n51_provision_string_fffffff00725516a@PAGE
add x1, x1, L_n51_provision_string_fffffff00725516a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cadc
_n51_wifi_core_code_fffffff00804cadc:
// 0xfffffff00804cadc: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cae0
_n51_wifi_core_code_fffffff00804cae0:
// 0xfffffff00804cae0: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cae4
_n51_wifi_core_code_fffffff00804cae4:
// 0xfffffff00804cae4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cae8
_n51_wifi_core_code_fffffff00804cae8:
// 0xfffffff00804cae8: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804caec
_n51_wifi_core_code_fffffff00804caec:
// 0xfffffff00804caec: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804caf0
_n51_wifi_core_code_fffffff00804caf0:
// 0xfffffff00804caf0: ldrsb x8, [x20, #0xe8]
ldrsb x8, [x20, #0xe8]
.globl _n51_wifi_core_code_fffffff00804caf4
_n51_wifi_core_code_fffffff00804caf4:
// 0xfffffff00804caf4: ldrsb x9, [x20, #0xe9]
ldrsb x9, [x20, #0xe9]
.globl _n51_wifi_core_code_fffffff00804caf8
_n51_wifi_core_code_fffffff00804caf8:
// 0xfffffff00804caf8: ldrsb x10, [x20, #0xea]
ldrsb x10, [x20, #0xea]
.globl _n51_wifi_core_code_fffffff00804cafc
_n51_wifi_core_code_fffffff00804cafc:
// 0xfffffff00804cafc: ldrsb x11, [x20, #0xeb]
ldrsb x11, [x20, #0xeb]
.globl _n51_wifi_core_code_fffffff00804cb00
_n51_wifi_core_code_fffffff00804cb00:
// 0xfffffff00804cb00: ldrsb x12, [x20, #0xec]
ldrsb x12, [x20, #0xec]
.globl _n51_wifi_core_code_fffffff00804cb04
_n51_wifi_core_code_fffffff00804cb04:
// 0xfffffff00804cb04: ldrsb x13, [x20, #0xed]
ldrsb x13, [x20, #0xed]
.globl _n51_wifi_core_code_fffffff00804cb08
_n51_wifi_core_code_fffffff00804cb08:
// 0xfffffff00804cb08: ldrsb x14, [x20, #0xee]
ldrsb x14, [x20, #0xee]
.globl _n51_wifi_core_code_fffffff00804cb0c
_n51_wifi_core_code_fffffff00804cb0c:
// 0xfffffff00804cb0c: ldrsb x15, [x20, #0xef]
ldrsb x15, [x20, #0xef]
.globl _n51_wifi_core_code_fffffff00804cb10
_n51_wifi_core_code_fffffff00804cb10:
// 0xfffffff00804cb10: ldrsb x16, [x20, #0xf0]
ldrsb x16, [x20, #0xf0]
.globl _n51_wifi_core_code_fffffff00804cb14
_n51_wifi_core_code_fffffff00804cb14:
// 0xfffffff00804cb14: stp x15, x16, [sp, #0x38]
stp x15, x16, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff00804cb18
_n51_wifi_core_code_fffffff00804cb18:
// 0xfffffff00804cb18: stp x13, x14, [sp, #0x28]
stp x13, x14, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff00804cb1c
_n51_wifi_core_code_fffffff00804cb1c:
// 0xfffffff00804cb1c: stp x11, x12, [sp, #0x18]
stp x11, x12, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00804cb20
_n51_wifi_core_code_fffffff00804cb20:
// 0xfffffff00804cb20: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cb24
_n51_wifi_core_code_fffffff00804cb24:
// 0xfffffff00804cb24: add x2, x2, #0x13c
adrp x2, L_n51_provision_string_fffffff00725513c@PAGE
add x2, x2, L_n51_provision_string_fffffff00725513c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cb28
_n51_wifi_core_code_fffffff00804cb28:
// 0xfffffff00804cb28: stp x9, x10, [sp, #8]
stp x9, x10, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804cb2c
_n51_wifi_core_code_fffffff00804cb2c:
// 0xfffffff00804cb2c: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cb30
_n51_wifi_core_code_fffffff00804cb30:
// 0xfffffff00804cb30: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804cb34
_n51_wifi_core_code_fffffff00804cb34:
// 0xfffffff00804cb34: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804cb38
_n51_wifi_core_code_fffffff00804cb38:
// 0xfffffff00804cb38: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804cb3c
_n51_wifi_core_code_fffffff00804cb3c:
// 0xfffffff00804cb3c: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804cb40
_n51_wifi_core_code_fffffff00804cb40:
// 0xfffffff00804cb40: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804cb44
_n51_wifi_core_code_fffffff00804cb44:
// 0xfffffff00804cb44: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cb48
_n51_wifi_core_code_fffffff00804cb48:
// 0xfffffff00804cb48: add x1, x1, #0x17e
adrp x1, L_n51_provision_string_fffffff00725517e@PAGE
add x1, x1, L_n51_provision_string_fffffff00725517e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cb4c
_n51_wifi_core_code_fffffff00804cb4c:
// 0xfffffff00804cb4c: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cb50
_n51_wifi_core_code_fffffff00804cb50:
// 0xfffffff00804cb50: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cb54
_n51_wifi_core_code_fffffff00804cb54:
// 0xfffffff00804cb54: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cb58
_n51_wifi_core_code_fffffff00804cb58:
// 0xfffffff00804cb58: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804cb5c
_n51_wifi_core_code_fffffff00804cb5c:
// 0xfffffff00804cb5c: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804cb60
_n51_wifi_core_code_fffffff00804cb60:
// 0xfffffff00804cb60: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804cb64
_n51_wifi_core_code_fffffff00804cb64:
// 0xfffffff00804cb64: tbz w8, #7, #0xfffffff00804c25c
tbz w8, #7, _n51_wifi_core_code_fffffff00804c25c
.globl _n51_wifi_core_code_fffffff00804cb68
_n51_wifi_core_code_fffffff00804cb68:
// 0xfffffff00804cb68: ldrsb x8, [x20, #0xf1]
ldrsb x8, [x20, #0xf1]
.globl _n51_wifi_core_code_fffffff00804cb6c
_n51_wifi_core_code_fffffff00804cb6c:
// 0xfffffff00804cb6c: ldrsb x9, [x20, #0xf2]
ldrsb x9, [x20, #0xf2]
.globl _n51_wifi_core_code_fffffff00804cb70
_n51_wifi_core_code_fffffff00804cb70:
// 0xfffffff00804cb70: ldrsb x10, [x20, #0xf3]
ldrsb x10, [x20, #0xf3]
.globl _n51_wifi_core_code_fffffff00804cb74
_n51_wifi_core_code_fffffff00804cb74:
// 0xfffffff00804cb74: ldrsb x11, [x20, #0xf4]
ldrsb x11, [x20, #0xf4]
.globl _n51_wifi_core_code_fffffff00804cb78
_n51_wifi_core_code_fffffff00804cb78:
// 0xfffffff00804cb78: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804cb7c
_n51_wifi_core_code_fffffff00804cb7c:
// 0xfffffff00804cb7c: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804cb80
_n51_wifi_core_code_fffffff00804cb80:
// 0xfffffff00804cb80: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cb84
_n51_wifi_core_code_fffffff00804cb84:
// 0xfffffff00804cb84: add x2, x2, #0x193
adrp x2, L_n51_provision_string_fffffff007255193@PAGE
add x2, x2, L_n51_provision_string_fffffff007255193@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cb88
_n51_wifi_core_code_fffffff00804cb88:
// 0xfffffff00804cb88: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cb8c
_n51_wifi_core_code_fffffff00804cb8c:
// 0xfffffff00804cb8c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804cb90
_n51_wifi_core_code_fffffff00804cb90:
// 0xfffffff00804cb90: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804cb94
_n51_wifi_core_code_fffffff00804cb94:
// 0xfffffff00804cb94: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804cb98
_n51_wifi_core_code_fffffff00804cb98:
// 0xfffffff00804cb98: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804cb9c
_n51_wifi_core_code_fffffff00804cb9c:
// 0xfffffff00804cb9c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cba0
_n51_wifi_core_code_fffffff00804cba0:
// 0xfffffff00804cba0: add x1, x1, #0x19f
adrp x1, L_n51_provision_string_fffffff00725519f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725519f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cba4
_n51_wifi_core_code_fffffff00804cba4:
// 0xfffffff00804cba4: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cba8
_n51_wifi_core_code_fffffff00804cba8:
// 0xfffffff00804cba8: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cbac
_n51_wifi_core_code_fffffff00804cbac:
// 0xfffffff00804cbac: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cbb0
_n51_wifi_core_code_fffffff00804cbb0:
// 0xfffffff00804cbb0: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804cbb4
_n51_wifi_core_code_fffffff00804cbb4:
// 0xfffffff00804cbb4: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804cbb8
_n51_wifi_core_code_fffffff00804cbb8:
// 0xfffffff00804cbb8: ldrsb x8, [x20, #0xf5]
ldrsb x8, [x20, #0xf5]
.globl _n51_wifi_core_code_fffffff00804cbbc
_n51_wifi_core_code_fffffff00804cbbc:
// 0xfffffff00804cbbc: ldrsb x9, [x20, #0xf6]
ldrsb x9, [x20, #0xf6]
.globl _n51_wifi_core_code_fffffff00804cbc0
_n51_wifi_core_code_fffffff00804cbc0:
// 0xfffffff00804cbc0: ldrsb x10, [x20, #0xf7]
ldrsb x10, [x20, #0xf7]
.globl _n51_wifi_core_code_fffffff00804cbc4
_n51_wifi_core_code_fffffff00804cbc4:
// 0xfffffff00804cbc4: ldrsb x11, [x20, #0xf8]
ldrsb x11, [x20, #0xf8]
.globl _n51_wifi_core_code_fffffff00804cbc8
_n51_wifi_core_code_fffffff00804cbc8:
// 0xfffffff00804cbc8: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804cbcc
_n51_wifi_core_code_fffffff00804cbcc:
// 0xfffffff00804cbcc: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804cbd0
_n51_wifi_core_code_fffffff00804cbd0:
// 0xfffffff00804cbd0: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cbd4
_n51_wifi_core_code_fffffff00804cbd4:
// 0xfffffff00804cbd4: add x2, x2, #0x193
adrp x2, L_n51_provision_string_fffffff007255193@PAGE
add x2, x2, L_n51_provision_string_fffffff007255193@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cbd8
_n51_wifi_core_code_fffffff00804cbd8:
// 0xfffffff00804cbd8: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cbdc
_n51_wifi_core_code_fffffff00804cbdc:
// 0xfffffff00804cbdc: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804cbe0
_n51_wifi_core_code_fffffff00804cbe0:
// 0xfffffff00804cbe0: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804cbe4
_n51_wifi_core_code_fffffff00804cbe4:
// 0xfffffff00804cbe4: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804cbe8
_n51_wifi_core_code_fffffff00804cbe8:
// 0xfffffff00804cbe8: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804cbec
_n51_wifi_core_code_fffffff00804cbec:
// 0xfffffff00804cbec: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cbf0
_n51_wifi_core_code_fffffff00804cbf0:
// 0xfffffff00804cbf0: add x1, x1, #0x1b3
adrp x1, L_n51_provision_string_fffffff0072551b3@PAGE
add x1, x1, L_n51_provision_string_fffffff0072551b3@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cbf4
_n51_wifi_core_code_fffffff00804cbf4:
// 0xfffffff00804cbf4: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cbf8
_n51_wifi_core_code_fffffff00804cbf8:
// 0xfffffff00804cbf8: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cbfc
_n51_wifi_core_code_fffffff00804cbfc:
// 0xfffffff00804cbfc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cc00
_n51_wifi_core_code_fffffff00804cc00:
// 0xfffffff00804cc00: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804cc04
_n51_wifi_core_code_fffffff00804cc04:
// 0xfffffff00804cc04: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804cc08
_n51_wifi_core_code_fffffff00804cc08:
// 0xfffffff00804cc08: ldrsb x8, [x20, #0xf9]
ldrsb x8, [x20, #0xf9]
.globl _n51_wifi_core_code_fffffff00804cc0c
_n51_wifi_core_code_fffffff00804cc0c:
// 0xfffffff00804cc0c: ldrsb x9, [x20, #0xfa]
ldrsb x9, [x20, #0xfa]
.globl _n51_wifi_core_code_fffffff00804cc10
_n51_wifi_core_code_fffffff00804cc10:
// 0xfffffff00804cc10: ldrsb x10, [x20, #0xfb]
ldrsb x10, [x20, #0xfb]
.globl _n51_wifi_core_code_fffffff00804cc14
_n51_wifi_core_code_fffffff00804cc14:
// 0xfffffff00804cc14: ldrsb x11, [x20, #0xfc]
ldrsb x11, [x20, #0xfc]
.globl _n51_wifi_core_code_fffffff00804cc18
_n51_wifi_core_code_fffffff00804cc18:
// 0xfffffff00804cc18: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804cc1c
_n51_wifi_core_code_fffffff00804cc1c:
// 0xfffffff00804cc1c: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804cc20
_n51_wifi_core_code_fffffff00804cc20:
// 0xfffffff00804cc20: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cc24
_n51_wifi_core_code_fffffff00804cc24:
// 0xfffffff00804cc24: add x2, x2, #0x193
adrp x2, L_n51_provision_string_fffffff007255193@PAGE
add x2, x2, L_n51_provision_string_fffffff007255193@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cc28
_n51_wifi_core_code_fffffff00804cc28:
// 0xfffffff00804cc28: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cc2c
_n51_wifi_core_code_fffffff00804cc2c:
// 0xfffffff00804cc2c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804cc30
_n51_wifi_core_code_fffffff00804cc30:
// 0xfffffff00804cc30: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804cc34
_n51_wifi_core_code_fffffff00804cc34:
// 0xfffffff00804cc34: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804cc38
_n51_wifi_core_code_fffffff00804cc38:
// 0xfffffff00804cc38: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804cc3c
_n51_wifi_core_code_fffffff00804cc3c:
// 0xfffffff00804cc3c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cc40
_n51_wifi_core_code_fffffff00804cc40:
// 0xfffffff00804cc40: add x1, x1, #0x1c8
adrp x1, L_n51_provision_string_fffffff0072551c8@PAGE
add x1, x1, L_n51_provision_string_fffffff0072551c8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cc44
_n51_wifi_core_code_fffffff00804cc44:
// 0xfffffff00804cc44: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cc48
_n51_wifi_core_code_fffffff00804cc48:
// 0xfffffff00804cc48: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cc4c
_n51_wifi_core_code_fffffff00804cc4c:
// 0xfffffff00804cc4c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cc50
_n51_wifi_core_code_fffffff00804cc50:
// 0xfffffff00804cc50: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804cc54
_n51_wifi_core_code_fffffff00804cc54:
// 0xfffffff00804cc54: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804cc58
_n51_wifi_core_code_fffffff00804cc58:
// 0xfffffff00804cc58: ldrsb x8, [x20, #0xfd]
ldrsb x8, [x20, #0xfd]
.globl _n51_wifi_core_code_fffffff00804cc5c
_n51_wifi_core_code_fffffff00804cc5c:
// 0xfffffff00804cc5c: ldrsb x9, [x20, #0xfe]
ldrsb x9, [x20, #0xfe]
.globl _n51_wifi_core_code_fffffff00804cc60
_n51_wifi_core_code_fffffff00804cc60:
// 0xfffffff00804cc60: ldrsb x10, [x20, #0xff]
ldrsb x10, [x20, #0xff]
.globl _n51_wifi_core_code_fffffff00804cc64
_n51_wifi_core_code_fffffff00804cc64:
// 0xfffffff00804cc64: ldrsb x11, [x20, #0x100]
ldrsb x11, [x20, #0x100]
.globl _n51_wifi_core_code_fffffff00804cc68
_n51_wifi_core_code_fffffff00804cc68:
// 0xfffffff00804cc68: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804cc6c
_n51_wifi_core_code_fffffff00804cc6c:
// 0xfffffff00804cc6c: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804cc70
_n51_wifi_core_code_fffffff00804cc70:
// 0xfffffff00804cc70: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cc74
_n51_wifi_core_code_fffffff00804cc74:
// 0xfffffff00804cc74: add x2, x2, #0x193
adrp x2, L_n51_provision_string_fffffff007255193@PAGE
add x2, x2, L_n51_provision_string_fffffff007255193@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cc78
_n51_wifi_core_code_fffffff00804cc78:
// 0xfffffff00804cc78: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cc7c
_n51_wifi_core_code_fffffff00804cc7c:
// 0xfffffff00804cc7c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804cc80
_n51_wifi_core_code_fffffff00804cc80:
// 0xfffffff00804cc80: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804cc84
_n51_wifi_core_code_fffffff00804cc84:
// 0xfffffff00804cc84: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804cc88
_n51_wifi_core_code_fffffff00804cc88:
// 0xfffffff00804cc88: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804cc8c
_n51_wifi_core_code_fffffff00804cc8c:
// 0xfffffff00804cc8c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cc90
_n51_wifi_core_code_fffffff00804cc90:
// 0xfffffff00804cc90: add x1, x1, #0x1dd
adrp x1, L_n51_provision_string_fffffff0072551dd@PAGE
add x1, x1, L_n51_provision_string_fffffff0072551dd@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cc94
_n51_wifi_core_code_fffffff00804cc94:
// 0xfffffff00804cc94: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cc98
_n51_wifi_core_code_fffffff00804cc98:
// 0xfffffff00804cc98: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cc9c
_n51_wifi_core_code_fffffff00804cc9c:
// 0xfffffff00804cc9c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cca0
_n51_wifi_core_code_fffffff00804cca0:
// 0xfffffff00804cca0: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804cca4
_n51_wifi_core_code_fffffff00804cca4:
// 0xfffffff00804cca4: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804cca8
_n51_wifi_core_code_fffffff00804cca8:
// 0xfffffff00804cca8: b #0xfffffff00804c25c
b _n51_wifi_core_code_fffffff00804c25c
.globl _n51_wifi_core_code_fffffff00804ccac
_n51_wifi_core_code_fffffff00804ccac:
// 0xfffffff00804ccac: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804ccb0
_n51_wifi_core_code_fffffff00804ccb0:
// 0xfffffff00804ccb0: b #0xfffffff00804d1ec
b _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804ccb4
_n51_wifi_core_code_fffffff00804ccb4:
// 0xfffffff00804ccb4: ldrb w8, [x20, #0x157]
ldrb w8, [x20, #0x157]
.globl _n51_wifi_core_code_fffffff00804ccb8
_n51_wifi_core_code_fffffff00804ccb8:
// 0xfffffff00804ccb8: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804ccbc
_n51_wifi_core_code_fffffff00804ccbc:
// 0xfffffff00804ccbc: adrp x2, #0xfffffff0071c6000
nop
.globl _n51_wifi_core_code_fffffff00804ccc0
_n51_wifi_core_code_fffffff00804ccc0:
// 0xfffffff00804ccc0: add x2, x2, #0x92e
adrp x2, L_n51_provision_string_fffffff0071c692e@PAGE
add x2, x2, L_n51_provision_string_fffffff0071c692e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ccc4
_n51_wifi_core_code_fffffff00804ccc4:
// 0xfffffff00804ccc4: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804ccc8
_n51_wifi_core_code_fffffff00804ccc8:
// 0xfffffff00804ccc8: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804cccc
_n51_wifi_core_code_fffffff00804cccc:
// 0xfffffff00804cccc: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804ccd0
_n51_wifi_core_code_fffffff00804ccd0:
// 0xfffffff00804ccd0: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804ccd4
_n51_wifi_core_code_fffffff00804ccd4:
// 0xfffffff00804ccd4: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804ccd8
_n51_wifi_core_code_fffffff00804ccd8:
// 0xfffffff00804ccd8: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ccdc
_n51_wifi_core_code_fffffff00804ccdc:
// 0xfffffff00804ccdc: add x1, x1, #0x23f
adrp x1, L_n51_provision_string_fffffff00725523f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725523f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cce0
_n51_wifi_core_code_fffffff00804cce0:
// 0xfffffff00804cce0: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cce4
_n51_wifi_core_code_fffffff00804cce4:
// 0xfffffff00804cce4: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cce8
_n51_wifi_core_code_fffffff00804cce8:
// 0xfffffff00804cce8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804ccec
_n51_wifi_core_code_fffffff00804ccec:
// 0xfffffff00804ccec: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804ccf0
_n51_wifi_core_code_fffffff00804ccf0:
// 0xfffffff00804ccf0: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804ccf4
_n51_wifi_core_code_fffffff00804ccf4:
// 0xfffffff00804ccf4: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804ccf8
_n51_wifi_core_code_fffffff00804ccf8:
// 0xfffffff00804ccf8: tbz w8, #0x10, #0xfffffff00804c27c
tbz w8, #0x10, _n51_wifi_core_code_fffffff00804c27c
.globl _n51_wifi_core_code_fffffff00804ccfc
_n51_wifi_core_code_fffffff00804ccfc:
// 0xfffffff00804ccfc: mov w23, #0x80
mov w23, #0x80
.globl _n51_wifi_core_code_fffffff00804cd00
_n51_wifi_core_code_fffffff00804cd00:
// 0xfffffff00804cd00: add x26, sp, #0xc8
add x26, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cd04
_n51_wifi_core_code_fffffff00804cd04:
// 0xfffffff00804cd04: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cd08
_n51_wifi_core_code_fffffff00804cd08:
// 0xfffffff00804cd08: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cd0c
_n51_wifi_core_code_fffffff00804cd0c:
// 0xfffffff00804cd0c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00804cd10
_n51_wifi_core_code_fffffff00804cd10:
// 0xfffffff00804cd10: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff00804cd14
_n51_wifi_core_code_fffffff00804cd14:
// 0xfffffff00804cd14: mov w25, #0
mov w25, #0
.globl _n51_wifi_core_code_fffffff00804cd18
_n51_wifi_core_code_fffffff00804cd18:
// 0xfffffff00804cd18: mov w27, #0x15c
mov w27, #0x15c
.globl _n51_wifi_core_code_fffffff00804cd1c
_n51_wifi_core_code_fffffff00804cd1c:
// 0xfffffff00804cd1c: adrp x22, #0xfffffff0071c6000
nop
.globl _n51_wifi_core_code_fffffff00804cd20
_n51_wifi_core_code_fffffff00804cd20:
// 0xfffffff00804cd20: add x22, x22, #0x8f4
adrp x22, L_n51_provision_string_fffffff0071c68f4@PAGE
add x22, x22, L_n51_provision_string_fffffff0071c68f4@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cd24
_n51_wifi_core_code_fffffff00804cd24:
// 0xfffffff00804cd24: add x0, x26, w25, sxtw
add x0, x26, w25, sxtw
.globl _n51_wifi_core_code_fffffff00804cd28
_n51_wifi_core_code_fffffff00804cd28:
// 0xfffffff00804cd28: ldrb w8, [x20, x27]
ldrb w8, [x20, x27]
.globl _n51_wifi_core_code_fffffff00804cd2c
_n51_wifi_core_code_fffffff00804cd2c:
// 0xfffffff00804cd2c: sub x1, x23, w25, sxtw
sub x1, x23, w25, sxtw
.globl _n51_wifi_core_code_fffffff00804cd30
_n51_wifi_core_code_fffffff00804cd30:
// 0xfffffff00804cd30: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804cd34
_n51_wifi_core_code_fffffff00804cd34:
// 0xfffffff00804cd34: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff00804cd38
_n51_wifi_core_code_fffffff00804cd38:
// 0xfffffff00804cd38: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804cd3c
_n51_wifi_core_code_fffffff00804cd3c:
// 0xfffffff00804cd3c: sxtw x8, w0
sxtw x8, w0
.globl _n51_wifi_core_code_fffffff00804cd40
_n51_wifi_core_code_fffffff00804cd40:
// 0xfffffff00804cd40: add x25, x8, w25, sxtw
add x25, x8, w25, sxtw
.globl _n51_wifi_core_code_fffffff00804cd44
_n51_wifi_core_code_fffffff00804cd44:
// 0xfffffff00804cd44: add x27, x27, #1
add x27, x27, #1
.globl _n51_wifi_core_code_fffffff00804cd48
_n51_wifi_core_code_fffffff00804cd48:
// 0xfffffff00804cd48: cmp x27, #0x163
cmp x27, #0x163
.globl _n51_wifi_core_code_fffffff00804cd4c
_n51_wifi_core_code_fffffff00804cd4c:
// 0xfffffff00804cd4c: b.ne #0xfffffff00804cd24
b.ne _n51_wifi_core_code_fffffff00804cd24
.globl _n51_wifi_core_code_fffffff00804cd50
_n51_wifi_core_code_fffffff00804cd50:
// 0xfffffff00804cd50: add x8, sp, #0xc8
add x8, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cd54
_n51_wifi_core_code_fffffff00804cd54:
// 0xfffffff00804cd54: add x8, x8, x25
add x8, x8, x25
.globl _n51_wifi_core_code_fffffff00804cd58
_n51_wifi_core_code_fffffff00804cd58:
// 0xfffffff00804cd58: sturb wzr, [x8, #-1]
sturb wzr, [x8, #-1]
.globl _n51_wifi_core_code_fffffff00804cd5c
_n51_wifi_core_code_fffffff00804cd5c:
// 0xfffffff00804cd5c: mov w0, #0x2be
mov w0, #0x2be
.globl _n51_wifi_core_code_fffffff00804cd60
_n51_wifi_core_code_fffffff00804cd60:
// 0xfffffff00804cd60: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804cd64
_n51_wifi_core_code_fffffff00804cd64:
// 0xfffffff00804cd64: cmp w25, #0x7f
cmp w25, #0x7f
.globl _n51_wifi_core_code_fffffff00804cd68
_n51_wifi_core_code_fffffff00804cd68:
// 0xfffffff00804cd68: b.hi #0xfffffff00804d1ec
b.hi _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804cd6c
_n51_wifi_core_code_fffffff00804cd6c:
// 0xfffffff00804cd6c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cd70
_n51_wifi_core_code_fffffff00804cd70:
// 0xfffffff00804cd70: add x1, x1, #0x24d
adrp x1, L_n51_provision_string_fffffff00725524d@PAGE
add x1, x1, L_n51_provision_string_fffffff00725524d@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cd74
_n51_wifi_core_code_fffffff00804cd74:
// 0xfffffff00804cd74: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cd78
_n51_wifi_core_code_fffffff00804cd78:
// 0xfffffff00804cd78: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cd7c
_n51_wifi_core_code_fffffff00804cd7c:
// 0xfffffff00804cd7c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cd80
_n51_wifi_core_code_fffffff00804cd80:
// 0xfffffff00804cd80: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804cd84
_n51_wifi_core_code_fffffff00804cd84:
// 0xfffffff00804cd84: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804cd88
_n51_wifi_core_code_fffffff00804cd88:
// 0xfffffff00804cd88: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804cd8c
_n51_wifi_core_code_fffffff00804cd8c:
// 0xfffffff00804cd8c: tbz w8, #0xc, #0xfffffff00804c280
tbz w8, #0xc, _n51_wifi_core_code_fffffff00804c280
.globl _n51_wifi_core_code_fffffff00804cd90
_n51_wifi_core_code_fffffff00804cd90:
// 0xfffffff00804cd90: add x3, x20, #0x164
add x3, x20, #0x164
.globl _n51_wifi_core_code_fffffff00804cd94
_n51_wifi_core_code_fffffff00804cd94:
// 0xfffffff00804cd94: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cd98
_n51_wifi_core_code_fffffff00804cd98:
// 0xfffffff00804cd98: add x5, x5, #0x262
adrp x5, L_n51_provision_string_fffffff007255262@PAGE
add x5, x5, L_n51_provision_string_fffffff007255262@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cd9c
_n51_wifi_core_code_fffffff00804cd9c:
// 0xfffffff00804cd9c: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cda0
_n51_wifi_core_code_fffffff00804cda0:
// 0xfffffff00804cda0: mov w4, #0x10
mov w4, #0x10
.globl _n51_wifi_core_code_fffffff00804cda4
_n51_wifi_core_code_fffffff00804cda4:
// 0xfffffff00804cda4: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cda8
_n51_wifi_core_code_fffffff00804cda8:
// 0xfffffff00804cda8: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cdac
_n51_wifi_core_code_fffffff00804cdac:
// 0xfffffff00804cdac: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cdb0
_n51_wifi_core_code_fffffff00804cdb0:
// 0xfffffff00804cdb0: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804cdb4
_n51_wifi_core_code_fffffff00804cdb4:
// 0xfffffff00804cdb4: add x3, x20, #0x174
add x3, x20, #0x174
.globl _n51_wifi_core_code_fffffff00804cdb8
_n51_wifi_core_code_fffffff00804cdb8:
// 0xfffffff00804cdb8: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cdbc
_n51_wifi_core_code_fffffff00804cdbc:
// 0xfffffff00804cdbc: add x5, x5, #0x272
adrp x5, L_n51_provision_string_fffffff007255272@PAGE
add x5, x5, L_n51_provision_string_fffffff007255272@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cdc0
_n51_wifi_core_code_fffffff00804cdc0:
// 0xfffffff00804cdc0: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cdc4
_n51_wifi_core_code_fffffff00804cdc4:
// 0xfffffff00804cdc4: mov w4, #0x10
mov w4, #0x10
.globl _n51_wifi_core_code_fffffff00804cdc8
_n51_wifi_core_code_fffffff00804cdc8:
// 0xfffffff00804cdc8: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cdcc
_n51_wifi_core_code_fffffff00804cdcc:
// 0xfffffff00804cdcc: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cdd0
_n51_wifi_core_code_fffffff00804cdd0:
// 0xfffffff00804cdd0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cdd4
_n51_wifi_core_code_fffffff00804cdd4:
// 0xfffffff00804cdd4: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804cdd8
_n51_wifi_core_code_fffffff00804cdd8:
// 0xfffffff00804cdd8: add x3, x20, #0x184
add x3, x20, #0x184
.globl _n51_wifi_core_code_fffffff00804cddc
_n51_wifi_core_code_fffffff00804cddc:
// 0xfffffff00804cddc: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cde0
_n51_wifi_core_code_fffffff00804cde0:
// 0xfffffff00804cde0: add x5, x5, #0x282
adrp x5, L_n51_provision_string_fffffff007255282@PAGE
add x5, x5, L_n51_provision_string_fffffff007255282@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cde4
_n51_wifi_core_code_fffffff00804cde4:
// 0xfffffff00804cde4: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cde8
_n51_wifi_core_code_fffffff00804cde8:
// 0xfffffff00804cde8: mov w4, #0x10
mov w4, #0x10
.globl _n51_wifi_core_code_fffffff00804cdec
_n51_wifi_core_code_fffffff00804cdec:
// 0xfffffff00804cdec: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cdf0
_n51_wifi_core_code_fffffff00804cdf0:
// 0xfffffff00804cdf0: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cdf4
_n51_wifi_core_code_fffffff00804cdf4:
// 0xfffffff00804cdf4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cdf8
_n51_wifi_core_code_fffffff00804cdf8:
// 0xfffffff00804cdf8: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804cdfc
_n51_wifi_core_code_fffffff00804cdfc:
// 0xfffffff00804cdfc: add x3, x20, #0x194
add x3, x20, #0x194
.globl _n51_wifi_core_code_fffffff00804ce00
_n51_wifi_core_code_fffffff00804ce00:
// 0xfffffff00804ce00: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ce04
_n51_wifi_core_code_fffffff00804ce04:
// 0xfffffff00804ce04: add x5, x5, #0x292
adrp x5, L_n51_provision_string_fffffff007255292@PAGE
add x5, x5, L_n51_provision_string_fffffff007255292@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ce08
_n51_wifi_core_code_fffffff00804ce08:
// 0xfffffff00804ce08: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804ce0c
_n51_wifi_core_code_fffffff00804ce0c:
// 0xfffffff00804ce0c: mov w4, #0x10
mov w4, #0x10
.globl _n51_wifi_core_code_fffffff00804ce10
_n51_wifi_core_code_fffffff00804ce10:
// 0xfffffff00804ce10: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804ce14
_n51_wifi_core_code_fffffff00804ce14:
// 0xfffffff00804ce14: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804ce18
_n51_wifi_core_code_fffffff00804ce18:
// 0xfffffff00804ce18: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804ce1c
_n51_wifi_core_code_fffffff00804ce1c:
// 0xfffffff00804ce1c: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804ce20
_n51_wifi_core_code_fffffff00804ce20:
// 0xfffffff00804ce20: add x3, x20, #0x1a4
add x3, x20, #0x1a4
.globl _n51_wifi_core_code_fffffff00804ce24
_n51_wifi_core_code_fffffff00804ce24:
// 0xfffffff00804ce24: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ce28
_n51_wifi_core_code_fffffff00804ce28:
// 0xfffffff00804ce28: add x5, x5, #0x2a2
adrp x5, L_n51_provision_string_fffffff0072552a2@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552a2@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ce2c
_n51_wifi_core_code_fffffff00804ce2c:
// 0xfffffff00804ce2c: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804ce30
_n51_wifi_core_code_fffffff00804ce30:
// 0xfffffff00804ce30: mov w4, #0x10
mov w4, #0x10
.globl _n51_wifi_core_code_fffffff00804ce34
_n51_wifi_core_code_fffffff00804ce34:
// 0xfffffff00804ce34: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804ce38
_n51_wifi_core_code_fffffff00804ce38:
// 0xfffffff00804ce38: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804ce3c
_n51_wifi_core_code_fffffff00804ce3c:
// 0xfffffff00804ce3c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804ce40
_n51_wifi_core_code_fffffff00804ce40:
// 0xfffffff00804ce40: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804ce44
_n51_wifi_core_code_fffffff00804ce44:
// 0xfffffff00804ce44: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804ce48
_n51_wifi_core_code_fffffff00804ce48:
// 0xfffffff00804ce48: tbz w8, #0xd, #0xfffffff00804c284
tbz w8, #0xd, _n51_wifi_core_code_fffffff00804c284
.globl _n51_wifi_core_code_fffffff00804ce4c
_n51_wifi_core_code_fffffff00804ce4c:
// 0xfffffff00804ce4c: add x3, x20, #0x1b4
add x3, x20, #0x1b4
.globl _n51_wifi_core_code_fffffff00804ce50
_n51_wifi_core_code_fffffff00804ce50:
// 0xfffffff00804ce50: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ce54
_n51_wifi_core_code_fffffff00804ce54:
// 0xfffffff00804ce54: add x5, x5, #0x2b2
adrp x5, L_n51_provision_string_fffffff0072552b2@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552b2@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ce58
_n51_wifi_core_code_fffffff00804ce58:
// 0xfffffff00804ce58: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804ce5c
_n51_wifi_core_code_fffffff00804ce5c:
// 0xfffffff00804ce5c: mov w4, #0x18
mov w4, #0x18
.globl _n51_wifi_core_code_fffffff00804ce60
_n51_wifi_core_code_fffffff00804ce60:
// 0xfffffff00804ce60: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804ce64
_n51_wifi_core_code_fffffff00804ce64:
// 0xfffffff00804ce64: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804ce68
_n51_wifi_core_code_fffffff00804ce68:
// 0xfffffff00804ce68: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804ce6c
_n51_wifi_core_code_fffffff00804ce6c:
// 0xfffffff00804ce6c: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804ce70
_n51_wifi_core_code_fffffff00804ce70:
// 0xfffffff00804ce70: add x3, x20, #0x1cc
add x3, x20, #0x1cc
.globl _n51_wifi_core_code_fffffff00804ce74
_n51_wifi_core_code_fffffff00804ce74:
// 0xfffffff00804ce74: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ce78
_n51_wifi_core_code_fffffff00804ce78:
// 0xfffffff00804ce78: add x5, x5, #0x2c1
adrp x5, L_n51_provision_string_fffffff0072552c1@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552c1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ce7c
_n51_wifi_core_code_fffffff00804ce7c:
// 0xfffffff00804ce7c: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804ce80
_n51_wifi_core_code_fffffff00804ce80:
// 0xfffffff00804ce80: mov w4, #0x18
mov w4, #0x18
.globl _n51_wifi_core_code_fffffff00804ce84
_n51_wifi_core_code_fffffff00804ce84:
// 0xfffffff00804ce84: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804ce88
_n51_wifi_core_code_fffffff00804ce88:
// 0xfffffff00804ce88: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804ce8c
_n51_wifi_core_code_fffffff00804ce8c:
// 0xfffffff00804ce8c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804ce90
_n51_wifi_core_code_fffffff00804ce90:
// 0xfffffff00804ce90: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804ce94
_n51_wifi_core_code_fffffff00804ce94:
// 0xfffffff00804ce94: add x3, x20, #0x1e4
add x3, x20, #0x1e4
.globl _n51_wifi_core_code_fffffff00804ce98
_n51_wifi_core_code_fffffff00804ce98:
// 0xfffffff00804ce98: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ce9c
_n51_wifi_core_code_fffffff00804ce9c:
// 0xfffffff00804ce9c: add x5, x5, #0x2d1
adrp x5, L_n51_provision_string_fffffff0072552d1@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552d1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cea0
_n51_wifi_core_code_fffffff00804cea0:
// 0xfffffff00804cea0: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cea4
_n51_wifi_core_code_fffffff00804cea4:
// 0xfffffff00804cea4: mov w4, #0x18
mov w4, #0x18
.globl _n51_wifi_core_code_fffffff00804cea8
_n51_wifi_core_code_fffffff00804cea8:
// 0xfffffff00804cea8: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804ceac
_n51_wifi_core_code_fffffff00804ceac:
// 0xfffffff00804ceac: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804ceb0
_n51_wifi_core_code_fffffff00804ceb0:
// 0xfffffff00804ceb0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804ceb4
_n51_wifi_core_code_fffffff00804ceb4:
// 0xfffffff00804ceb4: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804ceb8
_n51_wifi_core_code_fffffff00804ceb8:
// 0xfffffff00804ceb8: add x3, x20, #0x1fc
add x3, x20, #0x1fc
.globl _n51_wifi_core_code_fffffff00804cebc
_n51_wifi_core_code_fffffff00804cebc:
// 0xfffffff00804cebc: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cec0
_n51_wifi_core_code_fffffff00804cec0:
// 0xfffffff00804cec0: add x5, x5, #0x2e1
adrp x5, L_n51_provision_string_fffffff0072552e1@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552e1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cec4
_n51_wifi_core_code_fffffff00804cec4:
// 0xfffffff00804cec4: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cec8
_n51_wifi_core_code_fffffff00804cec8:
// 0xfffffff00804cec8: mov w4, #0x18
mov w4, #0x18
.globl _n51_wifi_core_code_fffffff00804cecc
_n51_wifi_core_code_fffffff00804cecc:
// 0xfffffff00804cecc: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804ced0
_n51_wifi_core_code_fffffff00804ced0:
// 0xfffffff00804ced0: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804ced4
_n51_wifi_core_code_fffffff00804ced4:
// 0xfffffff00804ced4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804ced8
_n51_wifi_core_code_fffffff00804ced8:
// 0xfffffff00804ced8: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804cedc
_n51_wifi_core_code_fffffff00804cedc:
// 0xfffffff00804cedc: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804cee0
_n51_wifi_core_code_fffffff00804cee0:
// 0xfffffff00804cee0: tbz w8, #0xe, #0xfffffff00804c288
tbz w8, #0xe, _n51_wifi_core_code_fffffff00804c288
.globl _n51_wifi_core_code_fffffff00804cee4
_n51_wifi_core_code_fffffff00804cee4:
// 0xfffffff00804cee4: add x3, x20, #0x214
add x3, x20, #0x214
.globl _n51_wifi_core_code_fffffff00804cee8
_n51_wifi_core_code_fffffff00804cee8:
// 0xfffffff00804cee8: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ceec
_n51_wifi_core_code_fffffff00804ceec:
// 0xfffffff00804ceec: add x5, x5, #0x262
adrp x5, L_n51_provision_string_fffffff007255262@PAGE
add x5, x5, L_n51_provision_string_fffffff007255262@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cef0
_n51_wifi_core_code_fffffff00804cef0:
// 0xfffffff00804cef0: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cef4
_n51_wifi_core_code_fffffff00804cef4:
// 0xfffffff00804cef4: mov w4, #8
mov w4, #8
.globl _n51_wifi_core_code_fffffff00804cef8
_n51_wifi_core_code_fffffff00804cef8:
// 0xfffffff00804cef8: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cefc
_n51_wifi_core_code_fffffff00804cefc:
// 0xfffffff00804cefc: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cf00
_n51_wifi_core_code_fffffff00804cf00:
// 0xfffffff00804cf00: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cf04
_n51_wifi_core_code_fffffff00804cf04:
// 0xfffffff00804cf04: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804cf08
_n51_wifi_core_code_fffffff00804cf08:
// 0xfffffff00804cf08: add x3, x20, #0x21c
add x3, x20, #0x21c
.globl _n51_wifi_core_code_fffffff00804cf0c
_n51_wifi_core_code_fffffff00804cf0c:
// 0xfffffff00804cf0c: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cf10
_n51_wifi_core_code_fffffff00804cf10:
// 0xfffffff00804cf10: add x5, x5, #0x272
adrp x5, L_n51_provision_string_fffffff007255272@PAGE
add x5, x5, L_n51_provision_string_fffffff007255272@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cf14
_n51_wifi_core_code_fffffff00804cf14:
// 0xfffffff00804cf14: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cf18
_n51_wifi_core_code_fffffff00804cf18:
// 0xfffffff00804cf18: mov w4, #8
mov w4, #8
.globl _n51_wifi_core_code_fffffff00804cf1c
_n51_wifi_core_code_fffffff00804cf1c:
// 0xfffffff00804cf1c: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cf20
_n51_wifi_core_code_fffffff00804cf20:
// 0xfffffff00804cf20: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cf24
_n51_wifi_core_code_fffffff00804cf24:
// 0xfffffff00804cf24: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cf28
_n51_wifi_core_code_fffffff00804cf28:
// 0xfffffff00804cf28: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804cf2c
_n51_wifi_core_code_fffffff00804cf2c:
// 0xfffffff00804cf2c: add x3, x20, #0x224
add x3, x20, #0x224
.globl _n51_wifi_core_code_fffffff00804cf30
_n51_wifi_core_code_fffffff00804cf30:
// 0xfffffff00804cf30: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cf34
_n51_wifi_core_code_fffffff00804cf34:
// 0xfffffff00804cf34: add x5, x5, #0x282
adrp x5, L_n51_provision_string_fffffff007255282@PAGE
add x5, x5, L_n51_provision_string_fffffff007255282@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cf38
_n51_wifi_core_code_fffffff00804cf38:
// 0xfffffff00804cf38: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cf3c
_n51_wifi_core_code_fffffff00804cf3c:
// 0xfffffff00804cf3c: mov w4, #8
mov w4, #8
.globl _n51_wifi_core_code_fffffff00804cf40
_n51_wifi_core_code_fffffff00804cf40:
// 0xfffffff00804cf40: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cf44
_n51_wifi_core_code_fffffff00804cf44:
// 0xfffffff00804cf44: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cf48
_n51_wifi_core_code_fffffff00804cf48:
// 0xfffffff00804cf48: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cf4c
_n51_wifi_core_code_fffffff00804cf4c:
// 0xfffffff00804cf4c: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804cf50
_n51_wifi_core_code_fffffff00804cf50:
// 0xfffffff00804cf50: add x3, x20, #0x22c
add x3, x20, #0x22c
.globl _n51_wifi_core_code_fffffff00804cf54
_n51_wifi_core_code_fffffff00804cf54:
// 0xfffffff00804cf54: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cf58
_n51_wifi_core_code_fffffff00804cf58:
// 0xfffffff00804cf58: add x5, x5, #0x292
adrp x5, L_n51_provision_string_fffffff007255292@PAGE
add x5, x5, L_n51_provision_string_fffffff007255292@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cf5c
_n51_wifi_core_code_fffffff00804cf5c:
// 0xfffffff00804cf5c: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cf60
_n51_wifi_core_code_fffffff00804cf60:
// 0xfffffff00804cf60: mov w4, #8
mov w4, #8
.globl _n51_wifi_core_code_fffffff00804cf64
_n51_wifi_core_code_fffffff00804cf64:
// 0xfffffff00804cf64: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cf68
_n51_wifi_core_code_fffffff00804cf68:
// 0xfffffff00804cf68: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cf6c
_n51_wifi_core_code_fffffff00804cf6c:
// 0xfffffff00804cf6c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cf70
_n51_wifi_core_code_fffffff00804cf70:
// 0xfffffff00804cf70: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804cf74
_n51_wifi_core_code_fffffff00804cf74:
// 0xfffffff00804cf74: add x3, x20, #0x234
add x3, x20, #0x234
.globl _n51_wifi_core_code_fffffff00804cf78
_n51_wifi_core_code_fffffff00804cf78:
// 0xfffffff00804cf78: adrp x5, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804cf7c
_n51_wifi_core_code_fffffff00804cf7c:
// 0xfffffff00804cf7c: add x5, x5, #0x2a2
adrp x5, L_n51_provision_string_fffffff0072552a2@PAGE
add x5, x5, L_n51_provision_string_fffffff0072552a2@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804cf80
_n51_wifi_core_code_fffffff00804cf80:
// 0xfffffff00804cf80: mov w2, #0x80
mov w2, #0x80
.globl _n51_wifi_core_code_fffffff00804cf84
_n51_wifi_core_code_fffffff00804cf84:
// 0xfffffff00804cf84: mov w4, #8
mov w4, #8
.globl _n51_wifi_core_code_fffffff00804cf88
_n51_wifi_core_code_fffffff00804cf88:
// 0xfffffff00804cf88: add x1, sp, #0xc8
add x1, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804cf8c
_n51_wifi_core_code_fffffff00804cf8c:
// 0xfffffff00804cf8c: add x6, sp, #0xa0
add x6, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804cf90
_n51_wifi_core_code_fffffff00804cf90:
// 0xfffffff00804cf90: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804cf94
_n51_wifi_core_code_fffffff00804cf94:
// 0xfffffff00804cf94: bl #0xfffffff00804d4d4
bl _n51_wifi_core_code_fffffff00804d4d4
.globl _n51_wifi_core_code_fffffff00804cf98
_n51_wifi_core_code_fffffff00804cf98:
// 0xfffffff00804cf98: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804cf9c
_n51_wifi_core_code_fffffff00804cf9c:
// 0xfffffff00804cf9c: tbnz w8, #0xf, #0xfffffff00804c28c
tbnz w8, #0xf, _n51_wifi_core_code_fffffff00804c28c
.globl _n51_wifi_core_code_fffffff00804cfa0
_n51_wifi_core_code_fffffff00804cfa0:
// 0xfffffff00804cfa0: b #0xfffffff00804c31c
b _n51_wifi_core_code_fffffff00804c31c
.globl _n51_wifi_core_code_fffffff00804cfa4
_n51_wifi_core_code_fffffff00804cfa4:
// 0xfffffff00804cfa4: ldrsb x8, [x20, #0x101]
ldrsb x8, [x20, #0x101]
.globl _n51_wifi_core_code_fffffff00804cfa8
_n51_wifi_core_code_fffffff00804cfa8:
// 0xfffffff00804cfa8: ldrsb x9, [x20, #0x102]
ldrsb x9, [x20, #0x102]
.globl _n51_wifi_core_code_fffffff00804cfac
_n51_wifi_core_code_fffffff00804cfac:
// 0xfffffff00804cfac: ldrsb x10, [x20, #0x103]
ldrsb x10, [x20, #0x103]
.globl _n51_wifi_core_code_fffffff00804cfb0
_n51_wifi_core_code_fffffff00804cfb0:
// 0xfffffff00804cfb0: ldrsb x11, [x20, #0x104]
ldrsb x11, [x20, #0x104]
.globl _n51_wifi_core_code_fffffff00804cfb4
_n51_wifi_core_code_fffffff00804cfb4:
// 0xfffffff00804cfb4: ldrsb x12, [x20, #0x105]
ldrsb x12, [x20, #0x105]
.globl _n51_wifi_core_code_fffffff00804cfb8
_n51_wifi_core_code_fffffff00804cfb8:
// 0xfffffff00804cfb8: ldrsb x13, [x20, #0x106]
ldrsb x13, [x20, #0x106]
.globl _n51_wifi_core_code_fffffff00804cfbc
_n51_wifi_core_code_fffffff00804cfbc:
// 0xfffffff00804cfbc: ldrsb x14, [x20, #0x107]
ldrsb x14, [x20, #0x107]
.globl _n51_wifi_core_code_fffffff00804cfc0
_n51_wifi_core_code_fffffff00804cfc0:
// 0xfffffff00804cfc0: ldrsb x15, [x20, #0x108]
ldrsb x15, [x20, #0x108]
.globl _n51_wifi_core_code_fffffff00804cfc4
_n51_wifi_core_code_fffffff00804cfc4:
// 0xfffffff00804cfc4: ldrsb x16, [x20, #0x109]
ldrsb x16, [x20, #0x109]
.globl _n51_wifi_core_code_fffffff00804cfc8
_n51_wifi_core_code_fffffff00804cfc8:
// 0xfffffff00804cfc8: ldrsb x17, [x20, #0x11c]
ldrsb x17, [x20, #0x11c]
.globl _n51_wifi_core_code_fffffff00804cfcc
_n51_wifi_core_code_fffffff00804cfcc:
// 0xfffffff00804cfcc: ldrsb x0, [x20, #0x11d]
ldrsb x0, [x20, #0x11d]
.globl _n51_wifi_core_code_fffffff00804cfd0
_n51_wifi_core_code_fffffff00804cfd0:
// 0xfffffff00804cfd0: ldrsb x1, [x20, #0x11e]
ldrsb x1, [x20, #0x11e]
.globl _n51_wifi_core_code_fffffff00804cfd4
_n51_wifi_core_code_fffffff00804cfd4:
// 0xfffffff00804cfd4: ldrsb x2, [x20, #0x11f]
ldrsb x2, [x20, #0x11f]
.globl _n51_wifi_core_code_fffffff00804cfd8
_n51_wifi_core_code_fffffff00804cfd8:
// 0xfffffff00804cfd8: ldrsb x3, [x20, #0x120]
ldrsb x3, [x20, #0x120]
.globl _n51_wifi_core_code_fffffff00804cfdc
_n51_wifi_core_code_fffffff00804cfdc:
// 0xfffffff00804cfdc: ldrsb x4, [x20, #0x121]
ldrsb x4, [x20, #0x121]
.globl _n51_wifi_core_code_fffffff00804cfe0
_n51_wifi_core_code_fffffff00804cfe0:
// 0xfffffff00804cfe0: ldrsb x5, [x20, #0x122]
ldrsb x5, [x20, #0x122]
.globl _n51_wifi_core_code_fffffff00804cfe4
_n51_wifi_core_code_fffffff00804cfe4:
// 0xfffffff00804cfe4: ldrsb x6, [x20, #0x123]
ldrsb x6, [x20, #0x123]
.globl _n51_wifi_core_code_fffffff00804cfe8
_n51_wifi_core_code_fffffff00804cfe8:
// 0xfffffff00804cfe8: ldrsb x7, [x20, #0x124]
ldrsb x7, [x20, #0x124]
.globl _n51_wifi_core_code_fffffff00804cfec
_n51_wifi_core_code_fffffff00804cfec:
// 0xfffffff00804cfec: stp x6, x7, [sp, #0x80]
stp x6, x7, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804cff0
_n51_wifi_core_code_fffffff00804cff0:
// 0xfffffff00804cff0: stp x4, x5, [sp, #0x70]
stp x4, x5, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804cff4
_n51_wifi_core_code_fffffff00804cff4:
// 0xfffffff00804cff4: stp x2, x3, [sp, #0x60]
stp x2, x3, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804cff8
_n51_wifi_core_code_fffffff00804cff8:
// 0xfffffff00804cff8: stp x0, x1, [sp, #0x50]
stp x0, x1, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804cffc
_n51_wifi_core_code_fffffff00804cffc:
// 0xfffffff00804cffc: stp x16, x17, [sp, #0x40]
stp x16, x17, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804d000
_n51_wifi_core_code_fffffff00804d000:
// 0xfffffff00804d000: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d004
_n51_wifi_core_code_fffffff00804d004:
// 0xfffffff00804d004: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d008
_n51_wifi_core_code_fffffff00804d008:
// 0xfffffff00804d008: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d00c
_n51_wifi_core_code_fffffff00804d00c:
// 0xfffffff00804d00c: add x2, x2, #0x1f1
adrp x2, L_n51_provision_string_fffffff0072551f1@PAGE
add x2, x2, L_n51_provision_string_fffffff0072551f1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d010
_n51_wifi_core_code_fffffff00804d010:
// 0xfffffff00804d010: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d014
_n51_wifi_core_code_fffffff00804d014:
// 0xfffffff00804d014: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d018
_n51_wifi_core_code_fffffff00804d018:
// 0xfffffff00804d018: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804d01c
_n51_wifi_core_code_fffffff00804d01c:
// 0xfffffff00804d01c: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d020
_n51_wifi_core_code_fffffff00804d020:
// 0xfffffff00804d020: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d024
_n51_wifi_core_code_fffffff00804d024:
// 0xfffffff00804d024: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804d028
_n51_wifi_core_code_fffffff00804d028:
// 0xfffffff00804d028: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804d02c
_n51_wifi_core_code_fffffff00804d02c:
// 0xfffffff00804d02c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d030
_n51_wifi_core_code_fffffff00804d030:
// 0xfffffff00804d030: add x1, x1, #0x157
adrp x1, L_n51_provision_string_fffffff007255157@PAGE
add x1, x1, L_n51_provision_string_fffffff007255157@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d034
_n51_wifi_core_code_fffffff00804d034:
// 0xfffffff00804d034: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d038
_n51_wifi_core_code_fffffff00804d038:
// 0xfffffff00804d038: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804d03c
_n51_wifi_core_code_fffffff00804d03c:
// 0xfffffff00804d03c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804d040
_n51_wifi_core_code_fffffff00804d040:
// 0xfffffff00804d040: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804d044
_n51_wifi_core_code_fffffff00804d044:
// 0xfffffff00804d044: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d048
_n51_wifi_core_code_fffffff00804d048:
// 0xfffffff00804d048: ldrsb x8, [x20, #0x10a]
ldrsb x8, [x20, #0x10a]
.globl _n51_wifi_core_code_fffffff00804d04c
_n51_wifi_core_code_fffffff00804d04c:
// 0xfffffff00804d04c: ldrsb x9, [x20, #0x10b]
ldrsb x9, [x20, #0x10b]
.globl _n51_wifi_core_code_fffffff00804d050
_n51_wifi_core_code_fffffff00804d050:
// 0xfffffff00804d050: ldrsb x10, [x20, #0x10c]
ldrsb x10, [x20, #0x10c]
.globl _n51_wifi_core_code_fffffff00804d054
_n51_wifi_core_code_fffffff00804d054:
// 0xfffffff00804d054: ldrsb x11, [x20, #0x10d]
ldrsb x11, [x20, #0x10d]
.globl _n51_wifi_core_code_fffffff00804d058
_n51_wifi_core_code_fffffff00804d058:
// 0xfffffff00804d058: ldrsb x12, [x20, #0x10e]
ldrsb x12, [x20, #0x10e]
.globl _n51_wifi_core_code_fffffff00804d05c
_n51_wifi_core_code_fffffff00804d05c:
// 0xfffffff00804d05c: ldrsb x13, [x20, #0x10f]
ldrsb x13, [x20, #0x10f]
.globl _n51_wifi_core_code_fffffff00804d060
_n51_wifi_core_code_fffffff00804d060:
// 0xfffffff00804d060: ldrsb x14, [x20, #0x110]
ldrsb x14, [x20, #0x110]
.globl _n51_wifi_core_code_fffffff00804d064
_n51_wifi_core_code_fffffff00804d064:
// 0xfffffff00804d064: ldrsb x15, [x20, #0x111]
ldrsb x15, [x20, #0x111]
.globl _n51_wifi_core_code_fffffff00804d068
_n51_wifi_core_code_fffffff00804d068:
// 0xfffffff00804d068: ldrsb x16, [x20, #0x112]
ldrsb x16, [x20, #0x112]
.globl _n51_wifi_core_code_fffffff00804d06c
_n51_wifi_core_code_fffffff00804d06c:
// 0xfffffff00804d06c: ldrsb x17, [x20, #0x125]
ldrsb x17, [x20, #0x125]
.globl _n51_wifi_core_code_fffffff00804d070
_n51_wifi_core_code_fffffff00804d070:
// 0xfffffff00804d070: ldrsb x0, [x20, #0x126]
ldrsb x0, [x20, #0x126]
.globl _n51_wifi_core_code_fffffff00804d074
_n51_wifi_core_code_fffffff00804d074:
// 0xfffffff00804d074: ldrsb x1, [x20, #0x127]
ldrsb x1, [x20, #0x127]
.globl _n51_wifi_core_code_fffffff00804d078
_n51_wifi_core_code_fffffff00804d078:
// 0xfffffff00804d078: ldrsb x2, [x20, #0x128]
ldrsb x2, [x20, #0x128]
.globl _n51_wifi_core_code_fffffff00804d07c
_n51_wifi_core_code_fffffff00804d07c:
// 0xfffffff00804d07c: ldrsb x3, [x20, #0x129]
ldrsb x3, [x20, #0x129]
.globl _n51_wifi_core_code_fffffff00804d080
_n51_wifi_core_code_fffffff00804d080:
// 0xfffffff00804d080: ldrsb x4, [x20, #0x12a]
ldrsb x4, [x20, #0x12a]
.globl _n51_wifi_core_code_fffffff00804d084
_n51_wifi_core_code_fffffff00804d084:
// 0xfffffff00804d084: ldrsb x5, [x20, #0x12b]
ldrsb x5, [x20, #0x12b]
.globl _n51_wifi_core_code_fffffff00804d088
_n51_wifi_core_code_fffffff00804d088:
// 0xfffffff00804d088: ldrsb x6, [x20, #0x12c]
ldrsb x6, [x20, #0x12c]
.globl _n51_wifi_core_code_fffffff00804d08c
_n51_wifi_core_code_fffffff00804d08c:
// 0xfffffff00804d08c: ldrsb x7, [x20, #0x12d]
ldrsb x7, [x20, #0x12d]
.globl _n51_wifi_core_code_fffffff00804d090
_n51_wifi_core_code_fffffff00804d090:
// 0xfffffff00804d090: stp x6, x7, [sp, #0x80]
stp x6, x7, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804d094
_n51_wifi_core_code_fffffff00804d094:
// 0xfffffff00804d094: stp x4, x5, [sp, #0x70]
stp x4, x5, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804d098
_n51_wifi_core_code_fffffff00804d098:
// 0xfffffff00804d098: stp x2, x3, [sp, #0x60]
stp x2, x3, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804d09c
_n51_wifi_core_code_fffffff00804d09c:
// 0xfffffff00804d09c: stp x0, x1, [sp, #0x50]
stp x0, x1, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804d0a0
_n51_wifi_core_code_fffffff00804d0a0:
// 0xfffffff00804d0a0: stp x16, x17, [sp, #0x40]
stp x16, x17, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804d0a4
_n51_wifi_core_code_fffffff00804d0a4:
// 0xfffffff00804d0a4: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d0a8
_n51_wifi_core_code_fffffff00804d0a8:
// 0xfffffff00804d0a8: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d0ac
_n51_wifi_core_code_fffffff00804d0ac:
// 0xfffffff00804d0ac: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d0b0
_n51_wifi_core_code_fffffff00804d0b0:
// 0xfffffff00804d0b0: add x2, x2, #0x1f1
adrp x2, L_n51_provision_string_fffffff0072551f1@PAGE
add x2, x2, L_n51_provision_string_fffffff0072551f1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d0b4
_n51_wifi_core_code_fffffff00804d0b4:
// 0xfffffff00804d0b4: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d0b8
_n51_wifi_core_code_fffffff00804d0b8:
// 0xfffffff00804d0b8: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d0bc
_n51_wifi_core_code_fffffff00804d0bc:
// 0xfffffff00804d0bc: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804d0c0
_n51_wifi_core_code_fffffff00804d0c0:
// 0xfffffff00804d0c0: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d0c4
_n51_wifi_core_code_fffffff00804d0c4:
// 0xfffffff00804d0c4: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d0c8
_n51_wifi_core_code_fffffff00804d0c8:
// 0xfffffff00804d0c8: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804d0cc
_n51_wifi_core_code_fffffff00804d0cc:
// 0xfffffff00804d0cc: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804d0d0
_n51_wifi_core_code_fffffff00804d0d0:
// 0xfffffff00804d0d0: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d0d4
_n51_wifi_core_code_fffffff00804d0d4:
// 0xfffffff00804d0d4: add x1, x1, #0x16a
adrp x1, L_n51_provision_string_fffffff00725516a@PAGE
add x1, x1, L_n51_provision_string_fffffff00725516a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d0d8
_n51_wifi_core_code_fffffff00804d0d8:
// 0xfffffff00804d0d8: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d0dc
_n51_wifi_core_code_fffffff00804d0dc:
// 0xfffffff00804d0dc: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804d0e0
_n51_wifi_core_code_fffffff00804d0e0:
// 0xfffffff00804d0e0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804d0e4
_n51_wifi_core_code_fffffff00804d0e4:
// 0xfffffff00804d0e4: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804d0e8
_n51_wifi_core_code_fffffff00804d0e8:
// 0xfffffff00804d0e8: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d0ec
_n51_wifi_core_code_fffffff00804d0ec:
// 0xfffffff00804d0ec: ldrsb x8, [x20, #0x113]
ldrsb x8, [x20, #0x113]
.globl _n51_wifi_core_code_fffffff00804d0f0
_n51_wifi_core_code_fffffff00804d0f0:
// 0xfffffff00804d0f0: ldrsb x9, [x20, #0x114]
ldrsb x9, [x20, #0x114]
.globl _n51_wifi_core_code_fffffff00804d0f4
_n51_wifi_core_code_fffffff00804d0f4:
// 0xfffffff00804d0f4: ldrsb x10, [x20, #0x115]
ldrsb x10, [x20, #0x115]
.globl _n51_wifi_core_code_fffffff00804d0f8
_n51_wifi_core_code_fffffff00804d0f8:
// 0xfffffff00804d0f8: ldrsb x11, [x20, #0x116]
ldrsb x11, [x20, #0x116]
.globl _n51_wifi_core_code_fffffff00804d0fc
_n51_wifi_core_code_fffffff00804d0fc:
// 0xfffffff00804d0fc: ldrsb x12, [x20, #0x117]
ldrsb x12, [x20, #0x117]
.globl _n51_wifi_core_code_fffffff00804d100
_n51_wifi_core_code_fffffff00804d100:
// 0xfffffff00804d100: ldrsb x13, [x20, #0x118]
ldrsb x13, [x20, #0x118]
.globl _n51_wifi_core_code_fffffff00804d104
_n51_wifi_core_code_fffffff00804d104:
// 0xfffffff00804d104: ldrsb x14, [x20, #0x119]
ldrsb x14, [x20, #0x119]
.globl _n51_wifi_core_code_fffffff00804d108
_n51_wifi_core_code_fffffff00804d108:
// 0xfffffff00804d108: ldrsb x15, [x20, #0x11a]
ldrsb x15, [x20, #0x11a]
.globl _n51_wifi_core_code_fffffff00804d10c
_n51_wifi_core_code_fffffff00804d10c:
// 0xfffffff00804d10c: ldrsb x16, [x20, #0x11b]
ldrsb x16, [x20, #0x11b]
.globl _n51_wifi_core_code_fffffff00804d110
_n51_wifi_core_code_fffffff00804d110:
// 0xfffffff00804d110: ldrsb x17, [x20, #0x12e]
ldrsb x17, [x20, #0x12e]
.globl _n51_wifi_core_code_fffffff00804d114
_n51_wifi_core_code_fffffff00804d114:
// 0xfffffff00804d114: ldrsb x0, [x20, #0x12f]
ldrsb x0, [x20, #0x12f]
.globl _n51_wifi_core_code_fffffff00804d118
_n51_wifi_core_code_fffffff00804d118:
// 0xfffffff00804d118: ldrsb x1, [x20, #0x130]
ldrsb x1, [x20, #0x130]
.globl _n51_wifi_core_code_fffffff00804d11c
_n51_wifi_core_code_fffffff00804d11c:
// 0xfffffff00804d11c: ldrsb x2, [x20, #0x131]
ldrsb x2, [x20, #0x131]
.globl _n51_wifi_core_code_fffffff00804d120
_n51_wifi_core_code_fffffff00804d120:
// 0xfffffff00804d120: ldrsb x3, [x20, #0x132]
ldrsb x3, [x20, #0x132]
.globl _n51_wifi_core_code_fffffff00804d124
_n51_wifi_core_code_fffffff00804d124:
// 0xfffffff00804d124: ldrsb x4, [x20, #0x133]
ldrsb x4, [x20, #0x133]
.globl _n51_wifi_core_code_fffffff00804d128
_n51_wifi_core_code_fffffff00804d128:
// 0xfffffff00804d128: ldrsb x5, [x20, #0x134]
ldrsb x5, [x20, #0x134]
.globl _n51_wifi_core_code_fffffff00804d12c
_n51_wifi_core_code_fffffff00804d12c:
// 0xfffffff00804d12c: ldrsb x6, [x20, #0x135]
ldrsb x6, [x20, #0x135]
.globl _n51_wifi_core_code_fffffff00804d130
_n51_wifi_core_code_fffffff00804d130:
// 0xfffffff00804d130: ldrsb x7, [x20, #0x136]
ldrsb x7, [x20, #0x136]
.globl _n51_wifi_core_code_fffffff00804d134
_n51_wifi_core_code_fffffff00804d134:
// 0xfffffff00804d134: stp x6, x7, [sp, #0x80]
stp x6, x7, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00804d138
_n51_wifi_core_code_fffffff00804d138:
// 0xfffffff00804d138: stp x4, x5, [sp, #0x70]
stp x4, x5, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00804d13c
_n51_wifi_core_code_fffffff00804d13c:
// 0xfffffff00804d13c: stp x2, x3, [sp, #0x60]
stp x2, x3, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804d140
_n51_wifi_core_code_fffffff00804d140:
// 0xfffffff00804d140: stp x0, x1, [sp, #0x50]
stp x0, x1, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804d144
_n51_wifi_core_code_fffffff00804d144:
// 0xfffffff00804d144: stp x16, x17, [sp, #0x40]
stp x16, x17, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804d148
_n51_wifi_core_code_fffffff00804d148:
// 0xfffffff00804d148: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d14c
_n51_wifi_core_code_fffffff00804d14c:
// 0xfffffff00804d14c: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d150
_n51_wifi_core_code_fffffff00804d150:
// 0xfffffff00804d150: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d154
_n51_wifi_core_code_fffffff00804d154:
// 0xfffffff00804d154: add x2, x2, #0x1f1
adrp x2, L_n51_provision_string_fffffff0072551f1@PAGE
add x2, x2, L_n51_provision_string_fffffff0072551f1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d158
_n51_wifi_core_code_fffffff00804d158:
// 0xfffffff00804d158: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d15c
_n51_wifi_core_code_fffffff00804d15c:
// 0xfffffff00804d15c: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d160
_n51_wifi_core_code_fffffff00804d160:
// 0xfffffff00804d160: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804d164
_n51_wifi_core_code_fffffff00804d164:
// 0xfffffff00804d164: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d168
_n51_wifi_core_code_fffffff00804d168:
// 0xfffffff00804d168: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d16c
_n51_wifi_core_code_fffffff00804d16c:
// 0xfffffff00804d16c: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804d170
_n51_wifi_core_code_fffffff00804d170:
// 0xfffffff00804d170: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804d174
_n51_wifi_core_code_fffffff00804d174:
// 0xfffffff00804d174: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d178
_n51_wifi_core_code_fffffff00804d178:
// 0xfffffff00804d178: add x1, x1, #0x17e
adrp x1, L_n51_provision_string_fffffff00725517e@PAGE
add x1, x1, L_n51_provision_string_fffffff00725517e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d17c
_n51_wifi_core_code_fffffff00804d17c:
// 0xfffffff00804d17c: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d180
_n51_wifi_core_code_fffffff00804d180:
// 0xfffffff00804d180: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804d184
_n51_wifi_core_code_fffffff00804d184:
// 0xfffffff00804d184: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804d188
_n51_wifi_core_code_fffffff00804d188:
// 0xfffffff00804d188: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804d18c
_n51_wifi_core_code_fffffff00804d18c:
// 0xfffffff00804d18c: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d190
_n51_wifi_core_code_fffffff00804d190:
// 0xfffffff00804d190: ldr w8, [x20, #0x30]
ldr w8, [x20, #0x30]
.globl _n51_wifi_core_code_fffffff00804d194
_n51_wifi_core_code_fffffff00804d194:
// 0xfffffff00804d194: tbz w8, #9, #0xfffffff00804c270
tbz w8, #9, _n51_wifi_core_code_fffffff00804c270
.globl _n51_wifi_core_code_fffffff00804d198
_n51_wifi_core_code_fffffff00804d198:
// 0xfffffff00804d198: ldrsb x8, [x20, #0x137]
ldrsb x8, [x20, #0x137]
.globl _n51_wifi_core_code_fffffff00804d19c
_n51_wifi_core_code_fffffff00804d19c:
// 0xfffffff00804d19c: ldrsb x9, [x20, #0x138]
ldrsb x9, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff00804d1a0
_n51_wifi_core_code_fffffff00804d1a0:
// 0xfffffff00804d1a0: ldrsb x10, [x20, #0x139]
ldrsb x10, [x20, #0x139]
.globl _n51_wifi_core_code_fffffff00804d1a4
_n51_wifi_core_code_fffffff00804d1a4:
// 0xfffffff00804d1a4: ldrsb x11, [x20, #0x13a]
ldrsb x11, [x20, #0x13a]
.globl _n51_wifi_core_code_fffffff00804d1a8
_n51_wifi_core_code_fffffff00804d1a8:
// 0xfffffff00804d1a8: ldrsb x12, [x20, #0x147]
ldrsb x12, [x20, #0x147]
.globl _n51_wifi_core_code_fffffff00804d1ac
_n51_wifi_core_code_fffffff00804d1ac:
// 0xfffffff00804d1ac: ldrsb x13, [x20, #0x148]
ldrsb x13, [x20, #0x148]
.globl _n51_wifi_core_code_fffffff00804d1b0
_n51_wifi_core_code_fffffff00804d1b0:
// 0xfffffff00804d1b0: ldrsb x14, [x20, #0x149]
ldrsb x14, [x20, #0x149]
.globl _n51_wifi_core_code_fffffff00804d1b4
_n51_wifi_core_code_fffffff00804d1b4:
// 0xfffffff00804d1b4: ldrsb x15, [x20, #0x14a]
ldrsb x15, [x20, #0x14a]
.globl _n51_wifi_core_code_fffffff00804d1b8
_n51_wifi_core_code_fffffff00804d1b8:
// 0xfffffff00804d1b8: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d1bc
_n51_wifi_core_code_fffffff00804d1bc:
// 0xfffffff00804d1bc: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d1c0
_n51_wifi_core_code_fffffff00804d1c0:
// 0xfffffff00804d1c0: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d1c4
_n51_wifi_core_code_fffffff00804d1c4:
// 0xfffffff00804d1c4: add x2, x2, #0x227
adrp x2, L_n51_provision_string_fffffff007255227@PAGE
add x2, x2, L_n51_provision_string_fffffff007255227@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d1c8
_n51_wifi_core_code_fffffff00804d1c8:
// 0xfffffff00804d1c8: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d1cc
_n51_wifi_core_code_fffffff00804d1cc:
// 0xfffffff00804d1cc: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d1d0
_n51_wifi_core_code_fffffff00804d1d0:
// 0xfffffff00804d1d0: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804d1d4
_n51_wifi_core_code_fffffff00804d1d4:
// 0xfffffff00804d1d4: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d1d8
_n51_wifi_core_code_fffffff00804d1d8:
// 0xfffffff00804d1d8: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d1dc
_n51_wifi_core_code_fffffff00804d1dc:
// 0xfffffff00804d1dc: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804d1e0
_n51_wifi_core_code_fffffff00804d1e0:
// 0xfffffff00804d1e0: b.ls #0xfffffff00804d2f0
b.ls _n51_wifi_core_code_fffffff00804d2f0
.globl _n51_wifi_core_code_fffffff00804d1e4
_n51_wifi_core_code_fffffff00804d1e4:
// 0xfffffff00804d1e4: mov w0, #0x2be
mov w0, #0x2be
.globl _n51_wifi_core_code_fffffff00804d1e8
_n51_wifi_core_code_fffffff00804d1e8:
// 0xfffffff00804d1e8: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804d1ec
_n51_wifi_core_code_fffffff00804d1ec:
// 0xfffffff00804d1ec: ldur x8, [x29, #-0x58]
ldur x8, [x29, #-0x58]
.globl _n51_wifi_core_code_fffffff00804d1f0
_n51_wifi_core_code_fffffff00804d1f0:
// 0xfffffff00804d1f0: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff00804d1f4
_n51_wifi_core_code_fffffff00804d1f4:
// 0xfffffff00804d1f4: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804d1f8
_n51_wifi_core_code_fffffff00804d1f8:
// 0xfffffff00804d1f8: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff00804d1fc
_n51_wifi_core_code_fffffff00804d1fc:
// 0xfffffff00804d1fc: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff00804d200
_n51_wifi_core_code_fffffff00804d200:
// 0xfffffff00804d200: b.ne #0xfffffff00804d4d0
b.ne _n51_wifi_core_code_fffffff00804d4d0
.globl _n51_wifi_core_code_fffffff00804d204
_n51_wifi_core_code_fffffff00804d204:
// 0xfffffff00804d204: ldp x29, x30, [sp, #0x1a0]
ldp x29, x30, [sp, #0x1a0]
.globl _n51_wifi_core_code_fffffff00804d208
_n51_wifi_core_code_fffffff00804d208:
// 0xfffffff00804d208: ldp x20, x19, [sp, #0x190]
ldp x20, x19, [sp, #0x190]
.globl _n51_wifi_core_code_fffffff00804d20c
_n51_wifi_core_code_fffffff00804d20c:
// 0xfffffff00804d20c: ldp x22, x21, [sp, #0x180]
ldp x22, x21, [sp, #0x180]
.globl _n51_wifi_core_code_fffffff00804d210
_n51_wifi_core_code_fffffff00804d210:
// 0xfffffff00804d210: ldp x24, x23, [sp, #0x170]
ldp x24, x23, [sp, #0x170]
.globl _n51_wifi_core_code_fffffff00804d214
_n51_wifi_core_code_fffffff00804d214:
// 0xfffffff00804d214: ldp x26, x25, [sp, #0x160]
ldp x26, x25, [sp, #0x160]
.globl _n51_wifi_core_code_fffffff00804d218
_n51_wifi_core_code_fffffff00804d218:
// 0xfffffff00804d218: ldp x28, x27, [sp, #0x150]
ldp x28, x27, [sp, #0x150]
.globl _n51_wifi_core_code_fffffff00804d21c
_n51_wifi_core_code_fffffff00804d21c:
// 0xfffffff00804d21c: add sp, sp, #0x1b0
add sp, sp, #0x1b0
.globl _n51_wifi_core_code_fffffff00804d220
_n51_wifi_core_code_fffffff00804d220:
// 0xfffffff00804d220: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804d224
_n51_wifi_core_code_fffffff00804d224:
// 0xfffffff00804d224: ldr x8, [sp, #0xa8]
ldr x8, [sp, #0xa8]
.globl _n51_wifi_core_code_fffffff00804d228
_n51_wifi_core_code_fffffff00804d228:
// 0xfffffff00804d228: add x0, x8, x9
add x0, x8, x9
.globl _n51_wifi_core_code_fffffff00804d22c
_n51_wifi_core_code_fffffff00804d22c:
// 0xfffffff00804d22c: and x1, x22, #0xffffffff
and x1, x22, #0xffffffff
.globl _n51_wifi_core_code_fffffff00804d230
_n51_wifi_core_code_fffffff00804d230:
// 0xfffffff00804d230: ldrb w8, [x20, #0x34]
ldrb w8, [x20, #0x34]
.globl _n51_wifi_core_code_fffffff00804d234
_n51_wifi_core_code_fffffff00804d234:
// 0xfffffff00804d234: ldrb w9, [x20, #0x35]
ldrb w9, [x20, #0x35]
.globl _n51_wifi_core_code_fffffff00804d238
_n51_wifi_core_code_fffffff00804d238:
// 0xfffffff00804d238: ldrb w10, [x20, #0x36]
ldrb w10, [x20, #0x36]
.globl _n51_wifi_core_code_fffffff00804d23c
_n51_wifi_core_code_fffffff00804d23c:
// 0xfffffff00804d23c: ldrb w11, [x20, #0x37]
ldrb w11, [x20, #0x37]
.globl _n51_wifi_core_code_fffffff00804d240
_n51_wifi_core_code_fffffff00804d240:
// 0xfffffff00804d240: ldrb w12, [x20, #0x38]
ldrb w12, [x20, #0x38]
.globl _n51_wifi_core_code_fffffff00804d244
_n51_wifi_core_code_fffffff00804d244:
// 0xfffffff00804d244: ldrb w13, [x20, #0x39]
ldrb w13, [x20, #0x39]
.globl _n51_wifi_core_code_fffffff00804d248
_n51_wifi_core_code_fffffff00804d248:
// 0xfffffff00804d248: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d24c
_n51_wifi_core_code_fffffff00804d24c:
// 0xfffffff00804d24c: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d250
_n51_wifi_core_code_fffffff00804d250:
// 0xfffffff00804d250: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d254
_n51_wifi_core_code_fffffff00804d254:
// 0xfffffff00804d254: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d258
_n51_wifi_core_code_fffffff00804d258:
// 0xfffffff00804d258: add x2, x2, #0x36e
adrp x2, L_n51_provision_string_fffffff00725536e@PAGE
add x2, x2, L_n51_provision_string_fffffff00725536e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d25c
_n51_wifi_core_code_fffffff00804d25c:
// 0xfffffff00804d25c: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d260
_n51_wifi_core_code_fffffff00804d260:
// 0xfffffff00804d260: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00804d264
_n51_wifi_core_code_fffffff00804d264:
// 0xfffffff00804d264: tbnz w0, #0x1f, #0xfffffff00804d448
tbnz w0, #0x1f, _n51_wifi_core_code_fffffff00804d448
.globl _n51_wifi_core_code_fffffff00804d268
_n51_wifi_core_code_fffffff00804d268:
// 0xfffffff00804d268: cmp w8, w22
cmp w8, w22
.globl _n51_wifi_core_code_fffffff00804d26c
_n51_wifi_core_code_fffffff00804d26c:
// 0xfffffff00804d26c: b.hi #0xfffffff00804d448
b.hi _n51_wifi_core_code_fffffff00804d448
.globl _n51_wifi_core_code_fffffff00804d270
_n51_wifi_core_code_fffffff00804d270:
// 0xfffffff00804d270: ldr x9, [sp, #0xb0]
ldr x9, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00804d274
_n51_wifi_core_code_fffffff00804d274:
// 0xfffffff00804d274: add x8, x9, w8, sxtw
add x8, x9, w8, sxtw
.globl _n51_wifi_core_code_fffffff00804d278
_n51_wifi_core_code_fffffff00804d278:
// 0xfffffff00804d278: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff00804d27c
_n51_wifi_core_code_fffffff00804d27c:
// 0xfffffff00804d27c: str x8, [sp, #0xb0]
str x8, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00804d280
_n51_wifi_core_code_fffffff00804d280:
// 0xfffffff00804d280: str x8, [x19, #0x18]
str x8, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804d284
_n51_wifi_core_code_fffffff00804d284:
// 0xfffffff00804d284: ldr x22, [sp, #0xc0]
ldr x22, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff00804d288
_n51_wifi_core_code_fffffff00804d288:
// 0xfffffff00804d288: str x22, [x19, #0x28]
str x22, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff00804d28c
_n51_wifi_core_code_fffffff00804d28c:
// 0xfffffff00804d28c: ldr x9, [x19, #0x10]
ldr x9, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804d290
_n51_wifi_core_code_fffffff00804d290:
// 0xfffffff00804d290: add x1, x9, x8
add x1, x9, x8
.globl _n51_wifi_core_code_fffffff00804d294
_n51_wifi_core_code_fffffff00804d294:
// 0xfffffff00804d294: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804d298
_n51_wifi_core_code_fffffff00804d298:
// 0xfffffff00804d298: ldr x8, [x8, #0x148]
ldr x8, [x8, #336]
.globl _n51_wifi_core_code_fffffff00804d29c
_n51_wifi_core_code_fffffff00804d29c:
// 0xfffffff00804d29c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804d2a0
_n51_wifi_core_code_fffffff00804d2a0:
// 0xfffffff00804d2a0: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff00804d2a4
_n51_wifi_core_code_fffffff00804d2a4:
// 0xfffffff00804d2a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804d2a8
_n51_wifi_core_code_fffffff00804d2a8:
// 0xfffffff00804d2a8: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff00804d2ac
_n51_wifi_core_code_fffffff00804d2ac:
// 0xfffffff00804d2ac: ldr x1, [x19, #0x20]
ldr x1, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804d2b0
_n51_wifi_core_code_fffffff00804d2b0:
// 0xfffffff00804d2b0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804d2b4
_n51_wifi_core_code_fffffff00804d2b4:
// 0xfffffff00804d2b4: ldr x8, [x8, #0x148]
ldr x8, [x8, #336]
.globl _n51_wifi_core_code_fffffff00804d2b8
_n51_wifi_core_code_fffffff00804d2b8:
// 0xfffffff00804d2b8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804d2bc
_n51_wifi_core_code_fffffff00804d2bc:
// 0xfffffff00804d2bc: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff00804d2c0
_n51_wifi_core_code_fffffff00804d2c0:
// 0xfffffff00804d2c0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804d2c4
_n51_wifi_core_code_fffffff00804d2c4:
// 0xfffffff00804d2c4: cbz x23, #0xfffffff00804d490
cbz x23, _n51_wifi_core_code_fffffff00804d490
.globl _n51_wifi_core_code_fffffff00804d2c8
_n51_wifi_core_code_fffffff00804d2c8:
// 0xfffffff00804d2c8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff00804d2cc
_n51_wifi_core_code_fffffff00804d2cc:
// 0xfffffff00804d2cc: cbz x0, #0xfffffff00804d490
cbz x0, _n51_wifi_core_code_fffffff00804d490
.globl _n51_wifi_core_code_fffffff00804d2d0
_n51_wifi_core_code_fffffff00804d2d0:
// 0xfffffff00804d2d0: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00804d2d4
_n51_wifi_core_code_fffffff00804d2d4:
// 0xfffffff00804d2d4: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff00804d2d8
_n51_wifi_core_code_fffffff00804d2d8:
// 0xfffffff00804d2d8: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff00804d2dc
_n51_wifi_core_code_fffffff00804d2dc:
// 0xfffffff00804d2dc: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00804d2e0
_n51_wifi_core_code_fffffff00804d2e0:
// 0xfffffff00804d2e0: ldp x8, x9, [x19, #0x10]
ldp x8, x9, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804d2e4
_n51_wifi_core_code_fffffff00804d2e4:
// 0xfffffff00804d2e4: add x8, x9, x8
add x8, x9, x8
.globl _n51_wifi_core_code_fffffff00804d2e8
_n51_wifi_core_code_fffffff00804d2e8:
// 0xfffffff00804d2e8: str x8, [x19, #0x20]
str x8, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804d2ec
_n51_wifi_core_code_fffffff00804d2ec:
// 0xfffffff00804d2ec: b #0xfffffff00804d1ec
b _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d2f0
_n51_wifi_core_code_fffffff00804d2f0:
// 0xfffffff00804d2f0: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d2f4
_n51_wifi_core_code_fffffff00804d2f4:
// 0xfffffff00804d2f4: add x1, x1, #0x19f
adrp x1, L_n51_provision_string_fffffff00725519f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725519f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d2f8
_n51_wifi_core_code_fffffff00804d2f8:
// 0xfffffff00804d2f8: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d2fc
_n51_wifi_core_code_fffffff00804d2fc:
// 0xfffffff00804d2fc: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804d300
_n51_wifi_core_code_fffffff00804d300:
// 0xfffffff00804d300: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804d304
_n51_wifi_core_code_fffffff00804d304:
// 0xfffffff00804d304: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804d308
_n51_wifi_core_code_fffffff00804d308:
// 0xfffffff00804d308: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d30c
_n51_wifi_core_code_fffffff00804d30c:
// 0xfffffff00804d30c: ldrsb x8, [x20, #0x13b]
ldrsb x8, [x20, #0x13b]
.globl _n51_wifi_core_code_fffffff00804d310
_n51_wifi_core_code_fffffff00804d310:
// 0xfffffff00804d310: ldrsb x9, [x20, #0x13c]
ldrsb x9, [x20, #0x13c]
.globl _n51_wifi_core_code_fffffff00804d314
_n51_wifi_core_code_fffffff00804d314:
// 0xfffffff00804d314: ldrsb x10, [x20, #0x13d]
ldrsb x10, [x20, #0x13d]
.globl _n51_wifi_core_code_fffffff00804d318
_n51_wifi_core_code_fffffff00804d318:
// 0xfffffff00804d318: ldrsb x11, [x20, #0x13e]
ldrsb x11, [x20, #0x13e]
.globl _n51_wifi_core_code_fffffff00804d31c
_n51_wifi_core_code_fffffff00804d31c:
// 0xfffffff00804d31c: ldrsb x12, [x20, #0x14b]
ldrsb x12, [x20, #0x14b]
.globl _n51_wifi_core_code_fffffff00804d320
_n51_wifi_core_code_fffffff00804d320:
// 0xfffffff00804d320: ldrsb x13, [x20, #0x14c]
ldrsb x13, [x20, #0x14c]
.globl _n51_wifi_core_code_fffffff00804d324
_n51_wifi_core_code_fffffff00804d324:
// 0xfffffff00804d324: ldrsb x14, [x20, #0x14d]
ldrsb x14, [x20, #0x14d]
.globl _n51_wifi_core_code_fffffff00804d328
_n51_wifi_core_code_fffffff00804d328:
// 0xfffffff00804d328: ldrsb x15, [x20, #0x14e]
ldrsb x15, [x20, #0x14e]
.globl _n51_wifi_core_code_fffffff00804d32c
_n51_wifi_core_code_fffffff00804d32c:
// 0xfffffff00804d32c: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d330
_n51_wifi_core_code_fffffff00804d330:
// 0xfffffff00804d330: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d334
_n51_wifi_core_code_fffffff00804d334:
// 0xfffffff00804d334: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d338
_n51_wifi_core_code_fffffff00804d338:
// 0xfffffff00804d338: add x2, x2, #0x227
adrp x2, L_n51_provision_string_fffffff007255227@PAGE
add x2, x2, L_n51_provision_string_fffffff007255227@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d33c
_n51_wifi_core_code_fffffff00804d33c:
// 0xfffffff00804d33c: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d340
_n51_wifi_core_code_fffffff00804d340:
// 0xfffffff00804d340: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d344
_n51_wifi_core_code_fffffff00804d344:
// 0xfffffff00804d344: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804d348
_n51_wifi_core_code_fffffff00804d348:
// 0xfffffff00804d348: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d34c
_n51_wifi_core_code_fffffff00804d34c:
// 0xfffffff00804d34c: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d350
_n51_wifi_core_code_fffffff00804d350:
// 0xfffffff00804d350: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804d354
_n51_wifi_core_code_fffffff00804d354:
// 0xfffffff00804d354: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804d358
_n51_wifi_core_code_fffffff00804d358:
// 0xfffffff00804d358: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d35c
_n51_wifi_core_code_fffffff00804d35c:
// 0xfffffff00804d35c: add x1, x1, #0x1b3
adrp x1, L_n51_provision_string_fffffff0072551b3@PAGE
add x1, x1, L_n51_provision_string_fffffff0072551b3@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d360
_n51_wifi_core_code_fffffff00804d360:
// 0xfffffff00804d360: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d364
_n51_wifi_core_code_fffffff00804d364:
// 0xfffffff00804d364: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804d368
_n51_wifi_core_code_fffffff00804d368:
// 0xfffffff00804d368: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804d36c
_n51_wifi_core_code_fffffff00804d36c:
// 0xfffffff00804d36c: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804d370
_n51_wifi_core_code_fffffff00804d370:
// 0xfffffff00804d370: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d374
_n51_wifi_core_code_fffffff00804d374:
// 0xfffffff00804d374: ldrsb x8, [x20, #0x13f]
ldrsb x8, [x20, #0x13f]
.globl _n51_wifi_core_code_fffffff00804d378
_n51_wifi_core_code_fffffff00804d378:
// 0xfffffff00804d378: ldrsb x9, [x20, #0x140]
ldrsb x9, [x20, #0x140]
.globl _n51_wifi_core_code_fffffff00804d37c
_n51_wifi_core_code_fffffff00804d37c:
// 0xfffffff00804d37c: ldrsb x10, [x20, #0x141]
ldrsb x10, [x20, #0x141]
.globl _n51_wifi_core_code_fffffff00804d380
_n51_wifi_core_code_fffffff00804d380:
// 0xfffffff00804d380: ldrsb x11, [x20, #0x142]
ldrsb x11, [x20, #0x142]
.globl _n51_wifi_core_code_fffffff00804d384
_n51_wifi_core_code_fffffff00804d384:
// 0xfffffff00804d384: ldrsb x12, [x20, #0x14f]
ldrsb x12, [x20, #0x14f]
.globl _n51_wifi_core_code_fffffff00804d388
_n51_wifi_core_code_fffffff00804d388:
// 0xfffffff00804d388: ldrsb x13, [x20, #0x150]
ldrsb x13, [x20, #0x150]
.globl _n51_wifi_core_code_fffffff00804d38c
_n51_wifi_core_code_fffffff00804d38c:
// 0xfffffff00804d38c: ldrsb x14, [x20, #0x151]
ldrsb x14, [x20, #0x151]
.globl _n51_wifi_core_code_fffffff00804d390
_n51_wifi_core_code_fffffff00804d390:
// 0xfffffff00804d390: ldrsb x15, [x20, #0x152]
ldrsb x15, [x20, #0x152]
.globl _n51_wifi_core_code_fffffff00804d394
_n51_wifi_core_code_fffffff00804d394:
// 0xfffffff00804d394: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d398
_n51_wifi_core_code_fffffff00804d398:
// 0xfffffff00804d398: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d39c
_n51_wifi_core_code_fffffff00804d39c:
// 0xfffffff00804d39c: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d3a0
_n51_wifi_core_code_fffffff00804d3a0:
// 0xfffffff00804d3a0: add x2, x2, #0x227
adrp x2, L_n51_provision_string_fffffff007255227@PAGE
add x2, x2, L_n51_provision_string_fffffff007255227@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d3a4
_n51_wifi_core_code_fffffff00804d3a4:
// 0xfffffff00804d3a4: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d3a8
_n51_wifi_core_code_fffffff00804d3a8:
// 0xfffffff00804d3a8: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d3ac
_n51_wifi_core_code_fffffff00804d3ac:
// 0xfffffff00804d3ac: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804d3b0
_n51_wifi_core_code_fffffff00804d3b0:
// 0xfffffff00804d3b0: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d3b4
_n51_wifi_core_code_fffffff00804d3b4:
// 0xfffffff00804d3b4: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d3b8
_n51_wifi_core_code_fffffff00804d3b8:
// 0xfffffff00804d3b8: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804d3bc
_n51_wifi_core_code_fffffff00804d3bc:
// 0xfffffff00804d3bc: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804d3c0
_n51_wifi_core_code_fffffff00804d3c0:
// 0xfffffff00804d3c0: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d3c4
_n51_wifi_core_code_fffffff00804d3c4:
// 0xfffffff00804d3c4: add x1, x1, #0x1c8
adrp x1, L_n51_provision_string_fffffff0072551c8@PAGE
add x1, x1, L_n51_provision_string_fffffff0072551c8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d3c8
_n51_wifi_core_code_fffffff00804d3c8:
// 0xfffffff00804d3c8: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d3cc
_n51_wifi_core_code_fffffff00804d3cc:
// 0xfffffff00804d3cc: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804d3d0
_n51_wifi_core_code_fffffff00804d3d0:
// 0xfffffff00804d3d0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804d3d4
_n51_wifi_core_code_fffffff00804d3d4:
// 0xfffffff00804d3d4: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804d3d8
_n51_wifi_core_code_fffffff00804d3d8:
// 0xfffffff00804d3d8: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d3dc
_n51_wifi_core_code_fffffff00804d3dc:
// 0xfffffff00804d3dc: ldrsb x8, [x20, #0x143]
ldrsb x8, [x20, #0x143]
.globl _n51_wifi_core_code_fffffff00804d3e0
_n51_wifi_core_code_fffffff00804d3e0:
// 0xfffffff00804d3e0: ldrsb x9, [x20, #0x144]
ldrsb x9, [x20, #0x144]
.globl _n51_wifi_core_code_fffffff00804d3e4
_n51_wifi_core_code_fffffff00804d3e4:
// 0xfffffff00804d3e4: ldrsb x10, [x20, #0x145]
ldrsb x10, [x20, #0x145]
.globl _n51_wifi_core_code_fffffff00804d3e8
_n51_wifi_core_code_fffffff00804d3e8:
// 0xfffffff00804d3e8: ldrsb x11, [x20, #0x146]
ldrsb x11, [x20, #0x146]
.globl _n51_wifi_core_code_fffffff00804d3ec
_n51_wifi_core_code_fffffff00804d3ec:
// 0xfffffff00804d3ec: ldrsb x12, [x20, #0x153]
ldrsb x12, [x20, #0x153]
.globl _n51_wifi_core_code_fffffff00804d3f0
_n51_wifi_core_code_fffffff00804d3f0:
// 0xfffffff00804d3f0: ldrsb x13, [x20, #0x154]
ldrsb x13, [x20, #0x154]
.globl _n51_wifi_core_code_fffffff00804d3f4
_n51_wifi_core_code_fffffff00804d3f4:
// 0xfffffff00804d3f4: ldrsb x14, [x20, #0x155]
ldrsb x14, [x20, #0x155]
.globl _n51_wifi_core_code_fffffff00804d3f8
_n51_wifi_core_code_fffffff00804d3f8:
// 0xfffffff00804d3f8: ldrsb x15, [x20, #0x156]
ldrsb x15, [x20, #0x156]
.globl _n51_wifi_core_code_fffffff00804d3fc
_n51_wifi_core_code_fffffff00804d3fc:
// 0xfffffff00804d3fc: stp x14, x15, [sp, #0x30]
stp x14, x15, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d400
_n51_wifi_core_code_fffffff00804d400:
// 0xfffffff00804d400: stp x12, x13, [sp, #0x20]
stp x12, x13, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d404
_n51_wifi_core_code_fffffff00804d404:
// 0xfffffff00804d404: adrp x2, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d408
_n51_wifi_core_code_fffffff00804d408:
// 0xfffffff00804d408: add x2, x2, #0x227
adrp x2, L_n51_provision_string_fffffff007255227@PAGE
add x2, x2, L_n51_provision_string_fffffff007255227@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d40c
_n51_wifi_core_code_fffffff00804d40c:
// 0xfffffff00804d40c: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d410
_n51_wifi_core_code_fffffff00804d410:
// 0xfffffff00804d410: add x0, sp, #0xc8
add x0, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d414
_n51_wifi_core_code_fffffff00804d414:
// 0xfffffff00804d414: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff00804d418
_n51_wifi_core_code_fffffff00804d418:
// 0xfffffff00804d418: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d41c
_n51_wifi_core_code_fffffff00804d41c:
// 0xfffffff00804d41c: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d420
_n51_wifi_core_code_fffffff00804d420:
// 0xfffffff00804d420: cmp w0, #0x7f
cmp w0, #0x7f
.globl _n51_wifi_core_code_fffffff00804d424
_n51_wifi_core_code_fffffff00804d424:
// 0xfffffff00804d424: b.hi #0xfffffff00804d1e4
b.hi _n51_wifi_core_code_fffffff00804d1e4
.globl _n51_wifi_core_code_fffffff00804d428
_n51_wifi_core_code_fffffff00804d428:
// 0xfffffff00804d428: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d42c
_n51_wifi_core_code_fffffff00804d42c:
// 0xfffffff00804d42c: add x1, x1, #0x1dd
adrp x1, L_n51_provision_string_fffffff0072551dd@PAGE
add x1, x1, L_n51_provision_string_fffffff0072551dd@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d430
_n51_wifi_core_code_fffffff00804d430:
// 0xfffffff00804d430: add x2, sp, #0xc8
add x2, sp, #0xc8
.globl _n51_wifi_core_code_fffffff00804d434
_n51_wifi_core_code_fffffff00804d434:
// 0xfffffff00804d434: add x3, sp, #0xa0
add x3, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00804d438
_n51_wifi_core_code_fffffff00804d438:
// 0xfffffff00804d438: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804d43c
_n51_wifi_core_code_fffffff00804d43c:
// 0xfffffff00804d43c: bl #0xfffffff00804bf08
bl _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804d440
_n51_wifi_core_code_fffffff00804d440:
// 0xfffffff00804d440: cbnz w0, #0xfffffff00804d1ec
cbnz w0, _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d444
_n51_wifi_core_code_fffffff00804d444:
// 0xfffffff00804d444: b #0xfffffff00804c270
b _n51_wifi_core_code_fffffff00804c270
.globl _n51_wifi_core_code_fffffff00804d448
_n51_wifi_core_code_fffffff00804d448:
// 0xfffffff00804d448: ldr x9, [x20, #0x18]
ldr x9, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804d44c
_n51_wifi_core_code_fffffff00804d44c:
// 0xfffffff00804d44c: ldr x10, [x9, #0x138]
ldr x10, [x9, #0x138]
.globl _n51_wifi_core_code_fffffff00804d450
_n51_wifi_core_code_fffffff00804d450:
// 0xfffffff00804d450: ldr w10, [x10, #8]
ldr w10, [x10, #8]
.globl _n51_wifi_core_code_fffffff00804d454
_n51_wifi_core_code_fffffff00804d454:
// 0xfffffff00804d454: add w0, w24, #0x1d
add w0, w24, #0x1d
.globl _n51_wifi_core_code_fffffff00804d458
_n51_wifi_core_code_fffffff00804d458:
// 0xfffffff00804d458: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff00804d45c
_n51_wifi_core_code_fffffff00804d45c:
// 0xfffffff00804d45c: b.lt #0xfffffff00804d1ec
b.lt _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d460
_n51_wifi_core_code_fffffff00804d460:
// 0xfffffff00804d460: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d464
_n51_wifi_core_code_fffffff00804d464:
// 0xfffffff00804d464: mov w8, #0x8fc
mov w8, #0x8fc
.globl _n51_wifi_core_code_fffffff00804d468
_n51_wifi_core_code_fffffff00804d468:
// 0xfffffff00804d468: adrp x10, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d46c
_n51_wifi_core_code_fffffff00804d46c:
// 0xfffffff00804d46c: add x10, x10, #0x34b
adrp x10, L_n51_provision_string_fffffff00725534b@PAGE
add x10, x10, L_n51_provision_string_fffffff00725534b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d470
_n51_wifi_core_code_fffffff00804d470:
// 0xfffffff00804d470: stp x10, x8, [sp]
stp x10, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804d474
_n51_wifi_core_code_fffffff00804d474:
// 0xfffffff00804d474: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d478
_n51_wifi_core_code_fffffff00804d478:
// 0xfffffff00804d478: add x1, x1, #0x394
adrp x1, L_n51_provision_string_fffffff007255394@PAGE
add x1, x1, L_n51_provision_string_fffffff007255394@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d47c
_n51_wifi_core_code_fffffff00804d47c:
// 0xfffffff00804d47c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804d480
_n51_wifi_core_code_fffffff00804d480:
// 0xfffffff00804d480: mov x0, x9
mov x0, x9
.globl _n51_wifi_core_code_fffffff00804d484
_n51_wifi_core_code_fffffff00804d484:
// 0xfffffff00804d484: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804d488
_n51_wifi_core_code_fffffff00804d488:
// 0xfffffff00804d488: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804d48c
_n51_wifi_core_code_fffffff00804d48c:
// 0xfffffff00804d48c: b #0xfffffff00804d1ec
b _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d490
_n51_wifi_core_code_fffffff00804d490:
// 0xfffffff00804d490: ldr x8, [x20, #0x18]
ldr x8, [x20, #0x18]
.globl _n51_wifi_core_code_fffffff00804d494
_n51_wifi_core_code_fffffff00804d494:
// 0xfffffff00804d494: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff00804d498
_n51_wifi_core_code_fffffff00804d498:
// 0xfffffff00804d498: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804d49c
_n51_wifi_core_code_fffffff00804d49c:
// 0xfffffff00804d49c: add w0, w24, #0xb
add w0, w24, #0xb
.globl _n51_wifi_core_code_fffffff00804d4a0
_n51_wifi_core_code_fffffff00804d4a0:
// 0xfffffff00804d4a0: cmp w9, #2
cmp w9, #2
.globl _n51_wifi_core_code_fffffff00804d4a4
_n51_wifi_core_code_fffffff00804d4a4:
// 0xfffffff00804d4a4: b.lt #0xfffffff00804d1ec
b.lt _n51_wifi_core_code_fffffff00804d1ec
.globl _n51_wifi_core_code_fffffff00804d4a8
_n51_wifi_core_code_fffffff00804d4a8:
// 0xfffffff00804d4a8: mov w9, #0x90a
mov w9, #0x90a
.globl _n51_wifi_core_code_fffffff00804d4ac
_n51_wifi_core_code_fffffff00804d4ac:
// 0xfffffff00804d4ac: adrp x10, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d4b0
_n51_wifi_core_code_fffffff00804d4b0:
// 0xfffffff00804d4b0: add x10, x10, #0x34b
adrp x10, L_n51_provision_string_fffffff00725534b@PAGE
add x10, x10, L_n51_provision_string_fffffff00725534b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d4b4
_n51_wifi_core_code_fffffff00804d4b4:
// 0xfffffff00804d4b4: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d4b8
_n51_wifi_core_code_fffffff00804d4b8:
// 0xfffffff00804d4b8: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d4bc
_n51_wifi_core_code_fffffff00804d4bc:
// 0xfffffff00804d4bc: add x1, x1, #0x3d0
adrp x1, L_n51_provision_string_fffffff0072553d0@PAGE
add x1, x1, L_n51_provision_string_fffffff0072553d0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d4c0
_n51_wifi_core_code_fffffff00804d4c0:
// 0xfffffff00804d4c0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804d4c4
_n51_wifi_core_code_fffffff00804d4c4:
// 0xfffffff00804d4c4: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff00804d4c8
_n51_wifi_core_code_fffffff00804d4c8:
// 0xfffffff00804d4c8: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff00804d4cc
_n51_wifi_core_code_fffffff00804d4cc:
// 0xfffffff00804d4cc: b #0xfffffff00804d488
b _n51_wifi_core_code_fffffff00804d488
.globl _n51_wifi_core_code_fffffff00804d4d0
_n51_wifi_core_code_fffffff00804d4d0:
// 0xfffffff00804d4d0: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff00804d4d4
_n51_wifi_core_code_fffffff00804d4d4:
// 0xfffffff00804d4d4: sub sp, sp, #0x70
sub sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff00804d4d8
_n51_wifi_core_code_fffffff00804d4d8:
// 0xfffffff00804d4d8: stp x28, x27, [sp, #0x10]
stp x28, x27, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d4dc
_n51_wifi_core_code_fffffff00804d4dc:
// 0xfffffff00804d4dc: stp x26, x25, [sp, #0x20]
stp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d4e0
_n51_wifi_core_code_fffffff00804d4e0:
// 0xfffffff00804d4e0: stp x24, x23, [sp, #0x30]
stp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d4e4
_n51_wifi_core_code_fffffff00804d4e4:
// 0xfffffff00804d4e4: stp x22, x21, [sp, #0x40]
stp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804d4e8
_n51_wifi_core_code_fffffff00804d4e8:
// 0xfffffff00804d4e8: stp x20, x19, [sp, #0x50]
stp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804d4ec
_n51_wifi_core_code_fffffff00804d4ec:
// 0xfffffff00804d4ec: stp x29, x30, [sp, #0x60]
stp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804d4f0
_n51_wifi_core_code_fffffff00804d4f0:
// 0xfffffff00804d4f0: add x29, sp, #0x60
add x29, sp, #0x60
.globl _n51_wifi_core_code_fffffff00804d4f4
_n51_wifi_core_code_fffffff00804d4f4:
// 0xfffffff00804d4f4: mov x19, x6
mov x19, x6
.globl _n51_wifi_core_code_fffffff00804d4f8
_n51_wifi_core_code_fffffff00804d4f8:
// 0xfffffff00804d4f8: mov x20, x5
mov x20, x5
.globl _n51_wifi_core_code_fffffff00804d4fc
_n51_wifi_core_code_fffffff00804d4fc:
// 0xfffffff00804d4fc: mov x23, x4
mov x23, x4
.globl _n51_wifi_core_code_fffffff00804d500
_n51_wifi_core_code_fffffff00804d500:
// 0xfffffff00804d500: mov x24, x3
mov x24, x3
.globl _n51_wifi_core_code_fffffff00804d504
_n51_wifi_core_code_fffffff00804d504:
// 0xfffffff00804d504: mov x25, x2
mov x25, x2
.globl _n51_wifi_core_code_fffffff00804d508
_n51_wifi_core_code_fffffff00804d508:
// 0xfffffff00804d508: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff00804d50c
_n51_wifi_core_code_fffffff00804d50c:
// 0xfffffff00804d50c: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff00804d510
_n51_wifi_core_code_fffffff00804d510:
// 0xfffffff00804d510: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00804d514
_n51_wifi_core_code_fffffff00804d514:
// 0xfffffff00804d514: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804d518
_n51_wifi_core_code_fffffff00804d518:
// 0xfffffff00804d518: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff00804d51c
_n51_wifi_core_code_fffffff00804d51c:
// 0xfffffff00804d51c: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff00804d520
_n51_wifi_core_code_fffffff00804d520:
// 0xfffffff00804d520: cbz w23, #0xfffffff00804d578
cbz w23, _n51_wifi_core_code_fffffff00804d578
.globl _n51_wifi_core_code_fffffff00804d524
_n51_wifi_core_code_fffffff00804d524:
// 0xfffffff00804d524: mov x28, #0
mov x28, #0
.globl _n51_wifi_core_code_fffffff00804d528
_n51_wifi_core_code_fffffff00804d528:
// 0xfffffff00804d528: mov w27, #0
mov w27, #0
.globl _n51_wifi_core_code_fffffff00804d52c
_n51_wifi_core_code_fffffff00804d52c:
// 0xfffffff00804d52c: adrp x26, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d530
_n51_wifi_core_code_fffffff00804d530:
// 0xfffffff00804d530: add x26, x26, #0x403
adrp x26, L_n51_provision_string_fffffff007255403@PAGE
add x26, x26, L_n51_provision_string_fffffff007255403@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d534
_n51_wifi_core_code_fffffff00804d534:
// 0xfffffff00804d534: add x0, x21, w27, sxtw
add x0, x21, w27, sxtw
.globl _n51_wifi_core_code_fffffff00804d538
_n51_wifi_core_code_fffffff00804d538:
// 0xfffffff00804d538: sub w8, w25, w27
sub w8, w25, w27
.globl _n51_wifi_core_code_fffffff00804d53c
_n51_wifi_core_code_fffffff00804d53c:
// 0xfffffff00804d53c: sxtw x1, w8
sxtw x1, w8
.globl _n51_wifi_core_code_fffffff00804d540
_n51_wifi_core_code_fffffff00804d540:
// 0xfffffff00804d540: ldrsb x8, [x24, x28]
ldrsb x8, [x24, x28]
.globl _n51_wifi_core_code_fffffff00804d544
_n51_wifi_core_code_fffffff00804d544:
// 0xfffffff00804d544: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804d548
_n51_wifi_core_code_fffffff00804d548:
// 0xfffffff00804d548: mov x2, x26
mov x2, x26
.globl _n51_wifi_core_code_fffffff00804d54c
_n51_wifi_core_code_fffffff00804d54c:
// 0xfffffff00804d54c: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d550
_n51_wifi_core_code_fffffff00804d550:
// 0xfffffff00804d550: adds w27, w0, w27
adds w27, w0, w27
.globl _n51_wifi_core_code_fffffff00804d554
_n51_wifi_core_code_fffffff00804d554:
// 0xfffffff00804d554: b.mi #0xfffffff00804d5b0
b.mi _n51_wifi_core_code_fffffff00804d5b0
.globl _n51_wifi_core_code_fffffff00804d558
_n51_wifi_core_code_fffffff00804d558:
// 0xfffffff00804d558: cmp w27, w25
cmp w27, w25
.globl _n51_wifi_core_code_fffffff00804d55c
_n51_wifi_core_code_fffffff00804d55c:
// 0xfffffff00804d55c: b.hs #0xfffffff00804d5b0
b.hs _n51_wifi_core_code_fffffff00804d5b0
.globl _n51_wifi_core_code_fffffff00804d560
_n51_wifi_core_code_fffffff00804d560:
// 0xfffffff00804d560: add x28, x28, #1
add x28, x28, #1
.globl _n51_wifi_core_code_fffffff00804d564
_n51_wifi_core_code_fffffff00804d564:
// 0xfffffff00804d564: cmp x28, x23
cmp x28, x23
.globl _n51_wifi_core_code_fffffff00804d568
_n51_wifi_core_code_fffffff00804d568:
// 0xfffffff00804d568: b.lo #0xfffffff00804d534
b.lo _n51_wifi_core_code_fffffff00804d534
.globl _n51_wifi_core_code_fffffff00804d56c
_n51_wifi_core_code_fffffff00804d56c:
// 0xfffffff00804d56c: sub w8, w27, #1
sub w8, w27, #1
.globl _n51_wifi_core_code_fffffff00804d570
_n51_wifi_core_code_fffffff00804d570:
// 0xfffffff00804d570: sxtw x8, w8
sxtw x8, w8
.globl _n51_wifi_core_code_fffffff00804d574
_n51_wifi_core_code_fffffff00804d574:
// 0xfffffff00804d574: b #0xfffffff00804d57c
b _n51_wifi_core_code_fffffff00804d57c
.globl _n51_wifi_core_code_fffffff00804d578
_n51_wifi_core_code_fffffff00804d578:
// 0xfffffff00804d578: mov x8, #-1
mov x8, #-1
.globl _n51_wifi_core_code_fffffff00804d57c
_n51_wifi_core_code_fffffff00804d57c:
// 0xfffffff00804d57c: strb wzr, [x21, x8]
strb wzr, [x21, x8]
.globl _n51_wifi_core_code_fffffff00804d580
_n51_wifi_core_code_fffffff00804d580:
// 0xfffffff00804d580: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804d584
_n51_wifi_core_code_fffffff00804d584:
// 0xfffffff00804d584: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804d588
_n51_wifi_core_code_fffffff00804d588:
// 0xfffffff00804d588: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00804d58c
_n51_wifi_core_code_fffffff00804d58c:
// 0xfffffff00804d58c: mov x3, x19
mov x3, x19
.globl _n51_wifi_core_code_fffffff00804d590
_n51_wifi_core_code_fffffff00804d590:
// 0xfffffff00804d590: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804d594
_n51_wifi_core_code_fffffff00804d594:
// 0xfffffff00804d594: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804d598
_n51_wifi_core_code_fffffff00804d598:
// 0xfffffff00804d598: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804d59c
_n51_wifi_core_code_fffffff00804d59c:
// 0xfffffff00804d59c: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d5a0
_n51_wifi_core_code_fffffff00804d5a0:
// 0xfffffff00804d5a0: ldp x26, x25, [sp, #0x20]
ldp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d5a4
_n51_wifi_core_code_fffffff00804d5a4:
// 0xfffffff00804d5a4: ldp x28, x27, [sp, #0x10]
ldp x28, x27, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d5a8
_n51_wifi_core_code_fffffff00804d5a8:
// 0xfffffff00804d5a8: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff00804d5ac
_n51_wifi_core_code_fffffff00804d5ac:
// 0xfffffff00804d5ac: b #0xfffffff00804bf08
b _n51_wifi_core_code_fffffff00804bf08
.globl _n51_wifi_core_code_fffffff00804d5b0
_n51_wifi_core_code_fffffff00804d5b0:
// 0xfffffff00804d5b0: mov w0, #0x2be
mov w0, #0x2be
.globl _n51_wifi_core_code_fffffff00804d5b4
_n51_wifi_core_code_fffffff00804d5b4:
// 0xfffffff00804d5b4: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00804d5b8
_n51_wifi_core_code_fffffff00804d5b8:
// 0xfffffff00804d5b8: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804d5bc
_n51_wifi_core_code_fffffff00804d5bc:
// 0xfffffff00804d5bc: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804d5c0
_n51_wifi_core_code_fffffff00804d5c0:
// 0xfffffff00804d5c0: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804d5c4
_n51_wifi_core_code_fffffff00804d5c4:
// 0xfffffff00804d5c4: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d5c8
_n51_wifi_core_code_fffffff00804d5c8:
// 0xfffffff00804d5c8: ldp x26, x25, [sp, #0x20]
ldp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d5cc
_n51_wifi_core_code_fffffff00804d5cc:
// 0xfffffff00804d5cc: ldp x28, x27, [sp, #0x10]
ldp x28, x27, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d5d0
_n51_wifi_core_code_fffffff00804d5d0:
// 0xfffffff00804d5d0: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff00804d5d4
_n51_wifi_core_code_fffffff00804d5d4:
// 0xfffffff00804d5d4: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804d5d8
_n51_wifi_core_code_fffffff00804d5d8:
// 0xfffffff00804d5d8: sub sp, sp, #0x70
sub sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff00804d5dc
_n51_wifi_core_code_fffffff00804d5dc:
// 0xfffffff00804d5dc: stp x28, x27, [sp, #0x10]
stp x28, x27, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d5e0
_n51_wifi_core_code_fffffff00804d5e0:
// 0xfffffff00804d5e0: stp x26, x25, [sp, #0x20]
stp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d5e4
_n51_wifi_core_code_fffffff00804d5e4:
// 0xfffffff00804d5e4: stp x24, x23, [sp, #0x30]
stp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d5e8
_n51_wifi_core_code_fffffff00804d5e8:
// 0xfffffff00804d5e8: stp x22, x21, [sp, #0x40]
stp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804d5ec
_n51_wifi_core_code_fffffff00804d5ec:
// 0xfffffff00804d5ec: stp x20, x19, [sp, #0x50]
stp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804d5f0
_n51_wifi_core_code_fffffff00804d5f0:
// 0xfffffff00804d5f0: stp x29, x30, [sp, #0x60]
stp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804d5f4
_n51_wifi_core_code_fffffff00804d5f4:
// 0xfffffff00804d5f4: add x29, sp, #0x60
add x29, sp, #0x60
.globl _n51_wifi_core_code_fffffff00804d5f8
_n51_wifi_core_code_fffffff00804d5f8:
// 0xfffffff00804d5f8: mov x8, x1
mov x8, x1
.globl _n51_wifi_core_code_fffffff00804d5fc
_n51_wifi_core_code_fffffff00804d5fc:
// 0xfffffff00804d5fc: str x0, [sp, #8]
str x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804d600
_n51_wifi_core_code_fffffff00804d600:
// 0xfffffff00804d600: ldp x1, x9, [x2, #0x10]
ldp x1, x9, [x2, #0x10]
.globl _n51_wifi_core_code_fffffff00804d604
_n51_wifi_core_code_fffffff00804d604:
// 0xfffffff00804d604: ldr x10, [x2, #0x28]
ldr x10, [x2, #0x28]
.globl _n51_wifi_core_code_fffffff00804d608
_n51_wifi_core_code_fffffff00804d608:
// 0xfffffff00804d608: add x22, x10, x9
add x22, x10, x9
.globl _n51_wifi_core_code_fffffff00804d60c
_n51_wifi_core_code_fffffff00804d60c:
// 0xfffffff00804d60c: ldr x9, [x8]
ldr x9, [x8]
.globl _n51_wifi_core_code_fffffff00804d610
_n51_wifi_core_code_fffffff00804d610:
// 0xfffffff00804d610: ldr x9, [x9, #0x148]
ldr x9, [x9, #336]
.globl _n51_wifi_core_code_fffffff00804d614
_n51_wifi_core_code_fffffff00804d614:
// 0xfffffff00804d614: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff00804d618
_n51_wifi_core_code_fffffff00804d618:
// 0xfffffff00804d618: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff00804d61c
_n51_wifi_core_code_fffffff00804d61c:
// 0xfffffff00804d61c: blr x9
blr x9
.globl _n51_wifi_core_code_fffffff00804d620
_n51_wifi_core_code_fffffff00804d620:
// 0xfffffff00804d620: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff00804d624
_n51_wifi_core_code_fffffff00804d624:
// 0xfffffff00804d624: mov w20, #0x4000
mov w20, #0x4000
.globl _n51_wifi_core_code_fffffff00804d628
_n51_wifi_core_code_fffffff00804d628:
// 0xfffffff00804d628: mov w0, #0x4000
mov w0, #0x4000
.globl _n51_wifi_core_code_fffffff00804d62c
_n51_wifi_core_code_fffffff00804d62c:
// 0xfffffff00804d62c: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff00804d630
_n51_wifi_core_code_fffffff00804d630:
// 0xfffffff00804d630: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804d634
_n51_wifi_core_code_fffffff00804d634:
// 0xfffffff00804d634: cmp x0, #0
cmp x0, #0
.globl _n51_wifi_core_code_fffffff00804d638
_n51_wifi_core_code_fffffff00804d638:
// 0xfffffff00804d638: csel x20, xzr, x20, eq
csel x20, xzr, x20, eq
.globl _n51_wifi_core_code_fffffff00804d63c
_n51_wifi_core_code_fffffff00804d63c:
// 0xfffffff00804d63c: cbz x0, #0xfffffff00804d650
cbz x0, _n51_wifi_core_code_fffffff00804d650
.globl _n51_wifi_core_code_fffffff00804d640
_n51_wifi_core_code_fffffff00804d640:
// 0xfffffff00804d640: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff00804d644
_n51_wifi_core_code_fffffff00804d644:
// 0xfffffff00804d644: mov w25, #1
mov w25, #1
.globl _n51_wifi_core_code_fffffff00804d648
_n51_wifi_core_code_fffffff00804d648:
// 0xfffffff00804d648: cbnz x22, #0xfffffff00804d658
cbnz x22, _n51_wifi_core_code_fffffff00804d658
.globl _n51_wifi_core_code_fffffff00804d64c
_n51_wifi_core_code_fffffff00804d64c:
// 0xfffffff00804d64c: b #0xfffffff00804d6d0
b _n51_wifi_core_code_fffffff00804d6d0
.globl _n51_wifi_core_code_fffffff00804d650
_n51_wifi_core_code_fffffff00804d650:
// 0xfffffff00804d650: mov w25, #0
mov w25, #0
.globl _n51_wifi_core_code_fffffff00804d654
_n51_wifi_core_code_fffffff00804d654:
// 0xfffffff00804d654: cbz x22, #0xfffffff00804d6d0
cbz x22, _n51_wifi_core_code_fffffff00804d6d0
.globl _n51_wifi_core_code_fffffff00804d658
_n51_wifi_core_code_fffffff00804d658:
// 0xfffffff00804d658: mov x26, #0
mov x26, #0
.globl _n51_wifi_core_code_fffffff00804d65c
_n51_wifi_core_code_fffffff00804d65c:
// 0xfffffff00804d65c: mov w27, #0
mov w27, #0
.globl _n51_wifi_core_code_fffffff00804d660
_n51_wifi_core_code_fffffff00804d660:
// 0xfffffff00804d660: eor w28, w25, #1
eor w28, w25, #1
.globl _n51_wifi_core_code_fffffff00804d664
_n51_wifi_core_code_fffffff00804d664:
// 0xfffffff00804d664: mov w21, #0x3fff
mov w21, #0x3fff
.globl _n51_wifi_core_code_fffffff00804d668
_n51_wifi_core_code_fffffff00804d668:
// 0xfffffff00804d668: adrp x24, #0xfffffff0071c4000
nop
.globl _n51_wifi_core_code_fffffff00804d66c
_n51_wifi_core_code_fffffff00804d66c:
// 0xfffffff00804d66c: add x24, x24, #0x9c9
adrp x24, L_n51_provision_string_fffffff0071c49c9@PAGE
add x24, x24, L_n51_provision_string_fffffff0071c49c9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d670
_n51_wifi_core_code_fffffff00804d670:
// 0xfffffff00804d670: cmp w27, #4, lsl #12
cmp w27, #4, lsl #12
.globl _n51_wifi_core_code_fffffff00804d674
_n51_wifi_core_code_fffffff00804d674:
// 0xfffffff00804d674: cset w8, ge
cset w8, ge
.globl _n51_wifi_core_code_fffffff00804d678
_n51_wifi_core_code_fffffff00804d678:
// 0xfffffff00804d678: orr w8, w8, w28
orr w8, w8, w28
.globl _n51_wifi_core_code_fffffff00804d67c
_n51_wifi_core_code_fffffff00804d67c:
// 0xfffffff00804d67c: tbnz w8, #0, #0xfffffff00804d6ac
tbnz w8, #0, _n51_wifi_core_code_fffffff00804d6ac
.globl _n51_wifi_core_code_fffffff00804d680
_n51_wifi_core_code_fffffff00804d680:
// 0xfffffff00804d680: add x0, x19, w27, sxtw
add x0, x19, w27, sxtw
.globl _n51_wifi_core_code_fffffff00804d684
_n51_wifi_core_code_fffffff00804d684:
// 0xfffffff00804d684: sub w8, w21, w27
sub w8, w21, w27
.globl _n51_wifi_core_code_fffffff00804d688
_n51_wifi_core_code_fffffff00804d688:
// 0xfffffff00804d688: sxtw x1, w8
sxtw x1, w8
.globl _n51_wifi_core_code_fffffff00804d68c
_n51_wifi_core_code_fffffff00804d68c:
// 0xfffffff00804d68c: add x8, x23, x26
add x8, x23, x26
.globl _n51_wifi_core_code_fffffff00804d690
_n51_wifi_core_code_fffffff00804d690:
// 0xfffffff00804d690: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00804d694
_n51_wifi_core_code_fffffff00804d694:
// 0xfffffff00804d694: mov x2, x24
mov x2, x24
.globl _n51_wifi_core_code_fffffff00804d698
_n51_wifi_core_code_fffffff00804d698:
// 0xfffffff00804d698: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00804d69c
_n51_wifi_core_code_fffffff00804d69c:
// 0xfffffff00804d69c: bic w8, w0, w0, asr #31
bic w8, w0, w0, asr #31
.globl _n51_wifi_core_code_fffffff00804d6a0
_n51_wifi_core_code_fffffff00804d6a0:
// 0xfffffff00804d6a0: add w27, w8, w27
add w27, w8, w27
.globl _n51_wifi_core_code_fffffff00804d6a4
_n51_wifi_core_code_fffffff00804d6a4:
// 0xfffffff00804d6a4: b #0xfffffff00804d6ac
b _n51_wifi_core_code_fffffff00804d6ac
.globl _n51_wifi_core_code_fffffff00804d6a8
_n51_wifi_core_code_fffffff00804d6a8:
// 0xfffffff00804d6a8: add x26, x26, #1
add x26, x26, #1
.globl _n51_wifi_core_code_fffffff00804d6ac
_n51_wifi_core_code_fffffff00804d6ac:
// 0xfffffff00804d6ac: cmp x26, x22
cmp x26, x22
.globl _n51_wifi_core_code_fffffff00804d6b0
_n51_wifi_core_code_fffffff00804d6b0:
// 0xfffffff00804d6b0: b.hs #0xfffffff00804d6c4
b.hs _n51_wifi_core_code_fffffff00804d6c4
.globl _n51_wifi_core_code_fffffff00804d6b4
_n51_wifi_core_code_fffffff00804d6b4:
// 0xfffffff00804d6b4: ldrb w8, [x23, x26]
ldrb w8, [x23, x26]
.globl _n51_wifi_core_code_fffffff00804d6b8
_n51_wifi_core_code_fffffff00804d6b8:
// 0xfffffff00804d6b8: orr w8, w8, #0x20
orr w8, w8, #0x20
.globl _n51_wifi_core_code_fffffff00804d6bc
_n51_wifi_core_code_fffffff00804d6bc:
// 0xfffffff00804d6bc: cmp w8, #0x20
cmp w8, #0x20
.globl _n51_wifi_core_code_fffffff00804d6c0
_n51_wifi_core_code_fffffff00804d6c0:
// 0xfffffff00804d6c0: b.ne #0xfffffff00804d6a8
b.ne _n51_wifi_core_code_fffffff00804d6a8
.globl _n51_wifi_core_code_fffffff00804d6c4
_n51_wifi_core_code_fffffff00804d6c4:
// 0xfffffff00804d6c4: add x26, x26, #1
add x26, x26, #1
.globl _n51_wifi_core_code_fffffff00804d6c8
_n51_wifi_core_code_fffffff00804d6c8:
// 0xfffffff00804d6c8: cmp x26, x22
cmp x26, x22
.globl _n51_wifi_core_code_fffffff00804d6cc
_n51_wifi_core_code_fffffff00804d6cc:
// 0xfffffff00804d6cc: b.lo #0xfffffff00804d670
b.lo _n51_wifi_core_code_fffffff00804d670
.globl _n51_wifi_core_code_fffffff00804d6d0
_n51_wifi_core_code_fffffff00804d6d0:
// 0xfffffff00804d6d0: tbz w25, #0, #0xfffffff00804d708
tbz w25, #0, _n51_wifi_core_code_fffffff00804d708
.globl _n51_wifi_core_code_fffffff00804d6d4
_n51_wifi_core_code_fffffff00804d6d4:
// 0xfffffff00804d6d4: ldr x8, [sp, #8]
ldr x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804d6d8
_n51_wifi_core_code_fffffff00804d6d8:
// 0xfffffff00804d6d8: ldr x0, [x8, #0x18]
ldr x0, [x8, #0x18]
.globl _n51_wifi_core_code_fffffff00804d6dc
_n51_wifi_core_code_fffffff00804d6dc:
// 0xfffffff00804d6dc: cbz x0, #0xfffffff00804d704
cbz x0, _n51_wifi_core_code_fffffff00804d704
.globl _n51_wifi_core_code_fffffff00804d6e0
_n51_wifi_core_code_fffffff00804d6e0:
// 0xfffffff00804d6e0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804d6e4
_n51_wifi_core_code_fffffff00804d6e4:
// 0xfffffff00804d6e4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804d6e8
_n51_wifi_core_code_fffffff00804d6e8:
// 0xfffffff00804d6e8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804d6ec
_n51_wifi_core_code_fffffff00804d6ec:
// 0xfffffff00804d6ec: b.lt #0xfffffff00804d704
b.lt _n51_wifi_core_code_fffffff00804d704
.globl _n51_wifi_core_code_fffffff00804d6f0
_n51_wifi_core_code_fffffff00804d6f0:
// 0xfffffff00804d6f0: str x19, [sp]
str x19, [sp]
.globl _n51_wifi_core_code_fffffff00804d6f4
_n51_wifi_core_code_fffffff00804d6f4:
// 0xfffffff00804d6f4: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff00804d6f8
_n51_wifi_core_code_fffffff00804d6f8:
// 0xfffffff00804d6f8: add x2, x2, #0x382
adrp x2, L_n51_provision_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_provision_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d6fc
_n51_wifi_core_code_fffffff00804d6fc:
// 0xfffffff00804d6fc: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00804d700
_n51_wifi_core_code_fffffff00804d700:
// 0xfffffff00804d700: bl #0xfffffff007f69ba0
bl _n51_wifi_log_native_fffffff005f56df8
.globl _n51_wifi_core_code_fffffff00804d704
_n51_wifi_core_code_fffffff00804d704:
// 0xfffffff00804d704: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff00804d708
_n51_wifi_core_code_fffffff00804d708:
// 0xfffffff00804d708: cbz x19, #0xfffffff00804d718
cbz x19, _n51_wifi_core_code_fffffff00804d718
.globl _n51_wifi_core_code_fffffff00804d70c
_n51_wifi_core_code_fffffff00804d70c:
// 0xfffffff00804d70c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804d710
_n51_wifi_core_code_fffffff00804d710:
// 0xfffffff00804d710: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804d714
_n51_wifi_core_code_fffffff00804d714:
// 0xfffffff00804d714: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff00804d718
_n51_wifi_core_code_fffffff00804d718:
// 0xfffffff00804d718: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00804d71c
_n51_wifi_core_code_fffffff00804d71c:
// 0xfffffff00804d71c: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00804d720
_n51_wifi_core_code_fffffff00804d720:
// 0xfffffff00804d720: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00804d724
_n51_wifi_core_code_fffffff00804d724:
// 0xfffffff00804d724: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00804d728
_n51_wifi_core_code_fffffff00804d728:
// 0xfffffff00804d728: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d72c
_n51_wifi_core_code_fffffff00804d72c:
// 0xfffffff00804d72c: ldp x26, x25, [sp, #0x20]
ldp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d730
_n51_wifi_core_code_fffffff00804d730:
// 0xfffffff00804d730: ldp x28, x27, [sp, #0x10]
ldp x28, x27, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d734
_n51_wifi_core_code_fffffff00804d734:
// 0xfffffff00804d734: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff00804d738
_n51_wifi_core_code_fffffff00804d738:
// 0xfffffff00804d738: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804d73c
_n51_wifi_core_code_fffffff00804d73c:
// 0xfffffff00804d73c: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00804d740
_n51_wifi_core_code_fffffff00804d740:
// 0xfffffff00804d740: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d744
_n51_wifi_core_code_fffffff00804d744:
// 0xfffffff00804d744: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00804d748
_n51_wifi_core_code_fffffff00804d748:
// 0xfffffff00804d748: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff00804d74c
_n51_wifi_core_code_fffffff00804d74c:
// 0xfffffff00804d74c: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff00804d750
_n51_wifi_core_code_fffffff00804d750:
// 0xfffffff00804d750: ldp x1, x2, [x2, #0x40]
ldp x1, x2, [x2, #0x40]
.globl _n51_wifi_core_code_fffffff00804d754
_n51_wifi_core_code_fffffff00804d754:
// 0xfffffff00804d754: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804d758
_n51_wifi_core_code_fffffff00804d758:
// 0xfffffff00804d758: ldr x8, [x8, #0x148]
ldr x8, [x8, #336]
.globl _n51_wifi_core_code_fffffff00804d75c
_n51_wifi_core_code_fffffff00804d75c:
// 0xfffffff00804d75c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804d760
_n51_wifi_core_code_fffffff00804d760:
// 0xfffffff00804d760: ldr x8, [x19, #0x48]
ldr x8, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff00804d764
_n51_wifi_core_code_fffffff00804d764:
// 0xfffffff00804d764: cmp x8, #0x21
cmp x8, #0x21
.globl _n51_wifi_core_code_fffffff00804d768
_n51_wifi_core_code_fffffff00804d768:
// 0xfffffff00804d768: b.lo #0xfffffff00804d788
b.lo _n51_wifi_core_code_fffffff00804d788
.globl _n51_wifi_core_code_fffffff00804d76c
_n51_wifi_core_code_fffffff00804d76c:
// 0xfffffff00804d76c: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804d770
_n51_wifi_core_code_fffffff00804d770:
// 0xfffffff00804d770: add x1, x1, #0x915
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #6
.globl _n51_wifi_core_code_fffffff00804d774
_n51_wifi_core_code_fffffff00804d774:
// 0xfffffff00804d774: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff00804d778
_n51_wifi_core_code_fffffff00804d778:
// 0xfffffff00804d778: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804d77c
_n51_wifi_core_code_fffffff00804d77c:
// 0xfffffff00804d77c: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff00804d780
_n51_wifi_core_code_fffffff00804d780:
// 0xfffffff00804d780: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff00804d784
_n51_wifi_core_code_fffffff00804d784:
// 0xfffffff00804d784: b #0xfffffff00804d78c
b _n51_wifi_core_code_fffffff00804d78c
.globl _n51_wifi_core_code_fffffff00804d788
_n51_wifi_core_code_fffffff00804d788:
// 0xfffffff00804d788: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00804d78c
_n51_wifi_core_code_fffffff00804d78c:
// 0xfffffff00804d78c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d790
_n51_wifi_core_code_fffffff00804d790:
// 0xfffffff00804d790: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00804d794
_n51_wifi_core_code_fffffff00804d794:
// 0xfffffff00804d794: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804d798
_n51_wifi_core_code_fffffff00804d798:
// 0xfffffff00804d798: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00804d79c
_n51_wifi_core_code_fffffff00804d79c:
// 0xfffffff00804d79c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d7a0
_n51_wifi_core_code_fffffff00804d7a0:
// 0xfffffff00804d7a0: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00804d7a4
_n51_wifi_core_code_fffffff00804d7a4:
// 0xfffffff00804d7a4: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff00804d7a8
_n51_wifi_core_code_fffffff00804d7a8:
// 0xfffffff00804d7a8: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff00804d7ac
_n51_wifi_core_code_fffffff00804d7ac:
// 0xfffffff00804d7ac: ldp x1, x2, [x2, #0x30]
ldp x1, x2, [x2, #0x30]
.globl _n51_wifi_core_code_fffffff00804d7b0
_n51_wifi_core_code_fffffff00804d7b0:
// 0xfffffff00804d7b0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804d7b4
_n51_wifi_core_code_fffffff00804d7b4:
// 0xfffffff00804d7b4: ldr x8, [x8, #0x148]
ldr x8, [x8, #336]
.globl _n51_wifi_core_code_fffffff00804d7b8
_n51_wifi_core_code_fffffff00804d7b8:
// 0xfffffff00804d7b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804d7bc
_n51_wifi_core_code_fffffff00804d7bc:
// 0xfffffff00804d7bc: ldr x8, [x19, #0x38]
ldr x8, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff00804d7c0
_n51_wifi_core_code_fffffff00804d7c0:
// 0xfffffff00804d7c0: cmp x8, #0x21
cmp x8, #0x21
.globl _n51_wifi_core_code_fffffff00804d7c4
_n51_wifi_core_code_fffffff00804d7c4:
// 0xfffffff00804d7c4: b.lo #0xfffffff00804d7e4
b.lo _n51_wifi_core_code_fffffff00804d7e4
.globl _n51_wifi_core_code_fffffff00804d7c8
_n51_wifi_core_code_fffffff00804d7c8:
// 0xfffffff00804d7c8: adrp x1, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00804d7cc
_n51_wifi_core_code_fffffff00804d7cc:
// 0xfffffff00804d7cc: add x1, x1, #0x919
adrp x1, L_n51_provision_constants@PAGE
add x1, x1, L_n51_provision_constants@PAGEOFF
add x1, x1, #10
.globl _n51_wifi_core_code_fffffff00804d7d0
_n51_wifi_core_code_fffffff00804d7d0:
// 0xfffffff00804d7d0: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff00804d7d4
_n51_wifi_core_code_fffffff00804d7d4:
// 0xfffffff00804d7d4: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff00804d7d8
_n51_wifi_core_code_fffffff00804d7d8:
// 0xfffffff00804d7d8: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff00804d7dc
_n51_wifi_core_code_fffffff00804d7dc:
// 0xfffffff00804d7dc: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff00804d7e0
_n51_wifi_core_code_fffffff00804d7e0:
// 0xfffffff00804d7e0: b #0xfffffff00804d7e8
b _n51_wifi_core_code_fffffff00804d7e8
.globl _n51_wifi_core_code_fffffff00804d7e4
_n51_wifi_core_code_fffffff00804d7e4:
// 0xfffffff00804d7e4: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00804d7e8
_n51_wifi_core_code_fffffff00804d7e8:
// 0xfffffff00804d7e8: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d7ec
_n51_wifi_core_code_fffffff00804d7ec:
// 0xfffffff00804d7ec: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00804d7f0
_n51_wifi_core_code_fffffff00804d7f0:
// 0xfffffff00804d7f0: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804d7f4
_n51_wifi_core_code_fffffff00804d7f4:
// 0xfffffff00804d7f4: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804d7f8
_n51_wifi_core_code_fffffff00804d7f8:
// 0xfffffff00804d7f8: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d7fc
_n51_wifi_core_code_fffffff00804d7fc:
// 0xfffffff00804d7fc: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d800
_n51_wifi_core_code_fffffff00804d800:
// 0xfffffff00804d800: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00804d804
_n51_wifi_core_code_fffffff00804d804:
// 0xfffffff00804d804: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00804d808
_n51_wifi_core_code_fffffff00804d808:
// 0xfffffff00804d808: mov x8, x1
mov x8, x1
.globl _n51_wifi_core_code_fffffff00804d80c
_n51_wifi_core_code_fffffff00804d80c:
// 0xfffffff00804d80c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804d810
_n51_wifi_core_code_fffffff00804d810:
// 0xfffffff00804d810: ldp x1, x2, [x2, #0x20]
ldp x1, x2, [x2, #0x20]
.globl _n51_wifi_core_code_fffffff00804d814
_n51_wifi_core_code_fffffff00804d814:
// 0xfffffff00804d814: ldr x9, [x8]
ldr x9, [x8]
.globl _n51_wifi_core_code_fffffff00804d818
_n51_wifi_core_code_fffffff00804d818:
// 0xfffffff00804d818: ldr x9, [x9, #0x148]
ldr x9, [x9, #336]
.globl _n51_wifi_core_code_fffffff00804d81c
_n51_wifi_core_code_fffffff00804d81c:
// 0xfffffff00804d81c: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff00804d820
_n51_wifi_core_code_fffffff00804d820:
// 0xfffffff00804d820: blr x9
blr x9
.globl _n51_wifi_core_code_fffffff00804d824
_n51_wifi_core_code_fffffff00804d824:
// 0xfffffff00804d824: ldr x9, [x20, #0x28]
ldr x9, [x20, #0x28]
.globl _n51_wifi_core_code_fffffff00804d828
_n51_wifi_core_code_fffffff00804d828:
// 0xfffffff00804d828: cbz x9, #0xfffffff00804d8dc
cbz x9, _n51_wifi_core_code_fffffff00804d8dc
.globl _n51_wifi_core_code_fffffff00804d82c
_n51_wifi_core_code_fffffff00804d82c:
// 0xfffffff00804d82c: ldrb w12, [x0]
ldrb w12, [x0]
.globl _n51_wifi_core_code_fffffff00804d830
_n51_wifi_core_code_fffffff00804d830:
// 0xfffffff00804d830: cmp w12, #0x20
cmp w12, #0x20
.globl _n51_wifi_core_code_fffffff00804d834
_n51_wifi_core_code_fffffff00804d834:
// 0xfffffff00804d834: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff00804d838
_n51_wifi_core_code_fffffff00804d838:
// 0xfffffff00804d838: lsl x8, x8, x12
lsl x8, x8, x12
.globl _n51_wifi_core_code_fffffff00804d83c
_n51_wifi_core_code_fffffff00804d83c:
// 0xfffffff00804d83c: mov x10, #0x600
mov x10, #0x600
.globl _n51_wifi_core_code_fffffff00804d840
_n51_wifi_core_code_fffffff00804d840:
// 0xfffffff00804d840: movk x10, #1, lsl #32
movk x10, #1, lsl #32
.globl _n51_wifi_core_code_fffffff00804d844
_n51_wifi_core_code_fffffff00804d844:
// 0xfffffff00804d844: and x8, x8, x10
and x8, x8, x10
.globl _n51_wifi_core_code_fffffff00804d848
_n51_wifi_core_code_fffffff00804d848:
// 0xfffffff00804d848: ccmp x8, #0, #4, ls
ccmp x8, #0, #4, ls
.globl _n51_wifi_core_code_fffffff00804d84c
_n51_wifi_core_code_fffffff00804d84c:
// 0xfffffff00804d84c: b.eq #0xfffffff00804d884
b.eq _n51_wifi_core_code_fffffff00804d884
.globl _n51_wifi_core_code_fffffff00804d850
_n51_wifi_core_code_fffffff00804d850:
// 0xfffffff00804d850: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804d854
_n51_wifi_core_code_fffffff00804d854:
// 0xfffffff00804d854: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804d858
_n51_wifi_core_code_fffffff00804d858:
// 0xfffffff00804d858: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804d85c
_n51_wifi_core_code_fffffff00804d85c:
// 0xfffffff00804d85c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804d860
_n51_wifi_core_code_fffffff00804d860:
// 0xfffffff00804d860: b.lt #0xfffffff00804d904
b.lt _n51_wifi_core_code_fffffff00804d904
.globl _n51_wifi_core_code_fffffff00804d864
_n51_wifi_core_code_fffffff00804d864:
// 0xfffffff00804d864: mov w8, #0x977
mov w8, #0x977
.globl _n51_wifi_core_code_fffffff00804d868
_n51_wifi_core_code_fffffff00804d868:
// 0xfffffff00804d868: adrp x9, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d86c
_n51_wifi_core_code_fffffff00804d86c:
// 0xfffffff00804d86c: add x9, x9, #0x430
adrp x9, L_n51_provision_string_fffffff007255430@PAGE
add x9, x9, L_n51_provision_string_fffffff007255430@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d870
_n51_wifi_core_code_fffffff00804d870:
// 0xfffffff00804d870: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d874
_n51_wifi_core_code_fffffff00804d874:
// 0xfffffff00804d874: stp x8, xzr, [sp, #8]
stp x8, xzr, [sp, #8]
.globl _n51_wifi_core_code_fffffff00804d878
_n51_wifi_core_code_fffffff00804d878:
// 0xfffffff00804d878: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d87c
_n51_wifi_core_code_fffffff00804d87c:
// 0xfffffff00804d87c: add x1, x1, #0x407
adrp x1, L_n51_provision_string_fffffff007255407@PAGE
add x1, x1, L_n51_provision_string_fffffff007255407@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d880
_n51_wifi_core_code_fffffff00804d880:
// 0xfffffff00804d880: b #0xfffffff00804d9b8
b _n51_wifi_core_code_fffffff00804d9b8
.globl _n51_wifi_core_code_fffffff00804d884
_n51_wifi_core_code_fffffff00804d884:
// 0xfffffff00804d884: mov w14, #0
mov w14, #0
.globl _n51_wifi_core_code_fffffff00804d888
_n51_wifi_core_code_fffffff00804d888:
// 0xfffffff00804d888: mov w11, #1
mov w11, #1
.globl _n51_wifi_core_code_fffffff00804d88c
_n51_wifi_core_code_fffffff00804d88c:
// 0xfffffff00804d88c: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff00804d890
_n51_wifi_core_code_fffffff00804d890:
// 0xfffffff00804d890: b #0xfffffff00804d8a0
b _n51_wifi_core_code_fffffff00804d8a0
.globl _n51_wifi_core_code_fffffff00804d894
_n51_wifi_core_code_fffffff00804d894:
// 0xfffffff00804d894: ldrb w12, [x0, x8]
ldrb w12, [x0, x8]
.globl _n51_wifi_core_code_fffffff00804d898
_n51_wifi_core_code_fffffff00804d898:
// 0xfffffff00804d898: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff00804d89c
_n51_wifi_core_code_fffffff00804d89c:
// 0xfffffff00804d89c: mov x14, x13
mov x14, x13
.globl _n51_wifi_core_code_fffffff00804d8a0
_n51_wifi_core_code_fffffff00804d8a0:
// 0xfffffff00804d8a0: mov w13, #0
mov w13, #0
.globl _n51_wifi_core_code_fffffff00804d8a4
_n51_wifi_core_code_fffffff00804d8a4:
// 0xfffffff00804d8a4: and w15, w12, #0xff
and w15, w12, #0xff
.globl _n51_wifi_core_code_fffffff00804d8a8
_n51_wifi_core_code_fffffff00804d8a8:
// 0xfffffff00804d8a8: cmp w15, #0x20
cmp w15, #0x20
.globl _n51_wifi_core_code_fffffff00804d8ac
_n51_wifi_core_code_fffffff00804d8ac:
// 0xfffffff00804d8ac: b.hi #0xfffffff00804d8d4
b.hi _n51_wifi_core_code_fffffff00804d8d4
.globl _n51_wifi_core_code_fffffff00804d8b0
_n51_wifi_core_code_fffffff00804d8b0:
// 0xfffffff00804d8b0: and x15, x12, #0xff
and x15, x12, #0xff
.globl _n51_wifi_core_code_fffffff00804d8b4
_n51_wifi_core_code_fffffff00804d8b4:
// 0xfffffff00804d8b4: lsl x15, x11, x15
lsl x15, x11, x15
.globl _n51_wifi_core_code_fffffff00804d8b8
_n51_wifi_core_code_fffffff00804d8b8:
// 0xfffffff00804d8b8: tst x15, x10
tst x15, x10
.globl _n51_wifi_core_code_fffffff00804d8bc
_n51_wifi_core_code_fffffff00804d8bc:
// 0xfffffff00804d8bc: b.eq #0xfffffff00804d8d4
b.eq _n51_wifi_core_code_fffffff00804d8d4
.globl _n51_wifi_core_code_fffffff00804d8c0
_n51_wifi_core_code_fffffff00804d8c0:
// 0xfffffff00804d8c0: tbnz w14, #0, #0xfffffff00804d920
tbnz w14, #0, _n51_wifi_core_code_fffffff00804d920
.globl _n51_wifi_core_code_fffffff00804d8c4
_n51_wifi_core_code_fffffff00804d8c4:
// 0xfffffff00804d8c4: and w12, w12, #0xff
and w12, w12, #0xff
.globl _n51_wifi_core_code_fffffff00804d8c8
_n51_wifi_core_code_fffffff00804d8c8:
// 0xfffffff00804d8c8: cmp w12, #0xa
cmp w12, #0xa
.globl _n51_wifi_core_code_fffffff00804d8cc
_n51_wifi_core_code_fffffff00804d8cc:
// 0xfffffff00804d8cc: b.eq #0xfffffff00804d958
b.eq _n51_wifi_core_code_fffffff00804d958
.globl _n51_wifi_core_code_fffffff00804d8d0
_n51_wifi_core_code_fffffff00804d8d0:
// 0xfffffff00804d8d0: mov w13, #1
mov w13, #1
.globl _n51_wifi_core_code_fffffff00804d8d4
_n51_wifi_core_code_fffffff00804d8d4:
// 0xfffffff00804d8d4: cmp x8, x9
cmp x8, x9
.globl _n51_wifi_core_code_fffffff00804d8d8
_n51_wifi_core_code_fffffff00804d8d8:
// 0xfffffff00804d8d8: b.lo #0xfffffff00804d894
b.lo _n51_wifi_core_code_fffffff00804d894
.globl _n51_wifi_core_code_fffffff00804d8dc
_n51_wifi_core_code_fffffff00804d8dc:
// 0xfffffff00804d8dc: add x8, x0, x9
add x8, x0, x9
.globl _n51_wifi_core_code_fffffff00804d8e0
_n51_wifi_core_code_fffffff00804d8e0:
// 0xfffffff00804d8e0: ldursb w10, [x8, #-1]
ldursb w10, [x8, #-1]
.globl _n51_wifi_core_code_fffffff00804d8e4
_n51_wifi_core_code_fffffff00804d8e4:
// 0xfffffff00804d8e4: cbnz w10, #0xfffffff00804d8f0
cbnz w10, _n51_wifi_core_code_fffffff00804d8f0
.globl _n51_wifi_core_code_fffffff00804d8e8
_n51_wifi_core_code_fffffff00804d8e8:
// 0xfffffff00804d8e8: ldurb w8, [x8, #-2]
ldurb w8, [x8, #-2]
.globl _n51_wifi_core_code_fffffff00804d8ec
_n51_wifi_core_code_fffffff00804d8ec:
// 0xfffffff00804d8ec: cbz w8, #0xfffffff00804d918
cbz w8, _n51_wifi_core_code_fffffff00804d918
.globl _n51_wifi_core_code_fffffff00804d8f0
_n51_wifi_core_code_fffffff00804d8f0:
// 0xfffffff00804d8f0: ldr x8, [x19, #0x18]
ldr x8, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804d8f4
_n51_wifi_core_code_fffffff00804d8f4:
// 0xfffffff00804d8f4: ldr x11, [x8, #0x138]
ldr x11, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff00804d8f8
_n51_wifi_core_code_fffffff00804d8f8:
// 0xfffffff00804d8f8: ldr w11, [x11, #8]
ldr w11, [x11, #8]
.globl _n51_wifi_core_code_fffffff00804d8fc
_n51_wifi_core_code_fffffff00804d8fc:
// 0xfffffff00804d8fc: cmp w11, #1
cmp w11, #1
.globl _n51_wifi_core_code_fffffff00804d900
_n51_wifi_core_code_fffffff00804d900:
// 0xfffffff00804d900: b.ge #0xfffffff00804d990
b.ge _n51_wifi_core_code_fffffff00804d990
.globl _n51_wifi_core_code_fffffff00804d904
_n51_wifi_core_code_fffffff00804d904:
// 0xfffffff00804d904: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00804d908
_n51_wifi_core_code_fffffff00804d908:
// 0xfffffff00804d908: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804d90c
_n51_wifi_core_code_fffffff00804d90c:
// 0xfffffff00804d90c: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804d910
_n51_wifi_core_code_fffffff00804d910:
// 0xfffffff00804d910: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804d914
_n51_wifi_core_code_fffffff00804d914:
// 0xfffffff00804d914: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804d918
_n51_wifi_core_code_fffffff00804d918:
// 0xfffffff00804d918: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00804d91c
_n51_wifi_core_code_fffffff00804d91c:
// 0xfffffff00804d91c: b #0xfffffff00804d908
b _n51_wifi_core_code_fffffff00804d908
.globl _n51_wifi_core_code_fffffff00804d920
_n51_wifi_core_code_fffffff00804d920:
// 0xfffffff00804d920: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804d924
_n51_wifi_core_code_fffffff00804d924:
// 0xfffffff00804d924: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804d928
_n51_wifi_core_code_fffffff00804d928:
// 0xfffffff00804d928: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804d92c
_n51_wifi_core_code_fffffff00804d92c:
// 0xfffffff00804d92c: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00804d930
_n51_wifi_core_code_fffffff00804d930:
// 0xfffffff00804d930: b.lt #0xfffffff00804d904
b.lt _n51_wifi_core_code_fffffff00804d904
.globl _n51_wifi_core_code_fffffff00804d934
_n51_wifi_core_code_fffffff00804d934:
// 0xfffffff00804d934: sub x8, x8, #1
sub x8, x8, #1
.globl _n51_wifi_core_code_fffffff00804d938
_n51_wifi_core_code_fffffff00804d938:
// 0xfffffff00804d938: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d93c
_n51_wifi_core_code_fffffff00804d93c:
// 0xfffffff00804d93c: mov w8, #0x983
mov w8, #0x983
.globl _n51_wifi_core_code_fffffff00804d940
_n51_wifi_core_code_fffffff00804d940:
// 0xfffffff00804d940: adrp x9, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d944
_n51_wifi_core_code_fffffff00804d944:
// 0xfffffff00804d944: add x9, x9, #0x430
adrp x9, L_n51_provision_string_fffffff007255430@PAGE
add x9, x9, L_n51_provision_string_fffffff007255430@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d948
_n51_wifi_core_code_fffffff00804d948:
// 0xfffffff00804d948: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804d94c
_n51_wifi_core_code_fffffff00804d94c:
// 0xfffffff00804d94c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d950
_n51_wifi_core_code_fffffff00804d950:
// 0xfffffff00804d950: add x1, x1, #0x445
adrp x1, L_n51_provision_string_fffffff007255445@PAGE
add x1, x1, L_n51_provision_string_fffffff007255445@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d954
_n51_wifi_core_code_fffffff00804d954:
// 0xfffffff00804d954: b #0xfffffff00804d9b8
b _n51_wifi_core_code_fffffff00804d9b8
.globl _n51_wifi_core_code_fffffff00804d958
_n51_wifi_core_code_fffffff00804d958:
// 0xfffffff00804d958: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804d95c
_n51_wifi_core_code_fffffff00804d95c:
// 0xfffffff00804d95c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804d960
_n51_wifi_core_code_fffffff00804d960:
// 0xfffffff00804d960: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00804d964
_n51_wifi_core_code_fffffff00804d964:
// 0xfffffff00804d964: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00804d968
_n51_wifi_core_code_fffffff00804d968:
// 0xfffffff00804d968: b.lt #0xfffffff00804d904
b.lt _n51_wifi_core_code_fffffff00804d904
.globl _n51_wifi_core_code_fffffff00804d96c
_n51_wifi_core_code_fffffff00804d96c:
// 0xfffffff00804d96c: sub x8, x8, #1
sub x8, x8, #1
.globl _n51_wifi_core_code_fffffff00804d970
_n51_wifi_core_code_fffffff00804d970:
// 0xfffffff00804d970: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d974
_n51_wifi_core_code_fffffff00804d974:
// 0xfffffff00804d974: mov w8, #0x988
mov w8, #0x988
.globl _n51_wifi_core_code_fffffff00804d978
_n51_wifi_core_code_fffffff00804d978:
// 0xfffffff00804d978: adrp x9, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d97c
_n51_wifi_core_code_fffffff00804d97c:
// 0xfffffff00804d97c: add x9, x9, #0x430
adrp x9, L_n51_provision_string_fffffff007255430@PAGE
add x9, x9, L_n51_provision_string_fffffff007255430@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d980
_n51_wifi_core_code_fffffff00804d980:
// 0xfffffff00804d980: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804d984
_n51_wifi_core_code_fffffff00804d984:
// 0xfffffff00804d984: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d988
_n51_wifi_core_code_fffffff00804d988:
// 0xfffffff00804d988: add x1, x1, #0x46f
adrp x1, L_n51_provision_string_fffffff00725546f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725546f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d98c
_n51_wifi_core_code_fffffff00804d98c:
// 0xfffffff00804d98c: b #0xfffffff00804d9b8
b _n51_wifi_core_code_fffffff00804d9b8
.globl _n51_wifi_core_code_fffffff00804d990
_n51_wifi_core_code_fffffff00804d990:
// 0xfffffff00804d990: add x9, x0, x9
add x9, x0, x9
.globl _n51_wifi_core_code_fffffff00804d994
_n51_wifi_core_code_fffffff00804d994:
// 0xfffffff00804d994: ldursb x9, [x9, #-2]
ldursb x9, [x9, #-2]
.globl _n51_wifi_core_code_fffffff00804d998
_n51_wifi_core_code_fffffff00804d998:
// 0xfffffff00804d998: stp x10, x9, [sp, #0x10]
stp x10, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d99c
_n51_wifi_core_code_fffffff00804d99c:
// 0xfffffff00804d99c: mov w9, #0x998
mov w9, #0x998
.globl _n51_wifi_core_code_fffffff00804d9a0
_n51_wifi_core_code_fffffff00804d9a0:
// 0xfffffff00804d9a0: adrp x10, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d9a4
_n51_wifi_core_code_fffffff00804d9a4:
// 0xfffffff00804d9a4: add x10, x10, #0x430
adrp x10, L_n51_provision_string_fffffff007255430@PAGE
add x10, x10, L_n51_provision_string_fffffff007255430@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d9a8
_n51_wifi_core_code_fffffff00804d9a8:
// 0xfffffff00804d9a8: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff00804d9ac
_n51_wifi_core_code_fffffff00804d9ac:
// 0xfffffff00804d9ac: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804d9b0
_n51_wifi_core_code_fffffff00804d9b0:
// 0xfffffff00804d9b0: add x1, x1, #0x48f
adrp x1, L_n51_provision_string_fffffff00725548f@PAGE
add x1, x1, L_n51_provision_string_fffffff00725548f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804d9b4
_n51_wifi_core_code_fffffff00804d9b4:
// 0xfffffff00804d9b4: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff00804d9b8
_n51_wifi_core_code_fffffff00804d9b8:
// 0xfffffff00804d9b8: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804d9bc
_n51_wifi_core_code_fffffff00804d9bc:
// 0xfffffff00804d9bc: b #0xfffffff00804d904
b _n51_wifi_core_code_fffffff00804d904
.globl _n51_wifi_core_code_fffffff00804e70c
_n51_wifi_core_code_fffffff00804e70c:
// 0xfffffff00804e70c: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff00804e710
_n51_wifi_core_code_fffffff00804e710:
// 0xfffffff00804e710: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804e714
_n51_wifi_core_code_fffffff00804e714:
// 0xfffffff00804e714: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804e718
_n51_wifi_core_code_fffffff00804e718:
// 0xfffffff00804e718: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804e71c
_n51_wifi_core_code_fffffff00804e71c:
// 0xfffffff00804e71c: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00804e720
_n51_wifi_core_code_fffffff00804e720:
// 0xfffffff00804e720: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff00804e724
_n51_wifi_core_code_fffffff00804e724:
// 0xfffffff00804e724: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804e728
_n51_wifi_core_code_fffffff00804e728:
// 0xfffffff00804e728: ldrb w23, [x20], #1
ldrb w23, [x20], #1
.globl _n51_wifi_core_code_fffffff00804e72c
_n51_wifi_core_code_fffffff00804e72c:
// 0xfffffff00804e72c: cbz w23, #0xfffffff00804e788
cbz w23, _n51_wifi_core_code_fffffff00804e788
.globl _n51_wifi_core_code_fffffff00804e730
_n51_wifi_core_code_fffffff00804e730:
// 0xfffffff00804e730: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff00804e734
_n51_wifi_core_code_fffffff00804e734:
// 0xfffffff00804e734: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804e738
_n51_wifi_core_code_fffffff00804e738:
// 0xfffffff00804e738: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff00804e73c
_n51_wifi_core_code_fffffff00804e73c:
// 0xfffffff00804e73c: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00804e740
_n51_wifi_core_code_fffffff00804e740:
// 0xfffffff00804e740: sub x24, x22, #1
sub x24, x22, #1
.globl _n51_wifi_core_code_fffffff00804e744
_n51_wifi_core_code_fffffff00804e744:
// 0xfffffff00804e744: b #0xfffffff00804e77c
b _n51_wifi_core_code_fffffff00804e77c
.globl _n51_wifi_core_code_fffffff00804e748
_n51_wifi_core_code_fffffff00804e748:
// 0xfffffff00804e748: add x22, x19, #1
add x22, x19, #1
.globl _n51_wifi_core_code_fffffff00804e74c
_n51_wifi_core_code_fffffff00804e74c:
// 0xfffffff00804e74c: ldrb w8, [x19]
ldrb w8, [x19]
.globl _n51_wifi_core_code_fffffff00804e750
_n51_wifi_core_code_fffffff00804e750:
// 0xfffffff00804e750: cmp w8, w23
cmp w8, w23
.globl _n51_wifi_core_code_fffffff00804e754
_n51_wifi_core_code_fffffff00804e754:
// 0xfffffff00804e754: b.ne #0xfffffff00804e774
b.ne _n51_wifi_core_code_fffffff00804e774
.globl _n51_wifi_core_code_fffffff00804e758
_n51_wifi_core_code_fffffff00804e758:
// 0xfffffff00804e758: cmp x21, x24
cmp x21, x24
.globl _n51_wifi_core_code_fffffff00804e75c
_n51_wifi_core_code_fffffff00804e75c:
// 0xfffffff00804e75c: b.hi #0xfffffff00804e784
b.hi _n51_wifi_core_code_fffffff00804e784
.globl _n51_wifi_core_code_fffffff00804e760
_n51_wifi_core_code_fffffff00804e760:
// 0xfffffff00804e760: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00804e764
_n51_wifi_core_code_fffffff00804e764:
// 0xfffffff00804e764: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00804e768
_n51_wifi_core_code_fffffff00804e768:
// 0xfffffff00804e768: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00804e76c
_n51_wifi_core_code_fffffff00804e76c:
// 0xfffffff00804e76c: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff00804e770
_n51_wifi_core_code_fffffff00804e770:
// 0xfffffff00804e770: cbz w0, #0xfffffff00804e788
cbz w0, _n51_wifi_core_code_fffffff00804e788
.globl _n51_wifi_core_code_fffffff00804e774
_n51_wifi_core_code_fffffff00804e774:
// 0xfffffff00804e774: sub x24, x24, #1
sub x24, x24, #1
.globl _n51_wifi_core_code_fffffff00804e778
_n51_wifi_core_code_fffffff00804e778:
// 0xfffffff00804e778: mov x19, x22
mov x19, x22
.globl _n51_wifi_core_code_fffffff00804e77c
_n51_wifi_core_code_fffffff00804e77c:
// 0xfffffff00804e77c: cmn x24, #1
cmn x24, #1
.globl _n51_wifi_core_code_fffffff00804e780
_n51_wifi_core_code_fffffff00804e780:
// 0xfffffff00804e780: b.ne #0xfffffff00804e748
b.ne _n51_wifi_core_code_fffffff00804e748
.globl _n51_wifi_core_code_fffffff00804e784
_n51_wifi_core_code_fffffff00804e784:
// 0xfffffff00804e784: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff00804e788
_n51_wifi_core_code_fffffff00804e788:
// 0xfffffff00804e788: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804e78c
_n51_wifi_core_code_fffffff00804e78c:
// 0xfffffff00804e78c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804e790
_n51_wifi_core_code_fffffff00804e790:
// 0xfffffff00804e790: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804e794
_n51_wifi_core_code_fffffff00804e794:
// 0xfffffff00804e794: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804e798
_n51_wifi_core_code_fffffff00804e798:
// 0xfffffff00804e798: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff00804e79c
_n51_wifi_core_code_fffffff00804e79c:
// 0xfffffff00804e79c: ret 
ret 
#include "NativeWiFiProvisionTables.inc"
.section __DATA_CONST,__const
.p2align 3
L_n51_provision_baud:
.quad 230400
.quad L_n51_provision_string_fffffff007253682
.quad 460800
.quad L_n51_provision_string_fffffff007253687
.quad 500000
.quad L_n51_provision_string_fffffff00725368c
.quad 921600
.quad L_n51_provision_string_fffffff007253691
.quad 1152000
.quad L_n51_provision_string_fffffff007253696
.quad 1500000
.quad L_n51_provision_string_fffffff00725369b
.quad 2500000
.quad L_n51_provision_string_fffffff0072536a0
.quad 3000000
.quad L_n51_provision_string_fffffff0072536a5
L_n51_provision_constants:
.byte 0,0,0,0,0,0,66,76,79,66,66,76,79,66,0,0,0,0,0,0,0,0,0,23,242,1,0,0,0,160,64,255,255,255,255,255,255,45,26,12,17,25,255,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,0,0,0,0,1,0,0,0,2,0,0,0,1,0,0,0,0,0,0,0,2,0,0,0,3,0,0,0,1,0,0,0,2,0,0,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,136,19,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,48,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5,0,0,0,1,0,0,0,40,0,0,0,0,0,0,0,47,0,0,0,0,0,0,0,59,0,0,0,16,0,0,0,67,0,0,0,1,0,0,0,71,0,0,0,1,0,0,0,243,0,0,0,2,0,0,0,83,0,0,0,0,0,0,0,51,0,0,0,0,132,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
.section __DATA,__data
.p2align 3
.globl _n51_wifi_core_data_fffffff0088e4a70
_n51_wifi_core_data_fffffff0088e4a70:
.space 40
.globl _n51_wifi_core_data_fffffff00893c198
_n51_wifi_core_data_fffffff00893c198:
.quad 0
.globl _n51_wifi_core_data_fffffff00893c1a0
_n51_wifi_core_data_fffffff00893c1a0:
.quad 0
.globl _n51_wifi_core_data_fffffff00893c1a8
_n51_wifi_core_data_fffffff00893c1a8:
.quad 0
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff0080483b8
.section __TEXT,__cstring,cstring_literals
L_n51_provision_string_fffffff0071af888:
.byte 105,110,105,116,0
L_n51_provision_string_fffffff0071bf382:
.byte 37,115,0
L_n51_provision_string_fffffff0071c49c9:
.byte 37,115,10,0
L_n51_provision_string_fffffff0071c6525:
.byte 73,79,80,108,97,116,102,111,114,109,83,101,114,105,97,108,78,117,109,98,101,114,0
L_n51_provision_string_fffffff0071c68f4:
.byte 48,120,37,48,50,120,44,0
L_n51_provision_string_fffffff0071c692e:
.byte 37,100,0
L_n51_provision_string_fffffff0071c973b:
.byte 0
L_n51_provision_string_fffffff0072010bb:
.byte 108,111,99,97,108,45,109,97,99,45,97,100,100,114,101,115,115,0
L_n51_provision_string_fffffff007203b0a:
.byte 115,101,114,105,97,108,32,98,97,117,100,32,114,97,116,101,0
L_n51_provision_string_fffffff007253586:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,80,114,111,118,105,115,105,111,110,105,110,103,77,97,110,97,103,101,114,0
L_n51_provision_string_fffffff0072535a6:
.byte 119,108,97,110,46,100,101,98,117,103,46,103,101,110,101,114,97,116,101,45,109,97,99,0
L_n51_provision_string_fffffff0072535be:
.byte 37,115,64,37,100,58,32,87,105,108,108,32,103,101,110,101,114,97,116,101,32,77,65,67,32,97,100,100,114,101,115,115,32,105,102,32,110,111,110,101,32,112,114,111,118,105,115,105,111,110,101,100,10,0
L_n51_provision_string_fffffff0072535f4:
.byte 119,108,97,110,46,112,97,110,105,99,46,102,97,99,116,111,114,121,0
L_n51_provision_string_fffffff007253607:
.byte 37,115,64,37,100,58,37,115,58,58,37,115,40,41,58,32,87,105,108,108,32,112,97,110,105,99,32,111,110,32,105,110,105,116,32,102,97,105,108,117,114,101,10,0
L_n51_provision_string_fffffff007253633:
.byte 119,108,97,110,46,100,101,98,117,103,46,115,107,105,112,95,111,108,100,95,114,120,95,99,97,108,0
L_n51_provision_string_fffffff00725364e:
.byte 37,115,64,37,100,58,37,115,58,58,37,115,40,41,58,32,87,105,108,108,32,115,107,105,112,32,111,108,100,32,82,83,83,73,32,82,120,32,99,97,108,105,98,114,97,116,105,111,110,46,10,0
L_n51_provision_string_fffffff007253682:
.byte 48,120,53,101,0
L_n51_provision_string_fffffff007253687:
.byte 48,120,97,102,0
L_n51_provision_string_fffffff00725368c:
.byte 48,120,98,53,0
L_n51_provision_string_fffffff007253691:
.byte 48,120,100,55,0
L_n51_provision_string_fffffff007253696:
.byte 48,120,101,48,0
L_n51_provision_string_fffffff00725369b:
.byte 48,120,101,55,0
L_n51_provision_string_fffffff0072536a0:
.byte 48,120,102,49,0
L_n51_provision_string_fffffff0072536a5:
.byte 48,120,102,52,0
L_n51_provision_string_fffffff0072536aa:
.byte 98,108,117,101,116,111,111,116,104,0
L_n51_provision_string_fffffff0072536b4:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,115,101,116,117,112,32,66,84,32,110,111,116,105,102,105,99,97,116,105,111,110,10,0
L_n51_provision_string_fffffff0072536d9:
.byte 112,114,111,99,101,115,115,0
L_n51_provision_string_fffffff0072536e1:
.byte 37,115,64,37,100,58,32,87,114,111,116,101,32,98,108,117,101,116,111,111,116,104,32,77,97,99,32,65,100,100,114,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_provision_string_fffffff007253720:
.byte 104,97,110,100,108,101,66,108,117,101,116,111,111,116,104,82,101,103,105,115,116,114,97,116,105,111,110,71,97,116,101,100,0
L_n51_provision_string_fffffff007253741:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,119,114,105,116,101,32,98,108,117,101,116,111,111,116,104,32,77,97,99,32,65,100,100,114,10,0
L_n51_provision_string_fffffff00725376c:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,97,116,104,101,114,32,79,84,80,32,112,114,111,118,105,115,105,111,110,105,110,103,32,100,97,116,97,44,32,37,115,10,0
L_n51_provision_string_fffffff00725379f:
.byte 112,114,111,99,101,115,115,80,114,111,118,105,115,105,111,110,101,100,68,97,116,97,0
L_n51_provision_string_fffffff0072537b6:
.byte 37,115,64,37,100,58,32,73,110,118,97,108,105,100,32,112,114,111,118,105,115,105,111,110,105,110,103,32,100,97,116,97,44,32,37,115,10,0
L_n51_provision_string_fffffff0072537dc:
.byte 115,100,105,111,0
L_n51_provision_string_fffffff0072537e1:
.byte 101,116,104,101,114,110,101,116,45,109,97,99,45,97,100,100,114,101,115,115,0
L_n51_provision_string_fffffff0072537f6:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,115,116,111,114,101,32,37,115,32,112,114,111,112,101,114,116,121,10,0
L_n51_provision_string_fffffff00725381a:
.byte 112,111,112,117,108,97,116,101,68,101,118,105,99,101,84,114,101,101,0
L_n51_provision_string_fffffff00725382d:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,80,114,111,118,105,115,105,111,110,105,110,103,58,58,99,104,101,99,107,70,111,114,83,101,114,118,105,99,101,32,115,101,114,118,105,99,101,32,119,97,115,32,110,111,116,32,109,97,116,99,104,101,100,46,32,10,0
L_n51_provision_string_fffffff007253872:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,108,111,99,97,116,101,32,37,115,32,110,111,100,101,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,44,32,99,97,110,39,116,32,115,101,116,32,109,97,99,32,97,100,100,114,101,115,115,10,0
L_n51_provision_string_fffffff0072538b9:
.byte 112,111,112,117,108,97,116,101,77,97,99,65,100,100,114,101,115,115,0
L_n51_provision_string_fffffff0072538cc:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,119,114,105,116,101,32,37,115,32,112,114,111,112,101,114,116,121,32,105,110,32,37,115,10,0
L_n51_provision_string_fffffff0072538f6:
.byte 37,115,64,37,100,58,87,114,111,116,101,32,37,115,32,112,114,111,112,101,114,116,121,32,116,111,32,37,115,32,110,111,100,101,44,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_provision_string_fffffff007253939:
.byte 34,37,115,58,58,37,115,40,41,58,32,85,110,105,116,32,105,115,110,39,116,32,112,114,111,112,101,114,108,121,32,112,114,111,118,105,115,105,111,110,101,100,32,40,110,111,32,87,105,70,105,32,77,65,67,32,65,100,100,114,101,115,115,41,33,92,110,34,64,47,66,117,105,108,100,82,111,111,116,47,76,105,98,114,97,114,121,47,67,97,99,104,101,115,47,99,111,109,46,97,112,112,108,101,46,120,98,115,47,83,111,117,114,99,101,115,47,65,112,112,108,101,66,67,77,87,76,65,78,86,50,47,65,112,112,108,101,66,67,77,87,76,65,78,86,50,45,52,54,53,47,65,112,112,108,101,66,67,77,87,76,65,78,80,114,111,118,105,115,105,111,110,105,110,103,77,97,110,97,103,101,114,46,99,112,112,58,49,53,53,50,0
L_n51_provision_string_fffffff0072539f9:
.byte 118,97,108,105,100,97,116,101,68,97,116,97,0
L_n51_provision_string_fffffff007253a06:
.byte 37,115,64,37,100,58,32,69,114,114,111,114,44,32,117,110,97,98,108,101,32,116,111,32,111,98,116,97,105,110,32,77,65,67,32,97,100,100,114,101,115,115,44,32,99,97,110,39,116,32,112,114,111,99,101,101,100,32,97,110,121,32,102,117,114,116,104,101,114,10,0
L_n51_provision_string_fffffff007253a4d:
.byte 37,115,64,37,100,58,32,78,111,32,80,114,111,118,105,115,105,111,110,101,100,32,87,105,70,105,32,77,97,99,32,97,100,100,114,101,115,115,44,32,103,101,110,101,114,97,116,105,110,103,32,97,100,100,114,101,115,115,58,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,46,10,0
L_n51_provision_string_fffffff007253aa9:
.byte 103,101,110,101,114,97,116,101,68,97,116,97,0
L_n51_provision_string_fffffff007253ab6:
.byte 37,115,64,37,100,58,71,101,110,101,114,97,116,105,110,103,32,97,32,66,84,32,97,100,100,114,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_provision_string_fffffff007253af0:
.byte 37,115,64,37,100,58,32,87,65,82,78,73,78,71,44,32,87,105,102,105,32,39,115,101,114,105,97,108,32,98,97,117,100,32,114,97,116,101,39,32,100,111,101,115,32,110,111,116,32,101,120,105,115,116,32,105,110,32,116,104,101,32,100,101,118,105,99,101,32,116,114,101,101,10,0
L_n51_provision_string_fffffff007253b3b:
.byte 103,97,116,104,101,114,68,101,118,105,99,101,84,114,101,101,68,97,116,97,0
L_n51_provision_string_fffffff007253b50:
.byte 37,115,64,37,100,58,87,105,70,105,32,39,115,101,114,105,97,108,32,98,97,117,100,32,114,97,116,101,39,32,105,115,32,105,110,118,97,108,105,100,33,10,32,0
L_n51_provision_string_fffffff007253b7c:
.byte 37,115,64,37,100,58,32,87,105,70,105,32,39,115,101,114,105,97,108,32,98,97,117,100,32,114,97,116,101,39,32,105,115,32,116,104,101,32,119,114,111,110,103,32,115,105,122,101,33,10,0
L_n51_provision_string_fffffff007253baf:
.byte 37,115,64,37,100,58,32,87,65,82,78,73,78,71,44,32,87,105,102,105,32,39,108,111,99,97,108,45,109,97,99,45,97,100,100,114,101,115,115,39,32,100,111,101,115,32,110,111,116,32,101,120,105,115,116,32,105,110,32,116,104,101,32,100,101,118,105,99,101,32,116,114,101,101,10,0
L_n51_provision_string_fffffff007253bfb:
.byte 37,115,64,37,100,58,87,105,70,105,32,77,97,99,32,65,100,100,114,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_provision_string_fffffff007253c3e:
.byte 37,115,64,37,100,58,87,105,70,105,32,39,108,111,99,97,108,45,109,97,99,45,97,100,100,114,101,115,115,39,32,105,115,32,105,110,118,97,108,105,100,33,10,32,0
L_n51_provision_string_fffffff007253c6b:
.byte 37,115,64,37,100,58,32,87,105,70,105,32,39,108,111,99,97,108,45,109,97,99,45,97,100,100,114,101,115,115,39,32,105,115,32,116,104,101,32,119,114,111,110,103,32,115,105,122,101,33,10,0
L_n51_provision_string_fffffff007253c9f:
.byte 116,120,45,99,97,108,105,98,114,97,116,105,111,110,45,50,46,52,0
L_n51_provision_string_fffffff007253cb2:
.byte 116,120,45,99,97,108,105,98,114,97,116,105,111,110,0
L_n51_provision_string_fffffff007253cc1:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,50,46,52,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,32,10,0
L_n51_provision_string_fffffff007253cf8:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,50,46,52,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007253d2f:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,50,46,52,71,72,122,32,77,73,77,79,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,0
L_n51_provision_string_fffffff007253d69:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,50,46,52,71,72,122,32,77,73,77,79,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007253da5:
.byte 37,115,64,37,100,58,50,46,52,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,32,104,97,115,32,119,114,111,110,103,32,108,101,110,103,116,104,32,37,100,46,10,0
L_n51_provision_string_fffffff007253de8:
.byte 37,115,64,37,100,58,78,111,32,39,116,120,45,99,97,108,105,98,114,97,116,105,111,110,45,50,46,52,39,32,112,114,111,112,101,114,116,121,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007253e20:
.byte 116,120,45,99,97,108,105,98,114,97,116,105,111,110,45,53,46,48,0
L_n51_provision_string_fffffff007253e33:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,53,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,32,10,0
L_n51_provision_string_fffffff007253e68:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,53,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007253e9d:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,53,71,72,122,32,77,73,77,79,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,0
L_n51_provision_string_fffffff007253ed5:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,53,71,72,122,32,77,73,77,79,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007253f0f:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,53,71,72,122,32,77,73,77,79,32,99,97,108,105,98,114,97,116,105,111,110,32,119,105,116,104,32,88,32,66,97,110,100,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,0
L_n51_provision_string_fffffff007253f53:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,53,71,72,122,32,77,73,77,79,32,119,105,116,104,32,88,32,66,97,110,100,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007253f99:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,53,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,119,105,116,104,32,88,32,66,97,110,100,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,0
L_n51_provision_string_fffffff007253fd8:
.byte 37,115,64,37,100,58,53,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,32,104,97,115,32,119,114,111,110,103,32,108,101,110,103,116,104,32,37,100,46,10,0
L_n51_provision_string_fffffff007254019:
.byte 37,115,64,37,100,58,78,111,32,39,116,120,45,99,97,108,105,98,114,97,116,105,111,110,45,53,46,48,39,32,112,114,111,112,101,114,116,121,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007254051:
.byte 114,120,45,99,97,108,105,98,114,97,116,105,111,110,45,50,46,52,0
L_n51_provision_string_fffffff007254064:
.byte 114,120,45,99,97,108,105,98,114,97,116,105,111,110,0
L_n51_provision_string_fffffff007254073:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,82,83,83,73,32,82,120,32,50,46,52,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,32,10,0
L_n51_provision_string_fffffff0072540b2:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,82,83,83,73,32,82,120,32,50,46,52,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff0072540f1:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,82,83,83,73,32,82,120,32,50,46,52,71,72,122,32,77,73,77,79,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,32,10,0
L_n51_provision_string_fffffff007254135:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,82,83,83,73,32,82,120,32,50,46,52,71,72,122,32,77,73,77,79,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007254179:
.byte 82,83,83,73,32,82,120,32,50,46,52,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,0
L_n51_provision_string_fffffff007254199:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,114,120,45,99,97,108,105,98,114,97,116,105,111,110,45,50,46,52,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff0072541cb:
.byte 37,115,64,37,100,58,82,83,83,73,32,82,120,32,50,46,52,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,32,104,97,115,32,119,114,111,110,103,32,108,101,110,103,116,104,32,37,100,46,10,0
L_n51_provision_string_fffffff007254216:
.byte 37,115,64,37,100,58,78,111,32,39,114,120,45,99,97,108,105,98,114,97,116,105,111,110,39,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007254241:
.byte 114,120,45,99,97,108,105,98,114,97,116,105,111,110,45,53,46,48,0
L_n51_provision_string_fffffff007254254:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,82,83,83,73,32,82,120,32,53,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,32,10,0
L_n51_provision_string_fffffff007254291:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,82,83,83,73,32,82,120,32,53,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff0072542ce:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,82,83,83,73,32,82,120,32,53,71,72,122,32,77,73,77,79,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,32,10,0
L_n51_provision_string_fffffff007254310:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,82,83,83,73,32,82,120,32,53,71,72,122,32,77,73,77,79,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007254352:
.byte 82,83,83,73,32,82,120,32,53,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,0
L_n51_provision_string_fffffff007254370:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,114,120,45,99,97,108,105,98,114,97,116,105,111,110,45,53,46,48,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff0072543a2:
.byte 37,115,64,37,100,58,82,83,83,73,32,82,120,32,53,71,72,122,32,99,97,108,105,98,114,97,116,105,111,110,32,100,97,116,97,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,32,104,97,115,32,119,114,111,110,103,32,108,101,110,103,116,104,32,37,100,46,10,0
L_n51_provision_string_fffffff0072543eb:
.byte 37,115,64,37,100,58,78,111,32,39,114,120,45,99,97,108,105,98,114,97,116,105,111,110,45,53,46,48,39,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff00725441a:
.byte 114,120,45,99,97,108,105,98,114,97,116,105,111,110,45,116,101,109,112,0
L_n51_provision_string_fffffff00725442e:
.byte 37,115,64,37,100,58,32,70,111,117,110,100,32,114,120,32,99,97,108,105,98,114,97,116,105,111,110,32,116,101,109,112,101,114,97,116,117,114,101,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,58,32,10,0
L_n51_provision_string_fffffff007254468:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,82,120,32,67,97,108,105,98,114,97,116,105,111,110,32,116,101,109,112,101,114,97,116,117,114,101,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff0072544a2:
.byte 37,115,64,37,100,58,82,120,32,99,97,108,105,98,114,97,116,105,111,110,32,116,101,114,109,112,101,114,97,116,117,114,101,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,32,104,97,115,32,119,114,111,110,103,32,108,101,110,103,116,104,32,37,100,46,10,0
L_n51_provision_string_fffffff0072544e9:
.byte 37,115,64,37,100,58,78,111,32,39,114,120,45,99,97,108,105,98,114,97,116,105,111,110,45,116,101,109,112,39,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff007254519:
.byte 102,114,101,113,45,103,114,111,117,112,45,50,103,45,99,97,108,105,98,114,97,116,105,111,110,0
L_n51_provision_string_fffffff007254533:
.byte 37,115,64,37,100,58,73,110,118,97,108,105,100,32,102,114,101,113,45,103,114,111,117,112,45,50,103,45,99,97,108,105,98,114,97,116,105,111,110,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff00725456c:
.byte 103,97,116,104,101,114,82,120,70,114,101,113,71,114,111,117,112,50,71,0
L_n51_provision_string_fffffff007254580:
.byte 37,115,64,37,100,58,102,114,101,113,45,103,114,111,117,112,45,50,103,45,99,97,108,105,98,114,97,116,105,111,110,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,32,104,97,115,32,119,114,111,110,103,32,108,101,110,103,116,104,32,37,100,46,10,0
L_n51_provision_string_fffffff0072545c5:
.byte 37,115,64,37,100,58,78,111,32,39,102,114,101,113,45,103,114,111,117,112,45,50,103,45,99,97,108,105,98,114,97,116,105,111,110,39,32,105,110,32,100,101,118,105,99,101,32,116,114,101,101,46,10,0
L_n51_provision_string_fffffff0072545fb:
.byte 37,115,64,37,100,58,32,70,117,110,99,116,105,111,110,32,69,120,116,101,110,115,105,111,110,32,48,120,37,48,50,88,44,32,115,105,122,101,32,37,117,46,10,0
L_n51_provision_string_fffffff007254627:
.byte 112,97,114,115,101,79,84,80,84,117,112,108,101,0
L_n51_provision_string_fffffff007254635:
.byte 37,115,64,37,100,58,32,66,67,79,77,32,80,114,105,118,97,116,101,32,48,120,37,48,50,88,44,32,115,105,122,101,32,37,117,46,10,0
L_n51_provision_string_fffffff00725465b:
.byte 37,115,64,37,100,58,32,83,107,105,112,112,105,110,103,32,67,73,83,32,84,117,112,108,101,32,48,120,37,48,50,88,44,32,115,105,122,101,32,37,117,10,0
L_n51_provision_string_fffffff007254686:
.byte 37,115,64,37,100,58,32,64,37,117,32,45,32,69,114,114,111,114,33,32,78,111,32,115,112,97,99,101,32,102,111,114,32,115,117,98,116,97,103,46,10,0
L_n51_provision_string_fffffff0072546b0:
.byte 112,97,114,115,101,66,67,79,77,80,114,105,118,97,116,101,84,117,112,108,101,0
L_n51_provision_string_fffffff0072546c6:
.byte 37,115,64,37,100,58,64,37,117,32,45,32,65,112,112,108,101,32,80,114,105,118,97,116,101,32,67,73,83,32,48,120,37,48,50,88,44,32,115,105,122,101,32,37,108,108,117,46,10,0
L_n51_provision_string_fffffff0072546f8:
.byte 37,115,64,37,100,58,64,37,117,32,45,32,83,107,105,112,112,105,110,103,32,66,67,79,77,32,112,114,105,118,97,116,101,32,116,117,112,108,101,44,32,115,117,98,116,97,103,32,48,120,37,48,50,88,32,98,111,100,121,32,115,105,122,101,32,37,108,108,117,10,0
L_n51_provision_string_fffffff00725473f:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,78,117,108,108,32,84,117,112,108,101,32,48,120,37,48,50,88,46,10,0
L_n51_provision_string_fffffff007254762:
.byte 112,97,114,115,101,65,112,112,108,101,80,114,105,118,97,116,101,67,73,83,0
L_n51_provision_string_fffffff007254777:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,69,110,100,32,111,102,32,65,112,112,108,101,32,80,114,105,118,97,116,101,32,67,73,83,32,48,120,37,48,50,88,46,10,0
L_n51_provision_string_fffffff0072547a8:
.byte 37,115,64,37,100,58,32,64,37,108,117,32,45,32,69,114,114,111,114,33,32,78,111,32,115,112,97,99,101,32,102,111,114,32,108,111,110,103,32,108,105,110,107,32,111,102,32,48,120,37,48,50,88,32,40,110,101,101,100,101,100,32,37,117,44,32,114,101,109,97,105,110,105,110,103,32,37,108,117,41,46,10,0
L_n51_provision_string_fffffff0072547fb:
.byte 37,115,64,37,100,58,32,64,37,108,117,32,45,32,69,114,114,111,114,33,32,78,111,32,115,112,97,99,101,32,102,111,114,32,115,104,111,114,116,32,108,105,110,107,32,111,102,32,48,120,37,48,50,88,32,40,110,101,101,100,101,100,32,37,117,44,32,114,101,109,97,105,110,105,110,103,32,37,108,117,41,46,10,0
L_n51_provision_string_fffffff00725484f:
.byte 37,115,64,37,100,58,32,64,37,108,117,32,45,32,69,114,114,111,114,33,32,78,111,32,115,112,97,99,101,32,102,111,114,32,98,111,100,121,32,111,102,32,48,120,37,48,50,88,32,40,110,101,101,100,101,100,32,37,108,108,117,44,32,114,101,109,97,105,110,105,110,103,32,37,108,117,41,46,10,0
L_n51_provision_string_fffffff00725489f:
.byte 37,115,64,37,100,58,32,37,108,117,32,45,32,69,114,114,111,114,33,32,83,101,114,105,97,108,32,110,117,109,98,101,114,32,48,120,37,48,50,120,32,110,101,101,100,101,100,32,37,108,117,32,98,121,116,101,115,44,32,98,117,116,32,103,111,116,32,37,100,32,98,121,116,101,46,10,0
L_n51_provision_string_fffffff0072548ec:
.byte 37,115,64,37,100,58,32,64,37,108,117,32,45,32,77,111,100,117,108,101,32,83,101,114,105,97,108,32,110,117,109,98,101,114,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,58,44,32,116,117,112,108,101,76,105,110,107,32,37,100,10,0
L_n51_provision_string_fffffff00725492f:
.byte 37,115,64,37,100,58,78,111,32,109,101,109,111,114,121,33,33,10,0
L_n51_provision_string_fffffff007254942:
.byte 119,105,102,105,45,109,111,100,117,108,101,45,115,110,0
L_n51_provision_string_fffffff007254951:
.byte 37,115,64,37,100,58,32,64,37,108,117,32,45,32,69,114,114,111,114,44,32,105,110,118,97,108,105,100,32,87,105,70,105,32,77,65,67,32,116,117,112,108,101,32,48,120,37,48,50,88,32,40,115,105,122,101,32,37,117,44,32,101,120,112,101,99,116,101,100,32,37,117,41,10,0
L_n51_provision_string_fffffff00725499c:
.byte 37,115,64,37,100,58,64,37,108,117,32,45,32,87,105,70,105,32,77,65,67,32,65,100,100,114,101,115,115,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,58,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_provision_string_fffffff0072549ea:
.byte 37,115,64,37,100,58,32,64,37,108,117,32,45,32,87,97,114,110,105,110,103,44,32,105,110,118,97,108,105,100,32,87,105,70,105,32,77,65,67,32,100,97,116,97,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,10,0
L_n51_provision_string_fffffff007254a28:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,69,114,114,111,114,44,32,105,110,118,97,108,105,100,32,66,84,32,77,65,67,32,116,117,112,108,101,32,48,120,37,48,50,88,32,40,115,105,122,101,32,37,117,44,32,101,120,112,101,99,116,101,100,32,37,117,41,10,0
L_n51_provision_string_fffffff007254a72:
.byte 37,115,64,37,100,58,64,37,108,108,117,32,45,32,66,84,32,77,65,67,32,65,100,100,114,101,115,115,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,58,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_provision_string_fffffff007254abf:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,87,97,114,110,105,110,103,44,32,105,110,118,97,108,105,100,32,66,84,32,77,65,67,32,100,97,116,97,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,10,0
L_n51_provision_string_fffffff007254afc:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,69,114,114,111,114,44,32,105,110,118,97,108,105,100,32,69,116,104,101,114,110,101,116,32,77,65,67,32,116,117,112,108,101,32,48,120,37,48,50,88,32,40,115,105,122,101,32,37,117,44,32,101,120,112,101,99,116,101,100,32,37,117,41,10,0
L_n51_provision_string_fffffff007254b4c:
.byte 37,115,64,37,100,58,64,37,108,108,117,32,45,32,69,116,104,101,114,110,101,116,32,77,65,67,32,65,100,100,114,101,115,115,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,58,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_provision_string_fffffff007254b9f:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,87,97,114,110,105,110,103,44,32,105,110,118,97,108,105,100,32,69,116,104,101,114,110,101,116,32,77,65,67,32,100,97,116,97,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,10,0
L_n51_provision_string_fffffff007254be2:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,73,110,118,97,108,105,100,32,50,46,52,32,71,72,122,32,87,105,70,105,32,67,97,108,32,116,117,112,108,101,32,48,120,37,48,50,88,32,40,115,105,122,101,32,37,117,44,32,101,120,112,101,99,116,101,100,32,37,108,117,32,111,114,32,37,108,117,41,10,0
L_n51_provision_string_fffffff007254c37:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,50,46,52,32,71,72,122,32,87,105,70,105,32,67,97,108,105,98,114,97,116,105,111,110,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,58,0
L_n51_provision_string_fffffff007254c70:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,73,110,118,97,108,105,100,32,50,46,52,32,71,72,122,32,67,97,108,32,100,97,116,97,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,10,0
L_n51_provision_string_fffffff007254ca9:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,51,46,54,32,71,72,122,32,87,105,70,105,32,67,97,108,105,98,114,97,116,105,111,110,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,58,0
L_n51_provision_string_fffffff007254ce2:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,73,110,118,97,108,105,100,32,53,46,56,32,71,72,122,32,87,105,70,105,32,67,97,108,32,116,117,112,108,101,32,48,120,37,48,50,88,32,40,115,105,122,101,32,37,117,44,32,101,120,112,101,99,116,101,100,32,37,108,117,32,111,114,32,37,108,117,41,10,0
L_n51_provision_string_fffffff007254d37:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,53,46,56,32,71,72,122,32,87,105,70,105,32,67,97,108,105,98,114,97,116,105,111,110,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,58,0
L_n51_provision_string_fffffff007254d70:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,73,110,118,97,108,105,100,32,53,46,56,32,71,72,122,32,67,97,108,32,100,97,116,97,32,105,110,32,116,117,112,108,101,32,48,120,37,48,50,88,10,0
L_n51_provision_string_fffffff007254da9:
.byte 37,115,64,37,100,58,32,64,37,108,108,117,32,45,32,83,107,105,112,112,105,110,103,32,116,117,112,108,101,32,48,120,37,48,50,88,44,32,115,105,122,101,32,37,108,108,117,10,0
L_n51_provision_string_fffffff007254dda:
.byte 37,115,64,37,100,58,32,69,114,114,111,114,33,32,78,111,32,115,112,97,99,101,32,102,111,114,32,70,117,110,99,69,32,116,121,112,101,46,10,0
L_n51_provision_string_fffffff007254e02:
.byte 112,97,114,115,101,70,117,110,99,116,105,111,110,69,120,116,101,110,115,105,111,110,0
L_n51_provision_string_fffffff007254e19:
.byte 37,115,64,37,100,58,32,69,114,114,111,114,44,32,105,110,118,97,108,105,100,32,76,65,78,95,78,73,68,32,48,120,37,48,50,88,32,105,110,32,70,117,110,99,69,32,40,115,105,122,101,32,37,108,108,117,44,32,101,120,112,101,99,116,101,100,32,37,108,117,41,10,0
L_n51_provision_string_fffffff007254e62:
.byte 37,115,64,37,100,58,87,105,70,105,32,77,65,67,32,65,100,100,114,101,115,115,32,105,110,32,70,117,110,99,69,32,76,65,78,95,78,73,68,32,48,120,37,48,50,88,58,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_provision_string_fffffff007254eb1:
.byte 37,115,64,37,100,58,87,97,114,110,105,110,103,44,32,105,110,118,97,108,105,100,32,87,105,70,105,32,77,65,67,32,100,97,116,97,32,105,110,32,70,117,110,99,69,32,76,65,78,95,78,73,68,32,48,120,37,48,50,88,10,0
L_n51_provision_string_fffffff007254eef:
.byte 37,115,64,37,100,58,32,83,107,105,112,112,105,110,103,32,70,117,110,99,69,32,116,121,112,101,32,48,120,37,48,50,88,44,32,115,105,122,101,32,37,108,108,117,10,0
L_n51_provision_string_fffffff007254f1d:
.byte 37,115,61,48,120,37,48,52,120,0
L_n51_provision_string_fffffff007254f27:
.byte 37,115,64,37,100,58,37,115,32,110,117,109,80,114,105,110,116,101,100,32,37,100,44,32,118,97,114,115,83,112,97,99,101,82,101,109,97,105,110,105,110,103,32,37,108,100,10,0
L_n51_provision_string_fffffff007254f57:
.byte 97,100,100,83,73,110,116,49,54,86,97,108,84,111,73,109,97,103,101,0
L_n51_provision_string_fffffff007254f6b:
.byte 37,115,64,37,100,58,83,101,116,116,105,110,103,32,110,118,114,97,109,32,112,97,114,97,109,101,116,101,114,32,37,115,10,0
L_n51_provision_string_fffffff007254f8d:
.byte 37,115,61,37,115,0
L_n51_provision_string_fffffff007254f93:
.byte 97,100,100,83,116,114,105,110,103,86,97,108,84,111,73,109,97,103,101,0
L_n51_provision_string_fffffff007254fa7:
.byte 119,108,97,110,46,104,53,98,97,117,100,0
L_n51_provision_string_fffffff007254fb3:
.byte 98,97,117,100,100,105,118,0
L_n51_provision_string_fffffff007254fbb:
.byte 37,100,44,37,100,44,37,100,0
L_n51_provision_string_fffffff007254fc4:
.byte 112,97,50,103,97,48,0
L_n51_provision_string_fffffff007254fcb:
.byte 112,97,48,98,48,0
L_n51_provision_string_fffffff007254fd1:
.byte 112,97,48,98,49,0
L_n51_provision_string_fffffff007254fd7:
.byte 112,97,48,98,50,0
L_n51_provision_string_fffffff007254fdd:
.byte 112,97,49,108,111,98,48,0
L_n51_provision_string_fffffff007254fe5:
.byte 112,97,49,108,111,98,49,0
L_n51_provision_string_fffffff007254fed:
.byte 112,97,49,108,111,98,50,0
L_n51_provision_string_fffffff007254ff5:
.byte 112,97,49,98,48,0
L_n51_provision_string_fffffff007254ffb:
.byte 112,97,49,98,49,0
L_n51_provision_string_fffffff007255001:
.byte 112,97,49,98,50,0
L_n51_provision_string_fffffff007255007:
.byte 112,97,49,104,105,98,48,0
L_n51_provision_string_fffffff00725500f:
.byte 112,97,49,104,105,98,49,0
L_n51_provision_string_fffffff007255017:
.byte 112,97,49,104,105,98,50,0
L_n51_provision_string_fffffff00725501f:
.byte 112,97,50,103,97,49,0
L_n51_provision_string_fffffff007255026:
.byte 112,97,50,103,119,49,97,48,0
L_n51_provision_string_fffffff00725502f:
.byte 112,97,50,103,119,50,97,48,0
L_n51_provision_string_fffffff007255038:
.byte 112,97,50,103,119,48,97,48,0
L_n51_provision_string_fffffff007255041:
.byte 112,97,50,103,119,49,97,49,0
L_n51_provision_string_fffffff00725504a:
.byte 112,97,50,103,119,50,97,49,0
L_n51_provision_string_fffffff007255053:
.byte 112,97,50,103,119,48,97,49,0
L_n51_provision_string_fffffff00725505c:
.byte 112,97,53,103,108,119,49,97,48,0
L_n51_provision_string_fffffff007255066:
.byte 112,97,53,103,108,119,50,97,48,0
L_n51_provision_string_fffffff007255070:
.byte 112,97,53,103,108,119,48,97,48,0
L_n51_provision_string_fffffff00725507a:
.byte 112,97,53,103,119,49,97,48,0
L_n51_provision_string_fffffff007255083:
.byte 112,97,53,103,119,50,97,48,0
L_n51_provision_string_fffffff00725508c:
.byte 112,97,53,103,119,48,97,48,0
L_n51_provision_string_fffffff007255095:
.byte 112,97,53,103,104,119,49,97,48,0
L_n51_provision_string_fffffff00725509f:
.byte 112,97,53,103,104,119,50,97,48,0
L_n51_provision_string_fffffff0072550a9:
.byte 112,97,53,103,104,119,48,97,48,0
L_n51_provision_string_fffffff0072550b3:
.byte 112,97,53,103,108,119,49,97,49,0
L_n51_provision_string_fffffff0072550bd:
.byte 112,97,53,103,108,119,50,97,49,0
L_n51_provision_string_fffffff0072550c7:
.byte 112,97,53,103,108,119,48,97,49,0
L_n51_provision_string_fffffff0072550d1:
.byte 112,97,53,103,119,49,97,49,0
L_n51_provision_string_fffffff0072550da:
.byte 112,97,53,103,119,50,97,49,0
L_n51_provision_string_fffffff0072550e3:
.byte 112,97,53,103,119,48,97,49,0
L_n51_provision_string_fffffff0072550ec:
.byte 112,97,53,103,104,119,49,97,49,0
L_n51_provision_string_fffffff0072550f6:
.byte 112,97,53,103,104,119,50,97,49,0
L_n51_provision_string_fffffff007255100:
.byte 112,97,53,103,104,119,48,97,49,0
L_n51_provision_string_fffffff00725510a:
.byte 37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,0
L_n51_provision_string_fffffff00725512e:
.byte 112,97,53,103,97,48,0
L_n51_provision_string_fffffff007255135:
.byte 112,97,53,103,97,49,0
L_n51_provision_string_fffffff00725513c:
.byte 37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,0
L_n51_provision_string_fffffff007255157:
.byte 114,115,115,105,95,103,97,105,110,95,100,101,108,116,97,95,50,103,0
L_n51_provision_string_fffffff00725516a:
.byte 114,115,115,105,95,103,97,105,110,95,100,101,108,116,97,95,50,103,104,0
L_n51_provision_string_fffffff00725517e:
.byte 114,115,115,105,95,103,97,105,110,95,100,101,108,116,97,95,50,103,104,104,0
L_n51_provision_string_fffffff007255193:
.byte 37,100,44,37,100,44,37,100,44,37,100,0
L_n51_provision_string_fffffff00725519f:
.byte 114,115,115,105,95,103,97,105,110,95,100,101,108,116,97,95,53,103,108,0
L_n51_provision_string_fffffff0072551b3:
.byte 114,115,115,105,95,103,97,105,110,95,100,101,108,116,97,95,53,103,109,108,0
L_n51_provision_string_fffffff0072551c8:
.byte 114,115,115,105,95,103,97,105,110,95,100,101,108,116,97,95,53,103,109,117,0
L_n51_provision_string_fffffff0072551dd:
.byte 114,115,115,105,95,103,97,105,110,95,100,101,108,116,97,95,53,103,104,0
L_n51_provision_string_fffffff0072551f1:
.byte 37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,0
L_n51_provision_string_fffffff007255227:
.byte 37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,44,37,100,0
L_n51_provision_string_fffffff00725523f:
.byte 103,97,105,110,95,99,97,108,95,116,101,109,112,0
L_n51_provision_string_fffffff00725524d:
.byte 114,115,115,105,95,99,97,108,95,102,114,101,113,95,103,114,112,95,50,103,0
L_n51_provision_string_fffffff007255262:
.byte 114,115,115,105,95,100,101,108,116,97,95,50,103,98,48,0
L_n51_provision_string_fffffff007255272:
.byte 114,115,115,105,95,100,101,108,116,97,95,50,103,98,49,0
L_n51_provision_string_fffffff007255282:
.byte 114,115,115,105,95,100,101,108,116,97,95,50,103,98,50,0
L_n51_provision_string_fffffff007255292:
.byte 114,115,115,105,95,100,101,108,116,97,95,50,103,98,51,0
L_n51_provision_string_fffffff0072552a2:
.byte 114,115,115,105,95,100,101,108,116,97,95,50,103,98,52,0
L_n51_provision_string_fffffff0072552b2:
.byte 114,115,115,105,95,100,101,108,116,97,95,53,103,108,0
L_n51_provision_string_fffffff0072552c1:
.byte 114,115,115,105,95,100,101,108,116,97,95,53,103,109,108,0
L_n51_provision_string_fffffff0072552d1:
.byte 114,115,115,105,95,100,101,108,116,97,95,53,103,109,117,0
L_n51_provision_string_fffffff0072552e1:
.byte 114,115,115,105,95,100,101,108,116,97,95,53,103,104,0
L_n51_provision_string_fffffff0072552f0:
.byte 37,115,64,37,100,58,69,114,114,111,114,44,32,116,104,101,32,116,111,116,97,108,32,108,101,110,103,116,104,32,111,102,32,118,97,114,115,32,100,97,116,97,32,40,37,108,108,117,41,32,105,115,32,108,111,110,103,101,114,32,116,104,97,110,32,116,104,101,32,109,97,120,32,115,117,112,112,111,114,116,101,100,32,40,37,108,108,117,41,10,0
L_n51_provision_string_fffffff00725534b:
.byte 103,101,110,101,114,97,116,101,80,114,111,118,105,115,105,111,110,101,100,78,86,82,65,77,80,97,114,97,109,101,116,101,114,115,0
L_n51_provision_string_fffffff00725536e:
.byte 109,97,99,97,100,100,114,61,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,0
L_n51_provision_string_fffffff007255394:
.byte 37,115,64,37,100,58,32,69,114,114,111,114,44,32,99,97,110,39,116,32,102,105,116,32,77,65,67,32,65,100,100,114,101,115,115,32,105,110,116,111,32,118,97,114,115,32,40,112,114,105,110,116,101,100,32,37,100,41,10,0
L_n51_provision_string_fffffff0072553d0:
.byte 37,115,64,37,100,58,32,73,110,118,97,108,105,100,32,98,117,102,102,101,114,32,97,100,100,114,101,115,115,32,102,111,114,32,110,118,114,97,109,32,102,105,108,101,32,99,111,112,121,10,0
L_n51_provision_string_fffffff007255403:
.byte 37,100,44,0
L_n51_provision_string_fffffff007255407:
.byte 37,115,64,37,100,58,76,101,97,100,105,110,103,32,119,104,105,116,101,115,112,97,99,101,32,105,110,32,118,97,114,115,32,64,32,37,108,117,33,10,0
L_n51_provision_string_fffffff007255430:
.byte 99,104,101,99,107,78,111,114,109,97,108,105,122,101,100,78,86,82,65,77,0
L_n51_provision_string_fffffff007255445:
.byte 37,115,64,37,100,58,82,101,112,101,97,116,101,100,32,119,104,105,116,101,115,112,97,99,101,32,105,110,32,118,97,114,115,32,64,32,37,108,117,33,10,0
L_n51_provision_string_fffffff00725546f:
.byte 37,115,64,37,100,58,70,111,117,110,100,32,69,79,76,32,105,110,32,118,97,114,115,32,64,32,37,108,117,33,10,0
L_n51_provision_string_fffffff00725548f:
.byte 37,115,64,37,100,58,69,110,100,105,110,103,32,98,121,116,101,32,37,99,32,37,99,32,105,115,110,39,116,32,97,32,115,101,112,97,114,97,116,111,114,46,46,46,32,10,0
L_n51_provision_string_fffffff00725f9ee:
.byte 70,105,108,101,115,68,66,0
L_n51_provision_string_fffffff00725fa50:
.byte 37,115,58,58,37,115,40,41,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,100,101,98,117,103,32,108,111,103,103,101,114,10,0
L_n51_provision_string_fffffff00725fbfb:
.byte 119,108,97,110,0
