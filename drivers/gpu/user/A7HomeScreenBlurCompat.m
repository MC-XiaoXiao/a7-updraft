#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#include <dlfcn.h>
#include <stdatomic.h>
#include <stdint.h>
#include <string.h>
#include <sys/sysctl.h>
#include "AGXMetalAvailability.h"

#if !AGX_TARGET_IOS17
typedef NSArray<NSString *> *(*DeviceList)(id, SEL);
static DeviceList nativeHomeScreenLowDevices;
#if !AGX_TARGET_IOGPU
static DeviceList nativeHomeScreenMediumDevices;
#endif
static DeviceList nativeAnimatedBlurMediumDevices;
static DeviceList nativeFeatherBlurLowDevices;
static DeviceList nativeFeatherBlurMediumDevices;
static NSString *a7IPadMachine;
#endif

static BOOL readA7Machine(char *machine, size_t size, BOOL *isIPad)
{
    if (sysctlbyname("hw.machine", machine, &size, NULL, 0) != 0)
        return NO;
    if (size == 8
        && strncmp(machine, "iPad4,", 6) == 0
        && machine[6] >= '1' && machine[6] <= '9'
        && machine[7] == '\0') {
        *isIPad = YES;
        return YES;
    }
    if (size == 10
        && strncmp(machine, "iPhone6,", 8) == 0
        && (machine[8] == '1' || machine[8] == '2')
        && machine[9] == '\0') {
        *isIPad = NO;
        return YES;
    }
    return NO;
}

#if AGX_TARGET_IOS17
// 21H16 SpringBoardFoundation uses a single cached tier instead of model lists.
// The low tier selects 10 at 0x19007df40 and 40 at 0x190056fdc/0x19005346c.
static NSInteger blurGraphicsQuality(id device, SEL selector)
{
    (void)device;
    return selector == sel_registerName("sbf_homescreenBlurGraphicsQuality") ? 10 : 40;
}
#else
static NSArray<NSString *> *devicesWithCurrentIPad(NSArray<NSString *> *devices)
{
    if ([devices containsObject:a7IPadMachine])
        return devices;
    return [devices arrayByAddingObject:a7IPadMachine];
}

static NSArray<NSString *> *homeScreenLowDevices(id device, SEL selector)
{
    return devicesWithCurrentIPad(nativeHomeScreenLowDevices(device, selector));
}

#if !AGX_TARGET_IOGPU
static NSArray<NSString *> *homeScreenMediumDevices(id device, SEL selector)
{
    return devicesWithCurrentIPad(nativeHomeScreenMediumDevices(device, selector));
}
#endif

static NSArray<NSString *> *animatedBlurMediumDevices(id device, SEL selector)
{
    return devicesWithCurrentIPad(nativeAnimatedBlurMediumDevices(device, selector));
}

static NSArray<NSString *> *featherBlurLowDevices(id device, SEL selector)
{
    return devicesWithCurrentIPad(nativeFeatherBlurLowDevices(device, selector));
}

static NSArray<NSString *> *featherBlurMediumDevices(id device, SEL selector)
{
    return devicesWithCurrentIPad(nativeFeatherBlurMediumDevices(device, selector));
}
#endif

// SpringBoardFoundation checks its inline iPad5,1/iPad5,2 list and returns -100.
static NSInteger homeGrabberGraphicsQuality(id device, SEL selector)
{
    (void)device;
    (void)selector;
    return -100;
}

// SpringBoardFoundation tests its inline model list and caches one BOOL.
static BOOL lowEndForSlideOverMoveGesture(id device, SEL selector)
{
    (void)device;
    (void)selector;
    return YES;
}

static uintptr_t decodeAdrp(const uint32_t *pc, uint32_t insn)
{
    uint64_t imm = ((((uint64_t)insn >> 5) & 0x7ffffULL) << 2)
        | (((uint64_t)insn >> 29) & 0x3ULL);
    if (imm & (1ULL << 20))
        imm |= ~((1ULL << 21) - 1ULL);
    return ((uintptr_t)pc & ~(uintptr_t)0xfffU) + (uintptr_t)(imm << 12);
}

