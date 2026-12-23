# Apple A7 (S5L8960X / Cyclone) Kernel Build

Restores S5L8960X/Cyclone support on XNU 13 (`6153.141.1`), 14 (`7195.141.2`), and 15 (`8020.140.41`), referencing Apple `xnu-4903.270.47` (last public release with Cyclone support). Source diffs live in `patches/kernel/<xnu-version>/`.

## Build & Verify

```sh
./project.sh bootstrap -j 8
./project.sh build kernel -j 8
./project.sh verify kernel
```

Pass `--ios 13.7` / `14.8` / `15.8.8` to select the target series. Outputs are written to `build/apple/s5l8960x[/<build>]/output/`:
- `mach.development.s5l8960x` and `.unstripped`
- `verification-s5l8960x.json`

`verify kernel` checks Mach-O headers, deployment/SDK versions, undefined symbols, A7 macros, Cyclone `HID1` workaround presence, and absence of unsupported Typhoon RAWPMU register instructions.

## Key Platform Restorations

- `MASTER.arm64.s5l8960x`: 4 KB hardware pages, subpage L1, kernel protection, 64 KB L1 / 1 MB L2, early CPMU (8 counters, 7 RAWPMU, AIC PMI), `s5l8960x-io` timebase, Cyclone `HID1` bit 25 workaround, WFI MMU prefetch workaround.
- Scheduler: Clutch + Thread Groups enabled (public headers omit `IMG4_ENVIRONMENT_PPL`, so `CONFIG_IMAGEBOOT_IMG4` is disabled).
- DriverKit & PGO: Linux builds generate IORPC via `Nyktis/iig-port` and internalize `compiler-rt` raw-profile buffer writers into `libcc_kext.a`.

## No-UART Boot Checkpoints

Enabled in S5L8960X `DEVELOPMENT`/`DEBUG` builds on the inherited 32-bit framebuffer (no memory allocation, no UART/USB dependency):

| Code | Stage | Code | Stage |
| --- | --- | --- | --- |
| `K00` | `start_first_cpu` (top-left blue 128×8 bar, pre-C) | `K0A` | Bootstrap thread running |
| `K01` | `arm_init` entered | `K0B`/`K0C` | IOKit enter / returned |
| `K02` | Platform expert ready | `K0D` | `bsd_init` enter |
| `K03` | CPU topology ready | `K0E`/`K0F` | `vfs_mountroot` enter / mounted |
| `K04`–`K06` | `arm_vm_init` enter / table switch / returned | `K10` | `load_init_program` enter |
| `K07` | Screen console ready | `KFE` | `vfs_mountroot` failed |
| `K08`/`K09` | Interrupt platform ready / `kernel_bootstrap` enter | `KFF` | `panic_trap_to_debugger` |

Boot-args:
- `a7.boot-stop=0x<hex>`: halt after checkpoint `>= K02` for camera capture (`0` disables).
- `a7.boot-trace=0`: disable text checkpoints after early boot-arg parsing (compile with `A7_BOOT_PROGRESS=0` to strip completely).
