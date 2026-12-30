/* Native Metal verification for the retained AGXMetalA7 plugin.
 * Exercises framework loading, compiler connection, a compute dispatch and
 * an offscreen render. Success requires AGXA7Device and actual GPU results.
 */
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#include <mach/mach.h>
#include <mach/mach_time.h>
#include <dlfcn.h>
#include <mach-o/dyld.h>
#include <objc/message.h>
#include <objc/runtime.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <math.h>
#include "AGXMetalAvailability.h"

/* iOS ships these IOKit entry points without public SDK headers. */
typedef mach_port_t io_service_t;
typedef mach_port_t io_connect_t;
extern const mach_port_t kIOMasterPortDefault;
extern CFMutableDictionaryRef IOServiceMatching(const char *) CF_RETURNS_RETAINED;
extern io_service_t IOServiceGetMatchingService(mach_port_t, CFDictionaryRef CF_RELEASES_ARGUMENT);
extern kern_return_t IORegistryEntryGetRegistryEntryID(io_service_t, uint64_t *);
extern kern_return_t IOServiceOpen(io_service_t, task_port_t, uint32_t, io_connect_t *);
extern kern_return_t IOServiceClose(io_connect_t);
extern kern_return_t IOObjectRelease(mach_port_t);
extern int AGXProbeMeasureLibrary(id<MTLDevice>, NSString *);
extern int AGXProbeMPSGraph(id<MTLDevice>);
#if AGX_TARGET_HAS_METAL23
extern int AGXProbeMetal23(id<MTLDevice>) API_AVAILABLE(ios(14.0));
#endif

static int report(NSString *stage, NSString *message)
{
    NSData *json = [NSJSONSerialization dataWithJSONObject:@{@"stage":stage, @"result":message} options:0 error:NULL];
    fwrite(json.bytes, 1, json.length, stdout);
    fputc('\n', stdout);
    return 1;
}

static void reportMetal22Features(id<MTLDevice> device)
{
    NSMutableDictionary *values = [@{
        @"stage": @"features", @"Apple1": @([device supportsFamily:MTLGPUFamilyApple1]),
        @"Apple2": @([device supportsFamily:MTLGPUFamilyApple2]),
        @"Common1": @([device supportsFamily:MTLGPUFamilyCommon1]), @"unified": @(device.hasUnifiedMemory),
        @"view1": @([device supportsVertexAmplificationCount:1]),
        @"view2": @([device supportsVertexAmplificationCount:2]),
        @"rasterRate1": @([device supportsRasterizationRateMapWithLayerCount:1])
    } mutableCopy];
    for (NSString *name in @[@"supportsPlacementHeaps", @"supportsTextureSwizzle", @"supportsSparseTextures",
             @"supportsGFXIndirectCommandBuffers", @"supportsCMPIndirectCommandBuffers",
             @"supportsShaderMinLODClamp", @"supportsSIMDGroup", @"supportsASTCHDRTextureCompression",
             @"supportsMSAADepthResolve"]) {
        values[name] = @(((BOOL (*)(id, SEL))objc_msgSend)(device, NSSelectorFromString(name)));
    }
    NSData *json = [NSJSONSerialization dataWithJSONObject:values options:0 error:NULL];
    fwrite(json.bytes, 1, json.length, stdout);
    fputc('\n', stdout);
}

static int loadPlugins(NSString *directory)
{
#if AGX_TARGET_IOGPU
    NSArray *plugins = @[@"AGXMetalA7", @"AppleMetalGLRenderer"];
#else
    NSArray *plugins = @[@"AGXMetalA7", @"AGXGLDriver"];
#endif
    for (NSString *name in plugins) {
        NSString *bundle = [directory stringByAppendingPathComponent:
            [name stringByAppendingString:@".bundle"]];
        NSString *path = [bundle stringByAppendingPathComponent:name];
        if (!dlopen(path.fileSystemRepresentation, RTLD_NOW | RTLD_LOCAL))
            return report(@"plugin-load", [NSString stringWithUTF8String:dlerror()]);
        BOOL mapped = NO;
        for (uint32_t i = 0; i < _dyld_image_count(); ++i)
            if (!strcmp(_dyld_get_image_name(i), path.fileSystemRepresentation)) mapped = YES;
        if (!mapped) return report(@"plugin-image", @"requested image was not mapped");
        NSDictionary *info = [NSDictionary dictionaryWithContentsOfFile:
            [bundle stringByAppendingPathComponent:@"Info.plist"]];
        NSString *principal = info[@"NSPrincipalClass"];
        Class cls = principal ? NSClassFromString(principal) : Nil;
        const char *image = cls ? class_getImageName(cls) : NULL;
        NSDictionary *result = @{@"stage":@"plugin-loaded", @"plugin":name,
            @"image":path, @"principal":principal ?: @"",
            @"principal_image":image ? [NSString stringWithUTF8String:image] : @""};
        NSData *json = [NSJSONSerialization dataWithJSONObject:result options:0 error:NULL];
        fwrite(json.bytes, 1, json.length, stdout);
        fputc('\n', stdout);
        fflush(stdout);
    }
    return 0;
}

