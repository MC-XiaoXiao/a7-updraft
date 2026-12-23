/* Apple Inc. QuartzCore 18H17, CADeviceSupportsCIF10 block, +0x18.
 * Keep the six native exclusions and add A7 without changing the shared
 * vertex-coordinate precision table or the other capability predicates.
 * x0 is the original MG ChipID answer. The native store follows this span.
 */
.text
.globl _a7_cif10_exclusions
_a7_cif10_exclusions:
    mov x8, #6
    adrp x9, native_no_cif10_chip_ids
    add x9, x9, :lo12:native_no_cif10_chip_ids
1:
    ldr x10, [x9], #8
    cmp x10, x0
    b.eq 2f
    subs x8, x8, #1
    b.ne 1b
    mov x8, #0x8960             // A7 / S5L8960X.
    cmp x8, x0
2:
    cset w8, ne
    nop
