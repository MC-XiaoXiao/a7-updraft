#!/usr/bin/env python3
"""Package private A7 compiler images behind the native iOS 13 XPC service."""
import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import shutil
import struct
import tarfile

from package_user import sign_image, sign_plugin
from kernel_abi import MachO
from compiler_native import (diagnostic_padding, frontend_loader, imported_stub, resource_directory_length,
                             rules as compiler_native_rules, service_loader_call, service_reply_site, string_operand)
from standalone_macho import standalone, align
from standalone_objc import selectors
from cache_branches import CacheBranches, ExtractedBranches
from dyld_abi import Cache
from project.build.signing import sign_cache
from project.build.binary_patch import der_entitlements, sign
from private_llvm_symbols import isolate_private_llvm
from standalone_abi import StandaloneImage
from compiler_reflection_abi import reflection_argument_flags

from project import ROOT
COMPILER_DIRECTORY = '/System/Library/PrivateFrameworks/AGXCompilerCore.framework'
COMPILER_RESOURCES = ROOT / 'platforms/apple/s5l8960x/resources/ios12/gpu-compiler'
LEGACY_LIBRARIES = ('libGPUCompiler.dylib', 'libGPUCompilerImpl.dylib',
                    'libGPUCompilerImplLazy.dylib', 'libComposeFilters.dylib',
                    'libMTLCompilerHelper.dylib')
SYSTEM_FRONTEND = '/System/Library/PrivateFrameworks/MTLCompiler.framework/MTLCompiler'
DONOR_FRONTEND_ID = '@loader_path/A7MTL12'


def compiler_branches(cache: Path | None, *, private_libraries=()):
    if cache is not None:
        return CacheBranches(Cache(cache, rebase=False), private_libraries=private_libraries)
    return ExtractedBranches.from_file(COMPILER_RESOURCES / 'Branches.json', private_libraries=private_libraries)


def install_donor_frontend(source, destination):
    """Give the isolated donor a distinct dyld identity beside the system frontend."""
    from package_gl_compiler import SYSTEM_GLVM, redirect_glvm

    image = StandaloneImage(source)
    position = next(p for cmd, p, _ in image.commands if cmd == 0xd)
    start = position + struct.unpack_from('<I', image.data, position + 8)[0]
    install_name = image.data[start:image.data.index(0, start)].decode()
    if install_name == DONOR_FRONTEND_ID:
        shutil.copyfile(source, destination)
    elif install_name == SYSTEM_FRONTEND:
        rename_dependency(source, destination, SYSTEM_FRONTEND, DONOR_FRONTEND_ID)
    else:
        raise ValueError(f'Unexpected donor frontend install name {install_name}')
    # moduleFromOpenGLBitcode opens GLVM independently of A7Core.
    if SYSTEM_GLVM in image.data:
        redirect_glvm(destination, destination)
    elif install_name == SYSTEM_FRONTEND:
        sign(destination)
    destination.chmod(0o755)


def install_function_request_bridge(framework, bridge):
    image = StandaloneImage(bridge)
    required = {'_MTLCodeGenService' + name for name in
                ('Create', 'Destroy', 'SetPluginPath', 'BuildRequest')}
    if not required <= image.exports().keys():
        raise ValueError('The function request bridge lacks native compiler entry points')
    frontend = framework / 'A7MTL'
    original = framework / 'A7MTL12'
    install_donor_frontend(frontend, original)
    shutil.copyfile(bridge, frontend)
    frontend.chmod(0o755)
    return dict(original_frontend='A7MTL12',
        bridge_sha256=hashlib.sha256(frontend.read_bytes()).hexdigest(),
        original_sha256=hashlib.sha256(original.read_bytes()).hexdigest(),
        llvm_objects_cross_version=False, runtime_verified=False)


def legacy_dependency_aliases():
    aliases = {'/usr/lib/libLLVM.dylib': '@loader_path/A7LLVM'}
    for name in LEGACY_LIBRARIES:
        framework = 'MTLCompiler.framework/' if name == 'libMTLCompilerHelper.dylib' else 'GPUCompiler.framework/Libraries/'
        aliases['/System/Library/PrivateFrameworks/' + framework + name] = '@loader_path/' + name
    return aliases


