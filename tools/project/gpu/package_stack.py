#!/usr/bin/env python3
"""Package A7 GL, Metal and their private compiler against an extracted target root."""
import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import shutil
import sys
import tarfile
from tempfile import TemporaryDirectory

GPU = Path(__file__).resolve().parent
ROOT_DIR = GPU.parents[2]
sys.path[:0] = [str(GPU), str(ROOT_DIR / 'tools')]
from cache_branches import ExtractedBranches
from cache_plugins import resource_dir
from dyld_abi import Cache
from package_compiler import (COMPILER_RESOURCES, LEGACY_LIBRARIES, build_backend,
    compiler_branches, copy_legacy_resources, install_function_request_bridge,
    legacy_dependency_aliases, private_frontend, private_pipeline_library, redirect_service)
from package_gl import PLUGIN, build_gl_components
from package_gl_compiler import FRAMEWORK, redirect_glvm
from package_user import sign_plugin
from private_llvm_symbols import isolate_private_llvm
from project import ROOT
from project.build.context import BUILD, DEFAULT_BOARD, RELEASE, board_profile
from project.build.releases import ios_profile, resolve_source
from project.build.signing import overlay_trustcache
from target_root import CACHE, output_directory, target_root

DONOR = COMPILER_RESOURCES.parent / 'gpu-userspace'
METAL = Path('System/Library/Extensions/AGXMetalA7.bundle')
SERVICE = Path('System/Library/Frameworks/Metal.framework/XPCServices/MTLCompilerService.xpc')


def input_digest(release: dict | None = None, board=DEFAULT_BOARD) -> str:
    """Hash GPU userspace sources, packaging scripts, and release capabilities."""
    rel = release or RELEASE
    profile = board_profile(board, rel['version'])
    system = resolve_source(rel, 'system', profile=profile)
    reference = resolve_source(rel, 'gpu_reference', profile=profile)
    hasher = hashlib.sha256()
    hasher.update(json.dumps({
        'version': rel['version'],
        'build': rel['build'],
        'major': rel['major'],
        'sdk': rel['sdk'],
        'gpu': rel.get('gpu', {}),
        'sources': [(s['role'], s['key'], s['board'], s['build']) for s in (system, reference)],
    }, sort_keys=True).encode())
    paths = [
        ROOT / 'drivers/gpu/Build.json',
        DONOR / 'Source.json',
        ROOT / rel['patch_dir'] / 'agx-metal-render-pipeline.json',
        *sorted(resource_dir(rel, reference, system).glob('*')),
        *sorted((ROOT / 'drivers/gpu/user').rglob('*')),
        *sorted(GPU.glob('*.py')),
    ]
    for path in paths:
        if path.is_file():
            hasher.update(str(path.relative_to(ROOT)).encode() + b'\0')
            with path.open('rb') as stream:
                hasher.update(hashlib.file_digest(stream, 'sha256').digest())
    return hasher.hexdigest()


