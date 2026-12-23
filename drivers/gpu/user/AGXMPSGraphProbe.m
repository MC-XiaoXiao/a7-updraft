/* Execute the original iOS 14 MPSGraph runtime on the retained A7 device. */
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#include <stdio.h>
#include "AGXMetalAvailability.h"

#if AGX_TARGET_HAS_METAL23
#import <MetalPerformanceShadersGraph/MetalPerformanceShadersGraph.h>
#include <dlfcn.h>
#include <objc/runtime.h>
#include <string.h>

static int verifyResults(NSString *operation, MPSGraphTensorData *data,
                         const float *expected, NSUInteger count)
{
    float actual[count];
    memset(actual, 0xa5, sizeof actual);
    [[data mpsndarray] readBytes:actual strideBytes:NULL];
    for (NSUInteger index = 0; index < count; ++index) {
        if (actual[index] != expected[index]) {
            fprintf(stderr, "MPSGraph %s[%lu] = %g, expected %g\n",
                operation.UTF8String, (unsigned long)index, actual[index], expected[index]);
            return 1;
        }
    }
    printf("{\"stage\":\"mpsgraph-readback\",\"operation\":\"%s\",\"gpu_values\":%lu}\n",
        operation.UTF8String, (unsigned long)count);
    return 0;
}
#endif

int AGXProbeMPSGraph(id<MTLDevice> device)
{
#if AGX_TARGET_HAS_METAL23
    const char *path = "/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/MetalPerformanceShadersGraph";
    if (!dlopen(path, RTLD_NOW | RTLD_LOCAL)) {
        fprintf(stderr, "MPSGraph load: %s\n", dlerror());
        return 1;
    }
    Class graphClass = NSClassFromString(@"MPSGraph");
    Class deviceClass = NSClassFromString(@"MPSGraphDevice");
    Class dataClass = NSClassFromString(@"MPSGraphTensorData");
    Class commandClass = NSClassFromString(@"MPSCommandBuffer");
    MPSGraphDevice *graphDevice = [deviceClass deviceWithMTLDevice:device];
    if (!graphDevice || graphDevice.type != MPSGraphDeviceTypeMetal || graphDevice.metalDevice != device) {
        fputs("MPSGraph did not select the supplied Metal device\n", stderr);
        return 1;
    }
    printf("{\"stage\":\"mpsgraph-device\",\"class\":\"%s\",\"framework\":\"%s\","
           "\"Apple1\":%s,\"Apple2\":%s}\n",
        NSStringFromClass(device.class).UTF8String, class_getImageName(graphClass),
        [device supportsFamily:MTLGPUFamilyApple1] ? "true" : "false",
        [device supportsFamily:MTLGPUFamilyApple2] ? "true" : "false");

    MPSGraph *graph = [graphClass new];
    graph.options = MPSGraphOptionsSynchronizeResults;
    MPSGraphTensor *lhs = [graph placeholderWithShape:@[@2, @3] dataType:MPSDataTypeFloat32 name:@"lhs"];
    MPSGraphTensor *bias = [graph placeholderWithShape:@[@1, @3] dataType:MPSDataTypeFloat32 name:@"bias"];
    MPSGraphTensor *rhs = [graph placeholderWithShape:@[@3, @2] dataType:MPSDataTypeFloat32 name:@"rhs"];
    MPSGraphTensor *sum = [graph additionWithPrimaryTensor:lhs secondaryTensor:bias name:@"add"];
    MPSGraphTensor *product = [graph matrixMultiplicationWithPrimaryTensor:sum secondaryTensor:rhs name:@"matmul"];
    MPSGraphTensor *reduction = [graph reductionSumWithTensor:product axis:1 name:@"reduce"];

    const float lhsValues[] = {1, -2, 3, 4, 5, -6};
    const float biasValues[] = {10, 20, 30};
    const float rhsValues[] = {1, 2, 3, -1, 2, 4};
    id<MTLBuffer> lhsBuffer = [device newBufferWithBytes:lhsValues length:sizeof lhsValues
        options:MTLResourceStorageModeShared];
    id<MTLBuffer> biasBuffer = [device newBufferWithBytes:biasValues length:sizeof biasValues
        options:MTLResourceStorageModeShared];
    id<MTLBuffer> rhsBuffer = [device newBufferWithBytes:rhsValues length:sizeof rhsValues
        options:MTLResourceStorageModeShared];
    MPSGraphTensorData *lhsData = [[dataClass alloc] initWithMTLBuffer:lhsBuffer shape:lhs.shape dataType:MPSDataTypeFloat32];
    MPSGraphTensorData *biasData = [[dataClass alloc] initWithMTLBuffer:biasBuffer shape:bias.shape dataType:MPSDataTypeFloat32];
    MPSGraphTensorData *rhsData = [[dataClass alloc] initWithMTLBuffer:rhsBuffer shape:rhs.shape dataType:MPSDataTypeFloat32];
    id<MTLCommandQueue> queue = [device newCommandQueue];
    id<MTLCommandBuffer> command = [queue commandBuffer];
    MPSCommandBuffer *mpsCommand = [commandClass commandBufferWithCommandBuffer:command];
    puts("{\"stage\":\"mpsgraph-encode\",\"operations\":[\"add\",\"matmul\",\"reduce\"]}");
    MPSGraphTensorDataDictionary *results = [graph encodeToCommandBuffer:mpsCommand
        feeds:@{lhs:lhsData, bias:biasData, rhs:rhsData}
        targetTensors:@[sum, product, reduction] targetOperations:nil executionDescriptor:nil];
    command = mpsCommand.rootCommandBuffer;
    [mpsCommand commit];
    [command waitUntilCompleted];
    printf("{\"stage\":\"mpsgraph-command\",\"status\":%lu}\n", (unsigned long)command.status);
    if (command.status != MTLCommandBufferStatusCompleted || !results) {
        fprintf(stderr, "MPSGraph command: %s\n", command.error.localizedDescription.UTF8String);
        return 1;
    }
    const float sumExpected[] = {11, 18, 33, 14, 25, 24};
    const float productExpected[] = {131, 136, 137, 99};
    const float reductionExpected[] = {267, 236};
    return verifyResults(@"add", results[sum], sumExpected, 6) ||
        verifyResults(@"matmul", results[product], productExpected, 4) ||
        verifyResults(@"reduce", results[reduction], reductionExpected, 2);
#else
    (void)device;
    fputs("MPSGraph requires the iOS 14 build\n", stderr);
    return 1;
#endif
}
