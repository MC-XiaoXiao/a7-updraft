"""Restore shared-cache branch islands to standalone dynamic imports."""
import bisect
import json
import struct

from standalone_macho import Binding, align


class CacheBranches:
    def __init__(self, cache, *, private_libraries=()):
        self.cache = cache
        self.images = sorted((address, name) for name, address in cache.images.items())
        self.addresses = [address for address, _ in self.images]
        self.exports = {}
        self.resolved = {}
        self.private_libraries = set(private_libraries)
        self.private_exports = {}

    def destination(self, address, exports=()):
        """Stop at a known import before following its own tail call."""
        visited = set()
        while address not in exports and address not in visited:
            visited.add(address)
            word, = struct.unpack('<I', self.cache.read(address, 4))
            if word & 0x9f000000 == 0x90000000:
                add, branch = struct.unpack('<II', self.cache.read(address + 4, 8))
                reg = word & 31
                if (add & 0xffc003ff == 0x91000000 | reg << 5 | reg
                        and branch == 0xd61f0000 | reg << 5):
                    pages = (word >> 5 & 0x7ffff) << 2 | (word >> 29 & 3)
                    pages = (pages ^ 0x100000) - 0x100000
                    address = (address & ~0xfff) + (pages << 12) + (add >> 10 & 0xfff)
                    continue
            if word & 0xfc000000 != 0x14000000:
                break
            immediate = word & 0x3ffffff
            if immediate & 0x2000000:
                immediate -= 0x4000000
            address += immediate * 4
        return address

    def resolve(self, address):
        if address in self.resolved:
            return self.resolved[address]
        original = address
        address = self.destination(address)
        index = bisect.bisect_right(self.addresses, address) - 1
        _, library = self.images[index]
        if library not in self.exports:
            self.exports[library] = self.cache.image(library).exports()
        names = [name for name, target in self.exports[library].items() if target == address]
        if not names and library in self.private_libraries:
            # Cache tail merging can enter an unexported LLVM basic block.
            # Its bytes/preferred address survive extraction; the private
            # recipient must explicitly export this address before loading.
            name = f'_N51_CACHE_ENTRY_{address:x}'
            self.private_exports.setdefault(library, {})[name] = address
            names = [name]
        if not names:
            raise ValueError(f'Unresolved cache branch {original:#x} -> {address:#x}')
        self.resolved[original] = library, names
        return library, names

    def repair(self, image, data, additions=(), dependencies=(), aliases=None):
        aliases = aliases or {}
        symbol_command = next(p for c, p, _ in image.commands if c == 2)
        _, _, symbols, _, strings, _ = struct.unpack_from('<6I', data, symbol_command)
        dynamic = next(p for c, p, _ in image.commands if c == 11)
        indirect = struct.unpack_from('<20I', data, dynamic)[14]
        stubs = {}
        for section in image.sections:
            if section['flags'] & 255 != 8:
                continue
            for index in range(section['size'] // section['reserved2']):
                ordinal, = struct.unpack_from('<I', data, indirect + 4 * (section['reserved1'] + index))
                if ordinal & 0xc0000000:
                    continue
                offset, = struct.unpack_from('<I', data, symbols + 16 * ordinal)
                start = strings + offset
                name = bytes(data[start:data.index(0, start)]).decode()
                stubs[name] = section['address'] + index * section['reserved2']
        libraries = []
        for command, offset, _ in image.commands:
            if command in (0xc, 0x80000018, 0x8000001f, 0x80000023, 0x20):
                start = offset + struct.unpack_from('<I', data, offset + 8)[0]
                libraries.append(bytes(data[start:data.index(0, start)]).decode())
        extra_dependencies = list(dependencies)
        libraries += extra_dependencies
        text = next(s for s in image.segments if s['name'] == '__TEXT')
        free = max([text['vmaddr'] + text['vmsize']] +
                   [a['vmaddr'] + a['vmsize'] for a in additions])
        base = image.segments[0]['vmaddr']
        code_address = base + align(free - base)
        new_stubs, pointers, code, imports = {}, bytearray(), bytearray(), []
        sites = []
        for section in image.sections:
            if section['name'] != '__text':
                continue
            start = image.offset(section['address'])
            for offset in range(0, section['size'] - 3, 4):
                word, = struct.unpack_from('<I', data, start + offset)
                if word & 0x7c000000 != 0x14000000:
                    continue
                immediate = word & 0x3ffffff
                if immediate & 0x2000000:
                    immediate -= 0x4000000
                site = section['address'] + offset
                target = site + immediate * 4
                if any(s['vmaddr'] <= target < s['vmaddr'] + s['vmsize'] for s in image.segments):
                    continue
                library, names = self.resolve(target)
                name = next((name for name in names if name in stubs), names[0])
                if name in stubs:
                    destination = stubs[name]
                else:
                    library = aliases.get(library, library)
                    if library not in libraries:
                        libraries.append(library)
                        extra_dependencies.append(library)
                    key = library, name
                    if key not in new_stubs:
                        new_stubs[key] = code_address + 16 * len(new_stubs)
                    destination = new_stubs[key]
                displacement = destination - site
                if displacement & 3 or not -(1 << 27) <= displacement < (1 << 27):
                    raise ValueError(f'Import stub out of branch range at {site:#x}')
                struct.pack_into('<I', data, start + offset,
                                 (word & 0xfc000000) | ((displacement >> 2) & 0x3ffffff))
                sites.append({'site': hex(site), 'cache_target': hex(target), 'symbol': name})
        if new_stubs:
            pointer_address = base + align(code_address + 16 * len(new_stubs) - base)
            for (library, name), stub in new_stubs.items():
                pointer = pointer_address + len(pointers)
                pages = (pointer >> 12) - (stub >> 12)
                adrp = 0x90000010 | ((pages & 3) << 29) | (((pages >> 2) & 0x7ffff) << 5)
                load = 0xf9400210 | (((pointer & 0xfff) // 8) << 10)
                code += struct.pack('<4I', adrp, load, 0xd61f0200, 0xd503201f)
                pointers += bytes(8)
                imports.append(Binding(pointer, name, libraries.index(library) + 1, 0, 1, 0))
            code_section = struct.pack('<16s16sQQIIIIIIII', b'__cache_calls', b'__TEXT_EXEC',
                code_address, len(code), 0, 2, 0, 0, 0x80000400, 0, 0, 0)
            pointer_section = struct.pack('<16s16sQQIIIIIIII', b'__cache_imports', b'__DATA_DIRTY',
                pointer_address, len(pointers), 0, 3, 0, 0, 0, 0, 0, 0)
            additions = [*additions,
                dict(name='__TEXT_EXEC', vmaddr=code_address, vmsize=align(len(code)), prot=5,
                     blob=code, sections=[code_section]),
                dict(name='__DATA_DIRTY', vmaddr=pointer_address, vmsize=align(len(pointers)), prot=3,
                     blob=pointers, sections=[pointer_section])]
        return additions, imports, extra_dependencies, {'sites': sites, 'new_stubs': len(new_stubs)}


class ExtractedBranches(CacheBranches):
    """Resolve the retained plugins' branches from their extraction record."""

    def __init__(self, targets, *, source=None, private_libraries=(), private_entries=None):
        self.targets = targets
        self.source = source
        self.private_libraries = set(private_libraries)
        self.private_entries = private_entries or {}
        self.private_exports = {}

    @classmethod
    def from_file(cls, path, *, private_libraries=()):
        record = json.loads(path.read_text())
        return cls(record['branch_targets'], source=record['source'], private_libraries=private_libraries,
                   private_entries=record.get('private_exports'))

    def resolve(self, address):
        library, names = self.targets[hex(address)]
        entries = self.private_entries.get(library, {})
        for name in names:
            if name in entries:
                target = int(entries[name], 0)
                if library not in self.private_libraries:
                    raise ValueError(f'Unresolved cache branch {address:#x} -> {target:#x}')
                self.private_exports.setdefault(library, {})[name] = target
        return library, names
