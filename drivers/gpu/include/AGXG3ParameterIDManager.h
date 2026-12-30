#ifndef A7_GPU_PARAMETER_ID_MANAGER_H
#define A7_GPU_PARAMETER_ID_MANAGER_H
#include "AGXG3WorkTypes.h"
#include "AGXG3NativeEvents.h"
#include <IOKit/IOTypes.h>
#if !AGX_IOGPU_FAMILY
class IOAccelEventMachine2;
#endif

struct AGXG3ParameterIDBinding { UInt32 id = 127; };

/* The service owns this127-slot table and serializes acquisition/retirement.
 * Parameter bindings and the event machine outlive their registered slots.
 * Native13 uses the containing accelerator pointer only to get its events;
 * this source state borrows that event machine directly.
 */
class AGXG3ParameterIDManager {
    IOAccelEventMachine2 *events = nullptr;
    UInt32 count = 0;
    AGXG3ParameterIDBinding **owners = nullptr;
    AGXG3ContextWaitList *waits = nullptr;
    UInt32 *free_ids = nullptr;
    SInt32 free_top = 0;
    UInt32 *ages = nullptr;
    UInt32 generation = 0;
public:
    bool init(IOAccelEventMachine2 *);
    AGXG3ParameterIDBinding *lookup(UInt32 id) const { return id < count ? owners[id] : nullptr; }
    UInt32 acquire(AGXG3ParameterIDBinding *, UInt32 channel);
    // The parameter owner's native127 check precedes this release operation.
    void release(AGXG3ParameterIDBinding *);
    void free();
};
static_assert(sizeof(AGXG3ParameterIDManager) == 64, "source parameter ID table state");
#endif
