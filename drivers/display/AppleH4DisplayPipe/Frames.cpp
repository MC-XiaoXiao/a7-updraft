#include "Frames.h"
#include "Swap.h"
#include "CurrentFrame.h"
#include "Surface.h"
#include "BootFramebuffer.h"
#include "NativeBootFramebufferABI.h"
#include "NativeFramebufferBase.h"
#include "NativeFramebufferPower.h"
#include "NativeFrameOutputABI.h"
#include <IOKit/IOLib.h>
#include <libkern/OSAtomic.h>
#include <kern/clock.h>

OSDefineMetaClassAndStructors(N51DisplayFrames,OSObject)

struct N51FrameBus {
    volatile UInt32 *mmio;
    N51DisplayInterrupts &events;
    IOInterruptState saved=0;
    bool beginPacket() {
        saved=IOSimpleLockLockDisableInterrupt(events.lock);
        if (events.filterState.fatal!=N51H4::FatalReason::None || events.filterState.stopped
            || !events.config.powered) {
            IOSimpleLockUnlockEnableInterrupt(events.lock,saved);return false;
        }
        return true;
    }
    void endPacket() { IOSimpleLockUnlockEnableInterrupt(events.lock,saved); }
    UInt32 read(UInt32 offset) { return mmio[offset/4]; }
    void write(UInt32 offset,UInt32 value) { mmio[offset/4]=value;OSSynchronizeIO(); }
    UInt64 timeUS() {
        UInt64 nanoseconds=0;
        absolutetime_to_nanoseconds(mach_absolute_time(),&nanoseconds);
        return nanoseconds/1000;
    }
    void sleepMS(unsigned ms) { IOSleep(ms); }
    void relax() { IODelay(100); }
};

bool N51DisplayFrames::initWithComponents(N51DisplayMmuMemory *m,N51DisplayInterrupts *e,
    IOWorkLoop *workloop,IOMemoryMap *map)
{
    if (memory || !m || !e || !workloop || !workloop->inGate() || !map
        || map->getLength()<0x6000 || !map->getVirtualAddress()) return false;
    if (!OSObject::init()) return false;
    memory=m;memory->retain();events=e;events->retain();loop=workloop;loop->retain();
    mapping=map;mapping->retain();
    mmio=reinterpret_cast<volatile UInt32 *>(map->getVirtualAddress());
    return true;
}

IOReturn N51DisplayFrames::begin(UInt32 changed,const N51DisplayInterrupts::Configuration &value)
{
    if (!loop || !loop->inGate() || !mmio || !value.powered || !value.controllerPower
        || transaction.state()!=N51H4::FramePhase::Idle || registers.count || nativeOwner) return kIOReturnNotReady;
    if (changed&~7U) return kIOReturnBadArgument;
    const IOReturn result=events->configure(value);
    if (result) return result;
    packetSpecialMode=value.specialMode;registers.powered=true;
    return transaction.begin(changed,value.specialMode);
}

IOReturn N51DisplayFrames::prepareUI(OSObject *surface,UInt32 layer,const N51H4::UILayer &input)
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    return transaction.prepareUI(*memory,surface,layer,input);
}

IOReturn N51DisplayFrames::prepareSwap(const void *request,size_t bytes,
    const N51DisplayInterrupts::Configuration &value,bool expandedVideoRange)
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    N51Display::SwapView swap;
    IOReturn result=N51Display::decodeSwap(request,bytes,swap);
    if (result) return result;
    return prepareFrame(swap,value,expandedVideoRange);
}

