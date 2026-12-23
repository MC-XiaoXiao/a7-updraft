#ifndef A7_GPU_IOACCEL13_GL_CONTEXT_H
#define A7_GPU_IOACCEL13_GL_CONTEXT_H
#include <IOKit/IOUserClient.h>
#include "AGXG3GLMemoryInfo.h"
#include "IOAccel13CommandStream.h"
#include "IOAccel13Accelerator.h"
#include "IOAccel13EventMachine.h"

/* 17H35 and 18H17 submitter and GL context prefixes. */
class IOAccelSubmitter2 : public IOUserClient {
    OSDeclareAbstractStructors(IOAccelSubmitter2)
    struct {
        UInt8 reservedBeforeTraceIdentifier[1032];
        UInt64 traceIdentifier;
        UInt8 reservedTail[128];
    } submitter;
protected:
    UInt64 submitterTraceIdentifier() const { return submitter.traceIdentifier; }
public:
    bool start(IOService *) override;
    void stop(IOService *) override;
    virtual UInt64 nativeObject1400() = 0;
    virtual UInt64 nativeObject1432() = 0;
    virtual UInt32 nativeWord1408() = 0;
    virtual void noteGPUReset(UInt32 guilty, UInt32 detail) = 0;
    virtual void retainedNativeMethod_190();
    virtual void retainedNativeMethod_191() = 0;
    virtual void retainedNativeMethod_192();
    virtual void retainedNativeMethod_193();
    virtual void retainedNativeMethod_194();
};
static_assert(sizeof(IOAccelSubmitter2) == sizeof(IOUserClient) + 1168, "native submitter state");