def rewrite_dependencies(image, data, aliases):
    for command, position, size in image.commands:
        if command not in (0xc, 0xd, 0x80000018, 0x8000001f):
            continue
        start = position + struct.unpack_from('<I', data, position + 8)[0]
        end = data.index(0, start)
        old = data[start:end].decode()
        if old not in aliases:
            continue
        name = aliases[old].encode() + b'\0'
        if len(name) > position + size - start:
            raise ValueError('Private dependency path exceeds load command')
        data[start:position + size] = name.ljust(position + size - start, b'\0')


def copy_legacy_resources(source, framework):
    """Retain the donor headers/PCH without replacing native13 resources."""
    required = ('include/metal/metal_stdlib',
                'include/metal/metal_stdlib.2_1.fast-relaxed-math-64.pch',
                'include/metal/metal_stdlib.2_1.no-fast-math-64.pch')
    if source.name != '902.3' or any(not (source / p).is_file() for p in required):
        raise ValueError('Expected the complete donor clang/902.3 resource directory')
    files = {}
    for path in sorted(source.rglob('*')):
        if path.is_symlink():
            raise ValueError(f'Unexpected symbolic link in donor resources: {path}')
        if not path.is_file():
            continue
        relative = Path('lib/clang/902.3') / path.relative_to(source)
        target = framework / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path, target)
        target.chmod(0o644)
        files[str(relative)] = dict(size=target.stat().st_size,
            sha256=hashlib.sha256(target.read_bytes()).hexdigest())
    return files


def private_pipeline_library(source, destination, cache_branches, aliases, *,
                             gl_target_build=None, adapt_gl=None, gl_target_ios_major=None,
                             move_imageinfo=False):
    """Keep LLVM-bearing GPUCompiler helpers in the same donor object ABI."""
    image = MachO(source)
    if any(s['name'] == '__objc_classlist' and s['size'] for s in image.sections):
        raise ValueError('Unexpected Objective-C classes in donor compiler helper')
    data = bytearray(image.data)
    rewrite_dependencies(image, data, aliases)
    image_info = []
    for section in image.sections:
        if section['name'] != '__objc_imageinfo':
            continue
        offset = image.offset(section['address'])
        version, flags = struct.unpack_from('<2I', data, offset)
        # An extracted image has no entry in the current shared cache's ObjC
        # header table. Its optimized flag would index that table with a heap
        # header_info pointer when the native runtime registers the image.
        struct.pack_into('<2I', data, offset, 0, flags & ~8)
        image_info.append(dict(address=section['address'],
            before=[version, flags], after=[0, flags & ~8]))
    paths = {
        b'/System/Library/PrivateFrameworks/GPUCompiler.framework/./Libraries/libGPUCompilerImplLazy.dylib':
            (COMPILER_DIRECTORY + '/libGPUCompilerImplLazy.dylib').encode(),
        b'/System/Library/PrivateFrameworks/GPUCompiler.framework/./Libraries':
            COMPILER_DIRECTORY.encode(),
    }
    redirected = []
    path_lengths = []
    for old, new in paths.items():
        needle = old + b'\0'
        if needle not in data:
            continue
        if data.count(needle) != 1 or len(new) > len(old):
            raise ValueError('Unexpected donor compiler resource path')
        offset = data.index(needle)
        data[offset:offset + len(needle)] = (new + b'\0').ljust(len(needle), b'\0')
        if old.endswith(b'/./Libraries'):
            # compileFromSource stores this base in llvm::StringRef with an
            # explicit length. Leaving 67 copies NUL padding before the suffix
            # and turns the -include-pch filename into the framework directory.
            site = resource_directory_length(image)
            struct.pack_into('<I', data, image.offset(site), 0x52800009 | (len(new) << 5))
            path_lengths.append(dict(address=site, before=len(old), after=len(new)))
        redirected.append(dict(original=old.decode(), private=new.decode()))
    additions, imports, dependencies, branches = cache_branches.repair(
        image, data, aliases=aliases)
    gl_protocol = None
    if adapt_gl is None:
        from project.build.releases import build_ios_major
        target_major = gl_target_ios_major or build_ios_major(gl_target_build)
        should_adapt_gl = target_major in (14, 15, 16, 17)
    else:
        should_adapt_gl = adapt_gl
    if should_adapt_gl:
        from gl_protocol import adapt_gl_protocol
        gl_protocol = adapt_gl_protocol(image, data, additions, imports,
                                        target_build=gl_target_build,
                                        target_ios_major=gl_target_ios_major)
    packed, record = standalone(image, data, additions=additions,
        extra_bindings=imports, dependencies=dependencies, move_imageinfo=move_imageinfo)
    destination.write_bytes(packed)
    sign_image(destination, 'org.n51.16H88.' + destination.name)
    record.update(cache_branches=branches, redirected_resource_paths=redirected,
                  resource_path_lengths=path_lengths, objc_imageinfo=image_info)
    if gl_protocol is not None:
        record['gl_protocol'] = gl_protocol
    return record


