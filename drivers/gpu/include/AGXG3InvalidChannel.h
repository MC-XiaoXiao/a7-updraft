#ifndef A7_GPU_G3_INVALID_CHANNEL_H
#define A7_GPU_G3_INVALID_CHANNEL_H
#include "IOAccel13Channel.h"
class AGXG3B0Accelerator;
class AGXG3ServiceRuntime;

/* Logical127 is the original firmware/global-error channel. It has a real
 * native13 one-entry FIFO, but never submits GPU work. */
class AGXG3InvalidChannel : public IOAccelFIFOChannel2 {
    OSDeclareDefaultStructors(AGXG3InvalidChannel)
    AGXG3ServiceRuntime *runtime;
public:
    using IOAccelFIFOChannel2::init;
    bool init(AGXG3B0Accelerator *, AGXG3ServiceRuntime *);
    void restart() override;
    void submitHardwareWork(IOAccelCommandDescriptor13 *) override;
    void resetHardwareAndReplay() override;
    const char *hardwareDiagnosis(UInt32 *) override;
};
static_assert(sizeof(AGXG3InvalidChannel) == 240, "native13 FIFO plus borrowed service runtime");
#endif
