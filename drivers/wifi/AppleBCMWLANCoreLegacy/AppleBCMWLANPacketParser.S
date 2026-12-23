/* Apple Inc. N51 16H88 packet-header length parser and UDP helper. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007fe9868
_n51_wifi_core_code_fffffff007fe9868:
// 0xfffffff007fe9868: sub sp, sp, #0xa0
sub sp, sp, #0xa0
.globl _n51_wifi_core_code_fffffff007fe986c
_n51_wifi_core_code_fffffff007fe986c:
// 0xfffffff007fe986c: stp x24, x23, [sp, #0x60]
stp x24, x23, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007fe9870
_n51_wifi_core_code_fffffff007fe9870:
// 0xfffffff007fe9870: stp x22, x21, [sp, #0x70]
stp x22, x21, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007fe9874
_n51_wifi_core_code_fffffff007fe9874:
// 0xfffffff007fe9874: stp x20, x19, [sp, #0x80]
stp x20, x19, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007fe9878
_n51_wifi_core_code_fffffff007fe9878:
// 0xfffffff007fe9878: stp x29, x30, [sp, #0x90]
stp x29, x30, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007fe987c
_n51_wifi_core_code_fffffff007fe987c:
// 0xfffffff007fe987c: add x29, sp, #0x90
add x29, sp, #0x90
.globl _n51_wifi_core_code_fffffff007fe9880
_n51_wifi_core_code_fffffff007fe9880:
// 0xfffffff007fe9880: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff007fe9884
_n51_wifi_core_code_fffffff007fe9884:
// 0xfffffff007fe9884: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fe9888
_n51_wifi_core_code_fffffff007fe9888:
// 0xfffffff007fe9888: mov x22, #0
mov x22, #0
.globl _n51_wifi_core_code_fffffff007fe988c
_n51_wifi_core_code_fffffff007fe988c:
// 0xfffffff007fe988c: cbz x1, #0xfffffff007fe98b0
cbz x1, _n51_wifi_core_code_fffffff007fe98b0
.globl _n51_wifi_core_code_fffffff007fe9890
_n51_wifi_core_code_fffffff007fe9890:
// 0xfffffff007fe9890: mov x21, x20
mov x21, x20
.globl _n51_wifi_core_code_fffffff007fe9894
_n51_wifi_core_code_fffffff007fe9894:
// 0xfffffff007fe9894: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fe9898
_n51_wifi_core_code_fffffff007fe9898:
// 0xfffffff007fe9898: bl #0xfffffff007ae2ee4
bl _mbuf_len
.globl _n51_wifi_core_code_fffffff007fe989c
_n51_wifi_core_code_fffffff007fe989c:
// 0xfffffff007fe989c: add x22, x0, x22
add x22, x0, x22
.globl _n51_wifi_core_code_fffffff007fe98a0
_n51_wifi_core_code_fffffff007fe98a0:
// 0xfffffff007fe98a0: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff007fe98a4
_n51_wifi_core_code_fffffff007fe98a4:
// 0xfffffff007fe98a4: bl #0xfffffff007ae2e98
bl _mbuf_next
.globl _n51_wifi_core_code_fffffff007fe98a8
_n51_wifi_core_code_fffffff007fe98a8:
// 0xfffffff007fe98a8: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff007fe98ac
_n51_wifi_core_code_fffffff007fe98ac:
// 0xfffffff007fe98ac: cbnz x0, #0xfffffff007fe9894
cbnz x0, _n51_wifi_core_code_fffffff007fe9894
.globl _n51_wifi_core_code_fffffff007fe98b0
_n51_wifi_core_code_fffffff007fe98b0:
// 0xfffffff007fe98b0: cmp x22, w19, sxtw
cmp x22, w19, sxtw
.globl _n51_wifi_core_code_fffffff007fe98b4
_n51_wifi_core_code_fffffff007fe98b4:
// 0xfffffff007fe98b4: b.lo #0xfffffff007fe99ec
b.lo _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe98b8
_n51_wifi_core_code_fffffff007fe98b8:
// 0xfffffff007fe98b8: sxtw x21, w19
sxtw x21, w19
.globl _n51_wifi_core_code_fffffff007fe98bc
_n51_wifi_core_code_fffffff007fe98bc:
// 0xfffffff007fe98bc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe98c0
_n51_wifi_core_code_fffffff007fe98c0:
// 0xfffffff007fe98c0: bl #0xfffffff007ae2ee4
bl _mbuf_len
.globl _n51_wifi_core_code_fffffff007fe98c4
_n51_wifi_core_code_fffffff007fe98c4:
// 0xfffffff007fe98c4: add x19, x21, #4
add x19, x21, #4
.globl _n51_wifi_core_code_fffffff007fe98c8
_n51_wifi_core_code_fffffff007fe98c8:
// 0xfffffff007fe98c8: cmp x0, x19
cmp x0, x19
.globl _n51_wifi_core_code_fffffff007fe98cc
_n51_wifi_core_code_fffffff007fe98cc:
// 0xfffffff007fe98cc: b.ls #0xfffffff007fe98e0
b.ls _n51_wifi_core_code_fffffff007fe98e0
.globl _n51_wifi_core_code_fffffff007fe98d0
_n51_wifi_core_code_fffffff007fe98d0:
// 0xfffffff007fe98d0: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe98d4
_n51_wifi_core_code_fffffff007fe98d4:
// 0xfffffff007fe98d4: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff007fe98d8
_n51_wifi_core_code_fffffff007fe98d8:
// 0xfffffff007fe98d8: add x21, x0, x21
add x21, x0, x21
.globl _n51_wifi_core_code_fffffff007fe98dc
_n51_wifi_core_code_fffffff007fe98dc:
// 0xfffffff007fe98dc: b #0xfffffff007fe9904
b _n51_wifi_core_code_fffffff007fe9904
.globl _n51_wifi_core_code_fffffff007fe98e0
_n51_wifi_core_code_fffffff007fe98e0:
// 0xfffffff007fe98e0: sub x21, x29, #0x38
sub x21, x29, #0x38
.globl _n51_wifi_core_code_fffffff007fe98e4
_n51_wifi_core_code_fffffff007fe98e4:
// 0xfffffff007fe98e4: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff007fe98e8
_n51_wifi_core_code_fffffff007fe98e8:
// 0xfffffff007fe98e8: sub x3, x29, #0x38
sub x3, x29, #0x38
.globl _n51_wifi_core_code_fffffff007fe98ec
_n51_wifi_core_code_fffffff007fe98ec:
// 0xfffffff007fe98ec: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe98f0
_n51_wifi_core_code_fffffff007fe98f0:
// 0xfffffff007fe98f0: mov x1, #0
mov x1, #0
.globl _n51_wifi_core_code_fffffff007fe98f4
_n51_wifi_core_code_fffffff007fe98f4:
// 0xfffffff007fe98f4: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe98f8
_n51_wifi_core_code_fffffff007fe98f8:
// 0xfffffff007fe98f8: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff007fe98fc
_n51_wifi_core_code_fffffff007fe98fc:
// 0xfffffff007fe98fc: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff007fe9900
_n51_wifi_core_code_fffffff007fe9900:
// 0xfffffff007fe9900: cbnz w8, #0xfffffff007fe99f0
cbnz w8, _n51_wifi_core_code_fffffff007fe99f0
.globl _n51_wifi_core_code_fffffff007fe9904
_n51_wifi_core_code_fffffff007fe9904:
// 0xfffffff007fe9904: ldrb w8, [x21, #3]
ldrb w8, [x21, #3]
.globl _n51_wifi_core_code_fffffff007fe9908
_n51_wifi_core_code_fffffff007fe9908:
// 0xfffffff007fe9908: add x21, x19, x8, lsl #2
add x21, x19, x8, lsl #2
.globl _n51_wifi_core_code_fffffff007fe990c
_n51_wifi_core_code_fffffff007fe990c:
// 0xfffffff007fe990c: cmp x21, x22
cmp x21, x22
.globl _n51_wifi_core_code_fffffff007fe9910
_n51_wifi_core_code_fffffff007fe9910:
// 0xfffffff007fe9910: b.hi #0xfffffff007fe99ec
b.hi _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe9914
_n51_wifi_core_code_fffffff007fe9914:
// 0xfffffff007fe9914: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9918
_n51_wifi_core_code_fffffff007fe9918:
// 0xfffffff007fe9918: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff007fe991c
_n51_wifi_core_code_fffffff007fe991c:
// 0xfffffff007fe991c: sub x8, x0, x21
sub x8, x0, x21
.globl _n51_wifi_core_code_fffffff007fe9920
_n51_wifi_core_code_fffffff007fe9920:
// 0xfffffff007fe9920: add x19, x21, #0xe
add x19, x21, #0xe
.globl _n51_wifi_core_code_fffffff007fe9924
_n51_wifi_core_code_fffffff007fe9924:
// 0xfffffff007fe9924: add x23, x21, #0x18
add x23, x21, #0x18
.globl _n51_wifi_core_code_fffffff007fe9928
_n51_wifi_core_code_fffffff007fe9928:
// 0xfffffff007fe9928: cmp x8, x23
cmp x8, x23
.globl _n51_wifi_core_code_fffffff007fe992c
_n51_wifi_core_code_fffffff007fe992c:
// 0xfffffff007fe992c: b.lo #0xfffffff007fe999c
b.lo _n51_wifi_core_code_fffffff007fe999c
.globl _n51_wifi_core_code_fffffff007fe9930
_n51_wifi_core_code_fffffff007fe9930:
// 0xfffffff007fe9930: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9934
_n51_wifi_core_code_fffffff007fe9934:
// 0xfffffff007fe9934: bl #0xfffffff007ae2ee4
bl _mbuf_len
.globl _n51_wifi_core_code_fffffff007fe9938
_n51_wifi_core_code_fffffff007fe9938:
// 0xfffffff007fe9938: cmp x0, x23
cmp x0, x23
.globl _n51_wifi_core_code_fffffff007fe993c
_n51_wifi_core_code_fffffff007fe993c:
// 0xfffffff007fe993c: b.ls #0xfffffff007fe9950
b.ls _n51_wifi_core_code_fffffff007fe9950
.globl _n51_wifi_core_code_fffffff007fe9940
_n51_wifi_core_code_fffffff007fe9940:
// 0xfffffff007fe9940: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9944
_n51_wifi_core_code_fffffff007fe9944:
// 0xfffffff007fe9944: bl #0xfffffff007ae205c
bl _mbuf_data
.globl _n51_wifi_core_code_fffffff007fe9948
_n51_wifi_core_code_fffffff007fe9948:
// 0xfffffff007fe9948: add x23, x0, x19
add x23, x0, x19
.globl _n51_wifi_core_code_fffffff007fe994c
_n51_wifi_core_code_fffffff007fe994c:
// 0xfffffff007fe994c: b #0xfffffff007fe996c
b _n51_wifi_core_code_fffffff007fe996c
.globl _n51_wifi_core_code_fffffff007fe9950
_n51_wifi_core_code_fffffff007fe9950:
// 0xfffffff007fe9950: mov x23, sp
mov x23, sp
.globl _n51_wifi_core_code_fffffff007fe9954
_n51_wifi_core_code_fffffff007fe9954:
// 0xfffffff007fe9954: mov w2, #0xa
mov w2, #0xa
.globl _n51_wifi_core_code_fffffff007fe9958
_n51_wifi_core_code_fffffff007fe9958:
// 0xfffffff007fe9958: mov x3, sp
mov x3, sp
.globl _n51_wifi_core_code_fffffff007fe995c
_n51_wifi_core_code_fffffff007fe995c:
// 0xfffffff007fe995c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9960
_n51_wifi_core_code_fffffff007fe9960:
// 0xfffffff007fe9960: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007fe9964
_n51_wifi_core_code_fffffff007fe9964:
// 0xfffffff007fe9964: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe9968
_n51_wifi_core_code_fffffff007fe9968:
// 0xfffffff007fe9968: cbnz w0, #0xfffffff007fe99ec
cbnz w0, _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe996c
_n51_wifi_core_code_fffffff007fe996c:
// 0xfffffff007fe996c: add x0, x23, #5
add x0, x23, #5
.globl _n51_wifi_core_code_fffffff007fe9970
_n51_wifi_core_code_fffffff007fe9970:
// 0xfffffff007fe9970: adrp x1, #0xfffffff007044000
nop
.globl _n51_wifi_core_code_fffffff007fe9974
_n51_wifi_core_code_fffffff007fe9974:
// 0xfffffff007fe9974: add x1, x1, #0
adrp x1, L_n51_packet_magic@PAGE
add x1, x1, L_n51_packet_magic@PAGEOFF
.globl _n51_wifi_core_code_fffffff007fe9978
_n51_wifi_core_code_fffffff007fe9978:
// 0xfffffff007fe9978: mov w2, #3
mov w2, #3
.globl _n51_wifi_core_code_fffffff007fe997c
_n51_wifi_core_code_fffffff007fe997c:
// 0xfffffff007fe997c: bl #0xfffffff007751b58
bl _memcmp
.globl _n51_wifi_core_code_fffffff007fe9980
_n51_wifi_core_code_fffffff007fe9980:
// 0xfffffff007fe9980: cbnz w0, #0xfffffff007fe999c
cbnz w0, _n51_wifi_core_code_fffffff007fe999c
.globl _n51_wifi_core_code_fffffff007fe9984
_n51_wifi_core_code_fffffff007fe9984:
// 0xfffffff007fe9984: ldrh w8, [x23, #8]
ldrh w8, [x23, #8]
.globl _n51_wifi_core_code_fffffff007fe9988
_n51_wifi_core_code_fffffff007fe9988:
// 0xfffffff007fe9988: cmp w8, #0x100
cmp w8, #0x100
.globl _n51_wifi_core_code_fffffff007fe998c
_n51_wifi_core_code_fffffff007fe998c:
// 0xfffffff007fe998c: b.ne #0xfffffff007fe999c
b.ne _n51_wifi_core_code_fffffff007fe999c
.globl _n51_wifi_core_code_fffffff007fe9990
_n51_wifi_core_code_fffffff007fe9990:
// 0xfffffff007fe9990: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9994
_n51_wifi_core_code_fffffff007fe9994:
// 0xfffffff007fe9994: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff007fe9998
_n51_wifi_core_code_fffffff007fe9998:
// 0xfffffff007fe9998: b #0xfffffff007fe99f0
b _n51_wifi_core_code_fffffff007fe99f0
.globl _n51_wifi_core_code_fffffff007fe999c
_n51_wifi_core_code_fffffff007fe999c:
// 0xfffffff007fe999c: mov w2, #0xe
mov w2, #0xe
.globl _n51_wifi_core_code_fffffff007fe99a0
_n51_wifi_core_code_fffffff007fe99a0:
// 0xfffffff007fe99a0: add x3, sp, #0x48
add x3, sp, #0x48
.globl _n51_wifi_core_code_fffffff007fe99a4
_n51_wifi_core_code_fffffff007fe99a4:
// 0xfffffff007fe99a4: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe99a8
_n51_wifi_core_code_fffffff007fe99a8:
// 0xfffffff007fe99a8: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007fe99ac
_n51_wifi_core_code_fffffff007fe99ac:
// 0xfffffff007fe99ac: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe99b0
_n51_wifi_core_code_fffffff007fe99b0:
// 0xfffffff007fe99b0: cbnz w0, #0xfffffff007fe99ec
cbnz w0, _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe99b4
_n51_wifi_core_code_fffffff007fe99b4:
// 0xfffffff007fe99b4: ldrh w8, [sp, #0x54]
ldrh w8, [sp, #0x54]
.globl _n51_wifi_core_code_fffffff007fe99b8
_n51_wifi_core_code_fffffff007fe99b8:
// 0xfffffff007fe99b8: cmp w8, #0x800
cmp w8, #0x800
.globl _n51_wifi_core_code_fffffff007fe99bc
_n51_wifi_core_code_fffffff007fe99bc:
// 0xfffffff007fe99bc: b.eq #0xfffffff007fe99d4
b.eq _n51_wifi_core_code_fffffff007fe99d4
.globl _n51_wifi_core_code_fffffff007fe99c0
_n51_wifi_core_code_fffffff007fe99c0:
// 0xfffffff007fe99c0: mov w9, #0x86dd
mov w9, #0x86dd
.globl _n51_wifi_core_code_fffffff007fe99c4
_n51_wifi_core_code_fffffff007fe99c4:
// 0xfffffff007fe99c4: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff007fe99c8
_n51_wifi_core_code_fffffff007fe99c8:
// 0xfffffff007fe99c8: b.eq #0xfffffff007fe99d4
b.eq _n51_wifi_core_code_fffffff007fe99d4
.globl _n51_wifi_core_code_fffffff007fe99cc
_n51_wifi_core_code_fffffff007fe99cc:
// 0xfffffff007fe99cc: cmp w8, #0x806
cmp w8, #0x806
.globl _n51_wifi_core_code_fffffff007fe99d0
_n51_wifi_core_code_fffffff007fe99d0:
// 0xfffffff007fe99d0: b.ne #0xfffffff007fe99ec
b.ne _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe99d4
_n51_wifi_core_code_fffffff007fe99d4:
// 0xfffffff007fe99d4: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff007fe99d8
_n51_wifi_core_code_fffffff007fe99d8:
// 0xfffffff007fe99d8: add x3, sp, #0x40
add x3, sp, #0x40
.globl _n51_wifi_core_code_fffffff007fe99dc
_n51_wifi_core_code_fffffff007fe99dc:
// 0xfffffff007fe99dc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe99e0
_n51_wifi_core_code_fffffff007fe99e0:
// 0xfffffff007fe99e0: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007fe99e4
_n51_wifi_core_code_fffffff007fe99e4:
// 0xfffffff007fe99e4: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe99e8
_n51_wifi_core_code_fffffff007fe99e8:
// 0xfffffff007fe99e8: cbz w0, #0xfffffff007fe9a08
cbz w0, _n51_wifi_core_code_fffffff007fe9a08
.globl _n51_wifi_core_code_fffffff007fe99ec
_n51_wifi_core_code_fffffff007fe99ec:
// 0xfffffff007fe99ec: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff007fe99f0
_n51_wifi_core_code_fffffff007fe99f0:
// 0xfffffff007fe99f0: ldp x29, x30, [sp, #0x90]
ldp x29, x30, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff007fe99f4
_n51_wifi_core_code_fffffff007fe99f4:
// 0xfffffff007fe99f4: ldp x20, x19, [sp, #0x80]
ldp x20, x19, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff007fe99f8
_n51_wifi_core_code_fffffff007fe99f8:
// 0xfffffff007fe99f8: ldp x22, x21, [sp, #0x70]
ldp x22, x21, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff007fe99fc
_n51_wifi_core_code_fffffff007fe99fc:
// 0xfffffff007fe99fc: ldp x24, x23, [sp, #0x60]
ldp x24, x23, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff007fe9a00
_n51_wifi_core_code_fffffff007fe9a00:
// 0xfffffff007fe9a00: add sp, sp, #0xa0
add sp, sp, #0xa0
.globl _n51_wifi_core_code_fffffff007fe9a04
_n51_wifi_core_code_fffffff007fe9a04:
// 0xfffffff007fe9a04: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fe9a08
_n51_wifi_core_code_fffffff007fe9a08:
// 0xfffffff007fe9a08: ldrb w8, [sp, #0x40]
ldrb w8, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff007fe9a0c
_n51_wifi_core_code_fffffff007fe9a0c:
// 0xfffffff007fe9a0c: cmp w8, #0xaa
cmp w8, #0xaa
.globl _n51_wifi_core_code_fffffff007fe9a10
_n51_wifi_core_code_fffffff007fe9a10:
// 0xfffffff007fe9a10: b.ne #0xfffffff007fe9adc
b.ne _n51_wifi_core_code_fffffff007fe9adc
.globl _n51_wifi_core_code_fffffff007fe9a14
_n51_wifi_core_code_fffffff007fe9a14:
// 0xfffffff007fe9a14: ldrb w8, [sp, #0x41]
ldrb w8, [sp, #0x41]
.globl _n51_wifi_core_code_fffffff007fe9a18
_n51_wifi_core_code_fffffff007fe9a18:
// 0xfffffff007fe9a18: cmp w8, #0xaa
cmp w8, #0xaa
.globl _n51_wifi_core_code_fffffff007fe9a1c
_n51_wifi_core_code_fffffff007fe9a1c:
// 0xfffffff007fe9a1c: b.ne #0xfffffff007fe9adc
b.ne _n51_wifi_core_code_fffffff007fe9adc
.globl _n51_wifi_core_code_fffffff007fe9a20
_n51_wifi_core_code_fffffff007fe9a20:
// 0xfffffff007fe9a20: ldrh w8, [sp, #0x46]
ldrh w8, [sp, #0x46]
.globl _n51_wifi_core_code_fffffff007fe9a24
_n51_wifi_core_code_fffffff007fe9a24:
// 0xfffffff007fe9a24: strh w8, [sp, #0x54]
strh w8, [sp, #0x54]
.globl _n51_wifi_core_code_fffffff007fe9a28
_n51_wifi_core_code_fffffff007fe9a28:
// 0xfffffff007fe9a28: add x19, x21, #0x16
add x19, x21, #0x16
.globl _n51_wifi_core_code_fffffff007fe9a2c
_n51_wifi_core_code_fffffff007fe9a2c:
// 0xfffffff007fe9a2c: ldrb w8, [sp, #0x43]
ldrb w8, [sp, #0x43]
.globl _n51_wifi_core_code_fffffff007fe9a30
_n51_wifi_core_code_fffffff007fe9a30:
// 0xfffffff007fe9a30: cbnz w8, #0xfffffff007fe9adc
cbnz w8, _n51_wifi_core_code_fffffff007fe9adc
.globl _n51_wifi_core_code_fffffff007fe9a34
_n51_wifi_core_code_fffffff007fe9a34:
// 0xfffffff007fe9a34: ldrb w8, [sp, #0x44]
ldrb w8, [sp, #0x44]
.globl _n51_wifi_core_code_fffffff007fe9a38
_n51_wifi_core_code_fffffff007fe9a38:
// 0xfffffff007fe9a38: cmp w8, #0x17
cmp w8, #0x17
.globl _n51_wifi_core_code_fffffff007fe9a3c
_n51_wifi_core_code_fffffff007fe9a3c:
// 0xfffffff007fe9a3c: b.ne #0xfffffff007fe9adc
b.ne _n51_wifi_core_code_fffffff007fe9adc
.globl _n51_wifi_core_code_fffffff007fe9a40
_n51_wifi_core_code_fffffff007fe9a40:
// 0xfffffff007fe9a40: ldrb w8, [sp, #0x45]
ldrb w8, [sp, #0x45]
.globl _n51_wifi_core_code_fffffff007fe9a44
_n51_wifi_core_code_fffffff007fe9a44:
// 0xfffffff007fe9a44: cmp w8, #0xf2
cmp w8, #0xf2
.globl _n51_wifi_core_code_fffffff007fe9a48
_n51_wifi_core_code_fffffff007fe9a48:
// 0xfffffff007fe9a48: b.ne #0xfffffff007fe9adc
b.ne _n51_wifi_core_code_fffffff007fe9adc
.globl _n51_wifi_core_code_fffffff007fe9a4c
_n51_wifi_core_code_fffffff007fe9a4c:
// 0xfffffff007fe9a4c: add x1, x21, #0x1a
add x1, x21, #0x1a
.globl _n51_wifi_core_code_fffffff007fe9a50
_n51_wifi_core_code_fffffff007fe9a50:
// 0xfffffff007fe9a50: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007fe9a54
_n51_wifi_core_code_fffffff007fe9a54:
// 0xfffffff007fe9a54: add x3, sp, #0x28
add x3, sp, #0x28
.globl _n51_wifi_core_code_fffffff007fe9a58
_n51_wifi_core_code_fffffff007fe9a58:
// 0xfffffff007fe9a58: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9a5c
_n51_wifi_core_code_fffffff007fe9a5c:
// 0xfffffff007fe9a5c: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe9a60
_n51_wifi_core_code_fffffff007fe9a60:
// 0xfffffff007fe9a60: cbnz w0, #0xfffffff007fe99ec
cbnz w0, _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe9a64
_n51_wifi_core_code_fffffff007fe9a64:
// 0xfffffff007fe9a64: ldrb w8, [sp, #0x28]
ldrb w8, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff007fe9a68
_n51_wifi_core_code_fffffff007fe9a68:
// 0xfffffff007fe9a68: add x21, x21, #0x1c
add x21, x21, #0x1c
.globl _n51_wifi_core_code_fffffff007fe9a6c
_n51_wifi_core_code_fffffff007fe9a6c:
// 0xfffffff007fe9a6c: cbz w8, #0xfffffff007fe9ab0
cbz w8, _n51_wifi_core_code_fffffff007fe9ab0
.globl _n51_wifi_core_code_fffffff007fe9a70
_n51_wifi_core_code_fffffff007fe9a70:
// 0xfffffff007fe9a70: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff007fe9a74
_n51_wifi_core_code_fffffff007fe9a74:
// 0xfffffff007fe9a74: mov w24, #6
mov w24, #6
.globl _n51_wifi_core_code_fffffff007fe9a78
_n51_wifi_core_code_fffffff007fe9a78:
// 0xfffffff007fe9a78: add x1, x21, #1
add x1, x21, #1
.globl _n51_wifi_core_code_fffffff007fe9a7c
_n51_wifi_core_code_fffffff007fe9a7c:
// 0xfffffff007fe9a7c: mov w2, #1
mov w2, #1
.globl _n51_wifi_core_code_fffffff007fe9a80
_n51_wifi_core_code_fffffff007fe9a80:
// 0xfffffff007fe9a80: add x3, sp, #0x3f
add x3, sp, #0x3f
.globl _n51_wifi_core_code_fffffff007fe9a84
_n51_wifi_core_code_fffffff007fe9a84:
// 0xfffffff007fe9a84: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9a88
_n51_wifi_core_code_fffffff007fe9a88:
// 0xfffffff007fe9a88: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe9a8c
_n51_wifi_core_code_fffffff007fe9a8c:
// 0xfffffff007fe9a8c: cbnz w0, #0xfffffff007fe99ec
cbnz w0, _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe9a90
_n51_wifi_core_code_fffffff007fe9a90:
// 0xfffffff007fe9a90: ldrb w8, [sp, #0x3f]
ldrb w8, [sp, #0x3f]
.globl _n51_wifi_core_code_fffffff007fe9a94
_n51_wifi_core_code_fffffff007fe9a94:
// 0xfffffff007fe9a94: add w8, w24, w8
add w8, w24, w8
.globl _n51_wifi_core_code_fffffff007fe9a98
_n51_wifi_core_code_fffffff007fe9a98:
// 0xfffffff007fe9a98: add w24, w8, #2
add w24, w8, #2
.globl _n51_wifi_core_code_fffffff007fe9a9c
_n51_wifi_core_code_fffffff007fe9a9c:
// 0xfffffff007fe9a9c: add w23, w23, #1
add w23, w23, #1
.globl _n51_wifi_core_code_fffffff007fe9aa0
_n51_wifi_core_code_fffffff007fe9aa0:
// 0xfffffff007fe9aa0: ldrb w8, [sp, #0x28]
ldrb w8, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff007fe9aa4
_n51_wifi_core_code_fffffff007fe9aa4:
// 0xfffffff007fe9aa4: add x21, x19, w24, sxtw
add x21, x19, w24, sxtw
.globl _n51_wifi_core_code_fffffff007fe9aa8
_n51_wifi_core_code_fffffff007fe9aa8:
// 0xfffffff007fe9aa8: cmp w23, w8
cmp w23, w8
.globl _n51_wifi_core_code_fffffff007fe9aac
_n51_wifi_core_code_fffffff007fe9aac:
// 0xfffffff007fe9aac: b.lo #0xfffffff007fe9a78
b.lo _n51_wifi_core_code_fffffff007fe9a78
.globl _n51_wifi_core_code_fffffff007fe9ab0
_n51_wifi_core_code_fffffff007fe9ab0:
// 0xfffffff007fe9ab0: mov w2, #2
mov w2, #2
.globl _n51_wifi_core_code_fffffff007fe9ab4
_n51_wifi_core_code_fffffff007fe9ab4:
// 0xfffffff007fe9ab4: mov x3, sp
mov x3, sp
.globl _n51_wifi_core_code_fffffff007fe9ab8
_n51_wifi_core_code_fffffff007fe9ab8:
// 0xfffffff007fe9ab8: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9abc
_n51_wifi_core_code_fffffff007fe9abc:
// 0xfffffff007fe9abc: mov x1, x21
mov x1, x21
.globl _n51_wifi_core_code_fffffff007fe9ac0
_n51_wifi_core_code_fffffff007fe9ac0:
// 0xfffffff007fe9ac0: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe9ac4
_n51_wifi_core_code_fffffff007fe9ac4:
// 0xfffffff007fe9ac4: cmp w0, #0
cmp w0, #0
.globl _n51_wifi_core_code_fffffff007fe9ac8
_n51_wifi_core_code_fffffff007fe9ac8:
// 0xfffffff007fe9ac8: add x19, x21, #2
add x19, x21, #2
.globl _n51_wifi_core_code_fffffff007fe9acc
_n51_wifi_core_code_fffffff007fe9acc:
// 0xfffffff007fe9acc: ccmp x19, x22, #2, eq
ccmp x19, x22, #2, eq
.globl _n51_wifi_core_code_fffffff007fe9ad0
_n51_wifi_core_code_fffffff007fe9ad0:
// 0xfffffff007fe9ad0: b.hi #0xfffffff007fe99ec
b.hi _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe9ad4
_n51_wifi_core_code_fffffff007fe9ad4:
// 0xfffffff007fe9ad4: ldrh w8, [sp]
ldrh w8, [sp]
.globl _n51_wifi_core_code_fffffff007fe9ad8
_n51_wifi_core_code_fffffff007fe9ad8:
// 0xfffffff007fe9ad8: strh w8, [sp, #0x54]
strh w8, [sp, #0x54]
.globl _n51_wifi_core_code_fffffff007fe9adc
_n51_wifi_core_code_fffffff007fe9adc:
// 0xfffffff007fe9adc: ldrh w8, [sp, #0x54]
ldrh w8, [sp, #0x54]
.globl _n51_wifi_core_code_fffffff007fe9ae0
_n51_wifi_core_code_fffffff007fe9ae0:
// 0xfffffff007fe9ae0: rev w8, w8
rev w8, w8
.globl _n51_wifi_core_code_fffffff007fe9ae4
_n51_wifi_core_code_fffffff007fe9ae4:
// 0xfffffff007fe9ae4: lsr w8, w8, #0x10
lsr w8, w8, #0x10
.globl _n51_wifi_core_code_fffffff007fe9ae8
_n51_wifi_core_code_fffffff007fe9ae8:
// 0xfffffff007fe9ae8: cmp w8, #0x800
cmp w8, #0x800
.globl _n51_wifi_core_code_fffffff007fe9aec
_n51_wifi_core_code_fffffff007fe9aec:
// 0xfffffff007fe9aec: b.eq #0xfffffff007fe9b1c
b.eq _n51_wifi_core_code_fffffff007fe9b1c
.globl _n51_wifi_core_code_fffffff007fe9af0
_n51_wifi_core_code_fffffff007fe9af0:
// 0xfffffff007fe9af0: mov w9, #0x86dd
mov w9, #0x86dd
.globl _n51_wifi_core_code_fffffff007fe9af4
_n51_wifi_core_code_fffffff007fe9af4:
// 0xfffffff007fe9af4: cmp w8, w9
cmp w8, w9
.globl _n51_wifi_core_code_fffffff007fe9af8
_n51_wifi_core_code_fffffff007fe9af8:
// 0xfffffff007fe9af8: b.eq #0xfffffff007fe9b44
b.eq _n51_wifi_core_code_fffffff007fe9b44
.globl _n51_wifi_core_code_fffffff007fe9afc
_n51_wifi_core_code_fffffff007fe9afc:
// 0xfffffff007fe9afc: cmp w8, #0x806
cmp w8, #0x806
.globl _n51_wifi_core_code_fffffff007fe9b00
_n51_wifi_core_code_fffffff007fe9b00:
// 0xfffffff007fe9b00: b.ne #0xfffffff007fe9b10
b.ne _n51_wifi_core_code_fffffff007fe9b10
.globl _n51_wifi_core_code_fffffff007fe9b04
_n51_wifi_core_code_fffffff007fe9b04:
// 0xfffffff007fe9b04: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9b08
_n51_wifi_core_code_fffffff007fe9b08:
// 0xfffffff007fe9b08: bl #0xfffffff007ae30b0
bl _mbuf_pkthdr_len
.globl _n51_wifi_core_code_fffffff007fe9b0c
_n51_wifi_core_code_fffffff007fe9b0c:
// 0xfffffff007fe9b0c: mov x19, x0
mov x19, x0
.globl _n51_wifi_core_code_fffffff007fe9b10
_n51_wifi_core_code_fffffff007fe9b10:
// 0xfffffff007fe9b10: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff007fe9b14
_n51_wifi_core_code_fffffff007fe9b14:
// 0xfffffff007fe9b14: add x0, x0, x19
add x0, x0, x19
.globl _n51_wifi_core_code_fffffff007fe9b18
_n51_wifi_core_code_fffffff007fe9b18:
// 0xfffffff007fe9b18: b #0xfffffff007fe99f0
b _n51_wifi_core_code_fffffff007fe99f0
.globl _n51_wifi_core_code_fffffff007fe9b1c
_n51_wifi_core_code_fffffff007fe9b1c:
// 0xfffffff007fe9b1c: mov w2, #0x14
mov w2, #0x14
.globl _n51_wifi_core_code_fffffff007fe9b20
_n51_wifi_core_code_fffffff007fe9b20:
// 0xfffffff007fe9b20: mov x3, sp
mov x3, sp
.globl _n51_wifi_core_code_fffffff007fe9b24
_n51_wifi_core_code_fffffff007fe9b24:
// 0xfffffff007fe9b24: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9b28
_n51_wifi_core_code_fffffff007fe9b28:
// 0xfffffff007fe9b28: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007fe9b2c
_n51_wifi_core_code_fffffff007fe9b2c:
// 0xfffffff007fe9b2c: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe9b30
_n51_wifi_core_code_fffffff007fe9b30:
// 0xfffffff007fe9b30: cbnz w0, #0xfffffff007fe99ec
cbnz w0, _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe9b34
_n51_wifi_core_code_fffffff007fe9b34:
// 0xfffffff007fe9b34: ldrb w8, [sp]
ldrb w8, [sp]
.globl _n51_wifi_core_code_fffffff007fe9b38
_n51_wifi_core_code_fffffff007fe9b38:
// 0xfffffff007fe9b38: and w9, w8, #0xf0
and w9, w8, #0xf0
.globl _n51_wifi_core_code_fffffff007fe9b3c
_n51_wifi_core_code_fffffff007fe9b3c:
// 0xfffffff007fe9b3c: cmp w9, #0x60
cmp w9, #0x60
.globl _n51_wifi_core_code_fffffff007fe9b40
_n51_wifi_core_code_fffffff007fe9b40:
// 0xfffffff007fe9b40: b.ne #0xfffffff007fe9b98
b.ne _n51_wifi_core_code_fffffff007fe9b98
.globl _n51_wifi_core_code_fffffff007fe9b44
_n51_wifi_core_code_fffffff007fe9b44:
// 0xfffffff007fe9b44: mov w2, #0x28
mov w2, #0x28
.globl _n51_wifi_core_code_fffffff007fe9b48
_n51_wifi_core_code_fffffff007fe9b48:
// 0xfffffff007fe9b48: mov x3, sp
mov x3, sp
.globl _n51_wifi_core_code_fffffff007fe9b4c
_n51_wifi_core_code_fffffff007fe9b4c:
// 0xfffffff007fe9b4c: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9b50
_n51_wifi_core_code_fffffff007fe9b50:
// 0xfffffff007fe9b50: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007fe9b54
_n51_wifi_core_code_fffffff007fe9b54:
// 0xfffffff007fe9b54: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe9b58
_n51_wifi_core_code_fffffff007fe9b58:
// 0xfffffff007fe9b58: cbnz w0, #0xfffffff007fe99ec
cbnz w0, _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe9b5c
_n51_wifi_core_code_fffffff007fe9b5c:
// 0xfffffff007fe9b5c: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff007fe9b60
_n51_wifi_core_code_fffffff007fe9b60:
// 0xfffffff007fe9b60: add x19, x19, #0x28
add x19, x19, #0x28
.globl _n51_wifi_core_code_fffffff007fe9b64
_n51_wifi_core_code_fffffff007fe9b64:
// 0xfffffff007fe9b64: ldrb w8, [sp, #6]
ldrb w8, [sp, #6]
.globl _n51_wifi_core_code_fffffff007fe9b68
_n51_wifi_core_code_fffffff007fe9b68:
// 0xfffffff007fe9b68: cmp w8, #0x10
cmp w8, #0x10
.globl _n51_wifi_core_code_fffffff007fe9b6c
_n51_wifi_core_code_fffffff007fe9b6c:
// 0xfffffff007fe9b6c: b.gt #0xfffffff007fe9b84
b.gt _n51_wifi_core_code_fffffff007fe9b84
.globl _n51_wifi_core_code_fffffff007fe9b70
_n51_wifi_core_code_fffffff007fe9b70:
// 0xfffffff007fe9b70: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff007fe9b74
_n51_wifi_core_code_fffffff007fe9b74:
// 0xfffffff007fe9b74: b.eq #0xfffffff007fe9b04
b.eq _n51_wifi_core_code_fffffff007fe9b04
.globl _n51_wifi_core_code_fffffff007fe9b78
_n51_wifi_core_code_fffffff007fe9b78:
// 0xfffffff007fe9b78: cmp w8, #6
cmp w8, #6
.globl _n51_wifi_core_code_fffffff007fe9b7c
_n51_wifi_core_code_fffffff007fe9b7c:
// 0xfffffff007fe9b7c: b.eq #0xfffffff007fe9bd4
b.eq _n51_wifi_core_code_fffffff007fe9bd4
.globl _n51_wifi_core_code_fffffff007fe9b80
_n51_wifi_core_code_fffffff007fe9b80:
// 0xfffffff007fe9b80: b #0xfffffff007fe9b14
b _n51_wifi_core_code_fffffff007fe9b14
.globl _n51_wifi_core_code_fffffff007fe9b84
_n51_wifi_core_code_fffffff007fe9b84:
// 0xfffffff007fe9b84: cmp w8, #0x3a
cmp w8, #0x3a
.globl _n51_wifi_core_code_fffffff007fe9b88
_n51_wifi_core_code_fffffff007fe9b88:
// 0xfffffff007fe9b88: b.eq #0xfffffff007fe9b04
b.eq _n51_wifi_core_code_fffffff007fe9b04
.globl _n51_wifi_core_code_fffffff007fe9b8c
_n51_wifi_core_code_fffffff007fe9b8c:
// 0xfffffff007fe9b8c: cmp w8, #0x11
cmp w8, #0x11
.globl _n51_wifi_core_code_fffffff007fe9b90
_n51_wifi_core_code_fffffff007fe9b90:
// 0xfffffff007fe9b90: b.eq #0xfffffff007fe9bbc
b.eq _n51_wifi_core_code_fffffff007fe9bbc
.globl _n51_wifi_core_code_fffffff007fe9b94
_n51_wifi_core_code_fffffff007fe9b94:
// 0xfffffff007fe9b94: b #0xfffffff007fe9b14
b _n51_wifi_core_code_fffffff007fe9b14
.globl _n51_wifi_core_code_fffffff007fe9b98
_n51_wifi_core_code_fffffff007fe9b98:
// 0xfffffff007fe9b98: ldrb w9, [sp, #9]
ldrb w9, [sp, #9]
.globl _n51_wifi_core_code_fffffff007fe9b9c
_n51_wifi_core_code_fffffff007fe9b9c:
// 0xfffffff007fe9b9c: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff007fe9ba0
_n51_wifi_core_code_fffffff007fe9ba0:
// 0xfffffff007fe9ba0: b.eq #0xfffffff007fe9b04
b.eq _n51_wifi_core_code_fffffff007fe9b04
.globl _n51_wifi_core_code_fffffff007fe9ba4
_n51_wifi_core_code_fffffff007fe9ba4:
// 0xfffffff007fe9ba4: ubfiz x8, x8, #2, #4
ubfiz x8, x8, #2, #4
.globl _n51_wifi_core_code_fffffff007fe9ba8
_n51_wifi_core_code_fffffff007fe9ba8:
// 0xfffffff007fe9ba8: add x19, x19, x8
add x19, x19, x8
.globl _n51_wifi_core_code_fffffff007fe9bac
_n51_wifi_core_code_fffffff007fe9bac:
// 0xfffffff007fe9bac: cmp w9, #6
cmp w9, #6
.globl _n51_wifi_core_code_fffffff007fe9bb0
_n51_wifi_core_code_fffffff007fe9bb0:
// 0xfffffff007fe9bb0: b.eq #0xfffffff007fe9bd4
b.eq _n51_wifi_core_code_fffffff007fe9bd4
.globl _n51_wifi_core_code_fffffff007fe9bb4
_n51_wifi_core_code_fffffff007fe9bb4:
// 0xfffffff007fe9bb4: cmp w9, #0x11
cmp w9, #0x11
.globl _n51_wifi_core_code_fffffff007fe9bb8
_n51_wifi_core_code_fffffff007fe9bb8:
// 0xfffffff007fe9bb8: b.ne #0xfffffff007fe9b10
b.ne _n51_wifi_core_code_fffffff007fe9b10
.globl _n51_wifi_core_code_fffffff007fe9bbc
_n51_wifi_core_code_fffffff007fe9bbc:
// 0xfffffff007fe9bbc: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff007fe9bc0
_n51_wifi_core_code_fffffff007fe9bc0:
// 0xfffffff007fe9bc0: mov x1, x20
mov x1, x20
.globl _n51_wifi_core_code_fffffff007fe9bc4
_n51_wifi_core_code_fffffff007fe9bc4:
// 0xfffffff007fe9bc4: bl #0xfffffff007fe9c14
bl _n51_wifi_core_code_fffffff007fe9c14
.globl _n51_wifi_core_code_fffffff007fe9bc8
_n51_wifi_core_code_fffffff007fe9bc8:
// 0xfffffff007fe9bc8: cmp x0, x22
cmp x0, x22
.globl _n51_wifi_core_code_fffffff007fe9bcc
_n51_wifi_core_code_fffffff007fe9bcc:
// 0xfffffff007fe9bcc: b.hi #0xfffffff007fe99ec
b.hi _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe9bd0
_n51_wifi_core_code_fffffff007fe9bd0:
// 0xfffffff007fe9bd0: b #0xfffffff007fe9b14
b _n51_wifi_core_code_fffffff007fe9b14
.globl _n51_wifi_core_code_fffffff007fe9bd4
_n51_wifi_core_code_fffffff007fe9bd4:
// 0xfffffff007fe9bd4: mov w2, #0x14
mov w2, #0x14
.globl _n51_wifi_core_code_fffffff007fe9bd8
_n51_wifi_core_code_fffffff007fe9bd8:
// 0xfffffff007fe9bd8: add x3, sp, #0x28
add x3, sp, #0x28
.globl _n51_wifi_core_code_fffffff007fe9bdc
_n51_wifi_core_code_fffffff007fe9bdc:
// 0xfffffff007fe9bdc: mov x0, x20
mov x0, x20
.globl _n51_wifi_core_code_fffffff007fe9be0
_n51_wifi_core_code_fffffff007fe9be0:
// 0xfffffff007fe9be0: mov x1, x19
mov x1, x19
.globl _n51_wifi_core_code_fffffff007fe9be4
_n51_wifi_core_code_fffffff007fe9be4:
// 0xfffffff007fe9be4: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe9be8
_n51_wifi_core_code_fffffff007fe9be8:
// 0xfffffff007fe9be8: cbnz w0, #0xfffffff007fe99ec
cbnz w0, _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe9bec
_n51_wifi_core_code_fffffff007fe9bec:
// 0xfffffff007fe9bec: ldrb w8, [sp, #0x34]
ldrb w8, [sp, #0x34]
.globl _n51_wifi_core_code_fffffff007fe9bf0
_n51_wifi_core_code_fffffff007fe9bf0:
// 0xfffffff007fe9bf0: mov w9, #0x14
mov w9, #0x14
.globl _n51_wifi_core_code_fffffff007fe9bf4
_n51_wifi_core_code_fffffff007fe9bf4:
// 0xfffffff007fe9bf4: cmp w8, #0x50
cmp w8, #0x50
.globl _n51_wifi_core_code_fffffff007fe9bf8
_n51_wifi_core_code_fffffff007fe9bf8:
// 0xfffffff007fe9bf8: lsr w8, w8, #2
lsr w8, w8, #2
.globl _n51_wifi_core_code_fffffff007fe9bfc
_n51_wifi_core_code_fffffff007fe9bfc:
// 0xfffffff007fe9bfc: and w8, w8, #0x3c
and w8, w8, #0x3c
.globl _n51_wifi_core_code_fffffff007fe9c00
_n51_wifi_core_code_fffffff007fe9c00:
// 0xfffffff007fe9c00: csel x8, x9, x8, lo
csel x8, x9, x8, lo
.globl _n51_wifi_core_code_fffffff007fe9c04
_n51_wifi_core_code_fffffff007fe9c04:
// 0xfffffff007fe9c04: add x19, x8, x19
add x19, x8, x19
.globl _n51_wifi_core_code_fffffff007fe9c08
_n51_wifi_core_code_fffffff007fe9c08:
// 0xfffffff007fe9c08: cmp x19, x22
cmp x19, x22
.globl _n51_wifi_core_code_fffffff007fe9c0c
_n51_wifi_core_code_fffffff007fe9c0c:
// 0xfffffff007fe9c0c: b.hi #0xfffffff007fe99ec
b.hi _n51_wifi_core_code_fffffff007fe99ec
.globl _n51_wifi_core_code_fffffff007fe9c10
_n51_wifi_core_code_fffffff007fe9c10:
// 0xfffffff007fe9c10: b #0xfffffff007fe9b10
b _n51_wifi_core_code_fffffff007fe9b10
.globl _n51_wifi_core_code_fffffff007fe9c14
_n51_wifi_core_code_fffffff007fe9c14:
// 0xfffffff007fe9c14: sub sp, sp, #0x20
sub sp, sp, #0x20
.globl _n51_wifi_core_code_fffffff007fe9c18
_n51_wifi_core_code_fffffff007fe9c18:
// 0xfffffff007fe9c18: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe9c1c
_n51_wifi_core_code_fffffff007fe9c1c:
// 0xfffffff007fe9c1c: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff007fe9c20
_n51_wifi_core_code_fffffff007fe9c20:
// 0xfffffff007fe9c20: mov x8, x1
mov x8, x1
.globl _n51_wifi_core_code_fffffff007fe9c24
_n51_wifi_core_code_fffffff007fe9c24:
// 0xfffffff007fe9c24: sxtw x1, w0
sxtw x1, w0
.globl _n51_wifi_core_code_fffffff007fe9c28
_n51_wifi_core_code_fffffff007fe9c28:
// 0xfffffff007fe9c28: mov w2, #8
mov w2, #8
.globl _n51_wifi_core_code_fffffff007fe9c2c
_n51_wifi_core_code_fffffff007fe9c2c:
// 0xfffffff007fe9c2c: add x3, sp, #8
add x3, sp, #8
.globl _n51_wifi_core_code_fffffff007fe9c30
_n51_wifi_core_code_fffffff007fe9c30:
// 0xfffffff007fe9c30: mov x0, x8
mov x0, x8
.globl _n51_wifi_core_code_fffffff007fe9c34
_n51_wifi_core_code_fffffff007fe9c34:
// 0xfffffff007fe9c34: bl #0xfffffff007ae2dc4
bl _mbuf_copydata
.globl _n51_wifi_core_code_fffffff007fe9c38
_n51_wifi_core_code_fffffff007fe9c38:
// 0xfffffff007fe9c38: cbz w0, #0xfffffff007fe9c44
cbz w0, _n51_wifi_core_code_fffffff007fe9c44
.globl _n51_wifi_core_code_fffffff007fe9c3c
_n51_wifi_core_code_fffffff007fe9c3c:
// 0xfffffff007fe9c3c: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff007fe9c40
_n51_wifi_core_code_fffffff007fe9c40:
// 0xfffffff007fe9c40: b #0xfffffff007fe9c9c
b _n51_wifi_core_code_fffffff007fe9c9c
.globl _n51_wifi_core_code_fffffff007fe9c44
_n51_wifi_core_code_fffffff007fe9c44:
// 0xfffffff007fe9c44: ldrh w8, [sp, #8]
ldrh w8, [sp, #8]
.globl _n51_wifi_core_code_fffffff007fe9c48
_n51_wifi_core_code_fffffff007fe9c48:
// 0xfffffff007fe9c48: rev w8, w8
rev w8, w8
.globl _n51_wifi_core_code_fffffff007fe9c4c
_n51_wifi_core_code_fffffff007fe9c4c:
// 0xfffffff007fe9c4c: lsr w8, w8, #0x10
lsr w8, w8, #0x10
.globl _n51_wifi_core_code_fffffff007fe9c50
_n51_wifi_core_code_fffffff007fe9c50:
// 0xfffffff007fe9c50: cmp w8, #0x35
cmp w8, #0x35
.globl _n51_wifi_core_code_fffffff007fe9c54
_n51_wifi_core_code_fffffff007fe9c54:
// 0xfffffff007fe9c54: mov w9, #0x14e9
mov w9, #0x14e9
.globl _n51_wifi_core_code_fffffff007fe9c58
_n51_wifi_core_code_fffffff007fe9c58:
// 0xfffffff007fe9c58: ccmp w8, w9, #4, ne
ccmp w8, w9, #4, ne
.globl _n51_wifi_core_code_fffffff007fe9c5c
_n51_wifi_core_code_fffffff007fe9c5c:
// 0xfffffff007fe9c5c: b.eq #0xfffffff007fe9c8c
b.eq _n51_wifi_core_code_fffffff007fe9c8c
.globl _n51_wifi_core_code_fffffff007fe9c60
_n51_wifi_core_code_fffffff007fe9c60:
// 0xfffffff007fe9c60: cmp w8, #0x43
cmp w8, #0x43
.globl _n51_wifi_core_code_fffffff007fe9c64
_n51_wifi_core_code_fffffff007fe9c64:
// 0xfffffff007fe9c64: b.eq #0xfffffff007fe9c8c
b.eq _n51_wifi_core_code_fffffff007fe9c8c
.globl _n51_wifi_core_code_fffffff007fe9c68
_n51_wifi_core_code_fffffff007fe9c68:
// 0xfffffff007fe9c68: ldrh w8, [sp, #0xa]
ldrh w8, [sp, #0xa]
.globl _n51_wifi_core_code_fffffff007fe9c6c
_n51_wifi_core_code_fffffff007fe9c6c:
// 0xfffffff007fe9c6c: rev w8, w8
rev w8, w8
.globl _n51_wifi_core_code_fffffff007fe9c70
_n51_wifi_core_code_fffffff007fe9c70:
// 0xfffffff007fe9c70: lsr w8, w8, #0x10
lsr w8, w8, #0x10
.globl _n51_wifi_core_code_fffffff007fe9c74
_n51_wifi_core_code_fffffff007fe9c74:
// 0xfffffff007fe9c74: cmp w8, #0x35
cmp w8, #0x35
.globl _n51_wifi_core_code_fffffff007fe9c78
_n51_wifi_core_code_fffffff007fe9c78:
// 0xfffffff007fe9c78: mov w9, #0x14e9
mov w9, #0x14e9
.globl _n51_wifi_core_code_fffffff007fe9c7c
_n51_wifi_core_code_fffffff007fe9c7c:
// 0xfffffff007fe9c7c: ccmp w8, w9, #4, ne
ccmp w8, w9, #4, ne
.globl _n51_wifi_core_code_fffffff007fe9c80
_n51_wifi_core_code_fffffff007fe9c80:
// 0xfffffff007fe9c80: b.eq #0xfffffff007fe9c8c
b.eq _n51_wifi_core_code_fffffff007fe9c8c
.globl _n51_wifi_core_code_fffffff007fe9c84
_n51_wifi_core_code_fffffff007fe9c84:
// 0xfffffff007fe9c84: cmp w8, #0x43
cmp w8, #0x43
.globl _n51_wifi_core_code_fffffff007fe9c88
_n51_wifi_core_code_fffffff007fe9c88:
// 0xfffffff007fe9c88: b.ne #0xfffffff007fe9ca8
b.ne _n51_wifi_core_code_fffffff007fe9ca8
.globl _n51_wifi_core_code_fffffff007fe9c8c
_n51_wifi_core_code_fffffff007fe9c8c:
// 0xfffffff007fe9c8c: ldrh w8, [sp, #0xc]
ldrh w8, [sp, #0xc]
.globl _n51_wifi_core_code_fffffff007fe9c90
_n51_wifi_core_code_fffffff007fe9c90:
// 0xfffffff007fe9c90: rev w8, w8
rev w8, w8
.globl _n51_wifi_core_code_fffffff007fe9c94
_n51_wifi_core_code_fffffff007fe9c94:
// 0xfffffff007fe9c94: lsr w8, w8, #0x10
lsr w8, w8, #0x10
.globl _n51_wifi_core_code_fffffff007fe9c98
_n51_wifi_core_code_fffffff007fe9c98:
// 0xfffffff007fe9c98: add x0, x8, #8
add x0, x8, #8
.globl _n51_wifi_core_code_fffffff007fe9c9c
_n51_wifi_core_code_fffffff007fe9c9c:
// 0xfffffff007fe9c9c: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff007fe9ca0
_n51_wifi_core_code_fffffff007fe9ca0:
// 0xfffffff007fe9ca0: add sp, sp, #0x20
add sp, sp, #0x20
.globl _n51_wifi_core_code_fffffff007fe9ca4
_n51_wifi_core_code_fffffff007fe9ca4:
// 0xfffffff007fe9ca4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fe9ca8
_n51_wifi_core_code_fffffff007fe9ca8:
// 0xfffffff007fe9ca8: mov w8, #0
mov w8, #0
.globl _n51_wifi_core_code_fffffff007fe9cac
_n51_wifi_core_code_fffffff007fe9cac:
// 0xfffffff007fe9cac: b #0xfffffff007fe9c98
b _n51_wifi_core_code_fffffff007fe9c98
.section __TEXT,__const
L_n51_packet_magic:
.byte 0,16,24
