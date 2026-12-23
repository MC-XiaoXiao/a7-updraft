/* 16H88 AppleS5L8960XSOCTuner::displayStateChanged, 0xfffffff00867c104.
 * State 2 is framebuffer caching. A failed cache entry leaves the MCC state
 * pending while the already completed device/display transition is retained.
 */
#pragma once
#include <stdint.h>

struct S5L8960XTuningState {
    uint32_t mcc = 4;
    uint32_t display = 2;

    template<class Backend>
    void update(uint32_t activity0, uint32_t activity1, bool displayOn, Backend &backend)
    {
        const uint32_t nextMCC = displayOn ? ((activity0 || activity1) ? 1 : 2) : 0;
        if (display != uint32_t(displayOn)) {
            for (uint32_t i = 0; i < backend.deviceCount(); i++)
                backend.setDeviceState(i, !displayOn);
            display = displayOn;
        }
        if (mcc == nextMCC) return;
        if (nextMCC == 2 && mcc != 2) {
            if (!backend.setFramebufferCaching(true)) return;
        } else if (nextMCC != 2 && mcc == 2) {
            backend.setFramebufferCaching(false);
        }
        backend.setMCCConfig(nextMCC);
        mcc = nextMCC;
    }

    void resume() { mcc = 4; display = 2; }
};
