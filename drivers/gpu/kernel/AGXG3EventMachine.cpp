#include "AGXG3EventMachine.h"
#include "IOAccel13Channel.h"
#include <IOKit/IOLib.h>
#include <kern/clock.h>
#include <mach/mach_time.h>
#include <kern/debug.h>

OSDefineMetaClassAndStructors(AGXG3EventMachine, IOAccelEventMachineFast2)

AGXG3EventMachine *AGXG3EventMachine::create(const AGXG3EventMachineState *policy)
{
    auto *machine = new AGXG3EventMachine;
    machine->state = policy;
    return machine;
}

void AGXG3EventMachine::stop()
{
    if (errorSource()) {
        eventWorkLoop()->removeEventSource(errorSource());
        errorSource()->release();
        errorSource() = nullptr;
    }
    IOAccelEventMachineFast2::stop();
}

void AGXG3EventMachine::free()
{
    if (progressStorage()) {
        IOFree(progressStorage(), sizeof(UInt32) * (UInt64)channelCount());
        progressStorage() = nullptr;
    }
    IOAccelEventMachineFast2::free();
}

bool AGXG3EventMachine::init(IOGraphicsAccelerator2 *accelerator, UInt32 milliseconds, SInt32 channels)
{
    if (!IOAccelEventMachineFast2::init(accelerator, milliseconds, channels))
        return false;
    free_head = nullptr;
    Node **tail = &free_head;
    for (unsigned i = 0; i != 127; ++i) {
        Node *node = &nodes[i];
        node->object = nullptr;
        node->stamp = 0;
        node->next = nullptr;
        node->previous = tail;
        *tail = node;
        tail = &node->next;
    }
    free_tail = tail;
    return true;
}

OSObject *AGXG3EventMachine::oldestPendingObject(SInt32 channel)
{
    if (channel == 127)
        return state->special_object;
    if (*state->firmware_restart_reason != 2) {
        UInt64 nanoseconds;
        absolutetime_to_nanoseconds(mach_absolute_time() - state->last_activity, &nanoseconds);
        if (nanoseconds / UINT64_C(1000000) < progressMilliseconds())
            return nullptr;
    }
    return IOAccelEventMachineFast2::oldestPendingObject(channel);
}

void AGXG3EventMachine::retainedNativeMethod_50() {}

void AGXG3EventMachine::markChannelSubmission(SInt32 channel)
{
    nodes[channel].stamp = issuedStamp(channel);
}

void AGXG3EventMachine::retireLostFirmwareWork(UInt32 *current, UInt32 *other)
{
    for (UInt32 channel = 0; channel < 127; ++channel) {
        if (current[channel] != nodes[channel].stamp) {
            current[channel] = nodes[channel].stamp;
            other[channel] = current[channel];
        }
        notifyChannel(channel, current[channel]);
    }
}

SInt32 AGXG3EventMachine::acquireLogicalChannel(IOAccelChannel2 *channel)
{
    SInt32 index = channel->channelIndex();
    Node *node;
    if (index != 127 && nodes[index].object == channel) {
        node = &nodes[index];
    } else {
        node = free_head;
        index = node - nodes;
        if (SInt32(node->stamp - completedStamp(index)) >= 1) {
            UInt32 result;
            if (waitForStamp(index, node->stamp, &result)) {
                IOLockLock(recoveryLock());
                if (recoveryReason()) {
                    recoveryReason() = 4;
                    recoveryChannel() = index;
                }
                restartChannel();
                IOLockUnlock(recoveryLock());
                return 127;
            }
        }
    }
    node->object = channel;
    if (node->next && node->next->previous != &node->next)
        panic("\"Bad tailq elm %p next->prev != elm\"@/Library/Caches/com.apple.xbs/Sources/AppleEmbeddedGPUDrivers/AppleEmbeddedGPUDrivers-158.9.8/Kernel/agxk_event_machine.cpp:264", node);
    if (*node->previous != node)
        panic("\"Bad tailq elm %p prev->next != elm\"@/Library/Caches/com.apple.xbs/Sources/AppleEmbeddedGPUDrivers/AppleEmbeddedGPUDrivers-158.9.8/Kernel/agxk_event_machine.cpp:264", node);
    if (node->next)
        node->next->previous = node->previous;
    else
        free_tail = node->previous;
    *node->previous = node->next;
    node->next = nullptr;
    node->previous = free_tail;
    *free_tail = node;
    free_tail = &node->next;
    return index;
}

void AGXG3EventMachine::writeStamp(SInt32 channel, void *record, UInt32 stamp)
{
    auto *words = static_cast<UInt32 *>(record);
    words[0] = stamp;
    words[1] = channel;
    nodes[channel].stamp = stamp;
}

void AGXG3EventMachine::initializeBarrierList(void *list) { *static_cast<UInt32 *>(list) = 0; }

bool AGXG3EventMachine::supportsBarrierLists() { return true; }

void AGXG3EventMachine::writeBarrierElement(void *list, UInt32 channel, UInt32 stamp)
{
    auto *words = static_cast<UInt32 *>(list);
    UInt32 count = words[0];
    if (count < channelCount()) {
        words[1 + 2*count] = stamp;
        words[2 + 2*count] = channel;
    } else {
        IOLog("AGXk: *** Too many barriers\n");
    }
    words[0] = count + 1;
}

AGXG3Channel *AGXG3EventMachine::logicalChannel(UInt32 channel) const
{
    return channel < 127 ? static_cast<AGXG3Channel *>(nodes[channel].object) : nullptr;
}
