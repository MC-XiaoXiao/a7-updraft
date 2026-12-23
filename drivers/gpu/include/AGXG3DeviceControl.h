#ifndef A7_GPU_AGXG3_DEVICE_CONTROL_H
#define A7_GPU_AGXG3_DEVICE_CONTROL_H

#include "AGXG3FirmwareEvents.h"

struct AGXG3DeviceControlRecord {
    uint32_t words[5];
};

struct AGXG3DeviceControlRing {
    AGXG3FirmwareEventIndices *indices;
    AGXG3DeviceControlRecord *records;
};

/* Device-control producer, serialized by the accelerator's command gate.
 * The caller retains mapped shared storage and a live firmware consumer.
 * enqueueRecord() publishes one record and returns its slot, following the iOS 13
 * interface. It does not kick firmware: coherency/power preparation and the
 * MTS_SCHEDULE doorbell belong to the subsequent submission step.
 */
class AGXG3DeviceControl {
public:
    void init(const AGXG3DeviceControlRing *ring);
    IOReturn enqueueRecord(const AGXG3DeviceControlRecord *record, uint32_t *submittedSlot);
    uint32_t readIndex() const;
    /* iOS 13 consumer progress policy, after submission has returned from its
     * command-gate action. initialRead is the snapshot BEFORE that action;
     * submittedSlot is its slot output. intervalSeconds is the accelerator's
     * original configured timeout. This waits for consumption, not execution.
     */
    IOReturn waitForConsumption(uint32_t initialRead, uint32_t submittedSlot,
                                uint32_t intervalSeconds, const AGXG3DeviceControlRecord *record) const;

private:
    AGXG3DeviceControlRing ring;
};

#endif
