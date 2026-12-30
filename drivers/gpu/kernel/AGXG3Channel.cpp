/* AppleEmbeddedGPUDrivers133.6 G3 channel data/lifetime.
 */
#include "AGXG3Channel.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#include "AGXG3FirmwareImage.h"
#include <IOKit/IOLib.h>
#include <kern/energy_perf.h>
OSDefineMetaClassAndAbstractStructors(AGXG3Channel, IOGPUChannel)
#else
#include "AGXG3Service.h"
#include "AGXG3FirmwareImage.h"
#include "AGXG3Task.h"
#include "AGXG3EventMachine.h"
#include "IOAccel13GLContext.h"
#include <IOKit/IOLib.h>
#include <kern/debug.h>
#include <kern/energy_perf.h>
#if __has_include("IOAccelFIFOLayout.h")
#include "IOAccelFIFOLayout.h"
#else
#define AGX_FIFO_RETAINS_SUBMISSION 1
#endif

#if !AGX_FIFO_RETAINS_SUBMISSION
extern "C" void agx_family_record_submission_error(void *, IOAccelSubmitter2 *, OSObject *, UInt32);

static void recordSubmissionError(IOGraphicsAccelerator2 *owner, IOAccelFIFOEntry13 *entry, UInt32 error)
{
    auto parentEnd = reinterpret_cast<UInt8 *>(static_cast<IOAcceleratorES *>(owner) + 1);
    auto manager = *reinterpret_cast<void **>(parentEnd + AGX_SUBMISSION_MANAGER_AFTER_PARENT);
    agx_family_record_submission_error(manager, entry->context, entry->submission, error);
}
#endif

OSDefineMetaClassAndAbstractStructors(AGXG3Channel, IOAccelFIFOChannel2)

void AGXG3Channel::markQueuedWorkForFirmwareRestart()
{
    if (!firstPendingEvents())
        return;
    auto entry = currentFIFOEntry();
    do {
        if (entry->context)
            entry->context->noteGPUReset(0, 0);
        if (entry->submission) {
#if AGX_FIFO_RETAINS_SUBMISSION
            *reinterpret_cast<UInt32 *>(reinterpret_cast<UInt8 *>(entry->submission) + 192) = 5;
#else
            recordSubmissionError(owner, entry, 5);
#endif
        }
        entry = nextFIFOEntry(entry);
    } while (entry != endFIFOEntry());
}

void AGXG3Channel::resetForFirmwareRestart()
{
    initializeFirmwareData();
    resetFIFOForFirmwareRestart();
    fence_state.pending = nullptr;
    fence_state.tail = &fence_state.pending;
    fence_state.has_been_posted = false;
}

void AGXG3Channel::acquireLogicalChannel()
{
    auto events = static_cast<AGXG3EventMachine *>(owner->eventMachine());
    SInt32 index;
    do {
        index = events->acquireLogicalChannel(this);
    } while (index == 127);
    setChannelIndex(index);
}

#endif

void AGXG3Channel::setPriority(UInt32 priority, UInt64, UInt64)
{
    auto metadata = static_cast<UInt32 *>(metadata_cpu);
    UInt32 previous = metadata[3];
    static const UInt32 queues[5] = {0, 2, 3, 0, 1};
    static const UInt32 quanta[5] = {0xffffff00, 0xff000000, 0, 0xffffff00, 0xffff0000};
    if (priority < 5 && ((0x17U >> priority) & 1)) {
        metadata[3] = queues[priority];
        metadata[4] = quanta[priority];
    } else {
        IOLog("AGXk: %s:%d:%s: *** Invalid priority %d used for Channel 0x%p\n",
              "agxk_fwc_meta.cpp", 888, "setChannelPriority", priority, metadata);
        IOLog("%s: Invalid priority %d used for Channel 0x%p\n",
              "setChannelPriority", priority, metadata);
        metadata[3] = 1;
        metadata[4] = 0xffff0000;
    }
    if (previous != metadata[3])
        metadata[6] = 0xffffffff;
    __asm__ volatile("dmb ish" ::: "memory");
}

#if !AGX_IOGPU_FAMILY
void AGXG3Channel::reportMemory(void *, UInt32)
{
    // The original13 TA/3D slot47 bodies are bare returns.
}

#endif

