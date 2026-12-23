// Recovered from Apple Inc. N51 / 16H88, adapted to native iOS 13 IOCommand.
#include "AppleBCMWLANHSICMdWrapper.h"

OSDefineMetaClassAndStructors(AppleBCMWLANHSICMdWrapper, IOCommand)

void AppleBCMWLANHSICMdWrapper::free()
{
    if (descriptor) {
        descriptor->release();
        descriptor = nullptr;
    }
    IOCommand::free();
}

IOBufferMemoryDescriptor *AppleBCMWLANHSICMdWrapper::memoryDescriptor()
{
    return descriptor;
}

bool AppleBCMWLANHSICMdWrapper::initializeMemory(UInt32 capacity, IODirection direction)
{
    bool initialized = IOCommand::init();
    if (!capacity || !initialized)
        return false;
    descriptor = IOBufferMemoryDescriptor::withCapacity(capacity, direction, false);
    return descriptor != nullptr;
}
