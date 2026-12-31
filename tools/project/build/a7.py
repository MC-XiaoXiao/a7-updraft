"""Build the selected XNU release for S5L8960X on Linux."""
import argparse
import hashlib
import inspect
import json
import os
from pathlib import Path
import re
import shlex
import shutil
import struct
import subprocess

from project.build import context as state
from project.build import cache, kernel, native


def _strip_tbd_undefineds(sdk: Path) -> None:
    """Strip TAPI v3 undefineds sections so ld64.lld does not bind imports to them."""
    for path in sdk.rglob('*.tbd'):
        if path.is_symlink():
            continue
        text = path.read_text(errors='ignore')
        updated = re.sub(r'\nundefineds:\n(?:[ \t].*\n)*', '\n', text)
        if updated != text:
            path.write_text(updated)


def bootstrap(jobs):
    native.aliases()
    native.bootstrap(jobs)
    platform = state.PLATFORM_DIR
    sources = json.loads((platform / 'sources.json').read_text())
    iig = state.DEPS / f"iig-port-{sources['iig']['commit'][:12]}"
    for name, source, destination in (
        ('sdk', state.RELEASE['sdk_source'], state.DEPS / 'ios-sdks'),
        ('iig', sources['iig'], iig),
    ):
        if name == 'sdk' and state.SDK_SOURCE.is_dir():
            _strip_tbd_undefineds(state.SDK_SOURCE)
            continue
        if not destination.exists():
            native.run(['git', 'clone', '--filter=blob:none', '--no-checkout',
                        source['repository'], destination])
        if name == 'sdk':
            native.run(['git', '-C', destination, 'sparse-checkout', 'set', source['directory']])
        native.run(['git', '-C', destination, 'checkout', source['commit']])
        if name == 'sdk':
            sdk = state.SDK_SOURCE
            sdk.parent.mkdir(parents=True, exist_ok=True)
            native.run(['cp', '-a', '--reflink=auto', destination / source['directory'], sdk])
            _strip_tbd_undefineds(sdk)
    iig_bin = state.PREFIX / 'libexec/iig-6153'
    if not iig_bin.is_file() or iig_bin.stat().st_mtime < (iig / 'iig.cpp').stat().st_mtime:
        flags = shlex.split(subprocess.check_output(['llvm-config', '--cxxflags', '--ldflags'], text=True))
        native.run([native.host('clang++'), *flags, '-std=c++17', '-O2', iig / 'iig.cpp',
                    '-lclang', '-o', iig_bin])
    cache.build_patcher(jobs, state.BUILD / 'logs/bootstrap.log')
    kernel.ensure_source()


def generate_iig(args):
    """Generate the selected release's IORPC messages."""
    args = list(args)
    while '-arch' in args:
        index = args.index('-arch')
        del args[index:index + 2]
    if '--' not in args:
        args.append('--')
    start = args.index('--') + 1
    clang_args = args[start:]
    if not any(arg.startswith('--target=') for arg in clang_args):
        args.append('--target=arm64-apple-darwin')
    if not any(arg == '-resource-dir' or arg.startswith('-resource-dir=') for arg in clang_args):
        args.extend(native.compiler_resource())
    outputs = [Path(args[args.index(key) + 1]) for key in ('--header', '--impl') if key in args]
    for path in outputs:
        path.parent.mkdir(parents=True, exist_ok=True)
    native.run([state.PREFIX / 'libexec/iig-6153', *args])
    if state.XNU_CONFIG.get('driverkit_kernel_content'):
        return
    for path in outputs:
        text = path.read_text()
        # iig-port models the newer kernelContent optimization. These releases
        # locate the content after the Mach descriptors.
        text = re.sub(r'struct (\w+_(?:Msg|Rpl))\n\{.*?\n\};\n(?=struct \1_With_Content)',
                      '', text, flags=re.S)
        text = text.replace('_With_Content', '')
        text = re.sub(r'^.*const struct \w+_Msg_Content \* kernelContent;\n', '', text, flags=re.M)
        text = re.sub(r', \.kernelContent = &buf\.msg\.content\.__hdr', '', text)
        text = re.sub(r'^    rpc\.kernelContent = &msg->content\.__hdr;\n', '', text, flags=re.M)
        text = re.sub(r'(const (\w+_Msg_Content) \* messageContent = )rpc.kernelContent;',
                      r'\1&message->content;', text)
        text = text.replace('rpc.rpc.kernelContent', 'IORPCMessageFromMach(rpc.rpc.reply, false)')
        text = text.replace('rpc.kernelContent', 'IORPCMessageFromMach(rpc.message, false)')
        if not state.XNU_CONFIG.get('driverkit_legacy_osaction', False):
            path.write_text(text)
            continue
        # DriverKit 19 has a single OSAction class and a five-argument
        # factory. Type-specific action subclasses arrived in DriverKit 20.
        def action_factory(match):
            body = match.group(0)
            ids = re.search(r'CreateWithTypeName\(this,\s*(\w+),\s*(\w+),', body)
            if ids is None:
                return body
            return (body[:body.index('{')] + '{\n'
                    f'    return OSAction::Create(this, {ids[1]}, {ids[2]}, referenceSize, action);\n'
                    '}')
        text = re.sub(r'kern_return_t\n\w+::CreateAction\w+\([^)]*\)\n\{.*?\n\}',
                      action_factory, text, flags=re.S)
        text = re.sub(r'OSTypeID\(OSAction_\w+\)', 'OSTypeID(OSAction)', text)
        path.write_text(text)


