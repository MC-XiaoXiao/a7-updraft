#pragma once
#include "IOGPUFamily.h"
#include "AGXG3MemoryLayout.h"
#include "AGXG3FirmwareInterruptDispatch.h"
#include "AGXG3FirmwareResources.h"
#include "AGXG3StartupConfiguration.h"
#include "AGXG3StatisticsRuntime.h"
#include "AGXG3ContextManager.h"
#include "AGXG3ParameterManagement.h"
#include "AGXG3ParameterRegistry.h"
#include "AGXG3FirmwareChannelStorage.h"
#include "AGXG3CLWorkStorage.h"
#include "AGXG3TimeStampQueue.h"
#include "AGXG3FastRenderTarget.h"
#include "AGXG3RenderTargetMemory.h"
#include "AGXG3WorkChannel.h"
#include "AGXG3CLChannel.h"

class AGXAcceleratorG3_B0;

class AGXG3EventMachine : public IOGPUEventMachine {
    OSDeclareDefaultStructors(AGXG3EventMachine)
public:
    void writeStamp(SInt32, UInt32 *, UInt32) override;
    void resetBarriers(UInt32 *) override;
    bool acceptsBarrierList() override;
    void appendBarrier(UInt32 *, SInt32, UInt32) override;
    void signalStamp(SInt32, UInt32) override;
};

