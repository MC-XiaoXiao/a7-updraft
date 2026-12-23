"""Load the original N51 SIO firmware through the selected SmartIO host ABI.

AppleT7000SmartIO embeds A8 firmware. Loading it on A7 was observed to cause
"Firmware fatal data abort". Use the platform's original A7 firmware payload
and retain the selected host driver.
"""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import struct

from project.analysis import armv8
from project.analysis.native_abi import ProviderImage, adrp_target, canonical_mov, canonical_moves, match_instructions
from project.build.firmware import load

BUNDLE = 'com.apple.driver.AppleT7000SmartIO'
DONOR_BUNDLE = 'com.apple.driver.AppleS5L8960XSmartIO'
COMPONENT = 'AppleS5L8960XSmartIO'
FIRMWARE_SIZE = 0x71550
STOCK_SIZE = 0x788e0


def need(ok: bool, message: str) -> None:
    if not ok:
        raise ValueError('A7 SmartIO: ' + message)


def _segments(image: ProviderImage, address: int) -> tuple[list[dict], list[dict]]:
    commands, = struct.unpack('<I', image.read(address + 16, 4))
    position = address + 32
    segments, sections = [], []
    for _ in range(commands):
        command, length = struct.unpack('<II', image.read(position, 8))
        if command == 0x19:  # LC_SEGMENT_64
            segment = struct.unpack('<II16sQQQQiiII', image.read(position, 72))
            name = segment[2].rstrip(b'\0').decode()
            segments.append({'name': name, 'vm': segment[3]})
            if name in ('__DATA', '__TEXT_EXEC'):
                for index in range(segment[9]):
                    s = struct.unpack('<16s16sQQIIIIIIII', image.read(position + 72 + 80 * index, 80))
                    sections.append({'name': s[0].rstrip(b'\0').decode(), 'segment': name,
                                     'vm': s[2], 'size': s[3]})
        position += length
    return segments, sections


def _firmware_section(sections: list[dict]) -> dict:
    matches = [s for s in sections if s['name'] == '__firmware' and s['segment'] == '__DATA']
    need(len(matches) == 1, 'expected a single __DATA,__firmware section')
    return matches[0]


def extract_firmware(path: Path) -> tuple[bytes, dict]:
    """Extract the firmware section from an explicitly supplied stock kernelcache."""
    image = ProviderImage(path)
    bundle = image.kexts.get(DONOR_BUNDLE)
    need(bundle is not None, f'{DONOR_BUNDLE} is missing from the donor')
    # iOS 12 links this Kext into the kernel and merges its firmware section
    # into the cache's outer __DATA segment.
    address = bundle.get('_PrelinkExecutableLoadAddr', int(image.segments[0]['vmaddr'], 0))
    _, sections = _segments(image, address)
    section = _firmware_section(sections)
    need(section['size'] == FIRMWARE_SIZE, 'donor firmware size differs from the N51 loader contract')
    body = image.read(section['vm'], section['size'])
    provenance = {'bundle_identifier': DONOR_BUNDLE,
                  'source_sha256': hashlib.sha256(image.data).hexdigest(),
                  'source_address': hex(section['vm']), 'section': '__DATA,__firmware',
                  'size': len(body), 'sha256': hashlib.sha256(body).hexdigest()}
    return body, provenance


def _layout(read, sections):
    text = next(s for s in sections if (s['segment'], s['name']) == ('__TEXT_EXEC', '__text'))
    code = [(text['vm'], canonical_moves(read(text['vm'], text['size'])))]
    section = _firmware_section(sections)
    need(section['size'] == STOCK_SIZE, 'unexpected embedded firmware size')
    dma = match_instructions(code, 'aa0003f4 f9404408 f9026668 b4000008/ff00001f '
                                   '52800008/ffe0001f f90003e8')
    dma_offset = 16
    if not dma:
        # 19H422 checks the device-memory descriptor's type before storing
        # the returned pointer. The firmware SoC immediate follows that store.
        dma = match_instructions(code, 'f9404400 90000008/9f00001f f9400108/ffc003ff '
                                       'f9400101 94000000/fc000000 f9026660 '
                                       'b4000000/ff00001f 52800008/ffe0001f f90003e8')
        dma_offset = 28
    need(len(dma) == 1, 'firmware DMA setup changed')
    loader = match_instructions(code, '90000008/9f00001f f9400100/ffc003ff 52800001/ffe0001f '
                                      '72a000e1 52800062 94000000/fc000000')
    early = match_instructions(code, '90000008/9f00001f f9400100/ffc003ff 52800062 '
                                     '52800001/ffe0001f 72a000e1 94000000/fc000000')
    size_offset = 12 if early else 8
    loader += early
    need(len(loader) == 1, 'firmware loader changed')
    page, load_pointer = struct.unpack('<II', read(loader[0], 8))
    cell = adrp_target(loader[0], page) + 8 * ((load_pointer >> 10) & 0xfff)
    pointer, = struct.unpack('<Q', read(cell, 8))
    need(pointer == section['vm'], 'firmware loader pointer does not address the firmware section')
    changes = []
    # These MOV immediates are independent of prelink relocation. The following
    # MOVK retains the common upper half of both firmware sizes (0x7).
    for address, reg, before, after in [(dma[0] + dma_offset, 8, 0x7000, 0x8960),
                                        (loader[0] + size_offset, 1, STOCK_SIZE & 0xffff, FIRMWARE_SIZE & 0xffff)]:
        original = struct.unpack('<I', read(address, 4))[0]
        expected = 0x52800000 | (before << 5) | reg
        changes.append(dict(address=address,
                            before=struct.pack('<I', original if canonical_mov(original) == expected else expected),
                            after=struct.pack('<I', 0x52800000 | (after << 5) | reg)))
    return section, changes


