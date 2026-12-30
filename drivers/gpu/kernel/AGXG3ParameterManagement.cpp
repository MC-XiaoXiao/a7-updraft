#include "AGXG3ParameterManagement.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3Accelerator.h"
#include "AGXG3Resource.h"
#include "IOAccel13EventMachine.h"
#include "IOAccel13Channel.h"
#include "IOAccel13MemoryMap.h"
#endif
#include "AGXG3ParameterBufferBlock.h"
#include <IOKit/IOLib.h>
#include <mach/mach_time.h>
#include <kern/clock.h>
#include <string.h>

OSDefineMetaClassAndStructors(AGXG3ParameterManagement, OSObject)

UInt32 AGXG3ParameterManagement::acquireHardwareID(UInt32 channel)
{
    return static_cast<AGXG3Accelerator *>(owner)->parameterIDs()->acquire(&hardware_binding, channel);
}

AGXG3ParameterManagement *AGXG3ParameterManagement::withConfiguration(IOGraphicsAccelerator2 *owner,
    IOAccelShared2 *shared, IOAccelTask *task, IOAccelEventMachine2 *events,
    const AGXG3ParameterManagementConfiguration *config)
{
    auto *manager = new AGXG3ParameterManagement;
    if (manager && !manager->init(owner, shared, task, events, config)) {
        manager->release();
        return nullptr;
    }
    return manager;
}

void AGXG3ParameterManagement::append(AGXG3ParameterBufferBlock *block)
{
    appendTo(block, last);
}

void AGXG3ParameterManagement::appendTo(AGXG3ParameterBufferBlock *block,
    AGXG3ParameterBufferBlock **&last)
{
    block->setNextBlock(nullptr);
    block->setPreviousLink(last);
    *last = block;
    last = block->nextLink();
}

void AGXG3ParameterManagement::remove(AGXG3ParameterBufferBlock *block)
{
    removeFrom(block, last);
}

void AGXG3ParameterManagement::removeFrom(AGXG3ParameterBufferBlock *block,
    AGXG3ParameterBufferBlock **&last)
{
    auto *next = block->nextBlock();
    if (next && next->previousLink() != block->nextLink())
        panic("Bad tailq elm %p next->prev != elm", block);
    auto **previous = block->previousLink();
    if (*previous != block)
        panic("Bad tailq elm %p prev->next != elm", block);
    if (next)
        next->setPreviousLink(previous);
    else
        last = previous;
    *previous = next;
}

bool AGXG3ParameterManagement::init(IOGraphicsAccelerator2 *accelerator, IOAccelShared2 *client,
    IOAccelTask *clientTask, IOAccelEventMachine2 *eventMachine,
    const AGXG3ParameterManagementConfiguration *config)
{
    if (!OSObject::init())
        return false;
    owner = accelerator;
    shared = client;
    task = clientTask;
    events = eventMachine;
    minimum_blocks = config->minimum_blocks;
    maximum_blocks = config->maximum_blocks;
    never_memless_blocks = config->never_memless_blocks;
    capacity = config->resources.capacity;
    frame_count = config->resources.frames;
    statistics = config->statistics;
    adaptive_memless = config->adaptive_memless;
    ever_memless_blocks = never_memless_blocks + ((maximum_blocks-never_memless_blocks) >> 1);
    resize_time = mach_absolute_time();
    last_submit_time = mach_absolute_time();
    mutex = IOLockAlloc();
    if (!mutex)
        return false;
    frame_waits = static_cast<AGXG3ContextWaitList *>(IOMalloc(64ULL*frame_count));
    if (!frame_waits)
        return false;
    for (UInt32 i = 0; i < frame_count; ++i)
        events->initializeEvents(&frame_waits[i]);
    events->initializeEvents(&pending);
    AGXG3ParameterBufferPoolConfiguration poolConfig = {
        events, capacity, config->resources.cache_mode, nullptr, 0, config->resources.force_address_bit31
    };
    if (!pool.init(&poolConfig))
        return false;
    if (!resources.initStorage(owner, shared, &config->resources))
        return false;
    pool.setPageLists(resources.pageListsCPU(), resources.pageListsGPU());
    for (UInt32 i = 0; i < minimum_blocks; ++i) {
        auto *block = pool.createBlock();
        if (!block)
            return false;
        append(block);
        active_bytes += 0x20000;
    }
    if (!resources.initFrameBacking())
        return false;
    updateCurrentStatistics();
    resources.resetRecords(maximum_blocks, never_memless_blocks);
    static_cast<AGXG3Accelerator *>(owner)->parameterRegistry()->insert(this);
    return true;
}