class AGXG3DeviceUserClient : public IOGPUDeviceUserClient {
    OSDeclareDefaultStructors(AGXG3DeviceUserClient)
#if AGX_IOGPU_DARWIN23
    bool private_state;
#endif
    AGXAcceleratorG3_B0 *accelerator();
public:
    IOExternalMethod *getTargetAndMethodForIndex(IOService **, UInt32) override;
    virtual IOReturn getLegacyInformation(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getHardwareInformation(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getDriverInformation(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getExtraInformation(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getInformation4(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getInformation6(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getInformation10(void *, void *, void *, void *, void *, void *);
#if AGX_IOGPU_DARWIN23
    IOReturn unsupportedRequest(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getInformation15(void *, void *, void *, void *, void *, void *);
#endif
};

class AGXG3Task : public IOGPUTask {
    OSDeclareDefaultStructors(AGXG3Task)
    AGXG3AddressSpace user_space;
    AGXG3VirtualAddressAllocator user_ranges;
    AGXG3VirtualAddressAllocator *ranges;
public:
    AGXG3ContextTask context;
    void publishPageTables();
    bool initGart(AGXAcceleratorG3_B0 *, task_t, bool);
    UInt64 allocateGPUAddress(IOGPUMemoryMap *) override;
    void deallocateGPUAddress(IOGPUMemoryMap *, UInt64) override;
    void free() override;
};

class AGXG3MemoryMap : public IOGPUMemoryMap {
    OSDeclareDefaultStructors(AGXG3MemoryMap)
    bool relative, flag16;
public:
    AGXG3VirtualRange range;
    bool initMap(IOGPU *, IOGPUTask *, IOGPUMemory *, UInt64, UInt32) override;
    UInt64 clientAddress() override;
    UInt64 getLength() override;
    bool mapGPUPageTable() override;
    bool unmapGPUPageTable() override;
};

class AGXG3Allocation : public IOGPUSysMemory {
    OSDeclareDefaultStructors(AGXG3Allocation)
public:
    union {
        struct { UInt32 stride, pages; } rows;
        struct { AGXG3TextureLayout layout; UInt16 padding; } planes[2];
    } geometry;
    bool second_plane;
    UInt8 control;
    UInt64 trailing;
    static AGXG3Allocation *withOptions(IOGPU *, task_t, void *, void *, UInt32, UInt64, bool);
    static AGXG3Allocation *withDescriptor(IOGPU *, void *, IOMemoryDescriptor *);
    IOMemoryDescriptor *memoryDescriptor() { return agx_gpu_backing_descriptor(this); }
    UInt8 &mode() { return gpuField<UInt8>(this, AGX_ALLOCATION_MODE); }
    void texture(const UInt8 *, UInt8);
    AGXG3MemoryLayout layout();
};

extern "C" bool agx_gpu_memory_resident(IOGPUMemory *);

// Driver-private render targets and parameter memory have no user handle.
// The native descriptor retains their maps until the last stamp retires.
class AGXG3WorkResource : public OSObject {
    OSDeclareDefaultStructors(AGXG3WorkResource)
    IOGPUMemoryMap *mapping;
    AGXG3ContextWaitList events[2];
    UInt32 uses;
public:
    static AGXG3WorkResource *newKernelResource(IOGPU *, IOGPUDevice *, UInt64, UInt32, UInt32, UInt32);
    IOGPUMemoryMap *memoryMap() { return mapping; }
    UInt64 kernelAddress(UInt32);
    UInt64 backingSize() { return mapping->memoryObject()->getLength(); }
    UInt64 metadataAddress(bool write = true) { return reinterpret_cast<UInt64>(&events[write ? 0 : 1]); }
    bool mappingChanged() { return !agx_gpu_memory_resident(mapping->memoryObject()); }
    bool prepare();
    void complete();
    UInt32 useCount() { return uses; }
    void beginChannelUse(IOGPUChannel *, bool);
    void endChannelUse(IOGPUChannel *);
    void releaseFromShared(IOGPUDevice *) { release(); }
    void free() override;
};

class AGXG3Resource : public IOGPUResource {
    OSDeclareDefaultStructors(AGXG3Resource)
public:
    UInt64 private_data[2];
#if AGX_IOGPU_DARWIN23
    UInt8 flags[5];
#else
    UInt8 flags[4];
#endif
    UInt64 private_b8;
#if AGX_IOGPU_DARWIN23
    AGXG3ContextWaitList waits[3];
#else
    AGXG3ContextWaitList waits[2];
#endif
    bool initialize(IOGPUDevice *, const void *, UInt64) override;
    UInt64 mappingOptions(const void *, UInt64) override;
    bool initResource(IOGPU *, IOGPUDevice *, UInt32) override;
    bool hasAccessFlag(unsigned index) const { return flags[index]; }
    void *native26() override;
    void native29() override;
    void native27() override;
    void *native28() override;
};

class AGXG3SegmentResourceList : public IOGPUSegmentResourceList {
    OSDeclareDefaultStructors(AGXG3SegmentResourceList)
    friend class AGXG3CommandQueue;
    struct Surface {
        void *object;
        UInt32 access;
    };
#if AGX_IOGPU_DARWIN23
    IOGPUWeakResourceSet *access[(AGX_LIST_RESOURCES - AGX_LIST_ACCESS) / sizeof(void *)];
#else
    IOGPUWeakResourceSet *access[10];
#endif
    IOGPUResourceSet *resources;
    UInt64 identifier;
    Surface *surfaces;
    UInt32 capacity, count;
#if AGX_IOGPU_DARWIN23
    struct Cursor { const UInt8 *begin, *end, *position; };
    virtual bool readGroups(IOGPUDevice *, Cursor *);
#else
    bool collect(IOGPUDevice *, const IOGPUResourceGroups *, const UInt8 *);
#endif
public:
    bool initWithResources(IOGPUDevice *, const IOGPUResourceGroups *, IOGPUDeviceShmem *) override;
    void recycle();
    void free() override;
};

class AGXG3BlockFence : public IOGPUBlockFence {
    OSDeclareDefaultStructors(AGXG3BlockFence)
public:
    UInt64 start_gpu, end_gpu, cpu_start, cpu_end;
};
static_assert(sizeof(AGXG3BlockFence) == AGX_IOGPUBlockFence_BYTES + 32);

class AGXG3CommandDescriptor : public IOGPUCommandDescriptor {
    OSDeclareDefaultStructors(AGXG3CommandDescriptor)
public:
    UInt32 engine;
    bool surface_fence;
#if AGX_IOGPU_DARWIN23
    bool inline_fences;
#endif
    AGXG3TAWork ta;
    union { AGXG3RenderWork render; AGXG3CLWork compute; };
    void attach(IOGPUMemoryMap *);
    UInt64 trace() { return gpuField<UInt64>(this, AGX_DESCRIPTOR_TRACE); }
};

class AGXG3Scheduler : public IOGPUScheduler {
    OSDeclareDefaultStructors(AGXG3Scheduler)
public:
    IOGPUWorkQueue *workQueueForChannel(SInt32) override;
};

struct AGXG3ChannelWrites {
    UInt8 prefix[AGX_TA_WRITE];
    UInt32 ta, render, compute;
};
static_assert(__builtin_offsetof(AGXG3ChannelWrites, render) == AGX_RENDER_WRITE);
static_assert(__builtin_offsetof(AGXG3ChannelWrites, compute) == AGX_CL_WRITE);

class AGXG3CommandQueue;
class AGXG3WorkQueue : public IOGPUWorkQueue {
    OSDeclareDefaultStructors(AGXG3WorkQueue)
#if AGX_IOGPU_DARWIN23
    UInt8 channel_state[AGX_AGXWorkQueue_BYTES - AGX_IOGPUWorkQueue_BYTES];
#endif
    static IOReturn submitAction(OSObject *, void *, void *, void *, void *);
public:
    AGXG3Channel *&first() { return gpuField<AGXG3Channel *>(this, AGX_WORK_QUEUE_FIRST); }
    AGXG3Channel *&second() { return gpuField<AGXG3Channel *>(this, AGX_WORK_QUEUE_SECOND); }
    AGXG3CommandQueue *commands() { return gpuField<AGXG3CommandQueue *>(this, AGX_WORK_QUEUE_COMMANDS); }
    void dispatch(IOGPUCommandDescriptor *) override;
    void restart() override;
    void free() override;
    virtual IOGPUChannel *faultChannel();
    virtual bool initChannels(AGXAcceleratorG3_B0 *, IOGPUCommandQueue *, UInt32, SInt32);
    virtual void resetChannels();
    virtual void retireChannels();
    virtual void publishWrites(const AGXG3ChannelWrites *);
#if AGX_IOGPU_DARWIN23
    virtual void native31() {}
#endif
    void setChannelPriority(UInt32);
};

class AGXG3CommandQueue : public IOGPUCommandQueue {
    OSDeclareDefaultStructors(AGXG3CommandQueue)
    friend class AGXG3WorkQueue;
    friend class AGXAcceleratorG3_B0;
    LIST_ENTRY(AGXG3CommandQueue) queue_link;
    AGXG3SegmentResourceList *cached;
    AGXG3WorkQueue *graphics, *compute;
    AGXG3ParameterManagement *parameters;
    AGXG3FastRenderTarget *fast;
    AGXG3RenderTargetMemory *target;
    AGXG3TimeStampQueue *timestamps;
    IOGPUMemoryMap *completion;
    AGXG3ContextWaitList records[36];
    UInt32 cursor, sequences[3], priority;
    AGXAcceleratorG3_B0 *owner();
    bool createChannels(UInt32);
    bool submit(AGXG3CommandDescriptor *, AGXG3SegmentResourceList *, const UInt8 *, const UInt32 *,
                UInt64, UInt64);
    void captureResources(AGXG3SegmentResourceList *, UInt32, AGXG3ContextWaitList *);
    void recordResources(AGXG3SegmentResourceList *, UInt32, AGXG3Channel *, AGXG3CommandDescriptor *);
public:
    bool initQueue(IOGPU *, IOGPUDevice *, const void *) override;
    void willSubmit() override;
    void updatePriority() override;
    void retireEvents() override;
    void processSegmentKernelCommand(IOGPUSegmentResourceList *, const sIOGPUKernelCommand *,
        const sIOGPUKernelCommand *, const UInt8 *, const UInt8 *,
        const sIOGPUCommandQueueCommandBufferArgs *) override;
    void resetForFirmwareRestart();
    IOGPUSegmentResourceList *newSegmentResourceList(IOGPUDevice *, const IOGPUResourceGroups *,
                                                      IOGPUDeviceShmem *) override;
    void recycleSegmentResourceList(IOGPUSegmentResourceList *) override;
    void free() override;
};

class AGXAcceleratorG3_B0 : public IOGPU {
    OSDeclareDefaultStructors(AGXAcceleratorG3_B0)
    friend class AGXG3Task;
    friend class AGXG3WorkQueue;
    friend class AGXG3Scheduler;
    friend class AGXG3CommandQueue;
    friend class AGXG3Channel;
    AGXG3ParameterIDManager parameter_ids;
    AGXG3ParameterRegistry managers;
    LIST_HEAD(, AGXG3CommandQueue) queues;
    AGXG3ParameterStatistics parameter_statistics;
    AGXG3FirmwareChannelStorage storage[3];
    AGXG3FirmwareWorkPool pools[6];
    AGXG3FirmwareCommandStream streams[2];
    AGXG3CLWorkStorage cl_storage;
    AGXG3ChannelSubmissionState submission;
    AGXG3TAChannelConfiguration ta_config;
    AGXG3RenderChannelConfiguration render_config;
    AGXG3CLChannelConfiguration cl_config;
    AGXG3WorkQueue *invalid_queue;
    UInt32 prepared_pools, prepared_streams, sequence;
    bool initWorkStorage();
    void freeWorkStorage();
    IOWorkLoop *grow_loop;
    IOInterruptEventSource *grow_source;
    AGXG3ParameterManagement *pending_growth;
    UInt32 growth_args[2];
    bool firmware_handled, recovering;
    static void growAction(OSObject *, IOInterruptEventSource *, int);
    static void restartUninitialized(void *);
    static IOReturn restartAction(OSObject *, void *, void *, void *, void *);
    friend class AGXG3DeviceUserClient;
    friend class AGXG3EventMachine;
    friend class AGXG3FirmwareInterruptDispatch;
    AGXG3PlatformDevice device;
    AGXG3StartupConfiguration configuration;
    AGXG3FirmwareResources resources;
    AGXG3ContextManager contexts;
    AGXG3FirmwareRuntime firmware;
    AGXG3FirmwareInterruptDispatch interrupts;
    AGXG3StatisticsRuntime statistics;
    AGXG3FirmwareKick kick;
    AGXG3Fender fender;
    AGXG3Bus bus, fender_bus;
    IOWorkLoop *loop;
    IOLock *trace_lock;
    IOBufferMemoryDescriptor *stamp_memory[2];
    AGXG3VirtualRange stamp_range[2];
    UInt32 *stamps[2];
#if AGX_IOGPU_DARWIN23
    UInt32 hardware[AGX_PRIVATE_0_OUTPUT_BYTES / sizeof(UInt32)];
#else
    UInt32 hardware[30];
#endif
    bool family_started, contexts_ready, firmware_ready, powered;
    IOBufferMemoryDescriptor *firmware_guard;
    static IOReturn bootAction(OSObject *, void *, void *, void *, void *);
    static IOReturn stopAction(OSObject *, void *, void *, void *, void *);
    bool initFirmware(IOService *, const void *);
    bool initStamps();
    void power(bool);
    void unwind(IOService *);
    static void messageFromFirmware(void *, const AGXG3FirmwareEvent *);
public:
    IOService *probe(IOService *, SInt32 *) override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    void free() override;
    IOReturn configureReport(IOReportChannelList *, IOReportConfigureAction, void *, void *) override;
    IOReturn updateReport(IOReportChannelList *, IOReportUpdateAction, void *, void *) override;
    IOMemoryDescriptor *completionMemory(UInt32 *) override;
    IOGPUEventMachine *newEventMachine() override;
    IOGPUTask *createTask(task_t) override;
    void getDeviceInfo(void *) override;
    UInt64 calculateMemoryCapacity(UInt64) override;
    bool configureDevice(IOService *) override;
    void stopDevice() override;
    IOGPUTask *createKernelGPUTask() override;
    IOGPUDeviceUserClient *newDeviceUserClient() override;
    IOGPUCommandQueue *newCommandQueue() override;
    IOGPUMemory *newMemory() override;
    IOGPUResource *newResource() override;
    IOGPUMemoryMap *newMemoryMap() override;
    IOGPUBlockFence *newBlockFence() override;
    void prepareDeviceControl();
    IOGPUScheduler *newScheduler() override;
    IOOptionBits commandBufferCacheMode() { return AGXG3FirmwareResources::normalOptions()->firmware_cache_mode; }
    AGXG3ParameterIDManager *parameterIDs() { return &parameter_ids; }
    AGXG3ParameterRegistry *parameterRegistry() { return &managers; }
    AGXG3FirmwareChannelStorage *firmwareChannelStateStorage() { return &storage[0]; }
    AGXG3FirmwareChannelStorage *firmwareChannelRingStorage() { return &storage[1]; }
    enum FirmwareWorkPool { TAWork, BarrierWork, Auxiliary5Work, Auxiliary6Work };
    enum FirmwareRenderWorkPool { RenderWork, StandaloneRenderWork };
    AGXG3FirmwareWorkPool *firmwareWorkPool(FirmwareWorkPool i) { return &pools[i]; }
    AGXG3FirmwareWorkPool *renderFirmwareWorkPool(FirmwareRenderWorkPool i) { return &pools[4+i]; }
    AGXG3FirmwareCommandStream *firmwareCommandStream() { return &streams[0]; }
    AGXG3FirmwareCommandStream *renderFirmwareCommandStream() { return &streams[1]; }
};
