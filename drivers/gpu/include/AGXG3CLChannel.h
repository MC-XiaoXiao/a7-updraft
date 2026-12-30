#ifndef A7_GPU_CL_CHANNEL_H
#define A7_GPU_CL_CHANNEL_H
#include "AGXG3Channel.h"
#include "AGXG3CLFirmwareWork.h"
class AGXG3FirmwareWorkPool;
class AGXG3FirmwareCommandStream;

/* The service owns/prepares the compute pool and stream. They remain live
 * through every channel's drain; this record itself is borrowed, as for TA/3D.
 * CL parameters come from firmwareEngineParametersGPU(2), never SharedParameters.
 */
struct AGXG3CLChannelConfiguration {
    UInt64 stamp_table_a_gpu, stamp_table_b_gpu, parameters_gpu;
    AGXG3FirmwareWorkPool *records;
    AGXG3FirmwareCommandStream *commands;
    bool cross_context_stamps;
    UInt8 controller_active, controller_mode; // Live sampler54/52, not power state.
};
class AGXG3CLChannel : public AGXG3Channel {
    OSDeclareDefaultStructors(AGXG3CLChannel)
    const AGXG3CLChannelConfiguration *configuration;
    AGXG3ChannelSubmissionState *submission_state;
public:
    bool initWorkChannel(AGXG3Accelerator *, const AGXG3ChannelOptions *,
        const AGXG3CLChannelConfiguration *, AGXG3ChannelSubmissionState *);
#if AGX_IOGPU_FAMILY
    void submitHardwareWork(IOGPUCommandDescriptor *) override;
#else
    void submitHardwareWork(IOAccelCommandDescriptor13 *) override;
#endif
};
static_assert(sizeof(AGXG3CLChannelConfiguration)==48,"source compute channel inputs");
#if !AGX_IOGPU_FAMILY
static_assert(sizeof(AGXG3CLChannel)==400,"source compute channel on retained13 FIFO");
#endif
#endif
