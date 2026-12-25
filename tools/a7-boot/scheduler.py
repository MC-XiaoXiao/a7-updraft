#!/usr/bin/env python3
"""Build and run the N51 Clutch regression through the existing USB shell."""
from __future__ import annotations

import argparse
import contextlib
import hashlib
import io
from pathlib import Path
import shlex
import shutil
import struct
import subprocess
import sys

from touch import ROOT, TouchConsole, sign_entitlement
from runtime_trust import upload
from project.build.context import RELEASE, SDK_SOURCE
from project.build.signing import code_directory_hashes

TARGET = '/usr/local/n51/bin/n51-sched-test'


def build(directory: Path) -> tuple[Path, Path]:
    directory.mkdir(parents=True, exist_ok=True)
    linker = shutil.which('ld64.lld')
    if not linker:
        raise RuntimeError('ld64.lld is required')
    binary = directory / 'n51-sched-test'
    sdk = RELEASE['sdk']
    subprocess.run([
        str(ROOT / 'tools/prefix/bin/clang-arm64'), '-isysroot',
        str(SDK_SOURCE), '-O2', '-std=c11',
        '-Wall', '-Wextra', '-Werror', '-Wno-fuse-ld-path', '-fuse-ld=' + linker,
        f'-Wl,-platform_version,ios,{sdk},{sdk},-adhoc_codesign',
        str(Path(__file__).with_name('shell') / 'n51-sched-test.c'), '-o', str(binary)
    ], check=True)
    sign_entitlement(binary, {'com.apple.private.kernel.work-interval': True,
                              'platform-application': True})
    entries = b''.join(sorted(set(code_directory_hashes(binary.read_bytes()))))
    if not entries:
        raise ValueError('diagnostic has no CodeDirectory')
    module = directory / 'n51-sched-test.raw-v1'
    module.write_bytes(struct.pack('<I16sI', 1, hashlib.sha256(entries).digest()[:16],
                                   len(entries) // 22) + entries)
    return binary, module


def capture(console: TouchConsole, command: str) -> bytes:
    class Output:
        def __init__(self):
            self.buffer = io.BytesIO()
    output = Output()
    with contextlib.redirect_stdout(output):
        status = console.execute(command, 30)
    if status:
        raise RuntimeError(f'{command}: exit {status}: {output.buffer.getvalue()!r}')
    return output.buffer.getvalue()


def run(binary: Path, module: Path, seconds: int, cycles: int, install: bool,
        shared_group: bool = False) -> int:
    console = TouchConsole()
    try:
        if b'N51AP' not in capture(console, 'sysctl -n hw.model'):
            raise RuntimeError('expected N51AP')
        target_module = '/var/tmp/n51-sched-test.raw-v1'
        upload(console, target_module, module.read_bytes(), 45)
        if capture(console, 'cat ' + target_module) != module.read_bytes():
            raise RuntimeError('trust module USB readback differs')
        if console.execute('/usr/local/n51/bin/a7-runtime-trust load ' + target_module, 20):
            raise RuntimeError('could not load diagnostic trust')
        if install:
            temporary = '/var/tmp/n51-sched-test'
            upload(console, temporary, binary.read_bytes(), 45)
            if capture(console, 'cat ' + temporary) != binary.read_bytes():
                raise RuntimeError('diagnostic USB readback differs')
            command = (f'mount -uw / && cp {temporary} {TARGET}.new && '
                       f'chmod 755 {TARGET}.new && mv {TARGET}.new {TARGET}')
            if console.execute(command, 30):
                raise RuntimeError('could not install diagnostic')
        if capture(console, 'cat ' + shlex.quote(TARGET)) != binary.read_bytes():
            raise RuntimeError('installed diagnostic differs; run again with --install')
        if console.execute(TARGET + ' --sync', 30):
            raise RuntimeError('diagnostic sync failed')
        mode = ' --shared-group' if shared_group else ''
        return console.execute(f'{TARGET} {seconds} {cycles}{mode}', seconds + 60)
    finally:
        console.close()


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output-directory', type=Path,
                        default=ROOT / 'build/apple/s5l8960x/clutch/diagnostics')
    parser.add_argument('--build-only', action='store_true')
    parser.add_argument('--install', action='store_true',
                        help='remount System writable and install the readback-verified diagnostic')
    parser.add_argument('--shared-group', action='store_true',
                        help='keep workers in their inherited group to exercise within-group timesharing')
    parser.add_argument('--seconds', type=int, default=10)
    parser.add_argument('--cycles', type=int, default=128)
    args = parser.parse_args()
    if not 1 <= args.seconds <= 60 or not 1 <= args.cycles <= 4096:
        parser.error('seconds must be 1..60 and cycles must be 1..4096')
    binary, module = build(args.output_directory.resolve())
    if args.build_only:
        print(binary)
        print(module)
        return 0
    return run(binary, module, args.seconds, args.cycles, args.install, args.shared_group)


if __name__ == '__main__':
    raise SystemExit(main())
