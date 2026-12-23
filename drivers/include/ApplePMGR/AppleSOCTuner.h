/* Declaration of the stock provider, not an implementation of AppleSOCTuner.
 * Private storage is sized from the selected provider's OSMetaClass at build
 * time. Inherited slots come from the selected XNU headers and C++ compiler.
 * 19H422 inserts two native hooks before the MCC name getter.
 */
#pragma once
#include <IOKit/IOService.h>
#include "NativePlatformLayout.h"

static_assert(sizeof(IOService) == NATIVE_IO_SERVICE_SIZE,
              "XNU headers disagree with the selected provider's IOService layout");

struct ARMDisplayTuningState {
    UInt32 activity[2];
    UInt32 displayOn;
};

class AppleSOCTuner : public IOService {
    OSDeclareAbstractStructors(AppleSOCTuner)
    UInt8 nativeState[NATIVE_APPLE_SOC_TUNER_SIZE - sizeof(IOService)];
public:
    IOReturn configureReport(IOReportChannelList *, IOReportConfigureAction, void *, void *) override;
    IOReturn updateReport(IOReportChannelList *, IOReportUpdateAction, void *, void *) override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *) override;
    IOReturn message(UInt32, IOService *, void *) override;
    // Semantic names reconstructed from call sites; these are virtual calls.
    virtual void initializeTuning();
    virtual void displayStateChanged(const ARMDisplayTuningState *) = 0;
    virtual void quiesceTuning();
    virtual void resumeTuning();
#if NATIVE_TUNER_EXTRA_HOOKS
    virtual void nativeHook0();
    virtual void nativeHook1();
#endif
    virtual UInt64 getMCCConfigName(UInt32);
};

static_assert(sizeof(AppleSOCTuner) == NATIVE_APPLE_SOC_TUNER_SIZE,
              "AppleSOCTuner storage does not match the selected provider");

/* Named link aliases for the stock base's nonvirtual helpers. The shared ABI
 * extractor discovers them through a stock subclass's call graph in the
 * selected image; no firmware addresses or slot numbers live in this header.
 */
extern "C" {
UInt32 n51_tuner_device_count(AppleSOCTuner *);
void n51_tuner_set_device_state(AppleSOCTuner *, UInt32, UInt32);
bool n51_tuner_set_fb_cache(AppleSOCTuner *, bool);
void n51_tuner_set_mcc_config(AppleSOCTuner *, UInt32);
}
