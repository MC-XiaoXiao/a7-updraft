#include "AGXG3ParameterBufferResources.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3Resource.h"
#include "IOAccel13MemoryMap.h"
#endif
#include "AGXG3ParameterBufferBlock.h"
#include "AGXG3FirmwareImage.h"
#include "AGXG3VirtualAddressAllocator.h"
#include <IOKit/IOLib.h>

void agxg3_parameter_initialize_frames(AGXG3ParameterFrame *frames, UInt32 count,
    UInt64 backingGPU, UInt64 countersGPU, bool forceAddressBit31)
{
    UInt64 raster = backingGPU + 128ULL*count;
    UInt64 common = raster + 65536ULL*count;
    for (UInt32 i = 0; i < count; ++i) {
        bzero(frames[i].words0, sizeof(frames[i].words0));
        frames[i].word144 = 0;
        frames[i].tile_gpu = backingGPU + 128ULL*i;
        frames[i].raster_gpu = raster + 65536ULL*i;
        frames[i].common_gpu = common;
        frames[i].counters_meta = agxg3_firmware_meta_address(countersGPU, 0, forceAddressBit31);
    }
}

void agxg3_parameter_reset_records(AGXG3ParameterHeader *header, UInt32 *pageState,
    const AGXG3ParameterResetInputs *inputs)
{
    header->word20 = 0;
    header->lookup_gpu = inputs->lookup_gpu;
    header->lookup_bytes = UInt32(inputs->lookup_bytes);
    header->word36 = 0;
    header->word40 = 0xffffffff;
    header->word44 = 0;
    header->word48 = 0;
    header->word52 = 0;
    header->word60 = 0;
    header->word64 = 0;
    header->page_bytes = UInt32(AGXG3ParameterBufferBlockPhysical::unitSize());
    header->flags = 127;
    header->page_state_meta = agxg3_firmware_meta_address(inputs->page_state_gpu, 0,
        inputs->force_address_bit31);
    header->word0 = 0;
    header->word16 = 0;
    header->word72 = 0;
    header->word80 = 0;
    header->word88 = 1;
    header->never_memless_pages = 32*inputs->never_memless_blocks;
    header->maximum_pages = 32*inputs->maximum_blocks;
    UInt32 *counters = pageState + 16;
    counters[0] = 0;
    counters[1] = 0;
    counters[2] = 0;
    counters[3] = 0;
    counters[8] = 1;
    pageState[0] = 0;
}

void AGXG3ParameterBufferResources::resetRecords(UInt32 maximumBlocks, UInt32 neverMemlessBlocks)
{
    AGXG3ParameterResetInputs inputs = {
        resources[Lookup]->memoryMap()->getGPUAddress(), resources[Lookup]->backingSize(),
        state_gpu, maximumBlocks, neverMemlessBlocks, force_address_bit31
    };
    agxg3_parameter_reset_records(reinterpret_cast<AGXG3ParameterHeader *>(frame_cpu),
        reinterpret_cast<UInt32 *>(state_cpu), &inputs);
}

void agxg3_parameter_build_lookup(AGXG3ParameterHeader *header, UInt32 *lookup,
    AGXG3ParameterBufferBlock *first, UInt32 activeBytes)
{
    header->flags = 127;
    UInt32 pages = (activeBytes >> 17)*32;
    header->word36 = pages;
    header->word40 = pages-1;
    header->word44 = 0;
    header->word48 = 0;
    header->word52 = 0;
    header->word20 = 0;
    IOByteCount unit = AGXG3ParameterBufferBlockPhysical::unitSize();
    for (auto *block = first; block; block = block->nextBlock()) {
        UInt32 *list = block->pageList();
        list[0] = header->word20;
        header->word20 = block->pageListMeta();
        if (unit <= 0x20000) {
            for (IOByteCount i = 0; i < 0x20000/unit; ++i) {
                UInt32 base = list[i+1];
                for (UInt32 j = 0; j < (unit >> 12); ++j)
                    *lookup++ = base + (j & 0xfffff);
            }
        }
    }
}

