/* Apple Inc. N51 16H88 command-state gates and WLC ioctl construction. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff00800f658
_n51_wifi_core_code_fffffff00800f658:
// 0xfffffff00800f658: mov w9, #0x1801
mov w9, #0x1801
.globl _n51_wifi_core_code_fffffff00800f65c
_n51_wifi_core_code_fffffff00800f65c:
// 0xfffffff00800f65c: movk w9, #0xe082, lsl #16
movk w9, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff00800f660
_n51_wifi_core_code_fffffff00800f660:
// 0xfffffff00800f660: ldr w10, [x0, #0x1a2c]
ldr w10, [x0, #6732]
.globl _n51_wifi_core_code_fffffff00800f664
_n51_wifi_core_code_fffffff00800f664:
// 0xfffffff00800f664: tbnz w10, #5, #0xfffffff00800f69c
tbnz w10, #5, _n51_wifi_core_code_fffffff00800f69c
.globl _n51_wifi_core_code_fffffff00800f668
_n51_wifi_core_code_fffffff00800f668:
// 0xfffffff00800f668: mov x8, x0
mov x8, x0
.globl _n51_wifi_core_code_fffffff00800f66c
_n51_wifi_core_code_fffffff00800f66c:
// 0xfffffff00800f66c: mov w0, #0x1801
mov w0, #0x1801
.globl _n51_wifi_core_code_fffffff00800f670
_n51_wifi_core_code_fffffff00800f670:
// 0xfffffff00800f670: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff00800f674
_n51_wifi_core_code_fffffff00800f674:
// 0xfffffff00800f674: tbnz w10, #0xd, #0xfffffff00800f6dc
tbnz w10, #0xd, _n51_wifi_core_code_fffffff00800f6dc
.globl _n51_wifi_core_code_fffffff00800f678
_n51_wifi_core_code_fffffff00800f678:
// 0xfffffff00800f678: mov w0, #0x3802
mov w0, #0x3802
.globl _n51_wifi_core_code_fffffff00800f67c
_n51_wifi_core_code_fffffff00800f67c:
// 0xfffffff00800f67c: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff00800f680
_n51_wifi_core_code_fffffff00800f680:
// 0xfffffff00800f680: tbnz w10, #7, #0xfffffff00800f6dc
tbnz w10, #7, _n51_wifi_core_code_fffffff00800f6dc
.globl _n51_wifi_core_code_fffffff00800f684
_n51_wifi_core_code_fffffff00800f684:
// 0xfffffff00800f684: tbnz w10, #6, #0xfffffff00800f6a4
tbnz w10, #6, _n51_wifi_core_code_fffffff00800f6a4
.globl _n51_wifi_core_code_fffffff00800f688
_n51_wifi_core_code_fffffff00800f688:
// 0xfffffff00800f688: tbnz w10, #4, #0xfffffff00800f6ac
tbnz w10, #4, _n51_wifi_core_code_fffffff00800f6ac
.globl _n51_wifi_core_code_fffffff00800f68c
_n51_wifi_core_code_fffffff00800f68c:
// 0xfffffff00800f68c: tbnz w10, #0xf, #0xfffffff00800f6b4
tbnz w10, #0xf, _n51_wifi_core_code_fffffff00800f6b4
.globl _n51_wifi_core_code_fffffff00800f690
_n51_wifi_core_code_fffffff00800f690:
// 0xfffffff00800f690: tbnz w10, #0, #0xfffffff00800f6bc
tbnz w10, #0, _n51_wifi_core_code_fffffff00800f6bc
.globl _n51_wifi_core_code_fffffff00800f694
_n51_wifi_core_code_fffffff00800f694:
// 0xfffffff00800f694: mov w0, #0x52
mov w0, #0x52
.globl _n51_wifi_core_code_fffffff00800f698
_n51_wifi_core_code_fffffff00800f698:
// 0xfffffff00800f698: ret 
ret 
.globl _n51_wifi_core_code_fffffff00800f69c
_n51_wifi_core_code_fffffff00800f69c:
// 0xfffffff00800f69c: add w0, w9, #1
add w0, w9, #1
.globl _n51_wifi_core_code_fffffff00800f6a0
_n51_wifi_core_code_fffffff00800f6a0:
// 0xfffffff00800f6a0: ret 
ret 
.globl _n51_wifi_core_code_fffffff00800f6a4
_n51_wifi_core_code_fffffff00800f6a4:
// 0xfffffff00800f6a4: add w0, w0, #1
add w0, w0, #1
.globl _n51_wifi_core_code_fffffff00800f6a8
_n51_wifi_core_code_fffffff00800f6a8:
// 0xfffffff00800f6a8: ret 
ret 
.globl _n51_wifi_core_code_fffffff00800f6ac
_n51_wifi_core_code_fffffff00800f6ac:
// 0xfffffff00800f6ac: add w0, w9, #2
add w0, w9, #2
.globl _n51_wifi_core_code_fffffff00800f6b0
_n51_wifi_core_code_fffffff00800f6b0:
// 0xfffffff00800f6b0: ret 
ret 
.globl _n51_wifi_core_code_fffffff00800f6b4
_n51_wifi_core_code_fffffff00800f6b4:
// 0xfffffff00800f6b4: add w0, w0, #2
add w0, w0, #2
.globl _n51_wifi_core_code_fffffff00800f6b8
_n51_wifi_core_code_fffffff00800f6b8:
// 0xfffffff00800f6b8: ret 
ret 
.globl _n51_wifi_core_code_fffffff00800f6bc
_n51_wifi_core_code_fffffff00800f6bc:
// 0xfffffff00800f6bc: ldr w9, [x8, #0x1a30]
ldr w9, [x8, #6736]
.globl _n51_wifi_core_code_fffffff00800f6c0
_n51_wifi_core_code_fffffff00800f6c0:
// 0xfffffff00800f6c0: mov w0, #0x52
mov w0, #0x52
.globl _n51_wifi_core_code_fffffff00800f6c4
_n51_wifi_core_code_fffffff00800f6c4:
// 0xfffffff00800f6c4: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00800f6c8
_n51_wifi_core_code_fffffff00800f6c8:
// 0xfffffff00800f6c8: b.ne #0xfffffff00800f6dc
b.ne _n51_wifi_core_code_fffffff00800f6dc
.globl _n51_wifi_core_code_fffffff00800f6cc
_n51_wifi_core_code_fffffff00800f6cc:
// 0xfffffff00800f6cc: ldr x8, [x8, #0xa28]
ldr x8, [x8, #2632]
.globl _n51_wifi_core_code_fffffff00800f6d0
_n51_wifi_core_code_fffffff00800f6d0:
// 0xfffffff00800f6d0: ldrb w8, [x8, #0xf4]
ldrb w8, [x8, #0xf4]
.globl _n51_wifi_core_code_fffffff00800f6d4
_n51_wifi_core_code_fffffff00800f6d4:
// 0xfffffff00800f6d4: cmp w8, #0
cmp w8, #0
.globl _n51_wifi_core_code_fffffff00800f6d8
_n51_wifi_core_code_fffffff00800f6d8:
// 0xfffffff00800f6d8: csel w0, wzr, w0, eq
csel w0, wzr, w0, eq
.globl _n51_wifi_core_code_fffffff00800f6dc
_n51_wifi_core_code_fffffff00800f6dc:
// 0xfffffff00800f6dc: ret 
ret 
.globl _n51_wifi_core_code_fffffff008018fe4
_n51_wifi_core_code_fffffff008018fe4:
// 0xfffffff008018fe4: cmp w1, #0x2a
cmp w1, #0x2a
.globl _n51_wifi_core_code_fffffff008018fe8
_n51_wifi_core_code_fffffff008018fe8:
// 0xfffffff008018fe8: b.le #0xfffffff00801901c
b.le _n51_wifi_core_code_fffffff00801901c
.globl _n51_wifi_core_code_fffffff008018fec
_n51_wifi_core_code_fffffff008018fec:
// 0xfffffff008018fec: sub w8, w1, #0x5e
sub w8, w1, #0x5e
.globl _n51_wifi_core_code_fffffff008018ff0
_n51_wifi_core_code_fffffff008018ff0:
// 0xfffffff008018ff0: cmp w8, #0x3f
cmp w8, #0x3f
.globl _n51_wifi_core_code_fffffff008018ff4
_n51_wifi_core_code_fffffff008018ff4:
// 0xfffffff008018ff4: b.hi #0xfffffff008019038
b.hi _n51_wifi_core_code_fffffff008019038
.globl _n51_wifi_core_code_fffffff008018ff8
_n51_wifi_core_code_fffffff008018ff8:
// 0xfffffff008018ff8: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff008018ffc
_n51_wifi_core_code_fffffff008018ffc:
// 0xfffffff008018ffc: lsl x8, x9, x8
lsl x8, x9, x8
.globl _n51_wifi_core_code_fffffff008019000
_n51_wifi_core_code_fffffff008019000:
// 0xfffffff008019000: mov x9, #0x1201
mov x9, #0x1201
.globl _n51_wifi_core_code_fffffff008019004
_n51_wifi_core_code_fffffff008019004:
// 0xfffffff008019004: movk x9, #0x20, lsl #16
movk x9, #0x20, lsl #16
.globl _n51_wifi_core_code_fffffff008019008
_n51_wifi_core_code_fffffff008019008:
// 0xfffffff008019008: movk x9, #0xc000, lsl #48
movk x9, #0xc000, lsl #48
.globl _n51_wifi_core_code_fffffff00801900c
_n51_wifi_core_code_fffffff00801900c:
// 0xfffffff00801900c: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff008019010
_n51_wifi_core_code_fffffff008019010:
// 0xfffffff008019010: b.eq #0xfffffff008019038
b.eq _n51_wifi_core_code_fffffff008019038
.globl _n51_wifi_core_code_fffffff008019014
_n51_wifi_core_code_fffffff008019014:
// 0xfffffff008019014: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff008019018
_n51_wifi_core_code_fffffff008019018:
// 0xfffffff008019018: ret 
ret 
.globl _n51_wifi_core_code_fffffff00801901c
_n51_wifi_core_code_fffffff00801901c:
// 0xfffffff00801901c: cmp w1, #0xc
cmp w1, #0xc
.globl _n51_wifi_core_code_fffffff008019020
_n51_wifi_core_code_fffffff008019020:
// 0xfffffff008019020: b.eq #0xfffffff008019014
b.eq _n51_wifi_core_code_fffffff008019014
.globl _n51_wifi_core_code_fffffff008019024
_n51_wifi_core_code_fffffff008019024:
// 0xfffffff008019024: cmp w1, #0x13
cmp w1, #0x13
.globl _n51_wifi_core_code_fffffff008019028
_n51_wifi_core_code_fffffff008019028:
// 0xfffffff008019028: b.eq #0xfffffff008019064
b.eq _n51_wifi_core_code_fffffff008019064
.globl _n51_wifi_core_code_fffffff00801902c
_n51_wifi_core_code_fffffff00801902c:
// 0xfffffff00801902c: cmp w1, #0x17
cmp w1, #0x17
.globl _n51_wifi_core_code_fffffff008019030
_n51_wifi_core_code_fffffff008019030:
// 0xfffffff008019030: b.eq #0xfffffff008019014
b.eq _n51_wifi_core_code_fffffff008019014
.globl _n51_wifi_core_code_fffffff008019034
_n51_wifi_core_code_fffffff008019034:
// 0xfffffff008019034: b #0xfffffff008019048
b _n51_wifi_core_code_fffffff008019048
.globl _n51_wifi_core_code_fffffff008019038
_n51_wifi_core_code_fffffff008019038:
// 0xfffffff008019038: cmp w1, #0x2b
cmp w1, #0x2b
.globl _n51_wifi_core_code_fffffff00801903c
_n51_wifi_core_code_fffffff00801903c:
// 0xfffffff00801903c: b.eq #0xfffffff008019014
b.eq _n51_wifi_core_code_fffffff008019014
.globl _n51_wifi_core_code_fffffff008019040
_n51_wifi_core_code_fffffff008019040:
// 0xfffffff008019040: cmp w1, #0xd7
cmp w1, #0xd7
.globl _n51_wifi_core_code_fffffff008019044
_n51_wifi_core_code_fffffff008019044:
// 0xfffffff008019044: b.eq #0xfffffff008019014
b.eq _n51_wifi_core_code_fffffff008019014
.globl _n51_wifi_core_code_fffffff008019048
_n51_wifi_core_code_fffffff008019048:
// 0xfffffff008019048: mov w8, #0x1a2c
mov w8, #6732
.globl _n51_wifi_core_code_fffffff00801904c
_n51_wifi_core_code_fffffff00801904c:
// 0xfffffff00801904c: ldrb w8, [x0, x8]
ldrb w8, [x0, x8]
.globl _n51_wifi_core_code_fffffff008019050
_n51_wifi_core_code_fffffff008019050:
// 0xfffffff008019050: tbz w8, #0, #0xfffffff00801907c
tbz w8, #0, _n51_wifi_core_code_fffffff00801907c
.globl _n51_wifi_core_code_fffffff008019054
_n51_wifi_core_code_fffffff008019054:
// 0xfffffff008019054: ldr w8, [x0, #0x1a30]
ldr w8, [x0, #6736]
.globl _n51_wifi_core_code_fffffff008019058
_n51_wifi_core_code_fffffff008019058:
// 0xfffffff008019058: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff00801905c
_n51_wifi_core_code_fffffff00801905c:
// 0xfffffff00801905c: b.ne #0xfffffff00801907c
b.ne _n51_wifi_core_code_fffffff00801907c
.globl _n51_wifi_core_code_fffffff008019060
_n51_wifi_core_code_fffffff008019060:
// 0xfffffff008019060: b #0xfffffff008019080
b _n51_wifi_core_code_fffffff008019080
.globl _n51_wifi_core_code_fffffff008019064
_n51_wifi_core_code_fffffff008019064:
// 0xfffffff008019064: mov w8, #0x1a2d
mov w8, #6733
.globl _n51_wifi_core_code_fffffff008019068
_n51_wifi_core_code_fffffff008019068:
// 0xfffffff008019068: ldrb w8, [x0, x8]
ldrb w8, [x0, x8]
.globl _n51_wifi_core_code_fffffff00801906c
_n51_wifi_core_code_fffffff00801906c:
// 0xfffffff00801906c: tbz w8, #5, #0xfffffff008019014
tbz w8, #5, _n51_wifi_core_code_fffffff008019014
.globl _n51_wifi_core_code_fffffff008019070
_n51_wifi_core_code_fffffff008019070:
// 0xfffffff008019070: mov w0, #0x1801
mov w0, #0x1801
.globl _n51_wifi_core_code_fffffff008019074
_n51_wifi_core_code_fffffff008019074:
// 0xfffffff008019074: movk w0, #0xe082, lsl #16
movk w0, #0xe082, lsl #16
.globl _n51_wifi_core_code_fffffff008019078
_n51_wifi_core_code_fffffff008019078:
// 0xfffffff008019078: ret 
ret 
.globl _n51_wifi_core_code_fffffff00801907c
_n51_wifi_core_code_fffffff00801907c:
// 0xfffffff00801907c: b #0xfffffff00800f658
b _n51_wifi_core_code_fffffff00800f658
.globl _n51_wifi_core_code_fffffff008019080
_n51_wifi_core_code_fffffff008019080:
// 0xfffffff008019080: sub w8, w1, #0x74
sub w8, w1, #0x74
.globl _n51_wifi_core_code_fffffff008019084
_n51_wifi_core_code_fffffff008019084:
// 0xfffffff008019084: cmp w8, #0x2a
cmp w8, #0x2a
.globl _n51_wifi_core_code_fffffff008019088
_n51_wifi_core_code_fffffff008019088:
// 0xfffffff008019088: b.hi #0xfffffff0080190a8
b.hi _n51_wifi_core_code_fffffff0080190a8
.globl _n51_wifi_core_code_fffffff00801908c
_n51_wifi_core_code_fffffff00801908c:
// 0xfffffff00801908c: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff008019090
_n51_wifi_core_code_fffffff008019090:
// 0xfffffff008019090: lsl x8, x9, x8
lsl x8, x9, x8
.globl _n51_wifi_core_code_fffffff008019094
_n51_wifi_core_code_fffffff008019094:
// 0xfffffff008019094: mov x9, #0x66e7
mov x9, #0x66e7
.globl _n51_wifi_core_code_fffffff008019098
_n51_wifi_core_code_fffffff008019098:
// 0xfffffff008019098: movk x9, #0x293d, lsl #16
movk x9, #0x293d, lsl #16
.globl _n51_wifi_core_code_fffffff00801909c
_n51_wifi_core_code_fffffff00801909c:
// 0xfffffff00801909c: movk x9, #0x4ce, lsl #32
movk x9, #0x4ce, lsl #32
.globl _n51_wifi_core_code_fffffff0080190a0
_n51_wifi_core_code_fffffff0080190a0:
// 0xfffffff0080190a0: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff0080190a4
_n51_wifi_core_code_fffffff0080190a4:
// 0xfffffff0080190a4: b.ne #0xfffffff0080190c8
b.ne _n51_wifi_core_code_fffffff0080190c8
.globl _n51_wifi_core_code_fffffff0080190a8
_n51_wifi_core_code_fffffff0080190a8:
// 0xfffffff0080190a8: sub w8, w1, #0xcd
sub w8, w1, #0xcd
.globl _n51_wifi_core_code_fffffff0080190ac
_n51_wifi_core_code_fffffff0080190ac:
// 0xfffffff0080190ac: cmp w8, #9
cmp w8, #9
.globl _n51_wifi_core_code_fffffff0080190b0
_n51_wifi_core_code_fffffff0080190b0:
// 0xfffffff0080190b0: b.hi #0xfffffff0080190d0
b.hi _n51_wifi_core_code_fffffff0080190d0
.globl _n51_wifi_core_code_fffffff0080190b4
_n51_wifi_core_code_fffffff0080190b4:
// 0xfffffff0080190b4: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff0080190b8
_n51_wifi_core_code_fffffff0080190b8:
// 0xfffffff0080190b8: lsl w8, w9, w8
lsl w8, w9, w8
.globl _n51_wifi_core_code_fffffff0080190bc
_n51_wifi_core_code_fffffff0080190bc:
// 0xfffffff0080190bc: mov w9, #0x3cd
mov w9, #0x3cd
.globl _n51_wifi_core_code_fffffff0080190c0
_n51_wifi_core_code_fffffff0080190c0:
// 0xfffffff0080190c0: tst w8, w9
tst w8, w9
.globl _n51_wifi_core_code_fffffff0080190c4
_n51_wifi_core_code_fffffff0080190c4:
// 0xfffffff0080190c4: b.eq #0xfffffff0080190d0
b.eq _n51_wifi_core_code_fffffff0080190d0
.globl _n51_wifi_core_code_fffffff0080190c8
_n51_wifi_core_code_fffffff0080190c8:
// 0xfffffff0080190c8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff0080190cc
_n51_wifi_core_code_fffffff0080190cc:
// 0xfffffff0080190cc: ret 
ret 
.globl _n51_wifi_core_code_fffffff0080190d0
_n51_wifi_core_code_fffffff0080190d0:
// 0xfffffff0080190d0: cmp w1, #0x33
cmp w1, #0x33
.globl _n51_wifi_core_code_fffffff0080190d4
_n51_wifi_core_code_fffffff0080190d4:
// 0xfffffff0080190d4: b.eq #0xfffffff0080190c8
b.eq _n51_wifi_core_code_fffffff0080190c8
.globl _n51_wifi_core_code_fffffff0080190d8
_n51_wifi_core_code_fffffff0080190d8:
// 0xfffffff0080190d8: b #0xfffffff00800f658
b _n51_wifi_core_code_fffffff00800f658
.globl _n51_wifi_core_code_fffffff00801a650
_n51_wifi_core_code_fffffff00801a650:
// 0xfffffff00801a650: sub sp, sp, #0xd0
sub sp, sp, #0xd0
.globl _n51_wifi_core_code_fffffff00801a654
_n51_wifi_core_code_fffffff00801a654:
// 0xfffffff00801a654: stp x28, x27, [sp, #0x70]
stp x28, x27, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00801a658
_n51_wifi_core_code_fffffff00801a658:
// 0xfffffff00801a658: stp x26, x25, [sp, #0x80]
stp x26, x25, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00801a65c
_n51_wifi_core_code_fffffff00801a65c:
// 0xfffffff00801a65c: stp x24, x23, [sp, #0x90]
stp x24, x23, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00801a660
_n51_wifi_core_code_fffffff00801a660:
// 0xfffffff00801a660: stp x22, x21, [sp, #0xa0]
stp x22, x21, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00801a664
_n51_wifi_core_code_fffffff00801a664:
// 0xfffffff00801a664: stp x20, x19, [sp, #0xb0]
stp x20, x19, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00801a668
_n51_wifi_core_code_fffffff00801a668:
// 0xfffffff00801a668: stp x29, x30, [sp, #0xc0]
stp x29, x30, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff00801a66c
_n51_wifi_core_code_fffffff00801a66c:
// 0xfffffff00801a66c: add x29, sp, #0xc0
add x29, sp, #0xc0
.globl _n51_wifi_core_code_fffffff00801a670
_n51_wifi_core_code_fffffff00801a670:
// 0xfffffff00801a670: mov x24, x4
mov x24, x4
.globl _n51_wifi_core_code_fffffff00801a674
_n51_wifi_core_code_fffffff00801a674:
// 0xfffffff00801a674: mov x21, x3
mov x21, x3
.globl _n51_wifi_core_code_fffffff00801a678
_n51_wifi_core_code_fffffff00801a678:
// 0xfffffff00801a678: mov x19, x2
mov x19, x2
.globl _n51_wifi_core_code_fffffff00801a67c
_n51_wifi_core_code_fffffff00801a67c:
// 0xfffffff00801a67c: mov x20, x1
mov x20, x1
.globl _n51_wifi_core_code_fffffff00801a680
_n51_wifi_core_code_fffffff00801a680:
// 0xfffffff00801a680: mov x22, x0
mov x22, x0
.globl _n51_wifi_core_code_fffffff00801a684
_n51_wifi_core_code_fffffff00801a684:
// 0xfffffff00801a684: cmp w1, #0x34
cmp w1, #0x34
.globl _n51_wifi_core_code_fffffff00801a688
_n51_wifi_core_code_fffffff00801a688:
// 0xfffffff00801a688: b.ls #0xfffffff00801a6dc
b.ls _n51_wifi_core_code_fffffff00801a6dc
.globl _n51_wifi_core_code_fffffff00801a68c
_n51_wifi_core_code_fffffff00801a68c:
// 0xfffffff00801a68c: sub w8, w20, #0xd6
sub w8, w20, #0xd6
.globl _n51_wifi_core_code_fffffff00801a690
_n51_wifi_core_code_fffffff00801a690:
// 0xfffffff00801a690: cmp w8, #0x35
cmp w8, #0x35
.globl _n51_wifi_core_code_fffffff00801a694
_n51_wifi_core_code_fffffff00801a694:
// 0xfffffff00801a694: b.hi #0xfffffff00801a6b4
b.hi _n51_wifi_core_code_fffffff00801a6b4
.globl _n51_wifi_core_code_fffffff00801a698
_n51_wifi_core_code_fffffff00801a698:
// 0xfffffff00801a698: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff00801a69c
_n51_wifi_core_code_fffffff00801a69c:
// 0xfffffff00801a69c: lsl x8, x9, x8
lsl x8, x9, x8
.globl _n51_wifi_core_code_fffffff00801a6a0
_n51_wifi_core_code_fffffff00801a6a0:
// 0xfffffff00801a6a0: mov x9, #1
mov x9, #1
.globl _n51_wifi_core_code_fffffff00801a6a4
_n51_wifi_core_code_fffffff00801a6a4:
// 0xfffffff00801a6a4: movk x9, #0x20, lsl #32
movk x9, #0x20, lsl #32
.globl _n51_wifi_core_code_fffffff00801a6a8
_n51_wifi_core_code_fffffff00801a6a8:
// 0xfffffff00801a6a8: movk x9, #0x20, lsl #48
movk x9, #0x20, lsl #48
.globl _n51_wifi_core_code_fffffff00801a6ac
_n51_wifi_core_code_fffffff00801a6ac:
// 0xfffffff00801a6ac: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff00801a6b0
_n51_wifi_core_code_fffffff00801a6b0:
// 0xfffffff00801a6b0: b.ne #0xfffffff00801a6fc
b.ne _n51_wifi_core_code_fffffff00801a6fc
.globl _n51_wifi_core_code_fffffff00801a6b4
_n51_wifi_core_code_fffffff00801a6b4:
// 0xfffffff00801a6b4: cmp w20, #0xa3
cmp w20, #0xa3
.globl _n51_wifi_core_code_fffffff00801a6b8
_n51_wifi_core_code_fffffff00801a6b8:
// 0xfffffff00801a6b8: b.eq #0xfffffff00801a6fc
b.eq _n51_wifi_core_code_fffffff00801a6fc
.globl _n51_wifi_core_code_fffffff00801a6bc
_n51_wifi_core_code_fffffff00801a6bc:
// 0xfffffff00801a6bc: cbz x21, #0xfffffff00801a988
cbz x21, _n51_wifi_core_code_fffffff00801a988
.globl _n51_wifi_core_code_fffffff00801a6c0
_n51_wifi_core_code_fffffff00801a6c0:
// 0xfffffff00801a6c0: cbz w24, #0xfffffff00801a988
cbz w24, _n51_wifi_core_code_fffffff00801a988
.globl _n51_wifi_core_code_fffffff00801a6c4
_n51_wifi_core_code_fffffff00801a6c4:
// 0xfffffff00801a6c4: cbnz w20, #0xfffffff00801a6fc
cbnz w20, _n51_wifi_core_code_fffffff00801a6fc
.globl _n51_wifi_core_code_fffffff00801a6c8
_n51_wifi_core_code_fffffff00801a6c8:
// 0xfffffff00801a6c8: mov w23, #0
mov w23, #0
.globl _n51_wifi_core_code_fffffff00801a6cc
_n51_wifi_core_code_fffffff00801a6cc:
// 0xfffffff00801a6cc: mov w8, #0x6c77
mov w8, #0x6c77
.globl _n51_wifi_core_code_fffffff00801a6d0
_n51_wifi_core_code_fffffff00801a6d0:
// 0xfffffff00801a6d0: movk w8, #0x14e4, lsl #16
movk w8, #0x14e4, lsl #16
.globl _n51_wifi_core_code_fffffff00801a6d4
_n51_wifi_core_code_fffffff00801a6d4:
// 0xfffffff00801a6d4: str w8, [x21]
str w8, [x21]
.globl _n51_wifi_core_code_fffffff00801a6d8
_n51_wifi_core_code_fffffff00801a6d8:
// 0xfffffff00801a6d8: b #0xfffffff00801aa1c
b _n51_wifi_core_code_fffffff00801aa1c
.globl _n51_wifi_core_code_fffffff00801a6dc
_n51_wifi_core_code_fffffff00801a6dc:
// 0xfffffff00801a6dc: mov w8, w20
mov w8, w20
.globl _n51_wifi_core_code_fffffff00801a6e0
_n51_wifi_core_code_fffffff00801a6e0:
// 0xfffffff00801a6e0: mov w9, #1
mov w9, #1
.globl _n51_wifi_core_code_fffffff00801a6e4
_n51_wifi_core_code_fffffff00801a6e4:
// 0xfffffff00801a6e4: lsl x8, x9, x8
lsl x8, x9, x8
.globl _n51_wifi_core_code_fffffff00801a6e8
_n51_wifi_core_code_fffffff00801a6e8:
// 0xfffffff00801a6e8: mov x9, #0xc
mov x9, #0xc
.globl _n51_wifi_core_code_fffffff00801a6ec
_n51_wifi_core_code_fffffff00801a6ec:
// 0xfffffff00801a6ec: movk x9, #0x800, lsl #16
movk x9, #0x800, lsl #16
.globl _n51_wifi_core_code_fffffff00801a6f0
_n51_wifi_core_code_fffffff00801a6f0:
// 0xfffffff00801a6f0: movk x9, #0x10, lsl #48
movk x9, #0x10, lsl #48
.globl _n51_wifi_core_code_fffffff00801a6f4
_n51_wifi_core_code_fffffff00801a6f4:
// 0xfffffff00801a6f4: tst x8, x9
tst x8, x9
.globl _n51_wifi_core_code_fffffff00801a6f8
_n51_wifi_core_code_fffffff00801a6f8:
// 0xfffffff00801a6f8: b.eq #0xfffffff00801a68c
b.eq _n51_wifi_core_code_fffffff00801a68c
.globl _n51_wifi_core_code_fffffff00801a6fc
_n51_wifi_core_code_fffffff00801a6fc:
// 0xfffffff00801a6fc: mov w1, #-1
mov w1, #-1
.globl _n51_wifi_core_code_fffffff00801a700
_n51_wifi_core_code_fffffff00801a700:
// 0xfffffff00801a700: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00801a704
_n51_wifi_core_code_fffffff00801a704:
// 0xfffffff00801a704: bl #0xfffffff008018fe4
bl _n51_wifi_core_code_fffffff008018fe4
.globl _n51_wifi_core_code_fffffff00801a708
_n51_wifi_core_code_fffffff00801a708:
// 0xfffffff00801a708: cbz w0, #0xfffffff00801a76c
cbz w0, _n51_wifi_core_code_fffffff00801a76c
.globl _n51_wifi_core_code_fffffff00801a70c
_n51_wifi_core_code_fffffff00801a70c:
// 0xfffffff00801a70c: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff00801a710
_n51_wifi_core_code_fffffff00801a710:
// 0xfffffff00801a710: ldr x19, [x22, #0x1db0]
ldr x19, [x22, #7632]
.globl _n51_wifi_core_code_fffffff00801a714
_n51_wifi_core_code_fffffff00801a714:
// 0xfffffff00801a714: ldr x8, [x19, #0x138]
ldr x8, [x19, #0x138]
.globl _n51_wifi_core_code_fffffff00801a718
_n51_wifi_core_code_fffffff00801a718:
// 0xfffffff00801a718: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00801a71c
_n51_wifi_core_code_fffffff00801a71c:
// 0xfffffff00801a71c: cmp w8, #5
cmp w8, #5
.globl _n51_wifi_core_code_fffffff00801a720
_n51_wifi_core_code_fffffff00801a720:
// 0xfffffff00801a720: b.lt #0xfffffff00801aa1c
b.lt _n51_wifi_core_code_fffffff00801aa1c
.globl _n51_wifi_core_code_fffffff00801a724
_n51_wifi_core_code_fffffff00801a724:
// 0xfffffff00801a724: ldr x8, [x22]
ldr x8, [x22]
.globl _n51_wifi_core_code_fffffff00801a728
_n51_wifi_core_code_fffffff00801a728:
// 0xfffffff00801a728: ldr x8, [x8, #0x468]
ldr x8, [x8, #1136]
.globl _n51_wifi_core_code_fffffff00801a72c
_n51_wifi_core_code_fffffff00801a72c:
// 0xfffffff00801a72c: mov x1, x23
mov x1, x23
.globl _n51_wifi_core_code_fffffff00801a730
_n51_wifi_core_code_fffffff00801a730:
// 0xfffffff00801a730: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00801a734
_n51_wifi_core_code_fffffff00801a734:
// 0xfffffff00801a734: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801a738
_n51_wifi_core_code_fffffff00801a738:
// 0xfffffff00801a738: ldr w8, [x22, #0x1a2c]
ldr w8, [x22, #6732]
.globl _n51_wifi_core_code_fffffff00801a73c
_n51_wifi_core_code_fffffff00801a73c:
// 0xfffffff00801a73c: stp x0, x8, [sp, #0x20]
stp x0, x8, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00801a740
_n51_wifi_core_code_fffffff00801a740:
// 0xfffffff00801a740: mov w8, #-1
mov w8, #-1
.globl _n51_wifi_core_code_fffffff00801a744
_n51_wifi_core_code_fffffff00801a744:
// 0xfffffff00801a744: stp x8, x23, [sp, #0x10]
stp x8, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801a748
_n51_wifi_core_code_fffffff00801a748:
// 0xfffffff00801a748: mov w8, #0x2a91
mov w8, #0x2a91
.globl _n51_wifi_core_code_fffffff00801a74c
_n51_wifi_core_code_fffffff00801a74c:
// 0xfffffff00801a74c: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff00801a750
_n51_wifi_core_code_fffffff00801a750:
// 0xfffffff00801a750: add x9, x9, #0x6fc
adrp x9, L_n51_command_string_fffffff0072456fc@PAGE
add x9, x9, L_n51_command_string_fffffff0072456fc@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801a754
_n51_wifi_core_code_fffffff00801a754:
// 0xfffffff00801a754: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00801a758
_n51_wifi_core_code_fffffff00801a758:
// 0xfffffff00801a758: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff00801a75c
_n51_wifi_core_code_fffffff00801a75c:
// 0xfffffff00801a75c: add x1, x1, #0x22e
adrp x1, L_n51_command_string_fffffff00724522e@PAGE
add x1, x1, L_n51_command_string_fffffff00724522e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801a760
_n51_wifi_core_code_fffffff00801a760:
// 0xfffffff00801a760: mov x0, x19
mov x0, x19
.globl _n51_wifi_core_code_fffffff00801a764
_n51_wifi_core_code_fffffff00801a764:
// 0xfffffff00801a764: bl #0xfffffff007f69b38
bl _n51_wifi_image_native_fffffff005f56bb8
.globl _n51_wifi_core_code_fffffff00801a768
_n51_wifi_core_code_fffffff00801a768:
// 0xfffffff00801a768: b #0xfffffff00801aa1c
b _n51_wifi_core_code_fffffff00801aa1c
.globl _n51_wifi_core_code_fffffff00801a76c
_n51_wifi_core_code_fffffff00801a76c:
// 0xfffffff00801a76c: mov w25, w24
mov w25, w24
.globl _n51_wifi_core_code_fffffff00801a770
_n51_wifi_core_code_fffffff00801a770:
// 0xfffffff00801a770: ldr x8, [x22, #0xa28]
ldr x8, [x22, #2632]
.globl _n51_wifi_core_code_fffffff00801a774
_n51_wifi_core_code_fffffff00801a774:
// 0xfffffff00801a774: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff00801a778
_n51_wifi_core_code_fffffff00801a778:
// 0xfffffff00801a778: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801a77c
_n51_wifi_core_code_fffffff00801a77c:
// 0xfffffff00801a77c: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff00801a780
_n51_wifi_core_code_fffffff00801a780:
// 0xfffffff00801a780: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801a784
_n51_wifi_core_code_fffffff00801a784:
// 0xfffffff00801a784: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff00801a788
_n51_wifi_core_code_fffffff00801a788:
// 0xfffffff00801a788: cmp x8, w24, uxtw
cmp x8, w24, uxtw
.globl _n51_wifi_core_code_fffffff00801a78c
_n51_wifi_core_code_fffffff00801a78c:
// 0xfffffff00801a78c: mov x23, x25
mov x23, x25
.globl _n51_wifi_core_code_fffffff00801a790
_n51_wifi_core_code_fffffff00801a790:
// 0xfffffff00801a790: b.hi #0xfffffff00801a7ac
b.hi _n51_wifi_core_code_fffffff00801a7ac
.globl _n51_wifi_core_code_fffffff00801a794
_n51_wifi_core_code_fffffff00801a794:
// 0xfffffff00801a794: ldr x8, [x22, #0xa28]
ldr x8, [x22, #2632]
.globl _n51_wifi_core_code_fffffff00801a798
_n51_wifi_core_code_fffffff00801a798:
// 0xfffffff00801a798: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff00801a79c
_n51_wifi_core_code_fffffff00801a79c:
// 0xfffffff00801a79c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801a7a0
_n51_wifi_core_code_fffffff00801a7a0:
// 0xfffffff00801a7a0: ldr x8, [x8, #0x5c0]
ldr x8, [x8, #1480]
.globl _n51_wifi_core_code_fffffff00801a7a4
_n51_wifi_core_code_fffffff00801a7a4:
// 0xfffffff00801a7a4: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801a7a8
_n51_wifi_core_code_fffffff00801a7a8:
// 0xfffffff00801a7a8: sub x23, x0, #0x10
sub x23, x0, #0x10
.globl _n51_wifi_core_code_fffffff00801a7ac
_n51_wifi_core_code_fffffff00801a7ac:
// 0xfffffff00801a7ac: orr w26, w20, #1
orr w26, w20, #1
.globl _n51_wifi_core_code_fffffff00801a7b0
_n51_wifi_core_code_fffffff00801a7b0:
// 0xfffffff00801a7b0: cmp w26, #0x107
cmp w26, #0x107
.globl _n51_wifi_core_code_fffffff00801a7b4
_n51_wifi_core_code_fffffff00801a7b4:
// 0xfffffff00801a7b4: b.ne #0xfffffff00801a7e0
b.ne _n51_wifi_core_code_fffffff00801a7e0
.globl _n51_wifi_core_code_fffffff00801a7b8
_n51_wifi_core_code_fffffff00801a7b8:
// 0xfffffff00801a7b8: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00801a7bc
_n51_wifi_core_code_fffffff00801a7bc:
// 0xfffffff00801a7bc: bl #0xfffffff0075a7e40
bl _strlen
.globl _n51_wifi_core_code_fffffff00801a7c0
_n51_wifi_core_code_fffffff00801a7c0:
// 0xfffffff00801a7c0: adds w8, w0, #1
adds w8, w0, #1
.globl _n51_wifi_core_code_fffffff00801a7c4
_n51_wifi_core_code_fffffff00801a7c4:
// 0xfffffff00801a7c4: b.eq #0xfffffff00801a838
b.eq _n51_wifi_core_code_fffffff00801a838
.globl _n51_wifi_core_code_fffffff00801a7c8
_n51_wifi_core_code_fffffff00801a7c8:
// 0xfffffff00801a7c8: cmp x23, w8, uxtw
cmp x23, w8, uxtw
.globl _n51_wifi_core_code_fffffff00801a7cc
_n51_wifi_core_code_fffffff00801a7cc:
// 0xfffffff00801a7cc: b.ls #0xfffffff00801a838
b.ls _n51_wifi_core_code_fffffff00801a838
.globl _n51_wifi_core_code_fffffff00801a7d0
_n51_wifi_core_code_fffffff00801a7d0:
// 0xfffffff00801a7d0: mov w27, w8
mov w27, w8
.globl _n51_wifi_core_code_fffffff00801a7d4
_n51_wifi_core_code_fffffff00801a7d4:
// 0xfffffff00801a7d4: sub x23, x23, x27
sub x23, x23, x27
.globl _n51_wifi_core_code_fffffff00801a7d8
_n51_wifi_core_code_fffffff00801a7d8:
// 0xfffffff00801a7d8: add x24, x21, x27
add x24, x21, x27
.globl _n51_wifi_core_code_fffffff00801a7dc
_n51_wifi_core_code_fffffff00801a7dc:
// 0xfffffff00801a7dc: b #0xfffffff00801a7e8
b _n51_wifi_core_code_fffffff00801a7e8
.globl _n51_wifi_core_code_fffffff00801a7e0
_n51_wifi_core_code_fffffff00801a7e0:
// 0xfffffff00801a7e0: mov x27, #0
mov x27, #0
.globl _n51_wifi_core_code_fffffff00801a7e4
_n51_wifi_core_code_fffffff00801a7e4:
// 0xfffffff00801a7e4: mov x24, x21
mov x24, x21
.globl _n51_wifi_core_code_fffffff00801a7e8
_n51_wifi_core_code_fffffff00801a7e8:
// 0xfffffff00801a7e8: ldr x8, [x22, #0xa28]
ldr x8, [x22, #2632]
.globl _n51_wifi_core_code_fffffff00801a7ec
_n51_wifi_core_code_fffffff00801a7ec:
// 0xfffffff00801a7ec: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff00801a7f0
_n51_wifi_core_code_fffffff00801a7f0:
// 0xfffffff00801a7f0: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801a7f4
_n51_wifi_core_code_fffffff00801a7f4:
// 0xfffffff00801a7f4: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff00801a7f8
_n51_wifi_core_code_fffffff00801a7f8:
// 0xfffffff00801a7f8: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801a7fc
_n51_wifi_core_code_fffffff00801a7fc:
// 0xfffffff00801a7fc: sub x8, x0, #0x10
sub x8, x0, #0x10
.globl _n51_wifi_core_code_fffffff00801a800
_n51_wifi_core_code_fffffff00801a800:
// 0xfffffff00801a800: cmp w20, #0x106
cmp w20, #0x106
.globl _n51_wifi_core_code_fffffff00801a804
_n51_wifi_core_code_fffffff00801a804:
// 0xfffffff00801a804: b.ne #0xfffffff00801a840
b.ne _n51_wifi_core_code_fffffff00801a840
.globl _n51_wifi_core_code_fffffff00801a808
_n51_wifi_core_code_fffffff00801a808:
// 0xfffffff00801a808: sub x8, x8, x27
sub x8, x8, x27
.globl _n51_wifi_core_code_fffffff00801a80c
_n51_wifi_core_code_fffffff00801a80c:
// 0xfffffff00801a80c: cmp x8, x25
cmp x8, x25
.globl _n51_wifi_core_code_fffffff00801a810
_n51_wifi_core_code_fffffff00801a810:
// 0xfffffff00801a810: b.hi #0xfffffff00801a860
b.hi _n51_wifi_core_code_fffffff00801a860
.globl _n51_wifi_core_code_fffffff00801a814
_n51_wifi_core_code_fffffff00801a814:
// 0xfffffff00801a814: ldr x8, [x22, #0xa28]
ldr x8, [x22, #2632]
.globl _n51_wifi_core_code_fffffff00801a818
_n51_wifi_core_code_fffffff00801a818:
// 0xfffffff00801a818: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff00801a81c
_n51_wifi_core_code_fffffff00801a81c:
// 0xfffffff00801a81c: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801a820
_n51_wifi_core_code_fffffff00801a820:
// 0xfffffff00801a820: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff00801a824
_n51_wifi_core_code_fffffff00801a824:
// 0xfffffff00801a824: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801a828
_n51_wifi_core_code_fffffff00801a828:
// 0xfffffff00801a828: mov x8, #-0x10
mov x8, #-0x10
.globl _n51_wifi_core_code_fffffff00801a82c
_n51_wifi_core_code_fffffff00801a82c:
// 0xfffffff00801a82c: sub x8, x8, x27
sub x8, x8, x27
.globl _n51_wifi_core_code_fffffff00801a830
_n51_wifi_core_code_fffffff00801a830:
// 0xfffffff00801a830: add x25, x8, x0
add x25, x8, x0
.globl _n51_wifi_core_code_fffffff00801a834
_n51_wifi_core_code_fffffff00801a834:
// 0xfffffff00801a834: b #0xfffffff00801a860
b _n51_wifi_core_code_fffffff00801a860
.globl _n51_wifi_core_code_fffffff00801a838
_n51_wifi_core_code_fffffff00801a838:
// 0xfffffff00801a838: mov w23, #-0x1fffffff
mov w23, #-0x1fffffff
.globl _n51_wifi_core_code_fffffff00801a83c
_n51_wifi_core_code_fffffff00801a83c:
// 0xfffffff00801a83c: b #0xfffffff00801aa1c
b _n51_wifi_core_code_fffffff00801aa1c
.globl _n51_wifi_core_code_fffffff00801a840
_n51_wifi_core_code_fffffff00801a840:
// 0xfffffff00801a840: cmp x8, x25
cmp x8, x25
.globl _n51_wifi_core_code_fffffff00801a844
_n51_wifi_core_code_fffffff00801a844:
// 0xfffffff00801a844: b.hi #0xfffffff00801a860
b.hi _n51_wifi_core_code_fffffff00801a860
.globl _n51_wifi_core_code_fffffff00801a848
_n51_wifi_core_code_fffffff00801a848:
// 0xfffffff00801a848: ldr x8, [x22, #0xa28]
ldr x8, [x22, #2632]
.globl _n51_wifi_core_code_fffffff00801a84c
_n51_wifi_core_code_fffffff00801a84c:
// 0xfffffff00801a84c: ldr x0, [x8, #0xd8]
ldr x0, [x8, #0xd8]
.globl _n51_wifi_core_code_fffffff00801a850
_n51_wifi_core_code_fffffff00801a850:
// 0xfffffff00801a850: ldr x8, [x0]
ldr x8, [x0]
.globl _n51_wifi_core_code_fffffff00801a854
_n51_wifi_core_code_fffffff00801a854:
// 0xfffffff00801a854: ldr x8, [x8, #0x5b0]
ldr x8, [x8, #1464]
.globl _n51_wifi_core_code_fffffff00801a858
_n51_wifi_core_code_fffffff00801a858:
// 0xfffffff00801a858: blr x8
blr x8
.globl _n51_wifi_core_code_fffffff00801a85c
_n51_wifi_core_code_fffffff00801a85c:
// 0xfffffff00801a85c: sub x25, x0, #0x10
sub x25, x0, #0x10
.globl _n51_wifi_core_code_fffffff00801a860
_n51_wifi_core_code_fffffff00801a860:
// 0xfffffff00801a860: cmp w26, #0x107
cmp w26, #0x107
.globl _n51_wifi_core_code_fffffff00801a864
_n51_wifi_core_code_fffffff00801a864:
// 0xfffffff00801a864: b.ne #0xfffffff00801a884
b.ne _n51_wifi_core_code_fffffff00801a884
.globl _n51_wifi_core_code_fffffff00801a868
_n51_wifi_core_code_fffffff00801a868:
// 0xfffffff00801a868: ldr x0, [x22, #0x1db0]
ldr x0, [x22, #7632]
.globl _n51_wifi_core_code_fffffff00801a86c
_n51_wifi_core_code_fffffff00801a86c:
// 0xfffffff00801a86c: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00801a870
_n51_wifi_core_code_fffffff00801a870:
// 0xfffffff00801a870: ldr w9, [x8, #8]
ldr w9, [x8, #8]
.globl _n51_wifi_core_code_fffffff00801a874
_n51_wifi_core_code_fffffff00801a874:
// 0xfffffff00801a874: cmp w9, #4
cmp w9, #4
.globl _n51_wifi_core_code_fffffff00801a878
_n51_wifi_core_code_fffffff00801a878:
// 0xfffffff00801a878: b.lt #0xfffffff00801a884
b.lt _n51_wifi_core_code_fffffff00801a884
.globl _n51_wifi_core_code_fffffff00801a87c
_n51_wifi_core_code_fffffff00801a87c:
// 0xfffffff00801a87c: ldrb w8, [x8, #0x20]
ldrb w8, [x8, #0x20]
.globl _n51_wifi_core_code_fffffff00801a880
_n51_wifi_core_code_fffffff00801a880:
// 0xfffffff00801a880: tbnz w8, #2, #0xfffffff00801aa40
tbnz w8, #2, _n51_wifi_core_code_fffffff00801aa40
.globl _n51_wifi_core_code_fffffff00801a884
_n51_wifi_core_code_fffffff00801a884:
// 0xfffffff00801a884: stp xzr, xzr, [sp, #0x48]
stp xzr, xzr, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff00801a888
_n51_wifi_core_code_fffffff00801a888:
// 0xfffffff00801a888: cmp x21, #0
cmp x21, #0
.globl _n51_wifi_core_code_fffffff00801a88c
_n51_wifi_core_code_fffffff00801a88c:
// 0xfffffff00801a88c: cset w8, ne
cset w8, ne
.globl _n51_wifi_core_code_fffffff00801a890
_n51_wifi_core_code_fffffff00801a890:
// 0xfffffff00801a890: cmp x25, #0
cmp x25, #0
.globl _n51_wifi_core_code_fffffff00801a894
_n51_wifi_core_code_fffffff00801a894:
// 0xfffffff00801a894: cset w9, ne
cset w9, ne
.globl _n51_wifi_core_code_fffffff00801a898
_n51_wifi_core_code_fffffff00801a898:
// 0xfffffff00801a898: and w9, w8, w9
and w9, w8, w9
.globl _n51_wifi_core_code_fffffff00801a89c
_n51_wifi_core_code_fffffff00801a89c:
// 0xfffffff00801a89c: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00801a8a0
_n51_wifi_core_code_fffffff00801a8a0:
// 0xfffffff00801a8a0: b.ne #0xfffffff00801a8b0
b.ne _n51_wifi_core_code_fffffff00801a8b0
.globl _n51_wifi_core_code_fffffff00801a8a4
_n51_wifi_core_code_fffffff00801a8a4:
// 0xfffffff00801a8a4: and x8, x25, #0xffff
and x8, x25, #0xffff
.globl _n51_wifi_core_code_fffffff00801a8a8
_n51_wifi_core_code_fffffff00801a8a8:
// 0xfffffff00801a8a8: bfi x8, x25, #0x20, #0x10
bfi x8, x25, #0x20, #0x10
.globl _n51_wifi_core_code_fffffff00801a8ac
_n51_wifi_core_code_fffffff00801a8ac:
// 0xfffffff00801a8ac: stp x21, x8, [sp, #0x48]
stp x21, x8, [sp, #0x48]
.globl _n51_wifi_core_code_fffffff00801a8b0
_n51_wifi_core_code_fffffff00801a8b0:
// 0xfffffff00801a8b0: stp xzr, xzr, [sp, #0x38]
stp xzr, xzr, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff00801a8b4
_n51_wifi_core_code_fffffff00801a8b4:
// 0xfffffff00801a8b4: cbz x21, #0xfffffff00801a8c4
cbz x21, _n51_wifi_core_code_fffffff00801a8c4
.globl _n51_wifi_core_code_fffffff00801a8b8
_n51_wifi_core_code_fffffff00801a8b8:
// 0xfffffff00801a8b8: cbz x23, #0xfffffff00801a8c4
cbz x23, _n51_wifi_core_code_fffffff00801a8c4
.globl _n51_wifi_core_code_fffffff00801a8bc
_n51_wifi_core_code_fffffff00801a8bc:
// 0xfffffff00801a8bc: and x8, x23, #0xffff
and x8, x23, #0xffff
.globl _n51_wifi_core_code_fffffff00801a8c0
_n51_wifi_core_code_fffffff00801a8c0:
// 0xfffffff00801a8c0: stp x24, x8, [sp, #0x38]
stp x24, x8, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff00801a8c4
_n51_wifi_core_code_fffffff00801a8c4:
// 0xfffffff00801a8c4: ldr x22, [x22, #0xa28]
ldr x22, [x22, #2632]
.globl _n51_wifi_core_code_fffffff00801a8c8
_n51_wifi_core_code_fffffff00801a8c8:
// 0xfffffff00801a8c8: cmp w20, #0x106
cmp w20, #0x106
.globl _n51_wifi_core_code_fffffff00801a8cc
_n51_wifi_core_code_fffffff00801a8cc:
// 0xfffffff00801a8cc: b.ne #0xfffffff00801a908
b.ne _n51_wifi_core_code_fffffff00801a908
.globl _n51_wifi_core_code_fffffff00801a8d0
_n51_wifi_core_code_fffffff00801a8d0:
// 0xfffffff00801a8d0: and w8, w19, #0xff
and w8, w19, #0xff
.globl _n51_wifi_core_code_fffffff00801a8d4
_n51_wifi_core_code_fffffff00801a8d4:
// 0xfffffff00801a8d4: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff00801a8d8
_n51_wifi_core_code_fffffff00801a8d8:
// 0xfffffff00801a8d8: b.lo #0xfffffff00801a8f0
b.lo _n51_wifi_core_code_fffffff00801a8f0
.globl _n51_wifi_core_code_fffffff00801a8dc
_n51_wifi_core_code_fffffff00801a8dc:
// 0xfffffff00801a8dc: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff00801a8e0
_n51_wifi_core_code_fffffff00801a8e0:
// 0xfffffff00801a8e0: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00801a8e4
_n51_wifi_core_code_fffffff00801a8e4:
// 0xfffffff00801a8e4: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00801a8e8
_n51_wifi_core_code_fffffff00801a8e8:
// 0xfffffff00801a8e8: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00801a8ec
_n51_wifi_core_code_fffffff00801a8ec:
// 0xfffffff00801a8ec: b.ge #0xfffffff00801aa84
b.ge _n51_wifi_core_code_fffffff00801aa84
.globl _n51_wifi_core_code_fffffff00801a8f0
_n51_wifi_core_code_fffffff00801a8f0:
// 0xfffffff00801a8f0: cbz x21, #0xfffffff00801aaa8
cbz x21, _n51_wifi_core_code_fffffff00801aaa8
.globl _n51_wifi_core_code_fffffff00801a8f4
_n51_wifi_core_code_fffffff00801a8f4:
// 0xfffffff00801a8f4: strb w19, [sp, #0x58]
strb w19, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff00801a8f8
_n51_wifi_core_code_fffffff00801a8f8:
// 0xfffffff00801a8f8: mov w8, #0x106
mov w8, #0x106
.globl _n51_wifi_core_code_fffffff00801a8fc
_n51_wifi_core_code_fffffff00801a8fc:
// 0xfffffff00801a8fc: str w8, [sp, #0x5c]
str w8, [sp, #0x5c]
.globl _n51_wifi_core_code_fffffff00801a900
_n51_wifi_core_code_fffffff00801a900:
// 0xfffffff00801a900: str x21, [sp, #0x60]
str x21, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00801a904
_n51_wifi_core_code_fffffff00801a904:
// 0xfffffff00801a904: b #0xfffffff00801a95c
b _n51_wifi_core_code_fffffff00801a95c
.globl _n51_wifi_core_code_fffffff00801a908
_n51_wifi_core_code_fffffff00801a908:
// 0xfffffff00801a908: cmp w20, #0x107
cmp w20, #0x107
.globl _n51_wifi_core_code_fffffff00801a90c
_n51_wifi_core_code_fffffff00801a90c:
// 0xfffffff00801a90c: b.ne #0xfffffff00801a92c
b.ne _n51_wifi_core_code_fffffff00801a92c
.globl _n51_wifi_core_code_fffffff00801a910
_n51_wifi_core_code_fffffff00801a910:
// 0xfffffff00801a910: and w1, w19, #0xff
and w1, w19, #0xff
.globl _n51_wifi_core_code_fffffff00801a914
_n51_wifi_core_code_fffffff00801a914:
// 0xfffffff00801a914: add x3, sp, #0x38
add x3, sp, #0x38
.globl _n51_wifi_core_code_fffffff00801a918
_n51_wifi_core_code_fffffff00801a918:
// 0xfffffff00801a918: add x4, sp, #0x48
add x4, sp, #0x48
.globl _n51_wifi_core_code_fffffff00801a91c
_n51_wifi_core_code_fffffff00801a91c:
// 0xfffffff00801a91c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00801a920
_n51_wifi_core_code_fffffff00801a920:
// 0xfffffff00801a920: mov x2, x21
mov x2, x21
.globl _n51_wifi_core_code_fffffff00801a924
_n51_wifi_core_code_fffffff00801a924:
// 0xfffffff00801a924: bl #0xfffffff00801aafc
bl _n51_wifi_core_code_fffffff00801aafc
.globl _n51_wifi_core_code_fffffff00801a928
_n51_wifi_core_code_fffffff00801a928:
// 0xfffffff00801a928: b #0xfffffff00801aa18
b _n51_wifi_core_code_fffffff00801aa18
.globl _n51_wifi_core_code_fffffff00801a92c
_n51_wifi_core_code_fffffff00801a92c:
// 0xfffffff00801a92c: and w8, w19, #0xff
and w8, w19, #0xff
.globl _n51_wifi_core_code_fffffff00801a930
_n51_wifi_core_code_fffffff00801a930:
// 0xfffffff00801a930: cmp w8, #4
cmp w8, #4
.globl _n51_wifi_core_code_fffffff00801a934
_n51_wifi_core_code_fffffff00801a934:
// 0xfffffff00801a934: cbz w9, #0xfffffff00801a9c8
cbz w9, _n51_wifi_core_code_fffffff00801a9c8
.globl _n51_wifi_core_code_fffffff00801a938
_n51_wifi_core_code_fffffff00801a938:
// 0xfffffff00801a938: b.lo #0xfffffff00801a950
b.lo _n51_wifi_core_code_fffffff00801a950
.globl _n51_wifi_core_code_fffffff00801a93c
_n51_wifi_core_code_fffffff00801a93c:
// 0xfffffff00801a93c: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff00801a940
_n51_wifi_core_code_fffffff00801a940:
// 0xfffffff00801a940: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00801a944
_n51_wifi_core_code_fffffff00801a944:
// 0xfffffff00801a944: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00801a948
_n51_wifi_core_code_fffffff00801a948:
// 0xfffffff00801a948: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00801a94c
_n51_wifi_core_code_fffffff00801a94c:
// 0xfffffff00801a94c: b.ge #0xfffffff00801aab4
b.ge _n51_wifi_core_code_fffffff00801aab4
.globl _n51_wifi_core_code_fffffff00801a950
_n51_wifi_core_code_fffffff00801a950:
// 0xfffffff00801a950: strb w19, [sp, #0x58]
strb w19, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff00801a954
_n51_wifi_core_code_fffffff00801a954:
// 0xfffffff00801a954: str w20, [sp, #0x5c]
str w20, [sp, #0x5c]
.globl _n51_wifi_core_code_fffffff00801a958
_n51_wifi_core_code_fffffff00801a958:
// 0xfffffff00801a958: str xzr, [sp, #0x60]
str xzr, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00801a95c
_n51_wifi_core_code_fffffff00801a95c:
// 0xfffffff00801a95c: mov w8, #5
mov w8, #5
.globl _n51_wifi_core_code_fffffff00801a960
_n51_wifi_core_code_fffffff00801a960:
// 0xfffffff00801a960: str w8, [sp, #0x68]
str w8, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff00801a964
_n51_wifi_core_code_fffffff00801a964:
// 0xfffffff00801a964: add x8, sp, #0x48
add x8, sp, #0x48
.globl _n51_wifi_core_code_fffffff00801a968
_n51_wifi_core_code_fffffff00801a968:
// 0xfffffff00801a968: add x4, x8, #0xa
add x4, x8, #0xa
.globl _n51_wifi_core_code_fffffff00801a96c
_n51_wifi_core_code_fffffff00801a96c:
// 0xfffffff00801a96c: add x5, x22, #0x100
add x5, x22, #0x100
.globl _n51_wifi_core_code_fffffff00801a970
_n51_wifi_core_code_fffffff00801a970:
// 0xfffffff00801a970: add x1, sp, #0x58
add x1, sp, #0x58
.globl _n51_wifi_core_code_fffffff00801a974
_n51_wifi_core_code_fffffff00801a974:
// 0xfffffff00801a974: add x2, sp, #0x38
add x2, sp, #0x38
.globl _n51_wifi_core_code_fffffff00801a978
_n51_wifi_core_code_fffffff00801a978:
// 0xfffffff00801a978: add x3, sp, #0x48
add x3, sp, #0x48
.globl _n51_wifi_core_code_fffffff00801a97c
_n51_wifi_core_code_fffffff00801a97c:
// 0xfffffff00801a97c: mov w6, #0
mov w6, #0
.globl _n51_wifi_core_code_fffffff00801a980
_n51_wifi_core_code_fffffff00801a980:
// 0xfffffff00801a980: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00801a984
_n51_wifi_core_code_fffffff00801a984:
// 0xfffffff00801a984: b #0xfffffff00801aa14
b _n51_wifi_core_code_fffffff00801aa14
.globl _n51_wifi_core_code_fffffff00801a988
_n51_wifi_core_code_fffffff00801a988:
// 0xfffffff00801a988: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff00801a98c
_n51_wifi_core_code_fffffff00801a98c:
// 0xfffffff00801a98c: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00801a990
_n51_wifi_core_code_fffffff00801a990:
// 0xfffffff00801a990: ldr x0, [x22, #0x1db0]
ldr x0, [x22, #7632]
.globl _n51_wifi_core_code_fffffff00801a994
_n51_wifi_core_code_fffffff00801a994:
// 0xfffffff00801a994: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00801a998
_n51_wifi_core_code_fffffff00801a998:
// 0xfffffff00801a998: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00801a99c
_n51_wifi_core_code_fffffff00801a99c:
// 0xfffffff00801a99c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00801a9a0
_n51_wifi_core_code_fffffff00801a9a0:
// 0xfffffff00801a9a0: b.lt #0xfffffff00801aa1c
b.lt _n51_wifi_core_code_fffffff00801aa1c
.globl _n51_wifi_core_code_fffffff00801a9a4
_n51_wifi_core_code_fffffff00801a9a4:
// 0xfffffff00801a9a4: stp x23, x20, [sp, #0x10]
stp x23, x20, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801a9a8
_n51_wifi_core_code_fffffff00801a9a8:
// 0xfffffff00801a9a8: mov w8, #0x2a7c
mov w8, #0x2a7c
.globl _n51_wifi_core_code_fffffff00801a9ac
_n51_wifi_core_code_fffffff00801a9ac:
// 0xfffffff00801a9ac: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff00801a9b0
_n51_wifi_core_code_fffffff00801a9b0:
// 0xfffffff00801a9b0: add x9, x9, #0x6fc
adrp x9, L_n51_command_string_fffffff0072456fc@PAGE
add x9, x9, L_n51_command_string_fffffff0072456fc@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801a9b4
_n51_wifi_core_code_fffffff00801a9b4:
// 0xfffffff00801a9b4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00801a9b8
_n51_wifi_core_code_fffffff00801a9b8:
// 0xfffffff00801a9b8: adrp x1, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff00801a9bc
_n51_wifi_core_code_fffffff00801a9bc:
// 0xfffffff00801a9bc: add x1, x1, #0x6c8
adrp x1, L_n51_command_string_fffffff0072456c8@PAGE
add x1, x1, L_n51_command_string_fffffff0072456c8@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801a9c0
_n51_wifi_core_code_fffffff00801a9c0:
// 0xfffffff00801a9c0: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00801a9c4
_n51_wifi_core_code_fffffff00801a9c4:
// 0xfffffff00801a9c4: b #0xfffffff00801aa1c
b _n51_wifi_core_code_fffffff00801aa1c
.globl _n51_wifi_core_code_fffffff00801a9c8
_n51_wifi_core_code_fffffff00801a9c8:
// 0xfffffff00801a9c8: b.lo #0xfffffff00801a9e0
b.lo _n51_wifi_core_code_fffffff00801a9e0
.globl _n51_wifi_core_code_fffffff00801a9cc
_n51_wifi_core_code_fffffff00801a9cc:
// 0xfffffff00801a9cc: ldr x0, [x22, #0xe0]
ldr x0, [x22, #0xe0]
.globl _n51_wifi_core_code_fffffff00801a9d0
_n51_wifi_core_code_fffffff00801a9d0:
// 0xfffffff00801a9d0: ldr x9, [x0, #0x138]
ldr x9, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00801a9d4
_n51_wifi_core_code_fffffff00801a9d4:
// 0xfffffff00801a9d4: ldr w9, [x9, #8]
ldr w9, [x9, #8]
.globl _n51_wifi_core_code_fffffff00801a9d8
_n51_wifi_core_code_fffffff00801a9d8:
// 0xfffffff00801a9d8: cmp w9, #1
cmp w9, #1
.globl _n51_wifi_core_code_fffffff00801a9dc
_n51_wifi_core_code_fffffff00801a9dc:
// 0xfffffff00801a9dc: b.ge #0xfffffff00801aad8
b.ge _n51_wifi_core_code_fffffff00801aad8
.globl _n51_wifi_core_code_fffffff00801a9e0
_n51_wifi_core_code_fffffff00801a9e0:
// 0xfffffff00801a9e0: strb w19, [sp, #0x58]
strb w19, [sp, #0x58]
.globl _n51_wifi_core_code_fffffff00801a9e4
_n51_wifi_core_code_fffffff00801a9e4:
// 0xfffffff00801a9e4: str w20, [sp, #0x5c]
str w20, [sp, #0x5c]
.globl _n51_wifi_core_code_fffffff00801a9e8
_n51_wifi_core_code_fffffff00801a9e8:
// 0xfffffff00801a9e8: str xzr, [sp, #0x60]
str xzr, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00801a9ec
_n51_wifi_core_code_fffffff00801a9ec:
// 0xfffffff00801a9ec: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff00801a9f0
_n51_wifi_core_code_fffffff00801a9f0:
// 0xfffffff00801a9f0: str w8, [sp, #0x68]
str w8, [sp, #0x68]
.globl _n51_wifi_core_code_fffffff00801a9f4
_n51_wifi_core_code_fffffff00801a9f4:
// 0xfffffff00801a9f4: add x5, x22, #0x100
add x5, x22, #0x100
.globl _n51_wifi_core_code_fffffff00801a9f8
_n51_wifi_core_code_fffffff00801a9f8:
// 0xfffffff00801a9f8: adrp x4, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00801a9fc
_n51_wifi_core_code_fffffff00801a9fc:
// 0xfffffff00801a9fc: add x4, x4, #0x990
adrp x4, L_n51_command_zero_length@PAGE
add x4, x4, L_n51_command_zero_length@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aa00
_n51_wifi_core_code_fffffff00801aa00:
// 0xfffffff00801aa00: add x1, sp, #0x58
add x1, sp, #0x58
.globl _n51_wifi_core_code_fffffff00801aa04
_n51_wifi_core_code_fffffff00801aa04:
// 0xfffffff00801aa04: add x2, sp, #0x38
add x2, sp, #0x38
.globl _n51_wifi_core_code_fffffff00801aa08
_n51_wifi_core_code_fffffff00801aa08:
// 0xfffffff00801aa08: mov w6, #0
mov w6, #0
.globl _n51_wifi_core_code_fffffff00801aa0c
_n51_wifi_core_code_fffffff00801aa0c:
// 0xfffffff00801aa0c: mov x0, x22
mov x0, x22
.globl _n51_wifi_core_code_fffffff00801aa10
_n51_wifi_core_code_fffffff00801aa10:
// 0xfffffff00801aa10: mov x3, #0
mov x3, #0
.globl _n51_wifi_core_code_fffffff00801aa14
_n51_wifi_core_code_fffffff00801aa14:
// 0xfffffff00801aa14: bl #0xfffffff008073c70
bl _n51_wifi_core_code_fffffff008073c70
.globl _n51_wifi_core_code_fffffff00801aa18
_n51_wifi_core_code_fffffff00801aa18:
// 0xfffffff00801aa18: mov x23, x0
mov x23, x0
.globl _n51_wifi_core_code_fffffff00801aa1c
_n51_wifi_core_code_fffffff00801aa1c:
// 0xfffffff00801aa1c: mov x0, x23
mov x0, x23
.globl _n51_wifi_core_code_fffffff00801aa20
_n51_wifi_core_code_fffffff00801aa20:
// 0xfffffff00801aa20: ldp x29, x30, [sp, #0xc0]
ldp x29, x30, [sp, #0xc0]
.globl _n51_wifi_core_code_fffffff00801aa24
_n51_wifi_core_code_fffffff00801aa24:
// 0xfffffff00801aa24: ldp x20, x19, [sp, #0xb0]
ldp x20, x19, [sp, #0xb0]
.globl _n51_wifi_core_code_fffffff00801aa28
_n51_wifi_core_code_fffffff00801aa28:
// 0xfffffff00801aa28: ldp x22, x21, [sp, #0xa0]
ldp x22, x21, [sp, #0xa0]
.globl _n51_wifi_core_code_fffffff00801aa2c
_n51_wifi_core_code_fffffff00801aa2c:
// 0xfffffff00801aa2c: ldp x24, x23, [sp, #0x90]
ldp x24, x23, [sp, #0x90]
.globl _n51_wifi_core_code_fffffff00801aa30
_n51_wifi_core_code_fffffff00801aa30:
// 0xfffffff00801aa30: ldp x26, x25, [sp, #0x80]
ldp x26, x25, [sp, #0x80]
.globl _n51_wifi_core_code_fffffff00801aa34
_n51_wifi_core_code_fffffff00801aa34:
// 0xfffffff00801aa34: ldp x28, x27, [sp, #0x70]
ldp x28, x27, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00801aa38
_n51_wifi_core_code_fffffff00801aa38:
// 0xfffffff00801aa38: add sp, sp, #0xd0
add sp, sp, #0xd0
.globl _n51_wifi_core_code_fffffff00801aa3c
_n51_wifi_core_code_fffffff00801aa3c:
// 0xfffffff00801aa3c: ret 
ret 
.globl _n51_wifi_core_code_fffffff00801aa40
_n51_wifi_core_code_fffffff00801aa40:
// 0xfffffff00801aa40: adrp x8, #0xfffffff007227000
nop
.globl _n51_wifi_core_code_fffffff00801aa44
_n51_wifi_core_code_fffffff00801aa44:
// 0xfffffff00801aa44: add x8, x8, #0x944
adrp x8, L_n51_command_string_fffffff007227944@PAGE
add x8, x8, L_n51_command_string_fffffff007227944@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aa48
_n51_wifi_core_code_fffffff00801aa48:
// 0xfffffff00801aa48: adrp x9, #0xfffffff007227000
nop
.globl _n51_wifi_core_code_fffffff00801aa4c
_n51_wifi_core_code_fffffff00801aa4c:
// 0xfffffff00801aa4c: add x9, x9, #0x940
adrp x9, L_n51_command_string_fffffff007227940@PAGE
add x9, x9, L_n51_command_string_fffffff007227940@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aa50
_n51_wifi_core_code_fffffff00801aa50:
// 0xfffffff00801aa50: cmp w20, #0x106
cmp w20, #0x106
.globl _n51_wifi_core_code_fffffff00801aa54
_n51_wifi_core_code_fffffff00801aa54:
// 0xfffffff00801aa54: csel x8, x9, x8, eq
csel x8, x9, x8, eq
.globl _n51_wifi_core_code_fffffff00801aa58
_n51_wifi_core_code_fffffff00801aa58:
// 0xfffffff00801aa58: stp x23, x25, [sp, #0x20]
stp x23, x25, [sp, #0x20]
.globl _n51_wifi_core_code_fffffff00801aa5c
_n51_wifi_core_code_fffffff00801aa5c:
// 0xfffffff00801aa5c: stp x8, x21, [sp, #0x10]
stp x8, x21, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801aa60
_n51_wifi_core_code_fffffff00801aa60:
// 0xfffffff00801aa60: mov w8, #0x2aaa
mov w8, #0x2aaa
.globl _n51_wifi_core_code_fffffff00801aa64
_n51_wifi_core_code_fffffff00801aa64:
// 0xfffffff00801aa64: adrp x9, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff00801aa68
_n51_wifi_core_code_fffffff00801aa68:
// 0xfffffff00801aa68: add x9, x9, #0x6fc
adrp x9, L_n51_command_string_fffffff0072456fc@PAGE
add x9, x9, L_n51_command_string_fffffff0072456fc@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aa6c
_n51_wifi_core_code_fffffff00801aa6c:
// 0xfffffff00801aa6c: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00801aa70
_n51_wifi_core_code_fffffff00801aa70:
// 0xfffffff00801aa70: adrp x2, #0xfffffff007245000
nop
.globl _n51_wifi_core_code_fffffff00801aa74
_n51_wifi_core_code_fffffff00801aa74:
// 0xfffffff00801aa74: add x2, x2, #0x706
adrp x2, L_n51_command_string_fffffff007245706@PAGE
add x2, x2, L_n51_command_string_fffffff007245706@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aa78
_n51_wifi_core_code_fffffff00801aa78:
// 0xfffffff00801aa78: mov w1, #4
mov w1, #4
.globl _n51_wifi_core_code_fffffff00801aa7c
_n51_wifi_core_code_fffffff00801aa7c:
// 0xfffffff00801aa7c: bl #0xfffffff007f69b04
bl _n51_wifi_user_native_fffffff005f56b58
.globl _n51_wifi_core_code_fffffff00801aa80
_n51_wifi_core_code_fffffff00801aa80:
// 0xfffffff00801aa80: b #0xfffffff00801a884
b _n51_wifi_core_code_fffffff00801a884
.globl _n51_wifi_core_code_fffffff00801aa84
_n51_wifi_core_code_fffffff00801aa84:
// 0xfffffff00801aa84: stp x21, x8, [sp, #0x10]
stp x21, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801aa88
_n51_wifi_core_code_fffffff00801aa88:
// 0xfffffff00801aa88: mov w8, #0x18b
mov w8, #0x18b
.globl _n51_wifi_core_code_fffffff00801aa8c
_n51_wifi_core_code_fffffff00801aa8c:
// 0xfffffff00801aa8c: adrp x9, #0xfffffff00725b000
nop
.globl _n51_wifi_core_code_fffffff00801aa90
_n51_wifi_core_code_fffffff00801aa90:
// 0xfffffff00801aa90: add x9, x9, #0x993
adrp x9, L_n51_command_string_fffffff00725b993@PAGE
add x9, x9, L_n51_command_string_fffffff00725b993@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aa94
_n51_wifi_core_code_fffffff00801aa94:
// 0xfffffff00801aa94: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00801aa98
_n51_wifi_core_code_fffffff00801aa98:
// 0xfffffff00801aa98: adrp x1, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff00801aa9c
_n51_wifi_core_code_fffffff00801aa9c:
// 0xfffffff00801aa9c: add x1, x1, #0xc56
adrp x1, L_n51_command_string_fffffff00725ac56@PAGE
add x1, x1, L_n51_command_string_fffffff00725ac56@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aaa0
_n51_wifi_core_code_fffffff00801aaa0:
// 0xfffffff00801aaa0: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00801aaa4
_n51_wifi_core_code_fffffff00801aaa4:
// 0xfffffff00801aaa4: cbnz x21, #0xfffffff00801a8f4
cbnz x21, _n51_wifi_core_code_fffffff00801a8f4
.globl _n51_wifi_core_code_fffffff00801aaa8
_n51_wifi_core_code_fffffff00801aaa8:
// 0xfffffff00801aaa8: mov w23, #0x2c2
mov w23, #0x2c2
.globl _n51_wifi_core_code_fffffff00801aaac
_n51_wifi_core_code_fffffff00801aaac:
// 0xfffffff00801aaac: movk w23, #0xe000, lsl #16
movk w23, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00801aab0
_n51_wifi_core_code_fffffff00801aab0:
// 0xfffffff00801aab0: b #0xfffffff00801aa1c
b _n51_wifi_core_code_fffffff00801aa1c
.globl _n51_wifi_core_code_fffffff00801aab4
_n51_wifi_core_code_fffffff00801aab4:
// 0xfffffff00801aab4: stp x20, x8, [sp, #0x10]
stp x20, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801aab8
_n51_wifi_core_code_fffffff00801aab8:
// 0xfffffff00801aab8: mov w8, #0x15b
mov w8, #0x15b
.globl _n51_wifi_core_code_fffffff00801aabc
_n51_wifi_core_code_fffffff00801aabc:
// 0xfffffff00801aabc: adrp x9, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff00801aac0
_n51_wifi_core_code_fffffff00801aac0:
// 0xfffffff00801aac0: add x9, x9, #0x78e
adrp x9, L_n51_command_string_fffffff00725a78e@PAGE
add x9, x9, L_n51_command_string_fffffff00725a78e@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aac4
_n51_wifi_core_code_fffffff00801aac4:
// 0xfffffff00801aac4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00801aac8
_n51_wifi_core_code_fffffff00801aac8:
// 0xfffffff00801aac8: adrp x1, #0xfffffff007259000
nop
.globl _n51_wifi_core_code_fffffff00801aacc
_n51_wifi_core_code_fffffff00801aacc:
// 0xfffffff00801aacc: add x1, x1, #0xb46
adrp x1, L_n51_command_string_fffffff007259b46@PAGE
add x1, x1, L_n51_command_string_fffffff007259b46@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aad0
_n51_wifi_core_code_fffffff00801aad0:
// 0xfffffff00801aad0: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00801aad4
_n51_wifi_core_code_fffffff00801aad4:
// 0xfffffff00801aad4: b #0xfffffff00801a950
b _n51_wifi_core_code_fffffff00801a950
.globl _n51_wifi_core_code_fffffff00801aad8
_n51_wifi_core_code_fffffff00801aad8:
// 0xfffffff00801aad8: stp x20, x8, [sp, #0x10]
stp x20, x8, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801aadc
_n51_wifi_core_code_fffffff00801aadc:
// 0xfffffff00801aadc: mov w8, #0x146
mov w8, #0x146
.globl _n51_wifi_core_code_fffffff00801aae0
_n51_wifi_core_code_fffffff00801aae0:
// 0xfffffff00801aae0: adrp x9, #0xfffffff007259000
nop
.globl _n51_wifi_core_code_fffffff00801aae4
_n51_wifi_core_code_fffffff00801aae4:
// 0xfffffff00801aae4: add x9, x9, #0xb80
adrp x9, L_n51_command_string_fffffff007259b80@PAGE
add x9, x9, L_n51_command_string_fffffff007259b80@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aae8
_n51_wifi_core_code_fffffff00801aae8:
// 0xfffffff00801aae8: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00801aaec
_n51_wifi_core_code_fffffff00801aaec:
// 0xfffffff00801aaec: adrp x1, #0xfffffff007259000
nop
.globl _n51_wifi_core_code_fffffff00801aaf0
_n51_wifi_core_code_fffffff00801aaf0:
// 0xfffffff00801aaf0: add x1, x1, #0xb46
adrp x1, L_n51_command_string_fffffff007259b46@PAGE
add x1, x1, L_n51_command_string_fffffff007259b46@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aaf4
_n51_wifi_core_code_fffffff00801aaf4:
// 0xfffffff00801aaf4: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00801aaf8
_n51_wifi_core_code_fffffff00801aaf8:
// 0xfffffff00801aaf8: b #0xfffffff00801a9e0
b _n51_wifi_core_code_fffffff00801a9e0
.globl _n51_wifi_core_code_fffffff00801aafc
_n51_wifi_core_code_fffffff00801aafc:
// 0xfffffff00801aafc: sub sp, sp, #0x80
sub sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff00801ab00
_n51_wifi_core_code_fffffff00801ab00:
// 0xfffffff00801ab00: stp x24, x23, [sp, #0x40]
stp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00801ab04
_n51_wifi_core_code_fffffff00801ab04:
// 0xfffffff00801ab04: stp x22, x21, [sp, #0x50]
stp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00801ab08
_n51_wifi_core_code_fffffff00801ab08:
// 0xfffffff00801ab08: stp x20, x19, [sp, #0x60]
stp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00801ab0c
_n51_wifi_core_code_fffffff00801ab0c:
// 0xfffffff00801ab0c: stp x29, x30, [sp, #0x70]
stp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00801ab10
_n51_wifi_core_code_fffffff00801ab10:
// 0xfffffff00801ab10: add x29, sp, #0x70
add x29, sp, #0x70
.globl _n51_wifi_core_code_fffffff00801ab14
_n51_wifi_core_code_fffffff00801ab14:
// 0xfffffff00801ab14: mov x19, x4
mov x19, x4
.globl _n51_wifi_core_code_fffffff00801ab18
_n51_wifi_core_code_fffffff00801ab18:
// 0xfffffff00801ab18: mov x20, x3
mov x20, x3
.globl _n51_wifi_core_code_fffffff00801ab1c
_n51_wifi_core_code_fffffff00801ab1c:
// 0xfffffff00801ab1c: mov x22, x2
mov x22, x2
.globl _n51_wifi_core_code_fffffff00801ab20
_n51_wifi_core_code_fffffff00801ab20:
// 0xfffffff00801ab20: mov x23, x1
mov x23, x1
.globl _n51_wifi_core_code_fffffff00801ab24
_n51_wifi_core_code_fffffff00801ab24:
// 0xfffffff00801ab24: mov x21, x0
mov x21, x0
.globl _n51_wifi_core_code_fffffff00801ab28
_n51_wifi_core_code_fffffff00801ab28:
// 0xfffffff00801ab28: cmp w1, #4
cmp w1, #4
.globl _n51_wifi_core_code_fffffff00801ab2c
_n51_wifi_core_code_fffffff00801ab2c:
// 0xfffffff00801ab2c: b.lo #0xfffffff00801ab44
b.lo _n51_wifi_core_code_fffffff00801ab44
.globl _n51_wifi_core_code_fffffff00801ab30
_n51_wifi_core_code_fffffff00801ab30:
// 0xfffffff00801ab30: ldr x0, [x21, #0xe0]
ldr x0, [x21, #0xe0]
.globl _n51_wifi_core_code_fffffff00801ab34
_n51_wifi_core_code_fffffff00801ab34:
// 0xfffffff00801ab34: ldr x8, [x0, #0x138]
ldr x8, [x0, #0x138]
.globl _n51_wifi_core_code_fffffff00801ab38
_n51_wifi_core_code_fffffff00801ab38:
// 0xfffffff00801ab38: ldr w8, [x8, #8]
ldr w8, [x8, #8]
.globl _n51_wifi_core_code_fffffff00801ab3c
_n51_wifi_core_code_fffffff00801ab3c:
// 0xfffffff00801ab3c: cmp w8, #1
cmp w8, #1
.globl _n51_wifi_core_code_fffffff00801ab40
_n51_wifi_core_code_fffffff00801ab40:
// 0xfffffff00801ab40: b.ge #0xfffffff00801ab94
b.ge _n51_wifi_core_code_fffffff00801ab94
.globl _n51_wifi_core_code_fffffff00801ab44
_n51_wifi_core_code_fffffff00801ab44:
// 0xfffffff00801ab44: cbz x22, #0xfffffff00801abb8
cbz x22, _n51_wifi_core_code_fffffff00801abb8
.globl _n51_wifi_core_code_fffffff00801ab48
_n51_wifi_core_code_fffffff00801ab48:
// 0xfffffff00801ab48: strb w23, [sp, #0x28]
strb w23, [sp, #0x28]
.globl _n51_wifi_core_code_fffffff00801ab4c
_n51_wifi_core_code_fffffff00801ab4c:
// 0xfffffff00801ab4c: mov w8, #0x107
mov w8, #0x107
.globl _n51_wifi_core_code_fffffff00801ab50
_n51_wifi_core_code_fffffff00801ab50:
// 0xfffffff00801ab50: str w8, [sp, #0x2c]
str w8, [sp, #0x2c]
.globl _n51_wifi_core_code_fffffff00801ab54
_n51_wifi_core_code_fffffff00801ab54:
// 0xfffffff00801ab54: str x22, [sp, #0x30]
str x22, [sp, #0x30]
.globl _n51_wifi_core_code_fffffff00801ab58
_n51_wifi_core_code_fffffff00801ab58:
// 0xfffffff00801ab58: mov w8, #6
mov w8, #6
.globl _n51_wifi_core_code_fffffff00801ab5c
_n51_wifi_core_code_fffffff00801ab5c:
// 0xfffffff00801ab5c: str w8, [sp, #0x38]
str w8, [sp, #0x38]
.globl _n51_wifi_core_code_fffffff00801ab60
_n51_wifi_core_code_fffffff00801ab60:
// 0xfffffff00801ab60: add x8, x19, #0xa
add x8, x19, #0xa
.globl _n51_wifi_core_code_fffffff00801ab64
_n51_wifi_core_code_fffffff00801ab64:
// 0xfffffff00801ab64: adrp x9, #0xfffffff007043000
nop
.globl _n51_wifi_core_code_fffffff00801ab68
_n51_wifi_core_code_fffffff00801ab68:
// 0xfffffff00801ab68: add x9, x9, #0x990
adrp x9, L_n51_command_zero_length@PAGE
add x9, x9, L_n51_command_zero_length@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801ab6c
_n51_wifi_core_code_fffffff00801ab6c:
// 0xfffffff00801ab6c: cmp x19, #0
cmp x19, #0
.globl _n51_wifi_core_code_fffffff00801ab70
_n51_wifi_core_code_fffffff00801ab70:
// 0xfffffff00801ab70: csel x4, x9, x8, eq
csel x4, x9, x8, eq
.globl _n51_wifi_core_code_fffffff00801ab74
_n51_wifi_core_code_fffffff00801ab74:
// 0xfffffff00801ab74: add x5, x21, #0x100
add x5, x21, #0x100
.globl _n51_wifi_core_code_fffffff00801ab78
_n51_wifi_core_code_fffffff00801ab78:
// 0xfffffff00801ab78: add x1, sp, #0x28
add x1, sp, #0x28
.globl _n51_wifi_core_code_fffffff00801ab7c
_n51_wifi_core_code_fffffff00801ab7c:
// 0xfffffff00801ab7c: mov w6, #0
mov w6, #0
.globl _n51_wifi_core_code_fffffff00801ab80
_n51_wifi_core_code_fffffff00801ab80:
// 0xfffffff00801ab80: mov x0, x21
mov x0, x21
.globl _n51_wifi_core_code_fffffff00801ab84
_n51_wifi_core_code_fffffff00801ab84:
// 0xfffffff00801ab84: mov x2, x20
mov x2, x20
.globl _n51_wifi_core_code_fffffff00801ab88
_n51_wifi_core_code_fffffff00801ab88:
// 0xfffffff00801ab88: mov x3, x19
mov x3, x19
.globl _n51_wifi_core_code_fffffff00801ab8c
_n51_wifi_core_code_fffffff00801ab8c:
// 0xfffffff00801ab8c: bl #0xfffffff008073c70
bl _n51_wifi_core_code_fffffff008073c70
.globl _n51_wifi_core_code_fffffff00801ab90
_n51_wifi_core_code_fffffff00801ab90:
// 0xfffffff00801ab90: b #0xfffffff00801abc0
b _n51_wifi_core_code_fffffff00801abc0
.globl _n51_wifi_core_code_fffffff00801ab94
_n51_wifi_core_code_fffffff00801ab94:
// 0xfffffff00801ab94: stp x22, x23, [sp, #0x10]
stp x22, x23, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff00801ab98
_n51_wifi_core_code_fffffff00801ab98:
// 0xfffffff00801ab98: mov w8, #0x171
mov w8, #0x171
.globl _n51_wifi_core_code_fffffff00801ab9c
_n51_wifi_core_code_fffffff00801ab9c:
// 0xfffffff00801ab9c: adrp x9, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff00801aba0
_n51_wifi_core_code_fffffff00801aba0:
// 0xfffffff00801aba0: add x9, x9, #0xc92
adrp x9, L_n51_command_string_fffffff00725ac92@PAGE
add x9, x9, L_n51_command_string_fffffff00725ac92@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801aba4
_n51_wifi_core_code_fffffff00801aba4:
// 0xfffffff00801aba4: stp x9, x8, [sp]
stp x9, x8, [sp]
.globl _n51_wifi_core_code_fffffff00801aba8
_n51_wifi_core_code_fffffff00801aba8:
// 0xfffffff00801aba8: adrp x1, #0xfffffff00725a000
nop
.globl _n51_wifi_core_code_fffffff00801abac
_n51_wifi_core_code_fffffff00801abac:
// 0xfffffff00801abac: add x1, x1, #0xc56
adrp x1, L_n51_command_string_fffffff00725ac56@PAGE
add x1, x1, L_n51_command_string_fffffff00725ac56@PAGEOFF
.globl _n51_wifi_core_code_fffffff00801abb0
_n51_wifi_core_code_fffffff00801abb0:
// 0xfffffff00801abb0: bl #0xfffffff007f69998
bl _n51_wifi_user_native_fffffff005f568b8
.globl _n51_wifi_core_code_fffffff00801abb4
_n51_wifi_core_code_fffffff00801abb4:
// 0xfffffff00801abb4: cbnz x22, #0xfffffff00801ab48
cbnz x22, _n51_wifi_core_code_fffffff00801ab48
.globl _n51_wifi_core_code_fffffff00801abb8
_n51_wifi_core_code_fffffff00801abb8:
// 0xfffffff00801abb8: mov w0, #0x2c2
mov w0, #0x2c2
.globl _n51_wifi_core_code_fffffff00801abbc
_n51_wifi_core_code_fffffff00801abbc:
// 0xfffffff00801abbc: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff00801abc0
_n51_wifi_core_code_fffffff00801abc0:
// 0xfffffff00801abc0: ldp x29, x30, [sp, #0x70]
ldp x29, x30, [sp, #0x70]
.globl _n51_wifi_core_code_fffffff00801abc4
_n51_wifi_core_code_fffffff00801abc4:
// 0xfffffff00801abc4: ldp x20, x19, [sp, #0x60]
ldp x20, x19, [sp, #0x60]
.globl _n51_wifi_core_code_fffffff00801abc8
_n51_wifi_core_code_fffffff00801abc8:
// 0xfffffff00801abc8: ldp x22, x21, [sp, #0x50]
ldp x22, x21, [sp, #0x50]
.globl _n51_wifi_core_code_fffffff00801abcc
_n51_wifi_core_code_fffffff00801abcc:
// 0xfffffff00801abcc: ldp x24, x23, [sp, #0x40]
ldp x24, x23, [sp, #0x40]
.globl _n51_wifi_core_code_fffffff00801abd0
_n51_wifi_core_code_fffffff00801abd0:
// 0xfffffff00801abd0: add sp, sp, #0x80
add sp, sp, #0x80
.globl _n51_wifi_core_code_fffffff00801abd4
_n51_wifi_core_code_fffffff00801abd4:
// 0xfffffff00801abd4: ret 
ret 
.section __DATA_CONST,__const
.p2align 2
L_n51_command_zero_length:
.long 0
.section __TEXT,__cstring,cstring_literals
L_n51_command_string_fffffff007227940:
.byte 71,69,84,0
L_n51_command_string_fffffff007227944:
.byte 83,69,84,0
L_n51_command_string_fffffff00724522e:
.byte 37,115,64,37,100,58,32,82,101,106,101,99,116,105,110,103,32,105,111,99,116,108,32,37,100,44,32,101,114,114,111,114,32,48,120,37,120,40,37,115,41,32,40,115,116,97,116,101,32,48,120,37,108,120,41,10,0
L_n51_command_string_fffffff0072456c8:
.byte 37,115,64,37,100,58,119,108,58,32,101,114,114,111,114,32,37,120,32,119,108,32,99,111,109,109,97,110,100,32,37,100,32,114,101,113,117,105,114,101,115,32,97,114,103,117,109,101,110,116,10,0
L_n51_command_string_fffffff0072456fc:
.byte 119,108,99,95,105,111,99,116,108,0
L_n51_command_string_fffffff007245706:
.byte 37,115,64,37,100,58,119,108,58,32,73,79,86,65,82,32,37,115,32,99,111,109,109,97,110,100,32,34,37,115,34,32,40,37,108,117,44,32,37,108,117,41,10,0
L_n51_command_string_fffffff007259b46:
.byte 37,115,64,37,100,58,32,69,82,82,79,82,58,32,86,105,114,116,117,97,108,32,73,79,67,116,108,32,37,100,32,111,110,32,105,110,118,97,108,105,100,32,105,110,116,101,114,102,97,99,101,32,37,100,32,33,10,0
L_n51_command_string_fffffff007259b80:
.byte 114,117,110,86,105,114,116,117,97,108,73,79,67,116,108,83,101,116,0
L_n51_command_string_fffffff00725a78e:
.byte 114,117,110,86,105,114,116,117,97,108,73,79,67,116,108,71,101,116,0
L_n51_command_string_fffffff00725ac56:
.byte 37,115,64,37,100,58,32,69,82,82,79,82,58,32,86,105,114,116,117,97,108,32,73,79,86,97,114,32,34,37,115,34,32,111,110,32,105,110,118,97,108,105,100,32,105,110,116,101,114,102,97,99,101,32,37,100,32,33,10,0
L_n51_command_string_fffffff00725ac92:
.byte 114,117,110,86,105,114,116,117,97,108,73,79,86,97,114,83,101,116,0
L_n51_command_string_fffffff00725b993:
.byte 114,117,110,86,105,114,116,117,97,108,73,79,86,97,114,71,101,116,0
