"""Read the selected kernelcache from a stock restore IPSW."""
import plistlib
import struct
from contextlib import contextmanager
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from project import ROOT
from project.build.releases import ios_profile, resolve_source, validate_ipsw_manifest


def decompress_kernelcache(image: bytes) -> bytearray:
    from project.stock_patch.macho import unpack
    return bytearray(unpack(image))


@contextmanager
def source_component(release, source, component):
    """Open a component from the selected build and board with its cache directory."""
    ipsw = source['ipsw']
    if not source['present']:
        raise ValueError(f'Missing {ipsw}. Supply the restore IPSW or set A7_IPSW to its path.')
    with ZipFile(ipsw) as archive:
        manifest = plistlib.loads(archive.read('BuildManifest.plist'))
        validate_ipsw_manifest(manifest, release, ipsw.name)
        board = source['board']
        identity = next((item for item in manifest['BuildIdentities']
                         if item['Info']['DeviceClass'] == board), None)
        if identity is None:
            raise ValueError(f'{ipsw.name} has no build identity for {board}')
        member = archive.getinfo(identity['Manifest'][component]['Info']['Path'])
        build_id = manifest.get('ProductBuildVersion') or release['build'] or release['version']
        directory = ROOT / 'build/firmware' / build_id / f'{board}-{member.CRC:08x}'
        yield archive, member, directory


def mother_kernelcache(ios=None, board=None) -> Path:
    release = ios_profile(ios)
    source = resolve_source(release, 'kernel', board=board)
    if not source['present']:
        from project.build.prebuilt import remote_kernelcache
        return remote_kernelcache(release, source)
    return local_kernelcache(release, source)


def local_kernelcache(release, source):
    with source_component(release, source, 'KernelCache') as (archive, member, directory):
        kernelcache = directory / 'kernelcache'
        if not kernelcache.is_file():
            data = decompress_kernelcache(archive.read(member))
            directory.mkdir(parents=True, exist_ok=True)
            with TemporaryDirectory(dir=directory) as temporary:
                pending = Path(temporary) / 'kernelcache'
                pending.write_bytes(data)
                pending.replace(kernelcache)
    return kernelcache
