/* Source mobile-controller layer for the stock N51 internal display. */
#pragma once
#include "H4DisplayPipe.h"
#include "ControllerHardware.h"
#include "Power.h"
#include "ControllerBoot.h"
#include "PixelBacklight.h"
#include "NativeControllerRuntime.h"

class N51ContrastEnhancerFunction;

class N51MobileDisplayPipe : public N51H4DisplayPipe {
    OSDeclareDefaultStructors(N51MobileDisplayPipe)
    friend class N51ContrastEnhancerFunction;
    IOService *backlight=nullptr;
    AppleARMFunction *contrastFunction=nullptr;
    IOService *backlightService();
    struct PowerBus;
    void auxiliaryClock(bool);
    void powerPanel(bool,bool,UInt64 *);
    static IOReturn initializeRuntimeGated(OSObject *,void *,void *,void *,void *);
    static IOReturn prepareControllerGated(OSObject *,void *,void *,void *,void *);
    static IOReturn stopControllerGated(OSObject *,void *,void *,void *,void *);
    static IOReturn setBrightnessGated(OSObject *,void *,void *,void *,void *);
    static IOReturn getGammaGated(OSObject *,void *,void *,void *,void *);
    static IOReturn setGammaGated(OSObject *,void *,void *,void *,void *);
    void initializeRuntimeBlock(N51ControllerRuntimeABI::Property,bool);
    struct GammaInterface {
        OSObject *owner=nullptr;
        bool dpb=false;
        bool enabled();
        IOReturn setEnabled(bool);
        IOReturn getTable(N51H4::GammaTable *);
        IOReturn setTable(const N51H4::GammaTable *);
    };
    GammaInterface gammaInterface();
    IOReturn setGammaCorrection(bool,bool);
    IOReturn setDither(bool);
    IOReturn setColorManager(bool);
    IOReturn setDarkEnhancer(bool,UInt32,UInt32);
    IOReturn applyBrightnessCorrection();
    IOReturn setBrightnessCorrectionGated(UInt32);
    IOReturn readHardwareGamma(N51H4::GammaTable *);
    IOReturn applyGammaTable();
    void restoreControllerColorState();
    void registerControllerPowerManagement(IOService *);
    void releaseControllerPowerInterest();
    void completeControllerStartup();
    void initializeControllerDefaults();
    void initializePixelBacklight();
    bool initializeControllerFunctions();
    IOReturn setContrastEnhancerStrength(UInt32);
    void publishSubtitleCapacity();
    IOReturn setPixelBacklightParameter(UInt32,UInt32);
    void transitionPixelBacklight(UInt32);
    void updatePixelBacklight(UInt32);
    static IOReturn setPixelBacklightGated(OSObject *,void *,void *,void *,void *);
    void initializeControllerIOAV(IOService *);
    static void controllerInterruptEvent(OSObject *,N51H4::IrqEvent,UInt64,UInt64,UInt64);
    static void controllerInterruptCounter(OSObject *,N51H4::Counter,UInt32);
    static void controllerUnderflow(OSObject *,const N51H4::UnderflowSnapshot &);
    void reportControllerFault(UInt32);
protected:
    N51ControllerHardware controller;
    N51H4::ControllerPowerLocal powerLocal;
    // Owned factory references. Startup installs these before enabling
    // panel lookup; gated stop must halt them before final release.
    OSObject *aap=nullptr,*dpb=nullptr,*ioav=nullptr,*dither=nullptr;
    N51H4::ControllerBootState boot;
    N51H4::ControllerRuntimeState runtime;
    N51H4::PixelBacklightState pixelBacklight;
    void readControllerPanelDepth(IOService *);
    void readControllerBootArguments();
    void gatherControllerBootSettings();
    void initializeControllerRuntime();
    bool init(OSDictionary *) override;
    bool start(IOService *) override;
#if VERSION_MAJOR >= 20
    bool startHardware() override;
#else
    bool startHardware(IOService *) override;
#endif
    void stopHardware() override;
    void stop(IOService *) override;
    UInt32 nominalFrameInterval() override;
    void ticksToNanoseconds(UInt64,UInt64 *) override;
    void nanosecondsToTicks(UInt64,UInt64 *) override;
    bool getFrameTiming(UInt64 *,bool) override;
    void programRefreshRate() override;
    IOReturn applyColorState() override;
    IOReturn clearColorStateChange() override;
    IOReturn setRuntimeProperty(UInt32,UInt32) override;
    IOReturn setColorControl2(SInt32) override;
    IOReturn setColorControl3(SInt32) override;
    IOReturn setDisplayBrightness(UInt32) override;
    IOReturn setColorOptions(const UInt64 *,UInt32) override;
    IOReturn setColorBypass(UInt32) override;
    IOReturn setPixelBacklightModulation(bool) override;
    bool pixelBacklightActive() override;
    IOReturn applyPixelBacklight(OSObject *,OSObject *,const void *,UInt32) override;
    void processVblankTest() override;
    IOReturn setBrightnessCorrection(UInt32) override;
    IOReturn getGammaTable(N51H4::GammaTable *) override;
    IOReturn setGammaTable(const N51H4::GammaTable *) override;
    // H4 startup runs first. Under the native gate, start panel lookup,
    // publish block settings, restore color and register standard IOKit PM.
    bool startMobileH4Hardware(IOService *,const N51DisplayInterrupts::Callbacks &);
    bool startMobileControllerHardware(IOService *,const N51DisplayInterrupts::Callbacks &);
    // Called once under the framebuffer gate after provider/profile/timing
    // binding and boot-argument parsing, before panel lookup. Failure leaves
    // acquired refs owned.
    bool initializeControllerObjects(IOService *);
    void releaseControllerObjects(); // After physical halt and backend stop.
    void registerAccess(bool) override;
    void deactivatePlatformFunctions() override;
    void resetPipe() override;
    void free() override;
    void beginSwap() override;
    OSObject *getBlockDriver(UInt32) override;
    AppleARMFunction *getFunction(UInt32) override;
    void collectDisplayState(OSDictionary *) override;
    bool idleConditionActive() override;
    // Original N51 controller entries 383 and 396, respectively.
    void quiescePending(bool) override {}
    bool deferPowerDown() override { return false; }
    void setTimings(bool) override;
    // Called with the native framebuffer command gate held.
    void updateControllerPower() override;
    IOReturn enableBacklight(bool);
};
