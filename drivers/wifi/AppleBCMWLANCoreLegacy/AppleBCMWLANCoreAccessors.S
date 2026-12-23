/* Apple Inc. N51 16H88 Core leaf methods; native Controller prefix grows by32. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff007ff8728
_n51_wifi_core_code_fffffff007ff8728:
// 0xfffffff007ff8728: ldr x0, [x0, #0x448]
ldr x0, [x0, #1128]
.globl _n51_wifi_core_code_fffffff007ff872c
_n51_wifi_core_code_fffffff007ff872c:
// 0xfffffff007ff872c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff8b00
_n51_wifi_core_code_fffffff007ff8b00:
// 0xfffffff007ff8b00: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ff8b04
_n51_wifi_core_code_fffffff007ff8b04:
// 0xfffffff007ff8b04: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ff9770
_n51_wifi_core_code_fffffff007ff9770:
// 0xfffffff007ff9770: mov w0, #6
mov w0, #6
.globl _n51_wifi_core_code_fffffff007ff9774
_n51_wifi_core_code_fffffff007ff9774:
// 0xfffffff007ff9774: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb86c
_n51_wifi_core_code_fffffff007ffb86c:
// 0xfffffff007ffb86c: mov w0, #0x66
mov w0, #0x66
.globl _n51_wifi_core_code_fffffff007ffb870
_n51_wifi_core_code_fffffff007ffb870:
// 0xfffffff007ffb870: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb874
_n51_wifi_core_code_fffffff007ffb874:
// 0xfffffff007ffb874: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ffb878
_n51_wifi_core_code_fffffff007ffb878:
// 0xfffffff007ffb878: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb87c
_n51_wifi_core_code_fffffff007ffb87c:
// 0xfffffff007ffb87c: mov w0, #0x66
mov w0, #0x66
.globl _n51_wifi_core_code_fffffff007ffb880
_n51_wifi_core_code_fffffff007ffb880:
// 0xfffffff007ffb880: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb884
_n51_wifi_core_code_fffffff007ffb884:
// 0xfffffff007ffb884: ldr w8, [x0, #0x1a20]
ldr w8, [x0, #6720]
.globl _n51_wifi_core_code_fffffff007ffb888
_n51_wifi_core_code_fffffff007ffb888:
// 0xfffffff007ffb888: and w0, w8, #1
and w0, w8, #1
.globl _n51_wifi_core_code_fffffff007ffb88c
_n51_wifi_core_code_fffffff007ffb88c:
// 0xfffffff007ffb88c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb8a0
_n51_wifi_core_code_fffffff007ffb8a0:
// 0xfffffff007ffb8a0: mov w0, #0x66
mov w0, #0x66
.globl _n51_wifi_core_code_fffffff007ffb8a4
_n51_wifi_core_code_fffffff007ffb8a4:
// 0xfffffff007ffb8a4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb8a8
_n51_wifi_core_code_fffffff007ffb8a8:
// 0xfffffff007ffb8a8: mov w8, #0x1a25
mov w8, #6725
.globl _n51_wifi_core_code_fffffff007ffb8ac
_n51_wifi_core_code_fffffff007ffb8ac:
// 0xfffffff007ffb8ac: ldrb w8, [x0, x8]
ldrb w8, [x0, x8]
.globl _n51_wifi_core_code_fffffff007ffb8b0
_n51_wifi_core_code_fffffff007ffb8b0:
// 0xfffffff007ffb8b0: ubfx w0, w8, #2, #1
ubfx w0, w8, #2, #1
.globl _n51_wifi_core_code_fffffff007ffb8b4
_n51_wifi_core_code_fffffff007ffb8b4:
// 0xfffffff007ffb8b4: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb8b8
_n51_wifi_core_code_fffffff007ffb8b8:
// 0xfffffff007ffb8b8: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ffb8bc
_n51_wifi_core_code_fffffff007ffb8bc:
// 0xfffffff007ffb8bc: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb92c
_n51_wifi_core_code_fffffff007ffb92c:
// 0xfffffff007ffb92c: ldr x8, [x0, #0xa10]
ldr x8, [x0, #2608]
.globl _n51_wifi_core_code_fffffff007ffb930
_n51_wifi_core_code_fffffff007ffb930:
// 0xfffffff007ffb930: cbz x8, #0xfffffff007ffb958
cbz x8, _n51_wifi_core_code_fffffff007ffb958
.globl _n51_wifi_core_code_fffffff007ffb934
_n51_wifi_core_code_fffffff007ffb934:
// 0xfffffff007ffb934: cbz x1, #0xfffffff007ffb940
cbz x1, _n51_wifi_core_code_fffffff007ffb940
.globl _n51_wifi_core_code_fffffff007ffb938
_n51_wifi_core_code_fffffff007ffb938:
// 0xfffffff007ffb938: ldr x9, [x8, #0xf8]
ldr x9, [x8, #0xf8]
.globl _n51_wifi_core_code_fffffff007ffb93c
_n51_wifi_core_code_fffffff007ffb93c:
// 0xfffffff007ffb93c: str x9, [x1]
str x9, [x1]
.globl _n51_wifi_core_code_fffffff007ffb940
_n51_wifi_core_code_fffffff007ffb940:
// 0xfffffff007ffb940: cbz x2, #0xfffffff007ffb94c
cbz x2, _n51_wifi_core_code_fffffff007ffb94c
.globl _n51_wifi_core_code_fffffff007ffb944
_n51_wifi_core_code_fffffff007ffb944:
// 0xfffffff007ffb944: ldr x9, [x8, #0xf0]
ldr x9, [x8, #0xf0]
.globl _n51_wifi_core_code_fffffff007ffb948
_n51_wifi_core_code_fffffff007ffb948:
// 0xfffffff007ffb948: str x9, [x2]
str x9, [x2]
.globl _n51_wifi_core_code_fffffff007ffb94c
_n51_wifi_core_code_fffffff007ffb94c:
// 0xfffffff007ffb94c: cbz x3, #0xfffffff007ffb958
cbz x3, _n51_wifi_core_code_fffffff007ffb958
.globl _n51_wifi_core_code_fffffff007ffb950
_n51_wifi_core_code_fffffff007ffb950:
// 0xfffffff007ffb950: ldr x8, [x8, #0x108]
ldr x8, [x8, #0x108]
.globl _n51_wifi_core_code_fffffff007ffb954
_n51_wifi_core_code_fffffff007ffb954:
// 0xfffffff007ffb954: str x8, [x3]
str x8, [x3]
.globl _n51_wifi_core_code_fffffff007ffb958
_n51_wifi_core_code_fffffff007ffb958:
// 0xfffffff007ffb958: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffb9f8
_n51_wifi_core_code_fffffff007ffb9f8:
// 0xfffffff007ffb9f8: mov w0, #0x2c7
mov w0, #0x2c7
.globl _n51_wifi_core_code_fffffff007ffb9fc
_n51_wifi_core_code_fffffff007ffb9fc:
// 0xfffffff007ffb9fc: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ffba00
_n51_wifi_core_code_fffffff007ffba00:
// 0xfffffff007ffba00: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffba04
_n51_wifi_core_code_fffffff007ffba04:
// 0xfffffff007ffba04: mov w0, #0x2c7
mov w0, #0x2c7
.globl _n51_wifi_core_code_fffffff007ffba08
_n51_wifi_core_code_fffffff007ffba08:
// 0xfffffff007ffba08: movk w0, #0xe000, lsl #16
movk w0, #0xe000, lsl #16
.globl _n51_wifi_core_code_fffffff007ffba0c
_n51_wifi_core_code_fffffff007ffba0c:
// 0xfffffff007ffba0c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffe524
_n51_wifi_core_code_fffffff007ffe524:
// 0xfffffff007ffe524: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ffe528
_n51_wifi_core_code_fffffff007ffe528:
// 0xfffffff007ffe528: ret 
ret 
.globl _n51_wifi_core_code_fffffff007fff538
_n51_wifi_core_code_fffffff007fff538:
// 0xfffffff007fff538: mov w0, #0x66
mov w0, #0x66
.globl _n51_wifi_core_code_fffffff007fff53c
_n51_wifi_core_code_fffffff007fff53c:
// 0xfffffff007fff53c: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffff2c
_n51_wifi_core_code_fffffff007ffff2c:
// 0xfffffff007ffff2c: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ffff30
_n51_wifi_core_code_fffffff007ffff30:
// 0xfffffff007ffff30: ret 
ret 
.globl _n51_wifi_core_code_fffffff007ffff34
_n51_wifi_core_code_fffffff007ffff34:
// 0xfffffff007ffff34: mov w0, #0
mov w0, #0
.globl _n51_wifi_core_code_fffffff007ffff38
_n51_wifi_core_code_fffffff007ffff38:
// 0xfffffff007ffff38: ret 
ret 
