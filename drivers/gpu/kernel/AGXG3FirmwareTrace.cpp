/* Original GFXFW registration8754804..8754850 and callback875b6d8.
 * Preserve the9-bit GPU trace mask, typefilter positions and trace-only flush.
 */
#include "AGXG3FirmwareTrace.h"
#include "AGXG3FirmwareRuntime.h"
#include <IOKit/IOLocks.h>
#include <sys/kdebug_kernel.h>

namespace {
struct Registration {
    IOLock *lock;
    AGXG3FirmwareRuntime *runtime;
    volatile UInt32 *flags;
    UInt32 mask, core;
};
Registration registration = {};

void callback(void *context, kd_callback_type reason, void *argument)
{
    auto r = static_cast<Registration *>(context);
    IOLockLock(r->lock);
    switch (reason) {
    case KD_CALLBACK_KDEBUG_ENABLED:
        if (!r->mask) r->mask = 511;
        break;
    case KD_CALLBACK_KDEBUG_DISABLED:
        r->mask = 0;
        break;
    case KD_CALLBACK_SYNC_FLUSH:
        if (r->mask && r->runtime) r->runtime->processTrace();
        IOLockUnlock(r->lock);
        return;
    case KD_CALLBACK_TYPEFILTER_CHANGED: {
        auto filter = static_cast<const UInt8 *>(argument);
        r->mask = filter[4274] | (UInt32(filter[4275] & 1) << 8);
        break;
    }
    default:
        IOLockUnlock(r->lock);
        return;
    }
    if (r->flags) *r->flags = r->mask;
    IOLockUnlock(r->lock);
}
}

UInt32 AGXG3FirmwareTrace::registerCore()
{
    // A7 has one physical GPU. Service start/stop is serialized by matching.
    if (registration.core) return registration.core;
    registration.lock = IOLockAlloc();
    if (!registration.lock) return 0;
    kd_callback_t entry = {callback, &registration, "GFXFW"};
    registration.core = kernel_debug_register_callback(entry);
    if (!registration.core) {
        IOLockFree(registration.lock);
        registration.lock = nullptr;
    }
    return registration.core;
}

void AGXG3FirmwareTrace::attach(AGXG3FirmwareRuntime *runtime, volatile UInt32 *flags)
{
    IOLockLock(registration.lock);
    registration.runtime = runtime;
    registration.flags = flags;
    *flags = registration.mask;
    IOLockUnlock(registration.lock);
}

void AGXG3FirmwareTrace::detach()
{
    if (!registration.core) return;
    IOLockLock(registration.lock);
    if (registration.flags) *registration.flags = 0;
    registration.flags = nullptr;
    registration.runtime = nullptr;
    IOLockUnlock(registration.lock);
}