def branch(site, target, link=False):
    delta = target - site
    if delta & 3 or not -(1 << 27) <= delta < (1 << 27):
        raise ValueError('Compiler diagnostic branch is out of range')
    return (0x94000000 if link else 0x14000000) | ((delta >> 2) & 0x3ffffff)


def adr(site, register, target):
    delta = target - site
    if not -(1 << 20) <= delta < (1 << 20):
        raise ValueError('Compiler diagnostic string is out of range')
    return 0x10000000 | ((delta & 3) << 29) | (((delta >> 2) & 0x7ffff) << 5) | register


def backend_loader_diagnostic(start, *, dlopen, dlerror, dlsym):
    # The original arguments reach dlopen unchanged. A successful handle and
    # all callee-saved registers survive; only failure terminates diagnostically.
    words = [0xa9be7bfd, 0x910003fd, 0xa90153f3, 0, 0,
             0, 0xaa0003f3, 0x92800020, 0, 0, 0xaa0003f4,
             0x528000c0, 0xd2800041, 0xaa1303e2, 0xd2800003,
             0xd63f0280, 0xd4200000,
             0xa94153f3, 0xa8c27bfd, 0xd65f03c0]
    words[3] = branch(start + 12, dlopen, True)
    words[4] = 0xb5000000 | ((17 - 4) << 5)
    words[5] = branch(start + 20, dlerror, True)
    words[8] = adr(start + 32, 1, start + len(words) * 4)
    words[9] = branch(start + 36, dlsym, True)
    return struct.pack('<' + 'I' * len(words), *words) + b'abort_with_reason\0'


def rename_dependency(source: Path, destination: Path, old: str, new: str) -> None:
    image = MachO(source)
    data = bytearray(image.data)
    for command, offset, size in image.commands:
        if command not in (0xc, 0xd):
            continue
        start = offset + struct.unpack_from('<I', data, offset + 8)[0]
        end = data.index(0, start)
        if data[start:end].decode() == old:
            encoded = new.encode() + b'\0'
            if len(encoded) > offset + size - start:
                raise ValueError('Replacement install name exceeds load command')
            data[start:offset + size] = encoded.ljust(offset + size - start, b'\0')
    destination.write_bytes(data)