def configure(workspace):
    # Child tool wrappers must not inherit an Android board's SDK selection.
    os.environ.pop('XNU_PROJECT_CONFIG', None)
    os.environ.pop('XNU_KERNEL_SDK', None)
    state.activate(os.environ.get('A7_IOS_TARGET') or state.RELEASE['version'], workspace=workspace)
    os.environ.update(XNU_MACHINE_CONFIG=state.TARGET, XNU_KERNEL_SDK=str(state.SDK))


def make(target, jobs, log, extra=()):
    env = dict(os.environ)
    env['PATH'] = str(state.BIN) + os.pathsep + env['PATH']
    env['LD_LIBRARY_PATH'] = str(state.PREFIX / 'lib') + os.pathsep + env.get('LD_LIBRARY_PATH', '')
    native.run(['make', '-C', state.SRC, f'-j{jobs}', target,
                *kernel.make_args(jobs), *extra], log=log, env=env)


def prepare(jobs):
    kernel.ensure_source()
    sdk = state.SDK_SOURCE
    if not sdk.exists():
        raise RuntimeError(f'Missing {sdk}. Run project.sh bootstrap for the selected iOS version.')
    native.aliases()
    state.SDK.parent.mkdir(parents=True, exist_ok=True)
    if state.XNU_CONFIG.get('xnu_type_builtins'):
        # XNU tracks the wrapper command in its flags files, not the compiler
        # behind it. Invalidate objects when the compiler changes in place.
        version = state.XNU_CLANG.with_suffix('.version').read_text()
        stamp = state.BUILD / '.clang-version'
        if not stamp.exists() or stamp.read_text() != version:
            for flags in state.CONFIG.rglob('.*FLAGS'):
                if flags.name in {'.CFLAGS', '.CXXFLAGS', '.SFLAGS'}:
                    flags.touch()
            stamp.write_text(version)
    signature = (hashlib.sha256(inspect.getsource(generate_iig).encode()).hexdigest()
                 + native.digest(state.PREFIX / 'libexec/iig-6153'))
    stamp = state.BUILD / '.iig-signature'
    if not stamp.exists() or stamp.read_text() != signature:
        for directory in (state.CONFIG / 'iokit/DriverKit', state.CONFIG / 'iokit/DEVELOPMENT/DriverKit'):
            for header in directory.glob('*.h'):
                header.unlink()
        stamp.write_text(signature)
    if not state.SDK.exists():
        native.run(['cp', '-a', '--reflink=auto', sdk.resolve(), state.SDK])
    include = state.SDK / 'usr/local/include'
    include.mkdir(parents=True, exist_ok=True)
    shutil.copytree(sdk / 'usr/include/os', include / 'os', dirs_exist_ok=True)
    platform = state.LIBPLATFORM
    dispatch = state.LIBDISPATCH
    for source in (platform / 'include/os', platform / 'private/os', dispatch / 'os'):
        shutil.copytree(source, include / 'os', dirs_exist_ok=True)
    (include / 'kernel/os').mkdir(parents=True, exist_ok=True)
    shutil.copy2(dispatch / 'os/firehose_buffer_private.h', include / 'kernel/os')
    libexec = state.SDK / 'usr/local/libexec'
    libexec.mkdir(parents=True, exist_ok=True)
    availability = state.DEPS / 'AvailabilityVersions/availability'
    av_version = json.loads(state.LOCK.read_text())['AvailabilityVersions']['version']
    native.run([native.host('python3'), availability, '--av_version', av_version,
                '--preprocess', availability, libexec / 'availability.pl'])
    (libexec / 'availability.pl').chmod(0o755)
    (state.BUILD / 'obj/platform/iPhoneOS.platform').mkdir(parents=True, exist_ok=True)
    make('installhdrs', jobs, state.BUILD / 'logs/headers.log',
         [f'DSTROOT={state.BUILD}/headers'])
    native.run(['cp', '-a', '--remove-destination', '--reflink=auto',
                str(state.BUILD / 'headers') + '/.', state.SDK])
    (state.BUILD / 'headers/.installed').write_text('\n')


