/* Normal G3 start8740268..87405e0. No debug synthetic performance states. */
#include "AGXG3StartupPerformance.h"
#include <IOKit/IOLib.h>
#include <libkern/c++/OSData.h>

bool AGXG3StartupPerformance::init(IORegistryEntry *provider)
{
    __builtin_memset(gpu, 0, sizeof(gpu));
    __builtin_memset(sram, 0, sizeof(sram));
    auto data = OSDynamicCast(OSData, provider->getProperty("perf-state-count"));
    if (!data) {
        IOLog("AGXG3: Failed to find valid GPU and GPU_SRAM perf state configuration from EDT\n");
        return false;
    }
    UInt32 states = *static_cast<const UInt32 *>(data->getBytesNoCopy());
    if (states > 16) {
        IOLog("AGXG3: Failed to find valid GPU perf state count from EDT\n");
        return false;
    }
    data = OSDynamicCast(OSData, provider->getProperty("perf-states"));
    if (data) {
        const auto bytes = data->getBytesNoCopy();
        if (!bytes) {
            IOLog("AGXG3: Failed to find valid GPU perf state data from EDT\n");
            return false;
        }
        if ((data->getLength() >> 3) < states) {
            IOLog("AGXG3: Mismatch between GPU perf state count and data from EDT\n");
            return false;
        }
        count = states;
        __builtin_memcpy(gpu, bytes, 8ULL*states);
    }
    data = OSDynamicCast(OSData, provider->getProperty("perf-states-sram"));
    if (!data)
        return true;
    const auto sramBytes = data->getBytesNoCopy();
    if (!sramBytes) {
        IOLog("AGXG3: Failed to find valid GPU SRAM perf state data from EDT\n");
        return false;
    }
    if ((data->getLength() >> 3) < states) {
        IOLog("AGXG3: Mismatch between GPU_SRAM perf state count and data from EDT\n");
        return false;
    }
    __builtin_memcpy(sram, sramBytes, 8ULL*states);
    return true;
}

void AGXG3StartupPerformance::bind(AGXG3PerformanceConfig *configuration) const
{
    __builtin_memcpy(configuration->states, gpu, sizeof(gpu));
    for (UInt32 i = 0; i < 16; ++i)
        configuration->sram_voltage[i] = sram[i].voltage;
    configuration->registry_state_count = count;
}
