# a7-updraft

Experimental port of iOS / iPadOS 13–15 to Apple A7 (`s5l8960x`) devices. It restores A7 support in XNU and combines rebuilt hardware drivers with stock OS components.

> **Work in progress:** This project is incomplete and **not ready for general use**. End-to-end reproducibility from a clean build has not yet been verified. There is no turnkey installer or restore IPSW; running it requires manual APFS volume setup, board-specific system overlays, and tethered booting via PongoOS.

## Tested devices and versions

| Device | Tested releases |
| --- | --- |
| iPhone 5s (`n51ap` / `n53ap`) | iOS 13, iOS 14 |
| iPad mini 3 (`j85map`) | iPadOS 13, iPadOS 15 |

Other A7 boards (iPad Air, iPad mini 2, and cellular iPad mini 3) have partial board definitions and resources in the repository, but have not been tested on hardware.

## Current status

Core hardware and system basics are largely ported and working on tested devices, including display and touch, GPU (Metal and OpenGL ES), Wi-Fi, AirDrop, audio, battery/charging, motion and ambient light sensors, camera/flashlight (iPhone 5s), and USB.

**Not yet implemented / unresolved:**

- Touch ID (fingerprint)
- Passcode and data protection encryption
- Cellular baseband (calls, SMS, mobile data)
- Jailbreak
- Apple online device activation
- Camera on iPad mini 3

## Building

Building requires a Linux host with Python 3.11+ and standard C/C++/LLVM build tools.

Place the matching **iPad mini 4 Wi-Fi (`iPad5,1`)** restore IPSW for the target release (`13.7`, `14.8`, or `15.8.8`) in `firmware/`, or set `A7_IPSW` to its path:

```sh
./project.sh --ios 13.7 bootstrap -j 8
./project.sh --ios 13.7 build kernel -j 8
./project.sh --ios 13.7 build drivers --board n51ap
./project.sh --ios 13.7 build kernelcache --board n51ap -j 8
./project.sh --ios 13.7 verify kernelcache --board n51ap
./project.sh --ios 13.7 build system --board n51ap
```

Adjust `--ios` (`13.7`, `14.8`, `15.8.8`) and `--board` (`n51ap`, `n53ap`, `j85map`, etc.) as needed.

## Credits

- Apple for publishing [XNU](https://github.com/apple-oss-distributions/xnu), and the [LLVM project](https://llvm.org/) for the compiler toolchain.
- [cctools-port](https://github.com/tpoechtrager/cctools-port), [iig-port](https://github.com/Nyktis/iig-port), and [UniXNU](https://github.com/UniXNU/UniXNU) for Linux build tools and porting work.
- The checkra1n and palera1n teams for PongoOS and its USB support, and the [kernelcache_patcher contributors](https://github.com/MC-XiaoXiao/kernelcache_patcher) for the kernelcache tools.
- [CelestialSayuki/n56-patcher](https://github.com/CelestialSayuki/n56-patcher) for its work on running newer iOS releases as a second system on the iPhone 6 Plus and its dyld shared cache extraction tooling. Upstream revisions and attribution are recorded in [tools/source-origins.json](tools/source-origins.json).
