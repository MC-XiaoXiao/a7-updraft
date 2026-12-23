# A7DebugUSB (Standalone USB Debug Kext)

Optional diagnostic kext matching `usb-complex,s5l8960x` (`05ac:4142`, disabled by default when `a7.usb=0`).
- `A7DebugUSBService.cpp`: IOKit matching, native `AppleARMIODevice` clock gates (resolved dynamically via `usb_abi`), MMIO, contiguous DMA, and timer polling.
- `A7DebugUSB.c` & `synopsys_otg.c`: Synopsys OTG transport (reuses KTRW/PongoOS with original notices preserved).
- `ConsoleLog.c`: reads XNU `msgbuf` under `bsd_log_lock` without advancing its read pointer; early kernel ring buffer (64 KiB) lives in XNU `pexpert/arm/a7_debug.c`.

## USB Control Protocol (`05ac:4142`)

All `INFO` replies are 28 bytes (7× LE `uint32`):

| Channel | `INFO` (`0xc0`) | `READ` (`0xc0`, `<=4096 B`) | Magic | Fields |
| --- | --- | --- | --- | --- |
| Early log | `0x40` | `0x41` (`wValue`=lo16, `wIndex`=hi16) | `0x41374442` | magic, ver=1, oldest, next, stage, usb_err, synopsys_rev |
| Console `msgbuf` | `0x42` | `0x43` | `0x41374442` | same layout, independent cursor (`bcdDevice=1`) |
| Panic buffer | `0x48` | `0x49` | `0x4137504e` | magic, ver=1, active, start=0, length, usb_err, reserved=0 |

Error encoding: `(stage << 8) | (in_dir << 4) | ep`; `0x700`–`0x702` = USB clocks stopped; `0x801`/`0x802` = soft-reset / AHB-idle timeout.

## Panic Polling & Host Current Limit

- Once loaded, the kext registers a lockless panic poll callback invoked after `SavePanicInfo` (normal log/shell requests are rejected during panic). `device monitor` writes full raw output (including binary stackshot) to `panic-usb.log` and pre-NUL text to `panic-usb.txt`.
- Boot-args: `a7.usb=1` enables the kext (requires `a7.boot-stop=0`), `a7.usb-panic=0` disables panic USB polling, `a7.usb-panic-test=1` triggers a diagnostic panic once the host reads `panic-info` (testing only).
- Publishes `A7USBHostCurrentLimit` (mA from USB descriptor `bMaxPower`), consumed by `org.n51.usb-power` (`build shell`) via `libIOAccessoryManager`.

## Build & Monitor

```sh
./project.sh build drivers --driver A7DebugUSB
./project.sh device monitor
```
