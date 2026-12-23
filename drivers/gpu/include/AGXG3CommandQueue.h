#ifndef A7_GPU_G3_COMMAND_QUEUE_H
#define A7_GPU_G3_COMMAND_QUEUE_H
#include "IOAccel13CommandQueue.h"
#include "AGXG3ParameterManagement.h"
#include "AGXG3CLChannel.h"
#include "AGXG3Work.h"
class AGXG3CommandBuffer;
class AGXG3TimeStampQueue;
class AGXG3FastRenderTarget;
class AGXG3RenderTargetMemory;
class AGXG3SegmentResourceList;
class IOSimpleReporter;
class AGXG3BlockTimestampPool;
struct AGXG3GLSubmissionStatistics;

struct AGXG3QueueChannelStatistics {
    IOSimpleReporter *reporters[3];
    UInt64 channel_ids[3][4];
};
static_assert(sizeof(AGXG3QueueChannelStatistics)==120,"three registered reporter objects and twelve IDs");

struct AGXG3GraphicsEventTokens {
    UInt32 counts[4];
    const UInt16 *entries;
};

struct AGXG3KernelWorkCommand {
    IOAccelKernelCommand13 command;
    UInt32 flags, skip;
    UInt32 reserved[3];
    UInt32 auxiliary_units, auxiliary_offset, payload_bytes, payload_offset, engine;
};
static_assert(sizeof(AGXG3KernelWorkCommand)==48,"A7 Metal command8 and GPU header40");

// The actual enclosing packet bounds accompany the donor's two different
// auxiliary length units. Cores validate at their original side-effect stage.
struct AGXG3KernelAuxiliaryView {
    const UInt8 *data;
    UInt64 declared_bytes, available_bytes;
};

struct AGXG3QueueLanePolicy { UInt32 depth, maximum_channels, selection_mode; };
struct AGXG3CommandQueueConfiguration {
    AGXG3QueueLanePolicy lanes[3];
    UInt32 render_target_depth;
    AGXG3ParameterManagementConfiguration parameters;
    const AGXG3TAChannelConfiguration *ta;
    const AGXG3RenderChannelConfiguration *render;
    const AGXG3CLChannelConfiguration *compute;
    AGXG3ChannelSubmissionState *submission;
    const AGXG3QueueChannelStatistics *channel_statistics;
    AGXG3GLSubmissionStatistics *submission_statistics;
    bool track_aliases, serialize_resources, synchronous_submission;
    AGXG3BlockTimestampPool *block_timestamps;
};
static_assert(sizeof(AGXG3CommandQueueConfiguration)==144,"resolved Metal queue inputs");

/* Actual normal A7 Metal packets/lifetime/channels/recovery on13. The enclosing
 * service owns resolved configuration and prepared engine storage through
 * the final queue stop. No new normal policy values are inferred here.
 */
class AGXG3CommandQueue : public IOAccelCommandQueue2 {
    OSDeclareDefaultStructors(AGXG3CommandQueue)
protected:
    const AGXG3CommandQueueConfiguration *configuration = nullptr;
    struct Lane {
        AGXG3Channel *channels[4];
        UInt32 maximum, mode, index, count;
        AGXG3Channel *current;
    } lanes[3] = {};
    AGXG3ParameterManagement *parameters = nullptr;
    AGXG3FastRenderTarget *fast_target = nullptr;
    AGXG3RenderTargetMemory *render_target = nullptr;
    AGXG3CommandBuffer *commands = nullptr;
    AGXG3TimeStampQueue *timestamps = nullptr;
    UInt32 saved_priority;
    bool reset_pending;
    AGXG3TAWork ta_work;
    AGXG3RenderWork render_work;
    AGXG3CLWork compute_work;
    UInt32 sequences[3];
    AGXG3ContextWaitList recent_events;
    void releaseResources();
    // Original lazy factories: caller has selected a free virtual-channel slot.
    bool createNextChannel(UInt32 engine);
    bool chooseVirtualChannel(UInt32 engine, const AGXG3ContextWaitList *);
    bool chooseComputeVirtualChannel(const AGXG3ContextWaitList *);
    // Caller holds family access and has validated the compute payload.
    // The optional raw auxiliary view is validated at its donor stage.
    // Resource serialization matches the
    // family's token-table stride and registered runtime policy.
    void executeComputeWork(AGXG3SegmentResourceList *, const void *payload,
        const UInt16 *before, UInt32 beforeCount, const UInt16 *after, UInt32 afterCount,
        UInt64 startGPU, UInt64 endGPU, bool serializeResources, bool synchronous,
        const AGXG3KernelAuxiliaryView *auxiliary = nullptr);
    // Full normal graphics branches, with the same ownership/locking contract.
    // The outer private-packet parser supplies validated1480/664-byte payloads.
    void executeGraphicsWork(AGXG3SegmentResourceList *, UInt32 type, const void *payload,
        const AGXG3GraphicsEventTokens *, UInt64 startGPU, UInt64 endGPU,
        bool trackAliases, bool serializeResources, bool synchronous,
        const AGXG3KernelAuxiliaryView *auxiliary = nullptr);
public:
    void configureRuntime(const AGXG3CommandQueueConfiguration *);
    bool start(IOService *) override;
    bool commandQueueStart() override;
    void commandQueueStop() override;
    void processSegmentKernelCommand(IOAccelSegmentResourceList *, const IOAccelKernelCommand13 *,
                                    const IOAccelKernelCommand13 *) override;
    IOAccelSegmentResourceList *newSegmentResourceList(IOAccelShared2 *,
        const IOAccelResourceGroupList13 *, IOAccelSegmentListMemory13 *) override;
    void willSubmit() override;
    bool readyForSubmit() override;
    void waitForSubmit() override;
    void noteGPUReset(UInt32 guilty, UInt32 detail) override;
    void resetForFirmwareRestart();
};
static_assert(sizeof(AGXG3CommandQueue)==4176,"A7 queue state on1704-byte13 parent");
#endif
