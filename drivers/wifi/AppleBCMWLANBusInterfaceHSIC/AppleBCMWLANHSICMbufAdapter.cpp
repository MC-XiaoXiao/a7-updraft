// Recovered from Apple Inc. N51 / 16H88. Uses public iOS 13 mbuf/memory APIs.
#include "AppleBCMWLANHSICMbufAdapter.h"
#include <IOKit/IOLib.h>
#include <kern/task.h>
#include <libkern/libkern.h>

OSDefineMetaClassAndAbstractStructors(AppleBCMWLANHSICMbufAdapter, IOCommand)
OSDefineMetaClassAndStructors(AppleBCMWLANHSICMbufWrappingAdapter, AppleBCMWLANHSICMbufAdapter)
OSDefineMetaClassAndStructors(AppleBCMWLANHSICCommandMbufWrappingAdapter, AppleBCMWLANHSICMbufWrappingAdapter)

AppleBCMWLANHSICMbufWrappingAdapter *AppleBCMWLANHSICMbufWrappingAdapter::create(UInt32 count, IOOptionBits flags)
{
    auto *object = new AppleBCMWLANHSICMbufWrappingAdapter;
    if (object && !object->initializeStorage(count, flags)) {
        object->release();
        return nullptr;
    }
    return object;
}

AppleBCMWLANHSICCommandMbufWrappingAdapter *AppleBCMWLANHSICCommandMbufWrappingAdapter::create(UInt32 count,
                                                                                           IOOptionBits flags)
{
    auto *object = new AppleBCMWLANHSICCommandMbufWrappingAdapter;
    if (object && !object->initializeStorage(count, flags)) {
        object->release();
        return nullptr;
    }
    return object;
}

bool AppleBCMWLANHSICMbufWrappingAdapter::initializeStorage(UInt32 count, IOOptionBits flags)
{
    bool initialized = IOCommand::init();
    if (!count || !initialized)
        return false;
    direction = flags;
    rangeCapacity = count;
    rangeCount = 0;
    ranges = static_cast<IOAddressRange *>(IOMalloc(IOByteCount(count) * sizeof(IOAddressRange)));
    return ranges != nullptr;
}

void AppleBCMWLANHSICMbufWrappingAdapter::free()
{
    if (data) {
        IOLog("AppleBCMWLANHSICMbufWrappingAdapter::free(): Freeing adapter that still has data\n");
        mbuf_freem_list(data);
        data = nullptr;
    }
    if (descriptor) {
        descriptor->release();
        descriptor = nullptr;
    }
    if (ranges) {
        IOFree(ranges, IOByteCount(rangeCapacity) * sizeof(IOAddressRange));
        ranges = nullptr;
    }
    OSObject::free();
}

IOReturn AppleBCMWLANHSICMbufWrappingAdapter::prepareMbuf(mbuf_t input, UInt32 tag, UInt8 references)
{
    dataTag = tag;
    rangeCount = 0;
    data = input;
    referenceCount = references;
    IOReturn result = collectRanges(input);
    if (result != kIOReturnSuccess)
        return result;
    descriptor = IOMemoryDescriptor::withAddressRanges(ranges, rangeCount, direction | 0x100, kernel_task);
    if (!descriptor)
        return kIOReturnNoResources;
    result = descriptor->prepare(kIODirectionNone);
    if (result != kIOReturnSuccess) {
        descriptor->complete(kIODirectionNone);
        descriptor->release();
        descriptor = nullptr;
    }
    return result;
}

IOMemoryDescriptor *AppleBCMWLANHSICMbufWrappingAdapter::memoryDescriptor() { return descriptor; }

IOReturn AppleBCMWLANHSICMbufWrappingAdapter::finish(mbuf_t *output)
{
    *output = data;
    data = nullptr;
    IOReturn result = kIOReturnSuccess;
    if (descriptor) {
        result = descriptor->complete(kIODirectionNone);
        descriptor->release();
        descriptor = nullptr;
    }
    rangeCount = 0;
    return result;
}

IOMemoryDescriptor *AppleBCMWLANHSICMbufWrappingAdapter::createSubrange() { return nullptr; }
bool AppleBCMWLANHSICMbufWrappingAdapter::hasData() { return data != nullptr; }
UInt32 AppleBCMWLANHSICMbufWrappingAdapter::tag() { return dataTag; }
UInt8 AppleBCMWLANHSICMbufWrappingAdapter::references() { return referenceCount; }
UInt8 AppleBCMWLANHSICMbufWrappingAdapter::releaseReference() { return referenceCount--; }

IOReturn AppleBCMWLANHSICMbufWrappingAdapter::collectRanges(mbuf_t input)
{
    if (!input)
        return kIOReturnNoFrames;
    IOByteCount total = 0;
    for (mbuf_t packet = input; packet; packet = mbuf_nextpkt(packet)) {
        for (mbuf_t buffer = packet; buffer; buffer = mbuf_next(buffer)) {
            void *address = mbuf_data(buffer);
            IOByteCount length = mbuf_len(buffer);
            IOReturn result = appendRange(address, length);
            if (result != kIOReturnSuccess)
                return result;
            total += mbuf_len(buffer);
        }
    }
    return total ? kIOReturnSuccess : kIOReturnNoFrames;
}

IOReturn AppleBCMWLANHSICMbufWrappingAdapter::appendRange(void *address, IOByteCount length)
{
    if (!length)
        return kIOReturnSuccess;
    if (rangeCount >= rangeCapacity) {
        IOReturn result = growRanges();
        if (result != kIOReturnSuccess)
            return result;
    }
    ranges[rangeCount].address = reinterpret_cast<mach_vm_address_t>(address);
    ranges[rangeCount].length = length;
    ++rangeCount;
    return kIOReturnSuccess;
}

IOReturn AppleBCMWLANHSICMbufWrappingAdapter::growRanges()
{
    UInt32 capacity = rangeCapacity * 2;
    auto *replacement = static_cast<IOAddressRange *>(IOMalloc(IOByteCount(capacity) * sizeof(IOAddressRange)));
    if (!replacement)
        return kIOReturnNoResources;
    memmove(replacement, ranges, IOByteCount(rangeCount) * sizeof(IOAddressRange));
    IOFree(ranges, IOByteCount(rangeCapacity) * sizeof(IOAddressRange));
    rangeCapacity = capacity;
    ranges = replacement;
    return kIOReturnSuccess;
}
