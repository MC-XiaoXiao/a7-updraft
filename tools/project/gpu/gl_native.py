"""Resolve retained GLVM functions and call sites in the selected donor image."""
import json
import struct

from project import ROOT

from project.analysis.native_abi import match_instructions
from project.dyld.recover import _stub_symbols


PROFILE = ROOT / 'patches/platforms/apple/s5l8960x/gl-native.json'


def rules():
    return json.loads(PROFILE.read_text())


def code_regions(image, symbol=None):
    if symbol is not None:
        symbols = image.symbols()
        record = symbols[symbol]
        start = record['address']
        section = image.sections[record['section'] - 1]
        end = min((row['address'] for row in symbols.values()
                   if row['section'] == record['section'] and row['address'] > start),
                  default=section['address'] + section['size'])
        return [(start, image.read(start, end - start))]
    return [(s['address'], image.read(s['address'], s['size'])) for s in image.sections
            if s['name'] == '__text']


def instruction_site(image, fingerprint, symbol=None):
    matches = match_instructions(code_regions(image, symbol), fingerprint)
    if len(matches) != 1:
        raise ValueError(f'{symbol or "GL text"}: expected one instruction match, found {len(matches)}')
    return matches[0]


def resolve_site(image, rule):
    return instruction_site(image, rule['fingerprint'], rule.get('symbol')) + 4 * rule.get('instruction', 0)


def imported_stub(image, name):
    matches = [address for address, symbol in _stub_symbols(image.data).items() if symbol == name]
    if len(matches) != 1:
        raise ValueError(f'{name}: expected one imported stub, found {len(matches)}')
    return matches[0]


def native_readers(image):
    recipe = rules()
    symbols = image.symbols()
    readers = {name: symbols[symbol]['address'] for name, symbol in (
        ('type', '_glpDeserializeLLVMType'), ('value', '_glpDeserializeLLVMValue'),
        ('u32', '_glpDeserializeuint32'))}
    readers['strnlen'] = imported_stub(image, '_strnlen')
    for name, symbol in [('int_call', '_glpLLVMConstInt'), ('real_call', '_glpLLVMConstReal')]:
        # Resume at the native LLVM call, retaining its original value-table tail.
        readers[name] = instruction_site(image,
            recipe['constant_value_tail'], symbol)
    branch = instruction_site(image, recipe['constant_error_branch'], '_glpLLVMConstInt') + 12
    word, = struct.unpack('<I', image.read(branch, 4))
    immediate = word >> 5 & 0x7ffff
    if immediate & 0x40000:
        immediate -= 0x80000
    readers['error'] = branch + immediate * 4
    return readers
