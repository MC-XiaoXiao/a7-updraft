#include "AGXG3CommandBuffer.h"
#include "AGXG3Accelerator.h"
#include "AGXG3Shared.h"
#include "AGXG3Allocation.h"
#include "IOAccel13EventMachine.h"
#include <IOKit/IOLib.h>
#include <kern/task.h>
#include <mach/vm_param.h>

OSDefineMetaClassAndStructors(AGXG3CommandBuffer, OSObject)

AGXG3CommandBuffer *AGXG3CommandBuffer::withAccelerator(AGXG3Accelerator *owner, AGXG3Shared *client)
{
    auto *buffer = new AGXG3CommandBuffer;
    if (!buffer->init(owner, client)) {
        buffer->release();
        return nullptr;
    }
    return buffer;
}

bool AGXG3CommandBuffer::init(AGXG3Accelerator *owner, AGXG3Shared *client)
{
    if (!OSObject::init())
        return false;
    shared = client;
    accelerator = owner;
    index = 0;
    bzero(cpu, sizeof(cpu));
    bzero(gpu, sizeof(gpu));
    for (auto &list : events)
        accelerator->eventMachine()->initializeEvents(&list);
    // Firmware::allocate rounds the3312-byte request to the CPU page before
    // creating its native allocation/map; the36 records still occupy3312.
    IOByteCount capacity = (3312 + PAGE_MASK) & ~PAGE_MASK;
    auto *allocation = AGXG3Allocation::withOptions(owner, kernel_task, nullptr, nullptr,
        owner->commandBufferCacheMode() | 0x22, capacity, false);
    if (!allocation)
        return false;
    memory = allocation->getMemoryMap(owner->globalTask(), 0x70007);
    if (!memory) {
        allocation->release();
        return false;
    }
    auto *bytes = static_cast<IOBufferMemoryDescriptor *>(allocation->memoryDescriptor())->getBytesNoCopy();
    bzero(bytes, capacity);
    UInt64 address = memory->getGPUAddress();
    for (unsigned i = 0; i < 36; ++i) {
        cpu[i] = static_cast<UInt8 *>(bytes) + 92*i;
        gpu[i] = address + 92*i;
    }
    if (prepare())
        return true;
    IOLog("AGXG3CommandBuffer: failed to prepare AGXCommandBuffer");
    return false;
}

bool AGXG3CommandBuffer::prepare() { return memory->prepare(); }

bool AGXG3CommandBuffer::readyForSubmit()
{
    if (!accelerator->eventMachine()->retireEvents(&events[(index+1)%36]))
        return false;
    return shared->hasAvailableSequence();
}

void AGXG3CommandBuffer::waitForSubmit()
{
    UInt32 next = (index+1)%36;
    accelerator->eventMachine()->waitForEventsUnlocked(&events[next]);
    shared->waitForAvailableSequence();
}

void AGXG3CommandBuffer::complete()
{
    if (memory && memory->useCount())
        memory->complete();
}

void AGXG3CommandBuffer::finish()
{
    index = (index+1) % 36;
    accelerator->eventMachine()->waitForEvents(&events[index]);
    auto *record = static_cast<UInt32 *>(cpu[index]);
    bzero(record, 92);
    UInt32 sequence = shared->reserveSequence();
    record[0] = sequence;
    record[2] = record[3] = 0;
}

void AGXG3CommandBuffer::free()
{
    complete();
    if (memory) {
        if (memory->memoryObject())
            memory->memoryObject()->release();
        memory->release();
        memory = nullptr;
    }
    bzero(cpu, sizeof(cpu));
    bzero(gpu, sizeof(gpu));
    OSObject::free();
}
