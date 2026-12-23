/* N51 / 17H35 native AppleMultitouchSPIUserClient ABI.
 * MTDeviceIssueDriverRequest: selector 4, 516-byte input and output.
 * Request 3 reads software power; request 4 takes 0=off, 2=on+bootload.
 * No event injection, daemon, parser changes or periodic resets.
 */
#include <mach/mach.h>
#include <sys/sysctl.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

typedef mach_port_t io_service_t;
typedef mach_port_t io_connect_t;
typedef const void *CFDictionaryRef;
extern CFDictionaryRef IOServiceMatching(const char *);
extern io_service_t IOServiceGetMatchingService(mach_port_t, CFDictionaryRef);
extern kern_return_t IOObjectRelease(mach_port_t);
extern kern_return_t IOServiceOpen(io_service_t, task_port_t, uint32_t, io_connect_t *);
extern kern_return_t IOServiceClose(io_connect_t);
extern kern_return_t IOConnectCallStructMethod(io_connect_t, uint32_t,
    const void *, size_t, void *, size_t *);

static int request(io_connect_t connection, uint32_t operation, uint8_t value,
                   uint8_t *power)
{
    uint8_t input[516] = {0}, output[516] = {0};
    size_t length = sizeof(output);
    uint32_t result = 0;
    memcpy(input, &operation, sizeof(operation));
    input[4] = value;
    kern_return_t kr = IOConnectCallStructMethod(connection, 4,
        input, sizeof(input), output, &length);
    if (!kr && length >= sizeof(result)) memcpy(&result, output, sizeof(result));
    printf("{\"request\":%u,\"value\":%u,\"transport\":\"0x%08x\","
           "\"result\":\"0x%08x\",\"length\":%zu}\n",
           operation, value, kr, result, length);
    if (kr || length != sizeof(output) || result) return 1;
    if (power) *power = output[4];
    return 0;
}

int main(int argc, char **argv)
{
    setvbuf(stdout, NULL, _IOLBF, 0);
    if (argc != 2 || (strcmp(argv[1], "status") && strcmp(argv[1], "recover"))) {
        fprintf(stderr, "usage: %s status|recover\n", argv[0]);
        return 64;
    }
    char model[64] = {0}, version[64] = {0};
    size_t length = sizeof(model);
    if (sysctlbyname("hw.model", model, &length, NULL, 0) || strcmp(model, "N51AP")) {
        fputs("N51AP required\n", stderr);
        return 1;
    }
    length = sizeof(version);
    if (sysctlbyname("kern.osversion", version, &length, NULL, 0) || strcmp(version, "17H35")) {
        fputs("Native 17H35 user-client ABI required\n", stderr);
        return 1;
    }
    io_service_t service = IOServiceGetMatchingService(0,
        IOServiceMatching("AppleMultitouchN1SPI"));
    if (!service) {
        fputs("Native N1 touch service missing\n", stderr);
        return 1;
    }
    io_connect_t connection = 0;
    kern_return_t kr = IOServiceOpen(service, mach_task_self(), 0, &connection);
    IOObjectRelease(service);
    if (kr) {
        fprintf(stderr, "IOServiceOpen: 0x%08x\n", kr);
        return 1;
    }
    uint8_t powered = 0;
    int rc = request(connection, 3, 0, &powered);
    if (!rc) printf("{\"powered\":%s}\n", powered ? "true" : "false");
    if (!rc && !strcmp(argv[1], "recover")) {
        if (!powered) {
            fputs("Touch power is off; keep the device awake before recovery\n", stderr);
            rc = 1;
        } else {
            /* Finish the on request even if off reports an error or SIGINT /
             * SIGTERM arrives between the two requests. */
            sigset_t blocked, previous;
            sigemptyset(&blocked);
            sigaddset(&blocked, SIGINT);
            sigaddset(&blocked, SIGTERM);
            if (sigprocmask(SIG_BLOCK, &blocked, &previous)) {
                perror("sigprocmask");
                rc = 1;
            } else {
                int off = request(connection, 4, 0, NULL);
                usleep(250000);
                int on = request(connection, 4, 2, NULL);
                rc = off || on;
                sigprocmask(SIG_SETMASK, &previous, NULL);
            }
            if (!rc) puts("{\"power_cycle_completed\":true,\"touch_response_verified\":false}");
        }
    }
    kr = IOServiceClose(connection);
    if (kr) fprintf(stderr, "IOServiceClose: 0x%08x\n", kr);
    return rc || kr ? 1 : 0;
}
