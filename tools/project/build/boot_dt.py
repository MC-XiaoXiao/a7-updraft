"""Compose an offline board DT candidate from an existing software fragment."""
import argparse
import hashlib
import json
from pathlib import Path
import struct

from project import ROOT
from project.build.context import DEFAULT_BOARD, board_profile
from project.build.ios13 import parse
from project.build.releases import ios_profile


def compose(hardware: bytes, software: bytes) -> bytes:
    tree, used = parse(hardware)
    fragment, end = parse(software)
    cursor = 8
    for _ in fragment.properties:
        size, = struct.unpack_from('<I', software, cursor + 32)
        cursor += 36 + ((size & 0x7fffffff) + 3 & ~3)
    # Same append as a7-loader append_software_dt. Preserve serialized hardware
    # properties, flags and padding; only the root child count changes.
    return (hardware[:4] + struct.pack('<I', len(tree.children) + len(fragment.children)) +
            hardware[8:used] + software[cursor:end])


def set_property(tree: bytes, path: str, property_name: str, value: bytes) -> bytes:
    offset = 0
    for name in filter(None, path.split('/')):
        count, children = struct.unpack_from('<II', tree, offset)
        cursor = offset + 8
        for _ in range(count):
            size, = struct.unpack_from('<I', tree, cursor + 32)
            cursor += 36 + (((size & 0x7fffffff) + 3) & ~3)
        for _ in range(children):
            child, end = parse(tree, cursor)
            if child.name == name:
                offset = cursor
                break
            cursor = end
        else:
            raise ValueError(f'DeviceTree node is absent: {path}')
    count, = struct.unpack_from('<I', tree, offset)
    cursor = offset + 8
    name = property_name.encode()
    for _ in range(count):
        key, size = struct.unpack_from('<32sI', tree, cursor)
        old_size = 36 + (((size & 0x7fffffff) + 3) & ~3)
        if key.split(b'\0', 1)[0] == name:
            tree = tree[:cursor] + tree[cursor + old_size:]
            count -= 1
            break
        cursor += old_size
    # Replace an existing property at its original position, as set_dt_property.
    prop = struct.pack('<32sI', name, len(value)) + value + bytes(-len(value) % 4)
    tree = tree[:cursor] + prop + tree[cursor:]
    return tree[:offset] + struct.pack('<I', count + 1) + tree[offset + 4:]


def main(arguments=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--board', default=DEFAULT_BOARD)
    parser.add_argument('--hardware-tree', type=Path, help='raw board DT; defaults to the selected board reference')
    parser.add_argument('--software-fragment', type=Path, required=True, help='already prepared filesystems/osenvironments fragment')
    parser.add_argument('--output-directory', type=Path, required=True)
    args = parser.parse_args(arguments)
    release = ios_profile()
    profile = board_profile(args.board, release['version'])
    hardware_path = args.hardware_tree or ROOT / profile['device_tree']
    hardware = hardware_path.read_bytes()
    software = args.software_fragment.read_bytes()
    candidate = compose(hardware, software)
    updates = []
    for path in release['patches'].get('device_tree', ()):
        document = json.loads((ROOT / path).read_text())
        rules = [*document.get('default', ()),
                 *document.get('families', {}).get(profile.get('family'), ()),
                 *document.get('boards', {}).get(args.board.lower(), ())]
        for patch in rules:
            value = bytes.fromhex(patch['hex'])
            candidate = set_property(candidate, patch['path'], patch['property'], value)
            updates.append(dict(path=patch['path'], property=patch['property'], bytes=len(value), hex=patch['hex']))
    directory = args.output_directory
    directory.mkdir(parents=True, exist_ok=True)
    output = directory / f'DeviceTree.{args.board}.{release["build"]}.static-candidate'
    output.write_bytes(candidate)
    fragment = directory / 'software-nodes.bin'
    fragment.write_bytes(software)
    def asset(path, raw):
        return dict(path=str(path.resolve()), bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest())
    record = dict(scope=__doc__, board=args.board, ios=release['version'], build=release['build'],
        inputs=dict(hardware=asset(hardware_path, hardware), software=asset(args.software_fragment, software)),
        outputs=dict(static_candidate=asset(output, candidate), software_fragment=asset(fragment, software)),
        method='Existing Pongo append_software_dt raw append; original serialized hardware prefix changes only at the root child count.',
        source_hardware_and_chosen_preserved=not updates,
        live_handoff_tree=False, boot_ready=False, hardware_verified=False,
        system_volume_selected=False, data_volume_selected=False, boot_args_generated=False,
        pending=['Live iBoot hardware/chosen state and memory-map/BootArgs ranges.',
                 f'{release["build"]} hardware property consumers and selected {args.board} driver compatibility.',
                 'A7 SEP/ANS inherited firmware, mailbox and region state.',
                 'Actual System/Data identities, final chosen/root-matching and boot arguments.'],
        loader_changed=False, device_operations=False)
    if updates:
        record['method'] += ' The selected property updates use the loader set-property semantics.'
        record['hardware_property_updates'] = updates
        record['chosen_and_all_other_source_properties_preserved'] = True
    (directory / 'device-tree-candidate.json').write_text(json.dumps(record, indent=2) + '\n')
    print(json.dumps(record, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
