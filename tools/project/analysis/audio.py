"""Inspect the N51 audio candidate and its original DeviceTree without a device."""
from __future__ import annotations

import argparse
import hashlib
import json
import re
from pathlib import Path
import struct
import tarfile

from project import ROOT
from project.analysis.audio_abi import CLASSES, DRIVER, slot
from project.analysis.kernelcache import architecture_property
from project.analysis.native_abi import ProviderImage
from project.build.context import board_profile
from project.build.ios13 import parse
from project.build.ipsw import mother_kernelcache
from project.build.system import archive_file, system_configuration


class MachOFile:
    """Read linked Kext symbols and segment coordinates for offline comparison."""
    def __init__(self, path: Path):
        self.data = path.read_bytes()
        self.segments = segments(self.data)
        self.symbols = {}
        header = struct.unpack_from('<8I', self.data)
        position = 32
        for _ in range(header[4]):
            command, length = struct.unpack_from('<II', self.data, position)
            if command == 2:
                _, _, offset, count, strings, _ = struct.unpack_from('<6I', self.data, position)
                for i in range(count):
                    name, kind, _, _, address = struct.unpack_from('<IBBHQ', self.data, offset + 16 * i)
                    if kind & 0xe in (0xe, 2) and not kind & 0xe0:
                        end = self.data.index(b'\0', strings + name)
                        self.symbols[self.data[strings + name:end].decode()] = address
            position += length


def segments(data: bytes) -> dict[str, tuple[int, int, int, int]]:
    header = struct.unpack_from('<8I', data)
    position, result = 32, {}
    for _ in range(header[4]):
        command, length = struct.unpack_from('<II', data, position)
        if command == 0x19:
            s = struct.unpack_from('<II16sQQQQiiII', data, position)
            result[s[2].rstrip(b'\0').decode()] = (s[3], s[4], s[5], s[6])
        position += length
    return result


def packed_segments(image: ProviderImage, identifier: str) -> dict[str, tuple[int, int, int, int]]:
    address = image.kexts[identifier]['_PrelinkExecutableLoadAddr']
    size = struct.unpack('<8I', image.read(address, 32))[5]
    return segments(image.read(address, 32 + size))


def relocated_symbol(image: ProviderImage, original: MachOFile, identifier: str, name: str) -> int:
    value = original.symbols[name]
    target = packed_segments(image, identifier)
    segment = next(n for n, (a, size, _, _) in original.segments.items() if a <= value < a + size)
    return value - original.segments[segment][0] + target[segment][0]


def relocated_native(source: ProviderImage, packed: ProviderImage, address: int) -> int:
    for identifier, kext in source.kexts.items():
        if '_PrelinkExecutableLoadAddr' not in kext:
            continue
        for name, (start, size, _, _) in packed_segments(source, identifier).items():
            if start <= address < start + size:
                return address - start + packed_segments(packed, identifier)[name][0]
    # A kernel reference uses the same symbol name in the local XNU image.
    raise ValueError(f'address {address:#x} is not in a native Kext')


