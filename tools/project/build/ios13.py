"""Prepare USB boot assets for iOS System/Data volumes."""
from __future__ import annotations

from dataclasses import dataclass
import hashlib
import json
from pathlib import Path
import plistlib
import struct
import subprocess
import zipfile

from project import ROOT


@dataclass
class Node:
    properties: dict[str, bytes]
    children: list['Node']

    @property
    def name(self) -> str:
        return self.properties['name'].rstrip(b'\0').decode()

    def child(self, name: str) -> 'Node':
        matches = [n for n in self.children if n.name == name]
        if len(matches) != 1:
            raise ValueError(f'expected one DeviceTree child {name}')
        return matches[0]


def parse(data: bytes, offset=0, depth=0) -> tuple[Node, int]:
    if depth > 32 or offset + 8 > len(data):
        raise ValueError('truncated or deeply nested DeviceTree')
    count, children = struct.unpack_from('<II', data, offset)
    offset += 8
    properties = {}
    for _ in range(count):
        if offset + 36 > len(data):
            raise ValueError('truncated DeviceTree property')
        key, size = struct.unpack_from('<32sI', data, offset)
        key = key.split(b'\0', 1)[0].decode()
        size &= 0x7fffffff
        offset += 36
        if key in properties or offset + size > len(data):
            raise ValueError('duplicate or truncated DeviceTree property')
        properties[key] = data[offset:offset + size]
        offset = (offset + size + 3) & ~3
    nodes = []
    for _ in range(children):
        node, offset = parse(data, offset, depth + 1)
        nodes.append(node)
    if 'name' not in properties or offset > len(data):
        raise ValueError('invalid DeviceTree node')
    return Node(properties, nodes), offset


def encode(node: Node) -> bytes:
    result = bytearray(struct.pack('<II', len(node.properties), len(node.children)))
    for key, value in node.properties.items():
        if len(key.encode()) > 31:
            raise ValueError('DeviceTree property name is too long')
        result += struct.pack('<32sI', key.encode(), len(value)) + value
        result += bytes((-len(value)) % 4)
    return bytes(result) + b''.join(encode(child) for child in node.children)


def filesystem_fragment(donor: bytes, *, system_device: str | None = None,
                        data_device: str | None = None) -> bytes:
    tree, end = parse(donor)
    if any(donor[end:]):
        raise ValueError('unexpected bytes after donor DeviceTree')
    filesystems, environments = tree.child('filesystems'), tree.child('osenvironments')
    fstab = filesystems.child('fstab')
    for node in filesystems.children:
        if node.name == 'fstab-ephemeral-diag-data':
            node.children = [child for child in node.children if child.name != 'baseband-vol']
    # N51 has no separate Baseband-Data/xART/Update APFS volumes. Do not
    # introduce mounts that could wait indefinitely or select SystemA/DataA.
    fstab.children = [n for n in fstab.children
                      if n.properties.get('vol.fs_name', b'').rstrip(b'\0') in (b'System', b'Data')]
    roles = {n.properties['vol.fs_name'].rstrip(b'\0').decode():
             struct.unpack('<I', n.properties['vol.fs_role'])[0] for n in fstab.children}
    if roles != {'System': 1, 'Data': 64} or len(fstab.children) != 2:
        raise ValueError(f'unexpected donor fstab roles: {roles}')
    devices = {'System': system_device, 'Data': data_device}
    for node in fstab.children:
        device = devices[node.properties['vol.fs_name'].rstrip(b'\0').decode()]
        if device is not None:
            node.properties['vol.fs_spec'] = device.encode('ascii') + b'\0'
    # These software nodes have no references to hardware phandles. Strip
    # their definitions so the live N51 hardware numbering remains untouched.
    def strip(node):
        node.properties.pop('AAPL,phandle', None)
        for child in node.children:
            strip(child)
    for node in (filesystems, environments):
        strip(node)
    return encode(Node({'name': b'device-tree\0'}, [filesystems, environments]))


def _trust_format(module: bytes) -> tuple[int, int]:
    if len(module) < 24:
        raise ValueError('truncated trust cache')
    version, _, count = struct.unpack_from('<I16sI', module)
    if version not in (0, 1, 2) or len(module) != 24 + count * (20 + 2 * version):
        raise ValueError('unsupported serialized trust cache')
    return version, 20 + 2 * version


def merge_trustcache_v2(modules: list[bytes]) -> bytes:
    """Keep the newest entry format for each cdhash, including v2 constraints."""
    entries = {}
    for module in sorted(modules, key=lambda raw: struct.unpack_from('<I', raw)[0]):
        version, width = _trust_format(module)
        padding = (b'\x02\0\0\0', b'\0\0', b'')[version]
        for start in range(24, len(module), width):
            entry = module[start:start + width] + padding
            entries[entry[:20]] = entry
    packed = b''.join(sorted(entries.values()))
    return struct.pack('<I16sI', 2, hashlib.sha256(packed).digest()[:16], len(entries)) + packed


