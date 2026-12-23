#include <ApplePMGR/AppleSOCTuner.h>
#include <IOKit/IOLib.h>
#include "TuningState.h"

class AppleS5L8960XSOCTuner : public AppleSOCTuner {
    OSDeclareDefaultStructors(AppleS5L8960XSOCTuner)
    S5L8960XTuningState state;
public:
    bool start(IOService *) override;
    void initializeTuning() override;
    void displayStateChanged(const ARMDisplayTuningState *) override;
    void quiesceTuning() override;
    void resumeTuning() override;
    UInt64 getMCCConfigName(UInt32) override;
};

OSDefineMetaClassAndStructors(AppleS5L8960XSOCTuner, AppleSOCTuner)

namespace {
struct StockBackend {
    AppleSOCTuner *tuner;
    UInt32 deviceCount() { return n51_tuner_device_count(tuner); }
    void setDeviceState(UInt32 index, UInt32 value) { n51_tuner_set_device_state(tuner, index, value); }
    bool setFramebufferCaching(bool enable) { return n51_tuner_set_fb_cache(tuner, enable); }
    void setMCCConfig(UInt32 config) { n51_tuner_set_mcc_config(tuner, config); }
};
}

bool AppleS5L8960XSOCTuner::start(IOService *provider)
{
    const bool started = AppleSOCTuner::start(provider);
    if (started) IOLog("AppleS5L8960XSOCTuner: native base started\n");
    return started;
}

void AppleS5L8960XSOCTuner::displayStateChanged(const ARMDisplayTuningState *display)
{
    StockBackend backend {this};
    state.update(display->activity[0], display->activity[1], display->displayOn != 0, backend);
}

// Both hooks contain RET in the original N51AP subclass.
void AppleS5L8960XSOCTuner::initializeTuning() {}
void AppleS5L8960XSOCTuner::quiesceTuning() {}
void AppleS5L8960XSOCTuner::resumeTuning() { state.resume(); }

UInt64 AppleS5L8960XSOCTuner::getMCCConfigName(UInt32 index)
{
    // Original 64-bit IOReport labels, not C-string pointers.
    static const UInt64 labels[] = {0x44495350204f4646ULL, 0x44495350204f4e00ULL, 0x4642204341434845ULL};
    return index < sizeof(labels) / sizeof(labels[0]) ? labels[index] : 0;
}
