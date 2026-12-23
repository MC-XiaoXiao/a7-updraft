#pragma once

#include <IOKit/IOEventSource.h>

// Apple Inc. 16H88 layout, including the retained original private tail.
class AppleBCMWLANCallbackEventSource : public IOEventSource {
    OSDeclareDefaultStructors(AppleBCMWLANCallbackEventSource)

public:
    using Callback = UInt32 (*)(OSObject *, void *);
    static AppleBCMWLANCallbackEventSource *create(OSObject *owner, Callback callback);
    void free() override;
    bool checkForWork() override;

private:
    OSObject *callbackOwner;
    Callback callback;
    volatile UInt32 pending;
    [[maybe_unused]] UInt8 originalPrivateTail[36];
};

static_assert(sizeof(IOEventSource) == 72, "Selected iOS 13 IOEventSource ABI");
static_assert(sizeof(AppleBCMWLANCallbackEventSource) == 128, "Original HSIC callback layout");
