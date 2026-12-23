#include "AGXG3SegmentResourceList.h"
#include "AGXG3Resource.h"
#include "IOAccel13Channel.h"
#include "IOAccel13EventMachine.h"
#include "IOAccel13Shared.h"
#include <IOKit/IOLib.h>

OSDefineMetaClassAndStructors(AGXG3SegmentResourceList,IOAccelSegmentResourceList)

void AGXG3SegmentResourceList::collectTADependencies(IOAccelEventMachine2 *events,
    AGXG3ContextWaitList *waits)
{
    AGXG3ContextWaitList resources;
    events->initializeEvents(&resources);
    for (UInt64 i=0;i<access_lists[1].count;++i) {
        auto r=access_lists[1].resources[i];
        events->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(r->metadataAddress(true)),&resources);
    }
    for (UInt64 i=0;i<access_lists[0].count;++i) {
        auto r=access_lists[0].resources[i];
        if (r->getBackingResource()->requiresReadDependency())
            events->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(r->metadataAddress(false)),&resources);
    }
    events->mergeEvents(&resources,waits);
}

void AGXG3SegmentResourceList::collectRenderAliases(IOAccelEventMachine2 *events,
    AGXG3ContextWaitList *waits)
{
    AGXG3ContextWaitList resources;
    events->initializeEvents(&resources);
    for (UInt64 i=0;i<access_lists[2].count;++i) {
        auto r=static_cast<AGXG3Resource *>(access_lists[2].resources[i]->getBackingResource());
        if (r->requiresReadDependency())
            events->mergeEvents(r->writeEvents(),&resources);
    }
    for (UInt64 i=0;i<access_lists[3].count;++i)
        events->mergeEvents(static_cast<AGXG3Resource *>(
            access_lists[3].resources[i]->getBackingResource())->useEvents(),&resources);
    events->mergeEvents(&resources,waits);
}

void AGXG3SegmentResourceList::recordTAEvents(IOAccelChannel2 *channel)
{
    for (UInt64 i=0;i<access_lists[1].count;++i) {
        auto r=access_lists[1].resources[i];
        r->beginChannelUse(channel,1);r->dirtyLevel(0,0);r->endChannelUse(channel);
    }
    for (UInt64 i=0;i<access_lists[0].count;++i) {
        auto r=access_lists[0].resources[i];
        r->beginChannelUse(channel,0);r->endChannelUse(channel);
    }
}

void AGXG3SegmentResourceList::collectRenderDependencies(IOAccelEventMachine2 *events,
    AGXG3ContextWaitList *waits, AGXG3ContextWaitList *backing, bool standalone)
{
    AGXG3ContextWaitList resources;
    events->initializeEvents(&resources);
    for (UInt64 i=0;i<access_lists[3].count;++i) {
        auto r=access_lists[3].resources[i];
        events->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(r->metadataAddress(true)),&resources);
        if (standalone)
            events->mergeEvents(static_cast<AGXG3Resource *>(r->getBackingResource())->useEvents(),backing);
    }
    for (UInt64 i=0;i<access_lists[2].count;++i) {
        auto r=access_lists[2].resources[i];
        auto b=static_cast<AGXG3Resource *>(r->getBackingResource());
        if (b->requiresReadDependency()) {
            events->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(r->metadataAddress(false)),&resources);
            if (standalone)
                events->mergeEvents(b->writeEvents(),backing);
        }
    }
    events->mergeEvents(&resources,waits);
}

void AGXG3SegmentResourceList::recordCombinedRenderEvents(IOAccelChannel2 *render,
    IOAccelChannel2 *tiler)
{
    for (UInt64 i=0;i<access_lists[3].count;++i) {
        auto r=access_lists[3].resources[i];
        r->beginChannelUse(render,1);r->dirtyLevel(0,0);r->endChannelUse(render);
        auto b=static_cast<AGXG3Resource *>(r->getBackingResource());
        tiler->includeEvent(b->writeEvents());tiler->includeEvent(b->useEvents());
    }
    for (UInt64 i=0;i<access_lists[2].count;++i) {
        auto r=access_lists[2].resources[i];
        r->beginChannelUse(render,0);r->endChannelUse(render);
        tiler->includeEvent(static_cast<AGXG3Resource *>(r->getBackingResource())->useEvents());
    }
}

