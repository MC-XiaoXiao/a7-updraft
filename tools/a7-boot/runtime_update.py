#!/usr/bin/env python3
"""Trust and atomically replace one userland file through the running USB shell."""
import argparse
import contextlib
import hashlib
import io
from pathlib import Path, PurePosixPath
import shlex
import struct
import sys
import uuid

from console import Console
from runtime_trust import DEVICE_TOOL, upload

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from project.build.ramdisk import code_directory_hashes


def execute(console, command, timeout):
    output = io.BytesIO()
    stream = io.TextIOWrapper(output)
    with contextlib.redirect_stdout(stream):
        status = console.execute(command, timeout)
    data = output.getvalue()
    if status:
        sys.stderr.buffer.write(data)
        raise RuntimeError(f'device command exited {status}: {command}')
    return data


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', type=Path)
    parser.add_argument('destination', help='absolute device path')
    parser.add_argument('--restart', metavar='SERVICE', help='launchctl service target, e.g. system/com.apple.backboardd')
    parser.add_argument('--timeout', type=float, default=120)
    args = parser.parse_args(argv)
    data = args.source.read_bytes()
    entries = sorted(set(code_directory_hashes(data)))
    nonce = uuid.uuid4().hex
    temporary = str(PurePosixPath(args.destination).with_name('.a7-' + nonce[:12]))
    module_path = '/var/tmp/a7-update-' + nonce + '.raw-v1'
    console = Console()
    try:
        execute(console, 'case "$(sysctl -n hw.model)" in N51AP|N53AP) true;; *) false;; esac', args.timeout)
        if entries:
            packed = b''.join(entries)
            module = struct.pack('<I16sI', 1, hashlib.sha256(packed).digest()[:16], len(entries)) + packed
            upload(console, module_path, module, args.timeout)
            result = execute(console, f'{DEVICE_TOOL} load {module_path}', args.timeout)
            sys.stdout.buffer.write(result)
            execute(console, 'rm -f ' + shlex.quote(module_path), args.timeout)
        upload(console, temporary, data, args.timeout)
        actual = execute(console, 'cat ' + shlex.quote(temporary), args.timeout)
        if actual != data:
            raise RuntimeError('uploaded file differs from source')
        mode = args.source.stat().st_mode & 0o777
        execute(console, f'chmod {mode:o} ' + shlex.quote(temporary), args.timeout)
        execute(console, 'a7_update_src=' + shlex.quote(temporary) + '\n'
                + 'a7_update_dst=' + shlex.quote(args.destination) + '\n'
                + 'mv -f "$a7_update_src" "$a7_update_dst"', args.timeout)
        print(f'{args.destination}: {len(data)} bytes, SHA256 {hashlib.sha256(data).hexdigest()}')
        if args.restart:
            execute(console, 'launchctl kickstart -k ' + shlex.quote(args.restart), args.timeout)
    finally:
        console.close()
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
