/* N51 timing startup over the selected generic ADBE/ARMPlatform interfaces. */
#pragma once
#include "ControllerDomains.h"
#include "NativeADBE0Base.h"
class N51H6ColorManager;
class N51NativeDisplayPipe;

class N51ControllerHardware {
    N51ControllerDomains domains;
    IOService *provider=nullptr;
    IOWorkLoop *loop=nullptr;
    N51NativeADBE0 *backend=nullptr; // Owns one reference from the source profile factory.
    N51H6ColorManager *color=nullptr; // Released before its borrowed timing backend.
    N51NativeDisplayPipe *framebuffer=nullptr; // Native fields borrow the owned backends above.
    N51ADBETiming timing;
    bool prepared=false,ibootTimings=false;
    bool colorStarting=false,stopping=false;
    static void registerAccess(void *,bool);
    bool bindingValid() const;
public:
    N51ControllerHardware()=default;
    N51ControllerHardware(const N51ControllerHardware &)=delete;
    N51ControllerHardware &operator=(const N51ControllerHardware &)=delete;
    // Provider/workloop are borrowed from the concrete service. Any error
    // after domain attachment leaves resources observable for explicit
    // cleanup; it never abandons a partially acquired native reference.
    IOReturn start(IOService *,IOWorkLoop *);
    // The adapted source service has already installed its native provider
    // and A7 profile. No additional reference is transferred to the parent.
    IOReturn bindFramebuffer(N51NativeDisplayPipe *);
    // The native framebuffer owner must already exist and outlive color.
    // A failure leaves the existing timing/domain state available for cleanup.
    IOReturn startColor(N51NativeDisplayPipe *);
    // Runtime sleep/wake keeps the backend and its saved register state.
    // The owner halts clients before power-off and restores hardware after
    // power-on; this method changes domain/access permission only.
    IOReturn setPowered(bool);
    // The owner first halts scanout/timings and disables IRQs. A failed domain
    // shutdown retains the backend and provider binding for a later retry.
    IOReturn stopAfterHalt();
    bool ready() const { return prepared && domains.accessible() && bindingValid(); }
    bool accessible() const { return domains.accessible(); }
    bool timingsFromIBoot() const { return ibootTimings; }
    const N51ADBETiming &timings() const { return timing; }
    N51NativeADBE0 *timingBackend() const { return backend; } // Borrowed under the controller gate.
    N51H6ColorManager *colorBackend() const { return color; } // Borrowed under the controller gate.
};
