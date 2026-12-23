/* Apple Inc. 16H88 ioctl body. Native prefix/virtual ABI; command compatibility is external. */
#include "NativeWiFiCoreLayout.h"
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007ff9778
_n51_wifi_core_code_fffffff007ff9778:
// 0xfffffff007ff9778: sub sp, sp, #0xf0
sub sp, sp, #0xf0
.globl _n51_wifi_core_code_fffffff007ff977c
_n51_wifi_core_code_fffffff007ff977c:
// 0xfffffff007ff977c: stp x26, x25, [sp, #0xa0]
stp x26, x25, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff007ff9780
_n51_wifi_core_code_fffffff007ff9780:
// 0xfffffff007ff9780: stp x24, x23, [sp, #0xb0]
stp x24, x23, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff007ff9784
_n51_wifi_core_code_fffffff007ff9784:
// 0xfffffff007ff9784: stp x22, x21, [sp, #0xc0]
stp x22, x21, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff007ff9788
_n51_wifi_core_code_fffffff007ff9788:
// 0xfffffff007ff9788: stp x20, x19, [sp, #0xd0]
stp x20, x19, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff007ff978c
_n51_wifi_core_code_fffffff007ff978c:
// 0xfffffff007ff978c: stp x29, x30, [sp, #0xe0]
stp x29, x30, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff007ff9790
_n51_wifi_core_code_fffffff007ff9790:
// 0xfffffff007ff9790: add x29, sp, #0xe0
add x29, sp, #0xe0
.globl _n51_wifi_core_code_fffffff007ff9794
_n51_wifi_core_code_fffffff007ff9794:
// 0xfffffff007ff9794: mov x21, x4
mov x21, x4
.globl _n51_wifi_core_code_fffffff007ff9798
_n51_wifi_core_code_fffffff007ff9798:
// 0xfffffff007ff9798: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff007ff979c
_n51_wifi_core_code_fffffff007ff979c:
// 0xfffffff007ff979c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007ff97a0
_n51_wifi_core_code_fffffff007ff97a0:
// 0xfffffff007ff97a0: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ff97a4
_n51_wifi_core_code_fffffff007ff97a4:
// 0xfffffff007ff97a4: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff97a8
_n51_wifi_core_code_fffffff007ff97a8:
// 0xfffffff007ff97a8: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff97ac
_n51_wifi_core_code_fffffff007ff97ac:
// 0xfffffff007ff97ac: stur x8, [x29, #-0x48]
stur x8, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff007ff97b0
_n51_wifi_core_code_fffffff007ff97b0:
// 0xfffffff007ff97b0: cbnz x1, #0xfffffff007ff97c0
cbnz x1, _n51_wifi_core_code_fffffff007ff97c0
.globl _n51_wifi_core_code_fffffff007ff97b4
_n51_wifi_core_code_fffffff007ff97b4:
// 0xfffffff007ff97b4: cbnz x20, #0xfffffff007ff97c0
cbnz x20, _n51_wifi_core_code_fffffff007ff97c0
.globl _n51_wifi_core_code_fffffff007ff97b8
_n51_wifi_core_code_fffffff007ff97b8:
// 0xfffffff007ff97b8: mov w20, #6
mov w20, #6
.globl _n51_wifi_core_code_fffffff007ff97bc
_n51_wifi_core_code_fffffff007ff97bc:
// 0xfffffff007ff97bc: b #0xfffffff007ff981c
b _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff97c0
_n51_wifi_core_code_fffffff007ff97c0:
// 0xfffffff007ff97c0: ldp q0, q1, [x5]
ldp q0, q1, [x5]
.globl _n51_wifi_core_code_fffffff007ff97c4
_n51_wifi_core_code_fffffff007ff97c4:
// 0xfffffff007ff97c4: ldr x8, [x5, #0x20]
ldr x8, [x5, #0x20]
.globl _n51_wifi_core_code_fffffff007ff97c8
_n51_wifi_core_code_fffffff007ff97c8:
// 0xfffffff007ff97c8: str x8, [sp, #0x90]
str x8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff97cc
_n51_wifi_core_code_fffffff007ff97cc:
// 0xfffffff007ff97cc: stp q0, q1, [sp, #0x70]
stp q0, q1, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff97d0
_n51_wifi_core_code_fffffff007ff97d0:
// 0xfffffff007ff97d0: mov w8, #0x69c8
mov w8, #0x69c8
.globl _n51_wifi_core_code_fffffff007ff97d4
_n51_wifi_core_code_fffffff007ff97d4:
// 0xfffffff007ff97d4: movk w8, #0x8028, lsl #16
movk w8, #0x8028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff97d8
_n51_wifi_core_code_fffffff007ff97d8:
// 0xfffffff007ff97d8: cmp x21, x8
cmp x21, x8
.globl _n51_wifi_core_code_fffffff007ff97dc
_n51_wifi_core_code_fffffff007ff97dc:
// 0xfffffff007ff97dc: b.eq #0xfffffff007ff97f0
b.eq _n51_wifi_core_code_fffffff007ff97f0
.globl _n51_wifi_core_code_fffffff007ff97e0
_n51_wifi_core_code_fffffff007ff97e0:
// 0xfffffff007ff97e0: mov w8, #0x69c9
mov w8, #0x69c9
.globl _n51_wifi_core_code_fffffff007ff97e4
_n51_wifi_core_code_fffffff007ff97e4:
// 0xfffffff007ff97e4: movk w8, #0xc028, lsl #16
movk w8, #0xc028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff97e8
_n51_wifi_core_code_fffffff007ff97e8:
// 0xfffffff007ff97e8: cmp x21, x8
cmp x21, x8
.globl _n51_wifi_core_code_fffffff007ff97ec
_n51_wifi_core_code_fffffff007ff97ec:
// 0xfffffff007ff97ec: b.ne #0xfffffff007ff97fc
b.ne _n51_wifi_core_code_fffffff007ff97fc
.globl _n51_wifi_core_code_fffffff007ff97f0
_n51_wifi_core_code_fffffff007ff97f0:
// 0xfffffff007ff97f0: ldr w8, [sp, #0x80]
ldr w8, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007ff97f4
_n51_wifi_core_code_fffffff007ff97f4:
// 0xfffffff007ff97f4: cmn w8, #1
cmn w8, #1
.globl _n51_wifi_core_code_fffffff007ff97f8
_n51_wifi_core_code_fffffff007ff97f8:
// 0xfffffff007ff97f8: b.eq #0xfffffff007ff9854
b.eq _n51_wifi_core_code_fffffff007ff9854
.globl _n51_wifi_core_code_fffffff007ff97fc
_n51_wifi_core_code_fffffff007ff97fc:
// 0xfffffff007ff97fc: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff9800
_n51_wifi_core_code_fffffff007ff9800:
// 0xfffffff007ff9800: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff9804
_n51_wifi_core_code_fffffff007ff9804:
// 0xfffffff007ff9804: ldr x8, [x8, #0xb58]
adrp x8, _n51_wifi_core_parent_ioctl12@GOTPAGE
ldr x8, [x8, _n51_wifi_core_parent_ioctl12@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff9808
_n51_wifi_core_code_fffffff007ff9808:
// 0xfffffff007ff9808: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff980c
_n51_wifi_core_code_fffffff007ff980c:
// 0xfffffff007ff980c: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff007ff9810
_n51_wifi_core_code_fffffff007ff9810:
// 0xfffffff007ff9810: mov x4, x21
mov x4, x21
.globl _n51_wifi_core_code_fffffff007ff9814
_n51_wifi_core_code_fffffff007ff9814:
// 0xfffffff007ff9814: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9818
_n51_wifi_core_code_fffffff007ff9818:
// 0xfffffff007ff9818: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff981c
_n51_wifi_core_code_fffffff007ff981c:
// 0xfffffff007ff981c: ldur x8, [x29, #-0x48]
ldur x8, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff007ff9820
_n51_wifi_core_code_fffffff007ff9820:
// 0xfffffff007ff9820: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ff9824
_n51_wifi_core_code_fffffff007ff9824:
// 0xfffffff007ff9824: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff9828
_n51_wifi_core_code_fffffff007ff9828:
// 0xfffffff007ff9828: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007ff982c
_n51_wifi_core_code_fffffff007ff982c:
// 0xfffffff007ff982c: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff007ff9830
_n51_wifi_core_code_fffffff007ff9830:
// 0xfffffff007ff9830: b.ne #0xfffffff007ff9fd0
b.ne _n51_wifi_core_code_fffffff007ff9fd0
.globl _n51_wifi_core_code_fffffff007ff9834
_n51_wifi_core_code_fffffff007ff9834:
// 0xfffffff007ff9834: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff9838
_n51_wifi_core_code_fffffff007ff9838:
// 0xfffffff007ff9838: ldp x29, x30, [sp, #0xe0]
ldp x29, x30, [sp, #0xe0]
.globl _n51_wifi_core_code_fffffff007ff983c
_n51_wifi_core_code_fffffff007ff983c:
// 0xfffffff007ff983c: ldp x20, x19, [sp, #0xd0]
ldp x20, x19, [sp, #0xd0]
.globl _n51_wifi_core_code_fffffff007ff9840
_n51_wifi_core_code_fffffff007ff9840:
// 0xfffffff007ff9840: ldp x22, x21, [sp, #0xc0]
ldp x22, x21, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff007ff9844
_n51_wifi_core_code_fffffff007ff9844:
// 0xfffffff007ff9844: ldp x24, x23, [sp, #0xb0]
ldp x24, x23, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff007ff9848
_n51_wifi_core_code_fffffff007ff9848:
// 0xfffffff007ff9848: ldp x26, x25, [sp, #0xa0]
ldp x26, x25, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff007ff984c
_n51_wifi_core_code_fffffff007ff984c:
// 0xfffffff007ff984c: add sp, sp, #0xf0
add sp, sp, #0xf0
.globl _n51_wifi_core_code_fffffff007ff9850
_n51_wifi_core_code_fffffff007ff9850:
// 0xfffffff007ff9850: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff9854
_n51_wifi_core_code_fffffff007ff9854:
// 0xfffffff007ff9854: ldr w23, [sp, #0x84]
ldr w23, [sp, #0x84]
.globl _n51_wifi_core_code_fffffff007ff9858
_n51_wifi_core_code_fffffff007ff9858:
// 0xfffffff007ff9858: cbz w23, #0xfffffff007ff9880
cbz w23, _n51_wifi_core_code_fffffff007ff9880
.globl _n51_wifi_core_code_fffffff007ff985c
_n51_wifi_core_code_fffffff007ff985c:
// 0xfffffff007ff985c: cmp w23, #0x3f4
cmp w23, #0x3f4
.globl _n51_wifi_core_code_fffffff007ff9860
_n51_wifi_core_code_fffffff007ff9860:
// 0xfffffff007ff9860: b.eq #0xfffffff007ff9880
b.eq _n51_wifi_core_code_fffffff007ff9880
.globl _n51_wifi_core_code_fffffff007ff9864
_n51_wifi_core_code_fffffff007ff9864:
// 0xfffffff007ff9864: ldr x22, [x19, #0x1db0]
ldr x22, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9868
_n51_wifi_core_code_fffffff007ff9868:
// 0xfffffff007ff9868: ldr x8, [x22, #0x138]
ldr x8, [x22, #0x138]
.globl _n51_wifi_core_code_fffffff007ff986c
_n51_wifi_core_code_fffffff007ff986c:
// 0xfffffff007ff986c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9870
_n51_wifi_core_code_fffffff007ff9870:
// 0xfffffff007ff9870: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ff9874
_n51_wifi_core_code_fffffff007ff9874:
// 0xfffffff007ff9874: b.lt #0xfffffff007ff9880
b.lt _n51_wifi_core_code_fffffff007ff9880
.globl _n51_wifi_core_code_fffffff007ff9878
_n51_wifi_core_code_fffffff007ff9878:
// 0xfffffff007ff9878: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007ff987c
_n51_wifi_core_code_fffffff007ff987c:
// 0xfffffff007ff987c: tbnz w8, #2, #0xfffffff007ff9e10
tbnz w8, #2, _n51_wifi_core_code_fffffff007ff9e10
.globl _n51_wifi_core_code_fffffff007ff9880
_n51_wifi_core_code_fffffff007ff9880:
// 0xfffffff007ff9880: cmp w23, #0x3f1
cmp w23, #0x3f1
.globl _n51_wifi_core_code_fffffff007ff9884
_n51_wifi_core_code_fffffff007ff9884:
// 0xfffffff007ff9884: b.gt #0xfffffff007ff98e4
b.gt _n51_wifi_core_code_fffffff007ff98e4
.globl _n51_wifi_core_code_fffffff007ff9888
_n51_wifi_core_code_fffffff007ff9888:
// 0xfffffff007ff9888: cmp w23, #0x3e8
cmp w23, #0x3e8
.globl _n51_wifi_core_code_fffffff007ff988c
_n51_wifi_core_code_fffffff007ff988c:
// 0xfffffff007ff988c: b.eq #0xfffffff007ff9940
b.eq _n51_wifi_core_code_fffffff007ff9940
.globl _n51_wifi_core_code_fffffff007ff9890
_n51_wifi_core_code_fffffff007ff9890:
// 0xfffffff007ff9890: cmp w23, #0x3f1
cmp w23, #0x3f1
.globl _n51_wifi_core_code_fffffff007ff9894
_n51_wifi_core_code_fffffff007ff9894:
// 0xfffffff007ff9894: b.ne #0xfffffff007ff9af0
b.ne _n51_wifi_core_code_fffffff007ff9af0
.globl _n51_wifi_core_code_fffffff007ff9898
_n51_wifi_core_code_fffffff007ff9898:
// 0xfffffff007ff9898: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff989c
_n51_wifi_core_code_fffffff007ff989c:
// 0xfffffff007ff989c: cbz x0, #0xfffffff007ff9e08
cbz x0, _n51_wifi_core_code_fffffff007ff9e08
.globl _n51_wifi_core_code_fffffff007ff98a0
_n51_wifi_core_code_fffffff007ff98a0:
// 0xfffffff007ff98a0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff98a4
_n51_wifi_core_code_fffffff007ff98a4:
// 0xfffffff007ff98a4: ldr x8, [x8, #0x598]
ldr x8, [x8, #1440]
.globl _n51_wifi_core_code_fffffff007ff98a8
_n51_wifi_core_code_fffffff007ff98a8:
// 0xfffffff007ff98a8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff98ac
_n51_wifi_core_code_fffffff007ff98ac:
// 0xfffffff007ff98ac: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ff98b0
_n51_wifi_core_code_fffffff007ff98b0:
// 0xfffffff007ff98b0: str x0, [sp, #0x48]
str x0, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ff98b4
_n51_wifi_core_code_fffffff007ff98b4:
// 0xfffffff007ff98b4: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff98b8
_n51_wifi_core_code_fffffff007ff98b8:
// 0xfffffff007ff98b8: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff98bc
_n51_wifi_core_code_fffffff007ff98bc:
// 0xfffffff007ff98bc: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ff98c0
_n51_wifi_core_code_fffffff007ff98c0:
// 0xfffffff007ff98c0: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ff98c4
_n51_wifi_core_code_fffffff007ff98c4:
// 0xfffffff007ff98c4: b.ge #0xfffffff007ff9e94
b.ge _n51_wifi_core_code_fffffff007ff9e94
.globl _n51_wifi_core_code_fffffff007ff98c8
_n51_wifi_core_code_fffffff007ff98c8:
// 0xfffffff007ff98c8: mov w20, #0x2bc
mov w20, #0x2bc
.globl _n51_wifi_core_code_fffffff007ff98cc
_n51_wifi_core_code_fffffff007ff98cc:
// 0xfffffff007ff98cc: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff98d0
_n51_wifi_core_code_fffffff007ff98d0:
// 0xfffffff007ff98d0: ldr w8, [sp, #0x88]
ldr w8, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff007ff98d4
_n51_wifi_core_code_fffffff007ff98d4:
// 0xfffffff007ff98d4: cmp w8, #8
cmp w8, #8
.globl _n51_wifi_core_code_fffffff007ff98d8
_n51_wifi_core_code_fffffff007ff98d8:
// 0xfffffff007ff98d8: b.hs #0xfffffff007ff9a18
b.hs _n51_wifi_core_code_fffffff007ff9a18
.globl _n51_wifi_core_code_fffffff007ff98dc
_n51_wifi_core_code_fffffff007ff98dc:
// 0xfffffff007ff98dc: add w20, w20, #0x1f
add w20, w20, #0x1f
.globl _n51_wifi_core_code_fffffff007ff98e0
_n51_wifi_core_code_fffffff007ff98e0:
// 0xfffffff007ff98e0: b #0xfffffff007ff981c
b _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff98e4
_n51_wifi_core_code_fffffff007ff98e4:
// 0xfffffff007ff98e4: cmp w23, #0x3f2
cmp w23, #0x3f2
.globl _n51_wifi_core_code_fffffff007ff98e8
_n51_wifi_core_code_fffffff007ff98e8:
// 0xfffffff007ff98e8: b.eq #0xfffffff007ff995c
b.eq _n51_wifi_core_code_fffffff007ff995c
.globl _n51_wifi_core_code_fffffff007ff98ec
_n51_wifi_core_code_fffffff007ff98ec:
// 0xfffffff007ff98ec: cmp w23, #0x3f5
cmp w23, #0x3f5
.globl _n51_wifi_core_code_fffffff007ff98f0
_n51_wifi_core_code_fffffff007ff98f0:
// 0xfffffff007ff98f0: b.ne #0xfffffff007ff9af0
b.ne _n51_wifi_core_code_fffffff007ff9af0
.globl _n51_wifi_core_code_fffffff007ff98f4
_n51_wifi_core_code_fffffff007ff98f4:
// 0xfffffff007ff98f4: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff98f8
_n51_wifi_core_code_fffffff007ff98f8:
// 0xfffffff007ff98f8: cbz x0, #0xfffffff007ff9e08
cbz x0, _n51_wifi_core_code_fffffff007ff9e08
.globl _n51_wifi_core_code_fffffff007ff98fc
_n51_wifi_core_code_fffffff007ff98fc:
// 0xfffffff007ff98fc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff9900
_n51_wifi_core_code_fffffff007ff9900:
// 0xfffffff007ff9900: ldr x8, [x8, #0x588]
ldr x8, [x8, #1424]
.globl _n51_wifi_core_code_fffffff007ff9904
_n51_wifi_core_code_fffffff007ff9904:
// 0xfffffff007ff9904: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9908
_n51_wifi_core_code_fffffff007ff9908:
// 0xfffffff007ff9908: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ff990c
_n51_wifi_core_code_fffffff007ff990c:
// 0xfffffff007ff990c: str w0, [sp, #0x48]
str w0, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ff9910
_n51_wifi_core_code_fffffff007ff9910:
// 0xfffffff007ff9910: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9914
_n51_wifi_core_code_fffffff007ff9914:
// 0xfffffff007ff9914: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9918
_n51_wifi_core_code_fffffff007ff9918:
// 0xfffffff007ff9918: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ff991c
_n51_wifi_core_code_fffffff007ff991c:
// 0xfffffff007ff991c: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ff9920
_n51_wifi_core_code_fffffff007ff9920:
// 0xfffffff007ff9920: b.ge #0xfffffff007ff9ee0
b.ge _n51_wifi_core_code_fffffff007ff9ee0
.globl _n51_wifi_core_code_fffffff007ff9924
_n51_wifi_core_code_fffffff007ff9924:
// 0xfffffff007ff9924: ldr w8, [sp, #0x88]
ldr w8, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff007ff9928
_n51_wifi_core_code_fffffff007ff9928:
// 0xfffffff007ff9928: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff992c
_n51_wifi_core_code_fffffff007ff992c:
// 0xfffffff007ff992c: b.hs #0xfffffff007ff9a84
b.hs _n51_wifi_core_code_fffffff007ff9a84
.globl _n51_wifi_core_code_fffffff007ff9930
_n51_wifi_core_code_fffffff007ff9930:
// 0xfffffff007ff9930: mov w8, #0x2bc
mov w8, #0x2bc
.globl _n51_wifi_core_code_fffffff007ff9934
_n51_wifi_core_code_fffffff007ff9934:
// 0xfffffff007ff9934: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9938
_n51_wifi_core_code_fffffff007ff9938:
// 0xfffffff007ff9938: add w20, w8, #0x1f
add w20, w8, #0x1f
.globl _n51_wifi_core_code_fffffff007ff993c
_n51_wifi_core_code_fffffff007ff993c:
// 0xfffffff007ff993c: b #0xfffffff007ff981c
b _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9940
_n51_wifi_core_code_fffffff007ff9940:
// 0xfffffff007ff9940: strb wzr, [sp, #0x4c]
strb wzr, [sp, #0x4c]
.globl _n51_wifi_core_code_fffffff007ff9944
_n51_wifi_core_code_fffffff007ff9944:
// 0xfffffff007ff9944: mov w8, #0xd
mov w8, #0xd
.globl _n51_wifi_core_code_fffffff007ff9948
_n51_wifi_core_code_fffffff007ff9948:
// 0xfffffff007ff9948: str w8, [sp, #0x48]
str w8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ff994c
_n51_wifi_core_code_fffffff007ff994c:
// 0xfffffff007ff994c: add x2, sp, #0x48
add x2, sp, #0x48
.globl _n51_wifi_core_code_fffffff007ff9950
_n51_wifi_core_code_fffffff007ff9950:
// 0xfffffff007ff9950: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff9954
_n51_wifi_core_code_fffffff007ff9954:
// 0xfffffff007ff9954: bl #0xfffffff00801a320
bl _n51_wifi_core_code_fffffff00801a320
.globl _n51_wifi_core_code_fffffff007ff9958
_n51_wifi_core_code_fffffff007ff9958:
// 0xfffffff007ff9958: b #0xfffffff007ff9818
b _n51_wifi_core_code_fffffff007ff9818
.globl _n51_wifi_core_code_fffffff007ff995c
_n51_wifi_core_code_fffffff007ff995c:
// 0xfffffff007ff995c: mov w8, #0x69c9
mov w8, #0x69c9
.globl _n51_wifi_core_code_fffffff007ff9960
_n51_wifi_core_code_fffffff007ff9960:
// 0xfffffff007ff9960: movk w8, #0xc028, lsl #16
movk w8, #0xc028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9964
_n51_wifi_core_code_fffffff007ff9964:
// 0xfffffff007ff9964: cmp x21, x8
cmp x21, x8
.globl _n51_wifi_core_code_fffffff007ff9968
_n51_wifi_core_code_fffffff007ff9968:
// 0xfffffff007ff9968: b.ne #0xfffffff007ff9a0c
b.ne _n51_wifi_core_code_fffffff007ff9a0c
.globl _n51_wifi_core_code_fffffff007ff996c
_n51_wifi_core_code_fffffff007ff996c:
// 0xfffffff007ff996c: mov w25, #0
mov w25, #0
.globl _n51_wifi_core_code_fffffff007ff9970
_n51_wifi_core_code_fffffff007ff9970:
// 0xfffffff007ff9970: adrp x24, #0xfffffff0087ca000
nop
.globl _n51_wifi_core_code_fffffff007ff9974
_n51_wifi_core_code_fffffff007ff9974:
// 0xfffffff007ff9974: add x24, x24, #0x348
adrp x24, N51_WLAN_IOCTL_FLAG_NAMES@PAGE
add x24, x24, N51_WLAN_IOCTL_FLAG_NAMES@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9978
_n51_wifi_core_code_fffffff007ff9978:
// 0xfffffff007ff9978: ldr x21, [x24], #8
ldr x21, [x24], #8
.globl _n51_wifi_core_code_fffffff007ff997c
_n51_wifi_core_code_fffffff007ff997c:
// 0xfffffff007ff997c: mov w1, #0x40
mov w1, #0x40
.globl _n51_wifi_core_code_fffffff007ff9980
_n51_wifi_core_code_fffffff007ff9980:
// 0xfffffff007ff9980: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff9984
_n51_wifi_core_code_fffffff007ff9984:
// 0xfffffff007ff9984: bl #0xfffffff0075a7da0
bl _strnlen
.globl _n51_wifi_core_code_fffffff007ff9988
_n51_wifi_core_code_fffffff007ff9988:
// 0xfffffff007ff9988: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007ff998c
_n51_wifi_core_code_fffffff007ff998c:
// 0xfffffff007ff998c: strb wzr, [sp, #0x48]
strb wzr, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ff9990
_n51_wifi_core_code_fffffff007ff9990:
// 0xfffffff007ff9990: ldr x8, [sp, #0x90]
ldr x8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff9994
_n51_wifi_core_code_fffffff007ff9994:
// 0xfffffff007ff9994: add x1, x8, w25, uxtw
add x1, x8, w25, uxtw
.globl _n51_wifi_core_code_fffffff007ff9998
_n51_wifi_core_code_fffffff007ff9998:
// 0xfffffff007ff9998: and x23, x0, #0xffffffff
and x23, x0, #0xffffffff
.globl _n51_wifi_core_code_fffffff007ff999c
_n51_wifi_core_code_fffffff007ff999c:
// 0xfffffff007ff999c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff99a0
_n51_wifi_core_code_fffffff007ff99a0:
// 0xfffffff007ff99a0: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff99a4
_n51_wifi_core_code_fffffff007ff99a4:
// 0xfffffff007ff99a4: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff007ff99a8
_n51_wifi_core_code_fffffff007ff99a8:
// 0xfffffff007ff99a8: cbnz w0, #0xfffffff007ff9cc8
cbnz w0, _n51_wifi_core_code_fffffff007ff9cc8
.globl _n51_wifi_core_code_fffffff007ff99ac
_n51_wifi_core_code_fffffff007ff99ac:
// 0xfffffff007ff99ac: mov w25, w25
mov w25, w25
.globl _n51_wifi_core_code_fffffff007ff99b0
_n51_wifi_core_code_fffffff007ff99b0:
// 0xfffffff007ff99b0: ldr x8, [sp, #0x90]
ldr x8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff99b4
_n51_wifi_core_code_fffffff007ff99b4:
// 0xfffffff007ff99b4: add x9, x23, x25
add x9, x23, x25
.globl _n51_wifi_core_code_fffffff007ff99b8
_n51_wifi_core_code_fffffff007ff99b8:
// 0xfffffff007ff99b8: add x1, x9, x8
add x1, x9, x8
.globl _n51_wifi_core_code_fffffff007ff99bc
_n51_wifi_core_code_fffffff007ff99bc:
// 0xfffffff007ff99bc: add x0, sp, #0x48
add x0, sp, #0x48
.globl _n51_wifi_core_code_fffffff007ff99c0
_n51_wifi_core_code_fffffff007ff99c0:
// 0xfffffff007ff99c0: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff99c4
_n51_wifi_core_code_fffffff007ff99c4:
// 0xfffffff007ff99c4: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff007ff99c8
_n51_wifi_core_code_fffffff007ff99c8:
// 0xfffffff007ff99c8: cbnz w0, #0xfffffff007ff9d00
cbnz w0, _n51_wifi_core_code_fffffff007ff9d00
.globl _n51_wifi_core_code_fffffff007ff99cc
_n51_wifi_core_code_fffffff007ff99cc:
// 0xfffffff007ff99cc: cbz x21, #0xfffffff007ff99dc
cbz x21, _n51_wifi_core_code_fffffff007ff99dc
.globl _n51_wifi_core_code_fffffff007ff99d0
_n51_wifi_core_code_fffffff007ff99d0:
// 0xfffffff007ff99d0: ldrb w8, [x21]
ldrb w8, [x21]
.globl _n51_wifi_core_code_fffffff007ff99d4
_n51_wifi_core_code_fffffff007ff99d4:
// 0xfffffff007ff99d4: cmp w8, #0x2d
cmp w8, #0x2d
.globl _n51_wifi_core_code_fffffff007ff99d8
_n51_wifi_core_code_fffffff007ff99d8:
// 0xfffffff007ff99d8: b.eq #0xfffffff007ff9e08
b.eq _n51_wifi_core_code_fffffff007ff9e08
.globl _n51_wifi_core_code_fffffff007ff99dc
_n51_wifi_core_code_fffffff007ff99dc:
// 0xfffffff007ff99dc: ldr x21, [x24]
ldr x21, [x24]
.globl _n51_wifi_core_code_fffffff007ff99e0
_n51_wifi_core_code_fffffff007ff99e0:
// 0xfffffff007ff99e0: cbz x21, #0xfffffff007ff9e08
cbz x21, _n51_wifi_core_code_fffffff007ff9e08
.globl _n51_wifi_core_code_fffffff007ff99e4
_n51_wifi_core_code_fffffff007ff99e4:
// 0xfffffff007ff99e4: mov w20, #0
mov w20, #0
.globl _n51_wifi_core_code_fffffff007ff99e8
_n51_wifi_core_code_fffffff007ff99e8:
// 0xfffffff007ff99e8: add w8, w25, w22
add w8, w25, w22
.globl _n51_wifi_core_code_fffffff007ff99ec
_n51_wifi_core_code_fffffff007ff99ec:
// 0xfffffff007ff99ec: add w25, w8, #1
add w25, w8, #1
.globl _n51_wifi_core_code_fffffff007ff99f0
_n51_wifi_core_code_fffffff007ff99f0:
// 0xfffffff007ff99f0: ldrb w8, [x21]
ldrb w8, [x21]
.globl _n51_wifi_core_code_fffffff007ff99f4
_n51_wifi_core_code_fffffff007ff99f4:
// 0xfffffff007ff99f4: ldr w9, [sp, #0x88]
ldr w9, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff007ff99f8
_n51_wifi_core_code_fffffff007ff99f8:
// 0xfffffff007ff99f8: add x24, x24, #8
add x24, x24, #8
.globl _n51_wifi_core_code_fffffff007ff99fc
_n51_wifi_core_code_fffffff007ff99fc:
// 0xfffffff007ff99fc: cmp w8, #0
cmp w8, #0
.globl _n51_wifi_core_code_fffffff007ff9a00
_n51_wifi_core_code_fffffff007ff9a00:
// 0xfffffff007ff9a00: ccmp w25, w9, #2, ne
ccmp w25, w9, #2, ne
.globl _n51_wifi_core_code_fffffff007ff9a04
_n51_wifi_core_code_fffffff007ff9a04:
// 0xfffffff007ff9a04: b.lo #0xfffffff007ff997c
b.lo _n51_wifi_core_code_fffffff007ff997c
.globl _n51_wifi_core_code_fffffff007ff9a08
_n51_wifi_core_code_fffffff007ff9a08:
// 0xfffffff007ff9a08: b #0xfffffff007ff981c
b _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9a0c
_n51_wifi_core_code_fffffff007ff9a0c:
// 0xfffffff007ff9a0c: mov w20, #0x2bc
mov w20, #0x2bc
.globl _n51_wifi_core_code_fffffff007ff9a10
_n51_wifi_core_code_fffffff007ff9a10:
// 0xfffffff007ff9a10: movk w20, #0xe000, lsl #16
movk w20, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9a14
_n51_wifi_core_code_fffffff007ff9a14:
// 0xfffffff007ff9a14: b #0xfffffff007ff981c
b _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9a18
_n51_wifi_core_code_fffffff007ff9a18:
// 0xfffffff007ff9a18: mov w8, #0x69c8
mov w8, #0x69c8
.globl _n51_wifi_core_code_fffffff007ff9a1c
_n51_wifi_core_code_fffffff007ff9a1c:
// 0xfffffff007ff9a1c: movk w8, #0x8028, lsl #16
movk w8, #0x8028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9a20
_n51_wifi_core_code_fffffff007ff9a20:
// 0xfffffff007ff9a20: cmp x21, x8
cmp x21, x8
.globl _n51_wifi_core_code_fffffff007ff9a24
_n51_wifi_core_code_fffffff007ff9a24:
// 0xfffffff007ff9a24: b.eq #0xfffffff007ff9d38
b.eq _n51_wifi_core_code_fffffff007ff9d38
.globl _n51_wifi_core_code_fffffff007ff9a28
_n51_wifi_core_code_fffffff007ff9a28:
// 0xfffffff007ff9a28: mov w8, #0x69c9
mov w8, #0x69c9
.globl _n51_wifi_core_code_fffffff007ff9a2c
_n51_wifi_core_code_fffffff007ff9a2c:
// 0xfffffff007ff9a2c: movk w8, #0xc028, lsl #16
movk w8, #0xc028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9a30
_n51_wifi_core_code_fffffff007ff9a30:
// 0xfffffff007ff9a30: cmp x21, x8
cmp x21, x8
.globl _n51_wifi_core_code_fffffff007ff9a34
_n51_wifi_core_code_fffffff007ff9a34:
// 0xfffffff007ff9a34: b.ne #0xfffffff007ff981c
b.ne _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9a38
_n51_wifi_core_code_fffffff007ff9a38:
// 0xfffffff007ff9a38: ldr x1, [sp, #0x90]
ldr x1, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff9a3c
_n51_wifi_core_code_fffffff007ff9a3c:
// 0xfffffff007ff9a3c: add x0, sp, #0x48
add x0, sp, #0x48
.globl _n51_wifi_core_code_fffffff007ff9a40
_n51_wifi_core_code_fffffff007ff9a40:
// 0xfffffff007ff9a40: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff007ff9a44
_n51_wifi_core_code_fffffff007ff9a44:
// 0xfffffff007ff9a44: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff007ff9a48
_n51_wifi_core_code_fffffff007ff9a48:
// 0xfffffff007ff9a48: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff9a4c
_n51_wifi_core_code_fffffff007ff9a4c:
// 0xfffffff007ff9a4c: cbz w0, #0xfffffff007ff981c
cbz w0, _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9a50
_n51_wifi_core_code_fffffff007ff9a50:
// 0xfffffff007ff9a50: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9a54
_n51_wifi_core_code_fffffff007ff9a54:
// 0xfffffff007ff9a54: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9a58
_n51_wifi_core_code_fffffff007ff9a58:
// 0xfffffff007ff9a58: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9a5c
_n51_wifi_core_code_fffffff007ff9a5c:
// 0xfffffff007ff9a5c: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff9a60
_n51_wifi_core_code_fffffff007ff9a60:
// 0xfffffff007ff9a60: b.lt #0xfffffff007ff981c
b.lt _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9a64
_n51_wifi_core_code_fffffff007ff9a64:
// 0xfffffff007ff9a64: mov w8, #0x29f7
mov w8, #0x29f7
.globl _n51_wifi_core_code_fffffff007ff9a68
_n51_wifi_core_code_fffffff007ff9a68:
// 0xfffffff007ff9a68: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9a6c
_n51_wifi_core_code_fffffff007ff9a6c:
// 0xfffffff007ff9a6c: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9a70
_n51_wifi_core_code_fffffff007ff9a70:
// 0xfffffff007ff9a70: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff9a74
_n51_wifi_core_code_fffffff007ff9a74:
// 0xfffffff007ff9a74: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff9a78
_n51_wifi_core_code_fffffff007ff9a78:
// 0xfffffff007ff9a78: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9a7c
_n51_wifi_core_code_fffffff007ff9a7c:
// 0xfffffff007ff9a7c: add x1, x1, #0x4b5
adrp x1, L_n51_ioctl_string_fffffff0072454b5@PAGE
add x1, x1, L_n51_ioctl_string_fffffff0072454b5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9a80
_n51_wifi_core_code_fffffff007ff9a80:
// 0xfffffff007ff9a80: b #0xfffffff007ff9dcc
b _n51_wifi_core_code_fffffff007ff9dcc
.globl _n51_wifi_core_code_fffffff007ff9a84
_n51_wifi_core_code_fffffff007ff9a84:
// 0xfffffff007ff9a84: mov w8, #0x69c8
mov w8, #0x69c8
.globl _n51_wifi_core_code_fffffff007ff9a88
_n51_wifi_core_code_fffffff007ff9a88:
// 0xfffffff007ff9a88: movk w8, #0x8028, lsl #16
movk w8, #0x8028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9a8c
_n51_wifi_core_code_fffffff007ff9a8c:
// 0xfffffff007ff9a8c: cmp x21, x8
cmp x21, x8
.globl _n51_wifi_core_code_fffffff007ff9a90
_n51_wifi_core_code_fffffff007ff9a90:
// 0xfffffff007ff9a90: b.eq #0xfffffff007ff9d84
b.eq _n51_wifi_core_code_fffffff007ff9d84
.globl _n51_wifi_core_code_fffffff007ff9a94
_n51_wifi_core_code_fffffff007ff9a94:
// 0xfffffff007ff9a94: mov w8, #0x69c9
mov w8, #0x69c9
.globl _n51_wifi_core_code_fffffff007ff9a98
_n51_wifi_core_code_fffffff007ff9a98:
// 0xfffffff007ff9a98: movk w8, #0xc028, lsl #16
movk w8, #0xc028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9a9c
_n51_wifi_core_code_fffffff007ff9a9c:
// 0xfffffff007ff9a9c: cmp x21, x8
cmp x21, x8
.globl _n51_wifi_core_code_fffffff007ff9aa0
_n51_wifi_core_code_fffffff007ff9aa0:
// 0xfffffff007ff9aa0: b.ne #0xfffffff007ff9af0
b.ne _n51_wifi_core_code_fffffff007ff9af0
.globl _n51_wifi_core_code_fffffff007ff9aa4
_n51_wifi_core_code_fffffff007ff9aa4:
// 0xfffffff007ff9aa4: ldr x1, [sp, #0x90]
ldr x1, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff9aa8
_n51_wifi_core_code_fffffff007ff9aa8:
// 0xfffffff007ff9aa8: add x0, sp, #0x48
add x0, sp, #0x48
.globl _n51_wifi_core_code_fffffff007ff9aac
_n51_wifi_core_code_fffffff007ff9aac:
// 0xfffffff007ff9aac: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff9ab0
_n51_wifi_core_code_fffffff007ff9ab0:
// 0xfffffff007ff9ab0: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff007ff9ab4
_n51_wifi_core_code_fffffff007ff9ab4:
// 0xfffffff007ff9ab4: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff9ab8
_n51_wifi_core_code_fffffff007ff9ab8:
// 0xfffffff007ff9ab8: cbz w0, #0xfffffff007ff981c
cbz w0, _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9abc
_n51_wifi_core_code_fffffff007ff9abc:
// 0xfffffff007ff9abc: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9ac0
_n51_wifi_core_code_fffffff007ff9ac0:
// 0xfffffff007ff9ac0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9ac4
_n51_wifi_core_code_fffffff007ff9ac4:
// 0xfffffff007ff9ac4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9ac8
_n51_wifi_core_code_fffffff007ff9ac8:
// 0xfffffff007ff9ac8: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff9acc
_n51_wifi_core_code_fffffff007ff9acc:
// 0xfffffff007ff9acc: b.lt #0xfffffff007ff981c
b.lt _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9ad0
_n51_wifi_core_code_fffffff007ff9ad0:
// 0xfffffff007ff9ad0: mov w8, #0x2a14
mov w8, #0x2a14
.globl _n51_wifi_core_code_fffffff007ff9ad4
_n51_wifi_core_code_fffffff007ff9ad4:
// 0xfffffff007ff9ad4: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9ad8
_n51_wifi_core_code_fffffff007ff9ad8:
// 0xfffffff007ff9ad8: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9adc
_n51_wifi_core_code_fffffff007ff9adc:
// 0xfffffff007ff9adc: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff9ae0
_n51_wifi_core_code_fffffff007ff9ae0:
// 0xfffffff007ff9ae0: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff9ae4
_n51_wifi_core_code_fffffff007ff9ae4:
// 0xfffffff007ff9ae4: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9ae8
_n51_wifi_core_code_fffffff007ff9ae8:
// 0xfffffff007ff9ae8: add x1, x1, #0x551
adrp x1, L_n51_ioctl_string_fffffff007245551@PAGE
add x1, x1, L_n51_ioctl_string_fffffff007245551@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9aec
_n51_wifi_core_code_fffffff007ff9aec:
// 0xfffffff007ff9aec: b #0xfffffff007ff9dcc
b _n51_wifi_core_code_fffffff007ff9dcc
.globl _n51_wifi_core_code_fffffff007ff9af0
_n51_wifi_core_code_fffffff007ff9af0:
// 0xfffffff007ff9af0: cbz x20, #0xfffffff007ff9afc
cbz x20, _n51_wifi_core_code_fffffff007ff9afc
.globl _n51_wifi_core_code_fffffff007ff9af4
_n51_wifi_core_code_fffffff007ff9af4:
// 0xfffffff007ff9af4: ldr w23, [x20, #0xe0]
ldr w23, [x20, #N51_WLAN_VIRTUAL_ID]
.globl _n51_wifi_core_code_fffffff007ff9af8
_n51_wifi_core_code_fffffff007ff9af8:
// 0xfffffff007ff9af8: b #0xfffffff007ff9b00
b _n51_wifi_core_code_fffffff007ff9b00
.globl _n51_wifi_core_code_fffffff007ff9afc
_n51_wifi_core_code_fffffff007ff9afc:
// 0xfffffff007ff9afc: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007ff9b00
_n51_wifi_core_code_fffffff007ff9b00:
// 0xfffffff007ff9b00: ldr w20, [sp, #0x88]
ldr w20, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff007ff9b04
_n51_wifi_core_code_fffffff007ff9b04:
// 0xfffffff007ff9b04: ldr x8, [x19, #0xa28]
ldr x8, [x19, #2632]
.globl _n51_wifi_core_code_fffffff007ff9b08
_n51_wifi_core_code_fffffff007ff9b08:
// 0xfffffff007ff9b08: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff007ff9b0c
_n51_wifi_core_code_fffffff007ff9b0c:
// 0xfffffff007ff9b0c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff9b10
_n51_wifi_core_code_fffffff007ff9b10:
// 0xfffffff007ff9b10: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff007ff9b14
_n51_wifi_core_code_fffffff007ff9b14:
// 0xfffffff007ff9b14: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9b18
_n51_wifi_core_code_fffffff007ff9b18:
// 0xfffffff007ff9b18: sub x21, x0, #0x10
sub x21, x0, #0x10
.globl _n51_wifi_core_code_fffffff007ff9b1c
_n51_wifi_core_code_fffffff007ff9b1c:
// 0xfffffff007ff9b1c: ldr x8, [x19, #0xa28]
ldr x8, [x19, #2632]
.globl _n51_wifi_core_code_fffffff007ff9b20
_n51_wifi_core_code_fffffff007ff9b20:
// 0xfffffff007ff9b20: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff007ff9b24
_n51_wifi_core_code_fffffff007ff9b24:
// 0xfffffff007ff9b24: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff9b28
_n51_wifi_core_code_fffffff007ff9b28:
// 0xfffffff007ff9b28: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff007ff9b2c
_n51_wifi_core_code_fffffff007ff9b2c:
// 0xfffffff007ff9b2c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9b30
_n51_wifi_core_code_fffffff007ff9b30:
// 0xfffffff007ff9b30: sub x9, x0, #0x10
sub x9, x0, #0x10
.globl _n51_wifi_core_code_fffffff007ff9b34
_n51_wifi_core_code_fffffff007ff9b34:
// 0xfffffff007ff9b34: ldr x8, [x19, #0xa28]
ldr x8, [x19, #2632]
.globl _n51_wifi_core_code_fffffff007ff9b38
_n51_wifi_core_code_fffffff007ff9b38:
// 0xfffffff007ff9b38: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff007ff9b3c
_n51_wifi_core_code_fffffff007ff9b3c:
// 0xfffffff007ff9b3c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff9b40
_n51_wifi_core_code_fffffff007ff9b40:
// 0xfffffff007ff9b40: cmp x21, x9
cmp x21, x9
.globl _n51_wifi_core_code_fffffff007ff9b44
_n51_wifi_core_code_fffffff007ff9b44:
// 0xfffffff007ff9b44: b.ls #0xfffffff007ff9b50
b.ls _n51_wifi_core_code_fffffff007ff9b50
.globl _n51_wifi_core_code_fffffff007ff9b48
_n51_wifi_core_code_fffffff007ff9b48:
// 0xfffffff007ff9b48: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff007ff9b4c
_n51_wifi_core_code_fffffff007ff9b4c:
// 0xfffffff007ff9b4c: b #0xfffffff007ff9b54
b _n51_wifi_core_code_fffffff007ff9b54
.globl _n51_wifi_core_code_fffffff007ff9b50
_n51_wifi_core_code_fffffff007ff9b50:
// 0xfffffff007ff9b50: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff007ff9b54
_n51_wifi_core_code_fffffff007ff9b54:
// 0xfffffff007ff9b54: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9b58
_n51_wifi_core_code_fffffff007ff9b58:
// 0xfffffff007ff9b58: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff007ff9b5c
_n51_wifi_core_code_fffffff007ff9b5c:
// 0xfffffff007ff9b5c: cmp x8, x20
cmp x8, x20
.globl _n51_wifi_core_code_fffffff007ff9b60
_n51_wifi_core_code_fffffff007ff9b60:
// 0xfffffff007ff9b60: b.ls #0xfffffff007ff9b6c
b.ls _n51_wifi_core_code_fffffff007ff9b6c
.globl _n51_wifi_core_code_fffffff007ff9b64
_n51_wifi_core_code_fffffff007ff9b64:
// 0xfffffff007ff9b64: ldr w21, [sp, #0x88]
ldr w21, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff007ff9b68
_n51_wifi_core_code_fffffff007ff9b68:
// 0xfffffff007ff9b68: b #0xfffffff007ff9bc4
b _n51_wifi_core_code_fffffff007ff9bc4
.globl _n51_wifi_core_code_fffffff007ff9b6c
_n51_wifi_core_code_fffffff007ff9b6c:
// 0xfffffff007ff9b6c: ldr x8, [x19, #0xa28]
ldr x8, [x19, #2632]
.globl _n51_wifi_core_code_fffffff007ff9b70
_n51_wifi_core_code_fffffff007ff9b70:
// 0xfffffff007ff9b70: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff007ff9b74
_n51_wifi_core_code_fffffff007ff9b74:
// 0xfffffff007ff9b74: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff9b78
_n51_wifi_core_code_fffffff007ff9b78:
// 0xfffffff007ff9b78: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff007ff9b7c
_n51_wifi_core_code_fffffff007ff9b7c:
// 0xfffffff007ff9b7c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9b80
_n51_wifi_core_code_fffffff007ff9b80:
// 0xfffffff007ff9b80: sub x20, x0, #0x10
sub x20, x0, #0x10
.globl _n51_wifi_core_code_fffffff007ff9b84
_n51_wifi_core_code_fffffff007ff9b84:
// 0xfffffff007ff9b84: ldr x8, [x19, #0xa28]
ldr x8, [x19, #2632]
.globl _n51_wifi_core_code_fffffff007ff9b88
_n51_wifi_core_code_fffffff007ff9b88:
// 0xfffffff007ff9b88: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff007ff9b8c
_n51_wifi_core_code_fffffff007ff9b8c:
// 0xfffffff007ff9b8c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff9b90
_n51_wifi_core_code_fffffff007ff9b90:
// 0xfffffff007ff9b90: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff007ff9b94
_n51_wifi_core_code_fffffff007ff9b94:
// 0xfffffff007ff9b94: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9b98
_n51_wifi_core_code_fffffff007ff9b98:
// 0xfffffff007ff9b98: sub x9, x0, #0x10
sub x9, x0, #0x10
.globl _n51_wifi_core_code_fffffff007ff9b9c
_n51_wifi_core_code_fffffff007ff9b9c:
// 0xfffffff007ff9b9c: ldr x8, [x19, #0xa28]
ldr x8, [x19, #2632]
.globl _n51_wifi_core_code_fffffff007ff9ba0
_n51_wifi_core_code_fffffff007ff9ba0:
// 0xfffffff007ff9ba0: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff007ff9ba4
_n51_wifi_core_code_fffffff007ff9ba4:
// 0xfffffff007ff9ba4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff9ba8
_n51_wifi_core_code_fffffff007ff9ba8:
// 0xfffffff007ff9ba8: cmp x20, x9
cmp x20, x9
.globl _n51_wifi_core_code_fffffff007ff9bac
_n51_wifi_core_code_fffffff007ff9bac:
// 0xfffffff007ff9bac: b.ls #0xfffffff007ff9bb8
b.ls _n51_wifi_core_code_fffffff007ff9bb8
.globl _n51_wifi_core_code_fffffff007ff9bb0
_n51_wifi_core_code_fffffff007ff9bb0:
// 0xfffffff007ff9bb0: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff007ff9bb4
_n51_wifi_core_code_fffffff007ff9bb4:
// 0xfffffff007ff9bb4: b #0xfffffff007ff9bbc
b _n51_wifi_core_code_fffffff007ff9bbc
.globl _n51_wifi_core_code_fffffff007ff9bb8
_n51_wifi_core_code_fffffff007ff9bb8:
// 0xfffffff007ff9bb8: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff007ff9bbc
_n51_wifi_core_code_fffffff007ff9bbc:
// 0xfffffff007ff9bbc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9bc0
_n51_wifi_core_code_fffffff007ff9bc0:
// 0xfffffff007ff9bc0: sub x21, x0, #0x10
sub x21, x0, #0x10
.globl _n51_wifi_core_code_fffffff007ff9bc4
_n51_wifi_core_code_fffffff007ff9bc4:
// 0xfffffff007ff9bc4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff9bc8
_n51_wifi_core_code_fffffff007ff9bc8:
// 0xfffffff007ff9bc8: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff007ff9bcc
_n51_wifi_core_code_fffffff007ff9bcc:
// 0xfffffff007ff9bcc: cbz x0, #0xfffffff007ff9c24
cbz x0, _n51_wifi_core_code_fffffff007ff9c24
.globl _n51_wifi_core_code_fffffff007ff9bd0
_n51_wifi_core_code_fffffff007ff9bd0:
// 0xfffffff007ff9bd0: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007ff9bd4
_n51_wifi_core_code_fffffff007ff9bd4:
// 0xfffffff007ff9bd4: ldr x0, [sp, #0x90]
ldr x0, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff9bd8
_n51_wifi_core_code_fffffff007ff9bd8:
// 0xfffffff007ff9bd8: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff007ff9bdc
_n51_wifi_core_code_fffffff007ff9bdc:
// 0xfffffff007ff9bdc: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff007ff9be0
_n51_wifi_core_code_fffffff007ff9be0:
// 0xfffffff007ff9be0: bl #0xfffffff007749df4
bl _copyin
.globl _n51_wifi_core_code_fffffff007ff9be4
_n51_wifi_core_code_fffffff007ff9be4:
// 0xfffffff007ff9be4: cbz w0, #0xfffffff007ff9c2c
cbz w0, _n51_wifi_core_code_fffffff007ff9c2c
.globl _n51_wifi_core_code_fffffff007ff9be8
_n51_wifi_core_code_fffffff007ff9be8:
// 0xfffffff007ff9be8: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff9bec
_n51_wifi_core_code_fffffff007ff9bec:
// 0xfffffff007ff9bec: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9bf0
_n51_wifi_core_code_fffffff007ff9bf0:
// 0xfffffff007ff9bf0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9bf4
_n51_wifi_core_code_fffffff007ff9bf4:
// 0xfffffff007ff9bf4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9bf8
_n51_wifi_core_code_fffffff007ff9bf8:
// 0xfffffff007ff9bf8: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff9bfc
_n51_wifi_core_code_fffffff007ff9bfc:
// 0xfffffff007ff9bfc: b.lt #0xfffffff007ff9cb8
b.lt _n51_wifi_core_code_fffffff007ff9cb8
.globl _n51_wifi_core_code_fffffff007ff9c00
_n51_wifi_core_code_fffffff007ff9c00:
// 0xfffffff007ff9c00: mov w8, #0x2a52
mov w8, #0x2a52
.globl _n51_wifi_core_code_fffffff007ff9c04
_n51_wifi_core_code_fffffff007ff9c04:
// 0xfffffff007ff9c04: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9c08
_n51_wifi_core_code_fffffff007ff9c08:
// 0xfffffff007ff9c08: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9c0c
_n51_wifi_core_code_fffffff007ff9c0c:
// 0xfffffff007ff9c0c: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff9c10
_n51_wifi_core_code_fffffff007ff9c10:
// 0xfffffff007ff9c10: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff9c14
_n51_wifi_core_code_fffffff007ff9c14:
// 0xfffffff007ff9c14: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9c18
_n51_wifi_core_code_fffffff007ff9c18:
// 0xfffffff007ff9c18: add x1, x1, #0x60b
adrp x1, L_n51_ioctl_string_fffffff00724560b@PAGE
add x1, x1, L_n51_ioctl_string_fffffff00724560b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9c1c
_n51_wifi_core_code_fffffff007ff9c1c:
// 0xfffffff007ff9c1c: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ff9c20
_n51_wifi_core_code_fffffff007ff9c20:
// 0xfffffff007ff9c20: b #0xfffffff007ff9cb8
b _n51_wifi_core_code_fffffff007ff9cb8
.globl _n51_wifi_core_code_fffffff007ff9c24
_n51_wifi_core_code_fffffff007ff9c24:
// 0xfffffff007ff9c24: mov w20, #0xc
mov w20, #0xc
.globl _n51_wifi_core_code_fffffff007ff9c28
_n51_wifi_core_code_fffffff007ff9c28:
// 0xfffffff007ff9c28: b #0xfffffff007ff981c
b _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9c2c
_n51_wifi_core_code_fffffff007ff9c2c:
// 0xfffffff007ff9c2c: ldr w1, [sp, #0x84]
ldr w1, [sp, #0x84]
.globl _n51_wifi_core_code_fffffff007ff9c30
_n51_wifi_core_code_fffffff007ff9c30:
// 0xfffffff007ff9c30: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff9c34
_n51_wifi_core_code_fffffff007ff9c34:
// 0xfffffff007ff9c34: mov x4, x21
mov x4, x21
.globl _n51_wifi_core_code_fffffff007ff9c38
_n51_wifi_core_code_fffffff007ff9c38:
// 0xfffffff007ff9c38: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff9c3c
_n51_wifi_core_code_fffffff007ff9c3c:
// 0xfffffff007ff9c3c: mov x3, x22
mov x3, x22
.globl _n51_wifi_core_code_fffffff007ff9c40
_n51_wifi_core_code_fffffff007ff9c40:
// 0xfffffff007ff9c40: bl #0xfffffff00801a650
bl _n51_wifi_core_code_fffffff00801a650
.globl _n51_wifi_core_code_fffffff007ff9c44
_n51_wifi_core_code_fffffff007ff9c44:
// 0xfffffff007ff9c44: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff9c48
_n51_wifi_core_code_fffffff007ff9c48:
// 0xfffffff007ff9c48: cbz w0, #0xfffffff007ff9c68
cbz w0, _n51_wifi_core_code_fffffff007ff9c68
.globl _n51_wifi_core_code_fffffff007ff9c4c
_n51_wifi_core_code_fffffff007ff9c4c:
// 0xfffffff007ff9c4c: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9c50
_n51_wifi_core_code_fffffff007ff9c50:
// 0xfffffff007ff9c50: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9c54
_n51_wifi_core_code_fffffff007ff9c54:
// 0xfffffff007ff9c54: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9c58
_n51_wifi_core_code_fffffff007ff9c58:
// 0xfffffff007ff9c58: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ff9c5c
_n51_wifi_core_code_fffffff007ff9c5c:
// 0xfffffff007ff9c5c: b.lt #0xfffffff007ff9c68
b.lt _n51_wifi_core_code_fffffff007ff9c68
.globl _n51_wifi_core_code_fffffff007ff9c60
_n51_wifi_core_code_fffffff007ff9c60:
// 0xfffffff007ff9c60: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007ff9c64
_n51_wifi_core_code_fffffff007ff9c64:
// 0xfffffff007ff9c64: tbnz w8, #2, #0xfffffff007ff9f84
tbnz w8, #2, _n51_wifi_core_code_fffffff007ff9f84
.globl _n51_wifi_core_code_fffffff007ff9c68
_n51_wifi_core_code_fffffff007ff9c68:
// 0xfffffff007ff9c68: ldr x1, [sp, #0x90]
ldr x1, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff9c6c
_n51_wifi_core_code_fffffff007ff9c6c:
// 0xfffffff007ff9c6c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff9c70
_n51_wifi_core_code_fffffff007ff9c70:
// 0xfffffff007ff9c70: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff007ff9c74
_n51_wifi_core_code_fffffff007ff9c74:
// 0xfffffff007ff9c74: bl #0xfffffff00774a49c
bl _copyout
.globl _n51_wifi_core_code_fffffff007ff9c78
_n51_wifi_core_code_fffffff007ff9c78:
// 0xfffffff007ff9c78: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff9c7c
_n51_wifi_core_code_fffffff007ff9c7c:
// 0xfffffff007ff9c7c: cbz w0, #0xfffffff007ff9c94
cbz w0, _n51_wifi_core_code_fffffff007ff9c94
.globl _n51_wifi_core_code_fffffff007ff9c80
_n51_wifi_core_code_fffffff007ff9c80:
// 0xfffffff007ff9c80: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9c84
_n51_wifi_core_code_fffffff007ff9c84:
// 0xfffffff007ff9c84: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9c88
_n51_wifi_core_code_fffffff007ff9c88:
// 0xfffffff007ff9c88: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9c8c
_n51_wifi_core_code_fffffff007ff9c8c:
// 0xfffffff007ff9c8c: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff9c90
_n51_wifi_core_code_fffffff007ff9c90:
// 0xfffffff007ff9c90: b.ge #0xfffffff007ff9f30
b.ge _n51_wifi_core_code_fffffff007ff9f30
.globl _n51_wifi_core_code_fffffff007ff9c94
_n51_wifi_core_code_fffffff007ff9c94:
// 0xfffffff007ff9c94: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9c98
_n51_wifi_core_code_fffffff007ff9c98:
// 0xfffffff007ff9c98: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9c9c
_n51_wifi_core_code_fffffff007ff9c9c:
// 0xfffffff007ff9c9c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9ca0
_n51_wifi_core_code_fffffff007ff9ca0:
// 0xfffffff007ff9ca0: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ff9ca4
_n51_wifi_core_code_fffffff007ff9ca4:
// 0xfffffff007ff9ca4: b.lt #0xfffffff007ff9cb0
b.lt _n51_wifi_core_code_fffffff007ff9cb0
.globl _n51_wifi_core_code_fffffff007ff9ca8
_n51_wifi_core_code_fffffff007ff9ca8:
// 0xfffffff007ff9ca8: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007ff9cac
_n51_wifi_core_code_fffffff007ff9cac:
// 0xfffffff007ff9cac: tbnz w8, #2, #0xfffffff007ff9f54
tbnz w8, #2, _n51_wifi_core_code_fffffff007ff9f54
.globl _n51_wifi_core_code_fffffff007ff9cb0
_n51_wifi_core_code_fffffff007ff9cb0:
// 0xfffffff007ff9cb0: cmp w20, #0
cmp w20, #0
.globl _n51_wifi_core_code_fffffff007ff9cb4
_n51_wifi_core_code_fffffff007ff9cb4:
// 0xfffffff007ff9cb4: csel w20, w20, w23, ne
csel w20, w20, w23, ne
.globl _n51_wifi_core_code_fffffff007ff9cb8
_n51_wifi_core_code_fffffff007ff9cb8:
// 0xfffffff007ff9cb8: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff9cbc
_n51_wifi_core_code_fffffff007ff9cbc:
// 0xfffffff007ff9cbc: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff9cc0
_n51_wifi_core_code_fffffff007ff9cc0:
// 0xfffffff007ff9cc0: bl #0xfffffff007c22794
bl _IOFree
.globl _n51_wifi_core_code_fffffff007ff9cc4
_n51_wifi_core_code_fffffff007ff9cc4:
// 0xfffffff007ff9cc4: b #0xfffffff007ff981c
b _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9cc8
_n51_wifi_core_code_fffffff007ff9cc8:
// 0xfffffff007ff9cc8: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff9ccc
_n51_wifi_core_code_fffffff007ff9ccc:
// 0xfffffff007ff9ccc: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9cd0
_n51_wifi_core_code_fffffff007ff9cd0:
// 0xfffffff007ff9cd0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9cd4
_n51_wifi_core_code_fffffff007ff9cd4:
// 0xfffffff007ff9cd4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9cd8
_n51_wifi_core_code_fffffff007ff9cd8:
// 0xfffffff007ff9cd8: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff9cdc
_n51_wifi_core_code_fffffff007ff9cdc:
// 0xfffffff007ff9cdc: b.lt #0xfffffff007ff981c
b.lt _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9ce0
_n51_wifi_core_code_fffffff007ff9ce0:
// 0xfffffff007ff9ce0: mov w8, #0x2a2e
mov w8, #0x2a2e
.globl _n51_wifi_core_code_fffffff007ff9ce4
_n51_wifi_core_code_fffffff007ff9ce4:
// 0xfffffff007ff9ce4: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9ce8
_n51_wifi_core_code_fffffff007ff9ce8:
// 0xfffffff007ff9ce8: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9cec
_n51_wifi_core_code_fffffff007ff9cec:
// 0xfffffff007ff9cec: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff9cf0
_n51_wifi_core_code_fffffff007ff9cf0:
// 0xfffffff007ff9cf0: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff9cf4
_n51_wifi_core_code_fffffff007ff9cf4:
// 0xfffffff007ff9cf4: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9cf8
_n51_wifi_core_code_fffffff007ff9cf8:
// 0xfffffff007ff9cf8: add x1, x1, #0x5a2
adrp x1, L_n51_ioctl_string_fffffff0072455a2@PAGE
add x1, x1, L_n51_ioctl_string_fffffff0072455a2@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9cfc
_n51_wifi_core_code_fffffff007ff9cfc:
// 0xfffffff007ff9cfc: b #0xfffffff007ff9dcc
b _n51_wifi_core_code_fffffff007ff9dcc
.globl _n51_wifi_core_code_fffffff007ff9d00
_n51_wifi_core_code_fffffff007ff9d00:
// 0xfffffff007ff9d00: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff9d04
_n51_wifi_core_code_fffffff007ff9d04:
// 0xfffffff007ff9d04: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9d08
_n51_wifi_core_code_fffffff007ff9d08:
// 0xfffffff007ff9d08: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9d0c
_n51_wifi_core_code_fffffff007ff9d0c:
// 0xfffffff007ff9d0c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9d10
_n51_wifi_core_code_fffffff007ff9d10:
// 0xfffffff007ff9d10: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff9d14
_n51_wifi_core_code_fffffff007ff9d14:
// 0xfffffff007ff9d14: b.lt #0xfffffff007ff981c
b.lt _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9d18
_n51_wifi_core_code_fffffff007ff9d18:
// 0xfffffff007ff9d18: mov w8, #0x2a33
mov w8, #0x2a33
.globl _n51_wifi_core_code_fffffff007ff9d1c
_n51_wifi_core_code_fffffff007ff9d1c:
// 0xfffffff007ff9d1c: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9d20
_n51_wifi_core_code_fffffff007ff9d20:
// 0xfffffff007ff9d20: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9d24
_n51_wifi_core_code_fffffff007ff9d24:
// 0xfffffff007ff9d24: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff9d28
_n51_wifi_core_code_fffffff007ff9d28:
// 0xfffffff007ff9d28: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff9d2c
_n51_wifi_core_code_fffffff007ff9d2c:
// 0xfffffff007ff9d2c: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9d30
_n51_wifi_core_code_fffffff007ff9d30:
// 0xfffffff007ff9d30: add x1, x1, #0x5d1
adrp x1, L_n51_ioctl_string_fffffff0072455d1@PAGE
add x1, x1, L_n51_ioctl_string_fffffff0072455d1@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9d34
_n51_wifi_core_code_fffffff007ff9d34:
// 0xfffffff007ff9d34: b #0xfffffff007ff9dcc
b _n51_wifi_core_code_fffffff007ff9dcc
.globl _n51_wifi_core_code_fffffff007ff9d38
_n51_wifi_core_code_fffffff007ff9d38:
// 0xfffffff007ff9d38: ldr x0, [sp, #0x90]
ldr x0, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff9d3c
_n51_wifi_core_code_fffffff007ff9d3c:
// 0xfffffff007ff9d3c: add x1, sp, #0x48
add x1, sp, #0x48
.globl _n51_wifi_core_code_fffffff007ff9d40
_n51_wifi_core_code_fffffff007ff9d40:
// 0xfffffff007ff9d40: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff007ff9d44
_n51_wifi_core_code_fffffff007ff9d44:
// 0xfffffff007ff9d44: bl #0xfffffff007749df4
bl _copyin
.globl _n51_wifi_core_code_fffffff007ff9d48
_n51_wifi_core_code_fffffff007ff9d48:
// 0xfffffff007ff9d48: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff9d4c
_n51_wifi_core_code_fffffff007ff9d4c:
// 0xfffffff007ff9d4c: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9d50
_n51_wifi_core_code_fffffff007ff9d50:
// 0xfffffff007ff9d50: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9d54
_n51_wifi_core_code_fffffff007ff9d54:
// 0xfffffff007ff9d54: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9d58
_n51_wifi_core_code_fffffff007ff9d58:
// 0xfffffff007ff9d58: cbz w20, #0xfffffff007ff9dd4
cbz w20, _n51_wifi_core_code_fffffff007ff9dd4
.globl _n51_wifi_core_code_fffffff007ff9d5c
_n51_wifi_core_code_fffffff007ff9d5c:
// 0xfffffff007ff9d5c: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff9d60
_n51_wifi_core_code_fffffff007ff9d60:
// 0xfffffff007ff9d60: b.lt #0xfffffff007ff981c
b.lt _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9d64
_n51_wifi_core_code_fffffff007ff9d64:
// 0xfffffff007ff9d64: mov w8, #0x29ff
mov w8, #0x29ff
.globl _n51_wifi_core_code_fffffff007ff9d68
_n51_wifi_core_code_fffffff007ff9d68:
// 0xfffffff007ff9d68: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9d6c
_n51_wifi_core_code_fffffff007ff9d6c:
// 0xfffffff007ff9d6c: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9d70
_n51_wifi_core_code_fffffff007ff9d70:
// 0xfffffff007ff9d70: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff9d74
_n51_wifi_core_code_fffffff007ff9d74:
// 0xfffffff007ff9d74: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff9d78
_n51_wifi_core_code_fffffff007ff9d78:
// 0xfffffff007ff9d78: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9d7c
_n51_wifi_core_code_fffffff007ff9d7c:
// 0xfffffff007ff9d7c: add x1, x1, #0x4dd
adrp x1, L_n51_ioctl_string_fffffff0072454dd@PAGE
add x1, x1, L_n51_ioctl_string_fffffff0072454dd@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9d80
_n51_wifi_core_code_fffffff007ff9d80:
// 0xfffffff007ff9d80: b #0xfffffff007ff9dcc
b _n51_wifi_core_code_fffffff007ff9dcc
.globl _n51_wifi_core_code_fffffff007ff9d84
_n51_wifi_core_code_fffffff007ff9d84:
// 0xfffffff007ff9d84: ldr x0, [sp, #0x90]
ldr x0, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff9d88
_n51_wifi_core_code_fffffff007ff9d88:
// 0xfffffff007ff9d88: add x1, sp, #0x48
add x1, sp, #0x48
.globl _n51_wifi_core_code_fffffff007ff9d8c
_n51_wifi_core_code_fffffff007ff9d8c:
// 0xfffffff007ff9d8c: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff9d90
_n51_wifi_core_code_fffffff007ff9d90:
// 0xfffffff007ff9d90: bl #0xfffffff007749df4
bl _copyin
.globl _n51_wifi_core_code_fffffff007ff9d94
_n51_wifi_core_code_fffffff007ff9d94:
// 0xfffffff007ff9d94: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff9d98
_n51_wifi_core_code_fffffff007ff9d98:
// 0xfffffff007ff9d98: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9d9c
_n51_wifi_core_code_fffffff007ff9d9c:
// 0xfffffff007ff9d9c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff9da0
_n51_wifi_core_code_fffffff007ff9da0:
// 0xfffffff007ff9da0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff9da4
_n51_wifi_core_code_fffffff007ff9da4:
// 0xfffffff007ff9da4: cbz w20, #0xfffffff007ff9df0
cbz w20, _n51_wifi_core_code_fffffff007ff9df0
.globl _n51_wifi_core_code_fffffff007ff9da8
_n51_wifi_core_code_fffffff007ff9da8:
// 0xfffffff007ff9da8: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff9dac
_n51_wifi_core_code_fffffff007ff9dac:
// 0xfffffff007ff9dac: b.lt #0xfffffff007ff981c
b.lt _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9db0
_n51_wifi_core_code_fffffff007ff9db0:
// 0xfffffff007ff9db0: mov w8, #0x2a1b
mov w8, #0x2a1b
.globl _n51_wifi_core_code_fffffff007ff9db4
_n51_wifi_core_code_fffffff007ff9db4:
// 0xfffffff007ff9db4: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9db8
_n51_wifi_core_code_fffffff007ff9db8:
// 0xfffffff007ff9db8: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9dbc
_n51_wifi_core_code_fffffff007ff9dbc:
// 0xfffffff007ff9dbc: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff9dc0
_n51_wifi_core_code_fffffff007ff9dc0:
// 0xfffffff007ff9dc0: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff9dc4
_n51_wifi_core_code_fffffff007ff9dc4:
// 0xfffffff007ff9dc4: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9dc8
_n51_wifi_core_code_fffffff007ff9dc8:
// 0xfffffff007ff9dc8: add x1, x1, #0x57a
adrp x1, L_n51_ioctl_string_fffffff00724557a@PAGE
add x1, x1, L_n51_ioctl_string_fffffff00724557a@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9dcc
_n51_wifi_core_code_fffffff007ff9dcc:
// 0xfffffff007ff9dcc: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ff9dd0
_n51_wifi_core_code_fffffff007ff9dd0:
// 0xfffffff007ff9dd0: b #0xfffffff007ff981c
b _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9dd4
_n51_wifi_core_code_fffffff007ff9dd4:
// 0xfffffff007ff9dd4: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff9dd8
_n51_wifi_core_code_fffffff007ff9dd8:
// 0xfffffff007ff9dd8: b.ge #0xfffffff007ff9fd4
b.ge _n51_wifi_core_code_fffffff007ff9fd4
.globl _n51_wifi_core_code_fffffff007ff9ddc
_n51_wifi_core_code_fffffff007ff9ddc:
// 0xfffffff007ff9ddc: ldr x1, [sp, #0x48]
ldr x1, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ff9de0
_n51_wifi_core_code_fffffff007ff9de0:
// 0xfffffff007ff9de0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff9de4
_n51_wifi_core_code_fffffff007ff9de4:
// 0xfffffff007ff9de4: ldr x8, [x8, #0x590]
ldr x8, [x8, #1432]
.globl _n51_wifi_core_code_fffffff007ff9de8
_n51_wifi_core_code_fffffff007ff9de8:
// 0xfffffff007ff9de8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9dec
_n51_wifi_core_code_fffffff007ff9dec:
// 0xfffffff007ff9dec: b #0xfffffff007ff9e08
b _n51_wifi_core_code_fffffff007ff9e08
.globl _n51_wifi_core_code_fffffff007ff9df0
_n51_wifi_core_code_fffffff007ff9df0:
// 0xfffffff007ff9df0: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff9df4
_n51_wifi_core_code_fffffff007ff9df4:
// 0xfffffff007ff9df4: b.ge #0xfffffff007ffa000
b.ge _n51_wifi_core_code_fffffff007ffa000
.globl _n51_wifi_core_code_fffffff007ff9df8
_n51_wifi_core_code_fffffff007ff9df8:
// 0xfffffff007ff9df8: ldr w1, [sp, #0x48]
ldr w1, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ff9dfc
_n51_wifi_core_code_fffffff007ff9dfc:
// 0xfffffff007ff9dfc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff9e00
_n51_wifi_core_code_fffffff007ff9e00:
// 0xfffffff007ff9e00: ldr x8, [x8, #0x580]
ldr x8, [x8, #1416]
.globl _n51_wifi_core_code_fffffff007ff9e04
_n51_wifi_core_code_fffffff007ff9e04:
// 0xfffffff007ff9e04: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff9e08
_n51_wifi_core_code_fffffff007ff9e08:
// 0xfffffff007ff9e08: mov w20, #0
mov w20, #0
.globl _n51_wifi_core_code_fffffff007ff9e0c
_n51_wifi_core_code_fffffff007ff9e0c:
// 0xfffffff007ff9e0c: b #0xfffffff007ff981c
b _n51_wifi_core_code_fffffff007ff981c
.globl _n51_wifi_core_code_fffffff007ff9e10
_n51_wifi_core_code_fffffff007ff9e10:
// 0xfffffff007ff9e10: adrp x8, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9e14
_n51_wifi_core_code_fffffff007ff9e14:
// 0xfffffff007ff9e14: add x8, x8, #0x414
adrp x8, L_n51_ioctl_string_fffffff007245414@PAGE
add x8, x8, L_n51_ioctl_string_fffffff007245414@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9e18
_n51_wifi_core_code_fffffff007ff9e18:
// 0xfffffff007ff9e18: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9e1c
_n51_wifi_core_code_fffffff007ff9e1c:
// 0xfffffff007ff9e1c: add x9, x9, #0x408
adrp x9, L_n51_ioctl_string_fffffff007245408@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245408@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9e20
_n51_wifi_core_code_fffffff007ff9e20:
// 0xfffffff007ff9e20: mov w10, #0x69c8
mov w10, #0x69c8
.globl _n51_wifi_core_code_fffffff007ff9e24
_n51_wifi_core_code_fffffff007ff9e24:
// 0xfffffff007ff9e24: movk w10, #0x8028, lsl #16
movk w10, #0x8028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9e28
_n51_wifi_core_code_fffffff007ff9e28:
// 0xfffffff007ff9e28: cmp x21, x10
cmp x21, x10
.globl _n51_wifi_core_code_fffffff007ff9e2c
_n51_wifi_core_code_fffffff007ff9e2c:
// 0xfffffff007ff9e2c: csel x24, x9, x8, eq
csel x24, x9, x8, eq
.globl _n51_wifi_core_code_fffffff007ff9e30
_n51_wifi_core_code_fffffff007ff9e30:
// 0xfffffff007ff9e30: adrp x8, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff007ff9e34
_n51_wifi_core_code_fffffff007ff9e34:
// 0xfffffff007ff9e34: add x8, x8, #0xb91
adrp x8, L_n51_ioctl_string_fffffff00725eb91@PAGE
add x8, x8, L_n51_ioctl_string_fffffff00725eb91@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9e38
_n51_wifi_core_code_fffffff007ff9e38:
// 0xfffffff007ff9e38: adrp x9, #0xfffffff0071c3000
nop
.globl _n51_wifi_core_code_fffffff007ff9e3c
_n51_wifi_core_code_fffffff007ff9e3c:
// 0xfffffff007ff9e3c: add x9, x9, #0x3da
adrp x9, L_n51_ioctl_string_fffffff0071c33da@PAGE
add x9, x9, L_n51_ioctl_string_fffffff0071c33da@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9e40
_n51_wifi_core_code_fffffff007ff9e40:
// 0xfffffff007ff9e40: csel x25, x9, x8, eq
csel x25, x9, x8, eq
.globl _n51_wifi_core_code_fffffff007ff9e44
_n51_wifi_core_code_fffffff007ff9e44:
// 0xfffffff007ff9e44: ldr x0, [sp, #0x90]
ldr x0, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff9e48
_n51_wifi_core_code_fffffff007ff9e48:
// 0xfffffff007ff9e48: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff007ff9e4c
_n51_wifi_core_code_fffffff007ff9e4c:
// 0xfffffff007ff9e4c: ldr w8, [sp, #0x88]
ldr w8, [sp, #0x88]
.globl _n51_wifi_core_code_fffffff007ff9e50
_n51_wifi_core_code_fffffff007ff9e50:
// 0xfffffff007ff9e50: stp x0, x8, [sp, #0x38]
stp x0, x8, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff007ff9e54
_n51_wifi_core_code_fffffff007ff9e54:
// 0xfffffff007ff9e54: mov w8, #-1
mov w8, #-1
.globl _n51_wifi_core_code_fffffff007ff9e58
_n51_wifi_core_code_fffffff007ff9e58:
// 0xfffffff007ff9e58: stp x24, x25, [sp, #0x18]
stp x24, x25, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff007ff9e5c
_n51_wifi_core_code_fffffff007ff9e5c:
// 0xfffffff007ff9e5c: stp x8, x23, [sp, #0x28]
stp x8, x23, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff007ff9e60
_n51_wifi_core_code_fffffff007ff9e60:
// 0xfffffff007ff9e60: add x8, sp, #0x70
add x8, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff9e64
_n51_wifi_core_code_fffffff007ff9e64:
// 0xfffffff007ff9e64: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff9e68
_n51_wifi_core_code_fffffff007ff9e68:
// 0xfffffff007ff9e68: adrp x8, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9e6c
_n51_wifi_core_code_fffffff007ff9e6c:
// 0xfffffff007ff9e6c: add x8, x8, #0x466
adrp x8, L_n51_ioctl_string_fffffff007245466@PAGE
add x8, x8, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9e70
_n51_wifi_core_code_fffffff007ff9e70:
// 0xfffffff007ff9e70: adrp x2, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9e74
_n51_wifi_core_code_fffffff007ff9e74:
// 0xfffffff007ff9e74: add x2, x2, #0x420
adrp x2, L_n51_ioctl_string_fffffff007245420@PAGE
add x2, x2, L_n51_ioctl_string_fffffff007245420@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9e78
_n51_wifi_core_code_fffffff007ff9e78:
// 0xfffffff007ff9e78: mov w9, #0x29e4
mov w9, #0x29e4
.globl _n51_wifi_core_code_fffffff007ff9e7c
_n51_wifi_core_code_fffffff007ff9e7c:
// 0xfffffff007ff9e7c: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff007ff9e80
_n51_wifi_core_code_fffffff007ff9e80:
// 0xfffffff007ff9e80: stp x8, x9, [sp]
stp x8, x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff9e84
_n51_wifi_core_code_fffffff007ff9e84:
// 0xfffffff007ff9e84: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff9e88
_n51_wifi_core_code_fffffff007ff9e88:
// 0xfffffff007ff9e88: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007ff9e8c
_n51_wifi_core_code_fffffff007ff9e8c:
// 0xfffffff007ff9e8c: ldr w23, [sp, #0x84]
ldr w23, [sp, #0x84]
.globl _n51_wifi_core_code_fffffff007ff9e90
_n51_wifi_core_code_fffffff007ff9e90:
// 0xfffffff007ff9e90: b #0xfffffff007ff9880
b _n51_wifi_core_code_fffffff007ff9880
.globl _n51_wifi_core_code_fffffff007ff9e94
_n51_wifi_core_code_fffffff007ff9e94:
// 0xfffffff007ff9e94: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff007ff9e98
_n51_wifi_core_code_fffffff007ff9e98:
// 0xfffffff007ff9e98: add x9, x9, #0xb91
adrp x9, L_n51_ioctl_string_fffffff00725eb91@PAGE
add x9, x9, L_n51_ioctl_string_fffffff00725eb91@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9e9c
_n51_wifi_core_code_fffffff007ff9e9c:
// 0xfffffff007ff9e9c: adrp x10, #0xfffffff0071c3000
nop
.globl _n51_wifi_core_code_fffffff007ff9ea0
_n51_wifi_core_code_fffffff007ff9ea0:
// 0xfffffff007ff9ea0: add x10, x10, #0x3da
adrp x10, L_n51_ioctl_string_fffffff0071c33da@PAGE
add x10, x10, L_n51_ioctl_string_fffffff0071c33da@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9ea4
_n51_wifi_core_code_fffffff007ff9ea4:
// 0xfffffff007ff9ea4: mov w11, #0x69c8
mov w11, #0x69c8
.globl _n51_wifi_core_code_fffffff007ff9ea8
_n51_wifi_core_code_fffffff007ff9ea8:
// 0xfffffff007ff9ea8: movk w11, #0x8028, lsl #16
movk w11, #0x8028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9eac
_n51_wifi_core_code_fffffff007ff9eac:
// 0xfffffff007ff9eac: cmp x21, x11
cmp x21, x11
.globl _n51_wifi_core_code_fffffff007ff9eb0
_n51_wifi_core_code_fffffff007ff9eb0:
// 0xfffffff007ff9eb0: csel x9, x10, x9, eq
csel x9, x10, x9, eq
.globl _n51_wifi_core_code_fffffff007ff9eb4
_n51_wifi_core_code_fffffff007ff9eb4:
// 0xfffffff007ff9eb4: ldp w11, w10, [sp, #0x84]
ldp w11, w10, [sp, #0x84]
.globl _n51_wifi_core_code_fffffff007ff9eb8
_n51_wifi_core_code_fffffff007ff9eb8:
// 0xfffffff007ff9eb8: stp x9, x8, [sp, #0x20]
stp x9, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff9ebc
_n51_wifi_core_code_fffffff007ff9ebc:
// 0xfffffff007ff9ebc: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff9ec0
_n51_wifi_core_code_fffffff007ff9ec0:
// 0xfffffff007ff9ec0: mov w8, #0x29ef
mov w8, #0x29ef
.globl _n51_wifi_core_code_fffffff007ff9ec4
_n51_wifi_core_code_fffffff007ff9ec4:
// 0xfffffff007ff9ec4: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9ec8
_n51_wifi_core_code_fffffff007ff9ec8:
// 0xfffffff007ff9ec8: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9ecc
_n51_wifi_core_code_fffffff007ff9ecc:
// 0xfffffff007ff9ecc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff9ed0
_n51_wifi_core_code_fffffff007ff9ed0:
// 0xfffffff007ff9ed0: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9ed4
_n51_wifi_core_code_fffffff007ff9ed4:
// 0xfffffff007ff9ed4: add x1, x1, #0x477
adrp x1, L_n51_ioctl_string_fffffff007245477@PAGE
add x1, x1, L_n51_ioctl_string_fffffff007245477@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9ed8
_n51_wifi_core_code_fffffff007ff9ed8:
// 0xfffffff007ff9ed8: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff9edc
_n51_wifi_core_code_fffffff007ff9edc:
// 0xfffffff007ff9edc: b #0xfffffff007ff98c8
b _n51_wifi_core_code_fffffff007ff98c8
.globl _n51_wifi_core_code_fffffff007ff9ee0
_n51_wifi_core_code_fffffff007ff9ee0:
// 0xfffffff007ff9ee0: adrp x9, #0xfffffff00725e000
nop
.globl _n51_wifi_core_code_fffffff007ff9ee4
_n51_wifi_core_code_fffffff007ff9ee4:
// 0xfffffff007ff9ee4: add x9, x9, #0xb91
adrp x9, L_n51_ioctl_string_fffffff00725eb91@PAGE
add x9, x9, L_n51_ioctl_string_fffffff00725eb91@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9ee8
_n51_wifi_core_code_fffffff007ff9ee8:
// 0xfffffff007ff9ee8: adrp x10, #0xfffffff0071c3000
nop
.globl _n51_wifi_core_code_fffffff007ff9eec
_n51_wifi_core_code_fffffff007ff9eec:
// 0xfffffff007ff9eec: add x10, x10, #0x3da
adrp x10, L_n51_ioctl_string_fffffff0071c33da@PAGE
add x10, x10, L_n51_ioctl_string_fffffff0071c33da@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9ef0
_n51_wifi_core_code_fffffff007ff9ef0:
// 0xfffffff007ff9ef0: mov w11, #0x69c8
mov w11, #0x69c8
.globl _n51_wifi_core_code_fffffff007ff9ef4
_n51_wifi_core_code_fffffff007ff9ef4:
// 0xfffffff007ff9ef4: movk w11, #0x8028, lsl #16
movk w11, #0x8028, lsl #16
.globl _n51_wifi_core_code_fffffff007ff9ef8
_n51_wifi_core_code_fffffff007ff9ef8:
// 0xfffffff007ff9ef8: cmp x21, x11
cmp x21, x11
.globl _n51_wifi_core_code_fffffff007ff9efc
_n51_wifi_core_code_fffffff007ff9efc:
// 0xfffffff007ff9efc: csel x9, x10, x9, eq
csel x9, x10, x9, eq
.globl _n51_wifi_core_code_fffffff007ff9f00
_n51_wifi_core_code_fffffff007ff9f00:
// 0xfffffff007ff9f00: mov w8, w8
mov w8, w8
.globl _n51_wifi_core_code_fffffff007ff9f04
_n51_wifi_core_code_fffffff007ff9f04:
// 0xfffffff007ff9f04: ldp w11, w10, [sp, #0x84]
ldp w11, w10, [sp, #0x84]
.globl _n51_wifi_core_code_fffffff007ff9f08
_n51_wifi_core_code_fffffff007ff9f08:
// 0xfffffff007ff9f08: stp x9, x8, [sp, #0x20]
stp x9, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff9f0c
_n51_wifi_core_code_fffffff007ff9f0c:
// 0xfffffff007ff9f0c: stp x10, x11, [sp, #0x10]
stp x10, x11, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff9f10
_n51_wifi_core_code_fffffff007ff9f10:
// 0xfffffff007ff9f10: mov w8, #0x2a0b
mov w8, #0x2a0b
.globl _n51_wifi_core_code_fffffff007ff9f14
_n51_wifi_core_code_fffffff007ff9f14:
// 0xfffffff007ff9f14: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9f18
_n51_wifi_core_code_fffffff007ff9f18:
// 0xfffffff007ff9f18: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9f1c
_n51_wifi_core_code_fffffff007ff9f1c:
// 0xfffffff007ff9f1c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff9f20
_n51_wifi_core_code_fffffff007ff9f20:
// 0xfffffff007ff9f20: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9f24
_n51_wifi_core_code_fffffff007ff9f24:
// 0xfffffff007ff9f24: add x1, x1, #0x513
adrp x1, L_n51_ioctl_string_fffffff007245513@PAGE
add x1, x1, L_n51_ioctl_string_fffffff007245513@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9f28
_n51_wifi_core_code_fffffff007ff9f28:
// 0xfffffff007ff9f28: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff9f2c
_n51_wifi_core_code_fffffff007ff9f2c:
// 0xfffffff007ff9f2c: b #0xfffffff007ff9924
b _n51_wifi_core_code_fffffff007ff9924
.globl _n51_wifi_core_code_fffffff007ff9f30
_n51_wifi_core_code_fffffff007ff9f30:
// 0xfffffff007ff9f30: mov w8, #0x2a5e
mov w8, #0x2a5e
.globl _n51_wifi_core_code_fffffff007ff9f34
_n51_wifi_core_code_fffffff007ff9f34:
// 0xfffffff007ff9f34: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9f38
_n51_wifi_core_code_fffffff007ff9f38:
// 0xfffffff007ff9f38: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9f3c
_n51_wifi_core_code_fffffff007ff9f3c:
// 0xfffffff007ff9f3c: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff9f40
_n51_wifi_core_code_fffffff007ff9f40:
// 0xfffffff007ff9f40: stp x8, x23, [sp, #8]
stp x8, x23, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff9f44
_n51_wifi_core_code_fffffff007ff9f44:
// 0xfffffff007ff9f44: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9f48
_n51_wifi_core_code_fffffff007ff9f48:
// 0xfffffff007ff9f48: add x1, x1, #0x659
adrp x1, L_n51_ioctl_string_fffffff007245659@PAGE
add x1, x1, L_n51_ioctl_string_fffffff007245659@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9f4c
_n51_wifi_core_code_fffffff007ff9f4c:
// 0xfffffff007ff9f4c: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ff9f50
_n51_wifi_core_code_fffffff007ff9f50:
// 0xfffffff007ff9f50: b #0xfffffff007ff9c94
b _n51_wifi_core_code_fffffff007ff9c94
.globl _n51_wifi_core_code_fffffff007ff9f54
_n51_wifi_core_code_fffffff007ff9f54:
// 0xfffffff007ff9f54: ldr x8, [sp, #0x90]
ldr x8, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff9f58
_n51_wifi_core_code_fffffff007ff9f58:
// 0xfffffff007ff9f58: stp x8, x21, [sp, #0x20]
stp x8, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff9f5c
_n51_wifi_core_code_fffffff007ff9f5c:
// 0xfffffff007ff9f5c: stp x20, x23, [sp, #0x10]
stp x20, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff9f60
_n51_wifi_core_code_fffffff007ff9f60:
// 0xfffffff007ff9f60: mov w8, #0x2a61
mov w8, #0x2a61
.globl _n51_wifi_core_code_fffffff007ff9f64
_n51_wifi_core_code_fffffff007ff9f64:
// 0xfffffff007ff9f64: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9f68
_n51_wifi_core_code_fffffff007ff9f68:
// 0xfffffff007ff9f68: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9f6c
_n51_wifi_core_code_fffffff007ff9f6c:
// 0xfffffff007ff9f6c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff9f70
_n51_wifi_core_code_fffffff007ff9f70:
// 0xfffffff007ff9f70: adrp x2, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9f74
_n51_wifi_core_code_fffffff007ff9f74:
// 0xfffffff007ff9f74: add x2, x2, #0x688
adrp x2, L_n51_ioctl_string_fffffff007245688@PAGE
add x2, x2, L_n51_ioctl_string_fffffff007245688@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9f78
_n51_wifi_core_code_fffffff007ff9f78:
// 0xfffffff007ff9f78: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff007ff9f7c
_n51_wifi_core_code_fffffff007ff9f7c:
// 0xfffffff007ff9f7c: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007ff9f80
_n51_wifi_core_code_fffffff007ff9f80:
// 0xfffffff007ff9f80: b #0xfffffff007ff9cb0
b _n51_wifi_core_code_fffffff007ff9cb0
.globl _n51_wifi_core_code_fffffff007ff9f84
_n51_wifi_core_code_fffffff007ff9f84:
// 0xfffffff007ff9f84: ldr w8, [sp, #0x84]
ldr w8, [sp, #0x84]
.globl _n51_wifi_core_code_fffffff007ff9f88
_n51_wifi_core_code_fffffff007ff9f88:
// 0xfffffff007ff9f88: orr w9, w8, #1
orr w9, w8, #1
.globl _n51_wifi_core_code_fffffff007ff9f8c
_n51_wifi_core_code_fffffff007ff9f8c:
// 0xfffffff007ff9f8c: adrp x10, #0xfffffff007223000
nop
.globl _n51_wifi_core_code_fffffff007ff9f90
_n51_wifi_core_code_fffffff007ff9f90:
// 0xfffffff007ff9f90: add x10, x10, #0x6f0
adrp x10, L_n51_ioctl_string_fffffff0072236f0@PAGE
add x10, x10, L_n51_ioctl_string_fffffff0072236f0@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9f94
_n51_wifi_core_code_fffffff007ff9f94:
// 0xfffffff007ff9f94: adrp x11, #0xfffffff007257000
nop
.globl _n51_wifi_core_code_fffffff007ff9f98
_n51_wifi_core_code_fffffff007ff9f98:
// 0xfffffff007ff9f98: add x11, x11, #0x880
adrp x11, L_n51_ioctl_string_fffffff007257880@PAGE
add x11, x11, L_n51_ioctl_string_fffffff007257880@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9f9c
_n51_wifi_core_code_fffffff007ff9f9c:
// 0xfffffff007ff9f9c: cmp w9, #0x107
cmp w9, #0x107
.globl _n51_wifi_core_code_fffffff007ff9fa0
_n51_wifi_core_code_fffffff007ff9fa0:
// 0xfffffff007ff9fa0: csel x9, x11, x10, eq
csel x9, x11, x10, eq
.globl _n51_wifi_core_code_fffffff007ff9fa4
_n51_wifi_core_code_fffffff007ff9fa4:
// 0xfffffff007ff9fa4: stp x20, x8, [sp, #0x10]
stp x20, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff9fa8
_n51_wifi_core_code_fffffff007ff9fa8:
// 0xfffffff007ff9fa8: mov w8, #0x2a58
mov w8, #0x2a58
.globl _n51_wifi_core_code_fffffff007ff9fac
_n51_wifi_core_code_fffffff007ff9fac:
// 0xfffffff007ff9fac: adrp x10, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9fb0
_n51_wifi_core_code_fffffff007ff9fb0:
// 0xfffffff007ff9fb0: add x10, x10, #0x466
adrp x10, L_n51_ioctl_string_fffffff007245466@PAGE
add x10, x10, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9fb4
_n51_wifi_core_code_fffffff007ff9fb4:
// 0xfffffff007ff9fb4: stp x10, x8, [sp]
stp x10, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff9fb8
_n51_wifi_core_code_fffffff007ff9fb8:
// 0xfffffff007ff9fb8: str x9, [sp, #0x20]
str x9, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff9fbc
_n51_wifi_core_code_fffffff007ff9fbc:
// 0xfffffff007ff9fbc: adrp x2, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9fc0
_n51_wifi_core_code_fffffff007ff9fc0:
// 0xfffffff007ff9fc0: add x2, x2, #0x639
adrp x2, L_n51_ioctl_string_fffffff007245639@PAGE
add x2, x2, L_n51_ioctl_string_fffffff007245639@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9fc4
_n51_wifi_core_code_fffffff007ff9fc4:
// 0xfffffff007ff9fc4: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff007ff9fc8
_n51_wifi_core_code_fffffff007ff9fc8:
// 0xfffffff007ff9fc8: bl #0xfffffff007f69b04
bl _n51_wifi_ioctl_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007ff9fcc
_n51_wifi_core_code_fffffff007ff9fcc:
// 0xfffffff007ff9fcc: b #0xfffffff007ff9c68
b _n51_wifi_core_code_fffffff007ff9c68
.globl _n51_wifi_core_code_fffffff007ff9fd0
_n51_wifi_core_code_fffffff007ff9fd0:
// 0xfffffff007ff9fd0: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff007ff9fd4
_n51_wifi_core_code_fffffff007ff9fd4:
// 0xfffffff007ff9fd4: ldr x8, [sp, #0x48]
ldr x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ff9fd8
_n51_wifi_core_code_fffffff007ff9fd8:
// 0xfffffff007ff9fd8: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff9fdc
_n51_wifi_core_code_fffffff007ff9fdc:
// 0xfffffff007ff9fdc: mov w8, #0x2a02
mov w8, #0x2a02
.globl _n51_wifi_core_code_fffffff007ff9fe0
_n51_wifi_core_code_fffffff007ff9fe0:
// 0xfffffff007ff9fe0: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9fe4
_n51_wifi_core_code_fffffff007ff9fe4:
// 0xfffffff007ff9fe4: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9fe8
_n51_wifi_core_code_fffffff007ff9fe8:
// 0xfffffff007ff9fe8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff9fec
_n51_wifi_core_code_fffffff007ff9fec:
// 0xfffffff007ff9fec: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff9ff0
_n51_wifi_core_code_fffffff007ff9ff0:
// 0xfffffff007ff9ff0: add x1, x1, #0x504
adrp x1, L_n51_ioctl_string_fffffff007245504@PAGE
add x1, x1, L_n51_ioctl_string_fffffff007245504@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff9ff4
_n51_wifi_core_code_fffffff007ff9ff4:
// 0xfffffff007ff9ff4: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff9ff8
_n51_wifi_core_code_fffffff007ff9ff8:
// 0xfffffff007ff9ff8: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff9ffc
_n51_wifi_core_code_fffffff007ff9ffc:
// 0xfffffff007ff9ffc: b #0xfffffff007ff9ddc
b _n51_wifi_core_code_fffffff007ff9ddc
.globl _n51_wifi_core_code_fffffff007ffa000
_n51_wifi_core_code_fffffff007ffa000:
// 0xfffffff007ffa000: ldr w8, [sp, #0x48]
ldr w8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ffa004
_n51_wifi_core_code_fffffff007ffa004:
// 0xfffffff007ffa004: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ffa008
_n51_wifi_core_code_fffffff007ffa008:
// 0xfffffff007ffa008: mov w8, #0x2a1e
mov w8, #0x2a1e
.globl _n51_wifi_core_code_fffffff007ffa00c
_n51_wifi_core_code_fffffff007ffa00c:
// 0xfffffff007ffa00c: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa010
_n51_wifi_core_code_fffffff007ffa010:
// 0xfffffff007ffa010: add x9, x9, #0x466
adrp x9, L_n51_ioctl_string_fffffff007245466@PAGE
add x9, x9, L_n51_ioctl_string_fffffff007245466@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa014
_n51_wifi_core_code_fffffff007ffa014:
// 0xfffffff007ffa014: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ffa018
_n51_wifi_core_code_fffffff007ffa018:
// 0xfffffff007ffa018: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ffa01c
_n51_wifi_core_code_fffffff007ffa01c:
// 0xfffffff007ffa01c: add x1, x1, #0x504
adrp x1, L_n51_ioctl_string_fffffff007245504@PAGE
add x1, x1, L_n51_ioctl_string_fffffff007245504@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ffa020
_n51_wifi_core_code_fffffff007ffa020:
// 0xfffffff007ffa020: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ffa024
_n51_wifi_core_code_fffffff007ffa024:
// 0xfffffff007ffa024: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ffa028
_n51_wifi_core_code_fffffff007ffa028:
// 0xfffffff007ffa028: b #0xfffffff007ff9df8
b _n51_wifi_core_code_fffffff007ff9df8
.section __DATA_CONST,__const
.p2align 3
N51_WLAN_IOCTL_FLAG_NAMES:
.quad L_n51_ioctl_string_fffffff00724ce64
.quad L_n51_ioctl_string_fffffff00724ce71
.quad L_n51_ioctl_string_fffffff00724ce7c
.quad L_n51_ioctl_string_fffffff00724ce88
.quad L_n51_ioctl_string_fffffff00724ce94
.quad L_n51_ioctl_string_fffffff00724cea2
.quad L_n51_ioctl_string_fffffff00724cead
.quad L_n51_ioctl_string_fffffff00724ceba
.quad L_n51_ioctl_string_fffffff00724cec6
.quad L_n51_ioctl_string_fffffff00724ced3
.quad L_n51_ioctl_string_fffffff00724cede
.quad L_n51_ioctl_string_fffffff00724ceef
.quad L_n51_ioctl_string_fffffff00724ceff
.quad L_n51_ioctl_string_fffffff00724cf0d
.quad L_n51_ioctl_string_fffffff00724cf19
.quad L_n51_ioctl_string_fffffff00724cf26
.quad L_n51_ioctl_string_fffffff00724cf35
.quad L_n51_ioctl_string_fffffff00724cf42
.quad L_n51_ioctl_string_fffffff00724cf53
.quad L_n51_ioctl_string_fffffff00724cf62
.quad L_n51_ioctl_string_fffffff00724cf74
.quad L_n51_ioctl_string_fffffff00724cf7f
.quad L_n51_ioctl_string_fffffff00724cf89
.quad L_n51_ioctl_string_fffffff00724cf99
.quad L_n51_ioctl_string_fffffff00724cfaf
.quad L_n51_ioctl_string_fffffff00724cfc2
.quad L_n51_ioctl_string_fffffff00724cfd2
.quad L_n51_ioctl_string_fffffff00724cfde
.quad L_n51_ioctl_string_fffffff00724cfe9
.quad L_n51_ioctl_string_fffffff00724cfff
.quad L_n51_ioctl_string_fffffff00724d016
.quad L_n51_ioctl_string_fffffff00724d02a
.quad L_n51_ioctl_string_fffffff00724d038
.quad L_n51_ioctl_string_fffffff00724d046
.quad L_n51_ioctl_string_fffffff0071bbdc5
.section __TEXT,__cstring,cstring_literals
L_n51_ioctl_string_fffffff0071bbdc5:
.byte 45,0
L_n51_ioctl_string_fffffff0071c33da:
.byte 115,101,116,0
L_n51_ioctl_string_fffffff0072236f0:
.byte 73,79,67,84,76,0
L_n51_ioctl_string_fffffff007245408:
.byte 83,73,79,67,83,65,56,48,50,49,49,0
L_n51_ioctl_string_fffffff007245414:
.byte 83,73,79,67,71,65,56,48,50,49,49,0
L_n51_ioctl_string_fffffff007245420:
.byte 37,115,64,37,100,58,119,108,58,32,34,37,46,49,54,115,34,32,105,111,99,116,108,32,99,109,100,32,37,115,32,58,32,37,115,32,116,121,112,101,32,61,32,37,120,32,118,97,108,32,61,32,37,120,32,98,117,102,32,37,112,32,108,101,110,32,37,117,10,0
L_n51_ioctl_string_fffffff007245466:
.byte 97,112,112,108,101,56,48,50,49,49,95,105,111,99,116,108,0
L_n51_ioctl_string_fffffff007245477:
.byte 37,115,64,37,100,58,67,65,82,68,95,83,80,69,67,73,70,73,67,95,76,79,71,95,70,76,65,71,83,32,114,108,101,110,32,37,117,32,118,97,108,32,37,117,32,60,37,115,62,32,102,108,97,103,115,32,37,108,120,32,10,0
L_n51_ioctl_string_fffffff0072454b5:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,111,112,121,32,111,117,116,32,108,111,103,32,102,108,97,103,44,32,37,100,10,0
L_n51_ioctl_string_fffffff0072454dd:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,111,112,121,32,105,110,32,108,111,103,32,102,108,97,103,44,32,37,100,10,0
L_n51_ioctl_string_fffffff007245504:
.byte 37,115,64,37,100,58,45,62,32,37,108,120,32,10,0
L_n51_ioctl_string_fffffff007245513:
.byte 37,115,64,37,100,58,67,65,82,68,95,83,80,69,67,73,70,73,67,95,76,79,71,95,76,69,86,69,76,32,114,108,101,110,32,37,117,32,118,97,108,32,37,117,32,60,37,115,62,32,108,101,118,101,108,32,37,108,120,32,10,0
L_n51_ioctl_string_fffffff007245551:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,111,112,121,32,111,117,116,32,108,111,103,32,108,101,118,101,108,44,32,37,100,10,0
L_n51_ioctl_string_fffffff00724557a:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,111,112,121,32,105,110,32,108,111,103,32,108,101,118,101,108,44,32,37,100,10,0
L_n51_ioctl_string_fffffff0072455a2:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,111,112,121,32,111,117,116,32,108,111,103,32,102,108,97,103,115,32,110,97,109,101,115,44,32,37,100,10,0
L_n51_ioctl_string_fffffff0072455d1:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,111,112,121,32,111,117,116,32,108,111,103,32,102,108,97,103,115,32,110,97,109,101,115,32,116,101,114,109,105,110,97,116,101,114,44,32,37,100,10,0
L_n51_ioctl_string_fffffff00724560b:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,111,112,121,32,105,110,32,119,108,32,114,101,113,117,101,115,116,32,100,97,116,97,44,32,37,100,10,0
L_n51_ioctl_string_fffffff007245639:
.byte 37,115,64,37,100,58,119,108,58,32,101,114,114,111,114,32,37,120,32,40,99,109,100,61,37,100,32,37,115,41,10,0
L_n51_ioctl_string_fffffff007245659:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,111,112,121,32,111,117,116,32,119,108,32,114,101,113,117,101,115,116,32,100,97,116,97,44,32,37,100,10,0
L_n51_ioctl_string_fffffff007245688:
.byte 37,115,64,37,100,58,119,108,58,32,119,108,69,114,114,32,61,32,37,120,44,32,99,111,112,121,69,114,114,32,61,32,37,120,44,32,114,101,113,95,100,97,116,97,61,48,120,37,120,32,40,114,101,113,95,108,101,110,61,37,100,41,10,0
L_n51_ioctl_string_fffffff00724ce64:
.byte 87,108,97,110,76,111,103,68,101,118,73,102,0
L_n51_ioctl_string_fffffff00724ce71:
.byte 87,108,97,110,76,111,103,73,114,113,0
L_n51_ioctl_string_fffffff00724ce7c:
.byte 87,108,97,110,76,111,103,67,109,100,115,0
L_n51_ioctl_string_fffffff00724ce88:
.byte 87,108,97,110,76,111,103,80,107,116,115,0
L_n51_ioctl_string_fffffff00724ce94:
.byte 87,108,97,110,76,111,103,69,118,101,110,116,115,0
L_n51_ioctl_string_fffffff00724cea2:
.byte 82,101,115,101,114,118,101,100,95,53,0
L_n51_ioctl_string_fffffff00724cead:
.byte 87,108,97,110,76,111,103,83,99,97,110,115,0
L_n51_ioctl_string_fffffff00724ceba:
.byte 87,108,97,110,76,111,103,73,110,105,116,0
L_n51_ioctl_string_fffffff00724cec6:
.byte 87,108,97,110,76,111,103,74,111,105,110,115,0
L_n51_ioctl_string_fffffff00724ced3:
.byte 87,108,97,110,76,111,103,78,101,116,0
L_n51_ioctl_string_fffffff00724cede:
.byte 87,76,97,110,76,111,103,80,114,111,120,105,109,105,116,121,0
L_n51_ioctl_string_fffffff00724ceef:
.byte 87,108,97,110,76,111,103,83,101,99,117,114,105,116,121,0
L_n51_ioctl_string_fffffff00724ceff:
.byte 87,108,97,110,76,111,103,68,111,110,103,108,101,0
L_n51_ioctl_string_fffffff00724cf0d:
.byte 87,108,97,110,76,111,103,77,77,73,79,0
L_n51_ioctl_string_fffffff00724cf19:
.byte 87,108,97,110,76,111,103,82,111,97,109,115,0
L_n51_ioctl_string_fffffff00724cf26:
.byte 87,108,97,110,76,111,103,66,101,97,99,111,110,115,0
L_n51_ioctl_string_fffffff00724cf35:
.byte 87,108,97,110,76,111,103,83,116,97,99,107,0
L_n51_ioctl_string_fffffff00724cf42:
.byte 87,108,97,110,76,111,103,80,111,119,101,114,83,97,118,101,0
L_n51_ioctl_string_fffffff00724cf53:
.byte 87,108,97,110,76,111,103,80,97,114,115,101,114,115,0
L_n51_ioctl_string_fffffff00724cf62:
.byte 87,108,97,110,76,111,103,87,105,70,105,68,105,114,101,99,116,0
L_n51_ioctl_string_fffffff00724cf74:
.byte 87,108,97,110,76,111,103,71,65,83,0
L_n51_ioctl_string_fffffff00724cf7f:
.byte 87,108,97,110,76,111,103,73,79,0
L_n51_ioctl_string_fffffff00724cf89:
.byte 87,108,97,110,76,111,103,67,104,105,112,77,115,103,115,0
L_n51_ioctl_string_fffffff00724cf99:
.byte 87,108,97,110,76,111,103,84,114,105,103,68,105,115,99,111,110,110,101,99,116,0
L_n51_ioctl_string_fffffff00724cfaf:
.byte 87,108,97,110,76,111,103,69,110,116,105,116,108,101,109,101,110,116,0
L_n51_ioctl_string_fffffff00724cfc2:
.byte 87,108,97,110,76,111,103,67,104,105,112,85,97,114,116,0
L_n51_ioctl_string_fffffff00724cfd2:
.byte 87,108,97,110,76,111,103,67,111,101,120,0
L_n51_ioctl_string_fffffff00724cfde:
.byte 87,108,97,110,76,111,103,87,111,87,0
L_n51_ioctl_string_fffffff00724cfe9:
.byte 87,108,97,110,76,111,103,82,97,119,67,111,109,109,97,110,100,68,97,116,97,0
L_n51_ioctl_string_fffffff00724cfff:
.byte 87,108,97,110,76,111,103,82,97,119,82,101,115,112,111,110,115,101,68,97,116,97,0
L_n51_ioctl_string_fffffff00724d016:
.byte 87,108,97,110,76,111,103,82,97,119,69,118,101,110,116,68,97,116,97,0
L_n51_ioctl_string_fffffff00724d02a:
.byte 87,108,97,110,76,111,103,66,71,83,99,97,110,0
L_n51_ioctl_string_fffffff00724d038:
.byte 87,108,97,110,76,111,103,73,67,86,80,83,75,0
L_n51_ioctl_string_fffffff00724d046:
.byte 87,108,97,110,76,111,103,76,101,97,107,121,65,112,80,97,114,115,101,114,0
L_n51_ioctl_string_fffffff007257880:
.byte 73,79,86,65,82,0
L_n51_ioctl_string_fffffff00725eb91:
.byte 103,101,116,0
