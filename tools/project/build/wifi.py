from __future__ import annotations

import argparse
from contextlib import ExitStack
import hashlib
import json
from pathlib import Path
import plistlib
import struct
import subprocess
import tarfile
from tempfile import TemporaryDirectory

from project import ROOT
from project.build import context
from project.build.binary_patch import ALGORITHMS, der_entitlements, sign, signature_location
from project.build.context import DEFAULT_BOARD, board_profile
from project.build.signing import overlay_trustcache
from project.build.system import _manifest_records, _roots, group_files, source_path, system_configuration
from project.dyld.image import LC_CODE_SIGNATURE, LC_SEGMENT_64, align, commands


def stage_firmware(resources: Path, directory: Path, board: str = DEFAULT_BOARD) -> dict:
    profile = board_profile(board)
    manifest = profile.get('wifi_firmware_manifest')
    manifest_key = 'files'
    if not manifest:
        config = system_configuration(board)
        group = config['groups']['wifi']
        manifest = group.get('manifest')
        manifest_key = group.get('manifest_key', 'files')
    if manifest:
        reference, records = _manifest_records(manifest, manifest_key)
        selection = {'paths': [item['path'] for item in records]}
        origin = reference['source']
    else:
        selection = group
        origin = config['sources'][group['source']]
    files = []
    with ExitStack() as inputs:
        source = resources
        if resources.suffix == '.ipsw':
            from project.build.rootfs import extract
            temporary = Path(inputs.enter_context(TemporaryDirectory()))
            source = temporary / 'firmware.tar'
            extract(resources, profile['board'], _roots(selection), source)
        archive = inputs.enter_context(tarfile.open(source))
        for file in group_files(archive, selection):
            member = file.member
            digest = file.sha256
            target = file.stage(directory / 'system-overlay')
            files.append({'path': '/' + member.name, 'staged': str(target.resolve()),
                          'bytes': member.size, 'sha256': digest,
                          'uid': member.uid, 'gid': member.gid, 'mode': oct(member.mode)})
    record = {'source': str(resources.resolve()), 'installation_performed': False, 'files': files,
              'reference': origin,
              'scope': f"{profile['board'].upper().removesuffix('AP')} firmware staged from the selected archive"}
    return record


def sign_legacy_loader_der(path: Path) -> bytes:
    """Add a DER slot to the donor's CodeDirectory while retaining its XML."""
    if context.RELEASE['major'] >= 16:
        from project.build.binary_patch import resign_der_entitlements
        return resign_der_entitlements(path, modern=True)

    data = bytearray(path.read_bytes())
    offset, capacity = signature_location(data)
    magic, _, count = struct.unpack_from('>III', data, offset)
    blobs = {}
    for index in range(count):
        slot, relative = struct.unpack_from('>II', data, offset + 12 + index * 8)
        start = offset + relative
        _, size = struct.unpack_from('>II', data, start)
        if slot != 0x10000:
            blobs[slot] = data[start:start + size]

    encoded = der_entitlements(plistlib.loads(blobs[5][8:]))
    der = struct.pack('>II', 0xfade7172, len(encoded) + 8) + encoded
    blobs[7] = der
    for blob in blobs.values():
        if struct.unpack_from('>I', blob)[0] != 0xfade0c02:
            continue
        hash_offset, _, special_count = struct.unpack_from('>III', blob, 16)
        width, kind = blob[36:38]
        growth = max(0, 7 - special_count) * width
        special_start = hash_offset - special_count * width
        blob[special_start:special_start] = bytes(growth)
        hash_offset += growth
        struct.pack_into('>I', blob, 4, len(blob))
        struct.pack_into('>I', blob, 16, hash_offset)
        struct.pack_into('>I', blob, 24, max(7, special_count))
        digest = hashlib.new(ALGORITHMS[kind], der).digest()[:width]
        blob[hash_offset - 7 * width:hash_offset - 6 * width] = digest

    cursor = 12 + 8 * len(blobs)
    index = bytearray()
    for slot, blob in blobs.items():
        index.extend(struct.pack('>II', slot, cursor))
        cursor += len(blob)
    signature = struct.pack('>III', magic, cursor, len(blobs)) + index + b''.join(blobs.values())
    new_capacity = align(len(signature), 16)
    for pos, command, _ in commands(data):
        if command == LC_CODE_SIGNATURE:
            struct.pack_into('<I', data, pos + 12, new_capacity)
        elif command == LC_SEGMENT_64 and data[pos + 8:pos + 24].rstrip(b'\0') == b'__LINKEDIT':
            file_offset, = struct.unpack_from('<Q', data, pos + 40)
            struct.pack_into('<Q', data, pos + 48, offset + new_capacity - file_offset)
    data[offset:offset + capacity] = signature.ljust(new_capacity, b'\0')
    path.write_bytes(data)
    sign(path)
    return path.read_bytes()


