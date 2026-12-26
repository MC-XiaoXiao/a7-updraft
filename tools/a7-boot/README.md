# A7 USB Boot & Handoff Tools

Host tooling for DFU exploitation (checkra1n `0.1337.2`), PongoOS boot, `a7-loader` kernel handoff, and USB debugging on Apple A7 (`CPID:8960`). PongoOS sources live in `boot/pongoOS/`; the loader module lives in `boot/a7-loader/`; patches live in `patches/`.

## Setup & Commands

```sh
./project.sh bootstrap -j 8
./project.sh device bootstrap -j 4
./project.sh device status          # inspect DFU / Pongo / iOS USB state
./project.sh device boot            # exploit DFU and boot PongoOS
./project.sh device shell           # patched pongoterm (--upstream for unpatched)
./project.sh device loader          # build a7-loader module
./project.sh device kernel          # upload loader + kernelcache and bootx
./project.sh device monitor         # reconnect to USB debug / panic channels
```

If `Checkmate!` loops back to Recovery instead of PongoOS, verify `auto-boot` via `irecovery -s` (`getenv auto-boot`; if `false`, run `setenv auto-boot true`, `saveenv`, `/exit`, then re-enter DFU).

## Boot Modes & Key Boot-Args

- **USB**: native USB is the default (`a7.usb=0`). `A7DebugUSB` (`05ac:4142`) activates only when built into the kernelcache and booted with `a7.usb=1`.
- **Handoff & Monitor**: `a7.handoff-ns=1` (mode 2, default for iOS 13–15 custom and stock-patch kernels) drops from Pongo EL3 to Non-secure EL1t (`SCR=0x631`, `HID1` bit 2, `HCR.RW`), stubs `monitor_call` (`smc #0x11; ret` → `mov x0, #0; ret`) in memory, and installs both CPU0/CPU1 EL3 reset vectors so native XNU WFI works by default without `a7.no-monitor=1`, `a7.secondary-reset=1`, or `wfi=1` (pass `wfi=0` to disable WFI, or `a7.secondary-reset=0` to opt out of RVBAR setup). `a7.handoff-stock=1` (mode 0) keeps the stock EL3 wrapper (used for SSHRD / iOS 12; do not combine with `a7.handoff-ns=1`).
- **Pages**: `radar_20804515=0` selects 16 KB logical pages (`PAGE_RATIO=4`, never combine with `-use_hwpagesize`).
- **Console**: `a7.screen-log=0` disables early framebuffer console acquisition after `K20`.

## Dual-Core & WFI Reset (ABI 2)

Secure EL1 → EL3 RVBAR programming service for bringing up CPU 1 and enabling non-retention WFI reset without a full EL3 monitor:
- Sources: `boot/a7-loader/secondary_reset{,_plan}.c`, `patches/platforms/apple/s5l8960x/pongo-el3-secondary-reset.patch`.
- Build loader with `python3 tools/a7-boot/build_loader.py --secondary-reset --output <path>`.
- Enabled automatically under `a7.handoff-ns=1` unless `a7.secondary-reset=0` is set; no extra `a7.no-monitor=1`, `a7.secondary-reset=1`, or `wfi=1` tokens are required.
- Derives CPU 1 and CPU 0 RVBAR from `reg-private + 0x40000` and kernel entry from `_LowResetVectorBase` (falling back to `LC_UNIXTHREAD` `entry & ~0xfff`), preserved in a 16 KB static DRAM page (`chosen/memory-map/A7SecondaryReset`). Does not implement system sleep/resume or DVFS.

## A7 SEP Notes

- A7 SEP mailbox sits at `SEP+0x1000` (RX FIFO `+0x1038`), not `+0x4000/+0x4034`; generic `sep_auto`/`sep_setup` are skipped.
- `sep_teardown` restores the iBoot shadow-fuse lock (`0x20e02a004` bit 31) before handoff; A7 SEP ROM stalls message handling if unlocked after `BootTz0`.
- `a7.ios13=1` copies `SEPFW` into 16 KB-aligned post-kernel boot data inside `topOfKernelData` and updates `memory-map`.

## Early Framebuffer Diagnostics (640 px width)

- **Row 1 (`y=0..7`)**: `x=0..127` handoff red → `K00` blue; `x=128..255` kernel entry green; `x=256..447` six yellow handoff stages (precheck, SEP teardown, MMU cleanup enter/return, `xnu_boot` return, stage3); `x=448..479` cyan immediately before jump.
- **Row 2 (`y=8..15`)**: orange 32 px cells (`0..16`) tracing `jump_to_image` trampoline, L3/L2 release, EL3→NS EL1 setup, and `ERET`.
- **Row 3 (`y=16..23`)**: purple 32 px cells (`0..5`) tracing early kernel boot-args, stack, temp page tables, MMU enable, and entry to `arm_init` (overwritten by `K01` text).
- **Early Assembly Abort (`y=48+`)**: prints 9 indexed 64-bit hex lines with MMU/D-cache off: `0` vector index, `1` `ESR_EL1`, `2` `ELR_EL1`, `3` `FAR_EL1`, `4` `SCTLR_EL1`, `5` `TCR_EL1`, `6` `TTBR0_EL1`, `7` `TTBR1_EL1`, `8` `PAR_EL1`.