def private_frontend(source: Path, destination: Path, cache: Path | None,
                     diagnose_loader=False, frontend_build='17H35',
                     dependency_aliases=None, reflection_cache=None,
                     move_imageinfo=False) -> dict:
    """Retain a matching frontend and redirect its backend dlopen operand.

    Backend requests contain llvm::Module*, so a donor12 backend must receive
    modules parsed by its donor12 LLVM. The XPC boundary remains byte buffers.
    """
    if frontend_build == '17H35' and cache is None:
        raise ValueError('The native frontend requires its original shared cache')
    image = MachO(source)
    data = bytearray(image.data)
    if frontend_build == '17H35':
        aliases = {}
    elif frontend_build == '16H88':
        aliases = dependency_aliases or legacy_dependency_aliases()
        rewrite_dependencies(image, data, aliases)
    else:
        raise ValueError('Unsupported compiler frontend build')
    site, call, loader = frontend_loader(image)
    for item in image.sections:
        if item['name'] == '__objc_imageinfo':
            offset = image.offset(item['address'])
            _, flags = struct.unpack_from('<2I', data, offset)
            struct.pack_into('<2I', data, offset, 0, flags & ~8)
    additions, rebases, imports, selector_record = selectors(image, data)
    path = (COMPILER_DIRECTORY + '/A7Core').encode() + b'\0'
    # Share the existing initializer's read-only page; another segment would
    # exceed this framework's small original load-command padding.
    constants = next(a for a in additions if a['name'] == '__TEXT_EXEC')
    offset = (len(constants['blob']) + 7) & ~7
    address = constants['vmaddr'] + offset
    constants['blob'] = bytes(constants['blob']).ljust(offset, b'\0') + path
    if len(constants['blob']) > constants['vmsize']:
        raise ValueError('Private backend path exceeds initializer page')
    pages = (address >> 12) - (site >> 12)
    if not -(1 << 20) <= pages < (1 << 20):
        raise ValueError('Private backend path is outside ADRP range')
    adrp = 0x90000000 | ((pages & 3) << 29) | (((pages >> 2) & 0x7ffff) << 5)
    add = 0x91000000 | ((address & 0xfff) << 10)
    struct.pack_into('<2I', data, image.offset(site), adrp, add)
    if frontend_build == '16H88':
        # openLibComposeFilters concatenates this directory with the original
        # basename. Keep that LLVM-bearing helper in the private closure too.
        native = compiler_native_rules()
        compose_site = string_operand(image, native['compose_path'], 1, native['compose_function'])
        compose_offset = (len(constants['blob']) + 7) & ~7
        compose_address = constants['vmaddr'] + compose_offset
        constants['blob'] = bytes(constants['blob']).ljust(compose_offset, b'\0') + (COMPILER_DIRECTORY + '/').encode() + b'\0'
        pages = (compose_address >> 12) - (compose_site >> 12)
        if not -(1 << 20) <= pages < (1 << 20) or len(constants['blob']) > constants['vmsize']:
            raise ValueError('Private composition helper path exceeds initializer page')
        words = (0x90000001 | ((pages & 3) << 29) | (((pages >> 2) & 0x7ffff) << 5),
                 0x91000021 | ((compose_address & 0xfff) << 10))
        struct.pack_into('<2I', data, image.offset(compose_site), *words)
    wrapper = None
    if diagnose_loader:
        if image.read(call, 4) != struct.pack('<I', branch(call, loader['dlopen'], True)):
            raise ValueError('Unexpected native backend dlopen call')
        wrapper_offset = (len(constants['blob']) + 7) & ~7
        wrapper = constants['vmaddr'] + wrapper_offset
        constants['blob'] = bytes(constants['blob']).ljust(wrapper_offset, b'\0') + backend_loader_diagnostic(wrapper, **loader)
        if len(constants['blob']) > constants['vmsize']:
            raise ValueError('Backend diagnostic exceeds initializer page')
    branches = compiler_branches(cache)
    additions, branch_imports, dependencies, branch_record = branches.repair(
        image, data, additions,
        ['/System/Library/Extensions/AGXMetalA7.bundle/AGXMetalA7Compat.dylib'], aliases)
    reflection = None
    if reflection_cache is not None:
        offset = (len(constants['blob']) + 3) & ~3
        code, reflection = reflection_argument_flags(image, data, reflection_cache,
                                                     constants['vmaddr'] + offset)
        constants['blob'] = bytes(constants['blob']).ljust(offset, b'\0') + code
    if wrapper is not None:
        struct.pack_into('<I', data, image.offset(call), branch(call, wrapper, True))
    packed, record = standalone(image, data, additions=additions,
        extra_rebases=rebases, extra_bindings=imports + branch_imports,
        dependencies=dependencies, move_imageinfo=move_imageinfo)
    destination.write_bytes(packed)
    sign_image(destination, 'org.n51.MTLCompiler.' + frontend_build)
    record.update(selector_record)
    record.update(cache_branches=branch_record, backend_loader_site=hex(site),
        frontend_build=frontend_build, private_llvm=bool(aliases),
        original_request_path_validation_retained=True,
        backend_loader_diagnostic=diagnose_loader)
    if reflection is not None:
        record['reflection_argument_flags'] = reflection
    return record


