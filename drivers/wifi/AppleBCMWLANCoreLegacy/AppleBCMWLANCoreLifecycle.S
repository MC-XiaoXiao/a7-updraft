/* Apple Inc. N51 16H88 Legacy Core lifecycle; native Controller prefix +32 bytes. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007ff51fc
_n51_wifi_core_code_fffffff007ff51fc:
// 0xfffffff007ff51fc: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007ff5200
_n51_wifi_core_code_fffffff007ff5200:
// 0xfffffff007ff5200: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff5204
_n51_wifi_core_code_fffffff007ff5204:
// 0xfffffff007ff5204: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007ff5208
_n51_wifi_core_code_fffffff007ff5208:
// 0xfffffff007ff5208: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007ff520c
_n51_wifi_core_code_fffffff007ff520c:
// 0xfffffff007ff520c: bl #0xfffffff00801b400
bl _n51_wifi_core_code_fffffff00801b400
.globl _n51_wifi_core_code_fffffff007ff5210
_n51_wifi_core_code_fffffff007ff5210:
// 0xfffffff007ff5210: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff5214
_n51_wifi_core_code_fffffff007ff5214:
// 0xfffffff007ff5214: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5218
_n51_wifi_core_code_fffffff007ff5218:
// 0xfffffff007ff5218: ldr x1, [x8, #0x3c8]
adrp x8, L_n51_core_lifecycle_constant_fffffff00747b3c8@PAGE
add x8, x8, L_n51_core_lifecycle_constant_fffffff00747b3c8@PAGEOFF
ldr x1, [x8]
.globl _n51_wifi_core_code_fffffff007ff521c
_n51_wifi_core_code_fffffff007ff521c:
// 0xfffffff007ff521c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff5220
_n51_wifi_core_code_fffffff007ff5220:
// 0xfffffff007ff5220: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff5224
_n51_wifi_core_code_fffffff007ff5224:
// 0xfffffff007ff5224: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007ff5228
_n51_wifi_core_code_fffffff007ff5228:
// 0xfffffff007ff5228: br x1
br x1
.globl _n51_wifi_core_code_fffffff007ff522c
_n51_wifi_core_code_fffffff007ff522c:
// 0xfffffff007ff522c: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ff5230
_n51_wifi_core_code_fffffff007ff5230:
// 0xfffffff007ff5230: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ff5234
_n51_wifi_core_code_fffffff007ff5234:
// 0xfffffff007ff5234: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ff5238
_n51_wifi_core_code_fffffff007ff5238:
// 0xfffffff007ff5238: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff523c
_n51_wifi_core_code_fffffff007ff523c:
// 0xfffffff007ff523c: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff5240
_n51_wifi_core_code_fffffff007ff5240:
// 0xfffffff007ff5240: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007ff5244
_n51_wifi_core_code_fffffff007ff5244:
// 0xfffffff007ff5244: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff5248
_n51_wifi_core_code_fffffff007ff5248:
// 0xfffffff007ff5248: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff524c
_n51_wifi_core_code_fffffff007ff524c:
// 0xfffffff007ff524c: ldr x8, [x8, #0x400]
adrp x8, L_n51_core_lifecycle_constant_fffffff00747b400@PAGE
add x8, x8, L_n51_core_lifecycle_constant_fffffff00747b400@PAGEOFF
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff5250
_n51_wifi_core_code_fffffff007ff5250:
// 0xfffffff007ff5250: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5254
_n51_wifi_core_code_fffffff007ff5254:
// 0xfffffff007ff5254: tbz w0, #0, #0xfffffff007ff52d0
tbz w0, #0, _n51_wifi_core_code_fffffff007ff52d0
.globl _n51_wifi_core_code_fffffff007ff5258
_n51_wifi_core_code_fffffff007ff5258:
// 0xfffffff007ff5258: ldr x20, [x19, #0x1db0]
ldr x20, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff525c
_n51_wifi_core_code_fffffff007ff525c:
// 0xfffffff007ff525c: cbz x20, #0xfffffff007ff5270
cbz x20, _n51_wifi_core_code_fffffff007ff5270
.globl _n51_wifi_core_code_fffffff007ff5260
_n51_wifi_core_code_fffffff007ff5260:
// 0xfffffff007ff5260: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff007ff5264
_n51_wifi_core_code_fffffff007ff5264:
// 0xfffffff007ff5264: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff5268
_n51_wifi_core_code_fffffff007ff5268:
// 0xfffffff007ff5268: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff526c
_n51_wifi_core_code_fffffff007ff526c:
// 0xfffffff007ff526c: b.ge #0xfffffff007ff56e4
b.ge _n51_wifi_core_code_fffffff007ff56e4
.globl _n51_wifi_core_code_fffffff007ff5270
_n51_wifi_core_code_fffffff007ff5270:
// 0xfffffff007ff5270: mov w8, #0x1a20
mov w8, #0x1a20
.globl _n51_wifi_core_code_fffffff007ff5274
_n51_wifi_core_code_fffffff007ff5274:
// 0xfffffff007ff5274: add x20, x19, x8
add x20, x19, #1, lsl #12
add x20, x20, #2624
.globl _n51_wifi_core_code_fffffff007ff5278
_n51_wifi_core_code_fffffff007ff5278:
// 0xfffffff007ff5278: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff527c
_n51_wifi_core_code_fffffff007ff527c:
// 0xfffffff007ff527c: add x0, x0, #0x4e4
adrp x0, L_n51_core_lifecycle_string_fffffff00724b4e4@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b4e4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5280
_n51_wifi_core_code_fffffff007ff5280:
// 0xfffffff007ff5280: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff007ff5284
_n51_wifi_core_code_fffffff007ff5284:
// 0xfffffff007ff5284: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff5288
_n51_wifi_core_code_fffffff007ff5288:
// 0xfffffff007ff5288: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff528c
_n51_wifi_core_code_fffffff007ff528c:
// 0xfffffff007ff528c: cbz w0, #0xfffffff007ff5304
cbz w0, _n51_wifi_core_code_fffffff007ff5304
.globl _n51_wifi_core_code_fffffff007ff5290
_n51_wifi_core_code_fffffff007ff5290:
// 0xfffffff007ff5290: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff5294
_n51_wifi_core_code_fffffff007ff5294:
// 0xfffffff007ff5294: cbz x0, #0xfffffff007ff530c
cbz x0, _n51_wifi_core_code_fffffff007ff530c
.globl _n51_wifi_core_code_fffffff007ff5298
_n51_wifi_core_code_fffffff007ff5298:
// 0xfffffff007ff5298: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff529c
_n51_wifi_core_code_fffffff007ff529c:
// 0xfffffff007ff529c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff52a0
_n51_wifi_core_code_fffffff007ff52a0:
// 0xfffffff007ff52a0: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff52a4
_n51_wifi_core_code_fffffff007ff52a4:
// 0xfffffff007ff52a4: b.lt #0xfffffff007ff530c
b.lt _n51_wifi_core_code_fffffff007ff530c
.globl _n51_wifi_core_code_fffffff007ff52a8
_n51_wifi_core_code_fffffff007ff52a8:
// 0xfffffff007ff52a8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff52ac
_n51_wifi_core_code_fffffff007ff52ac:
// 0xfffffff007ff52ac: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff52b0
_n51_wifi_core_code_fffffff007ff52b0:
// 0xfffffff007ff52b0: mov w8, #0x291
mov w8, #0x291
.globl _n51_wifi_core_code_fffffff007ff52b4
_n51_wifi_core_code_fffffff007ff52b4:
// 0xfffffff007ff52b4: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007ff52b8
_n51_wifi_core_code_fffffff007ff52b8:
// 0xfffffff007ff52b8: add x9, x9, #0x888
adrp x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff52bc
_n51_wifi_core_code_fffffff007ff52bc:
// 0xfffffff007ff52bc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff52c0
_n51_wifi_core_code_fffffff007ff52c0:
// 0xfffffff007ff52c0: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff52c4
_n51_wifi_core_code_fffffff007ff52c4:
// 0xfffffff007ff52c4: add x1, x1, #0x4f7
adrp x1, L_n51_core_lifecycle_string_fffffff00724b4f7@PAGE
add x1, x1, L_n51_core_lifecycle_string_fffffff00724b4f7@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff52c8
_n51_wifi_core_code_fffffff007ff52c8:
// 0xfffffff007ff52c8: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff52cc
_n51_wifi_core_code_fffffff007ff52cc:
// 0xfffffff007ff52cc: b #0xfffffff007ff530c
b _n51_wifi_core_code_fffffff007ff530c
.globl _n51_wifi_core_code_fffffff007ff52d0
_n51_wifi_core_code_fffffff007ff52d0:
// 0xfffffff007ff52d0: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff52d4
_n51_wifi_core_code_fffffff007ff52d4:
// 0xfffffff007ff52d4: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff007ff52d8
_n51_wifi_core_code_fffffff007ff52d8:
// 0xfffffff007ff52d8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff52dc
_n51_wifi_core_code_fffffff007ff52dc:
// 0xfffffff007ff52dc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff52e0
_n51_wifi_core_code_fffffff007ff52e0:
// 0xfffffff007ff52e0: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007ff52e4
_n51_wifi_core_code_fffffff007ff52e4:
// 0xfffffff007ff52e4: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007ff52e8
_n51_wifi_core_code_fffffff007ff52e8:
// 0xfffffff007ff52e8: add x8, x8, #0x888
adrp x8, L_n51_core_lifecycle_string_fffffff0071af888@PAGE
add x8, x8, L_n51_core_lifecycle_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff52ec
_n51_wifi_core_code_fffffff007ff52ec:
// 0xfffffff007ff52ec: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff52f0
_n51_wifi_core_code_fffffff007ff52f0:
// 0xfffffff007ff52f0: adrp x0, #0xfffffff007214000
nop
.globl _n51_wifi_core_code_fffffff007ff52f4
_n51_wifi_core_code_fffffff007ff52f4:
// 0xfffffff007ff52f4: add x0, x0, #0xe50
adrp x0, L_n51_core_lifecycle_string_fffffff007214e50@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff007214e50@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff52f8
_n51_wifi_core_code_fffffff007ff52f8:
// 0xfffffff007ff52f8: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff007ff52fc
_n51_wifi_core_code_fffffff007ff52fc:
// 0xfffffff007ff52fc: mov w20, #0
mov w20, #0
.globl _n51_wifi_core_code_fffffff007ff5300
_n51_wifi_core_code_fffffff007ff5300:
// 0xfffffff007ff5300: b #0xfffffff007ff56cc
b _n51_wifi_core_code_fffffff007ff56cc
.globl _n51_wifi_core_code_fffffff007ff5304
_n51_wifi_core_code_fffffff007ff5304:
// 0xfffffff007ff5304: mov w8, #0x800000
mov w8, #0x800000
.globl _n51_wifi_core_code_fffffff007ff5308
_n51_wifi_core_code_fffffff007ff5308:
// 0xfffffff007ff5308: str x8, [x20]
str x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff530c
_n51_wifi_core_code_fffffff007ff530c:
// 0xfffffff007ff530c: stur wzr, [x29, #-0x24]
stur wzr, [x29, #-0x24]
.globl _n51_wifi_core_code_fffffff007ff5310
_n51_wifi_core_code_fffffff007ff5310:
// 0xfffffff007ff5310: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff5314
_n51_wifi_core_code_fffffff007ff5314:
// 0xfffffff007ff5314: add x0, x0, #0x518
adrp x0, L_n51_core_lifecycle_string_fffffff00724b518@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b518@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5318
_n51_wifi_core_code_fffffff007ff5318:
// 0xfffffff007ff5318: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff531c
_n51_wifi_core_code_fffffff007ff531c:
// 0xfffffff007ff531c: sub x1, x29, #0x24
sub x1, x29, #0x24
.globl _n51_wifi_core_code_fffffff007ff5320
_n51_wifi_core_code_fffffff007ff5320:
// 0xfffffff007ff5320: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff5324
_n51_wifi_core_code_fffffff007ff5324:
// 0xfffffff007ff5324: cbz w0, #0xfffffff007ff536c
cbz w0, _n51_wifi_core_code_fffffff007ff536c
.globl _n51_wifi_core_code_fffffff007ff5328
_n51_wifi_core_code_fffffff007ff5328:
// 0xfffffff007ff5328: ldur w8, [x29, #-0x24]
ldur w8, [x29, #-0x24]
.globl _n51_wifi_core_code_fffffff007ff532c
_n51_wifi_core_code_fffffff007ff532c:
// 0xfffffff007ff532c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff5330
_n51_wifi_core_code_fffffff007ff5330:
// 0xfffffff007ff5330: b.eq #0xfffffff007ff5344
b.eq _n51_wifi_core_code_fffffff007ff5344
.globl _n51_wifi_core_code_fffffff007ff5334
_n51_wifi_core_code_fffffff007ff5334:
// 0xfffffff007ff5334: cbnz w8, #0xfffffff007ff5354
cbnz w8, _n51_wifi_core_code_fffffff007ff5354
.globl _n51_wifi_core_code_fffffff007ff5338
_n51_wifi_core_code_fffffff007ff5338:
// 0xfffffff007ff5338: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff533c
_n51_wifi_core_code_fffffff007ff533c:
// 0xfffffff007ff533c: orr x8, x8, #2
orr x8, x8, #2
.globl _n51_wifi_core_code_fffffff007ff5340
_n51_wifi_core_code_fffffff007ff5340:
// 0xfffffff007ff5340: b #0xfffffff007ff534c
b _n51_wifi_core_code_fffffff007ff534c
.globl _n51_wifi_core_code_fffffff007ff5344
_n51_wifi_core_code_fffffff007ff5344:
// 0xfffffff007ff5344: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff5348
_n51_wifi_core_code_fffffff007ff5348:
// 0xfffffff007ff5348: and x8, x8, #0xfffffffffffffffd
and x8, x8, #0xfffffffffffffffd
.globl _n51_wifi_core_code_fffffff007ff534c
_n51_wifi_core_code_fffffff007ff534c:
// 0xfffffff007ff534c: str x8, [x20]
str x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff5350
_n51_wifi_core_code_fffffff007ff5350:
// 0xfffffff007ff5350: b #0xfffffff007ff536c
b _n51_wifi_core_code_fffffff007ff536c
.globl _n51_wifi_core_code_fffffff007ff5354
_n51_wifi_core_code_fffffff007ff5354:
// 0xfffffff007ff5354: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff5358
_n51_wifi_core_code_fffffff007ff5358:
// 0xfffffff007ff5358: cbz x0, #0xfffffff007ff536c
cbz x0, _n51_wifi_core_code_fffffff007ff536c
.globl _n51_wifi_core_code_fffffff007ff535c
_n51_wifi_core_code_fffffff007ff535c:
// 0xfffffff007ff535c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff5360
_n51_wifi_core_code_fffffff007ff5360:
// 0xfffffff007ff5360: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ff5364
_n51_wifi_core_code_fffffff007ff5364:
// 0xfffffff007ff5364: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ff5368
_n51_wifi_core_code_fffffff007ff5368:
// 0xfffffff007ff5368: b.ge #0xfffffff007ff57b8
b.ge _n51_wifi_core_code_fffffff007ff57b8
.globl _n51_wifi_core_code_fffffff007ff536c
_n51_wifi_core_code_fffffff007ff536c:
// 0xfffffff007ff536c: mov w8, #0x1a78
mov w8, #0x1a78
.globl _n51_wifi_core_code_fffffff007ff5370
_n51_wifi_core_code_fffffff007ff5370:
// 0xfffffff007ff5370: add x20, x19, x8
add x20, x19, #1, lsl #12
add x20, x20, #2712
.globl _n51_wifi_core_code_fffffff007ff5374
_n51_wifi_core_code_fffffff007ff5374:
// 0xfffffff007ff5374: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff5378
_n51_wifi_core_code_fffffff007ff5378:
// 0xfffffff007ff5378: add x0, x0, #0x568
adrp x0, L_n51_core_lifecycle_string_fffffff00724b568@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b568@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff537c
_n51_wifi_core_code_fffffff007ff537c:
// 0xfffffff007ff537c: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff5380
_n51_wifi_core_code_fffffff007ff5380:
// 0xfffffff007ff5380: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff5384
_n51_wifi_core_code_fffffff007ff5384:
// 0xfffffff007ff5384: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff5388
_n51_wifi_core_code_fffffff007ff5388:
// 0xfffffff007ff5388: cbz w0, #0xfffffff007ff53a4
cbz w0, _n51_wifi_core_code_fffffff007ff53a4
.globl _n51_wifi_core_code_fffffff007ff538c
_n51_wifi_core_code_fffffff007ff538c:
// 0xfffffff007ff538c: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff5390
_n51_wifi_core_code_fffffff007ff5390:
// 0xfffffff007ff5390: cbz x0, #0xfffffff007ff53a4
cbz x0, _n51_wifi_core_code_fffffff007ff53a4
.globl _n51_wifi_core_code_fffffff007ff5394
_n51_wifi_core_code_fffffff007ff5394:
// 0xfffffff007ff5394: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff5398
_n51_wifi_core_code_fffffff007ff5398:
// 0xfffffff007ff5398: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff539c
_n51_wifi_core_code_fffffff007ff539c:
// 0xfffffff007ff539c: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff53a0
_n51_wifi_core_code_fffffff007ff53a0:
// 0xfffffff007ff53a0: b.ge #0xfffffff007ff5750
b.ge _n51_wifi_core_code_fffffff007ff5750
.globl _n51_wifi_core_code_fffffff007ff53a4
_n51_wifi_core_code_fffffff007ff53a4:
// 0xfffffff007ff53a4: mov w8, #0x1a7c
mov w8, #0x1a7c
.globl _n51_wifi_core_code_fffffff007ff53a8
_n51_wifi_core_code_fffffff007ff53a8:
// 0xfffffff007ff53a8: add x20, x19, x8
add x20, x19, #1, lsl #12
add x20, x20, #2716
.globl _n51_wifi_core_code_fffffff007ff53ac
_n51_wifi_core_code_fffffff007ff53ac:
// 0xfffffff007ff53ac: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff53b0
_n51_wifi_core_code_fffffff007ff53b0:
// 0xfffffff007ff53b0: add x0, x0, #0x58d
adrp x0, L_n51_core_lifecycle_string_fffffff00724b58d@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b58d@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff53b4
_n51_wifi_core_code_fffffff007ff53b4:
// 0xfffffff007ff53b4: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff53b8
_n51_wifi_core_code_fffffff007ff53b8:
// 0xfffffff007ff53b8: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff53bc
_n51_wifi_core_code_fffffff007ff53bc:
// 0xfffffff007ff53bc: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff53c0
_n51_wifi_core_code_fffffff007ff53c0:
// 0xfffffff007ff53c0: cbz w0, #0xfffffff007ff5404
cbz w0, _n51_wifi_core_code_fffffff007ff5404
.globl _n51_wifi_core_code_fffffff007ff53c4
_n51_wifi_core_code_fffffff007ff53c4:
// 0xfffffff007ff53c4: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff53c8
_n51_wifi_core_code_fffffff007ff53c8:
// 0xfffffff007ff53c8: cbz x0, #0xfffffff007ff540c
cbz x0, _n51_wifi_core_code_fffffff007ff540c
.globl _n51_wifi_core_code_fffffff007ff53cc
_n51_wifi_core_code_fffffff007ff53cc:
// 0xfffffff007ff53cc: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff53d0
_n51_wifi_core_code_fffffff007ff53d0:
// 0xfffffff007ff53d0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff53d4
_n51_wifi_core_code_fffffff007ff53d4:
// 0xfffffff007ff53d4: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff53d8
_n51_wifi_core_code_fffffff007ff53d8:
// 0xfffffff007ff53d8: b.lt #0xfffffff007ff540c
b.lt _n51_wifi_core_code_fffffff007ff540c
.globl _n51_wifi_core_code_fffffff007ff53dc
_n51_wifi_core_code_fffffff007ff53dc:
// 0xfffffff007ff53dc: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff007ff53e0
_n51_wifi_core_code_fffffff007ff53e0:
// 0xfffffff007ff53e0: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff53e4
_n51_wifi_core_code_fffffff007ff53e4:
// 0xfffffff007ff53e4: mov w8, #0x2a7
mov w8, #0x2a7
.globl _n51_wifi_core_code_fffffff007ff53e8
_n51_wifi_core_code_fffffff007ff53e8:
// 0xfffffff007ff53e8: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007ff53ec
_n51_wifi_core_code_fffffff007ff53ec:
// 0xfffffff007ff53ec: add x9, x9, #0x888
adrp x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff53f0
_n51_wifi_core_code_fffffff007ff53f0:
// 0xfffffff007ff53f0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff53f4
_n51_wifi_core_code_fffffff007ff53f4:
// 0xfffffff007ff53f4: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff53f8
_n51_wifi_core_code_fffffff007ff53f8:
// 0xfffffff007ff53f8: add x1, x1, #0x5a6
adrp x1, L_n51_core_lifecycle_string_fffffff00724b5a6@PAGE
add x1, x1, L_n51_core_lifecycle_string_fffffff00724b5a6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff53fc
_n51_wifi_core_code_fffffff007ff53fc:
// 0xfffffff007ff53fc: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff5400
_n51_wifi_core_code_fffffff007ff5400:
// 0xfffffff007ff5400: b #0xfffffff007ff540c
b _n51_wifi_core_code_fffffff007ff540c
.globl _n51_wifi_core_code_fffffff007ff5404
_n51_wifi_core_code_fffffff007ff5404:
// 0xfffffff007ff5404: mov w8, #-0x32
mov w8, #-0x32
.globl _n51_wifi_core_code_fffffff007ff5408
_n51_wifi_core_code_fffffff007ff5408:
// 0xfffffff007ff5408: str w8, [x20]
str w8, [x20]
.globl _n51_wifi_core_code_fffffff007ff540c
_n51_wifi_core_code_fffffff007ff540c:
// 0xfffffff007ff540c: stur wzr, [x29, #-0x28]
stur wzr, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff007ff5410
_n51_wifi_core_code_fffffff007ff5410:
// 0xfffffff007ff5410: adrp x0, #0xfffffff007253000
nop
.globl _n51_wifi_core_code_fffffff007ff5414
_n51_wifi_core_code_fffffff007ff5414:
// 0xfffffff007ff5414: add x0, x0, #0x5f4
adrp x0, L_n51_core_lifecycle_string_fffffff0072535f4@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff0072535f4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5418
_n51_wifi_core_code_fffffff007ff5418:
// 0xfffffff007ff5418: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff541c
_n51_wifi_core_code_fffffff007ff541c:
// 0xfffffff007ff541c: sub x1, x29, #0x28
sub x1, x29, #0x28
.globl _n51_wifi_core_code_fffffff007ff5420
_n51_wifi_core_code_fffffff007ff5420:
// 0xfffffff007ff5420: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff5424
_n51_wifi_core_code_fffffff007ff5424:
// 0xfffffff007ff5424: cbz w0, #0xfffffff007ff5454
cbz w0, _n51_wifi_core_code_fffffff007ff5454
.globl _n51_wifi_core_code_fffffff007ff5428
_n51_wifi_core_code_fffffff007ff5428:
// 0xfffffff007ff5428: ldur w8, [x29, #-0x28]
ldur w8, [x29, #-0x28]
.globl _n51_wifi_core_code_fffffff007ff542c
_n51_wifi_core_code_fffffff007ff542c:
// 0xfffffff007ff542c: cbz w8, #0xfffffff007ff5454
cbz w8, _n51_wifi_core_code_fffffff007ff5454
.globl _n51_wifi_core_code_fffffff007ff5430
_n51_wifi_core_code_fffffff007ff5430:
// 0xfffffff007ff5430: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff5434
_n51_wifi_core_code_fffffff007ff5434:
// 0xfffffff007ff5434: cbz x0, #0xfffffff007ff5448
cbz x0, _n51_wifi_core_code_fffffff007ff5448
.globl _n51_wifi_core_code_fffffff007ff5438
_n51_wifi_core_code_fffffff007ff5438:
// 0xfffffff007ff5438: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff543c
_n51_wifi_core_code_fffffff007ff543c:
// 0xfffffff007ff543c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff5440
_n51_wifi_core_code_fffffff007ff5440:
// 0xfffffff007ff5440: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff5444
_n51_wifi_core_code_fffffff007ff5444:
// 0xfffffff007ff5444: b.ge #0xfffffff007ff5778
b.ge _n51_wifi_core_code_fffffff007ff5778
.globl _n51_wifi_core_code_fffffff007ff5448
_n51_wifi_core_code_fffffff007ff5448:
// 0xfffffff007ff5448: ldr w8, [x19, #0x1a28]
ldr w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff544c
_n51_wifi_core_code_fffffff007ff544c:
// 0xfffffff007ff544c: orr w8, w8, #2
orr w8, w8, #2
.globl _n51_wifi_core_code_fffffff007ff5450
_n51_wifi_core_code_fffffff007ff5450:
// 0xfffffff007ff5450: str w8, [x19, #0x1a28]
str w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff5454
_n51_wifi_core_code_fffffff007ff5454:
// 0xfffffff007ff5454: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff5458
_n51_wifi_core_code_fffffff007ff5458:
// 0xfffffff007ff5458: add x0, x0, #0x5f3
adrp x0, L_n51_core_lifecycle_string_fffffff00724b5f3@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b5f3@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff545c
_n51_wifi_core_code_fffffff007ff545c:
// 0xfffffff007ff545c: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff5460
_n51_wifi_core_code_fffffff007ff5460:
// 0xfffffff007ff5460: sub x1, x29, #0x2c
sub x1, x29, #0x2c
.globl _n51_wifi_core_code_fffffff007ff5464
_n51_wifi_core_code_fffffff007ff5464:
// 0xfffffff007ff5464: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff5468
_n51_wifi_core_code_fffffff007ff5468:
// 0xfffffff007ff5468: cbz w0, #0xfffffff007ff5478
cbz w0, _n51_wifi_core_code_fffffff007ff5478
.globl _n51_wifi_core_code_fffffff007ff546c
_n51_wifi_core_code_fffffff007ff546c:
// 0xfffffff007ff546c: ldr w8, [x19, #0x1a28]
ldr w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff5470
_n51_wifi_core_code_fffffff007ff5470:
// 0xfffffff007ff5470: orr w8, w8, #8
orr w8, w8, #8
.globl _n51_wifi_core_code_fffffff007ff5474
_n51_wifi_core_code_fffffff007ff5474:
// 0xfffffff007ff5474: str w8, [x19, #0x1a28]
str w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff5478
_n51_wifi_core_code_fffffff007ff5478:
// 0xfffffff007ff5478: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff547c
_n51_wifi_core_code_fffffff007ff547c:
// 0xfffffff007ff547c: add x0, x0, #0x602
adrp x0, L_n51_core_lifecycle_string_fffffff00724b602@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b602@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5480
_n51_wifi_core_code_fffffff007ff5480:
// 0xfffffff007ff5480: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff5484
_n51_wifi_core_code_fffffff007ff5484:
// 0xfffffff007ff5484: sub x1, x29, #0x2c
sub x1, x29, #0x2c
.globl _n51_wifi_core_code_fffffff007ff5488
_n51_wifi_core_code_fffffff007ff5488:
// 0xfffffff007ff5488: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff548c
_n51_wifi_core_code_fffffff007ff548c:
// 0xfffffff007ff548c: cbz w0, #0xfffffff007ff549c
cbz w0, _n51_wifi_core_code_fffffff007ff549c
.globl _n51_wifi_core_code_fffffff007ff5490
_n51_wifi_core_code_fffffff007ff5490:
// 0xfffffff007ff5490: ldr w8, [x19, #0x1a28]
ldr w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff5494
_n51_wifi_core_code_fffffff007ff5494:
// 0xfffffff007ff5494: orr w8, w8, #0x10
orr w8, w8, #0x10
.globl _n51_wifi_core_code_fffffff007ff5498
_n51_wifi_core_code_fffffff007ff5498:
// 0xfffffff007ff5498: str w8, [x19, #0x1a28]
str w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff549c
_n51_wifi_core_code_fffffff007ff549c:
// 0xfffffff007ff549c: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff54a0
_n51_wifi_core_code_fffffff007ff54a0:
// 0xfffffff007ff54a0: add x0, x0, #0x611
adrp x0, L_n51_core_lifecycle_string_fffffff00724b611@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b611@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff54a4
_n51_wifi_core_code_fffffff007ff54a4:
// 0xfffffff007ff54a4: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff54a8
_n51_wifi_core_code_fffffff007ff54a8:
// 0xfffffff007ff54a8: sub x1, x29, #0x2c
sub x1, x29, #0x2c
.globl _n51_wifi_core_code_fffffff007ff54ac
_n51_wifi_core_code_fffffff007ff54ac:
// 0xfffffff007ff54ac: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff54b0
_n51_wifi_core_code_fffffff007ff54b0:
// 0xfffffff007ff54b0: cbz w0, #0xfffffff007ff54c0
cbz w0, _n51_wifi_core_code_fffffff007ff54c0
.globl _n51_wifi_core_code_fffffff007ff54b4
_n51_wifi_core_code_fffffff007ff54b4:
// 0xfffffff007ff54b4: ldr w8, [x19, #0x1a28]
ldr w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff54b8
_n51_wifi_core_code_fffffff007ff54b8:
// 0xfffffff007ff54b8: orr w8, w8, #0x20
orr w8, w8, #0x20
.globl _n51_wifi_core_code_fffffff007ff54bc
_n51_wifi_core_code_fffffff007ff54bc:
// 0xfffffff007ff54bc: str w8, [x19, #0x1a28]
str w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff54c0
_n51_wifi_core_code_fffffff007ff54c0:
// 0xfffffff007ff54c0: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff54c4
_n51_wifi_core_code_fffffff007ff54c4:
// 0xfffffff007ff54c4: add x0, x0, #0x620
adrp x0, L_n51_core_lifecycle_string_fffffff00724b620@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b620@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff54c8
_n51_wifi_core_code_fffffff007ff54c8:
// 0xfffffff007ff54c8: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff54cc
_n51_wifi_core_code_fffffff007ff54cc:
// 0xfffffff007ff54cc: sub x1, x29, #0x2c
sub x1, x29, #0x2c
.globl _n51_wifi_core_code_fffffff007ff54d0
_n51_wifi_core_code_fffffff007ff54d0:
// 0xfffffff007ff54d0: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff54d4
_n51_wifi_core_code_fffffff007ff54d4:
// 0xfffffff007ff54d4: cbz w0, #0xfffffff007ff54e4
cbz w0, _n51_wifi_core_code_fffffff007ff54e4
.globl _n51_wifi_core_code_fffffff007ff54d8
_n51_wifi_core_code_fffffff007ff54d8:
// 0xfffffff007ff54d8: ldr w8, [x19, #0x1a28]
ldr w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff54dc
_n51_wifi_core_code_fffffff007ff54dc:
// 0xfffffff007ff54dc: orr w8, w8, #0x18
orr w8, w8, #0x18
.globl _n51_wifi_core_code_fffffff007ff54e0
_n51_wifi_core_code_fffffff007ff54e0:
// 0xfffffff007ff54e0: str w8, [x19, #0x1a28]
str w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff54e4
_n51_wifi_core_code_fffffff007ff54e4:
// 0xfffffff007ff54e4: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff54e8
_n51_wifi_core_code_fffffff007ff54e8:
// 0xfffffff007ff54e8: add x0, x0, #0x636
adrp x0, L_n51_core_lifecycle_string_fffffff00724b636@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b636@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff54ec
_n51_wifi_core_code_fffffff007ff54ec:
// 0xfffffff007ff54ec: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff54f0
_n51_wifi_core_code_fffffff007ff54f0:
// 0xfffffff007ff54f0: sub x1, x29, #0x2c
sub x1, x29, #0x2c
.globl _n51_wifi_core_code_fffffff007ff54f4
_n51_wifi_core_code_fffffff007ff54f4:
// 0xfffffff007ff54f4: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff54f8
_n51_wifi_core_code_fffffff007ff54f8:
// 0xfffffff007ff54f8: cbz w0, #0xfffffff007ff5508
cbz w0, _n51_wifi_core_code_fffffff007ff5508
.globl _n51_wifi_core_code_fffffff007ff54fc
_n51_wifi_core_code_fffffff007ff54fc:
// 0xfffffff007ff54fc: ldr w8, [x19, #0x1a28]
ldr w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff5500
_n51_wifi_core_code_fffffff007ff5500:
// 0xfffffff007ff5500: orr w8, w8, #0x80
orr w8, w8, #0x80
.globl _n51_wifi_core_code_fffffff007ff5504
_n51_wifi_core_code_fffffff007ff5504:
// 0xfffffff007ff5504: str w8, [x19, #0x1a28]
str w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff5508
_n51_wifi_core_code_fffffff007ff5508:
// 0xfffffff007ff5508: str wzr, [x19, #0x420]
str wzr, [x19, #1088]
.globl _n51_wifi_core_code_fffffff007ff550c
_n51_wifi_core_code_fffffff007ff550c:
// 0xfffffff007ff550c: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff5510
_n51_wifi_core_code_fffffff007ff5510:
// 0xfffffff007ff5510: add x0, x0, #0x645
adrp x0, L_n51_core_lifecycle_string_fffffff00724b645@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b645@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5514
_n51_wifi_core_code_fffffff007ff5514:
// 0xfffffff007ff5514: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff5518
_n51_wifi_core_code_fffffff007ff5518:
// 0xfffffff007ff5518: sub x1, x29, #0x2c
sub x1, x29, #0x2c
.globl _n51_wifi_core_code_fffffff007ff551c
_n51_wifi_core_code_fffffff007ff551c:
// 0xfffffff007ff551c: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff5520
_n51_wifi_core_code_fffffff007ff5520:
// 0xfffffff007ff5520: cbz w0, #0xfffffff007ff5540
cbz w0, _n51_wifi_core_code_fffffff007ff5540
.globl _n51_wifi_core_code_fffffff007ff5524
_n51_wifi_core_code_fffffff007ff5524:
// 0xfffffff007ff5524: ldur w8, [x29, #-0x2c]
ldur w8, [x29, #-0x2c]
.globl _n51_wifi_core_code_fffffff007ff5528
_n51_wifi_core_code_fffffff007ff5528:
// 0xfffffff007ff5528: cbz w8, #0xfffffff007ff5534
cbz w8, _n51_wifi_core_code_fffffff007ff5534
.globl _n51_wifi_core_code_fffffff007ff552c
_n51_wifi_core_code_fffffff007ff552c:
// 0xfffffff007ff552c: str w8, [x19, #0x420]
str w8, [x19, #1088]
.globl _n51_wifi_core_code_fffffff007ff5530
_n51_wifi_core_code_fffffff007ff5530:
// 0xfffffff007ff5530: b #0xfffffff007ff5540
b _n51_wifi_core_code_fffffff007ff5540
.globl _n51_wifi_core_code_fffffff007ff5534
_n51_wifi_core_code_fffffff007ff5534:
// 0xfffffff007ff5534: ldr w8, [x19, #0x1a28]
ldr w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff5538
_n51_wifi_core_code_fffffff007ff5538:
// 0xfffffff007ff5538: orr w8, w8, #0x40
orr w8, w8, #0x40
.globl _n51_wifi_core_code_fffffff007ff553c
_n51_wifi_core_code_fffffff007ff553c:
// 0xfffffff007ff553c: str w8, [x19, #0x1a28]
str w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff5540
_n51_wifi_core_code_fffffff007ff5540:
// 0xfffffff007ff5540: stur wzr, [x29, #-0x30]
stur wzr, [x29, #-0x30]
.globl _n51_wifi_core_code_fffffff007ff5544
_n51_wifi_core_code_fffffff007ff5544:
// 0xfffffff007ff5544: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff5548
_n51_wifi_core_code_fffffff007ff5548:
// 0xfffffff007ff5548: add x0, x0, #0x658
adrp x0, L_n51_core_lifecycle_string_fffffff00724b658@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b658@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff554c
_n51_wifi_core_code_fffffff007ff554c:
// 0xfffffff007ff554c: mov w20, #4
mov w20, #4
.globl _n51_wifi_core_code_fffffff007ff5550
_n51_wifi_core_code_fffffff007ff5550:
// 0xfffffff007ff5550: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff5554
_n51_wifi_core_code_fffffff007ff5554:
// 0xfffffff007ff5554: sub x1, x29, #0x30
sub x1, x29, #0x30
.globl _n51_wifi_core_code_fffffff007ff5558
_n51_wifi_core_code_fffffff007ff5558:
// 0xfffffff007ff5558: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff555c
_n51_wifi_core_code_fffffff007ff555c:
// 0xfffffff007ff555c: cbz w0, #0xfffffff007ff558c
cbz w0, _n51_wifi_core_code_fffffff007ff558c
.globl _n51_wifi_core_code_fffffff007ff5560
_n51_wifi_core_code_fffffff007ff5560:
// 0xfffffff007ff5560: ldur w8, [x29, #-0x30]
ldur w8, [x29, #-0x30]
.globl _n51_wifi_core_code_fffffff007ff5564
_n51_wifi_core_code_fffffff007ff5564:
// 0xfffffff007ff5564: cbz w8, #0xfffffff007ff558c
cbz w8, _n51_wifi_core_code_fffffff007ff558c
.globl _n51_wifi_core_code_fffffff007ff5568
_n51_wifi_core_code_fffffff007ff5568:
// 0xfffffff007ff5568: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff556c
_n51_wifi_core_code_fffffff007ff556c:
// 0xfffffff007ff556c: cbz x0, #0xfffffff007ff5580
cbz x0, _n51_wifi_core_code_fffffff007ff5580
.globl _n51_wifi_core_code_fffffff007ff5570
_n51_wifi_core_code_fffffff007ff5570:
// 0xfffffff007ff5570: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff5574
_n51_wifi_core_code_fffffff007ff5574:
// 0xfffffff007ff5574: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff5578
_n51_wifi_core_code_fffffff007ff5578:
// 0xfffffff007ff5578: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff557c
_n51_wifi_core_code_fffffff007ff557c:
// 0xfffffff007ff557c: b.ge #0xfffffff007ff5798
b.ge _n51_wifi_core_code_fffffff007ff5798
.globl _n51_wifi_core_code_fffffff007ff5580
_n51_wifi_core_code_fffffff007ff5580:
// 0xfffffff007ff5580: ldr w8, [x19, #0x1a28]
ldr w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff5584
_n51_wifi_core_code_fffffff007ff5584:
// 0xfffffff007ff5584: orr w8, w8, #4
orr w8, w8, #4
.globl _n51_wifi_core_code_fffffff007ff5588
_n51_wifi_core_code_fffffff007ff5588:
// 0xfffffff007ff5588: str w8, [x19, #0x1a28]
str w8, [x19, #6728]
.globl _n51_wifi_core_code_fffffff007ff558c
_n51_wifi_core_code_fffffff007ff558c:
// 0xfffffff007ff558c: str w20, [x19, #0x424]
str w20, [x19, #1092]
.globl _n51_wifi_core_code_fffffff007ff5590
_n51_wifi_core_code_fffffff007ff5590:
// 0xfffffff007ff5590: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff5594
_n51_wifi_core_code_fffffff007ff5594:
// 0xfffffff007ff5594: add x0, x0, #0x690
adrp x0, L_n51_core_lifecycle_string_fffffff00724b690@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b690@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5598
_n51_wifi_core_code_fffffff007ff5598:
// 0xfffffff007ff5598: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff559c
_n51_wifi_core_code_fffffff007ff559c:
// 0xfffffff007ff559c: sub x1, x29, #0x2c
sub x1, x29, #0x2c
.globl _n51_wifi_core_code_fffffff007ff55a0
_n51_wifi_core_code_fffffff007ff55a0:
// 0xfffffff007ff55a0: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff55a4
_n51_wifi_core_code_fffffff007ff55a4:
// 0xfffffff007ff55a4: cbz w0, #0xfffffff007ff55b0
cbz w0, _n51_wifi_core_code_fffffff007ff55b0
.globl _n51_wifi_core_code_fffffff007ff55a8
_n51_wifi_core_code_fffffff007ff55a8:
// 0xfffffff007ff55a8: ldur w8, [x29, #-0x2c]
ldur w8, [x29, #-0x2c]
.globl _n51_wifi_core_code_fffffff007ff55ac
_n51_wifi_core_code_fffffff007ff55ac:
// 0xfffffff007ff55ac: str w8, [x19, #0x424]
str w8, [x19, #1092]
.globl _n51_wifi_core_code_fffffff007ff55b0
_n51_wifi_core_code_fffffff007ff55b0:
// 0xfffffff007ff55b0: mov w8, #0x1a18
mov w8, #0x1a18
.globl _n51_wifi_core_code_fffffff007ff55b4
_n51_wifi_core_code_fffffff007ff55b4:
// 0xfffffff007ff55b4: add x22, x19, x8
add x22, x19, #1, lsl #12
add x22, x22, #2616
.globl _n51_wifi_core_code_fffffff007ff55b8
_n51_wifi_core_code_fffffff007ff55b8:
// 0xfffffff007ff55b8: mov w20, #1
mov w20, #1
.globl _n51_wifi_core_code_fffffff007ff55bc
_n51_wifi_core_code_fffffff007ff55bc:
// 0xfffffff007ff55bc: strb w20, [x22]
strb w20, [x22]
.globl _n51_wifi_core_code_fffffff007ff55c0
_n51_wifi_core_code_fffffff007ff55c0:
// 0xfffffff007ff55c0: adrp x0, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff55c4
_n51_wifi_core_code_fffffff007ff55c4:
// 0xfffffff007ff55c4: add x0, x0, #0x6a8
adrp x0, L_n51_core_lifecycle_string_fffffff00724b6a8@PAGE
add x0, x0, L_n51_core_lifecycle_string_fffffff00724b6a8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff55c8
_n51_wifi_core_code_fffffff007ff55c8:
// 0xfffffff007ff55c8: mov w21, #4
mov w21, #4
.globl _n51_wifi_core_code_fffffff007ff55cc
_n51_wifi_core_code_fffffff007ff55cc:
// 0xfffffff007ff55cc: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff55d0
_n51_wifi_core_code_fffffff007ff55d0:
// 0xfffffff007ff55d0: sub x1, x29, #0x2c
sub x1, x29, #0x2c
.globl _n51_wifi_core_code_fffffff007ff55d4
_n51_wifi_core_code_fffffff007ff55d4:
// 0xfffffff007ff55d4: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff55d8
_n51_wifi_core_code_fffffff007ff55d8:
// 0xfffffff007ff55d8: cbz w0, #0xfffffff007ff55e0
cbz w0, _n51_wifi_core_code_fffffff007ff55e0
.globl _n51_wifi_core_code_fffffff007ff55dc
_n51_wifi_core_code_fffffff007ff55dc:
// 0xfffffff007ff55dc: strb wzr, [x22]
strb wzr, [x22]
.globl _n51_wifi_core_code_fffffff007ff55e0
_n51_wifi_core_code_fffffff007ff55e0:
// 0xfffffff007ff55e0: mov w8, #0x78
mov w8, #0x78
.globl _n51_wifi_core_code_fffffff007ff55e4
_n51_wifi_core_code_fffffff007ff55e4:
// 0xfffffff007ff55e4: str w8, [x19, #0xe0c]
str w8, [x19, #3628]
.globl _n51_wifi_core_code_fffffff007ff55e8
_n51_wifi_core_code_fffffff007ff55e8:
// 0xfffffff007ff55e8: str wzr, [x19, #0xdfc]
str wzr, [x19, #3612]
.globl _n51_wifi_core_code_fffffff007ff55ec
_n51_wifi_core_code_fffffff007ff55ec:
// 0xfffffff007ff55ec: str wzr, [x19, #0xd78]
str wzr, [x19, #3480]
.globl _n51_wifi_core_code_fffffff007ff55f0
_n51_wifi_core_code_fffffff007ff55f0:
// 0xfffffff007ff55f0: mov w8, #0x5f90
mov w8, #0x5f90
.globl _n51_wifi_core_code_fffffff007ff55f4
_n51_wifi_core_code_fffffff007ff55f4:
// 0xfffffff007ff55f4: movk w8, #1, lsl #16
movk w8, #1, lsl #16
.globl _n51_wifi_core_code_fffffff007ff55f8
_n51_wifi_core_code_fffffff007ff55f8:
// 0xfffffff007ff55f8: str w8, [x19, #0x1a04]
str w8, [x19, #6692]
.globl _n51_wifi_core_code_fffffff007ff55fc
_n51_wifi_core_code_fffffff007ff55fc:
// 0xfffffff007ff55fc: add x1, x19, #0xd70
add x1, x19, #3472
.globl _n51_wifi_core_code_fffffff007ff5600
_n51_wifi_core_code_fffffff007ff5600:
// 0xfffffff007ff5600: mov w0, #0x9400
mov w0, #0x9400
.globl _n51_wifi_core_code_fffffff007ff5604
_n51_wifi_core_code_fffffff007ff5604:
// 0xfffffff007ff5604: movk w0, #0x7735, lsl #16
movk w0, #0x7735, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5608
_n51_wifi_core_code_fffffff007ff5608:
// 0xfffffff007ff5608: bl #0xfffffff00775f250
bl _nanoseconds_to_absolutetime
.globl _n51_wifi_core_code_fffffff007ff560c
_n51_wifi_core_code_fffffff007ff560c:
// 0xfffffff007ff560c: movi d0, #0000000000000000
movi d0, #0000000000000000
.globl _n51_wifi_core_code_fffffff007ff5610
_n51_wifi_core_code_fffffff007ff5610:
// 0xfffffff007ff5610: mov w8, #0x1d7c
mov w8, #7580
.globl _n51_wifi_core_code_fffffff007ff5614
_n51_wifi_core_code_fffffff007ff5614:
// 0xfffffff007ff5614: str d0, [x19, x8]
str d0, [x19, x8]
.globl _n51_wifi_core_code_fffffff007ff5618
_n51_wifi_core_code_fffffff007ff5618:
// 0xfffffff007ff5618: str w20, [x19, #0x1b90]
str w20, [x19, #7088]
.globl _n51_wifi_core_code_fffffff007ff561c
_n51_wifi_core_code_fffffff007ff561c:
// 0xfffffff007ff561c: strb wzr, [x19, #0x521]
strb wzr, [x19, #1345]
.globl _n51_wifi_core_code_fffffff007ff5620
_n51_wifi_core_code_fffffff007ff5620:
// 0xfffffff007ff5620: add x8, x19, #0xd98
add x8, x19, #3512
.globl _n51_wifi_core_code_fffffff007ff5624
_n51_wifi_core_code_fffffff007ff5624:
// 0xfffffff007ff5624: adrp x9, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007ff5628
_n51_wifi_core_code_fffffff007ff5628:
// 0xfffffff007ff5628: ldr q1, [x9, #0xed0]
adrp x9, L_n51_core_lifecycle_constant_fffffff007043ed0@PAGE
add x9, x9, L_n51_core_lifecycle_constant_fffffff007043ed0@PAGEOFF
ldr q1, [x9]
.globl _n51_wifi_core_code_fffffff007ff562c
_n51_wifi_core_code_fffffff007ff562c:
// 0xfffffff007ff562c: str q1, [x8]
str q1, [x8]
.globl _n51_wifi_core_code_fffffff007ff5630
_n51_wifi_core_code_fffffff007ff5630:
// 0xfffffff007ff5630: mov w8, #0x5c00
mov w8, #0x5c00
.globl _n51_wifi_core_code_fffffff007ff5634
_n51_wifi_core_code_fffffff007ff5634:
// 0xfffffff007ff5634: movk w8, #0x526, lsl #16
movk w8, #0x526, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5638
_n51_wifi_core_code_fffffff007ff5638:
// 0xfffffff007ff5638: str w8, [x19, #0xda8]
str w8, [x19, #3528]
.globl _n51_wifi_core_code_fffffff007ff563c
_n51_wifi_core_code_fffffff007ff563c:
// 0xfffffff007ff563c: str xzr, [x19, #0xdb0]
str xzr, [x19, #3536]
.globl _n51_wifi_core_code_fffffff007ff5640
_n51_wifi_core_code_fffffff007ff5640:
// 0xfffffff007ff5640: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007ff5644
_n51_wifi_core_code_fffffff007ff5644:
// 0xfffffff007ff5644: ldr d1, [x8, #0xc58]
adrp x8, L_n51_core_lifecycle_constant_fffffff007043c58@PAGE
add x8, x8, L_n51_core_lifecycle_constant_fffffff007043c58@PAGEOFF
ldr d1, [x8]
.globl _n51_wifi_core_code_fffffff007ff5648
_n51_wifi_core_code_fffffff007ff5648:
// 0xfffffff007ff5648: str d1, [x19, #0xdb8]
str d1, [x19, #3544]
.globl _n51_wifi_core_code_fffffff007ff564c
_n51_wifi_core_code_fffffff007ff564c:
// 0xfffffff007ff564c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5650
_n51_wifi_core_code_fffffff007ff5650:
// 0xfffffff007ff5650: ldr q1, [x8, #0xee0]
adrp x8, L_n51_core_lifecycle_constant_fffffff007043ee0@PAGE
add x8, x8, L_n51_core_lifecycle_constant_fffffff007043ee0@PAGEOFF
ldr q1, [x8]
.globl _n51_wifi_core_code_fffffff007ff5654
_n51_wifi_core_code_fffffff007ff5654:
// 0xfffffff007ff5654: str q1, [x19, #0xdc0]
str q1, [x19, #3552]
.globl _n51_wifi_core_code_fffffff007ff5658
_n51_wifi_core_code_fffffff007ff5658:
// 0xfffffff007ff5658: str xzr, [x19, #0xdd8]
str xzr, [x19, #3576]
.globl _n51_wifi_core_code_fffffff007ff565c
_n51_wifi_core_code_fffffff007ff565c:
// 0xfffffff007ff565c: mov w8, #0xbba0
mov w8, #0xbba0
.globl _n51_wifi_core_code_fffffff007ff5660
_n51_wifi_core_code_fffffff007ff5660:
// 0xfffffff007ff5660: movk w8, #0xd, lsl #16
movk w8, #0xd, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5664
_n51_wifi_core_code_fffffff007ff5664:
// 0xfffffff007ff5664: str w8, [x19, #0xdd0]
str w8, [x19, #3568]
.globl _n51_wifi_core_code_fffffff007ff5668
_n51_wifi_core_code_fffffff007ff5668:
// 0xfffffff007ff5668: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff007ff566c
_n51_wifi_core_code_fffffff007ff566c:
// 0xfffffff007ff566c: ldr d1, [x8, #0xc60]
adrp x8, L_n51_core_lifecycle_constant_fffffff007043c60@PAGE
add x8, x8, L_n51_core_lifecycle_constant_fffffff007043c60@PAGEOFF
ldr d1, [x8]
.globl _n51_wifi_core_code_fffffff007ff5670
_n51_wifi_core_code_fffffff007ff5670:
// 0xfffffff007ff5670: str d1, [x19, #0xde0]
str d1, [x19, #3584]
.globl _n51_wifi_core_code_fffffff007ff5674
_n51_wifi_core_code_fffffff007ff5674:
// 0xfffffff007ff5674: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5678
_n51_wifi_core_code_fffffff007ff5678:
// 0xfffffff007ff5678: ldr d1, [x8, #0xc68]
adrp x8, L_n51_core_lifecycle_constant_fffffff007043c68@PAGE
add x8, x8, L_n51_core_lifecycle_constant_fffffff007043c68@PAGEOFF
ldr d1, [x8]
.globl _n51_wifi_core_code_fffffff007ff567c
_n51_wifi_core_code_fffffff007ff567c:
// 0xfffffff007ff567c: str d1, [x19, #0xe10]
str d1, [x19, #3632]
.globl _n51_wifi_core_code_fffffff007ff5680
_n51_wifi_core_code_fffffff007ff5680:
// 0xfffffff007ff5680: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff007ff5684
_n51_wifi_core_code_fffffff007ff5684:
// 0xfffffff007ff5684: str w8, [x19, #0xdf8]
str w8, [x19, #3608]
.globl _n51_wifi_core_code_fffffff007ff5688
_n51_wifi_core_code_fffffff007ff5688:
// 0xfffffff007ff5688: str w21, [x19, #0x1d78]
str w21, [x19, #7576]
.globl _n51_wifi_core_code_fffffff007ff568c
_n51_wifi_core_code_fffffff007ff568c:
// 0xfffffff007ff568c: add x8, x19, #0x9f4
add x8, x19, #2580
.globl _n51_wifi_core_code_fffffff007ff5690
_n51_wifi_core_code_fffffff007ff5690:
// 0xfffffff007ff5690: mov w9, #0x1af8
mov w9, #0x1af8
.globl _n51_wifi_core_code_fffffff007ff5694
_n51_wifi_core_code_fffffff007ff5694:
// 0xfffffff007ff5694: add x0, x19, x9
add x0, x19, #1, lsl #12
add x0, x0, #2840
.globl _n51_wifi_core_code_fffffff007ff5698
_n51_wifi_core_code_fffffff007ff5698:
// 0xfffffff007ff5698: str d0, [x8]
str d0, [x8]
.globl _n51_wifi_core_code_fffffff007ff569c
_n51_wifi_core_code_fffffff007ff569c:
// 0xfffffff007ff569c: mov w2, #0x20
mov w2, #0x20
.globl _n51_wifi_core_code_fffffff007ff56a0
_n51_wifi_core_code_fffffff007ff56a0:
// 0xfffffff007ff56a0: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff56a4
_n51_wifi_core_code_fffffff007ff56a4:
// 0xfffffff007ff56a4: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007ff56a8
_n51_wifi_core_code_fffffff007ff56a8:
// 0xfffffff007ff56a8: mov w8, #0x1b20
mov w8, #0x1b20
.globl _n51_wifi_core_code_fffffff007ff56ac
_n51_wifi_core_code_fffffff007ff56ac:
// 0xfffffff007ff56ac: add x0, x19, x8
add x0, x19, #1, lsl #12
add x0, x0, #2880
.globl _n51_wifi_core_code_fffffff007ff56b0
_n51_wifi_core_code_fffffff007ff56b0:
// 0xfffffff007ff56b0: mov w2, #0x20
mov w2, #0x20
.globl _n51_wifi_core_code_fffffff007ff56b4
_n51_wifi_core_code_fffffff007ff56b4:
// 0xfffffff007ff56b4: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff56b8
_n51_wifi_core_code_fffffff007ff56b8:
// 0xfffffff007ff56b8: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007ff56bc
_n51_wifi_core_code_fffffff007ff56bc:
// 0xfffffff007ff56bc: str wzr, [x19, #0x1b18]
str wzr, [x19, #6968]
.globl _n51_wifi_core_code_fffffff007ff56c0
_n51_wifi_core_code_fffffff007ff56c0:
// 0xfffffff007ff56c0: str wzr, [x19, #0x1b40]
str wzr, [x19, #7008]
.globl _n51_wifi_core_code_fffffff007ff56c4
_n51_wifi_core_code_fffffff007ff56c4:
// 0xfffffff007ff56c4: mov w8, #0x14
mov w8, #0x14
.globl _n51_wifi_core_code_fffffff007ff56c8
_n51_wifi_core_code_fffffff007ff56c8:
// 0xfffffff007ff56c8: str w8, [x19, #0x1d60]
str w8, [x19, #7552]
.globl _n51_wifi_core_code_fffffff007ff56cc
_n51_wifi_core_code_fffffff007ff56cc:
// 0xfffffff007ff56cc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff56d0
_n51_wifi_core_code_fffffff007ff56d0:
// 0xfffffff007ff56d0: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff56d4
_n51_wifi_core_code_fffffff007ff56d4:
// 0xfffffff007ff56d4: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ff56d8
_n51_wifi_core_code_fffffff007ff56d8:
// 0xfffffff007ff56d8: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ff56dc
_n51_wifi_core_code_fffffff007ff56dc:
// 0xfffffff007ff56dc: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ff56e0
_n51_wifi_core_code_fffffff007ff56e0:
// 0xfffffff007ff56e0: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff56e4
_n51_wifi_core_code_fffffff007ff56e4:
// 0xfffffff007ff56e4: adrp x8, #0xfffffff0087ca000
nop
.globl _n51_wifi_core_code_fffffff007ff56e8
_n51_wifi_core_code_fffffff007ff56e8:
// 0xfffffff007ff56e8: ldr x21, [x8, #0x140]
adrp x8, L_n51_core_lifecycle_constant_fffffff0087ca140@PAGE
add x8, x8, L_n51_core_lifecycle_constant_fffffff0087ca140@PAGEOFF
ldr x21, [x8]
.globl _n51_wifi_core_code_fffffff007ff56ec
_n51_wifi_core_code_fffffff007ff56ec:
// 0xfffffff007ff56ec: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff56f0
_n51_wifi_core_code_fffffff007ff56f0:
// 0xfffffff007ff56f0: ldr x22, [x8, #0x148]
adrp x8, L_n51_core_lifecycle_constant_fffffff0087ca148@PAGE
add x8, x8, L_n51_core_lifecycle_constant_fffffff0087ca148@PAGEOFF
ldr x22, [x8]
.globl _n51_wifi_core_code_fffffff007ff56f4
_n51_wifi_core_code_fffffff007ff56f4:
// 0xfffffff007ff56f4: bl #0xfffffff00803293c
bl _n51_wifi_core_code_fffffff00803293c
.globl _n51_wifi_core_code_fffffff007ff56f8
_n51_wifi_core_code_fffffff007ff56f8:
// 0xfffffff007ff56f8: adrp x8, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff007ff56fc
_n51_wifi_core_code_fffffff007ff56fc:
// 0xfffffff007ff56fc: add x8, x8, #0x73b
adrp x8, L_n51_core_lifecycle_string_fffffff0071c973b@PAGE
add x8, x8, L_n51_core_lifecycle_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5700
_n51_wifi_core_code_fffffff007ff5700:
// 0xfffffff007ff5700: adrp x9, #0xfffffff00723f000
nop
.globl _n51_wifi_core_code_fffffff007ff5704
_n51_wifi_core_code_fffffff007ff5704:
// 0xfffffff007ff5704: add x9, x9, #0xf91
adrp x9, L_n51_core_lifecycle_string_fffffff00723ff91@PAGE
add x9, x9, L_n51_core_lifecycle_string_fffffff00723ff91@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5708
_n51_wifi_core_code_fffffff007ff5708:
// 0xfffffff007ff5708: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff007ff570c
_n51_wifi_core_code_fffffff007ff570c:
// 0xfffffff007ff570c: csel x8, x9, x8, ne
csel x8, x9, x8, ne
.globl _n51_wifi_core_code_fffffff007ff5710
_n51_wifi_core_code_fffffff007ff5710:
// 0xfffffff007ff5710: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff5714
_n51_wifi_core_code_fffffff007ff5714:
// 0xfffffff007ff5714: adrp x8, #0xfffffff00723f000
nop
.globl _n51_wifi_core_code_fffffff007ff5718
_n51_wifi_core_code_fffffff007ff5718:
// 0xfffffff007ff5718: add x8, x8, #0xfcb
adrp x8, L_n51_core_lifecycle_string_fffffff00723ffcb@PAGE
add x8, x8, L_n51_core_lifecycle_string_fffffff00723ffcb@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff571c
_n51_wifi_core_code_fffffff007ff571c:
// 0xfffffff007ff571c: adrp x9, #0xfffffff00723f000
nop
.globl _n51_wifi_core_code_fffffff007ff5720
_n51_wifi_core_code_fffffff007ff5720:
// 0xfffffff007ff5720: add x9, x9, #0xfb6
adrp x9, L_n51_core_lifecycle_string_fffffff00723ffb6@PAGE
add x9, x9, L_n51_core_lifecycle_string_fffffff00723ffb6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5724
_n51_wifi_core_code_fffffff007ff5724:
// 0xfffffff007ff5724: stp x22, x8, [sp, #0x20]
stp x22, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff5728
_n51_wifi_core_code_fffffff007ff5728:
// 0xfffffff007ff5728: stp x21, x9, [sp, #0x10]
stp x21, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff572c
_n51_wifi_core_code_fffffff007ff572c:
// 0xfffffff007ff572c: mov w8, #0x289
mov w8, #0x289
.globl _n51_wifi_core_code_fffffff007ff5730
_n51_wifi_core_code_fffffff007ff5730:
// 0xfffffff007ff5730: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007ff5734
_n51_wifi_core_code_fffffff007ff5734:
// 0xfffffff007ff5734: add x9, x9, #0x888
adrp x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5738
_n51_wifi_core_code_fffffff007ff5738:
// 0xfffffff007ff5738: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff573c
_n51_wifi_core_code_fffffff007ff573c:
// 0xfffffff007ff573c: add x1, x1, #0x4cf
adrp x1, L_n51_core_lifecycle_string_fffffff00724b4cf@PAGE
add x1, x1, L_n51_core_lifecycle_string_fffffff00724b4cf@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5740
_n51_wifi_core_code_fffffff007ff5740:
// 0xfffffff007ff5740: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff5744
_n51_wifi_core_code_fffffff007ff5744:
// 0xfffffff007ff5744: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff5748
_n51_wifi_core_code_fffffff007ff5748:
// 0xfffffff007ff5748: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff574c
_n51_wifi_core_code_fffffff007ff574c:
// 0xfffffff007ff574c: b #0xfffffff007ff5270
b _n51_wifi_core_code_fffffff007ff5270
.globl _n51_wifi_core_code_fffffff007ff5750
_n51_wifi_core_code_fffffff007ff5750:
// 0xfffffff007ff5750: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff007ff5754
_n51_wifi_core_code_fffffff007ff5754:
// 0xfffffff007ff5754: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff5758
_n51_wifi_core_code_fffffff007ff5758:
// 0xfffffff007ff5758: mov w8, #0x2a3
mov w8, #0x2a3
.globl _n51_wifi_core_code_fffffff007ff575c
_n51_wifi_core_code_fffffff007ff575c:
// 0xfffffff007ff575c: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007ff5760
_n51_wifi_core_code_fffffff007ff5760:
// 0xfffffff007ff5760: add x9, x9, #0x888
adrp x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5764
_n51_wifi_core_code_fffffff007ff5764:
// 0xfffffff007ff5764: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff5768
_n51_wifi_core_code_fffffff007ff5768:
// 0xfffffff007ff5768: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff576c
_n51_wifi_core_code_fffffff007ff576c:
// 0xfffffff007ff576c: add x1, x1, #0x56c
adrp x1, L_n51_core_lifecycle_string_fffffff00724b56c@PAGE
add x1, x1, L_n51_core_lifecycle_string_fffffff00724b56c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5770
_n51_wifi_core_code_fffffff007ff5770:
// 0xfffffff007ff5770: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff5774
_n51_wifi_core_code_fffffff007ff5774:
// 0xfffffff007ff5774: b #0xfffffff007ff53a4
b _n51_wifi_core_code_fffffff007ff53a4
.globl _n51_wifi_core_code_fffffff007ff5778
_n51_wifi_core_code_fffffff007ff5778:
// 0xfffffff007ff5778: mov w8, #0x2af
mov w8, #0x2af
.globl _n51_wifi_core_code_fffffff007ff577c
_n51_wifi_core_code_fffffff007ff577c:
// 0xfffffff007ff577c: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007ff5780
_n51_wifi_core_code_fffffff007ff5780:
// 0xfffffff007ff5780: add x9, x9, #0x888
adrp x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5784
_n51_wifi_core_code_fffffff007ff5784:
// 0xfffffff007ff5784: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff5788
_n51_wifi_core_code_fffffff007ff5788:
// 0xfffffff007ff5788: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff578c
_n51_wifi_core_code_fffffff007ff578c:
// 0xfffffff007ff578c: add x1, x1, #0x5d0
adrp x1, L_n51_core_lifecycle_string_fffffff00724b5d0@PAGE
add x1, x1, L_n51_core_lifecycle_string_fffffff00724b5d0@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5790
_n51_wifi_core_code_fffffff007ff5790:
// 0xfffffff007ff5790: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff5794
_n51_wifi_core_code_fffffff007ff5794:
// 0xfffffff007ff5794: b #0xfffffff007ff5448
b _n51_wifi_core_code_fffffff007ff5448
.globl _n51_wifi_core_code_fffffff007ff5798
_n51_wifi_core_code_fffffff007ff5798:
// 0xfffffff007ff5798: mov w8, #0x2d0
mov w8, #0x2d0
.globl _n51_wifi_core_code_fffffff007ff579c
_n51_wifi_core_code_fffffff007ff579c:
// 0xfffffff007ff579c: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007ff57a0
_n51_wifi_core_code_fffffff007ff57a0:
// 0xfffffff007ff57a0: add x9, x9, #0x888
adrp x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff57a4
_n51_wifi_core_code_fffffff007ff57a4:
// 0xfffffff007ff57a4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff57a8
_n51_wifi_core_code_fffffff007ff57a8:
// 0xfffffff007ff57a8: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff57ac
_n51_wifi_core_code_fffffff007ff57ac:
// 0xfffffff007ff57ac: add x1, x1, #0x670
adrp x1, L_n51_core_lifecycle_string_fffffff00724b670@PAGE
add x1, x1, L_n51_core_lifecycle_string_fffffff00724b670@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff57b0
_n51_wifi_core_code_fffffff007ff57b0:
// 0xfffffff007ff57b0: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff57b4
_n51_wifi_core_code_fffffff007ff57b4:
// 0xfffffff007ff57b4: b #0xfffffff007ff5580
b _n51_wifi_core_code_fffffff007ff5580
.globl _n51_wifi_core_code_fffffff007ff57b8
_n51_wifi_core_code_fffffff007ff57b8:
// 0xfffffff007ff57b8: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff57bc
_n51_wifi_core_code_fffffff007ff57bc:
// 0xfffffff007ff57bc: mov w8, #0x29e
mov w8, #0x29e
.globl _n51_wifi_core_code_fffffff007ff57c0
_n51_wifi_core_code_fffffff007ff57c0:
// 0xfffffff007ff57c0: adrp x9, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007ff57c4
_n51_wifi_core_code_fffffff007ff57c4:
// 0xfffffff007ff57c4: add x9, x9, #0x888
adrp x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGE
add x9, x9, L_n51_core_lifecycle_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff57c8
_n51_wifi_core_code_fffffff007ff57c8:
// 0xfffffff007ff57c8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff57cc
_n51_wifi_core_code_fffffff007ff57cc:
// 0xfffffff007ff57cc: adrp x1, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007ff57d0
_n51_wifi_core_code_fffffff007ff57d0:
// 0xfffffff007ff57d0: add x1, x1, #0x529
adrp x1, L_n51_core_lifecycle_string_fffffff00724b529@PAGE
add x1, x1, L_n51_core_lifecycle_string_fffffff00724b529@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff57d4
_n51_wifi_core_code_fffffff007ff57d4:
// 0xfffffff007ff57d4: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff57d8
_n51_wifi_core_code_fffffff007ff57d8:
// 0xfffffff007ff57d8: b #0xfffffff007ff536c
b _n51_wifi_core_code_fffffff007ff536c
.globl _n51_wifi_core_code_fffffff007ff86c8
_n51_wifi_core_code_fffffff007ff86c8:
// 0xfffffff007ff86c8: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007ff86cc
_n51_wifi_core_code_fffffff007ff86cc:
// 0xfffffff007ff86cc: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff86d0
_n51_wifi_core_code_fffffff007ff86d0:
// 0xfffffff007ff86d0: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007ff86d4
_n51_wifi_core_code_fffffff007ff86d4:
// 0xfffffff007ff86d4: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff007ff86d8
_n51_wifi_core_code_fffffff007ff86d8:
// 0xfffffff007ff86d8: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff86dc
_n51_wifi_core_code_fffffff007ff86dc:
// 0xfffffff007ff86dc: ldr x0, [x0, #0xa10]
ldr x0, [x0, #2608]
.globl _n51_wifi_core_code_fffffff007ff86e0
_n51_wifi_core_code_fffffff007ff86e0:
// 0xfffffff007ff86e0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff86e4
_n51_wifi_core_code_fffffff007ff86e4:
// 0xfffffff007ff86e4: bl #0xfffffff007c5b1c0
bl __ZN9IOService26deRegisterInterestedDriverEPS_
.globl _n51_wifi_core_code_fffffff007ff86e8
_n51_wifi_core_code_fffffff007ff86e8:
// 0xfffffff007ff86e8: ldr x0, [x20, #0xa10]
ldr x0, [x20, #2608]
.globl _n51_wifi_core_code_fffffff007ff86ec
_n51_wifi_core_code_fffffff007ff86ec:
// 0xfffffff007ff86ec: ldr x2, [x20, #0xaa8]
ldr x2, [x20, #2760]
.globl _n51_wifi_core_code_fffffff007ff86f0
_n51_wifi_core_code_fffffff007ff86f0:
// 0xfffffff007ff86f0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff86f4
_n51_wifi_core_code_fffffff007ff86f4:
// 0xfffffff007ff86f4: ldr x8, [x8, #0x578]
ldr x8, [x8, #1408]
.globl _n51_wifi_core_code_fffffff007ff86f8
_n51_wifi_core_code_fffffff007ff86f8:
// 0xfffffff007ff86f8: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff86fc
_n51_wifi_core_code_fffffff007ff86fc:
// 0xfffffff007ff86fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8700
_n51_wifi_core_code_fffffff007ff8700:
// 0xfffffff007ff8700: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff8704
_n51_wifi_core_code_fffffff007ff8704:
// 0xfffffff007ff8704: bl #0xfffffff00801b400
bl _n51_wifi_core_code_fffffff00801b400
.globl _n51_wifi_core_code_fffffff007ff8708
_n51_wifi_core_code_fffffff007ff8708:
// 0xfffffff007ff8708: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff870c
_n51_wifi_core_code_fffffff007ff870c:
// 0xfffffff007ff870c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff8710
_n51_wifi_core_code_fffffff007ff8710:
// 0xfffffff007ff8710: ldr x2, [x8, #0x610]
adrp x8, L_n51_core_lifecycle_constant_fffffff00747b610@PAGE
add x8, x8, L_n51_core_lifecycle_constant_fffffff00747b610@PAGEOFF
ldr x2, [x8]
.globl _n51_wifi_core_code_fffffff007ff8714
_n51_wifi_core_code_fffffff007ff8714:
// 0xfffffff007ff8714: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff8718
_n51_wifi_core_code_fffffff007ff8718:
// 0xfffffff007ff8718: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff871c
_n51_wifi_core_code_fffffff007ff871c:
// 0xfffffff007ff871c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8720
_n51_wifi_core_code_fffffff007ff8720:
// 0xfffffff007ff8720: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007ff8724
_n51_wifi_core_code_fffffff007ff8724:
// 0xfffffff007ff8724: br x2
br x2
.globl _n51_wifi_core_code_fffffff00801b400
_n51_wifi_core_code_fffffff00801b400:
// 0xfffffff00801b400: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00801b404
_n51_wifi_core_code_fffffff00801b404:
// 0xfffffff00801b404: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801b408
_n51_wifi_core_code_fffffff00801b408:
// 0xfffffff00801b408: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00801b40c
_n51_wifi_core_code_fffffff00801b40c:
// 0xfffffff00801b40c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00801b410
_n51_wifi_core_code_fffffff00801b410:
// 0xfffffff00801b410: ldr x0, [x0, #0xa90]
ldr x0, [x0, #2736]
.globl _n51_wifi_core_code_fffffff00801b414
_n51_wifi_core_code_fffffff00801b414:
// 0xfffffff00801b414: cbz x0, #0xfffffff00801b424
cbz x0, _n51_wifi_core_code_fffffff00801b424
.globl _n51_wifi_core_code_fffffff00801b418
_n51_wifi_core_code_fffffff00801b418:
// 0xfffffff00801b418: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b41c
_n51_wifi_core_code_fffffff00801b41c:
// 0xfffffff00801b41c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b420
_n51_wifi_core_code_fffffff00801b420:
// 0xfffffff00801b420: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b424
_n51_wifi_core_code_fffffff00801b424:
// 0xfffffff00801b424: str xzr, [x19, #0xa90]
str xzr, [x19, #2736]
.globl _n51_wifi_core_code_fffffff00801b428
_n51_wifi_core_code_fffffff00801b428:
// 0xfffffff00801b428: ldr x0, [x19, #0x1dc8]
ldr x0, [x19, #7656]
.globl _n51_wifi_core_code_fffffff00801b42c
_n51_wifi_core_code_fffffff00801b42c:
// 0xfffffff00801b42c: cbz x0, #0xfffffff00801b43c
cbz x0, _n51_wifi_core_code_fffffff00801b43c
.globl _n51_wifi_core_code_fffffff00801b430
_n51_wifi_core_code_fffffff00801b430:
// 0xfffffff00801b430: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b434
_n51_wifi_core_code_fffffff00801b434:
// 0xfffffff00801b434: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b438
_n51_wifi_core_code_fffffff00801b438:
// 0xfffffff00801b438: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b43c
_n51_wifi_core_code_fffffff00801b43c:
// 0xfffffff00801b43c: str xzr, [x19, #0x1dc8]
str xzr, [x19, #7656]
.globl _n51_wifi_core_code_fffffff00801b440
_n51_wifi_core_code_fffffff00801b440:
// 0xfffffff00801b440: ldr x0, [x19, #0x690]
ldr x0, [x19, #1712]
.globl _n51_wifi_core_code_fffffff00801b444
_n51_wifi_core_code_fffffff00801b444:
// 0xfffffff00801b444: cbz x0, #0xfffffff00801b454
cbz x0, _n51_wifi_core_code_fffffff00801b454
.globl _n51_wifi_core_code_fffffff00801b448
_n51_wifi_core_code_fffffff00801b448:
// 0xfffffff00801b448: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b44c
_n51_wifi_core_code_fffffff00801b44c:
// 0xfffffff00801b44c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b450
_n51_wifi_core_code_fffffff00801b450:
// 0xfffffff00801b450: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b454
_n51_wifi_core_code_fffffff00801b454:
// 0xfffffff00801b454: str xzr, [x19, #0x690]
str xzr, [x19, #1712]
.globl _n51_wifi_core_code_fffffff00801b458
_n51_wifi_core_code_fffffff00801b458:
// 0xfffffff00801b458: ldr x0, [x19, #0x8a0]
ldr x0, [x19, #2240]
.globl _n51_wifi_core_code_fffffff00801b45c
_n51_wifi_core_code_fffffff00801b45c:
// 0xfffffff00801b45c: cbz x0, #0xfffffff00801b478
cbz x0, _n51_wifi_core_code_fffffff00801b478
.globl _n51_wifi_core_code_fffffff00801b460
_n51_wifi_core_code_fffffff00801b460:
// 0xfffffff00801b460: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b464
_n51_wifi_core_code_fffffff00801b464:
// 0xfffffff00801b464: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b468
_n51_wifi_core_code_fffffff00801b468:
// 0xfffffff00801b468: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b46c
_n51_wifi_core_code_fffffff00801b46c:
// 0xfffffff00801b46c: add x8, x19, #0x898
add x8, x19, #2232
.globl _n51_wifi_core_code_fffffff00801b470
_n51_wifi_core_code_fffffff00801b470:
// 0xfffffff00801b470: movi v0.16b, #0
movi v0.16b, #0
.globl _n51_wifi_core_code_fffffff00801b474
_n51_wifi_core_code_fffffff00801b474:
// 0xfffffff00801b474: str q0, [x8]
str q0, [x8]
.globl _n51_wifi_core_code_fffffff00801b478
_n51_wifi_core_code_fffffff00801b478:
// 0xfffffff00801b478: ldr x0, [x19, #0xd18]
ldr x0, [x19, #3384]
.globl _n51_wifi_core_code_fffffff00801b47c
_n51_wifi_core_code_fffffff00801b47c:
// 0xfffffff00801b47c: cbz x0, #0xfffffff00801b48c
cbz x0, _n51_wifi_core_code_fffffff00801b48c
.globl _n51_wifi_core_code_fffffff00801b480
_n51_wifi_core_code_fffffff00801b480:
// 0xfffffff00801b480: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b484
_n51_wifi_core_code_fffffff00801b484:
// 0xfffffff00801b484: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b488
_n51_wifi_core_code_fffffff00801b488:
// 0xfffffff00801b488: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b48c
_n51_wifi_core_code_fffffff00801b48c:
// 0xfffffff00801b48c: str xzr, [x19, #0xd18]
str xzr, [x19, #3384]
.globl _n51_wifi_core_code_fffffff00801b490
_n51_wifi_core_code_fffffff00801b490:
// 0xfffffff00801b490: ldr x0, [x19, #0xa60]
ldr x0, [x19, #2688]
.globl _n51_wifi_core_code_fffffff00801b494
_n51_wifi_core_code_fffffff00801b494:
// 0xfffffff00801b494: cbz x0, #0xfffffff00801b4a4
cbz x0, _n51_wifi_core_code_fffffff00801b4a4
.globl _n51_wifi_core_code_fffffff00801b498
_n51_wifi_core_code_fffffff00801b498:
// 0xfffffff00801b498: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b49c
_n51_wifi_core_code_fffffff00801b49c:
// 0xfffffff00801b49c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b4a0
_n51_wifi_core_code_fffffff00801b4a0:
// 0xfffffff00801b4a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b4a4
_n51_wifi_core_code_fffffff00801b4a4:
// 0xfffffff00801b4a4: str xzr, [x19, #0xa60]
str xzr, [x19, #2688]
.globl _n51_wifi_core_code_fffffff00801b4a8
_n51_wifi_core_code_fffffff00801b4a8:
// 0xfffffff00801b4a8: ldr x0, [x19, #0xa50]
ldr x0, [x19, #2672]
.globl _n51_wifi_core_code_fffffff00801b4ac
_n51_wifi_core_code_fffffff00801b4ac:
// 0xfffffff00801b4ac: cbz x0, #0xfffffff00801b4bc
cbz x0, _n51_wifi_core_code_fffffff00801b4bc
.globl _n51_wifi_core_code_fffffff00801b4b0
_n51_wifi_core_code_fffffff00801b4b0:
// 0xfffffff00801b4b0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b4b4
_n51_wifi_core_code_fffffff00801b4b4:
// 0xfffffff00801b4b4: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b4b8
_n51_wifi_core_code_fffffff00801b4b8:
// 0xfffffff00801b4b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b4bc
_n51_wifi_core_code_fffffff00801b4bc:
// 0xfffffff00801b4bc: str xzr, [x19, #0xa50]
str xzr, [x19, #2672]
.globl _n51_wifi_core_code_fffffff00801b4c0
_n51_wifi_core_code_fffffff00801b4c0:
// 0xfffffff00801b4c0: ldr x0, [x19, #0xa48]
ldr x0, [x19, #2664]
.globl _n51_wifi_core_code_fffffff00801b4c4
_n51_wifi_core_code_fffffff00801b4c4:
// 0xfffffff00801b4c4: cbz x0, #0xfffffff00801b4d4
cbz x0, _n51_wifi_core_code_fffffff00801b4d4
.globl _n51_wifi_core_code_fffffff00801b4c8
_n51_wifi_core_code_fffffff00801b4c8:
// 0xfffffff00801b4c8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b4cc
_n51_wifi_core_code_fffffff00801b4cc:
// 0xfffffff00801b4cc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b4d0
_n51_wifi_core_code_fffffff00801b4d0:
// 0xfffffff00801b4d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b4d4
_n51_wifi_core_code_fffffff00801b4d4:
// 0xfffffff00801b4d4: str xzr, [x19, #0xa48]
str xzr, [x19, #2664]
.globl _n51_wifi_core_code_fffffff00801b4d8
_n51_wifi_core_code_fffffff00801b4d8:
// 0xfffffff00801b4d8: ldr x0, [x19, #0xa40]
ldr x0, [x19, #2656]
.globl _n51_wifi_core_code_fffffff00801b4dc
_n51_wifi_core_code_fffffff00801b4dc:
// 0xfffffff00801b4dc: cbz x0, #0xfffffff00801b4ec
cbz x0, _n51_wifi_core_code_fffffff00801b4ec
.globl _n51_wifi_core_code_fffffff00801b4e0
_n51_wifi_core_code_fffffff00801b4e0:
// 0xfffffff00801b4e0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b4e4
_n51_wifi_core_code_fffffff00801b4e4:
// 0xfffffff00801b4e4: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b4e8
_n51_wifi_core_code_fffffff00801b4e8:
// 0xfffffff00801b4e8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b4ec
_n51_wifi_core_code_fffffff00801b4ec:
// 0xfffffff00801b4ec: str xzr, [x19, #0xa40]
str xzr, [x19, #2656]
.globl _n51_wifi_core_code_fffffff00801b4f0
_n51_wifi_core_code_fffffff00801b4f0:
// 0xfffffff00801b4f0: ldr x0, [x19, #0xa28]
ldr x0, [x19, #2632]
.globl _n51_wifi_core_code_fffffff00801b4f4
_n51_wifi_core_code_fffffff00801b4f4:
// 0xfffffff00801b4f4: cbz x0, #0xfffffff00801b504
cbz x0, _n51_wifi_core_code_fffffff00801b504
.globl _n51_wifi_core_code_fffffff00801b4f8
_n51_wifi_core_code_fffffff00801b4f8:
// 0xfffffff00801b4f8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b4fc
_n51_wifi_core_code_fffffff00801b4fc:
// 0xfffffff00801b4fc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b500
_n51_wifi_core_code_fffffff00801b500:
// 0xfffffff00801b500: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b504
_n51_wifi_core_code_fffffff00801b504:
// 0xfffffff00801b504: str xzr, [x19, #0xa28]
str xzr, [x19, #2632]
.globl _n51_wifi_core_code_fffffff00801b508
_n51_wifi_core_code_fffffff00801b508:
// 0xfffffff00801b508: ldr x0, [x19, #0xa38]
ldr x0, [x19, #2648]
.globl _n51_wifi_core_code_fffffff00801b50c
_n51_wifi_core_code_fffffff00801b50c:
// 0xfffffff00801b50c: cbz x0, #0xfffffff00801b550
cbz x0, _n51_wifi_core_code_fffffff00801b550
.globl _n51_wifi_core_code_fffffff00801b510
_n51_wifi_core_code_fffffff00801b510:
// 0xfffffff00801b510: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b514
_n51_wifi_core_code_fffffff00801b514:
// 0xfffffff00801b514: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff00801b518
_n51_wifi_core_code_fffffff00801b518:
// 0xfffffff00801b518: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b51c
_n51_wifi_core_code_fffffff00801b51c:
// 0xfffffff00801b51c: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00801b520
_n51_wifi_core_code_fffffff00801b520:
// 0xfffffff00801b520: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00801b524
_n51_wifi_core_code_fffffff00801b524:
// 0xfffffff00801b524: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00801b528
_n51_wifi_core_code_fffffff00801b528:
// 0xfffffff00801b528: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b52c
_n51_wifi_core_code_fffffff00801b52c:
// 0xfffffff00801b52c: ldr x1, [x19, #0xa38]
ldr x1, [x19, #2648]
.globl _n51_wifi_core_code_fffffff00801b530
_n51_wifi_core_code_fffffff00801b530:
// 0xfffffff00801b530: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b534
_n51_wifi_core_code_fffffff00801b534:
// 0xfffffff00801b534: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff00801b538
_n51_wifi_core_code_fffffff00801b538:
// 0xfffffff00801b538: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b53c
_n51_wifi_core_code_fffffff00801b53c:
// 0xfffffff00801b53c: ldr x0, [x19, #0xa38]
ldr x0, [x19, #2648]
.globl _n51_wifi_core_code_fffffff00801b540
_n51_wifi_core_code_fffffff00801b540:
// 0xfffffff00801b540: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b544
_n51_wifi_core_code_fffffff00801b544:
// 0xfffffff00801b544: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b548
_n51_wifi_core_code_fffffff00801b548:
// 0xfffffff00801b548: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b54c
_n51_wifi_core_code_fffffff00801b54c:
// 0xfffffff00801b54c: str xzr, [x19, #0xa38]
str xzr, [x19, #2648]
.globl _n51_wifi_core_code_fffffff00801b550
_n51_wifi_core_code_fffffff00801b550:
// 0xfffffff00801b550: ldr x0, [x19, #0xa30]
ldr x0, [x19, #2640]
.globl _n51_wifi_core_code_fffffff00801b554
_n51_wifi_core_code_fffffff00801b554:
// 0xfffffff00801b554: cbz x0, #0xfffffff00801b564
cbz x0, _n51_wifi_core_code_fffffff00801b564
.globl _n51_wifi_core_code_fffffff00801b558
_n51_wifi_core_code_fffffff00801b558:
// 0xfffffff00801b558: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b55c
_n51_wifi_core_code_fffffff00801b55c:
// 0xfffffff00801b55c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b560
_n51_wifi_core_code_fffffff00801b560:
// 0xfffffff00801b560: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b564
_n51_wifi_core_code_fffffff00801b564:
// 0xfffffff00801b564: str xzr, [x19, #0xa30]
str xzr, [x19, #2640]
.globl _n51_wifi_core_code_fffffff00801b568
_n51_wifi_core_code_fffffff00801b568:
// 0xfffffff00801b568: ldr x0, [x19, #0xa00]
ldr x0, [x19, #2592]
.globl _n51_wifi_core_code_fffffff00801b56c
_n51_wifi_core_code_fffffff00801b56c:
// 0xfffffff00801b56c: cbz x0, #0xfffffff00801b588
cbz x0, _n51_wifi_core_code_fffffff00801b588
.globl _n51_wifi_core_code_fffffff00801b570
_n51_wifi_core_code_fffffff00801b570:
// 0xfffffff00801b570: bl #0xfffffff008075ca8
bl _n51_wifi_core_code_fffffff008075ca8
.globl _n51_wifi_core_code_fffffff00801b574
_n51_wifi_core_code_fffffff00801b574:
// 0xfffffff00801b574: ldr x0, [x19, #0xa00]
ldr x0, [x19, #2592]
.globl _n51_wifi_core_code_fffffff00801b578
_n51_wifi_core_code_fffffff00801b578:
// 0xfffffff00801b578: cbz x0, #0xfffffff00801b588
cbz x0, _n51_wifi_core_code_fffffff00801b588
.globl _n51_wifi_core_code_fffffff00801b57c
_n51_wifi_core_code_fffffff00801b57c:
// 0xfffffff00801b57c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b580
_n51_wifi_core_code_fffffff00801b580:
// 0xfffffff00801b580: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b584
_n51_wifi_core_code_fffffff00801b584:
// 0xfffffff00801b584: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b588
_n51_wifi_core_code_fffffff00801b588:
// 0xfffffff00801b588: str xzr, [x19, #0xa00]
str xzr, [x19, #2592]
.globl _n51_wifi_core_code_fffffff00801b58c
_n51_wifi_core_code_fffffff00801b58c:
// 0xfffffff00801b58c: ldr x1, [x19, #0x1b98]
ldr x1, [x19, #7096]
.globl _n51_wifi_core_code_fffffff00801b590
_n51_wifi_core_code_fffffff00801b590:
// 0xfffffff00801b590: cbz x1, #0xfffffff00801b5bc
cbz x1, _n51_wifi_core_code_fffffff00801b5bc
.globl _n51_wifi_core_code_fffffff00801b594
_n51_wifi_core_code_fffffff00801b594:
// 0xfffffff00801b594: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00801b598
_n51_wifi_core_code_fffffff00801b598:
// 0xfffffff00801b598: ldr x8, [x8, #0x6b0]
ldr x8, [x8, #1720]
.globl _n51_wifi_core_code_fffffff00801b59c
_n51_wifi_core_code_fffffff00801b59c:
// 0xfffffff00801b59c: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff00801b5a0
_n51_wifi_core_code_fffffff00801b5a0:
// 0xfffffff00801b5a0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00801b5a4
_n51_wifi_core_code_fffffff00801b5a4:
// 0xfffffff00801b5a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b5a8
_n51_wifi_core_code_fffffff00801b5a8:
// 0xfffffff00801b5a8: ldr x0, [x19, #0x1b98]
ldr x0, [x19, #7096]
.globl _n51_wifi_core_code_fffffff00801b5ac
_n51_wifi_core_code_fffffff00801b5ac:
// 0xfffffff00801b5ac: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b5b0
_n51_wifi_core_code_fffffff00801b5b0:
// 0xfffffff00801b5b0: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b5b4
_n51_wifi_core_code_fffffff00801b5b4:
// 0xfffffff00801b5b4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b5b8
_n51_wifi_core_code_fffffff00801b5b8:
// 0xfffffff00801b5b8: str xzr, [x19, #0x1b98]
str xzr, [x19, #7096]
.globl _n51_wifi_core_code_fffffff00801b5bc
_n51_wifi_core_code_fffffff00801b5bc:
// 0xfffffff00801b5bc: ldr x0, [x19, #0x1ba0]
ldr x0, [x19, #7104]
.globl _n51_wifi_core_code_fffffff00801b5c0
_n51_wifi_core_code_fffffff00801b5c0:
// 0xfffffff00801b5c0: cbz x0, #0xfffffff00801b5ec
cbz x0, _n51_wifi_core_code_fffffff00801b5ec
.globl _n51_wifi_core_code_fffffff00801b5c4
_n51_wifi_core_code_fffffff00801b5c4:
// 0xfffffff00801b5c4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b5c8
_n51_wifi_core_code_fffffff00801b5c8:
// 0xfffffff00801b5c8: ldr x8, [x8, #0x2b0]
ldr x8, [x8, #696]
.globl _n51_wifi_core_code_fffffff00801b5cc
_n51_wifi_core_code_fffffff00801b5cc:
// 0xfffffff00801b5cc: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00801b5d0
_n51_wifi_core_code_fffffff00801b5d0:
// 0xfffffff00801b5d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b5d4
_n51_wifi_core_code_fffffff00801b5d4:
// 0xfffffff00801b5d4: ldr x0, [x19, #0x1ba0]
ldr x0, [x19, #7104]
.globl _n51_wifi_core_code_fffffff00801b5d8
_n51_wifi_core_code_fffffff00801b5d8:
// 0xfffffff00801b5d8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b5dc
_n51_wifi_core_code_fffffff00801b5dc:
// 0xfffffff00801b5dc: ldr x8, [x8, #0x360]
ldr x8, [x8, #872]
.globl _n51_wifi_core_code_fffffff00801b5e0
_n51_wifi_core_code_fffffff00801b5e0:
// 0xfffffff00801b5e0: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00801b5e4
_n51_wifi_core_code_fffffff00801b5e4:
// 0xfffffff00801b5e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b5e8
_n51_wifi_core_code_fffffff00801b5e8:
// 0xfffffff00801b5e8: str xzr, [x19, #0x1ba0]
str xzr, [x19, #7104]
.globl _n51_wifi_core_code_fffffff00801b5ec
_n51_wifi_core_code_fffffff00801b5ec:
// 0xfffffff00801b5ec: ldr x0, [x19, #0x1ba8]
ldr x0, [x19, #7112]
.globl _n51_wifi_core_code_fffffff00801b5f0
_n51_wifi_core_code_fffffff00801b5f0:
// 0xfffffff00801b5f0: cbz x0, #0xfffffff00801b61c
cbz x0, _n51_wifi_core_code_fffffff00801b61c
.globl _n51_wifi_core_code_fffffff00801b5f4
_n51_wifi_core_code_fffffff00801b5f4:
// 0xfffffff00801b5f4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b5f8
_n51_wifi_core_code_fffffff00801b5f8:
// 0xfffffff00801b5f8: ldr x8, [x8, #0x2b0]
ldr x8, [x8, #696]
.globl _n51_wifi_core_code_fffffff00801b5fc
_n51_wifi_core_code_fffffff00801b5fc:
// 0xfffffff00801b5fc: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00801b600
_n51_wifi_core_code_fffffff00801b600:
// 0xfffffff00801b600: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b604
_n51_wifi_core_code_fffffff00801b604:
// 0xfffffff00801b604: ldr x0, [x19, #0x1ba8]
ldr x0, [x19, #7112]
.globl _n51_wifi_core_code_fffffff00801b608
_n51_wifi_core_code_fffffff00801b608:
// 0xfffffff00801b608: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b60c
_n51_wifi_core_code_fffffff00801b60c:
// 0xfffffff00801b60c: ldr x8, [x8, #0x360]
ldr x8, [x8, #872]
.globl _n51_wifi_core_code_fffffff00801b610
_n51_wifi_core_code_fffffff00801b610:
// 0xfffffff00801b610: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00801b614
_n51_wifi_core_code_fffffff00801b614:
// 0xfffffff00801b614: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b618
_n51_wifi_core_code_fffffff00801b618:
// 0xfffffff00801b618: str xzr, [x19, #0x1ba8]
str xzr, [x19, #7112]
.globl _n51_wifi_core_code_fffffff00801b61c
_n51_wifi_core_code_fffffff00801b61c:
// 0xfffffff00801b61c: ldr x0, [x19, #0xa58]
ldr x0, [x19, #2680]
.globl _n51_wifi_core_code_fffffff00801b620
_n51_wifi_core_code_fffffff00801b620:
// 0xfffffff00801b620: cbz x0, #0xfffffff00801b630
cbz x0, _n51_wifi_core_code_fffffff00801b630
.globl _n51_wifi_core_code_fffffff00801b624
_n51_wifi_core_code_fffffff00801b624:
// 0xfffffff00801b624: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b628
_n51_wifi_core_code_fffffff00801b628:
// 0xfffffff00801b628: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b62c
_n51_wifi_core_code_fffffff00801b62c:
// 0xfffffff00801b62c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b630
_n51_wifi_core_code_fffffff00801b630:
// 0xfffffff00801b630: str xzr, [x19, #0xa58]
str xzr, [x19, #2680]
.globl _n51_wifi_core_code_fffffff00801b634
_n51_wifi_core_code_fffffff00801b634:
// 0xfffffff00801b634: ldr x0, [x19, #0xa78]
ldr x0, [x19, #2712]
.globl _n51_wifi_core_code_fffffff00801b638
_n51_wifi_core_code_fffffff00801b638:
// 0xfffffff00801b638: cbz x0, #0xfffffff00801b648
cbz x0, _n51_wifi_core_code_fffffff00801b648
.globl _n51_wifi_core_code_fffffff00801b63c
_n51_wifi_core_code_fffffff00801b63c:
// 0xfffffff00801b63c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b640
_n51_wifi_core_code_fffffff00801b640:
// 0xfffffff00801b640: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b644
_n51_wifi_core_code_fffffff00801b644:
// 0xfffffff00801b644: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b648
_n51_wifi_core_code_fffffff00801b648:
// 0xfffffff00801b648: str xzr, [x19, #0xa78]
str xzr, [x19, #2712]
.globl _n51_wifi_core_code_fffffff00801b64c
_n51_wifi_core_code_fffffff00801b64c:
// 0xfffffff00801b64c: ldr x0, [x19, #0x3f0]
ldr x0, [x19, #1040]
.globl _n51_wifi_core_code_fffffff00801b650
_n51_wifi_core_code_fffffff00801b650:
// 0xfffffff00801b650: cbz x0, #0xfffffff00801b694
cbz x0, _n51_wifi_core_code_fffffff00801b694
.globl _n51_wifi_core_code_fffffff00801b654
_n51_wifi_core_code_fffffff00801b654:
// 0xfffffff00801b654: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b658
_n51_wifi_core_code_fffffff00801b658:
// 0xfffffff00801b658: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff00801b65c
_n51_wifi_core_code_fffffff00801b65c:
// 0xfffffff00801b65c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b660
_n51_wifi_core_code_fffffff00801b660:
// 0xfffffff00801b660: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00801b664
_n51_wifi_core_code_fffffff00801b664:
// 0xfffffff00801b664: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00801b668
_n51_wifi_core_code_fffffff00801b668:
// 0xfffffff00801b668: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00801b66c
_n51_wifi_core_code_fffffff00801b66c:
// 0xfffffff00801b66c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b670
_n51_wifi_core_code_fffffff00801b670:
// 0xfffffff00801b670: ldr x1, [x19, #0x3f0]
ldr x1, [x19, #1040]
.globl _n51_wifi_core_code_fffffff00801b674
_n51_wifi_core_code_fffffff00801b674:
// 0xfffffff00801b674: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b678
_n51_wifi_core_code_fffffff00801b678:
// 0xfffffff00801b678: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff00801b67c
_n51_wifi_core_code_fffffff00801b67c:
// 0xfffffff00801b67c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b680
_n51_wifi_core_code_fffffff00801b680:
// 0xfffffff00801b680: ldr x0, [x19, #0x3f0]
ldr x0, [x19, #1040]
.globl _n51_wifi_core_code_fffffff00801b684
_n51_wifi_core_code_fffffff00801b684:
// 0xfffffff00801b684: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b688
_n51_wifi_core_code_fffffff00801b688:
// 0xfffffff00801b688: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b68c
_n51_wifi_core_code_fffffff00801b68c:
// 0xfffffff00801b68c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b690
_n51_wifi_core_code_fffffff00801b690:
// 0xfffffff00801b690: str xzr, [x19, #0x3f0]
str xzr, [x19, #1040]
.globl _n51_wifi_core_code_fffffff00801b694
_n51_wifi_core_code_fffffff00801b694:
// 0xfffffff00801b694: ldr x0, [x19, #0xd28]
ldr x0, [x19, #3400]
.globl _n51_wifi_core_code_fffffff00801b698
_n51_wifi_core_code_fffffff00801b698:
// 0xfffffff00801b698: cbz x0, #0xfffffff00801b6dc
cbz x0, _n51_wifi_core_code_fffffff00801b6dc
.globl _n51_wifi_core_code_fffffff00801b69c
_n51_wifi_core_code_fffffff00801b69c:
// 0xfffffff00801b69c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b6a0
_n51_wifi_core_code_fffffff00801b6a0:
// 0xfffffff00801b6a0: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff00801b6a4
_n51_wifi_core_code_fffffff00801b6a4:
// 0xfffffff00801b6a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b6a8
_n51_wifi_core_code_fffffff00801b6a8:
// 0xfffffff00801b6a8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00801b6ac
_n51_wifi_core_code_fffffff00801b6ac:
// 0xfffffff00801b6ac: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00801b6b0
_n51_wifi_core_code_fffffff00801b6b0:
// 0xfffffff00801b6b0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00801b6b4
_n51_wifi_core_code_fffffff00801b6b4:
// 0xfffffff00801b6b4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b6b8
_n51_wifi_core_code_fffffff00801b6b8:
// 0xfffffff00801b6b8: ldr x1, [x19, #0xd28]
ldr x1, [x19, #3400]
.globl _n51_wifi_core_code_fffffff00801b6bc
_n51_wifi_core_code_fffffff00801b6bc:
// 0xfffffff00801b6bc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b6c0
_n51_wifi_core_code_fffffff00801b6c0:
// 0xfffffff00801b6c0: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff00801b6c4
_n51_wifi_core_code_fffffff00801b6c4:
// 0xfffffff00801b6c4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b6c8
_n51_wifi_core_code_fffffff00801b6c8:
// 0xfffffff00801b6c8: ldr x0, [x19, #0xd28]
ldr x0, [x19, #3400]
.globl _n51_wifi_core_code_fffffff00801b6cc
_n51_wifi_core_code_fffffff00801b6cc:
// 0xfffffff00801b6cc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b6d0
_n51_wifi_core_code_fffffff00801b6d0:
// 0xfffffff00801b6d0: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b6d4
_n51_wifi_core_code_fffffff00801b6d4:
// 0xfffffff00801b6d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b6d8
_n51_wifi_core_code_fffffff00801b6d8:
// 0xfffffff00801b6d8: str xzr, [x19, #0xd28]
str xzr, [x19, #3400]
.globl _n51_wifi_core_code_fffffff00801b6dc
_n51_wifi_core_code_fffffff00801b6dc:
// 0xfffffff00801b6dc: ldr x0, [x19, #0xd38]
ldr x0, [x19, #3416]
.globl _n51_wifi_core_code_fffffff00801b6e0
_n51_wifi_core_code_fffffff00801b6e0:
// 0xfffffff00801b6e0: cbz x0, #0xfffffff00801b724
cbz x0, _n51_wifi_core_code_fffffff00801b724
.globl _n51_wifi_core_code_fffffff00801b6e4
_n51_wifi_core_code_fffffff00801b6e4:
// 0xfffffff00801b6e4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b6e8
_n51_wifi_core_code_fffffff00801b6e8:
// 0xfffffff00801b6e8: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff00801b6ec
_n51_wifi_core_code_fffffff00801b6ec:
// 0xfffffff00801b6ec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b6f0
_n51_wifi_core_code_fffffff00801b6f0:
// 0xfffffff00801b6f0: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00801b6f4
_n51_wifi_core_code_fffffff00801b6f4:
// 0xfffffff00801b6f4: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00801b6f8
_n51_wifi_core_code_fffffff00801b6f8:
// 0xfffffff00801b6f8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00801b6fc
_n51_wifi_core_code_fffffff00801b6fc:
// 0xfffffff00801b6fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b700
_n51_wifi_core_code_fffffff00801b700:
// 0xfffffff00801b700: ldr x1, [x19, #0xd38]
ldr x1, [x19, #3416]
.globl _n51_wifi_core_code_fffffff00801b704
_n51_wifi_core_code_fffffff00801b704:
// 0xfffffff00801b704: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b708
_n51_wifi_core_code_fffffff00801b708:
// 0xfffffff00801b708: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff00801b70c
_n51_wifi_core_code_fffffff00801b70c:
// 0xfffffff00801b70c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b710
_n51_wifi_core_code_fffffff00801b710:
// 0xfffffff00801b710: ldr x0, [x19, #0xd38]
ldr x0, [x19, #3416]
.globl _n51_wifi_core_code_fffffff00801b714
_n51_wifi_core_code_fffffff00801b714:
// 0xfffffff00801b714: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b718
_n51_wifi_core_code_fffffff00801b718:
// 0xfffffff00801b718: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b71c
_n51_wifi_core_code_fffffff00801b71c:
// 0xfffffff00801b71c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b720
_n51_wifi_core_code_fffffff00801b720:
// 0xfffffff00801b720: str xzr, [x19, #0xd38]
str xzr, [x19, #3416]
.globl _n51_wifi_core_code_fffffff00801b724
_n51_wifi_core_code_fffffff00801b724:
// 0xfffffff00801b724: ldr x0, [x19, #0xe30]
ldr x0, [x19, #3664]
.globl _n51_wifi_core_code_fffffff00801b728
_n51_wifi_core_code_fffffff00801b728:
// 0xfffffff00801b728: cbz x0, #0xfffffff00801b76c
cbz x0, _n51_wifi_core_code_fffffff00801b76c
.globl _n51_wifi_core_code_fffffff00801b72c
_n51_wifi_core_code_fffffff00801b72c:
// 0xfffffff00801b72c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b730
_n51_wifi_core_code_fffffff00801b730:
// 0xfffffff00801b730: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff00801b734
_n51_wifi_core_code_fffffff00801b734:
// 0xfffffff00801b734: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b738
_n51_wifi_core_code_fffffff00801b738:
// 0xfffffff00801b738: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00801b73c
_n51_wifi_core_code_fffffff00801b73c:
// 0xfffffff00801b73c: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00801b740
_n51_wifi_core_code_fffffff00801b740:
// 0xfffffff00801b740: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00801b744
_n51_wifi_core_code_fffffff00801b744:
// 0xfffffff00801b744: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b748
_n51_wifi_core_code_fffffff00801b748:
// 0xfffffff00801b748: ldr x1, [x19, #0xe30]
ldr x1, [x19, #3664]
.globl _n51_wifi_core_code_fffffff00801b74c
_n51_wifi_core_code_fffffff00801b74c:
// 0xfffffff00801b74c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b750
_n51_wifi_core_code_fffffff00801b750:
// 0xfffffff00801b750: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff00801b754
_n51_wifi_core_code_fffffff00801b754:
// 0xfffffff00801b754: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b758
_n51_wifi_core_code_fffffff00801b758:
// 0xfffffff00801b758: ldr x0, [x19, #0xe30]
ldr x0, [x19, #3664]
.globl _n51_wifi_core_code_fffffff00801b75c
_n51_wifi_core_code_fffffff00801b75c:
// 0xfffffff00801b75c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b760
_n51_wifi_core_code_fffffff00801b760:
// 0xfffffff00801b760: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b764
_n51_wifi_core_code_fffffff00801b764:
// 0xfffffff00801b764: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b768
_n51_wifi_core_code_fffffff00801b768:
// 0xfffffff00801b768: str xzr, [x19, #0xe30]
str xzr, [x19, #3664]
.globl _n51_wifi_core_code_fffffff00801b76c
_n51_wifi_core_code_fffffff00801b76c:
// 0xfffffff00801b76c: ldr x0, [x19, #0x3f8]
ldr x0, [x19, #1048]
.globl _n51_wifi_core_code_fffffff00801b770
_n51_wifi_core_code_fffffff00801b770:
// 0xfffffff00801b770: cbz x0, #0xfffffff00801b7b4
cbz x0, _n51_wifi_core_code_fffffff00801b7b4
.globl _n51_wifi_core_code_fffffff00801b774
_n51_wifi_core_code_fffffff00801b774:
// 0xfffffff00801b774: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b778
_n51_wifi_core_code_fffffff00801b778:
// 0xfffffff00801b778: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff00801b77c
_n51_wifi_core_code_fffffff00801b77c:
// 0xfffffff00801b77c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b780
_n51_wifi_core_code_fffffff00801b780:
// 0xfffffff00801b780: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00801b784
_n51_wifi_core_code_fffffff00801b784:
// 0xfffffff00801b784: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff00801b788
_n51_wifi_core_code_fffffff00801b788:
// 0xfffffff00801b788: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00801b78c
_n51_wifi_core_code_fffffff00801b78c:
// 0xfffffff00801b78c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b790
_n51_wifi_core_code_fffffff00801b790:
// 0xfffffff00801b790: ldr x1, [x19, #0x3f8]
ldr x1, [x19, #1048]
.globl _n51_wifi_core_code_fffffff00801b794
_n51_wifi_core_code_fffffff00801b794:
// 0xfffffff00801b794: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b798
_n51_wifi_core_code_fffffff00801b798:
// 0xfffffff00801b798: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff00801b79c
_n51_wifi_core_code_fffffff00801b79c:
// 0xfffffff00801b79c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b7a0
_n51_wifi_core_code_fffffff00801b7a0:
// 0xfffffff00801b7a0: ldr x0, [x19, #0x3f8]
ldr x0, [x19, #1048]
.globl _n51_wifi_core_code_fffffff00801b7a4
_n51_wifi_core_code_fffffff00801b7a4:
// 0xfffffff00801b7a4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b7a8
_n51_wifi_core_code_fffffff00801b7a8:
// 0xfffffff00801b7a8: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b7ac
_n51_wifi_core_code_fffffff00801b7ac:
// 0xfffffff00801b7ac: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b7b0
_n51_wifi_core_code_fffffff00801b7b0:
// 0xfffffff00801b7b0: str xzr, [x19, #0x3f8]
str xzr, [x19, #1048]
.globl _n51_wifi_core_code_fffffff00801b7b4
_n51_wifi_core_code_fffffff00801b7b4:
// 0xfffffff00801b7b4: ldr x0, [x19, #0xa18]
ldr x0, [x19, #2616]
.globl _n51_wifi_core_code_fffffff00801b7b8
_n51_wifi_core_code_fffffff00801b7b8:
// 0xfffffff00801b7b8: cbz x0, #0xfffffff00801b7c8
cbz x0, _n51_wifi_core_code_fffffff00801b7c8
.globl _n51_wifi_core_code_fffffff00801b7bc
_n51_wifi_core_code_fffffff00801b7bc:
// 0xfffffff00801b7bc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b7c0
_n51_wifi_core_code_fffffff00801b7c0:
// 0xfffffff00801b7c0: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b7c4
_n51_wifi_core_code_fffffff00801b7c4:
// 0xfffffff00801b7c4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b7c8
_n51_wifi_core_code_fffffff00801b7c8:
// 0xfffffff00801b7c8: str xzr, [x19, #0xa18]
str xzr, [x19, #2616]
.globl _n51_wifi_core_code_fffffff00801b7cc
_n51_wifi_core_code_fffffff00801b7cc:
// 0xfffffff00801b7cc: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff00801b7d0
_n51_wifi_core_code_fffffff00801b7d0:
// 0xfffffff00801b7d0: cbz x0, #0xfffffff00801b7e0
cbz x0, _n51_wifi_core_code_fffffff00801b7e0
.globl _n51_wifi_core_code_fffffff00801b7d4
_n51_wifi_core_code_fffffff00801b7d4:
// 0xfffffff00801b7d4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b7d8
_n51_wifi_core_code_fffffff00801b7d8:
// 0xfffffff00801b7d8: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b7dc
_n51_wifi_core_code_fffffff00801b7dc:
// 0xfffffff00801b7dc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b7e0
_n51_wifi_core_code_fffffff00801b7e0:
// 0xfffffff00801b7e0: str xzr, [x19, #0x1db0]
str xzr, [x19, #7632]
.globl _n51_wifi_core_code_fffffff00801b7e4
_n51_wifi_core_code_fffffff00801b7e4:
// 0xfffffff00801b7e4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00801b7e8
_n51_wifi_core_code_fffffff00801b7e8:
// 0xfffffff00801b7e8: bl #0xfffffff00801b8ac
bl _n51_wifi_core_code_fffffff00801b8ac
.globl _n51_wifi_core_code_fffffff00801b7ec
_n51_wifi_core_code_fffffff00801b7ec:
// 0xfffffff00801b7ec: ldr x0, [x19, #0x1dc0]
ldr x0, [x19, #7648]
.globl _n51_wifi_core_code_fffffff00801b7f0
_n51_wifi_core_code_fffffff00801b7f0:
// 0xfffffff00801b7f0: cbz x0, #0xfffffff00801b800
cbz x0, _n51_wifi_core_code_fffffff00801b800
.globl _n51_wifi_core_code_fffffff00801b7f4
_n51_wifi_core_code_fffffff00801b7f4:
// 0xfffffff00801b7f4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b7f8
_n51_wifi_core_code_fffffff00801b7f8:
// 0xfffffff00801b7f8: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b7fc
_n51_wifi_core_code_fffffff00801b7fc:
// 0xfffffff00801b7fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b800
_n51_wifi_core_code_fffffff00801b800:
// 0xfffffff00801b800: str xzr, [x19, #0x1dc0]
str xzr, [x19, #7648]
.globl _n51_wifi_core_code_fffffff00801b804
_n51_wifi_core_code_fffffff00801b804:
// 0xfffffff00801b804: ldr x0, [x19, #0xaa8]
ldr x0, [x19, #2760]
.globl _n51_wifi_core_code_fffffff00801b808
_n51_wifi_core_code_fffffff00801b808:
// 0xfffffff00801b808: cbz x0, #0xfffffff00801b818
cbz x0, _n51_wifi_core_code_fffffff00801b818
.globl _n51_wifi_core_code_fffffff00801b80c
_n51_wifi_core_code_fffffff00801b80c:
// 0xfffffff00801b80c: mov w1, #0x40
mov w1, #0x40
.globl _n51_wifi_core_code_fffffff00801b810
_n51_wifi_core_code_fffffff00801b810:
// 0xfffffff00801b810: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff00801b814
_n51_wifi_core_code_fffffff00801b814:
// 0xfffffff00801b814: str xzr, [x19, #0xaa8]
str xzr, [x19, #2760]
.globl _n51_wifi_core_code_fffffff00801b818
_n51_wifi_core_code_fffffff00801b818:
// 0xfffffff00801b818: ldr x0, [x19, #0xd30]
ldr x0, [x19, #3408]
.globl _n51_wifi_core_code_fffffff00801b81c
_n51_wifi_core_code_fffffff00801b81c:
// 0xfffffff00801b81c: cbz x0, #0xfffffff00801b840
cbz x0, _n51_wifi_core_code_fffffff00801b840
.globl _n51_wifi_core_code_fffffff00801b820
_n51_wifi_core_code_fffffff00801b820:
// 0xfffffff00801b820: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b824
_n51_wifi_core_code_fffffff00801b824:
// 0xfffffff00801b824: ldr x8, [x8, #0x78]
ldr x8, [x8, #128]
.globl _n51_wifi_core_code_fffffff00801b828
_n51_wifi_core_code_fffffff00801b828:
// 0xfffffff00801b828: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b82c
_n51_wifi_core_code_fffffff00801b82c:
// 0xfffffff00801b82c: ldr x0, [x19, #0xd30]
ldr x0, [x19, #3408]
.globl _n51_wifi_core_code_fffffff00801b830
_n51_wifi_core_code_fffffff00801b830:
// 0xfffffff00801b830: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b834
_n51_wifi_core_code_fffffff00801b834:
// 0xfffffff00801b834: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff00801b838
_n51_wifi_core_code_fffffff00801b838:
// 0xfffffff00801b838: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b83c
_n51_wifi_core_code_fffffff00801b83c:
// 0xfffffff00801b83c: str xzr, [x19, #0xd30]
str xzr, [x19, #3408]
.globl _n51_wifi_core_code_fffffff00801b840
_n51_wifi_core_code_fffffff00801b840:
// 0xfffffff00801b840: ldr x0, [x19, #0x2598]
ldr x0, [x19, #9656]
.globl _n51_wifi_core_code_fffffff00801b844
_n51_wifi_core_code_fffffff00801b844:
// 0xfffffff00801b844: cbz x0, #0xfffffff00801b854
cbz x0, _n51_wifi_core_code_fffffff00801b854
.globl _n51_wifi_core_code_fffffff00801b848
_n51_wifi_core_code_fffffff00801b848:
// 0xfffffff00801b848: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b84c
_n51_wifi_core_code_fffffff00801b84c:
// 0xfffffff00801b84c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b850
_n51_wifi_core_code_fffffff00801b850:
// 0xfffffff00801b850: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b854
_n51_wifi_core_code_fffffff00801b854:
// 0xfffffff00801b854: str xzr, [x19, #0x2598]
str xzr, [x19, #9656]
.globl _n51_wifi_core_code_fffffff00801b858
_n51_wifi_core_code_fffffff00801b858:
// 0xfffffff00801b858: ldr x0, [x19, #0x448]
ldr x0, [x19, #1128]
.globl _n51_wifi_core_code_fffffff00801b85c
_n51_wifi_core_code_fffffff00801b85c:
// 0xfffffff00801b85c: cbz x0, #0xfffffff00801b86c
cbz x0, _n51_wifi_core_code_fffffff00801b86c
.globl _n51_wifi_core_code_fffffff00801b860
_n51_wifi_core_code_fffffff00801b860:
// 0xfffffff00801b860: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b864
_n51_wifi_core_code_fffffff00801b864:
// 0xfffffff00801b864: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b868
_n51_wifi_core_code_fffffff00801b868:
// 0xfffffff00801b868: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b86c
_n51_wifi_core_code_fffffff00801b86c:
// 0xfffffff00801b86c: str xzr, [x19, #0x448]
str xzr, [x19, #1128]
.globl _n51_wifi_core_code_fffffff00801b870
_n51_wifi_core_code_fffffff00801b870:
// 0xfffffff00801b870: ldr x0, [x19, #0xa20]
ldr x0, [x19, #2624]
.globl _n51_wifi_core_code_fffffff00801b874
_n51_wifi_core_code_fffffff00801b874:
// 0xfffffff00801b874: cbz x0, #0xfffffff00801b884
cbz x0, _n51_wifi_core_code_fffffff00801b884
.globl _n51_wifi_core_code_fffffff00801b878
_n51_wifi_core_code_fffffff00801b878:
// 0xfffffff00801b878: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b87c
_n51_wifi_core_code_fffffff00801b87c:
// 0xfffffff00801b87c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b880
_n51_wifi_core_code_fffffff00801b880:
// 0xfffffff00801b880: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b884
_n51_wifi_core_code_fffffff00801b884:
// 0xfffffff00801b884: str xzr, [x19, #0xa20]
str xzr, [x19, #2624]
.globl _n51_wifi_core_code_fffffff00801b888
_n51_wifi_core_code_fffffff00801b888:
// 0xfffffff00801b888: ldr x0, [x19, #0xa10]
ldr x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff00801b88c
_n51_wifi_core_code_fffffff00801b88c:
// 0xfffffff00801b88c: cbz x0, #0xfffffff00801b89c
cbz x0, _n51_wifi_core_code_fffffff00801b89c
.globl _n51_wifi_core_code_fffffff00801b890
_n51_wifi_core_code_fffffff00801b890:
// 0xfffffff00801b890: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b894
_n51_wifi_core_code_fffffff00801b894:
// 0xfffffff00801b894: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b898
_n51_wifi_core_code_fffffff00801b898:
// 0xfffffff00801b898: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b89c
_n51_wifi_core_code_fffffff00801b89c:
// 0xfffffff00801b89c: str xzr, [x19, #0xa10]
str xzr, [x19, #2608]
.globl _n51_wifi_core_code_fffffff00801b8a0
_n51_wifi_core_code_fffffff00801b8a0:
// 0xfffffff00801b8a0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801b8a4
_n51_wifi_core_code_fffffff00801b8a4:
// 0xfffffff00801b8a4: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00801b8a8
_n51_wifi_core_code_fffffff00801b8a8:
// 0xfffffff00801b8a8: ret 
ret 
.globl _n51_wifi_core_code_fffffff00801b8ac
_n51_wifi_core_code_fffffff00801b8ac:
// 0xfffffff00801b8ac: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff00801b8b0
_n51_wifi_core_code_fffffff00801b8b0:
// 0xfffffff00801b8b0: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801b8b4
_n51_wifi_core_code_fffffff00801b8b4:
// 0xfffffff00801b8b4: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00801b8b8
_n51_wifi_core_code_fffffff00801b8b8:
// 0xfffffff00801b8b8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00801b8bc
_n51_wifi_core_code_fffffff00801b8bc:
// 0xfffffff00801b8bc: ldr x0, [x0, #0x1d90]
ldr x0, [x0, #7600]
.globl _n51_wifi_core_code_fffffff00801b8c0
_n51_wifi_core_code_fffffff00801b8c0:
// 0xfffffff00801b8c0: cbz x0, #0xfffffff00801b8d0
cbz x0, _n51_wifi_core_code_fffffff00801b8d0
.globl _n51_wifi_core_code_fffffff00801b8c4
_n51_wifi_core_code_fffffff00801b8c4:
// 0xfffffff00801b8c4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b8c8
_n51_wifi_core_code_fffffff00801b8c8:
// 0xfffffff00801b8c8: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b8cc
_n51_wifi_core_code_fffffff00801b8cc:
// 0xfffffff00801b8cc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b8d0
_n51_wifi_core_code_fffffff00801b8d0:
// 0xfffffff00801b8d0: str xzr, [x19, #0x1d90]
str xzr, [x19, #7600]
.globl _n51_wifi_core_code_fffffff00801b8d4
_n51_wifi_core_code_fffffff00801b8d4:
// 0xfffffff00801b8d4: ldr x0, [x19, #0x1da8]
ldr x0, [x19, #7624]
.globl _n51_wifi_core_code_fffffff00801b8d8
_n51_wifi_core_code_fffffff00801b8d8:
// 0xfffffff00801b8d8: cbz x0, #0xfffffff00801b8e8
cbz x0, _n51_wifi_core_code_fffffff00801b8e8
.globl _n51_wifi_core_code_fffffff00801b8dc
_n51_wifi_core_code_fffffff00801b8dc:
// 0xfffffff00801b8dc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b8e0
_n51_wifi_core_code_fffffff00801b8e0:
// 0xfffffff00801b8e0: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b8e4
_n51_wifi_core_code_fffffff00801b8e4:
// 0xfffffff00801b8e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b8e8
_n51_wifi_core_code_fffffff00801b8e8:
// 0xfffffff00801b8e8: str xzr, [x19, #0x1da8]
str xzr, [x19, #7624]
.globl _n51_wifi_core_code_fffffff00801b8ec
_n51_wifi_core_code_fffffff00801b8ec:
// 0xfffffff00801b8ec: ldr x0, [x19, #0x1db8]
ldr x0, [x19, #7640]
.globl _n51_wifi_core_code_fffffff00801b8f0
_n51_wifi_core_code_fffffff00801b8f0:
// 0xfffffff00801b8f0: cbz x0, #0xfffffff00801b900
cbz x0, _n51_wifi_core_code_fffffff00801b900
.globl _n51_wifi_core_code_fffffff00801b8f4
_n51_wifi_core_code_fffffff00801b8f4:
// 0xfffffff00801b8f4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b8f8
_n51_wifi_core_code_fffffff00801b8f8:
// 0xfffffff00801b8f8: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b8fc
_n51_wifi_core_code_fffffff00801b8fc:
// 0xfffffff00801b8fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b900
_n51_wifi_core_code_fffffff00801b900:
// 0xfffffff00801b900: str xzr, [x19, #0x1db8]
str xzr, [x19, #7640]
.globl _n51_wifi_core_code_fffffff00801b904
_n51_wifi_core_code_fffffff00801b904:
// 0xfffffff00801b904: ldr x0, [x19, #0x1d88]
ldr x0, [x19, #7592]
.globl _n51_wifi_core_code_fffffff00801b908
_n51_wifi_core_code_fffffff00801b908:
// 0xfffffff00801b908: cbz x0, #0xfffffff00801b918
cbz x0, _n51_wifi_core_code_fffffff00801b918
.globl _n51_wifi_core_code_fffffff00801b90c
_n51_wifi_core_code_fffffff00801b90c:
// 0xfffffff00801b90c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b910
_n51_wifi_core_code_fffffff00801b910:
// 0xfffffff00801b910: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b914
_n51_wifi_core_code_fffffff00801b914:
// 0xfffffff00801b914: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b918
_n51_wifi_core_code_fffffff00801b918:
// 0xfffffff00801b918: str xzr, [x19, #0x1d88]
str xzr, [x19, #7592]
.globl _n51_wifi_core_code_fffffff00801b91c
_n51_wifi_core_code_fffffff00801b91c:
// 0xfffffff00801b91c: ldr x0, [x19, #0x1d98]
ldr x0, [x19, #7608]
.globl _n51_wifi_core_code_fffffff00801b920
_n51_wifi_core_code_fffffff00801b920:
// 0xfffffff00801b920: cbz x0, #0xfffffff00801b930
cbz x0, _n51_wifi_core_code_fffffff00801b930
.globl _n51_wifi_core_code_fffffff00801b924
_n51_wifi_core_code_fffffff00801b924:
// 0xfffffff00801b924: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b928
_n51_wifi_core_code_fffffff00801b928:
// 0xfffffff00801b928: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b92c
_n51_wifi_core_code_fffffff00801b92c:
// 0xfffffff00801b92c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b930
_n51_wifi_core_code_fffffff00801b930:
// 0xfffffff00801b930: str xzr, [x19, #0x1d98]
str xzr, [x19, #7608]
.globl _n51_wifi_core_code_fffffff00801b934
_n51_wifi_core_code_fffffff00801b934:
// 0xfffffff00801b934: ldr x0, [x19, #0x1da0]
ldr x0, [x19, #7616]
.globl _n51_wifi_core_code_fffffff00801b938
_n51_wifi_core_code_fffffff00801b938:
// 0xfffffff00801b938: cbz x0, #0xfffffff00801b948
cbz x0, _n51_wifi_core_code_fffffff00801b948
.globl _n51_wifi_core_code_fffffff00801b93c
_n51_wifi_core_code_fffffff00801b93c:
// 0xfffffff00801b93c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801b940
_n51_wifi_core_code_fffffff00801b940:
// 0xfffffff00801b940: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff00801b944
_n51_wifi_core_code_fffffff00801b944:
// 0xfffffff00801b944: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801b948
_n51_wifi_core_code_fffffff00801b948:
// 0xfffffff00801b948: str xzr, [x19, #0x1da0]
str xzr, [x19, #7616]
.globl _n51_wifi_core_code_fffffff00801b94c
_n51_wifi_core_code_fffffff00801b94c:
// 0xfffffff00801b94c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00801b950
_n51_wifi_core_code_fffffff00801b950:
// 0xfffffff00801b950: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801b954
_n51_wifi_core_code_fffffff00801b954:
// 0xfffffff00801b954: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff00801b958
_n51_wifi_core_code_fffffff00801b958:
// 0xfffffff00801b958: ret 
ret 
.section __TEXT,__const
.p2align 4
L_n51_core_lifecycle_constant_fffffff007043c58:
.byte 255,255,255,255,3,0,0,0
L_n51_core_lifecycle_constant_fffffff007043c60:
.byte 75,0,0,0,135,0,0,0
L_n51_core_lifecycle_constant_fffffff007043c68:
.byte 162,3,0,0,208,7,0,0
L_n51_core_lifecycle_constant_fffffff007043ed0:
.byte 75,0,0,0,60,0,0,0,255,255,255,255,255,255,255,255
L_n51_core_lifecycle_constant_fffffff007043ee0:
.byte 44,1,0,0,160,187,13,0,255,255,255,255,0,92,38,5
.section __DATA_CONST,__const
.p2align 3
L_n51_core_lifecycle_constant_fffffff00747b3c8:
.quad _n51_wifi_core_parent_free
L_n51_core_lifecycle_constant_fffffff00747b400:
.quad _n51_wifi_core_parent_init
L_n51_core_lifecycle_constant_fffffff00747b610:
.quad _n51_wifi_core_parent_stop
L_n51_core_lifecycle_constant_fffffff0087ca140:
.quad L_n51_core_lifecycle_string_fffffff00723caf0
L_n51_core_lifecycle_constant_fffffff0087ca148:
.quad L_n51_core_lifecycle_string_fffffff00723cb03
.section __TEXT,__cstring,cstring_literals
L_n51_core_lifecycle_string_fffffff0071af888:
.byte 105,110,105,116,0
L_n51_core_lifecycle_string_fffffff0071c973b:
.byte 0
L_n51_core_lifecycle_string_fffffff007214e50:
.byte 37,115,58,58,37,115,40,41,58,32,115,117,112,101,114,32,102,97,105,108,101,100,32,116,111,32,105,110,105,116,33,10,0
L_n51_core_lifecycle_string_fffffff00723caf0:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,86,50,45,52,54,53,0
L_n51_core_lifecycle_string_fffffff00723cb03:
.byte 65,117,103,32,49,57,32,50,48,50,53,32,49,52,58,51,55,58,53,49,0
L_n51_core_lifecycle_string_fffffff00723ff91:
.byte 91,68,101,98,117,103,103,97,98,108,101,93,0
L_n51_core_lifecycle_string_fffffff00723ffb6:
.byte 34,65,112,112,108,101,66,67,77,87,76,65,78,86,50,45,52,54,53,34,0
L_n51_core_lifecycle_string_fffffff00723ffcb:
.byte 114,101,108,101,97,115,101,0
L_n51_core_lifecycle_string_fffffff00724b4cf:
.byte 37,115,64,37,100,58,37,115,32,37,115,32,37,115,32,37,115,37,115,10,0
L_n51_core_lifecycle_string_fffffff00724b4e4:
.byte 98,99,111,109,46,102,101,97,116,117,114,101,46,102,108,97,103,115,0
L_n51_core_lifecycle_string_fffffff00724b4f7:
.byte 37,115,64,37,100,58,32,69,110,97,98,108,105,110,103,32,102,101,97,116,117,114,101,115,32,48,120,37,108,108,88,10,0
L_n51_core_lifecycle_string_fffffff00724b518:
.byte 98,99,111,109,46,102,101,97,116,117,114,101,46,119,111,119,0
L_n51_core_lifecycle_string_fffffff00724b529:
.byte 37,115,64,37,100,58,32,98,99,111,109,46,102,101,97,116,117,114,101,46,119,111,119,61,37,108,88,32,105,115,32,105,110,118,97,108,105,100,44,32,105,116,32,99,97,110,32,111,110,108,121,32,98,101,32,49,32,111,114,32,48,10,0
L_n51_core_lifecycle_string_fffffff00724b568:
.byte 87,84,69,0
L_n51_core_lifecycle_string_fffffff00724b56c:
.byte 37,115,64,37,100,58,69,110,97,98,108,105,110,103,32,87,84,69,32,79,112,116,105,111,110,115,32,48,120,37,120,10,0
L_n51_core_lifecycle_string_fffffff00724b58d:
.byte 98,99,111,109,46,119,116,101,46,116,104,114,101,97,100,45,112,114,105,111,114,105,116,121,0
L_n51_core_lifecycle_string_fffffff00724b5a6:
.byte 37,115,64,37,100,58,32,83,101,116,116,105,110,103,32,87,84,69,32,84,104,114,101,97,100,32,80,114,105,111,114,105,116,121,32,116,111,32,37,100,10,0
L_n51_core_lifecycle_string_fffffff00724b5d0:
.byte 37,115,64,37,100,58,32,87,105,108,108,32,112,97,110,105,99,32,111,110,32,105,110,105,116,32,102,97,105,108,117,114,101,10,0
L_n51_core_lifecycle_string_fffffff00724b5f3:
.byte 119,108,97,110,46,112,97,110,105,99,46,112,113,115,0
L_n51_core_lifecycle_string_fffffff00724b602:
.byte 119,108,97,110,46,112,97,110,105,99,46,111,113,115,0
L_n51_core_lifecycle_string_fffffff00724b611:
.byte 119,108,97,110,46,112,97,110,105,99,46,97,113,115,0
L_n51_core_lifecycle_string_fffffff00724b620:
.byte 119,108,97,110,46,112,97,110,105,99,46,113,117,101,117,101,115,116,97,108,108,0
L_n51_core_lifecycle_string_fffffff00724b636:
.byte 119,108,97,110,46,112,97,110,105,99,46,115,111,99,0
L_n51_core_lifecycle_string_fffffff00724b645:
.byte 119,108,97,110,46,112,97,110,105,99,46,112,114,111,98,108,101,109,0
L_n51_core_lifecycle_string_fffffff00724b658:
.byte 119,108,97,110,46,115,111,99,114,97,109,100,117,109,112,46,100,105,115,97,98,108,101,0
L_n51_core_lifecycle_string_fffffff00724b670:
.byte 37,115,64,37,100,58,32,68,105,115,97,98,108,105,110,103,32,83,111,67,82,65,77,32,100,117,109,112,115,46,10,0
L_n51_core_lifecycle_string_fffffff00724b690:
.byte 119,108,97,110,46,100,101,98,117,103,46,110,101,116,110,111,116,105,99,101,99,97,112,0
L_n51_core_lifecycle_string_fffffff00724b6a8:
.byte 119,108,97,110,46,100,101,98,117,103,46,110,111,119,100,111,103,111,110,100,105,115,97,115,115,111,99,0
L_n51_core_lifecycle_string_fffffff0072535f4:
.byte 119,108,97,110,46,112,97,110,105,99,46,102,97,99,116,111,114,121,0
