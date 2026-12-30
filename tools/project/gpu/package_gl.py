#!/usr/bin/env python3
"""Keep the A7 GL plugin and its GPUSupport renderer records on the same ABI."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import shutil
import struct
import sys
import tarfile

ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / 'tools'), str(Path(__file__).resolve().parent)]
from kernel_abi import MachO
from gl_native import imported_stub, instruction_site, rules as gl_native_rules
from package_compiler import COMPILER_RESOURCES, compiler_branches, rewrite_dependencies
from package_user import sign_image, sign_plugin, unpack_trust_container
from resource_abi import (DONOR_RESOURCE_SIZE, adapt_resource_create_calls,
                          native_resource_descriptor_size, resource_create_adapter)
from standalone_abi import StandaloneImage
from standalone_macho import align, bindings, standalone
from project.build.ios13 import trust_container
from project.build.ramdisk import overlay_trustcache
from project.build.binary_patch import sign as rehash_image

SUPPORT = '/System/Library/PrivateFrameworks/GPUSupport.framework/libGPUSupportMercury.dylib'
PRIVATE = '@loader_path/A7GPUSupportMercury.dylib'
PLUGIN = Path('System/Library/Extensions/AGXGLDriver.bundle')
COMPILER_SERVICE = Path('System/Library/PrivateFrameworks/AGXCompilerConnection.framework/'
    'XPCServices/AGXCompilerService.xpc/AGXCompilerService')
A7_CORE = '/System/Library/PrivateFrameworks/AGXCompilerCore.framework/A7Core'
LC_DYLD_CHAINED_FIXUPS = 0x80000034


def gl_compiler_service(source: Path, target: Path) -> dict:
    """Retain native XPC transport and entitlements while loading the A7 backend."""
    image = StandaloneImage(source)
    if struct.unpack_from('<I', image.data, 12)[0] != 2:
        raise ValueError('Expected the native AGXCompilerService executable')
    core, = (lib['path'] for lib in image.libraries
             if Path(lib['path']).name.partition('-')[0] == 'AGXCompilerCore')
    old, new = core.encode() + b'\0', A7_CORE.encode() + b'\0'
    if len(new) > len(old) or image.data.count(old) != 2:
        raise ValueError('Expected both native compiler load-command and dlopen paths')
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_bytes(image.data.replace(old, new.ljust(len(old), b'\0')))
    hashes = rehash_image(target)
    target.chmod(0o755)
    return dict(source_sha256=hashlib.sha256(image.data).hexdigest(),
        old_backend=core, backend=A7_CORE, redirected_paths=2,
        native_entitlements_preserved=True, code_directories=hashes)


class GLBranches:
    def __init__(self, branches, descriptor_size):
        self.branches = branches
        self.descriptor_size = descriptor_size

    def repair(self, image, data, additions=(), dependencies=(), aliases=None):
        driver = '_gldCreatePipelineProgram' in image.symbols()
        recipe = gl_native_rules()
        # Pipeline x2 stays unchanged: GLEngine12 1a24502d8 /13 19af238b8
        # pass state+392/+424; A7 1a1463af8 / A8 7cdc store it in wrapper[0].
        # Header +0x38 remains the reflection pointer in both versions.
        if not driver:
            capture = recipe['metadata_capture']
            site = instruction_site(image, capture['fingerprint'], capture['symbol']) + 4 * capture['instruction']
            data[image.offset(site):image.offset(site) + 4] = bytes.fromhex(capture['after'])
        flag_sites = []
        if driver:
            # Ordinary metadata is not a uniform prefix insertion. GLEngine12
            # 1a24e598c /13 19af9c950 write flags at metadata+0 in both versions.
            # Keep the GPUSupport +16 view for uniform fields (+8 -> +0x18),
            # but recover native +0 for the four program-selection flag reads.
            # Native A8 counterparts: 8284,82a4,85e0,8600, all load at +0.
            for rule in recipe['metadata_flags']:
                site = instruction_site(image, rule['fingerprint']) + 4 * rule['instruction']
                original, replacement = rule['before'], rule['after']
                data[image.offset(site):image.offset(site) + 4] = bytes.fromhex(replacement)
                flag_sites.append(dict(site=hex(site), original=original,
                    replacement=replacement, metadata_view_offset=-16))
        additions, imports, dependencies, record = self.branches.repair(
            image, data, additions, dependencies, aliases)
        if not driver:
            record['program_metadata'] = dict(site=hex(site), uniform_view_offset=16,
                original='f50302aa', replacement='55400091')
        if driver:
            record['program_metadata_flags'] = flag_sites
            native = imported_stub(image, '_IOAccelResourceCreate')
        else:
            # GPUSupport has shared-cache branch islands. The superclass has
            # just repaired them to an eager native IOAccelerator import.
            calls = [int(s['site'], 16) for s in record['sites']
                     if s['symbol'] == '_IOAccelResourceCreate']
            targets = set()
            for site in calls:
                word, = struct.unpack_from('<I', data, image.offset(site))
                immediate = word & 0x3ffffff
                if immediate & 0x2000000:
                    immediate -= 0x4000000
                targets.add(site + immediate * 4)
            if len(targets) != 1:
                raise ValueError('GPUSupport resource calls do not share one repaired import')
            native = targets.pop()
        additions, record['resource_descriptor'] = adapt_resource_create_calls(
            image, data, additions, native, self.descriptor_size)
        return additions, imports, dependencies, record


def imported_bindings(path: Path) -> list[tuple[str, str]]:
    image = StandaloneImage(path)
    command = next((p for c, p, _ in image.commands if c == 0x80000022), None)
    if command is not None:
        fields = struct.unpack_from('<10I', image.data, command + 8)
        result = []
        for index in (2, 4, 6):
            entries, _ = bindings(image.data[fields[index]:fields[index] + fields[index + 1]],
                                  image.segments, weak=index == 4, lazy=index == 6)
            for entry in entries:
                if entry.ordinal > 0:
                    result.append((entry.symbol, image.libraries[entry.ordinal - 1]['path']))
        return result

    # iOS 15 switched extracted GPU bundles to chained fixups.  The import
    # table carries the same library ordinals and symbol names as the classic
    # bind streams above; only the pointer chains need a different loader.
    command = next(p for c, p, _ in image.commands if c == LC_DYLD_CHAINED_FIXUPS)
    offset, size = struct.unpack_from('<II', image.data, command + 8)
    version, _, imports, symbols, count, kind, _ = struct.unpack_from(
        '<7I', image.data, offset)
    if version != 0 or kind not in (1, 2, 3):
        raise ValueError(f'Unsupported chained import table version/format: {version}/{kind}')
    result = []
    for index in range(count):
        if kind in (1, 2):
            stride = 4 if kind == 1 else 8
            entry, = struct.unpack_from('<I', image.data, offset + imports + index * stride)
            ordinal = entry & 0xff
            if ordinal > 0xf0:
                ordinal -= 0x100
            name_offset = entry >> 9
        else:
            entry, = struct.unpack_from('<Q', image.data, offset + imports + index * 16)
            ordinal = entry & 0xffff
            if ordinal > 0xfff0:
                ordinal -= 0x10000
            name_offset = entry >> 32
        if ordinal > 0:
            name = image.data[offset + symbols + name_offset:]
            name = name[:name.index(0)].decode()
            result.append((name, image.libraries[ordinal - 1]['path']))
    return result


def compiler_connection(path: Path) -> str:
    provider, = {library for symbol, library in imported_bindings(path)
                 if symbol == '__Z24CompilerConnectionCreatej'}
    return provider


def native_gl_driver(target_root: Path) -> Path:
    bundle = target_root / PLUGIN
    info = plistlib.loads((bundle / 'Info.plist').read_bytes())
    return bundle / info['CFBundleExecutable']


def native_gl_service(target_root: Path, connection: str) -> Path:
    services = Path(connection).parent.relative_to('/') / 'XPCServices'
    service, = (target_root / services).glob('*.xpc')
    info = plistlib.loads((service / 'Info.plist').read_bytes())
    return (service / info['CFBundleExecutable']).relative_to(target_root)


def rewrite_compiler_connection(image: MachO, data: bytearray, old: str, new: str) -> None:
    if old == new:
        return
    for kind, position, size in image.commands:
        if kind != 0xc:
            continue
        name_offset, = struct.unpack_from('<I', data, position + 8)
        name_start = position + name_offset
        if data[name_start:data.index(0, name_start)].decode() != old:
            continue
        # Retain the library ordinal and move only the following load commands
        # into the Mach-O header padding. Code and segment offsets stay fixed.
        replacement = new.encode() + b'\0'
        new_size = max(size, align(name_offset + len(replacement), 8))
        command_bytes, = struct.unpack_from('<I', data, 20)
        old_end = 32 + command_bytes
        new_end = old_end + new_size - size
        if new_end > min(s['offset'] for s in image.sections if s['offset']):
            raise ValueError('Compiler connection name exceeds Mach-O header padding')
        data[name_start:new_end] = (replacement.ljust(new_size - name_offset, b'\0')
                                    + data[position + size:old_end])
        struct.pack_into('<I', data, position + 4, new_size)
        struct.pack_into('<I', data, 20, new_end - 32)
        return
    raise ValueError('Missing donor AGX compiler connection load command')


def build_gl_components(driver: Path, support: Path, output: Path, *,
                        cache_path: Path | None = None, baseline: Path | None = None,
                        compiler_service: Path | None = None,
                        target_root: Path | None = None, reference_root: Path | None = None) -> dict:
    """Stage the A7 GL driver, its support library and the target's XPC service."""
    output.mkdir(parents=True, exist_ok=True)
    branches = compiler_branches(cache_path)
    if baseline is not None:
        check = output / 'AGXGLDriver.baseline'
        sign_plugin(driver, check, 'com.apple.AGXGLDriver', cache_branches=branches)
        if check.read_bytes() != baseline.read_bytes():
            raise ValueError('Recreated A7 plugin differs from the selected installed baseline')
    root = output / 'root'
    directory = root / PLUGIN
    directory.mkdir(parents=True, exist_ok=True)
    donor_connection = compiler_connection(driver)
    target_build = None
    descriptor_size = DONOR_RESOURCE_SIZE
    if target_root is not None:
        native_driver = native_gl_driver(target_root if (target_root / PLUGIN).exists() else reference_root)
        descriptor_size = native_resource_descriptor_size(native_driver)
        connection = compiler_connection(native_driver)
        framework = Path(connection).relative_to('/').parent
        service_root = target_root if (target_root / framework / 'XPCServices').exists() else reference_root
        service_path = native_gl_service(service_root, connection)
        compiler_service = service_root / service_path
        system = target_root / 'System/Library/CoreServices/SystemVersion.plist'
        if system.is_file():
            target_build = plistlib.loads(system.read_bytes())['ProductBuildVersion']
    else:
        connection, service_path = donor_connection, COMPILER_SERVICE
        if compiler_service is None:
            raise ValueError('Supply the native target root or compiler service')

    aliases = {SUPPORT: PRIVATE}
    gl_branches = GLBranches(branches, descriptor_size)
    image = MachO(support)
    data = bytearray(image.data)
    rewrite_dependencies(image, data, aliases)
    additions, imports, dependencies, branch_record = gl_branches.repair(image, data)
    packed, support_record = standalone(image, data, additions=additions,
        extra_bindings=imports, dependencies=dependencies)
    helper = directory / 'A7GPUSupportMercury.dylib'
    helper.write_bytes(packed)
    sign_image(helper, 'org.n51.16H88.A7GPUSupportMercury')
    support_record['cache_branches'] = branch_record
    image = MachO(driver)
    data = bytearray(image.data)
    rewrite_dependencies(image, data, aliases)
    rewrite_compiler_connection(image, data, donor_connection, connection)
    candidate = output / 'AGXGLDriver.source'
    candidate.write_bytes(data)
    target = directory / 'AGXGLDriver'
    driver_record = sign_plugin(candidate, target, 'com.apple.AGXGLDriver',
        cache_branches=gl_branches, library_aliases={**aliases, donor_connection: connection})
    gpum = [(name, library) for name, library in imported_bindings(target)
            if name.startswith(('_gpum', '_gpul'))]
    exports = StandaloneImage(helper).exports()
    if not gpum or any(library != PRIVATE or name not in exports for name, library in gpum):
        raise ValueError('A7 GPUSupport imports are not wholly bound to the private donor')
    if SUPPORT in [item['path'] for item in StandaloneImage(target).libraries]:
        raise ValueError('The GL plugin still loads the incompatible system GPUSupport ABI')
    service = root / service_path
    service_record = gl_compiler_service(compiler_service, service)
    images = [target, helper, service]
    if target_root is not None and service_root != target_root:
        for relative in (framework / 'Info.plist', framework / 'update_mapping.ds', service_path.parent / 'Info.plist'):
            shutil.copyfile(service_root / relative, root / relative)
            images.append(root / relative)
    files = {str(path.relative_to(root)): {
        'sha256': hashlib.sha256(path.read_bytes()).hexdigest(), 'size': path.stat().st_size}
        for path in images}
    cache_sha256 = None
    cache_uuid = None
    if cache_path:
        with cache_path.open('rb') as stream:
            cache_sha256 = hashlib.file_digest(stream, 'sha256').hexdigest()
    elif branches.source:
        cache_uuid = branches.source.get('cache_uuid')
    return dict(source_driver_sha256=hashlib.sha256(driver.read_bytes()).hexdigest(),
        source_support_sha256=hashlib.sha256(support.read_bytes()).hexdigest(),
        baseline_sha256=hashlib.sha256(baseline.read_bytes()).hexdigest() if baseline else None,
        source_cache_sha256=cache_sha256, source_cache_uuid=cache_uuid, target_build=target_build,
        files=files, gpum_imports=len(gpum),
        resource_descriptor_size=descriptor_size,
        compiler_connection=connection, compiler_service=str(service_path),
        normalization=dict(driver=driver_record, support=support_record, compiler_service=service_record),
        authorship='Original Apple code with standalone metadata and A7 ABI adapters',
        installed=False, hardware_verified=False)


