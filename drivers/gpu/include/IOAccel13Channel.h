#ifndef A7_GPU_IOACCEL13_CHANNEL_H
#define A7_GPU_IOACCEL13_CHANNEL_H
#include "AGXG3NativeEvents.h"
#include <IOKit/IOTypes.h>
class IOGraphicsAccelerator2;
class IOAccelTask;
class IOAccelContext2;
class IOAccelSubmitter2;

/* Both families copy the submission and trace identifier into the FIFO entry.
 * 17H35 retains the submission. 18H17 and 19H422 track it outside the FIFO.
 */
struct IOAccelCommandDescriptor13 {
    const void *dispatch;
    IOAccelTask *task;
    IOAccelSubmitter2 *context;
    UInt64 opaque24;
    UInt64 reserved32;
    UInt64 reserved40;
    UInt32 wordCount;
    UInt32 reserved52;
    OSObject *submission;
    UInt64 traceIdentifier;
    UInt64 reserved72;
};

struct IOAccelFIFOEntry13 {
    IOAccelSubmitter2 *context;
    IOAccelTask *task;
    UInt64 reserved16;
    UInt32 wordCount;
    UInt32 reserved28;
    UInt64 opaque32;
    SInt32 channel;
    UInt32 stamp;
    AGXG3ContextWaitList events;
    OSObject *submission;
    UInt64 traceIdentifier;
    UInt64 reserved128[2];
};

/* The selected IOAcceleratorFamily2 provides the non-pure methods.
 * Unrecovered signatures preserve slots; no callers use those declarations.
 */
class IOAccelChannel2 : public OSObject {
    OSDeclareAbstractStructors(IOAccelChannel2)
    struct {
        IOAccelChannel2 *next;
        IOGraphicsAccelerator2 *owner;
        SInt32 index;
        UInt8 reserved[76];
    } channel;
public:
    IOAccelChannel2 *nextInFamily() const {
        return channel.next;
    }
    SInt32 channelIndex() const {
        return channel.index;
    }
    using OSObject::init;
    void free() override;
    virtual bool init(IOGraphicsAccelerator2 *, SInt32 channel);
    virtual AGXG3ContextWaitList *firstPendingEvents() = 0;
    virtual void setChannelIndex(SInt32);
    virtual void submitCommands(IOAccelCommandDescriptor13 *) = 0;
    virtual void retainedNativeMethod_19();
    virtual void includeEvent(AGXG3ContextWaitList *);
    virtual void advanceEvent();
    virtual void writeSubmissionStamp(UInt64 reserved, void *record);
    virtual bool buildBarrierList(UInt64 reserved, const AGXG3ContextWaitList *, void *list);
    virtual void restart() = 0;
    virtual void invalidateContext(IOAccelContext2 *);
    virtual OSObject *fenceOperation(void *, UInt32 operation);
    virtual const char *diagnosticName();
};

class IOAccelFIFOChannel2 : public IOAccelChannel2 {
    OSDeclareAbstractStructors(IOAccelFIFOChannel2)
    struct {
        UInt64 reserved;
        IOAccelFIFOEntry13 *current;
        IOAccelFIFOEntry13 *end;
        UInt32 entryCount;
        UInt32 entryBytes;
        UInt64 allocationBytes;
        IOAccelFIFOEntry13 *start;
        UInt8 *limit;
        UInt64 reservedTail[8];
    } fifo;
protected:
    void resetFIFOForFirmwareRestart() {
        fifo.current = fifo.start;
        fifo.end = fifo.start;
    }
    IOAccelFIFOEntry13 *currentFIFOEntry() const {
        return fifo.current;
    }
    IOAccelFIFOEntry13 *endFIFOEntry() const {
        return fifo.end;
    }
    IOAccelFIFOEntry13 *nextFIFOEntry(IOAccelFIFOEntry13 *entry) const {
        auto next = reinterpret_cast<UInt8 *>(entry) + fifo.entryBytes;
        return next == fifo.limit ? fifo.start : reinterpret_cast<IOAccelFIFOEntry13 *>(next);
    }
public:
    using IOAccelChannel2::init;
    void free() override;
    AGXG3ContextWaitList *firstPendingEvents() override;
    void submitCommands(IOAccelCommandDescriptor13 *) override;
    void writeSubmissionStamp(UInt64 reserved, void *record) override;
    void restart() override;
    void invalidateContext(IOAccelContext2 *) override;
    virtual bool initFIFO(IOGraphicsAccelerator2 *, SInt32 channel,
                          UInt32 entries, UInt32 entryBytes, UInt32 totalBytes);
    virtual void drain();
    virtual void logRing();
    virtual bool allFinished();
    virtual void reuseTail();
    virtual void submitHardwareWork(IOAccelCommandDescriptor13 *) = 0;
    virtual void resetHardwareAndReplay() = 0;
    virtual const char *hardwareDiagnosis(UInt32 *code) = 0;
};
static_assert(sizeof(IOAccelCommandDescriptor13) == 80, "17H35 family command prefix");
static_assert(sizeof(IOAccelFIFOEntry13) == 144, "17H35 minimum FIFO entry");
static_assert(sizeof(IOAccelChannel2) == sizeof(OSObject) + 96, "family channel state");
static_assert(sizeof(IOAccelFIFOChannel2) == sizeof(IOAccelChannel2) + 120, "family FIFO state");
#endif
