/* 16H88 G3 plugin boundary. The native IOGPU objects own the device
 * connection, resource handles, segment storage and queue notifications. */
#import <Metal/Metal.h>
#import <objc/runtime.h>
#include <mach/mach.h>
#include <IOKit/IOReturn.h>
#include <string.h>
#include "AGXMetalAvailability.h"

extern kern_return_t IOConnectCallStructMethod(mach_port_t, uint32_t, const void *,
                                               size_t, void *, size_t *);
extern void *IOGPUResourceCreate(void *, const void *, size_t);

typedef struct {
    uint32_t type, flags;
    uint16_t width, height, slices, reserved;
    uint8_t factor, levels, layout, blockBytes;
    uint32_t options;
    uint64_t protection, address, length;
    uint32_t alignment, reserved52;
    uint64_t backing[4];
    uint64_t g3Flags, g3Data;
} AGXIOGPUCreate;
_Static_assert(offsetof(AGXIOGPUCreate, g3Flags) == 0x58, "20H392 AGXG3Resource");
_Static_assert(sizeof(AGXIOGPUCreate) == 0x68, "20H392 G3 resource request");

// The two 16H88 size words precede the block description. IOGPU keeps
// only the system allocation length, in the third word of the union.
void AGXIOGPUResourceArgs(void *destination, const void *source)
{
    AGXIOGPUCreate *out = destination;
    const uint8_t *in = source;
    memcpy(out, in, 16);
    memcpy(&out->factor, in + 0x20, 8);
    memcpy(&out->protection, in + 0x28, 16);
    // 16H88's sizes at +0x10/+0x18 are not a GPU VA reservation.
    // Like IOGPUMetalBuffer without gpuAddress, leave length and alignment clear.
    out->length = 0;
    out->alignment = 0;
    out->reserved52 = 0;
    memcpy(out->backing, in + 0x38, 16);
    memcpy(out->backing + 2, in + 0x50, 32);
}

void *AGXA7CreateResource(void *device, const void *args, size_t size)
{
    (void)size;
    AGXIOGPUCreate native;
    AGXIOGPUResourceArgs(&native, args);
    return IOGPUResourceCreate(device, &native, sizeof(native));
}

// AGXG3Device::getLegacyInformation writes only [0,8) and [12,52).
// The old shared-client counter operations have no IOGPU device selector.
kern_return_t AGXA7DeviceQuery(mach_port_t port, uint32_t selector, const void *input,
                               size_t inputSize, void *output, size_t *outputSize)
{
    (void)input;
    if (inputSize) return kIOReturnUnsupported;
    if (selector == 9) {
        // 21H16 AGXMetalA10 +0x34890 passes 0x80 for private selector 0x100.
        uint8_t info[AGX_TARGET_IOS17 ? 128 : 120];
        size_t length = sizeof(info);
        kern_return_t result = IOConnectCallStructMethod(port, 0x100, NULL, 0, info, &length);
        if (result == KERN_SUCCESS) {
            memcpy(output, info, 8);
            memcpy((uint8_t *)output + 12, info + 12, 40);
        }
        return result;
    }
    // checkDeviceConnectionSanity reads the release string at +0xe4
    // on 16H88 (+0x30624), versus +0xe8 on 20H392 (+0x39dc4).
    kern_return_t result = IOConnectCallStructMethod(port, 0x102, NULL, 0, output, outputSize);
    if (result == KERN_SUCCESS)
        memmove((uint8_t *)output + 0xe4, (uint8_t *)output + 0xe8, 8);
    return result;
}

kern_return_t AGXA7RegisterCounters(mach_port_t port, uint32_t selector, mach_port_t wake,
    uint64_t *reference, uint32_t count, const uint64_t *input, uint32_t inputCount,
    uint64_t *output, uint32_t *outputCount)
{
    (void)port; (void)selector; (void)wake; (void)reference; (void)count;
    (void)input; (void)inputCount; (void)output; (void)outputCount;
    return kIOReturnUnsupported;
}

@interface MTLBufferDescriptor : NSObject
@property(readonly) NSUInteger length, resourceOptions, storageMode, alignment;
@property(readonly) NSUInteger pinnedGPUAddress, parentGPUAddress, parentGPUSize;
@property(readonly) BOOL noCopy;
@property(readonly) void *contents;
@property(readonly) void (^deallocator)(void *, NSUInteger);
@end

@interface NSObject (AGXIOGPU)
- (id)allocBufferSubDataWithLength:(NSUInteger)length options:(NSUInteger)options
    alignment:(NSUInteger)alignment heapIndex:(int16_t *)heap bufferIndex:(int16_t *)index
    bufferOffset:(NSUInteger *)offset parentAddress:(NSUInteger)address parentLength:(NSUInteger)size;
