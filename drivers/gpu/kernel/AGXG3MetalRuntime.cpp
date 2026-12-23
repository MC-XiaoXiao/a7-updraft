#include "AGXG3MetalRuntime.h"
#include "AGXG3B0Accelerator.h"

bool AGXG3MetalRuntime::init(AGXG3B0Accelerator *accelerator,
    AGXG3FirmwareSharedMemory *shared, const AGXG3GLRuntimeConfiguration *gl,
    const AGXG3MetalServiceInputs *inputs)
{
    // A7 configureDevice sets all three normal virtual-channel counts/modes
    // to1. Its private depth is36; debug overrides are separate policy.
    const UInt32 depth = 36;
    if (!storage.init(accelerator,depth,gl->parameters.resources.force_address_bit31))
        return false;
    block_timestamps.init(shared);
    compute = {gl->ta->stamp_table_a_gpu,gl->ta->stamp_table_b_gpu,
        accelerator->firmwareEngineParametersGPU(2),storage.recordPool(),storage.commandStream(),
        gl->ta->cross_context_stamps,gl->ta->controller_active,gl->ta->controller_mode};
    for (auto &lane : configuration.lanes)
        lane = {depth,1,1};
    configuration.render_target_depth = gl->render_target_depth;
    configuration.parameters = gl->parameters;
    configuration.ta = gl->ta;
    configuration.render = gl->render;
    configuration.compute = &compute;
    configuration.submission = gl->submission;
    configuration.channel_statistics = inputs->channel_statistics;
    configuration.submission_statistics = gl->statistics;
    configuration.track_aliases = inputs->track_aliases;
    configuration.serialize_resources = inputs->serialize_resources;
    configuration.synchronous_submission = gl->synchronous_submission;
    configuration.block_timestamps = &block_timestamps;
    owner = accelerator;
    owner->configureMetalFactory(&configuration);
    return true;
}

void AGXG3MetalRuntime::setSamplerState(UInt8 active, UInt8 mode, bool synchronous)
{
    compute.controller_active = active;
    compute.controller_mode = mode;
    configuration.synchronous_submission = synchronous;
}

void AGXG3MetalRuntime::free()
{
    if (owner) {
        owner->configureMetalFactory(nullptr);
        owner = nullptr;
    }
    storage.free();
}
