#ifndef A7_GPU_IOACCEL13_ACCELERATOR_H
#define A7_GPU_IOACCEL13_ACCELERATOR_H
#include <IOKit/IOService.h>
#include <IOKit/IOBufferMemoryDescriptor.h>
#include "IOAccel13DeviceInfo.h"
#if __has_include("IOAccelAcceleratorLayout.h")
#include "IOAccelAcceleratorLayout.h"
#else
#define AGX_ACCELERATOR_BYTES 3344
#define AGX_ACCELERATOR_WAIT_FROM_END 232
#define AGX_ACCELERATOR_HAS_DEFAULT_214 0
#endif

class IOAccelMemory;
class IOAccelMemoryMap;
class IOAccelResource2;
class IOAccelShared2;
class IOAccelTask;
class IOAccelEventMachine2;
class IOAccelContext2;
class IOAccelGLContext2;
class IOAccelCommandQueue2;
class IOAccelBlockFence;
class IOAccelChannel2;
class IOInterruptEventSource;
struct IOAccelCommandDescriptor13;
extern "C" volatile UInt32 agx13_family_trace_flags;

class IOAcceleratorES : public IOService {
    OSDeclareAbstractStructors(IOAcceleratorES)
};

/* Retained 17H35 service prefix. Recovered names below describe behavior;
 * opaque declarations only reserve unimplemented native slots.
 */
