/* Keep MobileIcons' native CoreImage scaler and cache eviction machinery.
 * The 17H35 LICacheClearScheduler initializer retains its object argument,
 * but leaves _object nil. Repair that missing initialization only for an
 * actual CIContext in a process that has loaded the A7 Metal device.
 * No image processing or GPU capability reporting is replaced here.
 */
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <objc/message.h>
#import <objc/runtime.h>
#include <stdatomic.h>
#include "AGXMetalAvailability.h"
#include <stdlib.h>
#include <string.h>

static IMP originalSchedulerInit;
#if !AGX_TARGET_IOGPU
static IMP originalFeatureSet;
#endif
static IMP originalGLFactory;
static IMP nativeMetalFactory;
static SEL metalFactorySelector;
static Ivar schedulerObject;
static atomic_int schedulerInstalled;
#if !AGX_TARGET_IOGPU
static atomic_bool featureHookInstalled;
#endif
static atomic_int contextFactoryInstalled;

static void *defaultContextFactory(id self, SEL command, NSDictionary *options)
{
    id requestedMetal = [options objectForKey:@"kCIContextUseMetalRenderer"];
    const char *enabled = getenv("CI_ENABLE_METAL_GPU");
    if ((requestedMetal && ![requestedMetal boolValue]) ||
        [[options objectForKey:@"software_renderer"] boolValue] ||
        (enabled && !atoi(enabled)))
        return ((void *(*)(id,SEL,id))originalGLFactory)(self,command,options);
    id<MTLDevice> device = MTLCreateSystemDefaultDevice();
    BOOL a7 = [device isKindOfClass:objc_getClass("AGXA7Device")];
    void *context = NULL;
    if (a7)
        context = ((void *(*)(id,SEL,id,id))nativeMetalFactory)(
            self,metalFactorySelector,device,options);
    [device release];
    if (a7) return context;
    return ((void *(*)(id,SEL,id))originalGLFactory)(self,command,options);
}

static void installContextFactory(void)
{
    if (atomic_load(&contextFactoryInstalled)) return;
    Class context = objc_getClass("CIContext");
    const char *image = context ? class_getImageName(context) : NULL;
    if (!image || !strstr(image,"/CoreImage.framework/CoreImage")) return;
    SEL gl = sel_registerName("internalGLContextWithOptions:");
    SEL metal = sel_registerName("internalContextWithMTLDevice:options:");
    Method glMethod = class_getClassMethod(context,gl);
    Method metalMethod = class_getClassMethod(context,metal);
    if (!glMethod || !metalMethod || method_getNumberOfArguments(glMethod) != 3 ||
        method_getNumberOfArguments(metalMethod) != 4) return;
    char type[16];
    method_getReturnType(glMethod,type,sizeof(type));
    if (type[0] != '^') return;
    method_getReturnType(metalMethod,type,sizeof(type));
    if (type[0] != '^') return;
    int expected = 0;
    if (!atomic_compare_exchange_strong(&contextFactoryInstalled,&expected,-1)) return;
    originalGLFactory = method_getImplementation(glMethod);
    nativeMetalFactory = method_getImplementation(metalMethod);
    metalFactorySelector = metal;
    class_replaceMethod(object_getClass(context),gl,(IMP)defaultContextFactory,
                        method_getTypeEncoding(glMethod));
    atomic_store(&contextFactoryInstalled,1);
}

static id initScheduler(id self, SEL command, id object, double delay,
                        BOOL holdTransaction, id clearHandler)
{
    id result = ((id (*)(id,SEL,id,double,BOOL,id))originalSchedulerInit)(
        self,command,object,delay,holdTransaction,clearHandler);
    Class context = objc_getClass("CIContext");
    if (result && context && [object isKindOfClass:context] &&
        !object_getIvar(result,schedulerObject)) {
        // KVC performs the native strong-ivar assignment. The original
        // destructor and timer/memory-pressure handlers retain ownership.
        [result setValue:object forKey:@"object"];
    }
    return result; // Preserve the initializer's retained return convention.
}

static void installScheduler(void)
{
    if (atomic_load(&schedulerInstalled) || !objc_getClass("AGXA7Device")) return;
    Class scheduler = objc_getClass("LICacheClearScheduler");
    const char *image = scheduler ? class_getImageName(scheduler) : NULL;
    if (!image || !strstr(image,"/MobileIcons.framework/MobileIcons")) return;
    Ivar object = class_getInstanceVariable(scheduler,"_object");
    SEL selector = sel_registerName("initWithObject:delay:holdTransaction:clearHandler:");
    Method method = class_getInstanceMethod(scheduler,selector);
    if (!object || ivar_getTypeEncoding(object)[0] != '@' || !method ||
        method_getNumberOfArguments(method) != 6) return;
    char type[16];
    method_getReturnType(method,type,sizeof(type));
    if (type[0] != '@') return;
    const char expected[] = {'@',':','@','d','B','@'};
    for (unsigned i=0; i<sizeof(expected); ++i) {
        method_getArgumentType(method,i,type,sizeof(type));
        if (type[0] != expected[i]) return;
    }
    int expectedState = 0;
    if (!atomic_compare_exchange_strong(&schedulerInstalled,&expectedState,-1)) return;
    schedulerObject = object;
    originalSchedulerInit = method_getImplementation(method);
    method_setImplementation(method,(IMP)initScheduler);
    atomic_store(&schedulerInstalled,1);
}

#if !AGX_TARGET_IOGPU
static BOOL supportsFeatureSet(id self, SEL command, MTLFeatureSet feature)
{
    BOOL supported = ((BOOL (*)(id,SEL,MTLFeatureSet))originalFeatureSet)(self,command,feature);
    // CoreImage queries this before constructing its Metal context. Recheck
    // here to cover MobileIcons loaded after the A7 plugin. Image-load
    // callbacks run before ObjC class registration or under its runtime lock.
    if ((supported && feature == MTLFeatureSet_iOS_GPUFamily1_v1) ||
        feature == MTLFeatureSet_iOS_GPUFamily2_v1) {
        installContextFactory();
        installScheduler();
    }
    return supported;
}

#endif

void agx_a7_install_coreimage_compatibility(void)
{
#if !AGX_TARGET_IOGPU
    Class device = objc_getClass("AGXA7Device");
    Method method = class_getInstanceMethod(device,sel_registerName("supportsFeatureSet:"));
    if (!method) return;
    bool expected = false;
    if (atomic_compare_exchange_strong(&featureHookInstalled,&expected,true)) {
        originalFeatureSet = method_getImplementation(method);
        class_replaceMethod(device,sel_registerName("supportsFeatureSet:"),
                            (IMP)supportsFeatureSet,method_getTypeEncoding(method));
    }
#endif
    installContextFactory();
    installScheduler();
}
