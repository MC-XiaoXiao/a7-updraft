#ifndef A7_GPU_PARAMETER_REGISTRY_H
#define A7_GPU_PARAMETER_REGISTRY_H
#include <IOKit/IOTypes.h>
#include <sys/queue.h>
class AGXG3ParameterManagement;
TAILQ_HEAD(AGXG3ParameterList, AGXG3ParameterManagement);

/* Borrowed live managers, in successful-initialization order. The accelerator
 * serializes registration/free and sweeps with its family lock. No extra object
 * references or allocations; all managers leave before service teardown.
 */
class AGXG3ParameterRegistry {
    AGXG3ParameterList managers;
public:
    AGXG3ParameterRegistry() { init(); }
    void init() { TAILQ_INIT(&managers); }
    void insert(AGXG3ParameterManagement *);
    void remove(AGXG3ParameterManagement *);
    bool shrink(UInt64 now);
    bool empty() const { return TAILQ_EMPTY(&managers); }
};
static_assert(sizeof(AGXG3ParameterRegistry) == 16, "service parameter-manager queue");
#endif
