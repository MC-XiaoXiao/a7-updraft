#ifndef A7_GPU_AGXG3_WORK_CHANNEL_H
#define A7_GPU_AGXG3_WORK_CHANNEL_H
#include "AGXG3Channel.h"

/* Prepared A7 work images enter through the retained13 FIFO slot33. The owner
 * keeps configuration and shared submission state alive, serializes encoding,
 * and provides the fence dispatch endpoint with its power/lifecycle policy.
 */
class AGXG3TAChannel : public AGXG3Channel {
    OSDeclareDefaultStructors(AGXG3TAChannel)
    const AGXG3TAChannelConfiguration *configuration;
    AGXG3ChannelSubmissionState *submission_state;
public:
    bool initWorkChannel(AGXG3Accelerator *, const AGXG3ChannelOptions *,
                         const AGXG3TAChannelConfiguration *, AGXG3ChannelSubmissionState *);
#if AGX_IOGPU_FAMILY
    void submitHardwareWork(IOGPUCommandDescriptor *) override;
#else
    void submitHardwareWork(IOAccelCommandDescriptor13 *) override;
#endif
};

class AGXG3RenderChannel : public AGXG3Channel {
    OSDeclareDefaultStructors(AGXG3RenderChannel)
    const AGXG3RenderChannelConfiguration *configuration;
    AGXG3ChannelSubmissionState *submission_state;
    AGXG3ContextWaitList ta_dependencies;
public:
    AGXG3ContextWaitList *taDependencies() { return &ta_dependencies; }
    bool initWorkChannel(AGXG3Accelerator *, const AGXG3ChannelOptions *,
                         const AGXG3RenderChannelConfiguration *, AGXG3ChannelSubmissionState *);
#if AGX_IOGPU_FAMILY
    void submitHardwareWork(IOGPUCommandDescriptor *) override;
#else
    void submitHardwareWork(IOAccelCommandDescriptor13 *) override;
#endif
};
static_assert(sizeof(AGXG3ChannelSubmissionState) == 24, "shared submission counters and contexts");
#if !AGX_IOGPU_FAMILY
static_assert(sizeof(AGXG3TAChannel) == 400, "source TA on retained13 FIFO");
#endif
#if !AGX_IOGPU_FAMILY
static_assert(sizeof(AGXG3RenderChannel) == 464, "source render FIFO and persistent TA dependencies");
#endif
#endif
