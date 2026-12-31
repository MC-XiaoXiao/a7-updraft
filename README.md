# a7-updraft

Experimental port of iOS / iPadOS 13–15 to Apple A7 (`s5l8960x`) devices, combining A7 XNU support, rebuilt hardware drivers, stock OS components, and a tethered flashing/boot toolchain.

> **Work in progress:** Experimental and **not ready for general use**. Every reboot requires tethered booting from DFU via checkra1n and PongoOS. Back up important data before modifying APFS volumes; native System A (`disk0s1s1` / `disk0s1s2`) is left untouched by default.

## Tested devices

| Device | Tested releases |
| --- | --- |
| iPhone 5s (`n51ap` / `n53ap`) | iOS 13.7, iOS 14.8 |
| iPad mini 3 (`j85map`) | iPadOS 13.7, iPadOS 14.8, iPadOS 15.8.8 |

Other A7 boards (iPad Air, iPad mini 2, and cellular iPad mini 3) have board definitions and resources in the repository, but have not been tested on hardware.

## Current status

**Working on tested devices:**

- Display, touch, GPU (Metal and OpenGL ES, with precompiled A7 shader caches for iOS 13–15), audio, battery/charging, motion and ambient light sensors, and USB
- Wi-Fi, AirDrop, and Bluetooth (iOS / iPadOS 13–14)
- Camera on iPhone 5s (with flashlight) and iPad mini 3
- Apple online device activation
- Touch ID on iPad mini 3 (tested on iPadOS 13.7)

**Not yet implemented / partial:**

- Touch ID, passcode, and data protection on iOS / iPadOS 14–15 (iOS 13.7 has legacy SEP / `keybagd` support; full passcode and data protection coverage remains incomplete)
- Bluetooth on iOS / iPadOS 15
- Cellular baseband (calls, SMS, mobile data)
- Jailbreak

## Usage

Requires a Linux host with Python 3.11+, C/C++/LLVM build tools (`clang`, `ld64.lld`), `usbmuxd`, and USB access to DFU / SSHRD devices.

For iOS 15 and later, the first `bootstrap` builds Clang from the LLVM release matching `llvm-config --version` with support for XNU's typed allocations. This requires the matching LLVM development files, CMake, Ninja, LLD, and xz. The compiler is cached across iOS versions.

Base firmware uses the matching **iPad mini 4 Wi-Fi (`iPad5,1`)** restore IPSW (`13.7`, `14.8`, or `15.8.8`), downloaded by the tool or placed in `firmware/` (or via `A7_IPSW`). iPhone 5s donor files are fetched on demand.

**Interactive menu (recommended):**

```sh
./project.sh
```

Launches a bilingual (English / Simplified Chinese; override with `A7_LANG=en|zh`) menu covering toolchain setup, IPSW download/import, firmware preparation, SSHRD flashing with resume, APFS volume management, and DFU booting.

**CLI workflow:**

```sh
./project.sh --ios 13.7 bootstrap -j 8
./project.sh device bootstrap -j 8
./project.sh --ios 13.7 flash prepare --board n51ap -j 8
./project.sh --ios 13.7 flash sshrd --board n51ap
./project.sh --ios 13.7 flash install --board n51ap --unmount
./project.sh --ios 13.7 flash boot --board n51ap
```

Useful `flash` subcommands: `ipsw {status,download,import}`, `install --resume`, `update-system`, `volumes {list,unmount,delete}`, and `status`. For standalone kernel/driver builds, use `build {kernel,drivers,kernelcache,system}` and `verify kernelcache` with `--ios` (`13.7`, `14.8`, `15.8.8`) and `--board`.

`flash prepare` automatically fetches the latest CI-built XNU kernel and rebuilt kexts from GitHub Releases (`prebuilt-latest`) by default, skipping local kernel/driver compilation and linking `kernelcache.<board>` locally against your IPSW. Pass `--no-prebuilt` (or `--rebuild` / `A7_NO_PREBUILT=1`) to build locally, or run `./project.sh --ios 13.7 prebuilt {status,fetch}` directly.

## Credits

- Apple for [XNU](https://github.com/apple-oss-distributions/xnu) and the [LLVM project](https://llvm.org/) for the compiler toolchain.
- [cctools-port](https://github.com/tpoechtrager/cctools-port), [iig-port](https://github.com/Nyktis/iig-port), and [UniXNU](https://github.com/UniXNU/UniXNU) for Linux build tooling and porting work.
- The checkra1n and palera1n teams for PongoOS and USB support.
- [CelestialSayuki/n56-patcher](https://github.com/CelestialSayuki/n56-patcher) for APFS/decmpfs/systembag tooling, legacy SEP/XPC patches, and dyld shared cache work.
- [deploymenttheory/go-apfs-v2](https://github.com/deploymenttheory/go-apfs-v2) (vendored in `tools/rootfs/third_party/go-apfs`) for DMG/APFS reading.
- Full upstream revisions and attribution are tracked in [tools/source-origins.json](tools/source-origins.json).

## License

Licensed under the **GNU General Public License v3.0 (GPL-3.0)**; see [LICENSE](LICENSE).

Components with explicit headers or bundled notices keep their original licenses: files marked `SPDX-License-Identifier: MIT` and vendored `tools/rootfs/third_party/go-apfs` remain **MIT**; XNU kernel patches (`patches/kernel/xnu-*/`) and Apple `dyld`/`objc4`-derived code (`tools/project/dyld/`) remain **APSL-2.0**.
