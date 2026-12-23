/* Apple Inc. N51 16H88 abstract Legacy bus; native IOService ABI. */
/* Private layout remains376 bytes; modern native WLAN bus536 is not used. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007fed260
_n51_wifi_core_code_fffffff007fed260:
// 0xfffffff007fed260: brk #1
brk #1
.globl _n51_wifi_core_code_fffffff007fed264
_n51_wifi_core_code_fffffff007fed264:
// 0xfffffff007fed264: brk #1
brk #1
.globl _n51_wifi_core_code_fffffff007fed268
_n51_wifi_core_code_fffffff007fed268:
// 0xfffffff007fed268: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007fed26c
_n51_wifi_core_code_fffffff007fed26c:
// 0xfffffff007fed26c: add x0, x0, #0x7c8
adrp x0, _n51_wifi_core_data_fffffff0088e47c8@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e47c8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed270
_n51_wifi_core_code_fffffff007fed270:
// 0xfffffff007fed270: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed274
_n51_wifi_core_code_fffffff007fed274:
// 0xfffffff007fed274: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007fed278
_n51_wifi_core_code_fffffff007fed278:
// 0xfffffff007fed278: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed27c
_n51_wifi_core_code_fffffff007fed27c:
// 0xfffffff007fed27c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fed280
_n51_wifi_core_code_fffffff007fed280:
// 0xfffffff007fed280: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fed284
_n51_wifi_core_code_fffffff007fed284:
// 0xfffffff007fed284: bl #0xfffffff007fedefc
bl _n51_wifi_core_code_fffffff007fedefc
.globl _n51_wifi_core_code_fffffff007fed288
_n51_wifi_core_code_fffffff007fed288:
// 0xfffffff007fed288: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_core_code_fffffff007fed28c
_n51_wifi_core_code_fffffff007fed28c:
// 0xfffffff007fed28c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fed290
_n51_wifi_core_code_fffffff007fed290:
// 0xfffffff007fed290: ldr x1, [x8, #0x4a8]
adrp x1, __ZN9IOService4freeEv@GOTPAGE
ldr x1, [x1, __ZN9IOService4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fed294
_n51_wifi_core_code_fffffff007fed294:
// 0xfffffff007fed294: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed298
_n51_wifi_core_code_fffffff007fed298:
// 0xfffffff007fed298: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed29c
_n51_wifi_core_code_fffffff007fed29c:
// 0xfffffff007fed29c: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fed2a0
_n51_wifi_core_code_fffffff007fed2a0:
// 0xfffffff007fed2a0: br x1
br x1
.globl _n51_wifi_core_code_fffffff007fed2a4
_n51_wifi_core_code_fffffff007fed2a4:
// 0xfffffff007fed2a4: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fed2a8
_n51_wifi_core_code_fffffff007fed2a8:
// 0xfffffff007fed2a8: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fed2ac
_n51_wifi_core_code_fffffff007fed2ac:
// 0xfffffff007fed2ac: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fed2b0
_n51_wifi_core_code_fffffff007fed2b0:
// 0xfffffff007fed2b0: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fed2b4
_n51_wifi_core_code_fffffff007fed2b4:
// 0xfffffff007fed2b4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fed2b8
_n51_wifi_core_code_fffffff007fed2b8:
// 0xfffffff007fed2b8: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_core_code_fffffff007fed2bc
_n51_wifi_core_code_fffffff007fed2bc:
// 0xfffffff007fed2bc: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fed2c0
_n51_wifi_core_code_fffffff007fed2c0:
// 0xfffffff007fed2c0: ldr x8, [x8, #0x4e0]
adrp x8, __ZN9IOService4initEP12OSDictionary@GOTPAGE
ldr x8, [x8, __ZN9IOService4initEP12OSDictionary@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fed2c4
_n51_wifi_core_code_fffffff007fed2c4:
// 0xfffffff007fed2c4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed2c8
_n51_wifi_core_code_fffffff007fed2c8:
// 0xfffffff007fed2c8: tbz w0, #0, #0xfffffff007fed320
tbz w0, #0, _n51_wifi_core_code_fffffff007fed320
.globl _n51_wifi_core_code_fffffff007fed2cc
_n51_wifi_core_code_fffffff007fed2cc:
// 0xfffffff007fed2cc: sturb wzr, [x29, #-0x11]
sturb wzr, [x29, #-0x11]
.globl _n51_wifi_core_code_fffffff007fed2d0
_n51_wifi_core_code_fffffff007fed2d0:
// 0xfffffff007fed2d0: adrp x0, #0xfffffff007227000
nop
.globl _n51_wifi_core_code_fffffff007fed2d4
_n51_wifi_core_code_fffffff007fed2d4:
// 0xfffffff007fed2d4: add x0, x0, #0xd5f
adrp x0, L_n51_bus_base_string_fffffff007227d5f@PAGE
add x0, x0, L_n51_bus_base_string_fffffff007227d5f@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed2d8
_n51_wifi_core_code_fffffff007fed2d8:
// 0xfffffff007fed2d8: mov w19, #1
mov w19, #1
.globl _n51_wifi_core_code_fffffff007fed2dc
_n51_wifi_core_code_fffffff007fed2dc:
// 0xfffffff007fed2dc: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007fed2e0
_n51_wifi_core_code_fffffff007fed2e0:
// 0xfffffff007fed2e0: sub x1, x29, #0x11
sub x1, x29, #0x11
.globl _n51_wifi_core_code_fffffff007fed2e4
_n51_wifi_core_code_fffffff007fed2e4:
// 0xfffffff007fed2e4: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007fed2e8
_n51_wifi_core_code_fffffff007fed2e8:
// 0xfffffff007fed2e8: cbz w0, #0xfffffff007fed350
cbz w0, _n51_wifi_core_code_fffffff007fed350
.globl _n51_wifi_core_code_fffffff007fed2ec
_n51_wifi_core_code_fffffff007fed2ec:
// 0xfffffff007fed2ec: ldurb w8, [x29, #-0x11]
ldurb w8, [x29, #-0x11]
.globl _n51_wifi_core_code_fffffff007fed2f0
_n51_wifi_core_code_fffffff007fed2f0:
// 0xfffffff007fed2f0: cbz w8, #0xfffffff007fed350
cbz w8, _n51_wifi_core_code_fffffff007fed350
.globl _n51_wifi_core_code_fffffff007fed2f4
_n51_wifi_core_code_fffffff007fed2f4:
// 0xfffffff007fed2f4: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007fed2f8
_n51_wifi_core_code_fffffff007fed2f8:
// 0xfffffff007fed2f8: b.eq #0xfffffff007fed308
b.eq _n51_wifi_core_code_fffffff007fed308
.globl _n51_wifi_core_code_fffffff007fed2fc
_n51_wifi_core_code_fffffff007fed2fc:
// 0xfffffff007fed2fc: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed300
_n51_wifi_core_code_fffffff007fed300:
// 0xfffffff007fed300: add x0, x0, #0xb9c
adrp x0, L_n51_bus_base_string_fffffff00723ab9c@PAGE
add x0, x0, L_n51_bus_base_string_fffffff00723ab9c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed304
_n51_wifi_core_code_fffffff007fed304:
// 0xfffffff007fed304: bl #0xfffffff0075e30e8
bl _panic
.globl _n51_wifi_core_code_fffffff007fed308
_n51_wifi_core_code_fffffff007fed308:
// 0xfffffff007fed308: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fed30c
_n51_wifi_core_code_fffffff007fed30c:
// 0xfffffff007fed30c: add x8, x8, #0x888
adrp x8, L_n51_bus_base_string_fffffff0071af888@PAGE
add x8, x8, L_n51_bus_base_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed310
_n51_wifi_core_code_fffffff007fed310:
// 0xfffffff007fed310: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed314
_n51_wifi_core_code_fffffff007fed314:
// 0xfffffff007fed314: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed318
_n51_wifi_core_code_fffffff007fed318:
// 0xfffffff007fed318: add x0, x0, #0xc45
adrp x0, L_n51_bus_base_string_fffffff00723ac45@PAGE
add x0, x0, L_n51_bus_base_string_fffffff00723ac45@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed31c
_n51_wifi_core_code_fffffff007fed31c:
// 0xfffffff007fed31c: b #0xfffffff007fed348
b _n51_wifi_core_code_fffffff007fed348
.globl _n51_wifi_core_code_fffffff007fed320
_n51_wifi_core_code_fffffff007fed320:
// 0xfffffff007fed320: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed324
_n51_wifi_core_code_fffffff007fed324:
// 0xfffffff007fed324: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff007fed328
_n51_wifi_core_code_fffffff007fed328:
// 0xfffffff007fed328: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed32c
_n51_wifi_core_code_fffffff007fed32c:
// 0xfffffff007fed32c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed330
_n51_wifi_core_code_fffffff007fed330:
// 0xfffffff007fed330: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007fed334
_n51_wifi_core_code_fffffff007fed334:
// 0xfffffff007fed334: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff007fed338
_n51_wifi_core_code_fffffff007fed338:
// 0xfffffff007fed338: add x8, x8, #0x888
adrp x8, L_n51_bus_base_string_fffffff0071af888@PAGE
add x8, x8, L_n51_bus_base_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed33c
_n51_wifi_core_code_fffffff007fed33c:
// 0xfffffff007fed33c: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed340
_n51_wifi_core_code_fffffff007fed340:
// 0xfffffff007fed340: adrp x0, #0xfffffff007214000
nop
.globl _n51_wifi_core_code_fffffff007fed344
_n51_wifi_core_code_fffffff007fed344:
// 0xfffffff007fed344: add x0, x0, #0xe50
adrp x0, L_n51_bus_base_string_fffffff007214e50@PAGE
add x0, x0, L_n51_bus_base_string_fffffff007214e50@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed348
_n51_wifi_core_code_fffffff007fed348:
// 0xfffffff007fed348: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff007fed34c
_n51_wifi_core_code_fffffff007fed34c:
// 0xfffffff007fed34c: mov w19, #0
mov w19, #0
.globl _n51_wifi_core_code_fffffff007fed350
_n51_wifi_core_code_fffffff007fed350:
// 0xfffffff007fed350: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed354
_n51_wifi_core_code_fffffff007fed354:
// 0xfffffff007fed354: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fed358
_n51_wifi_core_code_fffffff007fed358:
// 0xfffffff007fed358: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fed35c
_n51_wifi_core_code_fffffff007fed35c:
// 0xfffffff007fed35c: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fed360
_n51_wifi_core_code_fffffff007fed360:
// 0xfffffff007fed360: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed364
_n51_wifi_core_code_fffffff007fed364:
// 0xfffffff007fed364: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fed368
_n51_wifi_core_code_fffffff007fed368:
// 0xfffffff007fed368: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed36c
_n51_wifi_core_code_fffffff007fed36c:
// 0xfffffff007fed36c: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fed370
_n51_wifi_core_code_fffffff007fed370:
// 0xfffffff007fed370: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff007fed374
_n51_wifi_core_code_fffffff007fed374:
// 0xfffffff007fed374: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007fed378
_n51_wifi_core_code_fffffff007fed378:
// 0xfffffff007fed378: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fed37c
_n51_wifi_core_code_fffffff007fed37c:
// 0xfffffff007fed37c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed380
_n51_wifi_core_code_fffffff007fed380:
// 0xfffffff007fed380: ldr x8, [x8, #0x708]
ldr x8, [x8, #1808]
.globl _n51_wifi_core_code_fffffff007fed384
_n51_wifi_core_code_fffffff007fed384:
// 0xfffffff007fed384: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed388
_n51_wifi_core_code_fffffff007fed388:
// 0xfffffff007fed388: cbnz w0, #0xfffffff007fed488
cbnz w0, _n51_wifi_core_code_fffffff007fed488
.globl _n51_wifi_core_code_fffffff007fed38c
_n51_wifi_core_code_fffffff007fed38c:
// 0xfffffff007fed38c: ldr x0, [x19, #0x100]
ldr x0, [x19, #0x100]
.globl _n51_wifi_core_code_fffffff007fed390
_n51_wifi_core_code_fffffff007fed390:
// 0xfffffff007fed390: str x0, [x19, #0xa8]
str x0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed394
_n51_wifi_core_code_fffffff007fed394:
// 0xfffffff007fed394: cbz x0, #0xfffffff007fed430
cbz x0, _n51_wifi_core_code_fffffff007fed430
.globl _n51_wifi_core_code_fffffff007fed398
_n51_wifi_core_code_fffffff007fed398:
// 0xfffffff007fed398: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed39c
_n51_wifi_core_code_fffffff007fed39c:
// 0xfffffff007fed39c: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007fed3a0
_n51_wifi_core_code_fffffff007fed3a0:
// 0xfffffff007fed3a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed3a4
_n51_wifi_core_code_fffffff007fed3a4:
// 0xfffffff007fed3a4: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_core_code_fffffff007fed3a8
_n51_wifi_core_code_fffffff007fed3a8:
// 0xfffffff007fed3a8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fed3ac
_n51_wifi_core_code_fffffff007fed3ac:
// 0xfffffff007fed3ac: ldr x8, [x8, #0x6e8]
adrp x8, __ZN9IOService5startEPS_@GOTPAGE
ldr x8, [x8, __ZN9IOService5startEPS_@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fed3b0
_n51_wifi_core_code_fffffff007fed3b0:
// 0xfffffff007fed3b0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed3b4
_n51_wifi_core_code_fffffff007fed3b4:
// 0xfffffff007fed3b4: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007fed3b8
_n51_wifi_core_code_fffffff007fed3b8:
// 0xfffffff007fed3b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed3bc
_n51_wifi_core_code_fffffff007fed3bc:
// 0xfffffff007fed3bc: tbz w0, #0, #0xfffffff007fed45c
tbz w0, #0, _n51_wifi_core_code_fffffff007fed45c
.globl _n51_wifi_core_code_fffffff007fed3c0
_n51_wifi_core_code_fffffff007fed3c0:
// 0xfffffff007fed3c0: adrp x8, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff007fed3c4
_n51_wifi_core_code_fffffff007fed3c4:
// 0xfffffff007fed3c4: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fed3c8
_n51_wifi_core_code_fffffff007fed3c8:
// 0xfffffff007fed3c8: ldr x2, [x8, #0x190]
adrp x8, _gIOServicePlane@GOTPAGE
ldr x8, [x8, _gIOServicePlane@GOTPAGEOFF]
ldr x2, [x8]
.globl _n51_wifi_core_code_fffffff007fed3cc
_n51_wifi_core_code_fffffff007fed3cc:
// 0xfffffff007fed3cc: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed3d0
_n51_wifi_core_code_fffffff007fed3d0:
// 0xfffffff007fed3d0: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff007fed3d4
_n51_wifi_core_code_fffffff007fed3d4:
// 0xfffffff007fed3d4: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed3d8
_n51_wifi_core_code_fffffff007fed3d8:
// 0xfffffff007fed3d8: add x1, x1, #0xa82
adrp x1, L_n51_bus_base_string_fffffff00723aa82@PAGE
add x1, x1, L_n51_bus_base_string_fffffff00723aa82@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed3dc
_n51_wifi_core_code_fffffff007fed3dc:
// 0xfffffff007fed3dc: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff007fed3e0
_n51_wifi_core_code_fffffff007fed3e0:
// 0xfffffff007fed3e0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed3e4
_n51_wifi_core_code_fffffff007fed3e4:
// 0xfffffff007fed3e4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed3e8
_n51_wifi_core_code_fffffff007fed3e8:
// 0xfffffff007fed3e8: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fed3ec
_n51_wifi_core_code_fffffff007fed3ec:
// 0xfffffff007fed3ec: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fed3f0
_n51_wifi_core_code_fffffff007fed3f0:
// 0xfffffff007fed3f0: ldr x1, [x8, #0x538]
adrp x1, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fed3f4
_n51_wifi_core_code_fffffff007fed3f4:
// 0xfffffff007fed3f4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007fed3f8
_n51_wifi_core_code_fffffff007fed3f8:
// 0xfffffff007fed3f8: cbz x0, #0xfffffff007fed424
cbz x0, _n51_wifi_core_code_fffffff007fed424
.globl _n51_wifi_core_code_fffffff007fed3fc
_n51_wifi_core_code_fffffff007fed3fc:
// 0xfffffff007fed3fc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed400
_n51_wifi_core_code_fffffff007fed400:
// 0xfffffff007fed400: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff007fed404
_n51_wifi_core_code_fffffff007fed404:
// 0xfffffff007fed404: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed408
_n51_wifi_core_code_fffffff007fed408:
// 0xfffffff007fed408: cbz w0, #0xfffffff007fed424
cbz w0, _n51_wifi_core_code_fffffff007fed424
.globl _n51_wifi_core_code_fffffff007fed40c
_n51_wifi_core_code_fffffff007fed40c:
// 0xfffffff007fed40c: ldr x0, [x19, #0xa8]
ldr x0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed410
_n51_wifi_core_code_fffffff007fed410:
// 0xfffffff007fed410: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fed414
_n51_wifi_core_code_fffffff007fed414:
// 0xfffffff007fed414: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed418
_n51_wifi_core_code_fffffff007fed418:
// 0xfffffff007fed418: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fed41c
_n51_wifi_core_code_fffffff007fed41c:
// 0xfffffff007fed41c: b.ge #0xfffffff007fed49c
b.ge _n51_wifi_core_code_fffffff007fed49c
.globl _n51_wifi_core_code_fffffff007fed420
_n51_wifi_core_code_fffffff007fed420:
// 0xfffffff007fed420: tbz w8, #0x1f, #0xfffffff007fed4c8
tbz w8, #0x1f, _n51_wifi_core_code_fffffff007fed4c8
.globl _n51_wifi_core_code_fffffff007fed424
_n51_wifi_core_code_fffffff007fed424:
// 0xfffffff007fed424: str wzr, [x19, #0xb8]
str wzr, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff007fed428
_n51_wifi_core_code_fffffff007fed428:
// 0xfffffff007fed428: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff007fed42c
_n51_wifi_core_code_fffffff007fed42c:
// 0xfffffff007fed42c: b #0xfffffff007fed48c
b _n51_wifi_core_code_fffffff007fed48c
.globl _n51_wifi_core_code_fffffff007fed430
_n51_wifi_core_code_fffffff007fed430:
// 0xfffffff007fed430: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed434
_n51_wifi_core_code_fffffff007fed434:
// 0xfffffff007fed434: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff007fed438
_n51_wifi_core_code_fffffff007fed438:
// 0xfffffff007fed438: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed43c
_n51_wifi_core_code_fffffff007fed43c:
// 0xfffffff007fed43c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed440
_n51_wifi_core_code_fffffff007fed440:
// 0xfffffff007fed440: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007fed444
_n51_wifi_core_code_fffffff007fed444:
// 0xfffffff007fed444: adrp x8, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007fed448
_n51_wifi_core_code_fffffff007fed448:
// 0xfffffff007fed448: add x8, x8, #0xe78
adrp x8, L_n51_bus_base_string_fffffff0071bfe78@PAGE
add x8, x8, L_n51_bus_base_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed44c
_n51_wifi_core_code_fffffff007fed44c:
// 0xfffffff007fed44c: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed450
_n51_wifi_core_code_fffffff007fed450:
// 0xfffffff007fed450: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed454
_n51_wifi_core_code_fffffff007fed454:
// 0xfffffff007fed454: add x0, x0, #0xa59
adrp x0, L_n51_bus_base_string_fffffff00723aa59@PAGE
add x0, x0, L_n51_bus_base_string_fffffff00723aa59@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed458
_n51_wifi_core_code_fffffff007fed458:
// 0xfffffff007fed458: b #0xfffffff007fed484
b _n51_wifi_core_code_fffffff007fed484
.globl _n51_wifi_core_code_fffffff007fed45c
_n51_wifi_core_code_fffffff007fed45c:
// 0xfffffff007fed45c: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed460
_n51_wifi_core_code_fffffff007fed460:
// 0xfffffff007fed460: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff007fed464
_n51_wifi_core_code_fffffff007fed464:
// 0xfffffff007fed464: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed468
_n51_wifi_core_code_fffffff007fed468:
// 0xfffffff007fed468: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed46c
_n51_wifi_core_code_fffffff007fed46c:
// 0xfffffff007fed46c: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007fed470
_n51_wifi_core_code_fffffff007fed470:
// 0xfffffff007fed470: adrp x8, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007fed474
_n51_wifi_core_code_fffffff007fed474:
// 0xfffffff007fed474: add x8, x8, #0xe78
adrp x8, L_n51_bus_base_string_fffffff0071bfe78@PAGE
add x8, x8, L_n51_bus_base_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed478
_n51_wifi_core_code_fffffff007fed478:
// 0xfffffff007fed478: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed47c
_n51_wifi_core_code_fffffff007fed47c:
// 0xfffffff007fed47c: adrp x0, #0xfffffff007214000
nop
.globl _n51_wifi_core_code_fffffff007fed480
_n51_wifi_core_code_fffffff007fed480:
// 0xfffffff007fed480: add x0, x0, #0xe28
adrp x0, L_n51_bus_base_string_fffffff007214e28@PAGE
add x0, x0, L_n51_bus_base_string_fffffff007214e28@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed484
_n51_wifi_core_code_fffffff007fed484:
// 0xfffffff007fed484: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff007fed488
_n51_wifi_core_code_fffffff007fed488:
// 0xfffffff007fed488: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fed48c
_n51_wifi_core_code_fffffff007fed48c:
// 0xfffffff007fed48c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fed490
_n51_wifi_core_code_fffffff007fed490:
// 0xfffffff007fed490: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed494
_n51_wifi_core_code_fffffff007fed494:
// 0xfffffff007fed494: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fed498
_n51_wifi_core_code_fffffff007fed498:
// 0xfffffff007fed498: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed49c
_n51_wifi_core_code_fffffff007fed49c:
// 0xfffffff007fed49c: mov w8, #0x9a
mov w8, #0x9a
.globl _n51_wifi_core_code_fffffff007fed4a0
_n51_wifi_core_code_fffffff007fed4a0:
// 0xfffffff007fed4a0: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007fed4a4
_n51_wifi_core_code_fffffff007fed4a4:
// 0xfffffff007fed4a4: add x9, x9, #0xe78
adrp x9, L_n51_bus_base_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_bus_base_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed4a8
_n51_wifi_core_code_fffffff007fed4a8:
// 0xfffffff007fed4a8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed4ac
_n51_wifi_core_code_fffffff007fed4ac:
// 0xfffffff007fed4ac: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed4b0
_n51_wifi_core_code_fffffff007fed4b0:
// 0xfffffff007fed4b0: add x1, x1, #0xa8e
adrp x1, L_n51_bus_base_string_fffffff00723aa8e@PAGE
add x1, x1, L_n51_bus_base_string_fffffff00723aa8e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed4b4
_n51_wifi_core_code_fffffff007fed4b4:
// 0xfffffff007fed4b4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007fed4b8
_n51_wifi_core_code_fffffff007fed4b8:
// 0xfffffff007fed4b8: ldr x0, [x19, #0xa8]
ldr x0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed4bc
_n51_wifi_core_code_fffffff007fed4bc:
// 0xfffffff007fed4bc: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fed4c0
_n51_wifi_core_code_fffffff007fed4c0:
// 0xfffffff007fed4c0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed4c4
_n51_wifi_core_code_fffffff007fed4c4:
// 0xfffffff007fed4c4: tbnz w8, #0x1f, #0xfffffff007fed424
tbnz w8, #0x1f, _n51_wifi_core_code_fffffff007fed424
.globl _n51_wifi_core_code_fffffff007fed4c8
_n51_wifi_core_code_fffffff007fed4c8:
// 0xfffffff007fed4c8: mov w8, #0x9b
mov w8, #0x9b
.globl _n51_wifi_core_code_fffffff007fed4cc
_n51_wifi_core_code_fffffff007fed4cc:
// 0xfffffff007fed4cc: adrp x20, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007fed4d0
_n51_wifi_core_code_fffffff007fed4d0:
// 0xfffffff007fed4d0: add x20, x20, #0xe78
adrp x20, L_n51_bus_base_string_fffffff0071bfe78@PAGE
add x20, x20, L_n51_bus_base_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed4d4
_n51_wifi_core_code_fffffff007fed4d4:
// 0xfffffff007fed4d4: stp x20, x8, [sp]
stp x20, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed4d8
_n51_wifi_core_code_fffffff007fed4d8:
// 0xfffffff007fed4d8: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed4dc
_n51_wifi_core_code_fffffff007fed4dc:
// 0xfffffff007fed4dc: add x1, x1, #0xa9e
adrp x1, L_n51_bus_base_string_fffffff00723aa9e@PAGE
add x1, x1, L_n51_bus_base_string_fffffff00723aa9e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed4e0
_n51_wifi_core_code_fffffff007fed4e0:
// 0xfffffff007fed4e0: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff007fed4e4
_n51_wifi_core_code_fffffff007fed4e4:
// 0xfffffff007fed4e4: ldr x0, [x19, #0xa8]
ldr x0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed4e8
_n51_wifi_core_code_fffffff007fed4e8:
// 0xfffffff007fed4e8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fed4ec
_n51_wifi_core_code_fffffff007fed4ec:
// 0xfffffff007fed4ec: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed4f0
_n51_wifi_core_code_fffffff007fed4f0:
// 0xfffffff007fed4f0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fed4f4
_n51_wifi_core_code_fffffff007fed4f4:
// 0xfffffff007fed4f4: b.lt #0xfffffff007fed424
b.lt _n51_wifi_core_code_fffffff007fed424
.globl _n51_wifi_core_code_fffffff007fed4f8
_n51_wifi_core_code_fffffff007fed4f8:
// 0xfffffff007fed4f8: mov w8, #0x9c
mov w8, #0x9c
.globl _n51_wifi_core_code_fffffff007fed4fc
_n51_wifi_core_code_fffffff007fed4fc:
// 0xfffffff007fed4fc: stp x20, x8, [sp]
stp x20, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed500
_n51_wifi_core_code_fffffff007fed500:
// 0xfffffff007fed500: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed504
_n51_wifi_core_code_fffffff007fed504:
// 0xfffffff007fed504: add x1, x1, #0xafa
adrp x1, L_n51_bus_base_string_fffffff00723aafa@PAGE
add x1, x1, L_n51_bus_base_string_fffffff00723aafa@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed508
_n51_wifi_core_code_fffffff007fed508:
// 0xfffffff007fed508: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007fed50c
_n51_wifi_core_code_fffffff007fed50c:
// 0xfffffff007fed50c: ldr x0, [x19, #0xa8]
ldr x0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed510
_n51_wifi_core_code_fffffff007fed510:
// 0xfffffff007fed510: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fed514
_n51_wifi_core_code_fffffff007fed514:
// 0xfffffff007fed514: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed518
_n51_wifi_core_code_fffffff007fed518:
// 0xfffffff007fed518: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fed51c
_n51_wifi_core_code_fffffff007fed51c:
// 0xfffffff007fed51c: b.lt #0xfffffff007fed424
b.lt _n51_wifi_core_code_fffffff007fed424
.globl _n51_wifi_core_code_fffffff007fed520
_n51_wifi_core_code_fffffff007fed520:
// 0xfffffff007fed520: mov w8, #0x9d
mov w8, #0x9d
.globl _n51_wifi_core_code_fffffff007fed524
_n51_wifi_core_code_fffffff007fed524:
// 0xfffffff007fed524: stp x20, x8, [sp]
stp x20, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed528
_n51_wifi_core_code_fffffff007fed528:
// 0xfffffff007fed528: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed52c
_n51_wifi_core_code_fffffff007fed52c:
// 0xfffffff007fed52c: add x1, x1, #0xa8e
adrp x1, L_n51_bus_base_string_fffffff00723aa8e@PAGE
add x1, x1, L_n51_bus_base_string_fffffff00723aa8e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed530
_n51_wifi_core_code_fffffff007fed530:
// 0xfffffff007fed530: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007fed534
_n51_wifi_core_code_fffffff007fed534:
// 0xfffffff007fed534: b #0xfffffff007fed424
b _n51_wifi_core_code_fffffff007fed424
.globl _n51_wifi_core_code_fffffff007fed538
_n51_wifi_core_code_fffffff007fed538:
// 0xfffffff007fed538: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007fed53c
_n51_wifi_core_code_fffffff007fed53c:
// 0xfffffff007fed53c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed540
_n51_wifi_core_code_fffffff007fed540:
// 0xfffffff007fed540: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fed544
_n51_wifi_core_code_fffffff007fed544:
// 0xfffffff007fed544: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fed548
_n51_wifi_core_code_fffffff007fed548:
// 0xfffffff007fed548: adrp x8, #0xfffffff0073e2000
nop
.globl _n51_wifi_core_code_fffffff007fed54c
_n51_wifi_core_code_fffffff007fed54c:
// 0xfffffff007fed54c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fed550
_n51_wifi_core_code_fffffff007fed550:
// 0xfffffff007fed550: ldr x8, [x8, #0x6f0]
adrp x8, __ZN9IOService4stopEPS_@GOTPAGE
ldr x8, [x8, __ZN9IOService4stopEPS_@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fed554
_n51_wifi_core_code_fffffff007fed554:
// 0xfffffff007fed554: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed558
_n51_wifi_core_code_fffffff007fed558:
// 0xfffffff007fed558: ldr x0, [x19, #0xa8]
ldr x0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed55c
_n51_wifi_core_code_fffffff007fed55c:
// 0xfffffff007fed55c: cbz x0, #0xfffffff007fed56c
cbz x0, _n51_wifi_core_code_fffffff007fed56c
.globl _n51_wifi_core_code_fffffff007fed560
_n51_wifi_core_code_fffffff007fed560:
// 0xfffffff007fed560: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed564
_n51_wifi_core_code_fffffff007fed564:
// 0xfffffff007fed564: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007fed568
_n51_wifi_core_code_fffffff007fed568:
// 0xfffffff007fed568: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed56c
_n51_wifi_core_code_fffffff007fed56c:
// 0xfffffff007fed56c: str xzr, [x19, #0xa8]
str xzr, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed570
_n51_wifi_core_code_fffffff007fed570:
// 0xfffffff007fed570: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed574
_n51_wifi_core_code_fffffff007fed574:
// 0xfffffff007fed574: ldr x1, [x8, #0x710]
ldr x1, [x8, #1816]
.globl _n51_wifi_core_code_fffffff007fed578
_n51_wifi_core_code_fffffff007fed578:
// 0xfffffff007fed578: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed57c
_n51_wifi_core_code_fffffff007fed57c:
// 0xfffffff007fed57c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed580
_n51_wifi_core_code_fffffff007fed580:
// 0xfffffff007fed580: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fed584
_n51_wifi_core_code_fffffff007fed584:
// 0xfffffff007fed584: br x1
br x1
.globl _n51_wifi_core_code_fffffff007fed588
_n51_wifi_core_code_fffffff007fed588:
// 0xfffffff007fed588: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007fed58c
_n51_wifi_core_code_fffffff007fed58c:
// 0xfffffff007fed58c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed590
_n51_wifi_core_code_fffffff007fed590:
// 0xfffffff007fed590: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fed594
_n51_wifi_core_code_fffffff007fed594:
// 0xfffffff007fed594: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff007fed598
_n51_wifi_core_code_fffffff007fed598:
// 0xfffffff007fed598: lsr w8, w1, #0xe
lsr w8, w1, #0xe
.globl _n51_wifi_core_code_fffffff007fed59c
_n51_wifi_core_code_fffffff007fed59c:
// 0xfffffff007fed59c: mov w9, #0x8ffe
mov w9, #0x8ffe
.globl _n51_wifi_core_code_fffffff007fed5a0
_n51_wifi_core_code_fffffff007fed5a0:
// 0xfffffff007fed5a0: movk w9, #3, lsl #16
movk w9, #3, lsl #16
.globl _n51_wifi_core_code_fffffff007fed5a4
_n51_wifi_core_code_fffffff007fed5a4:
// 0xfffffff007fed5a4: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff007fed5a8
_n51_wifi_core_code_fffffff007fed5a8:
// 0xfffffff007fed5a8: b.ne #0xfffffff007fed5d8
b.ne _n51_wifi_core_code_fffffff007fed5d8
.globl _n51_wifi_core_code_fffffff007fed5ac
_n51_wifi_core_code_fffffff007fed5ac:
// 0xfffffff007fed5ac: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff007fed5b0
_n51_wifi_core_code_fffffff007fed5b0:
// 0xfffffff007fed5b0: adrp x9, #0xfffffff00748a000
nop
.globl _n51_wifi_core_code_fffffff007fed5b4
_n51_wifi_core_code_fffffff007fed5b4:
// 0xfffffff007fed5b4: add x9, x9, #0x4e8
adrp x9, _n51_wifi_core_data_fffffff00748a4e8@PAGE
add x9, x9, _n51_wifi_core_data_fffffff00748a4e8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed5b8
_n51_wifi_core_code_fffffff007fed5b8:
// 0xfffffff007fed5b8: add x9, x9, #8
add x9, x9, #8
.globl _n51_wifi_core_code_fffffff007fed5bc
_n51_wifi_core_code_fffffff007fed5bc:
// 0xfffffff007fed5bc: ldur w10, [x9, #-8]
ldur w10, [x9, #-8]
.globl _n51_wifi_core_code_fffffff007fed5c0
_n51_wifi_core_code_fffffff007fed5c0:
// 0xfffffff007fed5c0: cmp w10, w19
cmp w10, w19
.globl _n51_wifi_core_code_fffffff007fed5c4
_n51_wifi_core_code_fffffff007fed5c4:
// 0xfffffff007fed5c4: b.eq #0xfffffff007fed5fc
b.eq _n51_wifi_core_code_fffffff007fed5fc
.globl _n51_wifi_core_code_fffffff007fed5c8
_n51_wifi_core_code_fffffff007fed5c8:
// 0xfffffff007fed5c8: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff007fed5cc
_n51_wifi_core_code_fffffff007fed5cc:
// 0xfffffff007fed5cc: add x9, x9, #0x10
add x9, x9, #0x10
.globl _n51_wifi_core_code_fffffff007fed5d0
_n51_wifi_core_code_fffffff007fed5d0:
// 0xfffffff007fed5d0: cmp x8, #0xf1
cmp x8, #0xf1
.globl _n51_wifi_core_code_fffffff007fed5d4
_n51_wifi_core_code_fffffff007fed5d4:
// 0xfffffff007fed5d4: b.ls #0xfffffff007fed5bc
b.ls _n51_wifi_core_code_fffffff007fed5bc
.globl _n51_wifi_core_code_fffffff007fed5d8
_n51_wifi_core_code_fffffff007fed5d8:
// 0xfffffff007fed5d8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed5dc
_n51_wifi_core_code_fffffff007fed5dc:
// 0xfffffff007fed5dc: ldr x8, [x8, #0x368]
ldr x8, [x8, #880]
.globl _n51_wifi_core_code_fffffff007fed5e0
_n51_wifi_core_code_fffffff007fed5e0:
// 0xfffffff007fed5e0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed5e4
_n51_wifi_core_code_fffffff007fed5e4:
// 0xfffffff007fed5e4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed5e8
_n51_wifi_core_code_fffffff007fed5e8:
// 0xfffffff007fed5e8: ldr x2, [x8, #0x468]
ldr x2, [x8, #1136]
.globl _n51_wifi_core_code_fffffff007fed5ec
_n51_wifi_core_code_fffffff007fed5ec:
// 0xfffffff007fed5ec: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007fed5f0
_n51_wifi_core_code_fffffff007fed5f0:
// 0xfffffff007fed5f0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed5f4
_n51_wifi_core_code_fffffff007fed5f4:
// 0xfffffff007fed5f4: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fed5f8
_n51_wifi_core_code_fffffff007fed5f8:
// 0xfffffff007fed5f8: br x2
br x2
.globl _n51_wifi_core_code_fffffff007fed5fc
_n51_wifi_core_code_fffffff007fed5fc:
// 0xfffffff007fed5fc: ldr x0, [x9]
ldr x0, [x9]
.globl _n51_wifi_core_code_fffffff007fed600
_n51_wifi_core_code_fffffff007fed600:
// 0xfffffff007fed600: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed604
_n51_wifi_core_code_fffffff007fed604:
// 0xfffffff007fed604: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fed608
_n51_wifi_core_code_fffffff007fed608:
// 0xfffffff007fed608: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed60c
_n51_wifi_core_code_fffffff007fed60c:
// 0xfffffff007fed60c: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007fed610
_n51_wifi_core_code_fffffff007fed610:
// 0xfffffff007fed610: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed614
_n51_wifi_core_code_fffffff007fed614:
// 0xfffffff007fed614: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fed618
_n51_wifi_core_code_fffffff007fed618:
// 0xfffffff007fed618: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff007fed61c
_n51_wifi_core_code_fffffff007fed61c:
// 0xfffffff007fed61c: lsr w8, w1, #0xe
lsr w8, w1, #0xe
.globl _n51_wifi_core_code_fffffff007fed620
_n51_wifi_core_code_fffffff007fed620:
// 0xfffffff007fed620: mov w9, #0x8ffe
mov w9, #0x8ffe
.globl _n51_wifi_core_code_fffffff007fed624
_n51_wifi_core_code_fffffff007fed624:
// 0xfffffff007fed624: movk w9, #3, lsl #16
movk w9, #3, lsl #16
.globl _n51_wifi_core_code_fffffff007fed628
_n51_wifi_core_code_fffffff007fed628:
// 0xfffffff007fed628: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff007fed62c
_n51_wifi_core_code_fffffff007fed62c:
// 0xfffffff007fed62c: b.ne #0xfffffff007fed65c
b.ne _n51_wifi_core_code_fffffff007fed65c
.globl _n51_wifi_core_code_fffffff007fed630
_n51_wifi_core_code_fffffff007fed630:
// 0xfffffff007fed630: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff007fed634
_n51_wifi_core_code_fffffff007fed634:
// 0xfffffff007fed634: adrp x9, #0xfffffff00748a000
nop
.globl _n51_wifi_core_code_fffffff007fed638
_n51_wifi_core_code_fffffff007fed638:
// 0xfffffff007fed638: add x9, x9, #0x4e8
adrp x9, _n51_wifi_core_data_fffffff00748a4e8@PAGE
add x9, x9, _n51_wifi_core_data_fffffff00748a4e8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed63c
_n51_wifi_core_code_fffffff007fed63c:
// 0xfffffff007fed63c: add x9, x9, #4
add x9, x9, #4
.globl _n51_wifi_core_code_fffffff007fed640
_n51_wifi_core_code_fffffff007fed640:
// 0xfffffff007fed640: ldur w10, [x9, #-4]
ldur w10, [x9, #-4]
.globl _n51_wifi_core_code_fffffff007fed644
_n51_wifi_core_code_fffffff007fed644:
// 0xfffffff007fed644: cmp w10, w19
cmp w10, w19
.globl _n51_wifi_core_code_fffffff007fed648
_n51_wifi_core_code_fffffff007fed648:
// 0xfffffff007fed648: b.eq #0xfffffff007fed680
b.eq _n51_wifi_core_code_fffffff007fed680
.globl _n51_wifi_core_code_fffffff007fed64c
_n51_wifi_core_code_fffffff007fed64c:
// 0xfffffff007fed64c: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff007fed650
_n51_wifi_core_code_fffffff007fed650:
// 0xfffffff007fed650: add x9, x9, #0x10
add x9, x9, #0x10
.globl _n51_wifi_core_code_fffffff007fed654
_n51_wifi_core_code_fffffff007fed654:
// 0xfffffff007fed654: cmp x8, #0xf1
cmp x8, #0xf1
.globl _n51_wifi_core_code_fffffff007fed658
_n51_wifi_core_code_fffffff007fed658:
// 0xfffffff007fed658: b.ls #0xfffffff007fed640
b.ls _n51_wifi_core_code_fffffff007fed640
.globl _n51_wifi_core_code_fffffff007fed65c
_n51_wifi_core_code_fffffff007fed65c:
// 0xfffffff007fed65c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed660
_n51_wifi_core_code_fffffff007fed660:
// 0xfffffff007fed660: ldr x8, [x8, #0x368]
ldr x8, [x8, #880]
.globl _n51_wifi_core_code_fffffff007fed664
_n51_wifi_core_code_fffffff007fed664:
// 0xfffffff007fed664: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed668
_n51_wifi_core_code_fffffff007fed668:
// 0xfffffff007fed668: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed66c
_n51_wifi_core_code_fffffff007fed66c:
// 0xfffffff007fed66c: ldr x2, [x8, #0x470]
ldr x2, [x8, #1144]
.globl _n51_wifi_core_code_fffffff007fed670
_n51_wifi_core_code_fffffff007fed670:
// 0xfffffff007fed670: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007fed674
_n51_wifi_core_code_fffffff007fed674:
// 0xfffffff007fed674: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed678
_n51_wifi_core_code_fffffff007fed678:
// 0xfffffff007fed678: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fed67c
_n51_wifi_core_code_fffffff007fed67c:
// 0xfffffff007fed67c: br x2
br x2
.globl _n51_wifi_core_code_fffffff007fed680
_n51_wifi_core_code_fffffff007fed680:
// 0xfffffff007fed680: ldr w0, [x9]
ldr w0, [x9]
.globl _n51_wifi_core_code_fffffff007fed684
_n51_wifi_core_code_fffffff007fed684:
// 0xfffffff007fed684: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed688
_n51_wifi_core_code_fffffff007fed688:
// 0xfffffff007fed688: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fed68c
_n51_wifi_core_code_fffffff007fed68c:
// 0xfffffff007fed68c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed690
_n51_wifi_core_code_fffffff007fed690:
// 0xfffffff007fed690: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fed694
_n51_wifi_core_code_fffffff007fed694:
// 0xfffffff007fed694: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed698
_n51_wifi_core_code_fffffff007fed698:
// 0xfffffff007fed698: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fed69c
_n51_wifi_core_code_fffffff007fed69c:
// 0xfffffff007fed69c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed6a0
_n51_wifi_core_code_fffffff007fed6a0:
// 0xfffffff007fed6a0: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff007fed6a4
_n51_wifi_core_code_fffffff007fed6a4:
// 0xfffffff007fed6a4: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fed6a8
_n51_wifi_core_code_fffffff007fed6a8:
// 0xfffffff007fed6a8: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fed6ac
_n51_wifi_core_code_fffffff007fed6ac:
// 0xfffffff007fed6ac: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fed6b0
_n51_wifi_core_code_fffffff007fed6b0:
// 0xfffffff007fed6b0: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fed6b4
_n51_wifi_core_code_fffffff007fed6b4:
// 0xfffffff007fed6b4: mov x21, x2
mov x21, x2
.globl _n51_wifi_core_code_fffffff007fed6b8
_n51_wifi_core_code_fffffff007fed6b8:
// 0xfffffff007fed6b8: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007fed6bc
_n51_wifi_core_code_fffffff007fed6bc:
// 0xfffffff007fed6bc: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fed6c0
_n51_wifi_core_code_fffffff007fed6c0:
// 0xfffffff007fed6c0: ldr x0, [x0, #0xa8]
ldr x0, [x0, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed6c4
_n51_wifi_core_code_fffffff007fed6c4:
// 0xfffffff007fed6c4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fed6c8
_n51_wifi_core_code_fffffff007fed6c8:
// 0xfffffff007fed6c8: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed6cc
_n51_wifi_core_code_fffffff007fed6cc:
// 0xfffffff007fed6cc: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007fed6d0
_n51_wifi_core_code_fffffff007fed6d0:
// 0xfffffff007fed6d0: b.lt #0xfffffff007fed6dc
b.lt _n51_wifi_core_code_fffffff007fed6dc
.globl _n51_wifi_core_code_fffffff007fed6d4
_n51_wifi_core_code_fffffff007fed6d4:
// 0xfffffff007fed6d4: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff007fed6d8
_n51_wifi_core_code_fffffff007fed6d8:
// 0xfffffff007fed6d8: tbnz w8, #5, #0xfffffff007fed768
tbnz w8, #5, _n51_wifi_core_code_fffffff007fed768
.globl _n51_wifi_core_code_fffffff007fed6dc
_n51_wifi_core_code_fffffff007fed6dc:
// 0xfffffff007fed6dc: ldr w8, [x19, #0xa0]
ldr w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff007fed6e0
_n51_wifi_core_code_fffffff007fed6e0:
// 0xfffffff007fed6e0: cbnz w8, #0xfffffff007fed748
cbnz w8, _n51_wifi_core_code_fffffff007fed748
.globl _n51_wifi_core_code_fffffff007fed6e4
_n51_wifi_core_code_fffffff007fed6e4:
// 0xfffffff007fed6e4: str x20, [x19, #0x98]
str x20, [x19, #0x98]
.globl _n51_wifi_core_code_fffffff007fed6e8
_n51_wifi_core_code_fffffff007fed6e8:
// 0xfffffff007fed6e8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007fed6ec
_n51_wifi_core_code_fffffff007fed6ec:
// 0xfffffff007fed6ec: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007fed6f0
_n51_wifi_core_code_fffffff007fed6f0:
// 0xfffffff007fed6f0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fed6f4
_n51_wifi_core_code_fffffff007fed6f4:
// 0xfffffff007fed6f4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed6f8
_n51_wifi_core_code_fffffff007fed6f8:
// 0xfffffff007fed6f8: str x21, [x19, #0x120]
str x21, [x19, #0x120]
.globl _n51_wifi_core_code_fffffff007fed6fc
_n51_wifi_core_code_fffffff007fed6fc:
// 0xfffffff007fed6fc: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff007fed700
_n51_wifi_core_code_fffffff007fed700:
// 0xfffffff007fed700: strb w8, [x19, #0x118]
strb w8, [x19, #0x118]
.globl _n51_wifi_core_code_fffffff007fed704
_n51_wifi_core_code_fffffff007fed704:
// 0xfffffff007fed704: adrp x8, #0xfffffff0087c9000
nop
.globl _n51_wifi_core_code_fffffff007fed708
_n51_wifi_core_code_fffffff007fed708:
// 0xfffffff007fed708: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fed70c
_n51_wifi_core_code_fffffff007fed70c:
// 0xfffffff007fed70c: ldr x0, [x8, #0xf80]
adrp x0, L_n51_bus_base_string_fffffff007227d07@PAGE
add x0, x0, L_n51_bus_base_string_fffffff007227d07@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed710
_n51_wifi_core_code_fffffff007fed710:
// 0xfffffff007fed710: bl #0xfffffff007c31b1c
bl __ZN15IORegistryEntry8getPlaneEPKc
.globl _n51_wifi_core_code_fffffff007fed714
_n51_wifi_core_code_fffffff007fed714:
// 0xfffffff007fed714: str x0, [x19, #0xb0]
str x0, [x19, #0xb0]
.globl _n51_wifi_core_code_fffffff007fed718
_n51_wifi_core_code_fffffff007fed718:
// 0xfffffff007fed718: cbz x0, #0xfffffff007fed734
cbz x0, _n51_wifi_core_code_fffffff007fed734
.globl _n51_wifi_core_code_fffffff007fed71c
_n51_wifi_core_code_fffffff007fed71c:
// 0xfffffff007fed71c: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff007fed720
_n51_wifi_core_code_fffffff007fed720:
// 0xfffffff007fed720: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed724
_n51_wifi_core_code_fffffff007fed724:
// 0xfffffff007fed724: ldr x8, [x8, #0x1b0]
ldr x8, [x8, #440]
.globl _n51_wifi_core_code_fffffff007fed728
_n51_wifi_core_code_fffffff007fed728:
// 0xfffffff007fed728: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed72c
_n51_wifi_core_code_fffffff007fed72c:
// 0xfffffff007fed72c: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007fed730
_n51_wifi_core_code_fffffff007fed730:
// 0xfffffff007fed730: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed734
_n51_wifi_core_code_fffffff007fed734:
// 0xfffffff007fed734: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed738
_n51_wifi_core_code_fffffff007fed738:
// 0xfffffff007fed738: ldr x8, [x8, #0x6f0]
ldr x8, [x8, #1784]
.globl _n51_wifi_core_code_fffffff007fed73c
_n51_wifi_core_code_fffffff007fed73c:
// 0xfffffff007fed73c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed740
_n51_wifi_core_code_fffffff007fed740:
// 0xfffffff007fed740: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed744
_n51_wifi_core_code_fffffff007fed744:
// 0xfffffff007fed744: ldr w8, [x19, #0xa0]
ldr w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff007fed748
_n51_wifi_core_code_fffffff007fed748:
// 0xfffffff007fed748: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff007fed74c
_n51_wifi_core_code_fffffff007fed74c:
// 0xfffffff007fed74c: str w8, [x19, #0xa0]
str w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff007fed750
_n51_wifi_core_code_fffffff007fed750:
// 0xfffffff007fed750: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fed754
_n51_wifi_core_code_fffffff007fed754:
// 0xfffffff007fed754: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fed758
_n51_wifi_core_code_fffffff007fed758:
// 0xfffffff007fed758: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fed75c
_n51_wifi_core_code_fffffff007fed75c:
// 0xfffffff007fed75c: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fed760
_n51_wifi_core_code_fffffff007fed760:
// 0xfffffff007fed760: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff007fed764
_n51_wifi_core_code_fffffff007fed764:
// 0xfffffff007fed764: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed768
_n51_wifi_core_code_fffffff007fed768:
// 0xfffffff007fed768: ldr w8, [x19, #0xa0]
ldr w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff007fed76c
_n51_wifi_core_code_fffffff007fed76c:
// 0xfffffff007fed76c: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed770
_n51_wifi_core_code_fffffff007fed770:
// 0xfffffff007fed770: mov w8, #0xe3
mov w8, #0xe3
.globl _n51_wifi_core_code_fffffff007fed774
_n51_wifi_core_code_fffffff007fed774:
// 0xfffffff007fed774: adrp x9, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed778
_n51_wifi_core_code_fffffff007fed778:
// 0xfffffff007fed778: add x9, x9, #0xa4a
adrp x9, L_n51_bus_base_string_fffffff00723aa4a@PAGE
add x9, x9, L_n51_bus_base_string_fffffff00723aa4a@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed77c
_n51_wifi_core_code_fffffff007fed77c:
// 0xfffffff007fed77c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed780
_n51_wifi_core_code_fffffff007fed780:
// 0xfffffff007fed780: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed784
_n51_wifi_core_code_fffffff007fed784:
// 0xfffffff007fed784: add x2, x2, #0xa2d
adrp x2, L_n51_bus_base_string_fffffff00723aa2d@PAGE
add x2, x2, L_n51_bus_base_string_fffffff00723aa2d@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed788
_n51_wifi_core_code_fffffff007fed788:
// 0xfffffff007fed788: mov w1, #0x200000
mov w1, #0x200000
.globl _n51_wifi_core_code_fffffff007fed78c
_n51_wifi_core_code_fffffff007fed78c:
// 0xfffffff007fed78c: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007fed790
_n51_wifi_core_code_fffffff007fed790:
// 0xfffffff007fed790: b #0xfffffff007fed6dc
b _n51_wifi_core_code_fffffff007fed6dc
.globl _n51_wifi_core_code_fffffff007fed794
_n51_wifi_core_code_fffffff007fed794:
// 0xfffffff007fed794: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fed798
_n51_wifi_core_code_fffffff007fed798:
// 0xfffffff007fed798: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fed79c
_n51_wifi_core_code_fffffff007fed79c:
// 0xfffffff007fed79c: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fed7a0
_n51_wifi_core_code_fffffff007fed7a0:
// 0xfffffff007fed7a0: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fed7a4
_n51_wifi_core_code_fffffff007fed7a4:
// 0xfffffff007fed7a4: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007fed7a8
_n51_wifi_core_code_fffffff007fed7a8:
// 0xfffffff007fed7a8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fed7ac
_n51_wifi_core_code_fffffff007fed7ac:
// 0xfffffff007fed7ac: ldr x0, [x0, #0xa8]
ldr x0, [x0, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed7b0
_n51_wifi_core_code_fffffff007fed7b0:
// 0xfffffff007fed7b0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fed7b4
_n51_wifi_core_code_fffffff007fed7b4:
// 0xfffffff007fed7b4: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed7b8
_n51_wifi_core_code_fffffff007fed7b8:
// 0xfffffff007fed7b8: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007fed7bc
_n51_wifi_core_code_fffffff007fed7bc:
// 0xfffffff007fed7bc: b.lt #0xfffffff007fed7c8
b.lt _n51_wifi_core_code_fffffff007fed7c8
.globl _n51_wifi_core_code_fffffff007fed7c0
_n51_wifi_core_code_fffffff007fed7c0:
// 0xfffffff007fed7c0: ldrb w8, [x8, #0x22]
ldrb w8, [x8, #0x22]
.globl _n51_wifi_core_code_fffffff007fed7c4
_n51_wifi_core_code_fffffff007fed7c4:
// 0xfffffff007fed7c4: tbnz w8, #5, #0xfffffff007fed838
tbnz w8, #5, _n51_wifi_core_code_fffffff007fed838
.globl _n51_wifi_core_code_fffffff007fed7c8
_n51_wifi_core_code_fffffff007fed7c8:
// 0xfffffff007fed7c8: ldr w8, [x19, #0xa0]
ldr w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff007fed7cc
_n51_wifi_core_code_fffffff007fed7cc:
// 0xfffffff007fed7cc: subs w8, w8, #1
subs w8, w8, #1
.globl _n51_wifi_core_code_fffffff007fed7d0
_n51_wifi_core_code_fffffff007fed7d0:
// 0xfffffff007fed7d0: str w8, [x19, #0xa0]
str w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff007fed7d4
_n51_wifi_core_code_fffffff007fed7d4:
// 0xfffffff007fed7d4: b.ne #0xfffffff007fed824
b.ne _n51_wifi_core_code_fffffff007fed824
.globl _n51_wifi_core_code_fffffff007fed7d8
_n51_wifi_core_code_fffffff007fed7d8:
// 0xfffffff007fed7d8: strb wzr, [x19, #0x118]
strb wzr, [x19, #0x118]
.globl _n51_wifi_core_code_fffffff007fed7dc
_n51_wifi_core_code_fffffff007fed7dc:
// 0xfffffff007fed7dc: str xzr, [x19, #0x120]
str xzr, [x19, #0x120]
.globl _n51_wifi_core_code_fffffff007fed7e0
_n51_wifi_core_code_fffffff007fed7e0:
// 0xfffffff007fed7e0: ldr x0, [x19, #0x98]
ldr x0, [x19, #0x98]
.globl _n51_wifi_core_code_fffffff007fed7e4
_n51_wifi_core_code_fffffff007fed7e4:
// 0xfffffff007fed7e4: cbz x0, #0xfffffff007fed7f8
cbz x0, _n51_wifi_core_code_fffffff007fed7f8
.globl _n51_wifi_core_code_fffffff007fed7e8
_n51_wifi_core_code_fffffff007fed7e8:
// 0xfffffff007fed7e8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed7ec
_n51_wifi_core_code_fffffff007fed7ec:
// 0xfffffff007fed7ec: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007fed7f0
_n51_wifi_core_code_fffffff007fed7f0:
// 0xfffffff007fed7f0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed7f4
_n51_wifi_core_code_fffffff007fed7f4:
// 0xfffffff007fed7f4: str xzr, [x19, #0x98]
str xzr, [x19, #0x98]
.globl _n51_wifi_core_code_fffffff007fed7f8
_n51_wifi_core_code_fffffff007fed7f8:
// 0xfffffff007fed7f8: ldr x2, [x19, #0xb0]
ldr x2, [x19, #0xb0]
.globl _n51_wifi_core_code_fffffff007fed7fc
_n51_wifi_core_code_fffffff007fed7fc:
// 0xfffffff007fed7fc: cbz x2, #0xfffffff007fed814
cbz x2, _n51_wifi_core_code_fffffff007fed814
.globl _n51_wifi_core_code_fffffff007fed800
_n51_wifi_core_code_fffffff007fed800:
// 0xfffffff007fed800: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed804
_n51_wifi_core_code_fffffff007fed804:
// 0xfffffff007fed804: ldr x8, [x8, #0x1b8]
ldr x8, [x8, #448]
.globl _n51_wifi_core_code_fffffff007fed808
_n51_wifi_core_code_fffffff007fed808:
// 0xfffffff007fed808: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed80c
_n51_wifi_core_code_fffffff007fed80c:
// 0xfffffff007fed80c: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007fed810
_n51_wifi_core_code_fffffff007fed810:
// 0xfffffff007fed810: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed814
_n51_wifi_core_code_fffffff007fed814:
// 0xfffffff007fed814: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed818
_n51_wifi_core_code_fffffff007fed818:
// 0xfffffff007fed818: ldr x8, [x8, #0x6f8]
ldr x8, [x8, #1792]
.globl _n51_wifi_core_code_fffffff007fed81c
_n51_wifi_core_code_fffffff007fed81c:
// 0xfffffff007fed81c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed820
_n51_wifi_core_code_fffffff007fed820:
// 0xfffffff007fed820: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed824
_n51_wifi_core_code_fffffff007fed824:
// 0xfffffff007fed824: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fed828
_n51_wifi_core_code_fffffff007fed828:
// 0xfffffff007fed828: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fed82c
_n51_wifi_core_code_fffffff007fed82c:
// 0xfffffff007fed82c: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fed830
_n51_wifi_core_code_fffffff007fed830:
// 0xfffffff007fed830: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fed834
_n51_wifi_core_code_fffffff007fed834:
// 0xfffffff007fed834: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed838
_n51_wifi_core_code_fffffff007fed838:
// 0xfffffff007fed838: ldr w8, [x19, #0xa0]
ldr w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff007fed83c
_n51_wifi_core_code_fffffff007fed83c:
// 0xfffffff007fed83c: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed840
_n51_wifi_core_code_fffffff007fed840:
// 0xfffffff007fed840: mov w8, #0x109
mov w8, #0x109
.globl _n51_wifi_core_code_fffffff007fed844
_n51_wifi_core_code_fffffff007fed844:
// 0xfffffff007fed844: adrp x9, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed848
_n51_wifi_core_code_fffffff007fed848:
// 0xfffffff007fed848: add x9, x9, #0xa39
adrp x9, L_n51_bus_base_string_fffffff00723aa39@PAGE
add x9, x9, L_n51_bus_base_string_fffffff00723aa39@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed84c
_n51_wifi_core_code_fffffff007fed84c:
// 0xfffffff007fed84c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed850
_n51_wifi_core_code_fffffff007fed850:
// 0xfffffff007fed850: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed854
_n51_wifi_core_code_fffffff007fed854:
// 0xfffffff007fed854: add x2, x2, #0xa2d
adrp x2, L_n51_bus_base_string_fffffff00723aa2d@PAGE
add x2, x2, L_n51_bus_base_string_fffffff00723aa2d@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed858
_n51_wifi_core_code_fffffff007fed858:
// 0xfffffff007fed858: mov w1, #0x200000
mov w1, #0x200000
.globl _n51_wifi_core_code_fffffff007fed85c
_n51_wifi_core_code_fffffff007fed85c:
// 0xfffffff007fed85c: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007fed860
_n51_wifi_core_code_fffffff007fed860:
// 0xfffffff007fed860: b #0xfffffff007fed7c8
b _n51_wifi_core_code_fffffff007fed7c8
.globl _n51_wifi_core_code_fffffff007fed864
_n51_wifi_core_code_fffffff007fed864:
// 0xfffffff007fed864: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff007fed868
_n51_wifi_core_code_fffffff007fed868:
// 0xfffffff007fed868: stp x22, x21, [sp, #0x30]
stp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fed86c
_n51_wifi_core_code_fffffff007fed86c:
// 0xfffffff007fed86c: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fed870
_n51_wifi_core_code_fffffff007fed870:
// 0xfffffff007fed870: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007fed874
_n51_wifi_core_code_fffffff007fed874:
// 0xfffffff007fed874: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff007fed878
_n51_wifi_core_code_fffffff007fed878:
// 0xfffffff007fed878: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fed87c
_n51_wifi_core_code_fffffff007fed87c:
// 0xfffffff007fed87c: cmp w1, #0x15
cmp w1, #0x15
.globl _n51_wifi_core_code_fffffff007fed880
_n51_wifi_core_code_fffffff007fed880:
// 0xfffffff007fed880: b.ne #0xfffffff007fed8cc
b.ne _n51_wifi_core_code_fffffff007fed8cc
.globl _n51_wifi_core_code_fffffff007fed884
_n51_wifi_core_code_fffffff007fed884:
// 0xfffffff007fed884: cmp w2, #6
cmp w2, #6
.globl _n51_wifi_core_code_fffffff007fed888
_n51_wifi_core_code_fffffff007fed888:
// 0xfffffff007fed888: b.hi #0xfffffff007fed910
b.hi _n51_wifi_core_code_fffffff007fed910
.globl _n51_wifi_core_code_fffffff007fed88c
_n51_wifi_core_code_fffffff007fed88c:
// 0xfffffff007fed88c: ldr x0, [x19, #0xa8]
ldr x0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed890
_n51_wifi_core_code_fffffff007fed890:
// 0xfffffff007fed890: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fed894
_n51_wifi_core_code_fffffff007fed894:
// 0xfffffff007fed894: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed898
_n51_wifi_core_code_fffffff007fed898:
// 0xfffffff007fed898: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fed89c
_n51_wifi_core_code_fffffff007fed89c:
// 0xfffffff007fed89c: b.lt #0xfffffff007fed940
b.lt _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed8a0
_n51_wifi_core_code_fffffff007fed8a0:
// 0xfffffff007fed8a0: mov w8, #7
mov w8, #7
.globl _n51_wifi_core_code_fffffff007fed8a4
_n51_wifi_core_code_fffffff007fed8a4:
// 0xfffffff007fed8a4: stp x2, x8, [sp, #0x18]
stp x2, x8, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff007fed8a8
_n51_wifi_core_code_fffffff007fed8a8:
// 0xfffffff007fed8a8: mov w8, #0x1bb
mov w8, #0x1bb
.globl _n51_wifi_core_code_fffffff007fed8ac
_n51_wifi_core_code_fffffff007fed8ac:
// 0xfffffff007fed8ac: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff007fed8b0
_n51_wifi_core_code_fffffff007fed8b0:
// 0xfffffff007fed8b0: add x9, x9, #0x627
adrp x9, L_n51_bus_base_string_fffffff007254627@PAGE
add x9, x9, L_n51_bus_base_string_fffffff007254627@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed8b4
_n51_wifi_core_code_fffffff007fed8b4:
// 0xfffffff007fed8b4: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007fed8b8
_n51_wifi_core_code_fffffff007fed8b8:
// 0xfffffff007fed8b8: stp x8, x1, [sp, #8]
stp x8, x1, [sp, #8]
.globl _n51_wifi_core_code_fffffff007fed8bc
_n51_wifi_core_code_fffffff007fed8bc:
// 0xfffffff007fed8bc: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed8c0
_n51_wifi_core_code_fffffff007fed8c0:
// 0xfffffff007fed8c0: add x1, x1, #0x952
adrp x1, L_n51_bus_base_string_fffffff00723a952@PAGE
add x1, x1, L_n51_bus_base_string_fffffff00723a952@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed8c4
_n51_wifi_core_code_fffffff007fed8c4:
// 0xfffffff007fed8c4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007fed8c8
_n51_wifi_core_code_fffffff007fed8c8:
// 0xfffffff007fed8c8: b #0xfffffff007fed940
b _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed8cc
_n51_wifi_core_code_fffffff007fed8cc:
// 0xfffffff007fed8cc: ldr x0, [x19, #0xa8]
ldr x0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed8d0
_n51_wifi_core_code_fffffff007fed8d0:
// 0xfffffff007fed8d0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fed8d4
_n51_wifi_core_code_fffffff007fed8d4:
// 0xfffffff007fed8d4: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed8d8
_n51_wifi_core_code_fffffff007fed8d8:
// 0xfffffff007fed8d8: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff007fed8dc
_n51_wifi_core_code_fffffff007fed8dc:
// 0xfffffff007fed8dc: b.lt #0xfffffff007fed940
b.lt _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed8e0
_n51_wifi_core_code_fffffff007fed8e0:
// 0xfffffff007fed8e0: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007fed8e4
_n51_wifi_core_code_fffffff007fed8e4:
// 0xfffffff007fed8e4: tbz w8, #7, #0xfffffff007fed940
tbz w8, #7, _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed8e8
_n51_wifi_core_code_fffffff007fed8e8:
// 0xfffffff007fed8e8: stp x1, x2, [sp, #0x10]
stp x1, x2, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fed8ec
_n51_wifi_core_code_fffffff007fed8ec:
// 0xfffffff007fed8ec: mov w8, #0x1c9
mov w8, #0x1c9
.globl _n51_wifi_core_code_fffffff007fed8f0
_n51_wifi_core_code_fffffff007fed8f0:
// 0xfffffff007fed8f0: adrp x9, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff007fed8f4
_n51_wifi_core_code_fffffff007fed8f4:
// 0xfffffff007fed8f4: add x9, x9, #0x627
adrp x9, L_n51_bus_base_string_fffffff007254627@PAGE
add x9, x9, L_n51_bus_base_string_fffffff007254627@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed8f8
_n51_wifi_core_code_fffffff007fed8f8:
// 0xfffffff007fed8f8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fed8fc
_n51_wifi_core_code_fffffff007fed8fc:
// 0xfffffff007fed8fc: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed900
_n51_wifi_core_code_fffffff007fed900:
// 0xfffffff007fed900: add x2, x2, #0xa02
adrp x2, L_n51_bus_base_string_fffffff00723aa02@PAGE
add x2, x2, L_n51_bus_base_string_fffffff00723aa02@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed904
_n51_wifi_core_code_fffffff007fed904:
// 0xfffffff007fed904: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff007fed908
_n51_wifi_core_code_fffffff007fed908:
// 0xfffffff007fed908: bl #0xfffffff007f69b6c
bl _n51_wifi_provision_native_fffffff005f56c18
.globl _n51_wifi_core_code_fffffff007fed90c
_n51_wifi_core_code_fffffff007fed90c:
// 0xfffffff007fed90c: b #0xfffffff007fed940
b _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed910
_n51_wifi_core_code_fffffff007fed910:
// 0xfffffff007fed910: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fed914
_n51_wifi_core_code_fffffff007fed914:
// 0xfffffff007fed914: ldr x8, [x8, #0x700]
ldr x8, [x8, #1800]
.globl _n51_wifi_core_code_fffffff007fed918
_n51_wifi_core_code_fffffff007fed918:
// 0xfffffff007fed918: mov w1, #0x15
mov w1, #0x15
.globl _n51_wifi_core_code_fffffff007fed91c
_n51_wifi_core_code_fffffff007fed91c:
// 0xfffffff007fed91c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fed920
_n51_wifi_core_code_fffffff007fed920:
// 0xfffffff007fed920: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed924
_n51_wifi_core_code_fffffff007fed924:
// 0xfffffff007fed924: ldr x20, [x19, #0xa8]
ldr x20, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed928
_n51_wifi_core_code_fffffff007fed928:
// 0xfffffff007fed928: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff007fed92c
_n51_wifi_core_code_fffffff007fed92c:
// 0xfffffff007fed92c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed930
_n51_wifi_core_code_fffffff007fed930:
// 0xfffffff007fed930: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff007fed934
_n51_wifi_core_code_fffffff007fed934:
// 0xfffffff007fed934: b.lt #0xfffffff007fed940
b.lt _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed938
_n51_wifi_core_code_fffffff007fed938:
// 0xfffffff007fed938: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007fed93c
_n51_wifi_core_code_fffffff007fed93c:
// 0xfffffff007fed93c: tbnz w8, #7, #0xfffffff007fed958
tbnz w8, #7, _n51_wifi_core_code_fffffff007fed958
.globl _n51_wifi_core_code_fffffff007fed940
_n51_wifi_core_code_fffffff007fed940:
// 0xfffffff007fed940: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fed944
_n51_wifi_core_code_fffffff007fed944:
// 0xfffffff007fed944: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007fed948
_n51_wifi_core_code_fffffff007fed948:
// 0xfffffff007fed948: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fed94c
_n51_wifi_core_code_fffffff007fed94c:
// 0xfffffff007fed94c: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fed950
_n51_wifi_core_code_fffffff007fed950:
// 0xfffffff007fed950: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff007fed954
_n51_wifi_core_code_fffffff007fed954:
// 0xfffffff007fed954: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fed958
_n51_wifi_core_code_fffffff007fed958:
// 0xfffffff007fed958: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff007fed95c
_n51_wifi_core_code_fffffff007fed95c:
// 0xfffffff007fed95c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed960
_n51_wifi_core_code_fffffff007fed960:
// 0xfffffff007fed960: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fed964
_n51_wifi_core_code_fffffff007fed964:
// 0xfffffff007fed964: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed968
_n51_wifi_core_code_fffffff007fed968:
// 0xfffffff007fed968: mov w8, #0x1c0
mov w8, #0x1c0
.globl _n51_wifi_core_code_fffffff007fed96c
_n51_wifi_core_code_fffffff007fed96c:
// 0xfffffff007fed96c: adrp x21, #0xfffffff007254000
nop
.globl _n51_wifi_core_code_fffffff007fed970
_n51_wifi_core_code_fffffff007fed970:
// 0xfffffff007fed970: add x21, x21, #0x627
adrp x21, L_n51_bus_base_string_fffffff007254627@PAGE
add x21, x21, L_n51_bus_base_string_fffffff007254627@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed974
_n51_wifi_core_code_fffffff007fed974:
// 0xfffffff007fed974: str x21, [sp]
str x21, [sp]
.globl _n51_wifi_core_code_fffffff007fed978
_n51_wifi_core_code_fffffff007fed978:
// 0xfffffff007fed978: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff007fed97c
_n51_wifi_core_code_fffffff007fed97c:
// 0xfffffff007fed97c: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed980
_n51_wifi_core_code_fffffff007fed980:
// 0xfffffff007fed980: add x2, x2, #0x99a
adrp x2, L_n51_bus_base_string_fffffff00723a99a@PAGE
add x2, x2, L_n51_bus_base_string_fffffff00723a99a@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed984
_n51_wifi_core_code_fffffff007fed984:
// 0xfffffff007fed984: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff007fed988
_n51_wifi_core_code_fffffff007fed988:
// 0xfffffff007fed988: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fed98c
_n51_wifi_core_code_fffffff007fed98c:
// 0xfffffff007fed98c: bl #0xfffffff007f69b6c
bl _n51_wifi_provision_native_fffffff005f56c18
.globl _n51_wifi_core_code_fffffff007fed990
_n51_wifi_core_code_fffffff007fed990:
// 0xfffffff007fed990: ldr x20, [x19, #0xa8]
ldr x20, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed994
_n51_wifi_core_code_fffffff007fed994:
// 0xfffffff007fed994: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff007fed998
_n51_wifi_core_code_fffffff007fed998:
// 0xfffffff007fed998: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed99c
_n51_wifi_core_code_fffffff007fed99c:
// 0xfffffff007fed99c: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff007fed9a0
_n51_wifi_core_code_fffffff007fed9a0:
// 0xfffffff007fed9a0: b.lt #0xfffffff007fed940
b.lt _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed9a4
_n51_wifi_core_code_fffffff007fed9a4:
// 0xfffffff007fed9a4: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007fed9a8
_n51_wifi_core_code_fffffff007fed9a8:
// 0xfffffff007fed9a8: tbz w8, #7, #0xfffffff007fed940
tbz w8, #7, _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed9ac
_n51_wifi_core_code_fffffff007fed9ac:
// 0xfffffff007fed9ac: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff007fed9b0
_n51_wifi_core_code_fffffff007fed9b0:
// 0xfffffff007fed9b0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fed9b4
_n51_wifi_core_code_fffffff007fed9b4:
// 0xfffffff007fed9b4: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007fed9b8
_n51_wifi_core_code_fffffff007fed9b8:
// 0xfffffff007fed9b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fed9bc
_n51_wifi_core_code_fffffff007fed9bc:
// 0xfffffff007fed9bc: mov w8, #0x1c1
mov w8, #0x1c1
.globl _n51_wifi_core_code_fffffff007fed9c0
_n51_wifi_core_code_fffffff007fed9c0:
// 0xfffffff007fed9c0: str x21, [sp]
str x21, [sp]
.globl _n51_wifi_core_code_fffffff007fed9c4
_n51_wifi_core_code_fffffff007fed9c4:
// 0xfffffff007fed9c4: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff007fed9c8
_n51_wifi_core_code_fffffff007fed9c8:
// 0xfffffff007fed9c8: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fed9cc
_n51_wifi_core_code_fffffff007fed9cc:
// 0xfffffff007fed9cc: add x2, x2, #0x9b4
adrp x2, L_n51_bus_base_string_fffffff00723a9b4@PAGE
add x2, x2, L_n51_bus_base_string_fffffff00723a9b4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fed9d0
_n51_wifi_core_code_fffffff007fed9d0:
// 0xfffffff007fed9d0: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff007fed9d4
_n51_wifi_core_code_fffffff007fed9d4:
// 0xfffffff007fed9d4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fed9d8
_n51_wifi_core_code_fffffff007fed9d8:
// 0xfffffff007fed9d8: bl #0xfffffff007f69b6c
bl _n51_wifi_provision_native_fffffff005f56c18
.globl _n51_wifi_core_code_fffffff007fed9dc
_n51_wifi_core_code_fffffff007fed9dc:
// 0xfffffff007fed9dc: ldr x20, [x19, #0xa8]
ldr x20, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007fed9e0
_n51_wifi_core_code_fffffff007fed9e0:
// 0xfffffff007fed9e0: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff007fed9e4
_n51_wifi_core_code_fffffff007fed9e4:
// 0xfffffff007fed9e4: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fed9e8
_n51_wifi_core_code_fffffff007fed9e8:
// 0xfffffff007fed9e8: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff007fed9ec
_n51_wifi_core_code_fffffff007fed9ec:
// 0xfffffff007fed9ec: b.lt #0xfffffff007fed940
b.lt _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed9f0
_n51_wifi_core_code_fffffff007fed9f0:
// 0xfffffff007fed9f0: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007fed9f4
_n51_wifi_core_code_fffffff007fed9f4:
// 0xfffffff007fed9f4: tbz w8, #7, #0xfffffff007fed940
tbz w8, #7, _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007fed9f8
_n51_wifi_core_code_fffffff007fed9f8:
// 0xfffffff007fed9f8: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff007fed9fc
_n51_wifi_core_code_fffffff007fed9fc:
// 0xfffffff007fed9fc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007feda00
_n51_wifi_core_code_fffffff007feda00:
// 0xfffffff007feda00: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007feda04
_n51_wifi_core_code_fffffff007feda04:
// 0xfffffff007feda04: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007feda08
_n51_wifi_core_code_fffffff007feda08:
// 0xfffffff007feda08: mov w8, #0x1c2
mov w8, #0x1c2
.globl _n51_wifi_core_code_fffffff007feda0c
_n51_wifi_core_code_fffffff007feda0c:
// 0xfffffff007feda0c: str x21, [sp]
str x21, [sp]
.globl _n51_wifi_core_code_fffffff007feda10
_n51_wifi_core_code_fffffff007feda10:
// 0xfffffff007feda10: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff007feda14
_n51_wifi_core_code_fffffff007feda14:
// 0xfffffff007feda14: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007feda18
_n51_wifi_core_code_fffffff007feda18:
// 0xfffffff007feda18: add x2, x2, #0x9ce
adrp x2, L_n51_bus_base_string_fffffff00723a9ce@PAGE
add x2, x2, L_n51_bus_base_string_fffffff00723a9ce@PAGEOFF
.globl _n51_wifi_core_code_fffffff007feda1c
_n51_wifi_core_code_fffffff007feda1c:
// 0xfffffff007feda1c: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff007feda20
_n51_wifi_core_code_fffffff007feda20:
// 0xfffffff007feda20: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007feda24
_n51_wifi_core_code_fffffff007feda24:
// 0xfffffff007feda24: bl #0xfffffff007f69b6c
bl _n51_wifi_provision_native_fffffff005f56c18
.globl _n51_wifi_core_code_fffffff007feda28
_n51_wifi_core_code_fffffff007feda28:
// 0xfffffff007feda28: ldr x20, [x19, #0xa8]
ldr x20, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff007feda2c
_n51_wifi_core_code_fffffff007feda2c:
// 0xfffffff007feda2c: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff007feda30
_n51_wifi_core_code_fffffff007feda30:
// 0xfffffff007feda30: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007feda34
_n51_wifi_core_code_fffffff007feda34:
// 0xfffffff007feda34: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff007feda38
_n51_wifi_core_code_fffffff007feda38:
// 0xfffffff007feda38: b.lt #0xfffffff007fed940
b.lt _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007feda3c
_n51_wifi_core_code_fffffff007feda3c:
// 0xfffffff007feda3c: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007feda40
_n51_wifi_core_code_fffffff007feda40:
// 0xfffffff007feda40: tbz w8, #7, #0xfffffff007fed940
tbz w8, #7, _n51_wifi_core_code_fffffff007fed940
.globl _n51_wifi_core_code_fffffff007feda44
_n51_wifi_core_code_fffffff007feda44:
// 0xfffffff007feda44: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff007feda48
_n51_wifi_core_code_fffffff007feda48:
// 0xfffffff007feda48: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007feda4c
_n51_wifi_core_code_fffffff007feda4c:
// 0xfffffff007feda4c: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007feda50
_n51_wifi_core_code_fffffff007feda50:
// 0xfffffff007feda50: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007feda54
_n51_wifi_core_code_fffffff007feda54:
// 0xfffffff007feda54: mov w8, #0x1c3
mov w8, #0x1c3
.globl _n51_wifi_core_code_fffffff007feda58
_n51_wifi_core_code_fffffff007feda58:
// 0xfffffff007feda58: str x21, [sp]
str x21, [sp]
.globl _n51_wifi_core_code_fffffff007feda5c
_n51_wifi_core_code_fffffff007feda5c:
// 0xfffffff007feda5c: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff007feda60
_n51_wifi_core_code_fffffff007feda60:
// 0xfffffff007feda60: adrp x2, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007feda64
_n51_wifi_core_code_fffffff007feda64:
// 0xfffffff007feda64: add x2, x2, #0x9e8
adrp x2, L_n51_bus_base_string_fffffff00723a9e8@PAGE
add x2, x2, L_n51_bus_base_string_fffffff00723a9e8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007feda68
_n51_wifi_core_code_fffffff007feda68:
// 0xfffffff007feda68: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff007feda6c
_n51_wifi_core_code_fffffff007feda6c:
// 0xfffffff007feda6c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007feda70
_n51_wifi_core_code_fffffff007feda70:
// 0xfffffff007feda70: b #0xfffffff007fed908
b _n51_wifi_core_code_fffffff007fed908
.globl _n51_wifi_core_code_fffffff007feda74
_n51_wifi_core_code_fffffff007feda74:
// 0xfffffff007feda74: ret 
ret 
.globl _n51_wifi_core_code_fffffff007feda78
_n51_wifi_core_code_fffffff007feda78:
// 0xfffffff007feda78: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007feda7c
_n51_wifi_core_code_fffffff007feda7c:
// 0xfffffff007feda7c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007feda80
_n51_wifi_core_code_fffffff007feda80:
// 0xfffffff007feda80: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff007feda84
_n51_wifi_core_code_fffffff007feda84:
// 0xfffffff007feda84: ret 
ret 
.globl _n51_wifi_core_code_fffffff007feda88
_n51_wifi_core_code_fffffff007feda88:
// 0xfffffff007feda88: mov w0, #0x2c7
mov w0, #0x2c7
.globl _n51_wifi_core_code_fffffff007feda8c
_n51_wifi_core_code_fffffff007feda8c:
// 0xfffffff007feda8c: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007feda90
_n51_wifi_core_code_fffffff007feda90:
// 0xfffffff007feda90: ret 
ret 
.globl _n51_wifi_core_code_fffffff007feda94
_n51_wifi_core_code_fffffff007feda94:
// 0xfffffff007feda94: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007feda98
_n51_wifi_core_code_fffffff007feda98:
// 0xfffffff007feda98: ret 
ret 
.globl _n51_wifi_core_code_fffffff007feda9c
_n51_wifi_core_code_fffffff007feda9c:
// 0xfffffff007feda9c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedaa0
_n51_wifi_core_code_fffffff007fedaa0:
// 0xfffffff007fedaa0: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedaa4
_n51_wifi_core_code_fffffff007fedaa4:
// 0xfffffff007fedaa4: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedaa8
_n51_wifi_core_code_fffffff007fedaa8:
// 0xfffffff007fedaa8: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedaac
_n51_wifi_core_code_fffffff007fedaac:
// 0xfffffff007fedaac: mov w0, #0x2c7
mov w0, #0x2c7
.globl _n51_wifi_core_code_fffffff007fedab0
_n51_wifi_core_code_fffffff007fedab0:
// 0xfffffff007fedab0: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007fedab4
_n51_wifi_core_code_fffffff007fedab4:
// 0xfffffff007fedab4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedab8
_n51_wifi_core_code_fffffff007fedab8:
// 0xfffffff007fedab8: mov w0, #0x2c7
mov w0, #0x2c7
.globl _n51_wifi_core_code_fffffff007fedabc
_n51_wifi_core_code_fffffff007fedabc:
// 0xfffffff007fedabc: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007fedac0
_n51_wifi_core_code_fffffff007fedac0:
// 0xfffffff007fedac0: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedac4
_n51_wifi_core_code_fffffff007fedac4:
// 0xfffffff007fedac4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedac8
_n51_wifi_core_code_fffffff007fedac8:
// 0xfffffff007fedac8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedacc
_n51_wifi_core_code_fffffff007fedacc:
// 0xfffffff007fedacc: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedad0
_n51_wifi_core_code_fffffff007fedad0:
// 0xfffffff007fedad0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedad4
_n51_wifi_core_code_fffffff007fedad4:
// 0xfffffff007fedad4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedad8
_n51_wifi_core_code_fffffff007fedad8:
// 0xfffffff007fedad8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedadc
_n51_wifi_core_code_fffffff007fedadc:
// 0xfffffff007fedadc: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedae0
_n51_wifi_core_code_fffffff007fedae0:
// 0xfffffff007fedae0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedae4
_n51_wifi_core_code_fffffff007fedae4:
// 0xfffffff007fedae4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedae8
_n51_wifi_core_code_fffffff007fedae8:
// 0xfffffff007fedae8: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedaec
_n51_wifi_core_code_fffffff007fedaec:
// 0xfffffff007fedaec: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedaf0
_n51_wifi_core_code_fffffff007fedaf0:
// 0xfffffff007fedaf0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedaf4
_n51_wifi_core_code_fffffff007fedaf4:
// 0xfffffff007fedaf4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedaf8
_n51_wifi_core_code_fffffff007fedaf8:
// 0xfffffff007fedaf8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedafc
_n51_wifi_core_code_fffffff007fedafc:
// 0xfffffff007fedafc: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedb00
_n51_wifi_core_code_fffffff007fedb00:
// 0xfffffff007fedb00: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedb04
_n51_wifi_core_code_fffffff007fedb04:
// 0xfffffff007fedb04: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedb08
_n51_wifi_core_code_fffffff007fedb08:
// 0xfffffff007fedb08: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedb0c
_n51_wifi_core_code_fffffff007fedb0c:
// 0xfffffff007fedb0c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedb10
_n51_wifi_core_code_fffffff007fedb10:
// 0xfffffff007fedb10: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedb14
_n51_wifi_core_code_fffffff007fedb14:
// 0xfffffff007fedb14: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedb18
_n51_wifi_core_code_fffffff007fedb18:
// 0xfffffff007fedb18: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedb1c
_n51_wifi_core_code_fffffff007fedb1c:
// 0xfffffff007fedb1c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedb20
_n51_wifi_core_code_fffffff007fedb20:
// 0xfffffff007fedb20: stp x26, x25, [sp, #-0x50]!
stp x26, x25, [sp, #-0x50]!
.globl _n51_wifi_core_code_fffffff007fedb24
_n51_wifi_core_code_fffffff007fedb24:
// 0xfffffff007fedb24: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fedb28
_n51_wifi_core_code_fffffff007fedb28:
// 0xfffffff007fedb28: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fedb2c
_n51_wifi_core_code_fffffff007fedb2c:
// 0xfffffff007fedb2c: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fedb30
_n51_wifi_core_code_fffffff007fedb30:
// 0xfffffff007fedb30: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fedb34
_n51_wifi_core_code_fffffff007fedb34:
// 0xfffffff007fedb34: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fedb38
_n51_wifi_core_code_fffffff007fedb38:
// 0xfffffff007fedb38: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fedb3c
_n51_wifi_core_code_fffffff007fedb3c:
// 0xfffffff007fedb3c: mov x22, sp
mov x22, sp
.globl _n51_wifi_core_code_fffffff007fedb40
_n51_wifi_core_code_fffffff007fedb40:
// 0xfffffff007fedb40: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007fedb44
_n51_wifi_core_code_fffffff007fedb44:
// 0xfffffff007fedb44: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fedb48
_n51_wifi_core_code_fffffff007fedb48:
// 0xfffffff007fedb48: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007fedb4c
_n51_wifi_core_code_fffffff007fedb4c:
// 0xfffffff007fedb4c: stur x8, [x29, #-0x48]
stur x8, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff007fedb50
_n51_wifi_core_code_fffffff007fedb50:
// 0xfffffff007fedb50: sub w23, w2, #3
sub w23, w2, #3
.globl _n51_wifi_core_code_fffffff007fedb54
_n51_wifi_core_code_fffffff007fedb54:
// 0xfffffff007fedb54: add x8, x0, #0xc0
add x8, x0, #0xc0
.globl _n51_wifi_core_code_fffffff007fedb58
_n51_wifi_core_code_fffffff007fedb58:
// 0xfffffff007fedb58: add x9, x0, #0xc8
add x9, x0, #0xc8
.globl _n51_wifi_core_code_fffffff007fedb5c
_n51_wifi_core_code_fffffff007fedb5c:
// 0xfffffff007fedb5c: stp x8, x9, [x29, #-0x68]
stp x8, x9, [x29, #-0x68]
.globl _n51_wifi_core_code_fffffff007fedb60
_n51_wifi_core_code_fffffff007fedb60:
// 0xfffffff007fedb60: add x8, x0, #0xd0
add x8, x0, #0xd0
.globl _n51_wifi_core_code_fffffff007fedb64
_n51_wifi_core_code_fffffff007fedb64:
// 0xfffffff007fedb64: add x9, x0, #0xd8
add x9, x0, #0xd8
.globl _n51_wifi_core_code_fffffff007fedb68
_n51_wifi_core_code_fffffff007fedb68:
// 0xfffffff007fedb68: stp x8, x9, [x29, #-0x58]
stp x8, x9, [x29, #-0x58]
.globl _n51_wifi_core_code_fffffff007fedb6c
_n51_wifi_core_code_fffffff007fedb6c:
// 0xfffffff007fedb6c: add w8, w2, #0xf
add w8, w2, #0xf
.globl _n51_wifi_core_code_fffffff007fedb70
_n51_wifi_core_code_fffffff007fedb70:
// 0xfffffff007fedb70: and x8, x8, #0x1f0
and x8, x8, #0x1f0
.globl _n51_wifi_core_code_fffffff007fedb74
_n51_wifi_core_code_fffffff007fedb74:
// 0xfffffff007fedb74: mov x9, sp
mov x9, sp
.globl _n51_wifi_core_code_fffffff007fedb78
_n51_wifi_core_code_fffffff007fedb78:
// 0xfffffff007fedb78: sub x21, x9, x8
sub x21, x9, x8
.globl _n51_wifi_core_code_fffffff007fedb7c
_n51_wifi_core_code_fffffff007fedb7c:
// 0xfffffff007fedb7c: mov sp, x21
mov sp, x21
.globl _n51_wifi_core_code_fffffff007fedb80
_n51_wifi_core_code_fffffff007fedb80:
// 0xfffffff007fedb80: cbz w23, #0xfffffff007fedbf8
cbz w23, _n51_wifi_core_code_fffffff007fedbf8
.globl _n51_wifi_core_code_fffffff007fedb84
_n51_wifi_core_code_fffffff007fedb84:
// 0xfffffff007fedb84: mov x19, x3
mov x19, x3
.globl _n51_wifi_core_code_fffffff007fedb88
_n51_wifi_core_code_fffffff007fedb88:
// 0xfffffff007fedb88: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff007fedb8c
_n51_wifi_core_code_fffffff007fedb8c:
// 0xfffffff007fedb8c: mov x24, #0
mov x24, #0
.globl _n51_wifi_core_code_fffffff007fedb90
_n51_wifi_core_code_fffffff007fedb90:
// 0xfffffff007fedb90: mov w25, #0
mov w25, #0
.globl _n51_wifi_core_code_fffffff007fedb94
_n51_wifi_core_code_fffffff007fedb94:
// 0xfffffff007fedb94: sub x26, x29, #0x68
sub x26, x29, #0x68
.globl _n51_wifi_core_code_fffffff007fedb98
_n51_wifi_core_code_fffffff007fedb98:
// 0xfffffff007fedb98: add x1, x19, w25, uxtw
add x1, x19, w25, uxtw
.globl _n51_wifi_core_code_fffffff007fedb9c
_n51_wifi_core_code_fffffff007fedb9c:
// 0xfffffff007fedb9c: ldrb w8, [x1, #2]!
ldrb w8, [x1, #2]!
.globl _n51_wifi_core_code_fffffff007fedba0
_n51_wifi_core_code_fffffff007fedba0:
// 0xfffffff007fedba0: cmp x24, #3
cmp x24, #3
.globl _n51_wifi_core_code_fffffff007fedba4
_n51_wifi_core_code_fffffff007fedba4:
// 0xfffffff007fedba4: b.hi #0xfffffff007fedbec
b.hi _n51_wifi_core_code_fffffff007fedbec
.globl _n51_wifi_core_code_fffffff007fedba8
_n51_wifi_core_code_fffffff007fedba8:
// 0xfffffff007fedba8: cmp w8, #0xff
cmp w8, #0xff
.globl _n51_wifi_core_code_fffffff007fedbac
_n51_wifi_core_code_fffffff007fedbac:
// 0xfffffff007fedbac: b.eq #0xfffffff007fedbec
b.eq _n51_wifi_core_code_fffffff007fedbec
.globl _n51_wifi_core_code_fffffff007fedbb0
_n51_wifi_core_code_fffffff007fedbb0:
// 0xfffffff007fedbb0: sub w8, w23, w25
sub w8, w23, w25
.globl _n51_wifi_core_code_fffffff007fedbb4
_n51_wifi_core_code_fffffff007fedbb4:
// 0xfffffff007fedbb4: cmp x8, x20
cmp x8, x20
.globl _n51_wifi_core_code_fffffff007fedbb8
_n51_wifi_core_code_fffffff007fedbb8:
// 0xfffffff007fedbb8: csel x2, x8, x20, lo
csel x2, x8, x20, lo
.globl _n51_wifi_core_code_fffffff007fedbbc
_n51_wifi_core_code_fffffff007fedbbc:
// 0xfffffff007fedbbc: mov x3, #-1
mov x3, #-1
.globl _n51_wifi_core_code_fffffff007fedbc0
_n51_wifi_core_code_fffffff007fedbc0:
// 0xfffffff007fedbc0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fedbc4
_n51_wifi_core_code_fffffff007fedbc4:
// 0xfffffff007fedbc4: bl #0xfffffff00771c6d4
bl ___strlcpy_chk
.globl _n51_wifi_core_code_fffffff007fedbc8
_n51_wifi_core_code_fffffff007fedbc8:
// 0xfffffff007fedbc8: add w8, w25, w0
add w8, w25, w0
.globl _n51_wifi_core_code_fffffff007fedbcc
_n51_wifi_core_code_fffffff007fedbcc:
// 0xfffffff007fedbcc: add w25, w8, #1
add w25, w8, #1
.globl _n51_wifi_core_code_fffffff007fedbd0
_n51_wifi_core_code_fffffff007fedbd0:
// 0xfffffff007fedbd0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fedbd4
_n51_wifi_core_code_fffffff007fedbd4:
// 0xfffffff007fedbd4: bl #0xfffffff007c08cdc
bl __ZN8OSString11withCStringEPKc
.globl _n51_wifi_core_code_fffffff007fedbd8
_n51_wifi_core_code_fffffff007fedbd8:
// 0xfffffff007fedbd8: ldr x8, [x26, x24, lsl #3]
ldr x8, [x26, x24, lsl #3]
.globl _n51_wifi_core_code_fffffff007fedbdc
_n51_wifi_core_code_fffffff007fedbdc:
// 0xfffffff007fedbdc: str x0, [x8]
str x0, [x8]
.globl _n51_wifi_core_code_fffffff007fedbe0
_n51_wifi_core_code_fffffff007fedbe0:
// 0xfffffff007fedbe0: add x24, x24, #1
add x24, x24, #1
.globl _n51_wifi_core_code_fffffff007fedbe4
_n51_wifi_core_code_fffffff007fedbe4:
// 0xfffffff007fedbe4: cmp w23, w25
cmp w23, w25
.globl _n51_wifi_core_code_fffffff007fedbe8
_n51_wifi_core_code_fffffff007fedbe8:
// 0xfffffff007fedbe8: b.hi #0xfffffff007fedb98
b.hi _n51_wifi_core_code_fffffff007fedb98
.globl _n51_wifi_core_code_fffffff007fedbec
_n51_wifi_core_code_fffffff007fedbec:
// 0xfffffff007fedbec: cmp w24, #3
cmp w24, #3
.globl _n51_wifi_core_code_fffffff007fedbf0
_n51_wifi_core_code_fffffff007fedbf0:
// 0xfffffff007fedbf0: b.ls #0xfffffff007fedbfc
b.ls _n51_wifi_core_code_fffffff007fedbfc
.globl _n51_wifi_core_code_fffffff007fedbf4
_n51_wifi_core_code_fffffff007fedbf4:
// 0xfffffff007fedbf4: b #0xfffffff007fedc2c
b _n51_wifi_core_code_fffffff007fedc2c
.globl _n51_wifi_core_code_fffffff007fedbf8
_n51_wifi_core_code_fffffff007fedbf8:
// 0xfffffff007fedbf8: mov w24, #0
mov w24, #0
.globl _n51_wifi_core_code_fffffff007fedbfc
_n51_wifi_core_code_fffffff007fedbfc:
// 0xfffffff007fedbfc: mov w8, w24
mov w8, w24
.globl _n51_wifi_core_code_fffffff007fedc00
_n51_wifi_core_code_fffffff007fedc00:
// 0xfffffff007fedc00: lsl x20, x8, #3
lsl x20, x8, #3
.globl _n51_wifi_core_code_fffffff007fedc04
_n51_wifi_core_code_fffffff007fedc04:
// 0xfffffff007fedc04: adrp x19, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff007fedc08
_n51_wifi_core_code_fffffff007fedc08:
// 0xfffffff007fedc08: add x19, x19, #0x73b
adrp x19, L_n51_bus_base_string_fffffff0071c973b@PAGE
add x19, x19, L_n51_bus_base_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedc0c
_n51_wifi_core_code_fffffff007fedc0c:
// 0xfffffff007fedc0c: sub x21, x29, #0x68
sub x21, x29, #0x68
.globl _n51_wifi_core_code_fffffff007fedc10
_n51_wifi_core_code_fffffff007fedc10:
// 0xfffffff007fedc10: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fedc14
_n51_wifi_core_code_fffffff007fedc14:
// 0xfffffff007fedc14: bl #0xfffffff007c08cdc
bl __ZN8OSString11withCStringEPKc
.globl _n51_wifi_core_code_fffffff007fedc18
_n51_wifi_core_code_fffffff007fedc18:
// 0xfffffff007fedc18: ldr x8, [x21, x20]
ldr x8, [x21, x20]
.globl _n51_wifi_core_code_fffffff007fedc1c
_n51_wifi_core_code_fffffff007fedc1c:
// 0xfffffff007fedc1c: str x0, [x8]
str x0, [x8]
.globl _n51_wifi_core_code_fffffff007fedc20
_n51_wifi_core_code_fffffff007fedc20:
// 0xfffffff007fedc20: add x20, x20, #8
add x20, x20, #8
.globl _n51_wifi_core_code_fffffff007fedc24
_n51_wifi_core_code_fffffff007fedc24:
// 0xfffffff007fedc24: cmp x20, #0x20
cmp x20, #0x20
.globl _n51_wifi_core_code_fffffff007fedc28
_n51_wifi_core_code_fffffff007fedc28:
// 0xfffffff007fedc28: b.ne #0xfffffff007fedc10
b.ne _n51_wifi_core_code_fffffff007fedc10
.globl _n51_wifi_core_code_fffffff007fedc2c
_n51_wifi_core_code_fffffff007fedc2c:
// 0xfffffff007fedc2c: mov sp, x22
mov sp, x22
.globl _n51_wifi_core_code_fffffff007fedc30
_n51_wifi_core_code_fffffff007fedc30:
// 0xfffffff007fedc30: ldur x8, [x29, #-0x48]
ldur x8, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff007fedc34
_n51_wifi_core_code_fffffff007fedc34:
// 0xfffffff007fedc34: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007fedc38
_n51_wifi_core_code_fffffff007fedc38:
// 0xfffffff007fedc38: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fedc3c
_n51_wifi_core_code_fffffff007fedc3c:
// 0xfffffff007fedc3c: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007fedc40
_n51_wifi_core_code_fffffff007fedc40:
// 0xfffffff007fedc40: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff007fedc44
_n51_wifi_core_code_fffffff007fedc44:
// 0xfffffff007fedc44: b.ne #0xfffffff007fedc64
b.ne _n51_wifi_core_code_fffffff007fedc64
.globl _n51_wifi_core_code_fffffff007fedc48
_n51_wifi_core_code_fffffff007fedc48:
// 0xfffffff007fedc48: sub sp, x29, #0x40
sub sp, x29, #0x40
.globl _n51_wifi_core_code_fffffff007fedc4c
_n51_wifi_core_code_fffffff007fedc4c:
// 0xfffffff007fedc4c: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fedc50
_n51_wifi_core_code_fffffff007fedc50:
// 0xfffffff007fedc50: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fedc54
_n51_wifi_core_code_fffffff007fedc54:
// 0xfffffff007fedc54: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fedc58
_n51_wifi_core_code_fffffff007fedc58:
// 0xfffffff007fedc58: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fedc5c
_n51_wifi_core_code_fffffff007fedc5c:
// 0xfffffff007fedc5c: ldp x26, x25, [sp], #0x50
ldp x26, x25, [sp], #0x50
.globl _n51_wifi_core_code_fffffff007fedc60
_n51_wifi_core_code_fffffff007fedc60:
// 0xfffffff007fedc60: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedc64
_n51_wifi_core_code_fffffff007fedc64:
// 0xfffffff007fedc64: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff007fedc68
_n51_wifi_core_code_fffffff007fedc68:
// 0xfffffff007fedc68: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff007fedc6c
_n51_wifi_core_code_fffffff007fedc6c:
// 0xfffffff007fedc6c: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fedc70
_n51_wifi_core_code_fffffff007fedc70:
// 0xfffffff007fedc70: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007fedc74
_n51_wifi_core_code_fffffff007fedc74:
// 0xfffffff007fedc74: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff007fedc78
_n51_wifi_core_code_fffffff007fedc78:
// 0xfffffff007fedc78: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fedc7c
_n51_wifi_core_code_fffffff007fedc7c:
// 0xfffffff007fedc7c: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007fedc80
_n51_wifi_core_code_fffffff007fedc80:
// 0xfffffff007fedc80: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fedc84
_n51_wifi_core_code_fffffff007fedc84:
// 0xfffffff007fedc84: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007fedc88
_n51_wifi_core_code_fffffff007fedc88:
// 0xfffffff007fedc88: stur x8, [x29, #-0x18]
stur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff007fedc8c
_n51_wifi_core_code_fffffff007fedc8c:
// 0xfffffff007fedc8c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fedc90
_n51_wifi_core_code_fffffff007fedc90:
// 0xfffffff007fedc90: ldr x8, [x8, #0x368]
ldr x8, [x8, #880]
.globl _n51_wifi_core_code_fffffff007fedc94
_n51_wifi_core_code_fffffff007fedc94:
// 0xfffffff007fedc94: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedc98
_n51_wifi_core_code_fffffff007fedc98:
// 0xfffffff007fedc98: adrp x8, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff007fedc9c
_n51_wifi_core_code_fffffff007fedc9c:
// 0xfffffff007fedc9c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fedca0
_n51_wifi_core_code_fffffff007fedca0:
// 0xfffffff007fedca0: ldr x2, [x8, #0x190]
adrp x8, _gIOServicePlane@GOTPAGE
ldr x8, [x8, _gIOServicePlane@GOTPAGEOFF]
ldr x2, [x8]
.globl _n51_wifi_core_code_fffffff007fedca4
_n51_wifi_core_code_fffffff007fedca4:
// 0xfffffff007fedca4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fedca8
_n51_wifi_core_code_fffffff007fedca8:
// 0xfffffff007fedca8: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff007fedcac
_n51_wifi_core_code_fffffff007fedcac:
// 0xfffffff007fedcac: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fedcb0
_n51_wifi_core_code_fffffff007fedcb0:
// 0xfffffff007fedcb0: add x1, x1, #0x8e3
adrp x1, L_n51_bus_base_string_fffffff00723a8e3@PAGE
add x1, x1, L_n51_bus_base_string_fffffff00723a8e3@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedcb4
_n51_wifi_core_code_fffffff007fedcb4:
// 0xfffffff007fedcb4: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff007fedcb8
_n51_wifi_core_code_fffffff007fedcb8:
// 0xfffffff007fedcb8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedcbc
_n51_wifi_core_code_fffffff007fedcbc:
// 0xfffffff007fedcbc: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007fedcc0
_n51_wifi_core_code_fffffff007fedcc0:
// 0xfffffff007fedcc0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fedcc4
_n51_wifi_core_code_fffffff007fedcc4:
// 0xfffffff007fedcc4: ldr x1, [x8, #0x928]
adrp x1, __ZN6OSData10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN6OSData10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fedcc8
_n51_wifi_core_code_fffffff007fedcc8:
// 0xfffffff007fedcc8: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007fedccc
_n51_wifi_core_code_fffffff007fedccc:
// 0xfffffff007fedccc: cbz x0, #0xfffffff007fedd10
cbz x0, _n51_wifi_core_code_fffffff007fedd10
.globl _n51_wifi_core_code_fffffff007fedcd0
_n51_wifi_core_code_fffffff007fedcd0:
// 0xfffffff007fedcd0: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007fedcd4
_n51_wifi_core_code_fffffff007fedcd4:
// 0xfffffff007fedcd4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fedcd8
_n51_wifi_core_code_fffffff007fedcd8:
// 0xfffffff007fedcd8: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007fedcdc
_n51_wifi_core_code_fffffff007fedcdc:
// 0xfffffff007fedcdc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedce0
_n51_wifi_core_code_fffffff007fedce0:
// 0xfffffff007fedce0: cmp w0, #4
cmp w0, #4
.globl _n51_wifi_core_code_fffffff007fedce4
_n51_wifi_core_code_fffffff007fedce4:
// 0xfffffff007fedce4: b.ne #0xfffffff007fedd14
b.ne _n51_wifi_core_code_fffffff007fedd14
.globl _n51_wifi_core_code_fffffff007fedce8
_n51_wifi_core_code_fffffff007fedce8:
// 0xfffffff007fedce8: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007fedcec
_n51_wifi_core_code_fffffff007fedcec:
// 0xfffffff007fedcec: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff007fedcf0
_n51_wifi_core_code_fffffff007fedcf0:
// 0xfffffff007fedcf0: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007fedcf4
_n51_wifi_core_code_fffffff007fedcf4:
// 0xfffffff007fedcf4: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007fedcf8
_n51_wifi_core_code_fffffff007fedcf8:
// 0xfffffff007fedcf8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fedcfc
_n51_wifi_core_code_fffffff007fedcfc:
// 0xfffffff007fedcfc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedd00
_n51_wifi_core_code_fffffff007fedd00:
// 0xfffffff007fedd00: cbz x0, #0xfffffff007fedd14
cbz x0, _n51_wifi_core_code_fffffff007fedd14
.globl _n51_wifi_core_code_fffffff007fedd04
_n51_wifi_core_code_fffffff007fedd04:
// 0xfffffff007fedd04: ldr w8, [x0]
ldr w8, [x0]
.globl _n51_wifi_core_code_fffffff007fedd08
_n51_wifi_core_code_fffffff007fedd08:
// 0xfffffff007fedd08: str w8, [x19, #0xe8]
str w8, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff007fedd0c
_n51_wifi_core_code_fffffff007fedd0c:
// 0xfffffff007fedd0c: b #0xfffffff007fedd14
b _n51_wifi_core_code_fffffff007fedd14
.globl _n51_wifi_core_code_fffffff007fedd10
_n51_wifi_core_code_fffffff007fedd10:
// 0xfffffff007fedd10: str wzr, [x19, #0xe8]
str wzr, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff007fedd14
_n51_wifi_core_code_fffffff007fedd14:
// 0xfffffff007fedd14: ldr w8, [x19, #0xe8]
ldr w8, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff007fedd18
_n51_wifi_core_code_fffffff007fedd18:
// 0xfffffff007fedd18: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff007fedd1c
_n51_wifi_core_code_fffffff007fedd1c:
// 0xfffffff007fedd1c: adrp x2, #0xfffffff0071c3000
nop
.globl _n51_wifi_core_code_fffffff007fedd20
_n51_wifi_core_code_fffffff007fedd20:
// 0xfffffff007fedd20: add x2, x2, #0x751
adrp x2, L_n51_bus_base_string_fffffff0071c3751@PAGE
add x2, x2, L_n51_bus_base_string_fffffff0071c3751@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedd24
_n51_wifi_core_code_fffffff007fedd24:
// 0xfffffff007fedd24: add x20, sp, #0x28
add x20, sp, #0x28
.globl _n51_wifi_core_code_fffffff007fedd28
_n51_wifi_core_code_fffffff007fedd28:
// 0xfffffff007fedd28: add x0, sp, #0x28
add x0, sp, #0x28
.globl _n51_wifi_core_code_fffffff007fedd2c
_n51_wifi_core_code_fffffff007fedd2c:
// 0xfffffff007fedd2c: mov w1, #0x10
mov w1, #0x10
.globl _n51_wifi_core_code_fffffff007fedd30
_n51_wifi_core_code_fffffff007fedd30:
// 0xfffffff007fedd30: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff007fedd34
_n51_wifi_core_code_fffffff007fedd34:
// 0xfffffff007fedd34: add x8, x19, #0xf0
add x8, x19, #0xf0
.globl _n51_wifi_core_code_fffffff007fedd38
_n51_wifi_core_code_fffffff007fedd38:
// 0xfffffff007fedd38: stp x20, x8, [sp, #8]
stp x20, x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff007fedd3c
_n51_wifi_core_code_fffffff007fedd3c:
// 0xfffffff007fedd3c: adr x8, #0xfffffff007fedd98
adrp x8, _n51_wifi_core_code_fffffff007fedd98@PAGE
add x8, x8, _n51_wifi_core_code_fffffff007fedd98@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedd40
_n51_wifi_core_code_fffffff007fedd40:
// 0xfffffff007fedd40: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fedd44
_n51_wifi_core_code_fffffff007fedd44:
// 0xfffffff007fedd44: adr x9, #0xfffffff007fede18
adrp x9, _n51_wifi_core_code_fffffff007fede18@PAGE
add x9, x9, _n51_wifi_core_code_fffffff007fede18@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedd48
_n51_wifi_core_code_fffffff007fedd48:
// 0xfffffff007fedd48: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fedd4c
_n51_wifi_core_code_fffffff007fedd4c:
// 0xfffffff007fedd4c: stp x8, x9, [sp, #0x18]
stp x8, x9, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff007fedd50
_n51_wifi_core_code_fffffff007fedd50:
// 0xfffffff007fedd50: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_core_code_fffffff007fedd54
_n51_wifi_core_code_fffffff007fedd54:
// 0xfffffff007fedd54: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fedd58
_n51_wifi_core_code_fffffff007fedd58:
// 0xfffffff007fedd58: bl #0xfffffff008032a24
bl _n51_wifi_core_code_fffffff008032a24
.globl _n51_wifi_core_code_fffffff007fedd5c
_n51_wifi_core_code_fffffff007fedd5c:
// 0xfffffff007fedd5c: str x0, [x19, #0xe0]
str x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff007fedd60
_n51_wifi_core_code_fffffff007fedd60:
// 0xfffffff007fedd60: ldur x8, [x29, #-0x18]
ldur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff007fedd64
_n51_wifi_core_code_fffffff007fedd64:
// 0xfffffff007fedd64: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007fedd68
_n51_wifi_core_code_fffffff007fedd68:
// 0xfffffff007fedd68: nop 
nop 
.globl _n51_wifi_core_code_fffffff007fedd6c
_n51_wifi_core_code_fffffff007fedd6c:
// 0xfffffff007fedd6c: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007fedd70
_n51_wifi_core_code_fffffff007fedd70:
// 0xfffffff007fedd70: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff007fedd74
_n51_wifi_core_code_fffffff007fedd74:
// 0xfffffff007fedd74: b.ne #0xfffffff007fedd8c
b.ne _n51_wifi_core_code_fffffff007fedd8c
.globl _n51_wifi_core_code_fffffff007fedd78
_n51_wifi_core_code_fffffff007fedd78:
// 0xfffffff007fedd78: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedd7c
_n51_wifi_core_code_fffffff007fedd7c:
// 0xfffffff007fedd7c: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007fedd80
_n51_wifi_core_code_fffffff007fedd80:
// 0xfffffff007fedd80: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fedd84
_n51_wifi_core_code_fffffff007fedd84:
// 0xfffffff007fedd84: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff007fedd88
_n51_wifi_core_code_fffffff007fedd88:
// 0xfffffff007fedd88: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedd8c
_n51_wifi_core_code_fffffff007fedd8c:
// 0xfffffff007fedd8c: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff007fedd90
_n51_wifi_core_code_fffffff007fedd90:
// 0xfffffff007fedd90: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedd94
_n51_wifi_core_code_fffffff007fedd94:
// 0xfffffff007fedd94: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedd98
_n51_wifi_core_code_fffffff007fedd98:
// 0xfffffff007fedd98: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fedd9c
_n51_wifi_core_code_fffffff007fedd9c:
// 0xfffffff007fedd9c: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fedda0
_n51_wifi_core_code_fffffff007fedda0:
// 0xfffffff007fedda0: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fedda4
_n51_wifi_core_code_fffffff007fedda4:
// 0xfffffff007fedda4: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fedda8
_n51_wifi_core_code_fffffff007fedda8:
// 0xfffffff007fedda8: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff007feddac
_n51_wifi_core_code_fffffff007feddac:
// 0xfffffff007feddac: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff007feddb0
_n51_wifi_core_code_fffffff007feddb0:
// 0xfffffff007feddb0: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007feddb4
_n51_wifi_core_code_fffffff007feddb4:
// 0xfffffff007feddb4: adrp x1, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007feddb8
_n51_wifi_core_code_fffffff007feddb8:
// 0xfffffff007feddb8: add x1, x1, #0x7c8
adrp x1, _n51_wifi_core_data_fffffff0088e47c8@PAGE
add x1, x1, _n51_wifi_core_data_fffffff0088e47c8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007feddbc
_n51_wifi_core_code_fffffff007feddbc:
// 0xfffffff007feddbc: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007feddc0
_n51_wifi_core_code_fffffff007feddc0:
// 0xfffffff007feddc0: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007feddc4
_n51_wifi_core_code_fffffff007feddc4:
// 0xfffffff007feddc4: adrp x8, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007feddc8
_n51_wifi_core_code_fffffff007feddc8:
// 0xfffffff007feddc8: add x8, x8, #0x918
adrp x8, L_n51_bus_base_string_fffffff00723a918@PAGE
add x8, x8, L_n51_bus_base_string_fffffff00723a918@PAGEOFF
.globl _n51_wifi_core_code_fffffff007feddcc
_n51_wifi_core_code_fffffff007feddcc:
// 0xfffffff007feddcc: mov w9, #0x47
mov w9, #0x47
.globl _n51_wifi_core_code_fffffff007feddd0
_n51_wifi_core_code_fffffff007feddd0:
// 0xfffffff007feddd0: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff007feddd4
_n51_wifi_core_code_fffffff007feddd4:
// 0xfffffff007feddd4: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007feddd8
_n51_wifi_core_code_fffffff007feddd8:
// 0xfffffff007feddd8: add x0, x0, #0x8ef
adrp x0, L_n51_bus_base_string_fffffff00723a8ef@PAGE
add x0, x0, L_n51_bus_base_string_fffffff00723a8ef@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedddc
_n51_wifi_core_code_fffffff007fedddc:
// 0xfffffff007fedddc: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff007fedde0
_n51_wifi_core_code_fffffff007fedde0:
// 0xfffffff007fedde0: cbz x21, #0xfffffff007fede04
cbz x21, _n51_wifi_core_code_fffffff007fede04
.globl _n51_wifi_core_code_fffffff007fedde4
_n51_wifi_core_code_fffffff007fedde4:
// 0xfffffff007fedde4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fedde8
_n51_wifi_core_code_fffffff007fedde8:
// 0xfffffff007fedde8: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007feddec
_n51_wifi_core_code_fffffff007feddec:
// 0xfffffff007feddec: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff007feddf0
_n51_wifi_core_code_fffffff007feddf0:
// 0xfffffff007feddf0: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007feddf4
_n51_wifi_core_code_fffffff007feddf4:
// 0xfffffff007feddf4: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007feddf8
_n51_wifi_core_code_fffffff007feddf8:
// 0xfffffff007feddf8: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007feddfc
_n51_wifi_core_code_fffffff007feddfc:
// 0xfffffff007feddfc: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fede00
_n51_wifi_core_code_fffffff007fede00:
// 0xfffffff007fede00: b #0xfffffff007fede5c
b _n51_wifi_core_code_fffffff007fede5c
.globl _n51_wifi_core_code_fffffff007fede04
_n51_wifi_core_code_fffffff007fede04:
// 0xfffffff007fede04: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fede08
_n51_wifi_core_code_fffffff007fede08:
// 0xfffffff007fede08: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fede0c
_n51_wifi_core_code_fffffff007fede0c:
// 0xfffffff007fede0c: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fede10
_n51_wifi_core_code_fffffff007fede10:
// 0xfffffff007fede10: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fede14
_n51_wifi_core_code_fffffff007fede14:
// 0xfffffff007fede14: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fede18
_n51_wifi_core_code_fffffff007fede18:
// 0xfffffff007fede18: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007fede1c
_n51_wifi_core_code_fffffff007fede1c:
// 0xfffffff007fede1c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fede20
_n51_wifi_core_code_fffffff007fede20:
// 0xfffffff007fede20: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fede24
_n51_wifi_core_code_fffffff007fede24:
// 0xfffffff007fede24: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff007fede28
_n51_wifi_core_code_fffffff007fede28:
// 0xfffffff007fede28: adrp x1, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007fede2c
_n51_wifi_core_code_fffffff007fede2c:
// 0xfffffff007fede2c: add x1, x1, #0x7c8
adrp x1, _n51_wifi_core_data_fffffff0088e47c8@PAGE
add x1, x1, _n51_wifi_core_data_fffffff0088e47c8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fede30
_n51_wifi_core_code_fffffff007fede30:
// 0xfffffff007fede30: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007fede34
_n51_wifi_core_code_fffffff007fede34:
// 0xfffffff007fede34: cbz x0, #0xfffffff007fede50
cbz x0, _n51_wifi_core_code_fffffff007fede50
.globl _n51_wifi_core_code_fffffff007fede38
_n51_wifi_core_code_fffffff007fede38:
// 0xfffffff007fede38: ldr x0, [x0, #0x98]
ldr x0, [x0, #0x98]
.globl _n51_wifi_core_code_fffffff007fede3c
_n51_wifi_core_code_fffffff007fede3c:
// 0xfffffff007fede3c: cbz x0, #0xfffffff007fede50
cbz x0, _n51_wifi_core_code_fffffff007fede50
.globl _n51_wifi_core_code_fffffff007fede40
_n51_wifi_core_code_fffffff007fede40:
// 0xfffffff007fede40: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007fede44
_n51_wifi_core_code_fffffff007fede44:
// 0xfffffff007fede44: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fede48
_n51_wifi_core_code_fffffff007fede48:
// 0xfffffff007fede48: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fede4c
_n51_wifi_core_code_fffffff007fede4c:
// 0xfffffff007fede4c: b #0xfffffff00800ef5c
b _n51_wifi_core_code_fffffff00800ef5c
.globl _n51_wifi_core_code_fffffff007fede50
_n51_wifi_core_code_fffffff007fede50:
// 0xfffffff007fede50: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fede54
_n51_wifi_core_code_fffffff007fede54:
// 0xfffffff007fede54: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007fede58
_n51_wifi_core_code_fffffff007fede58:
// 0xfffffff007fede58: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fede5c
_n51_wifi_core_code_fffffff007fede5c:
// 0xfffffff007fede5c: ldrb w8, [x0, #0x90]
ldrb w8, [x0, #0x90]
.globl _n51_wifi_core_code_fffffff007fede60
_n51_wifi_core_code_fffffff007fede60:
// 0xfffffff007fede60: cbz w8, #0xfffffff007fede70
cbz w8, _n51_wifi_core_code_fffffff007fede70
.globl _n51_wifi_core_code_fffffff007fede64
_n51_wifi_core_code_fffffff007fede64:
// 0xfffffff007fede64: mov w0, #0x2d5
mov w0, #0x2d5
.globl _n51_wifi_core_code_fffffff007fede68
_n51_wifi_core_code_fffffff007fede68:
// 0xfffffff007fede68: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007fede6c
_n51_wifi_core_code_fffffff007fede6c:
// 0xfffffff007fede6c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fede70
_n51_wifi_core_code_fffffff007fede70:
// 0xfffffff007fede70: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fede74
_n51_wifi_core_code_fffffff007fede74:
// 0xfffffff007fede74: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fede78
_n51_wifi_core_code_fffffff007fede78:
// 0xfffffff007fede78: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fede7c
_n51_wifi_core_code_fffffff007fede7c:
// 0xfffffff007fede7c: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fede80
_n51_wifi_core_code_fffffff007fede80:
// 0xfffffff007fede80: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fede84
_n51_wifi_core_code_fffffff007fede84:
// 0xfffffff007fede84: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff007fede88
_n51_wifi_core_code_fffffff007fede88:
// 0xfffffff007fede88: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff007fede8c
_n51_wifi_core_code_fffffff007fede8c:
// 0xfffffff007fede8c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fede90
_n51_wifi_core_code_fffffff007fede90:
// 0xfffffff007fede90: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff007fede94
_n51_wifi_core_code_fffffff007fede94:
// 0xfffffff007fede94: strb w8, [x0, #0x90]
strb w8, [x0, #0x90]
.globl _n51_wifi_core_code_fffffff007fede98
_n51_wifi_core_code_fffffff007fede98:
// 0xfffffff007fede98: ldr x0, [x0, #0xa8]
ldr x0, [x0, #0xa8]
.globl _n51_wifi_core_code_fffffff007fede9c
_n51_wifi_core_code_fffffff007fede9c:
// 0xfffffff007fede9c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007fedea0
_n51_wifi_core_code_fffffff007fedea0:
// 0xfffffff007fedea0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007fedea4
_n51_wifi_core_code_fffffff007fedea4:
// 0xfffffff007fedea4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fedea8
_n51_wifi_core_code_fffffff007fedea8:
// 0xfffffff007fedea8: b.ge #0xfffffff007fededc
b.ge _n51_wifi_core_code_fffffff007fededc
.globl _n51_wifi_core_code_fffffff007fedeac
_n51_wifi_core_code_fffffff007fedeac:
// 0xfffffff007fedeac: ldr x0, [x19, #0x98]
ldr x0, [x19, #0x98]
.globl _n51_wifi_core_code_fffffff007fedeb0
_n51_wifi_core_code_fffffff007fedeb0:
// 0xfffffff007fedeb0: cbz x0, #0xfffffff007fedec0
cbz x0, _n51_wifi_core_code_fffffff007fedec0
.globl _n51_wifi_core_code_fffffff007fedeb4
_n51_wifi_core_code_fffffff007fedeb4:
// 0xfffffff007fedeb4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007fedeb8
_n51_wifi_core_code_fffffff007fedeb8:
// 0xfffffff007fedeb8: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff007fedebc
_n51_wifi_core_code_fffffff007fedebc:
// 0xfffffff007fedebc: bl #0xfffffff00802bb14
bl _n51_wifi_core_code_fffffff00802bb14
.globl _n51_wifi_core_code_fffffff007fedec0
_n51_wifi_core_code_fffffff007fedec0:
// 0xfffffff007fedec0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007fedec4
_n51_wifi_core_code_fffffff007fedec4:
// 0xfffffff007fedec4: strb wzr, [x19, #0x90]
strb wzr, [x19, #0x90]
.globl _n51_wifi_core_code_fffffff007fedec8
_n51_wifi_core_code_fffffff007fedec8:
// 0xfffffff007fedec8: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fedecc
_n51_wifi_core_code_fffffff007fedecc:
// 0xfffffff007fedecc: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007feded0
_n51_wifi_core_code_fffffff007feded0:
// 0xfffffff007feded0: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007feded4
_n51_wifi_core_code_fffffff007feded4:
// 0xfffffff007feded4: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007feded8
_n51_wifi_core_code_fffffff007feded8:
// 0xfffffff007feded8: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fededc
_n51_wifi_core_code_fffffff007fededc:
// 0xfffffff007fededc: mov w8, #0x55
mov w8, #0x55
.globl _n51_wifi_core_code_fffffff007fedee0
_n51_wifi_core_code_fffffff007fedee0:
// 0xfffffff007fedee0: adrp x9, #0xfffffff00724b000
nop
.globl _n51_wifi_core_code_fffffff007fedee4
_n51_wifi_core_code_fffffff007fedee4:
// 0xfffffff007fedee4: add x9, x9, #0xd52
adrp x9, L_n51_bus_base_string_fffffff00724bd52@PAGE
add x9, x9, L_n51_bus_base_string_fffffff00724bd52@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedee8
_n51_wifi_core_code_fffffff007fedee8:
// 0xfffffff007fedee8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007fedeec
_n51_wifi_core_code_fffffff007fedeec:
// 0xfffffff007fedeec: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fedef0
_n51_wifi_core_code_fffffff007fedef0:
// 0xfffffff007fedef0: add x1, x1, #0x929
adrp x1, L_n51_bus_base_string_fffffff00723a929@PAGE
add x1, x1, L_n51_bus_base_string_fffffff00723a929@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedef4
_n51_wifi_core_code_fffffff007fedef4:
// 0xfffffff007fedef4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007fedef8
_n51_wifi_core_code_fffffff007fedef8:
// 0xfffffff007fedef8: b #0xfffffff007fedeac
b _n51_wifi_core_code_fffffff007fedeac
.globl _n51_wifi_core_code_fffffff007fedefc
_n51_wifi_core_code_fffffff007fedefc:
// 0xfffffff007fedefc: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fedf00
_n51_wifi_core_code_fffffff007fedf00:
// 0xfffffff007fedf00: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fedf04
_n51_wifi_core_code_fffffff007fedf04:
// 0xfffffff007fedf04: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fedf08
_n51_wifi_core_code_fffffff007fedf08:
// 0xfffffff007fedf08: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff007fedf0c
_n51_wifi_core_code_fffffff007fedf0c:
// 0xfffffff007fedf0c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fedf10
_n51_wifi_core_code_fffffff007fedf10:
// 0xfffffff007fedf10: ldr w8, [x0, #0xa0]
ldr w8, [x0, #0xa0]
.globl _n51_wifi_core_code_fffffff007fedf14
_n51_wifi_core_code_fffffff007fedf14:
// 0xfffffff007fedf14: cbz w8, #0xfffffff007fedf58
cbz w8, _n51_wifi_core_code_fffffff007fedf58
.globl _n51_wifi_core_code_fffffff007fedf18
_n51_wifi_core_code_fffffff007fedf18:
// 0xfffffff007fedf18: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007fedf1c
_n51_wifi_core_code_fffffff007fedf1c:
// 0xfffffff007fedf1c: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff007fedf20
_n51_wifi_core_code_fffffff007fedf20:
// 0xfffffff007fedf20: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fedf24
_n51_wifi_core_code_fffffff007fedf24:
// 0xfffffff007fedf24: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedf28
_n51_wifi_core_code_fffffff007fedf28:
// 0xfffffff007fedf28: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007fedf2c
_n51_wifi_core_code_fffffff007fedf2c:
// 0xfffffff007fedf2c: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007fedf30
_n51_wifi_core_code_fffffff007fedf30:
// 0xfffffff007fedf30: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fedf34
_n51_wifi_core_code_fffffff007fedf34:
// 0xfffffff007fedf34: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff007fedf38
_n51_wifi_core_code_fffffff007fedf38:
// 0xfffffff007fedf38: ldr w8, [x19, #0xa0]
ldr w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff007fedf3c
_n51_wifi_core_code_fffffff007fedf3c:
// 0xfffffff007fedf3c: adrp x9, #0xfffffff00724c000
nop
.globl _n51_wifi_core_code_fffffff007fedf40
_n51_wifi_core_code_fffffff007fedf40:
// 0xfffffff007fedf40: add x9, x9, #0x140
adrp x9, L_n51_bus_base_string_fffffff00724c140@PAGE
add x9, x9, L_n51_bus_base_string_fffffff00724c140@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedf44
_n51_wifi_core_code_fffffff007fedf44:
// 0xfffffff007fedf44: stp x0, x8, [sp, #0x10]
stp x0, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fedf48
_n51_wifi_core_code_fffffff007fedf48:
// 0xfffffff007fedf48: stp x20, x9, [sp]
stp x20, x9, [sp]
.globl _n51_wifi_core_code_fffffff007fedf4c
_n51_wifi_core_code_fffffff007fedf4c:
// 0xfffffff007fedf4c: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fedf50
_n51_wifi_core_code_fffffff007fedf50:
// 0xfffffff007fedf50: add x0, x0, #0xc86
adrp x0, L_n51_bus_base_string_fffffff00723ac86@PAGE
add x0, x0, L_n51_bus_base_string_fffffff00723ac86@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fedf54
_n51_wifi_core_code_fffffff007fedf54:
// 0xfffffff007fedf54: bl #0xfffffff0075e30e8
bl _panic
.globl _n51_wifi_core_code_fffffff007fedf58
_n51_wifi_core_code_fffffff007fedf58:
// 0xfffffff007fedf58: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff007fedf5c
_n51_wifi_core_code_fffffff007fedf5c:
// 0xfffffff007fedf5c: cbz x0, #0xfffffff007fedf70
cbz x0, _n51_wifi_core_code_fffffff007fedf70
.globl _n51_wifi_core_code_fffffff007fedf60
_n51_wifi_core_code_fffffff007fedf60:
// 0xfffffff007fedf60: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fedf64
_n51_wifi_core_code_fffffff007fedf64:
// 0xfffffff007fedf64: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007fedf68
_n51_wifi_core_code_fffffff007fedf68:
// 0xfffffff007fedf68: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedf6c
_n51_wifi_core_code_fffffff007fedf6c:
// 0xfffffff007fedf6c: str xzr, [x19, #0xd8]
str xzr, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff007fedf70
_n51_wifi_core_code_fffffff007fedf70:
// 0xfffffff007fedf70: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff007fedf74
_n51_wifi_core_code_fffffff007fedf74:
// 0xfffffff007fedf74: cbz x0, #0xfffffff007fedf88
cbz x0, _n51_wifi_core_code_fffffff007fedf88
.globl _n51_wifi_core_code_fffffff007fedf78
_n51_wifi_core_code_fffffff007fedf78:
// 0xfffffff007fedf78: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fedf7c
_n51_wifi_core_code_fffffff007fedf7c:
// 0xfffffff007fedf7c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007fedf80
_n51_wifi_core_code_fffffff007fedf80:
// 0xfffffff007fedf80: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedf84
_n51_wifi_core_code_fffffff007fedf84:
// 0xfffffff007fedf84: str xzr, [x19, #0xd0]
str xzr, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff007fedf88
_n51_wifi_core_code_fffffff007fedf88:
// 0xfffffff007fedf88: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff007fedf8c
_n51_wifi_core_code_fffffff007fedf8c:
// 0xfffffff007fedf8c: cbz x0, #0xfffffff007fedfa0
cbz x0, _n51_wifi_core_code_fffffff007fedfa0
.globl _n51_wifi_core_code_fffffff007fedf90
_n51_wifi_core_code_fffffff007fedf90:
// 0xfffffff007fedf90: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fedf94
_n51_wifi_core_code_fffffff007fedf94:
// 0xfffffff007fedf94: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007fedf98
_n51_wifi_core_code_fffffff007fedf98:
// 0xfffffff007fedf98: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedf9c
_n51_wifi_core_code_fffffff007fedf9c:
// 0xfffffff007fedf9c: str xzr, [x19, #0xc8]
str xzr, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff007fedfa0
_n51_wifi_core_code_fffffff007fedfa0:
// 0xfffffff007fedfa0: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff007fedfa4
_n51_wifi_core_code_fffffff007fedfa4:
// 0xfffffff007fedfa4: cbz x0, #0xfffffff007fedfb8
cbz x0, _n51_wifi_core_code_fffffff007fedfb8
.globl _n51_wifi_core_code_fffffff007fedfa8
_n51_wifi_core_code_fffffff007fedfa8:
// 0xfffffff007fedfa8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fedfac
_n51_wifi_core_code_fffffff007fedfac:
// 0xfffffff007fedfac: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007fedfb0
_n51_wifi_core_code_fffffff007fedfb0:
// 0xfffffff007fedfb0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedfb4
_n51_wifi_core_code_fffffff007fedfb4:
// 0xfffffff007fedfb4: str xzr, [x19, #0xc0]
str xzr, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff007fedfb8
_n51_wifi_core_code_fffffff007fedfb8:
// 0xfffffff007fedfb8: ldr x0, [x19, #0x98]
ldr x0, [x19, #0x98]
.globl _n51_wifi_core_code_fffffff007fedfbc
_n51_wifi_core_code_fffffff007fedfbc:
// 0xfffffff007fedfbc: cbz x0, #0xfffffff007fedfcc
cbz x0, _n51_wifi_core_code_fffffff007fedfcc
.globl _n51_wifi_core_code_fffffff007fedfc0
_n51_wifi_core_code_fffffff007fedfc0:
// 0xfffffff007fedfc0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007fedfc4
_n51_wifi_core_code_fffffff007fedfc4:
// 0xfffffff007fedfc4: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007fedfc8
_n51_wifi_core_code_fffffff007fedfc8:
// 0xfffffff007fedfc8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007fedfcc
_n51_wifi_core_code_fffffff007fedfcc:
// 0xfffffff007fedfcc: str xzr, [x19, #0x98]
str xzr, [x19, #0x98]
.globl _n51_wifi_core_code_fffffff007fedfd0
_n51_wifi_core_code_fffffff007fedfd0:
// 0xfffffff007fedfd0: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007fedfd4
_n51_wifi_core_code_fffffff007fedfd4:
// 0xfffffff007fedfd4: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007fedfd8
_n51_wifi_core_code_fffffff007fedfd8:
// 0xfffffff007fedfd8: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fedfdc
_n51_wifi_core_code_fffffff007fedfdc:
// 0xfffffff007fedfdc: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedfe0
_n51_wifi_core_code_fffffff007fedfe0:
// 0xfffffff007fedfe0: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff007fedfe4
_n51_wifi_core_code_fffffff007fedfe4:
// 0xfffffff007fedfe4: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff007fedfe8
_n51_wifi_core_code_fffffff007fedfe8:
// 0xfffffff007fedfe8: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff007fedfec
_n51_wifi_core_code_fffffff007fedfec:
// 0xfffffff007fedfec: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fedff0
_n51_wifi_core_code_fffffff007fedff0:
// 0xfffffff007fedff0: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff007fedff4
_n51_wifi_core_code_fffffff007fedff4:
// 0xfffffff007fedff4: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff007fedff8
_n51_wifi_core_code_fffffff007fedff8:
// 0xfffffff007fedff8: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff007fedffc
_n51_wifi_core_code_fffffff007fedffc:
// 0xfffffff007fedffc: add x0, x0, #0x9ee
adrp x0, L_n51_bus_base_string_fffffff00725f9ee@PAGE
add x0, x0, L_n51_bus_base_string_fffffff00725f9ee@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee000
_n51_wifi_core_code_fffffff007fee000:
// 0xfffffff007fee000: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff007fee004
_n51_wifi_core_code_fffffff007fee004:
// 0xfffffff007fee004: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff007fee008
_n51_wifi_core_code_fffffff007fee008:
// 0xfffffff007fee008: str x0, [x8, #0x38]
adrp x8, _n51_wifi_core_data_fffffff00893c038@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c038@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff007fee00c
_n51_wifi_core_code_fffffff007fee00c:
// 0xfffffff007fee00c: adrp x0, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee010
_n51_wifi_core_code_fffffff007fee010:
// 0xfffffff007fee010: add x0, x0, #0xd39
adrp x0, L_n51_bus_base_string_fffffff00723ad39@PAGE
add x0, x0, L_n51_bus_base_string_fffffff00723ad39@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee014
_n51_wifi_core_code_fffffff007fee014:
// 0xfffffff007fee014: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff007fee018
_n51_wifi_core_code_fffffff007fee018:
// 0xfffffff007fee018: adrp x8, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007fee01c
_n51_wifi_core_code_fffffff007fee01c:
// 0xfffffff007fee01c: str x0, [x8, #0x7c0]
adrp x8, _n51_wifi_core_data_fffffff0088e47c0@PAGE
add x8, x8, _n51_wifi_core_data_fffffff0088e47c0@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff007fee020
_n51_wifi_core_code_fffffff007fee020:
// 0xfffffff007fee020: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007fee024
_n51_wifi_core_code_fffffff007fee024:
// 0xfffffff007fee024: add x0, x0, #0x7c8
adrp x0, _n51_wifi_core_data_fffffff0088e47c8@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e47c8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee028
_n51_wifi_core_code_fffffff007fee028:
// 0xfffffff007fee028: adrp x1, #0xfffffff00723a000
nop
.globl _n51_wifi_core_code_fffffff007fee02c
_n51_wifi_core_code_fffffff007fee02c:
// 0xfffffff007fee02c: add x1, x1, #0xd40
adrp x1, L_n51_bus_base_string_fffffff00723ad40@PAGE
add x1, x1, L_n51_bus_base_string_fffffff00723ad40@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee030
_n51_wifi_core_code_fffffff007fee030:
// 0xfffffff007fee030: adrp x2, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff007fee034
_n51_wifi_core_code_fffffff007fee034:
// 0xfffffff007fee034: add x2, x2, #0x158
adrp x2, __ZN9IOService10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN9IOService10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007fee038
_n51_wifi_core_code_fffffff007fee038:
// 0xfffffff007fee038: mov w3, #0x178
mov w3, #0x178
.globl _n51_wifi_core_code_fffffff007fee03c
_n51_wifi_core_code_fffffff007fee03c:
// 0xfffffff007fee03c: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff007fee040
_n51_wifi_core_code_fffffff007fee040:
// 0xfffffff007fee040: adrp x8, #0xfffffff007483000
nop
.globl _n51_wifi_core_code_fffffff007fee044
_n51_wifi_core_code_fffffff007fee044:
// 0xfffffff007fee044: add x8, x8, #0xd8
adrp x8, N51_WLAN_BUS_BASE_META_VTABLE@PAGE
add x8, x8, N51_WLAN_BUS_BASE_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee048
_n51_wifi_core_code_fffffff007fee048:
// 0xfffffff007fee048: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff007fee04c
_n51_wifi_core_code_fffffff007fee04c:
// 0xfffffff007fee04c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee050
_n51_wifi_core_code_fffffff007fee050:
// 0xfffffff007fee050: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff007fee054
_n51_wifi_core_code_fffffff007fee054:
// 0xfffffff007fee054: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fee058
_n51_wifi_core_code_fffffff007fee058:
// 0xfffffff007fee058: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007fee05c
_n51_wifi_core_code_fffffff007fee05c:
// 0xfffffff007fee05c: add x0, x0, #0x7c8
adrp x0, _n51_wifi_core_data_fffffff0088e47c8@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e47c8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee060
_n51_wifi_core_code_fffffff007fee060:
// 0xfffffff007fee060: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff007fee064
_n51_wifi_core_code_fffffff007fee064:
// 0xfffffff007fee064: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff007fee068
_n51_wifi_core_code_fffffff007fee068:
// 0xfffffff007fee068: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff007fee06c
_n51_wifi_core_code_fffffff007fee06c:
// 0xfffffff007fee06c: bl #0xfffffff007c44994
bl __ZN9IOServiceC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007fee070
_n51_wifi_core_code_fffffff007fee070:
// 0xfffffff007fee070: adrp x8, #0xfffffff007482000
nop
.globl _n51_wifi_core_code_fffffff007fee074
_n51_wifi_core_code_fffffff007fee074:
// 0xfffffff007fee074: add x8, x8, #0x9a8
adrp x8, N51_WLAN_BUS_BASE_VTABLE@PAGE
add x8, x8, N51_WLAN_BUS_BASE_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fee078
_n51_wifi_core_code_fffffff007fee078:
// 0xfffffff007fee078: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff007fee07c
_n51_wifi_core_code_fffffff007fee07c:
// 0xfffffff007fee07c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff007fee080
_n51_wifi_core_code_fffffff007fee080:
// 0xfffffff007fee080: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff007fee084
_n51_wifi_core_code_fffffff007fee084:
// 0xfffffff007fee084: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fee088
_n51_wifi_core_code_fffffff007fee088:
// 0xfffffff007fee088: b #0xfffffff007c449cc
b __ZN9IOServiceD2Ev
#include "NativeWiFiBusBaseTables.inc"
.section __DATA_CONST,__const
.p2align 3
.globl _n51_wifi_core_data_fffffff00748a4e8
_n51_wifi_core_data_fffffff00748a4e8:
.long 3825172736,5
.quad L_n51_bus_base_string_fffffff0072605f5
.long 3825172737,5
.quad L_n51_bus_base_string_fffffff007260608
.long 3825172738,22
.quad L_n51_bus_base_string_fffffff007260613
.long 3825172739,22
.quad L_n51_bus_base_string_fffffff007260625
.long 3825172740,6
.quad L_n51_bus_base_string_fffffff007260635
.long 3825172741,6
.quad L_n51_bus_base_string_fffffff007260641
.long 3825172742,6
.quad L_n51_bus_base_string_fffffff00726064f
.long 3825172743,6
.quad L_n51_bus_base_string_fffffff00726065b
.long 3825172744,22
.quad L_n51_bus_base_string_fffffff007260668
.long 3825172745,6
.quad L_n51_bus_base_string_fffffff00726067b
.long 3825172746,6
.quad L_n51_bus_base_string_fffffff00726068a
.long 3825172747,6
.quad L_n51_bus_base_string_fffffff00726069f
.long 3825172748,22
.quad L_n51_bus_base_string_fffffff0072606ad
.long 3825172749,22
.quad L_n51_bus_base_string_fffffff0072606bf
.long 3825172750,22
.quad L_n51_bus_base_string_fffffff0072606cd
.long 3825172751,22
.quad L_n51_bus_base_string_fffffff0072606e3
.long 3825172752,16
.quad L_n51_bus_base_string_fffffff0072606f8
.long 3825172753,6
.quad L_n51_bus_base_string_fffffff007260702
.long 3825172754,22
.quad L_n51_bus_base_string_fffffff007260716
.long 3825172755,22
.quad L_n51_bus_base_string_fffffff00726072b
.long 3825172756,22
.quad L_n51_bus_base_string_fffffff007260745
.long 3825172757,22
.quad L_n51_bus_base_string_fffffff007260756
.long 3825172758,6
.quad L_n51_bus_base_string_fffffff007260767
.long 3825172759,45
.quad L_n51_bus_base_string_fffffff007260779
.long 3825172760,22
.quad L_n51_bus_base_string_fffffff00726078a
.long 3825172761,16
.quad L_n51_bus_base_string_fffffff00726079a
.long 3825172762,1
.quad L_n51_bus_base_string_fffffff0072607a9
.long 3825172763,12
.quad L_n51_bus_base_string_fffffff0072607bc
.long 3825172764,6
.quad L_n51_bus_base_string_fffffff0072607cb
.long 3825172765,6
.quad L_n51_bus_base_string_fffffff0072607db
.long 3825172766,2
.quad L_n51_bus_base_string_fffffff0072607ed
.long 3825172767,6
.quad L_n51_bus_base_string_fffffff0072607fc
.long 3825172768,6
.quad L_n51_bus_base_string_fffffff007260810
.long 3825172769,6
.quad L_n51_bus_base_string_fffffff007260825
.long 3825172770,6
.quad L_n51_bus_base_string_fffffff00726083c
.long 3825172771,5
.quad L_n51_bus_base_string_fffffff007260855
.long 3825172772,6
.quad L_n51_bus_base_string_fffffff007260865
.long 3825172773,22
.quad L_n51_bus_base_string_fffffff007260876
.long 3825172774,5
.quad L_n51_bus_base_string_fffffff00726088d
.long 3825172775,5
.quad L_n51_bus_base_string_fffffff00726089a
.long 3825172776,6
.quad L_n51_bus_base_string_fffffff0072608a7
.long 3825172777,6
.quad L_n51_bus_base_string_fffffff0072608b6
.long 3825172778,6
.quad L_n51_bus_base_string_fffffff0072608ca
.long 3825172779,16
.quad L_n51_bus_base_string_fffffff0072608ed
.long 3825172780,22
.quad L_n51_bus_base_string_fffffff007260906
.long 3825172781,5
.quad L_n51_bus_base_string_fffffff00726091d
.long 3825172782,5
.quad L_n51_bus_base_string_fffffff007260934
.long 3825172783,5
.quad L_n51_bus_base_string_fffffff00726094f
.long 3825172787,16
.quad L_n51_bus_base_string_fffffff00726096a
.long 3825172788,22
.quad L_n51_bus_base_string_fffffff007260976
.long 3825172789,22
.quad L_n51_bus_base_string_fffffff007260988
.long 3825172993,5
.quad L_n51_bus_base_string_fffffff0072609af
.long 3825172994,5
.quad L_n51_bus_base_string_fffffff0072609c1
.long 3825172995,5
.quad L_n51_bus_base_string_fffffff0072609db
.long 3825172996,5
.quad L_n51_bus_base_string_fffffff0072609f4
.long 3825172997,5
.quad L_n51_bus_base_string_fffffff007260a07
.long 3825172998,5
.quad L_n51_bus_base_string_fffffff007260a1c
.long 3825172999,5
.quad L_n51_bus_base_string_fffffff007260a31
.long 3825173249,35
.quad L_n51_bus_base_string_fffffff007260a50
.long 3825173250,60
.quad L_n51_bus_base_string_fffffff007260a6a
.long 3825173251,60
.quad L_n51_bus_base_string_fffffff007260a89
.long 3825173252,4294967190
.quad L_n51_bus_base_string_fffffff007260aa6
.long 3825173253,60
.quad L_n51_bus_base_string_fffffff007260ab8
.long 3825173254,5
.quad L_n51_bus_base_string_fffffff007260ad8
.long 3825173255,5
.quad L_n51_bus_base_string_fffffff007260af3
.long 3825173256,5
.quad L_n51_bus_base_string_fffffff007260b0e
.long 3825173257,5
.quad L_n51_bus_base_string_fffffff007260b35
.long 3825173258,5
.quad L_n51_bus_base_string_fffffff007260b4f
.long 3825173259,5
.quad L_n51_bus_base_string_fffffff007260b67
.long 3825173260,5
.quad L_n51_bus_base_string_fffffff007260b86
.long 3825173261,5
.quad L_n51_bus_base_string_fffffff007260ba9
.long 3825173262,5
.quad L_n51_bus_base_string_fffffff007260bc5
.long 3825173263,5
.quad L_n51_bus_base_string_fffffff007260be4
.long 3825173264,5
.quad L_n51_bus_base_string_fffffff007260bfd
.long 3825173265,5
.quad L_n51_bus_base_string_fffffff007260c34
.long 3825173266,5
.quad L_n51_bus_base_string_fffffff007260c53
.long 3825173267,5
.quad L_n51_bus_base_string_fffffff007260c67
.long 3825173268,5
.quad L_n51_bus_base_string_fffffff007260c7e
.long 3825173269,5
.quad L_n51_bus_base_string_fffffff007260c94
.long 3825173270,5
.quad L_n51_bus_base_string_fffffff007260cba
.long 3825173271,5
.quad L_n51_bus_base_string_fffffff007260ce3
.long 3825173272,5
.quad L_n51_bus_base_string_fffffff007260d01
.long 3825173273,5
.quad L_n51_bus_base_string_fffffff007260d13
.long 3825173274,5
.quad L_n51_bus_base_string_fffffff007260d35
.long 3825173275,5
.quad L_n51_bus_base_string_fffffff007260d59
.long 3825173276,5
.quad L_n51_bus_base_string_fffffff007260d7a
.long 3825173277,5
.quad L_n51_bus_base_string_fffffff007260da3
.long 3825173275,5
.quad L_n51_bus_base_string_fffffff007260d59
.long 3825173278,5
.quad L_n51_bus_base_string_fffffff007260dcf
.long 3825173279,5
.quad L_n51_bus_base_string_fffffff007260deb
.long 3825173280,5
.quad L_n51_bus_base_string_fffffff007260e0b
.long 3825173281,5
.quad L_n51_bus_base_string_fffffff007260e27
.long 3825173505,5
.quad L_n51_bus_base_string_fffffff007260e3f
.long 3825173506,6
.quad L_n51_bus_base_string_fffffff007260e58
.long 3825173507,6
.quad L_n51_bus_base_string_fffffff007260e6b
.long 3825173508,6
.quad L_n51_bus_base_string_fffffff007260e81
.long 3825173509,5
.quad L_n51_bus_base_string_fffffff007260e97
.long 3825173510,5
.quad L_n51_bus_base_string_fffffff007260eb8
.long 3825173511,5
.quad L_n51_bus_base_string_fffffff007260eda
.long 3825173512,94
.quad L_n51_bus_base_string_fffffff007260ef7
.long 3825173513,94
.quad L_n51_bus_base_string_fffffff007260f18
.long 3825173514,22
.quad L_n51_bus_base_string_fffffff007260f3d
.long 3825173515,22
.quad L_n51_bus_base_string_fffffff007260f60
.long 3825173516,22
.quad L_n51_bus_base_string_fffffff007260f83
.long 3825173517,22
.quad L_n51_bus_base_string_fffffff007260fa6
.long 3825173518,22
.quad L_n51_bus_base_string_fffffff007260fc9
.long 3825173519,22
.quad L_n51_bus_base_string_fffffff007260fec
.long 3825173520,22
.quad L_n51_bus_base_string_fffffff00726100f
.long 3825173521,22
.quad L_n51_bus_base_string_fffffff007261032
.long 3825173522,22
.quad L_n51_bus_base_string_fffffff007261055
.long 3825173523,22
.quad L_n51_bus_base_string_fffffff00726107a
.long 3825173524,22
.quad L_n51_bus_base_string_fffffff00726109f
.long 3825173761,54
.quad L_n51_bus_base_string_fffffff0072610c1
.long 3825173762,35
.quad L_n51_bus_base_string_fffffff0072610d7
.long 3825173763,35
.quad L_n51_bus_base_string_fffffff0072610eb
.long 3825173764,35
.quad L_n51_bus_base_string_fffffff007261105
.long 3825173765,35
.quad L_n51_bus_base_string_fffffff007261128
.long 3825173766,35
.quad L_n51_bus_base_string_fffffff007261147
.long 3825173767,35
.quad L_n51_bus_base_string_fffffff007261164
.long 3825173768,35
.quad L_n51_bus_base_string_fffffff00726117d
.long 3825173769,35
.quad L_n51_bus_base_string_fffffff0072611a4
.long 3825173770,35
.quad L_n51_bus_base_string_fffffff0072611c3
.long 3825173771,35
.quad L_n51_bus_base_string_fffffff0072611e3
.long 3825173772,35
.quad L_n51_bus_base_string_fffffff007261201
.long 3825173773,22
.quad L_n51_bus_base_string_fffffff00726121b
.long 3825173774,22
.quad L_n51_bus_base_string_fffffff00726123f
.long 3825173775,22
.quad L_n51_bus_base_string_fffffff00726125f
.long 3825173776,22
.quad L_n51_bus_base_string_fffffff007261287
.long 3825173777,94
.quad L_n51_bus_base_string_fffffff0072612ac
.long 3825173778,22
.quad L_n51_bus_base_string_fffffff0072612ce
.long 3825173793,5
.quad L_n51_bus_base_string_fffffff0072612f2
.long 3825173779,22
.quad L_n51_bus_base_string_fffffff007261314
.long 3825173780,22
.quad L_n51_bus_base_string_fffffff007261337
.long 3825173781,22
.quad L_n51_bus_base_string_fffffff007261355
.long 3825173782,22
.quad L_n51_bus_base_string_fffffff00726136f
.long 3825173783,22
.quad L_n51_bus_base_string_fffffff007261389
.long 3825173784,22
.quad L_n51_bus_base_string_fffffff0072613ae
.long 3825173785,22
.quad L_n51_bus_base_string_fffffff0072613d2
.long 3825173786,22
.quad L_n51_bus_base_string_fffffff0072613f6
.long 3825173787,22
.quad L_n51_bus_base_string_fffffff00726141b
.long 3825173788,22
.quad L_n51_bus_base_string_fffffff007261445
.long 3825173789,22
.quad L_n51_bus_base_string_fffffff007261472
.long 3825173790,22
.quad L_n51_bus_base_string_fffffff00726149f
.long 3825173791,22
.quad L_n51_bus_base_string_fffffff0072614d0
.long 3825173792,22
.quad L_n51_bus_base_string_fffffff007261501
.long 3825173794,22
.quad L_n51_bus_base_string_fffffff007261523
.long 3825174017,35
.quad L_n51_bus_base_string_fffffff007261547
.long 3825174018,5
.quad L_n51_bus_base_string_fffffff00726155c
.long 3825174019,5
.quad L_n51_bus_base_string_fffffff00726157c
.long 3825174020,5
.quad L_n51_bus_base_string_fffffff0072615a8
.long 3825174021,5
.quad L_n51_bus_base_string_fffffff0072615d3
.long 3825174022,35
.quad L_n51_bus_base_string_fffffff0072615f4
.long 3825174023,35
.quad L_n51_bus_base_string_fffffff007261609
.long 3825174529,54
.quad L_n51_bus_base_string_fffffff007261623
.long 3825174530,35
.quad L_n51_bus_base_string_fffffff00726163c
.long 3825174531,35
.quad L_n51_bus_base_string_fffffff007261658
.long 3825174532,35
.quad L_n51_bus_base_string_fffffff007261678
.long 3825174533,35
.quad L_n51_bus_base_string_fffffff007261694
.long 3825174534,54
.quad L_n51_bus_base_string_fffffff0072616b3
.long 3825174535,54
.quad L_n51_bus_base_string_fffffff0072616dc
.long 3825174536,54
.quad L_n51_bus_base_string_fffffff0072616f9
.long 3825174785,35
.quad L_n51_bus_base_string_fffffff007261712
.long 3825174786,35
.quad L_n51_bus_base_string_fffffff007261727
.long 3825174787,35
.quad L_n51_bus_base_string_fffffff007261743
.long 3825174788,22
.quad L_n51_bus_base_string_fffffff007261764
.long 3825174789,22
.quad L_n51_bus_base_string_fffffff00726178a
.long 3825174790,22
.quad L_n51_bus_base_string_fffffff0072617ab
.long 3825175041,5
.quad L_n51_bus_base_string_fffffff0072617cf
.long 3825173525,22
.quad L_n51_bus_base_string_fffffff0072617ea
.long 3825173526,22
.quad L_n51_bus_base_string_fffffff007261800
.long 3825173527,22
.quad L_n51_bus_base_string_fffffff007261819
.long 3825173528,22
.quad L_n51_bus_base_string_fffffff007261834
.long 3825173529,22
.quad L_n51_bus_base_string_fffffff00726184d
.long 3825173530,22
.quad L_n51_bus_base_string_fffffff007261873
.long 3825173531,22
.quad L_n51_bus_base_string_fffffff00726188f
.long 3825174272,22
.quad L_n51_bus_base_string_fffffff0072618ba
.long 3825174273,22
.quad L_n51_bus_base_string_fffffff0072618ce
.long 3825174274,22
.quad L_n51_bus_base_string_fffffff0072618e1
.long 3825174275,22
.quad L_n51_bus_base_string_fffffff007261903
.long 3825174276,22
.quad L_n51_bus_base_string_fffffff007261926
.long 3825174277,22
.quad L_n51_bus_base_string_fffffff007261942
.long 3825172742,22
.quad L_n51_bus_base_string_fffffff007261960
.long 3825172743,22
.quad L_n51_bus_base_string_fffffff007261980
.long 3825174280,22
.quad L_n51_bus_base_string_fffffff0072619a7
.long 3825174281,22
.quad L_n51_bus_base_string_fffffff0072619bf
.long 3825172746,22
.quad L_n51_bus_base_string_fffffff0072619d9
.long 3825174283,35
.quad L_n51_bus_base_string_fffffff0072619f5
.long 3825174284,22
.quad L_n51_bus_base_string_fffffff007261a07
.long 3825174285,22
.quad L_n51_bus_base_string_fffffff007261a17
.long 3825174286,22
.quad L_n51_bus_base_string_fffffff007261a28
.long 3825174287,22
.quad L_n51_bus_base_string_fffffff007261a36
.long 3825174288,22
.quad L_n51_bus_base_string_fffffff007261a4c
.long 3825174289,22
.quad L_n51_bus_base_string_fffffff007261a6c
.long 3825174290,22
.quad L_n51_bus_base_string_fffffff007261a7d
.long 3825174291,22
.quad L_n51_bus_base_string_fffffff007261a92
.long 3825174292,22
.quad L_n51_bus_base_string_fffffff007261aa2
.long 3825174293,22
.quad L_n51_bus_base_string_fffffff007261aaf
.long 3825174294,22
.quad L_n51_bus_base_string_fffffff007261ac0
.long 3825174295,22
.quad L_n51_bus_base_string_fffffff007261ad8
.long 3825175553,36
.quad L_n51_bus_base_string_fffffff007261af3
.long 3825175554,5
.quad L_n51_bus_base_string_fffffff007261b08
.long 3825175555,5
.quad L_n51_bus_base_string_fffffff007261b14
.long 3825175556,5
.quad L_n51_bus_base_string_fffffff007261b20
.long 3825175557,12
.quad L_n51_bus_base_string_fffffff007261b30
.long 3825175558,5
.quad L_n51_bus_base_string_fffffff007261b3f
.long 3825175559,5
.quad L_n51_bus_base_string_fffffff007261b4d
.long 3825175560,5
.quad L_n51_bus_base_string_fffffff007261b5d
.long 3825175561,5
.quad L_n51_bus_base_string_fffffff007261b6a
.long 3825175562,5
.quad L_n51_bus_base_string_fffffff007261b77
.long 3825175563,5
.quad L_n51_bus_base_string_fffffff007261b89
.long 3825175564,5
.quad L_n51_bus_base_string_fffffff007261b98
.long 3825175565,5
.quad L_n51_bus_base_string_fffffff007261ba7
.long 3825175566,5
.quad L_n51_bus_base_string_fffffff007261bb5
.long 3825175567,5
.quad L_n51_bus_base_string_fffffff007261bc4
.long 3825175568,5
.quad L_n51_bus_base_string_fffffff007261bdb
.long 3825175569,5
.quad L_n51_bus_base_string_fffffff007261bf0
.long 3825175570,5
.quad L_n51_bus_base_string_fffffff007261bff
.long 3825175571,5
.quad L_n51_bus_base_string_fffffff007261c0e
.long 3825175572,5
.quad L_n51_bus_base_string_fffffff007261c1e
.long 3825175573,5
.quad L_n51_bus_base_string_fffffff007261c32
.long 3825175574,5
.quad L_n51_bus_base_string_fffffff007261c45
.long 3825175594,5
.quad L_n51_bus_base_string_fffffff007261c54
.long 3825175652,5
.quad L_n51_bus_base_string_fffffff007261c6c
.long 3825175653,5
.quad L_n51_bus_base_string_fffffff007261c79
.long 3825175654,5
.quad L_n51_bus_base_string_fffffff007261c89
.long 3825175809,5
.quad L_n51_bus_base_string_fffffff007261c98
.long 3825176065,5
.quad L_n51_bus_base_string_fffffff007261cb0
.long 3825176066,5
.quad L_n51_bus_base_string_fffffff007261ce5
.long 3825176067,5
.quad L_n51_bus_base_string_fffffff007261d0e
.long 3825176068,5
.quad L_n51_bus_base_string_fffffff007261d3b
.long 3825176069,5
.quad L_n51_bus_base_string_fffffff007261d6c
.long 3825176070,5
.quad L_n51_bus_base_string_fffffff007261da6
.long 3825176071,5
.quad L_n51_bus_base_string_fffffff007261dde
.long 3825176072,5
.quad L_n51_bus_base_string_fffffff007261e1c
.long 3825176073,5
.quad L_n51_bus_base_string_fffffff007261e41
.long 3825176074,5
.quad L_n51_bus_base_string_fffffff007261e75
.long 3825176075,5
.quad L_n51_bus_base_string_fffffff007261e99
.long 3825176076,5
.quad L_n51_bus_base_string_fffffff007261ed2
.long 3825176077,5
.quad L_n51_bus_base_string_fffffff007261f07
.long 3825176078,5
.quad L_n51_bus_base_string_fffffff007261f33
.long 3825176079,5
.quad L_n51_bus_base_string_fffffff007261f5f
.long 3825176080,5
.quad L_n51_bus_base_string_fffffff007261f8c
.section __DATA,__data
.p2align 3
.globl _n51_wifi_core_data_fffffff0088e47c8
_n51_wifi_core_data_fffffff0088e47c8:
.space 40
.globl _n51_wifi_core_data_fffffff0088e47c0
_n51_wifi_core_data_fffffff0088e47c0:
.space 8
.globl _n51_wifi_core_data_fffffff00893c038
_n51_wifi_core_data_fffffff00893c038:
.space 8
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff007fedff0
.section __TEXT,__cstring,cstring_literals
L_n51_bus_base_string_fffffff0071af888:
.byte 105,110,105,116,0
L_n51_bus_base_string_fffffff0071bfe78:
.byte 115,116,97,114,116,0
L_n51_bus_base_string_fffffff0071c3751:
.byte 37,120,0
L_n51_bus_base_string_fffffff0071c973b:
.byte 0
L_n51_bus_base_string_fffffff007214e28:
.byte 37,115,58,58,37,115,40,41,32,115,117,112,101,114,58,58,115,116,97,114,116,40,112,114,111,118,105,100,101,114,41,32,102,97,105,108,101,100,10,0
L_n51_bus_base_string_fffffff007214e50:
.byte 37,115,58,58,37,115,40,41,58,32,115,117,112,101,114,32,102,97,105,108,101,100,32,116,111,32,105,110,105,116,33,10,0
L_n51_bus_base_string_fffffff007227d07:
.byte 73,79,56,48,50,49,49,80,108,97,110,101,0
L_n51_bus_base_string_fffffff007227d5f:
.byte 119,108,97,110,46,100,101,98,117,103,46,97,98,111,114,116,45,105,110,105,116,0
L_n51_bus_base_string_fffffff00723a8e3:
.byte 105,110,115,116,97,110,99,101,45,105,100,0
L_n51_bus_base_string_fffffff00723a8ef:
.byte 37,115,58,37,100,32,80,114,111,98,108,101,109,32,114,101,112,111,114,116,101,100,32,102,114,111,109,32,99,111,114,101,99,97,112,116,117,114,101,10,0
L_n51_bus_base_string_fffffff00723a918:
.byte 95,99,97,112,116,117,114,101,67,97,108,108,98,97,99,107,0
L_n51_bus_base_string_fffffff00723a929:
.byte 37,115,64,37,100,58,80,114,111,98,108,101,109,32,114,101,112,111,114,116,101,100,32,102,114,111,109,32,99,111,114,101,99,97,112,116,117,114,101,10,0
L_n51_bus_base_string_fffffff00723a952:
.byte 37,115,64,37,100,58,32,100,114,111,112,112,105,110,103,32,105,110,118,97,108,105,100,32,86,101,114,115,105,111,110,32,116,117,112,108,101,32,48,120,37,48,50,88,32,40,115,105,122,101,32,37,117,44,32,101,120,112,101,99,116,101,100,32,62,61,32,37,100,41,10,0
L_n51_bus_base_string_fffffff00723a99a:
.byte 37,115,64,37,100,58,77,97,110,117,102,97,99,116,117,114,101,114,58,32,34,37,115,34,10,0
L_n51_bus_base_string_fffffff00723a9b4:
.byte 37,115,64,37,100,58,80,114,111,100,117,99,116,58,32,32,32,32,32,32,34,37,115,34,10,0
L_n51_bus_base_string_fffffff00723a9ce:
.byte 37,115,64,37,100,58,80,114,111,100,117,99,116,73,110,102,111,48,58,32,34,37,115,34,10,0
L_n51_bus_base_string_fffffff00723a9e8:
.byte 37,115,64,37,100,58,80,114,111,100,117,99,116,73,110,102,111,49,58,32,34,37,115,34,10,0
L_n51_bus_base_string_fffffff00723aa02:
.byte 37,115,64,37,100,58,32,83,107,105,112,112,105,110,103,32,79,84,80,32,84,117,112,108,101,32,48,120,37,48,50,88,44,32,115,105,122,101,32,37,117,10,0
L_n51_bus_base_string_fffffff00723aa2d:
.byte 37,115,64,37,100,58,32,37,108,117,10,0
L_n51_bus_base_string_fffffff00723aa39:
.byte 117,110,114,101,103,105,115,116,101,114,68,114,105,118,101,114,0
L_n51_bus_base_string_fffffff00723aa4a:
.byte 114,101,103,105,115,116,101,114,68,114,105,118,101,114,0
L_n51_bus_base_string_fffffff00723aa59:
.byte 37,115,58,58,37,115,40,41,32,117,110,97,98,108,101,32,116,111,32,103,101,116,32,104,97,110,100,108,101,32,116,111,32,108,111,103,103,101,114,10,0
L_n51_bus_base_string_fffffff00723aa82:
.byte 87,76,65,78,68,101,102,97,117,108,116,0
L_n51_bus_base_string_fffffff00723aa8e:
.byte 37,115,64,37,100,58,32,87,65,82,78,73,78,71,10,0
L_n51_bus_base_string_fffffff00723aa9e:
.byte 37,115,64,37,100,58,32,87,65,82,78,73,78,71,58,32,77,97,116,99,104,101,100,32,116,104,101,32,100,101,102,97,117,108,116,32,100,114,105,118,101,114,32,112,101,114,115,111,110,97,108,105,116,121,46,32,73,110,118,97,108,105,100,32,79,84,80,32,111,114,32,117,110,115,117,112,112,111,114,116,101,100,32,109,111,100,117,108,101,46,10,0
L_n51_bus_base_string_fffffff00723aafa:
.byte 37,115,64,37,100,58,32,87,65,82,78,73,78,71,58,32,80,108,101,97,115,101,32,102,105,108,101,32,97,32,114,97,100,97,114,32,105,110,32,34,80,117,114,112,108,101,32,87,105,70,105,32,124,32,78,101,119,32,66,117,103,115,34,59,32,105,110,115,116,114,117,99,116,105,111,110,115,32,97,116,32,60,104,116,116,112,58,47,47,101,105,103,104,116,98,97,108,108,46,97,112,112,108,101,46,99,111,109,47,108,117,110,97,47,105,110,100,101,120,46,112,104,112,47,68,101,98,117,103,103,105,110,103,95,87,105,102,105,95,80,114,111,98,108,101,109,115,35,70,105,108,105,110,103,95,66,117,103,115,62,10,0
L_n51_bus_base_string_fffffff00723ab9c:
.byte 34,80,108,101,97,115,101,32,115,116,111,112,32,117,115,105,110,103,32,116,104,101,32,119,108,97,110,46,100,101,98,117,103,46,97,98,111,114,116,45,105,110,105,116,92,110,34,64,47,66,117,105,108,100,82,111,111,116,47,76,105,98,114,97,114,121,47,67,97,99,104,101,115,47,99,111,109,46,97,112,112,108,101,46,120,98,115,47,83,111,117,114,99,101,115,47,65,112,112,108,101,66,67,77,87,76,65,78,86,50,47,65,112,112,108,101,66,67,77,87,76,65,78,86,50,45,52,54,53,47,66,117,115,115,101,115,47,65,112,112,108,101,66,67,77,87,76,65,78,66,117,115,73,110,116,101,114,102,97,99,101,46,99,112,112,58,52,53,0
L_n51_bus_base_string_fffffff00723ac45:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,66,117,115,73,110,116,101,114,102,97,99,101,58,58,37,115,40,41,58,32,65,98,111,114,116,105,110,103,32,87,105,70,105,32,105,110,105,116,32,98,121,32,98,111,111,116,45,97,114,103,46,10,0
L_n51_bus_base_string_fffffff00723ac86:
.byte 34,37,115,58,58,37,115,40,41,58,32,85,110,98,97,108,97,110,99,101,100,32,100,114,105,118,101,114,32,114,101,103,105,115,116,114,97,116,105,111,110,115,32,105,110,32,37,112,58,32,37,108,117,92,110,34,64,47,66,117,105,108,100,82,111,111,116,47,76,105,98,114,97,114,121,47,67,97,99,104,101,115,47,99,111,109,46,97,112,112,108,101,46,120,98,115,47,83,111,117,114,99,101,115,47,65,112,112,108,101,66,67,77,87,76,65,78,86,50,47,65,112,112,108,101,66,67,77,87,76,65,78,86,50,45,52,54,53,47,66,117,115,115,101,115,47,65,112,112,108,101,66,67,77,87,76,65,78,66,117,115,73,110,116,101,114,102,97,99,101,46,99,112,112,58,49,56,55,0
L_n51_bus_base_string_fffffff00723ad39:
.byte 83,111,67,82,65,77,0
L_n51_bus_base_string_fffffff00723ad40:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,66,117,115,73,110,116,101,114,102,97,99,101,0
L_n51_bus_base_string_fffffff00724bd52:
.byte 99,97,112,116,117,114,101,82,101,113,117,101,115,116,67,97,108,108,98,97,99,107,0
L_n51_bus_base_string_fffffff00724c140:
.byte 102,114,101,101,82,101,115,111,117,114,99,101,115,0
L_n51_bus_base_string_fffffff007254627:
.byte 112,97,114,115,101,79,84,80,84,117,112,108,101,0
L_n51_bus_base_string_fffffff00725f9ee:
.byte 70,105,108,101,115,68,66,0
L_n51_bus_base_string_fffffff0072605f5:
.byte 66,67,79,77,32,85,110,107,110,111,119,110,32,101,114,114,111,114,0
L_n51_bus_base_string_fffffff007260608:
.byte 66,67,79,77,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007260613:
.byte 66,67,79,77,32,66,97,100,32,65,114,103,117,109,101,110,116,0
L_n51_bus_base_string_fffffff007260625:
.byte 66,67,79,77,32,66,97,100,32,79,112,116,105,111,110,0
L_n51_bus_base_string_fffffff007260635:
.byte 66,67,79,77,32,78,111,116,32,85,112,0
L_n51_bus_base_string_fffffff007260641:
.byte 66,67,79,77,32,78,111,116,32,68,111,119,110,0
L_n51_bus_base_string_fffffff00726064f:
.byte 66,67,79,77,32,78,111,116,32,65,80,0
L_n51_bus_base_string_fffffff00726065b:
.byte 66,67,79,77,32,78,111,116,32,83,84,65,0
L_n51_bus_base_string_fffffff007260668:
.byte 66,67,79,77,32,66,97,100,32,75,101,121,32,73,110,100,101,120,0
L_n51_bus_base_string_fffffff00726067b:
.byte 66,67,79,77,32,82,97,100,105,111,32,79,102,102,0
L_n51_bus_base_string_fffffff00726068a:
.byte 66,67,79,77,32,78,111,116,32,66,97,110,100,32,76,111,99,107,101,100,0
L_n51_bus_base_string_fffffff00726069f:
.byte 66,67,79,77,32,78,111,32,67,108,111,99,107,0
L_n51_bus_base_string_fffffff0072606ad:
.byte 66,67,79,77,32,66,97,100,32,82,97,116,101,32,83,101,116,0
L_n51_bus_base_string_fffffff0072606bf:
.byte 66,67,79,77,32,66,97,100,32,66,97,110,100,0
L_n51_bus_base_string_fffffff0072606cd:
.byte 66,67,79,77,32,66,117,102,102,101,114,32,84,111,111,32,83,104,111,114,116,0
L_n51_bus_base_string_fffffff0072606e3:
.byte 66,67,79,77,32,66,117,102,102,101,114,32,84,111,111,32,76,111,110,103,0
L_n51_bus_base_string_fffffff0072606f8:
.byte 66,67,79,77,32,66,117,115,121,0
L_n51_bus_base_string_fffffff007260702:
.byte 66,67,79,77,32,78,111,116,32,65,115,115,111,99,105,97,116,101,100,0
L_n51_bus_base_string_fffffff007260716:
.byte 66,67,79,77,32,66,97,100,32,83,83,73,68,32,76,101,110,103,116,104,0
L_n51_bus_base_string_fffffff00726072b:
.byte 66,67,79,77,32,79,117,116,32,111,102,32,82,97,110,103,101,32,67,104,97,110,110,101,108,0
L_n51_bus_base_string_fffffff007260745:
.byte 66,67,79,77,32,66,97,100,32,67,104,97,110,110,101,108,0
L_n51_bus_base_string_fffffff007260756:
.byte 66,67,79,77,32,66,97,100,32,65,100,100,114,101,115,115,0
L_n51_bus_base_string_fffffff007260767:
.byte 66,67,79,77,32,78,111,32,82,101,115,111,117,114,99,101,115,0
L_n51_bus_base_string_fffffff007260779:
.byte 66,67,79,77,32,85,110,115,117,112,112,111,114,116,101,100,0
L_n51_bus_base_string_fffffff00726078a:
.byte 66,67,79,77,32,66,97,100,32,76,101,110,103,116,104,0
L_n51_bus_base_string_fffffff00726079a:
.byte 66,67,79,77,32,78,111,116,32,82,101,97,100,121,0
L_n51_bus_base_string_fffffff0072607a9:
.byte 66,67,79,77,32,78,111,116,32,80,101,114,109,105,116,116,101,100,0
L_n51_bus_base_string_fffffff0072607bc:
.byte 66,67,79,77,32,78,111,32,77,101,109,111,114,121,0
L_n51_bus_base_string_fffffff0072607cb:
.byte 66,67,79,77,32,65,115,115,111,99,105,97,116,101,100,0
L_n51_bus_base_string_fffffff0072607db:
.byte 66,67,79,77,32,78,111,116,32,105,110,32,82,97,110,103,101,0
L_n51_bus_base_string_fffffff0072607ed:
.byte 66,67,79,77,32,78,111,116,32,70,111,117,110,100,0
L_n51_bus_base_string_fffffff0072607fc:
.byte 66,67,77,32,87,77,69,32,78,111,116,32,69,110,97,98,108,101,100,0
L_n51_bus_base_string_fffffff007260810:
.byte 66,67,79,77,32,84,83,80,69,67,32,78,111,116,32,70,111,117,110,100,0
L_n51_bus_base_string_fffffff007260825:
.byte 66,67,79,77,32,65,67,77,32,78,111,116,32,83,117,112,112,111,114,116,101,100,0
L_n51_bus_base_string_fffffff00726083c:
.byte 66,67,79,77,32,78,111,116,32,87,77,69,32,65,115,115,111,99,105,97,116,105,111,110,0
L_n51_bus_base_string_fffffff007260855:
.byte 66,67,79,77,32,83,68,73,79,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007260865:
.byte 66,67,79,77,32,68,111,110,103,108,101,32,68,111,119,110,0
L_n51_bus_base_string_fffffff007260876:
.byte 66,67,79,77,32,86,101,114,115,105,111,110,32,73,110,99,111,114,114,101,99,116,0
L_n51_bus_base_string_fffffff00726088d:
.byte 66,67,79,77,32,84,120,32,70,97,105,108,0
L_n51_bus_base_string_fffffff00726089a:
.byte 66,67,79,77,32,82,120,32,70,97,105,108,0
L_n51_bus_base_string_fffffff0072608a7:
.byte 66,67,79,77,32,78,111,32,68,101,118,105,99,101,0
L_n51_bus_base_string_fffffff0072608b6:
.byte 66,67,79,77,32,78,77,111,100,101,32,68,105,115,97,98,108,101,100,0
L_n51_bus_base_string_fffffff0072608ca:
.byte 66,67,79,77,32,97,99,99,101,115,115,32,116,111,32,110,111,110,114,101,115,105,100,101,110,116,32,111,118,101,114,108,97,121,0
L_n51_bus_base_string_fffffff0072608ed:
.byte 66,67,79,77,32,114,101,106,101,99,116,32,115,99,97,110,32,114,101,113,117,101,115,116,0
L_n51_bus_base_string_fffffff007260906:
.byte 66,67,79,77,32,87,76,67,77,68,32,117,115,97,103,101,32,101,114,114,111,114,0
L_n51_bus_base_string_fffffff00726091d:
.byte 66,67,79,77,32,87,76,67,77,68,32,105,111,99,116,108,32,101,114,114,111,114,0
L_n51_bus_base_string_fffffff007260934:
.byte 66,67,79,77,32,82,87,76,32,115,101,114,105,97,108,32,112,111,114,116,32,101,114,114,111,114,0
L_n51_bus_base_string_fffffff00726094f:
.byte 66,67,79,77,32,68,105,115,97,98,108,101,32,105,110,32,116,104,105,115,32,98,117,105,108,100,0
L_n51_bus_base_string_fffffff00726096a:
.byte 66,67,79,77,32,82,101,112,108,97,121,0
L_n51_bus_base_string_fffffff007260976:
.byte 66,67,79,77,32,73,69,32,110,111,116,32,102,111,117,110,100,0
L_n51_bus_base_string_fffffff007260988:
.byte 66,67,79,77,32,67,111,109,112,108,101,116,101,32,100,97,116,97,32,110,111,116,32,102,111,117,110,100,32,105,110,32,98,117,102,102,101,114,0
L_n51_bus_base_string_fffffff0072609af:
.byte 66,67,77,87,76,65,78,32,67,104,105,112,32,84,114,97,112,0
L_n51_bus_base_string_fffffff0072609c1:
.byte 66,67,77,87,76,65,78,32,67,104,105,112,32,84,114,97,112,32,67,80,85,108,101,115,115,0
L_n51_bus_base_string_fffffff0072609db:
.byte 66,67,77,87,76,65,78,32,67,104,105,112,32,84,114,97,112,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff0072609f4:
.byte 66,67,77,87,76,65,78,32,67,104,105,112,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007260a07:
.byte 66,67,77,87,76,65,78,32,117,67,111,100,101,32,76,111,99,107,117,112,0
L_n51_bus_base_string_fffffff007260a1c:
.byte 66,67,77,87,76,65,78,32,80,83,77,32,87,97,116,99,104,100,111,103,0
L_n51_bus_base_string_fffffff007260a31:
.byte 66,67,77,87,76,65,78,32,70,87,32,112,114,111,118,105,100,101,32,98,97,100,32,97,100,100,114,101,115,115,0
L_n51_bus_base_string_fffffff007260a50:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,68,105,115,99,111,110,110,101,99,116,105,110,103,0
L_n51_bus_base_string_fffffff007260a6a:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,69,110,117,109,101,114,97,116,105,111,110,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff007260a89:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,82,101,99,111,110,110,101,99,116,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff007260aa6:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff007260ab8:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,84,114,97,110,115,97,99,116,105,111,110,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007260ad8:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,73,110,118,97,108,105,100,32,72,101,97,100,101,114,0
L_n51_bus_base_string_fffffff007260af3:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,69,79,70,50,32,86,105,111,108,97,116,105,111,110,0
L_n51_bus_base_string_fffffff007260b0e:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,67,117,109,117,108,97,116,105,118,101,32,84,114,97,110,115,102,101,114,32,69,114,114,111,114,115,0
L_n51_bus_base_string_fffffff007260b35:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,83,116,97,116,101,32,105,115,32,68,111,119,110,0
L_n51_bus_base_string_fffffff007260b4f:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,82,101,97,100,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff007260b67:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,85,110,101,120,112,101,99,116,101,100,32,77,101,115,115,97,103,101,0
L_n51_bus_base_string_fffffff007260b86:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,80,111,119,101,114,32,84,114,97,110,115,105,116,105,111,110,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007260ba9:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,71,101,110,101,114,97,108,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007260bc5:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,67,111,110,116,114,111,108,32,80,105,112,101,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff007260be4:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,77,105,115,115,101,100,32,69,118,101,110,116,0
L_n51_bus_base_string_fffffff007260bfd:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,68,105,100,32,78,111,116,32,82,101,99,101,105,118,101,32,68,83,32,69,120,105,116,32,78,111,116,105,102,105,99,97,116,105,111,110,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007260c34:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,80,114,111,118,105,100,101,114,32,80,111,119,101,114,32,79,102,102,0
L_n51_bus_base_string_fffffff007260c53:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,78,111,116,32,67,84,83,0
L_n51_bus_base_string_fffffff007260c67:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,76,105,110,107,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007260c7e:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,76,105,110,107,32,68,111,119,110,0
L_n51_bus_base_string_fffffff007260c94:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,76,105,110,107,32,68,111,119,110,32,67,97,112,116,117,114,101,100,32,83,111,67,82,65,77,0
L_n51_bus_base_string_fffffff007260cba:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,76,105,110,107,32,68,111,119,110,32,84,114,105,103,103,101,114,105,110,103,32,87,68,82,101,115,101,116,0
L_n51_bus_base_string_fffffff007260ce3:
.byte 66,67,77,87,76,65,78,32,82,105,110,103,32,73,110,100,101,120,32,67,111,114,114,117,112,116,105,111,110,0
L_n51_bus_base_string_fffffff007260d01:
.byte 66,67,77,87,76,65,78,32,65,69,82,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007260d13:
.byte 66,67,77,87,76,65,78,32,80,111,119,101,114,32,84,114,97,110,115,105,116,105,111,110,32,84,111,111,32,83,108,111,119,0
L_n51_bus_base_string_fffffff007260d35:
.byte 66,67,77,87,76,65,78,32,70,97,105,108,101,100,32,116,111,32,67,114,101,97,116,101,32,68,101,98,117,103,32,82,105,110,103,0
L_n51_bus_base_string_fffffff007260d59:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,85,110,101,120,112,101,99,116,101,100,32,80,104,97,115,101,32,66,105,116,0
L_n51_bus_base_string_fffffff007260d7a:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,68,101,101,112,32,83,108,101,101,112,32,80,111,119,101,114,32,79,102,102,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007260da3:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,68,101,101,112,32,83,108,101,101,112,32,67,111,109,109,105,116,32,82,105,110,103,115,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007260dcf:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,67,104,105,112,32,80,111,119,101,114,32,68,111,119,110,0
L_n51_bus_base_string_fffffff007260deb:
.byte 66,67,77,87,76,65,78,32,66,117,115,32,68,101,108,101,116,101,32,70,108,111,119,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007260e0b:
.byte 66,67,77,87,76,65,78,32,65,116,116,97,99,99,104,32,66,117,115,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007260e27:
.byte 66,67,77,87,76,65,78,32,82,105,110,103,32,77,105,115,115,105,110,103,32,73,68,0
L_n51_bus_base_string_fffffff007260e3f:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,78,111,32,82,101,115,112,111,110,115,101,0
L_n51_bus_base_string_fffffff007260e58:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,82,101,115,101,116,0
L_n51_bus_base_string_fffffff007260e6b:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,81,117,105,101,115,99,101,100,0
L_n51_bus_base_string_fffffff007260e81:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,68,105,115,97,98,108,101,100,0
L_n51_bus_base_string_fffffff007260e97:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,80,101,110,100,105,110,103,32,81,117,101,117,101,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff007260eb8:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,79,117,116,98,111,117,110,100,32,81,117,101,117,101,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff007260eda:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,67,111,109,109,97,110,100,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007260ef7:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,67,111,109,109,97,110,100,32,73,68,32,77,105,115,109,97,116,99,104,0
L_n51_bus_base_string_fffffff007260f18:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,84,114,97,110,115,97,99,116,105,111,110,32,73,68,32,77,105,115,109,97,116,99,104,0
L_n51_bus_base_string_fffffff007260f3d:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,83,101,116,32,84,120,32,66,117,102,102,101,114,32,73,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff007260f60:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,71,101,116,32,84,120,32,66,117,102,102,101,114,32,73,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff007260f83:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,83,101,116,32,84,120,32,66,117,102,102,101,114,32,84,111,111,32,66,105,103,0
L_n51_bus_base_string_fffffff007260fa6:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,71,101,116,32,84,120,32,66,117,102,102,101,114,32,84,111,111,32,66,105,103,0
L_n51_bus_base_string_fffffff007260fc9:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,83,101,116,32,82,120,32,66,117,102,102,101,114,32,73,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff007260fec:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,71,101,116,32,82,120,32,66,117,102,102,101,114,32,73,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff00726100f:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,83,101,116,32,82,120,32,66,117,102,102,101,114,32,84,111,111,32,66,105,103,0
L_n51_bus_base_string_fffffff007261032:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,71,101,116,32,82,120,32,66,117,102,102,101,114,32,84,111,111,32,66,105,103,0
L_n51_bus_base_string_fffffff007261055:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,83,101,116,32,82,120,32,69,120,112,101,99,116,101,100,32,73,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff00726107a:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,71,101,116,32,82,120,32,69,120,112,101,99,116,101,100,32,73,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff00726109f:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,67,111,109,109,97,110,100,32,84,121,112,101,32,73,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff0072610c1:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,87,97,116,99,104,100,111,103,0
L_n51_bus_base_string_fffffff0072610d7:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,66,111,111,116,101,100,0
L_n51_bus_base_string_fffffff0072610eb:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,85,115,101,114,32,73,110,100,117,99,101,100,0
L_n51_bus_base_string_fffffff007261105:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,85,115,101,114,32,73,110,100,117,99,101,100,32,87,97,116,99,104,100,111,103,0
L_n51_bus_base_string_fffffff007261128:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,85,115,101,114,32,73,110,100,117,99,101,100,32,68,117,109,112,0
L_n51_bus_base_string_fffffff007261147:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,87,97,116,99,104,100,111,103,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff007261164:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,80,111,119,101,114,32,65,108,101,114,116,0
L_n51_bus_base_string_fffffff00726117d:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,78,101,116,119,111,114,107,105,110,103,32,75,101,114,110,101,108,32,73,110,100,117,99,101,100,0
L_n51_bus_base_string_fffffff0072611a4:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,84,111,111,32,77,97,110,121,32,84,120,83,116,97,116,117,115,0
L_n51_bus_base_string_fffffff0072611c3:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,84,111,111,32,69,97,114,108,121,32,84,120,83,116,97,116,117,115,0
L_n51_bus_base_string_fffffff0072611e3:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,68,105,115,115,97,115,115,111,99,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff007261201:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,77,105,115,115,101,100,32,69,118,101,110,116,0
L_n51_bus_base_string_fffffff00726121b:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,77,105,115,115,101,100,32,109,111,100,117,108,101,45,105,110,115,116,97,110,99,101,0
L_n51_bus_base_string_fffffff00726123f:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,0
L_n51_bus_base_string_fffffff00726125f:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,70,97,105,108,101,100,32,112,97,114,115,105,110,103,32,116,114,97,99,101,32,101,118,101,110,116,0
L_n51_bus_base_string_fffffff007261287:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,65,87,68,76,32,65,115,121,110,99,32,73,111,118,97,114,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff0072612ac:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,67,111,114,101,67,97,112,116,117,114,101,32,67,97,108,108,98,97,99,107,0
L_n51_bus_base_string_fffffff0072612ce:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,87,97,107,101,32,82,101,97,115,111,110,32,85,110,101,120,112,101,99,116,101,100,0
L_n51_bus_base_string_fffffff0072612f2:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,80,111,115,116,32,77,101,115,115,97,103,101,32,70,97,105,108,117,114,101,0
L_n51_bus_base_string_fffffff007261314:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,87,76,0
L_n51_bus_base_string_fffffff007261337:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,120,32,68,77,65,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff007261355:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,120,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff00726136f:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,84,120,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff007261389:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,83,68,73,79,0
L_n51_bus_base_string_fffffff0072613ae:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,85,83,66,0
L_n51_bus_base_string_fffffff0072613d2:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,82,84,69,0
L_n51_bus_base_string_fffffff0072613f6:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,80,67,73,101,0
L_n51_bus_base_string_fffffff00726141b:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,80,67,73,101,32,85,115,101,114,0
L_n51_bus_base_string_fffffff007261445:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,80,67,73,101,32,72,50,68,32,68,77,65,0
L_n51_bus_base_string_fffffff007261472:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,80,67,73,101,32,68,50,72,32,68,77,65,0
L_n51_bus_base_string_fffffff00726149f:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,80,67,73,101,32,73,79,67,84,76,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff0072614d0:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,68,117,109,112,32,80,67,73,101,32,68,51,65,67,75,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff007261501:
.byte 66,67,77,87,76,65,78,32,70,105,114,109,119,97,114,101,32,82,101,113,117,101,115,116,101,100,32,65,115,115,101,114,116,0
L_n51_bus_base_string_fffffff007261523:
.byte 66,67,77,87,76,65,78,32,67,111,114,101,32,70,87,32,80,101,101,114,32,67,97,99,104,105,110,103,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff007261547:
.byte 66,67,77,87,76,65,78,32,83,99,97,110,32,70,97,105,108,117,114,101,0
L_n51_bus_base_string_fffffff00726155c:
.byte 66,67,77,87,76,65,78,32,83,99,97,110,32,67,117,109,117,108,97,116,105,118,101,32,70,97,105,108,117,114,101,0
L_n51_bus_base_string_fffffff00726157c:
.byte 66,67,77,87,76,65,78,32,83,99,97,110,32,82,101,115,117,108,116,32,83,99,97,110,32,83,116,114,117,99,116,117,114,101,32,79,118,101,114,102,108,111,119,0
L_n51_bus_base_string_fffffff0072615a8:
.byte 66,67,77,87,76,65,78,32,83,99,97,110,32,82,101,115,117,108,116,32,66,83,83,32,83,116,114,117,99,116,117,114,101,32,79,118,101,114,102,108,111,119,0
L_n51_bus_base_string_fffffff0072615d3:
.byte 66,67,77,87,76,65,78,32,83,99,97,110,32,82,101,115,117,108,116,32,66,117,102,32,79,118,101,114,102,108,111,119,0
L_n51_bus_base_string_fffffff0072615f4:
.byte 66,67,77,87,76,65,78,32,83,99,97,110,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007261609:
.byte 66,67,77,87,76,65,78,32,65,87,68,76,32,83,99,97,110,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007261623:
.byte 66,67,77,87,76,65,78,32,78,101,116,32,66,101,97,99,111,110,115,32,76,111,115,116,0
L_n51_bus_base_string_fffffff00726163c:
.byte 66,67,77,87,76,65,78,32,78,101,116,32,77,97,120,32,73,110,118,97,108,105,100,32,77,65,67,0
L_n51_bus_base_string_fffffff007261658:
.byte 66,67,77,87,76,65,78,32,78,101,116,32,80,97,99,107,101,116,32,70,105,108,116,101,114,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007261678:
.byte 66,67,77,87,76,65,78,32,78,101,116,32,71,65,83,32,81,117,101,114,121,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007261694:
.byte 66,67,77,87,76,65,78,32,78,101,116,32,73,80,32,65,100,100,114,101,115,115,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff0072616b3:
.byte 66,67,77,87,76,65,78,32,78,101,116,32,73,110,102,114,97,32,73,110,116,101,114,102,97,99,101,32,79,112,101,110,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff0072616dc:
.byte 66,67,77,87,76,65,78,32,78,101,116,32,68,101,97,117,116,104,101,110,116,105,99,97,116,105,111,110,0
L_n51_bus_base_string_fffffff0072616f9:
.byte 66,67,77,87,76,65,78,32,78,101,116,32,82,111,97,109,32,70,97,105,108,117,114,101,0
L_n51_bus_base_string_fffffff007261712:
.byte 66,67,77,87,76,65,78,32,74,111,105,110,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007261727:
.byte 66,67,77,87,76,65,78,32,74,111,105,110,32,83,101,116,32,75,101,121,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff007261743:
.byte 66,67,77,87,76,65,78,32,74,111,105,110,32,65,80,32,77,111,100,101,32,85,110,115,117,112,112,111,114,116,101,100,0
L_n51_bus_base_string_fffffff007261764:
.byte 66,67,77,87,76,65,78,32,74,111,105,110,32,70,87,32,101,118,101,110,116,32,104,97,115,32,119,114,111,110,103,32,66,83,83,73,68,0
L_n51_bus_base_string_fffffff00726178a:
.byte 66,67,77,87,76,65,78,32,74,111,105,110,32,65,115,115,111,99,105,97,116,105,111,110,32,70,97,105,108,117,114,101,0
L_n51_bus_base_string_fffffff0072617ab:
.byte 66,67,77,87,76,65,78,32,74,111,105,110,32,65,117,116,104,101,110,116,105,99,97,116,105,111,110,32,70,97,105,108,117,114,101,0
L_n51_bus_base_string_fffffff0072617cf:
.byte 66,67,77,87,76,65,78,32,68,97,116,97,112,97,116,104,32,84,120,81,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff0072617ea:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,78,111,32,73,79,86,97,114,0
L_n51_bus_base_string_fffffff007261800:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,78,111,32,67,97,108,108,98,97,99,107,0
L_n51_bus_base_string_fffffff007261819:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,73,79,86,97,114,32,84,111,111,32,66,105,103,0
L_n51_bus_base_string_fffffff007261834:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,79,117,116,32,111,102,32,83,121,110,99,0
L_n51_bus_base_string_fffffff00726184d:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,67,111,109,109,97,110,100,32,82,101,115,112,111,110,115,101,32,73,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff007261873:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,67,111,109,109,97,110,100,32,70,97,105,108,101,100,0
L_n51_bus_base_string_fffffff00726188f:
.byte 66,67,77,87,76,65,78,32,67,109,100,114,32,67,111,109,109,97,110,100,115,32,73,115,115,117,101,100,32,82,97,116,101,32,69,120,99,101,101,100,101,100,0
L_n51_bus_base_string_fffffff0072618ba:
.byte 65,99,116,117,97,108,32,70,87,32,116,111,111,32,115,104,111,114,116,0
L_n51_bus_base_string_fffffff0072618ce:
.byte 65,99,116,117,97,108,32,70,87,32,116,111,111,32,108,111,110,103,0
L_n51_bus_base_string_fffffff0072618e1:
.byte 70,87,32,108,101,110,103,116,104,32,99,97,117,115,101,115,32,105,110,116,101,103,101,114,32,111,118,101,114,102,108,111,119,0
L_n51_bus_base_string_fffffff007261903:
.byte 78,86,82,65,77,32,38,32,80,114,111,118,105,115,105,111,110,105,110,103,32,100,97,116,97,32,116,111,111,32,108,111,110,103,0
L_n51_bus_base_string_fffffff007261926:
.byte 82,101,103,117,108,97,116,111,114,121,32,116,97,98,108,101,32,105,115,32,116,111,111,32,98,105,103,0
L_n51_bus_base_string_fffffff007261942:
.byte 82,101,103,117,108,97,116,111,114,121,32,116,97,98,108,101,32,105,115,32,116,111,111,32,115,104,111,114,116,0
L_n51_bus_base_string_fffffff007261960:
.byte 82,101,103,117,108,97,116,111,114,121,32,116,97,98,108,101,32,105,110,118,97,108,105,100,32,102,111,114,109,97,116,0
L_n51_bus_base_string_fffffff007261980:
.byte 78,111,32,112,101,114,102,101,99,116,108,121,32,109,97,116,99,104,101,100,32,78,86,82,65,77,47,70,87,47,82,101,103,84,97,98,108,101,0
L_n51_bus_base_string_fffffff0072619a7:
.byte 84,120,32,67,97,112,32,116,97,98,108,101,32,105,115,32,116,111,111,32,98,105,103,0
L_n51_bus_base_string_fffffff0072619bf:
.byte 84,120,32,67,97,112,32,116,97,98,108,101,32,105,115,32,116,111,111,32,115,109,97,108,108,0
L_n51_bus_base_string_fffffff0072619d9:
.byte 84,120,32,67,97,112,32,116,97,98,108,101,32,105,110,118,97,108,105,100,32,102,111,114,109,97,116,0
L_n51_bus_base_string_fffffff0072619f5:
.byte 67,104,105,112,32,73,110,105,116,32,102,97,105,108,117,114,101,0
L_n51_bus_base_string_fffffff007261a07:
.byte 78,86,82,65,77,32,116,111,111,32,115,104,111,114,116,0
L_n51_bus_base_string_fffffff007261a17:
.byte 77,105,115,115,105,110,103,32,70,105,114,101,119,97,114,101,0
L_n51_bus_base_string_fffffff007261a28:
.byte 77,105,115,115,105,110,103,32,78,86,82,65,77,0
L_n51_bus_base_string_fffffff007261a36:
.byte 77,105,115,115,105,110,103,32,101,120,112,101,99,116,101,100,32,99,108,109,98,0
L_n51_bus_base_string_fffffff007261a4c:
.byte 77,105,115,115,105,110,103,32,115,111,109,101,32,69,120,116,101,110,115,105,111,110,32,105,110,32,73,79,82,101,103,0
L_n51_bus_base_string_fffffff007261a6c:
.byte 102,99,109,95,116,121,112,101,32,105,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff007261a7d:
.byte 101,110,99,45,116,111,112,45,116,121,112,101,32,105,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff007261a92:
.byte 102,102,45,115,105,122,101,32,105,110,118,97,108,105,100,0
L_n51_bus_base_string_fffffff007261aa2:
.byte 105,110,118,97,108,105,100,32,87,83,75,85,0
L_n51_bus_base_string_fffffff007261aaf:
.byte 79,84,80,32,119,114,111,110,103,32,102,111,114,109,97,116,0
L_n51_bus_base_string_fffffff007261ac0:
.byte 73,110,118,97,108,105,100,32,78,111,114,109,97,108,105,122,101,32,78,86,82,65,77,0
L_n51_bus_base_string_fffffff007261ad8:
.byte 73,110,118,97,108,105,100,32,67,104,105,112,32,73,109,97,103,101,32,112,101,114,32,66,117,115,0
L_n51_bus_base_string_fffffff007261af3:
.byte 68,111,119,110,108,111,97,100,32,105,110,32,112,114,111,103,114,101,115,115,0
L_n51_bus_base_string_fffffff007261b08:
.byte 73,79,86,97,114,32,69,114,114,111,114,0
L_n51_bus_base_string_fffffff007261b14:
.byte 66,108,111,98,32,70,111,114,109,97,116,0
L_n51_bus_base_string_fffffff007261b20:
.byte 66,108,111,98,32,72,101,97,100,101,114,32,67,82,67,0
L_n51_bus_base_string_fffffff007261b30:
.byte 66,108,111,98,32,78,111,32,77,101,109,111,114,121,0
L_n51_bus_base_string_fffffff007261b3f:
.byte 66,108,111,98,32,68,97,116,97,32,67,114,99,0
L_n51_bus_base_string_fffffff007261b4d:
.byte 67,76,77,32,66,108,111,98,32,70,111,114,109,97,116,0
L_n51_bus_base_string_fffffff007261b5d:
.byte 67,76,77,32,77,105,115,109,97,116,99,104,0
L_n51_bus_base_string_fffffff007261b6a:
.byte 67,76,77,32,68,97,116,97,32,66,97,100,0
L_n51_bus_base_string_fffffff007261b77:
.byte 84,120,67,97,112,32,66,108,111,98,32,70,111,114,109,97,116,0
L_n51_bus_base_string_fffffff007261b89:
.byte 84,120,67,97,112,32,77,105,115,109,97,116,99,104,0
L_n51_bus_base_string_fffffff007261b98:
.byte 84,120,67,97,112,32,68,97,116,97,32,66,97,100,0
L_n51_bus_base_string_fffffff007261ba7:
.byte 67,97,108,32,78,111,32,84,120,32,67,97,108,0
L_n51_bus_base_string_fffffff007261bb5:
.byte 67,97,108,32,78,111,32,67,104,105,112,32,73,68,0
L_n51_bus_base_string_fffffff007261bc4:
.byte 67,97,108,32,84,120,32,73,110,118,97,108,105,100,32,67,104,105,112,32,73,68,0
L_n51_bus_base_string_fffffff007261bdb:
.byte 67,97,108,32,84,120,32,87,114,111,110,103,32,67,104,105,112,32,73,68,0
L_n51_bus_base_string_fffffff007261bf0:
.byte 67,97,108,32,84,120,32,66,97,100,32,76,101,110,0
L_n51_bus_base_string_fffffff007261bff:
.byte 67,97,108,32,84,120,32,66,97,100,32,86,101,114,0
L_n51_bus_base_string_fffffff007261c0e:
.byte 67,97,108,32,84,120,32,66,97,100,32,67,111,114,101,0
L_n51_bus_base_string_fffffff007261c1e:
.byte 67,97,108,32,84,120,32,67,104,97,110,32,66,97,100,32,76,101,110,0
L_n51_bus_base_string_fffffff007261c32:
.byte 67,97,108,32,84,120,32,80,104,121,32,70,97,105,108,117,114,101,0
L_n51_bus_base_string_fffffff007261c45:
.byte 67,97,108,32,84,120,32,78,111,32,67,104,97,110,0
L_n51_bus_base_string_fffffff007261c54:
.byte 71,101,110,114,97,108,32,68,111,119,110,108,111,97,100,32,102,97,105,108,117,114,101,0
L_n51_bus_base_string_fffffff007261c6c:
.byte 77,83,70,32,97,108,108,32,122,101,114,111,0
L_n51_bus_base_string_fffffff007261c79:
.byte 77,83,70,32,83,78,32,77,105,115,109,97,116,99,104,0
L_n51_bus_base_string_fffffff007261c89:
.byte 78,111,32,83,78,32,102,114,111,109,32,79,84,80,0
L_n51_bus_base_string_fffffff007261c98:
.byte 78,111,32,109,111,100,117,108,101,47,118,101,110,100,111,114,32,105,110,32,79,84,80,0
L_n51_bus_base_string_fffffff007261cb0:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,73,110,118,97,108,105,100,32,70,87,32,67,108,111,99,107,32,73,110,102,111,32,80,97,121,108,111,97,100,0
L_n51_bus_base_string_fffffff007261ce5:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,85,110,101,120,112,101,99,116,101,100,32,84,76,86,32,73,68,0
L_n51_bus_base_string_fffffff007261d0e:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,85,110,101,120,112,101,99,116,101,100,32,84,76,86,32,76,101,110,103,116,104,0
L_n51_bus_base_string_fffffff007261d3b:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,73,110,118,97,108,105,100,32,67,108,111,99,107,32,73,110,102,111,114,109,97,116,105,111,110,0
L_n51_bus_base_string_fffffff007261d6c:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,84,105,109,101,32,83,121,110,99,32,83,101,113,117,101,110,99,101,32,78,117,109,98,101,114,32,77,105,115,109,97,116,99,104,0
L_n51_bus_base_string_fffffff007261da6:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,84,105,109,101,32,83,121,110,99,32,67,108,111,99,107,32,65,99,114,111,110,121,109,32,77,105,115,109,97,116,99,104,0
L_n51_bus_base_string_fffffff007261dde:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,84,105,109,101,32,83,121,110,99,32,70,97,105,108,101,100,32,116,111,32,80,114,111,99,101,115,115,32,84,105,109,101,115,116,97,109,112,115,0
L_n51_bus_base_string_fffffff007261e1c:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,78,111,32,84,105,109,101,115,116,97,109,112,115,0
L_n51_bus_base_string_fffffff007261e41:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,70,87,32,84,105,109,101,115,116,97,109,112,32,77,101,115,115,97,103,101,32,84,105,109,101,111,117,116,0
L_n51_bus_base_string_fffffff007261e75:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,79,117,116,32,111,102,32,84,88,32,73,79,0
L_n51_bus_base_string_fffffff007261e99:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,85,110,101,120,112,101,99,116,101,100,32,84,105,109,101,32,76,105,110,101,32,70,105,108,116,101,114,32,83,116,97,116,101,0
L_n51_bus_base_string_fffffff007261ed2:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,85,110,101,120,112,101,99,116,101,100,32,70,87,32,67,108,111,99,107,32,73,110,102,111,32,70,108,97,103,0
L_n51_bus_base_string_fffffff007261f07:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,70,97,105,108,101,100,32,116,111,32,76,111,99,107,32,67,108,111,99,107,0
L_n51_bus_base_string_fffffff007261f33:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,84,105,109,101,115,116,97,109,112,32,86,97,108,117,101,32,90,101,114,111,0
L_n51_bus_base_string_fffffff007261f5f:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,84,105,109,101,115,116,97,109,112,32,86,97,108,117,101,32,83,116,97,108,108,0
L_n51_bus_base_string_fffffff007261f8c:
.byte 66,67,77,87,76,65,78,32,84,105,109,101,83,121,110,99,69,110,103,105,110,101,32,84,88,32,83,117,99,99,101,115,115,32,73,110,118,97,108,105,100,32,84,105,109,101,115,116,97,109,112,0