void AGXG3ParameterManagement::updateCurrentStatistics()
{
    if (statistics->lock)
        IOLockLock(statistics->lock);
    statistics->current_bytes = active_bytes;
    if (statistics->lock)
        IOLockUnlock(statistics->lock);
}

UInt8 AGXG3ParameterManagement::changes(UInt32 *shrinkMETA, UInt32 *growthMETA, UInt32 *oldTailMETA) const
{
    *shrinkMETA = shrink_meta;
    *growthMETA = growth_meta;
    *oldTailMETA = old_tail_meta;
    return dirty;
}

void AGXG3ParameterManagement::didSubmit()
{
    dirty = 0;
    growth_meta = shrink_meta = old_tail_meta = 0;
    last_submit_time = mach_absolute_time();
}

void AGXG3ParameterManagement::completeSubmission()
{
    IOLockLock(mutex);
    mapping.complete();
    const AGXG3ParameterBufferResources::Kind kinds[] = {
        AGXG3ParameterBufferResources::Lookup,
        AGXG3ParameterBufferResources::PageLists,
        AGXG3ParameterBufferResources::FrameBacking};
    for (auto kind : kinds) {
        auto *resource = resources.resource(kind);
        if (resource->useCount())
            resource->complete();
    }
    IOLockUnlock(mutex);
}

void AGXG3ParameterManagement::advanceFrame()
{
    frame_index = (frame_index+1) % frame_count;
}

void AGXG3ParameterManagement::captureFrameEvents(AGXG3ContextWaitList *waits) const
{
    events->mergeEvents(&frame_waits[frame_index], waits);
}

void AGXG3ParameterManagement::captureLookupEvents(AGXG3ContextWaitList *waits) const
{
    auto *metadata = reinterpret_cast<const AGXG3ContextWaitList *>(
        resources.resource(AGXG3ParameterBufferResources::Lookup)->metadataAddress(dirty == 1));
    events->mergeEvents(metadata, waits);
}

void AGXG3ParameterManagement::recordFrameEvents(IOAccelChannel2 *channel)
{
    channel->includeEvent(&frame_waits[frame_index]);
    channel->includeEvent(&pending);
#if !AGX_IOGPU_FAMILY
    channel->includeEvent(mapping.memoryMap()->eventWaits());
#endif
}

void AGXG3ParameterManagement::beginChannelUse(IOAccelChannel2 *channel, bool write)
{
    resources.resource(AGXG3ParameterBufferResources::PageLists)->beginChannelUse(channel, write);
    resources.resource(AGXG3ParameterBufferResources::FrameBacking)->beginChannelUse(channel, write);
    resources.resource(AGXG3ParameterBufferResources::Lookup)->beginChannelUse(channel, write && dirty == 1);
}

void AGXG3ParameterManagement::endChannelUse(IOAccelChannel2 *channel)
{
    resources.resource(AGXG3ParameterBufferResources::Lookup)->endChannelUse(channel);
    resources.resource(AGXG3ParameterBufferResources::FrameBacking)->endChannelUse(channel);
    resources.resource(AGXG3ParameterBufferResources::PageLists)->endChannelUse(channel);
    recordFrameEvents(channel);
}

void AGXG3ParameterManagement::bindTAWork(AGXG3TAWork *work) const
{
    auto *bytes = reinterpret_cast<UInt8 *>(work);
    UInt32 changes[3];
    UInt8 state = this->changes(changes, changes+1, changes+2);
    memcpy(bytes+584, changes, sizeof(changes));
    bytes[596] = state;
    auto *current = currentFrame();
    const UInt64 addresses[] = {resources.frameStateGPU(), currentFrameGPU(),
        current->tile_gpu, current->raster_gpu, current->common_gpu};
    memcpy(bytes+544, addresses, sizeof(addresses));
}

void AGXG3ParameterManagement::bindRenderWork(AGXG3RenderWork *work) const
{
    auto *bytes = reinterpret_cast<UInt8 *>(work);
    auto *current = currentFrame();
    const UInt64 addresses[] = {resources.frameStateGPU(), currentFrameGPU(),
        current->tile_gpu, current->raster_gpu, current->common_gpu};
    memcpy(bytes+1064, addresses, sizeof(addresses));
    auto *counters = resources.pageStateCPU();
    memcpy(bytes+1104, &counters, sizeof(counters));
}

#if !AGX_IOGPU_FAMILY
void AGXG3ParameterManagement::reportMemory(void *report, UInt32 processID)
{
    IOLockLock(mutex);
    if (mapping.memoryMap())
        agxg3_ioaccel_report_process_memory(report, mapping.memoryMap()->memoryObject(), processID);
    IOLockUnlock(mutex);
}

