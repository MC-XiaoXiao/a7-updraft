"""Read the selected iPad kernelcache from a stock restore IPSW."""
import plistlib
import struct
from contextlib import contextmanager
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from project import ROOT
from project.build.releases import ios_profile, validate_ipsw_manifest


def decompress_kernelcache(image: bytes) -> bytearray:
    import zlib

    # Both supported J96 restore images wrap Apple's 0x180-byte complzss
    # header in an IM4P. Only the compressed stream belongs to the decoder.
    header = image.index(b'complzss', 0, 128)
    checksum, size, compressed = struct.unpack_from('>III', image, header + 8)
    start = header + 0x180
    stream = memoryview(image)[start:start + compressed]
    window = bytearray(b' ' * 4096)
    write = 4096 - 18
    output = bytearray()
    offset = flags = 0
    while offset < len(stream):
        flags >>= 1
        if not flags & 0x100:
            flags = stream[offset] | 0xff00
            offset += 1
        if flags & 1:
            value = stream[offset]
            offset += 1
            output.append(value)
            window[write] = value
            write = (write + 1) & 4095
        else:
            low, high = stream[offset:offset + 2]
            offset += 2
            read = low | ((high & 0xf0) << 4)
            for index in range((high & 0x0f) + 3):
                value = window[(read + index) & 4095]
                output.append(value)
                window[write] = value
                write = (write + 1) & 4095
    if len(output) != size or zlib.adler32(output) != checksum:
        raise ValueError('IPSW kernelcache failed its complzss size or checksum check')
    return output


@contextmanager
def mother_component(release, component):
    """Open a component from the selected build and board with its cache directory."""
    ipsw = Path(release['ipsw'])
    if not ipsw.is_file():
        raise ValueError(f'Missing {ipsw}. Supply the iPad restore IPSW or set A7_IPSW to its path.')
    with ZipFile(ipsw) as archive:
        manifest = plistlib.loads(archive.read('BuildManifest.plist'))
        validate_ipsw_manifest(manifest, release, ipsw.name)
        board = release['mother_board']
        identity = next((item for item in manifest['BuildIdentities']
                         if item['Info']['DeviceClass'] == board), None)
        if identity is None:
            raise ValueError(f'{ipsw.name} has no build identity for {board}')
        member = archive.getinfo(identity['Manifest'][component]['Info']['Path'])
        build_id = manifest.get('ProductBuildVersion') or release['build'] or release['version']
        directory = ROOT / 'build/firmware' / build_id / f'{board}-{member.CRC:08x}'
        yield archive, member, directory


def mother_kernelcache(ios=None) -> Path:
    with mother_component(ios_profile(ios), 'KernelCache') as (archive, member, directory):
        kernelcache = directory / 'kernelcache'
        if not kernelcache.is_file():
            data = decompress_kernelcache(archive.read(member))
            directory.mkdir(parents=True, exist_ok=True)
            with TemporaryDirectory(dir=directory) as temporary:
                pending = Path(temporary) / 'kernelcache'
                pending.write_bytes(data)
                pending.replace(kernelcache)
    return kernelcache
