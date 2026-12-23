#ifndef A7_GPU_AGXG3_GL_CONTEXT_H
#define A7_GPU_AGXG3_GL_CONTEXT_H
#include "IOAccel13GLContext.h"
#include "AGXG3ParameterManagement.h"
#include "AGXG3Channel.h"
#include "AGXG3Work.h"
class AGXG3AllocationList;
class AGXG3FastRenderTarget;
class AGXG3RenderTargetMemory;
class AGXG3TimeStampQueue;

struct AGXG3GLSubmissionStatistics {
    IOLock *lock;
    UInt32 submitted;
};
static_assert(sizeof(AGXG3GLSubmissionStatistics) == 16, "borrowed GL submission counter");

/* Service-resolved native policy. The service keeps the record, channel
 * configurations, statistics and submission state alive through context stop.
 */
struct AGXG3GLRuntimeConfiguration {
    UInt32 channel_depth, render_target_depth;
    AGXG3ParameterManagementConfiguration parameters;
    const AGXG3TAChannelConfiguration *ta;
    const AGXG3RenderChannelConfiguration *render;
    AGXG3ChannelSubmissionState *submission;
    AGXG3GLSubmissionStatistics *statistics;
    bool synchronous_submission;
};
static_assert(sizeof(AGXG3GLRuntimeConfiguration) == 88, "resolved GL runtime policy");

/* Source GL protocol/lifetime/work on the actual13 user-client prefix.
 * B0 uses the static IOKit method table. The enclosing service owns the
 * profile/runtime configuration and serializes their use.
 */
class AGXG3GLContext : public IOAccelGLContext2 {
    OSDeclareDefaultStructors(AGXG3GLContext)
    IOExternalMethod *agx_methods;
    const AGXG3GLMemoryProfile *memory_profile;
    AGXG3Channel *tiler_channel;
    AGXG3Channel *render_channel;
    OSObject *command_buffer;
    UInt32 priority;
    UInt32 background_pid;
    AGXG3AllocationList *current_allocations = nullptr;
    const AGXG3GLRuntimeConfiguration *runtime_configuration;
    AGXG3FastRenderTarget *fast_target = nullptr;
    AGXG3RenderTargetMemory *render_target = nullptr;
    AGXG3ParameterManagement *parameters = nullptr;
    AGXG3TimeStampQueue *timestamps = nullptr;
    AGXG3TAWork ta_work;
    AGXG3RenderWork render_work;
    UInt32 ta_sequence, render_sequence;
    bool serialize_tiling;
    void releaseTargets();
    void accountSubmission();
    void finishSubmission();
protected:
    virtual void processGPUCommand(IOAccelCommandStreamInfo13 &);
    virtual void executeGPUWork(IOAccelCommandStreamInfo13 &, UInt32 type,
                                const void *payload, AGXG3AllocationList *);
public:
    static IOExternalMethod *externalMethodTable();
    IOReturn setTilingSerialization(void *, void *, void *, void *, void *, void *);
    void configureProtocol(IOExternalMethod *, const AGXG3GLMemoryProfile *);
    void configureCommandBackend(AGXG3Channel *tiler, AGXG3Channel *render, OSObject *commands);
    void configureRuntime(const AGXG3GLRuntimeConfiguration *);
    IOExternalMethod *getTargetAndMethodForIndex(IOService **, UInt32) override;
    AGXG3GLMemoryInfo memoryInformation() override;
    void markCommandResource(void *) override;
    void retainedNativeMethod_225() override;
    void retainedNativeMethod_226() override;
    void processCommand(IOAccelCommandStreamInfo13 &) override;
    void processAlternateCommand(IOAccelCommandStreamInfo13 &) override;
    UInt32 requestedPriority() override;
    bool initGPUContext() override;
    void resetForFirmwareRestart();
    void cleanupGPUContext() override;
    IOAccelResource2 *allocateDataBuffer(bool, UInt32 dataClass) override;
    bool readyForSubmit() override;
    void waitForSubmit() override;
    void reportMemory(void *report) override;
};
static_assert(sizeof(AGXG3GLContext) == 6288, "source13 GL prefix and persistent A7 work");
#endif
