#include "AGXG3FirmwareWorkPool.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3Accelerator.h"
#include "AGXG3Allocation.h"
#endif
#include <IOKit/IOLib.h>
#include <kern/task.h>
#include <mach/vm_param.h>

bool AGXG3FirmwareWorkPool::init(AGXG3Accelerator *owner, UInt64 unitBytes, UInt32 requested)
{
    events = owner->eventMachine();
    stride = unitBytes;
    IOByteCount capacity = (stride*requested+PAGE_MASK) & ~PAGE_MASK;
    allocation = AGXG3Allocation::withOptions(owner, kernel_task, nullptr, nullptr,
        owner->commandBufferCacheMode() | 0x22, capacity, false);
    if (!allocation)
        return false;
    mapping = allocation->getMemoryMap(owner->globalTask(), agxg3_work_map_options(7));
    if (!mapping) {
        free();
        return false;
    }
    cpu = static_cast<UInt8 *>(static_cast<IOBufferMemoryDescriptor *>(
        allocation->memoryDescriptor())->getBytesNoCopy());
    if (!cpu) {
        free();
        return false;
    }
    count = capacity/stride;
    snapshots = static_cast<AGXG3ContextWaitList *>(IOMalloc(UInt64(count)*64));
    if (!snapshots) {
        free();
        return false;
    }
    for (UInt32 i = 0; i < count; ++i)
        events->initializeEvents(&snapshots[i]);
    cursor = 0;
    return true;
}

bool AGXG3FirmwareWorkPool::prepare() { return mapping->prepare(); }
void AGXG3FirmwareWorkPool::complete() { mapping->complete(); }

void AGXG3FirmwareWorkPool::free()
{
    if (snapshots) {
        IOFree(snapshots, UInt64(count)*64);
        snapshots = nullptr;
    }
    if (mapping) {
        mapping->release();
        mapping = nullptr;
    }
    if (allocation) {
        allocation->release();
        allocation = nullptr;
    }
    cpu = nullptr;
    events = nullptr;
    stride = 0;
    count = cursor = 0;
}

void *AGXG3FirmwareWorkPool::scan(const AGXG3ContextWaitList *waits, UInt64 *gpu)
{
    if (!events || !snapshots || !count)
        return nullptr;
    UInt32 index = cursor%count;
    bool available = (events->retireEvents(&snapshots[index]) & 1) != 0;
    for (UInt32 i = 1; !available && i < count; ++i) {
        index = (i+cursor)%count;
        // Original first-probe TBNZ bit0 differs from later CBZ whole-register.
        available = events->retireEvents(&snapshots[index]) != 0;
    }
    if (!available)
        return nullptr;
    UInt32 offset = index*UInt32(stride);
    *gpu = mapping->getGPUAddress()+offset;
    events->copyEvents(waits, &snapshots[index]);
    cursor = (index+1)%count;
    return reinterpret_cast<void *>(reinterpret_cast<uintptr_t>(cpu)+offset);
}

void *AGXG3FirmwareWorkPool::take(const AGXG3ContextWaitList *waits, UInt64 *gpu, UInt64 *polls)
{
    UInt64 retries = 0;
    void *record = scan(waits, gpu);
    while (!record) {
        ++retries;
        if (!(retries & 7))
            IOSleep(1);
        record = scan(waits, gpu);
    }
    *polls += retries;
    return record;
}
