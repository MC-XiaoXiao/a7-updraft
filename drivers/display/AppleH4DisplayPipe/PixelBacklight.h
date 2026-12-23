/* Apple Inc. N51 PixelBacklightModulator::CustomParams and CLCD state. */
#pragma once
#include <stdint.h>

namespace N51H4 {
struct PixelBacklightParams {
    bool changed=false,overrideLPF=false;
    uint16_t reserved0=0;
    uint32_t lpf=0,lpf2=0;
    bool overrideSlopes=false;
    uint8_t reserved1[3]={};
    uint32_t lpfSlope=0,slope=0;
    bool overrideBacklight=false;
    uint8_t reserved2[3]={};
    uint32_t backlight=0;
};
static_assert(sizeof(PixelBacklightParams)==32,"selected DPB CustomParams ABI");
struct PixelBacklightState {
    PixelBacklightParams params;
    uint32_t delay=0,lastDim=0;
    uint8_t mode=0;
    bool active=false,enablePending=false,stopPending=false;
};
}
