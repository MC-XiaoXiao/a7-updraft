#include "AGXG3AllocationList.h"
#include "IOAccel13Shared.h"
#include "IOAccel13Channel.h"
#include "IOAccel13EventMachine.h"
#include "AGXG3Resource.h"
#include <IOKit/IOLib.h>

OSDefineMetaClassAndStructors(AGXG3AllocationList, OSObject)

void AGXG3AllocationList::beginChannelUse(IOAccelChannel2 *channel,
    UInt32 readBit, IOAccelEventMachine2 *machine, AGXG3ContextWaitList *commandWaits)
{
    const auto &writes = access_lists[readBit + 1];
    for (UInt64 i = 0; i < writes.count; ++i) {
        auto *resource = writes.resources[i];
        machine->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(resource->metadataAddress(true)),
                             commandWaits);
        resource->beginChannelUse(channel, 1);
        resource->dirtyLevel(0, 0);
    }
    const auto &reads = access_lists[readBit];
    for (UInt64 i = 0; i < reads.count; ++i) {
        if (reads.resources[i]->getBackingResource()->requiresReadDependency())
            machine->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(reads.resources[i]->metadataAddress(false)),
                                 commandWaits);
        reads.resources[i]->beginChannelUse(channel, 0);
    }
}

void AGXG3AllocationList::collectBackingDependencies(UInt32 readBit,
    IOAccelEventMachine2 *machine, AGXG3ContextWaitList *waits)
{
    for (UInt32 bit = readBit; bit != readBit + 2; ++bit) {
        const auto &bucket = access_lists[bit];
        for (UInt64 i = 0; i < bucket.count; ++i)
            machine->mergeEvents(static_cast<AGXG3Resource *>(bucket.resources[i]->getBackingResource())->useEvents(), waits);
    }
}

void AGXG3AllocationList::collectRenderDependencies(IOAccelChannel2 *channel,
    IOAccelEventMachine2 *machine, AGXG3ContextWaitList *commandWaits,
    AGXG3ContextWaitList *backingWaits)
{
    const auto &writes = access_lists[3];
    for (UInt64 i = 0; i < writes.count; ++i) {
        auto *resource = writes.resources[i];
        machine->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(resource->metadataAddress(true)), commandWaits);
        resource->beginChannelUse(channel, 1);
        resource->dirtyLevel(0, 0);
        machine->mergeEvents(static_cast<AGXG3Resource *>(resource->getBackingResource())->useEvents(), backingWaits);
    }
    const auto &reads = access_lists[2];
    for (UInt64 i = 0; i < reads.count; ++i) {
        auto *resource = reads.resources[i];
        if (resource->getBackingResource()->requiresReadDependency())
            machine->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(resource->metadataAddress(false)), commandWaits);
        resource->beginChannelUse(channel, 0);
        machine->mergeEvents(static_cast<AGXG3Resource *>(resource->getBackingResource())->useEvents(), backingWaits);
    }
}

void AGXG3AllocationList::endChannelUse(IOAccelChannel2 *channel, UInt32 readBit)
{
    const auto &reads = access_lists[readBit];
    for (UInt64 i = 0; i < reads.count; ++i) {
        reads.resources[i]->endChannelUse(channel);
    }
    const auto &writes = access_lists[readBit + 1];
    for (UInt64 i = 0; i < writes.count; ++i) {
        writes.resources[i]->endChannelUse(channel);
    }
}

void AGXG3AllocationList::recordRenderEvents(IOAccelChannel2 *render, IOAccelChannel2 *tiler)
{
    const auto &reads = access_lists[2];
    for (UInt64 i = 0; i < reads.count; ++i) {
        reads.resources[i]->endChannelUse(render);
        tiler->includeEvent(static_cast<AGXG3Resource *>(reads.resources[i]->getBackingResource())->useEvents());
    }
    const auto &writes = access_lists[3];
    for (UInt64 i = 0; i < writes.count; ++i) {
        writes.resources[i]->endChannelUse(render);
        tiler->includeEvent(static_cast<AGXG3Resource *>(writes.resources[i]->getBackingResource())->useEvents());
        tiler->includeEvent(static_cast<AGXG3Resource *>(writes.resources[i]->getBackingResource())->writeEvents());
    }
}

