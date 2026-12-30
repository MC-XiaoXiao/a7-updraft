"""Build a 17H35 fstab overlay for explicitly named APFS slices."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import struct
import subprocess
import tarfile
import tempfile

from project.build import binary_patch, rootfs, signing
from project.build.macho_locations import Image, relocate

FILES = ['sbin/mount', 'sbin/fsck', 'sbin/umount']


def sites(image: Image) -> dict:
    # All three readers use the same frame. Match the role read, its helper
    # and the CFString conversion independently, including their import calls.
    labels = image.anchors({
        'code': {'header_padding': 8},
        'text': {'section': '__TEXT/__text'},
        'lookup': {'stub': '_APFSVolumeRoleFind'},
        'get': {'stub': '_CFDictionaryGetValue'},
        'length': {'stub': '_CFDataGetLength'},
        'bytes': {'stub': '_CFDataGetBytes'},
        'convert': {'stub': '_CFStringGetCString'},
        'helper': {
            'fingerprint': 'd10103ff a90157f6 a9024ff4 a9037bfd 9100c3fd',
            'calls': [{'offset': 44, 'target': 'get'}, {'offset': 56, 'target': 'length'},
                      {'offset': 76, 'target': 'bytes'}]},
        'read': {
            'fingerprint': ('f9401fe2 9100a3e1 10000000/9f00001f d503201f 94000000/fc000000 '
                            '35000000/ff00001f 794053e1 910083e2 10000000/9f00001f '
                            'd503201f 94000000/fc000000'),
            'calls': [{'offset': 16, 'target': 'helper'}, {'offset': 40, 'target': 'lookup'}]},
        'key_ref': {'anchor': 'read', 'offset': 8},
        'role_key': {'adr_target': 'key_ref'},
        'hook': {'anchor': 'read', 'offset': 24},
        'resume': {'anchor': 'hook', 'offset': 4},
        'copy': {
            'fingerprint': ('f9400ff4 f9400281 52800402 52802003 72a10003 94000000/fc000000 '
                            'b9402be8 7101011f 54000181 f9400281'),
            'calls': [{'offset': 20, 'target': 'convert'}]},
        'postcopy': {'anchor': 'copy', 'offset': 24},
    })
    string, size = struct.unpack('<QQ', image.read(labels['role_key'] + 16, 16))
    if image.read(string, size) != b'vol.fs_role':
        raise ValueError('expected vol.fs_role CFString')
    return labels


# The two ASCII keys are the same length. Copy the dyld-bound constant
# CFString header and length at runtime, substituting only the character
# pointer. The mandatory property helper releases the dictionary on a miss.
ASM = """
    ldr x0, [sp, #0x38]
    adr x8, role_key
    ldp x9, x10, [x8]
    ldr x11, [x8, #24]
    adr x12, spec
    stp x9, x10, [sp, #-32]!
    stp x12, x11, [sp, #16]
    mov x1, sp
    bl get
    add sp, sp, #32
    cbnz x0, present
    ldrh w1, [sp, #0x28]
    b resume
present:
    mov x26, x0
    bl length
    mov x2, x0
    mov x0, x26
    mov x1, #0
    ldr x20, [sp, #0x18]
    ldr x3, [x20]
    bl bytes
    b postcopy
spec:
    .asciz "vol.fs_spec"
"""


def patch(data: bytes) -> bytes:
    image = Image(data)
    labels = sites(image)
    with tempfile.TemporaryDirectory() as tmp:
        obj, raw = Path(tmp) / 'spec.o', Path(tmp) / 'spec.bin'
        subprocess.run(['clang', '-target', 'aarch64-linux-gnu', '-c', '-x', 'assembler',
                        '-', '-o', obj], input=ASM.encode(), check=True)
        subprocess.run(['ld.lld', '--oformat=binary', f"-Ttext={labels['code']:#x}",
                        *(f'--defsym={k}={labels[k]}' for k in
                          ('role_key', 'get', 'resume', 'length', 'bytes', 'postcopy')),
                        obj, '-o', raw], check=True)
        code = raw.read_bytes()
    start, hook = image.offset(labels['code']), image.offset(labels['hook'])
    if labels['code'] + len(code) > labels['text'] or any(data[start:start + len(code)]):
        raise ValueError('expected empty __TEXT header padding')
    result = bytearray(data)
    result[start:start + len(code)] = code
    result[hook:hook + 4] = relocate(struct.pack('<I', 0x14000000), labels['hook'],
                                     [dict(type='branch', offset=0, target='code')], labels)
    return bytes(result)


def build_fstab_spec_overlay(ipsw: Path, output_dir: Path, board=None) -> dict:
    if board is None:
        from project.build.context import RELEASE, board_profile
        from project.build.releases import resolve_source
        board = resolve_source(RELEASE, 'system', profile=board_profile())['board']
    output_dir.mkdir(parents=True, exist_ok=True)
    overlay = output_dir / 'overlay.tar'
    trust = output_dir / 'overlay.trustcache'
    manifest = output_dir / 'manifest.json'
    files = {}
    with tempfile.TemporaryDirectory() as tmp, rootfs.stream(ipsw, board, FILES) as stock, \
            tarfile.open(overlay, 'w') as archive:
        for member in stock:
            path = Path(tmp) / Path(member.name).name
            path.write_bytes(patch(stock.extractfile(member).read()))
            binary_patch.sign(path)
            signing.verify(path)
            with path.open('rb') as source:
                archive.addfile(member, source)
            files[member.name] = {'sha256': hashlib.sha256(path.read_bytes()).hexdigest()}
    module, hashes = signing.overlay_trustcache(overlay)
    trust.write_bytes(module)
    for name in FILES:
        files[name]['cdhashes'] = hashes[name]
    result = dict(board=board, overlay=str(overlay), trustcache=str(trust),
                  manifest=str(manifest), files=files)
    manifest.write_text(json.dumps(result, indent=2) + '\n')
    return result


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ipsw', type=Path)
    parser.add_argument('output_dir', type=Path)
    parser.add_argument('--board')
    print(json.dumps(build_fstab_spec_overlay(**vars(parser.parse_args())), indent=2))
