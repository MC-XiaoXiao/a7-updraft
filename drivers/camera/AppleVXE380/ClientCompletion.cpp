#include "AppleVXE380.h"
#include <libkern/libkern.h>

// 16H88 0xfffffff0086edbac
IOReturn AppleVXE380UserClient::sendFrame(UInt32 counter, UInt32 type, IOReturn result) {
    if (!state.notificationPort) {
        printf("VXE380UC ERROR: m_NotificationPort NULL.\n");
        return kIOReturnError;
    }
    if (!state.completionCallback) {
        printf("VXE380UC ERROR: m_completionCallback NULL.\n");
        return kIOReturnError;
    }
    if (!state.completionRefcon) {
        printf("VXE380UC ERROR: m_completionRefCon NULL.\n");
        return kIOReturnError;
    }
    if (!state.driver) {
        printf("VXE380UC ERROR: m_Driver NULL.\n");
        return kIOReturnError;
    }
    setAsyncReference64(state.asyncReference, state.notificationPort, state.completionCallback, state.completionRefcon);
    if (state.driver->state.debugFlags & 1) printf("VXE SendFrame c %d t %x\n", counter, type);
    io_user_reference_t arguments[4] = {counter, 1, 2, 3};
    if (sendAsyncResult64(state.asyncReference, result, arguments, 4)) {
        printf("VXE380UC ERROR: sendAsyncResult64 failed.\n");
        return kIOReturnError;
    }
    return 0;
}
