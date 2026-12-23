/* Rate-control feedback and diagnostic interfaces used by the VXE380 IRQ. */
#ifndef A7_VXE_INTERRUPT_INTERNAL_H
#define A7_VXE_INTERRUPT_INTERNAL_H
#include "RestoredTypes.h"

// Native accumulate record passed at SP+0x40 in 0xfffffff0086f1140.
struct VXE380AccumulateStats {
    UInt32 bits;
    UInt8 fields4[48];
    UInt32 field52;
    UInt8 fields56[16];
    UInt64 field72;
    double motionX;
    double motionY;
};
static_assert(sizeof(VXE380AccumulateStats) == 96, "Donor Accumulate record");
static_assert(__builtin_offsetof(VXE380AccumulateStats, motionX) == 80, "Donor motion statistics");

// 0xfffffff008702f0c.
void AppleVXE380AccumulateDefaultRateControl(void *controller, void *frame,
    const VXE380AccumulateStats *, UInt8 *reencode);
// 0xfffffff0087071c4.
void AppleVXE380AccumulateStreamingRateControl(void *controller, void *frame,
    const VXE380AccumulateStats *, UInt8 *reencode, UInt8 *drop);
float VXE380RateControlSquareRoot(float value);
double VXE380ScaleForQuantizer(UInt32 quantizer);
UInt32 VXE380QuantizerForScale(double scale);
// 0xfffffff0086e8cdc and 0xfffffff0086e8098.
void AppleVXE380DumpClientInfo(void *client, UInt32 references, UInt32 dpbReferences);
void AppleVXE380DumpExchangeRegisters(AppleVXE380Driver *);
#endif
