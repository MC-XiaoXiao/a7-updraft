/* Reconstructed from Apple Inc., N51/16H88 AppleH4DisplayPipe.
 * Native startup, controller/panel hooks and their event routing are supplied by
 * the controller subclass; no H7 hardware implementation is inherited here.
 */
#include "H4DisplayPipe.h"
#include "A7Profile.h"
#include "Frames.h"
#include "Filter.h"
#include "NativeFramebufferIO.h"
#include "NativeFramebufferBackends.h"
#include "NativeADBE0Base.h"
#include "NativeCurrentFrameABI.h"
#include "NativeSurfaceABI.h"
#include "NativeFramebufferNotifications.h"
#include "NativeFramebufferPower.h"
#include "NativeFrameOutputABI.h"
#include "NativeInterruptABI.h"
#include "Swap.h"
#include "Restore.h"
#include "ColorDriver.h"
#include "PanelConnection.h"
#include <IOKit/IODeviceTreeSupport.h>
#include <libkern/c++/OSData.h>
#include <pexpert/pexpert.h>
#include <libkern/OSAtomic.h>

OSDefineMetaClassAndAbstractStructors(N51H4DisplayPipe,N51NativeDisplayPipe)

IOReturn N51H4DisplayPipe::connectPanelFunction(IOService *provider)
{
    return N51PanelConnection::create(provider,N51DisplayABI::framebufferCommandGate(this),panelConnection);
}

IOReturn N51H4DisplayPipe::panelPower(bool enabled,bool notify,UInt64 *deadline)
{
    if (!panelConnection) return kIOReturnNotReady;
    return panelConnection->power(enabled,notify ? &panelCompletion : nullptr,deadline);
}

bool N51H4DisplayPipe::panelFunctionAvailable() const
{
    return panelConnection && panelConnection->available();
}

void N51H4DisplayPipe::disconnectPanelFunction()
{
    if (panelConnection) {
        panelConnection->disconnect();panelConnection->release();panelConnection=nullptr;
    }
}

void N51H4DisplayPipe::panelCompleted(void *context,bool enabled)
{
    auto *driver=static_cast<N51H4DisplayPipe *>(context);
    N51DisplayABI::framebufferCommandGate(driver)->runAction(panelCompletedGated,
        reinterpret_cast<void *>(static_cast<uintptr_t>(enabled)));
}

IOReturn N51H4DisplayPipe::panelCompletedGated(OSObject *owner,void *enabled,void *,void *,void *)
{
    // This selected-provider body only uses common parent fields and virtual
    // timing/programHardware hooks. The latter dispatches back to source H4.
    static_cast<N51H4DisplayPipe *>(owner)->finishPanelPower(enabled!=nullptr);
    return kIOReturnSuccess;
}

IOReturn N51H4DisplayPipe::attachH4Resources(IOService *provider,IOWorkLoop *loop,
    const N51DisplayInterrupts::Callbacks &callbacks)
{
    if (lastHardwareError) return lastHardwareError;
    if (N51ProfileABI::current(this)!=N51A7Profile::shared()) {
        hardwareFailure(kIOReturnBadArgument);return kIOReturnBadArgument;
    }
    if (!callbacks.event) return kIOReturnBadArgument;
    auto wrapped=callbacks;wrapped.event=interruptEvent;wrapped.schedule=interruptSchedule;
    wrapped.fastVblank=fastVblank;wrapped.completionReady=completionReady;
    wrapped.prepare=interruptPowerUpdateReady;wrapped.displayCRC=interruptDisplayCRC;
    wrapped.frameSequence=interruptFrameSequence;
    IOReturn result=pipeline.attach(provider,loop,this,wrapped);
    if (!result) upstreamEvent=callbacks.event;
    if (!result) result=pipeline.events()->setFrameNotifications(N51DisplayABI::frameNotificationCount(this,true)!=0);
    if (!result && videoLimitUpdated)
        result=pipeline.frames()->setVideoDownscaleLimit(N51DisplayABI::framebufferVideoLimit(this));
    hardwareFailure(result);return result;
}

IOReturn N51H4DisplayPipe::detachH4ResourcesAfterHalt()
{
    const IOReturn result=pipeline.detachAfterHalt();
    if (!result) { upstreamEvent=nullptr;lastHardwareError=kIOReturnSuccess; }
    else hardwareFailure(result);
    return result;
}

