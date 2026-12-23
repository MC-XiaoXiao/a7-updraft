#include "AGXG3Allocation.h"

OSDefineMetaClassAndStructors(AGXG3Allocation, IOAccelSysMemory)

AGXG3Allocation *AGXG3Allocation::create()
{
    auto *allocation = new AGXG3Allocation;
    allocation->geometry.mode = 0;
    return allocation;
}

AGXG3Allocation *AGXG3Allocation::withDescriptor(IOGraphicsAccelerator2 *accelerator,
    IOAccelResource2 *resource, IOMemoryDescriptor *descriptor)
{
    return static_cast<AGXG3Allocation *>(
        IOAccelSysMemory::withMemoryDescriptor(accelerator, resource, descriptor));
}

IOMemoryDescriptor *AGXG3Allocation::memoryDescriptor() const { return backingDescriptor(); }

AGXG3Allocation *AGXG3Allocation::withOptions(IOGraphicsAccelerator2 *accelerator, task_t task,
    IOAccelShared2 *shared, IOAccelResource2 *resource, IOOptionBits options, UInt64 bytes, bool flag)
{
    return static_cast<AGXG3Allocation *>(
        IOAccelSysMemory::withOptions(accelerator, task, shared, resource, options, bytes, flag));
}
