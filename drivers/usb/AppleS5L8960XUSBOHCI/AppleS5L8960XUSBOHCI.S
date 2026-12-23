/* Apple Inc. N51 16H88 OHCI controller specialization, adapted to the 17H35 ABI. */
#include "NativeOHCILayout.h"

.section __TEXT,__text,regular,pure_instructions
.p2align 2
.globl __ZN20AppleS5L8960XUSBOHCID1Ev
__ZN20AppleS5L8960XUSBOHCID1Ev:
    b _n51_ohci_parent_destructor

.globl __ZN20AppleS5L8960XUSBOHCID0Ev
__ZN20AppleS5L8960XUSBOHCID0Ev:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    bl _n51_ohci_parent_destructor
    mov w1, #OHCI_INSTANCE_SIZE
    ldp x29, x30, [sp], #16
    b __ZN8OSObjectdlEPvm

.globl __ZNK20AppleS5L8960XUSBOHCI12getMetaClassEv
__ZNK20AppleS5L8960XUSBOHCI12getMetaClassEv:
    adrp x0, __ZN20AppleS5L8960XUSBOHCI10gMetaClassE@PAGE
    add x0, x0, __ZN20AppleS5L8960XUSBOHCI10gMetaClassE@PAGEOFF
    ret

.globl _n51_ohci_alloc
_n51_ohci_alloc:
    stp x20, x19, [sp, #-32]!
    stp x29, x30, [sp, #16]
    add x29, sp, #16
    mov w0, #OHCI_INSTANCE_SIZE
    bl __ZN8OSObjectnwEm
    mov x19, x0
    adrp x20, __ZN20AppleS5L8960XUSBOHCI10gMetaClassE@PAGE
    add x20, x20, __ZN20AppleS5L8960XUSBOHCI10gMetaClassE@PAGEOFF
    mov x1, x20
    bl _n51_ohci_parent_constructor
    adrp x8, __ZTV20AppleS5L8960XUSBOHCI@PAGE
    add x8, x8, __ZTV20AppleS5L8960XUSBOHCI@PAGEOFF
    add x8, x8, #16
    str x8, [x0]
    mov x0, x20
    bl __ZNK11OSMetaClass19instanceConstructedEv
    mov x0, x19
    ldp x29, x30, [sp, #16]
    ldp x20, x19, [sp], #32
    ret

/* 16H88 0xfffffff008585ee8, start(IOService *). */
.globl _n51_ohci_start
_n51_ohci_start:
    sub sp, sp, #0x90
    stp x24, x23, [sp, #0x50]
    stp x22, x21, [sp, #0x60]
    stp x20, x19, [sp, #0x70]
    stp x29, x30, [sp, #0x80]
    add x29, sp, #0x80
    mov x19, x1
    mov x20, x0

    adrp x0, L_companion_id@PAGE
    add x0, x0, L_companion_id@PAGEOFF
    bl __ZN8OSSymbol11withCStringEPKc
    mov x21, x0
    ldr x8, [x19]
    ldr x8, [x8, #OHCI_GET_PROPERTY]
    mov x0, x19
    mov x1, x21
    blr x8
    adrp x8, __ZN8OSNumber9metaClassE@GOTPAGE
    ldr x8, [x8, __ZN8OSNumber9metaClassE@GOTPAGEOFF]
    ldr x1, [x8]
    bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
    cbz x0, L_release_key
    mov x23, x0
    adrp x0, L_ehci_class@PAGE
    add x0, x0, L_ehci_class@PAGEOFF
    mov x1, #0
    bl __ZN9IOService15serviceMatchingEPKcP12OSDictionary
    mov x22, x0
    cbz x0, L_wait_for_companion
    mov x0, x21
    mov x1, x23
    mov x2, x22
    bl __ZN9IOService16propertyMatchingEPK8OSSymbolPK8OSObjectP12OSDictionary
L_wait_for_companion:
    mov x1, #-1
    mov x0, x22
    bl __ZN9IOService22waitForMatchingServiceEP12OSDictionaryy
    mov x23, x0
    adrp x8, __ZN20AppleS5L8960XUSBEHCI10gMetaClassE@GOTPAGE
    ldr x1, [x8, __ZN20AppleS5L8960XUSBEHCI10gMetaClassE@GOTPAGEOFF]
    bl __ZN15OSMetaClassBase12safeMetaCastEPKS_PK11OSMetaClass
    str x0, [x20, #OHCI_COMPANION]
    cbz x0, L_release_matching_service
    ldr x8, [x0]
    ldr x8, [x8, #OHCI_RETAIN]
    blr x8
    ldr x0, [x20, #OHCI_COMPANION]
    ldr x8, [x0]
    ldr x8, [x8, #EHCI_OPEN_COMPANION]
    blr x8
L_release_matching_service:
    cbz x23, L_release_matching_dictionary
    ldr x8, [x23]
    ldr x8, [x8, #OHCI_RELEASE]
    mov x0, x23
    blr x8
L_release_matching_dictionary:
    cbz x22, L_release_key
    ldr x8, [x22]
    ldr x8, [x8, #OHCI_RELEASE]
    mov x0, x22
    blr x8
L_release_key:
    cbz x21, L_start_log
    ldr x8, [x21]
    ldr x8, [x8, #OHCI_RELEASE]
    mov x0, x21
    blr x8

L_start_log:
    ldrb w8, [x20, #OHCI_LOG_FLAGS]
    tbz w8, #3, L_parent_start
    sub x0, x29, #0x38
    sub x1, x29, #0x3c
    bl _clock_get_system_microtime
    ldr w8, [x20, #OHCI_LOG_FLAGS]
    tbnz w8, #30, L_start_log_console
    tbnz w8, #29, L_start_log_trace
    bl _ml_at_interrupt_context
    cbnz w0, L_parent_start
    ldur x22, [x29, #-0x38]
    ldr x8, [x20]
    ldr x8, [x8, #OHCI_GET_NAME]
    ldur w23, [x29, #-0x3c]
    mov x0, x20
    mov x1, #0
    blr x8
    mov x21, x0
    ldr x8, [x20]
    ldr x8, [x8, #OHCI_GET_LOCATION]
    mov x0, x20
    mov x1, #0
    blr x8
    ldr x8, [x20, #OHCI_COMPANION]
    adrp x9, L_start_name@PAGE
    add x9, x9, L_start_name@PAGEOFF
    stp x9, x8, [sp, #0x28]
    adrp x8, L_ohci_class@PAGE
    add x8, x8, L_ohci_class@PAGEOFF
    stp x0, x8, [sp, #0x18]
    stp x23, x21, [sp, #8]
    adrp x0, L_found_companion@PAGE
    add x0, x0, L_found_companion@PAGEOFF
    str x22, [sp]
    bl _IOLog
    b L_parent_start
L_start_log_console:
    bl _ml_at_interrupt_context
    ldur x22, [x29, #-0x38]
    ldur w23, [x29, #-0x3c]
    cbz w0, L_start_log_console_service
    ldr x8, [x20, #OHCI_COMPANION]
    str x8, [sp, #0x20]
    adrp x8, L_start_name@PAGE
    add x8, x8, L_start_name@PAGEOFF
    adrp x9, L_ohci_class@PAGE
    add x9, x9, L_ohci_class@PAGEOFF
    stp x9, x8, [sp, #0x10]
    stp x22, x23, [sp]
    adrp x0, L_found_companion_interrupt@PAGE
    add x0, x0, L_found_companion_interrupt@PAGEOFF
    b L_start_kprintf
L_start_log_trace:
    adrp x8, _kdebug_enable@GOTPAGE
    ldr x8, [x8, _kdebug_enable@GOTPAGEOFF]
    ldr w8, [x8]
    tst w8, #0xfffffff7
    b.eq L_parent_start
    ldr x3, [x20, #OHCI_COMPANION]
    ldr w1, [x20, #OHCI_LOG_ID]
    mov w0, #0x680
    movk w0, #0x52d, lsl #16
    mov w2, #0x32
    mov x4, #0
    mov x5, #0
    bl _kernel_debug
    b L_parent_start
L_start_log_console_service:
    ldr x8, [x20]
    ldr x8, [x8, #OHCI_GET_NAME]
    mov x0, x20
    mov x1, #0
    blr x8
    mov x21, x0
    ldr x8, [x20]
    ldr x8, [x8, #OHCI_GET_LOCATION]
    mov x0, x20
    mov x1, #0
    blr x8
    ldr x8, [x20, #OHCI_COMPANION]
    adrp x9, L_start_name@PAGE
    add x9, x9, L_start_name@PAGEOFF
    stp x9, x8, [sp, #0x28]
    adrp x8, L_ohci_class@PAGE
    add x8, x8, L_ohci_class@PAGEOFF
    stp x0, x8, [sp, #0x18]
    stp x23, x21, [sp, #8]
    adrp x0, L_found_companion@PAGE
    add x0, x0, L_found_companion@PAGEOFF
    str x22, [sp]
L_start_kprintf:
    bl _kprintf
L_parent_start:
    mov x0, x20
    mov x1, x19
    bl _n51_ohci_parent_start
    tbz w0, #0, L_start_failed
    mov w0, #1
    b L_start_return
L_start_failed:
    ldr x8, [x20]
    ldr x8, [x8, #OHCI_STOP]
    mov x0, x20
    mov x1, x19
    blr x8
    mov w0, #0
L_start_return:
    ldp x29, x30, [sp, #0x80]
    ldp x20, x19, [sp, #0x70]
    ldp x22, x21, [sp, #0x60]
    ldp x24, x23, [sp, #0x50]
    add sp, sp, #0x90
    ret

/* 16H88 0xfffffff0085861a0, stop(IOService *). */
.globl _n51_ohci_stop
_n51_ohci_stop:
    stp x20, x19, [sp, #-32]!
    stp x29, x30, [sp, #16]
    add x29, sp, #16
    mov x19, x0
    bl _n51_ohci_parent_stop
    ldr x0, [x19, #OHCI_COMPANION]
    cbz x0, L_stop_return
    ldr x8, [x0]
    ldr x8, [x8, #EHCI_CLOSE_COMPANION]
    blr x8
    ldr x0, [x19, #OHCI_COMPANION]
    cbz x0, L_clear_companion
    ldr x8, [x0]
    ldr x8, [x8, #OHCI_RELEASE]
    blr x8
L_clear_companion:
    str xzr, [x19, #OHCI_COMPANION]
L_stop_return:
    ldp x29, x30, [sp, #16]
    ldp x20, x19, [sp], #32
    ret

.globl _n51_ohci_metaclass_destructor
_n51_ohci_metaclass_destructor:
    b __ZN11OSMetaClassD2Ev

.globl _n51_ohci_metaclass_deleting_destructor
_n51_ohci_metaclass_deleting_destructor:
    b __ZN11OSMetaClassD2Ev

L_register_class:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    adrp x0, __ZN20AppleS5L8960XUSBOHCI10gMetaClassE@PAGE
    add x0, x0, __ZN20AppleS5L8960XUSBOHCI10gMetaClassE@PAGEOFF
    adrp x1, L_ohci_class@PAGE
    add x1, x1, L_ohci_class@PAGEOFF
    adrp x2, __ZN15AppleUSBOHCIARM10gMetaClassE@GOTPAGE
    ldr x2, [x2, __ZN15AppleUSBOHCIARM10gMetaClassE@GOTPAGEOFF]
    mov w3, #OHCI_INSTANCE_SIZE
    bl __ZN11OSMetaClassC2EPKcPKS_j
    adrp x8, L_metaclass_vtable@PAGE
    add x8, x8, L_metaclass_vtable@PAGEOFF
    add x8, x8, #16
    str x8, [x0]
    ldp x29, x30, [sp], #16
    ret

L_unregister_class:
    adrp x0, __ZN20AppleS5L8960XUSBOHCI10gMetaClassE@PAGE
    add x0, x0, __ZN20AppleS5L8960XUSBOHCI10gMetaClassE@PAGEOFF
    b __ZN11OSMetaClassD2Ev

#include "NativeOHCIVTables.inc"

.section __DATA,__data
.p2align 3
.globl __ZN20AppleS5L8960XUSBOHCI10gMetaClassE
__ZN20AppleS5L8960XUSBOHCI10gMetaClassE:
    .space OHCI_METACLASS_SIZE

.section __DATA_CONST,__mod_init_func,mod_init_funcs
.p2align 3
    .quad L_register_class
.section __DATA_CONST,__mod_term_func,mod_term_funcs
.p2align 3
    .quad L_unregister_class

.section __TEXT,__cstring,cstring_literals
L_companion_id:
    .asciz "companion-id"
L_ohci_class:
    .asciz "AppleS5L8960XUSBOHCI"
L_ehci_class:
    .asciz "AppleS5L8960XUSBEHCI"
L_start_name:
    .asciz "start"
L_found_companion:
    .asciz "%06lu.%06u %s@%s: %s::%s: found AppleS5L8960XUSBEHCI companion %p\n"
L_found_companion_interrupt:
    .asciz "%06lu.%06u Unknown@Unknown: %s::%s: found AppleS5L8960XUSBEHCI companion %p\n"
