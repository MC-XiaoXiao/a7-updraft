/* 17H35 entry points for GPU family Apple1, using the 16H88 G3 objects. */
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <IOSurface/IOSurfaceRef.h>
#import <objc/message.h>
#import <objc/runtime.h>
#include "AGXMetalAvailability.h"
#include <stdlib.h>
#include <string.h>

extern void AGXInstallTextureBridge(void);
#if AGX_TARGET_HAS_METAL23
extern id AGXWithNativeResourceArgs(void *, uint32_t, id (^)(void *, uint32_t));
#endif
extern const CFStringRef kIOSurfaceCreationProperties;
extern void MTLResourceListAddResource(void *list, id resource);
#if AGX_TARGET_IOGPU
extern int IOGPUResourceListAddResource(void *list, void *resource, unsigned flags);
#else
extern int IOAccelResourceListAddResource(void *list, void *resource, unsigned flags);
#endif

@interface NSObject (AGXMetal22Private)
- (id)initWithDevice:(id)device descriptor:(id)desc isHeapOrBufferBacked:(BOOL)backed;
- (NSUInteger)size;
- (NSUInteger)compressionMode;
- (void)setCompressionMode:(NSUInteger)mode;
- (BOOL)validateWithDevice:(id)device;
- (BOOL)initImplWithDevice:(id)device Descriptor:(id)desc iosurface:(IOSurfaceRef)surface
    plane:(NSUInteger)plane buffer:(id)buffer bytesPerRow:(NSUInteger)pitch
    allowNPOT:(BOOL)allow sparsePageSize:(NSUInteger)page requiredCompressionMode:(NSUInteger)mode;
- (void)initNewTextureData:(void *)args;
- (void)updateBindDataWithAddresses:(void *)cpu gpuVirtualAddress:(uint64_t)gpu
    shouldInitMetadata:(BOOL)initialize;
- (void)finalizeTextureCreation;
- (id)newSubResourceAtOffset:(NSUInteger)offset withLength:(NSUInteger)length
    alignment:(NSUInteger)alignment options:(NSUInteger)options;
@end

static ptrdiff_t resourceIvar, heapResourceIvar, renderImplIvar;
static ptrdiff_t indirectImplIvar;
static IMP iosurfaceFactory, textureBaseInit, heapInit, heapBaseInit, autoSubResource;

/* 16H88 0x1a15fa6e0 uses the G3 index tree and vendor CPU pointer.
 * 17H35 0x1b6b87d28 calls abort on a missing key. */
static uint64_t uniqueIdentifierForPipeline(id layout, SEL command, NSUInteger index,
                                            id buffer, NSUInteger offset)
{
    (void)command;
    uint8_t *impl = *(uint8_t **)((uint8_t *)layout + indirectImplIvar);
    uint8_t *node = *(uint8_t **)(impl + 0x78);
    while (node) {
        uint32_t key = *(uint32_t *)(node + 0x1c);
        if (key == (uint32_t)index) {
            uint8_t *base = *(uint8_t **)((uint8_t *)buffer + resourceIvar + 0x10);
            uint64_t identifier;
            memcpy(&identifier, base + offset + *(uint32_t *)(node + 0x20), sizeof identifier);
            return identifier;
        }
        node = ((uint8_t **)node)[key < (uint32_t)index];
    }
    abort();
}

/* The donor allocators call back on the actual heap. Keep its identity in the
 * resource and pass the explicit offset to the 17H35 parent allocator. */
typedef struct {
    id heap;
    NSUInteger offset;
} Placement;
static _Thread_local Placement placement;
static _Thread_local MTLHeapDescriptor *creatingHeap;

static id initHeap(id self, SEL cmd, id device, MTLHeapDescriptor *descriptor)
{
    MTLHeapDescriptor *saved = creatingHeap;
    creatingHeap = descriptor;
    @try { return ((id (*)(id, SEL, id, id))heapInit)(self, cmd, device, descriptor); }
    @finally { creatingHeap = saved; }
}

/* Use the stock 17H35 flags at 0x1b6b6da94 and the original G3 allocation
 * payload. The legacy super initializer redispatches here with a nil desc. */