// CoreMaterial computes MTDynamicBlurRadiusGraphicsQuality() once into a static
// BOOL using __MTLowQualityDevicesForDynamicBlurRadius() (A8 iPads -> 10).
static void installCoreMaterialDynamicBlurTier(void)
{
    void *coreMaterial = dlopen(
        "/System/Library/PrivateFrameworks/CoreMaterial.framework/CoreMaterial",
        RTLD_LAZY | RTLD_LOCAL | RTLD_NOLOAD);
    if (!coreMaterial)
        return;
    void *sym = dlsym(coreMaterial, "MTDynamicBlurRadiusGraphicsQuality");
    dlclose(coreMaterial);
    if (!sym)
        return;

    const uint32_t *code = (const uint32_t *)sym;
    if ((code[2] & 0x9f00001fU) != 0x90000008U
        || (code[3] & 0xffc003ffU) != 0xf9400108U
        || code[4] != 0xb100051fU
        || (code[5] & 0xff00001fU) != 0x54000001U
        || (code[6] & 0x9f00001fU) != 0x90000008U
        || (code[7] & 0xffc003ffU) != 0x39400108U
        || code[8] != 0x7100011fU
        || code[9] != 0x52800c88U
        || code[10] != 0x52800149U
        || code[11] != 0x9a881120U)
        return;

    uintptr_t onceAddr = decodeAdrp(&code[2], code[2])
        + (uintptr_t)(((code[3] >> 10) & 0xfffU) << 3);
    uintptr_t flagAddr = decodeAdrp(&code[6], code[6])
        + (uintptr_t)((code[7] >> 10) & 0xfffU);

    *(volatile uint8_t *)flagAddr = 1;
    long expected = 0;
    if (!atomic_compare_exchange_strong((_Atomic long *)onceAddr, &expected, ~0L)) {
        if (expected != ~0L)
            ((NSInteger (*)(void))sym)();
        *(volatile uint8_t *)flagAddr = 1;
    }
}

// SpringBoardFoundation and CoreMaterial cache the graphics tiers on first use.
__attribute__((constructor))
static void installA7GraphicsTiers(void)
{
    char machine[64];
    BOOL isIPad = NO;
    if (!readA7Machine(machine, sizeof(machine), &isIPad))
        return;

    // 16H88 MaterialKit placed iPhone6,1/6,2 in medium dynamic blur alongside A8 iPads,
    // which iOS 13-15 CoreMaterial collapsed into MTDynamicBlurRadiusGraphicsQuality -> 10.
    installCoreMaterialDynamicBlurTier();

    // 16H88 SpringBoardFoundation kept iPhone 5s at 100 for home-screen blurs; only A7 iPads downgrade.
    if (!isIPad)
        return;

    Class device = objc_getClass("UIDevice");
    if (!device)
        return;

#if AGX_TARGET_IOS17
    const char *tiers[] = {"sbf_homescreenBlurGraphicsQuality", "sbf_animatedBlurRadiusGraphicsQuality",
                           "sbf_featherBlurGraphicsQuality"};
    for (size_t i = 0; i < sizeof(tiers) / sizeof(tiers[0]); ++i) {
        Method method = class_getInstanceMethod(device, sel_registerName(tiers[i]));
        if (method) method_setImplementation(method, (IMP)blurGraphicsQuality);
    }
#else
    const struct {
        const char *selector;
        DeviceList *native;
        IMP replacement;
    } lists[] = {
        {"_lowQualityDevicesForHomeScreenBlur", &nativeHomeScreenLowDevices,
         (IMP)homeScreenLowDevices},
#if !AGX_TARGET_IOGPU
        {"_mediumQualityDevicesForHomeScreenBlur", &nativeHomeScreenMediumDevices,
         (IMP)homeScreenMediumDevices},
#endif
        {"_mediumQualityDevicesForAnimatedHomeScreenBlur", &nativeAnimatedBlurMediumDevices,
         (IMP)animatedBlurMediumDevices},
        {"_mediumQualityDevicesForFeatherBlur", &nativeFeatherBlurMediumDevices,
         (IMP)featherBlurMediumDevices},
    };
    for (size_t i = 0; i < sizeof(lists) / sizeof(lists[0]); ++i) {
        Method method = class_getInstanceMethod(device, sel_registerName(lists[i].selector));
        if (method) {
            if (!a7IPadMachine)
                a7IPadMachine = [[NSString alloc] initWithUTF8String:machine];
            *lists[i].native = (DeviceList)method_getImplementation(method);
            method_setImplementation(method, lists[i].replacement);
        }
    }
    // iOS 14.8 exposes only _lowQualityDevicesForFeatherBlur (no medium feather list).
    if (!nativeFeatherBlurMediumDevices) {
        Method featherLow = class_getInstanceMethod(device,
            sel_registerName("_lowQualityDevicesForFeatherBlur"));
        if (featherLow) {
            if (!a7IPadMachine)
                a7IPadMachine = [[NSString alloc] initWithUTF8String:machine];
            nativeFeatherBlurLowDevices = (DeviceList)method_getImplementation(featherLow);
            method_setImplementation(featherLow, (IMP)featherBlurLowDevices);
        }
    }

#endif
    Method homeGrabber = class_getInstanceMethod(device,
        sel_registerName("sbf_homeGrabberGraphicsQuality"));
    if (homeGrabber)
        method_setImplementation(homeGrabber, (IMP)homeGrabberGraphicsQuality);

    Method slideOver = class_getInstanceMethod(device,
        sel_registerName("sbf_isLowEndForSlideOverMoveGesture"));
    if (slideOver)
        method_setImplementation(slideOver, (IMP)lowEndForSlideOverMoveGesture);
}
