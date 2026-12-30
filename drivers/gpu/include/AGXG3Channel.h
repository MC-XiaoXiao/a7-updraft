#ifndef A7_GPU_AGXG3_CHANNEL_H
#define A7_GPU_AGXG3_CHANNEL_H
#if AGX_IOGPU_FAMILY
#include "AGXG3WorkTypes.h"
class AGXG3Task;
struct AGXG3WorkImage {
    const void *dispatch;
    AGXG3Task *task;
    IOGPUCommandQueue *context;
    UInt64 reserved[3];
    UInt32 wordCount, reserved52;
    OSObject *submission;
    UInt64 traceIdentifier, reserved72;
};
static_assert(sizeof(AGXG3WorkImage) == 80);
#else
#include "IOAccel13Channel.h"
#endif
#include "AGXG3FirmwareChannelRing.h"
#include "AGXG3TAFirmwareWork.h"
#include "AGXG3RenderFirmwareWork.h"
#if !AGX_IOGPU_FAMILY
#include "AGXG3Fence.h"
#endif
#include "AGXG3FirmwareWorkQueues.h"
#if !AGX_IOGPU_FAMILY
class AGXG3Accelerator;
#endif

struct AGXG3ChannelOptions {
    UInt32 process_id;
    SInt32 type;
    UInt32 depth;
    UInt32 entry_bytes;
    UInt32 total_bytes;
    bool force_address_bit31;
    UInt8 firmware_lane;
    UInt64 auxiliary_gpu;
};

struct AGXG3TAChannelConfiguration {
    UInt64 stamp_table_a_gpu;
    UInt64 stamp_table_b_gpu;
    UInt64 parameters_gpu;
    bool cross_context_stamps;
    // Historical field names; these are live sampler54/52, not power state.
    UInt8 controller_active;
    UInt8 controller_mode;
};

struct AGXG3RenderChannelConfiguration {
    UInt64 stamp_table_a_gpu;
    UInt64 stamp_table_b_gpu;
    UInt64 parameters_gpu;
    bool cross_context_stamps;
    UInt8 controller_active;
    UInt8 controller_mode;
};

/* Shared by the TA/render channels, replacing the donor's firmware+1624/1632
 * and accelerator+5888 fields. The enclosing driver owns and serializes it.
 */
struct AGXG3ChannelSubmissionState {
    UInt64 last_trace_identifier;
    UInt64 allocation_polls;
    const UInt32 *channel_contexts;
};

/* G3 firmware storage on the retained13 FIFO. The owner keeps its event
 * machine, global task and channel storage alive until final release, and
 * quiesces hardware users before release. AGXG3WorkChannel supplies concrete
 * TA/3D FIFO33; the enclosing service supplies its live dispatch/power policy.
 */
