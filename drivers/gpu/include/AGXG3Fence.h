#ifndef A7_GPU_AGXG3_FENCE_H
#define A7_GPU_AGXG3_FENCE_H
#include "IOAccel13Channel.h"
#include "IOAccel13EventMachine.h"
#include "IOAccel13Surface.h"
#include <IOKit/IOCommandGate.h>
#include <IOKit/IOLocks.h>

class AGXG3FenceData;
class AGXG3FenceManager;

struct AGXG3FenceChannel {
    IOAccelChannel2 *channel;
    UInt32 lane;
    AGXG3FenceData *pending;
    AGXG3FenceData **tail;
    bool has_been_posted;
    void init(IOAccelChannel2 *, UInt32 lane);
};

/* The enclosing driver keeps these native13 objects and dispatch target alive.
 * Surface callbacks enter gate before modifying batches or dispatching work.
 * Dispatch implements the real scheduler/power/firmware endpoint; no default
 * success or replacement completion is supplied here.
 */
struct AGXG3FenceEnvironment {
    IOAccelEventMachine2 *events;
    IOCommandGate *gate;
    UInt32 stream;
    void *dispatch_context;
    void (*dispatch)(void *, AGXG3FenceChannel *, UInt32 write);
};

class AGXG3FenceData : public OSObject {
    OSDeclareDefaultStructors(AGXG3FenceData)
    friend class AGXG3FenceManager;
    AGXG3FenceEnvironment *environment;
    IOLock *lock;
    AGXG3ContextWaitList events;
    UInt32 submissions;
    UInt32 channel_count;
    UInt32 registrations;
    UInt32 pending_callbacks;
    UInt64 generation;
    AGXG3FenceData *next;
    AGXG3FenceData **previous;
    AGXG3FenceChannel *channels[2];
    struct Lane {
        AGXG3FenceChannel *channel;
        UInt32 write;
        UInt32 reserved;
        AGXG3FenceData *next;
        AGXG3FenceData **previous;
    } lanes[3];
    struct Surface {
        IOSurface *surface;
        AGXG3FenceChannel *channel;
        UInt32 operation;
        UInt32 reserved;
    } surfaces[10];
    UInt32 surface_count;
    UInt32 surface_requests;
    void reset();
    void saveSurface(IOSurface *, UInt32 operation, AGXG3FenceChannel *);
    UInt32 addSurface(OSObject **result, AGXG3FenceChannel *, IOSurface *, UInt32 operation);
    bool retire(AGXG3FenceChannel *, UInt32 *write);
    void unblock(AGXG3FenceChannel *);
    static void surfaceCallback(void *, UInt64 generation, void *);
    static IOReturn callbackAction(OSObject *, void *data, void *, void *generation, void *);
public:
    static AGXG3FenceData *create(AGXG3FenceEnvironment *);
    void free() override;
    void notify(UInt64 generation);
};

/* A7 batch selection and intrusive pending lists on13 event/IOSurface APIs.
 * Caller serializes manager calls in environment.gate and stops producers
 * before free. A batch may cover TA+3D or CL, as in the original callback.
 */
class AGXG3FenceManager {
    AGXG3FenceEnvironment *environment = nullptr;
    AGXG3FenceData *head = nullptr;
    AGXG3FenceData **tail = &head;
    AGXG3FenceData *current = nullptr;
    UInt32 count = 0;
    AGXG3FenceData *acquire();
    void append(AGXG3FenceData *);
    void remove(AGXG3FenceData *);
    bool record(AGXG3FenceChannel *, UInt32 write);
public:
    void init(AGXG3FenceEnvironment *);
    // Recovery reset of every pooled batch, under the existing runtime gate.
    // Channel pending lists are reset separately by the context reset stage.
    void resetForFirmwareRestart();
    void free();
    OSObject *addSurface(AGXG3FenceChannel *, IOSurface *, UInt32 operation);
    void registerChannel(AGXG3FenceChannel *);
    bool canSubmit(AGXG3FenceChannel *, UInt32 write, UInt8 suppress);
    void submit(AGXG3FenceChannel *, UInt32 write, UInt8 suppress);
};
static_assert(sizeof(AGXG3FenceChannel) == 40, "source pending channel state");
static_assert(sizeof(AGXG3FenceEnvironment) == 40, "source native13 fence endpoints");
static_assert(sizeof(AGXG3FenceData) == 496, "source fence batch and surface snapshots");
static_assert(sizeof(AGXG3FenceManager) == 40, "source fence pool/current batch");
#endif
