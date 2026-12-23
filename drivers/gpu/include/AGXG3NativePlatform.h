#ifndef A7_GPU_AGXG3_NATIVE_PLATFORM_H
#define A7_GPU_AGXG3_NATIVE_PLATFORM_H

/* Retained 17H35 AppleARMIODevice methods, independently identified by their
 * clock/power trace IDs and verified native vtable. No absolute code address.
 */
#define AGXG3_NATIVE_CLOCK_GATE_SLOT 173
#define AGXG3_NATIVE_POWER_GATE_SLOT 174

#ifndef __ASSEMBLER__
#include <IOKit/IOService.h>

extern "C" IOReturn agxg3_native_clock_gate(IOService *provider, UInt32 state, UInt32 index);
extern "C" IOReturn agxg3_native_power_gate(IOService *provider, UInt32 state, UInt32 *previous, UInt32 index);
#endif

#endif