static int openService(void)
{
    io_service_t service = IOServiceGetMatchingService(kIOMasterPortDefault,
        IOServiceMatching("AGXAcceleratorG3_B0"));
    if (!service) return report(@"service", @"AGXAcceleratorG3_B0 is not published");
    uint64_t entry = 0;
    IORegistryEntryGetRegistryEntryID(service, &entry);
    int failed = 0;
    const uint32_t types[] = {1, AGX_TARGET_IOGPU ? 0x21 : 2};
    for (unsigned i = 0; i < sizeof(types) / sizeof(types[0]); ++i) {
        uint32_t type = types[i];
        io_connect_t connection = MACH_PORT_NULL;
        kern_return_t opened = IOServiceOpen(service, mach_task_self(), type, &connection);
        kern_return_t closed = opened == KERN_SUCCESS ? IOServiceClose(connection) : opened;
        printf("{\"stage\":\"service-open-close\",\"registry_id\":%llu,\"type\":%u,"
            "\"open\":%u,\"close\":%u}\n", (unsigned long long)entry, type,
            (unsigned)opened, (unsigned)closed);
        fflush(stdout);
        failed |= opened != KERN_SUCCESS || closed != KERN_SUCCESS;
    }
    IOObjectRelease(service);
    return failed;
}

static int verifyMetal22Resources(id<MTLDevice> device, BOOL placement)
{
    MTLTextureDescriptor *desc = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:
        MTLPixelFormatBGRA8Unorm width:8 height:8 mipmapped:NO];
    desc.storageMode = MTLStorageModePrivate;
    desc.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    id<MTLTexture> target, alias;
    id<MTLBuffer> resident = nil;
    id<MTLHeap> heap = nil;
    if (placement) {
        MTLHeapDescriptor *hd = [MTLHeapDescriptor new];
        hd.type = MTLHeapTypePlacement;
        hd.storageMode = MTLStorageModePrivate;
        hd.hazardTrackingMode = MTLHazardTrackingModeTracked;
        MTLResourceOptions opts = hd.resourceOptions;
        MTLSizeAndAlign bs = [device heapBufferSizeAndAlignWithLength:256 options:opts];
        MTLSizeAndAlign ts = [device heapTextureSizeAndAlignWithDescriptor:desc];
        NSUInteger bufferOffset = bs.align;
        NSUInteger textureOffset = (bufferOffset + bs.size + ts.align - 1) & ~(ts.align - 1);
        hd.size = textureOffset + ts.size;
        heap = [device newHeapWithDescriptor:hd];
        if (!heap || heap.type != hd.type || heap.hazardTrackingMode != hd.hazardTrackingMode)
            return report(@"placement-heap", @"heap type or tracking mode mismatch");
        resident = [heap newBufferWithLength:256 options:opts offset:bufferOffset];
        target = [heap newTextureWithDescriptor:desc offset:textureOffset];
        if (!resident || !target || resident.heap != heap || target.heap != heap ||
            resident.heapOffset != bufferOffset || target.heapOffset != textureOffset)
            return report(@"placement-offset", @"resource identity or offset mismatch");
        printf("{\"stage\":\"placement\",\"buffer_offset\":%lu,\"texture_offset\":%lu}\n",
               (unsigned long)resident.heapOffset, (unsigned long)target.heapOffset);
        alias = target;
    } else {
        target = [device newSharedTextureWithDescriptor:desc];
        MTLSharedTextureHandle *handle = [target newSharedTextureHandle];
        alias = handle ? [device newSharedTextureWithHandle:handle] : nil;
        if (!target.isShareable || !alias.isShareable || alias == target)
            return report(@"shared-handle", @"could not reopen shareable texture");
    }
    if (target.isSparse || target.firstMipmapInTail || target.tailSizeInBytes)
        return report(@"texture-tail", @"unexpected non-sparse mip tail");
    id<MTLCommandQueue> queue = [device newCommandQueue];
    id<MTLCommandBuffer> cb = [queue commandBuffer];
    MTLRenderPassDescriptor *pass = [MTLRenderPassDescriptor renderPassDescriptor];
    pass.colorAttachments[0].texture = target;
    pass.colorAttachments[0].loadAction = MTLLoadActionClear;
    pass.colorAttachments[0].storeAction = MTLStoreActionStore;
    pass.colorAttachments[0].clearColor = MTLClearColorMake(0, 1, 0, 1);
    id<MTLRenderCommandEncoder> draw = [cb renderCommandEncoderWithDescriptor:pass];
    [draw setVertexAmplificationCount:1 viewMappings:NULL];
    if (placement) {
        [draw useHeap:heap stages:MTLRenderStageFragment];
        id<MTLHeap> heaps[] = {heap};
        [draw useHeaps:heaps count:1 stages:MTLRenderStageVertex];
        [draw useResource:resident usage:MTLResourceUsageRead stages:MTLRenderStageVertex];
        id<MTLResource> resources[] = {resident};
        [draw useResources:resources count:1 usage:MTLResourceUsageWrite stages:MTLRenderStageFragment];
    }
    [draw endEncoding];
    id<MTLTexture> copy = [device newTextureWithDescriptor:desc];
    id<MTLBuffer> readback = [device newBufferWithLength:2304 options:MTLResourceStorageModeShared];
    memset(readback.contents, 0, readback.length);
    id<MTLBlitCommandEncoder> blit = [cb blitCommandEncoder];
    [blit copyFromTexture:alias toTexture:copy];
    [blit copyFromTexture:copy sourceSlice:0 sourceLevel:0 sourceOrigin:MTLOriginMake(0,0,0)
        sourceSize:MTLSizeMake(8,8,1) toBuffer:readback destinationOffset:0
        destinationBytesPerRow:256 destinationBytesPerImage:2048];
    if (placement) {
        [blit fillBuffer:resident range:NSMakeRange(0,256) value:0x5a];
        [blit copyFromBuffer:resident sourceOffset:0 toBuffer:readback destinationOffset:2048 size:256];
    }
    [blit endEncoding];
    [cb commit];
    [cb waitUntilCompleted];
    if (cb.status != MTLCommandBufferStatusCompleted)
        return report(@"resource-submit", cb.error.localizedDescription ?: @"command buffer failed");
    const uint8_t green[] = {0,255,0,255};
    const uint8_t *bytes = readback.contents;
    for (unsigned y = 0; y < 8; ++y)
        for (unsigned x = 0; x < 8; ++x)
            if (memcmp(bytes + 256*y + 4*x, green, sizeof green))
                return report(@"resource-readback", @"texture pixel mismatch");
    if (placement)
        for (NSUInteger i = 2048; i < 2304; ++i)
            if (bytes[i] != 0x5a) return report(@"placement-readback", @"buffer byte mismatch");
    printf("{\"stage\":\"%s\",\"gpu_green_pixels\":64,\"gpu_buffer_bytes\":%u}\n",
           placement ? "placement-complete" : "shared-complete", placement ? 256 : 0);
    return 0;
}