bool AGXG3Channel::initChannel(AGXG3Accelerator *accelerator, const AGXG3ChannelOptions *options)
{
    owner = accelerator;
#if AGX_IOGPU_FAMILY
    if (!IOGPUChannel::initChannel(owner, 128)) return false;
    lane = options->firmware_lane;
#else
    if (!IOAccelFIFOChannel2::initFIFO(owner, 127, options->depth,
                                      options->entry_bytes, options->total_bytes))
        return false;
    fence_state.init(this, options->firmware_lane);
#endif
    process_id = options->process_id;
    type = options->type;
    auxiliary_gpu = options->auxiliary_gpu;
    ring_count = 9*options->depth;
    force_address_bit31 = options->force_address_bit31;
    metadata_cpu = owner->firmwareChannelStateStorage()->take(&metadata_id, &metadata_gpu);
    if (!metadata_cpu)
        return false;
    indices = static_cast<AGXG3FirmwareChannelIndices *>(
        owner->firmwareChannelRingStorage()->take(&ring_id, &indices_gpu));
    if (!indices) {
        owner->firmwareChannelStateStorage()->put(metadata_id);
        metadata_cpu = nullptr;
        metadata_gpu = 0;
        metadata_id = 0xffffffff;
        return false;
    }
    initializeFirmwareData();
    ring.init(indices, reinterpret_cast<UInt32 *>(indices+1), force_address_bit31);
    return true;
}

void AGXG3Channel::initializeFirmwareData()
{
    bzero(metadata_cpu, 100);
    auto metadata = static_cast<UInt32 *>(metadata_cpu);
    metadata[1] = agxg3_firmware_meta_address(indices_gpu+96, 0, force_address_bit31);
    metadata[0] = agxg3_firmware_meta_address(indices_gpu, 0, force_address_bit31);
    metadata[2] = agxg3_firmware_meta_address(auxiliary_gpu, 0, force_address_bit31);
    metadata[5] = process_id;
    metadata[6] = 0xffffffff;
    auto words = reinterpret_cast<UInt32 *>(indices);
    words[20] = ring_count;
    words[0] = 0;
    words[16] = 0;
    words[8] = 0;
    words[12] = 0;
    words[4] = 0;
    first_submit = false;
}

UInt32 AGXG3Channel::encodeTAWork(const AGXG3TAWork *work,
    const AGXG3TAChannelConfiguration *configuration, const AGXG3ContextWaitList *waits,
    const UInt32 *channelContexts, UInt64 *polls)
{
    auto words = reinterpret_cast<const UInt32 *>(work);
    if (!words[12])
        return indices->write;
    reinterpret_cast<AGXG3Task *>(work->words[1])->publishPageTables();
    AGXG3TAFirmwareState state = {configuration->stamp_table_a_gpu,
        configuration->stamp_table_b_gpu, UInt32(channelIndex()), UInt32(type),
        first_submit, force_address_bit31, configuration->cross_context_stamps};
    for (UInt32 i = 0; i < words[22]; ++i) {
        UInt64 gpu;
        auto record = owner->firmwareWorkPool(AGXG3Accelerator::BarrierWork)->take(waits, &gpu, polls);
        agxg3_ta_firmware_barrier(record, work, &state, channelContexts, i);
        ring.append(gpu);
    }
    UInt8 mode = reinterpret_cast<const UInt8 *>(work)[596];
    void *auxiliary = nullptr;
    UInt64 auxiliaryGPU;
    if (mode == 1 || mode == 2)
        auxiliary = owner->firmwareWorkPool(mode == 1 ? AGXG3Accelerator::Auxiliary6Work
                                                       : AGXG3Accelerator::Auxiliary5Work)
                        ->take(waits, &auxiliaryGPU, polls);
    UInt64 mainGPU;
    auto main = owner->firmwareWorkPool(AGXG3Accelerator::TAWork)->take(waits, &mainGPU, polls);
    UInt32 auxiliaryBytes;
    agxg3_ta_firmware_build(main, auxiliary, &auxiliaryBytes, work, &state);
    first_submit = state.first_submit;
    auto stream = owner->firmwareCommandStream();
    stream->begin(waits, words[16]);
    AGXG3TAStreamState streamState = {configuration->parameters_gpu, metadata_gpu,
        stream->activeGPUAddress(), configuration->controller_active, configuration->controller_mode};
    auto writer = stream->writer();
    agxg3_ta_firmware_emit(&writer, main, mainGPU, work, &state, &streamState);
    stream->commit(&writer);
    auto record = static_cast<UInt32 *>(main);
    record[279] = stream->finish(&record[280]);
    if (auxiliary)
        ring.append(auxiliaryGPU);
    ring.append(mainGPU);
    return indices->write;
}