IOReturn N51DisplayFrames::prepareFrame(const N51Display::SwapView &swap,
    const N51DisplayInterrupts::Configuration &value,bool expandedVideoRange,bool restoring,bool stageFrameSize,bool replay)
{
    IOReturn result;
    if (replay) {
        result=events->configure(value);
        if (!result) result=transaction.reprogram(swap.changedLayers(),value.specialMode);
        if (!result) packetSpecialMode=value.specialMode;
    } else result=begin(swap.changedLayers(),value);
    if (result) return result;
    // Original powerUpRegisters resets all four ratios (81e622c). Hardware
    // lost its coefficient banks even when the current geometry is unchanged.
    // A cancelled restoration must still leave the hardware cache invalid.
    if (restoring) transaction.invalidateFilterCache();
    if (stageFrameSize) result=registers.stage(N51H4::FrameSize,(swap.width<<16)|swap.height);
    if (!result && swap.backgroundChanged()) result=registers.background(swap.background);
    for (unsigned layer=0;!result && layer<2;++layer) if (swap.changedLayers()&(1U<<layer))
        result=prepareUI(reinterpret_cast<OSObject *>(swap.surfaces[layer]),layer,swap.layers[layer]);
    if (!result && (swap.changedLayers()&4U)) {
        N51H4::VideoRequest video;
        video.geometry=swap.layers[2];video.replaceComponents=swap.tag==0;video.expandedRange=expandedVideoRange;
        video.budget.panelWidth=swap.width;video.budget.sourceWidthLimit=videoDownscaleLimit;
        video.budget.uiBytesPerPixel=transaction.changedUIBytesPerPixel();
        for (unsigned i=0;i<4;++i) video.components[i]=swap.videoComponents[i];
        result=prepareVideo(reinterpret_cast<OSObject *>(swap.surfaces[2]),video);
    }
    if (result && transaction.state()==N51H4::FramePhase::Preparing) cancel();
    return result;
}

IOReturn N51DisplayFrames::reprogramNativeSwap(N51NativeDisplayPipe *owner,
    const N51DisplayInterrupts::Configuration &value,bool expandedVideoRange)
{
    if (!loop || !loop->inGate() || owner!=nativeOwner || !nativeRequest
        || N51DisplayABI::framebufferPendingSwap(owner)!=nativeRequest) return kIOReturnNotReady;
    N51Display::SwapView frame;
    const IOReturn result=N51Display::decodeNativeFrame(owner,N51DisplayABI::Current_minimum_bytes,
        nativeRequest,N51DisplayABI::Swap_minimum_bytes,frame);
    return result ? result : prepareFrame(frame,value,expandedVideoRange,false,true,true);
}

IOReturn N51DisplayFrames::prepareVideo(OSObject *surface,const N51H4::VideoRequest &request)
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    const IOReturn result=transaction.prepareVideo(*memory,surface,request);
    if (!result && surface) {
        N51Display::readVideoDither(surface,videoDither);
        N51FrameBus bus{mmio,*events};
        videoDither.program(bus);
    }
    return result;
}

IOReturn N51DisplayFrames::setVideoDither(UInt32 enabled)
{
    N51FrameBus bus{mmio,*events};
    videoDither.setEnabled(bus,enabled);
    return kIOReturnSuccess;
}

IOReturn N51DisplayFrames::reprogramCurrent(N51NativeDisplayPipe *owner,
    const N51DisplayInterrupts::Configuration &value,bool expandedVideoRange)
{
    N51Display::SwapView frame;
    const IOReturn result=N51Display::decodeCurrentFrame(owner,N51DisplayABI::Current_minimum_bytes,frame);
    return result ? result : prepareFrame(frame,value,expandedVideoRange,false,false,true);
}

IOReturn N51DisplayFrames::submitPowerPacket(N51NativeDisplayPipe *owner,
    const N51DisplayInterrupts::Configuration &value,const N51H4::FrameOutputPolicy &output,bool flag)
{
    IOReturn allowed=events->configure(value);
    if (!allowed) allowed=events->frameReady(value.specialMode);
    if (allowed) return allowed;
    N51DisplayABI::NativePowerFields power(owner);
    const void *pending=N51DisplayABI::framebufferPendingSwap(owner);
    UInt32 width=0,height=0;
    if (pending) {
        width=N51Display::swapField<UInt32>(pending,N51DisplayABI::Swap_frame_size_field);
        height=N51Display::swapField<UInt32>(pending,N51DisplayABI::Swap_frame_size_field+4);
    }
    powerPacket.prepare(power.controller!=0,power.display!=0,N51DisplayABI::displayOffColor(owner),
                        pending!=nullptr,width,height,value.specialMode,output);
    N51FrameBus bus{mmio,*events};bool committed=false;
    const IOReturn result=powerPacket.submit(registers,bus,flag,committed);
    if (committed) {
        transaction.suspendForPower();lastPacketPower=true;
        const IOReturn synced=events->setExpectedFrame(powerPacket.token);
        return result ? result : synced;
    }
    return result;
}

