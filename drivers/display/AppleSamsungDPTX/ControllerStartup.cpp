/* Apple Samsung S5L8960X startup, reconstructed from 16H88, 17H35 and 19H422.
 * IOAV/IODP retain their native start, work-loop, PM and release policies.
 * A7 supplies its PHY on the controller provider and resets in initializeHardware.
 */
#include "AppleSamsungDPTX.h"
#include <IOKit/IODeviceTreeSupport.h>
#include <IOKit/IOInterruptEventSource.h>
#include <IOKit/IOTimerEventSource.h>
#include <IOKit/IOLib.h>
#include <IOKit/pwr_mgt/RootDomain.h>
#include <libkern/c++/OSArray.h>
#include <libkern/c++/OSCollectionIterator.h>

OSDefineMetaClassAndStructors(AppleSamsungDPTXControllerS5L8960X, AppleANXDPTXController)

bool AppleSamsungDPTXControllerS5L8960X::openAuxiliaryProviders(IOService *provider)
{
    if (!dptx_ioav_open_aux(this, provider)) return false;
    hardwareProvider = provider;
    sourcePHY = new AppleSamsungDPTXPHYS5L8960X;
    if (!sourcePHY) {
        closeAuxiliaryProviders();
        return false;
    }
    if (sourcePHY->init() && sourcePHY->attach(provider)) {
        sourcePHYAttached = true;
        if (sourcePHY->start(provider)) {
            sourcePHYStarted = true;
            if (sourcePHY->open(this)) {
                // Native closeAuxiliaryProviders closes this client; free releases it.
                setNativeField(DPTXNativeLayout::phy, sourcePHY);
                return true;
            }
        }
    }
    closeAuxiliaryProviders();
    sourcePHY->release();
    sourcePHY = nullptr;
    return false;
}

void AppleSamsungDPTXControllerS5L8960X::closeAuxiliaryProviders()
{
    AppleANXDPTXController::closeAuxiliaryProviders();
    if (sourcePHYStarted) {
        sourcePHY->stop(hardwareProvider);
        sourcePHYStarted = false;
    }
    if (sourcePHYAttached) {
        sourcePHY->detach(hardwareProvider);
        sourcePHYAttached = false;
    }
}

