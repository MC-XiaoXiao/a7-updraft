/* Input records for the retained native CLPC performance sampler.
 * tools/project/analysis/clpc.py (native_profile()) validates the selected provider's
 * record-reading contract before these bindings may be used by a driver.
 */
#pragma once
#include <stdint.h>
#include <stddef.h>

class AppleCLPC;
class OSObject;

namespace AppleCLPCNative {
struct PerformanceEvent {
    uint32_t event;
    uint32_t reserved;
    const char *name;
    uint8_t user;
    uint8_t kernel;
    uint8_t padding[6];
};

struct PerformanceConfiguration {
    uint32_t eventCount;
    uint32_t reserved;
    PerformanceEvent *events;
    uintptr_t *registerBanks[2];
};

static_assert(sizeof(PerformanceEvent) == 24, "ARM64 event record contract");
static_assert(offsetof(PerformanceEvent, name) == 8, "ARM64 event name contract");
static_assert(offsetof(PerformanceEvent, user) == 16, "ARM64 user flag contract");
static_assert(offsetof(PerformanceEvent, kernel) == 17, "ARM64 kernel flag contract");
static_assert(sizeof(PerformanceConfiguration) == 32, "ARM64 performance configuration contract");
static_assert(offsetof(PerformanceConfiguration, events) == 8, "ARM64 event table contract");
static_assert(offsetof(PerformanceConfiguration, registerBanks) == 16, "ARM64 register banks contract");
}

extern "C" {
OSObject *n51_clpc_create_framebuffer_sampler(AppleCLPC *, uint32_t);
OSObject *n51_clpc_create_cpu_idle_sampler(AppleCLPC *);
OSObject *n51_clpc_create_cpu_perf_sampler(AppleCLPC *, AppleCLPCNative::PerformanceConfiguration *, uint32_t, uint32_t);
void n51_clpc_tag_object(AppleCLPC *, OSObject *, uint32_t, uint32_t);
void n51_clpc_add_object(AppleCLPC *, OSObject *);
}
