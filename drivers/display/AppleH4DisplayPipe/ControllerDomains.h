/* Gated controller clock/power access through the selected ARMPlatform ABI. */
#pragma once
#include "Domains.h"
#include <IOKit/IOService.h>
#include <IOKit/IOWorkLoop.h>

class N51ControllerDomains {
    N51H4::DomainState state;
    IOService *provider=nullptr;
    IOWorkLoop *loop=nullptr;
    void *context=nullptr;
    void (*accessChanged)(void *,bool)=nullptr;
    struct Bus;
public:
    N51ControllerDomains()=default;
    N51ControllerDomains(const N51ControllerDomains &)=delete;
    N51ControllerDomains &operator=(const N51ControllerDomains &)=delete;
    // All pointers are borrowed. The controller owns their lifetime and must
    // halt scanout/IRQs before disabling domains. This object performs no I/O
    // from its destructor; detach refuses to discard outstanding native holds.
    IOReturn attach(IOService *,IOWorkLoop *,void *,void (*)(void *,bool));
    IOReturn setPowered(bool);
    IOReturn detach();
    bool accessible() const { return state.accessible; }
    bool clockHeld() const { return state.clockHeld; }
    bool powerHeld() const { return state.powerHeld; }
    IOReturn cleanupError() const { return state.cleanupError; }
};