def package(driver: Path, support: Path, cache_path: Path | None, baseline: Path | None,
            output: Path, boot_manifest: Path, *, compiler_service: Path | None = None,
            target_root: Path | None = None, reference_root: Path | None = None) -> dict:
    record = build_gl_components(driver, support, output, cache_path=cache_path,
        baseline=baseline, compiler_service=compiler_service, target_root=target_root,
        reference_root=reference_root)
    root = output / 'root'
    boot = json.loads(boot_manifest.read_text())
    connection = Path(record['compiler_connection'].lstrip('/'))
    needs_connection = str(connection.parent / 'update_mapping.ds') in record['files']
    if needs_connection:
        from project.build.context import board_profile
        from project.build.releases import ios_profile, resolve_source
        from project.gpu.cache_plugins import resource_dir

        release = ios_profile(boot['ios'])
        profile = board_profile(boot['board'], boot['ios'])
        resources = resource_dir(release, resolve_source(release, 'gpu_reference', profile=profile),
                                 resolve_source(release, 'system', profile=profile))
        source = json.loads((resources / 'Source.json').read_text())
        image = root / connection
        shutil.copy2(resources / connection.name, image)
        record['files'][str(connection)] = dict(sha256=hashlib.sha256(image.read_bytes()).hexdigest(),
                                                size=image.stat().st_size)
        record['SystemLibraryTreeState'] = source['SystemLibraryTreeState']
    archive = output / 'overlay.tar'
    with tarfile.open(archive, 'w') as packed:
        for relative in record['files']:
            path = root / relative
            info = packed.gettarinfo(str(path), arcname=relative)
            info.uid = info.gid = 0
            info.uname, info.gname = 'root', 'wheel'
            info.mode = 0o644 if path.suffix in ('.plist', '.ds') else 0o755
            info.mtime = 1598313600
            with path.open('rb') as stream:
                packed.addfile(info, stream)
    module, hashes = overlay_trustcache(archive)
    if len(hashes) != 3 + needs_connection:
        raise ValueError('All GL images need valid code signatures')
    (output / 'overlay.trustcache').write_bytes(module)
    modules = unpack_trust_container(Path(boot['trustcache']).read_bytes())
    if module not in modules:
        modules.append(module)
    trust = output / 'boot.trustcache'
    trust.write_bytes(trust_container(modules))
    boot['trustcache'] = str(trust.resolve())
    boot['assets']['boot.trustcache'] = hashlib.sha256(trust.read_bytes()).hexdigest()
    target_build = record['target_build'] or ('17H35' if target_root is None else None)
    boot['gpu_gl_support'] = dict(source_build='16H88', target_build=target_build,
        private_dependency=PRIVATE, installed=False, hardware_verified=False,
        compiler_service_backend=A7_CORE, overlay=str(archive.resolve()))
    (output / 'boot-manifest.json').write_text(json.dumps(boot, indent=2) + '\n')
    record['code_directories'] = hashes
    (output / 'manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--driver', type=Path,
                        default=COMPILER_RESOURCES.parent / 'gpu-userspace' / PLUGIN / 'AGXGLDriver')
    parser.add_argument('--support', type=Path, default=COMPILER_RESOURCES / 'libGPUSupportMercury.dylib',
                        help='Unsigned 16H88 GPUSupportMercury extraction')
    parser.add_argument('--cache', type=Path, help='original donor shared cache for alternate inputs')
    parser.add_argument('--baseline', type=Path)
    native = parser.add_mutually_exclusive_group(required=True)
    native.add_argument('--compiler-service', type=Path,
                        help='Unmodified native service at the original compiler connection path')
    native.add_argument('--target-root', type=Path,
                        help='Extracted target AGXGLDriver and compiler XPC service files')
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--reference-root', type=Path, help='Native GL reference for a target without AGXGLDriver')
    parser.add_argument('--boot-manifest', type=Path)
    args = parser.parse_args()
    if args.boot_manifest is not None:
        record = package(args.driver, args.support, args.cache, args.baseline,
            args.output, args.boot_manifest, compiler_service=args.compiler_service,
            target_root=args.target_root, reference_root=args.reference_root)
    else:
        record = build_gl_components(args.driver, args.support, args.output,
            cache_path=args.cache, baseline=args.baseline, compiler_service=args.compiler_service,
            target_root=args.target_root, reference_root=args.reference_root)
        (args.output / 'manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    print(json.dumps({key: record[key] for key in ('files', 'compiler_connection', 'gpum_imports')}, indent=2))


if __name__ == '__main__':
    main()
