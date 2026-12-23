#include "AGXG3CommandQueue.h"
#include "AGXG3Accelerator.h"
#include "AGXG3CommandBuffer.h"
#include "AGXG3FastRenderTarget.h"
#include "AGXG3RenderTargetMemory.h"
#include "AGXG3SegmentResourceList.h"
#include "AGXG3Shared.h"
#include "AGXG3TimeStampQueue.h"
#include "AGXG3WorkChannel.h"
#include "AGXG3Task.h"
#include "AGXG3GLContext.h"
#include "AGXG3Resource.h"
#include "AGXG3FirmwareImage.h"
#include <IOKit/IOKernelReporters.h>
#include <IOKit/IOLib.h>
#include <libkern/OSAtomic.h>
#include <mach/mach_time.h>

extern "C" volatile SInt64 agxg3_ioaccel_submission_id;
extern "C" UInt32 agxg3_ioaccel_gpu_submissions;

OSDefineMetaClassAndStructors(AGXG3CommandQueue,IOAccelCommandQueue2)

void AGXG3CommandQueue::configureRuntime(const AGXG3CommandQueueConfiguration *config)
{
    configuration = config;
}

bool AGXG3CommandQueue::start(IOService *provider)
{
    if (IOAccelCommandQueue2::start(provider))
        return true;
    // Native queue86 starts Submitter first, then calls virtual195. On a
    // rejected195 it returns false without releasing Submitter's two numbers.
    // Source195 unwinds its GPU/parent state; finish the preceding phase here.
    IOAccelSubmitter2::stop(provider);
    return false;
}

bool AGXG3CommandQueue::commandQueueStart()
{
    if (!configuration) {
        IOLog("AGXG3CommandQueue: runtime configuration is unavailable\n");
        releaseUnstartedClientReferences();
        return false;
    }
    if (!IOAccelCommandQueue2::commandQueueStart()) {
        releaseResources();
        return false;
    }
    auto owner = static_cast<AGXG3Accelerator *>(queueAccelerator());
    auto shared = static_cast<AGXG3Shared *>(queueShared());
    const auto &config = *configuration;
    const char *failure = "Failed to create Fast Render Target";
    for (unsigned i = 0; i < 3; ++i)
        lanes[i].maximum = config.lanes[i].maximum_channels;
    fast_target = owner->newFastRenderTarget();
    if (!fast_target)
        goto failed;
    if (!fast_target->init()) {
        fast_target->release();
        fast_target = nullptr;
        goto failed;
    }
    failure = "Failed to create Render Target Memory";
    render_target = AGXG3RenderTargetMemory::create(config.render_target_depth);
    if (!render_target)
        goto failed;
    if (!render_target->init(owner,shared)) {
        render_target->release();
        render_target = nullptr;
        goto failed;
    }
    failure = "Failed to get Command Buffer State";
    commands = new AGXG3CommandBuffer;
    if (!commands)
        goto failed;
    failure = "Failed to init Command Buffer State";
    if (!commands->init(owner,shared))
        goto failed;
    failure = "Failed to create TimeStamp Queue";
    timestamps = new AGXG3TimeStampQueue;
    if (!timestamps)
        goto failed;
    failure = "Failed to init TimeStamp Queue";
    if (!timestamps->init(owner->firmwareTimestampStorage(),config.parameters.resources.force_address_bit31))
        goto failed;
    for (unsigned i = 0; i < 3; ++i) {
        auto &lane = lanes[i];
        for (UInt32 j = 0; j < lane.maximum; ++j)
            lane.channels[j] = nullptr;
        lane.mode = config.lanes[i].selection_mode;
        lane.index = 0;
        lane.current = lane.channels[0];
        lane.count = 0;
    }
    failure = "Failed to create PM";
    parameters = AGXG3ParameterManagement::withConfiguration(owner,shared,shared->task(),queueEvents(),&config.parameters);
    if (!parameters)
        goto failed;
    saved_priority = UINT32_MAX;
    reset_pending = false;
    sequences[0] = sequences[1] = sequences[2] = 0;
    queueEvents()->initializeEvents(&recent_events);
    return true;
failed:
    IOLog("AGXG3CommandQueue: %s\n",failure);
    releaseResources();
    IOAccelCommandQueue2::commandQueueStop();
    return false;
}