void AGXG3ParameterBufferResources::buildLookup(AGXG3ParameterBufferBlock *first, UInt32 activeBytes)
{
    agxg3_parameter_build_lookup(reinterpret_cast<AGXG3ParameterHeader *>(frame_cpu),
        reinterpret_cast<UInt32 *>(resources[Lookup]->kernelAddress(cache_mode)), first, activeBytes);
}

bool AGXG3ParameterBufferResources::init(IOGraphicsAccelerator2 *accelerator, IOAccelShared2 *client,
    const AGXG3ParameterBufferResourceConfiguration *config)
{
    if (!initStorage(accelerator, client, config) || !initFrameBacking()) {
        free();
        return false;
    }
    return true;
}

bool AGXG3ParameterBufferResources::initStorage(IOGraphicsAccelerator2 *accelerator, IOAccelShared2 *client,
    const AGXG3ParameterBufferResourceConfiguration *config)
{
    owner = accelerator;
    shared = client;
    frame_count = config->frames;
    capacity = config->capacity;
    cache_mode = config->cache_mode;
    force_address_bit31 = config->force_address_bit31;
    stride = 4*(0x20000/AGXG3ParameterBufferBlockPhysical::unitSize())+4;
    resources[Lookup] = AGXG3WorkResource::newKernelResource(owner, shared,
        4ULL*capacity*32, 0x400003, 0, cache_mode);
    if (!resources[Lookup]) {
        return false;
    }
    resources[Lookup]->retain();
    resources[FrameState] = AGXG3WorkResource::newKernelResource(owner, nullptr,
        UInt32(192*frame_count+128), 3, AGXG3VirtualAddressAllocator::BootParameters, cache_mode);
    if (!resources[FrameState]) {
        return false;
    }
    resources[PageLists] = AGXG3WorkResource::newKernelResource(owner, nullptr,
        UInt32(capacity*stride+68), 3, AGXG3VirtualAddressAllocator::SharedData, cache_mode);
    if (!resources[PageLists]) {
        return false;
    }
    frame_gpu = resources[FrameState]->memoryMap()->getGPUAddress();
    frame_cpu = reinterpret_cast<UInt8 *>(resources[FrameState]->kernelAddress(cache_mode));
    state_gpu = resources[PageLists]->memoryMap()->getGPUAddress();
    state_cpu = reinterpret_cast<UInt8 *>(resources[PageLists]->kernelAddress(cache_mode));
    return true;
}

bool AGXG3ParameterBufferResources::initFrameBacking()
{
    resources[FrameBacking] = AGXG3WorkResource::newKernelResource(owner, shared,
        128ULL*frame_count + 65536ULL*frame_count + 1536, 0x400003, 0, cache_mode);
    if (!resources[FrameBacking]) {
        return false;
    }
    resources[FrameBacking]->retain();
    agxg3_parameter_initialize_frames(frame(0), frame_count,
        resources[FrameBacking]->memoryMap()->getGPUAddress(), state_gpu+64, force_address_bit31);
    return true;
}

void AGXG3ParameterBufferResources::free()
{
    if (resources[Lookup]) {
        resources[Lookup]->releaseFromShared(shared);
        resources[Lookup]->release();
        resources[Lookup] = nullptr;
    }
    if (resources[FrameState]) {
        if (resources[FrameState]->useCount())
            resources[FrameState]->complete();
        resources[FrameState]->release();
        resources[FrameState] = nullptr;
    }
    if (resources[PageLists]) {
        resources[PageLists]->release();
        resources[PageLists] = nullptr;
    }
    if (resources[FrameBacking]) {
        resources[FrameBacking]->releaseFromShared(shared);
        resources[FrameBacking]->release();
        resources[FrameBacking] = nullptr;
    }
    frame_cpu = nullptr;
    frame_gpu = 0;
}