void N51H4DisplayPipe::interruptEvent(OSObject *object,N51H4::IrqEvent event,UInt64 a,UInt64 b,UInt64 c)
{
    auto *driver=static_cast<N51H4DisplayPipe *>(object);
    // Native successful-completion callbacks may detach the pipeline and
    // release its client holds. Keep the service alive until dispatch exits.
    driver->retain();
    driver->handleInterruptEvent(event,a,b,c);
    driver->release();
}

void N51H4DisplayPipe::handleInterruptEvent(N51H4::IrqEvent event,UInt64 a,UInt64 b,UInt64 c)
{
    // These are the common framework calls in the original H4 IRQ path.
    // Keep its event order; the selected H7 IRQ itself is never invoked.
    switch (event) {
    case N51H4::IrqEvent::FrameStart: advanceFrameAccounting(1);return;
    case N51H4::IrqEvent::CacheUpdate: updateInterruptMemoryCache();return;
    case N51H4::IrqEvent::PipeFrameEvent: processVblankTest();return;
    case N51H4::IrqEvent::Schedule: setVblank(false);return;
    case N51H4::IrqEvent::RecoverPacket: recoverMissedPacket();return;
    case N51H4::IrqEvent::IdleUpdate: updateInterruptIdleTimer();return;
    case N51H4::IrqEvent::PowerUpdate: updateControllerPower();return;
    case N51H4::IrqEvent::ProgramFrame: beginSwap();return;
    case N51H4::IrqEvent::FrameInfo:
        sendFrameInfo(UInt32(a),UInt32(b),UInt32(c));return;
    case N51H4::IrqEvent::Completion: {
        const auto value=N51DisplayABI::vblankArguments(this);
        sendVblankCompletion(value.sequence,value.timestamp,value.interval);return;
    }
    default: break;
    }
    if (event==N51H4::IrqEvent::SwapComplete) {
        auto *frames=pipeline.frames();auto *events=pipeline.events();
        UInt16 observed=0;
        if (frames && events && events->matchedCompletionFrame(observed)
            && frames->awaitsCompletion()) {
            // A matched physical completion supersedes a FIFO wait timeout,
            // including an older packet while its replacement is unsent.
            if (lastHardwareError==kIOReturnTimeout) lastHardwareError=kIOReturnSuccess;
            hardwareFailure(frames->completeObservedFrame(observed));
        }
        // This event belongs to the source transaction. In particular an
        // unpowered/duplicate/unmatched interrupt must not complete a native
        // request before its mappings have transferred and been published.
        return;
    }
    if (upstreamEvent) upstreamEvent(this,event,a,b,c);
}

bool N51H4DisplayPipe::interruptSchedule(OSObject *object)
{
    return static_cast<N51H4DisplayPipe *>(object)->canStopVblank();
}

bool N51H4DisplayPipe::interruptPowerUpdateReady(OSObject *object)
{
    // The original IRQ queries the main-display flag before the controller
    // power update. This is independent of submitting the next frame.
    return static_cast<N51H4DisplayPipe *>(object)->isMainDisplay();
}

UInt64 N51H4DisplayPipe::interruptDisplayCRC(OSObject *object)
{
    return static_cast<N51H4DisplayPipe *>(object)->controllerCRC();
}

void N51H4DisplayPipe::fastVblank(OSObject *object,UInt64)
{
    auto *driver=static_cast<N51H4DisplayPipe *>(object);
    // The selected native parent's clock is continuous time. The source IRQ
    // adapter's deferred diagnostic sample remains in absolute time.
    N51DisplayABI::setVblankTimestamp(driver,driver->clockTime());
    driver->accountVblank(driver->nominalFrameInterval());
}

bool N51H4DisplayPipe::completionReady(OSObject *object)
{
    return N51DisplayABI::vblankCompletionArmed(static_cast<N51H4DisplayPipe *>(object));
}

UInt32 N51H4DisplayPipe::interruptFrameSequence(OSObject *object)
{
    return N51DisplayABI::completedFrameSequence(static_cast<N51H4DisplayPipe *>(object));
}

void *N51H4DisplayPipe::initializeProfile()
{
    void *current=N51ProfileABI::current(this);
    if (current && current!=N51A7Profile::shared()) {
        hardwareFailure(kIOReturnNotReady);return nullptr;
    }
    auto *profile=N51A7Profile::attach(this);
    if (!profile) hardwareFailure(kIOReturnNotReady);
    return profile;
}

