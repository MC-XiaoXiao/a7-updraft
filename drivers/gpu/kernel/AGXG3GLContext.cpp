#include "AGXG3GLContext.h"
#include <kern/debug.h>
#include <sys/proc.h>
#include "AGXG3NativeGL.h"
#include "AGXG3GLCommandHeader.h"
#include "AGXG3AllocationList.h"
#include "AGXG3Accelerator.h"
#include "AGXG3CommandBuffer.h"
#include "IOAccel13Resource.h"
#include "AGXG3FastRenderTarget.h"
#include "AGXG3RenderTargetMemory.h"
#include "AGXG3TimeStampQueue.h"
#include "AGXG3WorkChannel.h"
#include "AGXG3Shared.h"
#include "AGXG3Task.h"
#include "AGXG3Resource.h"
#include "AGXG3FirmwareImage.h"
#include <libkern/OSAtomic.h>

extern "C" int proc_pidbackgrounded(pid_t, int *);
extern "C" volatile SInt64 agxg3_ioaccel_submission_id;
extern "C" UInt32 agxg3_ioaccel_gpu_submissions;

OSDefineMetaClassAndStructors(AGXG3GLContext, IOAccelGLContext2)

void AGXG3GLContext::resetForFirmwareRestart()
{
    if (!needsFirmwareRestartReset())
        return;
    tiler_channel->resetForFirmwareRestart();
    render_channel->resetForFirmwareRestart();
    UInt32 effective = priority;
    if (background_pid) {
        int background = 0;
        if (proc_pidbackgrounded(background_pid, &background))
            background_pid = 0;
        else if (background)
            effective = 2;
    }
    tiler_channel->setPriority(effective, 0, 0);
    render_channel->setPriority(effective, 0, 0);
    timestamps->reset();
    parameters->resetParameterState();
    render_target->clearAuxiliaryForFirmwareRestart();
}

void AGXG3GLContext::configureRuntime(const AGXG3GLRuntimeConfiguration *configuration)
{
    runtime_configuration = configuration;
}

bool AGXG3GLContext::initGPUContext()
{
    if (!IOAccelGLContext2::initGPUContext())
        return false;
    auto *owner = static_cast<AGXG3Accelerator *>(accelerator());
    const auto &config = *runtime_configuration;
    fast_target = owner->newFastRenderTarget();
    if (!fast_target)
        goto failedParent;
    if (!fast_target->init()) {
        fast_target->release();
        fast_target = nullptr;
        goto failedParent;
    }
    render_target = AGXG3RenderTargetMemory::create(config.render_target_depth);
    if (!render_target)
        goto failedTarget;
    if (!render_target->init(owner, sharedClient())) {
        render_target->release();
        render_target = nullptr;
        goto failedTarget;
    }
    priority = 1;
    background_pid = 0;
    command_buffer = new AGXG3CommandBuffer;
    if (!command_buffer)
        goto failedCommandAllocation;
    if (!static_cast<AGXG3CommandBuffer *>(command_buffer)->init(
            owner, static_cast<AGXG3Shared *>(sharedClient())))
        goto failedCommandOrTAAllocation;
    timestamps = new AGXG3TimeStampQueue;
    if (!timestamps)
        goto failedTimestampAllocation;
    if (!timestamps->init(owner->firmwareTimestampStorage(), config.parameters.resources.force_address_bit31))
        goto failedTimestampInitialization;
    tiler_channel = new AGXG3TAChannel;
    if (!tiler_channel)
        goto failedCommandOrTAAllocation;
    {
        AGXG3ChannelOptions options = {nativeWord1408(), 0, config.channel_depth,
            144, UInt32(144*config.channel_depth), config.parameters.resources.force_address_bit31,
            0, timestamps->gpuAddress()};
        if (!static_cast<AGXG3TAChannel *>(tiler_channel)->initWorkChannel(owner,
                &options, config.ta, config.submission))
            goto failedTAOrParameters;
    }
    parameters = AGXG3ParameterManagement::withConfiguration(owner, sharedClient(),
        sharedClient()->task(), contextEvents(), &config.parameters);
    if (!parameters)
        goto failedTAOrParameters;
    render_channel = new AGXG3RenderChannel;
    if (!render_channel)
        goto failedRenderAllocation;
    {
        AGXG3ChannelOptions options = {nativeWord1408(), 0, config.channel_depth,
            144, UInt32(144*config.channel_depth), config.parameters.resources.force_address_bit31,
            1, timestamps->gpuAddress()};
        if (!static_cast<AGXG3RenderChannel *>(render_channel)->initWorkChannel(owner,
                &options, config.render, config.submission))
            goto failedRenderInitialization;
    }
    serialize_tiling = false;
    ta_sequence = render_sequence = 0;
    return true;
failedRenderInitialization:
    releaseTargets();
    parameters->release();
    parameters = nullptr;
    if (command_buffer)
        command_buffer->release();
    command_buffer = nullptr;
    render_channel->release();
    render_channel = nullptr;
    goto failedTAReferences;
failedRenderAllocation:
    releaseTargets();
    parameters->release();
    parameters = nullptr;
    if (command_buffer)
        command_buffer->release();
    command_buffer = nullptr;
    goto failedTAReferences;
failedTAOrParameters:
    releaseTargets();
    if (command_buffer)
        command_buffer->release();
    command_buffer = nullptr;
failedTAReferences:
    tiler_channel->release();
    tiler_channel = nullptr;
    goto failedTimestampReference;
failedTimestampInitialization:
    releaseTargets();
    timestamps->release();
    timestamps = nullptr;
    if (command_buffer)
        command_buffer->release();
    command_buffer = nullptr;
    goto failedParent;
failedTimestampAllocation:
    releaseTargets();
    if (command_buffer)
        command_buffer->release();
    command_buffer = nullptr;
    goto failedParent;
failedCommandOrTAAllocation:
    releaseTargets();
    if (command_buffer)
        command_buffer->release();
    command_buffer = nullptr;
failedTimestampReference:
    // Native13 command-init failure also reaches this unconditional release.
    timestamps->release();
    timestamps = nullptr;
    goto failedParent;
failedCommandAllocation:
    releaseTargets();
    goto failedParent;
failedTarget:
    fast_target->release();
    fast_target = nullptr;
failedParent:
    IOAccelGLContext2::cleanupGPUContext();
    return false;
}

