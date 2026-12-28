#ifndef A7_GPU_AGXG3_B0_ACCELERATOR_H
#define A7_GPU_AGXG3_B0_ACCELERATOR_H
#include "AGXG3Accelerator.h"
#include "AGXG3GLContext.h"
#include "AGXG3ChannelDispatch.h"
#include "AGXG3Wake.h"
#include "AGXG3StampTables.h"
struct AGXG3CommandQueueConfiguration;
class AGXG3BlockTimestampPool;
class AGXG3MetalRuntime;
class AGXG3FirmwareSharedMemory;
struct AGXG3MetalServiceInputs;

/* The startup owner resolves cache policy and controller flags after firmware
 * mappings and owned stamp tables are live. The two optional statistics locks
 * remain live through the last GL client. This record itself is copied.
 */
struct AGXG3GLServiceInputs {
    IOOptionBits parameter_cache_mode;
    bool force_address_bit31, cross_context_stamps;
    UInt8 controller_active, controller_mode;
    bool synchronous_submission;
    IOLock *statistics_lock, *parameter_statistics_lock;
};
static_assert(sizeof(AGXG3GLServiceInputs) == 32, "resolved GL service inputs");

struct AGXG3GLServiceState {
    AGXG3GLRuntimeConfiguration runtime;
    AGXG3TAChannelConfiguration ta;
    AGXG3RenderChannelConfiguration render;
    AGXG3ChannelSubmissionState submission;
    AGXG3GLSubmissionStatistics statistics;
    AGXG3ParameterStatistics parameter_statistics;
};
static_assert(sizeof(AGXG3GLServiceState) == 208, "owned GL runtime and policies");

class AGXG3B0Accelerator : public AGXG3Accelerator {
    OSDeclareDefaultStructors(AGXG3B0Accelerator)
    friend class AGXG3ServiceRuntime;
    const AGXG3GLRuntimeConfiguration *gl_configuration;
    AGXG3ChannelDispatch channel_dispatch;
    AGXG3Wake wake_backend;
    AGXG3GLMemoryProfile memory_profile;
    AGXG3GLServiceState gl_state;
    AGXG3StampTables stamp_tables;
    const AGXG3CommandQueueConfiguration *metal_configuration = nullptr;
public:
    /* Prefix of the original uninitialized-kick recovery, under its existing
     * runtime gate/family serialization. Firmware stop/power/reset/reboot follow
     * separately; this entry must not be bound as the complete kick callback.
     */
    void prepareForFirmwareRestart(IOAccelChannel2 *invalidChannel);
    // Caller holds runtime gate/family serialization. Remaining owner and
    // firmware stop/power/reset/reboot stages follow separately.
    void resetGLContextsForFirmwareRestart();
    void resetCommandQueuesForFirmwareRestart();
    void resetForFirmwareRestart();
    void retireFirmwareStamps();
    void pruneForFirmwareRestart(IOAccelChannel2 *, IOAccelChannel2 *, bool allowGuilty);
    void cyclePowerForFirmwareRestart();
    void signalFirmwareRestartComplete();
    /* Cold hardware preparation after the native family global task exists.
     * Refresh follows preparation, before firmware data/reset/start. Complete
     * follows GPU stop, before the global task or firmware root is released.
     */
    bool prepareFirmwareGuardPage();
    void refreshFirmwareGuardPage();
    void completeFirmwareGuardPage();
    bool initStampTables(IOOptionBits cacheMode, const AGXG3EventMachineState *);
    void freeStampTables();
    void free() override;
    /* Native normal policy; optional debug depth/PB overrides are separate.
     * Native newContext(0) calls213 before family init/attach/start; GL195
     * initializes the context and its owned children afterwards.
     */
    void configureGLFactory(const AGXG3GLServiceInputs *);
    void setSamplerState(UInt8 active, UInt8 mode, bool synchronous);
    // Service-owned inputs and CL work storage outlive every Metal queue.
    void configureMetalFactory(const AGXG3CommandQueueConfiguration *);
    bool initMetalRuntime(AGXG3MetalRuntime *, AGXG3FirmwareSharedMemory *, const AGXG3MetalServiceInputs *);
    AGXG3BlockTimestampPool *blockTimestampPool() const;
    /* Startup has resolved and initialized the runtime, timers and sources.
     * Stop drains callbacks/timers before final release. Inputs remain borrowed;
     * the concrete fence endpoint and PM backend are owned by this service.
     */
    void configureExecution(const AGXG3WakeInputs *, const AGXG3ChannelDispatchInputs *,
                            UInt32 stream, UInt32 fenceMode, UInt8 requestedPower,
                            bool clientAccessEnabled);
    void prepareDeviceControl() { channel_dispatch.prepareSubmission(); }
    IOAccelGLContext2 *newGLContext() override;
    IOAccelCommandQueue2 *newCommandQueue() override;
    IOAccelBlockFence *newBlockFence() override;
    const AGXG3GLMemoryProfile *memoryProfile() const { return &memory_profile; }
};
static_assert(sizeof(AGXG3B0Accelerator) == sizeof(AGXG3Accelerator) + 1072, "G3 B0 service state");
#endif