void AGXG3CommandQueue::releaseResources()
{
    if (parameters) { parameters->release(); parameters = nullptr; }
    for (auto &lane : lanes) {
        for (UInt32 i = 0; i < lane.maximum; ++i) {
            if (lane.channels[i]) {
                lane.channels[i]->release();
                lane.channels[i] = nullptr;
            }
        }
    }
    if (commands) { commands->release(); commands = nullptr; }
    if (fast_target) { fast_target->release(); fast_target = nullptr; }
    if (render_target) { render_target->release(); render_target = nullptr; }
    if (timestamps) { timestamps->release(); timestamps = nullptr; }
}

void AGXG3CommandQueue::commandQueueStop()
{
    queueEvents()->waitForEvents(queueWaits());
    releaseResources();
    IOAccelCommandQueue2::commandQueueStop();
    // Original G3 FW55=875f7a4 and retained13 FW58 are both bare returns.
}

bool AGXG3CommandQueue::createNextChannel(UInt32 engine)
{
    auto owner = static_cast<AGXG3Accelerator *>(queueAccelerator());
    auto &lane = lanes[engine];
    UInt32 index = lane.count, depth = configuration->lanes[engine].depth;
    AGXG3ChannelOptions options = {nativeWord1408(),SInt32(index),depth,144,UInt32(144*depth),
        configuration->parameters.resources.force_address_bit31,UInt8(engine),timestamps->gpuAddress()};
    bool initialized = false;
    switch (engine) {
    case 0: {
        auto c = new AGXG3TAChannel;
        lane.channels[index] = c;
        if (c) initialized = c->initWorkChannel(owner,&options,configuration->ta,configuration->submission);
        break;
    }
    case 1: {
        auto c = new AGXG3RenderChannel;
        lane.channels[index] = c;
        if (c) initialized = c->initWorkChannel(owner,&options,configuration->render,configuration->submission);
        break;
    }
    case 2: {
        auto c = new AGXG3CLChannel;
        lane.channels[index] = c;
        if (c) initialized = c->initWorkChannel(owner,&options,configuration->compute,configuration->submission);
        break;
    }
    }
    auto c = lane.channels[index];
    if (!initialized) {
        IOLog("AGXG3CommandQueue: Failed to create/init channel%u\n",engine);
        if (c) c->release();
        lane.channels[index] = nullptr;
        return false;
    }
    c->setPriority(saved_priority,0,0);
    lane.index = index;
    lane.current = c;
    ++lane.count;
    return true;
}

bool AGXG3CommandQueue::chooseComputeVirtualChannel(const AGXG3ContextWaitList *waits)
{
    return chooseVirtualChannel(2,waits);
}

