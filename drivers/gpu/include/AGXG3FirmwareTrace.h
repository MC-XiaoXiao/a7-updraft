#ifndef A7_GPU_G3_FIRMWARE_TRACE_H
#define A7_GPU_G3_FIRMWARE_TRACE_H
#include <IOKit/IOTypes.h>
class AGXG3FirmwareRuntime;

/* kdebug retains its callback for the kernel lifetime and has no unregister
 * API. The registration and lock therefore belong to the non-unloadable GPU
 * module, while attach/detach bind only the live firmware consumer/storage. */
class AGXG3FirmwareTrace {
public:
    static UInt32 registerCore();
    static void attach(AGXG3FirmwareRuntime *, volatile UInt32 *sharedFlags);
    static void detach();
};
#endif
