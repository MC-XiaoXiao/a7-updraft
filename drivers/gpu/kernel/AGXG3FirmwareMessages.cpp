#include "AGXG3FirmwareMessages.h"
#include "AGXG3InvalidChannel.h"
#include "AGXG3ServiceRuntime.h"
#include "AGXG3B0Accelerator.h"
#include "AGXG3ParameterManagement.h"
#include "AGXG3EventMachine.h"
#include "AGXG3Channel.h"
#include <IOKit/IOLib.h>
#include <kern/debug.h>

bool AGXG3FirmwareMessages::init(AGXG3B0Accelerator *accelerator,
    AGXG3ServiceRuntime *service)
{
    owner = accelerator;
    runtime = service;
    work_loop = IOWorkLoop::workLoop();
    if (!work_loop) return false;
    source = IOInterruptEventSource::interruptEventSource(owner, growAction, nullptr, 0);
    if (!source) return false;
    source->setRefcon(this);
    if (work_loop->addEventSource(source)) {
        source->release();
        source = nullptr;
        return false;
    }
    source_added = true;
    invalid = new AGXG3InvalidChannel;
    if (!invalid || !invalid->init(owner, runtime)) return false;
    runtime->eventState()->special_object = invalid;
    return true;
}

void AGXG3FirmwareMessages::message(void *context, const AGXG3FirmwareEvent *event)
{
    static_cast<AGXG3FirmwareMessages *>(context)->process(event);
}

void AGXG3FirmwareMessages::process(const AGXG3FirmwareEvent *event)
{
    const auto w = event->words;
    switch (event->type) {
    case 4:
        IOLog("AGXG3: Firmware fault event channel=%d code=%u record="
              "%08x %08x %08x %08x %08x %08x %08x %08x %08x %08x %08x\n",
            SInt32(w[2]), w[5], event->type,
            w[0], w[1], w[2], w[3], w[4], w[5], w[6], w[7], w[8], w[9]);
        if (!runtime->inRecovery()) {
            fault.firmware_handled = w[3] != 0;
            fault.information[0] = w[8];
            fault.information[1] = w[7];
            fault.reason = 2;
            fault.code = w[5];
            fault.channel = SInt32(w[2]) == -1 ? 127 : SInt32(w[2]);
            owner->eventMachine()->signalHardwareError(1, fault.channel);
        }
        break;
    case 7: {
        auto binding = owner->parameterIDs()->lookup(w[1]);
        auto parameter = AGXG3ParameterManagement::fromHardwareBinding(binding);
        if (!parameter) {
            IOLog("AGXG3: Firmware PB grow requested unknown parameter %u\n", w[1]);
            break;
        }
        parameter->retain();
        if (pending_parameter) pending_parameter->release();
        pending_parameter = parameter;
        pending_words[0] = w[0];
        pending_words[1] = w[2];
        source->interruptOccurred(nullptr, nullptr, 0);
        break;
    }
    case 8: {
        if (w[0] > 1) panic("AGXG3: ChannelError of unknown type (%u)", w[0]);
        runtime->reporting()->noteChannelError(w[0], w[1]);
        auto channel = static_cast<AGXG3EventMachine *>(owner->eventMachine())->logicalChannel(w[2]);
        if (!channel) {
            IOLog("AGXG3: Firmware error for unknown channel %u\n", w[2]);
            break;
        }
        channel->markFirmwareSubmissionError(w[3], w[0] == 1 ? 14 : 13);
        AGXG3DeviceControlRecord response = {{13, w[1],
            UInt32(owner->firmwareContextForChannel(w[2])), w[3], 0}};
        runtime->submitDeviceControl(&response);
        break;
    }
    // 0/alive and1/completion are consumed by the normal runtime dispatcher.
    // 9 belongs to the absent optional firmware interface; other types are
    // ignored by the original normal control-ring switch.
    default:
        break;
    }
}

void AGXG3FirmwareMessages::growAction(OSObject *, IOInterruptEventSource *sender, int)
{
    static_cast<AGXG3FirmwareMessages *>(sender->getRefcon())->grow();
}

void AGXG3FirmwareMessages::grow()
{
    auto parameter = pending_parameter;
    if (!parameter) return;
    UInt32 arguments[2] = {pending_words[0], pending_words[1]};
    pending_parameter = nullptr;
    UInt32 head = parameter->growImmediately();
    AGXG3DeviceControlRecord response = {{12, head, parameter->immediatePreviousTailMETA(),
        arguments[0], arguments[1]}};
    runtime->submitDeviceControl(&response);
    parameter->release();
}

void AGXG3FirmwareMessages::quiesce()
{
    if (source_added) {
        source->disable();
        work_loop->removeEventSource(source);
        source_added = false;
    }
}

void AGXG3FirmwareMessages::free()
{
    // Service has joined ring producers and recovery callbacks first.
    quiesce();
    if (source) { source->release(); source = nullptr; }
    if (pending_parameter) { pending_parameter->release(); pending_parameter = nullptr; }
    if (invalid) { invalid->release(); invalid = nullptr; }
    if (runtime) runtime->eventState()->special_object = nullptr;
    if (work_loop) { work_loop->release(); work_loop = nullptr; }
}
