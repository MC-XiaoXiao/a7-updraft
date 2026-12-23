// Recovered from Apple Inc. N51 / 16H88, with native iOS 13 virtual dispatch.
#include "AppleBCMWLANCallbackEventSource.h"
#include <libkern/OSAtomic.h>

OSDefineMetaClassAndStructors(AppleBCMWLANCallbackEventSource, IOEventSource)

AppleBCMWLANCallbackEventSource *AppleBCMWLANCallbackEventSource::create(OSObject *owner, Callback action)
{
    auto *object = new AppleBCMWLANCallbackEventSource;
    if (object) {
        if (!object->IOEventSource::init(object, nullptr) || !owner || !action) {
            object->release();
            return nullptr;
        }
        object->callbackOwner = owner;
        owner->retain();
        object->callback = action;
    }
    return object;
}

void AppleBCMWLANCallbackEventSource::free()
{
    if (callbackOwner)
        callbackOwner->release();
    callbackOwner = nullptr;
    IOEventSource::free();
}

bool AppleBCMWLANCallbackEventSource::checkForWork()
{
    if (!isEnabled() || !pending)
        return false;
    OSCompareAndSwap(1, 0, &pending);
    OSBitOrAtomic(callback(callbackOwner, nullptr), &pending);
    return pending != 0;
}