def verify(directory: Path, source: Path, kernel: Path, device_tree: Path,
           image: Path | None = None) -> dict:
    image = image or directory / 'kernelcache.n51-ios13'
    packed = ProviderImage(image)
    native = ProviderImage(source)
    local = MachOFile(kernel)
    rebuilt = MachOFile(directory / 'AppleCS42L67Audio.kext/AppleCS42L67Audio')
    abi = json.loads((directory / 'generated/provider-abi.json').read_text())
    layout = json.loads((directory / 'generated/audio-bindings.json').read_text())
    classes = {c['name']: c for c in abi['classes']}
    named = {a: n for n, a in abi['symbols'].items()}
    contract = json.loads((DRIVER / 'VTables.json').read_text())
    identifier = 'com.apple.driver.AppleCS42L67Audio'

    def native_pointer(address):
        name = named.get(address)
        if name in local.symbols:
            return local.symbols[name]
        return relocated_native(native, packed, address)

    def code_pointer(address):
        return relocated_symbol(packed, rebuilt, identifier, f'_n51_audio_code_{int(address, 0):x}')

    # External data must have real pointer relocations. Plain @PAGE/@PAGEOFF
    # references to undefined symbols can silently link to address zero.
    assembly = (DRIVER / 'AppleCS42L67Audio.S').read_text()
    definitions = dict(re.findall(r'^#define (\S+) (\S+)',
                                 (directory / 'generated/NativeAudioSymbols.h').read_text(), re.MULTILINE))
    references = [(name, kind) for name, kind in
                  re.findall(r'adrp x\d+, (_n51_audio_\w+)@(\w+)', assembly)
                  if name in definitions]
    assert all(kind == 'GOTPAGE' for _, kind in references)
    required = {definitions[name] for name, _ in references}
    bindings = {name: int(address, 16) for address, name in
                (line.split(',', 1) for line in (directory / 'generated/audio-symbols.txt').read_text().splitlines())}
    position, symtab, dysymtab = 32, None, None
    for _ in range(struct.unpack_from('<I', rebuilt.data, 16)[0]):
        command, length = struct.unpack_from('<II', rebuilt.data, position)
        if command == 2:
            symtab = struct.unpack_from('<6I', rebuilt.data, position)
        elif command == 0xb:
            dysymtab = struct.unpack_from('<20I', rebuilt.data, position)
        position += length
    assert symtab and dysymtab
    resolved = {}
    target_segments = packed_segments(packed, identifier)
    for index in range(dysymtab[17]):
        site, bits = struct.unpack_from('<iI', rebuilt.data, dysymtab[16] + index * 8)
        name_offset = struct.unpack_from('<I', rebuilt.data, symtab[2] + (bits & 0xffffff) * 16)[0]
        start = symtab[4] + name_offset
        symbol = rebuilt.data[start:rebuilt.data.index(b'\0', start)].decode()
        if symbol not in required:
            continue
        segment = next(n for n, (a, size, _, _) in rebuilt.segments.items() if a <= site < a + size)
        address = site - rebuilt.segments[segment][0] + target_segments[segment][0]
        expected = (local.symbols[symbol] if symbol in local.symbols else
                    relocated_native(native, packed, bindings.get(symbol, abi['symbols'].get(symbol))))
        actual, = struct.unpack('<Q', packed.read(address, 8))
        assert actual == expected, f'{symbol}: external data pointer differs'
        resolved[symbol] = hex(actual)
    assert required == resolved.keys(), f'missing external data relocations: {required - resolved.keys()}'

    codec_layout = layout['codec_layout']
    insertions = codec_layout['added_slots'] if isinstance(codec_layout, dict) else ()
    mikey_insertions = layout.get('mikey_added_slots', ())
    tables = {}
    for name, (parent, old_count, _, _, _) in CLASSES.items():
        expected = [native_pointer(a) for a in classes[parent]['slots']]
        new_count = len(expected)
        c = contract[name]
        for index, address in c['overrides'].items():
            index = int(index)
            target = (slot(parent, index, insertions, mikey_insertions) if index < old_count
                      else new_count + index - old_count)
            while len(expected) <= target:
                expected.append(0)
            expected[target] = code_pointer(address)
        table = relocated_symbol(packed, rebuilt, identifier, f'__ZTV{len(name)}{name}') + 16
        actual = list(struct.unpack('<' + 'Q' * len(expected), packed.read(table, len(expected) * 8)))
        assert actual == expected, f'{name}: inherited/overridden virtual entries differ'
        maddr = relocated_symbol(packed, rebuilt, identifier,
                                 f'_n51_audio_data_{int(c["meta_vtable"], 0):x}') + 16
        original_meta = struct.unpack('<14Q', native.read(abi['symbols']['__ZTV11OSMetaClass'] + 16, 112))
        expected_meta = [native_pointer(a) for a in original_meta]
        for index, address in c['meta_overrides'].items():
            i = int(index)
            expected_meta[i if i < 12 else i + 1] = code_pointer(address)
        assert list(struct.unpack('<14Q', packed.read(maddr, 112))) == expected_meta
        tables[name] = {'parent': parent, 'instance_size': layout['classes'][name]['size'],
                        'virtual_count': len(actual), 'meta_virtual_count': len(expected_meta),
                        'virtual_entries_verified': len(actual) + len(expected_meta)}
    # Preserve the native matching data; the original N51 hardware nodes and
    # phandles are not replaced by those of the donor board.
    dt, _ = parse(device_tree.read_bytes())
    arm = dt.child('arm-io')
    wiring = []
    nodes = [('spi3', None, 'AppleSamsungSPI', 'AppleSamsungSPIController'),
             ('spi3', 'audio-codec', 'AppleCS42L67Audio', 'AppleCS42L67Audio'),
             ('i2c0', 'audio-speaker', 'AppleCS35L19Amp', 'AppleCS35L19Audio'),
             ('i2s-switch', None, 'AppleAE2Audio', 'AppleAE2I2SSwitch3')]
    nodes += [(f'mca{i}', None, 'AppleAE2Audio', 'AppleAE2MCA') for i in range(5)]
    for bus, child, provider, personality in nodes:
        node = arm.child(bus)
        if child:
            node = node.child(child)
        k = packed.kexts['com.apple.driver.' + provider]
        match = architecture_property(k, 'IOKitPersonalities')[personality]
        names = match['IONameMatch']
        names = [names] if isinstance(names, str) else names
        compatibles = [s.decode() for s in node.properties['compatible'].rstrip(b'\0').split(b'\0')]
        assert set(names) & set(compatibles), (bus, child, names, compatibles)
        if provider != 'AppleCS42L67Audio':
            assert match == architecture_property(native.kexts[k['CFBundleIdentifier']],
                                                  'IOKitPersonalities')[personality]
        wiring.append({'node': '/arm-io/' + bus + ('/' + child if child else ''),
                       'compatible': compatibles, 'driver': match['IOClass']})
    record = {
        'status': 'offline-verified', 'hardware_verified': False,
        'kernelcache': str(image.resolve()),
        'sha256': hashlib.sha256(packed.data).hexdigest(),
        'provider_sha256': hashlib.sha256(native.data).hexdigest(),
        'external_data_address_sites': len(references), 'external_data_symbols': resolved,
        'tables': tables, 'device_tree_matching': wiring,
        'native_userspace': 'IOAudio2Family user client and the selected release’s audio userspace',
        'scope': 'Serialized instance/meta vtable entries and native matching data; does not execute a full IOKit/audio lifecycle',
    }
    (directory / 'audio-verification.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def stage_tunings(archive: Path, digests: Path | None, directory: Path) -> dict:
    """Stage N51 tuning data."""
    prefix = system_configuration()['groups']['audio']['directories'][0] + '/'
    expected = None
    if digests is not None:
        prior = json.loads(digests.read_text())
        expected = {f['path'].removeprefix('/mnt6/'): f for f in prior['files']
                    if f['path'].startswith('/mnt6/' + prefix)}
    files = []
    with tarfile.open(archive) as source:
        members = {m.name: m for m in source if m.isfile() and m.name.startswith(prefix)}
        if expected is not None:
            assert members.keys() == expected.keys(), 'N51 tuning inventory differs from prior extraction'
        for name, member in sorted(members.items()):
            file = archive_file(source, member)
            digest = file.sha256
            if expected is not None:
                reference = expected[name]
                assert (member.uid, member.gid, member.mode) == (
                    reference['uid'], reference['gid'], reference['mode'] & 0o7777), name
            target = file.stage(directory / 'system-overlay')
            files.append({'path': '/' + name, 'staged': str(target.resolve()),
                          'sha256': digest, 'uid': member.uid, 'gid': member.gid,
                          'mode': f'{member.mode:04o}'})
    record = {
        'installation_performed': False, 'hardware_verified': False,
        'source_archive': str(archive.resolve()),
        'source_sha256': hashlib.sha256(archive.read_bytes()).hexdigest(),
        'file_count': len(files), 'files': files,
        'scope': 'N51 tuning bytes and metadata from the existing 16H81 extraction; no device access or iOS 13 DSP execution',
        'native_userspace': 'Retain the iOS 13 audio services and framework executables',
    }
    if digests is not None:
        record['prior_evidence'] = str(digests.resolve())
    (directory / 'system-files.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--output-directory', type=Path, default=ROOT / 'build/apple/s5l8960x/audio')
    p.add_argument('--kernelcache', type=Path, help='image to verify; defaults to the audio collection output')
    p.add_argument('--source', type=Path)
    p.add_argument('--kernel', type=Path, default=ROOT / 'build/apple/s5l8960x/output/mach.development.s5l8960x.unstripped')
    p.add_argument('--device-tree', type=Path, default=ROOT / board_profile('n51ap')['device_tree'])
    p.add_argument('--system-resources', type=Path, help='original N51 System resource tar; stage tuning data only')
    p.add_argument('--resource-digests', type=Path)
    a = p.parse_args(argv)
    source = a.source if a.source is not None else mother_kernelcache()
    record = verify(a.output_directory, source, a.kernel, a.device_tree, a.kernelcache)
    if a.system_resources:
        record['system_files'] = stage_tunings(a.system_resources, a.resource_digests, a.output_directory)
    print(json.dumps(record, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
