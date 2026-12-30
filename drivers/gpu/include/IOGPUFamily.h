#pragma once
#include "IOAccelFamilyABI.h"
#include "AGXG3NativeEvents.h"
#include <IOKit/IOUserClient.h>
#include <IOKit/IOBufferMemoryDescriptor.h>
#include <IOKit/IORangeAllocator.h>

// Opaque entries only carry the original function pointer in a
// subclass vtable. Do not call them through a fabricated prototype.
#define GPU_SLOT(cls, index) __asm__("_agx_" #cls "_" #index)
#define GPU_OPAQUE(cls, index) virtual void native##index() GPU_SLOT(cls, index)
#define GPU_PREFIX(cls, base) \
    OSDeclareAbstractStructors(cls) \
    alignas(UInt64) UInt8 state[AGX_##cls##_BYTES - sizeof(base)]; \
public:

template<class T> inline T &gpuField(void *object, unsigned offset)
{
    return *reinterpret_cast<T *>(static_cast<UInt8 *>(object) + offset);
}

class IOGPUTask;
class IOGPUMemory;
class IOGPUMemoryMap;
class IOGPUResource;
class IOGPUEventMachine;
class IOGPUCommandQueue;
class IOGPUDevice;
class IOGPUDeviceUserClient;
class IOGPUChannel;
class IOGPUScheduler;
class IOGPUWorkQueue;
class IOGPUCommandDescriptor;
class IOGPUBlockFence;
class IOGPUSegmentResourceList;
class IOGPUDeviceShmem;
struct IOGPUResourceGroups;
struct sIOGPUKernelCommand;
struct sIOGPUCommandQueueCommandBufferArgs;

class IOAcceleratorES : public IOService {
    OSDeclareAbstractStructors(IOAcceleratorES)
};

class IOGPU : public IOAcceleratorES {
    GPU_PREFIX(IOGPU, IOAcceleratorES)
    using IOService::newUserClient;
    void free() GPU_SLOT(IOGPU, 14) override;
    IOReturn configureReport(IOReportChannelList *, IOReportConfigureAction, void *, void *) GPU_SLOT(IOGPU, 81) override;
    IOReturn updateReport(IOReportChannelList *, IOReportUpdateAction, void *, void *) GPU_SLOT(IOGPU, 82) override;
    bool start(IOService *) GPU_SLOT(IOGPU, 86) override;
    void stop(IOService *) GPU_SLOT(IOGPU, 87) override;
    IOWorkLoop *getWorkLoop() const GPU_SLOT(IOGPU, 111) override;
    IOReturn newUserClient(task_t, void *, UInt32, IOUserClient **) GPU_SLOT(IOGPU, 141) override;
    GPU_OPAQUE(IOGPU, 168);
    GPU_OPAQUE(IOGPU, 169);
    virtual IOMemoryDescriptor *completionMemory(UInt32 *) = 0;
    GPU_OPAQUE(IOGPU, 171);
    virtual IOGPUScheduler *newScheduler() GPU_SLOT(IOGPU, 172);
    GPU_OPAQUE(IOGPU, 173);
    virtual IOGPUEventMachine *newEventMachine() = 0;
    GPU_OPAQUE(IOGPU, 175);
    GPU_OPAQUE(IOGPU, 176);
    GPU_OPAQUE(IOGPU, 177);
    virtual IOGPUMemory *createMemory() GPU_SLOT(IOGPU, 178);
    GPU_OPAQUE(IOGPU, 179);
    GPU_OPAQUE(IOGPU, 180);
    GPU_OPAQUE(IOGPU, 181);
    GPU_OPAQUE(IOGPU, 182);
    GPU_OPAQUE(IOGPU, 183);
    virtual IOGPUBlockFence *newBlockFence() GPU_SLOT(IOGPU, 184);
    GPU_OPAQUE(IOGPU, 185);
    GPU_OPAQUE(IOGPU, 186);
    GPU_OPAQUE(IOGPU, 187);
    GPU_OPAQUE(IOGPU, 188);
    virtual IOGPUTask *createTask(task_t) = 0;
    GPU_OPAQUE(IOGPU, 190);
    GPU_OPAQUE(IOGPU, 191);
    virtual void getDeviceInfo(void *) = 0;
    virtual UInt64 calculateMemoryCapacity(UInt64) GPU_SLOT(IOGPU, 193);
#if AGX_IOGPU_DARWIN23
    GPU_OPAQUE(IOGPU, 194);
    virtual bool configureDevice(IOService *) = 0;
    virtual void stopDevice() = 0;
    virtual IOGPUTask *createKernelGPUTask() = 0;
    virtual IOGPUDevice *newDevice() GPU_SLOT(IOGPU, 198);
    virtual IOGPUDeviceUserClient *newDeviceUserClient() GPU_SLOT(IOGPU, 199);
    virtual IOGPUMemory *newMemory() = 0;
    GPU_OPAQUE(IOGPU, 201);
    virtual IOGPUResource *newResource() = 0;
    virtual IOGPUCommandDescriptor *newCommandDescriptor() GPU_SLOT(IOGPU, 203);
    GPU_OPAQUE(IOGPU, 204);
    virtual IOGPUMemoryMap *newMemoryMap() = 0;
    GPU_OPAQUE(IOGPU, 206);
    GPU_OPAQUE(IOGPU, 207);
    GPU_OPAQUE(IOGPU, 208);
    GPU_OPAQUE(IOGPU, 209);
    virtual IOGPUCommandQueue *newCommandQueue() GPU_SLOT(IOGPU, 210);
    GPU_OPAQUE(IOGPU, 211);
    GPU_OPAQUE(IOGPU, 212);
    GPU_OPAQUE(IOGPU, 213);
    GPU_OPAQUE(IOGPU, 214);
#else
    virtual bool configureDevice(IOService *) = 0;
    virtual void stopDevice() = 0;
    virtual IOGPUTask *createKernelGPUTask() = 0;
    virtual IOGPUDevice *newDevice() GPU_SLOT(IOGPU, 197);
    virtual IOGPUDeviceUserClient *newDeviceUserClient() GPU_SLOT(IOGPU, 198);
    virtual IOGPUMemory *newMemory() = 0;
    GPU_OPAQUE(IOGPU, 200);
    virtual IOGPUResource *newResource() = 0;
    virtual IOGPUCommandDescriptor *newCommandDescriptor() GPU_SLOT(IOGPU, 202);
    GPU_OPAQUE(IOGPU, 203);
    virtual IOGPUMemoryMap *newMemoryMap() = 0;
    GPU_OPAQUE(IOGPU, 205);
    GPU_OPAQUE(IOGPU, 206);
    GPU_OPAQUE(IOGPU, 207);
    GPU_OPAQUE(IOGPU, 208);
    virtual IOGPUCommandQueue *newCommandQueue() GPU_SLOT(IOGPU, 209);
    GPU_OPAQUE(IOGPU, 210);
    GPU_OPAQUE(IOGPU, 211);
    GPU_OPAQUE(IOGPU, 212);
    GPU_OPAQUE(IOGPU, 213);
#endif

    IOGPUTask *globalTask() { return gpuField<IOGPUTask *>(this, AGX_GPU_GLOBAL_TASK); }
    IOGPUEventMachine *eventMachine() { return gpuField<IOGPUEventMachine *>(this, AGX_GPU_EVENTS); }
    UInt32 eventWaitSeconds() { return gpuField<UInt32>(this, AGX_GPU_TIMEOUT); }
};

// IOGPUObject uses a separate reference count at +12. In particular, release
// on the last reference dispatches slot 15 before OSObject::free.
class IOGPUObject : public OSObject {
    OSDeclareAbstractStructors(IOGPUObject)
public:
    void release(int) const GPU_SLOT(IOGPUObject, 2) override;
    int getRetainCount() const GPU_SLOT(IOGPUObject, 3) override;
    void retain() const GPU_SLOT(IOGPUObject, 4) override;
    void release() const GPU_SLOT(IOGPUObject, 5) override;
    void taggedRetain(const void *) const GPU_SLOT(IOGPUObject, 9) override;
    void taggedRelease(const void *) const GPU_SLOT(IOGPUObject, 10) override;
    void taggedRelease(const void *, int) const GPU_SLOT(IOGPUObject, 11) override;
    bool init() GPU_SLOT(IOGPUObject, 13) override;
    GPU_OPAQUE(IOGPUObject, 15);
};

extern "C" void agx_gpu_merge_events(IOGPUEventMachine *, const AGXG3ContextWaitList *, AGXG3ContextWaitList *);
extern "C" void agx_gpu_wait_events(IOGPUEventMachine *, AGXG3ContextWaitList *);

class IOGPUEventMachine : public OSObject {
    GPU_PREFIX(IOGPUEventMachine, OSObject)
    void free() GPU_SLOT(IOGPUEventMachine, 14) override;
    GPU_OPAQUE(IOGPUEventMachine, 15);
    virtual void setStampMemory(UInt32 *) GPU_SLOT(IOGPUEventMachine, 16);
    GPU_OPAQUE(IOGPUEventMachine, 17);
    virtual void writeStamp(SInt32, UInt32 *, UInt32) = 0;
    virtual void resetBarriers(UInt32 *) = 0;
    virtual bool acceptsBarrierList() = 0;
    virtual void appendBarrier(UInt32 *, SInt32, UInt32) = 0;
    virtual SInt32 requestStampIndexForChannel(IOGPUChannel *, IOGPUDevice *) GPU_SLOT(IOGPUEventMachine, 22);
    virtual void signalStamp(SInt32, UInt32) GPU_SLOT(IOGPUEventMachine, 23);
    GPU_OPAQUE(IOGPUEventMachine, 24);

    void initializeEvents(AGXG3ContextWaitList *list) { agxg3_native_event_init(this, list); }
    void resetEvents(AGXG3ContextWaitList *list) { initializeEvents(list); }
    UInt32 retireEvents(AGXG3ContextWaitList *list) { return agxg3_native_event_retire(this, list); }
    void includeEvent(UInt32 index, AGXG3ContextWaitList *list) { agxg3_native_event_include(this, index, list); }
    void mergeEvents(const AGXG3ContextWaitList *src, AGXG3ContextWaitList *dst) {
        agx_gpu_merge_events(this, src, dst);
    }
    void copyEvents(const AGXG3ContextWaitList *src, AGXG3ContextWaitList *dst) { *dst = *src; }
    void waitForEvents(AGXG3ContextWaitList *list) { agx_gpu_wait_events(this, list); }
};

class IOGPUDeviceUserClient : public IOUserClient {
    GPU_PREFIX(IOGPUDeviceUserClient, IOUserClient)
    using IOUserClient::registerNotificationPort;
    void free() GPU_SLOT(IOGPUDeviceUserClient, 14) override;
    bool start(IOService *) GPU_SLOT(IOGPUDeviceUserClient, 86) override;
    void stop(IOService *) GPU_SLOT(IOGPUDeviceUserClient, 87) override;
    IOReturn externalMethod(UInt32, IOExternalMethodArguments *, IOExternalMethodDispatch *,
                            OSObject *, void *) GPU_SLOT(IOGPUDeviceUserClient, 168) override;
    IOReturn registerNotificationPort(mach_port_t, UInt32, io_user_reference_t) GPU_SLOT(IOGPUDeviceUserClient, 169) override;
    IOReturn clientClose() GPU_SLOT(IOGPUDeviceUserClient, 172) override;
#if AGX_IOGPU_DARWIN23
    IOExternalTrap *getTargetAndTrapForIndex(IOService **, UInt32) GPU_SLOT(IOGPUDeviceUserClient, 185) override;
#endif
    virtual bool deviceUserClientStart() GPU_SLOT(IOGPUDeviceUserClient, 186);
    virtual void deviceUserClientStop() GPU_SLOT(IOGPUDeviceUserClient, 187);
    GPU_OPAQUE(IOGPUDeviceUserClient, 188);
};

class IOGPUTask : public IOGPUObject {
    GPU_PREFIX(IOGPUTask, IOGPUObject)
    void free() GPU_SLOT(IOGPUTask, 14) override;
    virtual bool initTask(IOGPU *, task_t, UInt32, IORangeAllocator **) GPU_SLOT(IOGPUTask, 16);
    virtual UInt64 allocateGPUAddress(IOGPUMemoryMap *) GPU_SLOT(IOGPUTask, 17);
    virtual void deallocateGPUAddress(IOGPUMemoryMap *, UInt64) GPU_SLOT(IOGPUTask, 18);
    GPU_OPAQUE(IOGPUTask, 19);
    GPU_OPAQUE(IOGPUTask, 20);
};

class IOGPUMemory : public IOGPUObject {
    GPU_PREFIX(IOGPUMemory, IOGPUObject)
    void free() GPU_SLOT(IOGPUMemory, 14) override;
    void native15() GPU_SLOT(IOGPUMemory, 15) override;
    virtual bool initMemory(IOGPU *) GPU_SLOT(IOGPUMemory, 16);
    virtual UInt64 getLength() GPU_SLOT(IOGPUMemory, 17);
    virtual IOGPUMemoryMap *getMemoryMap(IOGPUTask *, UInt64) GPU_SLOT(IOGPUMemory, 18);
    GPU_OPAQUE(IOGPUMemory, 19);
    GPU_OPAQUE(IOGPUMemory, 20);
    virtual void native21() = 0;
    GPU_OPAQUE(IOGPUMemory, 22);
    virtual IOReturn wire() = 0;
    virtual void unwire() = 0;
    GPU_OPAQUE(IOGPUMemory, 25);
    GPU_OPAQUE(IOGPUMemory, 26);
};

class IOGPUSysMemory : public IOGPUMemory {
    GPU_PREFIX(IOGPUSysMemory, IOGPUMemory)
    void free() GPU_SLOT(IOGPUSysMemory, 14) override;
    bool initMemory(IOGPU *) GPU_SLOT(IOGPUSysMemory, 16) override;
    UInt64 getLength() GPU_SLOT(IOGPUSysMemory, 17) override;
    void native21() GPU_SLOT(IOGPUSysMemory, 21) override;
    void native22() GPU_SLOT(IOGPUSysMemory, 22) override;
    IOReturn wire() GPU_SLOT(IOGPUSysMemory, 23) override;
    void unwire() GPU_SLOT(IOGPUSysMemory, 24) override;
    void native25() GPU_SLOT(IOGPUSysMemory, 25) override;
};

extern "C" IOReturn agx_gpu_map_prepare(IOGPUMemoryMap *);
extern "C" void agx_gpu_map_complete(IOGPUMemoryMap *);

class IOGPUMemoryMap : public IOGPUObject {
    GPU_PREFIX(IOGPUMemoryMap, IOGPUObject)
    void free() GPU_SLOT(IOGPUMemoryMap, 14) override;
    void native15() GPU_SLOT(IOGPUMemoryMap, 15) override;
    GPU_OPAQUE(IOGPUMemoryMap, 16);
    virtual bool initMap(IOGPU *, IOGPUTask *, IOGPUMemory *, UInt64, UInt32) GPU_SLOT(IOGPUMemoryMap, 17);
    GPU_OPAQUE(IOGPUMemoryMap, 18);
    virtual UInt64 getGPUAddress() GPU_SLOT(IOGPUMemoryMap, 19);
    virtual UInt64 clientAddress() GPU_SLOT(IOGPUMemoryMap, 20);
    GPU_OPAQUE(IOGPUMemoryMap, 21);
    virtual bool allocateGPUAddress() GPU_SLOT(IOGPUMemoryMap, 22);
    GPU_OPAQUE(IOGPUMemoryMap, 23);
    virtual void deallocateGPUAddress() GPU_SLOT(IOGPUMemoryMap, 24);
    virtual UInt64 getLength() GPU_SLOT(IOGPUMemoryMap, 25);
    virtual bool mapGPUPageTable() = 0;
    virtual bool unmapGPUPageTable() = 0;
    virtual bool updateGPUPageTable() GPU_SLOT(IOGPUMemoryMap, 28);
    bool nativeFlag1() { return gpuField<UInt16>(this, AGX_MAP_FLAGS) & 1; }
    bool prepare() { return agx_gpu_map_prepare(this) == kIOReturnSuccess; }
    void complete() { agx_gpu_map_complete(this); }
    IOGPUMemory *memoryObject() { return gpuField<IOGPUMemory *>(this, AGX_MAP_MEMORY); }
    UInt16 region() { return gpuField<UInt16>(this, AGX_MAP_REGION); }
    UInt32 alignment() { return gpuField<UInt32>(this, AGX_MAP_ALIGNMENT); }
};

class IOGPUResource : public IOGPUObject {
    GPU_PREFIX(IOGPUResource, IOGPUObject)
    void free() GPU_SLOT(IOGPUResource, 14) override;
    virtual bool initResource(IOGPU *, IOGPUDevice *, UInt32) GPU_SLOT(IOGPUResource, 16);
    virtual bool initialize(IOGPUDevice *, const void *, UInt64) GPU_SLOT(IOGPUResource, 17);
    virtual UInt64 mappingOptions(const void *, UInt64) GPU_SLOT(IOGPUResource, 18);
    GPU_OPAQUE(IOGPUResource, 19);
    GPU_OPAQUE(IOGPUResource, 20);
    GPU_OPAQUE(IOGPUResource, 21);
    GPU_OPAQUE(IOGPUResource, 22);
    GPU_OPAQUE(IOGPUResource, 23);
    virtual bool map(UInt64, UInt32) GPU_SLOT(IOGPUResource, 24);
    virtual bool mapAtAddressLength(UInt64, UInt64, UInt64) GPU_SLOT(IOGPUResource, 25);
    virtual void *native26() GPU_SLOT(IOGPUResource, 26);
    virtual void native27() = 0;
    virtual void *native28() = 0;
    GPU_OPAQUE(IOGPUResource, 29);
    GPU_OPAQUE(IOGPUResource, 30);
    GPU_OPAQUE(IOGPUResource, 31);
    GPU_OPAQUE(IOGPUResource, 32);
};

class IOGPUKernelMappedMemory : public IOGPUObject {
    GPU_PREFIX(IOGPUKernelMappedMemory, IOGPUObject)
    virtual void *getKernelData() GPU_SLOT(IOGPUKernelMappedMemory, 16);
    virtual void releaseKernelData() GPU_SLOT(IOGPUKernelMappedMemory, 17);
    GPU_OPAQUE(IOGPUKernelMappedMemory, 18);
    virtual UInt64 getLength() GPU_SLOT(IOGPUKernelMappedMemory, 19);
};

class IOGPUDeviceShmem : public IOGPUKernelMappedMemory {
    GPU_PREFIX(IOGPUDeviceShmem, IOGPUKernelMappedMemory)
    void *getKernelData() GPU_SLOT(IOGPUDeviceShmem, 16) override;
    UInt64 getLength() GPU_SLOT(IOGPUDeviceShmem, 19) override;
    GPU_OPAQUE(IOGPUDeviceShmem, 20);
    GPU_OPAQUE(IOGPUDeviceShmem, 21);
};

class IOGPUResourceSet : public OSObject {
    GPU_PREFIX(IOGPUResourceSet, OSObject)
    bool init() GPU_SLOT(IOGPUResourceSet, 13) override;
    virtual bool add(IOGPUResource *) GPU_SLOT(IOGPUResourceSet, 15);
    virtual void clear() GPU_SLOT(IOGPUResourceSet, 16);
    UInt64 count() { return gpuField<UInt64>(this, AGX_SET_COUNT); }
    IOGPUResource *at(UInt64 i) { return gpuField<IOGPUResource **>(this, AGX_SET_ENTRIES)[i]; }
};

class IOGPUWeakResourceSet : public IOGPUResourceSet {
    OSDeclareAbstractStructors(IOGPUWeakResourceSet)
};

class IOGPUSegmentResourceList : public OSObject {
    OSDeclareAbstractStructors(IOGPUSegmentResourceList)
public:
    virtual bool initWithResources(IOGPUDevice *, const IOGPUResourceGroups *, IOGPUDeviceShmem *) = 0;
};

class IOGPUCommandQueue : public IOGPUObject {
    GPU_PREFIX(IOGPUCommandQueue, IOGPUObject)
    void free() GPU_SLOT(IOGPUCommandQueue, 14) override;
    GPU_OPAQUE(IOGPUCommandQueue, 16);
    virtual void detachDevice() GPU_SLOT(IOGPUCommandQueue, 17);
    GPU_OPAQUE(IOGPUCommandQueue, 18);
    GPU_OPAQUE(IOGPUCommandQueue, 19);
    virtual void processSegmentKernelCommand(IOGPUSegmentResourceList *, const sIOGPUKernelCommand *,
                                              const sIOGPUKernelCommand *, const UInt8 *, const UInt8 *,
                                              const sIOGPUCommandQueueCommandBufferArgs *) GPU_SLOT(IOGPUCommandQueue, 20);
    virtual void processCommandBuffer(const sIOGPUCommandQueueCommandBufferArgs *) GPU_SLOT(IOGPUCommandQueue, 21);
    virtual void willSubmit() GPU_SLOT(IOGPUCommandQueue, 22);
    GPU_OPAQUE(IOGPUCommandQueue, 23);
    virtual IOGPUSegmentResourceList *newSegmentResourceList(IOGPUDevice *, const IOGPUResourceGroups *,
                                                              IOGPUDeviceShmem *) GPU_SLOT(IOGPUCommandQueue, 24);
    GPU_OPAQUE(IOGPUCommandQueue, 25);
    virtual void processKernelCommand(const sIOGPUKernelCommand *, const sIOGPUKernelCommand *) GPU_SLOT(IOGPUCommandQueue, 26);
    virtual bool initQueue(IOGPU *, IOGPUDevice *, const void *) GPU_SLOT(IOGPUCommandQueue, 27);
    virtual void retireEvents() GPU_SLOT(IOGPUCommandQueue, 28);
    virtual void updatePriority() GPU_SLOT(IOGPUCommandQueue, 29);
    virtual void setError(UInt32) GPU_SLOT(IOGPUCommandQueue, 30);
    GPU_OPAQUE(IOGPUCommandQueue, 31);
    GPU_OPAQUE(IOGPUCommandQueue, 32);
    IOGPUDevice *device() { return gpuField<IOGPUDevice *>(this, AGX_QUEUE_DEVICE); }
    IOGPUTask *task() { return gpuField<IOGPUTask *>(this, AGX_QUEUE_TASK); }
    AGXG3ContextWaitList *waits() { return &gpuField<AGXG3ContextWaitList>(this, AGX_QUEUE_WAITS); }
    AGXG3ContextWaitList *dependencies() { return &gpuField<AGXG3ContextWaitList>(this, AGX_QUEUE_DEPENDENCIES); }
    virtual void recycleSegmentResourceList(IOGPUSegmentResourceList *) GPU_SLOT(IOGPUCommandQueue, 33);
#if AGX_IOGPU_DARWIN23
    GPU_OPAQUE(IOGPUCommandQueue, 34);
    GPU_OPAQUE(IOGPUCommandQueue, 35);
#endif
};

class IOGPUDevice : public IOGPUObject {
    GPU_PREFIX(IOGPUDevice, IOGPUObject)
    void free() GPU_SLOT(IOGPUDevice, 14) override;
    void native15() GPU_SLOT(IOGPUDevice, 15) override;
    GPU_OPAQUE(IOGPUDevice, 16);
    GPU_OPAQUE(IOGPUDevice, 17);
    GPU_OPAQUE(IOGPUDevice, 18);
    GPU_OPAQUE(IOGPUDevice, 19);
    GPU_OPAQUE(IOGPUDevice, 20);
    GPU_OPAQUE(IOGPUDevice, 21);
    GPU_OPAQUE(IOGPUDevice, 22);
    GPU_OPAQUE(IOGPUDevice, 23);
    GPU_OPAQUE(IOGPUDevice, 24);
    GPU_OPAQUE(IOGPUDevice, 25);
    GPU_OPAQUE(IOGPUDevice, 26);
    GPU_OPAQUE(IOGPUDevice, 27);
    GPU_OPAQUE(IOGPUDevice, 28);
};

class IOGPUChannel : public OSObject {
    GPU_PREFIX(IOGPUChannel, OSObject)
    void free() GPU_SLOT(IOGPUChannel, 14) override;
    virtual bool initChannel(IOGPU *, SInt32) GPU_SLOT(IOGPUChannel, 15);
    virtual void setChannelIndex(SInt32) GPU_SLOT(IOGPUChannel, 16);
    virtual void submitHardwareWork(IOGPUCommandDescriptor *) = 0;
    GPU_OPAQUE(IOGPUChannel, 18);
    virtual void includeEvent(AGXG3ContextWaitList *) GPU_SLOT(IOGPUChannel, 19);
    virtual void advanceEvent() GPU_SLOT(IOGPUChannel, 20);
    virtual void writeSubmissionStamp(UInt32, void *) GPU_SLOT(IOGPUChannel, 21);
    virtual void buildBarrierList(UInt32, const AGXG3ContextWaitList *, void *) GPU_SLOT(IOGPUChannel, 22);
    GPU_OPAQUE(IOGPUChannel, 23);
    SInt32 channelIndex() { return gpuField<SInt32>(this, AGX_CHANNEL_INDEX); }
};

class IOGPUCommandDescriptor : public IOGPUObject {
    GPU_PREFIX(IOGPUCommandDescriptor, IOGPUObject)
    void free() GPU_SLOT(IOGPUCommandDescriptor, 14) override;
    virtual bool initDescriptor(IOGPU *, IOGPUCommandQueue *, IOGPUTask *) GPU_SLOT(IOGPUCommandDescriptor, 16);
    GPU_OPAQUE(IOGPUCommandDescriptor, 17);
    GPU_OPAQUE(IOGPUCommandDescriptor, 18);
    GPU_OPAQUE(IOGPUCommandDescriptor, 19);
    GPU_OPAQUE(IOGPUCommandDescriptor, 20);
    GPU_OPAQUE(IOGPUCommandDescriptor, 21);
    GPU_OPAQUE(IOGPUCommandDescriptor, 22);
    GPU_OPAQUE(IOGPUCommandDescriptor, 23);
};

class IOGPUWorkQueue : public IOGPUObject {
    GPU_PREFIX(IOGPUWorkQueue, IOGPUObject)
    void free() GPU_SLOT(IOGPUWorkQueue, 14) override;
    void native15() GPU_SLOT(IOGPUWorkQueue, 15) override;
    virtual bool initWorkQueue(IOGPU *, IOGPUCommandQueue *, UInt32) GPU_SLOT(IOGPUWorkQueue, 16);
    GPU_OPAQUE(IOGPUWorkQueue, 17);
    GPU_OPAQUE(IOGPUWorkQueue, 18);
    virtual void restart() GPU_SLOT(IOGPUWorkQueue, 19);
    GPU_OPAQUE(IOGPUWorkQueue, 20);
    GPU_OPAQUE(IOGPUWorkQueue, 21);
    virtual void dispatch(IOGPUCommandDescriptor *) = 0;
    GPU_OPAQUE(IOGPUWorkQueue, 23);
    GPU_OPAQUE(IOGPUWorkQueue, 24);
    GPU_OPAQUE(IOGPUWorkQueue, 25);
};

class IOGPUBlockFence : public OSObject {
    GPU_PREFIX(IOGPUBlockFence, OSObject)
    void free() GPU_SLOT(IOGPUBlockFence, 14) override;
    GPU_OPAQUE(IOGPUBlockFence, 15);
    GPU_OPAQUE(IOGPUBlockFence, 16);
    GPU_OPAQUE(IOGPUBlockFence, 17);
    GPU_OPAQUE(IOGPUBlockFence, 18);
    GPU_OPAQUE(IOGPUBlockFence, 19);
#if AGX_IOGPU_DARWIN23
    GPU_OPAQUE(IOGPUBlockFence, 20);
#endif
};

class IOGPUScheduler : public OSObject {
    GPU_PREFIX(IOGPUScheduler, OSObject)
    void free() GPU_SLOT(IOGPUScheduler, 14) override;
    GPU_OPAQUE(IOGPUScheduler, 15);
    GPU_OPAQUE(IOGPUScheduler, 16);
    virtual IOGPUWorkQueue *workQueueForChannel(SInt32) GPU_SLOT(IOGPUScheduler, 17);
    GPU_OPAQUE(IOGPUScheduler, 18);
    GPU_OPAQUE(IOGPUScheduler, 19);
    GPU_OPAQUE(IOGPUScheduler, 20);
    GPU_OPAQUE(IOGPUScheduler, 21);
    GPU_OPAQUE(IOGPUScheduler, 22);
};

#define GPU_SIZE(cls) static_assert(sizeof(cls) == AGX_##cls##_BYTES, #cls " prefix")
GPU_SIZE(IOAcceleratorES);
GPU_SIZE(IOGPU);
GPU_SIZE(IOGPUScheduler);
GPU_SIZE(IOGPUBlockFence);
GPU_SIZE(IOGPUWorkQueue);
GPU_SIZE(IOGPUCommandDescriptor);
GPU_SIZE(IOGPUChannel);
GPU_SIZE(IOGPUDevice);
GPU_SIZE(IOGPUObject);
GPU_SIZE(IOGPUDeviceUserClient);
GPU_SIZE(IOGPUCommandQueue);
GPU_SIZE(IOGPUSegmentResourceList);
GPU_SIZE(IOGPUKernelMappedMemory);
GPU_SIZE(IOGPUDeviceShmem);
GPU_SIZE(IOGPUResourceSet);
GPU_SIZE(IOGPUWeakResourceSet);
GPU_SIZE(IOGPUEventMachine);
GPU_SIZE(IOGPUMemory);
GPU_SIZE(IOGPUSysMemory);
GPU_SIZE(IOGPUMemoryMap);
GPU_SIZE(IOGPUTask);
GPU_SIZE(IOGPUResource);
#undef GPU_SIZE
#undef GPU_PREFIX
#undef GPU_SLOT
#undef GPU_OPAQUE

extern "C" void agx_gpu_device_started(IOGPU *);
extern "C" void agx_gpu_device_stopped(IOGPU *);
extern "C" void agx_gpu_notify_stamp(IOGPUEventMachine *, SInt32, UInt32);
extern "C" void agx_gpu_wake_scheduler(IOGPU *);
extern "C" void agx_gpu_configure_address(IOGPUMemoryMap *, UInt32, UInt32);
extern "C" IOMemoryDescriptor *agx_gpu_backing_descriptor(IOGPUSysMemory *);