#if AGX_IOGPU_FAMILY
class AGXG3Channel : public IOGPUChannel {
#else
class AGXG3Channel : public IOAccelFIFOChannel2 {
#endif
    OSDeclareAbstractStructors(AGXG3Channel)
    AGXG3Accelerator *owner;
    UInt32 metadata_id = 0xffffffff;
    UInt32 ring_id = 0xffffffff;
    void *metadata_cpu = nullptr;
    UInt64 metadata_gpu = 0;
    AGXG3FirmwareChannelIndices *indices = nullptr;
    UInt64 indices_gpu = 0;
    UInt64 auxiliary_gpu;
    UInt32 ring_count;
    UInt32 process_id;
    SInt32 type;
    bool force_address_bit31;
    bool first_submit;
    AGXG3FirmwareChannelRing ring;
    UInt32 usage_counter = 0;
    UInt32 first_barrier_write = 0;
    UInt32 preferred_dependency_channel = 0;
#if AGX_IOGPU_FAMILY
    UInt8 lane;
    bool posted;
#else
    AGXG3FenceChannel fence_state;
#endif
    void initializeFirmwareData();
    void accountFirmwareUsage();
protected:
    UInt32 appendFirmwareRecord(UInt64 gpu) { return ring.append(gpu); }
    AGXG3Accelerator *accelerator() const { return owner; }
    SInt32 channelType() const { return type; }
    bool &firstSubmission() { return first_submit; }
    bool forceAddressBit31() const { return force_address_bit31; }
#if AGX_IOGPU_FAMILY
    bool beginHardwareWork(AGXG3WorkImage *, AGXG3ChannelSubmissionState *, AGXG3ContextWaitList *);
    void finishHardwareWork(AGXG3WorkImage *, AGXG3ChannelSubmissionState *);
#else
    bool beginHardwareWork(IOAccelCommandDescriptor13 *, AGXG3ChannelSubmissionState *,
                           AGXG3ContextWaitList *);
    void finishHardwareWork(IOAccelCommandDescriptor13 *, AGXG3ChannelSubmissionState *);
#endif
public:
#if AGX_IOGPU_FAMILY
    using IOGPUChannel::initChannel;
#endif
    bool initChannel(AGXG3Accelerator *, const AGXG3ChannelOptions *);
    /* Encode a prepared A7 TA image into owned pools/stream/ring. Caller has
     * resolved task/context/dependencies, owns the wait snapshot, and serializes
     * shared storage. No scheduler eligibility, power transition or kick here.
     */
    UInt32 encodeTAWork(const AGXG3TAWork *, const AGXG3TAChannelConfiguration *,
                        const AGXG3ContextWaitList *, const UInt32 *channelContexts, UInt64 *polls);
    UInt32 encodeRenderWork(AGXG3RenderWork *, const AGXG3RenderChannelConfiguration *,
                            const AGXG3ContextWaitList *, const UInt32 *channelContexts, UInt64 *polls);
    void preferRenderDependency(UInt32 channel) { preferred_dependency_channel = channel; }
    UInt32 firstRenderBarrierWrite() const { return first_barrier_write; }
#if !AGX_IOGPU_FAMILY
    void reportMemory(void *report, UInt32 processID);
    void acquireLogicalChannel();
#endif
    void setPriority(UInt32 priority, UInt64 reserved0, UInt64 reserved1);
#if AGX_IOGPU_FAMILY
    void free() override;
    void resetForFirmwareRestart();
    UInt32 firmwareWrite() const { return indices->write; }
    void publishWrite(UInt32);
    void setSurfaceFence(bool value) { first_submit = value; }
#else
    OSObject *fenceOperation(void *, UInt32 operation) override;
    /* Records are already encoded. Enter the real native gate, resolve the
     * current fence batch, then call the configured dispatch endpoint. Power
     * orchestration belongs to the enclosing driver's dispatch endpoint.
     */
    IOReturn submitEncodedWork(UInt8 suppress);
    AGXG3FenceChannel *firmwareFenceState() { return &fence_state; }
    AGXG3FirmwareChannelSubmission firmwareSubmission(UInt32 write) const;
    void completeFirmware();
    /* First recovery phase: mark queued contexts/submission records, preserving
     * native FIFO pointers and ownership until later reset/release phases.
     */
    void markQueuedWorkForFirmwareRestart();
    void markFirmwareSubmissionError(UInt32 stamp, UInt32 error);
    void pruneForFirmwareRestart(bool guilty, UInt32 reason);
    void resetForFirmwareRestart();
    void free() override;
    void restart() override;
    void resetHardwareAndReplay() override;
    const char *hardwareDiagnosis(UInt32 *) override;
#endif
    void *firmwareMetadata() const { return metadata_cpu; }
    UInt64 firmwareMetadataGPU() const { return metadata_gpu; }
    AGXG3FirmwareChannelIndices *firmwareIndices() const { return indices; }
    UInt64 firmwareIndicesGPU() const { return indices_gpu; }
};
static_assert(sizeof(AGXG3ChannelOptions) == 32, "source G3 channel configuration");
static_assert(sizeof(AGXG3TAChannelConfiguration) == 32, "source TA hardware inputs");
static_assert(sizeof(AGXG3RenderChannelConfiguration) == 32, "source render hardware inputs");
#if !AGX_IOGPU_FAMILY
static_assert(sizeof(AGXG3Channel) == 384, "native13 FIFO with source firmware and fence ownership");
#endif
#endif