- (id)initWithPrimaryBuffer:(id)primary heapIndex:(int16_t)heap bufferIndex:(int16_t)index
    bufferOffset:(NSUInteger)offset length:(NSUInteger)length args:(AGXIOGPUCreate *)args argsSize:(uint32_t)size;
- (id)initWithDevice:(id)device pointer:(void *)pointer length:(NSUInteger)length
    alignment:(uint32_t)alignment options:(NSUInteger)options sysMemSize:(NSUInteger)bytes
    gpuAddress:(NSUInteger)address args:(AGXIOGPUCreate *)args argsSize:(uint32_t)size
    deallocator:(void (^)(void *, NSUInteger))deallocator;
- (uint32_t)_encodeIOGPUKernelWaitEventCommandArgs:(void *)args value:(uint64_t)value timeout:(uint32_t)timeout;
- (uint32_t)_encodeIOGPUKernelSignalEventCommandArgs:(void *)args value:(uint64_t)value;
- (void)commitEncoder;
- (id)initWithCommandBuffer:(id)buffer;
@end

static ptrdiff_t deviceImpl, telemetry, resourceData, commandImpl;
static Ivar primaryBuffer;

#if AGX_TARGET_IOGPU
// A7 +0x2f0c passes the original options. A9 +0x6150 requests a mapped
// private primary so IOGPU +0x32bc can form both child and parent addresses.
static id allocBufferSubData(id device, SEL cmd, NSUInteger length, NSUInteger options,
    NSUInteger alignment, int16_t *heap, int16_t *index, NSUInteger *offset)
{
    (void)cmd;
    if ((options & 0xf0) == MTLResourceStorageModePrivate) options |= 0x20000;
    return [device allocBufferSubDataWithLength:length options:options alignment:alignment
        heapIndex:heap bufferIndex:index bufferOffset:offset parentAddress:0 parentLength:0];
}
#endif

// AGXMetalA9 +0x5fb8. Pinned children request a specific offset in their
// parent. A pinned primary must never re-enter the ordinary suballocator.
static id allocateBuffer(id device, id buffer, NSUInteger length, uint32_t alignment,
                         NSUInteger options, MTLBufferDescriptor *desc, AGXIOGPUCreate *args)
{
    NSUInteger address = desc.pinnedGPUAddress, parent = desc.parentGPUAddress, size = desc.parentGPUSize;
    const uint8_t *impl = *(uint8_t **)((uint8_t *)device + deviceImpl);
    NSUInteger bytes = round_page(length);
    if (bytes < length || (address && parent && (address < parent || address + length > parent + size))) {
        [buffer release];
        return nil;
    }
    if (!alignment) alignment = 1;
    if (address ? parent != 0 : length < vm_page_size && !impl[0x37c]) {
        NSUInteger offset = address ? address - parent : 0;
        int16_t heap = 0, index = 0;
        NSUInteger flags = (options & 0xf0) == MTLResourceStorageModePrivate ? options | 0x20000 : options;
        id primary = [device allocBufferSubDataWithLength:length options:flags
            alignment:MAX(alignment, 256u) heapIndex:&heap bufferIndex:&index bufferOffset:&offset
            parentAddress:address ? parent : 0 parentLength:address ? size : 0];
        if (primary)
            return [buffer initWithPrimaryBuffer:primary heapIndex:heap bufferIndex:index
                bufferOffset:offset length:length args:args argsSize:sizeof(*args)];
    }
    return [buffer initWithDevice:device pointer:NULL length:length alignment:alignment
        options:options sysMemSize:bytes gpuAddress:address args:args argsSize:sizeof(*args) deallocator:nil];
}

// 20H392 +0x3c7f8 uses the alignment-aware IOGPU initializer in both paths.
// Keep the G3 vendor words (+0x2fb0) and usage bits (+0x163e0) in A7 format.
static id newBufferWithDescriptor(id device, SEL cmd, MTLBufferDescriptor *desc)
{
    (void)cmd;
    NSUInteger length = desc.length, resources = desc.resourceOptions;
    NSUInteger options = resources | ((desc.storageMode << 4) & 0xf0);
    uint32_t alignment = (uint32_t)desc.alignment;
    BOOL noCopy = desc.noCopy;
    id buffer = [objc_getClass("AGXA7Buffer") alloc];
    AGXIOGPUCreate args;
    args.g3Flags = 0;
    if (noCopy) {
        buffer = [buffer initWithDevice:device pointer:desc.contents length:length alignment:alignment
            options:options sysMemSize:length gpuAddress:desc.pinnedGPUAddress args:&args
            argsSize:sizeof(args) deallocator:desc.deallocator];
    } else {
        buffer = allocateBuffer(device, buffer, length, alignment, options, desc, &args);
    }
    if (buffer) {
        uint64_t *res = (uint64_t *)((uint8_t *)buffer + resourceData);
        res[0] = res[0x48 / 8];
        res[2] = res[0x80 / 8];
        res[1] = [(id<MTLBuffer>)buffer length];
        if (!noCopy && desc.contents)
            memcpy([(id<MTLBuffer>)buffer contents], desc.contents, length);
        __atomic_fetch_or((uint64_t *)((uint8_t *)device + telemetry),
                          resources & 0x100 ? UINT64_C(1) << 47 : 1, __ATOMIC_SEQ_CST);
    }
    return buffer;
}