#endif

void AGXG3ParameterManagement::resetParameterState()
{
    bool locked = !deferred_reset && IOLockTryLock(mutex);
    if (deferred_reset || locked) {
        if (growing_first)
            panic("AGXG3ParameterManagement::resetParameterState: TAILQ_EMPTY(&fPageListGrow)");
        resources.resetRecords(maximum_blocks, never_memless_blocks);
        dirty = 1;
        if (locked)
            IOLockUnlock(mutex);
    } else {
        deferred_reset = true;
    }
}

bool AGXG3ParameterManagement::update(UInt32 requestedBytes)
{
    IOLockLock(mutex);
    if (deferred_reset) {
        resetParameterState();
        deferred_reset = false;
    }
    UInt64 now = mach_absolute_time();
    UInt32 *counters = resources.pageStateCPU()+16;
    if (counters[8] != 1 && dirty == 0 && now-last_sample_time >= 0x3d0901) {
        UInt32 counter0 = counters[0], counter1 = counters[1], counter3 = counters[3];
        counters[8] = 1;
        last_sample_time = now;
        UInt32 currentBlocks = UInt32((UInt64(active_bytes) >> 12)/32);
        if (adaptive_memless) {
            bool adjust = false;
            if (adaptive_bytes > requestedBytes) {
                ++decrease_count;
                if (decrease_count >= 129) {
                    decrease_count = 0;
                    adjust = true;
                }
            } else {
                decrease_count = 0;
                adjust = adaptive_bytes < requestedBytes;
            }
            if (adjust) {
                UInt32 bound = prepared_blocks ? ever_memless_blocks : never_memless_blocks;
                UInt32 rounded = UInt32(requestedBytes+0x1ffff) >> 17;
                adaptive_blocks = rounded < bound ? rounded : bound;
                adaptive_bytes = adaptive_blocks << 17;
            }
        }
        UInt32 bytes = counter0 << 12;
        if (statistics->lock)
            IOLockLock(statistics->lock);
        if (statistics->peak_bytes <= bytes)
            statistics->peak_bytes = bytes;
        if (statistics->lock)
            IOLockUnlock(statistics->lock);
        UInt32 desiredPages = UInt64(32)+counter1 > UInt32(3*counter0) ?
            UInt32(32+UInt64(counter1)) : UInt32(3*counter0);
        UInt32 desired = UInt32(((UInt64(32)+desiredPages-1) & -UInt64(32))/32);
        UInt32 minimum = minimum_blocks > adaptive_blocks ? minimum_blocks : adaptive_blocks;
        if (minimum >= desired)
            desired = minimum;
        UInt32 needed = desired-currentBlocks;
        if (desired <= currentBlocks)
            needed = counter3 > 7 ? 8 : counter3;
        if (needed) {
            UInt32 bound = prepared_blocks ? ever_memless_blocks : never_memless_blocks;
            UInt32 limit = bound << 17;
            AGXG3ParameterBufferBlockPhysical *batch = nullptr;
            UInt32 created = 0;
            while (active_bytes < limit && created < needed) {
                auto *block = pool.createBlock();
                if (!block)
                    break;
                if (!created) {
                    growth_meta = block->pageListMeta();
                    dirty = 2;
                    batch = block;
                }
                appendTo(block, growing_last);
                active_bytes += 0x20000;
                ++created;
            }
            if (batch) {
                auto *block = static_cast<AGXG3ParameterBufferBlock *>(batch);
                while (block->nextBlock()) {
                    block->pageList()[0] = block->nextBlock()->pageListMeta();
                    block = block->nextBlock();
                }
                block->pageList()[0] = 0;
            }
            if (active_bytes < (adaptive_blocks << 17)) {
                UInt32 rounded = UInt32(active_bytes+0x1ffff) >> 17;
                adaptive_blocks = rounded < bound ? rounded : bound;
                adaptive_bytes = adaptive_blocks << 17;
            }
            updateCurrentStatistics();
        }
        if (recent_peak < active_bytes)
            recent_peak = active_bytes;
    }
    bool result = prepare();
    if (dirty && events->retireEvents(&pending)) {
        resources.buildLookup(first, active_bytes);
        dirty = 0;
        growth_meta = shrink_meta = old_tail_meta = 0;
        releaseRetired();
    }
    IOLockUnlock(mutex);
    return result;
}

