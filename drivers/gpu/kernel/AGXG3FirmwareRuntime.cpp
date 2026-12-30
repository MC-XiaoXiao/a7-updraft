#include "AGXG3FirmwareRuntime.h"
#include "AGXG3FirmwareResources.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3B0Accelerator.h"
#endif
#include <kern/debug.h>
#include <machine/machine_routines.h>
#include <IOKit/IOLib.h>

struct BootArguments {
    const AGXG3Bus *bus;
    uint32_t interval_seconds;
};

struct SubmitArguments {
    const AGXG3FirmwareKick *kick;
    const AGXG3DeviceControlRecord *record;
    uint32_t *submitted_slot;
    uint32_t flags;
    uint32_t interval_seconds;
};

struct ChannelArguments {
    const AGXG3FirmwareKick *kick;
    const AGXG3FirmwareChannelSubmission *submission;
    uint32_t interval_seconds;
};

bool AGXG3FirmwareRuntime::init(OSObject *owner, IOService *provider, IOWorkLoop *workLoop,
                                AGXG3FirmwareResources *resources, const AGXG3FirmwareEventSink *sink,
                                AGXG3FirmwareInterruptDispatch *dispatcher)
{
    work_loop = workLoop;
    firmware_resources = resources;
    command_gate = IOCommandGate::commandGate(owner);
    if (!command_gate)
        return false;
    if (work_loop->addEventSource(command_gate) != kIOReturnSuccess) {
        command_gate->release();
        return false;
    }
    AGXG3FirmwareEventRing ring;
    resources->shared()->eventRing(&ring);
    firmware_events.init(command_gate, &ring, sink);
    AGXG3DeviceControlRing control;
    resources->shared()->deviceControlRing(&control);
    device_control.init(&control);
    AGXG3DeviceControlRing channels[3];
    for (unsigned i=0; i<3; ++i)
        resources->shared()->workChannelRing(i, &channels[i]);
    work_queues.init(channels);
    if (!firmware_interrupt.init(owner, provider, work_loop, dispatcher)) {
        work_loop->removeEventSource(command_gate);
        command_gate->release();
        return false;
    }
    return true;
}

IOReturn AGXG3FirmwareRuntime::bootAction(OSObject *, void *runtime, void *arguments, void *, void *)
{
    auto *self = static_cast<AGXG3FirmwareRuntime *>(runtime);
    const auto *boot = static_cast<const BootArguments *>(arguments);
    self->resetHardware(boot->bus);
    return self->startFirmware(boot->bus, boot->interval_seconds)
        ? kIOReturnSuccess : kIOReturnError;
}

void AGXG3FirmwareRuntime::bindPower(AGXG3Fender *controller, UInt8 flags, volatile UInt32 *ack, UInt32 value)
{
    fender = controller;
    configuration_flags = flags;
    sw_irq_ack = ack;
    sw_irq_ack_value = value;
}

void AGXG3FirmwareRuntime::resetHardware(const AGXG3Bus *bus)
{
    bool powered = fender && fender->isPowered();
    if (powered) {
        fender->setPowerInterruptEnable(3);
        fender->writeSleepControlDefault();
        fender->resetScript();
    }
    if (powered && useGPC()) {
        fender->emitWrite64(0x100, 0x00e7fffffffffc1dULL, 0xff);
        fender->emitWrite64(0x100, 0x00e7fe071ffffc1dULL, 0xff);
        fender->emitWrite64(0x100, 0x0000000100000000ULL, 0xff);
        fender->emitWrite32(0xbf8, 1, 0xff);
        fender->emitWrite64(0x1200, firmware_resources->addressSpace()->catalogPhysicalAddress(), 0xff);
        fender->emitWrite64(0x100, 0, 0xff);
        fender->finishScript();
    } else {
        firmware_resources->firmware()->resetHardware(bus);
    }
    UInt64 timestamp = ml_get_wake_timebase();
    auto parameters = static_cast<UInt8 *>(firmware_resources->shared()->cpuAddress(AGXG3FirmwareSharedMemory::MetaParameters));
    __builtin_memcpy(parameters+1236, &timestamp, sizeof(timestamp));
}

bool AGXG3FirmwareRuntime::startFirmware(const AGXG3Bus *bus, uint32_t intervalSeconds)
{
    if (useGPC() && fender) {
        fender->setPerformanceOverride(0);
        fender->requestPerformanceState(1);
        return firmware_events.waitUntilAlive(intervalSeconds);
    }
    return firmware_events.bootFirmware(bus, intervalSeconds);
}