void AGXG3GLContext::releaseTargets()
{
    fast_target->release();
    fast_target = nullptr;
    render_target->release();
    render_target = nullptr;
}

void AGXG3GLContext::cleanupGPUContext()
{
    contextEvents()->waitForEvents(contextWaits());
    if (fast_target) { fast_target->release(); fast_target = nullptr; }
    if (render_target) { render_target->release(); render_target = nullptr; }
    if (parameters) { parameters->release(); parameters = nullptr; }
    if (tiler_channel) { tiler_channel->release(); tiler_channel = nullptr; }
    if (render_channel) { render_channel->release(); render_channel = nullptr; }
    if (command_buffer) { command_buffer->release(); command_buffer = nullptr; }
    if (timestamps) { timestamps->release(); timestamps = nullptr; }
    IOAccelGLContext2::cleanupGPUContext();
    // Native13 AGXMetaFirmware slot58 at6895868 is a bare return.
}

void AGXG3GLContext::reportMemory(void *report)
{
    parameters->reportMemory(report, nativeWord1408());
    static_cast<AGXG3Channel *>(tiler_channel)->reportMemory(report, nativeWord1408());
    static_cast<AGXG3Channel *>(render_channel)->reportMemory(report, nativeWord1408());
    IOAccelContext2::reportMemory(report);
}

IOAccelResource2 *AGXG3GLContext::allocateDataBuffer(bool, UInt32 dataClass)
{
    auto resource = IOAccelContext2::allocateDataBuffer(false, dataClass);
    if (resource) {
        // The three native17H35 eleven-class tables combined, not A7 offsets.
        static const UInt32 flags[11] = {5,5,5,0x110005,7,5,0x110005,7,5,5,5};
        UInt32 value;
        if (dataClass < 11) {
            value = flags[dataClass];
        } else {
            IOLog("AGXG3GLContext: Unhandled dbclass %u!\n", dataClass);
            value = 0xffff0005;
        }
        resource->setDataBufferFlags(value);
    }
    return resource;
}

bool AGXG3GLContext::readyForSubmit()
{
    static_cast<AGXG3Accelerator *>(accelerator())->waitForClientAccess(
        nativeWord1408(), submitterTraceIdentifier(), 0);
    return static_cast<AGXG3CommandBuffer *>(command_buffer)->readyForSubmit();
}

