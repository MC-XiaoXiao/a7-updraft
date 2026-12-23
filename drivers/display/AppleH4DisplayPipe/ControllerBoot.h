/* Reconstructed from Apple Inc., N51/16H88 startup block state. */
#pragma once
#include <stdint.h>

namespace N51H4 {
struct GammaTable {
    uint32_t channels[3][257]={};
};
static_assert(sizeof(GammaTable)==3084,"iOS 13 IOMFB gamma table ABI");
struct ControllerBootState {
    bool forceBlocks[19]={};
    bool panicOnDiscrepancy=true;
    uint8_t panelDepth=3; // IOMFB::BitDepth::EightBits
    bool ditherMatchesPanel=false,dpbPWM=false,dpbGamma=false;
};
struct ControllerRuntimeState {
    bool requestPixelBacklightModulation=false,gammaCorrection=false;
    bool dither=false,darkEnhancer=false;
    uint32_t brightnessCorrection=0;
    GammaTable gamma;
};
}
