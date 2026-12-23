/* G3 HAL profile and context policy reconstructed from 133.6/158.9.8.
 * Event tracking uses retained iOS 13 IOAccelEventMachine virtual methods.
 */
#include "AGXG3ContextManager.h"
#include <IOKit/IOLib.h>

void AGXG3ContextTask::init(AGXG3AddressSpace *addressSpace)
{
    space = addressSpace;
    for (unsigned i = 0; i < 4; ++i)
        ids[i] = -1;
}

bool AGXG3ContextManager::init(AGXG3ContextTask *device, OSObject *events,
                              AGXG3FirmwareRuntime *runtime, const AGXG3FirmwareKick *kick,
                              uint32_t intervalSeconds)
{
    event_machine = events;
    firmware = runtime;
    firmware_kick = kick;
    interval_seconds = intervalSeconds;
    is_running = false;
    channel_count = agxg3_native_event_count(events);
    channel_contexts = static_cast<int32_t *>(IOMalloc(channel_count * sizeof(int32_t)));
    if (!channel_contexts)
        return false;
    for (uint32_t i = 0; i < channel_count; ++i)
        channel_contexts[i] = -1;
    for (unsigned i = 0; i < 8; ++i) {
        owners[i] = nullptr;
        ages[i] = 0;
        groups[i] = 4;
        agxg3_native_event_init(events, &waits[i]);
    }
    for (unsigned i = 0; i < 7; ++i)
        free_ids[i] = 7 - i;
    free_top = 6;
    generation = 0;
    owners[0] = device;
    groups[0] = 3;
    device->ids[3] = 0;
    return true;
}

void AGXG3ContextManager::setRunning(bool running) { is_running = running; }

bool AGXG3ContextManager::publishTask(AGXG3ContextTask *task)
{
    return firmware->publishTask(owners[0], task);
}

int32_t AGXG3ContextManager::acquire(AGXG3ContextTask *task, uint32_t channel)
{
    int32_t id = task->ids[0];
    bool new_binding = id == -1;
    if (new_binding) {
        if (free_top >= 0) {
            id = free_ids[free_top--];
        } else {
            for (unsigned attempt = 1; ; ++attempt) {
                id = -1;
                uint32_t oldest = generation;
                for (unsigned i = 1; i < 8; ++i) {
                    if (agxg3_native_event_retire(event_machine, &waits[i]) &&
                        static_cast<int32_t>(oldest - ages[i]) >= 0) {
                        id = i;
                        oldest = ages[i];
                    }
                }
                if (id != -1)
                    break;
                IOSleep(100);
                if (attempt >= 500)
                    return -1;
            }
            owners[id]->ids[0] = -1;
        }
        if (id == -1)
            return -1;
        task->ids[0] = id;
        owners[id] = task;
        groups[id] = 0;
    }
    agxg3_native_event_include(event_machine, channel, &waits[id]);
    ages[id] = ++generation;
    channel_contexts[channel] = id;
    if (new_binding) {
        /* Original acquisition ignores the registration return value. */
        firmware->registerContext(id, task->space, firmware_kick, interval_seconds, is_running);
    }
    return id;
}

void AGXG3ContextManager::releaseTask(AGXG3ContextTask *task)
{
    for (unsigned group = 0; group < 4; ++group) {
        int32_t id = task->ids[group];
        if (id == -1)
            continue;
        owners[id] = nullptr;
        groups[id] = 4;
        task->ids[group] = -1;
        for (uint32_t channel = 0; channel < agxg3_native_event_count(event_machine); ++channel)
            if (channel_contexts[channel] == id)
                channel_contexts[channel] = -1;
        free_ids[++free_top] = id;
        firmware->registerContext(id, nullptr, firmware_kick, interval_seconds, is_running);
    }
}

void AGXG3ContextManager::resetTaskForFirmwareRestart(AGXG3ContextTask *task)
{
    for (unsigned group = 0; group < 4; ++group) {
        int32_t id = task->ids[group];
        if (id > 0) {
            owners[id] = nullptr;
            task->ids[group] = -1;
            free_ids[++free_top] = id;
        }
    }
}

int32_t AGXG3ContextManager::contextForChannel(uint32_t channel) const
{
    return channel_contexts[channel];
}

void AGXG3ContextManager::free()
{
    IOFree(channel_contexts, channel_count * sizeof(int32_t));
}