class IOAccelContext2 : public IOAccelSubmitter2 {
    OSDeclareAbstractStructors(IOAccelContext2)
    struct {
        IOAccelContext2 *next;
        UInt8 reservedBeforePriority[32];
        UInt8 allowsPriority;
        UInt8 reservedBeforeClients[15];
        IOAccelShared2 *shared;
        IOGraphicsAccelerator2 *accelerator;
        UInt8 reservedBeforeWaits[32];
        AGXG3ContextWaitList waits;
        UInt8 reservedBeforeFlags[40];
        UInt32 flags;
        UInt8 reservedBeforeError[8];
        struct { UInt32 code, detail; } error;
        UInt8 reservedBeforeEventBuffers[84];
        UInt8 *eventRecords;
        AGXG3ContextWaitList *eventStorage;
        UInt8 reservedBeforeRecordBytes[24];
        UInt32 eventRecordBytes;
        UInt8 reservedBeforeStorageBytes[12];
        UInt32 eventStorageBytes;
        UInt8 reservedTail[2508];
    } context;
protected:
    bool needsFirmwareRestartReset() const { return (context.flags & 0x40000000) != 0; }
    UInt32 &contextError() { return context.error.code; }
    UInt32 &contextErrorDetail() { return context.error.detail; }
    void setGPUError(UInt32 detail) {
        UInt64 pair = (UInt64(detail) << 32) | UINT64_C(0xffffffff);
        __builtin_memcpy(&context.error, &pair, sizeof(pair));
    }
    IOAccelShared2 *sharedClient() const { return context.shared; }
    bool allowsPriority() const { return context.allowsPriority != 0; }
    IOGraphicsAccelerator2 *accelerator() const { return context.accelerator; }
    IOAccelEventMachine2 *contextEvents() const { return context.accelerator->eventMachine(); }
    AGXG3ContextWaitList *contextWaits() { return &context.waits; }
    UInt8 *eventRecords() const { return context.eventRecords; }
    AGXG3ContextWaitList *eventStorage() const { return context.eventStorage; }
    UInt32 eventRecordBytes() const { return context.eventRecordBytes; }
    UInt32 eventStorageBytes() const { return context.eventStorageBytes; }
    bool validateTokenSize(IOAccelCommandStreamInfo13 &, UInt16);
public:
    IOAccelContext2 *nextInFamily() const { return context.next; }
    void free() override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    bool attach(IOService *) override;
    IOReturn externalMethod(UInt32, IOExternalMethodArguments *, IOExternalMethodDispatch *, OSObject *, void *) override;
    IOReturn clientClose() override;
    IOReturn connectClient(IOUserClient *) override;
    IOReturn clientMemoryForType(UInt32, IOOptionBits *, IOMemoryDescriptor **) override;
    IOExternalMethod *getTargetAndMethodForIndex(IOService **, UInt32) override;
    UInt64 nativeObject1400() override;
    UInt64 nativeObject1432() override;
    UInt32 nativeWord1408() override;
    void noteGPUReset(UInt32 guilty, UInt32 detail) override;
    void retainedNativeMethod_190() override;
    void retainedNativeMethod_191() override;
    void retainedNativeMethod_193() override;
    void retainedNativeMethod_194() override;
    virtual bool initGPUContext();
    virtual void cleanupGPUContext();
    virtual AGXG3GLMemoryInfo memoryInformation() = 0;
    virtual void retainedNativeMethod_198();
    virtual void retainedNativeMethod_199();
    virtual bool processSidebandBuffer(IOAccelCommandDescriptor *, bool);
    virtual void processCommand(IOAccelCommandStreamInfo13 &);
    virtual void processAlternateCommand(IOAccelCommandStreamInfo13 &);
    virtual void retainedNativeMethod_203();
    virtual void retainedNativeMethod_204();
    virtual void retainedNativeMethod_205();
    virtual void retainedNativeMethod_206();
    virtual void retainedNativeMethod_207();
    virtual void retainedNativeMethod_208();
    virtual void retainedNativeMethod_209();
    virtual void retainedNativeMethod_210();
    virtual void retainedNativeMethod_211();
    virtual IOAccelResource2 *allocateDataBuffer(bool pageable, UInt32 dataClass);
    virtual void markCommandResource(void *);
    virtual void retainedNativeMethod_214();
    virtual void retainedNativeMethod_215();
    virtual void retainedNativeMethod_216();
    virtual void retainedNativeMethod_217();
    virtual void retainedNativeMethod_218();
    virtual void retainedNativeMethod_219();
    virtual void retainedNativeMethod_220();
    virtual bool readyForSubmit();
    virtual void waitForSubmit();
    virtual UInt32 requestedPriority();
    virtual void reportMemory(void *report);
};
static_assert(sizeof(IOAccelContext2) == sizeof(IOAccelSubmitter2) + 2880, "native context state");

class IOAccelGLContext2 : public IOAccelContext2 {
    OSDeclareAbstractStructors(IOAccelGLContext2)
    UInt64 nativeState[12];
public:
    IOReturn externalMethod(UInt32, IOExternalMethodArguments *, IOExternalMethodDispatch *, OSObject *, void *) override;
    UInt64 nativeObject1400() override;
    UInt64 nativeObject1432() override;
    UInt32 nativeWord1408() override;
    void retainedNativeMethod_190() override;
    void retainedNativeMethod_193() override;
    void retainedNativeMethod_194() override;
    bool initGPUContext() override;
    void cleanupGPUContext() override;
    void retainedNativeMethod_198() override;
    void processCommand(IOAccelCommandStreamInfo13 &) override;
    void processAlternateCommand(IOAccelCommandStreamInfo13 &) override;
    void retainedNativeMethod_203() override;
    void retainedNativeMethod_204() override;
    void markCommandResource(void *) override;
    void retainedNativeMethod_214() override;
    void retainedNativeMethod_219() override;
    void retainedNativeMethod_220() override;
    virtual void retainedNativeMethod_225() = 0;
    virtual void retainedNativeMethod_226() = 0;
    virtual void retainedNativeMethod_227();
};
static_assert(sizeof(IOAccelGLContext2) == sizeof(IOAccelContext2) + 96, "native GL context state");

#endif
