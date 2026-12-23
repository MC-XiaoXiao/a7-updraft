#pragma once

#include <IOKit/IOCommand.h>
#include <IOKit/IOBufferMemoryDescriptor.h>

// Apple Inc. 16H88 class layout. Method names describe recovered behavior.
class AppleBCMWLANHSICMdWrapper : public IOCommand {
    OSDeclareDefaultStructors(AppleBCMWLANHSICMdWrapper)
    IOBufferMemoryDescriptor *descriptor;

public:
    void free() override;
    virtual IOBufferMemoryDescriptor *memoryDescriptor();
    virtual bool initializeMemory(UInt32 capacity, IODirection direction);
};

static_assert(sizeof(IOCommand) == 32, "Selected iOS 13 IOCommand ABI");
static_assert(sizeof(AppleBCMWLANHSICMdWrapper) == 40, "Original HSIC wrapper layout");
