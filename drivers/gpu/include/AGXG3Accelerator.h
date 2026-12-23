#ifndef A7_GPU_AGXG3_ACCELERATOR_H
#define A7_GPU_AGXG3_ACCELERATOR_H
#include "IOAccel13Accelerator.h"
#include "AGXG3PlatformDevice.h"
#include "AGXG3FirmwareCommandStream.h"
#include "AGXG3FirmwareWorkPool.h"
#include "AGXG3FirmwareChannelStorage.h"
#include "AGXG3Fence.h"
#include "AGXG3ParameterIDManager.h"
#include "AGXG3ParameterRegistry.h"

class AGXG3SharedPageTables;
class AGXG3FirmwareResources;
class AGXG3ContextManager;
struct AGXG3EventMachineState;
class AGXG3Wake;
class AGXG3TimeStampQueue;
class AGXG3FastRenderTarget;
class AGXG3FirmwareRuntime;
struct AGXG3FirmwareKick;

/* Memory factories on the real iOS13 service prefix. Hardware/channel/profile
 * interfaces stay abstract until implemented; this class cannot be published
 * as a complete accelerator. The enclosing service owns and serializes the
 * event machine, shared tables and context manager throughout factory use.
 */
class AGXG3Accelerator : public IOGraphicsAccelerator2 {
    OSDeclareAbstractStructors(AGXG3Accelerator)
    friend class AGXAcceleratorG3_B0;
    AGXG3FirmwareResources *firmware_resources;
    AGXG3ContextManager *context_manager;
    IOOptionBits table_cache_mode;
    UInt8 gpu_page_shift;
    IOMemoryDescriptor *completion_memory;
    const AGXG3EventMachineState *event_state;
    AGXG3PlatformDevice platform_device;
    UInt64 device_configuration_flags;
    UInt32 command_wait_count;
    IOOptionBits command_cache_mode;
    AGXG3FirmwareCommandStream ta_command_stream;
    bool ta_command_stream_ready = false;
    AGXG3FirmwareWorkPool work_pools[4];
    UInt32 work_pools_prepared = 0;
    AGXG3FirmwareChannelStorage channel_storage[2];
    AGXG3FirmwareCommandStream render_command_stream;
    AGXG3FirmwareWorkPool render_work_pools[2];
    UInt32 render_work_pools_prepared = 0;
    bool render_command_stream_ready = false;
    AGXG3FenceEnvironment fence_environment;
    AGXG3FenceManager fence_manager;
    UInt32 fence_mode;
    AGXG3Wake *power_management;
    UInt8 requested_power;
    bool client_access_enabled;
    AGXG3FirmwareChannelStorage timestamp_storage;
    AGXG3ParameterIDManager parameter_ids;
    AGXG3ParameterRegistry parameter_registry;
    static IOReturn submitFenceAction(OSObject *, void *accelerator, void *arguments, void *, void *);
public:
    void lockFamilyAccess();
    bool tryLockFamilyAccess();
    void unlockFamilyAccess();
    bool initParameterIDs() { return parameter_ids.init(eventMachine()); }
    SInt32 firmwareContextForChannel(UInt32 channel) const;
    AGXG3ParameterIDManager *parameterIDs() { return &parameter_ids; }
    AGXG3ParameterRegistry *parameterRegistry() { return &parameter_registry; }
    /* Configure after family/runtime/context initialization and before PM
     * registration. Initial policy comes from the service's startup stage.
     * The service retains the backend through PM stop and final client use.
     */
    void configurePowerManagement(AGXG3Wake *, UInt8 requestedPower, bool clientAccessEnabled);
    void setClientAccessEnabled(bool);
    /* Caller already holds the retained family lock, as native submit paths.
     * Sleeps on the same owned byte that setClientAccessEnabled wakes.
     */
    void waitForClientAccess(UInt32 processID, UInt64 traceIdentifier, UInt32 kind);
    IOReturn setPowerState(unsigned long, IOService *) override;
    /* IRQ/work-loop follow-up, under the runtime gate, for a pending PM0. */
    void completePowerOff();
    /* Gated idle-timer action, using the same PM request byte as155/IRQ. */
    void stopForIdle();
    void signalRetiredFirmwareWork();
    void resetTaskContextsForFirmwareRestart();
    void configureFences(const AGXG3FenceEnvironment *, UInt32 mode);
    void freeFences();
    AGXG3FenceManager *fenceManager() { return &fence_manager; }
    UInt32 fenceMode() const { return fence_mode; }
    bool idlePowerOff() const { return (device_configuration_flags & 0x100) != 0; }
    bool idlePowerOffEnabled() const { return (device_configuration_flags & 1) != 0; }
    IOReturn submitFirmwareChannel(AGXG3FenceChannel *, UInt32 write, UInt8 suppress);
    bool initFirmwareChannelStorage(UInt32 effectiveDepth);
    void freeFirmwareChannelStorage();
    AGXG3FirmwareChannelStorage *firmwareChannelStateStorage() { return &channel_storage[0]; }
    AGXG3FirmwareChannelStorage *firmwareChannelRingStorage() { return &channel_storage[1]; }
    bool initFirmwareTimestampStorage();
    void freeFirmwareTimestampStorage();
    AGXG3TimeStampQueue *newTimeStampQueue(bool forceAddressBit31);
    AGXG3FirmwareChannelStorage *firmwareTimestampStorage() { return &timestamp_storage; }
    AGXG3FastRenderTarget *newFastRenderTarget();
    enum FirmwareWorkPool { TAWork, BarrierWork, Auxiliary5Work, Auxiliary6Work };
    bool initFirmwareWorkStorage(UInt32 requestedTA, UInt32 requestedBarriers, bool forceAddressBit31);
    void freeFirmwareWorkStorage();
    AGXG3FirmwareWorkPool *firmwareWorkPool(FirmwareWorkPool type) { return &work_pools[type]; }
    bool initFirmwareCommandStream(UInt32 slots, bool forceAddressBit31);
    void freeFirmwareCommandStream();
    AGXG3FirmwareCommandStream *firmwareCommandStream() { return &ta_command_stream; }
    enum FirmwareRenderWorkPool { RenderWork, StandaloneRenderWork };
    bool initRenderFirmwareWorkStorage(UInt32 requestedNormal, UInt32 requestedStandalone, bool forceAddressBit31);
    void freeRenderFirmwareWorkStorage();
    AGXG3FirmwareWorkPool *renderFirmwareWorkPool(FirmwareRenderWorkPool type) { return &render_work_pools[type]; }
    AGXG3FirmwareCommandStream *renderFirmwareCommandStream() { return &render_command_stream; }
    void configureCommandBuffers(UInt32 waitCount, IOOptionBits cacheMode);
    IOOptionBits commandBufferCacheMode() const { return command_cache_mode; }
    UInt64 firmwareEngineParametersGPU(UInt32 engine) const;
    const UInt32 *firmwareChannelContexts() const;
    /* After family207/globalTask, before firmware staging and task clients.
     * Runtime/kick records outlive the manager; init leaves it not running.
     */
    bool initContextManagement(AGXG3FirmwareRuntime *, const AGXG3FirmwareKick *, UInt32 intervalSeconds);
    UInt32 gpuPageBytes() const { return UInt32(1) << gpu_page_shift; }
    void configureMemoryFactories(AGXG3FirmwareResources *, AGXG3ContextManager *,
                                  IOOptionBits tableCacheMode, UInt8 gpuPageShift);
    void configureEventMachine(IOMemoryDescriptor *, const AGXG3EventMachineState *);
    UInt64 calculateMemoryCapacity(UInt64) override;
    bool configureDevice(IOService *) override;
    void getDeviceInfo(IOAccelDeviceInfo13 *) override;
    void free() override;
    const AGXG3PlatformDevice *platformDevice() const;
    IOMemoryDescriptor *completionMemory(UInt32 *byteOffset) override;
    IOAccelEventMachine2 *newEventMachine() override;
    IOAccelTask *createTask() override;
    IOAccelTask *createGlobalTask() override;
    IOAccelMemory *newMemory() override;
    IOAccelResource2 *newResource() override;
    IOAccelMemoryMap *newMemoryMap() override;
    IOAccelShared2 *newShared() override;
    /* Retain the original13 no-op/null defaults rather than manufacturing
     * successful implementations for these optional hooks.
     */
    void retainedNativeMethod_206() override;
    void retainedNativeMethod_214() override;
    void retainedNativeMethod_218() override;
};
static_assert(sizeof(AGXG3Accelerator) == sizeof(IOGraphicsAccelerator2) + 1376, "G3 accelerator state");
#endif
