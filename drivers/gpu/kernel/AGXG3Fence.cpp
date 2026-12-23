/* AppleEmbeddedGPUDrivers133.6/158.9.8 binary-derived fence behavior.
 * A7 batch/queue semantics; IOKit, IOSurface and events use17H35.
 * Native provenance and private field layout: abi/17H35/g3-fence-abi.json.
 */
#include "AGXG3Fence.h"
#include <IOKit/IOLib.h>
#include <kern/debug.h>

OSDefineMetaClassAndStructors(AGXG3FenceData, OSObject)

void AGXG3FenceChannel::init(IOAccelChannel2 *fifo, UInt32 index)
{
    channel = fifo;
    lane = index;
    pending = nullptr;
    tail = &pending;
    has_been_posted = false;
}

void AGXG3FenceData::reset()
{
    submissions = channel_count = registrations = pending_callbacks = 0;
    ++generation;
    channels[0] = channels[1] = nullptr;
    for (auto &lane : lanes) {
        lane.channel = nullptr;
        lane.write = 0xffffffff;
    }
    for (auto &surface : surfaces) {
        surface.surface = nullptr;
        surface.operation = 15;
    }
    surface_count = surface_requests = 0;
}

AGXG3FenceData *AGXG3FenceData::create(AGXG3FenceEnvironment *environment)
{
    auto data = new AGXG3FenceData;
    if (!data)
        return nullptr;
    if (!data->OSObject::init()) {
        delete data;
        return nullptr;
    }
    data->lock = IOLockAlloc();
    if (!data->lock) {
        delete data;
        return nullptr;
    }
    data->environment = environment;
    environment->events->initializeEvents(&data->events);
    data->generation = 0;
    data->reset();
    return data;
}

void AGXG3FenceData::free()
{
    environment->events->waitForEvents(&events);
    if (pending_callbacks)
        panic("AGXG3FenceData::free: fNumPendingFences == 0");
    if (lock) {
        IOLockFree(lock);
        lock = nullptr;
    }
    OSObject::free();
}

void AGXG3FenceData::saveSurface(IOSurface *surface, UInt32 operation, AGXG3FenceChannel *channel)
{
    if (surface_requests >= 10) {
        IOLog("AGXk: saveIOSurfaceInfo: fNumIOSurfaces < AGXK_IOFENCE_DEBUG_MAX_SURFACE_COUNT\n");
        panic("AGXk: saveIOSurfaceInfo: fNumIOSurfaces < AGXK_IOFENCE_DEBUG_MAX_SURFACE_COUNT");
    }
    for (UInt32 i = 0; i < surface_count; ++i)
        if (surfaces[i].surface == surface && surfaces[i].channel == channel && surfaces[i].operation == operation)
            return;
    if (surface_count <= 9) {
        surfaces[surface_count].surface = surface;
        surfaces[surface_count].channel = channel;
        surfaces[surface_count].operation = operation;
        ++surface_count;
    }
    if (surface_requests >= 11)
        IOLog("AGXk: saveIOSurfaceInfo: Unable to save surface info for IOFence (count %u)\n", surface_requests);
    ++surface_requests;
}

UInt32 AGXG3FenceData::addSurface(OSObject **result, AGXG3FenceChannel *channel, IOSurface *surface, UInt32 operation)
{
    IOLockLock(lock);
    UInt32 immediate = surface->createWriteFence(result, operation, environment->stream,
        surfaceCallback, this, generation, 4);
    if (!(immediate & 1)) {
        saveSurface(surface, operation, channel);
        UInt32 i = 0;
        while (i < channel_count && channels[i] != channel)
            ++i;
        if (i == channel_count)
            channels[channel_count++] = channel;
        ++registrations;
        ++pending_callbacks;
    }
    IOLockUnlock(lock);
    return immediate ^ 1u;
}

bool AGXG3FenceData::retire(AGXG3FenceChannel *channel, UInt32 *write)
{
    auto &entry = lanes[channel->lane];
    bool first = channel->pending == this;
    if (first)
        *write = entry.write;
    else {
        auto previousBatch = **reinterpret_cast<AGXG3FenceData ***>(reinterpret_cast<UInt8 *>(entry.previous)+8);
        previousBatch->lanes[channel->lane].write = entry.write;
        *write = 0xffffffff;
    }
    if (entry.next && entry.next->lanes[channel->lane].previous != &entry.next)
        panic("Bad tailq next->prev != elm");
    if (*entry.previous != this)
        panic("Bad tailq prev->next != elm");
    if (entry.next)
        entry.next->lanes[channel->lane].previous = entry.previous;
    else
        channel->tail = entry.previous;
    *entry.previous = entry.next;
    return first;
}