IOReturn N51DisplayFrames::prepareNativeSwap(N51NativeDisplayPipe *owner,
    const N51DisplayInterrupts::Configuration &value,bool expandedVideoRange,bool restoring)
{
    if (!loop || !loop->inGate() || nativeOwner) return kIOReturnNotReady;
    if (!owner) return kIOReturnBadArgument;
    N51DisplayABI::NativePowerFields power(owner);
    if (!power.controller || !power.display) return kIOReturnNotReady;
    auto *request=static_cast<OSObject *>(const_cast<void *>(N51DisplayABI::framebufferPendingSwap(owner)));
    if (!request) return kIOReturnNotReady;
    request->retain();
    N51Display::SwapView frame;
    IOReturn result=N51Display::decodeNativeFrame(owner,N51DisplayABI::Current_minimum_bytes,
        request,N51DisplayABI::Swap_minimum_bytes,frame);
    if (!result) result=prepareFrame(frame,value,expandedVideoRange,restoring);
    if (!result && N51DisplayABI::framebufferPendingSwap(owner)!=request) {
        cancel();result=kIOReturnNotReady;
    }
    if (!result) { nativeOwner=owner;nativeRequest=request; }
    else request->release();
    return result;
}

IOReturn N51DisplayFrames::prepareCurrent(N51NativeDisplayPipe *owner,
    const N51DisplayInterrupts::Configuration &value,bool expandedVideoRange,bool restoring)
{
    if (!loop || !loop->inGate() || nativeOwner) return kIOReturnNotReady;
    if (!owner) return kIOReturnBadArgument;
    N51DisplayABI::NativePowerFields power(owner);
    if (!power.controller || !power.display || N51DisplayABI::framebufferPendingSwap(owner))
        return kIOReturnNotReady;
    N51Display::SwapView current;
    const IOReturn result=N51Display::decodeCurrentFrame(owner,N51DisplayABI::Current_minimum_bytes,current);
    return result ? result : prepareFrame(current,value,expandedVideoRange,restoring,restoring);
}

IOReturn N51DisplayFrames::setVideoDownscaleLimit(UInt32 width)
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    // This is the hardware clock budget, not a submitted surface dimension.
    // Native H4 can produce zero or a value above the scanout coordinate range.
    // Updating it affects future preparation; an existing packet is unchanged.
    videoDownscaleLimit=width;return kIOReturnSuccess;
}

IOReturn N51DisplayFrames::stageDisabledLayers()
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    return transaction.stageDisabledLayers();
}

IOReturn N51DisplayFrames::discardAfterHalt()
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    transaction.discardAfterHalt(*memory);
    powerPacket.reset();lastPacketPower=false;
    OSObject *request=nativeRequest;nativeOwner=nullptr;nativeRequest=nullptr;
    if (request) request->release();
    return kIOReturnSuccess;
}

IOReturn N51DisplayFrames::finalizeOutput(bool active,const N51H4::FrameOutputPolicy &policy)
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    return transaction.finalizeOutput(active,policy);
}

IOReturn N51DisplayFrames::resetFilterCache()
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    transaction.resetHardwareFilterCache();
    return kIOReturnSuccess;
}