N51DisplayFrames *N51H4DisplayPipe::frameComponents()
{
    if (lastHardwareError) return nullptr;
    auto *frames=pipeline.frames();
    if (!frames) hardwareFailure(kIOReturnNotReady);
    return frames;
}

void N51H4DisplayPipe::registerAccess(bool enabled)
{
    N51NativeDisplayPipe::registerAccess(enabled);
    registersAccessible=enabled;
    synchronizeInterruptPower();
}

void N51H4DisplayPipe::synchronizeInterruptPower()
{
    auto *events=pipeline.events();
    if (events) {
        N51DisplayABI::NativePowerFields power(this);
        hardwareFailure(events->updatePowerState(registersAccessible,power.controller!=0,power.soft!=0));
    }
}

volatile UInt32 *N51H4DisplayPipe::registersForHardware(bool cleanup)
{
    if (lastHardwareError && !cleanup) return nullptr;
    auto *map=pipeline.registerMap();
    if (!registersAccessible || !map) { hardwareFailure(kIOReturnNotReady);return nullptr; }
    return reinterpret_cast<volatile UInt32 *>(map->getVirtualAddress());
}

bool N51H4DisplayPipe::vblankEnabled() { return N51DisplayABI::framebufferInterruptMask(this)&1; }

void N51H4DisplayPipe::setVblank(bool enabled)
{
    if (!registersForHardware(!enabled)) return;
    auto *events=pipeline.events();
    const UInt32 mask=(N51DisplayABI::framebufferInterruptMask(this)&~1U)|UInt32(enabled);
    const IOReturn result=events->setInterruptMask(mask);
    if (result) { hardwareFailure(result);return; }
    N51DisplayABI::setFramebufferInterruptMask(this,mask);
    if (!enabled) N51DisplayABI::clearFramebufferVblankState(this);
}

void N51H4DisplayPipe::setInterrupts(bool enabled)
{
    if (!registersForHardware(!enabled)) return;
    auto *events=pipeline.events();
    if (enabled) {
        const IOReturn result=events->enable(N51H4::DefaultInterruptMask);
        if (result) { hardwareFailure(result);return; }
        N51DisplayABI::setFramebufferInterruptMask(this,N51H4::DefaultInterruptMask);
    } else {
        events->disable();
        N51DisplayABI::setFramebufferInterruptMask(this,0);
        N51DisplayABI::clearFramebufferVblankState(this);
    }
}

void N51H4DisplayPipe::acknowledgeVblank()
{
    auto *registers=registersForHardware();
    if (registers) { registers[N51H4::InterruptAck/4]=1;OSSynchronizeIO(); }
}

UInt32 N51H4DisplayPipe::chipRevision()
{
    UInt32 value=N51DisplayABI::framebufferRevision(this);
    if (!value) {
        auto *registers=registersForHardware();
        if (registers) { value=registers[0x1018/4];N51DisplayABI::setFramebufferRevision(this,value); }
    }
    return value;
}

UInt32 N51H4DisplayPipe::displayCRC()
{
    auto *registers=registersForHardware();
    return registers ? registers[0x2054/4] : 0;
}

UInt32 N51H4DisplayPipe::controllerCRC()
{
    auto *backend=static_cast<N51NativeADBE0 *>(const_cast<void *>(
        N51DisplayABI::backendPointer(this,N51DisplayABI::Backend_timing_field)));
    if (!backend || !registersForHardware()) return 0;
    return backend->controllerCRC();
}

// These are the original H4 results, not fallback implementations for the
// controller hooks: 81e3f50, 81e7dc0, 81e76b0, 81e76b4 and 81e2228.
IOReturn N51H4DisplayPipe::configureFactory() { return kIOReturnUnsupported; }
bool N51H4DisplayPipe::hardwareEntry308() { return true; }
void N51H4DisplayPipe::programRefreshRate() {}
UInt32 N51H4DisplayPipe::readRegister(UInt32) { return 0; }
void N51H4DisplayPipe::deactivatePlatformFunctions() {}

void N51H4DisplayPipe::resetFilterCache()
{
    // The native parent's startup invokes this before H4 resources exist.
    // A newly constructed Frames object already has an empty filter cache.
    if (!pipeline.hasComponents()) return;
    auto *frames=frameComponents();
    if (frames) hardwareFailure(frames->resetFilterCache());
}

