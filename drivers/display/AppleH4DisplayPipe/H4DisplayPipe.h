/* Source H4 hardware overrides for the selected iOS 13 framebuffer parent. */
#pragma once
#include "NativeFramebufferBase.h"
#include "Pipeline.h"
#include <AppleDisplay/Functions.h>
#include <libkern/version.h>

class N51DisplayFrames;
class N51PanelConnection;

class N51H4DisplayPipe : public N51NativeDisplayPipe {
    OSDeclareAbstractStructors(N51H4DisplayPipe)
    IOReturn lastHardwareError=kIOReturnSuccess;
    bool registersAccessible=false;
    bool videoLimitUpdated=false;
    UInt32 bandwidthFailures=0;
    bool restoreTraitsKnown=false,earlyChipRevision=false,skipBusTuning=false;
    N51PanelConnection *panelConnection=nullptr;
    N51Display::PanelCompletion panelCompletion{this,panelCompleted};
    static void panelCompleted(void *,bool);
    static IOReturn panelCompletedGated(OSObject *,void *,void *,void *,void *);
    void (*upstreamEvent)(OSObject *,N51H4::IrqEvent,UInt64,UInt64,UInt64)=nullptr;
    static void interruptEvent(OSObject *,N51H4::IrqEvent,UInt64,UInt64,UInt64);
    static bool interruptSchedule(OSObject *);
    static bool interruptPowerUpdateReady(OSObject *);
    static UInt64 interruptDisplayCRC(OSObject *);
    static void fastVblank(OSObject *,UInt64);
    static bool completionReady(OSObject *);
    static UInt32 interruptFrameSequence(OSObject *);
    void handleInterruptEvent(N51H4::IrqEvent,UInt64,UInt64,UInt64);
    struct RestoreBus;
    N51DisplayFrames *frameComponents();
    volatile UInt32 *registersForHardware(bool cleanup=false);
    void stageFilter(bool,UInt32,double);
    IOReturn initializeHardwareTraits(UInt32,UInt32);
    void finishHardwareSubmission(IOReturn);
    struct StartupArguments;
    static IOReturn startH4Gated(OSObject *,void *,void *,void *,void *);
    IOReturn initializeH4Hardware(IOService *,const N51DisplayInterrupts::Callbacks &);
protected:
    N51DisplayPipeline pipeline;
    bool init(OSDictionary *) override;
    void hardwareFailure(IOReturn result) {
        if (lastHardwareError==kIOReturnSuccess) lastHardwareError=result;
    }
    // A controller subclass supplies the remaining native hardware hooks,
    // panel/power sequencing and gated startup/stop. This base cannot match
    // or start a device on its own.
#if VERSION_MAJOR >= 20
    bool startHardware() override = 0;
#else
    bool startHardware(IOService *) override = 0;
#endif
    void stopHardware() override = 0;
    // H4 portion of startHardware. The controller has powered the domains,
    // installed its backends and set registerAccess before calling this.
    // The native superclass runs first; source resources are then initialized
    // under its command gate. The controller supplies the remaining IRQ hooks.
    bool startH4Hardware(IOService *,const N51DisplayInterrupts::Callbacks &);
    // The controller starts lookup after H4 startup. Power calls and detach
    // run under the native gate; detach precedes backend/native-parent stop.
    IOReturn connectPanelFunction(IOService *);
    IOReturn panelPower(bool,bool,UInt64 *);
    bool panelFunctionAvailable() const;
    void disconnectPanelFunction();
    IOReturn attachH4Resources(IOService *,IOWorkLoop *,const N51DisplayInterrupts::Callbacks &);
    IOReturn detachH4ResourcesAfterHalt();
    void *initializeProfile() override;
    IOReturn configureFactory() override;
    bool hardwareEntry308() override;
    void programHardware(bool) override;
    void resetFilterCache() override;
    void setBackground(UInt32) override;
    void programRefreshRate() override;
    UInt32 readRegister(UInt32) override;
    void deactivatePlatformFunctions() override;
    void registerAccess(bool) override;
    void synchronizeInterruptPower();
    void setVblank(bool) override;
    void setInterrupts(bool) override;
    void stageDisableLayers() override;
    bool hasMappings() override;
    bool supportsSurface(OSObject *) override;
    bool verifySwap(void *) override;
    void publishDisplayCapabilities() override;
    bool videoComponentsNondefault(const UInt16 *) override;
    bool verifyBandwidth(const void *) override;
    void updateDownscaleLimit() override;
    IOReturn setVideoDither(UInt32) override;
    IOReturn setUnderrunColor(UInt32) override;
    void powerDownRegisters() override;
    void setFrameNotification(bool,bool) override;
    void resetPipe() override;
    void powerUpRegisters() override;
    bool vblankEnabled() override;
    void acknowledgeVblank() override;
    UInt32 chipRevision() override;
    UInt32 displayCRC() override;
    UInt32 controllerCRC() override;
    void generateCoefficients(UInt32 *,UInt32,double) override;
    void programHorizontalFilter(UInt32,double) override;
    void programVerticalFilter(UInt32,double) override;
public:
    IOReturn hardwareError() const { return lastHardwareError; }
    UInt32 bandwidthFailureCount() const { return bandwidthFailures; }
};
