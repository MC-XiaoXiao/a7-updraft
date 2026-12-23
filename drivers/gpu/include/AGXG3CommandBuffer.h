#ifndef A7_GPU_AGXG3_COMMAND_BUFFER_H
#define A7_GPU_AGXG3_COMMAND_BUFFER_H
#include "AGXG3NativeEvents.h"
#include "IOAccel13MemoryMap.h"
class AGXG3Accelerator;
class AGXG3Shared;

/* The19-slot command-buffer ABI retains36 records of92 bytes and36 event
 * snapshots. Shared client and accelerator are borrowed, as in the original;
 * the GL owner serializes use, finishes GPU users, then releases this buffer.
 */
class AGXG3CommandBuffer : public OSObject {
    OSDeclareDefaultStructors(AGXG3CommandBuffer)
    AGXG3Shared *shared;
    AGXG3Accelerator *accelerator;
    UInt32 index;
    UInt32 reserved36;
    IOAccelMemoryMap *memory;
    void *cpu[36];
    UInt64 gpu[36];
    AGXG3ContextWaitList events[36];
public:
    static AGXG3CommandBuffer *withAccelerator(AGXG3Accelerator *, AGXG3Shared *);
    void free() override;
    virtual bool init(AGXG3Accelerator *, AGXG3Shared *);
    virtual bool prepare();
    virtual void complete();
    virtual void finish();
    bool readyForSubmit();
    void waitForSubmit();
    UInt32 currentIndex() const { return index; }
    void *currentCPUAddress() const { return cpu[index]; }
    UInt64 currentGPUAddress() const { return gpu[index]; }
    AGXG3ContextWaitList *currentEvents() { return &events[index]; }
};
static_assert(sizeof(AGXG3CommandBuffer) == 2928, "higher19-slot command-buffer layout");
#endif