bool AGXG3ParameterManagement::shrink(UInt64 now)
{
    UInt64 tenSeconds = 0, oneSecond = 0;
    nanoseconds_to_absolutetime(10000000000ULL, &tenSeconds);
    nanoseconds_to_absolutetime(1000000000ULL, &oneSecond);
    IOLockLock(mutex);
    if (deferred_reset) {
        resetParameterState();
        deferred_reset = false;
    }
    if (prepared_count) {
        IOLockUnlock(mutex);
        return true;
    }
    UInt32 ready = events->retireEvents(&pending);
    UInt64 demand = (recent_peak + 4*smoothed_peak)/5;
    if (demand < recent_peak)
        demand = recent_peak;
    recent_peak = 0;
    smoothed_peak = demand;
    UInt32 count;
    bool result;
    if (ready && now-last_submit_time >= tenSeconds) {
        for (auto *block = first; block; block = block->nextBlock())
            block->setPurgeable(4);
        purged = true;
        adaptive_blocks = adaptive_bytes = decrease_count = 0;
        count = (active_bytes >> 17)-minimum_blocks;
        result = false;
    } else {
        if (now-resize_time < oneSecond) {
            IOLockUnlock(mutex);
            return true;
        }
        count = demand < (UInt64(active_bytes) >> 2);
        result = true;
    }
    if (!count) {
        IOLockUnlock(mutex);
        return result;
    }
    if (ready & 1)
        mapping.free();
    for (UInt32 i = 0; i < count; ++i) {
        UInt32 minimum = minimum_blocks > adaptive_blocks ? minimum_blocks : adaptive_blocks;
        if (active_bytes <= (minimum << 17))
            break;
        struct Head { AGXG3ParameterBufferBlock *first; AGXG3ParameterBufferBlock **last; };
        auto *block = *reinterpret_cast<const Head *>(last)->last;
        remove(block);
        active_bytes -= 0x20000;
        dirty = 1;
        shrink_meta = block->pageListMeta();
        appendTo(block, retired_last);
        pool.destroyBlock(static_cast<AGXG3ParameterBufferBlockPhysical *>(block));
    }
    if (dirty == 1) {
        updateCurrentStatistics();
        resize_time = now;
    }
    IOLockUnlock(mutex);
    return result;
}

void AGXG3ParameterManagement::mergeGrowing()
{
    auto *block = growing_first;
    while (block) {
        auto *next = block->nextBlock();
        removeFrom(block, growing_last);
        append(block);
        block = next;
    }
}

void AGXG3ParameterManagement::releaseRetired()
{
    auto *block = retired_first;
    while (block) {
        auto *next = block->nextBlock();
        removeFrom(block, retired_last);
        pool.returnIndex(static_cast<AGXG3ParameterBufferBlockPhysical *>(block), &pending);
        block = next;
    }
}

UInt32 AGXG3ParameterManagement::immediateHeadMETA() const
{
    return first_immediate ? first_immediate->pageListMeta() : 0;
}

UInt32 AGXG3ParameterManagement::growImmediately()
{
    IOLockLock(mutex);
    UInt32 target = prepared_count + 10;
    if (target >= capacity)
        target = capacity;
    if (!prepared_blocks) {
        prepared_blocks = static_cast<AGXG3ParameterBufferBlockPhysical **>(IOMalloc(8ULL*capacity));
        if (!prepared_blocks) {
            IOLockUnlock(mutex);
            return 0;
        }
        bzero(prepared_blocks, 8ULL*capacity);
    }
    first_immediate = nullptr;
    previous_tail_meta = 0;
    AGXG3ParameterBufferBlockPhysical *previous = nullptr;
    for (UInt32 slot = prepared_count; slot < target; ++slot) {
        if (active_bytes == (maximum_blocks << 17) || pool.descriptorCount() == capacity)
            break;
        auto *block = pool.createBlock();
        if (!block)
            break;
        if (previous) {
            previous->pageList()[0] = block->pageListMeta();
        } else {
            first_immediate = block;
            struct Head { AGXG3ParameterBufferBlock *first; AGXG3ParameterBufferBlock **last; };
            auto *tail = *reinterpret_cast<const Head *>(last)->last;
            previous_tail_meta = tail->pageListMeta();
        }
        prepared_blocks[slot] = block;
        if (!block->prepare())
            panic("Failed to prepare block backing in AGXG3ParameterManagement::growImmediately()");
        ++prepared_count;
        block->writePhysicalPages(block->pageList(), true);
        append(block);
        active_bytes += 0x20000;
        previous = block;
    }
    if (previous)
        previous->pageList()[0] = 0;
    UInt32 head = immediateHeadMETA();
    IOLockUnlock(mutex);
    return head;
}

