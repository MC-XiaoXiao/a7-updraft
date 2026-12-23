/* G3 owner3208/3216 parameter queue and statistics callback shrink sweep. */
#include "AGXG3ParameterRegistry.h"
#include "AGXG3ParameterManagement.h"

void AGXG3ParameterRegistry::insert(AGXG3ParameterManagement *manager)
{
    TAILQ_INSERT_TAIL(&managers, manager, service_link);
}

void AGXG3ParameterRegistry::remove(AGXG3ParameterManagement *manager)
{
    TAILQ_REMOVE(&managers, manager, service_link);
    manager->service_link.tqe_prev = nullptr;
}

bool AGXG3ParameterRegistry::shrink(UInt64 now)
{
    bool again = false;
    AGXG3ParameterManagement *manager, *next;
    TAILQ_FOREACH_SAFE(manager, &managers, service_link, next)
        again |= manager->shrink(now);
    return again;
}