UInt32 AGXG3Channel::encodeRenderWork(AGXG3RenderWork *work,
    const AGXG3RenderChannelConfiguration *configuration, const AGXG3ContextWaitList *waits,
    const UInt32 *channelContexts, UInt64 *polls)
{
    auto words = reinterpret_cast<const UInt32 *>(work);
    if (!words[12])
        return indices->write;
    reinterpret_cast<AGXG3Task *>(work->words[1])->publishPageTables();
    AGXG3RenderFirmwareState state = {configuration->stamp_table_a_gpu,
        configuration->stamp_table_b_gpu, UInt32(channelIndex()), UInt32(type),
        preferred_dependency_channel, first_barrier_write, 0, 0, 0,
        first_submit, force_address_bit31, configuration->cross_context_stamps};
    agxg3_render_firmware_prepare_dependencies(work, &state, indices->write);
    bool standalone = reinterpret_cast<const UInt8 *>(work)[840] != 0;
    for (UInt32 i = 0; i < words[22]; ++i) {
        UInt64 gpu;
        auto record = owner->firmwareWorkPool(AGXG3Accelerator::BarrierWork)->take(waits, &gpu, polls);
        if (agxg3_render_firmware_dependency(record, work, &state, channelContexts, i)) {
            ring.append(gpu);
            if (!standalone && !i)
                state.first_barrier_write = indices->write;
        }
    }
    first_barrier_write = state.first_barrier_write;
    UInt64 mainGPU;
    auto main = owner->renderFirmwareWorkPool(standalone ? AGXG3Accelerator::StandaloneRenderWork
                                                        : AGXG3Accelerator::RenderWork)->take(waits, &mainGPU, polls);
    agxg3_render_firmware_build(main, work, &state);
    first_submit = state.first_submit;
    auto stream = owner->renderFirmwareCommandStream();
    stream->begin(waits, words[16]);
    AGXG3RenderStreamState streamState = {configuration->parameters_gpu, metadata_gpu,
        stream->activeGPUAddress(), UInt8(force_address_bit31),
        configuration->controller_active, configuration->controller_mode};
    auto writer = stream->writer();
    if (standalone)
        agxg3_render_firmware_standalone_emit(&writer, main, mainGPU, work, &streamState);
    else
        agxg3_render_firmware_emit(&writer, main, mainGPU, work, &streamState);
    stream->commit(&writer);
    auto record = static_cast<UInt32 *>(main);
    UInt32 addressWord = standalone ? 294 : 3;
    record[addressWord] = stream->finish(&record[addressWord+1]);
    ring.append(mainGPU);
    return indices->write;
}

#if AGX_IOGPU_FAMILY
void AGXG3Channel::resetForFirmwareRestart()
{
    initializeFirmwareData();
    posted = false;
}

bool AGXG3Channel::beginHardwareWork(AGXG3WorkImage *image, AGXG3ChannelSubmissionState *state,
    AGXG3ContextWaitList *waits)
{
    // Scheduling may already have advanced this channel. Pin the pool slot
    // to the stamp saved in this work image, not the latest queue stamp.
    state->allocation_polls = 0;
    owner->eventMachine()->initializeEvents(waits);
    auto stamp = reinterpret_cast<const UInt32 *>(image + 1);
    waits->entries[0] = 1 | (UInt64(stamp[0] | stamp[1]) << 32);
    return image->wordCount != 0;
}

void AGXG3Channel::finishHardwareWork(AGXG3WorkImage *image, AGXG3ChannelSubmissionState *state)
{
    accountFirmwareUsage();
    state->last_trace_identifier = image->traceIdentifier;
}

void AGXG3Channel::publishWrite(UInt32 write)
{
    AGXG3FirmwareChannelSubmission submission = {
        metadata_gpu, write, lane, !posted, force_address_bit31
    };
    owner->firmware.submitWorkChannel(&owner->kick, &submission, owner->eventWaitSeconds());
    posted = true;
}
#else
OSObject *AGXG3Channel::fenceOperation(void *surface, UInt32 operation)
{
    OSObject *result;
    if (owner->fenceMode() > 1)
        result = IOAccelFIFOChannel2::fenceOperation(surface, operation);
    else
        result = owner->fenceManager()->addSurface(&fence_state, static_cast<IOSurface *>(surface), operation);
    first_submit = true;
    return result;
}

IOReturn AGXG3Channel::submitEncodedWork(UInt8 suppress)
{
    return owner->submitFirmwareChannel(&fence_state, indices->write, suppress);
}

bool AGXG3Channel::beginHardwareWork(IOAccelCommandDescriptor13 *work,
    AGXG3ChannelSubmissionState *state, AGXG3ContextWaitList *waits)
{
    auto events = static_cast<AGXG3EventMachine *>(owner->eventMachine());
    events->markChannelSubmission(channelIndex());
    if (!work->wordCount) {
        submitEncodedWork(1);
        return false;
    }
    state->allocation_polls = 0;
    events->initializeEvents(waits);
    includeEvent(waits);
    return true;
}