def stage_userspace(source: Path, directory: Path) -> dict:
    reference = json.loads((ROOT / 'drivers/wifi/userspace/Sources.json').read_text())
    use_der = bool(context.RELEASE.get('flash', {}).get('wifi_loader_der', context.RELEASE['major'] >= 15))
    files = []
    for item in reference['files']:
        relative = item['path'].lstrip('/')
        data = (source / relative).read_bytes()
        target = directory / 'system-overlay' / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(data)
        if use_der and relative == 'usr/libexec/wifiFirmwareLoaderLegacy':
            data = sign_legacy_loader_der(target)
            item = {**item, 'bytes': len(data)}
        target.chmod(int(item['mode'], 8))
        files.append({**item, 'sha256': hashlib.sha256(data).hexdigest(),
                      'staged': str(target.resolve())})
    generated = directory / 'generated/legacy-loader'
    generated.mkdir(parents=True, exist_ok=True)
    assembly = generated / 'imports.S'
    assembly.write_text('.section __DATA,__const\n.globl _n51_legacy_loader_imports\n'
                        '_n51_legacy_loader_imports:\n' + ''.join(
                            '  .quad ' + item['symbol'] + '\n' for item in reference['imports']))
    sdk = context.SDK_SOURCE
    framework_paths = ['-F' + str(sdk / 'System/Library/PrivateFrameworks')]
    framework_paths[:0] = ['-F' + str(ROOT / path)
                          for path in context.RELEASE.get('wifi_sdk_framework_paths', [])]
    if context.RELEASE['build'] == '21H16':
        # SDK 17.5 omits CoreCaptureControl. Its two loader exports still
        # have the install name and signatures in the bundled arm64 stub.
        framework_paths.append('-F' + str(ROOT / 'drivers/wifi/userspace/sdk/ios15'))
    commands = [
        ['clang', '-target', 'arm64-apple-ios13.0', '-c', str(assembly),
         '-o', str(generated / 'imports.o')],
        ['ld64.lld', '-dylib', '-arch', 'arm64', '-platform_version', 'ios', '13.0', context.RELEASE['sdk'],
         '-syslibroot', str(sdk), *framework_paths,
         '-lSystem', '-framework', 'CoreCaptureControl', '-framework', 'IOKit',
         '-framework', 'CoreFoundation', '-framework', 'SystemConfiguration',
         str(generated / 'imports.o'), '-o', str(generated / 'imports.dylib')],
    ]
    for command in commands:
        subprocess.run(command, check=True)
    executable = 'Original executable code with DER signing' if use_der else 'Original executable bytes'
    record = {'source': reference['source'], 'files': files,
              'import_count': len(reference['imports']), 'arm64_sdk_link': 'passed',
              'commands': commands, 'provider_filter': reference['provider_filter'],
              'user_client': reference['user_client'], 'sandbox': reference['sandbox'],
              'execution_verified': False,
              'installation_performed': False,
              'scope': f"{executable} and import closure against the local iOS {context.RELEASE['sdk']} arm64 SDK; no execution or device testing"}
    (directory / 'userspace-analysis.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def package_system(records: list[dict], directory: Path) -> dict:
    files = [item for record in records for item in record['files']]
    target = directory / 'system-overlay.tar'
    with tarfile.open(target, 'w', format=tarfile.USTAR_FORMAT) as archive:
        for item in sorted(files, key=lambda item: item['path']):
            info = archive.gettarinfo(item['staged'], item['path'].lstrip('/'))
            info.uid, info.gid = item['uid'], item['gid']
            info.uname = info.gname = ''
            info.mtime = 0
            with Path(item['staged']).open('rb') as stream:
                archive.addfile(info, stream)
    module, signed = overlay_trustcache(target)
    trustcache = directory / 'system-overlay.trustcache'
    trustcache.write_bytes(module)
    record = {'installation_performed': False, 'files': files,
              'sources': [record['source'] for record in records],
              'archive': str(target.resolve()), 'archive_sha256': hashlib.sha256(target.read_bytes()).hexdigest(),
              'trustcache': str(trustcache.resolve()), 'trustcache_sha256': hashlib.sha256(module).hexdigest(),
              'code_directories': signed,
              'scope': 'Offline staging only; preserves per-device syscfg calibration and MAC sources'}
    (directory / 'system-files.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def main(argv=None):
    parser = argparse.ArgumentParser(description='Package board Wi-Fi firmware and the legacy loader.')
    parser.add_argument('--board', default=DEFAULT_BOARD)
    parser.add_argument('--output-directory', type=Path)
    args = parser.parse_args(argv)
    config = system_configuration(args.board)
    output = args.output_directory or ROOT / board_profile(args.board)['workspace'] / 'wifi'
    sources = config['sources']
    resources = source_path(sources[config['groups']['wifi']['source']])
    records = [stage_firmware(resources, output, args.board),
               stage_userspace(source_path(sources['wifi-userspace']), output)]
    print(json.dumps(package_system(records, output), indent=2))
    return 0