IOReturn N51DisplayFrames::inheritBootFramebuffer(N51NativeDisplayPipe *owner,
    const N51DisplayInterrupts::Configuration &value)
{
    if (!owner) return kIOReturnBadArgument;
    if (!loop || !loop->inGate() || !mmio || !value.powered || nativeOwner
        || transaction.state()!=N51H4::FramePhase::Idle || registers.count
        || N51DisplayABI::framebufferPendingSwap(owner) || N51DisplayABI::bootSurface(owner))
        return kIOReturnNotReady;
    struct ReadBus {
        volatile UInt32 *mmio;
        UInt32 read(UInt32 offset) { return mmio[offset/4]; }
    } bus{mmio};
    N51H4::BootFramebuffer snapshot;
    const IOReturn result=N51H4::captureBootFramebuffer(bus,value.powered,snapshot);
    if (result) return result;
    if (!snapshot.present()) return kIOReturnNotReady;
    if (!N51H4::validBootFramebuffer(snapshot)) return kIOReturnBadArgument;
    return N51DisplayABI::installBootFramebufferFields(owner,N51DisplayABI::Boot_minimum_bytes,
        snapshot.descriptor,snapshot.width,snapshot.height) ? kIOReturnSuccess : kIOReturnNotReady;
}

IOReturn N51DisplayFrames::cancel()
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    const IOReturn result=transaction.cancel(*memory);
    if (!result && transaction.state()==N51H4::FramePhase::Idle) {
        OSObject *request=nativeRequest;nativeOwner=nullptr;nativeRequest=nullptr;
        if (request) request->release();
    }
    return result;
}

IOReturn N51DisplayFrames::submit(bool flag,bool immediate,UInt16 frame)
{
    if (!loop || !loop->inGate() || (transaction.state()!=N51H4::FramePhase::Preparing
        && transaction.state()!=N51H4::FramePhase::Primed))
        return kIOReturnNotReady;
    if (nativeOwner && N51DisplayABI::framebufferPendingSwap(nativeOwner)!=nativeRequest)
        return kIOReturnNotReady;
    // A prepared frame owns its packet mode, not the live IRQ/power policy.
    // In particular, a vblank update after begin() must survive submission.
    const IOReturn allowed=events->frameReady(packetSpecialMode);
    if (allowed) return allowed;
    N51FrameBus bus{mmio,*events};
    const IOReturn result=transaction.submit(bus,flag,immediate,frame);
    if (result && transaction.state()==N51H4::FramePhase::Preparing) return result;
    lastPacketPower=false;powerPacket.reset();
    // Hard filtering may run during FIFO writes, but the gate prevents its
    // action/client callback from running before this expected frame update.
    const IOReturn synchronized=events->setExpectedFrame(transaction.frame());
    return result ? result : synchronized;
}

IOReturn N51DisplayFrames::complete(UInt16 observed)
{
    if (!loop || !loop->inGate() || nativeOwner) return kIOReturnNotReady;
    return transaction.complete(*memory,*events,observed);
}

IOReturn N51DisplayFrames::completeNativeSwap(UInt16 observed)
{
    if (!loop || !loop->inGate() || !nativeOwner
        || N51DisplayABI::framebufferPendingSwap(nativeOwner)!=nativeRequest) return kIOReturnNotReady;
    const IOReturn result=transaction.complete(*memory,*events,observed);
    if (result) return result;
    N51NativeDisplayPipe *owner=nativeOwner;
    OSObject *request=nativeRequest;
    // Native callbacks can schedule the next frame on this same gate.
    nativeOwner=nullptr;nativeRequest=nullptr;
    owner->N51NativeDisplayPipe::completeSwap();
    request->release();
    return kIOReturnSuccess;
}

IOReturn N51DisplayFrames::completeObservedFrame(UInt16 observed)
{
    return nativeOwner ? completeNativeSwap(observed) : complete(observed);
}

N51H4::Registers *N51DisplayFrames::staging()
{
    return loop && loop->inGate() && transaction.acceptsStaging()
        ? &registers : nullptr;
}

void N51DisplayFrames::free()
{
    // The framebuffer owner must first stop scanout and disable/detach IRQs.
    // Releasing an in-flight frame is never a substitute for a hardware halt.
    OSObject *request=nativeRequest;nativeOwner=nullptr;nativeRequest=nullptr;
    if (request) request->release();
    mmio=nullptr;
    if (mapping) { mapping->release();mapping=nullptr; }
    if (events) { events->release();events=nullptr; }
    if (memory) { memory->release();memory=nullptr; }
    if (loop) { loop->release();loop=nullptr; }
    OSObject::free();
}
