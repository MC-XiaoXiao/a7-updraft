"""Add a scan-progress timeout to the Z2 download image."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import shutil
import struct
import subprocess
import tarfile
import tempfile

from project import ROOT
from project.build.context import BUILD, DEFAULT_BOARD, PATCH_DIR, RELEASE, board_profile
from project.build.system import group_files, source_path, system_configuration

PROFILE = PATCH_DIR / 'touch-scan-watchdog.json'
RECIPE = json.loads(PROFILE.read_text())
KEY = RECIPE['personality']
TIMEOUT_TICKS = RECIPE['timeout_ticks']
STATE_SIZE = RECIPE['state_bytes']
SOURCE = PROFILE.parent / RECIPE['source']


def swap_words(data: bytes) -> bytes:
    if len(data) % 2:
        raise ValueError('Z2 payload must contain whole 16-bit words')
    result = bytearray(data)
    result[0::2], result[1::2] = data[1::2], data[0::2]
    return bytes(result)


def decode(packet: bytes) -> bytes:
    if len(packet) < 16 or packet[:4] != bytes.fromhex('18e13001'):
        raise ValueError('expected a preconstructed Z2 packet')
    size = int.from_bytes(packet[4:6], 'big') * 4
    if len(packet) != size + 16 or len(packet) > 65536:
        raise ValueError('invalid Z2 length or native single-image limit exceeded')
    if int.from_bytes(packet[10:12], 'big') != sum(packet[4:10]):
        raise ValueError('Z2 header checksum mismatch')
    trailer = packet[-4:]
    checksum = int.from_bytes(trailer[:2], 'big') | int.from_bytes(trailer[2:], 'big') << 16
    if sum(packet[12:-4]) != checksum:
        raise ValueError('Z2 payload checksum mismatch')
    return swap_words(packet[12:-4])


def encode(payload: bytes, load_address: int = 0) -> bytes:
    if len(payload) % 4 or len(payload) + 16 > 65536:
        raise ValueError('unaligned payload or native Z2 single-image limit exceeded')
    wire = swap_words(payload)
    header = bytearray(bytes.fromhex('18e13001') + struct.pack('>HIH', len(wire) // 4, load_address, 0))
    header[10:12] = struct.pack('>H', sum(header[4:10]))
    checksum = sum(wire)
    return bytes(header) + wire + struct.pack('>HH', checksum & 0xffff, checksum >> 16)


def resolve_wait(rom: bytes, load_address: int = 0) -> tuple[int, int, dict[str, int]]:
    words = [word for word, in struct.iter_unpack('<H', rom)]
    sites, symbols = {}, {}
    for name, witness in RECIPE['matches'].items():
        mask_words = [item.split('/', 1) for item in witness['instructions']]
        pattern = [(int(parts[0], 16), int(parts[1], 16) if len(parts) == 2 else 0xffff)
                   for parts in mask_words]
        first, mask = pattern[0]
        matches = [index for index, word in enumerate(words[:len(words) - len(pattern) + 1])
                   if word & mask == first and all(words[index + j] & bits == value
                                                  for j, (value, bits) in enumerate(pattern[1:], 1))]
        if len(matches) != 1:
            raise ValueError(f'scan wait hook preimage mismatch: {name} has {len(matches)} matches')
        index, = matches
        sites[name] = load_address + 2 * index
        for symbol, reference in witness['literals'].items():
            load = index + reference['load']
            literal = ((load_address + 2 * load + 4) & ~3) + 4 * (words[load] & 0xff) - load_address
            value, = struct.unpack_from('<I', rom, literal)
            if 'field' in reference:
                field = words[index + reference['field']]
                scale = {0x6800: 4, 0x7800: 1, 0x8800: 2}[field & 0xf800]
                value += (field >> 6 & 31) * scale
            symbols[symbol] = value
    entry = sites[RECIPE['hook']]
    end = entry + 2 * RECIPE['displaced_halfwords']
    return entry, end, symbols


def compile_watchdog(directory: Path, append_at: int, resume: int, symbols: dict[str, int]) -> bytes:
    clang, linker = shutil.which('clang'), shutil.which('ld.lld')
    if not clang or not linker:
        raise RuntimeError('clang with ARM support and ld.lld are required')
    directory.mkdir(parents=True, exist_ok=True)
    obj, binary = directory / 'scan-watchdog.o', directory / 'scan-watchdog.bin'
    subprocess.run([clang, '--target=arm-none-eabi', '-mcpu=arm7tdmi', '-mthumb',
                    *(f'-D{name}={value:#x}' for name, value in symbols.items()),
                    f'-DNATIVE_RESUME={resume | 1:#x}',
                    '-c', str(SOURCE), '-o', str(obj)], check=True)
    subprocess.run([linker, '--build-id=none', '--image-base=0', '--oformat=binary',
                    '-Ttext=' + hex(append_at), '-e', 'scan_watchdog',
                    str(obj), '-o', str(binary)], check=True)
    code = binary.read_bytes()
    if len(code) <= STATE_SIZE or len(code) % 4 or code[-STATE_SIZE:] != bytes(STATE_SIZE):
        raise ValueError('invalid watchdog image or nonzero initial state')
    return code


def patch(packet: bytes, directory: Path) -> tuple[bytes, dict]:
    rom = decode(packet)
    load_address = int.from_bytes(packet[6:10], 'big')
    hook, hook_end, symbols = resolve_wait(rom, load_address)
    append_at = load_address + len(rom)
    extension = compile_watchdog(directory, append_at, hook_end, symbols)
    changed = bytearray(rom)
    # The literal follows LDR/BX, with the NOP on whichever side aligns it.
    halfword_aligned = bool(hook & 2)
    trampoline = struct.pack('<HH', 0x4b00 | halfword_aligned, 0x4718)
    nop = struct.pack('<H', 0x46c0)
    pointer = struct.pack('<I', append_at | 1)
    changed[hook - load_address:hook_end - load_address] = trampoline + (nop + pointer if halfword_aligned else pointer + nop)
    changed.extend(extension)
    result = encode(bytes(changed), load_address)
    if decode(result) != bytes(changed):
        raise ValueError('patched firmware did not round-trip')
    record = {
        'patch': RECIPE['label'], 'original_sha256': hashlib.sha256(packet).hexdigest(),
        'patched_sha256': hashlib.sha256(result).hexdigest(),
        'constructed_bytes': len(result), 'hook': hex(hook),
        'load_address': hex(load_address),
        'extension': hex(append_at), 'resume': hex(hook_end),
        'state_address': hex(append_at + len(extension) - STATE_SIZE),
        'native_symbols': {key: hex(value) for key, value in symbols.items()},
        'state_bytes': STATE_SIZE,
        'timeout_ticks': TIMEOUT_TICKS, 'hardware_verified': False,
        'source_sha256': hashlib.sha256(SOURCE.read_bytes()).hexdigest(),
        'scope': RECIPE['scope'],
    }
    return result, record


def read_mtprops(mtprops: Path | None, board: str = DEFAULT_BOARD) -> tuple[bytes, str]:
    if mtprops is not None:
        return mtprops.read_bytes(), str(mtprops.resolve())
    config = system_configuration(board)
    group = config['groups']['touch']
    source = source_path(config['sources'][group['source']])
    with tarfile.open(source) as archive:
        file, = group_files(archive, group)
        return file.data, f'{source}!/{file.member.name}'


def stage(mtprops: Path | None, directory: Path, board: str = DEFAULT_BOARD) -> tuple[Path, dict]:
    code = board_profile(board)['board_code']
    original, original_path = read_mtprops(mtprops, board)
    properties = plistlib.loads(original)
    directory.mkdir(parents=True, exist_ok=True)
    if RELEASE['major'] >= 16 and board in ('j85map', 'j71ap'):
        # These controllers have different scan state machines from C1F57,3.
        key = {'j85map': 'C1F14,3', 'j71ap': 'C1F15,1'}[board]
        packet = properties[key]['Constructed Firmware']
        assert encode(decode(packet), int.from_bytes(packet[6:10], 'big')) == packet
        record = dict(personality=key, patch=None, original_sha256=hashlib.sha256(packet).hexdigest(),
                      scope='Stock iPad Z2 firmware, no N51 scan watchdog', hardware_verified=False)
        staged = original
    else:
        if not isinstance(properties, dict) or not isinstance(properties.get(KEY), dict):
            raise ValueError(f'{code}.mtprops must contain the C1F57,3 personality')
        selected = properties[KEY]
        if selected.get('PreconstructedBootloadPacketType') != RECIPE['packet_type']:
            raise ValueError(f"expected {code} {KEY} / {RECIPE['packet_type']}")
        with tempfile.TemporaryDirectory(prefix='touch-watchdog-') as temporary:
            selected['Constructed Firmware'], record = patch(selected['Constructed Firmware'], Path(temporary))
        fmt = plistlib.FMT_BINARY if original.startswith(b'bplist00') else plistlib.FMT_XML
        staged = plistlib.dumps(properties, fmt=fmt, sort_keys=False)
    target = directory / f'system-overlay/usr/share/firmware/multitouch/{code}.mtprops'
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_bytes(staged)
    target.chmod(0o644)
    record.update(source_mtprops=original_path, staged_mtprops=str(target.resolve()),
                  source_mtprops_sha256=hashlib.sha256(original).hexdigest(),
                  staged_mtprops_sha256=hashlib.sha256(target.read_bytes()).hexdigest(),
                  installation_performed=False)
    (directory / 'scan-watchdog.json').write_text(json.dumps(record, indent=2) + '\n')
    return target, record


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--board', default=DEFAULT_BOARD)
    parser.add_argument('--mtprops', type=Path, help='override the bundled original .mtprops')
    parser.add_argument('--output-directory', type=Path,
                        default=BUILD / 'touch-firmware')
    args = parser.parse_args(argv)
    try:
        _, record = stage(args.mtprops, args.output_directory, board=args.board)
    except (OSError, ValueError, KeyError, RuntimeError, subprocess.CalledProcessError) as error:
        parser.exit(1, 'touch-firmware: ' + str(error) + '\n')
    print(json.dumps(record, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