void AGXG3Channel::finishHardwareWork(IOAccelCommandDescriptor13 *work,
    AGXG3ChannelSubmissionState *state)
{
    accountFirmwareUsage();
    state->last_trace_identifier = work->traceIdentifier;
    submitEncodedWork(0);
}

AGXG3FirmwareChannelSubmission AGXG3Channel::firmwareSubmission(UInt32 write) const
{
    return {metadata_gpu, write, fence_state.lane, !fence_state.has_been_posted, force_address_bit31};
}

#endif

void AGXG3Channel::free()
{
    // Original A7 free drains before returning firmware elements. The retained
    // FIFO free drains again while releasing the host queue, as in the donor.
#if AGX_IOGPU_FAMILY
    if (indices) while (indices->read != indices->write) {}
    accountFirmwareUsage();
#else
    drain();
    completeFirmware();
#endif
    if (metadata_id != 0xffffffff) {
        owner->firmwareChannelStateStorage()->put(metadata_id);
        metadata_cpu = nullptr;
        metadata_gpu = 0;
        metadata_id = 0xffffffff;
    }
    if (ring_id != 0xffffffff) {
        owner->firmwareChannelRingStorage()->put(ring_id);
        indices = nullptr;
        indices_gpu = 0;
        ring_id = 0xffffffff;
    }
#if AGX_IOGPU_FAMILY
    IOGPUChannel::free();
#else
    IOAccelFIFOChannel2::free();
#endif
}

#if !AGX_IOGPU_FAMILY
void AGXG3Channel::completeFirmware()
{
    if (indices)
        while (indices->read != indices->write) {}
    accountFirmwareUsage();
}

#endif

void AGXG3Channel::accountFirmwareUsage()
{
    if (metadata_cpu) {
        UInt32 current = static_cast<UInt32 *>(metadata_cpu)[24];
        UInt32 delta = current+(current < usage_counter ? ~usage_counter : -usage_counter);
        if (delta) {
            gpu_accumulate_time(GPU_SCOPE_CURRENT_THREAD, 0, 0, UInt32(1000000*delta), 0);
            usage_counter = current;
        }
    }
}

#if !AGX_IOGPU_FAMILY
void AGXG3Channel::restart()
{
    // The native FIFO walk retires completed entries and positions its cursor
    // at the oldest pending entry, including when a full ring has equal cursors.
    const UInt64 *trace = allFinished() ? nullptr : &currentFIFOEntry()->traceIdentifier;
    static_cast<AGXAcceleratorG3_B0 *>(owner)->restartForHardwareError(this, trace);
}

void AGXG3Channel::resetHardwareAndReplay()
{
    panic("AGXG3Channel::resetHardwareAndReplay not implemented");
}

const char *AGXG3Channel::hardwareDiagnosis(UInt32 *)
{
    panic("AGXG3Channel::hardwareDiagnosis not implemented");
}

void AGXG3Channel::markFirmwareSubmissionError(UInt32 stamp, UInt32 error)
{
    if (!firstPendingEvents()) return;
    auto entry = currentFIFOEntry();
    do {
        if (entry->stamp == stamp && entry->submission) {
#if AGX_FIFO_RETAINS_SUBMISSION
            auto status = reinterpret_cast<UInt32 *>(reinterpret_cast<UInt8 *>(entry->submission)+192);
            if (!*status) { *status = error; break; }
#else
            recordSubmissionError(owner, entry, error);
            break;
#endif
        }
        entry = nextFIFOEntry(entry);
    } while (entry != endFIFOEntry());
}

void AGXG3Channel::pruneForFirmwareRestart(bool guilty, UInt32 reason)
{
    if (!firstPendingEvents()) return;
    auto first = currentFIFOEntry();
    auto entry = first;
    do {
        if (entry->context) entry->context->noteGPUReset(guilty, 0);
        if (entry->submission) {
#if AGX_FIFO_RETAINS_SUBMISSION
            // The A7 guilty path (8747e9c..8747ec0) updates the first pending submission.
            auto submission = guilty ? first->submission : entry->submission;
            auto status = reinterpret_cast<UInt32 *>(reinterpret_cast<UInt8 *>(submission)+192);
            if (guilty) *status = UInt32(reason-2) < 3 ? 2 : 3;
            else if (!*status) *status = 5;
#else
            recordSubmissionError(owner, entry, guilty ? (UInt32(reason-2) < 3 ? 2 : 3) : 5);
#endif
        }
        entry = nextFIFOEntry(entry);
    } while (entry != endFIFOEntry());
}
#endif
