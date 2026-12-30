"""Convert CoreUI ASTC renditions in the selected system OS to A7 BGRA bitmaps."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess
import sys
import sysconfig
from tempfile import TemporaryDirectory

from project import ROOT
from project.build import rootfs
from project.build.ipsw import source_component

# The bootstrap environment contains just the two host bitmap codecs.
sys.path.append(sysconfig.get_path('purelib', vars={'base': str(ROOT / 'tools/venv/coreui')}))


def blocks(data):
    """BOMStore's big-endian block IDs also index the keys and values of its trees."""
    index, = struct.unpack_from('>I', data, 16)
    count, = struct.unpack_from('>I', data, index)
    for i in range(count):
        offset, length = struct.unpack_from('>II', data, index + 4 + i * 8)
        if offset not in (0, 0xffffffff):  # unused and deleted BOM entries
            yield i, data[offset:offset + length]


def _bitmap(csi, pos):
    import lzfse
    from texture2ddecoder import decode_astc

    # Encoding 7 wraps an ASTC file, including its 16-byte header, in LZFSE.
    flags, _, length, version, compressed, size = struct.unpack_from('<6I', csi, pos + 4)
    assert version == 1 and compressed + 12 == length == len(csi) - pos - 16
    astc = lzfse.decompress(csi[pos + 28:])
    width, height = struct.unpack_from('<II', csi, 12)
    assert len(astc) == size and astc[:4] == b'\x13\xab\xa1\x5c'
    bx, by, bz = astc[4:7]
    assert bz == 1 and tuple(int.from_bytes(astc[i:i+3], 'little') for i in (7, 10, 13)) == (width, height, 1)
    assert size == 16 + ((width + bx - 1) // bx) * ((height + by - 1) // by) * 16

    # The source already contains premultiplied components. decode_astc returns
    # BGRA bytes, the in-memory order of little-endian CoreUI ARGB. Keep its gamut.
    pixels = decode_astc(astc[16:], width, height, bx, by)
    stride = (width * 4 + 63) & -64
    rows = bytearray(stride * height)
    for y in range(height):
        rows[y * stride:y * stride + width * 4] = pixels[y * width * 4:(y + 1) * width * 4]
    packed = lzfse.compress(bytes(rows))
    header = bytearray(csi[:pos])
    header[24:28] = b'BGRA'
    # Rendition length includes CELM, whose own byte count excludes its header.
    struct.pack_into('<I', header, 180, 16 + len(packed))
    field = 184
    while field < pos:
        tag, length = struct.unpack_from('<II', header, field)
        if tag == 1007:  # bytes per row
            struct.pack_into('<I', header, field + 8, stride)
            break
        field += 8 + length
    assert field < pos
    return header + struct.pack('<4sIII', b'MLEC', flags & ~1, 4, len(packed)) + packed


def transcode(data):
    """Keep the block numbers, all trees and non-ASTC payloads byte-for-byte intact."""
    if not data.startswith(b'BOMStore'):
        return data, 0
    replacements = {}
    for i, block in blocks(data):
        if block[:4] != b'ISTC':
            continue
        pos = 184 + struct.unpack_from('<I', block, 168)[0]
        if block[pos:pos + 4] == b'MLEC' and struct.unpack_from('<I', block, pos + 8)[0] == 7:
            replacements[i] = _bitmap(block, pos)
    if not replacements:
        return data, 0

    index, length, names, size = struct.unpack_from('>4I', data, 16)
    table = bytearray(data[index:index + length])
    output = bytearray(data[:512])

    def append(payload):
        output.extend(bytes(-len(output) % 16))
        offset = len(output)
        output.extend(payload)
        return offset

    for i, block in blocks(data):
        payload = replacements.get(i, block)
        struct.pack_into('>II', table, 4 + i * 8, append(payload), len(payload))
    names = append(data[names:names + size])
    index = append(table)
    struct.pack_into('>4I', output, 16, index, length, names, size)
    return bytes(output), len(replacements)


def _catalogs(system, component='OS'):
    source = rootfs.source_command(system) if component == 'OS' else rootfs.source_command(system, component)
    command = [*source, '-stream-mode', 'inventory']
    with subprocess.Popen(command, stdout=subprocess.PIPE) as process:
        paths = [item['path'] for item in map(json.loads, process.stdout)
                 if item['path'].lower().endswith('.car')]
        if process.wait():
            raise subprocess.CalledProcessError(process.returncode, command)
    return paths


def prepare(release, system):
    """Cache both converted catalogs and negative scans by system board and OS member CRC."""
    with source_component(release, system, 'OS') as (_, _, directory):
        cache = directory / 'coreui'
    digest = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    result = cache / digest
    if result.is_dir():
        return result / 'root'
    cache.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=cache) as tmp:
        pending = Path(tmp) / 'catalogs'
        root = pending / 'root'
        root.mkdir(parents=True)
        paths = _catalogs(system)
        converted = {}
        with rootfs.stream(system['ipsw'], system['board'], paths) as archive:
            for entry in archive:
                if entry.islnk() and entry.linkname in converted:
                    payload = (root / entry.linkname).read_bytes()
                    count = converted[entry.linkname]['renditions']
                elif entry.isfile():
                    payload, count = transcode(archive.extractfile(entry).read())
                else:
                    continue
                if count:
                    dest = root / entry.name
                    dest.parent.mkdir(parents=True, exist_ok=True)
                    dest.write_bytes(payload)
                    converted[entry.name] = dict(renditions=count, sha256=hashlib.sha256(payload).hexdigest())
        (pending / 'index.json').write_text(json.dumps(dict(scanned=len(paths), files=converted), indent=2) + '\n')
        pending.replace(result)
    return result / 'root'
