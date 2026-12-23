/* Factory213/newContext216 follow the17H35 family ABI. See
 * abi/17H35/g3-gl-factory-abi.json for native bodies and binding provenance.
 */
#include "AGXG3B0Accelerator.h"
#include "IOAccel13EventMachine.h"
#include "AGXG3Task.h"
#include "AGXG3EventMachine.h"
#include "AGXG3Channel.h"
#include "AGXG3CommandQueue.h"
#include "AGXG3BlockFence.h"
#include "AGXG3MetalRuntime.h"

OSDefineMetaClassAndStructors(AGXG3B0Accelerator, AGXG3Accelerator)

void AGXG3B0Accelerator::prepareForFirmwareRestart(IOAccelChannel2 *invalidChannel)
{
    for (auto channel = firstChannel(); channel;) {
        auto next = channel->nextInFamily();
        if (channel != invalidChannel)
            static_cast<AGXG3Channel *>(channel)->markQueuedWorkForFirmwareRestart();
        channel = next;
    }
    retireFirmwareStamps();
}

void AGXG3B0Accelerator::retireFirmwareStamps()
{
    static_cast<AGXG3EventMachine *>(eventMachine())->retireLostFirmwareWork(
        stamp_tables.cpuAddress(0), stamp_tables.cpuAddress(1));
    signalRetiredFirmwareWork();
}

void AGXG3B0Accelerator::resetGLContextsForFirmwareRestart()
{
    for (auto context = firstGLContext(); context;) {
        auto next = context->nextInFamily();
        static_cast<AGXG3GLContext *>(context)->resetForFirmwareRestart();
        context = static_cast<IOAccelGLContext2 *>(next);
    }
}

void AGXG3B0Accelerator::resetCommandQueuesForFirmwareRestart()
{
    for (auto queue = firstCommandQueue(); queue;) {
        auto next = queue->nextInFamily();
        static_cast<AGXG3CommandQueue *>(queue)->resetForFirmwareRestart();
        queue = next;
    }
}

void AGXG3B0Accelerator::resetForFirmwareRestart()
{
    resetGLContextsForFirmwareRestart();
    resetCommandQueuesForFirmwareRestart();
    resetTaskContextsForFirmwareRestart();
    fenceManager()->resetForFirmwareRestart();
}

void AGXG3B0Accelerator::cyclePowerForFirmwareRestart()
{
    wake_backend.setPowerState(0);
    wake_backend.setPowerState(1);
}

void AGXG3B0Accelerator::signalFirmwareRestartComplete()
{
    fenceWaiterSource()->interruptOccurred(nullptr,nullptr,0);
}

static UInt64 firmwareGuardAddress(AGXG3Task *task)
{
    const UInt64 mask = (UINT64_C(1) << task->addressSpace()->pageShift()) - 1;
    return ~mask & UINT64_C(0xfffffff000);
}

bool AGXG3B0Accelerator::prepareFirmwareGuardPage()
{
    auto task = static_cast<AGXG3Task *>(globalTask());
    auto space = task->addressSpace();
    const UInt64 address = firmwareGuardAddress(task);
    if (!space->retainRange(address, UINT64_C(1) << space->pageShift()))
        return false;
    // Native prepare330 ignores the mapper's return after retaining backing.
    space->mapPage(address, task->dummyPhysicalAddress(), 0, false);
    return true;
}

void AGXG3B0Accelerator::refreshFirmwareGuardPage()
{
    auto task = static_cast<AGXG3Task *>(globalTask());
    task->addressSpace()->mapPage(firmwareGuardAddress(task), task->dummyPhysicalAddress(), 0, true);
}

void AGXG3B0Accelerator::completeFirmwareGuardPage()
{
    auto task = static_cast<AGXG3Task *>(globalTask());
    auto space = task->addressSpace();
    const UInt64 address = firmwareGuardAddress(task);
    space->unmapPage(address);
    space->releaseRange(address, UINT64_C(1) << space->pageShift());
}

bool AGXG3B0Accelerator::initStampTables(IOOptionBits cacheMode,
    const AGXG3EventMachineState *state)
{
    if (!stamp_tables.init(this, cacheMode))
        return false;
    configureEventMachine(stamp_tables.descriptor(0), state);
    eventMachine()->setStampMemory(stamp_tables.cpuAddress(0));
    return true;
}

void AGXG3B0Accelerator::freeStampTables() { stamp_tables.free(); }

void AGXG3B0Accelerator::free()
{
    freeStampTables();
    AGXG3Accelerator::free();
}

void AGXG3B0Accelerator::setSamplerState(UInt8 active, UInt8 mode, bool synchronous)
{
    // The channels borrow these records. Update the live sampling bytes under
    // the same family lock as native submissions, without resizing any ABI.
    gl_state.ta.controller_active = gl_state.render.controller_active = active;
    gl_state.ta.controller_mode = gl_state.render.controller_mode = mode;
    gl_state.runtime.synchronous_submission = synchronous;
}

