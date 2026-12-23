/* N51 C1F57,3 scan-wait timeout extension.
 * Original scan, DMA and error handling remain Apple Inc.'s implementation.
 * Entered through the native scan-wait function found in the input image.
 * This image uses Thumb-1; do not introduce Thumb-2 instructions.
 */
.syntax unified
.cpu arm7tdmi
.thumb
.section .text,"ax",%progbits
.global scan_watchdog
.type scan_watchdog,%function
.thumb_func
scan_watchdog:
    push {r4-r7, lr}
    /* Match the firmware's existing interrupt exclusion convention. */
    svc #0xfe
    ldr r4, =watchdog_state
    ldr r5, =FIRMWARE_TICK
    ldr r5, [r5]                  /* Current firmware tick, unsigned. */
    ldr r6, =SCAN_COUNTS
    ldr r0, [r6]                  /* Started scan transactions. */
    ldr r1, [r6, #4]              /* Completed scan transactions. */
    ldr r2, [r6, #8]              /* Processed scan transactions. */
    cmp r1, r2
    bne disarm                    /* Let the original code consume completion. */
    cmp r0, r1
    beq disarm                    /* No scan is outstanding. */
    ldr r3, =SCAN_ERROR
    ldrb r3, [r3]
    cmp r3, #0
    bne disarm                    /* Preserve the original error path. */
    ldr r3, =CALIBRATION_MODE
    ldrb r3, [r3]
    cmp r3, #0
    bne disarm                    /* Calibration/test scans have other timing. */
    ldr r3, =EVENT_WAIT
    ldrh r3, [r3]
    adds r3, #1
    lsls r3, r3, #16
    beq disarm                    /* 0xffff means explicitly wait for an event. */
    ldr r3, =SCAN_INHIBIT
    ldrb r3, [r3]
    cmp r3, #0
    bne disarm                    /* Explicit scan inhibition. */
    ldr r3, =SCAN_MODE
    ldrb r3, [r3]
    subs r3, #1
    cmp r3, #1
    bhi disarm                    /* Only observed normal scan modes 1 and 2. */
    ldr r7, =SCAN_BUFFER
    ldr r7, [r7]
    cmp r7, #0
    beq disarm                    /* Original initialization needs this buffer. */
    ldr r2, =SCAN_PROGRESS
    ldrb r2, [r2]                 /* Partial scan progress also renews deadline. */
    ldr r3, [r4, #20]
    cmp r3, #0
    beq progress
    ldr r6, [r4, #32]
    str r5, [r4, #32]
    subs r6, r5, r6
    movs r3, #1
    lsls r3, r3, #12
    cmp r6, r3
    bhs progress                  /* First poll after suspension starts afresh. */
    ldr r3, [r4, #4]
    cmp r3, r0
    bne progress
    ldr r3, [r4, #8]
    cmp r3, r1
    bne progress
    ldr r3, [r4, #12]
    cmp r3, r2
    bne progress
    ldr r3, [r4, #16]
    cmp r3, r7
    bne progress
    ldr r3, [r4]
    subs r5, r5, r3               /* Wrap-safe elapsed time. */
    movs r3, #1
    lsls r3, r3, #12              /* 4096 firmware ticks without scan progress. */
    cmp r5, r3
    blo original
    /* Do not overtake a completion waiting to enter its native IRQ handler. */
    ldr r3, =0xfffff000
    ldr r3, [r3]
    ldr r2, =0x10020000           /* Scan IRQ 28 and DMA IRQ 17. */
    tst r3, r2
    bne original
    /* The main loop will execute its existing state-2 initialization next.
     * Returning 1 keeps it out of idle before that next iteration.
     * No power cycle, synthetic completion, buffer free or MMIO write here.
     */
    ldr r3, =SCAN_STATE
    movs r2, #2
    strb r2, [r3]
    ldr r3, [r4, #24]
    adds r3, #1
    str r3, [r4, #24]
    ldr r3, =FIRMWARE_TICK
    ldr r3, [r3]
    str r3, [r4, #28]
    movs r3, #0
    str r3, [r4, #20]             /* A retry must earn a fresh timeout interval. */
    svc #0xff
    movs r0, #1
    pop {r4-r7, pc}
progress:
    str r5, [r4]
    str r5, [r4, #32]
    str r0, [r4, #4]
    str r1, [r4, #8]
    str r2, [r4, #12]
    str r7, [r4, #16]
    movs r3, #1
    str r3, [r4, #20]
    b original
disarm:
    movs r3, #0
    str r3, [r4, #20]
original:
    svc #0xff
    pop {r4-r7}
    pop {r3}
    mov lr, r3
    /* Replay the five displaced instructions, including the comparison. */
    push {r4, lr}
    ldr r4, =SCAN_COUNTS
    ldr r0, [r4, #8]
    ldr r1, [r4, #4]
    cmp r0, r1
    ldr r3, =NATIVE_RESUME
    bx r3
.size scan_watchdog, .-scan_watchdog
.ltorg
.balign 4
.global watchdog_state
watchdog_state:
    /* last tick, started, completed, phase, buffer, armed, retries, retry tick,
     * last poll tick.
     * Part of the downloaded image: reset to zero on every firmware load.
     */
    .space 36, 0