static int verifyDepth16(id<MTLDevice> device, unsigned width, unsigned height,
                         BOOL multisample, BOOL heapView)
{
    MTLTextureDescriptor *td = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:
        MTLPixelFormatDepth16Unorm width:width height:height mipmapped:NO];
    td.storageMode = MTLStorageModePrivate;
    td.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    if (multisample) {
        td.textureType = MTLTextureType2DMultisample;
        td.sampleCount = 4;
    }
    id<MTLTexture> depth, readTexture;
    if (heapView) {
        td.usage |= MTLTextureUsagePixelFormatView;
        MTLSizeAndAlign allocation = [device heapTextureSizeAndAlignWithDescriptor:td];
        MTLHeapDescriptor *hd = [MTLHeapDescriptor new];
        hd.type = MTLHeapTypePlacement;
        hd.storageMode = MTLStorageModePrivate;
        hd.hazardTrackingMode = MTLHazardTrackingModeTracked;
        hd.size = allocation.align + allocation.size;
        id<MTLHeap> heap = [device newHeapWithDescriptor:hd];
        depth = [heap newTextureWithDescriptor:td offset:allocation.align];
        if (!depth || depth.heap != heap || depth.heapOffset != allocation.align)
            return report(@"depth16-heap", @"texture placement mismatch");
        readTexture = [depth newTextureViewWithPixelFormat:td.pixelFormat];
    } else {
        depth = [device newTextureWithDescriptor:td];
        readTexture = depth;
    }
    if (!readTexture || depth.pixelFormat != td.pixelFormat || depth.usage != td.usage ||
        readTexture.width != width || readTexture.height != height || readTexture.sampleCount != td.sampleCount)
        return report(@"depth16-texture", @"texture descriptor mismatch");
    td.usage = MTLTextureUsageRenderTarget;
    td.pixelFormat = MTLPixelFormatBGRA8Unorm;
    id<MTLTexture> msColor = multisample ? [device newTextureWithDescriptor:td] : nil;
    td.textureType = MTLTextureType2D;
    td.sampleCount = 1;
    td.storageMode = MTLStorageModeShared;
    id<MTLTexture> color = [device newTextureWithDescriptor:td];
    NSString *source = @"#include <metal_stdlib>\nusing namespace metal;\n"
        "vertex float4 depth_vertex(uint i [[vertex_id]], constant float &z [[buffer(0)]]) {"
        "const float2 p[3] = {float2(-1,-1),float2(3,-1),float2(-1,3)}; return float4(p[i],z,1); }\n"
        "fragment float4 depth_fragment() { return float4(0,1,0,1); }\n"
        "struct DepthOutput { float4 color [[color(0)]]; float depth [[depth(any)]]; };\n"
        "fragment DepthOutput depth_by_sample(float4 p [[position]], uint s [[sample_id]]) {"
        " return {float4(0,1,0,1), p.z + float(s)/64.0f}; }\n"
        "kernel void depth_filter(depth2d<float> d [[texture(0)]], device float *out [[buffer(0)]]) {"
        " constexpr sampler s(coord::normalized, filter::linear, address::clamp_to_edge);"
        " out[0] = d.sample(s,float2(0.5f),level(0)); }\n"
        "kernel void depth_ms(depth2d_ms<float, access::read> d [[texture(0)]],"
        " device float4 *out [[buffer(0)]], constant uint2 &extent [[buffer(1)]],"
        " uint2 xy [[thread_position_in_grid]]) {"
        " if (all(xy == 0u)) out[extent.x*extent.y]=float4(d.get_width(),d.get_height(),d.get_num_samples(),1);"
        " out[xy.y*extent.x+xy.x]=float4(d.read(xy,0),d.read(xy,1),d.read(xy,2),d.read(xy,3)); }";
    NSError *error = nil;
    id<MTLLibrary> library = [device newLibraryWithSource:source options:nil error:&error];
    if (!library) return report(@"depth16-library", error.localizedDescription);
    MTLRenderPipelineDescriptor *pd = [MTLRenderPipelineDescriptor new];
    pd.vertexFunction = [library newFunctionWithName:@"depth_vertex"];
    pd.fragmentFunction = [library newFunctionWithName:multisample ? @"depth_by_sample" : @"depth_fragment"];
    pd.depthAttachmentPixelFormat = MTLPixelFormatDepth16Unorm;
