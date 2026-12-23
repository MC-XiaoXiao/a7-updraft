#!/usr/bin/env python3
"""Load development raw-v1 trust modules through the running A7 USB shell."""
from __future__ import annotations

import argparse
import json
import math
from pathlib import Path
import shlex
import struct
import sys
import time
import uuid

from console import Console

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
DEVICE_TOOL = 'a7-runtime-trust'
MAX_MODULE = 1024 * 1024


def allowed_models() -> list[str]:
    registry = json.loads((ROOT / 'boards/apple/A7.json').read_text())
    models = []
    for board, identity in registry['boards'].items():
        code = identity.get('board_code', board.removesuffix('ap').upper())
        models.append(f'{code}AP')
    return models


def validate_module(data: bytes) -> None:
    if not 24 <= len(data) <= MAX_MODULE:
        raise ValueError('raw-v1 module must be between 24 bytes and 1 MiB')
    version, = struct.unpack_from('<I', data)
    count, = struct.unpack_from('<I', data, 20)
    if version != 1 or not count or not any(data[4:20]) or len(data) != 24 + 22 * count:
        raise ValueError('invalid raw-v1 version, UUID, or entry count')
    previous = None
    for offset in range(24, len(data), 22):
        digest = data[offset:offset + 20]
        kind, flags = data[offset + 20:offset + 22]
        if not 1 <= kind <= 4 or flags & ~1:
            raise ValueError('unsupported hash type or flags')
        if previous is not None and digest <= previous:
            raise ValueError('raw-v1 cdhashes must be sorted and unique')
        previous = digest


def upload(console: Console, path: str, data: bytes, timeout: float) -> None:
    # Switch only the PTY to raw mode. USB transfers remain sequence-addressed.
    nonce = uuid.uuid4().hex
    ready = ('__A7_TC_READY_' + nonce + '__').encode()
    done = ('__A7_TC_DONE_' + nonce + '__').encode()
    setup = (
        'n51_tc_tty=$(stty -g); stty raw -echo; '
        f'printf {ready.decode()}; head -c {len(data)} > {shlex.quote(path)}; '
        'n51_tc_rc=$?; stty "$n51_tc_tty"; '
        f'printf "{done.decode()}%s\\n" "$n51_tc_rc"\n'
    ).encode()
    # Parse the entire compound command before head reads from the PTY. Without
    # the subshell, head could consume the following shell commands as payload.
    setup = b'(\n' + setup.replace(b'; ', b';\n') + b')\n'
    pending, received = setup, bytearray()
    deadline = time.monotonic() + timeout
    while ready not in received:
        received.extend(console.read())
        if pending:
            pending = pending[console.write(pending):]
        if time.monotonic() >= deadline:
            raise TimeoutError('USB shell did not start raw-v1 upload')
        time.sleep(.005)
    # Keep any unsent setup bytes ahead of the binary payload.
    received.clear()
    offset = 0
    while done + b'0\n' not in received:
        received.extend(console.read())
        if pending:
            pending = pending[console.write(pending):]
        elif offset < len(data):
            offset += console.write(data[offset:offset + 4096])
        if done in received and done + b'0\n' not in received:
            tail = received.split(done, 1)[1]
            if b'\n' in tail:
                raise RuntimeError('device could not save the raw-v1 module')
        if time.monotonic() >= deadline:
            raise TimeoutError(f'USB raw-v1 upload timed out at {offset}/{len(data)} bytes')
        time.sleep(.001)
    if offset != len(data):
        raise RuntimeError('device completed upload before the entire module was sent')


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--timeout', type=float, default=60)
    actions = parser.add_subparsers(dest='action', required=True)
    actions.add_parser('status')
    load = actions.add_parser('load')
    load.add_argument('module', type=Path, help='unsigned raw-v1 development trust module')
    lookup = actions.add_parser('lookup')
    lookup.add_argument('cdhash', help='40 hexadecimal digits')
    args = parser.parse_args(argv)
    if not math.isfinite(args.timeout) or args.timeout <= 0:
        parser.error('--timeout must be positive')
    data = None
    if args.action == 'load':
        if args.module.stat().st_size > MAX_MODULE:
            parser.error('raw-v1 module exceeds 1 MiB')
        data = args.module.read_bytes()
        try:
            validate_module(data)
        except ValueError as error:
            parser.error(str(error))
    if args.action == 'lookup':
        if len(args.cdhash) != 40 or any(c not in '0123456789abcdefABCDEF' for c in args.cdhash):
            parser.error('cdhash must contain exactly 40 hexadecimal digits')
    console = Console()
    temporary = None
    uploaded = False
    try:
        models = '|'.join(allowed_models())
        if console.execute(f'case "$(sysctl -n hw.model)" in {models}) true;; *) false;; esac', args.timeout):
            raise RuntimeError(f'the connected USB shell is not a registered A7 board ({models})')
        if args.action == 'load':
            temporary = '/var/tmp/n51-tc-' + uuid.uuid4().hex + '.raw-v1'
            upload(console, temporary, data, args.timeout)
            uploaded = True
            return console.execute(f'{DEVICE_TOOL} load {temporary}', args.timeout)
        command = DEVICE_TOOL + ' ' + args.action
        if args.action == 'lookup':
            command += ' ' + args.cdhash
        return console.execute(command, args.timeout)
    finally:
        try:
            if uploaded:
                console.execute('rm -f ' + temporary + ' >/dev/null', args.timeout)
        finally:
            console.close()


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (OSError, RuntimeError, TimeoutError) as error:
        print(f'runtime trust: {error}', file=sys.stderr)
        sys.exit(1)
