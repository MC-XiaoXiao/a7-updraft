#include "AGXG3NativeEvents.h"

.text
.p2align 2
.globl _agxg3_native_event_count
_agxg3_native_event_count:
    ldr x8, [x0]
    ldr x8, [x8, #(AGXG3_NATIVE_EVENT_COUNT_SLOT * 8)]
    br x8

.p2align 2
.globl _agxg3_native_event_init
_agxg3_native_event_init:
    ldr x8, [x0]
    ldr x8, [x8, #(AGXG3_NATIVE_EVENT_INIT_SLOT * 8)]
    br x8

.p2align 2
.globl _agxg3_native_event_retire
_agxg3_native_event_retire:
    ldr x8, [x0]
    ldr x8, [x8, #(AGXG3_NATIVE_EVENT_RETIRE_SLOT * 8)]
    br x8

.p2align 2
.globl _agxg3_native_event_include
_agxg3_native_event_include:
    ldr x8, [x0]
    ldr x8, [x8, #(AGXG3_NATIVE_EVENT_INCLUDE_SLOT * 8)]
    br x8
