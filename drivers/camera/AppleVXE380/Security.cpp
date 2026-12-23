#include "RestoredTypes.h"
#include <IOKit/IOLib.h>
#include <libkern/libkern.h>
#include "VXEAllocator.h"

void *VXE380SecurityCheck::operator new(size_t size) { return vxeAllocate(size); }
void VXE380SecurityCheck::operator delete(void *memory) { vxeFree(memory); }

// 16H88 0xfffffff0086fc7b0; 0xfffffff0086fc8c0 is its constructor thunk.
VXE380SecurityCheck::VXE380SecurityCheck(UInt32 flags) {
    packetCount = start = end = 0;
    extraPacketCount = extraStart = extraEnd = 0;
    clientCount = 0;
    debugFlags = flags;
    for (UInt32 index = 0; index != 4; ++index) {
        clients[index] = nullptr;
        clientIDs[index] = 0xcdcdcdcd;
    }
    mask = 255;
    capacity = 256;
    if (flags & 8)
        printf("H264:: create H264SecurityCheck -> size %d queue_mask 0x%08x\n", 256, 255);
    queue = static_cast<VXE380SecurityPacket *>(IOMalloc(32ULL * capacity));
    extraQueue = static_cast<VXE380SecurityPacket *>(IOMalloc(32ULL * capacity));
    for (UInt64 index = 0; index < capacity; ++index) {
        bzero(&queue[index], 32);
        bzero(&extraQueue[index], 32);
    }
    lock = IOLockAlloc();
}

// 16H88 0xfffffff0086fc8c8
VXE380SecurityCheck::~VXE380SecurityCheck() {
    if (lock) IOLockFree(lock);
    if (queue) IOFree(queue, 32ULL * capacity);
    if (extraQueue) IOFree(extraQueue, 32ULL * capacity);
}

// 16H88 0xfffffff0086fd390
IOReturn VXE380SecurityCheck::addClient(const void *client, UInt32 identifier) {
    IOLockLock(lock);
    IOReturn result;
    if (clientCount <= 3) {
        for (UInt32 index = 0; index != 4; ++index) {
            if (!clients[index]) {
                clients[index] = const_cast<void *>(client);
                clientIDs[index] = identifier;
                break;
            }
        }
        ++clientCount;
        if (debugFlags & 8) printf("H264::AddClient cl %p total clients %d\n", client, clientCount);
        verifyQueue("AddClient");
        result = 0;
    } else {
        printf("H264SecurityCheck WARNING: m_NumberOfClients reached MAX %d\n", clientCount);
        result = kIOReturnNoResources;
    }
    IOLockUnlock(lock);
    return result;
}

// 16H88 0xfffffff0086fd648
IOReturn VXE380SecurityCheck::removeClient(const void *client, UInt32 identifier) {
    IOLockLock(lock);
    IOReturn result = kIOReturnError;
    for (UInt32 index = 0; index != 4; ++index) {
        if (clients[index] == client && clientIDs[index] == identifier) {
            clients[index] = nullptr;
            clientIDs[index] = 0;
            --clientCount;
            if (debugFlags & 8) printf("H264::RemoveClient cl %p total %d\n", client, clientCount);
            result = 0;
            break;
        }
    }
    if (result) printf("H264SecurityCheck ERROR: forClient does not exist\n");
    IOLockUnlock(lock);
    return result;
}

// 16H88 0xfffffff0086fcb6c
bool VXE380SecurityCheck::isRegistered(const void *client, UInt32 identifier, const char *where, bool verbose) {
    for (UInt32 index = 0; index != 4; ++index)
        if (clients[index] == client && clientIDs[index] == identifier) return true;
    if (client && verbose)
        printf("H264SecurityCheck: client not registered %p (ID %d)-> %s\n", client, identifier, where);
    return false;
}

// 16H88 0xfffffff0086fd714
bool VXE380SecurityCheck::checkClient(const void *client, UInt32 identifier, const char *where, bool verbose) {
    IOLockLock(lock);
    bool result = isRegistered(client, identifier, where, verbose);
    IOLockUnlock(lock);
    return result;
}

