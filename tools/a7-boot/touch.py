#!/usr/bin/env python3
"""N51 / 17H35 touch status and explicit power-cycle recovery over USB."""
from __future__ import annotations

import argparse
import hashlib
import math
from pathlib import Path
import plistlib
import shlex
import shutil
import struct
import subprocess
import sys
import time
import uuid

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
from project.build.binary_patch import der_entitlements, signature_location, verify
from project.build.context import BIN, BUILD, DEFAULT_BOARD, RELEASE, SDK_SOURCE, board_profile
from project.build.signing import code_directory_hashes, sign_entitlement
from console import Console
from runtime_trust import DEVICE_TOOL, upload


def build(directory: Path) -> tuple[Path, Path]:
    directory.mkdir(parents=True, exist_ok=True)
    linker = shutil.which('ld64.lld')
    if not linker:
        raise RuntimeError('ld64.lld is required')
    binary = directory / 'n51-touch-recovery'
    version = RELEASE['version']
    subprocess.run([
        str(BIN / 'clang-arm64'), '-isysroot',
        str(SDK_SOURCE), '-O2', '-Wall', '-Wextra', '-Werror',
        '-Wno-fuse-ld-path', '-fuse-ld=' + linker,
        f'-Wl,-platform_version,ios,{version},{version},-adhoc_codesign', '-framework', 'IOKit',
        str(Path(__file__).with_name('touch_recovery.c')), '-o', str(binary)
    ], check=True)
    sign_entitlement(binary, der=int(version.split('.')[0]) >= 15)
    entries = b''.join(sorted(set(code_directory_hashes(binary.read_bytes()))))
    if not entries:
        raise ValueError('no CodeDirectory')
    module = directory / 'touch-recovery.raw-v1'
    module.write_bytes(struct.pack('<I16sI', 1, hashlib.sha256(entries).digest()[:16],
                                   len(entries) // 22) + entries)
    return binary, module


class TouchConsole(Console):
    def write(self, data):
        # A stalled EP0 transfer may have reached the shell. Check its sequence
        # before retrying, so an accepted payload is never sent twice.
        import usb.core
        part = data[:512]
        for _ in range(5):
            before = self.input
            try:
                return super().write(part)
            except usb.core.USBError:
                after = self.info()[4]
                if after == ((before + len(part)) & 0xffffffff):
                    self.input = after
                    return len(part)
                if after != before:
                    raise RuntimeError('USB shell input sequence changed')
                time.sleep(.02)
        raise RuntimeError('USB shell write retries exhausted')


def run(binary: Path, module: Path, action: str, timeout: float,
        board: str = DEFAULT_BOARD) -> int:
    profile = board_profile(board)
    expected_model = profile.get('board_code', profile['board'].removesuffix('ap').upper()) + 'AP'
    expected_build = RELEASE['build']
    digest = hashlib.sha256(binary.read_bytes()).hexdigest()[:16]
    target = '/usr/local/n51/bin/n51-touch-recovery-' + digest
    nonce = uuid.uuid4().hex
    temporary = '/usr/local/n51/bin/.touch-recovery-' + nonce
    trust = '/var/tmp/n51-touch-recovery-' + nonce + '.raw-v1'
    console = TouchConsole()
    try:
        if console.execute(f'test "$(sysctl -n hw.model)" = {expected_model} && '
                           f'test "$(sysctl -n kern.osversion)" = {expected_build}', timeout):
            raise RuntimeError(f'connected device must be {expected_model} / {expected_build}')
        upload(console, trust, module.read_bytes(), timeout)
        if console.execute(f'{DEVICE_TOOL} load {shlex.quote(trust)}', timeout):
            raise RuntimeError('runtime trust module was not loaded')
        if console.execute('test -x ' + shlex.quote(target), timeout):
            upload(console, temporary, binary.read_bytes(), timeout)
            if console.execute(f'chmod 755 {shlex.quote(temporary)} && '
                               f'mv {shlex.quote(temporary)} {shlex.quote(target)}', timeout):
                raise RuntimeError('could not install touch recovery helper')
        return console.execute(shlex.quote(target) + ' ' + action, timeout)
    finally:
        try:
            console.execute('rm -f ' + shlex.quote(trust) + ' ' + shlex.quote(temporary), timeout)
        finally:
            console.close()


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=['status', 'recover'])
    parser.add_argument('--board', default=DEFAULT_BOARD)
    parser.add_argument('--timeout', type=float, default=30)
    parser.add_argument('--output-directory', type=Path,
                        default=BUILD / 'touch-recovery')
    parser.add_argument('--prepare-only', action='store_true', help='build without connecting a device')
    args = parser.parse_args(argv)
    if not math.isfinite(args.timeout) or args.timeout <= 0:
        parser.error('--timeout must be positive')
    binary, module = build(args.output_directory.resolve())
    if args.prepare_only:
        print(binary)
        print(module)
        return 0
    return run(binary, module, args.action, args.timeout, args.board)


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (OSError, RuntimeError, ValueError, TimeoutError, subprocess.CalledProcessError) as error:
        print('touch: ' + str(error), file=sys.stderr)
        sys.exit(1)
