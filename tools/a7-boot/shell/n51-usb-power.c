/* Give the native accessory/charger framework only the current authorized by
 * A7DebugUSB's enumerated descriptor. No PMU registers or battery fields are
 * overridden here. libIOAccessoryManager 17H35 uses scalar selectors 3/4 for
 * Set/RestoreUSBCurrentLimitBase on its type-0 user client.
 */
#include <IOKitLib.h>
#include <CoreFoundation/CoreFoundation.h>
#include <signal.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <unistd.h>

extern kern_return_t IOAccessoryManagerSetUSBCurrentLimitBase(io_connect_t, uint32_t);
extern kern_return_t IOAccessoryManagerRestoreUSBCurrentLimitBase(io_connect_t);
extern io_service_t IOAccessoryManagerGetServiceWithPrimaryPort(uint32_t);
extern CFTypeRef IORegistryEntryCreateCFProperty(io_service_t, CFStringRef, CFAllocatorRef, uint32_t);
static volatile sig_atomic_t running = 1;
static void stop(int signal) { (void)signal; running = 0; }

static uint32_t host_budget(io_service_t usb, io_service_t accessory)
{
    uint32_t current = 0, type = 0;
    CFTypeRef budget = IORegistryEntryCreateCFProperty(usb, CFSTR("A7USBHostCurrentLimit"), NULL, 0);
    CFTypeRef active = IORegistryEntryCreateCFProperty(accessory, CFSTR("IOAccessoryUSBActive"), NULL, 0);
    CFTypeRef connect = IORegistryEntryCreateCFProperty(accessory, CFSTR("IOAccessoryUSBConnectType"), NULL, 0);
    bool valid = budget && CFGetTypeID(budget) == CFNumberGetTypeID() &&
        CFNumberGetValue((CFNumberRef)budget, kCFNumberSInt32Type, &current) &&
        active && CFGetTypeID(active) == CFBooleanGetTypeID() && CFBooleanGetValue((CFBooleanRef)active) &&
        connect && CFGetTypeID(connect) == CFNumberGetTypeID() &&
        CFNumberGetValue((CFNumberRef)connect, kCFNumberSInt32Type, &type) && type == 2;
    if (budget) CFRelease(budget);
    if (active) CFRelease(active);
    if (connect) CFRelease(connect);
    return valid && current <= 500 ? current : 0;
}

int main(void)
{
    signal(SIGTERM, stop); signal(SIGINT, stop);
    setvbuf(stderr, NULL, _IONBF, 0);
    io_service_t usb = 0, accessory = 0;
    io_connect_t connection = 0;
    uint32_t applied = UINT32_MAX;
    kern_return_t last_error = 0;
    while (running) {
        if (!usb) usb = IOServiceGetMatchingService(kIOMasterPortDefault, IOServiceMatching("A7DebugUSB"));
        if (!accessory) accessory = IOAccessoryManagerGetServiceWithPrimaryPort(1);
        if (usb && accessory && !connection) {
            kern_return_t result = IOServiceOpen(accessory, mach_task_self(), 0, &connection);
            if (result && result != last_error) fprintf(stderr, "USB power open: 0x%x\n", result);
            last_error = result;
        }
        if (connection) {
            uint32_t desired = host_budget(usb, accessory);
            if (desired != applied) {
                kern_return_t result = IOAccessoryManagerSetUSBCurrentLimitBase(connection, desired);
                if (!result) {
                    applied = desired;
                    fprintf(stderr, "USB host current limit: %u mA\n", applied);
                } else if (result != last_error) fprintf(stderr, "USB power set: 0x%x\n", result);
                last_error = result;
            }
        }
        usleep(250000);
    }
    if (connection) {
        if (applied && applied != UINT32_MAX) IOAccessoryManagerRestoreUSBCurrentLimitBase(connection);
        IOServiceClose(connection);
    }
    if (accessory) IOObjectRelease(accessory);
    if (usb) IOObjectRelease(usb);
    return 0;
}
