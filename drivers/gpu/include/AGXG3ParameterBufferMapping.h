#ifndef A7_GPU_PARAMETER_BUFFER_MAPPING_H
#define A7_GPU_PARAMETER_BUFFER_MAPPING_H
#include "AGXG3WorkTypes.h"
#include <IOKit/IOTypes.h>

#if !AGX_IOGPU_FAMILY
class IOGraphicsAccelerator2;
class IOAccelTask;
class IOAccelMemoryMap;
#endif
class IOMemoryDescriptor;

/* Owned aggregate map inside the parameter manager. Its caller resolves the
 * native state2/prepared-block-count condition into replace, serializes use
 * and retains the task/descriptors until completed GPU work permits release.
 */
class AGXG3ParameterBufferMapping {
    IOAccelMemoryMap *mapping = nullptr;
public:
    bool prepare(IOGraphicsAccelerator2 *, IOAccelTask *, IOMemoryDescriptor **,
                 UInt32 count, bool replace);
    void complete();
    void free();
    bool requiresPageList() const;
    IOAccelMemoryMap *memoryMap() const { return mapping; }
};
static_assert(sizeof(AGXG3ParameterBufferMapping) == 8, "source parameter-manager owned map");
#endif
