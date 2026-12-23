// A7 H6 legacy capture queues exposed through the iOS 13 Fig stream ABI.
#ifndef N51_H6_CAPTURE_ADAPTER_H
#define N51_H6_CAPTURE_ADAPTER_H

#include <CoreFoundation/CoreFoundation.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

int32_t N51H6CaptureDeviceCreate(CFAllocatorRef allocator,
                               CFDictionaryRef options, CFTypeRef *deviceOut);
int32_t N51H6WrapCaptureStream(CFAllocatorRef allocator, CFTypeRef nativeStream,
                             CFTypeRef nativeDevice, CFTypeRef *streamOut);

// Borrowed reference for diagnostics of the original single-output boundary.
CFTypeRef N51H6CaptureStreamGetNativeStream(CFTypeRef stream);

#ifdef __cplusplus
}
#endif
#endif