bool AGXG3CommandQueue::chooseVirtualChannel(UInt32 engine, const AGXG3ContextWaitList *waits)
{
    auto &lane = lanes[engine];
    UInt32 selected = lane.index;
    switch (lane.mode) {
    case 1:
        break;
    case 2:
        selected = (lane.index + 1) % lane.maximum;
        lane.index = selected;
        lane.current = lane.channels[selected];
        break;
    case 3: {
        bool found = false;
        for (UInt32 i = 0; i < lane.count && !found; ++i) {
            SInt32 logical = lane.channels[i]->channelIndex();
            if (logical != 127) {
                for (auto entry : waits->entries) {
                    if (UInt32(entry) != UINT32_MAX && UInt32(entry) == UInt32(logical)) {
                        selected = i;
                        found = true;
                        break;
                    }
                }
            }
        }
        if (!found) {
            lane.current = nullptr;
            for (selected = 0; selected < lane.count; ++selected) {
                SInt32 logical = lane.channels[selected]->channelIndex();
                if (logical == 127 || queueEvents()->channelEventsComplete(logical)) {
                    found = true;
                    break;
                }
            }
            if (!found) {
                selected = lane.count;
                if (selected >= lane.maximum)
                    selected = (lane.index + 1) % lane.maximum;
            }
        }
        lane.index = selected;
        lane.current = lane.channels[selected];
        break;
    }
    default:
        IOLog("AGXG3CommandQueue: unexpected %p channel select mode %u\n", this, lane.mode);
        selected = lane.index = 0;
        lane.current = lane.channels[0];
        break;
    }
    const auto &statistics = *configuration->channel_statistics;
    statistics.reporters[engine]->incrementValue(statistics.channel_ids[engine][selected],1);
    if (!lane.current && !createNextChannel(engine)) {
        lane.index = 0;
        lane.current = lane.channels[0];
    }
    return lane.current != nullptr;
}

void AGXG3CommandQueue::executeComputeWork(AGXG3SegmentResourceList *resources,
    const void *payload, const UInt16 *before, UInt32 beforeCount,
    const UInt16 *after, UInt32 afterCount, UInt64 startGPU, UInt64 endGPU,
    bool serializeResources, bool synchronous, const AGXG3KernelAuxiliaryView *auxiliary)
{
    auto shared = static_cast<AGXG3Shared *>(queueShared());
    auto events = queueEvents();
    auto raw = reinterpret_cast<UInt8 *>(&compute_work);
    agxg3_cl_work_initialize(&compute_work);
    auto descriptor = reinterpret_cast<IOAccelCommandDescriptor13 *>(&compute_work);
    descriptor->wordCount = sizeof(compute_work);
    descriptor->context = this;
    descriptor->task = reinterpret_cast<IOAccelTask *>(nativeObject1432());
    descriptor->submission = queueSubmission();
    agxg3_cl_work_set_completion(&compute_work,commands->currentGPUAddress(),commands->currentCPUAddress());
    *reinterpret_cast<UInt64 *>(raw+272) = startGPU;
    *reinterpret_cast<UInt64 *>(raw+280) = endGPU;
    AGXG3ContextWaitList commandWaits, backingWaits, sequenceWaits;
    events->initializeEvents(&commandWaits);
    events->initializeEvents(&backingWaits);
    events->mergeEvents(queueDependencyWaits(),&commandWaits);
    if (auxiliary) {
        if (auxiliary->declared_bytes<16 || auxiliary->available_bytes<16 ||
            auxiliary->declared_bytes>auxiliary->available_bytes) { queueStatus()=256;return; }
        auto counts=reinterpret_cast<const UInt32 *>(auxiliary->data);
        UInt64 needed=16+2*(UInt64(counts[0])+counts[2]);
        if (needed>auxiliary->declared_bytes) { queueStatus()=256;return; }
        before=reinterpret_cast<const UInt16 *>(auxiliary->data+16);beforeCount=counts[0];
        after=before+beforeCount;afterCount=counts[2];
    }
    resources->collectComputeDependencies(events,&commandWaits,&backingWaits);
    events->initializeEvents(&sequenceWaits);
    for (UInt32 i = 0; i < beforeCount; ++i)
        if (auto source = shared->kernelEventToken(before[i]))
            events->mergeEvents(source,&sequenceWaits);
    events->mergeEvents(&sequenceWaits,&commandWaits);
    if (!chooseComputeVirtualChannel(&commandWaits)) {
        queueStatus() = 8;
        return;
    }
    auto channel = lanes[2].current;
    channel->acquireLogicalChannel();
    agxg3_cl_work_load(&compute_work,payload);
    channel->buildBarrierList(0,&commandWaits,raw+88);
    channel->advanceEvent();
    channel->writeSubmissionStamp(0,raw+80);
    for (UInt32 i = 0; i < afterCount; ++i) {
        if (auto target = shared->kernelEventToken(after[i])) {
            channel->includeEvent(target);
            if (serializeResources)
                channel->includeEvent(target+1);
        }
    }
    resources->recordComputeEvents(channel,events,&backingWaits,serializeResources);
    events->mergeEvents(&backingWaits,&recent_events);
    // The normal context profile has task grouping disabled, so the donor's
    // engine2 acquisition resolves to the same per-task group0 as TA/3D.
    *reinterpret_cast<UInt32 *>(raw+344) =
        static_cast<AGXG3Task *>(descriptor->task)->acquireContext(channel->channelIndex());
    descriptor->traceIdentifier = OSAddAtomic64(1,&agxg3_ioaccel_submission_id);
    *reinterpret_cast<UInt32 *>(raw+340) = sequences[2]++;
    channel->submitCommands(descriptor);
    channel->includeEvent(queueWaits());
    events->copyEvents(queueWaits(),commands->currentEvents());
    if (synchronous)
        events->waitForEvents(queueWaits());
    ++agxg3_ioaccel_gpu_submissions;
}