class IOGraphicsAccelerator2 : public IOAcceleratorES {
    OSDeclareAbstractStructors(IOGraphicsAccelerator2)
    alignas(UInt64) UInt8 nativeState[AGX_ACCELERATOR_BYTES - sizeof(IOAcceleratorES)];
protected:
    UInt32 fenceStreamIdentifier() const {
        // Native13 IOAccelChannel2::fenceOperation reads owner+376.
        return *reinterpret_cast<const UInt32 *>(reinterpret_cast<const UInt8 *>(this) + 376);
    }
    IOAccelTask *firstTask() const {
        return *reinterpret_cast<IOAccelTask *const *>(reinterpret_cast<const UInt8 *>(this) + 2936);
    }
    IOAccelGLContext2 *firstGLContext() const {
        return *reinterpret_cast<IOAccelGLContext2 *const *>(reinterpret_cast<const UInt8 *>(this) + 2640);
    }
    IOAccelCommandQueue2 *firstCommandQueue() const {
        return *reinterpret_cast<IOAccelCommandQueue2 *const *>(reinterpret_cast<const UInt8 *>(this) + 2656);
    }
    IOAccelChannel2 *firstChannel() const {
        return *reinterpret_cast<IOAccelChannel2 *const *>(reinterpret_cast<const UInt8 *>(this) + 2920);
    }
    IOInterruptEventSource *fenceCompletionSource() const {
        auto fence = *reinterpret_cast<const UInt8 *const *>(reinterpret_cast<const UInt8 *>(this) + 904);
        return *reinterpret_cast<IOInterruptEventSource *const *>(fence + 96);
    }
    IOInterruptEventSource *fenceWaiterSource() const {
        auto fence = *reinterpret_cast<const UInt8 *const *>(reinterpret_cast<const UInt8 *>(this) + 904);
        return *reinterpret_cast<IOInterruptEventSource *const *>(fence + 48);
    }
    IOLock *familyLock() const {
        return *reinterpret_cast<IOLock *const *>(reinterpret_cast<const UInt8 *>(this) + 136);
    }
    volatile SInt32 *familyLockUsers() {
        return reinterpret_cast<volatile SInt32 *>(reinterpret_cast<UInt8 *>(this) + 144);
    }
    OSObject *familyEventMachine() const {
        return *reinterpret_cast<OSObject *const *>(reinterpret_cast<const UInt8 *>(this) + 888);
    }
public:
    using IOService::newUserClient;
    IOAccelTask *globalTask() const {
        return *reinterpret_cast<IOAccelTask *const *>(reinterpret_cast<const UInt8 *>(this) + 336);
    }
    IOAccelEventMachine2 *eventMachine() const {
        return *reinterpret_cast<IOAccelEventMachine2 *const *>(reinterpret_cast<const UInt8 *>(this) + 888);
    }
    UInt32 eventWaitSeconds() const {
        return *reinterpret_cast<const UInt32 *>(reinterpret_cast<const UInt8 *>(this)
                                                  + (AGX_ACCELERATOR_BYTES - AGX_ACCELERATOR_WAIT_FROM_END));
    }
    void free() override;
    IOReturn configureReport(IOReportChannelList *, IOReportConfigureAction, void *, void *) override;
    IOReturn updateReport(IOReportChannelList *, IOReportUpdateAction, void *, void *) override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    IOWorkLoop *getWorkLoop() const override;
    IOReturn message(UInt32, IOService *, void *) override;
    IOReturn newUserClient(task_t, void *, UInt32, IOUserClient **) override;
    virtual void retainedNativeMethod_168();
    virtual void retainedNativeMethod_169();
    virtual void retainedNativeMethod_170();
    virtual void retainedNativeMethod_171();
    virtual IOMemoryDescriptor *completionMemory(UInt32 *byteOffset) = 0;
    virtual IOAccelEventMachine2 *createEventMachine();
    virtual IOAccelEventMachine2 *newEventMachine() = 0;
    virtual void *allocateKernelResourceData();
    virtual void *allocateUserResourceData();
    virtual void freeKernelResourceData(void *);
    virtual void freeUserResourceData(void *);
    virtual IOAccelShared2 *createShared(task_t);
    bool freeToPrepareMapping(IOAccelMemoryMap *);
    void reclaimCompletedBlockFences();
    virtual IOAccelMemory *createMemory();
    virtual IOAccelMemoryMap *createMemoryMap(IOAccelTask *, IOAccelMemory *, UInt32 options);
    virtual IOAccelResource2 *createResource(IOAccelShared2 *, UInt32 kind);
    virtual IOAccelCommandDescriptor13 *createCommandDescriptor();
    virtual void freeCommandDescriptor(IOAccelCommandDescriptor13 *);
    virtual IOAccelBlockFence *newBlockFence();
    virtual void retainedNativeMethod_186();
    virtual void retainedNativeMethod_187();
    virtual void retainedNativeMethod_188();
    virtual void retainedNativeMethod_189();
    virtual void retainedNativeMethod_190();
    virtual IOBufferMemoryDescriptor *createBuffer(IOOptionBits, IOByteCount bytes, IOByteCount alignment);
    virtual IOBufferMemoryDescriptor *createBuffer(task_t, IOOptionBits, IOByteCount bytes, IOByteCount alignment);
    virtual void retainedNativeMethod_193();
    virtual void retainedNativeMethod_194();
    virtual void retainedNativeMethod_195();
    virtual void retainedNativeMethod_196();
    virtual void retainedNativeMethod_197();
    virtual void retainedNativeMethod_198();
    virtual void retainedNativeMethod_199();
    virtual UInt64 memoryResidentBudget();
    virtual UInt64 memoryCapacity();
    virtual IOAccelTask *createTask() = 0;
    virtual void getDeviceInfo(IOAccelDeviceInfo13 *) = 0;
    virtual UInt64 calculateMemoryCapacity(UInt64) __asm__("__ZN22IOGraphicsAccelerator224retainedNativeMethod_204Ev");
    virtual bool configureDevice(IOService *) = 0;
    virtual void retainedNativeMethod_206() = 0;
    virtual IOAccelTask *createGlobalTask() = 0;
    virtual void retainedNativeMethod_208();
    virtual void retainedNativeMethod_209();
    virtual IOAccelShared2 *newShared();
    virtual IOUserClient *newSharedUserClient();
    virtual IOUserClient *newDeviceUserClient();
    virtual IOAccelGLContext2 *newGLContext() = 0;
#if AGX_ACCELERATOR_HAS_DEFAULT_214
    virtual void retainedNativeMethod_214();
#else
    virtual void retainedNativeMethod_214() = 0;
#endif
    virtual void retainedNativeMethod_215();
    virtual IOAccelContext2 *newContext(UInt32 type);
    virtual IOAccelMemory *newMemory() = 0;
    virtual void retainedNativeMethod_218() = 0;
    virtual IOAccelResource2 *newResource() = 0;
    virtual IOAccelCommandDescriptor13 *newCommandDescriptor();
    virtual void retainedNativeMethod_221();
    virtual IOAccelMemoryMap *newMemoryMap() = 0;
    virtual void retainedNativeMethod_223();
    virtual void retainedNativeMethod_224();
    virtual void retainedNativeMethod_225();
    virtual IOAccelCommandQueue2 *newCommandQueue();
    virtual void retainedNativeMethod_227();
};
static_assert(sizeof(IOAcceleratorES) == 136, "17H35 accelerator service base");
static_assert(sizeof(IOGraphicsAccelerator2) == AGX_ACCELERATOR_BYTES, "native accelerator prefix");
#endif
