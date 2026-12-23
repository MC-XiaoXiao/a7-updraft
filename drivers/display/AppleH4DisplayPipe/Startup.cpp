/* Reconstructed from Apple Inc., N51/16H88 AppleH4DisplayPipe::start_hardware.
 * The controller owns domain/timing startup and calls this H4 layer afterwards.
 */
#include "H4DisplayPipe.h"
#include "BootFramebuffer.h"
#include "NativeBootFramebufferABI.h"
#include "NativeDisplayStartup.h"
#include "NativeFramebufferIO.h"
#include "NativeFramebufferPower.h"
#include "NativeFrameOutputABI.h"
#include "NativeFramebufferNotifications.h"
#include <libkern/c++/OSDictionary.h>
#include <libkern/c++/OSNumber.h>
#include <pexpert/pexpert.h>

namespace {
struct PropertyNumber { const char *key; UInt64 value; };
bool publishDictionary(IOService *owner,const char *key,const PropertyNumber *values,unsigned count)
{
    auto *dictionary=OSDictionary::withCapacity(4);
    if (!dictionary) return false;
    for (unsigned i=0;i<count;++i) {
        auto *number=OSNumber::withNumber(values[i].value,64);
        if (!number) { dictionary->release();return false; }
        dictionary->setObject(values[i].key,number);number->release();
    }
    owner->setProperty(key,dictionary);dictionary->release();
    return true;
}
struct StartupBus {
    volatile UInt32 *registers;
    UInt32 read(UInt32 offset) { return registers[offset/4]; }
    void write(UInt32 offset,UInt32 value) { registers[offset/4]=value;OSSynchronizeIO(); }
};
}

struct N51H4DisplayPipe::StartupArguments {
    IOService *provider;
    const N51DisplayInterrupts::Callbacks *callbacks;
};

IOReturn N51H4DisplayPipe::setUnderrunColor(UInt32 color)
{
    if (!registersAccessible) return kIOReturnNoPower;
    StartupBus bus{reinterpret_cast<volatile UInt32 *>(pipeline.registerMap()->getVirtualAddress())};
    return N51H4::Registers::programUnderrun(bus,color,PE_i_can_has_debugger(nullptr));
}

bool N51H4DisplayPipe::startH4Hardware(IOService *provider,const N51DisplayInterrupts::Callbacks &callbacks)
{
#if VERSION_MAJOR >= 20
    if (!N51NativeDisplayPipe::startHardware()) return false;
#else
    if (!N51NativeDisplayPipe::startHardware(provider)) return false;
#endif
    StartupArguments args{provider,&callbacks};
    const IOReturn result=N51DisplayABI::framebufferCommandGate(this)->runAction(startH4Gated,&args);
    hardwareFailure(result);
    return result==kIOReturnSuccess;
}

IOReturn N51H4DisplayPipe::startH4Gated(OSObject *owner,void *context,void *,void *,void *)
{
    auto &args=*static_cast<StartupArguments *>(context);
    return static_cast<N51H4DisplayPipe *>(owner)->initializeH4Hardware(args.provider,*args.callbacks);
}

IOReturn N51H4DisplayPipe::initializeH4Hardware(IOService *provider,const N51DisplayInterrupts::Callbacks &callbacks)
{
    using namespace N51DisplayABI;
    IOReturn result=attachH4Resources(provider,getWorkLoop(),callbacks);
    if (result) return result;
    NativePowerFields power(this);
    N51DisplayInterrupts::Configuration config;
    config.powered=registersAccessible;
    config.controllerPower=power.controller!=0;config.controllerState=power.soft!=0;
    config.specialMode=dualPacketMode(this)!=0;
    config.frameNotifications=frameNotificationCount(this,true)!=0;
    config.panicOnUnderflow=startupPanicOnUnderflow(this);
    UInt32 suppress=0;
    if (PE_parse_boot_argn("iomfb_suppress_underrun_logs",&suppress,sizeof(suppress)))
        config.suppressUnderflowLogs=suppress!=0;
    config.mask=0;setFramebufferInterruptMask(this,0);
    result=pipeline.events()->configure(config);
    if (result) return result;
    auto *registers=registersForHardware();
    if (!registers) return hardwareError();
    StartupBus bus{registers};
    auto *native=reinterpret_cast<UInt8 *>(this);
    __builtin_memset(native+Boot_frame_size_field,0,8);
    __builtin_memset(native+Boot_descriptor_field,0,Boot_descriptor_bytes);
    UInt32 width=0,height=0;
    if (native[Boot_iboot_field]) {
        result=N51H4::Registers::programUnderrun(bus,0x3ff,PE_i_can_has_debugger(nullptr));
        if (result) return result;
        N51H4::BootFramebuffer boot;
        result=N51H4::captureBootFramebuffer(bus,true,boot);
        if (result) return result;
        width=boot.width;height=boot.height;
        if (boot.present() && !installBootFramebufferFields(this,Boot_minimum_bytes,boot.descriptor,width,height))
            return kIOReturnNotReady;
        // Preserve the original unsigned 32-bit cache-size calculation.
        setStartupCacheEligible(this,UInt32(4U*width*height)<=0x300000U);
        result=initializeHardwareTraits(width,height);
        if (result) return result;
        result=N51H4::Registers::programBusLimits(bus,width,earlyChipRevision,skipBusTuning);
        if (result) return result;
        setInterrupts(true);
        if (hardwareError()) return hardwareError();
    } else {
        result=initializeHardwareTraits(0,0);
        if (result) return result;
    }
    const PropertyNumber strides[]={{"StrideLinearHorizontal",64},{"StrideTiledHorizontal",256},
        {"StrideLinearVertical",1},{"StrideTiledVertical",16}};
    const PropertyNumber bases[]={{"PlaneBaseAlignmentLinear",64},{"PlaneBaseAlignmentTiled",4096}};
    // As in stock H4, these helper allocation errors are diagnosed without
    // changing the startup result; the layer-number allocation below is fatal.
    if (!publishDictionary(this,"DisplayPipeStrideRequirements",strides,4))
        IOLog("N51 display: cannot allocate stride requirements\n");
    if (!publishDictionary(this,"DisplayPipePlaneBaseAlignment",bases,2))
        IOLog("N51 display: cannot allocate plane base alignment\n");
    initializeVideoLimits();
    (void)publishSizeProperties();
    auto *layers=OSNumber::withNumber(3,32);
    if (!layers) return kIOReturnNoMemory;
    setProperty("IOMFBNumLayers",layers);layers->release();
    UInt32 color=UINT32_MAX;
    (void)N51Display::word(provider,"display-default-color",color);
    setStartupOffColor(this,color);
    return kIOReturnSuccess;
}
