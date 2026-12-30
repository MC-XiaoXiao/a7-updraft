#include "AGXMetalAvailability.h"
#if AGX_TARGET_HAS_METAL23
#import <Metal/Metal.h>
#import <objc/message.h>
#import <objc/runtime.h>
#include <dlfcn.h>
#include <mach-o/getsect.h>
#include <stdatomic.h>
#include <stdint.h>

static BOOL (*nativeSupportsFamily)(id, SEL, MTLGPUFamily);
static uintptr_t metalTextStart;
static unsigned long metalTextSize;
static _Atomic uintptr_t mpsApple2Return;
static __thread id computeLinkedFunctions;
static uintptr_t computeCompileReturn;
static IMP nativeCompute, nativeComputeAsync, nativeComputeOptions, nativeComputeOptionsAsync;
static IMP nativeCompileFunction, nativeCompileLinkedFunction;
static SEL compileLinkedSelector;

static id newCompute(id device, SEL selector, id descriptor, id *error)
{
    id previous = computeLinkedFunctions;
    computeLinkedFunctions = [descriptor linkedFunctions];
    id result = ((id (*)(id,SEL,id,id *))nativeCompute)(device,selector,descriptor,error);
    computeLinkedFunctions = previous;
    return result;
}

static void newComputeAsync(id device, SEL selector, id descriptor, id completion)
{
    id previous = computeLinkedFunctions;
    computeLinkedFunctions = [descriptor linkedFunctions];
    ((void (*)(id,SEL,id,id))nativeComputeAsync)(device,selector,descriptor,completion);
    computeLinkedFunctions = previous;
}

static id newComputeOptions(id device, SEL selector, id descriptor, NSUInteger options,
                           id *reflection, id *error)
{
    id previous = computeLinkedFunctions;
    computeLinkedFunctions = [descriptor linkedFunctions];
    id result = ((id (*)(id,SEL,id,NSUInteger,id *,id *))nativeComputeOptions)(
        device,selector,descriptor,options,reflection,error);
    computeLinkedFunctions = previous;
    return result;
}

static void newComputeOptionsAsync(id device, SEL selector, id descriptor, NSUInteger options,
                                  id completion)
{
    id previous = computeLinkedFunctions;
    computeLinkedFunctions = [descriptor linkedFunctions];
    ((void (*)(id,SEL,id,NSUInteger,id))nativeComputeOptionsAsync)(
        device,selector,descriptor,options,completion);
    computeLinkedFunctions = previous;
}

static void compileFunction(id compiler, SEL selector, id function, id frameworkData,
                            id driverKeyData, NSUInteger options, id pipelineCache,
                            BOOL sync, id completion)
{
    id linked = computeLinkedFunctions;
    uintptr_t caller = (uintptr_t)__builtin_return_address(0);
    if (linked && caller == computeCompileReturn) {
        id visible = ((id (*)(id,SEL))objc_msgSend)(linked,@selector(functions));
        id private = ((id (*)(id,SEL))objc_msgSend)(linked,@selector(privateFunctions));
        // The native A8 compute factory passes no visible-function groups.
        ((void (*)(id,SEL,id,id,id,id,id,id,NSUInteger,id,BOOL,id))nativeCompileLinkedFunction)(
            compiler,compileLinkedSelector,function,visible,private,nil,frameworkData,
            driverKeyData,options,pipelineCache,sync,completion);
        return;
    }
    ((void (*)(id,SEL,id,id,id,NSUInteger,id,BOOL,id))nativeCompileFunction)(
        compiler,selector,function,frameworkData,driverKeyData,options,pipelineCache,sync,completion);
}

