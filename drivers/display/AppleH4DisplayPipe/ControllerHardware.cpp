#include "ControllerHardware.h"
#include "A7Profile.h"
#include "ColorDriver.h"
#include "NativeFramebufferBackends.h"
#include <libkern/c++/OSData.h>

void N51ControllerHardware::registerAccess(void *context,bool enabled)
{
    auto &owner=*static_cast<N51ControllerHardware *>(context);
    if (owner.backend) owner.backend->registerAccess(enabled);
    if (owner.color) owner.color->registerAccess(enabled);
}

IOReturn N51ControllerHardware::start(IOService *device,IOWorkLoop *workloop)
{
    if (!device || !workloop) return kIOReturnBadArgument;
    if (provider || !workloop->inGate()) return kIOReturnNotReady;
    IOReturn result=domains.attach(device,workloop,this,registerAccess);
    if (result) return result;
    provider=device;loop=workloop;
    // Generic Block initialization expects this bank to exist; reject an
    // unrelated or incomplete device before its native map-failure path.
    if (!provider->getDeviceMemoryWithIndex(N51A7Profile::shared()->blockIndex(1)))
        return kIOReturnNoResources;
    result=domains.setPowered(true);
    if (result) return result; // No backend may touch unpowered MMIO.
    backend=N51A7Profile::shared()->createInitializedTiming(provider);
    if (!backend) return kIOReturnNotReady;
    ibootTimings=backend->timingsActive();
    N51ADBETiming next;
    if (ibootTimings) next=backend->readTimings();
    else {
        OSObject *property=provider->copyProperty("display-timing-info");
        if (!property) return kIOReturnNotFound;
        auto *data=OSDynamicCast(OSData,property);
        if (!data || data->getLength()!=sizeof(next)) { property->release();return kIOReturnBadArgument; }
        const void *bytes=data->getBytesNoCopy();
        if (bytes) __builtin_memcpy(&next,bytes,sizeof(next));
        property->release();
        if (!bytes) return kIOReturnBadArgument;
    }
    // H6 packs 16-bit timing fields; H4's active scanout dimensions are 12-bit.
    // Reject a truncated EDT value rather than publish dimensions different
    // from the values actually written to the timing block.
    if (!next.width() || !next.height() || next.width()>4095 || next.height()>4095)
        return kIOReturnBadArgument;
    for (UInt32 value:next.words) if (value>65535) return kIOReturnBadArgument;
    if (!ibootTimings) backend->writeTimings(next);
    timing=next;prepared=true;
    return kIOReturnSuccess;
}

bool N51ControllerHardware::bindingValid() const
{
    return !framebuffer || (N51DisplayABI::backendContextMatches(framebuffer,N51DisplayABI::Backend_minimum_bytes,
        provider,N51A7Profile::shared()) && N51DisplayABI::backendAliasesMatch(framebuffer,
        N51DisplayABI::Backend_minimum_bytes,backend,color));
}

IOReturn N51ControllerHardware::bindFramebuffer(N51NativeDisplayPipe *owner)
{
    if (!owner) return kIOReturnBadArgument;
    if (!provider || !loop || !loop->inGate() || !ready() || !backend || colorStarting || stopping)
        return kIOReturnNotReady;
    if (framebuffer) return framebuffer==owner && bindingValid() ? kIOReturnSuccess : kIOReturnNotReady;
    if (!N51DisplayABI::backendContextMatches(owner,N51DisplayABI::Backend_minimum_bytes,
        provider,N51A7Profile::shared())) return kIOReturnBadArgument;
    if (!N51DisplayABI::bindTimingBackend(owner,N51DisplayABI::Backend_minimum_bytes,
        provider,N51A7Profile::shared(),backend)) return kIOReturnNotReady;
    framebuffer=owner;return kIOReturnSuccess;
}

IOReturn N51ControllerHardware::startColor(N51NativeDisplayPipe *owner)
{
    if (!owner) return kIOReturnBadArgument;
    if (!provider || !loop || !loop->inGate() || !ready() || !backend || color || colorStarting || stopping)
        return kIOReturnNotReady;
    const IOReturn bound=bindFramebuffer(owner);
    if (bound) return bound;
    colorStarting=true;
    auto *next=N51A7Profile::shared()->createInitializedColor(provider,owner,backend);
    if (next && !N51DisplayABI::publishColorBackend(owner,N51DisplayABI::Backend_minimum_bytes,
        provider,N51A7Profile::shared(),backend,next)) { next->release();next=nullptr; }
    color=next;
    colorStarting=false;
    return color ? kIOReturnSuccess : kIOReturnNotReady;
}

IOReturn N51ControllerHardware::setPowered(bool enabled)
{
    if (!provider || !loop || !loop->inGate() || !prepared || !backend || colorStarting || stopping
        || (enabled && !bindingValid())) return kIOReturnNotReady;
    return domains.setPowered(enabled);
}

IOReturn N51ControllerHardware::stopAfterHalt()
{
    if (!provider) return kIOReturnSuccess;
    if (!loop->inGate() || colorStarting || stopping) return kIOReturnNotReady;
    stopping=true;
    auto finish=[&](IOReturn result) { stopping=false;return result; };
    prepared=false;
    IOReturn result=domains.setPowered(false);
    if (result) return finish(result);
    if (framebuffer) {
        if (!N51DisplayABI::clearBackendAliases(framebuffer,N51DisplayABI::Backend_minimum_bytes,backend,color))
            return finish(kIOReturnNotReady);
        framebuffer=nullptr;
    }
    N51H6ColorManager *oldColor=color;color=nullptr;
    if (oldColor) oldColor->release();
    N51NativeADBE0 *old=backend;backend=nullptr;
    if (old) old->release();
    result=domains.detach();
    if (result) return finish(result);
    provider=nullptr;loop=nullptr;ibootTimings=false;timing={};
    return finish(kIOReturnSuccess);
}
