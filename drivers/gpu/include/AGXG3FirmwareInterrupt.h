#ifndef A7_GPU_AGXG3_FIRMWARE_INTERRUPT_H
#define A7_GPU_AGXG3_FIRMWARE_INTERRUPT_H

#include <IOKit/IOFilterInterruptEventSource.h>
#include <IOKit/IOWorkLoop.h>

class AGXG3FirmwareEvents;

/* Bootstrap/control-ring interrupt 0. The accelerator owns the provider,
 * owner, work loop and event processor for this object's lifetime. The other
 * firmware rings still belong to its full interrupt dispatcher.
 */
class AGXG3FirmwareInterrupt {
public:
    bool init(OSObject *owner, IOService *provider, IOWorkLoop *workLoop,
              AGXG3FirmwareEvents *events, bool enableImmediately = true);
    /* Called after successful init, before releasing the borrowed objects. */
    void quiesce();
    void free();
    IOEventSource *eventSource() const { return source; }
    /* Replace the bootstrap action under the existing work-loop gate. */
    void setAction(IOInterruptEventSource::Action, void *refcon);

private:
    static bool filter(OSObject *owner, IOFilterInterruptEventSource *sender);
    static void action(OSObject *owner, IOInterruptEventSource *sender, int count);

    IOFilterInterruptEventSource *source;
    IOWorkLoop *work_loop;
    AGXG3FirmwareEvents *firmware_events;
};

#endif