bool N51H4DisplayPipe::supportsSurface(OSObject *surface)
{
    if (!surface || !surface->metaCast("IOSurface")) return false;
    const UInt32 format=N51DisplayABI::surfaceFormat(surface);
    // Stock capability query accepts y420 even though its programming path
    // diagnoses that format. Do not silently turn the query into DMA validation.
    return N51H4::uiFormat(format) || N51H4::videoPlanes(format) || format==0x79343230;
}

bool N51H4DisplayPipe::verifyBandwidth(const void *request)
{
    using namespace N51DisplayABI;
    using N51Display::swapField;
    if (!request) return false;
    const UInt32 changed=swapField<UInt32>(request,Swap_enabled_field);
    N51H4::VideoBudget budget;
    budget.panelWidth=framebufferFrameWidth(this);budget.sourceWidthLimit=framebufferVideoLimit(this);
    // Like stock H4, count only UI layers enabled by this native request.
    // The iOS 13 producer leaves unchanged slots stale; never read those.
    for (unsigned layer=0;layer<2;++layer) if (changed&(1U<<layer)) {
        auto *surface=reinterpret_cast<OSObject *>(swapField<UInt64>(request,Swap_surface_field+layer*8));
        if (!surface) continue;
        const auto source=swapField<N51H4::Rectangle>(request,Swap_source_field+layer*16);
        const auto destination=swapField<N51H4::Rectangle>(request,Swap_destination_field+layer*16);
        if (!source.width || !source.height || !destination.width || !destination.height) continue;
        if (!surface->metaCast("IOSurface")) return false;
        budget.uiBytesPerPixel+=N51H4::uiBytesPerPixel(surfaceFormat(surface));
    }
    const bool pendingVideo=changed&4U;
    const void *owner=pendingVideo ? request : this;
    const unsigned surfaceField=pendingVideo ? Swap_surface_field : Current_surface_field;
    const unsigned sourceField=pendingVideo ? Swap_source_field : Current_source_field;
    const unsigned destinationField=pendingVideo ? Swap_destination_field : Current_destination_field;
    auto *surface=reinterpret_cast<OSObject *>(swapField<UInt64>(owner,surfaceField+16));
    if (!surface) return true;
    if (!surface->metaCast("IOSurface")) return false;
    const auto source=swapField<N51H4::Rectangle>(owner,sourceField+32);
    const auto destination=swapField<N51H4::Rectangle>(owner,destinationField+32);
    if (source.width<=0 || source.height<=0 || destination.width<=0 || destination.height<=0) return false;
    if (source.width<=destination.width && source.height<=destination.height) return true;
    UInt32 widths[2]={},heights[2]={};
    const bool planar=surfacePlaneCount(surface)==2;
    for (unsigned plane=0;plane<(planar ? 2U : 1U);++plane) {
        widths[plane]=surfaceWidth(surface,plane);heights[plane]=surfaceHeight(surface,plane);
    }
    const auto result=N51H4::evaluateVideoBudget(source,destination,planar,widths,heights,budget);
    // This H4-only counter belongs to the source subclass. The selected H7
    // has different admission rules and supplies no counter ABI to borrow.
    if (result.bandwidthExceeded) ++bandwidthFailures;
    return result.allowed;
}

void N51H4DisplayPipe::setFrameNotification(bool enabled,bool primary)
{
    using namespace N51DisplayABI;
    if (pipeline.hasComponents() && !pipeline.usesWorkLoop(N51NativeDisplayPipe::getWorkLoop())) {
        hardwareFailure(kIOReturnNotReady);return;
    }
    const UInt16 count=frameNotificationCount(this,primary);
    if (!enabled && !count) return;
    const UInt16 previous=frameNotificationCount(this,true);
    setFrameNotificationCount(this,primary,UInt16(count+(enabled ? 1 : 0xffff)));
    const UInt16 current=frameNotificationCount(this,true);
    const bool active=current!=0;
    if (auto *events=pipeline.events()) hardwareFailure(events->setFrameNotifications(active));
    NativePowerFields power(this);
    if (power.controller) {
        auto *registers=registersForHardware();
        if (registers) {
            auto *timing=static_cast<N51NativeADBE0 *>(const_cast<void *>(
                backendPointer(this,Backend_timing_field)));
            if (timing) timing->enableCRC(active);
            registers[N51H4::FrameNotification/4]=active;OSSynchronizeIO();
        }
    }
    // iOS 13 represents subscription changes as native queued frame events.
    // Like the selected parent, retain the count even when it is not ready
    // to enqueue yet. Keep that state for the controller's later wake path.
    if (previous!=current) (void)signalFrameState(current ? 12 : 13,nullptr);
}