void AGXG3FenceData::unblock(AGXG3FenceChannel *channel)
{
    UInt32 write;
    if (retire(channel, &write))
        environment->dispatch(environment->dispatch_context, channel, write);
}

void AGXG3FenceData::notify(UInt64 token)
{
    IOLockLock(lock);
    if (generation == token) {
        --pending_callbacks;
        if (!pending_callbacks && submissions) {
            if (lanes[2].channel)
                unblock(lanes[2].channel);
            else {
                if (lanes[1].channel)
                    unblock(lanes[1].channel);
                if (lanes[0].channel)
                    unblock(lanes[0].channel);
            }
        }
    }
    IOLockUnlock(lock);
}

IOReturn AGXG3FenceData::callbackAction(OSObject *, void *data, void *, void *generation, void *)
{
    static_cast<AGXG3FenceData *>(data)->notify(reinterpret_cast<UInt64>(generation));
    return 0;
}

void AGXG3FenceData::surfaceCallback(void *data, UInt64 generation, void *surface)
{
    auto batch = static_cast<AGXG3FenceData *>(data);
    batch->environment->gate->runAction(callbackAction, batch, surface, reinterpret_cast<void *>(generation));
}

void AGXG3FenceManager::init(AGXG3FenceEnvironment *inputs)
{
    environment = inputs;
    head = current = nullptr;
    tail = &head;
    count = 0;
}

void AGXG3FenceManager::append(AGXG3FenceData *data)
{
    data->next = nullptr;
    data->previous = tail;
    *tail = data;
    tail = &data->next;
}

void AGXG3FenceManager::remove(AGXG3FenceData *data)
{
    if (data->next && data->next->previous != &data->next)
        panic("Bad tailq next->prev != elm");
    if (*data->previous != data)
        panic("Bad tailq prev->next != elm");
    if (data->next)
        data->next->previous = data->previous;
    else
        tail = data->previous;
    *data->previous = data->next;
}

AGXG3FenceData *AGXG3FenceManager::acquire()
{
    if (current)
        return current;
    for (auto data = head; data; data = data->next)
        if (environment->events->retireEvents(&data->events)) {
            data->reset();
            return data;
        }
    if (count <= 127) {
        auto data = AGXG3FenceData::create(environment);
        if (data) {
            append(data);
            ++count;
            return data;
        }
    }
    environment->events->waitForEvents(&head->events);
    head->reset();
    return head;
}

OSObject *AGXG3FenceManager::addSurface(AGXG3FenceChannel *channel, IOSurface *surface, UInt32 operation)
{
    auto data = acquire();
    OSObject *result = nullptr;
    if (data->addSurface(&result, channel, surface, operation) && !current) {
        remove(data);
        current = data;
    }
    return result;
}

bool AGXG3FenceManager::record(AGXG3FenceChannel *channel, UInt32 write)
{
    auto data = current;
    if (!data)
        return false;
    bool pending = data->pending_callbacks != 0;
    if (pending) {
        auto &entry = data->lanes[channel->lane];
        entry.channel = channel;
        entry.write = write;
        entry.next = nullptr;
        entry.previous = channel->tail;
        *channel->tail = data;
        channel->tail = &entry.next;
        channel->channel->includeEvent(&data->events);
    }
    ++data->submissions;
    if (data->submissions == data->channel_count) {
        append(data);
        current = nullptr;
    }
    return pending;
}

void AGXG3FenceManager::registerChannel(AGXG3FenceChannel *channel)
{
    if (current) {
        UInt32 i = 0;
        while (i < current->channel_count && current->channels[i] != channel)
            ++i;
        if (i == current->channel_count)
            current->channels[current->channel_count++] = channel;
    }
}

bool AGXG3FenceManager::canSubmit(AGXG3FenceChannel *channel, UInt32 write, UInt8 suppress)
{
    bool linked = record(channel, write);
    bool eligible = !channel->pending && !(suppress & 1);
    if (!eligible && !linked) {
        auto last = **reinterpret_cast<AGXG3FenceData ***>(reinterpret_cast<UInt8 *>(channel->tail)+8);
        if (last)
            last->lanes[channel->lane].write = write;
    }
    return eligible;
}

void AGXG3FenceManager::submit(AGXG3FenceChannel *channel, UInt32 write, UInt8 suppress)
{
    if (canSubmit(channel, write, suppress)) {
        environment->dispatch(environment->dispatch_context, channel, write);
        channel->has_been_posted = true;
    }
}

void AGXG3FenceManager::resetForFirmwareRestart()
{
    for (auto data = head; data; data = data->next)
        data->reset();
}

void AGXG3FenceManager::free()
{
    while (head) {
        auto data = head;
        head = data->next;
        data->release();
    }
    if (current)
        current->release();
    current = nullptr;
    tail = &head;
    count = 0;
}
