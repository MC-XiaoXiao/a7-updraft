/* Apple Inc. N51 16H88 Core support-class virtual control and state-machine bodies. */
/* Reviewed native parent prefixes; unresolved helpers and global initializers stay external. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007fe50e8
_n51_wifi_core_code_fffffff007fe50e8:
// 0xfffffff007fe50e8: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007fe50ec
_n51_wifi_core_code_fffffff007fe50ec:
// 0xfffffff007fe50ec: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe50f0
_n51_wifi_core_code_fffffff007fe50f0:
// 0xfffffff007fe50f0: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fe50f4
_n51_wifi_core_code_fffffff007fe50f4:
// 0xfffffff007fe50f4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fe50f8
_n51_wifi_core_code_fffffff007fe50f8:
// 0xfffffff007fe50f8: bl #0xfffffff007fe5210
bl _n51_wifi_core_code_fffffff007fe5210
.globl _n51_wifi_core_code_fffffff007fe50fc
_n51_wifi_core_code_fffffff007fe50fc:
// 0xfffffff007fe50fc: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff007fe5100
_n51_wifi_core_code_fffffff007fe5100:
// 0xfffffff007fe5100: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fe5104
_n51_wifi_core_code_fffffff007fe5104:
// 0xfffffff007fe5104: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff007fe5108
_n51_wifi_core_code_fffffff007fe5108:
// 0xfffffff007fe5108: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe510c
_n51_wifi_core_code_fffffff007fe510c:
// 0xfffffff007fe510c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fe5110
_n51_wifi_core_code_fffffff007fe5110:
// 0xfffffff007fe5110: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fe5114
_n51_wifi_core_code_fffffff007fe5114:
// 0xfffffff007fe5114: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fe5118
_n51_wifi_core_code_fffffff007fe5118:
// 0xfffffff007fe5118: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe511c
_n51_wifi_core_code_fffffff007fe511c:
// 0xfffffff007fe511c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe5120
_n51_wifi_core_code_fffffff007fe5120:
// 0xfffffff007fe5120: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fe5124
_n51_wifi_core_code_fffffff007fe5124:
// 0xfffffff007fe5124: br x1
br x1
.globl _n51_wifi_core_code_fffffff007fe5128
_n51_wifi_core_code_fffffff007fe5128:
// 0xfffffff007fe5128: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fe512c
_n51_wifi_core_code_fffffff007fe512c:
// 0xfffffff007fe512c: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe5130
_n51_wifi_core_code_fffffff007fe5130:
// 0xfffffff007fe5130: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fe5134
_n51_wifi_core_code_fffffff007fe5134:
// 0xfffffff007fe5134: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff007fe5138
_n51_wifi_core_code_fffffff007fe5138:
// 0xfffffff007fe5138: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007fe513c
_n51_wifi_core_code_fffffff007fe513c:
// 0xfffffff007fe513c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fe5140
_n51_wifi_core_code_fffffff007fe5140:
// 0xfffffff007fe5140: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fe5144
_n51_wifi_core_code_fffffff007fe5144:
// 0xfffffff007fe5144: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fe5148
_n51_wifi_core_code_fffffff007fe5148:
// 0xfffffff007fe5148: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fe514c
_n51_wifi_core_code_fffffff007fe514c:
// 0xfffffff007fe514c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe5150
_n51_wifi_core_code_fffffff007fe5150:
// 0xfffffff007fe5150: tbz w0, #0, #0xfffffff007fe51a4
tbz w0, #0, _n51_wifi_core_code_fffffff007fe51a4
.globl _n51_wifi_core_code_fffffff007fe5154
_n51_wifi_core_code_fffffff007fe5154:
// 0xfffffff007fe5154: str x20, [x19, #0x10]
str x20, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff007fe5158
_n51_wifi_core_code_fffffff007fe5158:
// 0xfffffff007fe5158: cbz x20, #0xfffffff007fe51d0
cbz x20, _n51_wifi_core_code_fffffff007fe51d0
.globl _n51_wifi_core_code_fffffff007fe515c
_n51_wifi_core_code_fffffff007fe515c:
// 0xfffffff007fe515c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007fe5160
_n51_wifi_core_code_fffffff007fe5160:
// 0xfffffff007fe5160: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007fe5164
_n51_wifi_core_code_fffffff007fe5164:
// 0xfffffff007fe5164: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe5168
_n51_wifi_core_code_fffffff007fe5168:
// 0xfffffff007fe5168: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe516c
_n51_wifi_core_code_fffffff007fe516c:
// 0xfffffff007fe516c: add x0, x19, #0x18
add x0, x19, #0x18
.globl _n51_wifi_core_code_fffffff007fe5170
_n51_wifi_core_code_fffffff007fe5170:
// 0xfffffff007fe5170: mov w2, #0x28
mov w2, #0x28
.globl _n51_wifi_core_code_fffffff007fe5174
_n51_wifi_core_code_fffffff007fe5174:
// 0xfffffff007fe5174: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007fe5178
_n51_wifi_core_code_fffffff007fe5178:
// 0xfffffff007fe5178: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007fe517c
_n51_wifi_core_code_fffffff007fe517c:
// 0xfffffff007fe517c: add x0, x19, #0x40
add x0, x19, #0x40
.globl _n51_wifi_core_code_fffffff007fe5180
_n51_wifi_core_code_fffffff007fe5180:
// 0xfffffff007fe5180: mov w2, #0x14
mov w2, #0x14
.globl _n51_wifi_core_code_fffffff007fe5184
_n51_wifi_core_code_fffffff007fe5184:
// 0xfffffff007fe5184: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007fe5188
_n51_wifi_core_code_fffffff007fe5188:
// 0xfffffff007fe5188: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007fe518c
_n51_wifi_core_code_fffffff007fe518c:
// 0xfffffff007fe518c: add x0, x19, #0x58
add x0, x19, #0x58
.globl _n51_wifi_core_code_fffffff007fe5190
_n51_wifi_core_code_fffffff007fe5190:
// 0xfffffff007fe5190: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff007fe5194
_n51_wifi_core_code_fffffff007fe5194:
// 0xfffffff007fe5194: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007fe5198
_n51_wifi_core_code_fffffff007fe5198:
// 0xfffffff007fe5198: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007fe519c
_n51_wifi_core_code_fffffff007fe519c:
// 0xfffffff007fe519c: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff007fe51a0
_n51_wifi_core_code_fffffff007fe51a0:
// 0xfffffff007fe51a0: b #0xfffffff007fe5200
b _n51_wifi_core_code_fffffff007fe5200
.globl _n51_wifi_core_code_fffffff007fe51a4
_n51_wifi_core_code_fffffff007fe51a4:
// 0xfffffff007fe51a4: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fe51a8
_n51_wifi_core_code_fffffff007fe51a8:
// 0xfffffff007fe51a8: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff007fe51ac
_n51_wifi_core_code_fffffff007fe51ac:
// 0xfffffff007fe51ac: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe51b0
_n51_wifi_core_code_fffffff007fe51b0:
// 0xfffffff007fe51b0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe51b4
_n51_wifi_core_code_fffffff007fe51b4:
// 0xfffffff007fe51b4: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007fe51b8
_n51_wifi_core_code_fffffff007fe51b8:
// 0xfffffff007fe51b8: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fe51bc
_n51_wifi_core_code_fffffff007fe51bc:
// 0xfffffff007fe51bc: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe51c0
_n51_wifi_core_code_fffffff007fe51c0:
// 0xfffffff007fe51c0: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fe51c4
_n51_wifi_core_code_fffffff007fe51c4:
// 0xfffffff007fe51c4: adrp x0, #0xfffffff007259000
nop
.globl _n51_wifi_core_code_fffffff007fe51c8
_n51_wifi_core_code_fffffff007fe51c8:
// 0xfffffff007fe51c8: add x0, x0, #0x453
adrp x0, L_n51_core_helpers_string_fffffff007259453@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff007259453@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe51cc
_n51_wifi_core_code_fffffff007fe51cc:
// 0xfffffff007fe51cc: b #0xfffffff007fe51f8
b _n51_wifi_core_code_fffffff007fe51f8
.globl _n51_wifi_core_code_fffffff007fe51d0
_n51_wifi_core_code_fffffff007fe51d0:
// 0xfffffff007fe51d0: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fe51d4
_n51_wifi_core_code_fffffff007fe51d4:
// 0xfffffff007fe51d4: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff007fe51d8
_n51_wifi_core_code_fffffff007fe51d8:
// 0xfffffff007fe51d8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe51dc
_n51_wifi_core_code_fffffff007fe51dc:
// 0xfffffff007fe51dc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe51e0
_n51_wifi_core_code_fffffff007fe51e0:
// 0xfffffff007fe51e0: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007fe51e4
_n51_wifi_core_code_fffffff007fe51e4:
// 0xfffffff007fe51e4: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fe51e8
_n51_wifi_core_code_fffffff007fe51e8:
// 0xfffffff007fe51e8: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe51ec
_n51_wifi_core_code_fffffff007fe51ec:
// 0xfffffff007fe51ec: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fe51f0
_n51_wifi_core_code_fffffff007fe51f0:
// 0xfffffff007fe51f0: adrp x0, #0xfffffff007238000
nop
.globl _n51_wifi_core_code_fffffff007fe51f4
_n51_wifi_core_code_fffffff007fe51f4:
// 0xfffffff007fe51f4: add x0, x0, #0x7bf
adrp x0, L_n51_core_helpers_string_fffffff0072387bf@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff0072387bf@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe51f8
_n51_wifi_core_code_fffffff007fe51f8:
// 0xfffffff007fe51f8: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff007fe51fc
_n51_wifi_core_code_fffffff007fe51fc:
// 0xfffffff007fe51fc: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fe5200
_n51_wifi_core_code_fffffff007fe5200:
// 0xfffffff007fe5200: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fe5204
_n51_wifi_core_code_fffffff007fe5204:
// 0xfffffff007fe5204: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe5208
_n51_wifi_core_code_fffffff007fe5208:
// 0xfffffff007fe5208: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fe520c
_n51_wifi_core_code_fffffff007fe520c:
// 0xfffffff007fe520c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fe6274
_n51_wifi_core_code_fffffff007fe6274:
// 0xfffffff007fe6274: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007fe6278
_n51_wifi_core_code_fffffff007fe6278:
// 0xfffffff007fe6278: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe627c
_n51_wifi_core_code_fffffff007fe627c:
// 0xfffffff007fe627c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fe6280
_n51_wifi_core_code_fffffff007fe6280:
// 0xfffffff007fe6280: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fe6284
_n51_wifi_core_code_fffffff007fe6284:
// 0xfffffff007fe6284: bl #0xfffffff007fe63b4
bl _n51_wifi_core_code_fffffff007fe63b4
.globl _n51_wifi_core_code_fffffff007fe6288
_n51_wifi_core_code_fffffff007fe6288:
// 0xfffffff007fe6288: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fe628c
_n51_wifi_core_code_fffffff007fe628c:
// 0xfffffff007fe628c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fe6290
_n51_wifi_core_code_fffffff007fe6290:
// 0xfffffff007fe6290: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fe6294
_n51_wifi_core_code_fffffff007fe6294:
// 0xfffffff007fe6294: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe6298
_n51_wifi_core_code_fffffff007fe6298:
// 0xfffffff007fe6298: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe629c
_n51_wifi_core_code_fffffff007fe629c:
// 0xfffffff007fe629c: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fe62a0
_n51_wifi_core_code_fffffff007fe62a0:
// 0xfffffff007fe62a0: br x1
br x1
.globl _n51_wifi_core_code_fffffff007fe62a4
_n51_wifi_core_code_fffffff007fe62a4:
// 0xfffffff007fe62a4: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fe62a8
_n51_wifi_core_code_fffffff007fe62a8:
// 0xfffffff007fe62a8: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe62ac
_n51_wifi_core_code_fffffff007fe62ac:
// 0xfffffff007fe62ac: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fe62b0
_n51_wifi_core_code_fffffff007fe62b0:
// 0xfffffff007fe62b0: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff007fe62b4
_n51_wifi_core_code_fffffff007fe62b4:
// 0xfffffff007fe62b4: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007fe62b8
_n51_wifi_core_code_fffffff007fe62b8:
// 0xfffffff007fe62b8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fe62bc
_n51_wifi_core_code_fffffff007fe62bc:
// 0xfffffff007fe62bc: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fe62c0
_n51_wifi_core_code_fffffff007fe62c0:
// 0xfffffff007fe62c0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fe62c4
_n51_wifi_core_code_fffffff007fe62c4:
// 0xfffffff007fe62c4: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fe62c8
_n51_wifi_core_code_fffffff007fe62c8:
// 0xfffffff007fe62c8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe62cc
_n51_wifi_core_code_fffffff007fe62cc:
// 0xfffffff007fe62cc: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007fe62d0
_n51_wifi_core_code_fffffff007fe62d0:
// 0xfffffff007fe62d0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fe62d4
_n51_wifi_core_code_fffffff007fe62d4:
// 0xfffffff007fe62d4: cbz x20, #0xfffffff007fe6384
cbz x20, _n51_wifi_core_code_fffffff007fe6384
.globl _n51_wifi_core_code_fffffff007fe62d8
_n51_wifi_core_code_fffffff007fe62d8:
// 0xfffffff007fe62d8: cbz w8, #0xfffffff007fe6384
cbz w8, _n51_wifi_core_code_fffffff007fe6384
.globl _n51_wifi_core_code_fffffff007fe62dc
_n51_wifi_core_code_fffffff007fe62dc:
// 0xfffffff007fe62dc: str x20, [x19, #0x10]
str x20, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff007fe62e0
_n51_wifi_core_code_fffffff007fe62e0:
// 0xfffffff007fe62e0: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007fe62e4
_n51_wifi_core_code_fffffff007fe62e4:
// 0xfffffff007fe62e4: str x0, [x19, #0x20]
str x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff007fe62e8
_n51_wifi_core_code_fffffff007fe62e8:
// 0xfffffff007fe62e8: cbz x0, #0xfffffff007fe6334
cbz x0, _n51_wifi_core_code_fffffff007fe6334
.globl _n51_wifi_core_code_fffffff007fe62ec
_n51_wifi_core_code_fffffff007fe62ec:
// 0xfffffff007fe62ec: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fe62f0
_n51_wifi_core_code_fffffff007fe62f0:
// 0xfffffff007fe62f0: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007fe62f4
_n51_wifi_core_code_fffffff007fe62f4:
// 0xfffffff007fe62f4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe62f8
_n51_wifi_core_code_fffffff007fe62f8:
// 0xfffffff007fe62f8: ldr x0, [x20, #0xa28]
ldr x0, [x20, #2632]
.globl _n51_wifi_core_code_fffffff007fe62fc
_n51_wifi_core_code_fffffff007fe62fc:
// 0xfffffff007fe62fc: str x0, [x19, #0x18]
str x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff007fe6300
_n51_wifi_core_code_fffffff007fe6300:
// 0xfffffff007fe6300: cbz x0, #0xfffffff007fe6364
cbz x0, _n51_wifi_core_code_fffffff007fe6364
.globl _n51_wifi_core_code_fffffff007fe6304
_n51_wifi_core_code_fffffff007fe6304:
// 0xfffffff007fe6304: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fe6308
_n51_wifi_core_code_fffffff007fe6308:
// 0xfffffff007fe6308: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007fe630c
_n51_wifi_core_code_fffffff007fe630c:
// 0xfffffff007fe630c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe6310
_n51_wifi_core_code_fffffff007fe6310:
// 0xfffffff007fe6310: adrp x8, #0xfffffff00701e000
nop
.globl _n51_wifi_core_code_fffffff007fe6314
_n51_wifi_core_code_fffffff007fe6314:
// 0xfffffff007fe6314: ldr d0, [x8, #0xb80]
adrp x8, L_n51_core_helpers_const_fffffff00701eb80@PAGE
add x8, x8, L_n51_core_helpers_const_fffffff00701eb80@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff007fe6318
_n51_wifi_core_code_fffffff007fe6318:
// 0xfffffff007fe6318: stur d0, [x19, #0x34]
stur d0, [x19, #0x34]
.globl _n51_wifi_core_code_fffffff007fe631c
_n51_wifi_core_code_fffffff007fe631c:
// 0xfffffff007fe631c: strb wzr, [x19, #0x48]
strb wzr, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff007fe6320
_n51_wifi_core_code_fffffff007fe6320:
// 0xfffffff007fe6320: stp xzr, xzr, [x19, #0x60]
stp xzr, xzr, [x19, #0x60]
.globl _n51_wifi_core_code_fffffff007fe6324
_n51_wifi_core_code_fffffff007fe6324:
// 0xfffffff007fe6324: stp xzr, xzr, [x19, #0x50]
stp xzr, xzr, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff007fe6328
_n51_wifi_core_code_fffffff007fe6328:
// 0xfffffff007fe6328: str wzr, [x19, #0x70]
str wzr, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff007fe632c
_n51_wifi_core_code_fffffff007fe632c:
// 0xfffffff007fe632c: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff007fe6330
_n51_wifi_core_code_fffffff007fe6330:
// 0xfffffff007fe6330: b #0xfffffff007fe6384
b _n51_wifi_core_code_fffffff007fe6384
.globl _n51_wifi_core_code_fffffff007fe6334
_n51_wifi_core_code_fffffff007fe6334:
// 0xfffffff007fe6334: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fe6338
_n51_wifi_core_code_fffffff007fe6338:
// 0xfffffff007fe6338: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff007fe633c
_n51_wifi_core_code_fffffff007fe633c:
// 0xfffffff007fe633c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe6340
_n51_wifi_core_code_fffffff007fe6340:
// 0xfffffff007fe6340: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe6344
_n51_wifi_core_code_fffffff007fe6344:
// 0xfffffff007fe6344: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007fe6348
_n51_wifi_core_code_fffffff007fe6348:
// 0xfffffff007fe6348: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fe634c
_n51_wifi_core_code_fffffff007fe634c:
// 0xfffffff007fe634c: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe6350
_n51_wifi_core_code_fffffff007fe6350:
// 0xfffffff007fe6350: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fe6354
_n51_wifi_core_code_fffffff007fe6354:
// 0xfffffff007fe6354: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff007fe6358
_n51_wifi_core_code_fffffff007fe6358:
// 0xfffffff007fe6358: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe635c
_n51_wifi_core_code_fffffff007fe635c:
// 0xfffffff007fe635c: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff007fe6360
_n51_wifi_core_code_fffffff007fe6360:
// 0xfffffff007fe6360: b #0xfffffff007fe6378
b _n51_wifi_core_code_fffffff007fe6378
.globl _n51_wifi_core_code_fffffff007fe6364
_n51_wifi_core_code_fffffff007fe6364:
// 0xfffffff007fe6364: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff007fe6368
_n51_wifi_core_code_fffffff007fe6368:
// 0xfffffff007fe6368: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fe636c
_n51_wifi_core_code_fffffff007fe636c:
// 0xfffffff007fe636c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fe6370
_n51_wifi_core_code_fffffff007fe6370:
// 0xfffffff007fe6370: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fe6374
_n51_wifi_core_code_fffffff007fe6374:
// 0xfffffff007fe6374: b.ge #0xfffffff007fe6394
b.ge _n51_wifi_core_code_fffffff007fe6394
.globl _n51_wifi_core_code_fffffff007fe6378
_n51_wifi_core_code_fffffff007fe6378:
// 0xfffffff007fe6378: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe637c
_n51_wifi_core_code_fffffff007fe637c:
// 0xfffffff007fe637c: bl #0xfffffff007fe63b4
bl _n51_wifi_core_code_fffffff007fe63b4
.globl _n51_wifi_core_code_fffffff007fe6380
_n51_wifi_core_code_fffffff007fe6380:
// 0xfffffff007fe6380: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fe6384
_n51_wifi_core_code_fffffff007fe6384:
// 0xfffffff007fe6384: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fe6388
_n51_wifi_core_code_fffffff007fe6388:
// 0xfffffff007fe6388: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe638c
_n51_wifi_core_code_fffffff007fe638c:
// 0xfffffff007fe638c: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fe6390
_n51_wifi_core_code_fffffff007fe6390:
// 0xfffffff007fe6390: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fe6394
_n51_wifi_core_code_fffffff007fe6394:
// 0xfffffff007fe6394: mov w8, #0x37
mov w8, #0x37
.globl _n51_wifi_core_code_fffffff007fe6398
_n51_wifi_core_code_fffffff007fe6398:
// 0xfffffff007fe6398: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fe639c
_n51_wifi_core_code_fffffff007fe639c:
// 0xfffffff007fe639c: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe63a0
_n51_wifi_core_code_fffffff007fe63a0:
// 0xfffffff007fe63a0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fe63a4
_n51_wifi_core_code_fffffff007fe63a4:
// 0xfffffff007fe63a4: adrp x1, #0xfffffff00724c000
nop
.globl _n51_wifi_core_code_fffffff007fe63a8
_n51_wifi_core_code_fffffff007fe63a8:
// 0xfffffff007fe63a8: add x1, x1, #0xdb
adrp x1, L_n51_core_helpers_string_fffffff00724c0db@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724c0db@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe63ac
_n51_wifi_core_code_fffffff007fe63ac:
// 0xfffffff007fe63ac: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007fe63b0
_n51_wifi_core_code_fffffff007fe63b0:
// 0xfffffff007fe63b0: b #0xfffffff007fe6378
b _n51_wifi_core_code_fffffff007fe6378
.globl _n51_wifi_core_code_fffffff007fe9cd8
_n51_wifi_core_code_fffffff007fe9cd8:
// 0xfffffff007fe9cd8: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007fe9cdc
_n51_wifi_core_code_fffffff007fe9cdc:
// 0xfffffff007fe9cdc: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe9ce0
_n51_wifi_core_code_fffffff007fe9ce0:
// 0xfffffff007fe9ce0: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fe9ce4
_n51_wifi_core_code_fffffff007fe9ce4:
// 0xfffffff007fe9ce4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fe9ce8
_n51_wifi_core_code_fffffff007fe9ce8:
// 0xfffffff007fe9ce8: bl #0xfffffff007fe9e8c
bl _n51_wifi_core_code_fffffff007fe9e8c
.globl _n51_wifi_core_code_fffffff007fe9cec
_n51_wifi_core_code_fffffff007fe9cec:
// 0xfffffff007fe9cec: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fe9cf0
_n51_wifi_core_code_fffffff007fe9cf0:
// 0xfffffff007fe9cf0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fe9cf4
_n51_wifi_core_code_fffffff007fe9cf4:
// 0xfffffff007fe9cf4: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fe9cf8
_n51_wifi_core_code_fffffff007fe9cf8:
// 0xfffffff007fe9cf8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe9cfc
_n51_wifi_core_code_fffffff007fe9cfc:
// 0xfffffff007fe9cfc: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe9d00
_n51_wifi_core_code_fffffff007fe9d00:
// 0xfffffff007fe9d00: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fe9d04
_n51_wifi_core_code_fffffff007fe9d04:
// 0xfffffff007fe9d04: br x1
br x1
.globl _n51_wifi_core_code_fffffff007fe9d08
_n51_wifi_core_code_fffffff007fe9d08:
// 0xfffffff007fe9d08: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fe9d0c
_n51_wifi_core_code_fffffff007fe9d0c:
// 0xfffffff007fe9d0c: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe9d10
_n51_wifi_core_code_fffffff007fe9d10:
// 0xfffffff007fe9d10: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fe9d14
_n51_wifi_core_code_fffffff007fe9d14:
// 0xfffffff007fe9d14: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff007fe9d18
_n51_wifi_core_code_fffffff007fe9d18:
// 0xfffffff007fe9d18: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007fe9d1c
_n51_wifi_core_code_fffffff007fe9d1c:
// 0xfffffff007fe9d1c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fe9d20
_n51_wifi_core_code_fffffff007fe9d20:
// 0xfffffff007fe9d20: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fe9d24
_n51_wifi_core_code_fffffff007fe9d24:
// 0xfffffff007fe9d24: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fe9d28
_n51_wifi_core_code_fffffff007fe9d28:
// 0xfffffff007fe9d28: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fe9d2c
_n51_wifi_core_code_fffffff007fe9d2c:
// 0xfffffff007fe9d2c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe9d30
_n51_wifi_core_code_fffffff007fe9d30:
// 0xfffffff007fe9d30: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007fe9d34
_n51_wifi_core_code_fffffff007fe9d34:
// 0xfffffff007fe9d34: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fe9d38
_n51_wifi_core_code_fffffff007fe9d38:
// 0xfffffff007fe9d38: cbz x20, #0xfffffff007fe9e5c
cbz x20, _n51_wifi_core_code_fffffff007fe9e5c
.globl _n51_wifi_core_code_fffffff007fe9d3c
_n51_wifi_core_code_fffffff007fe9d3c:
// 0xfffffff007fe9d3c: cbz w8, #0xfffffff007fe9e5c
cbz w8, _n51_wifi_core_code_fffffff007fe9e5c
.globl _n51_wifi_core_code_fffffff007fe9d40
_n51_wifi_core_code_fffffff007fe9d40:
// 0xfffffff007fe9d40: str x20, [x19, #0x10]
str x20, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff007fe9d44
_n51_wifi_core_code_fffffff007fe9d44:
// 0xfffffff007fe9d44: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007fe9d48
_n51_wifi_core_code_fffffff007fe9d48:
// 0xfffffff007fe9d48: str x0, [x19, #0x20]
str x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff007fe9d4c
_n51_wifi_core_code_fffffff007fe9d4c:
// 0xfffffff007fe9d4c: cbz x0, #0xfffffff007fe9ddc
cbz x0, _n51_wifi_core_code_fffffff007fe9ddc
.globl _n51_wifi_core_code_fffffff007fe9d50
_n51_wifi_core_code_fffffff007fe9d50:
// 0xfffffff007fe9d50: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fe9d54
_n51_wifi_core_code_fffffff007fe9d54:
// 0xfffffff007fe9d54: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007fe9d58
_n51_wifi_core_code_fffffff007fe9d58:
// 0xfffffff007fe9d58: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe9d5c
_n51_wifi_core_code_fffffff007fe9d5c:
// 0xfffffff007fe9d5c: ldr x0, [x20, #0xa28]
ldr x0, [x20, #2632]
.globl _n51_wifi_core_code_fffffff007fe9d60
_n51_wifi_core_code_fffffff007fe9d60:
// 0xfffffff007fe9d60: str x0, [x19, #0x18]
str x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff007fe9d64
_n51_wifi_core_code_fffffff007fe9d64:
// 0xfffffff007fe9d64: cbz x0, #0xfffffff007fe9e0c
cbz x0, _n51_wifi_core_code_fffffff007fe9e0c
.globl _n51_wifi_core_code_fffffff007fe9d68
_n51_wifi_core_code_fffffff007fe9d68:
// 0xfffffff007fe9d68: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fe9d6c
_n51_wifi_core_code_fffffff007fe9d6c:
// 0xfffffff007fe9d6c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007fe9d70
_n51_wifi_core_code_fffffff007fe9d70:
// 0xfffffff007fe9d70: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe9d74
_n51_wifi_core_code_fffffff007fe9d74:
// 0xfffffff007fe9d74: adr x1, #0xfffffff007fe9fb4
adrp x1, _n51_wifi_core_code_fffffff007fe9fb4@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff007fe9fb4@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fe9d78
_n51_wifi_core_code_fffffff007fe9d78:
// 0xfffffff007fe9d78: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fe9d7c
_n51_wifi_core_code_fffffff007fe9d7c:
// 0xfffffff007fe9d7c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe9d80
_n51_wifi_core_code_fffffff007fe9d80:
// 0xfffffff007fe9d80: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007fe9d84
_n51_wifi_core_code_fffffff007fe9d84:
// 0xfffffff007fe9d84: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007fe9d88
_n51_wifi_core_code_fffffff007fe9d88:
// 0xfffffff007fe9d88: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007fe9d8c
_n51_wifi_core_code_fffffff007fe9d8c:
// 0xfffffff007fe9d8c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe9d90
_n51_wifi_core_code_fffffff007fe9d90:
// 0xfffffff007fe9d90: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff007fe9d94
_n51_wifi_core_code_fffffff007fe9d94:
// 0xfffffff007fe9d94: str x0, [x19, #0x30]
str x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff007fe9d98
_n51_wifi_core_code_fffffff007fe9d98:
// 0xfffffff007fe9d98: cbz x0, #0xfffffff007fe9e3c
cbz x0, _n51_wifi_core_code_fffffff007fe9e3c
.globl _n51_wifi_core_code_fffffff007fe9d9c
_n51_wifi_core_code_fffffff007fe9d9c:
// 0xfffffff007fe9d9c: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff007fe9da0
_n51_wifi_core_code_fffffff007fe9da0:
// 0xfffffff007fe9da0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fe9da4
_n51_wifi_core_code_fffffff007fe9da4:
// 0xfffffff007fe9da4: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007fe9da8
_n51_wifi_core_code_fffffff007fe9da8:
// 0xfffffff007fe9da8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe9dac
_n51_wifi_core_code_fffffff007fe9dac:
// 0xfffffff007fe9dac: ldr x1, [x19, #0x30]
ldr x1, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff007fe9db0
_n51_wifi_core_code_fffffff007fe9db0:
// 0xfffffff007fe9db0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fe9db4
_n51_wifi_core_code_fffffff007fe9db4:
// 0xfffffff007fe9db4: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007fe9db8
_n51_wifi_core_code_fffffff007fe9db8:
// 0xfffffff007fe9db8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe9dbc
_n51_wifi_core_code_fffffff007fe9dbc:
// 0xfffffff007fe9dbc: mov w8, #0x4e20
mov w8, #0x4e20
.globl _n51_wifi_core_code_fffffff007fe9dc0
_n51_wifi_core_code_fffffff007fe9dc0:
// 0xfffffff007fe9dc0: str w8, [x19, #0x38]
str w8, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff007fe9dc4
_n51_wifi_core_code_fffffff007fe9dc4:
// 0xfffffff007fe9dc4: str wzr, [x19, #0xed8]
str wzr, [x19, #0xed8]
.globl _n51_wifi_core_code_fffffff007fe9dc8
_n51_wifi_core_code_fffffff007fe9dc8:
// 0xfffffff007fe9dc8: str xzr, [x19, #0x48]
str xzr, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff007fe9dcc
_n51_wifi_core_code_fffffff007fe9dcc:
// 0xfffffff007fe9dcc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe9dd0
_n51_wifi_core_code_fffffff007fe9dd0:
// 0xfffffff007fe9dd0: bl #0xfffffff007fea0c8
bl _n51_wifi_core_code_fffffff007fea0c8
.globl _n51_wifi_core_code_fffffff007fe9dd4
_n51_wifi_core_code_fffffff007fe9dd4:
// 0xfffffff007fe9dd4: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff007fe9dd8
_n51_wifi_core_code_fffffff007fe9dd8:
// 0xfffffff007fe9dd8: b #0xfffffff007fe9e5c
b _n51_wifi_core_code_fffffff007fe9e5c
.globl _n51_wifi_core_code_fffffff007fe9ddc
_n51_wifi_core_code_fffffff007fe9ddc:
// 0xfffffff007fe9ddc: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fe9de0
_n51_wifi_core_code_fffffff007fe9de0:
// 0xfffffff007fe9de0: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff007fe9de4
_n51_wifi_core_code_fffffff007fe9de4:
// 0xfffffff007fe9de4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe9de8
_n51_wifi_core_code_fffffff007fe9de8:
// 0xfffffff007fe9de8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fe9dec
_n51_wifi_core_code_fffffff007fe9dec:
// 0xfffffff007fe9dec: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007fe9df0
_n51_wifi_core_code_fffffff007fe9df0:
// 0xfffffff007fe9df0: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fe9df4
_n51_wifi_core_code_fffffff007fe9df4:
// 0xfffffff007fe9df4: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe9df8
_n51_wifi_core_code_fffffff007fe9df8:
// 0xfffffff007fe9df8: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fe9dfc
_n51_wifi_core_code_fffffff007fe9dfc:
// 0xfffffff007fe9dfc: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff007fe9e00
_n51_wifi_core_code_fffffff007fe9e00:
// 0xfffffff007fe9e00: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe9e04
_n51_wifi_core_code_fffffff007fe9e04:
// 0xfffffff007fe9e04: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff007fe9e08
_n51_wifi_core_code_fffffff007fe9e08:
// 0xfffffff007fe9e08: b #0xfffffff007fe9e50
b _n51_wifi_core_code_fffffff007fe9e50
.globl _n51_wifi_core_code_fffffff007fe9e0c
_n51_wifi_core_code_fffffff007fe9e0c:
// 0xfffffff007fe9e0c: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff007fe9e10
_n51_wifi_core_code_fffffff007fe9e10:
// 0xfffffff007fe9e10: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fe9e14
_n51_wifi_core_code_fffffff007fe9e14:
// 0xfffffff007fe9e14: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fe9e18
_n51_wifi_core_code_fffffff007fe9e18:
// 0xfffffff007fe9e18: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fe9e1c
_n51_wifi_core_code_fffffff007fe9e1c:
// 0xfffffff007fe9e1c: b.lt #0xfffffff007fe9e50
b.lt _n51_wifi_core_code_fffffff007fe9e50
.globl _n51_wifi_core_code_fffffff007fe9e20
_n51_wifi_core_code_fffffff007fe9e20:
// 0xfffffff007fe9e20: mov w8, #0x38
mov w8, #0x38
.globl _n51_wifi_core_code_fffffff007fe9e24
_n51_wifi_core_code_fffffff007fe9e24:
// 0xfffffff007fe9e24: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fe9e28
_n51_wifi_core_code_fffffff007fe9e28:
// 0xfffffff007fe9e28: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe9e2c
_n51_wifi_core_code_fffffff007fe9e2c:
// 0xfffffff007fe9e2c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fe9e30
_n51_wifi_core_code_fffffff007fe9e30:
// 0xfffffff007fe9e30: adrp x1, #0xfffffff00724c000
nop
.globl _n51_wifi_core_code_fffffff007fe9e34
_n51_wifi_core_code_fffffff007fe9e34:
// 0xfffffff007fe9e34: add x1, x1, #0xdb
adrp x1, L_n51_core_helpers_string_fffffff00724c0db@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724c0db@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe9e38
_n51_wifi_core_code_fffffff007fe9e38:
// 0xfffffff007fe9e38: b #0xfffffff007fe9e84
b _n51_wifi_core_code_fffffff007fe9e84
.globl _n51_wifi_core_code_fffffff007fe9e3c
_n51_wifi_core_code_fffffff007fe9e3c:
// 0xfffffff007fe9e3c: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff007fe9e40
_n51_wifi_core_code_fffffff007fe9e40:
// 0xfffffff007fe9e40: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fe9e44
_n51_wifi_core_code_fffffff007fe9e44:
// 0xfffffff007fe9e44: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fe9e48
_n51_wifi_core_code_fffffff007fe9e48:
// 0xfffffff007fe9e48: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fe9e4c
_n51_wifi_core_code_fffffff007fe9e4c:
// 0xfffffff007fe9e4c: b.ge #0xfffffff007fe9e6c
b.ge _n51_wifi_core_code_fffffff007fe9e6c
.globl _n51_wifi_core_code_fffffff007fe9e50
_n51_wifi_core_code_fffffff007fe9e50:
// 0xfffffff007fe9e50: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe9e54
_n51_wifi_core_code_fffffff007fe9e54:
// 0xfffffff007fe9e54: bl #0xfffffff007fe9e8c
bl _n51_wifi_core_code_fffffff007fe9e8c
.globl _n51_wifi_core_code_fffffff007fe9e58
_n51_wifi_core_code_fffffff007fe9e58:
// 0xfffffff007fe9e58: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fe9e5c
_n51_wifi_core_code_fffffff007fe9e5c:
// 0xfffffff007fe9e5c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fe9e60
_n51_wifi_core_code_fffffff007fe9e60:
// 0xfffffff007fe9e60: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe9e64
_n51_wifi_core_code_fffffff007fe9e64:
// 0xfffffff007fe9e64: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fe9e68
_n51_wifi_core_code_fffffff007fe9e68:
// 0xfffffff007fe9e68: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fe9e6c
_n51_wifi_core_code_fffffff007fe9e6c:
// 0xfffffff007fe9e6c: mov w8, #0x41
mov w8, #0x41
.globl _n51_wifi_core_code_fffffff007fe9e70
_n51_wifi_core_code_fffffff007fe9e70:
// 0xfffffff007fe9e70: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fe9e74
_n51_wifi_core_code_fffffff007fe9e74:
// 0xfffffff007fe9e74: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe9e78
_n51_wifi_core_code_fffffff007fe9e78:
// 0xfffffff007fe9e78: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fe9e7c
_n51_wifi_core_code_fffffff007fe9e7c:
// 0xfffffff007fe9e7c: adrp x1, #0xfffffff007239000
nop
.globl _n51_wifi_core_code_fffffff007fe9e80
_n51_wifi_core_code_fffffff007fe9e80:
// 0xfffffff007fe9e80: add x1, x1, #0xdbf
adrp x1, L_n51_core_helpers_string_fffffff007239dbf@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff007239dbf@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe9e84
_n51_wifi_core_code_fffffff007fe9e84:
// 0xfffffff007fe9e84: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007fe9e88
_n51_wifi_core_code_fffffff007fe9e88:
// 0xfffffff007fe9e88: b #0xfffffff007fe9e50
b _n51_wifi_core_code_fffffff007fe9e50
.globl _n51_wifi_core_code_fffffff007fee620
_n51_wifi_core_code_fffffff007fee620:
// 0xfffffff007fee620: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007fee624
_n51_wifi_core_code_fffffff007fee624:
// 0xfffffff007fee624: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee628
_n51_wifi_core_code_fffffff007fee628:
// 0xfffffff007fee628: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fee62c
_n51_wifi_core_code_fffffff007fee62c:
// 0xfffffff007fee62c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fee630
_n51_wifi_core_code_fffffff007fee630:
// 0xfffffff007fee630: bl #0xfffffff007fee964
bl _n51_wifi_core_code_fffffff007fee964
.globl _n51_wifi_core_code_fffffff007fee634
_n51_wifi_core_code_fffffff007fee634:
// 0xfffffff007fee634: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fee638
_n51_wifi_core_code_fffffff007fee638:
// 0xfffffff007fee638: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fee63c
_n51_wifi_core_code_fffffff007fee63c:
// 0xfffffff007fee63c: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fee640
_n51_wifi_core_code_fffffff007fee640:
// 0xfffffff007fee640: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee644
_n51_wifi_core_code_fffffff007fee644:
// 0xfffffff007fee644: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee648
_n51_wifi_core_code_fffffff007fee648:
// 0xfffffff007fee648: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fee64c
_n51_wifi_core_code_fffffff007fee64c:
// 0xfffffff007fee64c: br x1
br x1
.globl _n51_wifi_core_code_fffffff007fee650
_n51_wifi_core_code_fffffff007fee650:
// 0xfffffff007fee650: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fee654
_n51_wifi_core_code_fffffff007fee654:
// 0xfffffff007fee654: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee658
_n51_wifi_core_code_fffffff007fee658:
// 0xfffffff007fee658: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fee65c
_n51_wifi_core_code_fffffff007fee65c:
// 0xfffffff007fee65c: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff007fee660
_n51_wifi_core_code_fffffff007fee660:
// 0xfffffff007fee660: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007fee664
_n51_wifi_core_code_fffffff007fee664:
// 0xfffffff007fee664: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fee668
_n51_wifi_core_code_fffffff007fee668:
// 0xfffffff007fee668: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fee66c
_n51_wifi_core_code_fffffff007fee66c:
// 0xfffffff007fee66c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fee670
_n51_wifi_core_code_fffffff007fee670:
// 0xfffffff007fee670: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fee674
_n51_wifi_core_code_fffffff007fee674:
// 0xfffffff007fee674: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee678
_n51_wifi_core_code_fffffff007fee678:
// 0xfffffff007fee678: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007fee67c
_n51_wifi_core_code_fffffff007fee67c:
// 0xfffffff007fee67c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fee680
_n51_wifi_core_code_fffffff007fee680:
// 0xfffffff007fee680: cbz x20, #0xfffffff007fee934
cbz x20, _n51_wifi_core_code_fffffff007fee934
.globl _n51_wifi_core_code_fffffff007fee684
_n51_wifi_core_code_fffffff007fee684:
// 0xfffffff007fee684: cbz w8, #0xfffffff007fee934
cbz w8, _n51_wifi_core_code_fffffff007fee934
.globl _n51_wifi_core_code_fffffff007fee688
_n51_wifi_core_code_fffffff007fee688:
// 0xfffffff007fee688: str x20, [x19, #0x10]
str x20, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff007fee68c
_n51_wifi_core_code_fffffff007fee68c:
// 0xfffffff007fee68c: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007fee690
_n51_wifi_core_code_fffffff007fee690:
// 0xfffffff007fee690: str x0, [x19, #0x30]
str x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff007fee694
_n51_wifi_core_code_fffffff007fee694:
// 0xfffffff007fee694: cbz x0, #0xfffffff007fee824
cbz x0, _n51_wifi_core_code_fffffff007fee824
.globl _n51_wifi_core_code_fffffff007fee698
_n51_wifi_core_code_fffffff007fee698:
// 0xfffffff007fee698: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee69c
_n51_wifi_core_code_fffffff007fee69c:
// 0xfffffff007fee69c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007fee6a0
_n51_wifi_core_code_fffffff007fee6a0:
// 0xfffffff007fee6a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee6a4
_n51_wifi_core_code_fffffff007fee6a4:
// 0xfffffff007fee6a4: ldr x0, [x20, #0xa78]
ldr x0, [x20, #2712]
.globl _n51_wifi_core_code_fffffff007fee6a8
_n51_wifi_core_code_fffffff007fee6a8:
// 0xfffffff007fee6a8: str x0, [x19, #0x20]
str x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff007fee6ac
_n51_wifi_core_code_fffffff007fee6ac:
// 0xfffffff007fee6ac: cbz x0, #0xfffffff007fee854
cbz x0, _n51_wifi_core_code_fffffff007fee854
.globl _n51_wifi_core_code_fffffff007fee6b0
_n51_wifi_core_code_fffffff007fee6b0:
// 0xfffffff007fee6b0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee6b4
_n51_wifi_core_code_fffffff007fee6b4:
// 0xfffffff007fee6b4: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007fee6b8
_n51_wifi_core_code_fffffff007fee6b8:
// 0xfffffff007fee6b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee6bc
_n51_wifi_core_code_fffffff007fee6bc:
// 0xfffffff007fee6bc: ldr x0, [x20, #0xa28]
ldr x0, [x20, #2632]
.globl _n51_wifi_core_code_fffffff007fee6c0
_n51_wifi_core_code_fffffff007fee6c0:
// 0xfffffff007fee6c0: str x0, [x19, #0x18]
str x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff007fee6c4
_n51_wifi_core_code_fffffff007fee6c4:
// 0xfffffff007fee6c4: cbz x0, #0xfffffff007fee884
cbz x0, _n51_wifi_core_code_fffffff007fee884
.globl _n51_wifi_core_code_fffffff007fee6c8
_n51_wifi_core_code_fffffff007fee6c8:
// 0xfffffff007fee6c8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee6cc
_n51_wifi_core_code_fffffff007fee6cc:
// 0xfffffff007fee6cc: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007fee6d0
_n51_wifi_core_code_fffffff007fee6d0:
// 0xfffffff007fee6d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee6d4
_n51_wifi_core_code_fffffff007fee6d4:
// 0xfffffff007fee6d4: ldr x0, [x20, #0xa50]
ldr x0, [x20, #2672]
.globl _n51_wifi_core_code_fffffff007fee6d8
_n51_wifi_core_code_fffffff007fee6d8:
// 0xfffffff007fee6d8: str x0, [x19, #0x28]
str x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff007fee6dc
_n51_wifi_core_code_fffffff007fee6dc:
// 0xfffffff007fee6dc: cbz x0, #0xfffffff007fee8b4
cbz x0, _n51_wifi_core_code_fffffff007fee8b4
.globl _n51_wifi_core_code_fffffff007fee6e0
_n51_wifi_core_code_fffffff007fee6e0:
// 0xfffffff007fee6e0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee6e4
_n51_wifi_core_code_fffffff007fee6e4:
// 0xfffffff007fee6e4: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007fee6e8
_n51_wifi_core_code_fffffff007fee6e8:
// 0xfffffff007fee6e8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee6ec
_n51_wifi_core_code_fffffff007fee6ec:
// 0xfffffff007fee6ec: adr x1, #0xfffffff007feea58
adrp x1, _n51_wifi_core_code_fffffff007feea58@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff007feea58@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fee6f0
_n51_wifi_core_code_fffffff007fee6f0:
// 0xfffffff007fee6f0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fee6f4
_n51_wifi_core_code_fffffff007fee6f4:
// 0xfffffff007fee6f4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee6f8
_n51_wifi_core_code_fffffff007fee6f8:
// 0xfffffff007fee6f8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007fee6fc
_n51_wifi_core_code_fffffff007fee6fc:
// 0xfffffff007fee6fc: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007fee700
_n51_wifi_core_code_fffffff007fee700:
// 0xfffffff007fee700: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007fee704
_n51_wifi_core_code_fffffff007fee704:
// 0xfffffff007fee704: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee708
_n51_wifi_core_code_fffffff007fee708:
// 0xfffffff007fee708: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff007fee70c
_n51_wifi_core_code_fffffff007fee70c:
// 0xfffffff007fee70c: str x0, [x19, #0x40]
str x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff007fee710
_n51_wifi_core_code_fffffff007fee710:
// 0xfffffff007fee710: cbz x0, #0xfffffff007fee8e4
cbz x0, _n51_wifi_core_code_fffffff007fee8e4
.globl _n51_wifi_core_code_fffffff007fee714
_n51_wifi_core_code_fffffff007fee714:
// 0xfffffff007fee714: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff007fee718
_n51_wifi_core_code_fffffff007fee718:
// 0xfffffff007fee718: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee71c
_n51_wifi_core_code_fffffff007fee71c:
// 0xfffffff007fee71c: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007fee720
_n51_wifi_core_code_fffffff007fee720:
// 0xfffffff007fee720: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee724
_n51_wifi_core_code_fffffff007fee724:
// 0xfffffff007fee724: ldr x1, [x19, #0x40]
ldr x1, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff007fee728
_n51_wifi_core_code_fffffff007fee728:
// 0xfffffff007fee728: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee72c
_n51_wifi_core_code_fffffff007fee72c:
// 0xfffffff007fee72c: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007fee730
_n51_wifi_core_code_fffffff007fee730:
// 0xfffffff007fee730: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee734
_n51_wifi_core_code_fffffff007fee734:
// 0xfffffff007fee734: adr x1, #0xfffffff007feeb68
adrp x1, _n51_wifi_core_code_fffffff007feeb68@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff007feeb68@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fee738
_n51_wifi_core_code_fffffff007fee738:
// 0xfffffff007fee738: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fee73c
_n51_wifi_core_code_fffffff007fee73c:
// 0xfffffff007fee73c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee740
_n51_wifi_core_code_fffffff007fee740:
// 0xfffffff007fee740: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007fee744
_n51_wifi_core_code_fffffff007fee744:
// 0xfffffff007fee744: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007fee748
_n51_wifi_core_code_fffffff007fee748:
// 0xfffffff007fee748: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007fee74c
_n51_wifi_core_code_fffffff007fee74c:
// 0xfffffff007fee74c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee750
_n51_wifi_core_code_fffffff007fee750:
// 0xfffffff007fee750: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff007fee754
_n51_wifi_core_code_fffffff007fee754:
// 0xfffffff007fee754: str x0, [x19, #0x48]
str x0, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff007fee758
_n51_wifi_core_code_fffffff007fee758:
// 0xfffffff007fee758: cbz x0, #0xfffffff007fee914
cbz x0, _n51_wifi_core_code_fffffff007fee914
.globl _n51_wifi_core_code_fffffff007fee75c
_n51_wifi_core_code_fffffff007fee75c:
// 0xfffffff007fee75c: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff007fee760
_n51_wifi_core_code_fffffff007fee760:
// 0xfffffff007fee760: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee764
_n51_wifi_core_code_fffffff007fee764:
// 0xfffffff007fee764: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007fee768
_n51_wifi_core_code_fffffff007fee768:
// 0xfffffff007fee768: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee76c
_n51_wifi_core_code_fffffff007fee76c:
// 0xfffffff007fee76c: ldr x1, [x19, #0x48]
ldr x1, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff007fee770
_n51_wifi_core_code_fffffff007fee770:
// 0xfffffff007fee770: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee774
_n51_wifi_core_code_fffffff007fee774:
// 0xfffffff007fee774: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007fee778
_n51_wifi_core_code_fffffff007fee778:
// 0xfffffff007fee778: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee77c
_n51_wifi_core_code_fffffff007fee77c:
// 0xfffffff007fee77c: strb wzr, [x19, #0x51]
strb wzr, [x19, #0x51]
.globl _n51_wifi_core_code_fffffff007fee780
_n51_wifi_core_code_fffffff007fee780:
// 0xfffffff007fee780: str wzr, [x19, #0x3d4]
str wzr, [x19, #0x3d4]
.globl _n51_wifi_core_code_fffffff007fee784
_n51_wifi_core_code_fffffff007fee784:
// 0xfffffff007fee784: str wzr, [x19, #0x3dc]
str wzr, [x19, #0x3dc]
.globl _n51_wifi_core_code_fffffff007fee788
_n51_wifi_core_code_fffffff007fee788:
// 0xfffffff007fee788: add x0, x19, #0x8d0
add x0, x19, #0x8d0
.globl _n51_wifi_core_code_fffffff007fee78c
_n51_wifi_core_code_fffffff007fee78c:
// 0xfffffff007fee78c: str wzr, [x19, #0xed0]
str wzr, [x19, #0xed0]
.globl _n51_wifi_core_code_fffffff007fee790
_n51_wifi_core_code_fffffff007fee790:
// 0xfffffff007fee790: mov w2, #0x600
mov w2, #0x600
.globl _n51_wifi_core_code_fffffff007fee794
_n51_wifi_core_code_fffffff007fee794:
// 0xfffffff007fee794: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007fee798
_n51_wifi_core_code_fffffff007fee798:
// 0xfffffff007fee798: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007fee79c
_n51_wifi_core_code_fffffff007fee79c:
// 0xfffffff007fee79c: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007fee7a0
_n51_wifi_core_code_fffffff007fee7a0:
// 0xfffffff007fee7a0: ldr q0, [x8, #0xeb0]
adrp x8, L_n51_core_helpers_const_fffffff007043eb0@PAGE
add x8, x8, L_n51_core_helpers_const_fffffff007043eb0@PAGEOFF
ldr q0, [x8]
.globl _n51_wifi_core_code_fffffff007fee7a4
_n51_wifi_core_code_fffffff007fee7a4:
// 0xfffffff007fee7a4: add x8, x19, #0xed8
add x8, x19, #0xed8
.globl _n51_wifi_core_code_fffffff007fee7a8
_n51_wifi_core_code_fffffff007fee7a8:
// 0xfffffff007fee7a8: str q0, [x8]
str q0, [x8]
.globl _n51_wifi_core_code_fffffff007fee7ac
_n51_wifi_core_code_fffffff007fee7ac:
// 0xfffffff007fee7ac: strh wzr, [x19, #0xed4]
strh wzr, [x19, #0xed4]
.globl _n51_wifi_core_code_fffffff007fee7b0
_n51_wifi_core_code_fffffff007fee7b0:
// 0xfffffff007fee7b0: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007fee7b4
_n51_wifi_core_code_fffffff007fee7b4:
// 0xfffffff007fee7b4: ldr d0, [x8, #0xc38]
adrp x8, L_n51_core_helpers_const_fffffff007043c38@PAGE
add x8, x8, L_n51_core_helpers_const_fffffff007043c38@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff007fee7b8
_n51_wifi_core_code_fffffff007fee7b8:
// 0xfffffff007fee7b8: str d0, [x19, #0xee8]
str d0, [x19, #0xee8]
.globl _n51_wifi_core_code_fffffff007fee7bc
_n51_wifi_core_code_fffffff007fee7bc:
// 0xfffffff007fee7bc: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fee7c0
_n51_wifi_core_code_fffffff007fee7c0:
// 0xfffffff007fee7c0: ldr d0, [x8, #0xc40]
adrp x8, L_n51_core_helpers_const_fffffff007043c40@PAGE
add x8, x8, L_n51_core_helpers_const_fffffff007043c40@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff007fee7c4
_n51_wifi_core_code_fffffff007fee7c4:
// 0xfffffff007fee7c4: str d0, [x19, #0xf08]
str d0, [x19, #0xf08]
.globl _n51_wifi_core_code_fffffff007fee7c8
_n51_wifi_core_code_fffffff007fee7c8:
// 0xfffffff007fee7c8: strb wzr, [x19, #0xf04]
strb wzr, [x19, #0xf04]
.globl _n51_wifi_core_code_fffffff007fee7cc
_n51_wifi_core_code_fffffff007fee7cc:
// 0xfffffff007fee7cc: str wzr, [x19, #0xef0]
str wzr, [x19, #0xef0]
.globl _n51_wifi_core_code_fffffff007fee7d0
_n51_wifi_core_code_fffffff007fee7d0:
// 0xfffffff007fee7d0: str wzr, [x19, #0xf00]
str wzr, [x19, #0xf00]
.globl _n51_wifi_core_code_fffffff007fee7d4
_n51_wifi_core_code_fffffff007fee7d4:
// 0xfffffff007fee7d4: strh wzr, [x19, #0x52]
strh wzr, [x19, #0x52]
.globl _n51_wifi_core_code_fffffff007fee7d8
_n51_wifi_core_code_fffffff007fee7d8:
// 0xfffffff007fee7d8: mov w8, #0xee80
mov w8, #0xee80
.globl _n51_wifi_core_code_fffffff007fee7dc
_n51_wifi_core_code_fffffff007fee7dc:
// 0xfffffff007fee7dc: movk w8, #0x36, lsl #16
movk w8, #0x36, lsl #16
.globl _n51_wifi_core_code_fffffff007fee7e0
_n51_wifi_core_code_fffffff007fee7e0:
// 0xfffffff007fee7e0: str w8, [x19, #0xf24]
str w8, [x19, #0xf24]
.globl _n51_wifi_core_code_fffffff007fee7e4
_n51_wifi_core_code_fffffff007fee7e4:
// 0xfffffff007fee7e4: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007fee7e8
_n51_wifi_core_code_fffffff007fee7e8:
// 0xfffffff007fee7e8: ldr d0, [x8, #0xc48]
adrp x8, L_n51_core_helpers_const_fffffff007043c48@PAGE
add x8, x8, L_n51_core_helpers_const_fffffff007043c48@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff007fee7ec
_n51_wifi_core_code_fffffff007fee7ec:
// 0xfffffff007fee7ec: str d0, [x19, #0xf10]
str d0, [x19, #0xf10]
.globl _n51_wifi_core_code_fffffff007fee7f0
_n51_wifi_core_code_fffffff007fee7f0:
// 0xfffffff007fee7f0: add x0, x19, #0xf18
add x0, x19, #0xf18
.globl _n51_wifi_core_code_fffffff007fee7f4
_n51_wifi_core_code_fffffff007fee7f4:
// 0xfffffff007fee7f4: str xzr, [x19, #0xef8]
str xzr, [x19, #0xef8]
.globl _n51_wifi_core_code_fffffff007fee7f8
_n51_wifi_core_code_fffffff007fee7f8:
// 0xfffffff007fee7f8: mov w2, #2
mov w2, #2
.globl _n51_wifi_core_code_fffffff007fee7fc
_n51_wifi_core_code_fffffff007fee7fc:
// 0xfffffff007fee7fc: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007fee800
_n51_wifi_core_code_fffffff007fee800:
// 0xfffffff007fee800: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007fee804
_n51_wifi_core_code_fffffff007fee804:
// 0xfffffff007fee804: add x0, x19, #0xf1e
add x0, x19, #0xf1e
.globl _n51_wifi_core_code_fffffff007fee808
_n51_wifi_core_code_fffffff007fee808:
// 0xfffffff007fee808: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff007fee80c
_n51_wifi_core_code_fffffff007fee80c:
// 0xfffffff007fee80c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007fee810
_n51_wifi_core_code_fffffff007fee810:
// 0xfffffff007fee810: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007fee814
_n51_wifi_core_code_fffffff007fee814:
// 0xfffffff007fee814: mov w8, #0x28
mov w8, #0x28
.globl _n51_wifi_core_code_fffffff007fee818
_n51_wifi_core_code_fffffff007fee818:
// 0xfffffff007fee818: str w8, [x19, #0xf3c]
str w8, [x19, #0xf3c]
.globl _n51_wifi_core_code_fffffff007fee81c
_n51_wifi_core_code_fffffff007fee81c:
// 0xfffffff007fee81c: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff007fee820
_n51_wifi_core_code_fffffff007fee820:
// 0xfffffff007fee820: b #0xfffffff007fee934
b _n51_wifi_core_code_fffffff007fee934
.globl _n51_wifi_core_code_fffffff007fee824
_n51_wifi_core_code_fffffff007fee824:
// 0xfffffff007fee824: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fee828
_n51_wifi_core_code_fffffff007fee828:
// 0xfffffff007fee828: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff007fee82c
_n51_wifi_core_code_fffffff007fee82c:
// 0xfffffff007fee82c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee830
_n51_wifi_core_code_fffffff007fee830:
// 0xfffffff007fee830: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fee834
_n51_wifi_core_code_fffffff007fee834:
// 0xfffffff007fee834: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007fee838
_n51_wifi_core_code_fffffff007fee838:
// 0xfffffff007fee838: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fee83c
_n51_wifi_core_code_fffffff007fee83c:
// 0xfffffff007fee83c: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee840
_n51_wifi_core_code_fffffff007fee840:
// 0xfffffff007fee840: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee844
_n51_wifi_core_code_fffffff007fee844:
// 0xfffffff007fee844: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff007fee848
_n51_wifi_core_code_fffffff007fee848:
// 0xfffffff007fee848: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee84c
_n51_wifi_core_code_fffffff007fee84c:
// 0xfffffff007fee84c: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff007fee850
_n51_wifi_core_code_fffffff007fee850:
// 0xfffffff007fee850: b #0xfffffff007fee928
b _n51_wifi_core_code_fffffff007fee928
.globl _n51_wifi_core_code_fffffff007fee854
_n51_wifi_core_code_fffffff007fee854:
// 0xfffffff007fee854: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff007fee858
_n51_wifi_core_code_fffffff007fee858:
// 0xfffffff007fee858: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee85c
_n51_wifi_core_code_fffffff007fee85c:
// 0xfffffff007fee85c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee860
_n51_wifi_core_code_fffffff007fee860:
// 0xfffffff007fee860: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fee864
_n51_wifi_core_code_fffffff007fee864:
// 0xfffffff007fee864: b.lt #0xfffffff007fee928
b.lt _n51_wifi_core_code_fffffff007fee928
.globl _n51_wifi_core_code_fffffff007fee868
_n51_wifi_core_code_fffffff007fee868:
// 0xfffffff007fee868: mov w8, #0x3d
mov w8, #0x3d
.globl _n51_wifi_core_code_fffffff007fee86c
_n51_wifi_core_code_fffffff007fee86c:
// 0xfffffff007fee86c: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fee870
_n51_wifi_core_code_fffffff007fee870:
// 0xfffffff007fee870: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee874
_n51_wifi_core_code_fffffff007fee874:
// 0xfffffff007fee874: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee878
_n51_wifi_core_code_fffffff007fee878:
// 0xfffffff007fee878: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff007fee87c
_n51_wifi_core_code_fffffff007fee87c:
// 0xfffffff007fee87c: add x1, x1, #0x45a
adrp x1, L_n51_core_helpers_string_fffffff00725145a@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00725145a@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee880
_n51_wifi_core_code_fffffff007fee880:
// 0xfffffff007fee880: b #0xfffffff007fee95c
b _n51_wifi_core_code_fffffff007fee95c
.globl _n51_wifi_core_code_fffffff007fee884
_n51_wifi_core_code_fffffff007fee884:
// 0xfffffff007fee884: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff007fee888
_n51_wifi_core_code_fffffff007fee888:
// 0xfffffff007fee888: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee88c
_n51_wifi_core_code_fffffff007fee88c:
// 0xfffffff007fee88c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee890
_n51_wifi_core_code_fffffff007fee890:
// 0xfffffff007fee890: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fee894
_n51_wifi_core_code_fffffff007fee894:
// 0xfffffff007fee894: b.lt #0xfffffff007fee928
b.lt _n51_wifi_core_code_fffffff007fee928
.globl _n51_wifi_core_code_fffffff007fee898
_n51_wifi_core_code_fffffff007fee898:
// 0xfffffff007fee898: mov w8, #0x45
mov w8, #0x45
.globl _n51_wifi_core_code_fffffff007fee89c
_n51_wifi_core_code_fffffff007fee89c:
// 0xfffffff007fee89c: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fee8a0
_n51_wifi_core_code_fffffff007fee8a0:
// 0xfffffff007fee8a0: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee8a4
_n51_wifi_core_code_fffffff007fee8a4:
// 0xfffffff007fee8a4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee8a8
_n51_wifi_core_code_fffffff007fee8a8:
// 0xfffffff007fee8a8: adrp x1, #0xfffffff00724c000
nop
.globl _n51_wifi_core_code_fffffff007fee8ac
_n51_wifi_core_code_fffffff007fee8ac:
// 0xfffffff007fee8ac: add x1, x1, #0xdb
adrp x1, L_n51_core_helpers_string_fffffff00724c0db@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724c0db@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee8b0
_n51_wifi_core_code_fffffff007fee8b0:
// 0xfffffff007fee8b0: b #0xfffffff007fee95c
b _n51_wifi_core_code_fffffff007fee95c
.globl _n51_wifi_core_code_fffffff007fee8b4
_n51_wifi_core_code_fffffff007fee8b4:
// 0xfffffff007fee8b4: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff007fee8b8
_n51_wifi_core_code_fffffff007fee8b8:
// 0xfffffff007fee8b8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee8bc
_n51_wifi_core_code_fffffff007fee8bc:
// 0xfffffff007fee8bc: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee8c0
_n51_wifi_core_code_fffffff007fee8c0:
// 0xfffffff007fee8c0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fee8c4
_n51_wifi_core_code_fffffff007fee8c4:
// 0xfffffff007fee8c4: b.lt #0xfffffff007fee928
b.lt _n51_wifi_core_code_fffffff007fee928
.globl _n51_wifi_core_code_fffffff007fee8c8
_n51_wifi_core_code_fffffff007fee8c8:
// 0xfffffff007fee8c8: mov w8, #0x4e
mov w8, #0x4e
.globl _n51_wifi_core_code_fffffff007fee8cc
_n51_wifi_core_code_fffffff007fee8cc:
// 0xfffffff007fee8cc: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fee8d0
_n51_wifi_core_code_fffffff007fee8d0:
// 0xfffffff007fee8d0: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee8d4
_n51_wifi_core_code_fffffff007fee8d4:
// 0xfffffff007fee8d4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee8d8
_n51_wifi_core_code_fffffff007fee8d8:
// 0xfffffff007fee8d8: adrp x1, #0xfffffff00724c000
nop
.globl _n51_wifi_core_code_fffffff007fee8dc
_n51_wifi_core_code_fffffff007fee8dc:
// 0xfffffff007fee8dc: add x1, x1, #0x101
adrp x1, L_n51_core_helpers_string_fffffff00724c101@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724c101@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee8e0
_n51_wifi_core_code_fffffff007fee8e0:
// 0xfffffff007fee8e0: b #0xfffffff007fee95c
b _n51_wifi_core_code_fffffff007fee95c
.globl _n51_wifi_core_code_fffffff007fee8e4
_n51_wifi_core_code_fffffff007fee8e4:
// 0xfffffff007fee8e4: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff007fee8e8
_n51_wifi_core_code_fffffff007fee8e8:
// 0xfffffff007fee8e8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee8ec
_n51_wifi_core_code_fffffff007fee8ec:
// 0xfffffff007fee8ec: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee8f0
_n51_wifi_core_code_fffffff007fee8f0:
// 0xfffffff007fee8f0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fee8f4
_n51_wifi_core_code_fffffff007fee8f4:
// 0xfffffff007fee8f4: b.lt #0xfffffff007fee928
b.lt _n51_wifi_core_code_fffffff007fee928
.globl _n51_wifi_core_code_fffffff007fee8f8
_n51_wifi_core_code_fffffff007fee8f8:
// 0xfffffff007fee8f8: mov w8, #0x56
mov w8, #0x56
.globl _n51_wifi_core_code_fffffff007fee8fc
_n51_wifi_core_code_fffffff007fee8fc:
// 0xfffffff007fee8fc: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fee900
_n51_wifi_core_code_fffffff007fee900:
// 0xfffffff007fee900: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee904
_n51_wifi_core_code_fffffff007fee904:
// 0xfffffff007fee904: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee908
_n51_wifi_core_code_fffffff007fee908:
// 0xfffffff007fee908: adrp x1, #0xfffffff00723b000
nop
.globl _n51_wifi_core_code_fffffff007fee90c
_n51_wifi_core_code_fffffff007fee90c:
// 0xfffffff007fee90c: add x1, x1, #0x378
adrp x1, L_n51_core_helpers_string_fffffff00723b378@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00723b378@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee910
_n51_wifi_core_code_fffffff007fee910:
// 0xfffffff007fee910: b #0xfffffff007fee95c
b _n51_wifi_core_code_fffffff007fee95c
.globl _n51_wifi_core_code_fffffff007fee914
_n51_wifi_core_code_fffffff007fee914:
// 0xfffffff007fee914: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff007fee918
_n51_wifi_core_code_fffffff007fee918:
// 0xfffffff007fee918: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fee91c
_n51_wifi_core_code_fffffff007fee91c:
// 0xfffffff007fee91c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fee920
_n51_wifi_core_code_fffffff007fee920:
// 0xfffffff007fee920: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fee924
_n51_wifi_core_code_fffffff007fee924:
// 0xfffffff007fee924: b.ge #0xfffffff007fee944
b.ge _n51_wifi_core_code_fffffff007fee944
.globl _n51_wifi_core_code_fffffff007fee928
_n51_wifi_core_code_fffffff007fee928:
// 0xfffffff007fee928: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fee92c
_n51_wifi_core_code_fffffff007fee92c:
// 0xfffffff007fee92c: bl #0xfffffff007fee964
bl _n51_wifi_core_code_fffffff007fee964
.globl _n51_wifi_core_code_fffffff007fee930
_n51_wifi_core_code_fffffff007fee930:
// 0xfffffff007fee930: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fee934
_n51_wifi_core_code_fffffff007fee934:
// 0xfffffff007fee934: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fee938
_n51_wifi_core_code_fffffff007fee938:
// 0xfffffff007fee938: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fee93c
_n51_wifi_core_code_fffffff007fee93c:
// 0xfffffff007fee93c: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fee940
_n51_wifi_core_code_fffffff007fee940:
// 0xfffffff007fee940: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fee944
_n51_wifi_core_code_fffffff007fee944:
// 0xfffffff007fee944: mov w8, #0x60
mov w8, #0x60
.globl _n51_wifi_core_code_fffffff007fee948
_n51_wifi_core_code_fffffff007fee948:
// 0xfffffff007fee948: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fee94c
_n51_wifi_core_code_fffffff007fee94c:
// 0xfffffff007fee94c: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee950
_n51_wifi_core_code_fffffff007fee950:
// 0xfffffff007fee950: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fee954
_n51_wifi_core_code_fffffff007fee954:
// 0xfffffff007fee954: adrp x1, #0xfffffff00723b000
nop
.globl _n51_wifi_core_code_fffffff007fee958
_n51_wifi_core_code_fffffff007fee958:
// 0xfffffff007fee958: add x1, x1, #0x3a5
adrp x1, L_n51_core_helpers_string_fffffff00723b3a5@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00723b3a5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee95c
_n51_wifi_core_code_fffffff007fee95c:
// 0xfffffff007fee95c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007fee960
_n51_wifi_core_code_fffffff007fee960:
// 0xfffffff007fee960: b #0xfffffff007fee928
b _n51_wifi_core_code_fffffff007fee928
.globl _n51_wifi_core_code_fffffff00802c954
_n51_wifi_core_code_fffffff00802c954:
// 0xfffffff00802c954: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00802c958
_n51_wifi_core_code_fffffff00802c958:
// 0xfffffff00802c958: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802c95c
_n51_wifi_core_code_fffffff00802c95c:
// 0xfffffff00802c95c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00802c960
_n51_wifi_core_code_fffffff00802c960:
// 0xfffffff00802c960: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00802c964
_n51_wifi_core_code_fffffff00802c964:
// 0xfffffff00802c964: bl #0xfffffff00802cac0
bl _n51_wifi_core_code_fffffff00802cac0
.globl _n51_wifi_core_code_fffffff00802c968
_n51_wifi_core_code_fffffff00802c968:
// 0xfffffff00802c968: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00802c96c
_n51_wifi_core_code_fffffff00802c96c:
// 0xfffffff00802c96c: nop 
nop 
.globl _n51_wifi_core_code_fffffff00802c970
_n51_wifi_core_code_fffffff00802c970:
// 0xfffffff00802c970: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00802c974
_n51_wifi_core_code_fffffff00802c974:
// 0xfffffff00802c974: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00802c978
_n51_wifi_core_code_fffffff00802c978:
// 0xfffffff00802c978: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802c97c
_n51_wifi_core_code_fffffff00802c97c:
// 0xfffffff00802c97c: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00802c980
_n51_wifi_core_code_fffffff00802c980:
// 0xfffffff00802c980: br x1
br x1
.globl _n51_wifi_core_code_fffffff00802c984
_n51_wifi_core_code_fffffff00802c984:
// 0xfffffff00802c984: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00802c988
_n51_wifi_core_code_fffffff00802c988:
// 0xfffffff00802c988: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802c98c
_n51_wifi_core_code_fffffff00802c98c:
// 0xfffffff00802c98c: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802c990
_n51_wifi_core_code_fffffff00802c990:
// 0xfffffff00802c990: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00802c994
_n51_wifi_core_code_fffffff00802c994:
// 0xfffffff00802c994: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff00802c998
_n51_wifi_core_code_fffffff00802c998:
// 0xfffffff00802c998: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00802c99c
_n51_wifi_core_code_fffffff00802c99c:
// 0xfffffff00802c99c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00802c9a0
_n51_wifi_core_code_fffffff00802c9a0:
// 0xfffffff00802c9a0: nop 
nop 
.globl _n51_wifi_core_code_fffffff00802c9a4
_n51_wifi_core_code_fffffff00802c9a4:
// 0xfffffff00802c9a4: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00802c9a8
_n51_wifi_core_code_fffffff00802c9a8:
// 0xfffffff00802c9a8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00802c9ac
_n51_wifi_core_code_fffffff00802c9ac:
// 0xfffffff00802c9ac: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00802c9b0
_n51_wifi_core_code_fffffff00802c9b0:
// 0xfffffff00802c9b0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00802c9b4
_n51_wifi_core_code_fffffff00802c9b4:
// 0xfffffff00802c9b4: cbz x20, #0xfffffff00802ca90
cbz x20, _n51_wifi_core_code_fffffff00802ca90
.globl _n51_wifi_core_code_fffffff00802c9b8
_n51_wifi_core_code_fffffff00802c9b8:
// 0xfffffff00802c9b8: cbz w8, #0xfffffff00802ca90
cbz w8, _n51_wifi_core_code_fffffff00802ca90
.globl _n51_wifi_core_code_fffffff00802c9bc
_n51_wifi_core_code_fffffff00802c9bc:
// 0xfffffff00802c9bc: str x20, [x19, #0x10]
str x20, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00802c9c0
_n51_wifi_core_code_fffffff00802c9c0:
// 0xfffffff00802c9c0: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff00802c9c4
_n51_wifi_core_code_fffffff00802c9c4:
// 0xfffffff00802c9c4: str x0, [x19, #0x20]
str x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00802c9c8
_n51_wifi_core_code_fffffff00802c9c8:
// 0xfffffff00802c9c8: cbz x0, #0xfffffff00802ca10
cbz x0, _n51_wifi_core_code_fffffff00802ca10
.globl _n51_wifi_core_code_fffffff00802c9cc
_n51_wifi_core_code_fffffff00802c9cc:
// 0xfffffff00802c9cc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00802c9d0
_n51_wifi_core_code_fffffff00802c9d0:
// 0xfffffff00802c9d0: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00802c9d4
_n51_wifi_core_code_fffffff00802c9d4:
// 0xfffffff00802c9d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00802c9d8
_n51_wifi_core_code_fffffff00802c9d8:
// 0xfffffff00802c9d8: ldr x0, [x20, #0xa28]
ldr x0, [x20, #2632]
.globl _n51_wifi_core_code_fffffff00802c9dc
_n51_wifi_core_code_fffffff00802c9dc:
// 0xfffffff00802c9dc: str x0, [x19, #0x18]
str x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00802c9e0
_n51_wifi_core_code_fffffff00802c9e0:
// 0xfffffff00802c9e0: cbz x0, #0xfffffff00802ca40
cbz x0, _n51_wifi_core_code_fffffff00802ca40
.globl _n51_wifi_core_code_fffffff00802c9e4
_n51_wifi_core_code_fffffff00802c9e4:
// 0xfffffff00802c9e4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00802c9e8
_n51_wifi_core_code_fffffff00802c9e8:
// 0xfffffff00802c9e8: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00802c9ec
_n51_wifi_core_code_fffffff00802c9ec:
// 0xfffffff00802c9ec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00802c9f0
_n51_wifi_core_code_fffffff00802c9f0:
// 0xfffffff00802c9f0: ldr x0, [x20, #0xa50]
ldr x0, [x20, #2672]
.globl _n51_wifi_core_code_fffffff00802c9f4
_n51_wifi_core_code_fffffff00802c9f4:
// 0xfffffff00802c9f4: str x0, [x19, #0x30]
str x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00802c9f8
_n51_wifi_core_code_fffffff00802c9f8:
// 0xfffffff00802c9f8: cbz x0, #0xfffffff00802ca70
cbz x0, _n51_wifi_core_code_fffffff00802ca70
.globl _n51_wifi_core_code_fffffff00802c9fc
_n51_wifi_core_code_fffffff00802c9fc:
// 0xfffffff00802c9fc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00802ca00
_n51_wifi_core_code_fffffff00802ca00:
// 0xfffffff00802ca00: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00802ca04
_n51_wifi_core_code_fffffff00802ca04:
// 0xfffffff00802ca04: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00802ca08
_n51_wifi_core_code_fffffff00802ca08:
// 0xfffffff00802ca08: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00802ca0c
_n51_wifi_core_code_fffffff00802ca0c:
// 0xfffffff00802ca0c: b #0xfffffff00802ca90
b _n51_wifi_core_code_fffffff00802ca90
.globl _n51_wifi_core_code_fffffff00802ca10
_n51_wifi_core_code_fffffff00802ca10:
// 0xfffffff00802ca10: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00802ca14
_n51_wifi_core_code_fffffff00802ca14:
// 0xfffffff00802ca14: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff00802ca18
_n51_wifi_core_code_fffffff00802ca18:
// 0xfffffff00802ca18: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00802ca1c
_n51_wifi_core_code_fffffff00802ca1c:
// 0xfffffff00802ca1c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00802ca20
_n51_wifi_core_code_fffffff00802ca20:
// 0xfffffff00802ca20: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff00802ca24
_n51_wifi_core_code_fffffff00802ca24:
// 0xfffffff00802ca24: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00802ca28
_n51_wifi_core_code_fffffff00802ca28:
// 0xfffffff00802ca28: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802ca2c
_n51_wifi_core_code_fffffff00802ca2c:
// 0xfffffff00802ca2c: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802ca30
_n51_wifi_core_code_fffffff00802ca30:
// 0xfffffff00802ca30: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00802ca34
_n51_wifi_core_code_fffffff00802ca34:
// 0xfffffff00802ca34: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802ca38
_n51_wifi_core_code_fffffff00802ca38:
// 0xfffffff00802ca38: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff00802ca3c
_n51_wifi_core_code_fffffff00802ca3c:
// 0xfffffff00802ca3c: b #0xfffffff00802ca84
b _n51_wifi_core_code_fffffff00802ca84
.globl _n51_wifi_core_code_fffffff00802ca40
_n51_wifi_core_code_fffffff00802ca40:
// 0xfffffff00802ca40: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00802ca44
_n51_wifi_core_code_fffffff00802ca44:
// 0xfffffff00802ca44: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802ca48
_n51_wifi_core_code_fffffff00802ca48:
// 0xfffffff00802ca48: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802ca4c
_n51_wifi_core_code_fffffff00802ca4c:
// 0xfffffff00802ca4c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00802ca50
_n51_wifi_core_code_fffffff00802ca50:
// 0xfffffff00802ca50: b.lt #0xfffffff00802ca84
b.lt _n51_wifi_core_code_fffffff00802ca84
.globl _n51_wifi_core_code_fffffff00802ca54
_n51_wifi_core_code_fffffff00802ca54:
// 0xfffffff00802ca54: mov w8, #0x44
mov w8, #0x44
.globl _n51_wifi_core_code_fffffff00802ca58
_n51_wifi_core_code_fffffff00802ca58:
// 0xfffffff00802ca58: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00802ca5c
_n51_wifi_core_code_fffffff00802ca5c:
// 0xfffffff00802ca5c: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802ca60
_n51_wifi_core_code_fffffff00802ca60:
// 0xfffffff00802ca60: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802ca64
_n51_wifi_core_code_fffffff00802ca64:
// 0xfffffff00802ca64: adrp x1, #0xfffffff00724c000
nop
.globl _n51_wifi_core_code_fffffff00802ca68
_n51_wifi_core_code_fffffff00802ca68:
// 0xfffffff00802ca68: add x1, x1, #0xdb
adrp x1, L_n51_core_helpers_string_fffffff00724c0db@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724c0db@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802ca6c
_n51_wifi_core_code_fffffff00802ca6c:
// 0xfffffff00802ca6c: b #0xfffffff00802cab8
b _n51_wifi_core_code_fffffff00802cab8
.globl _n51_wifi_core_code_fffffff00802ca70
_n51_wifi_core_code_fffffff00802ca70:
// 0xfffffff00802ca70: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00802ca74
_n51_wifi_core_code_fffffff00802ca74:
// 0xfffffff00802ca74: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00802ca78
_n51_wifi_core_code_fffffff00802ca78:
// 0xfffffff00802ca78: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00802ca7c
_n51_wifi_core_code_fffffff00802ca7c:
// 0xfffffff00802ca7c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00802ca80
_n51_wifi_core_code_fffffff00802ca80:
// 0xfffffff00802ca80: b.ge #0xfffffff00802caa0
b.ge _n51_wifi_core_code_fffffff00802caa0
.globl _n51_wifi_core_code_fffffff00802ca84
_n51_wifi_core_code_fffffff00802ca84:
// 0xfffffff00802ca84: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00802ca88
_n51_wifi_core_code_fffffff00802ca88:
// 0xfffffff00802ca88: bl #0xfffffff00802cac0
bl _n51_wifi_core_code_fffffff00802cac0
.globl _n51_wifi_core_code_fffffff00802ca8c
_n51_wifi_core_code_fffffff00802ca8c:
// 0xfffffff00802ca8c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00802ca90
_n51_wifi_core_code_fffffff00802ca90:
// 0xfffffff00802ca90: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00802ca94
_n51_wifi_core_code_fffffff00802ca94:
// 0xfffffff00802ca94: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00802ca98
_n51_wifi_core_code_fffffff00802ca98:
// 0xfffffff00802ca98: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00802ca9c
_n51_wifi_core_code_fffffff00802ca9c:
// 0xfffffff00802ca9c: ret 
ret 
.globl _n51_wifi_core_code_fffffff00802caa0
_n51_wifi_core_code_fffffff00802caa0:
// 0xfffffff00802caa0: mov w8, #0x4c
mov w8, #0x4c
.globl _n51_wifi_core_code_fffffff00802caa4
_n51_wifi_core_code_fffffff00802caa4:
// 0xfffffff00802caa4: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00802caa8
_n51_wifi_core_code_fffffff00802caa8:
// 0xfffffff00802caa8: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802caac
_n51_wifi_core_code_fffffff00802caac:
// 0xfffffff00802caac: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00802cab0
_n51_wifi_core_code_fffffff00802cab0:
// 0xfffffff00802cab0: adrp x1, #0xfffffff00724c000
nop
.globl _n51_wifi_core_code_fffffff00802cab4
_n51_wifi_core_code_fffffff00802cab4:
// 0xfffffff00802cab4: add x1, x1, #0x101
adrp x1, L_n51_core_helpers_string_fffffff00724c101@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724c101@PAGEOFF
.globl _n51_wifi_core_code_fffffff00802cab8
_n51_wifi_core_code_fffffff00802cab8:
// 0xfffffff00802cab8: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00802cabc
_n51_wifi_core_code_fffffff00802cabc:
// 0xfffffff00802cabc: b #0xfffffff00802ca84
b _n51_wifi_core_code_fffffff00802ca84
.globl _n51_wifi_core_code_fffffff008033d94
_n51_wifi_core_code_fffffff008033d94:
// 0xfffffff008033d94: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008033d98
_n51_wifi_core_code_fffffff008033d98:
// 0xfffffff008033d98: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008033d9c
_n51_wifi_core_code_fffffff008033d9c:
// 0xfffffff008033d9c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008033da0
_n51_wifi_core_code_fffffff008033da0:
// 0xfffffff008033da0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008033da4
_n51_wifi_core_code_fffffff008033da4:
// 0xfffffff008033da4: bl #0xfffffff0080340b8
bl _n51_wifi_core_code_fffffff0080340b8
.globl _n51_wifi_core_code_fffffff008033da8
_n51_wifi_core_code_fffffff008033da8:
// 0xfffffff008033da8: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008033dac
_n51_wifi_core_code_fffffff008033dac:
// 0xfffffff008033dac: nop 
nop 
.globl _n51_wifi_core_code_fffffff008033db0
_n51_wifi_core_code_fffffff008033db0:
// 0xfffffff008033db0: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008033db4
_n51_wifi_core_code_fffffff008033db4:
// 0xfffffff008033db4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008033db8
_n51_wifi_core_code_fffffff008033db8:
// 0xfffffff008033db8: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008033dbc
_n51_wifi_core_code_fffffff008033dbc:
// 0xfffffff008033dbc: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008033dc0
_n51_wifi_core_code_fffffff008033dc0:
// 0xfffffff008033dc0: br x1
br x1
.globl _n51_wifi_core_code_fffffff008033dc4
_n51_wifi_core_code_fffffff008033dc4:
// 0xfffffff008033dc4: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008033dc8
_n51_wifi_core_code_fffffff008033dc8:
// 0xfffffff008033dc8: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008033dcc
_n51_wifi_core_code_fffffff008033dcc:
// 0xfffffff008033dcc: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008033dd0
_n51_wifi_core_code_fffffff008033dd0:
// 0xfffffff008033dd0: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008033dd4
_n51_wifi_core_code_fffffff008033dd4:
// 0xfffffff008033dd4: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff008033dd8
_n51_wifi_core_code_fffffff008033dd8:
// 0xfffffff008033dd8: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008033ddc
_n51_wifi_core_code_fffffff008033ddc:
// 0xfffffff008033ddc: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008033de0
_n51_wifi_core_code_fffffff008033de0:
// 0xfffffff008033de0: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008033de4
_n51_wifi_core_code_fffffff008033de4:
// 0xfffffff008033de4: nop 
nop 
.globl _n51_wifi_core_code_fffffff008033de8
_n51_wifi_core_code_fffffff008033de8:
// 0xfffffff008033de8: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008033dec
_n51_wifi_core_code_fffffff008033dec:
// 0xfffffff008033dec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008033df0
_n51_wifi_core_code_fffffff008033df0:
// 0xfffffff008033df0: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008033df4
_n51_wifi_core_code_fffffff008033df4:
// 0xfffffff008033df4: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008033df8
_n51_wifi_core_code_fffffff008033df8:
// 0xfffffff008033df8: cbz x20, #0xfffffff008034084
cbz x20, _n51_wifi_core_code_fffffff008034084
.globl _n51_wifi_core_code_fffffff008033dfc
_n51_wifi_core_code_fffffff008033dfc:
// 0xfffffff008033dfc: cbz w8, #0xfffffff008034084
cbz w8, _n51_wifi_core_code_fffffff008034084
.globl _n51_wifi_core_code_fffffff008033e00
_n51_wifi_core_code_fffffff008033e00:
// 0xfffffff008033e00: str x20, [x19, #0x10]
str x20, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008033e04
_n51_wifi_core_code_fffffff008033e04:
// 0xfffffff008033e04: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff008033e08
_n51_wifi_core_code_fffffff008033e08:
// 0xfffffff008033e08: str x0, [x19, #0x20]
str x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008033e0c
_n51_wifi_core_code_fffffff008033e0c:
// 0xfffffff008033e0c: cbz x0, #0xfffffff008033e74
cbz x0, _n51_wifi_core_code_fffffff008033e74
.globl _n51_wifi_core_code_fffffff008033e10
_n51_wifi_core_code_fffffff008033e10:
// 0xfffffff008033e10: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008033e14
_n51_wifi_core_code_fffffff008033e14:
// 0xfffffff008033e14: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff008033e18
_n51_wifi_core_code_fffffff008033e18:
// 0xfffffff008033e18: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008033e1c
_n51_wifi_core_code_fffffff008033e1c:
// 0xfffffff008033e1c: add x21, x19, #0x890
add x21, x19, #0x890
.globl _n51_wifi_core_code_fffffff008033e20
_n51_wifi_core_code_fffffff008033e20:
// 0xfffffff008033e20: adrp x0, #0xfffffff00724e000
nop
.globl _n51_wifi_core_code_fffffff008033e24
_n51_wifi_core_code_fffffff008033e24:
// 0xfffffff008033e24: add x0, x0, #0xc05
adrp x0, L_n51_core_helpers_string_fffffff00724ec05@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00724ec05@PAGEOFF
.globl _n51_wifi_core_code_fffffff008033e28
_n51_wifi_core_code_fffffff008033e28:
// 0xfffffff008033e28: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff008033e2c
_n51_wifi_core_code_fffffff008033e2c:
// 0xfffffff008033e2c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008033e30
_n51_wifi_core_code_fffffff008033e30:
// 0xfffffff008033e30: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff008033e34
_n51_wifi_core_code_fffffff008033e34:
// 0xfffffff008033e34: cbz w0, #0xfffffff008033ea4
cbz w0, _n51_wifi_core_code_fffffff008033ea4
.globl _n51_wifi_core_code_fffffff008033e38
_n51_wifi_core_code_fffffff008033e38:
// 0xfffffff008033e38: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008033e3c
_n51_wifi_core_code_fffffff008033e3c:
// 0xfffffff008033e3c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008033e40
_n51_wifi_core_code_fffffff008033e40:
// 0xfffffff008033e40: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008033e44
_n51_wifi_core_code_fffffff008033e44:
// 0xfffffff008033e44: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff008033e48
_n51_wifi_core_code_fffffff008033e48:
// 0xfffffff008033e48: b.lt #0xfffffff008033eac
b.lt _n51_wifi_core_code_fffffff008033eac
.globl _n51_wifi_core_code_fffffff008033e4c
_n51_wifi_core_code_fffffff008033e4c:
// 0xfffffff008033e4c: ldr w8, [x21]
ldr w8, [x21]
.globl _n51_wifi_core_code_fffffff008033e50
_n51_wifi_core_code_fffffff008033e50:
// 0xfffffff008033e50: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008033e54
_n51_wifi_core_code_fffffff008033e54:
// 0xfffffff008033e54: mov w8, #0x6d
mov w8, #0x6d
.globl _n51_wifi_core_code_fffffff008033e58
_n51_wifi_core_code_fffffff008033e58:
// 0xfffffff008033e58: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff008033e5c
_n51_wifi_core_code_fffffff008033e5c:
// 0xfffffff008033e5c: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff008033e60
_n51_wifi_core_code_fffffff008033e60:
// 0xfffffff008033e60: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008033e64
_n51_wifi_core_code_fffffff008033e64:
// 0xfffffff008033e64: adrp x1, #0xfffffff00724e000
nop
.globl _n51_wifi_core_code_fffffff008033e68
_n51_wifi_core_code_fffffff008033e68:
// 0xfffffff008033e68: add x1, x1, #0xc1c
adrp x1, L_n51_core_helpers_string_fffffff00724ec1c@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724ec1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008033e6c
_n51_wifi_core_code_fffffff008033e6c:
// 0xfffffff008033e6c: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff008033e70
_n51_wifi_core_code_fffffff008033e70:
// 0xfffffff008033e70: b #0xfffffff008033eac
b _n51_wifi_core_code_fffffff008033eac
.globl _n51_wifi_core_code_fffffff008033e74
_n51_wifi_core_code_fffffff008033e74:
// 0xfffffff008033e74: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008033e78
_n51_wifi_core_code_fffffff008033e78:
// 0xfffffff008033e78: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff008033e7c
_n51_wifi_core_code_fffffff008033e7c:
// 0xfffffff008033e7c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008033e80
_n51_wifi_core_code_fffffff008033e80:
// 0xfffffff008033e80: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008033e84
_n51_wifi_core_code_fffffff008033e84:
// 0xfffffff008033e84: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff008033e88
_n51_wifi_core_code_fffffff008033e88:
// 0xfffffff008033e88: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff008033e8c
_n51_wifi_core_code_fffffff008033e8c:
// 0xfffffff008033e8c: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff008033e90
_n51_wifi_core_code_fffffff008033e90:
// 0xfffffff008033e90: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff008033e94
_n51_wifi_core_code_fffffff008033e94:
// 0xfffffff008033e94: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008033e98
_n51_wifi_core_code_fffffff008033e98:
// 0xfffffff008033e98: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff008033e9c
_n51_wifi_core_code_fffffff008033e9c:
// 0xfffffff008033e9c: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff008033ea0
_n51_wifi_core_code_fffffff008033ea0:
// 0xfffffff008033ea0: b #0xfffffff008034078
b _n51_wifi_core_code_fffffff008034078
.globl _n51_wifi_core_code_fffffff008033ea4
_n51_wifi_core_code_fffffff008033ea4:
// 0xfffffff008033ea4: mov w8, #2
mov w8, #2
.globl _n51_wifi_core_code_fffffff008033ea8
_n51_wifi_core_code_fffffff008033ea8:
// 0xfffffff008033ea8: str w8, [x21]
str w8, [x21]
.globl _n51_wifi_core_code_fffffff008033eac
_n51_wifi_core_code_fffffff008033eac:
// 0xfffffff008033eac: ldr x0, [x20, #0xa28]
ldr x0, [x20, #2632]
.globl _n51_wifi_core_code_fffffff008033eb0
_n51_wifi_core_code_fffffff008033eb0:
// 0xfffffff008033eb0: str x0, [x19, #0x18]
str x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008033eb4
_n51_wifi_core_code_fffffff008033eb4:
// 0xfffffff008033eb4: cbz x0, #0xfffffff008033fa4
cbz x0, _n51_wifi_core_code_fffffff008033fa4
.globl _n51_wifi_core_code_fffffff008033eb8
_n51_wifi_core_code_fffffff008033eb8:
// 0xfffffff008033eb8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008033ebc
_n51_wifi_core_code_fffffff008033ebc:
// 0xfffffff008033ebc: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff008033ec0
_n51_wifi_core_code_fffffff008033ec0:
// 0xfffffff008033ec0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008033ec4
_n51_wifi_core_code_fffffff008033ec4:
// 0xfffffff008033ec4: ldr x0, [x20, #0xa78]
ldr x0, [x20, #2712]
.globl _n51_wifi_core_code_fffffff008033ec8
_n51_wifi_core_code_fffffff008033ec8:
// 0xfffffff008033ec8: str x0, [x19, #0x28]
str x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff008033ecc
_n51_wifi_core_code_fffffff008033ecc:
// 0xfffffff008033ecc: cbz x0, #0xfffffff008033fd4
cbz x0, _n51_wifi_core_code_fffffff008033fd4
.globl _n51_wifi_core_code_fffffff008033ed0
_n51_wifi_core_code_fffffff008033ed0:
// 0xfffffff008033ed0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008033ed4
_n51_wifi_core_code_fffffff008033ed4:
// 0xfffffff008033ed4: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff008033ed8
_n51_wifi_core_code_fffffff008033ed8:
// 0xfffffff008033ed8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008033edc
_n51_wifi_core_code_fffffff008033edc:
// 0xfffffff008033edc: add x20, x19, #0x884
add x20, x19, #0x884
.globl _n51_wifi_core_code_fffffff008033ee0
_n51_wifi_core_code_fffffff008033ee0:
// 0xfffffff008033ee0: adr x1, #0xfffffff0080341b4
adrp x1, _n51_wifi_core_code_fffffff0080341b4@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff0080341b4@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008033ee4
_n51_wifi_core_code_fffffff008033ee4:
// 0xfffffff008033ee4: nop 
nop 
.globl _n51_wifi_core_code_fffffff008033ee8
_n51_wifi_core_code_fffffff008033ee8:
// 0xfffffff008033ee8: mov w0, #8
mov w0, #8
.globl _n51_wifi_core_code_fffffff008033eec
_n51_wifi_core_code_fffffff008033eec:
// 0xfffffff008033eec: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff008033ef0
_n51_wifi_core_code_fffffff008033ef0:
// 0xfffffff008033ef0: bl #0xfffffff007c03134
bl __ZN12OSOrderedSet12withCapacityEjPFiPK15OSMetaClassBaseS2_PvES3_
.globl _n51_wifi_core_code_fffffff008033ef4
_n51_wifi_core_code_fffffff008033ef4:
// 0xfffffff008033ef4: str x0, [x19, #0x58]
str x0, [x19, #0x58]
.globl _n51_wifi_core_code_fffffff008033ef8
_n51_wifi_core_code_fffffff008033ef8:
// 0xfffffff008033ef8: cbz x0, #0xfffffff008034004
cbz x0, _n51_wifi_core_code_fffffff008034004
.globl _n51_wifi_core_code_fffffff008033efc
_n51_wifi_core_code_fffffff008033efc:
// 0xfffffff008033efc: adr x1, #0xfffffff0080341b4
adrp x1, _n51_wifi_core_code_fffffff0080341b4@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff0080341b4@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008033f00
_n51_wifi_core_code_fffffff008033f00:
// 0xfffffff008033f00: nop 
nop 
.globl _n51_wifi_core_code_fffffff008033f04
_n51_wifi_core_code_fffffff008033f04:
// 0xfffffff008033f04: mov w0, #8
mov w0, #8
.globl _n51_wifi_core_code_fffffff008033f08
_n51_wifi_core_code_fffffff008033f08:
// 0xfffffff008033f08: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff008033f0c
_n51_wifi_core_code_fffffff008033f0c:
// 0xfffffff008033f0c: bl #0xfffffff007c03134
bl __ZN12OSOrderedSet12withCapacityEjPFiPK15OSMetaClassBaseS2_PvES3_
.globl _n51_wifi_core_code_fffffff008033f10
_n51_wifi_core_code_fffffff008033f10:
// 0xfffffff008033f10: str x0, [x19, #0x60]
str x0, [x19, #0x60]
.globl _n51_wifi_core_code_fffffff008033f14
_n51_wifi_core_code_fffffff008033f14:
// 0xfffffff008033f14: cbz x0, #0xfffffff008034034
cbz x0, _n51_wifi_core_code_fffffff008034034
.globl _n51_wifi_core_code_fffffff008033f18
_n51_wifi_core_code_fffffff008033f18:
// 0xfffffff008033f18: adr x1, #0xfffffff008034250
adrp x1, _n51_wifi_core_code_fffffff008034250@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008034250@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008033f1c
_n51_wifi_core_code_fffffff008033f1c:
// 0xfffffff008033f1c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008033f20
_n51_wifi_core_code_fffffff008033f20:
// 0xfffffff008033f20: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008033f24
_n51_wifi_core_code_fffffff008033f24:
// 0xfffffff008033f24: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff008033f28
_n51_wifi_core_code_fffffff008033f28:
// 0xfffffff008033f28: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff008033f2c
_n51_wifi_core_code_fffffff008033f2c:
// 0xfffffff008033f2c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008033f30
_n51_wifi_core_code_fffffff008033f30:
// 0xfffffff008033f30: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008033f34
_n51_wifi_core_code_fffffff008033f34:
// 0xfffffff008033f34: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff008033f38
_n51_wifi_core_code_fffffff008033f38:
// 0xfffffff008033f38: str x0, [x19, #0x30]
str x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008033f3c
_n51_wifi_core_code_fffffff008033f3c:
// 0xfffffff008033f3c: cbz x0, #0xfffffff008034064
cbz x0, _n51_wifi_core_code_fffffff008034064
.globl _n51_wifi_core_code_fffffff008033f40
_n51_wifi_core_code_fffffff008033f40:
// 0xfffffff008033f40: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008033f44
_n51_wifi_core_code_fffffff008033f44:
// 0xfffffff008033f44: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008033f48
_n51_wifi_core_code_fffffff008033f48:
// 0xfffffff008033f48: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff008033f4c
_n51_wifi_core_code_fffffff008033f4c:
// 0xfffffff008033f4c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008033f50
_n51_wifi_core_code_fffffff008033f50:
// 0xfffffff008033f50: ldr x1, [x19, #0x30]
ldr x1, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008033f54
_n51_wifi_core_code_fffffff008033f54:
// 0xfffffff008033f54: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008033f58
_n51_wifi_core_code_fffffff008033f58:
// 0xfffffff008033f58: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008033f5c
_n51_wifi_core_code_fffffff008033f5c:
// 0xfffffff008033f5c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008033f60
_n51_wifi_core_code_fffffff008033f60:
// 0xfffffff008033f60: str wzr, [x19, #0x894]
str wzr, [x19, #0x894]
.globl _n51_wifi_core_code_fffffff008033f64
_n51_wifi_core_code_fffffff008033f64:
// 0xfffffff008033f64: mov w8, #-0x80000000
mov w8, #-0x80000000
.globl _n51_wifi_core_code_fffffff008033f68
_n51_wifi_core_code_fffffff008033f68:
// 0xfffffff008033f68: str w8, [x19, #0x880]
str w8, [x19, #0x880]
.globl _n51_wifi_core_code_fffffff008033f6c
_n51_wifi_core_code_fffffff008033f6c:
// 0xfffffff008033f6c: mov w8, #0x4e20
mov w8, #0x4e20
.globl _n51_wifi_core_code_fffffff008033f70
_n51_wifi_core_code_fffffff008033f70:
// 0xfffffff008033f70: str w8, [x19, #0x878]
str w8, [x19, #0x878]
.globl _n51_wifi_core_code_fffffff008033f74
_n51_wifi_core_code_fffffff008033f74:
// 0xfffffff008033f74: ldr x8, [x19, #0x28]
ldr x8, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff008033f78
_n51_wifi_core_code_fffffff008033f78:
// 0xfffffff008033f78: ldr w8, [x8, #0x58]
ldr w8, [x8, #0x58]
.globl _n51_wifi_core_code_fffffff008033f7c
_n51_wifi_core_code_fffffff008033f7c:
// 0xfffffff008033f7c: str w8, [x20]
str w8, [x20]
.globl _n51_wifi_core_code_fffffff008033f80
_n51_wifi_core_code_fffffff008033f80:
// 0xfffffff008033f80: ldr x8, [x19, #0x18]
ldr x8, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008033f84
_n51_wifi_core_code_fffffff008033f84:
// 0xfffffff008033f84: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff008033f88
_n51_wifi_core_code_fffffff008033f88:
// 0xfffffff008033f88: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008033f8c
_n51_wifi_core_code_fffffff008033f8c:
// 0xfffffff008033f8c: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff008033f90
_n51_wifi_core_code_fffffff008033f90:
// 0xfffffff008033f90: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008033f94
_n51_wifi_core_code_fffffff008033f94:
// 0xfffffff008033f94: sub w8, w0, #0x10
sub w8, w0, #0x10
.globl _n51_wifi_core_code_fffffff008033f98
_n51_wifi_core_code_fffffff008033f98:
// 0xfffffff008033f98: str w8, [x19, #0x68]
str w8, [x19, #0x68]
.globl _n51_wifi_core_code_fffffff008033f9c
_n51_wifi_core_code_fffffff008033f9c:
// 0xfffffff008033f9c: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff008033fa0
_n51_wifi_core_code_fffffff008033fa0:
// 0xfffffff008033fa0: b #0xfffffff008034084
b _n51_wifi_core_code_fffffff008034084
.globl _n51_wifi_core_code_fffffff008033fa4
_n51_wifi_core_code_fffffff008033fa4:
// 0xfffffff008033fa4: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008033fa8
_n51_wifi_core_code_fffffff008033fa8:
// 0xfffffff008033fa8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008033fac
_n51_wifi_core_code_fffffff008033fac:
// 0xfffffff008033fac: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008033fb0
_n51_wifi_core_code_fffffff008033fb0:
// 0xfffffff008033fb0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008033fb4
_n51_wifi_core_code_fffffff008033fb4:
// 0xfffffff008033fb4: b.lt #0xfffffff008034078
b.lt _n51_wifi_core_code_fffffff008034078
.globl _n51_wifi_core_code_fffffff008033fb8
_n51_wifi_core_code_fffffff008033fb8:
// 0xfffffff008033fb8: mov w8, #0x74
mov w8, #0x74
.globl _n51_wifi_core_code_fffffff008033fbc
_n51_wifi_core_code_fffffff008033fbc:
// 0xfffffff008033fbc: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff008033fc0
_n51_wifi_core_code_fffffff008033fc0:
// 0xfffffff008033fc0: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff008033fc4
_n51_wifi_core_code_fffffff008033fc4:
// 0xfffffff008033fc4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008033fc8
_n51_wifi_core_code_fffffff008033fc8:
// 0xfffffff008033fc8: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff008033fcc
_n51_wifi_core_code_fffffff008033fcc:
// 0xfffffff008033fcc: add x1, x1, #0x5b8
adrp x1, L_n51_core_helpers_string_fffffff0072555b8@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072555b8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008033fd0
_n51_wifi_core_code_fffffff008033fd0:
// 0xfffffff008033fd0: b #0xfffffff0080340b0
b _n51_wifi_core_code_fffffff0080340b0
.globl _n51_wifi_core_code_fffffff008033fd4
_n51_wifi_core_code_fffffff008033fd4:
// 0xfffffff008033fd4: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008033fd8
_n51_wifi_core_code_fffffff008033fd8:
// 0xfffffff008033fd8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008033fdc
_n51_wifi_core_code_fffffff008033fdc:
// 0xfffffff008033fdc: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008033fe0
_n51_wifi_core_code_fffffff008033fe0:
// 0xfffffff008033fe0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008033fe4
_n51_wifi_core_code_fffffff008033fe4:
// 0xfffffff008033fe4: b.lt #0xfffffff008034078
b.lt _n51_wifi_core_code_fffffff008034078
.globl _n51_wifi_core_code_fffffff008033fe8
_n51_wifi_core_code_fffffff008033fe8:
// 0xfffffff008033fe8: mov w8, #0x7c
mov w8, #0x7c
.globl _n51_wifi_core_code_fffffff008033fec
_n51_wifi_core_code_fffffff008033fec:
// 0xfffffff008033fec: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff008033ff0
_n51_wifi_core_code_fffffff008033ff0:
// 0xfffffff008033ff0: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff008033ff4
_n51_wifi_core_code_fffffff008033ff4:
// 0xfffffff008033ff4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008033ff8
_n51_wifi_core_code_fffffff008033ff8:
// 0xfffffff008033ff8: adrp x1, #0xfffffff00724e000
nop
.globl _n51_wifi_core_code_fffffff008033ffc
_n51_wifi_core_code_fffffff008033ffc:
// 0xfffffff008033ffc: add x1, x1, #0xc3d
adrp x1, L_n51_core_helpers_string_fffffff00724ec3d@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724ec3d@PAGEOFF
.globl _n51_wifi_core_code_fffffff008034000
_n51_wifi_core_code_fffffff008034000:
// 0xfffffff008034000: b #0xfffffff0080340b0
b _n51_wifi_core_code_fffffff0080340b0
.globl _n51_wifi_core_code_fffffff008034004
_n51_wifi_core_code_fffffff008034004:
// 0xfffffff008034004: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008034008
_n51_wifi_core_code_fffffff008034008:
// 0xfffffff008034008: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803400c
_n51_wifi_core_code_fffffff00803400c:
// 0xfffffff00803400c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008034010
_n51_wifi_core_code_fffffff008034010:
// 0xfffffff008034010: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008034014
_n51_wifi_core_code_fffffff008034014:
// 0xfffffff008034014: b.lt #0xfffffff008034078
b.lt _n51_wifi_core_code_fffffff008034078
.globl _n51_wifi_core_code_fffffff008034018
_n51_wifi_core_code_fffffff008034018:
// 0xfffffff008034018: mov w8, #0x84
mov w8, #0x84
.globl _n51_wifi_core_code_fffffff00803401c
_n51_wifi_core_code_fffffff00803401c:
// 0xfffffff00803401c: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff008034020
_n51_wifi_core_code_fffffff008034020:
// 0xfffffff008034020: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff008034024
_n51_wifi_core_code_fffffff008034024:
// 0xfffffff008034024: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008034028
_n51_wifi_core_code_fffffff008034028:
// 0xfffffff008034028: adrp x1, #0xfffffff00724e000
nop
.globl _n51_wifi_core_code_fffffff00803402c
_n51_wifi_core_code_fffffff00803402c:
// 0xfffffff00803402c: add x1, x1, #0xc62
adrp x1, L_n51_core_helpers_string_fffffff00724ec62@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724ec62@PAGEOFF
.globl _n51_wifi_core_code_fffffff008034030
_n51_wifi_core_code_fffffff008034030:
// 0xfffffff008034030: b #0xfffffff0080340b0
b _n51_wifi_core_code_fffffff0080340b0
.globl _n51_wifi_core_code_fffffff008034034
_n51_wifi_core_code_fffffff008034034:
// 0xfffffff008034034: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008034038
_n51_wifi_core_code_fffffff008034038:
// 0xfffffff008034038: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803403c
_n51_wifi_core_code_fffffff00803403c:
// 0xfffffff00803403c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008034040
_n51_wifi_core_code_fffffff008034040:
// 0xfffffff008034040: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008034044
_n51_wifi_core_code_fffffff008034044:
// 0xfffffff008034044: b.lt #0xfffffff008034078
b.lt _n51_wifi_core_code_fffffff008034078
.globl _n51_wifi_core_code_fffffff008034048
_n51_wifi_core_code_fffffff008034048:
// 0xfffffff008034048: mov w8, #0x8a
mov w8, #0x8a
.globl _n51_wifi_core_code_fffffff00803404c
_n51_wifi_core_code_fffffff00803404c:
// 0xfffffff00803404c: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff008034050
_n51_wifi_core_code_fffffff008034050:
// 0xfffffff008034050: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff008034054
_n51_wifi_core_code_fffffff008034054:
// 0xfffffff008034054: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008034058
_n51_wifi_core_code_fffffff008034058:
// 0xfffffff008034058: adrp x1, #0xfffffff00724e000
nop
.globl _n51_wifi_core_code_fffffff00803405c
_n51_wifi_core_code_fffffff00803405c:
// 0xfffffff00803405c: add x1, x1, #0xc90
adrp x1, L_n51_core_helpers_string_fffffff00724ec90@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724ec90@PAGEOFF
.globl _n51_wifi_core_code_fffffff008034060
_n51_wifi_core_code_fffffff008034060:
// 0xfffffff008034060: b #0xfffffff0080340b0
b _n51_wifi_core_code_fffffff0080340b0
.globl _n51_wifi_core_code_fffffff008034064
_n51_wifi_core_code_fffffff008034064:
// 0xfffffff008034064: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff008034068
_n51_wifi_core_code_fffffff008034068:
// 0xfffffff008034068: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803406c
_n51_wifi_core_code_fffffff00803406c:
// 0xfffffff00803406c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008034070
_n51_wifi_core_code_fffffff008034070:
// 0xfffffff008034070: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008034074
_n51_wifi_core_code_fffffff008034074:
// 0xfffffff008034074: b.ge #0xfffffff008034098
b.ge _n51_wifi_core_code_fffffff008034098
.globl _n51_wifi_core_code_fffffff008034078
_n51_wifi_core_code_fffffff008034078:
// 0xfffffff008034078: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803407c
_n51_wifi_core_code_fffffff00803407c:
// 0xfffffff00803407c: bl #0xfffffff0080340b8
bl _n51_wifi_core_code_fffffff0080340b8
.globl _n51_wifi_core_code_fffffff008034080
_n51_wifi_core_code_fffffff008034080:
// 0xfffffff008034080: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008034084
_n51_wifi_core_code_fffffff008034084:
// 0xfffffff008034084: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008034088
_n51_wifi_core_code_fffffff008034088:
// 0xfffffff008034088: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00803408c
_n51_wifi_core_code_fffffff00803408c:
// 0xfffffff00803408c: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008034090
_n51_wifi_core_code_fffffff008034090:
// 0xfffffff008034090: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008034094
_n51_wifi_core_code_fffffff008034094:
// 0xfffffff008034094: ret 
ret 
.globl _n51_wifi_core_code_fffffff008034098
_n51_wifi_core_code_fffffff008034098:
// 0xfffffff008034098: mov w8, #0x93
mov w8, #0x93
.globl _n51_wifi_core_code_fffffff00803409c
_n51_wifi_core_code_fffffff00803409c:
// 0xfffffff00803409c: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff0080340a0
_n51_wifi_core_code_fffffff0080340a0:
// 0xfffffff0080340a0: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080340a4
_n51_wifi_core_code_fffffff0080340a4:
// 0xfffffff0080340a4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080340a8
_n51_wifi_core_code_fffffff0080340a8:
// 0xfffffff0080340a8: adrp x1, #0xfffffff00724e000
nop
.globl _n51_wifi_core_code_fffffff0080340ac
_n51_wifi_core_code_fffffff0080340ac:
// 0xfffffff0080340ac: add x1, x1, #0xcc0
adrp x1, L_n51_core_helpers_string_fffffff00724ecc0@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00724ecc0@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080340b0
_n51_wifi_core_code_fffffff0080340b0:
// 0xfffffff0080340b0: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff0080340b4
_n51_wifi_core_code_fffffff0080340b4:
// 0xfffffff0080340b4: b #0xfffffff008034078
b _n51_wifi_core_code_fffffff008034078
.globl _n51_wifi_core_code_fffffff0080380d0
_n51_wifi_core_code_fffffff0080380d0:
// 0xfffffff0080380d0: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080380d4
_n51_wifi_core_code_fffffff0080380d4:
// 0xfffffff0080380d4: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080380d8
_n51_wifi_core_code_fffffff0080380d8:
// 0xfffffff0080380d8: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080380dc
_n51_wifi_core_code_fffffff0080380dc:
// 0xfffffff0080380dc: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080380e0
_n51_wifi_core_code_fffffff0080380e0:
// 0xfffffff0080380e0: ldr x0, [x0, #0x5c8]
ldr x0, [x0, #0x5c8]
.globl _n51_wifi_core_code_fffffff0080380e4
_n51_wifi_core_code_fffffff0080380e4:
// 0xfffffff0080380e4: cbz x0, #0xfffffff0080380f4
cbz x0, _n51_wifi_core_code_fffffff0080380f4
.globl _n51_wifi_core_code_fffffff0080380e8
_n51_wifi_core_code_fffffff0080380e8:
// 0xfffffff0080380e8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080380ec
_n51_wifi_core_code_fffffff0080380ec:
// 0xfffffff0080380ec: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff0080380f0
_n51_wifi_core_code_fffffff0080380f0:
// 0xfffffff0080380f0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080380f4
_n51_wifi_core_code_fffffff0080380f4:
// 0xfffffff0080380f4: str xzr, [x19, #0x5c8]
str xzr, [x19, #0x5c8]
.globl _n51_wifi_core_code_fffffff0080380f8
_n51_wifi_core_code_fffffff0080380f8:
// 0xfffffff0080380f8: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff0080380fc
_n51_wifi_core_code_fffffff0080380fc:
// 0xfffffff0080380fc: nop 
nop 
.globl _n51_wifi_core_code_fffffff008038100
_n51_wifi_core_code_fffffff008038100:
// 0xfffffff008038100: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008038104
_n51_wifi_core_code_fffffff008038104:
// 0xfffffff008038104: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008038108
_n51_wifi_core_code_fffffff008038108:
// 0xfffffff008038108: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803810c
_n51_wifi_core_code_fffffff00803810c:
// 0xfffffff00803810c: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008038110
_n51_wifi_core_code_fffffff008038110:
// 0xfffffff008038110: br x1
br x1
.globl _n51_wifi_core_code_fffffff008038114
_n51_wifi_core_code_fffffff008038114:
// 0xfffffff008038114: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008038118
_n51_wifi_core_code_fffffff008038118:
// 0xfffffff008038118: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803811c
_n51_wifi_core_code_fffffff00803811c:
// 0xfffffff00803811c: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038120
_n51_wifi_core_code_fffffff008038120:
// 0xfffffff008038120: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008038124
_n51_wifi_core_code_fffffff008038124:
// 0xfffffff008038124: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008038128
_n51_wifi_core_code_fffffff008038128:
// 0xfffffff008038128: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff00803812c
_n51_wifi_core_code_fffffff00803812c:
// 0xfffffff00803812c: mov x24, x5
mov x24, x5
.globl _n51_wifi_core_code_fffffff008038130
_n51_wifi_core_code_fffffff008038130:
// 0xfffffff008038130: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff008038134
_n51_wifi_core_code_fffffff008038134:
// 0xfffffff008038134: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff008038138
_n51_wifi_core_code_fffffff008038138:
// 0xfffffff008038138: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff00803813c
_n51_wifi_core_code_fffffff00803813c:
// 0xfffffff00803813c: mov x23, x1
mov x23, x1
.globl _n51_wifi_core_code_fffffff008038140
_n51_wifi_core_code_fffffff008038140:
// 0xfffffff008038140: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008038144
_n51_wifi_core_code_fffffff008038144:
// 0xfffffff008038144: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008038148
_n51_wifi_core_code_fffffff008038148:
// 0xfffffff008038148: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803814c
_n51_wifi_core_code_fffffff00803814c:
// 0xfffffff00803814c: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008038150
_n51_wifi_core_code_fffffff008038150:
// 0xfffffff008038150: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038154
_n51_wifi_core_code_fffffff008038154:
// 0xfffffff008038154: cbz w0, #0xfffffff0080381d4
cbz w0, _n51_wifi_core_code_fffffff0080381d4
.globl _n51_wifi_core_code_fffffff008038158
_n51_wifi_core_code_fffffff008038158:
// 0xfffffff008038158: strh wzr, [x21, #0x4c8]
strh wzr, [x21, #0x4c8]
.globl _n51_wifi_core_code_fffffff00803815c
_n51_wifi_core_code_fffffff00803815c:
// 0xfffffff00803815c: strb wzr, [x21, #0x4ca]
strb wzr, [x21, #0x4ca]
.globl _n51_wifi_core_code_fffffff008038160
_n51_wifi_core_code_fffffff008038160:
// 0xfffffff008038160: str x24, [x21, #0x5c8]
str x24, [x21, #0x5c8]
.globl _n51_wifi_core_code_fffffff008038164
_n51_wifi_core_code_fffffff008038164:
// 0xfffffff008038164: cbz x24, #0xfffffff0080381a8
cbz x24, _n51_wifi_core_code_fffffff0080381a8
.globl _n51_wifi_core_code_fffffff008038168
_n51_wifi_core_code_fffffff008038168:
// 0xfffffff008038168: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff00803816c
_n51_wifi_core_code_fffffff00803816c:
// 0xfffffff00803816c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff008038170
_n51_wifi_core_code_fffffff008038170:
// 0xfffffff008038170: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038174
_n51_wifi_core_code_fffffff008038174:
// 0xfffffff008038174: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038178
_n51_wifi_core_code_fffffff008038178:
// 0xfffffff008038178: strb wzr, [x21, #0x8d]
strb wzr, [x21, #0x8d]
.globl _n51_wifi_core_code_fffffff00803817c
_n51_wifi_core_code_fffffff00803817c:
// 0xfffffff00803817c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008038180
_n51_wifi_core_code_fffffff008038180:
// 0xfffffff008038180: mov x1, x23
mov x1, x23
.globl _n51_wifi_core_code_fffffff008038184
_n51_wifi_core_code_fffffff008038184:
// 0xfffffff008038184: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008038188
_n51_wifi_core_code_fffffff008038188:
// 0xfffffff008038188: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff00803818c
_n51_wifi_core_code_fffffff00803818c:
// 0xfffffff00803818c: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff008038190
_n51_wifi_core_code_fffffff008038190:
// 0xfffffff008038190: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008038194
_n51_wifi_core_code_fffffff008038194:
// 0xfffffff008038194: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008038198
_n51_wifi_core_code_fffffff008038198:
// 0xfffffff008038198: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00803819c
_n51_wifi_core_code_fffffff00803819c:
// 0xfffffff00803819c: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080381a0
_n51_wifi_core_code_fffffff0080381a0:
// 0xfffffff0080381a0: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080381a4
_n51_wifi_core_code_fffffff0080381a4:
// 0xfffffff0080381a4: b #0xfffffff008039138
b _n51_wifi_core_code_fffffff008039138
.globl _n51_wifi_core_code_fffffff0080381a8
_n51_wifi_core_code_fffffff0080381a8:
// 0xfffffff0080381a8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff0080381ac
_n51_wifi_core_code_fffffff0080381ac:
// 0xfffffff0080381ac: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff0080381b0
_n51_wifi_core_code_fffffff0080381b0:
// 0xfffffff0080381b0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080381b4
_n51_wifi_core_code_fffffff0080381b4:
// 0xfffffff0080381b4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080381b8
_n51_wifi_core_code_fffffff0080381b8:
// 0xfffffff0080381b8: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff0080381bc
_n51_wifi_core_code_fffffff0080381bc:
// 0xfffffff0080381bc: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff0080381c0
_n51_wifi_core_code_fffffff0080381c0:
// 0xfffffff0080381c0: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080381c4
_n51_wifi_core_code_fffffff0080381c4:
// 0xfffffff0080381c4: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080381c8
_n51_wifi_core_code_fffffff0080381c8:
// 0xfffffff0080381c8: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080381cc
_n51_wifi_core_code_fffffff0080381cc:
// 0xfffffff0080381cc: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080381d0
_n51_wifi_core_code_fffffff0080381d0:
// 0xfffffff0080381d0: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff0080381d4
_n51_wifi_core_code_fffffff0080381d4:
// 0xfffffff0080381d4: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080381d8
_n51_wifi_core_code_fffffff0080381d8:
// 0xfffffff0080381d8: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080381dc
_n51_wifi_core_code_fffffff0080381dc:
// 0xfffffff0080381dc: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080381e0
_n51_wifi_core_code_fffffff0080381e0:
// 0xfffffff0080381e0: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080381e4
_n51_wifi_core_code_fffffff0080381e4:
// 0xfffffff0080381e4: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080381e8
_n51_wifi_core_code_fffffff0080381e8:
// 0xfffffff0080381e8: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080381ec
_n51_wifi_core_code_fffffff0080381ec:
// 0xfffffff0080381ec: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080381f0
_n51_wifi_core_code_fffffff0080381f0:
// 0xfffffff0080381f0: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080381f4
_n51_wifi_core_code_fffffff0080381f4:
// 0xfffffff0080381f4: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080381f8
_n51_wifi_core_code_fffffff0080381f8:
// 0xfffffff0080381f8: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080381fc
_n51_wifi_core_code_fffffff0080381fc:
// 0xfffffff0080381fc: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008038200
_n51_wifi_core_code_fffffff008038200:
// 0xfffffff008038200: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008038204
_n51_wifi_core_code_fffffff008038204:
// 0xfffffff008038204: ldr x8, [x8, #0x200]
ldr x8, [x8, #520]
.globl _n51_wifi_core_code_fffffff008038208
_n51_wifi_core_code_fffffff008038208:
// 0xfffffff008038208: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803820c
_n51_wifi_core_code_fffffff00803820c:
// 0xfffffff00803820c: str w0, [x19, #0x80]
str w0, [x19, #0x80]
.globl _n51_wifi_core_code_fffffff008038210
_n51_wifi_core_code_fffffff008038210:
// 0xfffffff008038210: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008038214
_n51_wifi_core_code_fffffff008038214:
// 0xfffffff008038214: strb w8, [x19, #0x4cb]
strb w8, [x19, #0x4cb]
.globl _n51_wifi_core_code_fffffff008038218
_n51_wifi_core_code_fffffff008038218:
// 0xfffffff008038218: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803821c
_n51_wifi_core_code_fffffff00803821c:
// 0xfffffff00803821c: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008038220
_n51_wifi_core_code_fffffff008038220:
// 0xfffffff008038220: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038224
_n51_wifi_core_code_fffffff008038224:
// 0xfffffff008038224: strb wzr, [x0, #0x4cb]
strb wzr, [x0, #0x4cb]
.globl _n51_wifi_core_code_fffffff008038228
_n51_wifi_core_code_fffffff008038228:
// 0xfffffff008038228: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803822c
_n51_wifi_core_code_fffffff00803822c:
// 0xfffffff00803822c: ldrb w0, [x0, #0x4cb]
ldrb w0, [x0, #0x4cb]
.globl _n51_wifi_core_code_fffffff008038230
_n51_wifi_core_code_fffffff008038230:
// 0xfffffff008038230: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038234
_n51_wifi_core_code_fffffff008038234:
// 0xfffffff008038234: add x0, x0, #0xc
add x0, x0, #0xc
.globl _n51_wifi_core_code_fffffff008038238
_n51_wifi_core_code_fffffff008038238:
// 0xfffffff008038238: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803823c
_n51_wifi_core_code_fffffff00803823c:
// 0xfffffff00803823c: add x0, x0, #0x2e
add x0, x0, #0x2e
.globl _n51_wifi_core_code_fffffff008038240
_n51_wifi_core_code_fffffff008038240:
// 0xfffffff008038240: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038244
_n51_wifi_core_code_fffffff008038244:
// 0xfffffff008038244: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008038248
_n51_wifi_core_code_fffffff008038248:
// 0xfffffff008038248: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00803824c
_n51_wifi_core_code_fffffff00803824c:
// 0xfffffff00803824c: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008038250
_n51_wifi_core_code_fffffff008038250:
// 0xfffffff008038250: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008038254
_n51_wifi_core_code_fffffff008038254:
// 0xfffffff008038254: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff008038258
_n51_wifi_core_code_fffffff008038258:
// 0xfffffff008038258: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00803825c
_n51_wifi_core_code_fffffff00803825c:
// 0xfffffff00803825c: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008038260
_n51_wifi_core_code_fffffff008038260:
// 0xfffffff008038260: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008038264
_n51_wifi_core_code_fffffff008038264:
// 0xfffffff008038264: add x22, x0, #0xc
add x22, x0, #0xc
.globl _n51_wifi_core_code_fffffff008038268
_n51_wifi_core_code_fffffff008038268:
// 0xfffffff008038268: ldrb w8, [x0, #0x2d]
ldrb w8, [x0, #0x2d]
.globl _n51_wifi_core_code_fffffff00803826c
_n51_wifi_core_code_fffffff00803826c:
// 0xfffffff00803826c: cbz w8, #0xfffffff008038288
cbz w8, _n51_wifi_core_code_fffffff008038288
.globl _n51_wifi_core_code_fffffff008038270
_n51_wifi_core_code_fffffff008038270:
// 0xfffffff008038270: ldrb w9, [x22]
ldrb w9, [x22]
.globl _n51_wifi_core_code_fffffff008038274
_n51_wifi_core_code_fffffff008038274:
// 0xfffffff008038274: cbz w9, #0xfffffff008038288
cbz w9, _n51_wifi_core_code_fffffff008038288
.globl _n51_wifi_core_code_fffffff008038278
_n51_wifi_core_code_fffffff008038278:
// 0xfffffff008038278: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803827c
_n51_wifi_core_code_fffffff00803827c:
// 0xfffffff00803827c: b.ne #0xfffffff0080382e4
b.ne _n51_wifi_core_code_fffffff0080382e4
.globl _n51_wifi_core_code_fffffff008038280
_n51_wifi_core_code_fffffff008038280:
// 0xfffffff008038280: cmp w9, #0x20
cmp w9, #0x20
.globl _n51_wifi_core_code_fffffff008038284
_n51_wifi_core_code_fffffff008038284:
// 0xfffffff008038284: b.ne #0xfffffff0080382e4
b.ne _n51_wifi_core_code_fffffff0080382e4
.globl _n51_wifi_core_code_fffffff008038288
_n51_wifi_core_code_fffffff008038288:
// 0xfffffff008038288: mov w2, #0x21
mov w2, #0x21
.globl _n51_wifi_core_code_fffffff00803828c
_n51_wifi_core_code_fffffff00803828c:
// 0xfffffff00803828c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008038290
_n51_wifi_core_code_fffffff008038290:
// 0xfffffff008038290: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008038294
_n51_wifi_core_code_fffffff008038294:
// 0xfffffff008038294: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff008038298
_n51_wifi_core_code_fffffff008038298:
// 0xfffffff008038298: cmp w20, #0x20
cmp w20, #0x20
.globl _n51_wifi_core_code_fffffff00803829c
_n51_wifi_core_code_fffffff00803829c:
// 0xfffffff00803829c: mov w8, #0x20
mov w8, #0x20
.globl _n51_wifi_core_code_fffffff0080382a0
_n51_wifi_core_code_fffffff0080382a0:
// 0xfffffff0080382a0: csel w2, w20, w8, lo
csel w2, w20, w8, lo
.globl _n51_wifi_core_code_fffffff0080382a4
_n51_wifi_core_code_fffffff0080382a4:
// 0xfffffff0080382a4: strb w2, [x19, #0x2d]
strb w2, [x19, #0x2d]
.globl _n51_wifi_core_code_fffffff0080382a8
_n51_wifi_core_code_fffffff0080382a8:
// 0xfffffff0080382a8: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080382ac
_n51_wifi_core_code_fffffff0080382ac:
// 0xfffffff0080382ac: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080382b0
_n51_wifi_core_code_fffffff0080382b0:
// 0xfffffff0080382b0: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff0080382b4
_n51_wifi_core_code_fffffff0080382b4:
// 0xfffffff0080382b4: add x20, x19, #0x2e
add x20, x19, #0x2e
.globl _n51_wifi_core_code_fffffff0080382b8
_n51_wifi_core_code_fffffff0080382b8:
// 0xfffffff0080382b8: ldrb w2, [x19, #0x2d]
ldrb w2, [x19, #0x2d]
.globl _n51_wifi_core_code_fffffff0080382bc
_n51_wifi_core_code_fffffff0080382bc:
// 0xfffffff0080382bc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080382c0
_n51_wifi_core_code_fffffff0080382c0:
// 0xfffffff0080382c0: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080382c4
_n51_wifi_core_code_fffffff0080382c4:
// 0xfffffff0080382c4: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff0080382c8
_n51_wifi_core_code_fffffff0080382c8:
// 0xfffffff0080382c8: ldrb w8, [x19, #0x2d]
ldrb w8, [x19, #0x2d]
.globl _n51_wifi_core_code_fffffff0080382cc
_n51_wifi_core_code_fffffff0080382cc:
// 0xfffffff0080382cc: strb wzr, [x20, x8]
strb wzr, [x20, x8]
.globl _n51_wifi_core_code_fffffff0080382d0
_n51_wifi_core_code_fffffff0080382d0:
// 0xfffffff0080382d0: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080382d4
_n51_wifi_core_code_fffffff0080382d4:
// 0xfffffff0080382d4: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080382d8
_n51_wifi_core_code_fffffff0080382d8:
// 0xfffffff0080382d8: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080382dc
_n51_wifi_core_code_fffffff0080382dc:
// 0xfffffff0080382dc: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080382e0
_n51_wifi_core_code_fffffff0080382e0:
// 0xfffffff0080382e0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080382e4
_n51_wifi_core_code_fffffff0080382e4:
// 0xfffffff0080382e4: ldr x0, [x19, #0x5c8]
ldr x0, [x19, #0x5c8]
.globl _n51_wifi_core_code_fffffff0080382e8
_n51_wifi_core_code_fffffff0080382e8:
// 0xfffffff0080382e8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080382ec
_n51_wifi_core_code_fffffff0080382ec:
// 0xfffffff0080382ec: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080382f0
_n51_wifi_core_code_fffffff0080382f0:
// 0xfffffff0080382f0: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff0080382f4
_n51_wifi_core_code_fffffff0080382f4:
// 0xfffffff0080382f4: b.ge #0xfffffff008038334
b.ge _n51_wifi_core_code_fffffff008038334
.globl _n51_wifi_core_code_fffffff0080382f8
_n51_wifi_core_code_fffffff0080382f8:
// 0xfffffff0080382f8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080382fc
_n51_wifi_core_code_fffffff0080382fc:
// 0xfffffff0080382fc: ldr x6, [x8, #0x1f0]
ldr x6, [x8, #504]
.globl _n51_wifi_core_code_fffffff008038300
_n51_wifi_core_code_fffffff008038300:
// 0xfffffff008038300: adrp x1, #0xfffffff007250000
nop
.globl _n51_wifi_core_code_fffffff008038304
_n51_wifi_core_code_fffffff008038304:
// 0xfffffff008038304: add x1, x1, #0xdd
adrp x1, L_n51_core_helpers_string_fffffff0072500dd@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072500dd@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038308
_n51_wifi_core_code_fffffff008038308:
// 0xfffffff008038308: adrp x2, #0xfffffff00725c000
nop
.globl _n51_wifi_core_code_fffffff00803830c
_n51_wifi_core_code_fffffff00803830c:
// 0xfffffff00803830c: add x2, x2, #0x850
adrp x2, L_n51_core_helpers_string_fffffff00725c850@PAGE
add x2, x2, L_n51_core_helpers_string_fffffff00725c850@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038310
_n51_wifi_core_code_fffffff008038310:
// 0xfffffff008038310: mov w4, #0
mov w4, #0
.globl _n51_wifi_core_code_fffffff008038314
_n51_wifi_core_code_fffffff008038314:
// 0xfffffff008038314: mov w5, #0
mov w5, #0
.globl _n51_wifi_core_code_fffffff008038318
_n51_wifi_core_code_fffffff008038318:
// 0xfffffff008038318: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803831c
_n51_wifi_core_code_fffffff00803831c:
// 0xfffffff00803831c: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff008038320
_n51_wifi_core_code_fffffff008038320:
// 0xfffffff008038320: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008038324
_n51_wifi_core_code_fffffff008038324:
// 0xfffffff008038324: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008038328
_n51_wifi_core_code_fffffff008038328:
// 0xfffffff008038328: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00803832c
_n51_wifi_core_code_fffffff00803832c:
// 0xfffffff00803832c: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008038330
_n51_wifi_core_code_fffffff008038330:
// 0xfffffff008038330: br x6
br x6
.globl _n51_wifi_core_code_fffffff008038334
_n51_wifi_core_code_fffffff008038334:
// 0xfffffff008038334: mov w8, #0x24e
mov w8, #0x24e
.globl _n51_wifi_core_code_fffffff008038338
_n51_wifi_core_code_fffffff008038338:
// 0xfffffff008038338: adrp x9, #0xfffffff00725c000
nop
.globl _n51_wifi_core_code_fffffff00803833c
_n51_wifi_core_code_fffffff00803833c:
// 0xfffffff00803833c: add x9, x9, #0x850
adrp x9, L_n51_core_helpers_string_fffffff00725c850@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff00725c850@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038340
_n51_wifi_core_code_fffffff008038340:
// 0xfffffff008038340: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008038344
_n51_wifi_core_code_fffffff008038344:
// 0xfffffff008038344: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff008038348
_n51_wifi_core_code_fffffff008038348:
// 0xfffffff008038348: adrp x1, #0xfffffff007250000
nop
.globl _n51_wifi_core_code_fffffff00803834c
_n51_wifi_core_code_fffffff00803834c:
// 0xfffffff00803834c: add x1, x1, #0xab
adrp x1, L_n51_core_helpers_string_fffffff0072500ab@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072500ab@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038350
_n51_wifi_core_code_fffffff008038350:
// 0xfffffff008038350: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff008038354
_n51_wifi_core_code_fffffff008038354:
// 0xfffffff008038354: b #0xfffffff0080382f8
b _n51_wifi_core_code_fffffff0080382f8
.globl _n51_wifi_core_code_fffffff008038358
_n51_wifi_core_code_fffffff008038358:
// 0xfffffff008038358: ldrb w0, [x0, #0x2d]
ldrb w0, [x0, #0x2d]
.globl _n51_wifi_core_code_fffffff00803835c
_n51_wifi_core_code_fffffff00803835c:
// 0xfffffff00803835c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038360
_n51_wifi_core_code_fffffff008038360:
// 0xfffffff008038360: ldur w8, [x0, #0x4f]
ldur w8, [x0, #0x4f]
.globl _n51_wifi_core_code_fffffff008038364
_n51_wifi_core_code_fffffff008038364:
// 0xfffffff008038364: ldurh w9, [x0, #0x53]
ldurh w9, [x0, #0x53]
.globl _n51_wifi_core_code_fffffff008038368
_n51_wifi_core_code_fffffff008038368:
// 0xfffffff008038368: strh w9, [x1, #4]
strh w9, [x1, #4]
.globl _n51_wifi_core_code_fffffff00803836c
_n51_wifi_core_code_fffffff00803836c:
// 0xfffffff00803836c: str w8, [x1]
str w8, [x1]
.globl _n51_wifi_core_code_fffffff008038370
_n51_wifi_core_code_fffffff008038370:
// 0xfffffff008038370: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038374
_n51_wifi_core_code_fffffff008038374:
// 0xfffffff008038374: ldur w8, [x0, #0x4f]
ldur w8, [x0, #0x4f]
.globl _n51_wifi_core_code_fffffff008038378
_n51_wifi_core_code_fffffff008038378:
// 0xfffffff008038378: ldurh w9, [x0, #0x53]
ldurh w9, [x0, #0x53]
.globl _n51_wifi_core_code_fffffff00803837c
_n51_wifi_core_code_fffffff00803837c:
// 0xfffffff00803837c: strh w9, [x1, #4]
strh w9, [x1, #4]
.globl _n51_wifi_core_code_fffffff008038380
_n51_wifi_core_code_fffffff008038380:
// 0xfffffff008038380: str w8, [x1]
str w8, [x1]
.globl _n51_wifi_core_code_fffffff008038384
_n51_wifi_core_code_fffffff008038384:
// 0xfffffff008038384: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038388
_n51_wifi_core_code_fffffff008038388:
// 0xfffffff008038388: add x0, x0, #0x4f
add x0, x0, #0x4f
.globl _n51_wifi_core_code_fffffff00803838c
_n51_wifi_core_code_fffffff00803838c:
// 0xfffffff00803838c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038390
_n51_wifi_core_code_fffffff008038390:
// 0xfffffff008038390: ldur x8, [x0, #0x55]
ldur x8, [x0, #0x55]
.globl _n51_wifi_core_code_fffffff008038394
_n51_wifi_core_code_fffffff008038394:
// 0xfffffff008038394: ldur w9, [x0, #0x5d]
ldur w9, [x0, #0x5d]
.globl _n51_wifi_core_code_fffffff008038398
_n51_wifi_core_code_fffffff008038398:
// 0xfffffff008038398: str w9, [x1, #8]
str w9, [x1, #8]
.globl _n51_wifi_core_code_fffffff00803839c
_n51_wifi_core_code_fffffff00803839c:
// 0xfffffff00803839c: str x8, [x1]
str x8, [x1]
.globl _n51_wifi_core_code_fffffff0080383a0
_n51_wifi_core_code_fffffff0080383a0:
// 0xfffffff0080383a0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080383a4
_n51_wifi_core_code_fffffff0080383a4:
// 0xfffffff0080383a4: ldur x8, [x0, #0x62]
ldur x8, [x0, #0x62]
.globl _n51_wifi_core_code_fffffff0080383a8
_n51_wifi_core_code_fffffff0080383a8:
// 0xfffffff0080383a8: ldur x9, [x0, #0x69]
ldur x9, [x0, #0x69]
.globl _n51_wifi_core_code_fffffff0080383ac
_n51_wifi_core_code_fffffff0080383ac:
// 0xfffffff0080383ac: stur x9, [x1, #7]
stur x9, [x1, #7]
.globl _n51_wifi_core_code_fffffff0080383b0
_n51_wifi_core_code_fffffff0080383b0:
// 0xfffffff0080383b0: str x8, [x1]
str x8, [x1]
.globl _n51_wifi_core_code_fffffff0080383b4
_n51_wifi_core_code_fffffff0080383b4:
// 0xfffffff0080383b4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080383b8
_n51_wifi_core_code_fffffff0080383b8:
// 0xfffffff0080383b8: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff0080383bc
_n51_wifi_core_code_fffffff0080383bc:
// 0xfffffff0080383bc: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff0080383c0
_n51_wifi_core_code_fffffff0080383c0:
// 0xfffffff0080383c0: mov x9, x1
mov x9, x1
.globl _n51_wifi_core_code_fffffff0080383c4
_n51_wifi_core_code_fffffff0080383c4:
// 0xfffffff0080383c4: ldr x8, [x0, #0x4b0]
ldr x8, [x0, #0x4b0]
.globl _n51_wifi_core_code_fffffff0080383c8
_n51_wifi_core_code_fffffff0080383c8:
// 0xfffffff0080383c8: str w8, [x2]
str w8, [x2]
.globl _n51_wifi_core_code_fffffff0080383cc
_n51_wifi_core_code_fffffff0080383cc:
// 0xfffffff0080383cc: add x1, x0, #0xa9
add x1, x0, #0xa9
.globl _n51_wifi_core_code_fffffff0080383d0
_n51_wifi_core_code_fffffff0080383d0:
// 0xfffffff0080383d0: mov x0, x9
mov x0, x9
.globl _n51_wifi_core_code_fffffff0080383d4
_n51_wifi_core_code_fffffff0080383d4:
// 0xfffffff0080383d4: mov x2, x8
mov x2, x8
.globl _n51_wifi_core_code_fffffff0080383d8
_n51_wifi_core_code_fffffff0080383d8:
// 0xfffffff0080383d8: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff0080383dc
_n51_wifi_core_code_fffffff0080383dc:
// 0xfffffff0080383dc: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff0080383e0
_n51_wifi_core_code_fffffff0080383e0:
// 0xfffffff0080383e0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080383e4
_n51_wifi_core_code_fffffff0080383e4:
// 0xfffffff0080383e4: ldrh w8, [x0, #0x5c0]
ldrh w8, [x0, #0x5c0]
.globl _n51_wifi_core_code_fffffff0080383e8
_n51_wifi_core_code_fffffff0080383e8:
// 0xfffffff0080383e8: cmp w8, #0
cmp w8, #0
.globl _n51_wifi_core_code_fffffff0080383ec
_n51_wifi_core_code_fffffff0080383ec:
// 0xfffffff0080383ec: mov w9, #0xffff
mov w9, #0xffff
.globl _n51_wifi_core_code_fffffff0080383f0
_n51_wifi_core_code_fffffff0080383f0:
// 0xfffffff0080383f0: ccmp w8, w9, #4, ne
ccmp w8, w9, #4, ne
.globl _n51_wifi_core_code_fffffff0080383f4
_n51_wifi_core_code_fffffff0080383f4:
// 0xfffffff0080383f4: b.ne #0xfffffff0080384b0
b.ne _n51_wifi_core_code_fffffff0080384b0
.globl _n51_wifi_core_code_fffffff0080383f8
_n51_wifi_core_code_fffffff0080383f8:
// 0xfffffff0080383f8: ldrb w8, [x0, #0x5a8]
ldrb w8, [x0, #0x5a8]
.globl _n51_wifi_core_code_fffffff0080383fc
_n51_wifi_core_code_fffffff0080383fc:
// 0xfffffff0080383fc: cbz w8, #0xfffffff008038488
cbz w8, _n51_wifi_core_code_fffffff008038488
.globl _n51_wifi_core_code_fffffff008038400
_n51_wifi_core_code_fffffff008038400:
// 0xfffffff008038400: ldrb w8, [x0, #0x94]
ldrb w8, [x0, #0x94]
.globl _n51_wifi_core_code_fffffff008038404
_n51_wifi_core_code_fffffff008038404:
// 0xfffffff008038404: cbz w8, #0xfffffff008038488
cbz w8, _n51_wifi_core_code_fffffff008038488
.globl _n51_wifi_core_code_fffffff008038408
_n51_wifi_core_code_fffffff008038408:
// 0xfffffff008038408: mov x9, #0
mov x9, #0
.globl _n51_wifi_core_code_fffffff00803840c
_n51_wifi_core_code_fffffff00803840c:
// 0xfffffff00803840c: mov w8, #0
mov w8, #0
.globl _n51_wifi_core_code_fffffff008038410
_n51_wifi_core_code_fffffff008038410:
// 0xfffffff008038410: ldr w10, [x0, #0x9c]
ldr w10, [x0, #0x9c]
.globl _n51_wifi_core_code_fffffff008038414
_n51_wifi_core_code_fffffff008038414:
// 0xfffffff008038414: adrp x11, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008038418
_n51_wifi_core_code_fffffff008038418:
// 0xfffffff008038418: add x11, x11, #0x732
adrp x11, _n51_wifi_core_data_fffffff007043732@GOTPAGE
ldr x11, [x11, _n51_wifi_core_data_fffffff007043732@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803841c
_n51_wifi_core_code_fffffff00803841c:
// 0xfffffff00803841c: adrp x12, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008038420
_n51_wifi_core_code_fffffff008038420:
// 0xfffffff008038420: add x12, x12, #0x5fe
adrp x12, _n51_wifi_core_data_fffffff0070435fe@GOTPAGE
ldr x12, [x12, _n51_wifi_core_data_fffffff0070435fe@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008038424
_n51_wifi_core_code_fffffff008038424:
// 0xfffffff008038424: cmp w10, #3
cmp w10, #3
.globl _n51_wifi_core_code_fffffff008038428
_n51_wifi_core_code_fffffff008038428:
// 0xfffffff008038428: csel x11, x12, x11, eq
csel x11, x12, x11, eq
.globl _n51_wifi_core_code_fffffff00803842c
_n51_wifi_core_code_fffffff00803842c:
// 0xfffffff00803842c: mov w10, #0x4e3
mov w10, #0x4e3
.globl _n51_wifi_core_code_fffffff008038430
_n51_wifi_core_code_fffffff008038430:
// 0xfffffff008038430: cinc x10, x10, ne
cinc x10, x10, ne
.globl _n51_wifi_core_code_fffffff008038434
_n51_wifi_core_code_fffffff008038434:
// 0xfffffff008038434: ldrb w10, [x0, x10]
ldrb w10, [x0, x10]
.globl _n51_wifi_core_code_fffffff008038438
_n51_wifi_core_code_fffffff008038438:
// 0xfffffff008038438: add x11, x11, #2
add x11, x11, #2
.globl _n51_wifi_core_code_fffffff00803843c
_n51_wifi_core_code_fffffff00803843c:
// 0xfffffff00803843c: mov w12, #1
mov w12, #1
.globl _n51_wifi_core_code_fffffff008038440
_n51_wifi_core_code_fffffff008038440:
// 0xfffffff008038440: ubfx x13, x9, #3, #0x1d
ubfx x13, x9, #3, #0x1d
.globl _n51_wifi_core_code_fffffff008038444
_n51_wifi_core_code_fffffff008038444:
// 0xfffffff008038444: add x13, x0, x13
add x13, x0, x13
.globl _n51_wifi_core_code_fffffff008038448
_n51_wifi_core_code_fffffff008038448:
// 0xfffffff008038448: ldrsb w13, [x13, #0x5a8]
ldrsb w13, [x13, #0x5a8]
.globl _n51_wifi_core_code_fffffff00803844c
_n51_wifi_core_code_fffffff00803844c:
// 0xfffffff00803844c: and w14, w9, #7
and w14, w9, #7
.globl _n51_wifi_core_code_fffffff008038450
_n51_wifi_core_code_fffffff008038450:
// 0xfffffff008038450: lsl w14, w12, w14
lsl w14, w12, w14
.globl _n51_wifi_core_code_fffffff008038454
_n51_wifi_core_code_fffffff008038454:
// 0xfffffff008038454: tst w14, w13
tst w14, w13
.globl _n51_wifi_core_code_fffffff008038458
_n51_wifi_core_code_fffffff008038458:
// 0xfffffff008038458: b.eq #0xfffffff008038474
b.eq _n51_wifi_core_code_fffffff008038474
.globl _n51_wifi_core_code_fffffff00803845c
_n51_wifi_core_code_fffffff00803845c:
// 0xfffffff00803845c: cbz w10, #0xfffffff008038468
cbz w10, _n51_wifi_core_code_fffffff008038468
.globl _n51_wifi_core_code_fffffff008038460
_n51_wifi_core_code_fffffff008038460:
// 0xfffffff008038460: ldrsh w13, [x11]
ldrsh w13, [x11]
.globl _n51_wifi_core_code_fffffff008038464
_n51_wifi_core_code_fffffff008038464:
// 0xfffffff008038464: b #0xfffffff00803846c
b _n51_wifi_core_code_fffffff00803846c
.globl _n51_wifi_core_code_fffffff008038468
_n51_wifi_core_code_fffffff008038468:
// 0xfffffff008038468: ldursh w13, [x11, #-2]
ldursh w13, [x11, #-2]
.globl _n51_wifi_core_code_fffffff00803846c
_n51_wifi_core_code_fffffff00803846c:
// 0xfffffff00803846c: cmp w13, w8, sxth
cmp w13, w8, sxth
.globl _n51_wifi_core_code_fffffff008038470
_n51_wifi_core_code_fffffff008038470:
// 0xfffffff008038470: csel w8, w13, w8, gt
csel w8, w13, w8, gt
.globl _n51_wifi_core_code_fffffff008038474
_n51_wifi_core_code_fffffff008038474:
// 0xfffffff008038474: add x9, x9, #1
add x9, x9, #1
.globl _n51_wifi_core_code_fffffff008038478
_n51_wifi_core_code_fffffff008038478:
// 0xfffffff008038478: add x11, x11, #4
add x11, x11, #4
.globl _n51_wifi_core_code_fffffff00803847c
_n51_wifi_core_code_fffffff00803847c:
// 0xfffffff00803847c: cmp x9, #0x4d
cmp x9, #0x4d
.globl _n51_wifi_core_code_fffffff008038480
_n51_wifi_core_code_fffffff008038480:
// 0xfffffff008038480: b.ne #0xfffffff008038440
b.ne _n51_wifi_core_code_fffffff008038440
.globl _n51_wifi_core_code_fffffff008038484
_n51_wifi_core_code_fffffff008038484:
// 0xfffffff008038484: b #0xfffffff0080384fc
b _n51_wifi_core_code_fffffff0080384fc
.globl _n51_wifi_core_code_fffffff008038488
_n51_wifi_core_code_fffffff008038488:
// 0xfffffff008038488: ldrh w9, [x0, #0x4ec]
ldrh w9, [x0, #0x4ec]
.globl _n51_wifi_core_code_fffffff00803848c
_n51_wifi_core_code_fffffff00803848c:
// 0xfffffff00803848c: cbz x9, #0xfffffff0080384f8
cbz x9, _n51_wifi_core_code_fffffff0080384f8
.globl _n51_wifi_core_code_fffffff008038490
_n51_wifi_core_code_fffffff008038490:
// 0xfffffff008038490: mov w8, #0
mov w8, #0
.globl _n51_wifi_core_code_fffffff008038494
_n51_wifi_core_code_fffffff008038494:
// 0xfffffff008038494: add x10, x0, #0x4f4
add x10, x0, #0x4f4
.globl _n51_wifi_core_code_fffffff008038498
_n51_wifi_core_code_fffffff008038498:
// 0xfffffff008038498: ldr w11, [x10], #0xc
ldr w11, [x10], #0xc
.globl _n51_wifi_core_code_fffffff00803849c
_n51_wifi_core_code_fffffff00803849c:
// 0xfffffff00803849c: cmp w11, w8, sxth
cmp w11, w8, sxth
.globl _n51_wifi_core_code_fffffff0080384a0
_n51_wifi_core_code_fffffff0080384a0:
// 0xfffffff0080384a0: csel w8, w11, w8, hi
csel w8, w11, w8, hi
.globl _n51_wifi_core_code_fffffff0080384a4
_n51_wifi_core_code_fffffff0080384a4:
// 0xfffffff0080384a4: subs x9, x9, #1
subs x9, x9, #1
.globl _n51_wifi_core_code_fffffff0080384a8
_n51_wifi_core_code_fffffff0080384a8:
// 0xfffffff0080384a8: b.ne #0xfffffff008038498
b.ne _n51_wifi_core_code_fffffff008038498
.globl _n51_wifi_core_code_fffffff0080384ac
_n51_wifi_core_code_fffffff0080384ac:
// 0xfffffff0080384ac: b #0xfffffff0080384fc
b _n51_wifi_core_code_fffffff0080384fc
.globl _n51_wifi_core_code_fffffff0080384b0
_n51_wifi_core_code_fffffff0080384b0:
// 0xfffffff0080384b0: ldr w8, [x0, #0x9c]
ldr w8, [x0, #0x9c]
.globl _n51_wifi_core_code_fffffff0080384b4
_n51_wifi_core_code_fffffff0080384b4:
// 0xfffffff0080384b4: adrp x9, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080384b8
_n51_wifi_core_code_fffffff0080384b8:
// 0xfffffff0080384b8: add x9, x9, #0x5ae
adrp x9, _n51_wifi_core_data_fffffff0070435ae@GOTPAGE
ldr x9, [x9, _n51_wifi_core_data_fffffff0070435ae@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080384bc
_n51_wifi_core_code_fffffff0080384bc:
// 0xfffffff0080384bc: adrp x10, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080384c0
_n51_wifi_core_code_fffffff0080384c0:
// 0xfffffff0080384c0: add x10, x10, #0x586
adrp x10, _n51_wifi_core_data_fffffff007043586@GOTPAGE
ldr x10, [x10, _n51_wifi_core_data_fffffff007043586@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080384c4
_n51_wifi_core_code_fffffff0080384c4:
// 0xfffffff0080384c4: cmp w8, #3
cmp w8, #3
.globl _n51_wifi_core_code_fffffff0080384c8
_n51_wifi_core_code_fffffff0080384c8:
// 0xfffffff0080384c8: csel x9, x10, x9, eq
csel x9, x10, x9, eq
.globl _n51_wifi_core_code_fffffff0080384cc
_n51_wifi_core_code_fffffff0080384cc:
// 0xfffffff0080384cc: adrp x10, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080384d0
_n51_wifi_core_code_fffffff0080384d0:
// 0xfffffff0080384d0: add x10, x10, #0x5d6
adrp x10, _n51_wifi_core_data_fffffff0070435d6@GOTPAGE
ldr x10, [x10, _n51_wifi_core_data_fffffff0070435d6@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080384d4
_n51_wifi_core_code_fffffff0080384d4:
// 0xfffffff0080384d4: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff0080384d8
_n51_wifi_core_code_fffffff0080384d8:
// 0xfffffff0080384d8: csel x8, x10, x9, eq
csel x8, x10, x9, eq
.globl _n51_wifi_core_code_fffffff0080384dc
_n51_wifi_core_code_fffffff0080384dc:
// 0xfffffff0080384dc: ldrb w9, [x0, #0x4e2]
ldrb w9, [x0, #0x4e2]
.globl _n51_wifi_core_code_fffffff0080384e0
_n51_wifi_core_code_fffffff0080384e0:
// 0xfffffff0080384e0: cmp w9, #0
cmp w9, #0
.globl _n51_wifi_core_code_fffffff0080384e4
_n51_wifi_core_code_fffffff0080384e4:
// 0xfffffff0080384e4: mov w9, #0x26
mov w9, #0x26
.globl _n51_wifi_core_code_fffffff0080384e8
_n51_wifi_core_code_fffffff0080384e8:
// 0xfffffff0080384e8: mov w10, #0x24
mov w10, #0x24
.globl _n51_wifi_core_code_fffffff0080384ec
_n51_wifi_core_code_fffffff0080384ec:
// 0xfffffff0080384ec: csel x9, x10, x9, eq
csel x9, x10, x9, eq
.globl _n51_wifi_core_code_fffffff0080384f0
_n51_wifi_core_code_fffffff0080384f0:
// 0xfffffff0080384f0: ldrh w8, [x8, x9]
ldrh w8, [x8, x9]
.globl _n51_wifi_core_code_fffffff0080384f4
_n51_wifi_core_code_fffffff0080384f4:
// 0xfffffff0080384f4: b #0xfffffff0080384fc
b _n51_wifi_core_code_fffffff0080384fc
.globl _n51_wifi_core_code_fffffff0080384f8
_n51_wifi_core_code_fffffff0080384f8:
// 0xfffffff0080384f8: ldr w8, [x0, #0x80]
ldr w8, [x0, #0x80]
.globl _n51_wifi_core_code_fffffff0080384fc
_n51_wifi_core_code_fffffff0080384fc:
// 0xfffffff0080384fc: sxth w0, w8
sxth w0, w8
.globl _n51_wifi_core_code_fffffff008038500
_n51_wifi_core_code_fffffff008038500:
// 0xfffffff008038500: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038504
_n51_wifi_core_code_fffffff008038504:
// 0xfffffff008038504: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008038508
_n51_wifi_core_code_fffffff008038508:
// 0xfffffff008038508: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803850c
_n51_wifi_core_code_fffffff00803850c:
// 0xfffffff00803850c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008038510
_n51_wifi_core_code_fffffff008038510:
// 0xfffffff008038510: ldr w8, [x0, #0x80]
ldr w8, [x0, #0x80]
.globl _n51_wifi_core_code_fffffff008038514
_n51_wifi_core_code_fffffff008038514:
// 0xfffffff008038514: mov w9, #0x64
mov w9, #0x64
.globl _n51_wifi_core_code_fffffff008038518
_n51_wifi_core_code_fffffff008038518:
// 0xfffffff008038518: mul w19, w8, w9
mul w19, w8, w9
.globl _n51_wifi_core_code_fffffff00803851c
_n51_wifi_core_code_fffffff00803851c:
// 0xfffffff00803851c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008038520
_n51_wifi_core_code_fffffff008038520:
// 0xfffffff008038520: ldr x8, [x8, #0x200]
ldr x8, [x8, #520]
.globl _n51_wifi_core_code_fffffff008038524
_n51_wifi_core_code_fffffff008038524:
// 0xfffffff008038524: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038528
_n51_wifi_core_code_fffffff008038528:
// 0xfffffff008038528: sdiv w0, w19, w0
sdiv w0, w19, w0
.globl _n51_wifi_core_code_fffffff00803852c
_n51_wifi_core_code_fffffff00803852c:
// 0xfffffff00803852c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038530
_n51_wifi_core_code_fffffff008038530:
// 0xfffffff008038530: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008038534
_n51_wifi_core_code_fffffff008038534:
// 0xfffffff008038534: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038538
_n51_wifi_core_code_fffffff008038538:
// 0xfffffff008038538: stp x26, x25, [sp, #-0x50]!
stp x26, x25, [sp, #-0x50]!
.globl _n51_wifi_core_code_fffffff00803853c
_n51_wifi_core_code_fffffff00803853c:
// 0xfffffff00803853c: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038540
_n51_wifi_core_code_fffffff008038540:
// 0xfffffff008038540: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038544
_n51_wifi_core_code_fffffff008038544:
// 0xfffffff008038544: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008038548
_n51_wifi_core_code_fffffff008038548:
// 0xfffffff008038548: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00803854c
_n51_wifi_core_code_fffffff00803854c:
// 0xfffffff00803854c: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff008038550
_n51_wifi_core_code_fffffff008038550:
// 0xfffffff008038550: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008038554
_n51_wifi_core_code_fffffff008038554:
// 0xfffffff008038554: add x20, x1, #0x1c
add x20, x1, #0x1c
.globl _n51_wifi_core_code_fffffff008038558
_n51_wifi_core_code_fffffff008038558:
// 0xfffffff008038558: ldrh w8, [x1, #2]
ldrh w8, [x1, #2]
.globl _n51_wifi_core_code_fffffff00803855c
_n51_wifi_core_code_fffffff00803855c:
// 0xfffffff00803855c: sub x8, x8, #0x1c
sub x8, x8, #0x1c
.globl _n51_wifi_core_code_fffffff008038560
_n51_wifi_core_code_fffffff008038560:
// 0xfffffff008038560: ubfx x9, x8, #2, #0x20
ubfx x9, x8, #2, #0x20
.globl _n51_wifi_core_code_fffffff008038564
_n51_wifi_core_code_fffffff008038564:
// 0xfffffff008038564: cmp x8, #0x54
cmp x8, #0x54
.globl _n51_wifi_core_code_fffffff008038568
_n51_wifi_core_code_fffffff008038568:
// 0xfffffff008038568: mov w8, #0x15
mov w8, #0x15
.globl _n51_wifi_core_code_fffffff00803856c
_n51_wifi_core_code_fffffff00803856c:
// 0xfffffff00803856c: csel x22, x9, x8, lo
csel x22, x9, x8, lo
.globl _n51_wifi_core_code_fffffff008038570
_n51_wifi_core_code_fffffff008038570:
// 0xfffffff008038570: cmp x22, #2
cmp x22, #2
.globl _n51_wifi_core_code_fffffff008038574
_n51_wifi_core_code_fffffff008038574:
// 0xfffffff008038574: b.lo #0xfffffff0080385d0
b.lo _n51_wifi_core_code_fffffff0080385d0
.globl _n51_wifi_core_code_fffffff008038578
_n51_wifi_core_code_fffffff008038578:
// 0xfffffff008038578: mov x24, #0
mov x24, #0
.globl _n51_wifi_core_code_fffffff00803857c
_n51_wifi_core_code_fffffff00803857c:
// 0xfffffff00803857c: mov x21, #0
mov x21, #0
.globl _n51_wifi_core_code_fffffff008038580
_n51_wifi_core_code_fffffff008038580:
// 0xfffffff008038580: add x23, x1, #0x20
add x23, x1, #0x20
.globl _n51_wifi_core_code_fffffff008038584
_n51_wifi_core_code_fffffff008038584:
// 0xfffffff008038584: adrp x25, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008038588
_n51_wifi_core_code_fffffff008038588:
// 0xfffffff008038588: add x25, x25, #0x55c
adrp x25, _n51_wifi_core_data_fffffff00704355c@GOTPAGE
ldr x25, [x25, _n51_wifi_core_data_fffffff00704355c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803858c
_n51_wifi_core_code_fffffff00803858c:
// 0xfffffff00803858c: add x8, x25, x24, lsl #1
add x8, x25, x24, lsl #1
.globl _n51_wifi_core_code_fffffff008038590
_n51_wifi_core_code_fffffff008038590:
// 0xfffffff008038590: ldrh w26, [x8, #2]
ldrh w26, [x8, #2]
.globl _n51_wifi_core_code_fffffff008038594
_n51_wifi_core_code_fffffff008038594:
// 0xfffffff008038594: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008038598
_n51_wifi_core_code_fffffff008038598:
// 0xfffffff008038598: ldr x8, [x8, #0x200]
ldr x8, [x8, #520]
.globl _n51_wifi_core_code_fffffff00803859c
_n51_wifi_core_code_fffffff00803859c:
// 0xfffffff00803859c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080385a0
_n51_wifi_core_code_fffffff0080385a0:
// 0xfffffff0080385a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080385a4
_n51_wifi_core_code_fffffff0080385a4:
// 0xfffffff0080385a4: cmp w26, w0
cmp w26, w0
.globl _n51_wifi_core_code_fffffff0080385a8
_n51_wifi_core_code_fffffff0080385a8:
// 0xfffffff0080385a8: b.hi #0xfffffff0080385d4
b.hi _n51_wifi_core_code_fffffff0080385d4
.globl _n51_wifi_core_code_fffffff0080385ac
_n51_wifi_core_code_fffffff0080385ac:
// 0xfffffff0080385ac: ldr w8, [x23, x24, lsl #2]
ldr w8, [x23, x24, lsl #2]
.globl _n51_wifi_core_code_fffffff0080385b0
_n51_wifi_core_code_fffffff0080385b0:
// 0xfffffff0080385b0: add x9, x24, #2
add x9, x24, #2
.globl _n51_wifi_core_code_fffffff0080385b4
_n51_wifi_core_code_fffffff0080385b4:
// 0xfffffff0080385b4: add x24, x24, #1
add x24, x24, #1
.globl _n51_wifi_core_code_fffffff0080385b8
_n51_wifi_core_code_fffffff0080385b8:
// 0xfffffff0080385b8: ldr w10, [x20, x21, lsl #2]
ldr w10, [x20, x21, lsl #2]
.globl _n51_wifi_core_code_fffffff0080385bc
_n51_wifi_core_code_fffffff0080385bc:
// 0xfffffff0080385bc: cmp w8, w10
cmp w8, w10
.globl _n51_wifi_core_code_fffffff0080385c0
_n51_wifi_core_code_fffffff0080385c0:
// 0xfffffff0080385c0: csel x21, x21, x24, lo
csel x21, x21, x24, lo
.globl _n51_wifi_core_code_fffffff0080385c4
_n51_wifi_core_code_fffffff0080385c4:
// 0xfffffff0080385c4: cmp x9, x22
cmp x9, x22
.globl _n51_wifi_core_code_fffffff0080385c8
_n51_wifi_core_code_fffffff0080385c8:
// 0xfffffff0080385c8: b.lo #0xfffffff00803858c
b.lo _n51_wifi_core_code_fffffff00803858c
.globl _n51_wifi_core_code_fffffff0080385cc
_n51_wifi_core_code_fffffff0080385cc:
// 0xfffffff0080385cc: b #0xfffffff0080385d4
b _n51_wifi_core_code_fffffff0080385d4
.globl _n51_wifi_core_code_fffffff0080385d0
_n51_wifi_core_code_fffffff0080385d0:
// 0xfffffff0080385d0: mov x21, #0
mov x21, #0
.globl _n51_wifi_core_code_fffffff0080385d4
_n51_wifi_core_code_fffffff0080385d4:
// 0xfffffff0080385d4: ldr w8, [x20, x21, lsl #2]
ldr w8, [x20, x21, lsl #2]
.globl _n51_wifi_core_code_fffffff0080385d8
_n51_wifi_core_code_fffffff0080385d8:
// 0xfffffff0080385d8: cbz w8, #0xfffffff0080385ec
cbz w8, _n51_wifi_core_code_fffffff0080385ec
.globl _n51_wifi_core_code_fffffff0080385dc
_n51_wifi_core_code_fffffff0080385dc:
// 0xfffffff0080385dc: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080385e0
_n51_wifi_core_code_fffffff0080385e0:
// 0xfffffff0080385e0: add x8, x8, #0x55c
adrp x8, _n51_wifi_core_data_fffffff00704355c@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff00704355c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080385e4
_n51_wifi_core_code_fffffff0080385e4:
// 0xfffffff0080385e4: ldrh w8, [x8, x21, lsl #1]
ldrh w8, [x8, x21, lsl #1]
.globl _n51_wifi_core_code_fffffff0080385e8
_n51_wifi_core_code_fffffff0080385e8:
// 0xfffffff0080385e8: str w8, [x19, #0x88]
str w8, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff0080385ec
_n51_wifi_core_code_fffffff0080385ec:
// 0xfffffff0080385ec: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080385f0
_n51_wifi_core_code_fffffff0080385f0:
// 0xfffffff0080385f0: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080385f4
_n51_wifi_core_code_fffffff0080385f4:
// 0xfffffff0080385f4: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080385f8
_n51_wifi_core_code_fffffff0080385f8:
// 0xfffffff0080385f8: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080385fc
_n51_wifi_core_code_fffffff0080385fc:
// 0xfffffff0080385fc: ldp x26, x25, [sp], #0x50
ldp x26, x25, [sp], #0x50
.globl _n51_wifi_core_code_fffffff008038600
_n51_wifi_core_code_fffffff008038600:
// 0xfffffff008038600: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038604
_n51_wifi_core_code_fffffff008038604:
// 0xfffffff008038604: str w1, [x0, #0x84]
str w1, [x0, #0x84]
.globl _n51_wifi_core_code_fffffff008038608
_n51_wifi_core_code_fffffff008038608:
// 0xfffffff008038608: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803860c
_n51_wifi_core_code_fffffff00803860c:
// 0xfffffff00803860c: ldrb w0, [x0, #0x92]
ldrb w0, [x0, #0x92]
.globl _n51_wifi_core_code_fffffff008038610
_n51_wifi_core_code_fffffff008038610:
// 0xfffffff008038610: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038614
_n51_wifi_core_code_fffffff008038614:
// 0xfffffff008038614: ldur x8, [x0, #0x94]
ldur x8, [x0, #0x94]
.globl _n51_wifi_core_code_fffffff008038618
_n51_wifi_core_code_fffffff008038618:
// 0xfffffff008038618: ldur x1, [x0, #0x9c]
ldur x1, [x0, #0x9c]
.globl _n51_wifi_core_code_fffffff00803861c
_n51_wifi_core_code_fffffff00803861c:
// 0xfffffff00803861c: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008038620
_n51_wifi_core_code_fffffff008038620:
// 0xfffffff008038620: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038624
_n51_wifi_core_code_fffffff008038624:
// 0xfffffff008038624: ldrb w0, [x0, #0x8e]
ldrb w0, [x0, #0x8e]
.globl _n51_wifi_core_code_fffffff008038628
_n51_wifi_core_code_fffffff008038628:
// 0xfffffff008038628: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803862c
_n51_wifi_core_code_fffffff00803862c:
// 0xfffffff00803862c: ldrh w0, [x0, #0x90]
ldrh w0, [x0, #0x90]
.globl _n51_wifi_core_code_fffffff008038630
_n51_wifi_core_code_fffffff008038630:
// 0xfffffff008038630: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038634
_n51_wifi_core_code_fffffff008038634:
// 0xfffffff008038634: ldrh w0, [x0, #0xa4]
ldrh w0, [x0, #0xa4]
.globl _n51_wifi_core_code_fffffff008038638
_n51_wifi_core_code_fffffff008038638:
// 0xfffffff008038638: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803863c
_n51_wifi_core_code_fffffff00803863c:
// 0xfffffff00803863c: ldrh w0, [x0, #0xa6]
ldrh w0, [x0, #0xa6]
.globl _n51_wifi_core_code_fffffff008038640
_n51_wifi_core_code_fffffff008038640:
// 0xfffffff008038640: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038644
_n51_wifi_core_code_fffffff008038644:
// 0xfffffff008038644: mov w0, #0x14
mov w0, #0x14
.globl _n51_wifi_core_code_fffffff008038648
_n51_wifi_core_code_fffffff008038648:
// 0xfffffff008038648: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803864c
_n51_wifi_core_code_fffffff00803864c:
// 0xfffffff00803864c: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008038650
_n51_wifi_core_code_fffffff008038650:
// 0xfffffff008038650: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008038654
_n51_wifi_core_code_fffffff008038654:
// 0xfffffff008038654: add x0, x0, #0x4f
add x0, x0, #0x4f
.globl _n51_wifi_core_code_fffffff008038658
_n51_wifi_core_code_fffffff008038658:
// 0xfffffff008038658: add x1, x1, #0x4f
add x1, x1, #0x4f
.globl _n51_wifi_core_code_fffffff00803865c
_n51_wifi_core_code_fffffff00803865c:
// 0xfffffff00803865c: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff008038660
_n51_wifi_core_code_fffffff008038660:
// 0xfffffff008038660: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008038664
_n51_wifi_core_code_fffffff008038664:
// 0xfffffff008038664: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff008038668
_n51_wifi_core_code_fffffff008038668:
// 0xfffffff008038668: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff00803866c
_n51_wifi_core_code_fffffff00803866c:
// 0xfffffff00803866c: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008038670
_n51_wifi_core_code_fffffff008038670:
// 0xfffffff008038670: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038674
_n51_wifi_core_code_fffffff008038674:
// 0xfffffff008038674: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008038678
_n51_wifi_core_code_fffffff008038678:
// 0xfffffff008038678: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff00803867c
_n51_wifi_core_code_fffffff00803867c:
// 0xfffffff00803867c: add x0, x0, #0x4f
add x0, x0, #0x4f
.globl _n51_wifi_core_code_fffffff008038680
_n51_wifi_core_code_fffffff008038680:
// 0xfffffff008038680: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff008038684
_n51_wifi_core_code_fffffff008038684:
// 0xfffffff008038684: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff008038688
_n51_wifi_core_code_fffffff008038688:
// 0xfffffff008038688: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff00803868c
_n51_wifi_core_code_fffffff00803868c:
// 0xfffffff00803868c: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff008038690
_n51_wifi_core_code_fffffff008038690:
// 0xfffffff008038690: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008038694
_n51_wifi_core_code_fffffff008038694:
// 0xfffffff008038694: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038698
_n51_wifi_core_code_fffffff008038698:
// 0xfffffff008038698: add x8, x1, #0xc
add x8, x1, #0xc
.globl _n51_wifi_core_code_fffffff00803869c
_n51_wifi_core_code_fffffff00803869c:
// 0xfffffff00803869c: ldrb w2, [x1, #0x2d]
ldrb w2, [x1, #0x2d]
.globl _n51_wifi_core_code_fffffff0080386a0
_n51_wifi_core_code_fffffff0080386a0:
// 0xfffffff0080386a0: ldr x9, [x0]
ldr x9, [x0]
.globl _n51_wifi_core_code_fffffff0080386a4
_n51_wifi_core_code_fffffff0080386a4:
// 0xfffffff0080386a4: ldr x3, [x9, #0x150]
ldr x3, [x9, #344]
.globl _n51_wifi_core_code_fffffff0080386a8
_n51_wifi_core_code_fffffff0080386a8:
// 0xfffffff0080386a8: mov x1, x8
mov x1, x8
.globl _n51_wifi_core_code_fffffff0080386ac
_n51_wifi_core_code_fffffff0080386ac:
// 0xfffffff0080386ac: br x3
br x3
.globl _n51_wifi_core_code_fffffff0080386b0
_n51_wifi_core_code_fffffff0080386b0:
// 0xfffffff0080386b0: ldrb w8, [x0, #0x2d]
ldrb w8, [x0, #0x2d]
.globl _n51_wifi_core_code_fffffff0080386b4
_n51_wifi_core_code_fffffff0080386b4:
// 0xfffffff0080386b4: cmp w8, w2
cmp w8, w2
.globl _n51_wifi_core_code_fffffff0080386b8
_n51_wifi_core_code_fffffff0080386b8:
// 0xfffffff0080386b8: b.ne #0xfffffff0080386dc
b.ne _n51_wifi_core_code_fffffff0080386dc
.globl _n51_wifi_core_code_fffffff0080386bc
_n51_wifi_core_code_fffffff0080386bc:
// 0xfffffff0080386bc: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff0080386c0
_n51_wifi_core_code_fffffff0080386c0:
// 0xfffffff0080386c0: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff0080386c4
_n51_wifi_core_code_fffffff0080386c4:
// 0xfffffff0080386c4: add x0, x0, #0xc
add x0, x0, #0xc
.globl _n51_wifi_core_code_fffffff0080386c8
_n51_wifi_core_code_fffffff0080386c8:
// 0xfffffff0080386c8: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff0080386cc
_n51_wifi_core_code_fffffff0080386cc:
// 0xfffffff0080386cc: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff0080386d0
_n51_wifi_core_code_fffffff0080386d0:
// 0xfffffff0080386d0: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff0080386d4
_n51_wifi_core_code_fffffff0080386d4:
// 0xfffffff0080386d4: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff0080386d8
_n51_wifi_core_code_fffffff0080386d8:
// 0xfffffff0080386d8: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080386dc
_n51_wifi_core_code_fffffff0080386dc:
// 0xfffffff0080386dc: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080386e0
_n51_wifi_core_code_fffffff0080386e0:
// 0xfffffff0080386e0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080386e4
_n51_wifi_core_code_fffffff0080386e4:
// 0xfffffff0080386e4: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080386e8
_n51_wifi_core_code_fffffff0080386e8:
// 0xfffffff0080386e8: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080386ec
_n51_wifi_core_code_fffffff0080386ec:
// 0xfffffff0080386ec: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080386f0
_n51_wifi_core_code_fffffff0080386f0:
// 0xfffffff0080386f0: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff0080386f4
_n51_wifi_core_code_fffffff0080386f4:
// 0xfffffff0080386f4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080386f8
_n51_wifi_core_code_fffffff0080386f8:
// 0xfffffff0080386f8: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff0080386fc
_n51_wifi_core_code_fffffff0080386fc:
// 0xfffffff0080386fc: ldr x8, [x19, #0x4b8]
ldr x8, [x19, #0x4b8]
.globl _n51_wifi_core_code_fffffff008038700
_n51_wifi_core_code_fffffff008038700:
// 0xfffffff008038700: sub x0, x0, x8
sub x0, x0, x8
.globl _n51_wifi_core_code_fffffff008038704
_n51_wifi_core_code_fffffff008038704:
// 0xfffffff008038704: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_core_code_fffffff008038708
_n51_wifi_core_code_fffffff008038708:
// 0xfffffff008038708: bl #0xfffffff00775f214
bl _absolutetime_to_nanoseconds
.globl _n51_wifi_core_code_fffffff00803870c
_n51_wifi_core_code_fffffff00803870c:
// 0xfffffff00803870c: ldr x8, [sp, #8]
ldr x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008038710
_n51_wifi_core_code_fffffff008038710:
// 0xfffffff008038710: lsr x8, x8, #9
lsr x8, x8, #9
.globl _n51_wifi_core_code_fffffff008038714
_n51_wifi_core_code_fffffff008038714:
// 0xfffffff008038714: mov x9, #0x5a53
mov x9, #0x5a53
.globl _n51_wifi_core_code_fffffff008038718
_n51_wifi_core_code_fffffff008038718:
// 0xfffffff008038718: movk x9, #0xa09b, lsl #16
movk x9, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff00803871c
_n51_wifi_core_code_fffffff00803871c:
// 0xfffffff00803871c: movk x9, #0xb82f, lsl #32
movk x9, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff008038720
_n51_wifi_core_code_fffffff008038720:
// 0xfffffff008038720: movk x9, #0x44, lsl #48
movk x9, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff008038724
_n51_wifi_core_code_fffffff008038724:
// 0xfffffff008038724: umulh x8, x8, x9
umulh x8, x8, x9
.globl _n51_wifi_core_code_fffffff008038728
_n51_wifi_core_code_fffffff008038728:
// 0xfffffff008038728: lsr x0, x8, #0xb
lsr x0, x8, #0xb
.globl _n51_wifi_core_code_fffffff00803872c
_n51_wifi_core_code_fffffff00803872c:
// 0xfffffff00803872c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038730
_n51_wifi_core_code_fffffff008038730:
// 0xfffffff008038730: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038734
_n51_wifi_core_code_fffffff008038734:
// 0xfffffff008038734: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008038738
_n51_wifi_core_code_fffffff008038738:
// 0xfffffff008038738: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803873c
_n51_wifi_core_code_fffffff00803873c:
// 0xfffffff00803873c: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008038740
_n51_wifi_core_code_fffffff008038740:
// 0xfffffff008038740: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038744
_n51_wifi_core_code_fffffff008038744:
// 0xfffffff008038744: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038748
_n51_wifi_core_code_fffffff008038748:
// 0xfffffff008038748: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00803874c
_n51_wifi_core_code_fffffff00803874c:
// 0xfffffff00803874c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008038750
_n51_wifi_core_code_fffffff008038750:
// 0xfffffff008038750: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff008038754
_n51_wifi_core_code_fffffff008038754:
// 0xfffffff008038754: ldr x8, [x19, #0x4b8]
ldr x8, [x19, #0x4b8]
.globl _n51_wifi_core_code_fffffff008038758
_n51_wifi_core_code_fffffff008038758:
// 0xfffffff008038758: sub x0, x0, x8
sub x0, x0, x8
.globl _n51_wifi_core_code_fffffff00803875c
_n51_wifi_core_code_fffffff00803875c:
// 0xfffffff00803875c: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_core_code_fffffff008038760
_n51_wifi_core_code_fffffff008038760:
// 0xfffffff008038760: bl #0xfffffff00775f214
bl _absolutetime_to_nanoseconds
.globl _n51_wifi_core_code_fffffff008038764
_n51_wifi_core_code_fffffff008038764:
// 0xfffffff008038764: ldr x8, [sp, #8]
ldr x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008038768
_n51_wifi_core_code_fffffff008038768:
// 0xfffffff008038768: mov x9, #0x34db
mov x9, #0x34db
.globl _n51_wifi_core_code_fffffff00803876c
_n51_wifi_core_code_fffffff00803876c:
// 0xfffffff00803876c: movk x9, #0xd7b6, lsl #16
movk x9, #0xd7b6, lsl #16
.globl _n51_wifi_core_code_fffffff008038770
_n51_wifi_core_code_fffffff008038770:
// 0xfffffff008038770: movk x9, #0xde82, lsl #32
movk x9, #0xde82, lsl #32
.globl _n51_wifi_core_code_fffffff008038774
_n51_wifi_core_code_fffffff008038774:
// 0xfffffff008038774: movk x9, #0x431b, lsl #48
movk x9, #0x431b, lsl #48
.globl _n51_wifi_core_code_fffffff008038778
_n51_wifi_core_code_fffffff008038778:
// 0xfffffff008038778: umulh x8, x8, x9
umulh x8, x8, x9
.globl _n51_wifi_core_code_fffffff00803877c
_n51_wifi_core_code_fffffff00803877c:
// 0xfffffff00803877c: lsr x0, x8, #0x12
lsr x0, x8, #0x12
.globl _n51_wifi_core_code_fffffff008038780
_n51_wifi_core_code_fffffff008038780:
// 0xfffffff008038780: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038784
_n51_wifi_core_code_fffffff008038784:
// 0xfffffff008038784: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038788
_n51_wifi_core_code_fffffff008038788:
// 0xfffffff008038788: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00803878c
_n51_wifi_core_code_fffffff00803878c:
// 0xfffffff00803878c: ret 
ret 

// 16H88 BSSBeacon slot 45. Both capability getters shift from slot 36 to 37.
.globl _n51_wifi_core_code_fffffff008038790
_n51_wifi_core_code_fffffff008038790:
stp x20, x19, [sp, #-0x20]!
stp x29, x30, [sp, #0x10]
add x29, sp, #0x10
mov x19, x1
ldr x8, [x0]
ldr x8, [x8, #296]
blr x8
mov x20, x0
ldr x8, [x19]
ldr x8, [x8, #296]
mov x0, x19
blr x8
eor w8, w0, w20
tst w8, #0x10
cset w0, eq
ldp x29, x30, [sp, #0x10]
ldp x20, x19, [sp], #0x20
ret

.globl _n51_wifi_core_code_fffffff0080387d8
_n51_wifi_core_code_fffffff0080387d8:
// 0xfffffff0080387d8: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff0080387dc
_n51_wifi_core_code_fffffff0080387dc:
// 0xfffffff0080387dc: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff0080387e0
_n51_wifi_core_code_fffffff0080387e0:
// 0xfffffff0080387e0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080387e4
_n51_wifi_core_code_fffffff0080387e4:
// 0xfffffff0080387e4: ldr x8, [x8, #0x120]
ldr x8, [x8, #296]
.globl _n51_wifi_core_code_fffffff0080387e8
_n51_wifi_core_code_fffffff0080387e8:
// 0xfffffff0080387e8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080387ec
_n51_wifi_core_code_fffffff0080387ec:
// 0xfffffff0080387ec: ubfx w0, w0, #4, #1
ubfx w0, w0, #4, #1
.globl _n51_wifi_core_code_fffffff0080387f0
_n51_wifi_core_code_fffffff0080387f0:
// 0xfffffff0080387f0: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff0080387f4
_n51_wifi_core_code_fffffff0080387f4:
// 0xfffffff0080387f4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080387f8
_n51_wifi_core_code_fffffff0080387f8:
// 0xfffffff0080387f8: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080387fc
_n51_wifi_core_code_fffffff0080387fc:
// 0xfffffff0080387fc: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038800
_n51_wifi_core_code_fffffff008038800:
// 0xfffffff008038800: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008038804
_n51_wifi_core_code_fffffff008038804:
// 0xfffffff008038804: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008038808
_n51_wifi_core_code_fffffff008038808:
// 0xfffffff008038808: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803880c
_n51_wifi_core_code_fffffff00803880c:
// 0xfffffff00803880c: ldr x8, [x8, #0x170]
ldr x8, [x8, #376]
.globl _n51_wifi_core_code_fffffff008038810
_n51_wifi_core_code_fffffff008038810:
// 0xfffffff008038810: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038814
_n51_wifi_core_code_fffffff008038814:
// 0xfffffff008038814: cbz w0, #0xfffffff008038824
cbz w0, _n51_wifi_core_code_fffffff008038824
.globl _n51_wifi_core_code_fffffff008038818
_n51_wifi_core_code_fffffff008038818:
// 0xfffffff008038818: ldr x8, [x19, #0x4b0]
ldr x8, [x19, #0x4b0]
.globl _n51_wifi_core_code_fffffff00803881c
_n51_wifi_core_code_fffffff00803881c:
// 0xfffffff00803881c: cmp x8, #0
cmp x8, #0
.globl _n51_wifi_core_code_fffffff008038820
_n51_wifi_core_code_fffffff008038820:
// 0xfffffff008038820: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff008038824
_n51_wifi_core_code_fffffff008038824:
// 0xfffffff008038824: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038828
_n51_wifi_core_code_fffffff008038828:
// 0xfffffff008038828: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00803882c
_n51_wifi_core_code_fffffff00803882c:
// 0xfffffff00803882c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038830
_n51_wifi_core_code_fffffff008038830:
// 0xfffffff008038830: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008038834
_n51_wifi_core_code_fffffff008038834:
// 0xfffffff008038834: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038838
_n51_wifi_core_code_fffffff008038838:
// 0xfffffff008038838: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00803883c
_n51_wifi_core_code_fffffff00803883c:
// 0xfffffff00803883c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008038840
_n51_wifi_core_code_fffffff008038840:
// 0xfffffff008038840: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008038844
_n51_wifi_core_code_fffffff008038844:
// 0xfffffff008038844: ldr x8, [x8, #0x170]
ldr x8, [x8, #376]
.globl _n51_wifi_core_code_fffffff008038848
_n51_wifi_core_code_fffffff008038848:
// 0xfffffff008038848: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803884c
_n51_wifi_core_code_fffffff00803884c:
// 0xfffffff00803884c: cbz w0, #0xfffffff00803885c
cbz w0, _n51_wifi_core_code_fffffff00803885c
.globl _n51_wifi_core_code_fffffff008038850
_n51_wifi_core_code_fffffff008038850:
// 0xfffffff008038850: ldr x8, [x19, #0x4b0]
ldr x8, [x19, #0x4b0]
.globl _n51_wifi_core_code_fffffff008038854
_n51_wifi_core_code_fffffff008038854:
// 0xfffffff008038854: cmp x8, #0
cmp x8, #0
.globl _n51_wifi_core_code_fffffff008038858
_n51_wifi_core_code_fffffff008038858:
// 0xfffffff008038858: cset w0, ne
cset w0, ne
.globl _n51_wifi_core_code_fffffff00803885c
_n51_wifi_core_code_fffffff00803885c:
// 0xfffffff00803885c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038860
_n51_wifi_core_code_fffffff008038860:
// 0xfffffff008038860: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008038864
_n51_wifi_core_code_fffffff008038864:
// 0xfffffff008038864: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038868
_n51_wifi_core_code_fffffff008038868:
// 0xfffffff008038868: ldrb w0, [x0, #0x5b4]
ldrb w0, [x0, #0x5b4]
.globl _n51_wifi_core_code_fffffff00803886c
_n51_wifi_core_code_fffffff00803886c:
// 0xfffffff00803886c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038870
_n51_wifi_core_code_fffffff008038870:
// 0xfffffff008038870: ldrh w0, [x0, #0x4ce]
ldrh w0, [x0, #0x4ce]
.globl _n51_wifi_core_code_fffffff008038874
_n51_wifi_core_code_fffffff008038874:
// 0xfffffff008038874: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038878
_n51_wifi_core_code_fffffff008038878:
// 0xfffffff008038878: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff00803887c
_n51_wifi_core_code_fffffff00803887c:
// 0xfffffff00803887c: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008038880
_n51_wifi_core_code_fffffff008038880:
// 0xfffffff008038880: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008038884
_n51_wifi_core_code_fffffff008038884:
// 0xfffffff008038884: ldr x8, [x8, #0x120]
ldr x8, [x8, #296]
.globl _n51_wifi_core_code_fffffff008038888
_n51_wifi_core_code_fffffff008038888:
// 0xfffffff008038888: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803888c
_n51_wifi_core_code_fffffff00803888c:
// 0xfffffff00803888c: and w8, w0, #3
and w8, w0, #3
.globl _n51_wifi_core_code_fffffff008038890
_n51_wifi_core_code_fffffff008038890:
// 0xfffffff008038890: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008038894
_n51_wifi_core_code_fffffff008038894:
// 0xfffffff008038894: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff008038898
_n51_wifi_core_code_fffffff008038898:
// 0xfffffff008038898: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff00803889c
_n51_wifi_core_code_fffffff00803889c:
// 0xfffffff00803889c: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080388a0
_n51_wifi_core_code_fffffff0080388a0:
// 0xfffffff0080388a0: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff0080388a4
_n51_wifi_core_code_fffffff0080388a4:
// 0xfffffff0080388a4: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff0080388a8
_n51_wifi_core_code_fffffff0080388a8:
// 0xfffffff0080388a8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080388ac
_n51_wifi_core_code_fffffff0080388ac:
// 0xfffffff0080388ac: ldr x8, [x8, #0x120]
ldr x8, [x8, #296]
.globl _n51_wifi_core_code_fffffff0080388b0
_n51_wifi_core_code_fffffff0080388b0:
// 0xfffffff0080388b0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080388b4
_n51_wifi_core_code_fffffff0080388b4:
// 0xfffffff0080388b4: and x8, x0, #3
and x8, x0, #3
.globl _n51_wifi_core_code_fffffff0080388b8
_n51_wifi_core_code_fffffff0080388b8:
// 0xfffffff0080388b8: adrp x9, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff0080388bc
_n51_wifi_core_code_fffffff0080388bc:
// 0xfffffff0080388bc: add x9, x9, #0x558
adrp x9, _n51_wifi_core_data_fffffff007043558@GOTPAGE
ldr x9, [x9, _n51_wifi_core_data_fffffff007043558@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080388c0
_n51_wifi_core_code_fffffff0080388c0:
// 0xfffffff0080388c0: ldrb w0, [x9, x8]
ldrb w0, [x9, x8]
.globl _n51_wifi_core_code_fffffff0080388c4
_n51_wifi_core_code_fffffff0080388c4:
// 0xfffffff0080388c4: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff0080388c8
_n51_wifi_core_code_fffffff0080388c8:
// 0xfffffff0080388c8: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080388cc
_n51_wifi_core_code_fffffff0080388cc:
// 0xfffffff0080388cc: ldrh w0, [x0, #0x4c8]
ldrh w0, [x0, #0x4c8]
.globl _n51_wifi_core_code_fffffff0080388d0
_n51_wifi_core_code_fffffff0080388d0:
// 0xfffffff0080388d0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080388d4
_n51_wifi_core_code_fffffff0080388d4:
// 0xfffffff0080388d4: ldrh w8, [x0, #0x4c8]
ldrh w8, [x0, #0x4c8]
.globl _n51_wifi_core_code_fffffff0080388d8
_n51_wifi_core_code_fffffff0080388d8:
// 0xfffffff0080388d8: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff0080388dc
_n51_wifi_core_code_fffffff0080388dc:
// 0xfffffff0080388dc: strh w8, [x0, #0x4c8]
strh w8, [x0, #0x4c8]
.globl _n51_wifi_core_code_fffffff0080388e0
_n51_wifi_core_code_fffffff0080388e0:
// 0xfffffff0080388e0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080388e4
_n51_wifi_core_code_fffffff0080388e4:
// 0xfffffff0080388e4: strh wzr, [x0, #0x4c8]
strh wzr, [x0, #0x4c8]
.globl _n51_wifi_core_code_fffffff0080388e8
_n51_wifi_core_code_fffffff0080388e8:
// 0xfffffff0080388e8: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080388ec
_n51_wifi_core_code_fffffff0080388ec:
// 0xfffffff0080388ec: strb w1, [x0, #0x4ca]
strb w1, [x0, #0x4ca]
.globl _n51_wifi_core_code_fffffff0080388f0
_n51_wifi_core_code_fffffff0080388f0:
// 0xfffffff0080388f0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080388f4
_n51_wifi_core_code_fffffff0080388f4:
// 0xfffffff0080388f4: ldrb w0, [x0, #0x4ca]
ldrb w0, [x0, #0x4ca]
.globl _n51_wifi_core_code_fffffff0080388f8
_n51_wifi_core_code_fffffff0080388f8:
// 0xfffffff0080388f8: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080388fc
_n51_wifi_core_code_fffffff0080388fc:
// 0xfffffff0080388fc: strb w1, [x0, #0x4cc]
strb w1, [x0, #0x4cc]
.globl _n51_wifi_core_code_fffffff008038900
_n51_wifi_core_code_fffffff008038900:
// 0xfffffff008038900: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038904
_n51_wifi_core_code_fffffff008038904:
// 0xfffffff008038904: ldrb w0, [x0, #0x4cc]
ldrb w0, [x0, #0x4cc]
.globl _n51_wifi_core_code_fffffff008038908
_n51_wifi_core_code_fffffff008038908:
// 0xfffffff008038908: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803890c
_n51_wifi_core_code_fffffff00803890c:
// 0xfffffff00803890c: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff008038910
_n51_wifi_core_code_fffffff008038910:
// 0xfffffff008038910: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038914
_n51_wifi_core_code_fffffff008038914:
// 0xfffffff008038914: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038918
_n51_wifi_core_code_fffffff008038918:
// 0xfffffff008038918: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00803891c
_n51_wifi_core_code_fffffff00803891c:
// 0xfffffff00803891c: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff008038920
_n51_wifi_core_code_fffffff008038920:
// 0xfffffff008038920: mov x22, x4
mov x22, x4
.globl _n51_wifi_core_code_fffffff008038924
_n51_wifi_core_code_fffffff008038924:
// 0xfffffff008038924: mov x23, x3
mov x23, x3
.globl _n51_wifi_core_code_fffffff008038928
_n51_wifi_core_code_fffffff008038928:
// 0xfffffff008038928: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00803892c
_n51_wifi_core_code_fffffff00803892c:
// 0xfffffff00803892c: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff008038930
_n51_wifi_core_code_fffffff008038930:
// 0xfffffff008038930: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008038934
_n51_wifi_core_code_fffffff008038934:
// 0xfffffff008038934: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008038938
_n51_wifi_core_code_fffffff008038938:
// 0xfffffff008038938: ldr x8, [x8, #0x190]
ldr x8, [x8, #408]
.globl _n51_wifi_core_code_fffffff00803893c
_n51_wifi_core_code_fffffff00803893c:
// 0xfffffff00803893c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038940
_n51_wifi_core_code_fffffff008038940:
// 0xfffffff008038940: tst w0, w23
tst w0, w23
.globl _n51_wifi_core_code_fffffff008038944
_n51_wifi_core_code_fffffff008038944:
// 0xfffffff008038944: b.eq #0xfffffff008038990
b.eq _n51_wifi_core_code_fffffff008038990
.globl _n51_wifi_core_code_fffffff008038948
_n51_wifi_core_code_fffffff008038948:
// 0xfffffff008038948: cmp w22, #3
cmp w22, #3
.globl _n51_wifi_core_code_fffffff00803894c
_n51_wifi_core_code_fffffff00803894c:
// 0xfffffff00803894c: b.eq #0xfffffff008038968
b.eq _n51_wifi_core_code_fffffff008038968
.globl _n51_wifi_core_code_fffffff008038950
_n51_wifi_core_code_fffffff008038950:
// 0xfffffff008038950: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008038954
_n51_wifi_core_code_fffffff008038954:
// 0xfffffff008038954: ldr x8, [x8, #0x1a0]
ldr x8, [x8, #424]
.globl _n51_wifi_core_code_fffffff008038958
_n51_wifi_core_code_fffffff008038958:
// 0xfffffff008038958: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00803895c
_n51_wifi_core_code_fffffff00803895c:
// 0xfffffff00803895c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038960
_n51_wifi_core_code_fffffff008038960:
// 0xfffffff008038960: cmp w0, w22
cmp w0, w22
.globl _n51_wifi_core_code_fffffff008038964
_n51_wifi_core_code_fffffff008038964:
// 0xfffffff008038964: b.ne #0xfffffff008038990
b.ne _n51_wifi_core_code_fffffff008038990
.globl _n51_wifi_core_code_fffffff008038968
_n51_wifi_core_code_fffffff008038968:
// 0xfffffff008038968: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00803896c
_n51_wifi_core_code_fffffff00803896c:
// 0xfffffff00803896c: ldr x3, [x8, #0x150]
ldr x3, [x8, #344]
.globl _n51_wifi_core_code_fffffff008038970
_n51_wifi_core_code_fffffff008038970:
// 0xfffffff008038970: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff008038974
_n51_wifi_core_code_fffffff008038974:
// 0xfffffff008038974: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008038978
_n51_wifi_core_code_fffffff008038978:
// 0xfffffff008038978: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00803897c
_n51_wifi_core_code_fffffff00803897c:
// 0xfffffff00803897c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008038980
_n51_wifi_core_code_fffffff008038980:
// 0xfffffff008038980: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038984
_n51_wifi_core_code_fffffff008038984:
// 0xfffffff008038984: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038988
_n51_wifi_core_code_fffffff008038988:
// 0xfffffff008038988: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff00803898c
_n51_wifi_core_code_fffffff00803898c:
// 0xfffffff00803898c: br x3
br x3
.globl _n51_wifi_core_code_fffffff008038990
_n51_wifi_core_code_fffffff008038990:
// 0xfffffff008038990: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008038994
_n51_wifi_core_code_fffffff008038994:
// 0xfffffff008038994: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008038998
_n51_wifi_core_code_fffffff008038998:
// 0xfffffff008038998: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00803899c
_n51_wifi_core_code_fffffff00803899c:
// 0xfffffff00803899c: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080389a0
_n51_wifi_core_code_fffffff0080389a0:
// 0xfffffff0080389a0: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff0080389a4
_n51_wifi_core_code_fffffff0080389a4:
// 0xfffffff0080389a4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080389a8
_n51_wifi_core_code_fffffff0080389a8:
// 0xfffffff0080389a8: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff0080389ac
_n51_wifi_core_code_fffffff0080389ac:
// 0xfffffff0080389ac: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080389b0
_n51_wifi_core_code_fffffff0080389b0:
// 0xfffffff0080389b0: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080389b4
_n51_wifi_core_code_fffffff0080389b4:
// 0xfffffff0080389b4: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080389b8
_n51_wifi_core_code_fffffff0080389b8:
// 0xfffffff0080389b8: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080389bc
_n51_wifi_core_code_fffffff0080389bc:
// 0xfffffff0080389bc: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff0080389c0
_n51_wifi_core_code_fffffff0080389c0:
// 0xfffffff0080389c0: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff0080389c4
_n51_wifi_core_code_fffffff0080389c4:
// 0xfffffff0080389c4: ldr x8, [x1]
ldr x8, [x1]
.globl _n51_wifi_core_code_fffffff0080389c8
_n51_wifi_core_code_fffffff0080389c8:
// 0xfffffff0080389c8: ldr x8, [x8, #0x90]
ldr x8, [x8, #152]
.globl _n51_wifi_core_code_fffffff0080389cc
_n51_wifi_core_code_fffffff0080389cc:
// 0xfffffff0080389cc: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff0080389d0
_n51_wifi_core_code_fffffff0080389d0:
// 0xfffffff0080389d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080389d4
_n51_wifi_core_code_fffffff0080389d4:
// 0xfffffff0080389d4: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080389d8
_n51_wifi_core_code_fffffff0080389d8:
// 0xfffffff0080389d8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080389dc
_n51_wifi_core_code_fffffff0080389dc:
// 0xfffffff0080389dc: ldr x8, [x8, #0xa8]
ldr x8, [x8, #176]
.globl _n51_wifi_core_code_fffffff0080389e0
_n51_wifi_core_code_fffffff0080389e0:
// 0xfffffff0080389e0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080389e4
_n51_wifi_core_code_fffffff0080389e4:
// 0xfffffff0080389e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080389e8
_n51_wifi_core_code_fffffff0080389e8:
// 0xfffffff0080389e8: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff0080389ec
_n51_wifi_core_code_fffffff0080389ec:
// 0xfffffff0080389ec: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080389f0
_n51_wifi_core_code_fffffff0080389f0:
// 0xfffffff0080389f0: ldr x8, [x8, #0x190]
ldr x8, [x8, #408]
.globl _n51_wifi_core_code_fffffff0080389f4
_n51_wifi_core_code_fffffff0080389f4:
// 0xfffffff0080389f4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080389f8
_n51_wifi_core_code_fffffff0080389f8:
// 0xfffffff0080389f8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080389fc
_n51_wifi_core_code_fffffff0080389fc:
// 0xfffffff0080389fc: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008038a00
_n51_wifi_core_code_fffffff008038a00:
// 0xfffffff008038a00: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008038a04
_n51_wifi_core_code_fffffff008038a04:
// 0xfffffff008038a04: ldr x8, [x8, #0x1a0]
ldr x8, [x8, #424]
.globl _n51_wifi_core_code_fffffff008038a08
_n51_wifi_core_code_fffffff008038a08:
// 0xfffffff008038a08: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008038a0c
_n51_wifi_core_code_fffffff008038a0c:
// 0xfffffff008038a0c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038a10
_n51_wifi_core_code_fffffff008038a10:
// 0xfffffff008038a10: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008038a14
_n51_wifi_core_code_fffffff008038a14:
// 0xfffffff008038a14: ldr x5, [x8, #0x1e0]
ldr x5, [x8, #488]
.globl _n51_wifi_core_code_fffffff008038a18
_n51_wifi_core_code_fffffff008038a18:
// 0xfffffff008038a18: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008038a1c
_n51_wifi_core_code_fffffff008038a1c:
// 0xfffffff008038a1c: mov x3, x23
mov x3, x23
.globl _n51_wifi_core_code_fffffff008038a20
_n51_wifi_core_code_fffffff008038a20:
// 0xfffffff008038a20: mov x4, x0
mov x4, x0
.globl _n51_wifi_core_code_fffffff008038a24
_n51_wifi_core_code_fffffff008038a24:
// 0xfffffff008038a24: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008038a28
_n51_wifi_core_code_fffffff008038a28:
// 0xfffffff008038a28: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008038a2c
_n51_wifi_core_code_fffffff008038a2c:
// 0xfffffff008038a2c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008038a30
_n51_wifi_core_code_fffffff008038a30:
// 0xfffffff008038a30: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038a34
_n51_wifi_core_code_fffffff008038a34:
// 0xfffffff008038a34: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038a38
_n51_wifi_core_code_fffffff008038a38:
// 0xfffffff008038a38: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff008038a3c
_n51_wifi_core_code_fffffff008038a3c:
// 0xfffffff008038a3c: br x5
br x5
.globl _n51_wifi_core_code_fffffff008038a40
_n51_wifi_core_code_fffffff008038a40:
// 0xfffffff008038a40: sub sp, sp, #0x1d0
sub sp, sp, #0x1d0
.globl _n51_wifi_core_code_fffffff008038a44
_n51_wifi_core_code_fffffff008038a44:
// 0xfffffff008038a44: stp x28, x27, [sp, #0x170]
stp x28, x27, [sp, #0x170]
.globl _n51_wifi_core_code_fffffff008038a48
_n51_wifi_core_code_fffffff008038a48:
// 0xfffffff008038a48: stp x26, x25, [sp, #0x180]
stp x26, x25, [sp, #0x180]
.globl _n51_wifi_core_code_fffffff008038a4c
_n51_wifi_core_code_fffffff008038a4c:
// 0xfffffff008038a4c: stp x24, x23, [sp, #0x190]
stp x24, x23, [sp, #0x190]
.globl _n51_wifi_core_code_fffffff008038a50
_n51_wifi_core_code_fffffff008038a50:
// 0xfffffff008038a50: stp x22, x21, [sp, #0x1a0]
stp x22, x21, [sp, #0x1a0]
.globl _n51_wifi_core_code_fffffff008038a54
_n51_wifi_core_code_fffffff008038a54:
// 0xfffffff008038a54: stp x20, x19, [sp, #0x1b0]
stp x20, x19, [sp, #0x1b0]
.globl _n51_wifi_core_code_fffffff008038a58
_n51_wifi_core_code_fffffff008038a58:
// 0xfffffff008038a58: stp x29, x30, [sp, #0x1c0]
stp x29, x30, [sp, #0x1c0]
.globl _n51_wifi_core_code_fffffff008038a5c
_n51_wifi_core_code_fffffff008038a5c:
// 0xfffffff008038a5c: add x29, sp, #0x1c0
add x29, sp, #0x1c0
.globl _n51_wifi_core_code_fffffff008038a60
_n51_wifi_core_code_fffffff008038a60:
// 0xfffffff008038a60: str w5, [sp, #0xbc]
str w5, [sp, #0xbc]
.globl _n51_wifi_core_code_fffffff008038a64
_n51_wifi_core_code_fffffff008038a64:
// 0xfffffff008038a64: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff008038a68
_n51_wifi_core_code_fffffff008038a68:
// 0xfffffff008038a68: stur x3, [x29, #-0x90]
stur x3, [x29, #-0x90]
.globl _n51_wifi_core_code_fffffff008038a6c
_n51_wifi_core_code_fffffff008038a6c:
// 0xfffffff008038a6c: mov x26, x2
mov x26, x2
.globl _n51_wifi_core_code_fffffff008038a70
_n51_wifi_core_code_fffffff008038a70:
// 0xfffffff008038a70: mov x25, x1
mov x25, x1
.globl _n51_wifi_core_code_fffffff008038a74
_n51_wifi_core_code_fffffff008038a74:
// 0xfffffff008038a74: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff008038a78
_n51_wifi_core_code_fffffff008038a78:
// 0xfffffff008038a78: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008038a7c
_n51_wifi_core_code_fffffff008038a7c:
// 0xfffffff008038a7c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008038a80
_n51_wifi_core_code_fffffff008038a80:
// 0xfffffff008038a80: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff008038a84
_n51_wifi_core_code_fffffff008038a84:
// 0xfffffff008038a84: stur x8, [x29, #-0x60]
stur x8, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff008038a88
_n51_wifi_core_code_fffffff008038a88:
// 0xfffffff008038a88: sturb wzr, [x29, #-0x74]
sturb wzr, [x29, #-0x74]
.globl _n51_wifi_core_code_fffffff008038a8c
_n51_wifi_core_code_fffffff008038a8c:
// 0xfffffff008038a8c: ldrb w8, [x0, #0x8d]
ldrb w8, [x0, #0x8d]
.globl _n51_wifi_core_code_fffffff008038a90
_n51_wifi_core_code_fffffff008038a90:
// 0xfffffff008038a90: cbz w8, #0xfffffff008038ab0
cbz w8, _n51_wifi_core_code_fffffff008038ab0
.globl _n51_wifi_core_code_fffffff008038a94
_n51_wifi_core_code_fffffff008038a94:
// 0xfffffff008038a94: ldrsb x8, [x24, #0x8c]
ldrsb x8, [x24, #0x8c]
.globl _n51_wifi_core_code_fffffff008038a98
_n51_wifi_core_code_fffffff008038a98:
// 0xfffffff008038a98: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008038a9c
_n51_wifi_core_code_fffffff008038a9c:
// 0xfffffff008038a9c: adrp x2, #0xfffffff00724f000
nop
.globl _n51_wifi_core_code_fffffff008038aa0
_n51_wifi_core_code_fffffff008038aa0:
// 0xfffffff008038aa0: add x2, x2, #0xff1
adrp x2, L_n51_core_helpers_string_fffffff00724fff1@PAGE
add x2, x2, L_n51_core_helpers_string_fffffff00724fff1@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038aa4
_n51_wifi_core_code_fffffff008038aa4:
// 0xfffffff008038aa4: sub x0, x29, #0x74
sub x0, x29, #0x74
.globl _n51_wifi_core_code_fffffff008038aa8
_n51_wifi_core_code_fffffff008038aa8:
// 0xfffffff008038aa8: mov w1, #0x14
mov w1, #0x14
.globl _n51_wifi_core_code_fffffff008038aac
_n51_wifi_core_code_fffffff008038aac:
// 0xfffffff008038aac: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff008038ab0
_n51_wifi_core_code_fffffff008038ab0:
// 0xfffffff008038ab0: sturb wzr, [x29, #-0x88]
sturb wzr, [x29, #-0x88]
.globl _n51_wifi_core_code_fffffff008038ab4
_n51_wifi_core_code_fffffff008038ab4:
// 0xfffffff008038ab4: ldrb w8, [x24, #0x7c]
ldrb w8, [x24, #0x7c]
.globl _n51_wifi_core_code_fffffff008038ab8
_n51_wifi_core_code_fffffff008038ab8:
// 0xfffffff008038ab8: cbz w8, #0xfffffff008038ad8
cbz w8, _n51_wifi_core_code_fffffff008038ad8
.globl _n51_wifi_core_code_fffffff008038abc
_n51_wifi_core_code_fffffff008038abc:
// 0xfffffff008038abc: ldrsh x8, [x24, #0x78]
ldrsh x8, [x24, #0x78]
.globl _n51_wifi_core_code_fffffff008038ac0
_n51_wifi_core_code_fffffff008038ac0:
// 0xfffffff008038ac0: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008038ac4
_n51_wifi_core_code_fffffff008038ac4:
// 0xfffffff008038ac4: adrp x2, #0xfffffff00724f000
nop
.globl _n51_wifi_core_code_fffffff008038ac8
_n51_wifi_core_code_fffffff008038ac8:
// 0xfffffff008038ac8: add x2, x2, #0xffa
adrp x2, L_n51_core_helpers_string_fffffff00724fffa@PAGE
add x2, x2, L_n51_core_helpers_string_fffffff00724fffa@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038acc
_n51_wifi_core_code_fffffff008038acc:
// 0xfffffff008038acc: sub x0, x29, #0x88
sub x0, x29, #0x88
.globl _n51_wifi_core_code_fffffff008038ad0
_n51_wifi_core_code_fffffff008038ad0:
// 0xfffffff008038ad0: mov w1, #0x14
mov w1, #0x14
.globl _n51_wifi_core_code_fffffff008038ad4
_n51_wifi_core_code_fffffff008038ad4:
// 0xfffffff008038ad4: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff008038ad8
_n51_wifi_core_code_fffffff008038ad8:
// 0xfffffff008038ad8: stur x19, [x29, #-0xa0]
stur x19, [x29, #-0xa0]
.globl _n51_wifi_core_code_fffffff008038adc
_n51_wifi_core_code_fffffff008038adc:
// 0xfffffff008038adc: mov w20, #0x400
mov w20, #0x400
.globl _n51_wifi_core_code_fffffff008038ae0
_n51_wifi_core_code_fffffff008038ae0:
// 0xfffffff008038ae0: mov w0, #0x400
mov w0, #0x400
.globl _n51_wifi_core_code_fffffff008038ae4
_n51_wifi_core_code_fffffff008038ae4:
// 0xfffffff008038ae4: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff008038ae8
_n51_wifi_core_code_fffffff008038ae8:
// 0xfffffff008038ae8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008038aec
_n51_wifi_core_code_fffffff008038aec:
// 0xfffffff008038aec: cmp x0, #0
cmp x0, #0
.globl _n51_wifi_core_code_fffffff008038af0
_n51_wifi_core_code_fffffff008038af0:
// 0xfffffff008038af0: csel x8, xzr, x20, eq
csel x8, xzr, x20, eq
.globl _n51_wifi_core_code_fffffff008038af4
_n51_wifi_core_code_fffffff008038af4:
// 0xfffffff008038af4: stur x8, [x29, #-0x98]
stur x8, [x29, #-0x98]
.globl _n51_wifi_core_code_fffffff008038af8
_n51_wifi_core_code_fffffff008038af8:
// 0xfffffff008038af8: cbz x0, #0xfffffff008038cb8
cbz x0, _n51_wifi_core_code_fffffff008038cb8
.globl _n51_wifi_core_code_fffffff008038afc
_n51_wifi_core_code_fffffff008038afc:
// 0xfffffff008038afc: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff008038b00
_n51_wifi_core_code_fffffff008038b00:
// 0xfffffff008038b00: adrp x8, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008038b04
_n51_wifi_core_code_fffffff008038b04:
// 0xfffffff008038b04: add x8, x8, #0x73b
adrp x8, L_n51_core_helpers_string_fffffff0071c973b@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038b08
_n51_wifi_core_code_fffffff008038b08:
// 0xfffffff008038b08: adrp x9, #0xfffffff007218000
nop
.globl _n51_wifi_core_code_fffffff008038b0c
_n51_wifi_core_code_fffffff008038b0c:
// 0xfffffff008038b0c: add x9, x9, #0x918
adrp x9, L_n51_core_helpers_string_fffffff007218918@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff007218918@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038b10
_n51_wifi_core_code_fffffff008038b10:
// 0xfffffff008038b10: cmp x26, #0
cmp x26, #0
.globl _n51_wifi_core_code_fffffff008038b14
_n51_wifi_core_code_fffffff008038b14:
// 0xfffffff008038b14: csel x9, x9, x8, ne
csel x9, x9, x8, ne
.globl _n51_wifi_core_code_fffffff008038b18
_n51_wifi_core_code_fffffff008038b18:
// 0xfffffff008038b18: stur x9, [x29, #-0xa8]
stur x9, [x29, #-0xa8]
.globl _n51_wifi_core_code_fffffff008038b1c
_n51_wifi_core_code_fffffff008038b1c:
// 0xfffffff008038b1c: csel x9, x26, x8, ne
csel x9, x26, x8, ne
.globl _n51_wifi_core_code_fffffff008038b20
_n51_wifi_core_code_fffffff008038b20:
// 0xfffffff008038b20: stur x9, [x29, #-0xb0]
stur x9, [x29, #-0xb0]
.globl _n51_wifi_core_code_fffffff008038b24
_n51_wifi_core_code_fffffff008038b24:
// 0xfffffff008038b24: adrp x9, #0xfffffff007250000
nop
.globl _n51_wifi_core_code_fffffff008038b28
_n51_wifi_core_code_fffffff008038b28:
// 0xfffffff008038b28: add x9, x9, #4
adrp x9, L_n51_core_helpers_string_fffffff007250004@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff007250004@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038b2c
_n51_wifi_core_code_fffffff008038b2c:
// 0xfffffff008038b2c: csel x8, x9, x8, ne
csel x8, x9, x8, ne
.globl _n51_wifi_core_code_fffffff008038b30
_n51_wifi_core_code_fffffff008038b30:
// 0xfffffff008038b30: stur x8, [x29, #-0xb8]
stur x8, [x29, #-0xb8]
.globl _n51_wifi_core_code_fffffff008038b34
_n51_wifi_core_code_fffffff008038b34:
// 0xfffffff008038b34: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038b38
_n51_wifi_core_code_fffffff008038b38:
// 0xfffffff008038b38: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff008038b3c
_n51_wifi_core_code_fffffff008038b3c:
// 0xfffffff008038b3c: ldrb w8, [x24, #0x4f]
ldrb w8, [x24, #0x4f]
.globl _n51_wifi_core_code_fffffff008038b40
_n51_wifi_core_code_fffffff008038b40:
// 0xfffffff008038b40: stp x8, x0, [x29, #-0xc8]
stp x8, x0, [x29, #-0xc8]
.globl _n51_wifi_core_code_fffffff008038b44
_n51_wifi_core_code_fffffff008038b44:
// 0xfffffff008038b44: ldrb w8, [x24, #0x50]
ldrb w8, [x24, #0x50]
.globl _n51_wifi_core_code_fffffff008038b48
_n51_wifi_core_code_fffffff008038b48:
// 0xfffffff008038b48: stur x8, [x29, #-0xd0]
stur x8, [x29, #-0xd0]
.globl _n51_wifi_core_code_fffffff008038b4c
_n51_wifi_core_code_fffffff008038b4c:
// 0xfffffff008038b4c: ldrb w8, [x24, #0x51]
ldrb w8, [x24, #0x51]
.globl _n51_wifi_core_code_fffffff008038b50
_n51_wifi_core_code_fffffff008038b50:
// 0xfffffff008038b50: stur x8, [x29, #-0xd8]
stur x8, [x29, #-0xd8]
.globl _n51_wifi_core_code_fffffff008038b54
_n51_wifi_core_code_fffffff008038b54:
// 0xfffffff008038b54: ldrb w8, [x24, #0x52]
ldrb w8, [x24, #0x52]
.globl _n51_wifi_core_code_fffffff008038b58
_n51_wifi_core_code_fffffff008038b58:
// 0xfffffff008038b58: str x8, [sp, #0xe0]
str x8, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008038b5c
_n51_wifi_core_code_fffffff008038b5c:
// 0xfffffff008038b5c: ldrb w8, [x24, #0x53]
ldrb w8, [x24, #0x53]
.globl _n51_wifi_core_code_fffffff008038b60
_n51_wifi_core_code_fffffff008038b60:
// 0xfffffff008038b60: str x8, [sp, #0xd8]
str x8, [sp, #0xd8]
.globl _n51_wifi_core_code_fffffff008038b64
_n51_wifi_core_code_fffffff008038b64:
// 0xfffffff008038b64: ldrb w8, [x24, #0x54]
ldrb w8, [x24, #0x54]
.globl _n51_wifi_core_code_fffffff008038b68
_n51_wifi_core_code_fffffff008038b68:
// 0xfffffff008038b68: str x8, [sp, #0xd0]
str x8, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff008038b6c
_n51_wifi_core_code_fffffff008038b6c:
// 0xfffffff008038b6c: ldrsh x8, [x24, #0x7a]
ldrsh x8, [x24, #0x7a]
.globl _n51_wifi_core_code_fffffff008038b70
_n51_wifi_core_code_fffffff008038b70:
// 0xfffffff008038b70: str x8, [sp, #0xc8]
str x8, [sp, #0xc8]
.globl _n51_wifi_core_code_fffffff008038b74
_n51_wifi_core_code_fffffff008038b74:
// 0xfffffff008038b74: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff008038b78
_n51_wifi_core_code_fffffff008038b78:
// 0xfffffff008038b78: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff008038b7c
_n51_wifi_core_code_fffffff008038b7c:
// 0xfffffff008038b7c: ldr w9, [x24, #0x74]
ldr w9, [x24, #0x74]
.globl _n51_wifi_core_code_fffffff008038b80
_n51_wifi_core_code_fffffff008038b80:
// 0xfffffff008038b80: str x9, [sp, #0xc0]
str x9, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff008038b84
_n51_wifi_core_code_fffffff008038b84:
// 0xfffffff008038b84: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038b88
_n51_wifi_core_code_fffffff008038b88:
// 0xfffffff008038b88: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038b8c
_n51_wifi_core_code_fffffff008038b8c:
// 0xfffffff008038b8c: mov x27, x0
mov x27, x0
.globl _n51_wifi_core_code_fffffff008038b90
_n51_wifi_core_code_fffffff008038b90:
// 0xfffffff008038b90: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff008038b94
_n51_wifi_core_code_fffffff008038b94:
// 0xfffffff008038b94: ldr x8, [x8, #0xe8]
ldr x8, [x8, #240]
.globl _n51_wifi_core_code_fffffff008038b98
_n51_wifi_core_code_fffffff008038b98:
// 0xfffffff008038b98: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038b9c
_n51_wifi_core_code_fffffff008038b9c:
// 0xfffffff008038b9c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038ba0
_n51_wifi_core_code_fffffff008038ba0:
// 0xfffffff008038ba0: mov x28, x0
mov x28, x0
.globl _n51_wifi_core_code_fffffff008038ba4
_n51_wifi_core_code_fffffff008038ba4:
// 0xfffffff008038ba4: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff008038ba8
_n51_wifi_core_code_fffffff008038ba8:
// 0xfffffff008038ba8: ldr x8, [x8, #0x100]
ldr x8, [x8, #264]
.globl _n51_wifi_core_code_fffffff008038bac
_n51_wifi_core_code_fffffff008038bac:
// 0xfffffff008038bac: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038bb0
_n51_wifi_core_code_fffffff008038bb0:
// 0xfffffff008038bb0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038bb4
_n51_wifi_core_code_fffffff008038bb4:
// 0xfffffff008038bb4: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008038bb8
_n51_wifi_core_code_fffffff008038bb8:
// 0xfffffff008038bb8: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff008038bbc
_n51_wifi_core_code_fffffff008038bbc:
// 0xfffffff008038bbc: ldr x8, [x8, #0x190]
ldr x8, [x8, #408]
.globl _n51_wifi_core_code_fffffff008038bc0
_n51_wifi_core_code_fffffff008038bc0:
// 0xfffffff008038bc0: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038bc4
_n51_wifi_core_code_fffffff008038bc4:
// 0xfffffff008038bc4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038bc8
_n51_wifi_core_code_fffffff008038bc8:
// 0xfffffff008038bc8: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008038bcc
_n51_wifi_core_code_fffffff008038bcc:
// 0xfffffff008038bcc: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff008038bd0
_n51_wifi_core_code_fffffff008038bd0:
// 0xfffffff008038bd0: ldr x8, [x8, #0x198]
ldr x8, [x8, #416]
.globl _n51_wifi_core_code_fffffff008038bd4
_n51_wifi_core_code_fffffff008038bd4:
// 0xfffffff008038bd4: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038bd8
_n51_wifi_core_code_fffffff008038bd8:
// 0xfffffff008038bd8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038bdc
_n51_wifi_core_code_fffffff008038bdc:
// 0xfffffff008038bdc: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008038be0
_n51_wifi_core_code_fffffff008038be0:
// 0xfffffff008038be0: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff008038be4
_n51_wifi_core_code_fffffff008038be4:
// 0xfffffff008038be4: ldr x8, [x8, #0x1a8]
ldr x8, [x8, #432]
.globl _n51_wifi_core_code_fffffff008038be8
_n51_wifi_core_code_fffffff008038be8:
// 0xfffffff008038be8: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038bec
_n51_wifi_core_code_fffffff008038bec:
// 0xfffffff008038bec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038bf0
_n51_wifi_core_code_fffffff008038bf0:
// 0xfffffff008038bf0: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008038bf4
_n51_wifi_core_code_fffffff008038bf4:
// 0xfffffff008038bf4: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff008038bf8
_n51_wifi_core_code_fffffff008038bf8:
// 0xfffffff008038bf8: ldr x8, [x8, #0x158]
ldr x8, [x8, #352]
.globl _n51_wifi_core_code_fffffff008038bfc
_n51_wifi_core_code_fffffff008038bfc:
// 0xfffffff008038bfc: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038c00
_n51_wifi_core_code_fffffff008038c00:
// 0xfffffff008038c00: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038c04
_n51_wifi_core_code_fffffff008038c04:
// 0xfffffff008038c04: mov w26, w0
mov w26, w0
.globl _n51_wifi_core_code_fffffff008038c08
_n51_wifi_core_code_fffffff008038c08:
// 0xfffffff008038c08: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff008038c0c
_n51_wifi_core_code_fffffff008038c0c:
// 0xfffffff008038c0c: ldr x8, [x8, #0xa8]
ldr x8, [x8, #176]
.globl _n51_wifi_core_code_fffffff008038c10
_n51_wifi_core_code_fffffff008038c10:
// 0xfffffff008038c10: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008038c14
_n51_wifi_core_code_fffffff008038c14:
// 0xfffffff008038c14: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038c18
_n51_wifi_core_code_fffffff008038c18:
// 0xfffffff008038c18: stp x26, x0, [sp, #0xa8]
stp x26, x0, [sp, #0xa8]
.globl _n51_wifi_core_code_fffffff008038c1c
_n51_wifi_core_code_fffffff008038c1c:
// 0xfffffff008038c1c: stp x20, x21, [sp, #0x98]
stp x20, x21, [sp, #0x98]
.globl _n51_wifi_core_code_fffffff008038c20
_n51_wifi_core_code_fffffff008038c20:
// 0xfffffff008038c20: stp x22, x23, [sp, #0x88]
stp x22, x23, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff008038c24
_n51_wifi_core_code_fffffff008038c24:
// 0xfffffff008038c24: stp x27, x28, [sp, #0x78]
stp x27, x28, [sp, #0x78]
.globl _n51_wifi_core_code_fffffff008038c28
_n51_wifi_core_code_fffffff008038c28:
// 0xfffffff008038c28: sub x8, x29, #0x74
sub x8, x29, #0x74
.globl _n51_wifi_core_code_fffffff008038c2c
_n51_wifi_core_code_fffffff008038c2c:
// 0xfffffff008038c2c: str x8, [sp, #0x70]
str x8, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008038c30
_n51_wifi_core_code_fffffff008038c30:
// 0xfffffff008038c30: sub x8, x29, #0x88
sub x8, x29, #0x88
.globl _n51_wifi_core_code_fffffff008038c34
_n51_wifi_core_code_fffffff008038c34:
// 0xfffffff008038c34: str x8, [sp, #0x60]
str x8, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008038c38
_n51_wifi_core_code_fffffff008038c38:
// 0xfffffff008038c38: ldr x8, [sp, #0xc8]
ldr x8, [sp, #0xc8]
.globl _n51_wifi_core_code_fffffff008038c3c
_n51_wifi_core_code_fffffff008038c3c:
// 0xfffffff008038c3c: str x8, [sp, #0x68]
str x8, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff008038c40
_n51_wifi_core_code_fffffff008038c40:
// 0xfffffff008038c40: ldr x8, [sp, #0xd0]
ldr x8, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff008038c44
_n51_wifi_core_code_fffffff008038c44:
// 0xfffffff008038c44: str x8, [sp, #0x50]
str x8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008038c48
_n51_wifi_core_code_fffffff008038c48:
// 0xfffffff008038c48: ldr x8, [sp, #0xc0]
ldr x8, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff008038c4c
_n51_wifi_core_code_fffffff008038c4c:
// 0xfffffff008038c4c: str x8, [sp, #0x58]
str x8, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008038c50
_n51_wifi_core_code_fffffff008038c50:
// 0xfffffff008038c50: ldr x8, [sp, #0xe0]
ldr x8, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008038c54
_n51_wifi_core_code_fffffff008038c54:
// 0xfffffff008038c54: str x8, [sp, #0x40]
str x8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008038c58
_n51_wifi_core_code_fffffff008038c58:
// 0xfffffff008038c58: ldr x8, [sp, #0xd8]
ldr x8, [sp, #0xd8]
.globl _n51_wifi_core_code_fffffff008038c5c
_n51_wifi_core_code_fffffff008038c5c:
// 0xfffffff008038c5c: str x8, [sp, #0x48]
str x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008038c60
_n51_wifi_core_code_fffffff008038c60:
// 0xfffffff008038c60: ldur x8, [x29, #-0xd0]
ldur x8, [x29, #-0xd0]
.globl _n51_wifi_core_code_fffffff008038c64
_n51_wifi_core_code_fffffff008038c64:
// 0xfffffff008038c64: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008038c68
_n51_wifi_core_code_fffffff008038c68:
// 0xfffffff008038c68: ldur x8, [x29, #-0xd8]
ldur x8, [x29, #-0xd8]
.globl _n51_wifi_core_code_fffffff008038c6c
_n51_wifi_core_code_fffffff008038c6c:
// 0xfffffff008038c6c: str x8, [sp, #0x38]
str x8, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff008038c70
_n51_wifi_core_code_fffffff008038c70:
// 0xfffffff008038c70: ldur x8, [x29, #-0xc0]
ldur x8, [x29, #-0xc0]
.globl _n51_wifi_core_code_fffffff008038c74
_n51_wifi_core_code_fffffff008038c74:
// 0xfffffff008038c74: str x8, [sp, #0x20]
str x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038c78
_n51_wifi_core_code_fffffff008038c78:
// 0xfffffff008038c78: ldur x8, [x29, #-0xc8]
ldur x8, [x29, #-0xc8]
.globl _n51_wifi_core_code_fffffff008038c7c
_n51_wifi_core_code_fffffff008038c7c:
// 0xfffffff008038c7c: str x8, [sp, #0x28]
str x8, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008038c80
_n51_wifi_core_code_fffffff008038c80:
// 0xfffffff008038c80: adrp x2, #0xfffffff007250000
nop
.globl _n51_wifi_core_code_fffffff008038c84
_n51_wifi_core_code_fffffff008038c84:
// 0xfffffff008038c84: add x2, x2, #7
adrp x2, L_n51_core_helpers_string_fffffff007250007@PAGE
add x2, x2, L_n51_core_helpers_string_fffffff007250007@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038c88
_n51_wifi_core_code_fffffff008038c88:
// 0xfffffff008038c88: ldur x8, [x29, #-0xb8]
ldur x8, [x29, #-0xb8]
.globl _n51_wifi_core_code_fffffff008038c8c
_n51_wifi_core_code_fffffff008038c8c:
// 0xfffffff008038c8c: stp x8, x25, [sp, #0x10]
stp x8, x25, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038c90
_n51_wifi_core_code_fffffff008038c90:
// 0xfffffff008038c90: mov w1, #0x3ff
mov w1, #0x3ff
.globl _n51_wifi_core_code_fffffff008038c94
_n51_wifi_core_code_fffffff008038c94:
// 0xfffffff008038c94: ldur x8, [x29, #-0xa8]
ldur x8, [x29, #-0xa8]
.globl _n51_wifi_core_code_fffffff008038c98
_n51_wifi_core_code_fffffff008038c98:
// 0xfffffff008038c98: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008038c9c
_n51_wifi_core_code_fffffff008038c9c:
// 0xfffffff008038c9c: ldur x8, [x29, #-0xb0]
ldur x8, [x29, #-0xb0]
.globl _n51_wifi_core_code_fffffff008038ca0
_n51_wifi_core_code_fffffff008038ca0:
// 0xfffffff008038ca0: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008038ca4
_n51_wifi_core_code_fffffff008038ca4:
// 0xfffffff008038ca4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008038ca8
_n51_wifi_core_code_fffffff008038ca8:
// 0xfffffff008038ca8: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff008038cac
_n51_wifi_core_code_fffffff008038cac:
// 0xfffffff008038cac: bic w20, w0, w0, asr #31
bic w20, w0, w0, asr #31
.globl _n51_wifi_core_code_fffffff008038cb0
_n51_wifi_core_code_fffffff008038cb0:
// 0xfffffff008038cb0: mov w21, #1
mov w21, #1
.globl _n51_wifi_core_code_fffffff008038cb4
_n51_wifi_core_code_fffffff008038cb4:
// 0xfffffff008038cb4: b #0xfffffff008038cc0
b _n51_wifi_core_code_fffffff008038cc0
.globl _n51_wifi_core_code_fffffff008038cb8
_n51_wifi_core_code_fffffff008038cb8:
// 0xfffffff008038cb8: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff008038cbc
_n51_wifi_core_code_fffffff008038cbc:
// 0xfffffff008038cbc: mov w20, #0
mov w20, #0
.globl _n51_wifi_core_code_fffffff008038cc0
_n51_wifi_core_code_fffffff008038cc0:
// 0xfffffff008038cc0: ldrb w8, [x24, #0x2d]
ldrb w8, [x24, #0x2d]
.globl _n51_wifi_core_code_fffffff008038cc4
_n51_wifi_core_code_fffffff008038cc4:
// 0xfffffff008038cc4: eor w22, w21, #1
eor w22, w21, #1
.globl _n51_wifi_core_code_fffffff008038cc8
_n51_wifi_core_code_fffffff008038cc8:
// 0xfffffff008038cc8: cbz w8, #0xfffffff008038d54
cbz w8, _n51_wifi_core_code_fffffff008038d54
.globl _n51_wifi_core_code_fffffff008038ccc
_n51_wifi_core_code_fffffff008038ccc:
// 0xfffffff008038ccc: mov x23, #0
mov x23, #0
.globl _n51_wifi_core_code_fffffff008038cd0
_n51_wifi_core_code_fffffff008038cd0:
// 0xfffffff008038cd0: add x27, x24, #0xc
add x27, x24, #0xc
.globl _n51_wifi_core_code_fffffff008038cd4
_n51_wifi_core_code_fffffff008038cd4:
// 0xfffffff008038cd4: mov w28, #0x3ff
mov w28, #0x3ff
.globl _n51_wifi_core_code_fffffff008038cd8
_n51_wifi_core_code_fffffff008038cd8:
// 0xfffffff008038cd8: adrp x25, #0xfffffff007250000
nop
.globl _n51_wifi_core_code_fffffff008038cdc
_n51_wifi_core_code_fffffff008038cdc:
// 0xfffffff008038cdc: add x25, x25, #0xa2
adrp x25, L_n51_core_helpers_string_fffffff0072500a2@PAGE
add x25, x25, L_n51_core_helpers_string_fffffff0072500a2@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038ce0
_n51_wifi_core_code_fffffff008038ce0:
// 0xfffffff008038ce0: adrp x26, #0xfffffff00717e000
nop
.globl _n51_wifi_core_code_fffffff008038ce4
_n51_wifi_core_code_fffffff008038ce4:
// 0xfffffff008038ce4: add x26, x26, #0xa00
adrp x26, L_n51_core_helpers_string_fffffff00717ea00@PAGE
add x26, x26, L_n51_core_helpers_string_fffffff00717ea00@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038ce8
_n51_wifi_core_code_fffffff008038ce8:
// 0xfffffff008038ce8: ldrb w8, [x27, x23]
ldrb w8, [x27, x23]
.globl _n51_wifi_core_code_fffffff008038cec
_n51_wifi_core_code_fffffff008038cec:
// 0xfffffff008038cec: sub w10, w8, #0x20
sub w10, w8, #0x20
.globl _n51_wifi_core_code_fffffff008038cf0
_n51_wifi_core_code_fffffff008038cf0:
// 0xfffffff008038cf0: cmp w20, #0x3ff
cmp w20, #0x3ff
.globl _n51_wifi_core_code_fffffff008038cf4
_n51_wifi_core_code_fffffff008038cf4:
// 0xfffffff008038cf4: cset w9, gt
cset w9, gt
.globl _n51_wifi_core_code_fffffff008038cf8
_n51_wifi_core_code_fffffff008038cf8:
// 0xfffffff008038cf8: orr w9, w9, w22
orr w9, w9, w22
.globl _n51_wifi_core_code_fffffff008038cfc
_n51_wifi_core_code_fffffff008038cfc:
// 0xfffffff008038cfc: cmp w10, #0x5e
cmp w10, #0x5e
.globl _n51_wifi_core_code_fffffff008038d00
_n51_wifi_core_code_fffffff008038d00:
// 0xfffffff008038d00: b.ls #0xfffffff008038d20
b.ls _n51_wifi_core_code_fffffff008038d20
.globl _n51_wifi_core_code_fffffff008038d04
_n51_wifi_core_code_fffffff008038d04:
// 0xfffffff008038d04: tbnz w9, #0, #0xfffffff008038d44
tbnz w9, #0, _n51_wifi_core_code_fffffff008038d44
.globl _n51_wifi_core_code_fffffff008038d08
_n51_wifi_core_code_fffffff008038d08:
// 0xfffffff008038d08: add x0, x19, w20, sxtw
add x0, x19, w20, sxtw
.globl _n51_wifi_core_code_fffffff008038d0c
_n51_wifi_core_code_fffffff008038d0c:
// 0xfffffff008038d0c: sub w9, w28, w20
sub w9, w28, w20
.globl _n51_wifi_core_code_fffffff008038d10
_n51_wifi_core_code_fffffff008038d10:
// 0xfffffff008038d10: sxtw x1, w9
sxtw x1, w9
.globl _n51_wifi_core_code_fffffff008038d14
_n51_wifi_core_code_fffffff008038d14:
// 0xfffffff008038d14: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008038d18
_n51_wifi_core_code_fffffff008038d18:
// 0xfffffff008038d18: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff008038d1c
_n51_wifi_core_code_fffffff008038d1c:
// 0xfffffff008038d1c: b #0xfffffff008038d38
b _n51_wifi_core_code_fffffff008038d38
.globl _n51_wifi_core_code_fffffff008038d20
_n51_wifi_core_code_fffffff008038d20:
// 0xfffffff008038d20: tbnz w9, #0, #0xfffffff008038d44
tbnz w9, #0, _n51_wifi_core_code_fffffff008038d44
.globl _n51_wifi_core_code_fffffff008038d24
_n51_wifi_core_code_fffffff008038d24:
// 0xfffffff008038d24: add x0, x19, w20, sxtw
add x0, x19, w20, sxtw
.globl _n51_wifi_core_code_fffffff008038d28
_n51_wifi_core_code_fffffff008038d28:
// 0xfffffff008038d28: sub w9, w28, w20
sub w9, w28, w20
.globl _n51_wifi_core_code_fffffff008038d2c
_n51_wifi_core_code_fffffff008038d2c:
// 0xfffffff008038d2c: sxtw x1, w9
sxtw x1, w9
.globl _n51_wifi_core_code_fffffff008038d30
_n51_wifi_core_code_fffffff008038d30:
// 0xfffffff008038d30: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008038d34
_n51_wifi_core_code_fffffff008038d34:
// 0xfffffff008038d34: mov x2, x26
mov x2, x26
.globl _n51_wifi_core_code_fffffff008038d38
_n51_wifi_core_code_fffffff008038d38:
// 0xfffffff008038d38: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff008038d3c
_n51_wifi_core_code_fffffff008038d3c:
// 0xfffffff008038d3c: bic w8, w0, w0, asr #31
bic w8, w0, w0, asr #31
.globl _n51_wifi_core_code_fffffff008038d40
_n51_wifi_core_code_fffffff008038d40:
// 0xfffffff008038d40: add w20, w8, w20
add w20, w8, w20
.globl _n51_wifi_core_code_fffffff008038d44
_n51_wifi_core_code_fffffff008038d44:
// 0xfffffff008038d44: add x23, x23, #1
add x23, x23, #1
.globl _n51_wifi_core_code_fffffff008038d48
_n51_wifi_core_code_fffffff008038d48:
// 0xfffffff008038d48: ldrb w8, [x24, #0x2d]
ldrb w8, [x24, #0x2d]
.globl _n51_wifi_core_code_fffffff008038d4c
_n51_wifi_core_code_fffffff008038d4c:
// 0xfffffff008038d4c: cmp x23, x8
cmp x23, x8
.globl _n51_wifi_core_code_fffffff008038d50
_n51_wifi_core_code_fffffff008038d50:
// 0xfffffff008038d50: b.lo #0xfffffff008038ce8
b.lo _n51_wifi_core_code_fffffff008038ce8
.globl _n51_wifi_core_code_fffffff008038d54
_n51_wifi_core_code_fffffff008038d54:
// 0xfffffff008038d54: cmp w20, #0x3ff
cmp w20, #0x3ff
.globl _n51_wifi_core_code_fffffff008038d58
_n51_wifi_core_code_fffffff008038d58:
// 0xfffffff008038d58: cset w8, gt
cset w8, gt
.globl _n51_wifi_core_code_fffffff008038d5c
_n51_wifi_core_code_fffffff008038d5c:
// 0xfffffff008038d5c: orr w8, w8, w22
orr w8, w8, w22
.globl _n51_wifi_core_code_fffffff008038d60
_n51_wifi_core_code_fffffff008038d60:
// 0xfffffff008038d60: tbnz w8, #0, #0xfffffff008038d88
tbnz w8, #0, _n51_wifi_core_code_fffffff008038d88
.globl _n51_wifi_core_code_fffffff008038d64
_n51_wifi_core_code_fffffff008038d64:
// 0xfffffff008038d64: add x0, x19, w20, sxtw
add x0, x19, w20, sxtw
.globl _n51_wifi_core_code_fffffff008038d68
_n51_wifi_core_code_fffffff008038d68:
// 0xfffffff008038d68: mov w8, #0x3ff
mov w8, #0x3ff
.globl _n51_wifi_core_code_fffffff008038d6c
_n51_wifi_core_code_fffffff008038d6c:
// 0xfffffff008038d6c: sub w8, w8, w20
sub w8, w8, w20
.globl _n51_wifi_core_code_fffffff008038d70
_n51_wifi_core_code_fffffff008038d70:
// 0xfffffff008038d70: sxtw x1, w8
sxtw x1, w8
.globl _n51_wifi_core_code_fffffff008038d74
_n51_wifi_core_code_fffffff008038d74:
// 0xfffffff008038d74: adrp x2, #0xfffffff007250000
nop
.globl _n51_wifi_core_code_fffffff008038d78
_n51_wifi_core_code_fffffff008038d78:
// 0xfffffff008038d78: add x2, x2, #0xa8
adrp x2, L_n51_core_helpers_string_fffffff0072500a8@PAGE
add x2, x2, L_n51_core_helpers_string_fffffff0072500a8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038d7c
_n51_wifi_core_code_fffffff008038d7c:
// 0xfffffff008038d7c: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff008038d80
_n51_wifi_core_code_fffffff008038d80:
// 0xfffffff008038d80: bic w8, w0, w0, asr #31
bic w8, w0, w0, asr #31
.globl _n51_wifi_core_code_fffffff008038d84
_n51_wifi_core_code_fffffff008038d84:
// 0xfffffff008038d84: add w20, w8, w20
add w20, w8, w20
.globl _n51_wifi_core_code_fffffff008038d88
_n51_wifi_core_code_fffffff008038d88:
// 0xfffffff008038d88: ldur x10, [x29, #-0x90]
ldur x10, [x29, #-0x90]
.globl _n51_wifi_core_code_fffffff008038d8c
_n51_wifi_core_code_fffffff008038d8c:
// 0xfffffff008038d8c: cbz x10, #0xfffffff008038e0c
cbz x10, _n51_wifi_core_code_fffffff008038e0c
.globl _n51_wifi_core_code_fffffff008038d90
_n51_wifi_core_code_fffffff008038d90:
// 0xfffffff008038d90: cbz w21, #0xfffffff008038e44
cbz w21, _n51_wifi_core_code_fffffff008038e44
.globl _n51_wifi_core_code_fffffff008038d94
_n51_wifi_core_code_fffffff008038d94:
// 0xfffffff008038d94: ldur x11, [x29, #-0xa0]
ldur x11, [x29, #-0xa0]
.globl _n51_wifi_core_code_fffffff008038d98
_n51_wifi_core_code_fffffff008038d98:
// 0xfffffff008038d98: adds x24, x10, w11, sxtw
adds x24, x10, w11, sxtw
.globl _n51_wifi_core_code_fffffff008038d9c
_n51_wifi_core_code_fffffff008038d9c:
// 0xfffffff008038d9c: b.eq #0xfffffff008038e90
b.eq _n51_wifi_core_code_fffffff008038e90
.globl _n51_wifi_core_code_fffffff008038da0
_n51_wifi_core_code_fffffff008038da0:
// 0xfffffff008038da0: ldr w8, [sp, #0xbc]
ldr w8, [sp, #0xbc]
.globl _n51_wifi_core_code_fffffff008038da4
_n51_wifi_core_code_fffffff008038da4:
// 0xfffffff008038da4: cmp w20, w8
cmp w20, w8
.globl _n51_wifi_core_code_fffffff008038da8
_n51_wifi_core_code_fffffff008038da8:
// 0xfffffff008038da8: csel w20, w8, w20, gt
csel w20, w8, w20, gt
.globl _n51_wifi_core_code_fffffff008038dac
_n51_wifi_core_code_fffffff008038dac:
// 0xfffffff008038dac: sxtw x23, w20
sxtw x23, w20
.globl _n51_wifi_core_code_fffffff008038db0
_n51_wifi_core_code_fffffff008038db0:
// 0xfffffff008038db0: mov x8, #-0x2000000001
mov x8, #-0x2000000001
.globl _n51_wifi_core_code_fffffff008038db4
_n51_wifi_core_code_fffffff008038db4:
// 0xfffffff008038db4: cmp x24, x8
cmp x24, x8
.globl _n51_wifi_core_code_fffffff008038db8
_n51_wifi_core_code_fffffff008038db8:
// 0xfffffff008038db8: b.hi #0xfffffff008038e9c
b.hi _n51_wifi_core_code_fffffff008038e9c
.globl _n51_wifi_core_code_fffffff008038dbc
_n51_wifi_core_code_fffffff008038dbc:
// 0xfffffff008038dbc: add x8, x24, w20, sxtw
add x8, x24, w20, sxtw
.globl _n51_wifi_core_code_fffffff008038dc0
_n51_wifi_core_code_fffffff008038dc0:
// 0xfffffff008038dc0: mov x9, #-0x2000000000
mov x9, #-0x2000000000
.globl _n51_wifi_core_code_fffffff008038dc4
_n51_wifi_core_code_fffffff008038dc4:
// 0xfffffff008038dc4: cmp x8, x9
cmp x8, x9
.globl _n51_wifi_core_code_fffffff008038dc8
_n51_wifi_core_code_fffffff008038dc8:
// 0xfffffff008038dc8: b.hs #0xfffffff008038e9c
b.hs _n51_wifi_core_code_fffffff008038e9c
.globl _n51_wifi_core_code_fffffff008038dcc
_n51_wifi_core_code_fffffff008038dcc:
// 0xfffffff008038dcc: cmp w20, #0x401
cmp w20, #0x401
.globl _n51_wifi_core_code_fffffff008038dd0
_n51_wifi_core_code_fffffff008038dd0:
// 0xfffffff008038dd0: b.lo #0xfffffff008038dec
b.lo _n51_wifi_core_code_fffffff008038dec
.globl _n51_wifi_core_code_fffffff008038dd4
_n51_wifi_core_code_fffffff008038dd4:
// 0xfffffff008038dd4: mov w8, #0x400
mov w8, #0x400
.globl _n51_wifi_core_code_fffffff008038dd8
_n51_wifi_core_code_fffffff008038dd8:
// 0xfffffff008038dd8: stp x23, x8, [sp, #0x10]
stp x23, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038ddc
_n51_wifi_core_code_fffffff008038ddc:
// 0xfffffff008038ddc: stp x24, x19, [sp]
stp x24, x19, [sp]
.globl _n51_wifi_core_code_fffffff008038de0
_n51_wifi_core_code_fffffff008038de0:
// 0xfffffff008038de0: adrp x0, #0xfffffff0071ca000
nop
.globl _n51_wifi_core_code_fffffff008038de4
_n51_wifi_core_code_fffffff008038de4:
// 0xfffffff008038de4: add x0, x0, #0xc80
adrp x0, L_n51_core_helpers_string_fffffff0071cac80@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff0071cac80@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038de8
_n51_wifi_core_code_fffffff008038de8:
// 0xfffffff008038de8: bl #0xfffffff0075e30e8
bl _panic
.globl _n51_wifi_core_code_fffffff008038dec
_n51_wifi_core_code_fffffff008038dec:
// 0xfffffff008038dec: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008038df0
_n51_wifi_core_code_fffffff008038df0:
// 0xfffffff008038df0: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff008038df4
_n51_wifi_core_code_fffffff008038df4:
// 0xfffffff008038df4: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff008038df8
_n51_wifi_core_code_fffffff008038df8:
// 0xfffffff008038df8: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff008038dfc
_n51_wifi_core_code_fffffff008038dfc:
// 0xfffffff008038dfc: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff008038e00
_n51_wifi_core_code_fffffff008038e00:
// 0xfffffff008038e00: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff008038e04
_n51_wifi_core_code_fffffff008038e04:
// 0xfffffff008038e04: cbnz w0, #0xfffffff008038e44
cbnz w0, _n51_wifi_core_code_fffffff008038e44
.globl _n51_wifi_core_code_fffffff008038e08
_n51_wifi_core_code_fffffff008038e08:
// 0xfffffff008038e08: b #0xfffffff008038eb4
b _n51_wifi_core_code_fffffff008038eb4
.globl _n51_wifi_core_code_fffffff008038e0c
_n51_wifi_core_code_fffffff008038e0c:
// 0xfffffff008038e0c: cbz w21, #0xfffffff008038e44
cbz w21, _n51_wifi_core_code_fffffff008038e44
.globl _n51_wifi_core_code_fffffff008038e10
_n51_wifi_core_code_fffffff008038e10:
// 0xfffffff008038e10: ldr x0, [x24, #0x5c8]
ldr x0, [x24, #0x5c8]
.globl _n51_wifi_core_code_fffffff008038e14
_n51_wifi_core_code_fffffff008038e14:
// 0xfffffff008038e14: cbz x0, #0xfffffff008038e3c
cbz x0, _n51_wifi_core_code_fffffff008038e3c
.globl _n51_wifi_core_code_fffffff008038e18
_n51_wifi_core_code_fffffff008038e18:
// 0xfffffff008038e18: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008038e1c
_n51_wifi_core_code_fffffff008038e1c:
// 0xfffffff008038e1c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008038e20
_n51_wifi_core_code_fffffff008038e20:
// 0xfffffff008038e20: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff008038e24
_n51_wifi_core_code_fffffff008038e24:
// 0xfffffff008038e24: b.lt #0xfffffff008038e3c
b.lt _n51_wifi_core_code_fffffff008038e3c
.globl _n51_wifi_core_code_fffffff008038e28
_n51_wifi_core_code_fffffff008038e28:
// 0xfffffff008038e28: str x19, [sp]
str x19, [sp]
.globl _n51_wifi_core_code_fffffff008038e2c
_n51_wifi_core_code_fffffff008038e2c:
// 0xfffffff008038e2c: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff008038e30
_n51_wifi_core_code_fffffff008038e30:
// 0xfffffff008038e30: add x2, x2, #0x382
adrp x2, L_n51_core_helpers_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_core_helpers_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff008038e34
_n51_wifi_core_code_fffffff008038e34:
// 0xfffffff008038e34: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008038e38
_n51_wifi_core_code_fffffff008038e38:
// 0xfffffff008038e38: bl #0xfffffff007f69ba0
bl _n51_wifi_log_native_fffffff005f56df8
.globl _n51_wifi_core_code_fffffff008038e3c
_n51_wifi_core_code_fffffff008038e3c:
// 0xfffffff008038e3c: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff008038e40
_n51_wifi_core_code_fffffff008038e40:
// 0xfffffff008038e40: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff008038e44
_n51_wifi_core_code_fffffff008038e44:
// 0xfffffff008038e44: cbz x19, #0xfffffff008038e54
cbz x19, _n51_wifi_core_code_fffffff008038e54
.globl _n51_wifi_core_code_fffffff008038e48
_n51_wifi_core_code_fffffff008038e48:
// 0xfffffff008038e48: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008038e4c
_n51_wifi_core_code_fffffff008038e4c:
// 0xfffffff008038e4c: ldur x1, [x29, #-0x98]
ldur x1, [x29, #-0x98]
.globl _n51_wifi_core_code_fffffff008038e50
_n51_wifi_core_code_fffffff008038e50:
// 0xfffffff008038e50: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff008038e54
_n51_wifi_core_code_fffffff008038e54:
// 0xfffffff008038e54: ldur x8, [x29, #-0x60]
ldur x8, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff008038e58
_n51_wifi_core_code_fffffff008038e58:
// 0xfffffff008038e58: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008038e5c
_n51_wifi_core_code_fffffff008038e5c:
// 0xfffffff008038e5c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008038e60
_n51_wifi_core_code_fffffff008038e60:
// 0xfffffff008038e60: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff008038e64
_n51_wifi_core_code_fffffff008038e64:
// 0xfffffff008038e64: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff008038e68
_n51_wifi_core_code_fffffff008038e68:
// 0xfffffff008038e68: b.ne #0xfffffff008038ec0
b.ne _n51_wifi_core_code_fffffff008038ec0
.globl _n51_wifi_core_code_fffffff008038e6c
_n51_wifi_core_code_fffffff008038e6c:
// 0xfffffff008038e6c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008038e70
_n51_wifi_core_code_fffffff008038e70:
// 0xfffffff008038e70: ldp x29, x30, [sp, #0x1c0]
ldp x29, x30, [sp, #0x1c0]
.globl _n51_wifi_core_code_fffffff008038e74
_n51_wifi_core_code_fffffff008038e74:
// 0xfffffff008038e74: ldp x20, x19, [sp, #0x1b0]
ldp x20, x19, [sp, #0x1b0]
.globl _n51_wifi_core_code_fffffff008038e78
_n51_wifi_core_code_fffffff008038e78:
// 0xfffffff008038e78: ldp x22, x21, [sp, #0x1a0]
ldp x22, x21, [sp, #0x1a0]
.globl _n51_wifi_core_code_fffffff008038e7c
_n51_wifi_core_code_fffffff008038e7c:
// 0xfffffff008038e7c: ldp x24, x23, [sp, #0x190]
ldp x24, x23, [sp, #0x190]
.globl _n51_wifi_core_code_fffffff008038e80
_n51_wifi_core_code_fffffff008038e80:
// 0xfffffff008038e80: ldp x26, x25, [sp, #0x180]
ldp x26, x25, [sp, #0x180]
.globl _n51_wifi_core_code_fffffff008038e84
_n51_wifi_core_code_fffffff008038e84:
// 0xfffffff008038e84: ldp x28, x27, [sp, #0x170]
ldp x28, x27, [sp, #0x170]
.globl _n51_wifi_core_code_fffffff008038e88
_n51_wifi_core_code_fffffff008038e88:
// 0xfffffff008038e88: add sp, sp, #0x1d0
add sp, sp, #0x1d0
.globl _n51_wifi_core_code_fffffff008038e8c
_n51_wifi_core_code_fffffff008038e8c:
// 0xfffffff008038e8c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008038e90
_n51_wifi_core_code_fffffff008038e90:
// 0xfffffff008038e90: mov w21, #0
mov w21, #0
.globl _n51_wifi_core_code_fffffff008038e94
_n51_wifi_core_code_fffffff008038e94:
// 0xfffffff008038e94: cbnz x19, #0xfffffff008038e48
cbnz x19, _n51_wifi_core_code_fffffff008038e48
.globl _n51_wifi_core_code_fffffff008038e98
_n51_wifi_core_code_fffffff008038e98:
// 0xfffffff008038e98: b #0xfffffff008038e54
b _n51_wifi_core_code_fffffff008038e54
.globl _n51_wifi_core_code_fffffff008038e9c
_n51_wifi_core_code_fffffff008038e9c:
// 0xfffffff008038e9c: sxtw x8, w11
sxtw x8, w11
.globl _n51_wifi_core_code_fffffff008038ea0
_n51_wifi_core_code_fffffff008038ea0:
// 0xfffffff008038ea0: add x0, x10, x8
add x0, x10, x8
.globl _n51_wifi_core_code_fffffff008038ea4
_n51_wifi_core_code_fffffff008038ea4:
// 0xfffffff008038ea4: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008038ea8
_n51_wifi_core_code_fffffff008038ea8:
// 0xfffffff008038ea8: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff008038eac
_n51_wifi_core_code_fffffff008038eac:
// 0xfffffff008038eac: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff008038eb0
_n51_wifi_core_code_fffffff008038eb0:
// 0xfffffff008038eb0: strb wzr, [x19]
strb wzr, [x19]
.globl _n51_wifi_core_code_fffffff008038eb4
_n51_wifi_core_code_fffffff008038eb4:
// 0xfffffff008038eb4: mov x21, x20
mov x21, x20
.globl _n51_wifi_core_code_fffffff008038eb8
_n51_wifi_core_code_fffffff008038eb8:
// 0xfffffff008038eb8: cbnz x19, #0xfffffff008038e48
cbnz x19, _n51_wifi_core_code_fffffff008038e48
.globl _n51_wifi_core_code_fffffff008038ebc
_n51_wifi_core_code_fffffff008038ebc:
// 0xfffffff008038ebc: b #0xfffffff008038e54
b _n51_wifi_core_code_fffffff008038e54
.globl _n51_wifi_core_code_fffffff008038ec0
_n51_wifi_core_code_fffffff008038ec0:
// 0xfffffff008038ec0: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff008038ec4
_n51_wifi_core_code_fffffff008038ec4:
// 0xfffffff008038ec4: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008038ec8
_n51_wifi_core_code_fffffff008038ec8:
// 0xfffffff008038ec8: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008038ecc
_n51_wifi_core_code_fffffff008038ecc:
// 0xfffffff008038ecc: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008038ed0
_n51_wifi_core_code_fffffff008038ed0:
// 0xfffffff008038ed0: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008038ed4
_n51_wifi_core_code_fffffff008038ed4:
// 0xfffffff008038ed4: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff008038ed8
_n51_wifi_core_code_fffffff008038ed8:
// 0xfffffff008038ed8: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008038edc
_n51_wifi_core_code_fffffff008038edc:
// 0xfffffff008038edc: mov w2, #0x98
mov w2, #0x98
.globl _n51_wifi_core_code_fffffff008038ee0
_n51_wifi_core_code_fffffff008038ee0:
// 0xfffffff008038ee0: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008038ee4
_n51_wifi_core_code_fffffff008038ee4:
// 0xfffffff008038ee4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008038ee8
_n51_wifi_core_code_fffffff008038ee8:
// 0xfffffff008038ee8: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff008038eec
_n51_wifi_core_code_fffffff008038eec:
// 0xfffffff008038eec: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008038ef0
_n51_wifi_core_code_fffffff008038ef0:
// 0xfffffff008038ef0: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff008038ef4
_n51_wifi_core_code_fffffff008038ef4:
// 0xfffffff008038ef4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008038ef8
_n51_wifi_core_code_fffffff008038ef8:
// 0xfffffff008038ef8: ldr x8, [x8, #0x108]
ldr x8, [x8, #272]
.globl _n51_wifi_core_code_fffffff008038efc
_n51_wifi_core_code_fffffff008038efc:
// 0xfffffff008038efc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008038f00
_n51_wifi_core_code_fffffff008038f00:
// 0xfffffff008038f00: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038f04
_n51_wifi_core_code_fffffff008038f04:
// 0xfffffff008038f04: add x2, x19, #4
add x2, x19, #4
.globl _n51_wifi_core_code_fffffff008038f08
_n51_wifi_core_code_fffffff008038f08:
// 0xfffffff008038f08: bl #0xfffffff007ff5140
bl _n51_wifi_core_code_fffffff007ff5140
.globl _n51_wifi_core_code_fffffff008038f0c
_n51_wifi_core_code_fffffff008038f0c:
// 0xfffffff008038f0c: ldr w8, [x20, #0x74]
ldr w8, [x20, #0x74]
.globl _n51_wifi_core_code_fffffff008038f10
_n51_wifi_core_code_fffffff008038f10:
// 0xfffffff008038f10: strh w8, [x19, #0x16]
strh w8, [x19, #0x16]
.globl _n51_wifi_core_code_fffffff008038f14
_n51_wifi_core_code_fffffff008038f14:
// 0xfffffff008038f14: ldrb w8, [x20, #0x7c]
ldrb w8, [x20, #0x7c]
.globl _n51_wifi_core_code_fffffff008038f18
_n51_wifi_core_code_fffffff008038f18:
// 0xfffffff008038f18: cbz w8, #0xfffffff008038f30
cbz w8, _n51_wifi_core_code_fffffff008038f30
.globl _n51_wifi_core_code_fffffff008038f1c
_n51_wifi_core_code_fffffff008038f1c:
// 0xfffffff008038f1c: ldrh w8, [x20, #0x78]
ldrh w8, [x20, #0x78]
.globl _n51_wifi_core_code_fffffff008038f20
_n51_wifi_core_code_fffffff008038f20:
// 0xfffffff008038f20: strh w8, [x19, #0x12]
strh w8, [x19, #0x12]
.globl _n51_wifi_core_code_fffffff008038f24
_n51_wifi_core_code_fffffff008038f24:
// 0xfffffff008038f24: ldrh w8, [x20, #0x7a]
ldrh w8, [x20, #0x7a]
.globl _n51_wifi_core_code_fffffff008038f28
_n51_wifi_core_code_fffffff008038f28:
// 0xfffffff008038f28: strh w8, [x19, #0x14]
strh w8, [x19, #0x14]
.globl _n51_wifi_core_code_fffffff008038f2c
_n51_wifi_core_code_fffffff008038f2c:
// 0xfffffff008038f2c: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008038f30
_n51_wifi_core_code_fffffff008038f30:
// 0xfffffff008038f30: strh w8, [x19, #0x10]
strh w8, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008038f34
_n51_wifi_core_code_fffffff008038f34:
// 0xfffffff008038f34: ldrb w8, [x20, #0x4cd]
ldrb w8, [x20, #0x4cd]
.globl _n51_wifi_core_code_fffffff008038f38
_n51_wifi_core_code_fffffff008038f38:
// 0xfffffff008038f38: tst w8, #0x30
tst w8, #0x30
.globl _n51_wifi_core_code_fffffff008038f3c
_n51_wifi_core_code_fffffff008038f3c:
// 0xfffffff008038f3c: b.eq #0xfffffff008038f4c
b.eq _n51_wifi_core_code_fffffff008038f4c
.globl _n51_wifi_core_code_fffffff008038f40
_n51_wifi_core_code_fffffff008038f40:
// 0xfffffff008038f40: ldr w8, [x19, #0xc]
ldr w8, [x19, #0xc]
.globl _n51_wifi_core_code_fffffff008038f44
_n51_wifi_core_code_fffffff008038f44:
// 0xfffffff008038f44: orr w8, w8, #0x1000
orr w8, w8, #0x1000
.globl _n51_wifi_core_code_fffffff008038f48
_n51_wifi_core_code_fffffff008038f48:
// 0xfffffff008038f48: str w8, [x19, #0xc]
str w8, [x19, #0xc]
.globl _n51_wifi_core_code_fffffff008038f4c
_n51_wifi_core_code_fffffff008038f4c:
// 0xfffffff008038f4c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008038f50
_n51_wifi_core_code_fffffff008038f50:
// 0xfffffff008038f50: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff008038f54
_n51_wifi_core_code_fffffff008038f54:
// 0xfffffff008038f54: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008038f58
_n51_wifi_core_code_fffffff008038f58:
// 0xfffffff008038f58: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038f5c
_n51_wifi_core_code_fffffff008038f5c:
// 0xfffffff008038f5c: strh w0, [x19, #0x18]
strh w0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008038f60
_n51_wifi_core_code_fffffff008038f60:
// 0xfffffff008038f60: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008038f64
_n51_wifi_core_code_fffffff008038f64:
// 0xfffffff008038f64: ldr x8, [x8, #0x120]
ldr x8, [x8, #296]
.globl _n51_wifi_core_code_fffffff008038f68
_n51_wifi_core_code_fffffff008038f68:
// 0xfffffff008038f68: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008038f6c
_n51_wifi_core_code_fffffff008038f6c:
// 0xfffffff008038f6c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038f70
_n51_wifi_core_code_fffffff008038f70:
// 0xfffffff008038f70: strh w0, [x19, #0x1a]
strh w0, [x19, #0x1a]
.globl _n51_wifi_core_code_fffffff008038f74
_n51_wifi_core_code_fffffff008038f74:
// 0xfffffff008038f74: add x1, x19, #0x1c
add x1, x19, #0x1c
.globl _n51_wifi_core_code_fffffff008038f78
_n51_wifi_core_code_fffffff008038f78:
// 0xfffffff008038f78: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008038f7c
_n51_wifi_core_code_fffffff008038f7c:
// 0xfffffff008038f7c: ldr x8, [x8, #0xb8]
ldr x8, [x8, #192]
.globl _n51_wifi_core_code_fffffff008038f80
_n51_wifi_core_code_fffffff008038f80:
// 0xfffffff008038f80: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008038f84
_n51_wifi_core_code_fffffff008038f84:
// 0xfffffff008038f84: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038f88
_n51_wifi_core_code_fffffff008038f88:
// 0xfffffff008038f88: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008038f8c
_n51_wifi_core_code_fffffff008038f8c:
// 0xfffffff008038f8c: ldr x8, [x8, #0x1d8]
ldr x8, [x8, #480]
.globl _n51_wifi_core_code_fffffff008038f90
_n51_wifi_core_code_fffffff008038f90:
// 0xfffffff008038f90: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008038f94
_n51_wifi_core_code_fffffff008038f94:
// 0xfffffff008038f94: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008038f98
_n51_wifi_core_code_fffffff008038f98:
// 0xfffffff008038f98: cbz w0, #0xfffffff008038fa8
cbz w0, _n51_wifi_core_code_fffffff008038fa8
.globl _n51_wifi_core_code_fffffff008038f9c
_n51_wifi_core_code_fffffff008038f9c:
// 0xfffffff008038f9c: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008038fa0
_n51_wifi_core_code_fffffff008038fa0:
// 0xfffffff008038fa0: orr w8, w8, #2
orr w8, w8, #2
.globl _n51_wifi_core_code_fffffff008038fa4
_n51_wifi_core_code_fffffff008038fa4:
// 0xfffffff008038fa4: strb w8, [x19, #0x88]
strb w8, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008038fa8
_n51_wifi_core_code_fffffff008038fa8:
// 0xfffffff008038fa8: ldrb w8, [x20, #0x4cd]
ldrb w8, [x20, #0x4cd]
.globl _n51_wifi_core_code_fffffff008038fac
_n51_wifi_core_code_fffffff008038fac:
// 0xfffffff008038fac: tbz w8, #0, #0xfffffff008038fbc
tbz w8, #0, _n51_wifi_core_code_fffffff008038fbc
.globl _n51_wifi_core_code_fffffff008038fb0
_n51_wifi_core_code_fffffff008038fb0:
// 0xfffffff008038fb0: ldrb w8, [x19, #0x88]
ldrb w8, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008038fb4
_n51_wifi_core_code_fffffff008038fb4:
// 0xfffffff008038fb4: orr w8, w8, #1
orr w8, w8, #1
.globl _n51_wifi_core_code_fffffff008038fb8
_n51_wifi_core_code_fffffff008038fb8:
// 0xfffffff008038fb8: strb w8, [x19, #0x88]
strb w8, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008038fbc
_n51_wifi_core_code_fffffff008038fbc:
// 0xfffffff008038fbc: ldrb w9, [x20, #0x61]
ldrb w9, [x20, #0x61]
.globl _n51_wifi_core_code_fffffff008038fc0
_n51_wifi_core_code_fffffff008038fc0:
// 0xfffffff008038fc0: cbz x9, #0xfffffff008039004
cbz x9, _n51_wifi_core_code_fffffff008039004
.globl _n51_wifi_core_code_fffffff008038fc4
_n51_wifi_core_code_fffffff008038fc4:
// 0xfffffff008038fc4: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff008038fc8
_n51_wifi_core_code_fffffff008038fc8:
// 0xfffffff008038fc8: mov w10, #0x55
mov w10, #0x55
.globl _n51_wifi_core_code_fffffff008038fcc
_n51_wifi_core_code_fffffff008038fcc:
// 0xfffffff008038fcc: ldrb w11, [x20, x10]
ldrb w11, [x20, x10]
.globl _n51_wifi_core_code_fffffff008038fd0
_n51_wifi_core_code_fffffff008038fd0:
// 0xfffffff008038fd0: tst w11, #0x7f
tst w11, #0x7f
.globl _n51_wifi_core_code_fffffff008038fd4
_n51_wifi_core_code_fffffff008038fd4:
// 0xfffffff008038fd4: b.eq #0xfffffff008038fe8
b.eq _n51_wifi_core_code_fffffff008038fe8
.globl _n51_wifi_core_code_fffffff008038fd8
_n51_wifi_core_code_fffffff008038fd8:
// 0xfffffff008038fd8: ubfx w11, w11, #1, #6
ubfx w11, w11, #1, #6
.globl _n51_wifi_core_code_fffffff008038fdc
_n51_wifi_core_code_fffffff008038fdc:
// 0xfffffff008038fdc: add x12, x19, x8, lsl #2
add x12, x19, x8, lsl #2
.globl _n51_wifi_core_code_fffffff008038fe0
_n51_wifi_core_code_fffffff008038fe0:
// 0xfffffff008038fe0: str w11, [x12, #0x24]
str w11, [x12, #0x24]
.globl _n51_wifi_core_code_fffffff008038fe4
_n51_wifi_core_code_fffffff008038fe4:
// 0xfffffff008038fe4: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff008038fe8
_n51_wifi_core_code_fffffff008038fe8:
// 0xfffffff008038fe8: cmp x8, #0xe
cmp x8, #0xe
.globl _n51_wifi_core_code_fffffff008038fec
_n51_wifi_core_code_fffffff008038fec:
// 0xfffffff008038fec: b.hi #0xfffffff008039008
b.hi _n51_wifi_core_code_fffffff008039008
.globl _n51_wifi_core_code_fffffff008038ff0
_n51_wifi_core_code_fffffff008038ff0:
// 0xfffffff008038ff0: sub x11, x10, #0x54
sub x11, x10, #0x54
.globl _n51_wifi_core_code_fffffff008038ff4
_n51_wifi_core_code_fffffff008038ff4:
// 0xfffffff008038ff4: add x10, x10, #1
add x10, x10, #1
.globl _n51_wifi_core_code_fffffff008038ff8
_n51_wifi_core_code_fffffff008038ff8:
// 0xfffffff008038ff8: cmp x11, x9
cmp x11, x9
.globl _n51_wifi_core_code_fffffff008038ffc
_n51_wifi_core_code_fffffff008038ffc:
// 0xfffffff008038ffc: b.lo #0xfffffff008038fcc
b.lo _n51_wifi_core_code_fffffff008038fcc
.globl _n51_wifi_core_code_fffffff008039000
_n51_wifi_core_code_fffffff008039000:
// 0xfffffff008039000: b #0xfffffff008039008
b _n51_wifi_core_code_fffffff008039008
.globl _n51_wifi_core_code_fffffff008039004
_n51_wifi_core_code_fffffff008039004:
// 0xfffffff008039004: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff008039008
_n51_wifi_core_code_fffffff008039008:
// 0xfffffff008039008: cmp x8, #0xe
cmp x8, #0xe
.globl _n51_wifi_core_code_fffffff00803900c
_n51_wifi_core_code_fffffff00803900c:
// 0xfffffff00803900c: b.hi #0xfffffff008039050
b.hi _n51_wifi_core_code_fffffff008039050
.globl _n51_wifi_core_code_fffffff008039010
_n51_wifi_core_code_fffffff008039010:
// 0xfffffff008039010: ldrb w9, [x20, #0x71]
ldrb w9, [x20, #0x71]
.globl _n51_wifi_core_code_fffffff008039014
_n51_wifi_core_code_fffffff008039014:
// 0xfffffff008039014: cbz w9, #0xfffffff008039050
cbz w9, _n51_wifi_core_code_fffffff008039050
.globl _n51_wifi_core_code_fffffff008039018
_n51_wifi_core_code_fffffff008039018:
// 0xfffffff008039018: mov w10, #0x62
mov w10, #0x62
.globl _n51_wifi_core_code_fffffff00803901c
_n51_wifi_core_code_fffffff00803901c:
// 0xfffffff00803901c: ldrb w11, [x20, x10]
ldrb w11, [x20, x10]
.globl _n51_wifi_core_code_fffffff008039020
_n51_wifi_core_code_fffffff008039020:
// 0xfffffff008039020: tst w11, #0x7f
tst w11, #0x7f
.globl _n51_wifi_core_code_fffffff008039024
_n51_wifi_core_code_fffffff008039024:
// 0xfffffff008039024: b.eq #0xfffffff008039038
b.eq _n51_wifi_core_code_fffffff008039038
.globl _n51_wifi_core_code_fffffff008039028
_n51_wifi_core_code_fffffff008039028:
// 0xfffffff008039028: ubfx w11, w11, #1, #6
ubfx w11, w11, #1, #6
.globl _n51_wifi_core_code_fffffff00803902c
_n51_wifi_core_code_fffffff00803902c:
// 0xfffffff00803902c: add x12, x19, x8, lsl #2
add x12, x19, x8, lsl #2
.globl _n51_wifi_core_code_fffffff008039030
_n51_wifi_core_code_fffffff008039030:
// 0xfffffff008039030: str w11, [x12, #0x24]
str w11, [x12, #0x24]
.globl _n51_wifi_core_code_fffffff008039034
_n51_wifi_core_code_fffffff008039034:
// 0xfffffff008039034: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff008039038
_n51_wifi_core_code_fffffff008039038:
// 0xfffffff008039038: cmp x8, #0xe
cmp x8, #0xe
.globl _n51_wifi_core_code_fffffff00803903c
_n51_wifi_core_code_fffffff00803903c:
// 0xfffffff00803903c: b.hi #0xfffffff008039050
b.hi _n51_wifi_core_code_fffffff008039050
.globl _n51_wifi_core_code_fffffff008039040
_n51_wifi_core_code_fffffff008039040:
// 0xfffffff008039040: sub x11, x10, #0x61
sub x11, x10, #0x61
.globl _n51_wifi_core_code_fffffff008039044
_n51_wifi_core_code_fffffff008039044:
// 0xfffffff008039044: add x10, x10, #1
add x10, x10, #1
.globl _n51_wifi_core_code_fffffff008039048
_n51_wifi_core_code_fffffff008039048:
// 0xfffffff008039048: cmp x11, x9
cmp x11, x9
.globl _n51_wifi_core_code_fffffff00803904c
_n51_wifi_core_code_fffffff00803904c:
// 0xfffffff00803904c: b.lo #0xfffffff00803901c
b.lo _n51_wifi_core_code_fffffff00803901c
.globl _n51_wifi_core_code_fffffff008039050
_n51_wifi_core_code_fffffff008039050:
// 0xfffffff008039050: strb w8, [x19, #0x22]
strb w8, [x19, #0x22]
.globl _n51_wifi_core_code_fffffff008039054
_n51_wifi_core_code_fffffff008039054:
// 0xfffffff008039054: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008039058
_n51_wifi_core_code_fffffff008039058:
// 0xfffffff008039058: ldr x8, [x8, #0xa8]
ldr x8, [x8, #176]
.globl _n51_wifi_core_code_fffffff00803905c
_n51_wifi_core_code_fffffff00803905c:
// 0xfffffff00803905c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008039060
_n51_wifi_core_code_fffffff008039060:
// 0xfffffff008039060: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008039064
_n51_wifi_core_code_fffffff008039064:
// 0xfffffff008039064: strb w0, [x19, #0x60]
strb w0, [x19, #0x60]
.globl _n51_wifi_core_code_fffffff008039068
_n51_wifi_core_code_fffffff008039068:
// 0xfffffff008039068: add x21, x19, #0x61
add x21, x19, #0x61
.globl _n51_wifi_core_code_fffffff00803906c
_n51_wifi_core_code_fffffff00803906c:
// 0xfffffff00803906c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008039070
_n51_wifi_core_code_fffffff008039070:
// 0xfffffff008039070: ldr x8, [x8, #0x90]
ldr x8, [x8, #152]
.globl _n51_wifi_core_code_fffffff008039074
_n51_wifi_core_code_fffffff008039074:
// 0xfffffff008039074: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008039078
_n51_wifi_core_code_fffffff008039078:
// 0xfffffff008039078: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803907c
_n51_wifi_core_code_fffffff00803907c:
// 0xfffffff00803907c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008039080
_n51_wifi_core_code_fffffff008039080:
// 0xfffffff008039080: ldrb w2, [x19, #0x60]
ldrb w2, [x19, #0x60]
.globl _n51_wifi_core_code_fffffff008039084
_n51_wifi_core_code_fffffff008039084:
// 0xfffffff008039084: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008039088
_n51_wifi_core_code_fffffff008039088:
// 0xfffffff008039088: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff00803908c
_n51_wifi_core_code_fffffff00803908c:
// 0xfffffff00803908c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008039090
_n51_wifi_core_code_fffffff008039090:
// 0xfffffff008039090: ldr x8, [x8, #0x160]
ldr x8, [x8, #360]
.globl _n51_wifi_core_code_fffffff008039094
_n51_wifi_core_code_fffffff008039094:
// 0xfffffff008039094: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008039098
_n51_wifi_core_code_fffffff008039098:
// 0xfffffff008039098: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803909c
_n51_wifi_core_code_fffffff00803909c:
// 0xfffffff00803909c: str w0, [x19, #0x84]
str w0, [x19, #0x84]
.globl _n51_wifi_core_code_fffffff0080390a0
_n51_wifi_core_code_fffffff0080390a0:
// 0xfffffff0080390a0: ldr x8, [x20, #0x4b0]
ldr x8, [x20, #0x4b0]
.globl _n51_wifi_core_code_fffffff0080390a4
_n51_wifi_core_code_fffffff0080390a4:
// 0xfffffff0080390a4: strh w8, [x19, #0x8a]
strh w8, [x19, #0x8a]
.globl _n51_wifi_core_code_fffffff0080390a8
_n51_wifi_core_code_fffffff0080390a8:
// 0xfffffff0080390a8: add x9, x20, #0xa9
add x9, x20, #0xa9
.globl _n51_wifi_core_code_fffffff0080390ac
_n51_wifi_core_code_fffffff0080390ac:
// 0xfffffff0080390ac: cmp x8, #0
cmp x8, #0
.globl _n51_wifi_core_code_fffffff0080390b0
_n51_wifi_core_code_fffffff0080390b0:
// 0xfffffff0080390b0: csel x8, xzr, x9, eq
csel x8, xzr, x9, eq
.globl _n51_wifi_core_code_fffffff0080390b4
_n51_wifi_core_code_fffffff0080390b4:
// 0xfffffff0080390b4: str x8, [x19, #0x90]
str x8, [x19, #0x90]
.globl _n51_wifi_core_code_fffffff0080390b8
_n51_wifi_core_code_fffffff0080390b8:
// 0xfffffff0080390b8: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080390bc
_n51_wifi_core_code_fffffff0080390bc:
// 0xfffffff0080390bc: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080390c0
_n51_wifi_core_code_fffffff0080390c0:
// 0xfffffff0080390c0: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff0080390c4
_n51_wifi_core_code_fffffff0080390c4:
// 0xfffffff0080390c4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080390c8
_n51_wifi_core_code_fffffff0080390c8:
// 0xfffffff0080390c8: ldrh w0, [x0, #0x4d2]
ldrh w0, [x0, #0x4d2]
.globl _n51_wifi_core_code_fffffff0080390cc
_n51_wifi_core_code_fffffff0080390cc:
// 0xfffffff0080390cc: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080390d0
_n51_wifi_core_code_fffffff0080390d0:
// 0xfffffff0080390d0: ldrh w0, [x0, #0x4d0]
ldrh w0, [x0, #0x4d0]
.globl _n51_wifi_core_code_fffffff0080390d4
_n51_wifi_core_code_fffffff0080390d4:
// 0xfffffff0080390d4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080390d8
_n51_wifi_core_code_fffffff0080390d8:
// 0xfffffff0080390d8: str w1, [x0, #0x4d4]
str w1, [x0, #0x4d4]
.globl _n51_wifi_core_code_fffffff0080390dc
_n51_wifi_core_code_fffffff0080390dc:
// 0xfffffff0080390dc: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080390e0
_n51_wifi_core_code_fffffff0080390e0:
// 0xfffffff0080390e0: ldr w0, [x0, #0x4d4]
ldr w0, [x0, #0x4d4]
.globl _n51_wifi_core_code_fffffff0080390e4
_n51_wifi_core_code_fffffff0080390e4:
// 0xfffffff0080390e4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080390e8
_n51_wifi_core_code_fffffff0080390e8:
// 0xfffffff0080390e8: ldrb w0, [x0, #0x4de]
ldrb w0, [x0, #0x4de]
.globl _n51_wifi_core_code_fffffff0080390ec
_n51_wifi_core_code_fffffff0080390ec:
// 0xfffffff0080390ec: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080390f0
_n51_wifi_core_code_fffffff0080390f0:
// 0xfffffff0080390f0: ldrb w0, [x0, #0x4df]
ldrb w0, [x0, #0x4df]
.globl _n51_wifi_core_code_fffffff0080390f4
_n51_wifi_core_code_fffffff0080390f4:
// 0xfffffff0080390f4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080390f8
_n51_wifi_core_code_fffffff0080390f8:
// 0xfffffff0080390f8: ldrb w0, [x0, #0x4e0]
ldrb w0, [x0, #0x4e0]
.globl _n51_wifi_core_code_fffffff0080390fc
_n51_wifi_core_code_fffffff0080390fc:
// 0xfffffff0080390fc: ret 
ret 
.globl _n51_wifi_core_code_fffffff008039100
_n51_wifi_core_code_fffffff008039100:
// 0xfffffff008039100: ldrb w8, [x0, #0x4e1]
ldrb w8, [x0, #0x4e1]
.globl _n51_wifi_core_code_fffffff008039104
_n51_wifi_core_code_fffffff008039104:
// 0xfffffff008039104: cbz w8, #0xfffffff008039118
cbz w8, _n51_wifi_core_code_fffffff008039118
.globl _n51_wifi_core_code_fffffff008039108
_n51_wifi_core_code_fffffff008039108:
// 0xfffffff008039108: ldrsh w8, [x0, #0x4dc]
ldrsh w8, [x0, #0x4dc]
.globl _n51_wifi_core_code_fffffff00803910c
_n51_wifi_core_code_fffffff00803910c:
// 0xfffffff00803910c: cmn w8, #1
cmn w8, #1
.globl _n51_wifi_core_code_fffffff008039110
_n51_wifi_core_code_fffffff008039110:
// 0xfffffff008039110: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff008039114
_n51_wifi_core_code_fffffff008039114:
// 0xfffffff008039114: ret 
ret 
.globl _n51_wifi_core_code_fffffff008039118
_n51_wifi_core_code_fffffff008039118:
// 0xfffffff008039118: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00803911c
_n51_wifi_core_code_fffffff00803911c:
// 0xfffffff00803911c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008039120
_n51_wifi_core_code_fffffff008039120:
// 0xfffffff008039120: ldrb w0, [x0, #0x4e1]
ldrb w0, [x0, #0x4e1]
.globl _n51_wifi_core_code_fffffff008039124
_n51_wifi_core_code_fffffff008039124:
// 0xfffffff008039124: ret 
ret 
.globl _n51_wifi_core_code_fffffff008039128
_n51_wifi_core_code_fffffff008039128:
// 0xfffffff008039128: ldrb w0, [x0, #0x5c4]
ldrb w0, [x0, #0x5c4]
.globl _n51_wifi_core_code_fffffff00803912c
_n51_wifi_core_code_fffffff00803912c:
// 0xfffffff00803912c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008039130
_n51_wifi_core_code_fffffff008039130:
// 0xfffffff008039130: ldrb w0, [x0, #0x5c5]
ldrb w0, [x0, #0x5c5]
.globl _n51_wifi_core_code_fffffff008039134
_n51_wifi_core_code_fffffff008039134:
// 0xfffffff008039134: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803a8a0
_n51_wifi_core_code_fffffff00803a8a0:
// 0xfffffff00803a8a0: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00803a8a4
_n51_wifi_core_code_fffffff00803a8a4:
// 0xfffffff00803a8a4: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803a8a8
_n51_wifi_core_code_fffffff00803a8a8:
// 0xfffffff00803a8a8: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00803a8ac
_n51_wifi_core_code_fffffff00803a8ac:
// 0xfffffff00803a8ac: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00803a8b0
_n51_wifi_core_code_fffffff00803a8b0:
// 0xfffffff00803a8b0: bl #0xfffffff00803ab10
bl _n51_wifi_core_code_fffffff00803ab10
.globl _n51_wifi_core_code_fffffff00803a8b4
_n51_wifi_core_code_fffffff00803a8b4:
// 0xfffffff00803a8b4: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00803a8b8
_n51_wifi_core_code_fffffff00803a8b8:
// 0xfffffff00803a8b8: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803a8bc
_n51_wifi_core_code_fffffff00803a8bc:
// 0xfffffff00803a8bc: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803a8c0
_n51_wifi_core_code_fffffff00803a8c0:
// 0xfffffff00803a8c0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803a8c4
_n51_wifi_core_code_fffffff00803a8c4:
// 0xfffffff00803a8c4: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803a8c8
_n51_wifi_core_code_fffffff00803a8c8:
// 0xfffffff00803a8c8: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00803a8cc
_n51_wifi_core_code_fffffff00803a8cc:
// 0xfffffff00803a8cc: br x1
br x1
.globl _n51_wifi_core_code_fffffff00803a8d0
_n51_wifi_core_code_fffffff00803a8d0:
// 0xfffffff00803a8d0: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00803a8d4
_n51_wifi_core_code_fffffff00803a8d4:
// 0xfffffff00803a8d4: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803a8d8
_n51_wifi_core_code_fffffff00803a8d8:
// 0xfffffff00803a8d8: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00803a8dc
_n51_wifi_core_code_fffffff00803a8dc:
// 0xfffffff00803a8dc: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00803a8e0
_n51_wifi_core_code_fffffff00803a8e0:
// 0xfffffff00803a8e0: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff00803a8e4
_n51_wifi_core_code_fffffff00803a8e4:
// 0xfffffff00803a8e4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00803a8e8
_n51_wifi_core_code_fffffff00803a8e8:
// 0xfffffff00803a8e8: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00803a8ec
_n51_wifi_core_code_fffffff00803a8ec:
// 0xfffffff00803a8ec: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803a8f0
_n51_wifi_core_code_fffffff00803a8f0:
// 0xfffffff00803a8f0: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803a8f4
_n51_wifi_core_code_fffffff00803a8f4:
// 0xfffffff00803a8f4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803a8f8
_n51_wifi_core_code_fffffff00803a8f8:
// 0xfffffff00803a8f8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00803a8fc
_n51_wifi_core_code_fffffff00803a8fc:
// 0xfffffff00803a8fc: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00803a900
_n51_wifi_core_code_fffffff00803a900:
// 0xfffffff00803a900: cbz x20, #0xfffffff00803aae0
cbz x20, _n51_wifi_core_code_fffffff00803aae0
.globl _n51_wifi_core_code_fffffff00803a904
_n51_wifi_core_code_fffffff00803a904:
// 0xfffffff00803a904: cbz w8, #0xfffffff00803aae0
cbz w8, _n51_wifi_core_code_fffffff00803aae0
.globl _n51_wifi_core_code_fffffff00803a908
_n51_wifi_core_code_fffffff00803a908:
// 0xfffffff00803a908: str x20, [x19, #0x10]
str x20, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00803a90c
_n51_wifi_core_code_fffffff00803a90c:
// 0xfffffff00803a90c: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff00803a910
_n51_wifi_core_code_fffffff00803a910:
// 0xfffffff00803a910: str x0, [x19, #0x30]
str x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00803a914
_n51_wifi_core_code_fffffff00803a914:
// 0xfffffff00803a914: cbz x0, #0xfffffff00803aa00
cbz x0, _n51_wifi_core_code_fffffff00803aa00
.globl _n51_wifi_core_code_fffffff00803a918
_n51_wifi_core_code_fffffff00803a918:
// 0xfffffff00803a918: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803a91c
_n51_wifi_core_code_fffffff00803a91c:
// 0xfffffff00803a91c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803a920
_n51_wifi_core_code_fffffff00803a920:
// 0xfffffff00803a920: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803a924
_n51_wifi_core_code_fffffff00803a924:
// 0xfffffff00803a924: ldr x0, [x20, #0xa28]
ldr x0, [x20, #2632]
.globl _n51_wifi_core_code_fffffff00803a928
_n51_wifi_core_code_fffffff00803a928:
// 0xfffffff00803a928: str x0, [x19, #0x18]
str x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00803a92c
_n51_wifi_core_code_fffffff00803a92c:
// 0xfffffff00803a92c: cbz x0, #0xfffffff00803aa30
cbz x0, _n51_wifi_core_code_fffffff00803aa30
.globl _n51_wifi_core_code_fffffff00803a930
_n51_wifi_core_code_fffffff00803a930:
// 0xfffffff00803a930: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803a934
_n51_wifi_core_code_fffffff00803a934:
// 0xfffffff00803a934: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803a938
_n51_wifi_core_code_fffffff00803a938:
// 0xfffffff00803a938: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803a93c
_n51_wifi_core_code_fffffff00803a93c:
// 0xfffffff00803a93c: ldr x0, [x20, #0xa40]
ldr x0, [x20, #2656]
.globl _n51_wifi_core_code_fffffff00803a940
_n51_wifi_core_code_fffffff00803a940:
// 0xfffffff00803a940: str x0, [x19, #0x20]
str x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00803a944
_n51_wifi_core_code_fffffff00803a944:
// 0xfffffff00803a944: cbz x0, #0xfffffff00803aa60
cbz x0, _n51_wifi_core_code_fffffff00803aa60
.globl _n51_wifi_core_code_fffffff00803a948
_n51_wifi_core_code_fffffff00803a948:
// 0xfffffff00803a948: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803a94c
_n51_wifi_core_code_fffffff00803a94c:
// 0xfffffff00803a94c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803a950
_n51_wifi_core_code_fffffff00803a950:
// 0xfffffff00803a950: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803a954
_n51_wifi_core_code_fffffff00803a954:
// 0xfffffff00803a954: ldr x0, [x20, #0xa98]
ldr x0, [x20, #2744]
.globl _n51_wifi_core_code_fffffff00803a958
_n51_wifi_core_code_fffffff00803a958:
// 0xfffffff00803a958: str x0, [x19, #0x28]
str x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff00803a95c
_n51_wifi_core_code_fffffff00803a95c:
// 0xfffffff00803a95c: cbz x0, #0xfffffff00803aa90
cbz x0, _n51_wifi_core_code_fffffff00803aa90
.globl _n51_wifi_core_code_fffffff00803a960
_n51_wifi_core_code_fffffff00803a960:
// 0xfffffff00803a960: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803a964
_n51_wifi_core_code_fffffff00803a964:
// 0xfffffff00803a964: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803a968
_n51_wifi_core_code_fffffff00803a968:
// 0xfffffff00803a968: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803a96c
_n51_wifi_core_code_fffffff00803a96c:
// 0xfffffff00803a96c: adr x1, #0xfffffff00803abbc
adrp x1, _n51_wifi_core_code_fffffff00803abbc@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00803abbc@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803a970
_n51_wifi_core_code_fffffff00803a970:
// 0xfffffff00803a970: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803a974
_n51_wifi_core_code_fffffff00803a974:
// 0xfffffff00803a974: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803a978
_n51_wifi_core_code_fffffff00803a978:
// 0xfffffff00803a978: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00803a97c
_n51_wifi_core_code_fffffff00803a97c:
// 0xfffffff00803a97c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00803a980
_n51_wifi_core_code_fffffff00803a980:
// 0xfffffff00803a980: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff00803a984
_n51_wifi_core_code_fffffff00803a984:
// 0xfffffff00803a984: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803a988
_n51_wifi_core_code_fffffff00803a988:
// 0xfffffff00803a988: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff00803a98c
_n51_wifi_core_code_fffffff00803a98c:
// 0xfffffff00803a98c: str x0, [x19, #0x38]
str x0, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff00803a990
_n51_wifi_core_code_fffffff00803a990:
// 0xfffffff00803a990: cbz x0, #0xfffffff00803aac0
cbz x0, _n51_wifi_core_code_fffffff00803aac0
.globl _n51_wifi_core_code_fffffff00803a994
_n51_wifi_core_code_fffffff00803a994:
// 0xfffffff00803a994: adrp x8, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff00803a998
_n51_wifi_core_code_fffffff00803a998:
// 0xfffffff00803a998: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803a99c
_n51_wifi_core_code_fffffff00803a99c:
// 0xfffffff00803a99c: ldr x1, [x8, #0x190]
adrp x8, _gIOServicePlane@GOTPAGE
ldr x8, [x8, _gIOServicePlane@GOTPAGEOFF]
ldr x1, [x8]
.globl _n51_wifi_core_code_fffffff00803a9a0
_n51_wifi_core_code_fffffff00803a9a0:
// 0xfffffff00803a9a0: adrp x2, #0xfffffff007250000
nop
.globl _n51_wifi_core_code_fffffff00803a9a4
_n51_wifi_core_code_fffffff00803a9a4:
// 0xfffffff00803a9a4: add x2, x2, #0x59c
adrp x2, L_n51_core_helpers_string_fffffff00725059c@PAGE
add x2, x2, L_n51_core_helpers_string_fffffff00725059c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803a9a8
_n51_wifi_core_code_fffffff00803a9a8:
// 0xfffffff00803a9a8: mov w3, #0x2328
mov w3, #0x2328
.globl _n51_wifi_core_code_fffffff00803a9ac
_n51_wifi_core_code_fffffff00803a9ac:
// 0xfffffff00803a9ac: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00803a9b0
_n51_wifi_core_code_fffffff00803a9b0:
// 0xfffffff00803a9b0: bl #0xfffffff00804e5c8
bl _n51_wifi_core_code_fffffff00804e5c8
.globl _n51_wifi_core_code_fffffff00803a9b4
_n51_wifi_core_code_fffffff00803a9b4:
// 0xfffffff00803a9b4: str w0, [x19, #0x48]
str w0, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff00803a9b8
_n51_wifi_core_code_fffffff00803a9b8:
// 0xfffffff00803a9b8: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00803a9bc
_n51_wifi_core_code_fffffff00803a9bc:
// 0xfffffff00803a9bc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803a9c0
_n51_wifi_core_code_fffffff00803a9c0:
// 0xfffffff00803a9c0: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00803a9c4
_n51_wifi_core_code_fffffff00803a9c4:
// 0xfffffff00803a9c4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803a9c8
_n51_wifi_core_code_fffffff00803a9c8:
// 0xfffffff00803a9c8: ldr x1, [x19, #0x38]
ldr x1, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff00803a9cc
_n51_wifi_core_code_fffffff00803a9cc:
// 0xfffffff00803a9cc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803a9d0
_n51_wifi_core_code_fffffff00803a9d0:
// 0xfffffff00803a9d0: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00803a9d4
_n51_wifi_core_code_fffffff00803a9d4:
// 0xfffffff00803a9d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803a9d8
_n51_wifi_core_code_fffffff00803a9d8:
// 0xfffffff00803a9d8: mov w8, #-0x10000
mov w8, #-0x10000
.globl _n51_wifi_core_code_fffffff00803a9dc
_n51_wifi_core_code_fffffff00803a9dc:
// 0xfffffff00803a9dc: str w8, [x19, #0x1bc]
str w8, [x19, #0x1bc]
.globl _n51_wifi_core_code_fffffff00803a9e0
_n51_wifi_core_code_fffffff00803a9e0:
// 0xfffffff00803a9e0: stp xzr, xzr, [x19, #0x50]
stp xzr, xzr, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff00803a9e4
_n51_wifi_core_code_fffffff00803a9e4:
// 0xfffffff00803a9e4: str xzr, [x19, #0x190]
str xzr, [x19, #0x190]
.globl _n51_wifi_core_code_fffffff00803a9e8
_n51_wifi_core_code_fffffff00803a9e8:
// 0xfffffff00803a9e8: add x0, x19, #0x170
add x0, x19, #0x170
.globl _n51_wifi_core_code_fffffff00803a9ec
_n51_wifi_core_code_fffffff00803a9ec:
// 0xfffffff00803a9ec: mov w2, #0x20
mov w2, #0x20
.globl _n51_wifi_core_code_fffffff00803a9f0
_n51_wifi_core_code_fffffff00803a9f0:
// 0xfffffff00803a9f0: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00803a9f4
_n51_wifi_core_code_fffffff00803a9f4:
// 0xfffffff00803a9f4: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff00803a9f8
_n51_wifi_core_code_fffffff00803a9f8:
// 0xfffffff00803a9f8: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00803a9fc
_n51_wifi_core_code_fffffff00803a9fc:
// 0xfffffff00803a9fc: b #0xfffffff00803aae0
b _n51_wifi_core_code_fffffff00803aae0
.globl _n51_wifi_core_code_fffffff00803aa00
_n51_wifi_core_code_fffffff00803aa00:
// 0xfffffff00803aa00: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00803aa04
_n51_wifi_core_code_fffffff00803aa04:
// 0xfffffff00803aa04: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff00803aa08
_n51_wifi_core_code_fffffff00803aa08:
// 0xfffffff00803aa08: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803aa0c
_n51_wifi_core_code_fffffff00803aa0c:
// 0xfffffff00803aa0c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803aa10
_n51_wifi_core_code_fffffff00803aa10:
// 0xfffffff00803aa10: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff00803aa14
_n51_wifi_core_code_fffffff00803aa14:
// 0xfffffff00803aa14: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803aa18
_n51_wifi_core_code_fffffff00803aa18:
// 0xfffffff00803aa18: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803aa1c
_n51_wifi_core_code_fffffff00803aa1c:
// 0xfffffff00803aa1c: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803aa20
_n51_wifi_core_code_fffffff00803aa20:
// 0xfffffff00803aa20: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00803aa24
_n51_wifi_core_code_fffffff00803aa24:
// 0xfffffff00803aa24: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803aa28
_n51_wifi_core_code_fffffff00803aa28:
// 0xfffffff00803aa28: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff00803aa2c
_n51_wifi_core_code_fffffff00803aa2c:
// 0xfffffff00803aa2c: b #0xfffffff00803aad4
b _n51_wifi_core_code_fffffff00803aad4
.globl _n51_wifi_core_code_fffffff00803aa30
_n51_wifi_core_code_fffffff00803aa30:
// 0xfffffff00803aa30: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00803aa34
_n51_wifi_core_code_fffffff00803aa34:
// 0xfffffff00803aa34: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803aa38
_n51_wifi_core_code_fffffff00803aa38:
// 0xfffffff00803aa38: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803aa3c
_n51_wifi_core_code_fffffff00803aa3c:
// 0xfffffff00803aa3c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803aa40
_n51_wifi_core_code_fffffff00803aa40:
// 0xfffffff00803aa40: b.lt #0xfffffff00803aad4
b.lt _n51_wifi_core_code_fffffff00803aad4
.globl _n51_wifi_core_code_fffffff00803aa44
_n51_wifi_core_code_fffffff00803aa44:
// 0xfffffff00803aa44: mov w8, #0x47
mov w8, #0x47
.globl _n51_wifi_core_code_fffffff00803aa48
_n51_wifi_core_code_fffffff00803aa48:
// 0xfffffff00803aa48: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803aa4c
_n51_wifi_core_code_fffffff00803aa4c:
// 0xfffffff00803aa4c: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803aa50
_n51_wifi_core_code_fffffff00803aa50:
// 0xfffffff00803aa50: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803aa54
_n51_wifi_core_code_fffffff00803aa54:
// 0xfffffff00803aa54: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00803aa58
_n51_wifi_core_code_fffffff00803aa58:
// 0xfffffff00803aa58: add x1, x1, #0x5b8
adrp x1, L_n51_core_helpers_string_fffffff0072555b8@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072555b8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803aa5c
_n51_wifi_core_code_fffffff00803aa5c:
// 0xfffffff00803aa5c: b #0xfffffff00803ab08
b _n51_wifi_core_code_fffffff00803ab08
.globl _n51_wifi_core_code_fffffff00803aa60
_n51_wifi_core_code_fffffff00803aa60:
// 0xfffffff00803aa60: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00803aa64
_n51_wifi_core_code_fffffff00803aa64:
// 0xfffffff00803aa64: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803aa68
_n51_wifi_core_code_fffffff00803aa68:
// 0xfffffff00803aa68: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803aa6c
_n51_wifi_core_code_fffffff00803aa6c:
// 0xfffffff00803aa6c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803aa70
_n51_wifi_core_code_fffffff00803aa70:
// 0xfffffff00803aa70: b.lt #0xfffffff00803aad4
b.lt _n51_wifi_core_code_fffffff00803aad4
.globl _n51_wifi_core_code_fffffff00803aa74
_n51_wifi_core_code_fffffff00803aa74:
// 0xfffffff00803aa74: mov w8, #0x4f
mov w8, #0x4f
.globl _n51_wifi_core_code_fffffff00803aa78
_n51_wifi_core_code_fffffff00803aa78:
// 0xfffffff00803aa78: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803aa7c
_n51_wifi_core_code_fffffff00803aa7c:
// 0xfffffff00803aa7c: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803aa80
_n51_wifi_core_code_fffffff00803aa80:
// 0xfffffff00803aa80: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803aa84
_n51_wifi_core_code_fffffff00803aa84:
// 0xfffffff00803aa84: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803aa88
_n51_wifi_core_code_fffffff00803aa88:
// 0xfffffff00803aa88: add x1, x1, #0x47e
adrp x1, L_n51_core_helpers_string_fffffff00725147e@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00725147e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803aa8c
_n51_wifi_core_code_fffffff00803aa8c:
// 0xfffffff00803aa8c: b #0xfffffff00803ab08
b _n51_wifi_core_code_fffffff00803ab08
.globl _n51_wifi_core_code_fffffff00803aa90
_n51_wifi_core_code_fffffff00803aa90:
// 0xfffffff00803aa90: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00803aa94
_n51_wifi_core_code_fffffff00803aa94:
// 0xfffffff00803aa94: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803aa98
_n51_wifi_core_code_fffffff00803aa98:
// 0xfffffff00803aa98: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803aa9c
_n51_wifi_core_code_fffffff00803aa9c:
// 0xfffffff00803aa9c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803aaa0
_n51_wifi_core_code_fffffff00803aaa0:
// 0xfffffff00803aaa0: b.lt #0xfffffff00803aad4
b.lt _n51_wifi_core_code_fffffff00803aad4
.globl _n51_wifi_core_code_fffffff00803aaa4
_n51_wifi_core_code_fffffff00803aaa4:
// 0xfffffff00803aaa4: mov w8, #0x58
mov w8, #0x58
.globl _n51_wifi_core_code_fffffff00803aaa8
_n51_wifi_core_code_fffffff00803aaa8:
// 0xfffffff00803aaa8: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803aaac
_n51_wifi_core_code_fffffff00803aaac:
// 0xfffffff00803aaac: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803aab0
_n51_wifi_core_code_fffffff00803aab0:
// 0xfffffff00803aab0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803aab4
_n51_wifi_core_code_fffffff00803aab4:
// 0xfffffff00803aab4: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803aab8
_n51_wifi_core_code_fffffff00803aab8:
// 0xfffffff00803aab8: add x1, x1, #0x4c4
adrp x1, L_n51_core_helpers_string_fffffff0072514c4@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072514c4@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803aabc
_n51_wifi_core_code_fffffff00803aabc:
// 0xfffffff00803aabc: b #0xfffffff00803ab08
b _n51_wifi_core_code_fffffff00803ab08
.globl _n51_wifi_core_code_fffffff00803aac0
_n51_wifi_core_code_fffffff00803aac0:
// 0xfffffff00803aac0: ldr x0, [x19, #0x30]
ldr x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00803aac4
_n51_wifi_core_code_fffffff00803aac4:
// 0xfffffff00803aac4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803aac8
_n51_wifi_core_code_fffffff00803aac8:
// 0xfffffff00803aac8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803aacc
_n51_wifi_core_code_fffffff00803aacc:
// 0xfffffff00803aacc: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803aad0
_n51_wifi_core_code_fffffff00803aad0:
// 0xfffffff00803aad0: b.ge #0xfffffff00803aaf0
b.ge _n51_wifi_core_code_fffffff00803aaf0
.globl _n51_wifi_core_code_fffffff00803aad4
_n51_wifi_core_code_fffffff00803aad4:
// 0xfffffff00803aad4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803aad8
_n51_wifi_core_code_fffffff00803aad8:
// 0xfffffff00803aad8: bl #0xfffffff00803ab10
bl _n51_wifi_core_code_fffffff00803ab10
.globl _n51_wifi_core_code_fffffff00803aadc
_n51_wifi_core_code_fffffff00803aadc:
// 0xfffffff00803aadc: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00803aae0
_n51_wifi_core_code_fffffff00803aae0:
// 0xfffffff00803aae0: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00803aae4
_n51_wifi_core_code_fffffff00803aae4:
// 0xfffffff00803aae4: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803aae8
_n51_wifi_core_code_fffffff00803aae8:
// 0xfffffff00803aae8: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00803aaec
_n51_wifi_core_code_fffffff00803aaec:
// 0xfffffff00803aaec: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803aaf0
_n51_wifi_core_code_fffffff00803aaf0:
// 0xfffffff00803aaf0: mov w8, #0x63
mov w8, #0x63
.globl _n51_wifi_core_code_fffffff00803aaf4
_n51_wifi_core_code_fffffff00803aaf4:
// 0xfffffff00803aaf4: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803aaf8
_n51_wifi_core_code_fffffff00803aaf8:
// 0xfffffff00803aaf8: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803aafc
_n51_wifi_core_code_fffffff00803aafc:
// 0xfffffff00803aafc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803ab00
_n51_wifi_core_code_fffffff00803ab00:
// 0xfffffff00803ab00: adrp x1, #0xfffffff007250000
nop
.globl _n51_wifi_core_code_fffffff00803ab04
_n51_wifi_core_code_fffffff00803ab04:
// 0xfffffff00803ab04: add x1, x1, #0x572
adrp x1, L_n51_core_helpers_string_fffffff007250572@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff007250572@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803ab08
_n51_wifi_core_code_fffffff00803ab08:
// 0xfffffff00803ab08: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00803ab0c
_n51_wifi_core_code_fffffff00803ab0c:
// 0xfffffff00803ab0c: b #0xfffffff00803aad4
b _n51_wifi_core_code_fffffff00803aad4
.globl _n51_wifi_core_code_fffffff00803ee98
_n51_wifi_core_code_fffffff00803ee98:
// 0xfffffff00803ee98: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00803ee9c
_n51_wifi_core_code_fffffff00803ee9c:
// 0xfffffff00803ee9c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803eea0
_n51_wifi_core_code_fffffff00803eea0:
// 0xfffffff00803eea0: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00803eea4
_n51_wifi_core_code_fffffff00803eea4:
// 0xfffffff00803eea4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00803eea8
_n51_wifi_core_code_fffffff00803eea8:
// 0xfffffff00803eea8: bl #0xfffffff00803f460
bl _n51_wifi_core_code_fffffff00803f460
.globl _n51_wifi_core_code_fffffff00803eeac
_n51_wifi_core_code_fffffff00803eeac:
// 0xfffffff00803eeac: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00803eeb0
_n51_wifi_core_code_fffffff00803eeb0:
// 0xfffffff00803eeb0: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803eeb4
_n51_wifi_core_code_fffffff00803eeb4:
// 0xfffffff00803eeb4: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803eeb8
_n51_wifi_core_code_fffffff00803eeb8:
// 0xfffffff00803eeb8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803eebc
_n51_wifi_core_code_fffffff00803eebc:
// 0xfffffff00803eebc: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803eec0
_n51_wifi_core_code_fffffff00803eec0:
// 0xfffffff00803eec0: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00803eec4
_n51_wifi_core_code_fffffff00803eec4:
// 0xfffffff00803eec4: br x1
br x1
.globl _n51_wifi_core_code_fffffff00803eec8
_n51_wifi_core_code_fffffff00803eec8:
// 0xfffffff00803eec8: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff00803eecc
_n51_wifi_core_code_fffffff00803eecc:
// 0xfffffff00803eecc: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00803eed0
_n51_wifi_core_code_fffffff00803eed0:
// 0xfffffff00803eed0: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00803eed4
_n51_wifi_core_code_fffffff00803eed4:
// 0xfffffff00803eed4: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00803eed8
_n51_wifi_core_code_fffffff00803eed8:
// 0xfffffff00803eed8: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff00803eedc
_n51_wifi_core_code_fffffff00803eedc:
// 0xfffffff00803eedc: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00803eee0
_n51_wifi_core_code_fffffff00803eee0:
// 0xfffffff00803eee0: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff00803eee4
_n51_wifi_core_code_fffffff00803eee4:
// 0xfffffff00803eee4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00803eee8
_n51_wifi_core_code_fffffff00803eee8:
// 0xfffffff00803eee8: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00803eeec
_n51_wifi_core_code_fffffff00803eeec:
// 0xfffffff00803eeec: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803eef0
_n51_wifi_core_code_fffffff00803eef0:
// 0xfffffff00803eef0: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803eef4
_n51_wifi_core_code_fffffff00803eef4:
// 0xfffffff00803eef4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803eef8
_n51_wifi_core_code_fffffff00803eef8:
// 0xfffffff00803eef8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00803eefc
_n51_wifi_core_code_fffffff00803eefc:
// 0xfffffff00803eefc: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00803ef00
_n51_wifi_core_code_fffffff00803ef00:
// 0xfffffff00803ef00: cbz x21, #0xfffffff00803f3e8
cbz x21, _n51_wifi_core_code_fffffff00803f3e8
.globl _n51_wifi_core_code_fffffff00803ef04
_n51_wifi_core_code_fffffff00803ef04:
// 0xfffffff00803ef04: cbz w8, #0xfffffff00803f3e8
cbz w8, _n51_wifi_core_code_fffffff00803f3e8
.globl _n51_wifi_core_code_fffffff00803ef08
_n51_wifi_core_code_fffffff00803ef08:
// 0xfffffff00803ef08: str x21, [x19, #0x700]
str x21, [x19, #0x700]
.globl _n51_wifi_core_code_fffffff00803ef0c
_n51_wifi_core_code_fffffff00803ef0c:
// 0xfffffff00803ef0c: ldr x0, [x21, #0x1db0]
ldr x0, [x21, #7632]
.globl _n51_wifi_core_code_fffffff00803ef10
_n51_wifi_core_code_fffffff00803ef10:
// 0xfffffff00803ef10: str x0, [x19, #0x6f8]
str x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803ef14
_n51_wifi_core_code_fffffff00803ef14:
// 0xfffffff00803ef14: cbz x0, #0xfffffff00803f218
cbz x0, _n51_wifi_core_code_fffffff00803f218
.globl _n51_wifi_core_code_fffffff00803ef18
_n51_wifi_core_code_fffffff00803ef18:
// 0xfffffff00803ef18: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803ef1c
_n51_wifi_core_code_fffffff00803ef1c:
// 0xfffffff00803ef1c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803ef20
_n51_wifi_core_code_fffffff00803ef20:
// 0xfffffff00803ef20: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803ef24
_n51_wifi_core_code_fffffff00803ef24:
// 0xfffffff00803ef24: ldr x0, [x21, #0xa78]
ldr x0, [x21, #2712]
.globl _n51_wifi_core_code_fffffff00803ef28
_n51_wifi_core_code_fffffff00803ef28:
// 0xfffffff00803ef28: str x0, [x19, #0x720]
str x0, [x19, #0x720]
.globl _n51_wifi_core_code_fffffff00803ef2c
_n51_wifi_core_code_fffffff00803ef2c:
// 0xfffffff00803ef2c: cbz x0, #0xfffffff00803f248
cbz x0, _n51_wifi_core_code_fffffff00803f248
.globl _n51_wifi_core_code_fffffff00803ef30
_n51_wifi_core_code_fffffff00803ef30:
// 0xfffffff00803ef30: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803ef34
_n51_wifi_core_code_fffffff00803ef34:
// 0xfffffff00803ef34: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803ef38
_n51_wifi_core_code_fffffff00803ef38:
// 0xfffffff00803ef38: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803ef3c
_n51_wifi_core_code_fffffff00803ef3c:
// 0xfffffff00803ef3c: ldr x0, [x21, #0xa28]
ldr x0, [x21, #2632]
.globl _n51_wifi_core_code_fffffff00803ef40
_n51_wifi_core_code_fffffff00803ef40:
// 0xfffffff00803ef40: str x0, [x19, #0x708]
str x0, [x19, #0x708]
.globl _n51_wifi_core_code_fffffff00803ef44
_n51_wifi_core_code_fffffff00803ef44:
// 0xfffffff00803ef44: cbz x0, #0xfffffff00803f278
cbz x0, _n51_wifi_core_code_fffffff00803f278
.globl _n51_wifi_core_code_fffffff00803ef48
_n51_wifi_core_code_fffffff00803ef48:
// 0xfffffff00803ef48: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803ef4c
_n51_wifi_core_code_fffffff00803ef4c:
// 0xfffffff00803ef4c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803ef50
_n51_wifi_core_code_fffffff00803ef50:
// 0xfffffff00803ef50: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803ef54
_n51_wifi_core_code_fffffff00803ef54:
// 0xfffffff00803ef54: ldr x0, [x21, #0xa40]
ldr x0, [x21, #2656]
.globl _n51_wifi_core_code_fffffff00803ef58
_n51_wifi_core_code_fffffff00803ef58:
// 0xfffffff00803ef58: str x0, [x19, #0x710]
str x0, [x19, #0x710]
.globl _n51_wifi_core_code_fffffff00803ef5c
_n51_wifi_core_code_fffffff00803ef5c:
// 0xfffffff00803ef5c: cbz x0, #0xfffffff00803f2a8
cbz x0, _n51_wifi_core_code_fffffff00803f2a8
.globl _n51_wifi_core_code_fffffff00803ef60
_n51_wifi_core_code_fffffff00803ef60:
// 0xfffffff00803ef60: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803ef64
_n51_wifi_core_code_fffffff00803ef64:
// 0xfffffff00803ef64: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803ef68
_n51_wifi_core_code_fffffff00803ef68:
// 0xfffffff00803ef68: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803ef6c
_n51_wifi_core_code_fffffff00803ef6c:
// 0xfffffff00803ef6c: ldr x0, [x21, #0xa48]
ldr x0, [x21, #2664]
.globl _n51_wifi_core_code_fffffff00803ef70
_n51_wifi_core_code_fffffff00803ef70:
// 0xfffffff00803ef70: str x0, [x19, #0x718]
str x0, [x19, #0x718]
.globl _n51_wifi_core_code_fffffff00803ef74
_n51_wifi_core_code_fffffff00803ef74:
// 0xfffffff00803ef74: cbz x0, #0xfffffff00803f2d8
cbz x0, _n51_wifi_core_code_fffffff00803f2d8
.globl _n51_wifi_core_code_fffffff00803ef78
_n51_wifi_core_code_fffffff00803ef78:
// 0xfffffff00803ef78: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803ef7c
_n51_wifi_core_code_fffffff00803ef7c:
// 0xfffffff00803ef7c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803ef80
_n51_wifi_core_code_fffffff00803ef80:
// 0xfffffff00803ef80: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803ef84
_n51_wifi_core_code_fffffff00803ef84:
// 0xfffffff00803ef84: ldr x0, [x21, #0xa98]
ldr x0, [x21, #2744]
.globl _n51_wifi_core_code_fffffff00803ef88
_n51_wifi_core_code_fffffff00803ef88:
// 0xfffffff00803ef88: str x0, [x19, #0x728]
str x0, [x19, #0x728]
.globl _n51_wifi_core_code_fffffff00803ef8c
_n51_wifi_core_code_fffffff00803ef8c:
// 0xfffffff00803ef8c: cbz x0, #0xfffffff00803f308
cbz x0, _n51_wifi_core_code_fffffff00803f308
.globl _n51_wifi_core_code_fffffff00803ef90
_n51_wifi_core_code_fffffff00803ef90:
// 0xfffffff00803ef90: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803ef94
_n51_wifi_core_code_fffffff00803ef94:
// 0xfffffff00803ef94: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00803ef98
_n51_wifi_core_code_fffffff00803ef98:
// 0xfffffff00803ef98: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803ef9c
_n51_wifi_core_code_fffffff00803ef9c:
// 0xfffffff00803ef9c: adr x1, #0xfffffff00803f644
adrp x1, _n51_wifi_core_code_fffffff00803f644@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00803f644@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803efa0
_n51_wifi_core_code_fffffff00803efa0:
// 0xfffffff00803efa0: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803efa4
_n51_wifi_core_code_fffffff00803efa4:
// 0xfffffff00803efa4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803efa8
_n51_wifi_core_code_fffffff00803efa8:
// 0xfffffff00803efa8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00803efac
_n51_wifi_core_code_fffffff00803efac:
// 0xfffffff00803efac: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00803efb0
_n51_wifi_core_code_fffffff00803efb0:
// 0xfffffff00803efb0: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff00803efb4
_n51_wifi_core_code_fffffff00803efb4:
// 0xfffffff00803efb4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803efb8
_n51_wifi_core_code_fffffff00803efb8:
// 0xfffffff00803efb8: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff00803efbc
_n51_wifi_core_code_fffffff00803efbc:
// 0xfffffff00803efbc: str x0, [x19, #0x730]
str x0, [x19, #0x730]
.globl _n51_wifi_core_code_fffffff00803efc0
_n51_wifi_core_code_fffffff00803efc0:
// 0xfffffff00803efc0: cbz x0, #0xfffffff00803f338
cbz x0, _n51_wifi_core_code_fffffff00803f338
.globl _n51_wifi_core_code_fffffff00803efc4
_n51_wifi_core_code_fffffff00803efc4:
// 0xfffffff00803efc4: ldr x0, [x19, #0x700]
ldr x0, [x19, #0x700]
.globl _n51_wifi_core_code_fffffff00803efc8
_n51_wifi_core_code_fffffff00803efc8:
// 0xfffffff00803efc8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803efcc
_n51_wifi_core_code_fffffff00803efcc:
// 0xfffffff00803efcc: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00803efd0
_n51_wifi_core_code_fffffff00803efd0:
// 0xfffffff00803efd0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803efd4
_n51_wifi_core_code_fffffff00803efd4:
// 0xfffffff00803efd4: ldr x1, [x19, #0x730]
ldr x1, [x19, #0x730]
.globl _n51_wifi_core_code_fffffff00803efd8
_n51_wifi_core_code_fffffff00803efd8:
// 0xfffffff00803efd8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803efdc
_n51_wifi_core_code_fffffff00803efdc:
// 0xfffffff00803efdc: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00803efe0
_n51_wifi_core_code_fffffff00803efe0:
// 0xfffffff00803efe0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803efe4
_n51_wifi_core_code_fffffff00803efe4:
// 0xfffffff00803efe4: adr x1, #0xfffffff00803f80c
adrp x1, _n51_wifi_core_code_fffffff00803f80c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00803f80c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803efe8
_n51_wifi_core_code_fffffff00803efe8:
// 0xfffffff00803efe8: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803efec
_n51_wifi_core_code_fffffff00803efec:
// 0xfffffff00803efec: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803eff0
_n51_wifi_core_code_fffffff00803eff0:
// 0xfffffff00803eff0: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00803eff4
_n51_wifi_core_code_fffffff00803eff4:
// 0xfffffff00803eff4: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00803eff8
_n51_wifi_core_code_fffffff00803eff8:
// 0xfffffff00803eff8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff00803effc
_n51_wifi_core_code_fffffff00803effc:
// 0xfffffff00803effc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f000
_n51_wifi_core_code_fffffff00803f000:
// 0xfffffff00803f000: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff00803f004
_n51_wifi_core_code_fffffff00803f004:
// 0xfffffff00803f004: str x0, [x19, #0x6f0]
str x0, [x19, #0x6f0]
.globl _n51_wifi_core_code_fffffff00803f008
_n51_wifi_core_code_fffffff00803f008:
// 0xfffffff00803f008: cbz x0, #0xfffffff00803f368
cbz x0, _n51_wifi_core_code_fffffff00803f368
.globl _n51_wifi_core_code_fffffff00803f00c
_n51_wifi_core_code_fffffff00803f00c:
// 0xfffffff00803f00c: ldr x0, [x19, #0x700]
ldr x0, [x19, #0x700]
.globl _n51_wifi_core_code_fffffff00803f010
_n51_wifi_core_code_fffffff00803f010:
// 0xfffffff00803f010: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803f014
_n51_wifi_core_code_fffffff00803f014:
// 0xfffffff00803f014: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00803f018
_n51_wifi_core_code_fffffff00803f018:
// 0xfffffff00803f018: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803f01c
_n51_wifi_core_code_fffffff00803f01c:
// 0xfffffff00803f01c: ldr x1, [x19, #0x6f0]
ldr x1, [x19, #0x6f0]
.globl _n51_wifi_core_code_fffffff00803f020
_n51_wifi_core_code_fffffff00803f020:
// 0xfffffff00803f020: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803f024
_n51_wifi_core_code_fffffff00803f024:
// 0xfffffff00803f024: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00803f028
_n51_wifi_core_code_fffffff00803f028:
// 0xfffffff00803f028: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803f02c
_n51_wifi_core_code_fffffff00803f02c:
// 0xfffffff00803f02c: bl #0xfffffff00804e800
bl _n51_wifi_core_code_fffffff00804e800
.globl _n51_wifi_core_code_fffffff00803f030
_n51_wifi_core_code_fffffff00803f030:
// 0xfffffff00803f030: str x0, [x19, #0x6e0]
str x0, [x19, #0x6e0]
.globl _n51_wifi_core_code_fffffff00803f034
_n51_wifi_core_code_fffffff00803f034:
// 0xfffffff00803f034: bl #0xfffffff00804e87c
bl _n51_wifi_core_code_fffffff00804e87c
.globl _n51_wifi_core_code_fffffff00803f038
_n51_wifi_core_code_fffffff00803f038:
// 0xfffffff00803f038: adr x1, #0xfffffff00803f884
adrp x1, _n51_wifi_core_code_fffffff00803f884@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00803f884@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803f03c
_n51_wifi_core_code_fffffff00803f03c:
// 0xfffffff00803f03c: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803f040
_n51_wifi_core_code_fffffff00803f040:
// 0xfffffff00803f040: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f044
_n51_wifi_core_code_fffffff00803f044:
// 0xfffffff00803f044: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00803f048
_n51_wifi_core_code_fffffff00803f048:
// 0xfffffff00803f048: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00803f04c
_n51_wifi_core_code_fffffff00803f04c:
// 0xfffffff00803f04c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff00803f050
_n51_wifi_core_code_fffffff00803f050:
// 0xfffffff00803f050: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f054
_n51_wifi_core_code_fffffff00803f054:
// 0xfffffff00803f054: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff00803f058
_n51_wifi_core_code_fffffff00803f058:
// 0xfffffff00803f058: str x0, [x19, #0x738]
str x0, [x19, #0x738]
.globl _n51_wifi_core_code_fffffff00803f05c
_n51_wifi_core_code_fffffff00803f05c:
// 0xfffffff00803f05c: cbz x0, #0xfffffff00803f398
cbz x0, _n51_wifi_core_code_fffffff00803f398
.globl _n51_wifi_core_code_fffffff00803f060
_n51_wifi_core_code_fffffff00803f060:
// 0xfffffff00803f060: ldr x0, [x19, #0x700]
ldr x0, [x19, #0x700]
.globl _n51_wifi_core_code_fffffff00803f064
_n51_wifi_core_code_fffffff00803f064:
// 0xfffffff00803f064: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803f068
_n51_wifi_core_code_fffffff00803f068:
// 0xfffffff00803f068: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00803f06c
_n51_wifi_core_code_fffffff00803f06c:
// 0xfffffff00803f06c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803f070
_n51_wifi_core_code_fffffff00803f070:
// 0xfffffff00803f070: ldr x1, [x19, #0x738]
ldr x1, [x19, #0x738]
.globl _n51_wifi_core_code_fffffff00803f074
_n51_wifi_core_code_fffffff00803f074:
// 0xfffffff00803f074: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00803f078
_n51_wifi_core_code_fffffff00803f078:
// 0xfffffff00803f078: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00803f07c
_n51_wifi_core_code_fffffff00803f07c:
// 0xfffffff00803f07c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803f080
_n51_wifi_core_code_fffffff00803f080:
// 0xfffffff00803f080: adr x1, #0xfffffff00803faf0
adrp x1, _n51_wifi_core_code_fffffff00803faf0@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00803faf0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803f084
_n51_wifi_core_code_fffffff00803f084:
// 0xfffffff00803f084: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803f088
_n51_wifi_core_code_fffffff00803f088:
// 0xfffffff00803f088: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f08c
_n51_wifi_core_code_fffffff00803f08c:
// 0xfffffff00803f08c: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00803f090
_n51_wifi_core_code_fffffff00803f090:
// 0xfffffff00803f090: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00803f094
_n51_wifi_core_code_fffffff00803f094:
// 0xfffffff00803f094: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff00803f098
_n51_wifi_core_code_fffffff00803f098:
// 0xfffffff00803f098: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f09c
_n51_wifi_core_code_fffffff00803f09c:
// 0xfffffff00803f09c: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff00803f0a0
_n51_wifi_core_code_fffffff00803f0a0:
// 0xfffffff00803f0a0: str x0, [x19, #0x740]
str x0, [x19, #0x740]
.globl _n51_wifi_core_code_fffffff00803f0a4
_n51_wifi_core_code_fffffff00803f0a4:
// 0xfffffff00803f0a4: cbz x0, #0xfffffff00803f3c8
cbz x0, _n51_wifi_core_code_fffffff00803f3c8
.globl _n51_wifi_core_code_fffffff00803f0a8
_n51_wifi_core_code_fffffff00803f0a8:
// 0xfffffff00803f0a8: strb wzr, [x19, #0x7a4]
strb wzr, [x19, #0x7a4]
.globl _n51_wifi_core_code_fffffff00803f0ac
_n51_wifi_core_code_fffffff00803f0ac:
// 0xfffffff00803f0ac: strb w20, [x19, #0x7a6]
strb w20, [x19, #0x7a6]
.globl _n51_wifi_core_code_fffffff00803f0b0
_n51_wifi_core_code_fffffff00803f0b0:
// 0xfffffff00803f0b0: add x0, x19, #0x7a8
add x0, x19, #0x7a8
.globl _n51_wifi_core_code_fffffff00803f0b4
_n51_wifi_core_code_fffffff00803f0b4:
// 0xfffffff00803f0b4: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff00803f0b8
_n51_wifi_core_code_fffffff00803f0b8:
// 0xfffffff00803f0b8: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00803f0bc
_n51_wifi_core_code_fffffff00803f0bc:
// 0xfffffff00803f0bc: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff00803f0c0
_n51_wifi_core_code_fffffff00803f0c0:
// 0xfffffff00803f0c0: str xzr, [x19, #0x7c0]
str xzr, [x19, #0x7c0]
.globl _n51_wifi_core_code_fffffff00803f0c4
_n51_wifi_core_code_fffffff00803f0c4:
// 0xfffffff00803f0c4: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff00803f0c8
_n51_wifi_core_code_fffffff00803f0c8:
// 0xfffffff00803f0c8: strb w8, [x19, #0x920]
strb w8, [x19, #0x920]
.globl _n51_wifi_core_code_fffffff00803f0cc
_n51_wifi_core_code_fffffff00803f0cc:
// 0xfffffff00803f0cc: add x0, x19, #0x7d0
add x0, x19, #0x7d0
.globl _n51_wifi_core_code_fffffff00803f0d0
_n51_wifi_core_code_fffffff00803f0d0:
// 0xfffffff00803f0d0: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff00803f0d4
_n51_wifi_core_code_fffffff00803f0d4:
// 0xfffffff00803f0d4: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00803f0d8
_n51_wifi_core_code_fffffff00803f0d8:
// 0xfffffff00803f0d8: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff00803f0dc
_n51_wifi_core_code_fffffff00803f0dc:
// 0xfffffff00803f0dc: adr x1, #0xfffffff00803fce4
adrp x1, _n51_wifi_core_code_fffffff00803fce4@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00803fce4@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803f0e0
_n51_wifi_core_code_fffffff00803f0e0:
// 0xfffffff00803f0e0: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803f0e4
_n51_wifi_core_code_fffffff00803f0e4:
// 0xfffffff00803f0e4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f0e8
_n51_wifi_core_code_fffffff00803f0e8:
// 0xfffffff00803f0e8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00803f0ec
_n51_wifi_core_code_fffffff00803f0ec:
// 0xfffffff00803f0ec: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00803f0f0
_n51_wifi_core_code_fffffff00803f0f0:
// 0xfffffff00803f0f0: str x0, [x19, #0x768]
str x0, [x19, #0x768]
.globl _n51_wifi_core_code_fffffff00803f0f4
_n51_wifi_core_code_fffffff00803f0f4:
// 0xfffffff00803f0f4: adr x1, #0xfffffff00803ff40
adrp x1, _n51_wifi_core_code_fffffff00803ff40@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00803ff40@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803f0f8
_n51_wifi_core_code_fffffff00803f0f8:
// 0xfffffff00803f0f8: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803f0fc
_n51_wifi_core_code_fffffff00803f0fc:
// 0xfffffff00803f0fc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f100
_n51_wifi_core_code_fffffff00803f100:
// 0xfffffff00803f100: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00803f104
_n51_wifi_core_code_fffffff00803f104:
// 0xfffffff00803f104: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00803f108
_n51_wifi_core_code_fffffff00803f108:
// 0xfffffff00803f108: str x0, [x19, #0x770]
str x0, [x19, #0x770]
.globl _n51_wifi_core_code_fffffff00803f10c
_n51_wifi_core_code_fffffff00803f10c:
// 0xfffffff00803f10c: adr x1, #0xfffffff00803ffc0
adrp x1, _n51_wifi_core_code_fffffff00803ffc0@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00803ffc0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803f110
_n51_wifi_core_code_fffffff00803f110:
// 0xfffffff00803f110: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803f114
_n51_wifi_core_code_fffffff00803f114:
// 0xfffffff00803f114: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f118
_n51_wifi_core_code_fffffff00803f118:
// 0xfffffff00803f118: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00803f11c
_n51_wifi_core_code_fffffff00803f11c:
// 0xfffffff00803f11c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00803f120
_n51_wifi_core_code_fffffff00803f120:
// 0xfffffff00803f120: str x0, [x19, #0x778]
str x0, [x19, #0x778]
.globl _n51_wifi_core_code_fffffff00803f124
_n51_wifi_core_code_fffffff00803f124:
// 0xfffffff00803f124: adr x1, #0xfffffff0080400a4
adrp x1, _n51_wifi_core_code_fffffff0080400a4@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff0080400a4@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00803f128
_n51_wifi_core_code_fffffff00803f128:
// 0xfffffff00803f128: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803f12c
_n51_wifi_core_code_fffffff00803f12c:
// 0xfffffff00803f12c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f130
_n51_wifi_core_code_fffffff00803f130:
// 0xfffffff00803f130: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00803f134
_n51_wifi_core_code_fffffff00803f134:
// 0xfffffff00803f134: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00803f138
_n51_wifi_core_code_fffffff00803f138:
// 0xfffffff00803f138: str x0, [x19, #0x780]
str x0, [x19, #0x780]
.globl _n51_wifi_core_code_fffffff00803f13c
_n51_wifi_core_code_fffffff00803f13c:
// 0xfffffff00803f13c: str wzr, [x19, #0x7fc]
str wzr, [x19, #0x7fc]
.globl _n51_wifi_core_code_fffffff00803f140
_n51_wifi_core_code_fffffff00803f140:
// 0xfffffff00803f140: movi d0, #0000000000000000
movi d0, #0000000000000000
.globl _n51_wifi_core_code_fffffff00803f144
_n51_wifi_core_code_fffffff00803f144:
// 0xfffffff00803f144: str d0, [x19, #0x808]
str d0, [x19, #0x808]
.globl _n51_wifi_core_code_fffffff00803f148
_n51_wifi_core_code_fffffff00803f148:
// 0xfffffff00803f148: add x8, x19, #0x814
add x8, x19, #0x814
.globl _n51_wifi_core_code_fffffff00803f14c
_n51_wifi_core_code_fffffff00803f14c:
// 0xfffffff00803f14c: str wzr, [x19, #0x82c]
str wzr, [x19, #0x82c]
.globl _n51_wifi_core_code_fffffff00803f150
_n51_wifi_core_code_fffffff00803f150:
// 0xfffffff00803f150: adrp x9, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00803f154
_n51_wifi_core_code_fffffff00803f154:
// 0xfffffff00803f154: ldr q0, [x9, #0xf40]
adrp x9, L_n51_core_helpers_const_fffffff007043f40@PAGE
add x9, x9, L_n51_core_helpers_const_fffffff007043f40@PAGEOFF
ldr q0, [x9]
.globl _n51_wifi_core_code_fffffff00803f158
_n51_wifi_core_code_fffffff00803f158:
// 0xfffffff00803f158: str q0, [x8]
str q0, [x8]
.globl _n51_wifi_core_code_fffffff00803f15c
_n51_wifi_core_code_fffffff00803f15c:
// 0xfffffff00803f15c: add x8, x19, #0x824
add x8, x19, #0x824
.globl _n51_wifi_core_code_fffffff00803f160
_n51_wifi_core_code_fffffff00803f160:
// 0xfffffff00803f160: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803f164
_n51_wifi_core_code_fffffff00803f164:
// 0xfffffff00803f164: ldr d0, [x9, #0xdf8]
adrp x9, L_n51_core_helpers_const_fffffff007043df8@PAGE
add x9, x9, L_n51_core_helpers_const_fffffff007043df8@PAGEOFF
ldr d0, [x9]
.globl _n51_wifi_core_code_fffffff00803f168
_n51_wifi_core_code_fffffff00803f168:
// 0xfffffff00803f168: str d0, [x8]
str d0, [x8]
.globl _n51_wifi_core_code_fffffff00803f16c
_n51_wifi_core_code_fffffff00803f16c:
// 0xfffffff00803f16c: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00803f170
_n51_wifi_core_code_fffffff00803f170:
// 0xfffffff00803f170: ldr q0, [x8, #0xf50]
adrp x8, L_n51_core_helpers_const_fffffff007043f50@PAGE
add x8, x8, L_n51_core_helpers_const_fffffff007043f50@PAGEOFF
ldr q0, [x8]
.globl _n51_wifi_core_code_fffffff00803f174
_n51_wifi_core_code_fffffff00803f174:
// 0xfffffff00803f174: str q0, [x19, #0xb20]
str q0, [x19, #0xb20]
.globl _n51_wifi_core_code_fffffff00803f178
_n51_wifi_core_code_fffffff00803f178:
// 0xfffffff00803f178: str wzr, [x19, #0x6d4]
str wzr, [x19, #0x6d4]
.globl _n51_wifi_core_code_fffffff00803f17c
_n51_wifi_core_code_fffffff00803f17c:
// 0xfffffff00803f17c: add x1, x19, #0xb30
add x1, x19, #0xb30
.globl _n51_wifi_core_code_fffffff00803f180
_n51_wifi_core_code_fffffff00803f180:
// 0xfffffff00803f180: nop 
nop 
.globl _n51_wifi_core_code_fffffff00803f184
_n51_wifi_core_code_fffffff00803f184:
// 0xfffffff00803f184: ldr d0, [x8, #0xe00]
adrp x8, L_n51_core_helpers_const_fffffff007043e00@PAGE
add x8, x8, L_n51_core_helpers_const_fffffff007043e00@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff00803f188
_n51_wifi_core_code_fffffff00803f188:
// 0xfffffff00803f188: str d0, [x19, #0xb30]
str d0, [x19, #0xb30]
.globl _n51_wifi_core_code_fffffff00803f18c
_n51_wifi_core_code_fffffff00803f18c:
// 0xfffffff00803f18c: adrp x0, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f190
_n51_wifi_core_code_fffffff00803f190:
// 0xfffffff00803f190: add x0, x0, #0x5cf
adrp x0, L_n51_core_helpers_string_fffffff0072515cf@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff0072515cf@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f194
_n51_wifi_core_code_fffffff00803f194:
// 0xfffffff00803f194: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff00803f198
_n51_wifi_core_code_fffffff00803f198:
// 0xfffffff00803f198: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff00803f19c
_n51_wifi_core_code_fffffff00803f19c:
// 0xfffffff00803f19c: add x20, x19, #0xb44
add x20, x19, #0xb44
.globl _n51_wifi_core_code_fffffff00803f1a0
_n51_wifi_core_code_fffffff00803f1a0:
// 0xfffffff00803f1a0: adrp x0, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f1a4
_n51_wifi_core_code_fffffff00803f1a4:
// 0xfffffff00803f1a4: add x0, x0, #0x5f4
adrp x0, L_n51_core_helpers_string_fffffff0072515f4@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff0072515f4@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f1a8
_n51_wifi_core_code_fffffff00803f1a8:
// 0xfffffff00803f1a8: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff00803f1ac
_n51_wifi_core_code_fffffff00803f1ac:
// 0xfffffff00803f1ac: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00803f1b0
_n51_wifi_core_code_fffffff00803f1b0:
// 0xfffffff00803f1b0: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff00803f1b4
_n51_wifi_core_code_fffffff00803f1b4:
// 0xfffffff00803f1b4: cbz w0, #0xfffffff00803f1d4
cbz w0, _n51_wifi_core_code_fffffff00803f1d4
.globl _n51_wifi_core_code_fffffff00803f1b8
_n51_wifi_core_code_fffffff00803f1b8:
// 0xfffffff00803f1b8: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff00803f1bc
_n51_wifi_core_code_fffffff00803f1bc:
// 0xfffffff00803f1bc: cbz w8, #0xfffffff00803f1d4
cbz w8, _n51_wifi_core_code_fffffff00803f1d4
.globl _n51_wifi_core_code_fffffff00803f1c0
_n51_wifi_core_code_fffffff00803f1c0:
// 0xfffffff00803f1c0: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f1c4
_n51_wifi_core_code_fffffff00803f1c4:
// 0xfffffff00803f1c4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f1c8
_n51_wifi_core_code_fffffff00803f1c8:
// 0xfffffff00803f1c8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f1cc
_n51_wifi_core_code_fffffff00803f1cc:
// 0xfffffff00803f1cc: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f1d0
_n51_wifi_core_code_fffffff00803f1d0:
// 0xfffffff00803f1d0: b.ge #0xfffffff00803f440
b.ge _n51_wifi_core_code_fffffff00803f440
.globl _n51_wifi_core_code_fffffff00803f1d4
_n51_wifi_core_code_fffffff00803f1d4:
// 0xfffffff00803f1d4: mov w8, #0x1f4
mov w8, #0x1f4
.globl _n51_wifi_core_code_fffffff00803f1d8
_n51_wifi_core_code_fffffff00803f1d8:
// 0xfffffff00803f1d8: str w8, [x19, #0x760]
str w8, [x19, #0x760]
.globl _n51_wifi_core_code_fffffff00803f1dc
_n51_wifi_core_code_fffffff00803f1dc:
// 0xfffffff00803f1dc: adrp x0, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f1e0
_n51_wifi_core_code_fffffff00803f1e0:
// 0xfffffff00803f1e0: add x0, x0, #0x63d
adrp x0, L_n51_core_helpers_string_fffffff00725163d@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725163d@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f1e4
_n51_wifi_core_code_fffffff00803f1e4:
// 0xfffffff00803f1e4: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff00803f1e8
_n51_wifi_core_code_fffffff00803f1e8:
// 0xfffffff00803f1e8: add x1, sp, #0x1c
add x1, sp, #0x1c
.globl _n51_wifi_core_code_fffffff00803f1ec
_n51_wifi_core_code_fffffff00803f1ec:
// 0xfffffff00803f1ec: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff00803f1f0
_n51_wifi_core_code_fffffff00803f1f0:
// 0xfffffff00803f1f0: cbz w0, #0xfffffff00803f210
cbz w0, _n51_wifi_core_code_fffffff00803f210
.globl _n51_wifi_core_code_fffffff00803f1f4
_n51_wifi_core_code_fffffff00803f1f4:
// 0xfffffff00803f1f4: ldr w8, [sp, #0x1c]
ldr w8, [sp, #0x1c]
.globl _n51_wifi_core_code_fffffff00803f1f8
_n51_wifi_core_code_fffffff00803f1f8:
// 0xfffffff00803f1f8: str w8, [x19, #0x760]
str w8, [x19, #0x760]
.globl _n51_wifi_core_code_fffffff00803f1fc
_n51_wifi_core_code_fffffff00803f1fc:
// 0xfffffff00803f1fc: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f200
_n51_wifi_core_code_fffffff00803f200:
// 0xfffffff00803f200: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f204
_n51_wifi_core_code_fffffff00803f204:
// 0xfffffff00803f204: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00803f208
_n51_wifi_core_code_fffffff00803f208:
// 0xfffffff00803f208: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00803f20c
_n51_wifi_core_code_fffffff00803f20c:
// 0xfffffff00803f20c: b.ge #0xfffffff00803f3fc
b.ge _n51_wifi_core_code_fffffff00803f3fc
.globl _n51_wifi_core_code_fffffff00803f210
_n51_wifi_core_code_fffffff00803f210:
// 0xfffffff00803f210: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00803f214
_n51_wifi_core_code_fffffff00803f214:
// 0xfffffff00803f214: b #0xfffffff00803f3e8
b _n51_wifi_core_code_fffffff00803f3e8
.globl _n51_wifi_core_code_fffffff00803f218
_n51_wifi_core_code_fffffff00803f218:
// 0xfffffff00803f218: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00803f21c
_n51_wifi_core_code_fffffff00803f21c:
// 0xfffffff00803f21c: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff00803f220
_n51_wifi_core_code_fffffff00803f220:
// 0xfffffff00803f220: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f224
_n51_wifi_core_code_fffffff00803f224:
// 0xfffffff00803f224: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00803f228
_n51_wifi_core_code_fffffff00803f228:
// 0xfffffff00803f228: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff00803f22c
_n51_wifi_core_code_fffffff00803f22c:
// 0xfffffff00803f22c: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f230
_n51_wifi_core_code_fffffff00803f230:
// 0xfffffff00803f230: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f234
_n51_wifi_core_code_fffffff00803f234:
// 0xfffffff00803f234: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f238
_n51_wifi_core_code_fffffff00803f238:
// 0xfffffff00803f238: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00803f23c
_n51_wifi_core_code_fffffff00803f23c:
// 0xfffffff00803f23c: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f240
_n51_wifi_core_code_fffffff00803f240:
// 0xfffffff00803f240: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff00803f244
_n51_wifi_core_code_fffffff00803f244:
// 0xfffffff00803f244: b #0xfffffff00803f3dc
b _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f248
_n51_wifi_core_code_fffffff00803f248:
// 0xfffffff00803f248: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f24c
_n51_wifi_core_code_fffffff00803f24c:
// 0xfffffff00803f24c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f250
_n51_wifi_core_code_fffffff00803f250:
// 0xfffffff00803f250: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f254
_n51_wifi_core_code_fffffff00803f254:
// 0xfffffff00803f254: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f258
_n51_wifi_core_code_fffffff00803f258:
// 0xfffffff00803f258: b.lt #0xfffffff00803f3dc
b.lt _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f25c
_n51_wifi_core_code_fffffff00803f25c:
// 0xfffffff00803f25c: mov w8, #0xb2
mov w8, #0xb2
.globl _n51_wifi_core_code_fffffff00803f260
_n51_wifi_core_code_fffffff00803f260:
// 0xfffffff00803f260: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f264
_n51_wifi_core_code_fffffff00803f264:
// 0xfffffff00803f264: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f268
_n51_wifi_core_code_fffffff00803f268:
// 0xfffffff00803f268: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f26c
_n51_wifi_core_code_fffffff00803f26c:
// 0xfffffff00803f26c: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f270
_n51_wifi_core_code_fffffff00803f270:
// 0xfffffff00803f270: add x1, x1, #0x45a
adrp x1, L_n51_core_helpers_string_fffffff00725145a@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00725145a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f274
_n51_wifi_core_code_fffffff00803f274:
// 0xfffffff00803f274: b #0xfffffff00803f438
b _n51_wifi_core_code_fffffff00803f438
.globl _n51_wifi_core_code_fffffff00803f278
_n51_wifi_core_code_fffffff00803f278:
// 0xfffffff00803f278: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f27c
_n51_wifi_core_code_fffffff00803f27c:
// 0xfffffff00803f27c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f280
_n51_wifi_core_code_fffffff00803f280:
// 0xfffffff00803f280: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f284
_n51_wifi_core_code_fffffff00803f284:
// 0xfffffff00803f284: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f288
_n51_wifi_core_code_fffffff00803f288:
// 0xfffffff00803f288: b.lt #0xfffffff00803f3dc
b.lt _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f28c
_n51_wifi_core_code_fffffff00803f28c:
// 0xfffffff00803f28c: mov w8, #0xba
mov w8, #0xba
.globl _n51_wifi_core_code_fffffff00803f290
_n51_wifi_core_code_fffffff00803f290:
// 0xfffffff00803f290: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f294
_n51_wifi_core_code_fffffff00803f294:
// 0xfffffff00803f294: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f298
_n51_wifi_core_code_fffffff00803f298:
// 0xfffffff00803f298: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f29c
_n51_wifi_core_code_fffffff00803f29c:
// 0xfffffff00803f29c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00803f2a0
_n51_wifi_core_code_fffffff00803f2a0:
// 0xfffffff00803f2a0: add x1, x1, #0x5b8
adrp x1, L_n51_core_helpers_string_fffffff0072555b8@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072555b8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f2a4
_n51_wifi_core_code_fffffff00803f2a4:
// 0xfffffff00803f2a4: b #0xfffffff00803f438
b _n51_wifi_core_code_fffffff00803f438
.globl _n51_wifi_core_code_fffffff00803f2a8
_n51_wifi_core_code_fffffff00803f2a8:
// 0xfffffff00803f2a8: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f2ac
_n51_wifi_core_code_fffffff00803f2ac:
// 0xfffffff00803f2ac: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f2b0
_n51_wifi_core_code_fffffff00803f2b0:
// 0xfffffff00803f2b0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f2b4
_n51_wifi_core_code_fffffff00803f2b4:
// 0xfffffff00803f2b4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f2b8
_n51_wifi_core_code_fffffff00803f2b8:
// 0xfffffff00803f2b8: b.lt #0xfffffff00803f3dc
b.lt _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f2bc
_n51_wifi_core_code_fffffff00803f2bc:
// 0xfffffff00803f2bc: mov w8, #0xc2
mov w8, #0xc2
.globl _n51_wifi_core_code_fffffff00803f2c0
_n51_wifi_core_code_fffffff00803f2c0:
// 0xfffffff00803f2c0: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f2c4
_n51_wifi_core_code_fffffff00803f2c4:
// 0xfffffff00803f2c4: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f2c8
_n51_wifi_core_code_fffffff00803f2c8:
// 0xfffffff00803f2c8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f2cc
_n51_wifi_core_code_fffffff00803f2cc:
// 0xfffffff00803f2cc: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f2d0
_n51_wifi_core_code_fffffff00803f2d0:
// 0xfffffff00803f2d0: add x1, x1, #0x47e
adrp x1, L_n51_core_helpers_string_fffffff00725147e@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00725147e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f2d4
_n51_wifi_core_code_fffffff00803f2d4:
// 0xfffffff00803f2d4: b #0xfffffff00803f438
b _n51_wifi_core_code_fffffff00803f438
.globl _n51_wifi_core_code_fffffff00803f2d8
_n51_wifi_core_code_fffffff00803f2d8:
// 0xfffffff00803f2d8: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f2dc
_n51_wifi_core_code_fffffff00803f2dc:
// 0xfffffff00803f2dc: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f2e0
_n51_wifi_core_code_fffffff00803f2e0:
// 0xfffffff00803f2e0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f2e4
_n51_wifi_core_code_fffffff00803f2e4:
// 0xfffffff00803f2e4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f2e8
_n51_wifi_core_code_fffffff00803f2e8:
// 0xfffffff00803f2e8: b.lt #0xfffffff00803f3dc
b.lt _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f2ec
_n51_wifi_core_code_fffffff00803f2ec:
// 0xfffffff00803f2ec: mov w8, #0xca
mov w8, #0xca
.globl _n51_wifi_core_code_fffffff00803f2f0
_n51_wifi_core_code_fffffff00803f2f0:
// 0xfffffff00803f2f0: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f2f4
_n51_wifi_core_code_fffffff00803f2f4:
// 0xfffffff00803f2f4: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f2f8
_n51_wifi_core_code_fffffff00803f2f8:
// 0xfffffff00803f2f8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f2fc
_n51_wifi_core_code_fffffff00803f2fc:
// 0xfffffff00803f2fc: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f300
_n51_wifi_core_code_fffffff00803f300:
// 0xfffffff00803f300: add x1, x1, #0x4a1
adrp x1, L_n51_core_helpers_string_fffffff0072514a1@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072514a1@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f304
_n51_wifi_core_code_fffffff00803f304:
// 0xfffffff00803f304: b #0xfffffff00803f438
b _n51_wifi_core_code_fffffff00803f438
.globl _n51_wifi_core_code_fffffff00803f308
_n51_wifi_core_code_fffffff00803f308:
// 0xfffffff00803f308: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f30c
_n51_wifi_core_code_fffffff00803f30c:
// 0xfffffff00803f30c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f310
_n51_wifi_core_code_fffffff00803f310:
// 0xfffffff00803f310: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f314
_n51_wifi_core_code_fffffff00803f314:
// 0xfffffff00803f314: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f318
_n51_wifi_core_code_fffffff00803f318:
// 0xfffffff00803f318: b.lt #0xfffffff00803f3dc
b.lt _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f31c
_n51_wifi_core_code_fffffff00803f31c:
// 0xfffffff00803f31c: mov w8, #0xd2
mov w8, #0xd2
.globl _n51_wifi_core_code_fffffff00803f320
_n51_wifi_core_code_fffffff00803f320:
// 0xfffffff00803f320: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f324
_n51_wifi_core_code_fffffff00803f324:
// 0xfffffff00803f324: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f328
_n51_wifi_core_code_fffffff00803f328:
// 0xfffffff00803f328: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f32c
_n51_wifi_core_code_fffffff00803f32c:
// 0xfffffff00803f32c: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f330
_n51_wifi_core_code_fffffff00803f330:
// 0xfffffff00803f330: add x1, x1, #0x4c4
adrp x1, L_n51_core_helpers_string_fffffff0072514c4@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072514c4@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f334
_n51_wifi_core_code_fffffff00803f334:
// 0xfffffff00803f334: b #0xfffffff00803f438
b _n51_wifi_core_code_fffffff00803f438
.globl _n51_wifi_core_code_fffffff00803f338
_n51_wifi_core_code_fffffff00803f338:
// 0xfffffff00803f338: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f33c
_n51_wifi_core_code_fffffff00803f33c:
// 0xfffffff00803f33c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f340
_n51_wifi_core_code_fffffff00803f340:
// 0xfffffff00803f340: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f344
_n51_wifi_core_code_fffffff00803f344:
// 0xfffffff00803f344: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f348
_n51_wifi_core_code_fffffff00803f348:
// 0xfffffff00803f348: b.lt #0xfffffff00803f3dc
b.lt _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f34c
_n51_wifi_core_code_fffffff00803f34c:
// 0xfffffff00803f34c: mov w8, #0xdd
mov w8, #0xdd
.globl _n51_wifi_core_code_fffffff00803f350
_n51_wifi_core_code_fffffff00803f350:
// 0xfffffff00803f350: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f354
_n51_wifi_core_code_fffffff00803f354:
// 0xfffffff00803f354: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f358
_n51_wifi_core_code_fffffff00803f358:
// 0xfffffff00803f358: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f35c
_n51_wifi_core_code_fffffff00803f35c:
// 0xfffffff00803f35c: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f360
_n51_wifi_core_code_fffffff00803f360:
// 0xfffffff00803f360: add x1, x1, #0x4e8
adrp x1, L_n51_core_helpers_string_fffffff0072514e8@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072514e8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f364
_n51_wifi_core_code_fffffff00803f364:
// 0xfffffff00803f364: b #0xfffffff00803f438
b _n51_wifi_core_code_fffffff00803f438
.globl _n51_wifi_core_code_fffffff00803f368
_n51_wifi_core_code_fffffff00803f368:
// 0xfffffff00803f368: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f36c
_n51_wifi_core_code_fffffff00803f36c:
// 0xfffffff00803f36c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f370
_n51_wifi_core_code_fffffff00803f370:
// 0xfffffff00803f370: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f374
_n51_wifi_core_code_fffffff00803f374:
// 0xfffffff00803f374: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f378
_n51_wifi_core_code_fffffff00803f378:
// 0xfffffff00803f378: b.lt #0xfffffff00803f3dc
b.lt _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f37c
_n51_wifi_core_code_fffffff00803f37c:
// 0xfffffff00803f37c: mov w8, #0xe8
mov w8, #0xe8
.globl _n51_wifi_core_code_fffffff00803f380
_n51_wifi_core_code_fffffff00803f380:
// 0xfffffff00803f380: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f384
_n51_wifi_core_code_fffffff00803f384:
// 0xfffffff00803f384: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f388
_n51_wifi_core_code_fffffff00803f388:
// 0xfffffff00803f388: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f38c
_n51_wifi_core_code_fffffff00803f38c:
// 0xfffffff00803f38c: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f390
_n51_wifi_core_code_fffffff00803f390:
// 0xfffffff00803f390: add x1, x1, #0x50f
adrp x1, L_n51_core_helpers_string_fffffff00725150f@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00725150f@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f394
_n51_wifi_core_code_fffffff00803f394:
// 0xfffffff00803f394: b #0xfffffff00803f438
b _n51_wifi_core_code_fffffff00803f438
.globl _n51_wifi_core_code_fffffff00803f398
_n51_wifi_core_code_fffffff00803f398:
// 0xfffffff00803f398: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f39c
_n51_wifi_core_code_fffffff00803f39c:
// 0xfffffff00803f39c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f3a0
_n51_wifi_core_code_fffffff00803f3a0:
// 0xfffffff00803f3a0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f3a4
_n51_wifi_core_code_fffffff00803f3a4:
// 0xfffffff00803f3a4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f3a8
_n51_wifi_core_code_fffffff00803f3a8:
// 0xfffffff00803f3a8: b.lt #0xfffffff00803f3dc
b.lt _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f3ac
_n51_wifi_core_code_fffffff00803f3ac:
// 0xfffffff00803f3ac: mov w8, #0xf7
mov w8, #0xf7
.globl _n51_wifi_core_code_fffffff00803f3b0
_n51_wifi_core_code_fffffff00803f3b0:
// 0xfffffff00803f3b0: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f3b4
_n51_wifi_core_code_fffffff00803f3b4:
// 0xfffffff00803f3b4: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f3b8
_n51_wifi_core_code_fffffff00803f3b8:
// 0xfffffff00803f3b8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f3bc
_n51_wifi_core_code_fffffff00803f3bc:
// 0xfffffff00803f3bc: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f3c0
_n51_wifi_core_code_fffffff00803f3c0:
// 0xfffffff00803f3c0: add x1, x1, #0x549
adrp x1, L_n51_core_helpers_string_fffffff007251549@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff007251549@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f3c4
_n51_wifi_core_code_fffffff00803f3c4:
// 0xfffffff00803f3c4: b #0xfffffff00803f438
b _n51_wifi_core_code_fffffff00803f438
.globl _n51_wifi_core_code_fffffff00803f3c8
_n51_wifi_core_code_fffffff00803f3c8:
// 0xfffffff00803f3c8: ldr x0, [x19, #0x6f8]
ldr x0, [x19, #0x6f8]
.globl _n51_wifi_core_code_fffffff00803f3cc
_n51_wifi_core_code_fffffff00803f3cc:
// 0xfffffff00803f3cc: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00803f3d0
_n51_wifi_core_code_fffffff00803f3d0:
// 0xfffffff00803f3d0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00803f3d4
_n51_wifi_core_code_fffffff00803f3d4:
// 0xfffffff00803f3d4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00803f3d8
_n51_wifi_core_code_fffffff00803f3d8:
// 0xfffffff00803f3d8: b.ge #0xfffffff00803f420
b.ge _n51_wifi_core_code_fffffff00803f420
.globl _n51_wifi_core_code_fffffff00803f3dc
_n51_wifi_core_code_fffffff00803f3dc:
// 0xfffffff00803f3dc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00803f3e0
_n51_wifi_core_code_fffffff00803f3e0:
// 0xfffffff00803f3e0: bl #0xfffffff00803f460
bl _n51_wifi_core_code_fffffff00803f460
.globl _n51_wifi_core_code_fffffff00803f3e4
_n51_wifi_core_code_fffffff00803f3e4:
// 0xfffffff00803f3e4: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00803f3e8
_n51_wifi_core_code_fffffff00803f3e8:
// 0xfffffff00803f3e8: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00803f3ec
_n51_wifi_core_code_fffffff00803f3ec:
// 0xfffffff00803f3ec: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00803f3f0
_n51_wifi_core_code_fffffff00803f3f0:
// 0xfffffff00803f3f0: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00803f3f4
_n51_wifi_core_code_fffffff00803f3f4:
// 0xfffffff00803f3f4: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff00803f3f8
_n51_wifi_core_code_fffffff00803f3f8:
// 0xfffffff00803f3f8: ret 
ret 
.globl _n51_wifi_core_code_fffffff00803f3fc
_n51_wifi_core_code_fffffff00803f3fc:
// 0xfffffff00803f3fc: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00803f400
_n51_wifi_core_code_fffffff00803f400:
// 0xfffffff00803f400: mov w8, #0x138
mov w8, #0x138
.globl _n51_wifi_core_code_fffffff00803f404
_n51_wifi_core_code_fffffff00803f404:
// 0xfffffff00803f404: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f408
_n51_wifi_core_code_fffffff00803f408:
// 0xfffffff00803f408: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f40c
_n51_wifi_core_code_fffffff00803f40c:
// 0xfffffff00803f40c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f410
_n51_wifi_core_code_fffffff00803f410:
// 0xfffffff00803f410: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f414
_n51_wifi_core_code_fffffff00803f414:
// 0xfffffff00803f414: add x1, x1, #0x65a
adrp x1, L_n51_core_helpers_string_fffffff00725165a@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00725165a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f418
_n51_wifi_core_code_fffffff00803f418:
// 0xfffffff00803f418: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00803f41c
_n51_wifi_core_code_fffffff00803f41c:
// 0xfffffff00803f41c: b #0xfffffff00803f210
b _n51_wifi_core_code_fffffff00803f210
.globl _n51_wifi_core_code_fffffff00803f420
_n51_wifi_core_code_fffffff00803f420:
// 0xfffffff00803f420: mov w8, #0x101
mov w8, #0x101
.globl _n51_wifi_core_code_fffffff00803f424
_n51_wifi_core_code_fffffff00803f424:
// 0xfffffff00803f424: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f428
_n51_wifi_core_code_fffffff00803f428:
// 0xfffffff00803f428: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f42c
_n51_wifi_core_code_fffffff00803f42c:
// 0xfffffff00803f42c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f430
_n51_wifi_core_code_fffffff00803f430:
// 0xfffffff00803f430: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f434
_n51_wifi_core_code_fffffff00803f434:
// 0xfffffff00803f434: add x1, x1, #0x581
adrp x1, L_n51_core_helpers_string_fffffff007251581@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff007251581@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f438
_n51_wifi_core_code_fffffff00803f438:
// 0xfffffff00803f438: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00803f43c
_n51_wifi_core_code_fffffff00803f43c:
// 0xfffffff00803f43c: b #0xfffffff00803f3dc
b _n51_wifi_core_code_fffffff00803f3dc
.globl _n51_wifi_core_code_fffffff00803f440
_n51_wifi_core_code_fffffff00803f440:
// 0xfffffff00803f440: mov w8, #0x132
mov w8, #0x132
.globl _n51_wifi_core_code_fffffff00803f444
_n51_wifi_core_code_fffffff00803f444:
// 0xfffffff00803f444: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00803f448
_n51_wifi_core_code_fffffff00803f448:
// 0xfffffff00803f448: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f44c
_n51_wifi_core_code_fffffff00803f44c:
// 0xfffffff00803f44c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00803f450
_n51_wifi_core_code_fffffff00803f450:
// 0xfffffff00803f450: adrp x1, #0xfffffff007251000
nop
.globl _n51_wifi_core_code_fffffff00803f454
_n51_wifi_core_code_fffffff00803f454:
// 0xfffffff00803f454: add x1, x1, #0x613
adrp x1, L_n51_core_helpers_string_fffffff007251613@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff007251613@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803f458
_n51_wifi_core_code_fffffff00803f458:
// 0xfffffff00803f458: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00803f45c
_n51_wifi_core_code_fffffff00803f45c:
// 0xfffffff00803f45c: b #0xfffffff00803f1d4
b _n51_wifi_core_code_fffffff00803f1d4
.globl _n51_wifi_core_code_fffffff008044390
_n51_wifi_core_code_fffffff008044390:
// 0xfffffff008044390: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008044394
_n51_wifi_core_code_fffffff008044394:
// 0xfffffff008044394: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008044398
_n51_wifi_core_code_fffffff008044398:
// 0xfffffff008044398: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00804439c
_n51_wifi_core_code_fffffff00804439c:
// 0xfffffff00804439c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080443a0
_n51_wifi_core_code_fffffff0080443a0:
// 0xfffffff0080443a0: ldr x0, [x0, #0x10]
ldr x0, [x0, #0x10]
.globl _n51_wifi_core_code_fffffff0080443a4
_n51_wifi_core_code_fffffff0080443a4:
// 0xfffffff0080443a4: cbz x0, #0xfffffff0080443b8
cbz x0, _n51_wifi_core_code_fffffff0080443b8
.globl _n51_wifi_core_code_fffffff0080443a8
_n51_wifi_core_code_fffffff0080443a8:
// 0xfffffff0080443a8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080443ac
_n51_wifi_core_code_fffffff0080443ac:
// 0xfffffff0080443ac: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff0080443b0
_n51_wifi_core_code_fffffff0080443b0:
// 0xfffffff0080443b0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080443b4
_n51_wifi_core_code_fffffff0080443b4:
// 0xfffffff0080443b4: str xzr, [x19, #0x10]
str xzr, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff0080443b8
_n51_wifi_core_code_fffffff0080443b8:
// 0xfffffff0080443b8: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff0080443bc
_n51_wifi_core_code_fffffff0080443bc:
// 0xfffffff0080443bc: cbz x0, #0xfffffff0080443d0
cbz x0, _n51_wifi_core_code_fffffff0080443d0
.globl _n51_wifi_core_code_fffffff0080443c0
_n51_wifi_core_code_fffffff0080443c0:
// 0xfffffff0080443c0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080443c4
_n51_wifi_core_code_fffffff0080443c4:
// 0xfffffff0080443c4: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff0080443c8
_n51_wifi_core_code_fffffff0080443c8:
// 0xfffffff0080443c8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080443cc
_n51_wifi_core_code_fffffff0080443cc:
// 0xfffffff0080443cc: str xzr, [x19, #0x18]
str xzr, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff0080443d0
_n51_wifi_core_code_fffffff0080443d0:
// 0xfffffff0080443d0: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff0080443d4
_n51_wifi_core_code_fffffff0080443d4:
// 0xfffffff0080443d4: cbz x0, #0xfffffff0080443e4
cbz x0, _n51_wifi_core_code_fffffff0080443e4
.globl _n51_wifi_core_code_fffffff0080443d8
_n51_wifi_core_code_fffffff0080443d8:
// 0xfffffff0080443d8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080443dc
_n51_wifi_core_code_fffffff0080443dc:
// 0xfffffff0080443dc: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff0080443e0
_n51_wifi_core_code_fffffff0080443e0:
// 0xfffffff0080443e0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080443e4
_n51_wifi_core_code_fffffff0080443e4:
// 0xfffffff0080443e4: str xzr, [x19, #0x20]
str xzr, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff0080443e8
_n51_wifi_core_code_fffffff0080443e8:
// 0xfffffff0080443e8: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff0080443ec
_n51_wifi_core_code_fffffff0080443ec:
// 0xfffffff0080443ec: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080443f0
_n51_wifi_core_code_fffffff0080443f0:
// 0xfffffff0080443f0: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080443f4
_n51_wifi_core_code_fffffff0080443f4:
// 0xfffffff0080443f4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080443f8
_n51_wifi_core_code_fffffff0080443f8:
// 0xfffffff0080443f8: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080443fc
_n51_wifi_core_code_fffffff0080443fc:
// 0xfffffff0080443fc: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008044400
_n51_wifi_core_code_fffffff008044400:
// 0xfffffff008044400: br x1
br x1
.globl _n51_wifi_core_code_fffffff008044404
_n51_wifi_core_code_fffffff008044404:
// 0xfffffff008044404: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008044408
_n51_wifi_core_code_fffffff008044408:
// 0xfffffff008044408: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804440c
_n51_wifi_core_code_fffffff00804440c:
// 0xfffffff00804440c: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008044410
_n51_wifi_core_code_fffffff008044410:
// 0xfffffff008044410: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008044414
_n51_wifi_core_code_fffffff008044414:
// 0xfffffff008044414: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff008044418
_n51_wifi_core_code_fffffff008044418:
// 0xfffffff008044418: mov x21, x2
mov x21, x2
.globl _n51_wifi_core_code_fffffff00804441c
_n51_wifi_core_code_fffffff00804441c:
// 0xfffffff00804441c: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008044420
_n51_wifi_core_code_fffffff008044420:
// 0xfffffff008044420: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008044424
_n51_wifi_core_code_fffffff008044424:
// 0xfffffff008044424: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008044428
_n51_wifi_core_code_fffffff008044428:
// 0xfffffff008044428: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804442c
_n51_wifi_core_code_fffffff00804442c:
// 0xfffffff00804442c: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008044430
_n51_wifi_core_code_fffffff008044430:
// 0xfffffff008044430: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008044434
_n51_wifi_core_code_fffffff008044434:
// 0xfffffff008044434: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008044438
_n51_wifi_core_code_fffffff008044438:
// 0xfffffff008044438: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00804443c
_n51_wifi_core_code_fffffff00804443c:
// 0xfffffff00804443c: cbz x20, #0xfffffff0080444c4
cbz x20, _n51_wifi_core_code_fffffff0080444c4
.globl _n51_wifi_core_code_fffffff008044440
_n51_wifi_core_code_fffffff008044440:
// 0xfffffff008044440: cbz w8, #0xfffffff0080444c4
cbz w8, _n51_wifi_core_code_fffffff0080444c4
.globl _n51_wifi_core_code_fffffff008044444
_n51_wifi_core_code_fffffff008044444:
// 0xfffffff008044444: str x20, [x19, #0x18]
str x20, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008044448
_n51_wifi_core_code_fffffff008044448:
// 0xfffffff008044448: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff00804444c
_n51_wifi_core_code_fffffff00804444c:
// 0xfffffff00804444c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff008044450
_n51_wifi_core_code_fffffff008044450:
// 0xfffffff008044450: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008044454
_n51_wifi_core_code_fffffff008044454:
// 0xfffffff008044454: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008044458
_n51_wifi_core_code_fffffff008044458:
// 0xfffffff008044458: str x21, [x19, #0x20]
str x21, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804445c
_n51_wifi_core_code_fffffff00804445c:
// 0xfffffff00804445c: cbz x21, #0xfffffff008044494
cbz x21, _n51_wifi_core_code_fffffff008044494
.globl _n51_wifi_core_code_fffffff008044460
_n51_wifi_core_code_fffffff008044460:
// 0xfffffff008044460: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008044464
_n51_wifi_core_code_fffffff008044464:
// 0xfffffff008044464: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff008044468
_n51_wifi_core_code_fffffff008044468:
// 0xfffffff008044468: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804446c
_n51_wifi_core_code_fffffff00804446c:
// 0xfffffff00804446c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008044470
_n51_wifi_core_code_fffffff008044470:
// 0xfffffff008044470: adr x1, #0xfffffff0080444d8
adrp x1, _n51_wifi_core_code_fffffff0080444d8@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff0080444d8@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008044474
_n51_wifi_core_code_fffffff008044474:
// 0xfffffff008044474: nop 
nop 
.globl _n51_wifi_core_code_fffffff008044478
_n51_wifi_core_code_fffffff008044478:
// 0xfffffff008044478: mov w0, #0x10
mov w0, #0x10
.globl _n51_wifi_core_code_fffffff00804447c
_n51_wifi_core_code_fffffff00804447c:
// 0xfffffff00804447c: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff008044480
_n51_wifi_core_code_fffffff008044480:
// 0xfffffff008044480: bl #0xfffffff007c03134
bl __ZN12OSOrderedSet12withCapacityEjPFiPK15OSMetaClassBaseS2_PvES3_
.globl _n51_wifi_core_code_fffffff008044484
_n51_wifi_core_code_fffffff008044484:
// 0xfffffff008044484: str x0, [x19, #0x10]
str x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008044488
_n51_wifi_core_code_fffffff008044488:
// 0xfffffff008044488: cmp x0, #0
cmp x0, #0
.globl _n51_wifi_core_code_fffffff00804448c
_n51_wifi_core_code_fffffff00804448c:
// 0xfffffff00804448c: cset w0, ne
cset w0, ne
.globl _n51_wifi_core_code_fffffff008044490
_n51_wifi_core_code_fffffff008044490:
// 0xfffffff008044490: b #0xfffffff0080444c4
b _n51_wifi_core_code_fffffff0080444c4
.globl _n51_wifi_core_code_fffffff008044494
_n51_wifi_core_code_fffffff008044494:
// 0xfffffff008044494: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008044498
_n51_wifi_core_code_fffffff008044498:
// 0xfffffff008044498: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff00804449c
_n51_wifi_core_code_fffffff00804449c:
// 0xfffffff00804449c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080444a0
_n51_wifi_core_code_fffffff0080444a0:
// 0xfffffff0080444a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080444a4
_n51_wifi_core_code_fffffff0080444a4:
// 0xfffffff0080444a4: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff0080444a8
_n51_wifi_core_code_fffffff0080444a8:
// 0xfffffff0080444a8: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff0080444ac
_n51_wifi_core_code_fffffff0080444ac:
// 0xfffffff0080444ac: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080444b0
_n51_wifi_core_code_fffffff0080444b0:
// 0xfffffff0080444b0: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080444b4
_n51_wifi_core_code_fffffff0080444b4:
// 0xfffffff0080444b4: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080444b8
_n51_wifi_core_code_fffffff0080444b8:
// 0xfffffff0080444b8: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080444bc
_n51_wifi_core_code_fffffff0080444bc:
// 0xfffffff0080444bc: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff0080444c0
_n51_wifi_core_code_fffffff0080444c0:
// 0xfffffff0080444c0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080444c4
_n51_wifi_core_code_fffffff0080444c4:
// 0xfffffff0080444c4: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080444c8
_n51_wifi_core_code_fffffff0080444c8:
// 0xfffffff0080444c8: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080444cc
_n51_wifi_core_code_fffffff0080444cc:
// 0xfffffff0080444cc: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080444d0
_n51_wifi_core_code_fffffff0080444d0:
// 0xfffffff0080444d0: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff0080444d4
_n51_wifi_core_code_fffffff0080444d4:
// 0xfffffff0080444d4: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804d9e8
_n51_wifi_core_code_fffffff00804d9e8:
// 0xfffffff00804d9e8: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00804d9ec
_n51_wifi_core_code_fffffff00804d9ec:
// 0xfffffff00804d9ec: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804d9f0
_n51_wifi_core_code_fffffff00804d9f0:
// 0xfffffff00804d9f0: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00804d9f4
_n51_wifi_core_code_fffffff00804d9f4:
// 0xfffffff00804d9f4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804d9f8
_n51_wifi_core_code_fffffff00804d9f8:
// 0xfffffff00804d9f8: bl #0xfffffff00804dbbc
bl _n51_wifi_core_code_fffffff00804dbbc
.globl _n51_wifi_core_code_fffffff00804d9fc
_n51_wifi_core_code_fffffff00804d9fc:
// 0xfffffff00804d9fc: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00804da00
_n51_wifi_core_code_fffffff00804da00:
// 0xfffffff00804da00: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804da04
_n51_wifi_core_code_fffffff00804da04:
// 0xfffffff00804da04: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804da08
_n51_wifi_core_code_fffffff00804da08:
// 0xfffffff00804da08: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804da0c
_n51_wifi_core_code_fffffff00804da0c:
// 0xfffffff00804da0c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804da10
_n51_wifi_core_code_fffffff00804da10:
// 0xfffffff00804da10: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00804da14
_n51_wifi_core_code_fffffff00804da14:
// 0xfffffff00804da14: br x1
br x1
.globl _n51_wifi_core_code_fffffff00804da18
_n51_wifi_core_code_fffffff00804da18:
// 0xfffffff00804da18: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804da1c
_n51_wifi_core_code_fffffff00804da1c:
// 0xfffffff00804da1c: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804da20
_n51_wifi_core_code_fffffff00804da20:
// 0xfffffff00804da20: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804da24
_n51_wifi_core_code_fffffff00804da24:
// 0xfffffff00804da24: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804da28
_n51_wifi_core_code_fffffff00804da28:
// 0xfffffff00804da28: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00804da2c
_n51_wifi_core_code_fffffff00804da2c:
// 0xfffffff00804da2c: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00804da30
_n51_wifi_core_code_fffffff00804da30:
// 0xfffffff00804da30: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff00804da34
_n51_wifi_core_code_fffffff00804da34:
// 0xfffffff00804da34: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804da38
_n51_wifi_core_code_fffffff00804da38:
// 0xfffffff00804da38: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00804da3c
_n51_wifi_core_code_fffffff00804da3c:
// 0xfffffff00804da3c: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804da40
_n51_wifi_core_code_fffffff00804da40:
// 0xfffffff00804da40: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804da44
_n51_wifi_core_code_fffffff00804da44:
// 0xfffffff00804da44: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804da48
_n51_wifi_core_code_fffffff00804da48:
// 0xfffffff00804da48: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00804da4c
_n51_wifi_core_code_fffffff00804da4c:
// 0xfffffff00804da4c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00804da50
_n51_wifi_core_code_fffffff00804da50:
// 0xfffffff00804da50: cbz x21, #0xfffffff00804db88
cbz x21, _n51_wifi_core_code_fffffff00804db88
.globl _n51_wifi_core_code_fffffff00804da54
_n51_wifi_core_code_fffffff00804da54:
// 0xfffffff00804da54: cbz w8, #0xfffffff00804db88
cbz w8, _n51_wifi_core_code_fffffff00804db88
.globl _n51_wifi_core_code_fffffff00804da58
_n51_wifi_core_code_fffffff00804da58:
// 0xfffffff00804da58: str x21, [x19, #0x10]
str x21, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804da5c
_n51_wifi_core_code_fffffff00804da5c:
// 0xfffffff00804da5c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804da60
_n51_wifi_core_code_fffffff00804da60:
// 0xfffffff00804da60: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00804da64
_n51_wifi_core_code_fffffff00804da64:
// 0xfffffff00804da64: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804da68
_n51_wifi_core_code_fffffff00804da68:
// 0xfffffff00804da68: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804da6c
_n51_wifi_core_code_fffffff00804da6c:
// 0xfffffff00804da6c: ldr x0, [x21, #0x1db0]
ldr x0, [x21, #7632]
.globl _n51_wifi_core_code_fffffff00804da70
_n51_wifi_core_code_fffffff00804da70:
// 0xfffffff00804da70: str x0, [x19, #0x18]
str x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804da74
_n51_wifi_core_code_fffffff00804da74:
// 0xfffffff00804da74: cbz x0, #0xfffffff00804db14
cbz x0, _n51_wifi_core_code_fffffff00804db14
.globl _n51_wifi_core_code_fffffff00804da78
_n51_wifi_core_code_fffffff00804da78:
// 0xfffffff00804da78: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804da7c
_n51_wifi_core_code_fffffff00804da7c:
// 0xfffffff00804da7c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00804da80
_n51_wifi_core_code_fffffff00804da80:
// 0xfffffff00804da80: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804da84
_n51_wifi_core_code_fffffff00804da84:
// 0xfffffff00804da84: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804da88
_n51_wifi_core_code_fffffff00804da88:
// 0xfffffff00804da88: ldr x8, [x8, #0x598]
ldr x8, [x8, #1440]
.globl _n51_wifi_core_code_fffffff00804da8c
_n51_wifi_core_code_fffffff00804da8c:
// 0xfffffff00804da8c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804da90
_n51_wifi_core_code_fffffff00804da90:
// 0xfffffff00804da90: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804da94
_n51_wifi_core_code_fffffff00804da94:
// 0xfffffff00804da94: str x0, [x19, #0x28]
str x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff00804da98
_n51_wifi_core_code_fffffff00804da98:
// 0xfffffff00804da98: cbz x0, #0xfffffff00804db38
cbz x0, _n51_wifi_core_code_fffffff00804db38
.globl _n51_wifi_core_code_fffffff00804da9c
_n51_wifi_core_code_fffffff00804da9c:
// 0xfffffff00804da9c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804daa0
_n51_wifi_core_code_fffffff00804daa0:
// 0xfffffff00804daa0: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00804daa4
_n51_wifi_core_code_fffffff00804daa4:
// 0xfffffff00804daa4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804daa8
_n51_wifi_core_code_fffffff00804daa8:
// 0xfffffff00804daa8: adr x1, #0xfffffff00804dc8c
adrp x1, _n51_wifi_core_code_fffffff00804dc8c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00804dc8c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804daac
_n51_wifi_core_code_fffffff00804daac:
// 0xfffffff00804daac: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804dab0
_n51_wifi_core_code_fffffff00804dab0:
// 0xfffffff00804dab0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804dab4
_n51_wifi_core_code_fffffff00804dab4:
// 0xfffffff00804dab4: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff00804dab8
_n51_wifi_core_code_fffffff00804dab8:
// 0xfffffff00804dab8: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00804dabc
_n51_wifi_core_code_fffffff00804dabc:
// 0xfffffff00804dabc: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff00804dac0
_n51_wifi_core_code_fffffff00804dac0:
// 0xfffffff00804dac0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804dac4
_n51_wifi_core_code_fffffff00804dac4:
// 0xfffffff00804dac4: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff00804dac8
_n51_wifi_core_code_fffffff00804dac8:
// 0xfffffff00804dac8: str x0, [x19, #0x30]
str x0, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00804dacc
_n51_wifi_core_code_fffffff00804dacc:
// 0xfffffff00804dacc: cbz x0, #0xfffffff00804db68
cbz x0, _n51_wifi_core_code_fffffff00804db68
.globl _n51_wifi_core_code_fffffff00804dad0
_n51_wifi_core_code_fffffff00804dad0:
// 0xfffffff00804dad0: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804dad4
_n51_wifi_core_code_fffffff00804dad4:
// 0xfffffff00804dad4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dad8
_n51_wifi_core_code_fffffff00804dad8:
// 0xfffffff00804dad8: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00804dadc
_n51_wifi_core_code_fffffff00804dadc:
// 0xfffffff00804dadc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804dae0
_n51_wifi_core_code_fffffff00804dae0:
// 0xfffffff00804dae0: ldr x1, [x19, #0x30]
ldr x1, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff00804dae4
_n51_wifi_core_code_fffffff00804dae4:
// 0xfffffff00804dae4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804dae8
_n51_wifi_core_code_fffffff00804dae8:
// 0xfffffff00804dae8: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff00804daec
_n51_wifi_core_code_fffffff00804daec:
// 0xfffffff00804daec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804daf0
_n51_wifi_core_code_fffffff00804daf0:
// 0xfffffff00804daf0: mov w8, #0x10
mov w8, #0x10
.globl _n51_wifi_core_code_fffffff00804daf4
_n51_wifi_core_code_fffffff00804daf4:
// 0xfffffff00804daf4: strb w8, [x19, #0x58]
strb w8, [x19, #0x58]
.globl _n51_wifi_core_code_fffffff00804daf8
_n51_wifi_core_code_fffffff00804daf8:
// 0xfffffff00804daf8: str x20, [x19, #0x20]
str x20, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804dafc
_n51_wifi_core_code_fffffff00804dafc:
// 0xfffffff00804dafc: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff00804db00
_n51_wifi_core_code_fffffff00804db00:
// 0xfffffff00804db00: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00804db04
_n51_wifi_core_code_fffffff00804db04:
// 0xfffffff00804db04: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804db08
_n51_wifi_core_code_fffffff00804db08:
// 0xfffffff00804db08: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804db0c
_n51_wifi_core_code_fffffff00804db0c:
// 0xfffffff00804db0c: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00804db10
_n51_wifi_core_code_fffffff00804db10:
// 0xfffffff00804db10: b #0xfffffff00804db88
b _n51_wifi_core_code_fffffff00804db88
.globl _n51_wifi_core_code_fffffff00804db14
_n51_wifi_core_code_fffffff00804db14:
// 0xfffffff00804db14: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00804db18
_n51_wifi_core_code_fffffff00804db18:
// 0xfffffff00804db18: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804db1c
_n51_wifi_core_code_fffffff00804db1c:
// 0xfffffff00804db1c: adrp x9, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804db20
_n51_wifi_core_code_fffffff00804db20:
// 0xfffffff00804db20: add x9, x9, #0x4be
adrp x9, L_n51_core_helpers_string_fffffff0072554be@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0072554be@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804db24
_n51_wifi_core_code_fffffff00804db24:
// 0xfffffff00804db24: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804db28
_n51_wifi_core_code_fffffff00804db28:
// 0xfffffff00804db28: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00804db2c
_n51_wifi_core_code_fffffff00804db2c:
// 0xfffffff00804db2c: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804db30
_n51_wifi_core_code_fffffff00804db30:
// 0xfffffff00804db30: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff00804db34
_n51_wifi_core_code_fffffff00804db34:
// 0xfffffff00804db34: b #0xfffffff00804db7c
b _n51_wifi_core_code_fffffff00804db7c
.globl _n51_wifi_core_code_fffffff00804db38
_n51_wifi_core_code_fffffff00804db38:
// 0xfffffff00804db38: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804db3c
_n51_wifi_core_code_fffffff00804db3c:
// 0xfffffff00804db3c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804db40
_n51_wifi_core_code_fffffff00804db40:
// 0xfffffff00804db40: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804db44
_n51_wifi_core_code_fffffff00804db44:
// 0xfffffff00804db44: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804db48
_n51_wifi_core_code_fffffff00804db48:
// 0xfffffff00804db48: b.lt #0xfffffff00804db7c
b.lt _n51_wifi_core_code_fffffff00804db7c
.globl _n51_wifi_core_code_fffffff00804db4c
_n51_wifi_core_code_fffffff00804db4c:
// 0xfffffff00804db4c: mov w8, #0x72
mov w8, #0x72
.globl _n51_wifi_core_code_fffffff00804db50
_n51_wifi_core_code_fffffff00804db50:
// 0xfffffff00804db50: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00804db54
_n51_wifi_core_code_fffffff00804db54:
// 0xfffffff00804db54: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804db58
_n51_wifi_core_code_fffffff00804db58:
// 0xfffffff00804db58: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804db5c
_n51_wifi_core_code_fffffff00804db5c:
// 0xfffffff00804db5c: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804db60
_n51_wifi_core_code_fffffff00804db60:
// 0xfffffff00804db60: add x1, x1, #0x4d6
adrp x1, L_n51_core_helpers_string_fffffff0072554d6@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072554d6@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804db64
_n51_wifi_core_code_fffffff00804db64:
// 0xfffffff00804db64: b #0xfffffff00804dbb4
b _n51_wifi_core_code_fffffff00804dbb4
.globl _n51_wifi_core_code_fffffff00804db68
_n51_wifi_core_code_fffffff00804db68:
// 0xfffffff00804db68: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804db6c
_n51_wifi_core_code_fffffff00804db6c:
// 0xfffffff00804db6c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804db70
_n51_wifi_core_code_fffffff00804db70:
// 0xfffffff00804db70: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804db74
_n51_wifi_core_code_fffffff00804db74:
// 0xfffffff00804db74: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804db78
_n51_wifi_core_code_fffffff00804db78:
// 0xfffffff00804db78: b.ge #0xfffffff00804db9c
b.ge _n51_wifi_core_code_fffffff00804db9c
.globl _n51_wifi_core_code_fffffff00804db7c
_n51_wifi_core_code_fffffff00804db7c:
// 0xfffffff00804db7c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804db80
_n51_wifi_core_code_fffffff00804db80:
// 0xfffffff00804db80: bl #0xfffffff00804dbbc
bl _n51_wifi_core_code_fffffff00804dbbc
.globl _n51_wifi_core_code_fffffff00804db84
_n51_wifi_core_code_fffffff00804db84:
// 0xfffffff00804db84: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00804db88
_n51_wifi_core_code_fffffff00804db88:
// 0xfffffff00804db88: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804db8c
_n51_wifi_core_code_fffffff00804db8c:
// 0xfffffff00804db8c: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804db90
_n51_wifi_core_code_fffffff00804db90:
// 0xfffffff00804db90: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804db94
_n51_wifi_core_code_fffffff00804db94:
// 0xfffffff00804db94: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804db98
_n51_wifi_core_code_fffffff00804db98:
// 0xfffffff00804db98: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804db9c
_n51_wifi_core_code_fffffff00804db9c:
// 0xfffffff00804db9c: mov w8, #0x7c
mov w8, #0x7c
.globl _n51_wifi_core_code_fffffff00804dba0
_n51_wifi_core_code_fffffff00804dba0:
// 0xfffffff00804dba0: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00804dba4
_n51_wifi_core_code_fffffff00804dba4:
// 0xfffffff00804dba4: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804dba8
_n51_wifi_core_code_fffffff00804dba8:
// 0xfffffff00804dba8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804dbac
_n51_wifi_core_code_fffffff00804dbac:
// 0xfffffff00804dbac: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804dbb0
_n51_wifi_core_code_fffffff00804dbb0:
// 0xfffffff00804dbb0: add x1, x1, #0x4f9
adrp x1, L_n51_core_helpers_string_fffffff0072554f9@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072554f9@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804dbb4
_n51_wifi_core_code_fffffff00804dbb4:
// 0xfffffff00804dbb4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804dbb8
_n51_wifi_core_code_fffffff00804dbb8:
// 0xfffffff00804dbb8: b #0xfffffff00804db7c
b _n51_wifi_core_code_fffffff00804db7c
.globl _n51_wifi_core_code_fffffff00804eddc
_n51_wifi_core_code_fffffff00804eddc:
// 0xfffffff00804eddc: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00804ede0
_n51_wifi_core_code_fffffff00804ede0:
// 0xfffffff00804ede0: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804ede4
_n51_wifi_core_code_fffffff00804ede4:
// 0xfffffff00804ede4: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00804ede8
_n51_wifi_core_code_fffffff00804ede8:
// 0xfffffff00804ede8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804edec
_n51_wifi_core_code_fffffff00804edec:
// 0xfffffff00804edec: bl #0xfffffff008050350
bl _n51_wifi_core_code_fffffff008050350
.globl _n51_wifi_core_code_fffffff00804edf0
_n51_wifi_core_code_fffffff00804edf0:
// 0xfffffff00804edf0: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00804edf4
_n51_wifi_core_code_fffffff00804edf4:
// 0xfffffff00804edf4: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804edf8
_n51_wifi_core_code_fffffff00804edf8:
// 0xfffffff00804edf8: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804edfc
_n51_wifi_core_code_fffffff00804edfc:
// 0xfffffff00804edfc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804ee00
_n51_wifi_core_code_fffffff00804ee00:
// 0xfffffff00804ee00: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804ee04
_n51_wifi_core_code_fffffff00804ee04:
// 0xfffffff00804ee04: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00804ee08
_n51_wifi_core_code_fffffff00804ee08:
// 0xfffffff00804ee08: br x1
br x1
.globl _n51_wifi_core_code_fffffff00804ee0c
_n51_wifi_core_code_fffffff00804ee0c:
// 0xfffffff00804ee0c: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804ee10
_n51_wifi_core_code_fffffff00804ee10:
// 0xfffffff00804ee10: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804ee14
_n51_wifi_core_code_fffffff00804ee14:
// 0xfffffff00804ee14: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804ee18
_n51_wifi_core_code_fffffff00804ee18:
// 0xfffffff00804ee18: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804ee1c
_n51_wifi_core_code_fffffff00804ee1c:
// 0xfffffff00804ee1c: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00804ee20
_n51_wifi_core_code_fffffff00804ee20:
// 0xfffffff00804ee20: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00804ee24
_n51_wifi_core_code_fffffff00804ee24:
// 0xfffffff00804ee24: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff00804ee28
_n51_wifi_core_code_fffffff00804ee28:
// 0xfffffff00804ee28: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00804ee2c
_n51_wifi_core_code_fffffff00804ee2c:
// 0xfffffff00804ee2c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00804ee30
_n51_wifi_core_code_fffffff00804ee30:
// 0xfffffff00804ee30: nop 
nop 
.globl _n51_wifi_core_code_fffffff00804ee34
_n51_wifi_core_code_fffffff00804ee34:
// 0xfffffff00804ee34: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00804ee38
_n51_wifi_core_code_fffffff00804ee38:
// 0xfffffff00804ee38: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804ee3c
_n51_wifi_core_code_fffffff00804ee3c:
// 0xfffffff00804ee3c: cbz w0, #0xfffffff00804ef20
cbz w0, _n51_wifi_core_code_fffffff00804ef20
.globl _n51_wifi_core_code_fffffff00804ee40
_n51_wifi_core_code_fffffff00804ee40:
// 0xfffffff00804ee40: str x21, [x19, #0x10]
str x21, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00804ee44
_n51_wifi_core_code_fffffff00804ee44:
// 0xfffffff00804ee44: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00804ee48
_n51_wifi_core_code_fffffff00804ee48:
// 0xfffffff00804ee48: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00804ee4c
_n51_wifi_core_code_fffffff00804ee4c:
// 0xfffffff00804ee4c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00804ee50
_n51_wifi_core_code_fffffff00804ee50:
// 0xfffffff00804ee50: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804ee54
_n51_wifi_core_code_fffffff00804ee54:
// 0xfffffff00804ee54: ldr x0, [x21, #0x1db0]
ldr x0, [x21, #7632]
.globl _n51_wifi_core_code_fffffff00804ee58
_n51_wifi_core_code_fffffff00804ee58:
// 0xfffffff00804ee58: str x0, [x19, #0x20]
str x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804ee5c
_n51_wifi_core_code_fffffff00804ee5c:
// 0xfffffff00804ee5c: cbz x0, #0xfffffff00804eed8
cbz x0, _n51_wifi_core_code_fffffff00804eed8
.globl _n51_wifi_core_code_fffffff00804ee60
_n51_wifi_core_code_fffffff00804ee60:
// 0xfffffff00804ee60: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804ee64
_n51_wifi_core_code_fffffff00804ee64:
// 0xfffffff00804ee64: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00804ee68
_n51_wifi_core_code_fffffff00804ee68:
// 0xfffffff00804ee68: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804ee6c
_n51_wifi_core_code_fffffff00804ee6c:
// 0xfffffff00804ee6c: ldr x0, [x21, #0xa28]
ldr x0, [x21, #2632]
.globl _n51_wifi_core_code_fffffff00804ee70
_n51_wifi_core_code_fffffff00804ee70:
// 0xfffffff00804ee70: str x0, [x19, #0x28]
str x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff00804ee74
_n51_wifi_core_code_fffffff00804ee74:
// 0xfffffff00804ee74: cbz x0, #0xfffffff00804ef08
cbz x0, _n51_wifi_core_code_fffffff00804ef08
.globl _n51_wifi_core_code_fffffff00804ee78
_n51_wifi_core_code_fffffff00804ee78:
// 0xfffffff00804ee78: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804ee7c
_n51_wifi_core_code_fffffff00804ee7c:
// 0xfffffff00804ee7c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00804ee80
_n51_wifi_core_code_fffffff00804ee80:
// 0xfffffff00804ee80: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804ee84
_n51_wifi_core_code_fffffff00804ee84:
// 0xfffffff00804ee84: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804ee88
_n51_wifi_core_code_fffffff00804ee88:
// 0xfffffff00804ee88: bl #0xfffffff00804ef54
bl _n51_wifi_core_code_fffffff00804ef54
.globl _n51_wifi_core_code_fffffff00804ee8c
_n51_wifi_core_code_fffffff00804ee8c:
// 0xfffffff00804ee8c: cbz x20, #0xfffffff00804ef1c
cbz x20, _n51_wifi_core_code_fffffff00804ef1c
.globl _n51_wifi_core_code_fffffff00804ee90
_n51_wifi_core_code_fffffff00804ee90:
// 0xfffffff00804ee90: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804ee94
_n51_wifi_core_code_fffffff00804ee94:
// 0xfffffff00804ee94: cmp x0, x20
cmp x0, x20
.globl _n51_wifi_core_code_fffffff00804ee98
_n51_wifi_core_code_fffffff00804ee98:
// 0xfffffff00804ee98: b.eq #0xfffffff00804eec8
b.eq _n51_wifi_core_code_fffffff00804eec8
.globl _n51_wifi_core_code_fffffff00804ee9c
_n51_wifi_core_code_fffffff00804ee9c:
// 0xfffffff00804ee9c: cbz x0, #0xfffffff00804eeac
cbz x0, _n51_wifi_core_code_fffffff00804eeac
.globl _n51_wifi_core_code_fffffff00804eea0
_n51_wifi_core_code_fffffff00804eea0:
// 0xfffffff00804eea0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00804eea4
_n51_wifi_core_code_fffffff00804eea4:
// 0xfffffff00804eea4: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff00804eea8
_n51_wifi_core_code_fffffff00804eea8:
// 0xfffffff00804eea8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804eeac
_n51_wifi_core_code_fffffff00804eeac:
// 0xfffffff00804eeac: str x20, [x19, #0x18]
str x20, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00804eeb0
_n51_wifi_core_code_fffffff00804eeb0:
// 0xfffffff00804eeb0: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff00804eeb4
_n51_wifi_core_code_fffffff00804eeb4:
// 0xfffffff00804eeb4: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff00804eeb8
_n51_wifi_core_code_fffffff00804eeb8:
// 0xfffffff00804eeb8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00804eebc
_n51_wifi_core_code_fffffff00804eebc:
// 0xfffffff00804eebc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804eec0
_n51_wifi_core_code_fffffff00804eec0:
// 0xfffffff00804eec0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804eec4
_n51_wifi_core_code_fffffff00804eec4:
// 0xfffffff00804eec4: bl #0xfffffff00804eff0
bl _n51_wifi_core_code_fffffff00804eff0
.globl _n51_wifi_core_code_fffffff00804eec8
_n51_wifi_core_code_fffffff00804eec8:
// 0xfffffff00804eec8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804eecc
_n51_wifi_core_code_fffffff00804eecc:
// 0xfffffff00804eecc: bl #0xfffffff00804ff98
bl _n51_wifi_core_code_fffffff00804ff98
.globl _n51_wifi_core_code_fffffff00804eed0
_n51_wifi_core_code_fffffff00804eed0:
// 0xfffffff00804eed0: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00804eed4
_n51_wifi_core_code_fffffff00804eed4:
// 0xfffffff00804eed4: b #0xfffffff00804ef20
b _n51_wifi_core_code_fffffff00804ef20
.globl _n51_wifi_core_code_fffffff00804eed8
_n51_wifi_core_code_fffffff00804eed8:
// 0xfffffff00804eed8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00804eedc
_n51_wifi_core_code_fffffff00804eedc:
// 0xfffffff00804eedc: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff00804eee0
_n51_wifi_core_code_fffffff00804eee0:
// 0xfffffff00804eee0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00804eee4
_n51_wifi_core_code_fffffff00804eee4:
// 0xfffffff00804eee4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00804eee8
_n51_wifi_core_code_fffffff00804eee8:
// 0xfffffff00804eee8: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff00804eeec
_n51_wifi_core_code_fffffff00804eeec:
// 0xfffffff00804eeec: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00804eef0
_n51_wifi_core_code_fffffff00804eef0:
// 0xfffffff00804eef0: add x8, x8, #0x888
adrp x8, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804eef4
_n51_wifi_core_code_fffffff00804eef4:
// 0xfffffff00804eef4: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804eef8
_n51_wifi_core_code_fffffff00804eef8:
// 0xfffffff00804eef8: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00804eefc
_n51_wifi_core_code_fffffff00804eefc:
// 0xfffffff00804eefc: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ef00
_n51_wifi_core_code_fffffff00804ef00:
// 0xfffffff00804ef00: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff00804ef04
_n51_wifi_core_code_fffffff00804ef04:
// 0xfffffff00804ef04: b #0xfffffff00804ef1c
b _n51_wifi_core_code_fffffff00804ef1c
.globl _n51_wifi_core_code_fffffff00804ef08
_n51_wifi_core_code_fffffff00804ef08:
// 0xfffffff00804ef08: ldr x0, [x19, #0x20]
ldr x0, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff00804ef0c
_n51_wifi_core_code_fffffff00804ef0c:
// 0xfffffff00804ef0c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00804ef10
_n51_wifi_core_code_fffffff00804ef10:
// 0xfffffff00804ef10: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00804ef14
_n51_wifi_core_code_fffffff00804ef14:
// 0xfffffff00804ef14: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00804ef18
_n51_wifi_core_code_fffffff00804ef18:
// 0xfffffff00804ef18: b.ge #0xfffffff00804ef34
b.ge _n51_wifi_core_code_fffffff00804ef34
.globl _n51_wifi_core_code_fffffff00804ef1c
_n51_wifi_core_code_fffffff00804ef1c:
// 0xfffffff00804ef1c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00804ef20
_n51_wifi_core_code_fffffff00804ef20:
// 0xfffffff00804ef20: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00804ef24
_n51_wifi_core_code_fffffff00804ef24:
// 0xfffffff00804ef24: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00804ef28
_n51_wifi_core_code_fffffff00804ef28:
// 0xfffffff00804ef28: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00804ef2c
_n51_wifi_core_code_fffffff00804ef2c:
// 0xfffffff00804ef2c: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff00804ef30
_n51_wifi_core_code_fffffff00804ef30:
// 0xfffffff00804ef30: ret 
ret 
.globl _n51_wifi_core_code_fffffff00804ef34
_n51_wifi_core_code_fffffff00804ef34:
// 0xfffffff00804ef34: mov w8, #0xb5
mov w8, #0xb5
.globl _n51_wifi_core_code_fffffff00804ef38
_n51_wifi_core_code_fffffff00804ef38:
// 0xfffffff00804ef38: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff00804ef3c
_n51_wifi_core_code_fffffff00804ef3c:
// 0xfffffff00804ef3c: add x9, x9, #0x888
adrp x9, L_n51_core_helpers_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ef40
_n51_wifi_core_code_fffffff00804ef40:
// 0xfffffff00804ef40: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00804ef44
_n51_wifi_core_code_fffffff00804ef44:
// 0xfffffff00804ef44: adrp x1, #0xfffffff007255000
nop
.globl _n51_wifi_core_code_fffffff00804ef48
_n51_wifi_core_code_fffffff00804ef48:
// 0xfffffff00804ef48: add x1, x1, #0x5b8
adrp x1, L_n51_core_helpers_string_fffffff0072555b8@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff0072555b8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00804ef4c
_n51_wifi_core_code_fffffff00804ef4c:
// 0xfffffff00804ef4c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00804ef50
_n51_wifi_core_code_fffffff00804ef50:
// 0xfffffff00804ef50: b #0xfffffff00804ef1c
b _n51_wifi_core_code_fffffff00804ef1c
.globl _n51_wifi_core_code_fffffff0080537ac
_n51_wifi_core_code_fffffff0080537ac:
// 0xfffffff0080537ac: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080537b0
_n51_wifi_core_code_fffffff0080537b0:
// 0xfffffff0080537b0: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080537b4
_n51_wifi_core_code_fffffff0080537b4:
// 0xfffffff0080537b4: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080537b8
_n51_wifi_core_code_fffffff0080537b8:
// 0xfffffff0080537b8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080537bc
_n51_wifi_core_code_fffffff0080537bc:
// 0xfffffff0080537bc: ldr x0, [x0, #0x20]
ldr x0, [x0, #0x20]
.globl _n51_wifi_core_code_fffffff0080537c0
_n51_wifi_core_code_fffffff0080537c0:
// 0xfffffff0080537c0: cbz x0, #0xfffffff0080537d0
cbz x0, _n51_wifi_core_code_fffffff0080537d0
.globl _n51_wifi_core_code_fffffff0080537c4
_n51_wifi_core_code_fffffff0080537c4:
// 0xfffffff0080537c4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080537c8
_n51_wifi_core_code_fffffff0080537c8:
// 0xfffffff0080537c8: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff0080537cc
_n51_wifi_core_code_fffffff0080537cc:
// 0xfffffff0080537cc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080537d0
_n51_wifi_core_code_fffffff0080537d0:
// 0xfffffff0080537d0: str xzr, [x19, #0x20]
str xzr, [x19, #0x20]
.globl _n51_wifi_core_code_fffffff0080537d4
_n51_wifi_core_code_fffffff0080537d4:
// 0xfffffff0080537d4: ldr x0, [x19, #0x28]
ldr x0, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff0080537d8
_n51_wifi_core_code_fffffff0080537d8:
// 0xfffffff0080537d8: cbz x0, #0xfffffff0080537e8
cbz x0, _n51_wifi_core_code_fffffff0080537e8
.globl _n51_wifi_core_code_fffffff0080537dc
_n51_wifi_core_code_fffffff0080537dc:
// 0xfffffff0080537dc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080537e0
_n51_wifi_core_code_fffffff0080537e0:
// 0xfffffff0080537e0: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff0080537e4
_n51_wifi_core_code_fffffff0080537e4:
// 0xfffffff0080537e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080537e8
_n51_wifi_core_code_fffffff0080537e8:
// 0xfffffff0080537e8: str xzr, [x19, #0x28]
str xzr, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff0080537ec
_n51_wifi_core_code_fffffff0080537ec:
// 0xfffffff0080537ec: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff0080537f0
_n51_wifi_core_code_fffffff0080537f0:
// 0xfffffff0080537f0: cbz x0, #0xfffffff008053800
cbz x0, _n51_wifi_core_code_fffffff008053800
.globl _n51_wifi_core_code_fffffff0080537f4
_n51_wifi_core_code_fffffff0080537f4:
// 0xfffffff0080537f4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080537f8
_n51_wifi_core_code_fffffff0080537f8:
// 0xfffffff0080537f8: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff0080537fc
_n51_wifi_core_code_fffffff0080537fc:
// 0xfffffff0080537fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008053800
_n51_wifi_core_code_fffffff008053800:
// 0xfffffff008053800: str xzr, [x19, #0x18]
str xzr, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008053804
_n51_wifi_core_code_fffffff008053804:
// 0xfffffff008053804: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008053808
_n51_wifi_core_code_fffffff008053808:
// 0xfffffff008053808: cbz x0, #0xfffffff008053818
cbz x0, _n51_wifi_core_code_fffffff008053818
.globl _n51_wifi_core_code_fffffff00805380c
_n51_wifi_core_code_fffffff00805380c:
// 0xfffffff00805380c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008053810
_n51_wifi_core_code_fffffff008053810:
// 0xfffffff008053810: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008053814
_n51_wifi_core_code_fffffff008053814:
// 0xfffffff008053814: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008053818
_n51_wifi_core_code_fffffff008053818:
// 0xfffffff008053818: str xzr, [x19, #0x10]
str xzr, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00805381c
_n51_wifi_core_code_fffffff00805381c:
// 0xfffffff00805381c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008053820
_n51_wifi_core_code_fffffff008053820:
// 0xfffffff008053820: nop 
nop 
.globl _n51_wifi_core_code_fffffff008053824
_n51_wifi_core_code_fffffff008053824:
// 0xfffffff008053824: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008053828
_n51_wifi_core_code_fffffff008053828:
// 0xfffffff008053828: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00805382c
_n51_wifi_core_code_fffffff00805382c:
// 0xfffffff00805382c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053830
_n51_wifi_core_code_fffffff008053830:
// 0xfffffff008053830: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008053834
_n51_wifi_core_code_fffffff008053834:
// 0xfffffff008053834: br x1
br x1
.globl _n51_wifi_core_code_fffffff008053838
_n51_wifi_core_code_fffffff008053838:
// 0xfffffff008053838: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff00805383c
_n51_wifi_core_code_fffffff00805383c:
// 0xfffffff00805383c: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008053840
_n51_wifi_core_code_fffffff008053840:
// 0xfffffff008053840: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008053844
_n51_wifi_core_code_fffffff008053844:
// 0xfffffff008053844: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008053848
_n51_wifi_core_code_fffffff008053848:
// 0xfffffff008053848: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff00805384c
_n51_wifi_core_code_fffffff00805384c:
// 0xfffffff00805384c: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff008053850
_n51_wifi_core_code_fffffff008053850:
// 0xfffffff008053850: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff008053854
_n51_wifi_core_code_fffffff008053854:
// 0xfffffff008053854: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008053858
_n51_wifi_core_code_fffffff008053858:
// 0xfffffff008053858: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00805385c
_n51_wifi_core_code_fffffff00805385c:
// 0xfffffff00805385c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008053860
_n51_wifi_core_code_fffffff008053860:
// 0xfffffff008053860: nop 
nop 
.globl _n51_wifi_core_code_fffffff008053864
_n51_wifi_core_code_fffffff008053864:
// 0xfffffff008053864: ldr x8, [x8, #0x2d0]
adrp x8, __ZN8OSObject4initEv@GOTPAGE
ldr x8, [x8, __ZN8OSObject4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008053868
_n51_wifi_core_code_fffffff008053868:
// 0xfffffff008053868: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00805386c
_n51_wifi_core_code_fffffff00805386c:
// 0xfffffff00805386c: cbz w0, #0xfffffff008053920
cbz w0, _n51_wifi_core_code_fffffff008053920
.globl _n51_wifi_core_code_fffffff008053870
_n51_wifi_core_code_fffffff008053870:
// 0xfffffff008053870: str x22, [x19, #0x18]
str x22, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008053874
_n51_wifi_core_code_fffffff008053874:
// 0xfffffff008053874: cbz x22, #0xfffffff0080538d8
cbz x22, _n51_wifi_core_code_fffffff0080538d8
.globl _n51_wifi_core_code_fffffff008053878
_n51_wifi_core_code_fffffff008053878:
// 0xfffffff008053878: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff00805387c
_n51_wifi_core_code_fffffff00805387c:
// 0xfffffff00805387c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff008053880
_n51_wifi_core_code_fffffff008053880:
// 0xfffffff008053880: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008053884
_n51_wifi_core_code_fffffff008053884:
// 0xfffffff008053884: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008053888
_n51_wifi_core_code_fffffff008053888:
// 0xfffffff008053888: str x21, [x19, #0x10]
str x21, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00805388c
_n51_wifi_core_code_fffffff00805388c:
// 0xfffffff00805388c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008053890
_n51_wifi_core_code_fffffff008053890:
// 0xfffffff008053890: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff008053894
_n51_wifi_core_code_fffffff008053894:
// 0xfffffff008053894: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008053898
_n51_wifi_core_code_fffffff008053898:
// 0xfffffff008053898: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00805389c
_n51_wifi_core_code_fffffff00805389c:
// 0xfffffff00805389c: ldr x21, [x19, #0x18]
ldr x21, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff0080538a0
_n51_wifi_core_code_fffffff0080538a0:
// 0xfffffff0080538a0: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff0080538a4
_n51_wifi_core_code_fffffff0080538a4:
// 0xfffffff0080538a4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080538a8
_n51_wifi_core_code_fffffff0080538a8:
// 0xfffffff0080538a8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080538ac
_n51_wifi_core_code_fffffff0080538ac:
// 0xfffffff0080538ac: b.ge #0xfffffff008053934
b.ge _n51_wifi_core_code_fffffff008053934
.globl _n51_wifi_core_code_fffffff0080538b0
_n51_wifi_core_code_fffffff0080538b0:
// 0xfffffff0080538b0: str x20, [x19, #0x28]
str x20, [x19, #0x28]
.globl _n51_wifi_core_code_fffffff0080538b4
_n51_wifi_core_code_fffffff0080538b4:
// 0xfffffff0080538b4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff0080538b8
_n51_wifi_core_code_fffffff0080538b8:
// 0xfffffff0080538b8: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff0080538bc
_n51_wifi_core_code_fffffff0080538bc:
// 0xfffffff0080538bc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080538c0
_n51_wifi_core_code_fffffff0080538c0:
// 0xfffffff0080538c0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080538c4
_n51_wifi_core_code_fffffff0080538c4:
// 0xfffffff0080538c4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080538c8
_n51_wifi_core_code_fffffff0080538c8:
// 0xfffffff0080538c8: bl #0xfffffff00805399c
bl _n51_wifi_core_code_fffffff00805399c
.globl _n51_wifi_core_code_fffffff0080538cc
_n51_wifi_core_code_fffffff0080538cc:
// 0xfffffff0080538cc: tbz w0, #0, #0xfffffff008053908
tbz w0, #0, _n51_wifi_core_code_fffffff008053908
.globl _n51_wifi_core_code_fffffff0080538d0
_n51_wifi_core_code_fffffff0080538d0:
// 0xfffffff0080538d0: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff0080538d4
_n51_wifi_core_code_fffffff0080538d4:
// 0xfffffff0080538d4: b #0xfffffff008053920
b _n51_wifi_core_code_fffffff008053920
.globl _n51_wifi_core_code_fffffff0080538d8
_n51_wifi_core_code_fffffff0080538d8:
// 0xfffffff0080538d8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080538dc
_n51_wifi_core_code_fffffff0080538dc:
// 0xfffffff0080538dc: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff0080538e0
_n51_wifi_core_code_fffffff0080538e0:
// 0xfffffff0080538e0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080538e4
_n51_wifi_core_code_fffffff0080538e4:
// 0xfffffff0080538e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080538e8
_n51_wifi_core_code_fffffff0080538e8:
// 0xfffffff0080538e8: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff0080538ec
_n51_wifi_core_code_fffffff0080538ec:
// 0xfffffff0080538ec: adrp x8, #0xfffffff007256000
nop
.globl _n51_wifi_core_code_fffffff0080538f0
_n51_wifi_core_code_fffffff0080538f0:
// 0xfffffff0080538f0: add x8, x8, #0xde1
adrp x8, L_n51_core_helpers_string_fffffff007256de1@PAGE
add x8, x8, L_n51_core_helpers_string_fffffff007256de1@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080538f4
_n51_wifi_core_code_fffffff0080538f4:
// 0xfffffff0080538f4: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080538f8
_n51_wifi_core_code_fffffff0080538f8:
// 0xfffffff0080538f8: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080538fc
_n51_wifi_core_code_fffffff0080538fc:
// 0xfffffff0080538fc: add x0, x0, #0xa50
adrp x0, L_n51_core_helpers_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_core_helpers_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff008053900
_n51_wifi_core_code_fffffff008053900:
// 0xfffffff008053900: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff008053904
_n51_wifi_core_code_fffffff008053904:
// 0xfffffff008053904: b #0xfffffff00805391c
b _n51_wifi_core_code_fffffff00805391c
.globl _n51_wifi_core_code_fffffff008053908
_n51_wifi_core_code_fffffff008053908:
// 0xfffffff008053908: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00805390c
_n51_wifi_core_code_fffffff00805390c:
// 0xfffffff00805390c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008053910
_n51_wifi_core_code_fffffff008053910:
// 0xfffffff008053910: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008053914
_n51_wifi_core_code_fffffff008053914:
// 0xfffffff008053914: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008053918
_n51_wifi_core_code_fffffff008053918:
// 0xfffffff008053918: b.ge #0xfffffff00805397c
b.ge _n51_wifi_core_code_fffffff00805397c
.globl _n51_wifi_core_code_fffffff00805391c
_n51_wifi_core_code_fffffff00805391c:
// 0xfffffff00805391c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008053920
_n51_wifi_core_code_fffffff008053920:
// 0xfffffff008053920: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008053924
_n51_wifi_core_code_fffffff008053924:
// 0xfffffff008053924: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008053928
_n51_wifi_core_code_fffffff008053928:
// 0xfffffff008053928: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00805392c
_n51_wifi_core_code_fffffff00805392c:
// 0xfffffff00805392c: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008053930
_n51_wifi_core_code_fffffff008053930:
// 0xfffffff008053930: ret 
ret 
.globl _n51_wifi_core_code_fffffff008053934
_n51_wifi_core_code_fffffff008053934:
// 0xfffffff008053934: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008053938
_n51_wifi_core_code_fffffff008053938:
// 0xfffffff008053938: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff00805393c
_n51_wifi_core_code_fffffff00805393c:
// 0xfffffff00805393c: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008053940
_n51_wifi_core_code_fffffff008053940:
// 0xfffffff008053940: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008053944
_n51_wifi_core_code_fffffff008053944:
// 0xfffffff008053944: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008053948
_n51_wifi_core_code_fffffff008053948:
// 0xfffffff008053948: ldr x8, [x8, #0x1e0]
ldr x8, [x8, #488]
.globl _n51_wifi_core_code_fffffff00805394c
_n51_wifi_core_code_fffffff00805394c:
// 0xfffffff00805394c: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff008053950
_n51_wifi_core_code_fffffff008053950:
// 0xfffffff008053950: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008053954
_n51_wifi_core_code_fffffff008053954:
// 0xfffffff008053954: stp x22, x0, [sp, #0x10]
stp x22, x0, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008053958
_n51_wifi_core_code_fffffff008053958:
// 0xfffffff008053958: mov w8, #0x55
mov w8, #0x55
.globl _n51_wifi_core_code_fffffff00805395c
_n51_wifi_core_code_fffffff00805395c:
// 0xfffffff00805395c: adrp x9, #0xfffffff007256000
nop
.globl _n51_wifi_core_code_fffffff008053960
_n51_wifi_core_code_fffffff008053960:
// 0xfffffff008053960: add x9, x9, #0xde1
adrp x9, L_n51_core_helpers_string_fffffff007256de1@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff007256de1@PAGEOFF
.globl _n51_wifi_core_code_fffffff008053964
_n51_wifi_core_code_fffffff008053964:
// 0xfffffff008053964: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008053968
_n51_wifi_core_code_fffffff008053968:
// 0xfffffff008053968: adrp x1, #0xfffffff007256000
nop
.globl _n51_wifi_core_code_fffffff00805396c
_n51_wifi_core_code_fffffff00805396c:
// 0xfffffff00805396c: add x1, x1, #0xdfb
adrp x1, L_n51_core_helpers_string_fffffff007256dfb@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff007256dfb@PAGEOFF
.globl _n51_wifi_core_code_fffffff008053970
_n51_wifi_core_code_fffffff008053970:
// 0xfffffff008053970: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008053974
_n51_wifi_core_code_fffffff008053974:
// 0xfffffff008053974: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008053978
_n51_wifi_core_code_fffffff008053978:
// 0xfffffff008053978: b #0xfffffff0080538b0
b _n51_wifi_core_code_fffffff0080538b0
.globl _n51_wifi_core_code_fffffff00805397c
_n51_wifi_core_code_fffffff00805397c:
// 0xfffffff00805397c: mov w8, #0x5c
mov w8, #0x5c
.globl _n51_wifi_core_code_fffffff008053980
_n51_wifi_core_code_fffffff008053980:
// 0xfffffff008053980: adrp x9, #0xfffffff007256000
nop
.globl _n51_wifi_core_code_fffffff008053984
_n51_wifi_core_code_fffffff008053984:
// 0xfffffff008053984: add x9, x9, #0xde1
adrp x9, L_n51_core_helpers_string_fffffff007256de1@PAGE
add x9, x9, L_n51_core_helpers_string_fffffff007256de1@PAGEOFF
.globl _n51_wifi_core_code_fffffff008053988
_n51_wifi_core_code_fffffff008053988:
// 0xfffffff008053988: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00805398c
_n51_wifi_core_code_fffffff00805398c:
// 0xfffffff00805398c: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008053990
_n51_wifi_core_code_fffffff008053990:
// 0xfffffff008053990: add x1, x1, #0xce3
adrp x1, L_n51_core_helpers_string_fffffff00725fce3@PAGE
add x1, x1, L_n51_core_helpers_string_fffffff00725fce3@PAGEOFF
.globl _n51_wifi_core_code_fffffff008053994
_n51_wifi_core_code_fffffff008053994:
// 0xfffffff008053994: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008053998
_n51_wifi_core_code_fffffff008053998:
// 0xfffffff008053998: b #0xfffffff00805391c
b _n51_wifi_core_code_fffffff00805391c
.globl _n51_wifi_core_code_fffffff008063548
_n51_wifi_core_code_fffffff008063548:
// 0xfffffff008063548: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00806354c
_n51_wifi_core_code_fffffff00806354c:
// 0xfffffff00806354c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008063550
_n51_wifi_core_code_fffffff008063550:
// 0xfffffff008063550: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008063554
_n51_wifi_core_code_fffffff008063554:
// 0xfffffff008063554: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008063558
_n51_wifi_core_code_fffffff008063558:
// 0xfffffff008063558: ldr x0, [x0, #0x30]
ldr x0, [x0, #0x30]
.globl _n51_wifi_core_code_fffffff00806355c
_n51_wifi_core_code_fffffff00806355c:
// 0xfffffff00806355c: cbz x0, #0xfffffff00806356c
cbz x0, _n51_wifi_core_code_fffffff00806356c
.globl _n51_wifi_core_code_fffffff008063560
_n51_wifi_core_code_fffffff008063560:
// 0xfffffff008063560: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008063564
_n51_wifi_core_code_fffffff008063564:
// 0xfffffff008063564: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008063568
_n51_wifi_core_code_fffffff008063568:
// 0xfffffff008063568: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806356c
_n51_wifi_core_code_fffffff00806356c:
// 0xfffffff00806356c: str xzr, [x19, #0x30]
str xzr, [x19, #0x30]
.globl _n51_wifi_core_code_fffffff008063570
_n51_wifi_core_code_fffffff008063570:
// 0xfffffff008063570: ldr x0, [x19, #0x38]
ldr x0, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008063574
_n51_wifi_core_code_fffffff008063574:
// 0xfffffff008063574: cbz x0, #0xfffffff008063584
cbz x0, _n51_wifi_core_code_fffffff008063584
.globl _n51_wifi_core_code_fffffff008063578
_n51_wifi_core_code_fffffff008063578:
// 0xfffffff008063578: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00806357c
_n51_wifi_core_code_fffffff00806357c:
// 0xfffffff00806357c: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008063580
_n51_wifi_core_code_fffffff008063580:
// 0xfffffff008063580: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008063584
_n51_wifi_core_code_fffffff008063584:
// 0xfffffff008063584: str xzr, [x19, #0x38]
str xzr, [x19, #0x38]
.globl _n51_wifi_core_code_fffffff008063588
_n51_wifi_core_code_fffffff008063588:
// 0xfffffff008063588: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff00806358c
_n51_wifi_core_code_fffffff00806358c:
// 0xfffffff00806358c: cbz x0, #0xfffffff00806359c
cbz x0, _n51_wifi_core_code_fffffff00806359c
.globl _n51_wifi_core_code_fffffff008063590
_n51_wifi_core_code_fffffff008063590:
// 0xfffffff008063590: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008063594
_n51_wifi_core_code_fffffff008063594:
// 0xfffffff008063594: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008063598
_n51_wifi_core_code_fffffff008063598:
// 0xfffffff008063598: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806359c
_n51_wifi_core_code_fffffff00806359c:
// 0xfffffff00806359c: str xzr, [x19, #0x18]
str xzr, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff0080635a0
_n51_wifi_core_code_fffffff0080635a0:
// 0xfffffff0080635a0: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff0080635a4
_n51_wifi_core_code_fffffff0080635a4:
// 0xfffffff0080635a4: cbz x0, #0xfffffff0080635b4
cbz x0, _n51_wifi_core_code_fffffff0080635b4
.globl _n51_wifi_core_code_fffffff0080635a8
_n51_wifi_core_code_fffffff0080635a8:
// 0xfffffff0080635a8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080635ac
_n51_wifi_core_code_fffffff0080635ac:
// 0xfffffff0080635ac: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff0080635b0
_n51_wifi_core_code_fffffff0080635b0:
// 0xfffffff0080635b0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080635b4
_n51_wifi_core_code_fffffff0080635b4:
// 0xfffffff0080635b4: str xzr, [x19, #0x10]
str xzr, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff0080635b8
_n51_wifi_core_code_fffffff0080635b8:
// 0xfffffff0080635b8: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff0080635bc
_n51_wifi_core_code_fffffff0080635bc:
// 0xfffffff0080635bc: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080635c0
_n51_wifi_core_code_fffffff0080635c0:
// 0xfffffff0080635c0: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080635c4
_n51_wifi_core_code_fffffff0080635c4:
// 0xfffffff0080635c4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080635c8
_n51_wifi_core_code_fffffff0080635c8:
// 0xfffffff0080635c8: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080635cc
_n51_wifi_core_code_fffffff0080635cc:
// 0xfffffff0080635cc: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080635d0
_n51_wifi_core_code_fffffff0080635d0:
// 0xfffffff0080635d0: br x1
br x1
.globl _n51_wifi_core_code_fffffff00806ef5c
_n51_wifi_core_code_fffffff00806ef5c:
// 0xfffffff00806ef5c: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00806ef60
_n51_wifi_core_code_fffffff00806ef60:
// 0xfffffff00806ef60: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00806ef64
_n51_wifi_core_code_fffffff00806ef64:
// 0xfffffff00806ef64: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00806ef68
_n51_wifi_core_code_fffffff00806ef68:
// 0xfffffff00806ef68: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00806ef6c
_n51_wifi_core_code_fffffff00806ef6c:
// 0xfffffff00806ef6c: ldr x0, [x0, #0x220]
ldr x0, [x0, #0x220]
.globl _n51_wifi_core_code_fffffff00806ef70
_n51_wifi_core_code_fffffff00806ef70:
// 0xfffffff00806ef70: cbz x0, #0xfffffff00806ef7c
cbz x0, _n51_wifi_core_code_fffffff00806ef7c
.globl _n51_wifi_core_code_fffffff00806ef74
_n51_wifi_core_code_fffffff00806ef74:
// 0xfffffff00806ef74: bl #0xfffffff007c24954
bl _IOLockFree
.globl _n51_wifi_core_code_fffffff00806ef78
_n51_wifi_core_code_fffffff00806ef78:
// 0xfffffff00806ef78: str xzr, [x19, #0x220]
str xzr, [x19, #0x220]
.globl _n51_wifi_core_code_fffffff00806ef7c
_n51_wifi_core_code_fffffff00806ef7c:
// 0xfffffff00806ef7c: ldr x0, [x19, #0x1f0]
ldr x0, [x19, #0x1f0]
.globl _n51_wifi_core_code_fffffff00806ef80
_n51_wifi_core_code_fffffff00806ef80:
// 0xfffffff00806ef80: cbz x0, #0xfffffff00806ef90
cbz x0, _n51_wifi_core_code_fffffff00806ef90
.globl _n51_wifi_core_code_fffffff00806ef84
_n51_wifi_core_code_fffffff00806ef84:
// 0xfffffff00806ef84: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00806ef88
_n51_wifi_core_code_fffffff00806ef88:
// 0xfffffff00806ef88: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff00806ef8c
_n51_wifi_core_code_fffffff00806ef8c:
// 0xfffffff00806ef8c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806ef90
_n51_wifi_core_code_fffffff00806ef90:
// 0xfffffff00806ef90: str xzr, [x19, #0x1f0]
str xzr, [x19, #0x1f0]
.globl _n51_wifi_core_code_fffffff00806ef94
_n51_wifi_core_code_fffffff00806ef94:
// 0xfffffff00806ef94: ldr x0, [x19, #0x218]
ldr x0, [x19, #0x218]
.globl _n51_wifi_core_code_fffffff00806ef98
_n51_wifi_core_code_fffffff00806ef98:
// 0xfffffff00806ef98: cbz x0, #0xfffffff00806efa8
cbz x0, _n51_wifi_core_code_fffffff00806efa8
.globl _n51_wifi_core_code_fffffff00806ef9c
_n51_wifi_core_code_fffffff00806ef9c:
// 0xfffffff00806ef9c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00806efa0
_n51_wifi_core_code_fffffff00806efa0:
// 0xfffffff00806efa0: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff00806efa4
_n51_wifi_core_code_fffffff00806efa4:
// 0xfffffff00806efa4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806efa8
_n51_wifi_core_code_fffffff00806efa8:
// 0xfffffff00806efa8: str xzr, [x19, #0x218]
str xzr, [x19, #0x218]
.globl _n51_wifi_core_code_fffffff00806efac
_n51_wifi_core_code_fffffff00806efac:
// 0xfffffff00806efac: ldr x0, [x19, #0x10]
ldr x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00806efb0
_n51_wifi_core_code_fffffff00806efb0:
// 0xfffffff00806efb0: cbz x0, #0xfffffff00806efc0
cbz x0, _n51_wifi_core_code_fffffff00806efc0
.globl _n51_wifi_core_code_fffffff00806efb4
_n51_wifi_core_code_fffffff00806efb4:
// 0xfffffff00806efb4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00806efb8
_n51_wifi_core_code_fffffff00806efb8:
// 0xfffffff00806efb8: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff00806efbc
_n51_wifi_core_code_fffffff00806efbc:
// 0xfffffff00806efbc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806efc0
_n51_wifi_core_code_fffffff00806efc0:
// 0xfffffff00806efc0: str xzr, [x19, #0x10]
str xzr, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff00806efc4
_n51_wifi_core_code_fffffff00806efc4:
// 0xfffffff00806efc4: ldr x0, [x19, #0x228]
ldr x0, [x19, #0x228]
.globl _n51_wifi_core_code_fffffff00806efc8
_n51_wifi_core_code_fffffff00806efc8:
// 0xfffffff00806efc8: cbz x0, #0xfffffff00806efd8
cbz x0, _n51_wifi_core_code_fffffff00806efd8
.globl _n51_wifi_core_code_fffffff00806efcc
_n51_wifi_core_code_fffffff00806efcc:
// 0xfffffff00806efcc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00806efd0
_n51_wifi_core_code_fffffff00806efd0:
// 0xfffffff00806efd0: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff00806efd4
_n51_wifi_core_code_fffffff00806efd4:
// 0xfffffff00806efd4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00806efd8
_n51_wifi_core_code_fffffff00806efd8:
// 0xfffffff00806efd8: str xzr, [x19, #0x228]
str xzr, [x19, #0x228]
.globl _n51_wifi_core_code_fffffff00806efdc
_n51_wifi_core_code_fffffff00806efdc:
// 0xfffffff00806efdc: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff00806efe0
_n51_wifi_core_code_fffffff00806efe0:
// 0xfffffff00806efe0: nop 
nop 
.globl _n51_wifi_core_code_fffffff00806efe4
_n51_wifi_core_code_fffffff00806efe4:
// 0xfffffff00806efe4: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff00806efe8
_n51_wifi_core_code_fffffff00806efe8:
// 0xfffffff00806efe8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00806efec
_n51_wifi_core_code_fffffff00806efec:
// 0xfffffff00806efec: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00806eff0
_n51_wifi_core_code_fffffff00806eff0:
// 0xfffffff00806eff0: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00806eff4
_n51_wifi_core_code_fffffff00806eff4:
// 0xfffffff00806eff4: br x1
br x1
.globl _n51_wifi_core_code_fffffff008075bfc
_n51_wifi_core_code_fffffff008075bfc:
// 0xfffffff008075bfc: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008075c00
_n51_wifi_core_code_fffffff008075c00:
// 0xfffffff008075c00: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008075c04
_n51_wifi_core_code_fffffff008075c04:
// 0xfffffff008075c04: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008075c08
_n51_wifi_core_code_fffffff008075c08:
// 0xfffffff008075c08: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008075c0c
_n51_wifi_core_code_fffffff008075c0c:
// 0xfffffff008075c0c: ldr x0, [x0, #0x78]
ldr x0, [x0, #0x78]
.globl _n51_wifi_core_code_fffffff008075c10
_n51_wifi_core_code_fffffff008075c10:
// 0xfffffff008075c10: cbz x0, #0xfffffff008075c20
cbz x0, _n51_wifi_core_code_fffffff008075c20
.globl _n51_wifi_core_code_fffffff008075c14
_n51_wifi_core_code_fffffff008075c14:
// 0xfffffff008075c14: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075c18
_n51_wifi_core_code_fffffff008075c18:
// 0xfffffff008075c18: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008075c1c
_n51_wifi_core_code_fffffff008075c1c:
// 0xfffffff008075c1c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075c20
_n51_wifi_core_code_fffffff008075c20:
// 0xfffffff008075c20: str xzr, [x19, #0x78]
str xzr, [x19, #0x78]
.globl _n51_wifi_core_code_fffffff008075c24
_n51_wifi_core_code_fffffff008075c24:
// 0xfffffff008075c24: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075c28
_n51_wifi_core_code_fffffff008075c28:
// 0xfffffff008075c28: bl #0xfffffff008075ca8
bl _n51_wifi_core_code_fffffff008075ca8
.globl _n51_wifi_core_code_fffffff008075c2c
_n51_wifi_core_code_fffffff008075c2c:
// 0xfffffff008075c2c: ldr x0, [x19, #0x18]
ldr x0, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008075c30
_n51_wifi_core_code_fffffff008075c30:
// 0xfffffff008075c30: cbz x0, #0xfffffff008075c40
cbz x0, _n51_wifi_core_code_fffffff008075c40
.globl _n51_wifi_core_code_fffffff008075c34
_n51_wifi_core_code_fffffff008075c34:
// 0xfffffff008075c34: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075c38
_n51_wifi_core_code_fffffff008075c38:
// 0xfffffff008075c38: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008075c3c
_n51_wifi_core_code_fffffff008075c3c:
// 0xfffffff008075c3c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075c40
_n51_wifi_core_code_fffffff008075c40:
// 0xfffffff008075c40: str xzr, [x19, #0x18]
str xzr, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008075c44
_n51_wifi_core_code_fffffff008075c44:
// 0xfffffff008075c44: ldr x0, [x19, #0x40]
ldr x0, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff008075c48
_n51_wifi_core_code_fffffff008075c48:
// 0xfffffff008075c48: cbz x0, #0xfffffff008075c58
cbz x0, _n51_wifi_core_code_fffffff008075c58
.globl _n51_wifi_core_code_fffffff008075c4c
_n51_wifi_core_code_fffffff008075c4c:
// 0xfffffff008075c4c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075c50
_n51_wifi_core_code_fffffff008075c50:
// 0xfffffff008075c50: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008075c54
_n51_wifi_core_code_fffffff008075c54:
// 0xfffffff008075c54: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075c58
_n51_wifi_core_code_fffffff008075c58:
// 0xfffffff008075c58: str xzr, [x19, #0x40]
str xzr, [x19, #0x40]
.globl _n51_wifi_core_code_fffffff008075c5c
_n51_wifi_core_code_fffffff008075c5c:
// 0xfffffff008075c5c: ldr x0, [x19, #0x70]
ldr x0, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008075c60
_n51_wifi_core_code_fffffff008075c60:
// 0xfffffff008075c60: cbz x0, #0xfffffff008075c70
cbz x0, _n51_wifi_core_code_fffffff008075c70
.globl _n51_wifi_core_code_fffffff008075c64
_n51_wifi_core_code_fffffff008075c64:
// 0xfffffff008075c64: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075c68
_n51_wifi_core_code_fffffff008075c68:
// 0xfffffff008075c68: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008075c6c
_n51_wifi_core_code_fffffff008075c6c:
// 0xfffffff008075c6c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075c70
_n51_wifi_core_code_fffffff008075c70:
// 0xfffffff008075c70: str xzr, [x19, #0x70]
str xzr, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008075c74
_n51_wifi_core_code_fffffff008075c74:
// 0xfffffff008075c74: ldr x0, [x19, #0x58]
ldr x0, [x19, #0x58]
.globl _n51_wifi_core_code_fffffff008075c78
_n51_wifi_core_code_fffffff008075c78:
// 0xfffffff008075c78: cbz x0, #0xfffffff008075c88
cbz x0, _n51_wifi_core_code_fffffff008075c88
.globl _n51_wifi_core_code_fffffff008075c7c
_n51_wifi_core_code_fffffff008075c7c:
// 0xfffffff008075c7c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075c80
_n51_wifi_core_code_fffffff008075c80:
// 0xfffffff008075c80: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff008075c84
_n51_wifi_core_code_fffffff008075c84:
// 0xfffffff008075c84: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075c88
_n51_wifi_core_code_fffffff008075c88:
// 0xfffffff008075c88: str xzr, [x19, #0x58]
str xzr, [x19, #0x58]
.globl _n51_wifi_core_code_fffffff008075c8c
_n51_wifi_core_code_fffffff008075c8c:
// 0xfffffff008075c8c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff008075c90
_n51_wifi_core_code_fffffff008075c90:
// 0xfffffff008075c90: nop 
nop 
.globl _n51_wifi_core_code_fffffff008075c94
_n51_wifi_core_code_fffffff008075c94:
// 0xfffffff008075c94: ldr x1, [x8, #0x2d8]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008075c98
_n51_wifi_core_code_fffffff008075c98:
// 0xfffffff008075c98: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075c9c
_n51_wifi_core_code_fffffff008075c9c:
// 0xfffffff008075c9c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008075ca0
_n51_wifi_core_code_fffffff008075ca0:
// 0xfffffff008075ca0: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008075ca4
_n51_wifi_core_code_fffffff008075ca4:
// 0xfffffff008075ca4: br x1
br x1
.section __TEXT,__const
.p2align 4
L_n51_core_helpers_const_fffffff00701eb80:
.byte 1,0,0,0,0,0,0,0
L_n51_core_helpers_const_fffffff007043c38:
.byte 45,0,0,0,3,0,0,0
L_n51_core_helpers_const_fffffff007043c40:
.byte 135,0,0,0,45,0,0,0
L_n51_core_helpers_const_fffffff007043c48:
.byte 15,0,0,0,32,191,2,0
L_n51_core_helpers_const_fffffff007043df8:
.byte 32,0,0,0,10,0,0,0
L_n51_core_helpers_const_fffffff007043e00:
.byte 136,19,0,0,186,255,255,255
L_n51_core_helpers_const_fffffff007043eb0:
.byte 135,0,0,0,1,0,0,0,8,0,0,0,17,0,0,0
L_n51_core_helpers_const_fffffff007043f40:
.byte 0,0,0,0,0,0,0,0,12,0,0,0,12,0,0,0
L_n51_core_helpers_const_fffffff007043f50:
.byte 171,255,255,255,0,0,0,0,64,156,0,0,3,0,0,0
.section __DATA_CONST,__const
.p2align 3
.section __TEXT,__cstring,cstring_literals
L_n51_core_helpers_string_fffffff00717ea00:
.byte 37,99,0
L_n51_core_helpers_string_fffffff0071af888:
.byte 105,110,105,116,0
L_n51_core_helpers_string_fffffff0071bf382:
.byte 37,115,0
L_n51_core_helpers_string_fffffff0071c973b:
.byte 0
L_n51_core_helpers_string_fffffff0071cac80:
.byte 34,95,95,99,111,112,121,111,117,116,95,99,104,107,32,111,98,106,101,99,116,32,115,105,122,101,32,99,104,101,99,107,32,102,97,105,108,101,100,58,32,117,97,100,100,114,32,37,112,44,32,107,97,100,100,114,32,37,112,44,32,40,37,122,117,32,60,32,37,122,117,41,34,64,47,66,117,105,108,100,82,111,111,116,47,65,112,112,108,105,99,97,116,105,111,110,115,47,88,99,111,100,101,46,97,112,112,47,67,111,110,116,101,110,116,115,47,68,101,118,101,108,111,112,101,114,47,80,108,97,116,102,111,114,109,115,47,105,80,104,111,110,101,79,83,46,112,108,97,116,102,111,114,109,47,68,101,118,101,108,111,112,101,114,47,83,68,75,115,47,105,80,104,111,110,101,79,83,49,50,46,53,46,73,110,116,101,114,110,97,108,46,115,100,107,47,83,121,115,116,101,109,47,76,105,98,114,97,114,121,47,70,114,97,109,101,119,111,114,107,115,47,75,101,114,110,101,108,46,102,114,97,109,101,119,111,114,107,47,80,114,105,118,97,116,101,72,101,97,100,101,114,115,47,108,105,98,107,101,114,110,47,99,111,112,121,105,111,46,104,58,53,52,0
L_n51_core_helpers_string_fffffff007218918:
.byte 91,0
L_n51_core_helpers_string_fffffff0072387bf:
.byte 37,115,58,37,115,40,41,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,100,101,98,117,103,32,108,111,103,103,101,114,10,0
L_n51_core_helpers_string_fffffff007239dbf:
.byte 37,115,64,37,100,58,70,97,105,108,101,100,32,116,111,32,73,110,105,116,32,71,65,83,32,116,105,109,101,114,10,0
L_n51_core_helpers_string_fffffff00723b378:
.byte 37,115,64,37,100,58,70,97,105,108,101,100,32,116,111,32,73,110,105,116,32,83,99,97,110,32,80,114,105,118,97,99,121,32,77,97,99,32,116,105,109,101,114,10,0
L_n51_core_helpers_string_fffffff00723b3a5:
.byte 37,115,64,37,100,58,70,97,105,108,101,100,32,116,111,32,73,110,105,116,32,66,71,83,99,97,110,32,80,101,114,105,111,100,105,99,32,67,97,99,104,101,32,82,101,116,114,105,101,118,97,108,32,116,105,109,101,114,10,0
L_n51_core_helpers_string_fffffff00724c0db:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,103,101,116,32,67,111,109,109,97,110,100,32,77,97,110,97,103,101,114,10,0
L_n51_core_helpers_string_fffffff00724c101:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,103,101,116,32,78,101,116,32,77,97,110,97,103,101,114,10,0
L_n51_core_helpers_string_fffffff00724ec05:
.byte 98,99,111,109,46,115,99,97,110,46,109,97,120,45,102,97,105,108,117,114,101,115,0
L_n51_core_helpers_string_fffffff00724ec1c:
.byte 37,115,64,37,100,58,32,77,97,120,32,115,99,97,110,32,102,97,105,108,117,114,101,115,32,105,115,32,37,108,117,10,0
L_n51_core_helpers_string_fffffff00724ec3d:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,67,111,110,102,105,103,32,77,97,110,97,103,101,114,10,0
L_n51_core_helpers_string_fffffff00724ec62:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,115,99,97,110,32,99,97,99,104,101,32,99,111,110,116,97,105,110,101,114,10,0
L_n51_core_helpers_string_fffffff00724ec90:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,115,99,97,110,32,114,101,115,117,108,116,115,32,99,111,110,116,97,105,110,101,114,10,0
L_n51_core_helpers_string_fffffff00724ecc0:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,115,99,97,110,32,116,105,109,101,114,10,0
L_n51_core_helpers_string_fffffff00724fff1:
.byte 99,99,97,61,32,37,100,32,0
L_n51_core_helpers_string_fffffff00724fffa:
.byte 110,111,105,115,101,61,37,100,32,0
L_n51_core_helpers_string_fffffff007250004:
.byte 93,32,0
L_n51_core_helpers_string_fffffff007250007:
.byte 37,115,37,115,37,115,37,115,32,64,37,112,32,66,83,83,73,68,61,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,32,114,115,115,105,61,37,51,100,32,37,115,32,115,110,114,61,37,51,100,32,37,115,114,97,116,101,61,37,50,117,32,40,37,51,117,37,37,41,32,99,104,97,110,110,101,108,61,37,50,117,32,101,110,99,114,121,112,116,105,111,110,61,48,120,37,120,32,97,112,61,37,117,32,102,97,105,108,117,114,101,115,61,37,51,117,32,97,103,101,61,37,108,117,32,115,115,105,100,91,37,50,117,93,61,39,0
L_n51_core_helpers_string_fffffff0072500a2:
.byte 92,37,48,51,100,0
L_n51_core_helpers_string_fffffff0072500a8:
.byte 39,10,0
L_n51_core_helpers_string_fffffff0072500ab:
.byte 37,115,64,37,100,58,65,116,116,101,109,112,116,32,116,111,32,111,118,101,114,119,114,105,116,101,32,118,97,108,105,100,32,83,83,73,68,32,119,105,116,104,32,40,37,100,44,41,10,0
L_n51_core_helpers_string_fffffff0072500dd:
.byte 76,101,97,118,105,110,103,32,66,83,83,32,117,110,99,104,97,110,103,101,100,0
L_n51_core_helpers_string_fffffff007250572:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,74,111,105,110,32,87,97,116,99,104,100,111,103,32,116,105,109,101,114,10,0
L_n51_core_helpers_string_fffffff00725059c:
.byte 98,99,111,109,46,106,111,105,110,46,116,105,109,101,111,117,116,45,109,115,0
L_n51_core_helpers_string_fffffff00725145a:
.byte 37,115,64,37,100,58,85,110,97,98,108,101,32,116,111,32,103,101,116,32,67,111,110,102,105,103,32,77,97,110,97,103,101,114,10,0
L_n51_core_helpers_string_fffffff00725147e:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,83,99,97,110,32,77,97,110,97,103,101,114,10,0
L_n51_core_helpers_string_fffffff0072514a1:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,74,111,105,110,32,77,97,110,97,103,101,114,10,0
L_n51_core_helpers_string_fffffff0072514c4:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,80,111,119,101,114,32,77,97,110,97,103,101,114,10,0
L_n51_core_helpers_string_fffffff0072514e8:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,65,115,115,111,99,105,97,116,101,100,32,116,105,109,101,114,10,0
L_n51_core_helpers_string_fffffff00725150f:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,102,67,104,97,110,81,117,97,108,85,112,100,97,116,101,100,82,101,109,105,110,100,101,114,84,105,109,101,114,32,116,105,109,101,114,10,0
L_n51_core_helpers_string_fffffff007251549:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,102,68,101,108,97,121,101,100,80,111,119,101,114,77,97,110,97,103,109,101,110,116,84,105,109,101,114,32,116,105,109,101,114,10,0
L_n51_core_helpers_string_fffffff007251581:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,102,80,114,111,120,105,109,109,105,116,121,67,104,97,110,110,101,108,66,97,115,101,100,73,110,102,114,97,73,110,116,101,114,102,97,99,101,79,112,101,110,84,105,109,101,114,32,116,105,109,101,114,10,0
L_n51_core_helpers_string_fffffff0072515cf:
.byte 119,108,97,110,46,110,101,116,109,97,110,97,103,101,114,46,115,116,97,116,115,45,116,105,109,101,114,45,105,110,116,101,114,118,97,108,0
L_n51_core_helpers_string_fffffff0072515f4:
.byte 119,108,97,110,46,110,101,116,109,97,110,97,103,101,114,46,100,98,103,45,105,112,45,116,105,109,101,111,117,116,0
L_n51_core_helpers_string_fffffff007251613:
.byte 37,115,64,37,100,58,87,105,108,108,32,100,117,109,112,32,100,97,116,97,32,112,97,116,104,32,111,110,32,73,80,32,84,105,109,101,111,117,116,115,10,0
L_n51_core_helpers_string_fffffff00725163d:
.byte 119,108,97,110,46,110,101,116,109,97,110,97,103,101,114,46,105,110,102,114,97,111,112,101,110,100,108,121,0
L_n51_core_helpers_string_fffffff00725165a:
.byte 37,115,64,37,100,58,83,101,116,116,105,110,103,32,73,110,102,114,97,32,79,112,101,110,32,116,105,109,101,114,32,116,111,32,37,100,32,109,115,10,0
L_n51_core_helpers_string_fffffff0072554be:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,84,101,115,116,77,97,110,97,103,101,114,0
L_n51_core_helpers_string_fffffff0072554d6:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,67,111,109,109,97,110,100,32,71,97,116,101,10,0
L_n51_core_helpers_string_fffffff0072554f9:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,67,114,101,97,116,101,32,116,101,115,116,32,119,97,116,99,104,100,111,103,10,0
L_n51_core_helpers_string_fffffff0072555b8:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,67,111,109,109,97,110,100,32,77,97,110,97,103,101,114,10,0
L_n51_core_helpers_string_fffffff007256de1:
.byte 105,110,105,116,87,105,116,104,80,114,111,118,105,100,101,114,65,110,100,76,111,103,103,101,114,0
L_n51_core_helpers_string_fffffff007256dfb:
.byte 37,115,64,37,100,58,80,114,111,118,105,100,101,114,32,37,112,44,32,110,97,109,101,32,37,115,10,0
L_n51_core_helpers_string_fffffff007259453:
.byte 37,115,58,37,115,40,41,58,32,83,117,112,101,114,32,102,97,105,108,101,100,32,116,111,32,105,110,105,116,33,10,0
L_n51_core_helpers_string_fffffff00725c850:
.byte 115,101,116,83,83,73,68,0
L_n51_core_helpers_string_fffffff00725fa50:
.byte 37,115,58,58,37,115,40,41,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,100,101,98,117,103,32,108,111,103,103,101,114,10,0
L_n51_core_helpers_string_fffffff00725fce3:
.byte 37,115,64,37,100,58,70,97,105,108,101,100,32,116,111,32,99,114,101,97,116,101,32,82,101,112,111,114,116,32,83,101,116,10,0
