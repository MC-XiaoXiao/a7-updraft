/* Apple Inc. Legacy heartbeat clock and gate return. */
.section __TEXT,__text,regular,pure_instructions
.p2align 2
#ifdef N51_WLAN_HEARTBEAT_CONTINUOUS_TIME
/* The caller supplies one UInt64 scratch slot. Return ticks in x0 and milliseconds in x1. */
.globl _n51_wifi_heartbeat_continuous_millis
_n51_wifi_heartbeat_continuous_millis:
    stp x20, x19, [sp, #-0x20]!
    stp x29, x30, [sp, #0x10]
    add x29, sp, #0x10
    mov x19, x0
    bl _mach_continuous_time
    mov x20, x0
    mov x1, x19
    bl _absolutetime_to_nanoseconds
    ldr x8, [x19]
    mov x9, #0x34db
    movk x9, #0xd7b6, lsl #16
    movk x9, #0xde82, lsl #32
    movk x9, #0x431b, lsl #48
    umulh x8, x8, x9
    lsr x1, x8, #18
    mov x0, x20
    ldp x29, x30, [sp, #0x10]
    ldp x20, x19, [sp], #0x20
    ret
#else
.globl _n51_wifi_heartbeat_nanotime12
_n51_wifi_heartbeat_nanotime12:
    stp x24, x23, [sp, #-0x40]!
    stp x22, x21, [sp, #0x10]
    stp x20, x19, [sp, #0x20]
    stp x29, x30, [sp, #0x30]
    add x29, sp, #0x30
    mov x20, x0
    mov x19, x1
    mrs x21, daif
    tbnz w21, #7, L_heartbeat_irq_masked
    msr daifset, #3
L_heartbeat_irq_masked:
    adrp x22, _clock_lock@GOTPAGE
    ldr x22, [x22, _clock_lock@GOTPAGEOFF]
    mov x0, x22
    mov x1, #0
    bl _lck_spin_lock_grp
    bl _mach_absolute_time
    adrp x24, _clock_calend@GOTPAGE
    ldr x24, [x24, _clock_calend@GOTPAGEOFF]
    ldp x1, x8, [x24, #0x10]
    sub x0, x0, x8
    ldp x2, x3, [x24]
    bl _scale_delta

    /* Save the donor clock's x0 before converting the calendar outputs. */
    mov x23, x0
    ldp x9, x8, [x24, #0x30]
    adds x8, x8, x1
    adc x9, x9, x0
    str x9, [x20]
    lsr x8, x8, #32
    mov w9, #0xca00
    movk w9, #0x3b9a, lsl #16
    umull x8, w8, w9
    lsr x8, x8, #32
    str w8, [x19]
    mov x0, x22
    bl _lck_spin_unlock

    /* Preserve the donor's IRQ restore and urgent AST return. */
    mrs x8, daif
    and x8, x8, #0x80
    tbnz w21, #7, L_heartbeat_restore_mask
    cbz x8, L_heartbeat_return
    bl _get_preemption_level
    cbnz w0, L_heartbeat_enable_irq
L_heartbeat_pending_ast:
    bl _ast_pending
    ldrb w8, [x0]
    tbz w8, #2, L_heartbeat_enable_irq
    mrs x24, tpidr_el1
    ldr w19, [x24, #0xc0] /* thread.state */
    bl _ast_pending
    ldr w8, [x0]
    tbnz w19, #7, L_heartbeat_clear_preemption
    tbz w8, #2, L_heartbeat_pending_ast
    ldr x24, [x24, #0x30] /* thread.waitq */
    bl _ast_pending
    ldr w8, [x0]
    cbz x24, L_heartbeat_block
    and w8, w8, #0xfffffffb
    str w8, [x0]
    b L_heartbeat_pending_ast
L_heartbeat_clear_preemption:
    and w8, w8, #0xfffffff8
    str w8, [x0]
    b L_heartbeat_pending_ast
L_heartbeat_block:
    and w2, w8, #7
    and w8, w8, #0xfffffff8
    str w8, [x0]
    mov x0, #0
    mov x1, #0
    bl _thread_block_reason
    mov x23, x0
    b L_heartbeat_pending_ast
L_heartbeat_enable_irq:
    msr daifclr, #3
    b L_heartbeat_return
L_heartbeat_restore_mask:
    cbnz x8, L_heartbeat_return
    msr daifset, #3
L_heartbeat_return:
    mov x0, x23
    ldp x29, x30, [sp, #0x30]
    ldp x20, x19, [sp, #0x20]
    ldp x22, x21, [sp, #0x10]
    ldp x24, x23, [sp], #0x40
    ret
#endif
