# Metal & GPU Userspace Architecture on A7

## Architecture

The target iOS Metal framework handles public APIs, language frontends, function specialization, and AIR downgrading. The iOS 12 (`16H88`) `AGXMetalA7` plugin and G3 compiler backend perform A7 codegen and hardware execution.

- `user/AGXMetalVersions.def`: registers Metal minor versions, runtime installers, compiler frontend paths, and optional binary patch modules.
- `user/AGXCompilerRequestBridge.c` & `user/AGXMetalCompiler.c`: translate compiler request/reply headers between the target Metal framework and donor G3 backend; downgrade AIR 2.2/2.3/2.4 to AIR 2.1 via target `MTLDowngradeAIRModule`.
- `user/AGXTextureDescriptorABI.h`: translates target `MTLTextureDescriptorPrivate` layouts back to the 152-byte `16H88` layout.
- `tools/project/gpu/`: host build, ABI extraction, and userspace/compiler stack packagers (`metal_versions.py`, `package_stack.py`, `package_user.py`, `package_compiler.py`, `package_gl.py`).

## Per-Release Adaptations

| Target | Metal | Key ABI / Runtime Changes |
| --- | --- | --- |
| iOS 13.7 (`17H35`) | Metal 2.2 | Runtime bridge (`user/AGXMetal22.m`), AIR 2.2→2.1 downgrade, `Depth16Unorm` format 250 + small MSAA direct depth layout patch (`user/AGXMetal22Depth.S`), placement heap / hazard tracking / shared textures. |
| iOS 14.8 (`18H17`) | Metal 2.3 + MPSGraph | Runtime bridge (`user/AGXMetal23.m`): `targetDeviceInfo` name offset +8→+16, resource union +56→+64 (112→120 B), `MTLTextureDescriptorPrivate` 152→176 B, function request header 112→152 B, 8-byte aligned reply. `user/AGXMPSGraphA7Compat.m`: scopes Apple2 check to MPSDevice factory and forwards type 11 DAG / linked AIR compilation to native frontend. |
| iOS 15.8.8 (`19H422`) | Metal 2.4 | Split dyld cache + ObjC V16 selectors, `MTLTextureDescriptorPrivate` 176→192 B, function request header 152→160 B + indexed replies, render-pipeline vertex-enable removal (`patches/platforms/apple/s5l8960x/agx-metal-render-pipeline.json`), 5-bit kind / 3-bit access reflection (`agx-compiler-reflection.json`), GL IR table 109→111 opcodes (`SetGlobalConstant`, `SetInitializer`, `AddGlobalInAddressSpace`), MPS factory offset `+0x518`. Gated by `AGX_TARGET_HAS_METAL24`. |

## Hardware Capability Boundaries

A7 reports `Apple1` / `Common1`, unified memory, placement heaps, and single-view rendering. Texture swizzle, sparse textures, indirect command buffers, SIMD groups, min LOD clamp, ASTC HDR, multi-view, rasterization rate maps, binary archives, function pointers, dynamic libraries, and MSAA depth resolve are unsupported on G3 hardware.

## Build Commands

```sh
./project.sh [--ios 13.7|14.8|15.8.8] build gpu
./project.sh [--ios 13.7|14.8|15.8.8] build gpu-userspace
```
