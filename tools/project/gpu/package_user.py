#!/usr/bin/env python3
"""Package retained A7 plugins, their native13 probe and USB boot trust cache."""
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
from standalone_macho import standalone
from standalone_objc import selectors
from resource_abi import metal_render_pipeline_layout, metal_resource_layout
from metal_versions import patch_metal_versions
from project.build.ramdisk import overlay_trustcache
from project.build.ios13 import trust_container


def metal_parent_bindings(image, target_exports, helper_ordinal):
    """Provide the original fragment encoder base when Metal removed it."""
    ordinal = 0
    for command, position, _ in image.commands:
        if command not in (0xc, 0x80000018, 0x8000001f, 0x80000023, 0x20):
            continue
        ordinal += 1
        offset, = struct.unpack_from('<I', image.data, position + 8)
        start = position + offset
        path = image.data[start:image.data.index(b'\0', start)]
        if path == b'/System/Library/Frameworks/Metal.framework/Metal':
            break
    return {
        (ordinal, prefix + 'MTLIOAccelFragmentRenderCommandEncoder'):
            (helper_ordinal, prefix + 'AGXA7FragmentRenderCommandEncoderBase')
        for prefix in ('_OBJC_CLASS_$_', '_OBJC_METACLASS_$_')
        if prefix + 'MTLIOAccelFragmentRenderCommandEncoder' not in target_exports
    }


def sign_plugin(source: Path, destination: Path, identifier: str, *, metal=False,
                compatibility_dependency=None, cache_branches=None, library_aliases=None,
                target_metal=None, target_resource_size=112, pipeline_reference=None, iogpu=False,
                move_imageinfo=None) -> dict:
    """Rebuild standalone load information, then append a SHA256 CodeDirectory.

    Preferred code/data addresses remain fixed while segment/file boundaries,
    pointer fixups and optimized selectors are restored for the native loader.
    """
    image = MachO(source)
    data = bytearray(image.data)
    # Bundled DyldExtractor writes the deoptimized image flags to the version word
    # instead of flags+4. The cached donor is version0/flags0x48; extracted
    # candidates are version0x40/flags0x48. Restore the real standalone header
    # so ObjC realizes classes and slides their ivars against the13 parents.
    for section in image.sections:
        if section['name'] == '__objc_imageinfo':
            position = image.offset(section['address'])
            _, objc_flags = struct.unpack_from('<2I', data, position)
            struct.pack_into('<2I', data, position, 0, objc_flags & ~8)
    if any(cmd == 0x1d for cmd, _, _ in image.commands):
        raise ValueError(f'{source}: expected the unsigned extraction candidate')
    target_cache = target_metal.cache if target_metal is not None else None
    resource_record = metal_resource_layout(image, data, target_cache, iogpu=iogpu) if metal else None
    resource_bridge = iogpu
    if metal and target_metal is not None and not iogpu:
        resource = target_metal.classes()['MTLIOAccelResource']
        init = next(method for method in resource['methods']
            if method['selector'] == 'initWithDevice:options:args:argsSize:')
        resource_bridge = 'IOAccelNewResourceData=IISSSSQQCCCCIQQQ(' in init['types']
    additions, rebases, imports, selector_record = selectors(image, data,
        texture_bridge=metal, resource_bridge=resource_bridge)
    dependency = compatibility_dependency or ('@loader_path/AGXMetalA7Compat.dylib' if metal else '@loader_path/../AGXMetalA7.bundle/AGXMetalA7Compat.dylib')
    dependencies = [dependency]
    overrides = metal_parent_bindings(image, target_metal.exports(), imports[0].ordinal) if (
        metal and target_metal is not None and not iogpu) else None
    if iogpu:
        from project.gpu.iogpu import bindings, pipeline_reference as native_pipeline, resource_loads, threaded_segments
        resource_record['metal_resource_loads'] = resource_loads(image, data)
        resource_record['threaded_segments'] = threaded_segments(image, data)
        overrides = bindings(image, data, imports[0].ordinal)
        pipeline_reference = native_pipeline(target_cache)
    branch_record = None
    if cache_branches:
        additions, branch_imports, dependencies, branch_record = cache_branches.repair(
            image, data, additions, dependencies, library_aliases)
        imports += branch_imports
    if metal and not iogpu and target_resource_size != 112:
        from resource_abi import metal_resource_create_adapter
        additions, resource_record['create_adapter'] = metal_resource_create_adapter(
            image, data, additions, target_resource_size)
    data, record = standalone(image, data, additions=additions, extra_rebases=rebases,
        extra_bindings=imports, dependencies=dependencies, binding_overrides=overrides,
        retarget_symbols=iogpu, move_imageinfo=iogpu if move_imageinfo is None else move_imageinfo)
    record.update(selector_record)
    if overrides:
        record['metal_parents'] = {symbol: new for (_, symbol), (_, new) in overrides.items()}
    if resource_record:
        record['resource_abi'] = resource_record
    if branch_record:
        record['cache_branches'] = branch_record
    destination.write_bytes(data)
    if metal:
        record['metal_versions'] = patch_metal_versions(destination)
        packed_image = MachO(destination)
        packed_data = bytearray(packed_image.data)
        pipeline = metal_render_pipeline_layout(packed_image, packed_data, target_cache, pipeline_reference)
        if pipeline:
            destination.write_bytes(packed_data)
            record['resource_abi']['render_pipeline'] = pipeline
    sign_image(destination, identifier)
    return record


