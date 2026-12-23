/* Apple Inc. N51 16H88 main Core lifecycle, properties and policy bodies. */
/* Reviewed native parent prefixes; unresolved helpers and global initializers stay external. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007ff57dc
_n51_wifi_core_code_fffffff007ff57dc:
// 0xfffffff007ff57dc: sub sp, sp, #0x1d0
sub sp, sp, #0x1d0
.globl _n51_wifi_core_code_fffffff007ff57e0
_n51_wifi_core_code_fffffff007ff57e0:
// 0xfffffff007ff57e0: stp x28, x27, [sp, #0x170]
stp x28, x27, [sp, #0x170]
.globl _n51_wifi_core_code_fffffff007ff57e4
_n51_wifi_core_code_fffffff007ff57e4:
// 0xfffffff007ff57e4: stp x26, x25, [sp, #0x180]
stp x26, x25, [sp, #0x180]
.globl _n51_wifi_core_code_fffffff007ff57e8
_n51_wifi_core_code_fffffff007ff57e8:
// 0xfffffff007ff57e8: stp x24, x23, [sp, #0x190]
stp x24, x23, [sp, #0x190]
.globl _n51_wifi_core_code_fffffff007ff57ec
_n51_wifi_core_code_fffffff007ff57ec:
// 0xfffffff007ff57ec: stp x22, x21, [sp, #0x1a0]
stp x22, x21, [sp, #0x1a0]
.globl _n51_wifi_core_code_fffffff007ff57f0
_n51_wifi_core_code_fffffff007ff57f0:
// 0xfffffff007ff57f0: stp x20, x19, [sp, #0x1b0]
stp x20, x19, [sp, #0x1b0]
.globl _n51_wifi_core_code_fffffff007ff57f4
_n51_wifi_core_code_fffffff007ff57f4:
// 0xfffffff007ff57f4: stp x29, x30, [sp, #0x1c0]
stp x29, x30, [sp, #0x1c0]
.globl _n51_wifi_core_code_fffffff007ff57f8
_n51_wifi_core_code_fffffff007ff57f8:
// 0xfffffff007ff57f8: add x29, sp, #0x1c0
add x29, sp, #0x1c0
.globl _n51_wifi_core_code_fffffff007ff57fc
_n51_wifi_core_code_fffffff007ff57fc:
// 0xfffffff007ff57fc: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007ff5800
_n51_wifi_core_code_fffffff007ff5800:
// 0xfffffff007ff5800: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ff5804
_n51_wifi_core_code_fffffff007ff5804:
// 0xfffffff007ff5804: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5808
_n51_wifi_core_code_fffffff007ff5808:
// 0xfffffff007ff5808: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff580c
_n51_wifi_core_code_fffffff007ff580c:
// 0xfffffff007ff580c: stur x8, [x29, #-0x60]
stur x8, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff007ff5810
_n51_wifi_core_code_fffffff007ff5810:
// 0xfffffff007ff5810: mov w22, #0x2c2
mov w22, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff5814
_n51_wifi_core_code_fffffff007ff5814:
// 0xfffffff007ff5814: movk w22, #0xe000, lsl #16
movk w22, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5818
_n51_wifi_core_code_fffffff007ff5818:
// 0xfffffff007ff5818: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff581c
_n51_wifi_core_code_fffffff007ff581c:
// 0xfffffff007ff581c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5820
_n51_wifi_core_code_fffffff007ff5820:
// 0xfffffff007ff5820: ldr x20, [x8, #0xad8]
adrp x20, __ZN12OSDictionary10gMetaClassE@GOTPAGE
ldr x20, [x20, __ZN12OSDictionary10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5824
_n51_wifi_core_code_fffffff007ff5824:
// 0xfffffff007ff5824: mov x0, x1
mov x0, x1
.globl _n51_wifi_core_code_fffffff007ff5828
_n51_wifi_core_code_fffffff007ff5828:
// 0xfffffff007ff5828: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff582c
_n51_wifi_core_code_fffffff007ff582c:
// 0xfffffff007ff582c: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5830
_n51_wifi_core_code_fffffff007ff5830:
// 0xfffffff007ff5830: cbz x0, #0xfffffff007ff5d70
cbz x0, _n51_wifi_core_code_fffffff007ff5d70
.globl _n51_wifi_core_code_fffffff007ff5834
_n51_wifi_core_code_fffffff007ff5834:
// 0xfffffff007ff5834: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007ff5838
_n51_wifi_core_code_fffffff007ff5838:
// 0xfffffff007ff5838: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff583c
_n51_wifi_core_code_fffffff007ff583c:
// 0xfffffff007ff583c: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5840
_n51_wifi_core_code_fffffff007ff5840:
// 0xfffffff007ff5840: adrp x1, #0xfffffff007252000
nop
.globl _n51_wifi_core_code_fffffff007ff5844
_n51_wifi_core_code_fffffff007ff5844:
// 0xfffffff007ff5844: add x1, x1, #0x5b1
adrp x1, L_n51_core_startup_string_fffffff0072525b1@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072525b1@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5848
_n51_wifi_core_code_fffffff007ff5848:
// 0xfffffff007ff5848: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff584c
_n51_wifi_core_code_fffffff007ff584c:
// 0xfffffff007ff584c: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff5850
_n51_wifi_core_code_fffffff007ff5850:
// 0xfffffff007ff5850: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5854
_n51_wifi_core_code_fffffff007ff5854:
// 0xfffffff007ff5854: cbz x0, #0xfffffff007ff58ac
cbz x0, _n51_wifi_core_code_fffffff007ff58ac
.globl _n51_wifi_core_code_fffffff007ff5858
_n51_wifi_core_code_fffffff007ff5858:
// 0xfffffff007ff5858: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff585c
_n51_wifi_core_code_fffffff007ff585c:
// 0xfffffff007ff585c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5860
_n51_wifi_core_code_fffffff007ff5860:
// 0xfffffff007ff5860: ldr x1, [x8, #0x538]
adrp x1, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5864
_n51_wifi_core_code_fffffff007ff5864:
// 0xfffffff007ff5864: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5868
_n51_wifi_core_code_fffffff007ff5868:
// 0xfffffff007ff5868: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff586c
_n51_wifi_core_code_fffffff007ff586c:
// 0xfffffff007ff586c: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5870
_n51_wifi_core_code_fffffff007ff5870:
// 0xfffffff007ff5870: cbz x0, #0xfffffff007ff58ac
cbz x0, _n51_wifi_core_code_fffffff007ff58ac
.globl _n51_wifi_core_code_fffffff007ff5874
_n51_wifi_core_code_fffffff007ff5874:
// 0xfffffff007ff5874: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5878
_n51_wifi_core_code_fffffff007ff5878:
// 0xfffffff007ff5878: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff007ff587c
_n51_wifi_core_code_fffffff007ff587c:
// 0xfffffff007ff587c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5880
_n51_wifi_core_code_fffffff007ff5880:
// 0xfffffff007ff5880: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff5884
_n51_wifi_core_code_fffffff007ff5884:
// 0xfffffff007ff5884: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff007ff5888
_n51_wifi_core_code_fffffff007ff5888:
// 0xfffffff007ff5888: adrp x1, #0xfffffff007252000
nop
.globl _n51_wifi_core_code_fffffff007ff588c
_n51_wifi_core_code_fffffff007ff588c:
// 0xfffffff007ff588c: add x1, x1, #0x5b1
adrp x1, L_n51_core_startup_string_fffffff0072525b1@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072525b1@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5890
_n51_wifi_core_code_fffffff007ff5890:
// 0xfffffff007ff5890: cbz w0, #0xfffffff007ff589c
cbz w0, _n51_wifi_core_code_fffffff007ff589c
.globl _n51_wifi_core_code_fffffff007ff5894
_n51_wifi_core_code_fffffff007ff5894:
// 0xfffffff007ff5894: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff5898
_n51_wifi_core_code_fffffff007ff5898:
// 0xfffffff007ff5898: b #0xfffffff007ff58a0
b _n51_wifi_core_code_fffffff007ff58a0
.globl _n51_wifi_core_code_fffffff007ff589c
_n51_wifi_core_code_fffffff007ff589c:
// 0xfffffff007ff589c: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff007ff58a0
_n51_wifi_core_code_fffffff007ff58a0:
// 0xfffffff007ff58a0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff58a4
_n51_wifi_core_code_fffffff007ff58a4:
// 0xfffffff007ff58a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff58a8
_n51_wifi_core_code_fffffff007ff58a8:
// 0xfffffff007ff58a8: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007ff58ac
_n51_wifi_core_code_fffffff007ff58ac:
// 0xfffffff007ff58ac: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff58b0
_n51_wifi_core_code_fffffff007ff58b0:
// 0xfffffff007ff58b0: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff58b4
_n51_wifi_core_code_fffffff007ff58b4:
// 0xfffffff007ff58b4: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff58b8
_n51_wifi_core_code_fffffff007ff58b8:
// 0xfffffff007ff58b8: add x1, x1, #0xb7f
adrp x1, L_n51_core_startup_string_fffffff007249b7f@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249b7f@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff58bc
_n51_wifi_core_code_fffffff007ff58bc:
// 0xfffffff007ff58bc: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff58c0
_n51_wifi_core_code_fffffff007ff58c0:
// 0xfffffff007ff58c0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff58c4
_n51_wifi_core_code_fffffff007ff58c4:
// 0xfffffff007ff58c4: cbz x0, #0xfffffff007ff5a2c
cbz x0, _n51_wifi_core_code_fffffff007ff5a2c
.globl _n51_wifi_core_code_fffffff007ff58c8
_n51_wifi_core_code_fffffff007ff58c8:
// 0xfffffff007ff58c8: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff58cc
_n51_wifi_core_code_fffffff007ff58cc:
// 0xfffffff007ff58cc: bl #0xfffffff00803293c
bl _n51_wifi_core_code_fffffff00803293c
.globl _n51_wifi_core_code_fffffff007ff58d0
_n51_wifi_core_code_fffffff007ff58d0:
// 0xfffffff007ff58d0: tbz w0, #0, #0xfffffff007ff5950
tbz w0, #0, _n51_wifi_core_code_fffffff007ff5950
.globl _n51_wifi_core_code_fffffff007ff58d4
_n51_wifi_core_code_fffffff007ff58d4:
// 0xfffffff007ff58d4: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff58d8
_n51_wifi_core_code_fffffff007ff58d8:
// 0xfffffff007ff58d8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff58dc
_n51_wifi_core_code_fffffff007ff58dc:
// 0xfffffff007ff58dc: ldr x1, [x8, #0x8f8]
adrp x1, __ZN8OSString10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSString10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff58e0
_n51_wifi_core_code_fffffff007ff58e0:
// 0xfffffff007ff58e0: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff58e4
_n51_wifi_core_code_fffffff007ff58e4:
// 0xfffffff007ff58e4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff58e8
_n51_wifi_core_code_fffffff007ff58e8:
// 0xfffffff007ff58e8: cbz x0, #0xfffffff007ff5988
cbz x0, _n51_wifi_core_code_fffffff007ff5988
.globl _n51_wifi_core_code_fffffff007ff58ec
_n51_wifi_core_code_fffffff007ff58ec:
// 0xfffffff007ff58ec: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff58f0
_n51_wifi_core_code_fffffff007ff58f0:
// 0xfffffff007ff58f0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff58f4
_n51_wifi_core_code_fffffff007ff58f4:
// 0xfffffff007ff58f4: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff007ff58f8
_n51_wifi_core_code_fffffff007ff58f8:
// 0xfffffff007ff58f8: adrp x1, #0xfffffff0071e0000
nop
.globl _n51_wifi_core_code_fffffff007ff58fc
_n51_wifi_core_code_fffffff007ff58fc:
// 0xfffffff007ff58fc: add x1, x1, #0xb18
adrp x1, L_n51_core_startup_string_fffffff0071e0b18@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0071e0b18@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5900
_n51_wifi_core_code_fffffff007ff5900:
// 0xfffffff007ff5900: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5904
_n51_wifi_core_code_fffffff007ff5904:
// 0xfffffff007ff5904: cbz w0, #0xfffffff007ff59c0
cbz w0, _n51_wifi_core_code_fffffff007ff59c0
.globl _n51_wifi_core_code_fffffff007ff5908
_n51_wifi_core_code_fffffff007ff5908:
// 0xfffffff007ff5908: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff590c
_n51_wifi_core_code_fffffff007ff590c:
// 0xfffffff007ff590c: adr x1, #0xfffffff00802761c
adrp x1, _n51_wifi_core_code_fffffff00802761c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00802761c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5910
_n51_wifi_core_code_fffffff007ff5910:
// 0xfffffff007ff5910: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5914
_n51_wifi_core_code_fffffff007ff5914:
// 0xfffffff007ff5914: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff5918
_n51_wifi_core_code_fffffff007ff5918:
// 0xfffffff007ff5918: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff591c
_n51_wifi_core_code_fffffff007ff591c:
// 0xfffffff007ff591c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff5920
_n51_wifi_core_code_fffffff007ff5920:
// 0xfffffff007ff5920: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff5924
_n51_wifi_core_code_fffffff007ff5924:
// 0xfffffff007ff5924: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff5928
_n51_wifi_core_code_fffffff007ff5928:
// 0xfffffff007ff5928: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff592c
_n51_wifi_core_code_fffffff007ff592c:
// 0xfffffff007ff592c: adrp x2, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5930
_n51_wifi_core_code_fffffff007ff5930:
// 0xfffffff007ff5930: add x2, x2, #0xb7f
adrp x2, L_n51_core_startup_string_fffffff007249b7f@PAGE
add x2, x2, L_n51_core_startup_string_fffffff007249b7f@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5934
_n51_wifi_core_code_fffffff007ff5934:
// 0xfffffff007ff5934: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff5938
_n51_wifi_core_code_fffffff007ff5938:
// 0xfffffff007ff5938: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff593c
_n51_wifi_core_code_fffffff007ff593c:
// 0xfffffff007ff593c: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff5940
_n51_wifi_core_code_fffffff007ff5940:
// 0xfffffff007ff5940: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff5944
_n51_wifi_core_code_fffffff007ff5944:
// 0xfffffff007ff5944: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5948
_n51_wifi_core_code_fffffff007ff5948:
// 0xfffffff007ff5948: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff594c
_n51_wifi_core_code_fffffff007ff594c:
// 0xfffffff007ff594c: b #0xfffffff007ff5a2c
b _n51_wifi_core_code_fffffff007ff5a2c
.globl _n51_wifi_core_code_fffffff007ff5950
_n51_wifi_core_code_fffffff007ff5950:
// 0xfffffff007ff5950: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff5954
_n51_wifi_core_code_fffffff007ff5954:
// 0xfffffff007ff5954: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff5958
_n51_wifi_core_code_fffffff007ff5958:
// 0xfffffff007ff5958: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff595c
_n51_wifi_core_code_fffffff007ff595c:
// 0xfffffff007ff595c: add w23, w22, #0x20
add w23, w22, #0x20
.globl _n51_wifi_core_code_fffffff007ff5960
_n51_wifi_core_code_fffffff007ff5960:
// 0xfffffff007ff5960: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff5964
_n51_wifi_core_code_fffffff007ff5964:
// 0xfffffff007ff5964: b.lt #0xfffffff007ff5a2c
b.lt _n51_wifi_core_code_fffffff007ff5a2c
.globl _n51_wifi_core_code_fffffff007ff5968
_n51_wifi_core_code_fffffff007ff5968:
// 0xfffffff007ff5968: mov w8, #0x12ac
mov w8, #0x12ac
.globl _n51_wifi_core_code_fffffff007ff596c
_n51_wifi_core_code_fffffff007ff596c:
// 0xfffffff007ff596c: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff5970
_n51_wifi_core_code_fffffff007ff5970:
// 0xfffffff007ff5970: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5974
_n51_wifi_core_code_fffffff007ff5974:
// 0xfffffff007ff5974: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff5978
_n51_wifi_core_code_fffffff007ff5978:
// 0xfffffff007ff5978: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff597c
_n51_wifi_core_code_fffffff007ff597c:
// 0xfffffff007ff597c: add x1, x1, #0xb87
adrp x1, L_n51_core_startup_string_fffffff007249b87@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249b87@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5980
_n51_wifi_core_code_fffffff007ff5980:
// 0xfffffff007ff5980: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff5984
_n51_wifi_core_code_fffffff007ff5984:
// 0xfffffff007ff5984: b #0xfffffff007ff5a2c
b _n51_wifi_core_code_fffffff007ff5a2c
.globl _n51_wifi_core_code_fffffff007ff5988
_n51_wifi_core_code_fffffff007ff5988:
// 0xfffffff007ff5988: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff598c
_n51_wifi_core_code_fffffff007ff598c:
// 0xfffffff007ff598c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff5990
_n51_wifi_core_code_fffffff007ff5990:
// 0xfffffff007ff5990: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff5994
_n51_wifi_core_code_fffffff007ff5994:
// 0xfffffff007ff5994: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff5998
_n51_wifi_core_code_fffffff007ff5998:
// 0xfffffff007ff5998: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff599c
_n51_wifi_core_code_fffffff007ff599c:
// 0xfffffff007ff599c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff59a0
_n51_wifi_core_code_fffffff007ff59a0:
// 0xfffffff007ff59a0: b.lt #0xfffffff007ff5a2c
b.lt _n51_wifi_core_code_fffffff007ff5a2c
.globl _n51_wifi_core_code_fffffff007ff59a4
_n51_wifi_core_code_fffffff007ff59a4:
// 0xfffffff007ff59a4: mov w8, #0x12b2
mov w8, #0x12b2
.globl _n51_wifi_core_code_fffffff007ff59a8
_n51_wifi_core_code_fffffff007ff59a8:
// 0xfffffff007ff59a8: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff59ac
_n51_wifi_core_code_fffffff007ff59ac:
// 0xfffffff007ff59ac: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff59b0
_n51_wifi_core_code_fffffff007ff59b0:
// 0xfffffff007ff59b0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff59b4
_n51_wifi_core_code_fffffff007ff59b4:
// 0xfffffff007ff59b4: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff59b8
_n51_wifi_core_code_fffffff007ff59b8:
// 0xfffffff007ff59b8: add x1, x1, #0xbae
adrp x1, L_n51_core_startup_string_fffffff007249bae@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249bae@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff59bc
_n51_wifi_core_code_fffffff007ff59bc:
// 0xfffffff007ff59bc: b #0xfffffff007ff723c
b _n51_wifi_core_code_fffffff007ff723c
.globl _n51_wifi_core_code_fffffff007ff59c0
_n51_wifi_core_code_fffffff007ff59c0:
// 0xfffffff007ff59c0: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff59c4
_n51_wifi_core_code_fffffff007ff59c4:
// 0xfffffff007ff59c4: ldr x8, [x8, #0xb0]
ldr x8, [x8, #184]
.globl _n51_wifi_core_code_fffffff007ff59c8
_n51_wifi_core_code_fffffff007ff59c8:
// 0xfffffff007ff59c8: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff59cc
_n51_wifi_core_code_fffffff007ff59cc:
// 0xfffffff007ff59cc: add x1, x1, #0xbd1
adrp x1, L_n51_core_startup_string_fffffff007249bd1@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249bd1@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff59d0
_n51_wifi_core_code_fffffff007ff59d0:
// 0xfffffff007ff59d0: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff59d4
_n51_wifi_core_code_fffffff007ff59d4:
// 0xfffffff007ff59d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff59d8
_n51_wifi_core_code_fffffff007ff59d8:
// 0xfffffff007ff59d8: cbz w0, #0xfffffff007ff5a10
cbz w0, _n51_wifi_core_code_fffffff007ff5a10
.globl _n51_wifi_core_code_fffffff007ff59dc
_n51_wifi_core_code_fffffff007ff59dc:
// 0xfffffff007ff59dc: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff59e0
_n51_wifi_core_code_fffffff007ff59e0:
// 0xfffffff007ff59e0: ldr x8, [x8, #0xf8]
ldr x8, [x8, #256]
.globl _n51_wifi_core_code_fffffff007ff59e4
_n51_wifi_core_code_fffffff007ff59e4:
// 0xfffffff007ff59e4: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff59e8
_n51_wifi_core_code_fffffff007ff59e8:
// 0xfffffff007ff59e8: add x1, x1, #0xb7f
adrp x1, L_n51_core_startup_string_fffffff007249b7f@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249b7f@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff59ec
_n51_wifi_core_code_fffffff007ff59ec:
// 0xfffffff007ff59ec: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff59f0
_n51_wifi_core_code_fffffff007ff59f0:
// 0xfffffff007ff59f0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff59f4
_n51_wifi_core_code_fffffff007ff59f4:
// 0xfffffff007ff59f4: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff59f8
_n51_wifi_core_code_fffffff007ff59f8:
// 0xfffffff007ff59f8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff59fc
_n51_wifi_core_code_fffffff007ff59fc:
// 0xfffffff007ff59fc: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff5a00
_n51_wifi_core_code_fffffff007ff5a00:
// 0xfffffff007ff5a00: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff5a04
_n51_wifi_core_code_fffffff007ff5a04:
// 0xfffffff007ff5a04: b.ge #0xfffffff007ff7204
b.ge _n51_wifi_core_code_fffffff007ff7204
.globl _n51_wifi_core_code_fffffff007ff5a08
_n51_wifi_core_code_fffffff007ff5a08:
// 0xfffffff007ff5a08: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007ff5a0c
_n51_wifi_core_code_fffffff007ff5a0c:
// 0xfffffff007ff5a0c: b #0xfffffff007ff5a2c
b _n51_wifi_core_code_fffffff007ff5a2c
.globl _n51_wifi_core_code_fffffff007ff5a10
_n51_wifi_core_code_fffffff007ff5a10:
// 0xfffffff007ff5a10: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff5a14
_n51_wifi_core_code_fffffff007ff5a14:
// 0xfffffff007ff5a14: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff5a18
_n51_wifi_core_code_fffffff007ff5a18:
// 0xfffffff007ff5a18: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff5a1c
_n51_wifi_core_code_fffffff007ff5a1c:
// 0xfffffff007ff5a1c: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff5a20
_n51_wifi_core_code_fffffff007ff5a20:
// 0xfffffff007ff5a20: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5a24
_n51_wifi_core_code_fffffff007ff5a24:
// 0xfffffff007ff5a24: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff5a28
_n51_wifi_core_code_fffffff007ff5a28:
// 0xfffffff007ff5a28: b.ge #0xfffffff007ff7224
b.ge _n51_wifi_core_code_fffffff007ff7224
.globl _n51_wifi_core_code_fffffff007ff5a2c
_n51_wifi_core_code_fffffff007ff5a2c:
// 0xfffffff007ff5a2c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff5a30
_n51_wifi_core_code_fffffff007ff5a30:
// 0xfffffff007ff5a30: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5a34
_n51_wifi_core_code_fffffff007ff5a34:
// 0xfffffff007ff5a34: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5a38
_n51_wifi_core_code_fffffff007ff5a38:
// 0xfffffff007ff5a38: add x1, x1, #0xc32
adrp x1, L_n51_core_startup_string_fffffff007249c32@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249c32@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5a3c
_n51_wifi_core_code_fffffff007ff5a3c:
// 0xfffffff007ff5a3c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff5a40
_n51_wifi_core_code_fffffff007ff5a40:
// 0xfffffff007ff5a40: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5a44
_n51_wifi_core_code_fffffff007ff5a44:
// 0xfffffff007ff5a44: cbz x0, #0xfffffff007ff5b74
cbz x0, _n51_wifi_core_code_fffffff007ff5b74
.globl _n51_wifi_core_code_fffffff007ff5a48
_n51_wifi_core_code_fffffff007ff5a48:
// 0xfffffff007ff5a48: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff5a4c
_n51_wifi_core_code_fffffff007ff5a4c:
// 0xfffffff007ff5a4c: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5a50
_n51_wifi_core_code_fffffff007ff5a50:
// 0xfffffff007ff5a50: cbz x0, #0xfffffff007ff5b74
cbz x0, _n51_wifi_core_code_fffffff007ff5b74
.globl _n51_wifi_core_code_fffffff007ff5a54
_n51_wifi_core_code_fffffff007ff5a54:
// 0xfffffff007ff5a54: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff5a58
_n51_wifi_core_code_fffffff007ff5a58:
// 0xfffffff007ff5a58: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5a5c
_n51_wifi_core_code_fffffff007ff5a5c:
// 0xfffffff007ff5a5c: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5a60
_n51_wifi_core_code_fffffff007ff5a60:
// 0xfffffff007ff5a60: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5a64
_n51_wifi_core_code_fffffff007ff5a64:
// 0xfffffff007ff5a64: add x1, x1, #0xc4c
adrp x1, L_n51_core_startup_string_fffffff007249c4c@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249c4c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5a68
_n51_wifi_core_code_fffffff007ff5a68:
// 0xfffffff007ff5a68: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5a6c
_n51_wifi_core_code_fffffff007ff5a6c:
// 0xfffffff007ff5a6c: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff007ff5a70
_n51_wifi_core_code_fffffff007ff5a70:
// 0xfffffff007ff5a70: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff5a74
_n51_wifi_core_code_fffffff007ff5a74:
// 0xfffffff007ff5a74: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5a78
_n51_wifi_core_code_fffffff007ff5a78:
// 0xfffffff007ff5a78: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5a7c
_n51_wifi_core_code_fffffff007ff5a7c:
// 0xfffffff007ff5a7c: add x1, x1, #0xc66
adrp x1, L_n51_core_startup_string_fffffff007249c66@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249c66@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5a80
_n51_wifi_core_code_fffffff007ff5a80:
// 0xfffffff007ff5a80: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff5a84
_n51_wifi_core_code_fffffff007ff5a84:
// 0xfffffff007ff5a84: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5a88
_n51_wifi_core_code_fffffff007ff5a88:
// 0xfffffff007ff5a88: cbz x26, #0xfffffff007ff5b64
cbz x26, _n51_wifi_core_code_fffffff007ff5b64
.globl _n51_wifi_core_code_fffffff007ff5a8c
_n51_wifi_core_code_fffffff007ff5a8c:
// 0xfffffff007ff5a8c: mov x27, x0
mov x27, x0
.globl _n51_wifi_core_code_fffffff007ff5a90
_n51_wifi_core_code_fffffff007ff5a90:
// 0xfffffff007ff5a90: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff5a94
_n51_wifi_core_code_fffffff007ff5a94:
// 0xfffffff007ff5a94: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5a98
_n51_wifi_core_code_fffffff007ff5a98:
// 0xfffffff007ff5a98: ldr x25, [x8, #0x538]
adrp x25, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x25, [x25, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5a9c
_n51_wifi_core_code_fffffff007ff5a9c:
// 0xfffffff007ff5a9c: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff007ff5aa0
_n51_wifi_core_code_fffffff007ff5aa0:
// 0xfffffff007ff5aa0: mov x1, x25
mov x1, x25
.globl _n51_wifi_core_code_fffffff007ff5aa4
_n51_wifi_core_code_fffffff007ff5aa4:
// 0xfffffff007ff5aa4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5aa8
_n51_wifi_core_code_fffffff007ff5aa8:
// 0xfffffff007ff5aa8: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff007ff5aac
_n51_wifi_core_code_fffffff007ff5aac:
// 0xfffffff007ff5aac: cbz x27, #0xfffffff007ff5ad8
cbz x27, _n51_wifi_core_code_fffffff007ff5ad8
.globl _n51_wifi_core_code_fffffff007ff5ab0
_n51_wifi_core_code_fffffff007ff5ab0:
// 0xfffffff007ff5ab0: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff007ff5ab4
_n51_wifi_core_code_fffffff007ff5ab4:
// 0xfffffff007ff5ab4: mov x1, x25
mov x1, x25
.globl _n51_wifi_core_code_fffffff007ff5ab8
_n51_wifi_core_code_fffffff007ff5ab8:
// 0xfffffff007ff5ab8: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5abc
_n51_wifi_core_code_fffffff007ff5abc:
// 0xfffffff007ff5abc: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff5ac0
_n51_wifi_core_code_fffffff007ff5ac0:
// 0xfffffff007ff5ac0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5ac4
_n51_wifi_core_code_fffffff007ff5ac4:
// 0xfffffff007ff5ac4: ldr x27, [x8, #0x670]
adrp x27, _kOSBooleanTrue@GOTPAGE
ldr x27, [x27, _kOSBooleanTrue@GOTPAGEOFF]
ldr x27, [x27]
.globl _n51_wifi_core_code_fffffff007ff5ac8
_n51_wifi_core_code_fffffff007ff5ac8:
// 0xfffffff007ff5ac8: ldr x8, [x27]
ldr x8, [x27]
.globl _n51_wifi_core_code_fffffff007ff5acc
_n51_wifi_core_code_fffffff007ff5acc:
// 0xfffffff007ff5acc: cmp x8, x0
cmp x8, x0
.globl _n51_wifi_core_code_fffffff007ff5ad0
_n51_wifi_core_code_fffffff007ff5ad0:
// 0xfffffff007ff5ad0: cset w8, eq
cset w8, eq
.globl _n51_wifi_core_code_fffffff007ff5ad4
_n51_wifi_core_code_fffffff007ff5ad4:
// 0xfffffff007ff5ad4: b #0xfffffff007ff5ae8
b _n51_wifi_core_code_fffffff007ff5ae8
.globl _n51_wifi_core_code_fffffff007ff5ad8
_n51_wifi_core_code_fffffff007ff5ad8:
// 0xfffffff007ff5ad8: mov w8, #0
mov w8, #0
.globl _n51_wifi_core_code_fffffff007ff5adc
_n51_wifi_core_code_fffffff007ff5adc:
// 0xfffffff007ff5adc: adrp x9, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff5ae0
_n51_wifi_core_code_fffffff007ff5ae0:
// 0xfffffff007ff5ae0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5ae4
_n51_wifi_core_code_fffffff007ff5ae4:
// 0xfffffff007ff5ae4: ldr x27, [x9, #0x670]
adrp x27, _kOSBooleanTrue@GOTPAGE
ldr x27, [x27, _kOSBooleanTrue@GOTPAGEOFF]
ldr x27, [x27]
.globl _n51_wifi_core_code_fffffff007ff5ae8
_n51_wifi_core_code_fffffff007ff5ae8:
// 0xfffffff007ff5ae8: strb w8, [x19, #0xe21]
strb w8, [x19, #3649]
.globl _n51_wifi_core_code_fffffff007ff5aec
_n51_wifi_core_code_fffffff007ff5aec:
// 0xfffffff007ff5aec: ldr x8, [x27]
ldr x8, [x27]
.globl _n51_wifi_core_code_fffffff007ff5af0
_n51_wifi_core_code_fffffff007ff5af0:
// 0xfffffff007ff5af0: cmp x8, x26
cmp x8, x26
.globl _n51_wifi_core_code_fffffff007ff5af4
_n51_wifi_core_code_fffffff007ff5af4:
// 0xfffffff007ff5af4: b.eq #0xfffffff007ff5b00
b.eq _n51_wifi_core_code_fffffff007ff5b00
.globl _n51_wifi_core_code_fffffff007ff5af8
_n51_wifi_core_code_fffffff007ff5af8:
// 0xfffffff007ff5af8: ldr w8, [x19, #0x1d5c]
ldr w8, [x19, #7548]
.globl _n51_wifi_core_code_fffffff007ff5afc
_n51_wifi_core_code_fffffff007ff5afc:
// 0xfffffff007ff5afc: cbz w8, #0xfffffff007ff5b14
cbz w8, _n51_wifi_core_code_fffffff007ff5b14
.globl _n51_wifi_core_code_fffffff007ff5b00
_n51_wifi_core_code_fffffff007ff5b00:
// 0xfffffff007ff5b00: ldr x0, [x19, #0x1b98]
ldr x0, [x19, #7096]
.globl _n51_wifi_core_code_fffffff007ff5b04
_n51_wifi_core_code_fffffff007ff5b04:
// 0xfffffff007ff5b04: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff007ff5b08
_n51_wifi_core_code_fffffff007ff5b08:
// 0xfffffff007ff5b08: bl #0xfffffff007fc2958
bl _n51_wifi_native_interface_trigger_disconnect
.globl _n51_wifi_core_code_fffffff007ff5b0c
_n51_wifi_core_code_fffffff007ff5b0c:
// 0xfffffff007ff5b0c: strb wzr, [x19, #0xe20]
strb wzr, [x19, #3648]
.globl _n51_wifi_core_code_fffffff007ff5b10
_n51_wifi_core_code_fffffff007ff5b10:
// 0xfffffff007ff5b10: b #0xfffffff007ff5b74
b _n51_wifi_core_code_fffffff007ff5b74
.globl _n51_wifi_core_code_fffffff007ff5b14
_n51_wifi_core_code_fffffff007ff5b14:
// 0xfffffff007ff5b14: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff5b18
_n51_wifi_core_code_fffffff007ff5b18:
// 0xfffffff007ff5b18: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5b1c
_n51_wifi_core_code_fffffff007ff5b1c:
// 0xfffffff007ff5b1c: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5b20
_n51_wifi_core_code_fffffff007ff5b20:
// 0xfffffff007ff5b20: add x1, x1, #0xc89
adrp x1, L_n51_core_startup_string_fffffff007249c89@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249c89@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5b24
_n51_wifi_core_code_fffffff007ff5b24:
// 0xfffffff007ff5b24: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff5b28
_n51_wifi_core_code_fffffff007ff5b28:
// 0xfffffff007ff5b28: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5b2c
_n51_wifi_core_code_fffffff007ff5b2c:
// 0xfffffff007ff5b2c: cbz x0, #0xfffffff007ff5b64
cbz x0, _n51_wifi_core_code_fffffff007ff5b64
.globl _n51_wifi_core_code_fffffff007ff5b30
_n51_wifi_core_code_fffffff007ff5b30:
// 0xfffffff007ff5b30: mov w8, #0x1a23
mov w8, #0x1a23
.globl _n51_wifi_core_code_fffffff007ff5b34
_n51_wifi_core_code_fffffff007ff5b34:
// 0xfffffff007ff5b34: ldrb w8, [x19, x8]
add x8, x8, #32
ldrb w8, [x19, x8]
.globl _n51_wifi_core_code_fffffff007ff5b38
_n51_wifi_core_code_fffffff007ff5b38:
// 0xfffffff007ff5b38: tbz w8, #2, #0xfffffff007ff5b64
tbz w8, #2, _n51_wifi_core_code_fffffff007ff5b64
.globl _n51_wifi_core_code_fffffff007ff5b3c
_n51_wifi_core_code_fffffff007ff5b3c:
// 0xfffffff007ff5b3c: mov x1, x25
mov x1, x25
.globl _n51_wifi_core_code_fffffff007ff5b40
_n51_wifi_core_code_fffffff007ff5b40:
// 0xfffffff007ff5b40: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5b44
_n51_wifi_core_code_fffffff007ff5b44:
// 0xfffffff007ff5b44: ldr x8, [x27]
ldr x8, [x27]
.globl _n51_wifi_core_code_fffffff007ff5b48
_n51_wifi_core_code_fffffff007ff5b48:
// 0xfffffff007ff5b48: cmp x8, x0
cmp x8, x0
.globl _n51_wifi_core_code_fffffff007ff5b4c
_n51_wifi_core_code_fffffff007ff5b4c:
// 0xfffffff007ff5b4c: b.eq #0xfffffff007ff701c
b.eq _n51_wifi_core_code_fffffff007ff701c
.globl _n51_wifi_core_code_fffffff007ff5b50
_n51_wifi_core_code_fffffff007ff5b50:
// 0xfffffff007ff5b50: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff5b54
_n51_wifi_core_code_fffffff007ff5b54:
// 0xfffffff007ff5b54: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff5b58
_n51_wifi_core_code_fffffff007ff5b58:
// 0xfffffff007ff5b58: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff5b5c
_n51_wifi_core_code_fffffff007ff5b5c:
// 0xfffffff007ff5b5c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff007ff5b60
_n51_wifi_core_code_fffffff007ff5b60:
// 0xfffffff007ff5b60: b.ge #0xfffffff007ff731c
b.ge _n51_wifi_core_code_fffffff007ff731c
.globl _n51_wifi_core_code_fffffff007ff5b64
_n51_wifi_core_code_fffffff007ff5b64:
// 0xfffffff007ff5b64: strb wzr, [x19, #0xe20]
strb wzr, [x19, #3648]
.globl _n51_wifi_core_code_fffffff007ff5b68
_n51_wifi_core_code_fffffff007ff5b68:
// 0xfffffff007ff5b68: ldr x0, [x19, #0x1b98]
ldr x0, [x19, #7096]
.globl _n51_wifi_core_code_fffffff007ff5b6c
_n51_wifi_core_code_fffffff007ff5b6c:
// 0xfffffff007ff5b6c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff5b70
_n51_wifi_core_code_fffffff007ff5b70:
// 0xfffffff007ff5b70: bl #0xfffffff007fc2958
bl _n51_wifi_native_interface_trigger_disconnect
.globl _n51_wifi_core_code_fffffff007ff5b74
_n51_wifi_core_code_fffffff007ff5b74:
// 0xfffffff007ff5b74: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff5b78
_n51_wifi_core_code_fffffff007ff5b78:
// 0xfffffff007ff5b78: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5b7c
_n51_wifi_core_code_fffffff007ff5b7c:
// 0xfffffff007ff5b7c: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5b80
_n51_wifi_core_code_fffffff007ff5b80:
// 0xfffffff007ff5b80: add x1, x1, #0xcee
adrp x1, L_n51_core_startup_string_fffffff007249cee@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249cee@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5b84
_n51_wifi_core_code_fffffff007ff5b84:
// 0xfffffff007ff5b84: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff5b88
_n51_wifi_core_code_fffffff007ff5b88:
// 0xfffffff007ff5b88: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5b8c
_n51_wifi_core_code_fffffff007ff5b8c:
// 0xfffffff007ff5b8c: cbz x0, #0xfffffff007ff5c64
cbz x0, _n51_wifi_core_code_fffffff007ff5c64
.globl _n51_wifi_core_code_fffffff007ff5b90
_n51_wifi_core_code_fffffff007ff5b90:
// 0xfffffff007ff5b90: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff5b94
_n51_wifi_core_code_fffffff007ff5b94:
// 0xfffffff007ff5b94: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5b98
_n51_wifi_core_code_fffffff007ff5b98:
// 0xfffffff007ff5b98: cbz x0, #0xfffffff007ff5c64
cbz x0, _n51_wifi_core_code_fffffff007ff5c64
.globl _n51_wifi_core_code_fffffff007ff5b9c
_n51_wifi_core_code_fffffff007ff5b9c:
// 0xfffffff007ff5b9c: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff5ba0
_n51_wifi_core_code_fffffff007ff5ba0:
// 0xfffffff007ff5ba0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5ba4
_n51_wifi_core_code_fffffff007ff5ba4:
// 0xfffffff007ff5ba4: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5ba8
_n51_wifi_core_code_fffffff007ff5ba8:
// 0xfffffff007ff5ba8: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5bac
_n51_wifi_core_code_fffffff007ff5bac:
// 0xfffffff007ff5bac: add x1, x1, #0xd0e
adrp x1, L_n51_core_startup_string_fffffff007249d0e@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249d0e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5bb0
_n51_wifi_core_code_fffffff007ff5bb0:
// 0xfffffff007ff5bb0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5bb4
_n51_wifi_core_code_fffffff007ff5bb4:
// 0xfffffff007ff5bb4: cbz x0, #0xfffffff007ff5bd8
cbz x0, _n51_wifi_core_code_fffffff007ff5bd8
.globl _n51_wifi_core_code_fffffff007ff5bb8
_n51_wifi_core_code_fffffff007ff5bb8:
// 0xfffffff007ff5bb8: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff5bbc
_n51_wifi_core_code_fffffff007ff5bbc:
// 0xfffffff007ff5bbc: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5bc0
_n51_wifi_core_code_fffffff007ff5bc0:
// 0xfffffff007ff5bc0: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5bc4
_n51_wifi_core_code_fffffff007ff5bc4:
// 0xfffffff007ff5bc4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5bc8
_n51_wifi_core_code_fffffff007ff5bc8:
// 0xfffffff007ff5bc8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5bcc
_n51_wifi_core_code_fffffff007ff5bcc:
// 0xfffffff007ff5bcc: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff5bd0
_n51_wifi_core_code_fffffff007ff5bd0:
// 0xfffffff007ff5bd0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5bd4
_n51_wifi_core_code_fffffff007ff5bd4:
// 0xfffffff007ff5bd4: str w0, [x19, #0x2580]
str w0, [x19, #9632]
.globl _n51_wifi_core_code_fffffff007ff5bd8
_n51_wifi_core_code_fffffff007ff5bd8:
// 0xfffffff007ff5bd8: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff5bdc
_n51_wifi_core_code_fffffff007ff5bdc:
// 0xfffffff007ff5bdc: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5be0
_n51_wifi_core_code_fffffff007ff5be0:
// 0xfffffff007ff5be0: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5be4
_n51_wifi_core_code_fffffff007ff5be4:
// 0xfffffff007ff5be4: add x1, x1, #0xd36
adrp x1, L_n51_core_startup_string_fffffff007249d36@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249d36@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5be8
_n51_wifi_core_code_fffffff007ff5be8:
// 0xfffffff007ff5be8: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff5bec
_n51_wifi_core_code_fffffff007ff5bec:
// 0xfffffff007ff5bec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5bf0
_n51_wifi_core_code_fffffff007ff5bf0:
// 0xfffffff007ff5bf0: cbz x0, #0xfffffff007ff5c14
cbz x0, _n51_wifi_core_code_fffffff007ff5c14
.globl _n51_wifi_core_code_fffffff007ff5bf4
_n51_wifi_core_code_fffffff007ff5bf4:
// 0xfffffff007ff5bf4: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff5bf8
_n51_wifi_core_code_fffffff007ff5bf8:
// 0xfffffff007ff5bf8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5bfc
_n51_wifi_core_code_fffffff007ff5bfc:
// 0xfffffff007ff5bfc: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5c00
_n51_wifi_core_code_fffffff007ff5c00:
// 0xfffffff007ff5c00: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5c04
_n51_wifi_core_code_fffffff007ff5c04:
// 0xfffffff007ff5c04: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5c08
_n51_wifi_core_code_fffffff007ff5c08:
// 0xfffffff007ff5c08: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff5c0c
_n51_wifi_core_code_fffffff007ff5c0c:
// 0xfffffff007ff5c0c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5c10
_n51_wifi_core_code_fffffff007ff5c10:
// 0xfffffff007ff5c10: str w0, [x19, #0x2584]
str w0, [x19, #9636]
.globl _n51_wifi_core_code_fffffff007ff5c14
_n51_wifi_core_code_fffffff007ff5c14:
// 0xfffffff007ff5c14: mov w8, #0x2588
mov w8, #0x2588
.globl _n51_wifi_core_code_fffffff007ff5c18
_n51_wifi_core_code_fffffff007ff5c18:
// 0xfffffff007ff5c18: add x8, x19, x8
add x8, x19, x8
add x8, x8, #32
.globl _n51_wifi_core_code_fffffff007ff5c1c
_n51_wifi_core_code_fffffff007ff5c1c:
// 0xfffffff007ff5c1c: ldrb w9, [x8]
ldrb w9, [x8]
.globl _n51_wifi_core_code_fffffff007ff5c20
_n51_wifi_core_code_fffffff007ff5c20:
// 0xfffffff007ff5c20: cbz w9, #0xfffffff007ff5ec4
cbz w9, _n51_wifi_core_code_fffffff007ff5ec4
.globl _n51_wifi_core_code_fffffff007ff5c24
_n51_wifi_core_code_fffffff007ff5c24:
// 0xfffffff007ff5c24: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff5c28
_n51_wifi_core_code_fffffff007ff5c28:
// 0xfffffff007ff5c28: adr x1, #0xfffffff00800c8a4
adrp x1, _n51_wifi_core_code_fffffff00800c8a4@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00800c8a4@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5c2c
_n51_wifi_core_code_fffffff007ff5c2c:
// 0xfffffff007ff5c2c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5c30
_n51_wifi_core_code_fffffff007ff5c30:
// 0xfffffff007ff5c30: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff5c34
_n51_wifi_core_code_fffffff007ff5c34:
// 0xfffffff007ff5c34: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff5c38
_n51_wifi_core_code_fffffff007ff5c38:
// 0xfffffff007ff5c38: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff5c3c
_n51_wifi_core_code_fffffff007ff5c3c:
// 0xfffffff007ff5c3c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff5c40
_n51_wifi_core_code_fffffff007ff5c40:
// 0xfffffff007ff5c40: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff5c44
_n51_wifi_core_code_fffffff007ff5c44:
// 0xfffffff007ff5c44: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff5c48
_n51_wifi_core_code_fffffff007ff5c48:
// 0xfffffff007ff5c48: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff5c4c
_n51_wifi_core_code_fffffff007ff5c4c:
// 0xfffffff007ff5c4c: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff5c50
_n51_wifi_core_code_fffffff007ff5c50:
// 0xfffffff007ff5c50: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff5c54
_n51_wifi_core_code_fffffff007ff5c54:
// 0xfffffff007ff5c54: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff5c58
_n51_wifi_core_code_fffffff007ff5c58:
// 0xfffffff007ff5c58: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff5c5c
_n51_wifi_core_code_fffffff007ff5c5c:
// 0xfffffff007ff5c5c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5c60
_n51_wifi_core_code_fffffff007ff5c60:
// 0xfffffff007ff5c60: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff5c64
_n51_wifi_core_code_fffffff007ff5c64:
// 0xfffffff007ff5c64: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff5c68
_n51_wifi_core_code_fffffff007ff5c68:
// 0xfffffff007ff5c68: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5c6c
_n51_wifi_core_code_fffffff007ff5c6c:
// 0xfffffff007ff5c6c: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5c70
_n51_wifi_core_code_fffffff007ff5c70:
// 0xfffffff007ff5c70: add x1, x1, #0xd61
adrp x1, L_n51_core_startup_string_fffffff007249d61@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249d61@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5c74
_n51_wifi_core_code_fffffff007ff5c74:
// 0xfffffff007ff5c74: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff5c78
_n51_wifi_core_code_fffffff007ff5c78:
// 0xfffffff007ff5c78: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5c7c
_n51_wifi_core_code_fffffff007ff5c7c:
// 0xfffffff007ff5c7c: cbz x0, #0xfffffff007ff5cc0
cbz x0, _n51_wifi_core_code_fffffff007ff5cc0
.globl _n51_wifi_core_code_fffffff007ff5c80
_n51_wifi_core_code_fffffff007ff5c80:
// 0xfffffff007ff5c80: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff5c84
_n51_wifi_core_code_fffffff007ff5c84:
// 0xfffffff007ff5c84: adr x1, #0xfffffff00802770c
adrp x1, _n51_wifi_core_code_fffffff00802770c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00802770c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5c88
_n51_wifi_core_code_fffffff007ff5c88:
// 0xfffffff007ff5c88: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5c8c
_n51_wifi_core_code_fffffff007ff5c8c:
// 0xfffffff007ff5c8c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff5c90
_n51_wifi_core_code_fffffff007ff5c90:
// 0xfffffff007ff5c90: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff5c94
_n51_wifi_core_code_fffffff007ff5c94:
// 0xfffffff007ff5c94: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff5c98
_n51_wifi_core_code_fffffff007ff5c98:
// 0xfffffff007ff5c98: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff5c9c
_n51_wifi_core_code_fffffff007ff5c9c:
// 0xfffffff007ff5c9c: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff5ca0
_n51_wifi_core_code_fffffff007ff5ca0:
// 0xfffffff007ff5ca0: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff5ca4
_n51_wifi_core_code_fffffff007ff5ca4:
// 0xfffffff007ff5ca4: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff5ca8
_n51_wifi_core_code_fffffff007ff5ca8:
// 0xfffffff007ff5ca8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff5cac
_n51_wifi_core_code_fffffff007ff5cac:
// 0xfffffff007ff5cac: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff5cb0
_n51_wifi_core_code_fffffff007ff5cb0:
// 0xfffffff007ff5cb0: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff5cb4
_n51_wifi_core_code_fffffff007ff5cb4:
// 0xfffffff007ff5cb4: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff5cb8
_n51_wifi_core_code_fffffff007ff5cb8:
// 0xfffffff007ff5cb8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5cbc
_n51_wifi_core_code_fffffff007ff5cbc:
// 0xfffffff007ff5cbc: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff5cc0
_n51_wifi_core_code_fffffff007ff5cc0:
// 0xfffffff007ff5cc0: mov w8, #0x1a23
mov w8, #0x1a23
.globl _n51_wifi_core_code_fffffff007ff5cc4
_n51_wifi_core_code_fffffff007ff5cc4:
// 0xfffffff007ff5cc4: ldrb w8, [x19, x8]
add x8, x8, #32
ldrb w8, [x19, x8]
.globl _n51_wifi_core_code_fffffff007ff5cc8
_n51_wifi_core_code_fffffff007ff5cc8:
// 0xfffffff007ff5cc8: tbz w8, #3, #0xfffffff007ff5d0c
tbz w8, #3, _n51_wifi_core_code_fffffff007ff5d0c
.globl _n51_wifi_core_code_fffffff007ff5ccc
_n51_wifi_core_code_fffffff007ff5ccc:
// 0xfffffff007ff5ccc: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff5cd0
_n51_wifi_core_code_fffffff007ff5cd0:
// 0xfffffff007ff5cd0: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5cd4
_n51_wifi_core_code_fffffff007ff5cd4:
// 0xfffffff007ff5cd4: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5cd8
_n51_wifi_core_code_fffffff007ff5cd8:
// 0xfffffff007ff5cd8: add x1, x1, #0xd7b
adrp x1, L_n51_core_startup_string_fffffff007249d7b@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249d7b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5cdc
_n51_wifi_core_code_fffffff007ff5cdc:
// 0xfffffff007ff5cdc: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff5ce0
_n51_wifi_core_code_fffffff007ff5ce0:
// 0xfffffff007ff5ce0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5ce4
_n51_wifi_core_code_fffffff007ff5ce4:
// 0xfffffff007ff5ce4: cbz x0, #0xfffffff007ff5d0c
cbz x0, _n51_wifi_core_code_fffffff007ff5d0c
.globl _n51_wifi_core_code_fffffff007ff5ce8
_n51_wifi_core_code_fffffff007ff5ce8:
// 0xfffffff007ff5ce8: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff5cec
_n51_wifi_core_code_fffffff007ff5cec:
// 0xfffffff007ff5cec: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5cf0
_n51_wifi_core_code_fffffff007ff5cf0:
// 0xfffffff007ff5cf0: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff5cf4
_n51_wifi_core_code_fffffff007ff5cf4:
// 0xfffffff007ff5cf4: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5cf8
_n51_wifi_core_code_fffffff007ff5cf8:
// 0xfffffff007ff5cf8: cbz x0, #0xfffffff007ff5d0c
cbz x0, _n51_wifi_core_code_fffffff007ff5d0c
.globl _n51_wifi_core_code_fffffff007ff5cfc
_n51_wifi_core_code_fffffff007ff5cfc:
// 0xfffffff007ff5cfc: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff5d00
_n51_wifi_core_code_fffffff007ff5d00:
// 0xfffffff007ff5d00: ldr x0, [x19, #0xa88]
ldr x0, [x19, #2728]
.globl _n51_wifi_core_code_fffffff007ff5d04
_n51_wifi_core_code_fffffff007ff5d04:
// 0xfffffff007ff5d04: bl #0xfffffff007ff05a0
bl _n51_wifi_core_code_fffffff007ff05a0
.globl _n51_wifi_core_code_fffffff007ff5d08
_n51_wifi_core_code_fffffff007ff5d08:
// 0xfffffff007ff5d08: b #0xfffffff007ff5d70
b _n51_wifi_core_code_fffffff007ff5d70
.globl _n51_wifi_core_code_fffffff007ff5d0c
_n51_wifi_core_code_fffffff007ff5d0c:
// 0xfffffff007ff5d0c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff5d10
_n51_wifi_core_code_fffffff007ff5d10:
// 0xfffffff007ff5d10: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5d14
_n51_wifi_core_code_fffffff007ff5d14:
// 0xfffffff007ff5d14: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5d18
_n51_wifi_core_code_fffffff007ff5d18:
// 0xfffffff007ff5d18: add x1, x1, #0xd98
adrp x1, L_n51_core_startup_string_fffffff007249d98@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249d98@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5d1c
_n51_wifi_core_code_fffffff007ff5d1c:
// 0xfffffff007ff5d1c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff5d20
_n51_wifi_core_code_fffffff007ff5d20:
// 0xfffffff007ff5d20: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5d24
_n51_wifi_core_code_fffffff007ff5d24:
// 0xfffffff007ff5d24: cbz x0, #0xfffffff007ff5d60
cbz x0, _n51_wifi_core_code_fffffff007ff5d60
.globl _n51_wifi_core_code_fffffff007ff5d28
_n51_wifi_core_code_fffffff007ff5d28:
// 0xfffffff007ff5d28: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff5d2c
_n51_wifi_core_code_fffffff007ff5d2c:
// 0xfffffff007ff5d2c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5d30
_n51_wifi_core_code_fffffff007ff5d30:
// 0xfffffff007ff5d30: ldr x1, [x8, #0x538]
adrp x1, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5d34
_n51_wifi_core_code_fffffff007ff5d34:
// 0xfffffff007ff5d34: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5d38
_n51_wifi_core_code_fffffff007ff5d38:
// 0xfffffff007ff5d38: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff007ff5d3c
_n51_wifi_core_code_fffffff007ff5d3c:
// 0xfffffff007ff5d3c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5d40
_n51_wifi_core_code_fffffff007ff5d40:
// 0xfffffff007ff5d40: ldr x8, [x8, #0x80]
ldr x8, [x8, #136]
.globl _n51_wifi_core_code_fffffff007ff5d44
_n51_wifi_core_code_fffffff007ff5d44:
// 0xfffffff007ff5d44: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5d48
_n51_wifi_core_code_fffffff007ff5d48:
// 0xfffffff007ff5d48: str w0, [x19, #0xe24]
str w0, [x19, #3652]
.globl _n51_wifi_core_code_fffffff007ff5d4c
_n51_wifi_core_code_fffffff007ff5d4c:
// 0xfffffff007ff5d4c: ldr x24, [x19, #0x1db0]
ldr x24, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff5d50
_n51_wifi_core_code_fffffff007ff5d50:
// 0xfffffff007ff5d50: ldr x8, [x24, #0x138]
ldr x8, [x24, #0x138]
.globl _n51_wifi_core_code_fffffff007ff5d54
_n51_wifi_core_code_fffffff007ff5d54:
// 0xfffffff007ff5d54: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff5d58
_n51_wifi_core_code_fffffff007ff5d58:
// 0xfffffff007ff5d58: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff5d5c
_n51_wifi_core_code_fffffff007ff5d5c:
// 0xfffffff007ff5d5c: b.ge #0xfffffff007ff7064
b.ge _n51_wifi_core_code_fffffff007ff7064
.globl _n51_wifi_core_code_fffffff007ff5d60
_n51_wifi_core_code_fffffff007ff5d60:
// 0xfffffff007ff5d60: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff5d64
_n51_wifi_core_code_fffffff007ff5d64:
// 0xfffffff007ff5d64: bl #0xfffffff00800f658
bl _n51_wifi_core_code_fffffff00800f658
.globl _n51_wifi_core_code_fffffff007ff5d68
_n51_wifi_core_code_fffffff007ff5d68:
// 0xfffffff007ff5d68: cbz w0, #0xfffffff007ff5dac
cbz w0, _n51_wifi_core_code_fffffff007ff5dac
.globl _n51_wifi_core_code_fffffff007ff5d6c
_n51_wifi_core_code_fffffff007ff5d6c:
// 0xfffffff007ff5d6c: add w22, w22, #0x16
add w22, w22, #0x16
.globl _n51_wifi_core_code_fffffff007ff5d70
_n51_wifi_core_code_fffffff007ff5d70:
// 0xfffffff007ff5d70: ldur x8, [x29, #-0x60]
ldur x8, [x29, #-0x60]
.globl _n51_wifi_core_code_fffffff007ff5d74
_n51_wifi_core_code_fffffff007ff5d74:
// 0xfffffff007ff5d74: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ff5d78
_n51_wifi_core_code_fffffff007ff5d78:
// 0xfffffff007ff5d78: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5d7c
_n51_wifi_core_code_fffffff007ff5d7c:
// 0xfffffff007ff5d7c: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007ff5d80
_n51_wifi_core_code_fffffff007ff5d80:
// 0xfffffff007ff5d80: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff007ff5d84
_n51_wifi_core_code_fffffff007ff5d84:
// 0xfffffff007ff5d84: b.ne #0xfffffff007ff733c
b.ne _n51_wifi_core_code_fffffff007ff733c
.globl _n51_wifi_core_code_fffffff007ff5d88
_n51_wifi_core_code_fffffff007ff5d88:
// 0xfffffff007ff5d88: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff5d8c
_n51_wifi_core_code_fffffff007ff5d8c:
// 0xfffffff007ff5d8c: ldp x29, x30, [sp, #0x1c0]
ldp x29, x30, [sp, #0x1c0]
.globl _n51_wifi_core_code_fffffff007ff5d90
_n51_wifi_core_code_fffffff007ff5d90:
// 0xfffffff007ff5d90: ldp x20, x19, [sp, #0x1b0]
ldp x20, x19, [sp, #0x1b0]
.globl _n51_wifi_core_code_fffffff007ff5d94
_n51_wifi_core_code_fffffff007ff5d94:
// 0xfffffff007ff5d94: ldp x22, x21, [sp, #0x1a0]
ldp x22, x21, [sp, #0x1a0]
.globl _n51_wifi_core_code_fffffff007ff5d98
_n51_wifi_core_code_fffffff007ff5d98:
// 0xfffffff007ff5d98: ldp x24, x23, [sp, #0x190]
ldp x24, x23, [sp, #0x190]
.globl _n51_wifi_core_code_fffffff007ff5d9c
_n51_wifi_core_code_fffffff007ff5d9c:
// 0xfffffff007ff5d9c: ldp x26, x25, [sp, #0x180]
ldp x26, x25, [sp, #0x180]
.globl _n51_wifi_core_code_fffffff007ff5da0
_n51_wifi_core_code_fffffff007ff5da0:
// 0xfffffff007ff5da0: ldp x28, x27, [sp, #0x170]
ldp x28, x27, [sp, #0x170]
.globl _n51_wifi_core_code_fffffff007ff5da4
_n51_wifi_core_code_fffffff007ff5da4:
// 0xfffffff007ff5da4: add sp, sp, #0x1d0
add sp, sp, #0x1d0
.globl _n51_wifi_core_code_fffffff007ff5da8
_n51_wifi_core_code_fffffff007ff5da8:
// 0xfffffff007ff5da8: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff5dac
_n51_wifi_core_code_fffffff007ff5dac:
// 0xfffffff007ff5dac: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff5db0
_n51_wifi_core_code_fffffff007ff5db0:
// 0xfffffff007ff5db0: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5db4
_n51_wifi_core_code_fffffff007ff5db4:
// 0xfffffff007ff5db4: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5db8
_n51_wifi_core_code_fffffff007ff5db8:
// 0xfffffff007ff5db8: add x1, x1, #0xdeb
adrp x1, L_n51_core_startup_string_fffffff007249deb@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249deb@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5dbc
_n51_wifi_core_code_fffffff007ff5dbc:
// 0xfffffff007ff5dbc: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff5dc0
_n51_wifi_core_code_fffffff007ff5dc0:
// 0xfffffff007ff5dc0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5dc4
_n51_wifi_core_code_fffffff007ff5dc4:
// 0xfffffff007ff5dc4: cbz x0, #0xfffffff007ff602c
cbz x0, _n51_wifi_core_code_fffffff007ff602c
.globl _n51_wifi_core_code_fffffff007ff5dc8
_n51_wifi_core_code_fffffff007ff5dc8:
// 0xfffffff007ff5dc8: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff5dcc
_n51_wifi_core_code_fffffff007ff5dcc:
// 0xfffffff007ff5dcc: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5dd0
_n51_wifi_core_code_fffffff007ff5dd0:
// 0xfffffff007ff5dd0: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff5dd4
_n51_wifi_core_code_fffffff007ff5dd4:
// 0xfffffff007ff5dd4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5dd8
_n51_wifi_core_code_fffffff007ff5dd8:
// 0xfffffff007ff5dd8: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5ddc
_n51_wifi_core_code_fffffff007ff5ddc:
// 0xfffffff007ff5ddc: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5de0
_n51_wifi_core_code_fffffff007ff5de0:
// 0xfffffff007ff5de0: add x1, x1, #0xe06
adrp x1, L_n51_core_startup_string_fffffff007249e06@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249e06@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5de4
_n51_wifi_core_code_fffffff007ff5de4:
// 0xfffffff007ff5de4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5de8
_n51_wifi_core_code_fffffff007ff5de8:
// 0xfffffff007ff5de8: cbz x0, #0xfffffff007ff5e1c
cbz x0, _n51_wifi_core_code_fffffff007ff5e1c
.globl _n51_wifi_core_code_fffffff007ff5dec
_n51_wifi_core_code_fffffff007ff5dec:
// 0xfffffff007ff5dec: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff5df0
_n51_wifi_core_code_fffffff007ff5df0:
// 0xfffffff007ff5df0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5df4
_n51_wifi_core_code_fffffff007ff5df4:
// 0xfffffff007ff5df4: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5df8
_n51_wifi_core_code_fffffff007ff5df8:
// 0xfffffff007ff5df8: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5dfc
_n51_wifi_core_code_fffffff007ff5dfc:
// 0xfffffff007ff5dfc: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff5e00
_n51_wifi_core_code_fffffff007ff5e00:
// 0xfffffff007ff5e00: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5e04
_n51_wifi_core_code_fffffff007ff5e04:
// 0xfffffff007ff5e04: cbz x0, #0xfffffff007ff5e1c
cbz x0, _n51_wifi_core_code_fffffff007ff5e1c
.globl _n51_wifi_core_code_fffffff007ff5e08
_n51_wifi_core_code_fffffff007ff5e08:
// 0xfffffff007ff5e08: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5e0c
_n51_wifi_core_code_fffffff007ff5e0c:
// 0xfffffff007ff5e0c: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff5e10
_n51_wifi_core_code_fffffff007ff5e10:
// 0xfffffff007ff5e10: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5e14
_n51_wifi_core_code_fffffff007ff5e14:
// 0xfffffff007ff5e14: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007ff5e18
_n51_wifi_core_code_fffffff007ff5e18:
// 0xfffffff007ff5e18: str w0, [x19, #0x16b0]
str w0, [x19, #5840]
.globl _n51_wifi_core_code_fffffff007ff5e1c
_n51_wifi_core_code_fffffff007ff5e1c:
// 0xfffffff007ff5e1c: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff5e20
_n51_wifi_core_code_fffffff007ff5e20:
// 0xfffffff007ff5e20: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5e24
_n51_wifi_core_code_fffffff007ff5e24:
// 0xfffffff007ff5e24: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5e28
_n51_wifi_core_code_fffffff007ff5e28:
// 0xfffffff007ff5e28: add x1, x1, #0xe28
adrp x1, L_n51_core_startup_string_fffffff007249e28@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249e28@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5e2c
_n51_wifi_core_code_fffffff007ff5e2c:
// 0xfffffff007ff5e2c: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff5e30
_n51_wifi_core_code_fffffff007ff5e30:
// 0xfffffff007ff5e30: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5e34
_n51_wifi_core_code_fffffff007ff5e34:
// 0xfffffff007ff5e34: cbz x0, #0xfffffff007ff5f50
cbz x0, _n51_wifi_core_code_fffffff007ff5f50
.globl _n51_wifi_core_code_fffffff007ff5e38
_n51_wifi_core_code_fffffff007ff5e38:
// 0xfffffff007ff5e38: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff5e3c
_n51_wifi_core_code_fffffff007ff5e3c:
// 0xfffffff007ff5e3c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5e40
_n51_wifi_core_code_fffffff007ff5e40:
// 0xfffffff007ff5e40: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5e44
_n51_wifi_core_code_fffffff007ff5e44:
// 0xfffffff007ff5e44: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5e48
_n51_wifi_core_code_fffffff007ff5e48:
// 0xfffffff007ff5e48: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff5e4c
_n51_wifi_core_code_fffffff007ff5e4c:
// 0xfffffff007ff5e4c: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5e50
_n51_wifi_core_code_fffffff007ff5e50:
// 0xfffffff007ff5e50: cbz x0, #0xfffffff007ff5f50
cbz x0, _n51_wifi_core_code_fffffff007ff5f50
.globl _n51_wifi_core_code_fffffff007ff5e54
_n51_wifi_core_code_fffffff007ff5e54:
// 0xfffffff007ff5e54: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5e58
_n51_wifi_core_code_fffffff007ff5e58:
// 0xfffffff007ff5e58: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff5e5c
_n51_wifi_core_code_fffffff007ff5e5c:
// 0xfffffff007ff5e5c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5e60
_n51_wifi_core_code_fffffff007ff5e60:
// 0xfffffff007ff5e60: mov w8, #0x16a8
mov w8, #0x16a8
.globl _n51_wifi_core_code_fffffff007ff5e64
_n51_wifi_core_code_fffffff007ff5e64:
// 0xfffffff007ff5e64: add x25, x19, x8
add x25, x19, x8
add x25, x25, #32
.globl _n51_wifi_core_code_fffffff007ff5e68
_n51_wifi_core_code_fffffff007ff5e68:
// 0xfffffff007ff5e68: str w0, [x19, #0x16a8]
str w0, [x19, #5832]
.globl _n51_wifi_core_code_fffffff007ff5e6c
_n51_wifi_core_code_fffffff007ff5e6c:
// 0xfffffff007ff5e6c: str wzr, [x19, #0x16ac]
str wzr, [x19, #5836]
.globl _n51_wifi_core_code_fffffff007ff5e70
_n51_wifi_core_code_fffffff007ff5e70:
// 0xfffffff007ff5e70: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff5e74
_n51_wifi_core_code_fffffff007ff5e74:
// 0xfffffff007ff5e74: adr x1, #0xfffffff008027790
adrp x1, _n51_wifi_core_code_fffffff008027790@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008027790@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5e78
_n51_wifi_core_code_fffffff007ff5e78:
// 0xfffffff007ff5e78: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5e7c
_n51_wifi_core_code_fffffff007ff5e7c:
// 0xfffffff007ff5e7c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff5e80
_n51_wifi_core_code_fffffff007ff5e80:
// 0xfffffff007ff5e80: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff5e84
_n51_wifi_core_code_fffffff007ff5e84:
// 0xfffffff007ff5e84: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff5e88
_n51_wifi_core_code_fffffff007ff5e88:
// 0xfffffff007ff5e88: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff5e8c
_n51_wifi_core_code_fffffff007ff5e8c:
// 0xfffffff007ff5e8c: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff5e90
_n51_wifi_core_code_fffffff007ff5e90:
// 0xfffffff007ff5e90: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff5e94
_n51_wifi_core_code_fffffff007ff5e94:
// 0xfffffff007ff5e94: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff5e98
_n51_wifi_core_code_fffffff007ff5e98:
// 0xfffffff007ff5e98: mov x2, x25
mov x2, x25
.globl _n51_wifi_core_code_fffffff007ff5e9c
_n51_wifi_core_code_fffffff007ff5e9c:
// 0xfffffff007ff5e9c: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff5ea0
_n51_wifi_core_code_fffffff007ff5ea0:
// 0xfffffff007ff5ea0: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff5ea4
_n51_wifi_core_code_fffffff007ff5ea4:
// 0xfffffff007ff5ea4: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff5ea8
_n51_wifi_core_code_fffffff007ff5ea8:
// 0xfffffff007ff5ea8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5eac
_n51_wifi_core_code_fffffff007ff5eac:
// 0xfffffff007ff5eac: ldr x8, [x19, #0x1ba0]
ldr x8, [x19, #7104]
.globl _n51_wifi_core_code_fffffff007ff5eb0
_n51_wifi_core_code_fffffff007ff5eb0:
// 0xfffffff007ff5eb0: cbz x8, #0xfffffff007ff5f4c
cbz x8, _n51_wifi_core_code_fffffff007ff5f4c
.globl _n51_wifi_core_code_fffffff007ff5eb4
_n51_wifi_core_code_fffffff007ff5eb4:
// 0xfffffff007ff5eb4: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007ff5eb8
_n51_wifi_core_code_fffffff007ff5eb8:
// 0xfffffff007ff5eb8: ldr w9, [x25]
ldr w9, [x25]
.globl _n51_wifi_core_code_fffffff007ff5ebc
_n51_wifi_core_code_fffffff007ff5ebc:
// 0xfffffff007ff5ebc: str w9, [x8, #0x9bc]
str w9, [x8, #2500]
.globl _n51_wifi_core_code_fffffff007ff5ec0
_n51_wifi_core_code_fffffff007ff5ec0:
// 0xfffffff007ff5ec0: b #0xfffffff007ff5f50
b _n51_wifi_core_code_fffffff007ff5f50
.globl _n51_wifi_core_code_fffffff007ff5ec4
_n51_wifi_core_code_fffffff007ff5ec4:
// 0xfffffff007ff5ec4: ldr w9, [x19, #0x2580]
ldr w9, [x19, #9632]
.globl _n51_wifi_core_code_fffffff007ff5ec8
_n51_wifi_core_code_fffffff007ff5ec8:
// 0xfffffff007ff5ec8: cmn w9, #1
cmn w9, #1
.globl _n51_wifi_core_code_fffffff007ff5ecc
_n51_wifi_core_code_fffffff007ff5ecc:
// 0xfffffff007ff5ecc: b.eq #0xfffffff007ff5c24
b.eq _n51_wifi_core_code_fffffff007ff5c24
.globl _n51_wifi_core_code_fffffff007ff5ed0
_n51_wifi_core_code_fffffff007ff5ed0:
// 0xfffffff007ff5ed0: ldr w9, [x19, #0x2584]
ldr w9, [x19, #9636]
.globl _n51_wifi_core_code_fffffff007ff5ed4
_n51_wifi_core_code_fffffff007ff5ed4:
// 0xfffffff007ff5ed4: cmn w9, #1
cmn w9, #1
.globl _n51_wifi_core_code_fffffff007ff5ed8
_n51_wifi_core_code_fffffff007ff5ed8:
// 0xfffffff007ff5ed8: b.eq #0xfffffff007ff5c24
b.eq _n51_wifi_core_code_fffffff007ff5c24
.globl _n51_wifi_core_code_fffffff007ff5edc
_n51_wifi_core_code_fffffff007ff5edc:
// 0xfffffff007ff5edc: mov x9, #0
mov x9, #0
.globl _n51_wifi_core_code_fffffff007ff5ee0
_n51_wifi_core_code_fffffff007ff5ee0:
// 0xfffffff007ff5ee0: ldr x10, [x19, #0xa78]
ldr x10, [x19, #2712]
.globl _n51_wifi_core_code_fffffff007ff5ee4
_n51_wifi_core_code_fffffff007ff5ee4:
// 0xfffffff007ff5ee4: add x10, x10, #0x302
add x10, x10, #0x302
.globl _n51_wifi_core_code_fffffff007ff5ee8
_n51_wifi_core_code_fffffff007ff5ee8:
// 0xfffffff007ff5ee8: ldrb w11, [x10, x9]
ldrb w11, [x10, x9]
.globl _n51_wifi_core_code_fffffff007ff5eec
_n51_wifi_core_code_fffffff007ff5eec:
// 0xfffffff007ff5eec: cmp w11, #2
cmp w11, #2
.globl _n51_wifi_core_code_fffffff007ff5ef0
_n51_wifi_core_code_fffffff007ff5ef0:
// 0xfffffff007ff5ef0: b.eq #0xfffffff007ff5f04
b.eq _n51_wifi_core_code_fffffff007ff5f04
.globl _n51_wifi_core_code_fffffff007ff5ef4
_n51_wifi_core_code_fffffff007ff5ef4:
// 0xfffffff007ff5ef4: add x9, x9, #1
add x9, x9, #1
.globl _n51_wifi_core_code_fffffff007ff5ef8
_n51_wifi_core_code_fffffff007ff5ef8:
// 0xfffffff007ff5ef8: cmp x9, #4
cmp x9, #4
.globl _n51_wifi_core_code_fffffff007ff5efc
_n51_wifi_core_code_fffffff007ff5efc:
// 0xfffffff007ff5efc: b.ls #0xfffffff007ff5ee8
b.ls _n51_wifi_core_code_fffffff007ff5ee8
.globl _n51_wifi_core_code_fffffff007ff5f00
_n51_wifi_core_code_fffffff007ff5f00:
// 0xfffffff007ff5f00: b #0xfffffff007ff5c24
b _n51_wifi_core_code_fffffff007ff5c24
.globl _n51_wifi_core_code_fffffff007ff5f04
_n51_wifi_core_code_fffffff007ff5f04:
// 0xfffffff007ff5f04: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff007ff5f08
_n51_wifi_core_code_fffffff007ff5f08:
// 0xfffffff007ff5f08: strb w9, [x8]
strb w9, [x8]
.globl _n51_wifi_core_code_fffffff007ff5f0c
_n51_wifi_core_code_fffffff007ff5f0c:
// 0xfffffff007ff5f0c: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff5f10
_n51_wifi_core_code_fffffff007ff5f10:
// 0xfffffff007ff5f10: adr x1, #0xfffffff008027704
adrp x1, _n51_wifi_core_code_fffffff008027704@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008027704@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5f14
_n51_wifi_core_code_fffffff007ff5f14:
// 0xfffffff007ff5f14: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5f18
_n51_wifi_core_code_fffffff007ff5f18:
// 0xfffffff007ff5f18: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff5f1c
_n51_wifi_core_code_fffffff007ff5f1c:
// 0xfffffff007ff5f1c: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff5f20
_n51_wifi_core_code_fffffff007ff5f20:
// 0xfffffff007ff5f20: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff5f24
_n51_wifi_core_code_fffffff007ff5f24:
// 0xfffffff007ff5f24: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff5f28
_n51_wifi_core_code_fffffff007ff5f28:
// 0xfffffff007ff5f28: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff5f2c
_n51_wifi_core_code_fffffff007ff5f2c:
// 0xfffffff007ff5f2c: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff5f30
_n51_wifi_core_code_fffffff007ff5f30:
// 0xfffffff007ff5f30: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff5f34
_n51_wifi_core_code_fffffff007ff5f34:
// 0xfffffff007ff5f34: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff5f38
_n51_wifi_core_code_fffffff007ff5f38:
// 0xfffffff007ff5f38: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff5f3c
_n51_wifi_core_code_fffffff007ff5f3c:
// 0xfffffff007ff5f3c: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff5f40
_n51_wifi_core_code_fffffff007ff5f40:
// 0xfffffff007ff5f40: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff5f44
_n51_wifi_core_code_fffffff007ff5f44:
// 0xfffffff007ff5f44: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5f48
_n51_wifi_core_code_fffffff007ff5f48:
// 0xfffffff007ff5f48: b #0xfffffff007ff5c24
b _n51_wifi_core_code_fffffff007ff5c24
.globl _n51_wifi_core_code_fffffff007ff5f4c
_n51_wifi_core_code_fffffff007ff5f4c:
// 0xfffffff007ff5f4c: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007ff5f50
_n51_wifi_core_code_fffffff007ff5f50:
// 0xfffffff007ff5f50: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff5f54
_n51_wifi_core_code_fffffff007ff5f54:
// 0xfffffff007ff5f54: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff5f58
_n51_wifi_core_code_fffffff007ff5f58:
// 0xfffffff007ff5f58: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff5f5c
_n51_wifi_core_code_fffffff007ff5f5c:
// 0xfffffff007ff5f5c: add x1, x1, #0xe44
adrp x1, L_n51_core_startup_string_fffffff007249e44@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249e44@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff5f60
_n51_wifi_core_code_fffffff007ff5f60:
// 0xfffffff007ff5f60: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff5f64
_n51_wifi_core_code_fffffff007ff5f64:
// 0xfffffff007ff5f64: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5f68
_n51_wifi_core_code_fffffff007ff5f68:
// 0xfffffff007ff5f68: cbz x0, #0xfffffff007ff602c
cbz x0, _n51_wifi_core_code_fffffff007ff602c
.globl _n51_wifi_core_code_fffffff007ff5f6c
_n51_wifi_core_code_fffffff007ff5f6c:
// 0xfffffff007ff5f6c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff5f70
_n51_wifi_core_code_fffffff007ff5f70:
// 0xfffffff007ff5f70: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5f74
_n51_wifi_core_code_fffffff007ff5f74:
// 0xfffffff007ff5f74: ldr x1, [x8, #0x928]
adrp x1, __ZN6OSData10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN6OSData10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5f78
_n51_wifi_core_code_fffffff007ff5f78:
// 0xfffffff007ff5f78: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff5f7c
_n51_wifi_core_code_fffffff007ff5f7c:
// 0xfffffff007ff5f7c: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff5f80
_n51_wifi_core_code_fffffff007ff5f80:
// 0xfffffff007ff5f80: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5f84
_n51_wifi_core_code_fffffff007ff5f84:
// 0xfffffff007ff5f84: cbz x0, #0xfffffff007ff602c
cbz x0, _n51_wifi_core_code_fffffff007ff602c
.globl _n51_wifi_core_code_fffffff007ff5f88
_n51_wifi_core_code_fffffff007ff5f88:
// 0xfffffff007ff5f88: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff5f8c
_n51_wifi_core_code_fffffff007ff5f8c:
// 0xfffffff007ff5f8c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5f90
_n51_wifi_core_code_fffffff007ff5f90:
// 0xfffffff007ff5f90: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff5f94
_n51_wifi_core_code_fffffff007ff5f94:
// 0xfffffff007ff5f94: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5f98
_n51_wifi_core_code_fffffff007ff5f98:
// 0xfffffff007ff5f98: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff5f9c
_n51_wifi_core_code_fffffff007ff5f9c:
// 0xfffffff007ff5f9c: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff5fa0
_n51_wifi_core_code_fffffff007ff5fa0:
// 0xfffffff007ff5fa0: cmp w0, #6
cmp w0, #6
.globl _n51_wifi_core_code_fffffff007ff5fa4
_n51_wifi_core_code_fffffff007ff5fa4:
// 0xfffffff007ff5fa4: b.ne #0xfffffff007ff602c
b.ne _n51_wifi_core_code_fffffff007ff602c
.globl _n51_wifi_core_code_fffffff007ff5fa8
_n51_wifi_core_code_fffffff007ff5fa8:
// 0xfffffff007ff5fa8: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff5fac
_n51_wifi_core_code_fffffff007ff5fac:
// 0xfffffff007ff5fac: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff007ff5fb0
_n51_wifi_core_code_fffffff007ff5fb0:
// 0xfffffff007ff5fb0: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff007ff5fb4
_n51_wifi_core_code_fffffff007ff5fb4:
// 0xfffffff007ff5fb4: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff5fb8
_n51_wifi_core_code_fffffff007ff5fb8:
// 0xfffffff007ff5fb8: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff5fbc
_n51_wifi_core_code_fffffff007ff5fbc:
// 0xfffffff007ff5fbc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff5fc0
_n51_wifi_core_code_fffffff007ff5fc0:
// 0xfffffff007ff5fc0: cbz x0, #0xfffffff007ff6028
cbz x0, _n51_wifi_core_code_fffffff007ff6028
.globl _n51_wifi_core_code_fffffff007ff5fc4
_n51_wifi_core_code_fffffff007ff5fc4:
// 0xfffffff007ff5fc4: ldr w8, [x0]
ldr w8, [x0]
.globl _n51_wifi_core_code_fffffff007ff5fc8
_n51_wifi_core_code_fffffff007ff5fc8:
// 0xfffffff007ff5fc8: ldrh w9, [x0, #4]
ldrh w9, [x0, #4]
.globl _n51_wifi_core_code_fffffff007ff5fcc
_n51_wifi_core_code_fffffff007ff5fcc:
// 0xfffffff007ff5fcc: strh w9, [x19, #0x16b8]
strh w9, [x19, #5848]
.globl _n51_wifi_core_code_fffffff007ff5fd0
_n51_wifi_core_code_fffffff007ff5fd0:
// 0xfffffff007ff5fd0: str w8, [x19, #0x16b4]
str w8, [x19, #5844]
.globl _n51_wifi_core_code_fffffff007ff5fd4
_n51_wifi_core_code_fffffff007ff5fd4:
// 0xfffffff007ff5fd4: ldr w8, [x19, #0x16b0]
ldr w8, [x19, #5840]
.globl _n51_wifi_core_code_fffffff007ff5fd8
_n51_wifi_core_code_fffffff007ff5fd8:
// 0xfffffff007ff5fd8: cbz w8, #0xfffffff007ff6028
cbz w8, _n51_wifi_core_code_fffffff007ff6028
.globl _n51_wifi_core_code_fffffff007ff5fdc
_n51_wifi_core_code_fffffff007ff5fdc:
// 0xfffffff007ff5fdc: ldr w8, [x19, #0x16a8]
ldr w8, [x19, #5832]
.globl _n51_wifi_core_code_fffffff007ff5fe0
_n51_wifi_core_code_fffffff007ff5fe0:
// 0xfffffff007ff5fe0: cbz w8, #0xfffffff007ff6028
cbz w8, _n51_wifi_core_code_fffffff007ff6028
.globl _n51_wifi_core_code_fffffff007ff5fe4
_n51_wifi_core_code_fffffff007ff5fe4:
// 0xfffffff007ff5fe4: mov w8, #0x16b4
mov w8, #0x16b4
.globl _n51_wifi_core_code_fffffff007ff5fe8
_n51_wifi_core_code_fffffff007ff5fe8:
// 0xfffffff007ff5fe8: add x23, x19, x8
add x23, x19, x8
add x23, x23, #32
.globl _n51_wifi_core_code_fffffff007ff5fec
_n51_wifi_core_code_fffffff007ff5fec:
// 0xfffffff007ff5fec: ldr x24, [x19, #0xad0]
ldr x24, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff5ff0
_n51_wifi_core_code_fffffff007ff5ff0:
// 0xfffffff007ff5ff0: adr x1, #0xfffffff008027878
adrp x1, _n51_wifi_core_code_fffffff008027878@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008027878@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff5ff4
_n51_wifi_core_code_fffffff007ff5ff4:
// 0xfffffff007ff5ff4: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff5ff8
_n51_wifi_core_code_fffffff007ff5ff8:
// 0xfffffff007ff5ff8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff5ffc
_n51_wifi_core_code_fffffff007ff5ffc:
// 0xfffffff007ff5ffc: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff6000
_n51_wifi_core_code_fffffff007ff6000:
// 0xfffffff007ff6000: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6004
_n51_wifi_core_code_fffffff007ff6004:
// 0xfffffff007ff6004: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6008
_n51_wifi_core_code_fffffff007ff6008:
// 0xfffffff007ff6008: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff600c
_n51_wifi_core_code_fffffff007ff600c:
// 0xfffffff007ff600c: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6010
_n51_wifi_core_code_fffffff007ff6010:
// 0xfffffff007ff6010: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff6014
_n51_wifi_core_code_fffffff007ff6014:
// 0xfffffff007ff6014: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff6018
_n51_wifi_core_code_fffffff007ff6018:
// 0xfffffff007ff6018: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff601c
_n51_wifi_core_code_fffffff007ff601c:
// 0xfffffff007ff601c: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6020
_n51_wifi_core_code_fffffff007ff6020:
// 0xfffffff007ff6020: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6024
_n51_wifi_core_code_fffffff007ff6024:
// 0xfffffff007ff6024: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6028
_n51_wifi_core_code_fffffff007ff6028:
// 0xfffffff007ff6028: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007ff602c
_n51_wifi_core_code_fffffff007ff602c:
// 0xfffffff007ff602c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6030
_n51_wifi_core_code_fffffff007ff6030:
// 0xfffffff007ff6030: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6034
_n51_wifi_core_code_fffffff007ff6034:
// 0xfffffff007ff6034: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff6038
_n51_wifi_core_code_fffffff007ff6038:
// 0xfffffff007ff6038: add x1, x1, #0xe65
adrp x1, L_n51_core_startup_string_fffffff007249e65@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249e65@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff603c
_n51_wifi_core_code_fffffff007ff603c:
// 0xfffffff007ff603c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6040
_n51_wifi_core_code_fffffff007ff6040:
// 0xfffffff007ff6040: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6044
_n51_wifi_core_code_fffffff007ff6044:
// 0xfffffff007ff6044: cbz x0, #0xfffffff007ff6068
cbz x0, _n51_wifi_core_code_fffffff007ff6068
.globl _n51_wifi_core_code_fffffff007ff6048
_n51_wifi_core_code_fffffff007ff6048:
// 0xfffffff007ff6048: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff604c
_n51_wifi_core_code_fffffff007ff604c:
// 0xfffffff007ff604c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6050
_n51_wifi_core_code_fffffff007ff6050:
// 0xfffffff007ff6050: ldr x1, [x8, #0x538]
adrp x1, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6054
_n51_wifi_core_code_fffffff007ff6054:
// 0xfffffff007ff6054: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6058
_n51_wifi_core_code_fffffff007ff6058:
// 0xfffffff007ff6058: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff605c
_n51_wifi_core_code_fffffff007ff605c:
// 0xfffffff007ff605c: ldr x8, [x8, #0x80]
ldr x8, [x8, #136]
.globl _n51_wifi_core_code_fffffff007ff6060
_n51_wifi_core_code_fffffff007ff6060:
// 0xfffffff007ff6060: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6064
_n51_wifi_core_code_fffffff007ff6064:
// 0xfffffff007ff6064: str w0, [x19, #0xe28]
str w0, [x19, #3656]
.globl _n51_wifi_core_code_fffffff007ff6068
_n51_wifi_core_code_fffffff007ff6068:
// 0xfffffff007ff6068: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff606c
_n51_wifi_core_code_fffffff007ff606c:
// 0xfffffff007ff606c: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6070
_n51_wifi_core_code_fffffff007ff6070:
// 0xfffffff007ff6070: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff6074
_n51_wifi_core_code_fffffff007ff6074:
// 0xfffffff007ff6074: add x1, x1, #0xe81
adrp x1, L_n51_core_startup_string_fffffff007249e81@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249e81@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6078
_n51_wifi_core_code_fffffff007ff6078:
// 0xfffffff007ff6078: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff607c
_n51_wifi_core_code_fffffff007ff607c:
// 0xfffffff007ff607c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6080
_n51_wifi_core_code_fffffff007ff6080:
// 0xfffffff007ff6080: cbz x0, #0xfffffff007ff6094
cbz x0, _n51_wifi_core_code_fffffff007ff6094
.globl _n51_wifi_core_code_fffffff007ff6084
_n51_wifi_core_code_fffffff007ff6084:
// 0xfffffff007ff6084: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6088
_n51_wifi_core_code_fffffff007ff6088:
// 0xfffffff007ff6088: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff007ff608c
_n51_wifi_core_code_fffffff007ff608c:
// 0xfffffff007ff608c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6090
_n51_wifi_core_code_fffffff007ff6090:
// 0xfffffff007ff6090: bl #0xfffffff008027960
bl _n51_wifi_core_code_fffffff008027960
.globl _n51_wifi_core_code_fffffff007ff6094
_n51_wifi_core_code_fffffff007ff6094:
// 0xfffffff007ff6094: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6098
_n51_wifi_core_code_fffffff007ff6098:
// 0xfffffff007ff6098: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff609c
_n51_wifi_core_code_fffffff007ff609c:
// 0xfffffff007ff609c: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff60a0
_n51_wifi_core_code_fffffff007ff60a0:
// 0xfffffff007ff60a0: add x1, x1, #0xe9b
adrp x1, L_n51_core_startup_string_fffffff007249e9b@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249e9b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff60a4
_n51_wifi_core_code_fffffff007ff60a4:
// 0xfffffff007ff60a4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff60a8
_n51_wifi_core_code_fffffff007ff60a8:
// 0xfffffff007ff60a8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff60ac
_n51_wifi_core_code_fffffff007ff60ac:
// 0xfffffff007ff60ac: cbz x0, #0xfffffff007ff60c0
cbz x0, _n51_wifi_core_code_fffffff007ff60c0
.globl _n51_wifi_core_code_fffffff007ff60b0
_n51_wifi_core_code_fffffff007ff60b0:
// 0xfffffff007ff60b0: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff60b4
_n51_wifi_core_code_fffffff007ff60b4:
// 0xfffffff007ff60b4: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff007ff60b8
_n51_wifi_core_code_fffffff007ff60b8:
// 0xfffffff007ff60b8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff60bc
_n51_wifi_core_code_fffffff007ff60bc:
// 0xfffffff007ff60bc: bl #0xfffffff008027b78
bl _n51_wifi_core_code_fffffff008027b78
.globl _n51_wifi_core_code_fffffff007ff60c0
_n51_wifi_core_code_fffffff007ff60c0:
// 0xfffffff007ff60c0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff60c4
_n51_wifi_core_code_fffffff007ff60c4:
// 0xfffffff007ff60c4: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff60c8
_n51_wifi_core_code_fffffff007ff60c8:
// 0xfffffff007ff60c8: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff60cc
_n51_wifi_core_code_fffffff007ff60cc:
// 0xfffffff007ff60cc: add x1, x1, #0xebb
adrp x1, L_n51_core_startup_string_fffffff007249ebb@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249ebb@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff60d0
_n51_wifi_core_code_fffffff007ff60d0:
// 0xfffffff007ff60d0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff60d4
_n51_wifi_core_code_fffffff007ff60d4:
// 0xfffffff007ff60d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff60d8
_n51_wifi_core_code_fffffff007ff60d8:
// 0xfffffff007ff60d8: cbz x0, #0xfffffff007ff60f0
cbz x0, _n51_wifi_core_code_fffffff007ff60f0
.globl _n51_wifi_core_code_fffffff007ff60dc
_n51_wifi_core_code_fffffff007ff60dc:
// 0xfffffff007ff60dc: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff60e0
_n51_wifi_core_code_fffffff007ff60e0:
// 0xfffffff007ff60e0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff60e4
_n51_wifi_core_code_fffffff007ff60e4:
// 0xfffffff007ff60e4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff60e8
_n51_wifi_core_code_fffffff007ff60e8:
// 0xfffffff007ff60e8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff60ec
_n51_wifi_core_code_fffffff007ff60ec:
// 0xfffffff007ff60ec: b.ge #0xfffffff007ff70b4
b.ge _n51_wifi_core_code_fffffff007ff70b4
.globl _n51_wifi_core_code_fffffff007ff60f0
_n51_wifi_core_code_fffffff007ff60f0:
// 0xfffffff007ff60f0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff60f4
_n51_wifi_core_code_fffffff007ff60f4:
// 0xfffffff007ff60f4: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff60f8
_n51_wifi_core_code_fffffff007ff60f8:
// 0xfffffff007ff60f8: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff60fc
_n51_wifi_core_code_fffffff007ff60fc:
// 0xfffffff007ff60fc: add x1, x1, #0xf54
adrp x1, L_n51_core_startup_string_fffffff007249f54@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249f54@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6100
_n51_wifi_core_code_fffffff007ff6100:
// 0xfffffff007ff6100: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6104
_n51_wifi_core_code_fffffff007ff6104:
// 0xfffffff007ff6104: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6108
_n51_wifi_core_code_fffffff007ff6108:
// 0xfffffff007ff6108: cbz x0, #0xfffffff007ff611c
cbz x0, _n51_wifi_core_code_fffffff007ff611c
.globl _n51_wifi_core_code_fffffff007ff610c
_n51_wifi_core_code_fffffff007ff610c:
// 0xfffffff007ff610c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6110
_n51_wifi_core_code_fffffff007ff6110:
// 0xfffffff007ff6110: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff007ff6114
_n51_wifi_core_code_fffffff007ff6114:
// 0xfffffff007ff6114: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6118
_n51_wifi_core_code_fffffff007ff6118:
// 0xfffffff007ff6118: bl #0xfffffff008027f54
bl _n51_wifi_core_code_fffffff008027f54
.globl _n51_wifi_core_code_fffffff007ff611c
_n51_wifi_core_code_fffffff007ff611c:
// 0xfffffff007ff611c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6120
_n51_wifi_core_code_fffffff007ff6120:
// 0xfffffff007ff6120: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6124
_n51_wifi_core_code_fffffff007ff6124:
// 0xfffffff007ff6124: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff6128
_n51_wifi_core_code_fffffff007ff6128:
// 0xfffffff007ff6128: add x1, x1, #0xf6d
adrp x1, L_n51_core_startup_string_fffffff007249f6d@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249f6d@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff612c
_n51_wifi_core_code_fffffff007ff612c:
// 0xfffffff007ff612c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6130
_n51_wifi_core_code_fffffff007ff6130:
// 0xfffffff007ff6130: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6134
_n51_wifi_core_code_fffffff007ff6134:
// 0xfffffff007ff6134: cbz x0, #0xfffffff007ff6148
cbz x0, _n51_wifi_core_code_fffffff007ff6148
.globl _n51_wifi_core_code_fffffff007ff6138
_n51_wifi_core_code_fffffff007ff6138:
// 0xfffffff007ff6138: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff613c
_n51_wifi_core_code_fffffff007ff613c:
// 0xfffffff007ff613c: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff007ff6140
_n51_wifi_core_code_fffffff007ff6140:
// 0xfffffff007ff6140: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6144
_n51_wifi_core_code_fffffff007ff6144:
// 0xfffffff007ff6144: bl #0xfffffff00802876c
bl _n51_wifi_core_code_fffffff00802876c
.globl _n51_wifi_core_code_fffffff007ff6148
_n51_wifi_core_code_fffffff007ff6148:
// 0xfffffff007ff6148: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff614c
_n51_wifi_core_code_fffffff007ff614c:
// 0xfffffff007ff614c: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6150
_n51_wifi_core_code_fffffff007ff6150:
// 0xfffffff007ff6150: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff6154
_n51_wifi_core_code_fffffff007ff6154:
// 0xfffffff007ff6154: add x1, x1, #0xf87
adrp x1, L_n51_core_startup_string_fffffff007249f87@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249f87@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6158
_n51_wifi_core_code_fffffff007ff6158:
// 0xfffffff007ff6158: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff615c
_n51_wifi_core_code_fffffff007ff615c:
// 0xfffffff007ff615c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6160
_n51_wifi_core_code_fffffff007ff6160:
// 0xfffffff007ff6160: cbz x0, #0xfffffff007ff61c4
cbz x0, _n51_wifi_core_code_fffffff007ff61c4
.globl _n51_wifi_core_code_fffffff007ff6164
_n51_wifi_core_code_fffffff007ff6164:
// 0xfffffff007ff6164: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff6168
_n51_wifi_core_code_fffffff007ff6168:
// 0xfffffff007ff6168: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff616c
_n51_wifi_core_code_fffffff007ff616c:
// 0xfffffff007ff616c: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6170
_n51_wifi_core_code_fffffff007ff6170:
// 0xfffffff007ff6170: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6174
_n51_wifi_core_code_fffffff007ff6174:
// 0xfffffff007ff6174: cbz x0, #0xfffffff007ff61c4
cbz x0, _n51_wifi_core_code_fffffff007ff61c4
.globl _n51_wifi_core_code_fffffff007ff6178
_n51_wifi_core_code_fffffff007ff6178:
// 0xfffffff007ff6178: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff617c
_n51_wifi_core_code_fffffff007ff617c:
// 0xfffffff007ff617c: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff6180
_n51_wifi_core_code_fffffff007ff6180:
// 0xfffffff007ff6180: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6184
_n51_wifi_core_code_fffffff007ff6184:
// 0xfffffff007ff6184: str w0, [x19, #0x1a48]
str w0, [x19, #6760]
.globl _n51_wifi_core_code_fffffff007ff6188
_n51_wifi_core_code_fffffff007ff6188:
// 0xfffffff007ff6188: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff618c
_n51_wifi_core_code_fffffff007ff618c:
// 0xfffffff007ff618c: mov w1, #0xb58
mov w1, #0xb58
.globl _n51_wifi_core_code_fffffff007ff6190
_n51_wifi_core_code_fffffff007ff6190:
// 0xfffffff007ff6190: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff6194
_n51_wifi_core_code_fffffff007ff6194:
// 0xfffffff007ff6194: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6198
_n51_wifi_core_code_fffffff007ff6198:
// 0xfffffff007ff6198: bl #0xfffffff007bd8c2c
add x1, x1, #80
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff619c
_n51_wifi_core_code_fffffff007ff619c:
// 0xfffffff007ff619c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff61a0
_n51_wifi_core_code_fffffff007ff61a0:
// 0xfffffff007ff61a0: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff61a4
_n51_wifi_core_code_fffffff007ff61a4:
// 0xfffffff007ff61a4: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff61a8
_n51_wifi_core_code_fffffff007ff61a8:
// 0xfffffff007ff61a8: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff61ac
_n51_wifi_core_code_fffffff007ff61ac:
// 0xfffffff007ff61ac: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff61b0
_n51_wifi_core_code_fffffff007ff61b0:
// 0xfffffff007ff61b0: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff61b4
_n51_wifi_core_code_fffffff007ff61b4:
// 0xfffffff007ff61b4: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff61b8
_n51_wifi_core_code_fffffff007ff61b8:
// 0xfffffff007ff61b8: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff61bc
_n51_wifi_core_code_fffffff007ff61bc:
// 0xfffffff007ff61bc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff61c0
_n51_wifi_core_code_fffffff007ff61c0:
// 0xfffffff007ff61c0: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff61c4
_n51_wifi_core_code_fffffff007ff61c4:
// 0xfffffff007ff61c4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff61c8
_n51_wifi_core_code_fffffff007ff61c8:
// 0xfffffff007ff61c8: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff61cc
_n51_wifi_core_code_fffffff007ff61cc:
// 0xfffffff007ff61cc: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff61d0
_n51_wifi_core_code_fffffff007ff61d0:
// 0xfffffff007ff61d0: add x1, x1, #0xf9b
adrp x1, L_n51_core_startup_string_fffffff007249f9b@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249f9b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff61d4
_n51_wifi_core_code_fffffff007ff61d4:
// 0xfffffff007ff61d4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff61d8
_n51_wifi_core_code_fffffff007ff61d8:
// 0xfffffff007ff61d8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff61dc
_n51_wifi_core_code_fffffff007ff61dc:
// 0xfffffff007ff61dc: cbz x0, #0xfffffff007ff6240
cbz x0, _n51_wifi_core_code_fffffff007ff6240
.globl _n51_wifi_core_code_fffffff007ff61e0
_n51_wifi_core_code_fffffff007ff61e0:
// 0xfffffff007ff61e0: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff61e4
_n51_wifi_core_code_fffffff007ff61e4:
// 0xfffffff007ff61e4: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff61e8
_n51_wifi_core_code_fffffff007ff61e8:
// 0xfffffff007ff61e8: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff61ec
_n51_wifi_core_code_fffffff007ff61ec:
// 0xfffffff007ff61ec: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff61f0
_n51_wifi_core_code_fffffff007ff61f0:
// 0xfffffff007ff61f0: cbz x0, #0xfffffff007ff6240
cbz x0, _n51_wifi_core_code_fffffff007ff6240
.globl _n51_wifi_core_code_fffffff007ff61f4
_n51_wifi_core_code_fffffff007ff61f4:
// 0xfffffff007ff61f4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff61f8
_n51_wifi_core_code_fffffff007ff61f8:
// 0xfffffff007ff61f8: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff61fc
_n51_wifi_core_code_fffffff007ff61fc:
// 0xfffffff007ff61fc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6200
_n51_wifi_core_code_fffffff007ff6200:
// 0xfffffff007ff6200: str w0, [x19, #0x1a4c]
str w0, [x19, #6764]
.globl _n51_wifi_core_code_fffffff007ff6204
_n51_wifi_core_code_fffffff007ff6204:
// 0xfffffff007ff6204: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6208
_n51_wifi_core_code_fffffff007ff6208:
// 0xfffffff007ff6208: mov w1, #0xb60
mov w1, #0xb60
.globl _n51_wifi_core_code_fffffff007ff620c
_n51_wifi_core_code_fffffff007ff620c:
// 0xfffffff007ff620c: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff6210
_n51_wifi_core_code_fffffff007ff6210:
// 0xfffffff007ff6210: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6214
_n51_wifi_core_code_fffffff007ff6214:
// 0xfffffff007ff6214: bl #0xfffffff007bd8c2c
add x1, x1, #80
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6218
_n51_wifi_core_code_fffffff007ff6218:
// 0xfffffff007ff6218: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff621c
_n51_wifi_core_code_fffffff007ff621c:
// 0xfffffff007ff621c: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff6220
_n51_wifi_core_code_fffffff007ff6220:
// 0xfffffff007ff6220: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6224
_n51_wifi_core_code_fffffff007ff6224:
// 0xfffffff007ff6224: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff6228
_n51_wifi_core_code_fffffff007ff6228:
// 0xfffffff007ff6228: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff622c
_n51_wifi_core_code_fffffff007ff622c:
// 0xfffffff007ff622c: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6230
_n51_wifi_core_code_fffffff007ff6230:
// 0xfffffff007ff6230: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6234
_n51_wifi_core_code_fffffff007ff6234:
// 0xfffffff007ff6234: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6238
_n51_wifi_core_code_fffffff007ff6238:
// 0xfffffff007ff6238: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff623c
_n51_wifi_core_code_fffffff007ff623c:
// 0xfffffff007ff623c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6240
_n51_wifi_core_code_fffffff007ff6240:
// 0xfffffff007ff6240: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6244
_n51_wifi_core_code_fffffff007ff6244:
// 0xfffffff007ff6244: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6248
_n51_wifi_core_code_fffffff007ff6248:
// 0xfffffff007ff6248: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff624c
_n51_wifi_core_code_fffffff007ff624c:
// 0xfffffff007ff624c: add x1, x1, #0xfaf
adrp x1, L_n51_core_startup_string_fffffff007249faf@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249faf@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6250
_n51_wifi_core_code_fffffff007ff6250:
// 0xfffffff007ff6250: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6254
_n51_wifi_core_code_fffffff007ff6254:
// 0xfffffff007ff6254: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6258
_n51_wifi_core_code_fffffff007ff6258:
// 0xfffffff007ff6258: cbz x0, #0xfffffff007ff62bc
cbz x0, _n51_wifi_core_code_fffffff007ff62bc
.globl _n51_wifi_core_code_fffffff007ff625c
_n51_wifi_core_code_fffffff007ff625c:
// 0xfffffff007ff625c: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff6260
_n51_wifi_core_code_fffffff007ff6260:
// 0xfffffff007ff6260: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6264
_n51_wifi_core_code_fffffff007ff6264:
// 0xfffffff007ff6264: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6268
_n51_wifi_core_code_fffffff007ff6268:
// 0xfffffff007ff6268: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff626c
_n51_wifi_core_code_fffffff007ff626c:
// 0xfffffff007ff626c: cbz x0, #0xfffffff007ff62bc
cbz x0, _n51_wifi_core_code_fffffff007ff62bc
.globl _n51_wifi_core_code_fffffff007ff6270
_n51_wifi_core_code_fffffff007ff6270:
// 0xfffffff007ff6270: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6274
_n51_wifi_core_code_fffffff007ff6274:
// 0xfffffff007ff6274: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff6278
_n51_wifi_core_code_fffffff007ff6278:
// 0xfffffff007ff6278: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff627c
_n51_wifi_core_code_fffffff007ff627c:
// 0xfffffff007ff627c: str w0, [x19, #0x1a50]
str w0, [x19, #6768]
.globl _n51_wifi_core_code_fffffff007ff6280
_n51_wifi_core_code_fffffff007ff6280:
// 0xfffffff007ff6280: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6284
_n51_wifi_core_code_fffffff007ff6284:
// 0xfffffff007ff6284: mov w1, #0xb68
mov w1, #0xb68
.globl _n51_wifi_core_code_fffffff007ff6288
_n51_wifi_core_code_fffffff007ff6288:
// 0xfffffff007ff6288: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff628c
_n51_wifi_core_code_fffffff007ff628c:
// 0xfffffff007ff628c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6290
_n51_wifi_core_code_fffffff007ff6290:
// 0xfffffff007ff6290: bl #0xfffffff007bd8c2c
add x1, x1, #80
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6294
_n51_wifi_core_code_fffffff007ff6294:
// 0xfffffff007ff6294: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6298
_n51_wifi_core_code_fffffff007ff6298:
// 0xfffffff007ff6298: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff629c
_n51_wifi_core_code_fffffff007ff629c:
// 0xfffffff007ff629c: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff62a0
_n51_wifi_core_code_fffffff007ff62a0:
// 0xfffffff007ff62a0: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff62a4
_n51_wifi_core_code_fffffff007ff62a4:
// 0xfffffff007ff62a4: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff62a8
_n51_wifi_core_code_fffffff007ff62a8:
// 0xfffffff007ff62a8: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff62ac
_n51_wifi_core_code_fffffff007ff62ac:
// 0xfffffff007ff62ac: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff62b0
_n51_wifi_core_code_fffffff007ff62b0:
// 0xfffffff007ff62b0: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff62b4
_n51_wifi_core_code_fffffff007ff62b4:
// 0xfffffff007ff62b4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff62b8
_n51_wifi_core_code_fffffff007ff62b8:
// 0xfffffff007ff62b8: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff62bc
_n51_wifi_core_code_fffffff007ff62bc:
// 0xfffffff007ff62bc: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff62c0
_n51_wifi_core_code_fffffff007ff62c0:
// 0xfffffff007ff62c0: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff62c4
_n51_wifi_core_code_fffffff007ff62c4:
// 0xfffffff007ff62c4: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff62c8
_n51_wifi_core_code_fffffff007ff62c8:
// 0xfffffff007ff62c8: add x1, x1, #0xfc5
adrp x1, L_n51_core_startup_string_fffffff007249fc5@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249fc5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff62cc
_n51_wifi_core_code_fffffff007ff62cc:
// 0xfffffff007ff62cc: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff62d0
_n51_wifi_core_code_fffffff007ff62d0:
// 0xfffffff007ff62d0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff62d4
_n51_wifi_core_code_fffffff007ff62d4:
// 0xfffffff007ff62d4: cbz x0, #0xfffffff007ff6438
cbz x0, _n51_wifi_core_code_fffffff007ff6438
.globl _n51_wifi_core_code_fffffff007ff62d8
_n51_wifi_core_code_fffffff007ff62d8:
// 0xfffffff007ff62d8: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff62dc
_n51_wifi_core_code_fffffff007ff62dc:
// 0xfffffff007ff62dc: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff62e0
_n51_wifi_core_code_fffffff007ff62e0:
// 0xfffffff007ff62e0: cbz x0, #0xfffffff007ff6424
cbz x0, _n51_wifi_core_code_fffffff007ff6424
.globl _n51_wifi_core_code_fffffff007ff62e4
_n51_wifi_core_code_fffffff007ff62e4:
// 0xfffffff007ff62e4: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff62e8
_n51_wifi_core_code_fffffff007ff62e8:
// 0xfffffff007ff62e8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff62ec
_n51_wifi_core_code_fffffff007ff62ec:
// 0xfffffff007ff62ec: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff62f0
_n51_wifi_core_code_fffffff007ff62f0:
// 0xfffffff007ff62f0: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff62f4
_n51_wifi_core_code_fffffff007ff62f4:
// 0xfffffff007ff62f4: add x1, x1, #0xfd3
adrp x1, L_n51_core_startup_string_fffffff007249fd3@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249fd3@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff62f8
_n51_wifi_core_code_fffffff007ff62f8:
// 0xfffffff007ff62f8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff62fc
_n51_wifi_core_code_fffffff007ff62fc:
// 0xfffffff007ff62fc: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff007ff6300
_n51_wifi_core_code_fffffff007ff6300:
// 0xfffffff007ff6300: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff6304
_n51_wifi_core_code_fffffff007ff6304:
// 0xfffffff007ff6304: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6308
_n51_wifi_core_code_fffffff007ff6308:
// 0xfffffff007ff6308: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff630c
_n51_wifi_core_code_fffffff007ff630c:
// 0xfffffff007ff630c: add x1, x1, #0xfe7
adrp x1, L_n51_core_startup_string_fffffff007249fe7@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249fe7@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6310
_n51_wifi_core_code_fffffff007ff6310:
// 0xfffffff007ff6310: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff6314
_n51_wifi_core_code_fffffff007ff6314:
// 0xfffffff007ff6314: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6318
_n51_wifi_core_code_fffffff007ff6318:
// 0xfffffff007ff6318: cbz x25, #0xfffffff007ff6438
cbz x25, _n51_wifi_core_code_fffffff007ff6438
.globl _n51_wifi_core_code_fffffff007ff631c
_n51_wifi_core_code_fffffff007ff631c:
// 0xfffffff007ff631c: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff6320
_n51_wifi_core_code_fffffff007ff6320:
// 0xfffffff007ff6320: cbz x0, #0xfffffff007ff6438
cbz x0, _n51_wifi_core_code_fffffff007ff6438
.globl _n51_wifi_core_code_fffffff007ff6324
_n51_wifi_core_code_fffffff007ff6324:
// 0xfffffff007ff6324: mov w8, #0x1a5c
mov w8, #0x1a5c
.globl _n51_wifi_core_code_fffffff007ff6328
_n51_wifi_core_code_fffffff007ff6328:
// 0xfffffff007ff6328: add x0, x19, x8
add x0, x19, x8
add x0, x0, #32
.globl _n51_wifi_core_code_fffffff007ff632c
_n51_wifi_core_code_fffffff007ff632c:
// 0xfffffff007ff632c: mov w2, #0xa
mov w2, #0xa
.globl _n51_wifi_core_code_fffffff007ff6330
_n51_wifi_core_code_fffffff007ff6330:
// 0xfffffff007ff6330: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff6334
_n51_wifi_core_code_fffffff007ff6334:
// 0xfffffff007ff6334: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007ff6338
_n51_wifi_core_code_fffffff007ff6338:
// 0xfffffff007ff6338: ldr x8, [x25]
ldr x8, [x25]
.globl _n51_wifi_core_code_fffffff007ff633c
_n51_wifi_core_code_fffffff007ff633c:
// 0xfffffff007ff633c: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff6340
_n51_wifi_core_code_fffffff007ff6340:
// 0xfffffff007ff6340: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff007ff6344
_n51_wifi_core_code_fffffff007ff6344:
// 0xfffffff007ff6344: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6348
_n51_wifi_core_code_fffffff007ff6348:
// 0xfffffff007ff6348: strh w0, [x19, #0x1a5c]
strh w0, [x19, #6780]
.globl _n51_wifi_core_code_fffffff007ff634c
_n51_wifi_core_code_fffffff007ff634c:
// 0xfffffff007ff634c: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff6350
_n51_wifi_core_code_fffffff007ff6350:
// 0xfffffff007ff6350: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff007ff6354
_n51_wifi_core_code_fffffff007ff6354:
// 0xfffffff007ff6354: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff6358
_n51_wifi_core_code_fffffff007ff6358:
// 0xfffffff007ff6358: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff635c
_n51_wifi_core_code_fffffff007ff635c:
// 0xfffffff007ff635c: cmp w0, #1
cmp w0, #1
.globl _n51_wifi_core_code_fffffff007ff6360
_n51_wifi_core_code_fffffff007ff6360:
// 0xfffffff007ff6360: b.lt #0xfffffff007ff63cc
b.lt _n51_wifi_core_code_fffffff007ff63cc
.globl _n51_wifi_core_code_fffffff007ff6364
_n51_wifi_core_code_fffffff007ff6364:
// 0xfffffff007ff6364: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6368
_n51_wifi_core_code_fffffff007ff6368:
// 0xfffffff007ff6368: mov w25, #0
mov w25, #0
.globl _n51_wifi_core_code_fffffff007ff636c
_n51_wifi_core_code_fffffff007ff636c:
// 0xfffffff007ff636c: mov w27, #1
mov w27, #1
.globl _n51_wifi_core_code_fffffff007ff6370
_n51_wifi_core_code_fffffff007ff6370:
// 0xfffffff007ff6370: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff6374
_n51_wifi_core_code_fffffff007ff6374:
// 0xfffffff007ff6374: ldr x8, [x8, #0x110]
ldr x8, [x8, #280]
.globl _n51_wifi_core_code_fffffff007ff6378
_n51_wifi_core_code_fffffff007ff6378:
// 0xfffffff007ff6378: mov x1, x25
mov x1, x25
.globl _n51_wifi_core_code_fffffff007ff637c
_n51_wifi_core_code_fffffff007ff637c:
// 0xfffffff007ff637c: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff6380
_n51_wifi_core_code_fffffff007ff6380:
// 0xfffffff007ff6380: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6384
_n51_wifi_core_code_fffffff007ff6384:
// 0xfffffff007ff6384: cbz x0, #0xfffffff007ff63c0
cbz x0, _n51_wifi_core_code_fffffff007ff63c0
.globl _n51_wifi_core_code_fffffff007ff6388
_n51_wifi_core_code_fffffff007ff6388:
// 0xfffffff007ff6388: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff007ff638c
_n51_wifi_core_code_fffffff007ff638c:
// 0xfffffff007ff638c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6390
_n51_wifi_core_code_fffffff007ff6390:
// 0xfffffff007ff6390: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff6394
_n51_wifi_core_code_fffffff007ff6394:
// 0xfffffff007ff6394: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6398
_n51_wifi_core_code_fffffff007ff6398:
// 0xfffffff007ff6398: cbz w0, #0xfffffff007ff63c0
cbz w0, _n51_wifi_core_code_fffffff007ff63c0
.globl _n51_wifi_core_code_fffffff007ff639c
_n51_wifi_core_code_fffffff007ff639c:
// 0xfffffff007ff639c: ldr x8, [x26]
ldr x8, [x26]
.globl _n51_wifi_core_code_fffffff007ff63a0
_n51_wifi_core_code_fffffff007ff63a0:
// 0xfffffff007ff63a0: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff63a4
_n51_wifi_core_code_fffffff007ff63a4:
// 0xfffffff007ff63a4: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff007ff63a8
_n51_wifi_core_code_fffffff007ff63a8:
// 0xfffffff007ff63a8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff63ac
_n51_wifi_core_code_fffffff007ff63ac:
// 0xfffffff007ff63ac: sub w8, w0, #1
sub w8, w0, #1
.globl _n51_wifi_core_code_fffffff007ff63b0
_n51_wifi_core_code_fffffff007ff63b0:
// 0xfffffff007ff63b0: lsl w8, w27, w8
lsl w8, w27, w8
.globl _n51_wifi_core_code_fffffff007ff63b4
_n51_wifi_core_code_fffffff007ff63b4:
// 0xfffffff007ff63b4: ldrh w9, [x19, #0x1a5e]
ldrh w9, [x19, #6782]
.globl _n51_wifi_core_code_fffffff007ff63b8
_n51_wifi_core_code_fffffff007ff63b8:
// 0xfffffff007ff63b8: orr w8, w9, w8
orr w8, w9, w8
.globl _n51_wifi_core_code_fffffff007ff63bc
_n51_wifi_core_code_fffffff007ff63bc:
// 0xfffffff007ff63bc: strh w8, [x19, #0x1a5e]
strh w8, [x19, #6782]
.globl _n51_wifi_core_code_fffffff007ff63c0
_n51_wifi_core_code_fffffff007ff63c0:
// 0xfffffff007ff63c0: add w25, w25, #1
add w25, w25, #1
.globl _n51_wifi_core_code_fffffff007ff63c4
_n51_wifi_core_code_fffffff007ff63c4:
// 0xfffffff007ff63c4: cmp w23, w25
cmp w23, w25
.globl _n51_wifi_core_code_fffffff007ff63c8
_n51_wifi_core_code_fffffff007ff63c8:
// 0xfffffff007ff63c8: b.ne #0xfffffff007ff6370
b.ne _n51_wifi_core_code_fffffff007ff6370
.globl _n51_wifi_core_code_fffffff007ff63cc
_n51_wifi_core_code_fffffff007ff63cc:
// 0xfffffff007ff63cc: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff63d0
_n51_wifi_core_code_fffffff007ff63d0:
// 0xfffffff007ff63d0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff63d4
_n51_wifi_core_code_fffffff007ff63d4:
// 0xfffffff007ff63d4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff63d8
_n51_wifi_core_code_fffffff007ff63d8:
// 0xfffffff007ff63d8: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff63dc
_n51_wifi_core_code_fffffff007ff63dc:
// 0xfffffff007ff63dc: b.ge #0xfffffff007ff70f4
b.ge _n51_wifi_core_code_fffffff007ff70f4
.globl _n51_wifi_core_code_fffffff007ff63e0
_n51_wifi_core_code_fffffff007ff63e0:
// 0xfffffff007ff63e0: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff63e4
_n51_wifi_core_code_fffffff007ff63e4:
// 0xfffffff007ff63e4: mov w1, #0xb78
mov w1, #0xb78
.globl _n51_wifi_core_code_fffffff007ff63e8
_n51_wifi_core_code_fffffff007ff63e8:
// 0xfffffff007ff63e8: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff63ec
_n51_wifi_core_code_fffffff007ff63ec:
// 0xfffffff007ff63ec: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff63f0
_n51_wifi_core_code_fffffff007ff63f0:
// 0xfffffff007ff63f0: bl #0xfffffff007bd8c2c
add x1, x1, #80
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff63f4
_n51_wifi_core_code_fffffff007ff63f4:
// 0xfffffff007ff63f4: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff63f8
_n51_wifi_core_code_fffffff007ff63f8:
// 0xfffffff007ff63f8: mov w8, #0x1a6c
mov w8, #0x1a6c
.globl _n51_wifi_core_code_fffffff007ff63fc
_n51_wifi_core_code_fffffff007ff63fc:
// 0xfffffff007ff63fc: add x2, x19, x8
add x2, x19, x8
add x2, x2, #32
.globl _n51_wifi_core_code_fffffff007ff6400
_n51_wifi_core_code_fffffff007ff6400:
// 0xfffffff007ff6400: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff6404
_n51_wifi_core_code_fffffff007ff6404:
// 0xfffffff007ff6404: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6408
_n51_wifi_core_code_fffffff007ff6408:
// 0xfffffff007ff6408: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff640c
_n51_wifi_core_code_fffffff007ff640c:
// 0xfffffff007ff640c: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6410
_n51_wifi_core_code_fffffff007ff6410:
// 0xfffffff007ff6410: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6414
_n51_wifi_core_code_fffffff007ff6414:
// 0xfffffff007ff6414: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6418
_n51_wifi_core_code_fffffff007ff6418:
// 0xfffffff007ff6418: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff641c
_n51_wifi_core_code_fffffff007ff641c:
// 0xfffffff007ff641c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6420
_n51_wifi_core_code_fffffff007ff6420:
// 0xfffffff007ff6420: b #0xfffffff007ff6438
b _n51_wifi_core_code_fffffff007ff6438
.globl _n51_wifi_core_code_fffffff007ff6424
_n51_wifi_core_code_fffffff007ff6424:
// 0xfffffff007ff6424: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff6428
_n51_wifi_core_code_fffffff007ff6428:
// 0xfffffff007ff6428: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff642c
_n51_wifi_core_code_fffffff007ff642c:
// 0xfffffff007ff642c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff6430
_n51_wifi_core_code_fffffff007ff6430:
// 0xfffffff007ff6430: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff6434
_n51_wifi_core_code_fffffff007ff6434:
// 0xfffffff007ff6434: b.ge #0xfffffff007ff70d4
b.ge _n51_wifi_core_code_fffffff007ff70d4
.globl _n51_wifi_core_code_fffffff007ff6438
_n51_wifi_core_code_fffffff007ff6438:
// 0xfffffff007ff6438: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff643c
_n51_wifi_core_code_fffffff007ff643c:
// 0xfffffff007ff643c: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6440
_n51_wifi_core_code_fffffff007ff6440:
// 0xfffffff007ff6440: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6444
_n51_wifi_core_code_fffffff007ff6444:
// 0xfffffff007ff6444: add x1, x1, #0x5b
adrp x1, L_n51_core_startup_string_fffffff00724a05b@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a05b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6448
_n51_wifi_core_code_fffffff007ff6448:
// 0xfffffff007ff6448: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff644c
_n51_wifi_core_code_fffffff007ff644c:
// 0xfffffff007ff644c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6450
_n51_wifi_core_code_fffffff007ff6450:
// 0xfffffff007ff6450: cbz x0, #0xfffffff007ff6560
cbz x0, _n51_wifi_core_code_fffffff007ff6560
.globl _n51_wifi_core_code_fffffff007ff6454
_n51_wifi_core_code_fffffff007ff6454:
// 0xfffffff007ff6454: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6458
_n51_wifi_core_code_fffffff007ff6458:
// 0xfffffff007ff6458: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff645c
_n51_wifi_core_code_fffffff007ff645c:
// 0xfffffff007ff645c: ldr x1, [x8, #0x368]
adrp x1, __ZN7OSArray10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN7OSArray10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6460
_n51_wifi_core_code_fffffff007ff6460:
// 0xfffffff007ff6460: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6464
_n51_wifi_core_code_fffffff007ff6464:
// 0xfffffff007ff6464: cbz x0, #0xfffffff007ff6560
cbz x0, _n51_wifi_core_code_fffffff007ff6560
.globl _n51_wifi_core_code_fffffff007ff6468
_n51_wifi_core_code_fffffff007ff6468:
// 0xfffffff007ff6468: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff007ff646c
_n51_wifi_core_code_fffffff007ff646c:
// 0xfffffff007ff646c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6470
_n51_wifi_core_code_fffffff007ff6470:
// 0xfffffff007ff6470: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff007ff6474
_n51_wifi_core_code_fffffff007ff6474:
// 0xfffffff007ff6474: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6478
_n51_wifi_core_code_fffffff007ff6478:
// 0xfffffff007ff6478: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff647c
_n51_wifi_core_code_fffffff007ff647c:
// 0xfffffff007ff647c: cmp w0, #0x20
cmp w0, #0x20
.globl _n51_wifi_core_code_fffffff007ff6480
_n51_wifi_core_code_fffffff007ff6480:
// 0xfffffff007ff6480: b.hi #0xfffffff007ff654c
b.hi _n51_wifi_core_code_fffffff007ff654c
.globl _n51_wifi_core_code_fffffff007ff6484
_n51_wifi_core_code_fffffff007ff6484:
// 0xfffffff007ff6484: mov w8, #0x1a68
mov w8, #0x1a68
.globl _n51_wifi_core_code_fffffff007ff6488
_n51_wifi_core_code_fffffff007ff6488:
// 0xfffffff007ff6488: add x23, x19, x8
add x23, x19, x8
add x23, x23, #32
.globl _n51_wifi_core_code_fffffff007ff648c
_n51_wifi_core_code_fffffff007ff648c:
// 0xfffffff007ff648c: str wzr, [x19, #0x1a68]
str wzr, [x19, #6792]
.globl _n51_wifi_core_code_fffffff007ff6490
_n51_wifi_core_code_fffffff007ff6490:
// 0xfffffff007ff6490: cbz w24, #0xfffffff007ff64f8
cbz w24, _n51_wifi_core_code_fffffff007ff64f8
.globl _n51_wifi_core_code_fffffff007ff6494
_n51_wifi_core_code_fffffff007ff6494:
// 0xfffffff007ff6494: mov w26, #0
mov w26, #0
.globl _n51_wifi_core_code_fffffff007ff6498
_n51_wifi_core_code_fffffff007ff6498:
// 0xfffffff007ff6498: mov w28, #1
mov w28, #1
.globl _n51_wifi_core_code_fffffff007ff649c
_n51_wifi_core_code_fffffff007ff649c:
// 0xfffffff007ff649c: ldr x8, [x25]
ldr x8, [x25]
.globl _n51_wifi_core_code_fffffff007ff64a0
_n51_wifi_core_code_fffffff007ff64a0:
// 0xfffffff007ff64a0: ldr x8, [x8, #0x110]
ldr x8, [x8, #280]
.globl _n51_wifi_core_code_fffffff007ff64a4
_n51_wifi_core_code_fffffff007ff64a4:
// 0xfffffff007ff64a4: mov x1, x26
mov x1, x26
.globl _n51_wifi_core_code_fffffff007ff64a8
_n51_wifi_core_code_fffffff007ff64a8:
// 0xfffffff007ff64a8: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff007ff64ac
_n51_wifi_core_code_fffffff007ff64ac:
// 0xfffffff007ff64ac: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff64b0
_n51_wifi_core_code_fffffff007ff64b0:
// 0xfffffff007ff64b0: cbz x0, #0xfffffff007ff64ec
cbz x0, _n51_wifi_core_code_fffffff007ff64ec
.globl _n51_wifi_core_code_fffffff007ff64b4
_n51_wifi_core_code_fffffff007ff64b4:
// 0xfffffff007ff64b4: mov x27, x0
mov x27, x0
.globl _n51_wifi_core_code_fffffff007ff64b8
_n51_wifi_core_code_fffffff007ff64b8:
// 0xfffffff007ff64b8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff64bc
_n51_wifi_core_code_fffffff007ff64bc:
// 0xfffffff007ff64bc: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff64c0
_n51_wifi_core_code_fffffff007ff64c0:
// 0xfffffff007ff64c0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff64c4
_n51_wifi_core_code_fffffff007ff64c4:
// 0xfffffff007ff64c4: cbz w0, #0xfffffff007ff64ec
cbz w0, _n51_wifi_core_code_fffffff007ff64ec
.globl _n51_wifi_core_code_fffffff007ff64c8
_n51_wifi_core_code_fffffff007ff64c8:
// 0xfffffff007ff64c8: ldr x8, [x27]
ldr x8, [x27]
.globl _n51_wifi_core_code_fffffff007ff64cc
_n51_wifi_core_code_fffffff007ff64cc:
// 0xfffffff007ff64cc: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff64d0
_n51_wifi_core_code_fffffff007ff64d0:
// 0xfffffff007ff64d0: mov x0, x27
mov x0, x27
.globl _n51_wifi_core_code_fffffff007ff64d4
_n51_wifi_core_code_fffffff007ff64d4:
// 0xfffffff007ff64d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff64d8
_n51_wifi_core_code_fffffff007ff64d8:
// 0xfffffff007ff64d8: sub w8, w0, #1
sub w8, w0, #1
.globl _n51_wifi_core_code_fffffff007ff64dc
_n51_wifi_core_code_fffffff007ff64dc:
// 0xfffffff007ff64dc: lsl w8, w28, w8
lsl w8, w28, w8
.globl _n51_wifi_core_code_fffffff007ff64e0
_n51_wifi_core_code_fffffff007ff64e0:
// 0xfffffff007ff64e0: ldr w9, [x23]
ldr w9, [x23]
.globl _n51_wifi_core_code_fffffff007ff64e4
_n51_wifi_core_code_fffffff007ff64e4:
// 0xfffffff007ff64e4: orr w8, w8, w9
orr w8, w8, w9
.globl _n51_wifi_core_code_fffffff007ff64e8
_n51_wifi_core_code_fffffff007ff64e8:
// 0xfffffff007ff64e8: str w8, [x23]
str w8, [x23]
.globl _n51_wifi_core_code_fffffff007ff64ec
_n51_wifi_core_code_fffffff007ff64ec:
// 0xfffffff007ff64ec: add w26, w26, #1
add w26, w26, #1
.globl _n51_wifi_core_code_fffffff007ff64f0
_n51_wifi_core_code_fffffff007ff64f0:
// 0xfffffff007ff64f0: cmp w24, w26
cmp w24, w26
.globl _n51_wifi_core_code_fffffff007ff64f4
_n51_wifi_core_code_fffffff007ff64f4:
// 0xfffffff007ff64f4: b.ne #0xfffffff007ff649c
b.ne _n51_wifi_core_code_fffffff007ff649c
.globl _n51_wifi_core_code_fffffff007ff64f8
_n51_wifi_core_code_fffffff007ff64f8:
// 0xfffffff007ff64f8: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff64fc
_n51_wifi_core_code_fffffff007ff64fc:
// 0xfffffff007ff64fc: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff6500
_n51_wifi_core_code_fffffff007ff6500:
// 0xfffffff007ff6500: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff6504
_n51_wifi_core_code_fffffff007ff6504:
// 0xfffffff007ff6504: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff6508
_n51_wifi_core_code_fffffff007ff6508:
// 0xfffffff007ff6508: b.ge #0xfffffff007ff7134
b.ge _n51_wifi_core_code_fffffff007ff7134
.globl _n51_wifi_core_code_fffffff007ff650c
_n51_wifi_core_code_fffffff007ff650c:
// 0xfffffff007ff650c: ldr x24, [x19, #0xad0]
ldr x24, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6510
_n51_wifi_core_code_fffffff007ff6510:
// 0xfffffff007ff6510: mov w1, #0xb80
mov w1, #0xb80
.globl _n51_wifi_core_code_fffffff007ff6514
_n51_wifi_core_code_fffffff007ff6514:
// 0xfffffff007ff6514: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff6518
_n51_wifi_core_code_fffffff007ff6518:
// 0xfffffff007ff6518: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff651c
_n51_wifi_core_code_fffffff007ff651c:
// 0xfffffff007ff651c: bl #0xfffffff007bd8c2c
add x1, x1, #80
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6520
_n51_wifi_core_code_fffffff007ff6520:
// 0xfffffff007ff6520: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6524
_n51_wifi_core_code_fffffff007ff6524:
// 0xfffffff007ff6524: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff6528
_n51_wifi_core_code_fffffff007ff6528:
// 0xfffffff007ff6528: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff652c
_n51_wifi_core_code_fffffff007ff652c:
// 0xfffffff007ff652c: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff6530
_n51_wifi_core_code_fffffff007ff6530:
// 0xfffffff007ff6530: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff6534
_n51_wifi_core_code_fffffff007ff6534:
// 0xfffffff007ff6534: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6538
_n51_wifi_core_code_fffffff007ff6538:
// 0xfffffff007ff6538: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff653c
_n51_wifi_core_code_fffffff007ff653c:
// 0xfffffff007ff653c: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6540
_n51_wifi_core_code_fffffff007ff6540:
// 0xfffffff007ff6540: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6544
_n51_wifi_core_code_fffffff007ff6544:
// 0xfffffff007ff6544: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6548
_n51_wifi_core_code_fffffff007ff6548:
// 0xfffffff007ff6548: b #0xfffffff007ff6560
b _n51_wifi_core_code_fffffff007ff6560
.globl _n51_wifi_core_code_fffffff007ff654c
_n51_wifi_core_code_fffffff007ff654c:
// 0xfffffff007ff654c: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff6550
_n51_wifi_core_code_fffffff007ff6550:
// 0xfffffff007ff6550: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff6554
_n51_wifi_core_code_fffffff007ff6554:
// 0xfffffff007ff6554: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff6558
_n51_wifi_core_code_fffffff007ff6558:
// 0xfffffff007ff6558: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff655c
_n51_wifi_core_code_fffffff007ff655c:
// 0xfffffff007ff655c: b.ge #0xfffffff007ff715c
b.ge _n51_wifi_core_code_fffffff007ff715c
.globl _n51_wifi_core_code_fffffff007ff6560
_n51_wifi_core_code_fffffff007ff6560:
// 0xfffffff007ff6560: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6564
_n51_wifi_core_code_fffffff007ff6564:
// 0xfffffff007ff6564: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6568
_n51_wifi_core_code_fffffff007ff6568:
// 0xfffffff007ff6568: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff656c
_n51_wifi_core_code_fffffff007ff656c:
// 0xfffffff007ff656c: add x1, x1, #0xe0
adrp x1, L_n51_core_startup_string_fffffff00724a0e0@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a0e0@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6570
_n51_wifi_core_code_fffffff007ff6570:
// 0xfffffff007ff6570: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6574
_n51_wifi_core_code_fffffff007ff6574:
// 0xfffffff007ff6574: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6578
_n51_wifi_core_code_fffffff007ff6578:
// 0xfffffff007ff6578: cbz x0, #0xfffffff007ff6688
cbz x0, _n51_wifi_core_code_fffffff007ff6688
.globl _n51_wifi_core_code_fffffff007ff657c
_n51_wifi_core_code_fffffff007ff657c:
// 0xfffffff007ff657c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6580
_n51_wifi_core_code_fffffff007ff6580:
// 0xfffffff007ff6580: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6584
_n51_wifi_core_code_fffffff007ff6584:
// 0xfffffff007ff6584: ldr x1, [x8, #0x368]
adrp x1, __ZN7OSArray10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN7OSArray10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6588
_n51_wifi_core_code_fffffff007ff6588:
// 0xfffffff007ff6588: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff658c
_n51_wifi_core_code_fffffff007ff658c:
// 0xfffffff007ff658c: cbz x0, #0xfffffff007ff6688
cbz x0, _n51_wifi_core_code_fffffff007ff6688
.globl _n51_wifi_core_code_fffffff007ff6590
_n51_wifi_core_code_fffffff007ff6590:
// 0xfffffff007ff6590: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff007ff6594
_n51_wifi_core_code_fffffff007ff6594:
// 0xfffffff007ff6594: mov w8, #0x1a6c
mov w8, #0x1a6c
.globl _n51_wifi_core_code_fffffff007ff6598
_n51_wifi_core_code_fffffff007ff6598:
// 0xfffffff007ff6598: add x24, x19, x8
add x24, x19, x8
add x24, x24, #32
.globl _n51_wifi_core_code_fffffff007ff659c
_n51_wifi_core_code_fffffff007ff659c:
// 0xfffffff007ff659c: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff007ff65a0
_n51_wifi_core_code_fffffff007ff65a0:
// 0xfffffff007ff65a0: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff65a4
_n51_wifi_core_code_fffffff007ff65a4:
// 0xfffffff007ff65a4: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff65a8
_n51_wifi_core_code_fffffff007ff65a8:
// 0xfffffff007ff65a8: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007ff65ac
_n51_wifi_core_code_fffffff007ff65ac:
// 0xfffffff007ff65ac: ldr x8, [x25]
ldr x8, [x25]
.globl _n51_wifi_core_code_fffffff007ff65b0
_n51_wifi_core_code_fffffff007ff65b0:
// 0xfffffff007ff65b0: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff007ff65b4
_n51_wifi_core_code_fffffff007ff65b4:
// 0xfffffff007ff65b4: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff007ff65b8
_n51_wifi_core_code_fffffff007ff65b8:
// 0xfffffff007ff65b8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff65bc
_n51_wifi_core_code_fffffff007ff65bc:
// 0xfffffff007ff65bc: cmp w0, #4
cmp w0, #4
.globl _n51_wifi_core_code_fffffff007ff65c0
_n51_wifi_core_code_fffffff007ff65c0:
// 0xfffffff007ff65c0: b.ne #0xfffffff007ff6670
b.ne _n51_wifi_core_code_fffffff007ff6670
.globl _n51_wifi_core_code_fffffff007ff65c4
_n51_wifi_core_code_fffffff007ff65c4:
// 0xfffffff007ff65c4: mov x23, #0
mov x23, #0
.globl _n51_wifi_core_code_fffffff007ff65c8
_n51_wifi_core_code_fffffff007ff65c8:
// 0xfffffff007ff65c8: mov w8, #0x1a6c
mov w8, #0x1a6c
.globl _n51_wifi_core_code_fffffff007ff65cc
_n51_wifi_core_code_fffffff007ff65cc:
// 0xfffffff007ff65cc: add x27, x19, x8
add x27, x19, x8
add x27, x27, #32
.globl _n51_wifi_core_code_fffffff007ff65d0
_n51_wifi_core_code_fffffff007ff65d0:
// 0xfffffff007ff65d0: ldr x8, [x25]
ldr x8, [x25]
.globl _n51_wifi_core_code_fffffff007ff65d4
_n51_wifi_core_code_fffffff007ff65d4:
// 0xfffffff007ff65d4: ldr x8, [x8, #0x110]
ldr x8, [x8, #280]
.globl _n51_wifi_core_code_fffffff007ff65d8
_n51_wifi_core_code_fffffff007ff65d8:
// 0xfffffff007ff65d8: mov x1, x23
mov x1, x23
.globl _n51_wifi_core_code_fffffff007ff65dc
_n51_wifi_core_code_fffffff007ff65dc:
// 0xfffffff007ff65dc: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff007ff65e0
_n51_wifi_core_code_fffffff007ff65e0:
// 0xfffffff007ff65e0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff65e4
_n51_wifi_core_code_fffffff007ff65e4:
// 0xfffffff007ff65e4: cbz x0, #0xfffffff007ff6610
cbz x0, _n51_wifi_core_code_fffffff007ff6610
.globl _n51_wifi_core_code_fffffff007ff65e8
_n51_wifi_core_code_fffffff007ff65e8:
// 0xfffffff007ff65e8: mov x26, x0
mov x26, x0
.globl _n51_wifi_core_code_fffffff007ff65ec
_n51_wifi_core_code_fffffff007ff65ec:
// 0xfffffff007ff65ec: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff65f0
_n51_wifi_core_code_fffffff007ff65f0:
// 0xfffffff007ff65f0: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff65f4
_n51_wifi_core_code_fffffff007ff65f4:
// 0xfffffff007ff65f4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff65f8
_n51_wifi_core_code_fffffff007ff65f8:
// 0xfffffff007ff65f8: cbz w0, #0xfffffff007ff6610
cbz w0, _n51_wifi_core_code_fffffff007ff6610
.globl _n51_wifi_core_code_fffffff007ff65fc
_n51_wifi_core_code_fffffff007ff65fc:
// 0xfffffff007ff65fc: ldr x8, [x26]
ldr x8, [x26]
.globl _n51_wifi_core_code_fffffff007ff6600
_n51_wifi_core_code_fffffff007ff6600:
// 0xfffffff007ff6600: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff6604
_n51_wifi_core_code_fffffff007ff6604:
// 0xfffffff007ff6604: mov x0, x26
mov x0, x26
.globl _n51_wifi_core_code_fffffff007ff6608
_n51_wifi_core_code_fffffff007ff6608:
// 0xfffffff007ff6608: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff660c
_n51_wifi_core_code_fffffff007ff660c:
// 0xfffffff007ff660c: strh w0, [x27, x23, lsl #1]
strh w0, [x27, x23, lsl #1]
.globl _n51_wifi_core_code_fffffff007ff6610
_n51_wifi_core_code_fffffff007ff6610:
// 0xfffffff007ff6610: add x23, x23, #1
add x23, x23, #1
.globl _n51_wifi_core_code_fffffff007ff6614
_n51_wifi_core_code_fffffff007ff6614:
// 0xfffffff007ff6614: cmp x23, #4
cmp x23, #4
.globl _n51_wifi_core_code_fffffff007ff6618
_n51_wifi_core_code_fffffff007ff6618:
// 0xfffffff007ff6618: b.ne #0xfffffff007ff65d0
b.ne _n51_wifi_core_code_fffffff007ff65d0
.globl _n51_wifi_core_code_fffffff007ff661c
_n51_wifi_core_code_fffffff007ff661c:
// 0xfffffff007ff661c: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff6620
_n51_wifi_core_code_fffffff007ff6620:
// 0xfffffff007ff6620: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff6624
_n51_wifi_core_code_fffffff007ff6624:
// 0xfffffff007ff6624: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff6628
_n51_wifi_core_code_fffffff007ff6628:
// 0xfffffff007ff6628: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff007ff662c
_n51_wifi_core_code_fffffff007ff662c:
// 0xfffffff007ff662c: b.ge #0xfffffff007ff7180
b.ge _n51_wifi_core_code_fffffff007ff7180
.globl _n51_wifi_core_code_fffffff007ff6630
_n51_wifi_core_code_fffffff007ff6630:
// 0xfffffff007ff6630: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6634
_n51_wifi_core_code_fffffff007ff6634:
// 0xfffffff007ff6634: mov w1, #0xb88
mov w1, #0xb88
.globl _n51_wifi_core_code_fffffff007ff6638
_n51_wifi_core_code_fffffff007ff6638:
// 0xfffffff007ff6638: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff663c
_n51_wifi_core_code_fffffff007ff663c:
// 0xfffffff007ff663c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6640
_n51_wifi_core_code_fffffff007ff6640:
// 0xfffffff007ff6640: bl #0xfffffff007bd8c2c
add x1, x1, #80
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6644
_n51_wifi_core_code_fffffff007ff6644:
// 0xfffffff007ff6644: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6648
_n51_wifi_core_code_fffffff007ff6648:
// 0xfffffff007ff6648: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff664c
_n51_wifi_core_code_fffffff007ff664c:
// 0xfffffff007ff664c: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6650
_n51_wifi_core_code_fffffff007ff6650:
// 0xfffffff007ff6650: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff6654
_n51_wifi_core_code_fffffff007ff6654:
// 0xfffffff007ff6654: mov x2, x24
mov x2, x24
.globl _n51_wifi_core_code_fffffff007ff6658
_n51_wifi_core_code_fffffff007ff6658:
// 0xfffffff007ff6658: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff665c
_n51_wifi_core_code_fffffff007ff665c:
// 0xfffffff007ff665c: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6660
_n51_wifi_core_code_fffffff007ff6660:
// 0xfffffff007ff6660: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6664
_n51_wifi_core_code_fffffff007ff6664:
// 0xfffffff007ff6664: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6668
_n51_wifi_core_code_fffffff007ff6668:
// 0xfffffff007ff6668: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff666c
_n51_wifi_core_code_fffffff007ff666c:
// 0xfffffff007ff666c: b #0xfffffff007ff6688
b _n51_wifi_core_code_fffffff007ff6688
.globl _n51_wifi_core_code_fffffff007ff6670
_n51_wifi_core_code_fffffff007ff6670:
// 0xfffffff007ff6670: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ff6674
_n51_wifi_core_code_fffffff007ff6674:
// 0xfffffff007ff6674: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff6678
_n51_wifi_core_code_fffffff007ff6678:
// 0xfffffff007ff6678: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff667c
_n51_wifi_core_code_fffffff007ff667c:
// 0xfffffff007ff667c: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ff6680
_n51_wifi_core_code_fffffff007ff6680:
// 0xfffffff007ff6680: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff007ff6684
_n51_wifi_core_code_fffffff007ff6684:
// 0xfffffff007ff6684: b.ge #0xfffffff007ff71b8
b.ge _n51_wifi_core_code_fffffff007ff71b8
.globl _n51_wifi_core_code_fffffff007ff6688
_n51_wifi_core_code_fffffff007ff6688:
// 0xfffffff007ff6688: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff668c
_n51_wifi_core_code_fffffff007ff668c:
// 0xfffffff007ff668c: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6690
_n51_wifi_core_code_fffffff007ff6690:
// 0xfffffff007ff6690: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6694
_n51_wifi_core_code_fffffff007ff6694:
// 0xfffffff007ff6694: add x1, x1, #0x162
adrp x1, L_n51_core_startup_string_fffffff00724a162@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a162@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6698
_n51_wifi_core_code_fffffff007ff6698:
// 0xfffffff007ff6698: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff669c
_n51_wifi_core_code_fffffff007ff669c:
// 0xfffffff007ff669c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff66a0
_n51_wifi_core_code_fffffff007ff66a0:
// 0xfffffff007ff66a0: cbz x0, #0xfffffff007ff6738
cbz x0, _n51_wifi_core_code_fffffff007ff6738
.globl _n51_wifi_core_code_fffffff007ff66a4
_n51_wifi_core_code_fffffff007ff66a4:
// 0xfffffff007ff66a4: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff66a8
_n51_wifi_core_code_fffffff007ff66a8:
// 0xfffffff007ff66a8: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff66ac
_n51_wifi_core_code_fffffff007ff66ac:
// 0xfffffff007ff66ac: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff66b0
_n51_wifi_core_code_fffffff007ff66b0:
// 0xfffffff007ff66b0: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff66b4
_n51_wifi_core_code_fffffff007ff66b4:
// 0xfffffff007ff66b4: cbz x0, #0xfffffff007ff6738
cbz x0, _n51_wifi_core_code_fffffff007ff6738
.globl _n51_wifi_core_code_fffffff007ff66b8
_n51_wifi_core_code_fffffff007ff66b8:
// 0xfffffff007ff66b8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff66bc
_n51_wifi_core_code_fffffff007ff66bc:
// 0xfffffff007ff66bc: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff66c0
_n51_wifi_core_code_fffffff007ff66c0:
// 0xfffffff007ff66c0: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff66c4
_n51_wifi_core_code_fffffff007ff66c4:
// 0xfffffff007ff66c4: add x1, x1, #0x17c
adrp x1, L_n51_core_startup_string_fffffff00724a17c@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a17c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff66c8
_n51_wifi_core_code_fffffff007ff66c8:
// 0xfffffff007ff66c8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff66cc
_n51_wifi_core_code_fffffff007ff66cc:
// 0xfffffff007ff66cc: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff66d0
_n51_wifi_core_code_fffffff007ff66d0:
// 0xfffffff007ff66d0: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff66d4
_n51_wifi_core_code_fffffff007ff66d4:
// 0xfffffff007ff66d4: cbz x0, #0xfffffff007ff6738
cbz x0, _n51_wifi_core_code_fffffff007ff6738
.globl _n51_wifi_core_code_fffffff007ff66d8
_n51_wifi_core_code_fffffff007ff66d8:
// 0xfffffff007ff66d8: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff66dc
_n51_wifi_core_code_fffffff007ff66dc:
// 0xfffffff007ff66dc: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff66e0
_n51_wifi_core_code_fffffff007ff66e0:
// 0xfffffff007ff66e0: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff66e4
_n51_wifi_core_code_fffffff007ff66e4:
// 0xfffffff007ff66e4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff66e8
_n51_wifi_core_code_fffffff007ff66e8:
// 0xfffffff007ff66e8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff66ec
_n51_wifi_core_code_fffffff007ff66ec:
// 0xfffffff007ff66ec: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff66f0
_n51_wifi_core_code_fffffff007ff66f0:
// 0xfffffff007ff66f0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff66f4
_n51_wifi_core_code_fffffff007ff66f4:
// 0xfffffff007ff66f4: str w0, [sp, #0x70]
str w0, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff66f8
_n51_wifi_core_code_fffffff007ff66f8:
// 0xfffffff007ff66f8: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff66fc
_n51_wifi_core_code_fffffff007ff66fc:
// 0xfffffff007ff66fc: adr x1, #0xfffffff008028868
adrp x1, _n51_wifi_core_code_fffffff008028868@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008028868@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6700
_n51_wifi_core_code_fffffff007ff6700:
// 0xfffffff007ff6700: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6704
_n51_wifi_core_code_fffffff007ff6704:
// 0xfffffff007ff6704: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6708
_n51_wifi_core_code_fffffff007ff6708:
// 0xfffffff007ff6708: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff670c
_n51_wifi_core_code_fffffff007ff670c:
// 0xfffffff007ff670c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6710
_n51_wifi_core_code_fffffff007ff6710:
// 0xfffffff007ff6710: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6714
_n51_wifi_core_code_fffffff007ff6714:
// 0xfffffff007ff6714: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff6718
_n51_wifi_core_code_fffffff007ff6718:
// 0xfffffff007ff6718: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff671c
_n51_wifi_core_code_fffffff007ff671c:
// 0xfffffff007ff671c: add x2, sp, #0x70
add x2, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff6720
_n51_wifi_core_code_fffffff007ff6720:
// 0xfffffff007ff6720: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff6724
_n51_wifi_core_code_fffffff007ff6724:
// 0xfffffff007ff6724: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6728
_n51_wifi_core_code_fffffff007ff6728:
// 0xfffffff007ff6728: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff672c
_n51_wifi_core_code_fffffff007ff672c:
// 0xfffffff007ff672c: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6730
_n51_wifi_core_code_fffffff007ff6730:
// 0xfffffff007ff6730: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6734
_n51_wifi_core_code_fffffff007ff6734:
// 0xfffffff007ff6734: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007ff6738
_n51_wifi_core_code_fffffff007ff6738:
// 0xfffffff007ff6738: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff673c
_n51_wifi_core_code_fffffff007ff673c:
// 0xfffffff007ff673c: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6740
_n51_wifi_core_code_fffffff007ff6740:
// 0xfffffff007ff6740: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6744
_n51_wifi_core_code_fffffff007ff6744:
// 0xfffffff007ff6744: add x1, x1, #0x199
adrp x1, L_n51_core_startup_string_fffffff00724a199@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a199@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6748
_n51_wifi_core_code_fffffff007ff6748:
// 0xfffffff007ff6748: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff674c
_n51_wifi_core_code_fffffff007ff674c:
// 0xfffffff007ff674c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6750
_n51_wifi_core_code_fffffff007ff6750:
// 0xfffffff007ff6750: cbz x0, #0xfffffff007ff6900
cbz x0, _n51_wifi_core_code_fffffff007ff6900
.globl _n51_wifi_core_code_fffffff007ff6754
_n51_wifi_core_code_fffffff007ff6754:
// 0xfffffff007ff6754: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff6758
_n51_wifi_core_code_fffffff007ff6758:
// 0xfffffff007ff6758: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff675c
_n51_wifi_core_code_fffffff007ff675c:
// 0xfffffff007ff675c: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff6760
_n51_wifi_core_code_fffffff007ff6760:
// 0xfffffff007ff6760: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff6764
_n51_wifi_core_code_fffffff007ff6764:
// 0xfffffff007ff6764: cbz x0, #0xfffffff007ff6900
cbz x0, _n51_wifi_core_code_fffffff007ff6900
.globl _n51_wifi_core_code_fffffff007ff6768
_n51_wifi_core_code_fffffff007ff6768:
// 0xfffffff007ff6768: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff676c
_n51_wifi_core_code_fffffff007ff676c:
// 0xfffffff007ff676c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6770
_n51_wifi_core_code_fffffff007ff6770:
// 0xfffffff007ff6770: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6774
_n51_wifi_core_code_fffffff007ff6774:
// 0xfffffff007ff6774: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6778
_n51_wifi_core_code_fffffff007ff6778:
// 0xfffffff007ff6778: add x1, x1, #0x1b4
adrp x1, L_n51_core_startup_string_fffffff00724a1b4@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a1b4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff677c
_n51_wifi_core_code_fffffff007ff677c:
// 0xfffffff007ff677c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6780
_n51_wifi_core_code_fffffff007ff6780:
// 0xfffffff007ff6780: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6784
_n51_wifi_core_code_fffffff007ff6784:
// 0xfffffff007ff6784: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6788
_n51_wifi_core_code_fffffff007ff6788:
// 0xfffffff007ff6788: ldr x1, [x8, #0x538]
adrp x1, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff678c
_n51_wifi_core_code_fffffff007ff678c:
// 0xfffffff007ff678c: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6790
_n51_wifi_core_code_fffffff007ff6790:
// 0xfffffff007ff6790: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff6794
_n51_wifi_core_code_fffffff007ff6794:
// 0xfffffff007ff6794: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff6798
_n51_wifi_core_code_fffffff007ff6798:
// 0xfffffff007ff6798: cbz x0, #0xfffffff007ff6800
cbz x0, _n51_wifi_core_code_fffffff007ff6800
.globl _n51_wifi_core_code_fffffff007ff679c
_n51_wifi_core_code_fffffff007ff679c:
// 0xfffffff007ff679c: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff67a0
_n51_wifi_core_code_fffffff007ff67a0:
// 0xfffffff007ff67a0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff67a4
_n51_wifi_core_code_fffffff007ff67a4:
// 0xfffffff007ff67a4: ldr x8, [x8, #0x670]
adrp x8, _kOSBooleanTrue@GOTPAGE
ldr x8, [x8, _kOSBooleanTrue@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff67a8
_n51_wifi_core_code_fffffff007ff67a8:
// 0xfffffff007ff67a8: ldr x8, [x8]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff67ac
_n51_wifi_core_code_fffffff007ff67ac:
// 0xfffffff007ff67ac: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff67b0
_n51_wifi_core_code_fffffff007ff67b0:
// 0xfffffff007ff67b0: cmp x8, x0
cmp x8, x0
.globl _n51_wifi_core_code_fffffff007ff67b4
_n51_wifi_core_code_fffffff007ff67b4:
// 0xfffffff007ff67b4: b.eq #0xfffffff007ff67c4
b.eq _n51_wifi_core_code_fffffff007ff67c4
.globl _n51_wifi_core_code_fffffff007ff67b8
_n51_wifi_core_code_fffffff007ff67b8:
// 0xfffffff007ff67b8: adr x1, #0xfffffff00802897c
adrp x1, _n51_wifi_core_code_fffffff00802897c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00802897c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff67bc
_n51_wifi_core_code_fffffff007ff67bc:
// 0xfffffff007ff67bc: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff67c0
_n51_wifi_core_code_fffffff007ff67c0:
// 0xfffffff007ff67c0: b #0xfffffff007ff67cc
b _n51_wifi_core_code_fffffff007ff67cc
.globl _n51_wifi_core_code_fffffff007ff67c4
_n51_wifi_core_code_fffffff007ff67c4:
// 0xfffffff007ff67c4: adr x1, #0xfffffff00802889c
adrp x1, _n51_wifi_core_code_fffffff00802889c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00802889c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff67c8
_n51_wifi_core_code_fffffff007ff67c8:
// 0xfffffff007ff67c8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff67cc
_n51_wifi_core_code_fffffff007ff67cc:
// 0xfffffff007ff67cc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff67d0
_n51_wifi_core_code_fffffff007ff67d0:
// 0xfffffff007ff67d0: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff67d4
_n51_wifi_core_code_fffffff007ff67d4:
// 0xfffffff007ff67d4: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff67d8
_n51_wifi_core_code_fffffff007ff67d8:
// 0xfffffff007ff67d8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff67dc
_n51_wifi_core_code_fffffff007ff67dc:
// 0xfffffff007ff67dc: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff67e0
_n51_wifi_core_code_fffffff007ff67e0:
// 0xfffffff007ff67e0: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff67e4
_n51_wifi_core_code_fffffff007ff67e4:
// 0xfffffff007ff67e4: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff67e8
_n51_wifi_core_code_fffffff007ff67e8:
// 0xfffffff007ff67e8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff67ec
_n51_wifi_core_code_fffffff007ff67ec:
// 0xfffffff007ff67ec: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff67f0
_n51_wifi_core_code_fffffff007ff67f0:
// 0xfffffff007ff67f0: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff67f4
_n51_wifi_core_code_fffffff007ff67f4:
// 0xfffffff007ff67f4: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff67f8
_n51_wifi_core_code_fffffff007ff67f8:
// 0xfffffff007ff67f8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff67fc
_n51_wifi_core_code_fffffff007ff67fc:
// 0xfffffff007ff67fc: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6800
_n51_wifi_core_code_fffffff007ff6800:
// 0xfffffff007ff6800: ldr x8, [x19, #0xa78]
ldr x8, [x19, #2712]
.globl _n51_wifi_core_code_fffffff007ff6804
_n51_wifi_core_code_fffffff007ff6804:
// 0xfffffff007ff6804: ldrb w8, [x8, #0x2b0]
ldrb w8, [x8, #0x2b0]
.globl _n51_wifi_core_code_fffffff007ff6808
_n51_wifi_core_code_fffffff007ff6808:
// 0xfffffff007ff6808: cbz w8, #0xfffffff007ff6900
cbz w8, _n51_wifi_core_code_fffffff007ff6900
.globl _n51_wifi_core_code_fffffff007ff680c
_n51_wifi_core_code_fffffff007ff680c:
// 0xfffffff007ff680c: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff6810
_n51_wifi_core_code_fffffff007ff6810:
// 0xfffffff007ff6810: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6814
_n51_wifi_core_code_fffffff007ff6814:
// 0xfffffff007ff6814: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6818
_n51_wifi_core_code_fffffff007ff6818:
// 0xfffffff007ff6818: add x1, x1, #0x1d0
adrp x1, L_n51_core_startup_string_fffffff00724a1d0@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a1d0@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff681c
_n51_wifi_core_code_fffffff007ff681c:
// 0xfffffff007ff681c: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff6820
_n51_wifi_core_code_fffffff007ff6820:
// 0xfffffff007ff6820: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6824
_n51_wifi_core_code_fffffff007ff6824:
// 0xfffffff007ff6824: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff6828
_n51_wifi_core_code_fffffff007ff6828:
// 0xfffffff007ff6828: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff682c
_n51_wifi_core_code_fffffff007ff682c:
// 0xfffffff007ff682c: ldr x26, [x8, #0x120]
adrp x26, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x26, [x26, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6830
_n51_wifi_core_code_fffffff007ff6830:
// 0xfffffff007ff6830: mov x1, x26
mov x1, x26
.globl _n51_wifi_core_code_fffffff007ff6834
_n51_wifi_core_code_fffffff007ff6834:
// 0xfffffff007ff6834: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6838
_n51_wifi_core_code_fffffff007ff6838:
// 0xfffffff007ff6838: mov x25, x0
mov x25, x0
.globl _n51_wifi_core_code_fffffff007ff683c
_n51_wifi_core_code_fffffff007ff683c:
// 0xfffffff007ff683c: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff6840
_n51_wifi_core_code_fffffff007ff6840:
// 0xfffffff007ff6840: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6844
_n51_wifi_core_code_fffffff007ff6844:
// 0xfffffff007ff6844: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6848
_n51_wifi_core_code_fffffff007ff6848:
// 0xfffffff007ff6848: add x1, x1, #0x1ec
adrp x1, L_n51_core_startup_string_fffffff00724a1ec@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a1ec@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff684c
_n51_wifi_core_code_fffffff007ff684c:
// 0xfffffff007ff684c: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff6850
_n51_wifi_core_code_fffffff007ff6850:
// 0xfffffff007ff6850: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6854
_n51_wifi_core_code_fffffff007ff6854:
// 0xfffffff007ff6854: mov x1, x26
mov x1, x26
.globl _n51_wifi_core_code_fffffff007ff6858
_n51_wifi_core_code_fffffff007ff6858:
// 0xfffffff007ff6858: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff685c
_n51_wifi_core_code_fffffff007ff685c:
// 0xfffffff007ff685c: cbz x25, #0xfffffff007ff6900
cbz x25, _n51_wifi_core_code_fffffff007ff6900
.globl _n51_wifi_core_code_fffffff007ff6860
_n51_wifi_core_code_fffffff007ff6860:
// 0xfffffff007ff6860: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff6864
_n51_wifi_core_code_fffffff007ff6864:
// 0xfffffff007ff6864: ldr x8, [x25]
ldr x8, [x25]
.globl _n51_wifi_core_code_fffffff007ff6868
_n51_wifi_core_code_fffffff007ff6868:
// 0xfffffff007ff6868: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff686c
_n51_wifi_core_code_fffffff007ff686c:
// 0xfffffff007ff686c: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff007ff6870
_n51_wifi_core_code_fffffff007ff6870:
// 0xfffffff007ff6870: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6874
_n51_wifi_core_code_fffffff007ff6874:
// 0xfffffff007ff6874: stp w0, wzr, [sp, #0x70]
stp w0, wzr, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff6878
_n51_wifi_core_code_fffffff007ff6878:
// 0xfffffff007ff6878: str wzr, [sp, #0x78]
str wzr, [sp, #0x78]
.globl _n51_wifi_core_code_fffffff007ff687c
_n51_wifi_core_code_fffffff007ff687c:
// 0xfffffff007ff687c: add x23, sp, #0x70
add x23, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff6880
_n51_wifi_core_code_fffffff007ff6880:
// 0xfffffff007ff6880: add x0, x23, #0xc
add x0, x23, #0xc
.globl _n51_wifi_core_code_fffffff007ff6884
_n51_wifi_core_code_fffffff007ff6884:
// 0xfffffff007ff6884: mov w2, #0x16
mov w2, #0x16
.globl _n51_wifi_core_code_fffffff007ff6888
_n51_wifi_core_code_fffffff007ff6888:
// 0xfffffff007ff6888: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff688c
_n51_wifi_core_code_fffffff007ff688c:
// 0xfffffff007ff688c: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007ff6890
_n51_wifi_core_code_fffffff007ff6890:
// 0xfffffff007ff6890: cbz x24, #0xfffffff007ff68c0
cbz x24, _n51_wifi_core_code_fffffff007ff68c0
.globl _n51_wifi_core_code_fffffff007ff6894
_n51_wifi_core_code_fffffff007ff6894:
// 0xfffffff007ff6894: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff6898
_n51_wifi_core_code_fffffff007ff6898:
// 0xfffffff007ff6898: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff689c
_n51_wifi_core_code_fffffff007ff689c:
// 0xfffffff007ff689c: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff68a0
_n51_wifi_core_code_fffffff007ff68a0:
// 0xfffffff007ff68a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff68a4
_n51_wifi_core_code_fffffff007ff68a4:
// 0xfffffff007ff68a4: tst w0, #1
tst w0, #1
.globl _n51_wifi_core_code_fffffff007ff68a8
_n51_wifi_core_code_fffffff007ff68a8:
// 0xfffffff007ff68a8: mov w8, #4
mov w8, #4
.globl _n51_wifi_core_code_fffffff007ff68ac
_n51_wifi_core_code_fffffff007ff68ac:
// 0xfffffff007ff68ac: mov w9, #8
mov w9, #8
.globl _n51_wifi_core_code_fffffff007ff68b0
_n51_wifi_core_code_fffffff007ff68b0:
// 0xfffffff007ff68b0: csel x8, x9, x8, eq
csel x8, x9, x8, eq
.globl _n51_wifi_core_code_fffffff007ff68b4
_n51_wifi_core_code_fffffff007ff68b4:
// 0xfffffff007ff68b4: ldr w9, [x23, x8]
ldr w9, [x23, x8]
.globl _n51_wifi_core_code_fffffff007ff68b8
_n51_wifi_core_code_fffffff007ff68b8:
// 0xfffffff007ff68b8: orr w9, w9, #8
orr w9, w9, #8
.globl _n51_wifi_core_code_fffffff007ff68bc
_n51_wifi_core_code_fffffff007ff68bc:
// 0xfffffff007ff68bc: str w9, [x23, x8]
str w9, [x23, x8]
.globl _n51_wifi_core_code_fffffff007ff68c0
_n51_wifi_core_code_fffffff007ff68c0:
// 0xfffffff007ff68c0: ldr x23, [x19, #0xad0]
ldr x23, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff68c4
_n51_wifi_core_code_fffffff007ff68c4:
// 0xfffffff007ff68c4: adr x1, #0xfffffff008028a3c
adrp x1, _n51_wifi_core_code_fffffff008028a3c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008028a3c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff68c8
_n51_wifi_core_code_fffffff007ff68c8:
// 0xfffffff007ff68c8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff68cc
_n51_wifi_core_code_fffffff007ff68cc:
// 0xfffffff007ff68cc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff68d0
_n51_wifi_core_code_fffffff007ff68d0:
// 0xfffffff007ff68d0: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff68d4
_n51_wifi_core_code_fffffff007ff68d4:
// 0xfffffff007ff68d4: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff68d8
_n51_wifi_core_code_fffffff007ff68d8:
// 0xfffffff007ff68d8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff68dc
_n51_wifi_core_code_fffffff007ff68dc:
// 0xfffffff007ff68dc: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff68e0
_n51_wifi_core_code_fffffff007ff68e0:
// 0xfffffff007ff68e0: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff68e4
_n51_wifi_core_code_fffffff007ff68e4:
// 0xfffffff007ff68e4: add x2, sp, #0x70
add x2, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff68e8
_n51_wifi_core_code_fffffff007ff68e8:
// 0xfffffff007ff68e8: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff68ec
_n51_wifi_core_code_fffffff007ff68ec:
// 0xfffffff007ff68ec: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff68f0
_n51_wifi_core_code_fffffff007ff68f0:
// 0xfffffff007ff68f0: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff68f4
_n51_wifi_core_code_fffffff007ff68f4:
// 0xfffffff007ff68f4: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff68f8
_n51_wifi_core_code_fffffff007ff68f8:
// 0xfffffff007ff68f8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff68fc
_n51_wifi_core_code_fffffff007ff68fc:
// 0xfffffff007ff68fc: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6900
_n51_wifi_core_code_fffffff007ff6900:
// 0xfffffff007ff6900: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6904
_n51_wifi_core_code_fffffff007ff6904:
// 0xfffffff007ff6904: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6908
_n51_wifi_core_code_fffffff007ff6908:
// 0xfffffff007ff6908: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff690c
_n51_wifi_core_code_fffffff007ff690c:
// 0xfffffff007ff690c: add x1, x1, #0x20e
adrp x1, L_n51_core_startup_string_fffffff00724a20e@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a20e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6910
_n51_wifi_core_code_fffffff007ff6910:
// 0xfffffff007ff6910: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6914
_n51_wifi_core_code_fffffff007ff6914:
// 0xfffffff007ff6914: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6918
_n51_wifi_core_code_fffffff007ff6918:
// 0xfffffff007ff6918: cbz x0, #0xfffffff007ff6a90
cbz x0, _n51_wifi_core_code_fffffff007ff6a90
.globl _n51_wifi_core_code_fffffff007ff691c
_n51_wifi_core_code_fffffff007ff691c:
// 0xfffffff007ff691c: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff6920
_n51_wifi_core_code_fffffff007ff6920:
// 0xfffffff007ff6920: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6924
_n51_wifi_core_code_fffffff007ff6924:
// 0xfffffff007ff6924: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6928
_n51_wifi_core_code_fffffff007ff6928:
// 0xfffffff007ff6928: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff692c
_n51_wifi_core_code_fffffff007ff692c:
// 0xfffffff007ff692c: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6930
_n51_wifi_core_code_fffffff007ff6930:
// 0xfffffff007ff6930: add x1, x1, #0x229
adrp x1, L_n51_core_startup_string_fffffff00724a229@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a229@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6934
_n51_wifi_core_code_fffffff007ff6934:
// 0xfffffff007ff6934: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6938
_n51_wifi_core_code_fffffff007ff6938:
// 0xfffffff007ff6938: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff693c
_n51_wifi_core_code_fffffff007ff693c:
// 0xfffffff007ff693c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6940
_n51_wifi_core_code_fffffff007ff6940:
// 0xfffffff007ff6940: ldr x1, [x8, #0x368]
adrp x1, __ZN7OSArray10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN7OSArray10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6944
_n51_wifi_core_code_fffffff007ff6944:
// 0xfffffff007ff6944: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6948
_n51_wifi_core_code_fffffff007ff6948:
// 0xfffffff007ff6948: cbz x0, #0xfffffff007ff5d70
cbz x0, _n51_wifi_core_code_fffffff007ff5d70
.globl _n51_wifi_core_code_fffffff007ff694c
_n51_wifi_core_code_fffffff007ff694c:
// 0xfffffff007ff694c: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff6950
_n51_wifi_core_code_fffffff007ff6950:
// 0xfffffff007ff6950: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6954
_n51_wifi_core_code_fffffff007ff6954:
// 0xfffffff007ff6954: ldr x8, [x8, #0x88]
ldr x8, [x8, #144]
.globl _n51_wifi_core_code_fffffff007ff6958
_n51_wifi_core_code_fffffff007ff6958:
// 0xfffffff007ff6958: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff695c
_n51_wifi_core_code_fffffff007ff695c:
// 0xfffffff007ff695c: str w0, [x19, #0x18d4]
str w0, [x19, #6388]
.globl _n51_wifi_core_code_fffffff007ff6960
_n51_wifi_core_code_fffffff007ff6960:
// 0xfffffff007ff6960: cmp w0, #0xd
cmp w0, #0xd
.globl _n51_wifi_core_code_fffffff007ff6964
_n51_wifi_core_code_fffffff007ff6964:
// 0xfffffff007ff6964: b.lo #0xfffffff007ff6988
b.lo _n51_wifi_core_code_fffffff007ff6988
.globl _n51_wifi_core_code_fffffff007ff6968
_n51_wifi_core_code_fffffff007ff6968:
// 0xfffffff007ff6968: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff696c
_n51_wifi_core_code_fffffff007ff696c:
// 0xfffffff007ff696c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff6970
_n51_wifi_core_code_fffffff007ff6970:
// 0xfffffff007ff6970: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff6974
_n51_wifi_core_code_fffffff007ff6974:
// 0xfffffff007ff6974: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff6978
_n51_wifi_core_code_fffffff007ff6978:
// 0xfffffff007ff6978: b.ge #0xfffffff007ff71dc
b.ge _n51_wifi_core_code_fffffff007ff71dc
.globl _n51_wifi_core_code_fffffff007ff697c
_n51_wifi_core_code_fffffff007ff697c:
// 0xfffffff007ff697c: mov w8, #0xc
mov w8, #0xc
.globl _n51_wifi_core_code_fffffff007ff6980
_n51_wifi_core_code_fffffff007ff6980:
// 0xfffffff007ff6980: str w8, [x19, #0x18d4]
str w8, [x19, #6388]
.globl _n51_wifi_core_code_fffffff007ff6984
_n51_wifi_core_code_fffffff007ff6984:
// 0xfffffff007ff6984: b #0xfffffff007ff698c
b _n51_wifi_core_code_fffffff007ff698c
.globl _n51_wifi_core_code_fffffff007ff6988
_n51_wifi_core_code_fffffff007ff6988:
// 0xfffffff007ff6988: cbz w0, #0xfffffff007ff69f8
cbz w0, _n51_wifi_core_code_fffffff007ff69f8
.globl _n51_wifi_core_code_fffffff007ff698c
_n51_wifi_core_code_fffffff007ff698c:
// 0xfffffff007ff698c: mov x25, #0
mov x25, #0
.globl _n51_wifi_core_code_fffffff007ff6990
_n51_wifi_core_code_fffffff007ff6990:
// 0xfffffff007ff6990: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6994
_n51_wifi_core_code_fffffff007ff6994:
// 0xfffffff007ff6994: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6998
_n51_wifi_core_code_fffffff007ff6998:
// 0xfffffff007ff6998: ldr x26, [x8, #0x928]
adrp x26, __ZN6OSData10gMetaClassE@GOTPAGE
ldr x26, [x26, __ZN6OSData10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff699c
_n51_wifi_core_code_fffffff007ff699c:
// 0xfffffff007ff699c: mov w8, #0x16d4
mov w8, #0x16d4
.globl _n51_wifi_core_code_fffffff007ff69a0
_n51_wifi_core_code_fffffff007ff69a0:
// 0xfffffff007ff69a0: add x27, x19, x8
add x27, x19, x8
add x27, x27, #32
.globl _n51_wifi_core_code_fffffff007ff69a4
_n51_wifi_core_code_fffffff007ff69a4:
// 0xfffffff007ff69a4: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff69a8
_n51_wifi_core_code_fffffff007ff69a8:
// 0xfffffff007ff69a8: ldr x8, [x8, #0x110]
ldr x8, [x8, #280]
.globl _n51_wifi_core_code_fffffff007ff69ac
_n51_wifi_core_code_fffffff007ff69ac:
// 0xfffffff007ff69ac: mov x1, x25
mov x1, x25
.globl _n51_wifi_core_code_fffffff007ff69b0
_n51_wifi_core_code_fffffff007ff69b0:
// 0xfffffff007ff69b0: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff69b4
_n51_wifi_core_code_fffffff007ff69b4:
// 0xfffffff007ff69b4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff69b8
_n51_wifi_core_code_fffffff007ff69b8:
// 0xfffffff007ff69b8: mov x1, x26
mov x1, x26
.globl _n51_wifi_core_code_fffffff007ff69bc
_n51_wifi_core_code_fffffff007ff69bc:
// 0xfffffff007ff69bc: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff69c0
_n51_wifi_core_code_fffffff007ff69c0:
// 0xfffffff007ff69c0: cbz x0, #0xfffffff007ff69e4
cbz x0, _n51_wifi_core_code_fffffff007ff69e4
.globl _n51_wifi_core_code_fffffff007ff69c4
_n51_wifi_core_code_fffffff007ff69c4:
// 0xfffffff007ff69c4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff69c8
_n51_wifi_core_code_fffffff007ff69c8:
// 0xfffffff007ff69c8: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff007ff69cc
_n51_wifi_core_code_fffffff007ff69cc:
// 0xfffffff007ff69cc: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff007ff69d0
_n51_wifi_core_code_fffffff007ff69d0:
// 0xfffffff007ff69d0: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff69d4
_n51_wifi_core_code_fffffff007ff69d4:
// 0xfffffff007ff69d4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff69d8
_n51_wifi_core_code_fffffff007ff69d8:
// 0xfffffff007ff69d8: cbz x0, #0xfffffff007ff69e4
cbz x0, _n51_wifi_core_code_fffffff007ff69e4
.globl _n51_wifi_core_code_fffffff007ff69dc
_n51_wifi_core_code_fffffff007ff69dc:
// 0xfffffff007ff69dc: ldr q0, [x0]
ldr q0, [x0]
.globl _n51_wifi_core_code_fffffff007ff69e0
_n51_wifi_core_code_fffffff007ff69e0:
// 0xfffffff007ff69e0: str q0, [x27]
str q0, [x27]
.globl _n51_wifi_core_code_fffffff007ff69e4
_n51_wifi_core_code_fffffff007ff69e4:
// 0xfffffff007ff69e4: add x25, x25, #1
add x25, x25, #1
.globl _n51_wifi_core_code_fffffff007ff69e8
_n51_wifi_core_code_fffffff007ff69e8:
// 0xfffffff007ff69e8: ldr w8, [x19, #0x18d4]
ldr w8, [x19, #6388]
.globl _n51_wifi_core_code_fffffff007ff69ec
_n51_wifi_core_code_fffffff007ff69ec:
// 0xfffffff007ff69ec: add x27, x27, #0x10
add x27, x27, #16
.globl _n51_wifi_core_code_fffffff007ff69f0
_n51_wifi_core_code_fffffff007ff69f0:
// 0xfffffff007ff69f0: cmp x25, x8
cmp x25, x8
.globl _n51_wifi_core_code_fffffff007ff69f4
_n51_wifi_core_code_fffffff007ff69f4:
// 0xfffffff007ff69f4: b.lo #0xfffffff007ff69a4
b.lo _n51_wifi_core_code_fffffff007ff69a4
.globl _n51_wifi_core_code_fffffff007ff69f8
_n51_wifi_core_code_fffffff007ff69f8:
// 0xfffffff007ff69f8: mov x24, #0
mov x24, #0
.globl _n51_wifi_core_code_fffffff007ff69fc
_n51_wifi_core_code_fffffff007ff69fc:
// 0xfffffff007ff69fc: mov w8, #0x17d4
mov w8, #0x17d4
.globl _n51_wifi_core_code_fffffff007ff6a00
_n51_wifi_core_code_fffffff007ff6a00:
// 0xfffffff007ff6a00: add x25, x19, x8
add x25, x19, x8
add x25, x25, #32
.globl _n51_wifi_core_code_fffffff007ff6a04
_n51_wifi_core_code_fffffff007ff6a04:
// 0xfffffff007ff6a04: add x0, x25, x24
add x0, x25, x24
.globl _n51_wifi_core_code_fffffff007ff6a08
_n51_wifi_core_code_fffffff007ff6a08:
// 0xfffffff007ff6a08: mov w2, #0x10
mov w2, #0x10
.globl _n51_wifi_core_code_fffffff007ff6a0c
_n51_wifi_core_code_fffffff007ff6a0c:
// 0xfffffff007ff6a0c: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff6a10
_n51_wifi_core_code_fffffff007ff6a10:
// 0xfffffff007ff6a10: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007ff6a14
_n51_wifi_core_code_fffffff007ff6a14:
// 0xfffffff007ff6a14: add x24, x24, #0x10
add x24, x24, #0x10
.globl _n51_wifi_core_code_fffffff007ff6a18
_n51_wifi_core_code_fffffff007ff6a18:
// 0xfffffff007ff6a18: cmp x24, #0xc0
cmp x24, #0xc0
.globl _n51_wifi_core_code_fffffff007ff6a1c
_n51_wifi_core_code_fffffff007ff6a1c:
// 0xfffffff007ff6a1c: b.ne #0xfffffff007ff6a04
b.ne _n51_wifi_core_code_fffffff007ff6a04
.globl _n51_wifi_core_code_fffffff007ff6a20
_n51_wifi_core_code_fffffff007ff6a20:
// 0xfffffff007ff6a20: mov w8, #0x80fe
mov w8, #0x80fe
.globl _n51_wifi_core_code_fffffff007ff6a24
_n51_wifi_core_code_fffffff007ff6a24:
// 0xfffffff007ff6a24: strh w8, [x19, #0x16c4]
strh w8, [x19, #5860]
.globl _n51_wifi_core_code_fffffff007ff6a28
_n51_wifi_core_code_fffffff007ff6a28:
// 0xfffffff007ff6a28: mov w8, #0x16c6
mov w8, #0x16c6
.globl _n51_wifi_core_code_fffffff007ff6a2c
_n51_wifi_core_code_fffffff007ff6a2c:
// 0xfffffff007ff6a2c: add x0, x19, x8
add x0, x19, x8
add x0, x0, #32
.globl _n51_wifi_core_code_fffffff007ff6a30
_n51_wifi_core_code_fffffff007ff6a30:
// 0xfffffff007ff6a30: mov w2, #6
mov w2, #6
.globl _n51_wifi_core_code_fffffff007ff6a34
_n51_wifi_core_code_fffffff007ff6a34:
// 0xfffffff007ff6a34: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff6a38
_n51_wifi_core_code_fffffff007ff6a38:
// 0xfffffff007ff6a38: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007ff6a3c
_n51_wifi_core_code_fffffff007ff6a3c:
// 0xfffffff007ff6a3c: mov w8, #0x16d4
mov w8, #0x16d4
.globl _n51_wifi_core_code_fffffff007ff6a40
_n51_wifi_core_code_fffffff007ff6a40:
// 0xfffffff007ff6a40: add x24, x19, x8
add x24, x19, x8
add x24, x24, #32
.globl _n51_wifi_core_code_fffffff007ff6a44
_n51_wifi_core_code_fffffff007ff6a44:
// 0xfffffff007ff6a44: mov w8, #0x16dc
mov w8, #0x16dc
.globl _n51_wifi_core_code_fffffff007ff6a48
_n51_wifi_core_code_fffffff007ff6a48:
// 0xfffffff007ff6a48: ldr x8, [x19, x8]
add x8, x8, #32
ldr x8, [x19, x8]
.globl _n51_wifi_core_code_fffffff007ff6a4c
_n51_wifi_core_code_fffffff007ff6a4c:
// 0xfffffff007ff6a4c: mov w9, #0x16cc
mov w9, #0x16cc
.globl _n51_wifi_core_code_fffffff007ff6a50
_n51_wifi_core_code_fffffff007ff6a50:
// 0xfffffff007ff6a50: str x8, [x19, x9]
add x9, x9, #32
str x8, [x19, x9]
sub x9, x9, #32
.globl _n51_wifi_core_code_fffffff007ff6a54
_n51_wifi_core_code_fffffff007ff6a54:
// 0xfffffff007ff6a54: ldr x25, [x19, #0xad0]
ldr x25, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6a58
_n51_wifi_core_code_fffffff007ff6a58:
// 0xfffffff007ff6a58: adr x1, #0xfffffff008028aa4
adrp x1, _n51_wifi_core_code_fffffff008028aa4@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008028aa4@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6a5c
_n51_wifi_core_code_fffffff007ff6a5c:
// 0xfffffff007ff6a5c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6a60
_n51_wifi_core_code_fffffff007ff6a60:
// 0xfffffff007ff6a60: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6a64
_n51_wifi_core_code_fffffff007ff6a64:
// 0xfffffff007ff6a64: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff6a68
_n51_wifi_core_code_fffffff007ff6a68:
// 0xfffffff007ff6a68: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6a6c
_n51_wifi_core_code_fffffff007ff6a6c:
// 0xfffffff007ff6a6c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6a70
_n51_wifi_core_code_fffffff007ff6a70:
// 0xfffffff007ff6a70: ldr x8, [x25]
ldr x8, [x25]
.globl _n51_wifi_core_code_fffffff007ff6a74
_n51_wifi_core_code_fffffff007ff6a74:
// 0xfffffff007ff6a74: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6a78
_n51_wifi_core_code_fffffff007ff6a78:
// 0xfffffff007ff6a78: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff007ff6a7c
_n51_wifi_core_code_fffffff007ff6a7c:
// 0xfffffff007ff6a7c: mov x2, x24
mov x2, x24
.globl _n51_wifi_core_code_fffffff007ff6a80
_n51_wifi_core_code_fffffff007ff6a80:
// 0xfffffff007ff6a80: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6a84
_n51_wifi_core_code_fffffff007ff6a84:
// 0xfffffff007ff6a84: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6a88
_n51_wifi_core_code_fffffff007ff6a88:
// 0xfffffff007ff6a88: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6a8c
_n51_wifi_core_code_fffffff007ff6a8c:
// 0xfffffff007ff6a8c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6a90
_n51_wifi_core_code_fffffff007ff6a90:
// 0xfffffff007ff6a90: mov w8, #0x1a24
mov w8, #0x1a24
.globl _n51_wifi_core_code_fffffff007ff6a94
_n51_wifi_core_code_fffffff007ff6a94:
// 0xfffffff007ff6a94: ldrb w8, [x19, x8]
add x8, x8, #32
ldrb w8, [x19, x8]
.globl _n51_wifi_core_code_fffffff007ff6a98
_n51_wifi_core_code_fffffff007ff6a98:
// 0xfffffff007ff6a98: tbz w8, #4, #0xfffffff007ff6b1c
tbz w8, #4, _n51_wifi_core_code_fffffff007ff6b1c
.globl _n51_wifi_core_code_fffffff007ff6a9c
_n51_wifi_core_code_fffffff007ff6a9c:
// 0xfffffff007ff6a9c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6aa0
_n51_wifi_core_code_fffffff007ff6aa0:
// 0xfffffff007ff6aa0: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6aa4
_n51_wifi_core_code_fffffff007ff6aa4:
// 0xfffffff007ff6aa4: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6aa8
_n51_wifi_core_code_fffffff007ff6aa8:
// 0xfffffff007ff6aa8: add x1, x1, #0x277
adrp x1, L_n51_core_startup_string_fffffff00724a277@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a277@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6aac
_n51_wifi_core_code_fffffff007ff6aac:
// 0xfffffff007ff6aac: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6ab0
_n51_wifi_core_code_fffffff007ff6ab0:
// 0xfffffff007ff6ab0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6ab4
_n51_wifi_core_code_fffffff007ff6ab4:
// 0xfffffff007ff6ab4: cbz x0, #0xfffffff007ff6b1c
cbz x0, _n51_wifi_core_code_fffffff007ff6b1c
.globl _n51_wifi_core_code_fffffff007ff6ab8
_n51_wifi_core_code_fffffff007ff6ab8:
// 0xfffffff007ff6ab8: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff6abc
_n51_wifi_core_code_fffffff007ff6abc:
// 0xfffffff007ff6abc: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6ac0
_n51_wifi_core_code_fffffff007ff6ac0:
// 0xfffffff007ff6ac0: cbz x0, #0xfffffff007ff6b14
cbz x0, _n51_wifi_core_code_fffffff007ff6b14
.globl _n51_wifi_core_code_fffffff007ff6ac4
_n51_wifi_core_code_fffffff007ff6ac4:
// 0xfffffff007ff6ac4: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6ac8
_n51_wifi_core_code_fffffff007ff6ac8:
// 0xfffffff007ff6ac8: ldr x24, [x19, #0xad0]
ldr x24, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6acc
_n51_wifi_core_code_fffffff007ff6acc:
// 0xfffffff007ff6acc: adr x1, #0xfffffff008028bd0
adrp x1, _n51_wifi_core_code_fffffff008028bd0@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008028bd0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6ad0
_n51_wifi_core_code_fffffff007ff6ad0:
// 0xfffffff007ff6ad0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6ad4
_n51_wifi_core_code_fffffff007ff6ad4:
// 0xfffffff007ff6ad4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6ad8
_n51_wifi_core_code_fffffff007ff6ad8:
// 0xfffffff007ff6ad8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff6adc
_n51_wifi_core_code_fffffff007ff6adc:
// 0xfffffff007ff6adc: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6ae0
_n51_wifi_core_code_fffffff007ff6ae0:
// 0xfffffff007ff6ae0: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6ae4
_n51_wifi_core_code_fffffff007ff6ae4:
// 0xfffffff007ff6ae4: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff6ae8
_n51_wifi_core_code_fffffff007ff6ae8:
// 0xfffffff007ff6ae8: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6aec
_n51_wifi_core_code_fffffff007ff6aec:
// 0xfffffff007ff6aec: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff6af0
_n51_wifi_core_code_fffffff007ff6af0:
// 0xfffffff007ff6af0: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff6af4
_n51_wifi_core_code_fffffff007ff6af4:
// 0xfffffff007ff6af4: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6af8
_n51_wifi_core_code_fffffff007ff6af8:
// 0xfffffff007ff6af8: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6afc
_n51_wifi_core_code_fffffff007ff6afc:
// 0xfffffff007ff6afc: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6b00
_n51_wifi_core_code_fffffff007ff6b00:
// 0xfffffff007ff6b00: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6b04
_n51_wifi_core_code_fffffff007ff6b04:
// 0xfffffff007ff6b04: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6b08
_n51_wifi_core_code_fffffff007ff6b08:
// 0xfffffff007ff6b08: cmp w0, w22
cmp w0, w22
.globl _n51_wifi_core_code_fffffff007ff6b0c
_n51_wifi_core_code_fffffff007ff6b0c:
// 0xfffffff007ff6b0c: b.eq #0xfffffff007ff5d70
b.eq _n51_wifi_core_code_fffffff007ff5d70
.globl _n51_wifi_core_code_fffffff007ff6b10
_n51_wifi_core_code_fffffff007ff6b10:
// 0xfffffff007ff6b10: b #0xfffffff007ff6b1c
b _n51_wifi_core_code_fffffff007ff6b1c
.globl _n51_wifi_core_code_fffffff007ff6b14
_n51_wifi_core_code_fffffff007ff6b14:
// 0xfffffff007ff6b14: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff6b18
_n51_wifi_core_code_fffffff007ff6b18:
// 0xfffffff007ff6b18: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff6b1c
_n51_wifi_core_code_fffffff007ff6b1c:
// 0xfffffff007ff6b1c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6b20
_n51_wifi_core_code_fffffff007ff6b20:
// 0xfffffff007ff6b20: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6b24
_n51_wifi_core_code_fffffff007ff6b24:
// 0xfffffff007ff6b24: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6b28
_n51_wifi_core_code_fffffff007ff6b28:
// 0xfffffff007ff6b28: add x1, x1, #0x29e
adrp x1, L_n51_core_startup_string_fffffff00724a29e@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a29e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6b2c
_n51_wifi_core_code_fffffff007ff6b2c:
// 0xfffffff007ff6b2c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6b30
_n51_wifi_core_code_fffffff007ff6b30:
// 0xfffffff007ff6b30: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6b34
_n51_wifi_core_code_fffffff007ff6b34:
// 0xfffffff007ff6b34: cbz x0, #0xfffffff007ff6d38
cbz x0, _n51_wifi_core_code_fffffff007ff6d38
.globl _n51_wifi_core_code_fffffff007ff6b38
_n51_wifi_core_code_fffffff007ff6b38:
// 0xfffffff007ff6b38: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff6b3c
_n51_wifi_core_code_fffffff007ff6b3c:
// 0xfffffff007ff6b3c: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6b40
_n51_wifi_core_code_fffffff007ff6b40:
// 0xfffffff007ff6b40: cbz x0, #0xfffffff007ff6d38
cbz x0, _n51_wifi_core_code_fffffff007ff6d38
.globl _n51_wifi_core_code_fffffff007ff6b44
_n51_wifi_core_code_fffffff007ff6b44:
// 0xfffffff007ff6b44: mov x24, x0
mov x24, x0
.globl _n51_wifi_core_code_fffffff007ff6b48
_n51_wifi_core_code_fffffff007ff6b48:
// 0xfffffff007ff6b48: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6b4c
_n51_wifi_core_code_fffffff007ff6b4c:
// 0xfffffff007ff6b4c: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6b50
_n51_wifi_core_code_fffffff007ff6b50:
// 0xfffffff007ff6b50: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6b54
_n51_wifi_core_code_fffffff007ff6b54:
// 0xfffffff007ff6b54: add x1, x1, #0x2be
adrp x1, L_n51_core_startup_string_fffffff00724a2be@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a2be@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6b58
_n51_wifi_core_code_fffffff007ff6b58:
// 0xfffffff007ff6b58: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6b5c
_n51_wifi_core_code_fffffff007ff6b5c:
// 0xfffffff007ff6b5c: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff6b60
_n51_wifi_core_code_fffffff007ff6b60:
// 0xfffffff007ff6b60: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6b64
_n51_wifi_core_code_fffffff007ff6b64:
// 0xfffffff007ff6b64: ldr x22, [x8, #0x120]
adrp x22, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x22, [x22, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6b68
_n51_wifi_core_code_fffffff007ff6b68:
// 0xfffffff007ff6b68: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff007ff6b6c
_n51_wifi_core_code_fffffff007ff6b6c:
// 0xfffffff007ff6b6c: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6b70
_n51_wifi_core_code_fffffff007ff6b70:
// 0xfffffff007ff6b70: cbz x0, #0xfffffff007ff6b80
cbz x0, _n51_wifi_core_code_fffffff007ff6b80
.globl _n51_wifi_core_code_fffffff007ff6b74
_n51_wifi_core_code_fffffff007ff6b74:
// 0xfffffff007ff6b74: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6b78
_n51_wifi_core_code_fffffff007ff6b78:
// 0xfffffff007ff6b78: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff6b7c
_n51_wifi_core_code_fffffff007ff6b7c:
// 0xfffffff007ff6b7c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6b80
_n51_wifi_core_code_fffffff007ff6b80:
// 0xfffffff007ff6b80: str w0, [x19, #0x1d84]
str w0, [x19, #7588]
.globl _n51_wifi_core_code_fffffff007ff6b84
_n51_wifi_core_code_fffffff007ff6b84:
// 0xfffffff007ff6b84: ldr x8, [x19, #0xa78]
ldr x8, [x19, #2712]
.globl _n51_wifi_core_code_fffffff007ff6b88
_n51_wifi_core_code_fffffff007ff6b88:
// 0xfffffff007ff6b88: ldrb w9, [x8, #0x2b0]
ldrb w9, [x8, #0x2b0]
.globl _n51_wifi_core_code_fffffff007ff6b8c
_n51_wifi_core_code_fffffff007ff6b8c:
// 0xfffffff007ff6b8c: cbz w9, #0xfffffff007ff6d38
cbz w9, _n51_wifi_core_code_fffffff007ff6d38
.globl _n51_wifi_core_code_fffffff007ff6b90
_n51_wifi_core_code_fffffff007ff6b90:
// 0xfffffff007ff6b90: ldr w8, [x8, #0x2a8]
ldr w8, [x8, #0x2a8]
.globl _n51_wifi_core_code_fffffff007ff6b94
_n51_wifi_core_code_fffffff007ff6b94:
// 0xfffffff007ff6b94: str w8, [sp, #0x48]
str w8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff007ff6b98
_n51_wifi_core_code_fffffff007ff6b98:
// 0xfffffff007ff6b98: adrp x8, #0xfffffff00701e000
nop
.globl _n51_wifi_core_code_fffffff007ff6b9c
_n51_wifi_core_code_fffffff007ff6b9c:
// 0xfffffff007ff6b9c: ldr d0, [x8, #0xc40]
adrp x8, L_n51_core_startup_const_fffffff00701ec40@PAGE
add x8, x8, L_n51_core_startup_const_fffffff00701ec40@PAGEOFF
ldr d0, [x8]
.globl _n51_wifi_core_code_fffffff007ff6ba0
_n51_wifi_core_code_fffffff007ff6ba0:
// 0xfffffff007ff6ba0: stur d0, [sp, #0x4c]
stur d0, [sp, #0x4c]
.globl _n51_wifi_core_code_fffffff007ff6ba4
_n51_wifi_core_code_fffffff007ff6ba4:
// 0xfffffff007ff6ba4: add x25, sp, #0x48
add x25, sp, #0x48
.globl _n51_wifi_core_code_fffffff007ff6ba8
_n51_wifi_core_code_fffffff007ff6ba8:
// 0xfffffff007ff6ba8: add x0, x25, #0xc
add x0, x25, #0xc
.globl _n51_wifi_core_code_fffffff007ff6bac
_n51_wifi_core_code_fffffff007ff6bac:
// 0xfffffff007ff6bac: mov w2, #0x16
mov w2, #0x16
.globl _n51_wifi_core_code_fffffff007ff6bb0
_n51_wifi_core_code_fffffff007ff6bb0:
// 0xfffffff007ff6bb0: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff6bb4
_n51_wifi_core_code_fffffff007ff6bb4:
// 0xfffffff007ff6bb4: bl #0xfffffff007599740
bl _memset
.globl _n51_wifi_core_code_fffffff007ff6bb8
_n51_wifi_core_code_fffffff007ff6bb8:
// 0xfffffff007ff6bb8: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff6bbc
_n51_wifi_core_code_fffffff007ff6bbc:
// 0xfffffff007ff6bbc: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6bc0
_n51_wifi_core_code_fffffff007ff6bc0:
// 0xfffffff007ff6bc0: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6bc4
_n51_wifi_core_code_fffffff007ff6bc4:
// 0xfffffff007ff6bc4: add x1, x1, #0x2de
adrp x1, L_n51_core_startup_string_fffffff00724a2de@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a2de@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6bc8
_n51_wifi_core_code_fffffff007ff6bc8:
// 0xfffffff007ff6bc8: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff6bcc
_n51_wifi_core_code_fffffff007ff6bcc:
// 0xfffffff007ff6bcc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6bd0
_n51_wifi_core_code_fffffff007ff6bd0:
// 0xfffffff007ff6bd0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff6bd4
_n51_wifi_core_code_fffffff007ff6bd4:
// 0xfffffff007ff6bd4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6bd8
_n51_wifi_core_code_fffffff007ff6bd8:
// 0xfffffff007ff6bd8: cbz x0, #0xfffffff007ff6cf8
cbz x0, _n51_wifi_core_code_fffffff007ff6cf8
.globl _n51_wifi_core_code_fffffff007ff6bdc
_n51_wifi_core_code_fffffff007ff6bdc:
// 0xfffffff007ff6bdc: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6be0
_n51_wifi_core_code_fffffff007ff6be0:
// 0xfffffff007ff6be0: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6be4
_n51_wifi_core_code_fffffff007ff6be4:
// 0xfffffff007ff6be4: add x1, x1, #0x2fb
adrp x1, L_n51_core_startup_string_fffffff00724a2fb@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a2fb@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6be8
_n51_wifi_core_code_fffffff007ff6be8:
// 0xfffffff007ff6be8: add x8, sp, #0x70
add x8, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff6bec
_n51_wifi_core_code_fffffff007ff6bec:
// 0xfffffff007ff6bec: add x9, x25, #0xe
add x9, x25, #0xe
.globl _n51_wifi_core_code_fffffff007ff6bf0
_n51_wifi_core_code_fffffff007ff6bf0:
// 0xfffffff007ff6bf0: mov w10, #2
mov w10, #2
.globl _n51_wifi_core_code_fffffff007ff6bf4
_n51_wifi_core_code_fffffff007ff6bf4:
// 0xfffffff007ff6bf4: stp x1, x9, [sp, #0x70]
stp x1, x9, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff6bf8
_n51_wifi_core_code_fffffff007ff6bf8:
// 0xfffffff007ff6bf8: add x9, sp, #0x70
add x9, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff6bfc
_n51_wifi_core_code_fffffff007ff6bfc:
// 0xfffffff007ff6bfc: adrp x11, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6c00
_n51_wifi_core_code_fffffff007ff6c00:
// 0xfffffff007ff6c00: add x11, x11, #0x320
adrp x11, L_n51_core_startup_string_fffffff00724a320@PAGE
add x11, x11, L_n51_core_startup_string_fffffff00724a320@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6c04
_n51_wifi_core_code_fffffff007ff6c04:
// 0xfffffff007ff6c04: add x12, x25, #0x1a
add x12, x25, #0x1a
.globl _n51_wifi_core_code_fffffff007ff6c08
_n51_wifi_core_code_fffffff007ff6c08:
// 0xfffffff007ff6c08: stp x12, x10, [sp, #0x90]
stp x12, x10, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007ff6c0c
_n51_wifi_core_code_fffffff007ff6c0c:
// 0xfffffff007ff6c0c: stp x10, x11, [sp, #0x80]
stp x10, x11, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007ff6c10
_n51_wifi_core_code_fffffff007ff6c10:
// 0xfffffff007ff6c10: add x24, x9, #0x18
add x24, x9, #0x18
.globl _n51_wifi_core_code_fffffff007ff6c14
_n51_wifi_core_code_fffffff007ff6c14:
// 0xfffffff007ff6c14: add x9, x25, #0x12
add x9, x25, #0x12
.globl _n51_wifi_core_code_fffffff007ff6c18
_n51_wifi_core_code_fffffff007ff6c18:
// 0xfffffff007ff6c18: adrp x11, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6c1c
_n51_wifi_core_code_fffffff007ff6c1c:
// 0xfffffff007ff6c1c: add x11, x11, #0x342
adrp x11, L_n51_core_startup_string_fffffff00724a342@PAGE
add x11, x11, L_n51_core_startup_string_fffffff00724a342@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6c20
_n51_wifi_core_code_fffffff007ff6c20:
// 0xfffffff007ff6c20: stp x11, x9, [sp, #0xa0]
stp x11, x9, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff007ff6c24
_n51_wifi_core_code_fffffff007ff6c24:
// 0xfffffff007ff6c24: adrp x9, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6c28
_n51_wifi_core_code_fffffff007ff6c28:
// 0xfffffff007ff6c28: add x9, x9, #0x36b
adrp x9, L_n51_core_startup_string_fffffff00724a36b@PAGE
add x9, x9, L_n51_core_startup_string_fffffff00724a36b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6c2c
_n51_wifi_core_code_fffffff007ff6c2c:
// 0xfffffff007ff6c2c: add x11, x25, #0x14
add x11, x25, #0x14
.globl _n51_wifi_core_code_fffffff007ff6c30
_n51_wifi_core_code_fffffff007ff6c30:
// 0xfffffff007ff6c30: str x11, [sp, #0xc0]
str x11, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff007ff6c34
_n51_wifi_core_code_fffffff007ff6c34:
// 0xfffffff007ff6c34: stp x10, x9, [sp, #0xb0]
stp x10, x9, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff007ff6c38
_n51_wifi_core_code_fffffff007ff6c38:
// 0xfffffff007ff6c38: adrp x9, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6c3c
_n51_wifi_core_code_fffffff007ff6c3c:
// 0xfffffff007ff6c3c: add x9, x9, #0x38e
adrp x9, L_n51_core_startup_string_fffffff00724a38e@PAGE
add x9, x9, L_n51_core_startup_string_fffffff00724a38e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6c40
_n51_wifi_core_code_fffffff007ff6c40:
// 0xfffffff007ff6c40: stp x10, x9, [x8, #0x58]
stp x10, x9, [x8, #0x58]
.globl _n51_wifi_core_code_fffffff007ff6c44
_n51_wifi_core_code_fffffff007ff6c44:
// 0xfffffff007ff6c44: add x9, x25, #0x16
add x9, x25, #0x16
.globl _n51_wifi_core_code_fffffff007ff6c48
_n51_wifi_core_code_fffffff007ff6c48:
// 0xfffffff007ff6c48: stp x9, x10, [x8, #0x68]
stp x9, x10, [x8, #0x68]
.globl _n51_wifi_core_code_fffffff007ff6c4c
_n51_wifi_core_code_fffffff007ff6c4c:
// 0xfffffff007ff6c4c: adrp x9, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6c50
_n51_wifi_core_code_fffffff007ff6c50:
// 0xfffffff007ff6c50: add x9, x9, #0x3b4
adrp x9, L_n51_core_startup_string_fffffff00724a3b4@PAGE
add x9, x9, L_n51_core_startup_string_fffffff00724a3b4@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6c54
_n51_wifi_core_code_fffffff007ff6c54:
// 0xfffffff007ff6c54: add x11, x25, #0x18
add x11, x25, #0x18
.globl _n51_wifi_core_code_fffffff007ff6c58
_n51_wifi_core_code_fffffff007ff6c58:
// 0xfffffff007ff6c58: stp x9, x11, [x8, #0x78]
stp x9, x11, [x8, #0x78]
.globl _n51_wifi_core_code_fffffff007ff6c5c
_n51_wifi_core_code_fffffff007ff6c5c:
// 0xfffffff007ff6c5c: adrp x9, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6c60
_n51_wifi_core_code_fffffff007ff6c60:
// 0xfffffff007ff6c60: add x9, x9, #0x3de
adrp x9, L_n51_core_startup_string_fffffff00724a3de@PAGE
add x9, x9, L_n51_core_startup_string_fffffff00724a3de@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6c64
_n51_wifi_core_code_fffffff007ff6c64:
// 0xfffffff007ff6c64: stp x10, x9, [x8, #0x88]
stp x10, x9, [x8, #0x88]
.globl _n51_wifi_core_code_fffffff007ff6c68
_n51_wifi_core_code_fffffff007ff6c68:
// 0xfffffff007ff6c68: add x9, x25, #0x1c
add x9, x25, #0x1c
.globl _n51_wifi_core_code_fffffff007ff6c6c
_n51_wifi_core_code_fffffff007ff6c6c:
// 0xfffffff007ff6c6c: stp x9, x10, [x8, #0x98]
stp x9, x10, [x8, #0x98]
.globl _n51_wifi_core_code_fffffff007ff6c70
_n51_wifi_core_code_fffffff007ff6c70:
// 0xfffffff007ff6c70: adrp x9, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6c74
_n51_wifi_core_code_fffffff007ff6c74:
// 0xfffffff007ff6c74: add x9, x9, #0x402
adrp x9, L_n51_core_startup_string_fffffff00724a402@PAGE
add x9, x9, L_n51_core_startup_string_fffffff00724a402@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6c78
_n51_wifi_core_code_fffffff007ff6c78:
// 0xfffffff007ff6c78: add x11, x25, #0x1e
add x11, x25, #0x1e
.globl _n51_wifi_core_code_fffffff007ff6c7c
_n51_wifi_core_code_fffffff007ff6c7c:
// 0xfffffff007ff6c7c: stp x9, x11, [x8, #0xa8]
stp x9, x11, [x8, #0xa8]
.globl _n51_wifi_core_code_fffffff007ff6c80
_n51_wifi_core_code_fffffff007ff6c80:
// 0xfffffff007ff6c80: adrp x9, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6c84
_n51_wifi_core_code_fffffff007ff6c84:
// 0xfffffff007ff6c84: add x9, x9, #0x429
adrp x9, L_n51_core_startup_string_fffffff00724a429@PAGE
add x9, x9, L_n51_core_startup_string_fffffff00724a429@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6c88
_n51_wifi_core_code_fffffff007ff6c88:
// 0xfffffff007ff6c88: stp x10, x9, [x8, #0xb8]
stp x10, x9, [x8, #0xb8]
.globl _n51_wifi_core_code_fffffff007ff6c8c
_n51_wifi_core_code_fffffff007ff6c8c:
// 0xfffffff007ff6c8c: add x9, x25, #0x20
add x9, x25, #0x20
.globl _n51_wifi_core_code_fffffff007ff6c90
_n51_wifi_core_code_fffffff007ff6c90:
// 0xfffffff007ff6c90: stp x9, x10, [x8, #0xc8]
stp x9, x10, [x8, #0xc8]
.globl _n51_wifi_core_code_fffffff007ff6c94
_n51_wifi_core_code_fffffff007ff6c94:
// 0xfffffff007ff6c94: stp xzr, xzr, [x8, #0xd8]
stp xzr, xzr, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff007ff6c98
_n51_wifi_core_code_fffffff007ff6c98:
// 0xfffffff007ff6c98: str xzr, [x8, #0xe8]
str xzr, [x8, #0xe8]
.globl _n51_wifi_core_code_fffffff007ff6c9c
_n51_wifi_core_code_fffffff007ff6c9c:
// 0xfffffff007ff6c9c: ldr x8, [x23]
ldr x8, [x23]
.globl _n51_wifi_core_code_fffffff007ff6ca0
_n51_wifi_core_code_fffffff007ff6ca0:
// 0xfffffff007ff6ca0: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6ca4
_n51_wifi_core_code_fffffff007ff6ca4:
// 0xfffffff007ff6ca4: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff6ca8
_n51_wifi_core_code_fffffff007ff6ca8:
// 0xfffffff007ff6ca8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6cac
_n51_wifi_core_code_fffffff007ff6cac:
// 0xfffffff007ff6cac: cbz x0, #0xfffffff007ff6cd8
cbz x0, _n51_wifi_core_code_fffffff007ff6cd8
.globl _n51_wifi_core_code_fffffff007ff6cb0
_n51_wifi_core_code_fffffff007ff6cb0:
// 0xfffffff007ff6cb0: mov x1, x22
mov x1, x22
.globl _n51_wifi_core_code_fffffff007ff6cb4
_n51_wifi_core_code_fffffff007ff6cb4:
// 0xfffffff007ff6cb4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6cb8
_n51_wifi_core_code_fffffff007ff6cb8:
// 0xfffffff007ff6cb8: cbz x0, #0xfffffff007ff6cd8
cbz x0, _n51_wifi_core_code_fffffff007ff6cd8
.globl _n51_wifi_core_code_fffffff007ff6cbc
_n51_wifi_core_code_fffffff007ff6cbc:
// 0xfffffff007ff6cbc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6cc0
_n51_wifi_core_code_fffffff007ff6cc0:
// 0xfffffff007ff6cc0: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff6cc4
_n51_wifi_core_code_fffffff007ff6cc4:
// 0xfffffff007ff6cc4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6cc8
_n51_wifi_core_code_fffffff007ff6cc8:
// 0xfffffff007ff6cc8: str w0, [sp, #0x44]
str w0, [sp, #0x44]
.globl _n51_wifi_core_code_fffffff007ff6ccc
_n51_wifi_core_code_fffffff007ff6ccc:
// 0xfffffff007ff6ccc: ldp x0, x2, [x24, #-0x10]
ldp x0, x2, [x24, #-0x10]
.globl _n51_wifi_core_code_fffffff007ff6cd0
_n51_wifi_core_code_fffffff007ff6cd0:
// 0xfffffff007ff6cd0: add x1, sp, #0x44
add x1, sp, #0x44
.globl _n51_wifi_core_code_fffffff007ff6cd4
_n51_wifi_core_code_fffffff007ff6cd4:
// 0xfffffff007ff6cd4: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff007ff6cd8
_n51_wifi_core_code_fffffff007ff6cd8:
// 0xfffffff007ff6cd8: ldr x1, [x24], #0x18
ldr x1, [x24], #0x18
.globl _n51_wifi_core_code_fffffff007ff6cdc
_n51_wifi_core_code_fffffff007ff6cdc:
// 0xfffffff007ff6cdc: cbnz x1, #0xfffffff007ff6c9c
cbnz x1, _n51_wifi_core_code_fffffff007ff6c9c
.globl _n51_wifi_core_code_fffffff007ff6ce0
_n51_wifi_core_code_fffffff007ff6ce0:
// 0xfffffff007ff6ce0: ldur d0, [sp, #0x4c]
ldur d0, [sp, #0x4c]
.globl _n51_wifi_core_code_fffffff007ff6ce4
_n51_wifi_core_code_fffffff007ff6ce4:
// 0xfffffff007ff6ce4: mov v1.16b, v0.16b
mov v1.16b, v0.16b
.globl _n51_wifi_core_code_fffffff007ff6ce8
_n51_wifi_core_code_fffffff007ff6ce8:
// 0xfffffff007ff6ce8: orr v1.2s, #0x10
orr v1.2s, #0x10
.globl _n51_wifi_core_code_fffffff007ff6cec
_n51_wifi_core_code_fffffff007ff6cec:
// 0xfffffff007ff6cec: bic v0.2s, #0x10
bic v0.2s, #0x10
.globl _n51_wifi_core_code_fffffff007ff6cf0
_n51_wifi_core_code_fffffff007ff6cf0:
// 0xfffffff007ff6cf0: mov v1.s[1], v0.s[1]
mov v1.s[1], v0.s[1]
.globl _n51_wifi_core_code_fffffff007ff6cf4
_n51_wifi_core_code_fffffff007ff6cf4:
// 0xfffffff007ff6cf4: stur d1, [sp, #0x4c]
stur d1, [sp, #0x4c]
.globl _n51_wifi_core_code_fffffff007ff6cf8
_n51_wifi_core_code_fffffff007ff6cf8:
// 0xfffffff007ff6cf8: ldr x22, [x19, #0xad0]
ldr x22, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6cfc
_n51_wifi_core_code_fffffff007ff6cfc:
// 0xfffffff007ff6cfc: adr x1, #0xfffffff008028a3c
adrp x1, _n51_wifi_core_code_fffffff008028a3c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008028a3c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6d00
_n51_wifi_core_code_fffffff007ff6d00:
// 0xfffffff007ff6d00: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6d04
_n51_wifi_core_code_fffffff007ff6d04:
// 0xfffffff007ff6d04: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6d08
_n51_wifi_core_code_fffffff007ff6d08:
// 0xfffffff007ff6d08: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff6d0c
_n51_wifi_core_code_fffffff007ff6d0c:
// 0xfffffff007ff6d0c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6d10
_n51_wifi_core_code_fffffff007ff6d10:
// 0xfffffff007ff6d10: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6d14
_n51_wifi_core_code_fffffff007ff6d14:
// 0xfffffff007ff6d14: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff007ff6d18
_n51_wifi_core_code_fffffff007ff6d18:
// 0xfffffff007ff6d18: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6d1c
_n51_wifi_core_code_fffffff007ff6d1c:
// 0xfffffff007ff6d1c: add x2, sp, #0x48
add x2, sp, #0x48
.globl _n51_wifi_core_code_fffffff007ff6d20
_n51_wifi_core_code_fffffff007ff6d20:
// 0xfffffff007ff6d20: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff6d24
_n51_wifi_core_code_fffffff007ff6d24:
// 0xfffffff007ff6d24: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6d28
_n51_wifi_core_code_fffffff007ff6d28:
// 0xfffffff007ff6d28: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6d2c
_n51_wifi_core_code_fffffff007ff6d2c:
// 0xfffffff007ff6d2c: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6d30
_n51_wifi_core_code_fffffff007ff6d30:
// 0xfffffff007ff6d30: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6d34
_n51_wifi_core_code_fffffff007ff6d34:
// 0xfffffff007ff6d34: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6d38
_n51_wifi_core_code_fffffff007ff6d38:
// 0xfffffff007ff6d38: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6d3c
_n51_wifi_core_code_fffffff007ff6d3c:
// 0xfffffff007ff6d3c: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6d40
_n51_wifi_core_code_fffffff007ff6d40:
// 0xfffffff007ff6d40: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6d44
_n51_wifi_core_code_fffffff007ff6d44:
// 0xfffffff007ff6d44: add x1, x1, #0x44c
adrp x1, L_n51_core_startup_string_fffffff00724a44c@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a44c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6d48
_n51_wifi_core_code_fffffff007ff6d48:
// 0xfffffff007ff6d48: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6d4c
_n51_wifi_core_code_fffffff007ff6d4c:
// 0xfffffff007ff6d4c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6d50
_n51_wifi_core_code_fffffff007ff6d50:
// 0xfffffff007ff6d50: cbz x0, #0xfffffff007ff6db4
cbz x0, _n51_wifi_core_code_fffffff007ff6db4
.globl _n51_wifi_core_code_fffffff007ff6d54
_n51_wifi_core_code_fffffff007ff6d54:
// 0xfffffff007ff6d54: adrp x8, #0xfffffff0073e1000
nop
.globl _n51_wifi_core_code_fffffff007ff6d58
_n51_wifi_core_code_fffffff007ff6d58:
// 0xfffffff007ff6d58: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6d5c
_n51_wifi_core_code_fffffff007ff6d5c:
// 0xfffffff007ff6d5c: ldr x1, [x8, #0x120]
adrp x1, __ZN8OSNumber10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN8OSNumber10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6d60
_n51_wifi_core_code_fffffff007ff6d60:
// 0xfffffff007ff6d60: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6d64
_n51_wifi_core_code_fffffff007ff6d64:
// 0xfffffff007ff6d64: cbz x0, #0xfffffff007ff6db4
cbz x0, _n51_wifi_core_code_fffffff007ff6db4
.globl _n51_wifi_core_code_fffffff007ff6d68
_n51_wifi_core_code_fffffff007ff6d68:
// 0xfffffff007ff6d68: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6d6c
_n51_wifi_core_code_fffffff007ff6d6c:
// 0xfffffff007ff6d6c: ldr x8, [x8, #0xa0]
ldr x8, [x8, #168]
.globl _n51_wifi_core_code_fffffff007ff6d70
_n51_wifi_core_code_fffffff007ff6d70:
// 0xfffffff007ff6d70: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6d74
_n51_wifi_core_code_fffffff007ff6d74:
// 0xfffffff007ff6d74: str w0, [x19, #0x1a74]
str w0, [x19, #6804]
.globl _n51_wifi_core_code_fffffff007ff6d78
_n51_wifi_core_code_fffffff007ff6d78:
// 0xfffffff007ff6d78: ldr x22, [x19, #0xad0]
ldr x22, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6d7c
_n51_wifi_core_code_fffffff007ff6d7c:
// 0xfffffff007ff6d7c: mov w1, #0xb70
mov w1, #0xb70
.globl _n51_wifi_core_code_fffffff007ff6d80
_n51_wifi_core_code_fffffff007ff6d80:
// 0xfffffff007ff6d80: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff6d84
_n51_wifi_core_code_fffffff007ff6d84:
// 0xfffffff007ff6d84: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6d88
_n51_wifi_core_code_fffffff007ff6d88:
// 0xfffffff007ff6d88: bl #0xfffffff007bd8c2c
add x1, x1, #80
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6d8c
_n51_wifi_core_code_fffffff007ff6d8c:
// 0xfffffff007ff6d8c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6d90
_n51_wifi_core_code_fffffff007ff6d90:
// 0xfffffff007ff6d90: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff007ff6d94
_n51_wifi_core_code_fffffff007ff6d94:
// 0xfffffff007ff6d94: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6d98
_n51_wifi_core_code_fffffff007ff6d98:
// 0xfffffff007ff6d98: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff6d9c
_n51_wifi_core_code_fffffff007ff6d9c:
// 0xfffffff007ff6d9c: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff6da0
_n51_wifi_core_code_fffffff007ff6da0:
// 0xfffffff007ff6da0: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6da4
_n51_wifi_core_code_fffffff007ff6da4:
// 0xfffffff007ff6da4: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6da8
_n51_wifi_core_code_fffffff007ff6da8:
// 0xfffffff007ff6da8: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6dac
_n51_wifi_core_code_fffffff007ff6dac:
// 0xfffffff007ff6dac: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6db0
_n51_wifi_core_code_fffffff007ff6db0:
// 0xfffffff007ff6db0: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6db4
_n51_wifi_core_code_fffffff007ff6db4:
// 0xfffffff007ff6db4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6db8
_n51_wifi_core_code_fffffff007ff6db8:
// 0xfffffff007ff6db8: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6dbc
_n51_wifi_core_code_fffffff007ff6dbc:
// 0xfffffff007ff6dbc: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6dc0
_n51_wifi_core_code_fffffff007ff6dc0:
// 0xfffffff007ff6dc0: add x1, x1, #0x45a
adrp x1, L_n51_core_startup_string_fffffff00724a45a@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a45a@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6dc4
_n51_wifi_core_code_fffffff007ff6dc4:
// 0xfffffff007ff6dc4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6dc8
_n51_wifi_core_code_fffffff007ff6dc8:
// 0xfffffff007ff6dc8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6dcc
_n51_wifi_core_code_fffffff007ff6dcc:
// 0xfffffff007ff6dcc: cbz x0, #0xfffffff007ff6e7c
cbz x0, _n51_wifi_core_code_fffffff007ff6e7c
.globl _n51_wifi_core_code_fffffff007ff6dd0
_n51_wifi_core_code_fffffff007ff6dd0:
// 0xfffffff007ff6dd0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff6dd4
_n51_wifi_core_code_fffffff007ff6dd4:
// 0xfffffff007ff6dd4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6dd8
_n51_wifi_core_code_fffffff007ff6dd8:
// 0xfffffff007ff6dd8: cbz x0, #0xfffffff007ff6e7c
cbz x0, _n51_wifi_core_code_fffffff007ff6e7c
.globl _n51_wifi_core_code_fffffff007ff6ddc
_n51_wifi_core_code_fffffff007ff6ddc:
// 0xfffffff007ff6ddc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6de0
_n51_wifi_core_code_fffffff007ff6de0:
// 0xfffffff007ff6de0: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6de4
_n51_wifi_core_code_fffffff007ff6de4:
// 0xfffffff007ff6de4: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6de8
_n51_wifi_core_code_fffffff007ff6de8:
// 0xfffffff007ff6de8: add x1, x1, #0x47e
adrp x1, L_n51_core_startup_string_fffffff00724a47e@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a47e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6dec
_n51_wifi_core_code_fffffff007ff6dec:
// 0xfffffff007ff6dec: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6df0
_n51_wifi_core_code_fffffff007ff6df0:
// 0xfffffff007ff6df0: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6df4
_n51_wifi_core_code_fffffff007ff6df4:
// 0xfffffff007ff6df4: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6df8
_n51_wifi_core_code_fffffff007ff6df8:
// 0xfffffff007ff6df8: ldr x1, [x8, #0x538]
adrp x1, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6dfc
_n51_wifi_core_code_fffffff007ff6dfc:
// 0xfffffff007ff6dfc: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6e00
_n51_wifi_core_code_fffffff007ff6e00:
// 0xfffffff007ff6e00: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ff6e04
_n51_wifi_core_code_fffffff007ff6e04:
// 0xfffffff007ff6e04: adrp x9, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6e08
_n51_wifi_core_code_fffffff007ff6e08:
// 0xfffffff007ff6e08: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6e0c
_n51_wifi_core_code_fffffff007ff6e0c:
// 0xfffffff007ff6e0c: ldr x9, [x9, #0x670]
adrp x9, _kOSBooleanTrue@GOTPAGE
ldr x9, [x9, _kOSBooleanTrue@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007ff6e10
_n51_wifi_core_code_fffffff007ff6e10:
// 0xfffffff007ff6e10: ldr x9, [x9]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007ff6e14
_n51_wifi_core_code_fffffff007ff6e14:
// 0xfffffff007ff6e14: cmp x9, x0
cmp x9, x0
.globl _n51_wifi_core_code_fffffff007ff6e18
_n51_wifi_core_code_fffffff007ff6e18:
// 0xfffffff007ff6e18: cset w10, eq
cset w10, eq
.globl _n51_wifi_core_code_fffffff007ff6e1c
_n51_wifi_core_code_fffffff007ff6e1c:
// 0xfffffff007ff6e1c: str w10, [sp, #0x70]
str w10, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff6e20
_n51_wifi_core_code_fffffff007ff6e20:
// 0xfffffff007ff6e20: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff6e24
_n51_wifi_core_code_fffffff007ff6e24:
// 0xfffffff007ff6e24: ldr x10, [x0, #0x138]
ldr x10, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff6e28
_n51_wifi_core_code_fffffff007ff6e28:
// 0xfffffff007ff6e28: ldr w11, [x10, #8]
ldr w11, [x10, #8]
.globl _n51_wifi_core_code_fffffff007ff6e2c
_n51_wifi_core_code_fffffff007ff6e2c:
// 0xfffffff007ff6e2c: cmp w11, #4
cmp w11, #4
.globl _n51_wifi_core_code_fffffff007ff6e30
_n51_wifi_core_code_fffffff007ff6e30:
// 0xfffffff007ff6e30: b.lt #0xfffffff007ff6e3c
b.lt _n51_wifi_core_code_fffffff007ff6e3c
.globl _n51_wifi_core_code_fffffff007ff6e34
_n51_wifi_core_code_fffffff007ff6e34:
// 0xfffffff007ff6e34: ldrb w10, [x10, #0x20]
ldrb w10, [x10, #0x20]
.globl _n51_wifi_core_code_fffffff007ff6e38
_n51_wifi_core_code_fffffff007ff6e38:
// 0xfffffff007ff6e38: tbnz w10, #5, #0xfffffff007ff724c
tbnz w10, #5, _n51_wifi_core_code_fffffff007ff724c
.globl _n51_wifi_core_code_fffffff007ff6e3c
_n51_wifi_core_code_fffffff007ff6e3c:
// 0xfffffff007ff6e3c: ldr x22, [x19, #0xad0]
ldr x22, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6e40
_n51_wifi_core_code_fffffff007ff6e40:
// 0xfffffff007ff6e40: adr x1, #0xfffffff008028bd8
adrp x1, _n51_wifi_core_code_fffffff008028bd8@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008028bd8@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6e44
_n51_wifi_core_code_fffffff007ff6e44:
// 0xfffffff007ff6e44: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6e48
_n51_wifi_core_code_fffffff007ff6e48:
// 0xfffffff007ff6e48: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6e4c
_n51_wifi_core_code_fffffff007ff6e4c:
// 0xfffffff007ff6e4c: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff6e50
_n51_wifi_core_code_fffffff007ff6e50:
// 0xfffffff007ff6e50: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6e54
_n51_wifi_core_code_fffffff007ff6e54:
// 0xfffffff007ff6e54: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6e58
_n51_wifi_core_code_fffffff007ff6e58:
// 0xfffffff007ff6e58: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff007ff6e5c
_n51_wifi_core_code_fffffff007ff6e5c:
// 0xfffffff007ff6e5c: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6e60
_n51_wifi_core_code_fffffff007ff6e60:
// 0xfffffff007ff6e60: add x2, sp, #0x70
add x2, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff6e64
_n51_wifi_core_code_fffffff007ff6e64:
// 0xfffffff007ff6e64: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff6e68
_n51_wifi_core_code_fffffff007ff6e68:
// 0xfffffff007ff6e68: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6e6c
_n51_wifi_core_code_fffffff007ff6e6c:
// 0xfffffff007ff6e6c: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6e70
_n51_wifi_core_code_fffffff007ff6e70:
// 0xfffffff007ff6e70: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6e74
_n51_wifi_core_code_fffffff007ff6e74:
// 0xfffffff007ff6e74: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6e78
_n51_wifi_core_code_fffffff007ff6e78:
// 0xfffffff007ff6e78: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6e7c
_n51_wifi_core_code_fffffff007ff6e7c:
// 0xfffffff007ff6e7c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6e80
_n51_wifi_core_code_fffffff007ff6e80:
// 0xfffffff007ff6e80: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6e84
_n51_wifi_core_code_fffffff007ff6e84:
// 0xfffffff007ff6e84: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6e88
_n51_wifi_core_code_fffffff007ff6e88:
// 0xfffffff007ff6e88: add x1, x1, #0x4f0
adrp x1, L_n51_core_startup_string_fffffff00724a4f0@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a4f0@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6e8c
_n51_wifi_core_code_fffffff007ff6e8c:
// 0xfffffff007ff6e8c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6e90
_n51_wifi_core_code_fffffff007ff6e90:
// 0xfffffff007ff6e90: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6e94
_n51_wifi_core_code_fffffff007ff6e94:
// 0xfffffff007ff6e94: cbz x0, #0xfffffff007ff6f44
cbz x0, _n51_wifi_core_code_fffffff007ff6f44
.globl _n51_wifi_core_code_fffffff007ff6e98
_n51_wifi_core_code_fffffff007ff6e98:
// 0xfffffff007ff6e98: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff6e9c
_n51_wifi_core_code_fffffff007ff6e9c:
// 0xfffffff007ff6e9c: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6ea0
_n51_wifi_core_code_fffffff007ff6ea0:
// 0xfffffff007ff6ea0: cbz x0, #0xfffffff007ff6f44
cbz x0, _n51_wifi_core_code_fffffff007ff6f44
.globl _n51_wifi_core_code_fffffff007ff6ea4
_n51_wifi_core_code_fffffff007ff6ea4:
// 0xfffffff007ff6ea4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6ea8
_n51_wifi_core_code_fffffff007ff6ea8:
// 0xfffffff007ff6ea8: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6eac
_n51_wifi_core_code_fffffff007ff6eac:
// 0xfffffff007ff6eac: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6eb0
_n51_wifi_core_code_fffffff007ff6eb0:
// 0xfffffff007ff6eb0: add x1, x1, #0x516
adrp x1, L_n51_core_startup_string_fffffff00724a516@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a516@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6eb4
_n51_wifi_core_code_fffffff007ff6eb4:
// 0xfffffff007ff6eb4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6eb8
_n51_wifi_core_code_fffffff007ff6eb8:
// 0xfffffff007ff6eb8: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6ebc
_n51_wifi_core_code_fffffff007ff6ebc:
// 0xfffffff007ff6ebc: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6ec0
_n51_wifi_core_code_fffffff007ff6ec0:
// 0xfffffff007ff6ec0: ldr x1, [x8, #0x538]
adrp x1, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6ec4
_n51_wifi_core_code_fffffff007ff6ec4:
// 0xfffffff007ff6ec4: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6ec8
_n51_wifi_core_code_fffffff007ff6ec8:
// 0xfffffff007ff6ec8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ff6ecc
_n51_wifi_core_code_fffffff007ff6ecc:
// 0xfffffff007ff6ecc: adrp x9, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6ed0
_n51_wifi_core_code_fffffff007ff6ed0:
// 0xfffffff007ff6ed0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6ed4
_n51_wifi_core_code_fffffff007ff6ed4:
// 0xfffffff007ff6ed4: ldr x9, [x9, #0x670]
adrp x9, _kOSBooleanTrue@GOTPAGE
ldr x9, [x9, _kOSBooleanTrue@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007ff6ed8
_n51_wifi_core_code_fffffff007ff6ed8:
// 0xfffffff007ff6ed8: ldr x9, [x9]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007ff6edc
_n51_wifi_core_code_fffffff007ff6edc:
// 0xfffffff007ff6edc: cmp x9, x0
cmp x9, x0
.globl _n51_wifi_core_code_fffffff007ff6ee0
_n51_wifi_core_code_fffffff007ff6ee0:
// 0xfffffff007ff6ee0: cset w10, eq
cset w10, eq
.globl _n51_wifi_core_code_fffffff007ff6ee4
_n51_wifi_core_code_fffffff007ff6ee4:
// 0xfffffff007ff6ee4: str w10, [sp, #0x70]
str w10, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff6ee8
_n51_wifi_core_code_fffffff007ff6ee8:
// 0xfffffff007ff6ee8: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff6eec
_n51_wifi_core_code_fffffff007ff6eec:
// 0xfffffff007ff6eec: ldr x10, [x0, #0x138]
ldr x10, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff6ef0
_n51_wifi_core_code_fffffff007ff6ef0:
// 0xfffffff007ff6ef0: ldr w11, [x10, #8]
ldr w11, [x10, #8]
.globl _n51_wifi_core_code_fffffff007ff6ef4
_n51_wifi_core_code_fffffff007ff6ef4:
// 0xfffffff007ff6ef4: cmp w11, #4
cmp w11, #4
.globl _n51_wifi_core_code_fffffff007ff6ef8
_n51_wifi_core_code_fffffff007ff6ef8:
// 0xfffffff007ff6ef8: b.lt #0xfffffff007ff6f04
b.lt _n51_wifi_core_code_fffffff007ff6f04
.globl _n51_wifi_core_code_fffffff007ff6efc
_n51_wifi_core_code_fffffff007ff6efc:
// 0xfffffff007ff6efc: ldrb w10, [x10, #0x20]
ldrb w10, [x10, #0x20]
.globl _n51_wifi_core_code_fffffff007ff6f00
_n51_wifi_core_code_fffffff007ff6f00:
// 0xfffffff007ff6f00: tbnz w10, #5, #0xfffffff007ff728c
tbnz w10, #5, _n51_wifi_core_code_fffffff007ff728c
.globl _n51_wifi_core_code_fffffff007ff6f04
_n51_wifi_core_code_fffffff007ff6f04:
// 0xfffffff007ff6f04: ldr x22, [x19, #0xad0]
ldr x22, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6f08
_n51_wifi_core_code_fffffff007ff6f08:
// 0xfffffff007ff6f08: adr x1, #0xfffffff008028bf0
adrp x1, _n51_wifi_core_code_fffffff008028bf0@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008028bf0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6f0c
_n51_wifi_core_code_fffffff007ff6f0c:
// 0xfffffff007ff6f0c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6f10
_n51_wifi_core_code_fffffff007ff6f10:
// 0xfffffff007ff6f10: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6f14
_n51_wifi_core_code_fffffff007ff6f14:
// 0xfffffff007ff6f14: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff6f18
_n51_wifi_core_code_fffffff007ff6f18:
// 0xfffffff007ff6f18: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6f1c
_n51_wifi_core_code_fffffff007ff6f1c:
// 0xfffffff007ff6f1c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6f20
_n51_wifi_core_code_fffffff007ff6f20:
// 0xfffffff007ff6f20: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff007ff6f24
_n51_wifi_core_code_fffffff007ff6f24:
// 0xfffffff007ff6f24: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6f28
_n51_wifi_core_code_fffffff007ff6f28:
// 0xfffffff007ff6f28: add x2, sp, #0x70
add x2, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff6f2c
_n51_wifi_core_code_fffffff007ff6f2c:
// 0xfffffff007ff6f2c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff6f30
_n51_wifi_core_code_fffffff007ff6f30:
// 0xfffffff007ff6f30: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff6f34
_n51_wifi_core_code_fffffff007ff6f34:
// 0xfffffff007ff6f34: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff6f38
_n51_wifi_core_code_fffffff007ff6f38:
// 0xfffffff007ff6f38: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff6f3c
_n51_wifi_core_code_fffffff007ff6f3c:
// 0xfffffff007ff6f3c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6f40
_n51_wifi_core_code_fffffff007ff6f40:
// 0xfffffff007ff6f40: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff6f44
_n51_wifi_core_code_fffffff007ff6f44:
// 0xfffffff007ff6f44: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff6f48
_n51_wifi_core_code_fffffff007ff6f48:
// 0xfffffff007ff6f48: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6f4c
_n51_wifi_core_code_fffffff007ff6f4c:
// 0xfffffff007ff6f4c: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6f50
_n51_wifi_core_code_fffffff007ff6f50:
// 0xfffffff007ff6f50: add x1, x1, #0x564
adrp x1, L_n51_core_startup_string_fffffff00724a564@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a564@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6f54
_n51_wifi_core_code_fffffff007ff6f54:
// 0xfffffff007ff6f54: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff6f58
_n51_wifi_core_code_fffffff007ff6f58:
// 0xfffffff007ff6f58: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6f5c
_n51_wifi_core_code_fffffff007ff6f5c:
// 0xfffffff007ff6f5c: cbz x0, #0xfffffff007ff7014
cbz x0, _n51_wifi_core_code_fffffff007ff7014
.globl _n51_wifi_core_code_fffffff007ff6f60
_n51_wifi_core_code_fffffff007ff6f60:
// 0xfffffff007ff6f60: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff6f64
_n51_wifi_core_code_fffffff007ff6f64:
// 0xfffffff007ff6f64: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6f68
_n51_wifi_core_code_fffffff007ff6f68:
// 0xfffffff007ff6f68: mov x22, x23
mov x22, x23
.globl _n51_wifi_core_code_fffffff007ff6f6c
_n51_wifi_core_code_fffffff007ff6f6c:
// 0xfffffff007ff6f6c: cbz x0, #0xfffffff007ff5d70
cbz x0, _n51_wifi_core_code_fffffff007ff5d70
.globl _n51_wifi_core_code_fffffff007ff6f70
_n51_wifi_core_code_fffffff007ff6f70:
// 0xfffffff007ff6f70: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff6f74
_n51_wifi_core_code_fffffff007ff6f74:
// 0xfffffff007ff6f74: ldr x8, [x8, #0x130]
ldr x8, [x8, #312]
.globl _n51_wifi_core_code_fffffff007ff6f78
_n51_wifi_core_code_fffffff007ff6f78:
// 0xfffffff007ff6f78: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff6f7c
_n51_wifi_core_code_fffffff007ff6f7c:
// 0xfffffff007ff6f7c: add x1, x1, #0x594
adrp x1, L_n51_core_startup_string_fffffff00724a594@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a594@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff6f80
_n51_wifi_core_code_fffffff007ff6f80:
// 0xfffffff007ff6f80: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff6f84
_n51_wifi_core_code_fffffff007ff6f84:
// 0xfffffff007ff6f84: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6f88
_n51_wifi_core_code_fffffff007ff6f88:
// 0xfffffff007ff6f88: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6f8c
_n51_wifi_core_code_fffffff007ff6f8c:
// 0xfffffff007ff6f8c: ldr x1, [x8, #0x538]
adrp x1, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6f90
_n51_wifi_core_code_fffffff007ff6f90:
// 0xfffffff007ff6f90: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff6f94
_n51_wifi_core_code_fffffff007ff6f94:
// 0xfffffff007ff6f94: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff6f98
_n51_wifi_core_code_fffffff007ff6f98:
// 0xfffffff007ff6f98: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff6f9c
_n51_wifi_core_code_fffffff007ff6f9c:
// 0xfffffff007ff6f9c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff6fa0
_n51_wifi_core_code_fffffff007ff6fa0:
// 0xfffffff007ff6fa0: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff6fa4
_n51_wifi_core_code_fffffff007ff6fa4:
// 0xfffffff007ff6fa4: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ff6fa8
_n51_wifi_core_code_fffffff007ff6fa8:
// 0xfffffff007ff6fa8: b.lt #0xfffffff007ff6fb4
b.lt _n51_wifi_core_code_fffffff007ff6fb4
.globl _n51_wifi_core_code_fffffff007ff6fac
_n51_wifi_core_code_fffffff007ff6fac:
// 0xfffffff007ff6fac: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007ff6fb0
_n51_wifi_core_code_fffffff007ff6fb0:
// 0xfffffff007ff6fb0: tbnz w8, #5, #0xfffffff007ff72cc
tbnz w8, #5, _n51_wifi_core_code_fffffff007ff72cc
.globl _n51_wifi_core_code_fffffff007ff6fb4
_n51_wifi_core_code_fffffff007ff6fb4:
// 0xfffffff007ff6fb4: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff6fb8
_n51_wifi_core_code_fffffff007ff6fb8:
// 0xfffffff007ff6fb8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6fbc
_n51_wifi_core_code_fffffff007ff6fbc:
// 0xfffffff007ff6fbc: ldr x8, [x8, #0x670]
adrp x8, _kOSBooleanTrue@GOTPAGE
ldr x8, [x8, _kOSBooleanTrue@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff6fc0
_n51_wifi_core_code_fffffff007ff6fc0:
// 0xfffffff007ff6fc0: ldr x8, [x8]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff6fc4
_n51_wifi_core_code_fffffff007ff6fc4:
// 0xfffffff007ff6fc4: cmp x8, x20
cmp x8, x20
.globl _n51_wifi_core_code_fffffff007ff6fc8
_n51_wifi_core_code_fffffff007ff6fc8:
// 0xfffffff007ff6fc8: cset w8, eq
cset w8, eq
.globl _n51_wifi_core_code_fffffff007ff6fcc
_n51_wifi_core_code_fffffff007ff6fcc:
// 0xfffffff007ff6fcc: str w8, [sp, #0x70]
str w8, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff6fd0
_n51_wifi_core_code_fffffff007ff6fd0:
// 0xfffffff007ff6fd0: ldr x20, [x19, #0xad0]
ldr x20, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff6fd4
_n51_wifi_core_code_fffffff007ff6fd4:
// 0xfffffff007ff6fd4: adr x1, #0xfffffff008028c38
adrp x1, _n51_wifi_core_code_fffffff008028c38@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008028c38@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff6fd8
_n51_wifi_core_code_fffffff007ff6fd8:
// 0xfffffff007ff6fd8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff6fdc
_n51_wifi_core_code_fffffff007ff6fdc:
// 0xfffffff007ff6fdc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff6fe0
_n51_wifi_core_code_fffffff007ff6fe0:
// 0xfffffff007ff6fe0: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff6fe4
_n51_wifi_core_code_fffffff007ff6fe4:
// 0xfffffff007ff6fe4: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff6fe8
_n51_wifi_core_code_fffffff007ff6fe8:
// 0xfffffff007ff6fe8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff6fec
_n51_wifi_core_code_fffffff007ff6fec:
// 0xfffffff007ff6fec: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff6ff0
_n51_wifi_core_code_fffffff007ff6ff0:
// 0xfffffff007ff6ff0: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff6ff4
_n51_wifi_core_code_fffffff007ff6ff4:
// 0xfffffff007ff6ff4: add x2, sp, #0x70
add x2, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff6ff8
_n51_wifi_core_code_fffffff007ff6ff8:
// 0xfffffff007ff6ff8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff6ffc
_n51_wifi_core_code_fffffff007ff6ffc:
// 0xfffffff007ff6ffc: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff007ff7000
_n51_wifi_core_code_fffffff007ff7000:
// 0xfffffff007ff7000: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff7004
_n51_wifi_core_code_fffffff007ff7004:
// 0xfffffff007ff7004: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff7008
_n51_wifi_core_code_fffffff007ff7008:
// 0xfffffff007ff7008: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff700c
_n51_wifi_core_code_fffffff007ff700c:
// 0xfffffff007ff700c: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007ff7010
_n51_wifi_core_code_fffffff007ff7010:
// 0xfffffff007ff7010: b #0xfffffff007ff5d70
b _n51_wifi_core_code_fffffff007ff5d70
.globl _n51_wifi_core_code_fffffff007ff7014
_n51_wifi_core_code_fffffff007ff7014:
// 0xfffffff007ff7014: mov x22, x23
mov x22, x23
.globl _n51_wifi_core_code_fffffff007ff7018
_n51_wifi_core_code_fffffff007ff7018:
// 0xfffffff007ff7018: b #0xfffffff007ff5d70
b _n51_wifi_core_code_fffffff007ff5d70
.globl _n51_wifi_core_code_fffffff007ff701c
_n51_wifi_core_code_fffffff007ff701c:
// 0xfffffff007ff701c: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff007ff7020
_n51_wifi_core_code_fffffff007ff7020:
// 0xfffffff007ff7020: strb w8, [x19, #0xe20]
strb w8, [x19, #3648]
.globl _n51_wifi_core_code_fffffff007ff7024
_n51_wifi_core_code_fffffff007ff7024:
// 0xfffffff007ff7024: ldr x0, [x19, #0x1b98]
ldr x0, [x19, #7096]
.globl _n51_wifi_core_code_fffffff007ff7028
_n51_wifi_core_code_fffffff007ff7028:
// 0xfffffff007ff7028: mov w1, #1
mov w1, #1
.globl _n51_wifi_core_code_fffffff007ff702c
_n51_wifi_core_code_fffffff007ff702c:
// 0xfffffff007ff702c: bl #0xfffffff007fc2958
bl _n51_wifi_native_interface_trigger_disconnect
.globl _n51_wifi_core_code_fffffff007ff7030
_n51_wifi_core_code_fffffff007ff7030:
// 0xfffffff007ff7030: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff7034
_n51_wifi_core_code_fffffff007ff7034:
// 0xfffffff007ff7034: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff7038
_n51_wifi_core_code_fffffff007ff7038:
// 0xfffffff007ff7038: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff703c
_n51_wifi_core_code_fffffff007ff703c:
// 0xfffffff007ff703c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff007ff7040
_n51_wifi_core_code_fffffff007ff7040:
// 0xfffffff007ff7040: b.lt #0xfffffff007ff5b74
b.lt _n51_wifi_core_code_fffffff007ff5b74
.globl _n51_wifi_core_code_fffffff007ff7044
_n51_wifi_core_code_fffffff007ff7044:
// 0xfffffff007ff7044: mov w8, #0x12df
mov w8, #0x12df
.globl _n51_wifi_core_code_fffffff007ff7048
_n51_wifi_core_code_fffffff007ff7048:
// 0xfffffff007ff7048: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff704c
_n51_wifi_core_code_fffffff007ff704c:
// 0xfffffff007ff704c: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7050
_n51_wifi_core_code_fffffff007ff7050:
// 0xfffffff007ff7050: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff7054
_n51_wifi_core_code_fffffff007ff7054:
// 0xfffffff007ff7054: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff7058
_n51_wifi_core_code_fffffff007ff7058:
// 0xfffffff007ff7058: add x1, x1, #0xcaf
adrp x1, L_n51_core_startup_string_fffffff007249caf@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249caf@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff705c
_n51_wifi_core_code_fffffff007ff705c:
// 0xfffffff007ff705c: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff007ff7060
_n51_wifi_core_code_fffffff007ff7060:
// 0xfffffff007ff7060: b #0xfffffff007ff5b74
b _n51_wifi_core_code_fffffff007ff5b74
.globl _n51_wifi_core_code_fffffff007ff7064
_n51_wifi_core_code_fffffff007ff7064:
// 0xfffffff007ff7064: ldr x8, [x25]
ldr x8, [x25]
.globl _n51_wifi_core_code_fffffff007ff7068
_n51_wifi_core_code_fffffff007ff7068:
// 0xfffffff007ff7068: ldr x8, [x8, #0x80]
ldr x8, [x8, #136]
.globl _n51_wifi_core_code_fffffff007ff706c
_n51_wifi_core_code_fffffff007ff706c:
// 0xfffffff007ff706c: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff007ff7070
_n51_wifi_core_code_fffffff007ff7070:
// 0xfffffff007ff7070: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7074
_n51_wifi_core_code_fffffff007ff7074:
// 0xfffffff007ff7074: adrp x8, #0xfffffff0071c6000
nop
.globl _n51_wifi_core_code_fffffff007ff7078
_n51_wifi_core_code_fffffff007ff7078:
// 0xfffffff007ff7078: add x8, x8, #0x925
adrp x8, L_n51_core_startup_string_fffffff0071c6925@PAGE
add x8, x8, L_n51_core_startup_string_fffffff0071c6925@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff707c
_n51_wifi_core_code_fffffff007ff707c:
// 0xfffffff007ff707c: adrp x9, #0xfffffff0071c6000
nop
.globl _n51_wifi_core_code_fffffff007ff7080
_n51_wifi_core_code_fffffff007ff7080:
// 0xfffffff007ff7080: add x9, x9, #0x920
adrp x9, L_n51_core_startup_string_fffffff0071c6920@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071c6920@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7084
_n51_wifi_core_code_fffffff007ff7084:
// 0xfffffff007ff7084: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff007ff7088
_n51_wifi_core_code_fffffff007ff7088:
// 0xfffffff007ff7088: csel x8, x9, x8, ne
csel x8, x9, x8, ne
.globl _n51_wifi_core_code_fffffff007ff708c
_n51_wifi_core_code_fffffff007ff708c:
// 0xfffffff007ff708c: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff7090
_n51_wifi_core_code_fffffff007ff7090:
// 0xfffffff007ff7090: mov w8, #0x1324
mov w8, #0x1324
.globl _n51_wifi_core_code_fffffff007ff7094
_n51_wifi_core_code_fffffff007ff7094:
// 0xfffffff007ff7094: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff7098
_n51_wifi_core_code_fffffff007ff7098:
// 0xfffffff007ff7098: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff709c
_n51_wifi_core_code_fffffff007ff709c:
// 0xfffffff007ff709c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff70a0
_n51_wifi_core_code_fffffff007ff70a0:
// 0xfffffff007ff70a0: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff70a4
_n51_wifi_core_code_fffffff007ff70a4:
// 0xfffffff007ff70a4: add x1, x1, #0xdc1
adrp x1, L_n51_core_startup_string_fffffff007249dc1@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249dc1@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff70a8
_n51_wifi_core_code_fffffff007ff70a8:
// 0xfffffff007ff70a8: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff70ac
_n51_wifi_core_code_fffffff007ff70ac:
// 0xfffffff007ff70ac: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff70b0
_n51_wifi_core_code_fffffff007ff70b0:
// 0xfffffff007ff70b0: b #0xfffffff007ff5d60
b _n51_wifi_core_code_fffffff007ff5d60
.globl _n51_wifi_core_code_fffffff007ff70b4
_n51_wifi_core_code_fffffff007ff70b4:
// 0xfffffff007ff70b4: mov w8, #0x1284
mov w8, #0x1284
.globl _n51_wifi_core_code_fffffff007ff70b8
_n51_wifi_core_code_fffffff007ff70b8:
// 0xfffffff007ff70b8: adrp x9, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff70bc
_n51_wifi_core_code_fffffff007ff70bc:
// 0xfffffff007ff70bc: add x9, x9, #0xf2a
adrp x9, L_n51_core_startup_string_fffffff007249f2a@PAGE
add x9, x9, L_n51_core_startup_string_fffffff007249f2a@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff70c0
_n51_wifi_core_code_fffffff007ff70c0:
// 0xfffffff007ff70c0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff70c4
_n51_wifi_core_code_fffffff007ff70c4:
// 0xfffffff007ff70c4: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff70c8
_n51_wifi_core_code_fffffff007ff70c8:
// 0xfffffff007ff70c8: add x1, x1, #0xed5
adrp x1, L_n51_core_startup_string_fffffff007249ed5@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249ed5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff70cc
_n51_wifi_core_code_fffffff007ff70cc:
// 0xfffffff007ff70cc: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff70d0
_n51_wifi_core_code_fffffff007ff70d0:
// 0xfffffff007ff70d0: b #0xfffffff007ff60f0
b _n51_wifi_core_code_fffffff007ff60f0
.globl _n51_wifi_core_code_fffffff007ff70d4
_n51_wifi_core_code_fffffff007ff70d4:
// 0xfffffff007ff70d4: mov w8, #0x13cc
mov w8, #0x13cc
.globl _n51_wifi_core_code_fffffff007ff70d8
_n51_wifi_core_code_fffffff007ff70d8:
// 0xfffffff007ff70d8: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff70dc
_n51_wifi_core_code_fffffff007ff70dc:
// 0xfffffff007ff70dc: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff70e0
_n51_wifi_core_code_fffffff007ff70e0:
// 0xfffffff007ff70e0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff70e4
_n51_wifi_core_code_fffffff007ff70e4:
// 0xfffffff007ff70e4: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff70e8
_n51_wifi_core_code_fffffff007ff70e8:
// 0xfffffff007ff70e8: add x1, x1, #0x3e
adrp x1, L_n51_core_startup_string_fffffff00724a03e@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a03e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff70ec
_n51_wifi_core_code_fffffff007ff70ec:
// 0xfffffff007ff70ec: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff70f0
_n51_wifi_core_code_fffffff007ff70f0:
// 0xfffffff007ff70f0: b #0xfffffff007ff6438
b _n51_wifi_core_code_fffffff007ff6438
.globl _n51_wifi_core_code_fffffff007ff70f4
_n51_wifi_core_code_fffffff007ff70f4:
// 0xfffffff007ff70f4: ldrh w8, [x19, #0x1a5c]
ldrh w8, [x19, #6780]
.globl _n51_wifi_core_code_fffffff007ff70f8
_n51_wifi_core_code_fffffff007ff70f8:
// 0xfffffff007ff70f8: ldrh w9, [x19, #0x1a5e]
ldrh w9, [x19, #6782]
.globl _n51_wifi_core_code_fffffff007ff70fc
_n51_wifi_core_code_fffffff007ff70fc:
// 0xfffffff007ff70fc: ldrh w10, [x19, #0x1a60]
ldrh w10, [x19, #6784]
.globl _n51_wifi_core_code_fffffff007ff7100
_n51_wifi_core_code_fffffff007ff7100:
// 0xfffffff007ff7100: ldrh w11, [x19, #0x1a62]
ldrh w11, [x19, #6786]
.globl _n51_wifi_core_code_fffffff007ff7104
_n51_wifi_core_code_fffffff007ff7104:
// 0xfffffff007ff7104: ldrh w12, [x19, #0x1a64]
ldrh w12, [x19, #6788]
.globl _n51_wifi_core_code_fffffff007ff7108
_n51_wifi_core_code_fffffff007ff7108:
// 0xfffffff007ff7108: stp x11, x12, [sp, #0x28]
stp x11, x12, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff007ff710c
_n51_wifi_core_code_fffffff007ff710c:
// 0xfffffff007ff710c: stp x9, x10, [sp, #0x18]
stp x9, x10, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff007ff7110
_n51_wifi_core_code_fffffff007ff7110:
// 0xfffffff007ff7110: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff7114
_n51_wifi_core_code_fffffff007ff7114:
// 0xfffffff007ff7114: mov w8, #0x13c7
mov w8, #0x13c7
.globl _n51_wifi_core_code_fffffff007ff7118
_n51_wifi_core_code_fffffff007ff7118:
// 0xfffffff007ff7118: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff711c
_n51_wifi_core_code_fffffff007ff711c:
// 0xfffffff007ff711c: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7120
_n51_wifi_core_code_fffffff007ff7120:
// 0xfffffff007ff7120: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff7124
_n51_wifi_core_code_fffffff007ff7124:
// 0xfffffff007ff7124: add x1, x1, #0xffe
adrp x1, L_n51_core_startup_string_fffffff007249ffe@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249ffe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7128
_n51_wifi_core_code_fffffff007ff7128:
// 0xfffffff007ff7128: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff712c
_n51_wifi_core_code_fffffff007ff712c:
// 0xfffffff007ff712c: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff7130
_n51_wifi_core_code_fffffff007ff7130:
// 0xfffffff007ff7130: b #0xfffffff007ff63e0
b _n51_wifi_core_code_fffffff007ff63e0
.globl _n51_wifi_core_code_fffffff007ff7134
_n51_wifi_core_code_fffffff007ff7134:
// 0xfffffff007ff7134: ldr w8, [x23]
ldr w8, [x23]
.globl _n51_wifi_core_code_fffffff007ff7138
_n51_wifi_core_code_fffffff007ff7138:
// 0xfffffff007ff7138: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff713c
_n51_wifi_core_code_fffffff007ff713c:
// 0xfffffff007ff713c: mov w8, #0x13e0
mov w8, #0x13e0
.globl _n51_wifi_core_code_fffffff007ff7140
_n51_wifi_core_code_fffffff007ff7140:
// 0xfffffff007ff7140: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff7144
_n51_wifi_core_code_fffffff007ff7144:
// 0xfffffff007ff7144: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7148
_n51_wifi_core_code_fffffff007ff7148:
// 0xfffffff007ff7148: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff714c
_n51_wifi_core_code_fffffff007ff714c:
// 0xfffffff007ff714c: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff7150
_n51_wifi_core_code_fffffff007ff7150:
// 0xfffffff007ff7150: add x1, x1, #0x70
adrp x1, L_n51_core_startup_string_fffffff00724a070@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a070@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7154
_n51_wifi_core_code_fffffff007ff7154:
// 0xfffffff007ff7154: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff7158
_n51_wifi_core_code_fffffff007ff7158:
// 0xfffffff007ff7158: b #0xfffffff007ff650c
b _n51_wifi_core_code_fffffff007ff650c
.globl _n51_wifi_core_code_fffffff007ff715c
_n51_wifi_core_code_fffffff007ff715c:
// 0xfffffff007ff715c: mov w8, #0x13e4
mov w8, #0x13e4
.globl _n51_wifi_core_code_fffffff007ff7160
_n51_wifi_core_code_fffffff007ff7160:
// 0xfffffff007ff7160: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff7164
_n51_wifi_core_code_fffffff007ff7164:
// 0xfffffff007ff7164: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7168
_n51_wifi_core_code_fffffff007ff7168:
// 0xfffffff007ff7168: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff716c
_n51_wifi_core_code_fffffff007ff716c:
// 0xfffffff007ff716c: stp x8, x24, [sp, #8]
stp x8, x24, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff7170
_n51_wifi_core_code_fffffff007ff7170:
// 0xfffffff007ff7170: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff7174
_n51_wifi_core_code_fffffff007ff7174:
// 0xfffffff007ff7174: add x1, x1, #0xa9
adrp x1, L_n51_core_startup_string_fffffff00724a0a9@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a0a9@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7178
_n51_wifi_core_code_fffffff007ff7178:
// 0xfffffff007ff7178: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff717c
_n51_wifi_core_code_fffffff007ff717c:
// 0xfffffff007ff717c: b #0xfffffff007ff6560
b _n51_wifi_core_code_fffffff007ff6560
.globl _n51_wifi_core_code_fffffff007ff7180
_n51_wifi_core_code_fffffff007ff7180:
// 0xfffffff007ff7180: ldrh w8, [x19, #0x1a6c]
ldrh w8, [x19, #6796]
.globl _n51_wifi_core_code_fffffff007ff7184
_n51_wifi_core_code_fffffff007ff7184:
// 0xfffffff007ff7184: ldrh w9, [x19, #0x1a6e]
ldrh w9, [x19, #6798]
.globl _n51_wifi_core_code_fffffff007ff7188
_n51_wifi_core_code_fffffff007ff7188:
// 0xfffffff007ff7188: ldrh w10, [x19, #0x1a70]
ldrh w10, [x19, #6800]
.globl _n51_wifi_core_code_fffffff007ff718c
_n51_wifi_core_code_fffffff007ff718c:
// 0xfffffff007ff718c: ldrh w11, [x19, #0x1a72]
ldrh w11, [x19, #6802]
.globl _n51_wifi_core_code_fffffff007ff7190
_n51_wifi_core_code_fffffff007ff7190:
// 0xfffffff007ff7190: stp x10, x11, [sp, #0x20]
stp x10, x11, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff7194
_n51_wifi_core_code_fffffff007ff7194:
// 0xfffffff007ff7194: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff7198
_n51_wifi_core_code_fffffff007ff7198:
// 0xfffffff007ff7198: mov w8, #0x13f9
mov w8, #0x13f9
.globl _n51_wifi_core_code_fffffff007ff719c
_n51_wifi_core_code_fffffff007ff719c:
// 0xfffffff007ff719c: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff71a0
_n51_wifi_core_code_fffffff007ff71a0:
// 0xfffffff007ff71a0: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff71a4
_n51_wifi_core_code_fffffff007ff71a4:
// 0xfffffff007ff71a4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff71a8
_n51_wifi_core_code_fffffff007ff71a8:
// 0xfffffff007ff71a8: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff71ac
_n51_wifi_core_code_fffffff007ff71ac:
// 0xfffffff007ff71ac: add x1, x1, #0xf6
adrp x1, L_n51_core_startup_string_fffffff00724a0f6@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a0f6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff71b0
_n51_wifi_core_code_fffffff007ff71b0:
// 0xfffffff007ff71b0: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff71b4
_n51_wifi_core_code_fffffff007ff71b4:
// 0xfffffff007ff71b4: b #0xfffffff007ff6630
b _n51_wifi_core_code_fffffff007ff6630
.globl _n51_wifi_core_code_fffffff007ff71b8
_n51_wifi_core_code_fffffff007ff71b8:
// 0xfffffff007ff71b8: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff71bc
_n51_wifi_core_code_fffffff007ff71bc:
// 0xfffffff007ff71bc: mov w8, #0x13fd
mov w8, #0x13fd
.globl _n51_wifi_core_code_fffffff007ff71c0
_n51_wifi_core_code_fffffff007ff71c0:
// 0xfffffff007ff71c0: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff71c4
_n51_wifi_core_code_fffffff007ff71c4:
// 0xfffffff007ff71c4: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff71c8
_n51_wifi_core_code_fffffff007ff71c8:
// 0xfffffff007ff71c8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff71cc
_n51_wifi_core_code_fffffff007ff71cc:
// 0xfffffff007ff71cc: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff71d0
_n51_wifi_core_code_fffffff007ff71d0:
// 0xfffffff007ff71d0: add x1, x1, #0x13f
adrp x1, L_n51_core_startup_string_fffffff00724a13f@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a13f@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff71d4
_n51_wifi_core_code_fffffff007ff71d4:
// 0xfffffff007ff71d4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff71d8
_n51_wifi_core_code_fffffff007ff71d8:
// 0xfffffff007ff71d8: b #0xfffffff007ff6688
b _n51_wifi_core_code_fffffff007ff6688
.globl _n51_wifi_core_code_fffffff007ff71dc
_n51_wifi_core_code_fffffff007ff71dc:
// 0xfffffff007ff71dc: mov w8, #0xc
mov w8, #0xc
.globl _n51_wifi_core_code_fffffff007ff71e0
_n51_wifi_core_code_fffffff007ff71e0:
// 0xfffffff007ff71e0: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff71e4
_n51_wifi_core_code_fffffff007ff71e4:
// 0xfffffff007ff71e4: mov w8, #0x147a
mov w8, #0x147a
.globl _n51_wifi_core_code_fffffff007ff71e8
_n51_wifi_core_code_fffffff007ff71e8:
// 0xfffffff007ff71e8: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff71ec
_n51_wifi_core_code_fffffff007ff71ec:
// 0xfffffff007ff71ec: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff71f0
_n51_wifi_core_code_fffffff007ff71f0:
// 0xfffffff007ff71f0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff71f4
_n51_wifi_core_code_fffffff007ff71f4:
// 0xfffffff007ff71f4: adrp x1, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff71f8
_n51_wifi_core_code_fffffff007ff71f8:
// 0xfffffff007ff71f8: add x1, x1, #0x245
adrp x1, L_n51_core_startup_string_fffffff00724a245@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724a245@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff71fc
_n51_wifi_core_code_fffffff007ff71fc:
// 0xfffffff007ff71fc: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff7200
_n51_wifi_core_code_fffffff007ff7200:
// 0xfffffff007ff7200: b #0xfffffff007ff697c
b _n51_wifi_core_code_fffffff007ff697c
.globl _n51_wifi_core_code_fffffff007ff7204
_n51_wifi_core_code_fffffff007ff7204:
// 0xfffffff007ff7204: mov w8, #0x12b8
mov w8, #0x12b8
.globl _n51_wifi_core_code_fffffff007ff7208
_n51_wifi_core_code_fffffff007ff7208:
// 0xfffffff007ff7208: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff720c
_n51_wifi_core_code_fffffff007ff720c:
// 0xfffffff007ff720c: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7210
_n51_wifi_core_code_fffffff007ff7210:
// 0xfffffff007ff7210: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff7214
_n51_wifi_core_code_fffffff007ff7214:
// 0xfffffff007ff7214: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff7218
_n51_wifi_core_code_fffffff007ff7218:
// 0xfffffff007ff7218: add x1, x1, #0xbd8
adrp x1, L_n51_core_startup_string_fffffff007249bd8@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249bd8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff721c
_n51_wifi_core_code_fffffff007ff721c:
// 0xfffffff007ff721c: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff7220
_n51_wifi_core_code_fffffff007ff7220:
// 0xfffffff007ff7220: b #0xfffffff007ff5a08
b _n51_wifi_core_code_fffffff007ff5a08
.globl _n51_wifi_core_code_fffffff007ff7224
_n51_wifi_core_code_fffffff007ff7224:
// 0xfffffff007ff7224: mov w8, #0x12bb
mov w8, #0x12bb
.globl _n51_wifi_core_code_fffffff007ff7228
_n51_wifi_core_code_fffffff007ff7228:
// 0xfffffff007ff7228: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff722c
_n51_wifi_core_code_fffffff007ff722c:
// 0xfffffff007ff722c: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7230
_n51_wifi_core_code_fffffff007ff7230:
// 0xfffffff007ff7230: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff7234
_n51_wifi_core_code_fffffff007ff7234:
// 0xfffffff007ff7234: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff7238
_n51_wifi_core_code_fffffff007ff7238:
// 0xfffffff007ff7238: add x1, x1, #0xbfb
adrp x1, L_n51_core_startup_string_fffffff007249bfb@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249bfb@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff723c
_n51_wifi_core_code_fffffff007ff723c:
// 0xfffffff007ff723c: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff7240
_n51_wifi_core_code_fffffff007ff7240:
// 0xfffffff007ff7240: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff007ff7244
_n51_wifi_core_code_fffffff007ff7244:
// 0xfffffff007ff7244: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff7248
_n51_wifi_core_code_fffffff007ff7248:
// 0xfffffff007ff7248: b #0xfffffff007ff5a2c
b _n51_wifi_core_code_fffffff007ff5a2c
.globl _n51_wifi_core_code_fffffff007ff724c
_n51_wifi_core_code_fffffff007ff724c:
// 0xfffffff007ff724c: adrp x10, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff7250
_n51_wifi_core_code_fffffff007ff7250:
// 0xfffffff007ff7250: add x10, x10, #0x4b5
adrp x10, L_n51_core_startup_string_fffffff00724a4b5@PAGE
add x10, x10, L_n51_core_startup_string_fffffff00724a4b5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7254
_n51_wifi_core_code_fffffff007ff7254:
// 0xfffffff007ff7254: adrp x11, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff7258
_n51_wifi_core_code_fffffff007ff7258:
// 0xfffffff007ff7258: add x11, x11, #0x498
adrp x11, L_n51_core_startup_string_fffffff00724a498@PAGE
add x11, x11, L_n51_core_startup_string_fffffff00724a498@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff725c
_n51_wifi_core_code_fffffff007ff725c:
// 0xfffffff007ff725c: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff007ff7260
_n51_wifi_core_code_fffffff007ff7260:
// 0xfffffff007ff7260: csel x8, x11, x10, eq
csel x8, x11, x10, eq
.globl _n51_wifi_core_code_fffffff007ff7264
_n51_wifi_core_code_fffffff007ff7264:
// 0xfffffff007ff7264: mov w9, #0x1509
mov w9, #0x1509
.globl _n51_wifi_core_code_fffffff007ff7268
_n51_wifi_core_code_fffffff007ff7268:
// 0xfffffff007ff7268: adrp x10, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff726c
_n51_wifi_core_code_fffffff007ff726c:
// 0xfffffff007ff726c: add x10, x10, #0x7fe
adrp x10, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x10, x10, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7270
_n51_wifi_core_code_fffffff007ff7270:
// 0xfffffff007ff7270: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff7274
_n51_wifi_core_code_fffffff007ff7274:
// 0xfffffff007ff7274: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff7278
_n51_wifi_core_code_fffffff007ff7278:
// 0xfffffff007ff7278: adrp x2, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff727c
_n51_wifi_core_code_fffffff007ff727c:
// 0xfffffff007ff727c: add x2, x2, #0x4d0
adrp x2, L_n51_core_startup_string_fffffff00724a4d0@PAGE
add x2, x2, L_n51_core_startup_string_fffffff00724a4d0@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7280
_n51_wifi_core_code_fffffff007ff7280:
// 0xfffffff007ff7280: mov w1, #0x20
mov w1, #0x20
.globl _n51_wifi_core_code_fffffff007ff7284
_n51_wifi_core_code_fffffff007ff7284:
// 0xfffffff007ff7284: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007ff7288
_n51_wifi_core_code_fffffff007ff7288:
// 0xfffffff007ff7288: b #0xfffffff007ff6e3c
b _n51_wifi_core_code_fffffff007ff6e3c
.globl _n51_wifi_core_code_fffffff007ff728c
_n51_wifi_core_code_fffffff007ff728c:
// 0xfffffff007ff728c: adrp x10, #0xfffffff00720c000
nop
.globl _n51_wifi_core_code_fffffff007ff7290
_n51_wifi_core_code_fffffff007ff7290:
// 0xfffffff007ff7290: add x10, x10, #0x890
adrp x10, L_n51_core_startup_string_fffffff00720c890@PAGE
add x10, x10, L_n51_core_startup_string_fffffff00720c890@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7294
_n51_wifi_core_code_fffffff007ff7294:
// 0xfffffff007ff7294: adrp x11, #0xfffffff0071d3000
nop
.globl _n51_wifi_core_code_fffffff007ff7298
_n51_wifi_core_code_fffffff007ff7298:
// 0xfffffff007ff7298: add x11, x11, #0x9ec
adrp x11, L_n51_core_startup_string_fffffff0071d39ec@PAGE
add x11, x11, L_n51_core_startup_string_fffffff0071d39ec@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff729c
_n51_wifi_core_code_fffffff007ff729c:
// 0xfffffff007ff729c: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff007ff72a0
_n51_wifi_core_code_fffffff007ff72a0:
// 0xfffffff007ff72a0: csel x8, x11, x10, eq
csel x8, x11, x10, eq
.globl _n51_wifi_core_code_fffffff007ff72a4
_n51_wifi_core_code_fffffff007ff72a4:
// 0xfffffff007ff72a4: mov w9, #0x1520
mov w9, #0x1520
.globl _n51_wifi_core_code_fffffff007ff72a8
_n51_wifi_core_code_fffffff007ff72a8:
// 0xfffffff007ff72a8: adrp x10, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff72ac
_n51_wifi_core_code_fffffff007ff72ac:
// 0xfffffff007ff72ac: add x10, x10, #0x7fe
adrp x10, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x10, x10, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff72b0
_n51_wifi_core_code_fffffff007ff72b0:
// 0xfffffff007ff72b0: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff72b4
_n51_wifi_core_code_fffffff007ff72b4:
// 0xfffffff007ff72b4: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff72b8
_n51_wifi_core_code_fffffff007ff72b8:
// 0xfffffff007ff72b8: adrp x2, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff72bc
_n51_wifi_core_code_fffffff007ff72bc:
// 0xfffffff007ff72bc: add x2, x2, #0x53b
adrp x2, L_n51_core_startup_string_fffffff00724a53b@PAGE
add x2, x2, L_n51_core_startup_string_fffffff00724a53b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff72c0
_n51_wifi_core_code_fffffff007ff72c0:
// 0xfffffff007ff72c0: mov w1, #0x20
mov w1, #0x20
.globl _n51_wifi_core_code_fffffff007ff72c4
_n51_wifi_core_code_fffffff007ff72c4:
// 0xfffffff007ff72c4: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007ff72c8
_n51_wifi_core_code_fffffff007ff72c8:
// 0xfffffff007ff72c8: b #0xfffffff007ff6f04
b _n51_wifi_core_code_fffffff007ff6f04
.globl _n51_wifi_core_code_fffffff007ff72cc
_n51_wifi_core_code_fffffff007ff72cc:
// 0xfffffff007ff72cc: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff72d0
_n51_wifi_core_code_fffffff007ff72d0:
// 0xfffffff007ff72d0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff72d4
_n51_wifi_core_code_fffffff007ff72d4:
// 0xfffffff007ff72d4: ldr x8, [x8, #0x670]
adrp x8, _kOSBooleanTrue@GOTPAGE
ldr x8, [x8, _kOSBooleanTrue@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff72d8
_n51_wifi_core_code_fffffff007ff72d8:
// 0xfffffff007ff72d8: ldr x8, [x8]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff72dc
_n51_wifi_core_code_fffffff007ff72dc:
// 0xfffffff007ff72dc: adrp x9, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff72e0
_n51_wifi_core_code_fffffff007ff72e0:
// 0xfffffff007ff72e0: add x9, x9, #0x5b7
adrp x9, L_n51_core_startup_string_fffffff00724a5b7@PAGE
add x9, x9, L_n51_core_startup_string_fffffff00724a5b7@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff72e4
_n51_wifi_core_code_fffffff007ff72e4:
// 0xfffffff007ff72e4: adrp x10, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff72e8
_n51_wifi_core_code_fffffff007ff72e8:
// 0xfffffff007ff72e8: add x10, x10, #0x5af
adrp x10, L_n51_core_startup_string_fffffff00724a5af@PAGE
add x10, x10, L_n51_core_startup_string_fffffff00724a5af@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff72ec
_n51_wifi_core_code_fffffff007ff72ec:
// 0xfffffff007ff72ec: cmp x8, x20
cmp x8, x20
.globl _n51_wifi_core_code_fffffff007ff72f0
_n51_wifi_core_code_fffffff007ff72f0:
// 0xfffffff007ff72f0: csel x8, x10, x9, eq
csel x8, x10, x9, eq
.globl _n51_wifi_core_code_fffffff007ff72f4
_n51_wifi_core_code_fffffff007ff72f4:
// 0xfffffff007ff72f4: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff72f8
_n51_wifi_core_code_fffffff007ff72f8:
// 0xfffffff007ff72f8: mov w8, #0x1536
mov w8, #0x1536
.globl _n51_wifi_core_code_fffffff007ff72fc
_n51_wifi_core_code_fffffff007ff72fc:
// 0xfffffff007ff72fc: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff7300
_n51_wifi_core_code_fffffff007ff7300:
// 0xfffffff007ff7300: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7304
_n51_wifi_core_code_fffffff007ff7304:
// 0xfffffff007ff7304: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff7308
_n51_wifi_core_code_fffffff007ff7308:
// 0xfffffff007ff7308: adrp x2, #0xfffffff00724a000
nop
.globl _n51_wifi_core_code_fffffff007ff730c
_n51_wifi_core_code_fffffff007ff730c:
// 0xfffffff007ff730c: add x2, x2, #0x5c2
adrp x2, L_n51_core_startup_string_fffffff00724a5c2@PAGE
add x2, x2, L_n51_core_startup_string_fffffff00724a5c2@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7310
_n51_wifi_core_code_fffffff007ff7310:
// 0xfffffff007ff7310: mov w1, #0x20
mov w1, #0x20
.globl _n51_wifi_core_code_fffffff007ff7314
_n51_wifi_core_code_fffffff007ff7314:
// 0xfffffff007ff7314: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007ff7318
_n51_wifi_core_code_fffffff007ff7318:
// 0xfffffff007ff7318: b #0xfffffff007ff6fb4
b _n51_wifi_core_code_fffffff007ff6fb4
.globl _n51_wifi_core_code_fffffff007ff731c
_n51_wifi_core_code_fffffff007ff731c:
// 0xfffffff007ff731c: mov w8, #0x12e1
mov w8, #0x12e1
.globl _n51_wifi_core_code_fffffff007ff7320
_n51_wifi_core_code_fffffff007ff7320:
// 0xfffffff007ff7320: adrp x9, #0xfffffff0071e6000
nop
.globl _n51_wifi_core_code_fffffff007ff7324
_n51_wifi_core_code_fffffff007ff7324:
// 0xfffffff007ff7324: add x9, x9, #0x7fe
adrp x9, L_n51_core_startup_string_fffffff0071e67fe@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071e67fe@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7328
_n51_wifi_core_code_fffffff007ff7328:
// 0xfffffff007ff7328: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff732c
_n51_wifi_core_code_fffffff007ff732c:
// 0xfffffff007ff732c: adrp x1, #0xfffffff007249000
nop
.globl _n51_wifi_core_code_fffffff007ff7330
_n51_wifi_core_code_fffffff007ff7330:
// 0xfffffff007ff7330: add x1, x1, #0xcce
adrp x1, L_n51_core_startup_string_fffffff007249cce@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007249cce@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7334
_n51_wifi_core_code_fffffff007ff7334:
// 0xfffffff007ff7334: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff007ff7338
_n51_wifi_core_code_fffffff007ff7338:
// 0xfffffff007ff7338: b #0xfffffff007ff5b64
b _n51_wifi_core_code_fffffff007ff5b64
.globl _n51_wifi_core_code_fffffff007ff733c
_n51_wifi_core_code_fffffff007ff733c:
// 0xfffffff007ff733c: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff007ff7340
_n51_wifi_core_code_fffffff007ff7340:
// 0xfffffff007ff7340: sub sp, sp, #0x40
sub sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007ff7344
_n51_wifi_core_code_fffffff007ff7344:
// 0xfffffff007ff7344: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff7348
_n51_wifi_core_code_fffffff007ff7348:
// 0xfffffff007ff7348: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff734c
_n51_wifi_core_code_fffffff007ff734c:
// 0xfffffff007ff734c: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff7350
_n51_wifi_core_code_fffffff007ff7350:
// 0xfffffff007ff7350: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ff7354
_n51_wifi_core_code_fffffff007ff7354:
// 0xfffffff007ff7354: mov x20, x2
mov x20, x2
.globl _n51_wifi_core_code_fffffff007ff7358
_n51_wifi_core_code_fffffff007ff7358:
// 0xfffffff007ff7358: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff007ff735c
_n51_wifi_core_code_fffffff007ff735c:
// 0xfffffff007ff735c: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007ff7360
_n51_wifi_core_code_fffffff007ff7360:
// 0xfffffff007ff7360: ldr x0, [x0, #0x1db0]
ldr x0, [x0, #7632]
.globl _n51_wifi_core_code_fffffff007ff7364
_n51_wifi_core_code_fffffff007ff7364:
// 0xfffffff007ff7364: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff7368
_n51_wifi_core_code_fffffff007ff7368:
// 0xfffffff007ff7368: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff736c
_n51_wifi_core_code_fffffff007ff736c:
// 0xfffffff007ff736c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff7370
_n51_wifi_core_code_fffffff007ff7370:
// 0xfffffff007ff7370: b.ge #0xfffffff007ff73a0
b.ge _n51_wifi_core_code_fffffff007ff73a0
.globl _n51_wifi_core_code_fffffff007ff7374
_n51_wifi_core_code_fffffff007ff7374:
// 0xfffffff007ff7374: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff7378
_n51_wifi_core_code_fffffff007ff7378:
// 0xfffffff007ff7378: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff737c
_n51_wifi_core_code_fffffff007ff737c:
// 0xfffffff007ff737c: ldr x3, [x8, #0x5b8]
adrp x3, _n51_wifi_core_parent_willTerminate@GOTPAGE
ldr x3, [x3, _n51_wifi_core_parent_willTerminate@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7380
_n51_wifi_core_code_fffffff007ff7380:
// 0xfffffff007ff7380: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff007ff7384
_n51_wifi_core_code_fffffff007ff7384:
// 0xfffffff007ff7384: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff7388
_n51_wifi_core_code_fffffff007ff7388:
// 0xfffffff007ff7388: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff738c
_n51_wifi_core_code_fffffff007ff738c:
// 0xfffffff007ff738c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff7390
_n51_wifi_core_code_fffffff007ff7390:
// 0xfffffff007ff7390: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff7394
_n51_wifi_core_code_fffffff007ff7394:
// 0xfffffff007ff7394: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff7398
_n51_wifi_core_code_fffffff007ff7398:
// 0xfffffff007ff7398: add sp, sp, #0x40
add sp, sp, #0x40
.globl _n51_wifi_core_code_fffffff007ff739c
_n51_wifi_core_code_fffffff007ff739c:
// 0xfffffff007ff739c: br x3
br x3
.globl _n51_wifi_core_code_fffffff007ff73a0
_n51_wifi_core_code_fffffff007ff73a0:
// 0xfffffff007ff73a0: mov w8, #0x5f0
mov w8, #0x5f0
.globl _n51_wifi_core_code_fffffff007ff73a4
_n51_wifi_core_code_fffffff007ff73a4:
// 0xfffffff007ff73a4: adrp x9, #0xfffffff0071ca000
nop
.globl _n51_wifi_core_code_fffffff007ff73a8
_n51_wifi_core_code_fffffff007ff73a8:
// 0xfffffff007ff73a8: add x9, x9, #0x9a3
adrp x9, L_n51_core_startup_string_fffffff0071ca9a3@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071ca9a3@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff73ac
_n51_wifi_core_code_fffffff007ff73ac:
// 0xfffffff007ff73ac: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff73b0
_n51_wifi_core_code_fffffff007ff73b0:
// 0xfffffff007ff73b0: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff73b4
_n51_wifi_core_code_fffffff007ff73b4:
// 0xfffffff007ff73b4: add x1, x1, #0xe87
adrp x1, L_n51_core_startup_string_fffffff007245e87@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245e87@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff73b8
_n51_wifi_core_code_fffffff007ff73b8:
// 0xfffffff007ff73b8: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff73bc
_n51_wifi_core_code_fffffff007ff73bc:
// 0xfffffff007ff73bc: b #0xfffffff007ff7374
b _n51_wifi_core_code_fffffff007ff7374
.globl _n51_wifi_core_code_fffffff007ff73c0
_n51_wifi_core_code_fffffff007ff73c0:
// 0xfffffff007ff73c0: stp x24, x23, [sp, #-0x40]!
stp x24, x23, [sp, #-0x40]!
.globl _n51_wifi_core_code_fffffff007ff73c4
_n51_wifi_core_code_fffffff007ff73c4:
// 0xfffffff007ff73c4: stp x22, x21, [sp, #0x10]
stp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff73c8
_n51_wifi_core_code_fffffff007ff73c8:
// 0xfffffff007ff73c8: stp x20, x19, [sp, #0x20]
stp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff73cc
_n51_wifi_core_code_fffffff007ff73cc:
// 0xfffffff007ff73cc: stp x29, x30, [sp, #0x30]
stp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff73d0
_n51_wifi_core_code_fffffff007ff73d0:
// 0xfffffff007ff73d0: add x29, sp, #0x30
add x29, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ff73d4
_n51_wifi_core_code_fffffff007ff73d4:
// 0xfffffff007ff73d4: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff007ff73d8
_n51_wifi_core_code_fffffff007ff73d8:
// 0xfffffff007ff73d8: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff007ff73dc
_n51_wifi_core_code_fffffff007ff73dc:
// 0xfffffff007ff73dc: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff007ff73e0
_n51_wifi_core_code_fffffff007ff73e0:
// 0xfffffff007ff73e0: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff007ff73e4
_n51_wifi_core_code_fffffff007ff73e4:
// 0xfffffff007ff73e4: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff73e8
_n51_wifi_core_code_fffffff007ff73e8:
// 0xfffffff007ff73e8: ldr x8, [x0, #0xa90]
ldr x8, [x0, #2736]
.globl _n51_wifi_core_code_fffffff007ff73ec
_n51_wifi_core_code_fffffff007ff73ec:
// 0xfffffff007ff73ec: cbz x8, #0xfffffff007ff7408
cbz x8, _n51_wifi_core_code_fffffff007ff7408
.globl _n51_wifi_core_code_fffffff007ff73f0
_n51_wifi_core_code_fffffff007ff73f0:
// 0xfffffff007ff73f0: ldr x0, [x8, #0x20]
ldr x0, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007ff73f4
_n51_wifi_core_code_fffffff007ff73f4:
// 0xfffffff007ff73f4: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007ff73f8
_n51_wifi_core_code_fffffff007ff73f8:
// 0xfffffff007ff73f8: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff73fc
_n51_wifi_core_code_fffffff007ff73fc:
// 0xfffffff007ff73fc: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff007ff7400
_n51_wifi_core_code_fffffff007ff7400:
// 0xfffffff007ff7400: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff007ff7404
_n51_wifi_core_code_fffffff007ff7404:
// 0xfffffff007ff7404: bl #0xfffffff007cb8cc8
bl __ZN10IOReporter19configureAllReportsEP5OSSetP19IOReportChannelListjPvS4_
.globl _n51_wifi_core_code_fffffff007ff7408
_n51_wifi_core_code_fffffff007ff7408:
// 0xfffffff007ff7408: ldr x8, [x23, #0xa00]
ldr x8, [x23, #2592]
.globl _n51_wifi_core_code_fffffff007ff740c
_n51_wifi_core_code_fffffff007ff740c:
// 0xfffffff007ff740c: cbz x8, #0xfffffff007ff743c
cbz x8, _n51_wifi_core_code_fffffff007ff743c
.globl _n51_wifi_core_code_fffffff007ff7410
_n51_wifi_core_code_fffffff007ff7410:
// 0xfffffff007ff7410: ldr x9, [x8, #0x38]
ldr x9, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff007ff7414
_n51_wifi_core_code_fffffff007ff7414:
// 0xfffffff007ff7414: cbz x9, #0xfffffff007ff743c
cbz x9, _n51_wifi_core_code_fffffff007ff743c
.globl _n51_wifi_core_code_fffffff007ff7418
_n51_wifi_core_code_fffffff007ff7418:
// 0xfffffff007ff7418: ldr x9, [x8, #0x80]
ldr x9, [x8, #0x80]
.globl _n51_wifi_core_code_fffffff007ff741c
_n51_wifi_core_code_fffffff007ff741c:
// 0xfffffff007ff741c: cbz x9, #0xfffffff007ff743c
cbz x9, _n51_wifi_core_code_fffffff007ff743c
.globl _n51_wifi_core_code_fffffff007ff7420
_n51_wifi_core_code_fffffff007ff7420:
// 0xfffffff007ff7420: ldr x0, [x8, #0x78]
ldr x0, [x8, #0x78]
.globl _n51_wifi_core_code_fffffff007ff7424
_n51_wifi_core_code_fffffff007ff7424:
// 0xfffffff007ff7424: cbz x0, #0xfffffff007ff743c
cbz x0, _n51_wifi_core_code_fffffff007ff743c
.globl _n51_wifi_core_code_fffffff007ff7428
_n51_wifi_core_code_fffffff007ff7428:
// 0xfffffff007ff7428: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007ff742c
_n51_wifi_core_code_fffffff007ff742c:
// 0xfffffff007ff742c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7430
_n51_wifi_core_code_fffffff007ff7430:
// 0xfffffff007ff7430: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff007ff7434
_n51_wifi_core_code_fffffff007ff7434:
// 0xfffffff007ff7434: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff007ff7438
_n51_wifi_core_code_fffffff007ff7438:
// 0xfffffff007ff7438: bl #0xfffffff007cb8cc8
bl __ZN10IOReporter19configureAllReportsEP5OSSetP19IOReportChannelListjPvS4_
.globl _n51_wifi_core_code_fffffff007ff743c
_n51_wifi_core_code_fffffff007ff743c:
// 0xfffffff007ff743c: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff7440
_n51_wifi_core_code_fffffff007ff7440:
// 0xfffffff007ff7440: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7444
_n51_wifi_core_code_fffffff007ff7444:
// 0xfffffff007ff7444: ldr x5, [x8, #0x5e0]
adrp x5, _n51_wifi_core_parent_configureReport@GOTPAGE
ldr x5, [x5, _n51_wifi_core_parent_configureReport@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7448
_n51_wifi_core_code_fffffff007ff7448:
// 0xfffffff007ff7448: mov x2, x22
mov x2, x22
.globl _n51_wifi_core_code_fffffff007ff744c
_n51_wifi_core_code_fffffff007ff744c:
// 0xfffffff007ff744c: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff007ff7450
_n51_wifi_core_code_fffffff007ff7450:
// 0xfffffff007ff7450: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7454
_n51_wifi_core_code_fffffff007ff7454:
// 0xfffffff007ff7454: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff007ff7458
_n51_wifi_core_code_fffffff007ff7458:
// 0xfffffff007ff7458: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff007ff745c
_n51_wifi_core_code_fffffff007ff745c:
// 0xfffffff007ff745c: ldp x29, x30, [sp, #0x30]
ldp x29, x30, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff7460
_n51_wifi_core_code_fffffff007ff7460:
// 0xfffffff007ff7460: ldp x20, x19, [sp, #0x20]
ldp x20, x19, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff7464
_n51_wifi_core_code_fffffff007ff7464:
// 0xfffffff007ff7464: ldp x22, x21, [sp, #0x10]
ldp x22, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff7468
_n51_wifi_core_code_fffffff007ff7468:
// 0xfffffff007ff7468: ldp x24, x23, [sp], #0x40
ldp x24, x23, [sp], #0x40
.globl _n51_wifi_core_code_fffffff007ff746c
_n51_wifi_core_code_fffffff007ff746c:
// 0xfffffff007ff746c: br x5
br x5
.globl _n51_wifi_core_code_fffffff007ff7470
_n51_wifi_core_code_fffffff007ff7470:
// 0xfffffff007ff7470: stp x26, x25, [sp, #-0x50]!
stp x26, x25, [sp, #-0x50]!
.globl _n51_wifi_core_code_fffffff007ff7474
_n51_wifi_core_code_fffffff007ff7474:
// 0xfffffff007ff7474: stp x24, x23, [sp, #0x10]
stp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff7478
_n51_wifi_core_code_fffffff007ff7478:
// 0xfffffff007ff7478: stp x22, x21, [sp, #0x20]
stp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff747c
_n51_wifi_core_code_fffffff007ff747c:
// 0xfffffff007ff747c: stp x20, x19, [sp, #0x30]
stp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff7480
_n51_wifi_core_code_fffffff007ff7480:
// 0xfffffff007ff7480: stp x29, x30, [sp, #0x40]
stp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ff7484
_n51_wifi_core_code_fffffff007ff7484:
// 0xfffffff007ff7484: add x29, sp, #0x40
add x29, sp, #0x40
.globl _n51_wifi_core_code_fffffff007ff7488
_n51_wifi_core_code_fffffff007ff7488:
// 0xfffffff007ff7488: sub sp, sp, #0x1f0
sub sp, sp, #0x1f0
.globl _n51_wifi_core_code_fffffff007ff748c
_n51_wifi_core_code_fffffff007ff748c:
// 0xfffffff007ff748c: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff007ff7490
_n51_wifi_core_code_fffffff007ff7490:
// 0xfffffff007ff7490: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff007ff7494
_n51_wifi_core_code_fffffff007ff7494:
// 0xfffffff007ff7494: mov x23, x2
mov x23, x2
.globl _n51_wifi_core_code_fffffff007ff7498
_n51_wifi_core_code_fffffff007ff7498:
// 0xfffffff007ff7498: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff007ff749c
_n51_wifi_core_code_fffffff007ff749c:
// 0xfffffff007ff749c: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007ff74a0
_n51_wifi_core_code_fffffff007ff74a0:
// 0xfffffff007ff74a0: sub x25, x29, #0x70
sub x25, x29, #0x70
.globl _n51_wifi_core_code_fffffff007ff74a4
_n51_wifi_core_code_fffffff007ff74a4:
// 0xfffffff007ff74a4: adrp x8, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ff74a8
_n51_wifi_core_code_fffffff007ff74a8:
// 0xfffffff007ff74a8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff74ac
_n51_wifi_core_code_fffffff007ff74ac:
// 0xfffffff007ff74ac: ldr x8, [x8, #0x80]
adrp x8, ___stack_chk_guard@GOTPAGE
ldr x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff74b0
_n51_wifi_core_code_fffffff007ff74b0:
// 0xfffffff007ff74b0: stur x8, [x29, #-0x48]
stur x8, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff007ff74b4
_n51_wifi_core_code_fffffff007ff74b4:
// 0xfffffff007ff74b4: strb wzr, [sp, #0xc]
strb wzr, [sp, #0xc]
.globl _n51_wifi_core_code_fffffff007ff74b8
_n51_wifi_core_code_fffffff007ff74b8:
// 0xfffffff007ff74b8: mov w8, #0x14
mov w8, #0x14
.globl _n51_wifi_core_code_fffffff007ff74bc
_n51_wifi_core_code_fffffff007ff74bc:
// 0xfffffff007ff74bc: str w8, [sp, #8]
str w8, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff74c0
_n51_wifi_core_code_fffffff007ff74c0:
// 0xfffffff007ff74c0: ldr x24, [x0, #0xad0]
ldr x24, [x0, #2800]
.globl _n51_wifi_core_code_fffffff007ff74c4
_n51_wifi_core_code_fffffff007ff74c4:
// 0xfffffff007ff74c4: adr x1, #0xfffffff008013740
adrp x1, _n51_wifi_core_code_fffffff008013740@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff008013740@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff74c8
_n51_wifi_core_code_fffffff007ff74c8:
// 0xfffffff007ff74c8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff74cc
_n51_wifi_core_code_fffffff007ff74cc:
// 0xfffffff007ff74cc: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff74d0
_n51_wifi_core_code_fffffff007ff74d0:
// 0xfffffff007ff74d0: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff74d4
_n51_wifi_core_code_fffffff007ff74d4:
// 0xfffffff007ff74d4: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff74d8
_n51_wifi_core_code_fffffff007ff74d8:
// 0xfffffff007ff74d8: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff74dc
_n51_wifi_core_code_fffffff007ff74dc:
// 0xfffffff007ff74dc: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff74e0
_n51_wifi_core_code_fffffff007ff74e0:
// 0xfffffff007ff74e0: add x2, sp, #0x30
add x2, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ff74e4
_n51_wifi_core_code_fffffff007ff74e4:
// 0xfffffff007ff74e4: add x3, sp, #8
add x3, sp, #8
.globl _n51_wifi_core_code_fffffff007ff74e8
_n51_wifi_core_code_fffffff007ff74e8:
// 0xfffffff007ff74e8: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff74ec
_n51_wifi_core_code_fffffff007ff74ec:
// 0xfffffff007ff74ec: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff74f0
_n51_wifi_core_code_fffffff007ff74f0:
// 0xfffffff007ff74f0: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff74f4
_n51_wifi_core_code_fffffff007ff74f4:
// 0xfffffff007ff74f4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff74f8
_n51_wifi_core_code_fffffff007ff74f8:
// 0xfffffff007ff74f8: stur xzr, [x29, #-0x50]
stur xzr, [x29, #-0x50]
.globl _n51_wifi_core_code_fffffff007ff74fc
_n51_wifi_core_code_fffffff007ff74fc:
// 0xfffffff007ff74fc: movi v0.16b, #0
movi v0.16b, #0
.globl _n51_wifi_core_code_fffffff007ff7500
_n51_wifi_core_code_fffffff007ff7500:
// 0xfffffff007ff7500: stp q0, q0, [x25]
stp q0, q0, [x25]
.globl _n51_wifi_core_code_fffffff007ff7504
_n51_wifi_core_code_fffffff007ff7504:
// 0xfffffff007ff7504: ldr x24, [x22, #0xad0]
ldr x24, [x22, #2800]
.globl _n51_wifi_core_code_fffffff007ff7508
_n51_wifi_core_code_fffffff007ff7508:
// 0xfffffff007ff7508: adr x1, #0xfffffff00801a320
adrp x1, _n51_wifi_core_code_fffffff00801a320@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801a320@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff750c
_n51_wifi_core_code_fffffff007ff750c:
// 0xfffffff007ff750c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7510
_n51_wifi_core_code_fffffff007ff7510:
// 0xfffffff007ff7510: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff7514
_n51_wifi_core_code_fffffff007ff7514:
// 0xfffffff007ff7514: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7518
_n51_wifi_core_code_fffffff007ff7518:
// 0xfffffff007ff7518: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff751c
_n51_wifi_core_code_fffffff007ff751c:
// 0xfffffff007ff751c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff7520
_n51_wifi_core_code_fffffff007ff7520:
// 0xfffffff007ff7520: ldr x8, [x24]
ldr x8, [x24]
.globl _n51_wifi_core_code_fffffff007ff7524
_n51_wifi_core_code_fffffff007ff7524:
// 0xfffffff007ff7524: ldr x8, [x8, #0xe0]
ldr x8, [x8, #232]
.globl _n51_wifi_core_code_fffffff007ff7528
_n51_wifi_core_code_fffffff007ff7528:
// 0xfffffff007ff7528: sub x2, x29, #0x70
sub x2, x29, #0x70
.globl _n51_wifi_core_code_fffffff007ff752c
_n51_wifi_core_code_fffffff007ff752c:
// 0xfffffff007ff752c: add x3, sp, #8
add x3, sp, #8
.globl _n51_wifi_core_code_fffffff007ff7530
_n51_wifi_core_code_fffffff007ff7530:
// 0xfffffff007ff7530: mov x0, x24
mov x0, x24
.globl _n51_wifi_core_code_fffffff007ff7534
_n51_wifi_core_code_fffffff007ff7534:
// 0xfffffff007ff7534: mov x4, #0
mov x4, #0
.globl _n51_wifi_core_code_fffffff007ff7538
_n51_wifi_core_code_fffffff007ff7538:
// 0xfffffff007ff7538: mov x5, #0
mov x5, #0
.globl _n51_wifi_core_code_fffffff007ff753c
_n51_wifi_core_code_fffffff007ff753c:
// 0xfffffff007ff753c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7540
_n51_wifi_core_code_fffffff007ff7540:
// 0xfffffff007ff7540: ldr x0, [x22, #0xa90]
ldr x0, [x22, #2736]
.globl _n51_wifi_core_code_fffffff007ff7544
_n51_wifi_core_code_fffffff007ff7544:
// 0xfffffff007ff7544: cbz x0, #0xfffffff007ff755c
cbz x0, _n51_wifi_core_code_fffffff007ff755c
.globl _n51_wifi_core_code_fffffff007ff7548
_n51_wifi_core_code_fffffff007ff7548:
// 0xfffffff007ff7548: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff754c
_n51_wifi_core_code_fffffff007ff754c:
// 0xfffffff007ff754c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7550
_n51_wifi_core_code_fffffff007ff7550:
// 0xfffffff007ff7550: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff007ff7554
_n51_wifi_core_code_fffffff007ff7554:
// 0xfffffff007ff7554: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff007ff7558
_n51_wifi_core_code_fffffff007ff7558:
// 0xfffffff007ff7558: bl #0xfffffff00805444c
bl _n51_wifi_core_code_fffffff00805444c
.globl _n51_wifi_core_code_fffffff007ff755c
_n51_wifi_core_code_fffffff007ff755c:
// 0xfffffff007ff755c: ldr x0, [x22, #0xa00]
ldr x0, [x22, #2592]
.globl _n51_wifi_core_code_fffffff007ff7560
_n51_wifi_core_code_fffffff007ff7560:
// 0xfffffff007ff7560: cbz x0, #0xfffffff007ff7578
cbz x0, _n51_wifi_core_code_fffffff007ff7578
.globl _n51_wifi_core_code_fffffff007ff7564
_n51_wifi_core_code_fffffff007ff7564:
// 0xfffffff007ff7564: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff7568
_n51_wifi_core_code_fffffff007ff7568:
// 0xfffffff007ff7568: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff756c
_n51_wifi_core_code_fffffff007ff756c:
// 0xfffffff007ff756c: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff007ff7570
_n51_wifi_core_code_fffffff007ff7570:
// 0xfffffff007ff7570: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff007ff7574
_n51_wifi_core_code_fffffff007ff7574:
// 0xfffffff007ff7574: bl #0xfffffff0080784ac
bl _n51_wifi_core_code_fffffff0080784ac
.globl _n51_wifi_core_code_fffffff007ff7578
_n51_wifi_core_code_fffffff007ff7578:
// 0xfffffff007ff7578: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff757c
_n51_wifi_core_code_fffffff007ff757c:
// 0xfffffff007ff757c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7580
_n51_wifi_core_code_fffffff007ff7580:
// 0xfffffff007ff7580: ldr x8, [x8, #0x5e8]
adrp x8, _n51_wifi_core_parent_updateReport@GOTPAGE
ldr x8, [x8, _n51_wifi_core_parent_updateReport@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7584
_n51_wifi_core_code_fffffff007ff7584:
// 0xfffffff007ff7584: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff7588
_n51_wifi_core_code_fffffff007ff7588:
// 0xfffffff007ff7588: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff758c
_n51_wifi_core_code_fffffff007ff758c:
// 0xfffffff007ff758c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7590
_n51_wifi_core_code_fffffff007ff7590:
// 0xfffffff007ff7590: mov x3, x20
mov x3, x20
.globl _n51_wifi_core_code_fffffff007ff7594
_n51_wifi_core_code_fffffff007ff7594:
// 0xfffffff007ff7594: mov x4, x19
mov x4, x19
.globl _n51_wifi_core_code_fffffff007ff7598
_n51_wifi_core_code_fffffff007ff7598:
// 0xfffffff007ff7598: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff759c
_n51_wifi_core_code_fffffff007ff759c:
// 0xfffffff007ff759c: ldur x8, [x29, #-0x48]
ldur x8, [x29, #-0x48]
.globl _n51_wifi_core_code_fffffff007ff75a0
_n51_wifi_core_code_fffffff007ff75a0:
// 0xfffffff007ff75a0: adrp x9, #0xfffffff008893000
nop
.globl _n51_wifi_core_code_fffffff007ff75a4
_n51_wifi_core_code_fffffff007ff75a4:
// 0xfffffff007ff75a4: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff75a8
_n51_wifi_core_code_fffffff007ff75a8:
// 0xfffffff007ff75a8: ldr x9, [x9, #0x80]
adrp x9, ___stack_chk_guard@GOTPAGE
ldr x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
ldr x9, [x9]
.globl _n51_wifi_core_code_fffffff007ff75ac
_n51_wifi_core_code_fffffff007ff75ac:
// 0xfffffff007ff75ac: cmp x9, x8
cmp x9, x8
.globl _n51_wifi_core_code_fffffff007ff75b0
_n51_wifi_core_code_fffffff007ff75b0:
// 0xfffffff007ff75b0: b.ne #0xfffffff007ff75d0
b.ne _n51_wifi_core_code_fffffff007ff75d0
.globl _n51_wifi_core_code_fffffff007ff75b4
_n51_wifi_core_code_fffffff007ff75b4:
// 0xfffffff007ff75b4: add sp, sp, #0x1f0
add sp, sp, #0x1f0
.globl _n51_wifi_core_code_fffffff007ff75b8
_n51_wifi_core_code_fffffff007ff75b8:
// 0xfffffff007ff75b8: ldp x29, x30, [sp, #0x40]
ldp x29, x30, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ff75bc
_n51_wifi_core_code_fffffff007ff75bc:
// 0xfffffff007ff75bc: ldp x20, x19, [sp, #0x30]
ldp x20, x19, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff75c0
_n51_wifi_core_code_fffffff007ff75c0:
// 0xfffffff007ff75c0: ldp x22, x21, [sp, #0x20]
ldp x22, x21, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff75c4
_n51_wifi_core_code_fffffff007ff75c4:
// 0xfffffff007ff75c4: ldp x24, x23, [sp, #0x10]
ldp x24, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff75c8
_n51_wifi_core_code_fffffff007ff75c8:
// 0xfffffff007ff75c8: ldp x26, x25, [sp], #0x50
ldp x26, x25, [sp], #0x50
.globl _n51_wifi_core_code_fffffff007ff75cc
_n51_wifi_core_code_fffffff007ff75cc:
// 0xfffffff007ff75cc: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff75d0
_n51_wifi_core_code_fffffff007ff75d0:
// 0xfffffff007ff75d0: bl #0xfffffff0075a84d0
bl ___stack_chk_fail
.globl _n51_wifi_core_code_fffffff007ff75d4
_n51_wifi_core_code_fffffff007ff75d4:
// 0xfffffff007ff75d4: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ff75d8
_n51_wifi_core_code_fffffff007ff75d8:
// 0xfffffff007ff75d8: stp x24, x23, [sp, #0x40]
stp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ff75dc
_n51_wifi_core_code_fffffff007ff75dc:
// 0xfffffff007ff75dc: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ff75e0
_n51_wifi_core_code_fffffff007ff75e0:
// 0xfffffff007ff75e0: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ff75e4
_n51_wifi_core_code_fffffff007ff75e4:
// 0xfffffff007ff75e4: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff75e8
_n51_wifi_core_code_fffffff007ff75e8:
// 0xfffffff007ff75e8: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff75ec
_n51_wifi_core_code_fffffff007ff75ec:
// 0xfffffff007ff75ec: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007ff75f0
_n51_wifi_core_code_fffffff007ff75f0:
// 0xfffffff007ff75f0: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007ff75f4
_n51_wifi_core_code_fffffff007ff75f4:
// 0xfffffff007ff75f4: adrp x1, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007ff75f8
_n51_wifi_core_code_fffffff007ff75f8:
// 0xfffffff007ff75f8: add x1, x1, #0x7c8
adrp x1, _n51_wifi_core_data_fffffff0088e47c8@GOTPAGE
ldr x1, [x1, _n51_wifi_core_data_fffffff0088e47c8@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff75fc
_n51_wifi_core_code_fffffff007ff75fc:
// 0xfffffff007ff75fc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff7600
_n51_wifi_core_code_fffffff007ff7600:
// 0xfffffff007ff7600: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff7604
_n51_wifi_core_code_fffffff007ff7604:
// 0xfffffff007ff7604: str x0, [x19, #0xa10]
str x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff7608
_n51_wifi_core_code_fffffff007ff7608:
// 0xfffffff007ff7608: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff760c
_n51_wifi_core_code_fffffff007ff760c:
// 0xfffffff007ff760c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007ff7610
_n51_wifi_core_code_fffffff007ff7610:
// 0xfffffff007ff7610: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7614
_n51_wifi_core_code_fffffff007ff7614:
// 0xfffffff007ff7614: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff7618
_n51_wifi_core_code_fffffff007ff7618:
// 0xfffffff007ff7618: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff761c
_n51_wifi_core_code_fffffff007ff761c:
// 0xfffffff007ff761c: ldr x8, [x8, #0x608]
adrp x8, _n51_wifi_core_parent_start@GOTPAGE
ldr x8, [x8, _n51_wifi_core_parent_start@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7620
_n51_wifi_core_code_fffffff007ff7620:
// 0xfffffff007ff7620: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7624
_n51_wifi_core_code_fffffff007ff7624:
// 0xfffffff007ff7624: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff7628
_n51_wifi_core_code_fffffff007ff7628:
// 0xfffffff007ff7628: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff762c
_n51_wifi_core_code_fffffff007ff762c:
// 0xfffffff007ff762c: tbz w0, #0, #0xfffffff007ff76b8
tbz w0, #0, _n51_wifi_core_code_fffffff007ff76b8
.globl _n51_wifi_core_code_fffffff007ff7630
_n51_wifi_core_code_fffffff007ff7630:
// 0xfffffff007ff7630: ldr x8, [x19, #0xa10]
ldr x8, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff7634
_n51_wifi_core_code_fffffff007ff7634:
// 0xfffffff007ff7634: ldr x0, [x8, #0xa8]
ldr x0, [x8, #0xa8]
.globl _n51_wifi_core_code_fffffff007ff7638
_n51_wifi_core_code_fffffff007ff7638:
// 0xfffffff007ff7638: str x0, [x19, #0x1db0]
str x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff763c
_n51_wifi_core_code_fffffff007ff763c:
// 0xfffffff007ff763c: cbz x0, #0xfffffff007ff76e4
cbz x0, _n51_wifi_core_code_fffffff007ff76e4
.globl _n51_wifi_core_code_fffffff007ff7640
_n51_wifi_core_code_fffffff007ff7640:
// 0xfffffff007ff7640: mov w8, #0x1db0
mov w8, #0x1db0
.globl _n51_wifi_core_code_fffffff007ff7644
_n51_wifi_core_code_fffffff007ff7644:
// 0xfffffff007ff7644: add x22, x19, x8
add x22, x19, x8
add x22, x22, #32
.globl _n51_wifi_core_code_fffffff007ff7648
_n51_wifi_core_code_fffffff007ff7648:
// 0xfffffff007ff7648: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff764c
_n51_wifi_core_code_fffffff007ff764c:
// 0xfffffff007ff764c: ldr x8, [x8, #0x20]
ldr x8, [x8, #32]
.globl _n51_wifi_core_code_fffffff007ff7650
_n51_wifi_core_code_fffffff007ff7650:
// 0xfffffff007ff7650: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7654
_n51_wifi_core_code_fffffff007ff7654:
// 0xfffffff007ff7654: ldr x0, [x19, #0xa10]
ldr x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff7658
_n51_wifi_core_code_fffffff007ff7658:
// 0xfffffff007ff7658: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff765c
_n51_wifi_core_code_fffffff007ff765c:
// 0xfffffff007ff765c: bl #0xfffffff007c5af5c
bl __ZN9IOService24registerInterestedDriverEPS_
.globl _n51_wifi_core_code_fffffff007ff7660
_n51_wifi_core_code_fffffff007ff7660:
// 0xfffffff007ff7660: ldr x0, [x19, #0xa10]
ldr x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff7664
_n51_wifi_core_code_fffffff007ff7664:
// 0xfffffff007ff7664: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7668
_n51_wifi_core_code_fffffff007ff7668:
// 0xfffffff007ff7668: ldr x8, [x8, #0x368]
ldr x8, [x8, #880]
.globl _n51_wifi_core_code_fffffff007ff766c
_n51_wifi_core_code_fffffff007ff766c:
// 0xfffffff007ff766c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7670
_n51_wifi_core_code_fffffff007ff7670:
// 0xfffffff007ff7670: ldr x1, [x19, #0xa10]
ldr x1, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff7674
_n51_wifi_core_code_fffffff007ff7674:
// 0xfffffff007ff7674: bl #0xfffffff008048440
bl _n51_wifi_core_code_fffffff008048440
.globl _n51_wifi_core_code_fffffff007ff7678
_n51_wifi_core_code_fffffff007ff7678:
// 0xfffffff007ff7678: str x0, [x19, #0xa18]
str x0, [x19, #2616]
.globl _n51_wifi_core_code_fffffff007ff767c
_n51_wifi_core_code_fffffff007ff767c:
// 0xfffffff007ff767c: cbz x0, #0xfffffff007ff7714
cbz x0, _n51_wifi_core_code_fffffff007ff7714
.globl _n51_wifi_core_code_fffffff007ff7680
_n51_wifi_core_code_fffffff007ff7680:
// 0xfffffff007ff7680: bl #0xfffffff0080484d4
bl _n51_wifi_core_code_fffffff0080484d4
.globl _n51_wifi_core_code_fffffff007ff7684
_n51_wifi_core_code_fffffff007ff7684:
// 0xfffffff007ff7684: cbz w0, #0xfffffff007ff774c
cbz w0, _n51_wifi_core_code_fffffff007ff774c
.globl _n51_wifi_core_code_fffffff007ff7688
_n51_wifi_core_code_fffffff007ff7688:
// 0xfffffff007ff7688: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff768c
_n51_wifi_core_code_fffffff007ff768c:
// 0xfffffff007ff768c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff7690
_n51_wifi_core_code_fffffff007ff7690:
// 0xfffffff007ff7690: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff7694
_n51_wifi_core_code_fffffff007ff7694:
// 0xfffffff007ff7694: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff7698
_n51_wifi_core_code_fffffff007ff7698:
// 0xfffffff007ff7698: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff769c
_n51_wifi_core_code_fffffff007ff769c:
// 0xfffffff007ff769c: mov w8, #0x360
mov w8, #0x360
.globl _n51_wifi_core_code_fffffff007ff76a0
_n51_wifi_core_code_fffffff007ff76a0:
// 0xfffffff007ff76a0: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff76a4
_n51_wifi_core_code_fffffff007ff76a4:
// 0xfffffff007ff76a4: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff76a8
_n51_wifi_core_code_fffffff007ff76a8:
// 0xfffffff007ff76a8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff76ac
_n51_wifi_core_code_fffffff007ff76ac:
// 0xfffffff007ff76ac: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff76b0
_n51_wifi_core_code_fffffff007ff76b0:
// 0xfffffff007ff76b0: add x1, x1, #0xf90
adrp x1, L_n51_core_startup_string_fffffff007245f90@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245f90@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff76b4
_n51_wifi_core_code_fffffff007ff76b4:
// 0xfffffff007ff76b4: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff76b8
_n51_wifi_core_code_fffffff007ff76b8:
// 0xfffffff007ff76b8: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff76bc
_n51_wifi_core_code_fffffff007ff76bc:
// 0xfffffff007ff76bc: cbz x0, #0xfffffff007ff76d0
cbz x0, _n51_wifi_core_code_fffffff007ff76d0
.globl _n51_wifi_core_code_fffffff007ff76c0
_n51_wifi_core_code_fffffff007ff76c0:
// 0xfffffff007ff76c0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff76c4
_n51_wifi_core_code_fffffff007ff76c4:
// 0xfffffff007ff76c4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff76c8
_n51_wifi_core_code_fffffff007ff76c8:
// 0xfffffff007ff76c8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff76cc
_n51_wifi_core_code_fffffff007ff76cc:
// 0xfffffff007ff76cc: b.ge #0xfffffff007ff81bc
b.ge _n51_wifi_core_code_fffffff007ff81bc
.globl _n51_wifi_core_code_fffffff007ff76d0
_n51_wifi_core_code_fffffff007ff76d0:
// 0xfffffff007ff76d0: ldr x0, [x19, #0xa10]
ldr x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff76d4
_n51_wifi_core_code_fffffff007ff76d4:
// 0xfffffff007ff76d4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff76d8
_n51_wifi_core_code_fffffff007ff76d8:
// 0xfffffff007ff76d8: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff007ff76dc
_n51_wifi_core_code_fffffff007ff76dc:
// 0xfffffff007ff76dc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff76e0
_n51_wifi_core_code_fffffff007ff76e0:
// 0xfffffff007ff76e0: b #0xfffffff007ff7730
b _n51_wifi_core_code_fffffff007ff7730
.globl _n51_wifi_core_code_fffffff007ff76e4
_n51_wifi_core_code_fffffff007ff76e4:
// 0xfffffff007ff76e4: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff76e8
_n51_wifi_core_code_fffffff007ff76e8:
// 0xfffffff007ff76e8: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff007ff76ec
_n51_wifi_core_code_fffffff007ff76ec:
// 0xfffffff007ff76ec: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff76f0
_n51_wifi_core_code_fffffff007ff76f0:
// 0xfffffff007ff76f0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff76f4
_n51_wifi_core_code_fffffff007ff76f4:
// 0xfffffff007ff76f4: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007ff76f8
_n51_wifi_core_code_fffffff007ff76f8:
// 0xfffffff007ff76f8: adrp x8, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff76fc
_n51_wifi_core_code_fffffff007ff76fc:
// 0xfffffff007ff76fc: add x8, x8, #0xe78
adrp x8, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x8, x8, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7700
_n51_wifi_core_code_fffffff007ff7700:
// 0xfffffff007ff7700: stp x0, x8, [sp]
stp x0, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff7704
_n51_wifi_core_code_fffffff007ff7704:
// 0xfffffff007ff7704: adrp x0, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff7708
_n51_wifi_core_code_fffffff007ff7708:
// 0xfffffff007ff7708: add x0, x0, #0xf36
adrp x0, L_n51_core_startup_string_fffffff007245f36@PAGE
add x0, x0, L_n51_core_startup_string_fffffff007245f36@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff770c
_n51_wifi_core_code_fffffff007ff770c:
// 0xfffffff007ff770c: bl #0xfffffff007c242e0
bl _IOLog
.globl _n51_wifi_core_code_fffffff007ff7710
_n51_wifi_core_code_fffffff007ff7710:
// 0xfffffff007ff7710: b #0xfffffff007ff7730
b _n51_wifi_core_code_fffffff007ff7730
.globl _n51_wifi_core_code_fffffff007ff7714
_n51_wifi_core_code_fffffff007ff7714:
// 0xfffffff007ff7714: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff7718
_n51_wifi_core_code_fffffff007ff7718:
// 0xfffffff007ff7718: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff771c
_n51_wifi_core_code_fffffff007ff771c:
// 0xfffffff007ff771c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff7720
_n51_wifi_core_code_fffffff007ff7720:
// 0xfffffff007ff7720: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff7724
_n51_wifi_core_code_fffffff007ff7724:
// 0xfffffff007ff7724: b.ge #0xfffffff007ff826c
b.ge _n51_wifi_core_code_fffffff007ff826c
.globl _n51_wifi_core_code_fffffff007ff7728
_n51_wifi_core_code_fffffff007ff7728:
// 0xfffffff007ff7728: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff772c
_n51_wifi_core_code_fffffff007ff772c:
// 0xfffffff007ff772c: bl #0xfffffff00801b400
bl _n51_wifi_core_code_fffffff00801b400
.globl _n51_wifi_core_code_fffffff007ff7730
_n51_wifi_core_code_fffffff007ff7730:
// 0xfffffff007ff7730: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ff7734
_n51_wifi_core_code_fffffff007ff7734:
// 0xfffffff007ff7734: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007ff7738
_n51_wifi_core_code_fffffff007ff7738:
// 0xfffffff007ff7738: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ff773c
_n51_wifi_core_code_fffffff007ff773c:
// 0xfffffff007ff773c: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ff7740
_n51_wifi_core_code_fffffff007ff7740:
// 0xfffffff007ff7740: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ff7744
_n51_wifi_core_code_fffffff007ff7744:
// 0xfffffff007ff7744: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff007ff7748
_n51_wifi_core_code_fffffff007ff7748:
// 0xfffffff007ff7748: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff774c
_n51_wifi_core_code_fffffff007ff774c:
// 0xfffffff007ff774c: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7750
_n51_wifi_core_code_fffffff007ff7750:
// 0xfffffff007ff7750: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007ff7754
_n51_wifi_core_code_fffffff007ff7754:
// 0xfffffff007ff7754: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7758
_n51_wifi_core_code_fffffff007ff7758:
// 0xfffffff007ff7758: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff775c
_n51_wifi_core_code_fffffff007ff775c:
// 0xfffffff007ff775c: mov w1, #0x100
mov w1, #0x100
.globl _n51_wifi_core_code_fffffff007ff7760
_n51_wifi_core_code_fffffff007ff7760:
// 0xfffffff007ff7760: bl #0xfffffff0080632fc
bl _n51_wifi_core_code_fffffff0080632fc
.globl _n51_wifi_core_code_fffffff007ff7764
_n51_wifi_core_code_fffffff007ff7764:
// 0xfffffff007ff7764: str x0, [x19, #0xa20]
str x0, [x19, #2624]
.globl _n51_wifi_core_code_fffffff007ff7768
_n51_wifi_core_code_fffffff007ff7768:
// 0xfffffff007ff7768: cbz x0, #0xfffffff007ff7fac
cbz x0, _n51_wifi_core_code_fffffff007ff7fac
.globl _n51_wifi_core_code_fffffff007ff776c
_n51_wifi_core_code_fffffff007ff776c:
// 0xfffffff007ff776c: mov w0, #0x40
mov w0, #0x40
.globl _n51_wifi_core_code_fffffff007ff7770
_n51_wifi_core_code_fffffff007ff7770:
// 0xfffffff007ff7770: bl #0xfffffff007c2273c
bl _IOMalloc
.globl _n51_wifi_core_code_fffffff007ff7774
_n51_wifi_core_code_fffffff007ff7774:
// 0xfffffff007ff7774: str x0, [x19, #0xaa8]
str x0, [x19, #2760]
.globl _n51_wifi_core_code_fffffff007ff7778
_n51_wifi_core_code_fffffff007ff7778:
// 0xfffffff007ff7778: cbz x0, #0xfffffff007ff7fdc
cbz x0, _n51_wifi_core_code_fffffff007ff7fdc
.globl _n51_wifi_core_code_fffffff007ff777c
_n51_wifi_core_code_fffffff007ff777c:
// 0xfffffff007ff777c: str x19, [x0]
str x19, [x0]
.globl _n51_wifi_core_code_fffffff007ff7780
_n51_wifi_core_code_fffffff007ff7780:
// 0xfffffff007ff7780: adr x1, #0xfffffff00801b95c
adrp x1, _n51_wifi_core_code_fffffff00801b95c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801b95c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7784
_n51_wifi_core_code_fffffff007ff7784:
// 0xfffffff007ff7784: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7788
_n51_wifi_core_code_fffffff007ff7788:
// 0xfffffff007ff7788: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff778c
_n51_wifi_core_code_fffffff007ff778c:
// 0xfffffff007ff778c: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7790
_n51_wifi_core_code_fffffff007ff7790:
// 0xfffffff007ff7790: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7794
_n51_wifi_core_code_fffffff007ff7794:
// 0xfffffff007ff7794: ldr x8, [x19, #0xaa8]
ldr x8, [x19, #2760]
.globl _n51_wifi_core_code_fffffff007ff7798
_n51_wifi_core_code_fffffff007ff7798:
// 0xfffffff007ff7798: str x0, [x8, #0x10]
str x0, [x8, #0x10]
.globl _n51_wifi_core_code_fffffff007ff779c
_n51_wifi_core_code_fffffff007ff779c:
// 0xfffffff007ff779c: adr x1, #0xfffffff00801b9d8
adrp x1, _n51_wifi_core_code_fffffff00801b9d8@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801b9d8@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff77a0
_n51_wifi_core_code_fffffff007ff77a0:
// 0xfffffff007ff77a0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff77a4
_n51_wifi_core_code_fffffff007ff77a4:
// 0xfffffff007ff77a4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff77a8
_n51_wifi_core_code_fffffff007ff77a8:
// 0xfffffff007ff77a8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff77ac
_n51_wifi_core_code_fffffff007ff77ac:
// 0xfffffff007ff77ac: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff77b0
_n51_wifi_core_code_fffffff007ff77b0:
// 0xfffffff007ff77b0: ldr x8, [x19, #0xaa8]
ldr x8, [x19, #2760]
.globl _n51_wifi_core_code_fffffff007ff77b4
_n51_wifi_core_code_fffffff007ff77b4:
// 0xfffffff007ff77b4: str x0, [x8, #8]
str x0, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff77b8
_n51_wifi_core_code_fffffff007ff77b8:
// 0xfffffff007ff77b8: adr x1, #0xfffffff00801ba10
adrp x1, _n51_wifi_core_code_fffffff00801ba10@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801ba10@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff77bc
_n51_wifi_core_code_fffffff007ff77bc:
// 0xfffffff007ff77bc: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff77c0
_n51_wifi_core_code_fffffff007ff77c0:
// 0xfffffff007ff77c0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff77c4
_n51_wifi_core_code_fffffff007ff77c4:
// 0xfffffff007ff77c4: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff77c8
_n51_wifi_core_code_fffffff007ff77c8:
// 0xfffffff007ff77c8: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff77cc
_n51_wifi_core_code_fffffff007ff77cc:
// 0xfffffff007ff77cc: ldr x8, [x19, #0xaa8]
ldr x8, [x19, #2760]
.globl _n51_wifi_core_code_fffffff007ff77d0
_n51_wifi_core_code_fffffff007ff77d0:
// 0xfffffff007ff77d0: str x0, [x8, #0x18]
str x0, [x8, #0x18]
.globl _n51_wifi_core_code_fffffff007ff77d4
_n51_wifi_core_code_fffffff007ff77d4:
// 0xfffffff007ff77d4: adr x1, #0xfffffff00801ba8c
adrp x1, _n51_wifi_core_code_fffffff00801ba8c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801ba8c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff77d8
_n51_wifi_core_code_fffffff007ff77d8:
// 0xfffffff007ff77d8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff77dc
_n51_wifi_core_code_fffffff007ff77dc:
// 0xfffffff007ff77dc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff77e0
_n51_wifi_core_code_fffffff007ff77e0:
// 0xfffffff007ff77e0: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff77e4
_n51_wifi_core_code_fffffff007ff77e4:
// 0xfffffff007ff77e4: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff77e8
_n51_wifi_core_code_fffffff007ff77e8:
// 0xfffffff007ff77e8: ldr x8, [x19, #0xaa8]
ldr x8, [x19, #2760]
.globl _n51_wifi_core_code_fffffff007ff77ec
_n51_wifi_core_code_fffffff007ff77ec:
// 0xfffffff007ff77ec: str x0, [x8, #0x20]
str x0, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007ff77f0
_n51_wifi_core_code_fffffff007ff77f0:
// 0xfffffff007ff77f0: adr x1, #0xfffffff00801bb5c
adrp x1, _n51_wifi_core_code_fffffff00801bb5c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801bb5c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff77f4
_n51_wifi_core_code_fffffff007ff77f4:
// 0xfffffff007ff77f4: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff77f8
_n51_wifi_core_code_fffffff007ff77f8:
// 0xfffffff007ff77f8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff77fc
_n51_wifi_core_code_fffffff007ff77fc:
// 0xfffffff007ff77fc: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7800
_n51_wifi_core_code_fffffff007ff7800:
// 0xfffffff007ff7800: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7804
_n51_wifi_core_code_fffffff007ff7804:
// 0xfffffff007ff7804: ldr x8, [x19, #0xaa8]
ldr x8, [x19, #2760]
.globl _n51_wifi_core_code_fffffff007ff7808
_n51_wifi_core_code_fffffff007ff7808:
// 0xfffffff007ff7808: str x0, [x8, #0x28]
str x0, [x8, #0x28]
.globl _n51_wifi_core_code_fffffff007ff780c
_n51_wifi_core_code_fffffff007ff780c:
// 0xfffffff007ff780c: adr x1, #0xfffffff00801bc3c
adrp x1, _n51_wifi_core_code_fffffff00801bc3c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801bc3c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7810
_n51_wifi_core_code_fffffff007ff7810:
// 0xfffffff007ff7810: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7814
_n51_wifi_core_code_fffffff007ff7814:
// 0xfffffff007ff7814: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7818
_n51_wifi_core_code_fffffff007ff7818:
// 0xfffffff007ff7818: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff781c
_n51_wifi_core_code_fffffff007ff781c:
// 0xfffffff007ff781c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7820
_n51_wifi_core_code_fffffff007ff7820:
// 0xfffffff007ff7820: ldr x8, [x19, #0xaa8]
ldr x8, [x19, #2760]
.globl _n51_wifi_core_code_fffffff007ff7824
_n51_wifi_core_code_fffffff007ff7824:
// 0xfffffff007ff7824: str x0, [x8, #0x30]
str x0, [x8, #0x30]
.globl _n51_wifi_core_code_fffffff007ff7828
_n51_wifi_core_code_fffffff007ff7828:
// 0xfffffff007ff7828: adr x1, #0xfffffff00801bcf0
adrp x1, _n51_wifi_core_code_fffffff00801bcf0@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801bcf0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff782c
_n51_wifi_core_code_fffffff007ff782c:
// 0xfffffff007ff782c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7830
_n51_wifi_core_code_fffffff007ff7830:
// 0xfffffff007ff7830: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7834
_n51_wifi_core_code_fffffff007ff7834:
// 0xfffffff007ff7834: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7838
_n51_wifi_core_code_fffffff007ff7838:
// 0xfffffff007ff7838: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff783c
_n51_wifi_core_code_fffffff007ff783c:
// 0xfffffff007ff783c: ldr x8, [x19, #0xaa8]
ldr x8, [x19, #2760]
.globl _n51_wifi_core_code_fffffff007ff7840
_n51_wifi_core_code_fffffff007ff7840:
// 0xfffffff007ff7840: str x0, [x8, #0x38]
str x0, [x8, #0x38]
.globl _n51_wifi_core_code_fffffff007ff7844
_n51_wifi_core_code_fffffff007ff7844:
// 0xfffffff007ff7844: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7848
_n51_wifi_core_code_fffffff007ff7848:
// 0xfffffff007ff7848: ldr x8, [x8, #0x598]
ldr x8, [x8, #1440]
.globl _n51_wifi_core_code_fffffff007ff784c
_n51_wifi_core_code_fffffff007ff784c:
// 0xfffffff007ff784c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7850
_n51_wifi_core_code_fffffff007ff7850:
// 0xfffffff007ff7850: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7854
_n51_wifi_core_code_fffffff007ff7854:
// 0xfffffff007ff7854: str x0, [x19, #0xad0]
str x0, [x19, #2800]
.globl _n51_wifi_core_code_fffffff007ff7858
_n51_wifi_core_code_fffffff007ff7858:
// 0xfffffff007ff7858: cbz x0, #0xfffffff007ff800c
cbz x0, _n51_wifi_core_code_fffffff007ff800c
.globl _n51_wifi_core_code_fffffff007ff785c
_n51_wifi_core_code_fffffff007ff785c:
// 0xfffffff007ff785c: adr x1, #0xfffffff00800e118
adrp x1, _n51_wifi_core_code_fffffff00800e118@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00800e118@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7860
_n51_wifi_core_code_fffffff007ff7860:
// 0xfffffff007ff7860: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7864
_n51_wifi_core_code_fffffff007ff7864:
// 0xfffffff007ff7864: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7868
_n51_wifi_core_code_fffffff007ff7868:
// 0xfffffff007ff7868: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff786c
_n51_wifi_core_code_fffffff007ff786c:
// 0xfffffff007ff786c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7870
_n51_wifi_core_code_fffffff007ff7870:
// 0xfffffff007ff7870: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff7874
_n51_wifi_core_code_fffffff007ff7874:
// 0xfffffff007ff7874: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7878
_n51_wifi_core_code_fffffff007ff7878:
// 0xfffffff007ff7878: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff007ff787c
_n51_wifi_core_code_fffffff007ff787c:
// 0xfffffff007ff787c: str x0, [x19, #0x3f8]
str x0, [x19, #1048]
.globl _n51_wifi_core_code_fffffff007ff7880
_n51_wifi_core_code_fffffff007ff7880:
// 0xfffffff007ff7880: cbz x0, #0xfffffff007ff803c
cbz x0, _n51_wifi_core_code_fffffff007ff803c
.globl _n51_wifi_core_code_fffffff007ff7884
_n51_wifi_core_code_fffffff007ff7884:
// 0xfffffff007ff7884: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7888
_n51_wifi_core_code_fffffff007ff7888:
// 0xfffffff007ff7888: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007ff788c
_n51_wifi_core_code_fffffff007ff788c:
// 0xfffffff007ff788c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7890
_n51_wifi_core_code_fffffff007ff7890:
// 0xfffffff007ff7890: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7894
_n51_wifi_core_code_fffffff007ff7894:
// 0xfffffff007ff7894: ldr x1, [x19, #0x3f8]
ldr x1, [x19, #1048]
.globl _n51_wifi_core_code_fffffff007ff7898
_n51_wifi_core_code_fffffff007ff7898:
// 0xfffffff007ff7898: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff789c
_n51_wifi_core_code_fffffff007ff789c:
// 0xfffffff007ff789c: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff78a0
_n51_wifi_core_code_fffffff007ff78a0:
// 0xfffffff007ff78a0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff78a4
_n51_wifi_core_code_fffffff007ff78a4:
// 0xfffffff007ff78a4: adr x1, #0xfffffff00801be70
adrp x1, _n51_wifi_core_code_fffffff00801be70@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801be70@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff78a8
_n51_wifi_core_code_fffffff007ff78a8:
// 0xfffffff007ff78a8: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff78ac
_n51_wifi_core_code_fffffff007ff78ac:
// 0xfffffff007ff78ac: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff78b0
_n51_wifi_core_code_fffffff007ff78b0:
// 0xfffffff007ff78b0: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff78b4
_n51_wifi_core_code_fffffff007ff78b4:
// 0xfffffff007ff78b4: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff78b8
_n51_wifi_core_code_fffffff007ff78b8:
// 0xfffffff007ff78b8: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff78bc
_n51_wifi_core_code_fffffff007ff78bc:
// 0xfffffff007ff78bc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff78c0
_n51_wifi_core_code_fffffff007ff78c0:
// 0xfffffff007ff78c0: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff007ff78c4
_n51_wifi_core_code_fffffff007ff78c4:
// 0xfffffff007ff78c4: str x0, [x19, #0xd28]
str x0, [x19, #3400]
.globl _n51_wifi_core_code_fffffff007ff78c8
_n51_wifi_core_code_fffffff007ff78c8:
// 0xfffffff007ff78c8: cbz x0, #0xfffffff007ff806c
cbz x0, _n51_wifi_core_code_fffffff007ff806c
.globl _n51_wifi_core_code_fffffff007ff78cc
_n51_wifi_core_code_fffffff007ff78cc:
// 0xfffffff007ff78cc: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff78d0
_n51_wifi_core_code_fffffff007ff78d0:
// 0xfffffff007ff78d0: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007ff78d4
_n51_wifi_core_code_fffffff007ff78d4:
// 0xfffffff007ff78d4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff78d8
_n51_wifi_core_code_fffffff007ff78d8:
// 0xfffffff007ff78d8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff78dc
_n51_wifi_core_code_fffffff007ff78dc:
// 0xfffffff007ff78dc: ldr x1, [x19, #0xd28]
ldr x1, [x19, #3400]
.globl _n51_wifi_core_code_fffffff007ff78e0
_n51_wifi_core_code_fffffff007ff78e0:
// 0xfffffff007ff78e0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff78e4
_n51_wifi_core_code_fffffff007ff78e4:
// 0xfffffff007ff78e4: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff78e8
_n51_wifi_core_code_fffffff007ff78e8:
// 0xfffffff007ff78e8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff78ec
_n51_wifi_core_code_fffffff007ff78ec:
// 0xfffffff007ff78ec: adr x1, #0xfffffff00801c0f0
adrp x1, _n51_wifi_core_code_fffffff00801c0f0@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801c0f0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff78f0
_n51_wifi_core_code_fffffff007ff78f0:
// 0xfffffff007ff78f0: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff78f4
_n51_wifi_core_code_fffffff007ff78f4:
// 0xfffffff007ff78f4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff78f8
_n51_wifi_core_code_fffffff007ff78f8:
// 0xfffffff007ff78f8: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff78fc
_n51_wifi_core_code_fffffff007ff78fc:
// 0xfffffff007ff78fc: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7900
_n51_wifi_core_code_fffffff007ff7900:
// 0xfffffff007ff7900: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff7904
_n51_wifi_core_code_fffffff007ff7904:
// 0xfffffff007ff7904: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7908
_n51_wifi_core_code_fffffff007ff7908:
// 0xfffffff007ff7908: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff007ff790c
_n51_wifi_core_code_fffffff007ff790c:
// 0xfffffff007ff790c: str x0, [x19, #0xd38]
str x0, [x19, #3416]
.globl _n51_wifi_core_code_fffffff007ff7910
_n51_wifi_core_code_fffffff007ff7910:
// 0xfffffff007ff7910: cbz x0, #0xfffffff007ff809c
cbz x0, _n51_wifi_core_code_fffffff007ff809c
.globl _n51_wifi_core_code_fffffff007ff7914
_n51_wifi_core_code_fffffff007ff7914:
// 0xfffffff007ff7914: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7918
_n51_wifi_core_code_fffffff007ff7918:
// 0xfffffff007ff7918: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007ff791c
_n51_wifi_core_code_fffffff007ff791c:
// 0xfffffff007ff791c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7920
_n51_wifi_core_code_fffffff007ff7920:
// 0xfffffff007ff7920: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7924
_n51_wifi_core_code_fffffff007ff7924:
// 0xfffffff007ff7924: ldr x1, [x19, #0xd38]
ldr x1, [x19, #3416]
.globl _n51_wifi_core_code_fffffff007ff7928
_n51_wifi_core_code_fffffff007ff7928:
// 0xfffffff007ff7928: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff792c
_n51_wifi_core_code_fffffff007ff792c:
// 0xfffffff007ff792c: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff7930
_n51_wifi_core_code_fffffff007ff7930:
// 0xfffffff007ff7930: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7934
_n51_wifi_core_code_fffffff007ff7934:
// 0xfffffff007ff7934: adr x1, #0xfffffff00801c418
adrp x1, _n51_wifi_core_code_fffffff00801c418@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801c418@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7938
_n51_wifi_core_code_fffffff007ff7938:
// 0xfffffff007ff7938: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff793c
_n51_wifi_core_code_fffffff007ff793c:
// 0xfffffff007ff793c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7940
_n51_wifi_core_code_fffffff007ff7940:
// 0xfffffff007ff7940: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7944
_n51_wifi_core_code_fffffff007ff7944:
// 0xfffffff007ff7944: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7948
_n51_wifi_core_code_fffffff007ff7948:
// 0xfffffff007ff7948: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff794c
_n51_wifi_core_code_fffffff007ff794c:
// 0xfffffff007ff794c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7950
_n51_wifi_core_code_fffffff007ff7950:
// 0xfffffff007ff7950: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff007ff7954
_n51_wifi_core_code_fffffff007ff7954:
// 0xfffffff007ff7954: str x0, [x19, #0xe30]
str x0, [x19, #3664]
.globl _n51_wifi_core_code_fffffff007ff7958
_n51_wifi_core_code_fffffff007ff7958:
// 0xfffffff007ff7958: cbz x0, #0xfffffff007ff80cc
cbz x0, _n51_wifi_core_code_fffffff007ff80cc
.globl _n51_wifi_core_code_fffffff007ff795c
_n51_wifi_core_code_fffffff007ff795c:
// 0xfffffff007ff795c: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7960
_n51_wifi_core_code_fffffff007ff7960:
// 0xfffffff007ff7960: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007ff7964
_n51_wifi_core_code_fffffff007ff7964:
// 0xfffffff007ff7964: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7968
_n51_wifi_core_code_fffffff007ff7968:
// 0xfffffff007ff7968: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff796c
_n51_wifi_core_code_fffffff007ff796c:
// 0xfffffff007ff796c: ldr x1, [x19, #0xe30]
ldr x1, [x19, #3664]
.globl _n51_wifi_core_code_fffffff007ff7970
_n51_wifi_core_code_fffffff007ff7970:
// 0xfffffff007ff7970: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7974
_n51_wifi_core_code_fffffff007ff7974:
// 0xfffffff007ff7974: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff7978
_n51_wifi_core_code_fffffff007ff7978:
// 0xfffffff007ff7978: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff797c
_n51_wifi_core_code_fffffff007ff797c:
// 0xfffffff007ff797c: adr x1, #0xfffffff00801c474
adrp x1, _n51_wifi_core_code_fffffff00801c474@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801c474@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7980
_n51_wifi_core_code_fffffff007ff7980:
// 0xfffffff007ff7980: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7984
_n51_wifi_core_code_fffffff007ff7984:
// 0xfffffff007ff7984: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7988
_n51_wifi_core_code_fffffff007ff7988:
// 0xfffffff007ff7988: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff798c
_n51_wifi_core_code_fffffff007ff798c:
// 0xfffffff007ff798c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7990
_n51_wifi_core_code_fffffff007ff7990:
// 0xfffffff007ff7990: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff7994
_n51_wifi_core_code_fffffff007ff7994:
// 0xfffffff007ff7994: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7998
_n51_wifi_core_code_fffffff007ff7998:
// 0xfffffff007ff7998: bl #0xfffffff007c760dc
bl __ZN18IOTimerEventSource16timerEventSourceEP8OSObjectPFvS1_PS_E
.globl _n51_wifi_core_code_fffffff007ff799c
_n51_wifi_core_code_fffffff007ff799c:
// 0xfffffff007ff799c: str x0, [x19, #0x3f0]
str x0, [x19, #1040]
.globl _n51_wifi_core_code_fffffff007ff79a0
_n51_wifi_core_code_fffffff007ff79a0:
// 0xfffffff007ff79a0: cbz x0, #0xfffffff007ff80fc
cbz x0, _n51_wifi_core_code_fffffff007ff80fc
.globl _n51_wifi_core_code_fffffff007ff79a4
_n51_wifi_core_code_fffffff007ff79a4:
// 0xfffffff007ff79a4: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff79a8
_n51_wifi_core_code_fffffff007ff79a8:
// 0xfffffff007ff79a8: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007ff79ac
_n51_wifi_core_code_fffffff007ff79ac:
// 0xfffffff007ff79ac: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff79b0
_n51_wifi_core_code_fffffff007ff79b0:
// 0xfffffff007ff79b0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff79b4
_n51_wifi_core_code_fffffff007ff79b4:
// 0xfffffff007ff79b4: ldr x1, [x19, #0x3f0]
ldr x1, [x19, #1040]
.globl _n51_wifi_core_code_fffffff007ff79b8
_n51_wifi_core_code_fffffff007ff79b8:
// 0xfffffff007ff79b8: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff79bc
_n51_wifi_core_code_fffffff007ff79bc:
// 0xfffffff007ff79bc: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff79c0
_n51_wifi_core_code_fffffff007ff79c0:
// 0xfffffff007ff79c0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff79c4
_n51_wifi_core_code_fffffff007ff79c4:
// 0xfffffff007ff79c4: bl #0xfffffff00804e800
bl _n51_wifi_core_code_fffffff00804e800
.globl _n51_wifi_core_code_fffffff007ff79c8
_n51_wifi_core_code_fffffff007ff79c8:
// 0xfffffff007ff79c8: str x0, [x19, #0xa58]
str x0, [x19, #2680]
.globl _n51_wifi_core_code_fffffff007ff79cc
_n51_wifi_core_code_fffffff007ff79cc:
// 0xfffffff007ff79cc: cbz x0, #0xfffffff007ff812c
cbz x0, _n51_wifi_core_code_fffffff007ff812c
.globl _n51_wifi_core_code_fffffff007ff79d0
_n51_wifi_core_code_fffffff007ff79d0:
// 0xfffffff007ff79d0: ldr x1, [x19, #0xa10]
ldr x1, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff79d4
_n51_wifi_core_code_fffffff007ff79d4:
// 0xfffffff007ff79d4: mov w2, #0x60
mov w2, #0x60
.globl _n51_wifi_core_code_fffffff007ff79d8
_n51_wifi_core_code_fffffff007ff79d8:
// 0xfffffff007ff79d8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff79dc
_n51_wifi_core_code_fffffff007ff79dc:
// 0xfffffff007ff79dc: bl #0xfffffff00807394c
bl _n51_wifi_core_code_fffffff00807394c
.globl _n51_wifi_core_code_fffffff007ff79e0
_n51_wifi_core_code_fffffff007ff79e0:
// 0xfffffff007ff79e0: str x0, [x19, #0xa28]
str x0, [x19, #2632]
.globl _n51_wifi_core_code_fffffff007ff79e4
_n51_wifi_core_code_fffffff007ff79e4:
// 0xfffffff007ff79e4: cbz x0, #0xfffffff007ff815c
cbz x0, _n51_wifi_core_code_fffffff007ff815c
.globl _n51_wifi_core_code_fffffff007ff79e8
_n51_wifi_core_code_fffffff007ff79e8:
// 0xfffffff007ff79e8: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff79ec
_n51_wifi_core_code_fffffff007ff79ec:
// 0xfffffff007ff79ec: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007ff79f0
_n51_wifi_core_code_fffffff007ff79f0:
// 0xfffffff007ff79f0: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff79f4
_n51_wifi_core_code_fffffff007ff79f4:
// 0xfffffff007ff79f4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff79f8
_n51_wifi_core_code_fffffff007ff79f8:
// 0xfffffff007ff79f8: ldr x1, [x19, #0xa28]
ldr x1, [x19, #2632]
.globl _n51_wifi_core_code_fffffff007ff79fc
_n51_wifi_core_code_fffffff007ff79fc:
// 0xfffffff007ff79fc: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7a00
_n51_wifi_core_code_fffffff007ff7a00:
// 0xfffffff007ff7a00: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff7a04
_n51_wifi_core_code_fffffff007ff7a04:
// 0xfffffff007ff7a04: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7a08
_n51_wifi_core_code_fffffff007ff7a08:
// 0xfffffff007ff7a08: adr x1, #0xfffffff00801c4f0
adrp x1, _n51_wifi_core_code_fffffff00801c4f0@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801c4f0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7a0c
_n51_wifi_core_code_fffffff007ff7a0c:
// 0xfffffff007ff7a0c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7a10
_n51_wifi_core_code_fffffff007ff7a10:
// 0xfffffff007ff7a10: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7a14
_n51_wifi_core_code_fffffff007ff7a14:
// 0xfffffff007ff7a14: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7a18
_n51_wifi_core_code_fffffff007ff7a18:
// 0xfffffff007ff7a18: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7a1c
_n51_wifi_core_code_fffffff007ff7a1c:
// 0xfffffff007ff7a1c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff7a20
_n51_wifi_core_code_fffffff007ff7a20:
// 0xfffffff007ff7a20: mov w3, #0
mov w3, #0
.globl _n51_wifi_core_code_fffffff007ff7a24
_n51_wifi_core_code_fffffff007ff7a24:
// 0xfffffff007ff7a24: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7a28
_n51_wifi_core_code_fffffff007ff7a28:
// 0xfffffff007ff7a28: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7a2c
_n51_wifi_core_code_fffffff007ff7a2c:
// 0xfffffff007ff7a2c: bl #0xfffffff007c6f1c8
bl __ZN22IOInterruptEventSource20interruptEventSourceEP8OSObjectPFvS1_PS_iEP9IOServicei
.globl _n51_wifi_core_code_fffffff007ff7a30
_n51_wifi_core_code_fffffff007ff7a30:
// 0xfffffff007ff7a30: str x0, [x19, #0xa38]
str x0, [x19, #2648]
.globl _n51_wifi_core_code_fffffff007ff7a34
_n51_wifi_core_code_fffffff007ff7a34:
// 0xfffffff007ff7a34: cbz x0, #0xfffffff007ff818c
cbz x0, _n51_wifi_core_code_fffffff007ff818c
.globl _n51_wifi_core_code_fffffff007ff7a38
_n51_wifi_core_code_fffffff007ff7a38:
// 0xfffffff007ff7a38: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7a3c
_n51_wifi_core_code_fffffff007ff7a3c:
// 0xfffffff007ff7a3c: ldr x8, [x8, #0x370]
ldr x8, [x8, #888]
.globl _n51_wifi_core_code_fffffff007ff7a40
_n51_wifi_core_code_fffffff007ff7a40:
// 0xfffffff007ff7a40: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7a44
_n51_wifi_core_code_fffffff007ff7a44:
// 0xfffffff007ff7a44: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7a48
_n51_wifi_core_code_fffffff007ff7a48:
// 0xfffffff007ff7a48: ldr x1, [x19, #0xa38]
ldr x1, [x19, #2648]
.globl _n51_wifi_core_code_fffffff007ff7a4c
_n51_wifi_core_code_fffffff007ff7a4c:
// 0xfffffff007ff7a4c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7a50
_n51_wifi_core_code_fffffff007ff7a50:
// 0xfffffff007ff7a50: ldr x8, [x8, #0x98]
ldr x8, [x8, #160]
.globl _n51_wifi_core_code_fffffff007ff7a54
_n51_wifi_core_code_fffffff007ff7a54:
// 0xfffffff007ff7a54: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7a58
_n51_wifi_core_code_fffffff007ff7a58:
// 0xfffffff007ff7a58: ldr x0, [x19, #0xa38]
ldr x0, [x19, #2648]
.globl _n51_wifi_core_code_fffffff007ff7a5c
_n51_wifi_core_code_fffffff007ff7a5c:
// 0xfffffff007ff7a5c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7a60
_n51_wifi_core_code_fffffff007ff7a60:
// 0xfffffff007ff7a60: ldr x8, [x8, #0xa8]
ldr x8, [x8, #176]
.globl _n51_wifi_core_code_fffffff007ff7a64
_n51_wifi_core_code_fffffff007ff7a64:
// 0xfffffff007ff7a64: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7a68
_n51_wifi_core_code_fffffff007ff7a68:
// 0xfffffff007ff7a68: adr x1, #0xfffffff00801c56c
adrp x1, _n51_wifi_core_code_fffffff00801c56c@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801c56c@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7a6c
_n51_wifi_core_code_fffffff007ff7a6c:
// 0xfffffff007ff7a6c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7a70
_n51_wifi_core_code_fffffff007ff7a70:
// 0xfffffff007ff7a70: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7a74
_n51_wifi_core_code_fffffff007ff7a74:
// 0xfffffff007ff7a74: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7a78
_n51_wifi_core_code_fffffff007ff7a78:
// 0xfffffff007ff7a78: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7a7c
_n51_wifi_core_code_fffffff007ff7a7c:
// 0xfffffff007ff7a7c: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff7a80
_n51_wifi_core_code_fffffff007ff7a80:
// 0xfffffff007ff7a80: ldr x2, [x19, #0xa28]
ldr x2, [x19, #2632]
.globl _n51_wifi_core_code_fffffff007ff7a84
_n51_wifi_core_code_fffffff007ff7a84:
// 0xfffffff007ff7a84: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7a88
_n51_wifi_core_code_fffffff007ff7a88:
// 0xfffffff007ff7a88: bl #0xfffffff00806f0b4
bl _n51_wifi_core_code_fffffff00806f0b4
.globl _n51_wifi_core_code_fffffff007ff7a8c
_n51_wifi_core_code_fffffff007ff7a8c:
// 0xfffffff007ff7a8c: str x0, [x19, #0xa30]
str x0, [x19, #2640]
.globl _n51_wifi_core_code_fffffff007ff7a90
_n51_wifi_core_code_fffffff007ff7a90:
// 0xfffffff007ff7a90: cbz x0, #0xfffffff007ff81dc
cbz x0, _n51_wifi_core_code_fffffff007ff81dc
.globl _n51_wifi_core_code_fffffff007ff7a94
_n51_wifi_core_code_fffffff007ff7a94:
// 0xfffffff007ff7a94: ldr x0, [x19, #0xa10]
ldr x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff7a98
_n51_wifi_core_code_fffffff007ff7a98:
// 0xfffffff007ff7a98: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7a9c
_n51_wifi_core_code_fffffff007ff7a9c:
// 0xfffffff007ff7a9c: ldr x8, [x8, #0x618]
ldr x8, [x8, #1568]
.globl _n51_wifi_core_code_fffffff007ff7aa0
_n51_wifi_core_code_fffffff007ff7aa0:
// 0xfffffff007ff7aa0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7aa4
_n51_wifi_core_code_fffffff007ff7aa4:
// 0xfffffff007ff7aa4: mov x1, x0
mov x1, x0
.globl _n51_wifi_core_code_fffffff007ff7aa8
_n51_wifi_core_code_fffffff007ff7aa8:
// 0xfffffff007ff7aa8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7aac
_n51_wifi_core_code_fffffff007ff7aac:
// 0xfffffff007ff7aac: bl #0xfffffff00805066c
bl _n51_wifi_core_code_fffffff00805066c
.globl _n51_wifi_core_code_fffffff007ff7ab0
_n51_wifi_core_code_fffffff007ff7ab0:
// 0xfffffff007ff7ab0: str x0, [x19, #0xa78]
str x0, [x19, #2712]
.globl _n51_wifi_core_code_fffffff007ff7ab4
_n51_wifi_core_code_fffffff007ff7ab4:
// 0xfffffff007ff7ab4: cbz x0, #0xfffffff007ff823c
cbz x0, _n51_wifi_core_code_fffffff007ff823c
.globl _n51_wifi_core_code_fffffff007ff7ab8
_n51_wifi_core_code_fffffff007ff7ab8:
// 0xfffffff007ff7ab8: mov w0, #0x8a8
mov w0, #0x8a8
.globl _n51_wifi_core_code_fffffff007ff7abc
_n51_wifi_core_code_fffffff007ff7abc:
// 0xfffffff007ff7abc: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff007ff7ac0
_n51_wifi_core_code_fffffff007ff7ac0:
// 0xfffffff007ff7ac0: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff7ac4
_n51_wifi_core_code_fffffff007ff7ac4:
// 0xfffffff007ff7ac4: adrp x21, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007ff7ac8
_n51_wifi_core_code_fffffff007ff7ac8:
// 0xfffffff007ff7ac8: add x21, x21, #0x980
adrp x21, _n51_wifi_core_data_fffffff0088e4980@GOTPAGE
ldr x21, [x21, _n51_wifi_core_data_fffffff0088e4980@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7acc
_n51_wifi_core_code_fffffff007ff7acc:
// 0xfffffff007ff7acc: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7ad0
_n51_wifi_core_code_fffffff007ff7ad0:
// 0xfffffff007ff7ad0: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff7ad4
_n51_wifi_core_code_fffffff007ff7ad4:
// 0xfffffff007ff7ad4: adrp x8, #0xfffffff007486000
nop
.globl _n51_wifi_core_code_fffffff007ff7ad8
_n51_wifi_core_code_fffffff007ff7ad8:
// 0xfffffff007ff7ad8: add x8, x8, #0x528
adrp x8, _n51_wifi_core_data_fffffff007486528@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff007486528@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7adc
_n51_wifi_core_code_fffffff007ff7adc:
// 0xfffffff007ff7adc: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff007ff7ae0
_n51_wifi_core_code_fffffff007ff7ae0:
// 0xfffffff007ff7ae0: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7ae4
_n51_wifi_core_code_fffffff007ff7ae4:
// 0xfffffff007ff7ae4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff7ae8
_n51_wifi_core_code_fffffff007ff7ae8:
// 0xfffffff007ff7ae8: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff007ff7aec
_n51_wifi_core_code_fffffff007ff7aec:
// 0xfffffff007ff7aec: str x20, [x19, #0xa40]
str x20, [x19, #2656]
.globl _n51_wifi_core_code_fffffff007ff7af0
_n51_wifi_core_code_fffffff007ff7af0:
// 0xfffffff007ff7af0: cbz x20, #0xfffffff007ff820c
cbz x20, _n51_wifi_core_code_fffffff007ff820c
.globl _n51_wifi_core_code_fffffff007ff7af4
_n51_wifi_core_code_fffffff007ff7af4:
// 0xfffffff007ff7af4: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff7af8
_n51_wifi_core_code_fffffff007ff7af8:
// 0xfffffff007ff7af8: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff007ff7afc
_n51_wifi_core_code_fffffff007ff7afc:
// 0xfffffff007ff7afc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff7b00
_n51_wifi_core_code_fffffff007ff7b00:
// 0xfffffff007ff7b00: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff7b04
_n51_wifi_core_code_fffffff007ff7b04:
// 0xfffffff007ff7b04: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7b08
_n51_wifi_core_code_fffffff007ff7b08:
// 0xfffffff007ff7b08: tbz w0, #0, #0xfffffff007ff820c
tbz w0, #0, _n51_wifi_core_code_fffffff007ff820c
.globl _n51_wifi_core_code_fffffff007ff7b0c
_n51_wifi_core_code_fffffff007ff7b0c:
// 0xfffffff007ff7b0c: mov w0, #0x98
mov w0, #0x98
.globl _n51_wifi_core_code_fffffff007ff7b10
_n51_wifi_core_code_fffffff007ff7b10:
// 0xfffffff007ff7b10: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff007ff7b14
_n51_wifi_core_code_fffffff007ff7b14:
// 0xfffffff007ff7b14: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff7b18
_n51_wifi_core_code_fffffff007ff7b18:
// 0xfffffff007ff7b18: adrp x21, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007ff7b1c
_n51_wifi_core_code_fffffff007ff7b1c:
// 0xfffffff007ff7b1c: add x21, x21, #0x720
adrp x21, _n51_wifi_core_data_fffffff0088e4720@GOTPAGE
ldr x21, [x21, _n51_wifi_core_data_fffffff0088e4720@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7b20
_n51_wifi_core_code_fffffff007ff7b20:
// 0xfffffff007ff7b20: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7b24
_n51_wifi_core_code_fffffff007ff7b24:
// 0xfffffff007ff7b24: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff7b28
_n51_wifi_core_code_fffffff007ff7b28:
// 0xfffffff007ff7b28: adrp x8, #0xfffffff007482000
nop
.globl _n51_wifi_core_code_fffffff007ff7b2c
_n51_wifi_core_code_fffffff007ff7b2c:
// 0xfffffff007ff7b2c: add x8, x8, #0x498
adrp x8, _n51_wifi_core_data_fffffff007482498@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff007482498@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7b30
_n51_wifi_core_code_fffffff007ff7b30:
// 0xfffffff007ff7b30: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff007ff7b34
_n51_wifi_core_code_fffffff007ff7b34:
// 0xfffffff007ff7b34: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7b38
_n51_wifi_core_code_fffffff007ff7b38:
// 0xfffffff007ff7b38: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff7b3c
_n51_wifi_core_code_fffffff007ff7b3c:
// 0xfffffff007ff7b3c: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff007ff7b40
_n51_wifi_core_code_fffffff007ff7b40:
// 0xfffffff007ff7b40: str x20, [x19, #0xa98]
str x20, [x19, #2744]
.globl _n51_wifi_core_code_fffffff007ff7b44
_n51_wifi_core_code_fffffff007ff7b44:
// 0xfffffff007ff7b44: cbz x20, #0xfffffff007ff828c
cbz x20, _n51_wifi_core_code_fffffff007ff828c
.globl _n51_wifi_core_code_fffffff007ff7b48
_n51_wifi_core_code_fffffff007ff7b48:
// 0xfffffff007ff7b48: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff7b4c
_n51_wifi_core_code_fffffff007ff7b4c:
// 0xfffffff007ff7b4c: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff007ff7b50
_n51_wifi_core_code_fffffff007ff7b50:
// 0xfffffff007ff7b50: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff7b54
_n51_wifi_core_code_fffffff007ff7b54:
// 0xfffffff007ff7b54: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff7b58
_n51_wifi_core_code_fffffff007ff7b58:
// 0xfffffff007ff7b58: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7b5c
_n51_wifi_core_code_fffffff007ff7b5c:
// 0xfffffff007ff7b5c: tbz w0, #0, #0xfffffff007ff828c
tbz w0, #0, _n51_wifi_core_code_fffffff007ff828c
.globl _n51_wifi_core_code_fffffff007ff7b60
_n51_wifi_core_code_fffffff007ff7b60:
// 0xfffffff007ff7b60: mov w0, #0x1c8
mov w0, #0x1c8
.globl _n51_wifi_core_code_fffffff007ff7b64
_n51_wifi_core_code_fffffff007ff7b64:
// 0xfffffff007ff7b64: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff007ff7b68
_n51_wifi_core_code_fffffff007ff7b68:
// 0xfffffff007ff7b68: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff7b6c
_n51_wifi_core_code_fffffff007ff7b6c:
// 0xfffffff007ff7b6c: adrp x21, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007ff7b70
_n51_wifi_core_code_fffffff007ff7b70:
// 0xfffffff007ff7b70: add x21, x21, #0x9d0
adrp x21, _n51_wifi_core_data_fffffff0088e49d0@GOTPAGE
ldr x21, [x21, _n51_wifi_core_data_fffffff0088e49d0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7b74
_n51_wifi_core_code_fffffff007ff7b74:
// 0xfffffff007ff7b74: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7b78
_n51_wifi_core_code_fffffff007ff7b78:
// 0xfffffff007ff7b78: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff7b7c
_n51_wifi_core_code_fffffff007ff7b7c:
// 0xfffffff007ff7b7c: adrp x8, #0xfffffff007486000
nop
.globl _n51_wifi_core_code_fffffff007ff7b80
_n51_wifi_core_code_fffffff007ff7b80:
// 0xfffffff007ff7b80: add x8, x8, #0x928
adrp x8, _n51_wifi_core_data_fffffff007486928@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff007486928@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7b84
_n51_wifi_core_code_fffffff007ff7b84:
// 0xfffffff007ff7b84: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff007ff7b88
_n51_wifi_core_code_fffffff007ff7b88:
// 0xfffffff007ff7b88: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7b8c
_n51_wifi_core_code_fffffff007ff7b8c:
// 0xfffffff007ff7b8c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff7b90
_n51_wifi_core_code_fffffff007ff7b90:
// 0xfffffff007ff7b90: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff007ff7b94
_n51_wifi_core_code_fffffff007ff7b94:
// 0xfffffff007ff7b94: str x20, [x19, #0xa48]
str x20, [x19, #2664]
.globl _n51_wifi_core_code_fffffff007ff7b98
_n51_wifi_core_code_fffffff007ff7b98:
// 0xfffffff007ff7b98: cbz x20, #0xfffffff007ff82bc
cbz x20, _n51_wifi_core_code_fffffff007ff82bc
.globl _n51_wifi_core_code_fffffff007ff7b9c
_n51_wifi_core_code_fffffff007ff7b9c:
// 0xfffffff007ff7b9c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff7ba0
_n51_wifi_core_code_fffffff007ff7ba0:
// 0xfffffff007ff7ba0: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff007ff7ba4
_n51_wifi_core_code_fffffff007ff7ba4:
// 0xfffffff007ff7ba4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff7ba8
_n51_wifi_core_code_fffffff007ff7ba8:
// 0xfffffff007ff7ba8: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff7bac
_n51_wifi_core_code_fffffff007ff7bac:
// 0xfffffff007ff7bac: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7bb0
_n51_wifi_core_code_fffffff007ff7bb0:
// 0xfffffff007ff7bb0: tbz w0, #0, #0xfffffff007ff82bc
tbz w0, #0, _n51_wifi_core_code_fffffff007ff82bc
.globl _n51_wifi_core_code_fffffff007ff7bb4
_n51_wifi_core_code_fffffff007ff7bb4:
// 0xfffffff007ff7bb4: ldr w8, [x19, #0x1a20]
ldr w8, [x19, #6720]
.globl _n51_wifi_core_code_fffffff007ff7bb8
_n51_wifi_core_code_fffffff007ff7bb8:
// 0xfffffff007ff7bb8: and w1, w8, #0x20
and w1, w8, #0x20
.globl _n51_wifi_core_code_fffffff007ff7bbc
_n51_wifi_core_code_fffffff007ff7bbc:
// 0xfffffff007ff7bbc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7bc0
_n51_wifi_core_code_fffffff007ff7bc0:
// 0xfffffff007ff7bc0: bl #0xfffffff008044668
bl _n51_wifi_core_code_fffffff008044668
.globl _n51_wifi_core_code_fffffff007ff7bc4
_n51_wifi_core_code_fffffff007ff7bc4:
// 0xfffffff007ff7bc4: str x0, [x19, #0xa50]
str x0, [x19, #2672]
.globl _n51_wifi_core_code_fffffff007ff7bc8
_n51_wifi_core_code_fffffff007ff7bc8:
// 0xfffffff007ff7bc8: cbz x0, #0xfffffff007ff82ec
cbz x0, _n51_wifi_core_code_fffffff007ff82ec
.globl _n51_wifi_core_code_fffffff007ff7bcc
_n51_wifi_core_code_fffffff007ff7bcc:
// 0xfffffff007ff7bcc: ldr x1, [x19, #0xa10]
ldr x1, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff7bd0
_n51_wifi_core_code_fffffff007ff7bd0:
// 0xfffffff007ff7bd0: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff7bd4
_n51_wifi_core_code_fffffff007ff7bd4:
// 0xfffffff007ff7bd4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7bd8
_n51_wifi_core_code_fffffff007ff7bd8:
// 0xfffffff007ff7bd8: bl #0xfffffff00804ddf4
bl _n51_wifi_core_code_fffffff00804ddf4
.globl _n51_wifi_core_code_fffffff007ff7bdc
_n51_wifi_core_code_fffffff007ff7bdc:
// 0xfffffff007ff7bdc: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ff7be0
_n51_wifi_core_code_fffffff007ff7be0:
// 0xfffffff007ff7be0: str x0, [x19, #0xa60]
str x0, [x19, #2688]
.globl _n51_wifi_core_code_fffffff007ff7be4
_n51_wifi_core_code_fffffff007ff7be4:
// 0xfffffff007ff7be4: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff7be8
_n51_wifi_core_code_fffffff007ff7be8:
// 0xfffffff007ff7be8: cbz x8, #0xfffffff007ff831c
cbz x8, _n51_wifi_core_code_fffffff007ff831c
.globl _n51_wifi_core_code_fffffff007ff7bec
_n51_wifi_core_code_fffffff007ff7bec:
// 0xfffffff007ff7bec: bl #0xfffffff007fe5358
bl _n51_wifi_core_code_fffffff007fe5358
.globl _n51_wifi_core_code_fffffff007ff7bf0
_n51_wifi_core_code_fffffff007ff7bf0:
// 0xfffffff007ff7bf0: str x0, [x19, #0xa68]
str x0, [x19, #2696]
.globl _n51_wifi_core_code_fffffff007ff7bf4
_n51_wifi_core_code_fffffff007ff7bf4:
// 0xfffffff007ff7bf4: cbz x0, #0xfffffff007ff8348
cbz x0, _n51_wifi_core_code_fffffff007ff8348
.globl _n51_wifi_core_code_fffffff007ff7bf8
_n51_wifi_core_code_fffffff007ff7bf8:
// 0xfffffff007ff7bf8: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7bfc
_n51_wifi_core_code_fffffff007ff7bfc:
// 0xfffffff007ff7bfc: bl #0xfffffff007fecf9c
bl _n51_wifi_core_code_fffffff007fecf9c
.globl _n51_wifi_core_code_fffffff007ff7c00
_n51_wifi_core_code_fffffff007ff7c00:
// 0xfffffff007ff7c00: str x0, [x19, #0xa70]
str x0, [x19, #2704]
.globl _n51_wifi_core_code_fffffff007ff7c04
_n51_wifi_core_code_fffffff007ff7c04:
// 0xfffffff007ff7c04: cbz x0, #0xfffffff007ff83a8
cbz x0, _n51_wifi_core_code_fffffff007ff83a8
.globl _n51_wifi_core_code_fffffff007ff7c08
_n51_wifi_core_code_fffffff007ff7c08:
// 0xfffffff007ff7c08: mov w0, #0xee0
mov w0, #0xee0
.globl _n51_wifi_core_code_fffffff007ff7c0c
_n51_wifi_core_code_fffffff007ff7c0c:
// 0xfffffff007ff7c0c: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff007ff7c10
_n51_wifi_core_code_fffffff007ff7c10:
// 0xfffffff007ff7c10: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff7c14
_n51_wifi_core_code_fffffff007ff7c14:
// 0xfffffff007ff7c14: adrp x21, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007ff7c18
_n51_wifi_core_code_fffffff007ff7c18:
// 0xfffffff007ff7c18: add x21, x21, #0x748
adrp x21, _n51_wifi_core_data_fffffff0088e4748@GOTPAGE
ldr x21, [x21, _n51_wifi_core_data_fffffff0088e4748@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7c1c
_n51_wifi_core_code_fffffff007ff7c1c:
// 0xfffffff007ff7c1c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7c20
_n51_wifi_core_code_fffffff007ff7c20:
// 0xfffffff007ff7c20: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff7c24
_n51_wifi_core_code_fffffff007ff7c24:
// 0xfffffff007ff7c24: adrp x8, #0xfffffff007482000
nop
.globl _n51_wifi_core_code_fffffff007ff7c28
_n51_wifi_core_code_fffffff007ff7c28:
// 0xfffffff007ff7c28: add x8, x8, #0x5a8
adrp x8, _n51_wifi_core_data_fffffff0074825a8@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff0074825a8@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7c2c
_n51_wifi_core_code_fffffff007ff7c2c:
// 0xfffffff007ff7c2c: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff007ff7c30
_n51_wifi_core_code_fffffff007ff7c30:
// 0xfffffff007ff7c30: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7c34
_n51_wifi_core_code_fffffff007ff7c34:
// 0xfffffff007ff7c34: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff7c38
_n51_wifi_core_code_fffffff007ff7c38:
// 0xfffffff007ff7c38: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff007ff7c3c
_n51_wifi_core_code_fffffff007ff7c3c:
// 0xfffffff007ff7c3c: str x20, [x19, #0xa80]
str x20, [x19, #2720]
.globl _n51_wifi_core_code_fffffff007ff7c40
_n51_wifi_core_code_fffffff007ff7c40:
// 0xfffffff007ff7c40: cbz x20, #0xfffffff007ff8378
cbz x20, _n51_wifi_core_code_fffffff007ff8378
.globl _n51_wifi_core_code_fffffff007ff7c44
_n51_wifi_core_code_fffffff007ff7c44:
// 0xfffffff007ff7c44: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff7c48
_n51_wifi_core_code_fffffff007ff7c48:
// 0xfffffff007ff7c48: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff007ff7c4c
_n51_wifi_core_code_fffffff007ff7c4c:
// 0xfffffff007ff7c4c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff7c50
_n51_wifi_core_code_fffffff007ff7c50:
// 0xfffffff007ff7c50: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff7c54
_n51_wifi_core_code_fffffff007ff7c54:
// 0xfffffff007ff7c54: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7c58
_n51_wifi_core_code_fffffff007ff7c58:
// 0xfffffff007ff7c58: tbz w0, #0, #0xfffffff007ff8378
tbz w0, #0, _n51_wifi_core_code_fffffff007ff8378
.globl _n51_wifi_core_code_fffffff007ff7c5c
_n51_wifi_core_code_fffffff007ff7c5c:
// 0xfffffff007ff7c5c: mov w0, #0xf40
mov w0, #0xf40
.globl _n51_wifi_core_code_fffffff007ff7c60
_n51_wifi_core_code_fffffff007ff7c60:
// 0xfffffff007ff7c60: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff007ff7c64
_n51_wifi_core_code_fffffff007ff7c64:
// 0xfffffff007ff7c64: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff7c68
_n51_wifi_core_code_fffffff007ff7c68:
// 0xfffffff007ff7c68: adrp x21, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007ff7c6c
_n51_wifi_core_code_fffffff007ff7c6c:
// 0xfffffff007ff7c6c: add x21, x21, #0x7f0
adrp x21, _n51_wifi_core_data_fffffff0088e47f0@GOTPAGE
ldr x21, [x21, _n51_wifi_core_data_fffffff0088e47f0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7c70
_n51_wifi_core_code_fffffff007ff7c70:
// 0xfffffff007ff7c70: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7c74
_n51_wifi_core_code_fffffff007ff7c74:
// 0xfffffff007ff7c74: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff7c78
_n51_wifi_core_code_fffffff007ff7c78:
// 0xfffffff007ff7c78: adrp x8, #0xfffffff007483000
nop
.globl _n51_wifi_core_code_fffffff007ff7c7c
_n51_wifi_core_code_fffffff007ff7c7c:
// 0xfffffff007ff7c7c: add x8, x8, #0x7d0
adrp x8, _n51_wifi_core_data_fffffff0074837d0@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff0074837d0@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7c80
_n51_wifi_core_code_fffffff007ff7c80:
// 0xfffffff007ff7c80: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff007ff7c84
_n51_wifi_core_code_fffffff007ff7c84:
// 0xfffffff007ff7c84: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7c88
_n51_wifi_core_code_fffffff007ff7c88:
// 0xfffffff007ff7c88: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff7c8c
_n51_wifi_core_code_fffffff007ff7c8c:
// 0xfffffff007ff7c8c: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff007ff7c90
_n51_wifi_core_code_fffffff007ff7c90:
// 0xfffffff007ff7c90: str x20, [x19, #0xa88]
str x20, [x19, #2728]
.globl _n51_wifi_core_code_fffffff007ff7c94
_n51_wifi_core_code_fffffff007ff7c94:
// 0xfffffff007ff7c94: cbz x20, #0xfffffff007ff83d8
cbz x20, _n51_wifi_core_code_fffffff007ff83d8
.globl _n51_wifi_core_code_fffffff007ff7c98
_n51_wifi_core_code_fffffff007ff7c98:
// 0xfffffff007ff7c98: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff7c9c
_n51_wifi_core_code_fffffff007ff7c9c:
// 0xfffffff007ff7c9c: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff007ff7ca0
_n51_wifi_core_code_fffffff007ff7ca0:
// 0xfffffff007ff7ca0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff7ca4
_n51_wifi_core_code_fffffff007ff7ca4:
// 0xfffffff007ff7ca4: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff7ca8
_n51_wifi_core_code_fffffff007ff7ca8:
// 0xfffffff007ff7ca8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7cac
_n51_wifi_core_code_fffffff007ff7cac:
// 0xfffffff007ff7cac: tbz w0, #0, #0xfffffff007ff83d8
tbz w0, #0, _n51_wifi_core_code_fffffff007ff83d8
.globl _n51_wifi_core_code_fffffff007ff7cb0
_n51_wifi_core_code_fffffff007ff7cb0:
// 0xfffffff007ff7cb0: mov w0, #0x38
mov w0, #0x38
.globl _n51_wifi_core_code_fffffff007ff7cb4
_n51_wifi_core_code_fffffff007ff7cb4:
// 0xfffffff007ff7cb4: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff007ff7cb8
_n51_wifi_core_code_fffffff007ff7cb8:
// 0xfffffff007ff7cb8: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff7cbc
_n51_wifi_core_code_fffffff007ff7cbc:
// 0xfffffff007ff7cbc: adrp x21, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007ff7cc0
_n51_wifi_core_code_fffffff007ff7cc0:
// 0xfffffff007ff7cc0: add x21, x21, #0x890
adrp x21, _n51_wifi_core_data_fffffff0088e4890@GOTPAGE
ldr x21, [x21, _n51_wifi_core_data_fffffff0088e4890@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7cc4
_n51_wifi_core_code_fffffff007ff7cc4:
// 0xfffffff007ff7cc4: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff7cc8
_n51_wifi_core_code_fffffff007ff7cc8:
// 0xfffffff007ff7cc8: bl #0xfffffff007bdc960
bl __ZN8OSObjectC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff7ccc
_n51_wifi_core_code_fffffff007ff7ccc:
// 0xfffffff007ff7ccc: adrp x8, #0xfffffff007484000
nop
.globl _n51_wifi_core_code_fffffff007ff7cd0
_n51_wifi_core_code_fffffff007ff7cd0:
// 0xfffffff007ff7cd0: add x8, x8, #0xc60
adrp x8, _n51_wifi_core_data_fffffff007484c60@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff007484c60@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7cd4
_n51_wifi_core_code_fffffff007ff7cd4:
// 0xfffffff007ff7cd4: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff007ff7cd8
_n51_wifi_core_code_fffffff007ff7cd8:
// 0xfffffff007ff7cd8: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7cdc
_n51_wifi_core_code_fffffff007ff7cdc:
// 0xfffffff007ff7cdc: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff7ce0
_n51_wifi_core_code_fffffff007ff7ce0:
// 0xfffffff007ff7ce0: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff007ff7ce4
_n51_wifi_core_code_fffffff007ff7ce4:
// 0xfffffff007ff7ce4: str x20, [x19, #0xaa0]
str x20, [x19, #2752]
.globl _n51_wifi_core_code_fffffff007ff7ce8
_n51_wifi_core_code_fffffff007ff7ce8:
// 0xfffffff007ff7ce8: cbz x20, #0xfffffff007ff8408
cbz x20, _n51_wifi_core_code_fffffff007ff8408
.globl _n51_wifi_core_code_fffffff007ff7cec
_n51_wifi_core_code_fffffff007ff7cec:
// 0xfffffff007ff7cec: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff7cf0
_n51_wifi_core_code_fffffff007ff7cf0:
// 0xfffffff007ff7cf0: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff007ff7cf4
_n51_wifi_core_code_fffffff007ff7cf4:
// 0xfffffff007ff7cf4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff7cf8
_n51_wifi_core_code_fffffff007ff7cf8:
// 0xfffffff007ff7cf8: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff7cfc
_n51_wifi_core_code_fffffff007ff7cfc:
// 0xfffffff007ff7cfc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7d00
_n51_wifi_core_code_fffffff007ff7d00:
// 0xfffffff007ff7d00: tbz w0, #0, #0xfffffff007ff8408
tbz w0, #0, _n51_wifi_core_code_fffffff007ff8408
.globl _n51_wifi_core_code_fffffff007ff7d04
_n51_wifi_core_code_fffffff007ff7d04:
// 0xfffffff007ff7d04: mov w8, #0x1a2c
mov w8, #0x1a2c
.globl _n51_wifi_core_code_fffffff007ff7d08
_n51_wifi_core_code_fffffff007ff7d08:
// 0xfffffff007ff7d08: add x1, x19, x8
add x1, x19, x8
add x1, x1, #32
.globl _n51_wifi_core_code_fffffff007ff7d0c
_n51_wifi_core_code_fffffff007ff7d0c:
// 0xfffffff007ff7d0c: mov w0, #0x20
mov w0, #0x20
.globl _n51_wifi_core_code_fffffff007ff7d10
_n51_wifi_core_code_fffffff007ff7d10:
// 0xfffffff007ff7d10: bl #0xfffffff007bd7e0c
bl _OSBitOrAtomic
.globl _n51_wifi_core_code_fffffff007ff7d14
_n51_wifi_core_code_fffffff007ff7d14:
// 0xfffffff007ff7d14: str wzr, [x19, #0x1a30]
str wzr, [x19, #6736]
.globl _n51_wifi_core_code_fffffff007ff7d18
_n51_wifi_core_code_fffffff007ff7d18:
// 0xfffffff007ff7d18: str wzr, [x19, #0xab0]
str wzr, [x19, #2768]
.globl _n51_wifi_core_code_fffffff007ff7d1c
_n51_wifi_core_code_fffffff007ff7d1c:
// 0xfffffff007ff7d1c: mov w8, #0x165c
mov w8, #0x165c
.globl _n51_wifi_core_code_fffffff007ff7d20
_n51_wifi_core_code_fffffff007ff7d20:
// 0xfffffff007ff7d20: strb wzr, [x19, x8]
add x8, x8, #32
strb wzr, [x19, x8]
sub x8, x8, #32
.globl _n51_wifi_core_code_fffffff007ff7d24
_n51_wifi_core_code_fffffff007ff7d24:
// 0xfffffff007ff7d24: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff007ff7d28
_n51_wifi_core_code_fffffff007ff7d28:
// 0xfffffff007ff7d28: str w8, [x19, #0xe24]
str w8, [x19, #3652]
.globl _n51_wifi_core_code_fffffff007ff7d2c
_n51_wifi_core_code_fffffff007ff7d2c:
// 0xfffffff007ff7d2c: mov w1, #0x40
mov w1, #0x40
.globl _n51_wifi_core_code_fffffff007ff7d30
_n51_wifi_core_code_fffffff007ff7d30:
// 0xfffffff007ff7d30: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff7d34
_n51_wifi_core_code_fffffff007ff7d34:
// 0xfffffff007ff7d34: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff007ff7d38
_n51_wifi_core_code_fffffff007ff7d38:
// 0xfffffff007ff7d38: bl #0xfffffff00804e968
bl _n51_wifi_core_code_fffffff00804e968
.globl _n51_wifi_core_code_fffffff007ff7d3c
_n51_wifi_core_code_fffffff007ff7d3c:
// 0xfffffff007ff7d3c: str x0, [x19, #0x1b78]
str x0, [x19, #7064]
.globl _n51_wifi_core_code_fffffff007ff7d40
_n51_wifi_core_code_fffffff007ff7d40:
// 0xfffffff007ff7d40: mov w1, #0x40
mov w1, #0x40
.globl _n51_wifi_core_code_fffffff007ff7d44
_n51_wifi_core_code_fffffff007ff7d44:
// 0xfffffff007ff7d44: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff7d48
_n51_wifi_core_code_fffffff007ff7d48:
// 0xfffffff007ff7d48: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff007ff7d4c
_n51_wifi_core_code_fffffff007ff7d4c:
// 0xfffffff007ff7d4c: bl #0xfffffff00804e968
bl _n51_wifi_core_code_fffffff00804e968
.globl _n51_wifi_core_code_fffffff007ff7d50
_n51_wifi_core_code_fffffff007ff7d50:
// 0xfffffff007ff7d50: str x0, [x19, #0x1b80]
str x0, [x19, #7072]
.globl _n51_wifi_core_code_fffffff007ff7d54
_n51_wifi_core_code_fffffff007ff7d54:
// 0xfffffff007ff7d54: mov w1, #0x40
mov w1, #0x40
.globl _n51_wifi_core_code_fffffff007ff7d58
_n51_wifi_core_code_fffffff007ff7d58:
// 0xfffffff007ff7d58: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff7d5c
_n51_wifi_core_code_fffffff007ff7d5c:
// 0xfffffff007ff7d5c: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff007ff7d60
_n51_wifi_core_code_fffffff007ff7d60:
// 0xfffffff007ff7d60: bl #0xfffffff00804e968
bl _n51_wifi_core_code_fffffff00804e968
.globl _n51_wifi_core_code_fffffff007ff7d64
_n51_wifi_core_code_fffffff007ff7d64:
// 0xfffffff007ff7d64: str x0, [x19, #0x1b88]
str x0, [x19, #7080]
.globl _n51_wifi_core_code_fffffff007ff7d68
_n51_wifi_core_code_fffffff007ff7d68:
// 0xfffffff007ff7d68: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7d6c
_n51_wifi_core_code_fffffff007ff7d6c:
// 0xfffffff007ff7d6c: bl #0xfffffff00805cb84
bl _n51_wifi_core_code_fffffff00805cb84
.globl _n51_wifi_core_code_fffffff007ff7d70
_n51_wifi_core_code_fffffff007ff7d70:
// 0xfffffff007ff7d70: str x0, [x19, #0x1dc0]
str x0, [x19, #7648]
.globl _n51_wifi_core_code_fffffff007ff7d74
_n51_wifi_core_code_fffffff007ff7d74:
// 0xfffffff007ff7d74: adrp x8, #0xfffffff0087ca000
nop
.globl _n51_wifi_core_code_fffffff007ff7d78
_n51_wifi_core_code_fffffff007ff7d78:
// 0xfffffff007ff7d78: ldr x2, [x8, #0x140]
adrp x2, L_n51_core_startup_string_fffffff00723caf0@PAGE
add x2, x2, L_n51_core_startup_string_fffffff00723caf0@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7d7c
_n51_wifi_core_code_fffffff007ff7d7c:
// 0xfffffff007ff7d7c: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7d80
_n51_wifi_core_code_fffffff007ff7d80:
// 0xfffffff007ff7d80: ldr x8, [x8, #0xc8]
ldr x8, [x8, #208]
.globl _n51_wifi_core_code_fffffff007ff7d84
_n51_wifi_core_code_fffffff007ff7d84:
// 0xfffffff007ff7d84: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff7d88
_n51_wifi_core_code_fffffff007ff7d88:
// 0xfffffff007ff7d88: add x1, x1, #0x3c2
adrp x1, L_n51_core_startup_string_fffffff0072463c2@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072463c2@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7d8c
_n51_wifi_core_code_fffffff007ff7d8c:
// 0xfffffff007ff7d8c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7d90
_n51_wifi_core_code_fffffff007ff7d90:
// 0xfffffff007ff7d90: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7d94
_n51_wifi_core_code_fffffff007ff7d94:
// 0xfffffff007ff7d94: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7d98
_n51_wifi_core_code_fffffff007ff7d98:
// 0xfffffff007ff7d98: ldr x8, [x8, #0xc8]
ldr x8, [x8, #208]
.globl _n51_wifi_core_code_fffffff007ff7d9c
_n51_wifi_core_code_fffffff007ff7d9c:
// 0xfffffff007ff7d9c: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff7da0
_n51_wifi_core_code_fffffff007ff7da0:
// 0xfffffff007ff7da0: add x1, x1, #0x3d8
adrp x1, L_n51_core_startup_string_fffffff0072463d8@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072463d8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7da4
_n51_wifi_core_code_fffffff007ff7da4:
// 0xfffffff007ff7da4: adrp x2, #0xfffffff00723f000
nop
.globl _n51_wifi_core_code_fffffff007ff7da8
_n51_wifi_core_code_fffffff007ff7da8:
// 0xfffffff007ff7da8: add x2, x2, #0xfb6
adrp x2, L_n51_core_startup_string_fffffff00723ffb6@PAGE
add x2, x2, L_n51_core_startup_string_fffffff00723ffb6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7dac
_n51_wifi_core_code_fffffff007ff7dac:
// 0xfffffff007ff7dac: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7db0
_n51_wifi_core_code_fffffff007ff7db0:
// 0xfffffff007ff7db0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7db4
_n51_wifi_core_code_fffffff007ff7db4:
// 0xfffffff007ff7db4: adrp x8, #0xfffffff0087ca000
nop
.globl _n51_wifi_core_code_fffffff007ff7db8
_n51_wifi_core_code_fffffff007ff7db8:
// 0xfffffff007ff7db8: ldr x2, [x8, #0x148]
adrp x2, L_n51_core_startup_string_fffffff00723cb03@PAGE
add x2, x2, L_n51_core_startup_string_fffffff00723cb03@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7dbc
_n51_wifi_core_code_fffffff007ff7dbc:
// 0xfffffff007ff7dbc: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7dc0
_n51_wifi_core_code_fffffff007ff7dc0:
// 0xfffffff007ff7dc0: ldr x8, [x8, #0xc8]
ldr x8, [x8, #208]
.globl _n51_wifi_core_code_fffffff007ff7dc4
_n51_wifi_core_code_fffffff007ff7dc4:
// 0xfffffff007ff7dc4: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff7dc8
_n51_wifi_core_code_fffffff007ff7dc8:
// 0xfffffff007ff7dc8: add x1, x1, #0x3f1
adrp x1, L_n51_core_startup_string_fffffff0072463f1@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072463f1@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7dcc
_n51_wifi_core_code_fffffff007ff7dcc:
// 0xfffffff007ff7dcc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7dd0
_n51_wifi_core_code_fffffff007ff7dd0:
// 0xfffffff007ff7dd0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7dd4
_n51_wifi_core_code_fffffff007ff7dd4:
// 0xfffffff007ff7dd4: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7dd8
_n51_wifi_core_code_fffffff007ff7dd8:
// 0xfffffff007ff7dd8: ldr x8, [x8, #0xc8]
ldr x8, [x8, #208]
.globl _n51_wifi_core_code_fffffff007ff7ddc
_n51_wifi_core_code_fffffff007ff7ddc:
// 0xfffffff007ff7ddc: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff7de0
_n51_wifi_core_code_fffffff007ff7de0:
// 0xfffffff007ff7de0: add x1, x1, #0x408
adrp x1, L_n51_core_startup_string_fffffff007246408@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246408@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7de4
_n51_wifi_core_code_fffffff007ff7de4:
// 0xfffffff007ff7de4: adrp x2, #0xfffffff00723f000
nop
.globl _n51_wifi_core_code_fffffff007ff7de8
_n51_wifi_core_code_fffffff007ff7de8:
// 0xfffffff007ff7de8: add x2, x2, #0xfcb
adrp x2, L_n51_core_startup_string_fffffff00723ffcb@PAGE
add x2, x2, L_n51_core_startup_string_fffffff00723ffcb@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7dec
_n51_wifi_core_code_fffffff007ff7dec:
// 0xfffffff007ff7dec: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7df0
_n51_wifi_core_code_fffffff007ff7df0:
// 0xfffffff007ff7df0: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7df4
_n51_wifi_core_code_fffffff007ff7df4:
// 0xfffffff007ff7df4: bl #0xfffffff00775ecf8
bl _mach_absolute_time
.globl _n51_wifi_core_code_fffffff007ff7df8
_n51_wifi_core_code_fffffff007ff7df8:
// 0xfffffff007ff7df8: str x0, [x19, #0x428]
str x0, [x19, #1096]
.globl _n51_wifi_core_code_fffffff007ff7dfc
_n51_wifi_core_code_fffffff007ff7dfc:
// 0xfffffff007ff7dfc: str wzr, [x19, #0x430]
str wzr, [x19, #1104]
.globl _n51_wifi_core_code_fffffff007ff7e00
_n51_wifi_core_code_fffffff007ff7e00:
// 0xfffffff007ff7e00: ldr x8, [x19, #0x1b98]
ldr x8, [x19, #7096]
.globl _n51_wifi_core_code_fffffff007ff7e04
_n51_wifi_core_code_fffffff007ff7e04:
// 0xfffffff007ff7e04: cbz x8, #0xfffffff007ff8438
cbz x8, _n51_wifi_core_code_fffffff007ff8438
.globl _n51_wifi_core_code_fffffff007ff7e08
_n51_wifi_core_code_fffffff007ff7e08:
// 0xfffffff007ff7e08: str wzr, [x8, #0x1f4]
str wzr, [x8, #0x1f4]
.globl _n51_wifi_core_code_fffffff007ff7e0c
_n51_wifi_core_code_fffffff007ff7e0c:
// 0xfffffff007ff7e0c: adr x1, #0xfffffff00801ca94
adrp x1, _n51_wifi_core_code_fffffff00801ca94@GOTPAGE
ldr x1, [x1, _n51_wifi_core_code_fffffff00801ca94@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7e10
_n51_wifi_core_code_fffffff007ff7e10:
// 0xfffffff007ff7e10: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7e14
_n51_wifi_core_code_fffffff007ff7e14:
// 0xfffffff007ff7e14: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7e18
_n51_wifi_core_code_fffffff007ff7e18:
// 0xfffffff007ff7e18: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7e1c
_n51_wifi_core_code_fffffff007ff7e1c:
// 0xfffffff007ff7e1c: bl #0xfffffff007bd8c2c
bl __ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm
.globl _n51_wifi_core_code_fffffff007ff7e20
_n51_wifi_core_code_fffffff007ff7e20:
// 0xfffffff007ff7e20: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff7e24
_n51_wifi_core_code_fffffff007ff7e24:
// 0xfffffff007ff7e24: mov x2, #0
mov x2, #0
.globl _n51_wifi_core_code_fffffff007ff7e28
_n51_wifi_core_code_fffffff007ff7e28:
// 0xfffffff007ff7e28: bl #0xfffffff007cdd838
bl _registerPrioritySleepWakeInterest
.globl _n51_wifi_core_code_fffffff007ff7e2c
_n51_wifi_core_code_fffffff007ff7e2c:
// 0xfffffff007ff7e2c: str x0, [x19, #0xd30]
str x0, [x19, #3408]
.globl _n51_wifi_core_code_fffffff007ff7e30
_n51_wifi_core_code_fffffff007ff7e30:
// 0xfffffff007ff7e30: cbz x0, #0xfffffff007ff849c
cbz x0, _n51_wifi_core_code_fffffff007ff849c
.globl _n51_wifi_core_code_fffffff007ff7e34
_n51_wifi_core_code_fffffff007ff7e34:
// 0xfffffff007ff7e34: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7e38
_n51_wifi_core_code_fffffff007ff7e38:
// 0xfffffff007ff7e38: bl #0xfffffff008008a10
bl _n51_wifi_core_code_fffffff008008a10
.globl _n51_wifi_core_code_fffffff007ff7e3c
_n51_wifi_core_code_fffffff007ff7e3c:
// 0xfffffff007ff7e3c: mov w8, #0x16a0
mov w8, #0x16a0
.globl _n51_wifi_core_code_fffffff007ff7e40
_n51_wifi_core_code_fffffff007ff7e40:
// 0xfffffff007ff7e40: add x20, x19, x8
add x20, x19, x8
add x20, x20, #32
.globl _n51_wifi_core_code_fffffff007ff7e44
_n51_wifi_core_code_fffffff007ff7e44:
// 0xfffffff007ff7e44: mov w8, #2
mov w8, #2
.globl _n51_wifi_core_code_fffffff007ff7e48
_n51_wifi_core_code_fffffff007ff7e48:
// 0xfffffff007ff7e48: str w8, [x19, #0x16a0]
str w8, [x19, #5824]
.globl _n51_wifi_core_code_fffffff007ff7e4c
_n51_wifi_core_code_fffffff007ff7e4c:
// 0xfffffff007ff7e4c: ldr x0, [x19, #0xa10]
ldr x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff7e50
_n51_wifi_core_code_fffffff007ff7e50:
// 0xfffffff007ff7e50: adrp x8, #0xfffffff0088dd000
nop
.globl _n51_wifi_core_code_fffffff007ff7e54
_n51_wifi_core_code_fffffff007ff7e54:
// 0xfffffff007ff7e54: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7e58
_n51_wifi_core_code_fffffff007ff7e58:
// 0xfffffff007ff7e58: ldr x2, [x8, #0x190]
adrp x8, _gIOServicePlane@GOTPAGE
ldr x8, [x8, _gIOServicePlane@GOTPAGEOFF]
ldr x2, [x8]
.globl _n51_wifi_core_code_fffffff007ff7e5c
_n51_wifi_core_code_fffffff007ff7e5c:
// 0xfffffff007ff7e5c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7e60
_n51_wifi_core_code_fffffff007ff7e60:
// 0xfffffff007ff7e60: ldr x8, [x8, #0x128]
ldr x8, [x8, #304]
.globl _n51_wifi_core_code_fffffff007ff7e64
_n51_wifi_core_code_fffffff007ff7e64:
// 0xfffffff007ff7e64: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff7e68
_n51_wifi_core_code_fffffff007ff7e68:
// 0xfffffff007ff7e68: add x1, x1, #0x4d5
adrp x1, L_n51_core_startup_string_fffffff0072464d5@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072464d5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7e6c
_n51_wifi_core_code_fffffff007ff7e6c:
// 0xfffffff007ff7e6c: mov w3, #3
mov w3, #3
.globl _n51_wifi_core_code_fffffff007ff7e70
_n51_wifi_core_code_fffffff007ff7e70:
// 0xfffffff007ff7e70: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7e74
_n51_wifi_core_code_fffffff007ff7e74:
// 0xfffffff007ff7e74: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff7e78
_n51_wifi_core_code_fffffff007ff7e78:
// 0xfffffff007ff7e78: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff7e7c
_n51_wifi_core_code_fffffff007ff7e7c:
// 0xfffffff007ff7e7c: ldr x1, [x8, #0x928]
adrp x1, __ZN6OSData10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN6OSData10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff7e80
_n51_wifi_core_code_fffffff007ff7e80:
// 0xfffffff007ff7e80: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff7e84
_n51_wifi_core_code_fffffff007ff7e84:
// 0xfffffff007ff7e84: cbz x0, #0xfffffff007ff7ec4
cbz x0, _n51_wifi_core_code_fffffff007ff7ec4
.globl _n51_wifi_core_code_fffffff007ff7e88
_n51_wifi_core_code_fffffff007ff7e88:
// 0xfffffff007ff7e88: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007ff7e8c
_n51_wifi_core_code_fffffff007ff7e8c:
// 0xfffffff007ff7e8c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7e90
_n51_wifi_core_code_fffffff007ff7e90:
// 0xfffffff007ff7e90: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff007ff7e94
_n51_wifi_core_code_fffffff007ff7e94:
// 0xfffffff007ff7e94: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff7e98
_n51_wifi_core_code_fffffff007ff7e98:
// 0xfffffff007ff7e98: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff7e9c
_n51_wifi_core_code_fffffff007ff7e9c:
// 0xfffffff007ff7e9c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7ea0
_n51_wifi_core_code_fffffff007ff7ea0:
// 0xfffffff007ff7ea0: cbz x0, #0xfffffff007ff7ec4
cbz x0, _n51_wifi_core_code_fffffff007ff7ec4
.globl _n51_wifi_core_code_fffffff007ff7ea4
_n51_wifi_core_code_fffffff007ff7ea4:
// 0xfffffff007ff7ea4: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff7ea8
_n51_wifi_core_code_fffffff007ff7ea8:
// 0xfffffff007ff7ea8: ldr x8, [x8, #0xd8]
ldr x8, [x8, #224]
.globl _n51_wifi_core_code_fffffff007ff7eac
_n51_wifi_core_code_fffffff007ff7eac:
// 0xfffffff007ff7eac: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff7eb0
_n51_wifi_core_code_fffffff007ff7eb0:
// 0xfffffff007ff7eb0: mov w1, #0
mov w1, #0
.globl _n51_wifi_core_code_fffffff007ff7eb4
_n51_wifi_core_code_fffffff007ff7eb4:
// 0xfffffff007ff7eb4: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff7eb8
_n51_wifi_core_code_fffffff007ff7eb8:
// 0xfffffff007ff7eb8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7ebc
_n51_wifi_core_code_fffffff007ff7ebc:
// 0xfffffff007ff7ebc: ldr w8, [x0]
ldr w8, [x0]
.globl _n51_wifi_core_code_fffffff007ff7ec0
_n51_wifi_core_code_fffffff007ff7ec0:
// 0xfffffff007ff7ec0: str w8, [x20]
str w8, [x20]
.globl _n51_wifi_core_code_fffffff007ff7ec4
_n51_wifi_core_code_fffffff007ff7ec4:
// 0xfffffff007ff7ec4: adrp x0, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff7ec8
_n51_wifi_core_code_fffffff007ff7ec8:
// 0xfffffff007ff7ec8: add x0, x0, #0x4d5
adrp x0, L_n51_core_startup_string_fffffff0072464d5@PAGE
add x0, x0, L_n51_core_startup_string_fffffff0072464d5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7ecc
_n51_wifi_core_code_fffffff007ff7ecc:
// 0xfffffff007ff7ecc: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007ff7ed0
_n51_wifi_core_code_fffffff007ff7ed0:
// 0xfffffff007ff7ed0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff7ed4
_n51_wifi_core_code_fffffff007ff7ed4:
// 0xfffffff007ff7ed4: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff007ff7ed8
_n51_wifi_core_code_fffffff007ff7ed8:
// 0xfffffff007ff7ed8: ldr x0, [x19, #0x1b98]
ldr x0, [x19, #7096]
.globl _n51_wifi_core_code_fffffff007ff7edc
_n51_wifi_core_code_fffffff007ff7edc:
// 0xfffffff007ff7edc: mov w1, #3
mov w1, #3
.globl _n51_wifi_core_code_fffffff007ff7ee0
_n51_wifi_core_code_fffffff007ff7ee0:
// 0xfffffff007ff7ee0: bl #0xfffffff007d1a3c8
bl _n51_wifi_native_interface_set_expansion280
.globl _n51_wifi_core_code_fffffff007ff7ee4
_n51_wifi_core_code_fffffff007ff7ee4:
// 0xfffffff007ff7ee4: ldr x8, [x19, #0xa78]
ldr x8, [x19, #2712]
.globl _n51_wifi_core_code_fffffff007ff7ee8
_n51_wifi_core_code_fffffff007ff7ee8:
// 0xfffffff007ff7ee8: ldrb w8, [x8, #0x2ed]
ldrb w8, [x8, #0x2ed]
.globl _n51_wifi_core_code_fffffff007ff7eec
_n51_wifi_core_code_fffffff007ff7eec:
// 0xfffffff007ff7eec: cbz w8, #0xfffffff007ff7f28
cbz w8, _n51_wifi_core_code_fffffff007ff7f28
.globl _n51_wifi_core_code_fffffff007ff7ef0
_n51_wifi_core_code_fffffff007ff7ef0:
// 0xfffffff007ff7ef0: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7ef4
_n51_wifi_core_code_fffffff007ff7ef4:
// 0xfffffff007ff7ef4: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff007ff7ef8
_n51_wifi_core_code_fffffff007ff7ef8:
// 0xfffffff007ff7ef8: adrp x20, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff7efc
_n51_wifi_core_code_fffffff007ff7efc:
// 0xfffffff007ff7efc: add x20, x20, #0x4e2
adrp x20, L_n51_core_startup_string_fffffff0072464e2@PAGE
add x20, x20, L_n51_core_startup_string_fffffff0072464e2@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7f00
_n51_wifi_core_code_fffffff007ff7f00:
// 0xfffffff007ff7f00: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff7f04
_n51_wifi_core_code_fffffff007ff7f04:
// 0xfffffff007ff7f04: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7f08
_n51_wifi_core_code_fffffff007ff7f08:
// 0xfffffff007ff7f08: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff7f0c
_n51_wifi_core_code_fffffff007ff7f0c:
// 0xfffffff007ff7f0c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7f10
_n51_wifi_core_code_fffffff007ff7f10:
// 0xfffffff007ff7f10: tbnz w0, #0, #0xfffffff007ff7f28
tbnz w0, #0, _n51_wifi_core_code_fffffff007ff7f28
.globl _n51_wifi_core_code_fffffff007ff7f14
_n51_wifi_core_code_fffffff007ff7f14:
// 0xfffffff007ff7f14: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff7f18
_n51_wifi_core_code_fffffff007ff7f18:
// 0xfffffff007ff7f18: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff7f1c
_n51_wifi_core_code_fffffff007ff7f1c:
// 0xfffffff007ff7f1c: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff7f20
_n51_wifi_core_code_fffffff007ff7f20:
// 0xfffffff007ff7f20: cmp w8, #3
cmp w8, #3
.globl _n51_wifi_core_code_fffffff007ff7f24
_n51_wifi_core_code_fffffff007ff7f24:
// 0xfffffff007ff7f24: b.ge #0xfffffff007ff8680
b.ge _n51_wifi_core_code_fffffff007ff8680
.globl _n51_wifi_core_code_fffffff007ff7f28
_n51_wifi_core_code_fffffff007ff7f28:
// 0xfffffff007ff7f28: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7f2c
_n51_wifi_core_code_fffffff007ff7f2c:
// 0xfffffff007ff7f2c: bl #0xfffffff00801cae4
bl _n51_wifi_core_code_fffffff00801cae4
.globl _n51_wifi_core_code_fffffff007ff7f30
_n51_wifi_core_code_fffffff007ff7f30:
// 0xfffffff007ff7f30: cbz w0, #0xfffffff007ff7f6c
cbz w0, _n51_wifi_core_code_fffffff007ff7f6c
.globl _n51_wifi_core_code_fffffff007ff7f34
_n51_wifi_core_code_fffffff007ff7f34:
// 0xfffffff007ff7f34: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff7f38
_n51_wifi_core_code_fffffff007ff7f38:
// 0xfffffff007ff7f38: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff007ff7f3c
_n51_wifi_core_code_fffffff007ff7f3c:
// 0xfffffff007ff7f3c: adrp x20, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff7f40
_n51_wifi_core_code_fffffff007ff7f40:
// 0xfffffff007ff7f40: add x20, x20, #0x525
adrp x20, L_n51_core_startup_string_fffffff007246525@PAGE
add x20, x20, L_n51_core_startup_string_fffffff007246525@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7f44
_n51_wifi_core_code_fffffff007ff7f44:
// 0xfffffff007ff7f44: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff7f48
_n51_wifi_core_code_fffffff007ff7f48:
// 0xfffffff007ff7f48: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7f4c
_n51_wifi_core_code_fffffff007ff7f4c:
// 0xfffffff007ff7f4c: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff7f50
_n51_wifi_core_code_fffffff007ff7f50:
// 0xfffffff007ff7f50: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff7f54
_n51_wifi_core_code_fffffff007ff7f54:
// 0xfffffff007ff7f54: tbnz w0, #0, #0xfffffff007ff7f6c
tbnz w0, #0, _n51_wifi_core_code_fffffff007ff7f6c
.globl _n51_wifi_core_code_fffffff007ff7f58
_n51_wifi_core_code_fffffff007ff7f58:
// 0xfffffff007ff7f58: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff7f5c
_n51_wifi_core_code_fffffff007ff7f5c:
// 0xfffffff007ff7f5c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff7f60
_n51_wifi_core_code_fffffff007ff7f60:
// 0xfffffff007ff7f60: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff7f64
_n51_wifi_core_code_fffffff007ff7f64:
// 0xfffffff007ff7f64: cmp w8, #3
cmp w8, #3
.globl _n51_wifi_core_code_fffffff007ff7f68
_n51_wifi_core_code_fffffff007ff7f68:
// 0xfffffff007ff7f68: b.ge #0xfffffff007ff86a4
b.ge _n51_wifi_core_code_fffffff007ff86a4
.globl _n51_wifi_core_code_fffffff007ff7f6c
_n51_wifi_core_code_fffffff007ff7f6c:
// 0xfffffff007ff7f6c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff7f70
_n51_wifi_core_code_fffffff007ff7f70:
// 0xfffffff007ff7f70: bl #0xfffffff00801cb2c
bl _n51_wifi_core_code_fffffff00801cb2c
.globl _n51_wifi_core_code_fffffff007ff7f74
_n51_wifi_core_code_fffffff007ff7f74:
// 0xfffffff007ff7f74: cbz w0, #0xfffffff007ff84f0
cbz w0, _n51_wifi_core_code_fffffff007ff84f0
.globl _n51_wifi_core_code_fffffff007ff7f78
_n51_wifi_core_code_fffffff007ff7f78:
// 0xfffffff007ff7f78: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff7f7c
_n51_wifi_core_code_fffffff007ff7f7c:
// 0xfffffff007ff7f7c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff7f80
_n51_wifi_core_code_fffffff007ff7f80:
// 0xfffffff007ff7f80: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff7f84
_n51_wifi_core_code_fffffff007ff7f84:
// 0xfffffff007ff7f84: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff7f88
_n51_wifi_core_code_fffffff007ff7f88:
// 0xfffffff007ff7f88: b.lt #0xfffffff007ff7730
b.lt _n51_wifi_core_code_fffffff007ff7730
.globl _n51_wifi_core_code_fffffff007ff7f8c
_n51_wifi_core_code_fffffff007ff7f8c:
// 0xfffffff007ff7f8c: mov w8, #0x494
mov w8, #0x494
.globl _n51_wifi_core_code_fffffff007ff7f90
_n51_wifi_core_code_fffffff007ff7f90:
// 0xfffffff007ff7f90: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff7f94
_n51_wifi_core_code_fffffff007ff7f94:
// 0xfffffff007ff7f94: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7f98
_n51_wifi_core_code_fffffff007ff7f98:
// 0xfffffff007ff7f98: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff7f9c
_n51_wifi_core_code_fffffff007ff7f9c:
// 0xfffffff007ff7f9c: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff7fa0
_n51_wifi_core_code_fffffff007ff7fa0:
// 0xfffffff007ff7fa0: add x1, x1, #0x531
adrp x1, L_n51_core_startup_string_fffffff007246531@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246531@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7fa4
_n51_wifi_core_code_fffffff007ff7fa4:
// 0xfffffff007ff7fa4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff7fa8
_n51_wifi_core_code_fffffff007ff7fa8:
// 0xfffffff007ff7fa8: b #0xfffffff007ff7730
b _n51_wifi_core_code_fffffff007ff7730
.globl _n51_wifi_core_code_fffffff007ff7fac
_n51_wifi_core_code_fffffff007ff7fac:
// 0xfffffff007ff7fac: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff7fb0
_n51_wifi_core_code_fffffff007ff7fb0:
// 0xfffffff007ff7fb0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff7fb4
_n51_wifi_core_code_fffffff007ff7fb4:
// 0xfffffff007ff7fb4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff7fb8
_n51_wifi_core_code_fffffff007ff7fb8:
// 0xfffffff007ff7fb8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff7fbc
_n51_wifi_core_code_fffffff007ff7fbc:
// 0xfffffff007ff7fbc: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff7fc0
_n51_wifi_core_code_fffffff007ff7fc0:
// 0xfffffff007ff7fc0: mov w8, #0x367
mov w8, #0x367
.globl _n51_wifi_core_code_fffffff007ff7fc4
_n51_wifi_core_code_fffffff007ff7fc4:
// 0xfffffff007ff7fc4: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff7fc8
_n51_wifi_core_code_fffffff007ff7fc8:
// 0xfffffff007ff7fc8: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7fcc
_n51_wifi_core_code_fffffff007ff7fcc:
// 0xfffffff007ff7fcc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff7fd0
_n51_wifi_core_code_fffffff007ff7fd0:
// 0xfffffff007ff7fd0: adrp x1, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff007ff7fd4
_n51_wifi_core_code_fffffff007ff7fd4:
// 0xfffffff007ff7fd4: add x1, x1, #0xca5
adrp x1, L_n51_core_startup_string_fffffff00725aca5@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00725aca5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7fd8
_n51_wifi_core_code_fffffff007ff7fd8:
// 0xfffffff007ff7fd8: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff7fdc
_n51_wifi_core_code_fffffff007ff7fdc:
// 0xfffffff007ff7fdc: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff7fe0
_n51_wifi_core_code_fffffff007ff7fe0:
// 0xfffffff007ff7fe0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff7fe4
_n51_wifi_core_code_fffffff007ff7fe4:
// 0xfffffff007ff7fe4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff7fe8
_n51_wifi_core_code_fffffff007ff7fe8:
// 0xfffffff007ff7fe8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff7fec
_n51_wifi_core_code_fffffff007ff7fec:
// 0xfffffff007ff7fec: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff7ff0
_n51_wifi_core_code_fffffff007ff7ff0:
// 0xfffffff007ff7ff0: mov w8, #0x36e
mov w8, #0x36e
.globl _n51_wifi_core_code_fffffff007ff7ff4
_n51_wifi_core_code_fffffff007ff7ff4:
// 0xfffffff007ff7ff4: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff7ff8
_n51_wifi_core_code_fffffff007ff7ff8:
// 0xfffffff007ff7ff8: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff7ffc
_n51_wifi_core_code_fffffff007ff7ffc:
// 0xfffffff007ff7ffc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8000
_n51_wifi_core_code_fffffff007ff8000:
// 0xfffffff007ff8000: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8004
_n51_wifi_core_code_fffffff007ff8004:
// 0xfffffff007ff8004: add x1, x1, #0xfbc
adrp x1, L_n51_core_startup_string_fffffff007245fbc@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245fbc@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8008
_n51_wifi_core_code_fffffff007ff8008:
// 0xfffffff007ff8008: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff800c
_n51_wifi_core_code_fffffff007ff800c:
// 0xfffffff007ff800c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8010
_n51_wifi_core_code_fffffff007ff8010:
// 0xfffffff007ff8010: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8014
_n51_wifi_core_code_fffffff007ff8014:
// 0xfffffff007ff8014: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8018
_n51_wifi_core_code_fffffff007ff8018:
// 0xfffffff007ff8018: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff801c
_n51_wifi_core_code_fffffff007ff801c:
// 0xfffffff007ff801c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8020
_n51_wifi_core_code_fffffff007ff8020:
// 0xfffffff007ff8020: mov w8, #0x381
mov w8, #0x381
.globl _n51_wifi_core_code_fffffff007ff8024
_n51_wifi_core_code_fffffff007ff8024:
// 0xfffffff007ff8024: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8028
_n51_wifi_core_code_fffffff007ff8028:
// 0xfffffff007ff8028: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff802c
_n51_wifi_core_code_fffffff007ff802c:
// 0xfffffff007ff802c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8030
_n51_wifi_core_code_fffffff007ff8030:
// 0xfffffff007ff8030: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8034
_n51_wifi_core_code_fffffff007ff8034:
// 0xfffffff007ff8034: add x1, x1, #0xfe0
adrp x1, L_n51_core_startup_string_fffffff007245fe0@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245fe0@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8038
_n51_wifi_core_code_fffffff007ff8038:
// 0xfffffff007ff8038: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff803c
_n51_wifi_core_code_fffffff007ff803c:
// 0xfffffff007ff803c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8040
_n51_wifi_core_code_fffffff007ff8040:
// 0xfffffff007ff8040: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8044
_n51_wifi_core_code_fffffff007ff8044:
// 0xfffffff007ff8044: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8048
_n51_wifi_core_code_fffffff007ff8048:
// 0xfffffff007ff8048: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff804c
_n51_wifi_core_code_fffffff007ff804c:
// 0xfffffff007ff804c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8050
_n51_wifi_core_code_fffffff007ff8050:
// 0xfffffff007ff8050: mov w8, #0x38a
mov w8, #0x38a
.globl _n51_wifi_core_code_fffffff007ff8054
_n51_wifi_core_code_fffffff007ff8054:
// 0xfffffff007ff8054: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8058
_n51_wifi_core_code_fffffff007ff8058:
// 0xfffffff007ff8058: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff805c
_n51_wifi_core_code_fffffff007ff805c:
// 0xfffffff007ff805c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8060
_n51_wifi_core_code_fffffff007ff8060:
// 0xfffffff007ff8060: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8064
_n51_wifi_core_code_fffffff007ff8064:
// 0xfffffff007ff8064: add x1, x1, #0x13
adrp x1, L_n51_core_startup_string_fffffff007246013@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246013@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8068
_n51_wifi_core_code_fffffff007ff8068:
// 0xfffffff007ff8068: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff806c
_n51_wifi_core_code_fffffff007ff806c:
// 0xfffffff007ff806c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8070
_n51_wifi_core_code_fffffff007ff8070:
// 0xfffffff007ff8070: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8074
_n51_wifi_core_code_fffffff007ff8074:
// 0xfffffff007ff8074: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8078
_n51_wifi_core_code_fffffff007ff8078:
// 0xfffffff007ff8078: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff807c
_n51_wifi_core_code_fffffff007ff807c:
// 0xfffffff007ff807c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8080
_n51_wifi_core_code_fffffff007ff8080:
// 0xfffffff007ff8080: mov w8, #0x394
mov w8, #0x394
.globl _n51_wifi_core_code_fffffff007ff8084
_n51_wifi_core_code_fffffff007ff8084:
// 0xfffffff007ff8084: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8088
_n51_wifi_core_code_fffffff007ff8088:
// 0xfffffff007ff8088: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff808c
_n51_wifi_core_code_fffffff007ff808c:
// 0xfffffff007ff808c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8090
_n51_wifi_core_code_fffffff007ff8090:
// 0xfffffff007ff8090: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8094
_n51_wifi_core_code_fffffff007ff8094:
// 0xfffffff007ff8094: add x1, x1, #0x38
adrp x1, L_n51_core_startup_string_fffffff007246038@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246038@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8098
_n51_wifi_core_code_fffffff007ff8098:
// 0xfffffff007ff8098: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff809c
_n51_wifi_core_code_fffffff007ff809c:
// 0xfffffff007ff809c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff80a0
_n51_wifi_core_code_fffffff007ff80a0:
// 0xfffffff007ff80a0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff80a4
_n51_wifi_core_code_fffffff007ff80a4:
// 0xfffffff007ff80a4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff80a8
_n51_wifi_core_code_fffffff007ff80a8:
// 0xfffffff007ff80a8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff80ac
_n51_wifi_core_code_fffffff007ff80ac:
// 0xfffffff007ff80ac: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff80b0
_n51_wifi_core_code_fffffff007ff80b0:
// 0xfffffff007ff80b0: mov w8, #0x39e
mov w8, #0x39e
.globl _n51_wifi_core_code_fffffff007ff80b4
_n51_wifi_core_code_fffffff007ff80b4:
// 0xfffffff007ff80b4: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff80b8
_n51_wifi_core_code_fffffff007ff80b8:
// 0xfffffff007ff80b8: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff80bc
_n51_wifi_core_code_fffffff007ff80bc:
// 0xfffffff007ff80bc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff80c0
_n51_wifi_core_code_fffffff007ff80c0:
// 0xfffffff007ff80c0: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff80c4
_n51_wifi_core_code_fffffff007ff80c4:
// 0xfffffff007ff80c4: add x1, x1, #0x64
adrp x1, L_n51_core_startup_string_fffffff007246064@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246064@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff80c8
_n51_wifi_core_code_fffffff007ff80c8:
// 0xfffffff007ff80c8: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff80cc
_n51_wifi_core_code_fffffff007ff80cc:
// 0xfffffff007ff80cc: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff80d0
_n51_wifi_core_code_fffffff007ff80d0:
// 0xfffffff007ff80d0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff80d4
_n51_wifi_core_code_fffffff007ff80d4:
// 0xfffffff007ff80d4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff80d8
_n51_wifi_core_code_fffffff007ff80d8:
// 0xfffffff007ff80d8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff80dc
_n51_wifi_core_code_fffffff007ff80dc:
// 0xfffffff007ff80dc: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff80e0
_n51_wifi_core_code_fffffff007ff80e0:
// 0xfffffff007ff80e0: mov w8, #0x3a8
mov w8, #0x3a8
.globl _n51_wifi_core_code_fffffff007ff80e4
_n51_wifi_core_code_fffffff007ff80e4:
// 0xfffffff007ff80e4: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff80e8
_n51_wifi_core_code_fffffff007ff80e8:
// 0xfffffff007ff80e8: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff80ec
_n51_wifi_core_code_fffffff007ff80ec:
// 0xfffffff007ff80ec: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff80f0
_n51_wifi_core_code_fffffff007ff80f0:
// 0xfffffff007ff80f0: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff80f4
_n51_wifi_core_code_fffffff007ff80f4:
// 0xfffffff007ff80f4: add x1, x1, #0x91
adrp x1, L_n51_core_startup_string_fffffff007246091@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246091@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff80f8
_n51_wifi_core_code_fffffff007ff80f8:
// 0xfffffff007ff80f8: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff80fc
_n51_wifi_core_code_fffffff007ff80fc:
// 0xfffffff007ff80fc: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8100
_n51_wifi_core_code_fffffff007ff8100:
// 0xfffffff007ff8100: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8104
_n51_wifi_core_code_fffffff007ff8104:
// 0xfffffff007ff8104: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8108
_n51_wifi_core_code_fffffff007ff8108:
// 0xfffffff007ff8108: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff810c
_n51_wifi_core_code_fffffff007ff810c:
// 0xfffffff007ff810c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8110
_n51_wifi_core_code_fffffff007ff8110:
// 0xfffffff007ff8110: mov w8, #0x3b0
mov w8, #0x3b0
.globl _n51_wifi_core_code_fffffff007ff8114
_n51_wifi_core_code_fffffff007ff8114:
// 0xfffffff007ff8114: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8118
_n51_wifi_core_code_fffffff007ff8118:
// 0xfffffff007ff8118: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff811c
_n51_wifi_core_code_fffffff007ff811c:
// 0xfffffff007ff811c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8120
_n51_wifi_core_code_fffffff007ff8120:
// 0xfffffff007ff8120: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8124
_n51_wifi_core_code_fffffff007ff8124:
// 0xfffffff007ff8124: add x1, x1, #0xc7
adrp x1, L_n51_core_startup_string_fffffff0072460c7@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072460c7@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8128
_n51_wifi_core_code_fffffff007ff8128:
// 0xfffffff007ff8128: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff812c
_n51_wifi_core_code_fffffff007ff812c:
// 0xfffffff007ff812c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8130
_n51_wifi_core_code_fffffff007ff8130:
// 0xfffffff007ff8130: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8134
_n51_wifi_core_code_fffffff007ff8134:
// 0xfffffff007ff8134: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8138
_n51_wifi_core_code_fffffff007ff8138:
// 0xfffffff007ff8138: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff813c
_n51_wifi_core_code_fffffff007ff813c:
// 0xfffffff007ff813c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8140
_n51_wifi_core_code_fffffff007ff8140:
// 0xfffffff007ff8140: mov w8, #0x3b8
mov w8, #0x3b8
.globl _n51_wifi_core_code_fffffff007ff8144
_n51_wifi_core_code_fffffff007ff8144:
// 0xfffffff007ff8144: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8148
_n51_wifi_core_code_fffffff007ff8148:
// 0xfffffff007ff8148: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff814c
_n51_wifi_core_code_fffffff007ff814c:
// 0xfffffff007ff814c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8150
_n51_wifi_core_code_fffffff007ff8150:
// 0xfffffff007ff8150: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8154
_n51_wifi_core_code_fffffff007ff8154:
// 0xfffffff007ff8154: add x1, x1, #0xf2
adrp x1, L_n51_core_startup_string_fffffff0072460f2@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072460f2@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8158
_n51_wifi_core_code_fffffff007ff8158:
// 0xfffffff007ff8158: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff815c
_n51_wifi_core_code_fffffff007ff815c:
// 0xfffffff007ff815c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8160
_n51_wifi_core_code_fffffff007ff8160:
// 0xfffffff007ff8160: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8164
_n51_wifi_core_code_fffffff007ff8164:
// 0xfffffff007ff8164: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8168
_n51_wifi_core_code_fffffff007ff8168:
// 0xfffffff007ff8168: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff816c
_n51_wifi_core_code_fffffff007ff816c:
// 0xfffffff007ff816c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8170
_n51_wifi_core_code_fffffff007ff8170:
// 0xfffffff007ff8170: mov w8, #0x3bf
mov w8, #0x3bf
.globl _n51_wifi_core_code_fffffff007ff8174
_n51_wifi_core_code_fffffff007ff8174:
// 0xfffffff007ff8174: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8178
_n51_wifi_core_code_fffffff007ff8178:
// 0xfffffff007ff8178: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff817c
_n51_wifi_core_code_fffffff007ff817c:
// 0xfffffff007ff817c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8180
_n51_wifi_core_code_fffffff007ff8180:
// 0xfffffff007ff8180: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8184
_n51_wifi_core_code_fffffff007ff8184:
// 0xfffffff007ff8184: add x1, x1, #0x11d
adrp x1, L_n51_core_startup_string_fffffff00724611d@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724611d@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8188
_n51_wifi_core_code_fffffff007ff8188:
// 0xfffffff007ff8188: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff818c
_n51_wifi_core_code_fffffff007ff818c:
// 0xfffffff007ff818c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8190
_n51_wifi_core_code_fffffff007ff8190:
// 0xfffffff007ff8190: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8194
_n51_wifi_core_code_fffffff007ff8194:
// 0xfffffff007ff8194: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8198
_n51_wifi_core_code_fffffff007ff8198:
// 0xfffffff007ff8198: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff819c
_n51_wifi_core_code_fffffff007ff819c:
// 0xfffffff007ff819c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff81a0
_n51_wifi_core_code_fffffff007ff81a0:
// 0xfffffff007ff81a0: mov w8, #0x3c8
mov w8, #0x3c8
.globl _n51_wifi_core_code_fffffff007ff81a4
_n51_wifi_core_code_fffffff007ff81a4:
// 0xfffffff007ff81a4: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff81a8
_n51_wifi_core_code_fffffff007ff81a8:
// 0xfffffff007ff81a8: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff81ac
_n51_wifi_core_code_fffffff007ff81ac:
// 0xfffffff007ff81ac: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff81b0
_n51_wifi_core_code_fffffff007ff81b0:
// 0xfffffff007ff81b0: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff81b4
_n51_wifi_core_code_fffffff007ff81b4:
// 0xfffffff007ff81b4: add x1, x1, #0x14a
adrp x1, L_n51_core_startup_string_fffffff00724614a@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724614a@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff81b8
_n51_wifi_core_code_fffffff007ff81b8:
// 0xfffffff007ff81b8: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff81bc
_n51_wifi_core_code_fffffff007ff81bc:
// 0xfffffff007ff81bc: mov w8, #0x340
mov w8, #0x340
.globl _n51_wifi_core_code_fffffff007ff81c0
_n51_wifi_core_code_fffffff007ff81c0:
// 0xfffffff007ff81c0: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff81c4
_n51_wifi_core_code_fffffff007ff81c4:
// 0xfffffff007ff81c4: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff81c8
_n51_wifi_core_code_fffffff007ff81c8:
// 0xfffffff007ff81c8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff81cc
_n51_wifi_core_code_fffffff007ff81cc:
// 0xfffffff007ff81cc: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff81d0
_n51_wifi_core_code_fffffff007ff81d0:
// 0xfffffff007ff81d0: add x1, x1, #0xf10
adrp x1, L_n51_core_startup_string_fffffff007245f10@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245f10@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff81d4
_n51_wifi_core_code_fffffff007ff81d4:
// 0xfffffff007ff81d4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff81d8
_n51_wifi_core_code_fffffff007ff81d8:
// 0xfffffff007ff81d8: b #0xfffffff007ff76d0
b _n51_wifi_core_code_fffffff007ff76d0
.globl _n51_wifi_core_code_fffffff007ff81dc
_n51_wifi_core_code_fffffff007ff81dc:
// 0xfffffff007ff81dc: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff81e0
_n51_wifi_core_code_fffffff007ff81e0:
// 0xfffffff007ff81e0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff81e4
_n51_wifi_core_code_fffffff007ff81e4:
// 0xfffffff007ff81e4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff81e8
_n51_wifi_core_code_fffffff007ff81e8:
// 0xfffffff007ff81e8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff81ec
_n51_wifi_core_code_fffffff007ff81ec:
// 0xfffffff007ff81ec: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff81f0
_n51_wifi_core_code_fffffff007ff81f0:
// 0xfffffff007ff81f0: mov w8, #0x3d1
mov w8, #0x3d1
.globl _n51_wifi_core_code_fffffff007ff81f4
_n51_wifi_core_code_fffffff007ff81f4:
// 0xfffffff007ff81f4: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff81f8
_n51_wifi_core_code_fffffff007ff81f8:
// 0xfffffff007ff81f8: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff81fc
_n51_wifi_core_code_fffffff007ff81fc:
// 0xfffffff007ff81fc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8200
_n51_wifi_core_code_fffffff007ff8200:
// 0xfffffff007ff8200: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8204
_n51_wifi_core_code_fffffff007ff8204:
// 0xfffffff007ff8204: add x1, x1, #0x188
adrp x1, L_n51_core_startup_string_fffffff007246188@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246188@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8208
_n51_wifi_core_code_fffffff007ff8208:
// 0xfffffff007ff8208: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff820c
_n51_wifi_core_code_fffffff007ff820c:
// 0xfffffff007ff820c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8210
_n51_wifi_core_code_fffffff007ff8210:
// 0xfffffff007ff8210: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8214
_n51_wifi_core_code_fffffff007ff8214:
// 0xfffffff007ff8214: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8218
_n51_wifi_core_code_fffffff007ff8218:
// 0xfffffff007ff8218: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff821c
_n51_wifi_core_code_fffffff007ff821c:
// 0xfffffff007ff821c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8220
_n51_wifi_core_code_fffffff007ff8220:
// 0xfffffff007ff8220: mov w8, #0x3df
mov w8, #0x3df
.globl _n51_wifi_core_code_fffffff007ff8224
_n51_wifi_core_code_fffffff007ff8224:
// 0xfffffff007ff8224: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8228
_n51_wifi_core_code_fffffff007ff8228:
// 0xfffffff007ff8228: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff822c
_n51_wifi_core_code_fffffff007ff822c:
// 0xfffffff007ff822c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8230
_n51_wifi_core_code_fffffff007ff8230:
// 0xfffffff007ff8230: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8234
_n51_wifi_core_code_fffffff007ff8234:
// 0xfffffff007ff8234: add x1, x1, #0x1e8
adrp x1, L_n51_core_startup_string_fffffff0072461e8@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072461e8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8238
_n51_wifi_core_code_fffffff007ff8238:
// 0xfffffff007ff8238: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff823c
_n51_wifi_core_code_fffffff007ff823c:
// 0xfffffff007ff823c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8240
_n51_wifi_core_code_fffffff007ff8240:
// 0xfffffff007ff8240: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8244
_n51_wifi_core_code_fffffff007ff8244:
// 0xfffffff007ff8244: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8248
_n51_wifi_core_code_fffffff007ff8248:
// 0xfffffff007ff8248: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff824c
_n51_wifi_core_code_fffffff007ff824c:
// 0xfffffff007ff824c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8250
_n51_wifi_core_code_fffffff007ff8250:
// 0xfffffff007ff8250: mov w8, #0x3d8
mov w8, #0x3d8
.globl _n51_wifi_core_code_fffffff007ff8254
_n51_wifi_core_code_fffffff007ff8254:
// 0xfffffff007ff8254: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8258
_n51_wifi_core_code_fffffff007ff8258:
// 0xfffffff007ff8258: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff825c
_n51_wifi_core_code_fffffff007ff825c:
// 0xfffffff007ff825c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8260
_n51_wifi_core_code_fffffff007ff8260:
// 0xfffffff007ff8260: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8264
_n51_wifi_core_code_fffffff007ff8264:
// 0xfffffff007ff8264: add x1, x1, #0x1b9
adrp x1, L_n51_core_startup_string_fffffff0072461b9@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072461b9@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8268
_n51_wifi_core_code_fffffff007ff8268:
// 0xfffffff007ff8268: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff826c
_n51_wifi_core_code_fffffff007ff826c:
// 0xfffffff007ff826c: mov w8, #0x359
mov w8, #0x359
.globl _n51_wifi_core_code_fffffff007ff8270
_n51_wifi_core_code_fffffff007ff8270:
// 0xfffffff007ff8270: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8274
_n51_wifi_core_code_fffffff007ff8274:
// 0xfffffff007ff8274: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8278
_n51_wifi_core_code_fffffff007ff8278:
// 0xfffffff007ff8278: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff827c
_n51_wifi_core_code_fffffff007ff827c:
// 0xfffffff007ff827c: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8280
_n51_wifi_core_code_fffffff007ff8280:
// 0xfffffff007ff8280: add x1, x1, #0xf60
adrp x1, L_n51_core_startup_string_fffffff007245f60@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245f60@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8284
_n51_wifi_core_code_fffffff007ff8284:
// 0xfffffff007ff8284: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff007ff8288
_n51_wifi_core_code_fffffff007ff8288:
// 0xfffffff007ff8288: b #0xfffffff007ff7728
b _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff828c
_n51_wifi_core_code_fffffff007ff828c:
// 0xfffffff007ff828c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8290
_n51_wifi_core_code_fffffff007ff8290:
// 0xfffffff007ff8290: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8294
_n51_wifi_core_code_fffffff007ff8294:
// 0xfffffff007ff8294: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8298
_n51_wifi_core_code_fffffff007ff8298:
// 0xfffffff007ff8298: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff829c
_n51_wifi_core_code_fffffff007ff829c:
// 0xfffffff007ff829c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff82a0
_n51_wifi_core_code_fffffff007ff82a0:
// 0xfffffff007ff82a0: mov w8, #0x3e6
mov w8, #0x3e6
.globl _n51_wifi_core_code_fffffff007ff82a4
_n51_wifi_core_code_fffffff007ff82a4:
// 0xfffffff007ff82a4: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff82a8
_n51_wifi_core_code_fffffff007ff82a8:
// 0xfffffff007ff82a8: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff82ac
_n51_wifi_core_code_fffffff007ff82ac:
// 0xfffffff007ff82ac: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff82b0
_n51_wifi_core_code_fffffff007ff82b0:
// 0xfffffff007ff82b0: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff82b4
_n51_wifi_core_code_fffffff007ff82b4:
// 0xfffffff007ff82b4: add x1, x1, #0x216
adrp x1, L_n51_core_startup_string_fffffff007246216@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246216@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff82b8
_n51_wifi_core_code_fffffff007ff82b8:
// 0xfffffff007ff82b8: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff82bc
_n51_wifi_core_code_fffffff007ff82bc:
// 0xfffffff007ff82bc: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff82c0
_n51_wifi_core_code_fffffff007ff82c0:
// 0xfffffff007ff82c0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff82c4
_n51_wifi_core_code_fffffff007ff82c4:
// 0xfffffff007ff82c4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff82c8
_n51_wifi_core_code_fffffff007ff82c8:
// 0xfffffff007ff82c8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff82cc
_n51_wifi_core_code_fffffff007ff82cc:
// 0xfffffff007ff82cc: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff82d0
_n51_wifi_core_code_fffffff007ff82d0:
// 0xfffffff007ff82d0: mov w8, #0x3ee
mov w8, #0x3ee
.globl _n51_wifi_core_code_fffffff007ff82d4
_n51_wifi_core_code_fffffff007ff82d4:
// 0xfffffff007ff82d4: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff82d8
_n51_wifi_core_code_fffffff007ff82d8:
// 0xfffffff007ff82d8: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff82dc
_n51_wifi_core_code_fffffff007ff82dc:
// 0xfffffff007ff82dc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff82e0
_n51_wifi_core_code_fffffff007ff82e0:
// 0xfffffff007ff82e0: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff82e4
_n51_wifi_core_code_fffffff007ff82e4:
// 0xfffffff007ff82e4: add x1, x1, #0x24d
adrp x1, L_n51_core_startup_string_fffffff00724624d@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724624d@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff82e8
_n51_wifi_core_code_fffffff007ff82e8:
// 0xfffffff007ff82e8: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff82ec
_n51_wifi_core_code_fffffff007ff82ec:
// 0xfffffff007ff82ec: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff82f0
_n51_wifi_core_code_fffffff007ff82f0:
// 0xfffffff007ff82f0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff82f4
_n51_wifi_core_code_fffffff007ff82f4:
// 0xfffffff007ff82f4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff82f8
_n51_wifi_core_code_fffffff007ff82f8:
// 0xfffffff007ff82f8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff82fc
_n51_wifi_core_code_fffffff007ff82fc:
// 0xfffffff007ff82fc: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8300
_n51_wifi_core_code_fffffff007ff8300:
// 0xfffffff007ff8300: mov w8, #0x3f5
mov w8, #0x3f5
.globl _n51_wifi_core_code_fffffff007ff8304
_n51_wifi_core_code_fffffff007ff8304:
// 0xfffffff007ff8304: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8308
_n51_wifi_core_code_fffffff007ff8308:
// 0xfffffff007ff8308: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff830c
_n51_wifi_core_code_fffffff007ff830c:
// 0xfffffff007ff830c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8310
_n51_wifi_core_code_fffffff007ff8310:
// 0xfffffff007ff8310: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8314
_n51_wifi_core_code_fffffff007ff8314:
// 0xfffffff007ff8314: add x1, x1, #0x27b
adrp x1, L_n51_core_startup_string_fffffff00724627b@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724627b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8318
_n51_wifi_core_code_fffffff007ff8318:
// 0xfffffff007ff8318: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff831c
_n51_wifi_core_code_fffffff007ff831c:
// 0xfffffff007ff831c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8320
_n51_wifi_core_code_fffffff007ff8320:
// 0xfffffff007ff8320: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8324
_n51_wifi_core_code_fffffff007ff8324:
// 0xfffffff007ff8324: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff8328
_n51_wifi_core_code_fffffff007ff8328:
// 0xfffffff007ff8328: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff832c
_n51_wifi_core_code_fffffff007ff832c:
// 0xfffffff007ff832c: mov w8, #0x3ff
mov w8, #0x3ff
.globl _n51_wifi_core_code_fffffff007ff8330
_n51_wifi_core_code_fffffff007ff8330:
// 0xfffffff007ff8330: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8334
_n51_wifi_core_code_fffffff007ff8334:
// 0xfffffff007ff8334: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8338
_n51_wifi_core_code_fffffff007ff8338:
// 0xfffffff007ff8338: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff833c
_n51_wifi_core_code_fffffff007ff833c:
// 0xfffffff007ff833c: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8340
_n51_wifi_core_code_fffffff007ff8340:
// 0xfffffff007ff8340: add x1, x1, #0x2a8
adrp x1, L_n51_core_startup_string_fffffff0072462a8@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072462a8@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8344
_n51_wifi_core_code_fffffff007ff8344:
// 0xfffffff007ff8344: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff8348
_n51_wifi_core_code_fffffff007ff8348:
// 0xfffffff007ff8348: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff834c
_n51_wifi_core_code_fffffff007ff834c:
// 0xfffffff007ff834c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8350
_n51_wifi_core_code_fffffff007ff8350:
// 0xfffffff007ff8350: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8354
_n51_wifi_core_code_fffffff007ff8354:
// 0xfffffff007ff8354: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff8358
_n51_wifi_core_code_fffffff007ff8358:
// 0xfffffff007ff8358: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff835c
_n51_wifi_core_code_fffffff007ff835c:
// 0xfffffff007ff835c: mov w8, #0x405
mov w8, #0x405
.globl _n51_wifi_core_code_fffffff007ff8360
_n51_wifi_core_code_fffffff007ff8360:
// 0xfffffff007ff8360: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8364
_n51_wifi_core_code_fffffff007ff8364:
// 0xfffffff007ff8364: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8368
_n51_wifi_core_code_fffffff007ff8368:
// 0xfffffff007ff8368: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff836c
_n51_wifi_core_code_fffffff007ff836c:
// 0xfffffff007ff836c: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8370
_n51_wifi_core_code_fffffff007ff8370:
// 0xfffffff007ff8370: add x1, x1, #0x2d6
adrp x1, L_n51_core_startup_string_fffffff0072462d6@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072462d6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8374
_n51_wifi_core_code_fffffff007ff8374:
// 0xfffffff007ff8374: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff8378
_n51_wifi_core_code_fffffff007ff8378:
// 0xfffffff007ff8378: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff837c
_n51_wifi_core_code_fffffff007ff837c:
// 0xfffffff007ff837c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8380
_n51_wifi_core_code_fffffff007ff8380:
// 0xfffffff007ff8380: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8384
_n51_wifi_core_code_fffffff007ff8384:
// 0xfffffff007ff8384: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff8388
_n51_wifi_core_code_fffffff007ff8388:
// 0xfffffff007ff8388: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff838c
_n51_wifi_core_code_fffffff007ff838c:
// 0xfffffff007ff838c: mov w8, #0x414
mov w8, #0x414
.globl _n51_wifi_core_code_fffffff007ff8390
_n51_wifi_core_code_fffffff007ff8390:
// 0xfffffff007ff8390: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8394
_n51_wifi_core_code_fffffff007ff8394:
// 0xfffffff007ff8394: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8398
_n51_wifi_core_code_fffffff007ff8398:
// 0xfffffff007ff8398: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff839c
_n51_wifi_core_code_fffffff007ff839c:
// 0xfffffff007ff839c: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff83a0
_n51_wifi_core_code_fffffff007ff83a0:
// 0xfffffff007ff83a0: add x1, x1, #0x331
adrp x1, L_n51_core_startup_string_fffffff007246331@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246331@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff83a4
_n51_wifi_core_code_fffffff007ff83a4:
// 0xfffffff007ff83a4: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff83a8
_n51_wifi_core_code_fffffff007ff83a8:
// 0xfffffff007ff83a8: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff83ac
_n51_wifi_core_code_fffffff007ff83ac:
// 0xfffffff007ff83ac: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff83b0
_n51_wifi_core_code_fffffff007ff83b0:
// 0xfffffff007ff83b0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff83b4
_n51_wifi_core_code_fffffff007ff83b4:
// 0xfffffff007ff83b4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff83b8
_n51_wifi_core_code_fffffff007ff83b8:
// 0xfffffff007ff83b8: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff83bc
_n51_wifi_core_code_fffffff007ff83bc:
// 0xfffffff007ff83bc: mov w8, #0x40c
mov w8, #0x40c
.globl _n51_wifi_core_code_fffffff007ff83c0
_n51_wifi_core_code_fffffff007ff83c0:
// 0xfffffff007ff83c0: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff83c4
_n51_wifi_core_code_fffffff007ff83c4:
// 0xfffffff007ff83c4: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff83c8
_n51_wifi_core_code_fffffff007ff83c8:
// 0xfffffff007ff83c8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff83cc
_n51_wifi_core_code_fffffff007ff83cc:
// 0xfffffff007ff83cc: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff83d0
_n51_wifi_core_code_fffffff007ff83d0:
// 0xfffffff007ff83d0: add x1, x1, #0x305
adrp x1, L_n51_core_startup_string_fffffff007246305@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246305@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff83d4
_n51_wifi_core_code_fffffff007ff83d4:
// 0xfffffff007ff83d4: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff83d8
_n51_wifi_core_code_fffffff007ff83d8:
// 0xfffffff007ff83d8: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff83dc
_n51_wifi_core_code_fffffff007ff83dc:
// 0xfffffff007ff83dc: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff83e0
_n51_wifi_core_code_fffffff007ff83e0:
// 0xfffffff007ff83e0: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff83e4
_n51_wifi_core_code_fffffff007ff83e4:
// 0xfffffff007ff83e4: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff83e8
_n51_wifi_core_code_fffffff007ff83e8:
// 0xfffffff007ff83e8: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff83ec
_n51_wifi_core_code_fffffff007ff83ec:
// 0xfffffff007ff83ec: mov w8, #0x41b
mov w8, #0x41b
.globl _n51_wifi_core_code_fffffff007ff83f0
_n51_wifi_core_code_fffffff007ff83f0:
// 0xfffffff007ff83f0: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff83f4
_n51_wifi_core_code_fffffff007ff83f4:
// 0xfffffff007ff83f4: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff83f8
_n51_wifi_core_code_fffffff007ff83f8:
// 0xfffffff007ff83f8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff83fc
_n51_wifi_core_code_fffffff007ff83fc:
// 0xfffffff007ff83fc: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8400
_n51_wifi_core_code_fffffff007ff8400:
// 0xfffffff007ff8400: add x1, x1, #0x35e
adrp x1, L_n51_core_startup_string_fffffff00724635e@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724635e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8404
_n51_wifi_core_code_fffffff007ff8404:
// 0xfffffff007ff8404: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff8408
_n51_wifi_core_code_fffffff007ff8408:
// 0xfffffff007ff8408: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff840c
_n51_wifi_core_code_fffffff007ff840c:
// 0xfffffff007ff840c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8410
_n51_wifi_core_code_fffffff007ff8410:
// 0xfffffff007ff8410: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8414
_n51_wifi_core_code_fffffff007ff8414:
// 0xfffffff007ff8414: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff8418
_n51_wifi_core_code_fffffff007ff8418:
// 0xfffffff007ff8418: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff841c
_n51_wifi_core_code_fffffff007ff841c:
// 0xfffffff007ff841c: mov w8, #0x422
mov w8, #0x422
.globl _n51_wifi_core_code_fffffff007ff8420
_n51_wifi_core_code_fffffff007ff8420:
// 0xfffffff007ff8420: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8424
_n51_wifi_core_code_fffffff007ff8424:
// 0xfffffff007ff8424: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8428
_n51_wifi_core_code_fffffff007ff8428:
// 0xfffffff007ff8428: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff842c
_n51_wifi_core_code_fffffff007ff842c:
// 0xfffffff007ff842c: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8430
_n51_wifi_core_code_fffffff007ff8430:
// 0xfffffff007ff8430: add x1, x1, #0x38e
adrp x1, L_n51_core_startup_string_fffffff00724638e@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724638e@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8434
_n51_wifi_core_code_fffffff007ff8434:
// 0xfffffff007ff8434: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff8438
_n51_wifi_core_code_fffffff007ff8438:
// 0xfffffff007ff8438: ldr x8, [x19, #0xa18]
ldr x8, [x19, #2616]
.globl _n51_wifi_core_code_fffffff007ff843c
_n51_wifi_core_code_fffffff007ff843c:
// 0xfffffff007ff843c: add x1, x8, #0x30
add x1, x8, #0x30
.globl _n51_wifi_core_code_fffffff007ff8440
_n51_wifi_core_code_fffffff007ff8440:
// 0xfffffff007ff8440: add x0, x19, #0xad8
add x0, x19, #2808
.globl _n51_wifi_core_code_fffffff007ff8444
_n51_wifi_core_code_fffffff007ff8444:
// 0xfffffff007ff8444: mov w2, #0x23c
mov w2, #0x23c
.globl _n51_wifi_core_code_fffffff007ff8448
_n51_wifi_core_code_fffffff007ff8448:
// 0xfffffff007ff8448: bl #0xfffffff007599510
bl _memmove
.globl _n51_wifi_core_code_fffffff007ff844c
_n51_wifi_core_code_fffffff007ff844c:
// 0xfffffff007ff844c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff8450
_n51_wifi_core_code_fffffff007ff8450:
// 0xfffffff007ff8450: bl #0xfffffff00801c99c
bl _n51_wifi_core_code_fffffff00801c99c
.globl _n51_wifi_core_code_fffffff007ff8454
_n51_wifi_core_code_fffffff007ff8454:
// 0xfffffff007ff8454: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007ff8458
_n51_wifi_core_code_fffffff007ff8458:
// 0xfffffff007ff8458: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff845c
_n51_wifi_core_code_fffffff007ff845c:
// 0xfffffff007ff845c: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8460
_n51_wifi_core_code_fffffff007ff8460:
// 0xfffffff007ff8460: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff007ff8464
_n51_wifi_core_code_fffffff007ff8464:
// 0xfffffff007ff8464: tbz w8, #0, #0xfffffff007ff84cc
tbz w8, #0, _n51_wifi_core_code_fffffff007ff84cc
.globl _n51_wifi_core_code_fffffff007ff8468
_n51_wifi_core_code_fffffff007ff8468:
// 0xfffffff007ff8468: mov w8, #0x1b98
mov w8, #0x1b98
.globl _n51_wifi_core_code_fffffff007ff846c
_n51_wifi_core_code_fffffff007ff846c:
// 0xfffffff007ff846c: add x20, x19, x8
add x20, x19, x8
add x20, x20, #32
.globl _n51_wifi_core_code_fffffff007ff8470
_n51_wifi_core_code_fffffff007ff8470:
// 0xfffffff007ff8470: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ff8474
_n51_wifi_core_code_fffffff007ff8474:
// 0xfffffff007ff8474: b.ge #0xfffffff007ff863c
b.ge _n51_wifi_core_code_fffffff007ff863c
.globl _n51_wifi_core_code_fffffff007ff8478
_n51_wifi_core_code_fffffff007ff8478:
// 0xfffffff007ff8478: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff847c
_n51_wifi_core_code_fffffff007ff847c:
// 0xfffffff007ff847c: ldr x8, [x8, #0x6a8]
ldr x8, [x8, #1712]
.globl _n51_wifi_core_code_fffffff007ff8480
_n51_wifi_core_code_fffffff007ff8480:
// 0xfffffff007ff8480: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007ff8484
_n51_wifi_core_code_fffffff007ff8484:
// 0xfffffff007ff8484: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff8488
_n51_wifi_core_code_fffffff007ff8488:
// 0xfffffff007ff8488: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff848c
_n51_wifi_core_code_fffffff007ff848c:
// 0xfffffff007ff848c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8490
_n51_wifi_core_code_fffffff007ff8490:
// 0xfffffff007ff8490: cbz w0, #0xfffffff007ff85a4
cbz w0, _n51_wifi_core_code_fffffff007ff85a4
.globl _n51_wifi_core_code_fffffff007ff8494
_n51_wifi_core_code_fffffff007ff8494:
// 0xfffffff007ff8494: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff8498
_n51_wifi_core_code_fffffff007ff8498:
// 0xfffffff007ff8498: b #0xfffffff007ff7e08
b _n51_wifi_core_code_fffffff007ff7e08
.globl _n51_wifi_core_code_fffffff007ff849c
_n51_wifi_core_code_fffffff007ff849c:
// 0xfffffff007ff849c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff84a0
_n51_wifi_core_code_fffffff007ff84a0:
// 0xfffffff007ff84a0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff84a4
_n51_wifi_core_code_fffffff007ff84a4:
// 0xfffffff007ff84a4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff84a8
_n51_wifi_core_code_fffffff007ff84a8:
// 0xfffffff007ff84a8: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff84ac
_n51_wifi_core_code_fffffff007ff84ac:
// 0xfffffff007ff84ac: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff84b0
_n51_wifi_core_code_fffffff007ff84b0:
// 0xfffffff007ff84b0: mov w8, #0x46f
mov w8, #0x46f
.globl _n51_wifi_core_code_fffffff007ff84b4
_n51_wifi_core_code_fffffff007ff84b4:
// 0xfffffff007ff84b4: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff84b8
_n51_wifi_core_code_fffffff007ff84b8:
// 0xfffffff007ff84b8: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff84bc
_n51_wifi_core_code_fffffff007ff84bc:
// 0xfffffff007ff84bc: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff84c0
_n51_wifi_core_code_fffffff007ff84c0:
// 0xfffffff007ff84c0: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff84c4
_n51_wifi_core_code_fffffff007ff84c4:
// 0xfffffff007ff84c4: add x1, x1, #0x4a7
adrp x1, L_n51_core_startup_string_fffffff0072464a7@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072464a7@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff84c8
_n51_wifi_core_code_fffffff007ff84c8:
// 0xfffffff007ff84c8: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff84cc
_n51_wifi_core_code_fffffff007ff84cc:
// 0xfffffff007ff84cc: cmp w9, #2
cmp w9, #2
.globl _n51_wifi_core_code_fffffff007ff84d0
_n51_wifi_core_code_fffffff007ff84d0:
// 0xfffffff007ff84d0: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff84d4
_n51_wifi_core_code_fffffff007ff84d4:
// 0xfffffff007ff84d4: mov w8, #0x452
mov w8, #0x452
.globl _n51_wifi_core_code_fffffff007ff84d8
_n51_wifi_core_code_fffffff007ff84d8:
// 0xfffffff007ff84d8: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff84dc
_n51_wifi_core_code_fffffff007ff84dc:
// 0xfffffff007ff84dc: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff84e0
_n51_wifi_core_code_fffffff007ff84e0:
// 0xfffffff007ff84e0: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff84e4
_n51_wifi_core_code_fffffff007ff84e4:
// 0xfffffff007ff84e4: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff84e8
_n51_wifi_core_code_fffffff007ff84e8:
// 0xfffffff007ff84e8: add x1, x1, #0x41f
adrp x1, L_n51_core_startup_string_fffffff00724641f@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724641f@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff84ec
_n51_wifi_core_code_fffffff007ff84ec:
// 0xfffffff007ff84ec: b #0xfffffff007ff859c
b _n51_wifi_core_code_fffffff007ff859c
.globl _n51_wifi_core_code_fffffff007ff84f0
_n51_wifi_core_code_fffffff007ff84f0:
// 0xfffffff007ff84f0: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff84f4
_n51_wifi_core_code_fffffff007ff84f4:
// 0xfffffff007ff84f4: ldr x8, [x8, #0x298]
ldr x8, [x8, #672]
.globl _n51_wifi_core_code_fffffff007ff84f8
_n51_wifi_core_code_fffffff007ff84f8:
// 0xfffffff007ff84f8: mov w1, #8
mov w1, #8
.globl _n51_wifi_core_code_fffffff007ff84fc
_n51_wifi_core_code_fffffff007ff84fc:
// 0xfffffff007ff84fc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff8500
_n51_wifi_core_code_fffffff007ff8500:
// 0xfffffff007ff8500: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8504
_n51_wifi_core_code_fffffff007ff8504:
// 0xfffffff007ff8504: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff8508
_n51_wifi_core_code_fffffff007ff8508:
// 0xfffffff007ff8508: bl #0xfffffff00801d17c
bl _n51_wifi_core_code_fffffff00801d17c
.globl _n51_wifi_core_code_fffffff007ff850c
_n51_wifi_core_code_fffffff007ff850c:
// 0xfffffff007ff850c: ldr x0, [x19, #0xa10]
ldr x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff8510
_n51_wifi_core_code_fffffff007ff8510:
// 0xfffffff007ff8510: ldr x2, [x19, #0xaa8]
ldr x2, [x19, #2760]
.globl _n51_wifi_core_code_fffffff007ff8514
_n51_wifi_core_code_fffffff007ff8514:
// 0xfffffff007ff8514: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff8518
_n51_wifi_core_code_fffffff007ff8518:
// 0xfffffff007ff8518: ldr x8, [x8, #0x570]
ldr x8, [x8, #1400]
.globl _n51_wifi_core_code_fffffff007ff851c
_n51_wifi_core_code_fffffff007ff851c:
// 0xfffffff007ff851c: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff8520
_n51_wifi_core_code_fffffff007ff8520:
// 0xfffffff007ff8520: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8524
_n51_wifi_core_code_fffffff007ff8524:
// 0xfffffff007ff8524: cbz w0, #0xfffffff007ff85d4
cbz w0, _n51_wifi_core_code_fffffff007ff85d4
.globl _n51_wifi_core_code_fffffff007ff8528
_n51_wifi_core_code_fffffff007ff8528:
// 0xfffffff007ff8528: ldr x20, [x22]
ldr x20, [x22]
.globl _n51_wifi_core_code_fffffff007ff852c
_n51_wifi_core_code_fffffff007ff852c:
// 0xfffffff007ff852c: ldr x8, [x20, #0x138]
ldr x8, [x20, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8530
_n51_wifi_core_code_fffffff007ff8530:
// 0xfffffff007ff8530: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8534
_n51_wifi_core_code_fffffff007ff8534:
// 0xfffffff007ff8534: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff8538
_n51_wifi_core_code_fffffff007ff8538:
// 0xfffffff007ff8538: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff853c
_n51_wifi_core_code_fffffff007ff853c:
// 0xfffffff007ff853c: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007ff8540
_n51_wifi_core_code_fffffff007ff8540:
// 0xfffffff007ff8540: ldr x0, [x19, #0xa10]
ldr x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff8544
_n51_wifi_core_code_fffffff007ff8544:
// 0xfffffff007ff8544: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff8548
_n51_wifi_core_code_fffffff007ff8548:
// 0xfffffff007ff8548: ldr x8, [x8, #0x38]
ldr x8, [x8, #56]
.globl _n51_wifi_core_code_fffffff007ff854c
_n51_wifi_core_code_fffffff007ff854c:
// 0xfffffff007ff854c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8550
_n51_wifi_core_code_fffffff007ff8550:
// 0xfffffff007ff8550: bl #0xfffffff007bd9aa8
bl __ZNK11OSMetaClass12getClassNameEv
.globl _n51_wifi_core_code_fffffff007ff8554
_n51_wifi_core_code_fffffff007ff8554:
// 0xfffffff007ff8554: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff007ff8558
_n51_wifi_core_code_fffffff007ff8558:
// 0xfffffff007ff8558: ldr x0, [x19, #0xa10]
ldr x0, [x19, #2608]
.globl _n51_wifi_core_code_fffffff007ff855c
_n51_wifi_core_code_fffffff007ff855c:
// 0xfffffff007ff855c: bl #0xfffffff007778ba0
bl _buf_kernel_addrperm_addr
.globl _n51_wifi_core_code_fffffff007ff8560
_n51_wifi_core_code_fffffff007ff8560:
// 0xfffffff007ff8560: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff007ff8564
_n51_wifi_core_code_fffffff007ff8564:
// 0xfffffff007ff8564: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff8568
_n51_wifi_core_code_fffffff007ff8568:
// 0xfffffff007ff8568: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff007ff856c
_n51_wifi_core_code_fffffff007ff856c:
// 0xfffffff007ff856c: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007ff8570
_n51_wifi_core_code_fffffff007ff8570:
// 0xfffffff007ff8570: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff8574
_n51_wifi_core_code_fffffff007ff8574:
// 0xfffffff007ff8574: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8578
_n51_wifi_core_code_fffffff007ff8578:
// 0xfffffff007ff8578: stp x23, x0, [sp, #0x18]
stp x23, x0, [sp, #0x18]
.globl _n51_wifi_core_code_fffffff007ff857c
_n51_wifi_core_code_fffffff007ff857c:
// 0xfffffff007ff857c: mov w8, #0x49d
mov w8, #0x49d
.globl _n51_wifi_core_code_fffffff007ff8580
_n51_wifi_core_code_fffffff007ff8580:
// 0xfffffff007ff8580: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8584
_n51_wifi_core_code_fffffff007ff8584:
// 0xfffffff007ff8584: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8588
_n51_wifi_core_code_fffffff007ff8588:
// 0xfffffff007ff8588: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff858c
_n51_wifi_core_code_fffffff007ff858c:
// 0xfffffff007ff858c: stp x8, x22, [sp, #8]
stp x8, x22, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff8590
_n51_wifi_core_code_fffffff007ff8590:
// 0xfffffff007ff8590: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8594
_n51_wifi_core_code_fffffff007ff8594:
// 0xfffffff007ff8594: add x1, x1, #0x55b
adrp x1, L_n51_core_startup_string_fffffff00724655b@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724655b@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8598
_n51_wifi_core_code_fffffff007ff8598:
// 0xfffffff007ff8598: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff859c
_n51_wifi_core_code_fffffff007ff859c:
// 0xfffffff007ff859c: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ff85a0
_n51_wifi_core_code_fffffff007ff85a0:
// 0xfffffff007ff85a0: b #0xfffffff007ff7728
b _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff85a4
_n51_wifi_core_code_fffffff007ff85a4:
// 0xfffffff007ff85a4: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff85a8
_n51_wifi_core_code_fffffff007ff85a8:
// 0xfffffff007ff85a8: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff85ac
_n51_wifi_core_code_fffffff007ff85ac:
// 0xfffffff007ff85ac: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff85b0
_n51_wifi_core_code_fffffff007ff85b0:
// 0xfffffff007ff85b0: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff85b4
_n51_wifi_core_code_fffffff007ff85b4:
// 0xfffffff007ff85b4: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff85b8
_n51_wifi_core_code_fffffff007ff85b8:
// 0xfffffff007ff85b8: mov w8, #0x462
mov w8, #0x462
.globl _n51_wifi_core_code_fffffff007ff85bc
_n51_wifi_core_code_fffffff007ff85bc:
// 0xfffffff007ff85bc: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff85c0
_n51_wifi_core_code_fffffff007ff85c0:
// 0xfffffff007ff85c0: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff85c4
_n51_wifi_core_code_fffffff007ff85c4:
// 0xfffffff007ff85c4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff85c8
_n51_wifi_core_code_fffffff007ff85c8:
// 0xfffffff007ff85c8: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff85cc
_n51_wifi_core_code_fffffff007ff85cc:
// 0xfffffff007ff85cc: add x1, x1, #0x47c
adrp x1, L_n51_core_startup_string_fffffff00724647c@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724647c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff85d0
_n51_wifi_core_code_fffffff007ff85d0:
// 0xfffffff007ff85d0: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff85d4
_n51_wifi_core_code_fffffff007ff85d4:
// 0xfffffff007ff85d4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff85d8
_n51_wifi_core_code_fffffff007ff85d8:
// 0xfffffff007ff85d8: bl #0xfffffff00801d344
bl _n51_wifi_core_code_fffffff00801d344
.globl _n51_wifi_core_code_fffffff007ff85dc
_n51_wifi_core_code_fffffff007ff85dc:
// 0xfffffff007ff85dc: str x0, [x19, #0x1dc8]
str x0, [x19, #7656]
.globl _n51_wifi_core_code_fffffff007ff85e0
_n51_wifi_core_code_fffffff007ff85e0:
// 0xfffffff007ff85e0: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff85e4
_n51_wifi_core_code_fffffff007ff85e4:
// 0xfffffff007ff85e4: ldr x8, [x8, #0xd0]
ldr x8, [x8, #216]
.globl _n51_wifi_core_code_fffffff007ff85e8
_n51_wifi_core_code_fffffff007ff85e8:
// 0xfffffff007ff85e8: adrp x1, #0xfffffff00724e000
nop
.globl _n51_wifi_core_code_fffffff007ff85ec
_n51_wifi_core_code_fffffff007ff85ec:
// 0xfffffff007ff85ec: add x1, x1, #0x942
adrp x1, L_n51_core_startup_string_fffffff00724e942@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724e942@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff85f0
_n51_wifi_core_code_fffffff007ff85f0:
// 0xfffffff007ff85f0: mov w2, #0
mov w2, #0
.globl _n51_wifi_core_code_fffffff007ff85f4
_n51_wifi_core_code_fffffff007ff85f4:
// 0xfffffff007ff85f4: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff85f8
_n51_wifi_core_code_fffffff007ff85f8:
// 0xfffffff007ff85f8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff85fc
_n51_wifi_core_code_fffffff007ff85fc:
// 0xfffffff007ff85fc: ldr x8, [x19, #0x1dc8]
ldr x8, [x19, #7656]
.globl _n51_wifi_core_code_fffffff007ff8600
_n51_wifi_core_code_fffffff007ff8600:
// 0xfffffff007ff8600: cbz x8, #0xfffffff007ff860c
cbz x8, _n51_wifi_core_code_fffffff007ff860c
.globl _n51_wifi_core_code_fffffff007ff8604
_n51_wifi_core_code_fffffff007ff8604:
// 0xfffffff007ff8604: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff007ff8608
_n51_wifi_core_code_fffffff007ff8608:
// 0xfffffff007ff8608: b #0xfffffff007ff7734
b _n51_wifi_core_code_fffffff007ff7734
.globl _n51_wifi_core_code_fffffff007ff860c
_n51_wifi_core_code_fffffff007ff860c:
// 0xfffffff007ff860c: ldr x0, [x22]
ldr x0, [x22]
.globl _n51_wifi_core_code_fffffff007ff8610
_n51_wifi_core_code_fffffff007ff8610:
// 0xfffffff007ff8610: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8614
_n51_wifi_core_code_fffffff007ff8614:
// 0xfffffff007ff8614: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8618
_n51_wifi_core_code_fffffff007ff8618:
// 0xfffffff007ff8618: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007ff861c
_n51_wifi_core_code_fffffff007ff861c:
// 0xfffffff007ff861c: b.lt #0xfffffff007ff7728
b.lt _n51_wifi_core_code_fffffff007ff7728
.globl _n51_wifi_core_code_fffffff007ff8620
_n51_wifi_core_code_fffffff007ff8620:
// 0xfffffff007ff8620: mov w8, #0x4a6
mov w8, #0x4a6
.globl _n51_wifi_core_code_fffffff007ff8624
_n51_wifi_core_code_fffffff007ff8624:
// 0xfffffff007ff8624: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8628
_n51_wifi_core_code_fffffff007ff8628:
// 0xfffffff007ff8628: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff862c
_n51_wifi_core_code_fffffff007ff862c:
// 0xfffffff007ff862c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8630
_n51_wifi_core_code_fffffff007ff8630:
// 0xfffffff007ff8630: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8634
_n51_wifi_core_code_fffffff007ff8634:
// 0xfffffff007ff8634: add x1, x1, #0x587
adrp x1, L_n51_core_startup_string_fffffff007246587@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007246587@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8638
_n51_wifi_core_code_fffffff007ff8638:
// 0xfffffff007ff8638: b #0xfffffff007ff8284
b _n51_wifi_core_code_fffffff007ff8284
.globl _n51_wifi_core_code_fffffff007ff863c
_n51_wifi_core_code_fffffff007ff863c:
// 0xfffffff007ff863c: ldrb w8, [x19, #0xadc]
ldrb w8, [x19, #2812]
.globl _n51_wifi_core_code_fffffff007ff8640
_n51_wifi_core_code_fffffff007ff8640:
// 0xfffffff007ff8640: ldrb w9, [x19, #0xadd]
ldrb w9, [x19, #2813]
.globl _n51_wifi_core_code_fffffff007ff8644
_n51_wifi_core_code_fffffff007ff8644:
// 0xfffffff007ff8644: ldrb w10, [x19, #0xade]
ldrb w10, [x19, #2814]
.globl _n51_wifi_core_code_fffffff007ff8648
_n51_wifi_core_code_fffffff007ff8648:
// 0xfffffff007ff8648: ldrb w11, [x19, #0xadf]
ldrb w11, [x19, #2815]
.globl _n51_wifi_core_code_fffffff007ff864c
_n51_wifi_core_code_fffffff007ff864c:
// 0xfffffff007ff864c: ldrb w12, [x19, #0xae0]
ldrb w12, [x19, #2816]
.globl _n51_wifi_core_code_fffffff007ff8650
_n51_wifi_core_code_fffffff007ff8650:
// 0xfffffff007ff8650: ldrb w13, [x19, #0xae1]
ldrb w13, [x19, #2817]
.globl _n51_wifi_core_code_fffffff007ff8654
_n51_wifi_core_code_fffffff007ff8654:
// 0xfffffff007ff8654: stp x12, x13, [sp, #0x30]
stp x12, x13, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff8658
_n51_wifi_core_code_fffffff007ff8658:
// 0xfffffff007ff8658: stp x10, x11, [sp, #0x20]
stp x10, x11, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff865c
_n51_wifi_core_code_fffffff007ff865c:
// 0xfffffff007ff865c: stp x8, x9, [sp, #0x10]
stp x8, x9, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8660
_n51_wifi_core_code_fffffff007ff8660:
// 0xfffffff007ff8660: mov w8, #0x45d
mov w8, #0x45d
.globl _n51_wifi_core_code_fffffff007ff8664
_n51_wifi_core_code_fffffff007ff8664:
// 0xfffffff007ff8664: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8668
_n51_wifi_core_code_fffffff007ff8668:
// 0xfffffff007ff8668: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff866c
_n51_wifi_core_code_fffffff007ff866c:
// 0xfffffff007ff866c: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8670
_n51_wifi_core_code_fffffff007ff8670:
// 0xfffffff007ff8670: add x1, x1, #0x43c
adrp x1, L_n51_core_startup_string_fffffff00724643c@PAGE
add x1, x1, L_n51_core_startup_string_fffffff00724643c@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8674
_n51_wifi_core_code_fffffff007ff8674:
// 0xfffffff007ff8674: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8678
_n51_wifi_core_code_fffffff007ff8678:
// 0xfffffff007ff8678: bl #0xfffffff007f69ad0
bl _n51_wifi_ioctl_native_fffffff005f56af8
.globl _n51_wifi_core_code_fffffff007ff867c
_n51_wifi_core_code_fffffff007ff867c:
// 0xfffffff007ff867c: b #0xfffffff007ff8478
b _n51_wifi_core_code_fffffff007ff8478
.globl _n51_wifi_core_code_fffffff007ff8680
_n51_wifi_core_code_fffffff007ff8680:
// 0xfffffff007ff8680: mov w8, #0x488
mov w8, #0x488
.globl _n51_wifi_core_code_fffffff007ff8684
_n51_wifi_core_code_fffffff007ff8684:
// 0xfffffff007ff8684: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff8688
_n51_wifi_core_code_fffffff007ff8688:
// 0xfffffff007ff8688: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff868c
_n51_wifi_core_code_fffffff007ff868c:
// 0xfffffff007ff868c: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff8690
_n51_wifi_core_code_fffffff007ff8690:
// 0xfffffff007ff8690: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff8694
_n51_wifi_core_code_fffffff007ff8694:
// 0xfffffff007ff8694: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff8698
_n51_wifi_core_code_fffffff007ff8698:
// 0xfffffff007ff8698: add x1, x1, #0x4ea
adrp x1, L_n51_core_startup_string_fffffff0072464ea@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072464ea@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff869c
_n51_wifi_core_code_fffffff007ff869c:
// 0xfffffff007ff869c: bl #0xfffffff007f69a68
bl _n51_wifi_provision_native_fffffff005f56a38
.globl _n51_wifi_core_code_fffffff007ff86a0
_n51_wifi_core_code_fffffff007ff86a0:
// 0xfffffff007ff86a0: b #0xfffffff007ff7f28
b _n51_wifi_core_code_fffffff007ff7f28
.globl _n51_wifi_core_code_fffffff007ff86a4
_n51_wifi_core_code_fffffff007ff86a4:
// 0xfffffff007ff86a4: mov w8, #0x48d
mov w8, #0x48d
.globl _n51_wifi_core_code_fffffff007ff86a8
_n51_wifi_core_code_fffffff007ff86a8:
// 0xfffffff007ff86a8: adrp x9, #0xfffffff0071bf000
nop
.globl _n51_wifi_core_code_fffffff007ff86ac
_n51_wifi_core_code_fffffff007ff86ac:
// 0xfffffff007ff86ac: add x9, x9, #0xe78
adrp x9, L_n51_core_startup_string_fffffff0071bfe78@PAGE
add x9, x9, L_n51_core_startup_string_fffffff0071bfe78@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff86b0
_n51_wifi_core_code_fffffff007ff86b0:
// 0xfffffff007ff86b0: str x9, [sp]
str x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff86b4
_n51_wifi_core_code_fffffff007ff86b4:
// 0xfffffff007ff86b4: stp x8, x20, [sp, #8]
stp x8, x20, [sp, #8]
.globl _n51_wifi_core_code_fffffff007ff86b8
_n51_wifi_core_code_fffffff007ff86b8:
// 0xfffffff007ff86b8: adrp x1, #0xfffffff007246000
nop
.globl _n51_wifi_core_code_fffffff007ff86bc
_n51_wifi_core_code_fffffff007ff86bc:
// 0xfffffff007ff86bc: add x1, x1, #0x4ea
adrp x1, L_n51_core_startup_string_fffffff0072464ea@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0072464ea@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff86c0
_n51_wifi_core_code_fffffff007ff86c0:
// 0xfffffff007ff86c0: bl #0xfffffff007f69a68
bl _n51_wifi_provision_native_fffffff005f56a38
.globl _n51_wifi_core_code_fffffff007ff86c4
_n51_wifi_core_code_fffffff007ff86c4:
// 0xfffffff007ff86c4: b #0xfffffff007ff7f6c
b _n51_wifi_core_code_fffffff007ff7f6c
.globl _n51_wifi_core_code_fffffff007ff8730
_n51_wifi_core_code_fffffff007ff8730:
// 0xfffffff007ff8730: sub sp, sp, #0x70
sub sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff8734
_n51_wifi_core_code_fffffff007ff8734:
// 0xfffffff007ff8734: stp x26, x25, [sp, #0x20]
stp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff8738
_n51_wifi_core_code_fffffff007ff8738:
// 0xfffffff007ff8738: stp x24, x23, [sp, #0x30]
stp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff873c
_n51_wifi_core_code_fffffff007ff873c:
// 0xfffffff007ff873c: stp x22, x21, [sp, #0x40]
stp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ff8740
_n51_wifi_core_code_fffffff007ff8740:
// 0xfffffff007ff8740: stp x20, x19, [sp, #0x50]
stp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ff8744
_n51_wifi_core_code_fffffff007ff8744:
// 0xfffffff007ff8744: stp x29, x30, [sp, #0x60]
stp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ff8748
_n51_wifi_core_code_fffffff007ff8748:
// 0xfffffff007ff8748: add x29, sp, #0x60
add x29, sp, #0x60
.globl _n51_wifi_core_code_fffffff007ff874c
_n51_wifi_core_code_fffffff007ff874c:
// 0xfffffff007ff874c: mov x19, x5
mov x19, x5
.globl _n51_wifi_core_code_fffffff007ff8750
_n51_wifi_core_code_fffffff007ff8750:
// 0xfffffff007ff8750: mov x22, x4
mov x22, x4
.globl _n51_wifi_core_code_fffffff007ff8754
_n51_wifi_core_code_fffffff007ff8754:
// 0xfffffff007ff8754: mov x21, x3
mov x21, x3
.globl _n51_wifi_core_code_fffffff007ff8758
_n51_wifi_core_code_fffffff007ff8758:
// 0xfffffff007ff8758: mov x23, x2
mov x23, x2
.globl _n51_wifi_core_code_fffffff007ff875c
_n51_wifi_core_code_fffffff007ff875c:
// 0xfffffff007ff875c: mov x24, x1
mov x24, x1
.globl _n51_wifi_core_code_fffffff007ff8760
_n51_wifi_core_code_fffffff007ff8760:
// 0xfffffff007ff8760: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff8764
_n51_wifi_core_code_fffffff007ff8764:
// 0xfffffff007ff8764: ldr x0, [x0, #0x1db0]
ldr x0, [x0, #7632]
.globl _n51_wifi_core_code_fffffff007ff8768
_n51_wifi_core_code_fffffff007ff8768:
// 0xfffffff007ff8768: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff876c
_n51_wifi_core_code_fffffff007ff876c:
// 0xfffffff007ff876c: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8770
_n51_wifi_core_code_fffffff007ff8770:
// 0xfffffff007ff8770: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff007ff8774
_n51_wifi_core_code_fffffff007ff8774:
// 0xfffffff007ff8774: b.lt #0xfffffff007ff8780
b.lt _n51_wifi_core_code_fffffff007ff8780
.globl _n51_wifi_core_code_fffffff007ff8778
_n51_wifi_core_code_fffffff007ff8778:
// 0xfffffff007ff8778: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff007ff877c
_n51_wifi_core_code_fffffff007ff877c:
// 0xfffffff007ff877c: tbnz w8, #7, #0xfffffff007ff8940
tbnz w8, #7, _n51_wifi_core_code_fffffff007ff8940
.globl _n51_wifi_core_code_fffffff007ff8780
_n51_wifi_core_code_fffffff007ff8780:
// 0xfffffff007ff8780: mov w8, #0x4669
mov w8, #0x4669
.globl _n51_wifi_core_code_fffffff007ff8784
_n51_wifi_core_code_fffffff007ff8784:
// 0xfffffff007ff8784: movk w8, #0x5769, lsl #16
movk w8, #0x5769, lsl #16
.globl _n51_wifi_core_code_fffffff007ff8788
_n51_wifi_core_code_fffffff007ff8788:
// 0xfffffff007ff8788: cmp w21, w8
cmp w21, w8
.globl _n51_wifi_core_code_fffffff007ff878c
_n51_wifi_core_code_fffffff007ff878c:
// 0xfffffff007ff878c: b.ne #0xfffffff007ff882c
b.ne _n51_wifi_core_code_fffffff007ff882c
.globl _n51_wifi_core_code_fffffff007ff8790
_n51_wifi_core_code_fffffff007ff8790:
// 0xfffffff007ff8790: mov w0, #0x110
mov w0, #0x110
.globl _n51_wifi_core_code_fffffff007ff8794
_n51_wifi_core_code_fffffff007ff8794:
// 0xfffffff007ff8794: bl #0xfffffff007bdc8a0
bl __ZN8OSObjectnwEm
.globl _n51_wifi_core_code_fffffff007ff8798
_n51_wifi_core_code_fffffff007ff8798:
// 0xfffffff007ff8798: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007ff879c
_n51_wifi_core_code_fffffff007ff879c:
// 0xfffffff007ff879c: adrp x25, #0xfffffff0088e4000
nop
.globl _n51_wifi_core_code_fffffff007ff87a0
_n51_wifi_core_code_fffffff007ff87a0:
// 0xfffffff007ff87a0: add x25, x25, #0x958
adrp x25, _n51_wifi_core_data_fffffff0088e4958@GOTPAGE
ldr x25, [x25, _n51_wifi_core_data_fffffff0088e4958@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff87a4
_n51_wifi_core_code_fffffff007ff87a4:
// 0xfffffff007ff87a4: mov x1, x25
mov x1, x25
.globl _n51_wifi_core_code_fffffff007ff87a8
_n51_wifi_core_code_fffffff007ff87a8:
// 0xfffffff007ff87a8: bl #0xfffffff007caa904
bl __ZN12IOUserClientC2EPK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff87ac
_n51_wifi_core_code_fffffff007ff87ac:
// 0xfffffff007ff87ac: adrp x8, #0xfffffff007485000
nop
.globl _n51_wifi_core_code_fffffff007ff87b0
_n51_wifi_core_code_fffffff007ff87b0:
// 0xfffffff007ff87b0: add x8, x8, #0xe68
adrp x8, N51_WLAN_USER_VTABLE@GOTPAGE
ldr x8, [x8, N51_WLAN_USER_VTABLE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff87b4
_n51_wifi_core_code_fffffff007ff87b4:
// 0xfffffff007ff87b4: add x8, x8, #0x10
add x8, x8, #0x10
.globl _n51_wifi_core_code_fffffff007ff87b8
_n51_wifi_core_code_fffffff007ff87b8:
// 0xfffffff007ff87b8: str x8, [x0]
str x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff87bc
_n51_wifi_core_code_fffffff007ff87bc:
// 0xfffffff007ff87bc: mov x0, x25
mov x0, x25
.globl _n51_wifi_core_code_fffffff007ff87c0
_n51_wifi_core_code_fffffff007ff87c0:
// 0xfffffff007ff87c0: bl #0xfffffff007bda200
bl __ZNK11OSMetaClass19instanceConstructedEv
.globl _n51_wifi_core_code_fffffff007ff87c4
_n51_wifi_core_code_fffffff007ff87c4:
// 0xfffffff007ff87c4: cbz x21, #0xfffffff007ff8880
cbz x21, _n51_wifi_core_code_fffffff007ff8880
.globl _n51_wifi_core_code_fffffff007ff87c8
_n51_wifi_core_code_fffffff007ff87c8:
// 0xfffffff007ff87c8: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff87cc
_n51_wifi_core_code_fffffff007ff87cc:
// 0xfffffff007ff87cc: ldr x8, [x8, #0x548]
ldr x8, [x8, #1360]
.globl _n51_wifi_core_code_fffffff007ff87d0
_n51_wifi_core_code_fffffff007ff87d0:
// 0xfffffff007ff87d0: mov w3, #0x4669
mov w3, #0x4669
.globl _n51_wifi_core_code_fffffff007ff87d4
_n51_wifi_core_code_fffffff007ff87d4:
// 0xfffffff007ff87d4: movk w3, #0x5769, lsl #16
movk w3, #0x5769, lsl #16
.globl _n51_wifi_core_code_fffffff007ff87d8
_n51_wifi_core_code_fffffff007ff87d8:
// 0xfffffff007ff87d8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff87dc
_n51_wifi_core_code_fffffff007ff87dc:
// 0xfffffff007ff87dc: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff007ff87e0
_n51_wifi_core_code_fffffff007ff87e0:
// 0xfffffff007ff87e0: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff87e4
_n51_wifi_core_code_fffffff007ff87e4:
// 0xfffffff007ff87e4: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff007ff87e8
_n51_wifi_core_code_fffffff007ff87e8:
// 0xfffffff007ff87e8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff87ec
_n51_wifi_core_code_fffffff007ff87ec:
// 0xfffffff007ff87ec: tbz w0, #0, #0xfffffff007ff88bc
tbz w0, #0, _n51_wifi_core_code_fffffff007ff88bc
.globl _n51_wifi_core_code_fffffff007ff87f0
_n51_wifi_core_code_fffffff007ff87f0:
// 0xfffffff007ff87f0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff87f4
_n51_wifi_core_code_fffffff007ff87f4:
// 0xfffffff007ff87f4: ldr x8, [x8, #0x358]
ldr x8, [x8, #864]
.globl _n51_wifi_core_code_fffffff007ff87f8
_n51_wifi_core_code_fffffff007ff87f8:
// 0xfffffff007ff87f8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff87fc
_n51_wifi_core_code_fffffff007ff87fc:
// 0xfffffff007ff87fc: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff8800
_n51_wifi_core_code_fffffff007ff8800:
// 0xfffffff007ff8800: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8804
_n51_wifi_core_code_fffffff007ff8804:
// 0xfffffff007ff8804: tbz w0, #0, #0xfffffff007ff88f0
tbz w0, #0, _n51_wifi_core_code_fffffff007ff88f0
.globl _n51_wifi_core_code_fffffff007ff8808
_n51_wifi_core_code_fffffff007ff8808:
// 0xfffffff007ff8808: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff880c
_n51_wifi_core_code_fffffff007ff880c:
// 0xfffffff007ff880c: ldr x8, [x8, #0x2a8]
ldr x8, [x8, #688]
.globl _n51_wifi_core_code_fffffff007ff8810
_n51_wifi_core_code_fffffff007ff8810:
// 0xfffffff007ff8810: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff8814
_n51_wifi_core_code_fffffff007ff8814:
// 0xfffffff007ff8814: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007ff8818
_n51_wifi_core_code_fffffff007ff8818:
// 0xfffffff007ff8818: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff881c
_n51_wifi_core_code_fffffff007ff881c:
// 0xfffffff007ff881c: cbz w0, #0xfffffff007ff88d0
cbz w0, _n51_wifi_core_code_fffffff007ff88d0
.globl _n51_wifi_core_code_fffffff007ff8820
_n51_wifi_core_code_fffffff007ff8820:
// 0xfffffff007ff8820: mov w22, #0
mov w22, #0
.globl _n51_wifi_core_code_fffffff007ff8824
_n51_wifi_core_code_fffffff007ff8824:
// 0xfffffff007ff8824: str x21, [x19]
str x21, [x19]
.globl _n51_wifi_core_code_fffffff007ff8828
_n51_wifi_core_code_fffffff007ff8828:
// 0xfffffff007ff8828: b #0xfffffff007ff8920
b _n51_wifi_core_code_fffffff007ff8920
.globl _n51_wifi_core_code_fffffff007ff882c
_n51_wifi_core_code_fffffff007ff882c:
// 0xfffffff007ff882c: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ff8830
_n51_wifi_core_code_fffffff007ff8830:
// 0xfffffff007ff8830: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8834
_n51_wifi_core_code_fffffff007ff8834:
// 0xfffffff007ff8834: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8838
_n51_wifi_core_code_fffffff007ff8838:
// 0xfffffff007ff8838: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff883c
_n51_wifi_core_code_fffffff007ff883c:
// 0xfffffff007ff883c: b.ge #0xfffffff007ff8964
b.ge _n51_wifi_core_code_fffffff007ff8964
.globl _n51_wifi_core_code_fffffff007ff8840
_n51_wifi_core_code_fffffff007ff8840:
// 0xfffffff007ff8840: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff8844
_n51_wifi_core_code_fffffff007ff8844:
// 0xfffffff007ff8844: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff8848
_n51_wifi_core_code_fffffff007ff8848:
// 0xfffffff007ff8848: ldr x6, [x8, #0x7b8]
adrp x6, _n51_wifi_core_parent_newUserClient@GOTPAGE
ldr x6, [x6, _n51_wifi_core_parent_newUserClient@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff884c
_n51_wifi_core_code_fffffff007ff884c:
// 0xfffffff007ff884c: mov x3, x21
mov x3, x21
.globl _n51_wifi_core_code_fffffff007ff8850
_n51_wifi_core_code_fffffff007ff8850:
// 0xfffffff007ff8850: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff8854
_n51_wifi_core_code_fffffff007ff8854:
// 0xfffffff007ff8854: mov x1, x24
mov x1, x24
.globl _n51_wifi_core_code_fffffff007ff8858
_n51_wifi_core_code_fffffff007ff8858:
// 0xfffffff007ff8858: mov x2, x23
mov x2, x23
.globl _n51_wifi_core_code_fffffff007ff885c
_n51_wifi_core_code_fffffff007ff885c:
// 0xfffffff007ff885c: mov x4, x22
mov x4, x22
.globl _n51_wifi_core_code_fffffff007ff8860
_n51_wifi_core_code_fffffff007ff8860:
// 0xfffffff007ff8860: mov x5, x19
mov x5, x19
.globl _n51_wifi_core_code_fffffff007ff8864
_n51_wifi_core_code_fffffff007ff8864:
// 0xfffffff007ff8864: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ff8868
_n51_wifi_core_code_fffffff007ff8868:
// 0xfffffff007ff8868: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ff886c
_n51_wifi_core_code_fffffff007ff886c:
// 0xfffffff007ff886c: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ff8870
_n51_wifi_core_code_fffffff007ff8870:
// 0xfffffff007ff8870: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff8874
_n51_wifi_core_code_fffffff007ff8874:
// 0xfffffff007ff8874: ldp x26, x25, [sp, #0x20]
ldp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff8878
_n51_wifi_core_code_fffffff007ff8878:
// 0xfffffff007ff8878: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff887c
_n51_wifi_core_code_fffffff007ff887c:
// 0xfffffff007ff887c: br x6
br x6
.globl _n51_wifi_core_code_fffffff007ff8880
_n51_wifi_core_code_fffffff007ff8880:
// 0xfffffff007ff8880: mov w22, #0x2bd
mov w22, #0x2bd
.globl _n51_wifi_core_code_fffffff007ff8884
_n51_wifi_core_code_fffffff007ff8884:
// 0xfffffff007ff8884: movk w22, #0xe000, lsl #16
movk w22, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff8888
_n51_wifi_core_code_fffffff007ff8888:
// 0xfffffff007ff8888: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ff888c
_n51_wifi_core_code_fffffff007ff888c:
// 0xfffffff007ff888c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8890
_n51_wifi_core_code_fffffff007ff8890:
// 0xfffffff007ff8890: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8894
_n51_wifi_core_code_fffffff007ff8894:
// 0xfffffff007ff8894: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff8898
_n51_wifi_core_code_fffffff007ff8898:
// 0xfffffff007ff8898: b.lt #0xfffffff007ff8920
b.lt _n51_wifi_core_code_fffffff007ff8920
.globl _n51_wifi_core_code_fffffff007ff889c
_n51_wifi_core_code_fffffff007ff889c:
// 0xfffffff007ff889c: mov w8, #0x9bd
mov w8, #0x9bd
.globl _n51_wifi_core_code_fffffff007ff88a0
_n51_wifi_core_code_fffffff007ff88a0:
// 0xfffffff007ff88a0: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff88a4
_n51_wifi_core_code_fffffff007ff88a4:
// 0xfffffff007ff88a4: add x9, x9, #0xe91
adrp x9, L_n51_core_startup_string_fffffff007245e91@PAGE
add x9, x9, L_n51_core_startup_string_fffffff007245e91@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff88a8
_n51_wifi_core_code_fffffff007ff88a8:
// 0xfffffff007ff88a8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff88ac
_n51_wifi_core_code_fffffff007ff88ac:
// 0xfffffff007ff88ac: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff88b0
_n51_wifi_core_code_fffffff007ff88b0:
// 0xfffffff007ff88b0: add x1, x1, #0xe9f
adrp x1, L_n51_core_startup_string_fffffff007245e9f@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245e9f@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff88b4
_n51_wifi_core_code_fffffff007ff88b4:
// 0xfffffff007ff88b4: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ff88b8
_n51_wifi_core_code_fffffff007ff88b8:
// 0xfffffff007ff88b8: b #0xfffffff007ff8920
b _n51_wifi_core_code_fffffff007ff8920
.globl _n51_wifi_core_code_fffffff007ff88bc
_n51_wifi_core_code_fffffff007ff88bc:
// 0xfffffff007ff88bc: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ff88c0
_n51_wifi_core_code_fffffff007ff88c0:
// 0xfffffff007ff88c0: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff88c4
_n51_wifi_core_code_fffffff007ff88c4:
// 0xfffffff007ff88c4: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff88c8
_n51_wifi_core_code_fffffff007ff88c8:
// 0xfffffff007ff88c8: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff88cc
_n51_wifi_core_code_fffffff007ff88cc:
// 0xfffffff007ff88cc: b.ge #0xfffffff007ff898c
b.ge _n51_wifi_core_code_fffffff007ff898c
.globl _n51_wifi_core_code_fffffff007ff88d0
_n51_wifi_core_code_fffffff007ff88d0:
// 0xfffffff007ff88d0: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff88d4
_n51_wifi_core_code_fffffff007ff88d4:
// 0xfffffff007ff88d4: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff007ff88d8
_n51_wifi_core_code_fffffff007ff88d8:
// 0xfffffff007ff88d8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff88dc
_n51_wifi_core_code_fffffff007ff88dc:
// 0xfffffff007ff88dc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff88e0
_n51_wifi_core_code_fffffff007ff88e0:
// 0xfffffff007ff88e0: mov w8, #0x2bd
mov w8, #0x2bd
.globl _n51_wifi_core_code_fffffff007ff88e4
_n51_wifi_core_code_fffffff007ff88e4:
// 0xfffffff007ff88e4: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff88e8
_n51_wifi_core_code_fffffff007ff88e8:
// 0xfffffff007ff88e8: add w22, w8, #0xa
add w22, w8, #0xa
.globl _n51_wifi_core_code_fffffff007ff88ec
_n51_wifi_core_code_fffffff007ff88ec:
// 0xfffffff007ff88ec: b #0xfffffff007ff8920
b _n51_wifi_core_code_fffffff007ff8920
.globl _n51_wifi_core_code_fffffff007ff88f0
_n51_wifi_core_code_fffffff007ff88f0:
// 0xfffffff007ff88f0: ldr x0, [x20, #0x1db0]
ldr x0, [x20, #7632]
.globl _n51_wifi_core_code_fffffff007ff88f4
_n51_wifi_core_code_fffffff007ff88f4:
// 0xfffffff007ff88f4: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff88f8
_n51_wifi_core_code_fffffff007ff88f8:
// 0xfffffff007ff88f8: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff88fc
_n51_wifi_core_code_fffffff007ff88fc:
// 0xfffffff007ff88fc: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff8900
_n51_wifi_core_code_fffffff007ff8900:
// 0xfffffff007ff8900: b.ge #0xfffffff007ff89ac
b.ge _n51_wifi_core_code_fffffff007ff89ac
.globl _n51_wifi_core_code_fffffff007ff8904
_n51_wifi_core_code_fffffff007ff8904:
// 0xfffffff007ff8904: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff8908
_n51_wifi_core_code_fffffff007ff8908:
// 0xfffffff007ff8908: ldr x8, [x8, #0x28]
ldr x8, [x8, #40]
.globl _n51_wifi_core_code_fffffff007ff890c
_n51_wifi_core_code_fffffff007ff890c:
// 0xfffffff007ff890c: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff8910
_n51_wifi_core_code_fffffff007ff8910:
// 0xfffffff007ff8910: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8914
_n51_wifi_core_code_fffffff007ff8914:
// 0xfffffff007ff8914: mov w8, #0x2bd
mov w8, #0x2bd
.globl _n51_wifi_core_code_fffffff007ff8918
_n51_wifi_core_code_fffffff007ff8918:
// 0xfffffff007ff8918: movk w8, #0xe000, lsl #16
movk w8, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ff891c
_n51_wifi_core_code_fffffff007ff891c:
// 0xfffffff007ff891c: add w22, w8, #0xc
add w22, w8, #0xc
.globl _n51_wifi_core_code_fffffff007ff8920
_n51_wifi_core_code_fffffff007ff8920:
// 0xfffffff007ff8920: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff007ff8924
_n51_wifi_core_code_fffffff007ff8924:
// 0xfffffff007ff8924: ldp x29, x30, [sp, #0x60]
ldp x29, x30, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007ff8928
_n51_wifi_core_code_fffffff007ff8928:
// 0xfffffff007ff8928: ldp x20, x19, [sp, #0x50]
ldp x20, x19, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff007ff892c
_n51_wifi_core_code_fffffff007ff892c:
// 0xfffffff007ff892c: ldp x22, x21, [sp, #0x40]
ldp x22, x21, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007ff8930
_n51_wifi_core_code_fffffff007ff8930:
// 0xfffffff007ff8930: ldp x24, x23, [sp, #0x30]
ldp x24, x23, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff007ff8934
_n51_wifi_core_code_fffffff007ff8934:
// 0xfffffff007ff8934: ldp x26, x25, [sp, #0x20]
ldp x26, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff8938
_n51_wifi_core_code_fffffff007ff8938:
// 0xfffffff007ff8938: add sp, sp, #0x70
add sp, sp, #0x70
.globl _n51_wifi_core_code_fffffff007ff893c
_n51_wifi_core_code_fffffff007ff893c:
// 0xfffffff007ff893c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff8940
_n51_wifi_core_code_fffffff007ff8940:
// 0xfffffff007ff8940: mov w8, #0x9b6
mov w8, #0x9b6
.globl _n51_wifi_core_code_fffffff007ff8944
_n51_wifi_core_code_fffffff007ff8944:
// 0xfffffff007ff8944: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8948
_n51_wifi_core_code_fffffff007ff8948:
// 0xfffffff007ff8948: add x9, x9, #0xe91
adrp x9, L_n51_core_startup_string_fffffff007245e91@PAGE
add x9, x9, L_n51_core_startup_string_fffffff007245e91@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff894c
_n51_wifi_core_code_fffffff007ff894c:
// 0xfffffff007ff894c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8950
_n51_wifi_core_code_fffffff007ff8950:
// 0xfffffff007ff8950: adrp x2, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8954
_n51_wifi_core_code_fffffff007ff8954:
// 0xfffffff007ff8954: add x2, x2, #0xe87
adrp x2, L_n51_core_startup_string_fffffff007245e87@PAGE
add x2, x2, L_n51_core_startup_string_fffffff007245e87@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8958
_n51_wifi_core_code_fffffff007ff8958:
// 0xfffffff007ff8958: mov w1, #0x80
mov w1, #0x80
.globl _n51_wifi_core_code_fffffff007ff895c
_n51_wifi_core_code_fffffff007ff895c:
// 0xfffffff007ff895c: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff007ff8960
_n51_wifi_core_code_fffffff007ff8960:
// 0xfffffff007ff8960: b #0xfffffff007ff8780
b _n51_wifi_core_code_fffffff007ff8780
.globl _n51_wifi_core_code_fffffff007ff8964
_n51_wifi_core_code_fffffff007ff8964:
// 0xfffffff007ff8964: mov w8, w21
mov w8, w21
.globl _n51_wifi_core_code_fffffff007ff8968
_n51_wifi_core_code_fffffff007ff8968:
// 0xfffffff007ff8968: mov w9, #0xa15
mov w9, #0xa15
.globl _n51_wifi_core_code_fffffff007ff896c
_n51_wifi_core_code_fffffff007ff896c:
// 0xfffffff007ff896c: adrp x10, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8970
_n51_wifi_core_code_fffffff007ff8970:
// 0xfffffff007ff8970: add x10, x10, #0xe91
adrp x10, L_n51_core_startup_string_fffffff007245e91@PAGE
add x10, x10, L_n51_core_startup_string_fffffff007245e91@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8974
_n51_wifi_core_code_fffffff007ff8974:
// 0xfffffff007ff8974: stp x10, x9, [sp]
stp x10, x9, [sp]
.globl _n51_wifi_core_code_fffffff007ff8978
_n51_wifi_core_code_fffffff007ff8978:
// 0xfffffff007ff8978: str x8, [sp, #0x10]
str x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff897c
_n51_wifi_core_code_fffffff007ff897c:
// 0xfffffff007ff897c: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8980
_n51_wifi_core_code_fffffff007ff8980:
// 0xfffffff007ff8980: add x1, x1, #0xef9
adrp x1, L_n51_core_startup_string_fffffff007245ef9@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245ef9@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8984
_n51_wifi_core_code_fffffff007ff8984:
// 0xfffffff007ff8984: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ff8988
_n51_wifi_core_code_fffffff007ff8988:
// 0xfffffff007ff8988: b #0xfffffff007ff8840
b _n51_wifi_core_code_fffffff007ff8840
.globl _n51_wifi_core_code_fffffff007ff898c
_n51_wifi_core_code_fffffff007ff898c:
// 0xfffffff007ff898c: mov w8, #0x9c3
mov w8, #0x9c3
.globl _n51_wifi_core_code_fffffff007ff8990
_n51_wifi_core_code_fffffff007ff8990:
// 0xfffffff007ff8990: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8994
_n51_wifi_core_code_fffffff007ff8994:
// 0xfffffff007ff8994: add x9, x9, #0xe91
adrp x9, L_n51_core_startup_string_fffffff007245e91@PAGE
add x9, x9, L_n51_core_startup_string_fffffff007245e91@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8998
_n51_wifi_core_code_fffffff007ff8998:
// 0xfffffff007ff8998: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff899c
_n51_wifi_core_code_fffffff007ff899c:
// 0xfffffff007ff899c: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff89a0
_n51_wifi_core_code_fffffff007ff89a0:
// 0xfffffff007ff89a0: add x1, x1, #0xec7
adrp x1, L_n51_core_startup_string_fffffff007245ec7@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245ec7@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff89a4
_n51_wifi_core_code_fffffff007ff89a4:
// 0xfffffff007ff89a4: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ff89a8
_n51_wifi_core_code_fffffff007ff89a8:
// 0xfffffff007ff89a8: b #0xfffffff007ff88d0
b _n51_wifi_core_code_fffffff007ff88d0
.globl _n51_wifi_core_code_fffffff007ff89ac
_n51_wifi_core_code_fffffff007ff89ac:
// 0xfffffff007ff89ac: mov w8, #0x9ca
mov w8, #0x9ca
.globl _n51_wifi_core_code_fffffff007ff89b0
_n51_wifi_core_code_fffffff007ff89b0:
// 0xfffffff007ff89b0: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff89b4
_n51_wifi_core_code_fffffff007ff89b4:
// 0xfffffff007ff89b4: add x9, x9, #0xe91
adrp x9, L_n51_core_startup_string_fffffff007245e91@PAGE
add x9, x9, L_n51_core_startup_string_fffffff007245e91@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff89b8
_n51_wifi_core_code_fffffff007ff89b8:
// 0xfffffff007ff89b8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff89bc
_n51_wifi_core_code_fffffff007ff89bc:
// 0xfffffff007ff89bc: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff89c0
_n51_wifi_core_code_fffffff007ff89c0:
// 0xfffffff007ff89c0: add x1, x1, #0xee5
adrp x1, L_n51_core_startup_string_fffffff007245ee5@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245ee5@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff89c4
_n51_wifi_core_code_fffffff007ff89c4:
// 0xfffffff007ff89c4: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ff89c8
_n51_wifi_core_code_fffffff007ff89c8:
// 0xfffffff007ff89c8: b #0xfffffff007ff8904
b _n51_wifi_core_code_fffffff007ff8904
.globl _n51_wifi_core_code_fffffff007ff8b24
_n51_wifi_core_code_fffffff007ff8b24:
// 0xfffffff007ff8b24: stp x22, x21, [sp, #-0x30]!
stp x22, x21, [sp, #-0x30]!
.globl _n51_wifi_core_code_fffffff007ff8b28
_n51_wifi_core_code_fffffff007ff8b28:
// 0xfffffff007ff8b28: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8b2c
_n51_wifi_core_code_fffffff007ff8b2c:
// 0xfffffff007ff8b2c: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff8b30
_n51_wifi_core_code_fffffff007ff8b30:
// 0xfffffff007ff8b30: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff007ff8b34
_n51_wifi_core_code_fffffff007ff8b34:
// 0xfffffff007ff8b34: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff007ff8b38
_n51_wifi_core_code_fffffff007ff8b38:
// 0xfffffff007ff8b38: mov x21, x1
mov x21, x1
.globl _n51_wifi_core_code_fffffff007ff8b3c
_n51_wifi_core_code_fffffff007ff8b3c:
// 0xfffffff007ff8b3c: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff8b40
_n51_wifi_core_code_fffffff007ff8b40:
// 0xfffffff007ff8b40: adrp x8, #0xfffffff0088de000
nop
.globl _n51_wifi_core_code_fffffff007ff8b44
_n51_wifi_core_code_fffffff007ff8b44:
// 0xfffffff007ff8b44: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff8b48
_n51_wifi_core_code_fffffff007ff8b48:
// 0xfffffff007ff8b48: ldr x1, [x8, #0x880]
adrp x8, _n51_wifi_kernel_wake_filter_group@GOTPAGE
ldr x8, [x8, _n51_wifi_kernel_wake_filter_group@GOTPAGEOFF]
ldr x1, [x8]
.globl _n51_wifi_core_code_fffffff007ff8b4c
_n51_wifi_core_code_fffffff007ff8b4c:
// 0xfffffff007ff8b4c: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff8b50
_n51_wifi_core_code_fffffff007ff8b50:
// 0xfffffff007ff8b50: ldr x8, [x8, #0xc0]
ldr x8, [x8, #200]
.globl _n51_wifi_core_code_fffffff007ff8b54
_n51_wifi_core_code_fffffff007ff8b54:
// 0xfffffff007ff8b54: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff8b58
_n51_wifi_core_code_fffffff007ff8b58:
// 0xfffffff007ff8b58: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8b5c
_n51_wifi_core_code_fffffff007ff8b5c:
// 0xfffffff007ff8b5c: cbz w0, #0xfffffff007ff8b6c
cbz w0, _n51_wifi_core_code_fffffff007ff8b6c
.globl _n51_wifi_core_code_fffffff007ff8b60
_n51_wifi_core_code_fffffff007ff8b60:
// 0xfffffff007ff8b60: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff007ff8b64
_n51_wifi_core_code_fffffff007ff8b64:
// 0xfffffff007ff8b64: str w8, [x19]
str w8, [x19]
.globl _n51_wifi_core_code_fffffff007ff8b68
_n51_wifi_core_code_fffffff007ff8b68:
// 0xfffffff007ff8b68: b #0xfffffff007ff8bb0
b _n51_wifi_core_code_fffffff007ff8bb0
.globl _n51_wifi_core_code_fffffff007ff8b6c
_n51_wifi_core_code_fffffff007ff8b6c:
// 0xfffffff007ff8b6c: adrp x8, #0xfffffff0088de000
nop
.globl _n51_wifi_core_code_fffffff007ff8b70
_n51_wifi_core_code_fffffff007ff8b70:
// 0xfffffff007ff8b70: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff8b74
_n51_wifi_core_code_fffffff007ff8b74:
// 0xfffffff007ff8b74: ldr x1, [x8, #0x878]
adrp x8, _n51_wifi_kernel_network_filter_group@GOTPAGE
ldr x8, [x8, _n51_wifi_kernel_network_filter_group@GOTPAGEOFF]
ldr x1, [x8]
.globl _n51_wifi_core_code_fffffff007ff8b78
_n51_wifi_core_code_fffffff007ff8b78:
// 0xfffffff007ff8b78: ldr x8, [x21]
ldr x8, [x21]
.globl _n51_wifi_core_code_fffffff007ff8b7c
_n51_wifi_core_code_fffffff007ff8b7c:
// 0xfffffff007ff8b7c: ldr x8, [x8, #0xc0]
ldr x8, [x8, #200]
.globl _n51_wifi_core_code_fffffff007ff8b80
_n51_wifi_core_code_fffffff007ff8b80:
// 0xfffffff007ff8b80: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007ff8b84
_n51_wifi_core_code_fffffff007ff8b84:
// 0xfffffff007ff8b84: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8b88
_n51_wifi_core_code_fffffff007ff8b88:
// 0xfffffff007ff8b88: cbz w0, #0xfffffff007ff8bac
cbz w0, _n51_wifi_core_code_fffffff007ff8bac
.globl _n51_wifi_core_code_fffffff007ff8b8c
_n51_wifi_core_code_fffffff007ff8b8c:
// 0xfffffff007ff8b8c: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff8b90
_n51_wifi_core_code_fffffff007ff8b90:
// 0xfffffff007ff8b90: ldr x2, [x8, #0x730]
ldr x2, [x8, #1848]
.globl _n51_wifi_core_code_fffffff007ff8b94
_n51_wifi_core_code_fffffff007ff8b94:
// 0xfffffff007ff8b94: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff8b98
_n51_wifi_core_code_fffffff007ff8b98:
// 0xfffffff007ff8b98: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff8b9c
_n51_wifi_core_code_fffffff007ff8b9c:
// 0xfffffff007ff8b9c: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff8ba0
_n51_wifi_core_code_fffffff007ff8ba0:
// 0xfffffff007ff8ba0: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8ba4
_n51_wifi_core_code_fffffff007ff8ba4:
// 0xfffffff007ff8ba4: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff007ff8ba8
_n51_wifi_core_code_fffffff007ff8ba8:
// 0xfffffff007ff8ba8: br x2
br x2
.globl _n51_wifi_core_code_fffffff007ff8bac
_n51_wifi_core_code_fffffff007ff8bac:
// 0xfffffff007ff8bac: str wzr, [x19]
str wzr, [x19]
.globl _n51_wifi_core_code_fffffff007ff8bb0
_n51_wifi_core_code_fffffff007ff8bb0:
// 0xfffffff007ff8bb0: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ff8bb4
_n51_wifi_core_code_fffffff007ff8bb4:
// 0xfffffff007ff8bb4: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff8bb8
_n51_wifi_core_code_fffffff007ff8bb8:
// 0xfffffff007ff8bb8: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8bbc
_n51_wifi_core_code_fffffff007ff8bbc:
// 0xfffffff007ff8bbc: ldp x22, x21, [sp], #0x30
ldp x22, x21, [sp], #0x30
.globl _n51_wifi_core_code_fffffff007ff8bc0
_n51_wifi_core_code_fffffff007ff8bc0:
// 0xfffffff007ff8bc0: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff8bd4
_n51_wifi_core_code_fffffff007ff8bd4:
// 0xfffffff007ff8bd4: sub sp, sp, #0x30
sub sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ff8bd8
_n51_wifi_core_code_fffffff007ff8bd8:
// 0xfffffff007ff8bd8: stp x20, x19, [sp, #0x10]
stp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8bdc
_n51_wifi_core_code_fffffff007ff8bdc:
// 0xfffffff007ff8bdc: stp x29, x30, [sp, #0x20]
stp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff8be0
_n51_wifi_core_code_fffffff007ff8be0:
// 0xfffffff007ff8be0: add x29, sp, #0x20
add x29, sp, #0x20
.globl _n51_wifi_core_code_fffffff007ff8be4
_n51_wifi_core_code_fffffff007ff8be4:
// 0xfffffff007ff8be4: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007ff8be8
_n51_wifi_core_code_fffffff007ff8be8:
// 0xfffffff007ff8be8: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007ff8bec
_n51_wifi_core_code_fffffff007ff8bec:
// 0xfffffff007ff8bec: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff007ff8bf0
_n51_wifi_core_code_fffffff007ff8bf0:
// 0xfffffff007ff8bf0: ldr x1, [x8, #0x100]
adrp x8, _n51_wifi_core_data_fffffff00893c100@GOTPAGE
ldr x8, [x8, _n51_wifi_core_data_fffffff00893c100@GOTPAGEOFF]
ldr x1, [x8]
.globl _n51_wifi_core_code_fffffff007ff8bf4
_n51_wifi_core_code_fffffff007ff8bf4:
// 0xfffffff007ff8bf4: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff8bf8
_n51_wifi_core_code_fffffff007ff8bf8:
// 0xfffffff007ff8bf8: ldr x8, [x8, #0x100]
ldr x8, [x8, #264]
.globl _n51_wifi_core_code_fffffff007ff8bfc
_n51_wifi_core_code_fffffff007ff8bfc:
// 0xfffffff007ff8bfc: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8c00
_n51_wifi_core_code_fffffff007ff8c00:
// 0xfffffff007ff8c00: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff8c04
_n51_wifi_core_code_fffffff007ff8c04:
// 0xfffffff007ff8c04: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff8c08
_n51_wifi_core_code_fffffff007ff8c08:
// 0xfffffff007ff8c08: ldr x1, [x8, #0x538]
adrp x1, __ZN9OSBoolean10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN9OSBoolean10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff8c0c
_n51_wifi_core_code_fffffff007ff8c0c:
// 0xfffffff007ff8c0c: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff8c10
_n51_wifi_core_code_fffffff007ff8c10:
// 0xfffffff007ff8c10: cbz x0, #0xfffffff007ff8c50
cbz x0, _n51_wifi_core_code_fffffff007ff8c50
.globl _n51_wifi_core_code_fffffff007ff8c14
_n51_wifi_core_code_fffffff007ff8c14:
// 0xfffffff007ff8c14: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff8c18
_n51_wifi_core_code_fffffff007ff8c18:
// 0xfffffff007ff8c18: ldr x8, [x8, #0x70]
ldr x8, [x8, #120]
.globl _n51_wifi_core_code_fffffff007ff8c1c
_n51_wifi_core_code_fffffff007ff8c1c:
// 0xfffffff007ff8c1c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8c20
_n51_wifi_core_code_fffffff007ff8c20:
// 0xfffffff007ff8c20: cbz w0, #0xfffffff007ff8c50
cbz w0, _n51_wifi_core_code_fffffff007ff8c50
.globl _n51_wifi_core_code_fffffff007ff8c24
_n51_wifi_core_code_fffffff007ff8c24:
// 0xfffffff007ff8c24: ldr x8, [x20]
ldr x8, [x20]
.globl _n51_wifi_core_code_fffffff007ff8c28
_n51_wifi_core_code_fffffff007ff8c28:
// 0xfffffff007ff8c28: ldr x4, [x8, #0x490]
ldr x4, [x8, #1176]
.globl _n51_wifi_core_code_fffffff007ff8c2c
_n51_wifi_core_code_fffffff007ff8c2c:
// 0xfffffff007ff8c2c: adrp x2, #0xfffffff0087ca000
nop
.globl _n51_wifi_core_code_fffffff007ff8c30
_n51_wifi_core_code_fffffff007ff8c30:
// 0xfffffff007ff8c30: add x2, x2, #0x248
adrp x2, L_n51_core_startup_const_fffffff0087ca248@PAGE
add x2, x2, L_n51_core_startup_const_fffffff0087ca248@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8c34
_n51_wifi_core_code_fffffff007ff8c34:
// 0xfffffff007ff8c34: mov w3, #2
mov w3, #2
.globl _n51_wifi_core_code_fffffff007ff8c38
_n51_wifi_core_code_fffffff007ff8c38:
// 0xfffffff007ff8c38: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff8c3c
_n51_wifi_core_code_fffffff007ff8c3c:
// 0xfffffff007ff8c3c: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff8c40
_n51_wifi_core_code_fffffff007ff8c40:
// 0xfffffff007ff8c40: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff8c44
_n51_wifi_core_code_fffffff007ff8c44:
// 0xfffffff007ff8c44: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8c48
_n51_wifi_core_code_fffffff007ff8c48:
// 0xfffffff007ff8c48: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ff8c4c
_n51_wifi_core_code_fffffff007ff8c4c:
// 0xfffffff007ff8c4c: br x4
br x4
.globl _n51_wifi_core_code_fffffff007ff8c50
_n51_wifi_core_code_fffffff007ff8c50:
// 0xfffffff007ff8c50: ldr x8, [x19]
ldr x8, [x19]
.globl _n51_wifi_core_code_fffffff007ff8c54
_n51_wifi_core_code_fffffff007ff8c54:
// 0xfffffff007ff8c54: ldr x8, [x8, #0x490]
ldr x8, [x8, #1176]
.globl _n51_wifi_core_code_fffffff007ff8c58
_n51_wifi_core_code_fffffff007ff8c58:
// 0xfffffff007ff8c58: adrp x2, #0xfffffff0087ca000
nop
.globl _n51_wifi_core_code_fffffff007ff8c5c
_n51_wifi_core_code_fffffff007ff8c5c:
// 0xfffffff007ff8c5c: add x2, x2, #0x248
adrp x2, L_n51_core_startup_const_fffffff0087ca248@PAGE
add x2, x2, L_n51_core_startup_const_fffffff0087ca248@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8c60
_n51_wifi_core_code_fffffff007ff8c60:
// 0xfffffff007ff8c60: mov w3, #2
mov w3, #2
.globl _n51_wifi_core_code_fffffff007ff8c64
_n51_wifi_core_code_fffffff007ff8c64:
// 0xfffffff007ff8c64: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff8c68
_n51_wifi_core_code_fffffff007ff8c68:
// 0xfffffff007ff8c68: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007ff8c6c
_n51_wifi_core_code_fffffff007ff8c6c:
// 0xfffffff007ff8c6c: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8c70
_n51_wifi_core_code_fffffff007ff8c70:
// 0xfffffff007ff8c70: mov x20, x0
mov x20, x0
.globl _n51_wifi_core_code_fffffff007ff8c74
_n51_wifi_core_code_fffffff007ff8c74:
// 0xfffffff007ff8c74: cbz w0, #0xfffffff007ff8c8c
cbz w0, _n51_wifi_core_code_fffffff007ff8c8c
.globl _n51_wifi_core_code_fffffff007ff8c78
_n51_wifi_core_code_fffffff007ff8c78:
// 0xfffffff007ff8c78: ldr x0, [x19, #0x1db0]
ldr x0, [x19, #7632]
.globl _n51_wifi_core_code_fffffff007ff8c7c
_n51_wifi_core_code_fffffff007ff8c7c:
// 0xfffffff007ff8c7c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff007ff8c80
_n51_wifi_core_code_fffffff007ff8c80:
// 0xfffffff007ff8c80: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff007ff8c84
_n51_wifi_core_code_fffffff007ff8c84:
// 0xfffffff007ff8c84: cmp w8, #2
cmp w8, #2
.globl _n51_wifi_core_code_fffffff007ff8c88
_n51_wifi_core_code_fffffff007ff8c88:
// 0xfffffff007ff8c88: b.ge #0xfffffff007ff8ca0
b.ge _n51_wifi_core_code_fffffff007ff8ca0
.globl _n51_wifi_core_code_fffffff007ff8c8c
_n51_wifi_core_code_fffffff007ff8c8c:
// 0xfffffff007ff8c8c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007ff8c90
_n51_wifi_core_code_fffffff007ff8c90:
// 0xfffffff007ff8c90: ldp x29, x30, [sp, #0x20]
ldp x29, x30, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff007ff8c94
_n51_wifi_core_code_fffffff007ff8c94:
// 0xfffffff007ff8c94: ldp x20, x19, [sp, #0x10]
ldp x20, x19, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8c98
_n51_wifi_core_code_fffffff007ff8c98:
// 0xfffffff007ff8c98: add sp, sp, #0x30
add sp, sp, #0x30
.globl _n51_wifi_core_code_fffffff007ff8c9c
_n51_wifi_core_code_fffffff007ff8c9c:
// 0xfffffff007ff8c9c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff8ca0
_n51_wifi_core_code_fffffff007ff8ca0:
// 0xfffffff007ff8ca0: mov w8, #0x3a3e
mov w8, #0x3a3e
.globl _n51_wifi_core_code_fffffff007ff8ca4
_n51_wifi_core_code_fffffff007ff8ca4:
// 0xfffffff007ff8ca4: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8ca8
_n51_wifi_core_code_fffffff007ff8ca8:
// 0xfffffff007ff8ca8: add x9, x9, #0xc07
adrp x9, L_n51_core_startup_string_fffffff007245c07@PAGE
add x9, x9, L_n51_core_startup_string_fffffff007245c07@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8cac
_n51_wifi_core_code_fffffff007ff8cac:
// 0xfffffff007ff8cac: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff007ff8cb0
_n51_wifi_core_code_fffffff007ff8cb0:
// 0xfffffff007ff8cb0: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff007ff8cb4
_n51_wifi_core_code_fffffff007ff8cb4:
// 0xfffffff007ff8cb4: add x1, x1, #0xbdf
adrp x1, L_n51_core_startup_string_fffffff007245bdf@PAGE
add x1, x1, L_n51_core_startup_string_fffffff007245bdf@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8cb8
_n51_wifi_core_code_fffffff007ff8cb8:
// 0xfffffff007ff8cb8: bl #0xfffffff007f69a00
bl _n51_wifi_ioctl_native_fffffff005f56978
.globl _n51_wifi_core_code_fffffff007ff8cbc
_n51_wifi_core_code_fffffff007ff8cbc:
// 0xfffffff007ff8cbc: b #0xfffffff007ff8c8c
b _n51_wifi_core_code_fffffff007ff8c8c
.globl _n51_wifi_core_code_fffffff007ff8d4c
_n51_wifi_core_code_fffffff007ff8d4c:
// 0xfffffff007ff8d4c: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff007ff8d50
_n51_wifi_core_code_fffffff007ff8d50:
// 0xfffffff007ff8d50: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8d54
_n51_wifi_core_code_fffffff007ff8d54:
// 0xfffffff007ff8d54: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007ff8d58
_n51_wifi_core_code_fffffff007ff8d58:
// 0xfffffff007ff8d58: mov x19, x1
mov x19, x1
.globl _n51_wifi_core_code_fffffff007ff8d5c
_n51_wifi_core_code_fffffff007ff8d5c:
// 0xfffffff007ff8d5c: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff8d60
_n51_wifi_core_code_fffffff007ff8d60:
// 0xfffffff007ff8d60: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff8d64
_n51_wifi_core_code_fffffff007ff8d64:
// 0xfffffff007ff8d64: ldr x8, [x8, #0xa20]
adrp x8, _n51_wifi_core_parent_configureInterface@GOTPAGE
ldr x8, [x8, _n51_wifi_core_parent_configureInterface@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff8d68
_n51_wifi_core_code_fffffff007ff8d68:
// 0xfffffff007ff8d68: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8d6c
_n51_wifi_core_code_fffffff007ff8d6c:
// 0xfffffff007ff8d6c: cbz w0, #0xfffffff007ff8dac
cbz w0, _n51_wifi_core_code_fffffff007ff8dac
.globl _n51_wifi_core_code_fffffff007ff8d70
_n51_wifi_core_code_fffffff007ff8d70:
// 0xfffffff007ff8d70: adrp x8, #0xfffffff00747b000
nop
.globl _n51_wifi_core_code_fffffff007ff8d74
_n51_wifi_core_code_fffffff007ff8d74:
// 0xfffffff007ff8d74: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff8d78
_n51_wifi_core_code_fffffff007ff8d78:
// 0xfffffff007ff8d78: ldr x1, [x8, #0xce8]
adrp x1, __ZN16IO80211Interface10gMetaClassE@GOTPAGE
ldr x1, [x1, __ZN16IO80211Interface10gMetaClassE@GOTPAGEOFF]
.globl _n51_wifi_core_code_fffffff007ff8d7c
_n51_wifi_core_code_fffffff007ff8d7c:
// 0xfffffff007ff8d7c: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007ff8d80
_n51_wifi_core_code_fffffff007ff8d80:
// 0xfffffff007ff8d80: bl #0xfffffff007bd8c40
bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
.globl _n51_wifi_core_code_fffffff007ff8d84
_n51_wifi_core_code_fffffff007ff8d84:
// 0xfffffff007ff8d84: cbz x0, #0xfffffff007ff8db0
cbz x0, _n51_wifi_core_code_fffffff007ff8db0
.globl _n51_wifi_core_code_fffffff007ff8d88
_n51_wifi_core_code_fffffff007ff8d88:
// 0xfffffff007ff8d88: adrp x8, #0xfffffff0073e0000
nop
.globl _n51_wifi_core_code_fffffff007ff8d8c
_n51_wifi_core_code_fffffff007ff8d8c:
// 0xfffffff007ff8d8c: nop 
nop 
.globl _n51_wifi_core_code_fffffff007ff8d90
_n51_wifi_core_code_fffffff007ff8d90:
// 0xfffffff007ff8d90: ldr x8, [x8, #0x670]
adrp x8, _kOSBooleanTrue@GOTPAGE
ldr x8, [x8, _kOSBooleanTrue@GOTPAGEOFF]
ldr x8, [x8]
.globl _n51_wifi_core_code_fffffff007ff8d94
_n51_wifi_core_code_fffffff007ff8d94:
// 0xfffffff007ff8d94: ldr x2, [x8]
ldr x2, [x8]
.globl _n51_wifi_core_code_fffffff007ff8d98
_n51_wifi_core_code_fffffff007ff8d98:
// 0xfffffff007ff8d98: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff007ff8d9c
_n51_wifi_core_code_fffffff007ff8d9c:
// 0xfffffff007ff8d9c: ldr x8, [x8, #0xc0]
ldr x8, [x8, #200]
.globl _n51_wifi_core_code_fffffff007ff8da0
_n51_wifi_core_code_fffffff007ff8da0:
// 0xfffffff007ff8da0: adrp x1, #0xfffffff0071ca000
nop
.globl _n51_wifi_core_code_fffffff007ff8da4
_n51_wifi_core_code_fffffff007ff8da4:
// 0xfffffff007ff8da4: add x1, x1, #0xdd6
adrp x1, L_n51_core_startup_string_fffffff0071cadd6@PAGE
add x1, x1, L_n51_core_startup_string_fffffff0071cadd6@PAGEOFF
.globl _n51_wifi_core_code_fffffff007ff8da8
_n51_wifi_core_code_fffffff007ff8da8:
// 0xfffffff007ff8da8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff007ff8dac
_n51_wifi_core_code_fffffff007ff8dac:
// 0xfffffff007ff8dac: mov w0, #1
mov w0, #1
.globl _n51_wifi_core_code_fffffff007ff8db0
_n51_wifi_core_code_fffffff007ff8db0:
// 0xfffffff007ff8db0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007ff8db4
_n51_wifi_core_code_fffffff007ff8db4:
// 0xfffffff007ff8db4: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff007ff8db8
_n51_wifi_core_code_fffffff007ff8db8:
// 0xfffffff007ff8db8: ret 
ret 
.section __TEXT,__const
.p2align 4
L_n51_core_startup_const_fffffff00701ec40:
.byte 0,0,0,0,16,0,0,0
L_n51_core_startup_const_fffffff0087ca248:
.byte 1,0,0,0,0,0,0,0,0,128,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
.section __DATA_CONST,__const
.p2align 3
.section __TEXT,__cstring,cstring_literals
L_n51_core_startup_string_fffffff0071bfe78:
.byte 115,116,97,114,116,0
L_n51_core_startup_string_fffffff0071c6920:
.byte 116,114,117,101,0
L_n51_core_startup_string_fffffff0071c6925:
.byte 102,97,108,115,101,0
L_n51_core_startup_string_fffffff0071ca9a3:
.byte 119,105,108,108,84,101,114,109,105,110,97,116,101,0
L_n51_core_startup_string_fffffff0071cadd6:
.byte 73,79,78,101,116,119,111,114,107,78,111,66,83,68,65,116,116,97,99,104,0
L_n51_core_startup_string_fffffff0071d39ec:
.byte 69,110,97,98,108,101,100,0
L_n51_core_startup_string_fffffff0071e0b18:
.byte 67,114,101,97,116,101,0
L_n51_core_startup_string_fffffff0071e67fe:
.byte 115,101,116,80,114,111,112,101,114,116,105,101,115,0
L_n51_core_startup_string_fffffff00720c890:
.byte 68,105,115,97,98,108,101,100,0
L_n51_core_startup_string_fffffff00723caf0:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,86,50,45,52,54,53,0
L_n51_core_startup_string_fffffff00723cb03:
.byte 65,117,103,32,49,57,32,50,48,50,53,32,49,52,58,51,55,58,53,49,0
L_n51_core_startup_string_fffffff00723ffb6:
.byte 34,65,112,112,108,101,66,67,77,87,76,65,78,86,50,45,52,54,53,34,0
L_n51_core_startup_string_fffffff00723ffcb:
.byte 114,101,108,101,97,115,101,0
L_n51_core_startup_string_fffffff007245bdf:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,114,101,103,105,115,116,101,114,32,112,111,119,101,114,32,100,114,105,118,101,114,10,0
L_n51_core_startup_string_fffffff007245c07:
.byte 114,101,103,105,115,116,101,114,87,105,116,104,80,111,108,105,99,121,77,97,107,101,114,0
L_n51_core_startup_string_fffffff007245e87:
.byte 37,115,64,37,100,58,33,33,10,0
L_n51_core_startup_string_fffffff007245e91:
.byte 110,101,119,85,115,101,114,67,108,105,101,110,116,0
L_n51_core_startup_string_fffffff007245e9f:
.byte 37,115,64,37,100,58,32,110,101,119,32,65,112,112,108,101,66,67,77,87,76,65,78,85,115,101,114,67,108,105,101,110,116,32,102,97,105,108,10,0
L_n51_core_startup_string_fffffff007245ec7:
.byte 37,115,64,37,100,58,32,110,101,119,32,105,110,105,116,87,105,116,104,84,97,115,107,32,102,97,105,108,10,0
L_n51_core_startup_string_fffffff007245ee5:
.byte 37,115,64,37,100,58,32,97,116,116,97,99,104,32,102,97,105,108,10,0
L_n51_core_startup_string_fffffff007245ef9:
.byte 37,115,64,37,100,58,32,119,114,111,110,103,32,116,121,112,101,32,37,108,100,10,0
L_n51_core_startup_string_fffffff007245f10:
.byte 37,115,64,37,100,58,32,115,117,112,101,114,58,58,115,116,97,114,116,40,112,114,111,118,105,100,101,114,41,32,102,97,105,108,101,100,10,0
L_n51_core_startup_string_fffffff007245f36:
.byte 37,115,58,58,37,115,40,41,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,100,101,98,117,103,32,108,111,103,103,101,114,33,10,0
L_n51_core_startup_string_fffffff007245f60:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,114,101,97,116,101,32,97,32,112,114,111,118,105,115,105,111,110,105,110,103,32,109,97,110,97,103,101,114,10,0
L_n51_core_startup_string_fffffff007245f90:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,112,114,111,99,101,115,115,32,112,114,111,118,105,115,105,111,110,105,110,103,32,100,97,116,97,10,0
L_n51_core_startup_string_fffffff007245fbc:
.byte 37,115,64,37,100,58,32,99,97,108,108,98,97,99,107,32,97,108,108,111,99,97,116,105,111,110,32,102,97,105,108,117,114,101,10,0
L_n51_core_startup_string_fffffff007245fe0:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,99,111,109,109,97,110,100,32,103,97,116,101,32,102,114,111,109,32,115,117,112,101,114,99,108,97,115,115,10,0
L_n51_core_startup_string_fffffff007246013:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,119,97,116,99,104,100,111,103,32,116,105,109,101,114,10,0
L_n51_core_startup_string_fffffff007246038:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,103,101,116,32,108,105,110,107,32,105,110,97,99,116,105,118,105,116,121,32,116,105,109,101,114,10,0
L_n51_core_startup_string_fffffff007246064:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,67,104,97,110,73,110,102,111,84,105,109,101,114,32,116,105,109,101,114,10,0
L_n51_core_startup_string_fffffff007246091:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,100,105,115,97,98,108,101,72,111,115,116,67,111,117,110,116,114,121,67,111,100,101,32,116,105,109,101,114,10,0
L_n51_core_startup_string_fffffff0072460c7:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,102,83,79,67,84,105,109,101,111,117,116,32,116,105,109,101,114,10,0
L_n51_core_startup_string_fffffff0072460f2:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,83,116,111,112,119,97,116,99,104,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff00724611d:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,67,109,100,32,109,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff00724614a:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,112,111,119,101,114,32,99,104,97,110,103,101,100,32,105,110,116,101,114,114,117,112,116,32,101,118,101,110,116,32,115,111,117,114,99,101,10,0
L_n51_core_startup_string_fffffff007246188:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,80,107,116,32,116,114,97,110,115,109,105,116,116,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff0072461b9:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,67,111,110,102,105,103,77,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff0072461e8:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,83,99,97,110,32,109,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff007246216:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,102,80,111,119,101,114,77,97,110,97,103,101,114,32,77,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff00724624d:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,74,111,105,110,32,109,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff00724627b:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,78,101,116,32,109,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff0072462a8:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,84,101,115,116,32,109,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff0072462d6:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,76,101,97,107,121,65,112,80,97,114,115,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff007246305:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,84,105,109,101,75,101,101,112,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff007246331:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,71,65,83,32,77,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff00724635e:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,66,71,83,99,97,110,32,77,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff00724638e:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,69,110,116,101,114,112,114,105,115,101,32,77,97,110,97,103,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff0072463c2:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,46,66,117,105,108,100,84,97,103,0
L_n51_core_startup_string_fffffff0072463d8:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,46,66,117,105,108,100,84,97,103,71,105,116,0
L_n51_core_startup_string_fffffff0072463f1:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,46,66,117,105,108,100,68,97,116,101,0
L_n51_core_startup_string_fffffff007246408:
.byte 65,112,112,108,101,66,67,77,87,76,65,78,46,66,117,105,108,100,84,121,112,101,0
L_n51_core_startup_string_fffffff00724641f:
.byte 37,115,64,37,100,58,32,112,114,101,112,97,114,101,77,101,100,105,117,109,32,102,97,105,108,101,100,10,0
L_n51_core_startup_string_fffffff00724643c:
.byte 37,115,64,37,100,58,83,116,97,114,116,105,110,103,32,119,105,116,104,32,77,65,67,32,65,100,100,114,101,115,115,58,32,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,58,37,48,50,120,10,0
L_n51_core_startup_string_fffffff00724647c:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,97,116,116,97,99,104,32,110,101,116,119,111,114,107,32,105,110,116,101,114,102,97,99,101,10,0
L_n51_core_startup_string_fffffff0072464a7:
.byte 37,115,64,37,100,58,32,102,97,105,108,101,100,32,116,111,32,114,101,103,105,115,116,101,114,32,112,111,119,101,114,100,111,119,110,32,110,111,116,105,102,105,101,114,10,0
L_n51_core_startup_string_fffffff0072464d5:
.byte 119,108,97,110,46,115,99,97,110,97,108,103,0
L_n51_core_startup_string_fffffff0072464e2:
.byte 110,111,45,119,97,112,105,0
L_n51_core_startup_string_fffffff0072464ea:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,119,114,105,116,101,32,112,114,111,112,101,114,116,121,32,34,37,115,34,32,61,32,116,114,117,101,32,105,110,116,111,32,114,101,103,105,115,116,114,121,10,0
L_n51_core_startup_string_fffffff007246525:
.byte 87,65,80,73,69,110,97,98,108,101,100,0
L_n51_core_startup_string_fffffff007246531:
.byte 37,115,64,37,100,58,102,97,105,108,101,100,32,116,111,32,112,111,112,117,108,97,116,101,32,114,101,113,117,101,115,116,101,100,32,102,105,108,101,115,10,0
L_n51_core_startup_string_fffffff00724655b:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,114,101,103,105,115,116,101,114,32,119,105,116,104,32,37,115,32,40,37,112,41,44,32,37,115,10,0
L_n51_core_startup_string_fffffff007246587:
.byte 37,115,64,37,100,58,32,85,110,97,98,108,101,32,116,111,32,99,114,101,97,116,101,32,65,112,112,108,101,66,67,77,87,76,65,78,67,111,114,101,70,105,114,109,119,97,114,101,76,111,97,100,101,114,32,111,98,106,101,99,116,33,10,0
L_n51_core_startup_string_fffffff007249b7f:
.byte 83,111,67,32,82,65,77,0
L_n51_core_startup_string_fffffff007249b87:
.byte 37,115,64,37,100,58,100,101,98,117,103,103,105,110,103,32,110,111,116,32,97,108,108,111,119,101,100,59,32,103,111,32,97,119,97,121,33,10,0
L_n51_core_startup_string_fffffff007249bae:
.byte 37,115,64,37,100,58,32,34,83,111,67,32,82,65,77,34,32,109,117,115,116,32,98,101,32,97,32,115,116,114,105,110,103,10,0
L_n51_core_startup_string_fffffff007249bd1:
.byte 68,101,108,101,116,101,0
L_n51_core_startup_string_fffffff007249bd8:
.byte 37,115,64,37,100,58,32,114,101,109,111,118,101,100,32,112,114,111,112,101,114,116,121,32,40,83,111,67,32,82,65,77,41,10,0
L_n51_core_startup_string_fffffff007249bfb:
.byte 37,115,64,37,100,58,32,114,101,97,100,32,83,111,67,32,82,65,77,32,58,32,117,110,107,110,111,119,110,32,99,111,109,109,97,110,100,32,40,67,114,101,97,116,101,47,68,101,108,101,116,101,41,10,0
L_n51_core_startup_string_fffffff007249c32:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,87,111,87,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff007249c4c:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,69,110,97,98,108,101,87,111,87,0
L_n51_core_startup_string_fffffff007249c66:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,69,110,97,98,108,101,87,111,87,79,110,67,97,112,116,105,118,101,0
L_n51_core_startup_string_fffffff007249c89:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,69,110,97,98,108,101,76,111,119,80,119,114,65,115,115,111,99,77,111,100,101,0
L_n51_core_startup_string_fffffff007249caf:
.byte 37,115,64,37,100,58,76,111,119,32,80,111,119,101,114,32,83,108,101,101,112,32,69,110,97,98,108,101,100,10,0
L_n51_core_startup_string_fffffff007249cce:
.byte 37,115,64,37,100,58,76,111,119,32,80,111,119,101,114,32,83,108,101,101,112,32,68,105,115,97,98,108,101,100,10,0
L_n51_core_startup_string_fffffff007249cee:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,68,117,97,108,80,111,119,101,114,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff007249d0e:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,68,117,97,108,80,111,119,101,114,67,97,108,108,73,110,80,114,111,103,114,101,115,115,0
L_n51_core_startup_string_fffffff007249d36:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,68,117,97,108,80,111,119,101,114,67,101,108,108,117,108,97,114,84,120,83,116,97,114,116,101,100,0
L_n51_core_startup_string_fffffff007249d61:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,72,101,97,114,116,66,101,97,116,0
L_n51_core_startup_string_fffffff007249d7b:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,66,71,83,99,97,110,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff007249d98:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,68,72,67,80,82,101,110,101,119,97,108,87,97,107,101,83,99,104,101,100,117,108,101,100,0
L_n51_core_startup_string_fffffff007249dc1:
.byte 37,115,64,37,100,58,65,99,116,105,118,101,32,100,117,114,105,110,103,32,115,108,101,101,112,32,115,117,112,112,111,114,116,101,100,32,40,37,115,41,10,0
L_n51_core_startup_string_fffffff007249deb:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,73,80,86,52,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff007249e06:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,73,80,86,52,82,111,117,116,101,114,65,100,100,114,101,115,115,0
L_n51_core_startup_string_fffffff007249e28:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,73,80,86,52,65,100,100,114,101,115,115,0
L_n51_core_startup_string_fffffff007249e44:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,117,116,101,114,77,65,67,65,100,100,114,101,115,115,0
L_n51_core_startup_string_fffffff007249e65:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,87,105,70,105,80,114,105,109,97,114,121,0
L_n51_core_startup_string_fffffff007249e81:
.byte 77,87,83,95,67,111,101,120,95,69,110,97,98,108,101,100,95,67,104,97,110,110,101,108,115,0
L_n51_core_startup_string_fffffff007249e9b:
.byte 77,87,83,95,65,103,103,114,101,115,115,111,114,95,67,104,97,110,110,101,108,80,97,114,97,109,101,116,101,114,115,0
L_n51_core_startup_string_fffffff007249ebb:
.byte 77,87,83,95,65,103,103,114,101,115,115,111,114,95,70,114,97,109,101,67,111,110,102,105,103,0
L_n51_core_startup_string_fffffff007249ed5:
.byte 37,115,64,37,100,58,69,114,114,111,114,58,32,107,77,87,83,67,111,101,120,73,111,86,97,114,67,109,100,95,109,119,115,95,102,114,97,109,101,95,99,111,110,102,105,103,32,32,45,45,32,105,115,32,110,111,116,32,115,117,112,112,111,114,116,101,100,32,105,110,32,102,105,114,109,119,97,114,101,32,121,101,116,10,0
L_n51_core_startup_string_fffffff007249f2a:
.byte 115,101,116,77,87,83,67,111,101,120,73,111,86,97,114,115,65,115,121,110,99,95,109,119,115,95,97,103,103,70,114,97,109,101,95,99,111,110,102,105,103,0
L_n51_core_startup_string_fffffff007249f54:
.byte 77,87,83,95,87,67,73,95,83,105,103,110,97,108,105,110,103,95,67,111,110,102,105,103,0
L_n51_core_startup_string_fffffff007249f6d:
.byte 77,87,83,95,87,76,65,78,95,82,88,95,80,82,73,95,84,72,82,69,83,72,79,76,68,0
L_n51_core_startup_string_fffffff007249f87:
.byte 77,87,83,95,83,87,68,73,86,95,82,88,95,80,79,76,73,67,89,0
L_n51_core_startup_string_fffffff007249f9b:
.byte 77,87,83,95,83,87,68,73,86,95,84,88,95,80,79,76,73,67,89,0
L_n51_core_startup_string_fffffff007249faf:
.byte 77,87,83,95,83,87,68,73,86,95,67,69,76,76,95,80,79,76,73,67,89,0
L_n51_core_startup_string_fffffff007249fc5:
.byte 77,87,83,95,83,67,65,78,95,70,82,69,81,0
L_n51_core_startup_string_fffffff007249fd3:
.byte 77,87,83,95,83,67,65,78,95,70,82,69,81,95,73,78,68,69,88,0
L_n51_core_startup_string_fffffff007249fe7:
.byte 77,87,83,95,83,67,65,78,95,70,82,69,81,95,67,72,65,78,78,69,76,83,0
L_n51_core_startup_string_fffffff007249ffe:
.byte 37,115,64,37,100,58,83,101,116,116,105,110,103,32,77,87,83,95,83,67,65,78,95,70,82,69,81,95,67,72,65,78,78,69,76,83,32,116,111,32,37,100,32,48,120,37,120,32,48,120,37,120,32,48,120,37,120,32,48,120,37,120,10,0
L_n51_core_startup_string_fffffff00724a03e:
.byte 37,115,64,37,100,58,80,97,114,97,109,101,116,101,114,115,32,109,105,115,115,105,110,103,33,33,33,10,0
L_n51_core_startup_string_fffffff00724a05b:
.byte 77,87,83,95,83,69,84,95,76,84,69,95,84,68,68,95,77,79,68,69,0
L_n51_core_startup_string_fffffff00724a070:
.byte 37,115,64,37,100,58,83,101,116,116,105,110,103,32,77,87,83,95,83,69,84,95,76,84,69,95,84,68,68,95,77,79,68,69,32,99,104,97,110,110,101,108,115,32,98,105,116,109,97,112,32,37,48,56,120,10,0
L_n51_core_startup_string_fffffff00724a0a9:
.byte 37,115,64,37,100,58,109,111,114,101,32,99,104,97,110,110,101,108,115,32,116,104,97,116,32,65,80,80,76,69,56,48,50,49,49,95,77,65,88,95,67,72,65,78,78,69,76,83,32,40,37,100,41,10,0
L_n51_core_startup_string_fffffff00724a0e0:
.byte 77,87,83,95,65,78,84,69,78,78,65,95,83,69,76,69,67,84,73,79,78,0
L_n51_core_startup_string_fffffff00724a0f6:
.byte 37,115,64,37,100,58,83,101,116,116,105,110,103,32,77,87,83,95,65,78,84,69,78,78,65,95,83,69,76,69,67,84,73,79,78,32,102,65,110,116,101,110,110,97,83,101,108,101,99,116,105,111,110,32,97,114,114,97,121,32,37,100,32,37,100,32,37,100,32,37,100,10,0
L_n51_core_startup_string_fffffff00724a13f:
.byte 37,115,64,37,100,58,69,120,112,101,99,116,101,100,32,97,114,114,97,121,32,111,102,32,52,44,32,103,111,116,32,37,100,10,0
L_n51_core_startup_string_fffffff00724a162:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,77,73,83,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff00724a17c:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,77,97,120,65,108,108,111,119,83,84,65,115,0
L_n51_core_startup_string_fffffff00724a199:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff00724a1b4:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,77,117,108,116,105,65,80,0
L_n51_core_startup_string_fffffff00724a1d0:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,80,114,111,102,105,108,101,0
L_n51_core_startup_string_fffffff00724a1ec:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,80,114,111,102,105,108,101,79,102,102,115,101,116,0
L_n51_core_startup_string_fffffff00724a20e:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,73,80,86,54,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff00724a229:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,73,80,86,54,65,100,100,114,101,115,115,0
L_n51_core_startup_string_fffffff00724a245:
.byte 37,115,64,37,100,58,32,84,111,111,32,77,97,110,121,32,73,80,86,54,32,65,100,100,114,101,115,115,101,115,44,32,77,65,88,32,76,105,109,105,116,32,105,115,32,37,100,32,10,0
L_n51_core_startup_string_fffffff00724a277:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,66,71,68,121,110,97,109,105,99,80,114,111,102,105,108,101,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff00724a29e:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,68,101,118,105,99,101,79,118,101,114,114,105,100,101,115,0
L_n51_core_startup_string_fffffff00724a2be:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,80,109,65,108,101,114,116,79,118,101,114,114,105,100,101,0
L_n51_core_startup_string_fffffff00724a2de:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,79,118,101,114,114,105,100,101,0
L_n51_core_startup_string_fffffff00724a2fb:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,76,111,119,82,115,115,105,84,104,114,101,115,104,111,108,100,0
L_n51_core_startup_string_fffffff00724a320:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,77,97,120,83,99,97,110,80,101,114,105,111,100,0
L_n51_core_startup_string_fffffff00724a342:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,73,110,105,116,105,97,108,70,117,108,108,83,99,97,110,67,111,117,110,116,0
L_n51_core_startup_string_fffffff00724a36b:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,70,117,108,108,83,99,97,110,80,101,114,105,111,100,0
L_n51_core_startup_string_fffffff00724a38e:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,80,97,114,116,105,97,108,83,99,97,110,80,101,114,105,111,100,0
L_n51_core_startup_string_fffffff00724a3b4:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,83,99,97,110,66,97,99,107,111,102,102,77,117,108,116,105,112,108,105,101,114,0
L_n51_core_startup_string_fffffff00724a3de:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,84,97,114,103,101,116,82,115,115,105,68,101,108,116,97,0
L_n51_core_startup_string_fffffff00724a402:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,66,111,111,115,116,82,115,115,105,84,104,114,101,115,104,111,108,100,0
L_n51_core_startup_string_fffffff00724a429:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,111,97,109,66,111,111,115,116,82,115,115,105,68,101,108,116,97,0
L_n51_core_startup_string_fffffff00724a44c:
.byte 80,79,87,69,82,95,80,82,79,70,73,76,69,0
L_n51_core_startup_string_fffffff00724a45a:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,77,73,77,79,80,111,119,101,114,83,97,118,101,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff00724a47e:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,82,97,100,105,111,77,79,68,69,0
L_n51_core_startup_string_fffffff00724a498:
.byte 85,110,76,111,99,107,101,100,44,32,67,97,110,32,83,119,105,116,99,104,32,116,111,32,77,73,77,79,0
L_n51_core_startup_string_fffffff00724a4b5:
.byte 76,79,67,75,69,68,44,32,67,97,110,32,83,119,105,116,99,104,32,116,111,32,83,73,83,79,0
L_n51_core_startup_string_fffffff00724a4d0:
.byte 37,115,64,37,100,58,77,73,77,79,95,80,83,58,32,68,101,118,105,99,101,32,37,115,32,32,77,111,100,101,10,0
L_n51_core_startup_string_fffffff00724a4f0:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,66,97,116,116,101,114,121,83,97,118,101,77,111,100,101,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff00724a516:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,66,97,116,116,101,114,121,83,97,118,101,77,111,100,101,83,116,97,116,101,0
L_n51_core_startup_string_fffffff00724a53b:
.byte 37,115,64,37,100,58,77,73,77,79,95,80,83,58,32,66,97,116,116,101,114,121,32,83,97,118,101,32,77,111,100,101,32,61,32,37,115,32,32,10,0
L_n51_core_startup_string_fffffff00724a564:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,70,97,99,101,84,105,109,101,87,105,70,105,67,97,108,108,105,110,103,83,116,97,116,117,115,80,97,114,97,109,115,0
L_n51_core_startup_string_fffffff00724a594:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,67,97,108,108,83,116,97,116,117,115,0
L_n51_core_startup_string_fffffff00724a5af:
.byte 83,116,97,114,116,101,100,0
L_n51_core_startup_string_fffffff00724a5b7:
.byte 84,101,114,109,105,110,97,116,101,100,0
L_n51_core_startup_string_fffffff00724a5c2:
.byte 37,115,64,37,100,58,77,73,77,79,95,80,83,58,32,70,97,99,101,84,105,109,101,47,87,105,70,105,32,67,97,108,108,32,61,32,37,115,10,0
L_n51_core_startup_string_fffffff00724e942:
.byte 70,105,114,109,119,97,114,101,76,111,97,100,101,100,0
L_n51_core_startup_string_fffffff0072525b1:
.byte 73,79,56,48,50,49,49,73,110,116,101,114,102,97,99,101,84,114,105,103,103,101,114,101,100,68,105,115,99,111,110,110,101,99,116,69,110,0
L_n51_core_startup_string_fffffff00725aca5:
.byte 37,115,64,37,100,58,32,70,97,105,108,101,100,32,116,111,32,99,114,101,97,116,101,32,84,97,115,107,109,97,115,116,101,114,10,0