// 16H88 0xfffffff0086fd780
UInt32 VXE380SecurityCheck::packetsOfType(UInt32 type) {
    UInt32 first = start, last = end;
    UInt32 extraFirst = extraStart, extraLast = extraEnd;
    if (last > first) {
        printf("H264SecurityCheck ERROR: HowManyPacketsInSecurityType m_End (%d) > m_Start (%d)\n", last, first);
        return 0;
    }
    if (extraLast > extraFirst) {
        printf("H264SecurityCheck ERROR: HowManyPacketsInSecurityType m_EndExtra (%d) > m_StartExtra (%d)\n", extraLast, extraFirst);
        return 0;
    }
    UInt32 result = 0;
    for (; last < first; ++last)
        for (UInt32 types = queue[mask & last].types; types; types >>= 4)
            if ((types & 15) == type) ++result;
    for (; extraLast < extraFirst; ++extraLast)
        for (UInt32 types = extraQueue[mask & extraLast].types; types; types >>= 4)
            if ((types & 15) == type) ++result;
    return result;
}

// 16H88 0xfffffff0086fcbe0
void VXE380SecurityCheck::dumpQueue(const char *where) {
    printf("H264:: m_NumberOfClients %d m_FilledSpots %d m_Start %d m_End %d - from %s\n",
           clientCount, packetCount, start, end, where);
    printf("H264:: m_FilledSpotsExtra %d m_StartExtra %d m_EndExtra %d\n", extraPacketCount, extraStart, extraEnd);
    for (UInt32 index = 0; index != 4; ++index)
        if (clients[index]) printf("H264:: m_Clients[%d] = %p ID %d\n", index, clients[index], clientIDs[index]);
    for (UInt32 index = end; index <= start; ++index) {
        const auto &entry = queue[mask & index];
        printf("H264:: m_queue[%d] = client %p counter %d passenger 0x%x pry %d - lock %d\n",
               index, entry.client, entry.frameID, entry.types, entry.sequence, entry.locked);
    }
    for (UInt32 index = extraEnd; index <= extraStart; ++index) {
        const auto &entry = extraQueue[mask & index];
        printf("H264:: m_extraqueue[%d] = client %p counter %d passenger 0x%x pry %d - lock %d\n",
               index, entry.client, entry.frameID, entry.types, entry.sequence, entry.locked);
    }
}

// 16H88 0xfffffff0086fd464
void VXE380SecurityCheck::verifyQueue(const char *where) {
    UInt32 first = start, last = end;
    if (first < last) {
        printf("H264SecurityCheck: m_Start %d < m_End %d -> bad... - %s\n", first, last, where);
        return;
    }
    if (last < first) {
        UInt32 delta = 0;
        do {
            if (last + 1 - first + delta != 0) {
                UInt32 index = last + delta;
                if (queue[mask & index].sequence < queue[mask & (index + 1)].sequence &&
                    (delta != 0 || !queue[mask & index].locked)) {
                    printf("H264SecurityCheck: m_queue[%d & 0x%x].lock == false -> bad... - %s\n", index, mask, where);
                    dumpQueue("DebugVerifyQueue");
                    return;
                }
            }
            ++delta;
        } while (last + delta < first);
        for (UInt32 index = last; index < first; ++index) {
            if (index != last && queue[mask & index].locked) {
                printf("H264SecurityCheck: m_queue[%d & 0x%x].lock != false -> bad... - %s\n", index, mask, where);
                return;
            }
        }
        for (; last < first; ++last) {
            void *client = queue[mask & last].client;
            if (client != clients[0] && client != clients[1] && client != clients[2] && client != clients[3]) {
                printf("H264SecurityCheck: badClient @ m_queue[%d & 0x%x].cl - %s\n", last, mask, where);
                first = start;
            }
        }
    }
}

