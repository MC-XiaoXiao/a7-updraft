/* Apple Inc. N51 16H88 Commander/Command; native IOEventSource/IOCommand ABI. */
/* Capture packing lives in AppleBCMWLANLegacyCapture.S; this is not a loadable full Core. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff0080714a8
_n51_wifi_core_code_fffffff0080714a8:
// 0xfffffff0080714a8: b #0xfffffff007c6dad4
b __ZN13IOEventSourceD2Ev
.globl _n51_wifi_core_code_fffffff0080714ac
_n51_wifi_core_code_fffffff0080714ac:
// 0xfffffff0080714ac: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff0080714b0
_n51_wifi_core_code_fffffff0080714b0:
// 0xfffffff0080714b0: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff0080714b4
_n51_wifi_core_code_fffffff0080714b4:
// 0xfffffff0080714b4: bl #0xfffffff007c6dad4
bl __ZN13IOEventSourceD2Ev
.globl _n51_wifi_core_code_fffffff0080714b8
_n51_wifi_core_code_fffffff0080714b8:
// 0xfffffff0080714b8: mov w1, #0x118
mov w1, #0x118
.globl _n51_wifi_core_code_fffffff0080714bc
_n51_wifi_core_code_fffffff0080714bc:
// 0xfffffff0080714bc: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff0080714c0
_n51_wifi_core_code_fffffff0080714c0:
// 0xfffffff0080714c0: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_core_code_fffffff0080714c4
_n51_wifi_core_code_fffffff0080714c4:
// 0xfffffff0080714c4: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff0080714c8
_n51_wifi_core_code_fffffff0080714c8:
// 0xfffffff0080714c8: add x0, x0, #0xda8
adrp x0, _n51_wifi_core_data_fffffff0088e4da8@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4da8@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080714cc
_n51_wifi_core_code_fffffff0080714cc:
// 0xfffffff0080714cc: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080714d0
_n51_wifi_core_code_fffffff0080714d0:
// 0xfffffff0080714d0: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080714d4
_n51_wifi_core_code_fffffff0080714d4:
// 0xfffffff0080714d4: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080714d8
_n51_wifi_core_code_fffffff0080714d8:
// 0xfffffff0080714d8: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080714dc
_n51_wifi_core_code_fffffff0080714dc:
// 0xfffffff0080714dc: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080714e0
_n51_wifi_core_code_fffffff0080714e0:
// 0xfffffff0080714e0: bl #0xfffffff0080736b0
bl _n51_wifi_core_code_fffffff0080736b0
.globl _n51_wifi_core_code_fffffff0080714e4
_n51_wifi_core_code_fffffff0080714e4:
// 0xfffffff0080714e4: adrp x8, #0xfffffff0073e5000
nop
.globl _n51_wifi_core_code_fffffff0080714e8
_n51_wifi_core_code_fffffff0080714e8:
// 0xfffffff0080714e8: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080714ec
_n51_wifi_core_code_fffffff0080714ec:
// 0xfffffff0080714ec: ldr x1, [x8, #0x3b8]
adrp x1, __ZN13IOEventSource4freeEv@GOTPAGE
ldr x1, [x1, __ZN13IOEventSource4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080714f0
_n51_wifi_core_code_fffffff0080714f0:
// 0xfffffff0080714f0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080714f4
_n51_wifi_core_code_fffffff0080714f4:
// 0xfffffff0080714f4: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080714f8
_n51_wifi_core_code_fffffff0080714f8:
// 0xfffffff0080714f8: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080714fc
_n51_wifi_core_code_fffffff0080714fc:
// 0xfffffff0080714fc: br x1
br x1
.globl _n51_wifi_core_code_fffffff008071500
_n51_wifi_core_code_fffffff008071500:
// 0xfffffff008071500: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008071504
_n51_wifi_core_code_fffffff008071504:
// 0xfffffff008071504: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071508
_n51_wifi_core_code_fffffff008071508:
// 0xfffffff008071508: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00807150c
_n51_wifi_core_code_fffffff00807150c:
// 0xfffffff00807150c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008071510
_n51_wifi_core_code_fffffff008071510:
// 0xfffffff008071510: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008071514
_n51_wifi_core_code_fffffff008071514:
// 0xfffffff008071514: ldr x8, [x8, #0xb8]
ldr x8, [x8, #192]
.globl _n51_wifi_core_code_fffffff008071518
_n51_wifi_core_code_fffffff008071518:
// 0xfffffff008071518: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00807151c
_n51_wifi_core_code_fffffff00807151c:
// 0xfffffff00807151c: cbz w0, #0xfffffff008071534
cbz w0, _n51_wifi_core_code_fffffff008071534
.globl _n51_wifi_core_code_fffffff008071520
_n51_wifi_core_code_fffffff008071520:
// 0xfffffff008071520: ldr x8, [x19, #0x70]
ldr x8, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008071524
_n51_wifi_core_code_fffffff008071524:
// 0xfffffff008071524: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008071528
_n51_wifi_core_code_fffffff008071528:
// 0xfffffff008071528: cbz w8, #0xfffffff008071534
cbz w8, _n51_wifi_core_code_fffffff008071534
.globl _n51_wifi_core_code_fffffff00807152c
_n51_wifi_core_code_fffffff00807152c:
// 0xfffffff00807152c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071530
_n51_wifi_core_code_fffffff008071530:
// 0xfffffff008071530: bl #0xfffffff008073670
bl _n51_wifi_core_code_fffffff008073670
.globl _n51_wifi_core_code_fffffff008071534
_n51_wifi_core_code_fffffff008071534:
// 0xfffffff008071534: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008071538
_n51_wifi_core_code_fffffff008071538:
// 0xfffffff008071538: ldr x8, [x8, #0xb8]
ldr x8, [x8, #192]
.globl _n51_wifi_core_code_fffffff00807153c
_n51_wifi_core_code_fffffff00807153c:
// 0xfffffff00807153c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071540
_n51_wifi_core_code_fffffff008071540:
// 0xfffffff008071540: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008071544
_n51_wifi_core_code_fffffff008071544:
// 0xfffffff008071544: cbz w0, #0xfffffff008071560
cbz w0, _n51_wifi_core_code_fffffff008071560
.globl _n51_wifi_core_code_fffffff008071548
_n51_wifi_core_code_fffffff008071548:
// 0xfffffff008071548: ldr x8, [x19, #0x88]
ldr x8, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff00807154c
_n51_wifi_core_code_fffffff00807154c:
// 0xfffffff00807154c: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008071550
_n51_wifi_core_code_fffffff008071550:
// 0xfffffff008071550: cbz w8, #0xfffffff008071560
cbz w8, _n51_wifi_core_code_fffffff008071560
.globl _n51_wifi_core_code_fffffff008071554
_n51_wifi_core_code_fffffff008071554:
// 0xfffffff008071554: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008071558
_n51_wifi_core_code_fffffff008071558:
// 0xfffffff008071558: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00807155c
_n51_wifi_core_code_fffffff00807155c:
// 0xfffffff00807155c: bl #0xfffffff008072708
bl _n51_wifi_core_code_fffffff008072708
.globl _n51_wifi_core_code_fffffff008071560
_n51_wifi_core_code_fffffff008071560:
// 0xfffffff008071560: ldr x8, [x19, #0x88]
ldr x8, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008071564
_n51_wifi_core_code_fffffff008071564:
// 0xfffffff008071564: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008071568
_n51_wifi_core_code_fffffff008071568:
// 0xfffffff008071568: cbz w8, #0xfffffff00807157c
cbz w8, _n51_wifi_core_code_fffffff00807157c
.globl _n51_wifi_core_code_fffffff00807156c
_n51_wifi_core_code_fffffff00807156c:
// 0xfffffff00807156c: ldrb w8, [x19, #0xf5]
ldrb w8, [x19, #0xf5]
.globl _n51_wifi_core_code_fffffff008071570
_n51_wifi_core_code_fffffff008071570:
// 0xfffffff008071570: cmp w8, #0
cmp w8, #0
.globl _n51_wifi_core_code_fffffff008071574
_n51_wifi_core_code_fffffff008071574:
// 0xfffffff008071574: cset w0, eq
cset w0, eq
.globl _n51_wifi_core_code_fffffff008071578
_n51_wifi_core_code_fffffff008071578:
// 0xfffffff008071578: b #0xfffffff008071580
b _n51_wifi_core_code_fffffff008071580
.globl _n51_wifi_core_code_fffffff00807157c
_n51_wifi_core_code_fffffff00807157c:
// 0xfffffff00807157c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008071580
_n51_wifi_core_code_fffffff008071580:
// 0xfffffff008071580: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071584
_n51_wifi_core_code_fffffff008071584:
// 0xfffffff008071584: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008071588
_n51_wifi_core_code_fffffff008071588:
// 0xfffffff008071588: ret 
ret 
.globl _n51_wifi_core_code_fffffff00807158c
_n51_wifi_core_code_fffffff00807158c:
// 0xfffffff00807158c: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff008071590
_n51_wifi_core_code_fffffff008071590:
// 0xfffffff008071590: stp x22, x21, [sp, #0x30]
stp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008071594
_n51_wifi_core_code_fffffff008071594:
// 0xfffffff008071594: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008071598
_n51_wifi_core_code_fffffff008071598:
// 0xfffffff008071598: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00807159c
_n51_wifi_core_code_fffffff00807159c:
// 0xfffffff00807159c: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff0080715a0
_n51_wifi_core_code_fffffff0080715a0:
// 0xfffffff0080715a0: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff0080715a4
_n51_wifi_core_code_fffffff0080715a4:
// 0xfffffff0080715a4: mov x21, x2
mov x21, x2
.globl _n51_wifi_core_code_fffffff0080715a8
_n51_wifi_core_code_fffffff0080715a8:
// 0xfffffff0080715a8: mov x22, x1
mov x22, x1
.globl _n51_wifi_core_code_fffffff0080715ac
_n51_wifi_core_code_fffffff0080715ac:
// 0xfffffff0080715ac: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080715b0
_n51_wifi_core_code_fffffff0080715b0:
// 0xfffffff0080715b0: adrp x8, #0xfffffff0073e5000
nop
.globl _n51_wifi_core_code_fffffff0080715b4
_n51_wifi_core_code_fffffff0080715b4:
// 0xfffffff0080715b4: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080715b8
_n51_wifi_core_code_fffffff0080715b8:
// 0xfffffff0080715b8: ldr x8, [x8, #0x3c0]
adrp x8, __ZN13IOEventSource4initEP8OSObjectPFvS1_zE@GOTPAGE
ldr x8, [x8, __ZN13IOEventSource4initEP8OSObjectPFvS1_zE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080715bc
_n51_wifi_core_code_fffffff0080715bc:
// 0xfffffff0080715bc: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff0080715c0
_n51_wifi_core_code_fffffff0080715c0:
// 0xfffffff0080715c0: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff0080715c4
_n51_wifi_core_code_fffffff0080715c4:
// 0xfffffff0080715c4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080715c8
_n51_wifi_core_code_fffffff0080715c8:
// 0xfffffff0080715c8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff0080715cc
_n51_wifi_core_code_fffffff0080715cc:
// 0xfffffff0080715cc: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080715d0
_n51_wifi_core_code_fffffff0080715d0:
// 0xfffffff0080715d0: cbz x22, #0xfffffff008071854
cbz x22, _n51_wifi_core_code_fffffff008071854
.globl _n51_wifi_core_code_fffffff0080715d4
_n51_wifi_core_code_fffffff0080715d4:
// 0xfffffff0080715d4: cbz w8, #0xfffffff008071854
cbz w8, _n51_wifi_core_code_fffffff008071854
.globl _n51_wifi_core_code_fffffff0080715d8
_n51_wifi_core_code_fffffff0080715d8:
// 0xfffffff0080715d8: str x22, [x19, #0xc0]
str x22, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff0080715dc
_n51_wifi_core_code_fffffff0080715dc:
// 0xfffffff0080715dc: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff0080715e0
_n51_wifi_core_code_fffffff0080715e0:
// 0xfffffff0080715e0: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff0080715e4
_n51_wifi_core_code_fffffff0080715e4:
// 0xfffffff0080715e4: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080715e8
_n51_wifi_core_code_fffffff0080715e8:
// 0xfffffff0080715e8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080715ec
_n51_wifi_core_code_fffffff0080715ec:
// 0xfffffff0080715ec: str x0, [x19, #0xd0]
str x0, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff0080715f0
_n51_wifi_core_code_fffffff0080715f0:
// 0xfffffff0080715f0: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff0080715f4
_n51_wifi_core_code_fffffff0080715f4:
// 0xfffffff0080715f4: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff0080715f8
_n51_wifi_core_code_fffffff0080715f8:
// 0xfffffff0080715f8: bl #0xfffffff007c706f0
bl __ZN13IOCommandGate11commandGateEP8OSObjectPFiS1_PvS2_S2_S2_E
.globl _n51_wifi_core_code_fffffff0080715fc
_n51_wifi_core_code_fffffff0080715fc:
// 0xfffffff0080715fc: str x0, [x19, #0xc8]
str x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff008071600
_n51_wifi_core_code_fffffff008071600:
// 0xfffffff008071600: cbz x0, #0xfffffff008071854
cbz x0, _n51_wifi_core_code_fffffff008071854
.globl _n51_wifi_core_code_fffffff008071604
_n51_wifi_core_code_fffffff008071604:
// 0xfffffff008071604: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008071608
_n51_wifi_core_code_fffffff008071608:
// 0xfffffff008071608: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff00807160c
_n51_wifi_core_code_fffffff00807160c:
// 0xfffffff00807160c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008071610
_n51_wifi_core_code_fffffff008071610:
// 0xfffffff008071610: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff008071614
_n51_wifi_core_code_fffffff008071614:
// 0xfffffff008071614: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008071618
_n51_wifi_core_code_fffffff008071618:
// 0xfffffff008071618: ldr x0, [x22, #0x1db0]
ldr x0, [x22, #7632]
.globl _n51_wifi_core_code_fffffff00807161c
_n51_wifi_core_code_fffffff00807161c:
// 0xfffffff00807161c: str x0, [x19, #0xe0]
str x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008071620
_n51_wifi_core_code_fffffff008071620:
// 0xfffffff008071620: cbz x0, #0xfffffff008071824
cbz x0, _n51_wifi_core_code_fffffff008071824
.globl _n51_wifi_core_code_fffffff008071624
_n51_wifi_core_code_fffffff008071624:
// 0xfffffff008071624: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008071628
_n51_wifi_core_code_fffffff008071628:
// 0xfffffff008071628: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00807162c
_n51_wifi_core_code_fffffff00807162c:
// 0xfffffff00807162c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008071630
_n51_wifi_core_code_fffffff008071630:
// 0xfffffff008071630: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071634
_n51_wifi_core_code_fffffff008071634:
// 0xfffffff008071634: bl #0xfffffff0080718f0
bl _n51_wifi_core_code_fffffff0080718f0
.globl _n51_wifi_core_code_fffffff008071638
_n51_wifi_core_code_fffffff008071638:
// 0xfffffff008071638: adr x1, #0xfffffff008071a14
adrp x1, _n51_wifi_core_code_fffffff008071a14@PAGE
add x1, x1, _n51_wifi_core_code_fffffff008071a14@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807163c
_n51_wifi_core_code_fffffff00807163c:
// 0xfffffff00807163c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008071640
_n51_wifi_core_code_fffffff008071640:
// 0xfffffff008071640: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071644
_n51_wifi_core_code_fffffff008071644:
// 0xfffffff008071644: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff008071648
_n51_wifi_core_code_fffffff008071648:
// 0xfffffff008071648: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00807164c
_n51_wifi_core_code_fffffff00807164c:
// 0xfffffff00807164c: str x0, [x19, #0x90]
str x0, [x19, #0x90]
.globl _n51_wifi_core_code_fffffff008071650
_n51_wifi_core_code_fffffff008071650:
// 0xfffffff008071650: cbz x0, #0xfffffff008071854
cbz x0, _n51_wifi_core_code_fffffff008071854
.globl _n51_wifi_core_code_fffffff008071654
_n51_wifi_core_code_fffffff008071654:
// 0xfffffff008071654: adr x1, #0xfffffff008071a78
adrp x1, _n51_wifi_core_code_fffffff008071a78@PAGE
add x1, x1, _n51_wifi_core_code_fffffff008071a78@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071658
_n51_wifi_core_code_fffffff008071658:
// 0xfffffff008071658: nop 
nop 
.globl _n51_wifi_core_code_fffffff00807165c
_n51_wifi_core_code_fffffff00807165c:
// 0xfffffff00807165c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071660
_n51_wifi_core_code_fffffff008071660:
// 0xfffffff008071660: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff008071664
_n51_wifi_core_code_fffffff008071664:
// 0xfffffff008071664: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff008071668
_n51_wifi_core_code_fffffff008071668:
// 0xfffffff008071668: str x0, [x19, #0x98]
str x0, [x19, #0x98]
.globl _n51_wifi_core_code_fffffff00807166c
_n51_wifi_core_code_fffffff00807166c:
// 0xfffffff00807166c: cbz x0, #0xfffffff008071854
cbz x0, _n51_wifi_core_code_fffffff008071854
.globl _n51_wifi_core_code_fffffff008071670
_n51_wifi_core_code_fffffff008071670:
// 0xfffffff008071670: str x21, [x19, #0xd8]
str x21, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008071674
_n51_wifi_core_code_fffffff008071674:
// 0xfffffff008071674: cbz x21, #0xfffffff008071868
cbz x21, _n51_wifi_core_code_fffffff008071868
.globl _n51_wifi_core_code_fffffff008071678
_n51_wifi_core_code_fffffff008071678:
// 0xfffffff008071678: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff00807167c
_n51_wifi_core_code_fffffff00807167c:
// 0xfffffff00807167c: ldr x8, [x8, #0x20]
ldr x8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008071680
_n51_wifi_core_code_fffffff008071680:
// 0xfffffff008071680: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008071684
_n51_wifi_core_code_fffffff008071684:
// 0xfffffff008071684: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008071688
_n51_wifi_core_code_fffffff008071688:
// 0xfffffff008071688: adr x1, #0xfffffff008071ac0
adrp x1, _n51_wifi_core_code_fffffff008071ac0@PAGE
add x1, x1, _n51_wifi_core_code_fffffff008071ac0@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807168c
_n51_wifi_core_code_fffffff00807168c:
// 0xfffffff00807168c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008071690
_n51_wifi_core_code_fffffff008071690:
// 0xfffffff008071690: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071694
_n51_wifi_core_code_fffffff008071694:
// 0xfffffff008071694: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff008071698
_n51_wifi_core_code_fffffff008071698:
// 0xfffffff008071698: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff00807169c
_n51_wifi_core_code_fffffff00807169c:
// 0xfffffff00807169c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff0080716a0
_n51_wifi_core_code_fffffff0080716a0:
// 0xfffffff0080716a0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080716a4
_n51_wifi_core_code_fffffff0080716a4:
// 0xfffffff0080716a4: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff0080716a8
_n51_wifi_core_code_fffffff0080716a8:
// 0xfffffff0080716a8: str x0, [x19, #0xe8]
str x0, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff0080716ac
_n51_wifi_core_code_fffffff0080716ac:
// 0xfffffff0080716ac: strb wzr, [x19, #0xf0]
strb wzr, [x19, #0xf0]
.globl _n51_wifi_core_code_fffffff0080716b0
_n51_wifi_core_code_fffffff0080716b0:
// 0xfffffff0080716b0: cbz x0, #0xfffffff008071898
cbz x0, _n51_wifi_core_code_fffffff008071898
.globl _n51_wifi_core_code_fffffff0080716b4
_n51_wifi_core_code_fffffff0080716b4:
// 0xfffffff0080716b4: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff0080716b8
_n51_wifi_core_code_fffffff0080716b8:
// 0xfffffff0080716b8: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff0080716bc
_n51_wifi_core_code_fffffff0080716bc:
// 0xfffffff0080716bc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080716c0
_n51_wifi_core_code_fffffff0080716c0:
// 0xfffffff0080716c0: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff0080716c4
_n51_wifi_core_code_fffffff0080716c4:
// 0xfffffff0080716c4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080716c8
_n51_wifi_core_code_fffffff0080716c8:
// 0xfffffff0080716c8: adr x1, #0xfffffff008071fcc
adrp x1, _n51_wifi_core_code_fffffff008071fcc@PAGE
add x1, x1, _n51_wifi_core_code_fffffff008071fcc@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080716cc
_n51_wifi_core_code_fffffff0080716cc:
// 0xfffffff0080716cc: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080716d0
_n51_wifi_core_code_fffffff0080716d0:
// 0xfffffff0080716d0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080716d4
_n51_wifi_core_code_fffffff0080716d4:
// 0xfffffff0080716d4: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff0080716d8
_n51_wifi_core_code_fffffff0080716d8:
// 0xfffffff0080716d8: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff0080716dc
_n51_wifi_core_code_fffffff0080716dc:
// 0xfffffff0080716dc: str x0, [x19, #0x58]
str x0, [x19, #0x58]
.globl _n51_wifi_core_code_fffffff0080716e0
_n51_wifi_core_code_fffffff0080716e0:
// 0xfffffff0080716e0: adr x1, #0xfffffff008071ffc
adrp x1, _n51_wifi_core_code_fffffff008071ffc@PAGE
add x1, x1, _n51_wifi_core_code_fffffff008071ffc@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080716e4
_n51_wifi_core_code_fffffff0080716e4:
// 0xfffffff0080716e4: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080716e8
_n51_wifi_core_code_fffffff0080716e8:
// 0xfffffff0080716e8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080716ec
_n51_wifi_core_code_fffffff0080716ec:
// 0xfffffff0080716ec: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff0080716f0
_n51_wifi_core_code_fffffff0080716f0:
// 0xfffffff0080716f0: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff0080716f4
_n51_wifi_core_code_fffffff0080716f4:
// 0xfffffff0080716f4: mov x21, #0
mov x21, #0
.globl _n51_wifi_core_code_fffffff0080716f8
_n51_wifi_core_code_fffffff0080716f8:
// 0xfffffff0080716f8: str x0, [x19, #0x60]
str x0, [x19, #0x60]
.globl _n51_wifi_core_code_fffffff0080716fc
_n51_wifi_core_code_fffffff0080716fc:
// 0xfffffff0080716fc: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff008071700
_n51_wifi_core_code_fffffff008071700:
// 0xfffffff008071700: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008071704
_n51_wifi_core_code_fffffff008071704:
// 0xfffffff008071704: bl #0xfffffff008053000
bl _n51_wifi_core_code_fffffff008053000
.globl _n51_wifi_core_code_fffffff008071708
_n51_wifi_core_code_fffffff008071708:
// 0xfffffff008071708: add x8, x19, x21, lsl #3
add x8, x19, x21, lsl #3
.globl _n51_wifi_core_code_fffffff00807170c
_n51_wifi_core_code_fffffff00807170c:
// 0xfffffff00807170c: str x0, [x8, #0x68]
str x0, [x8, #0x68]
.globl _n51_wifi_core_code_fffffff008071710
_n51_wifi_core_code_fffffff008071710:
// 0xfffffff008071710: cbz x0, #0xfffffff008071854
cbz x0, _n51_wifi_core_code_fffffff008071854
.globl _n51_wifi_core_code_fffffff008071714
_n51_wifi_core_code_fffffff008071714:
// 0xfffffff008071714: add x21, x21, #1
add x21, x21, #1
.globl _n51_wifi_core_code_fffffff008071718
_n51_wifi_core_code_fffffff008071718:
// 0xfffffff008071718: cmp x21, #4
cmp x21, #4
.globl _n51_wifi_core_code_fffffff00807171c
_n51_wifi_core_code_fffffff00807171c:
// 0xfffffff00807171c: b.ls #0xfffffff0080716fc
b.ls _n51_wifi_core_code_fffffff0080716fc
.globl _n51_wifi_core_code_fffffff008071720
_n51_wifi_core_code_fffffff008071720:
// 0xfffffff008071720: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008071724
_n51_wifi_core_code_fffffff008071724:
// 0xfffffff008071724: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008071728
_n51_wifi_core_code_fffffff008071728:
// 0xfffffff008071728: ldr x8, [x8, #0x5d0]
ldr x8, [x8, #1496]
.globl _n51_wifi_core_code_fffffff00807172c
_n51_wifi_core_code_fffffff00807172c:
// 0xfffffff00807172c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008071730
_n51_wifi_core_code_fffffff008071730:
// 0xfffffff008071730: str w0, [x19, #0xa8]
str w0, [x19, #0xa8]
.globl _n51_wifi_core_code_fffffff008071734
_n51_wifi_core_code_fffffff008071734:
// 0xfffffff008071734: cbz w20, #0xfffffff00807177c
cbz w20, _n51_wifi_core_code_fffffff00807177c
.globl _n51_wifi_core_code_fffffff008071738
_n51_wifi_core_code_fffffff008071738:
// 0xfffffff008071738: mov w22, #0
mov w22, #0
.globl _n51_wifi_core_code_fffffff00807173c
_n51_wifi_core_code_fffffff00807173c:
// 0xfffffff00807173c: ldr x21, [x19, #0xd8]
ldr x21, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008071740
_n51_wifi_core_code_fffffff008071740:
// 0xfffffff008071740: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008071744
_n51_wifi_core_code_fffffff008071744:
// 0xfffffff008071744: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff008071748
_n51_wifi_core_code_fffffff008071748:
// 0xfffffff008071748: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00807174c
_n51_wifi_core_code_fffffff00807174c:
// 0xfffffff00807174c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008071750
_n51_wifi_core_code_fffffff008071750:
// 0xfffffff008071750: sub x1, x0, #0x10
sub x1, x0, #0x10
.globl _n51_wifi_core_code_fffffff008071754
_n51_wifi_core_code_fffffff008071754:
// 0xfffffff008071754: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008071758
_n51_wifi_core_code_fffffff008071758:
// 0xfffffff008071758: bl #0xfffffff00807202c
bl _n51_wifi_core_code_fffffff00807202c
.globl _n51_wifi_core_code_fffffff00807175c
_n51_wifi_core_code_fffffff00807175c:
// 0xfffffff00807175c: cbz x0, #0xfffffff008071854
cbz x0, _n51_wifi_core_code_fffffff008071854
.globl _n51_wifi_core_code_fffffff008071760
_n51_wifi_core_code_fffffff008071760:
// 0xfffffff008071760: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff008071764
_n51_wifi_core_code_fffffff008071764:
// 0xfffffff008071764: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008071768
_n51_wifi_core_code_fffffff008071768:
// 0xfffffff008071768: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00807176c
_n51_wifi_core_code_fffffff00807176c:
// 0xfffffff00807176c: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff008071770
_n51_wifi_core_code_fffffff008071770:
// 0xfffffff008071770: add w22, w22, #1
add w22, w22, #1
.globl _n51_wifi_core_code_fffffff008071774
_n51_wifi_core_code_fffffff008071774:
// 0xfffffff008071774: cmp w22, w20
cmp w22, w20
.globl _n51_wifi_core_code_fffffff008071778
_n51_wifi_core_code_fffffff008071778:
// 0xfffffff008071778: b.lo #0xfffffff00807173c
b.lo _n51_wifi_core_code_fffffff00807173c
.globl _n51_wifi_core_code_fffffff00807177c
_n51_wifi_core_code_fffffff00807177c:
// 0xfffffff00807177c: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008071780
_n51_wifi_core_code_fffffff008071780:
// 0xfffffff008071780: ldr d0, [x8, #0xe88]
adrp x8, L_n51_commander_const_fffffff007043e88@PAGE
add x8, x8, L_n51_commander_const_fffffff007043e88@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff008071784
_n51_wifi_core_code_fffffff008071784:
// 0xfffffff008071784: mov x20, x19
mov x20, x19
.globl _n51_wifi_core_code_fffffff008071788
_n51_wifi_core_code_fffffff008071788:
// 0xfffffff008071788: str d0, [x20, #0xb4]!
str d0, [x20, #0xb4]!
.globl _n51_wifi_core_code_fffffff00807178c
_n51_wifi_core_code_fffffff00807178c:
// 0xfffffff00807178c: adrp x0, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071790
_n51_wifi_core_code_fffffff008071790:
// 0xfffffff008071790: add x0, x0, #0x932
adrp x0, L_n51_commander_string_fffffff00725e932@PAGE
add x0, x0, L_n51_commander_string_fffffff00725e932@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071794
_n51_wifi_core_code_fffffff008071794:
// 0xfffffff008071794: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff008071798
_n51_wifi_core_code_fffffff008071798:
// 0xfffffff008071798: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00807179c
_n51_wifi_core_code_fffffff00807179c:
// 0xfffffff00807179c: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff0080717a0
_n51_wifi_core_code_fffffff0080717a0:
// 0xfffffff0080717a0: cbz w0, #0xfffffff0080717c4
cbz w0, _n51_wifi_core_code_fffffff0080717c4
.globl _n51_wifi_core_code_fffffff0080717a4
_n51_wifi_core_code_fffffff0080717a4:
// 0xfffffff0080717a4: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff0080717a8
_n51_wifi_core_code_fffffff0080717a8:
// 0xfffffff0080717a8: cbz w8, #0xfffffff0080717c4
cbz w8, _n51_wifi_core_code_fffffff0080717c4
.globl _n51_wifi_core_code_fffffff0080717ac
_n51_wifi_core_code_fffffff0080717ac:
// 0xfffffff0080717ac: str w8, [x19, #0xb8]
str w8, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff0080717b0
_n51_wifi_core_code_fffffff0080717b0:
// 0xfffffff0080717b0: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080717b4
_n51_wifi_core_code_fffffff0080717b4:
// 0xfffffff0080717b4: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080717b8
_n51_wifi_core_code_fffffff0080717b8:
// 0xfffffff0080717b8: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff0080717bc
_n51_wifi_core_code_fffffff0080717bc:
// 0xfffffff0080717bc: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff0080717c0
_n51_wifi_core_code_fffffff0080717c0:
// 0xfffffff0080717c0: b.ge #0xfffffff0080718cc
b.ge _n51_wifi_core_code_fffffff0080718cc
.globl _n51_wifi_core_code_fffffff0080717c4
_n51_wifi_core_code_fffffff0080717c4:
// 0xfffffff0080717c4: stur wzr, [x29, #-0x24]
stur wzr, [x29, #-0x24]
.globl _n51_wifi_core_code_fffffff0080717c8
_n51_wifi_core_code_fffffff0080717c8:
// 0xfffffff0080717c8: strb wzr, [x19, #0xbc]
strb wzr, [x19, #0xbc]
.globl _n51_wifi_core_code_fffffff0080717cc
_n51_wifi_core_code_fffffff0080717cc:
// 0xfffffff0080717cc: adrp x0, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080717d0
_n51_wifi_core_code_fffffff0080717d0:
// 0xfffffff0080717d0: add x0, x0, #0x98b
adrp x0, L_n51_commander_string_fffffff00725e98b@PAGE
add x0, x0, L_n51_commander_string_fffffff00725e98b@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080717d4
_n51_wifi_core_code_fffffff0080717d4:
// 0xfffffff0080717d4: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff0080717d8
_n51_wifi_core_code_fffffff0080717d8:
// 0xfffffff0080717d8: sub x1, x29, #0x24
sub x1, x29, #0x24
.globl _n51_wifi_core_code_fffffff0080717dc
_n51_wifi_core_code_fffffff0080717dc:
// 0xfffffff0080717dc: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff0080717e0
_n51_wifi_core_code_fffffff0080717e0:
// 0xfffffff0080717e0: cbz w0, #0xfffffff0080717f4
cbz w0, _n51_wifi_core_code_fffffff0080717f4
.globl _n51_wifi_core_code_fffffff0080717e4
_n51_wifi_core_code_fffffff0080717e4:
// 0xfffffff0080717e4: ldur w8, [x29, #-0x24]
ldur w8, [x29, #-0x24]
.globl _n51_wifi_core_code_fffffff0080717e8
_n51_wifi_core_code_fffffff0080717e8:
// 0xfffffff0080717e8: cbz w8, #0xfffffff0080717f4
cbz w8, _n51_wifi_core_code_fffffff0080717f4
.globl _n51_wifi_core_code_fffffff0080717ec
_n51_wifi_core_code_fffffff0080717ec:
// 0xfffffff0080717ec: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff0080717f0
_n51_wifi_core_code_fffffff0080717f0:
// 0xfffffff0080717f0: strb w8, [x19, #0xbc]
strb w8, [x19, #0xbc]
.globl _n51_wifi_core_code_fffffff0080717f4
_n51_wifi_core_code_fffffff0080717f4:
// 0xfffffff0080717f4: mov w8, #5
mov w8, #5
.globl _n51_wifi_core_code_fffffff0080717f8
_n51_wifi_core_code_fffffff0080717f8:
// 0xfffffff0080717f8: str w8, [x19, #0xf8]!
str w8, [x19, #0xf8]!
.globl _n51_wifi_core_code_fffffff0080717fc
_n51_wifi_core_code_fffffff0080717fc:
// 0xfffffff0080717fc: adrp x0, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071800
_n51_wifi_core_code_fffffff008071800:
// 0xfffffff008071800: add x0, x0, #0x99e
adrp x0, L_n51_commander_string_fffffff00725e99e@PAGE
add x0, x0, L_n51_commander_string_fffffff00725e99e@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071804
_n51_wifi_core_code_fffffff008071804:
// 0xfffffff008071804: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff008071808
_n51_wifi_core_code_fffffff008071808:
// 0xfffffff008071808: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00807180c
_n51_wifi_core_code_fffffff00807180c:
// 0xfffffff00807180c: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff008071810
_n51_wifi_core_code_fffffff008071810:
// 0xfffffff008071810: stur wzr, [x19, #-0x58]
stur wzr, [x19, #-0x58]
.globl _n51_wifi_core_code_fffffff008071814
_n51_wifi_core_code_fffffff008071814:
// 0xfffffff008071814: stur wzr, [x19, #-0x4c]
stur wzr, [x19, #-0x4c]
.globl _n51_wifi_core_code_fffffff008071818
_n51_wifi_core_code_fffffff008071818:
// 0xfffffff008071818: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00807181c
_n51_wifi_core_code_fffffff00807181c:
// 0xfffffff00807181c: sturb wzr, [x19, #-4]
sturb wzr, [x19, #-4]
.globl _n51_wifi_core_code_fffffff008071820
_n51_wifi_core_code_fffffff008071820:
// 0xfffffff008071820: b #0xfffffff008071854
b _n51_wifi_core_code_fffffff008071854
.globl _n51_wifi_core_code_fffffff008071824
_n51_wifi_core_code_fffffff008071824:
// 0xfffffff008071824: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008071828
_n51_wifi_core_code_fffffff008071828:
// 0xfffffff008071828: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff00807182c
_n51_wifi_core_code_fffffff00807182c:
// 0xfffffff00807182c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071830
_n51_wifi_core_code_fffffff008071830:
// 0xfffffff008071830: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008071834
_n51_wifi_core_code_fffffff008071834:
// 0xfffffff008071834: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff008071838
_n51_wifi_core_code_fffffff008071838:
// 0xfffffff008071838: adrp x8, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff00807183c
_n51_wifi_core_code_fffffff00807183c:
// 0xfffffff00807183c: add x8, x8, #0x8d4
adrp x8, L_n51_commander_string_fffffff00725e8d4@PAGE
add x8, x8, L_n51_commander_string_fffffff00725e8d4@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071840
_n51_wifi_core_code_fffffff008071840:
// 0xfffffff008071840: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff008071844
_n51_wifi_core_code_fffffff008071844:
// 0xfffffff008071844: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008071848
_n51_wifi_core_code_fffffff008071848:
// 0xfffffff008071848: add x0, x0, #0xa50
adrp x0, L_n51_commander_string_fffffff00725fa50@PAGE
add x0, x0, L_n51_commander_string_fffffff00725fa50@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807184c
_n51_wifi_core_code_fffffff00807184c:
// 0xfffffff00807184c: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff008071850
_n51_wifi_core_code_fffffff008071850:
// 0xfffffff008071850: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008071854
_n51_wifi_core_code_fffffff008071854:
// 0xfffffff008071854: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008071858
_n51_wifi_core_code_fffffff008071858:
// 0xfffffff008071858: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00807185c
_n51_wifi_core_code_fffffff00807185c:
// 0xfffffff00807185c: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008071860
_n51_wifi_core_code_fffffff008071860:
// 0xfffffff008071860: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff008071864
_n51_wifi_core_code_fffffff008071864:
// 0xfffffff008071864: ret 
ret 
.globl _n51_wifi_core_code_fffffff008071868
_n51_wifi_core_code_fffffff008071868:
// 0xfffffff008071868: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff00807186c
_n51_wifi_core_code_fffffff00807186c:
// 0xfffffff00807186c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008071870
_n51_wifi_core_code_fffffff008071870:
// 0xfffffff008071870: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008071874
_n51_wifi_core_code_fffffff008071874:
// 0xfffffff008071874: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008071878
_n51_wifi_core_code_fffffff008071878:
// 0xfffffff008071878: b.lt #0xfffffff008071850
b.lt _n51_wifi_core_code_fffffff008071850
.globl _n51_wifi_core_code_fffffff00807187c
_n51_wifi_core_code_fffffff00807187c:
// 0xfffffff00807187c: mov w8, #0x12b
mov w8, #0x12b
.globl _n51_wifi_core_code_fffffff008071880
_n51_wifi_core_code_fffffff008071880:
// 0xfffffff008071880: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071884
_n51_wifi_core_code_fffffff008071884:
// 0xfffffff008071884: add x9, x9, #0x8d4
adrp x9, L_n51_commander_string_fffffff00725e8d4@PAGE
add x9, x9, L_n51_commander_string_fffffff00725e8d4@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071888
_n51_wifi_core_code_fffffff008071888:
// 0xfffffff008071888: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00807188c
_n51_wifi_core_code_fffffff00807188c:
// 0xfffffff00807188c: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071890
_n51_wifi_core_code_fffffff008071890:
// 0xfffffff008071890: add x1, x1, #0x8e3
adrp x1, L_n51_commander_string_fffffff00725e8e3@PAGE
add x1, x1, L_n51_commander_string_fffffff00725e8e3@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071894
_n51_wifi_core_code_fffffff008071894:
// 0xfffffff008071894: b #0xfffffff0080718c4
b _n51_wifi_core_code_fffffff0080718c4
.globl _n51_wifi_core_code_fffffff008071898
_n51_wifi_core_code_fffffff008071898:
// 0xfffffff008071898: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff00807189c
_n51_wifi_core_code_fffffff00807189c:
// 0xfffffff00807189c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080718a0
_n51_wifi_core_code_fffffff0080718a0:
// 0xfffffff0080718a0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080718a4
_n51_wifi_core_code_fffffff0080718a4:
// 0xfffffff0080718a4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080718a8
_n51_wifi_core_code_fffffff0080718a8:
// 0xfffffff0080718a8: b.lt #0xfffffff008071850
b.lt _n51_wifi_core_code_fffffff008071850
.globl _n51_wifi_core_code_fffffff0080718ac
_n51_wifi_core_code_fffffff0080718ac:
// 0xfffffff0080718ac: mov w8, #0x135
mov w8, #0x135
.globl _n51_wifi_core_code_fffffff0080718b0
_n51_wifi_core_code_fffffff0080718b0:
// 0xfffffff0080718b0: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080718b4
_n51_wifi_core_code_fffffff0080718b4:
// 0xfffffff0080718b4: add x9, x9, #0x8d4
adrp x9, L_n51_commander_string_fffffff00725e8d4@PAGE
add x9, x9, L_n51_commander_string_fffffff00725e8d4@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080718b8
_n51_wifi_core_code_fffffff0080718b8:
// 0xfffffff0080718b8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080718bc
_n51_wifi_core_code_fffffff0080718bc:
// 0xfffffff0080718bc: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080718c0
_n51_wifi_core_code_fffffff0080718c0:
// 0xfffffff0080718c0: add x1, x1, #0x909
adrp x1, L_n51_commander_string_fffffff00725e909@PAGE
add x1, x1, L_n51_commander_string_fffffff00725e909@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080718c4
_n51_wifi_core_code_fffffff0080718c4:
// 0xfffffff0080718c4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff0080718c8
_n51_wifi_core_code_fffffff0080718c8:
// 0xfffffff0080718c8: b #0xfffffff008071850
b _n51_wifi_core_code_fffffff008071850
.globl _n51_wifi_core_code_fffffff0080718cc
_n51_wifi_core_code_fffffff0080718cc:
// 0xfffffff0080718cc: stp x8, x8, [sp, #0x10]
stp x8, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080718d0
_n51_wifi_core_code_fffffff0080718d0:
// 0xfffffff0080718d0: mov w8, #0x15b
mov w8, #0x15b
.globl _n51_wifi_core_code_fffffff0080718d4
_n51_wifi_core_code_fffffff0080718d4:
// 0xfffffff0080718d4: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080718d8
_n51_wifi_core_code_fffffff0080718d8:
// 0xfffffff0080718d8: add x9, x9, #0x8d4
adrp x9, L_n51_commander_string_fffffff00725e8d4@PAGE
add x9, x9, L_n51_commander_string_fffffff00725e8d4@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080718dc
_n51_wifi_core_code_fffffff0080718dc:
// 0xfffffff0080718dc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080718e0
_n51_wifi_core_code_fffffff0080718e0:
// 0xfffffff0080718e0: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080718e4
_n51_wifi_core_code_fffffff0080718e4:
// 0xfffffff0080718e4: add x1, x1, #0x951
adrp x1, L_n51_commander_string_fffffff00725e951@PAGE
add x1, x1, L_n51_commander_string_fffffff00725e951@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080718e8
_n51_wifi_core_code_fffffff0080718e8:
// 0xfffffff0080718e8: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff0080718ec
_n51_wifi_core_code_fffffff0080718ec:
// 0xfffffff0080718ec: b #0xfffffff0080717c4
b _n51_wifi_core_code_fffffff0080717c4
.globl _n51_wifi_core_code_fffffff0080718f0
_n51_wifi_core_code_fffffff0080718f0:
// 0xfffffff0080718f0: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080718f4
_n51_wifi_core_code_fffffff0080718f4:
// 0xfffffff0080718f4: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080718f8
_n51_wifi_core_code_fffffff0080718f8:
// 0xfffffff0080718f8: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080718fc
_n51_wifi_core_code_fffffff0080718fc:
// 0xfffffff0080718fc: sub sp, sp, #0x370
sub sp, sp, #0x370
.globl _n51_wifi_core_code_fffffff008071900
_n51_wifi_core_code_fffffff008071900:
// 0xfffffff008071900: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008071904
_n51_wifi_core_code_fffffff008071904:
// 0xfffffff008071904: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008071908
_n51_wifi_core_code_fffffff008071908:
// 0xfffffff008071908: nop 
nop 
.globl _n51_wifi_core_code_fffffff00807190c
_n51_wifi_core_code_fffffff00807190c:
// 0xfffffff00807190c: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff008071910
_n51_wifi_core_code_fffffff008071910:
// 0xfffffff008071910: stur x8, [x29, #-0x18]
stur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff008071914
_n51_wifi_core_code_fffffff008071914:
// 0xfffffff008071914: str xzr, [sp, #8]
str xzr, [sp, #8]
.globl _n51_wifi_core_code_fffffff008071918
_n51_wifi_core_code_fffffff008071918:
// 0xfffffff008071918: ldr x0, [x0, #0xc0]
ldr x0, [x0, #0xc0]
.globl _n51_wifi_core_code_fffffff00807191c
_n51_wifi_core_code_fffffff00807191c:
// 0xfffffff00807191c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008071920
_n51_wifi_core_code_fffffff008071920:
// 0xfffffff008071920: ldr x8, [x8, #0x890]
ldr x8, [x8, #2216]
.globl _n51_wifi_core_code_fffffff008071924
_n51_wifi_core_code_fffffff008071924:
// 0xfffffff008071924: add x2, sp, #8
add x2, sp, #8
.globl _n51_wifi_core_code_fffffff008071928
_n51_wifi_core_code_fffffff008071928:
// 0xfffffff008071928: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff00807192c
_n51_wifi_core_code_fffffff00807192c:
// 0xfffffff00807192c: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff008071930
_n51_wifi_core_code_fffffff008071930:
// 0xfffffff008071930: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008071934
_n51_wifi_core_code_fffffff008071934:
// 0xfffffff008071934: ldr x8, [sp, #8]
ldr x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008071938
_n51_wifi_core_code_fffffff008071938:
// 0xfffffff008071938: cbz x8, #0xfffffff0080719e4
cbz x8, _n51_wifi_core_code_fffffff0080719e4
.globl _n51_wifi_core_code_fffffff00807193c
_n51_wifi_core_code_fffffff00807193c:
// 0xfffffff00807193c: add x0, sp, #0x10
add x0, sp, #0x10
.globl _n51_wifi_core_code_fffffff008071940
_n51_wifi_core_code_fffffff008071940:
// 0xfffffff008071940: mov w2, #0x358
mov w2, #0x358
.globl _n51_wifi_core_code_fffffff008071944
_n51_wifi_core_code_fffffff008071944:
// 0xfffffff008071944: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008071948
_n51_wifi_core_code_fffffff008071948:
// 0xfffffff008071948: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff00807194c
_n51_wifi_core_code_fffffff00807194c:
// 0xfffffff00807194c: str wzr, [sp, #0x10]
str wzr, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071950
_n51_wifi_core_code_fffffff008071950:
// 0xfffffff008071950: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008071954
_n51_wifi_core_code_fffffff008071954:
// 0xfffffff008071954: ldr d0, [x8, #0xa0]
adrp x8, L_n51_commander_const_fffffff0070430a0@PAGE
add x8, x8, L_n51_commander_const_fffffff0070430a0@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff008071958
_n51_wifi_core_code_fffffff008071958:
// 0xfffffff008071958: str d0, [sp, #0x18]
str d0, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00807195c
_n51_wifi_core_code_fffffff00807195c:
// 0xfffffff00807195c: strb wzr, [sp, #0x68]
strb wzr, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff008071960
_n51_wifi_core_code_fffffff008071960:
// 0xfffffff008071960: stp xzr, xzr, [sp, #0x40]
stp xzr, xzr, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008071964
_n51_wifi_core_code_fffffff008071964:
// 0xfffffff008071964: stp xzr, xzr, [sp, #0x28]
stp xzr, xzr, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008071968
_n51_wifi_core_code_fffffff008071968:
// 0xfffffff008071968: str xzr, [sp, #0x50]
str xzr, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00807196c
_n51_wifi_core_code_fffffff00807196c:
// 0xfffffff00807196c: mov x8, #3
mov x8, #3
.globl _n51_wifi_core_code_fffffff008071970
_n51_wifi_core_code_fffffff008071970:
// 0xfffffff008071970: movk x8, #0xa5a5, lsl #48
movk x8, #0xa5a5, lsl #48
.globl _n51_wifi_core_code_fffffff008071974
_n51_wifi_core_code_fffffff008071974:
// 0xfffffff008071974: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008071978
_n51_wifi_core_code_fffffff008071978:
// 0xfffffff008071978: mov w1, #8
mov w1, #8
.globl _n51_wifi_core_code_fffffff00807197c
_n51_wifi_core_code_fffffff00807197c:
// 0xfffffff00807197c: mov x0, sp
mov x0, sp
.globl _n51_wifi_core_code_fffffff008071980
_n51_wifi_core_code_fffffff008071980:
// 0xfffffff008071980: bl #0xfffffff007be2958
bl __ZN6OSData9withBytesEPKvj
.globl _n51_wifi_core_code_fffffff008071984
_n51_wifi_core_code_fffffff008071984:
// 0xfffffff008071984: mov w8, #0x96
mov w8, #0x96
.globl _n51_wifi_core_code_fffffff008071988
_n51_wifi_core_code_fffffff008071988:
// 0xfffffff008071988: strh w8, [sp, #0x160]
strh w8, [sp, #0x160]
.globl _n51_wifi_core_code_fffffff00807198c
_n51_wifi_core_code_fffffff00807198c:
// 0xfffffff00807198c: str x0, [sp, #0x158]
str x0, [sp, #0x158]
.globl _n51_wifi_core_code_fffffff008071990
_n51_wifi_core_code_fffffff008071990:
// 0xfffffff008071990: str xzr, [sp, #0x28]
str xzr, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008071994
_n51_wifi_core_code_fffffff008071994:
// 0xfffffff008071994: bl #0xfffffff00803293c
bl _n51_wifi_core_code_fffffff00803293c
.globl _n51_wifi_core_code_fffffff008071998
_n51_wifi_core_code_fffffff008071998:
// 0xfffffff008071998: cbz w0, #0xfffffff0080719a4
cbz w0, _n51_wifi_core_code_fffffff0080719a4
.globl _n51_wifi_core_code_fffffff00807199c
_n51_wifi_core_code_fffffff00807199c:
// 0xfffffff00807199c: mov w8, #3
mov w8, #3
.globl _n51_wifi_core_code_fffffff0080719a0
_n51_wifi_core_code_fffffff0080719a0:
// 0xfffffff0080719a0: str x8, [sp, #0x28]
str x8, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff0080719a4
_n51_wifi_core_code_fffffff0080719a4:
// 0xfffffff0080719a4: ldr x0, [sp, #8]
ldr x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080719a8
_n51_wifi_core_code_fffffff0080719a8:
// 0xfffffff0080719a8: adrp x8, #0xfffffff0087ca000
nop
.globl _n51_wifi_core_code_fffffff0080719ac
_n51_wifi_core_code_fffffff0080719ac:
// 0xfffffff0080719ac: ldr x1, [x8, #0x770]
adrp x1, L_n51_commander_string_fffffff00725e8ca@PAGE
add x1, x1, L_n51_commander_string_fffffff00725e8ca@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080719b0
_n51_wifi_core_code_fffffff0080719b0:
// 0xfffffff0080719b0: add x2, sp, #0x10
add x2, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080719b4
_n51_wifi_core_code_fffffff0080719b4:
// 0xfffffff0080719b4: bl #0xfffffff007f5fea8
bl _n51_wifi_capture_native_fffffff005f49508
.globl _n51_wifi_core_code_fffffff0080719b8
_n51_wifi_core_code_fffffff0080719b8:
// 0xfffffff0080719b8: adrp x8, #0xfffffff007478000
nop
.globl _n51_wifi_core_code_fffffff0080719bc
_n51_wifi_core_code_fffffff0080719bc:
// 0xfffffff0080719bc: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080719c0
_n51_wifi_core_code_fffffff0080719c0:
// 0xfffffff0080719c0: ldr x1, [x8, #0x130]
adrp x1, __ZN11CCLogStream10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN11CCLogStream10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080719c4
_n51_wifi_core_code_fffffff0080719c4:
// 0xfffffff0080719c4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff0080719c8
_n51_wifi_core_code_fffffff0080719c8:
// 0xfffffff0080719c8: str x0, [x19, #0x48]
str x0, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff0080719cc
_n51_wifi_core_code_fffffff0080719cc:
// 0xfffffff0080719cc: ldr x0, [sp, #0x158]
ldr x0, [sp, #0x158]
.globl _n51_wifi_core_code_fffffff0080719d0
_n51_wifi_core_code_fffffff0080719d0:
// 0xfffffff0080719d0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080719d4
_n51_wifi_core_code_fffffff0080719d4:
// 0xfffffff0080719d4: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080719d8
_n51_wifi_core_code_fffffff0080719d8:
// 0xfffffff0080719d8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080719dc
_n51_wifi_core_code_fffffff0080719dc:
// 0xfffffff0080719dc: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff0080719e0
_n51_wifi_core_code_fffffff0080719e0:
// 0xfffffff0080719e0: b #0xfffffff0080719e8
b _n51_wifi_core_code_fffffff0080719e8
.globl _n51_wifi_core_code_fffffff0080719e4
_n51_wifi_core_code_fffffff0080719e4:
// 0xfffffff0080719e4: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080719e8
_n51_wifi_core_code_fffffff0080719e8:
// 0xfffffff0080719e8: ldur x8, [x29, #-0x18]
ldur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff0080719ec
_n51_wifi_core_code_fffffff0080719ec:
// 0xfffffff0080719ec: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff0080719f0
_n51_wifi_core_code_fffffff0080719f0:
// 0xfffffff0080719f0: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080719f4
_n51_wifi_core_code_fffffff0080719f4:
// 0xfffffff0080719f4: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff0080719f8
_n51_wifi_core_code_fffffff0080719f8:
// 0xfffffff0080719f8: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff0080719fc
_n51_wifi_core_code_fffffff0080719fc:
// 0xfffffff0080719fc: b.ne #0xfffffff008071a10
b.ne _n51_wifi_core_code_fffffff008071a10
.globl _n51_wifi_core_code_fffffff008071a00
_n51_wifi_core_code_fffffff008071a00:
// 0xfffffff008071a00: add sp, sp, #0x370
add sp, sp, #0x370
.globl _n51_wifi_core_code_fffffff008071a04
_n51_wifi_core_code_fffffff008071a04:
// 0xfffffff008071a04: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071a08
_n51_wifi_core_code_fffffff008071a08:
// 0xfffffff008071a08: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008071a0c
_n51_wifi_core_code_fffffff008071a0c:
// 0xfffffff008071a0c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008071a10
_n51_wifi_core_code_fffffff008071a10:
// 0xfffffff008071a10: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff008071a14
_n51_wifi_core_code_fffffff008071a14:
// 0xfffffff008071a14: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008071a18
_n51_wifi_core_code_fffffff008071a18:
// 0xfffffff008071a18: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071a1c
_n51_wifi_core_code_fffffff008071a1c:
// 0xfffffff008071a1c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008071a20
_n51_wifi_core_code_fffffff008071a20:
// 0xfffffff008071a20: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff008071a24
_n51_wifi_core_code_fffffff008071a24:
// 0xfffffff008071a24: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008071a28
_n51_wifi_core_code_fffffff008071a28:
// 0xfffffff008071a28: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff008071a2c
_n51_wifi_core_code_fffffff008071a2c:
// 0xfffffff008071a2c: bl #0xfffffff008072284
bl _n51_wifi_core_code_fffffff008072284
.globl _n51_wifi_core_code_fffffff008071a30
_n51_wifi_core_code_fffffff008071a30:
// 0xfffffff008071a30: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008071a34
_n51_wifi_core_code_fffffff008071a34:
// 0xfffffff008071a34: cmp x0, x8
cmp x0, x8
.globl _n51_wifi_core_code_fffffff008071a38
_n51_wifi_core_code_fffffff008071a38:
// 0xfffffff008071a38: b.le #0xfffffff008071a68
b.le _n51_wifi_core_code_fffffff008071a68
.globl _n51_wifi_core_code_fffffff008071a3c
_n51_wifi_core_code_fffffff008071a3c:
// 0xfffffff008071a3c: ldr w8, [x19, #8]
ldr w8, [x19, #8]
.globl _n51_wifi_core_code_fffffff008071a40
_n51_wifi_core_code_fffffff008071a40:
// 0xfffffff008071a40: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff008071a44
_n51_wifi_core_code_fffffff008071a44:
// 0xfffffff008071a44: str w8, [x19, #8]
str w8, [x19, #8]
.globl _n51_wifi_core_code_fffffff008071a48
_n51_wifi_core_code_fffffff008071a48:
// 0xfffffff008071a48: ldr x8, [x19, #0x10]
ldr x8, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008071a4c
_n51_wifi_core_code_fffffff008071a4c:
// 0xfffffff008071a4c: cmp x0, x8
cmp x0, x8
.globl _n51_wifi_core_code_fffffff008071a50
_n51_wifi_core_code_fffffff008071a50:
// 0xfffffff008071a50: b.le #0xfffffff008071a68
b.le _n51_wifi_core_code_fffffff008071a68
.globl _n51_wifi_core_code_fffffff008071a54
_n51_wifi_core_code_fffffff008071a54:
// 0xfffffff008071a54: str x0, [x19, #0x10]
str x0, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008071a58
_n51_wifi_core_code_fffffff008071a58:
// 0xfffffff008071a58: ldr w8, [x20, #0x70]
ldr w8, [x20, #0x70]
.globl _n51_wifi_core_code_fffffff008071a5c
_n51_wifi_core_code_fffffff008071a5c:
// 0xfffffff008071a5c: add x8, x20, x8, lsl #3
add x8, x20, x8, lsl #3
.globl _n51_wifi_core_code_fffffff008071a60
_n51_wifi_core_code_fffffff008071a60:
// 0xfffffff008071a60: ldr x8, [x8, #0x48]
ldr x8, [x8, #0x48]
.globl _n51_wifi_core_code_fffffff008071a64
_n51_wifi_core_code_fffffff008071a64:
// 0xfffffff008071a64: str x8, [x19, #0x18]
str x8, [x19, #0x18]
.globl _n51_wifi_core_code_fffffff008071a68
_n51_wifi_core_code_fffffff008071a68:
// 0xfffffff008071a68: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008071a6c
_n51_wifi_core_code_fffffff008071a6c:
// 0xfffffff008071a6c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071a70
_n51_wifi_core_code_fffffff008071a70:
// 0xfffffff008071a70: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008071a74
_n51_wifi_core_code_fffffff008071a74:
// 0xfffffff008071a74: ret 
ret 
.globl _n51_wifi_core_code_fffffff008071a78
_n51_wifi_core_code_fffffff008071a78:
// 0xfffffff008071a78: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008071a7c
_n51_wifi_core_code_fffffff008071a7c:
// 0xfffffff008071a7c: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071a80
_n51_wifi_core_code_fffffff008071a80:
// 0xfffffff008071a80: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008071a84
_n51_wifi_core_code_fffffff008071a84:
// 0xfffffff008071a84: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff008071a88
_n51_wifi_core_code_fffffff008071a88:
// 0xfffffff008071a88: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff008071a8c
_n51_wifi_core_code_fffffff008071a8c:
// 0xfffffff008071a8c: bl #0xfffffff008072284
bl _n51_wifi_core_code_fffffff008072284
.globl _n51_wifi_core_code_fffffff008071a90
_n51_wifi_core_code_fffffff008071a90:
// 0xfffffff008071a90: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008071a94
_n51_wifi_core_code_fffffff008071a94:
// 0xfffffff008071a94: cmp x0, x8
cmp x0, x8
.globl _n51_wifi_core_code_fffffff008071a98
_n51_wifi_core_code_fffffff008071a98:
// 0xfffffff008071a98: b.le #0xfffffff008071ab0
b.le _n51_wifi_core_code_fffffff008071ab0
.globl _n51_wifi_core_code_fffffff008071a9c
_n51_wifi_core_code_fffffff008071a9c:
// 0xfffffff008071a9c: ldr w8, [x19, #8]
ldr w8, [x19, #8]
.globl _n51_wifi_core_code_fffffff008071aa0
_n51_wifi_core_code_fffffff008071aa0:
// 0xfffffff008071aa0: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff008071aa4
_n51_wifi_core_code_fffffff008071aa4:
// 0xfffffff008071aa4: str w8, [x19, #8]
str w8, [x19, #8]
.globl _n51_wifi_core_code_fffffff008071aa8
_n51_wifi_core_code_fffffff008071aa8:
// 0xfffffff008071aa8: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff008071aac
_n51_wifi_core_code_fffffff008071aac:
// 0xfffffff008071aac: b #0xfffffff008071ab4
b _n51_wifi_core_code_fffffff008071ab4
.globl _n51_wifi_core_code_fffffff008071ab0
_n51_wifi_core_code_fffffff008071ab0:
// 0xfffffff008071ab0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008071ab4
_n51_wifi_core_code_fffffff008071ab4:
// 0xfffffff008071ab4: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071ab8
_n51_wifi_core_code_fffffff008071ab8:
// 0xfffffff008071ab8: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008071abc
_n51_wifi_core_code_fffffff008071abc:
// 0xfffffff008071abc: ret 
ret 
.globl _n51_wifi_core_code_fffffff008071ac0
_n51_wifi_core_code_fffffff008071ac0:
// 0xfffffff008071ac0: sub sp, sp, #0x110
sub sp, sp, #0x110
.globl _n51_wifi_core_code_fffffff008071ac4
_n51_wifi_core_code_fffffff008071ac4:
// 0xfffffff008071ac4: stp x28, x27, [sp, #0xb0]
stp x28, x27, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff008071ac8
_n51_wifi_core_code_fffffff008071ac8:
// 0xfffffff008071ac8: stp x26, x25, [sp, #0xc0]
stp x26, x25, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff008071acc
_n51_wifi_core_code_fffffff008071acc:
// 0xfffffff008071acc: stp x24, x23, [sp, #0xd0]
stp x24, x23, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff008071ad0
_n51_wifi_core_code_fffffff008071ad0:
// 0xfffffff008071ad0: stp x22, x21, [sp, #0xe0]
stp x22, x21, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008071ad4
_n51_wifi_core_code_fffffff008071ad4:
// 0xfffffff008071ad4: stp x20, x19, [sp, #0xf0]
stp x20, x19, [sp, #0xf0]
.globl _n51_wifi_core_code_fffffff008071ad8
_n51_wifi_core_code_fffffff008071ad8:
// 0xfffffff008071ad8: stp x29, x30, [sp, #0x100]
stp x29, x30, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff008071adc
_n51_wifi_core_code_fffffff008071adc:
// 0xfffffff008071adc: add x29, sp, #0x100
add x29, sp, #0x100
.globl _n51_wifi_core_code_fffffff008071ae0
_n51_wifi_core_code_fffffff008071ae0:
// 0xfffffff008071ae0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008071ae4
_n51_wifi_core_code_fffffff008071ae4:
// 0xfffffff008071ae4: ldr x8, [x0, #0x50]
ldr x8, [x0, #0x50]
.globl _n51_wifi_core_code_fffffff008071ae8
_n51_wifi_core_code_fffffff008071ae8:
// 0xfffffff008071ae8: cbz x8, #0xfffffff008071b88
cbz x8, _n51_wifi_core_code_fffffff008071b88
.globl _n51_wifi_core_code_fffffff008071aec
_n51_wifi_core_code_fffffff008071aec:
// 0xfffffff008071aec: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff008071af0
_n51_wifi_core_code_fffffff008071af0:
// 0xfffffff008071af0: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008071af4
_n51_wifi_core_code_fffffff008071af4:
// 0xfffffff008071af4: ldr x0, [x19, #0x50]
ldr x0, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff008071af8
_n51_wifi_core_code_fffffff008071af8:
// 0xfffffff008071af8: cmp x8, x0
cmp x8, x0
.globl _n51_wifi_core_code_fffffff008071afc
_n51_wifi_core_code_fffffff008071afc:
// 0xfffffff008071afc: b.hs #0xfffffff008071b88
b.hs _n51_wifi_core_code_fffffff008071b88
.globl _n51_wifi_core_code_fffffff008071b00
_n51_wifi_core_code_fffffff008071b00:
// 0xfffffff008071b00: add x1, sp, #0x80
add x1, sp, #0x80
.globl _n51_wifi_core_code_fffffff008071b04
_n51_wifi_core_code_fffffff008071b04:
// 0xfffffff008071b04: bl #0xfffffff00775f214
bl _absolutetime_to_nanoseconds
.globl _n51_wifi_core_code_fffffff008071b08
_n51_wifi_core_code_fffffff008071b08:
// 0xfffffff008071b08: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008071b0c
_n51_wifi_core_code_fffffff008071b0c:
// 0xfffffff008071b0c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008071b10
_n51_wifi_core_code_fffffff008071b10:
// 0xfffffff008071b10: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008071b14
_n51_wifi_core_code_fffffff008071b14:
// 0xfffffff008071b14: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff008071b18
_n51_wifi_core_code_fffffff008071b18:
// 0xfffffff008071b18: b.lt #0xfffffff008071e80
b.lt _n51_wifi_core_code_fffffff008071e80
.globl _n51_wifi_core_code_fffffff008071b1c
_n51_wifi_core_code_fffffff008071b1c:
// 0xfffffff008071b1c: ldr x8, [sp, #0x80]
ldr x8, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008071b20
_n51_wifi_core_code_fffffff008071b20:
// 0xfffffff008071b20: lsr x9, x8, #9
lsr x9, x8, #9
.globl _n51_wifi_core_code_fffffff008071b24
_n51_wifi_core_code_fffffff008071b24:
// 0xfffffff008071b24: mov x10, #0x5a53
mov x10, #0x5a53
.globl _n51_wifi_core_code_fffffff008071b28
_n51_wifi_core_code_fffffff008071b28:
// 0xfffffff008071b28: movk x10, #0xa09b, lsl #16
movk x10, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff008071b2c
_n51_wifi_core_code_fffffff008071b2c:
// 0xfffffff008071b2c: movk x10, #0xb82f, lsl #32
movk x10, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff008071b30
_n51_wifi_core_code_fffffff008071b30:
// 0xfffffff008071b30: movk x10, #0x44, lsl #48
movk x10, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff008071b34
_n51_wifi_core_code_fffffff008071b34:
// 0xfffffff008071b34: umulh x9, x9, x10
umulh x9, x9, x10
.globl _n51_wifi_core_code_fffffff008071b38
_n51_wifi_core_code_fffffff008071b38:
// 0xfffffff008071b38: lsr x9, x9, #0xb
lsr x9, x9, #0xb
.globl _n51_wifi_core_code_fffffff008071b3c
_n51_wifi_core_code_fffffff008071b3c:
// 0xfffffff008071b3c: mov x10, #-0xca00
mov x10, #-0xca00
.globl _n51_wifi_core_code_fffffff008071b40
_n51_wifi_core_code_fffffff008071b40:
// 0xfffffff008071b40: movk x10, #0xc465, lsl #16
movk x10, #0xc465, lsl #16
.globl _n51_wifi_core_code_fffffff008071b44
_n51_wifi_core_code_fffffff008071b44:
// 0xfffffff008071b44: madd x8, x9, x10, x8
madd x8, x9, x10, x8
.globl _n51_wifi_core_code_fffffff008071b48
_n51_wifi_core_code_fffffff008071b48:
// 0xfffffff008071b48: lsr x8, x8, #3
lsr x8, x8, #3
.globl _n51_wifi_core_code_fffffff008071b4c
_n51_wifi_core_code_fffffff008071b4c:
// 0xfffffff008071b4c: mov x10, #0xf7cf
mov x10, #0xf7cf
.globl _n51_wifi_core_code_fffffff008071b50
_n51_wifi_core_code_fffffff008071b50:
// 0xfffffff008071b50: movk x10, #0xe353, lsl #16
movk x10, #0xe353, lsl #16
.globl _n51_wifi_core_code_fffffff008071b54
_n51_wifi_core_code_fffffff008071b54:
// 0xfffffff008071b54: movk x10, #0x9ba5, lsl #32
movk x10, #0x9ba5, lsl #32
.globl _n51_wifi_core_code_fffffff008071b58
_n51_wifi_core_code_fffffff008071b58:
// 0xfffffff008071b58: movk x10, #0x20c4, lsl #48
movk x10, #0x20c4, lsl #48
.globl _n51_wifi_core_code_fffffff008071b5c
_n51_wifi_core_code_fffffff008071b5c:
// 0xfffffff008071b5c: umulh x8, x8, x10
umulh x8, x8, x10
.globl _n51_wifi_core_code_fffffff008071b60
_n51_wifi_core_code_fffffff008071b60:
// 0xfffffff008071b60: lsr x8, x8, #4
lsr x8, x8, #4
.globl _n51_wifi_core_code_fffffff008071b64
_n51_wifi_core_code_fffffff008071b64:
// 0xfffffff008071b64: mov w10, #0x4c3
mov w10, #0x4c3
.globl _n51_wifi_core_code_fffffff008071b68
_n51_wifi_core_code_fffffff008071b68:
// 0xfffffff008071b68: adrp x11, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071b6c
_n51_wifi_core_code_fffffff008071b6c:
// 0xfffffff008071b6c: add x11, x11, #0xa10
adrp x11, L_n51_commander_string_fffffff00725ea10@PAGE
add x11, x11, L_n51_commander_string_fffffff00725ea10@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071b70
_n51_wifi_core_code_fffffff008071b70:
// 0xfffffff008071b70: stp x11, x10, [sp]
stp x11, x10, [sp]
.globl _n51_wifi_core_code_fffffff008071b74
_n51_wifi_core_code_fffffff008071b74:
// 0xfffffff008071b74: stp x9, x8, [sp, #0x10]
stp x9, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071b78
_n51_wifi_core_code_fffffff008071b78:
// 0xfffffff008071b78: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071b7c
_n51_wifi_core_code_fffffff008071b7c:
// 0xfffffff008071b7c: add x1, x1, #0x9dc
adrp x1, L_n51_commander_string_fffffff00725e9dc@PAGE
add x1, x1, L_n51_commander_string_fffffff00725e9dc@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071b80
_n51_wifi_core_code_fffffff008071b80:
// 0xfffffff008071b80: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff008071b84
_n51_wifi_core_code_fffffff008071b84:
// 0xfffffff008071b84: b #0xfffffff008071e80
b _n51_wifi_core_code_fffffff008071e80
.globl _n51_wifi_core_code_fffffff008071b88
_n51_wifi_core_code_fffffff008071b88:
// 0xfffffff008071b88: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008071b8c
_n51_wifi_core_code_fffffff008071b8c:
// 0xfffffff008071b8c: ldr d0, [x8, #0xe90]
adrp x8, L_n51_commander_const_fffffff007043e90@PAGE
add x8, x8, L_n51_commander_const_fffffff007043e90@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff008071b90
_n51_wifi_core_code_fffffff008071b90:
// 0xfffffff008071b90: mov w25, #0x8407
mov w25, #0x8407
.globl _n51_wifi_core_code_fffffff008071b94
_n51_wifi_core_code_fffffff008071b94:
// 0xfffffff008071b94: movk w25, #0xe3ff, lsl #16
movk w25, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008071b98
_n51_wifi_core_code_fffffff008071b98:
// 0xfffffff008071b98: str d0, [sp, #0x80]
str d0, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008071b9c
_n51_wifi_core_code_fffffff008071b9c:
// 0xfffffff008071b9c: str xzr, [sp, #0x88]
str xzr, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff008071ba0
_n51_wifi_core_code_fffffff008071ba0:
// 0xfffffff008071ba0: str wzr, [sp, #0x90]
str wzr, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071ba4
_n51_wifi_core_code_fffffff008071ba4:
// 0xfffffff008071ba4: str xzr, [sp, #0x98]
str xzr, [sp, #0x98]
.globl _n51_wifi_core_code_fffffff008071ba8
_n51_wifi_core_code_fffffff008071ba8:
// 0xfffffff008071ba8: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff008071bac
_n51_wifi_core_code_fffffff008071bac:
// 0xfffffff008071bac: str w0, [sp, #0xa0]
str w0, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff008071bb0
_n51_wifi_core_code_fffffff008071bb0:
// 0xfffffff008071bb0: ldr w8, [x19, #0xb4]
ldr w8, [x19, #0xb4]
.globl _n51_wifi_core_code_fffffff008071bb4
_n51_wifi_core_code_fffffff008071bb4:
// 0xfffffff008071bb4: str x8, [sp, #0x50]
str x8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008071bb8
_n51_wifi_core_code_fffffff008071bb8:
// 0xfffffff008071bb8: str wzr, [sp, #0x58]
str wzr, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008071bbc
_n51_wifi_core_code_fffffff008071bbc:
// 0xfffffff008071bbc: add x26, sp, #0x70
add x26, sp, #0x70
.globl _n51_wifi_core_code_fffffff008071bc0
_n51_wifi_core_code_fffffff008071bc0:
// 0xfffffff008071bc0: stp x26, x26, [sp, #0x70]
stp x26, x26, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008071bc4
_n51_wifi_core_code_fffffff008071bc4:
// 0xfffffff008071bc4: ldr x0, [x19, #0x80]
ldr x0, [x19, #0x80]
.globl _n51_wifi_core_code_fffffff008071bc8
_n51_wifi_core_code_fffffff008071bc8:
// 0xfffffff008071bc8: ldr x1, [x19, #0x98]
ldr x1, [x19, #0x98]
.globl _n51_wifi_core_code_fffffff008071bcc
_n51_wifi_core_code_fffffff008071bcc:
// 0xfffffff008071bcc: add x2, sp, #0x70
add x2, sp, #0x70
.globl _n51_wifi_core_code_fffffff008071bd0
_n51_wifi_core_code_fffffff008071bd0:
// 0xfffffff008071bd0: add x4, sp, #0x50
add x4, sp, #0x50
.globl _n51_wifi_core_code_fffffff008071bd4
_n51_wifi_core_code_fffffff008071bd4:
// 0xfffffff008071bd4: mov x3, x19
mov x3, x19
.globl _n51_wifi_core_code_fffffff008071bd8
_n51_wifi_core_code_fffffff008071bd8:
// 0xfffffff008071bd8: bl #0xfffffff008053624
bl _n51_wifi_core_code_fffffff008053624
.globl _n51_wifi_core_code_fffffff008071bdc
_n51_wifi_core_code_fffffff008071bdc:
// 0xfffffff008071bdc: ldr x20, [sp, #0x70]
ldr x20, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008071be0
_n51_wifi_core_code_fffffff008071be0:
// 0xfffffff008071be0: cmp x26, x20
cmp x26, x20
.globl _n51_wifi_core_code_fffffff008071be4
_n51_wifi_core_code_fffffff008071be4:
// 0xfffffff008071be4: b.eq #0xfffffff008071d14
b.eq _n51_wifi_core_code_fffffff008071d14
.globl _n51_wifi_core_code_fffffff008071be8
_n51_wifi_core_code_fffffff008071be8:
// 0xfffffff008071be8: add x27, x26, #8
add x27, x26, #8
.globl _n51_wifi_core_code_fffffff008071bec
_n51_wifi_core_code_fffffff008071bec:
// 0xfffffff008071bec: add x21, x19, #0xa4
add x21, x19, #0xa4
.globl _n51_wifi_core_code_fffffff008071bf0
_n51_wifi_core_code_fffffff008071bf0:
// 0xfffffff008071bf0: adrp x28, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071bf4
_n51_wifi_core_code_fffffff008071bf4:
// 0xfffffff008071bf4: add x28, x28, #0xa10
adrp x28, L_n51_commander_string_fffffff00725ea10@PAGE
add x28, x28, L_n51_commander_string_fffffff00725ea10@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071bf8
_n51_wifi_core_code_fffffff008071bf8:
// 0xfffffff008071bf8: adrp x22, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071bfc
_n51_wifi_core_code_fffffff008071bfc:
// 0xfffffff008071bfc: add x22, x22, #0xa1c
adrp x22, L_n51_commander_string_fffffff00725ea1c@PAGE
add x22, x22, L_n51_commander_string_fffffff00725ea1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071c00
_n51_wifi_core_code_fffffff008071c00:
// 0xfffffff008071c00: adrp x23, #0xfffffff007188000
nop
.globl _n51_wifi_core_code_fffffff008071c04
_n51_wifi_core_code_fffffff008071c04:
// 0xfffffff008071c04: add x23, x23, #0x971
adrp x23, L_n51_commander_string_fffffff007188971@PAGE
add x23, x23, L_n51_commander_string_fffffff007188971@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071c08
_n51_wifi_core_code_fffffff008071c08:
// 0xfffffff008071c08: b #0xfffffff008071ca4
b _n51_wifi_core_code_fffffff008071ca4
.globl _n51_wifi_core_code_fffffff008071c0c
_n51_wifi_core_code_fffffff008071c0c:
// 0xfffffff008071c0c: add x8, x20, #0x20
add x8, x20, #0x20
.globl _n51_wifi_core_code_fffffff008071c10
_n51_wifi_core_code_fffffff008071c10:
// 0xfffffff008071c10: str x8, [sp, #0x48]
str x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008071c14
_n51_wifi_core_code_fffffff008071c14:
// 0xfffffff008071c14: ldrh w8, [x20, #0xb0]
ldrh w8, [x20, #0xb0]
.globl _n51_wifi_core_code_fffffff008071c18
_n51_wifi_core_code_fffffff008071c18:
// 0xfffffff008071c18: str x8, [sp, #0x40]
str x8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008071c1c
_n51_wifi_core_code_fffffff008071c1c:
// 0xfffffff008071c1c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008071c20
_n51_wifi_core_code_fffffff008071c20:
// 0xfffffff008071c20: bl #0xfffffff008072284
bl _n51_wifi_core_code_fffffff008072284
.globl _n51_wifi_core_code_fffffff008071c24
_n51_wifi_core_code_fffffff008071c24:
// 0xfffffff008071c24: ldr w8, [x20, #0x70]
ldr w8, [x20, #0x70]
.globl _n51_wifi_core_code_fffffff008071c28
_n51_wifi_core_code_fffffff008071c28:
// 0xfffffff008071c28: add x8, x20, x8, lsl #3
add x8, x20, x8, lsl #3
.globl _n51_wifi_core_code_fffffff008071c2c
_n51_wifi_core_code_fffffff008071c2c:
// 0xfffffff008071c2c: ldr x8, [x8, #0x48]
ldr x8, [x8, #0x48]
.globl _n51_wifi_core_code_fffffff008071c30
_n51_wifi_core_code_fffffff008071c30:
// 0xfffffff008071c30: lsr x9, x8, #9
lsr x9, x8, #9
.globl _n51_wifi_core_code_fffffff008071c34
_n51_wifi_core_code_fffffff008071c34:
// 0xfffffff008071c34: mov x10, #0x5a53
mov x10, #0x5a53
.globl _n51_wifi_core_code_fffffff008071c38
_n51_wifi_core_code_fffffff008071c38:
// 0xfffffff008071c38: movk x10, #0xa09b, lsl #16
movk x10, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff008071c3c
_n51_wifi_core_code_fffffff008071c3c:
// 0xfffffff008071c3c: movk x10, #0xb82f, lsl #32
movk x10, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff008071c40
_n51_wifi_core_code_fffffff008071c40:
// 0xfffffff008071c40: movk x10, #0x44, lsl #48
movk x10, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff008071c44
_n51_wifi_core_code_fffffff008071c44:
// 0xfffffff008071c44: umulh x9, x9, x10
umulh x9, x9, x10
.globl _n51_wifi_core_code_fffffff008071c48
_n51_wifi_core_code_fffffff008071c48:
// 0xfffffff008071c48: lsr x9, x9, #0xb
lsr x9, x9, #0xb
.globl _n51_wifi_core_code_fffffff008071c4c
_n51_wifi_core_code_fffffff008071c4c:
// 0xfffffff008071c4c: mov x10, #-0xca00
mov x10, #-0xca00
.globl _n51_wifi_core_code_fffffff008071c50
_n51_wifi_core_code_fffffff008071c50:
// 0xfffffff008071c50: movk x10, #0xc465, lsl #16
movk x10, #0xc465, lsl #16
.globl _n51_wifi_core_code_fffffff008071c54
_n51_wifi_core_code_fffffff008071c54:
// 0xfffffff008071c54: madd x8, x9, x10, x8
madd x8, x9, x10, x8
.globl _n51_wifi_core_code_fffffff008071c58
_n51_wifi_core_code_fffffff008071c58:
// 0xfffffff008071c58: lsr x8, x8, #3
lsr x8, x8, #3
.globl _n51_wifi_core_code_fffffff008071c5c
_n51_wifi_core_code_fffffff008071c5c:
// 0xfffffff008071c5c: mov x10, #0xf7cf
mov x10, #0xf7cf
.globl _n51_wifi_core_code_fffffff008071c60
_n51_wifi_core_code_fffffff008071c60:
// 0xfffffff008071c60: movk x10, #0xe353, lsl #16
movk x10, #0xe353, lsl #16
.globl _n51_wifi_core_code_fffffff008071c64
_n51_wifi_core_code_fffffff008071c64:
// 0xfffffff008071c64: movk x10, #0x9ba5, lsl #32
movk x10, #0x9ba5, lsl #32
.globl _n51_wifi_core_code_fffffff008071c68
_n51_wifi_core_code_fffffff008071c68:
// 0xfffffff008071c68: movk x10, #0x20c4, lsl #48
movk x10, #0x20c4, lsl #48
.globl _n51_wifi_core_code_fffffff008071c6c
_n51_wifi_core_code_fffffff008071c6c:
// 0xfffffff008071c6c: umulh x8, x8, x10
umulh x8, x8, x10
.globl _n51_wifi_core_code_fffffff008071c70
_n51_wifi_core_code_fffffff008071c70:
// 0xfffffff008071c70: lsr x8, x8, #4
lsr x8, x8, #4
.globl _n51_wifi_core_code_fffffff008071c74
_n51_wifi_core_code_fffffff008071c74:
// 0xfffffff008071c74: ldr x10, [sp, #0x48]
ldr x10, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008071c78
_n51_wifi_core_code_fffffff008071c78:
// 0xfffffff008071c78: str x10, [sp, #0x10]
str x10, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071c7c
_n51_wifi_core_code_fffffff008071c7c:
// 0xfffffff008071c7c: ldr x10, [sp, #0x40]
ldr x10, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008071c80
_n51_wifi_core_code_fffffff008071c80:
// 0xfffffff008071c80: stp x10, x0, [sp, #0x18]
stp x10, x0, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff008071c84
_n51_wifi_core_code_fffffff008071c84:
// 0xfffffff008071c84: mov w10, #0x4de
mov w10, #0x4de
.globl _n51_wifi_core_code_fffffff008071c88
_n51_wifi_core_code_fffffff008071c88:
// 0xfffffff008071c88: stp x28, x10, [sp]
stp x28, x10, [sp]
.globl _n51_wifi_core_code_fffffff008071c8c
_n51_wifi_core_code_fffffff008071c8c:
// 0xfffffff008071c8c: stp x9, x8, [sp, #0x28]
stp x9, x8, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008071c90
_n51_wifi_core_code_fffffff008071c90:
// 0xfffffff008071c90: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff008071c94
_n51_wifi_core_code_fffffff008071c94:
// 0xfffffff008071c94: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008071c98
_n51_wifi_core_code_fffffff008071c98:
// 0xfffffff008071c98: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff008071c9c
_n51_wifi_core_code_fffffff008071c9c:
// 0xfffffff008071c9c: ldr x24, [x19, #0xe0]
ldr x24, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008071ca0
_n51_wifi_core_code_fffffff008071ca0:
// 0xfffffff008071ca0: b #0xfffffff008071cd0
b _n51_wifi_core_code_fffffff008071cd0
.globl _n51_wifi_core_code_fffffff008071ca4
_n51_wifi_core_code_fffffff008071ca4:
// 0xfffffff008071ca4: ldr x8, [x20, #0x10]
ldr x8, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff008071ca8
_n51_wifi_core_code_fffffff008071ca8:
// 0xfffffff008071ca8: add x9, x8, #0x18
add x9, x8, #0x18
.globl _n51_wifi_core_code_fffffff008071cac
_n51_wifi_core_code_fffffff008071cac:
// 0xfffffff008071cac: cmp x26, x8
cmp x26, x8
.globl _n51_wifi_core_code_fffffff008071cb0
_n51_wifi_core_code_fffffff008071cb0:
// 0xfffffff008071cb0: csel x9, x27, x9, eq
csel x9, x27, x9, eq
.globl _n51_wifi_core_code_fffffff008071cb4
_n51_wifi_core_code_fffffff008071cb4:
// 0xfffffff008071cb4: str x26, [x9]
str x26, [x9]
.globl _n51_wifi_core_code_fffffff008071cb8
_n51_wifi_core_code_fffffff008071cb8:
// 0xfffffff008071cb8: str x8, [sp, #0x70]
str x8, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008071cbc
_n51_wifi_core_code_fffffff008071cbc:
// 0xfffffff008071cbc: stp xzr, xzr, [x20, #0x10]
stp xzr, xzr, [x20, #0x10]
.globl _n51_wifi_core_code_fffffff008071cc0
_n51_wifi_core_code_fffffff008071cc0:
// 0xfffffff008071cc0: ldr x24, [x19, #0xe0]
ldr x24, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008071cc4
_n51_wifi_core_code_fffffff008071cc4:
// 0xfffffff008071cc4: ldr x8, [x24, #0x138]
ldr x8, [x24, #0x138]
.globl _n51_wifi_core_code_fffffff008071cc8
_n51_wifi_core_code_fffffff008071cc8:
// 0xfffffff008071cc8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008071ccc
_n51_wifi_core_code_fffffff008071ccc:
// 0xfffffff008071ccc: tbz w8, #0x1f, #0xfffffff008071c0c
tbz w8, #0x1f, _n51_wifi_core_code_fffffff008071c0c
.globl _n51_wifi_core_code_fffffff008071cd0
_n51_wifi_core_code_fffffff008071cd0:
// 0xfffffff008071cd0: mov w3, #1
mov w3, #1
.globl _n51_wifi_core_code_fffffff008071cd4
_n51_wifi_core_code_fffffff008071cd4:
// 0xfffffff008071cd4: mov w4, #1
mov w4, #1
.globl _n51_wifi_core_code_fffffff008071cd8
_n51_wifi_core_code_fffffff008071cd8:
// 0xfffffff008071cd8: mov x5, #-1
mov x5, #-1
.globl _n51_wifi_core_code_fffffff008071cdc
_n51_wifi_core_code_fffffff008071cdc:
// 0xfffffff008071cdc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008071ce0
_n51_wifi_core_code_fffffff008071ce0:
// 0xfffffff008071ce0: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff008071ce4
_n51_wifi_core_code_fffffff008071ce4:
// 0xfffffff008071ce4: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff008071ce8
_n51_wifi_core_code_fffffff008071ce8:
// 0xfffffff008071ce8: bl #0xfffffff0080722e4
bl _n51_wifi_core_code_fffffff0080722e4
.globl _n51_wifi_core_code_fffffff008071cec
_n51_wifi_core_code_fffffff008071cec:
// 0xfffffff008071cec: str w25, [x20, #0xf8]
str w25, [x20, #0xf8]
.globl _n51_wifi_core_code_fffffff008071cf0
_n51_wifi_core_code_fffffff008071cf0:
// 0xfffffff008071cf0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008071cf4
_n51_wifi_core_code_fffffff008071cf4:
// 0xfffffff008071cf4: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_core_code_fffffff008071cf8
_n51_wifi_core_code_fffffff008071cf8:
// 0xfffffff008071cf8: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff008071cfc
_n51_wifi_core_code_fffffff008071cfc:
// 0xfffffff008071cfc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071d00
_n51_wifi_core_code_fffffff008071d00:
// 0xfffffff008071d00: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff008071d04
_n51_wifi_core_code_fffffff008071d04:
// 0xfffffff008071d04: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff008071d08
_n51_wifi_core_code_fffffff008071d08:
// 0xfffffff008071d08: ldr x20, [sp, #0x70]
ldr x20, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008071d0c
_n51_wifi_core_code_fffffff008071d0c:
// 0xfffffff008071d0c: cmp x26, x20
cmp x26, x20
.globl _n51_wifi_core_code_fffffff008071d10
_n51_wifi_core_code_fffffff008071d10:
// 0xfffffff008071d10: b.ne #0xfffffff008071ca4
b.ne _n51_wifi_core_code_fffffff008071ca4
.globl _n51_wifi_core_code_fffffff008071d14
_n51_wifi_core_code_fffffff008071d14:
// 0xfffffff008071d14: mov w20, #0x2bc
mov w20, #0x2bc
.globl _n51_wifi_core_code_fffffff008071d18
_n51_wifi_core_code_fffffff008071d18:
// 0xfffffff008071d18: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff008071d1c
_n51_wifi_core_code_fffffff008071d1c:
// 0xfffffff008071d1c: ldr w8, [sp, #0x58]
ldr w8, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008071d20
_n51_wifi_core_code_fffffff008071d20:
// 0xfffffff008071d20: cbz w8, #0xfffffff008071d6c
cbz w8, _n51_wifi_core_code_fffffff008071d6c
.globl _n51_wifi_core_code_fffffff008071d24
_n51_wifi_core_code_fffffff008071d24:
// 0xfffffff008071d24: ldr w8, [x19, #0xb0]
ldr w8, [x19, #0xb0]
.globl _n51_wifi_core_code_fffffff008071d28
_n51_wifi_core_code_fffffff008071d28:
// 0xfffffff008071d28: add w9, w8, #1
add w9, w8, #1
.globl _n51_wifi_core_code_fffffff008071d2c
_n51_wifi_core_code_fffffff008071d2c:
// 0xfffffff008071d2c: str w9, [x19, #0xb0]
str w9, [x19, #0xb0]
.globl _n51_wifi_core_code_fffffff008071d30
_n51_wifi_core_code_fffffff008071d30:
// 0xfffffff008071d30: ldr w8, [sp, #0x90]
ldr w8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071d34
_n51_wifi_core_code_fffffff008071d34:
// 0xfffffff008071d34: ldr w10, [sp, #0x80]
ldr w10, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008071d38
_n51_wifi_core_code_fffffff008071d38:
// 0xfffffff008071d38: orr w11, w8, #6
orr w11, w8, #6
.globl _n51_wifi_core_code_fffffff008071d3c
_n51_wifi_core_code_fffffff008071d3c:
// 0xfffffff008071d3c: str w11, [sp, #0x90]
str w11, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071d40
_n51_wifi_core_code_fffffff008071d40:
// 0xfffffff008071d40: cmp w10, w20
cmp w10, w20
.globl _n51_wifi_core_code_fffffff008071d44
_n51_wifi_core_code_fffffff008071d44:
// 0xfffffff008071d44: b.ne #0xfffffff008071d4c
b.ne _n51_wifi_core_code_fffffff008071d4c
.globl _n51_wifi_core_code_fffffff008071d48
_n51_wifi_core_code_fffffff008071d48:
// 0xfffffff008071d48: str w25, [sp, #0x80]
str w25, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008071d4c
_n51_wifi_core_code_fffffff008071d4c:
// 0xfffffff008071d4c: ldr w10, [x19, #0xf8]
ldr w10, [x19, #0xf8]
.globl _n51_wifi_core_code_fffffff008071d50
_n51_wifi_core_code_fffffff008071d50:
// 0xfffffff008071d50: cmp w9, w10
cmp w9, w10
.globl _n51_wifi_core_code_fffffff008071d54
_n51_wifi_core_code_fffffff008071d54:
// 0xfffffff008071d54: b.lo #0xfffffff008071d64
b.lo _n51_wifi_core_code_fffffff008071d64
.globl _n51_wifi_core_code_fffffff008071d58
_n51_wifi_core_code_fffffff008071d58:
// 0xfffffff008071d58: orr w8, w8, #7
orr w8, w8, #7
.globl _n51_wifi_core_code_fffffff008071d5c
_n51_wifi_core_code_fffffff008071d5c:
// 0xfffffff008071d5c: str w8, [sp, #0x90]
str w8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071d60
_n51_wifi_core_code_fffffff008071d60:
// 0xfffffff008071d60: str wzr, [x19, #0xb0]
str wzr, [x19, #0xb0]
.globl _n51_wifi_core_code_fffffff008071d64
_n51_wifi_core_code_fffffff008071d64:
// 0xfffffff008071d64: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071d68
_n51_wifi_core_code_fffffff008071d68:
// 0xfffffff008071d68: bl #0xfffffff007c6db18
bl __ZN13IOEventSource19signalWorkAvailableEv
.globl _n51_wifi_core_code_fffffff008071d6c
_n51_wifi_core_code_fffffff008071d6c:
// 0xfffffff008071d6c: ldr w8, [x19, #0xb8]
ldr w8, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff008071d70
_n51_wifi_core_code_fffffff008071d70:
// 0xfffffff008071d70: str x8, [sp, #0x50]
str x8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008071d74
_n51_wifi_core_code_fffffff008071d74:
// 0xfffffff008071d74: str wzr, [sp, #0x58]
str wzr, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008071d78
_n51_wifi_core_code_fffffff008071d78:
// 0xfffffff008071d78: stp xzr, xzr, [sp, #0x60]
stp xzr, xzr, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008071d7c
_n51_wifi_core_code_fffffff008071d7c:
// 0xfffffff008071d7c: ldr x1, [x19, #0x90]
ldr x1, [x19, #0x90]
.globl _n51_wifi_core_code_fffffff008071d80
_n51_wifi_core_code_fffffff008071d80:
// 0xfffffff008071d80: ldr x0, [x19, #0x78]
ldr x0, [x19, #0x78]
.globl _n51_wifi_core_code_fffffff008071d84
_n51_wifi_core_code_fffffff008071d84:
// 0xfffffff008071d84: add x3, sp, #0x50
add x3, sp, #0x50
.globl _n51_wifi_core_code_fffffff008071d88
_n51_wifi_core_code_fffffff008071d88:
// 0xfffffff008071d88: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff008071d8c
_n51_wifi_core_code_fffffff008071d8c:
// 0xfffffff008071d8c: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff008071d90
_n51_wifi_core_code_fffffff008071d90:
// 0xfffffff008071d90: ldr w8, [sp, #0x58]
ldr w8, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008071d94
_n51_wifi_core_code_fffffff008071d94:
// 0xfffffff008071d94: cbz w8, #0xfffffff008071dc8
cbz w8, _n51_wifi_core_code_fffffff008071dc8
.globl _n51_wifi_core_code_fffffff008071d98
_n51_wifi_core_code_fffffff008071d98:
// 0xfffffff008071d98: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008071d9c
_n51_wifi_core_code_fffffff008071d9c:
// 0xfffffff008071d9c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008071da0
_n51_wifi_core_code_fffffff008071da0:
// 0xfffffff008071da0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008071da4
_n51_wifi_core_code_fffffff008071da4:
// 0xfffffff008071da4: tbz w8, #0x1f, #0xfffffff008071eac
tbz w8, #0x1f, _n51_wifi_core_code_fffffff008071eac
.globl _n51_wifi_core_code_fffffff008071da8
_n51_wifi_core_code_fffffff008071da8:
// 0xfffffff008071da8: ldr w8, [sp, #0x90]
ldr w8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071dac
_n51_wifi_core_code_fffffff008071dac:
// 0xfffffff008071dac: ldr w9, [sp, #0x80]
ldr w9, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008071db0
_n51_wifi_core_code_fffffff008071db0:
// 0xfffffff008071db0: orr w8, w8, #7
orr w8, w8, #7
.globl _n51_wifi_core_code_fffffff008071db4
_n51_wifi_core_code_fffffff008071db4:
// 0xfffffff008071db4: str w8, [sp, #0x90]
str w8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071db8
_n51_wifi_core_code_fffffff008071db8:
// 0xfffffff008071db8: cmp w9, w20
cmp w9, w20
.globl _n51_wifi_core_code_fffffff008071dbc
_n51_wifi_core_code_fffffff008071dbc:
// 0xfffffff008071dbc: b.ne #0xfffffff008071dc8
b.ne _n51_wifi_core_code_fffffff008071dc8
.globl _n51_wifi_core_code_fffffff008071dc0
_n51_wifi_core_code_fffffff008071dc0:
// 0xfffffff008071dc0: sub w8, w25, #1
sub w8, w25, #1
.globl _n51_wifi_core_code_fffffff008071dc4
_n51_wifi_core_code_fffffff008071dc4:
// 0xfffffff008071dc4: str w8, [sp, #0x80]
str w8, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008071dc8
_n51_wifi_core_code_fffffff008071dc8:
// 0xfffffff008071dc8: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008071dcc
_n51_wifi_core_code_fffffff008071dcc:
// 0xfffffff008071dcc: add x8, x8, #0x9a8
adrp x8, L_n51_commander_const_fffffff0070439a8@PAGE
add x8, x8, L_n51_commander_const_fffffff0070439a8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071dd0
_n51_wifi_core_code_fffffff008071dd0:
// 0xfffffff008071dd0: ldp q0, q1, [x8]
ldp q0, q1, [x8]
.globl _n51_wifi_core_code_fffffff008071dd4
_n51_wifi_core_code_fffffff008071dd4:
// 0xfffffff008071dd4: stp q0, q1, [sp, #0x50]
stp q0, q1, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008071dd8
_n51_wifi_core_code_fffffff008071dd8:
// 0xfffffff008071dd8: ldr x1, [x19, #0x90]
ldr x1, [x19, #0x90]
.globl _n51_wifi_core_code_fffffff008071ddc
_n51_wifi_core_code_fffffff008071ddc:
// 0xfffffff008071ddc: ldr x0, [x19, #0x70]
ldr x0, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008071de0
_n51_wifi_core_code_fffffff008071de0:
// 0xfffffff008071de0: add x3, sp, #0x50
add x3, sp, #0x50
.globl _n51_wifi_core_code_fffffff008071de4
_n51_wifi_core_code_fffffff008071de4:
// 0xfffffff008071de4: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff008071de8
_n51_wifi_core_code_fffffff008071de8:
// 0xfffffff008071de8: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff008071dec
_n51_wifi_core_code_fffffff008071dec:
// 0xfffffff008071dec: ldr w8, [sp, #0x58]
ldr w8, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008071df0
_n51_wifi_core_code_fffffff008071df0:
// 0xfffffff008071df0: cbz w8, #0xfffffff008071e48
cbz w8, _n51_wifi_core_code_fffffff008071e48
.globl _n51_wifi_core_code_fffffff008071df4
_n51_wifi_core_code_fffffff008071df4:
// 0xfffffff008071df4: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008071df8
_n51_wifi_core_code_fffffff008071df8:
// 0xfffffff008071df8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008071dfc
_n51_wifi_core_code_fffffff008071dfc:
// 0xfffffff008071dfc: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008071e00
_n51_wifi_core_code_fffffff008071e00:
// 0xfffffff008071e00: tbz w8, #0x1f, #0xfffffff008071f1c
tbz w8, #0x1f, _n51_wifi_core_code_fffffff008071f1c
.globl _n51_wifi_core_code_fffffff008071e04
_n51_wifi_core_code_fffffff008071e04:
// 0xfffffff008071e04: ldr w8, [sp, #0x90]
ldr w8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071e08
_n51_wifi_core_code_fffffff008071e08:
// 0xfffffff008071e08: orr w8, w8, #1
orr w8, w8, #1
.globl _n51_wifi_core_code_fffffff008071e0c
_n51_wifi_core_code_fffffff008071e0c:
// 0xfffffff008071e0c: str w8, [sp, #0x90]
str w8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071e10
_n51_wifi_core_code_fffffff008071e10:
// 0xfffffff008071e10: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008071e14
_n51_wifi_core_code_fffffff008071e14:
// 0xfffffff008071e14: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008071e18
_n51_wifi_core_code_fffffff008071e18:
// 0xfffffff008071e18: ldr x8, [x8, #0x540]
ldr x8, [x8, #1352]
.globl _n51_wifi_core_code_fffffff008071e1c
_n51_wifi_core_code_fffffff008071e1c:
// 0xfffffff008071e1c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008071e20
_n51_wifi_core_code_fffffff008071e20:
// 0xfffffff008071e20: cbz w0, #0xfffffff008071e30
cbz w0, _n51_wifi_core_code_fffffff008071e30
.globl _n51_wifi_core_code_fffffff008071e24
_n51_wifi_core_code_fffffff008071e24:
// 0xfffffff008071e24: ldr w8, [sp, #0x90]
ldr w8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071e28
_n51_wifi_core_code_fffffff008071e28:
// 0xfffffff008071e28: orr w8, w8, #6
orr w8, w8, #6
.globl _n51_wifi_core_code_fffffff008071e2c
_n51_wifi_core_code_fffffff008071e2c:
// 0xfffffff008071e2c: str w8, [sp, #0x90]
str w8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008071e30
_n51_wifi_core_code_fffffff008071e30:
// 0xfffffff008071e30: ldr w8, [sp, #0x80]
ldr w8, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008071e34
_n51_wifi_core_code_fffffff008071e34:
// 0xfffffff008071e34: cmp w8, w20
cmp w8, w20
.globl _n51_wifi_core_code_fffffff008071e38
_n51_wifi_core_code_fffffff008071e38:
// 0xfffffff008071e38: b.ne #0xfffffff008071e54
b.ne _n51_wifi_core_code_fffffff008071e54
.globl _n51_wifi_core_code_fffffff008071e3c
_n51_wifi_core_code_fffffff008071e3c:
// 0xfffffff008071e3c: sub w8, w25, #2
sub w8, w25, #2
.globl _n51_wifi_core_code_fffffff008071e40
_n51_wifi_core_code_fffffff008071e40:
// 0xfffffff008071e40: str w8, [sp, #0x80]
str w8, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008071e44
_n51_wifi_core_code_fffffff008071e44:
// 0xfffffff008071e44: b #0xfffffff008071e54
b _n51_wifi_core_code_fffffff008071e54
.globl _n51_wifi_core_code_fffffff008071e48
_n51_wifi_core_code_fffffff008071e48:
// 0xfffffff008071e48: ldr w8, [sp, #0x80]
ldr w8, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008071e4c
_n51_wifi_core_code_fffffff008071e4c:
// 0xfffffff008071e4c: cmp w8, w20
cmp w8, w20
.globl _n51_wifi_core_code_fffffff008071e50
_n51_wifi_core_code_fffffff008071e50:
// 0xfffffff008071e50: b.eq #0xfffffff008071e80
b.eq _n51_wifi_core_code_fffffff008071e80
.globl _n51_wifi_core_code_fffffff008071e54
_n51_wifi_core_code_fffffff008071e54:
// 0xfffffff008071e54: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff008071e58
_n51_wifi_core_code_fffffff008071e58:
// 0xfffffff008071e58: add x1, sp, #0x80
add x1, sp, #0x80
.globl _n51_wifi_core_code_fffffff008071e5c
_n51_wifi_core_code_fffffff008071e5c:
// 0xfffffff008071e5c: bl #0xfffffff008030ce0
bl _n51_wifi_core_code_fffffff008030ce0
.globl _n51_wifi_core_code_fffffff008071e60
_n51_wifi_core_code_fffffff008071e60:
// 0xfffffff008071e60: cbz w0, #0xfffffff008071e80
cbz w0, _n51_wifi_core_code_fffffff008071e80
.globl _n51_wifi_core_code_fffffff008071e64
_n51_wifi_core_code_fffffff008071e64:
// 0xfffffff008071e64: ldr x20, [x19, #0xe0]
ldr x20, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008071e68
_n51_wifi_core_code_fffffff008071e68:
// 0xfffffff008071e68: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff008071e6c
_n51_wifi_core_code_fffffff008071e6c:
// 0xfffffff008071e6c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008071e70
_n51_wifi_core_code_fffffff008071e70:
// 0xfffffff008071e70: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008071e74
_n51_wifi_core_code_fffffff008071e74:
// 0xfffffff008071e74: b.ge #0xfffffff008071f8c
b.ge _n51_wifi_core_code_fffffff008071f8c
.globl _n51_wifi_core_code_fffffff008071e78
_n51_wifi_core_code_fffffff008071e78:
// 0xfffffff008071e78: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071e7c
_n51_wifi_core_code_fffffff008071e7c:
// 0xfffffff008071e7c: bl #0xfffffff008072550
bl _n51_wifi_core_code_fffffff008072550
.globl _n51_wifi_core_code_fffffff008071e80
_n51_wifi_core_code_fffffff008071e80:
// 0xfffffff008071e80: strb wzr, [x19, #0xf0]
strb wzr, [x19, #0xf0]
.globl _n51_wifi_core_code_fffffff008071e84
_n51_wifi_core_code_fffffff008071e84:
// 0xfffffff008071e84: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008071e88
_n51_wifi_core_code_fffffff008071e88:
// 0xfffffff008071e88: bl #0xfffffff008072114
bl _n51_wifi_core_code_fffffff008072114
.globl _n51_wifi_core_code_fffffff008071e8c
_n51_wifi_core_code_fffffff008071e8c:
// 0xfffffff008071e8c: ldp x29, x30, [sp, #0x100]
ldp x29, x30, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff008071e90
_n51_wifi_core_code_fffffff008071e90:
// 0xfffffff008071e90: ldp x20, x19, [sp, #0xf0]
ldp x20, x19, [sp, #0xf0]
.globl _n51_wifi_core_code_fffffff008071e94
_n51_wifi_core_code_fffffff008071e94:
// 0xfffffff008071e94: ldp x22, x21, [sp, #0xe0]
ldp x22, x21, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008071e98
_n51_wifi_core_code_fffffff008071e98:
// 0xfffffff008071e98: ldp x24, x23, [sp, #0xd0]
ldp x24, x23, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff008071e9c
_n51_wifi_core_code_fffffff008071e9c:
// 0xfffffff008071e9c: ldp x26, x25, [sp, #0xc0]
ldp x26, x25, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff008071ea0
_n51_wifi_core_code_fffffff008071ea0:
// 0xfffffff008071ea0: ldp x28, x27, [sp, #0xb0]
ldp x28, x27, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff008071ea4
_n51_wifi_core_code_fffffff008071ea4:
// 0xfffffff008071ea4: add sp, sp, #0x110
add sp, sp, #0x110
.globl _n51_wifi_core_code_fffffff008071ea8
_n51_wifi_core_code_fffffff008071ea8:
// 0xfffffff008071ea8: ret 
ret 
.globl _n51_wifi_core_code_fffffff008071eac
_n51_wifi_core_code_fffffff008071eac:
// 0xfffffff008071eac: ldp x9, x8, [sp, #0x60]
ldp x9, x8, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008071eb0
_n51_wifi_core_code_fffffff008071eb0:
// 0xfffffff008071eb0: lsr x10, x8, #9
lsr x10, x8, #9
.globl _n51_wifi_core_code_fffffff008071eb4
_n51_wifi_core_code_fffffff008071eb4:
// 0xfffffff008071eb4: mov x11, #0x5a53
mov x11, #0x5a53
.globl _n51_wifi_core_code_fffffff008071eb8
_n51_wifi_core_code_fffffff008071eb8:
// 0xfffffff008071eb8: movk x11, #0xa09b, lsl #16
movk x11, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff008071ebc
_n51_wifi_core_code_fffffff008071ebc:
// 0xfffffff008071ebc: movk x11, #0xb82f, lsl #32
movk x11, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff008071ec0
_n51_wifi_core_code_fffffff008071ec0:
// 0xfffffff008071ec0: movk x11, #0x44, lsl #48
movk x11, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff008071ec4
_n51_wifi_core_code_fffffff008071ec4:
// 0xfffffff008071ec4: umulh x10, x10, x11
umulh x10, x10, x11
.globl _n51_wifi_core_code_fffffff008071ec8
_n51_wifi_core_code_fffffff008071ec8:
// 0xfffffff008071ec8: lsr x10, x10, #0xb
lsr x10, x10, #0xb
.globl _n51_wifi_core_code_fffffff008071ecc
_n51_wifi_core_code_fffffff008071ecc:
// 0xfffffff008071ecc: mov x11, #-0xca00
mov x11, #-0xca00
.globl _n51_wifi_core_code_fffffff008071ed0
_n51_wifi_core_code_fffffff008071ed0:
// 0xfffffff008071ed0: movk x11, #0xc465, lsl #16
movk x11, #0xc465, lsl #16
.globl _n51_wifi_core_code_fffffff008071ed4
_n51_wifi_core_code_fffffff008071ed4:
// 0xfffffff008071ed4: madd x8, x10, x11, x8
madd x8, x10, x11, x8
.globl _n51_wifi_core_code_fffffff008071ed8
_n51_wifi_core_code_fffffff008071ed8:
// 0xfffffff008071ed8: lsr x8, x8, #3
lsr x8, x8, #3
.globl _n51_wifi_core_code_fffffff008071edc
_n51_wifi_core_code_fffffff008071edc:
// 0xfffffff008071edc: mov x11, #0xf7cf
mov x11, #0xf7cf
.globl _n51_wifi_core_code_fffffff008071ee0
_n51_wifi_core_code_fffffff008071ee0:
// 0xfffffff008071ee0: movk x11, #0xe353, lsl #16
movk x11, #0xe353, lsl #16
.globl _n51_wifi_core_code_fffffff008071ee4
_n51_wifi_core_code_fffffff008071ee4:
// 0xfffffff008071ee4: movk x11, #0x9ba5, lsl #32
movk x11, #0x9ba5, lsl #32
.globl _n51_wifi_core_code_fffffff008071ee8
_n51_wifi_core_code_fffffff008071ee8:
// 0xfffffff008071ee8: movk x11, #0x20c4, lsl #48
movk x11, #0x20c4, lsl #48
.globl _n51_wifi_core_code_fffffff008071eec
_n51_wifi_core_code_fffffff008071eec:
// 0xfffffff008071eec: umulh x8, x8, x11
umulh x8, x8, x11
.globl _n51_wifi_core_code_fffffff008071ef0
_n51_wifi_core_code_fffffff008071ef0:
// 0xfffffff008071ef0: lsr x8, x8, #4
lsr x8, x8, #4
.globl _n51_wifi_core_code_fffffff008071ef4
_n51_wifi_core_code_fffffff008071ef4:
// 0xfffffff008071ef4: mov w11, #0x4fe
mov w11, #0x4fe
.globl _n51_wifi_core_code_fffffff008071ef8
_n51_wifi_core_code_fffffff008071ef8:
// 0xfffffff008071ef8: adrp x12, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071efc
_n51_wifi_core_code_fffffff008071efc:
// 0xfffffff008071efc: add x12, x12, #0xa10
adrp x12, L_n51_commander_string_fffffff00725ea10@PAGE
add x12, x12, L_n51_commander_string_fffffff00725ea10@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071f00
_n51_wifi_core_code_fffffff008071f00:
// 0xfffffff008071f00: stp x12, x11, [sp]
stp x12, x11, [sp]
.globl _n51_wifi_core_code_fffffff008071f04
_n51_wifi_core_code_fffffff008071f04:
// 0xfffffff008071f04: stp x9, x10, [sp, #0x10]
stp x9, x10, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071f08
_n51_wifi_core_code_fffffff008071f08:
// 0xfffffff008071f08: str x8, [sp, #0x20]
str x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008071f0c
_n51_wifi_core_code_fffffff008071f0c:
// 0xfffffff008071f0c: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071f10
_n51_wifi_core_code_fffffff008071f10:
// 0xfffffff008071f10: add x1, x1, #0xa6e
adrp x1, L_n51_commander_string_fffffff00725ea6e@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ea6e@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071f14
_n51_wifi_core_code_fffffff008071f14:
// 0xfffffff008071f14: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff008071f18
_n51_wifi_core_code_fffffff008071f18:
// 0xfffffff008071f18: b #0xfffffff008071da8
b _n51_wifi_core_code_fffffff008071da8
.globl _n51_wifi_core_code_fffffff008071f1c
_n51_wifi_core_code_fffffff008071f1c:
// 0xfffffff008071f1c: ldp x9, x8, [sp, #0x60]
ldp x9, x8, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008071f20
_n51_wifi_core_code_fffffff008071f20:
// 0xfffffff008071f20: lsr x10, x8, #9
lsr x10, x8, #9
.globl _n51_wifi_core_code_fffffff008071f24
_n51_wifi_core_code_fffffff008071f24:
// 0xfffffff008071f24: mov x11, #0x5a53
mov x11, #0x5a53
.globl _n51_wifi_core_code_fffffff008071f28
_n51_wifi_core_code_fffffff008071f28:
// 0xfffffff008071f28: movk x11, #0xa09b, lsl #16
movk x11, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff008071f2c
_n51_wifi_core_code_fffffff008071f2c:
// 0xfffffff008071f2c: movk x11, #0xb82f, lsl #32
movk x11, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff008071f30
_n51_wifi_core_code_fffffff008071f30:
// 0xfffffff008071f30: movk x11, #0x44, lsl #48
movk x11, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff008071f34
_n51_wifi_core_code_fffffff008071f34:
// 0xfffffff008071f34: umulh x10, x10, x11
umulh x10, x10, x11
.globl _n51_wifi_core_code_fffffff008071f38
_n51_wifi_core_code_fffffff008071f38:
// 0xfffffff008071f38: lsr x10, x10, #0xb
lsr x10, x10, #0xb
.globl _n51_wifi_core_code_fffffff008071f3c
_n51_wifi_core_code_fffffff008071f3c:
// 0xfffffff008071f3c: mov x11, #-0xca00
mov x11, #-0xca00
.globl _n51_wifi_core_code_fffffff008071f40
_n51_wifi_core_code_fffffff008071f40:
// 0xfffffff008071f40: movk x11, #0xc465, lsl #16
movk x11, #0xc465, lsl #16
.globl _n51_wifi_core_code_fffffff008071f44
_n51_wifi_core_code_fffffff008071f44:
// 0xfffffff008071f44: madd x8, x10, x11, x8
madd x8, x10, x11, x8
.globl _n51_wifi_core_code_fffffff008071f48
_n51_wifi_core_code_fffffff008071f48:
// 0xfffffff008071f48: lsr x8, x8, #3
lsr x8, x8, #3
.globl _n51_wifi_core_code_fffffff008071f4c
_n51_wifi_core_code_fffffff008071f4c:
// 0xfffffff008071f4c: mov x11, #0xf7cf
mov x11, #0xf7cf
.globl _n51_wifi_core_code_fffffff008071f50
_n51_wifi_core_code_fffffff008071f50:
// 0xfffffff008071f50: movk x11, #0xe353, lsl #16
movk x11, #0xe353, lsl #16
.globl _n51_wifi_core_code_fffffff008071f54
_n51_wifi_core_code_fffffff008071f54:
// 0xfffffff008071f54: movk x11, #0x9ba5, lsl #32
movk x11, #0x9ba5, lsl #32
.globl _n51_wifi_core_code_fffffff008071f58
_n51_wifi_core_code_fffffff008071f58:
// 0xfffffff008071f58: movk x11, #0x20c4, lsl #48
movk x11, #0x20c4, lsl #48
.globl _n51_wifi_core_code_fffffff008071f5c
_n51_wifi_core_code_fffffff008071f5c:
// 0xfffffff008071f5c: umulh x8, x8, x11
umulh x8, x8, x11
.globl _n51_wifi_core_code_fffffff008071f60
_n51_wifi_core_code_fffffff008071f60:
// 0xfffffff008071f60: lsr x8, x8, #4
lsr x8, x8, #4
.globl _n51_wifi_core_code_fffffff008071f64
_n51_wifi_core_code_fffffff008071f64:
// 0xfffffff008071f64: mov w11, #0x512
mov w11, #0x512
.globl _n51_wifi_core_code_fffffff008071f68
_n51_wifi_core_code_fffffff008071f68:
// 0xfffffff008071f68: adrp x12, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071f6c
_n51_wifi_core_code_fffffff008071f6c:
// 0xfffffff008071f6c: add x12, x12, #0xa10
adrp x12, L_n51_commander_string_fffffff00725ea10@PAGE
add x12, x12, L_n51_commander_string_fffffff00725ea10@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071f70
_n51_wifi_core_code_fffffff008071f70:
// 0xfffffff008071f70: stp x12, x11, [sp]
stp x12, x11, [sp]
.globl _n51_wifi_core_code_fffffff008071f74
_n51_wifi_core_code_fffffff008071f74:
// 0xfffffff008071f74: stp x9, x10, [sp, #0x10]
stp x9, x10, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008071f78
_n51_wifi_core_code_fffffff008071f78:
// 0xfffffff008071f78: str x8, [sp, #0x20]
str x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008071f7c
_n51_wifi_core_code_fffffff008071f7c:
// 0xfffffff008071f7c: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071f80
_n51_wifi_core_code_fffffff008071f80:
// 0xfffffff008071f80: add x1, x1, #0xab0
adrp x1, L_n51_commander_string_fffffff00725eab0@PAGE
add x1, x1, L_n51_commander_string_fffffff00725eab0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071f84
_n51_wifi_core_code_fffffff008071f84:
// 0xfffffff008071f84: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff008071f88
_n51_wifi_core_code_fffffff008071f88:
// 0xfffffff008071f88: b #0xfffffff008071e04
b _n51_wifi_core_code_fffffff008071e04
.globl _n51_wifi_core_code_fffffff008071f8c
_n51_wifi_core_code_fffffff008071f8c:
// 0xfffffff008071f8c: ldr x8, [x19, #0xc0]
ldr x8, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff008071f90
_n51_wifi_core_code_fffffff008071f90:
// 0xfffffff008071f90: ldr x9, [x8]
ldr x9, [x8]
.globl _n51_wifi_core_code_fffffff008071f94
_n51_wifi_core_code_fffffff008071f94:
// 0xfffffff008071f94: ldr x9, [x9, #0x468]
ldr x9, [x9, #1136]
.globl _n51_wifi_core_code_fffffff008071f98
_n51_wifi_core_code_fffffff008071f98:
// 0xfffffff008071f98: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008071f9c
_n51_wifi_core_code_fffffff008071f9c:
// 0xfffffff008071f9c: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008071fa0
_n51_wifi_core_code_fffffff008071fa0:
// 0xfffffff008071fa0: blr x9
blr x9
.globl _n51_wifi_core_code_fffffff008071fa4
_n51_wifi_core_code_fffffff008071fa4:
// 0xfffffff008071fa4: mov w8, #0x523
mov w8, #0x523
.globl _n51_wifi_core_code_fffffff008071fa8
_n51_wifi_core_code_fffffff008071fa8:
// 0xfffffff008071fa8: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071fac
_n51_wifi_core_code_fffffff008071fac:
// 0xfffffff008071fac: add x9, x9, #0xa10
adrp x9, L_n51_commander_string_fffffff00725ea10@PAGE
add x9, x9, L_n51_commander_string_fffffff00725ea10@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071fb0
_n51_wifi_core_code_fffffff008071fb0:
// 0xfffffff008071fb0: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008071fb4
_n51_wifi_core_code_fffffff008071fb4:
// 0xfffffff008071fb4: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008071fb8
_n51_wifi_core_code_fffffff008071fb8:
// 0xfffffff008071fb8: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008071fbc
_n51_wifi_core_code_fffffff008071fbc:
// 0xfffffff008071fbc: add x1, x1, #0xaf1
adrp x1, L_n51_commander_string_fffffff00725eaf1@PAGE
add x1, x1, L_n51_commander_string_fffffff00725eaf1@PAGEOFF
.globl _n51_wifi_core_code_fffffff008071fc0
_n51_wifi_core_code_fffffff008071fc0:
// 0xfffffff008071fc0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008071fc4
_n51_wifi_core_code_fffffff008071fc4:
// 0xfffffff008071fc4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008071fc8
_n51_wifi_core_code_fffffff008071fc8:
// 0xfffffff008071fc8: b #0xfffffff008071e78
b _n51_wifi_core_code_fffffff008071e78
.globl _n51_wifi_core_code_fffffff008071fcc
_n51_wifi_core_code_fffffff008071fcc:
// 0xfffffff008071fcc: ldr w8, [x2, #0xc]
ldr w8, [x2, #0xc]
.globl _n51_wifi_core_code_fffffff008071fd0
_n51_wifi_core_code_fffffff008071fd0:
// 0xfffffff008071fd0: ldr w9, [x1, #0x88]
ldr w9, [x1, #0x88]
.globl _n51_wifi_core_code_fffffff008071fd4
_n51_wifi_core_code_fffffff008071fd4:
// 0xfffffff008071fd4: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff008071fd8
_n51_wifi_core_code_fffffff008071fd8:
// 0xfffffff008071fd8: b.ne #0xfffffff008071ff4
b.ne _n51_wifi_core_code_fffffff008071ff4
.globl _n51_wifi_core_code_fffffff008071fdc
_n51_wifi_core_code_fffffff008071fdc:
// 0xfffffff008071fdc: ldrh w8, [x2, #0x10]
ldrh w8, [x2, #0x10]
.globl _n51_wifi_core_code_fffffff008071fe0
_n51_wifi_core_code_fffffff008071fe0:
// 0xfffffff008071fe0: ldrh w9, [x1, #0xb0]
ldrh w9, [x1, #0xb0]
.globl _n51_wifi_core_code_fffffff008071fe4
_n51_wifi_core_code_fffffff008071fe4:
// 0xfffffff008071fe4: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff008071fe8
_n51_wifi_core_code_fffffff008071fe8:
// 0xfffffff008071fe8: b.ne #0xfffffff008071ff4
b.ne _n51_wifi_core_code_fffffff008071ff4
.globl _n51_wifi_core_code_fffffff008071fec
_n51_wifi_core_code_fffffff008071fec:
// 0xfffffff008071fec: mov w0, #4
mov w0, #4
.globl _n51_wifi_core_code_fffffff008071ff0
_n51_wifi_core_code_fffffff008071ff0:
// 0xfffffff008071ff0: ret 
ret 
.globl _n51_wifi_core_code_fffffff008071ff4
_n51_wifi_core_code_fffffff008071ff4:
// 0xfffffff008071ff4: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008071ff8
_n51_wifi_core_code_fffffff008071ff8:
// 0xfffffff008071ff8: ret 
ret 
.globl _n51_wifi_core_code_fffffff008071ffc
_n51_wifi_core_code_fffffff008071ffc:
// 0xfffffff008071ffc: ldr w8, [x2, #0xc]
ldr w8, [x2, #0xc]
.globl _n51_wifi_core_code_fffffff008072000
_n51_wifi_core_code_fffffff008072000:
// 0xfffffff008072000: ldr w9, [x1, #0x88]
ldr w9, [x1, #0x88]
.globl _n51_wifi_core_code_fffffff008072004
_n51_wifi_core_code_fffffff008072004:
// 0xfffffff008072004: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff008072008
_n51_wifi_core_code_fffffff008072008:
// 0xfffffff008072008: b.ne #0xfffffff008072024
b.ne _n51_wifi_core_code_fffffff008072024
.globl _n51_wifi_core_code_fffffff00807200c
_n51_wifi_core_code_fffffff00807200c:
// 0xfffffff00807200c: ldrh w8, [x2, #0x10]
ldrh w8, [x2, #0x10]
.globl _n51_wifi_core_code_fffffff008072010
_n51_wifi_core_code_fffffff008072010:
// 0xfffffff008072010: ldrh w9, [x1, #0xb0]
ldrh w9, [x1, #0xb0]
.globl _n51_wifi_core_code_fffffff008072014
_n51_wifi_core_code_fffffff008072014:
// 0xfffffff008072014: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff008072018
_n51_wifi_core_code_fffffff008072018:
// 0xfffffff008072018: b.ne #0xfffffff008072024
b.ne _n51_wifi_core_code_fffffff008072024
.globl _n51_wifi_core_code_fffffff00807201c
_n51_wifi_core_code_fffffff00807201c:
// 0xfffffff00807201c: mov w0, #2
mov w0, #2
.globl _n51_wifi_core_code_fffffff008072020
_n51_wifi_core_code_fffffff008072020:
// 0xfffffff008072020: ret 
ret 
.globl _n51_wifi_core_code_fffffff008072024
_n51_wifi_core_code_fffffff008072024:
// 0xfffffff008072024: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008072028
_n51_wifi_core_code_fffffff008072028:
// 0xfffffff008072028: ret 
ret 
.globl _n51_wifi_core_code_fffffff00807202c
_n51_wifi_core_code_fffffff00807202c:
// 0xfffffff00807202c: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008072030
_n51_wifi_core_code_fffffff008072030:
// 0xfffffff008072030: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072034
_n51_wifi_core_code_fffffff008072034:
// 0xfffffff008072034: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008072038
_n51_wifi_core_code_fffffff008072038:
// 0xfffffff008072038: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff00807203c
_n51_wifi_core_code_fffffff00807203c:
// 0xfffffff00807203c: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008072040
_n51_wifi_core_code_fffffff008072040:
// 0xfffffff008072040: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008072044
_n51_wifi_core_code_fffffff008072044:
// 0xfffffff008072044: mov w0, #0x108
mov w0, #0x108
.globl _n51_wifi_core_code_fffffff008072048
_n51_wifi_core_code_fffffff008072048:
// 0xfffffff008072048: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff00807204c
_n51_wifi_core_code_fffffff00807204c:
// 0xfffffff00807204c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008072050
_n51_wifi_core_code_fffffff008072050:
// 0xfffffff008072050: adrp x22, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008072054
_n51_wifi_core_code_fffffff008072054:
// 0xfffffff008072054: add x22, x22, #0xdd0
adrp x22, _n51_wifi_core_data_fffffff0088e4dd0@PAGE
add x22, x22, _n51_wifi_core_data_fffffff0088e4dd0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072058
_n51_wifi_core_code_fffffff008072058:
// 0xfffffff008072058: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff00807205c
_n51_wifi_core_code_fffffff00807205c:
// 0xfffffff00807205c: bl #0xfffffff007c712b4
bl __ZN9IOCommandC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008072060
_n51_wifi_core_code_fffffff008072060:
// 0xfffffff008072060: adrp x8, #0xfffffff007489000
nop
.globl _n51_wifi_core_code_fffffff008072064
_n51_wifi_core_code_fffffff008072064:
// 0xfffffff008072064: add x8, x8, #0xfb8
adrp x8, N51_WLAN_COMMAND_VTABLE@PAGE
add x8, x8, N51_WLAN_COMMAND_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072068
_n51_wifi_core_code_fffffff008072068:
// 0xfffffff008072068: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00807206c
_n51_wifi_core_code_fffffff00807206c:
// 0xfffffff00807206c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008072070
_n51_wifi_core_code_fffffff008072070:
// 0xfffffff008072070: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008072074
_n51_wifi_core_code_fffffff008072074:
// 0xfffffff008072074: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff008072078
_n51_wifi_core_code_fffffff008072078:
// 0xfffffff008072078: cbz x19, #0xfffffff0080720ac
cbz x19, _n51_wifi_core_code_fffffff0080720ac
.globl _n51_wifi_core_code_fffffff00807207c
_n51_wifi_core_code_fffffff00807207c:
// 0xfffffff00807207c: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008072080
_n51_wifi_core_code_fffffff008072080:
// 0xfffffff008072080: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff008072084
_n51_wifi_core_code_fffffff008072084:
// 0xfffffff008072084: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008072088
_n51_wifi_core_code_fffffff008072088:
// 0xfffffff008072088: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff00807208c
_n51_wifi_core_code_fffffff00807208c:
// 0xfffffff00807208c: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff008072090
_n51_wifi_core_code_fffffff008072090:
// 0xfffffff008072090: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008072094
_n51_wifi_core_code_fffffff008072094:
// 0xfffffff008072094: tbnz w0, #0, #0xfffffff0080720ac
tbnz w0, #0, _n51_wifi_core_code_fffffff0080720ac
.globl _n51_wifi_core_code_fffffff008072098
_n51_wifi_core_code_fffffff008072098:
// 0xfffffff008072098: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff00807209c
_n51_wifi_core_code_fffffff00807209c:
// 0xfffffff00807209c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080720a0
_n51_wifi_core_code_fffffff0080720a0:
// 0xfffffff0080720a0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080720a4
_n51_wifi_core_code_fffffff0080720a4:
// 0xfffffff0080720a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080720a8
_n51_wifi_core_code_fffffff0080720a8:
// 0xfffffff0080720a8: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff0080720ac
_n51_wifi_core_code_fffffff0080720ac:
// 0xfffffff0080720ac: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080720b0
_n51_wifi_core_code_fffffff0080720b0:
// 0xfffffff0080720b0: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080720b4
_n51_wifi_core_code_fffffff0080720b4:
// 0xfffffff0080720b4: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080720b8
_n51_wifi_core_code_fffffff0080720b8:
// 0xfffffff0080720b8: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff0080720bc
_n51_wifi_core_code_fffffff0080720bc:
// 0xfffffff0080720bc: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080720c0
_n51_wifi_core_code_fffffff0080720c0:
// 0xfffffff0080720c0: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff0080720c4
_n51_wifi_core_code_fffffff0080720c4:
// 0xfffffff0080720c4: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080720c8
_n51_wifi_core_code_fffffff0080720c8:
// 0xfffffff0080720c8: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080720cc
_n51_wifi_core_code_fffffff0080720cc:
// 0xfffffff0080720cc: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff0080720d0
_n51_wifi_core_code_fffffff0080720d0:
// 0xfffffff0080720d0: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff0080720d4
_n51_wifi_core_code_fffffff0080720d4:
// 0xfffffff0080720d4: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff0080720d8
_n51_wifi_core_code_fffffff0080720d8:
// 0xfffffff0080720d8: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080720dc
_n51_wifi_core_code_fffffff0080720dc:
// 0xfffffff0080720dc: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff0080720e0
_n51_wifi_core_code_fffffff0080720e0:
// 0xfffffff0080720e0: add x8, x19, w20, uxtw #3
add x8, x19, w20, uxtw #3
.globl _n51_wifi_core_code_fffffff0080720e4
_n51_wifi_core_code_fffffff0080720e4:
// 0xfffffff0080720e4: add x1, x8, #0x48
add x1, x8, #0x48
.globl _n51_wifi_core_code_fffffff0080720e8
_n51_wifi_core_code_fffffff0080720e8:
// 0xfffffff0080720e8: bl #0xfffffff00775f214
bl _absolutetime_to_nanoseconds
.globl _n51_wifi_core_code_fffffff0080720ec
_n51_wifi_core_code_fffffff0080720ec:
// 0xfffffff0080720ec: str w20, [x19, #0x70]
str w20, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff0080720f0
_n51_wifi_core_code_fffffff0080720f0:
// 0xfffffff0080720f0: add x8, x21, w20, uxtw #3
add x8, x21, w20, uxtw #3
.globl _n51_wifi_core_code_fffffff0080720f4
_n51_wifi_core_code_fffffff0080720f4:
// 0xfffffff0080720f4: ldr x0, [x8, #0x68]
ldr x0, [x8, #0x68]
.globl _n51_wifi_core_code_fffffff0080720f8
_n51_wifi_core_code_fffffff0080720f8:
// 0xfffffff0080720f8: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff0080720fc
_n51_wifi_core_code_fffffff0080720fc:
// 0xfffffff0080720fc: bl #0xfffffff0080532ac
bl _n51_wifi_core_code_fffffff0080532ac
.globl _n51_wifi_core_code_fffffff008072100
_n51_wifi_core_code_fffffff008072100:
// 0xfffffff008072100: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072104
_n51_wifi_core_code_fffffff008072104:
// 0xfffffff008072104: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008072108
_n51_wifi_core_code_fffffff008072108:
// 0xfffffff008072108: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00807210c
_n51_wifi_core_code_fffffff00807210c:
// 0xfffffff00807210c: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff008072110
_n51_wifi_core_code_fffffff008072110:
// 0xfffffff008072110: b #0xfffffff008072114
b _n51_wifi_core_code_fffffff008072114
.globl _n51_wifi_core_code_fffffff008072114
_n51_wifi_core_code_fffffff008072114:
// 0xfffffff008072114: ldrb w8, [x0, #0xf0]
ldrb w8, [x0, #0xf0]
.globl _n51_wifi_core_code_fffffff008072118
_n51_wifi_core_code_fffffff008072118:
// 0xfffffff008072118: cbz w8, #0xfffffff008072120
cbz w8, _n51_wifi_core_code_fffffff008072120
.globl _n51_wifi_core_code_fffffff00807211c
_n51_wifi_core_code_fffffff00807211c:
// 0xfffffff00807211c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008072120
_n51_wifi_core_code_fffffff008072120:
// 0xfffffff008072120: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008072124
_n51_wifi_core_code_fffffff008072124:
// 0xfffffff008072124: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072128
_n51_wifi_core_code_fffffff008072128:
// 0xfffffff008072128: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00807212c
_n51_wifi_core_code_fffffff00807212c:
// 0xfffffff00807212c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008072130
_n51_wifi_core_code_fffffff008072130:
// 0xfffffff008072130: ldr x8, [x0, #0x70]
ldr x8, [x0, #0x70]
.globl _n51_wifi_core_code_fffffff008072134
_n51_wifi_core_code_fffffff008072134:
// 0xfffffff008072134: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008072138
_n51_wifi_core_code_fffffff008072138:
// 0xfffffff008072138: cbnz w8, #0xfffffff008072154
cbnz w8, _n51_wifi_core_code_fffffff008072154
.globl _n51_wifi_core_code_fffffff00807213c
_n51_wifi_core_code_fffffff00807213c:
// 0xfffffff00807213c: ldr x8, [x19, #0x80]
ldr x8, [x19, #0x80]
.globl _n51_wifi_core_code_fffffff008072140
_n51_wifi_core_code_fffffff008072140:
// 0xfffffff008072140: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008072144
_n51_wifi_core_code_fffffff008072144:
// 0xfffffff008072144: cbnz w8, #0xfffffff008072154
cbnz w8, _n51_wifi_core_code_fffffff008072154
.globl _n51_wifi_core_code_fffffff008072148
_n51_wifi_core_code_fffffff008072148:
// 0xfffffff008072148: ldr x8, [x19, #0x78]
ldr x8, [x19, #0x78]
.globl _n51_wifi_core_code_fffffff00807214c
_n51_wifi_core_code_fffffff00807214c:
// 0xfffffff00807214c: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008072150
_n51_wifi_core_code_fffffff008072150:
// 0xfffffff008072150: cbz w8, #0xfffffff00807216c
cbz w8, _n51_wifi_core_code_fffffff00807216c
.globl _n51_wifi_core_code_fffffff008072154
_n51_wifi_core_code_fffffff008072154:
// 0xfffffff008072154: ldr x0, [x19, #0xe8]
ldr x0, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff008072158
_n51_wifi_core_code_fffffff008072158:
// 0xfffffff008072158: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00807215c
_n51_wifi_core_code_fffffff00807215c:
// 0xfffffff00807215c: ldr x8, [x8, #0xe8]
ldr x8, [x8, #240]
.globl _n51_wifi_core_code_fffffff008072160
_n51_wifi_core_code_fffffff008072160:
// 0xfffffff008072160: mov w1, #0x5dc
mov w1, #0x5dc
.globl _n51_wifi_core_code_fffffff008072164
_n51_wifi_core_code_fffffff008072164:
// 0xfffffff008072164: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008072168
_n51_wifi_core_code_fffffff008072168:
// 0xfffffff008072168: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff00807216c
_n51_wifi_core_code_fffffff00807216c:
// 0xfffffff00807216c: strb w8, [x19, #0xf0]
strb w8, [x19, #0xf0]
.globl _n51_wifi_core_code_fffffff008072170
_n51_wifi_core_code_fffffff008072170:
// 0xfffffff008072170: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072174
_n51_wifi_core_code_fffffff008072174:
// 0xfffffff008072174: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008072178
_n51_wifi_core_code_fffffff008072178:
// 0xfffffff008072178: ret 
ret 
.globl _n51_wifi_core_code_fffffff00807217c
_n51_wifi_core_code_fffffff00807217c:
// 0xfffffff00807217c: b #0xfffffff007c712ec
b __ZN9IOCommandD2Ev
.globl _n51_wifi_core_code_fffffff008072180
_n51_wifi_core_code_fffffff008072180:
// 0xfffffff008072180: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008072184
_n51_wifi_core_code_fffffff008072184:
// 0xfffffff008072184: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008072188
_n51_wifi_core_code_fffffff008072188:
// 0xfffffff008072188: bl #0xfffffff007c712ec
bl __ZN9IOCommandD2Ev
.globl _n51_wifi_core_code_fffffff00807218c
_n51_wifi_core_code_fffffff00807218c:
// 0xfffffff00807218c: mov w1, #0x108
mov w1, #0x108
.globl _n51_wifi_core_code_fffffff008072190
_n51_wifi_core_code_fffffff008072190:
// 0xfffffff008072190: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008072194
_n51_wifi_core_code_fffffff008072194:
// 0xfffffff008072194: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wifi_core_code_fffffff008072198
_n51_wifi_core_code_fffffff008072198:
// 0xfffffff008072198: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff00807219c
_n51_wifi_core_code_fffffff00807219c:
// 0xfffffff00807219c: add x0, x0, #0xdd0
adrp x0, _n51_wifi_core_data_fffffff0088e4dd0@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4dd0@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080721a0
_n51_wifi_core_code_fffffff0080721a0:
// 0xfffffff0080721a0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080721a4
_n51_wifi_core_code_fffffff0080721a4:
// 0xfffffff0080721a4: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080721a8
_n51_wifi_core_code_fffffff0080721a8:
// 0xfffffff0080721a8: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080721ac
_n51_wifi_core_code_fffffff0080721ac:
// 0xfffffff0080721ac: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080721b0
_n51_wifi_core_code_fffffff0080721b0:
// 0xfffffff0080721b0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080721b4
_n51_wifi_core_code_fffffff0080721b4:
// 0xfffffff0080721b4: ldr x0, [x0, #0xb8]
ldr x0, [x0, #0xb8]
.globl _n51_wifi_core_code_fffffff0080721b8
_n51_wifi_core_code_fffffff0080721b8:
// 0xfffffff0080721b8: cbz x0, #0xfffffff0080721cc
cbz x0, _n51_wifi_core_code_fffffff0080721cc
.globl _n51_wifi_core_code_fffffff0080721bc
_n51_wifi_core_code_fffffff0080721bc:
// 0xfffffff0080721bc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080721c0
_n51_wifi_core_code_fffffff0080721c0:
// 0xfffffff0080721c0: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080721c4
_n51_wifi_core_code_fffffff0080721c4:
// 0xfffffff0080721c4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080721c8
_n51_wifi_core_code_fffffff0080721c8:
// 0xfffffff0080721c8: str xzr, [x19, #0xb8]
str xzr, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff0080721cc
_n51_wifi_core_code_fffffff0080721cc:
// 0xfffffff0080721cc: adrp x8, #0xfffffff0073e5000
nop
.globl _n51_wifi_core_code_fffffff0080721d0
_n51_wifi_core_code_fffffff0080721d0:
// 0xfffffff0080721d0: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080721d4
_n51_wifi_core_code_fffffff0080721d4:
// 0xfffffff0080721d4: ldr x1, [x8, #0x898]
adrp x1, __ZN8OSObject4freeEv@GOTPAGE
ldr x1, [x1, __ZN8OSObject4freeEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080721d8
_n51_wifi_core_code_fffffff0080721d8:
// 0xfffffff0080721d8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080721dc
_n51_wifi_core_code_fffffff0080721dc:
// 0xfffffff0080721dc: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080721e0
_n51_wifi_core_code_fffffff0080721e0:
// 0xfffffff0080721e0: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080721e4
_n51_wifi_core_code_fffffff0080721e4:
// 0xfffffff0080721e4: br x1
br x1
.globl _n51_wifi_core_code_fffffff0080721e8
_n51_wifi_core_code_fffffff0080721e8:
// 0xfffffff0080721e8: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff0080721ec
_n51_wifi_core_code_fffffff0080721ec:
// 0xfffffff0080721ec: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080721f0
_n51_wifi_core_code_fffffff0080721f0:
// 0xfffffff0080721f0: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080721f4
_n51_wifi_core_code_fffffff0080721f4:
// 0xfffffff0080721f4: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080721f8
_n51_wifi_core_code_fffffff0080721f8:
// 0xfffffff0080721f8: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080721fc
_n51_wifi_core_code_fffffff0080721fc:
// 0xfffffff0080721fc: mov x21, x2
mov x21, x2
.globl _n51_wifi_core_code_fffffff008072200
_n51_wifi_core_code_fffffff008072200:
// 0xfffffff008072200: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008072204
_n51_wifi_core_code_fffffff008072204:
// 0xfffffff008072204: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008072208
_n51_wifi_core_code_fffffff008072208:
// 0xfffffff008072208: adrp x8, #0xfffffff0073e5000
nop
.globl _n51_wifi_core_code_fffffff00807220c
_n51_wifi_core_code_fffffff00807220c:
// 0xfffffff00807220c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008072210
_n51_wifi_core_code_fffffff008072210:
// 0xfffffff008072210: ldr x8, [x8, #0x890]
adrp x8, __ZN9IOCommand4initEv@GOTPAGE
ldr x8, [x8, __ZN9IOCommand4initEv@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008072214
_n51_wifi_core_code_fffffff008072214:
// 0xfffffff008072214: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008072218
_n51_wifi_core_code_fffffff008072218:
// 0xfffffff008072218: cbz w0, #0xfffffff008072270
cbz w0, _n51_wifi_core_code_fffffff008072270
.globl _n51_wifi_core_code_fffffff00807221c
_n51_wifi_core_code_fffffff00807221c:
// 0xfffffff00807221c: add x1, x21, #0x10
add x1, x21, #0x10
.globl _n51_wifi_core_code_fffffff008072220
_n51_wifi_core_code_fffffff008072220:
// 0xfffffff008072220: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff008072224
_n51_wifi_core_code_fffffff008072224:
// 0xfffffff008072224: ldr x8, [x8, #0x590]
ldr x8, [x8, #1432]
.globl _n51_wifi_core_code_fffffff008072228
_n51_wifi_core_code_fffffff008072228:
// 0xfffffff008072228: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00807222c
_n51_wifi_core_code_fffffff00807222c:
// 0xfffffff00807222c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008072230
_n51_wifi_core_code_fffffff008072230:
// 0xfffffff008072230: str x0, [x19, #0xb8]
str x0, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff008072234
_n51_wifi_core_code_fffffff008072234:
// 0xfffffff008072234: cbz x0, #0xfffffff008072240
cbz x0, _n51_wifi_core_code_fffffff008072240
.globl _n51_wifi_core_code_fffffff008072238
_n51_wifi_core_code_fffffff008072238:
// 0xfffffff008072238: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff00807223c
_n51_wifi_core_code_fffffff00807223c:
// 0xfffffff00807223c: b #0xfffffff008072270
b _n51_wifi_core_code_fffffff008072270
.globl _n51_wifi_core_code_fffffff008072240
_n51_wifi_core_code_fffffff008072240:
// 0xfffffff008072240: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff008072244
_n51_wifi_core_code_fffffff008072244:
// 0xfffffff008072244: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff008072248
_n51_wifi_core_code_fffffff008072248:
// 0xfffffff008072248: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00807224c
_n51_wifi_core_code_fffffff00807224c:
// 0xfffffff00807224c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008072250
_n51_wifi_core_code_fffffff008072250:
// 0xfffffff008072250: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff008072254
_n51_wifi_core_code_fffffff008072254:
// 0xfffffff008072254: adrp x8, #0xfffffff0071af000
nop
.globl _n51_wifi_core_code_fffffff008072258
_n51_wifi_core_code_fffffff008072258:
// 0xfffffff008072258: add x8, x8, #0x888
adrp x8, L_n51_commander_string_fffffff0071af888@PAGE
add x8, x8, L_n51_commander_string_fffffff0071af888@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807225c
_n51_wifi_core_code_fffffff00807225c:
// 0xfffffff00807225c: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff008072260
_n51_wifi_core_code_fffffff008072260:
// 0xfffffff008072260: adrp x0, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072264
_n51_wifi_core_code_fffffff008072264:
// 0xfffffff008072264: add x0, x0, #0x9b5
adrp x0, L_n51_commander_string_fffffff00725e9b5@PAGE
add x0, x0, L_n51_commander_string_fffffff00725e9b5@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072268
_n51_wifi_core_code_fffffff008072268:
// 0xfffffff008072268: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff00807226c
_n51_wifi_core_code_fffffff00807226c:
// 0xfffffff00807226c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008072270
_n51_wifi_core_code_fffffff008072270:
// 0xfffffff008072270: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008072274
_n51_wifi_core_code_fffffff008072274:
// 0xfffffff008072274: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008072278
_n51_wifi_core_code_fffffff008072278:
// 0xfffffff008072278: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00807227c
_n51_wifi_core_code_fffffff00807227c:
// 0xfffffff00807227c: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff008072280
_n51_wifi_core_code_fffffff008072280:
// 0xfffffff008072280: ret 
ret 
.globl _n51_wifi_core_code_fffffff008072284
_n51_wifi_core_code_fffffff008072284:
// 0xfffffff008072284: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff008072288
_n51_wifi_core_code_fffffff008072288:
// 0xfffffff008072288: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00807228c
_n51_wifi_core_code_fffffff00807228c:
// 0xfffffff00807228c: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008072290
_n51_wifi_core_code_fffffff008072290:
// 0xfffffff008072290: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008072294
_n51_wifi_core_code_fffffff008072294:
// 0xfffffff008072294: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008072298
_n51_wifi_core_code_fffffff008072298:
// 0xfffffff008072298: str xzr, [sp, #8]
str xzr, [sp, #8]
.globl _n51_wifi_core_code_fffffff00807229c
_n51_wifi_core_code_fffffff00807229c:
// 0xfffffff00807229c: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff0080722a0
_n51_wifi_core_code_fffffff0080722a0:
// 0xfffffff0080722a0: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_core_code_fffffff0080722a4
_n51_wifi_core_code_fffffff0080722a4:
// 0xfffffff0080722a4: bl #0xfffffff00775f214
bl _absolutetime_to_nanoseconds
.globl _n51_wifi_core_code_fffffff0080722a8
_n51_wifi_core_code_fffffff0080722a8:
// 0xfffffff0080722a8: ldr x8, [sp, #8]
ldr x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080722ac
_n51_wifi_core_code_fffffff0080722ac:
// 0xfffffff0080722ac: ldr w9, [x19, #0x70]
ldr w9, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff0080722b0
_n51_wifi_core_code_fffffff0080722b0:
// 0xfffffff0080722b0: add x9, x19, x9, lsl #3
add x9, x19, x9, lsl #3
.globl _n51_wifi_core_code_fffffff0080722b4
_n51_wifi_core_code_fffffff0080722b4:
// 0xfffffff0080722b4: ldr x9, [x9, #0x48]
ldr x9, [x9, #0x48]
.globl _n51_wifi_core_code_fffffff0080722b8
_n51_wifi_core_code_fffffff0080722b8:
// 0xfffffff0080722b8: sub x8, x8, x9
sub x8, x8, x9
.globl _n51_wifi_core_code_fffffff0080722bc
_n51_wifi_core_code_fffffff0080722bc:
// 0xfffffff0080722bc: mov x9, #0x34db
mov x9, #0x34db
.globl _n51_wifi_core_code_fffffff0080722c0
_n51_wifi_core_code_fffffff0080722c0:
// 0xfffffff0080722c0: movk x9, #0xd7b6, lsl #16
movk x9, #0xd7b6, lsl #16
.globl _n51_wifi_core_code_fffffff0080722c4
_n51_wifi_core_code_fffffff0080722c4:
// 0xfffffff0080722c4: movk x9, #0xde82, lsl #32
movk x9, #0xde82, lsl #32
.globl _n51_wifi_core_code_fffffff0080722c8
_n51_wifi_core_code_fffffff0080722c8:
// 0xfffffff0080722c8: movk x9, #0x431b, lsl #48
movk x9, #0x431b, lsl #48
.globl _n51_wifi_core_code_fffffff0080722cc
_n51_wifi_core_code_fffffff0080722cc:
// 0xfffffff0080722cc: umulh x8, x8, x9
umulh x8, x8, x9
.globl _n51_wifi_core_code_fffffff0080722d0
_n51_wifi_core_code_fffffff0080722d0:
// 0xfffffff0080722d0: lsr x0, x8, #0x12
lsr x0, x8, #0x12
.globl _n51_wifi_core_code_fffffff0080722d4
_n51_wifi_core_code_fffffff0080722d4:
// 0xfffffff0080722d4: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080722d8
_n51_wifi_core_code_fffffff0080722d8:
// 0xfffffff0080722d8: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080722dc
_n51_wifi_core_code_fffffff0080722dc:
// 0xfffffff0080722dc: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080722e0
_n51_wifi_core_code_fffffff0080722e0:
// 0xfffffff0080722e0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080722e4
_n51_wifi_core_code_fffffff0080722e4:
// 0xfffffff0080722e4: sub sp, sp, #0x160
sub sp, sp, #0x160
.globl _n51_wifi_core_code_fffffff0080722e8
_n51_wifi_core_code_fffffff0080722e8:
// 0xfffffff0080722e8: stp x28, x27, [sp, #0x100]
stp x28, x27, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff0080722ec
_n51_wifi_core_code_fffffff0080722ec:
// 0xfffffff0080722ec: stp x26, x25, [sp, #0x110]
stp x26, x25, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff0080722f0
_n51_wifi_core_code_fffffff0080722f0:
// 0xfffffff0080722f0: stp x24, x23, [sp, #0x120]
stp x24, x23, [sp, #0x120]
.globl _n51_wifi_core_code_fffffff0080722f4
_n51_wifi_core_code_fffffff0080722f4:
// 0xfffffff0080722f4: stp x22, x21, [sp, #0x130]
stp x22, x21, [sp, #0x130]
.globl _n51_wifi_core_code_fffffff0080722f8
_n51_wifi_core_code_fffffff0080722f8:
// 0xfffffff0080722f8: stp x20, x19, [sp, #0x140]
stp x20, x19, [sp, #0x140]
.globl _n51_wifi_core_code_fffffff0080722fc
_n51_wifi_core_code_fffffff0080722fc:
// 0xfffffff0080722fc: stp x29, x30, [sp, #0x150]
stp x29, x30, [sp, #0x150]
.globl _n51_wifi_core_code_fffffff008072300
_n51_wifi_core_code_fffffff008072300:
// 0xfffffff008072300: add x29, sp, #0x150
add x29, sp, #0x150
.globl _n51_wifi_core_code_fffffff008072304
_n51_wifi_core_code_fffffff008072304:
// 0xfffffff008072304: cbz x1, #0xfffffff008072530
cbz x1, _n51_wifi_core_code_fffffff008072530
.globl _n51_wifi_core_code_fffffff008072308
_n51_wifi_core_code_fffffff008072308:
// 0xfffffff008072308: mov x19, x5
mov x19, x5
.globl _n51_wifi_core_code_fffffff00807230c
_n51_wifi_core_code_fffffff00807230c:
// 0xfffffff00807230c: mov x20, x4
mov x20, x4
.globl _n51_wifi_core_code_fffffff008072310
_n51_wifi_core_code_fffffff008072310:
// 0xfffffff008072310: mov x28, x3
mov x28, x3
.globl _n51_wifi_core_code_fffffff008072314
_n51_wifi_core_code_fffffff008072314:
// 0xfffffff008072314: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008072318
_n51_wifi_core_code_fffffff008072318:
// 0xfffffff008072318: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff00807231c
_n51_wifi_core_code_fffffff00807231c:
// 0xfffffff00807231c: ldr x9, [x0, #0xb8]
ldr x9, [x0, #0xb8]
.globl _n51_wifi_core_code_fffffff008072320
_n51_wifi_core_code_fffffff008072320:
// 0xfffffff008072320: ldr x8, [x9, #0x28]
ldr x8, [x9, #0x28]
.globl _n51_wifi_core_code_fffffff008072324
_n51_wifi_core_code_fffffff008072324:
// 0xfffffff008072324: ldr w9, [x9, #0x38]
ldr w9, [x9, #0x38]
.globl _n51_wifi_core_code_fffffff008072328
_n51_wifi_core_code_fffffff008072328:
// 0xfffffff008072328: ldr x10, [x1, #0x138]
ldr x10, [x1, #0x138]
.globl _n51_wifi_core_code_fffffff00807232c
_n51_wifi_core_code_fffffff00807232c:
// 0xfffffff00807232c: ldr w11, [x10, #8]
ldr w11, [x10, #8]
.globl _n51_wifi_core_code_fffffff008072330
_n51_wifi_core_code_fffffff008072330:
// 0xfffffff008072330: cmp w11, w4
cmp w11, w4
.globl _n51_wifi_core_code_fffffff008072334
_n51_wifi_core_code_fffffff008072334:
// 0xfffffff008072334: b.ge #0xfffffff008072344
b.ge _n51_wifi_core_code_fffffff008072344
.globl _n51_wifi_core_code_fffffff008072338
_n51_wifi_core_code_fffffff008072338:
// 0xfffffff008072338: cmn x19, #1
cmn x19, #1
.globl _n51_wifi_core_code_fffffff00807233c
_n51_wifi_core_code_fffffff00807233c:
// 0xfffffff00807233c: b.ne #0xfffffff008072530
b.ne _n51_wifi_core_code_fffffff008072530
.globl _n51_wifi_core_code_fffffff008072340
_n51_wifi_core_code_fffffff008072340:
// 0xfffffff008072340: b #0xfffffff008072358
b _n51_wifi_core_code_fffffff008072358
.globl _n51_wifi_core_code_fffffff008072344
_n51_wifi_core_code_fffffff008072344:
// 0xfffffff008072344: cmn x19, #1
cmn x19, #1
.globl _n51_wifi_core_code_fffffff008072348
_n51_wifi_core_code_fffffff008072348:
// 0xfffffff008072348: b.eq #0xfffffff008072358
b.eq _n51_wifi_core_code_fffffff008072358
.globl _n51_wifi_core_code_fffffff00807234c
_n51_wifi_core_code_fffffff00807234c:
// 0xfffffff00807234c: ldr x10, [x10, #0x20]
ldr x10, [x10, #0x20]
.globl _n51_wifi_core_code_fffffff008072350
_n51_wifi_core_code_fffffff008072350:
// 0xfffffff008072350: and x10, x10, x19
and x10, x10, x19
.globl _n51_wifi_core_code_fffffff008072354
_n51_wifi_core_code_fffffff008072354:
// 0xfffffff008072354: cbz x10, #0xfffffff008072530
cbz x10, _n51_wifi_core_code_fffffff008072530
.globl _n51_wifi_core_code_fffffff008072358
_n51_wifi_core_code_fffffff008072358:
// 0xfffffff008072358: add x26, x8, x9
add x26, x8, x9
.globl _n51_wifi_core_code_fffffff00807235c
_n51_wifi_core_code_fffffff00807235c:
// 0xfffffff00807235c: ldr x8, [x23, #0x50]
ldr x8, [x23, #0x50]
.globl _n51_wifi_core_code_fffffff008072360
_n51_wifi_core_code_fffffff008072360:
// 0xfffffff008072360: lsr x9, x8, #9
lsr x9, x8, #9
.globl _n51_wifi_core_code_fffffff008072364
_n51_wifi_core_code_fffffff008072364:
// 0xfffffff008072364: mov x10, #0x5a53
mov x10, #0x5a53
.globl _n51_wifi_core_code_fffffff008072368
_n51_wifi_core_code_fffffff008072368:
// 0xfffffff008072368: movk x10, #0xa09b, lsl #16
movk x10, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff00807236c
_n51_wifi_core_code_fffffff00807236c:
// 0xfffffff00807236c: movk x10, #0xb82f, lsl #32
movk x10, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff008072370
_n51_wifi_core_code_fffffff008072370:
// 0xfffffff008072370: movk x10, #0x44, lsl #48
movk x10, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff008072374
_n51_wifi_core_code_fffffff008072374:
// 0xfffffff008072374: umulh x9, x9, x10
umulh x9, x9, x10
.globl _n51_wifi_core_code_fffffff008072378
_n51_wifi_core_code_fffffff008072378:
// 0xfffffff008072378: lsr x22, x9, #0xb
lsr x22, x9, #0xb
.globl _n51_wifi_core_code_fffffff00807237c
_n51_wifi_core_code_fffffff00807237c:
// 0xfffffff00807237c: mov x9, #-0xca00
mov x9, #-0xca00
.globl _n51_wifi_core_code_fffffff008072380
_n51_wifi_core_code_fffffff008072380:
// 0xfffffff008072380: movk x9, #0xc465, lsl #16
movk x9, #0xc465, lsl #16
.globl _n51_wifi_core_code_fffffff008072384
_n51_wifi_core_code_fffffff008072384:
// 0xfffffff008072384: madd x8, x22, x9, x8
madd x8, x22, x9, x8
.globl _n51_wifi_core_code_fffffff008072388
_n51_wifi_core_code_fffffff008072388:
// 0xfffffff008072388: lsr x8, x8, #3
lsr x8, x8, #3
.globl _n51_wifi_core_code_fffffff00807238c
_n51_wifi_core_code_fffffff00807238c:
// 0xfffffff00807238c: mov x9, #0xf7cf
mov x9, #0xf7cf
.globl _n51_wifi_core_code_fffffff008072390
_n51_wifi_core_code_fffffff008072390:
// 0xfffffff008072390: movk x9, #0xe353, lsl #16
movk x9, #0xe353, lsl #16
.globl _n51_wifi_core_code_fffffff008072394
_n51_wifi_core_code_fffffff008072394:
// 0xfffffff008072394: movk x9, #0x9ba5, lsl #32
movk x9, #0x9ba5, lsl #32
.globl _n51_wifi_core_code_fffffff008072398
_n51_wifi_core_code_fffffff008072398:
// 0xfffffff008072398: movk x9, #0x20c4, lsl #48
movk x9, #0x20c4, lsl #48
.globl _n51_wifi_core_code_fffffff00807239c
_n51_wifi_core_code_fffffff00807239c:
// 0xfffffff00807239c: umulh x8, x8, x9
umulh x8, x8, x9
.globl _n51_wifi_core_code_fffffff0080723a0
_n51_wifi_core_code_fffffff0080723a0:
// 0xfffffff0080723a0: lsr x8, x8, #4
lsr x8, x8, #4
.globl _n51_wifi_core_code_fffffff0080723a4
_n51_wifi_core_code_fffffff0080723a4:
// 0xfffffff0080723a4: stp x2, x8, [x29, #-0x68]
stp x2, x8, [x29, #-0x68]
.globl _n51_wifi_core_code_fffffff0080723a8
_n51_wifi_core_code_fffffff0080723a8:
// 0xfffffff0080723a8: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff0080723ac
_n51_wifi_core_code_fffffff0080723ac:
// 0xfffffff0080723ac: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff0080723b0
_n51_wifi_core_code_fffffff0080723b0:
// 0xfffffff0080723b0: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff0080723b4
_n51_wifi_core_code_fffffff0080723b4:
// 0xfffffff0080723b4: mov x27, x0
mov x27, x0
.globl _n51_wifi_core_code_fffffff0080723b8
_n51_wifi_core_code_fffffff0080723b8:
// 0xfffffff0080723b8: mov w1, #2
mov w1, #2
.globl _n51_wifi_core_code_fffffff0080723bc
_n51_wifi_core_code_fffffff0080723bc:
// 0xfffffff0080723bc: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff0080723c0
_n51_wifi_core_code_fffffff0080723c0:
// 0xfffffff0080723c0: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff0080723c4
_n51_wifi_core_code_fffffff0080723c4:
// 0xfffffff0080723c4: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff0080723c8
_n51_wifi_core_code_fffffff0080723c8:
// 0xfffffff0080723c8: mov w1, #3
mov w1, #3
.globl _n51_wifi_core_code_fffffff0080723cc
_n51_wifi_core_code_fffffff0080723cc:
// 0xfffffff0080723cc: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff0080723d0
_n51_wifi_core_code_fffffff0080723d0:
// 0xfffffff0080723d0: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff0080723d4
_n51_wifi_core_code_fffffff0080723d4:
// 0xfffffff0080723d4: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff0080723d8
_n51_wifi_core_code_fffffff0080723d8:
// 0xfffffff0080723d8: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff0080723dc
_n51_wifi_core_code_fffffff0080723dc:
// 0xfffffff0080723dc: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff0080723e0
_n51_wifi_core_code_fffffff0080723e0:
// 0xfffffff0080723e0: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff0080723e4
_n51_wifi_core_code_fffffff0080723e4:
// 0xfffffff0080723e4: ldrh w12, [x23, #0xb0]
ldrh w12, [x23, #0xb0]
.globl _n51_wifi_core_code_fffffff0080723e8
_n51_wifi_core_code_fffffff0080723e8:
// 0xfffffff0080723e8: tbnz w28, #0, #0xfffffff008072438
tbnz w28, #0, _n51_wifi_core_code_fffffff008072438
.globl _n51_wifi_core_code_fffffff0080723ec
_n51_wifi_core_code_fffffff0080723ec:
// 0xfffffff0080723ec: add x8, x23, #0x20
add x8, x23, #0x20
.globl _n51_wifi_core_code_fffffff0080723f0
_n51_wifi_core_code_fffffff0080723f0:
// 0xfffffff0080723f0: ldr w9, [x23, #0xac]
ldr w9, [x23, #0xac]
.globl _n51_wifi_core_code_fffffff0080723f4
_n51_wifi_core_code_fffffff0080723f4:
// 0xfffffff0080723f4: adrp x10, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080723f8
_n51_wifi_core_code_fffffff0080723f8:
// 0xfffffff0080723f8: add x10, x10, #0xf22
adrp x10, L_n51_commander_string_fffffff00725ef22@PAGE
add x10, x10, L_n51_commander_string_fffffff00725ef22@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080723fc
_n51_wifi_core_code_fffffff0080723fc:
// 0xfffffff0080723fc: adrp x11, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072400
_n51_wifi_core_code_fffffff008072400:
// 0xfffffff008072400: add x11, x11, #0xf1c
adrp x11, L_n51_commander_string_fffffff00725ef1c@PAGE
add x11, x11, L_n51_commander_string_fffffff00725ef1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072404
_n51_wifi_core_code_fffffff008072404:
// 0xfffffff008072404: tst w9, #8
tst w9, #8
.globl _n51_wifi_core_code_fffffff008072408
_n51_wifi_core_code_fffffff008072408:
// 0xfffffff008072408: csel x9, x11, x10, eq
csel x9, x11, x10, eq
.globl _n51_wifi_core_code_fffffff00807240c
_n51_wifi_core_code_fffffff00807240c:
// 0xfffffff00807240c: ldr w10, [x26]
ldr w10, [x26]
.globl _n51_wifi_core_code_fffffff008072410
_n51_wifi_core_code_fffffff008072410:
// 0xfffffff008072410: ldr w11, [x23, #0xf8]
ldr w11, [x23, #0xf8]
.globl _n51_wifi_core_code_fffffff008072414
_n51_wifi_core_code_fffffff008072414:
// 0xfffffff008072414: stp x9, x11, [sp, #0x50]
stp x9, x11, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008072418
_n51_wifi_core_code_fffffff008072418:
// 0xfffffff008072418: stp x10, x8, [sp, #0x40]
stp x10, x8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00807241c
_n51_wifi_core_code_fffffff00807241c:
// 0xfffffff00807241c: stp x0, x12, [sp, #0x30]
stp x0, x12, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008072420
_n51_wifi_core_code_fffffff008072420:
// 0xfffffff008072420: stp x24, x25, [sp, #0x20]
stp x24, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008072424
_n51_wifi_core_code_fffffff008072424:
// 0xfffffff008072424: adrp x3, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072428
_n51_wifi_core_code_fffffff008072428:
// 0xfffffff008072428: add x3, x3, #0xfae
adrp x3, L_n51_commander_string_fffffff00725efae@PAGE
add x3, x3, L_n51_commander_string_fffffff00725efae@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807242c
_n51_wifi_core_code_fffffff00807242c:
// 0xfffffff00807242c: ldur x8, [x29, #-0x60]
ldur x8, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff008072430
_n51_wifi_core_code_fffffff008072430:
// 0xfffffff008072430: stp x8, x27, [sp, #0x10]
stp x8, x27, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072434
_n51_wifi_core_code_fffffff008072434:
// 0xfffffff008072434: b #0xfffffff008072518
b _n51_wifi_core_code_fffffff008072518
.globl _n51_wifi_core_code_fffffff008072438
_n51_wifi_core_code_fffffff008072438:
// 0xfffffff008072438: stp x12, x0, [x29, #-0x78]
stp x12, x0, [x29, #-0x78]
.globl _n51_wifi_core_code_fffffff00807243c
_n51_wifi_core_code_fffffff00807243c:
// 0xfffffff00807243c: stp x22, x25, [x29, #-0xa0]
stp x22, x25, [x29, #-0xa0]
.globl _n51_wifi_core_code_fffffff008072440
_n51_wifi_core_code_fffffff008072440:
// 0xfffffff008072440: stp x27, x24, [sp, #0xa0]
stp x27, x24, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff008072444
_n51_wifi_core_code_fffffff008072444:
// 0xfffffff008072444: add x8, x23, #0x20
add x8, x23, #0x20
.globl _n51_wifi_core_code_fffffff008072448
_n51_wifi_core_code_fffffff008072448:
// 0xfffffff008072448: stur x8, [x29, #-0x80]
stur x8, [x29, #-0x80]
.globl _n51_wifi_core_code_fffffff00807244c
_n51_wifi_core_code_fffffff00807244c:
// 0xfffffff00807244c: ldr w8, [x23, #0xac]
ldr w8, [x23, #0xac]
.globl _n51_wifi_core_code_fffffff008072450
_n51_wifi_core_code_fffffff008072450:
// 0xfffffff008072450: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072454
_n51_wifi_core_code_fffffff008072454:
// 0xfffffff008072454: add x9, x9, #0xf22
adrp x9, L_n51_commander_string_fffffff00725ef22@PAGE
add x9, x9, L_n51_commander_string_fffffff00725ef22@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072458
_n51_wifi_core_code_fffffff008072458:
// 0xfffffff008072458: adrp x10, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff00807245c
_n51_wifi_core_code_fffffff00807245c:
// 0xfffffff00807245c: add x10, x10, #0xf1c
adrp x10, L_n51_commander_string_fffffff00725ef1c@PAGE
add x10, x10, L_n51_commander_string_fffffff00725ef1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072460
_n51_wifi_core_code_fffffff008072460:
// 0xfffffff008072460: tst w8, #8
tst w8, #8
.globl _n51_wifi_core_code_fffffff008072464
_n51_wifi_core_code_fffffff008072464:
// 0xfffffff008072464: csel x8, x10, x9, eq
csel x8, x10, x9, eq
.globl _n51_wifi_core_code_fffffff008072468
_n51_wifi_core_code_fffffff008072468:
// 0xfffffff008072468: stur x8, [x29, #-0x88]
stur x8, [x29, #-0x88]
.globl _n51_wifi_core_code_fffffff00807246c
_n51_wifi_core_code_fffffff00807246c:
// 0xfffffff00807246c: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072470
_n51_wifi_core_code_fffffff008072470:
// 0xfffffff008072470: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff008072474
_n51_wifi_core_code_fffffff008072474:
// 0xfffffff008072474: stur x0, [x29, #-0x90]
stur x0, [x29, #-0x90]
.globl _n51_wifi_core_code_fffffff008072478
_n51_wifi_core_code_fffffff008072478:
// 0xfffffff008072478: ldr x0, [x23, #0xb8]
ldr x0, [x23, #0xb8]
.globl _n51_wifi_core_code_fffffff00807247c
_n51_wifi_core_code_fffffff00807247c:
// 0xfffffff00807247c: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff008072480
_n51_wifi_core_code_fffffff008072480:
// 0xfffffff008072480: mov x9, x0
mov x9, x0
.globl _n51_wifi_core_code_fffffff008072484
_n51_wifi_core_code_fffffff008072484:
// 0xfffffff008072484: ldp w11, w12, [x26]
ldp w11, w12, [x26]
.globl _n51_wifi_core_code_fffffff008072488
_n51_wifi_core_code_fffffff008072488:
// 0xfffffff008072488: ldp w28, w13, [x26, #8]
ldp w28, w13, [x26, #8]
.globl _n51_wifi_core_code_fffffff00807248c
_n51_wifi_core_code_fffffff00807248c:
// 0xfffffff00807248c: ubfx w27, w28, #0xc, #4
ubfx w27, w28, #0xc, #4
.globl _n51_wifi_core_code_fffffff008072490
_n51_wifi_core_code_fffffff008072490:
// 0xfffffff008072490: ldr x0, [x23, #0xc8]
ldr x0, [x23, #0xc8]
.globl _n51_wifi_core_code_fffffff008072494
_n51_wifi_core_code_fffffff008072494:
// 0xfffffff008072494: cbz x0, #0xfffffff0080724c0
cbz x0, _n51_wifi_core_code_fffffff0080724c0
.globl _n51_wifi_core_code_fffffff008072498
_n51_wifi_core_code_fffffff008072498:
// 0xfffffff008072498: mov x26, x9
mov x26, x9
.globl _n51_wifi_core_code_fffffff00807249c
_n51_wifi_core_code_fffffff00807249c:
// 0xfffffff00807249c: mov x25, x11
mov x25, x11
.globl _n51_wifi_core_code_fffffff0080724a0
_n51_wifi_core_code_fffffff0080724a0:
// 0xfffffff0080724a0: mov x22, x12
mov x22, x12
.globl _n51_wifi_core_code_fffffff0080724a4
_n51_wifi_core_code_fffffff0080724a4:
// 0xfffffff0080724a4: mov x24, x13
mov x24, x13
.globl _n51_wifi_core_code_fffffff0080724a8
_n51_wifi_core_code_fffffff0080724a8:
// 0xfffffff0080724a8: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff0080724ac
_n51_wifi_core_code_fffffff0080724ac:
// 0xfffffff0080724ac: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff0080724b0
_n51_wifi_core_code_fffffff0080724b0:
// 0xfffffff0080724b0: mov x13, x24
mov x13, x24
.globl _n51_wifi_core_code_fffffff0080724b4
_n51_wifi_core_code_fffffff0080724b4:
// 0xfffffff0080724b4: mov x12, x22
mov x12, x22
.globl _n51_wifi_core_code_fffffff0080724b8
_n51_wifi_core_code_fffffff0080724b8:
// 0xfffffff0080724b8: mov x11, x25
mov x11, x25
.globl _n51_wifi_core_code_fffffff0080724bc
_n51_wifi_core_code_fffffff0080724bc:
// 0xfffffff0080724bc: mov x9, x26
mov x9, x26
.globl _n51_wifi_core_code_fffffff0080724c0
_n51_wifi_core_code_fffffff0080724c0:
// 0xfffffff0080724c0: ldp x10, x24, [sp, #0xa0]
ldp x10, x24, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff0080724c4
_n51_wifi_core_code_fffffff0080724c4:
// 0xfffffff0080724c4: ldp x22, x25, [x29, #-0xa0]
ldp x22, x25, [x29, #-0xa0]
.globl _n51_wifi_core_code_fffffff0080724c8
_n51_wifi_core_code_fffffff0080724c8:
// 0xfffffff0080724c8: ldr w8, [x23, #0xf8]
ldr w8, [x23, #0xf8]
.globl _n51_wifi_core_code_fffffff0080724cc
_n51_wifi_core_code_fffffff0080724cc:
// 0xfffffff0080724cc: stp x0, x8, [sp, #0x88]
stp x0, x8, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff0080724d0
_n51_wifi_core_code_fffffff0080724d0:
// 0xfffffff0080724d0: stp x13, x27, [sp, #0x78]
stp x13, x27, [sp, #0x78]
.globl _n51_wifi_core_code_fffffff0080724d4
_n51_wifi_core_code_fffffff0080724d4:
// 0xfffffff0080724d4: stp x12, x28, [sp, #0x68]
stp x12, x28, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff0080724d8
_n51_wifi_core_code_fffffff0080724d8:
// 0xfffffff0080724d8: str x11, [sp, #0x60]
str x11, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff0080724dc
_n51_wifi_core_code_fffffff0080724dc:
// 0xfffffff0080724dc: ldur x8, [x29, #-0x90]
ldur x8, [x29, #-0x90]
.globl _n51_wifi_core_code_fffffff0080724e0
_n51_wifi_core_code_fffffff0080724e0:
// 0xfffffff0080724e0: stp x8, x9, [sp, #0x50]
stp x8, x9, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080724e4
_n51_wifi_core_code_fffffff0080724e4:
// 0xfffffff0080724e4: ldur x8, [x29, #-0x80]
ldur x8, [x29, #-0x80]
.globl _n51_wifi_core_code_fffffff0080724e8
_n51_wifi_core_code_fffffff0080724e8:
// 0xfffffff0080724e8: str x8, [sp, #0x40]
str x8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080724ec
_n51_wifi_core_code_fffffff0080724ec:
// 0xfffffff0080724ec: ldur x8, [x29, #-0x88]
ldur x8, [x29, #-0x88]
.globl _n51_wifi_core_code_fffffff0080724f0
_n51_wifi_core_code_fffffff0080724f0:
// 0xfffffff0080724f0: str x8, [sp, #0x48]
str x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff0080724f4
_n51_wifi_core_code_fffffff0080724f4:
// 0xfffffff0080724f4: ldur x8, [x29, #-0x70]
ldur x8, [x29, #-0x70]
.globl _n51_wifi_core_code_fffffff0080724f8
_n51_wifi_core_code_fffffff0080724f8:
// 0xfffffff0080724f8: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080724fc
_n51_wifi_core_code_fffffff0080724fc:
// 0xfffffff0080724fc: ldur x8, [x29, #-0x78]
ldur x8, [x29, #-0x78]
.globl _n51_wifi_core_code_fffffff008072500
_n51_wifi_core_code_fffffff008072500:
// 0xfffffff008072500: str x8, [sp, #0x38]
str x8, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff008072504
_n51_wifi_core_code_fffffff008072504:
// 0xfffffff008072504: stp x24, x25, [sp, #0x20]
stp x24, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008072508
_n51_wifi_core_code_fffffff008072508:
// 0xfffffff008072508: adrp x3, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff00807250c
_n51_wifi_core_code_fffffff00807250c:
// 0xfffffff00807250c: add x3, x3, #0xf28
adrp x3, L_n51_commander_string_fffffff00725ef28@PAGE
add x3, x3, L_n51_commander_string_fffffff00725ef28@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072510
_n51_wifi_core_code_fffffff008072510:
// 0xfffffff008072510: ldur x8, [x29, #-0x60]
ldur x8, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff008072514
_n51_wifi_core_code_fffffff008072514:
// 0xfffffff008072514: stp x8, x10, [sp, #0x10]
stp x8, x10, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072518
_n51_wifi_core_code_fffffff008072518:
// 0xfffffff008072518: ldur x8, [x29, #-0x68]
ldur x8, [x29, #-0x68]
.globl _n51_wifi_core_code_fffffff00807251c
_n51_wifi_core_code_fffffff00807251c:
// 0xfffffff00807251c: stp x8, x22, [sp]
stp x8, x22, [sp]
.globl _n51_wifi_core_code_fffffff008072520
_n51_wifi_core_code_fffffff008072520:
// 0xfffffff008072520: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008072524
_n51_wifi_core_code_fffffff008072524:
// 0xfffffff008072524: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072528
_n51_wifi_core_code_fffffff008072528:
// 0xfffffff008072528: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff00807252c
_n51_wifi_core_code_fffffff00807252c:
// 0xfffffff00807252c: bl #0xfffffff007f69bd0
bl _n51_wifi_log_native_fffffff005f56e54
.globl _n51_wifi_core_code_fffffff008072530
_n51_wifi_core_code_fffffff008072530:
// 0xfffffff008072530: ldp x29, x30, [sp, #0x150]
ldp x29, x30, [sp, #0x150]
.globl _n51_wifi_core_code_fffffff008072534
_n51_wifi_core_code_fffffff008072534:
// 0xfffffff008072534: ldp x20, x19, [sp, #0x140]
ldp x20, x19, [sp, #0x140]
.globl _n51_wifi_core_code_fffffff008072538
_n51_wifi_core_code_fffffff008072538:
// 0xfffffff008072538: ldp x22, x21, [sp, #0x130]
ldp x22, x21, [sp, #0x130]
.globl _n51_wifi_core_code_fffffff00807253c
_n51_wifi_core_code_fffffff00807253c:
// 0xfffffff00807253c: ldp x24, x23, [sp, #0x120]
ldp x24, x23, [sp, #0x120]
.globl _n51_wifi_core_code_fffffff008072540
_n51_wifi_core_code_fffffff008072540:
// 0xfffffff008072540: ldp x26, x25, [sp, #0x110]
ldp x26, x25, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff008072544
_n51_wifi_core_code_fffffff008072544:
// 0xfffffff008072544: ldp x28, x27, [sp, #0x100]
ldp x28, x27, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff008072548
_n51_wifi_core_code_fffffff008072548:
// 0xfffffff008072548: add sp, sp, #0x160
add sp, sp, #0x160
.globl _n51_wifi_core_code_fffffff00807254c
_n51_wifi_core_code_fffffff00807254c:
// 0xfffffff00807254c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008072550
_n51_wifi_core_code_fffffff008072550:
// 0xfffffff008072550: sub sp, sp, #0xa0
sub sp, sp, #0xa0
.globl _n51_wifi_core_code_fffffff008072554
_n51_wifi_core_code_fffffff008072554:
// 0xfffffff008072554: stp x24, x23, [sp, #0x60]
stp x24, x23, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008072558
_n51_wifi_core_code_fffffff008072558:
// 0xfffffff008072558: stp x22, x21, [sp, #0x70]
stp x22, x21, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00807255c
_n51_wifi_core_code_fffffff00807255c:
// 0xfffffff00807255c: stp x20, x19, [sp, #0x80]
stp x20, x19, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008072560
_n51_wifi_core_code_fffffff008072560:
// 0xfffffff008072560: stp x29, x30, [sp, #0x90]
stp x29, x30, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008072564
_n51_wifi_core_code_fffffff008072564:
// 0xfffffff008072564: add x29, sp, #0x90
add x29, sp, #0x90
.globl _n51_wifi_core_code_fffffff008072568
_n51_wifi_core_code_fffffff008072568:
// 0xfffffff008072568: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00807256c
_n51_wifi_core_code_fffffff00807256c:
// 0xfffffff00807256c: ldr x21, [x0, #0xe0]
ldr x21, [x0, #0xe0]
.globl _n51_wifi_core_code_fffffff008072570
_n51_wifi_core_code_fffffff008072570:
// 0xfffffff008072570: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008072574
_n51_wifi_core_code_fffffff008072574:
// 0xfffffff008072574: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008072578
_n51_wifi_core_code_fffffff008072578:
// 0xfffffff008072578: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff00807257c
_n51_wifi_core_code_fffffff00807257c:
// 0xfffffff00807257c: b.gt #0xfffffff008072684
b.gt _n51_wifi_core_code_fffffff008072684
.globl _n51_wifi_core_code_fffffff008072580
_n51_wifi_core_code_fffffff008072580:
// 0xfffffff008072580: add x22, x19, #0x78
add x22, x19, #0x78
.globl _n51_wifi_core_code_fffffff008072584
_n51_wifi_core_code_fffffff008072584:
// 0xfffffff008072584: add x23, x19, #0x80
add x23, x19, #0x80
.globl _n51_wifi_core_code_fffffff008072588
_n51_wifi_core_code_fffffff008072588:
// 0xfffffff008072588: add x20, x19, #0xa4
add x20, x19, #0xa4
.globl _n51_wifi_core_code_fffffff00807258c
_n51_wifi_core_code_fffffff00807258c:
// 0xfffffff00807258c: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008072590
_n51_wifi_core_code_fffffff008072590:
// 0xfffffff008072590: strb w8, [x19, #0xf4]
strb w8, [x19, #0xf4]
.globl _n51_wifi_core_code_fffffff008072594
_n51_wifi_core_code_fffffff008072594:
// 0xfffffff008072594: strb wzr, [x19, #0xf0]
strb wzr, [x19, #0xf0]
.globl _n51_wifi_core_code_fffffff008072598
_n51_wifi_core_code_fffffff008072598:
// 0xfffffff008072598: mov w8, #0x8402
mov w8, #0x8402
.globl _n51_wifi_core_code_fffffff00807259c
_n51_wifi_core_code_fffffff00807259c:
// 0xfffffff00807259c: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff0080725a0
_n51_wifi_core_code_fffffff0080725a0:
// 0xfffffff0080725a0: stur w8, [x29, #-0x34]
stur w8, [x29, #-0x34]
.globl _n51_wifi_core_code_fffffff0080725a4
_n51_wifi_core_code_fffffff0080725a4:
// 0xfffffff0080725a4: ldr x0, [x19, #0x88]
ldr x0, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff0080725a8
_n51_wifi_core_code_fffffff0080725a8:
// 0xfffffff0080725a8: adr x1, #0xfffffff0080726f8
adrp x1, _n51_wifi_core_code_fffffff0080726f8@PAGE
add x1, x1, _n51_wifi_core_code_fffffff0080726f8@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080725ac
_n51_wifi_core_code_fffffff0080725ac:
// 0xfffffff0080725ac: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080725b0
_n51_wifi_core_code_fffffff0080725b0:
// 0xfffffff0080725b0: sub x3, x29, #0x34
sub x3, x29, #0x34
.globl _n51_wifi_core_code_fffffff0080725b4
_n51_wifi_core_code_fffffff0080725b4:
// 0xfffffff0080725b4: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff0080725b8
_n51_wifi_core_code_fffffff0080725b8:
// 0xfffffff0080725b8: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff0080725bc
_n51_wifi_core_code_fffffff0080725bc:
// 0xfffffff0080725bc: b #0xfffffff0080725e0
b _n51_wifi_core_code_fffffff0080725e0
.globl _n51_wifi_core_code_fffffff0080725c0
_n51_wifi_core_code_fffffff0080725c0:
// 0xfffffff0080725c0: ldur w8, [x29, #-0x34]
ldur w8, [x29, #-0x34]
.globl _n51_wifi_core_code_fffffff0080725c4
_n51_wifi_core_code_fffffff0080725c4:
// 0xfffffff0080725c4: str w8, [x21, #0xf8]
str w8, [x21, #0xf8]
.globl _n51_wifi_core_code_fffffff0080725c8
_n51_wifi_core_code_fffffff0080725c8:
// 0xfffffff0080725c8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080725cc
_n51_wifi_core_code_fffffff0080725cc:
// 0xfffffff0080725cc: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_core_code_fffffff0080725d0
_n51_wifi_core_code_fffffff0080725d0:
// 0xfffffff0080725d0: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff0080725d4
_n51_wifi_core_code_fffffff0080725d4:
// 0xfffffff0080725d4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080725d8
_n51_wifi_core_code_fffffff0080725d8:
// 0xfffffff0080725d8: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff0080725dc
_n51_wifi_core_code_fffffff0080725dc:
// 0xfffffff0080725dc: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff0080725e0
_n51_wifi_core_code_fffffff0080725e0:
// 0xfffffff0080725e0: ldr x0, [x23]
ldr x0, [x23]
.globl _n51_wifi_core_code_fffffff0080725e4
_n51_wifi_core_code_fffffff0080725e4:
// 0xfffffff0080725e4: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff0080725e8
_n51_wifi_core_code_fffffff0080725e8:
// 0xfffffff0080725e8: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080725ec
_n51_wifi_core_code_fffffff0080725ec:
// 0xfffffff0080725ec: cbnz x0, #0xfffffff0080725c0
cbnz x0, _n51_wifi_core_code_fffffff0080725c0
.globl _n51_wifi_core_code_fffffff0080725f0
_n51_wifi_core_code_fffffff0080725f0:
// 0xfffffff0080725f0: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff0080725f4
_n51_wifi_core_code_fffffff0080725f4:
// 0xfffffff0080725f4: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff0080725f8
_n51_wifi_core_code_fffffff0080725f8:
// 0xfffffff0080725f8: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080725fc
_n51_wifi_core_code_fffffff0080725fc:
// 0xfffffff0080725fc: cbnz x0, #0xfffffff0080725c0
cbnz x0, _n51_wifi_core_code_fffffff0080725c0
.globl _n51_wifi_core_code_fffffff008072600
_n51_wifi_core_code_fffffff008072600:
// 0xfffffff008072600: ldr x0, [x19, #0x70]
ldr x0, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008072604
_n51_wifi_core_code_fffffff008072604:
// 0xfffffff008072604: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff008072608
_n51_wifi_core_code_fffffff008072608:
// 0xfffffff008072608: cbz x0, #0xfffffff008072634
cbz x0, _n51_wifi_core_code_fffffff008072634
.globl _n51_wifi_core_code_fffffff00807260c
_n51_wifi_core_code_fffffff00807260c:
// 0xfffffff00807260c: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff008072610
_n51_wifi_core_code_fffffff008072610:
// 0xfffffff008072610: ldur w8, [x29, #-0x34]
ldur w8, [x29, #-0x34]
.globl _n51_wifi_core_code_fffffff008072614
_n51_wifi_core_code_fffffff008072614:
// 0xfffffff008072614: str w8, [x2, #0xf8]
str w8, [x2, #0xf8]
.globl _n51_wifi_core_code_fffffff008072618
_n51_wifi_core_code_fffffff008072618:
// 0xfffffff008072618: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff00807261c
_n51_wifi_core_code_fffffff00807261c:
// 0xfffffff00807261c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008072620
_n51_wifi_core_code_fffffff008072620:
// 0xfffffff008072620: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff008072624
_n51_wifi_core_code_fffffff008072624:
// 0xfffffff008072624: ldr x0, [x19, #0x70]
ldr x0, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008072628
_n51_wifi_core_code_fffffff008072628:
// 0xfffffff008072628: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff00807262c
_n51_wifi_core_code_fffffff00807262c:
// 0xfffffff00807262c: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff008072630
_n51_wifi_core_code_fffffff008072630:
// 0xfffffff008072630: cbnz x0, #0xfffffff008072610
cbnz x0, _n51_wifi_core_code_fffffff008072610
.globl _n51_wifi_core_code_fffffff008072634
_n51_wifi_core_code_fffffff008072634:
// 0xfffffff008072634: strb wzr, [x19, #0xf5]
strb wzr, [x19, #0xf5]
.globl _n51_wifi_core_code_fffffff008072638
_n51_wifi_core_code_fffffff008072638:
// 0xfffffff008072638: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff00807263c
_n51_wifi_core_code_fffffff00807263c:
// 0xfffffff00807263c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008072640
_n51_wifi_core_code_fffffff008072640:
// 0xfffffff008072640: ldr x8, [x8, #0x90]
ldr x8, [x8, #152]
.globl _n51_wifi_core_code_fffffff008072644
_n51_wifi_core_code_fffffff008072644:
// 0xfffffff008072644: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008072648
_n51_wifi_core_code_fffffff008072648:
// 0xfffffff008072648: cbz w0, #0xfffffff00807265c
cbz w0, _n51_wifi_core_code_fffffff00807265c
.globl _n51_wifi_core_code_fffffff00807264c
_n51_wifi_core_code_fffffff00807264c:
// 0xfffffff00807264c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008072650
_n51_wifi_core_code_fffffff008072650:
// 0xfffffff008072650: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008072654
_n51_wifi_core_code_fffffff008072654:
// 0xfffffff008072654: bl #0xfffffff008072708
bl _n51_wifi_core_code_fffffff008072708
.globl _n51_wifi_core_code_fffffff008072658
_n51_wifi_core_code_fffffff008072658:
// 0xfffffff008072658: b #0xfffffff008072664
b _n51_wifi_core_code_fffffff008072664
.globl _n51_wifi_core_code_fffffff00807265c
_n51_wifi_core_code_fffffff00807265c:
// 0xfffffff00807265c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008072660
_n51_wifi_core_code_fffffff008072660:
// 0xfffffff008072660: bl #0xfffffff007c6db18
bl __ZN13IOEventSource19signalWorkAvailableEv
.globl _n51_wifi_core_code_fffffff008072664
_n51_wifi_core_code_fffffff008072664:
// 0xfffffff008072664: str xzr, [x19, #0x50]
str xzr, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff008072668
_n51_wifi_core_code_fffffff008072668:
// 0xfffffff008072668: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00807266c
_n51_wifi_core_code_fffffff00807266c:
// 0xfffffff00807266c: ldp x29, x30, [sp, #0x90]
ldp x29, x30, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008072670
_n51_wifi_core_code_fffffff008072670:
// 0xfffffff008072670: ldp x20, x19, [sp, #0x80]
ldp x20, x19, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008072674
_n51_wifi_core_code_fffffff008072674:
// 0xfffffff008072674: ldp x22, x21, [sp, #0x70]
ldp x22, x21, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008072678
_n51_wifi_core_code_fffffff008072678:
// 0xfffffff008072678: ldp x24, x23, [sp, #0x60]
ldp x24, x23, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00807267c
_n51_wifi_core_code_fffffff00807267c:
// 0xfffffff00807267c: add sp, sp, #0xa0
add sp, sp, #0xa0
.globl _n51_wifi_core_code_fffffff008072680
_n51_wifi_core_code_fffffff008072680:
// 0xfffffff008072680: ret 
ret 
.globl _n51_wifi_core_code_fffffff008072684
_n51_wifi_core_code_fffffff008072684:
// 0xfffffff008072684: bl #0xfffffff00775b0b8
bl _current_thread
.globl _n51_wifi_core_code_fffffff008072688
_n51_wifi_core_code_fffffff008072688:
// 0xfffffff008072688: bl #0xfffffff0076327e0
bl _thread_tid
.globl _n51_wifi_core_code_fffffff00807268c
_n51_wifi_core_code_fffffff00807268c:
// 0xfffffff00807268c: ldp x8, x9, [x19, #0x68]
ldp x8, x9, [x19, #0x68]
.globl _n51_wifi_core_code_fffffff008072690
_n51_wifi_core_code_fffffff008072690:
// 0xfffffff008072690: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008072694
_n51_wifi_core_code_fffffff008072694:
// 0xfffffff008072694: ldr w9, [x9, #0x10]
ldr w9, [x9, #0x10]
.globl _n51_wifi_core_code_fffffff008072698
_n51_wifi_core_code_fffffff008072698:
// 0xfffffff008072698: mov x22, x19
mov x22, x19
.globl _n51_wifi_core_code_fffffff00807269c
_n51_wifi_core_code_fffffff00807269c:
// 0xfffffff00807269c: ldr x10, [x22, #0x78]!
ldr x10, [x22, #0x78]!
.globl _n51_wifi_core_code_fffffff0080726a0
_n51_wifi_core_code_fffffff0080726a0:
// 0xfffffff0080726a0: ldr w10, [x10, #0x10]
ldr w10, [x10, #0x10]
.globl _n51_wifi_core_code_fffffff0080726a4
_n51_wifi_core_code_fffffff0080726a4:
// 0xfffffff0080726a4: mov x23, x19
mov x23, x19
.globl _n51_wifi_core_code_fffffff0080726a8
_n51_wifi_core_code_fffffff0080726a8:
// 0xfffffff0080726a8: ldr x11, [x23, #0x80]!
ldr x11, [x23, #0x80]!
.globl _n51_wifi_core_code_fffffff0080726ac
_n51_wifi_core_code_fffffff0080726ac:
// 0xfffffff0080726ac: ldr w11, [x11, #0x10]
ldr w11, [x11, #0x10]
.globl _n51_wifi_core_code_fffffff0080726b0
_n51_wifi_core_code_fffffff0080726b0:
// 0xfffffff0080726b0: ldr x12, [x19, #0x88]
ldr x12, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff0080726b4
_n51_wifi_core_code_fffffff0080726b4:
// 0xfffffff0080726b4: ldr w12, [x12, #0x10]
ldr w12, [x12, #0x10]
.globl _n51_wifi_core_code_fffffff0080726b8
_n51_wifi_core_code_fffffff0080726b8:
// 0xfffffff0080726b8: mov x20, x19
mov x20, x19
.globl _n51_wifi_core_code_fffffff0080726bc
_n51_wifi_core_code_fffffff0080726bc:
// 0xfffffff0080726bc: ldr w13, [x20, #0xa4]!
ldr w13, [x20, #0xa4]!
.globl _n51_wifi_core_code_fffffff0080726c0
_n51_wifi_core_code_fffffff0080726c0:
// 0xfffffff0080726c0: ldur w14, [x20, #-4]
ldur w14, [x20, #-4]
.globl _n51_wifi_core_code_fffffff0080726c4
_n51_wifi_core_code_fffffff0080726c4:
// 0xfffffff0080726c4: stp x14, x13, [sp, #0x40]
stp x14, x13, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080726c8
_n51_wifi_core_code_fffffff0080726c8:
// 0xfffffff0080726c8: stp x11, x12, [sp, #0x30]
stp x11, x12, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080726cc
_n51_wifi_core_code_fffffff0080726cc:
// 0xfffffff0080726cc: stp x9, x10, [sp, #0x20]
stp x9, x10, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080726d0
_n51_wifi_core_code_fffffff0080726d0:
// 0xfffffff0080726d0: stp x0, x8, [sp, #0x10]
stp x0, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080726d4
_n51_wifi_core_code_fffffff0080726d4:
// 0xfffffff0080726d4: mov w8, #0x20b
mov w8, #0x20b
.globl _n51_wifi_core_code_fffffff0080726d8
_n51_wifi_core_code_fffffff0080726d8:
// 0xfffffff0080726d8: adrp x9, #0xfffffff0071bb000
nop
.globl _n51_wifi_core_code_fffffff0080726dc
_n51_wifi_core_code_fffffff0080726dc:
// 0xfffffff0080726dc: add x9, x9, #0x3be
adrp x9, L_n51_commander_string_fffffff0071bb3be@PAGE
add x9, x9, L_n51_commander_string_fffffff0071bb3be@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080726e0
_n51_wifi_core_code_fffffff0080726e0:
// 0xfffffff0080726e0: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080726e4
_n51_wifi_core_code_fffffff0080726e4:
// 0xfffffff0080726e4: add x1, x1, #0xb13
adrp x1, L_n51_commander_string_fffffff00725eb13@PAGE
add x1, x1, L_n51_commander_string_fffffff00725eb13@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080726e8
_n51_wifi_core_code_fffffff0080726e8:
// 0xfffffff0080726e8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080726ec
_n51_wifi_core_code_fffffff0080726ec:
// 0xfffffff0080726ec: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080726f0
_n51_wifi_core_code_fffffff0080726f0:
// 0xfffffff0080726f0: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff0080726f4
_n51_wifi_core_code_fffffff0080726f4:
// 0xfffffff0080726f4: b #0xfffffff00807258c
b _n51_wifi_core_code_fffffff00807258c
.globl _n51_wifi_core_code_fffffff0080726f8
_n51_wifi_core_code_fffffff0080726f8:
// 0xfffffff0080726f8: ldr w8, [x2]
ldr w8, [x2]
.globl _n51_wifi_core_code_fffffff0080726fc
_n51_wifi_core_code_fffffff0080726fc:
// 0xfffffff0080726fc: str w8, [x1, #0xf8]
str w8, [x1, #0xf8]
.globl _n51_wifi_core_code_fffffff008072700
_n51_wifi_core_code_fffffff008072700:
// 0xfffffff008072700: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008072704
_n51_wifi_core_code_fffffff008072704:
// 0xfffffff008072704: ret 
ret 
.globl _n51_wifi_core_code_fffffff008072708
_n51_wifi_core_code_fffffff008072708:
// 0xfffffff008072708: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff00807270c
_n51_wifi_core_code_fffffff00807270c:
// 0xfffffff00807270c: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072710
_n51_wifi_core_code_fffffff008072710:
// 0xfffffff008072710: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008072714
_n51_wifi_core_code_fffffff008072714:
// 0xfffffff008072714: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008072718
_n51_wifi_core_code_fffffff008072718:
// 0xfffffff008072718: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff00807271c
_n51_wifi_core_code_fffffff00807271c:
// 0xfffffff00807271c: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008072720
_n51_wifi_core_code_fffffff008072720:
// 0xfffffff008072720: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008072724
_n51_wifi_core_code_fffffff008072724:
// 0xfffffff008072724: cbnz w1, #0xfffffff008072734
cbnz w1, _n51_wifi_core_code_fffffff008072734
.globl _n51_wifi_core_code_fffffff008072728
_n51_wifi_core_code_fffffff008072728:
// 0xfffffff008072728: ldr x8, [x19, #0x88]
ldr x8, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff00807272c
_n51_wifi_core_code_fffffff00807272c:
// 0xfffffff00807272c: ldr w20, [x8, #0x10]
ldr w20, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008072730
_n51_wifi_core_code_fffffff008072730:
// 0xfffffff008072730: cbz w20, #0xfffffff0080727d8
cbz w20, _n51_wifi_core_code_fffffff0080727d8
.globl _n51_wifi_core_code_fffffff008072734
_n51_wifi_core_code_fffffff008072734:
// 0xfffffff008072734: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff008072738
_n51_wifi_core_code_fffffff008072738:
// 0xfffffff008072738: add x21, x19, #0xa0
add x21, x19, #0xa0
.globl _n51_wifi_core_code_fffffff00807273c
_n51_wifi_core_code_fffffff00807273c:
// 0xfffffff00807273c: mov w24, #-0x1fffffff
mov w24, #-0x1fffffff
.globl _n51_wifi_core_code_fffffff008072740
_n51_wifi_core_code_fffffff008072740:
// 0xfffffff008072740: ldr x0, [x19, #0x88]
ldr x0, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008072744
_n51_wifi_core_code_fffffff008072744:
// 0xfffffff008072744: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff008072748
_n51_wifi_core_code_fffffff008072748:
// 0xfffffff008072748: cbz x0, #0xfffffff0080727d8
cbz x0, _n51_wifi_core_code_fffffff0080727d8
.globl _n51_wifi_core_code_fffffff00807274c
_n51_wifi_core_code_fffffff00807274c:
// 0xfffffff00807274c: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008072750
_n51_wifi_core_code_fffffff008072750:
// 0xfffffff008072750: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008072754
_n51_wifi_core_code_fffffff008072754:
// 0xfffffff008072754: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff008072758
_n51_wifi_core_code_fffffff008072758:
// 0xfffffff008072758: bl #0xfffffff00807281c
bl _n51_wifi_core_code_fffffff00807281c
.globl _n51_wifi_core_code_fffffff00807275c
_n51_wifi_core_code_fffffff00807275c:
// 0xfffffff00807275c: ldr w8, [x22, #0xf8]
ldr w8, [x22, #0xf8]
.globl _n51_wifi_core_code_fffffff008072760
_n51_wifi_core_code_fffffff008072760:
// 0xfffffff008072760: cmp w8, w24
cmp w8, w24
.globl _n51_wifi_core_code_fffffff008072764
_n51_wifi_core_code_fffffff008072764:
// 0xfffffff008072764: b.ne #0xfffffff008072770
b.ne _n51_wifi_core_code_fffffff008072770
.globl _n51_wifi_core_code_fffffff008072768
_n51_wifi_core_code_fffffff008072768:
// 0xfffffff008072768: str w0, [x22, #0xf8]
str w0, [x22, #0xf8]
.globl _n51_wifi_core_code_fffffff00807276c
_n51_wifi_core_code_fffffff00807276c:
// 0xfffffff00807276c: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff008072770
_n51_wifi_core_code_fffffff008072770:
// 0xfffffff008072770: cbnz w8, #0xfffffff00807277c
cbnz w8, _n51_wifi_core_code_fffffff00807277c
.globl _n51_wifi_core_code_fffffff008072774
_n51_wifi_core_code_fffffff008072774:
// 0xfffffff008072774: ldr x8, [x19, #0xc0]
ldr x8, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff008072778
_n51_wifi_core_code_fffffff008072778:
// 0xfffffff008072778: str wzr, [x8, #0x9f4]
str wzr, [x8, #2580]
.globl _n51_wifi_core_code_fffffff00807277c
_n51_wifi_core_code_fffffff00807277c:
// 0xfffffff00807277c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008072780
_n51_wifi_core_code_fffffff008072780:
// 0xfffffff008072780: bl #0xfffffff008073074
bl _n51_wifi_core_code_fffffff008073074
.globl _n51_wifi_core_code_fffffff008072784
_n51_wifi_core_code_fffffff008072784:
// 0xfffffff008072784: ldrb w8, [x22, #0xac]
ldrb w8, [x22, #0xac]
.globl _n51_wifi_core_code_fffffff008072788
_n51_wifi_core_code_fffffff008072788:
// 0xfffffff008072788: tbz w8, #3, #0xfffffff00807279c
tbz w8, #3, _n51_wifi_core_code_fffffff00807279c
.globl _n51_wifi_core_code_fffffff00807278c
_n51_wifi_core_code_fffffff00807278c:
// 0xfffffff00807278c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008072790
_n51_wifi_core_code_fffffff008072790:
// 0xfffffff008072790: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008072794
_n51_wifi_core_code_fffffff008072794:
// 0xfffffff008072794: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008072798
_n51_wifi_core_code_fffffff008072798:
// 0xfffffff008072798: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff00807279c
_n51_wifi_core_code_fffffff00807279c:
// 0xfffffff00807279c: ldr w8, [x19, #0xa0]
ldr w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff0080727a0
_n51_wifi_core_code_fffffff0080727a0:
// 0xfffffff0080727a0: subs w8, w8, #1
subs w8, w8, #1
.globl _n51_wifi_core_code_fffffff0080727a4
_n51_wifi_core_code_fffffff0080727a4:
// 0xfffffff0080727a4: str w8, [x19, #0xa0]
str w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff0080727a8
_n51_wifi_core_code_fffffff0080727a8:
// 0xfffffff0080727a8: b.ne #0xfffffff0080727cc
b.ne _n51_wifi_core_code_fffffff0080727cc
.globl _n51_wifi_core_code_fffffff0080727ac
_n51_wifi_core_code_fffffff0080727ac:
// 0xfffffff0080727ac: ldr w8, [x19, #0xac]
ldr w8, [x19, #0xac]
.globl _n51_wifi_core_code_fffffff0080727b0
_n51_wifi_core_code_fffffff0080727b0:
// 0xfffffff0080727b0: cbz w8, #0xfffffff0080727cc
cbz w8, _n51_wifi_core_code_fffffff0080727cc
.globl _n51_wifi_core_code_fffffff0080727b4
_n51_wifi_core_code_fffffff0080727b4:
// 0xfffffff0080727b4: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff0080727b8
_n51_wifi_core_code_fffffff0080727b8:
// 0xfffffff0080727b8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080727bc
_n51_wifi_core_code_fffffff0080727bc:
// 0xfffffff0080727bc: ldr x8, [x8, #0x100]
ldr x8, [x8, #264]
.globl _n51_wifi_core_code_fffffff0080727c0
_n51_wifi_core_code_fffffff0080727c0:
// 0xfffffff0080727c0: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff0080727c4
_n51_wifi_core_code_fffffff0080727c4:
// 0xfffffff0080727c4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080727c8
_n51_wifi_core_code_fffffff0080727c8:
// 0xfffffff0080727c8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080727cc
_n51_wifi_core_code_fffffff0080727cc:
// 0xfffffff0080727cc: add w23, w23, #1
add w23, w23, #1
.globl _n51_wifi_core_code_fffffff0080727d0
_n51_wifi_core_code_fffffff0080727d0:
// 0xfffffff0080727d0: cmp w23, w20
cmp w23, w20
.globl _n51_wifi_core_code_fffffff0080727d4
_n51_wifi_core_code_fffffff0080727d4:
// 0xfffffff0080727d4: b.lo #0xfffffff008072740
b.lo _n51_wifi_core_code_fffffff008072740
.globl _n51_wifi_core_code_fffffff0080727d8
_n51_wifi_core_code_fffffff0080727d8:
// 0xfffffff0080727d8: ldr x8, [x19, #0x70]
ldr x8, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff0080727dc
_n51_wifi_core_code_fffffff0080727dc:
// 0xfffffff0080727dc: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff0080727e0
_n51_wifi_core_code_fffffff0080727e0:
// 0xfffffff0080727e0: cbnz w8, #0xfffffff008072804
cbnz w8, _n51_wifi_core_code_fffffff008072804
.globl _n51_wifi_core_code_fffffff0080727e4
_n51_wifi_core_code_fffffff0080727e4:
// 0xfffffff0080727e4: ldr x8, [x19, #0x80]
ldr x8, [x19, #0x80]
.globl _n51_wifi_core_code_fffffff0080727e8
_n51_wifi_core_code_fffffff0080727e8:
// 0xfffffff0080727e8: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff0080727ec
_n51_wifi_core_code_fffffff0080727ec:
// 0xfffffff0080727ec: cbnz w8, #0xfffffff008072804
cbnz w8, _n51_wifi_core_code_fffffff008072804
.globl _n51_wifi_core_code_fffffff0080727f0
_n51_wifi_core_code_fffffff0080727f0:
// 0xfffffff0080727f0: ldr x8, [x19, #0x78]
ldr x8, [x19, #0x78]
.globl _n51_wifi_core_code_fffffff0080727f4
_n51_wifi_core_code_fffffff0080727f4:
// 0xfffffff0080727f4: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff0080727f8
_n51_wifi_core_code_fffffff0080727f8:
// 0xfffffff0080727f8: cbnz w8, #0xfffffff008072804
cbnz w8, _n51_wifi_core_code_fffffff008072804
.globl _n51_wifi_core_code_fffffff0080727fc
_n51_wifi_core_code_fffffff0080727fc:
// 0xfffffff0080727fc: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff008072800
_n51_wifi_core_code_fffffff008072800:
// 0xfffffff008072800: bl #0xfffffff008003b24
bl _n51_wifi_core_code_fffffff008003b24
.globl _n51_wifi_core_code_fffffff008072804
_n51_wifi_core_code_fffffff008072804:
// 0xfffffff008072804: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008072808
_n51_wifi_core_code_fffffff008072808:
// 0xfffffff008072808: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00807280c
_n51_wifi_core_code_fffffff00807280c:
// 0xfffffff00807280c: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008072810
_n51_wifi_core_code_fffffff008072810:
// 0xfffffff008072810: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072814
_n51_wifi_core_code_fffffff008072814:
// 0xfffffff008072814: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff008072818
_n51_wifi_core_code_fffffff008072818:
// 0xfffffff008072818: ret 
ret 
.globl _n51_wifi_core_code_fffffff00807281c
_n51_wifi_core_code_fffffff00807281c:
// 0xfffffff00807281c: sub sp, sp, #0x130
sub sp, sp, #0x130
.globl _n51_wifi_core_code_fffffff008072820
_n51_wifi_core_code_fffffff008072820:
// 0xfffffff008072820: stp x28, x27, [sp, #0xd0]
stp x28, x27, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff008072824
_n51_wifi_core_code_fffffff008072824:
// 0xfffffff008072824: stp x26, x25, [sp, #0xe0]
stp x26, x25, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008072828
_n51_wifi_core_code_fffffff008072828:
// 0xfffffff008072828: stp x24, x23, [sp, #0xf0]
stp x24, x23, [sp, #0xf0]
.globl _n51_wifi_core_code_fffffff00807282c
_n51_wifi_core_code_fffffff00807282c:
// 0xfffffff00807282c: stp x22, x21, [sp, #0x100]
stp x22, x21, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff008072830
_n51_wifi_core_code_fffffff008072830:
// 0xfffffff008072830: stp x20, x19, [sp, #0x110]
stp x20, x19, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff008072834
_n51_wifi_core_code_fffffff008072834:
// 0xfffffff008072834: stp x29, x30, [sp, #0x120]
stp x29, x30, [sp, #0x120]
.globl _n51_wifi_core_code_fffffff008072838
_n51_wifi_core_code_fffffff008072838:
// 0xfffffff008072838: add x29, sp, #0x120
add x29, sp, #0x120
.globl _n51_wifi_core_code_fffffff00807283c
_n51_wifi_core_code_fffffff00807283c:
// 0xfffffff00807283c: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008072840
_n51_wifi_core_code_fffffff008072840:
// 0xfffffff008072840: nop 
nop 
.globl _n51_wifi_core_code_fffffff008072844
_n51_wifi_core_code_fffffff008072844:
// 0xfffffff008072844: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff008072848
_n51_wifi_core_code_fffffff008072848:
// 0xfffffff008072848: stur x8, [x29, #-0x58]
stur x8, [x29, #-0x58]
.globl _n51_wifi_core_code_fffffff00807284c
_n51_wifi_core_code_fffffff00807284c:
// 0xfffffff00807284c: mov w26, #0x8100
mov w26, #0x8100
.globl _n51_wifi_core_code_fffffff008072850
_n51_wifi_core_code_fffffff008072850:
// 0xfffffff008072850: movk w26, #0xe3ff, lsl #16
movk w26, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072854
_n51_wifi_core_code_fffffff008072854:
// 0xfffffff008072854: ldr x21, [x1, #0xc8]
ldr x21, [x1, #0xc8]
.globl _n51_wifi_core_code_fffffff008072858
_n51_wifi_core_code_fffffff008072858:
// 0xfffffff008072858: cbz x21, #0xfffffff008072978
cbz x21, _n51_wifi_core_code_fffffff008072978
.globl _n51_wifi_core_code_fffffff00807285c
_n51_wifi_core_code_fffffff00807285c:
// 0xfffffff00807285c: mov x22, x1
mov x22, x1
.globl _n51_wifi_core_code_fffffff008072860
_n51_wifi_core_code_fffffff008072860:
// 0xfffffff008072860: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008072864
_n51_wifi_core_code_fffffff008072864:
// 0xfffffff008072864: ldr x19, [x0, #0xe0]
ldr x19, [x0, #0xe0]
.globl _n51_wifi_core_code_fffffff008072868
_n51_wifi_core_code_fffffff008072868:
// 0xfffffff008072868: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00807286c
_n51_wifi_core_code_fffffff00807286c:
// 0xfffffff00807286c: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff008072870
_n51_wifi_core_code_fffffff008072870:
// 0xfffffff008072870: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008072874
_n51_wifi_core_code_fffffff008072874:
// 0xfffffff008072874: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072878
_n51_wifi_core_code_fffffff008072878:
// 0xfffffff008072878: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff00807287c
_n51_wifi_core_code_fffffff00807287c:
// 0xfffffff00807287c: mov x5, x0
mov x5, x0
.globl _n51_wifi_core_code_fffffff008072880
_n51_wifi_core_code_fffffff008072880:
// 0xfffffff008072880: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff008072884
_n51_wifi_core_code_fffffff008072884:
// 0xfffffff008072884: adrp x3, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072888
_n51_wifi_core_code_fffffff008072888:
// 0xfffffff008072888: add x3, x3, #0xb87
adrp x3, L_n51_commander_string_fffffff00725eb87@PAGE
add x3, x3, L_n51_commander_string_fffffff00725eb87@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807288c
_n51_wifi_core_code_fffffff00807288c:
// 0xfffffff00807288c: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008072890
_n51_wifi_core_code_fffffff008072890:
// 0xfffffff008072890: mov w2, #0x20000000
mov w2, #0x20000000
.globl _n51_wifi_core_code_fffffff008072894
_n51_wifi_core_code_fffffff008072894:
// 0xfffffff008072894: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008072898
_n51_wifi_core_code_fffffff008072898:
// 0xfffffff008072898: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00807289c
_n51_wifi_core_code_fffffff00807289c:
// 0xfffffff00807289c: mov x4, x23
mov x4, x23
.globl _n51_wifi_core_code_fffffff0080728a0
_n51_wifi_core_code_fffffff0080728a0:
// 0xfffffff0080728a0: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff0080728a4
_n51_wifi_core_code_fffffff0080728a4:
// 0xfffffff0080728a4: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff0080728a8
_n51_wifi_core_code_fffffff0080728a8:
// 0xfffffff0080728a8: stp xzr, xzr, [sp, #0x68]
stp xzr, xzr, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff0080728ac
_n51_wifi_core_code_fffffff0080728ac:
// 0xfffffff0080728ac: str wzr, [sp, #0x78]
str wzr, [sp, #0x78]
.globl _n51_wifi_core_code_fffffff0080728b0
_n51_wifi_core_code_fffffff0080728b0:
// 0xfffffff0080728b0: add x2, sp, #0x68
add x2, sp, #0x68
.globl _n51_wifi_core_code_fffffff0080728b4
_n51_wifi_core_code_fffffff0080728b4:
// 0xfffffff0080728b4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080728b8
_n51_wifi_core_code_fffffff0080728b8:
// 0xfffffff0080728b8: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080728bc
_n51_wifi_core_code_fffffff0080728bc:
// 0xfffffff0080728bc: bl #0xfffffff008073338
bl _n51_wifi_core_code_fffffff008073338
.globl _n51_wifi_core_code_fffffff0080728c0
_n51_wifi_core_code_fffffff0080728c0:
// 0xfffffff0080728c0: cbz w0, #0xfffffff008072980
cbz w0, _n51_wifi_core_code_fffffff008072980
.globl _n51_wifi_core_code_fffffff0080728c4
_n51_wifi_core_code_fffffff0080728c4:
// 0xfffffff0080728c4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080728c8
_n51_wifi_core_code_fffffff0080728c8:
// 0xfffffff0080728c8: ldr x22, [x20, #0xe0]
ldr x22, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff0080728cc
_n51_wifi_core_code_fffffff0080728cc:
// 0xfffffff0080728cc: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_core_code_fffffff0080728d0
_n51_wifi_core_code_fffffff0080728d0:
// 0xfffffff0080728d0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080728d4
_n51_wifi_core_code_fffffff0080728d4:
// 0xfffffff0080728d4: tbz w8, #0x1f, #0xfffffff008072ee4
tbz w8, #0x1f, _n51_wifi_core_code_fffffff008072ee4
.globl _n51_wifi_core_code_fffffff0080728d8
_n51_wifi_core_code_fffffff0080728d8:
// 0xfffffff0080728d8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080728dc
_n51_wifi_core_code_fffffff0080728dc:
// 0xfffffff0080728dc: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff0080728e0
_n51_wifi_core_code_fffffff0080728e0:
// 0xfffffff0080728e0: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff0080728e4
_n51_wifi_core_code_fffffff0080728e4:
// 0xfffffff0080728e4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080728e8
_n51_wifi_core_code_fffffff0080728e8:
// 0xfffffff0080728e8: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff0080728ec
_n51_wifi_core_code_fffffff0080728ec:
// 0xfffffff0080728ec: mov x5, x0
mov x5, x0
.globl _n51_wifi_core_code_fffffff0080728f0
_n51_wifi_core_code_fffffff0080728f0:
// 0xfffffff0080728f0: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff0080728f4
_n51_wifi_core_code_fffffff0080728f4:
// 0xfffffff0080728f4: adrp x3, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080728f8
_n51_wifi_core_code_fffffff0080728f8:
// 0xfffffff0080728f8: add x3, x3, #0xc08
adrp x3, L_n51_commander_string_fffffff00725ec08@PAGE
add x3, x3, L_n51_commander_string_fffffff00725ec08@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080728fc
_n51_wifi_core_code_fffffff0080728fc:
// 0xfffffff0080728fc: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008072900
_n51_wifi_core_code_fffffff008072900:
// 0xfffffff008072900: mov x2, #-1
mov x2, #-1
.globl _n51_wifi_core_code_fffffff008072904
_n51_wifi_core_code_fffffff008072904:
// 0xfffffff008072904: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008072908
_n51_wifi_core_code_fffffff008072908:
// 0xfffffff008072908: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00807290c
_n51_wifi_core_code_fffffff00807290c:
// 0xfffffff00807290c: mov x4, x23
mov x4, x23
.globl _n51_wifi_core_code_fffffff008072910
_n51_wifi_core_code_fffffff008072910:
// 0xfffffff008072910: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008072914
_n51_wifi_core_code_fffffff008072914:
// 0xfffffff008072914: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008072918
_n51_wifi_core_code_fffffff008072918:
// 0xfffffff008072918: adrp x8, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff00807291c
_n51_wifi_core_code_fffffff00807291c:
// 0xfffffff00807291c: add x8, x8, #0xc19
adrp x8, L_n51_commander_string_fffffff00725ec19@PAGE
add x8, x8, L_n51_commander_string_fffffff00725ec19@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072920
_n51_wifi_core_code_fffffff008072920:
// 0xfffffff008072920: str x8, [sp, #0x80]
str x8, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008072924
_n51_wifi_core_code_fffffff008072924:
// 0xfffffff008072924: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072928
_n51_wifi_core_code_fffffff008072928:
// 0xfffffff008072928: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff00807292c
_n51_wifi_core_code_fffffff00807292c:
// 0xfffffff00807292c: str x0, [sp, #0x88]
str x0, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff008072930
_n51_wifi_core_code_fffffff008072930:
// 0xfffffff008072930: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072934
_n51_wifi_core_code_fffffff008072934:
// 0xfffffff008072934: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff008072938
_n51_wifi_core_code_fffffff008072938:
// 0xfffffff008072938: stp x0, xzr, [sp, #0x90]
stp x0, xzr, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00807293c
_n51_wifi_core_code_fffffff00807293c:
// 0xfffffff00807293c: stp xzr, xzr, [sp, #0xa0]
stp xzr, xzr, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff008072940
_n51_wifi_core_code_fffffff008072940:
// 0xfffffff008072940: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008072944
_n51_wifi_core_code_fffffff008072944:
// 0xfffffff008072944: ldr d0, [x8, #0xe98]
adrp x8, L_n51_commander_const_fffffff007043e98@PAGE
add x8, x8, L_n51_commander_const_fffffff007043e98@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff008072948
_n51_wifi_core_code_fffffff008072948:
// 0xfffffff008072948: str d0, [sp, #0x40]
str d0, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00807294c
_n51_wifi_core_code_fffffff00807294c:
// 0xfffffff00807294c: add x8, sp, #0x80
add x8, sp, #0x80
.globl _n51_wifi_core_code_fffffff008072950
_n51_wifi_core_code_fffffff008072950:
// 0xfffffff008072950: str x8, [sp, #0x48]
str x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008072954
_n51_wifi_core_code_fffffff008072954:
// 0xfffffff008072954: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff008072958
_n51_wifi_core_code_fffffff008072958:
// 0xfffffff008072958: str w8, [sp, #0x50]
str w8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00807295c
_n51_wifi_core_code_fffffff00807295c:
// 0xfffffff00807295c: str xzr, [sp, #0x58]
str xzr, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008072960
_n51_wifi_core_code_fffffff008072960:
// 0xfffffff008072960: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff008072964
_n51_wifi_core_code_fffffff008072964:
// 0xfffffff008072964: str w0, [sp, #0x60]
str w0, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008072968
_n51_wifi_core_code_fffffff008072968:
// 0xfffffff008072968: ldr x0, [x20, #0xc0]
ldr x0, [x20, #0xc0]
.globl _n51_wifi_core_code_fffffff00807296c
_n51_wifi_core_code_fffffff00807296c:
// 0xfffffff00807296c: add x1, sp, #0x40
add x1, sp, #0x40
.globl _n51_wifi_core_code_fffffff008072970
_n51_wifi_core_code_fffffff008072970:
// 0xfffffff008072970: bl #0xfffffff008030ce0
bl _n51_wifi_core_code_fffffff008030ce0
.globl _n51_wifi_core_code_fffffff008072974
_n51_wifi_core_code_fffffff008072974:
// 0xfffffff008072974: b #0xfffffff008072abc
b _n51_wifi_core_code_fffffff008072abc
.globl _n51_wifi_core_code_fffffff008072978
_n51_wifi_core_code_fffffff008072978:
// 0xfffffff008072978: add w19, w26, #0x301
add w19, w26, #0x301
.globl _n51_wifi_core_code_fffffff00807297c
_n51_wifi_core_code_fffffff00807297c:
// 0xfffffff00807297c: b #0xfffffff008072abc
b _n51_wifi_core_code_fffffff008072abc
.globl _n51_wifi_core_code_fffffff008072980
_n51_wifi_core_code_fffffff008072980:
// 0xfffffff008072980: ldr w8, [sp, #0x70]
ldr w8, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008072984
_n51_wifi_core_code_fffffff008072984:
// 0xfffffff008072984: add w9, w8, #0x46
add w9, w8, #0x46
.globl _n51_wifi_core_code_fffffff008072988
_n51_wifi_core_code_fffffff008072988:
// 0xfffffff008072988: neg w10, w8
neg w10, w8
.globl _n51_wifi_core_code_fffffff00807298c
_n51_wifi_core_code_fffffff00807298c:
// 0xfffffff00807298c: and w10, w10, #0xff
and w10, w10, #0xff
.globl _n51_wifi_core_code_fffffff008072990
_n51_wifi_core_code_fffffff008072990:
// 0xfffffff008072990: orr w10, w10, w26
orr w10, w10, w26
.globl _n51_wifi_core_code_fffffff008072994
_n51_wifi_core_code_fffffff008072994:
// 0xfffffff008072994: cmp w9, #0x46
cmp w9, #0x46
.globl _n51_wifi_core_code_fffffff008072998
_n51_wifi_core_code_fffffff008072998:
// 0xfffffff008072998: csel w9, w26, w10, hi
csel w9, w26, w10, hi
.globl _n51_wifi_core_code_fffffff00807299c
_n51_wifi_core_code_fffffff00807299c:
// 0xfffffff00807299c: cmp w8, #0
cmp w8, #0
.globl _n51_wifi_core_code_fffffff0080729a0
_n51_wifi_core_code_fffffff0080729a0:
// 0xfffffff0080729a0: csel w19, wzr, w9, eq
csel w19, wzr, w9, eq
.globl _n51_wifi_core_code_fffffff0080729a4
_n51_wifi_core_code_fffffff0080729a4:
// 0xfffffff0080729a4: ldr x8, [x20, #0x48]
ldr x8, [x20, #0x48]
.globl _n51_wifi_core_code_fffffff0080729a8
_n51_wifi_core_code_fffffff0080729a8:
// 0xfffffff0080729a8: cbz x8, #0xfffffff008072a6c
cbz x8, _n51_wifi_core_code_fffffff008072a6c
.globl _n51_wifi_core_code_fffffff0080729ac
_n51_wifi_core_code_fffffff0080729ac:
// 0xfffffff0080729ac: ldr x8, [x8, #0x138]
ldr x8, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff0080729b0
_n51_wifi_core_code_fffffff0080729b0:
// 0xfffffff0080729b0: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff0080729b4
_n51_wifi_core_code_fffffff0080729b4:
// 0xfffffff0080729b4: tbz w8, #1, #0xfffffff008072a6c
tbz w8, #1, _n51_wifi_core_code_fffffff008072a6c
.globl _n51_wifi_core_code_fffffff0080729b8
_n51_wifi_core_code_fffffff0080729b8:
// 0xfffffff0080729b8: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff0080729bc
_n51_wifi_core_code_fffffff0080729bc:
// 0xfffffff0080729bc: str w8, [sp, #0x80]
str w8, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff0080729c0
_n51_wifi_core_code_fffffff0080729c0:
// 0xfffffff0080729c0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080729c4
_n51_wifi_core_code_fffffff0080729c4:
// 0xfffffff0080729c4: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff0080729c8
_n51_wifi_core_code_fffffff0080729c8:
// 0xfffffff0080729c8: ldr w8, [sp, #0x6c]
ldr w8, [sp, #0x6c]
.globl _n51_wifi_core_code_fffffff0080729cc
_n51_wifi_core_code_fffffff0080729cc:
// 0xfffffff0080729cc: add x23, x8, #0x10
add x23, x8, #0x10
.globl _n51_wifi_core_code_fffffff0080729d0
_n51_wifi_core_code_fffffff0080729d0:
// 0xfffffff0080729d0: cmp x0, x23
cmp x0, x23
.globl _n51_wifi_core_code_fffffff0080729d4
_n51_wifi_core_code_fffffff0080729d4:
// 0xfffffff0080729d4: b.hs #0xfffffff0080729e4
b.hs _n51_wifi_core_code_fffffff0080729e4
.globl _n51_wifi_core_code_fffffff0080729d8
_n51_wifi_core_code_fffffff0080729d8:
// 0xfffffff0080729d8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080729dc
_n51_wifi_core_code_fffffff0080729dc:
// 0xfffffff0080729dc: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff0080729e0
_n51_wifi_core_code_fffffff0080729e0:
// 0xfffffff0080729e0: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff0080729e4
_n51_wifi_core_code_fffffff0080729e4:
// 0xfffffff0080729e4: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff0080729e8
_n51_wifi_core_code_fffffff0080729e8:
// 0xfffffff0080729e8: bl #0xfffffff008073490
bl _n51_wifi_core_code_fffffff008073490
.globl _n51_wifi_core_code_fffffff0080729ec
_n51_wifi_core_code_fffffff0080729ec:
// 0xfffffff0080729ec: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff0080729f0
_n51_wifi_core_code_fffffff0080729f0:
// 0xfffffff0080729f0: mov w8, #0x10
mov w8, #0x10
.globl _n51_wifi_core_code_fffffff0080729f4
_n51_wifi_core_code_fffffff0080729f4:
// 0xfffffff0080729f4: csel x24, x8, x23, ne
csel x24, x8, x23, ne
.globl _n51_wifi_core_code_fffffff0080729f8
_n51_wifi_core_code_fffffff0080729f8:
// 0xfffffff0080729f8: ldr x25, [x20, #0x48]
ldr x25, [x20, #0x48]
.globl _n51_wifi_core_code_fffffff0080729fc
_n51_wifi_core_code_fffffff0080729fc:
// 0xfffffff0080729fc: cbz w19, #0xfffffff008072a48
cbz w19, _n51_wifi_core_code_fffffff008072a48
.globl _n51_wifi_core_code_fffffff008072a00
_n51_wifi_core_code_fffffff008072a00:
// 0xfffffff008072a00: ldr x0, [x20, #0xc0]
ldr x0, [x20, #0xc0]
.globl _n51_wifi_core_code_fffffff008072a04
_n51_wifi_core_code_fffffff008072a04:
// 0xfffffff008072a04: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008072a08
_n51_wifi_core_code_fffffff008072a08:
// 0xfffffff008072a08: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff008072a0c
_n51_wifi_core_code_fffffff008072a0c:
// 0xfffffff008072a0c: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008072a10
_n51_wifi_core_code_fffffff008072a10:
// 0xfffffff008072a10: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008072a14
_n51_wifi_core_code_fffffff008072a14:
// 0xfffffff008072a14: adrp x8, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff008072a18
_n51_wifi_core_code_fffffff008072a18:
// 0xfffffff008072a18: add x8, x8, #0x382
adrp x8, L_n51_commander_string_fffffff0071bf382@PAGE
add x8, x8, L_n51_commander_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072a1c
_n51_wifi_core_code_fffffff008072a1c:
// 0xfffffff008072a1c: stp x8, x0, [sp]
stp x8, x0, [sp]
.globl _n51_wifi_core_code_fffffff008072a20
_n51_wifi_core_code_fffffff008072a20:
// 0xfffffff008072a20: mov w1, #2
mov w1, #2
.globl _n51_wifi_core_code_fffffff008072a24
_n51_wifi_core_code_fffffff008072a24:
// 0xfffffff008072a24: add x6, sp, #0x80
add x6, sp, #0x80
.globl _n51_wifi_core_code_fffffff008072a28
_n51_wifi_core_code_fffffff008072a28:
// 0xfffffff008072a28: mov w7, #4
mov w7, #4
.globl _n51_wifi_core_code_fffffff008072a2c
_n51_wifi_core_code_fffffff008072a2c:
// 0xfffffff008072a2c: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff008072a30
_n51_wifi_core_code_fffffff008072a30:
// 0xfffffff008072a30: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff008072a34
_n51_wifi_core_code_fffffff008072a34:
// 0xfffffff008072a34: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff008072a38
_n51_wifi_core_code_fffffff008072a38:
// 0xfffffff008072a38: mov x4, x24
mov x4, x24
.globl _n51_wifi_core_code_fffffff008072a3c
_n51_wifi_core_code_fffffff008072a3c:
// 0xfffffff008072a3c: mov x5, x23
mov x5, x23
.globl _n51_wifi_core_code_fffffff008072a40
_n51_wifi_core_code_fffffff008072a40:
// 0xfffffff008072a40: bl #0xfffffff007f69fc8
bl _n51_wifi_capture_code_fffffff007f69fc8
.globl _n51_wifi_core_code_fffffff008072a44
_n51_wifi_core_code_fffffff008072a44:
// 0xfffffff008072a44: b #0xfffffff008072a6c
b _n51_wifi_core_code_fffffff008072a6c
.globl _n51_wifi_core_code_fffffff008072a48
_n51_wifi_core_code_fffffff008072a48:
// 0xfffffff008072a48: mov w1, #2
mov w1, #2
.globl _n51_wifi_core_code_fffffff008072a4c
_n51_wifi_core_code_fffffff008072a4c:
// 0xfffffff008072a4c: add x6, sp, #0x80
add x6, sp, #0x80
.globl _n51_wifi_core_code_fffffff008072a50
_n51_wifi_core_code_fffffff008072a50:
// 0xfffffff008072a50: mov w7, #4
mov w7, #4
.globl _n51_wifi_core_code_fffffff008072a54
_n51_wifi_core_code_fffffff008072a54:
// 0xfffffff008072a54: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff008072a58
_n51_wifi_core_code_fffffff008072a58:
// 0xfffffff008072a58: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff008072a5c
_n51_wifi_core_code_fffffff008072a5c:
// 0xfffffff008072a5c: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff008072a60
_n51_wifi_core_code_fffffff008072a60:
// 0xfffffff008072a60: mov x4, x24
mov x4, x24
.globl _n51_wifi_core_code_fffffff008072a64
_n51_wifi_core_code_fffffff008072a64:
// 0xfffffff008072a64: mov x5, x23
mov x5, x23
.globl _n51_wifi_core_code_fffffff008072a68
_n51_wifi_core_code_fffffff008072a68:
// 0xfffffff008072a68: bl #0xfffffff007f69e8c
bl _n51_wifi_capture_code_fffffff007f69e8c
.globl _n51_wifi_core_code_fffffff008072a6c
_n51_wifi_core_code_fffffff008072a6c:
// 0xfffffff008072a6c: mov w8, #0x8117
mov w8, #0x8117
.globl _n51_wifi_core_code_fffffff008072a70
_n51_wifi_core_code_fffffff008072a70:
// 0xfffffff008072a70: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072a74
_n51_wifi_core_code_fffffff008072a74:
// 0xfffffff008072a74: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072a78
_n51_wifi_core_code_fffffff008072a78:
// 0xfffffff008072a78: b.eq #0xfffffff008072a80
b.eq _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072a7c
_n51_wifi_core_code_fffffff008072a7c:
// 0xfffffff008072a7c: cbnz w19, #0xfffffff008072af8
cbnz w19, _n51_wifi_core_code_fffffff008072af8
.globl _n51_wifi_core_code_fffffff008072a80
_n51_wifi_core_code_fffffff008072a80:
// 0xfffffff008072a80: ldr x21, [x20, #0xe0]
ldr x21, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff008072a84
_n51_wifi_core_code_fffffff008072a84:
// 0xfffffff008072a84: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008072a88
_n51_wifi_core_code_fffffff008072a88:
// 0xfffffff008072a88: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008072a8c
_n51_wifi_core_code_fffffff008072a8c:
// 0xfffffff008072a8c: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008072a90
_n51_wifi_core_code_fffffff008072a90:
// 0xfffffff008072a90: b.lt #0xfffffff008072a9c
b.lt _n51_wifi_core_code_fffffff008072a9c
.globl _n51_wifi_core_code_fffffff008072a94
_n51_wifi_core_code_fffffff008072a94:
// 0xfffffff008072a94: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008072a98
_n51_wifi_core_code_fffffff008072a98:
// 0xfffffff008072a98: tbnz w8, #2, #0xfffffff008072f90
tbnz w8, #2, _n51_wifi_core_code_fffffff008072f90
.globl _n51_wifi_core_code_fffffff008072a9c
_n51_wifi_core_code_fffffff008072a9c:
// 0xfffffff008072a9c: adrp x2, #0xfffffff007188000
nop
.globl _n51_wifi_core_code_fffffff008072aa0
_n51_wifi_core_code_fffffff008072aa0:
// 0xfffffff008072aa0: add x2, x2, #0x971
adrp x2, L_n51_commander_string_fffffff007188971@PAGE
add x2, x2, L_n51_commander_string_fffffff007188971@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072aa4
_n51_wifi_core_code_fffffff008072aa4:
// 0xfffffff008072aa4: mov w3, #1
mov w3, #1
.globl _n51_wifi_core_code_fffffff008072aa8
_n51_wifi_core_code_fffffff008072aa8:
// 0xfffffff008072aa8: mov w4, #4
mov w4, #4
.globl _n51_wifi_core_code_fffffff008072aac
_n51_wifi_core_code_fffffff008072aac:
// 0xfffffff008072aac: mov w5, #4
mov w5, #4
.globl _n51_wifi_core_code_fffffff008072ab0
_n51_wifi_core_code_fffffff008072ab0:
// 0xfffffff008072ab0: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008072ab4
_n51_wifi_core_code_fffffff008072ab4:
// 0xfffffff008072ab4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff008072ab8
_n51_wifi_core_code_fffffff008072ab8:
// 0xfffffff008072ab8: bl #0xfffffff0080722e4
bl _n51_wifi_core_code_fffffff0080722e4
.globl _n51_wifi_core_code_fffffff008072abc
_n51_wifi_core_code_fffffff008072abc:
// 0xfffffff008072abc: ldur x8, [x29, #-0x58]
ldur x8, [x29, #-0x58]
.globl _n51_wifi_core_code_fffffff008072ac0
_n51_wifi_core_code_fffffff008072ac0:
// 0xfffffff008072ac0: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008072ac4
_n51_wifi_core_code_fffffff008072ac4:
// 0xfffffff008072ac4: nop 
nop 
.globl _n51_wifi_core_code_fffffff008072ac8
_n51_wifi_core_code_fffffff008072ac8:
// 0xfffffff008072ac8: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff008072acc
_n51_wifi_core_code_fffffff008072acc:
// 0xfffffff008072acc: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff008072ad0
_n51_wifi_core_code_fffffff008072ad0:
// 0xfffffff008072ad0: b.ne #0xfffffff008073070
b.ne _n51_wifi_core_code_fffffff008073070
.globl _n51_wifi_core_code_fffffff008072ad4
_n51_wifi_core_code_fffffff008072ad4:
// 0xfffffff008072ad4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008072ad8
_n51_wifi_core_code_fffffff008072ad8:
// 0xfffffff008072ad8: ldp x29, x30, [sp, #0x120]
ldp x29, x30, [sp, #0x120]
.globl _n51_wifi_core_code_fffffff008072adc
_n51_wifi_core_code_fffffff008072adc:
// 0xfffffff008072adc: ldp x20, x19, [sp, #0x110]
ldp x20, x19, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff008072ae0
_n51_wifi_core_code_fffffff008072ae0:
// 0xfffffff008072ae0: ldp x22, x21, [sp, #0x100]
ldp x22, x21, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff008072ae4
_n51_wifi_core_code_fffffff008072ae4:
// 0xfffffff008072ae4: ldp x24, x23, [sp, #0xf0]
ldp x24, x23, [sp, #0xf0]
.globl _n51_wifi_core_code_fffffff008072ae8
_n51_wifi_core_code_fffffff008072ae8:
// 0xfffffff008072ae8: ldp x26, x25, [sp, #0xe0]
ldp x26, x25, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008072aec
_n51_wifi_core_code_fffffff008072aec:
// 0xfffffff008072aec: ldp x28, x27, [sp, #0xd0]
ldp x28, x27, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff008072af0
_n51_wifi_core_code_fffffff008072af0:
// 0xfffffff008072af0: add sp, sp, #0x130
add sp, sp, #0x130
.globl _n51_wifi_core_code_fffffff008072af4
_n51_wifi_core_code_fffffff008072af4:
// 0xfffffff008072af4: ret 
ret 
.globl _n51_wifi_core_code_fffffff008072af8
_n51_wifi_core_code_fffffff008072af8:
// 0xfffffff008072af8: add w24, w26, #0x11
add w24, w26, #0x11
.globl _n51_wifi_core_code_fffffff008072afc
_n51_wifi_core_code_fffffff008072afc:
// 0xfffffff008072afc: cmp w19, w24
cmp w19, w24
.globl _n51_wifi_core_code_fffffff008072b00
_n51_wifi_core_code_fffffff008072b00:
// 0xfffffff008072b00: b.ne #0xfffffff008072b14
b.ne _n51_wifi_core_code_fffffff008072b14
.globl _n51_wifi_core_code_fffffff008072b04
_n51_wifi_core_code_fffffff008072b04:
// 0xfffffff008072b04: ldr w8, [x22, #0x88]
ldr w8, [x22, #0x88]
.globl _n51_wifi_core_code_fffffff008072b08
_n51_wifi_core_code_fffffff008072b08:
// 0xfffffff008072b08: cmp w8, #0x17
cmp w8, #0x17
.globl _n51_wifi_core_code_fffffff008072b0c
_n51_wifi_core_code_fffffff008072b0c:
// 0xfffffff008072b0c: b.eq #0xfffffff008072a80
b.eq _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072b10
_n51_wifi_core_code_fffffff008072b10:
// 0xfffffff008072b10: b #0xfffffff008072b98
b _n51_wifi_core_code_fffffff008072b98
.globl _n51_wifi_core_code_fffffff008072b14
_n51_wifi_core_code_fffffff008072b14:
// 0xfffffff008072b14: mov w8, #0x811b
mov w8, #0x811b
.globl _n51_wifi_core_code_fffffff008072b18
_n51_wifi_core_code_fffffff008072b18:
// 0xfffffff008072b18: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072b1c
_n51_wifi_core_code_fffffff008072b1c:
// 0xfffffff008072b1c: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072b20
_n51_wifi_core_code_fffffff008072b20:
// 0xfffffff008072b20: b.eq #0xfffffff008072b70
b.eq _n51_wifi_core_code_fffffff008072b70
.globl _n51_wifi_core_code_fffffff008072b24
_n51_wifi_core_code_fffffff008072b24:
// 0xfffffff008072b24: mov w8, #0x811c
mov w8, #0x811c
.globl _n51_wifi_core_code_fffffff008072b28
_n51_wifi_core_code_fffffff008072b28:
// 0xfffffff008072b28: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072b2c
_n51_wifi_core_code_fffffff008072b2c:
// 0xfffffff008072b2c: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072b30
_n51_wifi_core_code_fffffff008072b30:
// 0xfffffff008072b30: b.eq #0xfffffff008072b8c
b.eq _n51_wifi_core_code_fffffff008072b8c
.globl _n51_wifi_core_code_fffffff008072b34
_n51_wifi_core_code_fffffff008072b34:
// 0xfffffff008072b34: mov w8, #0x811e
mov w8, #0x811e
.globl _n51_wifi_core_code_fffffff008072b38
_n51_wifi_core_code_fffffff008072b38:
// 0xfffffff008072b38: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072b3c
_n51_wifi_core_code_fffffff008072b3c:
// 0xfffffff008072b3c: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072b40
_n51_wifi_core_code_fffffff008072b40:
// 0xfffffff008072b40: b.ne #0xfffffff008072b98
b.ne _n51_wifi_core_code_fffffff008072b98
.globl _n51_wifi_core_code_fffffff008072b44
_n51_wifi_core_code_fffffff008072b44:
// 0xfffffff008072b44: ldr w8, [x22, #0x88]
ldr w8, [x22, #0x88]
.globl _n51_wifi_core_code_fffffff008072b48
_n51_wifi_core_code_fffffff008072b48:
// 0xfffffff008072b48: cmp w8, #0x33
cmp w8, #0x33
.globl _n51_wifi_core_code_fffffff008072b4c
_n51_wifi_core_code_fffffff008072b4c:
// 0xfffffff008072b4c: b.eq #0xfffffff008072a80
b.eq _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072b50
_n51_wifi_core_code_fffffff008072b50:
// 0xfffffff008072b50: add x0, x22, #0x20
add x0, x22, #0x20
.globl _n51_wifi_core_code_fffffff008072b54
_n51_wifi_core_code_fffffff008072b54:
// 0xfffffff008072b54: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072b58
_n51_wifi_core_code_fffffff008072b58:
// 0xfffffff008072b58: add x1, x1, #0xc2c
adrp x1, L_n51_commander_string_fffffff00725ec2c@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ec2c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072b5c
_n51_wifi_core_code_fffffff008072b5c:
// 0xfffffff008072b5c: mov w2, #0x12
mov w2, #0x12
.globl _n51_wifi_core_code_fffffff008072b60
_n51_wifi_core_code_fffffff008072b60:
// 0xfffffff008072b60: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072b64
_n51_wifi_core_code_fffffff008072b64:
// 0xfffffff008072b64: cbz w0, #0xfffffff008072e58
cbz w0, _n51_wifi_core_code_fffffff008072e58
.globl _n51_wifi_core_code_fffffff008072b68
_n51_wifi_core_code_fffffff008072b68:
// 0xfffffff008072b68: mov w25, #1
mov w25, #1
.globl _n51_wifi_core_code_fffffff008072b6c
_n51_wifi_core_code_fffffff008072b6c:
// 0xfffffff008072b6c: b #0xfffffff008072b9c
b _n51_wifi_core_code_fffffff008072b9c
.globl _n51_wifi_core_code_fffffff008072b70
_n51_wifi_core_code_fffffff008072b70:
// 0xfffffff008072b70: add x0, x22, #0x20
add x0, x22, #0x20
.globl _n51_wifi_core_code_fffffff008072b74
_n51_wifi_core_code_fffffff008072b74:
// 0xfffffff008072b74: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072b78
_n51_wifi_core_code_fffffff008072b78:
// 0xfffffff008072b78: add x1, x1, #0xc3f
adrp x1, L_n51_commander_string_fffffff00725ec3f@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ec3f@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072b7c
_n51_wifi_core_code_fffffff008072b7c:
// 0xfffffff008072b7c: mov w2, #0x19
mov w2, #0x19
.globl _n51_wifi_core_code_fffffff008072b80
_n51_wifi_core_code_fffffff008072b80:
// 0xfffffff008072b80: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072b84
_n51_wifi_core_code_fffffff008072b84:
// 0xfffffff008072b84: cbnz w0, #0xfffffff008072b98
cbnz w0, _n51_wifi_core_code_fffffff008072b98
.globl _n51_wifi_core_code_fffffff008072b88
_n51_wifi_core_code_fffffff008072b88:
// 0xfffffff008072b88: b #0xfffffff008072a80
b _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072b8c
_n51_wifi_core_code_fffffff008072b8c:
// 0xfffffff008072b8c: ldr w8, [x22, #0x88]
ldr w8, [x22, #0x88]
.globl _n51_wifi_core_code_fffffff008072b90
_n51_wifi_core_code_fffffff008072b90:
// 0xfffffff008072b90: cmp w8, #0x54
cmp w8, #0x54
.globl _n51_wifi_core_code_fffffff008072b94
_n51_wifi_core_code_fffffff008072b94:
// 0xfffffff008072b94: b.eq #0xfffffff008072a80
b.eq _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072b98
_n51_wifi_core_code_fffffff008072b98:
// 0xfffffff008072b98: mov w25, #0
mov w25, #0
.globl _n51_wifi_core_code_fffffff008072b9c
_n51_wifi_core_code_fffffff008072b9c:
// 0xfffffff008072b9c: add x23, x22, #0x20
add x23, x22, #0x20
.globl _n51_wifi_core_code_fffffff008072ba0
_n51_wifi_core_code_fffffff008072ba0:
// 0xfffffff008072ba0: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072ba4
_n51_wifi_core_code_fffffff008072ba4:
// 0xfffffff008072ba4: add x1, x1, #0xc59
adrp x1, L_n51_commander_string_fffffff00725ec59@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ec59@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072ba8
_n51_wifi_core_code_fffffff008072ba8:
// 0xfffffff008072ba8: mov w2, #0x18
mov w2, #0x18
.globl _n51_wifi_core_code_fffffff008072bac
_n51_wifi_core_code_fffffff008072bac:
// 0xfffffff008072bac: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072bb0
_n51_wifi_core_code_fffffff008072bb0:
// 0xfffffff008072bb0: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072bb4
_n51_wifi_core_code_fffffff008072bb4:
// 0xfffffff008072bb4: cbz w0, #0xfffffff008072a80
cbz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072bb8
_n51_wifi_core_code_fffffff008072bb8:
// 0xfffffff008072bb8: mov w27, #0
mov w27, #0
.globl _n51_wifi_core_code_fffffff008072bbc
_n51_wifi_core_code_fffffff008072bbc:
// 0xfffffff008072bbc: mov w8, #0x8102
mov w8, #0x8102
.globl _n51_wifi_core_code_fffffff008072bc0
_n51_wifi_core_code_fffffff008072bc0:
// 0xfffffff008072bc0: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072bc4
_n51_wifi_core_code_fffffff008072bc4:
// 0xfffffff008072bc4: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072bc8
_n51_wifi_core_code_fffffff008072bc8:
// 0xfffffff008072bc8: b.le #0xfffffff008072c08
b.le _n51_wifi_core_code_fffffff008072c08
.globl _n51_wifi_core_code_fffffff008072bcc
_n51_wifi_core_code_fffffff008072bcc:
// 0xfffffff008072bcc: mov w8, #0x811a
mov w8, #0x811a
.globl _n51_wifi_core_code_fffffff008072bd0
_n51_wifi_core_code_fffffff008072bd0:
// 0xfffffff008072bd0: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072bd4
_n51_wifi_core_code_fffffff008072bd4:
// 0xfffffff008072bd4: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072bd8
_n51_wifi_core_code_fffffff008072bd8:
// 0xfffffff008072bd8: b.eq #0xfffffff008072c50
b.eq _n51_wifi_core_code_fffffff008072c50
.globl _n51_wifi_core_code_fffffff008072bdc
_n51_wifi_core_code_fffffff008072bdc:
// 0xfffffff008072bdc: mov w8, #0x8115
mov w8, #0x8115
.globl _n51_wifi_core_code_fffffff008072be0
_n51_wifi_core_code_fffffff008072be0:
// 0xfffffff008072be0: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072be4
_n51_wifi_core_code_fffffff008072be4:
// 0xfffffff008072be4: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072be8
_n51_wifi_core_code_fffffff008072be8:
// 0xfffffff008072be8: b.eq #0xfffffff008072c88
b.eq _n51_wifi_core_code_fffffff008072c88
.globl _n51_wifi_core_code_fffffff008072bec
_n51_wifi_core_code_fffffff008072bec:
// 0xfffffff008072bec: mov w8, #0x8103
mov w8, #0x8103
.globl _n51_wifi_core_code_fffffff008072bf0
_n51_wifi_core_code_fffffff008072bf0:
// 0xfffffff008072bf0: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072bf4
_n51_wifi_core_code_fffffff008072bf4:
// 0xfffffff008072bf4: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072bf8
_n51_wifi_core_code_fffffff008072bf8:
// 0xfffffff008072bf8: b.ne #0xfffffff008072ca4
b.ne _n51_wifi_core_code_fffffff008072ca4
.globl _n51_wifi_core_code_fffffff008072bfc
_n51_wifi_core_code_fffffff008072bfc:
// 0xfffffff008072bfc: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072c00
_n51_wifi_core_code_fffffff008072c00:
// 0xfffffff008072c00: add x1, x1, #0xc72
adrp x1, L_n51_commander_string_fffffff00725ec72@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ec72@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072c04
_n51_wifi_core_code_fffffff008072c04:
// 0xfffffff008072c04: b #0xfffffff008072c48
b _n51_wifi_core_code_fffffff008072c48
.globl _n51_wifi_core_code_fffffff008072c08
_n51_wifi_core_code_fffffff008072c08:
// 0xfffffff008072c08: mov w8, #0x8101
mov w8, #0x8101
.globl _n51_wifi_core_code_fffffff008072c0c
_n51_wifi_core_code_fffffff008072c0c:
// 0xfffffff008072c0c: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072c10
_n51_wifi_core_code_fffffff008072c10:
// 0xfffffff008072c10: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072c14
_n51_wifi_core_code_fffffff008072c14:
// 0xfffffff008072c14: b.eq #0xfffffff008072e3c
b.eq _n51_wifi_core_code_fffffff008072e3c
.globl _n51_wifi_core_code_fffffff008072c18
_n51_wifi_core_code_fffffff008072c18:
// 0xfffffff008072c18: mov w8, #0x8102
mov w8, #0x8102
.globl _n51_wifi_core_code_fffffff008072c1c
_n51_wifi_core_code_fffffff008072c1c:
// 0xfffffff008072c1c: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008072c20
_n51_wifi_core_code_fffffff008072c20:
// 0xfffffff008072c20: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072c24
_n51_wifi_core_code_fffffff008072c24:
// 0xfffffff008072c24: b.ne #0xfffffff008072ca4
b.ne _n51_wifi_core_code_fffffff008072ca4
.globl _n51_wifi_core_code_fffffff008072c28
_n51_wifi_core_code_fffffff008072c28:
// 0xfffffff008072c28: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072c2c
_n51_wifi_core_code_fffffff008072c2c:
// 0xfffffff008072c2c: add x1, x1, #0xc91
adrp x1, L_n51_commander_string_fffffff00725ec91@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ec91@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072c30
_n51_wifi_core_code_fffffff008072c30:
// 0xfffffff008072c30: mov w2, #0x1e
mov w2, #0x1e
.globl _n51_wifi_core_code_fffffff008072c34
_n51_wifi_core_code_fffffff008072c34:
// 0xfffffff008072c34: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072c38
_n51_wifi_core_code_fffffff008072c38:
// 0xfffffff008072c38: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072c3c
_n51_wifi_core_code_fffffff008072c3c:
// 0xfffffff008072c3c: cbz w0, #0xfffffff008072a80
cbz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072c40
_n51_wifi_core_code_fffffff008072c40:
// 0xfffffff008072c40: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072c44
_n51_wifi_core_code_fffffff008072c44:
// 0xfffffff008072c44: add x1, x1, #0xcb0
adrp x1, L_n51_commander_string_fffffff00725ecb0@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ecb0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072c48
_n51_wifi_core_code_fffffff008072c48:
// 0xfffffff008072c48: mov w2, #0x1e
mov w2, #0x1e
.globl _n51_wifi_core_code_fffffff008072c4c
_n51_wifi_core_code_fffffff008072c4c:
// 0xfffffff008072c4c: b #0xfffffff008072c94
b _n51_wifi_core_code_fffffff008072c94
.globl _n51_wifi_core_code_fffffff008072c50
_n51_wifi_core_code_fffffff008072c50:
// 0xfffffff008072c50: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072c54
_n51_wifi_core_code_fffffff008072c54:
// 0xfffffff008072c54: add x1, x1, #0xce5
adrp x1, L_n51_commander_string_fffffff00725ece5@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ece5@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072c58
_n51_wifi_core_code_fffffff008072c58:
// 0xfffffff008072c58: mov w2, #0x18
mov w2, #0x18
.globl _n51_wifi_core_code_fffffff008072c5c
_n51_wifi_core_code_fffffff008072c5c:
// 0xfffffff008072c5c: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072c60
_n51_wifi_core_code_fffffff008072c60:
// 0xfffffff008072c60: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072c64
_n51_wifi_core_code_fffffff008072c64:
// 0xfffffff008072c64: cbz w0, #0xfffffff008072a80
cbz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072c68
_n51_wifi_core_code_fffffff008072c68:
// 0xfffffff008072c68: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072c6c
_n51_wifi_core_code_fffffff008072c6c:
// 0xfffffff008072c6c: add x1, x1, #0xcfe
adrp x1, L_n51_commander_string_fffffff00725ecfe@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ecfe@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072c70
_n51_wifi_core_code_fffffff008072c70:
// 0xfffffff008072c70: mov w2, #0x1a
mov w2, #0x1a
.globl _n51_wifi_core_code_fffffff008072c74
_n51_wifi_core_code_fffffff008072c74:
// 0xfffffff008072c74: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072c78
_n51_wifi_core_code_fffffff008072c78:
// 0xfffffff008072c78: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072c7c
_n51_wifi_core_code_fffffff008072c7c:
// 0xfffffff008072c7c: cbz w0, #0xfffffff008072a80
cbz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072c80
_n51_wifi_core_code_fffffff008072c80:
// 0xfffffff008072c80: mov w27, #1
mov w27, #1
.globl _n51_wifi_core_code_fffffff008072c84
_n51_wifi_core_code_fffffff008072c84:
// 0xfffffff008072c84: b #0xfffffff008072ca4
b _n51_wifi_core_code_fffffff008072ca4
.globl _n51_wifi_core_code_fffffff008072c88
_n51_wifi_core_code_fffffff008072c88:
// 0xfffffff008072c88: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072c8c
_n51_wifi_core_code_fffffff008072c8c:
// 0xfffffff008072c8c: add x1, x1, #0xccf
adrp x1, L_n51_commander_string_fffffff00725eccf@PAGE
add x1, x1, L_n51_commander_string_fffffff00725eccf@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072c90
_n51_wifi_core_code_fffffff008072c90:
// 0xfffffff008072c90: mov w2, #0x15
mov w2, #0x15
.globl _n51_wifi_core_code_fffffff008072c94
_n51_wifi_core_code_fffffff008072c94:
// 0xfffffff008072c94: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072c98
_n51_wifi_core_code_fffffff008072c98:
// 0xfffffff008072c98: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072c9c
_n51_wifi_core_code_fffffff008072c9c:
// 0xfffffff008072c9c: cbz w0, #0xfffffff008072a80
cbz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072ca0
_n51_wifi_core_code_fffffff008072ca0:
// 0xfffffff008072ca0: mov w27, #0
mov w27, #0
.globl _n51_wifi_core_code_fffffff008072ca4
_n51_wifi_core_code_fffffff008072ca4:
// 0xfffffff008072ca4: cmp w19, w24
cmp w19, w24
.globl _n51_wifi_core_code_fffffff008072ca8
_n51_wifi_core_code_fffffff008072ca8:
// 0xfffffff008072ca8: b.ne #0xfffffff008072cc4
b.ne _n51_wifi_core_code_fffffff008072cc4
.globl _n51_wifi_core_code_fffffff008072cac
_n51_wifi_core_code_fffffff008072cac:
// 0xfffffff008072cac: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072cb0
_n51_wifi_core_code_fffffff008072cb0:
// 0xfffffff008072cb0: add x1, x1, #0xd2e
adrp x1, L_n51_commander_string_fffffff00725ed2e@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ed2e@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072cb4
_n51_wifi_core_code_fffffff008072cb4:
// 0xfffffff008072cb4: mov w2, #0x1b
mov w2, #0x1b
.globl _n51_wifi_core_code_fffffff008072cb8
_n51_wifi_core_code_fffffff008072cb8:
// 0xfffffff008072cb8: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072cbc
_n51_wifi_core_code_fffffff008072cbc:
// 0xfffffff008072cbc: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072cc0
_n51_wifi_core_code_fffffff008072cc0:
// 0xfffffff008072cc0: cbz w0, #0xfffffff008072a80
cbz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072cc4
_n51_wifi_core_code_fffffff008072cc4:
// 0xfffffff008072cc4: cbz w25, #0xfffffff008072ce0
cbz w25, _n51_wifi_core_code_fffffff008072ce0
.globl _n51_wifi_core_code_fffffff008072cc8
_n51_wifi_core_code_fffffff008072cc8:
// 0xfffffff008072cc8: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072ccc
_n51_wifi_core_code_fffffff008072ccc:
// 0xfffffff008072ccc: add x1, x1, #0xd4a
adrp x1, L_n51_commander_string_fffffff00725ed4a@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ed4a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072cd0
_n51_wifi_core_code_fffffff008072cd0:
// 0xfffffff008072cd0: mov w2, #0x18
mov w2, #0x18
.globl _n51_wifi_core_code_fffffff008072cd4
_n51_wifi_core_code_fffffff008072cd4:
// 0xfffffff008072cd4: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072cd8
_n51_wifi_core_code_fffffff008072cd8:
// 0xfffffff008072cd8: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072cdc
_n51_wifi_core_code_fffffff008072cdc:
// 0xfffffff008072cdc: cbz w0, #0xfffffff008072a80
cbz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072ce0
_n51_wifi_core_code_fffffff008072ce0:
// 0xfffffff008072ce0: add w25, w26, #0x10
add w25, w26, #0x10
.globl _n51_wifi_core_code_fffffff008072ce4
_n51_wifi_core_code_fffffff008072ce4:
// 0xfffffff008072ce4: cmp w19, w25
cmp w19, w25
.globl _n51_wifi_core_code_fffffff008072ce8
_n51_wifi_core_code_fffffff008072ce8:
// 0xfffffff008072ce8: b.ne #0xfffffff008072d04
b.ne _n51_wifi_core_code_fffffff008072d04
.globl _n51_wifi_core_code_fffffff008072cec
_n51_wifi_core_code_fffffff008072cec:
// 0xfffffff008072cec: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072cf0
_n51_wifi_core_code_fffffff008072cf0:
// 0xfffffff008072cf0: add x1, x1, #0xd63
adrp x1, L_n51_commander_string_fffffff00725ed63@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ed63@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072cf4
_n51_wifi_core_code_fffffff008072cf4:
// 0xfffffff008072cf4: mov w2, #0x12
mov w2, #0x12
.globl _n51_wifi_core_code_fffffff008072cf8
_n51_wifi_core_code_fffffff008072cf8:
// 0xfffffff008072cf8: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072cfc
_n51_wifi_core_code_fffffff008072cfc:
// 0xfffffff008072cfc: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072d00
_n51_wifi_core_code_fffffff008072d00:
// 0xfffffff008072d00: cbz w0, #0xfffffff008072a80
cbz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072d04
_n51_wifi_core_code_fffffff008072d04:
// 0xfffffff008072d04: cbz w27, #0xfffffff008072d20
cbz w27, _n51_wifi_core_code_fffffff008072d20
.globl _n51_wifi_core_code_fffffff008072d08
_n51_wifi_core_code_fffffff008072d08:
// 0xfffffff008072d08: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072d0c
_n51_wifi_core_code_fffffff008072d0c:
// 0xfffffff008072d0c: add x1, x1, #0xd63
adrp x1, L_n51_commander_string_fffffff00725ed63@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ed63@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072d10
_n51_wifi_core_code_fffffff008072d10:
// 0xfffffff008072d10: mov w2, #0x12
mov w2, #0x12
.globl _n51_wifi_core_code_fffffff008072d14
_n51_wifi_core_code_fffffff008072d14:
// 0xfffffff008072d14: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072d18
_n51_wifi_core_code_fffffff008072d18:
// 0xfffffff008072d18: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072d1c
_n51_wifi_core_code_fffffff008072d1c:
// 0xfffffff008072d1c: cbz w0, #0xfffffff008072a80
cbz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072d20
_n51_wifi_core_code_fffffff008072d20:
// 0xfffffff008072d20: add w8, w26, #4
add w8, w26, #4
.globl _n51_wifi_core_code_fffffff008072d24
_n51_wifi_core_code_fffffff008072d24:
// 0xfffffff008072d24: cmp w19, w8
cmp w19, w8
.globl _n51_wifi_core_code_fffffff008072d28
_n51_wifi_core_code_fffffff008072d28:
// 0xfffffff008072d28: b.ne #0xfffffff008072d38
b.ne _n51_wifi_core_code_fffffff008072d38
.globl _n51_wifi_core_code_fffffff008072d2c
_n51_wifi_core_code_fffffff008072d2c:
// 0xfffffff008072d2c: ldr w8, [x22, #0x88]
ldr w8, [x22, #0x88]
.globl _n51_wifi_core_code_fffffff008072d30
_n51_wifi_core_code_fffffff008072d30:
// 0xfffffff008072d30: cmp w8, #0x35
cmp w8, #0x35
.globl _n51_wifi_core_code_fffffff008072d34
_n51_wifi_core_code_fffffff008072d34:
// 0xfffffff008072d34: b.eq #0xfffffff008072a80
b.eq _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072d38
_n51_wifi_core_code_fffffff008072d38:
// 0xfffffff008072d38: ldr x24, [x20, #0xe0]
ldr x24, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff008072d3c
_n51_wifi_core_code_fffffff008072d3c:
// 0xfffffff008072d3c: ldr x8, [x24, #0x138]
ldr x8, [x24, #0x138]
.globl _n51_wifi_core_code_fffffff008072d40
_n51_wifi_core_code_fffffff008072d40:
// 0xfffffff008072d40: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008072d44
_n51_wifi_core_code_fffffff008072d44:
// 0xfffffff008072d44: tbz w8, #0x1f, #0xfffffff008072fd8
tbz w8, #0x1f, _n51_wifi_core_code_fffffff008072fd8
.globl _n51_wifi_core_code_fffffff008072d48
_n51_wifi_core_code_fffffff008072d48:
// 0xfffffff008072d48: adrp x2, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072d4c
_n51_wifi_core_code_fffffff008072d4c:
// 0xfffffff008072d4c: add x2, x2, #0xda4
adrp x2, L_n51_commander_string_fffffff00725eda4@PAGE
add x2, x2, L_n51_commander_string_fffffff00725eda4@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072d50
_n51_wifi_core_code_fffffff008072d50:
// 0xfffffff008072d50: mov w23, #4
mov w23, #4
.globl _n51_wifi_core_code_fffffff008072d54
_n51_wifi_core_code_fffffff008072d54:
// 0xfffffff008072d54: mov w3, #1
mov w3, #1
.globl _n51_wifi_core_code_fffffff008072d58
_n51_wifi_core_code_fffffff008072d58:
// 0xfffffff008072d58: mov w4, #4
mov w4, #4
.globl _n51_wifi_core_code_fffffff008072d5c
_n51_wifi_core_code_fffffff008072d5c:
// 0xfffffff008072d5c: mov x5, #-1
mov x5, #-1
.globl _n51_wifi_core_code_fffffff008072d60
_n51_wifi_core_code_fffffff008072d60:
// 0xfffffff008072d60: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008072d64
_n51_wifi_core_code_fffffff008072d64:
// 0xfffffff008072d64: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff008072d68
_n51_wifi_core_code_fffffff008072d68:
// 0xfffffff008072d68: bl #0xfffffff0080722e4
bl _n51_wifi_core_code_fffffff0080722e4
.globl _n51_wifi_core_code_fffffff008072d6c
_n51_wifi_core_code_fffffff008072d6c:
// 0xfffffff008072d6c: adrp x8, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072d70
_n51_wifi_core_code_fffffff008072d70:
// 0xfffffff008072d70: add x8, x8, #0xdaf
adrp x8, L_n51_commander_string_fffffff00725edaf@PAGE
add x8, x8, L_n51_commander_string_fffffff00725edaf@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072d74
_n51_wifi_core_code_fffffff008072d74:
// 0xfffffff008072d74: str x8, [sp, #0x80]
str x8, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008072d78
_n51_wifi_core_code_fffffff008072d78:
// 0xfffffff008072d78: ldr x8, [x22, #0xb8]
ldr x8, [x22, #0xb8]
.globl _n51_wifi_core_code_fffffff008072d7c
_n51_wifi_core_code_fffffff008072d7c:
// 0xfffffff008072d7c: ldr x9, [x8, #0x28]
ldr x9, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008072d80
_n51_wifi_core_code_fffffff008072d80:
// 0xfffffff008072d80: ldr w10, [x8, #0x38]
ldr w10, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff008072d84
_n51_wifi_core_code_fffffff008072d84:
// 0xfffffff008072d84: add x9, x9, x10
add x9, x9, x10
.globl _n51_wifi_core_code_fffffff008072d88
_n51_wifi_core_code_fffffff008072d88:
// 0xfffffff008072d88: str x9, [sp, #0x88]
str x9, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff008072d8c
_n51_wifi_core_code_fffffff008072d8c:
// 0xfffffff008072d8c: ldr x8, [x8, #0x30]
ldr x8, [x8, #0x30]
.globl _n51_wifi_core_code_fffffff008072d90
_n51_wifi_core_code_fffffff008072d90:
// 0xfffffff008072d90: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072d94
_n51_wifi_core_code_fffffff008072d94:
// 0xfffffff008072d94: add x9, x9, #0xdc2
adrp x9, L_n51_commander_string_fffffff00725edc2@PAGE
add x9, x9, L_n51_commander_string_fffffff00725edc2@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072d98
_n51_wifi_core_code_fffffff008072d98:
// 0xfffffff008072d98: stp x8, x9, [sp, #0x90]
stp x8, x9, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008072d9c
_n51_wifi_core_code_fffffff008072d9c:
// 0xfffffff008072d9c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072da0
_n51_wifi_core_code_fffffff008072da0:
// 0xfffffff008072da0: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff008072da4
_n51_wifi_core_code_fffffff008072da4:
// 0xfffffff008072da4: str x0, [sp, #0xa0]
str x0, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff008072da8
_n51_wifi_core_code_fffffff008072da8:
// 0xfffffff008072da8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072dac
_n51_wifi_core_code_fffffff008072dac:
// 0xfffffff008072dac: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff008072db0
_n51_wifi_core_code_fffffff008072db0:
// 0xfffffff008072db0: stp x0, xzr, [sp, #0xa8]
stp x0, xzr, [sp, #0xa8]
.globl _n51_wifi_core_code_fffffff008072db4
_n51_wifi_core_code_fffffff008072db4:
// 0xfffffff008072db4: stp xzr, xzr, [sp, #0xb8]
stp xzr, xzr, [sp, #0xb8]
.globl _n51_wifi_core_code_fffffff008072db8
_n51_wifi_core_code_fffffff008072db8:
// 0xfffffff008072db8: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008072dbc
_n51_wifi_core_code_fffffff008072dbc:
// 0xfffffff008072dbc: ldr d0, [x8, #0xea0]
adrp x8, L_n51_commander_const_fffffff007043ea0@PAGE
add x8, x8, L_n51_commander_const_fffffff007043ea0@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff008072dc0
_n51_wifi_core_code_fffffff008072dc0:
// 0xfffffff008072dc0: str d0, [sp, #0x40]
str d0, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008072dc4
_n51_wifi_core_code_fffffff008072dc4:
// 0xfffffff008072dc4: add x8, sp, #0x80
add x8, sp, #0x80
.globl _n51_wifi_core_code_fffffff008072dc8
_n51_wifi_core_code_fffffff008072dc8:
// 0xfffffff008072dc8: str x8, [sp, #0x48]
str x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008072dcc
_n51_wifi_core_code_fffffff008072dcc:
// 0xfffffff008072dcc: str w23, [sp, #0x50]
str w23, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008072dd0
_n51_wifi_core_code_fffffff008072dd0:
// 0xfffffff008072dd0: str xzr, [sp, #0x58]
str xzr, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008072dd4
_n51_wifi_core_code_fffffff008072dd4:
// 0xfffffff008072dd4: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff008072dd8
_n51_wifi_core_code_fffffff008072dd8:
// 0xfffffff008072dd8: str w0, [sp, #0x60]
str w0, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008072ddc
_n51_wifi_core_code_fffffff008072ddc:
// 0xfffffff008072ddc: ldr x21, [x20, #0xe0]
ldr x21, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff008072de0
_n51_wifi_core_code_fffffff008072de0:
// 0xfffffff008072de0: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008072de4
_n51_wifi_core_code_fffffff008072de4:
// 0xfffffff008072de4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008072de8
_n51_wifi_core_code_fffffff008072de8:
// 0xfffffff008072de8: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff008072dec
_n51_wifi_core_code_fffffff008072dec:
// 0xfffffff008072dec: b.ge #0xfffffff008073018
b.ge _n51_wifi_core_code_fffffff008073018
.globl _n51_wifi_core_code_fffffff008072df0
_n51_wifi_core_code_fffffff008072df0:
// 0xfffffff008072df0: mov w8, #0x7efc
mov w8, #0x7efc
.globl _n51_wifi_core_code_fffffff008072df4
_n51_wifi_core_code_fffffff008072df4:
// 0xfffffff008072df4: movk w8, #0x1c00, lsl #16
movk w8, #0x1c00, lsl #16
.globl _n51_wifi_core_code_fffffff008072df8
_n51_wifi_core_code_fffffff008072df8:
// 0xfffffff008072df8: add w8, w19, w8
add w8, w19, w8
.globl _n51_wifi_core_code_fffffff008072dfc
_n51_wifi_core_code_fffffff008072dfc:
// 0xfffffff008072dfc: cmp w8, #0x18
cmp w8, #0x18
.globl _n51_wifi_core_code_fffffff008072e00
_n51_wifi_core_code_fffffff008072e00:
// 0xfffffff008072e00: b.hi #0xfffffff008072e30
b.hi _n51_wifi_core_code_fffffff008072e30
.globl _n51_wifi_core_code_fffffff008072e04
_n51_wifi_core_code_fffffff008072e04:
// 0xfffffff008072e04: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff008072e08
_n51_wifi_core_code_fffffff008072e08:
// 0xfffffff008072e08: lsl w9, w9, w8
lsl w9, w9, w8
.globl _n51_wifi_core_code_fffffff008072e0c
_n51_wifi_core_code_fffffff008072e0c:
// 0xfffffff008072e0c: mov w10, #0x2082
mov w10, #0x2082
.globl _n51_wifi_core_code_fffffff008072e10
_n51_wifi_core_code_fffffff008072e10:
// 0xfffffff008072e10: movk w10, #0x108, lsl #16
movk w10, #0x108, lsl #16
.globl _n51_wifi_core_code_fffffff008072e14
_n51_wifi_core_code_fffffff008072e14:
// 0xfffffff008072e14: tst w9, w10
tst w9, w10
.globl _n51_wifi_core_code_fffffff008072e18
_n51_wifi_core_code_fffffff008072e18:
// 0xfffffff008072e18: b.ne #0xfffffff008072e70
b.ne _n51_wifi_core_code_fffffff008072e70
.globl _n51_wifi_core_code_fffffff008072e1c
_n51_wifi_core_code_fffffff008072e1c:
// 0xfffffff008072e1c: cbz w8, #0xfffffff008072e64
cbz w8, _n51_wifi_core_code_fffffff008072e64
.globl _n51_wifi_core_code_fffffff008072e20
_n51_wifi_core_code_fffffff008072e20:
// 0xfffffff008072e20: cmp w8, #0xc
cmp w8, #0xc
.globl _n51_wifi_core_code_fffffff008072e24
_n51_wifi_core_code_fffffff008072e24:
// 0xfffffff008072e24: b.ne #0xfffffff008072e30
b.ne _n51_wifi_core_code_fffffff008072e30
.globl _n51_wifi_core_code_fffffff008072e28
_n51_wifi_core_code_fffffff008072e28:
// 0xfffffff008072e28: ldrb w8, [x20, #0xbc]
ldrb w8, [x20, #0xbc]
.globl _n51_wifi_core_code_fffffff008072e2c
_n51_wifi_core_code_fffffff008072e2c:
// 0xfffffff008072e2c: cbz w8, #0xfffffff008072e80
cbz w8, _n51_wifi_core_code_fffffff008072e80
.globl _n51_wifi_core_code_fffffff008072e30
_n51_wifi_core_code_fffffff008072e30:
// 0xfffffff008072e30: ldr w8, [sp, #0x50]
ldr w8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008072e34
_n51_wifi_core_code_fffffff008072e34:
// 0xfffffff008072e34: orr w8, w8, #2
orr w8, w8, #2
.globl _n51_wifi_core_code_fffffff008072e38
_n51_wifi_core_code_fffffff008072e38:
// 0xfffffff008072e38: b #0xfffffff008072e6c
b _n51_wifi_core_code_fffffff008072e6c
.globl _n51_wifi_core_code_fffffff008072e3c
_n51_wifi_core_code_fffffff008072e3c:
// 0xfffffff008072e3c: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072e40
_n51_wifi_core_code_fffffff008072e40:
// 0xfffffff008072e40: add x1, x1, #0xd19
adrp x1, L_n51_commander_string_fffffff00725ed19@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ed19@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072e44
_n51_wifi_core_code_fffffff008072e44:
// 0xfffffff008072e44: mov w2, #0x14
mov w2, #0x14
.globl _n51_wifi_core_code_fffffff008072e48
_n51_wifi_core_code_fffffff008072e48:
// 0xfffffff008072e48: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008072e4c
_n51_wifi_core_code_fffffff008072e4c:
// 0xfffffff008072e4c: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008072e50
_n51_wifi_core_code_fffffff008072e50:
// 0xfffffff008072e50: cbnz w0, #0xfffffff008072a80
cbnz w0, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072e54
_n51_wifi_core_code_fffffff008072e54:
// 0xfffffff008072e54: b #0xfffffff008072ca0
b _n51_wifi_core_code_fffffff008072ca0
.globl _n51_wifi_core_code_fffffff008072e58
_n51_wifi_core_code_fffffff008072e58:
// 0xfffffff008072e58: ldrb w8, [x22, #0x84]
ldrb w8, [x22, #0x84]
.globl _n51_wifi_core_code_fffffff008072e5c
_n51_wifi_core_code_fffffff008072e5c:
// 0xfffffff008072e5c: cbnz w8, #0xfffffff008072a80
cbnz w8, _n51_wifi_core_code_fffffff008072a80
.globl _n51_wifi_core_code_fffffff008072e60
_n51_wifi_core_code_fffffff008072e60:
// 0xfffffff008072e60: b #0xfffffff008072b68
b _n51_wifi_core_code_fffffff008072b68
.globl _n51_wifi_core_code_fffffff008072e64
_n51_wifi_core_code_fffffff008072e64:
// 0xfffffff008072e64: ldr w8, [sp, #0x50]
ldr w8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008072e68
_n51_wifi_core_code_fffffff008072e68:
// 0xfffffff008072e68: orr w8, w8, #1
orr w8, w8, #1
.globl _n51_wifi_core_code_fffffff008072e6c
_n51_wifi_core_code_fffffff008072e6c:
// 0xfffffff008072e6c: str w8, [sp, #0x50]
str w8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008072e70
_n51_wifi_core_code_fffffff008072e70:
// 0xfffffff008072e70: cmp w19, w25
cmp w19, w25
.globl _n51_wifi_core_code_fffffff008072e74
_n51_wifi_core_code_fffffff008072e74:
// 0xfffffff008072e74: b.eq #0xfffffff008072e80
b.eq _n51_wifi_core_code_fffffff008072e80
.globl _n51_wifi_core_code_fffffff008072e78
_n51_wifi_core_code_fffffff008072e78:
// 0xfffffff008072e78: ldr w8, [sp, #0x50]
ldr w8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008072e7c
_n51_wifi_core_code_fffffff008072e7c:
// 0xfffffff008072e7c: cbz w8, #0xfffffff008072abc
cbz w8, _n51_wifi_core_code_fffffff008072abc
.globl _n51_wifi_core_code_fffffff008072e80
_n51_wifi_core_code_fffffff008072e80:
// 0xfffffff008072e80: ldr x0, [x20, #0xc0]
ldr x0, [x20, #0xc0]
.globl _n51_wifi_core_code_fffffff008072e84
_n51_wifi_core_code_fffffff008072e84:
// 0xfffffff008072e84: add x1, sp, #0x40
add x1, sp, #0x40
.globl _n51_wifi_core_code_fffffff008072e88
_n51_wifi_core_code_fffffff008072e88:
// 0xfffffff008072e88: bl #0xfffffff008030ce0
bl _n51_wifi_core_code_fffffff008030ce0
.globl _n51_wifi_core_code_fffffff008072e8c
_n51_wifi_core_code_fffffff008072e8c:
// 0xfffffff008072e8c: cbz w0, #0xfffffff008072abc
cbz w0, _n51_wifi_core_code_fffffff008072abc
.globl _n51_wifi_core_code_fffffff008072e90
_n51_wifi_core_code_fffffff008072e90:
// 0xfffffff008072e90: ldr x21, [x20, #0xe0]
ldr x21, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff008072e94
_n51_wifi_core_code_fffffff008072e94:
// 0xfffffff008072e94: ldr x8, [x21, #0x138]
ldr x8, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008072e98
_n51_wifi_core_code_fffffff008072e98:
// 0xfffffff008072e98: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008072e9c
_n51_wifi_core_code_fffffff008072e9c:
// 0xfffffff008072e9c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008072ea0
_n51_wifi_core_code_fffffff008072ea0:
// 0xfffffff008072ea0: b.lt #0xfffffff008072abc
b.lt _n51_wifi_core_code_fffffff008072abc
.globl _n51_wifi_core_code_fffffff008072ea4
_n51_wifi_core_code_fffffff008072ea4:
// 0xfffffff008072ea4: ldr x8, [x20, #0xc0]
ldr x8, [x20, #0xc0]
.globl _n51_wifi_core_code_fffffff008072ea8
_n51_wifi_core_code_fffffff008072ea8:
// 0xfffffff008072ea8: ldr x9, [x8]
ldr x9, [x8]
.globl _n51_wifi_core_code_fffffff008072eac
_n51_wifi_core_code_fffffff008072eac:
// 0xfffffff008072eac: ldr x9, [x9, #0x468]
ldr x9, [x9, #1136]
.globl _n51_wifi_core_code_fffffff008072eb0
_n51_wifi_core_code_fffffff008072eb0:
// 0xfffffff008072eb0: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff008072eb4
_n51_wifi_core_code_fffffff008072eb4:
// 0xfffffff008072eb4: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008072eb8
_n51_wifi_core_code_fffffff008072eb8:
// 0xfffffff008072eb8: blr x9
blr x9
.globl _n51_wifi_core_code_fffffff008072ebc
_n51_wifi_core_code_fffffff008072ebc:
// 0xfffffff008072ebc: mov w8, #0x47a
mov w8, #0x47a
.globl _n51_wifi_core_code_fffffff008072ec0
_n51_wifi_core_code_fffffff008072ec0:
// 0xfffffff008072ec0: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072ec4
_n51_wifi_core_code_fffffff008072ec4:
// 0xfffffff008072ec4: add x9, x9, #0xbf0
adrp x9, L_n51_commander_string_fffffff00725ebf0@PAGE
add x9, x9, L_n51_commander_string_fffffff00725ebf0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072ec8
_n51_wifi_core_code_fffffff008072ec8:
// 0xfffffff008072ec8: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff008072ecc
_n51_wifi_core_code_fffffff008072ecc:
// 0xfffffff008072ecc: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008072ed0
_n51_wifi_core_code_fffffff008072ed0:
// 0xfffffff008072ed0: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072ed4
_n51_wifi_core_code_fffffff008072ed4:
// 0xfffffff008072ed4: add x1, x1, #0xe16
adrp x1, L_n51_commander_string_fffffff00725ee16@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ee16@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072ed8
_n51_wifi_core_code_fffffff008072ed8:
// 0xfffffff008072ed8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072edc
_n51_wifi_core_code_fffffff008072edc:
// 0xfffffff008072edc: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008072ee0
_n51_wifi_core_code_fffffff008072ee0:
// 0xfffffff008072ee0: b #0xfffffff008072abc
b _n51_wifi_core_code_fffffff008072abc
.globl _n51_wifi_core_code_fffffff008072ee4
_n51_wifi_core_code_fffffff008072ee4:
// 0xfffffff008072ee4: ldrh w24, [sp, #0x78]
ldrh w24, [sp, #0x78]
.globl _n51_wifi_core_code_fffffff008072ee8
_n51_wifi_core_code_fffffff008072ee8:
// 0xfffffff008072ee8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072eec
_n51_wifi_core_code_fffffff008072eec:
// 0xfffffff008072eec: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff008072ef0
_n51_wifi_core_code_fffffff008072ef0:
// 0xfffffff008072ef0: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff008072ef4
_n51_wifi_core_code_fffffff008072ef4:
// 0xfffffff008072ef4: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008072ef8
_n51_wifi_core_code_fffffff008072ef8:
// 0xfffffff008072ef8: adrp x8, #0xfffffff0071c3000
nop
.globl _n51_wifi_core_code_fffffff008072efc
_n51_wifi_core_code_fffffff008072efc:
// 0xfffffff008072efc: add x8, x8, #0x3da
adrp x8, L_n51_commander_string_fffffff0071c33da@PAGE
add x8, x8, L_n51_commander_string_fffffff0071c33da@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072f00
_n51_wifi_core_code_fffffff008072f00:
// 0xfffffff008072f00: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072f04
_n51_wifi_core_code_fffffff008072f04:
// 0xfffffff008072f04: add x9, x9, #0xb91
adrp x9, L_n51_commander_string_fffffff00725eb91@PAGE
add x9, x9, L_n51_commander_string_fffffff00725eb91@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072f08
_n51_wifi_core_code_fffffff008072f08:
// 0xfffffff008072f08: ldrb w10, [sp, #0x68]
ldrb w10, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff008072f0c
_n51_wifi_core_code_fffffff008072f0c:
// 0xfffffff008072f0c: tst w10, #2
tst w10, #2
.globl _n51_wifi_core_code_fffffff008072f10
_n51_wifi_core_code_fffffff008072f10:
// 0xfffffff008072f10: csel x8, x9, x8, eq
csel x8, x9, x8, eq
.globl _n51_wifi_core_code_fffffff008072f14
_n51_wifi_core_code_fffffff008072f14:
// 0xfffffff008072f14: ldr w27, [sp, #0x74]
ldr w27, [sp, #0x74]
.globl _n51_wifi_core_code_fffffff008072f18
_n51_wifi_core_code_fffffff008072f18:
// 0xfffffff008072f18: ldp w25, w9, [sp, #0x6c]
ldp w25, w9, [sp, #0x6c]
.globl _n51_wifi_core_code_fffffff008072f1c
_n51_wifi_core_code_fffffff008072f1c:
// 0xfffffff008072f1c: cbz w9, #0xfffffff008072f54
cbz w9, _n51_wifi_core_code_fffffff008072f54
.globl _n51_wifi_core_code_fffffff008072f20
_n51_wifi_core_code_fffffff008072f20:
// 0xfffffff008072f20: ldr x0, [x20, #0xc0]
ldr x0, [x20, #0xc0]
.globl _n51_wifi_core_code_fffffff008072f24
_n51_wifi_core_code_fffffff008072f24:
// 0xfffffff008072f24: add w10, w9, #0x46
add w10, w9, #0x46
.globl _n51_wifi_core_code_fffffff008072f28
_n51_wifi_core_code_fffffff008072f28:
// 0xfffffff008072f28: neg w9, w9
neg w9, w9
.globl _n51_wifi_core_code_fffffff008072f2c
_n51_wifi_core_code_fffffff008072f2c:
// 0xfffffff008072f2c: and w9, w9, #0xff
and w9, w9, #0xff
.globl _n51_wifi_core_code_fffffff008072f30
_n51_wifi_core_code_fffffff008072f30:
// 0xfffffff008072f30: orr w9, w9, w26
orr w9, w9, w26
.globl _n51_wifi_core_code_fffffff008072f34
_n51_wifi_core_code_fffffff008072f34:
// 0xfffffff008072f34: cmp w10, #0x46
cmp w10, #0x46
.globl _n51_wifi_core_code_fffffff008072f38
_n51_wifi_core_code_fffffff008072f38:
// 0xfffffff008072f38: csel w1, w26, w9, hi
csel w1, w26, w9, hi
.globl _n51_wifi_core_code_fffffff008072f3c
_n51_wifi_core_code_fffffff008072f3c:
// 0xfffffff008072f3c: ldr x9, [x0]
ldr x9, [x0]
.globl _n51_wifi_core_code_fffffff008072f40
_n51_wifi_core_code_fffffff008072f40:
// 0xfffffff008072f40: ldr x9, [x9, #0x468]
ldr x9, [x9, #1136]
.globl _n51_wifi_core_code_fffffff008072f44
_n51_wifi_core_code_fffffff008072f44:
// 0xfffffff008072f44: mov x26, x8
mov x26, x8
.globl _n51_wifi_core_code_fffffff008072f48
_n51_wifi_core_code_fffffff008072f48:
// 0xfffffff008072f48: blr x9
blr x9
.globl _n51_wifi_core_code_fffffff008072f4c
_n51_wifi_core_code_fffffff008072f4c:
// 0xfffffff008072f4c: mov x8, x26
mov x8, x26
.globl _n51_wifi_core_code_fffffff008072f50
_n51_wifi_core_code_fffffff008072f50:
// 0xfffffff008072f50: b #0xfffffff008072f5c
b _n51_wifi_core_code_fffffff008072f5c
.globl _n51_wifi_core_code_fffffff008072f54
_n51_wifi_core_code_fffffff008072f54:
// 0xfffffff008072f54: adrp x0, #0xfffffff0071bd000
nop
.globl _n51_wifi_core_code_fffffff008072f58
_n51_wifi_core_code_fffffff008072f58:
// 0xfffffff008072f58: add x0, x0, #0x164
adrp x0, L_n51_commander_string_fffffff0071bd164@PAGE
add x0, x0, L_n51_commander_string_fffffff0071bd164@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072f5c
_n51_wifi_core_code_fffffff008072f5c:
// 0xfffffff008072f5c: stp x8, x0, [sp, #0x30]
stp x8, x0, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008072f60
_n51_wifi_core_code_fffffff008072f60:
// 0xfffffff008072f60: stp x27, x25, [sp, #0x20]
stp x27, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008072f64
_n51_wifi_core_code_fffffff008072f64:
// 0xfffffff008072f64: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072f68
_n51_wifi_core_code_fffffff008072f68:
// 0xfffffff008072f68: mov w8, #0x44e
mov w8, #0x44e
.globl _n51_wifi_core_code_fffffff008072f6c
_n51_wifi_core_code_fffffff008072f6c:
// 0xfffffff008072f6c: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072f70
_n51_wifi_core_code_fffffff008072f70:
// 0xfffffff008072f70: add x9, x9, #0xbf0
adrp x9, L_n51_commander_string_fffffff00725ebf0@PAGE
add x9, x9, L_n51_commander_string_fffffff00725ebf0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072f74
_n51_wifi_core_code_fffffff008072f74:
// 0xfffffff008072f74: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072f78
_n51_wifi_core_code_fffffff008072f78:
// 0xfffffff008072f78: add x1, x1, #0xb95
adrp x1, L_n51_commander_string_fffffff00725eb95@PAGE
add x1, x1, L_n51_commander_string_fffffff00725eb95@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072f7c
_n51_wifi_core_code_fffffff008072f7c:
// 0xfffffff008072f7c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008072f80
_n51_wifi_core_code_fffffff008072f80:
// 0xfffffff008072f80: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008072f84
_n51_wifi_core_code_fffffff008072f84:
// 0xfffffff008072f84: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff008072f88
_n51_wifi_core_code_fffffff008072f88:
// 0xfffffff008072f88: ldr x22, [x20, #0xe0]
ldr x22, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff008072f8c
_n51_wifi_core_code_fffffff008072f8c:
// 0xfffffff008072f8c: b #0xfffffff0080728d8
b _n51_wifi_core_code_fffffff0080728d8
.globl _n51_wifi_core_code_fffffff008072f90
_n51_wifi_core_code_fffffff008072f90:
// 0xfffffff008072f90: add x23, x22, #0x20
add x23, x22, #0x20
.globl _n51_wifi_core_code_fffffff008072f94
_n51_wifi_core_code_fffffff008072f94:
// 0xfffffff008072f94: ldr x0, [x20, #0xc0]
ldr x0, [x20, #0xc0]
.globl _n51_wifi_core_code_fffffff008072f98
_n51_wifi_core_code_fffffff008072f98:
// 0xfffffff008072f98: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008072f9c
_n51_wifi_core_code_fffffff008072f9c:
// 0xfffffff008072f9c: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff008072fa0
_n51_wifi_core_code_fffffff008072fa0:
// 0xfffffff008072fa0: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008072fa4
_n51_wifi_core_code_fffffff008072fa4:
// 0xfffffff008072fa4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008072fa8
_n51_wifi_core_code_fffffff008072fa8:
// 0xfffffff008072fa8: stp x23, x0, [sp, #0x10]
stp x23, x0, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072fac
_n51_wifi_core_code_fffffff008072fac:
// 0xfffffff008072fac: mov w8, #0x47e
mov w8, #0x47e
.globl _n51_wifi_core_code_fffffff008072fb0
_n51_wifi_core_code_fffffff008072fb0:
// 0xfffffff008072fb0: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072fb4
_n51_wifi_core_code_fffffff008072fb4:
// 0xfffffff008072fb4: add x9, x9, #0xbf0
adrp x9, L_n51_commander_string_fffffff00725ebf0@PAGE
add x9, x9, L_n51_commander_string_fffffff00725ebf0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072fb8
_n51_wifi_core_code_fffffff008072fb8:
// 0xfffffff008072fb8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008072fbc
_n51_wifi_core_code_fffffff008072fbc:
// 0xfffffff008072fbc: adrp x2, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072fc0
_n51_wifi_core_code_fffffff008072fc0:
// 0xfffffff008072fc0: add x2, x2, #0xe39
adrp x2, L_n51_commander_string_fffffff00725ee39@PAGE
add x2, x2, L_n51_commander_string_fffffff00725ee39@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072fc4
_n51_wifi_core_code_fffffff008072fc4:
// 0xfffffff008072fc4: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff008072fc8
_n51_wifi_core_code_fffffff008072fc8:
// 0xfffffff008072fc8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008072fcc
_n51_wifi_core_code_fffffff008072fcc:
// 0xfffffff008072fcc: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff008072fd0
_n51_wifi_core_code_fffffff008072fd0:
// 0xfffffff008072fd0: ldr x21, [x20, #0xe0]
ldr x21, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff008072fd4
_n51_wifi_core_code_fffffff008072fd4:
// 0xfffffff008072fd4: b #0xfffffff008072a9c
b _n51_wifi_core_code_fffffff008072a9c
.globl _n51_wifi_core_code_fffffff008072fd8
_n51_wifi_core_code_fffffff008072fd8:
// 0xfffffff008072fd8: ldr x0, [x20, #0xc0]
ldr x0, [x20, #0xc0]
.globl _n51_wifi_core_code_fffffff008072fdc
_n51_wifi_core_code_fffffff008072fdc:
// 0xfffffff008072fdc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008072fe0
_n51_wifi_core_code_fffffff008072fe0:
// 0xfffffff008072fe0: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff008072fe4
_n51_wifi_core_code_fffffff008072fe4:
// 0xfffffff008072fe4: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008072fe8
_n51_wifi_core_code_fffffff008072fe8:
// 0xfffffff008072fe8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008072fec
_n51_wifi_core_code_fffffff008072fec:
// 0xfffffff008072fec: stp x23, x0, [sp, #0x10]
stp x23, x0, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008072ff0
_n51_wifi_core_code_fffffff008072ff0:
// 0xfffffff008072ff0: mov w8, #0x464
mov w8, #0x464
.globl _n51_wifi_core_code_fffffff008072ff4
_n51_wifi_core_code_fffffff008072ff4:
// 0xfffffff008072ff4: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008072ff8
_n51_wifi_core_code_fffffff008072ff8:
// 0xfffffff008072ff8: add x9, x9, #0xbf0
adrp x9, L_n51_commander_string_fffffff00725ebf0@PAGE
add x9, x9, L_n51_commander_string_fffffff00725ebf0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008072ffc
_n51_wifi_core_code_fffffff008072ffc:
// 0xfffffff008072ffc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073000
_n51_wifi_core_code_fffffff008073000:
// 0xfffffff008073000: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008073004
_n51_wifi_core_code_fffffff008073004:
// 0xfffffff008073004: add x1, x1, #0xd76
adrp x1, L_n51_commander_string_fffffff00725ed76@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ed76@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073008
_n51_wifi_core_code_fffffff008073008:
// 0xfffffff008073008: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff00807300c
_n51_wifi_core_code_fffffff00807300c:
// 0xfffffff00807300c: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff008073010
_n51_wifi_core_code_fffffff008073010:
// 0xfffffff008073010: ldr x24, [x20, #0xe0]
ldr x24, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff008073014
_n51_wifi_core_code_fffffff008073014:
// 0xfffffff008073014: b #0xfffffff008072d48
b _n51_wifi_core_code_fffffff008072d48
.globl _n51_wifi_core_code_fffffff008073018
_n51_wifi_core_code_fffffff008073018:
// 0xfffffff008073018: ldrh w22, [sp, #0x78]
ldrh w22, [sp, #0x78]
.globl _n51_wifi_core_code_fffffff00807301c
_n51_wifi_core_code_fffffff00807301c:
// 0xfffffff00807301c: ldr w23, [sp, #0x74]
ldr w23, [sp, #0x74]
.globl _n51_wifi_core_code_fffffff008073020
_n51_wifi_core_code_fffffff008073020:
// 0xfffffff008073020: ldp w10, w24, [sp, #0x68]
ldp w10, w24, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff008073024
_n51_wifi_core_code_fffffff008073024:
// 0xfffffff008073024: adrp x8, #0xfffffff0071c3000
nop
.globl _n51_wifi_core_code_fffffff008073028
_n51_wifi_core_code_fffffff008073028:
// 0xfffffff008073028: add x8, x8, #0x3da
adrp x8, L_n51_commander_string_fffffff0071c33da@PAGE
add x8, x8, L_n51_commander_string_fffffff0071c33da@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807302c
_n51_wifi_core_code_fffffff00807302c:
// 0xfffffff00807302c: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008073030
_n51_wifi_core_code_fffffff008073030:
// 0xfffffff008073030: add x9, x9, #0xb91
adrp x9, L_n51_commander_string_fffffff00725eb91@PAGE
add x9, x9, L_n51_commander_string_fffffff00725eb91@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073034
_n51_wifi_core_code_fffffff008073034:
// 0xfffffff008073034: tst w10, #2
tst w10, #2
.globl _n51_wifi_core_code_fffffff008073038
_n51_wifi_core_code_fffffff008073038:
// 0xfffffff008073038: csel x26, x9, x8, eq
csel x26, x9, x8, eq
.globl _n51_wifi_core_code_fffffff00807303c
_n51_wifi_core_code_fffffff00807303c:
// 0xfffffff00807303c: ldr x0, [x20, #0xc0]
ldr x0, [x20, #0xc0]
.globl _n51_wifi_core_code_fffffff008073040
_n51_wifi_core_code_fffffff008073040:
// 0xfffffff008073040: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073044
_n51_wifi_core_code_fffffff008073044:
// 0xfffffff008073044: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff008073048
_n51_wifi_core_code_fffffff008073048:
// 0xfffffff008073048: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff00807304c
_n51_wifi_core_code_fffffff00807304c:
// 0xfffffff00807304c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073050
_n51_wifi_core_code_fffffff008073050:
// 0xfffffff008073050: stp x26, x0, [sp, #0x18]
stp x26, x0, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff008073054
_n51_wifi_core_code_fffffff008073054:
// 0xfffffff008073054: stp x23, x24, [sp, #8]
stp x23, x24, [sp, #8]
.globl _n51_wifi_core_code_fffffff008073058
_n51_wifi_core_code_fffffff008073058:
// 0xfffffff008073058: str x22, [sp]
str x22, [sp]
.globl _n51_wifi_core_code_fffffff00807305c
_n51_wifi_core_code_fffffff00807305c:
// 0xfffffff00807305c: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008073060
_n51_wifi_core_code_fffffff008073060:
// 0xfffffff008073060: add x1, x1, #0xdd6
adrp x1, L_n51_commander_string_fffffff00725edd6@PAGE
add x1, x1, L_n51_commander_string_fffffff00725edd6@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073064
_n51_wifi_core_code_fffffff008073064:
// 0xfffffff008073064: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008073068
_n51_wifi_core_code_fffffff008073068:
// 0xfffffff008073068: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff00807306c
_n51_wifi_core_code_fffffff00807306c:
// 0xfffffff00807306c: b #0xfffffff008072df0
b _n51_wifi_core_code_fffffff008072df0
.globl _n51_wifi_core_code_fffffff008073070
_n51_wifi_core_code_fffffff008073070:
// 0xfffffff008073070: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff008073074
_n51_wifi_core_code_fffffff008073074:
// 0xfffffff008073074: sub sp, sp, #0x90
sub sp, sp, #0x90
.globl _n51_wifi_core_code_fffffff008073078
_n51_wifi_core_code_fffffff008073078:
// 0xfffffff008073078: stp x26, x25, [sp, #0x40]
stp x26, x25, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00807307c
_n51_wifi_core_code_fffffff00807307c:
// 0xfffffff00807307c: stp x24, x23, [sp, #0x50]
stp x24, x23, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008073080
_n51_wifi_core_code_fffffff008073080:
// 0xfffffff008073080: stp x22, x21, [sp, #0x60]
stp x22, x21, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008073084
_n51_wifi_core_code_fffffff008073084:
// 0xfffffff008073084: stp x20, x19, [sp, #0x70]
stp x20, x19, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008073088
_n51_wifi_core_code_fffffff008073088:
// 0xfffffff008073088: stp x29, x30, [sp, #0x80]
stp x29, x30, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00807308c
_n51_wifi_core_code_fffffff00807308c:
// 0xfffffff00807308c: add x29, sp, #0x80
add x29, sp, #0x80
.globl _n51_wifi_core_code_fffffff008073090
_n51_wifi_core_code_fffffff008073090:
// 0xfffffff008073090: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008073094
_n51_wifi_core_code_fffffff008073094:
// 0xfffffff008073094: stp xzr, xzr, [sp, #0x30]
stp xzr, xzr, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008073098
_n51_wifi_core_code_fffffff008073098:
// 0xfffffff008073098: ldr x0, [x0, #0xc8]
ldr x0, [x0, #0xc8]
.globl _n51_wifi_core_code_fffffff00807309c
_n51_wifi_core_code_fffffff00807309c:
// 0xfffffff00807309c: cbz x0, #0xfffffff008073108
cbz x0, _n51_wifi_core_code_fffffff008073108
.globl _n51_wifi_core_code_fffffff0080730a0
_n51_wifi_core_code_fffffff0080730a0:
// 0xfffffff0080730a0: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff0080730a4
_n51_wifi_core_code_fffffff0080730a4:
// 0xfffffff0080730a4: cbz x0, #0xfffffff008073108
cbz x0, _n51_wifi_core_code_fffffff008073108
.globl _n51_wifi_core_code_fffffff0080730a8
_n51_wifi_core_code_fffffff0080730a8:
// 0xfffffff0080730a8: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff0080730ac
_n51_wifi_core_code_fffffff0080730ac:
// 0xfffffff0080730ac: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff0080730b0
_n51_wifi_core_code_fffffff0080730b0:
// 0xfffffff0080730b0: add x3, sp, #0x30
add x3, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080730b4
_n51_wifi_core_code_fffffff0080730b4:
// 0xfffffff0080730b4: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff0080730b8
_n51_wifi_core_code_fffffff0080730b8:
// 0xfffffff0080730b8: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff0080730bc
_n51_wifi_core_code_fffffff0080730bc:
// 0xfffffff0080730bc: cbnz w0, #0xfffffff008073108
cbnz w0, _n51_wifi_core_code_fffffff008073108
.globl _n51_wifi_core_code_fffffff0080730c0
_n51_wifi_core_code_fffffff0080730c0:
// 0xfffffff0080730c0: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff0080730c4
_n51_wifi_core_code_fffffff0080730c4:
// 0xfffffff0080730c4: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff0080730c8
_n51_wifi_core_code_fffffff0080730c8:
// 0xfffffff0080730c8: ldr w8, [x19, #0xf8]
ldr w8, [x19, #0xf8]
.globl _n51_wifi_core_code_fffffff0080730cc
_n51_wifi_core_code_fffffff0080730cc:
// 0xfffffff0080730cc: mov w9, #-0x1fffffff
mov w9, #-0x1fffffff
.globl _n51_wifi_core_code_fffffff0080730d0
_n51_wifi_core_code_fffffff0080730d0:
// 0xfffffff0080730d0: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff0080730d4
_n51_wifi_core_code_fffffff0080730d4:
// 0xfffffff0080730d4: b.ne #0xfffffff008073104
b.ne _n51_wifi_core_code_fffffff008073104
.globl _n51_wifi_core_code_fffffff0080730d8
_n51_wifi_core_code_fffffff0080730d8:
// 0xfffffff0080730d8: ldr w8, [sp, #0x3c]
ldr w8, [sp, #0x3c]
.globl _n51_wifi_core_code_fffffff0080730dc
_n51_wifi_core_code_fffffff0080730dc:
// 0xfffffff0080730dc: cbz w8, #0xfffffff008073100
cbz w8, _n51_wifi_core_code_fffffff008073100
.globl _n51_wifi_core_code_fffffff0080730e0
_n51_wifi_core_code_fffffff0080730e0:
// 0xfffffff0080730e0: mov w9, #0x8100
mov w9, #0x8100
.globl _n51_wifi_core_code_fffffff0080730e4
_n51_wifi_core_code_fffffff0080730e4:
// 0xfffffff0080730e4: movk w9, #0xe3ff, lsl #16
movk w9, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff0080730e8
_n51_wifi_core_code_fffffff0080730e8:
// 0xfffffff0080730e8: add w10, w8, #0x46
add w10, w8, #0x46
.globl _n51_wifi_core_code_fffffff0080730ec
_n51_wifi_core_code_fffffff0080730ec:
// 0xfffffff0080730ec: neg w8, w8
neg w8, w8
.globl _n51_wifi_core_code_fffffff0080730f0
_n51_wifi_core_code_fffffff0080730f0:
// 0xfffffff0080730f0: and w8, w8, #0xff
and w8, w8, #0xff
.globl _n51_wifi_core_code_fffffff0080730f4
_n51_wifi_core_code_fffffff0080730f4:
// 0xfffffff0080730f4: orr w8, w8, w9
orr w8, w8, w9
.globl _n51_wifi_core_code_fffffff0080730f8
_n51_wifi_core_code_fffffff0080730f8:
// 0xfffffff0080730f8: cmp w10, #0x46
cmp w10, #0x46
.globl _n51_wifi_core_code_fffffff0080730fc
_n51_wifi_core_code_fffffff0080730fc:
// 0xfffffff0080730fc: csel w8, w9, w8, hi
csel w8, w9, w8, hi
.globl _n51_wifi_core_code_fffffff008073100
_n51_wifi_core_code_fffffff008073100:
// 0xfffffff008073100: str w8, [x19, #0xf8]
str w8, [x19, #0xf8]
.globl _n51_wifi_core_code_fffffff008073104
_n51_wifi_core_code_fffffff008073104:
// 0xfffffff008073104: cbz w8, #0xfffffff0080731c8
cbz w8, _n51_wifi_core_code_fffffff0080731c8
.globl _n51_wifi_core_code_fffffff008073108
_n51_wifi_core_code_fffffff008073108:
// 0xfffffff008073108: mov x23, #0
mov x23, #0
.globl _n51_wifi_core_code_fffffff00807310c
_n51_wifi_core_code_fffffff00807310c:
// 0xfffffff00807310c: mov x24, #0
mov x24, #0
.globl _n51_wifi_core_code_fffffff008073110
_n51_wifi_core_code_fffffff008073110:
// 0xfffffff008073110: ldr x8, [x19, #0xe0]
ldr x8, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073114
_n51_wifi_core_code_fffffff008073114:
// 0xfffffff008073114: cbz x8, #0xfffffff00807316c
cbz x8, _n51_wifi_core_code_fffffff00807316c
.globl _n51_wifi_core_code_fffffff008073118
_n51_wifi_core_code_fffffff008073118:
// 0xfffffff008073118: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff00807311c
_n51_wifi_core_code_fffffff00807311c:
// 0xfffffff00807311c: cbz x0, #0xfffffff00807316c
cbz x0, _n51_wifi_core_code_fffffff00807316c
.globl _n51_wifi_core_code_fffffff008073120
_n51_wifi_core_code_fffffff008073120:
// 0xfffffff008073120: stp xzr, xzr, [sp, #0x20]
stp xzr, xzr, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008073124
_n51_wifi_core_code_fffffff008073124:
// 0xfffffff008073124: cbz x23, #0xfffffff008073138
cbz x23, _n51_wifi_core_code_fffffff008073138
.globl _n51_wifi_core_code_fffffff008073128
_n51_wifi_core_code_fffffff008073128:
// 0xfffffff008073128: ldr w9, [x19, #0xc0]
ldr w9, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff00807312c
_n51_wifi_core_code_fffffff00807312c:
// 0xfffffff00807312c: and x10, x23, #0xffff
and x10, x23, #0xffff
.globl _n51_wifi_core_code_fffffff008073130
_n51_wifi_core_code_fffffff008073130:
// 0xfffffff008073130: bfi x10, x9, #0x10, #0x20
bfi x10, x9, #0x10, #0x20
.globl _n51_wifi_core_code_fffffff008073134
_n51_wifi_core_code_fffffff008073134:
// 0xfffffff008073134: stp x24, x10, [sp, #0x20]
stp x24, x10, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008073138
_n51_wifi_core_code_fffffff008073138:
// 0xfffffff008073138: ldrb w9, [x19, #0x84]
ldrb w9, [x19, #0x84]
.globl _n51_wifi_core_code_fffffff00807313c
_n51_wifi_core_code_fffffff00807313c:
// 0xfffffff00807313c: ldr w10, [x19, #0x88]
ldr w10, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008073140
_n51_wifi_core_code_fffffff008073140:
// 0xfffffff008073140: add x11, x19, #0x8c
add x11, x19, #0x8c
.globl _n51_wifi_core_code_fffffff008073144
_n51_wifi_core_code_fffffff008073144:
// 0xfffffff008073144: ldr w12, [x19, #0xac]
ldr w12, [x19, #0xac]
.globl _n51_wifi_core_code_fffffff008073148
_n51_wifi_core_code_fffffff008073148:
// 0xfffffff008073148: strb w9, [sp, #8]
strb w9, [sp, #8]
.globl _n51_wifi_core_code_fffffff00807314c
_n51_wifi_core_code_fffffff00807314c:
// 0xfffffff00807314c: str w10, [sp, #0xc]
str w10, [sp, #0xc]
.globl _n51_wifi_core_code_fffffff008073150
_n51_wifi_core_code_fffffff008073150:
// 0xfffffff008073150: str x11, [sp, #0x10]
str x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073154
_n51_wifi_core_code_fffffff008073154:
// 0xfffffff008073154: str w12, [sp, #0x18]
str w12, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff008073158
_n51_wifi_core_code_fffffff008073158:
// 0xfffffff008073158: ldr w2, [x19, #0xf8]
ldr w2, [x19, #0xf8]
.globl _n51_wifi_core_code_fffffff00807315c
_n51_wifi_core_code_fffffff00807315c:
// 0xfffffff00807315c: ldr x4, [x19, #0xe8]
ldr x4, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff008073160
_n51_wifi_core_code_fffffff008073160:
// 0xfffffff008073160: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_core_code_fffffff008073164
_n51_wifi_core_code_fffffff008073164:
// 0xfffffff008073164: add x3, sp, #0x20
add x3, sp, #0x20
.globl _n51_wifi_core_code_fffffff008073168
_n51_wifi_core_code_fffffff008073168:
// 0xfffffff008073168: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00807316c
_n51_wifi_core_code_fffffff00807316c:
// 0xfffffff00807316c: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff008073170
_n51_wifi_core_code_fffffff008073170:
// 0xfffffff008073170: cbz x0, #0xfffffff00807317c
cbz x0, _n51_wifi_core_code_fffffff00807317c
.globl _n51_wifi_core_code_fffffff008073174
_n51_wifi_core_code_fffffff008073174:
// 0xfffffff008073174: bl #0xfffffff007ae2a68
bl _mbuf_freem
.globl _n51_wifi_core_code_fffffff008073178
_n51_wifi_core_code_fffffff008073178:
// 0xfffffff008073178: str xzr, [x19, #0xc8]
str xzr, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff00807317c
_n51_wifi_core_code_fffffff00807317c:
// 0xfffffff00807317c: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008073180
_n51_wifi_core_code_fffffff008073180:
// 0xfffffff008073180: str w8, [x19, #0x80]
str w8, [x19, #0x80]
.globl _n51_wifi_core_code_fffffff008073184
_n51_wifi_core_code_fffffff008073184:
// 0xfffffff008073184: ldrb w8, [x19, #0xac]
ldrb w8, [x19, #0xac]
.globl _n51_wifi_core_code_fffffff008073188
_n51_wifi_core_code_fffffff008073188:
// 0xfffffff008073188: tbz w8, #2, #0xfffffff0080731a8
tbz w8, #2, _n51_wifi_core_code_fffffff0080731a8
.globl _n51_wifi_core_code_fffffff00807318c
_n51_wifi_core_code_fffffff00807318c:
// 0xfffffff00807318c: ldr x0, [x19, #0x78]
ldr x0, [x19, #0x78]
.globl _n51_wifi_core_code_fffffff008073190
_n51_wifi_core_code_fffffff008073190:
// 0xfffffff008073190: cbz x0, #0xfffffff0080731a8
cbz x0, _n51_wifi_core_code_fffffff0080731a8
.globl _n51_wifi_core_code_fffffff008073194
_n51_wifi_core_code_fffffff008073194:
// 0xfffffff008073194: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073198
_n51_wifi_core_code_fffffff008073198:
// 0xfffffff008073198: ldr x8, [x8, #0x100]
ldr x8, [x8, #264]
.globl _n51_wifi_core_code_fffffff00807319c
_n51_wifi_core_code_fffffff00807319c:
// 0xfffffff00807319c: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff0080731a0
_n51_wifi_core_code_fffffff0080731a0:
// 0xfffffff0080731a0: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff0080731a4
_n51_wifi_core_code_fffffff0080731a4:
// 0xfffffff0080731a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080731a8
_n51_wifi_core_code_fffffff0080731a8:
// 0xfffffff0080731a8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080731ac
_n51_wifi_core_code_fffffff0080731ac:
// 0xfffffff0080731ac: ldp x29, x30, [sp, #0x80]
ldp x29, x30, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff0080731b0
_n51_wifi_core_code_fffffff0080731b0:
// 0xfffffff0080731b0: ldp x20, x19, [sp, #0x70]
ldp x20, x19, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff0080731b4
_n51_wifi_core_code_fffffff0080731b4:
// 0xfffffff0080731b4: ldp x22, x21, [sp, #0x60]
ldp x22, x21, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff0080731b8
_n51_wifi_core_code_fffffff0080731b8:
// 0xfffffff0080731b8: ldp x24, x23, [sp, #0x50]
ldp x24, x23, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080731bc
_n51_wifi_core_code_fffffff0080731bc:
// 0xfffffff0080731bc: ldp x26, x25, [sp, #0x40]
ldp x26, x25, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080731c0
_n51_wifi_core_code_fffffff0080731c0:
// 0xfffffff0080731c0: add sp, sp, #0x90
add sp, sp, #0x90
.globl _n51_wifi_core_code_fffffff0080731c4
_n51_wifi_core_code_fffffff0080731c4:
// 0xfffffff0080731c4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080731c8
_n51_wifi_core_code_fffffff0080731c8:
// 0xfffffff0080731c8: ldrh w8, [sp, #0x34]
ldrh w8, [sp, #0x34]
.globl _n51_wifi_core_code_fffffff0080731cc
_n51_wifi_core_code_fffffff0080731cc:
// 0xfffffff0080731cc: sub x9, x0, #0x10
sub x9, x0, #0x10
.globl _n51_wifi_core_code_fffffff0080731d0
_n51_wifi_core_code_fffffff0080731d0:
// 0xfffffff0080731d0: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff0080731d4
_n51_wifi_core_code_fffffff0080731d4:
// 0xfffffff0080731d4: csel x23, x8, x9, hi
csel x23, x8, x9, hi
.globl _n51_wifi_core_code_fffffff0080731d8
_n51_wifi_core_code_fffffff0080731d8:
// 0xfffffff0080731d8: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff0080731dc
_n51_wifi_core_code_fffffff0080731dc:
// 0xfffffff0080731dc: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff0080731e0
_n51_wifi_core_code_fffffff0080731e0:
// 0xfffffff0080731e0: add x24, x0, #0x10
add x24, x0, #0x10
.globl _n51_wifi_core_code_fffffff0080731e4
_n51_wifi_core_code_fffffff0080731e4:
// 0xfffffff0080731e4: ldr x8, [x19, #0xd0]
ldr x8, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff0080731e8
_n51_wifi_core_code_fffffff0080731e8:
// 0xfffffff0080731e8: cbz x8, #0xfffffff008073110
cbz x8, _n51_wifi_core_code_fffffff008073110
.globl _n51_wifi_core_code_fffffff0080731ec
_n51_wifi_core_code_fffffff0080731ec:
// 0xfffffff0080731ec: ldr x9, [x8]
ldr x9, [x8]
.globl _n51_wifi_core_code_fffffff0080731f0
_n51_wifi_core_code_fffffff0080731f0:
// 0xfffffff0080731f0: cbz x9, #0xfffffff008073110
cbz x9, _n51_wifi_core_code_fffffff008073110
.globl _n51_wifi_core_code_fffffff0080731f4
_n51_wifi_core_code_fffffff0080731f4:
// 0xfffffff0080731f4: ldr w9, [x19, #0x88]
ldr w9, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff0080731f8
_n51_wifi_core_code_fffffff0080731f8:
// 0xfffffff0080731f8: ldrh w20, [x8, #8]
ldrh w20, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080731fc
_n51_wifi_core_code_fffffff0080731fc:
// 0xfffffff0080731fc: cmp w9, #0x106
cmp w9, #0x106
.globl _n51_wifi_core_code_fffffff008073200
_n51_wifi_core_code_fffffff008073200:
// 0xfffffff008073200: b.ne #0xfffffff008073224
b.ne _n51_wifi_core_code_fffffff008073224
.globl _n51_wifi_core_code_fffffff008073204
_n51_wifi_core_code_fffffff008073204:
// 0xfffffff008073204: cmp w20, #0x7fc
cmp w20, #0x7fc
.globl _n51_wifi_core_code_fffffff008073208
_n51_wifi_core_code_fffffff008073208:
// 0xfffffff008073208: b.hi #0xfffffff008073224
b.hi _n51_wifi_core_code_fffffff008073224
.globl _n51_wifi_core_code_fffffff00807320c
_n51_wifi_core_code_fffffff00807320c:
// 0xfffffff00807320c: add x0, x19, #0x8c
add x0, x19, #0x8c
.globl _n51_wifi_core_code_fffffff008073210
_n51_wifi_core_code_fffffff008073210:
// 0xfffffff008073210: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff008073214
_n51_wifi_core_code_fffffff008073214:
// 0xfffffff008073214: add x8, x0, #1
add x8, x0, #1
.globl _n51_wifi_core_code_fffffff008073218
_n51_wifi_core_code_fffffff008073218:
// 0xfffffff008073218: cmp x23, x8
cmp x23, x8
.globl _n51_wifi_core_code_fffffff00807321c
_n51_wifi_core_code_fffffff00807321c:
// 0xfffffff00807321c: csinc x8, xzr, x0, ls
csinc x8, xzr, x0, ls
.globl _n51_wifi_core_code_fffffff008073220
_n51_wifi_core_code_fffffff008073220:
// 0xfffffff008073220: sub x23, x23, x8
sub x23, x23, x8
.globl _n51_wifi_core_code_fffffff008073224
_n51_wifi_core_code_fffffff008073224:
// 0xfffffff008073224: mov w8, #0x2e8
mov w8, #0x2e8
.globl _n51_wifi_core_code_fffffff008073228
_n51_wifi_core_code_fffffff008073228:
// 0xfffffff008073228: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00807322c
_n51_wifi_core_code_fffffff00807322c:
// 0xfffffff00807322c: add x9, x20, #3
add x9, x20, #3
.globl _n51_wifi_core_code_fffffff008073230
_n51_wifi_core_code_fffffff008073230:
// 0xfffffff008073230: cmp x23, x9
cmp x23, x9
.globl _n51_wifi_core_code_fffffff008073234
_n51_wifi_core_code_fffffff008073234:
// 0xfffffff008073234: b.hi #0xfffffff008073258
b.hi _n51_wifi_core_code_fffffff008073258
.globl _n51_wifi_core_code_fffffff008073238
_n51_wifi_core_code_fffffff008073238:
// 0xfffffff008073238: ldrh w9, [x19, #0xc2]
ldrh w9, [x19, #0xc2]
.globl _n51_wifi_core_code_fffffff00807323c
_n51_wifi_core_code_fffffff00807323c:
// 0xfffffff00807323c: add x9, x9, #3
add x9, x9, #3
.globl _n51_wifi_core_code_fffffff008073240
_n51_wifi_core_code_fffffff008073240:
// 0xfffffff008073240: cmp x23, x9
cmp x23, x9
.globl _n51_wifi_core_code_fffffff008073244
_n51_wifi_core_code_fffffff008073244:
// 0xfffffff008073244: b.hi #0xfffffff008073258
b.hi _n51_wifi_core_code_fffffff008073258
.globl _n51_wifi_core_code_fffffff008073248
_n51_wifi_core_code_fffffff008073248:
// 0xfffffff008073248: ldrh w9, [x19, #0xc0]
ldrh w9, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff00807324c
_n51_wifi_core_code_fffffff00807324c:
// 0xfffffff00807324c: cmp x23, x9
cmp x23, x9
.globl _n51_wifi_core_code_fffffff008073250
_n51_wifi_core_code_fffffff008073250:
// 0xfffffff008073250: b.hs #0xfffffff00807325c
b.hs _n51_wifi_core_code_fffffff00807325c
.globl _n51_wifi_core_code_fffffff008073254
_n51_wifi_core_code_fffffff008073254:
// 0xfffffff008073254: sub w8, w8, #1
sub w8, w8, #1
.globl _n51_wifi_core_code_fffffff008073258
_n51_wifi_core_code_fffffff008073258:
// 0xfffffff008073258: str w8, [x19, #0xf8]
str w8, [x19, #0xf8]
.globl _n51_wifi_core_code_fffffff00807325c
_n51_wifi_core_code_fffffff00807325c:
// 0xfffffff00807325c: cmp x23, x20
cmp x23, x20
.globl _n51_wifi_core_code_fffffff008073260
_n51_wifi_core_code_fffffff008073260:
// 0xfffffff008073260: csel x22, x23, x20, lo
csel x22, x23, x20, lo
.globl _n51_wifi_core_code_fffffff008073264
_n51_wifi_core_code_fffffff008073264:
// 0xfffffff008073264: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff008073268
_n51_wifi_core_code_fffffff008073268:
// 0xfffffff008073268: bl #0xfffffff007ae2ee4
bl _mbuf_len
.globl _n51_wifi_core_code_fffffff00807326c
_n51_wifi_core_code_fffffff00807326c:
// 0xfffffff00807326c: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff008073270
_n51_wifi_core_code_fffffff008073270:
// 0xfffffff008073270: mov x21, x22
mov x21, x22
.globl _n51_wifi_core_code_fffffff008073274
_n51_wifi_core_code_fffffff008073274:
// 0xfffffff008073274: cmp x22, x8
cmp x22, x8
.globl _n51_wifi_core_code_fffffff008073278
_n51_wifi_core_code_fffffff008073278:
// 0xfffffff008073278: b.lo #0xfffffff008073288
b.lo _n51_wifi_core_code_fffffff008073288
.globl _n51_wifi_core_code_fffffff00807327c
_n51_wifi_core_code_fffffff00807327c:
// 0xfffffff00807327c: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff008073280
_n51_wifi_core_code_fffffff008073280:
// 0xfffffff008073280: bl #0xfffffff007ae2ee4
bl _mbuf_len
.globl _n51_wifi_core_code_fffffff008073284
_n51_wifi_core_code_fffffff008073284:
// 0xfffffff008073284: sub x21, x0, #0x10
sub x21, x0, #0x10
.globl _n51_wifi_core_code_fffffff008073288
_n51_wifi_core_code_fffffff008073288:
// 0xfffffff008073288: ldp x0, x8, [x19, #0xc8]
ldp x0, x8, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff00807328c
_n51_wifi_core_code_fffffff00807328c:
// 0xfffffff00807328c: ldr x3, [x8]
ldr x3, [x8]
.globl _n51_wifi_core_code_fffffff008073290
_n51_wifi_core_code_fffffff008073290:
// 0xfffffff008073290: mov w1, #0x10
mov w1, #0x10
.globl _n51_wifi_core_code_fffffff008073294
_n51_wifi_core_code_fffffff008073294:
// 0xfffffff008073294: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff008073298
_n51_wifi_core_code_fffffff008073298:
// 0xfffffff008073298: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff00807329c
_n51_wifi_core_code_fffffff00807329c:
// 0xfffffff00807329c: ldr x8, [x19, #0xd0]
ldr x8, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff0080732a0
_n51_wifi_core_code_fffffff0080732a0:
// 0xfffffff0080732a0: strh w21, [x8, #8]
strh w21, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080732a4
_n51_wifi_core_code_fffffff0080732a4:
// 0xfffffff0080732a4: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff0080732a8
_n51_wifi_core_code_fffffff0080732a8:
// 0xfffffff0080732a8: bl #0xfffffff007ae2e98
bl _mbuf_next
.globl _n51_wifi_core_code_fffffff0080732ac
_n51_wifi_core_code_fffffff0080732ac:
// 0xfffffff0080732ac: cbz x0, #0xfffffff008073110
cbz x0, _n51_wifi_core_code_fffffff008073110
.globl _n51_wifi_core_code_fffffff0080732b0
_n51_wifi_core_code_fffffff0080732b0:
// 0xfffffff0080732b0: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff0080732b4
_n51_wifi_core_code_fffffff0080732b4:
// 0xfffffff0080732b4: bl #0xfffffff007ae2e98
bl _mbuf_next
.globl _n51_wifi_core_code_fffffff0080732b8
_n51_wifi_core_code_fffffff0080732b8:
// 0xfffffff0080732b8: subs x25, x22, x21
subs x25, x22, x21
.globl _n51_wifi_core_code_fffffff0080732bc
_n51_wifi_core_code_fffffff0080732bc:
// 0xfffffff0080732bc: b.eq #0xfffffff008073110
b.eq _n51_wifi_core_code_fffffff008073110
.globl _n51_wifi_core_code_fffffff0080732c0
_n51_wifi_core_code_fffffff0080732c0:
// 0xfffffff0080732c0: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff0080732c4
_n51_wifi_core_code_fffffff0080732c4:
// 0xfffffff0080732c4: cbz x0, #0xfffffff008073110
cbz x0, _n51_wifi_core_code_fffffff008073110
.globl _n51_wifi_core_code_fffffff0080732c8
_n51_wifi_core_code_fffffff0080732c8:
// 0xfffffff0080732c8: ldr x8, [x19, #0xd0]
ldr x8, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff0080732cc
_n51_wifi_core_code_fffffff0080732cc:
// 0xfffffff0080732cc: ldr x8, [x8]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff0080732d0
_n51_wifi_core_code_fffffff0080732d0:
// 0xfffffff0080732d0: add x21, x8, x21
add x21, x8, x21
.globl _n51_wifi_core_code_fffffff0080732d4
_n51_wifi_core_code_fffffff0080732d4:
// 0xfffffff0080732d4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080732d8
_n51_wifi_core_code_fffffff0080732d8:
// 0xfffffff0080732d8: bl #0xfffffff007ae2ee4
bl _mbuf_len
.globl _n51_wifi_core_code_fffffff0080732dc
_n51_wifi_core_code_fffffff0080732dc:
// 0xfffffff0080732dc: mov x22, x25
mov x22, x25
.globl _n51_wifi_core_code_fffffff0080732e0
_n51_wifi_core_code_fffffff0080732e0:
// 0xfffffff0080732e0: cmp x25, x0
cmp x25, x0
.globl _n51_wifi_core_code_fffffff0080732e4
_n51_wifi_core_code_fffffff0080732e4:
// 0xfffffff0080732e4: b.lo #0xfffffff0080732f4
b.lo _n51_wifi_core_code_fffffff0080732f4
.globl _n51_wifi_core_code_fffffff0080732e8
_n51_wifi_core_code_fffffff0080732e8:
// 0xfffffff0080732e8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080732ec
_n51_wifi_core_code_fffffff0080732ec:
// 0xfffffff0080732ec: bl #0xfffffff007ae2ee4
bl _mbuf_len
.globl _n51_wifi_core_code_fffffff0080732f0
_n51_wifi_core_code_fffffff0080732f0:
// 0xfffffff0080732f0: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff0080732f4
_n51_wifi_core_code_fffffff0080732f4:
// 0xfffffff0080732f4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff0080732f8
_n51_wifi_core_code_fffffff0080732f8:
// 0xfffffff0080732f8: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff0080732fc
_n51_wifi_core_code_fffffff0080732fc:
// 0xfffffff0080732fc: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008073300
_n51_wifi_core_code_fffffff008073300:
// 0xfffffff008073300: mov x3, x21
mov x3, x21
.globl _n51_wifi_core_code_fffffff008073304
_n51_wifi_core_code_fffffff008073304:
// 0xfffffff008073304: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff008073308
_n51_wifi_core_code_fffffff008073308:
// 0xfffffff008073308: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00807330c
_n51_wifi_core_code_fffffff00807330c:
// 0xfffffff00807330c: bl #0xfffffff007ae2e98
bl _mbuf_next
.globl _n51_wifi_core_code_fffffff008073310
_n51_wifi_core_code_fffffff008073310:
// 0xfffffff008073310: ldr x8, [x19, #0xd0]
ldr x8, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff008073314
_n51_wifi_core_code_fffffff008073314:
// 0xfffffff008073314: ldrh w9, [x8, #8]
ldrh w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008073318
_n51_wifi_core_code_fffffff008073318:
// 0xfffffff008073318: add w9, w9, w22
add w9, w9, w22
.globl _n51_wifi_core_code_fffffff00807331c
_n51_wifi_core_code_fffffff00807331c:
// 0xfffffff00807331c: strh w9, [x8, #8]
strh w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008073320
_n51_wifi_core_code_fffffff008073320:
// 0xfffffff008073320: subs x25, x25, x22
subs x25, x25, x22
.globl _n51_wifi_core_code_fffffff008073324
_n51_wifi_core_code_fffffff008073324:
// 0xfffffff008073324: b.eq #0xfffffff008073110
b.eq _n51_wifi_core_code_fffffff008073110
.globl _n51_wifi_core_code_fffffff008073328
_n51_wifi_core_code_fffffff008073328:
// 0xfffffff008073328: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff00807332c
_n51_wifi_core_code_fffffff00807332c:
// 0xfffffff00807332c: add x21, x21, x22
add x21, x21, x22
.globl _n51_wifi_core_code_fffffff008073330
_n51_wifi_core_code_fffffff008073330:
// 0xfffffff008073330: cbnz x0, #0xfffffff0080732d4
cbnz x0, _n51_wifi_core_code_fffffff0080732d4
.globl _n51_wifi_core_code_fffffff008073334
_n51_wifi_core_code_fffffff008073334:
// 0xfffffff008073334: b #0xfffffff008073110
b _n51_wifi_core_code_fffffff008073110
.globl _n51_wifi_core_code_fffffff008073338
_n51_wifi_core_code_fffffff008073338:
// 0xfffffff008073338: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff00807333c
_n51_wifi_core_code_fffffff00807333c:
// 0xfffffff00807333c: stp x22, x21, [sp, #0x30]
stp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008073340
_n51_wifi_core_code_fffffff008073340:
// 0xfffffff008073340: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008073344
_n51_wifi_core_code_fffffff008073344:
// 0xfffffff008073344: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008073348
_n51_wifi_core_code_fffffff008073348:
// 0xfffffff008073348: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff00807334c
_n51_wifi_core_code_fffffff00807334c:
// 0xfffffff00807334c: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff008073350
_n51_wifi_core_code_fffffff008073350:
// 0xfffffff008073350: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008073354
_n51_wifi_core_code_fffffff008073354:
// 0xfffffff008073354: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff008073358
_n51_wifi_core_code_fffffff008073358:
// 0xfffffff008073358: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff00807335c
_n51_wifi_core_code_fffffff00807335c:
// 0xfffffff00807335c: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff008073360
_n51_wifi_core_code_fffffff008073360:
// 0xfffffff008073360: cmp x0, #0xf
cmp x0, #0xf
.globl _n51_wifi_core_code_fffffff008073364
_n51_wifi_core_code_fffffff008073364:
// 0xfffffff008073364: b.ls #0xfffffff0080733c8
b.ls _n51_wifi_core_code_fffffff0080733c8
.globl _n51_wifi_core_code_fffffff008073368
_n51_wifi_core_code_fffffff008073368:
// 0xfffffff008073368: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff00807336c
_n51_wifi_core_code_fffffff00807336c:
// 0xfffffff00807336c: add x3, sp, #0x20
add x3, sp, #0x20
.globl _n51_wifi_core_code_fffffff008073370
_n51_wifi_core_code_fffffff008073370:
// 0xfffffff008073370: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008073374
_n51_wifi_core_code_fffffff008073374:
// 0xfffffff008073374: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff008073378
_n51_wifi_core_code_fffffff008073378:
// 0xfffffff008073378: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff00807337c
_n51_wifi_core_code_fffffff00807337c:
// 0xfffffff00807337c: cbnz w0, #0xfffffff008073400
cbnz w0, _n51_wifi_core_code_fffffff008073400
.globl _n51_wifi_core_code_fffffff008073380
_n51_wifi_core_code_fffffff008073380:
// 0xfffffff008073380: ldp w22, w8, [sp, #0x24]
ldp w22, w8, [sp, #0x24]
.globl _n51_wifi_core_code_fffffff008073384
_n51_wifi_core_code_fffffff008073384:
// 0xfffffff008073384: stp w8, w22, [x19]
stp w8, w22, [x19]
.globl _n51_wifi_core_code_fffffff008073388
_n51_wifi_core_code_fffffff008073388:
// 0xfffffff008073388: lsr w8, w8, #0x10
lsr w8, w8, #0x10
.globl _n51_wifi_core_code_fffffff00807338c
_n51_wifi_core_code_fffffff00807338c:
// 0xfffffff00807338c: strh w8, [x19, #0x10]
strh w8, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008073390
_n51_wifi_core_code_fffffff008073390:
// 0xfffffff008073390: ldr w8, [sp, #0x20]
ldr w8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008073394
_n51_wifi_core_code_fffffff008073394:
// 0xfffffff008073394: str w8, [x19, #0xc]
str w8, [x19, #0xc]
.globl _n51_wifi_core_code_fffffff008073398
_n51_wifi_core_code_fffffff008073398:
// 0xfffffff008073398: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00807339c
_n51_wifi_core_code_fffffff00807339c:
// 0xfffffff00807339c: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff0080733a0
_n51_wifi_core_code_fffffff0080733a0:
// 0xfffffff0080733a0: cmp x0, x22
cmp x0, x22
.globl _n51_wifi_core_code_fffffff0080733a4
_n51_wifi_core_code_fffffff0080733a4:
// 0xfffffff0080733a4: b.lo #0xfffffff008073440
b.lo _n51_wifi_core_code_fffffff008073440
.globl _n51_wifi_core_code_fffffff0080733a8
_n51_wifi_core_code_fffffff0080733a8:
// 0xfffffff0080733a8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080733ac
_n51_wifi_core_code_fffffff0080733ac:
// 0xfffffff0080733ac: ldr w8, [sp, #0x2c]
ldr w8, [sp, #0x2c]
.globl _n51_wifi_core_code_fffffff0080733b0
_n51_wifi_core_code_fffffff0080733b0:
// 0xfffffff0080733b0: str w8, [x19, #8]
str w8, [x19, #8]
.globl _n51_wifi_core_code_fffffff0080733b4
_n51_wifi_core_code_fffffff0080733b4:
// 0xfffffff0080733b4: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080733b8
_n51_wifi_core_code_fffffff0080733b8:
// 0xfffffff0080733b8: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080733bc
_n51_wifi_core_code_fffffff0080733bc:
// 0xfffffff0080733bc: ldp x22, x21, [sp, #0x30]
ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080733c0
_n51_wifi_core_code_fffffff0080733c0:
// 0xfffffff0080733c0: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff0080733c4
_n51_wifi_core_code_fffffff0080733c4:
// 0xfffffff0080733c4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080733c8
_n51_wifi_core_code_fffffff0080733c8:
// 0xfffffff0080733c8: mov w0, #0x2bc
mov w0, #0x2bc
.globl _n51_wifi_core_code_fffffff0080733cc
_n51_wifi_core_code_fffffff0080733cc:
// 0xfffffff0080733cc: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff0080733d0
_n51_wifi_core_code_fffffff0080733d0:
// 0xfffffff0080733d0: ldr x8, [x20, #0xe0]
ldr x8, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff0080733d4
_n51_wifi_core_code_fffffff0080733d4:
// 0xfffffff0080733d4: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff0080733d8
_n51_wifi_core_code_fffffff0080733d8:
// 0xfffffff0080733d8: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff0080733dc
_n51_wifi_core_code_fffffff0080733dc:
// 0xfffffff0080733dc: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff0080733e0
_n51_wifi_core_code_fffffff0080733e0:
// 0xfffffff0080733e0: b.lt #0xfffffff0080733b4
b.lt _n51_wifi_core_code_fffffff0080733b4
.globl _n51_wifi_core_code_fffffff0080733e4
_n51_wifi_core_code_fffffff0080733e4:
// 0xfffffff0080733e4: mov w9, #0x31b
mov w9, #0x31b
.globl _n51_wifi_core_code_fffffff0080733e8
_n51_wifi_core_code_fffffff0080733e8:
// 0xfffffff0080733e8: adrp x10, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080733ec
_n51_wifi_core_code_fffffff0080733ec:
// 0xfffffff0080733ec: add x10, x10, #0xeba
adrp x10, L_n51_commander_string_fffffff00725eeba@PAGE
add x10, x10, L_n51_commander_string_fffffff00725eeba@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080733f0
_n51_wifi_core_code_fffffff0080733f0:
// 0xfffffff0080733f0: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff0080733f4
_n51_wifi_core_code_fffffff0080733f4:
// 0xfffffff0080733f4: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080733f8
_n51_wifi_core_code_fffffff0080733f8:
// 0xfffffff0080733f8: add x1, x1, #0xe95
adrp x1, L_n51_commander_string_fffffff00725ee95@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ee95@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080733fc
_n51_wifi_core_code_fffffff0080733fc:
// 0xfffffff0080733fc: b #0xfffffff00807347c
b _n51_wifi_core_code_fffffff00807347c
.globl _n51_wifi_core_code_fffffff008073400
_n51_wifi_core_code_fffffff008073400:
// 0xfffffff008073400: mov x9, x0
mov x9, x0
.globl _n51_wifi_core_code_fffffff008073404
_n51_wifi_core_code_fffffff008073404:
// 0xfffffff008073404: mov w0, #0x2bc
mov w0, #0x2bc
.globl _n51_wifi_core_code_fffffff008073408
_n51_wifi_core_code_fffffff008073408:
// 0xfffffff008073408: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00807340c
_n51_wifi_core_code_fffffff00807340c:
// 0xfffffff00807340c: ldr x8, [x20, #0xe0]
ldr x8, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff008073410
_n51_wifi_core_code_fffffff008073410:
// 0xfffffff008073410: ldr x10, [x8, #0x138]
ldr x10, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff008073414
_n51_wifi_core_code_fffffff008073414:
// 0xfffffff008073414: ldr w10, [x10, #8]
ldr w10, [x10, #8]
.globl _n51_wifi_core_code_fffffff008073418
_n51_wifi_core_code_fffffff008073418:
// 0xfffffff008073418: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff00807341c
_n51_wifi_core_code_fffffff00807341c:
// 0xfffffff00807341c: b.lt #0xfffffff0080733b4
b.lt _n51_wifi_core_code_fffffff0080733b4
.globl _n51_wifi_core_code_fffffff008073420
_n51_wifi_core_code_fffffff008073420:
// 0xfffffff008073420: str x9, [sp, #0x10]
str x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073424
_n51_wifi_core_code_fffffff008073424:
// 0xfffffff008073424: mov w9, #0x322
mov w9, #0x322
.globl _n51_wifi_core_code_fffffff008073428
_n51_wifi_core_code_fffffff008073428:
// 0xfffffff008073428: adrp x10, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff00807342c
_n51_wifi_core_code_fffffff00807342c:
// 0xfffffff00807342c: add x10, x10, #0xeba
adrp x10, L_n51_commander_string_fffffff00725eeba@PAGE
add x10, x10, L_n51_commander_string_fffffff00725eeba@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073430
_n51_wifi_core_code_fffffff008073430:
// 0xfffffff008073430: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff008073434
_n51_wifi_core_code_fffffff008073434:
// 0xfffffff008073434: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008073438
_n51_wifi_core_code_fffffff008073438:
// 0xfffffff008073438: add x1, x1, #0xece
adrp x1, L_n51_commander_string_fffffff00725eece@PAGE
add x1, x1, L_n51_commander_string_fffffff00725eece@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807343c
_n51_wifi_core_code_fffffff00807343c:
// 0xfffffff00807343c: b #0xfffffff00807347c
b _n51_wifi_core_code_fffffff00807347c
.globl _n51_wifi_core_code_fffffff008073440
_n51_wifi_core_code_fffffff008073440:
// 0xfffffff008073440: mov w0, #0x2bc
mov w0, #0x2bc
.globl _n51_wifi_core_code_fffffff008073444
_n51_wifi_core_code_fffffff008073444:
// 0xfffffff008073444: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff008073448
_n51_wifi_core_code_fffffff008073448:
// 0xfffffff008073448: ldr x8, [x20, #0xe0]
ldr x8, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff00807344c
_n51_wifi_core_code_fffffff00807344c:
// 0xfffffff00807344c: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff008073450
_n51_wifi_core_code_fffffff008073450:
// 0xfffffff008073450: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008073454
_n51_wifi_core_code_fffffff008073454:
// 0xfffffff008073454: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008073458
_n51_wifi_core_code_fffffff008073458:
// 0xfffffff008073458: b.lt #0xfffffff0080733b4
b.lt _n51_wifi_core_code_fffffff0080733b4
.globl _n51_wifi_core_code_fffffff00807345c
_n51_wifi_core_code_fffffff00807345c:
// 0xfffffff00807345c: ldr w9, [x19, #4]
ldr w9, [x19, #4]
.globl _n51_wifi_core_code_fffffff008073460
_n51_wifi_core_code_fffffff008073460:
// 0xfffffff008073460: str x9, [sp, #0x10]
str x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073464
_n51_wifi_core_code_fffffff008073464:
// 0xfffffff008073464: mov w9, #0x32c
mov w9, #0x32c
.globl _n51_wifi_core_code_fffffff008073468
_n51_wifi_core_code_fffffff008073468:
// 0xfffffff008073468: adrp x10, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff00807346c
_n51_wifi_core_code_fffffff00807346c:
// 0xfffffff00807346c: add x10, x10, #0xeba
adrp x10, L_n51_commander_string_fffffff00725eeba@PAGE
add x10, x10, L_n51_commander_string_fffffff00725eeba@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073470
_n51_wifi_core_code_fffffff008073470:
// 0xfffffff008073470: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff008073474
_n51_wifi_core_code_fffffff008073474:
// 0xfffffff008073474: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008073478
_n51_wifi_core_code_fffffff008073478:
// 0xfffffff008073478: add x1, x1, #0xef6
adrp x1, L_n51_commander_string_fffffff00725eef6@PAGE
add x1, x1, L_n51_commander_string_fffffff00725eef6@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807347c
_n51_wifi_core_code_fffffff00807347c:
// 0xfffffff00807347c: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008073480
_n51_wifi_core_code_fffffff008073480:
// 0xfffffff008073480: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008073484
_n51_wifi_core_code_fffffff008073484:
// 0xfffffff008073484: mov w0, #0x2bc
mov w0, #0x2bc
.globl _n51_wifi_core_code_fffffff008073488
_n51_wifi_core_code_fffffff008073488:
// 0xfffffff008073488: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00807348c
_n51_wifi_core_code_fffffff00807348c:
// 0xfffffff00807348c: b #0xfffffff0080733b4
b _n51_wifi_core_code_fffffff0080733b4
.globl _n51_wifi_core_code_fffffff008073490
_n51_wifi_core_code_fffffff008073490:
// 0xfffffff008073490: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008073494
_n51_wifi_core_code_fffffff008073494:
// 0xfffffff008073494: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073498
_n51_wifi_core_code_fffffff008073498:
// 0xfffffff008073498: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff00807349c
_n51_wifi_core_code_fffffff00807349c:
// 0xfffffff00807349c: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff0080734a0
_n51_wifi_core_code_fffffff0080734a0:
// 0xfffffff0080734a0: ldr w9, [x0, #0x88]
ldr w9, [x0, #0x88]
.globl _n51_wifi_core_code_fffffff0080734a4
_n51_wifi_core_code_fffffff0080734a4:
// 0xfffffff0080734a4: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff0080734a8
_n51_wifi_core_code_fffffff0080734a8:
// 0xfffffff0080734a8: sub w10, w9, #0xeb
sub w10, w9, #0xeb
.globl _n51_wifi_core_code_fffffff0080734ac
_n51_wifi_core_code_fffffff0080734ac:
// 0xfffffff0080734ac: cmp w10, #0x21
cmp w10, #0x21
.globl _n51_wifi_core_code_fffffff0080734b0
_n51_wifi_core_code_fffffff0080734b0:
// 0xfffffff0080734b0: b.ls #0xfffffff0080734e8
b.ls _n51_wifi_core_code_fffffff0080734e8
.globl _n51_wifi_core_code_fffffff0080734b4
_n51_wifi_core_code_fffffff0080734b4:
// 0xfffffff0080734b4: sub w8, w9, #0x85
sub w8, w9, #0x85
.globl _n51_wifi_core_code_fffffff0080734b8
_n51_wifi_core_code_fffffff0080734b8:
// 0xfffffff0080734b8: cmp w8, #0x32
cmp w8, #0x32
.globl _n51_wifi_core_code_fffffff0080734bc
_n51_wifi_core_code_fffffff0080734bc:
// 0xfffffff0080734bc: mov w10, #1
mov w10, #1
.globl _n51_wifi_core_code_fffffff0080734c0
_n51_wifi_core_code_fffffff0080734c0:
// 0xfffffff0080734c0: lsl x8, x10, x8
lsl x8, x10, x8
.globl _n51_wifi_core_code_fffffff0080734c4
_n51_wifi_core_code_fffffff0080734c4:
// 0xfffffff0080734c4: mov x10, #3
mov x10, #3
.globl _n51_wifi_core_code_fffffff0080734c8
_n51_wifi_core_code_fffffff0080734c8:
// 0xfffffff0080734c8: movk x10, #4, lsl #48
movk x10, #4, lsl #48
.globl _n51_wifi_core_code_fffffff0080734cc
_n51_wifi_core_code_fffffff0080734cc:
// 0xfffffff0080734cc: and x8, x8, x10
and x8, x8, x10
.globl _n51_wifi_core_code_fffffff0080734d0
_n51_wifi_core_code_fffffff0080734d0:
// 0xfffffff0080734d0: ccmp x8, #0, #4, ls
ccmp x8, #0, #4, ls
.globl _n51_wifi_core_code_fffffff0080734d4
_n51_wifi_core_code_fffffff0080734d4:
// 0xfffffff0080734d4: b.ne #0xfffffff0080735b0
b.ne _n51_wifi_core_code_fffffff0080735b0
.globl _n51_wifi_core_code_fffffff0080734d8
_n51_wifi_core_code_fffffff0080734d8:
// 0xfffffff0080734d8: sub w8, w9, #0x2c
sub w8, w9, #0x2c
.globl _n51_wifi_core_code_fffffff0080734dc
_n51_wifi_core_code_fffffff0080734dc:
// 0xfffffff0080734dc: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff0080734e0
_n51_wifi_core_code_fffffff0080734e0:
// 0xfffffff0080734e0: b.lo #0xfffffff0080735b0
b.lo _n51_wifi_core_code_fffffff0080735b0
.globl _n51_wifi_core_code_fffffff0080734e4
_n51_wifi_core_code_fffffff0080734e4:
// 0xfffffff0080734e4: b #0xfffffff0080735a4
b _n51_wifi_core_code_fffffff0080735a4
.globl _n51_wifi_core_code_fffffff0080734e8
_n51_wifi_core_code_fffffff0080734e8:
// 0xfffffff0080734e8: mov w11, #1
mov w11, #1
.globl _n51_wifi_core_code_fffffff0080734ec
_n51_wifi_core_code_fffffff0080734ec:
// 0xfffffff0080734ec: lsl x11, x11, x10
lsl x11, x11, x10
.globl _n51_wifi_core_code_fffffff0080734f0
_n51_wifi_core_code_fffffff0080734f0:
// 0xfffffff0080734f0: mov x12, #3
mov x12, #3
.globl _n51_wifi_core_code_fffffff0080734f4
_n51_wifi_core_code_fffffff0080734f4:
// 0xfffffff0080734f4: movk x12, #2, lsl #32
movk x12, #2, lsl #32
.globl _n51_wifi_core_code_fffffff0080734f8
_n51_wifi_core_code_fffffff0080734f8:
// 0xfffffff0080734f8: tst x11, x12
tst x11, x12
.globl _n51_wifi_core_code_fffffff0080734fc
_n51_wifi_core_code_fffffff0080734fc:
// 0xfffffff0080734fc: b.ne #0xfffffff0080735b0
b.ne _n51_wifi_core_code_fffffff0080735b0
.globl _n51_wifi_core_code_fffffff008073500
_n51_wifi_core_code_fffffff008073500:
// 0xfffffff008073500: mov w11, #1
mov w11, #1
.globl _n51_wifi_core_code_fffffff008073504
_n51_wifi_core_code_fffffff008073504:
// 0xfffffff008073504: lsl x10, x11, x10
lsl x10, x11, x10
.globl _n51_wifi_core_code_fffffff008073508
_n51_wifi_core_code_fffffff008073508:
// 0xfffffff008073508: tst x10, #0x18000000
tst x10, #0x18000000
.globl _n51_wifi_core_code_fffffff00807350c
_n51_wifi_core_code_fffffff00807350c:
// 0xfffffff00807350c: b.eq #0xfffffff0080734b4
b.eq _n51_wifi_core_code_fffffff0080734b4
.globl _n51_wifi_core_code_fffffff008073510
_n51_wifi_core_code_fffffff008073510:
// 0xfffffff008073510: add x19, x8, #0x8c
add x19, x8, #0x8c
.globl _n51_wifi_core_code_fffffff008073514
_n51_wifi_core_code_fffffff008073514:
// 0xfffffff008073514: adrp x20, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008073518
_n51_wifi_core_code_fffffff008073518:
// 0xfffffff008073518: add x20, x20, #0xe74
adrp x20, L_n51_commander_string_fffffff00725ee74@PAGE
add x20, x20, L_n51_commander_string_fffffff00725ee74@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807351c
_n51_wifi_core_code_fffffff00807351c:
// 0xfffffff00807351c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008073520
_n51_wifi_core_code_fffffff008073520:
// 0xfffffff008073520: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff008073524
_n51_wifi_core_code_fffffff008073524:
// 0xfffffff008073524: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff008073528
_n51_wifi_core_code_fffffff008073528:
// 0xfffffff008073528: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00807352c
_n51_wifi_core_code_fffffff00807352c:
// 0xfffffff00807352c: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008073530
_n51_wifi_core_code_fffffff008073530:
// 0xfffffff008073530: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008073534
_n51_wifi_core_code_fffffff008073534:
// 0xfffffff008073534: cbz w0, #0xfffffff0080735ac
cbz w0, _n51_wifi_core_code_fffffff0080735ac
.globl _n51_wifi_core_code_fffffff008073538
_n51_wifi_core_code_fffffff008073538:
// 0xfffffff008073538: adrp x20, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff00807353c
_n51_wifi_core_code_fffffff00807353c:
// 0xfffffff00807353c: add x20, x20, #0xe7f
adrp x20, L_n51_commander_string_fffffff00725ee7f@PAGE
add x20, x20, L_n51_commander_string_fffffff00725ee7f@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073540
_n51_wifi_core_code_fffffff008073540:
// 0xfffffff008073540: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008073544
_n51_wifi_core_code_fffffff008073544:
// 0xfffffff008073544: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff008073548
_n51_wifi_core_code_fffffff008073548:
// 0xfffffff008073548: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff00807354c
_n51_wifi_core_code_fffffff00807354c:
// 0xfffffff00807354c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008073550
_n51_wifi_core_code_fffffff008073550:
// 0xfffffff008073550: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008073554
_n51_wifi_core_code_fffffff008073554:
// 0xfffffff008073554: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff008073558
_n51_wifi_core_code_fffffff008073558:
// 0xfffffff008073558: cbz w0, #0xfffffff0080735ac
cbz w0, _n51_wifi_core_code_fffffff0080735ac
.globl _n51_wifi_core_code_fffffff00807355c
_n51_wifi_core_code_fffffff00807355c:
// 0xfffffff00807355c: adrp x20, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008073560
_n51_wifi_core_code_fffffff008073560:
// 0xfffffff008073560: add x20, x20, #0xe88
adrp x20, L_n51_commander_string_fffffff00725ee88@PAGE
add x20, x20, L_n51_commander_string_fffffff00725ee88@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073564
_n51_wifi_core_code_fffffff008073564:
// 0xfffffff008073564: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008073568
_n51_wifi_core_code_fffffff008073568:
// 0xfffffff008073568: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff00807356c
_n51_wifi_core_code_fffffff00807356c:
// 0xfffffff00807356c: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff008073570
_n51_wifi_core_code_fffffff008073570:
// 0xfffffff008073570: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008073574
_n51_wifi_core_code_fffffff008073574:
// 0xfffffff008073574: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008073578
_n51_wifi_core_code_fffffff008073578:
// 0xfffffff008073578: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff00807357c
_n51_wifi_core_code_fffffff00807357c:
// 0xfffffff00807357c: cbz w0, #0xfffffff0080735ac
cbz w0, _n51_wifi_core_code_fffffff0080735ac
.globl _n51_wifi_core_code_fffffff008073580
_n51_wifi_core_code_fffffff008073580:
// 0xfffffff008073580: adrp x20, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008073584
_n51_wifi_core_code_fffffff008073584:
// 0xfffffff008073584: add x20, x20, #0xe8f
adrp x20, L_n51_commander_string_fffffff00725ee8f@PAGE
add x20, x20, L_n51_commander_string_fffffff00725ee8f@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073588
_n51_wifi_core_code_fffffff008073588:
// 0xfffffff008073588: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00807358c
_n51_wifi_core_code_fffffff00807358c:
// 0xfffffff00807358c: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff008073590
_n51_wifi_core_code_fffffff008073590:
// 0xfffffff008073590: mov x2, x0
mov x2, x0
.globl _n51_wifi_core_code_fffffff008073594
_n51_wifi_core_code_fffffff008073594:
// 0xfffffff008073594: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008073598
_n51_wifi_core_code_fffffff008073598:
// 0xfffffff008073598: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff00807359c
_n51_wifi_core_code_fffffff00807359c:
// 0xfffffff00807359c: bl #0xfffffff0075a7ed0
bl _strncmp
.globl _n51_wifi_core_code_fffffff0080735a0
_n51_wifi_core_code_fffffff0080735a0:
// 0xfffffff0080735a0: cbz w0, #0xfffffff0080735ac
cbz w0, _n51_wifi_core_code_fffffff0080735ac
.globl _n51_wifi_core_code_fffffff0080735a4
_n51_wifi_core_code_fffffff0080735a4:
// 0xfffffff0080735a4: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080735a8
_n51_wifi_core_code_fffffff0080735a8:
// 0xfffffff0080735a8: b #0xfffffff0080735b0
b _n51_wifi_core_code_fffffff0080735b0
.globl _n51_wifi_core_code_fffffff0080735ac
_n51_wifi_core_code_fffffff0080735ac:
// 0xfffffff0080735ac: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff0080735b0
_n51_wifi_core_code_fffffff0080735b0:
// 0xfffffff0080735b0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080735b4
_n51_wifi_core_code_fffffff0080735b4:
// 0xfffffff0080735b4: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080735b8
_n51_wifi_core_code_fffffff0080735b8:
// 0xfffffff0080735b8: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080735bc
_n51_wifi_core_code_fffffff0080735bc:
// 0xfffffff0080735bc: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff0080735c0
_n51_wifi_core_code_fffffff0080735c0:
// 0xfffffff0080735c0: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080735c4
_n51_wifi_core_code_fffffff0080735c4:
// 0xfffffff0080735c4: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080735c8
_n51_wifi_core_code_fffffff0080735c8:
// 0xfffffff0080735c8: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff0080735cc
_n51_wifi_core_code_fffffff0080735cc:
// 0xfffffff0080735cc: add x8, x0, w1, uxtw #3
add x8, x0, w1, uxtw #3
.globl _n51_wifi_core_code_fffffff0080735d0
_n51_wifi_core_code_fffffff0080735d0:
// 0xfffffff0080735d0: ldr x19, [x8, #0x48]
ldr x19, [x8, #0x48]
.globl _n51_wifi_core_code_fffffff0080735d4
_n51_wifi_core_code_fffffff0080735d4:
// 0xfffffff0080735d4: cbz x19, #0xfffffff008073640
cbz x19, _n51_wifi_core_code_fffffff008073640
.globl _n51_wifi_core_code_fffffff0080735d8
_n51_wifi_core_code_fffffff0080735d8:
// 0xfffffff0080735d8: str xzr, [sp, #8]
str xzr, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080735dc
_n51_wifi_core_code_fffffff0080735dc:
// 0xfffffff0080735dc: add w8, w1, #1
add w8, w1, #1
.globl _n51_wifi_core_code_fffffff0080735e0
_n51_wifi_core_code_fffffff0080735e0:
// 0xfffffff0080735e0: mov w9, #0x6667
mov w9, #0x6667
.globl _n51_wifi_core_code_fffffff0080735e4
_n51_wifi_core_code_fffffff0080735e4:
// 0xfffffff0080735e4: movk w9, #0x6666, lsl #16
movk w9, #0x6666, lsl #16
.globl _n51_wifi_core_code_fffffff0080735e8
_n51_wifi_core_code_fffffff0080735e8:
// 0xfffffff0080735e8: smull x9, w8, w9
smull x9, w8, w9
.globl _n51_wifi_core_code_fffffff0080735ec
_n51_wifi_core_code_fffffff0080735ec:
// 0xfffffff0080735ec: lsr x10, x9, #0x3f
lsr x10, x9, #0x3f
.globl _n51_wifi_core_code_fffffff0080735f0
_n51_wifi_core_code_fffffff0080735f0:
// 0xfffffff0080735f0: asr x9, x9, #0x21
asr x9, x9, #0x21
.globl _n51_wifi_core_code_fffffff0080735f4
_n51_wifi_core_code_fffffff0080735f4:
// 0xfffffff0080735f4: add w9, w9, w10
add w9, w9, w10
.globl _n51_wifi_core_code_fffffff0080735f8
_n51_wifi_core_code_fffffff0080735f8:
// 0xfffffff0080735f8: add w9, w9, w9, lsl #2
add w9, w9, w9, lsl #2
.globl _n51_wifi_core_code_fffffff0080735fc
_n51_wifi_core_code_fffffff0080735fc:
// 0xfffffff0080735fc: sub w9, w8, w9
sub w9, w8, w9
.globl _n51_wifi_core_code_fffffff008073600
_n51_wifi_core_code_fffffff008073600:
// 0xfffffff008073600: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008073604
_n51_wifi_core_code_fffffff008073604:
// 0xfffffff008073604: b.hi #0xfffffff008073628
b.hi _n51_wifi_core_code_fffffff008073628
.globl _n51_wifi_core_code_fffffff008073608
_n51_wifi_core_code_fffffff008073608:
// 0xfffffff008073608: add x8, x0, w9, uxtw #3
add x8, x0, w9, uxtw #3
.globl _n51_wifi_core_code_fffffff00807360c
_n51_wifi_core_code_fffffff00807360c:
// 0xfffffff00807360c: ldr x8, [x8, #0x48]
ldr x8, [x8, #0x48]
.globl _n51_wifi_core_code_fffffff008073610
_n51_wifi_core_code_fffffff008073610:
// 0xfffffff008073610: add w9, w9, #1
add w9, w9, #1
.globl _n51_wifi_core_code_fffffff008073614
_n51_wifi_core_code_fffffff008073614:
// 0xfffffff008073614: cmp x8, #0
cmp x8, #0
.globl _n51_wifi_core_code_fffffff008073618
_n51_wifi_core_code_fffffff008073618:
// 0xfffffff008073618: ccmp w9, #5, #2, eq
ccmp w9, #5, #2, eq
.globl _n51_wifi_core_code_fffffff00807361c
_n51_wifi_core_code_fffffff00807361c:
// 0xfffffff00807361c: b.lo #0xfffffff008073608
b.lo _n51_wifi_core_code_fffffff008073608
.globl _n51_wifi_core_code_fffffff008073620
_n51_wifi_core_code_fffffff008073620:
// 0xfffffff008073620: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008073624
_n51_wifi_core_code_fffffff008073624:
// 0xfffffff008073624: cbnz x8, #0xfffffff008073638
cbnz x8, _n51_wifi_core_code_fffffff008073638
.globl _n51_wifi_core_code_fffffff008073628
_n51_wifi_core_code_fffffff008073628:
// 0xfffffff008073628: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff00807362c
_n51_wifi_core_code_fffffff00807362c:
// 0xfffffff00807362c: add x1, sp, #8
add x1, sp, #8
.globl _n51_wifi_core_code_fffffff008073630
_n51_wifi_core_code_fffffff008073630:
// 0xfffffff008073630: bl #0xfffffff00775f214
bl _absolutetime_to_nanoseconds
.globl _n51_wifi_core_code_fffffff008073634
_n51_wifi_core_code_fffffff008073634:
// 0xfffffff008073634: ldr x8, [sp, #8]
ldr x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008073638
_n51_wifi_core_code_fffffff008073638:
// 0xfffffff008073638: subs x8, x8, x19
subs x8, x8, x19
.globl _n51_wifi_core_code_fffffff00807363c
_n51_wifi_core_code_fffffff00807363c:
// 0xfffffff00807363c: b.hs #0xfffffff008073648
b.hs _n51_wifi_core_code_fffffff008073648
.globl _n51_wifi_core_code_fffffff008073640
_n51_wifi_core_code_fffffff008073640:
// 0xfffffff008073640: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff008073644
_n51_wifi_core_code_fffffff008073644:
// 0xfffffff008073644: b #0xfffffff008073660
b _n51_wifi_core_code_fffffff008073660
.globl _n51_wifi_core_code_fffffff008073648
_n51_wifi_core_code_fffffff008073648:
// 0xfffffff008073648: mov x9, #0x34db
mov x9, #0x34db
.globl _n51_wifi_core_code_fffffff00807364c
_n51_wifi_core_code_fffffff00807364c:
// 0xfffffff00807364c: movk x9, #0xd7b6, lsl #16
movk x9, #0xd7b6, lsl #16
.globl _n51_wifi_core_code_fffffff008073650
_n51_wifi_core_code_fffffff008073650:
// 0xfffffff008073650: movk x9, #0xde82, lsl #32
movk x9, #0xde82, lsl #32
.globl _n51_wifi_core_code_fffffff008073654
_n51_wifi_core_code_fffffff008073654:
// 0xfffffff008073654: movk x9, #0x431b, lsl #48
movk x9, #0x431b, lsl #48
.globl _n51_wifi_core_code_fffffff008073658
_n51_wifi_core_code_fffffff008073658:
// 0xfffffff008073658: umulh x8, x8, x9
umulh x8, x8, x9
.globl _n51_wifi_core_code_fffffff00807365c
_n51_wifi_core_code_fffffff00807365c:
// 0xfffffff00807365c: lsr x0, x8, #0x12
lsr x0, x8, #0x12
.globl _n51_wifi_core_code_fffffff008073660
_n51_wifi_core_code_fffffff008073660:
// 0xfffffff008073660: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008073664
_n51_wifi_core_code_fffffff008073664:
// 0xfffffff008073664: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073668
_n51_wifi_core_code_fffffff008073668:
// 0xfffffff008073668: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff00807366c
_n51_wifi_core_code_fffffff00807366c:
// 0xfffffff00807366c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008073670
_n51_wifi_core_code_fffffff008073670:
// 0xfffffff008073670: ldr x8, [x0, #0x70]
ldr x8, [x0, #0x70]
.globl _n51_wifi_core_code_fffffff008073674
_n51_wifi_core_code_fffffff008073674:
// 0xfffffff008073674: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008073678
_n51_wifi_core_code_fffffff008073678:
// 0xfffffff008073678: cbz w8, #0xfffffff0080736a8
cbz w8, _n51_wifi_core_code_fffffff0080736a8
.globl _n51_wifi_core_code_fffffff00807367c
_n51_wifi_core_code_fffffff00807367c:
// 0xfffffff00807367c: ldrb w8, [x0, #0xf5]
ldrb w8, [x0, #0xf5]
.globl _n51_wifi_core_code_fffffff008073680
_n51_wifi_core_code_fffffff008073680:
// 0xfffffff008073680: cbnz w8, #0xfffffff0080736a8
cbnz w8, _n51_wifi_core_code_fffffff0080736a8
.globl _n51_wifi_core_code_fffffff008073684
_n51_wifi_core_code_fffffff008073684:
// 0xfffffff008073684: ldr w8, [x0, #0xa4]
ldr w8, [x0, #0xa4]
.globl _n51_wifi_core_code_fffffff008073688
_n51_wifi_core_code_fffffff008073688:
// 0xfffffff008073688: ldr w9, [x0, #0xa8]
ldr w9, [x0, #0xa8]
.globl _n51_wifi_core_code_fffffff00807368c
_n51_wifi_core_code_fffffff00807368c:
// 0xfffffff00807368c: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff008073690
_n51_wifi_core_code_fffffff008073690:
// 0xfffffff008073690: b.hs #0xfffffff0080736a8
b.hs _n51_wifi_core_code_fffffff0080736a8
.globl _n51_wifi_core_code_fffffff008073694
_n51_wifi_core_code_fffffff008073694:
// 0xfffffff008073694: ldr x0, [x0, #0xd8]
ldr x0, [x0, #0xd8]
.globl _n51_wifi_core_code_fffffff008073698
_n51_wifi_core_code_fffffff008073698:
// 0xfffffff008073698: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00807369c
_n51_wifi_core_code_fffffff00807369c:
// 0xfffffff00807369c: ldr x2, [x8, #0x6c8]
ldr x2, [x8, #1744]
.globl _n51_wifi_core_code_fffffff0080736a0
_n51_wifi_core_code_fffffff0080736a0:
// 0xfffffff0080736a0: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff0080736a4
_n51_wifi_core_code_fffffff0080736a4:
// 0xfffffff0080736a4: br x2
br x2
.globl _n51_wifi_core_code_fffffff0080736a8
_n51_wifi_core_code_fffffff0080736a8:
// 0xfffffff0080736a8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080736ac
_n51_wifi_core_code_fffffff0080736ac:
// 0xfffffff0080736ac: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080736b0
_n51_wifi_core_code_fffffff0080736b0:
// 0xfffffff0080736b0: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff0080736b4
_n51_wifi_core_code_fffffff0080736b4:
// 0xfffffff0080736b4: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080736b8
_n51_wifi_core_code_fffffff0080736b8:
// 0xfffffff0080736b8: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080736bc
_n51_wifi_core_code_fffffff0080736bc:
// 0xfffffff0080736bc: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff0080736c0
_n51_wifi_core_code_fffffff0080736c0:
// 0xfffffff0080736c0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080736c4
_n51_wifi_core_code_fffffff0080736c4:
// 0xfffffff0080736c4: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff0080736c8
_n51_wifi_core_code_fffffff0080736c8:
// 0xfffffff0080736c8: strb w8, [x0, #0xf4]
strb w8, [x0, #0xf4]
.globl _n51_wifi_core_code_fffffff0080736cc
_n51_wifi_core_code_fffffff0080736cc:
// 0xfffffff0080736cc: ldr x0, [x0, #0xe8]
ldr x0, [x0, #0xe8]
.globl _n51_wifi_core_code_fffffff0080736d0
_n51_wifi_core_code_fffffff0080736d0:
// 0xfffffff0080736d0: cbz x0, #0xfffffff008073708
cbz x0, _n51_wifi_core_code_fffffff008073708
.globl _n51_wifi_core_code_fffffff0080736d4
_n51_wifi_core_code_fffffff0080736d4:
// 0xfffffff0080736d4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080736d8
_n51_wifi_core_code_fffffff0080736d8:
// 0xfffffff0080736d8: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff0080736dc
_n51_wifi_core_code_fffffff0080736dc:
// 0xfffffff0080736dc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080736e0
_n51_wifi_core_code_fffffff0080736e0:
// 0xfffffff0080736e0: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff0080736e4
_n51_wifi_core_code_fffffff0080736e4:
// 0xfffffff0080736e4: ldr x1, [x19, #0xe8]
ldr x1, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff0080736e8
_n51_wifi_core_code_fffffff0080736e8:
// 0xfffffff0080736e8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080736ec
_n51_wifi_core_code_fffffff0080736ec:
// 0xfffffff0080736ec: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff0080736f0
_n51_wifi_core_code_fffffff0080736f0:
// 0xfffffff0080736f0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080736f4
_n51_wifi_core_code_fffffff0080736f4:
// 0xfffffff0080736f4: ldr x0, [x19, #0xe8]
ldr x0, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff0080736f8
_n51_wifi_core_code_fffffff0080736f8:
// 0xfffffff0080736f8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080736fc
_n51_wifi_core_code_fffffff0080736fc:
// 0xfffffff0080736fc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008073700
_n51_wifi_core_code_fffffff008073700:
// 0xfffffff008073700: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073704
_n51_wifi_core_code_fffffff008073704:
// 0xfffffff008073704: str xzr, [x19, #0xe8]
str xzr, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff008073708
_n51_wifi_core_code_fffffff008073708:
// 0xfffffff008073708: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff00807370c
_n51_wifi_core_code_fffffff00807370c:
// 0xfffffff00807370c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008073710
_n51_wifi_core_code_fffffff008073710:
// 0xfffffff008073710: bl #0xfffffff0080737a0
bl _n51_wifi_core_code_fffffff0080737a0
.globl _n51_wifi_core_code_fffffff008073714
_n51_wifi_core_code_fffffff008073714:
// 0xfffffff008073714: mov x20, #0
mov x20, #0
.globl _n51_wifi_core_code_fffffff008073718
_n51_wifi_core_code_fffffff008073718:
// 0xfffffff008073718: add x21, x19, #0x68
add x21, x19, #0x68
.globl _n51_wifi_core_code_fffffff00807371c
_n51_wifi_core_code_fffffff00807371c:
// 0xfffffff00807371c: ldr x0, [x21, x20]
ldr x0, [x21, x20]
.globl _n51_wifi_core_code_fffffff008073720
_n51_wifi_core_code_fffffff008073720:
// 0xfffffff008073720: cbz x0, #0xfffffff00807373c
cbz x0, _n51_wifi_core_code_fffffff00807373c
.globl _n51_wifi_core_code_fffffff008073724
_n51_wifi_core_code_fffffff008073724:
// 0xfffffff008073724: bl #0xfffffff00805335c
bl _n51_wifi_core_code_fffffff00805335c
.globl _n51_wifi_core_code_fffffff008073728
_n51_wifi_core_code_fffffff008073728:
// 0xfffffff008073728: ldr x0, [x21, x20]
ldr x0, [x21, x20]
.globl _n51_wifi_core_code_fffffff00807372c
_n51_wifi_core_code_fffffff00807372c:
// 0xfffffff00807372c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073730
_n51_wifi_core_code_fffffff008073730:
// 0xfffffff008073730: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008073734
_n51_wifi_core_code_fffffff008073734:
// 0xfffffff008073734: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073738
_n51_wifi_core_code_fffffff008073738:
// 0xfffffff008073738: str xzr, [x21, x20]
str xzr, [x21, x20]
.globl _n51_wifi_core_code_fffffff00807373c
_n51_wifi_core_code_fffffff00807373c:
// 0xfffffff00807373c: add x20, x20, #8
add x20, x20, #8
.globl _n51_wifi_core_code_fffffff008073740
_n51_wifi_core_code_fffffff008073740:
// 0xfffffff008073740: cmp x20, #0x28
cmp x20, #0x28
.globl _n51_wifi_core_code_fffffff008073744
_n51_wifi_core_code_fffffff008073744:
// 0xfffffff008073744: b.ne #0xfffffff00807371c
b.ne _n51_wifi_core_code_fffffff00807371c
.globl _n51_wifi_core_code_fffffff008073748
_n51_wifi_core_code_fffffff008073748:
// 0xfffffff008073748: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff00807374c
_n51_wifi_core_code_fffffff00807374c:
// 0xfffffff00807374c: cbz x0, #0xfffffff00807375c
cbz x0, _n51_wifi_core_code_fffffff00807375c
.globl _n51_wifi_core_code_fffffff008073750
_n51_wifi_core_code_fffffff008073750:
// 0xfffffff008073750: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073754
_n51_wifi_core_code_fffffff008073754:
// 0xfffffff008073754: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008073758
_n51_wifi_core_code_fffffff008073758:
// 0xfffffff008073758: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00807375c
_n51_wifi_core_code_fffffff00807375c:
// 0xfffffff00807375c: str xzr, [x19, #0xd8]
str xzr, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008073760
_n51_wifi_core_code_fffffff008073760:
// 0xfffffff008073760: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073764
_n51_wifi_core_code_fffffff008073764:
// 0xfffffff008073764: cbz x0, #0xfffffff008073774
cbz x0, _n51_wifi_core_code_fffffff008073774
.globl _n51_wifi_core_code_fffffff008073768
_n51_wifi_core_code_fffffff008073768:
// 0xfffffff008073768: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00807376c
_n51_wifi_core_code_fffffff00807376c:
// 0xfffffff00807376c: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008073770
_n51_wifi_core_code_fffffff008073770:
// 0xfffffff008073770: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073774
_n51_wifi_core_code_fffffff008073774:
// 0xfffffff008073774: str xzr, [x19, #0xe0]
str xzr, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073778
_n51_wifi_core_code_fffffff008073778:
// 0xfffffff008073778: ldr x0, [x19, #0x48]
ldr x0, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff00807377c
_n51_wifi_core_code_fffffff00807377c:
// 0xfffffff00807377c: cbz x0, #0xfffffff00807378c
cbz x0, _n51_wifi_core_code_fffffff00807378c
.globl _n51_wifi_core_code_fffffff008073780
_n51_wifi_core_code_fffffff008073780:
// 0xfffffff008073780: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073784
_n51_wifi_core_code_fffffff008073784:
// 0xfffffff008073784: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008073788
_n51_wifi_core_code_fffffff008073788:
// 0xfffffff008073788: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00807378c
_n51_wifi_core_code_fffffff00807378c:
// 0xfffffff00807378c: str xzr, [x19, #0x48]
str xzr, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff008073790
_n51_wifi_core_code_fffffff008073790:
// 0xfffffff008073790: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008073794
_n51_wifi_core_code_fffffff008073794:
// 0xfffffff008073794: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073798
_n51_wifi_core_code_fffffff008073798:
// 0xfffffff008073798: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff00807379c
_n51_wifi_core_code_fffffff00807379c:
// 0xfffffff00807379c: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080737a0
_n51_wifi_core_code_fffffff0080737a0:
// 0xfffffff0080737a0: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff0080737a4
_n51_wifi_core_code_fffffff0080737a4:
// 0xfffffff0080737a4: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080737a8
_n51_wifi_core_code_fffffff0080737a8:
// 0xfffffff0080737a8: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff0080737ac
_n51_wifi_core_code_fffffff0080737ac:
// 0xfffffff0080737ac: add x20, x0, w1, uxtw #3
add x20, x0, w1, uxtw #3
.globl _n51_wifi_core_code_fffffff0080737b0
_n51_wifi_core_code_fffffff0080737b0:
// 0xfffffff0080737b0: ldr x0, [x20, #0x68]!
ldr x0, [x20, #0x68]!
.globl _n51_wifi_core_code_fffffff0080737b4
_n51_wifi_core_code_fffffff0080737b4:
// 0xfffffff0080737b4: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff0080737b8
_n51_wifi_core_code_fffffff0080737b8:
// 0xfffffff0080737b8: cbz x0, #0xfffffff0080737e8
cbz x0, _n51_wifi_core_code_fffffff0080737e8
.globl _n51_wifi_core_code_fffffff0080737bc
_n51_wifi_core_code_fffffff0080737bc:
// 0xfffffff0080737bc: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080737c0
_n51_wifi_core_code_fffffff0080737c0:
// 0xfffffff0080737c0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080737c4
_n51_wifi_core_code_fffffff0080737c4:
// 0xfffffff0080737c4: bl #0xfffffff008073074
bl _n51_wifi_core_code_fffffff008073074
.globl _n51_wifi_core_code_fffffff0080737c8
_n51_wifi_core_code_fffffff0080737c8:
// 0xfffffff0080737c8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080737cc
_n51_wifi_core_code_fffffff0080737cc:
// 0xfffffff0080737cc: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080737d0
_n51_wifi_core_code_fffffff0080737d0:
// 0xfffffff0080737d0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080737d4
_n51_wifi_core_code_fffffff0080737d4:
// 0xfffffff0080737d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080737d8
_n51_wifi_core_code_fffffff0080737d8:
// 0xfffffff0080737d8: ldr x0, [x20]
ldr x0, [x20]
.globl _n51_wifi_core_code_fffffff0080737dc
_n51_wifi_core_code_fffffff0080737dc:
// 0xfffffff0080737dc: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff0080737e0
_n51_wifi_core_code_fffffff0080737e0:
// 0xfffffff0080737e0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080737e4
_n51_wifi_core_code_fffffff0080737e4:
// 0xfffffff0080737e4: cbnz x0, #0xfffffff0080737c0
cbnz x0, _n51_wifi_core_code_fffffff0080737c0
.globl _n51_wifi_core_code_fffffff0080737e8
_n51_wifi_core_code_fffffff0080737e8:
// 0xfffffff0080737e8: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080737ec
_n51_wifi_core_code_fffffff0080737ec:
// 0xfffffff0080737ec: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080737f0
_n51_wifi_core_code_fffffff0080737f0:
// 0xfffffff0080737f0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080737f4
_n51_wifi_core_code_fffffff0080737f4:
// 0xfffffff0080737f4: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff0080737f8
_n51_wifi_core_code_fffffff0080737f8:
// 0xfffffff0080737f8: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff0080737fc
_n51_wifi_core_code_fffffff0080737fc:
// 0xfffffff0080737fc: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008073800
_n51_wifi_core_code_fffffff008073800:
// 0xfffffff008073800: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073804
_n51_wifi_core_code_fffffff008073804:
// 0xfffffff008073804: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008073808
_n51_wifi_core_code_fffffff008073808:
// 0xfffffff008073808: mov w0, #0x118
mov w0, #0x118
.globl _n51_wifi_core_code_fffffff00807380c
_n51_wifi_core_code_fffffff00807380c:
// 0xfffffff00807380c: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008073810
_n51_wifi_core_code_fffffff008073810:
// 0xfffffff008073810: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008073814
_n51_wifi_core_code_fffffff008073814:
// 0xfffffff008073814: adrp x20, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008073818
_n51_wifi_core_code_fffffff008073818:
// 0xfffffff008073818: add x20, x20, #0xda8
adrp x20, _n51_wifi_core_data_fffffff0088e4da8@PAGE
add x20, x20, _n51_wifi_core_data_fffffff0088e4da8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807381c
_n51_wifi_core_code_fffffff00807381c:
// 0xfffffff00807381c: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008073820
_n51_wifi_core_code_fffffff008073820:
// 0xfffffff008073820: bl #0xfffffff007c6da9c
bl __ZN13IOEventSourceC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008073824
_n51_wifi_core_code_fffffff008073824:
// 0xfffffff008073824: adrp x8, #0xfffffff007489000
nop
.globl _n51_wifi_core_code_fffffff008073828
_n51_wifi_core_code_fffffff008073828:
// 0xfffffff008073828: add x8, x8, #0xec8
adrp x8, N51_WLAN_COMMANDER_VTABLE@PAGE
add x8, x8, N51_WLAN_COMMANDER_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807382c
_n51_wifi_core_code_fffffff00807382c:
// 0xfffffff00807382c: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008073830
_n51_wifi_core_code_fffffff008073830:
// 0xfffffff008073830: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008073834
_n51_wifi_core_code_fffffff008073834:
// 0xfffffff008073834: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008073838
_n51_wifi_core_code_fffffff008073838:
// 0xfffffff008073838: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff00807383c
_n51_wifi_core_code_fffffff00807383c:
// 0xfffffff00807383c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008073840
_n51_wifi_core_code_fffffff008073840:
// 0xfffffff008073840: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073844
_n51_wifi_core_code_fffffff008073844:
// 0xfffffff008073844: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff008073848
_n51_wifi_core_code_fffffff008073848:
// 0xfffffff008073848: ret 
ret 
.globl _n51_wifi_core_code_fffffff00807384c
_n51_wifi_core_code_fffffff00807384c:
// 0xfffffff00807384c: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008073850
_n51_wifi_core_code_fffffff008073850:
// 0xfffffff008073850: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff008073854
_n51_wifi_core_code_fffffff008073854:
// 0xfffffff008073854: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008073858
_n51_wifi_core_code_fffffff008073858:
// 0xfffffff008073858: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00807385c
_n51_wifi_core_code_fffffff00807385c:
// 0xfffffff00807385c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008073860
_n51_wifi_core_code_fffffff008073860:
// 0xfffffff008073860: mov w0, #0x108
mov w0, #0x108
.globl _n51_wifi_core_code_fffffff008073864
_n51_wifi_core_code_fffffff008073864:
// 0xfffffff008073864: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008073868
_n51_wifi_core_code_fffffff008073868:
// 0xfffffff008073868: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00807386c
_n51_wifi_core_code_fffffff00807386c:
// 0xfffffff00807386c: adrp x20, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008073870
_n51_wifi_core_code_fffffff008073870:
// 0xfffffff008073870: add x20, x20, #0xdd0
adrp x20, _n51_wifi_core_data_fffffff0088e4dd0@PAGE
add x20, x20, _n51_wifi_core_data_fffffff0088e4dd0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073874
_n51_wifi_core_code_fffffff008073874:
// 0xfffffff008073874: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008073878
_n51_wifi_core_code_fffffff008073878:
// 0xfffffff008073878: bl #0xfffffff007c712b4
bl __ZN9IOCommandC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff00807387c
_n51_wifi_core_code_fffffff00807387c:
// 0xfffffff00807387c: adrp x8, #0xfffffff007489000
nop
.globl _n51_wifi_core_code_fffffff008073880
_n51_wifi_core_code_fffffff008073880:
// 0xfffffff008073880: add x8, x8, #0xfb8
adrp x8, N51_WLAN_COMMAND_VTABLE@PAGE
add x8, x8, N51_WLAN_COMMAND_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073884
_n51_wifi_core_code_fffffff008073884:
// 0xfffffff008073884: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008073888
_n51_wifi_core_code_fffffff008073888:
// 0xfffffff008073888: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff00807388c
_n51_wifi_core_code_fffffff00807388c:
// 0xfffffff00807388c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008073890
_n51_wifi_core_code_fffffff008073890:
// 0xfffffff008073890: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff008073894
_n51_wifi_core_code_fffffff008073894:
// 0xfffffff008073894: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008073898
_n51_wifi_core_code_fffffff008073898:
// 0xfffffff008073898: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00807389c
_n51_wifi_core_code_fffffff00807389c:
// 0xfffffff00807389c: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080738a0
_n51_wifi_core_code_fffffff0080738a0:
// 0xfffffff0080738a0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080738a4
_n51_wifi_core_code_fffffff0080738a4:
// 0xfffffff0080738a4: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff0080738a8
_n51_wifi_core_code_fffffff0080738a8:
// 0xfffffff0080738a8: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff0080738ac
_n51_wifi_core_code_fffffff0080738ac:
// 0xfffffff0080738ac: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080738b0
_n51_wifi_core_code_fffffff0080738b0:
// 0xfffffff0080738b0: add x0, x0, #0x9ee
adrp x0, L_n51_commander_string_fffffff00725f9ee@PAGE
add x0, x0, L_n51_commander_string_fffffff00725f9ee@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080738b4
_n51_wifi_core_code_fffffff0080738b4:
// 0xfffffff0080738b4: bl #0xfffffff007c0af68
bl __ZN8OSSymbol17withCStringNoCopyEPKc
.globl _n51_wifi_core_code_fffffff0080738b8
_n51_wifi_core_code_fffffff0080738b8:
// 0xfffffff0080738b8: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080738bc
_n51_wifi_core_code_fffffff0080738bc:
// 0xfffffff0080738bc: str x0, [x8, #0x298]
adrp x8, _n51_wifi_core_data_fffffff00893c298@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c298@PAGEOFF
str x0, [x8]
.globl _n51_wifi_core_code_fffffff0080738c0
_n51_wifi_core_code_fffffff0080738c0:
// 0xfffffff0080738c0: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff0080738c4
_n51_wifi_core_code_fffffff0080738c4:
// 0xfffffff0080738c4: add x0, x0, #0xda8
adrp x0, _n51_wifi_core_data_fffffff0088e4da8@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4da8@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080738c8
_n51_wifi_core_code_fffffff0080738c8:
// 0xfffffff0080738c8: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080738cc
_n51_wifi_core_code_fffffff0080738cc:
// 0xfffffff0080738cc: add x1, x1, #0xffe
adrp x1, L_n51_commander_string_fffffff00725effe@PAGE
add x1, x1, L_n51_commander_string_fffffff00725effe@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080738d0
_n51_wifi_core_code_fffffff0080738d0:
// 0xfffffff0080738d0: adrp x2, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff0080738d4
_n51_wifi_core_code_fffffff0080738d4:
// 0xfffffff0080738d4: add x2, x2, #0x6f8
adrp x2, __ZN13IOEventSource10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN13IOEventSource10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff0080738d8
_n51_wifi_core_code_fffffff0080738d8:
// 0xfffffff0080738d8: mov w3, #0x118
mov w3, #0x118
.globl _n51_wifi_core_code_fffffff0080738dc
_n51_wifi_core_code_fffffff0080738dc:
// 0xfffffff0080738dc: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff0080738e0
_n51_wifi_core_code_fffffff0080738e0:
// 0xfffffff0080738e0: adrp x8, #0xfffffff00748a000
nop
.globl _n51_wifi_core_code_fffffff0080738e4
_n51_wifi_core_code_fffffff0080738e4:
// 0xfffffff0080738e4: add x8, x8, #0x48
adrp x8, N51_WLAN_COMMANDER_META_VTABLE@PAGE
add x8, x8, N51_WLAN_COMMANDER_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080738e8
_n51_wifi_core_code_fffffff0080738e8:
// 0xfffffff0080738e8: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff0080738ec
_n51_wifi_core_code_fffffff0080738ec:
// 0xfffffff0080738ec: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff0080738f0
_n51_wifi_core_code_fffffff0080738f0:
// 0xfffffff0080738f0: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff0080738f4
_n51_wifi_core_code_fffffff0080738f4:
// 0xfffffff0080738f4: add x0, x0, #0xdd0
adrp x0, _n51_wifi_core_data_fffffff0088e4dd0@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4dd0@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080738f8
_n51_wifi_core_code_fffffff0080738f8:
// 0xfffffff0080738f8: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080738fc
_n51_wifi_core_code_fffffff0080738fc:
// 0xfffffff0080738fc: add x1, x1, #0x14
adrp x1, L_n51_commander_string_fffffff00725f014@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f014@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073900
_n51_wifi_core_code_fffffff008073900:
// 0xfffffff008073900: adrp x2, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff008073904
_n51_wifi_core_code_fffffff008073904:
// 0xfffffff008073904: add x2, x2, #0x770
adrp x2, __ZN9IOCommand10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN9IOCommand10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff008073908
_n51_wifi_core_code_fffffff008073908:
// 0xfffffff008073908: mov w3, #0x108
mov w3, #0x108
.globl _n51_wifi_core_code_fffffff00807390c
_n51_wifi_core_code_fffffff00807390c:
// 0xfffffff00807390c: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wifi_core_code_fffffff008073910
_n51_wifi_core_code_fffffff008073910:
// 0xfffffff008073910: adrp x8, #0xfffffff00748a000
nop
.globl _n51_wifi_core_code_fffffff008073914
_n51_wifi_core_code_fffffff008073914:
// 0xfffffff008073914: add x8, x8, #0xc8
adrp x8, N51_WLAN_COMMAND_META_VTABLE@PAGE
add x8, x8, N51_WLAN_COMMAND_META_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073918
_n51_wifi_core_code_fffffff008073918:
// 0xfffffff008073918: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff00807391c
_n51_wifi_core_code_fffffff00807391c:
// 0xfffffff00807391c: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008073920
_n51_wifi_core_code_fffffff008073920:
// 0xfffffff008073920: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008073924
_n51_wifi_core_code_fffffff008073924:
// 0xfffffff008073924: ret 
ret 
.globl _n51_wifi_core_code_fffffff008073928
_n51_wifi_core_code_fffffff008073928:
// 0xfffffff008073928: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff00807392c
_n51_wifi_core_code_fffffff00807392c:
// 0xfffffff00807392c: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008073930
_n51_wifi_core_code_fffffff008073930:
// 0xfffffff008073930: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008073934
_n51_wifi_core_code_fffffff008073934:
// 0xfffffff008073934: add x0, x0, #0xdd0
adrp x0, _n51_wifi_core_data_fffffff0088e4dd0@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4dd0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073938
_n51_wifi_core_code_fffffff008073938:
// 0xfffffff008073938: bl #0xfffffff007bd97b4
bl __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff00807393c
_n51_wifi_core_code_fffffff00807393c:
// 0xfffffff00807393c: adrp x0, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff008073940
_n51_wifi_core_code_fffffff008073940:
// 0xfffffff008073940: add x0, x0, #0xda8
adrp x0, _n51_wifi_core_data_fffffff0088e4da8@PAGE
add x0, x0, _n51_wifi_core_data_fffffff0088e4da8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073944
_n51_wifi_core_code_fffffff008073944:
// 0xfffffff008073944: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008073948
_n51_wifi_core_code_fffffff008073948:
// 0xfffffff008073948: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wifi_core_code_fffffff00807394c
_n51_wifi_core_code_fffffff00807394c:
// 0xfffffff00807394c: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff008073950
_n51_wifi_core_code_fffffff008073950:
// 0xfffffff008073950: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073954
_n51_wifi_core_code_fffffff008073954:
// 0xfffffff008073954: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008073958
_n51_wifi_core_code_fffffff008073958:
// 0xfffffff008073958: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00807395c
_n51_wifi_core_code_fffffff00807395c:
// 0xfffffff00807395c: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff008073960
_n51_wifi_core_code_fffffff008073960:
// 0xfffffff008073960: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff008073964
_n51_wifi_core_code_fffffff008073964:
// 0xfffffff008073964: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008073968
_n51_wifi_core_code_fffffff008073968:
// 0xfffffff008073968: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00807396c
_n51_wifi_core_code_fffffff00807396c:
// 0xfffffff00807396c: mov w0, #0x118
mov w0, #0x118
.globl _n51_wifi_core_code_fffffff008073970
_n51_wifi_core_code_fffffff008073970:
// 0xfffffff008073970: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff008073974
_n51_wifi_core_code_fffffff008073974:
// 0xfffffff008073974: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008073978
_n51_wifi_core_code_fffffff008073978:
// 0xfffffff008073978: adrp x23, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff00807397c
_n51_wifi_core_code_fffffff00807397c:
// 0xfffffff00807397c: add x23, x23, #0xda8
adrp x23, _n51_wifi_core_data_fffffff0088e4da8@PAGE
add x23, x23, _n51_wifi_core_data_fffffff0088e4da8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073980
_n51_wifi_core_code_fffffff008073980:
// 0xfffffff008073980: mov x1, x23
mov x1, x23
.globl _n51_wifi_core_code_fffffff008073984
_n51_wifi_core_code_fffffff008073984:
// 0xfffffff008073984: bl #0xfffffff007c6da9c
bl __ZN13IOEventSourceC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff008073988
_n51_wifi_core_code_fffffff008073988:
// 0xfffffff008073988: adrp x8, #0xfffffff007489000
nop
.globl _n51_wifi_core_code_fffffff00807398c
_n51_wifi_core_code_fffffff00807398c:
// 0xfffffff00807398c: add x8, x8, #0xec8
adrp x8, N51_WLAN_COMMANDER_VTABLE@PAGE
add x8, x8, N51_WLAN_COMMANDER_VTABLE@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073990
_n51_wifi_core_code_fffffff008073990:
// 0xfffffff008073990: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008073994
_n51_wifi_core_code_fffffff008073994:
// 0xfffffff008073994: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff008073998
_n51_wifi_core_code_fffffff008073998:
// 0xfffffff008073998: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00807399c
_n51_wifi_core_code_fffffff00807399c:
// 0xfffffff00807399c: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff0080739a0
_n51_wifi_core_code_fffffff0080739a0:
// 0xfffffff0080739a0: cbz x19, #0xfffffff0080739d8
cbz x19, _n51_wifi_core_code_fffffff0080739d8
.globl _n51_wifi_core_code_fffffff0080739a4
_n51_wifi_core_code_fffffff0080739a4:
// 0xfffffff0080739a4: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080739a8
_n51_wifi_core_code_fffffff0080739a8:
// 0xfffffff0080739a8: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff0080739ac
_n51_wifi_core_code_fffffff0080739ac:
// 0xfffffff0080739ac: mov x3, x22
mov x3, x22
.globl _n51_wifi_core_code_fffffff0080739b0
_n51_wifi_core_code_fffffff0080739b0:
// 0xfffffff0080739b0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080739b4
_n51_wifi_core_code_fffffff0080739b4:
// 0xfffffff0080739b4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080739b8
_n51_wifi_core_code_fffffff0080739b8:
// 0xfffffff0080739b8: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff0080739bc
_n51_wifi_core_code_fffffff0080739bc:
// 0xfffffff0080739bc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080739c0
_n51_wifi_core_code_fffffff0080739c0:
// 0xfffffff0080739c0: tbnz w0, #0, #0xfffffff0080739d8
tbnz w0, #0, _n51_wifi_core_code_fffffff0080739d8
.globl _n51_wifi_core_code_fffffff0080739c4
_n51_wifi_core_code_fffffff0080739c4:
// 0xfffffff0080739c4: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff0080739c8
_n51_wifi_core_code_fffffff0080739c8:
// 0xfffffff0080739c8: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080739cc
_n51_wifi_core_code_fffffff0080739cc:
// 0xfffffff0080739cc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080739d0
_n51_wifi_core_code_fffffff0080739d0:
// 0xfffffff0080739d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080739d4
_n51_wifi_core_code_fffffff0080739d4:
// 0xfffffff0080739d4: mov x19, #0
mov x19, #0
.globl _n51_wifi_core_code_fffffff0080739d8
_n51_wifi_core_code_fffffff0080739d8:
// 0xfffffff0080739d8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080739dc
_n51_wifi_core_code_fffffff0080739dc:
// 0xfffffff0080739dc: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080739e0
_n51_wifi_core_code_fffffff0080739e0:
// 0xfffffff0080739e0: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080739e4
_n51_wifi_core_code_fffffff0080739e4:
// 0xfffffff0080739e4: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080739e8
_n51_wifi_core_code_fffffff0080739e8:
// 0xfffffff0080739e8: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff0080739ec
_n51_wifi_core_code_fffffff0080739ec:
// 0xfffffff0080739ec: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080739f0
_n51_wifi_core_code_fffffff0080739f0:
// 0xfffffff0080739f0: udf #0
udf #0
.globl _n51_wifi_core_code_fffffff0080739f4
_n51_wifi_core_code_fffffff0080739f4:
// 0xfffffff0080739f4: sub sp, sp, #0x60
sub sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff0080739f8
_n51_wifi_core_code_fffffff0080739f8:
// 0xfffffff0080739f8: stp x20, x19, [sp, #0x40]
stp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080739fc
_n51_wifi_core_code_fffffff0080739fc:
// 0xfffffff0080739fc: stp x29, x30, [sp, #0x50]
stp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008073a00
_n51_wifi_core_code_fffffff008073a00:
// 0xfffffff008073a00: add x29, sp, #0x50
add x29, sp, #0x50
.globl _n51_wifi_core_code_fffffff008073a04
_n51_wifi_core_code_fffffff008073a04:
// 0xfffffff008073a04: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008073a08
_n51_wifi_core_code_fffffff008073a08:
// 0xfffffff008073a08: strb wzr, [x0, #0xf5]
strb wzr, [x0, #0xf5]
.globl _n51_wifi_core_code_fffffff008073a0c
_n51_wifi_core_code_fffffff008073a0c:
// 0xfffffff008073a0c: ldr x8, [x0, #0x70]
ldr x8, [x0, #0x70]
.globl _n51_wifi_core_code_fffffff008073a10
_n51_wifi_core_code_fffffff008073a10:
// 0xfffffff008073a10: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008073a14
_n51_wifi_core_code_fffffff008073a14:
// 0xfffffff008073a14: cbnz w8, #0xfffffff008073a30
cbnz w8, _n51_wifi_core_code_fffffff008073a30
.globl _n51_wifi_core_code_fffffff008073a18
_n51_wifi_core_code_fffffff008073a18:
// 0xfffffff008073a18: ldr x8, [x19, #0x78]
ldr x8, [x19, #0x78]
.globl _n51_wifi_core_code_fffffff008073a1c
_n51_wifi_core_code_fffffff008073a1c:
// 0xfffffff008073a1c: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008073a20
_n51_wifi_core_code_fffffff008073a20:
// 0xfffffff008073a20: cbnz w8, #0xfffffff008073a30
cbnz w8, _n51_wifi_core_code_fffffff008073a30
.globl _n51_wifi_core_code_fffffff008073a24
_n51_wifi_core_code_fffffff008073a24:
// 0xfffffff008073a24: ldr x8, [x19, #0x80]
ldr x8, [x19, #0x80]
.globl _n51_wifi_core_code_fffffff008073a28
_n51_wifi_core_code_fffffff008073a28:
// 0xfffffff008073a28: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008073a2c
_n51_wifi_core_code_fffffff008073a2c:
// 0xfffffff008073a2c: cbz w8, #0xfffffff008073aa0
cbz w8, _n51_wifi_core_code_fffffff008073aa0
.globl _n51_wifi_core_code_fffffff008073a30
_n51_wifi_core_code_fffffff008073a30:
// 0xfffffff008073a30: mov w0, #0x1388
mov w0, #0x1388
.globl _n51_wifi_core_code_fffffff008073a34
_n51_wifi_core_code_fffffff008073a34:
// 0xfffffff008073a34: mov w1, #0x4240
mov w1, #0x4240
.globl _n51_wifi_core_code_fffffff008073a38
_n51_wifi_core_code_fffffff008073a38:
// 0xfffffff008073a38: movk w1, #0xf, lsl #16
movk w1, #0xf, lsl #16
.globl _n51_wifi_core_code_fffffff008073a3c
_n51_wifi_core_code_fffffff008073a3c:
// 0xfffffff008073a3c: sub x2, x29, #0x18
sub x2, x29, #0x18
.globl _n51_wifi_core_code_fffffff008073a40
_n51_wifi_core_code_fffffff008073a40:
// 0xfffffff008073a40: bl #0xfffffff0075dca88
bl _clock_interval_to_deadline
.globl _n51_wifi_core_code_fffffff008073a44
_n51_wifi_core_code_fffffff008073a44:
// 0xfffffff008073a44: ldr x9, [x19, #0x50]
ldr x9, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff008073a48
_n51_wifi_core_code_fffffff008073a48:
// 0xfffffff008073a48: ldur x8, [x29, #-0x18]
ldur x8, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff008073a4c
_n51_wifi_core_code_fffffff008073a4c:
// 0xfffffff008073a4c: cmp x9, #0
cmp x9, #0
.globl _n51_wifi_core_code_fffffff008073a50
_n51_wifi_core_code_fffffff008073a50:
// 0xfffffff008073a50: ccmp x8, x9, #2, ne
ccmp x8, x9, #2, ne
.globl _n51_wifi_core_code_fffffff008073a54
_n51_wifi_core_code_fffffff008073a54:
// 0xfffffff008073a54: b.ls #0xfffffff008073a5c
b.ls _n51_wifi_core_code_fffffff008073a5c
.globl _n51_wifi_core_code_fffffff008073a58
_n51_wifi_core_code_fffffff008073a58:
// 0xfffffff008073a58: str x8, [x19, #0x50]
str x8, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff008073a5c
_n51_wifi_core_code_fffffff008073a5c:
// 0xfffffff008073a5c: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073a60
_n51_wifi_core_code_fffffff008073a60:
// 0xfffffff008073a60: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008073a64
_n51_wifi_core_code_fffffff008073a64:
// 0xfffffff008073a64: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008073a68
_n51_wifi_core_code_fffffff008073a68:
// 0xfffffff008073a68: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008073a6c
_n51_wifi_core_code_fffffff008073a6c:
// 0xfffffff008073a6c: b.lt #0xfffffff008073a78
b.lt _n51_wifi_core_code_fffffff008073a78
.globl _n51_wifi_core_code_fffffff008073a70
_n51_wifi_core_code_fffffff008073a70:
// 0xfffffff008073a70: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008073a74
_n51_wifi_core_code_fffffff008073a74:
// 0xfffffff008073a74: tbnz w8, #2, #0xfffffff008073ad8
tbnz w8, #2, _n51_wifi_core_code_fffffff008073ad8
.globl _n51_wifi_core_code_fffffff008073a78
_n51_wifi_core_code_fffffff008073a78:
// 0xfffffff008073a78: ldr x8, [x19, #0x70]
ldr x8, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008073a7c
_n51_wifi_core_code_fffffff008073a7c:
// 0xfffffff008073a7c: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008073a80
_n51_wifi_core_code_fffffff008073a80:
// 0xfffffff008073a80: cbz w8, #0xfffffff008073a8c
cbz w8, _n51_wifi_core_code_fffffff008073a8c
.globl _n51_wifi_core_code_fffffff008073a84
_n51_wifi_core_code_fffffff008073a84:
// 0xfffffff008073a84: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008073a88
_n51_wifi_core_code_fffffff008073a88:
// 0xfffffff008073a88: bl #0xfffffff007c6db18
bl __ZN13IOEventSource19signalWorkAvailableEv
.globl _n51_wifi_core_code_fffffff008073a8c
_n51_wifi_core_code_fffffff008073a8c:
// 0xfffffff008073a8c: str xzr, [x19, #0x50]
str xzr, [x19, #0x50]
.globl _n51_wifi_core_code_fffffff008073a90
_n51_wifi_core_code_fffffff008073a90:
// 0xfffffff008073a90: ldp x29, x30, [sp, #0x50]
ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008073a94
_n51_wifi_core_code_fffffff008073a94:
// 0xfffffff008073a94: ldp x20, x19, [sp, #0x40]
ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008073a98
_n51_wifi_core_code_fffffff008073a98:
// 0xfffffff008073a98: add sp, sp, #0x60
add sp, sp, #0x60
.globl _n51_wifi_core_code_fffffff008073a9c
_n51_wifi_core_code_fffffff008073a9c:
// 0xfffffff008073a9c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008073aa0
_n51_wifi_core_code_fffffff008073aa0:
// 0xfffffff008073aa0: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073aa4
_n51_wifi_core_code_fffffff008073aa4:
// 0xfffffff008073aa4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008073aa8
_n51_wifi_core_code_fffffff008073aa8:
// 0xfffffff008073aa8: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008073aac
_n51_wifi_core_code_fffffff008073aac:
// 0xfffffff008073aac: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff008073ab0
_n51_wifi_core_code_fffffff008073ab0:
// 0xfffffff008073ab0: b.lt #0xfffffff008073a78
b.lt _n51_wifi_core_code_fffffff008073a78
.globl _n51_wifi_core_code_fffffff008073ab4
_n51_wifi_core_code_fffffff008073ab4:
// 0xfffffff008073ab4: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008073ab8
_n51_wifi_core_code_fffffff008073ab8:
// 0xfffffff008073ab8: tbz w8, #2, #0xfffffff008073a78
tbz w8, #2, _n51_wifi_core_code_fffffff008073a78
.globl _n51_wifi_core_code_fffffff008073abc
_n51_wifi_core_code_fffffff008073abc:
// 0xfffffff008073abc: mov w8, #0x1d9
mov w8, #0x1d9
.globl _n51_wifi_core_code_fffffff008073ac0
_n51_wifi_core_code_fffffff008073ac0:
// 0xfffffff008073ac0: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073ac4
_n51_wifi_core_code_fffffff008073ac4:
// 0xfffffff008073ac4: add x9, x9, #0x53
adrp x9, L_n51_commander_string_fffffff00725f053@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f053@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073ac8
_n51_wifi_core_code_fffffff008073ac8:
// 0xfffffff008073ac8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073acc
_n51_wifi_core_code_fffffff008073acc:
// 0xfffffff008073acc: adrp x2, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073ad0
_n51_wifi_core_code_fffffff008073ad0:
// 0xfffffff008073ad0: add x2, x2, #0x5b
adrp x2, L_n51_commander_string_fffffff00725f05b@PAGE
add x2, x2, L_n51_commander_string_fffffff00725f05b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073ad4
_n51_wifi_core_code_fffffff008073ad4:
// 0xfffffff008073ad4: b #0xfffffff008073b10
b _n51_wifi_core_code_fffffff008073b10
.globl _n51_wifi_core_code_fffffff008073ad8
_n51_wifi_core_code_fffffff008073ad8:
// 0xfffffff008073ad8: ldp x8, x9, [x19, #0x70]
ldp x8, x9, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008073adc
_n51_wifi_core_code_fffffff008073adc:
// 0xfffffff008073adc: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008073ae0
_n51_wifi_core_code_fffffff008073ae0:
// 0xfffffff008073ae0: ldr w9, [x9, #0x10]
ldr w9, [x9, #0x10]
.globl _n51_wifi_core_code_fffffff008073ae4
_n51_wifi_core_code_fffffff008073ae4:
// 0xfffffff008073ae4: ldr x10, [x19, #0x80]
ldr x10, [x19, #0x80]
.globl _n51_wifi_core_code_fffffff008073ae8
_n51_wifi_core_code_fffffff008073ae8:
// 0xfffffff008073ae8: ldr w10, [x10, #0x10]
ldr w10, [x10, #0x10]
.globl _n51_wifi_core_code_fffffff008073aec
_n51_wifi_core_code_fffffff008073aec:
// 0xfffffff008073aec: stp x9, x10, [sp, #0x20]
stp x9, x10, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008073af0
_n51_wifi_core_code_fffffff008073af0:
// 0xfffffff008073af0: mov w9, #0x1388
mov w9, #0x1388
.globl _n51_wifi_core_code_fffffff008073af4
_n51_wifi_core_code_fffffff008073af4:
// 0xfffffff008073af4: stp x9, x8, [sp, #0x10]
stp x9, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073af8
_n51_wifi_core_code_fffffff008073af8:
// 0xfffffff008073af8: mov w8, #0x1d6
mov w8, #0x1d6
.globl _n51_wifi_core_code_fffffff008073afc
_n51_wifi_core_code_fffffff008073afc:
// 0xfffffff008073afc: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073b00
_n51_wifi_core_code_fffffff008073b00:
// 0xfffffff008073b00: add x9, x9, #0x53
adrp x9, L_n51_commander_string_fffffff00725f053@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f053@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073b04
_n51_wifi_core_code_fffffff008073b04:
// 0xfffffff008073b04: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073b08
_n51_wifi_core_code_fffffff008073b08:
// 0xfffffff008073b08: adrp x2, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073b0c
_n51_wifi_core_code_fffffff008073b0c:
// 0xfffffff008073b0c: add x2, x2, #0x28
adrp x2, L_n51_commander_string_fffffff00725f028@PAGE
add x2, x2, L_n51_commander_string_fffffff00725f028@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073b10
_n51_wifi_core_code_fffffff008073b10:
// 0xfffffff008073b10: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff008073b14
_n51_wifi_core_code_fffffff008073b14:
// 0xfffffff008073b14: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff008073b18
_n51_wifi_core_code_fffffff008073b18:
// 0xfffffff008073b18: b #0xfffffff008073a78
b _n51_wifi_core_code_fffffff008073a78
.globl _n51_wifi_core_code_fffffff008073b1c
_n51_wifi_core_code_fffffff008073b1c:
// 0xfffffff008073b1c: udf #0
udf #0
.globl _n51_wifi_core_code_fffffff008073b20
_n51_wifi_core_code_fffffff008073b20:
// 0xfffffff008073b20: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008073b24
_n51_wifi_core_code_fffffff008073b24:
// 0xfffffff008073b24: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008073b28
_n51_wifi_core_code_fffffff008073b28:
// 0xfffffff008073b28: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008073b2c
_n51_wifi_core_code_fffffff008073b2c:
// 0xfffffff008073b2c: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff008073b30
_n51_wifi_core_code_fffffff008073b30:
// 0xfffffff008073b30: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008073b34
_n51_wifi_core_code_fffffff008073b34:
// 0xfffffff008073b34: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff008073b38
_n51_wifi_core_code_fffffff008073b38:
// 0xfffffff008073b38: strb w8, [x0, #0xf4]
strb w8, [x0, #0xf4]
.globl _n51_wifi_core_code_fffffff008073b3c
_n51_wifi_core_code_fffffff008073b3c:
// 0xfffffff008073b3c: ldr x0, [x0, #0xe0]
ldr x0, [x0, #0xe0]
.globl _n51_wifi_core_code_fffffff008073b40
_n51_wifi_core_code_fffffff008073b40:
// 0xfffffff008073b40: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008073b44
_n51_wifi_core_code_fffffff008073b44:
// 0xfffffff008073b44: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff008073b48
_n51_wifi_core_code_fffffff008073b48:
// 0xfffffff008073b48: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008073b4c
_n51_wifi_core_code_fffffff008073b4c:
// 0xfffffff008073b4c: b.lt #0xfffffff008073b58
b.lt _n51_wifi_core_code_fffffff008073b58
.globl _n51_wifi_core_code_fffffff008073b50
_n51_wifi_core_code_fffffff008073b50:
// 0xfffffff008073b50: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008073b54
_n51_wifi_core_code_fffffff008073b54:
// 0xfffffff008073b54: tbnz w8, #2, #0xfffffff008073c18
tbnz w8, #2, _n51_wifi_core_code_fffffff008073c18
.globl _n51_wifi_core_code_fffffff008073b58
_n51_wifi_core_code_fffffff008073b58:
// 0xfffffff008073b58: add x20, x19, #0xa0
add x20, x19, #0xa0
.globl _n51_wifi_core_code_fffffff008073b5c
_n51_wifi_core_code_fffffff008073b5c:
// 0xfffffff008073b5c: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff008073b60
_n51_wifi_core_code_fffffff008073b60:
// 0xfffffff008073b60: cbz w8, #0xfffffff008073c08
cbz w8, _n51_wifi_core_code_fffffff008073c08
.globl _n51_wifi_core_code_fffffff008073b64
_n51_wifi_core_code_fffffff008073b64:
// 0xfffffff008073b64: mov w0, #0xc8
mov w0, #0xc8
.globl _n51_wifi_core_code_fffffff008073b68
_n51_wifi_core_code_fffffff008073b68:
// 0xfffffff008073b68: mov w1, #0x4240
mov w1, #0x4240
.globl _n51_wifi_core_code_fffffff008073b6c
_n51_wifi_core_code_fffffff008073b6c:
// 0xfffffff008073b6c: movk w1, #0xf, lsl #16
movk w1, #0xf, lsl #16
.globl _n51_wifi_core_code_fffffff008073b70
_n51_wifi_core_code_fffffff008073b70:
// 0xfffffff008073b70: sub x2, x29, #0x18
sub x2, x29, #0x18
.globl _n51_wifi_core_code_fffffff008073b74
_n51_wifi_core_code_fffffff008073b74:
// 0xfffffff008073b74: bl #0xfffffff0075dca88
bl _clock_interval_to_deadline
.globl _n51_wifi_core_code_fffffff008073b78
_n51_wifi_core_code_fffffff008073b78:
// 0xfffffff008073b78: ldr w8, [x19, #0xac]
ldr w8, [x19, #0xac]
.globl _n51_wifi_core_code_fffffff008073b7c
_n51_wifi_core_code_fffffff008073b7c:
// 0xfffffff008073b7c: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff008073b80
_n51_wifi_core_code_fffffff008073b80:
// 0xfffffff008073b80: str w8, [x19, #0xac]
str w8, [x19, #0xac]
.globl _n51_wifi_core_code_fffffff008073b84
_n51_wifi_core_code_fffffff008073b84:
// 0xfffffff008073b84: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff008073b88
_n51_wifi_core_code_fffffff008073b88:
// 0xfffffff008073b88: ldur x2, [x29, #-0x18]
ldur x2, [x29, #-0x18]
.globl _n51_wifi_core_code_fffffff008073b8c
_n51_wifi_core_code_fffffff008073b8c:
// 0xfffffff008073b8c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073b90
_n51_wifi_core_code_fffffff008073b90:
// 0xfffffff008073b90: ldr x8, [x8, #0x108]
ldr x8, [x8, #272]
.globl _n51_wifi_core_code_fffffff008073b94
_n51_wifi_core_code_fffffff008073b94:
// 0xfffffff008073b94: mov w3, #0
mov w3, #0
.globl _n51_wifi_core_code_fffffff008073b98
_n51_wifi_core_code_fffffff008073b98:
// 0xfffffff008073b98: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff008073b9c
_n51_wifi_core_code_fffffff008073b9c:
// 0xfffffff008073b9c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073ba0
_n51_wifi_core_code_fffffff008073ba0:
// 0xfffffff008073ba0: ldr w8, [x19, #0xac]
ldr w8, [x19, #0xac]
.globl _n51_wifi_core_code_fffffff008073ba4
_n51_wifi_core_code_fffffff008073ba4:
// 0xfffffff008073ba4: sub w8, w8, #1
sub w8, w8, #1
.globl _n51_wifi_core_code_fffffff008073ba8
_n51_wifi_core_code_fffffff008073ba8:
// 0xfffffff008073ba8: str w8, [x19, #0xac]
str w8, [x19, #0xac]
.globl _n51_wifi_core_code_fffffff008073bac
_n51_wifi_core_code_fffffff008073bac:
// 0xfffffff008073bac: cbz w0, #0xfffffff008073b5c
cbz w0, _n51_wifi_core_code_fffffff008073b5c
.globl _n51_wifi_core_code_fffffff008073bb0
_n51_wifi_core_code_fffffff008073bb0:
// 0xfffffff008073bb0: cmp w0, #1
cmp w0, #1
.globl _n51_wifi_core_code_fffffff008073bb4
_n51_wifi_core_code_fffffff008073bb4:
// 0xfffffff008073bb4: b.ne #0xfffffff008073bf4
b.ne _n51_wifi_core_code_fffffff008073bf4
.globl _n51_wifi_core_code_fffffff008073bb8
_n51_wifi_core_code_fffffff008073bb8:
// 0xfffffff008073bb8: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073bbc
_n51_wifi_core_code_fffffff008073bbc:
// 0xfffffff008073bbc: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008073bc0
_n51_wifi_core_code_fffffff008073bc0:
// 0xfffffff008073bc0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008073bc4
_n51_wifi_core_code_fffffff008073bc4:
// 0xfffffff008073bc4: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff008073bc8
_n51_wifi_core_code_fffffff008073bc8:
// 0xfffffff008073bc8: b.lt #0xfffffff008073c08
b.lt _n51_wifi_core_code_fffffff008073c08
.globl _n51_wifi_core_code_fffffff008073bcc
_n51_wifi_core_code_fffffff008073bcc:
// 0xfffffff008073bcc: ldr w8, [x20]
ldr w8, [x20]
.globl _n51_wifi_core_code_fffffff008073bd0
_n51_wifi_core_code_fffffff008073bd0:
// 0xfffffff008073bd0: mov w9, #0xc8
mov w9, #0xc8
.globl _n51_wifi_core_code_fffffff008073bd4
_n51_wifi_core_code_fffffff008073bd4:
// 0xfffffff008073bd4: stp x9, x8, [sp, #0x10]
stp x9, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073bd8
_n51_wifi_core_code_fffffff008073bd8:
// 0xfffffff008073bd8: mov w8, #0x1f7
mov w8, #0x1f7
.globl _n51_wifi_core_code_fffffff008073bdc
_n51_wifi_core_code_fffffff008073bdc:
// 0xfffffff008073bdc: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073be0
_n51_wifi_core_code_fffffff008073be0:
// 0xfffffff008073be0: add x9, x9, #0x98
adrp x9, L_n51_commander_string_fffffff00725f098@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f098@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073be4
_n51_wifi_core_code_fffffff008073be4:
// 0xfffffff008073be4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073be8
_n51_wifi_core_code_fffffff008073be8:
// 0xfffffff008073be8: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073bec
_n51_wifi_core_code_fffffff008073bec:
// 0xfffffff008073bec: add x1, x1, #0xa0
adrp x1, L_n51_commander_string_fffffff00725f0a0@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f0a0@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073bf0
_n51_wifi_core_code_fffffff008073bf0:
// 0xfffffff008073bf0: b #0xfffffff008073c64
b _n51_wifi_core_code_fffffff008073c64
.globl _n51_wifi_core_code_fffffff008073bf4
_n51_wifi_core_code_fffffff008073bf4:
// 0xfffffff008073bf4: ldr x8, [x19, #0xe0]
ldr x8, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073bf8
_n51_wifi_core_code_fffffff008073bf8:
// 0xfffffff008073bf8: ldr x9, [x8, #0x138]
ldr x9, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff008073bfc
_n51_wifi_core_code_fffffff008073bfc:
// 0xfffffff008073bfc: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008073c00
_n51_wifi_core_code_fffffff008073c00:
// 0xfffffff008073c00: cmp w9, #2
cmp w9, #2
.globl _n51_wifi_core_code_fffffff008073c04
_n51_wifi_core_code_fffffff008073c04:
// 0xfffffff008073c04: b.ge #0xfffffff008073c44
b.ge _n51_wifi_core_code_fffffff008073c44
.globl _n51_wifi_core_code_fffffff008073c08
_n51_wifi_core_code_fffffff008073c08:
// 0xfffffff008073c08: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008073c0c
_n51_wifi_core_code_fffffff008073c0c:
// 0xfffffff008073c0c: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008073c10
_n51_wifi_core_code_fffffff008073c10:
// 0xfffffff008073c10: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wifi_core_code_fffffff008073c14
_n51_wifi_core_code_fffffff008073c14:
// 0xfffffff008073c14: ret 
ret 
.globl _n51_wifi_core_code_fffffff008073c18
_n51_wifi_core_code_fffffff008073c18:
// 0xfffffff008073c18: ldr w8, [x19, #0xa0]
ldr w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff008073c1c
_n51_wifi_core_code_fffffff008073c1c:
// 0xfffffff008073c1c: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073c20
_n51_wifi_core_code_fffffff008073c20:
// 0xfffffff008073c20: mov w8, #0x1ec
mov w8, #0x1ec
.globl _n51_wifi_core_code_fffffff008073c24
_n51_wifi_core_code_fffffff008073c24:
// 0xfffffff008073c24: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073c28
_n51_wifi_core_code_fffffff008073c28:
// 0xfffffff008073c28: add x9, x9, #0x98
adrp x9, L_n51_commander_string_fffffff00725f098@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f098@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073c2c
_n51_wifi_core_code_fffffff008073c2c:
// 0xfffffff008073c2c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073c30
_n51_wifi_core_code_fffffff008073c30:
// 0xfffffff008073c30: adrp x2, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073c34
_n51_wifi_core_code_fffffff008073c34:
// 0xfffffff008073c34: add x2, x2, #0x77
adrp x2, L_n51_commander_string_fffffff00725f077@PAGE
add x2, x2, L_n51_commander_string_fffffff00725f077@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073c38
_n51_wifi_core_code_fffffff008073c38:
// 0xfffffff008073c38: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff008073c3c
_n51_wifi_core_code_fffffff008073c3c:
// 0xfffffff008073c3c: bl #0xfffffff007f699cc
bl _n51_wifi_commander_native_fffffff005f56918
.globl _n51_wifi_core_code_fffffff008073c40
_n51_wifi_core_code_fffffff008073c40:
// 0xfffffff008073c40: b #0xfffffff008073b58
b _n51_wifi_core_code_fffffff008073b58
.globl _n51_wifi_core_code_fffffff008073c44
_n51_wifi_core_code_fffffff008073c44:
// 0xfffffff008073c44: mov w9, #0x1fa
mov w9, #0x1fa
.globl _n51_wifi_core_code_fffffff008073c48
_n51_wifi_core_code_fffffff008073c48:
// 0xfffffff008073c48: adrp x10, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073c4c
_n51_wifi_core_code_fffffff008073c4c:
// 0xfffffff008073c4c: add x10, x10, #0x98
adrp x10, L_n51_commander_string_fffffff00725f098@PAGE
add x10, x10, L_n51_commander_string_fffffff00725f098@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073c50
_n51_wifi_core_code_fffffff008073c50:
// 0xfffffff008073c50: str x10, [sp]
str x10, [sp]
.globl _n51_wifi_core_code_fffffff008073c54
_n51_wifi_core_code_fffffff008073c54:
// 0xfffffff008073c54: stp x9, x0, [sp, #8]
stp x9, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff008073c58
_n51_wifi_core_code_fffffff008073c58:
// 0xfffffff008073c58: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073c5c
_n51_wifi_core_code_fffffff008073c5c:
// 0xfffffff008073c5c: add x1, x1, #0xcd
adrp x1, L_n51_commander_string_fffffff00725f0cd@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f0cd@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073c60
_n51_wifi_core_code_fffffff008073c60:
// 0xfffffff008073c60: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008073c64
_n51_wifi_core_code_fffffff008073c64:
// 0xfffffff008073c64: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff008073c68
_n51_wifi_core_code_fffffff008073c68:
// 0xfffffff008073c68: b #0xfffffff008073c08
b _n51_wifi_core_code_fffffff008073c08
.globl _n51_wifi_core_code_fffffff008073c6c
_n51_wifi_core_code_fffffff008073c6c:
// 0xfffffff008073c6c: udf #0
udf #0
.globl _n51_wifi_core_code_fffffff008073c70
_n51_wifi_core_code_fffffff008073c70:
// 0xfffffff008073c70: sub sp, sp, #0xd0
sub sp, sp, #0xd0
.globl _n51_wifi_core_code_fffffff008073c74
_n51_wifi_core_code_fffffff008073c74:
// 0xfffffff008073c74: stp x26, x25, [sp, #0x80]
stp x26, x25, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008073c78
_n51_wifi_core_code_fffffff008073c78:
// 0xfffffff008073c78: stp x24, x23, [sp, #0x90]
stp x24, x23, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008073c7c
_n51_wifi_core_code_fffffff008073c7c:
// 0xfffffff008073c7c: stp x22, x21, [sp, #0xa0]
stp x22, x21, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff008073c80
_n51_wifi_core_code_fffffff008073c80:
// 0xfffffff008073c80: stp x20, x19, [sp, #0xb0]
stp x20, x19, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff008073c84
_n51_wifi_core_code_fffffff008073c84:
// 0xfffffff008073c84: stp x29, x30, [sp, #0xc0]
stp x29, x30, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff008073c88
_n51_wifi_core_code_fffffff008073c88:
// 0xfffffff008073c88: add x29, sp, #0xc0
add x29, sp, #0xc0
.globl _n51_wifi_core_code_fffffff008073c8c
_n51_wifi_core_code_fffffff008073c8c:
// 0xfffffff008073c8c: mov x25, x6
mov x25, x6
.globl _n51_wifi_core_code_fffffff008073c90
_n51_wifi_core_code_fffffff008073c90:
// 0xfffffff008073c90: mov x20, x5
mov x20, x5
.globl _n51_wifi_core_code_fffffff008073c94
_n51_wifi_core_code_fffffff008073c94:
// 0xfffffff008073c94: mov x24, x4
mov x24, x4
.globl _n51_wifi_core_code_fffffff008073c98
_n51_wifi_core_code_fffffff008073c98:
// 0xfffffff008073c98: mov x22, x3
mov x22, x3
.globl _n51_wifi_core_code_fffffff008073c9c
_n51_wifi_core_code_fffffff008073c9c:
// 0xfffffff008073c9c: mov x23, x2
mov x23, x2
.globl _n51_wifi_core_code_fffffff008073ca0
_n51_wifi_core_code_fffffff008073ca0:
// 0xfffffff008073ca0: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff008073ca4
_n51_wifi_core_code_fffffff008073ca4:
// 0xfffffff008073ca4: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008073ca8
_n51_wifi_core_code_fffffff008073ca8:
// 0xfffffff008073ca8: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008073cac
_n51_wifi_core_code_fffffff008073cac:
// 0xfffffff008073cac: nop 
nop 
.globl _n51_wifi_core_code_fffffff008073cb0
_n51_wifi_core_code_fffffff008073cb0:
// 0xfffffff008073cb0: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff008073cb4
_n51_wifi_core_code_fffffff008073cb4:
// 0xfffffff008073cb4: stur x8, [x29, #-0x48]
stur x8, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff008073cb8
_n51_wifi_core_code_fffffff008073cb8:
// 0xfffffff008073cb8: ldrh w26, [x2, #8]
ldrh w26, [x2, #8]
.globl _n51_wifi_core_code_fffffff008073cbc
_n51_wifi_core_code_fffffff008073cbc:
// 0xfffffff008073cbc: ldrb w8, [x1]
ldrb w8, [x1]
.globl _n51_wifi_core_code_fffffff008073cc0
_n51_wifi_core_code_fffffff008073cc0:
// 0xfffffff008073cc0: cmp w8, #0xff
cmp w8, #0xff
.globl _n51_wifi_core_code_fffffff008073cc4
_n51_wifi_core_code_fffffff008073cc4:
// 0xfffffff008073cc4: b.ne #0xfffffff008073cdc
b.ne _n51_wifi_core_code_fffffff008073cdc
.globl _n51_wifi_core_code_fffffff008073cc8
_n51_wifi_core_code_fffffff008073cc8:
// 0xfffffff008073cc8: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073ccc
_n51_wifi_core_code_fffffff008073ccc:
// 0xfffffff008073ccc: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008073cd0
_n51_wifi_core_code_fffffff008073cd0:
// 0xfffffff008073cd0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008073cd4
_n51_wifi_core_code_fffffff008073cd4:
// 0xfffffff008073cd4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008073cd8
_n51_wifi_core_code_fffffff008073cd8:
// 0xfffffff008073cd8: b.ge #0xfffffff00807463c
b.ge _n51_wifi_core_code_fffffff00807463c
.globl _n51_wifi_core_code_fffffff008073cdc
_n51_wifi_core_code_fffffff008073cdc:
// 0xfffffff008073cdc: ldr x0, [x21, #8]
ldr x0, [x21, #8]
.globl _n51_wifi_core_code_fffffff008073ce0
_n51_wifi_core_code_fffffff008073ce0:
// 0xfffffff008073ce0: cbz x0, #0xfffffff008073d44
cbz x0, _n51_wifi_core_code_fffffff008073d44
.globl _n51_wifi_core_code_fffffff008073ce4
_n51_wifi_core_code_fffffff008073ce4:
// 0xfffffff008073ce4: mov w1, #0x22
mov w1, #0x22
.globl _n51_wifi_core_code_fffffff008073ce8
_n51_wifi_core_code_fffffff008073ce8:
// 0xfffffff008073ce8: bl #0xfffffff0075a7da0
bl _strnlen
.globl _n51_wifi_core_code_fffffff008073cec
_n51_wifi_core_code_fffffff008073cec:
// 0xfffffff008073cec: cmp w0, #0x22
cmp w0, #0x22
.globl _n51_wifi_core_code_fffffff008073cf0
_n51_wifi_core_code_fffffff008073cf0:
// 0xfffffff008073cf0: b.lo #0xfffffff008073d3c
b.lo _n51_wifi_core_code_fffffff008073d3c
.globl _n51_wifi_core_code_fffffff008073cf4
_n51_wifi_core_code_fffffff008073cf4:
// 0xfffffff008073cf4: mov w9, #0x840f
mov w9, #0x840f
.globl _n51_wifi_core_code_fffffff008073cf8
_n51_wifi_core_code_fffffff008073cf8:
// 0xfffffff008073cf8: movk w9, #0xe3ff, lsl #16
movk w9, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008073cfc
_n51_wifi_core_code_fffffff008073cfc:
// 0xfffffff008073cfc: ldr x8, [x19, #0xe0]
ldr x8, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073d00
_n51_wifi_core_code_fffffff008073d00:
// 0xfffffff008073d00: ldr x10, [x8, #0x138]
ldr x10, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff008073d04
_n51_wifi_core_code_fffffff008073d04:
// 0xfffffff008073d04: ldr w10, [x10, #8]
ldr w10, [x10, #8]
.globl _n51_wifi_core_code_fffffff008073d08
_n51_wifi_core_code_fffffff008073d08:
// 0xfffffff008073d08: add w20, w9, #8
add w20, w9, #8
.globl _n51_wifi_core_code_fffffff008073d0c
_n51_wifi_core_code_fffffff008073d0c:
// 0xfffffff008073d0c: cmp w10, #1
cmp w10, #1
.globl _n51_wifi_core_code_fffffff008073d10
_n51_wifi_core_code_fffffff008073d10:
// 0xfffffff008073d10: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008073d14
_n51_wifi_core_code_fffffff008073d14:
// 0xfffffff008073d14: and x9, x0, #0xffffffff
and x9, x0, #0xffffffff
.globl _n51_wifi_core_code_fffffff008073d18
_n51_wifi_core_code_fffffff008073d18:
// 0xfffffff008073d18: str x9, [sp, #0x10]
str x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073d1c
_n51_wifi_core_code_fffffff008073d1c:
// 0xfffffff008073d1c: mov w9, #0x24d
mov w9, #0x24d
.globl _n51_wifi_core_code_fffffff008073d20
_n51_wifi_core_code_fffffff008073d20:
// 0xfffffff008073d20: adrp x10, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073d24
_n51_wifi_core_code_fffffff008073d24:
// 0xfffffff008073d24: add x10, x10, #0x13a
adrp x10, L_n51_commander_string_fffffff00725f13a@PAGE
add x10, x10, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073d28
_n51_wifi_core_code_fffffff008073d28:
// 0xfffffff008073d28: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff008073d2c
_n51_wifi_core_code_fffffff008073d2c:
// 0xfffffff008073d2c: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073d30
_n51_wifi_core_code_fffffff008073d30:
// 0xfffffff008073d30: add x1, x1, #0x147
adrp x1, L_n51_commander_string_fffffff00725f147@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f147@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073d34
_n51_wifi_core_code_fffffff008073d34:
// 0xfffffff008073d34: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008073d38
_n51_wifi_core_code_fffffff008073d38:
// 0xfffffff008073d38: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff008073d3c
_n51_wifi_core_code_fffffff008073d3c:
// 0xfffffff008073d3c: add w8, w0, #1
add w8, w0, #1
.globl _n51_wifi_core_code_fffffff008073d40
_n51_wifi_core_code_fffffff008073d40:
// 0xfffffff008073d40: add x26, x8, x26
add x26, x8, x26
.globl _n51_wifi_core_code_fffffff008073d44
_n51_wifi_core_code_fffffff008073d44:
// 0xfffffff008073d44: ldr w8, [x21, #0x10]
ldr w8, [x21, #0x10]
.globl _n51_wifi_core_code_fffffff008073d48
_n51_wifi_core_code_fffffff008073d48:
// 0xfffffff008073d48: tbnz w8, #1, #0xfffffff008073dd8
tbnz w8, #1, _n51_wifi_core_code_fffffff008073dd8
.globl _n51_wifi_core_code_fffffff008073d4c
_n51_wifi_core_code_fffffff008073d4c:
// 0xfffffff008073d4c: mov w9, #5
mov w9, #5
.globl _n51_wifi_core_code_fffffff008073d50
_n51_wifi_core_code_fffffff008073d50:
// 0xfffffff008073d50: bics wzr, w9, w8
bics wzr, w9, w8
.globl _n51_wifi_core_code_fffffff008073d54
_n51_wifi_core_code_fffffff008073d54:
// 0xfffffff008073d54: b.ne #0xfffffff008073e60
b.ne _n51_wifi_core_code_fffffff008073e60
.globl _n51_wifi_core_code_fffffff008073d58
_n51_wifi_core_code_fffffff008073d58:
// 0xfffffff008073d58: ldrh w9, [x23, #8]
ldrh w9, [x23, #8]
.globl _n51_wifi_core_code_fffffff008073d5c
_n51_wifi_core_code_fffffff008073d5c:
// 0xfffffff008073d5c: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff008073d60
_n51_wifi_core_code_fffffff008073d60:
// 0xfffffff008073d60: cbz w9, #0xfffffff008073f68
cbz w9, _n51_wifi_core_code_fffffff008073f68
.globl _n51_wifi_core_code_fffffff008073d64
_n51_wifi_core_code_fffffff008073d64:
// 0xfffffff008073d64: cbz x8, #0xfffffff008073f6c
cbz x8, _n51_wifi_core_code_fffffff008073f6c
.globl _n51_wifi_core_code_fffffff008073d68
_n51_wifi_core_code_fffffff008073d68:
// 0xfffffff008073d68: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008073d6c
_n51_wifi_core_code_fffffff008073d6c:
// 0xfffffff008073d6c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073d70
_n51_wifi_core_code_fffffff008073d70:
// 0xfffffff008073d70: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff008073d74
_n51_wifi_core_code_fffffff008073d74:
// 0xfffffff008073d74: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073d78
_n51_wifi_core_code_fffffff008073d78:
// 0xfffffff008073d78: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff008073d7c
_n51_wifi_core_code_fffffff008073d7c:
// 0xfffffff008073d7c: cmp x26, x8
cmp x26, x8
.globl _n51_wifi_core_code_fffffff008073d80
_n51_wifi_core_code_fffffff008073d80:
// 0xfffffff008073d80: b.ls #0xfffffff008073fa8
b.ls _n51_wifi_core_code_fffffff008073fa8
.globl _n51_wifi_core_code_fffffff008073d84
_n51_wifi_core_code_fffffff008073d84:
// 0xfffffff008073d84: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008073d88
_n51_wifi_core_code_fffffff008073d88:
// 0xfffffff008073d88: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008073d8c
_n51_wifi_core_code_fffffff008073d8c:
// 0xfffffff008073d8c: ldr x21, [x19, #0xe0]
ldr x21, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073d90
_n51_wifi_core_code_fffffff008073d90:
// 0xfffffff008073d90: ldr x9, [x21, #0x138]
ldr x9, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008073d94
_n51_wifi_core_code_fffffff008073d94:
// 0xfffffff008073d94: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008073d98
_n51_wifi_core_code_fffffff008073d98:
// 0xfffffff008073d98: sub w20, w8, #2
sub w20, w8, #2
.globl _n51_wifi_core_code_fffffff008073d9c
_n51_wifi_core_code_fffffff008073d9c:
// 0xfffffff008073d9c: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008073da0
_n51_wifi_core_code_fffffff008073da0:
// 0xfffffff008073da0: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008073da4
_n51_wifi_core_code_fffffff008073da4:
// 0xfffffff008073da4: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008073da8
_n51_wifi_core_code_fffffff008073da8:
// 0xfffffff008073da8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073dac
_n51_wifi_core_code_fffffff008073dac:
// 0xfffffff008073dac: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff008073db0
_n51_wifi_core_code_fffffff008073db0:
// 0xfffffff008073db0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073db4
_n51_wifi_core_code_fffffff008073db4:
// 0xfffffff008073db4: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff008073db8
_n51_wifi_core_code_fffffff008073db8:
// 0xfffffff008073db8: stp x8, x26, [sp, #0x10]
stp x8, x26, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073dbc
_n51_wifi_core_code_fffffff008073dbc:
// 0xfffffff008073dbc: mov w8, #0x278
mov w8, #0x278
.globl _n51_wifi_core_code_fffffff008073dc0
_n51_wifi_core_code_fffffff008073dc0:
// 0xfffffff008073dc0: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073dc4
_n51_wifi_core_code_fffffff008073dc4:
// 0xfffffff008073dc4: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073dc8
_n51_wifi_core_code_fffffff008073dc8:
// 0xfffffff008073dc8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073dcc
_n51_wifi_core_code_fffffff008073dcc:
// 0xfffffff008073dcc: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073dd0
_n51_wifi_core_code_fffffff008073dd0:
// 0xfffffff008073dd0: add x1, x1, #0x2ee
adrp x1, L_n51_commander_string_fffffff00725f2ee@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f2ee@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073dd4
_n51_wifi_core_code_fffffff008073dd4:
// 0xfffffff008073dd4: b #0xfffffff008073e58
b _n51_wifi_core_code_fffffff008073e58
.globl _n51_wifi_core_code_fffffff008073dd8
_n51_wifi_core_code_fffffff008073dd8:
// 0xfffffff008073dd8: ldrh w9, [x23, #8]
ldrh w9, [x23, #8]
.globl _n51_wifi_core_code_fffffff008073ddc
_n51_wifi_core_code_fffffff008073ddc:
// 0xfffffff008073ddc: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff008073de0
_n51_wifi_core_code_fffffff008073de0:
// 0xfffffff008073de0: cbz w9, #0xfffffff008073ea0
cbz w9, _n51_wifi_core_code_fffffff008073ea0
.globl _n51_wifi_core_code_fffffff008073de4
_n51_wifi_core_code_fffffff008073de4:
// 0xfffffff008073de4: cbz x8, #0xfffffff008073ea4
cbz x8, _n51_wifi_core_code_fffffff008073ea4
.globl _n51_wifi_core_code_fffffff008073de8
_n51_wifi_core_code_fffffff008073de8:
// 0xfffffff008073de8: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008073dec
_n51_wifi_core_code_fffffff008073dec:
// 0xfffffff008073dec: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073df0
_n51_wifi_core_code_fffffff008073df0:
// 0xfffffff008073df0: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff008073df4
_n51_wifi_core_code_fffffff008073df4:
// 0xfffffff008073df4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073df8
_n51_wifi_core_code_fffffff008073df8:
// 0xfffffff008073df8: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff008073dfc
_n51_wifi_core_code_fffffff008073dfc:
// 0xfffffff008073dfc: cmp x26, x8
cmp x26, x8
.globl _n51_wifi_core_code_fffffff008073e00
_n51_wifi_core_code_fffffff008073e00:
// 0xfffffff008073e00: b.ls #0xfffffff008073ee0
b.ls _n51_wifi_core_code_fffffff008073ee0
.globl _n51_wifi_core_code_fffffff008073e04
_n51_wifi_core_code_fffffff008073e04:
// 0xfffffff008073e04: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008073e08
_n51_wifi_core_code_fffffff008073e08:
// 0xfffffff008073e08: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008073e0c
_n51_wifi_core_code_fffffff008073e0c:
// 0xfffffff008073e0c: ldr x21, [x19, #0xe0]
ldr x21, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073e10
_n51_wifi_core_code_fffffff008073e10:
// 0xfffffff008073e10: ldr x9, [x21, #0x138]
ldr x9, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008073e14
_n51_wifi_core_code_fffffff008073e14:
// 0xfffffff008073e14: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008073e18
_n51_wifi_core_code_fffffff008073e18:
// 0xfffffff008073e18: sub w20, w8, #3
sub w20, w8, #3
.globl _n51_wifi_core_code_fffffff008073e1c
_n51_wifi_core_code_fffffff008073e1c:
// 0xfffffff008073e1c: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008073e20
_n51_wifi_core_code_fffffff008073e20:
// 0xfffffff008073e20: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008073e24
_n51_wifi_core_code_fffffff008073e24:
// 0xfffffff008073e24: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008073e28
_n51_wifi_core_code_fffffff008073e28:
// 0xfffffff008073e28: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073e2c
_n51_wifi_core_code_fffffff008073e2c:
// 0xfffffff008073e2c: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff008073e30
_n51_wifi_core_code_fffffff008073e30:
// 0xfffffff008073e30: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073e34
_n51_wifi_core_code_fffffff008073e34:
// 0xfffffff008073e34: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff008073e38
_n51_wifi_core_code_fffffff008073e38:
// 0xfffffff008073e38: ldrh w9, [x23, #8]
ldrh w9, [x23, #8]
.globl _n51_wifi_core_code_fffffff008073e3c
_n51_wifi_core_code_fffffff008073e3c:
// 0xfffffff008073e3c: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073e40
_n51_wifi_core_code_fffffff008073e40:
// 0xfffffff008073e40: mov w8, #0x25c
mov w8, #0x25c
.globl _n51_wifi_core_code_fffffff008073e44
_n51_wifi_core_code_fffffff008073e44:
// 0xfffffff008073e44: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073e48
_n51_wifi_core_code_fffffff008073e48:
// 0xfffffff008073e48: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073e4c
_n51_wifi_core_code_fffffff008073e4c:
// 0xfffffff008073e4c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073e50
_n51_wifi_core_code_fffffff008073e50:
// 0xfffffff008073e50: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073e54
_n51_wifi_core_code_fffffff008073e54:
// 0xfffffff008073e54: add x1, x1, #0x1a4
adrp x1, L_n51_commander_string_fffffff00725f1a4@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f1a4@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073e58
_n51_wifi_core_code_fffffff008073e58:
// 0xfffffff008073e58: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008073e5c
_n51_wifi_core_code_fffffff008073e5c:
// 0xfffffff008073e5c: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff008073e60
_n51_wifi_core_code_fffffff008073e60:
// 0xfffffff008073e60: tbnz w8, #0, #0xfffffff0080741a4
tbnz w8, #0, _n51_wifi_core_code_fffffff0080741a4
.globl _n51_wifi_core_code_fffffff008073e64
_n51_wifi_core_code_fffffff008073e64:
// 0xfffffff008073e64: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008073e68
_n51_wifi_core_code_fffffff008073e68:
// 0xfffffff008073e68: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008073e6c
_n51_wifi_core_code_fffffff008073e6c:
// 0xfffffff008073e6c: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073e70
_n51_wifi_core_code_fffffff008073e70:
// 0xfffffff008073e70: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008073e74
_n51_wifi_core_code_fffffff008073e74:
// 0xfffffff008073e74: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008073e78
_n51_wifi_core_code_fffffff008073e78:
// 0xfffffff008073e78: add w20, w8, #5
add w20, w8, #5
.globl _n51_wifi_core_code_fffffff008073e7c
_n51_wifi_core_code_fffffff008073e7c:
// 0xfffffff008073e7c: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008073e80
_n51_wifi_core_code_fffffff008073e80:
// 0xfffffff008073e80: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008073e84
_n51_wifi_core_code_fffffff008073e84:
// 0xfffffff008073e84: mov w8, #0x291
mov w8, #0x291
.globl _n51_wifi_core_code_fffffff008073e88
_n51_wifi_core_code_fffffff008073e88:
// 0xfffffff008073e88: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073e8c
_n51_wifi_core_code_fffffff008073e8c:
// 0xfffffff008073e8c: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073e90
_n51_wifi_core_code_fffffff008073e90:
// 0xfffffff008073e90: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073e94
_n51_wifi_core_code_fffffff008073e94:
// 0xfffffff008073e94: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073e98
_n51_wifi_core_code_fffffff008073e98:
// 0xfffffff008073e98: add x1, x1, #0x43e
adrp x1, L_n51_commander_string_fffffff00725f43e@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f43e@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073e9c
_n51_wifi_core_code_fffffff008073e9c:
// 0xfffffff008073e9c: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff008073ea0
_n51_wifi_core_code_fffffff008073ea0:
// 0xfffffff008073ea0: cbz x8, #0xfffffff008073de8
cbz x8, _n51_wifi_core_code_fffffff008073de8
.globl _n51_wifi_core_code_fffffff008073ea4
_n51_wifi_core_code_fffffff008073ea4:
// 0xfffffff008073ea4: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008073ea8
_n51_wifi_core_code_fffffff008073ea8:
// 0xfffffff008073ea8: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008073eac
_n51_wifi_core_code_fffffff008073eac:
// 0xfffffff008073eac: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073eb0
_n51_wifi_core_code_fffffff008073eb0:
// 0xfffffff008073eb0: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008073eb4
_n51_wifi_core_code_fffffff008073eb4:
// 0xfffffff008073eb4: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008073eb8
_n51_wifi_core_code_fffffff008073eb8:
// 0xfffffff008073eb8: sub w20, w8, #5
sub w20, w8, #5
.globl _n51_wifi_core_code_fffffff008073ebc
_n51_wifi_core_code_fffffff008073ebc:
// 0xfffffff008073ebc: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008073ec0
_n51_wifi_core_code_fffffff008073ec0:
// 0xfffffff008073ec0: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008073ec4
_n51_wifi_core_code_fffffff008073ec4:
// 0xfffffff008073ec4: mov w8, #0x257
mov w8, #0x257
.globl _n51_wifi_core_code_fffffff008073ec8
_n51_wifi_core_code_fffffff008073ec8:
// 0xfffffff008073ec8: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073ecc
_n51_wifi_core_code_fffffff008073ecc:
// 0xfffffff008073ecc: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073ed0
_n51_wifi_core_code_fffffff008073ed0:
// 0xfffffff008073ed0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073ed4
_n51_wifi_core_code_fffffff008073ed4:
// 0xfffffff008073ed4: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073ed8
_n51_wifi_core_code_fffffff008073ed8:
// 0xfffffff008073ed8: add x1, x1, #0x17b
adrp x1, L_n51_commander_string_fffffff00725f17b@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f17b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073edc
_n51_wifi_core_code_fffffff008073edc:
// 0xfffffff008073edc: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff008073ee0
_n51_wifi_core_code_fffffff008073ee0:
// 0xfffffff008073ee0: cbz x22, #0xfffffff0080741a4
cbz x22, _n51_wifi_core_code_fffffff0080741a4
.globl _n51_wifi_core_code_fffffff008073ee4
_n51_wifi_core_code_fffffff008073ee4:
// 0xfffffff008073ee4: ldrh w26, [x22, #8]
ldrh w26, [x22, #8]
.globl _n51_wifi_core_code_fffffff008073ee8
_n51_wifi_core_code_fffffff008073ee8:
// 0xfffffff008073ee8: cbz x26, #0xfffffff008074030
cbz x26, _n51_wifi_core_code_fffffff008074030
.globl _n51_wifi_core_code_fffffff008073eec
_n51_wifi_core_code_fffffff008073eec:
// 0xfffffff008073eec: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008073ef0
_n51_wifi_core_code_fffffff008073ef0:
// 0xfffffff008073ef0: cbz x8, #0xfffffff008074030
cbz x8, _n51_wifi_core_code_fffffff008074030
.globl _n51_wifi_core_code_fffffff008073ef4
_n51_wifi_core_code_fffffff008073ef4:
// 0xfffffff008073ef4: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008073ef8
_n51_wifi_core_code_fffffff008073ef8:
// 0xfffffff008073ef8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073efc
_n51_wifi_core_code_fffffff008073efc:
// 0xfffffff008073efc: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff008073f00
_n51_wifi_core_code_fffffff008073f00:
// 0xfffffff008073f00: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073f04
_n51_wifi_core_code_fffffff008073f04:
// 0xfffffff008073f04: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff008073f08
_n51_wifi_core_code_fffffff008073f08:
// 0xfffffff008073f08: cmp x8, x26
cmp x8, x26
.globl _n51_wifi_core_code_fffffff008073f0c
_n51_wifi_core_code_fffffff008073f0c:
// 0xfffffff008073f0c: b.hs #0xfffffff0080740dc
b.hs _n51_wifi_core_code_fffffff0080740dc
.globl _n51_wifi_core_code_fffffff008073f10
_n51_wifi_core_code_fffffff008073f10:
// 0xfffffff008073f10: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008073f14
_n51_wifi_core_code_fffffff008073f14:
// 0xfffffff008073f14: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008073f18
_n51_wifi_core_code_fffffff008073f18:
// 0xfffffff008073f18: ldr x21, [x19, #0xe0]
ldr x21, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073f1c
_n51_wifi_core_code_fffffff008073f1c:
// 0xfffffff008073f1c: ldr x9, [x21, #0x138]
ldr x9, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008073f20
_n51_wifi_core_code_fffffff008073f20:
// 0xfffffff008073f20: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008073f24
_n51_wifi_core_code_fffffff008073f24:
// 0xfffffff008073f24: add w20, w8, #1
add w20, w8, #1
.globl _n51_wifi_core_code_fffffff008073f28
_n51_wifi_core_code_fffffff008073f28:
// 0xfffffff008073f28: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008073f2c
_n51_wifi_core_code_fffffff008073f2c:
// 0xfffffff008073f2c: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008073f30
_n51_wifi_core_code_fffffff008073f30:
// 0xfffffff008073f30: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008073f34
_n51_wifi_core_code_fffffff008073f34:
// 0xfffffff008073f34: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073f38
_n51_wifi_core_code_fffffff008073f38:
// 0xfffffff008073f38: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff008073f3c
_n51_wifi_core_code_fffffff008073f3c:
// 0xfffffff008073f3c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073f40
_n51_wifi_core_code_fffffff008073f40:
// 0xfffffff008073f40: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff008073f44
_n51_wifi_core_code_fffffff008073f44:
// 0xfffffff008073f44: ldrh w9, [x22, #8]
ldrh w9, [x22, #8]
.globl _n51_wifi_core_code_fffffff008073f48
_n51_wifi_core_code_fffffff008073f48:
// 0xfffffff008073f48: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008073f4c
_n51_wifi_core_code_fffffff008073f4c:
// 0xfffffff008073f4c: mov w8, #0x267
mov w8, #0x267
.globl _n51_wifi_core_code_fffffff008073f50
_n51_wifi_core_code_fffffff008073f50:
// 0xfffffff008073f50: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073f54
_n51_wifi_core_code_fffffff008073f54:
// 0xfffffff008073f54: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073f58
_n51_wifi_core_code_fffffff008073f58:
// 0xfffffff008073f58: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073f5c
_n51_wifi_core_code_fffffff008073f5c:
// 0xfffffff008073f5c: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073f60
_n51_wifi_core_code_fffffff008073f60:
// 0xfffffff008073f60: add x1, x1, #0x223
adrp x1, L_n51_commander_string_fffffff00725f223@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f223@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073f64
_n51_wifi_core_code_fffffff008073f64:
// 0xfffffff008073f64: b #0xfffffff008073e58
b _n51_wifi_core_code_fffffff008073e58
.globl _n51_wifi_core_code_fffffff008073f68
_n51_wifi_core_code_fffffff008073f68:
// 0xfffffff008073f68: cbz x8, #0xfffffff008073fa8
cbz x8, _n51_wifi_core_code_fffffff008073fa8
.globl _n51_wifi_core_code_fffffff008073f6c
_n51_wifi_core_code_fffffff008073f6c:
// 0xfffffff008073f6c: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008073f70
_n51_wifi_core_code_fffffff008073f70:
// 0xfffffff008073f70: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008073f74
_n51_wifi_core_code_fffffff008073f74:
// 0xfffffff008073f74: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073f78
_n51_wifi_core_code_fffffff008073f78:
// 0xfffffff008073f78: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008073f7c
_n51_wifi_core_code_fffffff008073f7c:
// 0xfffffff008073f7c: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008073f80
_n51_wifi_core_code_fffffff008073f80:
// 0xfffffff008073f80: sub w20, w8, #4
sub w20, w8, #4
.globl _n51_wifi_core_code_fffffff008073f84
_n51_wifi_core_code_fffffff008073f84:
// 0xfffffff008073f84: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008073f88
_n51_wifi_core_code_fffffff008073f88:
// 0xfffffff008073f88: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008073f8c
_n51_wifi_core_code_fffffff008073f8c:
// 0xfffffff008073f8c: mov w8, #0x273
mov w8, #0x273
.globl _n51_wifi_core_code_fffffff008073f90
_n51_wifi_core_code_fffffff008073f90:
// 0xfffffff008073f90: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073f94
_n51_wifi_core_code_fffffff008073f94:
// 0xfffffff008073f94: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073f98
_n51_wifi_core_code_fffffff008073f98:
// 0xfffffff008073f98: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008073f9c
_n51_wifi_core_code_fffffff008073f9c:
// 0xfffffff008073f9c: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008073fa0
_n51_wifi_core_code_fffffff008073fa0:
// 0xfffffff008073fa0: add x1, x1, #0x2c5
adrp x1, L_n51_commander_string_fffffff00725f2c5@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f2c5@PAGEOFF
.globl _n51_wifi_core_code_fffffff008073fa4
_n51_wifi_core_code_fffffff008073fa4:
// 0xfffffff008073fa4: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff008073fa8
_n51_wifi_core_code_fffffff008073fa8:
// 0xfffffff008073fa8: cbz x22, #0xfffffff0080740a4
cbz x22, _n51_wifi_core_code_fffffff0080740a4
.globl _n51_wifi_core_code_fffffff008073fac
_n51_wifi_core_code_fffffff008073fac:
// 0xfffffff008073fac: ldrh w26, [x22, #8]
ldrh w26, [x22, #8]
.globl _n51_wifi_core_code_fffffff008073fb0
_n51_wifi_core_code_fffffff008073fb0:
// 0xfffffff008073fb0: cbz x26, #0xfffffff00807406c
cbz x26, _n51_wifi_core_code_fffffff00807406c
.globl _n51_wifi_core_code_fffffff008073fb4
_n51_wifi_core_code_fffffff008073fb4:
// 0xfffffff008073fb4: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008073fb8
_n51_wifi_core_code_fffffff008073fb8:
// 0xfffffff008073fb8: cbz x8, #0xfffffff00807406c
cbz x8, _n51_wifi_core_code_fffffff00807406c
.globl _n51_wifi_core_code_fffffff008073fbc
_n51_wifi_core_code_fffffff008073fbc:
// 0xfffffff008073fbc: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008073fc0
_n51_wifi_core_code_fffffff008073fc0:
// 0xfffffff008073fc0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008073fc4
_n51_wifi_core_code_fffffff008073fc4:
// 0xfffffff008073fc4: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff008073fc8
_n51_wifi_core_code_fffffff008073fc8:
// 0xfffffff008073fc8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008073fcc
_n51_wifi_core_code_fffffff008073fcc:
// 0xfffffff008073fcc: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff008073fd0
_n51_wifi_core_code_fffffff008073fd0:
// 0xfffffff008073fd0: cmp x8, x26
cmp x8, x26
.globl _n51_wifi_core_code_fffffff008073fd4
_n51_wifi_core_code_fffffff008073fd4:
// 0xfffffff008073fd4: b.hs #0xfffffff008074140
b.hs _n51_wifi_core_code_fffffff008074140
.globl _n51_wifi_core_code_fffffff008073fd8
_n51_wifi_core_code_fffffff008073fd8:
// 0xfffffff008073fd8: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008073fdc
_n51_wifi_core_code_fffffff008073fdc:
// 0xfffffff008073fdc: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008073fe0
_n51_wifi_core_code_fffffff008073fe0:
// 0xfffffff008073fe0: ldr x21, [x19, #0xe0]
ldr x21, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008073fe4
_n51_wifi_core_code_fffffff008073fe4:
// 0xfffffff008073fe4: ldr x9, [x21, #0x138]
ldr x9, [x21, #0x138]
.globl _n51_wifi_core_code_fffffff008073fe8
_n51_wifi_core_code_fffffff008073fe8:
// 0xfffffff008073fe8: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008073fec
_n51_wifi_core_code_fffffff008073fec:
// 0xfffffff008073fec: add w20, w8, #2
add w20, w8, #2
.globl _n51_wifi_core_code_fffffff008073ff0
_n51_wifi_core_code_fffffff008073ff0:
// 0xfffffff008073ff0: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008073ff4
_n51_wifi_core_code_fffffff008073ff4:
// 0xfffffff008073ff4: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008073ff8
_n51_wifi_core_code_fffffff008073ff8:
// 0xfffffff008073ff8: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008073ffc
_n51_wifi_core_code_fffffff008073ffc:
// 0xfffffff008073ffc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008074000
_n51_wifi_core_code_fffffff008074000:
// 0xfffffff008074000: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff008074004
_n51_wifi_core_code_fffffff008074004:
// 0xfffffff008074004: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008074008
_n51_wifi_core_code_fffffff008074008:
// 0xfffffff008074008: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff00807400c
_n51_wifi_core_code_fffffff00807400c:
// 0xfffffff00807400c: ldrh w9, [x22, #8]
ldrh w9, [x22, #8]
.globl _n51_wifi_core_code_fffffff008074010
_n51_wifi_core_code_fffffff008074010:
// 0xfffffff008074010: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008074014
_n51_wifi_core_code_fffffff008074014:
// 0xfffffff008074014: mov w8, #0x288
mov w8, #0x288
.globl _n51_wifi_core_code_fffffff008074018
_n51_wifi_core_code_fffffff008074018:
// 0xfffffff008074018: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807401c
_n51_wifi_core_code_fffffff00807401c:
// 0xfffffff00807401c: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074020
_n51_wifi_core_code_fffffff008074020:
// 0xfffffff008074020: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008074024
_n51_wifi_core_code_fffffff008074024:
// 0xfffffff008074024: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074028
_n51_wifi_core_code_fffffff008074028:
// 0xfffffff008074028: add x1, x1, #0x39c
adrp x1, L_n51_commander_string_fffffff00725f39c@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f39c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807402c
_n51_wifi_core_code_fffffff00807402c:
// 0xfffffff00807402c: b #0xfffffff008073e58
b _n51_wifi_core_code_fffffff008073e58
.globl _n51_wifi_core_code_fffffff008074030
_n51_wifi_core_code_fffffff008074030:
// 0xfffffff008074030: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008074034
_n51_wifi_core_code_fffffff008074034:
// 0xfffffff008074034: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008074038
_n51_wifi_core_code_fffffff008074038:
// 0xfffffff008074038: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff00807403c
_n51_wifi_core_code_fffffff00807403c:
// 0xfffffff00807403c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074040
_n51_wifi_core_code_fffffff008074040:
// 0xfffffff008074040: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008074044
_n51_wifi_core_code_fffffff008074044:
// 0xfffffff008074044: sub w20, w8, #1
sub w20, w8, #1
.globl _n51_wifi_core_code_fffffff008074048
_n51_wifi_core_code_fffffff008074048:
// 0xfffffff008074048: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00807404c
_n51_wifi_core_code_fffffff00807404c:
// 0xfffffff00807404c: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008074050
_n51_wifi_core_code_fffffff008074050:
// 0xfffffff008074050: mov w8, #0x262
mov w8, #0x262
.globl _n51_wifi_core_code_fffffff008074054
_n51_wifi_core_code_fffffff008074054:
// 0xfffffff008074054: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074058
_n51_wifi_core_code_fffffff008074058:
// 0xfffffff008074058: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807405c
_n51_wifi_core_code_fffffff00807405c:
// 0xfffffff00807405c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008074060
_n51_wifi_core_code_fffffff008074060:
// 0xfffffff008074060: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074064
_n51_wifi_core_code_fffffff008074064:
// 0xfffffff008074064: add x1, x1, #0x1fa
adrp x1, L_n51_commander_string_fffffff00725f1fa@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f1fa@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074068
_n51_wifi_core_code_fffffff008074068:
// 0xfffffff008074068: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff00807406c
_n51_wifi_core_code_fffffff00807406c:
// 0xfffffff00807406c: mov w20, #0x840f
mov w20, #0x840f
.globl _n51_wifi_core_code_fffffff008074070
_n51_wifi_core_code_fffffff008074070:
// 0xfffffff008074070: movk w20, #0xe3ff, lsl #16
movk w20, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008074074
_n51_wifi_core_code_fffffff008074074:
// 0xfffffff008074074: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008074078
_n51_wifi_core_code_fffffff008074078:
// 0xfffffff008074078: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00807407c
_n51_wifi_core_code_fffffff00807407c:
// 0xfffffff00807407c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008074080
_n51_wifi_core_code_fffffff008074080:
// 0xfffffff008074080: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008074084
_n51_wifi_core_code_fffffff008074084:
// 0xfffffff008074084: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008074088
_n51_wifi_core_code_fffffff008074088:
// 0xfffffff008074088: mov w8, #0x283
mov w8, #0x283
.globl _n51_wifi_core_code_fffffff00807408c
_n51_wifi_core_code_fffffff00807408c:
// 0xfffffff00807408c: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074090
_n51_wifi_core_code_fffffff008074090:
// 0xfffffff008074090: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074094
_n51_wifi_core_code_fffffff008074094:
// 0xfffffff008074094: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008074098
_n51_wifi_core_code_fffffff008074098:
// 0xfffffff008074098: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807409c
_n51_wifi_core_code_fffffff00807409c:
// 0xfffffff00807409c: add x1, x1, #0x373
adrp x1, L_n51_commander_string_fffffff00725f373@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f373@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080740a0
_n51_wifi_core_code_fffffff0080740a0:
// 0xfffffff0080740a0: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff0080740a4
_n51_wifi_core_code_fffffff0080740a4:
// 0xfffffff0080740a4: mov w20, #0x840f
mov w20, #0x840f
.globl _n51_wifi_core_code_fffffff0080740a8
_n51_wifi_core_code_fffffff0080740a8:
// 0xfffffff0080740a8: movk w20, #0xe3ff, lsl #16
movk w20, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff0080740ac
_n51_wifi_core_code_fffffff0080740ac:
// 0xfffffff0080740ac: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080740b0
_n51_wifi_core_code_fffffff0080740b0:
// 0xfffffff0080740b0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080740b4
_n51_wifi_core_code_fffffff0080740b4:
// 0xfffffff0080740b4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080740b8
_n51_wifi_core_code_fffffff0080740b8:
// 0xfffffff0080740b8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080740bc
_n51_wifi_core_code_fffffff0080740bc:
// 0xfffffff0080740bc: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff0080740c0
_n51_wifi_core_code_fffffff0080740c0:
// 0xfffffff0080740c0: mov w8, #0x27e
mov w8, #0x27e
.globl _n51_wifi_core_code_fffffff0080740c4
_n51_wifi_core_code_fffffff0080740c4:
// 0xfffffff0080740c4: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080740c8
_n51_wifi_core_code_fffffff0080740c8:
// 0xfffffff0080740c8: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080740cc
_n51_wifi_core_code_fffffff0080740cc:
// 0xfffffff0080740cc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080740d0
_n51_wifi_core_code_fffffff0080740d0:
// 0xfffffff0080740d0: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080740d4
_n51_wifi_core_code_fffffff0080740d4:
// 0xfffffff0080740d4: add x1, x1, #0x346
adrp x1, L_n51_commander_string_fffffff00725f346@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f346@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080740d8
_n51_wifi_core_code_fffffff0080740d8:
// 0xfffffff0080740d8: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff0080740dc
_n51_wifi_core_code_fffffff0080740dc:
// 0xfffffff0080740dc: ldrh w8, [x24]
ldrh w8, [x24]
.globl _n51_wifi_core_code_fffffff0080740e0
_n51_wifi_core_code_fffffff0080740e0:
// 0xfffffff0080740e0: ldrh w9, [x24, #2]
ldrh w9, [x24, #2]
.globl _n51_wifi_core_code_fffffff0080740e4
_n51_wifi_core_code_fffffff0080740e4:
// 0xfffffff0080740e4: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff0080740e8
_n51_wifi_core_code_fffffff0080740e8:
// 0xfffffff0080740e8: b.hi #0xfffffff0080740f8
b.hi _n51_wifi_core_code_fffffff0080740f8
.globl _n51_wifi_core_code_fffffff0080740ec
_n51_wifi_core_code_fffffff0080740ec:
// 0xfffffff0080740ec: ldrh w10, [x22, #8]
ldrh w10, [x22, #8]
.globl _n51_wifi_core_code_fffffff0080740f0
_n51_wifi_core_code_fffffff0080740f0:
// 0xfffffff0080740f0: cmp w9, w10
cmp w9, w10
.globl _n51_wifi_core_code_fffffff0080740f4
_n51_wifi_core_code_fffffff0080740f4:
// 0xfffffff0080740f4: b.ls #0xfffffff0080741a4
b.ls _n51_wifi_core_code_fffffff0080741a4
.globl _n51_wifi_core_code_fffffff0080740f8
_n51_wifi_core_code_fffffff0080740f8:
// 0xfffffff0080740f8: mov w10, #0x840f
mov w10, #0x840f
.globl _n51_wifi_core_code_fffffff0080740fc
_n51_wifi_core_code_fffffff0080740fc:
// 0xfffffff0080740fc: movk w10, #0xe3ff, lsl #16
movk w10, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008074100
_n51_wifi_core_code_fffffff008074100:
// 0xfffffff008074100: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008074104
_n51_wifi_core_code_fffffff008074104:
// 0xfffffff008074104: ldr x11, [x0, #0x138]
ldr x11, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074108
_n51_wifi_core_code_fffffff008074108:
// 0xfffffff008074108: ldr w11, [x11, #8]
ldr w11, [x11, #8]
.globl _n51_wifi_core_code_fffffff00807410c
_n51_wifi_core_code_fffffff00807410c:
// 0xfffffff00807410c: add w20, w10, #3
add w20, w10, #3
.globl _n51_wifi_core_code_fffffff008074110
_n51_wifi_core_code_fffffff008074110:
// 0xfffffff008074110: cmp w11, #1
cmp w11, #1
.globl _n51_wifi_core_code_fffffff008074114
_n51_wifi_core_code_fffffff008074114:
// 0xfffffff008074114: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008074118
_n51_wifi_core_code_fffffff008074118:
// 0xfffffff008074118: ldrh w10, [x22, #8]
ldrh w10, [x22, #8]
.globl _n51_wifi_core_code_fffffff00807411c
_n51_wifi_core_code_fffffff00807411c:
// 0xfffffff00807411c: stp x10, x9, [sp, #0x18]
stp x10, x9, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff008074120
_n51_wifi_core_code_fffffff008074120:
// 0xfffffff008074120: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008074124
_n51_wifi_core_code_fffffff008074124:
// 0xfffffff008074124: mov w8, #0x26c
mov w8, #0x26c
.globl _n51_wifi_core_code_fffffff008074128
_n51_wifi_core_code_fffffff008074128:
// 0xfffffff008074128: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807412c
_n51_wifi_core_code_fffffff00807412c:
// 0xfffffff00807412c: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074130
_n51_wifi_core_code_fffffff008074130:
// 0xfffffff008074130: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008074134
_n51_wifi_core_code_fffffff008074134:
// 0xfffffff008074134: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074138
_n51_wifi_core_code_fffffff008074138:
// 0xfffffff008074138: add x1, x1, #0x279
adrp x1, L_n51_commander_string_fffffff00725f279@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f279@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807413c
_n51_wifi_core_code_fffffff00807413c:
// 0xfffffff00807413c: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff008074140
_n51_wifi_core_code_fffffff008074140:
// 0xfffffff008074140: ldrh w8, [x24]
ldrh w8, [x24]
.globl _n51_wifi_core_code_fffffff008074144
_n51_wifi_core_code_fffffff008074144:
// 0xfffffff008074144: ldrh w9, [x24, #2]
ldrh w9, [x24, #2]
.globl _n51_wifi_core_code_fffffff008074148
_n51_wifi_core_code_fffffff008074148:
// 0xfffffff008074148: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff00807414c
_n51_wifi_core_code_fffffff00807414c:
// 0xfffffff00807414c: b.hi #0xfffffff00807415c
b.hi _n51_wifi_core_code_fffffff00807415c
.globl _n51_wifi_core_code_fffffff008074150
_n51_wifi_core_code_fffffff008074150:
// 0xfffffff008074150: ldrh w10, [x22, #8]
ldrh w10, [x22, #8]
.globl _n51_wifi_core_code_fffffff008074154
_n51_wifi_core_code_fffffff008074154:
// 0xfffffff008074154: cmp w9, w10
cmp w9, w10
.globl _n51_wifi_core_code_fffffff008074158
_n51_wifi_core_code_fffffff008074158:
// 0xfffffff008074158: b.ls #0xfffffff0080741a4
b.ls _n51_wifi_core_code_fffffff0080741a4
.globl _n51_wifi_core_code_fffffff00807415c
_n51_wifi_core_code_fffffff00807415c:
// 0xfffffff00807415c: mov w10, #0x840f
mov w10, #0x840f
.globl _n51_wifi_core_code_fffffff008074160
_n51_wifi_core_code_fffffff008074160:
// 0xfffffff008074160: movk w10, #0xe3ff, lsl #16
movk w10, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008074164
_n51_wifi_core_code_fffffff008074164:
// 0xfffffff008074164: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008074168
_n51_wifi_core_code_fffffff008074168:
// 0xfffffff008074168: ldr x11, [x0, #0x138]
ldr x11, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00807416c
_n51_wifi_core_code_fffffff00807416c:
// 0xfffffff00807416c: ldr w11, [x11, #8]
ldr w11, [x11, #8]
.globl _n51_wifi_core_code_fffffff008074170
_n51_wifi_core_code_fffffff008074170:
// 0xfffffff008074170: add w20, w10, #4
add w20, w10, #4
.globl _n51_wifi_core_code_fffffff008074174
_n51_wifi_core_code_fffffff008074174:
// 0xfffffff008074174: cmp w11, #1
cmp w11, #1
.globl _n51_wifi_core_code_fffffff008074178
_n51_wifi_core_code_fffffff008074178:
// 0xfffffff008074178: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff00807417c
_n51_wifi_core_code_fffffff00807417c:
// 0xfffffff00807417c: ldrh w10, [x22, #8]
ldrh w10, [x22, #8]
.globl _n51_wifi_core_code_fffffff008074180
_n51_wifi_core_code_fffffff008074180:
// 0xfffffff008074180: stp x10, x9, [sp, #0x18]
stp x10, x9, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff008074184
_n51_wifi_core_code_fffffff008074184:
// 0xfffffff008074184: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008074188
_n51_wifi_core_code_fffffff008074188:
// 0xfffffff008074188: mov w8, #0x28d
mov w8, #0x28d
.globl _n51_wifi_core_code_fffffff00807418c
_n51_wifi_core_code_fffffff00807418c:
// 0xfffffff00807418c: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074190
_n51_wifi_core_code_fffffff008074190:
// 0xfffffff008074190: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074194
_n51_wifi_core_code_fffffff008074194:
// 0xfffffff008074194: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008074198
_n51_wifi_core_code_fffffff008074198:
// 0xfffffff008074198: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807419c
_n51_wifi_core_code_fffffff00807419c:
// 0xfffffff00807419c: add x1, x1, #0x3f2
adrp x1, L_n51_commander_string_fffffff00725f3f2@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f3f2@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080741a0
_n51_wifi_core_code_fffffff0080741a0:
// 0xfffffff0080741a0: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff0080741a4
_n51_wifi_core_code_fffffff0080741a4:
// 0xfffffff0080741a4: ldr w8, [x21, #4]
ldr w8, [x21, #4]
.globl _n51_wifi_core_code_fffffff0080741a8
_n51_wifi_core_code_fffffff0080741a8:
// 0xfffffff0080741a8: and w8, w8, #0xfffffffe
and w8, w8, #0xfffffffe
.globl _n51_wifi_core_code_fffffff0080741ac
_n51_wifi_core_code_fffffff0080741ac:
// 0xfffffff0080741ac: cmp w8, #0x106
cmp w8, #0x106
.globl _n51_wifi_core_code_fffffff0080741b0
_n51_wifi_core_code_fffffff0080741b0:
// 0xfffffff0080741b0: b.ne #0xfffffff008074208
b.ne _n51_wifi_core_code_fffffff008074208
.globl _n51_wifi_core_code_fffffff0080741b4
_n51_wifi_core_code_fffffff0080741b4:
// 0xfffffff0080741b4: ldr x8, [x21, #8]
ldr x8, [x21, #8]
.globl _n51_wifi_core_code_fffffff0080741b8
_n51_wifi_core_code_fffffff0080741b8:
// 0xfffffff0080741b8: cbnz x8, #0xfffffff008074208
cbnz x8, _n51_wifi_core_code_fffffff008074208
.globl _n51_wifi_core_code_fffffff0080741bc
_n51_wifi_core_code_fffffff0080741bc:
// 0xfffffff0080741bc: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff0080741c0
_n51_wifi_core_code_fffffff0080741c0:
// 0xfffffff0080741c0: cbnz x8, #0xfffffff008074208
cbnz x8, _n51_wifi_core_code_fffffff008074208
.globl _n51_wifi_core_code_fffffff0080741c4
_n51_wifi_core_code_fffffff0080741c4:
// 0xfffffff0080741c4: ldrh w8, [x23, #8]
ldrh w8, [x23, #8]
.globl _n51_wifi_core_code_fffffff0080741c8
_n51_wifi_core_code_fffffff0080741c8:
// 0xfffffff0080741c8: cbnz w8, #0xfffffff008074208
cbnz w8, _n51_wifi_core_code_fffffff008074208
.globl _n51_wifi_core_code_fffffff0080741cc
_n51_wifi_core_code_fffffff0080741cc:
// 0xfffffff0080741cc: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff0080741d0
_n51_wifi_core_code_fffffff0080741d0:
// 0xfffffff0080741d0: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff0080741d4
_n51_wifi_core_code_fffffff0080741d4:
// 0xfffffff0080741d4: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080741d8
_n51_wifi_core_code_fffffff0080741d8:
// 0xfffffff0080741d8: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080741dc
_n51_wifi_core_code_fffffff0080741dc:
// 0xfffffff0080741dc: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff0080741e0
_n51_wifi_core_code_fffffff0080741e0:
// 0xfffffff0080741e0: add w20, w8, #6
add w20, w8, #6
.globl _n51_wifi_core_code_fffffff0080741e4
_n51_wifi_core_code_fffffff0080741e4:
// 0xfffffff0080741e4: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff0080741e8
_n51_wifi_core_code_fffffff0080741e8:
// 0xfffffff0080741e8: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff0080741ec
_n51_wifi_core_code_fffffff0080741ec:
// 0xfffffff0080741ec: mov w8, #0x297
mov w8, #0x297
.globl _n51_wifi_core_code_fffffff0080741f0
_n51_wifi_core_code_fffffff0080741f0:
// 0xfffffff0080741f0: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080741f4
_n51_wifi_core_code_fffffff0080741f4:
// 0xfffffff0080741f4: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080741f8
_n51_wifi_core_code_fffffff0080741f8:
// 0xfffffff0080741f8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080741fc
_n51_wifi_core_code_fffffff0080741fc:
// 0xfffffff0080741fc: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074200
_n51_wifi_core_code_fffffff008074200:
// 0xfffffff008074200: add x1, x1, #0x46d
adrp x1, L_n51_commander_string_fffffff00725f46d@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f46d@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074204
_n51_wifi_core_code_fffffff008074204:
// 0xfffffff008074204: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff008074208
_n51_wifi_core_code_fffffff008074208:
// 0xfffffff008074208: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff00807420c
_n51_wifi_core_code_fffffff00807420c:
// 0xfffffff00807420c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008074210
_n51_wifi_core_code_fffffff008074210:
// 0xfffffff008074210: ldr x8, [x8, #0x90]
ldr x8, [x8, #152]
.globl _n51_wifi_core_code_fffffff008074214
_n51_wifi_core_code_fffffff008074214:
// 0xfffffff008074214: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008074218
_n51_wifi_core_code_fffffff008074218:
// 0xfffffff008074218: tbz w0, #0, #0xfffffff008074264
tbz w0, #0, _n51_wifi_core_code_fffffff008074264
.globl _n51_wifi_core_code_fffffff00807421c
_n51_wifi_core_code_fffffff00807421c:
// 0xfffffff00807421c: ldr w8, [x21, #0x10]
ldr w8, [x21, #0x10]
.globl _n51_wifi_core_code_fffffff008074220
_n51_wifi_core_code_fffffff008074220:
// 0xfffffff008074220: tbnz w8, #2, #0xfffffff0080742b8
tbnz w8, #2, _n51_wifi_core_code_fffffff0080742b8
.globl _n51_wifi_core_code_fffffff008074224
_n51_wifi_core_code_fffffff008074224:
// 0xfffffff008074224: tbnz w8, #3, #0xfffffff008074308
tbnz w8, #3, _n51_wifi_core_code_fffffff008074308
.globl _n51_wifi_core_code_fffffff008074228
_n51_wifi_core_code_fffffff008074228:
// 0xfffffff008074228: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff00807422c
_n51_wifi_core_code_fffffff00807422c:
// 0xfffffff00807422c: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008074230
_n51_wifi_core_code_fffffff008074230:
// 0xfffffff008074230: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008074234
_n51_wifi_core_code_fffffff008074234:
// 0xfffffff008074234: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074238
_n51_wifi_core_code_fffffff008074238:
// 0xfffffff008074238: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00807423c
_n51_wifi_core_code_fffffff00807423c:
// 0xfffffff00807423c: add w20, w8, #5
add w20, w8, #5
.globl _n51_wifi_core_code_fffffff008074240
_n51_wifi_core_code_fffffff008074240:
// 0xfffffff008074240: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff008074244
_n51_wifi_core_code_fffffff008074244:
// 0xfffffff008074244: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008074248
_n51_wifi_core_code_fffffff008074248:
// 0xfffffff008074248: mov w8, #0x2ad
mov w8, #0x2ad
.globl _n51_wifi_core_code_fffffff00807424c
_n51_wifi_core_code_fffffff00807424c:
// 0xfffffff00807424c: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074250
_n51_wifi_core_code_fffffff008074250:
// 0xfffffff008074250: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074254
_n51_wifi_core_code_fffffff008074254:
// 0xfffffff008074254: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008074258
_n51_wifi_core_code_fffffff008074258:
// 0xfffffff008074258: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807425c
_n51_wifi_core_code_fffffff00807425c:
// 0xfffffff00807425c: add x1, x1, #0x552
adrp x1, L_n51_commander_string_fffffff00725f552@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f552@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074260
_n51_wifi_core_code_fffffff008074260:
// 0xfffffff008074260: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff008074264
_n51_wifi_core_code_fffffff008074264:
// 0xfffffff008074264: mov w20, #0x2cc
mov w20, #0x2cc
.globl _n51_wifi_core_code_fffffff008074268
_n51_wifi_core_code_fffffff008074268:
// 0xfffffff008074268: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00807426c
_n51_wifi_core_code_fffffff00807426c:
// 0xfffffff00807426c: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008074270
_n51_wifi_core_code_fffffff008074270:
// 0xfffffff008074270: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074274
_n51_wifi_core_code_fffffff008074274:
// 0xfffffff008074274: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008074278
_n51_wifi_core_code_fffffff008074278:
// 0xfffffff008074278: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00807427c
_n51_wifi_core_code_fffffff00807427c:
// 0xfffffff00807427c: b.ge #0xfffffff008074670
b.ge _n51_wifi_core_code_fffffff008074670
.globl _n51_wifi_core_code_fffffff008074280
_n51_wifi_core_code_fffffff008074280:
// 0xfffffff008074280: ldur x8, [x29, #-0x48]
ldur x8, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff008074284
_n51_wifi_core_code_fffffff008074284:
// 0xfffffff008074284: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff008074288
_n51_wifi_core_code_fffffff008074288:
// 0xfffffff008074288: nop 
nop 
.globl _n51_wifi_core_code_fffffff00807428c
_n51_wifi_core_code_fffffff00807428c:
// 0xfffffff00807428c: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff008074290
_n51_wifi_core_code_fffffff008074290:
// 0xfffffff008074290: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff008074294
_n51_wifi_core_code_fffffff008074294:
// 0xfffffff008074294: b.ne #0xfffffff008074690
b.ne _n51_wifi_core_code_fffffff008074690
.globl _n51_wifi_core_code_fffffff008074298
_n51_wifi_core_code_fffffff008074298:
// 0xfffffff008074298: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff00807429c
_n51_wifi_core_code_fffffff00807429c:
// 0xfffffff00807429c: ldp x29, x30, [sp, #0xc0]
ldp x29, x30, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff0080742a0
_n51_wifi_core_code_fffffff0080742a0:
// 0xfffffff0080742a0: ldp x20, x19, [sp, #0xb0]
ldp x20, x19, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff0080742a4
_n51_wifi_core_code_fffffff0080742a4:
// 0xfffffff0080742a4: ldp x22, x21, [sp, #0xa0]
ldp x22, x21, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff0080742a8
_n51_wifi_core_code_fffffff0080742a8:
// 0xfffffff0080742a8: ldp x24, x23, [sp, #0x90]
ldp x24, x23, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff0080742ac
_n51_wifi_core_code_fffffff0080742ac:
// 0xfffffff0080742ac: ldp x26, x25, [sp, #0x80]
ldp x26, x25, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff0080742b0
_n51_wifi_core_code_fffffff0080742b0:
// 0xfffffff0080742b0: add sp, sp, #0xd0
add sp, sp, #0xd0
.globl _n51_wifi_core_code_fffffff0080742b4
_n51_wifi_core_code_fffffff0080742b4:
// 0xfffffff0080742b4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080742b8
_n51_wifi_core_code_fffffff0080742b8:
// 0xfffffff0080742b8: ldr x0, [x19, #0xd0]
ldr x0, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff0080742bc
_n51_wifi_core_code_fffffff0080742bc:
// 0xfffffff0080742bc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080742c0
_n51_wifi_core_code_fffffff0080742c0:
// 0xfffffff0080742c0: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff0080742c4
_n51_wifi_core_code_fffffff0080742c4:
// 0xfffffff0080742c4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080742c8
_n51_wifi_core_code_fffffff0080742c8:
// 0xfffffff0080742c8: cbz w0, #0xfffffff008074318
cbz w0, _n51_wifi_core_code_fffffff008074318
.globl _n51_wifi_core_code_fffffff0080742cc
_n51_wifi_core_code_fffffff0080742cc:
// 0xfffffff0080742cc: mov w8, #0x2cc
mov w8, #0x2cc
.globl _n51_wifi_core_code_fffffff0080742d0
_n51_wifi_core_code_fffffff0080742d0:
// 0xfffffff0080742d0: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff0080742d4
_n51_wifi_core_code_fffffff0080742d4:
// 0xfffffff0080742d4: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080742d8
_n51_wifi_core_code_fffffff0080742d8:
// 0xfffffff0080742d8: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080742dc
_n51_wifi_core_code_fffffff0080742dc:
// 0xfffffff0080742dc: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff0080742e0
_n51_wifi_core_code_fffffff0080742e0:
// 0xfffffff0080742e0: add w20, w8, #0x16
add w20, w8, #0x16
.globl _n51_wifi_core_code_fffffff0080742e4
_n51_wifi_core_code_fffffff0080742e4:
// 0xfffffff0080742e4: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff0080742e8
_n51_wifi_core_code_fffffff0080742e8:
// 0xfffffff0080742e8: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff0080742ec
_n51_wifi_core_code_fffffff0080742ec:
// 0xfffffff0080742ec: mov w8, #0x2a4
mov w8, #0x2a4
.globl _n51_wifi_core_code_fffffff0080742f0
_n51_wifi_core_code_fffffff0080742f0:
// 0xfffffff0080742f0: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080742f4
_n51_wifi_core_code_fffffff0080742f4:
// 0xfffffff0080742f4: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080742f8
_n51_wifi_core_code_fffffff0080742f8:
// 0xfffffff0080742f8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080742fc
_n51_wifi_core_code_fffffff0080742fc:
// 0xfffffff0080742fc: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074300
_n51_wifi_core_code_fffffff008074300:
// 0xfffffff008074300: add x1, x1, #0x4cb
adrp x1, L_n51_commander_string_fffffff00725f4cb@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f4cb@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074304
_n51_wifi_core_code_fffffff008074304:
// 0xfffffff008074304: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff008074308
_n51_wifi_core_code_fffffff008074308:
// 0xfffffff008074308: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff00807430c
_n51_wifi_core_code_fffffff00807430c:
// 0xfffffff00807430c: cbz x8, #0xfffffff008074330
cbz x8, _n51_wifi_core_code_fffffff008074330
.globl _n51_wifi_core_code_fffffff008074310
_n51_wifi_core_code_fffffff008074310:
// 0xfffffff008074310: ldr x8, [x20, #8]
ldr x8, [x20, #8]
.globl _n51_wifi_core_code_fffffff008074314
_n51_wifi_core_code_fffffff008074314:
// 0xfffffff008074314: cbz x8, #0xfffffff008074330
cbz x8, _n51_wifi_core_code_fffffff008074330
.globl _n51_wifi_core_code_fffffff008074318
_n51_wifi_core_code_fffffff008074318:
// 0xfffffff008074318: ldrb w8, [x19, #0xf4]
ldrb w8, [x19, #0xf4]
.globl _n51_wifi_core_code_fffffff00807431c
_n51_wifi_core_code_fffffff00807431c:
// 0xfffffff00807431c: cbz w8, #0xfffffff00807436c
cbz w8, _n51_wifi_core_code_fffffff00807436c
.globl _n51_wifi_core_code_fffffff008074320
_n51_wifi_core_code_fffffff008074320:
// 0xfffffff008074320: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008074324
_n51_wifi_core_code_fffffff008074324:
// 0xfffffff008074324: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008074328
_n51_wifi_core_code_fffffff008074328:
// 0xfffffff008074328: sub w20, w8, #0xb
sub w20, w8, #0xb
.globl _n51_wifi_core_code_fffffff00807432c
_n51_wifi_core_code_fffffff00807432c:
// 0xfffffff00807432c: b #0xfffffff008074280
b _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008074330
_n51_wifi_core_code_fffffff008074330:
// 0xfffffff008074330: mov w8, #0x840f
mov w8, #0x840f
.globl _n51_wifi_core_code_fffffff008074334
_n51_wifi_core_code_fffffff008074334:
// 0xfffffff008074334: movk w8, #0xe3ff, lsl #16
movk w8, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008074338
_n51_wifi_core_code_fffffff008074338:
// 0xfffffff008074338: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff00807433c
_n51_wifi_core_code_fffffff00807433c:
// 0xfffffff00807433c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074340
_n51_wifi_core_code_fffffff008074340:
// 0xfffffff008074340: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008074344
_n51_wifi_core_code_fffffff008074344:
// 0xfffffff008074344: add w20, w8, #7
add w20, w8, #7
.globl _n51_wifi_core_code_fffffff008074348
_n51_wifi_core_code_fffffff008074348:
// 0xfffffff008074348: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00807434c
_n51_wifi_core_code_fffffff00807434c:
// 0xfffffff00807434c: b.lt #0xfffffff008074280
b.lt _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008074350
_n51_wifi_core_code_fffffff008074350:
// 0xfffffff008074350: mov w8, #0x2a9
mov w8, #0x2a9
.globl _n51_wifi_core_code_fffffff008074354
_n51_wifi_core_code_fffffff008074354:
// 0xfffffff008074354: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074358
_n51_wifi_core_code_fffffff008074358:
// 0xfffffff008074358: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807435c
_n51_wifi_core_code_fffffff00807435c:
// 0xfffffff00807435c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008074360
_n51_wifi_core_code_fffffff008074360:
// 0xfffffff008074360: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074364
_n51_wifi_core_code_fffffff008074364:
// 0xfffffff008074364: add x1, x1, #0x514
adrp x1, L_n51_commander_string_fffffff00725f514@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f514@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074368
_n51_wifi_core_code_fffffff008074368:
// 0xfffffff008074368: b #0xfffffff008074688
b _n51_wifi_core_code_fffffff008074688
.globl _n51_wifi_core_code_fffffff00807436c
_n51_wifi_core_code_fffffff00807436c:
// 0xfffffff00807436c: ldr x0, [x19, #0x68]
ldr x0, [x19, #0x68]
.globl _n51_wifi_core_code_fffffff008074370
_n51_wifi_core_code_fffffff008074370:
// 0xfffffff008074370: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff008074374
_n51_wifi_core_code_fffffff008074374:
// 0xfffffff008074374: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff008074378
_n51_wifi_core_code_fffffff008074378:
// 0xfffffff008074378: cbnz x0, #0xfffffff008074398
cbnz x0, _n51_wifi_core_code_fffffff008074398
.globl _n51_wifi_core_code_fffffff00807437c
_n51_wifi_core_code_fffffff00807437c:
// 0xfffffff00807437c: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008074380
_n51_wifi_core_code_fffffff008074380:
// 0xfffffff008074380: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008074384
_n51_wifi_core_code_fffffff008074384:
// 0xfffffff008074384: bl #0xfffffff008072708
bl _n51_wifi_core_code_fffffff008072708
.globl _n51_wifi_core_code_fffffff008074388
_n51_wifi_core_code_fffffff008074388:
// 0xfffffff008074388: ldr x0, [x19, #0x68]
ldr x0, [x19, #0x68]
.globl _n51_wifi_core_code_fffffff00807438c
_n51_wifi_core_code_fffffff00807438c:
// 0xfffffff00807438c: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff008074390
_n51_wifi_core_code_fffffff008074390:
// 0xfffffff008074390: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff008074394
_n51_wifi_core_code_fffffff008074394:
// 0xfffffff008074394: cbz x0, #0xfffffff008074500
cbz x0, _n51_wifi_core_code_fffffff008074500
.globl _n51_wifi_core_code_fffffff008074398
_n51_wifi_core_code_fffffff008074398:
// 0xfffffff008074398: ldr w8, [x19, #0xa0]
ldr w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff00807439c
_n51_wifi_core_code_fffffff00807439c:
// 0xfffffff00807439c: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff0080743a0
_n51_wifi_core_code_fffffff0080743a0:
// 0xfffffff0080743a0: str w8, [x19, #0xa0]
str w8, [x19, #0xa0]
.globl _n51_wifi_core_code_fffffff0080743a4
_n51_wifi_core_code_fffffff0080743a4:
// 0xfffffff0080743a4: ldrh w2, [x19, #0xf2]
ldrh w2, [x19, #0xf2]
.globl _n51_wifi_core_code_fffffff0080743a8
_n51_wifi_core_code_fffffff0080743a8:
// 0xfffffff0080743a8: mov x7, x25
mov x7, x25
.globl _n51_wifi_core_code_fffffff0080743ac
_n51_wifi_core_code_fffffff0080743ac:
// 0xfffffff0080743ac: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff0080743b0
_n51_wifi_core_code_fffffff0080743b0:
// 0xfffffff0080743b0: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff0080743b4
_n51_wifi_core_code_fffffff0080743b4:
// 0xfffffff0080743b4: mov x3, x23
mov x3, x23
.globl _n51_wifi_core_code_fffffff0080743b8
_n51_wifi_core_code_fffffff0080743b8:
// 0xfffffff0080743b8: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff0080743bc
_n51_wifi_core_code_fffffff0080743bc:
// 0xfffffff0080743bc: mov x5, x24
mov x5, x24
.globl _n51_wifi_core_code_fffffff0080743c0
_n51_wifi_core_code_fffffff0080743c0:
// 0xfffffff0080743c0: mov x6, x20
mov x6, x20
.globl _n51_wifi_core_code_fffffff0080743c4
_n51_wifi_core_code_fffffff0080743c4:
// 0xfffffff0080743c4: bl #0xfffffff008074e1c
bl _n51_wifi_core_code_fffffff008074e1c
.globl _n51_wifi_core_code_fffffff0080743c8
_n51_wifi_core_code_fffffff0080743c8:
// 0xfffffff0080743c8: ldrh w8, [x19, #0xf2]
ldrh w8, [x19, #0xf2]
.globl _n51_wifi_core_code_fffffff0080743cc
_n51_wifi_core_code_fffffff0080743cc:
// 0xfffffff0080743cc: add w8, w8, #1
add w8, w8, #1
.globl _n51_wifi_core_code_fffffff0080743d0
_n51_wifi_core_code_fffffff0080743d0:
// 0xfffffff0080743d0: strh w8, [x19, #0xf2]
strh w8, [x19, #0xf2]
.globl _n51_wifi_core_code_fffffff0080743d4
_n51_wifi_core_code_fffffff0080743d4:
// 0xfffffff0080743d4: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff0080743d8
_n51_wifi_core_code_fffffff0080743d8:
// 0xfffffff0080743d8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080743dc
_n51_wifi_core_code_fffffff0080743dc:
// 0xfffffff0080743dc: mov x2, x26
mov x2, x26
.globl _n51_wifi_core_code_fffffff0080743e0
_n51_wifi_core_code_fffffff0080743e0:
// 0xfffffff0080743e0: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff0080743e4
_n51_wifi_core_code_fffffff0080743e4:
// 0xfffffff0080743e4: ldr x1, [x19, #0xe0]
ldr x1, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080743e8
_n51_wifi_core_code_fffffff0080743e8:
// 0xfffffff0080743e8: adrp x2, #0xfffffff007188000
nop
.globl _n51_wifi_core_code_fffffff0080743ec
_n51_wifi_core_code_fffffff0080743ec:
// 0xfffffff0080743ec: add x2, x2, #0x971
adrp x2, L_n51_commander_string_fffffff007188971@PAGE
add x2, x2, L_n51_commander_string_fffffff007188971@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080743f0
_n51_wifi_core_code_fffffff0080743f0:
// 0xfffffff0080743f0: mov w3, #1
mov w3, #1
.globl _n51_wifi_core_code_fffffff0080743f4
_n51_wifi_core_code_fffffff0080743f4:
// 0xfffffff0080743f4: mov w4, #6
mov w4, #6
.globl _n51_wifi_core_code_fffffff0080743f8
_n51_wifi_core_code_fffffff0080743f8:
// 0xfffffff0080743f8: mov w5, #4
mov w5, #4
.globl _n51_wifi_core_code_fffffff0080743fc
_n51_wifi_core_code_fffffff0080743fc:
// 0xfffffff0080743fc: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff008074400
_n51_wifi_core_code_fffffff008074400:
// 0xfffffff008074400: bl #0xfffffff0080722e4
bl _n51_wifi_core_code_fffffff0080722e4
.globl _n51_wifi_core_code_fffffff008074404
_n51_wifi_core_code_fffffff008074404:
// 0xfffffff008074404: ldr x20, [x19, #0x48]
ldr x20, [x19, #0x48]
.globl _n51_wifi_core_code_fffffff008074408
_n51_wifi_core_code_fffffff008074408:
// 0xfffffff008074408: cbz x20, #0xfffffff008074464
cbz x20, _n51_wifi_core_code_fffffff008074464
.globl _n51_wifi_core_code_fffffff00807440c
_n51_wifi_core_code_fffffff00807440c:
// 0xfffffff00807440c: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff008074410
_n51_wifi_core_code_fffffff008074410:
// 0xfffffff008074410: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff008074414
_n51_wifi_core_code_fffffff008074414:
// 0xfffffff008074414: tbz w8, #0, #0xfffffff008074464
tbz w8, #0, _n51_wifi_core_code_fffffff008074464
.globl _n51_wifi_core_code_fffffff008074418
_n51_wifi_core_code_fffffff008074418:
// 0xfffffff008074418: str wzr, [sp, #0x58]
str wzr, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff00807441c
_n51_wifi_core_code_fffffff00807441c:
// 0xfffffff00807441c: ldr x23, [x26, #0xb8]
ldr x23, [x26, #0xb8]
.globl _n51_wifi_core_code_fffffff008074420
_n51_wifi_core_code_fffffff008074420:
// 0xfffffff008074420: ldr x8, [x23, #0x30]
ldr x8, [x23, #0x30]
.globl _n51_wifi_core_code_fffffff008074424
_n51_wifi_core_code_fffffff008074424:
// 0xfffffff008074424: add x22, x8, #0x10
add x22, x8, #0x10
.globl _n51_wifi_core_code_fffffff008074428
_n51_wifi_core_code_fffffff008074428:
// 0xfffffff008074428: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff00807442c
_n51_wifi_core_code_fffffff00807442c:
// 0xfffffff00807442c: bl #0xfffffff008073490
bl _n51_wifi_core_code_fffffff008073490
.globl _n51_wifi_core_code_fffffff008074430
_n51_wifi_core_code_fffffff008074430:
// 0xfffffff008074430: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff008074434
_n51_wifi_core_code_fffffff008074434:
// 0xfffffff008074434: mov w8, #0x10
mov w8, #0x10
.globl _n51_wifi_core_code_fffffff008074438
_n51_wifi_core_code_fffffff008074438:
// 0xfffffff008074438: csel x4, x8, x22, ne
csel x4, x8, x22, ne
.globl _n51_wifi_core_code_fffffff00807443c
_n51_wifi_core_code_fffffff00807443c:
// 0xfffffff00807443c: ldr x8, [x23, #0x28]
ldr x8, [x23, #0x28]
.globl _n51_wifi_core_code_fffffff008074440
_n51_wifi_core_code_fffffff008074440:
// 0xfffffff008074440: ldr w9, [x23, #0x38]
ldr w9, [x23, #0x38]
.globl _n51_wifi_core_code_fffffff008074444
_n51_wifi_core_code_fffffff008074444:
// 0xfffffff008074444: add x2, x8, x9
add x2, x8, x9
.globl _n51_wifi_core_code_fffffff008074448
_n51_wifi_core_code_fffffff008074448:
// 0xfffffff008074448: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff00807444c
_n51_wifi_core_code_fffffff00807444c:
// 0xfffffff00807444c: add x6, sp, #0x58
add x6, sp, #0x58
.globl _n51_wifi_core_code_fffffff008074450
_n51_wifi_core_code_fffffff008074450:
// 0xfffffff008074450: mov w7, #4
mov w7, #4
.globl _n51_wifi_core_code_fffffff008074454
_n51_wifi_core_code_fffffff008074454:
// 0xfffffff008074454: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008074458
_n51_wifi_core_code_fffffff008074458:
// 0xfffffff008074458: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff00807445c
_n51_wifi_core_code_fffffff00807445c:
// 0xfffffff00807445c: mov x5, x22
mov x5, x22
.globl _n51_wifi_core_code_fffffff008074460
_n51_wifi_core_code_fffffff008074460:
// 0xfffffff008074460: bl #0xfffffff007f6a394
bl _n51_wifi_capture_code_fffffff007f6a394
.globl _n51_wifi_core_code_fffffff008074464
_n51_wifi_core_code_fffffff008074464:
// 0xfffffff008074464: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008074468
_n51_wifi_core_code_fffffff008074468:
// 0xfffffff008074468: ldr x8, [x26, #0xb8]
ldr x8, [x26, #0xb8]
.globl _n51_wifi_core_code_fffffff00807446c
_n51_wifi_core_code_fffffff00807446c:
// 0xfffffff00807446c: ldr w9, [x8, #0x38]
ldr w9, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff008074470
_n51_wifi_core_code_fffffff008074470:
// 0xfffffff008074470: ldp x10, x5, [x8, #0x28]
ldp x10, x5, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008074474
_n51_wifi_core_code_fffffff008074474:
// 0xfffffff008074474: add x4, x10, x9
add x4, x10, x9
.globl _n51_wifi_core_code_fffffff008074478
_n51_wifi_core_code_fffffff008074478:
// 0xfffffff008074478: str wzr, [sp]
str wzr, [sp]
.globl _n51_wifi_core_code_fffffff00807447c
_n51_wifi_core_code_fffffff00807447c:
// 0xfffffff00807447c: adrp x3, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074480
_n51_wifi_core_code_fffffff008074480:
// 0xfffffff008074480: add x3, x3, #0x5ea
adrp x3, L_n51_commander_string_fffffff00725f5ea@PAGE
add x3, x3, L_n51_commander_string_fffffff00725f5ea@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074484
_n51_wifi_core_code_fffffff008074484:
// 0xfffffff008074484: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008074488
_n51_wifi_core_code_fffffff008074488:
// 0xfffffff008074488: mov w2, #0x10000000
mov w2, #0x10000000
.globl _n51_wifi_core_code_fffffff00807448c
_n51_wifi_core_code_fffffff00807448c:
// 0xfffffff00807448c: mov w7, #0
mov w7, #0
.globl _n51_wifi_core_code_fffffff008074490
_n51_wifi_core_code_fffffff008074490:
// 0xfffffff008074490: mov x6, #0
mov x6, #0
.globl _n51_wifi_core_code_fffffff008074494
_n51_wifi_core_code_fffffff008074494:
// 0xfffffff008074494: bl #0xfffffff008030fb4
bl _n51_wifi_core_code_fffffff008030fb4
.globl _n51_wifi_core_code_fffffff008074498
_n51_wifi_core_code_fffffff008074498:
// 0xfffffff008074498: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00807449c
_n51_wifi_core_code_fffffff00807449c:
// 0xfffffff00807449c: bl #0xfffffff007c6db18
bl __ZN13IOEventSource19signalWorkAvailableEv
.globl _n51_wifi_core_code_fffffff0080744a0
_n51_wifi_core_code_fffffff0080744a0:
// 0xfffffff0080744a0: mov w20, #0
mov w20, #0
.globl _n51_wifi_core_code_fffffff0080744a4
_n51_wifi_core_code_fffffff0080744a4:
// 0xfffffff0080744a4: ldrb w8, [x21, #0x10]
ldrb w8, [x21, #0x10]
.globl _n51_wifi_core_code_fffffff0080744a8
_n51_wifi_core_code_fffffff0080744a8:
// 0xfffffff0080744a8: tbnz w8, #3, #0xfffffff008074280
tbnz w8, #3, _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff0080744ac
_n51_wifi_core_code_fffffff0080744ac:
// 0xfffffff0080744ac: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff0080744b0
_n51_wifi_core_code_fffffff0080744b0:
// 0xfffffff0080744b0: str x0, [x26, #0x78]
str x0, [x26, #0x78]
.globl _n51_wifi_core_code_fffffff0080744b4
_n51_wifi_core_code_fffffff0080744b4:
// 0xfffffff0080744b4: ldr w8, [x26, #0x80]
ldr w8, [x26, #0x80]
.globl _n51_wifi_core_code_fffffff0080744b8
_n51_wifi_core_code_fffffff0080744b8:
// 0xfffffff0080744b8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080744bc
_n51_wifi_core_code_fffffff0080744bc:
// 0xfffffff0080744bc: b.ne #0xfffffff0080744c8
b.ne _n51_wifi_core_code_fffffff0080744c8
.globl _n51_wifi_core_code_fffffff0080744c0
_n51_wifi_core_code_fffffff0080744c0:
// 0xfffffff0080744c0: b #0xfffffff0080744e8
b _n51_wifi_core_code_fffffff0080744e8
.globl _n51_wifi_core_code_fffffff0080744c4
_n51_wifi_core_code_fffffff0080744c4:
// 0xfffffff0080744c4: ldr x0, [x19, #0xc8]
ldr x0, [x19, #0xc8]
.globl _n51_wifi_core_code_fffffff0080744c8
_n51_wifi_core_code_fffffff0080744c8:
// 0xfffffff0080744c8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080744cc
_n51_wifi_core_code_fffffff0080744cc:
// 0xfffffff0080744cc: ldr x8, [x8, #0xf8]
ldr x8, [x8, #256]
.globl _n51_wifi_core_code_fffffff0080744d0
_n51_wifi_core_code_fffffff0080744d0:
// 0xfffffff0080744d0: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff0080744d4
_n51_wifi_core_code_fffffff0080744d4:
// 0xfffffff0080744d4: mov x1, x26
mov x1, x26
.globl _n51_wifi_core_code_fffffff0080744d8
_n51_wifi_core_code_fffffff0080744d8:
// 0xfffffff0080744d8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080744dc
_n51_wifi_core_code_fffffff0080744dc:
// 0xfffffff0080744dc: ldr w8, [x26, #0x80]
ldr w8, [x26, #0x80]
.globl _n51_wifi_core_code_fffffff0080744e0
_n51_wifi_core_code_fffffff0080744e0:
// 0xfffffff0080744e0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080744e4
_n51_wifi_core_code_fffffff0080744e4:
// 0xfffffff0080744e4: b.ne #0xfffffff0080744c4
b.ne _n51_wifi_core_code_fffffff0080744c4
.globl _n51_wifi_core_code_fffffff0080744e8
_n51_wifi_core_code_fffffff0080744e8:
// 0xfffffff0080744e8: ldr w20, [x26, #0xf8]
ldr w20, [x26, #0xf8]
.globl _n51_wifi_core_code_fffffff0080744ec
_n51_wifi_core_code_fffffff0080744ec:
// 0xfffffff0080744ec: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff0080744f0
_n51_wifi_core_code_fffffff0080744f0:
// 0xfffffff0080744f0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080744f4
_n51_wifi_core_code_fffffff0080744f4:
// 0xfffffff0080744f4: mov x2, x26
mov x2, x26
.globl _n51_wifi_core_code_fffffff0080744f8
_n51_wifi_core_code_fffffff0080744f8:
// 0xfffffff0080744f8: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff0080744fc
_n51_wifi_core_code_fffffff0080744fc:
// 0xfffffff0080744fc: b #0xfffffff008074280
b _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008074500
_n51_wifi_core_code_fffffff008074500:
// 0xfffffff008074500: mov x10, #0
mov x10, #0
.globl _n51_wifi_core_code_fffffff008074504
_n51_wifi_core_code_fffffff008074504:
// 0xfffffff008074504: str wzr, [sp, #0x54]
str wzr, [sp, #0x54]
.globl _n51_wifi_core_code_fffffff008074508
_n51_wifi_core_code_fffffff008074508:
// 0xfffffff008074508: ldr w11, [x21, #4]
ldr w11, [x21, #4]
.globl _n51_wifi_core_code_fffffff00807450c
_n51_wifi_core_code_fffffff00807450c:
// 0xfffffff00807450c: adrp x8, #0xfffffff007484000
nop
.globl _n51_wifi_core_code_fffffff008074510
_n51_wifi_core_code_fffffff008074510:
// 0xfffffff008074510: add x8, x8, #0xf10
adrp x8, _n51_wifi_core_data_fffffff007484f10@PAGE
add x8, x8, _n51_wifi_core_data_fffffff007484f10@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074514
_n51_wifi_core_code_fffffff008074514:
// 0xfffffff008074514: add x12, x8, #8
add x12, x8, #8
.globl _n51_wifi_core_code_fffffff008074518
_n51_wifi_core_code_fffffff008074518:
// 0xfffffff008074518: and w9, w11, #0xfffffffe
and w9, w11, #0xfffffffe
.globl _n51_wifi_core_code_fffffff00807451c
_n51_wifi_core_code_fffffff00807451c:
// 0xfffffff00807451c: adrp x8, #0xfffffff00724d000
nop
.globl _n51_wifi_core_code_fffffff008074520
_n51_wifi_core_code_fffffff008074520:
// 0xfffffff008074520: add x8, x8, #0x670
adrp x8, L_n51_commander_string_fffffff00724d670@PAGE
add x8, x8, L_n51_commander_string_fffffff00724d670@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074524
_n51_wifi_core_code_fffffff008074524:
// 0xfffffff008074524: ldur w13, [x12, #-8]
ldur w13, [x12, #-8]
.globl _n51_wifi_core_code_fffffff008074528
_n51_wifi_core_code_fffffff008074528:
// 0xfffffff008074528: cmp w13, w11
cmp w13, w11
.globl _n51_wifi_core_code_fffffff00807452c
_n51_wifi_core_code_fffffff00807452c:
// 0xfffffff00807452c: b.eq #0xfffffff008074544
b.eq _n51_wifi_core_code_fffffff008074544
.globl _n51_wifi_core_code_fffffff008074530
_n51_wifi_core_code_fffffff008074530:
// 0xfffffff008074530: add x10, x10, #1
add x10, x10, #1
.globl _n51_wifi_core_code_fffffff008074534
_n51_wifi_core_code_fffffff008074534:
// 0xfffffff008074534: add x12, x12, #0x10
add x12, x12, #0x10
.globl _n51_wifi_core_code_fffffff008074538
_n51_wifi_core_code_fffffff008074538:
// 0xfffffff008074538: cmp x10, #0x36
cmp x10, #0x36
.globl _n51_wifi_core_code_fffffff00807453c
_n51_wifi_core_code_fffffff00807453c:
// 0xfffffff00807453c: b.ls #0xfffffff008074524
b.ls _n51_wifi_core_code_fffffff008074524
.globl _n51_wifi_core_code_fffffff008074540
_n51_wifi_core_code_fffffff008074540:
// 0xfffffff008074540: b #0xfffffff008074548
b _n51_wifi_core_code_fffffff008074548
.globl _n51_wifi_core_code_fffffff008074544
_n51_wifi_core_code_fffffff008074544:
// 0xfffffff008074544: ldr x8, [x12]
ldr x8, [x12]
.globl _n51_wifi_core_code_fffffff008074548
_n51_wifi_core_code_fffffff008074548:
// 0xfffffff008074548: cmp w9, #0x106
cmp w9, #0x106
.globl _n51_wifi_core_code_fffffff00807454c
_n51_wifi_core_code_fffffff00807454c:
// 0xfffffff00807454c: b.ne #0xfffffff008074574
b.ne _n51_wifi_core_code_fffffff008074574
.globl _n51_wifi_core_code_fffffff008074550
_n51_wifi_core_code_fffffff008074550:
// 0xfffffff008074550: ldr x9, [x23]
ldr x9, [x23]
.globl _n51_wifi_core_code_fffffff008074554
_n51_wifi_core_code_fffffff008074554:
// 0xfffffff008074554: adrp x10, #0xfffffff0071c9000
nop
.globl _n51_wifi_core_code_fffffff008074558
_n51_wifi_core_code_fffffff008074558:
// 0xfffffff008074558: add x10, x10, #0x73b
adrp x10, L_n51_commander_string_fffffff0071c973b@PAGE
add x10, x10, L_n51_commander_string_fffffff0071c973b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807455c
_n51_wifi_core_code_fffffff00807455c:
// 0xfffffff00807455c: cmp x9, #0
cmp x9, #0
.globl _n51_wifi_core_code_fffffff008074560
_n51_wifi_core_code_fffffff008074560:
// 0xfffffff008074560: csel x9, x10, x9, eq
csel x9, x10, x9, eq
.globl _n51_wifi_core_code_fffffff008074564
_n51_wifi_core_code_fffffff008074564:
// 0xfffffff008074564: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff008074568
_n51_wifi_core_code_fffffff008074568:
// 0xfffffff008074568: adrp x2, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807456c
_n51_wifi_core_code_fffffff00807456c:
// 0xfffffff00807456c: add x2, x2, #0x584
adrp x2, L_n51_commander_string_fffffff00725f584@PAGE
add x2, x2, L_n51_commander_string_fffffff00725f584@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074570
_n51_wifi_core_code_fffffff008074570:
// 0xfffffff008074570: b #0xfffffff008074580
b _n51_wifi_core_code_fffffff008074580
.globl _n51_wifi_core_code_fffffff008074574
_n51_wifi_core_code_fffffff008074574:
// 0xfffffff008074574: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008074578
_n51_wifi_core_code_fffffff008074578:
// 0xfffffff008074578: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff00807457c
_n51_wifi_core_code_fffffff00807457c:
// 0xfffffff00807457c: add x2, x2, #0x382
adrp x2, L_n51_commander_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_commander_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074580
_n51_wifi_core_code_fffffff008074580:
// 0xfffffff008074580: add x0, sp, #0x58
add x0, sp, #0x58
.globl _n51_wifi_core_code_fffffff008074584
_n51_wifi_core_code_fffffff008074584:
// 0xfffffff008074584: mov w1, #0x20
mov w1, #0x20
.globl _n51_wifi_core_code_fffffff008074588
_n51_wifi_core_code_fffffff008074588:
// 0xfffffff008074588: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff00807458c
_n51_wifi_core_code_fffffff00807458c:
// 0xfffffff00807458c: ldr x0, [x19, #0x70]
ldr x0, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008074590
_n51_wifi_core_code_fffffff008074590:
// 0xfffffff008074590: adr x1, #0xfffffff0080746ec
adrp x1, _n51_wifi_core_code_fffffff0080746ec@PAGE
add x1, x1, _n51_wifi_core_code_fffffff0080746ec@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074594
_n51_wifi_core_code_fffffff008074594:
// 0xfffffff008074594: nop 
nop 
.globl _n51_wifi_core_code_fffffff008074598
_n51_wifi_core_code_fffffff008074598:
// 0xfffffff008074598: add x3, sp, #0x54
add x3, sp, #0x54
.globl _n51_wifi_core_code_fffffff00807459c
_n51_wifi_core_code_fffffff00807459c:
// 0xfffffff00807459c: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff0080745a0
_n51_wifi_core_code_fffffff0080745a0:
// 0xfffffff0080745a0: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff0080745a4
_n51_wifi_core_code_fffffff0080745a4:
// 0xfffffff0080745a4: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080745a8
_n51_wifi_core_code_fffffff0080745a8:
// 0xfffffff0080745a8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff0080745ac
_n51_wifi_core_code_fffffff0080745ac:
// 0xfffffff0080745ac: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080745b0
_n51_wifi_core_code_fffffff0080745b0:
// 0xfffffff0080745b0: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff0080745b4
_n51_wifi_core_code_fffffff0080745b4:
// 0xfffffff0080745b4: b.ge #0xfffffff008074694
b.ge _n51_wifi_core_code_fffffff008074694
.globl _n51_wifi_core_code_fffffff0080745b8
_n51_wifi_core_code_fffffff0080745b8:
// 0xfffffff0080745b8: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff0080745bc
_n51_wifi_core_code_fffffff0080745bc:
// 0xfffffff0080745bc: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff0080745c0
_n51_wifi_core_code_fffffff0080745c0:
// 0xfffffff0080745c0: adrp x21, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff0080745c4
_n51_wifi_core_code_fffffff0080745c4:
// 0xfffffff0080745c4: ldr x8, [x21, #0x2a0]
adrp x21, _n51_wifi_core_data_fffffff00893c2a0@PAGE
add x21, x21, _n51_wifi_core_data_fffffff00893c2a0@PAGEOFF
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff0080745c8
_n51_wifi_core_code_fffffff0080745c8:
// 0xfffffff0080745c8: sub x0, x0, x8
sub x0, x0, x8
.globl _n51_wifi_core_code_fffffff0080745cc
_n51_wifi_core_code_fffffff0080745cc:
// 0xfffffff0080745cc: add x1, sp, #0x48
add x1, sp, #0x48
.globl _n51_wifi_core_code_fffffff0080745d0
_n51_wifi_core_code_fffffff0080745d0:
// 0xfffffff0080745d0: bl #0xfffffff00775f214
bl _absolutetime_to_nanoseconds
.globl _n51_wifi_core_code_fffffff0080745d4
_n51_wifi_core_code_fffffff0080745d4:
// 0xfffffff0080745d4: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff0080745d8
_n51_wifi_core_code_fffffff0080745d8:
// 0xfffffff0080745d8: lsr x9, x8, #9
lsr x9, x8, #9
.globl _n51_wifi_core_code_fffffff0080745dc
_n51_wifi_core_code_fffffff0080745dc:
// 0xfffffff0080745dc: mov x10, #0x5a53
mov x10, #0x5a53
.globl _n51_wifi_core_code_fffffff0080745e0
_n51_wifi_core_code_fffffff0080745e0:
// 0xfffffff0080745e0: movk x10, #0xa09b, lsl #16
movk x10, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff0080745e4
_n51_wifi_core_code_fffffff0080745e4:
// 0xfffffff0080745e4: movk x10, #0xb82f, lsl #32
movk x10, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff0080745e8
_n51_wifi_core_code_fffffff0080745e8:
// 0xfffffff0080745e8: movk x10, #0x44, lsl #48
movk x10, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff0080745ec
_n51_wifi_core_code_fffffff0080745ec:
// 0xfffffff0080745ec: umulh x9, x9, x10
umulh x9, x9, x10
.globl _n51_wifi_core_code_fffffff0080745f0
_n51_wifi_core_code_fffffff0080745f0:
// 0xfffffff0080745f0: lsr x9, x9, #0xb
lsr x9, x9, #0xb
.globl _n51_wifi_core_code_fffffff0080745f4
_n51_wifi_core_code_fffffff0080745f4:
// 0xfffffff0080745f4: str x9, [sp, #0x48]
str x9, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff0080745f8
_n51_wifi_core_code_fffffff0080745f8:
// 0xfffffff0080745f8: mov x9, #0xadff
mov x9, #0xadff
.globl _n51_wifi_core_code_fffffff0080745fc
_n51_wifi_core_code_fffffff0080745fc:
// 0xfffffff0080745fc: movk x9, #0x8fa6, lsl #16
movk x9, #0x8fa6, lsl #16
.globl _n51_wifi_core_code_fffffff008074600
_n51_wifi_core_code_fffffff008074600:
// 0xfffffff008074600: movk x9, #2, lsl #32
movk x9, #2, lsl #32
.globl _n51_wifi_core_code_fffffff008074604
_n51_wifi_core_code_fffffff008074604:
// 0xfffffff008074604: cmp x8, x9
cmp x8, x9
.globl _n51_wifi_core_code_fffffff008074608
_n51_wifi_core_code_fffffff008074608:
// 0xfffffff008074608: b.hi #0xfffffff008074614
b.hi _n51_wifi_core_code_fffffff008074614
.globl _n51_wifi_core_code_fffffff00807460c
_n51_wifi_core_code_fffffff00807460c:
// 0xfffffff00807460c: ldr x8, [x21, #0x2a0]
adrp x21, _n51_wifi_core_data_fffffff00893c2a0@PAGE
add x21, x21, _n51_wifi_core_data_fffffff00893c2a0@PAGEOFF
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008074610
_n51_wifi_core_code_fffffff008074610:
// 0xfffffff008074610: cbnz x8, #0xfffffff008074628
cbnz x8, _n51_wifi_core_code_fffffff008074628
.globl _n51_wifi_core_code_fffffff008074614
_n51_wifi_core_code_fffffff008074614:
// 0xfffffff008074614: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff008074618
_n51_wifi_core_code_fffffff008074618:
// 0xfffffff008074618: mov w3, #0
mov w3, #0
.globl _n51_wifi_core_code_fffffff00807461c
_n51_wifi_core_code_fffffff00807461c:
// 0xfffffff00807461c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008074620
_n51_wifi_core_code_fffffff008074620:
// 0xfffffff008074620: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff008074624
_n51_wifi_core_code_fffffff008074624:
// 0xfffffff008074624: bl #0xfffffff008074714
bl _n51_wifi_core_code_fffffff008074714
.globl _n51_wifi_core_code_fffffff008074628
_n51_wifi_core_code_fffffff008074628:
// 0xfffffff008074628: str x20, [x21, #0x2a0]
adrp x21, _n51_wifi_core_data_fffffff00893c2a0@PAGE
add x21, x21, _n51_wifi_core_data_fffffff00893c2a0@PAGEOFF
str x20, [x21]
.globl _n51_wifi_core_code_fffffff00807462c
_n51_wifi_core_code_fffffff00807462c:
// 0xfffffff00807462c: mov w8, #0x2cc
mov w8, #0x2cc
.globl _n51_wifi_core_code_fffffff008074630
_n51_wifi_core_code_fffffff008074630:
// 0xfffffff008074630: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff008074634
_n51_wifi_core_code_fffffff008074634:
// 0xfffffff008074634: sub w20, w8, #0xe
sub w20, w8, #0xe
.globl _n51_wifi_core_code_fffffff008074638
_n51_wifi_core_code_fffffff008074638:
// 0xfffffff008074638: b #0xfffffff008074280
b _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff00807463c
_n51_wifi_core_code_fffffff00807463c:
// 0xfffffff00807463c: ldr x8, [x21, #8]
ldr x8, [x21, #8]
.globl _n51_wifi_core_code_fffffff008074640
_n51_wifi_core_code_fffffff008074640:
// 0xfffffff008074640: ldr w9, [x21, #4]
ldr w9, [x21, #4]
.globl _n51_wifi_core_code_fffffff008074644
_n51_wifi_core_code_fffffff008074644:
// 0xfffffff008074644: mov w10, #0xff
mov w10, #0xff
.globl _n51_wifi_core_code_fffffff008074648
_n51_wifi_core_code_fffffff008074648:
// 0xfffffff008074648: stp x9, x10, [sp, #0x18]
stp x9, x10, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00807464c
_n51_wifi_core_code_fffffff00807464c:
// 0xfffffff00807464c: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008074650
_n51_wifi_core_code_fffffff008074650:
// 0xfffffff008074650: mov w8, #0x244
mov w8, #0x244
.globl _n51_wifi_core_code_fffffff008074654
_n51_wifi_core_code_fffffff008074654:
// 0xfffffff008074654: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074658
_n51_wifi_core_code_fffffff008074658:
// 0xfffffff008074658: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807465c
_n51_wifi_core_code_fffffff00807465c:
// 0xfffffff00807465c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008074660
_n51_wifi_core_code_fffffff008074660:
// 0xfffffff008074660: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074664
_n51_wifi_core_code_fffffff008074664:
// 0xfffffff008074664: add x1, x1, #0xfd
adrp x1, L_n51_commander_string_fffffff00725f0fd@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f0fd@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074668
_n51_wifi_core_code_fffffff008074668:
// 0xfffffff008074668: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00807466c
_n51_wifi_core_code_fffffff00807466c:
// 0xfffffff00807466c: b #0xfffffff008073cdc
b _n51_wifi_core_code_fffffff008073cdc
.globl _n51_wifi_core_code_fffffff008074670
_n51_wifi_core_code_fffffff008074670:
// 0xfffffff008074670: mov w8, #0x29e
mov w8, #0x29e
.globl _n51_wifi_core_code_fffffff008074674
_n51_wifi_core_code_fffffff008074674:
// 0xfffffff008074674: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074678
_n51_wifi_core_code_fffffff008074678:
// 0xfffffff008074678: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807467c
_n51_wifi_core_code_fffffff00807467c:
// 0xfffffff00807467c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff008074680
_n51_wifi_core_code_fffffff008074680:
// 0xfffffff008074680: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074684
_n51_wifi_core_code_fffffff008074684:
// 0xfffffff008074684: add x1, x1, #0x492
adrp x1, L_n51_commander_string_fffffff00725f492@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f492@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074688
_n51_wifi_core_code_fffffff008074688:
// 0xfffffff008074688: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00807468c
_n51_wifi_core_code_fffffff00807468c:
// 0xfffffff00807468c: b #0xfffffff008074280
b _n51_wifi_core_code_fffffff008074280
.globl _n51_wifi_core_code_fffffff008074690
_n51_wifi_core_code_fffffff008074690:
// 0xfffffff008074690: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff008074694
_n51_wifi_core_code_fffffff008074694:
// 0xfffffff008074694: ldp x8, x9, [x19, #0x68]
ldp x8, x9, [x19, #0x68]
.globl _n51_wifi_core_code_fffffff008074698
_n51_wifi_core_code_fffffff008074698:
// 0xfffffff008074698: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff00807469c
_n51_wifi_core_code_fffffff00807469c:
// 0xfffffff00807469c: ldr w9, [x9, #0x10]
ldr w9, [x9, #0x10]
.globl _n51_wifi_core_code_fffffff0080746a0
_n51_wifi_core_code_fffffff0080746a0:
// 0xfffffff0080746a0: ldp x10, x11, [x19, #0x78]
ldp x10, x11, [x19, #0x78]
.globl _n51_wifi_core_code_fffffff0080746a4
_n51_wifi_core_code_fffffff0080746a4:
// 0xfffffff0080746a4: ldr w10, [x10, #0x10]
ldr w10, [x10, #0x10]
.globl _n51_wifi_core_code_fffffff0080746a8
_n51_wifi_core_code_fffffff0080746a8:
// 0xfffffff0080746a8: ldr w11, [x11, #0x10]
ldr w11, [x11, #0x10]
.globl _n51_wifi_core_code_fffffff0080746ac
_n51_wifi_core_code_fffffff0080746ac:
// 0xfffffff0080746ac: ldr x12, [x19, #0x88]
ldr x12, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff0080746b0
_n51_wifi_core_code_fffffff0080746b0:
// 0xfffffff0080746b0: ldr w12, [x12, #0x10]
ldr w12, [x12, #0x10]
.globl _n51_wifi_core_code_fffffff0080746b4
_n51_wifi_core_code_fffffff0080746b4:
// 0xfffffff0080746b4: ldr w13, [sp, #0x54]
ldr w13, [sp, #0x54]
.globl _n51_wifi_core_code_fffffff0080746b8
_n51_wifi_core_code_fffffff0080746b8:
// 0xfffffff0080746b8: add x14, sp, #0x58
add x14, sp, #0x58
.globl _n51_wifi_core_code_fffffff0080746bc
_n51_wifi_core_code_fffffff0080746bc:
// 0xfffffff0080746bc: stp x13, x14, [sp, #0x38]
stp x13, x14, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff0080746c0
_n51_wifi_core_code_fffffff0080746c0:
// 0xfffffff0080746c0: stp x11, x12, [sp, #0x28]
stp x11, x12, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff0080746c4
_n51_wifi_core_code_fffffff0080746c4:
// 0xfffffff0080746c4: stp x9, x10, [sp, #0x18]
stp x9, x10, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff0080746c8
_n51_wifi_core_code_fffffff0080746c8:
// 0xfffffff0080746c8: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080746cc
_n51_wifi_core_code_fffffff0080746cc:
// 0xfffffff0080746cc: mov w8, #0x2d0
mov w8, #0x2d0
.globl _n51_wifi_core_code_fffffff0080746d0
_n51_wifi_core_code_fffffff0080746d0:
// 0xfffffff0080746d0: adrp x9, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080746d4
_n51_wifi_core_code_fffffff0080746d4:
// 0xfffffff0080746d4: add x9, x9, #0x13a
adrp x9, L_n51_commander_string_fffffff00725f13a@PAGE
add x9, x9, L_n51_commander_string_fffffff00725f13a@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080746d8
_n51_wifi_core_code_fffffff0080746d8:
// 0xfffffff0080746d8: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080746dc
_n51_wifi_core_code_fffffff0080746dc:
// 0xfffffff0080746dc: add x1, x1, #0x58b
adrp x1, L_n51_commander_string_fffffff00725f58b@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f58b@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080746e0
_n51_wifi_core_code_fffffff0080746e0:
// 0xfffffff0080746e0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff0080746e4
_n51_wifi_core_code_fffffff0080746e4:
// 0xfffffff0080746e4: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff0080746e8
_n51_wifi_core_code_fffffff0080746e8:
// 0xfffffff0080746e8: b #0xfffffff0080745b8
b _n51_wifi_core_code_fffffff0080745b8
.globl _n51_wifi_core_code_fffffff0080746ec
_n51_wifi_core_code_fffffff0080746ec:
// 0xfffffff0080746ec: cbz x2, #0xfffffff00807470c
cbz x2, _n51_wifi_core_code_fffffff00807470c
.globl _n51_wifi_core_code_fffffff0080746f0
_n51_wifi_core_code_fffffff0080746f0:
// 0xfffffff0080746f0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080746f4
_n51_wifi_core_code_fffffff0080746f4:
// 0xfffffff0080746f4: ldr w8, [x1, #0xac]
ldr w8, [x1, #0xac]
.globl _n51_wifi_core_code_fffffff0080746f8
_n51_wifi_core_code_fffffff0080746f8:
// 0xfffffff0080746f8: ubfx w8, w8, #3, #1
ubfx w8, w8, #3, #1
.globl _n51_wifi_core_code_fffffff0080746fc
_n51_wifi_core_code_fffffff0080746fc:
// 0xfffffff0080746fc: ldr w9, [x2]
ldr w9, [x2]
.globl _n51_wifi_core_code_fffffff008074700
_n51_wifi_core_code_fffffff008074700:
// 0xfffffff008074700: add w8, w8, w9
add w8, w8, w9
.globl _n51_wifi_core_code_fffffff008074704
_n51_wifi_core_code_fffffff008074704:
// 0xfffffff008074704: str w8, [x2]
str w8, [x2]
.globl _n51_wifi_core_code_fffffff008074708
_n51_wifi_core_code_fffffff008074708:
// 0xfffffff008074708: ret 
ret 
.globl _n51_wifi_core_code_fffffff00807470c
_n51_wifi_core_code_fffffff00807470c:
// 0xfffffff00807470c: mov w0, #2
mov w0, #2
.globl _n51_wifi_core_code_fffffff008074710
_n51_wifi_core_code_fffffff008074710:
// 0xfffffff008074710: ret 
ret 
.globl _n51_wifi_core_code_fffffff008074714
_n51_wifi_core_code_fffffff008074714:
// 0xfffffff008074714: sub sp, sp, #0xb0
sub sp, sp, #0xb0
.globl _n51_wifi_core_code_fffffff008074718
_n51_wifi_core_code_fffffff008074718:
// 0xfffffff008074718: stp x26, x25, [sp, #0x60]
stp x26, x25, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00807471c
_n51_wifi_core_code_fffffff00807471c:
// 0xfffffff00807471c: stp x24, x23, [sp, #0x70]
stp x24, x23, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008074720
_n51_wifi_core_code_fffffff008074720:
// 0xfffffff008074720: stp x22, x21, [sp, #0x80]
stp x22, x21, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008074724
_n51_wifi_core_code_fffffff008074724:
// 0xfffffff008074724: stp x20, x19, [sp, #0x90]
stp x20, x19, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008074728
_n51_wifi_core_code_fffffff008074728:
// 0xfffffff008074728: stp x29, x30, [sp, #0xa0]
stp x29, x30, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00807472c
_n51_wifi_core_code_fffffff00807472c:
// 0xfffffff00807472c: add x29, sp, #0xa0
add x29, sp, #0xa0
.globl _n51_wifi_core_code_fffffff008074730
_n51_wifi_core_code_fffffff008074730:
// 0xfffffff008074730: ldr x8, [x0, #0x68]
ldr x8, [x0, #0x68]
.globl _n51_wifi_core_code_fffffff008074734
_n51_wifi_core_code_fffffff008074734:
// 0xfffffff008074734: cbz x8, #0xfffffff0080748a4
cbz x8, _n51_wifi_core_code_fffffff0080748a4
.globl _n51_wifi_core_code_fffffff008074738
_n51_wifi_core_code_fffffff008074738:
// 0xfffffff008074738: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff00807473c
_n51_wifi_core_code_fffffff00807473c:
// 0xfffffff00807473c: ldr x8, [x0, #0x70]
ldr x8, [x0, #0x70]
.globl _n51_wifi_core_code_fffffff008074740
_n51_wifi_core_code_fffffff008074740:
// 0xfffffff008074740: cbz x8, #0xfffffff0080748a4
cbz x8, _n51_wifi_core_code_fffffff0080748a4
.globl _n51_wifi_core_code_fffffff008074744
_n51_wifi_core_code_fffffff008074744:
// 0xfffffff008074744: ldr x8, [x22, #0x78]
ldr x8, [x22, #0x78]
.globl _n51_wifi_core_code_fffffff008074748
_n51_wifi_core_code_fffffff008074748:
// 0xfffffff008074748: cbz x8, #0xfffffff0080748a4
cbz x8, _n51_wifi_core_code_fffffff0080748a4
.globl _n51_wifi_core_code_fffffff00807474c
_n51_wifi_core_code_fffffff00807474c:
// 0xfffffff00807474c: ldr x8, [x22, #0x80]
ldr x8, [x22, #0x80]
.globl _n51_wifi_core_code_fffffff008074750
_n51_wifi_core_code_fffffff008074750:
// 0xfffffff008074750: cbz x8, #0xfffffff0080748a4
cbz x8, _n51_wifi_core_code_fffffff0080748a4
.globl _n51_wifi_core_code_fffffff008074754
_n51_wifi_core_code_fffffff008074754:
// 0xfffffff008074754: ldr x8, [x22, #0x88]
ldr x8, [x22, #0x88]
.globl _n51_wifi_core_code_fffffff008074758
_n51_wifi_core_code_fffffff008074758:
// 0xfffffff008074758: cbz x8, #0xfffffff0080748a4
cbz x8, _n51_wifi_core_code_fffffff0080748a4
.globl _n51_wifi_core_code_fffffff00807475c
_n51_wifi_core_code_fffffff00807475c:
// 0xfffffff00807475c: ldr x8, [x22, #0xe0]
ldr x8, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074760
_n51_wifi_core_code_fffffff008074760:
// 0xfffffff008074760: cbz x8, #0xfffffff0080748a4
cbz x8, _n51_wifi_core_code_fffffff0080748a4
.globl _n51_wifi_core_code_fffffff008074764
_n51_wifi_core_code_fffffff008074764:
// 0xfffffff008074764: ldr x8, [x8, #0x138]
ldr x8, [x8, #0x138]
.globl _n51_wifi_core_code_fffffff008074768
_n51_wifi_core_code_fffffff008074768:
// 0xfffffff008074768: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00807476c
_n51_wifi_core_code_fffffff00807476c:
// 0xfffffff00807476c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff008074770
_n51_wifi_core_code_fffffff008074770:
// 0xfffffff008074770: b.lt #0xfffffff0080748a4
b.lt _n51_wifi_core_code_fffffff0080748a4
.globl _n51_wifi_core_code_fffffff008074774
_n51_wifi_core_code_fffffff008074774:
// 0xfffffff008074774: mov x21, x3
mov x21, x3
.globl _n51_wifi_core_code_fffffff008074778
_n51_wifi_core_code_fffffff008074778:
// 0xfffffff008074778: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff00807477c
_n51_wifi_core_code_fffffff00807477c:
// 0xfffffff00807477c: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff008074780
_n51_wifi_core_code_fffffff008074780:
// 0xfffffff008074780: ldr x0, [x22, #0x50]
ldr x0, [x22, #0x50]
.globl _n51_wifi_core_code_fffffff008074784
_n51_wifi_core_code_fffffff008074784:
// 0xfffffff008074784: sub x1, x29, #0x48
sub x1, x29, #0x48
.globl _n51_wifi_core_code_fffffff008074788
_n51_wifi_core_code_fffffff008074788:
// 0xfffffff008074788: bl #0xfffffff00775f214
bl _absolutetime_to_nanoseconds
.globl _n51_wifi_core_code_fffffff00807478c
_n51_wifi_core_code_fffffff00807478c:
// 0xfffffff00807478c: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074790
_n51_wifi_core_code_fffffff008074790:
// 0xfffffff008074790: ldrh w8, [x22, #0xf2]
ldrh w8, [x22, #0xf2]
.globl _n51_wifi_core_code_fffffff008074794
_n51_wifi_core_code_fffffff008074794:
// 0xfffffff008074794: ldur x9, [x29, #-0x48]
ldur x9, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff008074798
_n51_wifi_core_code_fffffff008074798:
// 0xfffffff008074798: lsr x10, x9, #9
lsr x10, x9, #9
.globl _n51_wifi_core_code_fffffff00807479c
_n51_wifi_core_code_fffffff00807479c:
// 0xfffffff00807479c: mov x11, #0x5a53
mov x11, #0x5a53
.globl _n51_wifi_core_code_fffffff0080747a0
_n51_wifi_core_code_fffffff0080747a0:
// 0xfffffff0080747a0: movk x11, #0xa09b, lsl #16
movk x11, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff0080747a4
_n51_wifi_core_code_fffffff0080747a4:
// 0xfffffff0080747a4: movk x11, #0xb82f, lsl #32
movk x11, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff0080747a8
_n51_wifi_core_code_fffffff0080747a8:
// 0xfffffff0080747a8: movk x11, #0x44, lsl #48
movk x11, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff0080747ac
_n51_wifi_core_code_fffffff0080747ac:
// 0xfffffff0080747ac: umulh x10, x10, x11
umulh x10, x10, x11
.globl _n51_wifi_core_code_fffffff0080747b0
_n51_wifi_core_code_fffffff0080747b0:
// 0xfffffff0080747b0: lsr x10, x10, #0xb
lsr x10, x10, #0xb
.globl _n51_wifi_core_code_fffffff0080747b4
_n51_wifi_core_code_fffffff0080747b4:
// 0xfffffff0080747b4: mov x11, #-0xca00
mov x11, #-0xca00
.globl _n51_wifi_core_code_fffffff0080747b8
_n51_wifi_core_code_fffffff0080747b8:
// 0xfffffff0080747b8: movk x11, #0xc465, lsl #16
movk x11, #0xc465, lsl #16
.globl _n51_wifi_core_code_fffffff0080747bc
_n51_wifi_core_code_fffffff0080747bc:
// 0xfffffff0080747bc: madd x9, x10, x11, x9
madd x9, x10, x11, x9
.globl _n51_wifi_core_code_fffffff0080747c0
_n51_wifi_core_code_fffffff0080747c0:
// 0xfffffff0080747c0: lsr x9, x9, #3
lsr x9, x9, #3
.globl _n51_wifi_core_code_fffffff0080747c4
_n51_wifi_core_code_fffffff0080747c4:
// 0xfffffff0080747c4: mov x11, #0xf7cf
mov x11, #0xf7cf
.globl _n51_wifi_core_code_fffffff0080747c8
_n51_wifi_core_code_fffffff0080747c8:
// 0xfffffff0080747c8: movk x11, #0xe353, lsl #16
movk x11, #0xe353, lsl #16
.globl _n51_wifi_core_code_fffffff0080747cc
_n51_wifi_core_code_fffffff0080747cc:
// 0xfffffff0080747cc: movk x11, #0x9ba5, lsl #32
movk x11, #0x9ba5, lsl #32
.globl _n51_wifi_core_code_fffffff0080747d0
_n51_wifi_core_code_fffffff0080747d0:
// 0xfffffff0080747d0: movk x11, #0x20c4, lsl #48
movk x11, #0x20c4, lsl #48
.globl _n51_wifi_core_code_fffffff0080747d4
_n51_wifi_core_code_fffffff0080747d4:
// 0xfffffff0080747d4: umulh x9, x9, x11
umulh x9, x9, x11
.globl _n51_wifi_core_code_fffffff0080747d8
_n51_wifi_core_code_fffffff0080747d8:
// 0xfffffff0080747d8: lsr x9, x9, #4
lsr x9, x9, #4
.globl _n51_wifi_core_code_fffffff0080747dc
_n51_wifi_core_code_fffffff0080747dc:
// 0xfffffff0080747dc: ldrb w11, [x22, #0xf4]
ldrb w11, [x22, #0xf4]
.globl _n51_wifi_core_code_fffffff0080747e0
_n51_wifi_core_code_fffffff0080747e0:
// 0xfffffff0080747e0: ldrb w12, [x22, #0xf5]
ldrb w12, [x22, #0xf5]
.globl _n51_wifi_core_code_fffffff0080747e4
_n51_wifi_core_code_fffffff0080747e4:
// 0xfffffff0080747e4: stp x11, x12, [sp, #0x18]
stp x11, x12, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff0080747e8
_n51_wifi_core_code_fffffff0080747e8:
// 0xfffffff0080747e8: stp x10, x9, [sp, #8]
stp x10, x9, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080747ec
_n51_wifi_core_code_fffffff0080747ec:
// 0xfffffff0080747ec: adrp x7, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080747f0
_n51_wifi_core_code_fffffff0080747f0:
// 0xfffffff0080747f0: add x7, x7, #0x5f4
adrp x7, L_n51_commander_string_fffffff00725f5f4@PAGE
add x7, x7, L_n51_commander_string_fffffff00725f5f4@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080747f4
_n51_wifi_core_code_fffffff0080747f4:
// 0xfffffff0080747f4: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff0080747f8
_n51_wifi_core_code_fffffff0080747f8:
// 0xfffffff0080747f8: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff0080747fc
_n51_wifi_core_code_fffffff0080747fc:
// 0xfffffff0080747fc: mov x5, x20
mov x5, x20
.globl _n51_wifi_core_code_fffffff008074800
_n51_wifi_core_code_fffffff008074800:
// 0xfffffff008074800: mov x6, x21
mov x6, x21
.globl _n51_wifi_core_code_fffffff008074804
_n51_wifi_core_code_fffffff008074804:
// 0xfffffff008074804: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff008074808
_n51_wifi_core_code_fffffff008074808:
// 0xfffffff008074808: bl #0xfffffff008030d24
bl _n51_wifi_core_code_fffffff008030d24
.globl _n51_wifi_core_code_fffffff00807480c
_n51_wifi_core_code_fffffff00807480c:
// 0xfffffff00807480c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008074810
_n51_wifi_core_code_fffffff008074810:
// 0xfffffff008074810: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074814
_n51_wifi_core_code_fffffff008074814:
// 0xfffffff008074814: add w5, w23, w20
add w5, w23, w20
.globl _n51_wifi_core_code_fffffff008074818
_n51_wifi_core_code_fffffff008074818:
// 0xfffffff008074818: sub w6, w21, w23
sub w6, w21, w23
.globl _n51_wifi_core_code_fffffff00807481c
_n51_wifi_core_code_fffffff00807481c:
// 0xfffffff00807481c: ldp x8, x9, [x22, #0x68]
ldp x8, x9, [x22, #0x68]
.globl _n51_wifi_core_code_fffffff008074820
_n51_wifi_core_code_fffffff008074820:
// 0xfffffff008074820: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008074824
_n51_wifi_core_code_fffffff008074824:
// 0xfffffff008074824: ldr w9, [x9, #0x10]
ldr w9, [x9, #0x10]
.globl _n51_wifi_core_code_fffffff008074828
_n51_wifi_core_code_fffffff008074828:
// 0xfffffff008074828: ldp x10, x11, [x22, #0x78]
ldp x10, x11, [x22, #0x78]
.globl _n51_wifi_core_code_fffffff00807482c
_n51_wifi_core_code_fffffff00807482c:
// 0xfffffff00807482c: ldr w10, [x10, #0x10]
ldr w10, [x10, #0x10]
.globl _n51_wifi_core_code_fffffff008074830
_n51_wifi_core_code_fffffff008074830:
// 0xfffffff008074830: ldr w11, [x11, #0x10]
ldr w11, [x11, #0x10]
.globl _n51_wifi_core_code_fffffff008074834
_n51_wifi_core_code_fffffff008074834:
// 0xfffffff008074834: ldr x12, [x22, #0x88]
ldr x12, [x22, #0x88]
.globl _n51_wifi_core_code_fffffff008074838
_n51_wifi_core_code_fffffff008074838:
// 0xfffffff008074838: ldr w12, [x12, #0x10]
ldr w12, [x12, #0x10]
.globl _n51_wifi_core_code_fffffff00807483c
_n51_wifi_core_code_fffffff00807483c:
// 0xfffffff00807483c: ldr w13, [x22, #0xa0]
ldr w13, [x22, #0xa0]
.globl _n51_wifi_core_code_fffffff008074840
_n51_wifi_core_code_fffffff008074840:
// 0xfffffff008074840: ldr w14, [x22, #0xa4]
ldr w14, [x22, #0xa4]
.globl _n51_wifi_core_code_fffffff008074844
_n51_wifi_core_code_fffffff008074844:
// 0xfffffff008074844: stp x13, x14, [sp, #0x28]
stp x13, x14, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008074848
_n51_wifi_core_code_fffffff008074848:
// 0xfffffff008074848: stp x11, x12, [sp, #0x18]
stp x11, x12, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff00807484c
_n51_wifi_core_code_fffffff00807484c:
// 0xfffffff00807484c: adrp x7, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074850
_n51_wifi_core_code_fffffff008074850:
// 0xfffffff008074850: add x7, x7, #0x637
adrp x7, L_n51_commander_string_fffffff00725f637@PAGE
add x7, x7, L_n51_commander_string_fffffff00725f637@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074854
_n51_wifi_core_code_fffffff008074854:
// 0xfffffff008074854: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008074858
_n51_wifi_core_code_fffffff008074858:
// 0xfffffff008074858: stp x9, x10, [sp, #8]
stp x9, x10, [sp, #8]
.globl _n51_wifi_core_code_fffffff00807485c
_n51_wifi_core_code_fffffff00807485c:
// 0xfffffff00807485c: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008074860
_n51_wifi_core_code_fffffff008074860:
// 0xfffffff008074860: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff008074864
_n51_wifi_core_code_fffffff008074864:
// 0xfffffff008074864: bl #0xfffffff008030d24
bl _n51_wifi_core_code_fffffff008030d24
.globl _n51_wifi_core_code_fffffff008074868
_n51_wifi_core_code_fffffff008074868:
// 0xfffffff008074868: add w25, w0, w23
add w25, w0, w23
.globl _n51_wifi_core_code_fffffff00807486c
_n51_wifi_core_code_fffffff00807486c:
// 0xfffffff00807486c: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff008074870
_n51_wifi_core_code_fffffff008074870:
// 0xfffffff008074870: add x8, x8, #0x9c8
adrp x8, L_n51_commander_const_fffffff0070439c8@PAGE
add x8, x8, L_n51_commander_const_fffffff0070439c8@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074874
_n51_wifi_core_code_fffffff008074874:
// 0xfffffff008074874: ldr x9, [x8, #0x10]
ldr x9, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008074878
_n51_wifi_core_code_fffffff008074878:
// 0xfffffff008074878: str x9, [sp, #0x50]
str x9, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00807487c
_n51_wifi_core_code_fffffff00807487c:
// 0xfffffff00807487c: ldr q0, [x8]
ldr q0, [x8]
.globl _n51_wifi_core_code_fffffff008074880
_n51_wifi_core_code_fffffff008074880:
// 0xfffffff008074880: str q0, [sp, #0x40]
str q0, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008074884
_n51_wifi_core_code_fffffff008074884:
// 0xfffffff008074884: mov w0, #0x3000
mov w0, #0x3000
.globl _n51_wifi_core_code_fffffff008074888
_n51_wifi_core_code_fffffff008074888:
// 0xfffffff008074888: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff00807488c
_n51_wifi_core_code_fffffff00807488c:
// 0xfffffff00807488c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008074890
_n51_wifi_core_code_fffffff008074890:
// 0xfffffff008074890: cbz x0, #0xfffffff0080748c8
cbz x0, _n51_wifi_core_code_fffffff0080748c8
.globl _n51_wifi_core_code_fffffff008074894
_n51_wifi_core_code_fffffff008074894:
// 0xfffffff008074894: str x23, [sp, #0x48]
str x23, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074898
_n51_wifi_core_code_fffffff008074898:
// 0xfffffff008074898: mov w8, #0x3000
mov w8, #0x3000
.globl _n51_wifi_core_code_fffffff00807489c
_n51_wifi_core_code_fffffff00807489c:
// 0xfffffff00807489c: mov x9, x23
mov x9, x23
.globl _n51_wifi_core_code_fffffff0080748a0
_n51_wifi_core_code_fffffff0080748a0:
// 0xfffffff0080748a0: b #0xfffffff0080748d8
b _n51_wifi_core_code_fffffff0080748d8
.globl _n51_wifi_core_code_fffffff0080748a4
_n51_wifi_core_code_fffffff0080748a4:
// 0xfffffff0080748a4: mov w25, #0
mov w25, #0
.globl _n51_wifi_core_code_fffffff0080748a8
_n51_wifi_core_code_fffffff0080748a8:
// 0xfffffff0080748a8: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff0080748ac
_n51_wifi_core_code_fffffff0080748ac:
// 0xfffffff0080748ac: ldp x29, x30, [sp, #0xa0]
ldp x29, x30, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff0080748b0
_n51_wifi_core_code_fffffff0080748b0:
// 0xfffffff0080748b0: ldp x20, x19, [sp, #0x90]
ldp x20, x19, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff0080748b4
_n51_wifi_core_code_fffffff0080748b4:
// 0xfffffff0080748b4: ldp x22, x21, [sp, #0x80]
ldp x22, x21, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff0080748b8
_n51_wifi_core_code_fffffff0080748b8:
// 0xfffffff0080748b8: ldp x24, x23, [sp, #0x70]
ldp x24, x23, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff0080748bc
_n51_wifi_core_code_fffffff0080748bc:
// 0xfffffff0080748bc: ldp x26, x25, [sp, #0x60]
ldp x26, x25, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff0080748c0
_n51_wifi_core_code_fffffff0080748c0:
// 0xfffffff0080748c0: add sp, sp, #0xb0
add sp, sp, #0xb0
.globl _n51_wifi_core_code_fffffff0080748c4
_n51_wifi_core_code_fffffff0080748c4:
// 0xfffffff0080748c4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080748c8
_n51_wifi_core_code_fffffff0080748c8:
// 0xfffffff0080748c8: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff0080748cc
_n51_wifi_core_code_fffffff0080748cc:
// 0xfffffff0080748cc: mov x24, #0
mov x24, #0
.globl _n51_wifi_core_code_fffffff0080748d0
_n51_wifi_core_code_fffffff0080748d0:
// 0xfffffff0080748d0: ldr x9, [sp, #0x48]
ldr x9, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff0080748d4
_n51_wifi_core_code_fffffff0080748d4:
// 0xfffffff0080748d4: cbz x9, #0xfffffff0080748e0
cbz x9, _n51_wifi_core_code_fffffff0080748e0
.globl _n51_wifi_core_code_fffffff0080748d8
_n51_wifi_core_code_fffffff0080748d8:
// 0xfffffff0080748d8: strb wzr, [x9]
strb wzr, [x9]
.globl _n51_wifi_core_code_fffffff0080748dc
_n51_wifi_core_code_fffffff0080748dc:
// 0xfffffff0080748dc: mov x24, x8
mov x24, x8
.globl _n51_wifi_core_code_fffffff0080748e0
_n51_wifi_core_code_fffffff0080748e0:
// 0xfffffff0080748e0: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff0080748e4
_n51_wifi_core_code_fffffff0080748e4:
// 0xfffffff0080748e4: add w5, w25, w20
add w5, w25, w20
.globl _n51_wifi_core_code_fffffff0080748e8
_n51_wifi_core_code_fffffff0080748e8:
// 0xfffffff0080748e8: sub w6, w21, w25
sub w6, w21, w25
.globl _n51_wifi_core_code_fffffff0080748ec
_n51_wifi_core_code_fffffff0080748ec:
// 0xfffffff0080748ec: adrp x7, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080748f0
_n51_wifi_core_code_fffffff0080748f0:
// 0xfffffff0080748f0: add x7, x7, #0x69e
adrp x7, L_n51_commander_string_fffffff00725f69e@PAGE
add x7, x7, L_n51_commander_string_fffffff00725f69e@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080748f4
_n51_wifi_core_code_fffffff0080748f4:
// 0xfffffff0080748f4: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff0080748f8
_n51_wifi_core_code_fffffff0080748f8:
// 0xfffffff0080748f8: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff0080748fc
_n51_wifi_core_code_fffffff0080748fc:
// 0xfffffff0080748fc: bl #0xfffffff008030d24
bl _n51_wifi_core_code_fffffff008030d24
.globl _n51_wifi_core_code_fffffff008074900
_n51_wifi_core_code_fffffff008074900:
// 0xfffffff008074900: add w26, w0, w25
add w26, w0, w25
.globl _n51_wifi_core_code_fffffff008074904
_n51_wifi_core_code_fffffff008074904:
// 0xfffffff008074904: ldr x0, [x22, #0x70]
ldr x0, [x22, #0x70]
.globl _n51_wifi_core_code_fffffff008074908
_n51_wifi_core_code_fffffff008074908:
// 0xfffffff008074908: adr x1, #0xfffffff00807506c
adrp x1, _n51_wifi_core_code_fffffff00807506c@PAGE
add x1, x1, _n51_wifi_core_code_fffffff00807506c@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807490c
_n51_wifi_core_code_fffffff00807490c:
// 0xfffffff00807490c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008074910
_n51_wifi_core_code_fffffff008074910:
// 0xfffffff008074910: add x3, sp, #0x40
add x3, sp, #0x40
.globl _n51_wifi_core_code_fffffff008074914
_n51_wifi_core_code_fffffff008074914:
// 0xfffffff008074914: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008074918
_n51_wifi_core_code_fffffff008074918:
// 0xfffffff008074918: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff00807491c
_n51_wifi_core_code_fffffff00807491c:
// 0xfffffff00807491c: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074920
_n51_wifi_core_code_fffffff008074920:
// 0xfffffff008074920: cbz x19, #0xfffffff008074980
cbz x19, _n51_wifi_core_code_fffffff008074980
.globl _n51_wifi_core_code_fffffff008074924
_n51_wifi_core_code_fffffff008074924:
// 0xfffffff008074924: cbz x8, #0xfffffff0080749e4
cbz x8, _n51_wifi_core_code_fffffff0080749e4
.globl _n51_wifi_core_code_fffffff008074928
_n51_wifi_core_code_fffffff008074928:
// 0xfffffff008074928: add x9, x19, w20, uxtw
add x9, x19, w20, uxtw
.globl _n51_wifi_core_code_fffffff00807492c
_n51_wifi_core_code_fffffff00807492c:
// 0xfffffff00807492c: adds x1, x9, w26, uxtw
adds x1, x9, w26, uxtw
.globl _n51_wifi_core_code_fffffff008074930
_n51_wifi_core_code_fffffff008074930:
// 0xfffffff008074930: b.eq #0xfffffff0080749e4
b.eq _n51_wifi_core_code_fffffff0080749e4
.globl _n51_wifi_core_code_fffffff008074934
_n51_wifi_core_code_fffffff008074934:
// 0xfffffff008074934: sub w9, w21, w26
sub w9, w21, w26
.globl _n51_wifi_core_code_fffffff008074938
_n51_wifi_core_code_fffffff008074938:
// 0xfffffff008074938: ldr w10, [sp, #0x50]
ldr w10, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00807493c
_n51_wifi_core_code_fffffff00807493c:
// 0xfffffff00807493c: cmp w9, w10
cmp w9, w10
.globl _n51_wifi_core_code_fffffff008074940
_n51_wifi_core_code_fffffff008074940:
// 0xfffffff008074940: csel w9, w9, w10, lt
csel w9, w9, w10, lt
.globl _n51_wifi_core_code_fffffff008074944
_n51_wifi_core_code_fffffff008074944:
// 0xfffffff008074944: sxtw x25, w9
sxtw x25, w9
.globl _n51_wifi_core_code_fffffff008074948
_n51_wifi_core_code_fffffff008074948:
// 0xfffffff008074948: mov x10, #-0x2000000001
mov x10, #-0x2000000001
.globl _n51_wifi_core_code_fffffff00807494c
_n51_wifi_core_code_fffffff00807494c:
// 0xfffffff00807494c: cmp x1, x10
cmp x1, x10
.globl _n51_wifi_core_code_fffffff008074950
_n51_wifi_core_code_fffffff008074950:
// 0xfffffff008074950: b.hi #0xfffffff0080749bc
b.hi _n51_wifi_core_code_fffffff0080749bc
.globl _n51_wifi_core_code_fffffff008074954
_n51_wifi_core_code_fffffff008074954:
// 0xfffffff008074954: add x9, x1, w9, sxtw
add x9, x1, w9, sxtw
.globl _n51_wifi_core_code_fffffff008074958
_n51_wifi_core_code_fffffff008074958:
// 0xfffffff008074958: mov x10, #-0x2000000000
mov x10, #-0x2000000000
.globl _n51_wifi_core_code_fffffff00807495c
_n51_wifi_core_code_fffffff00807495c:
// 0xfffffff00807495c: cmp x9, x10
cmp x9, x10
.globl _n51_wifi_core_code_fffffff008074960
_n51_wifi_core_code_fffffff008074960:
// 0xfffffff008074960: b.hs #0xfffffff0080749bc
b.hs _n51_wifi_core_code_fffffff0080749bc
.globl _n51_wifi_core_code_fffffff008074964
_n51_wifi_core_code_fffffff008074964:
// 0xfffffff008074964: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008074968
_n51_wifi_core_code_fffffff008074968:
// 0xfffffff008074968: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff00807496c
_n51_wifi_core_code_fffffff00807496c:
// 0xfffffff00807496c: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff008074970
_n51_wifi_core_code_fffffff008074970:
// 0xfffffff008074970: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074974
_n51_wifi_core_code_fffffff008074974:
// 0xfffffff008074974: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074978
_n51_wifi_core_code_fffffff008074978:
// 0xfffffff008074978: cbnz w0, #0xfffffff0080749e4
cbnz w0, _n51_wifi_core_code_fffffff0080749e4
.globl _n51_wifi_core_code_fffffff00807497c
_n51_wifi_core_code_fffffff00807497c:
// 0xfffffff00807497c: b #0xfffffff0080749e0
b _n51_wifi_core_code_fffffff0080749e0
.globl _n51_wifi_core_code_fffffff008074980
_n51_wifi_core_code_fffffff008074980:
// 0xfffffff008074980: cbz x8, #0xfffffff0080749e4
cbz x8, _n51_wifi_core_code_fffffff0080749e4
.globl _n51_wifi_core_code_fffffff008074984
_n51_wifi_core_code_fffffff008074984:
// 0xfffffff008074984: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074988
_n51_wifi_core_code_fffffff008074988:
// 0xfffffff008074988: cbz x0, #0xfffffff0080749b4
cbz x0, _n51_wifi_core_code_fffffff0080749b4
.globl _n51_wifi_core_code_fffffff00807498c
_n51_wifi_core_code_fffffff00807498c:
// 0xfffffff00807498c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074990
_n51_wifi_core_code_fffffff008074990:
// 0xfffffff008074990: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008074994
_n51_wifi_core_code_fffffff008074994:
// 0xfffffff008074994: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff008074998
_n51_wifi_core_code_fffffff008074998:
// 0xfffffff008074998: b.lt #0xfffffff0080749b4
b.lt _n51_wifi_core_code_fffffff0080749b4
.globl _n51_wifi_core_code_fffffff00807499c
_n51_wifi_core_code_fffffff00807499c:
// 0xfffffff00807499c: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff0080749a0
_n51_wifi_core_code_fffffff0080749a0:
// 0xfffffff0080749a0: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff0080749a4
_n51_wifi_core_code_fffffff0080749a4:
// 0xfffffff0080749a4: add x2, x2, #0x382
adrp x2, L_n51_commander_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_commander_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080749a8
_n51_wifi_core_code_fffffff0080749a8:
// 0xfffffff0080749a8: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff0080749ac
_n51_wifi_core_code_fffffff0080749ac:
// 0xfffffff0080749ac: bl #0xfffffff007f69ba0
bl _n51_wifi_log_native_fffffff005f56df8
.globl _n51_wifi_core_code_fffffff0080749b0
_n51_wifi_core_code_fffffff0080749b0:
// 0xfffffff0080749b0: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff0080749b4
_n51_wifi_core_code_fffffff0080749b4:
// 0xfffffff0080749b4: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff0080749b8
_n51_wifi_core_code_fffffff0080749b8:
// 0xfffffff0080749b8: b #0xfffffff0080749e4
b _n51_wifi_core_code_fffffff0080749e4
.globl _n51_wifi_core_code_fffffff0080749bc
_n51_wifi_core_code_fffffff0080749bc:
// 0xfffffff0080749bc: mov w9, w20
mov w9, w20
.globl _n51_wifi_core_code_fffffff0080749c0
_n51_wifi_core_code_fffffff0080749c0:
// 0xfffffff0080749c0: mov w10, w26
mov w10, w26
.globl _n51_wifi_core_code_fffffff0080749c4
_n51_wifi_core_code_fffffff0080749c4:
// 0xfffffff0080749c4: add x9, x19, x9
add x9, x19, x9
.globl _n51_wifi_core_code_fffffff0080749c8
_n51_wifi_core_code_fffffff0080749c8:
// 0xfffffff0080749c8: add x0, x9, x10
add x0, x9, x10
.globl _n51_wifi_core_code_fffffff0080749cc
_n51_wifi_core_code_fffffff0080749cc:
// 0xfffffff0080749cc: mov x1, x8
mov x1, x8
.globl _n51_wifi_core_code_fffffff0080749d0
_n51_wifi_core_code_fffffff0080749d0:
// 0xfffffff0080749d0: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff0080749d4
_n51_wifi_core_code_fffffff0080749d4:
// 0xfffffff0080749d4: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff0080749d8
_n51_wifi_core_code_fffffff0080749d8:
// 0xfffffff0080749d8: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff0080749dc
_n51_wifi_core_code_fffffff0080749dc:
// 0xfffffff0080749dc: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff0080749e0
_n51_wifi_core_code_fffffff0080749e0:
// 0xfffffff0080749e0: add w26, w25, w26
add w26, w25, w26
.globl _n51_wifi_core_code_fffffff0080749e4
_n51_wifi_core_code_fffffff0080749e4:
// 0xfffffff0080749e4: str wzr, [sp, #0x50]
str wzr, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080749e8
_n51_wifi_core_code_fffffff0080749e8:
// 0xfffffff0080749e8: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff0080749ec
_n51_wifi_core_code_fffffff0080749ec:
// 0xfffffff0080749ec: add w5, w26, w20
add w5, w26, w20
.globl _n51_wifi_core_code_fffffff0080749f0
_n51_wifi_core_code_fffffff0080749f0:
// 0xfffffff0080749f0: sub w6, w21, w26
sub w6, w21, w26
.globl _n51_wifi_core_code_fffffff0080749f4
_n51_wifi_core_code_fffffff0080749f4:
// 0xfffffff0080749f4: adrp x7, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080749f8
_n51_wifi_core_code_fffffff0080749f8:
// 0xfffffff0080749f8: add x7, x7, #0x6af
adrp x7, L_n51_commander_string_fffffff00725f6af@PAGE
add x7, x7, L_n51_commander_string_fffffff00725f6af@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080749fc
_n51_wifi_core_code_fffffff0080749fc:
// 0xfffffff0080749fc: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008074a00
_n51_wifi_core_code_fffffff008074a00:
// 0xfffffff008074a00: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff008074a04
_n51_wifi_core_code_fffffff008074a04:
// 0xfffffff008074a04: bl #0xfffffff008030d24
bl _n51_wifi_core_code_fffffff008030d24
.globl _n51_wifi_core_code_fffffff008074a08
_n51_wifi_core_code_fffffff008074a08:
// 0xfffffff008074a08: add w26, w0, w26
add w26, w0, w26
.globl _n51_wifi_core_code_fffffff008074a0c
_n51_wifi_core_code_fffffff008074a0c:
// 0xfffffff008074a0c: ldr x0, [x22, #0x78]
ldr x0, [x22, #0x78]
.globl _n51_wifi_core_code_fffffff008074a10
_n51_wifi_core_code_fffffff008074a10:
// 0xfffffff008074a10: adr x1, #0xfffffff00807506c
adrp x1, _n51_wifi_core_code_fffffff00807506c@PAGE
add x1, x1, _n51_wifi_core_code_fffffff00807506c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074a14
_n51_wifi_core_code_fffffff008074a14:
// 0xfffffff008074a14: nop 
nop 
.globl _n51_wifi_core_code_fffffff008074a18
_n51_wifi_core_code_fffffff008074a18:
// 0xfffffff008074a18: add x3, sp, #0x40
add x3, sp, #0x40
.globl _n51_wifi_core_code_fffffff008074a1c
_n51_wifi_core_code_fffffff008074a1c:
// 0xfffffff008074a1c: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008074a20
_n51_wifi_core_code_fffffff008074a20:
// 0xfffffff008074a20: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff008074a24
_n51_wifi_core_code_fffffff008074a24:
// 0xfffffff008074a24: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074a28
_n51_wifi_core_code_fffffff008074a28:
// 0xfffffff008074a28: cbz x19, #0xfffffff008074a88
cbz x19, _n51_wifi_core_code_fffffff008074a88
.globl _n51_wifi_core_code_fffffff008074a2c
_n51_wifi_core_code_fffffff008074a2c:
// 0xfffffff008074a2c: cbz x8, #0xfffffff008074aec
cbz x8, _n51_wifi_core_code_fffffff008074aec
.globl _n51_wifi_core_code_fffffff008074a30
_n51_wifi_core_code_fffffff008074a30:
// 0xfffffff008074a30: add x9, x19, w20, uxtw
add x9, x19, w20, uxtw
.globl _n51_wifi_core_code_fffffff008074a34
_n51_wifi_core_code_fffffff008074a34:
// 0xfffffff008074a34: adds x1, x9, w26, uxtw
adds x1, x9, w26, uxtw
.globl _n51_wifi_core_code_fffffff008074a38
_n51_wifi_core_code_fffffff008074a38:
// 0xfffffff008074a38: b.eq #0xfffffff008074aec
b.eq _n51_wifi_core_code_fffffff008074aec
.globl _n51_wifi_core_code_fffffff008074a3c
_n51_wifi_core_code_fffffff008074a3c:
// 0xfffffff008074a3c: sub w9, w21, w26
sub w9, w21, w26
.globl _n51_wifi_core_code_fffffff008074a40
_n51_wifi_core_code_fffffff008074a40:
// 0xfffffff008074a40: ldr w10, [sp, #0x50]
ldr w10, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008074a44
_n51_wifi_core_code_fffffff008074a44:
// 0xfffffff008074a44: cmp w9, w10
cmp w9, w10
.globl _n51_wifi_core_code_fffffff008074a48
_n51_wifi_core_code_fffffff008074a48:
// 0xfffffff008074a48: csel w9, w9, w10, lt
csel w9, w9, w10, lt
.globl _n51_wifi_core_code_fffffff008074a4c
_n51_wifi_core_code_fffffff008074a4c:
// 0xfffffff008074a4c: sxtw x25, w9
sxtw x25, w9
.globl _n51_wifi_core_code_fffffff008074a50
_n51_wifi_core_code_fffffff008074a50:
// 0xfffffff008074a50: mov x10, #-0x2000000001
mov x10, #-0x2000000001
.globl _n51_wifi_core_code_fffffff008074a54
_n51_wifi_core_code_fffffff008074a54:
// 0xfffffff008074a54: cmp x1, x10
cmp x1, x10
.globl _n51_wifi_core_code_fffffff008074a58
_n51_wifi_core_code_fffffff008074a58:
// 0xfffffff008074a58: b.hi #0xfffffff008074ac4
b.hi _n51_wifi_core_code_fffffff008074ac4
.globl _n51_wifi_core_code_fffffff008074a5c
_n51_wifi_core_code_fffffff008074a5c:
// 0xfffffff008074a5c: add x9, x1, w9, sxtw
add x9, x1, w9, sxtw
.globl _n51_wifi_core_code_fffffff008074a60
_n51_wifi_core_code_fffffff008074a60:
// 0xfffffff008074a60: mov x10, #-0x2000000000
mov x10, #-0x2000000000
.globl _n51_wifi_core_code_fffffff008074a64
_n51_wifi_core_code_fffffff008074a64:
// 0xfffffff008074a64: cmp x9, x10
cmp x9, x10
.globl _n51_wifi_core_code_fffffff008074a68
_n51_wifi_core_code_fffffff008074a68:
// 0xfffffff008074a68: b.hs #0xfffffff008074ac4
b.hs _n51_wifi_core_code_fffffff008074ac4
.globl _n51_wifi_core_code_fffffff008074a6c
_n51_wifi_core_code_fffffff008074a6c:
// 0xfffffff008074a6c: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008074a70
_n51_wifi_core_code_fffffff008074a70:
// 0xfffffff008074a70: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff008074a74
_n51_wifi_core_code_fffffff008074a74:
// 0xfffffff008074a74: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff008074a78
_n51_wifi_core_code_fffffff008074a78:
// 0xfffffff008074a78: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074a7c
_n51_wifi_core_code_fffffff008074a7c:
// 0xfffffff008074a7c: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074a80
_n51_wifi_core_code_fffffff008074a80:
// 0xfffffff008074a80: cbnz w0, #0xfffffff008074aec
cbnz w0, _n51_wifi_core_code_fffffff008074aec
.globl _n51_wifi_core_code_fffffff008074a84
_n51_wifi_core_code_fffffff008074a84:
// 0xfffffff008074a84: b #0xfffffff008074ae8
b _n51_wifi_core_code_fffffff008074ae8
.globl _n51_wifi_core_code_fffffff008074a88
_n51_wifi_core_code_fffffff008074a88:
// 0xfffffff008074a88: cbz x8, #0xfffffff008074aec
cbz x8, _n51_wifi_core_code_fffffff008074aec
.globl _n51_wifi_core_code_fffffff008074a8c
_n51_wifi_core_code_fffffff008074a8c:
// 0xfffffff008074a8c: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074a90
_n51_wifi_core_code_fffffff008074a90:
// 0xfffffff008074a90: cbz x0, #0xfffffff008074abc
cbz x0, _n51_wifi_core_code_fffffff008074abc
.globl _n51_wifi_core_code_fffffff008074a94
_n51_wifi_core_code_fffffff008074a94:
// 0xfffffff008074a94: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074a98
_n51_wifi_core_code_fffffff008074a98:
// 0xfffffff008074a98: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008074a9c
_n51_wifi_core_code_fffffff008074a9c:
// 0xfffffff008074a9c: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff008074aa0
_n51_wifi_core_code_fffffff008074aa0:
// 0xfffffff008074aa0: b.lt #0xfffffff008074abc
b.lt _n51_wifi_core_code_fffffff008074abc
.globl _n51_wifi_core_code_fffffff008074aa4
_n51_wifi_core_code_fffffff008074aa4:
// 0xfffffff008074aa4: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008074aa8
_n51_wifi_core_code_fffffff008074aa8:
// 0xfffffff008074aa8: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff008074aac
_n51_wifi_core_code_fffffff008074aac:
// 0xfffffff008074aac: add x2, x2, #0x382
adrp x2, L_n51_commander_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_commander_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074ab0
_n51_wifi_core_code_fffffff008074ab0:
// 0xfffffff008074ab0: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008074ab4
_n51_wifi_core_code_fffffff008074ab4:
// 0xfffffff008074ab4: bl #0xfffffff007f69ba0
bl _n51_wifi_log_native_fffffff005f56df8
.globl _n51_wifi_core_code_fffffff008074ab8
_n51_wifi_core_code_fffffff008074ab8:
// 0xfffffff008074ab8: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074abc
_n51_wifi_core_code_fffffff008074abc:
// 0xfffffff008074abc: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074ac0
_n51_wifi_core_code_fffffff008074ac0:
// 0xfffffff008074ac0: b #0xfffffff008074aec
b _n51_wifi_core_code_fffffff008074aec
.globl _n51_wifi_core_code_fffffff008074ac4
_n51_wifi_core_code_fffffff008074ac4:
// 0xfffffff008074ac4: mov w9, w20
mov w9, w20
.globl _n51_wifi_core_code_fffffff008074ac8
_n51_wifi_core_code_fffffff008074ac8:
// 0xfffffff008074ac8: mov w10, w26
mov w10, w26
.globl _n51_wifi_core_code_fffffff008074acc
_n51_wifi_core_code_fffffff008074acc:
// 0xfffffff008074acc: add x9, x19, x9
add x9, x19, x9
.globl _n51_wifi_core_code_fffffff008074ad0
_n51_wifi_core_code_fffffff008074ad0:
// 0xfffffff008074ad0: add x0, x9, x10
add x0, x9, x10
.globl _n51_wifi_core_code_fffffff008074ad4
_n51_wifi_core_code_fffffff008074ad4:
// 0xfffffff008074ad4: mov x1, x8
mov x1, x8
.globl _n51_wifi_core_code_fffffff008074ad8
_n51_wifi_core_code_fffffff008074ad8:
// 0xfffffff008074ad8: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff008074adc
_n51_wifi_core_code_fffffff008074adc:
// 0xfffffff008074adc: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff008074ae0
_n51_wifi_core_code_fffffff008074ae0:
// 0xfffffff008074ae0: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074ae4
_n51_wifi_core_code_fffffff008074ae4:
// 0xfffffff008074ae4: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074ae8
_n51_wifi_core_code_fffffff008074ae8:
// 0xfffffff008074ae8: add w26, w25, w26
add w26, w25, w26
.globl _n51_wifi_core_code_fffffff008074aec
_n51_wifi_core_code_fffffff008074aec:
// 0xfffffff008074aec: str wzr, [sp, #0x50]
str wzr, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008074af0
_n51_wifi_core_code_fffffff008074af0:
// 0xfffffff008074af0: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074af4
_n51_wifi_core_code_fffffff008074af4:
// 0xfffffff008074af4: add w5, w26, w20
add w5, w26, w20
.globl _n51_wifi_core_code_fffffff008074af8
_n51_wifi_core_code_fffffff008074af8:
// 0xfffffff008074af8: sub w6, w21, w26
sub w6, w21, w26
.globl _n51_wifi_core_code_fffffff008074afc
_n51_wifi_core_code_fffffff008074afc:
// 0xfffffff008074afc: adrp x7, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074b00
_n51_wifi_core_code_fffffff008074b00:
// 0xfffffff008074b00: add x7, x7, #0x6c1
adrp x7, L_n51_commander_string_fffffff00725f6c1@PAGE
add x7, x7, L_n51_commander_string_fffffff00725f6c1@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074b04
_n51_wifi_core_code_fffffff008074b04:
// 0xfffffff008074b04: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008074b08
_n51_wifi_core_code_fffffff008074b08:
// 0xfffffff008074b08: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff008074b0c
_n51_wifi_core_code_fffffff008074b0c:
// 0xfffffff008074b0c: bl #0xfffffff008030d24
bl _n51_wifi_core_code_fffffff008030d24
.globl _n51_wifi_core_code_fffffff008074b10
_n51_wifi_core_code_fffffff008074b10:
// 0xfffffff008074b10: add w26, w0, w26
add w26, w0, w26
.globl _n51_wifi_core_code_fffffff008074b14
_n51_wifi_core_code_fffffff008074b14:
// 0xfffffff008074b14: ldr x0, [x22, #0x80]
ldr x0, [x22, #0x80]
.globl _n51_wifi_core_code_fffffff008074b18
_n51_wifi_core_code_fffffff008074b18:
// 0xfffffff008074b18: adr x1, #0xfffffff00807506c
adrp x1, _n51_wifi_core_code_fffffff00807506c@PAGE
add x1, x1, _n51_wifi_core_code_fffffff00807506c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074b1c
_n51_wifi_core_code_fffffff008074b1c:
// 0xfffffff008074b1c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008074b20
_n51_wifi_core_code_fffffff008074b20:
// 0xfffffff008074b20: add x3, sp, #0x40
add x3, sp, #0x40
.globl _n51_wifi_core_code_fffffff008074b24
_n51_wifi_core_code_fffffff008074b24:
// 0xfffffff008074b24: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008074b28
_n51_wifi_core_code_fffffff008074b28:
// 0xfffffff008074b28: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff008074b2c
_n51_wifi_core_code_fffffff008074b2c:
// 0xfffffff008074b2c: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074b30
_n51_wifi_core_code_fffffff008074b30:
// 0xfffffff008074b30: cbz x19, #0xfffffff008074b90
cbz x19, _n51_wifi_core_code_fffffff008074b90
.globl _n51_wifi_core_code_fffffff008074b34
_n51_wifi_core_code_fffffff008074b34:
// 0xfffffff008074b34: cbz x8, #0xfffffff008074bf4
cbz x8, _n51_wifi_core_code_fffffff008074bf4
.globl _n51_wifi_core_code_fffffff008074b38
_n51_wifi_core_code_fffffff008074b38:
// 0xfffffff008074b38: add x9, x19, w20, uxtw
add x9, x19, w20, uxtw
.globl _n51_wifi_core_code_fffffff008074b3c
_n51_wifi_core_code_fffffff008074b3c:
// 0xfffffff008074b3c: adds x1, x9, w26, uxtw
adds x1, x9, w26, uxtw
.globl _n51_wifi_core_code_fffffff008074b40
_n51_wifi_core_code_fffffff008074b40:
// 0xfffffff008074b40: b.eq #0xfffffff008074bf4
b.eq _n51_wifi_core_code_fffffff008074bf4
.globl _n51_wifi_core_code_fffffff008074b44
_n51_wifi_core_code_fffffff008074b44:
// 0xfffffff008074b44: sub w9, w21, w26
sub w9, w21, w26
.globl _n51_wifi_core_code_fffffff008074b48
_n51_wifi_core_code_fffffff008074b48:
// 0xfffffff008074b48: ldr w10, [sp, #0x50]
ldr w10, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008074b4c
_n51_wifi_core_code_fffffff008074b4c:
// 0xfffffff008074b4c: cmp w9, w10
cmp w9, w10
.globl _n51_wifi_core_code_fffffff008074b50
_n51_wifi_core_code_fffffff008074b50:
// 0xfffffff008074b50: csel w9, w9, w10, lt
csel w9, w9, w10, lt
.globl _n51_wifi_core_code_fffffff008074b54
_n51_wifi_core_code_fffffff008074b54:
// 0xfffffff008074b54: sxtw x25, w9
sxtw x25, w9
.globl _n51_wifi_core_code_fffffff008074b58
_n51_wifi_core_code_fffffff008074b58:
// 0xfffffff008074b58: mov x10, #-0x2000000001
mov x10, #-0x2000000001
.globl _n51_wifi_core_code_fffffff008074b5c
_n51_wifi_core_code_fffffff008074b5c:
// 0xfffffff008074b5c: cmp x1, x10
cmp x1, x10
.globl _n51_wifi_core_code_fffffff008074b60
_n51_wifi_core_code_fffffff008074b60:
// 0xfffffff008074b60: b.hi #0xfffffff008074bcc
b.hi _n51_wifi_core_code_fffffff008074bcc
.globl _n51_wifi_core_code_fffffff008074b64
_n51_wifi_core_code_fffffff008074b64:
// 0xfffffff008074b64: add x9, x1, w9, sxtw
add x9, x1, w9, sxtw
.globl _n51_wifi_core_code_fffffff008074b68
_n51_wifi_core_code_fffffff008074b68:
// 0xfffffff008074b68: mov x10, #-0x2000000000
mov x10, #-0x2000000000
.globl _n51_wifi_core_code_fffffff008074b6c
_n51_wifi_core_code_fffffff008074b6c:
// 0xfffffff008074b6c: cmp x9, x10
cmp x9, x10
.globl _n51_wifi_core_code_fffffff008074b70
_n51_wifi_core_code_fffffff008074b70:
// 0xfffffff008074b70: b.hs #0xfffffff008074bcc
b.hs _n51_wifi_core_code_fffffff008074bcc
.globl _n51_wifi_core_code_fffffff008074b74
_n51_wifi_core_code_fffffff008074b74:
// 0xfffffff008074b74: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008074b78
_n51_wifi_core_code_fffffff008074b78:
// 0xfffffff008074b78: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff008074b7c
_n51_wifi_core_code_fffffff008074b7c:
// 0xfffffff008074b7c: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff008074b80
_n51_wifi_core_code_fffffff008074b80:
// 0xfffffff008074b80: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074b84
_n51_wifi_core_code_fffffff008074b84:
// 0xfffffff008074b84: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074b88
_n51_wifi_core_code_fffffff008074b88:
// 0xfffffff008074b88: cbnz w0, #0xfffffff008074bf4
cbnz w0, _n51_wifi_core_code_fffffff008074bf4
.globl _n51_wifi_core_code_fffffff008074b8c
_n51_wifi_core_code_fffffff008074b8c:
// 0xfffffff008074b8c: b #0xfffffff008074bf0
b _n51_wifi_core_code_fffffff008074bf0
.globl _n51_wifi_core_code_fffffff008074b90
_n51_wifi_core_code_fffffff008074b90:
// 0xfffffff008074b90: cbz x8, #0xfffffff008074bf4
cbz x8, _n51_wifi_core_code_fffffff008074bf4
.globl _n51_wifi_core_code_fffffff008074b94
_n51_wifi_core_code_fffffff008074b94:
// 0xfffffff008074b94: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074b98
_n51_wifi_core_code_fffffff008074b98:
// 0xfffffff008074b98: cbz x0, #0xfffffff008074bc4
cbz x0, _n51_wifi_core_code_fffffff008074bc4
.globl _n51_wifi_core_code_fffffff008074b9c
_n51_wifi_core_code_fffffff008074b9c:
// 0xfffffff008074b9c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074ba0
_n51_wifi_core_code_fffffff008074ba0:
// 0xfffffff008074ba0: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008074ba4
_n51_wifi_core_code_fffffff008074ba4:
// 0xfffffff008074ba4: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff008074ba8
_n51_wifi_core_code_fffffff008074ba8:
// 0xfffffff008074ba8: b.lt #0xfffffff008074bc4
b.lt _n51_wifi_core_code_fffffff008074bc4
.globl _n51_wifi_core_code_fffffff008074bac
_n51_wifi_core_code_fffffff008074bac:
// 0xfffffff008074bac: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008074bb0
_n51_wifi_core_code_fffffff008074bb0:
// 0xfffffff008074bb0: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff008074bb4
_n51_wifi_core_code_fffffff008074bb4:
// 0xfffffff008074bb4: add x2, x2, #0x382
adrp x2, L_n51_commander_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_commander_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074bb8
_n51_wifi_core_code_fffffff008074bb8:
// 0xfffffff008074bb8: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008074bbc
_n51_wifi_core_code_fffffff008074bbc:
// 0xfffffff008074bbc: bl #0xfffffff007f69ba0
bl _n51_wifi_log_native_fffffff005f56df8
.globl _n51_wifi_core_code_fffffff008074bc0
_n51_wifi_core_code_fffffff008074bc0:
// 0xfffffff008074bc0: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074bc4
_n51_wifi_core_code_fffffff008074bc4:
// 0xfffffff008074bc4: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074bc8
_n51_wifi_core_code_fffffff008074bc8:
// 0xfffffff008074bc8: b #0xfffffff008074bf4
b _n51_wifi_core_code_fffffff008074bf4
.globl _n51_wifi_core_code_fffffff008074bcc
_n51_wifi_core_code_fffffff008074bcc:
// 0xfffffff008074bcc: mov w9, w20
mov w9, w20
.globl _n51_wifi_core_code_fffffff008074bd0
_n51_wifi_core_code_fffffff008074bd0:
// 0xfffffff008074bd0: mov w10, w26
mov w10, w26
.globl _n51_wifi_core_code_fffffff008074bd4
_n51_wifi_core_code_fffffff008074bd4:
// 0xfffffff008074bd4: add x9, x19, x9
add x9, x19, x9
.globl _n51_wifi_core_code_fffffff008074bd8
_n51_wifi_core_code_fffffff008074bd8:
// 0xfffffff008074bd8: add x0, x9, x10
add x0, x9, x10
.globl _n51_wifi_core_code_fffffff008074bdc
_n51_wifi_core_code_fffffff008074bdc:
// 0xfffffff008074bdc: mov x1, x8
mov x1, x8
.globl _n51_wifi_core_code_fffffff008074be0
_n51_wifi_core_code_fffffff008074be0:
// 0xfffffff008074be0: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff008074be4
_n51_wifi_core_code_fffffff008074be4:
// 0xfffffff008074be4: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff008074be8
_n51_wifi_core_code_fffffff008074be8:
// 0xfffffff008074be8: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074bec
_n51_wifi_core_code_fffffff008074bec:
// 0xfffffff008074bec: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074bf0
_n51_wifi_core_code_fffffff008074bf0:
// 0xfffffff008074bf0: add w26, w25, w26
add w26, w25, w26
.globl _n51_wifi_core_code_fffffff008074bf4
_n51_wifi_core_code_fffffff008074bf4:
// 0xfffffff008074bf4: str wzr, [sp, #0x50]
str wzr, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008074bf8
_n51_wifi_core_code_fffffff008074bf8:
// 0xfffffff008074bf8: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074bfc
_n51_wifi_core_code_fffffff008074bfc:
// 0xfffffff008074bfc: add w5, w26, w20
add w5, w26, w20
.globl _n51_wifi_core_code_fffffff008074c00
_n51_wifi_core_code_fffffff008074c00:
// 0xfffffff008074c00: sub w6, w21, w26
sub w6, w21, w26
.globl _n51_wifi_core_code_fffffff008074c04
_n51_wifi_core_code_fffffff008074c04:
// 0xfffffff008074c04: adrp x7, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074c08
_n51_wifi_core_code_fffffff008074c08:
// 0xfffffff008074c08: add x7, x7, #0x6d1
adrp x7, L_n51_commander_string_fffffff00725f6d1@PAGE
add x7, x7, L_n51_commander_string_fffffff00725f6d1@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074c0c
_n51_wifi_core_code_fffffff008074c0c:
// 0xfffffff008074c0c: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008074c10
_n51_wifi_core_code_fffffff008074c10:
// 0xfffffff008074c10: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff008074c14
_n51_wifi_core_code_fffffff008074c14:
// 0xfffffff008074c14: bl #0xfffffff008030d24
bl _n51_wifi_core_code_fffffff008030d24
.globl _n51_wifi_core_code_fffffff008074c18
_n51_wifi_core_code_fffffff008074c18:
// 0xfffffff008074c18: add w26, w0, w26
add w26, w0, w26
.globl _n51_wifi_core_code_fffffff008074c1c
_n51_wifi_core_code_fffffff008074c1c:
// 0xfffffff008074c1c: ldr x0, [x22, #0x88]
ldr x0, [x22, #0x88]
.globl _n51_wifi_core_code_fffffff008074c20
_n51_wifi_core_code_fffffff008074c20:
// 0xfffffff008074c20: adr x1, #0xfffffff00807506c
adrp x1, _n51_wifi_core_code_fffffff00807506c@PAGE
add x1, x1, _n51_wifi_core_code_fffffff00807506c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074c24
_n51_wifi_core_code_fffffff008074c24:
// 0xfffffff008074c24: nop 
nop 
.globl _n51_wifi_core_code_fffffff008074c28
_n51_wifi_core_code_fffffff008074c28:
// 0xfffffff008074c28: add x3, sp, #0x40
add x3, sp, #0x40
.globl _n51_wifi_core_code_fffffff008074c2c
_n51_wifi_core_code_fffffff008074c2c:
// 0xfffffff008074c2c: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008074c30
_n51_wifi_core_code_fffffff008074c30:
// 0xfffffff008074c30: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff008074c34
_n51_wifi_core_code_fffffff008074c34:
// 0xfffffff008074c34: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074c38
_n51_wifi_core_code_fffffff008074c38:
// 0xfffffff008074c38: cbz x19, #0xfffffff008074c98
cbz x19, _n51_wifi_core_code_fffffff008074c98
.globl _n51_wifi_core_code_fffffff008074c3c
_n51_wifi_core_code_fffffff008074c3c:
// 0xfffffff008074c3c: cbz x8, #0xfffffff008074cfc
cbz x8, _n51_wifi_core_code_fffffff008074cfc
.globl _n51_wifi_core_code_fffffff008074c40
_n51_wifi_core_code_fffffff008074c40:
// 0xfffffff008074c40: add x9, x19, w20, uxtw
add x9, x19, w20, uxtw
.globl _n51_wifi_core_code_fffffff008074c44
_n51_wifi_core_code_fffffff008074c44:
// 0xfffffff008074c44: adds x1, x9, w26, uxtw
adds x1, x9, w26, uxtw
.globl _n51_wifi_core_code_fffffff008074c48
_n51_wifi_core_code_fffffff008074c48:
// 0xfffffff008074c48: b.eq #0xfffffff008074cfc
b.eq _n51_wifi_core_code_fffffff008074cfc
.globl _n51_wifi_core_code_fffffff008074c4c
_n51_wifi_core_code_fffffff008074c4c:
// 0xfffffff008074c4c: sub w9, w21, w26
sub w9, w21, w26
.globl _n51_wifi_core_code_fffffff008074c50
_n51_wifi_core_code_fffffff008074c50:
// 0xfffffff008074c50: ldr w10, [sp, #0x50]
ldr w10, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008074c54
_n51_wifi_core_code_fffffff008074c54:
// 0xfffffff008074c54: cmp w9, w10
cmp w9, w10
.globl _n51_wifi_core_code_fffffff008074c58
_n51_wifi_core_code_fffffff008074c58:
// 0xfffffff008074c58: csel w9, w9, w10, lt
csel w9, w9, w10, lt
.globl _n51_wifi_core_code_fffffff008074c5c
_n51_wifi_core_code_fffffff008074c5c:
// 0xfffffff008074c5c: sxtw x25, w9
sxtw x25, w9
.globl _n51_wifi_core_code_fffffff008074c60
_n51_wifi_core_code_fffffff008074c60:
// 0xfffffff008074c60: mov x10, #-0x2000000001
mov x10, #-0x2000000001
.globl _n51_wifi_core_code_fffffff008074c64
_n51_wifi_core_code_fffffff008074c64:
// 0xfffffff008074c64: cmp x1, x10
cmp x1, x10
.globl _n51_wifi_core_code_fffffff008074c68
_n51_wifi_core_code_fffffff008074c68:
// 0xfffffff008074c68: b.hi #0xfffffff008074cd4
b.hi _n51_wifi_core_code_fffffff008074cd4
.globl _n51_wifi_core_code_fffffff008074c6c
_n51_wifi_core_code_fffffff008074c6c:
// 0xfffffff008074c6c: add x9, x1, w9, sxtw
add x9, x1, w9, sxtw
.globl _n51_wifi_core_code_fffffff008074c70
_n51_wifi_core_code_fffffff008074c70:
// 0xfffffff008074c70: mov x10, #-0x2000000000
mov x10, #-0x2000000000
.globl _n51_wifi_core_code_fffffff008074c74
_n51_wifi_core_code_fffffff008074c74:
// 0xfffffff008074c74: cmp x9, x10
cmp x9, x10
.globl _n51_wifi_core_code_fffffff008074c78
_n51_wifi_core_code_fffffff008074c78:
// 0xfffffff008074c78: b.hs #0xfffffff008074cd4
b.hs _n51_wifi_core_code_fffffff008074cd4
.globl _n51_wifi_core_code_fffffff008074c7c
_n51_wifi_core_code_fffffff008074c7c:
// 0xfffffff008074c7c: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008074c80
_n51_wifi_core_code_fffffff008074c80:
// 0xfffffff008074c80: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff008074c84
_n51_wifi_core_code_fffffff008074c84:
// 0xfffffff008074c84: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff008074c88
_n51_wifi_core_code_fffffff008074c88:
// 0xfffffff008074c88: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074c8c
_n51_wifi_core_code_fffffff008074c8c:
// 0xfffffff008074c8c: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074c90
_n51_wifi_core_code_fffffff008074c90:
// 0xfffffff008074c90: cbnz w0, #0xfffffff008074cfc
cbnz w0, _n51_wifi_core_code_fffffff008074cfc
.globl _n51_wifi_core_code_fffffff008074c94
_n51_wifi_core_code_fffffff008074c94:
// 0xfffffff008074c94: b #0xfffffff008074cf8
b _n51_wifi_core_code_fffffff008074cf8
.globl _n51_wifi_core_code_fffffff008074c98
_n51_wifi_core_code_fffffff008074c98:
// 0xfffffff008074c98: cbz x8, #0xfffffff008074cfc
cbz x8, _n51_wifi_core_code_fffffff008074cfc
.globl _n51_wifi_core_code_fffffff008074c9c
_n51_wifi_core_code_fffffff008074c9c:
// 0xfffffff008074c9c: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074ca0
_n51_wifi_core_code_fffffff008074ca0:
// 0xfffffff008074ca0: cbz x0, #0xfffffff008074ccc
cbz x0, _n51_wifi_core_code_fffffff008074ccc
.globl _n51_wifi_core_code_fffffff008074ca4
_n51_wifi_core_code_fffffff008074ca4:
// 0xfffffff008074ca4: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074ca8
_n51_wifi_core_code_fffffff008074ca8:
// 0xfffffff008074ca8: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008074cac
_n51_wifi_core_code_fffffff008074cac:
// 0xfffffff008074cac: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff008074cb0
_n51_wifi_core_code_fffffff008074cb0:
// 0xfffffff008074cb0: b.lt #0xfffffff008074ccc
b.lt _n51_wifi_core_code_fffffff008074ccc
.globl _n51_wifi_core_code_fffffff008074cb4
_n51_wifi_core_code_fffffff008074cb4:
// 0xfffffff008074cb4: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008074cb8
_n51_wifi_core_code_fffffff008074cb8:
// 0xfffffff008074cb8: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff008074cbc
_n51_wifi_core_code_fffffff008074cbc:
// 0xfffffff008074cbc: add x2, x2, #0x382
adrp x2, L_n51_commander_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_commander_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074cc0
_n51_wifi_core_code_fffffff008074cc0:
// 0xfffffff008074cc0: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008074cc4
_n51_wifi_core_code_fffffff008074cc4:
// 0xfffffff008074cc4: bl #0xfffffff007f69ba0
bl _n51_wifi_log_native_fffffff005f56df8
.globl _n51_wifi_core_code_fffffff008074cc8
_n51_wifi_core_code_fffffff008074cc8:
// 0xfffffff008074cc8: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074ccc
_n51_wifi_core_code_fffffff008074ccc:
// 0xfffffff008074ccc: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074cd0
_n51_wifi_core_code_fffffff008074cd0:
// 0xfffffff008074cd0: b #0xfffffff008074cfc
b _n51_wifi_core_code_fffffff008074cfc
.globl _n51_wifi_core_code_fffffff008074cd4
_n51_wifi_core_code_fffffff008074cd4:
// 0xfffffff008074cd4: mov w9, w20
mov w9, w20
.globl _n51_wifi_core_code_fffffff008074cd8
_n51_wifi_core_code_fffffff008074cd8:
// 0xfffffff008074cd8: mov w10, w26
mov w10, w26
.globl _n51_wifi_core_code_fffffff008074cdc
_n51_wifi_core_code_fffffff008074cdc:
// 0xfffffff008074cdc: add x9, x19, x9
add x9, x19, x9
.globl _n51_wifi_core_code_fffffff008074ce0
_n51_wifi_core_code_fffffff008074ce0:
// 0xfffffff008074ce0: add x0, x9, x10
add x0, x9, x10
.globl _n51_wifi_core_code_fffffff008074ce4
_n51_wifi_core_code_fffffff008074ce4:
// 0xfffffff008074ce4: mov x1, x8
mov x1, x8
.globl _n51_wifi_core_code_fffffff008074ce8
_n51_wifi_core_code_fffffff008074ce8:
// 0xfffffff008074ce8: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff008074cec
_n51_wifi_core_code_fffffff008074cec:
// 0xfffffff008074cec: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff008074cf0
_n51_wifi_core_code_fffffff008074cf0:
// 0xfffffff008074cf0: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074cf4
_n51_wifi_core_code_fffffff008074cf4:
// 0xfffffff008074cf4: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074cf8
_n51_wifi_core_code_fffffff008074cf8:
// 0xfffffff008074cf8: add w26, w25, w26
add w26, w25, w26
.globl _n51_wifi_core_code_fffffff008074cfc
_n51_wifi_core_code_fffffff008074cfc:
// 0xfffffff008074cfc: str wzr, [sp, #0x50]
str wzr, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008074d00
_n51_wifi_core_code_fffffff008074d00:
// 0xfffffff008074d00: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074d04
_n51_wifi_core_code_fffffff008074d04:
// 0xfffffff008074d04: add w5, w26, w20
add w5, w26, w20
.globl _n51_wifi_core_code_fffffff008074d08
_n51_wifi_core_code_fffffff008074d08:
// 0xfffffff008074d08: sub w6, w21, w26
sub w6, w21, w26
.globl _n51_wifi_core_code_fffffff008074d0c
_n51_wifi_core_code_fffffff008074d0c:
// 0xfffffff008074d0c: adrp x7, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008074d10
_n51_wifi_core_code_fffffff008074d10:
// 0xfffffff008074d10: add x7, x7, #0x6e4
adrp x7, L_n51_commander_string_fffffff00725f6e4@PAGE
add x7, x7, L_n51_commander_string_fffffff00725f6e4@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074d14
_n51_wifi_core_code_fffffff008074d14:
// 0xfffffff008074d14: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008074d18
_n51_wifi_core_code_fffffff008074d18:
// 0xfffffff008074d18: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff008074d1c
_n51_wifi_core_code_fffffff008074d1c:
// 0xfffffff008074d1c: bl #0xfffffff008030d24
bl _n51_wifi_core_code_fffffff008030d24
.globl _n51_wifi_core_code_fffffff008074d20
_n51_wifi_core_code_fffffff008074d20:
// 0xfffffff008074d20: add w25, w0, w26
add w25, w0, w26
.globl _n51_wifi_core_code_fffffff008074d24
_n51_wifi_core_code_fffffff008074d24:
// 0xfffffff008074d24: ldr x0, [x22, #0x68]
ldr x0, [x22, #0x68]
.globl _n51_wifi_core_code_fffffff008074d28
_n51_wifi_core_code_fffffff008074d28:
// 0xfffffff008074d28: adr x1, #0xfffffff00807506c
adrp x1, _n51_wifi_core_code_fffffff00807506c@PAGE
add x1, x1, _n51_wifi_core_code_fffffff00807506c@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074d2c
_n51_wifi_core_code_fffffff008074d2c:
// 0xfffffff008074d2c: nop 
nop 
.globl _n51_wifi_core_code_fffffff008074d30
_n51_wifi_core_code_fffffff008074d30:
// 0xfffffff008074d30: add x3, sp, #0x40
add x3, sp, #0x40
.globl _n51_wifi_core_code_fffffff008074d34
_n51_wifi_core_code_fffffff008074d34:
// 0xfffffff008074d34: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008074d38
_n51_wifi_core_code_fffffff008074d38:
// 0xfffffff008074d38: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff008074d3c
_n51_wifi_core_code_fffffff008074d3c:
// 0xfffffff008074d3c: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074d40
_n51_wifi_core_code_fffffff008074d40:
// 0xfffffff008074d40: cbz x19, #0xfffffff008074da0
cbz x19, _n51_wifi_core_code_fffffff008074da0
.globl _n51_wifi_core_code_fffffff008074d44
_n51_wifi_core_code_fffffff008074d44:
// 0xfffffff008074d44: cbz x8, #0xfffffff008074e04
cbz x8, _n51_wifi_core_code_fffffff008074e04
.globl _n51_wifi_core_code_fffffff008074d48
_n51_wifi_core_code_fffffff008074d48:
// 0xfffffff008074d48: add x9, x19, w20, uxtw
add x9, x19, w20, uxtw
.globl _n51_wifi_core_code_fffffff008074d4c
_n51_wifi_core_code_fffffff008074d4c:
// 0xfffffff008074d4c: adds x1, x9, w25, uxtw
adds x1, x9, w25, uxtw
.globl _n51_wifi_core_code_fffffff008074d50
_n51_wifi_core_code_fffffff008074d50:
// 0xfffffff008074d50: b.eq #0xfffffff008074e04
b.eq _n51_wifi_core_code_fffffff008074e04
.globl _n51_wifi_core_code_fffffff008074d54
_n51_wifi_core_code_fffffff008074d54:
// 0xfffffff008074d54: sub w9, w21, w25
sub w9, w21, w25
.globl _n51_wifi_core_code_fffffff008074d58
_n51_wifi_core_code_fffffff008074d58:
// 0xfffffff008074d58: ldr w10, [sp, #0x50]
ldr w10, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008074d5c
_n51_wifi_core_code_fffffff008074d5c:
// 0xfffffff008074d5c: cmp w9, w10
cmp w9, w10
.globl _n51_wifi_core_code_fffffff008074d60
_n51_wifi_core_code_fffffff008074d60:
// 0xfffffff008074d60: csel w9, w9, w10, lt
csel w9, w9, w10, lt
.globl _n51_wifi_core_code_fffffff008074d64
_n51_wifi_core_code_fffffff008074d64:
// 0xfffffff008074d64: sxtw x21, w9
sxtw x21, w9
.globl _n51_wifi_core_code_fffffff008074d68
_n51_wifi_core_code_fffffff008074d68:
// 0xfffffff008074d68: mov x10, #-0x2000000001
mov x10, #-0x2000000001
.globl _n51_wifi_core_code_fffffff008074d6c
_n51_wifi_core_code_fffffff008074d6c:
// 0xfffffff008074d6c: cmp x1, x10
cmp x1, x10
.globl _n51_wifi_core_code_fffffff008074d70
_n51_wifi_core_code_fffffff008074d70:
// 0xfffffff008074d70: b.hi #0xfffffff008074ddc
b.hi _n51_wifi_core_code_fffffff008074ddc
.globl _n51_wifi_core_code_fffffff008074d74
_n51_wifi_core_code_fffffff008074d74:
// 0xfffffff008074d74: add x9, x1, w9, sxtw
add x9, x1, w9, sxtw
.globl _n51_wifi_core_code_fffffff008074d78
_n51_wifi_core_code_fffffff008074d78:
// 0xfffffff008074d78: mov x10, #-0x2000000000
mov x10, #-0x2000000000
.globl _n51_wifi_core_code_fffffff008074d7c
_n51_wifi_core_code_fffffff008074d7c:
// 0xfffffff008074d7c: cmp x9, x10
cmp x9, x10
.globl _n51_wifi_core_code_fffffff008074d80
_n51_wifi_core_code_fffffff008074d80:
// 0xfffffff008074d80: b.hs #0xfffffff008074ddc
b.hs _n51_wifi_core_code_fffffff008074ddc
.globl _n51_wifi_core_code_fffffff008074d84
_n51_wifi_core_code_fffffff008074d84:
// 0xfffffff008074d84: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff008074d88
_n51_wifi_core_code_fffffff008074d88:
// 0xfffffff008074d88: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff008074d8c
_n51_wifi_core_code_fffffff008074d8c:
// 0xfffffff008074d8c: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff008074d90
_n51_wifi_core_code_fffffff008074d90:
// 0xfffffff008074d90: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074d94
_n51_wifi_core_code_fffffff008074d94:
// 0xfffffff008074d94: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074d98
_n51_wifi_core_code_fffffff008074d98:
// 0xfffffff008074d98: cbnz w0, #0xfffffff008074e04
cbnz w0, _n51_wifi_core_code_fffffff008074e04
.globl _n51_wifi_core_code_fffffff008074d9c
_n51_wifi_core_code_fffffff008074d9c:
// 0xfffffff008074d9c: b #0xfffffff008074e00
b _n51_wifi_core_code_fffffff008074e00
.globl _n51_wifi_core_code_fffffff008074da0
_n51_wifi_core_code_fffffff008074da0:
// 0xfffffff008074da0: cbz x8, #0xfffffff008074e04
cbz x8, _n51_wifi_core_code_fffffff008074e04
.globl _n51_wifi_core_code_fffffff008074da4
_n51_wifi_core_code_fffffff008074da4:
// 0xfffffff008074da4: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff008074da8
_n51_wifi_core_code_fffffff008074da8:
// 0xfffffff008074da8: cbz x0, #0xfffffff008074dd4
cbz x0, _n51_wifi_core_code_fffffff008074dd4
.globl _n51_wifi_core_code_fffffff008074dac
_n51_wifi_core_code_fffffff008074dac:
// 0xfffffff008074dac: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008074db0
_n51_wifi_core_code_fffffff008074db0:
// 0xfffffff008074db0: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff008074db4
_n51_wifi_core_code_fffffff008074db4:
// 0xfffffff008074db4: cmp w9, #5
cmp w9, #5
.globl _n51_wifi_core_code_fffffff008074db8
_n51_wifi_core_code_fffffff008074db8:
// 0xfffffff008074db8: b.lt #0xfffffff008074dd4
b.lt _n51_wifi_core_code_fffffff008074dd4
.globl _n51_wifi_core_code_fffffff008074dbc
_n51_wifi_core_code_fffffff008074dbc:
// 0xfffffff008074dbc: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008074dc0
_n51_wifi_core_code_fffffff008074dc0:
// 0xfffffff008074dc0: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff008074dc4
_n51_wifi_core_code_fffffff008074dc4:
// 0xfffffff008074dc4: add x2, x2, #0x382
adrp x2, L_n51_commander_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_commander_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074dc8
_n51_wifi_core_code_fffffff008074dc8:
// 0xfffffff008074dc8: mov w1, #5
mov w1, #5
.globl _n51_wifi_core_code_fffffff008074dcc
_n51_wifi_core_code_fffffff008074dcc:
// 0xfffffff008074dcc: bl #0xfffffff007f69ba0
bl _n51_wifi_log_native_fffffff005f56df8
.globl _n51_wifi_core_code_fffffff008074dd0
_n51_wifi_core_code_fffffff008074dd0:
// 0xfffffff008074dd0: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074dd4
_n51_wifi_core_code_fffffff008074dd4:
// 0xfffffff008074dd4: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074dd8
_n51_wifi_core_code_fffffff008074dd8:
// 0xfffffff008074dd8: b #0xfffffff008074e04
b _n51_wifi_core_code_fffffff008074e04
.globl _n51_wifi_core_code_fffffff008074ddc
_n51_wifi_core_code_fffffff008074ddc:
// 0xfffffff008074ddc: mov w9, w20
mov w9, w20
.globl _n51_wifi_core_code_fffffff008074de0
_n51_wifi_core_code_fffffff008074de0:
// 0xfffffff008074de0: mov w10, w25
mov w10, w25
.globl _n51_wifi_core_code_fffffff008074de4
_n51_wifi_core_code_fffffff008074de4:
// 0xfffffff008074de4: add x9, x19, x9
add x9, x19, x9
.globl _n51_wifi_core_code_fffffff008074de8
_n51_wifi_core_code_fffffff008074de8:
// 0xfffffff008074de8: add x0, x9, x10
add x0, x9, x10
.globl _n51_wifi_core_code_fffffff008074dec
_n51_wifi_core_code_fffffff008074dec:
// 0xfffffff008074dec: mov x1, x8
mov x1, x8
.globl _n51_wifi_core_code_fffffff008074df0
_n51_wifi_core_code_fffffff008074df0:
// 0xfffffff008074df0: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff008074df4
_n51_wifi_core_code_fffffff008074df4:
// 0xfffffff008074df4: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff008074df8
_n51_wifi_core_code_fffffff008074df8:
// 0xfffffff008074df8: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008074dfc
_n51_wifi_core_code_fffffff008074dfc:
// 0xfffffff008074dfc: strb wzr, [x8]
strb wzr, [x8]
.globl _n51_wifi_core_code_fffffff008074e00
_n51_wifi_core_code_fffffff008074e00:
// 0xfffffff008074e00: add w25, w21, w25
add w25, w21, w25
.globl _n51_wifi_core_code_fffffff008074e04
_n51_wifi_core_code_fffffff008074e04:
// 0xfffffff008074e04: str wzr, [sp, #0x50]
str wzr, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008074e08
_n51_wifi_core_code_fffffff008074e08:
// 0xfffffff008074e08: cbz x23, #0xfffffff0080748a8
cbz x23, _n51_wifi_core_code_fffffff0080748a8
.globl _n51_wifi_core_code_fffffff008074e0c
_n51_wifi_core_code_fffffff008074e0c:
// 0xfffffff008074e0c: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008074e10
_n51_wifi_core_code_fffffff008074e10:
// 0xfffffff008074e10: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff008074e14
_n51_wifi_core_code_fffffff008074e14:
// 0xfffffff008074e14: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff008074e18
_n51_wifi_core_code_fffffff008074e18:
// 0xfffffff008074e18: b #0xfffffff0080748a8
b _n51_wifi_core_code_fffffff0080748a8
.globl _n51_wifi_core_code_fffffff008074e1c
_n51_wifi_core_code_fffffff008074e1c:
// 0xfffffff008074e1c: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff008074e20
_n51_wifi_core_code_fffffff008074e20:
// 0xfffffff008074e20: stp x28, x27, [sp, #0x20]
stp x28, x27, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008074e24
_n51_wifi_core_code_fffffff008074e24:
// 0xfffffff008074e24: stp x26, x25, [sp, #0x30]
stp x26, x25, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008074e28
_n51_wifi_core_code_fffffff008074e28:
// 0xfffffff008074e28: stp x24, x23, [sp, #0x40]
stp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008074e2c
_n51_wifi_core_code_fffffff008074e2c:
// 0xfffffff008074e2c: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008074e30
_n51_wifi_core_code_fffffff008074e30:
// 0xfffffff008074e30: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008074e34
_n51_wifi_core_code_fffffff008074e34:
// 0xfffffff008074e34: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008074e38
_n51_wifi_core_code_fffffff008074e38:
// 0xfffffff008074e38: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff008074e3c
_n51_wifi_core_code_fffffff008074e3c:
// 0xfffffff008074e3c: mov x20, x7
mov x20, x7
.globl _n51_wifi_core_code_fffffff008074e40
_n51_wifi_core_code_fffffff008074e40:
// 0xfffffff008074e40: mov x25, x6
mov x25, x6
.globl _n51_wifi_core_code_fffffff008074e44
_n51_wifi_core_code_fffffff008074e44:
// 0xfffffff008074e44: mov x26, x5
mov x26, x5
.globl _n51_wifi_core_code_fffffff008074e48
_n51_wifi_core_code_fffffff008074e48:
// 0xfffffff008074e48: str x4, [sp, #0x18]
str x4, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff008074e4c
_n51_wifi_core_code_fffffff008074e4c:
// 0xfffffff008074e4c: mov x27, x3
mov x27, x3
.globl _n51_wifi_core_code_fffffff008074e50
_n51_wifi_core_code_fffffff008074e50:
// 0xfffffff008074e50: mov x23, x2
mov x23, x2
.globl _n51_wifi_core_code_fffffff008074e54
_n51_wifi_core_code_fffffff008074e54:
// 0xfffffff008074e54: mov x22, x1
mov x22, x1
.globl _n51_wifi_core_code_fffffff008074e58
_n51_wifi_core_code_fffffff008074e58:
// 0xfffffff008074e58: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008074e5c
_n51_wifi_core_code_fffffff008074e5c:
// 0xfffffff008074e5c: ldrh w21, [x3, #8]
ldrh w21, [x3, #8]
.globl _n51_wifi_core_code_fffffff008074e60
_n51_wifi_core_code_fffffff008074e60:
// 0xfffffff008074e60: ldr x0, [x1, #8]
ldr x0, [x1, #8]
.globl _n51_wifi_core_code_fffffff008074e64
_n51_wifi_core_code_fffffff008074e64:
// 0xfffffff008074e64: cbz x0, #0xfffffff008074e78
cbz x0, _n51_wifi_core_code_fffffff008074e78
.globl _n51_wifi_core_code_fffffff008074e68
_n51_wifi_core_code_fffffff008074e68:
// 0xfffffff008074e68: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff008074e6c
_n51_wifi_core_code_fffffff008074e6c:
// 0xfffffff008074e6c: add x24, x0, #1
add x24, x0, #1
.globl _n51_wifi_core_code_fffffff008074e70
_n51_wifi_core_code_fffffff008074e70:
// 0xfffffff008074e70: add x21, x24, x21
add x21, x24, x21
.globl _n51_wifi_core_code_fffffff008074e74
_n51_wifi_core_code_fffffff008074e74:
// 0xfffffff008074e74: b #0xfffffff008074e7c
b _n51_wifi_core_code_fffffff008074e7c
.globl _n51_wifi_core_code_fffffff008074e78
_n51_wifi_core_code_fffffff008074e78:
// 0xfffffff008074e78: mov w24, #0
mov w24, #0
.globl _n51_wifi_core_code_fffffff008074e7c
_n51_wifi_core_code_fffffff008074e7c:
// 0xfffffff008074e7c: ldr x8, [x19, #0xb8]
ldr x8, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff008074e80
_n51_wifi_core_code_fffffff008074e80:
// 0xfffffff008074e80: add x9, x21, #0x10
add x9, x21, #0x10
.globl _n51_wifi_core_code_fffffff008074e84
_n51_wifi_core_code_fffffff008074e84:
// 0xfffffff008074e84: str x9, [x8, #0x30]
str x9, [x8, #0x30]
.globl _n51_wifi_core_code_fffffff008074e88
_n51_wifi_core_code_fffffff008074e88:
// 0xfffffff008074e88: add x0, x19, #0x48
add x0, x19, #0x48
.globl _n51_wifi_core_code_fffffff008074e8c
_n51_wifi_core_code_fffffff008074e8c:
// 0xfffffff008074e8c: mov w2, #0x28
mov w2, #0x28
.globl _n51_wifi_core_code_fffffff008074e90
_n51_wifi_core_code_fffffff008074e90:
// 0xfffffff008074e90: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008074e94
_n51_wifi_core_code_fffffff008074e94:
// 0xfffffff008074e94: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff008074e98
_n51_wifi_core_code_fffffff008074e98:
// 0xfffffff008074e98: str wzr, [x19, #0x70]
str wzr, [x19, #0x70]
.globl _n51_wifi_core_code_fffffff008074e9c
_n51_wifi_core_code_fffffff008074e9c:
// 0xfffffff008074e9c: ldr x1, [x22, #8]
ldr x1, [x22, #8]
.globl _n51_wifi_core_code_fffffff008074ea0
_n51_wifi_core_code_fffffff008074ea0:
// 0xfffffff008074ea0: cbz x1, #0xfffffff008074ed8
cbz x1, _n51_wifi_core_code_fffffff008074ed8
.globl _n51_wifi_core_code_fffffff008074ea4
_n51_wifi_core_code_fffffff008074ea4:
// 0xfffffff008074ea4: ldr x8, [x19, #0xb8]
ldr x8, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff008074ea8
_n51_wifi_core_code_fffffff008074ea8:
// 0xfffffff008074ea8: ldr x9, [x8, #0x28]
ldr x9, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008074eac
_n51_wifi_core_code_fffffff008074eac:
// 0xfffffff008074eac: ldr w8, [x8, #0x38]
ldr w8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff008074eb0
_n51_wifi_core_code_fffffff008074eb0:
// 0xfffffff008074eb0: add x8, x9, x8
add x8, x9, x8
.globl _n51_wifi_core_code_fffffff008074eb4
_n51_wifi_core_code_fffffff008074eb4:
// 0xfffffff008074eb4: add x0, x8, #0x10
add x0, x8, #0x10
.globl _n51_wifi_core_code_fffffff008074eb8
_n51_wifi_core_code_fffffff008074eb8:
// 0xfffffff008074eb8: mov x3, #-1
mov x3, #-1
.globl _n51_wifi_core_code_fffffff008074ebc
_n51_wifi_core_code_fffffff008074ebc:
// 0xfffffff008074ebc: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff008074ec0
_n51_wifi_core_code_fffffff008074ec0:
// 0xfffffff008074ec0: bl #0xfffffff00771c6d4
bl ___strlcpy_chk
.globl _n51_wifi_core_code_fffffff008074ec4
_n51_wifi_core_code_fffffff008074ec4:
// 0xfffffff008074ec4: ldr x28, [x22, #8]
ldr x28, [x22, #8]
.globl _n51_wifi_core_code_fffffff008074ec8
_n51_wifi_core_code_fffffff008074ec8:
// 0xfffffff008074ec8: mov x0, x28
mov x0, x28
.globl _n51_wifi_core_code_fffffff008074ecc
_n51_wifi_core_code_fffffff008074ecc:
// 0xfffffff008074ecc: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff008074ed0
_n51_wifi_core_code_fffffff008074ed0:
// 0xfffffff008074ed0: add x8, x0, #0x11
add x8, x0, #0x11
.globl _n51_wifi_core_code_fffffff008074ed4
_n51_wifi_core_code_fffffff008074ed4:
// 0xfffffff008074ed4: b #0xfffffff008074ee0
b _n51_wifi_core_code_fffffff008074ee0
.globl _n51_wifi_core_code_fffffff008074ed8
_n51_wifi_core_code_fffffff008074ed8:
// 0xfffffff008074ed8: mov x28, #0
mov x28, #0
.globl _n51_wifi_core_code_fffffff008074edc
_n51_wifi_core_code_fffffff008074edc:
// 0xfffffff008074edc: mov w8, #0x10
mov w8, #0x10
.globl _n51_wifi_core_code_fffffff008074ee0
_n51_wifi_core_code_fffffff008074ee0:
// 0xfffffff008074ee0: ldrh w2, [x27, #8]
ldrh w2, [x27, #8]
.globl _n51_wifi_core_code_fffffff008074ee4
_n51_wifi_core_code_fffffff008074ee4:
// 0xfffffff008074ee4: cbz x2, #0xfffffff008074f0c
cbz x2, _n51_wifi_core_code_fffffff008074f0c
.globl _n51_wifi_core_code_fffffff008074ee8
_n51_wifi_core_code_fffffff008074ee8:
// 0xfffffff008074ee8: ldr x1, [x27]
ldr x1, [x27]
.globl _n51_wifi_core_code_fffffff008074eec
_n51_wifi_core_code_fffffff008074eec:
// 0xfffffff008074eec: cbz x1, #0xfffffff008074f0c
cbz x1, _n51_wifi_core_code_fffffff008074f0c
.globl _n51_wifi_core_code_fffffff008074ef0
_n51_wifi_core_code_fffffff008074ef0:
// 0xfffffff008074ef0: ldr x9, [x19, #0xb8]
ldr x9, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff008074ef4
_n51_wifi_core_code_fffffff008074ef4:
// 0xfffffff008074ef4: ldr x10, [x9, #0x28]
ldr x10, [x9, #0x28]
.globl _n51_wifi_core_code_fffffff008074ef8
_n51_wifi_core_code_fffffff008074ef8:
// 0xfffffff008074ef8: ldr w9, [x9, #0x38]
ldr w9, [x9, #0x38]
.globl _n51_wifi_core_code_fffffff008074efc
_n51_wifi_core_code_fffffff008074efc:
// 0xfffffff008074efc: add x9, x10, x9
add x9, x10, x9
.globl _n51_wifi_core_code_fffffff008074f00
_n51_wifi_core_code_fffffff008074f00:
// 0xfffffff008074f00: add x0, x9, x8
add x0, x9, x8
.globl _n51_wifi_core_code_fffffff008074f04
_n51_wifi_core_code_fffffff008074f04:
// 0xfffffff008074f04: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff008074f08
_n51_wifi_core_code_fffffff008074f08:
// 0xfffffff008074f08: ldr x28, [x22, #8]
ldr x28, [x22, #8]
.globl _n51_wifi_core_code_fffffff008074f0c
_n51_wifi_core_code_fffffff008074f0c:
// 0xfffffff008074f0c: ldrb w8, [x22]
ldrb w8, [x22]
.globl _n51_wifi_core_code_fffffff008074f10
_n51_wifi_core_code_fffffff008074f10:
// 0xfffffff008074f10: strb w8, [x19, #0x84]
strb w8, [x19, #0x84]
.globl _n51_wifi_core_code_fffffff008074f14
_n51_wifi_core_code_fffffff008074f14:
// 0xfffffff008074f14: ldr w11, [x22, #4]
ldr w11, [x22, #4]
.globl _n51_wifi_core_code_fffffff008074f18
_n51_wifi_core_code_fffffff008074f18:
// 0xfffffff008074f18: str w11, [x19, #0x88]
str w11, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008074f1c
_n51_wifi_core_code_fffffff008074f1c:
// 0xfffffff008074f1c: ldr w8, [x22, #0x10]
ldr w8, [x22, #0x10]
.globl _n51_wifi_core_code_fffffff008074f20
_n51_wifi_core_code_fffffff008074f20:
// 0xfffffff008074f20: str w8, [x19, #0xac]
str w8, [x19, #0xac]
.globl _n51_wifi_core_code_fffffff008074f24
_n51_wifi_core_code_fffffff008074f24:
// 0xfffffff008074f24: add x0, x19, #0x8c
add x0, x19, #0x8c
.globl _n51_wifi_core_code_fffffff008074f28
_n51_wifi_core_code_fffffff008074f28:
// 0xfffffff008074f28: cbz x28, #0xfffffff008074f44
cbz x28, _n51_wifi_core_code_fffffff008074f44
.globl _n51_wifi_core_code_fffffff008074f2c
_n51_wifi_core_code_fffffff008074f2c:
// 0xfffffff008074f2c: mov w2, #0x20
mov w2, #0x20
.globl _n51_wifi_core_code_fffffff008074f30
_n51_wifi_core_code_fffffff008074f30:
// 0xfffffff008074f30: mov w3, #0x20
mov w3, #0x20
.globl _n51_wifi_core_code_fffffff008074f34
_n51_wifi_core_code_fffffff008074f34:
// 0xfffffff008074f34: mov x1, x28
mov x1, x28
.globl _n51_wifi_core_code_fffffff008074f38
_n51_wifi_core_code_fffffff008074f38:
// 0xfffffff008074f38: bl #0xfffffff00771c6d4
bl ___strlcpy_chk
.globl _n51_wifi_core_code_fffffff008074f3c
_n51_wifi_core_code_fffffff008074f3c:
// 0xfffffff008074f3c: ldr w11, [x19, #0x88]
ldr w11, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008074f40
_n51_wifi_core_code_fffffff008074f40:
// 0xfffffff008074f40: b #0xfffffff008074f48
b _n51_wifi_core_code_fffffff008074f48
.globl _n51_wifi_core_code_fffffff008074f44
_n51_wifi_core_code_fffffff008074f44:
// 0xfffffff008074f44: strb wzr, [x0]
strb wzr, [x0]
.globl _n51_wifi_core_code_fffffff008074f48
_n51_wifi_core_code_fffffff008074f48:
// 0xfffffff008074f48: mov x8, #0
mov x8, #0
.globl _n51_wifi_core_code_fffffff008074f4c
_n51_wifi_core_code_fffffff008074f4c:
// 0xfffffff008074f4c: strh w23, [x19, #0xb0]
strh w23, [x19, #0xb0]
.globl _n51_wifi_core_code_fffffff008074f50
_n51_wifi_core_code_fffffff008074f50:
// 0xfffffff008074f50: ldr w12, [x26]
ldr w12, [x26]
.globl _n51_wifi_core_code_fffffff008074f54
_n51_wifi_core_code_fffffff008074f54:
// 0xfffffff008074f54: str w12, [x19, #0xc0]
str w12, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff008074f58
_n51_wifi_core_code_fffffff008074f58:
// 0xfffffff008074f58: ldr q0, [x25]
ldr q0, [x25]
.globl _n51_wifi_core_code_fffffff008074f5c
_n51_wifi_core_code_fffffff008074f5c:
// 0xfffffff008074f5c: ldr x9, [x25, #0x10]
ldr x9, [x25, #0x10]
.globl _n51_wifi_core_code_fffffff008074f60
_n51_wifi_core_code_fffffff008074f60:
// 0xfffffff008074f60: str x9, [x19, #0xe8]
str x9, [x19, #0xe8]
.globl _n51_wifi_core_code_fffffff008074f64
_n51_wifi_core_code_fffffff008074f64:
// 0xfffffff008074f64: stur q0, [x19, #0xd8]
stur q0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff008074f68
_n51_wifi_core_code_fffffff008074f68:
// 0xfffffff008074f68: ldr x9, [sp, #0x18]
ldr x9, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff008074f6c
_n51_wifi_core_code_fffffff008074f6c:
// 0xfffffff008074f6c: str x9, [x19, #0xd0]
str x9, [x19, #0xd0]
.globl _n51_wifi_core_code_fffffff008074f70
_n51_wifi_core_code_fffffff008074f70:
// 0xfffffff008074f70: mov w9, #-0x1fffffff
mov w9, #-0x1fffffff
.globl _n51_wifi_core_code_fffffff008074f74
_n51_wifi_core_code_fffffff008074f74:
// 0xfffffff008074f74: str w9, [x19, #0xf8]
str w9, [x19, #0xf8]
.globl _n51_wifi_core_code_fffffff008074f78
_n51_wifi_core_code_fffffff008074f78:
// 0xfffffff008074f78: strb wzr, [x19, #0xfc]
strb wzr, [x19, #0xfc]
.globl _n51_wifi_core_code_fffffff008074f7c
_n51_wifi_core_code_fffffff008074f7c:
// 0xfffffff008074f7c: ldr x13, [x19, #0xb8]
ldr x13, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff008074f80
_n51_wifi_core_code_fffffff008074f80:
// 0xfffffff008074f80: ldr x9, [x13, #0x28]
ldr x9, [x13, #0x28]
.globl _n51_wifi_core_code_fffffff008074f84
_n51_wifi_core_code_fffffff008074f84:
// 0xfffffff008074f84: ldr w10, [x13, #0x38]
ldr w10, [x13, #0x38]
.globl _n51_wifi_core_code_fffffff008074f88
_n51_wifi_core_code_fffffff008074f88:
// 0xfffffff008074f88: add x9, x9, x10
add x9, x9, x10
.globl _n51_wifi_core_code_fffffff008074f8c
_n51_wifi_core_code_fffffff008074f8c:
// 0xfffffff008074f8c: str wzr, [x9, #0xc]
str wzr, [x9, #0xc]
.globl _n51_wifi_core_code_fffffff008074f90
_n51_wifi_core_code_fffffff008074f90:
// 0xfffffff008074f90: ldr w10, [x22, #0x10]
ldr w10, [x22, #0x10]
.globl _n51_wifi_core_code_fffffff008074f94
_n51_wifi_core_code_fffffff008074f94:
// 0xfffffff008074f94: and w10, w10, #2
and w10, w10, #2
.globl _n51_wifi_core_code_fffffff008074f98
_n51_wifi_core_code_fffffff008074f98:
// 0xfffffff008074f98: bfi w10, w23, #0x10, #0x10
bfi w10, w23, #0x10, #0x10
.globl _n51_wifi_core_code_fffffff008074f9c
_n51_wifi_core_code_fffffff008074f9c:
// 0xfffffff008074f9c: ldrb w14, [x22]
ldrb w14, [x22]
.globl _n51_wifi_core_code_fffffff008074fa0
_n51_wifi_core_code_fffffff008074fa0:
// 0xfffffff008074fa0: orr w10, w10, w14, lsl #12
orr w10, w10, w14, lsl #12
.globl _n51_wifi_core_code_fffffff008074fa4
_n51_wifi_core_code_fffffff008074fa4:
// 0xfffffff008074fa4: str w10, [x9, #8]
str w10, [x9, #8]
.globl _n51_wifi_core_code_fffffff008074fa8
_n51_wifi_core_code_fffffff008074fa8:
// 0xfffffff008074fa8: ldr w10, [x22, #4]
ldr w10, [x22, #4]
.globl _n51_wifi_core_code_fffffff008074fac
_n51_wifi_core_code_fffffff008074fac:
// 0xfffffff008074fac: lsr w14, w12, #0x10
lsr w14, w12, #0x10
.globl _n51_wifi_core_code_fffffff008074fb0
_n51_wifi_core_code_fffffff008074fb0:
// 0xfffffff008074fb0: cmp w14, #0x7fc
cmp w14, #0x7fc
.globl _n51_wifi_core_code_fffffff008074fb4
_n51_wifi_core_code_fffffff008074fb4:
// 0xfffffff008074fb4: mov w14, #0x106
mov w14, #0x106
.globl _n51_wifi_core_code_fffffff008074fb8
_n51_wifi_core_code_fffffff008074fb8:
// 0xfffffff008074fb8: ccmp w11, w14, #0, ls
ccmp w11, w14, #0, ls
.globl _n51_wifi_core_code_fffffff008074fbc
_n51_wifi_core_code_fffffff008074fbc:
// 0xfffffff008074fbc: csel w11, wzr, w24, ne
csel w11, wzr, w24, ne
.globl _n51_wifi_core_code_fffffff008074fc0
_n51_wifi_core_code_fffffff008074fc0:
// 0xfffffff008074fc0: add w11, w11, w12, lsr #16
add w11, w11, w12, lsr #16
.globl _n51_wifi_core_code_fffffff008074fc4
_n51_wifi_core_code_fffffff008074fc4:
// 0xfffffff008074fc4: bfi w11, w21, #0x10, #0x10
bfi w11, w21, #0x10, #0x10
.globl _n51_wifi_core_code_fffffff008074fc8
_n51_wifi_core_code_fffffff008074fc8:
// 0xfffffff008074fc8: stp w10, w11, [x9]
stp w10, w11, [x9]
.globl _n51_wifi_core_code_fffffff008074fcc
_n51_wifi_core_code_fffffff008074fcc:
// 0xfffffff008074fcc: str w20, [x13, #0x40]
str w20, [x13, #0x40]
.globl _n51_wifi_core_code_fffffff008074fd0
_n51_wifi_core_code_fffffff008074fd0:
// 0xfffffff008074fd0: str w20, [x19, #0x100]
str w20, [x19, #0x100]
.globl _n51_wifi_core_code_fffffff008074fd4
_n51_wifi_core_code_fffffff008074fd4:
// 0xfffffff008074fd4: str wzr, [x19, #0x80]
str wzr, [x19, #0x80]
.globl _n51_wifi_core_code_fffffff008074fd8
_n51_wifi_core_code_fffffff008074fd8:
// 0xfffffff008074fd8: adrp x11, #0xfffffff007484000
nop
.globl _n51_wifi_core_code_fffffff008074fdc
_n51_wifi_core_code_fffffff008074fdc:
// 0xfffffff008074fdc: add x11, x11, #0xf10
adrp x11, _n51_wifi_core_data_fffffff007484f10@PAGE
add x11, x11, _n51_wifi_core_data_fffffff007484f10@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074fe0
_n51_wifi_core_code_fffffff008074fe0:
// 0xfffffff008074fe0: add x12, x11, #8
add x12, x11, #8
.globl _n51_wifi_core_code_fffffff008074fe4
_n51_wifi_core_code_fffffff008074fe4:
// 0xfffffff008074fe4: adrp x11, #0xfffffff00724d000
nop
.globl _n51_wifi_core_code_fffffff008074fe8
_n51_wifi_core_code_fffffff008074fe8:
// 0xfffffff008074fe8: add x11, x11, #0x670
adrp x11, L_n51_commander_string_fffffff00724d670@PAGE
add x11, x11, L_n51_commander_string_fffffff00724d670@PAGEOFF
.globl _n51_wifi_core_code_fffffff008074fec
_n51_wifi_core_code_fffffff008074fec:
// 0xfffffff008074fec: ldur w13, [x12, #-8]
ldur w13, [x12, #-8]
.globl _n51_wifi_core_code_fffffff008074ff0
_n51_wifi_core_code_fffffff008074ff0:
// 0xfffffff008074ff0: cmp w13, w10
cmp w13, w10
.globl _n51_wifi_core_code_fffffff008074ff4
_n51_wifi_core_code_fffffff008074ff4:
// 0xfffffff008074ff4: b.eq #0xfffffff00807500c
b.eq _n51_wifi_core_code_fffffff00807500c
.globl _n51_wifi_core_code_fffffff008074ff8
_n51_wifi_core_code_fffffff008074ff8:
// 0xfffffff008074ff8: add x8, x8, #1
add x8, x8, #1
.globl _n51_wifi_core_code_fffffff008074ffc
_n51_wifi_core_code_fffffff008074ffc:
// 0xfffffff008074ffc: add x12, x12, #0x10
add x12, x12, #0x10
.globl _n51_wifi_core_code_fffffff008075000
_n51_wifi_core_code_fffffff008075000:
// 0xfffffff008075000: cmp x8, #0x36
cmp x8, #0x36
.globl _n51_wifi_core_code_fffffff008075004
_n51_wifi_core_code_fffffff008075004:
// 0xfffffff008075004: b.ls #0xfffffff008074fec
b.ls _n51_wifi_core_code_fffffff008074fec
.globl _n51_wifi_core_code_fffffff008075008
_n51_wifi_core_code_fffffff008075008:
// 0xfffffff008075008: b #0xfffffff008075010
b _n51_wifi_core_code_fffffff008075010
.globl _n51_wifi_core_code_fffffff00807500c
_n51_wifi_core_code_fffffff00807500c:
// 0xfffffff00807500c: ldr x11, [x12]
ldr x11, [x12]
.globl _n51_wifi_core_code_fffffff008075010
_n51_wifi_core_code_fffffff008075010:
// 0xfffffff008075010: and w8, w10, #0xfffffffe
and w8, w10, #0xfffffffe
.globl _n51_wifi_core_code_fffffff008075014
_n51_wifi_core_code_fffffff008075014:
// 0xfffffff008075014: add x0, x19, #0x20
add x0, x19, #0x20
.globl _n51_wifi_core_code_fffffff008075018
_n51_wifi_core_code_fffffff008075018:
// 0xfffffff008075018: cmp w8, #0x106
cmp w8, #0x106
.globl _n51_wifi_core_code_fffffff00807501c
_n51_wifi_core_code_fffffff00807501c:
// 0xfffffff00807501c: b.ne #0xfffffff008075034
b.ne _n51_wifi_core_code_fffffff008075034
.globl _n51_wifi_core_code_fffffff008075020
_n51_wifi_core_code_fffffff008075020:
// 0xfffffff008075020: add x8, x9, #0x10
add x8, x9, #0x10
.globl _n51_wifi_core_code_fffffff008075024
_n51_wifi_core_code_fffffff008075024:
// 0xfffffff008075024: stp x11, x8, [sp]
stp x11, x8, [sp]
.globl _n51_wifi_core_code_fffffff008075028
_n51_wifi_core_code_fffffff008075028:
// 0xfffffff008075028: adrp x2, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807502c
_n51_wifi_core_code_fffffff00807502c:
// 0xfffffff00807502c: add x2, x2, #0x584
adrp x2, L_n51_commander_string_fffffff00725f584@PAGE
add x2, x2, L_n51_commander_string_fffffff00725f584@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075030
_n51_wifi_core_code_fffffff008075030:
// 0xfffffff008075030: b #0xfffffff008075040
b _n51_wifi_core_code_fffffff008075040
.globl _n51_wifi_core_code_fffffff008075034
_n51_wifi_core_code_fffffff008075034:
// 0xfffffff008075034: str x11, [sp]
str x11, [sp]
.globl _n51_wifi_core_code_fffffff008075038
_n51_wifi_core_code_fffffff008075038:
// 0xfffffff008075038: adrp x2, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff00807503c
_n51_wifi_core_code_fffffff00807503c:
// 0xfffffff00807503c: add x2, x2, #0x382
adrp x2, L_n51_commander_string_fffffff0071bf382@PAGE
add x2, x2, L_n51_commander_string_fffffff0071bf382@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075040
_n51_wifi_core_code_fffffff008075040:
// 0xfffffff008075040: mov w1, #0x22
mov w1, #0x22
.globl _n51_wifi_core_code_fffffff008075044
_n51_wifi_core_code_fffffff008075044:
// 0xfffffff008075044: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff008075048
_n51_wifi_core_code_fffffff008075048:
// 0xfffffff008075048: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00807504c
_n51_wifi_core_code_fffffff00807504c:
// 0xfffffff00807504c: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008075050
_n51_wifi_core_code_fffffff008075050:
// 0xfffffff008075050: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008075054
_n51_wifi_core_code_fffffff008075054:
// 0xfffffff008075054: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008075058
_n51_wifi_core_code_fffffff008075058:
// 0xfffffff008075058: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00807505c
_n51_wifi_core_code_fffffff00807505c:
// 0xfffffff00807505c: ldp x26, x25, [sp, #0x30]
ldp x26, x25, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008075060
_n51_wifi_core_code_fffffff008075060:
// 0xfffffff008075060: ldp x28, x27, [sp, #0x20]
ldp x28, x27, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008075064
_n51_wifi_core_code_fffffff008075064:
// 0xfffffff008075064: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff008075068
_n51_wifi_core_code_fffffff008075068:
// 0xfffffff008075068: ret 
ret 
.globl _n51_wifi_core_code_fffffff00807506c
_n51_wifi_core_code_fffffff00807506c:
// 0xfffffff00807506c: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wifi_core_code_fffffff008075070
_n51_wifi_core_code_fffffff008075070:
// 0xfffffff008075070: mov x29, sp
mov x29, sp
.globl _n51_wifi_core_code_fffffff008075074
_n51_wifi_core_code_fffffff008075074:
// 0xfffffff008075074: mov x8, x2
mov x8, x2
.globl _n51_wifi_core_code_fffffff008075078
_n51_wifi_core_code_fffffff008075078:
// 0xfffffff008075078: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff00807507c
_n51_wifi_core_code_fffffff00807507c:
// 0xfffffff00807507c: adrp x2, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008075080
_n51_wifi_core_code_fffffff008075080:
// 0xfffffff008075080: add x2, x2, #0x6fc
adrp x2, L_n51_commander_string_fffffff00725f6fc@PAGE
add x2, x2, L_n51_commander_string_fffffff00725f6fc@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075084
_n51_wifi_core_code_fffffff008075084:
// 0xfffffff008075084: mov w3, #2
mov w3, #2
.globl _n51_wifi_core_code_fffffff008075088
_n51_wifi_core_code_fffffff008075088:
// 0xfffffff008075088: mov x1, x8
mov x1, x8
.globl _n51_wifi_core_code_fffffff00807508c
_n51_wifi_core_code_fffffff00807508c:
// 0xfffffff00807508c: bl #0xfffffff00807509c
bl _n51_wifi_core_code_fffffff00807509c
.globl _n51_wifi_core_code_fffffff008075090
_n51_wifi_core_code_fffffff008075090:
// 0xfffffff008075090: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008075094
_n51_wifi_core_code_fffffff008075094:
// 0xfffffff008075094: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wifi_core_code_fffffff008075098
_n51_wifi_core_code_fffffff008075098:
// 0xfffffff008075098: ret 
ret 
.globl _n51_wifi_core_code_fffffff00807509c
_n51_wifi_core_code_fffffff00807509c:
// 0xfffffff00807509c: sub sp, sp, #0x160
sub sp, sp, #0x160
.globl _n51_wifi_core_code_fffffff0080750a0
_n51_wifi_core_code_fffffff0080750a0:
// 0xfffffff0080750a0: stp x28, x27, [sp, #0x100]
stp x28, x27, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff0080750a4
_n51_wifi_core_code_fffffff0080750a4:
// 0xfffffff0080750a4: stp x26, x25, [sp, #0x110]
stp x26, x25, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff0080750a8
_n51_wifi_core_code_fffffff0080750a8:
// 0xfffffff0080750a8: stp x24, x23, [sp, #0x120]
stp x24, x23, [sp, #0x120]
.globl _n51_wifi_core_code_fffffff0080750ac
_n51_wifi_core_code_fffffff0080750ac:
// 0xfffffff0080750ac: stp x22, x21, [sp, #0x130]
stp x22, x21, [sp, #0x130]
.globl _n51_wifi_core_code_fffffff0080750b0
_n51_wifi_core_code_fffffff0080750b0:
// 0xfffffff0080750b0: stp x20, x19, [sp, #0x140]
stp x20, x19, [sp, #0x140]
.globl _n51_wifi_core_code_fffffff0080750b4
_n51_wifi_core_code_fffffff0080750b4:
// 0xfffffff0080750b4: stp x29, x30, [sp, #0x150]
stp x29, x30, [sp, #0x150]
.globl _n51_wifi_core_code_fffffff0080750b8
_n51_wifi_core_code_fffffff0080750b8:
// 0xfffffff0080750b8: add x29, sp, #0x150
add x29, sp, #0x150
.globl _n51_wifi_core_code_fffffff0080750bc
_n51_wifi_core_code_fffffff0080750bc:
// 0xfffffff0080750bc: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff0080750c0
_n51_wifi_core_code_fffffff0080750c0:
// 0xfffffff0080750c0: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff0080750c4
_n51_wifi_core_code_fffffff0080750c4:
// 0xfffffff0080750c4: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080750c8
_n51_wifi_core_code_fffffff0080750c8:
// 0xfffffff0080750c8: ldr x8, [x0, #0xb8]
ldr x8, [x0, #0xb8]
.globl _n51_wifi_core_code_fffffff0080750cc
_n51_wifi_core_code_fffffff0080750cc:
// 0xfffffff0080750cc: ldr x9, [x8, #0x28]
ldr x9, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff0080750d0
_n51_wifi_core_code_fffffff0080750d0:
// 0xfffffff0080750d0: ldr w8, [x8, #0x38]
ldr w8, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff0080750d4
_n51_wifi_core_code_fffffff0080750d4:
// 0xfffffff0080750d4: add x27, x9, x8
add x27, x9, x8
.globl _n51_wifi_core_code_fffffff0080750d8
_n51_wifi_core_code_fffffff0080750d8:
// 0xfffffff0080750d8: ldr x8, [x0, #0x50]
ldr x8, [x0, #0x50]
.globl _n51_wifi_core_code_fffffff0080750dc
_n51_wifi_core_code_fffffff0080750dc:
// 0xfffffff0080750dc: ldrsw x9, [x1, #0x10]
ldrsw x9, [x1, #0x10]
.globl _n51_wifi_core_code_fffffff0080750e0
_n51_wifi_core_code_fffffff0080750e0:
// 0xfffffff0080750e0: ldr w10, [x1]
ldr w10, [x1]
.globl _n51_wifi_core_code_fffffff0080750e4
_n51_wifi_core_code_fffffff0080750e4:
// 0xfffffff0080750e4: cmp w10, w9
cmp w10, w9
.globl _n51_wifi_core_code_fffffff0080750e8
_n51_wifi_core_code_fffffff0080750e8:
// 0xfffffff0080750e8: tbnz w3, #0, #0xfffffff0080751e4
tbnz w3, #0, _n51_wifi_core_code_fffffff0080751e4
.globl _n51_wifi_core_code_fffffff0080750ec
_n51_wifi_core_code_fffffff0080750ec:
// 0xfffffff0080750ec: b.le #0xfffffff008075388
b.le _n51_wifi_core_code_fffffff008075388
.globl _n51_wifi_core_code_fffffff0080750f0
_n51_wifi_core_code_fffffff0080750f0:
// 0xfffffff0080750f0: ldr x11, [x19, #8]
ldr x11, [x19, #8]
.globl _n51_wifi_core_code_fffffff0080750f4
_n51_wifi_core_code_fffffff0080750f4:
// 0xfffffff0080750f4: cbz x11, #0xfffffff008075388
cbz x11, _n51_wifi_core_code_fffffff008075388
.globl _n51_wifi_core_code_fffffff0080750f8
_n51_wifi_core_code_fffffff0080750f8:
// 0xfffffff0080750f8: add x11, x11, x9
add x11, x11, x9
.globl _n51_wifi_core_code_fffffff0080750fc
_n51_wifi_core_code_fffffff0080750fc:
// 0xfffffff0080750fc: stur x11, [x29, #-0x60]
stur x11, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff008075100
_n51_wifi_core_code_fffffff008075100:
// 0xfffffff008075100: mvn w9, w9
mvn w9, w9
.globl _n51_wifi_core_code_fffffff008075104
_n51_wifi_core_code_fffffff008075104:
// 0xfffffff008075104: add w9, w10, w9
add w9, w10, w9
.globl _n51_wifi_core_code_fffffff008075108
_n51_wifi_core_code_fffffff008075108:
// 0xfffffff008075108: sxtw x23, w9
sxtw x23, w9
.globl _n51_wifi_core_code_fffffff00807510c
_n51_wifi_core_code_fffffff00807510c:
// 0xfffffff00807510c: lsr x9, x8, #9
lsr x9, x8, #9
.globl _n51_wifi_core_code_fffffff008075110
_n51_wifi_core_code_fffffff008075110:
// 0xfffffff008075110: mov x10, #0x5a53
mov x10, #0x5a53
.globl _n51_wifi_core_code_fffffff008075114
_n51_wifi_core_code_fffffff008075114:
// 0xfffffff008075114: movk x10, #0xa09b, lsl #16
movk x10, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff008075118
_n51_wifi_core_code_fffffff008075118:
// 0xfffffff008075118: movk x10, #0xb82f, lsl #32
movk x10, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff00807511c
_n51_wifi_core_code_fffffff00807511c:
// 0xfffffff00807511c: movk x10, #0x44, lsl #48
movk x10, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff008075120
_n51_wifi_core_code_fffffff008075120:
// 0xfffffff008075120: umulh x9, x9, x10
umulh x9, x9, x10
.globl _n51_wifi_core_code_fffffff008075124
_n51_wifi_core_code_fffffff008075124:
// 0xfffffff008075124: lsr x28, x9, #0xb
lsr x28, x9, #0xb
.globl _n51_wifi_core_code_fffffff008075128
_n51_wifi_core_code_fffffff008075128:
// 0xfffffff008075128: mov x9, #-0xca00
mov x9, #-0xca00
.globl _n51_wifi_core_code_fffffff00807512c
_n51_wifi_core_code_fffffff00807512c:
// 0xfffffff00807512c: movk x9, #0xc465, lsl #16
movk x9, #0xc465, lsl #16
.globl _n51_wifi_core_code_fffffff008075130
_n51_wifi_core_code_fffffff008075130:
// 0xfffffff008075130: madd x8, x28, x9, x8
madd x8, x28, x9, x8
.globl _n51_wifi_core_code_fffffff008075134
_n51_wifi_core_code_fffffff008075134:
// 0xfffffff008075134: lsr x8, x8, #3
lsr x8, x8, #3
.globl _n51_wifi_core_code_fffffff008075138
_n51_wifi_core_code_fffffff008075138:
// 0xfffffff008075138: mov x9, #0xf7cf
mov x9, #0xf7cf
.globl _n51_wifi_core_code_fffffff00807513c
_n51_wifi_core_code_fffffff00807513c:
// 0xfffffff00807513c: movk x9, #0xe353, lsl #16
movk x9, #0xe353, lsl #16
.globl _n51_wifi_core_code_fffffff008075140
_n51_wifi_core_code_fffffff008075140:
// 0xfffffff008075140: movk x9, #0x9ba5, lsl #32
movk x9, #0x9ba5, lsl #32
.globl _n51_wifi_core_code_fffffff008075144
_n51_wifi_core_code_fffffff008075144:
// 0xfffffff008075144: movk x9, #0x20c4, lsl #48
movk x9, #0x20c4, lsl #48
.globl _n51_wifi_core_code_fffffff008075148
_n51_wifi_core_code_fffffff008075148:
// 0xfffffff008075148: umulh x8, x8, x9
umulh x8, x8, x9
.globl _n51_wifi_core_code_fffffff00807514c
_n51_wifi_core_code_fffffff00807514c:
// 0xfffffff00807514c: lsr x22, x8, #4
lsr x22, x8, #4
.globl _n51_wifi_core_code_fffffff008075150
_n51_wifi_core_code_fffffff008075150:
// 0xfffffff008075150: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008075154
_n51_wifi_core_code_fffffff008075154:
// 0xfffffff008075154: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075158
_n51_wifi_core_code_fffffff008075158:
// 0xfffffff008075158: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff00807515c
_n51_wifi_core_code_fffffff00807515c:
// 0xfffffff00807515c: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff008075160
_n51_wifi_core_code_fffffff008075160:
// 0xfffffff008075160: mov w1, #2
mov w1, #2
.globl _n51_wifi_core_code_fffffff008075164
_n51_wifi_core_code_fffffff008075164:
// 0xfffffff008075164: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075168
_n51_wifi_core_code_fffffff008075168:
// 0xfffffff008075168: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff00807516c
_n51_wifi_core_code_fffffff00807516c:
// 0xfffffff00807516c: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff008075170
_n51_wifi_core_code_fffffff008075170:
// 0xfffffff008075170: mov w1, #3
mov w1, #3
.globl _n51_wifi_core_code_fffffff008075174
_n51_wifi_core_code_fffffff008075174:
// 0xfffffff008075174: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075178
_n51_wifi_core_code_fffffff008075178:
// 0xfffffff008075178: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff00807517c
_n51_wifi_core_code_fffffff00807517c:
// 0xfffffff00807517c: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff008075180
_n51_wifi_core_code_fffffff008075180:
// 0xfffffff008075180: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff008075184
_n51_wifi_core_code_fffffff008075184:
// 0xfffffff008075184: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075188
_n51_wifi_core_code_fffffff008075188:
// 0xfffffff008075188: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff00807518c
_n51_wifi_core_code_fffffff00807518c:
// 0xfffffff00807518c: ldrh w8, [x21, #0xb0]
ldrh w8, [x21, #0xb0]
.globl _n51_wifi_core_code_fffffff008075190
_n51_wifi_core_code_fffffff008075190:
// 0xfffffff008075190: add x9, x21, #0x20
add x9, x21, #0x20
.globl _n51_wifi_core_code_fffffff008075194
_n51_wifi_core_code_fffffff008075194:
// 0xfffffff008075194: ldr w10, [x21, #0xac]
ldr w10, [x21, #0xac]
.globl _n51_wifi_core_code_fffffff008075198
_n51_wifi_core_code_fffffff008075198:
// 0xfffffff008075198: adrp x11, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff00807519c
_n51_wifi_core_code_fffffff00807519c:
// 0xfffffff00807519c: add x11, x11, #0xf22
adrp x11, L_n51_commander_string_fffffff00725ef22@PAGE
add x11, x11, L_n51_commander_string_fffffff00725ef22@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080751a0
_n51_wifi_core_code_fffffff0080751a0:
// 0xfffffff0080751a0: adrp x12, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080751a4
_n51_wifi_core_code_fffffff0080751a4:
// 0xfffffff0080751a4: add x12, x12, #0xf1c
adrp x12, L_n51_commander_string_fffffff00725ef1c@PAGE
add x12, x12, L_n51_commander_string_fffffff00725ef1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080751a8
_n51_wifi_core_code_fffffff0080751a8:
// 0xfffffff0080751a8: tst w10, #8
tst w10, #8
.globl _n51_wifi_core_code_fffffff0080751ac
_n51_wifi_core_code_fffffff0080751ac:
// 0xfffffff0080751ac: csel x10, x12, x11, eq
csel x10, x12, x11, eq
.globl _n51_wifi_core_code_fffffff0080751b0
_n51_wifi_core_code_fffffff0080751b0:
// 0xfffffff0080751b0: ldr w11, [x27]
ldr w11, [x27]
.globl _n51_wifi_core_code_fffffff0080751b4
_n51_wifi_core_code_fffffff0080751b4:
// 0xfffffff0080751b4: ldr w12, [x21, #0xf8]
ldr w12, [x21, #0xf8]
.globl _n51_wifi_core_code_fffffff0080751b8
_n51_wifi_core_code_fffffff0080751b8:
// 0xfffffff0080751b8: stp x10, x12, [sp, #0x50]
stp x10, x12, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080751bc
_n51_wifi_core_code_fffffff0080751bc:
// 0xfffffff0080751bc: stp x11, x9, [sp, #0x40]
stp x11, x9, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080751c0
_n51_wifi_core_code_fffffff0080751c0:
// 0xfffffff0080751c0: stp x0, x8, [sp, #0x30]
stp x0, x8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080751c4
_n51_wifi_core_code_fffffff0080751c4:
// 0xfffffff0080751c4: stp x25, x26, [sp, #0x20]
stp x25, x26, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080751c8
_n51_wifi_core_code_fffffff0080751c8:
// 0xfffffff0080751c8: adrp x2, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080751cc
_n51_wifi_core_code_fffffff0080751cc:
// 0xfffffff0080751cc: add x2, x2, #0xfae
adrp x2, L_n51_commander_string_fffffff00725efae@PAGE
add x2, x2, L_n51_commander_string_fffffff00725efae@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080751d0
_n51_wifi_core_code_fffffff0080751d0:
// 0xfffffff0080751d0: stp x22, x24, [sp, #0x10]
stp x22, x24, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080751d4
_n51_wifi_core_code_fffffff0080751d4:
// 0xfffffff0080751d4: stp x20, x28, [sp]
stp x20, x28, [sp]
.globl _n51_wifi_core_code_fffffff0080751d8
_n51_wifi_core_code_fffffff0080751d8:
// 0xfffffff0080751d8: ldur x0, [x29, #-0x60]
ldur x0, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff0080751dc
_n51_wifi_core_code_fffffff0080751dc:
// 0xfffffff0080751dc: mov x1, x23
mov x1, x23
.globl _n51_wifi_core_code_fffffff0080751e0
_n51_wifi_core_code_fffffff0080751e0:
// 0xfffffff0080751e0: b #0xfffffff008075370
b _n51_wifi_core_code_fffffff008075370
.globl _n51_wifi_core_code_fffffff0080751e4
_n51_wifi_core_code_fffffff0080751e4:
// 0xfffffff0080751e4: b.le #0xfffffff008075388
b.le _n51_wifi_core_code_fffffff008075388
.globl _n51_wifi_core_code_fffffff0080751e8
_n51_wifi_core_code_fffffff0080751e8:
// 0xfffffff0080751e8: ldr x11, [x19, #8]
ldr x11, [x19, #8]
.globl _n51_wifi_core_code_fffffff0080751ec
_n51_wifi_core_code_fffffff0080751ec:
// 0xfffffff0080751ec: cbz x11, #0xfffffff008075388
cbz x11, _n51_wifi_core_code_fffffff008075388
.globl _n51_wifi_core_code_fffffff0080751f0
_n51_wifi_core_code_fffffff0080751f0:
// 0xfffffff0080751f0: add x11, x11, x9
add x11, x11, x9
.globl _n51_wifi_core_code_fffffff0080751f4
_n51_wifi_core_code_fffffff0080751f4:
// 0xfffffff0080751f4: mvn w9, w9
mvn w9, w9
.globl _n51_wifi_core_code_fffffff0080751f8
_n51_wifi_core_code_fffffff0080751f8:
// 0xfffffff0080751f8: add w9, w10, w9
add w9, w10, w9
.globl _n51_wifi_core_code_fffffff0080751fc
_n51_wifi_core_code_fffffff0080751fc:
// 0xfffffff0080751fc: sxtw x9, w9
sxtw x9, w9
.globl _n51_wifi_core_code_fffffff008075200
_n51_wifi_core_code_fffffff008075200:
// 0xfffffff008075200: stp x9, x11, [x29, #-0x68]
stp x9, x11, [x29, #-0x68]
.globl _n51_wifi_core_code_fffffff008075204
_n51_wifi_core_code_fffffff008075204:
// 0xfffffff008075204: lsr x9, x8, #9
lsr x9, x8, #9
.globl _n51_wifi_core_code_fffffff008075208
_n51_wifi_core_code_fffffff008075208:
// 0xfffffff008075208: mov x10, #0x5a53
mov x10, #0x5a53
.globl _n51_wifi_core_code_fffffff00807520c
_n51_wifi_core_code_fffffff00807520c:
// 0xfffffff00807520c: movk x10, #0xa09b, lsl #16
movk x10, #0xa09b, lsl #16
.globl _n51_wifi_core_code_fffffff008075210
_n51_wifi_core_code_fffffff008075210:
// 0xfffffff008075210: movk x10, #0xb82f, lsl #32
movk x10, #0xb82f, lsl #32
.globl _n51_wifi_core_code_fffffff008075214
_n51_wifi_core_code_fffffff008075214:
// 0xfffffff008075214: movk x10, #0x44, lsl #48
movk x10, #0x44, lsl #48
.globl _n51_wifi_core_code_fffffff008075218
_n51_wifi_core_code_fffffff008075218:
// 0xfffffff008075218: umulh x9, x9, x10
umulh x9, x9, x10
.globl _n51_wifi_core_code_fffffff00807521c
_n51_wifi_core_code_fffffff00807521c:
// 0xfffffff00807521c: lsr x10, x9, #0xb
lsr x10, x9, #0xb
.globl _n51_wifi_core_code_fffffff008075220
_n51_wifi_core_code_fffffff008075220:
// 0xfffffff008075220: mov w9, #0xca00
mov w9, #0xca00
.globl _n51_wifi_core_code_fffffff008075224
_n51_wifi_core_code_fffffff008075224:
// 0xfffffff008075224: movk w9, #0x3b9a, lsl #16
movk w9, #0x3b9a, lsl #16
.globl _n51_wifi_core_code_fffffff008075228
_n51_wifi_core_code_fffffff008075228:
// 0xfffffff008075228: msub x8, x10, x9, x8
msub x8, x10, x9, x8
.globl _n51_wifi_core_code_fffffff00807522c
_n51_wifi_core_code_fffffff00807522c:
// 0xfffffff00807522c: lsr x8, x8, #3
lsr x8, x8, #3
.globl _n51_wifi_core_code_fffffff008075230
_n51_wifi_core_code_fffffff008075230:
// 0xfffffff008075230: mov x9, #0xf7cf
mov x9, #0xf7cf
.globl _n51_wifi_core_code_fffffff008075234
_n51_wifi_core_code_fffffff008075234:
// 0xfffffff008075234: movk x9, #0xe353, lsl #16
movk x9, #0xe353, lsl #16
.globl _n51_wifi_core_code_fffffff008075238
_n51_wifi_core_code_fffffff008075238:
// 0xfffffff008075238: movk x9, #0x9ba5, lsl #32
movk x9, #0x9ba5, lsl #32
.globl _n51_wifi_core_code_fffffff00807523c
_n51_wifi_core_code_fffffff00807523c:
// 0xfffffff00807523c: movk x9, #0x20c4, lsl #48
movk x9, #0x20c4, lsl #48
.globl _n51_wifi_core_code_fffffff008075240
_n51_wifi_core_code_fffffff008075240:
// 0xfffffff008075240: umulh x8, x8, x9
umulh x8, x8, x9
.globl _n51_wifi_core_code_fffffff008075244
_n51_wifi_core_code_fffffff008075244:
// 0xfffffff008075244: lsr x8, x8, #4
lsr x8, x8, #4
.globl _n51_wifi_core_code_fffffff008075248
_n51_wifi_core_code_fffffff008075248:
// 0xfffffff008075248: stp x8, x10, [x29, #-0x78]
stp x8, x10, [x29, #-0x78]
.globl _n51_wifi_core_code_fffffff00807524c
_n51_wifi_core_code_fffffff00807524c:
// 0xfffffff00807524c: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff008075250
_n51_wifi_core_code_fffffff008075250:
// 0xfffffff008075250: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075254
_n51_wifi_core_code_fffffff008075254:
// 0xfffffff008075254: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff008075258
_n51_wifi_core_code_fffffff008075258:
// 0xfffffff008075258: stur x0, [x29, #-0x80]
stur x0, [x29, #-0x80]
.globl _n51_wifi_core_code_fffffff00807525c
_n51_wifi_core_code_fffffff00807525c:
// 0xfffffff00807525c: mov w1, #2
mov w1, #2
.globl _n51_wifi_core_code_fffffff008075260
_n51_wifi_core_code_fffffff008075260:
// 0xfffffff008075260: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075264
_n51_wifi_core_code_fffffff008075264:
// 0xfffffff008075264: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff008075268
_n51_wifi_core_code_fffffff008075268:
// 0xfffffff008075268: stur x0, [x29, #-0x88]
stur x0, [x29, #-0x88]
.globl _n51_wifi_core_code_fffffff00807526c
_n51_wifi_core_code_fffffff00807526c:
// 0xfffffff00807526c: mov w1, #3
mov w1, #3
.globl _n51_wifi_core_code_fffffff008075270
_n51_wifi_core_code_fffffff008075270:
// 0xfffffff008075270: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075274
_n51_wifi_core_code_fffffff008075274:
// 0xfffffff008075274: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff008075278
_n51_wifi_core_code_fffffff008075278:
// 0xfffffff008075278: stur x0, [x29, #-0x90]
stur x0, [x29, #-0x90]
.globl _n51_wifi_core_code_fffffff00807527c
_n51_wifi_core_code_fffffff00807527c:
// 0xfffffff00807527c: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff008075280
_n51_wifi_core_code_fffffff008075280:
// 0xfffffff008075280: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075284
_n51_wifi_core_code_fffffff008075284:
// 0xfffffff008075284: bl #0xfffffff0080735bc
bl _n51_wifi_core_code_fffffff0080735bc
.globl _n51_wifi_core_code_fffffff008075288
_n51_wifi_core_code_fffffff008075288:
// 0xfffffff008075288: stur x0, [x29, #-0xa0]
stur x0, [x29, #-0xa0]
.globl _n51_wifi_core_code_fffffff00807528c
_n51_wifi_core_code_fffffff00807528c:
// 0xfffffff00807528c: ldrh w8, [x21, #0xb0]
ldrh w8, [x21, #0xb0]
.globl _n51_wifi_core_code_fffffff008075290
_n51_wifi_core_code_fffffff008075290:
// 0xfffffff008075290: str x8, [sp, #0xa0]
str x8, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff008075294
_n51_wifi_core_code_fffffff008075294:
// 0xfffffff008075294: add x8, x21, #0x20
add x8, x21, #0x20
.globl _n51_wifi_core_code_fffffff008075298
_n51_wifi_core_code_fffffff008075298:
// 0xfffffff008075298: stur x8, [x29, #-0x98]
stur x8, [x29, #-0x98]
.globl _n51_wifi_core_code_fffffff00807529c
_n51_wifi_core_code_fffffff00807529c:
// 0xfffffff00807529c: ldr w8, [x21, #0xac]
ldr w8, [x21, #0xac]
.globl _n51_wifi_core_code_fffffff0080752a0
_n51_wifi_core_code_fffffff0080752a0:
// 0xfffffff0080752a0: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080752a4
_n51_wifi_core_code_fffffff0080752a4:
// 0xfffffff0080752a4: add x9, x9, #0xf22
adrp x9, L_n51_commander_string_fffffff00725ef22@PAGE
add x9, x9, L_n51_commander_string_fffffff00725ef22@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080752a8
_n51_wifi_core_code_fffffff0080752a8:
// 0xfffffff0080752a8: adrp x10, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff0080752ac
_n51_wifi_core_code_fffffff0080752ac:
// 0xfffffff0080752ac: add x10, x10, #0xf1c
adrp x10, L_n51_commander_string_fffffff00725ef1c@PAGE
add x10, x10, L_n51_commander_string_fffffff00725ef1c@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080752b0
_n51_wifi_core_code_fffffff0080752b0:
// 0xfffffff0080752b0: tst w8, #8
tst w8, #8
.globl _n51_wifi_core_code_fffffff0080752b4
_n51_wifi_core_code_fffffff0080752b4:
// 0xfffffff0080752b4: csel x25, x10, x9, eq
csel x25, x10, x9, eq
.globl _n51_wifi_core_code_fffffff0080752b8
_n51_wifi_core_code_fffffff0080752b8:
// 0xfffffff0080752b8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080752bc
_n51_wifi_core_code_fffffff0080752bc:
// 0xfffffff0080752bc: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff0080752c0
_n51_wifi_core_code_fffffff0080752c0:
// 0xfffffff0080752c0: str x0, [sp, #0xa8]
str x0, [sp, #0xa8]
.globl _n51_wifi_core_code_fffffff0080752c4
_n51_wifi_core_code_fffffff0080752c4:
// 0xfffffff0080752c4: ldr x0, [x21, #0xb8]
ldr x0, [x21, #0xb8]
.globl _n51_wifi_core_code_fffffff0080752c8
_n51_wifi_core_code_fffffff0080752c8:
// 0xfffffff0080752c8: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff0080752cc
_n51_wifi_core_code_fffffff0080752cc:
// 0xfffffff0080752cc: mov x17, x0
mov x17, x0
.globl _n51_wifi_core_code_fffffff0080752d0
_n51_wifi_core_code_fffffff0080752d0:
// 0xfffffff0080752d0: ldp w2, w3, [x27]
ldp w2, w3, [x27]
.globl _n51_wifi_core_code_fffffff0080752d4
_n51_wifi_core_code_fffffff0080752d4:
// 0xfffffff0080752d4: ldp w26, w4, [x27, #8]
ldp w26, w4, [x27, #8]
.globl _n51_wifi_core_code_fffffff0080752d8
_n51_wifi_core_code_fffffff0080752d8:
// 0xfffffff0080752d8: ubfx w5, w26, #0xc, #4
ubfx w5, w26, #0xc, #4
.globl _n51_wifi_core_code_fffffff0080752dc
_n51_wifi_core_code_fffffff0080752dc:
// 0xfffffff0080752dc: ldr x0, [x21, #0xc8]
ldr x0, [x21, #0xc8]
.globl _n51_wifi_core_code_fffffff0080752e0
_n51_wifi_core_code_fffffff0080752e0:
// 0xfffffff0080752e0: cbz x0, #0xfffffff00807531c
cbz x0, _n51_wifi_core_code_fffffff00807531c
.globl _n51_wifi_core_code_fffffff0080752e4
_n51_wifi_core_code_fffffff0080752e4:
// 0xfffffff0080752e4: mov x22, x17
mov x22, x17
.globl _n51_wifi_core_code_fffffff0080752e8
_n51_wifi_core_code_fffffff0080752e8:
// 0xfffffff0080752e8: mov x27, x2
mov x27, x2
.globl _n51_wifi_core_code_fffffff0080752ec
_n51_wifi_core_code_fffffff0080752ec:
// 0xfffffff0080752ec: mov x24, x3
mov x24, x3
.globl _n51_wifi_core_code_fffffff0080752f0
_n51_wifi_core_code_fffffff0080752f0:
// 0xfffffff0080752f0: mov x23, x20
mov x23, x20
.globl _n51_wifi_core_code_fffffff0080752f4
_n51_wifi_core_code_fffffff0080752f4:
// 0xfffffff0080752f4: mov x20, x4
mov x20, x4
.globl _n51_wifi_core_code_fffffff0080752f8
_n51_wifi_core_code_fffffff0080752f8:
// 0xfffffff0080752f8: mov x28, x5
mov x28, x5
.globl _n51_wifi_core_code_fffffff0080752fc
_n51_wifi_core_code_fffffff0080752fc:
// 0xfffffff0080752fc: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff008075300
_n51_wifi_core_code_fffffff008075300:
// 0xfffffff008075300: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff008075304
_n51_wifi_core_code_fffffff008075304:
// 0xfffffff008075304: mov x5, x28
mov x5, x28
.globl _n51_wifi_core_code_fffffff008075308
_n51_wifi_core_code_fffffff008075308:
// 0xfffffff008075308: mov x4, x20
mov x4, x20
.globl _n51_wifi_core_code_fffffff00807530c
_n51_wifi_core_code_fffffff00807530c:
// 0xfffffff00807530c: mov x20, x23
mov x20, x23
.globl _n51_wifi_core_code_fffffff008075310
_n51_wifi_core_code_fffffff008075310:
// 0xfffffff008075310: mov x3, x24
mov x3, x24
.globl _n51_wifi_core_code_fffffff008075314
_n51_wifi_core_code_fffffff008075314:
// 0xfffffff008075314: mov x2, x27
mov x2, x27
.globl _n51_wifi_core_code_fffffff008075318
_n51_wifi_core_code_fffffff008075318:
// 0xfffffff008075318: mov x17, x22
mov x17, x22
.globl _n51_wifi_core_code_fffffff00807531c
_n51_wifi_core_code_fffffff00807531c:
// 0xfffffff00807531c: ldp x1, x10, [x29, #-0x68]
ldp x1, x10, [x29, #-0x68]
.globl _n51_wifi_core_code_fffffff008075320
_n51_wifi_core_code_fffffff008075320:
// 0xfffffff008075320: ldp x12, x11, [x29, #-0x78]
ldp x12, x11, [x29, #-0x78]
.globl _n51_wifi_core_code_fffffff008075324
_n51_wifi_core_code_fffffff008075324:
// 0xfffffff008075324: ldp x14, x13, [x29, #-0x88]
ldp x14, x13, [x29, #-0x88]
.globl _n51_wifi_core_code_fffffff008075328
_n51_wifi_core_code_fffffff008075328:
// 0xfffffff008075328: ldp x16, x15, [x29, #-0x98]
ldp x16, x15, [x29, #-0x98]
.globl _n51_wifi_core_code_fffffff00807532c
_n51_wifi_core_code_fffffff00807532c:
// 0xfffffff00807532c: ldur x28, [x29, #-0xa0]
ldur x28, [x29, #-0xa0]
.globl _n51_wifi_core_code_fffffff008075330
_n51_wifi_core_code_fffffff008075330:
// 0xfffffff008075330: ldp x22, x24, [sp, #0xa0]
ldp x22, x24, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff008075334
_n51_wifi_core_code_fffffff008075334:
// 0xfffffff008075334: ldrb w8, [x21, #0xfc]
ldrb w8, [x21, #0xfc]
.globl _n51_wifi_core_code_fffffff008075338
_n51_wifi_core_code_fffffff008075338:
// 0xfffffff008075338: ldr w9, [x21, #0xf8]
ldr w9, [x21, #0xf8]
.globl _n51_wifi_core_code_fffffff00807533c
_n51_wifi_core_code_fffffff00807533c:
// 0xfffffff00807533c: stp x8, x9, [sp, #0x90]
stp x8, x9, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008075340
_n51_wifi_core_code_fffffff008075340:
// 0xfffffff008075340: stp x5, x0, [sp, #0x80]
stp x5, x0, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008075344
_n51_wifi_core_code_fffffff008075344:
// 0xfffffff008075344: stp x26, x4, [sp, #0x70]
stp x26, x4, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff008075348
_n51_wifi_core_code_fffffff008075348:
// 0xfffffff008075348: stp x2, x3, [sp, #0x60]
stp x2, x3, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00807534c
_n51_wifi_core_code_fffffff00807534c:
// 0xfffffff00807534c: stp x24, x17, [sp, #0x50]
stp x24, x17, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008075350
_n51_wifi_core_code_fffffff008075350:
// 0xfffffff008075350: stp x16, x25, [sp, #0x40]
stp x16, x25, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008075354
_n51_wifi_core_code_fffffff008075354:
// 0xfffffff008075354: stp x28, x22, [sp, #0x30]
stp x28, x22, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008075358
_n51_wifi_core_code_fffffff008075358:
// 0xfffffff008075358: stp x14, x15, [sp, #0x20]
stp x14, x15, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00807535c
_n51_wifi_core_code_fffffff00807535c:
// 0xfffffff00807535c: adrp x2, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008075360
_n51_wifi_core_code_fffffff008075360:
// 0xfffffff008075360: add x2, x2, #0x704
adrp x2, L_n51_commander_string_fffffff00725f704@PAGE
add x2, x2, L_n51_commander_string_fffffff00725f704@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075364
_n51_wifi_core_code_fffffff008075364:
// 0xfffffff008075364: stp x12, x13, [sp, #0x10]
stp x12, x13, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008075368
_n51_wifi_core_code_fffffff008075368:
// 0xfffffff008075368: stp x20, x11, [sp]
stp x20, x11, [sp]
.globl _n51_wifi_core_code_fffffff00807536c
_n51_wifi_core_code_fffffff00807536c:
// 0xfffffff00807536c: mov x0, x10
mov x0, x10
.globl _n51_wifi_core_code_fffffff008075370
_n51_wifi_core_code_fffffff008075370:
// 0xfffffff008075370: bl #0xfffffff007aefec4
bl _snprintf
.globl _n51_wifi_core_code_fffffff008075374
_n51_wifi_core_code_fffffff008075374:
// 0xfffffff008075374: cmp w0, #1
cmp w0, #1
.globl _n51_wifi_core_code_fffffff008075378
_n51_wifi_core_code_fffffff008075378:
// 0xfffffff008075378: b.lt #0xfffffff008075388
b.lt _n51_wifi_core_code_fffffff008075388
.globl _n51_wifi_core_code_fffffff00807537c
_n51_wifi_core_code_fffffff00807537c:
// 0xfffffff00807537c: ldr w8, [x19, #0x10]
ldr w8, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008075380
_n51_wifi_core_code_fffffff008075380:
// 0xfffffff008075380: add w8, w8, w0
add w8, w8, w0
.globl _n51_wifi_core_code_fffffff008075384
_n51_wifi_core_code_fffffff008075384:
// 0xfffffff008075384: str w8, [x19, #0x10]
str w8, [x19, #0x10]
.globl _n51_wifi_core_code_fffffff008075388
_n51_wifi_core_code_fffffff008075388:
// 0xfffffff008075388: ldp x29, x30, [sp, #0x150]
ldp x29, x30, [sp, #0x150]
.globl _n51_wifi_core_code_fffffff00807538c
_n51_wifi_core_code_fffffff00807538c:
// 0xfffffff00807538c: ldp x20, x19, [sp, #0x140]
ldp x20, x19, [sp, #0x140]
.globl _n51_wifi_core_code_fffffff008075390
_n51_wifi_core_code_fffffff008075390:
// 0xfffffff008075390: ldp x22, x21, [sp, #0x130]
ldp x22, x21, [sp, #0x130]
.globl _n51_wifi_core_code_fffffff008075394
_n51_wifi_core_code_fffffff008075394:
// 0xfffffff008075394: ldp x24, x23, [sp, #0x120]
ldp x24, x23, [sp, #0x120]
.globl _n51_wifi_core_code_fffffff008075398
_n51_wifi_core_code_fffffff008075398:
// 0xfffffff008075398: ldp x26, x25, [sp, #0x110]
ldp x26, x25, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff00807539c
_n51_wifi_core_code_fffffff00807539c:
// 0xfffffff00807539c: ldp x28, x27, [sp, #0x100]
ldp x28, x27, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff0080753a0
_n51_wifi_core_code_fffffff0080753a0:
// 0xfffffff0080753a0: add sp, sp, #0x160
add sp, sp, #0x160
.globl _n51_wifi_core_code_fffffff0080753a4
_n51_wifi_core_code_fffffff0080753a4:
// 0xfffffff0080753a4: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080753a8
_n51_wifi_core_code_fffffff0080753a8:
// 0xfffffff0080753a8: ldr x8, [x1, #0xb8]
ldr x8, [x1, #0xb8]
.globl _n51_wifi_core_code_fffffff0080753ac
_n51_wifi_core_code_fffffff0080753ac:
// 0xfffffff0080753ac: cmp x8, x2
cmp x8, x2
.globl _n51_wifi_core_code_fffffff0080753b0
_n51_wifi_core_code_fffffff0080753b0:
// 0xfffffff0080753b0: cset w8, eq
cset w8, eq
.globl _n51_wifi_core_code_fffffff0080753b4
_n51_wifi_core_code_fffffff0080753b4:
// 0xfffffff0080753b4: lsl w0, w8, #2
lsl w0, w8, #2
.globl _n51_wifi_core_code_fffffff0080753b8
_n51_wifi_core_code_fffffff0080753b8:
// 0xfffffff0080753b8: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080753bc
_n51_wifi_core_code_fffffff0080753bc:
// 0xfffffff0080753bc: stp x26, x25, [sp, #-0x50]!
stp x26, x25, [sp, #-0x50]!
.globl _n51_wifi_core_code_fffffff0080753c0
_n51_wifi_core_code_fffffff0080753c0:
// 0xfffffff0080753c0: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080753c4
_n51_wifi_core_code_fffffff0080753c4:
// 0xfffffff0080753c4: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080753c8
_n51_wifi_core_code_fffffff0080753c8:
// 0xfffffff0080753c8: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080753cc
_n51_wifi_core_code_fffffff0080753cc:
// 0xfffffff0080753cc: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080753d0
_n51_wifi_core_code_fffffff0080753d0:
// 0xfffffff0080753d0: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff0080753d4
_n51_wifi_core_code_fffffff0080753d4:
// 0xfffffff0080753d4: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff0080753d8
_n51_wifi_core_code_fffffff0080753d8:
// 0xfffffff0080753d8: ldr w9, [x21, #0xa4]!
ldr w9, [x21, #0xa4]!
.globl _n51_wifi_core_code_fffffff0080753dc
_n51_wifi_core_code_fffffff0080753dc:
// 0xfffffff0080753dc: ldr w8, [x21, #4]
ldr w8, [x21, #4]
.globl _n51_wifi_core_code_fffffff0080753e0
_n51_wifi_core_code_fffffff0080753e0:
// 0xfffffff0080753e0: cmp w9, w8
cmp w9, w8
.globl _n51_wifi_core_code_fffffff0080753e4
_n51_wifi_core_code_fffffff0080753e4:
// 0xfffffff0080753e4: b.hs #0xfffffff008075498
b.hs _n51_wifi_core_code_fffffff008075498
.globl _n51_wifi_core_code_fffffff0080753e8
_n51_wifi_core_code_fffffff0080753e8:
// 0xfffffff0080753e8: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff0080753ec
_n51_wifi_core_code_fffffff0080753ec:
// 0xfffffff0080753ec: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff0080753f0
_n51_wifi_core_code_fffffff0080753f0:
// 0xfffffff0080753f0: ldrh w9, [x1]
ldrh w9, [x1]
.globl _n51_wifi_core_code_fffffff0080753f4
_n51_wifi_core_code_fffffff0080753f4:
// 0xfffffff0080753f4: ldr w10, [x21]
ldr w10, [x21]
.globl _n51_wifi_core_code_fffffff0080753f8
_n51_wifi_core_code_fffffff0080753f8:
// 0xfffffff0080753f8: sub w10, w8, w10
sub w10, w8, w10
.globl _n51_wifi_core_code_fffffff0080753fc
_n51_wifi_core_code_fffffff0080753fc:
// 0xfffffff0080753fc: cmp w10, w9
cmp w10, w9
.globl _n51_wifi_core_code_fffffff008075400
_n51_wifi_core_code_fffffff008075400:
// 0xfffffff008075400: b.hi #0xfffffff00807540c
b.hi _n51_wifi_core_code_fffffff00807540c
.globl _n51_wifi_core_code_fffffff008075404
_n51_wifi_core_code_fffffff008075404:
// 0xfffffff008075404: ldr w9, [x21]
ldr w9, [x21]
.globl _n51_wifi_core_code_fffffff008075408
_n51_wifi_core_code_fffffff008075408:
// 0xfffffff008075408: sub w9, w8, w9
sub w9, w8, w9
.globl _n51_wifi_core_code_fffffff00807540c
_n51_wifi_core_code_fffffff00807540c:
// 0xfffffff00807540c: strh w9, [x19]
strh w9, [x19]
.globl _n51_wifi_core_code_fffffff008075410
_n51_wifi_core_code_fffffff008075410:
// 0xfffffff008075410: tst w9, #0xffff
tst w9, #0xffff
.globl _n51_wifi_core_code_fffffff008075414
_n51_wifi_core_code_fffffff008075414:
// 0xfffffff008075414: b.eq #0xfffffff008075498
b.eq _n51_wifi_core_code_fffffff008075498
.globl _n51_wifi_core_code_fffffff008075418
_n51_wifi_core_code_fffffff008075418:
// 0xfffffff008075418: mov w24, #0
mov w24, #0
.globl _n51_wifi_core_code_fffffff00807541c
_n51_wifi_core_code_fffffff00807541c:
// 0xfffffff00807541c: mov w25, #0x1389
mov w25, #0x1389
.globl _n51_wifi_core_code_fffffff008075420
_n51_wifi_core_code_fffffff008075420:
// 0xfffffff008075420: adrp x22, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008075424
_n51_wifi_core_code_fffffff008075424:
// 0xfffffff008075424: add x22, x22, #0x78f
adrp x22, L_n51_commander_string_fffffff00725f78f@PAGE
add x22, x22, L_n51_commander_string_fffffff00725f78f@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075428
_n51_wifi_core_code_fffffff008075428:
// 0xfffffff008075428: ldr x0, [x20, #0x70]
ldr x0, [x20, #0x70]
.globl _n51_wifi_core_code_fffffff00807542c
_n51_wifi_core_code_fffffff00807542c:
// 0xfffffff00807542c: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff008075430
_n51_wifi_core_code_fffffff008075430:
// 0xfffffff008075430: cbz x0, #0xfffffff008075498
cbz x0, _n51_wifi_core_code_fffffff008075498
.globl _n51_wifi_core_code_fffffff008075434
_n51_wifi_core_code_fffffff008075434:
// 0xfffffff008075434: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff008075438
_n51_wifi_core_code_fffffff008075438:
// 0xfffffff008075438: ldr x0, [x19, #8]
ldr x0, [x19, #8]
.globl _n51_wifi_core_code_fffffff00807543c
_n51_wifi_core_code_fffffff00807543c:
// 0xfffffff00807543c: ldr x1, [x23, #0xb8]
ldr x1, [x23, #0xb8]
.globl _n51_wifi_core_code_fffffff008075440
_n51_wifi_core_code_fffffff008075440:
// 0xfffffff008075440: bl #0xfffffff0080532ac
bl _n51_wifi_core_code_fffffff0080532ac
.globl _n51_wifi_core_code_fffffff008075444
_n51_wifi_core_code_fffffff008075444:
// 0xfffffff008075444: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075448
_n51_wifi_core_code_fffffff008075448:
// 0xfffffff008075448: bl #0xfffffff007bd7dc4
bl _OSIncrementAtomic
.globl _n51_wifi_core_code_fffffff00807544c
_n51_wifi_core_code_fffffff00807544c:
// 0xfffffff00807544c: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008075450
_n51_wifi_core_code_fffffff008075450:
// 0xfffffff008075450: bl #0xfffffff008072284
bl _n51_wifi_core_code_fffffff008072284
.globl _n51_wifi_core_code_fffffff008075454
_n51_wifi_core_code_fffffff008075454:
// 0xfffffff008075454: cmp x0, x25
cmp x0, x25
.globl _n51_wifi_core_code_fffffff008075458
_n51_wifi_core_code_fffffff008075458:
// 0xfffffff008075458: b.lo #0xfffffff008075478
b.lo _n51_wifi_core_code_fffffff008075478
.globl _n51_wifi_core_code_fffffff00807545c
_n51_wifi_core_code_fffffff00807545c:
// 0xfffffff00807545c: ldr x1, [x20, #0xe0]
ldr x1, [x20, #0xe0]
.globl _n51_wifi_core_code_fffffff008075460
_n51_wifi_core_code_fffffff008075460:
// 0xfffffff008075460: mov w3, #1
mov w3, #1
.globl _n51_wifi_core_code_fffffff008075464
_n51_wifi_core_code_fffffff008075464:
// 0xfffffff008075464: mov w4, #3
mov w4, #3
.globl _n51_wifi_core_code_fffffff008075468
_n51_wifi_core_code_fffffff008075468:
// 0xfffffff008075468: mov x5, #-1
mov x5, #-1
.globl _n51_wifi_core_code_fffffff00807546c
_n51_wifi_core_code_fffffff00807546c:
// 0xfffffff00807546c: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008075470
_n51_wifi_core_code_fffffff008075470:
// 0xfffffff008075470: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff008075474
_n51_wifi_core_code_fffffff008075474:
// 0xfffffff008075474: bl #0xfffffff0080722e4
bl _n51_wifi_core_code_fffffff0080722e4
.globl _n51_wifi_core_code_fffffff008075478
_n51_wifi_core_code_fffffff008075478:
// 0xfffffff008075478: mov w1, #2
mov w1, #2
.globl _n51_wifi_core_code_fffffff00807547c
_n51_wifi_core_code_fffffff00807547c:
// 0xfffffff00807547c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff008075480
_n51_wifi_core_code_fffffff008075480:
// 0xfffffff008075480: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff008075484
_n51_wifi_core_code_fffffff008075484:
// 0xfffffff008075484: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff008075488
_n51_wifi_core_code_fffffff008075488:
// 0xfffffff008075488: add w24, w24, #1
add w24, w24, #1
.globl _n51_wifi_core_code_fffffff00807548c
_n51_wifi_core_code_fffffff00807548c:
// 0xfffffff00807548c: ldrh w8, [x19]
ldrh w8, [x19]
.globl _n51_wifi_core_code_fffffff008075490
_n51_wifi_core_code_fffffff008075490:
// 0xfffffff008075490: cmp w24, w8
cmp w24, w8
.globl _n51_wifi_core_code_fffffff008075494
_n51_wifi_core_code_fffffff008075494:
// 0xfffffff008075494: b.lo #0xfffffff008075428
b.lo _n51_wifi_core_code_fffffff008075428
.globl _n51_wifi_core_code_fffffff008075498
_n51_wifi_core_code_fffffff008075498:
// 0xfffffff008075498: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff00807549c
_n51_wifi_core_code_fffffff00807549c:
// 0xfffffff00807549c: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080754a0
_n51_wifi_core_code_fffffff0080754a0:
// 0xfffffff0080754a0: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff0080754a4
_n51_wifi_core_code_fffffff0080754a4:
// 0xfffffff0080754a4: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff0080754a8
_n51_wifi_core_code_fffffff0080754a8:
// 0xfffffff0080754a8: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080754ac
_n51_wifi_core_code_fffffff0080754ac:
// 0xfffffff0080754ac: ldp x26, x25, [sp], #0x50
ldp x26, x25, [sp], #0x50
.globl _n51_wifi_core_code_fffffff0080754b0
_n51_wifi_core_code_fffffff0080754b0:
// 0xfffffff0080754b0: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080754b4
_n51_wifi_core_code_fffffff0080754b4:
// 0xfffffff0080754b4: sub sp, sp, #0xa0
sub sp, sp, #0xa0
.globl _n51_wifi_core_code_fffffff0080754b8
_n51_wifi_core_code_fffffff0080754b8:
// 0xfffffff0080754b8: stp x28, x27, [sp, #0x40]
stp x28, x27, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff0080754bc
_n51_wifi_core_code_fffffff0080754bc:
// 0xfffffff0080754bc: stp x26, x25, [sp, #0x50]
stp x26, x25, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080754c0
_n51_wifi_core_code_fffffff0080754c0:
// 0xfffffff0080754c0: stp x24, x23, [sp, #0x60]
stp x24, x23, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff0080754c4
_n51_wifi_core_code_fffffff0080754c4:
// 0xfffffff0080754c4: stp x22, x21, [sp, #0x70]
stp x22, x21, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff0080754c8
_n51_wifi_core_code_fffffff0080754c8:
// 0xfffffff0080754c8: stp x20, x19, [sp, #0x80]
stp x20, x19, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff0080754cc
_n51_wifi_core_code_fffffff0080754cc:
// 0xfffffff0080754cc: stp x29, x30, [sp, #0x90]
stp x29, x30, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff0080754d0
_n51_wifi_core_code_fffffff0080754d0:
// 0xfffffff0080754d0: add x29, sp, #0x90
add x29, sp, #0x90
.globl _n51_wifi_core_code_fffffff0080754d4
_n51_wifi_core_code_fffffff0080754d4:
// 0xfffffff0080754d4: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff0080754d8
_n51_wifi_core_code_fffffff0080754d8:
// 0xfffffff0080754d8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff0080754dc
_n51_wifi_core_code_fffffff0080754dc:
// 0xfffffff0080754dc: ldr x0, [x1, #8]
ldr x0, [x1, #8]
.globl _n51_wifi_core_code_fffffff0080754e0
_n51_wifi_core_code_fffffff0080754e0:
// 0xfffffff0080754e0: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff0080754e4
_n51_wifi_core_code_fffffff0080754e4:
// 0xfffffff0080754e4: cbz x0, #0xfffffff00807570c
cbz x0, _n51_wifi_core_code_fffffff00807570c
.globl _n51_wifi_core_code_fffffff0080754e8
_n51_wifi_core_code_fffffff0080754e8:
// 0xfffffff0080754e8: mov x28, x0
mov x28, x0
.globl _n51_wifi_core_code_fffffff0080754ec
_n51_wifi_core_code_fffffff0080754ec:
// 0xfffffff0080754ec: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff0080754f0
_n51_wifi_core_code_fffffff0080754f0:
// 0xfffffff0080754f0: add x21, x19, #0xa4
add x21, x19, #0xa4
.globl _n51_wifi_core_code_fffffff0080754f4
_n51_wifi_core_code_fffffff0080754f4:
// 0xfffffff0080754f4: adr x22, #0xfffffff0080753a8
adrp x22, _n51_wifi_core_code_fffffff0080753a8@PAGE
add x22, x22, _n51_wifi_core_code_fffffff0080753a8@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080754f8
_n51_wifi_core_code_fffffff0080754f8:
// 0xfffffff0080754f8: nop 
nop 
.globl _n51_wifi_core_code_fffffff0080754fc
_n51_wifi_core_code_fffffff0080754fc:
// 0xfffffff0080754fc: adrp x24, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008075500
_n51_wifi_core_code_fffffff008075500:
// 0xfffffff008075500: add x24, x24, #0x808
adrp x24, L_n51_commander_string_fffffff00725f808@PAGE
add x24, x24, L_n51_commander_string_fffffff00725f808@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075504
_n51_wifi_core_code_fffffff008075504:
// 0xfffffff008075504: adrp x25, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008075508
_n51_wifi_core_code_fffffff008075508:
// 0xfffffff008075508: add x25, x25, #0x81b
adrp x25, L_n51_commander_string_fffffff00725f81b@PAGE
add x25, x25, L_n51_commander_string_fffffff00725f81b@PAGEOFF
.globl _n51_wifi_core_code_fffffff00807550c
_n51_wifi_core_code_fffffff00807550c:
// 0xfffffff00807550c: adrp x26, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008075510
_n51_wifi_core_code_fffffff008075510:
// 0xfffffff008075510: add x26, x26, #0xda4
adrp x26, L_n51_commander_string_fffffff00725eda4@PAGE
add x26, x26, L_n51_commander_string_fffffff00725eda4@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075514
_n51_wifi_core_code_fffffff008075514:
// 0xfffffff008075514: b #0xfffffff0080756a0
b _n51_wifi_core_code_fffffff0080756a0
.globl _n51_wifi_core_code_fffffff008075518
_n51_wifi_core_code_fffffff008075518:
// 0xfffffff008075518: mov x27, x0
mov x27, x0
.globl _n51_wifi_core_code_fffffff00807551c
_n51_wifi_core_code_fffffff00807551c:
// 0xfffffff00807551c: ldr w28, [x28, #0x3c]
ldr w28, [x28, #0x3c]
.globl _n51_wifi_core_code_fffffff008075520
_n51_wifi_core_code_fffffff008075520:
// 0xfffffff008075520: bl #0xfffffff008072284
bl _n51_wifi_core_code_fffffff008072284
.globl _n51_wifi_core_code_fffffff008075524
_n51_wifi_core_code_fffffff008075524:
// 0xfffffff008075524: ldr w8, [x19, #0xb8]
ldr w8, [x19, #0xb8]
.globl _n51_wifi_core_code_fffffff008075528
_n51_wifi_core_code_fffffff008075528:
// 0xfffffff008075528: cmp x0, x8
cmp x0, x8
.globl _n51_wifi_core_code_fffffff00807552c
_n51_wifi_core_code_fffffff00807552c:
// 0xfffffff00807552c: b.ls #0xfffffff00807554c
b.ls _n51_wifi_core_code_fffffff00807554c
.globl _n51_wifi_core_code_fffffff008075530
_n51_wifi_core_code_fffffff008075530:
// 0xfffffff008075530: ldr x1, [x19, #0xe0]
ldr x1, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008075534
_n51_wifi_core_code_fffffff008075534:
// 0xfffffff008075534: mov w3, #1
mov w3, #1
.globl _n51_wifi_core_code_fffffff008075538
_n51_wifi_core_code_fffffff008075538:
// 0xfffffff008075538: mov w4, #3
mov w4, #3
.globl _n51_wifi_core_code_fffffff00807553c
_n51_wifi_core_code_fffffff00807553c:
// 0xfffffff00807553c: mov x5, #-1
mov x5, #-1
.globl _n51_wifi_core_code_fffffff008075540
_n51_wifi_core_code_fffffff008075540:
// 0xfffffff008075540: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff008075544
_n51_wifi_core_code_fffffff008075544:
// 0xfffffff008075544: mov x2, x24
mov x2, x24
.globl _n51_wifi_core_code_fffffff008075548
_n51_wifi_core_code_fffffff008075548:
// 0xfffffff008075548: bl #0xfffffff0080722e4
bl _n51_wifi_core_code_fffffff0080722e4
.globl _n51_wifi_core_code_fffffff00807554c
_n51_wifi_core_code_fffffff00807554c:
// 0xfffffff00807554c: cbnz w28, #0xfffffff0080755c0
cbnz w28, _n51_wifi_core_code_fffffff0080755c0
.globl _n51_wifi_core_code_fffffff008075550
_n51_wifi_core_code_fffffff008075550:
// 0xfffffff008075550: ldrb w8, [x27, #0xfc]
ldrb w8, [x27, #0xfc]
.globl _n51_wifi_core_code_fffffff008075554
_n51_wifi_core_code_fffffff008075554:
// 0xfffffff008075554: cbnz w8, #0xfffffff00807561c
cbnz w8, _n51_wifi_core_code_fffffff00807561c
.globl _n51_wifi_core_code_fffffff008075558
_n51_wifi_core_code_fffffff008075558:
// 0xfffffff008075558: mov w1, #3
mov w1, #3
.globl _n51_wifi_core_code_fffffff00807555c
_n51_wifi_core_code_fffffff00807555c:
// 0xfffffff00807555c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075560
_n51_wifi_core_code_fffffff008075560:
// 0xfffffff008075560: mov x2, x27
mov x2, x27
.globl _n51_wifi_core_code_fffffff008075564
_n51_wifi_core_code_fffffff008075564:
// 0xfffffff008075564: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff008075568
_n51_wifi_core_code_fffffff008075568:
// 0xfffffff008075568: str wzr, [x19, #0xb0]
str wzr, [x19, #0xb0]
.globl _n51_wifi_core_code_fffffff00807556c
_n51_wifi_core_code_fffffff00807556c:
// 0xfffffff00807556c: b #0xfffffff0080756f0
b _n51_wifi_core_code_fffffff0080756f0
.globl _n51_wifi_core_code_fffffff008075570
_n51_wifi_core_code_fffffff008075570:
// 0xfffffff008075570: mov x0, x28
mov x0, x28
.globl _n51_wifi_core_code_fffffff008075574
_n51_wifi_core_code_fffffff008075574:
// 0xfffffff008075574: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff008075578
_n51_wifi_core_code_fffffff008075578:
// 0xfffffff008075578: str x0, [sp, #0x38]
str x0, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff00807557c
_n51_wifi_core_code_fffffff00807557c:
// 0xfffffff00807557c: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff008075580
_n51_wifi_core_code_fffffff008075580:
// 0xfffffff008075580: ldr w1, [x28, #0x3c]
ldr w1, [x28, #0x3c]
.globl _n51_wifi_core_code_fffffff008075584
_n51_wifi_core_code_fffffff008075584:
// 0xfffffff008075584: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075588
_n51_wifi_core_code_fffffff008075588:
// 0xfffffff008075588: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff00807558c
_n51_wifi_core_code_fffffff00807558c:
// 0xfffffff00807558c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075590
_n51_wifi_core_code_fffffff008075590:
// 0xfffffff008075590: ldr x8, [sp, #0x38]
ldr x8, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff008075594
_n51_wifi_core_code_fffffff008075594:
// 0xfffffff008075594: stp x8, x0, [sp, #0x10]
stp x8, x0, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008075598
_n51_wifi_core_code_fffffff008075598:
// 0xfffffff008075598: adrp x8, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807559c
_n51_wifi_core_code_fffffff00807559c:
// 0xfffffff00807559c: add x8, x8, #0x7ee
adrp x8, L_n51_commander_string_fffffff00725f7ee@PAGE
add x8, x8, L_n51_commander_string_fffffff00725f7ee@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080755a0
_n51_wifi_core_code_fffffff0080755a0:
// 0xfffffff0080755a0: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff0080755a4
_n51_wifi_core_code_fffffff0080755a4:
// 0xfffffff0080755a4: mov w8, #0x3a0
mov w8, #0x3a0
.globl _n51_wifi_core_code_fffffff0080755a8
_n51_wifi_core_code_fffffff0080755a8:
// 0xfffffff0080755a8: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080755ac
_n51_wifi_core_code_fffffff0080755ac:
// 0xfffffff0080755ac: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff0080755b0
_n51_wifi_core_code_fffffff0080755b0:
// 0xfffffff0080755b0: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080755b4
_n51_wifi_core_code_fffffff0080755b4:
// 0xfffffff0080755b4: add x1, x1, #0x79f
adrp x1, L_n51_commander_string_fffffff00725f79f@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f79f@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080755b8
_n51_wifi_core_code_fffffff0080755b8:
// 0xfffffff0080755b8: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff0080755bc
_n51_wifi_core_code_fffffff0080755bc:
// 0xfffffff0080755bc: b #0xfffffff0080756c8
b _n51_wifi_core_code_fffffff0080756c8
.globl _n51_wifi_core_code_fffffff0080755c0
_n51_wifi_core_code_fffffff0080755c0:
// 0xfffffff0080755c0: str w28, [x27, #0xf8]
str w28, [x27, #0xf8]
.globl _n51_wifi_core_code_fffffff0080755c4
_n51_wifi_core_code_fffffff0080755c4:
// 0xfffffff0080755c4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff0080755c8
_n51_wifi_core_code_fffffff0080755c8:
// 0xfffffff0080755c8: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_core_code_fffffff0080755cc
_n51_wifi_core_code_fffffff0080755cc:
// 0xfffffff0080755cc: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff0080755d0
_n51_wifi_core_code_fffffff0080755d0:
// 0xfffffff0080755d0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080755d4
_n51_wifi_core_code_fffffff0080755d4:
// 0xfffffff0080755d4: mov x2, x27
mov x2, x27
.globl _n51_wifi_core_code_fffffff0080755d8
_n51_wifi_core_code_fffffff0080755d8:
// 0xfffffff0080755d8: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff0080755dc
_n51_wifi_core_code_fffffff0080755dc:
// 0xfffffff0080755dc: mov w8, #0x2ed
mov w8, #0x2ed
.globl _n51_wifi_core_code_fffffff0080755e0
_n51_wifi_core_code_fffffff0080755e0:
// 0xfffffff0080755e0: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff0080755e4
_n51_wifi_core_code_fffffff0080755e4:
// 0xfffffff0080755e4: cmp w28, w8
cmp w28, w8
.globl _n51_wifi_core_code_fffffff0080755e8
_n51_wifi_core_code_fffffff0080755e8:
// 0xfffffff0080755e8: b.eq #0xfffffff008075638
b.eq _n51_wifi_core_code_fffffff008075638
.globl _n51_wifi_core_code_fffffff0080755ec
_n51_wifi_core_code_fffffff0080755ec:
// 0xfffffff0080755ec: ldr x1, [x19, #0xe0]
ldr x1, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080755f0
_n51_wifi_core_code_fffffff0080755f0:
// 0xfffffff0080755f0: ldr x8, [x1, #0x138]
ldr x8, [x1, #0x138]
.globl _n51_wifi_core_code_fffffff0080755f4
_n51_wifi_core_code_fffffff0080755f4:
// 0xfffffff0080755f4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080755f8
_n51_wifi_core_code_fffffff0080755f8:
// 0xfffffff0080755f8: tbz w8, #0x1f, #0xfffffff008075640
tbz w8, #0x1f, _n51_wifi_core_code_fffffff008075640
.globl _n51_wifi_core_code_fffffff0080755fc
_n51_wifi_core_code_fffffff0080755fc:
// 0xfffffff0080755fc: mov w23, #1
mov w23, #1
.globl _n51_wifi_core_code_fffffff008075600
_n51_wifi_core_code_fffffff008075600:
// 0xfffffff008075600: mov w3, #1
mov w3, #1
.globl _n51_wifi_core_code_fffffff008075604
_n51_wifi_core_code_fffffff008075604:
// 0xfffffff008075604: mov w4, #4
mov w4, #4
.globl _n51_wifi_core_code_fffffff008075608
_n51_wifi_core_code_fffffff008075608:
// 0xfffffff008075608: mov x5, #-1
mov x5, #-1
.globl _n51_wifi_core_code_fffffff00807560c
_n51_wifi_core_code_fffffff00807560c:
// 0xfffffff00807560c: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff008075610
_n51_wifi_core_code_fffffff008075610:
// 0xfffffff008075610: mov x2, x26
mov x2, x26
.globl _n51_wifi_core_code_fffffff008075614
_n51_wifi_core_code_fffffff008075614:
// 0xfffffff008075614: bl #0xfffffff0080722e4
bl _n51_wifi_core_code_fffffff0080722e4
.globl _n51_wifi_core_code_fffffff008075618
_n51_wifi_core_code_fffffff008075618:
// 0xfffffff008075618: b #0xfffffff0080756f0
b _n51_wifi_core_code_fffffff0080756f0
.globl _n51_wifi_core_code_fffffff00807561c
_n51_wifi_core_code_fffffff00807561c:
// 0xfffffff00807561c: str wzr, [x27, #0xf8]
str wzr, [x27, #0xf8]
.globl _n51_wifi_core_code_fffffff008075620
_n51_wifi_core_code_fffffff008075620:
// 0xfffffff008075620: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075624
_n51_wifi_core_code_fffffff008075624:
// 0xfffffff008075624: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_core_code_fffffff008075628
_n51_wifi_core_code_fffffff008075628:
// 0xfffffff008075628: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff00807562c
_n51_wifi_core_code_fffffff00807562c:
// 0xfffffff00807562c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075630
_n51_wifi_core_code_fffffff008075630:
// 0xfffffff008075630: mov x2, x27
mov x2, x27
.globl _n51_wifi_core_code_fffffff008075634
_n51_wifi_core_code_fffffff008075634:
// 0xfffffff008075634: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff008075638
_n51_wifi_core_code_fffffff008075638:
// 0xfffffff008075638: mov w23, #1
mov w23, #1
.globl _n51_wifi_core_code_fffffff00807563c
_n51_wifi_core_code_fffffff00807563c:
// 0xfffffff00807563c: b #0xfffffff0080756f0
b _n51_wifi_core_code_fffffff0080756f0
.globl _n51_wifi_core_code_fffffff008075640
_n51_wifi_core_code_fffffff008075640:
// 0xfffffff008075640: add x8, x27, #0x20
add x8, x27, #0x20
.globl _n51_wifi_core_code_fffffff008075644
_n51_wifi_core_code_fffffff008075644:
// 0xfffffff008075644: str x8, [sp, #0x38]
str x8, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff008075648
_n51_wifi_core_code_fffffff008075648:
// 0xfffffff008075648: ldrh w8, [x27, #0xb0]
ldrh w8, [x27, #0xb0]
.globl _n51_wifi_core_code_fffffff00807564c
_n51_wifi_core_code_fffffff00807564c:
// 0xfffffff00807564c: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008075650
_n51_wifi_core_code_fffffff008075650:
// 0xfffffff008075650: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff008075654
_n51_wifi_core_code_fffffff008075654:
// 0xfffffff008075654: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075658
_n51_wifi_core_code_fffffff008075658:
// 0xfffffff008075658: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff00807565c
_n51_wifi_core_code_fffffff00807565c:
// 0xfffffff00807565c: mov x23, x1
mov x23, x1
.globl _n51_wifi_core_code_fffffff008075660
_n51_wifi_core_code_fffffff008075660:
// 0xfffffff008075660: mov x1, x28
mov x1, x28
.globl _n51_wifi_core_code_fffffff008075664
_n51_wifi_core_code_fffffff008075664:
// 0xfffffff008075664: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075668
_n51_wifi_core_code_fffffff008075668:
// 0xfffffff008075668: ldr x8, [sp, #0x38]
ldr x8, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff00807566c
_n51_wifi_core_code_fffffff00807566c:
// 0xfffffff00807566c: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008075670
_n51_wifi_core_code_fffffff008075670:
// 0xfffffff008075670: ldr x8, [sp, #0x30]
ldr x8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff008075674
_n51_wifi_core_code_fffffff008075674:
// 0xfffffff008075674: stp x8, x0, [sp, #0x18]
stp x8, x0, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff008075678
_n51_wifi_core_code_fffffff008075678:
// 0xfffffff008075678: adrp x8, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807567c
_n51_wifi_core_code_fffffff00807567c:
// 0xfffffff00807567c: add x8, x8, #0x7ee
adrp x8, L_n51_commander_string_fffffff00725f7ee@PAGE
add x8, x8, L_n51_commander_string_fffffff00725f7ee@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075680
_n51_wifi_core_code_fffffff008075680:
// 0xfffffff008075680: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008075684
_n51_wifi_core_code_fffffff008075684:
// 0xfffffff008075684: mov w8, #0x3b9
mov w8, #0x3b9
.globl _n51_wifi_core_code_fffffff008075688
_n51_wifi_core_code_fffffff008075688:
// 0xfffffff008075688: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff00807568c
_n51_wifi_core_code_fffffff00807568c:
// 0xfffffff00807568c: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff008075690
_n51_wifi_core_code_fffffff008075690:
// 0xfffffff008075690: mov x1, x25
mov x1, x25
.globl _n51_wifi_core_code_fffffff008075694
_n51_wifi_core_code_fffffff008075694:
// 0xfffffff008075694: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff008075698
_n51_wifi_core_code_fffffff008075698:
// 0xfffffff008075698: ldr x1, [x19, #0xe0]
ldr x1, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff00807569c
_n51_wifi_core_code_fffffff00807569c:
// 0xfffffff00807569c: b #0xfffffff0080755fc
b _n51_wifi_core_code_fffffff0080755fc
.globl _n51_wifi_core_code_fffffff0080756a0
_n51_wifi_core_code_fffffff0080756a0:
// 0xfffffff0080756a0: ldr x0, [x19, #0x78]
ldr x0, [x19, #0x78]
.globl _n51_wifi_core_code_fffffff0080756a4
_n51_wifi_core_code_fffffff0080756a4:
// 0xfffffff0080756a4: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff0080756a8
_n51_wifi_core_code_fffffff0080756a8:
// 0xfffffff0080756a8: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff0080756ac
_n51_wifi_core_code_fffffff0080756ac:
// 0xfffffff0080756ac: mov x3, x28
mov x3, x28
.globl _n51_wifi_core_code_fffffff0080756b0
_n51_wifi_core_code_fffffff0080756b0:
// 0xfffffff0080756b0: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff0080756b4
_n51_wifi_core_code_fffffff0080756b4:
// 0xfffffff0080756b4: cbnz x0, #0xfffffff008075518
cbnz x0, _n51_wifi_core_code_fffffff008075518
.globl _n51_wifi_core_code_fffffff0080756b8
_n51_wifi_core_code_fffffff0080756b8:
// 0xfffffff0080756b8: ldr x27, [x19, #0xe0]
ldr x27, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080756bc
_n51_wifi_core_code_fffffff0080756bc:
// 0xfffffff0080756bc: ldr x8, [x27, #0x138]
ldr x8, [x27, #0x138]
.globl _n51_wifi_core_code_fffffff0080756c0
_n51_wifi_core_code_fffffff0080756c0:
// 0xfffffff0080756c0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080756c4
_n51_wifi_core_code_fffffff0080756c4:
// 0xfffffff0080756c4: tbz w8, #0x1f, #0xfffffff008075570
tbz w8, #0x1f, _n51_wifi_core_code_fffffff008075570
.globl _n51_wifi_core_code_fffffff0080756c8
_n51_wifi_core_code_fffffff0080756c8:
// 0xfffffff0080756c8: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff0080756cc
_n51_wifi_core_code_fffffff0080756cc:
// 0xfffffff0080756cc: mov w3, #0
mov w3, #0
.globl _n51_wifi_core_code_fffffff0080756d0
_n51_wifi_core_code_fffffff0080756d0:
// 0xfffffff0080756d0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff0080756d4
_n51_wifi_core_code_fffffff0080756d4:
// 0xfffffff0080756d4: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff0080756d8
_n51_wifi_core_code_fffffff0080756d8:
// 0xfffffff0080756d8: bl #0xfffffff008074714
bl _n51_wifi_core_code_fffffff008074714
.globl _n51_wifi_core_code_fffffff0080756dc
_n51_wifi_core_code_fffffff0080756dc:
// 0xfffffff0080756dc: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff0080756e0
_n51_wifi_core_code_fffffff0080756e0:
// 0xfffffff0080756e0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080756e4
_n51_wifi_core_code_fffffff0080756e4:
// 0xfffffff0080756e4: ldr x8, [x8, #0x6c8]
ldr x8, [x8, #1744]
.globl _n51_wifi_core_code_fffffff0080756e8
_n51_wifi_core_code_fffffff0080756e8:
// 0xfffffff0080756e8: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff0080756ec
_n51_wifi_core_code_fffffff0080756ec:
// 0xfffffff0080756ec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080756f0
_n51_wifi_core_code_fffffff0080756f0:
// 0xfffffff0080756f0: ldr x0, [x20, #8]
ldr x0, [x20, #8]
.globl _n51_wifi_core_code_fffffff0080756f4
_n51_wifi_core_code_fffffff0080756f4:
// 0xfffffff0080756f4: bl #0xfffffff008053308
bl _n51_wifi_core_code_fffffff008053308
.globl _n51_wifi_core_code_fffffff0080756f8
_n51_wifi_core_code_fffffff0080756f8:
// 0xfffffff0080756f8: mov x28, x0
mov x28, x0
.globl _n51_wifi_core_code_fffffff0080756fc
_n51_wifi_core_code_fffffff0080756fc:
// 0xfffffff0080756fc: cbnz x0, #0xfffffff0080756a0
cbnz x0, _n51_wifi_core_code_fffffff0080756a0
.globl _n51_wifi_core_code_fffffff008075700
_n51_wifi_core_code_fffffff008075700:
// 0xfffffff008075700: tbz w23, #0, #0xfffffff00807570c
tbz w23, #0, _n51_wifi_core_code_fffffff00807570c
.globl _n51_wifi_core_code_fffffff008075704
_n51_wifi_core_code_fffffff008075704:
// 0xfffffff008075704: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075708
_n51_wifi_core_code_fffffff008075708:
// 0xfffffff008075708: bl #0xfffffff007c6db18
bl __ZN13IOEventSource19signalWorkAvailableEv
.globl _n51_wifi_core_code_fffffff00807570c
_n51_wifi_core_code_fffffff00807570c:
// 0xfffffff00807570c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008075710
_n51_wifi_core_code_fffffff008075710:
// 0xfffffff008075710: ldp x29, x30, [sp, #0x90]
ldp x29, x30, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff008075714
_n51_wifi_core_code_fffffff008075714:
// 0xfffffff008075714: ldp x20, x19, [sp, #0x80]
ldp x20, x19, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff008075718
_n51_wifi_core_code_fffffff008075718:
// 0xfffffff008075718: ldp x22, x21, [sp, #0x70]
ldp x22, x21, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00807571c
_n51_wifi_core_code_fffffff00807571c:
// 0xfffffff00807571c: ldp x24, x23, [sp, #0x60]
ldp x24, x23, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff008075720
_n51_wifi_core_code_fffffff008075720:
// 0xfffffff008075720: ldp x26, x25, [sp, #0x50]
ldp x26, x25, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008075724
_n51_wifi_core_code_fffffff008075724:
// 0xfffffff008075724: ldp x28, x27, [sp, #0x40]
ldp x28, x27, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff008075728
_n51_wifi_core_code_fffffff008075728:
// 0xfffffff008075728: add sp, sp, #0xa0
add sp, sp, #0xa0
.globl _n51_wifi_core_code_fffffff00807572c
_n51_wifi_core_code_fffffff00807572c:
// 0xfffffff00807572c: ret 
ret 
.globl _n51_wifi_core_code_fffffff008075730
_n51_wifi_core_code_fffffff008075730:
// 0xfffffff008075730: sub sp, sp, #0x130
sub sp, sp, #0x130
.globl _n51_wifi_core_code_fffffff008075734
_n51_wifi_core_code_fffffff008075734:
// 0xfffffff008075734: stp d9, d8, [sp, #0xc0]
stp d9, d8, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff008075738
_n51_wifi_core_code_fffffff008075738:
// 0xfffffff008075738: stp x28, x27, [sp, #0xd0]
stp x28, x27, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff00807573c
_n51_wifi_core_code_fffffff00807573c:
// 0xfffffff00807573c: stp x26, x25, [sp, #0xe0]
stp x26, x25, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008075740
_n51_wifi_core_code_fffffff008075740:
// 0xfffffff008075740: stp x24, x23, [sp, #0xf0]
stp x24, x23, [sp, #0xf0]
.globl _n51_wifi_core_code_fffffff008075744
_n51_wifi_core_code_fffffff008075744:
// 0xfffffff008075744: stp x22, x21, [sp, #0x100]
stp x22, x21, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff008075748
_n51_wifi_core_code_fffffff008075748:
// 0xfffffff008075748: stp x20, x19, [sp, #0x110]
stp x20, x19, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff00807574c
_n51_wifi_core_code_fffffff00807574c:
// 0xfffffff00807574c: stp x29, x30, [sp, #0x120]
stp x29, x30, [sp, #0x120]
.globl _n51_wifi_core_code_fffffff008075750
_n51_wifi_core_code_fffffff008075750:
// 0xfffffff008075750: add x29, sp, #0x120
add x29, sp, #0x120
.globl _n51_wifi_core_code_fffffff008075754
_n51_wifi_core_code_fffffff008075754:
// 0xfffffff008075754: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008075758
_n51_wifi_core_code_fffffff008075758:
// 0xfffffff008075758: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff00807575c
_n51_wifi_core_code_fffffff00807575c:
// 0xfffffff00807575c: ldr x0, [x1]
ldr x0, [x1]
.globl _n51_wifi_core_code_fffffff008075760
_n51_wifi_core_code_fffffff008075760:
// 0xfffffff008075760: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075764
_n51_wifi_core_code_fffffff008075764:
// 0xfffffff008075764: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff008075768
_n51_wifi_core_code_fffffff008075768:
// 0xfffffff008075768: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00807576c
_n51_wifi_core_code_fffffff00807576c:
// 0xfffffff00807576c: cbz x0, #0xfffffff008075ac4
cbz x0, _n51_wifi_core_code_fffffff008075ac4
.globl _n51_wifi_core_code_fffffff008075770
_n51_wifi_core_code_fffffff008075770:
// 0xfffffff008075770: mov x27, x0
mov x27, x0
.globl _n51_wifi_core_code_fffffff008075774
_n51_wifi_core_code_fffffff008075774:
// 0xfffffff008075774: add x21, x19, #0xa4
add x21, x19, #0xa4
.globl _n51_wifi_core_code_fffffff008075778
_n51_wifi_core_code_fffffff008075778:
// 0xfffffff008075778: adrp x8, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00807577c
_n51_wifi_core_code_fffffff00807577c:
// 0xfffffff00807577c: ldr d8, [x8, #0xea8]
adrp x8, L_n51_commander_const_fffffff007043ea8@PAGE
add x8, x8, L_n51_commander_const_fffffff007043ea8@PAGEOFF
ldr d8, [x8]
.globl _n51_wifi_core_code_fffffff008075780
_n51_wifi_core_code_fffffff008075780:
// 0xfffffff008075780: adrp x24, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008075784
_n51_wifi_core_code_fffffff008075784:
// 0xfffffff008075784: add x24, x24, #0x8d9
adrp x24, L_n51_commander_string_fffffff00725f8d9@PAGE
add x24, x24, L_n51_commander_string_fffffff00725f8d9@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075788
_n51_wifi_core_code_fffffff008075788:
// 0xfffffff008075788: adrp x25, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff00807578c
_n51_wifi_core_code_fffffff00807578c:
// 0xfffffff00807578c: add x25, x25, #0x972
adrp x25, L_n51_commander_string_fffffff00725f972@PAGE
add x25, x25, L_n51_commander_string_fffffff00725f972@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075790
_n51_wifi_core_code_fffffff008075790:
// 0xfffffff008075790: adrp x23, #0xfffffff0071bd000
nop
.globl _n51_wifi_core_code_fffffff008075794
_n51_wifi_core_code_fffffff008075794:
// 0xfffffff008075794: add x23, x23, #0x164
adrp x23, L_n51_commander_string_fffffff0071bd164@PAGE
add x23, x23, L_n51_commander_string_fffffff0071bd164@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075798
_n51_wifi_core_code_fffffff008075798:
// 0xfffffff008075798: mov w22, #0x3d0
mov w22, #0x3d0
.globl _n51_wifi_core_code_fffffff00807579c
_n51_wifi_core_code_fffffff00807579c:
// 0xfffffff00807579c: adrp x26, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080757a0
_n51_wifi_core_code_fffffff0080757a0:
// 0xfffffff0080757a0: add x26, x26, #0x85c
adrp x26, L_n51_commander_string_fffffff00725f85c@PAGE
add x26, x26, L_n51_commander_string_fffffff00725f85c@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080757a4
_n51_wifi_core_code_fffffff0080757a4:
// 0xfffffff0080757a4: b #0xfffffff008075a10
b _n51_wifi_core_code_fffffff008075a10
.globl _n51_wifi_core_code_fffffff0080757a8
_n51_wifi_core_code_fffffff0080757a8:
// 0xfffffff0080757a8: ldurh w8, [x29, #-0x70]
ldurh w8, [x29, #-0x70]
.globl _n51_wifi_core_code_fffffff0080757ac
_n51_wifi_core_code_fffffff0080757ac:
// 0xfffffff0080757ac: str x8, [sp, #0x70]
str x8, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff0080757b0
_n51_wifi_core_code_fffffff0080757b0:
// 0xfffffff0080757b0: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff0080757b4
_n51_wifi_core_code_fffffff0080757b4:
// 0xfffffff0080757b4: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff0080757b8
_n51_wifi_core_code_fffffff0080757b8:
// 0xfffffff0080757b8: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff0080757bc
_n51_wifi_core_code_fffffff0080757bc:
// 0xfffffff0080757bc: mov x9, x0
mov x9, x0
.globl _n51_wifi_core_code_fffffff0080757c0
_n51_wifi_core_code_fffffff0080757c0:
// 0xfffffff0080757c0: ldp w11, w8, [x29, #-0x80]
ldp w11, w8, [x29, #-0x80]
.globl _n51_wifi_core_code_fffffff0080757c4
_n51_wifi_core_code_fffffff0080757c4:
// 0xfffffff0080757c4: ldp w12, w10, [x29, #-0x78]
ldp w12, w10, [x29, #-0x78]
.globl _n51_wifi_core_code_fffffff0080757c8
_n51_wifi_core_code_fffffff0080757c8:
// 0xfffffff0080757c8: cbz w12, #0xfffffff008075858
cbz w12, _n51_wifi_core_code_fffffff008075858
.globl _n51_wifi_core_code_fffffff0080757cc
_n51_wifi_core_code_fffffff0080757cc:
// 0xfffffff0080757cc: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff0080757d0
_n51_wifi_core_code_fffffff0080757d0:
// 0xfffffff0080757d0: stp x8, x9, [sp, #0x60]
stp x8, x9, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff0080757d4
_n51_wifi_core_code_fffffff0080757d4:
// 0xfffffff0080757d4: add w8, w12, #0x46
add w8, w12, #0x46
.globl _n51_wifi_core_code_fffffff0080757d8
_n51_wifi_core_code_fffffff0080757d8:
// 0xfffffff0080757d8: neg w9, w12
neg w9, w12
.globl _n51_wifi_core_code_fffffff0080757dc
_n51_wifi_core_code_fffffff0080757dc:
// 0xfffffff0080757dc: and w9, w9, #0xff
and w9, w9, #0xff
.globl _n51_wifi_core_code_fffffff0080757e0
_n51_wifi_core_code_fffffff0080757e0:
// 0xfffffff0080757e0: stp x11, x10, [sp, #0x50]
stp x11, x10, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff0080757e4
_n51_wifi_core_code_fffffff0080757e4:
// 0xfffffff0080757e4: mov w10, #0x8100
mov w10, #0x8100
.globl _n51_wifi_core_code_fffffff0080757e8
_n51_wifi_core_code_fffffff0080757e8:
// 0xfffffff0080757e8: movk w10, #0xe3ff, lsl #16
movk w10, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff0080757ec
_n51_wifi_core_code_fffffff0080757ec:
// 0xfffffff0080757ec: orr w9, w9, w10
orr w9, w9, w10
.globl _n51_wifi_core_code_fffffff0080757f0
_n51_wifi_core_code_fffffff0080757f0:
// 0xfffffff0080757f0: cmp w8, #0x46
cmp w8, #0x46
.globl _n51_wifi_core_code_fffffff0080757f4
_n51_wifi_core_code_fffffff0080757f4:
// 0xfffffff0080757f4: csel w1, w10, w9, hi
csel w1, w10, w9, hi
.globl _n51_wifi_core_code_fffffff0080757f8
_n51_wifi_core_code_fffffff0080757f8:
// 0xfffffff0080757f8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080757fc
_n51_wifi_core_code_fffffff0080757fc:
// 0xfffffff0080757fc: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff008075800
_n51_wifi_core_code_fffffff008075800:
// 0xfffffff008075800: str x12, [sp, #0x48]
str x12, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008075804
_n51_wifi_core_code_fffffff008075804:
// 0xfffffff008075804: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075808
_n51_wifi_core_code_fffffff008075808:
// 0xfffffff008075808: ldp x12, x11, [sp, #0x48]
ldp x12, x11, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff00807580c
_n51_wifi_core_code_fffffff00807580c:
// 0xfffffff00807580c: ldp x10, x8, [sp, #0x58]
ldp x10, x8, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008075810
_n51_wifi_core_code_fffffff008075810:
// 0xfffffff008075810: ldr x9, [sp, #0x68]
ldr x9, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff008075814
_n51_wifi_core_code_fffffff008075814:
// 0xfffffff008075814: b #0xfffffff00807585c
b _n51_wifi_core_code_fffffff00807585c
.globl _n51_wifi_core_code_fffffff008075818
_n51_wifi_core_code_fffffff008075818:
// 0xfffffff008075818: ldr x1, [x19, #0x60]
ldr x1, [x19, #0x60]
.globl _n51_wifi_core_code_fffffff00807581c
_n51_wifi_core_code_fffffff00807581c:
// 0xfffffff00807581c: ldr x0, [x19, #0x78]
ldr x0, [x19, #0x78]
.globl _n51_wifi_core_code_fffffff008075820
_n51_wifi_core_code_fffffff008075820:
// 0xfffffff008075820: sub x3, x29, #0x80
sub x3, x29, #0x80
.globl _n51_wifi_core_code_fffffff008075824
_n51_wifi_core_code_fffffff008075824:
// 0xfffffff008075824: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff008075828
_n51_wifi_core_code_fffffff008075828:
// 0xfffffff008075828: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff00807582c
_n51_wifi_core_code_fffffff00807582c:
// 0xfffffff00807582c: mov x28, x0
mov x28, x0
.globl _n51_wifi_core_code_fffffff008075830
_n51_wifi_core_code_fffffff008075830:
// 0xfffffff008075830: ldr x0, [x19, #0xe0]
ldr x0, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008075834
_n51_wifi_core_code_fffffff008075834:
// 0xfffffff008075834: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff008075838
_n51_wifi_core_code_fffffff008075838:
// 0xfffffff008075838: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00807583c
_n51_wifi_core_code_fffffff00807583c:
// 0xfffffff00807583c: cbz x28, #0xfffffff00807588c
cbz x28, _n51_wifi_core_code_fffffff00807588c
.globl _n51_wifi_core_code_fffffff008075840
_n51_wifi_core_code_fffffff008075840:
// 0xfffffff008075840: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff008075844
_n51_wifi_core_code_fffffff008075844:
// 0xfffffff008075844: b.ge #0xfffffff0080758fc
b.ge _n51_wifi_core_code_fffffff0080758fc
.globl _n51_wifi_core_code_fffffff008075848
_n51_wifi_core_code_fffffff008075848:
// 0xfffffff008075848: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff00807584c
_n51_wifi_core_code_fffffff00807584c:
// 0xfffffff00807584c: strb w8, [x28, #0xfc]
strb w8, [x28, #0xfc]
.globl _n51_wifi_core_code_fffffff008075850
_n51_wifi_core_code_fffffff008075850:
// 0xfffffff008075850: str x27, [x28, #0xc8]
str x27, [x28, #0xc8]
.globl _n51_wifi_core_code_fffffff008075854
_n51_wifi_core_code_fffffff008075854:
// 0xfffffff008075854: b #0xfffffff008075aac
b _n51_wifi_core_code_fffffff008075aac
.globl _n51_wifi_core_code_fffffff008075858
_n51_wifi_core_code_fffffff008075858:
// 0xfffffff008075858: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00807585c
_n51_wifi_core_code_fffffff00807585c:
// 0xfffffff00807585c: stp x12, x0, [sp, #0x38]
stp x12, x0, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff008075860
_n51_wifi_core_code_fffffff008075860:
// 0xfffffff008075860: stp x8, x11, [sp, #0x28]
stp x8, x11, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff008075864
_n51_wifi_core_code_fffffff008075864:
// 0xfffffff008075864: stp x9, x10, [sp, #0x18]
stp x9, x10, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff008075868
_n51_wifi_core_code_fffffff008075868:
// 0xfffffff008075868: ldr x8, [sp, #0x70]
ldr x8, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00807586c
_n51_wifi_core_code_fffffff00807586c:
// 0xfffffff00807586c: stp x22, x8, [sp, #8]
stp x22, x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008075870
_n51_wifi_core_code_fffffff008075870:
// 0xfffffff008075870: adrp x8, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008075874
_n51_wifi_core_code_fffffff008075874:
// 0xfffffff008075874: add x8, x8, #0x8c7
adrp x8, L_n51_commander_string_fffffff00725f8c7@PAGE
add x8, x8, L_n51_commander_string_fffffff00725f8c7@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075878
_n51_wifi_core_code_fffffff008075878:
// 0xfffffff008075878: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff00807587c
_n51_wifi_core_code_fffffff00807587c:
// 0xfffffff00807587c: mov x0, x28
mov x0, x28
.globl _n51_wifi_core_code_fffffff008075880
_n51_wifi_core_code_fffffff008075880:
// 0xfffffff008075880: mov x1, x26
mov x1, x26
.globl _n51_wifi_core_code_fffffff008075884
_n51_wifi_core_code_fffffff008075884:
// 0xfffffff008075884: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff008075888
_n51_wifi_core_code_fffffff008075888:
// 0xfffffff008075888: b #0xfffffff008075a3c
b _n51_wifi_core_code_fffffff008075a3c
.globl _n51_wifi_core_code_fffffff00807588c
_n51_wifi_core_code_fffffff00807588c:
// 0xfffffff00807588c: tbz w8, #0x1f, #0xfffffff00807591c
tbz w8, #0x1f, _n51_wifi_core_code_fffffff00807591c
.globl _n51_wifi_core_code_fffffff008075890
_n51_wifi_core_code_fffffff008075890:
// 0xfffffff008075890: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff008075894
_n51_wifi_core_code_fffffff008075894:
// 0xfffffff008075894: mov w3, #0
mov w3, #0
.globl _n51_wifi_core_code_fffffff008075898
_n51_wifi_core_code_fffffff008075898:
// 0xfffffff008075898: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00807589c
_n51_wifi_core_code_fffffff00807589c:
// 0xfffffff00807589c: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff0080758a0
_n51_wifi_core_code_fffffff0080758a0:
// 0xfffffff0080758a0: bl #0xfffffff008074714
bl _n51_wifi_core_code_fffffff008074714
.globl _n51_wifi_core_code_fffffff0080758a4
_n51_wifi_core_code_fffffff0080758a4:
// 0xfffffff0080758a4: str d8, [sp, #0x78]
str d8, [sp, #0x78]
.globl _n51_wifi_core_code_fffffff0080758a8
_n51_wifi_core_code_fffffff0080758a8:
// 0xfffffff0080758a8: str xzr, [sp, #0x80]
str xzr, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff0080758ac
_n51_wifi_core_code_fffffff0080758ac:
// 0xfffffff0080758ac: mov w8, #7
mov w8, #7
.globl _n51_wifi_core_code_fffffff0080758b0
_n51_wifi_core_code_fffffff0080758b0:
// 0xfffffff0080758b0: str w8, [sp, #0x88]
str w8, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff0080758b4
_n51_wifi_core_code_fffffff0080758b4:
// 0xfffffff0080758b4: str xzr, [sp, #0x90]
str xzr, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff0080758b8
_n51_wifi_core_code_fffffff0080758b8:
// 0xfffffff0080758b8: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff0080758bc
_n51_wifi_core_code_fffffff0080758bc:
// 0xfffffff0080758bc: str w0, [sp, #0x98]
str w0, [sp, #0x98]
.globl _n51_wifi_core_code_fffffff0080758c0
_n51_wifi_core_code_fffffff0080758c0:
// 0xfffffff0080758c0: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff0080758c4
_n51_wifi_core_code_fffffff0080758c4:
// 0xfffffff0080758c4: add x1, sp, #0x78
add x1, sp, #0x78
.globl _n51_wifi_core_code_fffffff0080758c8
_n51_wifi_core_code_fffffff0080758c8:
// 0xfffffff0080758c8: bl #0xfffffff008030ce0
bl _n51_wifi_core_code_fffffff008030ce0
.globl _n51_wifi_core_code_fffffff0080758cc
_n51_wifi_core_code_fffffff0080758cc:
// 0xfffffff0080758cc: cbz w0, #0xfffffff0080758e4
cbz w0, _n51_wifi_core_code_fffffff0080758e4
.globl _n51_wifi_core_code_fffffff0080758d0
_n51_wifi_core_code_fffffff0080758d0:
// 0xfffffff0080758d0: ldr x28, [x19, #0xe0]
ldr x28, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff0080758d4
_n51_wifi_core_code_fffffff0080758d4:
// 0xfffffff0080758d4: ldr x8, [x28, #0x138]
ldr x8, [x28, #0x138]
.globl _n51_wifi_core_code_fffffff0080758d8
_n51_wifi_core_code_fffffff0080758d8:
// 0xfffffff0080758d8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff0080758dc
_n51_wifi_core_code_fffffff0080758dc:
// 0xfffffff0080758dc: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff0080758e0
_n51_wifi_core_code_fffffff0080758e0:
// 0xfffffff0080758e0: b.ge #0xfffffff0080759d0
b.ge _n51_wifi_core_code_fffffff0080759d0
.globl _n51_wifi_core_code_fffffff0080758e4
_n51_wifi_core_code_fffffff0080758e4:
// 0xfffffff0080758e4: ldr x0, [x19, #0xd8]
ldr x0, [x19, #0xd8]
.globl _n51_wifi_core_code_fffffff0080758e8
_n51_wifi_core_code_fffffff0080758e8:
// 0xfffffff0080758e8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff0080758ec
_n51_wifi_core_code_fffffff0080758ec:
// 0xfffffff0080758ec: ldr x8, [x8, #0x6c8]
ldr x8, [x8, #1744]
.globl _n51_wifi_core_code_fffffff0080758f0
_n51_wifi_core_code_fffffff0080758f0:
// 0xfffffff0080758f0: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff0080758f4
_n51_wifi_core_code_fffffff0080758f4:
// 0xfffffff0080758f4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff0080758f8
_n51_wifi_core_code_fffffff0080758f8:
// 0xfffffff0080758f8: b #0xfffffff008075a3c
b _n51_wifi_core_code_fffffff008075a3c
.globl _n51_wifi_core_code_fffffff0080758fc
_n51_wifi_core_code_fffffff0080758fc:
// 0xfffffff0080758fc: adrp x8, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008075900
_n51_wifi_core_code_fffffff008075900:
// 0xfffffff008075900: add x8, x8, #0x8c7
adrp x8, L_n51_commander_string_fffffff00725f8c7@PAGE
add x8, x8, L_n51_commander_string_fffffff00725f8c7@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075904
_n51_wifi_core_code_fffffff008075904:
// 0xfffffff008075904: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff008075908
_n51_wifi_core_code_fffffff008075908:
// 0xfffffff008075908: mov w8, #0x3dc
mov w8, #0x3dc
.globl _n51_wifi_core_code_fffffff00807590c
_n51_wifi_core_code_fffffff00807590c:
// 0xfffffff00807590c: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff008075910
_n51_wifi_core_code_fffffff008075910:
// 0xfffffff008075910: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff008075914
_n51_wifi_core_code_fffffff008075914:
// 0xfffffff008075914: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008075918
_n51_wifi_core_code_fffffff008075918:
// 0xfffffff008075918: b #0xfffffff008075848
b _n51_wifi_core_code_fffffff008075848
.globl _n51_wifi_core_code_fffffff00807591c
_n51_wifi_core_code_fffffff00807591c:
// 0xfffffff00807591c: ldurh w8, [x29, #-0x70]
ldurh w8, [x29, #-0x70]
.globl _n51_wifi_core_code_fffffff008075920
_n51_wifi_core_code_fffffff008075920:
// 0xfffffff008075920: stp x8, x0, [sp, #0x68]
stp x8, x0, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff008075924
_n51_wifi_core_code_fffffff008075924:
// 0xfffffff008075924: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff008075928
_n51_wifi_core_code_fffffff008075928:
// 0xfffffff008075928: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff00807592c
_n51_wifi_core_code_fffffff00807592c:
// 0xfffffff00807592c: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff008075930
_n51_wifi_core_code_fffffff008075930:
// 0xfffffff008075930: ldur w8, [x29, #-0x7c]
ldur w8, [x29, #-0x7c]
.globl _n51_wifi_core_code_fffffff008075934
_n51_wifi_core_code_fffffff008075934:
// 0xfffffff008075934: stp x8, x0, [sp, #0x58]
stp x8, x0, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008075938
_n51_wifi_core_code_fffffff008075938:
// 0xfffffff008075938: ldur w8, [x29, #-0x80]
ldur w8, [x29, #-0x80]
.globl _n51_wifi_core_code_fffffff00807593c
_n51_wifi_core_code_fffffff00807593c:
// 0xfffffff00807593c: str x8, [sp, #0x48]
str x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008075940
_n51_wifi_core_code_fffffff008075940:
// 0xfffffff008075940: ldp w28, w8, [x29, #-0x78]
ldp w28, w8, [x29, #-0x78]
.globl _n51_wifi_core_code_fffffff008075944
_n51_wifi_core_code_fffffff008075944:
// 0xfffffff008075944: str x8, [sp, #0x50]
str x8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008075948
_n51_wifi_core_code_fffffff008075948:
// 0xfffffff008075948: ldr x0, [x19, #0xc0]
ldr x0, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff00807594c
_n51_wifi_core_code_fffffff00807594c:
// 0xfffffff00807594c: add w8, w28, #0x46
add w8, w28, #0x46
.globl _n51_wifi_core_code_fffffff008075950
_n51_wifi_core_code_fffffff008075950:
// 0xfffffff008075950: neg w9, w28
neg w9, w28
.globl _n51_wifi_core_code_fffffff008075954
_n51_wifi_core_code_fffffff008075954:
// 0xfffffff008075954: and w9, w9, #0xff
and w9, w9, #0xff
.globl _n51_wifi_core_code_fffffff008075958
_n51_wifi_core_code_fffffff008075958:
// 0xfffffff008075958: mov w10, #0x8100
mov w10, #0x8100
.globl _n51_wifi_core_code_fffffff00807595c
_n51_wifi_core_code_fffffff00807595c:
// 0xfffffff00807595c: movk w10, #0xe3ff, lsl #16
movk w10, #0xe3ff, lsl #16
.globl _n51_wifi_core_code_fffffff008075960
_n51_wifi_core_code_fffffff008075960:
// 0xfffffff008075960: orr w9, w9, w10
orr w9, w9, w10
.globl _n51_wifi_core_code_fffffff008075964
_n51_wifi_core_code_fffffff008075964:
// 0xfffffff008075964: cmp w8, #0x46
cmp w8, #0x46
.globl _n51_wifi_core_code_fffffff008075968
_n51_wifi_core_code_fffffff008075968:
// 0xfffffff008075968: csel w8, w10, w9, hi
csel w8, w10, w9, hi
.globl _n51_wifi_core_code_fffffff00807596c
_n51_wifi_core_code_fffffff00807596c:
// 0xfffffff00807596c: cmp w28, #0
cmp w28, #0
.globl _n51_wifi_core_code_fffffff008075970
_n51_wifi_core_code_fffffff008075970:
// 0xfffffff008075970: csel w1, wzr, w8, eq
csel w1, wzr, w8, eq
.globl _n51_wifi_core_code_fffffff008075974
_n51_wifi_core_code_fffffff008075974:
// 0xfffffff008075974: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075978
_n51_wifi_core_code_fffffff008075978:
// 0xfffffff008075978: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff00807597c
_n51_wifi_core_code_fffffff00807597c:
// 0xfffffff00807597c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075980
_n51_wifi_core_code_fffffff008075980:
// 0xfffffff008075980: stp x28, x0, [sp, #0x38]
stp x28, x0, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff008075984
_n51_wifi_core_code_fffffff008075984:
// 0xfffffff008075984: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff008075988
_n51_wifi_core_code_fffffff008075988:
// 0xfffffff008075988: str x8, [sp, #0x30]
str x8, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00807598c
_n51_wifi_core_code_fffffff00807598c:
// 0xfffffff00807598c: ldr x8, [sp, #0x50]
ldr x8, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff008075990
_n51_wifi_core_code_fffffff008075990:
// 0xfffffff008075990: str x8, [sp, #0x20]
str x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008075994
_n51_wifi_core_code_fffffff008075994:
// 0xfffffff008075994: ldr x8, [sp, #0x58]
ldr x8, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff008075998
_n51_wifi_core_code_fffffff008075998:
// 0xfffffff008075998: str x8, [sp, #0x28]
str x8, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff00807599c
_n51_wifi_core_code_fffffff00807599c:
// 0xfffffff00807599c: ldp x8, x0, [sp, #0x68]
ldp x8, x0, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff0080759a0
_n51_wifi_core_code_fffffff0080759a0:
// 0xfffffff0080759a0: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080759a4
_n51_wifi_core_code_fffffff0080759a4:
// 0xfffffff0080759a4: ldr x8, [sp, #0x60]
ldr x8, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff0080759a8
_n51_wifi_core_code_fffffff0080759a8:
// 0xfffffff0080759a8: str x8, [sp, #0x18]
str x8, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff0080759ac
_n51_wifi_core_code_fffffff0080759ac:
// 0xfffffff0080759ac: adrp x8, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080759b0
_n51_wifi_core_code_fffffff0080759b0:
// 0xfffffff0080759b0: add x8, x8, #0x8c7
adrp x8, L_n51_commander_string_fffffff00725f8c7@PAGE
add x8, x8, L_n51_commander_string_fffffff00725f8c7@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080759b4
_n51_wifi_core_code_fffffff0080759b4:
// 0xfffffff0080759b4: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff0080759b8
_n51_wifi_core_code_fffffff0080759b8:
// 0xfffffff0080759b8: mov w8, #0x3e2
mov w8, #0x3e2
.globl _n51_wifi_core_code_fffffff0080759bc
_n51_wifi_core_code_fffffff0080759bc:
// 0xfffffff0080759bc: str x8, [sp, #8]
str x8, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080759c0
_n51_wifi_core_code_fffffff0080759c0:
// 0xfffffff0080759c0: adrp x1, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080759c4
_n51_wifi_core_code_fffffff0080759c4:
// 0xfffffff0080759c4: add x1, x1, #0x907
adrp x1, L_n51_commander_string_fffffff00725f907@PAGE
add x1, x1, L_n51_commander_string_fffffff00725f907@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080759c8
_n51_wifi_core_code_fffffff0080759c8:
// 0xfffffff0080759c8: bl #0xfffffff007f6968c
bl _n51_wifi_image_native_fffffff005f56534
.globl _n51_wifi_core_code_fffffff0080759cc
_n51_wifi_core_code_fffffff0080759cc:
// 0xfffffff0080759cc: b #0xfffffff008075890
b _n51_wifi_core_code_fffffff008075890
.globl _n51_wifi_core_code_fffffff0080759d0
_n51_wifi_core_code_fffffff0080759d0:
// 0xfffffff0080759d0: ldr x8, [x19, #0xc0]
ldr x8, [x19, #0xc0]
.globl _n51_wifi_core_code_fffffff0080759d4
_n51_wifi_core_code_fffffff0080759d4:
// 0xfffffff0080759d4: ldr x9, [x8]
ldr x9, [x8]
.globl _n51_wifi_core_code_fffffff0080759d8
_n51_wifi_core_code_fffffff0080759d8:
// 0xfffffff0080759d8: ldr x9, [x9, #0x468]
ldr x9, [x9, #1136]
.globl _n51_wifi_core_code_fffffff0080759dc
_n51_wifi_core_code_fffffff0080759dc:
// 0xfffffff0080759dc: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff0080759e0
_n51_wifi_core_code_fffffff0080759e0:
// 0xfffffff0080759e0: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff0080759e4
_n51_wifi_core_code_fffffff0080759e4:
// 0xfffffff0080759e4: blr x9
blr x9
.globl _n51_wifi_core_code_fffffff0080759e8
_n51_wifi_core_code_fffffff0080759e8:
// 0xfffffff0080759e8: adrp x8, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff0080759ec
_n51_wifi_core_code_fffffff0080759ec:
// 0xfffffff0080759ec: add x8, x8, #0x8c7
adrp x8, L_n51_commander_string_fffffff00725f8c7@PAGE
add x8, x8, L_n51_commander_string_fffffff00725f8c7@PAGEOFF
.globl _n51_wifi_core_code_fffffff0080759f0
_n51_wifi_core_code_fffffff0080759f0:
// 0xfffffff0080759f0: str x8, [sp]
str x8, [sp]
.globl _n51_wifi_core_code_fffffff0080759f4
_n51_wifi_core_code_fffffff0080759f4:
// 0xfffffff0080759f4: mov w8, #0x3e9
mov w8, #0x3e9
.globl _n51_wifi_core_code_fffffff0080759f8
_n51_wifi_core_code_fffffff0080759f8:
// 0xfffffff0080759f8: stp x8, x0, [sp, #8]
stp x8, x0, [sp, #8]
.globl _n51_wifi_core_code_fffffff0080759fc
_n51_wifi_core_code_fffffff0080759fc:
// 0xfffffff0080759fc: mov x0, x28
mov x0, x28
.globl _n51_wifi_core_code_fffffff008075a00
_n51_wifi_core_code_fffffff008075a00:
// 0xfffffff008075a00: adrp x1, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff008075a04
_n51_wifi_core_code_fffffff008075a04:
// 0xfffffff008075a04: add x1, x1, #0xe16
adrp x1, L_n51_commander_string_fffffff00725ee16@PAGE
add x1, x1, L_n51_commander_string_fffffff00725ee16@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075a08
_n51_wifi_core_code_fffffff008075a08:
// 0xfffffff008075a08: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff008075a0c
_n51_wifi_core_code_fffffff008075a0c:
// 0xfffffff008075a0c: b #0xfffffff0080758e4
b _n51_wifi_core_code_fffffff0080758e4
.globl _n51_wifi_core_code_fffffff008075a10
_n51_wifi_core_code_fffffff008075a10:
// 0xfffffff008075a10: stp xzr, xzr, [x29, #-0x80]
stp xzr, xzr, [x29, #-0x80]
.globl _n51_wifi_core_code_fffffff008075a14
_n51_wifi_core_code_fffffff008075a14:
// 0xfffffff008075a14: stur wzr, [x29, #-0x70]
stur wzr, [x29, #-0x70]
.globl _n51_wifi_core_code_fffffff008075a18
_n51_wifi_core_code_fffffff008075a18:
// 0xfffffff008075a18: sub x2, x29, #0x80
sub x2, x29, #0x80
.globl _n51_wifi_core_code_fffffff008075a1c
_n51_wifi_core_code_fffffff008075a1c:
// 0xfffffff008075a1c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075a20
_n51_wifi_core_code_fffffff008075a20:
// 0xfffffff008075a20: mov x1, x27
mov x1, x27
.globl _n51_wifi_core_code_fffffff008075a24
_n51_wifi_core_code_fffffff008075a24:
// 0xfffffff008075a24: bl #0xfffffff008073338
bl _n51_wifi_core_code_fffffff008073338
.globl _n51_wifi_core_code_fffffff008075a28
_n51_wifi_core_code_fffffff008075a28:
// 0xfffffff008075a28: cbz w0, #0xfffffff008075a48
cbz w0, _n51_wifi_core_code_fffffff008075a48
.globl _n51_wifi_core_code_fffffff008075a2c
_n51_wifi_core_code_fffffff008075a2c:
// 0xfffffff008075a2c: ldr x28, [x19, #0xe0]
ldr x28, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008075a30
_n51_wifi_core_code_fffffff008075a30:
// 0xfffffff008075a30: ldr x8, [x28, #0x138]
ldr x8, [x28, #0x138]
.globl _n51_wifi_core_code_fffffff008075a34
_n51_wifi_core_code_fffffff008075a34:
// 0xfffffff008075a34: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff008075a38
_n51_wifi_core_code_fffffff008075a38:
// 0xfffffff008075a38: tbz w8, #0x1f, #0xfffffff0080757a8
tbz w8, #0x1f, _n51_wifi_core_code_fffffff0080757a8
.globl _n51_wifi_core_code_fffffff008075a3c
_n51_wifi_core_code_fffffff008075a3c:
// 0xfffffff008075a3c: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff008075a40
_n51_wifi_core_code_fffffff008075a40:
// 0xfffffff008075a40: bl #0xfffffff007ae2a68
bl _mbuf_freem
.globl _n51_wifi_core_code_fffffff008075a44
_n51_wifi_core_code_fffffff008075a44:
// 0xfffffff008075a44: b #0xfffffff008075aac
b _n51_wifi_core_code_fffffff008075aac
.globl _n51_wifi_core_code_fffffff008075a48
_n51_wifi_core_code_fffffff008075a48:
// 0xfffffff008075a48: ldr x1, [x19, #0x58]
ldr x1, [x19, #0x58]
.globl _n51_wifi_core_code_fffffff008075a4c
_n51_wifi_core_code_fffffff008075a4c:
// 0xfffffff008075a4c: ldr x0, [x19, #0x80]
ldr x0, [x19, #0x80]
.globl _n51_wifi_core_code_fffffff008075a50
_n51_wifi_core_code_fffffff008075a50:
// 0xfffffff008075a50: sub x3, x29, #0x80
sub x3, x29, #0x80
.globl _n51_wifi_core_code_fffffff008075a54
_n51_wifi_core_code_fffffff008075a54:
// 0xfffffff008075a54: mov x2, x19
mov x2, x19
.globl _n51_wifi_core_code_fffffff008075a58
_n51_wifi_core_code_fffffff008075a58:
// 0xfffffff008075a58: bl #0xfffffff0080535b0
bl _n51_wifi_core_code_fffffff0080535b0
.globl _n51_wifi_core_code_fffffff008075a5c
_n51_wifi_core_code_fffffff008075a5c:
// 0xfffffff008075a5c: cbz x0, #0xfffffff008075818
cbz x0, _n51_wifi_core_code_fffffff008075818
.globl _n51_wifi_core_code_fffffff008075a60
_n51_wifi_core_code_fffffff008075a60:
// 0xfffffff008075a60: mov x28, x0
mov x28, x0
.globl _n51_wifi_core_code_fffffff008075a64
_n51_wifi_core_code_fffffff008075a64:
// 0xfffffff008075a64: str x27, [x0, #0xc8]
str x27, [x0, #0xc8]
.globl _n51_wifi_core_code_fffffff008075a68
_n51_wifi_core_code_fffffff008075a68:
// 0xfffffff008075a68: bl #0xfffffff008072284
bl _n51_wifi_core_code_fffffff008072284
.globl _n51_wifi_core_code_fffffff008075a6c
_n51_wifi_core_code_fffffff008075a6c:
// 0xfffffff008075a6c: ldr w8, [x19, #0xb4]
ldr w8, [x19, #0xb4]
.globl _n51_wifi_core_code_fffffff008075a70
_n51_wifi_core_code_fffffff008075a70:
// 0xfffffff008075a70: cmp x0, x8
cmp x0, x8
.globl _n51_wifi_core_code_fffffff008075a74
_n51_wifi_core_code_fffffff008075a74:
// 0xfffffff008075a74: b.ls #0xfffffff008075a94
b.ls _n51_wifi_core_code_fffffff008075a94
.globl _n51_wifi_core_code_fffffff008075a78
_n51_wifi_core_code_fffffff008075a78:
// 0xfffffff008075a78: ldr x1, [x19, #0xe0]
ldr x1, [x19, #0xe0]
.globl _n51_wifi_core_code_fffffff008075a7c
_n51_wifi_core_code_fffffff008075a7c:
// 0xfffffff008075a7c: mov w3, #1
mov w3, #1
.globl _n51_wifi_core_code_fffffff008075a80
_n51_wifi_core_code_fffffff008075a80:
// 0xfffffff008075a80: mov w4, #3
mov w4, #3
.globl _n51_wifi_core_code_fffffff008075a84
_n51_wifi_core_code_fffffff008075a84:
// 0xfffffff008075a84: mov x5, #-1
mov x5, #-1
.globl _n51_wifi_core_code_fffffff008075a88
_n51_wifi_core_code_fffffff008075a88:
// 0xfffffff008075a88: mov x0, x28
mov x0, x28
.globl _n51_wifi_core_code_fffffff008075a8c
_n51_wifi_core_code_fffffff008075a8c:
// 0xfffffff008075a8c: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff008075a90
_n51_wifi_core_code_fffffff008075a90:
// 0xfffffff008075a90: bl #0xfffffff0080722e4
bl _n51_wifi_core_code_fffffff0080722e4
.globl _n51_wifi_core_code_fffffff008075a94
_n51_wifi_core_code_fffffff008075a94:
// 0xfffffff008075a94: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075a98
_n51_wifi_core_code_fffffff008075a98:
// 0xfffffff008075a98: bl #0xfffffff007bd7ddc
bl _OSDecrementAtomic
.globl _n51_wifi_core_code_fffffff008075a9c
_n51_wifi_core_code_fffffff008075a9c:
// 0xfffffff008075a9c: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff008075aa0
_n51_wifi_core_code_fffffff008075aa0:
// 0xfffffff008075aa0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075aa4
_n51_wifi_core_code_fffffff008075aa4:
// 0xfffffff008075aa4: mov x2, x28
mov x2, x28
.globl _n51_wifi_core_code_fffffff008075aa8
_n51_wifi_core_code_fffffff008075aa8:
// 0xfffffff008075aa8: bl #0xfffffff0080720c0
bl _n51_wifi_core_code_fffffff0080720c0
.globl _n51_wifi_core_code_fffffff008075aac
_n51_wifi_core_code_fffffff008075aac:
// 0xfffffff008075aac: ldr x0, [x20]
ldr x0, [x20]
.globl _n51_wifi_core_code_fffffff008075ab0
_n51_wifi_core_code_fffffff008075ab0:
// 0xfffffff008075ab0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff008075ab4
_n51_wifi_core_code_fffffff008075ab4:
// 0xfffffff008075ab4: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff008075ab8
_n51_wifi_core_code_fffffff008075ab8:
// 0xfffffff008075ab8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075abc
_n51_wifi_core_code_fffffff008075abc:
// 0xfffffff008075abc: mov x27, x0
mov x27, x0
.globl _n51_wifi_core_code_fffffff008075ac0
_n51_wifi_core_code_fffffff008075ac0:
// 0xfffffff008075ac0: cbnz x0, #0xfffffff008075a10
cbnz x0, _n51_wifi_core_code_fffffff008075a10
.globl _n51_wifi_core_code_fffffff008075ac4
_n51_wifi_core_code_fffffff008075ac4:
// 0xfffffff008075ac4: ldr x8, [x19, #0x88]
ldr x8, [x19, #0x88]
.globl _n51_wifi_core_code_fffffff008075ac8
_n51_wifi_core_code_fffffff008075ac8:
// 0xfffffff008075ac8: ldr w8, [x8, #0x10]
ldr w8, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff008075acc
_n51_wifi_core_code_fffffff008075acc:
// 0xfffffff008075acc: cbz w8, #0xfffffff008075ad8
cbz w8, _n51_wifi_core_code_fffffff008075ad8
.globl _n51_wifi_core_code_fffffff008075ad0
_n51_wifi_core_code_fffffff008075ad0:
// 0xfffffff008075ad0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075ad4
_n51_wifi_core_code_fffffff008075ad4:
// 0xfffffff008075ad4: bl #0xfffffff007c6db18
bl __ZN13IOEventSource19signalWorkAvailableEv
.globl _n51_wifi_core_code_fffffff008075ad8
_n51_wifi_core_code_fffffff008075ad8:
// 0xfffffff008075ad8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008075adc
_n51_wifi_core_code_fffffff008075adc:
// 0xfffffff008075adc: ldp x29, x30, [sp, #0x120]
ldp x29, x30, [sp, #0x120]
.globl _n51_wifi_core_code_fffffff008075ae0
_n51_wifi_core_code_fffffff008075ae0:
// 0xfffffff008075ae0: ldp x20, x19, [sp, #0x110]
ldp x20, x19, [sp, #0x110]
.globl _n51_wifi_core_code_fffffff008075ae4
_n51_wifi_core_code_fffffff008075ae4:
// 0xfffffff008075ae4: ldp x22, x21, [sp, #0x100]
ldp x22, x21, [sp, #0x100]
.globl _n51_wifi_core_code_fffffff008075ae8
_n51_wifi_core_code_fffffff008075ae8:
// 0xfffffff008075ae8: ldp x24, x23, [sp, #0xf0]
ldp x24, x23, [sp, #0xf0]
.globl _n51_wifi_core_code_fffffff008075aec
_n51_wifi_core_code_fffffff008075aec:
// 0xfffffff008075aec: ldp x26, x25, [sp, #0xe0]
ldp x26, x25, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff008075af0
_n51_wifi_core_code_fffffff008075af0:
// 0xfffffff008075af0: ldp x28, x27, [sp, #0xd0]
ldp x28, x27, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff008075af4
_n51_wifi_core_code_fffffff008075af4:
// 0xfffffff008075af4: ldp d9, d8, [sp, #0xc0]
ldp d9, d8, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff008075af8
_n51_wifi_core_code_fffffff008075af8:
// 0xfffffff008075af8: add sp, sp, #0x130
add sp, sp, #0x130
.globl _n51_wifi_core_code_fffffff008075afc
_n51_wifi_core_code_fffffff008075afc:
// 0xfffffff008075afc: ret 
ret 
.globl _n51_wifi_core_code_fffffff008075b00
_n51_wifi_core_code_fffffff008075b00:
// 0xfffffff008075b00: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff008075b04
_n51_wifi_core_code_fffffff008075b04:
// 0xfffffff008075b04: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008075b08
_n51_wifi_core_code_fffffff008075b08:
// 0xfffffff008075b08: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008075b0c
_n51_wifi_core_code_fffffff008075b0c:
// 0xfffffff008075b0c: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff008075b10
_n51_wifi_core_code_fffffff008075b10:
// 0xfffffff008075b10: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff008075b14
_n51_wifi_core_code_fffffff008075b14:
// 0xfffffff008075b14: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008075b18
_n51_wifi_core_code_fffffff008075b18:
// 0xfffffff008075b18: mov w0, #0x4000
mov w0, #0x4000
.globl _n51_wifi_core_code_fffffff008075b1c
_n51_wifi_core_code_fffffff008075b1c:
// 0xfffffff008075b1c: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff008075b20
_n51_wifi_core_code_fffffff008075b20:
// 0xfffffff008075b20: cbz x0, #0xfffffff008075bc0
cbz x0, _n51_wifi_core_code_fffffff008075bc0
.globl _n51_wifi_core_code_fffffff008075b24
_n51_wifi_core_code_fffffff008075b24:
// 0xfffffff008075b24: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff008075b28
_n51_wifi_core_code_fffffff008075b28:
// 0xfffffff008075b28: mov w2, #0x4000
mov w2, #0x4000
.globl _n51_wifi_core_code_fffffff008075b2c
_n51_wifi_core_code_fffffff008075b2c:
// 0xfffffff008075b2c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff008075b30
_n51_wifi_core_code_fffffff008075b30:
// 0xfffffff008075b30: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff008075b34
_n51_wifi_core_code_fffffff008075b34:
// 0xfffffff008075b34: mov w3, #0x3fff
mov w3, #0x3fff
.globl _n51_wifi_core_code_fffffff008075b38
_n51_wifi_core_code_fffffff008075b38:
// 0xfffffff008075b38: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff008075b3c
_n51_wifi_core_code_fffffff008075b3c:
// 0xfffffff008075b3c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075b40
_n51_wifi_core_code_fffffff008075b40:
// 0xfffffff008075b40: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff008075b44
_n51_wifi_core_code_fffffff008075b44:
// 0xfffffff008075b44: bl #0xfffffff008074714
bl _n51_wifi_core_code_fffffff008074714
.globl _n51_wifi_core_code_fffffff008075b48
_n51_wifi_core_code_fffffff008075b48:
// 0xfffffff008075b48: adrp x0, #0xfffffff00725f000
nop
.globl _n51_wifi_core_code_fffffff008075b4c
_n51_wifi_core_code_fffffff008075b4c:
// 0xfffffff008075b4c: add x0, x0, #0x98b
adrp x0, L_n51_commander_string_fffffff00725f98b@PAGE
add x0, x0, L_n51_commander_string_fffffff00725f98b@PAGEOFF
.globl _n51_wifi_core_code_fffffff008075b50
_n51_wifi_core_code_fffffff008075b50:
// 0xfffffff008075b50: bl #0xfffffff007c08cdc
bl __ZN8OSString11withCStringEPKc
.globl _n51_wifi_core_code_fffffff008075b54
_n51_wifi_core_code_fffffff008075b54:
// 0xfffffff008075b54: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff008075b58
_n51_wifi_core_code_fffffff008075b58:
// 0xfffffff008075b58: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075b5c
_n51_wifi_core_code_fffffff008075b5c:
// 0xfffffff008075b5c: bl #0xfffffff007c08cdc
bl __ZN8OSString11withCStringEPKc
.globl _n51_wifi_core_code_fffffff008075b60
_n51_wifi_core_code_fffffff008075b60:
// 0xfffffff008075b60: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff008075b64
_n51_wifi_core_code_fffffff008075b64:
// 0xfffffff008075b64: mov x9, #0
mov x9, #0
.globl _n51_wifi_core_code_fffffff008075b68
_n51_wifi_core_code_fffffff008075b68:
// 0xfffffff008075b68: add x8, x20, #0x40
add x8, x20, #0x40
.globl _n51_wifi_core_code_fffffff008075b6c
_n51_wifi_core_code_fffffff008075b6c:
// 0xfffffff008075b6c: ldur x10, [x8, #-8]
ldur x10, [x8, #-8]
.globl _n51_wifi_core_code_fffffff008075b70
_n51_wifi_core_code_fffffff008075b70:
// 0xfffffff008075b70: cbnz x10, #0xfffffff008075b7c
cbnz x10, _n51_wifi_core_code_fffffff008075b7c
.globl _n51_wifi_core_code_fffffff008075b74
_n51_wifi_core_code_fffffff008075b74:
// 0xfffffff008075b74: ldr x10, [x8]
ldr x10, [x8]
.globl _n51_wifi_core_code_fffffff008075b78
_n51_wifi_core_code_fffffff008075b78:
// 0xfffffff008075b78: cbz x10, #0xfffffff008075bb0
cbz x10, _n51_wifi_core_code_fffffff008075bb0
.globl _n51_wifi_core_code_fffffff008075b7c
_n51_wifi_core_code_fffffff008075b7c:
// 0xfffffff008075b7c: add x9, x9, #1
add x9, x9, #1
.globl _n51_wifi_core_code_fffffff008075b80
_n51_wifi_core_code_fffffff008075b80:
// 0xfffffff008075b80: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff008075b84
_n51_wifi_core_code_fffffff008075b84:
// 0xfffffff008075b84: cmp x9, #0x40
cmp x9, #0x40
.globl _n51_wifi_core_code_fffffff008075b88
_n51_wifi_core_code_fffffff008075b88:
// 0xfffffff008075b88: b.lo #0xfffffff008075b6c
b.lo _n51_wifi_core_code_fffffff008075b6c
.globl _n51_wifi_core_code_fffffff008075b8c
_n51_wifi_core_code_fffffff008075b8c:
// 0xfffffff008075b8c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff008075b90
_n51_wifi_core_code_fffffff008075b90:
// 0xfffffff008075b90: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008075b94
_n51_wifi_core_code_fffffff008075b94:
// 0xfffffff008075b94: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff008075b98
_n51_wifi_core_code_fffffff008075b98:
// 0xfffffff008075b98: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075b9c
_n51_wifi_core_code_fffffff008075b9c:
// 0xfffffff008075b9c: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff008075ba0
_n51_wifi_core_code_fffffff008075ba0:
// 0xfffffff008075ba0: ldr x8, [x8, #0x28]
ldr x8, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff008075ba4
_n51_wifi_core_code_fffffff008075ba4:
// 0xfffffff008075ba4: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff008075ba8
_n51_wifi_core_code_fffffff008075ba8:
// 0xfffffff008075ba8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff008075bac
_n51_wifi_core_code_fffffff008075bac:
// 0xfffffff008075bac: b #0xfffffff008075bb4
b _n51_wifi_core_code_fffffff008075bb4
.globl _n51_wifi_core_code_fffffff008075bb0
_n51_wifi_core_code_fffffff008075bb0:
// 0xfffffff008075bb0: stp x22, x21, [x8, #-8]
stp x22, x21, [x8, #-8]
.globl _n51_wifi_core_code_fffffff008075bb4
_n51_wifi_core_code_fffffff008075bb4:
// 0xfffffff008075bb4: mov w1, #0x4000
mov w1, #0x4000
.globl _n51_wifi_core_code_fffffff008075bb8
_n51_wifi_core_code_fffffff008075bb8:
// 0xfffffff008075bb8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff008075bbc
_n51_wifi_core_code_fffffff008075bbc:
// 0xfffffff008075bbc: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff008075bc0
_n51_wifi_core_code_fffffff008075bc0:
// 0xfffffff008075bc0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008075bc4
_n51_wifi_core_code_fffffff008075bc4:
// 0xfffffff008075bc4: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff008075bc8
_n51_wifi_core_code_fffffff008075bc8:
// 0xfffffff008075bc8: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008075bcc
_n51_wifi_core_code_fffffff008075bcc:
// 0xfffffff008075bcc: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff008075bd0
_n51_wifi_core_code_fffffff008075bd0:
// 0xfffffff008075bd0: ret 
ret 
#include "NativeWiFiCommanderTables.inc"
.section __DATA_CONST,__const
.p2align 3
.globl _n51_wifi_core_data_fffffff007484f10
_n51_wifi_core_data_fffffff007484f10:
.quad 0
.quad L_n51_commander_string_fffffff00724d680
.quad 1
.quad L_n51_commander_string_fffffff00724d68e
.quad 262
.quad L_n51_commander_string_fffffff00724d69e
.quad 263
.quad L_n51_commander_string_fffffff00724d6aa
.quad 83
.quad L_n51_commander_string_fffffff00724d6b6
.quad 84
.quad L_n51_commander_string_fffffff00724d6c6
.quad 2
.quad L_n51_commander_string_fffffff00724d6d6
.quad 3
.quad L_n51_commander_string_fffffff00724d6dd
.quad 6
.quad L_n51_commander_string_fffffff00724d6e6
.quad 163
.quad L_n51_commander_string_fffffff00724d6ef
.quad 251
.quad L_n51_commander_string_fffffff00724d6f7
.quad 27
.quad L_n51_commander_string_fffffff00724d700
.quad 267
.quad L_n51_commander_string_fffffff00724d70c
.quad 52
.quad L_n51_commander_string_fffffff0072518ce
.quad 38
.quad L_n51_commander_string_fffffff00724d717
.quad 98
.quad L_n51_commander_string_fffffff00724d725
.quad 50
.quad L_n51_commander_string_fffffff00724d735
.quad 214
.quad L_n51_commander_string_fffffff00724d73e
.quad 114
.quad L_n51_commander_string_fffffff00724d753
.quad 47
.quad L_n51_commander_string_fffffff00724d768
.quad 46
.quad L_n51_commander_string_fffffff00724d77b
.quad 86
.quad L_n51_commander_string_fffffff00724d78e
.quad 85
.quad L_n51_commander_string_fffffff00724d799
.quad 23
.quad L_n51_commander_string_fffffff00724d7a4
.quad 25
.quad L_n51_commander_string_fffffff00724d7b2
.quad 26
.quad L_n51_commander_string_fffffff00724d7bf
.quad 127
.quad L_n51_commander_string_fffffff00724d7cc
.quad 12
.quad L_n51_commander_string_fffffff00724d7d9
.quad 20
.quad L_n51_commander_string_fffffff00724d7e6
.quad 22
.quad L_n51_commander_string_fffffff00724d7f4
.quad 21
.quad L_n51_commander_string_fffffff00724d801
.quad 165
.quad L_n51_commander_string_fffffff00724d80e
.quad 33
.quad L_n51_commander_string_fffffff00724d81f
.quad 34
.quad L_n51_commander_string_fffffff00724d82b
.quad 134
.quad L_n51_commander_string_fffffff00724d837
.quad 29
.quad L_n51_commander_string_fffffff00724d844
.quad 30
.quad L_n51_commander_string_fffffff00724d854
.quad 135
.quad L_n51_commander_string_fffffff00724d864
.quad 136
.quad L_n51_commander_string_fffffff00724d876
.quad 45
.quad L_n51_commander_string_fffffff00724d887
.quad 268
.quad L_n51_commander_string_fffffff00724d893
.quad 201
.quad L_n51_commander_string_fffffff0072518ac
.quad 183
.quad L_n51_commander_string_fffffff00724d8a4
.quad 121
.quad L_n51_commander_string_fffffff00724d8b4
.quad 122
.quad L_n51_commander_string_fffffff00724d8c6
.quad 159
.quad L_n51_commander_string_fffffff00724d8da
.quad 55
.quad L_n51_commander_string_fffffff00724d8ec
.quad 57
.quad L_n51_commander_string_fffffff00724d901
.quad 53
.quad L_n51_commander_string_fffffff00724d914
.quad 217
.quad L_n51_commander_string_fffffff00724d920
.quad 64
.quad L_n51_commander_string_fffffff00724d937
.quad 63
.quad L_n51_commander_string_fffffff00724d946
.quad 116
.quad L_n51_commander_string_fffffff00724d955
.quad 324
.quad L_n51_commander_string_fffffff00724d96a
.quad 39
.quad L_n51_commander_string_fffffff00724d973
.p2align 3
L_n51_commander_const_fffffff0070430a0:
.byte 127,0,0,0,255,255,255,255
.p2align 3
L_n51_commander_const_fffffff0070439a8:
.byte 136,19,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
.p2align 3
L_n51_commander_const_fffffff0070439c8:
.byte 0,48,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
.p2align 3
L_n51_commander_const_fffffff007043e88:
.byte 220,5,0,0,76,4,0,0
.p2align 3
L_n51_commander_const_fffffff007043e90:
.byte 188,2,0,224,0,0,0,0
.p2align 3
L_n51_commander_const_fffffff007043e98:
.byte 25,132,255,227,0,0,0,0
.p2align 3
L_n51_commander_const_fffffff007043ea0:
.byte 26,132,255,227,0,0,0,0
.p2align 3
L_n51_commander_const_fffffff007043ea8:
.byte 24,132,255,227,0,0,0,0
.section __DATA,__data
.p2align 3
.globl _n51_wifi_core_data_fffffff0088e4da8
_n51_wifi_core_data_fffffff0088e4da8:
.space 40
.globl _n51_wifi_core_data_fffffff0088e4dd0
_n51_wifi_core_data_fffffff0088e4dd0:
.space 40
.globl _n51_wifi_core_data_fffffff00893c298
_n51_wifi_core_data_fffffff00893c298:
.space 8
.globl _n51_wifi_core_data_fffffff00893c2a0
_n51_wifi_core_data_fffffff00893c2a0:
.space 8
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wifi_core_code_fffffff0080738a4
.section __TEXT,__cstring,cstring_literals
L_n51_commander_string_fffffff007188971:
.byte 9,0
L_n51_commander_string_fffffff0071af888:
.byte 105,110,105,116,0
L_n51_commander_string_fffffff0071bb3be:
.byte 114,101,115,101,116,0
L_n51_commander_string_fffffff0071bd164:
.byte 63,0
L_n51_commander_string_fffffff0071bf382:
.byte 37,115,0
L_n51_commander_string_fffffff0071c33da:
.byte 115,101,116,0
L_n51_commander_string_fffffff0071c973b:
.byte 0
L_n51_commander_string_fffffff00724d670:
.byte 60,117,110,107,110,111,119,110,32,105,111,99,116,108,62,0
L_n51_commander_string_fffffff00724d680:
.byte 87,76,67,95,71,69,84,95,77,65,71,73,67,0
L_n51_commander_string_fffffff00724d68e:
.byte 87,76,67,95,71,69,84,95,86,69,82,83,73,79,78,0
L_n51_commander_string_fffffff00724d69e:
.byte 87,76,67,95,71,69,84,95,86,65,82,0
L_n51_commander_string_fffffff00724d6aa:
.byte 87,76,67,95,83,69,84,95,86,65,82,0
L_n51_commander_string_fffffff00724d6b6:
.byte 87,76,67,95,71,69,84,95,67,79,85,78,84,82,89,0
L_n51_commander_string_fffffff00724d6c6:
.byte 87,76,67,95,83,69,84,95,67,79,85,78,84,82,89,0
L_n51_commander_string_fffffff00724d6d6:
.byte 87,76,67,95,85,80,0
L_n51_commander_string_fffffff00724d6dd:
.byte 87,76,67,95,68,79,87,78,0
L_n51_commander_string_fffffff00724d6e6:
.byte 87,76,67,95,68,85,77,80,0
L_n51_commander_string_fffffff00724d6ef:
.byte 87,76,67,95,79,85,84,0
L_n51_commander_string_fffffff00724d6f7:
.byte 87,76,67,95,73,78,73,84,0
L_n51_commander_string_fffffff00724d700:
.byte 87,76,67,95,82,69,83,84,65,82,84,0
L_n51_commander_string_fffffff00724d70c:
.byte 87,76,67,95,82,69,66,79,79,84,0
L_n51_commander_string_fffffff00724d717:
.byte 87,76,67,95,83,69,84,95,82,65,68,73,79,0
L_n51_commander_string_fffffff00724d725:
.byte 87,76,67,95,71,69,84,95,82,69,86,73,78,70,79,0
L_n51_commander_string_fffffff00724d735:
.byte 87,76,67,95,83,67,65,78,0
L_n51_commander_string_fffffff00724d73e:
.byte 87,76,67,95,83,84,65,82,84,95,67,72,65,78,78,69,76,95,81,65,0
L_n51_commander_string_fffffff00724d753:
.byte 87,76,67,95,71,69,84,95,67,85,82,82,95,82,65,84,69,83,69,84,0
L_n51_commander_string_fffffff00724d768:
.byte 87,76,67,95,83,69,84,95,82,69,71,85,76,65,84,79,82,89,0
L_n51_commander_string_fffffff00724d77b:
.byte 87,76,67,95,71,69,84,95,82,69,71,85,76,65,84,79,82,89,0
L_n51_commander_string_fffffff00724d78e:
.byte 87,76,67,95,83,69,84,95,80,77,0
L_n51_commander_string_fffffff00724d799:
.byte 87,76,67,95,71,69,84,95,80,77,0
L_n51_commander_string_fffffff00724d7a4:
.byte 87,76,67,95,71,69,84,95,66,83,83,73,68,0
L_n51_commander_string_fffffff00724d7b2:
.byte 87,76,67,95,71,69,84,95,83,83,73,68,0
L_n51_commander_string_fffffff00724d7bf:
.byte 87,76,67,95,83,69,84,95,83,83,73,68,0
L_n51_commander_string_fffffff00724d7cc:
.byte 87,76,67,95,71,69,84,95,82,83,83,73,0
L_n51_commander_string_fffffff00724d7d9:
.byte 87,76,67,95,71,69,84,95,82,65,84,69,0
L_n51_commander_string_fffffff00724d7e6:
.byte 87,76,67,95,83,69,84,95,73,78,70,82,65,0
L_n51_commander_string_fffffff00724d7f4:
.byte 87,76,67,95,83,69,84,95,65,85,84,72,0
L_n51_commander_string_fffffff00724d801:
.byte 87,76,67,95,71,69,84,95,65,85,84,72,0
L_n51_commander_string_fffffff00724d80e:
.byte 87,76,67,95,83,69,84,95,87,80,65,95,65,85,84,72,0
L_n51_commander_string_fffffff00724d81f:
.byte 87,76,67,95,71,69,84,95,76,82,76,0
L_n51_commander_string_fffffff00724d82b:
.byte 87,76,67,95,83,69,84,95,76,82,76,0
L_n51_commander_string_fffffff00724d837:
.byte 87,76,67,95,83,69,84,95,87,83,69,67,0
L_n51_commander_string_fffffff00724d844:
.byte 87,76,67,95,71,69,84,95,67,72,65,78,78,69,76,0
L_n51_commander_string_fffffff00724d854:
.byte 87,76,67,95,83,69,84,95,67,72,65,78,78,69,76,0
L_n51_commander_string_fffffff00724d864:
.byte 87,76,67,95,71,69,84,95,80,72,89,95,78,79,73,83,69,0
L_n51_commander_string_fffffff00724d876:
.byte 87,76,67,95,71,69,84,95,66,83,83,95,73,78,70,79,0
L_n51_commander_string_fffffff00724d887:
.byte 87,76,67,95,83,69,84,95,75,69,89,0
L_n51_commander_string_fffffff00724d893:
.byte 87,76,67,95,83,69,84,95,87,83,69,67,95,80,77,75,0
L_n51_commander_string_fffffff00724d8a4:
.byte 87,76,67,95,71,69,84,95,75,69,89,95,83,69,81,0
L_n51_commander_string_fffffff00724d8b4:
.byte 87,76,67,95,83,67,66,95,65,85,84,72,79,82,73,90,69,0
L_n51_commander_string_fffffff00724d8c6:
.byte 87,76,67,95,83,67,66,95,68,69,65,85,84,72,79,82,73,90,69,0
L_n51_commander_string_fffffff00724d8da:
.byte 87,76,67,95,71,69,84,95,65,83,83,79,67,76,73,83,84,0
L_n51_commander_string_fffffff00724d8ec:
.byte 87,76,67,95,83,69,84,95,82,79,65,77,95,84,82,73,71,71,69,82,0
L_n51_commander_string_fffffff00724d901:
.byte 87,76,67,95,83,69,84,95,82,79,65,77,95,68,69,76,84,65,0
L_n51_commander_string_fffffff00724d914:
.byte 87,76,67,95,82,69,65,83,83,79,67,0
L_n51_commander_string_fffffff00724d920:
.byte 87,76,67,95,71,69,84,95,86,65,76,73,68,95,67,72,65,78,78,69,76,83,0
L_n51_commander_string_fffffff00724d937:
.byte 87,76,67,95,83,69,84,95,65,78,84,68,73,86,0
L_n51_commander_string_fffffff00724d946:
.byte 87,76,67,95,71,69,84,95,65,78,84,68,73,86,0
L_n51_commander_string_fffffff00724d955:
.byte 87,76,67,95,83,69,84,95,83,67,65,78,83,85,80,80,82,69,83,83,0
L_n51_commander_string_fffffff00724d96a:
.byte 87,76,67,95,76,65,83,84,0
L_n51_commander_string_fffffff00724d973:
.byte 87,76,67,95,71,69,84,95,80,72,89,84,89,80,69,0
L_n51_commander_string_fffffff0072518ac:
.byte 87,76,67,95,83,67,66,95,68,69,65,85,84,72,69,78,84,73,67,65,84,69,95,70,79,82,95,82,69,65,83,79,78,0
L_n51_commander_string_fffffff0072518ce:
.byte 87,76,67,95,68,73,83,65,83,83,79,67,0
L_n51_commander_string_fffffff00725e8ca:
.byte 99,111,109,109,97,110,100,101,114,0
L_n51_commander_string_fffffff00725e8d4:
.byte 105,110,105,116,87,105,116,104,67,111,110,102,105,103,0
L_n51_commander_string_fffffff00725e8e3:
.byte 37,115,64,37,100,58,32,78,111,32,98,117,115,32,112,114,111,118,105,100,101,100,32,116,111,32,67,109,100,77,97,110,97,103,101,114,10,0
L_n51_commander_string_fffffff00725e909:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,114,101,103,105,115,116,101,114,32,99,111,109,109,97,110,100,32,116,105,109,101,114,10,0
L_n51_commander_string_fffffff00725e932:
.byte 119,108,97,110,46,99,111,109,109,97,110,100,101,114,46,99,111,109,109,97,110,100,95,116,105,109,101,111,117,116,0
L_n51_commander_string_fffffff00725e951:
.byte 37,115,64,37,100,58,102,65,99,116,105,118,101,81,117,101,117,101,84,105,109,101,111,117,116,32,37,108,100,44,32,102,79,117,116,98,111,117,110,100,81,117,101,117,101,84,105,109,101,111,117,116,32,37,108,100,10,0
L_n51_commander_string_fffffff00725e98b:
.byte 119,108,97,110,46,100,117,109,112,46,98,99,111,109,98,117,115,121,0
L_n51_commander_string_fffffff00725e99e:
.byte 119,108,97,110,46,100,101,98,117,103,46,99,116,111,95,119,100,99,111,117,110,116,0
L_n51_commander_string_fffffff00725e9b5:
.byte 37,115,58,58,37,115,40,41,58,32,70,97,105,108,117,114,101,32,97,108,108,111,99,97,116,105,110,103,32,116,120,66,117,102,102,101,114,10,0
L_n51_commander_string_fffffff00725e9dc:
.byte 37,115,64,37,100,58,68,101,108,97,121,105,110,103,32,99,104,101,99,107,81,117,101,117,101,115,46,32,68,101,97,100,108,105,110,101,61,37,48,54,108,108,117,46,37,48,54,108,108,117,10,0
L_n51_commander_string_fffffff00725ea10:
.byte 99,104,101,99,107,81,117,101,117,101,115,0
L_n51_commander_string_fffffff00725ea1c:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,84,105,109,101,111,117,116,32,111,110,32,34,37,115,34,32,40,116,114,97,110,115,73,68,32,37,117,41,32,97,102,116,101,114,32,37,108,108,100,32,109,115,32,40,113,117,101,117,101,100,32,64,32,37,108,108,117,46,37,48,54,108,108,117,41,10,0
L_n51_commander_string_fffffff00725ea6e:
.byte 37,115,64,37,100,58,32,79,117,116,98,111,117,110,100,32,81,117,101,117,101,32,83,116,97,108,108,32,97,102,116,101,114,32,37,108,108,100,32,109,115,32,40,113,117,101,117,101,100,32,64,32,37,108,108,117,46,37,48,54,108,108,117,41,10,0
L_n51_commander_string_fffffff00725eab0:
.byte 37,115,64,37,100,58,32,80,101,110,100,105,110,103,32,113,117,101,117,101,32,115,116,97,108,108,32,97,102,116,101,114,32,37,108,108,100,32,109,115,32,40,113,117,101,117,101,100,32,64,32,37,108,108,117,46,37,48,54,108,108,117,41,10,0
L_n51_commander_string_fffffff00725eaf1:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,116,114,105,103,103,101,114,32,87,68,32,34,37,115,34,10,0
L_n51_commander_string_fffffff00725eb13:
.byte 37,115,64,37,100,58,60,37,108,108,120,62,32,81,117,101,117,101,32,115,105,122,101,115,58,32,102,114,101,101,61,37,108,117,32,112,101,110,100,105,110,103,61,37,108,117,32,111,117,116,98,111,117,110,100,61,37,108,117,32,97,99,116,105,118,101,61,37,108,117,32,99,111,109,112,108,101,116,101,100,61,37,108,117,44,32,116,111,116,97,108,32,105,115,115,117,101,100,61,37,108,117,44,32,97,99,116,105,118,101,61,37,108,117,10,0
L_n51_commander_string_fffffff00725eb87:
.byte 82,115,112,32,68,97,116,97,58,0
L_n51_commander_string_fffffff00725eb91:
.byte 103,101,116,0
L_n51_commander_string_fffffff00725eb95:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,114,101,115,112,111,110,115,101,32,117,110,112,97,114,115,97,98,108,101,58,32,32,37,53,117,41,32,37,112,32,91,32,99,109,100,32,48,120,37,48,56,108,88,32,108,101,110,32,37,54,108,117,32,102,108,97,103,115,32,37,115,32,115,116,97,116,117,115,32,34,37,115,34,93,10,0
L_n51_commander_string_fffffff00725ebf0:
.byte 112,114,111,99,101,115,115,67,111,109,112,108,101,116,101,100,67,111,109,109,97,110,100,0
L_n51_commander_string_fffffff00725ec08:
.byte 82,101,115,112,111,110,115,101,32,68,97,116,97,32,61,32,0
L_n51_commander_string_fffffff00725ec19:
.byte 82,101,115,112,111,110,115,101,66,117,102,102,101,114,46,98,105,110,0
L_n51_commander_string_fffffff00725ec2c:
.byte 87,76,67,95,71,69,84,95,86,65,82,58,32,119,112,97,105,101,0
L_n51_commander_string_fffffff00725ec3f:
.byte 87,76,67,95,83,69,84,95,86,65,82,58,32,97,119,100,108,95,112,101,101,114,95,111,112,0
L_n51_commander_string_fffffff00725ec59:
.byte 87,76,67,95,83,69,84,95,86,65,82,58,32,97,119,100,108,95,111,111,98,95,97,102,0
L_n51_commander_string_fffffff00725ec72:
.byte 87,76,67,95,83,69,84,95,86,65,82,58,32,97,119,100,108,95,101,108,101,99,116,105,111,110,95,116,114,101,0
L_n51_commander_string_fffffff00725ec91:
.byte 87,76,67,95,83,69,84,95,86,65,82,58,32,112,107,116,95,102,105,108,116,101,114,95,100,101,108,101,116,101,0
L_n51_commander_string_fffffff00725ecb0:
.byte 87,76,67,95,83,69,84,95,86,65,82,58,32,112,107,116,95,102,105,108,116,101,114,95,101,110,97,98,108,101,0
L_n51_commander_string_fffffff00725eccf:
.byte 87,76,67,95,71,69,84,95,86,65,82,58,32,115,116,97,95,105,110,102,111,0
L_n51_commander_string_fffffff00725ece5:
.byte 87,76,67,95,83,69,84,95,86,65,82,58,32,112,102,110,95,109,97,99,97,100,100,114,0
L_n51_commander_string_fffffff00725ecfe:
.byte 87,76,67,95,83,69,84,95,86,65,82,58,32,112,102,110,98,101,115,116,95,98,115,115,105,100,0
L_n51_commander_string_fffffff00725ed19:
.byte 87,76,67,95,71,69,84,95,86,65,82,58,32,99,97,108,108,111,97,100,0
L_n51_commander_string_fffffff00725ed2e:
.byte 87,76,67,95,71,69,84,95,86,65,82,58,32,98,115,115,108,111,97,100,95,114,101,112,111,114,116,0
L_n51_commander_string_fffffff00725ed4a:
.byte 87,76,67,95,83,69,84,95,86,65,82,58,32,97,119,100,108,95,111,112,109,111,100,101,0
L_n51_commander_string_fffffff00725ed63:
.byte 87,76,67,95,83,69,84,95,86,65,82,58,32,101,115,99,97,110,0
L_n51_commander_string_fffffff00725ed76:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,70,97,105,108,101,100,32,111,110,32,34,37,115,34,32,119,105,116,104,32,115,116,97,116,117,115,32,37,115,10,0
L_n51_commander_string_fffffff00725eda4:
.byte 9,67,111,109,109,97,110,100,58,32,0
L_n51_commander_string_fffffff00725edaf:
.byte 67,111,109,109,97,110,100,82,101,113,117,101,115,116,46,98,105,110,0
L_n51_commander_string_fffffff00725edc2:
.byte 67,111,109,109,97,110,100,82,101,115,112,111,110,115,101,46,98,105,110,0
L_n51_commander_string_fffffff00725edd6:
.byte 9,82,101,115,112,111,110,115,101,58,32,37,53,117,41,32,91,32,99,109,100,32,48,120,37,48,56,108,88,32,108,101,110,32,37,54,108,117,32,102,108,97,103,115,32,34,37,115,34,32,115,116,97,116,117,115,32,34,37,115,34,93,10,0
L_n51_commander_string_fffffff00725ee16:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,116,114,105,103,103,101,114,32,87,68,44,32,34,37,115,34,10,0
L_n51_commander_string_fffffff00725ee39:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,114,101,115,112,111,110,115,101,32,114,101,99,101,105,118,101,100,32,102,111,114,32,37,115,32,119,105,116,104,32,115,116,97,116,117,115,32,40,37,115,41,58,10,0
L_n51_commander_string_fffffff00725ee74:
.byte 112,109,107,105,100,95,105,110,102,111,0
L_n51_commander_string_fffffff00725ee7f:
.byte 119,115,101,99,95,107,101,121,0
L_n51_commander_string_fffffff00725ee88:
.byte 119,97,112,105,105,101,0
L_n51_commander_string_fffffff00725ee8f:
.byte 119,112,97,105,101,0
L_n51_commander_string_fffffff00725ee95:
.byte 37,115,64,37,100,58,32,66,117,102,102,101,114,32,116,111,111,32,115,109,97,108,108,32,102,111,114,32,104,101,97,100,101,114,46,10,0
L_n51_commander_string_fffffff00725eeba:
.byte 112,97,114,115,101,82,101,115,112,111,110,115,101,72,101,97,100,101,114,0
L_n51_commander_string_fffffff00725eece:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,111,112,121,32,104,101,97,100,101,114,32,100,97,116,97,44,32,37,100,46,10,0
L_n51_commander_string_fffffff00725eef6:
.byte 37,115,64,37,100,58,32,73,110,118,97,108,105,100,32,67,68,67,32,72,101,97,100,101,114,32,76,101,110,103,116,104,32,37,100,46,10,0
L_n51_commander_string_fffffff00725ef1c:
.byte 32,115,121,110,99,0
L_n51_commander_string_fffffff00725ef22:
.byte 97,115,121,110,99,0
L_n51_commander_string_fffffff00725ef28:
.byte 37,115,32,37,48,54,108,108,100,46,37,48,54,108,108,100,32,91,112,37,45,50,108,108,100,32,111,37,45,50,108,108,100,32,97,37,45,50,108,108,100,32,99,37,45,50,108,108,100,93,32,37,53,117,41,32,37,45,51,50,115,32,37,115,32,37,112,32,37,112,32,91,32,48,120,37,48,56,88,32,108,101,110,32,48,120,37,48,56,88,32,102,108,103,115,32,48,120,37,48,56,88,32,115,116,97,116,32,48,120,37,48,56,88,32,105,102,32,37,117,32,114,101,115,112,32,37,112,32,37,120,93,10,0
L_n51_commander_string_fffffff00725efae:
.byte 37,115,32,37,48,54,108,108,100,46,37,48,54,108,108,100,32,91,112,37,45,50,108,108,100,32,111,37,45,50,108,108,100,32,97,37,45,50,108,108,100,32,99,37,45,50,108,108,100,93,32,37,53,117,41,32,40,48,120,37,48,56,88,41,32,37,45,51,50,115,32,37,115,32,48,120,37,120,10,0
L_n51_commander_string_fffffff00725effe:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,67,111,109,109,97,110,100,101,114,0
L_n51_commander_string_fffffff00725f014:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,67,111,109,109,97,110,100,0
L_n51_commander_string_fffffff00725f028:
.byte 37,115,64,37,100,58,71,105,118,101,32,109,111,114,101,32,116,105,109,101,32,37,100,44,32,80,32,37,100,44,32,79,32,37,100,44,32,65,32,37,100,10,0
L_n51_commander_string_fffffff00725f053:
.byte 117,110,112,97,117,115,101,0
L_n51_commander_string_fffffff00725f05b:
.byte 37,115,64,37,100,58,78,111,32,99,111,109,109,97,110,100,32,105,110,32,102,108,105,103,104,116,10,0
L_n51_commander_string_fffffff00725f077:
.byte 37,115,64,37,100,58,32,119,97,105,116,105,110,103,32,102,111,114,32,37,108,117,32,99,111,109,109,97,110,100,115,10,0
L_n51_commander_string_fffffff00725f098:
.byte 113,117,105,101,115,99,101,0
L_n51_commander_string_fffffff00725f0a0:
.byte 37,115,64,37,100,58,32,84,105,109,101,32,111,117,116,32,119,97,105,116,105,110,103,32,37,100,32,109,115,32,99,111,109,109,97,110,100,115,32,37,108,108,117,10,0
L_n51_commander_string_fffffff00725f0cd:
.byte 37,115,64,37,100,58,32,85,110,101,120,112,101,99,116,101,100,32,101,114,114,111,114,32,40,37,100,41,32,102,114,111,109,32,99,111,109,109,97,110,100,83,108,101,101,112,10,0
L_n51_commander_string_fffffff00725f0fd:
.byte 37,115,64,37,100,58,69,82,82,79,82,58,32,73,79,86,65,82,32,34,37,115,34,32,73,79,67,84,76,32,37,100,32,111,110,32,97,110,32,105,110,118,97,108,105,100,32,105,110,116,101,114,102,97,99,101,32,37,100,10,0
L_n51_commander_string_fffffff00725f13a:
.byte 105,115,115,117,101,67,111,109,109,97,110,100,0
L_n51_commander_string_fffffff00725f147:
.byte 37,115,64,37,100,58,32,73,79,86,97,108,32,99,111,109,109,97,110,100,32,105,111,118,97,114,32,105,115,32,116,111,111,32,108,111,110,103,32,40,108,101,110,58,32,37,108,117,41,33,10,0
L_n51_commander_string_fffffff00725f17b:
.byte 37,115,64,37,100,58,32,83,101,116,32,67,111,109,109,97,110,100,32,116,120,80,97,121,108,111,97,100,32,105,115,32,105,110,118,97,108,105,100,10,0
L_n51_commander_string_fffffff00725f1a4:
.byte 37,115,64,37,100,58,32,78,111,116,32,101,110,111,117,103,104,32,98,117,102,102,101,114,32,115,112,97,99,101,32,116,111,32,83,101,116,32,99,111,109,109,97,110,100,32,116,120,32,112,97,121,108,111,97,100,46,32,97,118,97,105,108,40,37,108,108,117,41,44,32,114,101,113,117,101,115,116,101,100,40,37,117,41,10,0
L_n51_commander_string_fffffff00725f1fa:
.byte 37,115,64,37,100,58,32,83,101,116,32,67,111,109,109,97,110,100,32,114,120,80,97,121,108,111,97,100,32,105,115,32,105,110,118,97,108,105,100,10,0
L_n51_commander_string_fffffff00725f223:
.byte 37,115,64,37,100,58,32,78,111,116,32,101,110,111,117,103,104,32,98,117,102,102,101,114,32,115,112,97,99,101,32,116,111,32,83,101,116,32,99,111,109,109,97,110,100,32,114,120,32,112,97,121,108,111,97,100,46,32,97,118,97,105,108,40,37,108,108,117,41,44,32,114,101,113,117,101,115,116,101,100,40,37,117,41,10,0
L_n51_commander_string_fffffff00725f279:
.byte 37,115,64,37,100,58,32,83,101,116,32,67,111,109,109,97,110,100,32,114,120,80,97,121,108,111,97,100,32,108,101,110,103,116,104,32,105,115,32,105,110,118,97,108,105,100,40,109,105,110,58,32,37,100,44,32,108,101,110,103,116,104,32,37,100,44,32,109,97,120,58,32,37,120,10,0
L_n51_commander_string_fffffff00725f2c5:
.byte 37,115,64,37,100,58,32,71,101,116,32,67,111,109,109,97,110,100,32,116,120,80,97,121,108,111,97,100,32,105,115,32,105,110,118,97,108,105,100,10,0
L_n51_commander_string_fffffff00725f2ee:
.byte 37,115,64,37,100,58,32,78,111,116,32,101,110,111,117,103,104,32,98,117,102,102,101,114,32,115,112,97,99,101,32,116,111,32,71,101,116,32,99,111,109,109,97,110,100,32,116,120,32,112,97,121,108,111,97,100,46,32,97,118,97,105,108,40,37,108,108,117,41,44,32,114,101,113,117,101,115,116,101,100,40,37,108,108,117,41,10,0
L_n51_commander_string_fffffff00725f346:
.byte 37,115,64,37,100,58,32,71,101,116,32,67,111,109,109,97,110,100,32,114,120,80,97,121,108,111,97,100,32,99,97,110,110,111,116,32,98,101,32,78,85,76,76,10,0
L_n51_commander_string_fffffff00725f373:
.byte 37,115,64,37,100,58,32,71,101,116,32,67,111,109,109,97,110,100,32,114,120,80,97,121,108,111,97,100,32,105,115,32,105,110,118,97,108,105,100,10,0
L_n51_commander_string_fffffff00725f39c:
.byte 37,115,64,37,100,58,32,78,111,116,32,101,110,111,117,103,104,32,98,117,102,102,101,114,32,115,112,97,99,101,32,116,111,32,71,101,116,32,99,111,109,109,97,110,100,32,114,120,32,112,97,121,108,111,97,100,46,32,97,118,97,105,108,40,37,108,108,117,41,44,32,114,101,113,117,101,115,116,101,100,40,37,117,41,10,0
L_n51_commander_string_fffffff00725f3f2:
.byte 37,115,64,37,100,58,32,71,101,116,32,67,111,109,109,97,110,100,32,114,120,80,97,121,108,111,97,100,32,108,101,110,103,116,104,32,105,115,32,105,110,118,97,108,105,100,40,109,105,110,58,32,37,100,44,32,108,101,110,103,116,104,32,37,100,44,32,109,97,120,58,32,37,120,10,0
L_n51_commander_string_fffffff00725f43e:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,116,121,112,101,32,109,117,115,116,32,98,101,32,101,105,116,104,101,114,32,83,101,116,32,111,114,32,71,101,116,10,0
L_n51_commander_string_fffffff00725f46d:
.byte 37,115,64,37,100,58,32,73,79,86,97,108,32,99,111,109,109,97,110,100,32,105,111,118,97,114,32,105,115,32,78,85,76,76,33,10,0
L_n51_commander_string_fffffff00725f492:
.byte 37,115,64,37,100,58,32,78,101,101,100,32,116,111,32,104,97,118,101,32,116,104,101,32,119,111,114,107,108,111,111,112,32,103,97,116,101,32,116,111,32,115,101,110,100,32,97,32,99,111,109,109,97,110,100,10,0
L_n51_commander_string_fffffff00725f4cb:
.byte 37,115,64,37,100,58,32,67,97,110,110,111,116,32,115,101,110,100,32,97,32,99,111,109,109,97,110,100,32,115,121,110,99,104,114,111,110,111,117,115,108,121,32,119,104,105,108,101,32,111,110,32,116,104,101,32,119,111,114,107,108,111,111,112,32,116,104,114,101,97,100,10,0
L_n51_commander_string_fffffff00725f514:
.byte 37,115,64,37,100,58,32,67,97,110,110,111,116,32,115,101,110,100,32,97,32,99,111,109,109,97,110,100,32,97,115,121,110,99,104,114,111,110,111,117,115,108,121,32,119,105,116,104,111,117,116,32,99,97,108,108,98,97,99,107,10,0
L_n51_commander_string_fffffff00725f552:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,116,121,112,101,32,109,117,115,116,32,98,101,32,101,105,116,104,101,114,32,83,121,110,99,32,111,114,32,65,115,121,110,99,10,0
L_n51_commander_string_fffffff00725f584:
.byte 37,115,58,32,37,115,0
L_n51_commander_string_fffffff00725f58b:
.byte 37,115,64,37,100,58,32,65,67,75,44,32,110,111,32,102,114,101,101,32,99,111,109,109,97,110,100,115,32,108,101,102,116,33,33,33,33,32,81,117,101,117,101,115,58,32,91,102,37,117,32,112,37,117,32,111,37,117,32,97,37,117,32,99,37,117,93,32,97,115,121,110,99,32,112,101,110,100,105,110,103,61,37,117,32,100,114,111,112,58,32,37,115,10,0
L_n51_commander_string_fffffff00725f5ea:
.byte 67,109,100,32,68,97,116,97,58,0
L_n51_commander_string_fffffff00725f5f4:
.byte 84,114,97,110,115,97,99,116,105,111,110,73,100,58,32,37,100,44,32,84,79,32,68,101,97,100,108,105,110,101,61,37,48,54,108,108,117,46,37,48,54,108,108,117,44,32,97,115,108,101,101,112,61,37,100,32,112,97,117,115,101,100,61,37,100,10,0
L_n51_commander_string_fffffff00725f637:
.byte 81,117,101,117,101,32,115,105,122,101,115,58,32,102,114,101,101,61,37,108,117,32,112,101,110,100,105,110,103,61,37,108,117,32,111,117,116,98,111,117,110,100,61,37,108,117,32,97,99,116,105,118,101,61,37,108,117,32,99,111,109,112,108,101,116,101,100,61,37,108,117,44,32,116,111,116,97,108,32,105,115,115,117,101,100,61,37,108,117,44,32,97,99,116,105,118,101,61,37,108,117,10,0
L_n51_commander_string_fffffff00725f69e:
.byte 32,80,101,110,100,105,110,103,32,81,117,101,117,101,58,10,0
L_n51_commander_string_fffffff00725f6af:
.byte 32,79,117,116,98,111,117,110,100,32,81,117,101,117,101,58,10,0
L_n51_commander_string_fffffff00725f6c1:
.byte 32,65,99,116,105,118,101,32,81,117,101,117,101,58,10,0
L_n51_commander_string_fffffff00725f6d1:
.byte 32,67,111,109,112,108,101,116,101,100,32,81,117,101,117,101,58,10,0
L_n51_commander_string_fffffff00725f6e4:
.byte 32,70,114,101,101,32,81,117,101,117,101,32,91,72,105,115,116,111,114,121,93,58,10,0
L_n51_commander_string_fffffff00725f6fc:
.byte 32,32,32,67,109,100,58,0
L_n51_commander_string_fffffff00725f704:
.byte 37,115,32,37,48,54,108,108,100,46,37,48,54,108,108,100,32,91,112,37,45,50,108,108,100,32,111,37,45,50,108,108,100,32,97,37,45,50,108,108,100,32,99,37,45,50,108,108,100,93,32,37,53,117,41,32,37,45,51,50,115,32,37,115,32,37,112,32,37,112,32,91,32,48,120,37,48,56,88,32,108,101,110,32,48,120,37,48,56,88,32,102,108,103,115,32,48,120,37,48,56,88,32,115,116,97,116,32,48,120,37,48,56,88,32,105,102,32,37,117,32,114,101,115,112,32,37,112,32,111,32,37,100,32,37,120,93,10,0
L_n51_commander_string_fffffff00725f78f:
.byte 67,111,109,109,97,110,100,32,68,101,108,97,121,101,100,0
L_n51_commander_string_fffffff00725f79f:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,102,111,114,32,99,111,109,112,108,101,116,105,111,110,32,37,112,32,40,115,116,97,116,117,115,32,37,115,41,32,110,111,116,32,105,110,32,79,117,116,98,111,117,110,100,32,113,117,101,117,101,44,32,100,114,111,112,112,105,110,103,46,10,0
L_n51_commander_string_fffffff00725f7ee:
.byte 114,101,112,111,114,116,67,111,109,112,108,101,116,101,100,84,120,67,111,109,109,97,110,100,115,0
L_n51_commander_string_fffffff00725f808:
.byte 67,111,109,109,97,110,100,32,84,120,32,68,101,108,97,121,101,100,0
L_n51_commander_string_fffffff00725f81b:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,84,120,32,70,97,105,108,101,100,32,102,111,114,32,34,37,115,34,32,40,116,114,97,110,115,73,68,32,37,117,41,44,32,37,115,46,32,67,111,109,112,108,101,116,105,110,103,46,10,0
L_n51_commander_string_fffffff00725f85c:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,114,101,115,112,111,110,115,101,32,117,110,112,97,114,115,97,98,108,101,58,32,32,37,53,117,41,32,37,112,32,91,32,99,109,100,32,48,120,37,48,56,108,88,32,108,101,110,32,48,120,37,48,56,108,88,32,102,108,97,103,115,32,48,120,48,56,37,108,88,32,115,116,97,116,117,115,32,48,120,37,48,56,108,88,32,34,37,115,34,93,10,0
L_n51_commander_string_fffffff00725f8c7:
.byte 101,110,113,117,101,117,101,82,120,67,111,109,109,97,110,100,115,0
L_n51_commander_string_fffffff00725f8d9:
.byte 37,115,64,37,100,58,67,111,109,109,97,110,100,32,114,101,115,112,111,110,115,101,32,105,115,32,102,111,114,32,79,117,116,98,111,117,110,100,32,81,117,101,117,101,10,0
L_n51_commander_string_fffffff00725f907:
.byte 37,115,64,37,100,58,32,67,111,109,109,97,110,100,32,114,101,115,112,111,110,115,101,32,117,110,101,120,112,101,99,116,101,100,58,32,32,37,53,117,41,32,37,112,32,91,32,99,109,100,32,48,120,37,48,56,108,88,32,108,101,110,32,48,120,37,48,56,108,88,32,102,108,97,103,115,32,48,120,48,56,37,108,88,32,115,116,97,116,117,115,32,48,120,37,48,56,108,88,32,34,37,115,34,93,10,0
L_n51_commander_string_fffffff00725f972:
.byte 67,111,109,109,97,110,100,32,82,101,115,112,111,110,115,101,32,68,101,108,97,121,101,100,0
L_n51_commander_string_fffffff00725f98b:
.byte 67,111,109,109,97,110,100,101,114,83,116,97,116,101,46,116,120,116,0
L_n51_commander_string_fffffff00725f9ee:
.byte 70,105,108,101,115,68,66,0
L_n51_commander_string_fffffff00725fa50:
.byte 37,115,58,58,37,115,40,41,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,100,101,98,117,103,32,108,111,103,103,101,114,10,0
