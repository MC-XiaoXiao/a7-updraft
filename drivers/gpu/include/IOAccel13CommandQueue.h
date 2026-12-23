#ifndef A7_GPU_IOACCEL13_COMMAND_QUEUE_H
#define A7_GPU_IOACCEL13_COMMAND_QUEUE_H
#include "IOAccel13GLContext.h"
#include "IOAccel13SegmentResourceList.h"
#include "IOAccel13Shared.h"

struct IOAccelKernelCommand13 { UInt32 type, bytes; };
static_assert(sizeof(IOAccelKernelCommand13)==8,"native kernel command prefix");

struct IOAccelCommandCapture13 { UInt64 start_gpu, end_gpu, cpu_start; };
static_assert(sizeof(IOAccelCommandCapture13)==24,"submission capture view240..263");

/* 17H35 and 18H17 append the same queue state to IOAccelSubmitter2. */
class IOAccelCommandQueue2 : public IOAccelSubmitter2 {
    OSDeclareAbstractStructors(IOAccelCommandQueue2)
    struct QueueState {
        IOAccelCommandQueue2 *next;
        UInt8 reservedBeforePriority[48];
        UInt32 priority;
        UInt8 reservedBeforeTask[12];
        OSObject *task;
        IOAccelShared2 *shared;
        IOGraphicsAccelerator2 *accelerator;
        AGXG3ContextWaitList waits;
        OSObject *submission;
        UInt32 status;
        UInt64 identifier;
        UInt8 reservedBeforeDependencies[72];
        AGXG3ContextWaitList dependencyWaits;
    } queue;
protected:
    IOAccelShared2 *queueShared() const { return queue.shared; }
    IOGraphicsAccelerator2 *queueAccelerator() const { return queue.accelerator; }
    IOAccelEventMachine2 *queueEvents() const { return queue.accelerator->eventMachine(); }
    AGXG3ContextWaitList *queueWaits() { return &queue.waits; }
    AGXG3ContextWaitList *queueDependencyWaits() { return &queue.dependencyWaits; }
    OSObject *queueSubmission() const { return queue.submission; }
    IOAccelCommandCapture13 *queueCapture() const {
        return reinterpret_cast<IOAccelCommandCapture13 *>(
            reinterpret_cast<UInt8 *>(queueSubmission())+240);
    }
    // Native connect retains both before start86/195. A derived rejection
    // before parent195 must undo them without calling uninitialized196.
    void releaseUnstartedClientReferences() {
        if (queue.shared) { queue.shared->release(); queue.shared = nullptr; }
        if (queue.task) { queue.task->release(); queue.task = nullptr; }
    }
    UInt32 &queueStatus() { return queue.status; }
    UInt32 queuePriority() const { return queue.priority; }
    UInt64 queueIdentifier() const { return queue.identifier; }
public:
    IOAccelCommandQueue2 *nextInFamily() const { return queue.next; }
    bool initWithDictionaryAndTask(OSDictionary *, task_t);
    void markCommandBufferError(UInt32);
    void free() override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    bool attach(IOService *) override;
    IOReturn externalMethod(UInt32, IOExternalMethodArguments *, IOExternalMethodDispatch *, OSObject *, void *) override;
    IOReturn clientClose() override;
    IOReturn connectClient(IOUserClient *) override;
    // In this branch the inherited getters read1392/1456/1400 respectively.
    UInt64 nativeObject1400() override;
    UInt64 nativeObject1432() override;
    UInt32 nativeWord1408() override;
    void noteGPUReset(UInt32 guilty, UInt32 detail) override;
    void retainedNativeMethod_190() override;
    void retainedNativeMethod_191() override;
    void retainedNativeMethod_193() override;
    void retainedNativeMethod_194() override;
    virtual bool commandQueueStart();
    virtual void commandQueueStop();
    virtual void retainedNativeMethod_197();
    virtual void processSegment(IOAccelSegmentResourceList *, const IOAccelKernelCommand13 *, const IOAccelKernelCommand13 *);
    virtual void processSegmentKernelCommands(IOAccelSegmentResourceList *, const IOAccelKernelCommand13 *, const IOAccelKernelCommand13 *);
    // The fourth register is this command's validated end, not segment end.
    virtual void processSegmentKernelCommand(IOAccelSegmentResourceList *, const IOAccelKernelCommand13 *, const IOAccelKernelCommand13 *);
    virtual void retainedNativeMethod_201();
    virtual void retainedNativeMethod_202();
    virtual void processCommandBuffer(UInt32 command_handle, UInt32 segment_handle);
    virtual void willSubmit();
    virtual IOAccelSegmentResourceList *newSegmentResourceList(IOAccelShared2 *,
        const IOAccelResourceGroupList13 *, IOAccelSegmentListMemory13 *);
    virtual void processKernelCommands(const IOAccelKernelCommand13 *, const IOAccelKernelCommand13 *);
    virtual void processKernelCommand(const IOAccelKernelCommand13 *, const IOAccelKernelCommand13 *);
    virtual bool readyForSubmit();
    virtual void waitForSubmit();
};
static_assert(sizeof(IOAccelCommandQueue2) == sizeof(IOAccelSubmitter2) + 320, "native Metal queue state");
#endif