void AGXG3FirmwareRuntime::configureDiagnostics(AGXG3Statistics *statistics, IOLock *lock, UInt32 core)
{
    auto shared = firmware_resources->shared();
    AGXG3FirmwareDrainBuffers buffers = {
        static_cast<AGXG3FirmwareEventIndices *>(shared->cpuAddress(AGXG3FirmwareSharedMemory::LogIndices)),
        static_cast<const AGXG3FirmwareEvent *>(shared->cpuAddress(AGXG3FirmwareSharedMemory::LogRecords)),
        static_cast<AGXG3FirmwareLogCell *>(shared->cpuAddress(AGXG3FirmwareSharedMemory::LogText)),
        static_cast<AGXG3FirmwareEventIndices *>(shared->cpuAddress(AGXG3FirmwareSharedMemory::Auxiliary0Indices)),
        static_cast<const AGXG3FirmwareEvent *>(shared->cpuAddress(AGXG3FirmwareSharedMemory::Auxiliary0Records)),
        static_cast<AGXG3FirmwareEventIndices *>(shared->cpuAddress(AGXG3FirmwareSharedMemory::Auxiliary1Indices)),
        static_cast<const AGXG3FirmwareStatistic *>(shared->cpuAddress(AGXG3FirmwareSharedMemory::Auxiliary1Records))
    };
    diagnostics.init(&buffers, statistics, lock, core);
}

void AGXG3FirmwareRuntime::acknowledgeInterrupt(const AGXG3Bus *bus, UInt8 powerState)
{
    if (useGPC())
        *sw_irq_ack = sw_irq_ack_value;
    else if (powerState == 1)
        bus->write32(bus->context, 0xac8, 0);
}

bool AGXG3FirmwareRuntime::isPoweredForInterrupt(UInt8 powerState) const
{
    if (!fender)
        return powerState == 1;
    if (fender->performanceState() < 1)
        return false;
    auto perf = fender->performanceState();
    auto meta = static_cast<const UInt32 *>(firmware_resources->shared()->cpuAddress(AGXG3FirmwareSharedMemory::MetaParameters));
    return perf <= meta[0x30c / 4] && !fender->sleepControlBit29();
}

void AGXG3FirmwareRuntime::processDiagnostics()
{
    diagnostics.processLogs();
    diagnostics.processTrace();
    diagnostics.processStatistics();
}

void AGXG3FirmwareRuntime::stopFirmware(const AGXG3Bus *bus, UInt8 powerState, UInt8 debugFlags)
{
    if (fender) {
        if (fender->isPowered()) {
            fender->setPerformanceOverride(0);
            fender->requestPerformanceState(0);
        }
        firmware_events.clearAlive();
        return;
    }
    processDiagnostics();
    if (powerState == 1 || (debugFlags & 0x12) == 0x10) {
        agxg3_meta_write(bus, 0x4800000, 0xfffffffe);
        UInt32 elapsed = 0;
        while ((bus->read32(bus->context, 0xa18) & 0x5000000) != 0x5000000) {
            bus->delay_us(bus->context, 10);
            elapsed += 10;
            if (elapsed > 100000) {
                IOLog("AGXG3: Timed out waiting for register 0x0a18 (read 0x%08x, elapsed_time_ms: %u, value: 0x05000000, mask: 0x05000000)\n",
                      bus->read32(bus->context, 0xa18), elapsed/1000);
                IOLog("AGXG3: Timed out waiting for META slave port idle (0x%08x); subsequent reads unreliable\n",
                      bus->read32(bus->context, 0xa18));
                break;
            }
        }
    }
    firmware_events.clearAlive();
}

/* Query8761b50 uses IOSleep milliseconds, unlike the META port's IODelay
 * microseconds. Preserve both stock 3010ms waits and the diagnostic reread;
 * expiry continues the transaction and does not manufacture an error value.
 */
static void waitForMetaQuery(const AGXG3Bus *bus)
{
    UInt32 elapsed = 0;
    while (!(agxg3_meta_read(bus, 0x480fff8) & 0x80000000)) {
        IOSleep(10);
        elapsed += 10;
        if (elapsed >= 3001) {
            IOLog("AGXG3: Timed out waiting for Meta register 0x0480fff8 (read 0x%08x, elapsed_time_ms: %u)\n",
                  agxg3_meta_read(bus, 0x480fff8), elapsed);
            break;
        }
    }
}

