# Patches

- `ios/`: release-generic firmware recipes (dyld selector restoration, optional activation policy).
- `kernel/`: XNU S5L8960X source patches against Apple OSS tags, grouped by version (`xnu-6153.141.1/`, `xnu-7195.141.2/`, `xnu-8020.140.41/`).
- `platforms/apple/s5l8960x/`: A7 platform patch recipes, bootloader patches, and C/assembly payloads under `sources/`.
- `host/`: patches for host build tools and USB client utilities.

## Design Rules

- All patch execution lives in `tools/project/`; patch manifests are declarative and do not invoke standalone scripts.
- Binary/cache recipes resolve targets dynamically from symbols, instruction windows, segments, imports, and native references—never from hardcoded firmware addresses, image-base offsets, or whole-file hashes.
- Version-specific differences belong in per-release config files, not version-gated conditionals inside recipes.
- Recipes requiring a stock reference pass it via `shared-cache-patch --reference` (or `changes[].reference` in `System.json`).
