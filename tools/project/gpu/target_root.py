"""Extract target system files and the matching native GL reference."""
from pathlib import Path
import struct
import subprocess
from tempfile import TemporaryDirectory

from project.build import rootfs
from project.build.context import board_profile
from project.build.ipsw import source_component
from project.build.releases import ios_profile, resolve_source

CACHE = Path('System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64')
VERSION = Path('System/Library/CoreServices/SystemVersion.plist')
METAL_SERVICE = Path('System/Library/Frameworks/Metal.framework/XPCServices/MTLCompilerService.xpc')


def output_directory(products, board, ios):
    system = resolve_source(ios_profile(ios), 'system', board=board)
    return products / 'userspace' / system['board']


def _extract(root, source, paths, component='OS'):
    missing = [path for path in paths if not (root / path).exists()]
    if not missing:
        return
    root.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=root) as temporary:
        subprocess.run([*rootfs.source_command(source, component=component), '-out', temporary, *missing], check=True)
        for path in missing:
            destination = root / path
            destination.parent.mkdir(parents=True, exist_ok=True)
            if not destination.exists():
                (Path(temporary) / path).replace(destination)


def target_root(release, *, profile=None, userspace=False):
    profile = profile or board_profile(ios=release['version'])
    system = resolve_source(release, 'system', profile=profile)
    with source_component(release, system, 'OS') as (_, _, directory):
        root = directory / 'gpu-root'
    component = 'Cryptex1,SystemOS' if release['major'] >= 16 else 'OS'
    _extract(root, system, [CACHE], component=component)
    if release['major'] == 15:
        with (root / CACHE).open('rb') as stream:
            stream.seek(0x18c)  # dyld_cache_header.subCacheArrayCount
            count, = struct.unpack('<I', stream.read(4))
        _extract(root, system, [CACHE.with_name(CACHE.name + f'.{i}') for i in range(1, count + 1)])
    elif release['major'] >= 16:
        with (root / CACHE).open('rb') as stream:
            stream.seek(0x188)
            offset, count, symbols_uuid = struct.unpack('<II16s', stream.read(24))
            stream.seek(offset)
            # dyld_subcache_entry carries the full suffix, including .dylddata and .dyldlinkedit.
            suffixes = [suffix.rstrip(b'\0').decode() for suffix, in
                        struct.iter_unpack('<24x32s', stream.read(56 * count))]
        if any(symbols_uuid):
            suffixes.append('.symbols')
        _extract(root, system, [CACHE.with_name(CACHE.name + suffix) for suffix in suffixes], component=component)
    if userspace:
        from project.gpu.package_gl import PLUGIN, compiler_connection, native_gl_driver
        from project.gpu.dyld_abi import Cache

        reference = resolve_source(release, 'gpu_reference', profile=profile)
        _extract(root, system, [VERSION, METAL_SERVICE])
        if release['major'] >= 16:
            # The GL renderer is in the system cache and uses Metal's XPC service.
            return root
        if not (root / PLUGIN).exists():
            listing = subprocess.check_output([*rootfs.source_command(system), '-list', PLUGIN.parent], text=True)
            if f'{PLUGIN} true' in listing.splitlines():
                _extract(root, system, [PLUGIN])
            else:
                _extract(root / reference['board'], reference, [PLUGIN])
        driver_root = root if (root / PLUGIN).exists() else root / reference['board']
        connection = compiler_connection(native_gl_driver(driver_root))
        framework = Path(connection).relative_to('/').parent
        if connection in Cache(root / CACHE, rebase=False).images:
            _extract(root, system, [framework / 'XPCServices'])
        else:
            _extract(root / reference['board'], reference, [framework / 'Info.plist',
                     framework / 'update_mapping.ds', framework / 'XPCServices'])
    return root
