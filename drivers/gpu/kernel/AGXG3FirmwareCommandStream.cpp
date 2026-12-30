#include "AGXG3FirmwareCommandStream.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3Accelerator.h"
#include "AGXG3Allocation.h"
#endif
#include "AGXG3FirmwareImage.h"
#include <IOKit/IOLib.h>
#include <kern/task.h>
#include <mach/vm_param.h>

bool AGXG3FirmwareCommandStream::init(AGXG3Accelerator *owner, UInt32 type, bool force)
{
    accelerator = owner;
    engine = type;
    force_address_bit31 = force;
    return true;
}

bool AGXG3FirmwareCommandStream::allocate(UInt32 unitBytes, UInt32 slots)
{
    events = accelerator->eventMachine();
    count = slots;
    stride = (UInt64(unitBytes)+63) & ~UInt64(63);
    bytes = (stride*slots+PAGE_MASK) & ~PAGE_MASK;
    allocation = AGXG3Allocation::withOptions(accelerator, kernel_task, nullptr, nullptr,
        accelerator->commandBufferCacheMode() | 0x22, bytes, false);
    if (!allocation)
        return false;
    mapping = allocation->getMemoryMap(accelerator->globalTask(), agxg3_work_map_options(7));
    if (!mapping) {
        allocation->release();
        allocation = nullptr;
        return false;
    }
    cpu = static_cast<UInt8 *>(static_cast<IOBufferMemoryDescriptor *>(
        allocation->memoryDescriptor())->getBytesNoCopy());
    if (!cpu) {
        mapping->release();
        mapping = nullptr;
        allocation->release();
        allocation = nullptr;
        return false;
    }
    snapshots = static_cast<AGXG3ContextWaitList *>(IOMalloc(UInt64(count)*64));
    if (!snapshots) {
        allocation->release();
        mapping->release();
        allocation = nullptr;
        mapping = nullptr;
        cpu = nullptr;
        return false;
    }
    for (UInt32 i = 0; i < count; ++i)
        events->initializeEvents(&snapshots[i]);
    reserved96[0] = 0;
    next = nullptr;
    index = UINT32_MAX;
    return true;
}

bool AGXG3FirmwareCommandStream::prepare() { return mapping->prepare(); }
void AGXG3FirmwareCommandStream::complete() { mapping->complete(); }

void AGXG3FirmwareCommandStream::begin(const AGXG3ContextWaitList *waits, UInt32 identifier)
{
    trace = identifier;
    UInt32 candidate = (index+1)%count;
    if (candidate != index) {
        do {
            if (events->retireEvents(&snapshots[candidate]) & 1)
                break;
            candidate = (candidate+1)%count;
        } while (candidate != index);
    }
    index = candidate;
    events->copyEvents(waits, &snapshots[index]);
    UInt64 position = stride*index;
    next = reinterpret_cast<UInt32 *>(cpu+position);
    offset = position;
}

AGXG3PacketWriter AGXG3FirmwareCommandStream::writer() const
{
    return {reinterpret_cast<UInt32 *>(cpu+offset), next, nullptr};
}

void AGXG3FirmwareCommandStream::commit(const AGXG3PacketWriter *writer) { next = writer->next; }

UInt64 AGXG3FirmwareCommandStream::activeGPUAddress() const { return mapping->getGPUAddress()+offset; }

UInt32 AGXG3FirmwareCommandStream::finish(UInt32 *roundedBytes)
{
    *next++ = 0x40000017;
    if (roundedBytes)
        *roundedBytes = (UInt32(reinterpret_cast<UInt8 *>(next)-(cpu+offset))+63) & ~UInt32(63);
    return agxg3_firmware_meta_address(activeGPUAddress(), 0, force_address_bit31);
}

void AGXG3FirmwareCommandStream::free()
{
    if (snapshots) {
        IOFree(snapshots, UInt64(count)*64);
        snapshots = nullptr;
    }
    if (allocation) {
        if (mapping) {
            mapping->release();
            mapping = nullptr;
        }
        allocation->release();
        allocation = nullptr;
        cpu = nullptr;
    }
    count = 0;
    stride = 0;
    events = nullptr;
}
