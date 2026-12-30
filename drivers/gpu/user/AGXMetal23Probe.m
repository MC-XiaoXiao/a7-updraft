#include "AGXMetalAvailability.h"
#if AGX_TARGET_HAS_METAL23
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#include <mach/mach_time.h>
#include <stdio.h>

API_AVAILABLE(ios(14.0))
static int verifyDescriptors(id<MTLDevice> device, BOOL explicitVersion)
{
    NSString *entry = [NSString stringWithFormat:@"metal23_%llx",
        (unsigned long long)mach_absolute_time()];
    NSString *source = [NSString stringWithFormat:
        @"#include <metal_stdlib>\nusing namespace metal;\n"
#if AGX_TARGET_IOGPU
         "#if __METAL_VERSION__ != %d\n#error Unexpected Metal language version\n#endif\n"
#else
         "#if __METAL_VERSION__ != 230\n#error Expected Metal 2.3\n#endif\n"
#endif
         "constant uint mask [[function_constant(0)]];\n"
         "kernel void %@(device uint *data [[buffer(0)]], uint i [[thread_position_in_grid]])"
         " { data[i] = mask ^ i; }",
#if AGX_TARGET_IOGPU
         explicitVersion ? 230 : (AGX_TARGET_IOS17 ? 310 : 300),
#endif
         entry];
    MTLCompileOptions *options = explicitVersion ? [MTLCompileOptions new] : nil;
    if (options) options.languageVersion = MTLLanguageVersion2_3;
    NSError *error = nil;
    id<MTLLibrary> library = [device newLibraryWithSource:source options:options error:&error];
    if (!library) {
        fprintf(stderr, "Metal 2.3 source: %s\n", error.localizedDescription.UTF8String);
        return 1;
    }

    uint32_t mask = 0x10293847;
    MTLFunctionDescriptor *functionDescriptor = [MTLFunctionDescriptor functionDescriptor];
    functionDescriptor.name = entry;
    functionDescriptor.constantValues = [MTLFunctionConstantValues new];
    [functionDescriptor.constantValues setConstantValue:&mask type:MTLDataTypeUInt atIndex:0];
    id<MTLFunction> function = [library newFunctionWithDescriptor:functionDescriptor error:&error];
    if (!function) {
        fprintf(stderr, "MTLFunctionDescriptor: %s\n", error.localizedDescription.UTF8String);
        return 1;
    }
    __attribute__((objc_precise_lifetime)) id<MTLComputePipelineState> pipeline =
        [device newComputePipelineStateWithFunction:function error:&error];
    if (!pipeline) {
        fprintf(stderr, "Metal 2.3 compute pipeline: %s\n", error.localizedDescription.UTF8String);
        return 1;
    }

    enum { count = 256, bytes = count * sizeof(uint32_t) };
    __attribute__((objc_precise_lifetime)) id<MTLBuffer> intermediate =
        [device newBufferWithLength:bytes options:MTLResourceStorageModePrivate];
    id<MTLBuffer> result = [device newBufferWithLength:bytes options:MTLResourceStorageModeShared];
    id<MTLCommandQueue> queue = [device newCommandQueue];
    MTLCommandBufferDescriptor *commandDescriptor = [MTLCommandBufferDescriptor new];
    commandDescriptor.retainedReferences = explicitVersion;
    id<MTLCommandBuffer> command = [queue commandBufferWithDescriptor:commandDescriptor];
    if (!intermediate || !result || !command || command.retainedReferences != explicitVersion ||
        command.errorOptions != MTLCommandBufferErrorOptionNone) {
        fprintf(stderr, "MTLCommandBufferDescriptor or buffer creation failed\n");
        return 1;
    }
    MTLComputePassDescriptor *computeDescriptor = [MTLComputePassDescriptor computePassDescriptor];
    computeDescriptor.dispatchType = MTLDispatchTypeSerial;
    id<MTLComputeCommandEncoder> compute = [command computeCommandEncoderWithDescriptor:computeDescriptor];
    if (!compute || compute.dispatchType != MTLDispatchTypeSerial) {
        fprintf(stderr, "MTLComputePassDescriptor creation failed\n");
        return 1;
    }
    [compute setComputePipelineState:pipeline];
    [compute setBuffer:intermediate offset:0 atIndex:0];
    [compute dispatchThreadgroups:MTLSizeMake(count / 32, 1, 1)
        threadsPerThreadgroup:MTLSizeMake(32, 1, 1)];
    [compute endEncoding];
    id<MTLBlitCommandEncoder> blit = [command blitCommandEncoderWithDescriptor:[MTLBlitPassDescriptor blitPassDescriptor]];
    if (!blit) {
        fprintf(stderr, "MTLBlitPassDescriptor creation failed\n");
        return 1;
    }
    [blit copyFromBuffer:intermediate sourceOffset:0 toBuffer:result destinationOffset:0 size:bytes];
    [blit endEncoding];
    [command commit];
    [command waitUntilCompleted];
    if (command.status != MTLCommandBufferStatusCompleted) {
        fprintf(stderr, "Metal 2.3 command: %s\n", command.error.localizedDescription.UTF8String);
        return 1;
    }
    const uint32_t *values = result.contents;
    for (unsigned i = 0; i < count; ++i) {
        if (values[i] != (mask ^ i)) {
            fprintf(stderr, "Metal 2.3 compute/blit [%u] = %08x\n", i, values[i]);
            return 1;
        }
    }
    printf("{\"stage\":\"metal23-descriptors\",\"explicit\":%s,\"gpu_words\":%u}\n",
        explicitVersion ? "true" : "false", count);
    return 0;
}

API_AVAILABLE(ios(14.0))
int AGXProbeMetal23(id<MTLDevice> device)
{
    if (![device supportsFamily:MTLGPUFamilyApple1] || ![device supportsFamily:MTLGPUFamilyCommon1] ||
        [device supportsFamily:MTLGPUFamilyApple2] || device.supports32BitFloatFiltering ||
        device.supports32BitMSAA || device.supportsQueryTextureLOD || device.supportsPullModelInterpolation ||
        device.supportsShaderBarycentricCoordinates || device.supportsDynamicLibraries ||
        device.supportsRaytracing || device.supportsFunctionPointers || device.counterSets.count) {
        fprintf(stderr, "Unexpected Metal 2.3 capabilities for Apple1\n");
        return 1;
    }
    return verifyDescriptors(device, YES) || verifyDescriptors(device, NO);
}
#endif
