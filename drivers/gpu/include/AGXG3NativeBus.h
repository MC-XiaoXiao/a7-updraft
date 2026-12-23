#ifndef A7_GPU_AGXG3_NATIVE_BUS_H
#define A7_GPU_AGXG3_NATIVE_BUS_H

#include "AGXG3Control.h"
#include <IOKit/IOMemoryDescriptor.h>

/* The owning accelerator retains the IOMemoryMap for the bus lifetime. */
AGXG3Bus agxg3_native_bus(IOMemoryMap *mapping);

#endif
