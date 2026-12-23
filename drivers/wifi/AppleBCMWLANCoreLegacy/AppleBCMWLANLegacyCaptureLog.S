// Original author: Apple Inc.
// Recovered Legacy formatter. Preserve filters,byte stream ID,retry,
// failure counters and ownership. No added NULL or level checks.
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_capture_log12
_n51_wifi_capture_log12:
.globl _n51_wifi_capture_log_code_fffffff007f696c0
_n51_wifi_capture_log_code_fffffff007f696c0:
L_n51_capture_log_fffffff007f696c0:
.long 0xd10183ff // sub sp, sp, #0x60
.globl _n51_wifi_capture_log_code_fffffff007f696c4
_n51_wifi_capture_log_code_fffffff007f696c4:
L_n51_capture_log_fffffff007f696c4:
.long 0xa9025ff8 // stp x24, x23, [sp, #0x20]
.globl _n51_wifi_capture_log_code_fffffff007f696c8
_n51_wifi_capture_log_code_fffffff007f696c8:
L_n51_capture_log_fffffff007f696c8:
.long 0xa90357f6 // stp x22, x21, [sp, #0x30]
.globl _n51_wifi_capture_log_code_fffffff007f696cc
_n51_wifi_capture_log_code_fffffff007f696cc:
L_n51_capture_log_fffffff007f696cc:
.long 0xa9044ff4 // stp x20, x19, [sp, #0x40]
.globl _n51_wifi_capture_log_code_fffffff007f696d0
_n51_wifi_capture_log_code_fffffff007f696d0:
L_n51_capture_log_fffffff007f696d0:
.long 0xa9057bfd // stp x29, x30, [sp, #0x50]
.globl _n51_wifi_capture_log_code_fffffff007f696d4
_n51_wifi_capture_log_code_fffffff007f696d4:
L_n51_capture_log_fffffff007f696d4:
.long 0x910143fd // add x29, sp, #0x50
.globl _n51_wifi_capture_log_code_fffffff007f696d8
_n51_wifi_capture_log_code_fffffff007f696d8:
L_n51_capture_log_fffffff007f696d8:
.long 0xaa0303f6 // mov x22, x3
.globl _n51_wifi_capture_log_code_fffffff007f696dc
_n51_wifi_capture_log_code_fffffff007f696dc:
L_n51_capture_log_fffffff007f696dc:
.long 0xaa0203f7 // mov x23, x2
.globl _n51_wifi_capture_log_code_fffffff007f696e0
_n51_wifi_capture_log_code_fffffff007f696e0:
L_n51_capture_log_fffffff007f696e0:
.long 0xaa0103f4 // mov x20, x1
.globl _n51_wifi_capture_log_code_fffffff007f696e4
_n51_wifi_capture_log_code_fffffff007f696e4:
L_n51_capture_log_fffffff007f696e4:
.long 0xaa0003f3 // mov x19, x0
.globl _n51_wifi_capture_log_code_fffffff007f696e8
_n51_wifi_capture_log_code_fffffff007f696e8:
L_n51_capture_log_fffffff007f696e8:
.long 0xf9000fe4 // str x4, [sp, #0x18]
.globl _n51_wifi_capture_log_code_fffffff007f696ec
_n51_wifi_capture_log_code_fffffff007f696ec:
L_n51_capture_log_fffffff007f696ec:
.long 0xf9409c08 // ldr x8, [x0, #0x138]
.globl _n51_wifi_capture_log_code_fffffff007f696f0
_n51_wifi_capture_log_code_fffffff007f696f0:
L_n51_capture_log_fffffff007f696f0:
.long 0xb9400109 // ldr w9, [x8]
.globl _n51_wifi_capture_log_code_fffffff007f696f4
_n51_wifi_capture_log_code_fffffff007f696f4:
L_n51_capture_log_fffffff007f696f4:
.long 0x6b01013f // cmp w9, w1
.globl _n51_wifi_capture_log_code_fffffff007f696f8
_n51_wifi_capture_log_code_fffffff007f696f8:
L_n51_capture_log_fffffff007f696f8:
b.ge L_n51_capture_log_fffffff007f69704
.globl _n51_wifi_capture_log_code_fffffff007f696fc
_n51_wifi_capture_log_code_fffffff007f696fc:
L_n51_capture_log_fffffff007f696fc:
.long 0x52800015 // mov w21, #0
.globl _n51_wifi_capture_log_code_fffffff007f69700
_n51_wifi_capture_log_code_fffffff007f69700:
L_n51_capture_log_fffffff007f69700:
b L_n51_capture_log_fffffff007f6971c
.globl _n51_wifi_capture_log_code_fffffff007f69704
_n51_wifi_capture_log_code_fffffff007f69704:
L_n51_capture_log_fffffff007f69704:
.long 0xf940090a // ldr x10, [x8, #0x10]
.globl _n51_wifi_capture_log_code_fffffff007f69708
_n51_wifi_capture_log_code_fffffff007f69708:
L_n51_capture_log_fffffff007f69708:
.long 0xea17015f // tst x10, x23
.globl _n51_wifi_capture_log_code_fffffff007f6970c
_n51_wifi_capture_log_code_fffffff007f6970c:
L_n51_capture_log_fffffff007f6970c:
.long 0x1a9f07ea // cset w10, ne
.globl _n51_wifi_capture_log_code_fffffff007f69710
_n51_wifi_capture_log_code_fffffff007f69710:
L_n51_capture_log_fffffff007f69710:
.long 0xb10006ff // cmn x23, #1
.globl _n51_wifi_capture_log_code_fffffff007f69714
_n51_wifi_capture_log_code_fffffff007f69714:
L_n51_capture_log_fffffff007f69714:
.long 0x1a9f17eb // cset w11, eq
.globl _n51_wifi_capture_log_code_fffffff007f69718
_n51_wifi_capture_log_code_fffffff007f69718:
L_n51_capture_log_fffffff007f69718:
.long 0x2a0a0175 // orr w21, w11, w10
.globl _n51_wifi_capture_log_code_fffffff007f6971c
_n51_wifi_capture_log_code_fffffff007f6971c:
L_n51_capture_log_fffffff007f6971c:
.long 0xb940050a // ldr w10, [x8, #4]
.globl _n51_wifi_capture_log_code_fffffff007f69720
_n51_wifi_capture_log_code_fffffff007f69720:
L_n51_capture_log_fffffff007f69720:
.long 0x6b14015f // cmp w10, w20
.globl _n51_wifi_capture_log_code_fffffff007f69724
_n51_wifi_capture_log_code_fffffff007f69724:
L_n51_capture_log_fffffff007f69724:
b.lt L_n51_capture_log_fffffff007f69740
.globl _n51_wifi_capture_log_code_fffffff007f69728
_n51_wifi_capture_log_code_fffffff007f69728:
L_n51_capture_log_fffffff007f69728:
.long 0x320003f8 // mov w24, #1
.globl _n51_wifi_capture_log_code_fffffff007f6972c
_n51_wifi_capture_log_code_fffffff007f6972c:
L_n51_capture_log_fffffff007f6972c:
.long 0xb10006ff // cmn x23, #1
.globl _n51_wifi_capture_log_code_fffffff007f69730
_n51_wifi_capture_log_code_fffffff007f69730:
L_n51_capture_log_fffffff007f69730:
b.eq L_n51_capture_log_fffffff007f69778
.globl _n51_wifi_capture_log_code_fffffff007f69734
_n51_wifi_capture_log_code_fffffff007f69734:
L_n51_capture_log_fffffff007f69734:
.long 0xf9400d0a // ldr x10, [x8, #0x18]
.globl _n51_wifi_capture_log_code_fffffff007f69738
_n51_wifi_capture_log_code_fffffff007f69738:
L_n51_capture_log_fffffff007f69738:
.long 0x8a17014a // and x10, x10, x23
.globl _n51_wifi_capture_log_code_fffffff007f6973c
_n51_wifi_capture_log_code_fffffff007f6973c:
L_n51_capture_log_fffffff007f6973c:
cbnz x10, L_n51_capture_log_fffffff007f69778
.globl _n51_wifi_capture_log_code_fffffff007f69740
_n51_wifi_capture_log_code_fffffff007f69740:
L_n51_capture_log_fffffff007f69740:
.long 0x6b14013f // cmp w9, w20
.globl _n51_wifi_capture_log_code_fffffff007f69744
_n51_wifi_capture_log_code_fffffff007f69744:
L_n51_capture_log_fffffff007f69744:
b.lt L_n51_capture_log_fffffff007f69754
.globl _n51_wifi_capture_log_code_fffffff007f69748
_n51_wifi_capture_log_code_fffffff007f69748:
L_n51_capture_log_fffffff007f69748:
.long 0xf9400908 // ldr x8, [x8, #0x10]
.globl _n51_wifi_capture_log_code_fffffff007f6974c
_n51_wifi_capture_log_code_fffffff007f6974c:
L_n51_capture_log_fffffff007f6974c:
.long 0xea17011f // tst x8, x23
.globl _n51_wifi_capture_log_code_fffffff007f69750
_n51_wifi_capture_log_code_fffffff007f69750:
L_n51_capture_log_fffffff007f69750:
b.ne L_n51_capture_log_fffffff007f69774
.globl _n51_wifi_capture_log_code_fffffff007f69754
_n51_wifi_capture_log_code_fffffff007f69754:
L_n51_capture_log_fffffff007f69754:
.long 0xf9404660 // ldr x0, [x19, #0x88]
.globl _n51_wifi_capture_log_code_fffffff007f69758
_n51_wifi_capture_log_code_fffffff007f69758:
L_n51_capture_log_fffffff007f69758:
.long 0xd2886408 // mov x8, #0x4320
.globl _n51_wifi_capture_log_code_fffffff007f6975c
_n51_wifi_capture_log_code_fffffff007f6975c:
L_n51_capture_log_fffffff007f6975c:
.long 0xf2a98888 // movk x8, #0x4c44, lsl #16
.globl _n51_wifi_capture_log_code_fffffff007f69760
_n51_wifi_capture_log_code_fffffff007f69760:
L_n51_capture_log_fffffff007f69760:
.long 0xf2ca6408 // movk x8, #0x5320, lsl #32
.globl _n51_wifi_capture_log_code_fffffff007f69764
_n51_wifi_capture_log_code_fffffff007f69764:
L_n51_capture_log_fffffff007f69764:
.long 0xf2e86868 // movk x8, #0x4343, lsl #48
.globl _n51_wifi_capture_log_code_fffffff007f69768
_n51_wifi_capture_log_code_fffffff007f69768:
L_n51_capture_log_fffffff007f69768:
.long 0x91008d01 // add x1, x8, #0x23
.globl _n51_wifi_capture_log_code_fffffff007f6976c
_n51_wifi_capture_log_code_fffffff007f6976c:
L_n51_capture_log_fffffff007f6976c:
.long 0x320003e2 // mov w2, #1
.globl _n51_wifi_capture_log_code_fffffff007f69770
_n51_wifi_capture_log_code_fffffff007f69770:
L_n51_capture_log_fffffff007f69770:
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_log_code_fffffff007f69774
_n51_wifi_capture_log_code_fffffff007f69774:
L_n51_capture_log_fffffff007f69774:
.long 0x52800018 // mov w24, #0
.globl _n51_wifi_capture_log_code_fffffff007f69778
_n51_wifi_capture_log_code_fffffff007f69778:
L_n51_capture_log_fffffff007f69778:
tbnz w21, #0, L_n51_capture_log_fffffff007f697b8
.globl _n51_wifi_capture_log_code_fffffff007f6977c
_n51_wifi_capture_log_code_fffffff007f6977c:
L_n51_capture_log_fffffff007f6977c:
.long 0xf9409e68 // ldr x8, [x19, #0x138]
.globl _n51_wifi_capture_log_code_fffffff007f69780
_n51_wifi_capture_log_code_fffffff007f69780:
L_n51_capture_log_fffffff007f69780:
.long 0xb9400509 // ldr w9, [x8, #4]
.globl _n51_wifi_capture_log_code_fffffff007f69784
_n51_wifi_capture_log_code_fffffff007f69784:
L_n51_capture_log_fffffff007f69784:
.long 0x6b14013f // cmp w9, w20
.globl _n51_wifi_capture_log_code_fffffff007f69788
_n51_wifi_capture_log_code_fffffff007f69788:
L_n51_capture_log_fffffff007f69788:
b.lt L_n51_capture_log_fffffff007f69798
.globl _n51_wifi_capture_log_code_fffffff007f6978c
_n51_wifi_capture_log_code_fffffff007f6978c:
L_n51_capture_log_fffffff007f6978c:
.long 0xf9400d08 // ldr x8, [x8, #0x18]
.globl _n51_wifi_capture_log_code_fffffff007f69790
_n51_wifi_capture_log_code_fffffff007f69790:
L_n51_capture_log_fffffff007f69790:
.long 0xea17011f // tst x8, x23
.globl _n51_wifi_capture_log_code_fffffff007f69794
_n51_wifi_capture_log_code_fffffff007f69794:
L_n51_capture_log_fffffff007f69794:
b.ne L_n51_capture_log_fffffff007f697b4
.globl _n51_wifi_capture_log_code_fffffff007f69798
_n51_wifi_capture_log_code_fffffff007f69798:
L_n51_capture_log_fffffff007f69798:
.long 0xf9404660 // ldr x0, [x19, #0x88]
.globl _n51_wifi_capture_log_code_fffffff007f6979c
_n51_wifi_capture_log_code_fffffff007f6979c:
L_n51_capture_log_fffffff007f6979c:
.long 0xd2886401 // mov x1, #0x4320
.globl _n51_wifi_capture_log_code_fffffff007f697a0
_n51_wifi_capture_log_code_fffffff007f697a0:
L_n51_capture_log_fffffff007f697a0:
.long 0xf2a98881 // movk x1, #0x4c44, lsl #16
.globl _n51_wifi_capture_log_code_fffffff007f697a4
_n51_wifi_capture_log_code_fffffff007f697a4:
L_n51_capture_log_fffffff007f697a4:
.long 0xf2ca6401 // movk x1, #0x5320, lsl #32
.globl _n51_wifi_capture_log_code_fffffff007f697a8
_n51_wifi_capture_log_code_fffffff007f697a8:
L_n51_capture_log_fffffff007f697a8:
.long 0xf2e86861 // movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_log_code_fffffff007f697ac
_n51_wifi_capture_log_code_fffffff007f697ac:
L_n51_capture_log_fffffff007f697ac:
.long 0x320003e2 // mov w2, #1
.globl _n51_wifi_capture_log_code_fffffff007f697b0
_n51_wifi_capture_log_code_fffffff007f697b0:
L_n51_capture_log_fffffff007f697b0:
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_log_code_fffffff007f697b4
_n51_wifi_capture_log_code_fffffff007f697b4:
L_n51_capture_log_fffffff007f697b4:
cbz w24, L_n51_capture_log_fffffff007f698f0
.globl _n51_wifi_capture_log_code_fffffff007f697b8
_n51_wifi_capture_log_code_fffffff007f697b8:
L_n51_capture_log_fffffff007f697b8:
.long 0xf9409e68 // ldr x8, [x19, #0x138]
.globl _n51_wifi_capture_log_code_fffffff007f697bc
_n51_wifi_capture_log_code_fffffff007f697bc:
L_n51_capture_log_fffffff007f697bc:
.long 0xb9400109 // ldr w9, [x8]
.globl _n51_wifi_capture_log_code_fffffff007f697c0
_n51_wifi_capture_log_code_fffffff007f697c0:
L_n51_capture_log_fffffff007f697c0:
.long 0x6b14013f // cmp w9, w20
.globl _n51_wifi_capture_log_code_fffffff007f697c4
_n51_wifi_capture_log_code_fffffff007f697c4:
L_n51_capture_log_fffffff007f697c4:
b.ge L_n51_capture_log_fffffff007f697d4
.globl _n51_wifi_capture_log_code_fffffff007f697c8
_n51_wifi_capture_log_code_fffffff007f697c8:
L_n51_capture_log_fffffff007f697c8:
.long 0xb9400508 // ldr w8, [x8, #4]
.globl _n51_wifi_capture_log_code_fffffff007f697cc
_n51_wifi_capture_log_code_fffffff007f697cc:
L_n51_capture_log_fffffff007f697cc:
.long 0x6b14011f // cmp w8, w20
.globl _n51_wifi_capture_log_code_fffffff007f697d0
_n51_wifi_capture_log_code_fffffff007f697d0:
L_n51_capture_log_fffffff007f697d0:
b.lt L_n51_capture_log_fffffff007f698f0
.globl _n51_wifi_capture_log_code_fffffff007f697d4
_n51_wifi_capture_log_code_fffffff007f697d4:
L_n51_capture_log_fffffff007f697d4:
.long 0xf90007ff // str xzr, [sp, #8]
.globl _n51_wifi_capture_log_code_fffffff007f697d8
_n51_wifi_capture_log_code_fffffff007f697d8:
L_n51_capture_log_fffffff007f697d8:
.long 0xf9407260 // ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_log_code_fffffff007f697dc
_n51_wifi_capture_log_code_fffffff007f697dc:
L_n51_capture_log_fffffff007f697dc:
.long 0x321503e1 // mov w1, #0x800
.globl _n51_wifi_capture_log_code_fffffff007f697e0
_n51_wifi_capture_log_code_fffffff007f697e0:
L_n51_capture_log_fffffff007f697e0:
.long 0x910023e2 // add x2, sp, #8
.globl _n51_wifi_capture_log_code_fffffff007f697e4
_n51_wifi_capture_log_code_fffffff007f697e4:
L_n51_capture_log_fffffff007f697e4:
.long 0x52800003 // mov w3, #0
.globl _n51_wifi_capture_log_code_fffffff007f697e8
_n51_wifi_capture_log_code_fffffff007f697e8:
L_n51_capture_log_fffffff007f697e8:
bl _n51_wifi_capture_native_fffffff005f535d0
.globl _n51_wifi_capture_log_code_fffffff007f697ec
_n51_wifi_capture_log_code_fffffff007f697ec:
L_n51_capture_log_fffffff007f697ec:
cbz x0, L_n51_capture_log_fffffff007f69908
.globl _n51_wifi_capture_log_code_fffffff007f697f0
_n51_wifi_capture_log_code_fffffff007f697f0:
L_n51_capture_log_fffffff007f697f0:
.long 0xaa0003f7 // mov x23, x0
.globl _n51_wifi_capture_log_code_fffffff007f697f4
_n51_wifi_capture_log_code_fffffff007f697f4:
L_n51_capture_log_fffffff007f697f4:
.long 0xf9400fe3 // ldr x3, [sp, #0x18]
.globl _n51_wifi_capture_log_code_fffffff007f697f8
_n51_wifi_capture_log_code_fffffff007f697f8:
L_n51_capture_log_fffffff007f697f8:
.long 0xf9000be3 // str x3, [sp, #0x10]
.globl _n51_wifi_capture_log_code_fffffff007f697fc
_n51_wifi_capture_log_code_fffffff007f697fc:
L_n51_capture_log_fffffff007f697fc:
.long 0xf94007e1 // ldr x1, [sp, #8]
.globl _n51_wifi_capture_log_code_fffffff007f69800
_n51_wifi_capture_log_code_fffffff007f69800:
L_n51_capture_log_fffffff007f69800:
.long 0xaa1603e2 // mov x2, x22
.globl _n51_wifi_capture_log_code_fffffff007f69804
_n51_wifi_capture_log_code_fffffff007f69804:
L_n51_capture_log_fffffff007f69804:
bl _vsnprintf
.globl _n51_wifi_capture_log_code_fffffff007f69808
_n51_wifi_capture_log_code_fffffff007f69808:
L_n51_capture_log_fffffff007f69808:
tbnz w0, #0x1f, L_n51_capture_log_fffffff007f69934
.globl _n51_wifi_capture_log_code_fffffff007f6980c
_n51_wifi_capture_log_code_fffffff007f6980c:
L_n51_capture_log_fffffff007f6980c:
.long 0xf94007e8 // ldr x8, [sp, #8]
.globl _n51_wifi_capture_log_code_fffffff007f69810
_n51_wifi_capture_log_code_fffffff007f69810:
L_n51_capture_log_fffffff007f69810:
.long 0xeb20c11f // cmp x8, w0, sxtw
.globl _n51_wifi_capture_log_code_fffffff007f69814
_n51_wifi_capture_log_code_fffffff007f69814:
L_n51_capture_log_fffffff007f69814:
b.hi L_n51_capture_log_fffffff007f69850
.globl _n51_wifi_capture_log_code_fffffff007f69818
_n51_wifi_capture_log_code_fffffff007f69818:
L_n51_capture_log_fffffff007f69818:
.long 0x11000408 // add w8, w0, #1
.globl _n51_wifi_capture_log_code_fffffff007f6981c
_n51_wifi_capture_log_code_fffffff007f6981c:
L_n51_capture_log_fffffff007f6981c:
.long 0xf9407260 // ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_log_code_fffffff007f69820
_n51_wifi_capture_log_code_fffffff007f69820:
L_n51_capture_log_fffffff007f69820:
.long 0x93407d02 // sxtw x2, w8
.globl _n51_wifi_capture_log_code_fffffff007f69824
_n51_wifi_capture_log_code_fffffff007f69824:
L_n51_capture_log_fffffff007f69824:
.long 0x910023e3 // add x3, sp, #8
.globl _n51_wifi_capture_log_code_fffffff007f69828
_n51_wifi_capture_log_code_fffffff007f69828:
L_n51_capture_log_fffffff007f69828:
.long 0xaa1703e1 // mov x1, x23
.globl _n51_wifi_capture_log_code_fffffff007f6982c
_n51_wifi_capture_log_code_fffffff007f6982c:
L_n51_capture_log_fffffff007f6982c:
bl _n51_wifi_capture_native_fffffff005f5378c
.globl _n51_wifi_capture_log_code_fffffff007f69830
_n51_wifi_capture_log_code_fffffff007f69830:
L_n51_capture_log_fffffff007f69830:
cbz x0, L_n51_capture_log_fffffff007f69908
.globl _n51_wifi_capture_log_code_fffffff007f69834
_n51_wifi_capture_log_code_fffffff007f69834:
L_n51_capture_log_fffffff007f69834:
.long 0xaa0003f7 // mov x23, x0
.globl _n51_wifi_capture_log_code_fffffff007f69838
_n51_wifi_capture_log_code_fffffff007f69838:
L_n51_capture_log_fffffff007f69838:
.long 0xf9400fe3 // ldr x3, [sp, #0x18]
.globl _n51_wifi_capture_log_code_fffffff007f6983c
_n51_wifi_capture_log_code_fffffff007f6983c:
L_n51_capture_log_fffffff007f6983c:
.long 0xf9000be3 // str x3, [sp, #0x10]
.globl _n51_wifi_capture_log_code_fffffff007f69840
_n51_wifi_capture_log_code_fffffff007f69840:
L_n51_capture_log_fffffff007f69840:
.long 0xf94007e1 // ldr x1, [sp, #8]
.globl _n51_wifi_capture_log_code_fffffff007f69844
_n51_wifi_capture_log_code_fffffff007f69844:
L_n51_capture_log_fffffff007f69844:
.long 0xaa1603e2 // mov x2, x22
.globl _n51_wifi_capture_log_code_fffffff007f69848
_n51_wifi_capture_log_code_fffffff007f69848:
L_n51_capture_log_fffffff007f69848:
bl _vsnprintf
.globl _n51_wifi_capture_log_code_fffffff007f6984c
_n51_wifi_capture_log_code_fffffff007f6984c:
L_n51_capture_log_fffffff007f6984c:
tbnz w0, #0x1f, L_n51_capture_log_fffffff007f69934
.globl _n51_wifi_capture_log_code_fffffff007f69850
_n51_wifi_capture_log_code_fffffff007f69850:
L_n51_capture_log_fffffff007f69850:
.long 0x93407c04 // sxtw x4, w0
.globl _n51_wifi_capture_log_code_fffffff007f69854
_n51_wifi_capture_log_code_fffffff007f69854:
L_n51_capture_log_fffffff007f69854:
.long 0xf9407260 // ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_log_code_fffffff007f69858
_n51_wifi_capture_log_code_fffffff007f69858:
L_n51_capture_log_fffffff007f69858:
.long 0x39424261 // ldrb w1, [x19, #0x90]
.globl _n51_wifi_capture_log_code_fffffff007f6985c
_n51_wifi_capture_log_code_fffffff007f6985c:
L_n51_capture_log_fffffff007f6985c:
.long 0xf9400008 // ldr x8, [x0]
.globl _n51_wifi_capture_log_code_fffffff007f69860
_n51_wifi_capture_log_code_fffffff007f69860:
L_n51_capture_log_fffffff007f69860:
ldr x8, [x8, #1448]
.globl _n51_wifi_capture_log_code_fffffff007f69864
_n51_wifi_capture_log_code_fffffff007f69864:
L_n51_capture_log_fffffff007f69864:
.long 0xaa1403e2 // mov x2, x20
.globl _n51_wifi_capture_log_code_fffffff007f69868
_n51_wifi_capture_log_code_fffffff007f69868:
L_n51_capture_log_fffffff007f69868:
.long 0xaa1503e5 // mov x5, x21
.globl _n51_wifi_capture_log_code_fffffff007f6986c
_n51_wifi_capture_log_code_fffffff007f6986c:
L_n51_capture_log_fffffff007f6986c:
.long 0xaa1803e6 // mov x6, x24
.globl _n51_wifi_capture_log_code_fffffff007f69870
_n51_wifi_capture_log_code_fffffff007f69870:
L_n51_capture_log_fffffff007f69870:
.long 0xaa1703e3 // mov x3, x23
.globl _n51_wifi_capture_log_code_fffffff007f69874
_n51_wifi_capture_log_code_fffffff007f69874:
L_n51_capture_log_fffffff007f69874:
.long 0xd63f0100 // blr x8
.globl _n51_wifi_capture_log_code_fffffff007f69878
_n51_wifi_capture_log_code_fffffff007f69878:
L_n51_capture_log_fffffff007f69878:
.long 0xaa0003f5 // mov x21, x0
.globl _n51_wifi_capture_log_code_fffffff007f6987c
_n51_wifi_capture_log_code_fffffff007f6987c:
L_n51_capture_log_fffffff007f6987c:
.long 0xf9404660 // ldr x0, [x19, #0x88]
.globl _n51_wifi_capture_log_code_fffffff007f69880
_n51_wifi_capture_log_code_fffffff007f69880:
L_n51_capture_log_fffffff007f69880:
.long 0xd2840401 // mov x1, #0x2020
.globl _n51_wifi_capture_log_code_fffffff007f69884
_n51_wifi_capture_log_code_fffffff007f69884:
L_n51_capture_log_fffffff007f69884:
.long 0xf2a98401 // movk x1, #0x4c20, lsl #16
.globl _n51_wifi_capture_log_code_fffffff007f69888
_n51_wifi_capture_log_code_fffffff007f69888:
L_n51_capture_log_fffffff007f69888:
.long 0xf2ca6401 // movk x1, #0x5320, lsl #32
.globl _n51_wifi_capture_log_code_fffffff007f6988c
_n51_wifi_capture_log_code_fffffff007f6988c:
L_n51_capture_log_fffffff007f6988c:
.long 0xf2e86861 // movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_log_code_fffffff007f69890
_n51_wifi_capture_log_code_fffffff007f69890:
L_n51_capture_log_fffffff007f69890:
.long 0x320003e2 // mov w2, #1
.globl _n51_wifi_capture_log_code_fffffff007f69894
_n51_wifi_capture_log_code_fffffff007f69894:
L_n51_capture_log_fffffff007f69894:
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_log_code_fffffff007f69898
_n51_wifi_capture_log_code_fffffff007f69898:
L_n51_capture_log_fffffff007f69898:
.long 0xf9404660 // ldr x0, [x19, #0x88]
.globl _n51_wifi_capture_log_code_fffffff007f6989c
_n51_wifi_capture_log_code_fffffff007f6989c:
L_n51_capture_log_fffffff007f6989c:
adrp x8, L_n51_capture_log_channels@PAGE
.globl _n51_wifi_capture_log_code_fffffff007f698a0
_n51_wifi_capture_log_code_fffffff007f698a0:
L_n51_capture_log_fffffff007f698a0:
add x8, x8, L_n51_capture_log_channels@PAGEOFF
.globl _n51_wifi_capture_log_code_fffffff007f698a4
_n51_wifi_capture_log_code_fffffff007f698a4:
L_n51_capture_log_fffffff007f698a4:
.long 0x8b34d108 // add x8, x8, w20, sxtw #4
.globl _n51_wifi_capture_log_code_fffffff007f698a8
_n51_wifi_capture_log_code_fffffff007f698a8:
L_n51_capture_log_fffffff007f698a8:
.long 0xf9401901 // ldr x1, [x8, #0x30]
.globl _n51_wifi_capture_log_code_fffffff007f698ac
_n51_wifi_capture_log_code_fffffff007f698ac:
L_n51_capture_log_fffffff007f698ac:
.long 0x320003e2 // mov w2, #1
.globl _n51_wifi_capture_log_code_fffffff007f698b0
_n51_wifi_capture_log_code_fffffff007f698b0:
L_n51_capture_log_fffffff007f698b0:
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_log_code_fffffff007f698b4
_n51_wifi_capture_log_code_fffffff007f698b4:
L_n51_capture_log_fffffff007f698b4:
cbz w21, L_n51_capture_log_fffffff007f698e0
.globl _n51_wifi_capture_log_code_fffffff007f698b8
_n51_wifi_capture_log_code_fffffff007f698b8:
L_n51_capture_log_fffffff007f698b8:
.long 0xf9407274 // ldr x20, [x19, #0xe0]
.globl _n51_wifi_capture_log_code_fffffff007f698bc
_n51_wifi_capture_log_code_fffffff007f698bc:
L_n51_capture_log_fffffff007f698bc:
.long 0x91054280 // add x0, x20, #0x150
.globl _n51_wifi_capture_log_code_fffffff007f698c0
_n51_wifi_capture_log_code_fffffff007f698c0:
L_n51_capture_log_fffffff007f698c0:
bl _OSIncrementAtomic
.globl _n51_wifi_capture_log_code_fffffff007f698c4
_n51_wifi_capture_log_code_fffffff007f698c4:
L_n51_capture_log_fffffff007f698c4:
.long 0xf9404680 // ldr x0, [x20, #0x88]
.globl _n51_wifi_capture_log_code_fffffff007f698c8
_n51_wifi_capture_log_code_fffffff007f698c8:
L_n51_capture_log_fffffff007f698c8:
.long 0xd2888841 // mov x1, #0x4442
.globl _n51_wifi_capture_log_code_fffffff007f698cc
_n51_wifi_capture_log_code_fffffff007f698cc:
L_n51_capture_log_fffffff007f698cc:
.long 0xf2a989a1 // movk x1, #0x4c4d, lsl #16
.globl _n51_wifi_capture_log_code_fffffff007f698d0
_n51_wifi_capture_log_code_fffffff007f698d0:
L_n51_capture_log_fffffff007f698d0:
.long 0xf2ca0401 // movk x1, #0x5020, lsl #32
.globl _n51_wifi_capture_log_code_fffffff007f698d4
_n51_wifi_capture_log_code_fffffff007f698d4:
L_n51_capture_log_fffffff007f698d4:
.long 0xf2e86861 // movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_log_code_fffffff007f698d8
_n51_wifi_capture_log_code_fffffff007f698d8:
L_n51_capture_log_fffffff007f698d8:
.long 0x320003e2 // mov w2, #1
.globl _n51_wifi_capture_log_code_fffffff007f698dc
_n51_wifi_capture_log_code_fffffff007f698dc:
L_n51_capture_log_fffffff007f698dc:
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_log_code_fffffff007f698e0
_n51_wifi_capture_log_code_fffffff007f698e0:
L_n51_capture_log_fffffff007f698e0:
.long 0xf9407260 // ldr x0, [x19, #0xe0]
.globl _n51_wifi_capture_log_code_fffffff007f698e4
_n51_wifi_capture_log_code_fffffff007f698e4:
L_n51_capture_log_fffffff007f698e4:
.long 0xaa1503e2 // mov x2, x21
.globl _n51_wifi_capture_log_code_fffffff007f698e8
_n51_wifi_capture_log_code_fffffff007f698e8:
L_n51_capture_log_fffffff007f698e8:
.long 0xaa1703e1 // mov x1, x23
.globl _n51_wifi_capture_log_code_fffffff007f698ec
_n51_wifi_capture_log_code_fffffff007f698ec:
L_n51_capture_log_fffffff007f698ec:
bl _n51_wifi_capture_native_fffffff005f538c0
.globl _n51_wifi_capture_log_code_fffffff007f698f0
_n51_wifi_capture_log_code_fffffff007f698f0:
L_n51_capture_log_fffffff007f698f0:
.long 0xa9457bfd // ldp x29, x30, [sp, #0x50]
.globl _n51_wifi_capture_log_code_fffffff007f698f4
_n51_wifi_capture_log_code_fffffff007f698f4:
L_n51_capture_log_fffffff007f698f4:
.long 0xa9444ff4 // ldp x20, x19, [sp, #0x40]
.globl _n51_wifi_capture_log_code_fffffff007f698f8
_n51_wifi_capture_log_code_fffffff007f698f8:
L_n51_capture_log_fffffff007f698f8:
.long 0xa94357f6 // ldp x22, x21, [sp, #0x30]
.globl _n51_wifi_capture_log_code_fffffff007f698fc
_n51_wifi_capture_log_code_fffffff007f698fc:
L_n51_capture_log_fffffff007f698fc:
.long 0xa9425ff8 // ldp x24, x23, [sp, #0x20]
.globl _n51_wifi_capture_log_code_fffffff007f69900
_n51_wifi_capture_log_code_fffffff007f69900:
L_n51_capture_log_fffffff007f69900:
.long 0x910183ff // add sp, sp, #0x60
.globl _n51_wifi_capture_log_code_fffffff007f69904
_n51_wifi_capture_log_code_fffffff007f69904:
L_n51_capture_log_fffffff007f69904:
.long 0xd65f03c0 // ret 
.globl _n51_wifi_capture_log_code_fffffff007f69908
_n51_wifi_capture_log_code_fffffff007f69908:
L_n51_capture_log_fffffff007f69908:
.long 0xf9407273 // ldr x19, [x19, #0xe0]
.globl _n51_wifi_capture_log_code_fffffff007f6990c
_n51_wifi_capture_log_code_fffffff007f6990c:
L_n51_capture_log_fffffff007f6990c:
.long 0x91054260 // add x0, x19, #0x150
.globl _n51_wifi_capture_log_code_fffffff007f69910
_n51_wifi_capture_log_code_fffffff007f69910:
L_n51_capture_log_fffffff007f69910:
bl _OSIncrementAtomic
.globl _n51_wifi_capture_log_code_fffffff007f69914
_n51_wifi_capture_log_code_fffffff007f69914:
L_n51_capture_log_fffffff007f69914:
.long 0xf9404660 // ldr x0, [x19, #0x88]
.globl _n51_wifi_capture_log_code_fffffff007f69918
_n51_wifi_capture_log_code_fffffff007f69918:
L_n51_capture_log_fffffff007f69918:
.long 0xd2888841 // mov x1, #0x4442
.globl _n51_wifi_capture_log_code_fffffff007f6991c
_n51_wifi_capture_log_code_fffffff007f6991c:
L_n51_capture_log_fffffff007f6991c:
.long 0xf2a989a1 // movk x1, #0x4c4d, lsl #16
.globl _n51_wifi_capture_log_code_fffffff007f69920
_n51_wifi_capture_log_code_fffffff007f69920:
L_n51_capture_log_fffffff007f69920:
.long 0xf2ca0401 // movk x1, #0x5020, lsl #32
.globl _n51_wifi_capture_log_code_fffffff007f69924
_n51_wifi_capture_log_code_fffffff007f69924:
L_n51_capture_log_fffffff007f69924:
.long 0xf2e86861 // movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_log_code_fffffff007f69928
_n51_wifi_capture_log_code_fffffff007f69928:
L_n51_capture_log_fffffff007f69928:
.long 0x320003e2 // mov w2, #1
.globl _n51_wifi_capture_log_code_fffffff007f6992c
_n51_wifi_capture_log_code_fffffff007f6992c:
L_n51_capture_log_fffffff007f6992c:
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_log_code_fffffff007f69930
_n51_wifi_capture_log_code_fffffff007f69930:
L_n51_capture_log_fffffff007f69930:
b L_n51_capture_log_fffffff007f698f0
.globl _n51_wifi_capture_log_code_fffffff007f69934
_n51_wifi_capture_log_code_fffffff007f69934:
L_n51_capture_log_fffffff007f69934:
.long 0xf9407274 // ldr x20, [x19, #0xe0]
.globl _n51_wifi_capture_log_code_fffffff007f69938
_n51_wifi_capture_log_code_fffffff007f69938:
L_n51_capture_log_fffffff007f69938:
.long 0x91054280 // add x0, x20, #0x150
.globl _n51_wifi_capture_log_code_fffffff007f6993c
_n51_wifi_capture_log_code_fffffff007f6993c:
L_n51_capture_log_fffffff007f6993c:
bl _OSIncrementAtomic
.globl _n51_wifi_capture_log_code_fffffff007f69940
_n51_wifi_capture_log_code_fffffff007f69940:
L_n51_capture_log_fffffff007f69940:
.long 0xf9404680 // ldr x0, [x20, #0x88]
.globl _n51_wifi_capture_log_code_fffffff007f69944
_n51_wifi_capture_log_code_fffffff007f69944:
L_n51_capture_log_fffffff007f69944:
.long 0xd2888841 // mov x1, #0x4442
.globl _n51_wifi_capture_log_code_fffffff007f69948
_n51_wifi_capture_log_code_fffffff007f69948:
L_n51_capture_log_fffffff007f69948:
.long 0xf2a989a1 // movk x1, #0x4c4d, lsl #16
.globl _n51_wifi_capture_log_code_fffffff007f6994c
_n51_wifi_capture_log_code_fffffff007f6994c:
L_n51_capture_log_fffffff007f6994c:
.long 0xf2ca0401 // movk x1, #0x5020, lsl #32
.globl _n51_wifi_capture_log_code_fffffff007f69950
_n51_wifi_capture_log_code_fffffff007f69950:
L_n51_capture_log_fffffff007f69950:
.long 0xf2e86861 // movk x1, #0x4343, lsl #48
.globl _n51_wifi_capture_log_code_fffffff007f69954
_n51_wifi_capture_log_code_fffffff007f69954:
L_n51_capture_log_fffffff007f69954:
.long 0x320003e2 // mov w2, #1
.globl _n51_wifi_capture_log_code_fffffff007f69958
_n51_wifi_capture_log_code_fffffff007f69958:
L_n51_capture_log_fffffff007f69958:
bl __ZN16IOSimpleReporter14incrementValueEyx
.globl _n51_wifi_capture_log_code_fffffff007f6995c
_n51_wifi_capture_log_code_fffffff007f6995c:
L_n51_capture_log_fffffff007f6995c:
.long 0x52805795 // mov w21, #0x2bc
.globl _n51_wifi_capture_log_code_fffffff007f69960
_n51_wifi_capture_log_code_fffffff007f69960:
L_n51_capture_log_fffffff007f69960:
.long 0x72bc0015 // movk w21, #0xe000, lsl #16
.globl _n51_wifi_capture_log_code_fffffff007f69964
_n51_wifi_capture_log_code_fffffff007f69964:
L_n51_capture_log_fffffff007f69964:
b L_n51_capture_log_fffffff007f698e0
.section __DATA,__const
.p2align 3
.globl _n51_wifi_capture_log_channels12
_n51_wifi_capture_log_channels12:
L_n51_capture_log_channels:
.quad 0x434353204c202020
.quad L_n51_capture_log_channel_name_0
.quad 0x434353204c444343
.quad L_n51_capture_log_channel_name_1
.quad 0x434353204c444320
.quad L_n51_capture_log_channel_name_2
.quad 0x434353204c4c4520
.quad L_n51_capture_log_channel_name_3
.quad 0x434353204c4c4120
.quad L_n51_capture_log_channel_name_4
.quad 0x434353204c4c4320
.quad L_n51_capture_log_channel_name_5
.quad 0x434353204c4c5720
.quad L_n51_capture_log_channel_name_6
.quad 0x434353204c4c4e20
.quad L_n51_capture_log_channel_name_7
.quad 0x434353204c4c4920
.quad L_n51_capture_log_channel_name_8
.quad 0x434353204c4c4420
.quad L_n51_capture_log_channel_name_9
.quad 0x434353204c4c5320
.quad L_n51_capture_log_channel_name_10
.section __TEXT,__cstring,cstring_literals
L_n51_capture_log_channel_name_0:
.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,0
L_n51_capture_log_channel_name_1:
.byte 32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,32,68,114,111,112,112,101,100,32,67,67,32,70,105,108,116,101,114,115,0
L_n51_capture_log_channel_name_2:
.byte 32,32,32,76,111,103,32,67,97,108,108,115,32,68,114,111,112,112,101,100,32,67,111,110,115,111,108,101,32,70,105,108,116,101,114,115,0
L_n51_capture_log_channel_name_3:
.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,32,91,69,109,101,114,103,101,110,99,121,93,0
L_n51_capture_log_channel_name_4:
.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,32,32,32,32,32,91,65,108,101,114,116,93,0
L_n51_capture_log_channel_name_5:
.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,32,32,32,32,32,32,91,67,114,105,116,93,0
L_n51_capture_log_channel_name_6:
.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,32,32,32,32,32,32,91,87,97,114,110,93,0
L_n51_capture_log_channel_name_7:
.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,32,32,32,32,91,78,111,116,105,99,101,93,0
L_n51_capture_log_channel_name_8:
.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,32,32,32,32,32,32,91,73,110,102,111,93,0
L_n51_capture_log_channel_name_9:
.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,32,32,32,32,32,91,68,101,98,117,103,93,0
L_n51_capture_log_channel_name_10:
.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,111,103,32,67,97,108,108,115,32,32,32,32,32,32,91,83,112,97,109,93,0
.subsections_via_symbols
