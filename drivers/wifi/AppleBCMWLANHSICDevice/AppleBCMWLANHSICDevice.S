/* Apple Inc. N51 16H88 HSIC device implementation. */
/* Reassembled for the 17H35 IOUSBHost and XNU 6153 ABI. */
#include "NativeWiFiDevice.h"
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wlan_device_fffffff008445540
_n51_wlan_device_fffffff008445540:
// 0xfffffff008445540: b #0xfffffff00814022c
b N51_WLAN_USB_COMPOSITE_D2
.globl _n51_wlan_device_fffffff008445544
_n51_wlan_device_fffffff008445544:
// 0xfffffff008445544: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wlan_device_fffffff008445548
_n51_wlan_device_fffffff008445548:
// 0xfffffff008445548: mov x29, sp
mov x29, sp
.globl _n51_wlan_device_fffffff00844554c
_n51_wlan_device_fffffff00844554c:
// 0xfffffff00844554c: bl #0xfffffff00814022c
bl N51_WLAN_USB_COMPOSITE_D2
.globl _n51_wlan_device_fffffff008445550
_n51_wlan_device_fffffff008445550:
// 0xfffffff008445550: mov w1, #0xa8
mov w1, #0xa8
.globl _n51_wlan_device_fffffff008445554
_n51_wlan_device_fffffff008445554:
// 0xfffffff008445554: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wlan_device_fffffff008445558
_n51_wlan_device_fffffff008445558:
// 0xfffffff008445558: b #0xfffffff007bdc7b0
b __ZN8OSObjectdlEPvm
.globl _n51_wlan_device_fffffff00844555c
_n51_wlan_device_fffffff00844555c:
// 0xfffffff00844555c: adrp x0, #0xfffffff00890b000
nop
.globl _n51_wlan_device_fffffff008445560
_n51_wlan_device_fffffff008445560:
// 0xfffffff008445560: add x0, x0, #0x560
adrp x0, N51_WLAN_DEVICE_META@PAGE
add x0, x0, N51_WLAN_DEVICE_META@PAGEOFF
.globl _n51_wlan_device_fffffff008445564
_n51_wlan_device_fffffff008445564:
// 0xfffffff008445564: ret 
ret 
.globl _n51_wlan_device_fffffff008445568
_n51_wlan_device_fffffff008445568:
// 0xfffffff008445568: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wlan_device_fffffff00844556c
_n51_wlan_device_fffffff00844556c:
// 0xfffffff00844556c: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wlan_device_fffffff008445570
_n51_wlan_device_fffffff008445570:
// 0xfffffff008445570: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wlan_device_fffffff008445574
_n51_wlan_device_fffffff008445574:
// 0xfffffff008445574: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wlan_device_fffffff008445578
_n51_wlan_device_fffffff008445578:
// 0xfffffff008445578: mov x19, x0
mov x19, x0
.globl _n51_wlan_device_fffffff00844557c
_n51_wlan_device_fffffff00844557c:
// 0xfffffff00844557c: ldr x0, [x0, #0x88]
ldr x0, [x0, #0x88]
.globl _n51_wlan_device_fffffff008445580
_n51_wlan_device_fffffff008445580:
// 0xfffffff008445580: cbz x0, #0xfffffff008445600
cbz x0, _n51_wlan_device_fffffff008445600
.globl _n51_wlan_device_fffffff008445584
_n51_wlan_device_fffffff008445584:
// 0xfffffff008445584: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wlan_device_fffffff008445588
_n51_wlan_device_fffffff008445588:
// 0xfffffff008445588: ldr x8, [x8, #0x5e0]
ldr x8, [x8, #1512]
.globl _n51_wlan_device_fffffff00844558c
_n51_wlan_device_fffffff00844558c:
// 0xfffffff00844558c: blr x8
blr x8
.globl _n51_wlan_device_fffffff008445590
_n51_wlan_device_fffffff008445590:
// 0xfffffff008445590: ldrb w8, [x0, #0x11]
ldrb w8, [x0, #0x11]
.globl _n51_wlan_device_fffffff008445594
_n51_wlan_device_fffffff008445594:
// 0xfffffff008445594: cmp w8, #1
cmp w8, #1
.globl _n51_wlan_device_fffffff008445598
_n51_wlan_device_fffffff008445598:
// 0xfffffff008445598: b.ne #0xfffffff0084455bc
b.ne _n51_wlan_device_fffffff0084455bc
.globl _n51_wlan_device_fffffff00844559c
_n51_wlan_device_fffffff00844559c:
// 0xfffffff00844559c: adrp x8, #0xfffffff0074c0000
nop
.globl _n51_wlan_device_fffffff0084455a0
_n51_wlan_device_fffffff0084455a0:
// 0xfffffff0084455a0: add x8, x8, #0xdb0
adrp x8, __ZTV27AppleUSBHostCompositeDevice@GOTPAGE
ldr x8, [x8, __ZTV27AppleUSBHostCompositeDevice@GOTPAGEOFF]
.globl _n51_wlan_device_fffffff0084455a4
_n51_wlan_device_fffffff0084455a4:
// 0xfffffff0084455a4: ldr x1, [x8, #0x548]
ldr x1, [x8, #1360]
.globl _n51_wlan_device_fffffff0084455a8
_n51_wlan_device_fffffff0084455a8:
// 0xfffffff0084455a8: mov x0, x19
mov x0, x19
.globl _n51_wlan_device_fffffff0084455ac
_n51_wlan_device_fffffff0084455ac:
// 0xfffffff0084455ac: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wlan_device_fffffff0084455b0
_n51_wlan_device_fffffff0084455b0:
// 0xfffffff0084455b0: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wlan_device_fffffff0084455b4
_n51_wlan_device_fffffff0084455b4:
// 0xfffffff0084455b4: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wlan_device_fffffff0084455b8
_n51_wlan_device_fffffff0084455b8:
// 0xfffffff0084455b8: br x1
br x1
.globl _n51_wlan_device_fffffff0084455bc
_n51_wlan_device_fffffff0084455bc:
// 0xfffffff0084455bc: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wlan_device_fffffff0084455c0
_n51_wlan_device_fffffff0084455c0:
// 0xfffffff0084455c0: ldr x8, [x8, #0x550]
ldr x8, [x8, #1368]
.globl _n51_wlan_device_fffffff0084455c4
_n51_wlan_device_fffffff0084455c4:
// 0xfffffff0084455c4: mov x0, x19
mov x0, x19
.globl _n51_wlan_device_fffffff0084455c8
_n51_wlan_device_fffffff0084455c8:
// 0xfffffff0084455c8: blr x8
blr x8
.globl _n51_wlan_device_fffffff0084455cc
_n51_wlan_device_fffffff0084455cc:
// 0xfffffff0084455cc: mov x20, x0
mov x20, x0
.globl _n51_wlan_device_fffffff0084455d0
_n51_wlan_device_fffffff0084455d0:
// 0xfffffff0084455d0: ldr x0, [x19, #0x88]
ldr x0, [x19, #0x88]
.globl _n51_wlan_device_fffffff0084455d4
_n51_wlan_device_fffffff0084455d4:
// 0xfffffff0084455d4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wlan_device_fffffff0084455d8
_n51_wlan_device_fffffff0084455d8:
// 0xfffffff0084455d8: ldr x8, [x8, #0x5e0]
ldr x8, [x8, #1512]
.globl _n51_wlan_device_fffffff0084455dc
_n51_wlan_device_fffffff0084455dc:
// 0xfffffff0084455dc: blr x8
blr x8
.globl _n51_wlan_device_fffffff0084455e0
_n51_wlan_device_fffffff0084455e0:
// 0xfffffff0084455e0: ldrb w8, [x0, #0x11]
ldrb w8, [x0, #0x11]
.globl _n51_wlan_device_fffffff0084455e4
_n51_wlan_device_fffffff0084455e4:
// 0xfffffff0084455e4: adrp x9, #0xfffffff00729e000
nop
.globl _n51_wlan_device_fffffff0084455e8
_n51_wlan_device_fffffff0084455e8:
// 0xfffffff0084455e8: add x9, x9, #0x613
adrp x9, L_wlan_string_fffffff00729e613@PAGE
add x9, x9, L_wlan_string_fffffff00729e613@PAGEOFF
.globl _n51_wlan_device_fffffff0084455ec
_n51_wlan_device_fffffff0084455ec:
// 0xfffffff0084455ec: stp x9, x8, [sp, #8]
stp x9, x8, [sp, #8]
.globl _n51_wlan_device_fffffff0084455f0
_n51_wlan_device_fffffff0084455f0:
// 0xfffffff0084455f0: str x20, [sp]
str x20, [sp]
.globl _n51_wlan_device_fffffff0084455f4
_n51_wlan_device_fffffff0084455f4:
// 0xfffffff0084455f4: adrp x0, #0xfffffff007309000
nop
.globl _n51_wlan_device_fffffff0084455f8
_n51_wlan_device_fffffff0084455f8:
// 0xfffffff0084455f8: add x0, x0, #0xef2
adrp x0, L_wlan_string_fffffff007309ef2@PAGE
add x0, x0, L_wlan_string_fffffff007309ef2@PAGEOFF
.globl _n51_wlan_device_fffffff0084455fc
_n51_wlan_device_fffffff0084455fc:
// 0xfffffff0084455fc: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wlan_device_fffffff008445600
_n51_wlan_device_fffffff008445600:
// 0xfffffff008445600: mov w0, #0
mov w0, #0
.globl _n51_wlan_device_fffffff008445604
_n51_wlan_device_fffffff008445604:
// 0xfffffff008445604: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wlan_device_fffffff008445608
_n51_wlan_device_fffffff008445608:
// 0xfffffff008445608: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wlan_device_fffffff00844560c
_n51_wlan_device_fffffff00844560c:
// 0xfffffff00844560c: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wlan_device_fffffff008445610
_n51_wlan_device_fffffff008445610:
// 0xfffffff008445610: ret 
ret 
.globl _n51_wlan_device_fffffff008445614
_n51_wlan_device_fffffff008445614:
// 0xfffffff008445614: sub sp, sp, #0x50
sub sp, sp, #0x50
.globl _n51_wlan_device_fffffff008445618
_n51_wlan_device_fffffff008445618:
// 0xfffffff008445618: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wlan_device_fffffff00844561c
_n51_wlan_device_fffffff00844561c:
// 0xfffffff00844561c: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wlan_device_fffffff008445620
_n51_wlan_device_fffffff008445620:
// 0xfffffff008445620: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wlan_device_fffffff008445624
_n51_wlan_device_fffffff008445624:
// 0xfffffff008445624: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wlan_device_fffffff008445628
_n51_wlan_device_fffffff008445628:
// 0xfffffff008445628: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wlan_device_fffffff00844562c
_n51_wlan_device_fffffff00844562c:
// 0xfffffff00844562c: mov x21, x2
mov x21, x2
.globl _n51_wlan_device_fffffff008445630
_n51_wlan_device_fffffff008445630:
// 0xfffffff008445630: mov x22, x1
mov x22, x1
.globl _n51_wlan_device_fffffff008445634
_n51_wlan_device_fffffff008445634:
// 0xfffffff008445634: mov x19, x0
mov x19, x0
.globl _n51_wlan_device_fffffff008445638
_n51_wlan_device_fffffff008445638:
// 0xfffffff008445638: adrp x8, #0xfffffff0074c0000
nop
.globl _n51_wlan_device_fffffff00844563c
_n51_wlan_device_fffffff00844563c:
// 0xfffffff00844563c: add x8, x8, #0xdb0
adrp x8, __ZTV27AppleUSBHostCompositeDevice@GOTPAGE
ldr x8, [x8, __ZTV27AppleUSBHostCompositeDevice@GOTPAGEOFF]
.globl _n51_wlan_device_fffffff008445640
_n51_wlan_device_fffffff008445640:
// 0xfffffff008445640: ldr x23, [x8, #0x558]
ldr x23, [x8, #1376]
.globl _n51_wlan_device_fffffff008445644
_n51_wlan_device_fffffff008445644:
// 0xfffffff008445644: mov w24, #1
mov w24, #1
.globl _n51_wlan_device_fffffff008445648
_n51_wlan_device_fffffff008445648:
// 0xfffffff008445648: mov x1, x22
mov x1, x22
.globl _n51_wlan_device_fffffff00844564c
_n51_wlan_device_fffffff00844564c:
// 0xfffffff00844564c: mov x2, x21
mov x2, x21
.globl _n51_wlan_device_fffffff008445650
_n51_wlan_device_fffffff008445650:
// 0xfffffff008445650: mov x0, x19
mov x0, x19
.globl _n51_wlan_device_fffffff008445654
_n51_wlan_device_fffffff008445654:
// 0xfffffff008445654: blr x23
blr x23
.globl _n51_wlan_device_fffffff008445658
_n51_wlan_device_fffffff008445658:
// 0xfffffff008445658: mov x20, x0
mov x20, x0
.globl _n51_wlan_device_fffffff00844565c
_n51_wlan_device_fffffff00844565c:
// 0xfffffff00844565c: cbz w0, #0xfffffff008445670
cbz w0, _n51_wlan_device_fffffff008445670
.globl _n51_wlan_device_fffffff008445660
_n51_wlan_device_fffffff008445660:
// 0xfffffff008445660: add w24, w24, #1
add w24, w24, #1
.globl _n51_wlan_device_fffffff008445664
_n51_wlan_device_fffffff008445664:
// 0xfffffff008445664: and w8, w24, #0xff
and w8, w24, #0xff
.globl _n51_wlan_device_fffffff008445668
_n51_wlan_device_fffffff008445668:
// 0xfffffff008445668: cmp w8, #4
cmp w8, #4
.globl _n51_wlan_device_fffffff00844566c
_n51_wlan_device_fffffff00844566c:
// 0xfffffff00844566c: b.lo #0xfffffff008445648
b.lo _n51_wlan_device_fffffff008445648
.globl _n51_wlan_device_fffffff008445670
_n51_wlan_device_fffffff008445670:
// 0xfffffff008445670: cbz w20, #0xfffffff00844569c
cbz w20, _n51_wlan_device_fffffff00844569c
.globl _n51_wlan_device_fffffff008445674
_n51_wlan_device_fffffff008445674:
// 0xfffffff008445674: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wlan_device_fffffff008445678
_n51_wlan_device_fffffff008445678:
// 0xfffffff008445678: ldr x8, [x8, #0x550]
ldr x8, [x8, #1368]
.globl _n51_wlan_device_fffffff00844567c
_n51_wlan_device_fffffff00844567c:
// 0xfffffff00844567c: mov x0, x19
mov x0, x19
.globl _n51_wlan_device_fffffff008445680
_n51_wlan_device_fffffff008445680:
// 0xfffffff008445680: blr x8
blr x8
.globl _n51_wlan_device_fffffff008445684
_n51_wlan_device_fffffff008445684:
// 0xfffffff008445684: adrp x8, #0xfffffff0071f0000
nop
.globl _n51_wlan_device_fffffff008445688
_n51_wlan_device_fffffff008445688:
// 0xfffffff008445688: add x8, x8, #0xc9c
adrp x8, L_wlan_string_fffffff0071f0c9c@PAGE
add x8, x8, L_wlan_string_fffffff0071f0c9c@PAGEOFF
.globl _n51_wlan_device_fffffff00844568c
_n51_wlan_device_fffffff00844568c:
// 0xfffffff00844568c: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wlan_device_fffffff008445690
_n51_wlan_device_fffffff008445690:
// 0xfffffff008445690: adrp x0, #0xfffffff007309000
nop
.globl _n51_wlan_device_fffffff008445694
_n51_wlan_device_fffffff008445694:
// 0xfffffff008445694: add x0, x0, #0xeae
adrp x0, L_wlan_string_fffffff007309eae@PAGE
add x0, x0, L_wlan_string_fffffff007309eae@PAGEOFF
.globl _n51_wlan_device_fffffff008445698
_n51_wlan_device_fffffff008445698:
// 0xfffffff008445698: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wlan_device_fffffff00844569c
_n51_wlan_device_fffffff00844569c:
// 0xfffffff00844569c: mov x0, x20
mov x0, x20
.globl _n51_wlan_device_fffffff0084456a0
_n51_wlan_device_fffffff0084456a0:
// 0xfffffff0084456a0: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wlan_device_fffffff0084456a4
_n51_wlan_device_fffffff0084456a4:
// 0xfffffff0084456a4: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wlan_device_fffffff0084456a8
_n51_wlan_device_fffffff0084456a8:
// 0xfffffff0084456a8: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wlan_device_fffffff0084456ac
_n51_wlan_device_fffffff0084456ac:
// 0xfffffff0084456ac: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wlan_device_fffffff0084456b0
_n51_wlan_device_fffffff0084456b0:
// 0xfffffff0084456b0: add sp, sp, #0x50
add sp, sp, #0x50
.globl _n51_wlan_device_fffffff0084456b4
_n51_wlan_device_fffffff0084456b4:
// 0xfffffff0084456b4: ret 
ret 
.globl _n51_wlan_device_fffffff0084456b8
_n51_wlan_device_fffffff0084456b8:
// 0xfffffff0084456b8: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wlan_device_fffffff0084456bc
_n51_wlan_device_fffffff0084456bc:
// 0xfffffff0084456bc: mov x29, sp
mov x29, sp
.globl _n51_wlan_device_fffffff0084456c0
_n51_wlan_device_fffffff0084456c0:
// 0xfffffff0084456c0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wlan_device_fffffff0084456c4
_n51_wlan_device_fffffff0084456c4:
// 0xfffffff0084456c4: ldr x8, [x8, #0x38]
ldr x8, [x8, #0x38]
.globl _n51_wlan_device_fffffff0084456c8
_n51_wlan_device_fffffff0084456c8:
// 0xfffffff0084456c8: blr x8
blr x8
.globl _n51_wlan_device_fffffff0084456cc
_n51_wlan_device_fffffff0084456cc:
// 0xfffffff0084456cc: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wlan_device_fffffff0084456d0
_n51_wlan_device_fffffff0084456d0:
// 0xfffffff0084456d0: b #0xfffffff007bd9aa8
b __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wlan_device_fffffff0084456d4
_n51_wlan_device_fffffff0084456d4:
// 0xfffffff0084456d4: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wlan_device_fffffff0084456d8
_n51_wlan_device_fffffff0084456d8:
// 0xfffffff0084456d8: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
.globl _n51_wlan_device_fffffff0084456dc
_n51_wlan_device_fffffff0084456dc:
// 0xfffffff0084456dc: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wlan_device_fffffff0084456e0
_n51_wlan_device_fffffff0084456e0:
// 0xfffffff0084456e0: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wlan_device_fffffff0084456e4
_n51_wlan_device_fffffff0084456e4:
// 0xfffffff0084456e4: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wlan_device_fffffff0084456e8
_n51_wlan_device_fffffff0084456e8:
// 0xfffffff0084456e8: mov w0, #0xa8
mov w0, #0xa8
.globl _n51_wlan_device_fffffff0084456ec
_n51_wlan_device_fffffff0084456ec:
// 0xfffffff0084456ec: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wlan_device_fffffff0084456f0
_n51_wlan_device_fffffff0084456f0:
// 0xfffffff0084456f0: mov x19, x0
mov x19, x0
.globl _n51_wlan_device_fffffff0084456f4
_n51_wlan_device_fffffff0084456f4:
// 0xfffffff0084456f4: adrp x20, #0xfffffff00890b000
nop
.globl _n51_wlan_device_fffffff0084456f8
_n51_wlan_device_fffffff0084456f8:
// 0xfffffff0084456f8: add x20, x20, #0x560
adrp x20, N51_WLAN_DEVICE_META@PAGE
add x20, x20, N51_WLAN_DEVICE_META@PAGEOFF
.globl _n51_wlan_device_fffffff0084456fc
_n51_wlan_device_fffffff0084456fc:
// 0xfffffff0084456fc: mov x1, x20
mov x1, x20
.globl _n51_wlan_device_fffffff008445700
_n51_wlan_device_fffffff008445700:
// 0xfffffff008445700: bl #0xfffffff008140204
bl N51_WLAN_USB_COMPOSITE_C2
.globl _n51_wlan_device_fffffff008445704
_n51_wlan_device_fffffff008445704:
// 0xfffffff008445704: adrp x8, #0xfffffff007537000
nop
.globl _n51_wlan_device_fffffff008445708
_n51_wlan_device_fffffff008445708:
// 0xfffffff008445708: add x8, x8, #0x448
adrp x8, N51_WLAN_DEVICE_VTABLE@PAGE
add x8, x8, N51_WLAN_DEVICE_VTABLE@PAGEOFF
.globl _n51_wlan_device_fffffff00844570c
_n51_wlan_device_fffffff00844570c:
// 0xfffffff00844570c: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wlan_device_fffffff008445710
_n51_wlan_device_fffffff008445710:
// 0xfffffff008445710: str x8, [x0]
str x8, [x0]
.globl _n51_wlan_device_fffffff008445714
_n51_wlan_device_fffffff008445714:
// 0xfffffff008445714: mov x0, x20
mov x0, x20
.globl _n51_wlan_device_fffffff008445718
_n51_wlan_device_fffffff008445718:
// 0xfffffff008445718: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wlan_device_fffffff00844571c
_n51_wlan_device_fffffff00844571c:
// 0xfffffff00844571c: mov x0, x19
mov x0, x19
.globl _n51_wlan_device_fffffff008445720
_n51_wlan_device_fffffff008445720:
// 0xfffffff008445720: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wlan_device_fffffff008445724
_n51_wlan_device_fffffff008445724:
// 0xfffffff008445724: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wlan_device_fffffff008445728
_n51_wlan_device_fffffff008445728:
// 0xfffffff008445728: ret 
ret 
.globl _n51_wlan_device_fffffff00844572c
_n51_wlan_device_fffffff00844572c:
// 0xfffffff00844572c: stp x29, x30, [sp, #-0x10]!
stp x29, x30, [sp, #-0x10]!
.globl _n51_wlan_device_fffffff008445730
_n51_wlan_device_fffffff008445730:
// 0xfffffff008445730: mov x29, sp
mov x29, sp
.globl _n51_wlan_device_fffffff008445734
_n51_wlan_device_fffffff008445734:
// 0xfffffff008445734: adrp x0, #0xfffffff00890b000
nop
.globl _n51_wlan_device_fffffff008445738
_n51_wlan_device_fffffff008445738:
// 0xfffffff008445738: add x0, x0, #0x560
adrp x0, N51_WLAN_DEVICE_META@PAGE
add x0, x0, N51_WLAN_DEVICE_META@PAGEOFF
.globl _n51_wlan_device_fffffff00844573c
_n51_wlan_device_fffffff00844573c:
// 0xfffffff00844573c: adrp x1, #0xfffffff007309000
nop
.globl _n51_wlan_device_fffffff008445740
_n51_wlan_device_fffffff008445740:
// 0xfffffff008445740: add x1, x1, #0xf2b
adrp x1, L_wlan_string_fffffff007309f2b@PAGE
add x1, x1, L_wlan_string_fffffff007309f2b@PAGEOFF
.globl _n51_wlan_device_fffffff008445744
_n51_wlan_device_fffffff008445744:
// 0xfffffff008445744: adrp x2, #0xfffffff0088e8000
nop
.globl _n51_wlan_device_fffffff008445748
_n51_wlan_device_fffffff008445748:
// 0xfffffff008445748: add x2, x2, #0xd70
adrp x2, __ZN27AppleUSBHostCompositeDevice10gMetaClassE@GOTPAGE
ldr x2, [x2, __ZN27AppleUSBHostCompositeDevice10gMetaClassE@GOTPAGEOFF]
.globl _n51_wlan_device_fffffff00844574c
_n51_wlan_device_fffffff00844574c:
// 0xfffffff00844574c: mov w3, #0xa8
mov w3, #0xa8
.globl _n51_wlan_device_fffffff008445750
_n51_wlan_device_fffffff008445750:
// 0xfffffff008445750: bl #0xfffffff007bd8aac
bl __ZN11OSMetaClassC2EPKcPKS_j
.globl _n51_wlan_device_fffffff008445754
_n51_wlan_device_fffffff008445754:
// 0xfffffff008445754: adrp x8, #0xfffffff007537000
nop
.globl _n51_wlan_device_fffffff008445758
_n51_wlan_device_fffffff008445758:
// 0xfffffff008445758: add x8, x8, #0x9b8
adrp x8, N51_WLAN_DEVICE_META_VTABLE@PAGE
add x8, x8, N51_WLAN_DEVICE_META_VTABLE@PAGEOFF
.globl _n51_wlan_device_fffffff00844575c
_n51_wlan_device_fffffff00844575c:
// 0xfffffff00844575c: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wlan_device_fffffff008445760
_n51_wlan_device_fffffff008445760:
// 0xfffffff008445760: str x8, [x0]
str x8, [x0]
.globl _n51_wlan_device_fffffff008445764
_n51_wlan_device_fffffff008445764:
// 0xfffffff008445764: ldp x29, x30, [sp], #0x10
ldp x29, x30, [sp], #0x10
.globl _n51_wlan_device_fffffff008445768
_n51_wlan_device_fffffff008445768:
// 0xfffffff008445768: ret 
ret 
.globl _n51_wlan_device_fffffff00844576c
_n51_wlan_device_fffffff00844576c:
// 0xfffffff00844576c: adrp x0, #0xfffffff00890b000
nop
.globl _n51_wlan_device_fffffff008445770
_n51_wlan_device_fffffff008445770:
// 0xfffffff008445770: add x0, x0, #0x560
adrp x0, N51_WLAN_DEVICE_META@PAGE
add x0, x0, N51_WLAN_DEVICE_META@PAGEOFF
.globl _n51_wlan_device_fffffff008445774
_n51_wlan_device_fffffff008445774:
// 0xfffffff008445774: b #0xfffffff007bd97b4
b __ZN11OSMetaClassD2Ev
#include "NativeWiFiDeviceTables.inc"
.section __DATA,__data
.p2align 3
.globl N51_WLAN_DEVICE_META
N51_WLAN_DEVICE_META:
.space 40
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wlan_device_fffffff00844572c
.section __TEXT,__cstring,cstring_literals
L_wlan_string_fffffff00729e613:
.byte 67,111,110,102,105,103,117,114,101,68,101,118,105,99,101,0
L_wlan_string_fffffff007309ef2:
.byte 37,115,58,58,37,115,40,41,58,32,84,104,105,115,32,100,101,118,105,99,101,32,104,97,115,32,109,111,114,101,32,116,104,97,110,32,49,32,99,111,110,102,105,103,117,114,97,116,105,111,110,58,32,37,100,10,0
L_wlan_string_fffffff0071f0c9c:
.byte 83,101,116,67,111,110,102,105,103,117,114,97,116,105,111,110,0
L_wlan_string_fffffff007309eae:
.byte 37,115,58,58,37,115,40,41,58,32,87,105,70,105,32,102,97,105,108,101,100,32,116,111,32,101,110,117,109,101,114,97,116,101,32,100,117,101,32,116,111,32,60,114,100,97,114,58,47,47,112,114,111,98,108,101,109,47,57,50,55,51,55,57,52,62,10,0
L_wlan_string_fffffff007309f2b:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,72,83,73,67,68,101,118,105,99,101,0
