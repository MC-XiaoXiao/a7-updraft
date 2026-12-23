#ifndef A7_GPU_AGXG3_FIRMWARE_RUNTIME_H
#define A7_GPU_AGXG3_FIRMWARE_RUNTIME_H

#include "AGXG3FirmwareEvents.h"
#include "AGXG3FirmwareInterrupt.h"
#include "AGXG3DeviceControl.h"
#include "AGXG3FirmwareKick.h"
#include "AGXG3FirmwareWorkQueues.h"
#include "AGXG3FirmwareDrain.h"

class AGXG3FirmwareResources;
class AGXG3AddressSpace;
struct AGXG3ContextTask;

/* Cold bootstrap on the accelerator's work loop. The accelerator retains the
 * owner/provider/work loop and initialized, configured memory resources. It
 * powers and quiesces hardware before boot(), then stops firmware/IRQ users
 * before free(). This object owns its command gate and control-ring source;
 * other firmware messages go to the supplied backend. init -> boot -> free;
 * free() follows successful init().
 */
class AGXG3FirmwareRuntime {
public:
    // Cold service start keeps IRQ disabled until diagnostics, dispatch and
    // wake inputs are bound, then enables it after reset and before boot wait.
    bool init(OSObject *owner, IOService *provider, IOWorkLoop *workLoop,
              AGXG3FirmwareResources *resources, const AGXG3FirmwareEventSink *sink,
              bool enableInterruptImmediately = true);
    bool boot(const AGXG3Bus *bus, uint32_t intervalSeconds);
    /* Split stages for normal wake: caller holds this runtime's gate and
     * enables event sources after reset, before release/wait. Neither stage
     * clears the persistent ready marker or manufactures a new alive event.
     */
    void resetHardware(const AGXG3Bus *);
    bool startFirmware(const AGXG3Bus *, uint32_t intervalSeconds);
    void clearFirmwareAlive() { firmware_events.clearAlive(); }
    IOEventSource *interruptSource() const { return firmware_interrupt.eventSource(); }
    void configureDiagnostics(AGXG3Statistics *, IOLock *traceLock, UInt32 traceCore);
    void setInterruptAction(IOInterruptEventSource::Action handler, void *refcon) {
        firmware_interrupt.setAction(handler, refcon);
    }
    void acknowledgeInterrupt(const AGXG3Bus *, UInt8 powerState);
    UInt32 processFirmwareEvents(const AGXG3FirmwareEventSink *sink) {
        return firmware_events.processMessages(sink);
    }
    void processDiagnostics();
    void processTrace() { diagnostics.processTrace(); }
    /* Normal stop24 with optional firmware interface absent. Caller holds the
     * gate and has already established the original idle/quiescence eligibility.
     * Drains all diagnostic rings before stopping META and clearing alive.
     * Event-source disable and clock/power transitions follow at service level.
     */
    void stopFirmware(const AGXG3Bus *, UInt8 powerState, UInt8 debugFlags);
    /* Normal firmware slots33/28/29/34, in their original short-circuit order:
     * ready, alive&&!waiting, empty firmware-to-CPU event ring, META idle query23.
     * Caller holds the gate; the native event-machine check follows this.
     */
    bool canStopFirmware(const AGXG3Bus *) const;
    /* Original firmware34 query23, without the separate ready/alive/ring
     * checks. The idle timer calls it before the complete stop decision.
     */
    bool hardwareIdle(const AGXG3Bus *) const;
    bool hasPendingFirmwareEvents() const { return firmware_events.hasPending(); }
    /* After successful boot, enqueue under the same gate. The owner performs
     * the coherency/power and firmware-kick step before awaiting completion.
     */
    IOReturn enqueueDeviceControl(const AGXG3DeviceControlRecord *record, uint32_t *submittedSlot);
    /* Waits for alive or panics as the original submit method; enqueues and
     * kicks when flags & 3. The caller supplies live GPC/power inputs and its
     * accelerator restart backend. Returns after publication/doorbell, before
     * firmware consumption or execution completion.
     */
    IOReturn submitDeviceControl(const AGXG3FirmwareKick *kick, const AGXG3DeviceControlRecord *record,
                                 uint32_t flags, uint32_t *submittedSlot, uint32_t intervalSeconds);
    /* Native iOS 13 helper policy: snapshot read before runAction, propagate
     * its error, and wait for this slot's consumption only when flags & 2.
     * Adds no gate hold around the consumer wait.
     */
    IOReturn submitDeviceControlSync(const AGXG3FirmwareKick *kick,
                                     const AGXG3DeviceControlRecord *record,
                                     uint32_t flags, uint32_t intervalSeconds);
    uint32_t deviceControlReadIndex() const { return device_control.readIndex(); }
    IOReturn waitForDeviceControl(uint32_t initialRead, uint32_t slot,
                                  uint32_t seconds, const AGXG3DeviceControlRecord *record) const {
        return device_control.waitForConsumption(initialRead,slot,seconds,record);
    }
    /* Scheduler eligibility and first-submission state are already resolved
     * by the caller. Publish one A7 TA/3D/CL transport record and kick, under
     * the same native command gate. Does not await consumption/execution.
     */
    IOReturn submitWorkChannel(const AGXG3FirmwareKick *,
                               const AGXG3FirmwareChannelSubmission *, uint32_t intervalSeconds);
    /* Native iOS 13 context binding: the accelerator serializes registration
     * and owns the already allocated context ID. Reads the current published
     * generation; it does not advance it. Null space clears both shared words.
     * running is the accelerator state, not the firmware-alive byte. Running
     * updates send type 3 with flags 1; no consumption wait or rollback on a
     * submission error. Fences/invalidation must finish before ID/table reuse.
     */
    IOReturn registerContext(uint32_t context, AGXG3AddressSpace *space,
                             const AGXG3FirmwareKick *kick, uint32_t intervalSeconds,
                             bool running);
    /* Publish device first, then task, to the actual firmware context tags.
     * Return only the target task's change, as native firmware54. The owner
     * serializes this with table edits and completes invalidation separately.
     */
    bool publishTask(AGXG3ContextTask *device, AGXG3ContextTask *task);
    void quiesceInterrupt() { firmware_interrupt.quiesce(); }
    void processStatistics() { diagnostics.processStatistics(); }
    void free();
    const AGXG3FirmwareAliveState *aliveState() const;
    IOCommandGate *commandGate() const { return command_gate; }

private:
    static IOReturn bootAction(OSObject *owner, void *runtime, void *arguments, void *, void *);
    static IOReturn enqueueAction(OSObject *owner, void *runtime, void *record, void *submittedSlot, void *);
    static IOReturn submitAction(OSObject *owner, void *runtime, void *arguments, void *, void *);
    static IOReturn submitChannelAction(OSObject *, void *runtime, void *arguments, void *, void *);
    IOCommandGate *command_gate;
    IOWorkLoop *work_loop;
    AGXG3FirmwareResources *firmware_resources;
    AGXG3FirmwareEvents firmware_events;
    AGXG3FirmwareInterrupt firmware_interrupt;
    AGXG3DeviceControl device_control;
    AGXG3FirmwareWorkQueues work_queues;
    AGXG3FirmwareDrain diagnostics;
};
static_assert(sizeof(AGXG3FirmwareRuntime) == 256, "source firmware runtime with owned diagnostic consumer");

#endif
