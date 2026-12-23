#include "AGXG3BlockFence.h"
#include "AGXG3FirmwareSharedMemory.h"
#include "AGXG3B0Accelerator.h"
#include <mach/mach_time.h>

OSDefineMetaClassAndStructors(AGXG3BlockFence,IOAccelBlockFence)

void AGXG3BlockTimestampPool::init(AGXG3FirmwareSharedMemory *shared)
{
    cpu = reinterpret_cast<UInt64 *>(static_cast<UInt8 *>(
        shared->cpuAddress(AGXG3FirmwareSharedMemory::SharedParameters))+3360);
    gpu = shared->gpuAddress(AGXG3FirmwareSharedMemory::SharedParameters)+3360;
    free_groups = 15;
    for (auto &word : free_bits) word = UINT64_MAX;
}

UInt64 AGXG3BlockTimestampPool::take()
{
    if (!free_groups) return 0;
    UInt32 group = __builtin_ctzll(free_groups);
    UInt32 bit = __builtin_ctzll(free_bits[group]);
    free_bits[group] &= ~(UINT64_C(1)<<bit);
    if (!free_bits[group]) free_groups &= ~(UINT64_C(1)<<group);
    return gpu+8*(bit+64*group);
}

void AGXG3BlockTimestampPool::put(UInt64 address)
{
    if (address<gpu || address>=gpu+2048) return;
    UInt32 index = (address-gpu)>>3;
    free_bits[index>>6] |= UINT64_C(1)<<(index&63);
    free_groups |= UINT64_C(1)<<(index>>6);
    cpu[index] = 0;
}

UInt64 AGXG3BlockTimestampPool::read(UInt64 address) const
{
    if (address<gpu || address>=gpu+2048) return 0;
    return cpu[(address-gpu)>>3];
}

bool AGXG3BlockFence::initBlockFence(IOGraphicsAccelerator2 *owner, IOAccelSubmitter2 *context,
    OSObject *port, UInt64 value, UInt64 extra)
{
    start_gpu = end_gpu = cpu_start = cpu_end = 0;
    if (!IOAccelBlockFence::initBlockFence(owner,context,port,value,extra)) return false;
    auto pool = static_cast<AGXG3B0Accelerator *>(owner)->blockTimestampPool();
    start_gpu = pool->take();
    if (!start_gpu) {
        owner->reclaimCompletedBlockFences();
        start_gpu = pool->take();
        if (!start_gpu) return true;
    }
    end_gpu = pool->take();
    if (!end_gpu) {
        owner->reclaimCompletedBlockFences();
        end_gpu = pool->take();
        if (!end_gpu) {
            pool->put(start_gpu);
            start_gpu = 0;
        }
    }
    return true;
}

void AGXG3BlockFence::getTimeStamps(UInt64 *start, UInt64 *end)
{
    if (!start || !end) return;
    if (start_gpu) {
        auto pool = static_cast<AGXG3B0Accelerator *>(fenceAccelerator())->blockTimestampPool();
        *start = pool->read(start_gpu);*end = pool->read(end_gpu);
    } else if (cpu_start) {
        if (!cpu_end) cpu_end = mach_absolute_time();
        *start = cpu_start;*end = cpu_end;
    } else {
        *start = *end = 0;
    }
}

void AGXG3BlockFence::free()
{
    if (start_gpu || end_gpu) {
        auto pool = static_cast<AGXG3B0Accelerator *>(fenceAccelerator())->blockTimestampPool();
        if (start_gpu) pool->put(start_gpu);
        if (end_gpu) pool->put(end_gpu);
    }
    start_gpu = end_gpu = cpu_start = cpu_end = 0;
    IOAccelBlockFence::free();
}
