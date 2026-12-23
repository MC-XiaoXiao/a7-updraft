"""Keep donor LLVM weak templates out of the system LLVM coalescing namespace.

Only link metadata changes. Code, preferred addresses, rebases and the compiler
C entry points stay fixed. Both donor libraries must use the same rename set.
"""
from pathlib import Path
import hashlib
import struct

from kernel_abi import MachO
from standalone_macho import align, bindings, encode_bindings, leb, read_leb
from project.build.debug_shell import sign_cache

PREFIX = '__N51_PRIVATE_'


def export_table(image):
    command = next(p for c, p, _ in image.commands if c == 0x80000022)
    offset, size = struct.unpack_from('<II', image.data, command + 40)
    blob = image.data[offset:offset + size]
    result = {}

    def visit(node, prefix, parents):
        if node in parents or not 0 <= node < len(blob):
            raise ValueError('Invalid export trie node')
        length, position = read_leb(blob, node)
        end = position + length
        if end >= len(blob):
            raise ValueError('Truncated export terminal')
        if length:
            result[prefix] = bytes(blob[position:end])
        children = blob[end]
        position = end + 1
        for _ in range(children):
            stop = blob.index(0, position)
            edge = blob[position:stop].decode()
            child, position = read_leb(blob, stop + 1)
            visit(child, prefix + edge, parents | {node})

    if blob:
        visit(0, '', set())
    return result


def encode_exports(exports):
    nodes = []

    def build(items):
        index = len(nodes)
        node = {'terminal': items.get('', b''), 'children': []}
        nodes.append(node)
        buckets = {}
        for name, terminal in items.items():
            if name:
                buckets.setdefault(name[0], {})[name] = terminal
        for first, bucket in sorted(buckets.items()):
            names = sorted(bucket)
            left, right = names[0], names[-1]
            length = 0
            while length < min(len(left), len(right)) and left[length] == right[length]:
                length += 1
            edge = left[:length]
            child = build({name[length:]: value for name, value in bucket.items()})
            node['children'].append((edge, child))
        if len(node['children']) > 255:
            raise ValueError('Export trie fanout exceeds one byte')
        return index

    build(exports)
    offsets = [0] * len(nodes)
    for _ in range(32):
        chunks = []
        new_offsets = []
        position = 0
        for node in nodes:
            terminal = node['terminal']
            chunk = bytearray(leb(len(terminal))) + terminal
            chunk.append(len(node['children']))
            for edge, child in node['children']:
                chunk += edge.encode() + b'\0' + leb(offsets[child])
            new_offsets.append(position)
            position += len(chunk)
            chunks.append(chunk)
        if offsets == new_offsets:
            return b''.join(chunks)
        offsets = new_offsets
    raise ValueError('Export trie offsets failed to converge')


def llvm_weak_names(images):
    names = set()
    for image in images:
        command = next(p for c, p, _ in image.commands if c == 0x80000022)
        fields = struct.unpack_from('<10I', image.data, command + 8)
        _, definitions = bindings(image.data[fields[4]:fields[4] + fields[5]],
                                   image.segments, weak=True)
        names.update(name for name in definitions if '4llvm' in name)
        for name, terminal in export_table(image).items():
            flags, _ = read_leb(terminal, 0)
            if flags & 4 and '4llvm' in name:
                names.add(name)
    if not names:
        raise ValueError('No LLVM weak definitions found')
    if any(name.startswith(PREFIX) for name in names):
        raise ValueError('LLVM symbols are already namespaced')
    return names