void AGXG3B0Accelerator::configureGLFactory(const AGXG3GLServiceInputs *inputs)
{
    auto &state = gl_state;
    // G3 and G4P getters agree. Convert bytes with the higher13 PB policy.
    const UInt32 minimumBytes = 0x40000;
    const UInt32 capacityBytes = 0x6000000;
    const UInt32 maximumBytes = capacityBytes / 3;
    const UInt32 minimum = (UInt64(minimumBytes) + 0x1ffff) >> 17;
    const UInt32 maximum = (UInt64(maximumBytes) + 0x1ffff) >> 17;
    const UInt32 neverMemless = (UInt64(capacityBytes) + 0x1ffff) >> 17;
    const UInt32 capacity = maximum + ((neverMemless - maximum) >> 1);
    state.statistics = {inputs->statistics_lock, 0};
    state.parameter_statistics = {inputs->parameter_statistics_lock, 0, 0};
    state.submission = {0, 0, firmwareChannelContexts()};
    state.ta = {stamp_tables.gpuAddress(0), stamp_tables.gpuAddress(1), firmwareEngineParametersGPU(0),
        inputs->cross_context_stamps, inputs->controller_active, inputs->controller_mode};
    state.render = {stamp_tables.gpuAddress(0), stamp_tables.gpuAddress(1), firmwareEngineParametersGPU(1),
        inputs->cross_context_stamps, inputs->controller_active, inputs->controller_mode};
    // Both native private profiles begin with {36,36}; public DeviceInfo
    // words88/92 describe a different limit and must not supply these depths.
    state.runtime = {36, 36,
        {{36, capacity, inputs->parameter_cache_mode, inputs->force_address_bit31},
         minimum, maximum, neverMemless, true, &state.parameter_statistics},
        &state.ta, &state.render, &state.submission, &state.statistics,
        inputs->synchronous_submission};
    gl_configuration = &state.runtime;
    agxg3_gl_default_memory_profile(&memory_profile);
}

void AGXG3B0Accelerator::configureExecution(const AGXG3WakeInputs *wakeInputs,
    const AGXG3ChannelDispatchInputs *dispatchInputs, UInt32 stream, UInt32 fenceMode,
    UInt8 requestedPower, bool clientAccessEnabled)
{
    auto wake = *wakeInputs;
    wake.accelerator = this;
    wake_backend.configure(&wake);
    auto dispatch = *dispatchInputs;
    dispatch.accelerator = this;
    dispatch.wake = &wake_backend;
    channel_dispatch.configure(&dispatch, stream, fenceMode);
    configurePowerManagement(&wake_backend, requestedPower, clientAccessEnabled);
}

IOAccelGLContext2 *AGXG3B0Accelerator::newGLContext()
{
    auto *context = new AGXG3GLContext;
    context->configureProtocol(AGXG3GLContext::externalMethodTable(), &memory_profile);
    context->configureRuntime(gl_configuration);
    return context;
}

void AGXG3B0Accelerator::configureMetalFactory(const AGXG3CommandQueueConfiguration *inputs)
{
    metal_configuration = inputs;
}

bool AGXG3B0Accelerator::initMetalRuntime(AGXG3MetalRuntime *state,
    AGXG3FirmwareSharedMemory *shared, const AGXG3MetalServiceInputs *inputs)
{
    return state->init(this,shared,gl_configuration,inputs);
}

IOAccelCommandQueue2 *AGXG3B0Accelerator::newCommandQueue()
{
    auto queue = new AGXG3CommandQueue;
    if (queue)
        queue->configureRuntime(metal_configuration);
    return queue;
}

AGXG3BlockTimestampPool *AGXG3B0Accelerator::blockTimestampPool() const
{
    return metal_configuration ? metal_configuration->block_timestamps : nullptr;
}

IOAccelBlockFence *AGXG3B0Accelerator::newBlockFence()
{
    if (!blockTimestampPool()) return nullptr;
    return new AGXG3BlockFence;
}

void AGXG3B0Accelerator::pruneForFirmwareRestart(IOAccelChannel2 *guilty,
    IOAccelChannel2 *invalid, bool allowGuilty)
{
    UInt32 reason = static_cast<AGXG3EventMachine *>(eventMachine())->hardwareRecoveryReason();
    for (auto channel = firstChannel(); channel;) {
        auto next = channel->nextInFamily();
        if (channel != invalid)
            static_cast<AGXG3Channel *>(channel)->pruneForFirmwareRestart(allowGuilty && channel == guilty, reason);
        channel = next;
    }
}
