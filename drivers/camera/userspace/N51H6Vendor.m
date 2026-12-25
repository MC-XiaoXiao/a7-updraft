// BWFigCaptureDeviceVendor keeps its original lifecycle and notifications.
// Its initializer stores the supplied (allocator, options, deviceOut) factory.
#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#include <dlfcn.h>
#include "N51H6CaptureAdapter.h"

typedef int32_t (*DeviceCreate)(CFAllocatorRef, CFDictionaryRef, CFTypeRef *);
static id (*nativeInit)(id, SEL, DeviceCreate);

static id initVendor(id object, SEL selector, DeviceCreate create)
{
    (void)create;
    return nativeInit(object, selector, N51H6CaptureDeviceCreate);
}

__attribute__((constructor)) static void installCaptureVendor(void)
{
    Class vendor = objc_getClass("BWFigCaptureDeviceVendor");
    if (vendor == Nil) {
        dlopen("/System/Library/PrivateFrameworks/CMCapture.framework/CMCapture", RTLD_NOW | RTLD_GLOBAL);
        vendor = objc_getClass("BWFigCaptureDeviceVendor");
    }
    Method method = class_getInstanceMethod(vendor,
        sel_registerName("initWithDeviceCreateFunction:"));
    nativeInit = (id (*)(id, SEL, DeviceCreate))method_setImplementation(method, (IMP)initVendor);
}