void AGXG3GLContext::waitForSubmit()
{
    UInt32 effective = priority;
    if (background_pid) {
        int background = 0;
        if (proc_pidbackgrounded(background_pid, &background))
            background_pid = 0;
        else if (background)
            effective = 2;
    }
    if (effective)
        static_cast<AGXG3CommandBuffer *>(command_buffer)->waitForSubmit();
}

void AGXG3GLContext::processGPUCommand(IOAccelCommandStreamInfo13 &stream)
{
    current_allocations = AGXG3AllocationList::create();
    if (!current_allocations) {
        setGPUError(0);
        return;
    }
    auto *header = reinterpret_cast<const AGXG3GLCommandHeader *>(stream.token);
    UInt32 flags = header->flags12;
    UInt32 count = header->allocation_count;
    UInt32 allocationOffset = header->allocation_offset;
    UInt32 bytes = header->payload_bytes;
    UInt32 payloadOffset = header->payload_offset;
    UInt32 type = header->type;
    UInt32 error = 0;
    if (!validateTokenSize(stream, 12)) {
        error = 13;
    } else if (payloadOffset != 40) {
        error = 15;
    } else if (type == 2) {
        if (bytes != 664 || count > 0x400 || allocationOffset != 704)
            error = 14;
    } else if (type != 1) {
        error = 16;
    } else if (bytes != 1480 || count > 0x400 || allocationOffset != 1520) {
        error = 14;
    }
    if (!error) {
        UInt16 words = (UInt16(allocationOffset + 8*count) + 11) >> 2;
        if (!validateTokenSize(stream, words))
            error = 13;
    }
    if (error) {
        setGPUError(error);
    } else {
        auto *token = reinterpret_cast<const UInt8 *>(stream.token);
        current_allocations->initWithAllocationList(sharedClient(),
            reinterpret_cast<const AGXG3AllocationReference *>(token + 8 + allocationOffset), count,
            reinterpret_cast<SInt32 *>(&contextError()), &contextErrorDetail());
        if (contextError() == 0 && flags == 0 && stream.ready)
            executeGPUWork(stream, type, token + 8 + payloadOffset, current_allocations);
    }
    current_allocations->release();
    current_allocations = nullptr;
}

void AGXG3GLContext::accountSubmission()
{
    auto *statistics = runtime_configuration->statistics;
    if (statistics->lock) {
        IOLockLock(statistics->lock);
        auto *lock = statistics->lock;
        ++statistics->submitted;
        if (lock)
            IOLockUnlock(lock);
    } else {
        ++statistics->submitted;
    }
}

void AGXG3GLContext::finishSubmission()
{
    if (runtime_configuration->synchronous_submission)
        contextEvents()->waitForEvents(contextWaits());
    ++agxg3_ioaccel_gpu_submissions;
}

