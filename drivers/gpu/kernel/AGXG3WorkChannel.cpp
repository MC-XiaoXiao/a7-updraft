/* A7 submit31 semantics on the 17H35 family slot33. See g3-channel-abi.json
 * and the complete donor TA/render functions pinned by the work ABI records.
 */
#include "AGXG3WorkChannel.h"
#include "AGXG3Accelerator.h"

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

void AGXG3TAChannel::submitHardwareWork(IOAccelCommandDescriptor13 *descriptor)
{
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
    preferRenderDependency(127);
    owner->eventMachine()->initializeEvents(&ta_dependencies);
    return initialized;
}

void AGXG3RenderChannel::submitHardwareWork(IOAccelCommandDescriptor13 *descriptor)
{
    AGXG3ContextWaitList waits;
    if (!beginHardwareWork(descriptor, submission_state, &waits))
        return;
    encodeRenderWork(reinterpret_cast<AGXG3RenderWork *>(descriptor), configuration, &waits,
                     submission_state->channel_contexts, &submission_state->allocation_polls);
    finishHardwareWork(descriptor, submission_state);
}