bool AGXG3FirmwareRuntime::hardwareIdle(const AGXG3Bus *bus) const
{
    if (fender)
        return fender->hardwareIdle();
    waitForMetaQuery(bus);
    agxg3_meta_write(bus, 0x480fff8, 0x10017);
    waitForMetaQuery(bus);
    return !(agxg3_meta_read(bus, 0x480fff0) & 1);
}

bool AGXG3FirmwareRuntime::boot(const AGXG3Bus *bus, uint32_t intervalSeconds)
{
    BootArguments arguments = {bus, intervalSeconds};
    return command_gate->runAction(bootAction, this, &arguments) == kIOReturnSuccess;
}

IOReturn AGXG3FirmwareRuntime::enqueueAction(OSObject *, void *runtime, void *record,
                                            void *submittedSlot, void *)
{
    auto *self = static_cast<AGXG3FirmwareRuntime *>(runtime);
    return self->device_control.enqueueRecord(static_cast<const AGXG3DeviceControlRecord *>(record),
                                         static_cast<uint32_t *>(submittedSlot));
}

IOReturn AGXG3FirmwareRuntime::enqueueDeviceControl(const AGXG3DeviceControlRecord *record,
                                                   uint32_t *submittedSlot)
{
    return command_gate->runAction(enqueueAction, this,
                                    const_cast<AGXG3DeviceControlRecord *>(record), submittedSlot);
}

IOReturn AGXG3FirmwareRuntime::submitAction(OSObject *owner, void *runtime, void *arguments, void *, void *)
{
    auto *self = static_cast<AGXG3FirmwareRuntime *>(runtime);
    const auto *submit = static_cast<const SubmitArguments *>(arguments);
#if AGX_IOGPU_FAMILY
    static_cast<AGXAcceleratorG3_B0 *>(owner)->prepareDeviceControl();
#else
    static_cast<AGXG3B0Accelerator *>(owner)->prepareDeviceControl();
#endif
    if (self->firmware_events.aliveState()->alive != 1 &&
        !self->firmware_events.waitUntilAlive(submit->interval_seconds))
        panic("AGXG3: Firmware not alive. Failed to submit to device control ring");
    IOReturn result = self->device_control.enqueueRecord(submit->record, submit->submitted_slot);
    if (submit->flags & 3)
        agxg3_kick_firmware(submit->kick);
    return result;
}

IOReturn AGXG3FirmwareRuntime::submitDeviceControl(const AGXG3FirmwareKick *kick,
                                                  const AGXG3DeviceControlRecord *record,
                                                  uint32_t flags, uint32_t *submittedSlot,
                                                  uint32_t intervalSeconds)
{
    SubmitArguments arguments = {kick, record, submittedSlot, flags, intervalSeconds};
    return command_gate->runAction(submitAction, this, &arguments);
}

IOReturn AGXG3FirmwareRuntime::submitDeviceControlSync(const AGXG3FirmwareKick *kick,
                                                      const AGXG3DeviceControlRecord *record,
                                                      uint32_t flags, uint32_t intervalSeconds)
{
    uint32_t initialRead = device_control.readIndex();
    uint32_t submittedSlot = 0;
    IOReturn result = submitDeviceControl(kick, record, flags, &submittedSlot, intervalSeconds);
    if (result != kIOReturnSuccess || !(flags & 2))
        return result;
    return device_control.waitForConsumption(initialRead, submittedSlot, intervalSeconds, record);
}

IOReturn AGXG3FirmwareRuntime::submitChannelAction(OSObject *, void *runtime, void *arguments, void *, void *)
{
    auto self = static_cast<AGXG3FirmwareRuntime *>(runtime);
    auto args = static_cast<const ChannelArguments *>(arguments);
    if (self->firmware_events.aliveState()->alive != 1 &&
        !self->firmware_events.waitUntilAlive(args->interval_seconds))
        panic("AGXG3: Firmware not alive. Failed to submit work channel");
    self->work_queues.enqueueChannel(args->submission);
    agxg3_kick_firmware(args->kick);
    return kIOReturnSuccess;
}

IOReturn AGXG3FirmwareRuntime::submitWorkChannel(const AGXG3FirmwareKick *kick,
    const AGXG3FirmwareChannelSubmission *submission, uint32_t intervalSeconds)
{
    ChannelArguments args = {kick, submission, intervalSeconds};
    return command_gate->runAction(submitChannelAction, this, &args);
}

void AGXG3FirmwareRuntime::free()
{
    firmware_interrupt.free();
    work_loop->removeEventSource(command_gate);
    command_gate->release();
}

const AGXG3FirmwareAliveState *AGXG3FirmwareRuntime::aliveState() const
{
    return firmware_events.aliveState();
}
