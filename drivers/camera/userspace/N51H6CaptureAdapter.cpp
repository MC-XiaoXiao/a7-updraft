// The original Apple H6 image, ISP version, firmware commands and DMA callback
// remain untouched. Only the Fig object protocol is adapted here.
#include "N51H6CaptureAdapter.h"
#include <CoreMedia/CoreMedia.h>
#include <CoreVideo/CoreVideo.h>
#include <Block.h>
#include <dispatch/dispatch.h>
#include <dlfcn.h>
#include <pthread.h>
#include <stddef.h>
#include <string.h>

namespace {
using Object = CFTypeRef;
using CopyProperty = int32_t (*)(Object, CFStringRef, CFAllocatorRef, CFTypeRef *);
using SetProperty = int32_t (*)(Object, CFStringRef, CFTypeRef);
using StreamOperation = int32_t (*)(Object);
using AddAttachments = int32_t (*)(Object, CMSampleBufferRef, CFDictionaryRef);
using CreateProcessingSession = int32_t (*)(Object, CFAllocatorRef,
                                          CFDictionaryRef, CFTypeRef *);
using PixelHandler = void (^)(CVPixelBufferRef, CMTime);

// 17H35 H6: 0x1c861d0e0 and 0x1c861d130. Field offsets also agree with
// CoreMedia CMDerivedObjectCreate (0x186cf57d4) and every native call site.
struct BaseClass {
    uint64_t version;
    size_t storageSize;
    void *reserved;
    void (*invalidate)(Object);
    void (*finalize)(Object);
    CFStringRef (*copyDebugDescription)(Object);
    CopyProperty copyProperty;
    SetProperty setProperty;
    void *notificationBarrier;
    void *protocols;
};
struct StreamClass {
    uint64_t version;
    StreamOperation start;
    StreamOperation stop;
    AddAttachments addAttachments;
};
struct DeviceClass {
    uint64_t version;
    CreateProcessingSession createProcessingSession;
    void *reserved[3];
};
struct VTable {
    uint64_t reserved;
    const BaseClass *base;
    const void *derived;
};
static_assert(offsetof(BaseClass, copyProperty) == 0x30, "Fig Base ABI");
static_assert(offsetof(BaseClass, setProperty) == 0x38, "Fig Base ABI");
static_assert(offsetof(StreamClass, start) == 8, "Fig stream ABI");

struct API {
    void *image;
    void *(*storage)(Object);
    const VTable *(*vtable)(Object);
    int32_t (*createDerived)(CFAllocatorRef, const VTable *, const void *, Object *);
    const void *(*streamClassID)();
    const void *(*deviceClassID)();
    int32_t (*createDevice)(CFAllocatorRef, CFDictionaryRef, Object *);
    int32_t (*getCameraConfig)(void *, uint32_t, uint32_t, void *, void *);
    int32_t (*postNotification)(CFNotificationCenterRef, CFStringRef, Object,
                                CFDictionaryRef, uint32_t);
};
API api;
pthread_once_t apiOnce = PTHREAD_ONCE_INIT;

void loadAPI()
{
    api.image = dlopen("/System/Library/MediaCapture/H6ISP.mediacapture", RTLD_NOW | RTLD_GLOBAL);
#define LOAD(member, symbol) api.member = reinterpret_cast<decltype(api.member)>(dlsym(api.image, symbol))
    LOAD(storage, "CMBaseObjectGetDerivedStorage");
    LOAD(vtable, "CMBaseObjectGetVTable");
    LOAD(createDerived, "CMDerivedObjectCreate");
    LOAD(streamClassID, "FigCaptureStreamGetClassID");
    LOAD(deviceClassID, "FigCaptureDeviceGetClassID");
    LOAD(createDevice, "H6ISPCaptureDeviceCreate");
    LOAD(getCameraConfig, "_ZN5H6ISP11H6ISPDevice15GetCameraConfigEjjP17sCIspCameraConfigP17sCIspCmdChInfoGet");
    LOAD(postNotification, "CMNotificationCenterPostNotification");
#undef LOAD
}

CFStringRef key(const char *symbol)
{
    return *static_cast<CFStringRef *>(dlsym(api.image, symbol));
}

bool isKey(CFStringRef property, const char *symbol)
{
    return CFEqual(property, key(symbol));
}

int32_t nativeCopy(Object object, CFStringRef property, CFAllocatorRef allocator, Object *out)
{
    return api.vtable(object)->base->copyProperty(object, property, allocator, out);
}

int32_t nativeSet(Object object, CFStringRef property, Object value)
{
    return api.vtable(object)->base->setProperty(object, property, value);
}

const StreamClass *nativeStreamClass(Object stream)
{
    return static_cast<const StreamClass *>(api.vtable(stream)->derived);
}

constexpr int32_t unsupported = -12787;

CFMutableDictionaryRef dictionary()
{
    return CFDictionaryCreateMutable(kCFAllocatorDefault, 0,
        &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
}

void setNumber(CFMutableDictionaryRef dict, CFStringRef name, int32_t value)
{
    CFNumberRef number = CFNumberCreate(kCFAllocatorDefault, kCFNumberSInt32Type, &value);
    CFDictionarySetValue(dict, name, number);
    CFRelease(number);
}

int32_t number(CFTypeRef value)
{
    int32_t result = 0;
    CFNumberGetValue(static_cast<CFNumberRef>(value), kCFNumberSInt32Type, &result);
    return result;
}

struct Stream;
struct Queue {
    Stream *owner;
    CMBufferQueueRef queue;
    CMBufferQueueTriggerToken trigger;
    PixelHandler handler;
    CVPixelBufferPoolRef pool;
    bool enabled;
};
struct Stream {
    Object object;
    Object native;
    Object device;
    CFArrayRef formats;
    CFDictionaryRef configurations;
    dispatch_queue_t service;
    Queue video;
    Queue still;
    bool protocolEnabled;
    bool started;
};
struct Device {
    Object native;
    CFArrayRef streams;
};

Stream *storage(Object object)
{
    return static_cast<Stream *>(api.storage(object));
}

// The single-output ISP owns its DMA pool. A modern client may provide a
// separate pool; copy the captured image into that pool without conversion.
CVReturn copyToClientPool(Queue *queue, CVPixelBufferRef source, CVPixelBufferRef *out)
{
    CVReturn result = CVPixelBufferPoolCreatePixelBuffer(kCFAllocatorDefault, queue->pool, out);
    if (result) return result;
    CVPixelBufferRef destination = *out;
    CVPixelBufferLockBaseAddress(source, kCVPixelBufferLock_ReadOnly);
    CVPixelBufferLockBaseAddress(destination, 0);
    if (CVPixelBufferIsPlanar(source)) {
        for (size_t plane = 0; plane < CVPixelBufferGetPlaneCount(source); ++plane) {
            auto input = static_cast<const uint8_t *>(CVPixelBufferGetBaseAddressOfPlane(source, plane));
            auto output = static_cast<uint8_t *>(CVPixelBufferGetBaseAddressOfPlane(destination, plane));
            size_t rowBytes = CVPixelBufferGetWidthOfPlane(source, plane) * (plane == 0 ? 1 : 2);
            for (size_t row = 0; row < CVPixelBufferGetHeightOfPlane(source, plane); ++row)
                memcpy(output + row * CVPixelBufferGetBytesPerRowOfPlane(destination, plane),
                       input + row * CVPixelBufferGetBytesPerRowOfPlane(source, plane), rowBytes);
        }
    } else {
        auto input = static_cast<const uint8_t *>(CVPixelBufferGetBaseAddress(source));
        auto output = static_cast<uint8_t *>(CVPixelBufferGetBaseAddress(destination));
        for (size_t row = 0; row < CVPixelBufferGetHeight(source); ++row)
            memcpy(output + row * CVPixelBufferGetBytesPerRow(destination),
                   input + row * CVPixelBufferGetBytesPerRow(source), CVPixelBufferGetWidth(source) * 2);
    }
    CVPixelBufferUnlockBaseAddress(destination, 0);
    CVPixelBufferUnlockBaseAddress(source, kCVPixelBufferLock_ReadOnly);
    const CVAttachmentMode modes[] = {kCVAttachmentMode_ShouldNotPropagate, kCVAttachmentMode_ShouldPropagate};
    for (CVAttachmentMode mode : modes) {
#if __IPHONE_OS_VERSION_MIN_REQUIRED >= 150000
        CFDictionaryRef attachments = CVBufferCopyAttachments(source, mode);
        if (attachments) {
            CVBufferSetAttachments(destination, attachments, mode);
            CFRelease(attachments);
        }
#else
        CFDictionaryRef attachments = CVBufferGetAttachments(source, mode);
        if (attachments) CVBufferSetAttachments(destination, attachments, mode);
#endif
    }
    return 0;
}

void deliver(Queue *queue, CVPixelBufferRef pixel, CMTime pts)
{
    if (!queue->enabled || !queue->handler) return;
    if (!queue->pool) {
        queue->handler(pixel, pts);
        return;
    }
    CVPixelBufferRef output = nullptr;
    if (!copyToClientPool(queue, pixel, &output)) {
        queue->handler(output, pts);
        CVPixelBufferRelease(output);
    }
}

void serviceQueue(void *context)
{
    Queue *queue = static_cast<Queue *>(context);
    CMSampleBufferRef sample;
    while ((sample = static_cast<CMSampleBufferRef>(const_cast<void *>(
                CMBufferQueueDequeueIfDataReadyAndRetain(queue->queue))))) {
        CVPixelBufferRef pixel = CMSampleBufferGetImageBuffer(sample);
        CMTime pts = CMSampleBufferGetPresentationTimeStamp(sample);
        if (queue == &queue->owner->still) {
            // The video-derived photo graph consumes PrimaryScaler. H6 puts
            // this exposure exclusively in its legacy still queue.
            deliver(&queue->owner->video, pixel, pts);
        }
        deliver(queue, pixel, pts);
        CFRelease(sample);
    }
}

void queueTrigger(void *context, CMBufferQueueTriggerToken)
{
    Queue *queue = static_cast<Queue *>(context);
    dispatch_async_f(queue->owner->service, queue, serviceQueue);
}

void removeQueue(void *context)
{
    Queue *queue = static_cast<Queue *>(context);
    CMBufferQueueRemoveTrigger(queue->queue, queue->trigger);
    CFRelease(queue->queue);
    queue->queue = nullptr;
    queue->trigger = nullptr;
}

void unprepareQueue(Queue *output)
{
    if (output->queue) {
        CMBufferQueueReset(output->queue);
        dispatch_sync_f(output->owner->service, output, removeQueue);
    }
}

int32_t prepareQueue(Queue *output, CFStringRef property)
{
    Object queue = nullptr;
    int32_t result = nativeCopy(output->owner->native, property, kCFAllocatorDefault, &queue);
    if (result) return result;
    output->queue = static_cast<CMBufferQueueRef>(const_cast<void *>(queue));
    result = CMBufferQueueInstallTrigger(output->queue, queueTrigger, output,
        kCMBufferQueueTrigger_WhenDataBecomesReady, kCMTimeZero, &output->trigger);
    if (result) {
        CFRelease(output->queue);
        output->queue = nullptr;
    }
    return result;
}

void unprepareQueues(Stream *stream)
{
    unprepareQueue(&stream->video);
    unprepareQueue(&stream->still);
}

int32_t start(Object object)
{
    Stream *stream = storage(object);
    int32_t result = prepareQueue(&stream->video, key("kFigCaptureStreamProperty_BufferQueue"));
    if (result) return result;
    result = prepareQueue(&stream->still, key("kFigCaptureStreamProperty_StillImageBufferQueue"));
    if (result) {
        unprepareQueue(&stream->video);
        return result;
    }
    result = nativeStreamClass(stream->native)->start(stream->native);
    stream->started = result == 0;
    if (result) unprepareQueues(stream);
    return result;
}

int32_t stop(Object object)
{
    Stream *stream = storage(object);
    int32_t result = nativeStreamClass(stream->native)->stop(stream->native);
    stream->started = false;
    unprepareQueues(stream);
    return result;
}

void streamFinalize(Object object)
{
    Stream *stream = storage(object);
    if (stream->started) stop(object);
    CFNotificationCenterRemoveObserver(CFNotificationCenterGetLocalCenter(),
        stream, nullptr, stream->native);
    if (stream->video.handler) Block_release(stream->video.handler);
    if (stream->still.handler) Block_release(stream->still.handler);
    if (stream->video.pool) CVPixelBufferPoolRelease(stream->video.pool);
    if (stream->formats) CFRelease(stream->formats);
    if (stream->configurations) CFRelease(stream->configurations);
    dispatch_release(stream->service);
    CFRelease(stream->native);
    CFRelease(stream->device);
}

int32_t addAttachments(Object object, CMSampleBufferRef sample, CFDictionaryRef attachments)
{
    Stream *stream = storage(object);
    return nativeStreamClass(stream->native)->addAttachments(stream->native, sample, attachments);
}

// One modern descriptor per original legacy format, with exactly one DMA
// output and one pixel type. Native FormatIndex and the original CM format
// descriptions therefore keep their original indices.
int32_t copyFormats(Stream *stream, Object *out)
{
    Object formats = nullptr;
    int32_t result = nativeCopy(stream->native, key("kFigCaptureStreamProperty_SupportedFormatsArray"),
                                kCFAllocatorDefault, &formats);
    if (result) return result;
    auto array = static_cast<CFArrayRef>(formats);
    auto converted = CFArrayCreateMutable(kCFAllocatorDefault, CFArrayGetCount(array), &kCFTypeArrayCallBacks);
    auto nativeStorage = static_cast<const uint8_t *>(api.storage(stream->native));
    auto deviceStorage = static_cast<const uint8_t *>(api.storage(stream->device));
    void *h6 = *reinterpret_cast<void *const *>(deviceStorage + 0x18);
    uint32_t channel = *reinterpret_cast<const uint32_t *>(nativeStorage + 0x5c);
    const auto presets = *reinterpret_cast<const uint8_t *const *>(nativeStorage + 0x70);
    uint32_t modeCount = *reinterpret_cast<const uint32_t *>(nativeStorage + 0x78);
    for (CFIndex index = 0; index < CFArrayGetCount(array); ++index) {
        auto original = static_cast<CFDictionaryRef>(CFArrayGetValueAtIndex(array, index));
        auto format = static_cast<CMVideoFormatDescriptionRef>(CFDictionaryGetValue(original,
            key("kFigSupportedFormat_FormatDescription")));
        uint32_t mode = static_cast<uint32_t>(index) % modeCount;
        uint32_t configIndex;
        memcpy(&configIndex, presets + mode * 0x54 + 0x10, sizeof(configIndex));
        uint8_t cameraConfig[0x74], channelInfo[0xc4];
        result = api.getCameraConfig(h6, channel, configIndex, cameraConfig, channelInfo);
        if (result) break;
        uint16_t sensorWidth, sensorHeight;
        memcpy(&sensorWidth, cameraConfig, sizeof(sensorWidth));
        memcpy(&sensorHeight, cameraConfig + 2, sizeof(sensorHeight));
        auto descriptor = CFDictionaryCreateMutableCopy(kCFAllocatorDefault, 0, original);
        setNumber(descriptor, key("kFigCaptureStreamVideoFormatKey_SensorWidth"), sensorWidth);
        setNumber(descriptor, key("kFigCaptureStreamVideoFormatKey_SensorHeight"), sensorHeight);
        auto output = dictionary();
        setNumber(output, key("kFigCaptureStreamVideoOutputKey_NativeWidth"), sensorWidth);
        setNumber(output, key("kFigCaptureStreamVideoOutputKey_NativeHeight"), sensorHeight);
        // H6 modern descriptors use the scaler input coordinate space. The
        // legacy AlternateOutputSizeLimits also permits quarter-size output.
        float downscale = 0.25f;
        CFNumberRef downscaleNumber = CFNumberCreate(kCFAllocatorDefault, kCFNumberFloat32Type, &downscale);
        CFDictionarySetValue(output, key("kFigCaptureStreamVideoOutputKey_MaxDownscaleFactor"), downscaleNumber);
        CFRelease(downscaleNumber);
        uint32_t sensorCrop[4];
        memcpy(sensorCrop, presets + mode * 0x54 + 0x14, sizeof(sensorCrop));
        CFDictionaryRef crop = CGRectCreateDictionaryRepresentation(CGRectMake(
            sensorCrop[0], sensorCrop[1], sensorCrop[2], sensorCrop[3]));
        CFDictionarySetValue(output, key("kFigCaptureStreamVideoOutputKey_DefaultCropRect"), crop);
        CFRelease(crop);
        int32_t pixelFormat = CMFormatDescriptionGetMediaSubType(format);
        CFNumberRef pixelNumber = CFNumberCreate(kCFAllocatorDefault, kCFNumberSInt32Type, &pixelFormat);
        int32_t fullRange = kCVPixelFormatType_420YpCbCr8BiPlanarFullRange;
        CFNumberRef fullRangeNumber = CFNumberCreate(kCFAllocatorDefault, kCFNumberSInt32Type, &fullRange);
        const void *pixels[] = {pixelNumber, fullRangeNumber};
        CFArrayRef pixelFormats = CFArrayCreate(kCFAllocatorDefault, pixels,
            pixelFormat == kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange ? 2 : 1,
            &kCFTypeArrayCallBacks);
        CFDictionarySetValue(output, key("kFigCaptureStreamVideoOutputKey_SupportedPixelFormats"), pixelFormats);
        CFRelease(pixelFormats);
        CFRelease(pixelNumber);
        CFRelease(fullRangeNumber);
        auto outputs = dictionary();
        CFDictionarySetValue(outputs, key("kFigCaptureStreamVideoOutputID_PrimaryScaler"), output);
        CFDictionarySetValue(descriptor, key("kFigCaptureStreamVideoFormatKey_SupportedOutputs"), outputs);
        CFRelease(outputs);
        CFRelease(output);
        CFArrayAppendValue(converted, descriptor);
        CFRelease(descriptor);
    }
    CFRelease(formats);
    if (result) {
        CFRelease(converted);
        return result;
    }
    if (stream->formats) CFRelease(stream->formats);
    stream->formats = converted;
    *out = CFRetain(converted);
    return 0;
}

int32_t copyProperty(Object object, CFStringRef property, CFAllocatorRef allocator, Object *out)
{
    Stream *stream = storage(object);
    if (isKey(property, "kFigCaptureStreamProperty_MultipleOutputSupportEnabled")) {
        *out = CFRetain(stream->protocolEnabled ? kCFBooleanTrue : kCFBooleanFalse);
        return 0;
    }
    if (isKey(property, "kFigCaptureStreamProperty_SupportedFormatsArray")) return copyFormats(stream, out);
    if (isKey(property, "kFigCaptureStreamProperty_VideoOutputsColorInfo")) {
        // The legacy stream exports these exact values separately. Celestial
        // requires the modern dictionary before it will start the stream.
        const char *properties[] = {"kVTCompressionPropertyKey_ColorPrimaries",
            "kVTCompressionPropertyKey_TransferFunction", "kVTCompressionPropertyKey_YCbCrMatrix"};
        CFStringRef names[] = {kCVImageBufferColorPrimariesKey,
            kCVImageBufferTransferFunctionKey, kCVImageBufferYCbCrMatrixKey};
        auto color = dictionary();
        for (unsigned i = 0; i < 3; ++i) {
            Object value = nullptr;
            int32_t result = nativeCopy(stream->native, key(properties[i]), allocator, &value);
            if (result) { CFRelease(color); return result; }
            CFDictionarySetValue(color, names[i], value);
            CFRelease(value);
        }
        auto outputs = dictionary();
        CFDictionarySetValue(outputs, key("kFigCaptureStreamVideoOutputID_PrimaryScaler"), color);
        CFRelease(color);
        *out = outputs;
        return 0;
    }
    if (isKey(property, "kFigCaptureStreamProperty_VideoOutputsEnabled")) {
        auto outputs = dictionary();
        CFDictionarySetValue(outputs, key("kFigCaptureStreamVideoOutputID_PrimaryScaler"),
                             stream->video.enabled ? kCFBooleanTrue : kCFBooleanFalse);
        *out = outputs;
        return 0;
    }
    if (isKey(property, "kFigCaptureStreamProperty_VideoOutputConfigurations")) {
        *out = stream->configurations ? CFRetain(stream->configurations) : dictionary();
        return 0;
    }
    return nativeCopy(stream->native, property, allocator, out);
}

struct HandlerUpdate { Queue *queue; PixelHandler handler; };
void updateHandler(void *context)
{
    auto update = static_cast<HandlerUpdate *>(context);
    if (update->queue->handler) Block_release(update->queue->handler);
    update->queue->handler = update->handler;
}

struct EnabledUpdate { Queue *queue; bool enabled; };
void updateEnabled(void *context)
{
    auto update = static_cast<EnabledUpdate *>(context);
    update->queue->enabled = update->enabled;
}

struct EnabledOutputs { CFStringRef primary; int32_t status; };
void inspectEnabledOutput(const void *name, const void *enabled, void *context)
{
    auto outputs = static_cast<EnabledOutputs *>(context);
    if (!CFEqual(name, outputs->primary) && CFEqual(enabled, kCFBooleanTrue))
        outputs->status = unsupported;
}

struct ConfigurationKeys { int32_t status; };
void inspectConfiguration(const void *name, const void *value, void *context)
{
    auto result = static_cast<ConfigurationKeys *>(context);
    static const char *accepted[] = {
        "kFigCaptureStreamVideoOutputConfigurationKey_Width",
        "kFigCaptureStreamVideoOutputConfigurationKey_Height",
        "kFigCaptureStreamVideoOutputConfigurationKey_CropRect",
        "kFigCaptureStreamVideoOutputConfigurationKey_PixelFormat",
        "kFigCaptureStreamVideoOutputConfigurationKey_RetainedBufferCount",
        "kFigCaptureStreamVideoOutputConfigurationKey_BufferCacheMode",
        "kFigCaptureStreamVideoOutputConfigurationKey_ConfigurationID",
        "kFigCaptureStreamVideoOutputConfigurationKey_BufferPool",
    };
    for (const char *acceptedName : accepted)
        if (CFEqual(name, key(acceptedName))) return;
    // Celestial writes the disabled state even for formats without VIS.
    // A7's single-output path has no enabled VIS state to apply here.
    if (CFEqual(name, key("kFigCaptureStreamVideoScalerOutputConfigurationKey_StabilizationEnabled")) &&
        CFEqual(value, kCFBooleanFalse)) return;
    result->status = unsupported;
}

void mergeConfiguration(const void *name, const void *value, void *context)
{
    CFDictionarySetValue(static_cast<CFMutableDictionaryRef>(context), name, value);
}

struct PoolUpdate { Queue *queue; CVPixelBufferPoolRef pool; };
void updatePool(void *context)
{
    auto update = static_cast<PoolUpdate *>(context);
    if (update->queue->pool) CVPixelBufferPoolRelease(update->queue->pool);
    update->queue->pool = update->pool;
}

int32_t setConfiguration(Stream *stream, CFDictionaryRef outputs)
{
    CFStringRef primary = key("kFigCaptureStreamVideoOutputID_PrimaryScaler");
    // The bridge has one real scaler. Configuring a second output is outside
    // this protocol, even when its requested dimensions happen to match.
    if (CFDictionaryGetCount(outputs) != 1) return unsupported;
    auto changes = static_cast<CFDictionaryRef>(CFDictionaryGetValue(outputs, primary));
    if (!changes) return unsupported;
    ConfigurationKeys inspected = {0};
    CFDictionaryApplyFunction(changes, inspectConfiguration, &inspected);
    if (inspected.status) return inspected.status;
    // Native SetVideoOutputConfigurations copies the current 0x70-byte output
    // record, then changes only supplied keys (17H35 0x1b74b0f28 onward).
    auto previous = stream->configurations ? static_cast<CFDictionaryRef>(
        CFDictionaryGetValue(stream->configurations, primary)) : nullptr;
    auto merged = previous ? CFDictionaryCreateMutableCopy(kCFAllocatorDefault, 0, previous) : dictionary();
    CFDictionaryApplyFunction(changes, mergeConfiguration, merged);
    CFDictionaryRef config = merged;
    auto nativeStorage = static_cast<const uint8_t *>(api.storage(stream->native));
    uint32_t formatIndex = *reinterpret_cast<const uint32_t *>(nativeStorage + 0x28);
    uint32_t modeCount = *reinterpret_cast<const uint32_t *>(nativeStorage + 0x78);
    const auto presets = *reinterpret_cast<const uint8_t *const *>(nativeStorage + 0x70);
    const uint8_t *preset = presets + (formatIndex % modeCount) * 0x54;
    uint32_t originalOutput[2], originalCrop[4];
    memcpy(originalOutput, preset + 4, sizeof(originalOutput));
    memcpy(originalCrop, preset + 0x14, sizeof(originalCrop));
    int32_t width = static_cast<int32_t>(originalOutput[0]);
    int32_t height = static_cast<int32_t>(originalOutput[1]);
    CFTypeRef value = CFDictionaryGetValue(config, key("kFigCaptureStreamVideoOutputConfigurationKey_Width"));
    if (value) width = number(value);
    value = CFDictionaryGetValue(config, key("kFigCaptureStreamVideoOutputConfigurationKey_Height"));
    if (value) height = number(value);
    CGRect crop = CGRectMake(originalCrop[0], originalCrop[1], originalCrop[2], originalCrop[3]);
    value = CFDictionaryGetValue(config, key("kFigCaptureStreamVideoOutputConfigurationKey_CropRect"));
    if (value) CGRectMakeWithDictionaryRepresentation(static_cast<CFDictionaryRef>(value), &crop);
    uint32_t cropWidth = static_cast<uint32_t>(crop.size.width) & ~1U;
    uint32_t cropHeight = static_cast<uint32_t>(crop.size.height) & ~1U;
    uint32_t centerX = (originalCrop[0] + (originalCrop[2] - cropWidth) / 2) & ~1U;
    uint32_t centerY = (originalCrop[1] + (originalCrop[3] - cropHeight) / 2) & ~1U;
    // AlternateOutputSize has no X/Y keys. Only its exact sensor-space center
    // crop can be translated; accepting another origin would silently change it.
    if (crop.origin.x != centerX || crop.origin.y != centerY ||
        crop.size.width != cropWidth || crop.size.height != cropHeight) {
        CFRelease(merged);
        return unsupported;
    }
    value = CFDictionaryGetValue(config, key("kFigCaptureStreamVideoOutputConfigurationKey_PixelFormat"));
    if (value) {
        int32_t pixel = number(value);
        bool planar = formatIndex < modeCount;
        if ((planar && pixel != kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange &&
                       pixel != kCVPixelFormatType_420YpCbCr8BiPlanarFullRange) ||
            (!planar && pixel != kCVPixelFormatType_422YpCbCr8_yuvs)) {
            CFRelease(merged);
            return unsupported;
        }
        int32_t result = nativeSet(stream->native, key("kFigCaptureStreamProperty_ColorRange"),
            key(pixel == kCVPixelFormatType_420YpCbCr8BiPlanarFullRange ?
                "kFigCapturePropertyValue_ColorRangeFull" : "kFigCapturePropertyValue_ColorRangeSDVideo"));
        if (result) { CFRelease(merged); return result; }
    }
    uint32_t currentOutput[2], currentCrop[4];
    memcpy(currentOutput, nativeStorage + 0x1d4, sizeof(currentOutput));
    memcpy(currentCrop, nativeStorage + 0x1dc, sizeof(currentCrop));
    // Native FormatIndex resets these six fields to UINT32_MAX. Its Start
    // then uses the preset's unmodified output and crop.
    if (currentOutput[0] == UINT32_MAX) {
        memcpy(currentOutput, originalOutput, sizeof(currentOutput));
        memcpy(currentCrop, originalCrop, sizeof(currentCrop));
    }
    if (width != static_cast<int32_t>(currentOutput[0]) ||
        height != static_cast<int32_t>(currentOutput[1]) ||
        centerX != currentCrop[0] || centerY != currentCrop[1] ||
        cropWidth != currentCrop[2] || cropHeight != currentCrop[3]) {
        auto alternate = dictionary();
        setNumber(alternate, key("kFigCaptureStreamPropertyValue_OutputWidth"), width);
        setNumber(alternate, key("kFigCaptureStreamPropertyValue_OutputHeight"), height);
        setNumber(alternate, key("kFigCaptureStreamPropertyValue_CropWidth"), cropWidth);
        setNumber(alternate, key("kFigCaptureStreamPropertyValue_CropHeight"), cropHeight);
        int32_t result = nativeSet(stream->native, key("kFigCaptureStreamProperty_AlternateOutputSize"), alternate);
        CFRelease(alternate);
        if (result) { CFRelease(merged); return result; }
    }
    const char *modern[] = {"kFigCaptureStreamVideoOutputConfigurationKey_RetainedBufferCount",
                            "kFigCaptureStreamVideoOutputConfigurationKey_BufferCacheMode"};
    const char *legacy[] = {"kFigCaptureStreamProperty_ClientMaxBufferCountHint",
                            "kFigCaptureStreamProperty_BufferCacheMode"};
    for (unsigned i = 0; i < 2; ++i) {
        value = CFDictionaryGetValue(changes, key(modern[i]));
        if (value) {
            int32_t result = nativeSet(stream->native, key(legacy[i]), value);
            if (result) { CFRelease(merged); return result; }
        }
    }
    value = CFDictionaryGetValue(changes, key("kFigCaptureStreamVideoOutputConfigurationKey_BufferPool"));
    if (value) {
        CVPixelBufferPoolRef pool = value == kCFNull ? nullptr :
            CVPixelBufferPoolRetain(static_cast<CVPixelBufferPoolRef>(const_cast<void *>(value)));
        PoolUpdate update = {&stream->video, pool};
        dispatch_sync_f(stream->service, &update, updatePool);
    }
    auto updated = dictionary();
    CFDictionarySetValue(updated, primary, merged);
    CFRelease(merged);
    if (stream->configurations) CFRelease(stream->configurations);
    stream->configurations = updated;
    return 0;
}

int32_t setProperty(Object object, CFStringRef property, Object value)
{
    Stream *stream = storage(object);
    if (isKey(property, "kFigCaptureStreamProperty_FormatIndex")) {
        int32_t result = nativeSet(stream->native, property, value);
        if (result) return result;
        // SetFormatIndex always resets the primary output record (0x1b74a4d50).
        if (stream->configurations) CFRelease(stream->configurations);
        stream->configurations = nullptr;
        dispatch_sync(stream->service, ^{
            stream->video.enabled = false;
            if (stream->video.pool) CVPixelBufferPoolRelease(stream->video.pool);
            stream->video.pool = nullptr;
        });
        return 0;
    }
    if (isKey(property, "kFigCaptureStreamProperty_MultipleOutputSupportEnabled")) {
        // This flag enables the wrapper's callback protocol. It never reaches
        // the original H6 property or changes its ISPVersion=3 boundary.
        stream->protocolEnabled = CFBooleanGetValue(static_cast<CFBooleanRef>(value));
        return 0;
    }
    if (isKey(property, "kFigCaptureStreamProperty_VideoOutputHandlers")) {
        auto outputs = static_cast<CFDictionaryRef>(value);
        bool matched = false;
        Queue *queues[] = {&stream->video, &stream->still};
        for (Queue *output : queues) {
            CFStringRef name = output == &stream->still ? key("kFigCaptureStreamVideoOutputID_StillImage")
                                                       : key("kFigCaptureStreamVideoOutputID_PrimaryScaler");
            auto handlers = static_cast<CFDictionaryRef>(CFDictionaryGetValue(outputs, name));
            if (!handlers) continue;
            matched = true;
            auto handler = CFDictionaryGetValue(handlers, key("kFigCaptureStreamVideoOutputHandlerKey_PixelBufferHandler"));
            if (!handler) continue;
            PixelHandler copy = handler == kCFNull ? (PixelHandler)0 :
                reinterpret_cast<PixelHandler>(const_cast<void *>(Block_copy(handler)));
            HandlerUpdate update = {output, copy};
            dispatch_sync_f(stream->service, &update, updateHandler);
        }
        if (!matched) return unsupported;
        return 0;
    }
    if (isKey(property, "kFigCaptureStreamProperty_VideoOutputsEnabled")) {
        auto outputs = static_cast<CFDictionaryRef>(value);
        CFStringRef primary = key("kFigCaptureStreamVideoOutputID_PrimaryScaler");
        EnabledOutputs inspected = {primary, 0};
        CFDictionaryApplyFunction(outputs, inspectEnabledOutput, &inspected);
        if (inspected.status) return inspected.status;
        // Like the native setter, missing output IDs keep their current state.
        auto enabled = static_cast<CFBooleanRef>(CFDictionaryGetValue(outputs, primary));
        if (enabled) {
            EnabledUpdate update = {&stream->video, static_cast<bool>(CFBooleanGetValue(enabled))};
            dispatch_sync_f(stream->service, &update, updateEnabled);
        }
        return 0;
    }
    if (isKey(property, "kFigCaptureStreamProperty_VideoOutputConfigurations")) {
        return setConfiguration(stream, static_cast<CFDictionaryRef>(value));
    }
    return nativeSet(stream->native, property, value);
}

int32_t deviceCopyProperty(Object object, CFStringRef property, CFAllocatorRef allocator, Object *out)
{
    auto device = static_cast<Device *>(api.storage(object));
    if (isKey(property, "kFigCaptureDeviceProperty_StreamArray")) {
        *out = CFRetain(device->streams);
        return 0;
    }
    return nativeCopy(device->native, property, allocator, out);
}

int32_t deviceSetProperty(Object object, CFStringRef property, Object value)
{
    auto device = static_cast<Device *>(api.storage(object));
    return nativeSet(device->native, property, value);
}

int32_t createProcessingSession(Object object, CFAllocatorRef allocator,
                                CFDictionaryRef options, Object *out)
{
    auto device = static_cast<Device *>(api.storage(object));
    auto nativeClass = static_cast<const DeviceClass *>(api.vtable(device->native)->derived);
    return nativeClass->createProcessingSession(device->native, allocator, options, out);
}

void deviceFinalize(Object object)
{
    auto device = static_cast<Device *>(api.storage(object));
    if (device->streams) CFRelease(device->streams);
    if (device->native) CFRelease(device->native);
}

void deviceInvalidate(Object object)
{
    auto device = static_cast<Device *>(api.storage(object));
    if (device->streams) {
        for (CFIndex i = 0; i < CFArrayGetCount(device->streams); ++i) {
            Object stream = CFArrayGetValueAtIndex(device->streams, i);
            if (storage(stream)->started) stop(stream);
        }
    }
    api.vtable(device->native)->base->invalidate(device->native);
}

void nativeNotification(CFNotificationCenterRef center, void *observer,
                        CFNotificationName name, const void *, CFDictionaryRef payload)
{
    auto stream = static_cast<Stream *>(observer);
    // Same notification and real pool/metadata payload, with the public wrapper
    // as sender. CMNotificationCenterAddListener is a direct CF observer shim
    // on 17H35 (CoreMedia 0x186d00ecc).
    api.postNotification(center, name, stream->object, payload, 0);
}

const BaseClass streamBase = {1, sizeof(Stream), nullptr, nullptr, streamFinalize,
    nullptr, copyProperty, setProperty, nullptr, nullptr};
const StreamClass streamClass = {2, start, stop, addAttachments};
const VTable streamVTable = {0, &streamBase, &streamClass};
const BaseClass deviceBase = {1, sizeof(Device), nullptr, deviceInvalidate, deviceFinalize,
    nullptr, deviceCopyProperty, deviceSetProperty, nullptr, nullptr};
const DeviceClass deviceClass = {1, createProcessingSession, {nullptr, nullptr, nullptr}};
const VTable deviceVTable = {0, &deviceBase, &deviceClass};
} // namespace

extern "C" int32_t N51H6WrapCaptureStream(CFAllocatorRef allocator, CFTypeRef nativeStream,
                                         CFTypeRef nativeDevice, CFTypeRef *streamOut)
{
    pthread_once(&apiOnce, loadAPI);
    Object object = nullptr;
    int32_t result = api.createDerived(allocator, &streamVTable, api.streamClassID(), &object);
    if (result) return result;
    Stream *stream = storage(object);
    stream->object = object;
    stream->native = CFRetain(nativeStream);
    stream->device = CFRetain(nativeDevice);
    stream->service = dispatch_queue_create("org.n51.h6-single-output", DISPATCH_QUEUE_SERIAL);
    stream->video.owner = stream;
    stream->still.owner = stream;
    // H6 enqueues here only for a firmware-requested still capture.
    stream->still.enabled = true;
    CFNotificationCenterAddObserver(CFNotificationCenterGetLocalCenter(), stream,
        nativeNotification, nullptr, stream->native, CFNotificationSuspensionBehaviorDeliverImmediately);
    *streamOut = object;
    return 0;
}

extern "C" CFTypeRef N51H6CaptureStreamGetNativeStream(CFTypeRef stream)
{
    return storage(stream)->native;
}

extern "C" int32_t N51H6CaptureDeviceCreate(CFAllocatorRef allocator,
                                           CFDictionaryRef options, CFTypeRef *deviceOut)
{
    pthread_once(&apiOnce, loadAPI);
    Object nativeDevice = nullptr;
    int32_t result = api.createDevice(allocator, options, &nativeDevice);
    if (result) return result;
    Object object = nullptr;
    result = api.createDerived(allocator, &deviceVTable, api.deviceClassID(), &object);
    if (result) {
        CFRelease(nativeDevice);
        return result;
    }
    auto device = static_cast<Device *>(api.storage(object));
    device->native = nativeDevice;
    Object originalStreams = nullptr;
    result = nativeCopy(nativeDevice, key("kFigCaptureDeviceProperty_StreamArray"), allocator, &originalStreams);
    if (!result) {
        auto array = static_cast<CFArrayRef>(originalStreams);
        auto streams = CFArrayCreateMutable(allocator, CFArrayGetCount(array), &kCFTypeArrayCallBacks);
        device->streams = streams;
        for (CFIndex i = 0; i < CFArrayGetCount(array); ++i) {
            Object wrappedStream = nullptr;
            result = N51H6WrapCaptureStream(allocator, CFArrayGetValueAtIndex(array, i), nativeDevice, &wrappedStream);
            if (result) break;
            CFArrayAppendValue(streams, wrappedStream);
            CFRelease(wrappedStream);
        }
        CFRelease(originalStreams);
    }
    if (result) {
        CFRelease(object);
        return result;
    }
    *deviceOut = object;
    return 0;
}