static id initHeapBase(id self, SEL cmd, id device, NSUInteger size, NSUInteger options,
                       void *args, uint32_t length, MTLHeapDescriptor *desc)
{
    if (!desc) desc = creatingHeap;
    options = (options & ~MTLResourceHazardTrackingModeMask) |
        ((desc.hazardTrackingMode << MTLResourceHazardTrackingModeShift) & MTLResourceHazardTrackingModeMask);
    return ((id (*)(id, SEL, id, NSUInteger, NSUInteger, void *, uint32_t, id))heapBaseInit)(
        self, cmd, device, size, options, args, length, desc);
}

static id placeBuffer(id<MTLHeap> heap, SEL cmd, NSUInteger length,
                      MTLResourceOptions options, NSUInteger offset)
{
    (void)cmd;
    Placement saved = placement;
    placement = (Placement){heap, offset};
    @try { return [heap newBufferWithLength:length options:options]; }
    @finally { placement = saved; }
}

static id placeTexture(id<MTLHeap> heap, SEL cmd, MTLTextureDescriptor *descriptor, NSUInteger offset)
{
    (void)cmd;
    Placement saved = placement;
    placement = (Placement){heap, offset};
    @try { return [heap newTextureWithDescriptor:descriptor]; }
    @finally { placement = saved; }
}

static id allocateSubResource(id heap, SEL cmd, NSUInteger length, NSUInteger alignment,
                              NSUInteger options, NSUInteger *offset)
{
    if (placement.heap != heap)
        return ((id (*)(id, SEL, NSUInteger, NSUInteger, NSUInteger, NSUInteger *))autoSubResource)(
            heap, cmd, length, alignment, options, offset);
    *offset = placement.offset;
    return [heap newSubResourceAtOffset:*offset withLength:length alignment:alignment options:options];
}

/* 17H35 AGXA8Device 0x1b6b74e54. Metal adds the device and descriptor
 * fields and creates the shareable IOSurface around this G3 layout. */
static id copySharedProperties(id device, SEL cmd, MTLTextureDescriptor *descriptor)
{
    (void)cmd;
    id layout = [[objc_getClass("AGXTextureLayout") alloc] initWithDevice:device
        descriptor:descriptor isHeapOrBufferBacked:NO];
    NSMutableDictionary *properties = [[NSMutableDictionary alloc] init];
    properties[(id)kIOSurfaceAllocSize] = @([layout size]);
    properties[@"kAGXCompressionMode"] = @([descriptor compressionMode]);
    [layout release];
    return properties;
}

static id newSurfaceTexture(id device, SEL cmd, MTLTextureDescriptor *descriptor,
                            IOSurfaceRef surface, NSUInteger plane)
{
    NSDictionary *properties = (id)IOSurfaceCopyValue(surface, kIOSurfaceCreationProperties);
    NSNumber *mode = properties[@"kAGXCompressionMode"];
    if (!mode) {
        [properties release];
        return ((id (*)(id, SEL, id, IOSurfaceRef, NSUInteger))iosurfaceFactory)(
            device, cmd, descriptor, surface, plane);
    }
    [descriptor setCompressionMode:mode.unsignedIntegerValue];
    [properties release];
    id texture = [objc_getClass("AGXA7Texture") alloc];
    if (![descriptor validateWithDevice:device] ||
        ![texture initImplWithDevice:device Descriptor:descriptor iosurface:NULL plane:0 buffer:nil
            bytesPerRow:0 allowNPOT:YES sparsePageSize:0 requiredCompressionMode:0]) {
        [texture release];
        return nil;
    }
    uint64_t args[14] = {0};
    [texture initNewTextureData:args];
    SEL init = @selector(initWithDevice:descriptor:iosurface:plane:field:args:argsSize:);
#if AGX_TARGET_HAS_METAL23
    texture = AGXWithNativeResourceArgs(args, sizeof args, ^id(void *native, uint32_t size) {
        return ((id (*)(id, SEL, id, id, IOSurfaceRef, unsigned, unsigned, void *, unsigned))
            textureBaseInit)(texture, init, device, descriptor, surface, 0, 0, native, size);
    });
#else
    texture = ((id (*)(id, SEL, id, id, IOSurfaceRef, unsigned, unsigned, void *, unsigned))
        textureBaseInit)(texture, init, device, descriptor, surface, 0, 0, args, sizeof args);
#endif
    if (texture) {
        uint64_t gpu = *(uint64_t *)((uint8_t *)texture + resourceIvar + 0x48);
        [texture updateBindDataWithAddresses:IOSurfaceGetBaseAddressOfPlane(surface, 0)
            gpuVirtualAddress:gpu shouldInitMetadata:NO];
        [texture finalizeTextureCreation];
    }
    return texture;
}

