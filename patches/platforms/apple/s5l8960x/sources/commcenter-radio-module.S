/* Apple Inc.16H88/17H35 BBU factory behavior; exact17H35 branch restoration.
 * Derived from local/baseband-runtime/{factory-audit,loader-audit,unwind-audit}.
 * Original loader function and LSDA are relocated by the adjacent Python tool.
 */
.text
.global bbu_helper_anchor
bbu_helper_anchor:
.global bbu_initializer_radio1
bbu_initializer_radio1:
 cmp w0,#1
 b.ne 1f
 mov w0,#0x60
 bl orig_new
 mov x19,x0
 mov x1,x20
 bl orig_initializer
 b orig_initializer_return
1:
 cmp w0,#11
 b orig_initializer_continue
.global bbu_programmer_timeouts_radio1
bbu_programmer_timeouts_radio1:
 cmp w0,#1
 b.ne 2f
 .macro timeout key, hi, lo
 mov x0,x19
 mov w1,#\key
 movz x8,#\lo,lsl #32
 movk x8,#\hi,lsl #48
 fmov d0,x8
 bl orig_timeout
 .endm
 timeout 1,0x408f,0x4000
 timeout 3,0x408f,0x4000
 timeout 4,0x409f,0x4000
 timeout 9,0x40cd,0x4c00
 timeout 6,0x408f,0x4000
 timeout 7,0x410d,0x4c00
 timeout 8,0x410d,0x4c00
 ldp x29,x30,[sp,#16]
 ldp x20,x19,[sp],#32
 ret
2:
 cmp w0,#11
 b orig_timeout_continue

.org 0xf0
.text
.global bbu_programmer_radio1
bbu_programmer_radio1:
 cmp w0,#1
 b.ne 1f
 mov w0,#0x10d8
 bl orig_new
 mov x19,x0
 mov x1,x22
 mov x2,x21
 mov x3,x20
 bl orig_programmer
 b orig_programmer_return
1:
 cmp w0,#11
 b orig_programmer_continue

.text
.global bbu_initializer_cleanup
bbu_initializer_cleanup:
 mov x20,x0
 mov x0,x19
 bl native_delete
 mov x0,x20
 bl native_resume
 brk #1
.global bbu_programmer_cleanup
bbu_programmer_cleanup:
 mov x20,x0
 mov x0,x19
 bl native_delete
 mov x0,x20
 bl native_resume
 brk #1
.global bbu_initializer_lsda
bbu_initializer_lsda:
 .byte 0xff,0xff,0x01,0x0d
 .byte 0x00,0x18,0x00,0x00, 0x18,0x04,0xa0,0x02,0x00, 0x1c,0x0c,0x00,0x00
 .balign 4
.global bbu_programmer_lsda
bbu_programmer_lsda:
 .byte 0xff,0xff,0x01,0x0c
 .byte 0x00,0x20,0x00,0x00, 0x20,0x04,0x48,0x00, 0x24,0x0c,0x00,0x00

.section .loader_gates,"ax"
.global loader_factory_gate
loader_factory_gate:
 cmp w0,#1
 b.ne 1f
 mov w0,#0x30
 bl native_new
 mov x19,x0
 mov x1,x20
 bl native_ctor
 b native_factory_epilogue
1:
 cmp w0,#11
 b native_factory_continue
.global loader_factory_cleanup
loader_factory_cleanup:
 mov x20,x0
 mov x0,x19
 bl native_delete
 mov x0,x20
 bl native_resume
 brk #1
.global loader_slot4_gate
loader_slot4_gate:
 stp x29,x30,[sp,#-16]!
 mov x29,sp
 stp x0,x1,[sp,#-32]!
 str x2,[sp,#16]
 bl native_radio
 cmp w0,#1
 ldr x2,[sp,#16]
 ldp x0,x1,[sp],#32
 ldp x29,x30,[sp],#16
 b.eq migrated_slot4
 sub sp,sp,#0x1c0
 b native_slot4_continue
.global loader_name_gate
loader_name_gate:
 stp x29,x30,[sp,#-16]!
 mov x29,sp
 bl native_radio
 cmp w0,#1
 ldp x29,x30,[sp],#16
 b.eq 2f
 adrp x0,native_name
 add x0,x0,:lo12:native_name
 ret
2:
 adr x0,eur4_name
 ret
.global loader_helpers_end
loader_helpers_end:
eur4_name:
 .asciz "BBUEUR4Loader"
 .balign 4

.global loader_factory_lsda
loader_factory_lsda:
 .byte 0xff,0xff,0x01,0x0c
 /* [0,0x18) no cleanup; ctor [0x18,0x1c) -> cleanup +0x28 */
 .byte 0x00,0x18,0x00,0x00, 0x18,0x04,0x28,0x00, 0x1c,0x24,0x00,0x00
