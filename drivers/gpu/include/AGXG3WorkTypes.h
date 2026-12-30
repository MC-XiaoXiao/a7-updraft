#pragma once
#include <stdint.h>
// Family-facing types used by the G3 record pools, render targets and PBs.
// No IOAcceleratorFamily2 object crosses the Darwin 22 boundary.
#if AGX_IOGPU_FAMILY
#include "IOGPUFamily.h"
class AGXAcceleratorG3_B0;
class AGXG3WorkResource;
using AGXG3Accelerator = AGXAcceleratorG3_B0;
using IOGraphicsAccelerator2 = IOGPU;
using IOAccelShared2 = IOGPUDevice;
using IOAccelEventMachine2 = IOGPUEventMachine;
using IOAccelChannel2 = IOGPUChannel;
using IOAccelTask = IOGPUTask;
using IOAccelMemoryMap = IOGPUMemoryMap;
#else
class AGXG3Resource;
using AGXG3WorkResource = AGXG3Resource;
#endif

// The G3 storage manager takes the old region number. SharedData and
// BootParameters moved from 6/7 to 7/8 in the IOGPU region table.
static inline uint64_t agxg3_work_map_options(unsigned region)
{
#if AGX_IOGPU_FAMILY
    return (uint64_t(region + 1) << 32) | 7;
#else
    return (region << 16) | 7;
#endif
}
