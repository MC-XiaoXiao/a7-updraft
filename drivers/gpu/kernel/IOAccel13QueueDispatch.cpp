#include "IOAccel13QueueDispatch.h"

namespace A7GPU {

/* 17H35 IOAccelCommandQueue2, __const table at 0xfffffff006f5f398.
 * In particular, selectors 4/5 use 4/0x404 input bytes in iOS 13,
 * whereas 16H88 uses 8/0x408. No iOS 12 object layout is used here.
 */
const QueueMethodShape queueMethodShapes[6] = {
    {0, 0, 0, 0},
    {0, kIOUCVariableStructureSize, 0, 0},
    {0, 12, 0, 0},
    {0, 0, 0, 8},
    {0, 4, 0, 0},
    {0, 0x404, 0, 8}
};

static_assert(sizeof(IOExternalMethodDispatch) == 24, "iOS 13 arm64 dispatch ABI");
static_assert(sizeof(QueueMethodShape) == 16, "dispatch count fields");

IOReturn dispatchQueueMethod(IOUserClient *owner, uint32_t selector,
    IOExternalMethodArguments *arguments, const IOExternalMethodAction actions[6],
    void *reference)
{
    if (selector >= 6)
        return kIOReturnUnsupported;
    const QueueMethodShape &shape = queueMethodShapes[selector];
    IOExternalMethodDispatch dispatch = {
        actions[selector], shape.scalarInputCount, shape.structureInputSize,
        shape.scalarOutputCount, shape.structureOutputSize
    };
    return owner->IOUserClient::externalMethod(selector, arguments, &dispatch, owner, reference);
}

}
