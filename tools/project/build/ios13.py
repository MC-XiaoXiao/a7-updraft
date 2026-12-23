"""Prepare USB boot assets for iOS 13 System/Data volumes."""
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


def trust_container(modules: list[bytes]) -> bytes:
    cursor = 4 + 4 * len(modules)
    offsets = []
    for module in modules:
        if len(module) < 24:
            raise ValueError('truncated trust cache')
        version, = struct.unpack_from('<I', module)
        count, = struct.unpack_from('<I', module, 20)
        if version not in (0, 1) or len(module) != 24 + count * (20 if version == 0 else 22):
            raise ValueError('unsupported serialized trust cache')
        offsets.append(cursor)
        cursor += len(module)
    return struct.pack('<' + 'I' * (len(offsets) + 1), len(offsets), *offsets) + b''.join(modules)


def installation_fragment(donor: bytes, system_device: str, data_device: str, explicit_vol_spec: bool) -> bytes:
    explicit = explicit_vol_spec or (system_device, data_device) != ('disk0s1s3', 'disk0s1s4')
    return filesystem_fragment(
        donor, system_device=f'/dev/{system_device}' if explicit else None,
        data_device=f'/dev/{data_device}' if explicit else None)


def prepare(directory: Path, kernelcache: Path, *, ipsw: Path, cpu_idle_callbacks: bool = False,
            board: str | None = None, ios: str | None = None,
            overlay_trustcache: Path | None = None,
            system_device: str = 'disk0s1s3', data_device: str = 'disk0s1s4',
            explicit_vol_spec: bool = False) -> dict:
    from project.build.context import DEFAULT_BOARD, DEPS, board_profile
    from project.build.releases import ios_profile, validate_ipsw_manifest

    release = ios_profile(ios)
    profile = board_profile(board or DEFAULT_BOARD, ios)
    img4 = DEPS / 'sshrd/Linux/img4'
    with zipfile.ZipFile(ipsw) as archive:
        manifest = plistlib.loads(archive.read('BuildManifest.plist'))
        validate_ipsw_manifest(manifest, release, ipsw.name)
        identity = next(i for i in manifest['BuildIdentities']
                        if i['Info']['DeviceClass'] == release['mother_board'])
        raw = {}
        for key in ('DeviceTree', 'StaticTrustCache'):
            packed = directory / (key + '.im4p')
            packed.write_bytes(archive.read(identity['Manifest'][key]['Info']['Path']))
            output = directory / (key + '.raw')
            subprocess.run([str(img4), '-i', str(packed), '-o', str(output)], check=True,
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            raw[key] = output.read_bytes()
    fragment = directory / 'ios13-dt-fragment.bin'
    fragment.write_bytes(installation_fragment(raw['DeviceTree'], system_device, data_device, explicit_vol_spec))
    overlay = overlay_trustcache or ROOT / profile['workspace'] / 'system/system-overlay.trustcache'
    trust = directory / 'boot.trustcache'
    trust.write_bytes(trust_container([raw['StaticTrustCache'], overlay.read_bytes()]))
    bootargs = (f'rd={system_device} -v keepsyms=1 debug=0x2014e serial=0 '
                'a7.usb=1 a7.boot-stop=0 radar_20804515=0 a7.handoff-ns=1 '
                'a7.no-monitor=1 cpus=1 wfi=0 jtag=1 a7.ios13=1 '
                'a7.debug-enabled=1 '
                'amfi_get_out_of_my_way=1 cs_enforcement_disable=1 wdt=24')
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
