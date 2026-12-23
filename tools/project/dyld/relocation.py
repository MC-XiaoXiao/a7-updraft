"""Recover typed non-instruction references for ARM64 extraction audits.

These records do not replace LC_SEGMENT_SPLIT_INFO. Swift descriptors and CFA
instruction operands are outside this module's coverage; ordinary const/data
words are never classified by whether their values resemble addresses.

Encoding sources:
* Swift swift-5.2-RELEASE, docs/ABI/Mangling.rst (Symbolic references),
  lib/Demangling/Demangler.cpp (demangleSymbolicReference), and
  stdlib/public/runtime/MetadataLookup.cpp (ResolveAsSymbolicReference).
* Apple libunwind-201, compact_unwind_encoding.h, DwarfParser.hpp and
  AddressSpace.hpp (getEncodedP). The parser below is an independent Python
  implementation of those on-disk formats, not a port of n61-patcher's scanner.
"""

from dataclasses import dataclass
import struct

from project.dyld.cache import uleb
from project.dyld.image import commands


@dataclass(frozen=True)
class Relocation:
    file: int
    source: int
    target: int
    kind: str
    width: int
    base: int | None  # None for absolute encodings; otherwise the encoded origin.
    signed: bool
    indirect: bool | None = False  # None when only the common encoding is specified.
    encoding: int | None = None  # Swift control byte or DW_EH_PE encoding.
    symbolic_kind: str | None = None

    @property
    def value(self):
        return self.target - (self.base if self.base is not None else 0)

    def relocated_value(self, move):
        """Compute an encoded value using an explicit, already chosen VM layout."""
        return move(self.target) - (move(self.base) if self.base is not None else 0)


@dataclass(frozen=True)
class _Section:
    name: str
    file: int
    address: int
    size: int

    def address_of(self, offset):
        return self.address + offset - self.file


def _sections(data):
    image_base = None
    sections = []
    for position, command, _ in commands(data):
        if command != 0x19:
            continue
        address, _, file, size = struct.unpack_from('<4Q', data, position + 24)
        if file == 0 and size:
            image_base = address
        for index in range(struct.unpack_from('<I', data, position + 64)[0]):
            offset = position + 72 + index * 80
            name, _, address, size, file = struct.unpack_from('<16s16sQQI', data, offset)
            sections.append(_Section(name.rstrip(b'\0').decode(), file, address, size))
    return image_base, sections


def _swift_references(data, section):
    position = section.file
    end = position + section.size
    meanings = {1: ('context', False), 2: ('context', True), 9: ('accessor-function', False)}
    while position < end:
        marker = data[position]
        position += 1
        if not 1 <= marker <= 31:
            continue  # String terminators and 0xff alignment bytes are not payloads.
        relative = marker <= 23
        width = 4 if relative else 8
        value, = struct.unpack_from('<i' if relative else '<Q', data, position)
        source = section.address_of(position)
        kind, indirect = meanings.get(marker, (None, None))
        # Symbolic references are not RelativeIndirectablePointer: their low
        # bits are part of the signed displacement, and zero is not a sentinel.
        yield Relocation(position, source, source + value if relative else value,
                         'swift-relative32' if relative else 'swift-absolute64',
                         width, source if relative else None, relative,
                         indirect, marker, kind)
        position += width  # Payload bytes can themselves contain zero/control bytes.


def _unwind_personalities(data, section, image_base):
    offset, count = struct.unpack_from('<II', data, section.file + 12)
    for index in range(count):
        position = section.file + offset + index * 4
        # The array stores uint32_t words, but Apple libunwind's consumer casts
        # get32() to int32_t before adding dso_base (UnwindCursor.hpp:1821).
        value, = struct.unpack_from('<i', data, position)
        yield Relocation(position, section.address_of(position), image_base + value,
                         'unwind-personality32', 4, image_base, True, True)


def _sleb(data, position):
    start = position
    value, position = uleb(data, position)
    if data[position - 1] & 0x40:
        value -= 1 << (7 * (position - start))
    return value, position


def _eh_value(data, position, encoding):
    """Decode a fixed-width EH value without following indirect pointers."""
    application = encoding & 0x70
    form = encoding & 15
    formats = {0: 'q' if application == 0x10 else 'Q', 2: 'H', 3: 'I', 4: 'Q',
               10: 'h', 11: 'i', 12: 'q'}
    if form not in formats or application not in (0, 0x10):
        raise ValueError(f'unsupported EH pointer encoding {encoding:#x}')
    fmt = formats[form]
    value, = struct.unpack_from('<' + fmt, data, position)
    width = struct.calcsize(fmt)
    return value, position + width, fmt.islower()


