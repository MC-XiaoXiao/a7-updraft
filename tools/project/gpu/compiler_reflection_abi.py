"""Emit native Metal argument flags while retaining the donor compiler records."""
import json
import struct

from project import ROOT
from project.analysis.native_abi import match_text


PROFILE = ROOT / 'patches/platforms/apple/s5l8960x/agx-compiler-reflection.json'


def reflection_argument_flags(image, data, target_cache, address):
    rule = json.loads(PROFILE.read_text())
    reference = rule['reference']
    matches = match_text(target_cache.image(reference['image']), bytes.fromhex(reference['bytes']))
    if len(matches) != 1:
        raise ValueError('Unsupported native compiler argument flags')
    reference['address'] = hex(matches[0])
    writer = rule['writer']
    matches = match_text(image, bytes.fromhex(writer['bytes']))
    if len(matches) != 1:
        raise ValueError('Unsupported donor compiler argument flags')
    writer['address'] = hex(matches[0])
    site = matches[0] + writer['call_offset']
    struct.pack_into('<I', data, image.offset(site), 0x94000000 | (((address - site) >> 2) & 0x3ffffff))
    return bytes.fromhex(rule['adapter']), dict(profile=str(PROFILE), site=hex(site), adapter=hex(address),
        reference=reference, writer=writer, gpu_binary_changed=False, reflection_lengths_changed=False)
