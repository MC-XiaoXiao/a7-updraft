/* AppleEmbeddedGPUDrivers158.9.8 parameter ID allocation. Native functions
 * and startup/cleanup instruction ranges: abi/17H35/g3-parameter-id-abi.json.
 */
#include "AGXG3ParameterIDManager.h"
#include "IOAccel13EventMachine.h"
#include <IOKit/IOLib.h>

bool AGXG3ParameterIDManager::init(IOAccelEventMachine2 *machine)
{
    events = machine;
    count = 127;
    owners = static_cast<AGXG3ParameterIDBinding **>(IOMalloc(8ULL*count));
    if (!owners) goto failed;
    waits = static_cast<AGXG3ContextWaitList *>(IOMalloc(64ULL*count));
    if (!waits) goto failed;
    ages = static_cast<UInt32 *>(IOMalloc(4ULL*count));
    if (!ages) goto failed;
    free_ids = static_cast<UInt32 *>(IOMalloc(4ULL*count));
    if (!free_ids) goto failed;
    for (UInt32 i = 0; i < count; ++i) {
        owners[i] = nullptr;
        ages[i] = 0;
        events->initializeEvents(&waits[i]);
    }
    generation = 0;
    free_top = -1;
    for (SInt32 i = count-1; i >= 0; --i) free_ids[++free_top] = i;
    return true;
failed:
    free();
    count = 0;
    free_top = -1;
    return false;
}

UInt32 AGXG3ParameterIDManager::acquire(AGXG3ParameterIDBinding *binding, UInt32 channel)
{
    UInt32 id = binding->id;
    if (id == 127) {
        if (free_top >= 0) {
            id = free_ids[free_top--];
            if (id == 127)
                return 127;
        } else {
            for (UInt32 attempt = 1; ; ++attempt) {
                id = 127;
                UInt32 oldest = generation;
                for (UInt32 i = 0; i < count; ++i) {
                    if (events->retireEvents(&waits[i]) && SInt32(oldest-ages[i]) >= 0) {
                        id = i;
                        oldest = ages[i];
                    }
                }
                if (id != 127)
                    break;
                IOSleep(100);
                if (attempt >= 500)
                    return 127;
            }
            owners[id]->id = 127;
        }
        binding->id = id;
        owners[id] = binding;
    }
    events->includeEvent(channel, &waits[id]);
    ages[id] = ++generation;
    return id;
}

void AGXG3ParameterIDManager::release(AGXG3ParameterIDBinding *binding)
{
    UInt32 id = binding->id;
    owners[id] = nullptr;
    binding->id = 127;
    free_ids[++free_top] = id;
}

void AGXG3ParameterIDManager::free()
{
    if (free_ids) {
        IOFree(free_ids, 4ULL*count);
        free_ids = nullptr;
    }
    if (ages) {
        IOFree(ages, 4ULL*count);
        ages = nullptr;
    }
    if (waits) {
        IOFree(waits, 64ULL*count);
        waits = nullptr;
    }
    if (owners) {
        IOFree(owners, 8ULL*count);
        owners = nullptr;
    }
}
