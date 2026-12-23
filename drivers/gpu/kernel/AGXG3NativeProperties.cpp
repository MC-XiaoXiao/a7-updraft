#include "AGXG3NativeProperties.h"
#include <libkern/c++/OSData.h>

static int read_u32(void *context, const char *name, uint32_t *value)
{
    auto *entry = static_cast<IORegistryEntry *>(context);
    auto *data = OSDynamicCast(OSData, entry->getProperty(name));
    if (!data)
        return 0;
    *value = *static_cast<const uint32_t *>(data->getBytesNoCopy());
    return 1;
}

void agxg3_native_property_reader(IORegistryEntry *entry, AGXG3PropertyReader *reader)
{
    *reader = {entry, read_u32};
}