def isolate_image(path: Path, names: set[str], *, extra_exports=None) -> dict:
    image = MachO(path)
    data = bytearray(image.data)
    dyld = next(p for c, p, _ in image.commands if c == 0x80000022)
    fields = list(struct.unpack_from('<10I', data, dyld + 8))
    signature_command = next(p for c, p, _ in image.commands if c == 0x1d)
    signature_offset, signature_length = struct.unpack_from('<II', data, signature_command + 8)
    signature = bytes(data[signature_offset:signature_offset + signature_length])
    data = data[:signature_offset]
    exports = export_table(image)
    for name, address in (extra_exports or {}).items():
        if name in exports or not image.executable(address):
            raise ValueError('Invalid private cache entry export')
        exports[name] = leb(0) + leb(address - image.segments[0]['vmaddr'])
    if any(PREFIX + name in exports for name in names):
        raise ValueError('Private LLVM symbol collides with an existing export')

    def renamed(name):
        return PREFIX + name if name in names else name

    def append(blob):
        offset = align(len(data), 8)
        data.extend(bytes(offset - len(data)))
        data.extend(blob)
        return offset, len(blob)

    counts = {}
    for label, index in (('normal', 2), ('weak', 4), ('lazy', 6)):
        start, length = fields[index:index + 2]
        entries, definitions = bindings(image.data[start:start + length], image.segments,
                                         weak=label == 'weak', lazy=label == 'lazy')
        counts[label] = sum(entry.symbol in names for entry in entries)
        for entry in entries:
            entry.symbol = renamed(entry.symbol)
        definitions = {renamed(name): flags for name, flags in definitions.items()}
        if label == 'lazy' and entries:
            raise ValueError('Expected normalized eager imports before isolation')
        blob = encode_bindings(entries, image.segments,
            definitions if label == 'weak' else None) if entries or definitions else b''
        fields[index:index + 2] = append(blob) if blob else (0, 0)
    changed_exports = {renamed(name): terminal for name, terminal in exports.items()}
    if len(changed_exports) != len(exports):
        raise ValueError('LLVM export rename is not injective')
    fields[8:10] = append(encode_exports(changed_exports))
    struct.pack_into('<10I', data, dyld + 8, *fields)
    for command, position, _ in image.commands:
        if command == 0x80000033:
            struct.pack_into('<II', data, position + 8, *fields[8:10])

    symbols_command = next(p for c, p, _ in image.commands if c == 2)
    symbol_offset, symbol_count, string_offset, string_size = struct.unpack_from(
        '<4I', image.data, symbols_command + 8)
    symbols = bytearray(image.data[symbol_offset:symbol_offset + symbol_count * 16])
    strings = bytearray(b'\0')
    indices = {'': 0}
    changed_symbols = 0
    for index in range(symbol_count):
        old = struct.unpack_from('<I', symbols, index * 16)[0]
        if old >= string_size:
            raise ValueError('Invalid nlist string offset')
        start = string_offset + old
        name = image.data[start:image.data.index(0, start)].decode()
        changed_symbols += name in names
        name = renamed(name)
        if name not in indices:
            indices[name] = len(strings)
            strings.extend(name.encode() + b'\0')
        struct.pack_into('<I', symbols, index * 16, indices[name])
    new_symbols, _ = append(symbols)
    new_strings, new_string_size = append(strings)
    struct.pack_into('<4I', data, symbols_command + 8,
                     new_symbols, symbol_count, new_strings, new_string_size)

    new_signature_offset = align(len(data), 16)
    data.extend(bytes(new_signature_offset - len(data)))
    new_signature_size = len(sign_cache(data, signature))
    struct.pack_into('<II', data, signature_command + 8,
                     new_signature_offset, new_signature_size)
    for command, position, _ in image.commands:
        if command == 0x19 and data[position + 8:position + 24].rstrip(b'\0') == b'__LINKEDIT':
            file_offset = struct.unpack_from('<Q', data, position + 40)[0]
            size = new_signature_offset + new_signature_size - file_offset
            struct.pack_into('<Q', data, position + 32, align(size))
            struct.pack_into('<Q', data, position + 48, size)
    data.extend(sign_cache(data, signature))
    path.write_bytes(data)
    updated = MachO(path)
    if export_table(updated) != changed_exports:
        raise ValueError('Renamed export trie failed round-trip validation')
    text_hashes = {}
    for section in image.sections:
        if section['flags'] & 0x80000400:
            original = image.read(section['address'], section['size'])
            if original != updated.read(section['address'], section['size']):
                raise ValueError('LLVM isolation modified machine code')
            text_hashes[hex(section['address'])] = hashlib.sha256(original).hexdigest()
    return dict(exports_renamed=sum(name in names for name in exports),
                extra_cache_exports={name: hex(address) for name, address in (extra_exports or {}).items()},
                references_renamed=counts, symbols_renamed=changed_symbols,
                unchanged_code_sha256=text_hashes)


def isolate_private_llvm(paths: list[Path], *, extra_exports=None) -> dict:
    names = llvm_weak_names([MachO(path) for path in paths])
    return {'prefix': PREFIX, 'symbols': sorted(names),
            'images': {str(path): isolate_image(path, names,
                extra_exports=(extra_exports or {}).get(str(path), {})) for path in paths}}