def sign_image(destination: Path, identifier: str) -> None:
    """Append the native ad-hoc SHA256 CodeDirectory to a standalone image."""
    image = MachO(destination)
    data = bytearray(image.data)
    commands, command_bytes, flags = struct.unpack_from('<3I', data, 16)
    end = 32 + command_bytes
    first = min(s['offset'] for s in image.sections if s['offset'])
    if end + 16 > first:
        raise ValueError(f'{destination}: no load-command padding for the signature')
    offset = (len(data) + 15) & ~15
    data.extend(bytes(offset - len(data)))
    name = identifier.encode() + b'\0'
    hash_offset = (48 + len(name) + 7) & ~7
    pages = (offset + 4095)//4096
    directory_size = hash_offset + 32*pages
    signature_size = 20 + directory_size
    struct.pack_into('<3I', data, 16, commands + 1, command_bytes + 16,
                     flags & ~0x80000000)
    struct.pack_into('<4I', data, end, 0x1d, 16, offset, signature_size)
    for command, position, _ in image.commands:
        if command == 0x19 and data[position+8:position+24].rstrip(b'\0') == b'__LINKEDIT':
            file_offset = struct.unpack_from('<Q', data, position+40)[0]
            size = offset + signature_size - file_offset
            struct.pack_into('<Q', data, position+32, (size + 0x3fff) & ~0x3fff)
            struct.pack_into('<Q', data, position+48, size)
    directory = bytearray(struct.pack('>9I4B2I', 0xfade0c02, directory_size,
        0x20100, 2, hash_offset, 48, 0, pages, offset, 32, 2, 0, 12, 0, 0))
    directory.extend(name)
    directory.extend(bytes(hash_offset - len(directory)))
    for start in range(0, offset, 4096):
        directory.extend(hashlib.sha256(data[start:min(start+4096, offset)]).digest())
    data.extend(struct.pack('>5I', 0xfade0cc0, signature_size, 1, 0, 20) + directory)
    destination.write_bytes(data)
    destination.chmod(0o755)


def unpack_trust_container(data: bytes) -> list[bytes]:
    count, = struct.unpack_from('<I', data)
    offsets = struct.unpack_from('<' + 'I'*count, data, 4)
    return [data[start:end] for start, end in zip(offsets, (*offsets[1:], len(data)))]