def ensure_headers(jobs):
    root = state.BUILD / 'headers/System/Library/Frameworks/Kernel.framework/Versions/A'
    headers = root / 'Headers'
    private = root / 'PrivateHeaders'
    complete_tree = (headers / 'mach/mach_types.h').is_file() and (private / 'kern/task.h').is_file()
    ready = headers.is_dir() and private.is_dir() and ((state.BUILD / 'headers/.installed').is_file() or complete_tree)
    if not ready:
        configure(state.BUILD)
        prepare(jobs)


def runtime():
    work = state.BUILD / 'obj/runtime'
    library = state.SDK / 'usr/local/lib/kernel' / state.TARGET.lower()
    work.mkdir(parents=True, exist_ok=True)
    library.mkdir(parents=True, exist_ok=True)
    common = [*state.XNU_CONFIG['runtime_cflags'], '-isysroot', state.SDK]
    objects = []
    builtins = state.DEPS / 'compiler-rt/lib/builtins'
    names = 'udivti3 divti3 umodti3 modti3 udivmodti4 multi3 ashlti3 ashrti3 lshrti3 clzti2 clzdi2 ctzti2 ctzdi2 ucmpti2 cmpti2 muloti4'
    log = state.BUILD / 'logs/runtime.log'
    for name in names.split():
        output = work / (name + '.o')
        native.run([state.BIN / 'clang-arm64', '-c', builtins / (name + '.c'),
                    '-o', output, *common], log=log)
        objects.append(output)
    # Keep the real LLVM raw-profile buffer writer used by OSKext. Its
    # six-pointer ABI matches 6153. Internalize and optimize the three public
    # compiler-rt units so userland file I/O and section discovery are omitted.
    profile = state.DEPS / 'compiler-rt/lib/profile'
    bitcode = []
    for name in ('InstrProfilingBuffer', 'InstrProfilingWriter', 'InstrProfiling'):
        output = work / (name + '.bc')
        native.run([state.BIN / 'clang-arm64', '-emit-llvm', '-c', profile / (name + '.c'),
                    '-o', output, *common], log=log)
        bitcode.append(output)
    linked, optimized = work / 'profile.bc', work / 'profile-kernel.bc'
    native.run(['llvm-link', *bitcode, '-o', linked], log=log)
    native.run(['opt', '-passes=internalize,ipsccp,globalopt,inline,globaldce',
                '-internalize-public-api-list=__llvm_profile_get_size_for_buffer_internal,__llvm_profile_write_buffer_internal',
                linked, '-o', optimized], log=log)
    output = work / 'profile.o'
    native.run([state.BIN / 'clang-arm64', '-c', optimized, '-o', output, *common], log=log)
    objects.append(output)
    native.run([state.BIN / 'arm-apple-darwin11-libtool', '-static',
                '-o', library / 'libcc_kext.a', *objects], log=log)
    dispatch = state.LIBDISPATCH
    flags = ['-nostdlibinc', '-DKERNEL', '-DPRIVATE', '-DKERNEL_PRIVATE', '-DXNU_KERNEL_PRIVATE',
             '-D__MACHO__=1', '-D__API__=v2', '-D__MACH30__', f'-DARM64_BOARD_CONFIG_{state.TARGET}',
             '-DARM64', '-D__ARM64__', '-DLP64', '-D__ARM_ARCH__=8', '-DDISPATCH_USE_DTRACE=0',
             '-DOS_ATOMIC_CONFIG_MEMORY_ORDER_DEPENDENCY=1',
             f'-I{dispatch}', f'-I{dispatch}/private', f'-I{dispatch}/src/firehose', f'-I{state.SRC}/EXTERNAL_HEADERS',
             f'-I{state.SDK}/usr/local/include/kernel', f'-I{state.SDK}/usr/local/include',
             f'-I{state.SDK}/usr/local/include/os',
             f'-I{state.OBJ}/EXPORT_HDRS/libkern/firehose']
    for name in ('bsd', 'osfmk', 'libkern', 'iokit', 'pexpert', 'libsa', 'security', 'san'):
        flags.append(f'-I{state.OBJ}/EXPORT_HDRS/{name}')
    prepend = state.XNU_CONFIG.get('firehose_prepend_includes', ())
    if prepend:
        flags = [*(f'-I{state.OBJ}/EXPORT_HDRS/{name}' for name in prepend), *flags]
    output = work / 'firehose.o'
    native.run([state.BIN / 'clang-arm64', '-c', dispatch / 'src/firehose/firehose_buffer.c',
                '-o', output, *common, *flags], log=log)
    native.run([state.BIN / 'arm-apple-darwin11-libtool', '-static',
                '-o', library / 'libfirehose_kernel.a', output], log=log)


