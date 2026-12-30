#include "AGXG3ParameterBufferPool.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "IOAccel13EventMachine.h"
#endif
#include "AGXG3ParameterBufferBlock.h"
#include "AGXG3FirmwareImage.h"
#include <IOKit/IOBufferMemoryDescriptor.h>
#include <IOKit/IOLib.h>

bool AGXG3ParameterBufferPool::init(const AGXG3ParameterBufferPoolConfiguration *config)
{
    events = config->events;
    capacity = config->capacity;
    cache_mode = config->cache_mode;
    page_lists_cpu = config->page_lists_cpu;
    page_lists_gpu = config->page_lists_gpu;
    force_address_bit31 = config->force_address_bit31;
    read = write = count = 0;
    stride = 4*(0x20000/AGXG3ParameterBufferBlockPhysical::unitSize())+4;
    indices = static_cast<UInt32 *>(IOMalloc(4ULL*capacity));
    if (!indices)
        return false;
    waits = static_cast<AGXG3ContextWaitList *>(IOMalloc(64ULL*capacity));
    if (!waits) {
        free();
        return false;
    }
    memory = static_cast<IOMemoryDescriptor **>(IOMalloc(8ULL*capacity));
    if (!memory) {
        free();
        return false;
    }
    for (UInt32 i = 0; i < capacity; ++i) {
        indices[write] = i;
        events->initializeEvents(&waits[write]);
        ++write;
    }
    return true;
}

AGXG3ParameterBufferBlockPhysical *AGXG3ParameterBufferPool::createBlock()
{
    if (read == write)
        return nullptr;
    UInt32 slot = read % capacity;
    UInt32 index = indices[slot];
    if (!events->retireEvents(&waits[slot]))
        return nullptr;
    auto *block = AGXG3ParameterBufferBlockPhysical::create();
    if (!block)
        return nullptr;
    block->init();
    auto *descriptor = IOBufferMemoryDescriptor::withOptions(cache_mode | 0x63, 0x20000, 1);
    block->setDescriptor(descriptor);
    if (!descriptor) {
        IOLog("AGXG3ParameterBufferPool::createBlock: failed to allocate PB chunk of size:%u\n", 0x20000);
        block->release();
        return nullptr;
    }
    auto *cpu = reinterpret_cast<UInt32 *>(reinterpret_cast<UInt8 *>(page_lists_cpu) + stride*index);
    UInt32 meta = agxg3_firmware_meta_address(page_lists_gpu + stride*index, 0, force_address_bit31);
    block->setPageList(cpu, index, meta);
    ++read;
    memory[count++] = descriptor;
    return block;
}

void AGXG3ParameterBufferPool::destroyBlock(AGXG3ParameterBufferBlockPhysical *block)
{
    block->memoryDescriptor()->release();
    block->setDescriptor(nullptr);
    memory[--count] = nullptr;
}

void AGXG3ParameterBufferPool::returnIndex(AGXG3ParameterBufferBlockPhysical *block,
    const AGXG3ContextWaitList *pending)
{
    UInt32 slot = write % capacity;
    indices[slot] = block->pageListIndex();
    events->copyEvents(pending, &waits[slot]);
    ++write;
    block->release();
}

void AGXG3ParameterBufferPool::free()
{
    if (waits) {
        IOFree(waits, 64ULL*capacity);
        waits = nullptr;
    }
    if (indices) {
        IOFree(indices, 4ULL*capacity);
        indices = nullptr;
    }
    if (memory) {
        IOFree(memory, 8ULL*capacity);
        memory = nullptr;
    }
}