def package(candidates: Path, probe: Path, output: Path, boot_directory: Path, compatibility: Path,
            cache_branches=None, *, pipeline_precompile: Path | None = None) -> dict:
    root = output/'root'
    plugins = root/'System/Library/Extensions'
    normalized = {}
    for name in ('AGXMetalA7', 'AGXGLDriver'):
        source = candidates/'System/Library/Extensions'/(name+'.bundle')
        target = plugins/(name+'.bundle')
        target.mkdir(parents=True, exist_ok=True)
        info = plistlib.loads((source/'Info.plist').read_bytes())
        # The extraction directory may also contain IDA analysis databases.
        for resource in ('Info.plist', 'metal_rt.bc', 'ds.A7', 'AGXMetalPerfCountersExternal.plist'):
            if (source/resource).is_file(): shutil.copyfile(source/resource, target/resource)
        normalized[name] = sign_plugin(source/info['CFBundleExecutable'], target/info['CFBundleExecutable'],
                    info['CFBundleIdentifier'], metal=name=='AGXMetalA7', cache_branches=cache_branches)
    helper = plugins/'AGXMetalA7.bundle/AGXMetalA7Compat.dylib'
    shutil.copyfile(compatibility, helper)
    helper.chmod(0o755)
    binary = root/'usr/local/n51/bin/agx-metal-probe'
    binary.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(probe, binary)
    binary.chmod(0o755)
    if pipeline_precompile is not None:
        precompiler = binary.with_name('agx-pipeline-precompile')
        shutil.copyfile(pipeline_precompile, precompiler)
        precompiler.chmod(0o755)
    archive = output/'overlay.tar'
    with tarfile.open(archive, 'w') as packed:
        for path in sorted(root.rglob('*')):
            if not path.is_file(): continue
            item = packed.gettarinfo(str(path), arcname=str(path.relative_to(root)))
            item.uid = item.gid = 0
            item.uname, item.gname = 'root', 'wheel'
            item.mtime = 1598313600
            with path.open('rb') as stream: packed.addfile(item, stream)
    module, hashes = overlay_trustcache(archive)
    expected_signatures = 4 + (pipeline_precompile is not None)
    if len(hashes) != expected_signatures:
        raise ValueError('Every packaged plugin, compatibility helper and tool requires a code signature')
    (output/'overlay.trustcache').write_bytes(module)
    boot = json.loads((boot_directory/'boot-manifest.json').read_text())
    trust = output/'boot.trustcache'
    trust.write_bytes(trust_container([*unpack_trust_container(Path(boot['trustcache']).read_bytes()), module]))
    boot['trustcache'] = str(trust.resolve())
    boot['assets']['boot.trustcache'] = hashlib.sha256(trust.read_bytes()).hexdigest()
    boot['gpu_userspace'] = dict(overlay=str(archive.resolve()), installed=False,
        original_build='16H88', loading_verified=False, hardware_verified=False)
    (output/'boot-manifest.json').write_text(json.dumps(boot, indent=2)+'\n')
    record = dict(overlay=str(archive.resolve()), code_directories=hashes,
        boot_manifest=str((output/'boot-manifest.json').resolve()), installed=False,
        normalization=normalized,
        policy='Original A7 GPU bodies/resources; standalone dyld/ObjC metadata; source texture ABI bridges; native13 system frameworks; ad-hoc signatures')
    (output/'manifest.json').write_text(json.dumps(record, indent=2)+'\n')
    return record


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    build = ROOT/'build/apple/s5l8960x/gpu'
    parser.add_argument('--candidates', type=Path, default=ROOT/'platforms/apple/s5l8960x/resources/ios12/gpu-userspace')
    parser.add_argument('--probe', type=Path, default=build/'agx-metal-probe')
    parser.add_argument('--compatibility', type=Path, default=build/'AGXMetalA7Compat.dylib')
    parser.add_argument('--pipeline-precompile', type=Path, default=build/'agx-pipeline-precompile')
    parser.add_argument('--output', type=Path, default=build/'userspace-package')
    parser.add_argument('--boot-directory', type=Path, default=build)
    parser.add_argument('--cache', type=Path, help='original shared cache for optional alternate extraction candidates')
    args = parser.parse_args()
    from cache_branches import CacheBranches, ExtractedBranches
    from dyld_abi import Cache
    if args.cache:
        branches = CacheBranches(Cache(args.cache, rebase=False))
    else:
        source = json.loads((args.candidates / 'Source.json').read_text())
        branches = ExtractedBranches(source['branch_targets'])
    print(json.dumps(package(args.candidates, args.probe, args.output, args.boot_directory,
        args.compatibility, branches, pipeline_precompile=args.pipeline_precompile), indent=2))


if __name__ == '__main__': main()
