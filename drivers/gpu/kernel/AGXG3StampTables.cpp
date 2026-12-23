/* A7 start8740734..87408ac and stop87425f8..8742648; higher13 page
 * rounding/normal sizing from6872e08..687308c. See g3-stamp-tables-abi.json.
 */
#include "AGXG3StampTables.h"
#include "AGXG3Accelerator.h"
#include "AGXG3Allocation.h"
#include "IOAccel13MemoryMap.h"
#include <IOKit/IOBufferMemoryDescriptor.h>
#include <IOKit/IOLib.h>
#include <kern/debug.h>
#include <kern/task.h>
#include <mach/vm_param.h>

bool AGXG3StampTables::init(AGXG3Accelerator *owner, IOOptionBits cacheMode)
{
    IOByteCount bytes = (508 + PAGE_MASK) & ~PAGE_MASK;
    for (UInt32 i = 0; i < 2; ++i) {
        auto *allocation = AGXG3Allocation::withOptions(owner, kernel_task,
            nullptr, nullptr, cacheMode | 0x10003, bytes, false);
        if (!allocation)
            return false;
        descriptors[i] = allocation->memoryDescriptor();
        cpu[i] = static_cast<UInt32 *>(
            static_cast<IOBufferMemoryDescriptor *>(descriptors[i])->getBytesNoCopy());
        bzero(cpu[i], bytes);
        maps[i] = allocation->getMemoryMap(owner->globalTask(), ((6+i)<<16) | 7);
        if (!maps[i]->prepare())
            panic("AGXk: Failed to prepare timestamp mapping[%u]", i);
        allocation->release();
    }
    return true;
}

void AGXG3StampTables::free()
{
    for (UInt32 i = 0; i < 2; ++i) {
        if (maps[i]) {
            maps[i]->complete();
            maps[i]->release();
            maps[i] = nullptr;
        }
    }
}

UInt64 AGXG3StampTables::gpuAddress(UInt32 index) const
{
    return maps[index]->getGPUAddress();
}
