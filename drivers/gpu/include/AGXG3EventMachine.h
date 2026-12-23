#ifndef A7_GPU_AGXG3_EVENT_MACHINE_H
#define A7_GPU_AGXG3_EVENT_MACHINE_H
#include "IOAccel13EventMachine.h"
class IOAccelChannel2;
class AGXG3Channel;

/* Live accelerator policy, replacing private G4P owner offsets. The service
 * owns this state and serializes updates with its event-machine users.
 */
struct AGXG3EventMachineState {
    OSObject *special_object;
    UInt64 last_activity;
    UInt8 power_state;
    const UInt32 *firmware_restart_reason;
};

class AGXG3EventMachine : public IOAccelEventMachineFast2 {
    OSDeclareDefaultStructors(AGXG3EventMachine)
    struct Node {
        Node *next;
        Node **previous;
        void *object;
        UInt32 stamp;
        UInt32 padding;
    };
    Node *free_head;
    Node **free_tail;
    Node nodes[127];
    const AGXG3EventMachineState *state;
public:
    static AGXG3EventMachine *create(const AGXG3EventMachineState *);
    void markChannelSubmission(SInt32 channel);
    AGXG3Channel *logicalChannel(UInt32 channel) const;
    UInt32 hardwareRecoveryReason() { return recoveryReason(); }
    void retireLostFirmwareWork(UInt32 *current, UInt32 *other);
    SInt32 acquireLogicalChannel(IOAccelChannel2 *channel);
    void free() override;
    void stop() override;
    bool init(IOGraphicsAccelerator2 *, UInt32 progressMilliseconds, SInt32 channels) override;
    OSObject *oldestPendingObject(SInt32 channel) override;
    void retainedNativeMethod_50() override;
    void writeStamp(SInt32 channel, void *record, UInt32 stamp) override;
    void initializeBarrierList(void *list) override;
    bool supportsBarrierLists() override;
    void writeBarrierElement(void *list, UInt32 channel, UInt32 stamp) override;
};
static_assert(sizeof(AGXG3EventMachine) == 7456, "G3 event machine and borrowed policy");
#endif
