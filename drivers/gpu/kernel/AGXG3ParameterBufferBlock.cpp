#include "AGXG3ParameterBufferBlock.h"
#include <mach/vm_param.h>

OSDefineMetaClassAndAbstractStructors(AGXG3ParameterBufferBlock, OSObject)
OSDefineMetaClassAndStructors(AGXG3ParameterBufferBlockPhysical, AGXG3ParameterBufferBlock)

AGXG3ParameterBufferBlockPhysical *AGXG3ParameterBufferBlockPhysical::create()
{
    return new AGXG3ParameterBufferBlockPhysical;
}

bool AGXG3ParameterBufferBlockPhysical::init()
{
    if (!OSObject::init())
        return false;
    descriptor = nullptr;
    return true;
}

void AGXG3ParameterBufferBlockPhysical::free() { OSObject::free(); }

IOReturn AGXG3ParameterBufferBlockPhysical::setPurgeable(IOOptionBits state)
{
    return descriptor->setPurgeable(state, nullptr);
}

IOByteCount AGXG3ParameterBufferBlockPhysical::getLength() { return descriptor->getLength(); }

bool AGXG3ParameterBufferBlockPhysical::prepare()
{
    return descriptor->prepare(kIODirectionNone) == kIOReturnSuccess;
}

IOReturn AGXG3ParameterBufferBlockPhysical::complete()
{
    return descriptor->complete(kIODirectionNone);
}

IOByteCount AGXG3ParameterBufferBlockPhysical::unitSize()
{
    return IOByteCount(SInt64(SInt32(UInt32(1) << PAGE_SHIFT)));
}

bool AGXG3ParameterBufferBlockPhysical::writePhysicalPages(UInt32 *pageList, bool changed)
{
    if (!changed)
        return true;
    IOByteCount length;
    IOPhysicalAddress physical = descriptor->getPhysicalSegment(0, &length, 0);
    IOByteCount offset = 0;
    UInt64 index = 0;
    while (physical) {
        IOByteCount remaining = length;
        offset += length;
        IOByteCount pageBytes = unitSize();
        if (remaining >= pageBytes) {
            do {
                pageList[++index] = UInt32(physical >> 12);
                pageBytes = unitSize();
                physical += pageBytes;
                remaining -= pageBytes;
            } while (remaining >= pageBytes);
            length = remaining;
        }
        physical = descriptor->getPhysicalSegment(offset, &length, 0);
    }
    return true;
}
