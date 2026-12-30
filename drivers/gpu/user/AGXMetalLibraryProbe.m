#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#include <simd/simd.h>
#include "AGXMetalAvailability.h"
#include <stddef.h>
#include <stdio.h>
#include <string.h>

// The byte offsets are the air.struct_type_info in 17H35 Measure.app/default.metallib.
typedef struct {
    matrix_float4x4 viewProj;
    vector_float3 camera, lineStart, lineEnd, label;
    vector_float2 viewport;
    float scale, dash, space, labelRadiusSquared, contentScale;
    int labelVisible, dashCount;
} DashedLineUniforms;
_Static_assert(sizeof(DashedLineUniforms) == 176 && offsetof(DashedLineUniforms, dashCount) == 160,
               "Measure dashed-line argument layout");

int AGXProbeMeasureLibrary(id<MTLDevice> device, NSString *path)
{
    NSError *error = nil;
#if AGX_TARGET_IOGPU
    id<MTLLibrary> library = [device newLibraryWithURL:[NSURL fileURLWithPath:path] error:&error];
#else
    id<MTLLibrary> library = [device newLibraryWithFile:path error:&error];
#endif
    if (!library) { fprintf(stderr, "Measure library: %s\n", error.localizedDescription.UTF8String); return 1; }
    id<MTLComputePipelineState> compute = [device newComputePipelineStateWithFunction:
        [library newFunctionWithName:@"dotsUpdate"] error:&error];
    if (!compute) { fprintf(stderr, "dotsUpdate: %s\n", error.localizedDescription.UTF8String); return 1; }
    MTLRenderPipelineDescriptor *pd = [MTLRenderPipelineDescriptor new];
    pd.vertexFunction = [library newFunctionWithName:@"personHeightVertexShader"];
    pd.fragmentFunction = [library newFunctionWithName:@"personHeightFragmentShader"];
    pd.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
    id<MTLRenderPipelineState> render = [device newRenderPipelineStateWithDescriptor:pd error:&error];
    if (!render) { fprintf(stderr, "personHeight: %s\n", error.localizedDescription.UTF8String); return 1; }
    MTLTextureDescriptor *td = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:
        MTLPixelFormatBGRA8Unorm width:8 height:8 mipmapped:NO];
    td.storageMode = MTLStorageModeShared;
    td.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    id<MTLTexture> mask = [device newTextureWithDescriptor:td], output = [device newTextureWithDescriptor:td];
    id<MTLCommandBuffer> cb = [[device newCommandQueue] commandBuffer];
    MTLRenderPassDescriptor *pass = [MTLRenderPassDescriptor renderPassDescriptor];
    pass.colorAttachments[0].texture = mask;
    pass.colorAttachments[0].loadAction = MTLLoadActionClear;
    pass.colorAttachments[0].storeAction = MTLStoreActionStore;
    pass.colorAttachments[0].clearColor = MTLClearColorMake(1,0,1,0);
    [[cb renderCommandEncoderWithDescriptor:pass] endEncoding];
    pass.colorAttachments[0].texture = output;
    pass.colorAttachments[0].clearColor = MTLClearColorMake(0,1,0,0);
    id<MTLRenderCommandEncoder> draw = [cb renderCommandEncoderWithDescriptor:pass];
    uint8_t person[64] = {0};
    person[49] = 1;  // isSegmentationRunning selects mask sampling and sets the output alpha to one.
    [draw setRenderPipelineState:render];
    [draw setFragmentTexture:mask atIndex:0];
    [draw setFragmentBytes:person length:sizeof person atIndex:0];
    [draw drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [draw endEncoding];
    DashedLineUniforms line = {
        .viewProj = matrix_identity_float4x4, .lineStart = {-0.5f,0,0}, .lineEnd = {0.5f,0,0},
        .viewport = {16,16}, .scale = 1, .dash = 2, .space = 2,
        .labelRadiusSquared = 4096, .contentScale = 1, .labelVisible = 1, .dashCount = 1
    };
    id<MTLBuffer> dots = [device newBufferWithLength:32 options:MTLResourceStorageModeShared];
    memset(dots.contents, 0xa5, 32);
    id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
    [enc setComputePipelineState:compute];
    [enc setBuffer:dots offset:0 atIndex:0];
    [enc setBytes:&line length:sizeof line atIndex:1];
    [enc dispatchThreadgroups:MTLSizeMake(1,1,1) threadsPerThreadgroup:MTLSizeMake(2,1,1)];
    [enc endEncoding];
    [cb commit];
    [cb waitUntilCompleted];
    if (cb.status != MTLCommandBufferStatusCompleted) {
        fprintf(stderr, "Measure command: %s\n", cb.error.localizedDescription.UTF8String);
        return 1;
    }
    const float *point = dots.contents;
    if (point[0] != 4 || point[1] != 8 || point[2] != 0) {
        fprintf(stderr, "dotsUpdate returned (%g,%g,%g)\n", point[0],point[1],point[2]); return 1;
    }
    const uint8_t *bytes = dots.contents;
    for (unsigned i = 16; i < 32; ++i) if (bytes[i] != 0xa5) return 1;
    uint32_t pixels[64];
    [output getBytes:pixels bytesPerRow:32 fromRegion:MTLRegionMake2D(0,0,8,8) mipmapLevel:0];
    for (unsigned i = 0; i < 64; ++i) {
        if (pixels[i] != 0xffff00ff) { fprintf(stderr, "personHeight pixel %u = %08x\n", i,pixels[i]); return 1; }
    }
    puts("{\"stage\":\"measure-metallib\",\"dotsUpdate\":[4,8,0],\"personHeight_pixels\":64}");
    return 0;
}
