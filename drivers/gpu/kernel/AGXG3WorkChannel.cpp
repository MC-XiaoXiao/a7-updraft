/* A7 submit31 semantics on the 17H35 family slot33.
 */
#include "AGXG3WorkChannel.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3Accelerator.h"
#endif

OSDefineMetaClassAndStructors(AGXG3TAChannel, AGXG3Channel)
OSDefineMetaClassAndStructors(AGXG3RenderChannel, AGXG3Channel)

bool AGXG3TAChannel::initWorkChannel(AGXG3Accelerator *owner,
    const AGXG3ChannelOptions *options, const AGXG3TAChannelConfiguration *config,
    AGXG3ChannelSubmissionState *state)
{
    configuration = config;
    submission_state = state;
    return initChannel(owner, options);
}

#if AGX_IOGPU_FAMILY
void AGXG3TAChannel::submitHardwareWork(IOGPUCommandDescriptor *command)
{
    auto descriptor = reinterpret_cast<AGXG3WorkImage *>(&static_cast<AGXG3CommandDescriptor *>(command)->ta);
#else
void AGXG3TAChannel::submitHardwareWork(IOAccelCommandDescriptor13 *descriptor)
{
#endif
    AGXG3ContextWaitList waits;
    if (!beginHardwareWork(descriptor, submission_state, &waits))
        return;
    encodeTAWork(reinterpret_cast<AGXG3TAWork *>(descriptor), configuration, &waits,
                 submission_state->channel_contexts, &submission_state->allocation_polls);
    finishHardwareWork(descriptor, submission_state);
}

bool AGXG3RenderChannel::initWorkChannel(AGXG3Accelerator *owner,
    const AGXG3ChannelOptions *options, const AGXG3RenderChannelConfiguration *config,
    AGXG3ChannelSubmissionState *state)
{
    configuration = config;
    submission_state = state;
    bool initialized = initChannel(owner, options);
#if AGX_IOGPU_FAMILY
    preferRenderDependency(128);
#else
    preferRenderDependency(127);
#endif
    owner->eventMachine()->initializeEvents(&ta_dependencies);
    return initialized;
}

#if AGX_IOGPU_FAMILY
void AGXG3RenderChannel::submitHardwareWork(IOGPUCommandDescriptor *command)
{
    auto descriptor = reinterpret_cast<AGXG3WorkImage *>(&static_cast<AGXG3CommandDescriptor *>(command)->render);
#else
void AGXG3RenderChannel::submitHardwareWork(IOAccelCommandDescriptor13 *descriptor)
{
#endif
    AGXG3ContextWaitList waits;
    if (!beginHardwareWork(descriptor, submission_state, &waits))
        return;
    encodeRenderWork(reinterpret_cast<AGXG3RenderWork *>(descriptor), configuration, &waits,
                     submission_state->channel_contexts, &submission_state->allocation_polls);
    finishHardwareWork(descriptor, submission_state);
}
