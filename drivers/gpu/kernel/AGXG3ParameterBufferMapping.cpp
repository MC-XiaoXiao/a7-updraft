#include "AGXG3ParameterBufferMapping.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3Allocation.h"
#include "IOAccel13Accelerator.h"
#include "IOAccel13MemoryMap.h"
#endif
#include <IOKit/IOMultiMemoryDescriptor.h>

bool AGXG3ParameterBufferMapping::prepare(IOGraphicsAccelerator2 *owner, IOAccelTask *task,
    IOMemoryDescriptor **descriptors, UInt32 count, bool replace)
{
    if (mapping && replace)
        free();
    if (!mapping) {
        auto *aggregate = IOMultiMemoryDescriptor::withDescriptors(descriptors, count,
            kIODirectionInOut, false);
        if (!aggregate)
            return false;
        auto *allocation = AGXG3Allocation::withDescriptor(owner, nullptr, aggregate);
        aggregate->release();
        if (!allocation)
            return false;
#if AGX_IOGPU_FAMILY
        mapping = allocation->getMemoryMap(task, (UInt64(5) << 32) | 7);
#else
        // Native physical parameter mappings set IOAccelMemory+12 bit0.
        *reinterpret_cast<UInt32 *>(reinterpret_cast<UInt8 *>(allocation) + 12) |= 1;
        mapping = allocation->getMemoryMap(task, 0x10);
#endif
        allocation->release();
        if (!mapping)
            return false;
        if (!mapping->nativeFlag1() && !mapping->allocateGPUAddress()) {
            free();
            return false;
        }
    }
#if AGX_IOGPU_FAMILY
    if (mapping->prepare())
#else
    if (mapping->prepare() || owner->freeToPrepareMapping(mapping))
#endif
        return true;
    free();
    return false;
}

void AGXG3ParameterBufferMapping::complete()
{
#if AGX_IOGPU_FAMILY
    if (mapping)
#else
    if (mapping && mapping->useCount())
#endif
        mapping->complete();
}

void AGXG3ParameterBufferMapping::free()
{
    if (mapping) {
        mapping->release();
        mapping = nullptr;
    }
}

bool AGXG3ParameterBufferMapping::requiresPageList() const
{
#if AGX_IOGPU_FAMILY
    return !mapping || !agx_gpu_memory_resident(mapping->memoryObject());
#else
    return !mapping || !mapping->nativeFlag4();
#endif
}
