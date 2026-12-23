#ifndef A7_GPU_IOACCEL13_EVENT_MACHINE_H
#define A7_GPU_IOACCEL13_EVENT_MACHINE_H
#include "AGXG3NativeEvents.h"
#if __has_include("IOAccelEventMachineLayout.h")
#include "IOAccelEventMachineLayout.h"
#else
#define AGX_EVENT_HAS_EXTRA_METHOD 0
#endif
#include <IOKit/IOTypes.h>
#include <IOKit/IOEventSource.h>
#include <IOKit/IOWorkLoop.h>
#include <IOKit/IOLocks.h>
class IOGraphicsAccelerator2;

/* Retained13 family prefixes; unknown declarations preserve slots only. */
class IOAccelEventMachine2 : public OSObject {
    OSDeclareAbstractStructors(IOAccelEventMachine2)
    UInt64 nativeState[27];
protected:
    UInt32 completedStamp(SInt32 channel) const {
        auto stamps = *reinterpret_cast<volatile UInt32 *const *const *>(
            reinterpret_cast<const UInt8 *>(this) + 40);
        return *stamps[channel];
    }
    IOLock *recoveryLock() const {
        return *reinterpret_cast<IOLock *const *>(reinterpret_cast<const UInt8 *>(this) + 136);
    }
    UInt32 &recoveryReason() {
        return *reinterpret_cast<UInt32 *>(reinterpret_cast<UInt8 *>(this) + 148);
    }
    SInt32 &recoveryChannel() {
        return *reinterpret_cast<SInt32 *>(reinterpret_cast<UInt8 *>(this) + 144);
    }
    void restartChannel();
    void *&progressStorage() {
        return *reinterpret_cast<void **>(reinterpret_cast<UInt8 *>(this) + 152);
    }
    IOEventSource *&errorSource() {
        return *reinterpret_cast<IOEventSource **>(reinterpret_cast<UInt8 *>(this) + 128);
    }
    IOWorkLoop *eventWorkLoop() const {
        return *reinterpret_cast<IOWorkLoop *const *>(reinterpret_cast<const UInt8 *>(this) + 88);
    }
    UInt32 progressMilliseconds() const {
        return *reinterpret_cast<const UInt32 *>(reinterpret_cast<const UInt8 *>(this) + 112);
    }
public:
    using OSObject::init;
    IOGraphicsAccelerator2 *accelerator() const {
        return *reinterpret_cast<IOGraphicsAccelerator2 *const *>(reinterpret_cast<const UInt8 *>(this) + 16);
    }
    void signalHardwareError(UInt32 reason, SInt32 channel);
    void free() override;
    virtual bool init(IOGraphicsAccelerator2 *, UInt32 progressMilliseconds, SInt32 channels);
    virtual const char *eventTypeName() const = 0;
    virtual UInt32 channelCount() const;
    virtual void setStampMemory(void *);
    virtual UInt32 stampOffset(SInt32 channel);
    virtual void initializeEvents(AGXG3ContextWaitList *) = 0;
    virtual void resetEvents(AGXG3ContextWaitList *) = 0;
    virtual void retainedNativeMethod_22() = 0;
    virtual void retainedNativeMethod_23() = 0;
    virtual bool channelEventsComplete(SInt32 channel) = 0;
    virtual bool allEventsComplete() = 0;
    virtual void retainedNativeMethod_26() = 0;
    virtual UInt32 waitForEventsUnlocked(AGXG3ContextWaitList *) = 0;
    virtual UInt32 eventsCompleteUnlocked(const AGXG3ContextWaitList *) = 0;
    virtual UInt32 waitForEvents(AGXG3ContextWaitList *) = 0;
    virtual UInt32 retireEvents(AGXG3ContextWaitList *) = 0;
    virtual void retainedNativeMethod_31() = 0;
    virtual void retainedNativeMethod_32() = 0;
    virtual void retainedNativeMethod_33() = 0;
    virtual void copyEvents(const AGXG3ContextWaitList *, AGXG3ContextWaitList *) = 0;
    virtual void mergeEvents(const AGXG3ContextWaitList *, AGXG3ContextWaitList *) = 0;
    virtual void retainedNativeMethod_36() = 0;
    virtual void retainedNativeMethod_37() = 0;
    virtual void includeEvent(UInt32 channel, AGXG3ContextWaitList *) = 0;
    virtual void retainedNativeMethod_39() = 0;
    virtual void writeSubmissionStamp(SInt32 channel, UInt64 reserved, void *record) = 0;
    virtual void retainedNativeMethod_41() = 0;
    virtual bool buildBarrierList(UInt64 reserved, const AGXG3ContextWaitList *, void *list,
                                  SInt32 excludedChannel) = 0;
    virtual void retainedNativeMethod_43() = 0;
    virtual void retainedNativeMethod_44() = 0;
    virtual UInt32 issuedStamp(SInt32 channel) = 0;
    virtual void retainedNativeMethod_46() = 0;
    virtual void retainedNativeMethod_47() = 0;
    virtual OSObject *oldestPendingObject(SInt32 channel) = 0;
    virtual void notifyChannel(SInt32 channel, UInt32 reason);
    virtual void retainedNativeMethod_50();
    virtual UInt32 waitForStamp(SInt32 channel, UInt32 stamp, UInt32 *result);
    virtual void retainedNativeMethod_52();
    virtual void retainedNativeMethod_53();
    virtual void retainedNativeMethod_54() = 0;
    virtual void retainedNativeMethod_55() = 0;
    virtual void stop();
#if AGX_EVENT_HAS_EXTRA_METHOD
private:
    virtual void retainedEventMethod() = 0;
#endif
};
class IOAccelEventMachineFast2 : public IOAccelEventMachine2 {
    OSDeclareAbstractStructors(IOAccelEventMachineFast2)
    UInt64 nativeState[392];
public:
    using IOAccelEventMachine2::init;
    void free() override;
    bool init(IOGraphicsAccelerator2 *, UInt32 progressMilliseconds, SInt32 channels) override;
    const char *eventTypeName() const override;
    void initializeEvents(AGXG3ContextWaitList *) override;
    void resetEvents(AGXG3ContextWaitList *) override;
    void retainedNativeMethod_22() override;
    void retainedNativeMethod_23() override;
    bool channelEventsComplete(SInt32 channel) override;
    bool allEventsComplete() override;
    void retainedNativeMethod_26() override;
    UInt32 waitForEventsUnlocked(AGXG3ContextWaitList *) override;
    UInt32 eventsCompleteUnlocked(const AGXG3ContextWaitList *) override;
    UInt32 waitForEvents(AGXG3ContextWaitList *) override;
    UInt32 retireEvents(AGXG3ContextWaitList *) override;
    void retainedNativeMethod_31() override;
    void retainedNativeMethod_32() override;
    void retainedNativeMethod_33() override;
    void copyEvents(const AGXG3ContextWaitList *, AGXG3ContextWaitList *) override;
    void mergeEvents(const AGXG3ContextWaitList *, AGXG3ContextWaitList *) override;
    void retainedNativeMethod_36() override;
    void retainedNativeMethod_37() override;
    void includeEvent(UInt32 channel, AGXG3ContextWaitList *) override;
    void retainedNativeMethod_39() override;
    void writeSubmissionStamp(SInt32 channel, UInt64 reserved, void *record) override;
    void retainedNativeMethod_41() override;
    bool buildBarrierList(UInt64 reserved, const AGXG3ContextWaitList *, void *list,
                          SInt32 excludedChannel) override;
    void retainedNativeMethod_43() override;
    void retainedNativeMethod_44() override;
    UInt32 issuedStamp(SInt32 channel) override;
    void retainedNativeMethod_46() override;
    void retainedNativeMethod_47() override;
    OSObject *oldestPendingObject(SInt32 channel) override;
    void retainedNativeMethod_50() override;
    void retainedNativeMethod_54() override;
    void retainedNativeMethod_55() override;
#if AGX_EVENT_HAS_EXTRA_METHOD
private:
    void retainedEventMethod() override;
public:
#endif
    virtual void writeStamp(SInt32 channel, void *record, UInt32 stamp) = 0;
    virtual void initializeBarrierList(void *list) = 0;
    virtual bool supportsBarrierLists() = 0;
    virtual void writeBarrierElement(void *list, UInt32 channel, UInt32 stamp) = 0;
    virtual void retainedNativeMethod_61();
};
static_assert(sizeof(IOAccelEventMachine2) == 232, "17H35 event-machine prefix");
static_assert(sizeof(IOAccelEventMachineFast2) == 3368, "17H35 fast event-machine prefix");
#endif