void AGXG3GLContext::executeGPUWork(IOAccelCommandStreamInfo13 &stream, UInt32 type,
                                   const void *payload, AGXG3AllocationList *list)
{
    if (!validateTokenSize(stream, type == 2 ? 178 : 382)) {
        setGPUError(13);
        return;
    }
    auto *owner = static_cast<AGXG3Accelerator *>(accelerator());
    auto *events = contextEvents();
    auto *shared = static_cast<AGXG3Shared *>(sharedClient());
    auto *commands = static_cast<AGXG3CommandBuffer *>(command_buffer);
    const auto *bytes = static_cast<const UInt8 *>(payload);
    auto *ta = reinterpret_cast<UInt8 *>(&ta_work);
    auto *render = reinterpret_cast<UInt8 *>(&render_work);
    auto *taDescriptor = reinterpret_cast<IOAccelCommandDescriptor13 *>(&ta_work);
    auto *renderDescriptor = reinterpret_cast<IOAccelCommandDescriptor13 *>(&render_work);
    if (type != 2)
        agxg3_ta_work_initialize(&ta_work);
    agxg3_render_work_initialize(&render_work);
    accountSubmission();
    AGXG3ContextWaitList commandWaits, backingWaits;
    if (type == 2) {
        renderDescriptor->wordCount = sizeof(render_work);
        renderDescriptor->context = this;
        renderDescriptor->task = reinterpret_cast<IOAccelTask *>(nativeObject1432());
        agxg3_render_work_set_completion(&render_work,
            commands->currentGPUAddress(), commands->currentCPUAddress());
        *reinterpret_cast<UInt32 *>(render + 1148) = render_sequence++;
        if (!fast_target || !fast_target->load(
                reinterpret_cast<const AGXG3FastRenderTargetParameters *>(bytes + 560))) {
            // Mother13 writes only error here, preserving its existing detail.
            contextError() = UInt32(-1);
            return;
        }
        if (!list->prepare()) {
            setGPUError(11);
            return;
        }
        events->initializeEvents(&commandWaits);
        events->initializeEvents(&backingWaits);
        render_channel->acquireLogicalChannel();
        list->collectRenderDependencies(render_channel, events, &commandWaits, &backingWaits);
        agxg3_render_work_load_render(&render_work, payload);
        agxg3_render_work_bind_registers(&render_work, fast_target->registerBinding());
        render_channel->buildBarrierList(0, &commandWaits, render + 88);
        render_channel->advanceEvent();
        render_channel->writeSubmissionStamp(0, render + 80);
        events->mergeEvents(&backingWaits, shared->allEvents());
        list->mergeRenderEvents(render_channel, events, &backingWaits);
        *reinterpret_cast<UInt32 *>(render + 1152) =
            static_cast<AGXG3Task *>(renderDescriptor->task)->acquireContext(render_channel->channelIndex());
        render_channel->submitCommands(renderDescriptor);
        render_channel->includeEvent(contextWaits());
        events->copyEvents(contextWaits(), commands->currentEvents());
        list->complete();
        finishSubmission();
        return;
    }
    taDescriptor->wordCount = sizeof(ta_work);
    taDescriptor->context = this;
    taDescriptor->task = reinterpret_cast<IOAccelTask *>(nativeObject1432());
    agxg3_ta_work_set_completion(&ta_work,
        commands->currentGPUAddress(), commands->currentCPUAddress());
    renderDescriptor->wordCount = sizeof(render_work);
    renderDescriptor->context = this;
    renderDescriptor->task = reinterpret_cast<IOAccelTask *>(nativeObject1432());
    agxg3_render_work_set_completion(&render_work,
        commands->currentGPUAddress(), commands->currentCPUAddress());
    if (!render_target) {
        setGPUError(8);
        return;
    }
    render_target->reset();
    events->initializeEvents(&commandWaits);
    const auto *targetParameters = reinterpret_cast<const AGXG3RenderTargetParameters *>(bytes + 1064);
    auto *frameWaits = render_target->acquireFrame(targetParameters, &commandWaits);
    if (!frameWaits || !render_target->auxiliaryBuffer(0)) {
        setGPUError(9);
        return;
    }
    parameters->advanceFrame();
    if (!parameters->update(UInt32(targetParameters->width*targetParameters->height + 0xfffff) & 0xfff00000)) {
        setGPUError(10);
        return;
    }
    if (!list->prepare()) {
        parameters->completeSubmission();
        setGPUError(11);
        return;
    }
    auto *target = render_target->mainResource();
    auto *tailPointers = render_target->auxiliaryResource(0);
    if (!target->prepare()) {
        IOLog("AGXk: %s:%d:%s: *** Failed to prepare render target memory\n",
            "agxk_render_target.cpp", 374, "prepare");
        parameters->completeSubmission();
        list->complete();
        setGPUError(12);
        return;
    }
    if (!tailPointers->prepare()) {
        IOLog("AGXk: %s:%d:%s: *** Failed to prepare render target tail pointers[%d]\n",
            "agxk_render_target.cpp", 356, "prepareGtpOnlyBuffers", 0);
        target->complete();
        parameters->completeSubmission();
        list->complete();
        setGPUError(12);
        list->release();
        current_allocations = nullptr;
        list = current_allocations;
        // Mother13 continues to the TA resource path after clearing this list.
    }
    events->initializeEvents(&backingWaits);
    tiler_channel->acquireLogicalChannel();
    events->mergeEvents(&commandWaits, &backingWaits);
    list->beginChannelUse(tiler_channel, 0, events, &backingWaits);
    list->collectBackingDependencies(2, events, &backingWaits);
    events->mergeEvents(shared->allEvents(), &backingWaits);
    events->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(tailPointers->metadataAddress()), &backingWaits);
    target->beginChannelUse(tiler_channel, 1);
    tailPointers->beginChannelUse(tiler_channel, 1);
    parameters->captureFrameEvents(&backingWaits);
    parameters->captureLookupEvents(&backingWaits);
    parameters->beginChannelUse(tiler_channel, true);
    if (serialize_tiling)
        events->mergeEvents(contextWaits(), &backingWaits);
    agxg3_ta_work_load(&ta_work, payload);
    render_target->bindTAWork(&ta_work, 0);
    parameters->bindTAWork(&ta_work);
    tiler_channel->buildBarrierList(0, &backingWaits, ta + 88);
    tiler_channel->advanceEvent();
    tiler_channel->writeSubmissionStamp(0, ta + 80);
    list->endChannelUse(tiler_channel, 0);
    target->endChannelUse(tiler_channel);
    tailPointers->endChannelUse(tiler_channel);
    parameters->endChannelUse(tiler_channel);
    parameters->releaseRetiredIndices();
    parameters->didSubmit();
    events->initializeEvents(&backingWaits);
    render_channel->acquireLogicalChannel();
    list->beginChannelUse(render_channel, 2, events, &backingWaits);
    target->beginChannelUse(render_channel, 0);
    events->mergeEvents(reinterpret_cast<const AGXG3ContextWaitList *>(target->metadataAddress(false)), &backingWaits);
    parameters->captureFrameEvents(&backingWaits);
    parameters->beginChannelUse(render_channel, false);
    tiler_channel->includeEvent(&backingWaits);
    agxg3_render_work_load_combined(&render_work, payload);
    render_target->bindRenderWork(&render_work);
    parameters->bindRenderWork(&render_work);
    render_channel->preferRenderDependency(tiler_channel->channelIndex());
    render_channel->buildBarrierList(0, &backingWaits, render + 88);
    render_channel->advanceEvent();
    render_channel->writeSubmissionStamp(0, render + 80);
    list->recordRenderEvents(render_channel, tiler_channel);
    target->endChannelUse(render_channel);
    parameters->endChannelUse(render_channel);
    UInt32 parameterID = parameters->acquireHardwareID(render_channel->channelIndex());
    *reinterpret_cast<UInt32 *>(ta + 536) = parameterID;
    *reinterpret_cast<UInt32 *>(render + 1056) = parameterID;
    auto *task = static_cast<AGXG3Task *>(renderDescriptor->task);
    *reinterpret_cast<UInt32 *>(ta + 636) = task->acquireContext(tiler_channel->channelIndex());
    *reinterpret_cast<UInt32 *>(render + 1152) = task->acquireContext(render_channel->channelIndex());
    renderDescriptor->traceIdentifier = OSAddAtomic64(1, &agxg3_ioaccel_submission_id);
    taDescriptor->traceIdentifier = OSAddAtomic64(1, &agxg3_ioaccel_submission_id);
    *reinterpret_cast<UInt32 *>(render + 1148) = render_sequence++;
    *reinterpret_cast<UInt32 *>(ta + 632) = ta_sequence++;
    owner->fenceManager()->registerChannel(tiler_channel->firmwareFenceState());
    owner->fenceManager()->registerChannel(render_channel->firmwareFenceState());
    render_channel->submitCommands(renderDescriptor);
    *reinterpret_cast<UInt32 *>(ta + 644) = agxg3_firmware_meta_address(render_channel->firmwareMetadataGPU(),
        0, runtime_configuration->parameters.resources.force_address_bit31);
    *reinterpret_cast<UInt32 *>(ta + 648) = render_channel->firstRenderBarrierWrite();
    tiler_channel->submitCommands(taDescriptor);
    tiler_channel->includeEvent(contextWaits());
    render_channel->includeEvent(contextWaits());
    events->copyEvents(contextWaits(), commands->currentEvents());
    tiler_channel->includeEvent(frameWaits);
    render_channel->includeEvent(frameWaits);
    list->complete();
    parameters->completeSubmission();
    target->complete();
    tailPointers->complete();
    finishSubmission();
}