static NSUInteger parentGPUAddress(id buffer, SEL cmd)
{
    (void)cmd;
    return [(id<MTLBuffer>)object_getIvar(buffer, primaryBuffer) gpuAddress];
}

static NSUInteger parentGPUSize(id buffer, SEL cmd)
{
    (void)cmd;
    return [(id<MTLBuffer>)object_getIvar(buffer, primaryBuffer) length];
}

// A9 +0x4213c clears _initedResourceGroup unconditionally. +0x41f08
// releases the failed group. QuartzCore +0x203a74 skips nil groups.
static id newResourceGroup(id device, SEL cmd, const id *resources, NSUInteger count)
{
    (void)device; (void)cmd; (void)resources; (void)count;
    return nil;
}

// A9 +0x2d780 is a ret. Finalize (+0x2d784) commits the pending encoder
// even when no groups were created.
static void cacheHint(id buffer, SEL cmd, NSUInteger hint, const id *groups, NSUInteger count)
{
    (void)hint; (void)groups; (void)count;
    if (cmd == @selector(encodeCacheHintFinalize:resourceGroups:count:))
        [buffer commitEncoder];
}

// A9 +0x40a60 returns nil for visible function tables.
static id newVisibleFunctionTable(id device, SEL cmd, id descriptor)
{
    (void)device; (void)cmd; (void)descriptor;
    return nil;
}

// IOGPU encodes the real command. As at A9 +0x2c7b0/+0x2c824, query
// the event opcode separately. Only shared events set the G3 command flag.
static void (*nativeWait)(id, SEL, id, uint64_t, uint32_t);
static void (*nativeSignal)(id, SEL, id, uint64_t);

static void waitForEvent(id buffer, SEL cmd, id event, uint64_t value, uint32_t timeout)
{
    nativeWait(buffer, cmd, event, value, timeout);
    uint64_t args[2];
    if ([event _encodeIOGPUKernelWaitEventCommandArgs:args value:0 timeout:0] == 4)
        **(uint8_t **)((uint8_t *)buffer + commandImpl) = 1;
}

static void signalEvent(id buffer, SEL cmd, id event, uint64_t value)
{
    nativeSignal(buffer, cmd, event, value);
    uint64_t args[2];
    if ([event _encodeIOGPUKernelSignalEventCommandArgs:args value:0] == 3)
        **(uint8_t **)((uint8_t *)buffer + commandImpl) = 1;
}

// The G3 blit context has the same fence and end-encoding paths as the
// A9 resource-state context (+0x227e4). The latter ignores the descriptor
// and its four sparse mapping methods are identical to IOGPU +0x14268.
static Class resourceStateContext;

static id resourceStateCommandEncoder(id buffer, SEL cmd)
{
    (void)cmd;
    [buffer commitEncoder];
    return [[[resourceStateContext alloc] initWithCommandBuffer:buffer] autorelease];
}

static void installResourceStateContext(Class command)
{
    Class native = objc_getClass("IOGPUMetalResourceStateCommandEncoder");
    resourceStateContext = objc_allocateClassPair(objc_getClass("AGXA7BlitContext"),
                                                  "AGXA7ResourceStateContext", 0);
    unsigned count;
    Method *methods = class_copyMethodList(native, &count);
    for (unsigned i = 0; i < count; ++i)
        class_addMethod(resourceStateContext, method_getName(methods[i]),
                        method_getImplementation(methods[i]), method_getTypeEncoding(methods[i]));
    free(methods);
    class_addProtocol(resourceStateContext, @protocol(MTLResourceStateCommandEncoder));
    objc_registerClassPair(resourceStateContext);
    class_addMethod(command, @selector(resourceStateCommandEncoder), (IMP)resourceStateCommandEncoder, "@16@0:8");
}

// A9 +0x77a4c..0x77a54 has no compute substreams.
static void substream(id encoder, SEL cmd, uint32_t value)
{
    (void)encoder; (void)cmd; (void)value;
}

