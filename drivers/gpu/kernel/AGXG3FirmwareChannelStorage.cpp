#include "AGXG3FirmwareChannelStorage.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3Accelerator.h"
#include "AGXG3Allocation.h"
#endif
#include <IOKit/IOLib.h>
#include <kern/task.h>
#include <mach/vm_param.h>

bool AGXG3FirmwareChannelStorage::init(AGXG3Accelerator *accelerator, UInt64 bytes, UInt32 addressRegion)
{
    owner = accelerator;
    events = owner->eventMachine();
    unit = bytes;
    region = addressRegion;
    block_bytes = (2*unit+PAGE_MASK) & ~PAGE_MASK;
    per_block = block_bytes/unit;
    return grow();
}

bool AGXG3FirmwareChannelStorage::resize(UInt32 count)
{
    UInt32 bits = (per_block*count+31) & ~UInt32(31);
    UInt32 bytes = bits/8;
    UInt64 total = count ? UInt64(count)*8+bytes : 0;
    void *next = count ? IOMalloc(total) : nullptr;
    if (count && !next)
        return false;
    auto nextBlocks = static_cast<Block **>(next);
    auto nextBits = count ? reinterpret_cast<UInt32 *>(nextBlocks+count) : nullptr;
    if (count) {
        bzero(next, total);
        if (blocks)
            memcpy(nextBlocks, blocks, UInt64(count < block_count ? count : block_count)*8);
        if (bits <= bit_capacity)
            memmove(nextBits, free_bits, bytes);
    }
    if (storage)
        IOFree(storage, storage_bytes);
    storage = next;
    storage_bytes = total;
    blocks = nextBlocks;
    block_count = count;
    free_bits = nextBits;
    bit_capacity = bits;
    bitmap_bytes = bytes;
    return true;
}

void AGXG3FirmwareChannelStorage::markBlock(UInt32 index, bool available)
{
    UInt32 first = index*per_block;
    for (UInt32 offset = 0; offset < per_block; offset += 32) {
        UInt32 remaining = per_block-offset;
        UInt64 mask = remaining >= 32 ? UInt64(0xffffffff) : (UInt64(1)<<remaining)-1;
        mask <<= first & 31;
        UInt32 group = (first+offset)>>5;
        auto apply = [&](UInt32 g, UInt32 part) {
            if (available) {
                free_bits[g] |= part;
                free_groups |= UInt64(1)<<(g & 63);
            } else {
                free_bits[g] &= ~part;
                if (!free_bits[g])
                    free_groups &= ~(UInt64(1)<<(g & 63));
            }
        };
        apply(group, UInt32(mask));
        if (mask>>32)
            apply(group+1, UInt32(mask>>32));
    }
}

bool AGXG3FirmwareChannelStorage::grow()
{
    auto block = static_cast<Block *>(IOMalloc(sizeof(Block)));
    if (!block)
        return false;
    block->allocation = AGXG3Allocation::withOptions(owner, kernel_task, nullptr, nullptr,
        owner->commandBufferCacheMode() | 0x22, block_bytes, false);
    if (!block->allocation) {
        IOFree(block, sizeof(Block));
        return false;
    }
    block->mapping = block->allocation->getMemoryMap(owner->globalTask(), agxg3_work_map_options(region));
    if (!block->mapping) {
        block->allocation->release();
        IOFree(block, sizeof(Block));
        return false;
    }
    block->cpu = static_cast<UInt8 *>(static_cast<IOBufferMemoryDescriptor *>(
        block->allocation->memoryDescriptor())->getBytesNoCopy());
    if (!block->cpu) {
        block->mapping->release();
        block->allocation->release();
        IOFree(block, sizeof(Block));
        return false;
    }
    block->references = 0;
    UInt32 index = live_blocks;
    if (index < block_count) {
        for (index = 0; index < block_count && blocks[index]; ++index) {}
        if (index == block_count)
            goto failed;
    } else if (index == block_count && !resize(index+1)) {
        goto failed;
    }
    blocks[index] = block;
    ++live_blocks;
    markBlock(index, true);
    live_capacity += per_block;
    return true;
failed:
    block->mapping->release();
    block->allocation->release();
    IOFree(block, sizeof(Block));
    return false;
}

void *AGXG3FirmwareChannelStorage::take(UInt32 *id, UInt64 *gpu)
{
    *id = 0xffffffff;
    if (!events || (!free_groups && !grow()))
        return nullptr;
    UInt32 group = __builtin_ctzll(free_groups);
    UInt32 bit = __builtin_ctz(free_bits[group]);
    UInt32 index = group*32+bit;
    Block *block = blocks[index/per_block];
    if (!block->mapping->prepare()) {
        *gpu = 0;
        return nullptr;
    }
    ++block->references;
    UInt64 offset = unit*(index%per_block);
    *gpu = block->mapping->getGPUAddress()+offset;
    auto result = reinterpret_cast<void *>(reinterpret_cast<uintptr_t>(block->cpu)+offset);
    if (!result)
        return nullptr;
    free_bits[group] &= ~(UInt32(1)<<bit);
    if (!free_bits[group])
        free_groups &= ~(UInt64(1)<<group);
    *id = index;
    return result;
}

void AGXG3FirmwareChannelStorage::put(UInt32 id)
{
    UInt32 index = id/per_block;
    Block *block = blocks[index];
    block->mapping->complete();
    --block->references;
    UInt32 group = id>>5;
    free_groups |= UInt64(1)<<(group & 63);
    free_bits[group] |= UInt32(1)<<(id & 31);
    if (!block->references) {
        markBlock(index, false);
        block->mapping->release();
        block->allocation->release();
        IOFree(block, sizeof(Block));
        blocks[index] = nullptr;
        live_capacity -= per_block;
        --live_blocks;
        if (block_count-1 == index)
            resize(index);
    }
}

void AGXG3FirmwareChannelStorage::free()
{
    for (UInt32 i = 0; i < block_count; ++i) {
        if (blocks[i]) {
            blocks[i]->mapping->release();
            blocks[i]->allocation->release();
            IOFree(blocks[i], sizeof(Block));
        }
    }
    resize(0);
    free_groups = 0;
    live_blocks = live_capacity = 0;
    owner = nullptr;
    events = nullptr;
}
