#ifndef A7_GPU_G3_FIRMWARE_MESSAGES_H
#define A7_GPU_G3_FIRMWARE_MESSAGES_H
#include "AGXG3FirmwareEvents.h"
#include <IOKit/IOInterruptEventSource.h>
class AGXG3B0Accelerator;
class AGXG3ServiceRuntime;
class AGXG3ParameterManagement;
class AGXG3InvalidChannel;

struct AGXG3FirmwareFaultState {
    UInt32 reason = 0, code = UInt32(-1), information[2] = {};
    SInt32 channel = 127;
    bool firmware_handled = false, recovering = false;
    UInt64 host_restarts = 0;
};

/* Normal control ring8759d10 and PB-grow worker8745770. Firmware waits for
 * control12 before issuing another PB grow. A retained parameter object and
 * copied request words cross to the original separate NonHardware work loop. */
class AGXG3FirmwareMessages {
    AGXG3B0Accelerator *owner = nullptr;
    AGXG3ServiceRuntime *runtime = nullptr;
    IOWorkLoop *work_loop = nullptr;
    IOInterruptEventSource *source = nullptr;
    AGXG3InvalidChannel *invalid = nullptr;
    bool source_added = false;
    AGXG3ParameterManagement *pending_parameter = nullptr;
    UInt32 pending_words[2] = {};
    AGXG3FirmwareFaultState fault;
    static void message(void *, const AGXG3FirmwareEvent *);
    static void growAction(OSObject *, IOInterruptEventSource *, int);
    void process(const AGXG3FirmwareEvent *);
    void grow();
public:
    bool init(AGXG3B0Accelerator *, AGXG3ServiceRuntime *);
    void quiesce();
    void free();
    AGXG3FirmwareEventSink sink() { return {this, message}; }
    IOEventSource *eventSource() const { return source; }
    AGXG3FirmwareFaultState *faultState() { return &fault; }
};
#endif
