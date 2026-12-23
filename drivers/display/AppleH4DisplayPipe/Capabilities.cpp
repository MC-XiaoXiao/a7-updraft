/* Apple Inc. N51 H4 capability and video-component queries. */
#include "H4DisplayPipe.h"
#include <libkern/c++/OSBoolean.h>

bool N51H4DisplayPipe::videoComponentsNondefault(const UInt16 *components)
{
    return components[0]!=255 || components[1]!=255
        || components[2]!=255 || components[3]!=255;
}

void N51H4DisplayPipe::publishDisplayCapabilities()
{
    auto *supported=OSBoolean::withBoolean(true);
    if (supported) {
        (void)setProperty("IOMFBSupportsYFlip",supported);
        supported->release();
    }
}