def diagnose_service_loader(image, data):
    """Preserve a failed native dlopen's own error in the termination reason."""
    start, _ = diagnostic_padding(image)
    call = service_loader_call(image)
    dlopen = imported_stub(image, '_dlopen')
    dlsym = imported_stub(image, '_dlsym')
    abort = imported_stub(image, '_abort_with_reason')
    offset = image.offset(start)
    if any(data[offset:offset + 256]):
        raise ValueError('Native service diagnostic padding is not empty')
    words = [0xa9bc7bfd, 0x910003fd, 0xa90153f3, 0xa9025bf5,
             0xaa0003f3, 0xaa0103f4, 0x92800020, 0, 0,
             0xaa0003f5, 0xaa1303e0, 0xaa1403e1, 0, 0, 0,
             0xd63f02a0, 0xaa0003e2, 0, 0,
             0x528000c0, 0xd2800021, 0xd2800003, 0, 0xd4200000,
             0xa9425bf5, 0xa94153f3, 0xa8c47bfd, 0xd65f03c0]
    strings = b'dlerror\0Native dlerror lookup failed\0'
    def branch(site, target, link=False):
        delta = target - site
        if delta & 3 or not -(1 << 27) <= delta < (1 << 27):
            raise ValueError('Service diagnostic branch is out of range')
        return (0x94000000 if link else 0x14000000) | ((delta >> 2) & 0x3ffffff)
    def adr(index, register, target):
        delta = target - (start + index * 4)
        if not -(1 << 20) <= delta < (1 << 20):
            raise ValueError('Service diagnostic string is out of range')
        return 0x10000000 | ((delta & 3) << 29) | (((delta >> 2) & 0x7ffff) << 5) | register
    words[7] = adr(7, 1, start + len(words) * 4)
    words[8] = branch(start + 8 * 4, dlsym, True)  # dlsym
    words[12] = branch(start + 12 * 4, dlopen, True)  # dlopen
    words[13] = 0xb5000000 | ((24 - 13) << 5)  # CBNZ X0, success
    words[14] = 0xb4000015 | ((18 - 14) << 5)  # CBZ X21, fallback
    words[17] = branch(start + 17 * 4, start + 19 * 4)
    words[18] = adr(18, 2, start + len(words) * 4 + 8)
    words[22] = branch(start + 22 * 4, abort, True)  # abort_with_reason
    code = struct.pack('<' + 'I' * len(words), *words) + strings
    data[offset:offset + len(code)] = code
    struct.pack_into('<I', data, image.offset(call), branch(call, start, True))


def diagnose_service_replies(image, data):
    """Keep an error callback's text instead of losing it to client assertions."""
    _, start = diagnostic_padding(image)
    site = service_reply_site(image)
    abort = imported_stub(image, '_abort_with_reason')
    offset = image.offset(start)
    if any(data[offset:offset + 128]):
        raise ValueError('Native service reply padding is not empty')
    # This site follows CBZ W24, the untouched successful reply path. X21 is
    # the original callback errorMessage and X24 its error code.
    words = [0x528000c0, 0xaa1803e1, 0xaa1503e2,
             0xb5000042, 0, 0xd2800003, 0, 0xd4200000]
    words[4] = adr(start + 16, 2, start + len(words) * 4)
    words[6] = branch(start + 24, abort, True)
    code = struct.pack('<' + 'I' * len(words), *words) + b'Compiler error callback without description\0'
    data[offset:offset + len(code)] = code
    struct.pack_into('<I', data, image.offset(site), branch(site, start))


def compiler_jumbo_signature(signature):
    """Give the private donor compiler the native MAP_JIT jumbo address space."""
    blobs = {}
    for i in range(struct.unpack_from('>I', signature, 8)[0]):
        slot, offset = struct.unpack_from('>II', signature, 12 + i * 8)
        size = struct.unpack_from('>I', signature, offset + 4)[0]
        blobs[slot] = bytearray(signature[offset:offset + size])
    entitlements = plistlib.loads(blobs[5][8:])
    entitlements['dynamic-codesigning'] = True
    xml = plistlib.dumps(entitlements)
    blobs[5] = struct.pack('>II', 0xfade7171, len(xml) + 8) + xml
    if 7 in blobs:
        der = der_entitlements(entitlements)
        blobs[7] = struct.pack('>II', 0xfade7172, len(der) + 8) + der
    for blob in blobs.values():
        if struct.unpack_from('>I', blob)[0] == 0xfade0c02:
            offset = struct.unpack_from('>I', blob, 16)[0]
            size, kind = blob[36:38]
            algorithm = {1: 'sha1', 2: 'sha256', 3: 'sha256', 4: 'sha384'}[kind]
            blob[offset - 5 * size:offset - 4 * size] = hashlib.new(
                algorithm, blobs[5]).digest()[:size]
            if 7 in blobs:
                blob[offset - 7 * size:offset - 6 * size] = hashlib.new(
                    algorithm, blobs[7]).digest()[:size]
    cursor = 12 + 8 * len(blobs)
    index, payload = bytearray(), bytearray()
    for slot, blob in blobs.items():
        index.extend(struct.pack('>II', slot, cursor))
        payload.extend(blob)
        cursor += len(blob)
    return struct.pack('>III', 0xfade0cc0, cursor, len(blobs)) + index + payload


