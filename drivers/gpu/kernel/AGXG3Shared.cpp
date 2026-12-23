#include "AGXG3Shared.h"
#include "AGXG3Service.h"
#include "AGXG3Allocation.h"
#include "IOAccel13MemoryMap.h"
#include "IOAccel13BlockFence.h"
#include "IOAccel13Accelerator.h"
#include "IOAccel13EventMachine.h"
#include <IOKit/IOLib.h>
#include <kern/clock.h>
#include <kern/sched_prim.h>

OSDefineMetaClassAndStructors(AGXG3Shared, IOAccelShared2)

AGXG3Shared *AGXG3Shared::create(UInt32 waitCount)
{
    auto *shared = new AGXG3Shared;
    shared->wait_count = waitCount;
    return shared;
}

bool AGXG3Shared::init(IOGraphicsAccelerator2 *accelerator, task_t task)
{
    scratch = nullptr;
    profile_lock = nullptr;
    profile_map = nullptr;
    profile_registered = false;
    if (!IOAccelShared2::init(accelerator, task))
        return false;
    sequence = 0;
    if (wait_count) {
        waits = static_cast<AGXG3ContextWaitList *>(IOMalloc(UInt64(wait_count)*64));
        if (!waits)
            return false;
        for (UInt32 i = 0; i < wait_count; ++i)
            accelerator->eventMachine()->initializeEvents(&waits[i]);
    }
    accelerator->eventMachine()->initializeEvents(&all_events);
    profile_state = 0;
    pool_a = pool_b = nullptr;
    profile_lock = IOLockAlloc();
    return profile_lock!=nullptr;
}

IOReturn AGXG3Shared::performanceCounterControl(const AGXG3PerfCounterControl *input, void *output)
{
    if (!input) return kIOReturnUnsupported;
    AGXG3PerfCounterControl control = *input;
    UInt32 type = control.words[0];
    auto owner = static_cast<AGXAcceleratorG3_B0 *>(
        *reinterpret_cast<IOGraphicsAccelerator2 **>(reinterpret_cast<UInt8 *>(this)+72));
    auto sampler = owner->perfCounters();
    bool family = (type|1)!=11;
    if (family) owner->lockFamilyAccess();
    IOLockLock(profile_lock);
    bool success = false;
    if (type==0 || sampler->hasOwner(this)) {
        if (family) owner->waitForClientAccess(processID(),0,0);
        if (type==0) {
            bool enabled = (control.words[1]&255)!=0;
            success = sampler->registerOwner(this,enabled);
            if (success) profile_registered = enabled;
        } else if (type==1) {
            UInt64 address;
            __builtin_memcpy(&address,&control.words[2],8);
            if (!address) {
                releaseProfileBuffer();
                success = true;
            } else if (control.words[1] && !profile_map) {
                auto memory = IOAccelSysMemory::withClientBuffer(owner,clientTask(),this,
                    address,control.words[1]);
                if (memory) {
                    auto mapping = memory->getMemoryMap(owner->globalTask(),0x60007);
                    memory->release();
                    if (mapping) {
                        if (mapping->prepare()) {
                            auto allocation = static_cast<AGXG3Allocation *>(mapping->memoryObject());
                            auto descriptor = allocation->memoryDescriptor();
                            descriptor->performOperation(kIOMemoryIncoherentIOStore,0,descriptor->getLength());
                            if (sampler->bindBuffer(mapping)) {
                                profile_map = mapping;
                                success = true;
                            } else mapping->complete();
                        }
                        if (!success) mapping->release();
                    }
                }
                __asm__ volatile("dmb ish" ::: "memory");
            }
        } else success = sampler->control(&control);
    }
    IOLockUnlock(profile_lock);
    if (family) owner->unlockFamilyAccess();
    if (!success) return kIOReturnUnsupported;
    if (output) __builtin_memcpy(output,&control,sizeof(control));
    return kIOReturnSuccess;
}

void AGXG3Shared::releaseProfileBuffer()
{
    if (!profile_map) return;
    auto owner = static_cast<AGXAcceleratorG3_B0 *>(
        *reinterpret_cast<IOGraphicsAccelerator2 **>(reinterpret_cast<UInt8 *>(this)+72));
    if (owner->releaseProfileBuffer(profile_map)) profile_map->complete();
    profile_map->release();
    profile_map = nullptr;
    __asm__ volatile("dmb ish" ::: "memory");
}