void AGXG3AllocationList::mergeRenderEvents(IOAccelChannel2 *channel,
    IOAccelEventMachine2 *machine, const AGXG3ContextWaitList *backingWaits)
{
    const auto &reads = access_lists[2];
    for (UInt64 i = 0; i < reads.count; ++i) {
        machine->mergeEvents(backingWaits,
            static_cast<AGXG3Resource *>(reads.resources[i]->getBackingResource())->useEvents());
        reads.resources[i]->endChannelUse(channel);
    }
    const auto &writes = access_lists[3];
    for (UInt64 i = 0; i < writes.count; ++i) {
        machine->mergeEvents(backingWaits,
            static_cast<AGXG3Resource *>(writes.resources[i]->getBackingResource())->useEvents());
        machine->mergeEvents(backingWaits,
            static_cast<AGXG3Resource *>(writes.resources[i]->getBackingResource())->writeEvents());
        writes.resources[i]->endChannelUse(channel);
    }
}

AGXG3AllocationList *AGXG3AllocationList::create() { return new AGXG3AllocationList; }

void AGXG3AllocationList::initWithAllocationList(IOAccelShared2 *shared,
    const AGXG3AllocationReference *entries, UInt32 count, SInt32 *error, UInt32 *detail)
{
    if (!OSObject::init()) {
        *error = -1;
        *detail = 3;
        return;
    }
    retained.count = 0;
    retained.capacity = count;
    retained.resources = static_cast<IOAccelResource2 **>(IOMalloc(UInt64(count)*8));
    if (!retained.resources) {
        *error = -1;
        *detail = 4;
        return;
    }
    for (auto &bucket : access_lists) {
        bucket.count = 0;
        bucket.capacity = retained.capacity;
        bucket.resources = static_cast<IOAccelResource2 **>(IOMalloc(bucket.capacity*8));
        if (!bucket.resources) {
            *error = -1;
            *detail = 4;
            return;
        }
    }
    for (UInt32 i = 0; i < count; ++i) {
        UInt16 flags = entries[i].access;
        IOAccelResource2 *resource;
        if (!shared->lookupResource(entries[i].handle, &resource)) {
            *error = -1;
            *detail = 5;
            return;
        }
        UInt32 writes = flags & 0x2a;
        if (writes) {
            if ((flags & (writes >> 1)) == 0 || ((writes-1) & writes) != 0) {
                IOLog("AGXG3AllocationList: Corrupted read and write flags\n");
                *error = -1;
                *detail = 6;
                return;
            }
        } else if ((flags & 0x15) == 0) {
            IOLog("AGXG3AllocationList: Corrupted flags, no read or write found\n");
            *error = -1;
            *detail = 7;
            return;
        }
        for (UInt32 bits = flags & 0x3f; bits;) {
            unsigned bit = 31 - __builtin_clz(bits);
            auto &bucket = access_lists[bit];
            bucket.resources[bucket.count++] = resource;
            bits &= ~(UInt32(1) << bit);
        }
        retained.resources[retained.count++] = resource;
        resource->retain();
        resource->releaseClientReference(shared);
    }
}

bool AGXG3AllocationList::prepare()
{
    UInt64 prepared = 0;
    while (prepared < retained.count) {
        if (!retained.resources[prepared]->prepare())
            break;
        ++prepared;
    }
    if (prepared == retained.count)
        return true;
    for (UInt32 i = 0; i < UInt32(prepared); ++i)
        retained.resources[i]->complete();
    return false;
}

void AGXG3AllocationList::complete()
{
    for (UInt64 i = 0; i < retained.count; ++i)
        retained.resources[i]->complete();
}

void AGXG3AllocationList::free()
{
    for (auto &bucket : access_lists)
        if (bucket.resources)
            IOFree(bucket.resources, bucket.capacity*8);
    if (retained.resources) {
        for (UInt64 i = 0; i < retained.count; ++i)
            retained.resources[i]->release();
        IOFree(retained.resources, retained.capacity*8);
    }
    OSObject::free();
}
