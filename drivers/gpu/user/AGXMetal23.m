#include "AGXMetalAvailability.h"
#if AGX_TARGET_HAS_METAL23
/* The shared Metal framework owns the public Metal 2.3 entry points. Adapt
 * the retained device and fragment encoder to the changed private ABI. */
#import <Foundation/Foundation.h>
#import <IOSurface/IOSurfaceRef.h>
#import <objc/message.h>
#import <objc/runtime.h>
#include <stdint.h>
#include <string.h>

extern void AGXInstallMPSGraphCompatibility(void);

#if AGX_TARGET_IOGPU
#define AGXCommandEncoder IOGPUMetalCommandEncoder
extern void AGXInstallIOGPU(void);
extern void AGXIOGPUResourceArgs(void *, const void *);
#else
#define AGXCommandEncoder MTLIOAccelCommandEncoder
#endif
@interface AGXCommandEncoder : NSObject
@end

@interface AGXA7FragmentRenderCommandEncoderBase : AGXCommandEncoder
- (NSUInteger)getType;
@end

@implementation AGXA7FragmentRenderCommandEncoderBase
- (NSUInteger)getType { return 4; }
@end

@interface MTLTargetDeviceArchitecture : NSObject
@property(nonatomic) uint32_t cpuType;
@property(nonatomic) uint32_t subType;
@property(nonatomic) uint64_t driverVersion;
@end

typedef struct {
    uint32_t subtype;
    uint32_t reserved;
    const char *name;
} A7TargetInfo;

typedef struct {
    uint64_t subtype;
    uint32_t driverVersion;
    const char *name;
} MetalTargetInfo;

static Class architectureClass;
static ptrdiff_t deviceImplOffset;
static SEL targetInfoSelector;
static const A7TargetInfo *(*legacyTargetInfo)(id, SEL);
static id (*legacyDeviceInit)(id, SEL, uint32_t);
static char targetInfoKey;

#if AGX_TARGET_IOGPU
id AGXWithNativeResourceArgs(void *args, uint32_t size, id (^initialize)(void *, uint32_t))
{
    (void)size;
    uint64_t native[13];
    AGXIOGPUResourceArgs(native, args);
    return initialize(native, sizeof(native));
}
#else
static BOOL wideResourceArgs;

// The native resource ABI inserts one uint64 before the allocation union.
// Driver-specific data follows that union and moves with it.
enum { ResourceUnionOffset = 0x38, ResourceArgsGrowth = sizeof(uint64_t) };

static void expandResourceArgs(void *wide, const void *args, uint32_t size)
{
    memcpy(wide, args, ResourceUnionOffset);
    memset((uint8_t *)wide + ResourceUnionOffset, 0, ResourceArgsGrowth);
    memcpy((uint8_t *)wide + ResourceUnionOffset + ResourceArgsGrowth,
        (const uint8_t *)args + ResourceUnionOffset, size - ResourceUnionOffset);
}

id AGXWithNativeResourceArgs(void *args, uint32_t size, id (^initialize)(void *, uint32_t))
{
    if (!wideResourceArgs) return initialize(args, size);
    _Alignas(uint64_t) uint8_t wide[size + ResourceArgsGrowth];
    expandResourceArgs(wide, args, size);
    id result = initialize(wide, sizeof(wide));
    memcpy(args, wide, ResourceUnionOffset);
    memcpy((uint8_t *)args + ResourceUnionOffset, wide + ResourceUnionOffset + ResourceArgsGrowth,
        size - ResourceUnionOffset);
    return result;
}

#endif

static id initResource(id self, SEL cmd, id device, NSUInteger options, void *args, uint32_t size)
{
    (void)cmd;
    return AGXWithNativeResourceArgs(args, size, ^id(void *wide, uint32_t length) {
        return ((typeof(&initResource))objc_msgSend)(self,
            @selector(initWithDevice:options:args:argsSize:), device, options, wide, length);
    });
}

static id initSurfaceBuffer(id self, SEL cmd, id device, IOSurfaceRef surface, void *args, uint32_t size)
{
    (void)cmd;
    return AGXWithNativeResourceArgs(args, size, ^id(void *wide, uint32_t length) {
        return ((typeof(&initSurfaceBuffer))objc_msgSend)(self,
            @selector(initWithDevice:iosurface:args:argsSize:), device, surface, wide, length);
    });
}

