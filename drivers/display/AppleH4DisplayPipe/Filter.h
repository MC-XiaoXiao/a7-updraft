/* Reconstructed Apple N51 H4 5/9-tap fixed-point video filter generation. */
#pragma once
#include "Registers.h"

namespace N51H4 {
// Weight inside the native generator's bounded sampling window. Samples
// outside that window are zero before the original kernel helper is called.
int32_t filterWeight(unsigned taps,int32_t position);
int32_t generateFilter(unsigned taps,double scale,uint32_t *coefficients,size_t words);
int32_t stageHorizontalFilter(Registers &,uint32_t offset,double scale);
int32_t stageVerticalFilter(Registers &,uint32_t offset,double scale);
}
