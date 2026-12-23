#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#include <stdlib.h>
#include <string.h>
#include <sys/sysctl.h>

typedef NSArray<NSString *> *(*DeviceList)(id, SEL);
static DeviceList nativeHomeScreenLowDevices;
static DeviceList nativeAnimatedBlurMediumDevices;
static DeviceList nativeFeatherBlurMediumDevices;

static BOOL sysctlEquals(const char *name, const char *expected)
{
    char value[64];
    size_t size = sizeof(value);
    return sysctlbyname(name, value, &size, NULL, 0) == 0 && strcmp(value, expected) == 0;
}

static NSArray<NSString *> *devicesWithJ85m(NSArray<NSString *> *devices)
{
    if ([devices containsObject:@"iPad4,7"])
        return devices;
    return [devices arrayByAddingObject:@"iPad4,7"];
}

static NSArray<NSString *> *homeScreenLowDevices(id device, SEL selector)
{
    return devicesWithJ85m(nativeHomeScreenLowDevices(device, selector));
}

static NSArray<NSString *> *animatedBlurMediumDevices(id device, SEL selector)
{
    return devicesWithJ85m(nativeAnimatedBlurMediumDevices(device, selector));
}

static NSArray<NSString *> *featherBlurMediumDevices(id device, SEL selector)
{
    return devicesWithJ85m(nativeFeatherBlurMediumDevices(device, selector));
}

// SpringBoardFoundation tests its inline model list and caches one BOOL.
static BOOL lowEndForSlideOverMoveGesture(id device, SEL selector)
{
    (void)device;
    (void)selector;
    return YES;
}

// SpringBoardFoundation caches the graphics tiers on first use.
__attribute__((constructor))
static void installJ85GraphicsTiers(void)
{
    if (strcmp(getprogname(), "SpringBoard") != 0
        || !sysctlEquals("hw.model", "J85mAP")
        || !sysctlEquals("hw.machine", "iPad4,7")
        || !sysctlEquals("kern.osversion", "19H422"))
        return;

    Class device = objc_getClass("UIDevice");
    const struct {
        const char *selector;
        DeviceList *native;
        IMP replacement;
    } lists[] = {
        {"_lowQualityDevicesForHomeScreenBlur", &nativeHomeScreenLowDevices,
         (IMP)homeScreenLowDevices},
        {"_mediumQualityDevicesForAnimatedHomeScreenBlur", &nativeAnimatedBlurMediumDevices,
         (IMP)animatedBlurMediumDevices},
        {"_mediumQualityDevicesForFeatherBlur", &nativeFeatherBlurMediumDevices,
         (IMP)featherBlurMediumDevices},
    };
    for (size_t i = 0; i < sizeof(lists) / sizeof(lists[0]); ++i) {
        Method method = class_getInstanceMethod(device, sel_registerName(lists[i].selector));
        if (method) {
            *lists[i].native = (DeviceList)method_getImplementation(method);
            method_setImplementation(method, lists[i].replacement);
        }
    }

    Method slideOver = class_getInstanceMethod(device,
        sel_registerName("sbf_isLowEndForSlideOverMoveGesture"));
    if (slideOver)
        method_setImplementation(slideOver, (IMP)lowEndForSlideOverMoveGesture);
}