static id initBuffer(id self, SEL cmd, id device, void *pointer, NSUInteger length,
    NSUInteger options, NSUInteger sysMemSize, NSUInteger vidMemSize, void *args, uint32_t size,
    id deallocator)
{
    (void)cmd;
    return AGXWithNativeResourceArgs(args, size, ^id(void *wide, uint32_t wideSize) {
        return ((typeof(&initBuffer))objc_msgSend)(self,
            @selector(initWithDevice:pointer:length:options:sysMemSize:vidMemSize:args:argsSize:deallocator:),
            device, pointer, length, options, sysMemSize, vidMemSize, wide, wideSize, deallocator);
    });
}

#if AGX_TARGET_IOGPU
#define AGXSubBuffer @selector(initWithPrimaryBuffer:heapIndex:bufferIndex:bufferOffset:length:args:argsSize:)
#else
#define AGXSubBuffer @selector(initWithMasterBuffer:heapIndex:bufferIndex:bufferOffset:length:args:argsSize:)
#endif

#if AGX_TARGET_IOGPU
#define AGXSubTexture @selector(initWithPrimaryBuffer:heapIndex:bufferIndex:bufferOffset:length:descriptor:sysMemRowBytes:vidMemSize:vidMemRowBytes:args:argsSize:)
#else
#define AGXSubTexture @selector(initWithMasterBuffer:heapIndex:bufferIndex:bufferOffset:length:descriptor:sysMemRowBytes:vidMemSize:vidMemRowBytes:args:argsSize:)
#endif

static id initSubBuffer(id self, SEL cmd, id master, int16_t heapIndex, int16_t bufferIndex,
    NSUInteger offset, NSUInteger length, void *args, uint32_t size)
{
    (void)cmd;
    return AGXWithNativeResourceArgs(args, size, ^id(void *wide, uint32_t wideSize) {
        return ((typeof(&initSubBuffer))objc_msgSend)(self,
            AGXSubBuffer,
            master, heapIndex, bufferIndex, offset, length, wide, wideSize);
    });
}

static id initTexture(id self, SEL cmd, id device, id desc, NSUInteger sysMemSize, NSUInteger sysMemRowBytes,
    NSUInteger vidMemSize, NSUInteger vidMemRowBytes, void *args, uint32_t size)
{
    (void)cmd;
    return AGXWithNativeResourceArgs(args, size, ^id(void *wide, uint32_t length) {
        return ((typeof(&initTexture))objc_msgSend)(self,
            @selector(initWithDevice:descriptor:sysMemSize:sysMemRowBytes:vidMemSize:vidMemRowBytes:args:argsSize:),
            device, desc, sysMemSize, sysMemRowBytes, vidMemSize, vidMemRowBytes, wide, length);
    });
}

static id initPointerTexture(id self, SEL cmd, id device, id desc, void *pointer, NSUInteger sysMemSize,
    NSUInteger sysMemLength, NSUInteger sysMemRowBytes, void *args, uint32_t size, id deallocator)
{
    (void)cmd;
    return AGXWithNativeResourceArgs(args, size, ^id(void *wide, uint32_t wideSize) {
        return ((typeof(&initPointerTexture))objc_msgSend)(self,
            @selector(initWithDevice:descriptor:sysMemPointer:sysMemSize:sysMemLength:sysMemRowBytes:args:argsSize:deallocator:),
            device, desc, pointer, sysMemSize, sysMemLength, sysMemRowBytes, wide, wideSize, deallocator);
    });
}

static id initSurfaceTexture(id self, SEL cmd, id device, id desc, IOSurfaceRef surface, uint32_t plane,
    uint32_t field, void *args, uint32_t size)
{
    (void)cmd;
    return AGXWithNativeResourceArgs(args, size, ^id(void *wide, uint32_t length) {
        return ((typeof(&initSurfaceTexture))objc_msgSend)(self,
            @selector(initWithDevice:descriptor:iosurface:plane:field:args:argsSize:),
            device, desc, surface, plane, field, wide, length);
    });
}

