#ifndef A7_GPU_IOACCEL13_QUEUE_DISPATCH_H
#define A7_GPU_IOACCEL13_QUEUE_DISPATCH_H

#include <IOKit/IOUserClient.h>

namespace A7GPU {

/* iOS 13.7 IOAccelCommandQueue2's native six-selector interface.
 * Actions belong to the queue implementation; this layer applies the stock
 * IOKit argument contract and calls those actions with the owning client.
 */
struct QueueMethodShape {
    uint32_t scalarInputCount;
    uint32_t structureInputSize;
    uint32_t scalarOutputCount;
    uint32_t structureOutputSize;
};

extern const QueueMethodShape queueMethodShapes[6];

IOReturn dispatchQueueMethod(IOUserClient *owner, uint32_t selector,
    IOExternalMethodArguments *arguments, const IOExternalMethodAction actions[6],
    void *reference);

}
#endif
