"""Resolve compiler path operands, native import calls and section-free padding."""
import json
import struct

from project import ROOT
from project.analysis.native_abi import adrp_target, branch_target, match_instructions
from gl_native import code_regions, imported_stub, instruction_site


PROFILE = ROOT / 'patches/platforms/apple/s5l8960x/compiler-native.json'


def rules():
    return json.loads(PROFILE.read_text())


def references_string(image, site, text):
    page, add = struct.unpack('<2I', image.read(site, 8))
    address = adrp_target(site, page) + (add >> 10 & 4095)
    expected = text.encode() + b'\0'
    return any(s['vmaddr'] <= address <= s['vmaddr'] + s['filesize'] - len(expected)
               for s in image.segments) and image.read(address, len(expected)) == expected


def string_operand(image, text, register, symbol=None):
    matches = []
    for start, data in code_regions(image, symbol):
        for offset in range(0, len(data) - 7, 4):
            page, add = struct.unpack_from('<2I', data, offset)
            if (page & 0x9f00001f == 0x90000000 | register
                    and add & 0xffc003ff == 0x91000000 | register << 5 | register
                    and references_string(image, start + offset, text)):
                matches.append(start + offset)
    site, = matches
    return site


def frontend_loader(image):
    recipe = rules()
    matches = match_instructions(code_regions(image), recipe['backend_load'])
    matches = [site for site in matches if references_string(image, site, recipe['backend_path'])]
    site, = matches
    loader = {name: imported_stub(image, '_' + name) for name in ('dlopen', 'dlerror', 'dlsym')}
    # The matched MOV w1,#5 passes the original mode directly to the following BL.
    call = site + 12
    if branch_target(call, struct.unpack('<I', image.read(call, 4))[0]) != loader['dlopen']:
        raise ValueError('Compiler backend path is not passed to the native dlopen import')
    return site, call, loader


def resource_directory_length(image):
    directory = rules()['resource_directory']
    site = string_operand(image, directory, 8)
    # Native llvm::StringRef stores this same pointer and its adjacent length.
    length = site + 8
    if struct.unpack('<I', image.read(length, 4))[0] != 0x52800009 | (len(directory) << 5):
        raise ValueError('Compiler resource directory does not use the native StringRef length')
    return length


def service_loader_call(image):
    target = imported_stub(image, '_dlopen')
    matches = []
    for start, data in code_regions(image):
        for index, (word,) in enumerate(struct.iter_unpack('<I', data[:len(data) // 4 * 4])):
            site = start + 4 * index
            if word & 0xfc000000 == 0x94000000 and branch_target(site, word) == target:
                matches.append(site)
    call, = matches
    return call


def service_reply_site(image):
    return instruction_site(image, rules()['reply_error']) + 4


def diagnostic_padding(image):
    # Allocate both diagnostic bodies in section-free executable header padding.
    header_end = max(position + size for _, position, size in image.commands)
    segment = next(s for s in image.segments if s['fileoff'] == 0 and s['prot'] & 4)
    start = (segment['vmaddr'] + header_end + 4095) & -4096
    first = min(s['address'] for s in image.sections if s['segment'] == segment['name'] and s['size'])
    if start + 384 > first:
        raise ValueError('Compiler service has no section-free diagnostic padding')
    return start, start + 256