def stage_compiler(work, root, system, bridge):
    release = plistlib.loads((system / 'System/Library/CoreServices/SystemVersion.plist').read_bytes())
    target_profile = ios_profile(release['ProductVersion'])
    iogpu = target_profile['major'] >= 16
    aliases = legacy_dependency_aliases()
    branches = compiler_branches(None, private_libraries=aliases)
    framework = root / FRAMEWORK
    framework.mkdir(parents=True, exist_ok=True)
    build_backend(work, framework, branches, COMPILER_RESOURCES / 'AGXCompilerCore',
                  COMPILER_RESOURCES / 'libLLVM.dylib', move_imageinfo=iogpu, iogpu=iogpu)
    core = framework / 'A7Core'
    redirect_glvm(core, core)
    images = [core, framework / 'A7LLVM']
    gpu_caps = target_profile.get('gpu', {})
    adapt_gl = gpu_caps.get('adapt_gl_protocol', target_profile['major'] >= 14)
    gl_protocol_version = gpu_caps.get('gl_protocol_version', target_profile['major'])
    use_reflection = gpu_caps.get('compiler_reflection', target_profile['major'] >= 14)
    gl_protocol = None
    for source in (*LEGACY_LIBRARIES, 'libGLVMPlugin.dylib'):
        is_glvm = source == 'libGLVMPlugin.dylib'
        target = framework / ('GLVM' if is_glvm else source)
        library = private_pipeline_library(COMPILER_RESOURCES / source, target, branches, aliases,
            gl_target_build=release['ProductBuildVersion'] if is_glvm else None,
            adapt_gl=adapt_gl if is_glvm else False,
            gl_target_ios_major=gl_protocol_version if is_glvm else None,
            move_imageinfo=iogpu and source == 'libMTLCompilerHelper.dylib')
        if is_glvm:
            gl_protocol = library.get('gl_protocol')
        images.append(target)
    copy_legacy_resources(COMPILER_RESOURCES / 'lib/clang/902.3', framework)
    frontend = framework / 'A7MTL'
    reflection_cache = Cache(system / CACHE, rebase=False) if use_reflection else None
    metal_compiler = private_frontend(COMPILER_RESOURCES / 'MTLCompiler', frontend, None,
        frontend_build='16H88', dependency_aliases=aliases, reflection_cache=reflection_cache,
        move_imageinfo=iogpu)
    images.append(frontend)
    exports = {str(framework / Path(aliases[library]).name): symbols
               for library, symbols in branches.private_exports.items()}
    isolate_private_llvm(images, extra_exports=exports)
    install_function_request_bridge(framework, bridge)
    info = plistlib.loads((system / SERVICE / 'Info.plist').read_bytes())
    service = SERVICE / info['CFBundleExecutable']
    (root / SERVICE).mkdir(parents=True, exist_ok=True)
    redirect_service(system / service, root / service, jumbo=True)
    return gl_protocol, metal_compiler.get('reflection_argument_flags')


def stage_plugins(work, root, system, products, reference, pipeline_reference, *, iogpu=False):
    cache = Cache(system / CACHE, rebase=not iogpu)
    if iogpu:
        from project.gpu.iogpu import RENDERER
        from project.gpu.resource_abi import iogpu_resource_descriptor_size
        gl = dict(renderer=RENDERER, resource_descriptor_size=iogpu_resource_descriptor_size(cache))
    else:
        gl = build_gl_components(DONOR / PLUGIN / 'AGXGLDriver', COMPILER_RESOURCES / 'libGPUSupportMercury.dylib',
                                 work, target_root=system, reference_root=reference)
        shutil.copyfile(DONOR / PLUGIN / 'Info.plist', root / PLUGIN / 'Info.plist')
    source = json.loads((DONOR / 'Source.json').read_text())
    metal = cache.image('/System/Library/Frameworks/Metal.framework/Metal')
    target = root / METAL
    target.mkdir(parents=True, exist_ok=True)
    for name in ('Info.plist', 'metal_rt.bc', 'ds.A7', 'AGXMetalPerfCountersExternal.plist'):
        shutil.copyfile(DONOR / METAL / name, target / name)
    info = plistlib.loads((target / 'Info.plist').read_bytes())
    name = info['CFBundleExecutable']
    normalized = sign_plugin(DONOR / METAL / name, target / name, info['CFBundleIdentifier'],
        metal=True, cache_branches=ExtractedBranches(source['branch_targets']),
        target_metal=metal, target_resource_size=gl['resource_descriptor_size'],
        pipeline_reference=pipeline_reference, iogpu=iogpu)
    shutil.copy2(products / 'AGXMetalA7Compat.dylib', target)
    return {'metal': normalized, 'gl': gl, 'cache_uuid': bytes(cache.data[88:104]).hex()}


def stage_cache_plugins(root, resources):
    manifest = resources / 'Source.json'
    if not manifest.is_file():
        return {}
    source = json.loads(manifest.read_text())
    for name, record in source['images'].items():
        if 'omitted' not in record:
            target = root / name.lstrip('/')
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(resources / target.name, target)
    return source