#if AGX_TARGET_IOGPU
    pd.rasterSampleCount = depth.sampleCount;
#else
    pd.sampleCount = depth.sampleCount;
#endif
    pd.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
    id<MTLRenderPipelineState> pipeline = [device newRenderPipelineStateWithDescriptor:pd error:&error];
    if (!pipeline) return report(@"depth16-pipeline", error.localizedDescription);
    id<MTLComputePipelineState> sample = [device newComputePipelineStateWithFunction:
        [library newFunctionWithName:multisample ? @"depth_ms" : @"depth_filter"] error:&error];
    if (!sample) return report(@"depth16-sampling-pipeline", error.localizedDescription);
    MTLDepthStencilDescriptor *sd = [MTLDepthStencilDescriptor new];
    sd.depthCompareFunction = MTLCompareFunctionLess;
    sd.depthWriteEnabled = YES;
    id<MTLDepthStencilState> state = [device newDepthStencilStateWithDescriptor:sd];
    id<MTLCommandQueue> queue = [device newCommandQueue];
    MTLRenderPassDescriptor *pass = [MTLRenderPassDescriptor renderPassDescriptor];
    pass.depthAttachment.texture = depth;
    pass.depthAttachment.loadAction = MTLLoadActionClear;
    pass.depthAttachment.storeAction = MTLStoreActionStore;
    pass.depthAttachment.clearDepth = 0.25;
    id<MTLCommandBuffer> cb = [queue commandBuffer];
    [[cb renderCommandEncoderWithDescriptor:pass] endEncoding];
    [cb commit];
    [cb waitUntilCompleted];
    if (cb.status != MTLCommandBufferStatusCompleted)
        return report(@"depth16-clear", cb.error.localizedDescription);
    puts("{\"stage\":\"depth16-clear\",\"result\":\"completed\"}");

    cb = [queue commandBuffer];
    pass.depthAttachment.loadAction = MTLLoadActionLoad;
    pass.colorAttachments[0].texture = multisample ? msColor : color;
    if (multisample) pass.colorAttachments[0].resolveTexture = color;
    pass.colorAttachments[0].clearColor = MTLClearColorMake(0,0,0,1);
    pass.colorAttachments[0].loadAction = MTLLoadActionClear;
    pass.colorAttachments[0].storeAction = multisample ? MTLStoreActionMultisampleResolve : MTLStoreActionStore;
    id<MTLRenderCommandEncoder> draw = [cb renderCommandEncoderWithDescriptor:pass];
    [draw setRenderPipelineState:pipeline];
    [draw setDepthStencilState:state];
    for (NSUInteger side = 0; side < 2; ++side) {
        float z = side ? 0.125f : 0.5f;
        [draw setVertexBytes:&z length:sizeof z atIndex:0];
        unsigned split = width / 2;
        [draw setScissorRect:(MTLScissorRect){side ? split : 0, 0, side ? width - split : split, height}];
        [draw drawPrimitives:MTLPrimitiveTypeTriangle vertexStart:0 vertexCount:3];
    }
    [draw endEncoding];
    id<MTLBuffer> bytes = nil;
    unsigned pitch = (2 * width + 255) & ~255u;
    if (!multisample) {
        bytes = [device newBufferWithLength:pitch * height options:MTLResourceStorageModeShared];
        memset(bytes.contents, 0xa5, bytes.length);
        id<MTLBlitCommandEncoder> blit = [cb blitCommandEncoder];
        [blit copyFromTexture:depth sourceSlice:0 sourceLevel:0 sourceOrigin:MTLOriginMake(0,0,0)
            sourceSize:MTLSizeMake(width,height,1) toBuffer:bytes destinationOffset:0
            destinationBytesPerRow:pitch destinationBytesPerImage:pitch * height];
        [blit endEncoding];
    }
    unsigned count = width * height;
    id<MTLBuffer> sampled = [device newBufferWithLength:multisample ? 16 * (count + 1) : 4
        options:MTLResourceStorageModeShared];
    memset(sampled.contents, 0xa5, sampled.length);
    id<MTLComputeCommandEncoder> reader = [cb computeCommandEncoder];
    [reader setComputePipelineState:sample];
    [reader setTexture:readTexture atIndex:0];
    [reader setBuffer:sampled offset:0 atIndex:0];
    if (multisample) {
        uint32_t extent[] = {width, height};
        [reader setBytes:extent length:sizeof extent atIndex:1];
    }
    [reader dispatchThreadgroups:MTLSizeMake(1,multisample ? height : 1,1)
        threadsPerThreadgroup:MTLSizeMake(multisample ? width : 1,1,1)];
    [reader endEncoding];
    [cb commit];
    [cb waitUntilCompleted];
    if (cb.status != MTLCommandBufferStatusCompleted)
        return report(@"depth16-submit", cb.error.localizedDescription);
    if (multisample) {
        const float *shape = (const float *)sampled.contents + 4 * count;
        if (shape[0] != width || shape[1] != height || shape[2] != 4)
            return report(@"depth16-shader-size", [NSString stringWithFormat:@"%g x %g, %g samples",
                shape[0], shape[1], shape[2]]);
    }
    NSMutableData *colors = [NSMutableData dataWithLength:4 * count];
    uint32_t *pixels = colors.mutableBytes;
    [color getBytes:pixels bytesPerRow:4 * width fromRegion:MTLRegionMake2D(0,0,width,height) mipmapLevel:0];
    for (unsigned y = 0; y < height; ++y) {
        for (unsigned x = 0; x < width; ++x) {
            BOOL far = x < width / 2;
            uint16_t expected = far ? 0x4000 : 0x2000;
            uint32_t pixel = far ? 0xff000000 : 0xff00ff00;
            unsigned index = y * width + x;
            const uint16_t *words = bytes.contents;
            if ((!multisample && words[y*pitch/2+x] != expected) || pixels[index] != pixel)
                return report(@"depth16-readback", [NSString stringWithFormat:
                    @"(%u,%u) depth=%04x color=%08x expected=%04x/%08x", x, y,
                    multisample ? 0 : words[y*pitch/2+x], pixels[index], expected, pixel]);
            if (multisample) {
                const float *samples = (const float *)sampled.contents + 4 * index;
                for (unsigned i = 0; i < 4; ++i)
                    if (!(fabsf(samples[i] - (expected + (far ? 0 : 0x400*i)) / 65535.0f) < 0.00002f))
                        return report(@"depth16-sample", [NSString stringWithFormat:
                            @"(%u,%u) sample %u = %g", x, y, i, samples[i]]);
            }
        }
    }
    if (!multisample && !(fabsf(*(const float *)sampled.contents - 12288.0f / 65535.0f) < 0.00002f))
        return report(@"depth16-filter", [NSString stringWithFormat:@"linear sample = %g", *(const float *)sampled.contents]);
    printf("{\"stage\":\"depth16-complete\",\"width\":%u,\"height\":%u,\"heap_view\":%s,"
           "\"far_rejected\":%u,\"near_passed\":%u,"
           "\"depth_words\":%u,\"sample_count\":%u,\"gpu_samples_checked\":%u}\n",
        width, height, heapView ? "true" : "false", (width/2)*height, (width-width/2)*height,
        multisample ? 0 : count, multisample ? 4 : 1, multisample ? 4*count : 1);
    return 0;
}