/* 17H35 0x1b6b980f4..0x1b6b9813c. A fragment write orders prior vertex
 * accesses, so only vertex-only writes carry the separate TA write bit. */
static unsigned resourceFlags(MTLResourceUsage usage, MTLRenderStages stages)
{
    BOOL vertex = (stages & MTLRenderStageVertex) != 0;
    BOOL fragment = (stages & MTLRenderStageFragment) != 0;
    // Preserve bit 2 (sample) from encoders linked against pre-16 SDKs.
    BOOL access = (usage & (MTLResourceUsageRead | MTLResourceUsageWrite | (1u << 2))) != 0;
    BOOL write = (usage & MTLResourceUsageWrite) != 0;
    return (vertex && access) | ((vertex && !fragment && write) << 1) |
        ((fragment && access) << 2) | ((fragment && write) << 3);
}

static void reference(id encoder, id object, id resource, unsigned flags)
{
    uint8_t *impl = *(uint8_t **)((uint8_t *)encoder + renderImplIvar);
    void *retained = *(void **)(impl + 0x268);
    if (retained) MTLResourceListAddResource(retained, object);
    void *list = *(void **)(impl + 0x278);
#if AGX_TARGET_IOGPU
    IOGPUResourceListAddResource(list, (uint8_t *)resource + resourceIvar + 0x20, flags);
#else
    int slot = IOAccelResourceListAddResource(list, (uint8_t *)resource + resourceIvar + 0x20, flags);
    if (slot < 0) return;
    /* IOAccel merges declarations by resource ID, including heap aliases.
     * Its return value is (group << 3) | entry. Canonicalize two graphics
     * writers like a single 17H35 useResource:usage:stages: declaration:
     * a vertex dependency and a final fragment writer. Both stock kernels
     * reject a group entry with two writer bits (17H35 0xfffffff00687ea30). */
    uint8_t *groups = *(uint8_t **)((uint8_t *)list + 0x200);
    uint16_t *access = (uint16_t *)(groups + 88 * (unsigned)(slot >> 3) + 72) + (slot & 7);
    if ((*access & 10) == 10) *access &= ~2u;
#endif
}

static void useResource(id encoder, SEL cmd, id resource, MTLResourceUsage usage, MTLRenderStages stages)
{
    (void)cmd;
    if (resource) reference(encoder, resource, resource, resourceFlags(usage, stages));
}

static void useResources(id encoder, SEL cmd, const id *resources, NSUInteger count,
                         MTLResourceUsage usage, MTLRenderStages stages)
{
    for (NSUInteger i = 0; i < count; ++i) useResource(encoder, cmd, resources[i], usage, stages);
}

static void useHeap(id encoder, SEL cmd, id heap, MTLRenderStages stages)
{
    (void)cmd;
    if (!heap) return;
    unsigned flags = (stages & MTLRenderStageVertex ? 3u : 0) |
                     (stages & MTLRenderStageFragment ? 12u : 0);
    reference(encoder, heap, *(id *)((uint8_t *)heap + heapResourceIvar), flags);
}

static void useHeaps(id encoder, SEL cmd, const id *heaps, NSUInteger count, MTLRenderStages stages)
{
    for (NSUInteger i = 0; i < count; ++i) useHeap(encoder, cmd, heaps[i], stages);
}

static NSUInteger textureTail(id self, SEL cmd)
{
    (void)self; (void)cmd;
    return 0;  /* 17H35 non-sparse AGXA8Texture 0x1b6b30bbc/0x1b6b30bc4. */
}