bool AGXG3ParameterManagement::prepare()
{
    auto *state = resource(AGXG3ParameterBufferResources::FrameState);
    auto *lookup = resource(AGXG3ParameterBufferResources::Lookup);
    auto *pages = resource(AGXG3ParameterBufferResources::PageLists);
    auto *backing = resource(AGXG3ParameterBufferResources::FrameBacking);
    if (!state->useCount() && !state->prepare())
        goto failed;
    {
        bool lookupChanged = lookup->mappingChanged();
        if (!lookup->prepare())
            goto failed;
        bool pageListsChanged = state->mappingChanged() || pages->mappingChanged();
        if (!pages->prepare())
            goto undoLookup;
        bool backingChanged = backing->mappingChanged();
        if (!backing->prepare())
            goto undoPages;
        if (purged) {
            for (auto *block = first; block; block = block->nextBlock())
                block->setPurgeable(2);
            purged = false;
        }
        bool blocksChanged = mapping.requiresPageList();
        if (!mapping.prepare(owner, task, pool.descriptors(), pool.descriptorCount(), dirty == 2 || prepared_count))
            goto undoBacking;
        for (UInt32 i = 0; i < prepared_count; ++i) {
            prepared_blocks[i]->complete();
            prepared_blocks[i] = nullptr;
        }
        prepared_count = 0;
        for (auto *block = first; block; block = block->nextBlock()) {
            auto *physical = static_cast<AGXG3ParameterBufferBlockPhysical *>(block);
            if (!physical->writePhysicalPages(physical->pageList(), blocksChanged)) {
                mapping.complete();
                mapping.free();
                goto undoBacking;
            }
        }
        {
            bool moved = false;
            auto *block = growing_first;
            while (block) {
                auto *next = block->nextBlock();
                if (!moved) {
                    struct Head { AGXG3ParameterBufferBlock *first; AGXG3ParameterBufferBlock **last; };
                    old_tail_meta = (*reinterpret_cast<const Head *>(last)->last)->pageListMeta();
                }
                removeFrom(block, growing_last);
                append(block);
                moved = true;
                auto *physical = static_cast<AGXG3ParameterBufferBlockPhysical *>(block);
                if (!physical->writePhysicalPages(physical->pageList(), true)) {
                    mapping.complete();
                    mapping.free();
                    goto undoBacking;
                }
                block = next;
            }
        }
        if (lookupChanged || pageListsChanged || backingChanged || blocksChanged)
            dirty = 1;
        return true;
    }
undoBacking:
    backing->complete();
undoPages:
    pages->complete();
undoLookup:
    lookup->complete();
failed:
    mergeGrowing();
    dirty = 1;
    growth_meta = shrink_meta = 0;
    IOLog("AGXG3ParameterManagement::prepare: Failed to prepare parameter buffer\n");
    return false;
}

void AGXG3ParameterManagement::free()
{
    if (hardware_binding.id != 127)
        static_cast<AGXG3Accelerator *>(owner)->parameterIDs()->release(&hardware_binding);
    if (service_link.tqe_prev)
        static_cast<AGXG3Accelerator *>(owner)->parameterRegistry()->remove(this);
    for (UInt32 i = 0; i < prepared_count; ++i) {
        prepared_blocks[i]->complete();
        prepared_blocks[i] = nullptr;
    }
    prepared_count = 0;
    if (prepared_blocks) {
        IOFree(prepared_blocks, 8ULL*capacity);
        prepared_blocks = nullptr;
    }
    auto *block = first;
    while (block) {
        auto *next = block->nextBlock();
        remove(block);
        auto *physical = static_cast<AGXG3ParameterBufferBlockPhysical *>(block);
        pool.destroyBlock(physical);
        pool.returnIndex(physical, &pending);
        block = next;
    }
    releaseRetired();
    pool.free();
    if (mutex) {
        IOLockFree(mutex);
        mutex = nullptr;
    }
    resources.free();
    if (frame_waits) {
        IOFree(frame_waits, 64ULL*frame_count);
        frame_waits = nullptr;
    }
    mapping.free();
    OSObject::free();
}

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wgnu-offsetof-extensions"
AGXG3ParameterManagement *AGXG3ParameterManagement::fromHardwareBinding(AGXG3ParameterIDBinding *binding)
{
    return binding ? reinterpret_cast<AGXG3ParameterManagement *>(reinterpret_cast<UInt8 *>(binding)
        - __builtin_offsetof(AGXG3ParameterManagement, hardware_binding)) : nullptr;
}
#pragma clang diagnostic pop
