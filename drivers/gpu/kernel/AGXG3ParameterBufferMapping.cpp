#include "AGXG3ParameterBufferMapping.h"
#include "AGXG3Allocation.h"
#include "IOAccel13Accelerator.h"
#include "IOAccel13MemoryMap.h"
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
        // Native physical parameter mappings set IOAccelMemory+12 bit0.
        *reinterpret_cast<UInt32 *>(reinterpret_cast<UInt8 *>(allocation) + 12) |= 1;
        mapping = allocation->getMemoryMap(task, 0x10);
        allocation->release();
        if (!mapping)
            return false;
        if (!mapping->nativeFlag1() && !mapping->allocateGPUAddress()) {
            free();
            return false;
        }
    }
    if (mapping->prepare() || owner->freeToPrepareMapping(mapping))
        return true;
    free();
    return false;
}

void AGXG3ParameterBufferMapping::complete()
{
    if (mapping && mapping->useCount())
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
    return !mapping || !mapping->nativeFlag4();
}