static id initSubTexture(id self, SEL cmd, id master, int16_t heapIndex, int16_t bufferIndex,
    NSUInteger offset, NSUInteger length, id desc, NSUInteger sysMemRowBytes, NSUInteger vidMemSize,
    NSUInteger vidMemRowBytes, void *args, uint32_t size)
{
    (void)cmd;
    return AGXWithNativeResourceArgs(args, size, ^id(void *wide, uint32_t wideSize) {
        return ((typeof(&initSubTexture))objc_msgSend)(self,
            AGXSubTexture,
            master, heapIndex, bufferIndex, offset, length, desc, sysMemRowBytes, vidMemSize, vidMemRowBytes, wide, wideSize);
    });
}

static id initHeap(id self, SEL cmd, id device, NSUInteger length, NSUInteger options, void *args, uint32_t size)
{
    (void)cmd;
    return AGXWithNativeResourceArgs(args, size, ^id(void *wide, uint32_t wideSize) {
        return ((typeof(&initHeap))objc_msgSend)(self, @selector(initWithDevice:size:options:args:argsSize:),
            device, length, options, wide, wideSize);
    });
}

static id initPool(id self, SEL cmd, id device, Class resourceClass, const void *args, uint32_t size, id options)
{
    (void)cmd;
#if AGX_TARGET_IOGPU
    (void)size;
    uint64_t wide[13];
    AGXIOGPUResourceArgs(wide, args);
#else
    _Alignas(uint64_t) uint8_t wide[size + ResourceArgsGrowth];
    expandResourceArgs(wide, args, size);
#endif
    return ((typeof(&initPool))objc_msgSend)(self,
        @selector(initWithDevice:resourceClass:resourceArgs:resourceArgsSize:options:),
        device, resourceClass, wide, sizeof(wide), options);
}

static void addResourceAdapter(Class cls, SEL selector, IMP implementation)
{
    const char *name = sel_getName(selector);
    const char *argument = strstr(name, "args:");
    if (!argument) argument = strstr(name, "Args:");
    char alias[strlen(name) + 1];
    strcpy(alias, name);
    memcpy(alias + (argument - name), *argument == 'a' ? "a7rg" : "A7rg", 4);
#if AGX_TARGET_IOGPU
    if (selector == AGXSubBuffer || selector == AGXSubTexture) {
        char *primary = alias + strlen("initWith");
        memcpy(primary, "Master", 6);
        memmove(primary + 6, primary + 7, strlen(primary + 7) + 1);
    }
#endif
    Method native = class_getInstanceMethod(cls, selector);
    class_addMethod(cls, sel_registerName(alias), implementation, method_getTypeEncoding(native));
}

static void installResourceAdapters(void)
{
    Class resource = objc_getClass(AGX_METAL_BASE(Resource));
    SEL init = @selector(initWithDevice:options:args:argsSize:);
#if AGX_TARGET_IOGPU
    AGXInstallIOGPU();
#else
    Method native = class_getInstanceMethod(resource, init);
    wideResourceArgs = native && strstr(method_getTypeEncoding(native), "IOAccelNewResourceData=IISSSSQQCCCCIQQQ(");
    if (!wideResourceArgs) return;
#endif

    Class buffer = objc_getClass(AGX_METAL_BASE(Buffer)), texture = objc_getClass(AGX_METAL_BASE(Texture));
    Class heap = objc_getClass(AGX_METAL_BASE(Heap)), pool = objc_getClass(AGX_METAL_BASE(ResourcePool));
    addResourceAdapter(resource, init, (IMP)initResource);
    addResourceAdapter(buffer, @selector(initWithDevice:iosurface:args:argsSize:), (IMP)initSurfaceBuffer);
    addResourceAdapter(buffer, @selector(initWithDevice:pointer:length:options:sysMemSize:vidMemSize:args:argsSize:deallocator:), (IMP)initBuffer);
    addResourceAdapter(buffer, AGXSubBuffer, (IMP)initSubBuffer);
    addResourceAdapter(texture, @selector(initWithDevice:descriptor:sysMemSize:sysMemRowBytes:vidMemSize:vidMemRowBytes:args:argsSize:), (IMP)initTexture);
    addResourceAdapter(texture, @selector(initWithDevice:descriptor:sysMemPointer:sysMemSize:sysMemLength:sysMemRowBytes:args:argsSize:deallocator:), (IMP)initPointerTexture);
    addResourceAdapter(texture, @selector(initWithDevice:descriptor:iosurface:plane:field:args:argsSize:), (IMP)initSurfaceTexture);
    addResourceAdapter(texture, AGXSubTexture, (IMP)initSubTexture);
    addResourceAdapter(heap, @selector(initWithDevice:size:options:args:argsSize:), (IMP)initHeap);
    addResourceAdapter(pool, @selector(initWithDevice:resourceClass:resourceArgs:resourceArgsSize:options:), (IMP)initPool);
}