def packed_version(version):
    components = [int(number) for number in version.split('.')]
    major, minor, patch = (components + [0, 0])[:3]
    return major << 16 | minor << 8 | patch


def verify():
    release = state.RELEASE
    spec = state.XNU_CONFIG['verify']
    expected_deployment = packed_version(release['version'])
    expected_sdk = packed_version(release['sdk'])
    expected = {**spec.get('platform_macros', {}), **spec.get('extra_platform_macros', {})}
    if (state.BIN / 'clang-arm64').exists() and (state.SRC / 'osfmk').is_dir():
        macros = subprocess.check_output([
            state.BIN / 'clang-arm64', '-dM', '-E', '-x', 'c', '-',
            f'-DARM64_BOARD_CONFIG_{state.TARGET}', '-DKERNEL', '-DXNU_KERNEL_PRIVATE',
            *[f'-I{state.SRC}/{directory}' for directory in ('osfmk', 'pexpert', 'bsd', 'EXTERNAL_HEADERS')],
            '-include', 'arm64/proc_reg.h'], input='', text=True)
        definitions = dict(re.findall(r'^#define (\w+)[ \t]*([^\n]*)$', macros, re.M))
        forbidden_macros = set(spec.get('forbidden_macros', ())) | set(spec.get('extra_forbidden_macros', ()))
        assert forbidden_macros.isdisjoint(definitions)
        assert all(definitions.get(key) == value for key, value in expected.items())
        assert set(spec.get('defined_macros', ())) <= definitions.keys()
    else:
        definitions = expected
    results = []
    for suffix in ('', '.unstripped'):
        path = state.BUILD / 'output' / (state.KERNEL_FILE + suffix)
        data = path.read_bytes()
        magic, cpu, subtype, kind, count, size, flags, _ = struct.unpack_from('<8I', data)
        assert (magic, cpu, subtype, kind) == (0xfeedfacf, 0x100000c, 0, 2)
        offset, entry, deployment, sdk, undefined = 32, None, None, None, []
        executable = bytearray()
        names = {}
        for _ in range(count):
            command, length = struct.unpack_from('<II', data, offset)
            if command == 0x19:
                segment, vmaddr, vmsize, fileoff, filesize = struct.unpack_from('<16s4Q', data, offset + 8)
                if segment.rstrip(b'\0') == b'__TEXT_EXEC':
                    executable.extend(data[fileoff:fileoff + filesize])
            if command == 0x25:
                deployment, sdk = struct.unpack_from('<II', data, offset + 8)
            elif command == 0x32:
                platform, deployment, sdk = struct.unpack_from('<III', data, offset + 8)
                assert platform == 2
            elif command == 5:
                entry = struct.unpack_from('<Q', data, offset + 16 + 32 * 8)[0]
            elif command == 2:
                symoff, nsyms, stroff, strsize = struct.unpack_from('<4I', data, offset + 8)
                for index in range(nsyms):
                    string, stype, section, desc, value = struct.unpack_from('<IBBHQ', data, symoff + 16 * index)
                    if string and stype & 0xe0 == 0 and stype & 0x0e == 0x0e:
                        end = data.index(0, stroff + string, stroff + strsize)
                        names[data[stroff + string:end].decode()] = value
                    if stype & 0xe0 == 0 and stype & 0x0e == 0 and stype & 1:
                        end = data.index(0, stroff + string, stroff + strsize)
                        undefined.append(data[stroff + string:end].decode())
            assert command not in (0xc, 0x18, 0x80000018)
            offset += length
        assert (deployment, sdk) == (expected_deployment, expected_sdk), (path, deployment, sdk)
        assert entry and not undefined and flags & 1
        assert f"Darwin Kernel Version {release['darwin']}".encode() in data
        assert f"xnu-{release['xnu']}".encode() in data
        # Screen checkpoints are linked into the real image, not merely built
        # as an unused object. This is static validation, not display proof.
        for marker in spec.get('required_markers', ()):
            assert marker.encode() in data, marker
        if 'entry_stripe_hex' in spec:
            assert bytes.fromhex(spec['entry_stripe_hex']) in executable
        # USB belongs to its optional kext, never to the base kernel.
        for marker in spec.get('forbidden_markers', ()):
            assert marker.encode() not in data, marker
        # Cyclone's HID1 erratum workaround must survive compilation.
        assert bytes.fromhex(spec['hid1_workaround_hex']) in executable
        forbidden = []
        # These four RAWPMU registers are present on Typhoon, absent on Cyclone.
        for position in range(0, len(executable) - 3, 4):
            instruction = struct.unpack_from('<I', executable, position)[0]
            for crm in (12, 13, 14, 15):
                register = (3 << 19) | (2 << 16) | (15 << 12) | (crm << 8)
                if instruction & 0xffdfffe0 == 0xd5000000 | register:
                    forbidden.append(position)
        assert not forbidden
        if suffix:
            assert set(spec.get('forbidden_symbols', ())).isdisjoint(names)
            required = set(spec.get('required_symbols', ())) | set(spec.get('extra_required_symbols', ()))
            assert required <= names.keys(), sorted(required - names.keys())
        results.append(dict(file=path.name, bytes=len(data), sha256=native.digest(path),
                            entry=hex(entry), undefined_symbols=undefined,
                            macho_deployment=hex(deployment), macho_sdk=hex(sdk),
                            cyclone_hid1_workaround=True, unsupported_rawpmu_accesses=0))
    driverkit = release['darwin'].split('.')[0]
    report = dict(xnu=release['xnu'], reference=spec['reference'], architecture='arm64',
                  config=state.CONFIG.name, deployment=release['version'], sdk=release['sdk'],
                  ios_build=release['build'], darwin=release['darwin'],
                  hardware_page_size=1 << int(definitions['ARM_PGSHIFT']),
                  platform_macros=expected, kernels=results, hardware_boot_verified=False,
                  scheduler='clutch', thread_groups=True,
                  driverkit_generator=f"Nyktis/iig-port, adapted to DriverKit {driverkit}; not validated on hardware")
    report.update(spec.get('report_extras', {}))
    output = state.BUILD / 'output' / f'verification-{state.TARGET.lower()}.json'
    output.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report, indent=2))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('command', choices=['bootstrap', 'build', 'verify'])
    parser.add_argument('-j', '--jobs', type=int, default=state.JOBS)
    parser.add_argument('--workspace', type=Path, default=state.BUILD)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('jobs must be positive')
    configure(args.workspace)
    if args.command == 'bootstrap':
        bootstrap(args.jobs)
        return
    if args.command == 'build':
        prepare(args.jobs)
        runtime()
        make('build', args.jobs, state.BUILD / 'kernel-s5l8960x.log')
        output = state.BUILD / 'output'
        output.mkdir(parents=True, exist_ok=True)
        for suffix in ('', '.unstripped'):
            shutil.copy2(state.CONFIG / (state.KERNEL_FILE + suffix), output)
        from project.build.prebuilt import kernel_sources_digest
        origin = {
            'origin': 'local',
            'kernel_sha256': native.digest(output / state.KERNEL_FILE),
            'kernel_unstripped_sha256': native.digest(output / (state.KERNEL_FILE + '.unstripped')),
            'kernel_sources_sha256': kernel_sources_digest(state.RELEASE['version']),
        }
        (output / 'kernel-origin.json').write_text(json.dumps(origin, indent=2) + '\n')
    verify()


if __name__ == '__main__':
    main()