void N51H4DisplayPipe::resetPipe()
{
    // Stock H4 reset delegates through the register-restore virtual hook.
    powerUpRegisters();
}

struct N51H4DisplayPipe::RestoreBus {
    N51H4DisplayPipe &driver;
    volatile UInt32 *registers;
    UInt32 read(UInt32 offset) { return registers[offset/4]; }
    void write(UInt32 offset,UInt32 value) { registers[offset/4]=value;OSSynchronizeIO(); }
    IOReturn registerPower(bool enabled) { return driver.N51NativeDisplayPipe::setRegisterPower(enabled); }
    IOReturn underrun(UInt32 value) { return N51H4::Registers::programUnderrun(*this,value,PE_i_can_has_debugger(nullptr)); }
    IOReturn discardAfterHalt() { return driver.pipeline.frames()->discardAfterHalt(); }
    void restoreNotifications() { driver.setPrimaryFrameNotification(N51DisplayABI::frameNotificationCount(&driver,true)!=0); }
    IOReturn restoreColor() {
        auto *color=static_cast<N51NativeColor *>(const_cast<void *>(N51DisplayABI::backendPointer(
            &driver,N51DisplayABI::Backend_color_field)));
        if (!color) return kIOReturnSuccess;
        if (!color->metaCast("N51H6ColorManager")) return kIOReturnBadArgument;
        color->restoreForDisplay();
        return static_cast<N51H6ColorManager *>(color)->hardwareError();
    }
    void invalidateMemoryCache() { driver.N51NativeDisplayPipe::invalidateMemoryCache(); }
    void resetIdleDetectors() { driver.N51NativeDisplayPipe::resetIdleDetectors(); }
};

void N51H4DisplayPipe::powerUpRegisters()
{
    auto *registers=registersForHardware();
    if (!registers) return;
    if (!pipeline.usesWorkLoop(N51NativeDisplayPipe::getWorkLoop())) { hardwareFailure(kIOReturnNotReady);return; }
    if (!pipeline.events()->restoreReady()) { hardwareFailure(kIOReturnNotReady);return; }
    const UInt32 width=N51DisplayABI::framebufferFrameWidth(this);
    const UInt32 height=N51Display::swapField<UInt32>(this,N51DisplayABI::Current_frame_size_field+4);
    const IOReturn traits=initializeHardwareTraits(width,height);
    if (traits) { hardwareFailure(traits);return; }
    RestoreBus bus{*this,registers};
    hardwareFailure(N51H4::restoreRegisters(bus,width,height,{earlyChipRevision,skipBusTuning}));
}

IOReturn N51H4DisplayPipe::initializeHardwareTraits(UInt32 width,UInt32 height)
{
    if (!restoreTraitsKnown) {
        auto *provider=getProvider();
        if (!provider) return kIOReturnNotReady;
        OSObject *property=provider->copyProperty("chip-revision",gIODTPlane,
            kIORegistryIterateRecursively|kIORegistryIterateParents);
        auto *data=OSDynamicCast(OSData,property);
        if (data && data->getLength()>=sizeof(UInt32) && data->getBytesNoCopy()) {
            UInt32 revision;__builtin_memcpy(&revision,data->getBytesNoCopy(),sizeof(revision));
            earlyChipRevision=revision<=15;
        }
        if (property) property->release();
        skipBusTuning=width==1024 && height==600;restoreTraitsKnown=true;
    }
    return kIOReturnSuccess;
}

