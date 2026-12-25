#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#include <dlfcn.h>
#include <stdatomic.h>
#include <stdint.h>
#include <string.h>
#include <sys/sysctl.h>

typedef NSArray<NSString *> *(*DeviceList)(id, SEL);
static DeviceList nativeHomeScreenLowDevices;
static DeviceList nativeHomeScreenMediumDevices;
static DeviceList nativeAnimatedBlurMediumDevices;
static DeviceList nativeFeatherBlurMediumDevices;
static NSString *a7IPadMachine;

static BOOL readA7IPadMachine(char *machine, size_t size)
{
    if (sysctlbyname("hw.machine", machine, &size, NULL, 0) != 0)
        return NO;
    return size == 8
        && strncmp(machine, "iPad4,", 6) == 0
        && machine[6] >= '1' && machine[6] <= '9'
        && machine[7] == '\0';
}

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

static NSArray<NSString *> *homeScreenMediumDevices(id device, SEL selector)
{
    return devicesWithCurrentIPad(nativeHomeScreenMediumDevices(device, selector));
}

static NSArray<NSString *> *animatedBlurMediumDevices(id device, SEL selector)
{
    return devicesWithCurrentIPad(nativeAnimatedBlurMediumDevices(device, selector));
}

static NSArray<NSString *> *featherBlurMediumDevices(id device, SEL selector)
{
    return devicesWithCurrentIPad(nativeFeatherBlurMediumDevices(device, selector));
}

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
    if (!readA7IPadMachine(machine, sizeof(machine)))
        return;

    installCoreMaterialDynamicBlurTier();

    Class device = objc_getClass("UIDevice");
    if (!device)
        return;

    const struct {
        const char *selector;
        DeviceList *native;
        IMP replacement;
    } lists[] = {
        {"_lowQualityDevicesForHomeScreenBlur", &nativeHomeScreenLowDevices,
         (IMP)homeScreenLowDevices},
        {"_mediumQualityDevicesForHomeScreenBlur", &nativeHomeScreenMediumDevices,
         (IMP)homeScreenMediumDevices},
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

    Method homeGrabber = class_getInstanceMethod(device,
        sel_registerName("sbf_homeGrabberGraphicsQuality"));
    if (homeGrabber)
        method_setImplementation(homeGrabber, (IMP)homeGrabberGraphicsQuality);

    Method slideOver = class_getInstanceMethod(device,
        sel_registerName("sbf_isLowEndForSlideOverMoveGesture"));
    if (slideOver)
        method_setImplementation(slideOver, (IMP)lowEndForSlideOverMoveGesture);
}