void AGXG3CommandQueue::executeGraphicsWork(AGXG3SegmentResourceList *resources, UInt32 type,
    const void *payload, const AGXG3GraphicsEventTokens *tokens, UInt64 startGPU, UInt64 endGPU,
    bool trackAliases, bool serializeResources, bool synchronous,
    const AGXG3KernelAuxiliaryView *auxiliaryData)
{
    auto owner=static_cast<AGXG3Accelerator *>(queueAccelerator());
    auto shared=static_cast<AGXG3Shared *>(queueShared());
    auto events=queueEvents();
    const auto bytes=static_cast<const UInt8 *>(payload);
    const bool standalone=type==2;
    if (!standalone) {
        bool taReady=lanes[0].count || createNextChannel(0);
        bool renderReady=lanes[1].count || createNextChannel(1);
        if (!taReady || !renderReady) { queueStatus()=8; return; }
        agxg3_ta_work_initialize(&ta_work);
    }
    agxg3_render_work_initialize(&render_work);
    auto statistics=configuration->submission_statistics;
    if (statistics->lock) {
        IOLockLock(statistics->lock);
        auto lock=statistics->lock;
        ++statistics->submitted;
        if (lock) IOLockUnlock(lock);
    } else {
        ++statistics->submitted;
    }
    if (!standalone && bytes[252] && bytes[1168]!=1) { queueStatus()=12; return; }
    auto ta=reinterpret_cast<UInt8 *>(&ta_work);
    auto render=reinterpret_cast<UInt8 *>(&render_work);
    auto td=reinterpret_cast<IOAccelCommandDescriptor13 *>(&ta_work);
    auto rd=reinterpret_cast<IOAccelCommandDescriptor13 *>(&render_work);
    auto task=reinterpret_cast<IOAccelTask *>(nativeObject1432());
    rd->wordCount=sizeof(render_work);rd->task=task;rd->context=this;rd->submission=queueSubmission();
    agxg3_render_work_set_completion(&render_work,commands->currentGPUAddress(),commands->currentCPUAddress());
    *reinterpret_cast<UInt64 *>(render+936)=standalone?startGPU:0;
    *reinterpret_cast<UInt64 *>(render+944)=endGPU;
    AGXG3GraphicsEventTokens ids=tokens?*tokens:AGXG3GraphicsEventTokens{};
    auto decodeAuxiliary=[&]() {
        if (!auxiliaryData) return true;
        if (auxiliaryData->declared_bytes<16 || auxiliaryData->available_bytes<16 ||
            auxiliaryData->declared_bytes>auxiliaryData->available_bytes) return false;
        auto counts=reinterpret_cast<const UInt32 *>(auxiliaryData->data);
        UInt64 needed=16+2*(UInt64(counts[0])+counts[1]+counts[2]+counts[3]);
        if (needed>auxiliaryData->declared_bytes) return false;
        for (unsigned i=0;i<4;++i) ids.counts[i]=counts[i];
        ids.entries=reinterpret_cast<const UInt16 *>(auxiliaryData->data+16);
        return true;
    };
    auto finish=[&]() {
        if (synchronous) events->waitForEvents(queueWaits());
        ++agxg3_ioaccel_gpu_submissions;
    };
    AGXG3ContextWaitList tilerWaits,renderWaits,backingWaits;
    if (standalone) {
        if (!fast_target->load(reinterpret_cast<const AGXG3FastRenderTargetParameters *>(bytes+560))) {
            queueStatus()=264;return;
        }
        if (!decodeAuxiliary()) { queueStatus()=256;return; }
        events->initializeEvents(&renderWaits);events->initializeEvents(&backingWaits);
        events->mergeEvents(queueDependencyWaits(),&renderWaits);
        resources->collectRenderDependencies(events,&renderWaits,&backingWaits,true);
        if (ids.entries) {
            AGXG3ContextWaitList tokenWaits;events->initializeEvents(&tokenWaits);
            for (UInt32 i=0;i<ids.counts[1];++i)
                if (auto source=shared->kernelEventToken(ids.entries[i])) {
                    events->mergeEvents(source,&tokenWaits);
                    events->mergeEvents(source+1,&backingWaits);
                }
            events->mergeEvents(&tokenWaits,&renderWaits);
        }
        if (!chooseVirtualChannel(1,&renderWaits)) { queueStatus()=8;return; }
        auto channel=static_cast<AGXG3RenderChannel *>(lanes[1].current);
        channel->acquireLogicalChannel();
        agxg3_render_work_load_render(&render_work,payload);
        agxg3_render_work_bind_registers(&render_work,fast_target->registerBinding());
        timestamps->setMode(render[1146]);
        channel->buildBarrierList(0,&renderWaits,render+88);
        channel->advanceEvent();channel->writeSubmissionStamp(0,render+80);
        for (UInt32 i=0;i<ids.counts[3];++i) {
            if (auto target=shared->kernelEventToken(ids.entries[ids.counts[1]+i])) {
                channel->includeEvent(target);
                if (serializeResources) channel->includeEvent(target+1);
            }
        }
        resources->recordStandaloneRenderEvents(channel,events,&backingWaits,channel->taDependencies());
        events->mergeEvents(&backingWaits,&recent_events);
        *reinterpret_cast<UInt32 *>(render+1152)=static_cast<AGXG3Task *>(task)->acquireContext(channel->channelIndex());
        rd->traceIdentifier=OSAddAtomic64(1,&agxg3_ioaccel_submission_id);
        *reinterpret_cast<UInt32 *>(render+1148)=sequences[1]++;
        channel->submitCommands(rd);channel->includeEvent(queueWaits());
        events->copyEvents(queueWaits(),commands->currentEvents());finish();return;
    }
    td->wordCount=sizeof(ta_work);td->task=task;td->context=this;td->submission=queueSubmission();
    agxg3_ta_work_set_completion(&ta_work,commands->currentGPUAddress(),commands->currentCPUAddress());
    *reinterpret_cast<UInt64 *>(ta+416)=startGPU;*reinterpret_cast<UInt64 *>(ta+424)=0;
    render_target->reset();
    AGXG3ContextWaitList frameDependencies;
    events->initializeEvents(&frameDependencies);
    auto targetParameters=reinterpret_cast<const AGXG3RenderTargetParameters *>(bytes+1064);
    auto frame=render_target->acquireFrame(targetParameters,&frameDependencies);
    if (!frame) { queueStatus()=262;return; }
    parameters->advanceFrame();
    if (!parameters->update(UInt32(targetParameters->width*targetParameters->height+0xfffff)&0xfff00000)) {
        queueStatus()=265;return;
    }
    auto main=render_target->mainResource();
    if (!main->prepare()) { parameters->completeSubmission();queueStatus()=266;return; }
    if (!decodeAuxiliary()) {
        main->complete();parameters->completeSubmission();queueStatus()=256;return;
    }
    events->initializeEvents(&tilerWaits);events->initializeEvents(&renderWaits);
    events->mergeEvents(queueDependencyWaits(),&tilerWaits);
    events->mergeEvents(&frameDependencies,&tilerWaits);
    resources->collectTADependencies(events,&tilerWaits);
    parameters->captureFrameEvents(&tilerWaits);parameters->captureLookupEvents(&tilerWaits);
    if (trackAliases) {
        resources->collectRenderAliases(events,&tilerWaits);
        events->mergeEvents(&recent_events,&tilerWaits);events->initializeEvents(&recent_events);
    }
    if (ids.entries) {
        AGXG3ContextWaitList tokenWaits;events->initializeEvents(&tokenWaits);
        for (UInt32 i=0;i<ids.counts[0];++i)
            if (auto source=shared->kernelEventToken(ids.entries[i])) events->mergeEvents(source,&tokenWaits);
        for (UInt32 i=0;i<ids.counts[1];++i)
            if (auto source=shared->kernelEventToken(ids.entries[ids.counts[0]+i]))
                events->mergeEvents(source+1,&tokenWaits);
        events->mergeEvents(&tokenWaits,&tilerWaits);
    }
    chooseVirtualChannel(0,&tilerWaits);
    auto auxiliaryWaits=reinterpret_cast<AGXG3ContextWaitList *>(render_target->auxiliaryBuffer(lanes[0].index));
    auto auxiliary=render_target->auxiliaryResource(lanes[0].index);
    if (!auxiliaryWaits || !auxiliary->prepare()) {
        main->complete();parameters->completeSubmission();queueStatus()=266;return;
    }
    auto tiler=lanes[0].current;
    tiler->acquireLogicalChannel();
    agxg3_ta_work_load(&ta_work,payload);
    render_target->bindTAWork(&ta_work,lanes[0].index);parameters->bindTAWork(&ta_work);
    timestamps->setMode(ta[641]);
    tiler->buildBarrierList(0,&tilerWaits,ta+88);tiler->advanceEvent();tiler->writeSubmissionStamp(0,ta+80);
    for (UInt32 i=0;i<ids.counts[2];++i)
        if (auto target=shared->kernelEventToken(ids.entries[ids.counts[0]+ids.counts[1]+i]))
            tiler->includeEvent(target);
    resources->recordTAEvents(tiler);
    main->beginChannelUse(tiler,1);main->endChannelUse(tiler);
    auxiliary->beginChannelUse(tiler,1);auxiliary->endChannelUse(tiler);
    parameters->beginChannelUse(tiler,true);parameters->endChannelUse(tiler);
    parameters->releaseRetiredIndices();parameters->didSubmit();
    tiler->includeEvent(auxiliaryWaits);tiler->includeEvent(frame);
    events->mergeEvents(queueDependencyWaits(),&renderWaits);
    resources->collectRenderDependencies(events,&renderWaits,nullptr,false);
    events->mergeEvents(frame,&renderWaits);parameters->captureFrameEvents(&renderWaits);
    if (ids.entries) {
        AGXG3ContextWaitList tokenWaits;events->initializeEvents(&tokenWaits);
        for (UInt32 i=0;i<ids.counts[1];++i)
            if (auto source=shared->kernelEventToken(ids.entries[ids.counts[0]+i]))
                events->mergeEvents(source,&tokenWaits);
        events->mergeEvents(&tokenWaits,&renderWaits);
    }
    chooseVirtualChannel(1,&renderWaits);
    auto renderChannel=static_cast<AGXG3RenderChannel *>(lanes[1].current);
    renderChannel->acquireLogicalChannel();
    agxg3_render_work_load_combined(&render_work,payload);
    render_target->bindRenderWork(&render_work);parameters->bindRenderWork(&render_work);
    renderChannel->preferRenderDependency(tiler->channelIndex());
    renderChannel->buildBarrierList(0,&renderWaits,render+88);renderChannel->advanceEvent();
    renderChannel->writeSubmissionStamp(0,render+80);
    UInt32 outputOffset=ids.counts[0]+ids.counts[1]+ids.counts[2];
    for (UInt32 i=0;i<ids.counts[3];++i)
        if (auto target=shared->kernelEventToken(ids.entries[outputOffset+i])) {
            renderChannel->includeEvent(target);tiler->includeEvent(target+1);
        }
    tiler->includeEvent(renderChannel->taDependencies());
    resources->recordCombinedRenderEvents(renderChannel,tiler);
    main->beginChannelUse(renderChannel,0);main->endChannelUse(renderChannel);
    parameters->beginChannelUse(renderChannel,false);parameters->endChannelUse(renderChannel);
    renderChannel->includeEvent(frame);
    UInt32 parameterID=parameters->acquireHardwareID(renderChannel->channelIndex());
    *reinterpret_cast<UInt32 *>(ta+536)=parameterID;*reinterpret_cast<UInt32 *>(render+1056)=parameterID;
    auto gart=static_cast<AGXG3Task *>(task);
    *reinterpret_cast<UInt32 *>(ta+636)=gart->acquireContext(tiler->channelIndex());
    *reinterpret_cast<UInt32 *>(render+1152)=gart->acquireContext(renderChannel->channelIndex());
    rd->traceIdentifier=OSAddAtomic64(1,&agxg3_ioaccel_submission_id);
    td->traceIdentifier=OSAddAtomic64(1,&agxg3_ioaccel_submission_id);
    *reinterpret_cast<UInt32 *>(render+1148)=sequences[1]++;
    *reinterpret_cast<UInt32 *>(ta+632)=sequences[0]++;
    owner->fenceManager()->registerChannel(tiler->firmwareFenceState());
    owner->fenceManager()->registerChannel(renderChannel->firmwareFenceState());
    renderChannel->submitCommands(rd);
    *reinterpret_cast<UInt32 *>(ta+644)=agxg3_firmware_meta_address(renderChannel->firmwareMetadataGPU(),0,
        configuration->parameters.resources.force_address_bit31);
    *reinterpret_cast<UInt32 *>(ta+648)=renderChannel->firstRenderBarrierWrite();
    tiler->submitCommands(td);
    tiler->includeEvent(queueWaits());renderChannel->includeEvent(queueWaits());
    events->copyEvents(queueWaits(),commands->currentEvents());
    parameters->completeSubmission();main->complete();auxiliary->complete();finish();
}