def redirect_service(source: Path, destination: Path, diagnose_loader=False,
                     diagnose_replies=False, jumbo=False) -> None:
    """Change the frontend path and retain the native service instructions."""
    image = MachO(source)
    data = bytearray(image.data)
    old = b'/System/Library/PrivateFrameworks/MTLCompiler.framework/MTLCompiler\0'
    new = (COMPILER_DIRECTORY + '/A7MTL').encode() + b'\0'
    if len(new) > len(old):
        raise ValueError('Private frontend path exceeds native string storage')
    if data.count(old) != 1:
        raise ValueError('Expected exactly one native service frontend path')
    offset = data.index(old)
    data[offset:offset + len(old)] = new.ljust(len(old), b'\0')
    if diagnose_loader:
        diagnose_service_loader(image, data)
    if diagnose_replies:
        diagnose_service_replies(image, data)
    command = next(p for c, p, _ in image.commands if c == 0x1d)
    signature_offset, signature_size = struct.unpack_from('<II', data, command + 8)
    signature = bytes(data[signature_offset:signature_offset + signature_size])
    if jumbo:
        signature = compiler_jumbo_signature(signature)
    data = data[:signature_offset]
    size = len(sign_cache(data, signature, page_shift=12))
    struct.pack_into('<I', data, command + 12, size)
    for c, p, _ in image.commands:
        if c == 0x19 and data[p + 8:p + 24].rstrip(b'\0') == b'__LINKEDIT':
            file_offset = struct.unpack_from('<Q', data, p + 40)[0]
            length = signature_offset + size - file_offset
            struct.pack_into('<Q', data, p + 32, align(length))
            struct.pack_into('<Q', data, p + 48, length)
    destination.write_bytes(data + sign_cache(data, signature, page_shift=12))
    destination.chmod(0o755)