def package(system, products, output, board=DEFAULT_BOARD):
    release = plistlib.loads((system / 'System/Library/CoreServices/SystemVersion.plist').read_bytes())
    build = json.loads((products / 'build.json').read_text())
    if build['ios'].split('.')[0] != release['ProductVersion'].split('.')[0]:
        raise ValueError(f"GPU products target iOS {build['ios']}, root filesystem is iOS {release['ProductVersion']}")
    output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output) as temporary:
        work = Path(temporary)
        root = work / 'root'
        target_profile = ios_profile(release['ProductVersion'])
        iogpu = target_profile['major'] >= 16
        profile = board_profile(board, target_profile['version'])
        source = resolve_source(target_profile, 'system', profile=profile)
        reference = resolve_source(target_profile, 'gpu_reference', profile=profile)
        retained = stage_cache_plugins(root, resource_dir(target_profile, reference, source))
        abi = stage_plugins(work, root, system, products, system / reference['board'],
                            retained.get('pipeline_reference'), iogpu=iogpu)
        abi['cache_plugins'] = retained.get('images', {})
        gl_protocol, reflection = stage_compiler(work, root, system, products / 'A7MTL-request-bridge')
        if gl_protocol:
            abi['gl']['compiler_protocol'] = gl_protocol
        if reflection:
            abi['metal']['compiler_reflection'] = reflection
        tools = root / 'usr/local/n51/bin'
        tools.mkdir(parents=True, exist_ok=True)
        for name in ('agx-metal-probe', 'agx-pipeline-precompile'):
            shutil.copy2(products / name, tools / name)
        archive = work / 'overlay.tar'
        files = {}
        with tarfile.open(archive, 'w', format=tarfile.USTAR_FORMAT) as tar:
            for path in sorted(p for p in root.rglob('*') if p.is_file()):
                name = str(path.relative_to(root))
                with path.open('rb') as stream:
                    files[name] = hashlib.file_digest(stream, 'sha256').hexdigest()
                    stream.seek(0)
                    item = tar.gettarinfo(str(path), arcname=name)
                    item.uid = item.gid = item.mtime = 0
                    item.uname, item.gname = 'root', 'wheel'
                    tar.addfile(item, stream)
        module, hashes = overlay_trustcache(archive, version=2 if iogpu else 1)
        with archive.open('rb') as stream:
            digest = hashlib.file_digest(stream, 'sha256').hexdigest()
        manifest = dict(ios=build['ios'], target=release['ProductBuildVersion'], sdk=build['sdk'],
                        donor='16H88', input_sha256=input_digest(target_profile, board),
                        system_board=source['board'], gpu_reference=reference['board'],
                        files=files, code_directories=hashes, abi=abi,
                        SystemLibraryTreeState=retained.get('SystemLibraryTreeState', {}),
                        archive_sha256=digest, trustcache_sha256=hashlib.sha256(module).hexdigest(),
                        installed=False, hardware_verified=False)
        (work / 'overlay.trustcache').write_bytes(module)
        (work / 'manifest.json').write_text(json.dumps(manifest, indent=2) + '\n')
        for name in ('overlay.tar', 'overlay.trustcache', 'manifest.json'):
            (work / name).replace(output / name)
    return manifest


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--board', default=DEFAULT_BOARD)
    parser.add_argument('--system-root', type=Path, help='extracted target system files (default: system IPSW)')
    parser.add_argument('--products', type=Path)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args(argv)
    try:
        profile = board_profile(args.board)
    except ValueError as error:
        parser.error(str(error))
    directory = output_directory(BUILD / 'gpu', args.board, RELEASE['version'])
    products = args.products or directory / 'products'
    out = args.output or directory
    system = args.system_root or target_root(RELEASE, profile=profile, userspace=True)
    record = package(system, products, out, args.board)
    print(out / 'overlay.tar', record['archive_sha256'])
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
