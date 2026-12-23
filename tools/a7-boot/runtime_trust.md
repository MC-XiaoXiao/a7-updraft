# A7 Runtime Trustcache & System Overlay

Development interfaces for hot-loading userspace binaries over USB without rebooting through DFU. Kernel changes and unrecoverable GPU hangs still require a reboot.

## Runtime Trustcache (`a7_runtime_trust=1`)

Requires a development kernel booted with `a7_runtime_trust=1` and a signed `a7-runtime-trust` binary on `PATH` (typically `/usr/local/n51/bin` on iOS 13 or `/usr/local/a7/bin` on iOS 14).

```sh
./project.sh device trustcache status
./project.sh device trustcache load update.raw-v1
./project.sh device trustcache lookup <40-hex-cdhash>
```

- Input: standard `raw-v1` trustcache module (24-byte header + sorted, unique 22-byte entries).
- Root-only, append-only, cleared on reboot; no IMG4 verification. Limits: 1 MiB per module, 8 MiB / 128 modules total.
- Workflow: load trust module → atomically replace target binary → restart affected services (`MTLCompilerService` may require `SIGKILL`).

### Single-File Update

```sh
./project.sh device update ./new-bin /path/on/device [--restart system/com.example.service]
```

Extracts the binary's CodeDirectory, loads a runtime trust module, uploads to a sibling temp file, verifies full readback, atomically renames, and restarts services if requested.

## Bindfs System Overlay (`a7_runtime_system=1`)

Used on iOS 14+ where native System Policy blocks mounting over System directories. Boot with `a7_runtime_system=1` (permits root `bindfs` mount/unmount only for binaries entitled with `com.apple.private.bindfs-allow`).

```sh
./project.sh --ios 14.8 build runtime-system     # builds /usr/local/a7/bin/a7-system + overlay.trustcache
./project.sh device system status
./project.sh device system replace ./AGXMetalA7.bundle /System/Library/Extensions/AGXMetalA7.bundle [--restart system/...]
./project.sh device system unmount /System/Library/Extensions/AGXMetalA7.bundle
```

- `replace` expects the complete target directory contents: hashes all executables, loads runtime trust, stages to `DataB`, verifies full readback, then mounts read-only over the stock path (stock files remain unmodified; `unmount` restores them).
- `stage <local-dir>` and `mount <device-dir> <target-dir>` split staging and mounting. Already-running processes retain old mappings until restarted.