void N51H4DisplayPipe::programHardware(bool flag)
{
    using namespace N51DisplayABI;
    auto *frames=pipeline.frames();
    if (!pipeline.usesWorkLoop(N51NativeDisplayPipe::getWorkLoop()) || !frames) {
        hardwareFailure(kIOReturnNotReady);return;
    }
    const auto phase=frames->state();
    NativePowerFields power(this);
    const bool active=power.controller && power.display;
    const bool replay=phase==N51H4::FramePhase::Submitted
        && (framebufferPendingSwap(this) || frames->lastPacketIsPower());
    // A FIFO timeout owns a prepared/partially sent frame. Resume it without
    // decoding another request or sending the first special packet twice.
    const bool retry=active && lastHardwareError==kIOReturnTimeout
        && (phase==N51H4::FramePhase::Preparing || phase==N51H4::FramePhase::Primed);
    // A full active packet supersedes an interrupted power continuation.
    if (retry || (active && lastHardwareError==kIOReturnTimeout && frames->lastPacketIsPower()))
        lastHardwareError=kIOReturnSuccess;
    auto *registers=registersForHardware(!active);
    if (!registers) return;
    if (retry) { finishHardwareSubmission(frames->submit(flag,true));return; }
    if (active && phase!=N51H4::FramePhase::Idle && !replay) { hardwareFailure(kIOReturnNotReady);return; }
    N51DisplayInterrupts::Configuration config;
    IOReturn result=pipeline.events()->frameConfiguration(config);
    if (result) { hardwareFailure(result);return; }
    config.controllerPower=power.controller!=0;
    config.controllerState=power.soft!=0;
    config.specialMode=dualPacketMode(this)!=0;
    config.frameNotifications=frameNotificationCount(this,true)!=0;
    config.mask=framebufferInterruptMask(this);
    N51H4::FrameOutputPolicy output;
    output.width=framebufferFrameWidth(this);output.colorMethod=outputColorMethod(this);
    const UInt32 height=N51Display::swapField<UInt32>(this,Current_frame_size_field+4);
    if (!output.width || output.width>4095 || !height || height>4095) {
        hardwareFailure(kIOReturnBadArgument);return;
    }
    result=initializeHardwareTraits(output.width,height);
    if (result) { hardwareFailure(result);return; }
    output.prefetch.skip=skipBusTuning;output.prefetch.earlyChipRevision=earlyChipRevision;
    output.prefetch.memoryCacheActive=memoryCacheActive(this)!=0;
    if (output.prefetch.memoryCacheActive) output.prefetch.activeLayer=N51NativeDisplayPipe::memoryCacheLayer();
    if (!active) {
        result=frames->submitPowerPacket(this,config,output,flag);
        if (frames->lastPacketIsPower()) setSubmittedFrame(this,frames->lastSubmittedFrame());
        if (!result && lastHardwareError==kIOReturnTimeout) lastHardwareError=kIOReturnSuccess;
        hardwareFailure(result);return;
    }
    if (replay) result=framebufferPendingSwap(this)
        ? frames->reprogramNativeSwap(this,config,expandedVideoRange(this)!=0)
        : frames->reprogramCurrent(this,config,expandedVideoRange(this)!=0);
    else result=framebufferPendingSwap(this) ? frames->prepareNativeSwap(this,config,expandedVideoRange(this)!=0)
        : frames->prepareCurrent(this,config,expandedVideoRange(this)!=0,false);
    if (!result) result=frames->finalizeOutput(true,output);
    if (result) {
        if (frames->state()==N51H4::FramePhase::Preparing) (void)frames->cancel();
        hardwareFailure(result);return;
    }
    if (active && !(registers[0x104c/4]&1U)) { registers[0x104c/4]=1;OSSynchronizeIO(); }
    // Original H4 supplies video and UI1 to the controller's DPB policy.
    // UI0 does not disable video modulation, regardless of clipped geometry.
    const void *request=framebufferPendingSwap(this);
    const UInt32 changed=request ? N51Display::swapField<UInt32>(request,Swap_enabled_field) : 0;
    OSObject *video=nullptr,*ui=nullptr;
    for (unsigned layer=1;layer<3;++layer) {
        const bool pending=request && (changed&(1U<<layer));
        auto *surface=reinterpret_cast<OSObject *>(N51Display::swapField<UInt64>(pending ? request : this,
            (pending ? Swap_surface_field : Current_surface_field)+layer*8));
        if (layer==2) video=surface;
        else if (surface) ui=surface;
    }
    (void)applyPixelBacklight(video,ui,nullptr,0);
    finishHardwareSubmission(frames->submit(flag,true));
}