static BOOL supportsMPSFamily(id device, SEL selector, MTLGPUFamily family)
{
#if AGX_TARGET_IOGPU
    // 20H392 CoreImage uses supportsFamily: exclusively. Share the hook so
    // the MPS caller address remains the actual return PC.
    extern void agx_a7_install_coreimage_compatibility(void);
    if (family == MTLGPUFamilyApple1 || family == MTLGPUFamilyApple2)
        agx_a7_install_coreimage_compatibility();
#endif
    if (family == MTLGPUFamilyApple2) {
        uintptr_t caller = (uintptr_t)__builtin_return_address(0);
        // Metal's own capability queries cannot be the MPSCore factory gate.
        if (caller - metalTextStart < metalTextSize)
            return nativeSupportsFamily(device, selector, family);
        uintptr_t target = atomic_load_explicit(&mpsApple2Return, memory_order_relaxed);
        if (!target) {
            const char *path = "/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/MPSCore";
            void *core = dlopen(path, RTLD_LAZY | RTLD_LOCAL | RTLD_NOLOAD);
            if (core) {
                void *factory = dlsym(core,
                    "_ZN9MPSDevice12GetMPSDeviceEPU19objcproto9MTLDevice11objc_object");
                dlclose(core);
                // The lowest family query selects the native A8 implementation.
#if AGX_TARGET_IOS17
                // 21H16 GetMPSDevice +0xb44 loads Apple2 before supportsFamily:.
                const uintptr_t apple2Return = 0xb4c;
#elif AGX_TARGET_IOGPU
                // 20H392 GetMPSDevice + 0x3c0 loads Apple2, then calls supportsFamily:.
                const uintptr_t apple2Return = 0x3c8;
#elif AGX_TARGET_HAS_METAL24
                const uintptr_t apple2Return = 0x518;
#else
                const uintptr_t apple2Return = 0x3e0;
#endif
                if (factory) {
                    target = (uintptr_t)factory + apple2Return;
                    atomic_store_explicit(&mpsApple2Return, target, memory_order_relaxed);
                }
            }
        }
        if (target && caller == target) return YES;
    }
    return nativeSupportsFamily(device, selector, family);
}

void AGXInstallMPSGraphCompatibility(void)
{
    Dl_info metal;
    if (dladdr((const void *)MTLCreateSystemDefaultDevice, &metal))
        metalTextStart = (uintptr_t)getsectiondata(metal.dli_fbase, "__TEXT", "__text", &metalTextSize);
    Class device = objc_getClass("AGXA7Device");
    SEL selector = @selector(supportsFamily:);
    Method method = class_getInstanceMethod(device, selector);
    nativeSupportsFamily = (void *)method_getImplementation(method);
    class_replaceMethod(device, selector, (IMP)supportsMPSFamily,
                        method_getTypeEncoding(method));

    // All four retained factories enter the same synchronous preparation
    // routine. The compiler request captures its arrays before any deferred
    // completion. Restore the caller's scope immediately after preparation.
    method = class_getInstanceMethod(device,@selector(newComputePipelineStateWithDescriptor:error:));
    computeCompileReturn = (uintptr_t)method_getImplementation(method) + 0x77e0;
    nativeCompute = method_setImplementation(method,(IMP)newCompute);
    nativeComputeAsync = method_setImplementation(class_getInstanceMethod(device,
        @selector(newComputePipelineStateWithDescriptor:completionHandler:)),(IMP)newComputeAsync);
    nativeComputeOptions = method_setImplementation(class_getInstanceMethod(device,
        @selector(newComputePipelineStateWithDescriptor:options:reflection:error:)),(IMP)newComputeOptions);
    nativeComputeOptionsAsync = method_setImplementation(class_getInstanceMethod(device,
        @selector(newComputePipelineStateWithDescriptor:options:completionHandler:)),(IMP)newComputeOptionsAsync);

    Class compiler = objc_getClass("MTLCompiler");
    compileLinkedSelector = sel_registerName(
        "compileFunction:visibleFunctions:privateVisibleFunctions:visibleFunctionGroups:frameworkData:driverKeyData:options:pipelineCache:sync:completionHandler:");
    nativeCompileLinkedFunction = method_getImplementation(
        class_getInstanceMethod(compiler,compileLinkedSelector));
    nativeCompileFunction = method_setImplementation(class_getInstanceMethod(compiler,
        @selector(compileFunction:frameworkData:driverKeyData:options:pipelineCache:sync:completionHandler:)),
        (IMP)compileFunction);
}
#endif