/* The parent accepts count 1 for every family. The A7 has one viewport
 * and one render-target layer, so its only valid mapping is the identity. */
static IMP baseAmplification;
static void setAmplification(id encoder, SEL cmd, NSUInteger count,
                             const MTLVertexAmplificationViewMapping *mappings)
{
    if (count == 1 && (!mappings ||
        (!mappings->viewportArrayIndexOffset && !mappings->renderTargetArrayIndexOffset))) return;
    ((void (*)(id, SEL, NSUInteger, const MTLVertexAmplificationViewMapping *))
        baseAmplification)(encoder, cmd, count, mappings);
}

static void overrideInherited(Class cls, SEL selector, IMP implementation)
{
    Method inherited = class_getInstanceMethod(class_getSuperclass(cls), selector);
    class_addMethod(cls, selector, implementation, method_getTypeEncoding(inherited));
}

void AGXInstallMetal22(void)
{
    AGXInstallTextureBridge();
    Class device = objc_getClass("AGXA7Device");
    Class heap = objc_getClass("AGXA7Heap");
    Class render = objc_getClass("AGXA7RenderContext");
    Class texture = objc_getClass("AGXA7Texture");
    resourceIvar = ivar_getOffset(class_getInstanceVariable(objc_getClass(AGX_METAL_BASE(Resource)), "_res"));
    heapResourceIvar = ivar_getOffset(class_getInstanceVariable(heap, "_resource"));
    renderImplIvar = ivar_getOffset(class_getInstanceVariable(render, "_impl"));
    Class indirect = objc_getClass("AGXA7IndirectArgumentBufferLayout");
    indirectImplIvar = ivar_getOffset(class_getInstanceVariable(indirect, "_impl"));
    class_addMethod(indirect, @selector(uniqueIdentifierForRenderPipelineAtIndex:inIndirectArgumentBuffer:atOffset:),
        (IMP)uniqueIdentifierForPipeline, "Q40@0:8Q16@24Q32");
    class_addMethod(device, @selector(copyIOSurfaceSharedTextureProperties:), (IMP)copySharedProperties, "@24@0:8@16");
    iosurfaceFactory = method_setImplementation(class_getInstanceMethod(device,
        @selector(newTextureWithDescriptor:iosurface:plane:)), (IMP)newSurfaceTexture);
    textureBaseInit = class_getMethodImplementation(objc_getClass(AGX_METAL_BASE(Texture)),
        @selector(initWithDevice:descriptor:iosurface:plane:field:args:argsSize:));
    class_addMethod(texture, @selector(firstMipmapInTail), (IMP)textureTail, "Q16@0:8");
    class_addMethod(texture, @selector(tailSizeInBytes), (IMP)textureTail, "Q16@0:8");

    heapInit = method_setImplementation(class_getInstanceMethod(heap,
        @selector(initWithDevice:descriptor:)), (IMP)initHeap);
    SEL baseInit = @selector(initWithDevice:size:options:args:argsSize:desc:);
    heapBaseInit = class_getMethodImplementation(class_getSuperclass(heap), baseInit);
    overrideInherited(heap, baseInit, (IMP)initHeapBase);
    SEL allocate = @selector(newSubResourceWithLength:alignment:options:offset:);
    autoSubResource = class_getMethodImplementation(class_getSuperclass(heap), allocate);
    overrideInherited(heap, allocate, (IMP)allocateSubResource);
    overrideInherited(heap, @selector(newBufferWithLength:options:atOffset:), (IMP)placeBuffer);
    overrideInherited(heap, @selector(newTextureWithDescriptor:atOffset:), (IMP)placeTexture);
    overrideInherited(render, @selector(useResource:usage:stages:), (IMP)useResource);
    overrideInherited(render, @selector(useResources:count:usage:stages:), (IMP)useResources);
    overrideInherited(render, @selector(useHeap:stages:), (IMP)useHeap);
    overrideInherited(render, @selector(useHeaps:count:stages:), (IMP)useHeaps);
    SEL amplification = @selector(setVertexAmplificationCount:viewMappings:);
    baseAmplification = class_getMethodImplementation(class_getSuperclass(render), amplification);
    overrideInherited(render, amplification, (IMP)setAmplification);
}