def layout(data, kernel, images):
    def read(address, size):
        offset = kernel.offset(address, size)
        return data[offset:offset + size]

    image = images[BUNDLE]
    section, changes = _layout(read, image.sections)
    for change in changes:
        change['offset'] = kernel.offset(change['address'], 4)
    return section, changes


def _host(path: Path) -> dict:
    image = ProviderImage(path)
    bundle = image.kexts.get(BUNDLE)
    need(bundle is not None, f'{BUNDLE} is missing from the host provider')
    _, sections = _segments(image, bundle['_PrelinkExecutableLoadAddr'])
    section, changes = _layout(image.read, sections)
    need(all(image.read(c['address'], 4) == c['before'] for c in changes),
         'original host provider firmware instructions changed')
    stock = image.read(section['vm'], section['size'])
    return stock, {'host_source_sha256': hashlib.sha256(image.data).hexdigest(),
                   'stock_firmware_sha256': hashlib.sha256(stock).hexdigest()}


def _audit(data, kernel, images, host, *, required=False, packaged=None) -> dict:
    if BUNDLE not in images:
        need(not required, 'native SmartIO provider is missing')
        return {'applied': False}
    section, changes = layout(data, kernel, images)
    off = kernel.offset(section['vm'], section['size'])
    body = data[off:off + section['size']]
    if all(data[c['offset']:c['offset'] + 4] == c['before'] for c in changes):
        if host:
            need(body == host[0],
                 'pristine firmware differs from the selected host provider')
        need(not required, 'A8 firmware has not been replaced')
        return dict(applied=False, firmware_soc='T7000', compatible_with_a7=False)
    firmware_data = body[:FIRMWARE_SIZE]
    expected, firmware = packaged if packaged is not None else load(COMPONENT)
    need(firmware_data == expected, 'embedded firmware differs from the platform payload')
    need(not any(body[FIRMWARE_SIZE:]), 'old A8 firmware tail was not cleared')
    for c in changes:
        need(data[c['offset']:c['offset'] + 4] == c['after'],
             f"instruction mismatch at {c['address']:#x}")
    result = dict(applied=True, bundle=BUNDLE, firmware_soc='S5L8960X',
                  firmware_bytes=len(firmware_data),
                  firmware_sha256=firmware.get('sha256') or hashlib.sha256(firmware_data).hexdigest(),
                  firmware_address=hex(section['vm']), firmware=firmware,
                  host_driver='AppleT7000SmartIO', hardware_verified=False,
                  scope='embedded firmware bytes and loader layout; host/firmware protocol awaits runtime verification')
    if firmware.get('source', {}).get('kernelcache_sha256'):
        result['source_sha256'] = firmware['source']['kernelcache_sha256']
    if host:
        result.update(host[1])
    return result


def audit(data, kernel, images, source: Path | None = None, *, required=False) -> dict:
    host = _host(source) if source and BUNDLE in images else None
    return _audit(data, kernel, images, host, required=required)


def apply(path: Path, source: Path) -> dict:
    data, kernel, images = armv8.context(path)
    need(BUNDLE in images, 'native SmartIO provider is missing')
    host = _host(source)
    before = _audit(data, kernel, images, host)
    need(not before['applied'], 'firmware already replaced')
    section, changes = layout(data, kernel, images)
    packaged = load(COMPONENT)
    body, _ = packaged
    need(len(body) == FIRMWARE_SIZE, 'platform firmware size differs from the N51 loader contract')
    result = bytearray(data)
    off = kernel.offset(section['vm'], section['size'])
    result[off:off + section['size']] = body + bytes(section['size'] - len(body))
    for c in changes:
        result[c['offset']:c['offset'] + 4] = c['after']
    report = _audit(result, kernel, images, host, required=True, packaged=packaged)
    path.write_bytes(result)
    return report


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description='Extract original A7 SmartIO firmware')
    parser.add_argument('--image', type=Path, required=True, help='decompressed stock A7 kernelcache')
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args(argv)
    body, record = extract_firmware(args.image)
    args.output.write_bytes(body)
    print(json.dumps(record, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