def trust_container(modules: list[bytes]) -> bytes:
    cursor = 4 + 4 * len(modules)
    offsets = []
    for module in modules:
        _trust_format(module)
        offsets.append(cursor)
        cursor += len(module)
    return struct.pack('<' + 'I' * (len(offsets) + 1), len(offsets), *offsets) + b''.join(modules)


CRYPTEX_TRUST_CACHES = ('Cryptex1,SystemTrustCache', 'Cryptex1,AppTrustCache')


def extract_boot_assets(archive, manifest: dict, directory: Path, img4: Path, major: int) -> dict[str, Path]:
    assets = {}
    components = ('DeviceTree', 'StaticTrustCache')
    if major >= 16:
        components += CRYPTEX_TRUST_CACHES
    for key in components:
        name = key.replace(',', '')
        packed, raw = directory / (name + '.im4p'), directory / (name + '.raw')
        packed.write_bytes(archive.read(manifest[key]['Info']['Path']))
        subprocess.run([str(img4), '-i', str(packed), '-o', str(raw)], check=True, capture_output=True)
        assets[packed.name] = packed
        assets[raw.name] = raw
    return assets


def boot_trustcache(directory: Path, overlay: bytes, major: int) -> bytes:
    static = (directory / 'StaticTrustCache.raw').read_bytes()
    if major >= 16:
        cryptex = [(directory / (key.replace(',', '') + '.raw')).read_bytes() for key in CRYPTEX_TRUST_CACHES]
        return trust_container([merge_trustcache_v2([static, *cryptex, overlay])])
    return trust_container([static, overlay])


def installation_fragment(donor: bytes, system_device: str, data_device: str) -> bytes:
    return filesystem_fragment(
        donor, system_device=f'/dev/{system_device}', data_device=f'/dev/{data_device}')


def prepare(directory: Path, kernelcache: Path, *, ipsw: Path, cpu_idle_callbacks: bool = False,
            cpus: int | None = None,
            board: str | None = None, ios: str | None = None,
            overlay_trustcache: Path | None = None,
            system_device: str = 'disk0s1s3', data_device: str = 'disk0s1s4') -> dict:
    from project.build.context import DEFAULT_BOARD, DEPS, board_profile
    from project.build.releases import ios_profile, resolve_source, validate_ipsw_manifest
    from project.device.flash import _runtime_apfs_device, build_boot_args

    release = ios_profile(ios)
    major = release['major']
    profile = board_profile(board or DEFAULT_BOARD, ios)
    system = resolve_source(release, 'system', profile=profile)
    img4 = DEPS / 'sshrd/Linux/img4'
    with zipfile.ZipFile(ipsw) as archive:
        manifest = plistlib.loads(archive.read('BuildManifest.plist'))
        validate_ipsw_manifest(manifest, release, ipsw.name)
        identity = next(i for i in manifest['BuildIdentities']
                        if i['Info']['DeviceClass'] == system['board'])
        assets = extract_boot_assets(archive, identity['Manifest'], directory, img4, major)
    system_device = _runtime_apfs_device(system_device, major)
    data_device = _runtime_apfs_device(data_device, major)
    fragment = directory / 'ios13-dt-fragment.bin'
    fragment.write_bytes(installation_fragment(assets['DeviceTree.raw'].read_bytes(), system_device, data_device))
    overlay = overlay_trustcache or ROOT / profile['workspace'] / 'system/system-overlay.trustcache'
    trust = directory / 'boot.trustcache'
    trust.write_bytes(boot_trustcache(directory, overlay.read_bytes(), major))
    bootargs = build_boot_args(major, system_device, 'debug', cpus=cpus)
    if cpu_idle_callbacks:
        bootargs = bootargs.replace('jtag=1', 'jtag=0')
    (directory / 'boot-args.txt').write_text(bootargs + '\n')
    record = dict(board=profile['board'], ios=release['version'], build=release['build'],
                  system=system_device, data=data_device, roles={'System': 1, 'Data': 64},
                  boot_args=bootargs, device_tree=str(fragment), trustcache=str(trust),
                  assets={p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in (fragment, trust, overlay)},
                  kernelcache=str(kernelcache),
                  kernelcache_sha256=hashlib.sha256(kernelcache.read_bytes()).hexdigest(),
                  full_system_boot_verified=False)
    (directory / 'boot-manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    return record