IOExternalMethod *AGXG3GLContext::externalMethodTable()
{
    static IOExternalMethod method = {nullptr,
        static_cast<IOMethod>(&AGXG3GLContext::setTilingSerialization),
        kIOUCScalarIScalarO, 1, 0};
    return &method;
}

IOReturn AGXG3GLContext::setTilingSerialization(void *enabled, void *, void *, void *, void *, void *)
{
    static_cast<AGXG3Accelerator *>(accelerator())->lockFamilyAccess();
    serialize_tiling = UInt32(reinterpret_cast<uintptr_t>(enabled)) != 0;
    static_cast<AGXG3Accelerator *>(accelerator())->unlockFamilyAccess();
    return 0;
}

void AGXG3GLContext::configureProtocol(IOExternalMethod *methods,
                                     const AGXG3GLMemoryProfile *profile)
{
    agx_methods = methods;
    memory_profile = profile;
}

void AGXG3GLContext::configureCommandBackend(AGXG3Channel *tiler, AGXG3Channel *render, OSObject *commands)
{
    tiler_channel = tiler;
    render_channel = render;
    command_buffer = commands;
    priority = 1;
    background_pid = 0;
}

void AGXG3GLContext::processCommand(IOAccelCommandStreamInfo13 &stream)
{
    switch (stream.opcode) {
    case 0x80:
        processGPUCommand(stream);
        break;
    case 0x81:
        agxg3_native_gl_command_finish(command_buffer);
        break;
    case 0x82:
        if (validateTokenSize(stream, 3)) {
            UInt32 index = stream.token[2];
            if (index >= (eventRecordBytes() >> 4) || index >= (eventStorageBytes() >> 6) ||
                *reinterpret_cast<UInt32 *>(eventRecords() + UInt64(index)*16) == 0) {
                contextError() = UInt32(-1);
                break;
            }
            contextEvents()->copyEvents(contextWaits(), eventStorage() + index);
            *reinterpret_cast<UInt32 *>(eventRecords() + UInt64(index)*16) = 0;
        }
        break;
    case 0x84:
        if (validateTokenSize(stream, 3)) {
            UInt32 requested = stream.token[2];
            if (requested > 4 || requested == 3) {
                contextError() = UInt32(-5);
            } else if (priority != requested && ((requested & ~UInt32(4)) != 0 || allowsPriority())) {
                contextEvents()->waitForEvents(contextWaits());
                priority = requested;
                if (background_pid) {
                    int background = 0;
                    if (proc_pidbackgrounded(background_pid, &background))
                        background_pid = 0;
                    else if (background)
                        requested = 2;
                }
                tiler_channel->setPriority(requested, 0, 0);
                render_channel->setPriority(requested, 0, 0);
            }
        }
        break;
    case 0x85:
        if (validateTokenSize(stream, 3)) {
            UInt32 pid = stream.token[2];
            if (background_pid)
                background_pid = 0;
            if (pid && allowsPriority()) {
                proc_t process = proc_find(pid);
                if (process) {
                    proc_rele(process);
                    background_pid = pid;
                }
            }
        }
        break;
    default:
        IOAccelGLContext2::processCommand(stream);
        break;
    }
}

void AGXG3GLContext::processAlternateCommand(IOAccelCommandStreamInfo13 &stream)
{
    if (stream.opcode == 0x80 || stream.opcode == 0x83)
        processCommand(stream);
    else
        IOAccelGLContext2::processAlternateCommand(stream);
}

UInt32 AGXG3GLContext::requestedPriority() { return priority; }

IOExternalMethod *AGXG3GLContext::getTargetAndMethodForIndex(IOService **target, UInt32 index)
{
    *target = this;
    if (index == 512)
        return agx_methods;
    return IOAccelGLContext2::getTargetAndMethodForIndex(target, index);
}

AGXG3GLMemoryInfo AGXG3GLContext::memoryInformation()
{
    return agxg3_gl_memory_information(memory_profile);
}

void AGXG3GLContext::markCommandResource(void *record)
{
    auto *data = *reinterpret_cast<UInt8 **>(static_cast<UInt8 *>(record) + 48);
    data[28] |= 1;
}

void AGXG3GLContext::retainedNativeMethod_225()
{
    panic("AGXG3GLContext: should not be called (225)");
}

void AGXG3GLContext::retainedNativeMethod_226()
{
    panic("AGXG3GLContext: should not be called (226)");
}
