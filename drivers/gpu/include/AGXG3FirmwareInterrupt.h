#ifndef A7_GPU_AGXG3_FIRMWARE_INTERRUPT_H
#define A7_GPU_AGXG3_FIRMWARE_INTERRUPT_H

#include <IOKit/IOFilterInterruptEventSource.h>
#include <IOKit/IOWorkLoop.h>

class AGXG3FirmwareInterruptDispatch;

class AGXG3FirmwareInterrupt {
public:
    bool init(OSObject *owner, IOService *provider, IOWorkLoop *workLoop,
              AGXG3FirmwareInterruptDispatch *dispatcher);
    /* Called after successful init, before releasing the borrowed objects. */
    void quiesce();
    void free();
    unsigned count() const { return source_count; }
    IOEventSource *eventSource(unsigned i) const { return sources[i]; }

private:
    static bool filter(OSObject *owner, IOFilterInterruptEventSource *sender);

    IOFilterInterruptEventSource *sources[5];
    unsigned source_count;
    IOWorkLoop *work_loop;
};

#endif
