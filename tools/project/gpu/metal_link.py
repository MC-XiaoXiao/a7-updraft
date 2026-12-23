"""Supply link stubs whose symbols match the target dyld cache."""
from functools import cache
import json
from pathlib import Path

from dyld_abi import Cache


FRAMEWORKS = (
    'System/Library/Frameworks/Metal.framework/Metal',
    'System/Library/Frameworks/Foundation.framework/Foundation',
    'System/Library/Frameworks/CoreFoundation.framework/CoreFoundation',
    'System/Library/Frameworks/IOSurface.framework/IOSurface',
    'System/Library/Frameworks/IOKit.framework/IOKit',
    'System/Library/PrivateFrameworks/IOAccelerator.framework/IOAccelerator',
)
LIBRARIES = (
    ('libSystem', '/usr/lib/libSystem.B.dylib'),
    ('libobjc', '/usr/lib/libobjc.A.dylib'),
    ('libLLVM', '/usr/lib/libLLVM.dylib'),
    ('libGPUCompiler', '/System/Library/PrivateFrameworks/GPUCompiler.framework/Libraries/libGPUCompiler.dylib'),
)


def uses_flat_stubs(sdk: Path) -> bool:
    metal = sdk / (FRAMEWORKS[0] + '.tbd')
    return any(line.startswith('flags:') and 'flat_namespace' in line
               for line in metal.read_text().splitlines())


def native_link_stubs(cache_path: Path, output: Path) -> tuple[list[str], list[Path]]:
    target = Cache(cache_path, rebase=False)

    @cache
    def exports(path):
        image = target.image(path)
        names = set(image.exports())
        for dependency in image.libraries:
            if dependency['kind'] == '0x8000001f':
                names.update(exports(dependency['path']))
        return names

    def version(value):
        return f'{value >> 16}.{(value >> 8) & 255}.{value & 255}'

    def framework_install_name(path):
        return next(name for name in ('/' + path, '/' + path.replace('.framework/', '.framework/Versions/A/'))
                    if name in target.images)

    frameworks = [(path, framework_install_name(path)) for path in FRAMEWORKS]
    libraries = [('usr/lib/' + name, path) for name, path in LIBRARIES]
    stubs = []
    for filename, install_name in frameworks + libraries:
        image = target.image(install_name)
        current = version(image.versions['current_version'])
        compatibility = version(image.versions['compatibility_version'])
        file = output / (filename + '.tbd')
        file.parent.mkdir(parents=True, exist_ok=True)
        symbols = ',\n                '.join(json.dumps(name) for name in sorted(exports(install_name)))
        file.write_text(
            '--- !tapi-tbd-v3\n'
            'archs: [ arm64 ]\n'
            'platform: ios\n'
            f'install-name: {json.dumps(install_name)}\n'
            f'current-version: {current}\n'
            f'compatibility-version: {compatibility}\n'
            'exports:\n'
            '  - archs: [ arm64 ]\n'
            f'    symbols: [ {symbols} ]\n'
            '...\n'
        )
        stubs.append(file)
    # Only ld64 searches these frameworks. Clang keeps the SDK's headers.
    flags = []
    for framework_dir in ('System/Library/Frameworks', 'System/Library/PrivateFrameworks'):
        flags.extend(('-Xlinker', '-F' + str(output / framework_dir)))
    flags.append('-L' + str(output / 'usr/lib'))
    return flags, stubs
