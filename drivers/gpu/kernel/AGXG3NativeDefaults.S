/* Original optional G3 defaults:206 is RET;214/218 return NULL.
 * Keep them local instead of importing G4P code just for these three bodies. */
.text
.p2align 2
.globl __ZN16AGXG3Accelerator24retainedNativeMethod_206Ev
__ZN16AGXG3Accelerator24retainedNativeMethod_206Ev:
    ret
.globl __ZN16AGXG3Accelerator24retainedNativeMethod_214Ev
__ZN16AGXG3Accelerator24retainedNativeMethod_214Ev:
    mov x0, #0
    ret
.globl __ZN16AGXG3Accelerator24retainedNativeMethod_218Ev
__ZN16AGXG3Accelerator24retainedNativeMethod_218Ev:
    mov x0, #0
    ret

/* Original13 AGXResource defaults68a69bc..68a6a64. The forwarding shims
 * preserve all incoming registers and dispatch through the native slot. */

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_32Ev
__ZN13AGXG3Resource23retainedNativeMethod_32Ev:
    adrp x0, Lresource_bad_logic@PAGE
    add x0, x0, Lresource_bad_logic@PAGEOFF
    b _panic

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_33Ev
__ZN13AGXG3Resource23retainedNativeMethod_33Ev:
    ldr x8, [x0]
    ldr x3, [x8, #0x100]
    br x3

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_34Ev
__ZN13AGXG3Resource23retainedNativeMethod_34Ev:
    adrp x0, Lresource_bad_logic@PAGE
    add x0, x0, Lresource_bad_logic@PAGEOFF
    b _panic

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_35Ev
__ZN13AGXG3Resource23retainedNativeMethod_35Ev:
    ldr x8, [x0]
    ldr x4, [x8, #0x110]
    br x4

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_36Ev
__ZN13AGXG3Resource23retainedNativeMethod_36Ev:
    adrp x0, Lresource_bad_logic@PAGE
    add x0, x0, Lresource_bad_logic@PAGEOFF
    b _panic

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_37Ev
__ZN13AGXG3Resource23retainedNativeMethod_37Ev:
    mov x0, #0
    ret

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_38Ev
__ZN13AGXG3Resource23retainedNativeMethod_38Ev:
    adrp x0, Lresource_bad_logic@PAGE
    add x0, x0, Lresource_bad_logic@PAGEOFF
    b _panic

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_39Ev
__ZN13AGXG3Resource23retainedNativeMethod_39Ev:
    adrp x0, Lresource_bad_logic@PAGE
    add x0, x0, Lresource_bad_logic@PAGEOFF
    b _panic

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_40Ev
__ZN13AGXG3Resource23retainedNativeMethod_40Ev:
    adrp x0, Lresource_bad_logic@PAGE
    add x0, x0, Lresource_bad_logic@PAGEOFF
    b _panic

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_41Ev
__ZN13AGXG3Resource23retainedNativeMethod_41Ev:
    mov w0, #0
    ret

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_42Ev
__ZN13AGXG3Resource23retainedNativeMethod_42Ev:
    ret

.p2align 2
.globl __ZN13AGXG3Resource23retainedNativeMethod_43Ev
__ZN13AGXG3Resource23retainedNativeMethod_43Ev:
    mov x0, #0
    ret

.section __TEXT,__cstring,cstring_literals
Lresource_bad_logic:
    .asciz "AGXResource: bad logic, should not reach here"