def build_backend(output, framework, branches, core_source, llvm_source, *, move_imageinfo=False, iogpu=False):
    """Build the private G3 backend and its matching LLVM image."""
    core = output / 'core-private'
    llvm = output / 'llvm-private'
    rename_dependency(core_source, core, '/usr/lib/libLLVM.dylib', '@loader_path/A7LLVM')
    rename_dependency(llvm_source, llvm, '/usr/lib/libLLVM.dylib', '@rpath/A7LLVM')
    core_record = sign_plugin(core, framework / 'A7Core', 'org.n51.A7CompilerCore',
        compatibility_dependency='/System/Library/Extensions/AGXMetalA7.bundle/AGXMetalA7Compat.dylib',
        cache_branches=branches, library_aliases={'/usr/lib/libLLVM.dylib': '@loader_path/A7LLVM'},
        move_imageinfo=move_imageinfo)
    image = MachO(llvm)
    data = bytearray(image.data)
    if iogpu:
        # 16H88 cfg-nest computes unsigned min(0, predecessor depths) at
        # +0x4646e4. Take its existing zero return without the read-only scans.
        struct.pack_into('<I', data, 0x464628, branch(0x464628, 0x464668))
    additions, imports, dependencies, branch_record = branches.repair(image, data)
    packed, llvm_record = standalone(image, data, additions=additions,
        extra_bindings=imports, dependencies=dependencies)
    llvm_record['cache_branches'] = branch_record
    target = framework / 'A7LLVM'
    target.write_bytes(packed)
    sign_image(target, 'org.n51.A7LLVM')
    return core_record, llvm_record


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--core', type=Path, default=COMPILER_RESOURCES / 'AGXCompilerCore')
    parser.add_argument('--llvm', type=Path, default=COMPILER_RESOURCES / 'libLLVM.dylib')
    parser.add_argument('--service-info', required=True, type=Path)
    parser.add_argument('--cache', type=Path, help='original donor shared cache for alternate inputs')
    parser.add_argument('--probe', required=True, type=Path)
    parser.add_argument('--diagnostic-probe', type=Path)
    parser.add_argument('--mrm-cache', type=Path)
    parser.add_argument('--mrm-signature', type=Path)
    parser.add_argument('--frontend', type=Path)
    parser.add_argument('--frontend-cache', type=Path, help='original native frontend cache; optional for 16H88')
    parser.add_argument('--service', type=Path)
    parser.add_argument('--diagnose-service-loader', action='store_true')
    parser.add_argument('--diagnose-service-replies', action='store_true')
    parser.add_argument('--diagnose-backend-loader', action='store_true')
    parser.add_argument('--isolate-llvm-weak-symbols', action='store_true')
    parser.add_argument('--frontend-build', choices=('16H88', '17H35'), default='17H35')
    parser.add_argument('--legacy-pipeline-directory', type=Path,
                        help='16H88 GPUCompiler and MTLCompilerHelper extraction candidates')
    parser.add_argument('--legacy-resources', type=Path,
                        help='16H88 GPUCompiler.framework/Libraries/lib/clang/902.3 directory')
    parser.add_argument('--function-request-bridge', type=Path,
                        help='Compiled AGXCompilerRequestBridge for native13 function headers')
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    if args.frontend_build == '16H88' and (args.frontend or args.service):
        args.frontend = args.frontend or COMPILER_RESOURCES / 'MTLCompiler'
        args.legacy_pipeline_directory = args.legacy_pipeline_directory or COMPILER_RESOURCES
        args.legacy_resources = args.legacy_resources or COMPILER_RESOURCES / 'lib/clang/902.3'
    if bool(args.mrm_cache) != bool(args.mrm_signature):
        parser.error('--mrm-cache and --mrm-signature must be supplied together')
    if any((args.frontend, args.frontend_cache, args.service)) and not all(
            (args.frontend, args.service)):
        parser.error('--frontend and --service must be supplied together')
    if args.frontend and args.frontend_build == '17H35' and not args.frontend_cache:
        parser.error('the native frontend requires --frontend-cache')
    if args.frontend and args.frontend_build == '16H88' and not args.isolate_llvm_weak_symbols:
        parser.error('The donor frontend requires --isolate-llvm-weak-symbols')
    if args.legacy_pipeline_directory and not args.legacy_resources:
        parser.error('The donor compiler pipeline requires --legacy-resources')
    if args.legacy_resources and not args.legacy_pipeline_directory:
        parser.error('--legacy-resources requires --legacy-pipeline-directory')
    if args.function_request_bridge and not args.legacy_pipeline_directory:
        parser.error('--function-request-bridge requires the donor compiler pipeline')
    if args.legacy_pipeline_directory and (not args.frontend or args.frontend_build != '16H88'):
        parser.error('--legacy-pipeline-directory requires a 16H88 frontend')
    args.output.mkdir(parents=True, exist_ok=True)
    branches = compiler_branches(args.cache,
        private_libraries=legacy_dependency_aliases() if args.legacy_pipeline_directory else ())
    root = args.output / 'root'
    probe = root / 'usr/local/n51/bin/agx-compiler-probe'
    probe.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(args.probe, probe)
    if args.diagnostic_probe:
        shutil.copy2(args.diagnostic_probe, probe.with_name('agx-compiler-diagnostic'))
    compiler_directory = root / COMPILER_DIRECTORY.lstrip('/')
    framework = compiler_directory
    framework.mkdir(parents=True, exist_ok=True)
    core_record, llvm_record = build_backend(args.output, framework, branches, args.core, args.llvm)
    compiler_images = [framework / 'A7Core', framework / 'A7LLVM']
    pipeline_record = {}
    resource_record = copy_legacy_resources(args.legacy_resources, framework) if args.legacy_resources else {}
    if args.legacy_pipeline_directory:
        for name in LEGACY_LIBRARIES:
            destination = framework / name
            pipeline_record[name] = private_pipeline_library(
                args.legacy_pipeline_directory / name, destination, branches,
                legacy_dependency_aliases())
            compiler_images.append(destination)
    info = plistlib.loads(args.service_info.read_bytes())
    if not args.frontend:
        info['XPCService']['EnvironmentVariables']['DYLD_FRAMEWORK_PATH'] = COMPILER_DIRECTORY
    service = root / 'System/Library/Frameworks/Metal.framework/XPCServices/MTLCompilerService.xpc/Info.plist'
    service.parent.mkdir(parents=True, exist_ok=True)
    service.write_bytes(plistlib.dumps(info, fmt=plistlib.FMT_BINARY))
    if args.mrm_cache:
        cache = plistlib.loads(args.mrm_cache.read_bytes())
        bundles = cache['SystemLibraryTreeState'][
            '/System/Library/Frameworks/Metal.framework/Metal']['_serviceBundles']
        matches = [bundle for bundle in bundles if bundle['_infoPlist'].get(
            'CFBundleIdentifier') == 'com.apple.MTLCompilerService']
        if len(matches) != 1:
            raise ValueError('Expected exactly one cached Metal compiler service')
        if not args.frontend:
            matches[0]['_infoPlist']['XPCService']['EnvironmentVariables'][
                'DYLD_FRAMEWORK_PATH'] = COMPILER_DIRECTORY
        packed = plistlib.dumps(cache, fmt=plistlib.FMT_BINARY, sort_keys=False)
        target = root / 'System/Library/Caches/com.apple.xpc.launchd/mrm.plist'
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(packed)
        target.with_suffix('.plist.sig').write_bytes(
            sign_cache(packed, args.mrm_signature.read_bytes()))
        if args.frontend:
            target.write_bytes(args.mrm_cache.read_bytes())
            target.with_suffix('.plist.sig').write_bytes(args.mrm_signature.read_bytes())
    frontend_record = None
    if args.frontend:
        frontend_cache = args.frontend_cache or (args.cache if args.frontend_build == '16H88' else None)
        frontend_record = private_frontend(args.frontend,
            compiler_directory / 'A7MTL', frontend_cache, args.diagnose_backend_loader,
            args.frontend_build)
        if args.frontend_build == '16H88':
            compiler_images.append(compiler_directory / 'A7MTL')
        redirect_service(args.service, service.parent / 'MTLCompilerService',
            args.diagnose_service_loader, args.diagnose_service_replies,
            jumbo=args.frontend_build == '16H88')
    cache_exports = {str(framework / Path(legacy_dependency_aliases()[library]).name): exports
                     for library, exports in branches.private_exports.items()}
    isolation = isolate_private_llvm(compiler_images, extra_exports=cache_exports) if args.isolate_llvm_weak_symbols else None
    request_bridge = install_function_request_bridge(framework, args.function_request_bridge) if args.function_request_bridge else None
    files = sorted(p for p in root.rglob('*') if p.is_file())
    with tarfile.open(args.output / 'overlay.tar', 'w') as archive:
        for path in files:
            item = archive.gettarinfo(str(path), arcname=str(path.relative_to(root)))
            item.uid = item.gid = 0
            item.uname, item.gname = 'root', 'wheel'
            with path.open('rb') as stream:
                archive.addfile(item, stream)
    sources = [args.core, args.llvm]
    if args.frontend:
        sources += [args.frontend, args.service]
    if args.legacy_pipeline_directory:
        sources += [args.legacy_pipeline_directory / name for name in LEGACY_LIBRARIES]
    if args.legacy_resources:
        sources += sorted(p for p in args.legacy_resources.rglob('*') if p.is_file())
    if args.function_request_bridge:
        sources.append(args.function_request_bridge)
    record = {'source_build': '16H88', 'frontend_build': args.frontend_build,
        'source_sha256': {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in sources},
        'files': {str(p.relative_to(root)): hashlib.sha256(p.read_bytes()).hexdigest() for p in files},
        'core': core_record, 'llvm': llvm_record, 'frontend': frontend_record,
        'llvm_weak_symbol_isolation': isolation,
        'legacy_pipeline': pipeline_record,
        'legacy_resources': resource_record,
        'function_request_bridge': request_bridge,
        'policy': 'Private A7 backend/LLVM; selected private frontend; native iOS 13 Metal/XPC service',
        'runtime_verified': False}
    (args.output / 'manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    print(json.dumps({'files': record['files'], 'runtime_verified': False}, indent=2))


if __name__ == '__main__':
    main()
