#ifndef A7_GPU_AGXG3_NATIVE_PROPERTIES_H
#define A7_GPU_AGXG3_NATIVE_PROPERTIES_H

#include "AGXG3Power.h"
#include <IOKit/IORegistryEntry.h>

/* The accelerator retains the registry entry for the reader's lifetime. */
void agxg3_native_property_reader(IORegistryEntry *entry, AGXG3PropertyReader *reader);

#endif
