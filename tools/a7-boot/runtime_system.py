#!/usr/bin/env python3
"""Stage trusted userland directories and mount them over System paths via USB."""
import argparse
import hashlib
import io
import os
from pathlib import Path
import shlex
import struct
import tarfile
import uuid

from console import Console
from runtime_trust import DEVICE_TOOL, upload
from runtime_update import execute
from project.build.ramdisk import code_directory_hashes

SYSTEM_TOOL = '/usr/local/a7/bin/a7-system'


def execute_args(console, timeout, *arguments):
    command = shlex.join(arguments)
    if len(command) <= 150 and command.isascii() and command.isprintable():
        return execute(console, command, timeout)
    # Keep each PTY line under 150 bytes, including for long or non-printing names.
    lines = []
    variables = []
    for index, value in enumerate(arguments):
        variable = f'a7_arg{index}'
        data = os.fsencode(value)
        lines.append(variable + '=')
        for offset in range(0, len(data), 32):
            chunk = ''.join(chr(byte) if 32 <= byte < 127 and byte not in (39, 92)
                            else f'\\{byte:03o}' for byte in data[offset:offset + 32])
            lines.append(f"{variable}+=$'{chunk}'")
        variables.append(f'"${variable}"')
    lines.append(' '.join(variables))
    return execute(console, '\n'.join(lines), timeout)


def archive_tree(archive, source, path, files, links, entries):
    name = path.relative_to(source).as_posix()
    info = archive.gettarinfo(path, arcname=name)
    if info is None:
        raise ValueError('cannot archive: ' + name)
    info.uid = info.gid = 0
    info.uname, info.gname = 'root', 'wheel'
    if info.isfile():
        data = path.read_bytes()
        entries.update(code_directory_hashes(data))
        files[name] = data
        info.size = len(data)
        archive.addfile(info, io.BytesIO(data))
    else:
        archive.addfile(info)
        if info.issym():
            links[name] = os.fsencode(info.linkname) + b'\n'
        elif info.islnk():
            files[name] = files[info.linkname]
        elif info.isdir():
            for child in sorted(path.iterdir()):
                archive_tree(archive, source, child, files, links, entries)


def stage(console, source, timeout):
    source = source.resolve(strict=True)
    if not source.is_dir():
        raise NotADirectoryError(source)
    directory = '/var/tmp/a7-system/' + uuid.uuid4().hex
    pending = directory + '.pending'
    files, links, entries = {}, {}, set()
    packed = io.BytesIO()
    with tarfile.open(fileobj=packed, mode='w:gz') as archive:
        archive_tree(archive, source, source, files, links, entries)
    execute_args(console, timeout, 'mkdir', '-p', pending)
    if entries:
        hashes = b''.join(sorted(entries))
        module = struct.pack('<I16sI', 1, hashlib.sha256(hashes).digest()[:16], len(entries)) + hashes
        trust = directory + '.raw-v1'
        upload(console, trust, module, timeout)
        print(execute_args(console, timeout, DEVICE_TOOL, 'load', trust).decode(), end='')
        execute_args(console, timeout, 'rm', '-f', trust)
    archive_path = directory + '.tar.gz'
    upload(console, archive_path, packed.getvalue(), timeout)
    execute_args(console, timeout, 'tar', '-xzpf', archive_path, '-C', pending)
    for name, expected in files.items():
        actual = execute_args(console, timeout, 'cat', pending + '/' + name)
        if actual != expected:
            raise RuntimeError('uploaded file differs from source: ' + name)
    for name, target in links.items():
        actual = execute_args(console, timeout, 'readlink', pending + '/' + name)
        if actual != target:
            raise RuntimeError('uploaded symlink differs from source: ' + name)
    execute_args(console, timeout, 'rm', '-f', archive_path)
    execute_args(console, timeout, 'mv', pending, directory)
    print(f'{directory}: {len(files)} files, {len(entries)} CodeDirectories verified')
    return directory


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--timeout', type=float, default=120)
    actions = parser.add_subparsers(dest='action', required=True)
    actions.add_parser('status')
    for action in ('stage', 'replace'):
        command = actions.add_parser(action)
        command.add_argument('source', type=Path, help='complete local directory tree')
        if action == 'replace':
            command.add_argument('target', help='existing absolute device directory')
            command.add_argument('--restart', action='append', default=[], metavar='SERVICE')
    command = actions.add_parser('mount')
    command.add_argument('source', help='staged absolute device directory')
    command.add_argument('target', help='existing absolute device directory')
    command.add_argument('--restart', action='append', default=[], metavar='SERVICE')
    command = actions.add_parser('unmount')
    command.add_argument('target')
    command.add_argument('--restart', action='append', default=[], metavar='SERVICE')
    args = parser.parse_args(argv)
    console = Console()
    try:
        source = stage(console, args.source, args.timeout) if args.action in ('stage', 'replace') else None
        if args.action == 'stage':
            return 0
        command = [SYSTEM_TOOL, args.action]
        if args.action in ('mount', 'replace'):
            command.append(source if source is not None else args.source)
        if args.action != 'status':
            command.append(args.target)
        print(execute_args(console, args.timeout, *command).decode(), end='')
        for service in getattr(args, 'restart', []):
            execute_args(console, args.timeout, 'launchctl', 'kickstart', '-k', service)
    finally:
        console.close()
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