// 16H88 0xfffffff0086fcd40
UInt32 VXE380SecurityCheck::enqueueExtra(const void *client, UInt32 identifier, UInt32 counter, UInt32 passengers, UInt32 priority) {
    IOLockLock(lock);
    UInt32 result = ~0U;
    UInt32 reversed = 0;
    if (!isRegistered(client, identifier, "EnqueueExtra", true)) {
        printf("H264SecurityCheck ERROR: EnqueueExtra forClient %p not recognized: DROPPING passenger. counter %d FamilyTravel 0x%x\n",
               client, counter, passengers);
        goto error;
    }
    if (extraPacketCount >= capacity) {
        printf("H264SecurityCheck ERROR: queueExtra full: DROPPING passenger!!!\n");
        goto error;
    }
    {
        auto &entry = extraQueue[mask & extraStart];
        entry.client = const_cast<void *>(client);
        entry.clientID = identifier;
        entry.frameID = counter;
        entry.sequence = priority;
        entry.types = 0;
        entry.locked = 0;
        for (UInt32 types = passengers; types; types >>= 4) reversed = (types & 15) | (16 * reversed);
        entry.types = reversed;
        ++extraPacketCount;
        ++extraStart;
        result = extraPacketCount;
        if (extraQueue[mask & extraStart].sequence) {
            printf("H264SecurityCheck ERROR: m_extraqueue[%d & %d]. priority not 0\n", extraStart, mask);
            goto error;
        }
        if (extraStart <= extraEnd) {
            printf("H264SecurityCheck ERROR: m_StartExtra <= m_EndExtra (%d <= %d) something went wrong...\n", extraStart, extraEnd);
            goto error;
        }
        if (debugFlags & 8)
            printf("H264::EnqueueExtra cl %p ID %d c %05d p %d pass 0x%02x (0x%08x) (Spots %02d)\n",
                   client, identifier, counter, priority, reversed, passengers, packetCount);
        if (result == ~0U) goto error;
        goto done;
    }
error:
    dumpQueue("ERROR");
    result = ~0U;
done:
    IOLockUnlock(lock);
    return result;
}

// 16H88 0xfffffff0086fd118
void VXE380SecurityCheck::peek(void **client, UInt32 *identifier, UInt32 *counter, UInt32 *type) {
    IOLockLock(lock);
    *counter = 0;
    *client = nullptr;
    *type = 0xcdcdcdcd;
    *identifier = 0;
    UInt32 priority = 0;
    if (extraPacketCount) {
        const auto &packet = extraQueue[mask & extraEnd];
        *counter = packet.frameID;
        *client = packet.client;
        *identifier = packet.clientID;
        *type = packet.types & 15;
        priority = packet.sequence;
    } else if (packetCount) {
        const auto &packet = queue[mask & end];
        *counter = packet.frameID;
        *client = packet.client;
        *identifier = packet.clientID;
        *type = packet.types & 15;
        priority = packet.sequence;
    }
    if ((debugFlags & 8) && *client)
        printf("H264::Peek cl %p c %05d p %d pass 0x%x (Spots %05d) (SpotsExtra %05d)\n",
               *client, *counter, priority, *type, packetCount, extraPacketCount);
    IOLockUnlock(lock);
}

