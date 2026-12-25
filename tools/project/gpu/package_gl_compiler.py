#!/usr/bin/env python3
"""Keep Apple's 16H88 GL IR producer and A7 backend on one LLVM ABI."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import sys
import tarfile

ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / 'tools'), str(Path(__file__).resolve().parent)]
from package_compiler import (COMPILER_RESOURCES, compiler_branches, legacy_dependency_aliases,
                              private_pipeline_library)
from package_user import unpack_trust_container
from private_llvm_symbols import isolate_image
from project.abi.core import macho_segments
from project.build.binary_patch import sign
from project.build.ios13 import trust_container
from project.build.ramdisk import overlay_trustcache

FRAMEWORK = Path('System/Library/PrivateFrameworks/AGXCompilerCore.framework')
SYSTEM_GLVM = b'/System/Library/Frameworks/OpenGLES.framework/libGLVMPlugin.dylib\0'
PRIVATE_GLVM = ('/' + str(FRAMEWORK / 'GLVM')).encode() + b'\0'

def redirect_glvm(core, backend):
    # The donor must parse GL IR with the LLVM that owns its context.
    data = core.read_bytes()
    assert data.count(SYSTEM_GLVM) == 1
    assert len(PRIVATE_GLVM) <= len(SYSTEM_GLVM)
    offset = data.index(SYSTEM_GLVM)
    address = next(vm + (offset - foff) for vm, _, foff, fsz in macho_segments(data).values()
                   if foff <= offset < foff + fsz)
    backend.write_bytes(data.replace(SYSTEM_GLVM, PRIVATE_GLVM.ljust(len(SYSTEM_GLVM), b'\0')))
    sign(backend)
    backend.chmod(0o755)
    return address


def package(core, llvm, frontend, cache, isolation, boot_manifest, output):
    framework = output / 'root' / FRAMEWORK
    framework.mkdir(parents=True, exist_ok=True)
    branches = compiler_branches(cache, private_libraries=legacy_dependency_aliases())
    target = framework / 'GLVM'
    boot = json.loads(boot_manifest.read_text())
    frontend_record = private_pipeline_library(
        frontend, target, branches, legacy_dependency_aliases(),
        gl_target_build=boot.get('gpu_gl_support', {}).get('target_build'))
    # GLVM's LLVM imports must use the existing donor coalescing namespace.
    names = set(json.loads(isolation.read_text())['symbols'])
    frontend_record['isolation'] = isolate_image(target, names)

    backend = framework / 'A7Core'
    # 16H88 GLCompilerBuildRequest: 1a2932d28/2d2c form this operand;
    # 1a2932d34 dlopen(...,5), 1a2932d9c invokes GenerateIR(context,...).
    # System13 GLVM 1aab59280 parses into that context with LLVM13;
    # donor GLVM 1a25360e0 uses LLVM12. No IR objects may cross versions.
    backend_address = redirect_glvm(core, backend)

    provider = framework / 'A7LLVM'
    shutil.copyfile(llvm, provider)
    llvm_record = isolate_image(provider, set(),
        extra_exports=branches.private_exports.get('/usr/lib/libLLVM.dylib', {}))
    images = [target, backend, provider]
    for image in images:
        image.chmod(0o755)
    archive = output / 'overlay.tar'
    with tarfile.open(archive, 'w') as packed:
        for path in images:
            info = packed.gettarinfo(str(path), arcname=str(path.relative_to(output / 'root')))
            info.uid = info.gid = 0
            info.uname, info.gname = 'root', 'wheel'
            info.mode, info.mtime = 0o755, 1598313600
            with path.open('rb') as stream:
                packed.addfile(info, stream)
    module, hashes = overlay_trustcache(archive)
    (output / 'overlay.trustcache').write_bytes(module)
    modules = unpack_trust_container(Path(boot['trustcache']).read_bytes())
    if module not in modules:
        modules.append(module)
    trust = output / 'boot.trustcache'
    trust.write_bytes(trust_container(modules))
    boot['trustcache'] = str(trust.resolve())
    boot['assets']['boot.trustcache'] = hashlib.sha256(trust.read_bytes()).hexdigest()
    boot['gpu_gl_compiler'] = dict(source_build='16H88',
        frontend='/' + str(FRAMEWORK / 'GLVM'), installed=False, hardware_verified=False)
    (output / 'boot-manifest.json').write_text(json.dumps(boot, indent=2) + '\n')
    record = dict(files={str(p.relative_to(output / 'root')): dict(
        size=p.stat().st_size, sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for p in images},
        sources={str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in (core, llvm, frontend)},
        normalization=dict(frontend=frontend_record, llvm=llvm_record,
            backend=dict(address=hex(backend_address), before=SYSTEM_GLVM[:-1].decode(),
                         after=PRIVATE_GLVM[:-1].decode(), instructions_changed=False)),
        code_directories=hashes, trust_modules=len(modules), installed=False,
        hardware_verified=False, authorship='Original Apple 16H88 code; private compiler closure metadata')
    (output / 'manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ('core', 'llvm', 'isolation', 'boot-manifest', 'output'):
        parser.add_argument('--' + name, type=Path, required=True)
    parser.add_argument('--frontend', type=Path, default=COMPILER_RESOURCES / 'libGLVMPlugin.dylib')
    parser.add_argument('--cache', type=Path, help='original donor shared cache for alternate inputs')
    args = parser.parse_args()
    record = package(args.core, args.llvm, args.frontend, args.cache, args.isolation,
                     args.boot_manifest, args.output)
    print(json.dumps(dict(files=record['files'], trust_modules=record['trust_modules']), indent=2))