def _eh_references(data, section):
    cies = {}
    position = section.file
    end = position + section.size

    def pointer(at, encoding, kind, nullable=False):
        value, following, signed = _eh_value(data, at, encoding)
        if nullable and value == 0:
            return None, following
        source = section.address_of(at)
        base = source if encoding & 0x70 == 0x10 else None
        return Relocation(at, source, value + (base if base is not None else 0), kind,
                          following - at, base, signed, bool(encoding & 0x80), encoding), following

    while position < end:
        start = position
        length, = struct.unpack_from('<I', data, position)
        position += 4
        if length == 0:
            break
        if length == 0xffffffff:
            length, = struct.unpack_from('<Q', data, position)
            position += 8
        record_end = position + length
        id_at = position
        identifier, = struct.unpack_from('<I', data, position)
        position += 4
        if identifier == 0:
            version = data[position]
            position += 1
            if version not in (1, 3):
                raise ValueError(f'unsupported EH CIE version {version}')
            terminator = data.index(0, position)
            augmentation = data[position:terminator]
            position = terminator + 1
            _, position = uleb(data, position)  # Code alignment.
            _, position = _sleb(data, position)  # Data alignment.
            if version == 1:
                position += 1
            else:
                _, position = uleb(data, position)  # Return address register.
            fde_encoding, lsda_encoding = 0, 0xff
            augmented = augmentation.startswith(b'z')
            if augmented:
                _, position = uleb(data, position)
                for letter in augmentation[1:]:
                    if letter == ord('P'):
                        encoding = data[position]
                        reference, position = pointer(position + 1, encoding, 'eh-personality')
                        yield reference
                    elif letter == ord('L'):
                        lsda_encoding = data[position]
                        position += 1
                    elif letter == ord('R'):
                        fde_encoding = data[position]
                        position += 1
                    elif letter != ord('S'):
                        raise ValueError(f'unsupported EH CIE augmentation {augmentation!r}')
            elif augmentation:
                raise ValueError(f'unsupported EH CIE augmentation {augmentation!r}')
            cies[start] = (fde_encoding, lsda_encoding, augmented)
        else:
            fde_encoding, lsda_encoding, augmented = cies[id_at - identifier]
            reference, position = pointer(position, fde_encoding, 'eh-function')
            yield reference
            _, position, _ = _eh_value(data, position, fde_encoding & 15)  # PC range is a length.
            if augmented:
                _, position = uleb(data, position)
                if lsda_encoding != 0xff:
                    reference, position = pointer(position, lsda_encoding, 'eh-lsda', nullable=True)
                    if reference is not None:
                        yield reference
        position = record_end  # CFA instructions are deliberately outside this audit's scope.


def _objc_method_references(data, sections):
    """objc4 small method_t: three field-relative int32 values per entry."""
    mappings = [struct.unpack_from('<4Q', data, at + 24)
                for at, kind, _ in commands(data) if kind == 0x19]

    def offset(address):
        vm, _, file, _ = next(m for m in mappings if m[0] <= address < m[0] + m[3])
        return file + address - vm

    def pointer(address):
        return struct.unpack_from('<Q', data, offset(address))[0]

    lists = set()
    for section in sections:
        if section.name not in ('__objc_classlist', '__objc_nlclslist', '__objc_catlist',
                                '__objc_nlcatlist', '__objc_catlist2', '__objc_protolist'):
            continue
        for at in range(section.file, section.file + section.size, 8):
            root, = struct.unpack_from('<Q', data, at)
            if not root:
                continue
            if section.name in ('__objc_classlist', '__objc_nlclslist'):
                for cls in (root, pointer(root)):
                    if cls:
                        ro = pointer(cls + 32) & ~7
                        lists.add(pointer(ro + 32))
            else:
                fields = (24, 32, 40, 48) if section.name == '__objc_protolist' else (16, 24)
                lists.update(pointer(root + field) for field in fields)
    for methods in sorted(lists - {0}):
        at = offset(methods)
        flags, count = struct.unpack_from('<II', data, at)
        if not flags & 0x80000000:
            continue
        for entry in range(count):
            for field, label in enumerate(('name', 'types', 'imp')):
                file = at + 8 + entry * 12 + field * 4
                value, = struct.unpack_from('<i', data, file)
                if value:
                    source = methods + file - at
                    yield Relocation(file, source, source + value, 'objc-method-' + label + '32',
                                     4, source, True, field == 0 and not flags & 0x40000000)


def recover_relocations(raw):
    """Return typed Swift, ObjC method and unwind address references.

The target of an indirect reference is the pointer slot, not its pointee.
Reserved Swift controls retain their documented encoding with unknown semantic
kind. This is partial relocation evidence, not a reconstructed split-seg stream.
"""
    data = bytes(raw)
    image_base, sections = _sections(data)
    references = []
    for section in sections:
        if section.name == '__swift5_typeref':
            references.extend(_swift_references(data, section))
        elif section.name == '__unwind_info':
            references.extend(_unwind_personalities(data, section, image_base))
        elif section.name == '__eh_frame':
            references.extend(_eh_references(data, section))
    references.extend(_objc_method_references(data, sections))
    return references