void AGXG3CommandQueue::processSegmentKernelCommand(IOAccelSegmentResourceList *list,
    const IOAccelKernelCommand13 *command, const IOAccelKernelCommand13 *commandEnd)
{
    // Native199 supplies this command's end. Never borrow bytes from the next
    // command in the enclosing segment, including on direct typed200 calls.
    UInt64 begin=reinterpret_cast<UInt64>(command),end=reinterpret_cast<UInt64>(commandEnd);
    if (end<begin || end-begin<sizeof(IOAccelKernelCommand13)) { queueStatus()=256;return; }
    if (command->type==0x10001) {
        // The original A7 and native13 command both only print this message.
        IOLog("Received kAGXKernelCommandSetFence\n");return;
    }
    if (command->type!=0x10000) {
        IOAccelCommandQueue2::processSegmentKernelCommand(list,command,commandEnd);return;
    }
    UInt64 bytes=command->bytes;
    if (bytes<sizeof(AGXG3KernelWorkCommand) || bytes>end-begin) { queueStatus()=256;return; }
    const auto &header=*reinterpret_cast<const AGXG3KernelWorkCommand *>(command);
    if (header.payload_offset!=40) { queueStatus()=257;return; }
    UInt32 expected;
    switch (header.engine) {
    case 1: expected=1480;break;
    case 2: expected=664;break;
    case 3: expected=160;break;
    default: queueStatus()=260;return;
    }
    if (header.payload_bytes!=expected || header.auxiliary_offset!=expected+40) {
        queueStatus()=header.engine==3?259:258;return;
    }
    if (header.skip) return;
    if (header.flags&4) commands->finish();
    UInt64 startGPU=0,endGPU=0;
    if (header.flags&3) {
        if (!queueSubmission()) { queueStatus()=256;return; }
        auto capture=queueCapture();
        if (header.flags&1) {
            startGPU=capture->start_gpu;
            if (!startGPU && !capture->cpu_start) capture->cpu_start=mach_absolute_time();
        }
        if (header.flags&2) endGPU=capture->end_gpu;
    }
    UInt64 payloadEnd=48+UInt64(expected);
    if (bytes<payloadEnd) { queueStatus()=256;return; }
    auto raw=reinterpret_cast<const UInt8 *>(command);
    AGXG3KernelAuxiliaryView auxiliary={raw+payloadEnd,
        UInt64(header.auxiliary_units)*(header.engine==3?16:1),bytes-payloadEnd};
    auto extra=header.auxiliary_units?&auxiliary:nullptr;
    auto resources=static_cast<AGXG3SegmentResourceList *>(list);
    if (header.engine==3) {
        executeComputeWork(resources,raw+48,nullptr,0,nullptr,0,startGPU,endGPU,
            configuration->serialize_resources,configuration->synchronous_submission,extra);
    } else {
        executeGraphicsWork(resources,header.engine,raw+48,nullptr,startGPU,endGPU,
            configuration->track_aliases,configuration->serialize_resources,
            configuration->synchronous_submission,extra);
    }
}

