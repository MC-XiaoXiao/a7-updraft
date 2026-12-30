#include "AGXG3CLChannel.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3Accelerator.h"
#include "AGXG3Task.h"
#endif
#include <IOKit/IOLib.h>
#include <pexpert/pexpert.h>

OSDefineMetaClassAndStructors(AGXG3CLChannel,AGXG3Channel)

bool AGXG3CLChannel::initWorkChannel(AGXG3Accelerator *owner, const AGXG3ChannelOptions *options,
    const AGXG3CLChannelConfiguration *config, AGXG3ChannelSubmissionState *state)
{
    configuration = config;
    submission_state = state;
    return initChannel(owner, options);
}

#if AGX_IOGPU_FAMILY
void AGXG3CLChannel::submitHardwareWork(IOGPUCommandDescriptor *command)
{
    auto descriptor = reinterpret_cast<AGXG3WorkImage *>(&static_cast<AGXG3CommandDescriptor *>(command)->compute);
#else
void AGXG3CLChannel::submitHardwareWork(IOAccelCommandDescriptor13 *descriptor)
{
#endif
    AGXG3ContextWaitList waits;
    if (!beginHardwareWork(descriptor, submission_state, &waits))
        return;
    auto work = reinterpret_cast<const AGXG3CLWork *>(descriptor);
    auto owner = accelerator();
    static_cast<AGXG3Task *>(descriptor->task)->publishPageTables();
    const auto &config = *configuration;
    AGXG3CLFirmwareState state = {config.stamp_table_a_gpu, config.stamp_table_b_gpu,
        UInt32(channelIndex()), UInt32(channelType()), firstSubmission(),
        forceAddressBit31(), config.cross_context_stamps};
    const auto words = reinterpret_cast<const UInt32 *>(work);
    for (UInt32 i = 0; i < words[22]; ++i) {
        UInt64 gpu;
        auto record = owner->firmwareWorkPool(AGXG3Accelerator::BarrierWork)->take(
            &waits, &gpu, &submission_state->allocation_polls);
        agxg3_cl_firmware_barrier(record, work, &state, submission_state->channel_contexts, i);
        appendFirmwareRecord(gpu);
    }
    UInt64 gpu;
    auto record = config.records->take(&waits, &gpu, &submission_state->allocation_polls);
    agxg3_cl_firmware_build(record, work, &state);
    firstSubmission() = state.first_submit;
    config.commands->begin(&waits, words[16]);
    AGXG3CLStreamState stream = {config.parameters_gpu, firmwareMetadataGPU(),
        config.commands->activeGPUAddress(), config.controller_active, config.controller_mode};
    auto writer = config.commands->writer();
    agxg3_cl_firmware_emit(&writer, record, gpu, work, &state, &stream);
    config.commands->commit(&writer);
    auto output = static_cast<UInt32 *>(record);
    output[122] = config.commands->finish(&output[123]);
    UInt32 logStream = 0;
    if (PE_parse_boot_argn("a7.gpu-cl-log", &logStream, sizeof(logStream)) && logStream == 1) {
        const auto command = config.commands->writer();
        const UInt32 bytes = UInt32(command.next - command.base) * sizeof(UInt32);
        constexpr UInt32 wordsPerLine = 8;
        const UInt32 *word = command.base;
        while (word < command.next) {
            const UInt32 offset = UInt32(word - command.base) * sizeof(UInt32);
            char line[wordsPerLine * 9 + 1];
            size_t used = 0;
            for (UInt32 i = 0; i < wordsPerLine && word < command.next; ++i, ++word)
                used += snprintf(line + used, sizeof(line) - used, " %08x", *word);
            IOLog("AGXG3: CL stream channel=%d trace=%llu bytes=%u offset=%u%s\n",
                channelIndex(), descriptor->traceIdentifier, bytes, offset, line);
        }
    }
    appendFirmwareRecord(gpu);
    finishHardwareWork(descriptor, submission_state);
}