void N51H4DisplayPipe::finishHardwareSubmission(IOReturn result)
{
    auto *frames=pipeline.frames();
    const auto phase=frames->state();
    if (phase==N51H4::FramePhase::Primed || phase==N51H4::FramePhase::Submitted
        || phase==N51H4::FramePhase::Publishing)
        N51DisplayABI::setSubmittedFrame(this,frames->lastSubmittedFrame());
    hardwareFailure(result);
}

void N51H4DisplayPipe::powerDownRegisters()
{
    // The controller has already halted timings/IRQs. This is the original
    // generic IOMFB platform notification, not the ARMPlatform domain release.
    // A latched frame error must not prevent a gated shutdown notification.
    if (!pipeline.usesWorkLoop(N51NativeDisplayPipe::getWorkLoop())) { hardwareFailure(kIOReturnNotReady);return; }
    hardwareFailure(N51NativeDisplayPipe::setRegisterPower(false));
}

void N51H4DisplayPipe::updateDownscaleLimit()
{
    if (lastHardwareError) return;
    if (pipeline.hasComponents() && !pipeline.ready()) { hardwareFailure(kIOReturnNotReady);return; }
    const UInt64 clock=N51DisplayABI::framebufferVideoClock(this);
    const UInt64 pixelClock=N51DisplayABI::framebufferPixelClock(this);
    if (!clock || !pixelClock) return;
    // H4 has no H7 factor of two. Unsigned multiply wraps before division,
    // and the native cache stores only the low 32 bits of the quotient.
    const UInt32 limit=UInt32((clock*N51DisplayABI::framebufferFrameWidth(this))/pixelClock);
    N51DisplayABI::setFramebufferVideoLimit(this,limit);videoLimitUpdated=true;
    if (pipeline.hasComponents()) hardwareFailure(pipeline.frames()->setVideoDownscaleLimit(limit));
}

IOReturn N51H4DisplayPipe::setVideoDither(UInt32 enabled)
{
    if (!registersAccessible) return kIOReturnNoPower;
    return pipeline.frames()->setVideoDither(enabled);
}

bool N51H4DisplayPipe::hasMappings()
{
    if (!pipeline.hasComponents()) return false;
    auto *memory=pipeline.memory();
    if (!memory) { hardwareFailure(kIOReturnNotReady);return false; }
    for (unsigned layer=0;layer<3;++layer) {
        UInt64 surface=0;
        __builtin_memcpy(&surface,reinterpret_cast<const UInt8 *>(this)
            +N51DisplayABI::Current_surface_field+layer*sizeof(surface),sizeof(surface));
        if (surface && memory->hasCurrentMapping(layer)) return true;
    }
    return false;
}

void N51H4DisplayPipe::setBackground(UInt32 rgb)
{
    auto *frames=frameComponents();
    if (!frames) return;
    auto *registers=frames->staging();
    hardwareFailure(registers ? registers->background(rgb) : kIOReturnNotReady);
}

void N51H4DisplayPipe::stageDisableLayers()
{
    auto *frames=frameComponents();
    if (frames) hardwareFailure(frames->stageDisabledLayers());
}

void N51H4DisplayPipe::generateCoefficients(UInt32 *coefficients,UInt32 taps,double scale)
{
    hardwareFailure(N51H4::generateFilter(taps,scale,coefficients,size_t(taps)*16));
}

void N51H4DisplayPipe::stageFilter(bool horizontal,UInt32 offset,double scale)
{
    auto *frames=frameComponents();
    if (!frames) return;
    auto *registers=frames->staging();
    if (!registers) { hardwareFailure(kIOReturnNotReady);return; }
    if (horizontal ? (offset!=0x3100 && offset!=0x3500) : (offset!=0x3900 && offset!=0x3b00)) {
        hardwareFailure(kIOReturnBadArgument);return;
    }
    if (!registers->reserve(1)) { hardwareFailure(kIOReturnNoSpace);return; }
    UInt32 coefficients[144];
    generateCoefficients(coefficients,horizontal ? 9 : 5,scale);
    if (lastHardwareError) return;
    hardwareFailure(registers->stageFilter(horizontal,offset,coefficients,horizontal ? 144 : 80));
}

void N51H4DisplayPipe::programHorizontalFilter(UInt32 offset,double scale) { stageFilter(true,offset,scale); }
void N51H4DisplayPipe::programVerticalFilter(UInt32 offset,double scale)
{
    stageFilter(false,offset,scale);
}
