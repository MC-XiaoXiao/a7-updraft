"""Install the 17H35 depth16 format paths in the standalone 16H88 G3 plugin."""
from pathlib import Path
import json
import struct
import subprocess
import tempfile

from kernel_abi import MachO
from gl_native import resolve_site
from project import ROOT
from project.analysis.native_abi import adrp_target, match_instructions

from project import ROOT

SOURCE = ROOT / 'drivers/gpu/user/AGXMetal22Depth.S'
PROFILE = ROOT / 'patches/platforms/apple/s5l8960x/metal-depth16-native.json'

def apply(image, data):
    profile = json.loads(PROFILE.read_text())
    # The standalone packer creates this executable segment for the plugin's
    # initializer. Extend the section into its existing file-backed padding.
    section = next(s for s in image.sections if s['name'] == '__a7_init')
    base = section['address'] + 16
    with tempfile.TemporaryDirectory() as tmp:
        obj = Path(tmp) / 'depth.o'
        subprocess.run(['clang', '-target', 'arm64-apple-ios13.0', '-c', str(SOURCE), '-o', str(obj)], check=True)
        asm = MachO(obj)
        code = next(s for s in asm.sections if s['name'] == '__text')
        blob = asm.data[code['offset']:code['offset'] + code['size']]
        symbols = {k: base + v['address'] - code['address'] for k, v in asm.symbols().items() if v['section']}

    def replace(address, original, new):
        off = image.offset(address)
        actual = data[off:off + len(original)]
        if actual != original and actual != new:
            raise ValueError(f'Unsupported G3 depth16 patch site at {address:#x}')
        data[off:off + len(original)] = new

    def instruction(address, original, new):
        replace(address, struct.pack('<I', original), struct.pack('<I', new))

    def immediate(address, old, new, shift):
        instr, = struct.unpack_from('<I', data, image.offset(address))
        width = 16 if shift == 5 else 12
        op = instr & ~(((1 << width) - 1) << shift)
        instruction(address, op | (old << shift), op | (new << shift))

    def call(address, original, target):
        instruction(address, original, 0x94000000 | (((symbols[target] - address) // 4) & 0x3ffffff))

    replace(base, bytes(len(blob)), blob)
    segment_cmd = next(pos for cmd, pos, _ in image.commands if cmd == 0x19 and
                       image.data[pos+8:pos+24].rstrip(b'\0') == b'__TEXT_EXEC')
    struct.pack_into('<Q', data, segment_cmd + 72 + 40, 16 + len(blob))

    rule = profile['format_table']
    reference = resolve_site(image, rule)
    page, add = struct.unpack('<2I', image.read(reference, 8))
    table = adrp_target(reference, page) + (add >> 10 & 4095)
    entry = table + rule['index'] * 4
    before = image.read(entry, 4)
    fallback = table + struct.unpack('<i', before)[0]
    if not match_instructions([(fallback, image.read(fallback, 12))], rule['fallback']):
        raise ValueError('Unsupported G3 depth16 format fallback')
    replace(entry, before, struct.pack('<i', symbols['_AGXD16Format'] - table))
    for rule in profile['immediates']:
        immediate(resolve_site(image, rule), rule['old'], rule['new'], rule['shift'])
    address = resolve_site(image, profile['swizzle'])
    delta = symbols['_AGXD16Swizzles'] - address
    adr = 0x10000009 | ((delta & 3) << 29) | (((delta >> 2) & 0x7ffff) << 5)
    replace(address, image.read(address, 8), struct.pack('<II', adr, 0xd503201f))
    for rule in profile['calls']:
        call(resolve_site(image, rule), int(rule['before'], 16), rule['target'])