void AGXG3SegmentResourceList::recordStandaloneRenderEvents(IOAccelChannel2 *render,
    IOAccelEventMachine2 *events, const AGXG3ContextWaitList *backing,
    const AGXG3ContextWaitList *tiler)
{
    for (UInt64 i=0;i<access_lists[3].count;++i) {
        auto r=access_lists[3].resources[i];
        r->beginChannelUse(render,1);r->dirtyLevel(0,0);
        auto b=static_cast<AGXG3Resource *>(r->getBackingResource());
        events->mergeEvents(backing,b->useEvents());events->mergeEvents(backing,b->writeEvents());
        events->mergeEvents(tiler,b->useEvents());events->mergeEvents(tiler,b->writeEvents());
        r->endChannelUse(render);
    }
    for (UInt64 i=0;i<access_lists[2].count;++i) {
        auto r=access_lists[2].resources[i];
        r->beginChannelUse(render,0);
        auto b=static_cast<AGXG3Resource *>(r->getBackingResource());
        if (b->requiresReadDependency())
            events->mergeEvents(backing,b->useEvents());
        r->endChannelUse(render);
        events->mergeEvents(tiler,b->useEvents());
    }
}

void AGXG3SegmentResourceList::collectComputeDependencies(IOAccelEventMachine2 *events,
    AGXG3ContextWaitList *commands, AGXG3ContextWaitList *backing)
{
    for (UInt64 i = 0; i < access_lists[1].count; ++i) {
        auto r = access_lists[1].resources[i];
        events->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(r->metadataAddress(true)), commands);
        events->mergeEvents(static_cast<AGXG3Resource *>(r->getBackingResource())->useEvents(), backing);
    }
    for (UInt64 i = 0; i < access_lists[0].count; ++i) {
        auto r = access_lists[0].resources[i];
        auto resource = static_cast<AGXG3Resource *>(r->getBackingResource());
        if (resource->requiresReadDependency()) {
            events->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(r->metadataAddress(false)), commands);
            events->mergeEvents(resource->writeEvents(), backing);
        }
    }
}

void AGXG3SegmentResourceList::recordComputeEvents(IOAccelChannel2 *channel,
    IOAccelEventMachine2 *events, const AGXG3ContextWaitList *backing, bool serializeResources)
{
    for (UInt64 i = 0; i < access_lists[1].count; ++i) {
        auto r = access_lists[1].resources[i];
        r->beginChannelUse(channel, 1);
        r->dirtyLevel(0, 0);
        r->endChannelUse(channel);
        auto resource = static_cast<AGXG3Resource *>(r->getBackingResource());
        if (serializeResources) {
            channel->includeEvent(resource->writeEvents());
            channel->includeEvent(resource->useEvents());
        } else {
            events->mergeEvents(backing, resource->useEvents());
            events->mergeEvents(backing, resource->writeEvents());
        }
    }
    for (UInt64 i = 0; i < access_lists[0].count; ++i) {
        auto r = access_lists[0].resources[i];
        r->beginChannelUse(channel, 0);
        r->endChannelUse(channel);
        auto resource = static_cast<AGXG3Resource *>(r->getBackingResource());
        if (serializeResources)
            channel->includeEvent(resource->useEvents());
        else
            events->mergeEvents(backing, resource->useEvents());
    }
}

namespace {
// Retained13 packet-memory interface consumed by native segment init18:
// bytes15, unlock16, length17. The family queue owns this opaque object.
void **memoryMethods(IOAccelSegmentListMemory13 *memory)
{
    return *reinterpret_cast<void ***>(memory);
}
void unlockMemory(IOAccelSegmentListMemory13 *memory)
{
    reinterpret_cast<void (*)(IOAccelSegmentListMemory13 *)>(memoryMethods(memory)[16])(memory);
}
}

AGXG3SegmentResourceList *AGXG3SegmentResourceList::withSharedResourceList(IOAccelShared2 *shared,
    const IOAccelResourceGroupList13 *groups, IOAccelSegmentListMemory13 *memory)
{
    auto list = new AGXG3SegmentResourceList;
    if (list && !list->initWithSharedResourceList(shared,groups,memory)) {
        list->release();
        list = nullptr;
    }
    return list;
}