static NSUInteger groupWidth(NSUInteger grid, NSUInteger requested)
{
    NSUInteger width = MAX(1ul, MIN(grid, requested));
    while (grid % width) --width;
    return width;
}

// Preserve the exact grid. In particular both PridePoster calls become
// 128 groups of 32 without launching any threads outside the 4096 particles.
static void dispatchThreads(id<MTLComputeCommandEncoder> encoder, SEL cmd,
                            MTLSize grid, MTLSize requested)
{
    (void)cmd;
    MTLSize group = MTLSizeMake(groupWidth(grid.width, requested.width),
                                groupWidth(grid.height, requested.height),
                                groupWidth(grid.depth, requested.depth));
    MTLSize groups = MTLSizeMake(grid.width / group.width, grid.height / group.height,
                                grid.depth / group.depth);
    [encoder dispatchThreadgroups:groups threadsPerThreadgroup:group];
}

void AGXInstallIOGPU(void)
{
    Class device = objc_getClass("AGXA7Device"), buffer = objc_getClass("AGXBuffer");
    Class command = objc_getClass("AGXA7CommandBuffer"), base = class_getSuperclass(command);
    Class compute = objc_getClass("AGXA7ComputeContext");
    deviceImpl = ivar_getOffset(class_getInstanceVariable(device, "_impl"));
    telemetry = ivar_getOffset(class_getInstanceVariable(device, "_telemetry"));
    commandImpl = ivar_getOffset(class_getInstanceVariable(command, "_impl"));
    resourceData = ivar_getOffset(class_getInstanceVariable(buffer, "_res"));
    primaryBuffer = class_getInstanceVariable(buffer, "_primaryBuffer");
#if AGX_TARGET_IOGPU
    SEL suballoc = @selector(allocBufferSubDataWithLength:options:alignment:heapIndex:bufferIndex:bufferOffset:);
    class_addMethod(device, suballoc, (IMP)allocBufferSubData,
                    method_getTypeEncoding(class_getInstanceMethod(device, suballoc)));
#endif
    class_addMethod(device, @selector(newBufferWithDescriptor:), (IMP)newBufferWithDescriptor, "@24@0:8@16");
    class_addMethod(buffer, @selector(parentGPUAddress), (IMP)parentGPUAddress, "Q16@0:8");
    class_addMethod(buffer, @selector(parentGPUSize), (IMP)parentGPUSize, "Q16@0:8");
    class_addMethod(device, @selector(newResourceGroupFromResources:count:), (IMP)newResourceGroup, "@32@0:8r^@16Q24");
    class_addMethod(device, @selector(newVisibleFunctionTableWithDescriptor:), (IMP)newVisibleFunctionTable, "@24@0:8@16");
    class_addMethod(command, @selector(encodeCacheHintTag:resourceGroups:count:), (IMP)cacheHint, "v40@0:8Q16r^@24Q32");
    class_addMethod(command, @selector(encodeCacheHintFinalize:resourceGroups:count:), (IMP)cacheHint, "v40@0:8Q16r^@24Q32");

    // Only compute encoders are deferred by the G3 command buffer.
    class_addMethod(command, @selector(commitEncoder),
        class_getMethodImplementation(command, @selector(endEncodingOnPreviousComputeCommandEncoder)), "v16@0:8");
    installResourceStateContext(command);
    SEL wait = @selector(encodeWaitForEvent:value:), timed = @selector(encodeWaitForEvent:value:timeout:);
    SEL signal = @selector(encodeSignalEvent:value:);
    nativeWait = (typeof(nativeWait))class_getMethodImplementation(base, timed);
    nativeSignal = (typeof(nativeSignal))class_getMethodImplementation(base, signal);
    // IOGPU +0xc098 forwards the two-argument wait with timeout 5.
    method_setImplementation(class_getInstanceMethod(command, wait), class_getMethodImplementation(base, wait));
    class_addMethod(command, timed, (IMP)waitForEvent, "v36@0:8@16Q24I32");
    method_setImplementation(class_getInstanceMethod(command, signal), (IMP)signalEvent);
    class_addMethod(compute, @selector(setSubstream:), (IMP)substream, "v20@0:8I16");
    class_addMethod(compute, @selector(signalProgress:), (IMP)substream, "v20@0:8I16");
    class_addMethod(compute, @selector(waitForProgress:), (IMP)substream, "v20@0:8I16");

    SEL dispatch = @selector(dispatchThreads:threadsPerThreadgroup:);
    method_setImplementation(class_getInstanceMethod(compute, dispatch),
                             (IMP)dispatchThreads);
    method_setImplementation(class_getInstanceMethod(objc_getClass("AGXA7SampledComputeContext"), dispatch),
                             (IMP)dispatchThreads);
}
