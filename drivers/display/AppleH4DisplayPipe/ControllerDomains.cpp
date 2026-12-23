#include "ControllerDomains.h"
#include "NativeDisplay.h"

struct N51ControllerDomains::Bus {
    N51ControllerDomains &owner;
    int32_t clock(bool enabled) { return n51_display_clock_gate(owner.provider,enabled,0); }
    int32_t power(bool enabled) { return n51_display_power_gate(owner.provider,enabled,nullptr,0); }
    void registerAccess(bool enabled) { owner.accessChanged(owner.context,enabled); }
};

IOReturn N51ControllerDomains::attach(IOService *device,IOWorkLoop *workloop,void *client,
    void (*callback)(void *,bool))
{
    if (!device || !workloop || !client || !callback) return kIOReturnBadArgument;
    if (provider || !workloop->inGate()) return kIOReturnNotReady;
    if (!device->metaCast("AppleARMIODevice")) return kIOReturnBadArgument;
    provider=device;loop=workloop;context=client;accessChanged=callback;
    return kIOReturnSuccess;
}

IOReturn N51ControllerDomains::setPowered(bool enabled)
{
    if (!provider || !loop || !loop->inGate()) return kIOReturnNotReady;
    Bus bus{*this};return N51H4::setDomains(state,bus,enabled);
}

IOReturn N51ControllerDomains::detach()
{
    if (!provider) return kIOReturnSuccess;
    if (!loop->inGate() || state.transitioning || state.clockHeld || state.powerHeld || state.accessible)
        return kIOReturnNotReady;
    provider=nullptr;loop=nullptr;context=nullptr;accessChanged=nullptr;
    return kIOReturnSuccess;
}
