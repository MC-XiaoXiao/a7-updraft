#include "IOAccel13Shared.h"

extern "C" IOAccelShared2 *agxg3_native_shared_create();
extern "C" IOAccelShared2 *agxg3_native_shared_factory(IOGraphicsAccelerator2 *, task_t);

IOAccelShared2 *IOAccelShared2::create() { return agxg3_native_shared_create(); }

IOAccelShared2 *IOAccelShared2::withAccelerator(IOGraphicsAccelerator2 *accelerator, task_t task)
{
    return agxg3_native_shared_factory(accelerator, task);
}