IOReturn AGXG3Shared::registerCompletionPort(const io_user_reference_t *reference)
{
    if (!reference) return kIOReturnBadArgument;
    auto owner = static_cast<AGXG3Accelerator *>(
        *reinterpret_cast<IOGraphicsAccelerator2 **>(reinterpret_cast<UInt8 *>(this)+72));
    owner->lockFamilyAccess();
    IOReturn result = kIOReturnExclusiveAccess;
    if (!scratch) {
        auto port = new IOAccelBlockFencePort2;
        if (port->initAsyncReference(reference)) {
            scratch = port;
            // Native13 owner4784 is explicitly zero in normal initialization.
            // Its optional initial status notification is therefore absent.
            result = kIOReturnSuccess;
        } else {
            port->release();
            result = kIOReturnNoMemory;
        }
    }
    owner->unlockFamilyAccess();
    return result;
}

UInt32 AGXG3Shared::reserveSequence()
{
    auto *accelerator = *reinterpret_cast<IOGraphicsAccelerator2 **>(reinterpret_cast<UInt8 *>(this) + 72);
    for (UInt32 tried = 0; tried < wait_count; ++tried) {
        if (accelerator->eventMachine()->retireEvents(sequenceEvents(sequence)) & 1)
            break;
        ++sequence;
    }
    return sequence++;
}

bool AGXG3Shared::hasAvailableSequence()
{
    UInt32 count = wait_count;
    if (!count)
        return true;
    auto *owner = *reinterpret_cast<IOGraphicsAccelerator2 **>(reinterpret_cast<UInt8 *>(this)+72);
    UInt32 tried = 0;
    for (;;) {
        if (owner->eventMachine()->retireEvents(sequenceEvents(tried+sequence)) != 0)
            return true;
        ++tried;
        count = wait_count;
        if (tried >= count)
            return false;
    }
}

void AGXG3Shared::waitForAvailableSequence()
{
    UInt32 count = wait_count;
    if (!count)
        return;
    auto *owner = *reinterpret_cast<IOGraphicsAccelerator2 **>(reinterpret_cast<UInt8 *>(this)+72);
    auto *events = owner->eventMachine();
    auto *lists = waits;
    UInt32 phase = 1;
    UInt32 seconds = 1;
    for (;;) {
        UInt64 deadline;
        clock_interval_to_deadline(seconds, NSEC_PER_SEC, &deadline);
        wait_result_t result = assert_wait_deadline(events, THREAD_UNINT, deadline);
        for (UInt32 i = 0; i < count; ++i) {
            if (events->eventsCompleteUnlocked(&lists[i]) != 0) {
                thread_wakeup_prim(events, false, THREAD_AWAKENED);
                return;
            }
        }
        if (result == THREAD_WAITING) {
            result = thread_block(THREAD_CONTINUE_NULL);
            if (result == THREAD_AWAKENED) {
                for (UInt32 i = 0; i < count; ++i)
                    if (events->eventsCompleteUnlocked(&lists[i]) & 1)
                        return;
                // The original performs this conversion again before retry.
                clock_interval_to_deadline(seconds, NSEC_PER_SEC, &deadline);
                continue;
            }
        } else if (result == THREAD_AWAKENED) {
            return;
        }
        if (result != THREAD_TIMED_OUT)
            continue;
        if (phase == 1) {
            phase = events->accelerator()->eventWaitSeconds();
            seconds = phase-1;
            IOLog("AGXG3Shared: initial wait for 1 second expired. Continue wait for %d seconds.\n", seconds);
        } else {
            for (UInt32 i = 0; i < count; ++i)
                if (events->eventsCompleteUnlocked(&lists[i]) & 1)
                    return;
            IOLog("AGXG3Shared: timeout waiting for any event\n");
            events->accelerator()->eventMachine()->signalHardwareError(1, 127);
        }
    }
}

void AGXG3Shared::setPoolA(OSObject *pool)
{
    if (!pool && pool_a)
        pool_a->release();
    pool_a = pool;
}

void AGXG3Shared::setPoolB(OSObject *pool)
{
    if (!pool && pool_b)
        pool_b->release();
    pool_b = pool;
}

void AGXG3Shared::free()
{
    releaseProfileBuffer();
    if (profile_registered) {
        auto owner = static_cast<AGXAcceleratorG3_B0 *>(
            *reinterpret_cast<IOGraphicsAccelerator2 **>(reinterpret_cast<UInt8 *>(this)+72));
        owner->perfCounters()->releaseOwner(this);
        profile_registered = false;
    }
    if (profile_lock) { IOLockFree(profile_lock); profile_lock = nullptr; }
    if (waits) {
        IOFree(waits, UInt64(wait_count)*64);
        wait_count = 0;
        waits = nullptr;
    }
    setPoolA(nullptr);
    setPoolB(nullptr);
    if (scratch) {
        scratch->release();
        scratch = nullptr;
    }
    IOAccelShared2::free();
}