static id initDevice(id self, SEL cmd, uint32_t port)
{
    self = legacyDeviceInit(self, cmd, port);
    if (self) {
        const A7TargetInfo *target = legacyTargetInfo(self, targetInfoSelector);
        MetalTargetInfo wide = { .subtype = target->subtype, .name = target->name };
        NSData *info = [[NSData alloc] initWithBytes:&wide length:sizeof(wide)];
        objc_setAssociatedObject(self, &targetInfoKey, info, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [info release];
    }
    return self;
}

static const MetalTargetInfo *targetDeviceInfo(id device, SEL cmd)
{
    (void)cmd;
    return [objc_getAssociatedObject(device, &targetInfoKey) bytes];
}

static id targetDeviceArchitecture(id device, SEL cmd)
{
    (void)cmd;
    const MetalTargetInfo *target = targetDeviceInfo(device, targetInfoSelector);
    MTLTargetDeviceArchitecture *architecture = [architectureClass new];
    architecture.cpuType = 0x01000013; // Metal GPU Mach-O CPU type.
    architecture.subType = (uint32_t)target->subtype;
    architecture.driverVersion = target->driverVersion;
    return [architecture autorelease];
}

static id compiler(id device, SEL cmd)
{
    (void)cmd;
    const uint8_t *impl = *(const uint8_t **)((const uint8_t *)device + deviceImplOffset);
    // The G3 device stores its Compiler at +0x208. The first field is the
    // native MTLCompiler created by the retained device's setup routine.
    const id *owner = *(const id *const *)(impl + 0x208);
    return *owner;
}

void AGXInstallMetal23(void)
{
    AGXInstallMPSGraphCompatibility();
    installResourceAdapters();
    Class device = objc_getClass("AGXA7Device");
    Class frameworkDevice = class_getSuperclass(device);
    Method nativeCompiler = class_getInstanceMethod(frameworkDevice, @selector(compiler));
    if (nativeCompiler && !class_getInstanceMethod(frameworkDevice, @selector(registerCompiler:))) {
        deviceImplOffset = ivar_getOffset(class_getInstanceVariable(device, "_impl"));
        class_addMethod(device, @selector(compiler), (IMP)compiler,
                        method_getTypeEncoding(nativeCompiler));
    }

    targetInfoSelector = @selector(targetDeviceInfo);
    Method nativeInfo = class_getInstanceMethod(frameworkDevice, targetInfoSelector);
    Method donorInfo = class_getInstanceMethod(device, targetInfoSelector);
    Method nativeArchitecture = class_getInstanceMethod(frameworkDevice,
        @selector(targetDeviceArchitecture));
    architectureClass = objc_getClass("MTLTargetDeviceArchitecture");
    if (!nativeInfo || !nativeArchitecture || !architectureClass ||
        !strstr(method_getTypeEncoding(nativeInfo), "MTLTargetDeviceArch=QI*") ||
        !strstr(method_getTypeEncoding(donorInfo), "MTLTargetDeviceArch=II*"))
        return;
    legacyTargetInfo = (const A7TargetInfo *(*)(id, SEL))method_setImplementation(donorInfo,
        (IMP)targetDeviceInfo);
    Method init = class_getInstanceMethod(device, @selector(initWithAcceleratorPort:));
    legacyDeviceInit = (id (*)(id, SEL, uint32_t))method_setImplementation(init, (IMP)initDevice);
    class_addMethod(device, @selector(targetDeviceArchitecture), (IMP)targetDeviceArchitecture,
                    method_getTypeEncoding(nativeArchitecture));
}
#endif