// 16H88 0xfffffff0086fc91c
UInt32 VXE380SecurityCheck::enqueuePacket(const void *client, UInt32 identifier, UInt32 counter, UInt32 passengers, UInt32 priority) {
    IOLockLock(lock);
    UInt32 result = ~0U;
    if (!isRegistered(client, identifier, "Enqueue", true)) {
        printf("H264SecurityCheck ERROR: Enqueue forClient %p not recognized: DROPPING passenger. counter %d FamilyTravel 0x%x\n",
               client, counter, passengers);
        goto error;
    }
    if (packetCount >= capacity) {
        printf("H264SecurityCheck ERROR: queue full: DROPPING passenger!!!\n");
        goto error;
    }
    {
        UInt32 first = start;
        auto &entry = queue[mask & first];
        entry.client = const_cast<void *>(client);
        entry.clientID = identifier;
        entry.frameID = counter;
        entry.sequence = priority;
        entry.types = 0;
        entry.locked = 0;
        if (passengers) {
            UInt32 reversed = 0;
            for (UInt32 types = passengers; types; types >>= 4) reversed = (types & 15) | (16 * reversed);
            entry.types = reversed;
        }
        if (first != end) {
            UInt32 index = first - 1;
            do {
                const auto &previous = queue[index & mask];
                if (static_cast<SInt32>(previous.sequence) >= static_cast<SInt32>(priority) || previous.locked) break;
                --index;
            } while (index >= end);
            ++index;
            if (static_cast<SInt32>(queue[index & mask].sequence) < static_cast<SInt32>(priority) && !queue[index & mask].locked) {
                VXE380SecurityPacket saved = entry;
                UInt32 target = first;
                while (target > index) {
                    queue[mask & target] = queue[mask & (target - 1)];
                    --target;
                }
                queue[mask & index] = saved;
                first = start;
            }
        }
        result = packetCount + 1;
        packetCount = result;
        start = first + 1;
        if (queue[mask & start].sequence) {
            printf("H264SecurityCheck ERROR: m_queue[%d & %d]. priority not 0\n", start, mask);
            goto error;
        }
        if (start <= end) {
            printf("H264SecurityCheck ERROR: m_Start <= m_End (%d <= %d) something went wrong...\n", start, end);
            goto error;
        }
        if (debugFlags & 8) {
            const auto &last = queue[mask & first];
            printf("H264::Enqueue cl %p ID %d c %05d p %d pass 0x%02x (0x%08x) (Spots %02d)\n",
                   client, identifier, counter, last.sequence, last.types, passengers, result);
        }
        if (result == ~0U) goto error;
        goto done;
    }
error:
    dumpQueue("ERROR");
    result = ~0U;
done:
    IOLockUnlock(lock);
    return result;
}

// 16H88 0xfffffff0086fced8
void VXE380SecurityCheck::dequeuePacket(void **client, UInt32 *identifier, UInt32 *counter, UInt32 *type) {
    IOLockLock(lock);
    UInt32 priority = 0;
    do {
        *counter = 0;
        *client = nullptr;
        *type = 0xcdcdcdcd;
        *identifier = 0;
        if (extraPacketCount) {
            auto &packet = extraQueue[mask & extraEnd];
            *counter = packet.frameID;
            *client = packet.client;
            *identifier = packet.clientID;
            *type = packet.types & 15;
            priority = packet.sequence;
            packet.types >>= 4;
            packet.locked = 1;
            if (!packet.types) {
                bzero(&packet, 32);
                ++extraEnd;
                --extraPacketCount;
            }
        } else if (packetCount) {
            auto &packet = queue[mask & end];
            *counter = packet.frameID;
            *client = packet.client;
            *identifier = packet.clientID;
            *type = packet.types & 15;
            priority = packet.sequence;
            packet.types >>= 4;
            packet.locked = 1;
            if (!packet.types) {
                bzero(&packet, 32);
                ++end;
                --packetCount;
            }
        }
    } while (!isRegistered(*client, *identifier, "Dequeue", true) && *client);
    if ((debugFlags & 8) && *client)
        printf("H264::Dequeue cl %p c %05d p %d pass 0x%x (Spots %05d) (SpotsExtra %05d)\n",
               *client, *counter, priority, *type, packetCount, extraPacketCount);
    IOLockUnlock(lock);
}

// 16H88 0xfffffff0086fd294
IOReturn VXE380SecurityCheck::changeEverybodysPriority(const void *client, UInt32 identifier, UInt32 priority) {
    IOLockLock(lock);
    if (isRegistered(client, identifier, "ChangeEverybodysPriorityTo", true)) {
        for (UInt32 index = end; index < start; ++index) queue[mask & index].sequence = priority;
        for (UInt32 index = extraEnd; index < extraStart; ++index) extraQueue[mask & index].sequence = priority;
        if (debugFlags & 8)
            printf("H264::ChangeEverybodysPriorityTo cl %p p %d (Spots %05d)\n", client, priority, packetCount);
    } else printf("H264SecurityCheck ERROR: ChangeEverybodysPriorityTo forClient %p not recognized: DROPPING passenger\n", client);
    IOLockUnlock(lock);
    return 0;
}
