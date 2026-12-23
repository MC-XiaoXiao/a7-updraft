/* Apple Inc. N51 / 16H88 cached debug query; native PlatformExpert ABI. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_core_code_fffffff00803293c
_n51_wifi_core_code_fffffff00803293c:
// 0xfffffff00803293c: stp x20, x19, [sp, #-0x20]!
stp x20, x19, [sp, #-0x20]!
.globl _n51_wifi_core_code_fffffff008032940
_n51_wifi_core_code_fffffff008032940:
// 0xfffffff008032940: stp x29, x30, [sp, #0x10]
stp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff008032944
_n51_wifi_core_code_fffffff008032944:
// 0xfffffff008032944: add x29, sp, #0x10
add x29, sp, #0x10
.globl _n51_wifi_core_code_fffffff008032948
_n51_wifi_core_code_fffffff008032948:
// 0xfffffff008032948: adrp x19, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff00803294c
_n51_wifi_core_code_fffffff00803294c:
// 0xfffffff00803294c: ldrb w8, [x19, #0x150]
adrp x19, _n51_wifi_core_data_fffffff00893c150@PAGE
add x19, x19, _n51_wifi_core_data_fffffff00893c150@PAGEOFF
ldrb w8, [x19]
.globl _n51_wifi_core_code_fffffff008032950
_n51_wifi_core_code_fffffff008032950:
// 0xfffffff008032950: tbnz w8, #0, #0xfffffff008032990
tbnz w8, #0, _n51_wifi_core_code_fffffff008032990
.globl _n51_wifi_core_code_fffffff008032954
_n51_wifi_core_code_fffffff008032954:
// 0xfffffff008032954: adrp x0, #0xfffffff007227000
nop
.globl _n51_wifi_core_code_fffffff008032958
_n51_wifi_core_code_fffffff008032958:
// 0xfffffff008032958: add x0, x0, #0x85d
adrp x0, L_n51_debug_option@PAGE
add x0, x0, L_n51_debug_option@PAGEOFF
.globl _n51_wifi_core_code_fffffff00803295c
_n51_wifi_core_code_fffffff00803295c:
// 0xfffffff00803295c: adrp x1, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff008032960
_n51_wifi_core_code_fffffff008032960:
// 0xfffffff008032960: add x1, x1, #0x154
adrp x1, _n51_wifi_core_data_fffffff00893c154@PAGE
add x1, x1, _n51_wifi_core_data_fffffff00893c154@PAGEOFF
.globl _n51_wifi_core_code_fffffff008032964
_n51_wifi_core_code_fffffff008032964:
// 0xfffffff008032964: mov w2, #4
mov w2, #4
.globl _n51_wifi_core_code_fffffff008032968
_n51_wifi_core_code_fffffff008032968:
// 0xfffffff008032968: bl #0xfffffff007ce5ccc
bl _PE_parse_boot_argn
.globl _n51_wifi_core_code_fffffff00803296c
_n51_wifi_core_code_fffffff00803296c:
// 0xfffffff00803296c: cbnz w0, #0xfffffff008032988
cbnz w0, _n51_wifi_core_code_fffffff008032988
.globl _n51_wifi_core_code_fffffff008032970
_n51_wifi_core_code_fffffff008032970:
// 0xfffffff008032970: mov x0, #0
mov x0, #0
.globl _n51_wifi_core_code_fffffff008032974
_n51_wifi_core_code_fffffff008032974:
// 0xfffffff008032974: bl #0xfffffff007ce9084
bl _PE_i_can_has_debugger
.globl _n51_wifi_core_code_fffffff008032978
_n51_wifi_core_code_fffffff008032978:
// 0xfffffff008032978: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff00803297c
_n51_wifi_core_code_fffffff00803297c:
// 0xfffffff00803297c: ldr w9, [x8, #0x154]
adrp x8, _n51_wifi_core_data_fffffff00893c154@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c154@PAGEOFF
ldr w9, [x8]
.globl _n51_wifi_core_code_fffffff008032980
_n51_wifi_core_code_fffffff008032980:
// 0xfffffff008032980: orr w9, w9, w0
orr w9, w9, w0
.globl _n51_wifi_core_code_fffffff008032984
_n51_wifi_core_code_fffffff008032984:
// 0xfffffff008032984: str w9, [x8, #0x154]
adrp x8, _n51_wifi_core_data_fffffff00893c154@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c154@PAGEOFF
str w9, [x8]
.globl _n51_wifi_core_code_fffffff008032988
_n51_wifi_core_code_fffffff008032988:
// 0xfffffff008032988: mov w8, #1
mov w8, #1
.globl _n51_wifi_core_code_fffffff00803298c
_n51_wifi_core_code_fffffff00803298c:
// 0xfffffff00803298c: strb w8, [x19, #0x150]
adrp x19, _n51_wifi_core_data_fffffff00893c150@PAGE
add x19, x19, _n51_wifi_core_data_fffffff00893c150@PAGEOFF
strb w8, [x19]
.globl _n51_wifi_core_code_fffffff008032990
_n51_wifi_core_code_fffffff008032990:
// 0xfffffff008032990: adrp x8, #0xfffffff00893c000
nop
.globl _n51_wifi_core_code_fffffff008032994
_n51_wifi_core_code_fffffff008032994:
// 0xfffffff008032994: ldr w8, [x8, #0x154]
adrp x8, _n51_wifi_core_data_fffffff00893c154@PAGE
add x8, x8, _n51_wifi_core_data_fffffff00893c154@PAGEOFF
ldr w8, [x8]
.globl _n51_wifi_core_code_fffffff008032998
_n51_wifi_core_code_fffffff008032998:
// 0xfffffff008032998: cmp w8, #0
cmp w8, #0
.globl _n51_wifi_core_code_fffffff00803299c
_n51_wifi_core_code_fffffff00803299c:
// 0xfffffff00803299c: cset w0, ne
cset w0, ne
.globl _n51_wifi_core_code_fffffff0080329a0
_n51_wifi_core_code_fffffff0080329a0:
// 0xfffffff0080329a0: ldp x29, x30, [sp, #0x10]
ldp x29, x30, [sp, #0x10]
.globl _n51_wifi_core_code_fffffff0080329a4
_n51_wifi_core_code_fffffff0080329a4:
// 0xfffffff0080329a4: ldp x20, x19, [sp], #0x20
ldp x20, x19, [sp], #0x20
.globl _n51_wifi_core_code_fffffff0080329a8
_n51_wifi_core_code_fffffff0080329a8:
// 0xfffffff0080329a8: ret 
ret 
.section __TEXT,__cstring,cstring_literals
L_n51_debug_option:
.asciz "wlan.debug.enable"
.section __DATA,__data
.p2align 2
.globl _n51_wifi_core_data_fffffff00893c150
_n51_wifi_core_data_fffffff00893c150:
.byte 0
.space 3
.globl _n51_wifi_core_data_fffffff00893c154
_n51_wifi_core_data_fffffff00893c154:
.long 0
