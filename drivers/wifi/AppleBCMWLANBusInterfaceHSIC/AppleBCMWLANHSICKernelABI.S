/* Apple Inc. 16H88 Assert semantics over the selected13.x kernel APIs. */
/* Original panic_init parses assertions/default1; machine_startup then parses assert. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl _n51_wifi_hsic_assert_init
_n51_wifi_hsic_assert_init:
stp x29, x30, [sp, #-16]!
mov x29, sp
adrp x0, L_hsic_assertions_arg@PAGE
add x0, x0, L_hsic_assertions_arg@PAGEOFF
adrp x1, _n51_wifi_hsic_assert_enabled@PAGE
add x1, x1, _n51_wifi_hsic_assert_enabled@PAGEOFF
mov w2, #4
bl _PE_parse_boot_argn
cbnz w0, L_hsic_assert_init_done
adrp x8, _n51_wifi_hsic_assert_enabled@PAGE
add x8, x8, _n51_wifi_hsic_assert_enabled@PAGEOFF
mov w9, #1
str w9, [x8]
L_hsic_assert_init_done:
adrp x0, L_hsic_assert_arg@PAGE
add x0, x0, L_hsic_assert_arg@PAGEOFF
adrp x1, _n51_wifi_hsic_assert_enabled@PAGE
add x1, x1, _n51_wifi_hsic_assert_enabled@PAGEOFF
mov w2, #4
bl _PE_parse_boot_argn
ldp x29, x30, [sp], #16
ret

.globl _n51_wifi_hsic_assert12
_n51_wifi_hsic_assert12:
adrp x8, _n51_wifi_hsic_assert_enabled@PAGE
add x8, x8, _n51_wifi_hsic_assert_enabled@PAGEOFF
ldr w8, [x8]
cbz w8, L_hsic_assert_return
sub sp, sp, #0x30
stp x29, x30, [sp, #0x20]
add x29, sp, #0x20
stp x1, x2, [sp, #8]
str x0, [sp]
adrp x0, L_hsic_assert_format@PAGE
add x0, x0, L_hsic_assert_format@PAGEOFF
bl _panic
ldp x29, x30, [sp, #0x20]
add sp, sp, #0x30
L_hsic_assert_return:
ret

.section __DATA,__data
.p2align 2
.globl _n51_wifi_hsic_assert_enabled
_n51_wifi_hsic_assert_enabled:
.long 1
.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
.quad _n51_wifi_hsic_assert_init
.section __TEXT,__cstring,cstring_literals
L_hsic_assertions_arg:
.asciz "assertions"
L_hsic_assert_arg:
.asciz "assert"
L_hsic_assert_format:
.asciz "%s:%d Assertion failed: %s"