bool AGXG3SegmentResourceList::initWithSharedResourceList(IOAccelShared2 *shared,
    const IOAccelResourceGroupList13 *groups, IOAccelSegmentListMemory13 *memory)
{
    UInt64 length = reinterpret_cast<UInt64 (*)(IOAccelSegmentListMemory13 *)>(
        memoryMethods(memory)[17])(memory);
    auto bytes = reinterpret_cast<UInt8 *(*)(IOAccelSegmentListMemory13 *)>(
        memoryMethods(memory)[15])(memory);
    UInt32 count = groups->group_count;
    if (UInt64(reinterpret_cast<uintptr_t>(bytes))+length <
        UInt64(reinterpret_cast<uintptr_t>(groups))+24+UInt64(88)*count) {
        IOLog("AGXG3SegmentResourceList: resource group count is not within bounds\n");
        goto failed;
    }
    prepared.count = 0;
    prepared.capacity = UInt32(6*count);
    if (prepared.capacity) {
        prepared.resources = static_cast<IOAccelResource2 **>(IOMalloc(8*prepared.capacity));
        if (!prepared.resources)
            goto failed;
        for (auto &bucket : access_lists) {
            bucket.count = 0;
            bucket.capacity = prepared.capacity;
            bucket.resources = static_cast<IOAccelResource2 **>(IOMalloc(8*bucket.capacity));
            if (!bucket.resources)
                goto failed;
        }
    }
    for (UInt32 i = 0; i < count; ++i) {
        const auto &group = groups->groups[i];
        if (group.count > 6) {
            IOLog("AGXG3SegmentResourceList: invalid group resource count %u\n",group.count);
            goto failed;
        }
        for (UInt32 j = 0; j < group.count; ++j) {
            IOAccelResource2 *resource = nullptr;
            if (!shared->lookupResource(group.handles[j],&resource))
                goto failed;
            UInt32 flags = group.access[j], writes = flags&0x2a;
            if (writes) {
                if (!(flags&(writes>>1)) || ((writes-1)&writes)) {
                    IOLog("AGXG3SegmentResourceList: Corrupted read and write flags\n");
                    goto failed;
                }
            } else if (!(flags&0x15)) {
                IOLog("AGXG3SegmentResourceList: Corrupted flags, no read or write found\n");
                goto failed;
            }
            // Original Metal list folds each read+write pair into its write
            // bucket. The separate GL allocation list preserves both bits.
            if ((flags&3)==3) flags &= ~UInt32(1);
            if ((flags&12)==12) flags &= ~UInt32(4);
            if ((flags&48)==48) flags &= ~UInt32(16);
            for (UInt32 bits = flags&63; bits;) {
                unsigned bit = 31-__builtin_clz(bits);
                auto &bucket = access_lists[bit];
                bucket.resources[bucket.count++] = resource;
                bits &= ~(UInt32(1)<<bit);
            }
            prepared.resources[prepared.count++] = resource;
        }
    }
    unlockMemory(memory);
    return true;
failed:
    unlockMemory(memory);
    return false;
}

bool AGXG3SegmentResourceList::prepare()
{
    if (!prepared.count)
        return true;
    UInt64 i = 0;
    while (true) {
        if (!prepared.resources[i]->prepare()) {
            if (prepared.count <= i)
                return true;
            break;
        }
        ++i;
        UInt64 count = prepared.count;
        if (count <= i) {
            if (count <= UInt32(i))
                return true;
            break;
        }
    }
    for (UInt32 j = 0; j < UInt32(i); ++j)
        prepared.resources[j]->complete();
    return false;
}

void AGXG3SegmentResourceList::complete()
{
    if (prepared.count) {
        UInt64 i = 0;
        do {
            prepared.resources[i]->complete();
            ++i;
        } while (prepared.count > i);
        prepared.count = 0;
    }
}

void AGXG3SegmentResourceList::free()
{
    if (prepared.resources)
        IOFree(prepared.resources,8*prepared.capacity);
    for (auto &bucket : access_lists) {
        if (bucket.resources)
            IOFree(bucket.resources,8*bucket.capacity);
    }
    IOAccelSegmentResourceList::free();
}
