"""Read the GPU's target-side files from the selected mother IPSW."""
from pathlib import Path
import struct
import subprocess
from tempfile import TemporaryDirectory

from project.build.ipsw import mother_component
from project.build.rootfs import reader

CACHE = Path('System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64')


def target_root(release, *, userspace=False):
    with mother_component(release, 'OS') as (_, dmg, directory):
        root = directory / 'gpu-root'
    def extract(paths):
        missing = [path for path in paths if not (root / path).exists()]
        if missing:
            root.mkdir(parents=True, exist_ok=True)
            with TemporaryDirectory(dir=root) as temporary:
                subprocess.run([reader(), '-ipsw', release['ipsw'], '-dmg', dmg.filename,
                                '-out', temporary, *missing], check=True)
                for path in missing:
                    destination = root / path
                    destination.parent.mkdir(parents=True, exist_ok=True)
                    if not destination.exists():
                        (Path(temporary) / path).replace(destination)

    extract([CACHE])
    if release.get('major') == 15 or release['version'].startswith('15.'):
        with (root / CACHE).open('rb') as stream:
            stream.seek(0x18c)  # dyld_cache_header.subCacheArrayCount
            count, = struct.unpack('<I', stream.read(4))
        extract([CACHE.with_name(CACHE.name + f'.{index}') for index in range(1, count + 1)])
    if userspace:
        from package_gl import compiler_connection, native_gl_driver, PLUGIN
        extract([Path('System/Library/CoreServices/SystemVersion.plist'), PLUGIN,
                 Path('System/Library/Frameworks/Metal.framework/XPCServices/MTLCompilerService.xpc')])
        connection = compiler_connection(native_gl_driver(root))
        extract([Path(connection).relative_to('/').parent / 'XPCServices'])
    return root
