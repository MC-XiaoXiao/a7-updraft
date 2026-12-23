#include "AGXG3NativePlatform.h"

.text
.p2align 2
.globl _agxg3_native_clock_gate
_agxg3_native_clock_gate:
    ldr x8, [x0]
    ldr x8, [x8, #(AGXG3_NATIVE_CLOCK_GATE_SLOT * 8)]
    br x8

.p2align 2
.globl _agxg3_native_power_gate
_agxg3_native_power_gate:
    ldr x8, [x0]
    ldr x8, [x8, #(AGXG3_NATIVE_POWER_GATE_SLOT * 8)]
    br x8