bool AppleSamsungDPTXControllerS5L8960X::handleStart(IOService *provider)
{
    setNativeField<const char *>(DPTXNativeLayout::prefix, "anxdptx");
    OSData *prefix = OSDynamicCast(OSData, provider->getProperty("boot-args-prefix"));
    if (prefix) setNativeField(DPTXNativeLayout::prefix, static_cast<const char *>(prefix->getBytesNoCopy()));
    if (!dptx_ioav_handle_start(this, provider)) return false;
    hardwareProvider = static_cast<IOService *>(provider->metaCast("AppleARMIODevice"));
    setNativeField(DPTXNativeLayout::provider, hardwareProvider);
    if (!hardwareProvider) return false;
    // C2 installs the embedded register-accessor vtable before its owner pointer.
    setNativeField(DPTXNativeLayout::accessorOwner, this);
    setupCalibration(hardwareProvider);
    embeddedDisplay = nativeField<UInt32>(DPTXNativeLayout::displayType) == 1;
    IOMemoryMap *map = hardwareProvider->mapDeviceMemoryWithIndex(0);
    setNativeField(DPTXNativeLayout::memoryMap, map);
    if (!map) return false;
    setNativeField(DPTXNativeLayout::registers, map->getVirtualAddress());
    setNativeField(DPTXNativeLayout::redriver, dptx_optional_arm_function(hardwareProvider, "function-redriver_enable"));
    setNativeField(DPTXNativeLayout::hpdFunction, dptx_optional_arm_function(hardwareProvider, "function-edp_hpd"));
    // A7's real reset is the register 0x14 write in initializeHardware().
    // The native reset-function field remains in its initialized null state.
    setNativeField(DPTXNativeLayout::videoClock, dptx_optional_arm_function(hardwareProvider, "function-vidclk_frequency"));
    sourcePHY->setControllerMode(supportsSlaveVideo());

    IOWorkLoop *loop = getWorkLoop();
    if (!loop) return false;
    IOInterruptEventSource *interrupt = IOInterruptEventSource::interruptEventSource(
        this, dptx_controller_interrupt, hardwareProvider, 0);
    setNativeField(DPTXNativeLayout::interrupt, interrupt);
    if (!interrupt || loop->addEventSource(interrupt)) return false;
    IOTimerEventSource *timer = dptx_async_event_source(this, dptx_hpd_timer, 1);
    setNativeField(DPTXNativeLayout::hpd, timer);
    if (!timer || loop->addEventSource(timer)) return false;
    timer = dptx_async_event_source(this, dptx_device_addition_timer, 1);
    setNativeField(DPTXNativeLayout::addition, timer);
    if (!timer || loop->addEventSource(timer)) return false;
    timer = dptx_async_event_source(this, dptx_property_queue_timer, 1);
    setNativeField(DPTXNativeLayout::propertyTimer, timer);
    if (!timer || loop->addEventSource(timer)) return false;
    IOCommandGate *gate = dptx_command_gate(this);
    setNativeField(DPTXNativeLayout::gate, gate);
    if (!gate || loop->addEventSource(gate)) return false;
    OSArray *queue = OSArray::withCapacity(4);
    setNativeField(DPTXNativeLayout::propertyQueue, queue);
    if (!queue) return false;
    IOLock *lock = IOLockAlloc();
    setNativeField(DPTXNativeLayout::propertyLock, lock);
    if (!lock) return false;

    if (embeddedDisplay) {
        OSCollectionIterator *iterator = IODTFindMatchingEntries(provider, 0, nullptr);
        if (iterator) {
            while (IORegistryEntry *entry = OSDynamicCast(IORegistryEntry, iterator->getNextObject())) {
                if (IODTMatchNubWithKeys(entry, "lcd,edp")) {
                    entry->retain();
                    IORegistryEntry *previous = nativeField<IORegistryEntry *>(DPTXNativeLayout::panel);
                    if (previous) previous->release();
                    setNativeField(DPTXNativeLayout::panel, entry);
                    break;
                }
            }
            iterator->release();
        }
    }
    OSDictionary *phyRegisters = sourcePHY->getRegisterSets();
    if (phyRegisters && !addRegisterSets(phyRegisters)) return false;
    if (!addRegisterSet("DP_TX", 0, 4, 0, 0, getRegisterSpan() >> 2,
                        this, dptx_controller_register_read, nullptr)) return false;
    setProperty("PixelClockLimit", nativeField<UInt32>(DPTXNativeLayout::pixelClockLimit), 64);
    if (!addDebugProperty("VideoStreamEnabled", this, dptx_debug_video_stream, nullptr)) return false;
    if (!addDebugProperty("LaneCount", this, dptx_debug_lane_count, nullptr)) return false;
    if (!addDebugProperty("UseCalibration", this, dptx_debug_calibration, nullptr)) return false;
    if (!addDebugProperty("AUXTimeoutCount", this, dptx_debug_aux_timeout, nullptr)) return false;
    if (embeddedDisplay && supportsSlaveVideo() &&
        !addDebugProperty("ALPMEnabled", this, dptx_debug_alpm, nullptr)) return false;
    if (embeddedDisplay && supportsASSR() &&
        !addDebugProperty("ASSREnabled", this, dptx_debug_assr, nullptr)) return false;
    // The original S5L8960X capability methods expose no HDCP engine.
    setNativeField<UInt32>(DPTXNativeLayout::hdcpMask, 0);
#if DPTX_HAS_ROOT_DOMAIN
    IOPMrootDomain *root = getPMRootDomain();
    setNativeField(DPTXNativeLayout::rootDomain, root);
    if (!root || !root->registerInterestedDriver(this)) return false;
#endif

    ncoFrequency = dptx_optional_arm_function(hardwareProvider, "function-nco_frequency");
    externalNCO = ncoFrequency != nullptr;
    sourcePHY->setNCOFrequencyFunction(ncoFrequency);
    return true;
}

void AppleSamsungDPTXControllerS5L8960X::handleStop(IOService *provider)
{
    AppleANXDPTXController::handleStop(provider);
}

void AppleSamsungDPTXControllerS5L8960X::free()
{
    if (ncoFrequency) ncoFrequency->release();
    AppleANXDPTXController::free();
}
