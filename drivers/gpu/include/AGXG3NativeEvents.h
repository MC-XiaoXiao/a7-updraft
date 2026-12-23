#ifndef A7_GPU_AGXG3_NATIVE_EVENTS_H
#define A7_GPU_AGXG3_NATIVE_EVENTS_H

#define AGXG3_NATIVE_EVENT_COUNT_SLOT 17
#define AGXG3_NATIVE_EVENT_INIT_SLOT 20
#define AGXG3_NATIVE_EVENT_RETIRE_SLOT 30
#define AGXG3_NATIVE_EVENT_INCLUDE_SLOT 38

#ifndef __ASSEMBLER__
#include <libkern/c++/OSObject.h>
#include <stdint.h>

struct AGXG3ContextWaitList { uint64_t entries[8]; };

extern "C" uint32_t agxg3_native_event_count(OSObject *events);
extern "C" void agxg3_native_event_init(OSObject *events, AGXG3ContextWaitList *list);
extern "C" uint32_t agxg3_native_event_retire(OSObject *events, AGXG3ContextWaitList *list);
extern "C" void agxg3_native_event_include(OSObject *events, uint32_t channel, AGXG3ContextWaitList *list);
#endif

#endif
