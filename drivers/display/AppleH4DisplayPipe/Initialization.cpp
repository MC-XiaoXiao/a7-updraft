/* Apple Inc. N51 H4 defaults adapted to the iOS 13 common framebuffer ABI. */
#include "H4DisplayPipe.h"
#include "NativeDisplayStartup.h"

bool N51H4DisplayPipe::init(OSDictionary *dictionary)
{
    N51DisplayABI::initializeFramebufferDefaults(this,2048,1536);
    // The common parent also initializes iOS 13 software EDR scaling state.
    return N51NativeDisplayPipe::init(dictionary);
}
