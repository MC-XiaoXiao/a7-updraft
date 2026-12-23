// Apple Inc. 16H88 behavior. Original failure-path ownership is preserved.
#include "AppleBCMWLANHSICMbufBouncingAdapter.h"
#include <IOKit/IOSubMemoryDescriptor.h>
#include <kern/task.h>
#include <libkern/libkern.h>

OSDefineMetaClassAndStructors(AppleBCMWLANHSICMbufBouncingAdapter, AppleBCMWLANHSICMbufAdapter)

AppleBCMWLANHSICMbufBouncingAdapter *AppleBCMWLANHSICMbufBouncingAdapter::create(
    IOByteCount capacity, IOOptionBits options, OSObject *owner, Allocator allocator)
{
    auto *object = new AppleBCMWLANHSICMbufBouncingAdapter;
    if (object && !object->initializeBuffer(capacity, options, owner, allocator)) {
        delete object;
        return nullptr;
    }
    return object;
}

bool AppleBCMWLANHSICMbufBouncingAdapter::initializeBuffer(IOByteCount capacity, IOOptionBits flags,
                                                        OSObject *owner, Allocator action)
{
    if (!capacity || !flags || !owner || !action)
        return false;
    allocatorOwner = owner;
    owner->retain();
    allocator = action;
    allocationOptions = flags;
    options = flags;
    return growBuffer(capacity, 0) == kIOReturnSuccess;
}

void AppleBCMWLANHSICMbufBouncingAdapter::free()
{
    allocator = nullptr;
    if (allocatorOwner) {
        allocatorOwner->release();
        allocatorOwner = nullptr;
    }
    bytes = nullptr;
    if (descriptor) {
        descriptor->complete(kIODirectionNone);
        descriptor->release();
        descriptor = nullptr;
        allocator = nullptr;
        if (allocatorOwner) {
            allocatorOwner->release();
            allocatorOwner = nullptr;
        }
    } else {
        allocator = nullptr;
    }
}

IOReturn AppleBCMWLANHSICMbufBouncingAdapter::prepareMbuf(mbuf_t input, UInt32 tag, UInt8 references)
{
    dataTag = tag;
    data = input;
    referenceCount = references;
    if (options & 2)
        return copyFromMbufs(input);
    measureMbufs();
    return kIOReturnSuccess;
}

IOMemoryDescriptor *AppleBCMWLANHSICMbufBouncingAdapter::memoryDescriptor() { return descriptor; }

IOReturn AppleBCMWLANHSICMbufBouncingAdapter::finish(mbuf_t *output)
{
    IOReturn result = kIOReturnSuccess;
    if (options & 1)
        result = readToMbufs(data);
    if (output)
        *output = data;
    data = nullptr;
    return result;
}

IOMemoryDescriptor *AppleBCMWLANHSICMbufBouncingAdapter::createSubrange()
{
    return IOSubMemoryDescriptor::withSubRange(descriptor, 0, byteCount, options);
}

bool AppleBCMWLANHSICMbufBouncingAdapter::hasData() { return data != nullptr; }
UInt32 AppleBCMWLANHSICMbufBouncingAdapter::tag() { return dataTag; }
UInt8 AppleBCMWLANHSICMbufBouncingAdapter::references() { return referenceCount; }
UInt8 AppleBCMWLANHSICMbufBouncingAdapter::releaseReference() { return referenceCount--; }

IOReturn AppleBCMWLANHSICMbufBouncingAdapter::growBuffer(IOByteCount required, IOByteCount preserve)
{
    IOByteCount capacity = required;
    if (descriptor) {
        if (descriptor->getLength() * 2 <= required * 2)
            capacity = required * 2;
        else
            capacity = descriptor->getLength() * 2;
    }
    void *mapped = nullptr;
    IOMemoryDescriptor *replacement = allocator(allocatorOwner, capacity, allocationOptions, &mapped, kernel_task);
    if (!replacement || !mapped)
        return kIOReturnNoResources;
    IOReturn result = replacement->prepare(kIODirectionNone);
    if (result != kIOReturnSuccess)
        return result;
    if (descriptor) {
        if (bytes)
            memmove(mapped, bytes, preserve);
        bytes = nullptr;
        if (descriptor) {
            descriptor->complete(kIODirectionNone);
            descriptor->release();
            descriptor = nullptr;
        }
    } else {
        bytes = nullptr;
    }
    descriptor = replacement;
    bytes = mapped;
    return kIOReturnSuccess;
}

IOReturn AppleBCMWLANHSICMbufBouncingAdapter::readToMbufs(mbuf_t input)
{
    IOByteCount completed = 0;
    for (mbuf_t packet = input; packet; packet = mbuf_nextpkt(packet)) {
        for (mbuf_t buffer = packet; buffer; buffer = mbuf_next(buffer)) {
            IOByteCount length = mbuf_len(buffer);
            IOByteCount required = completed + length;
            if (required > descriptor->getLength()) {
                IOReturn result = growBuffer(required, completed);
                if (result != kIOReturnSuccess)
                    return result;
            }
            descriptor->readBytes(completed, mbuf_data(buffer), length);
            completed += length;
        }
    }
    return kIOReturnSuccess;
}

IOReturn AppleBCMWLANHSICMbufBouncingAdapter::copyFromMbufs(mbuf_t input)
{
    byteCount = 0;
    IOByteCount completed = 0;
    for (mbuf_t packet = input; packet; packet = mbuf_nextpkt(packet)) {
        for (mbuf_t buffer = packet; buffer; buffer = mbuf_next(buffer)) {
            IOByteCount length = mbuf_len(buffer);
            IOByteCount required = completed + length;
            if (required > descriptor->getLength()) {
                IOReturn result = growBuffer(required, completed);
                if (result != kIOReturnSuccess)
                    return result;
            }
            memmove(static_cast<UInt8 *>(bytes) + completed, mbuf_data(buffer), length);
            byteCount += length;
            completed += length;
        }
    }
    return kIOReturnSuccess;
}

void AppleBCMWLANHSICMbufBouncingAdapter::measureMbufs()
{
    byteCount = 0;
    for (mbuf_t packet = data; packet; packet = mbuf_nextpkt(packet))
        for (mbuf_t buffer = packet; buffer; buffer = mbuf_next(buffer))
            byteCount += mbuf_len(buffer);
}