int main(int argc, const char *argv[])
{
    setbuf(stdout, NULL);
    @autoreleasepool {
        if (argc == 2 && !strcmp(argv[1], "--service-only")) return openService();
        if (argc == 3 && !strcmp(argv[1], "--plugins-only"))
            return loadPlugins([NSString stringWithUTF8String:argv[2]]);
        BOOL default22 = argc == 2 && !strcmp(argv[1], "--metal22-default");
        BOOL metal22 = default22 || (argc == 2 && !strcmp(argv[1], "--metal22"));
        BOOL heap22 = argc == 2 && !strcmp(argv[1], "--metal22-heap");
        BOOL shared22 = argc == 2 && !strcmp(argv[1], "--metal22-shared");
        BOOL msDepth = argc == 2 && !strcmp(argv[1], "--metal22-depth-msaa");
        BOOL depth22 = msDepth || (argc == 2 && !strcmp(argv[1], "--metal22-depth"));
        BOOL measure = argc == 3 && !strcmp(argv[1], "--metal22-measure");
        BOOL mpsgraph = argc == 2 && !strcmp(argv[1], "--mpsgraph");
        BOOL freshCompiler = metal22 || (argc == 2 && !strcmp(argv[1], "--fresh-compiler"));
        if (argc != 1 && !freshCompiler && !heap22 && !shared22 && !depth22 && !measure && !mpsgraph
#if AGX_TARGET_HAS_METAL23
            && !(argc == 2 && !strcmp(argv[1], "--metal23"))
#endif
        ) {
            fprintf(stderr, "usage: %s [--fresh-compiler | --metal22 | --metal22-default | --metal22-heap | --metal22-shared | --metal22-depth | --metal22-depth-msaa | --metal22-measure FILE"
#if AGX_TARGET_HAS_METAL23
                " | --metal23"
#endif
                " | --mpsgraph | --service-only | --plugins-only EXTENSIONS_DIRECTORY]\n", argv[0]);
            return 2;
        }
#if !AGX_TARGET_HAS_METAL23
        if (mpsgraph) return AGXProbeMPSGraph(nil);
#endif
        id<MTLDevice> device = MTLCreateSystemDefaultDevice();
        NSString *className = NSStringFromClass([device class]);
        if (![className isEqualToString:@"AGXA7Device"])
            return report(@"device", className ?: @"no-device");
        if (mpsgraph) return AGXProbeMPSGraph(device);
#if AGX_TARGET_HAS_METAL23
        if (argc == 2 && !strcmp(argv[1], "--metal23")) return AGXProbeMetal23(device);
#endif
        if (heap22 || shared22) return verifyMetal22Resources(device, heap22);
        if (msDepth) return verifyDepth16(device, 16, 8, YES, NO) ||
            verifyDepth16(device, 65, 17, YES, NO) || verifyDepth16(device, 31, 65, YES, YES) ||
            verifyDepth16(device, 32, 32, YES, NO);
        if (depth22) return verifyDepth16(device, 16, 8, NO, NO);
        if (measure) return AGXProbeMeasureLibrary(device, [NSString stringWithUTF8String:argv[2]]);
        NSString *kernel = @"kernel void gpu_probe(device uint *out [[buffer(0)]], uint i [[thread_position_in_grid]])"
            " { out[i] = 0x01020304u ^ i; }\n";
        NSString *kernelName = @"gpu_probe", *vertexName = @"probe_vertex", *fragmentName = @"probe_fragment";
        if (metal22) {
            if (![device supportsFamily:MTLGPUFamilyApple1] || ![device supportsFamily:MTLGPUFamilyCommon1] ||
                [device supportsFamily:MTLGPUFamilyApple2])
                return report(@"family", @"unexpected A7 GPU family");
            reportMetal22Features(device);
            kernel = @"#if __METAL_VERSION__ != 220\n#error Expected Metal 2.2\n#endif\n"
                "constant uint mask [[function_constant(0)]];\n"
                "template<typename T> kernel void compute_body(device T *out [[buffer(0)]],"
                " uint i [[thread_position_in_grid]]) { out[i] = mask ^ i; }\n"
                "template [[host_name(\"gpu_probe\")]] kernel void compute_body<uint>(device uint *, uint);\n";
        }
        NSString *source = [@"#include <metal_stdlib>\nusing namespace metal;\n" stringByAppendingString:kernel];
        source = [source stringByAppendingString:@"vertex float4 probe_vertex(uint i [[vertex_id]])"
            " { const float2 p[3] = {float2(-1,-1), float2(3,-1), float2(-1,3)}; return float4(p[i],0,1); }\n"
            "fragment float4 probe_fragment() { return float4(1,0,0,1); }\n"];
        if (freshCompiler) {
            // Unique entry points bypass both source and pipeline cache keys.
            NSString *suffix = [NSString stringWithFormat:@"_%x_%llx", getpid(),
                (unsigned long long)mach_absolute_time()];
            kernelName = [kernelName stringByAppendingString:suffix];
            vertexName = [vertexName stringByAppendingString:suffix];
            fragmentName = [fragmentName stringByAppendingString:suffix];
            source = [source stringByReplacingOccurrencesOfString:@"gpu_probe" withString:kernelName];
            source = [source stringByReplacingOccurrencesOfString:@"probe_vertex" withString:vertexName];
            source = [source stringByReplacingOccurrencesOfString:@"probe_fragment" withString:fragmentName];
            printf("{\"stage\":\"compiler-input\",\"fresh\":true,\"kernel\":\"%s\"}\n", kernelName.UTF8String);
        }
        NSError *error = nil;
        MTLCompileOptions *options = [MTLCompileOptions new];
        options.languageVersion = metal22 ? MTLLanguageVersion2_2 : MTLLanguageVersion2_1;
        id<MTLLibrary> library = [device newLibraryWithSource:source options:default22 ? nil : options error:&error];
        if (!library)
            return report(@"compiler", error.localizedDescription);
        printf("{\"stage\":\"compiler\",\"result\":\"ok\",\"language\":\"%s\"}\n", metal22 ? "2.2" : "2.1");
        id<MTLFunction> function;
        if (metal22) {
            MTLFunctionConstantValues *constants = [MTLFunctionConstantValues new];
            uint32_t mask = 0x01020304;
            [constants setConstantValue:&mask type:MTLDataTypeUInt atIndex:0];
            function = [library newFunctionWithName:kernelName constantValues:constants error:&error];
            if (!function) return report(@"function-specialization", error.localizedDescription);
        } else {
            function = [library newFunctionWithName:kernelName];
        }
        id<MTLComputePipelineState> compute = [device newComputePipelineStateWithFunction:function error:&error];
        if (!compute)
            return report(@"compute-pipeline", error.localizedDescription);
        puts("{\"stage\":\"compute-pipeline\",\"result\":\"ok\"}");
        id<MTLBuffer> buffer = [device newBufferWithLength:4096 options:MTLResourceStorageModeShared];
        memset(buffer.contents, 0, 4096);
        id<MTLCommandQueue> queue = [device newCommandQueue];
        id<MTLCommandBuffer> command = [queue commandBuffer];
        id<MTLComputeCommandEncoder> encoder = [command computeCommandEncoder];
        [encoder setComputePipelineState:compute];
        [encoder setBuffer:buffer offset:0 atIndex:0];
        [encoder dispatchThreadgroups:MTLSizeMake(32,1,1) threadsPerThreadgroup:MTLSizeMake(32,1,1)];
        [encoder endEncoding];
        [command commit];
        [command waitUntilCompleted];
        if (command.status != MTLCommandBufferStatusCompleted)
            return report(@"compute-submit", command.error.localizedDescription);
        uint32_t *values = buffer.contents;
        for (uint32_t i=0; i<1024; ++i)
            if (values[i] != (UINT32_C(0x01020304) ^ i))
                return report(@"compute-output", @"mismatch");
        puts("{\"stage\":\"compute-output\",\"compute_words\":1024}");
        MTLRenderPipelineDescriptor *pipeline = [MTLRenderPipelineDescriptor new];
        pipeline.vertexFunction = [library newFunctionWithName:vertexName];
        pipeline.fragmentFunction = [library newFunctionWithName:fragmentName];
        pipeline.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
        id<MTLRenderPipelineState> render = [device newRenderPipelineStateWithDescriptor:pipeline error:&error];
        if (!render)
            return report(@"render-pipeline", error.localizedDescription);
        puts("{\"stage\":\"render-pipeline\",\"result\":\"ok\"}");
        MTLTextureDescriptor *textureDescriptor = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:
            MTLPixelFormatBGRA8Unorm width:64 height:64 mipmapped:NO];
        textureDescriptor.storageMode = MTLStorageModeShared;
        textureDescriptor.usage = MTLTextureUsageRenderTarget;
        id<MTLTexture> texture = [device newTextureWithDescriptor:textureDescriptor];
        MTLRenderPassDescriptor *pass = [MTLRenderPassDescriptor renderPassDescriptor];
        pass.colorAttachments[0].texture = texture;
        pass.colorAttachments[0].loadAction = MTLLoadActionClear;
        pass.colorAttachments[0].storeAction = MTLStoreActionStore;
        pass.colorAttachments[0].clearColor = MTLClearColorMake(0,0,0,1);
        command = [queue commandBuffer];
        id<MTLRenderCommandEncoder> draw = [command renderCommandEncoderWithDescriptor:pass];
        [draw setRenderPipelineState:render];
        [draw drawPrimitives:MTLPrimitiveTypeTriangle vertexStart:0 vertexCount:3];
        [draw endEncoding];
        [command commit];
        [command waitUntilCompleted];
        if (command.status != MTLCommandBufferStatusCompleted)
            return report(@"render-submit", command.error.localizedDescription);
        uint8_t pixel[4] = {0};
        [texture getBytes:pixel bytesPerRow:4 fromRegion:MTLRegionMake2D(32,32,1,1) mipmapLevel:0];
        const uint8_t red[4] = {0,0,255,255};
        if (memcmp(pixel,red,4))
            return report(@"render-output", @"mismatch");
        printf("{\"stage\":\"complete\",\"class\":\"AGXA7Device\",\"compute_words\":1024,\"render_pixel\":[0,0,255,255]}\n");
    }
    return 0;
}