IOAccelSegmentResourceList *AGXG3CommandQueue::newSegmentResourceList(IOAccelShared2 *shared,
    const IOAccelResourceGroupList13 *groups, IOAccelSegmentListMemory13 *memory)
{
    return AGXG3SegmentResourceList::withSharedResourceList(shared,groups,memory);
}

void AGXG3CommandQueue::willSubmit()
{
    IOAccelCommandQueue2::willSubmit();
    UInt32 old = saved_priority;
    saved_priority = queuePriority();
    if (saved_priority != old) {
        queueEvents()->waitForEvents(queueWaits());
        for (auto &lane : lanes)
            for (UInt32 i = 0; i < lane.count; ++i)
                lane.channels[i]->setPriority(saved_priority,0,0);
    }
}

bool AGXG3CommandQueue::readyForSubmit()
{
    static_cast<AGXG3Accelerator *>(queueAccelerator())->waitForClientAccess(
        nativeWord1408(),queueIdentifier(),queuePriority());
    return commands->readyForSubmit();
}

void AGXG3CommandQueue::waitForSubmit()
{
    if (saved_priority)
        commands->waitForSubmit();
}

void AGXG3CommandQueue::noteGPUReset(UInt32 guilty, UInt32 detail)
{
    reset_pending = true;
    queueStatus() = guilty ? 3 : 5;
    IOAccelCommandQueue2::noteGPUReset(guilty,detail);
}

void AGXG3CommandQueue::resetForFirmwareRestart()
{
    if (reset_pending) {
        for (auto &lane : lanes) {
            for (UInt32 i = 0; i < lane.count; ++i) {
                lane.channels[i]->resetForFirmwareRestart();
                lane.channels[i]->setPriority(saved_priority,0,0);
            }
        }
        timestamps->reset();
        parameters->resetParameterState();
        render_target->clearAuxiliaryForFirmwareRestart();
    }
    reset_pending = false;
}
