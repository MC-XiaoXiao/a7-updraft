"""Pinned host toolchain, SDK tools and compiler wrappers."""
import concurrent.futures
import hashlib
import json
import os
from pathlib import Path
import plistlib
import re
import shutil
import subprocess
import struct
import sys
import tarfile
from project.build import context as build_state


def run(args, cwd=None, log=None, check=True, env=None):
    args = list(map(str, args))
    if log:
        Path(log).parent.mkdir(parents=True, exist_ok=True)
        with open(log, 'a') as out:
            result = subprocess.run(args, cwd=cwd, stdout=out, stderr=out, env=env)
    else:
        result = subprocess.run(args, cwd=cwd, env=env)
    if check and result.returncode:
        if log:
            print('\n'.join(Path(log).read_text(errors='replace').splitlines()[-60:]), file=sys.stderr)
        raise RuntimeError(f'command failed ({result.returncode}): {args[0]}; log={log}')
    return result.returncode


def exec_tool(tool, args):
    loader = build_state.PREFIX / 'libexec/ld.so'
    path = Path(tool)
    with path.open('rb') as stream:
        is_elf = stream.read(4) == b'\x7fELF'
    if loader.exists() and is_elf and path.is_relative_to(build_state.PREFIX):
        libraries = str(build_state.PREFIX / 'lib/glibc') + os.pathsep + str(build_state.PREFIX / 'lib')
        os.execv(str(loader), [str(loader), '--library-path', libraries,
                              '--argv0', str(build_state.BIN / path.name), str(path), *map(str, args)])
    os.execv(str(tool), [str(tool), *map(str, args)])


def host(name):
    # Avoid recursively resolving our own multicall aliases.
    search = os.pathsep.join(p for p in os.environ.get('PATH', '').split(os.pathsep)
                             if Path(p).resolve() != build_state.BIN.resolve())
    found = shutil.which(name, path=search)
    if not found:
        raise RuntimeError(f'missing host dependency: {name}')
    return found


def digest(path):
    with open(path, 'rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest()


def compiler(cxx=False):
    path = build_state.PREFIX / 'libexec/native/clang-real'
    if not path.exists():
        path = build_state.BIN / 'clang-real'
    return str(path) if path.exists() else host('clang++' if cxx else 'clang')


def compiler_resource():
    meta = build_state.PREFIX / 'compiler.json'
    if meta.exists():
        return ['-resource-dir', str(build_state.PREFIX / 'lib/clang' / json.loads(meta.read_text())['resource_version'])]
    return []


def bundle_host_runtime():
    native = build_state.PREFIX / 'libexec/native'
    glibc = build_state.PREFIX / 'lib/glibc'
    native.mkdir(parents=True, exist_ok=True)
    glibc.mkdir(parents=True, exist_ok=True)
    result = subprocess.check_output(['ldd', compiler()], text=True)
    for name, path in re.findall(r'\s+(\S+) => (/\S+) \(', result):
        if name in ('libc.so.6', 'libm.so.6'):
            shutil.copy2(Path(path).resolve(), glibc / name)
    match = re.search(r'(/\S*ld-linux[^\s]*) \(', result)
    if not match:
        raise RuntimeError('cannot locate the host ELF loader')
    shutil.copy2(Path(match[1]).resolve(), build_state.PREFIX / 'libexec/ld.so')
    # Every native executable uses the same multicall dispatcher and bundled
    # loader. Keep glibc out of global LD_LIBRARY_PATH for host shell tools.
    for path in list(build_state.BIN.glob('*')) + [build_state.PREFIX / 'libexec/migcom']:
        if path.is_symlink() or not path.is_file():
            continue
        with path.open('rb') as stream:
            is_elf = stream.read(4) == b'\x7fELF'
        if is_elf:
            path.rename(native / path.name)
            path.symlink_to(os.path.relpath(build_state.SELF, path.parent))


def bundle_compiler():
    """Freeze stage-0 Clang and non-libc ELF dependencies in the prefix."""
    clang = Path(host('clang')).resolve()
    shutil.copy2(clang, build_state.BIN / 'clang-real')
    resource = Path(subprocess.check_output([clang, '-print-resource-dir'], text=True).strip())
    target = build_state.PREFIX / 'lib/clang' / resource.name
    shutil.copytree(resource / 'include', target / 'include', dirs_exist_ok=True)
    exclusions = {'libc.so.6', 'libm.so.6', 'libpthread.so.0', 'libdl.so.2', 'librt.so.1'}
    dependencies = {}
    for executable in [clang, build_state.BIN / 'arm-apple-darwin11-ld', build_state.BIN / 'tcsh']:
        result = subprocess.check_output(['ldd', str(executable)], text=True)
        for name, path in re.findall(r'\s+(\S+) => (/\S+) \(', result):
            if name not in exclusions and not (build_state.PREFIX / 'lib' / name).exists():
                source = Path(path).resolve()
                shutil.copy2(source, build_state.PREFIX / 'lib' / name)
                dependencies[name] = {'origin': str(source), 'sha256': digest(source)}
    metadata = {'compiler_version': subprocess.check_output([clang, '--version'], text=True),
                'compiler_sha256': digest(clang), 'resource_version': resource.name,
                'host': os.uname().machine, 'libraries': dependencies}
    (build_state.PREFIX / 'compiler.json').write_text(json.dumps(metadata, indent=2) + '\n')


def fetch(name, spec):
    cache = build_state.ROOT / 'tools/cache' / spec['archive']
    cache.parent.mkdir(parents=True, exist_ok=True)
    if not cache.exists():
        print(f'Download {name}', flush=True)
        part = cache.with_suffix(cache.suffix + '.part')
        run(['curl', '-fLsS', '--retry', '3', '--connect-timeout', '30', spec['url'], '-o', part])
        part.rename(cache)
    return cache


def unpack(archive, destination):
    if (destination / '.unpacked').exists():
        return
    destination.mkdir(parents=True, exist_ok=True)
    with tarfile.open(archive) as f:
        members = f.getmembers()
        for m in members:
            m.name = m.name.split('/', 1)[-1] if '/' in m.name else ''
        f.extractall(destination, members=[m for m in members if m.name], filter='data')
    (destination / '.unpacked').touch()


def build_xnu_clang(spec, jobs, log):
    """Build the XNU type traits into Clang against the host LLVM libraries."""
    llvm_config = host('llvm-config')
    version = subprocess.check_output([llvm_config, '--version'], text=True).strip()
    patch = build_state.ROOT / 'patches/host/clang-xnu-types.patch'
    traits = build_state.TOOLS / 'compat/clang/XNUTypeTraits.inc'
    output = build_state.XNU_CLANG
    stamp = output.with_suffix('.version')
    patch_id = digest(patch)
    signature = f'{version} {patch_id} {digest(traits)}\n'
    if output.is_file() and stamp.is_file() and stamp.read_text() == signature:
        return

    print(f'Build Clang {version} with XNU type builtins', flush=True)
    source = build_state.DEPS / f'llvm-project-{version}'
    work = build_state.ROOT / 'build/host' / f'clang-{version}'
    clang = source / 'clang'
    sema = clang / 'lib/Sema'
    patched = source / '.patched'
    if not patched.exists() or patched.read_text() != patch_id:
        archive = fetch('LLVM ' + version, {k: v.format(version=version) for k, v in spec.items()})
        source.mkdir(parents=True, exist_ok=True)
        root = f'llvm-project-{version}.src'
        run(['tar', '-xJf', archive, '-C', source, '--strip-components=1',
             '--exclude=*/test', '--exclude=*/unittests', '--exclude=*/docs',
             f'{root}/clang', f'{root}/cmake'], log=log)
        changes = patch.read_text()
        if not (sema / 'SemaTypeTraits.cpp').exists():
            changes = changes.replace('SemaTypeTraits.cpp', 'SemaExprCXX.cpp')
        subprocess.run(['patch', '-p1', '--batch', '--no-backup-if-mismatch'], cwd=clang,
                       input=changes, text=True, check=True)
        patched.write_text(patch_id)
    shutil.copy2(traits, sema / traits.name)
    llvm_dir = subprocess.check_output([llvm_config, '--cmakedir'], text=True).strip()
    # Keep Clang's version string independent of the enclosing project's Git remote.
    env = dict(os.environ, GIT_CEILING_DIRECTORIES=str(source))
    run(['cmake', '-S', clang, '-B', work, '-G', 'Ninja', f'-DLLVM_DIR={llvm_dir}',
         f'-DCMAKE_C_COMPILER={host("clang")}', f'-DCMAKE_CXX_COMPILER={host("clang++")}',
         '-DCMAKE_BUILD_TYPE=Release', '-DCMAKE_CXX_FLAGS_RELEASE=-O1 -DNDEBUG',
         '-DLLVM_INCLUDE_TESTS=OFF', '-DLLVM_INCLUDE_EXAMPLES=OFF', '-DLLVM_INCLUDE_DOCS=OFF',
         '-DCLANG_ENABLE_STATIC_ANALYZER=OFF', '-DCLANG_ENABLE_ARCMT=OFF',
         '-DLLVM_LINK_LLVM_DYLIB=ON', '-DCLANG_LINK_CLANG_DYLIB=OFF', '-DLLVM_USE_LINKER=lld'],
        env=env, log=log)
    run(['cmake', '--build', work, '--target', 'clang', '-j', jobs], env=env, log=log)
    output.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(work / 'bin/clang', output)
    shutil.copytree(work / 'lib/clang', output.parent.parent / 'lib/clang', dirs_exist_ok=True)
    stamp.write_text(signature)


def aliases():
    build_state.BIN.mkdir(parents=True, exist_ok=True)
    for name in ['clang-arm64', 'clang++-arm64', 'xcrun', 'host-cc', 'plutil',
                 'sed', 'install', 'makekdebugevents', 'iig', 'mig']:
        p = build_state.BIN / name
        if not p.exists():
            p.symlink_to(os.path.relpath(build_state.SELF, build_state.BIN))


def bootstrap_python_dependencies(manifest):
    if os.environ.get('A7_SKIP_DYLD_VENV', '').strip().lower() in ('1', 'true', 'yes'):
        return
    for name, spec in manifest.items():
        if 'python_environment' not in spec:
            continue
        environment = build_state.TOOLS / 'venv' / spec['python_environment']
        python = environment / 'bin/python3'
        if not python.exists():
            run([sys.executable, '-m', 'venv', environment])
        installed = environment / '.installed'
        packages = spec.get('python_packages', [])
        stamp = json.dumps({'ref': spec.get('ref'), 'archive': spec.get('archive'), 'packages': packages}) + '\n'
        if not installed.exists() or installed.read_text() != stamp:
            sources = [build_state.DEPS / name] if 'archive' in spec else []
            run([python, '-m', 'pip', 'install', *packages, *sources])
            installed.write_text(stamp)


def bootstrap(jobs):
    manifest = json.loads(build_state.LOCK.read_text())
    llvm = manifest.pop('llvm-project')
    release_dependencies = (build_state.LIBDISPATCH.name, build_state.LIBPLATFORM.name)
    manifest = {name: spec for name, spec in manifest.items()
                if not name.startswith(('libdispatch-', 'libplatform-'))
                or name in release_dependencies}
    def download(item):
        name, spec = item
        return name, fetch(name, spec)
    archives = ((name, spec) for name, spec in manifest.items() if 'archive' in spec)
    results = dict(concurrent.futures.ThreadPoolExecutor(4).map(download, archives))
    for name, archive in results.items():
        unpack(archive, build_state.DEPS / name)
    bootstrap_python_dependencies(manifest)
    aliases()
    env = dict(os.environ, CC=host('clang'), CXX=host('clang++'))
    env['PATH'] = str(build_state.BIN) + os.pathsep + env['PATH']
    env['LD_LIBRARY_PATH'] = str(build_state.PREFIX / 'lib') + os.pathsep + env.get('LD_LIBRARY_PATH', '')
    log = build_state.BUILD / 'logs/bootstrap.log'
    for name in ('unifdef', 'tcsh'):
        if (build_state.BIN / name).exists():
            continue
        source = build_state.DEPS / name
        print(f'Build {name}', flush=True)
        if name == 'unifdef':
            unifdef_spec = manifest['unifdef']
            (source / 'version.sh').write_text(
                f'V="{unifdef_spec["version"]}"\nD="{unifdef_spec["release_date"]}"\n')
            run(['make', f'-j{jobs}', 'unifdef'], cwd=source, log=log, env=env)
            shutil.copy2(source / 'unifdef', build_state.BIN / 'unifdef')
        else:
            if not (source / 'configure').exists():
                run(['autoreconf', '-fi'], cwd=source, log=log, env=env)
            work = build_state.BUILD / 'obj/host/tcsh'
            work.mkdir(parents=True, exist_ok=True)
            run([source / 'configure', f'--prefix={build_state.PREFIX}'], cwd=work, log=log, env=env)
            run(['make', f'-j{jobs}', 'install'], cwd=work, log=log, env=env)
    if not (build_state.PREFIX / 'lib/libdispatch.so').exists():
        print('Build host libdispatch', flush=True)
        work = build_state.BUILD / 'obj/host/libdispatch'
        run(['cmake', '-S', build_state.DEPS / 'host-dispatch', '-B', work, '-G', 'Ninja',
             f'-DCMAKE_INSTALL_PREFIX={build_state.PREFIX}', '-DCMAKE_BUILD_TYPE=Release',
             '-DCMAKE_C_FLAGS=-Wno-error=unused-but-set-global',
             '-DBUILD_SHARED_LIBS=ON', '-DENABLE_TESTING=OFF', '-DBUILD_TESTING=OFF',
             '-DENABLE_SWIFT=OFF', '-DUSE_DTRACE=OFF'], log=log, env=env)
        run(['cmake', '--build', work, '-j', jobs], log=log, env=env)
        run(['cmake', '--install', work], log=log, env=env)
    if not (build_state.BIN / 'arm-apple-darwin11-ld').exists():
        print('Build cctools/ld64', flush=True)
        source = build_state.DEPS / 'cctools-port/cctools'
        work = build_state.BUILD / 'obj/host/cctools'
        work.mkdir(parents=True, exist_ok=True)
        run([source / 'configure', '--target=arm-apple-darwin11', f'--prefix={build_state.PREFIX}',
             f'--with-llvm-config={host("llvm-config")}', f'--with-libdispatch={build_state.PREFIX}',
             f'--with-libblocksruntime={build_state.PREFIX}'], cwd=work, log=log, env=env)
        run(['make', f'-j{jobs}'], cwd=work, log=log, env=env)
        run(['make', 'install'], cwd=work, log=log, env=env)
    migcom = build_state.PREFIX / 'libexec/migcom'
    if not migcom.exists():
        print('Build MIG', flush=True)
        source = build_state.DEPS / 'bootstrap_cmds/migcom.tproj'
        work = build_state.BUILD / 'obj/host/mig'
        work.mkdir(parents=True, exist_ok=True)
        migcom.parent.mkdir(parents=True, exist_ok=True)
        run(['bison', '-y', '-d', '-o', work / 'y.tab.c', source / 'parser.y'], log=log)
        run(['flex', '-o', work / 'lex.yy.c', source / 'lexxer.l'], log=log)
        names = 'error global header mig routine server statement string type user utils'.split()
        mig_version = manifest['bootstrap_cmds']['version']
        run([host('clang'), '-std=gnu11', '-O2', '-D_GNU_SOURCE', '-Ulinux',
             f'-DMIG_VERSION="{mig_version}"', f'-I{source}', f'-I{work}', '-idirafter',
             build_state.DEPS / 'cctools-port/cctools/include/foreign',
             *[source / (n + '.c') for n in names], work / 'y.tab.c', work / 'lex.yy.c',
             '-o', migcom], log=log)
        driver = (source / 'mig.sh').read_text().replace('`/usr/bin/arch`', '`uname -m`')
        (build_state.PREFIX / 'libexec/mig-driver').write_text(driver)
        (build_state.PREFIX / 'libexec/mig-driver').chmod(0o755)
    for name in ('libmacho', 'libstuff'):
        source = build_state.BUILD / f'obj/host/cctools/{name}/.libs/{name}.a'
        if source.exists():
            shutil.copy2(source, build_state.PREFIX / f'lib/{name}.a')
        elif not (build_state.PREFIX / f'lib/{name}.a').exists():
            raise RuntimeError(f'missing host archive: {name}')
    if not (build_state.PREFIX / 'compiler.json').exists():
        bundle_compiler()
    relocate_elf()
    if not (build_state.PREFIX / 'libexec/ld.so').exists():
        bundle_host_runtime()
    if build_state.XNU_CONFIG.get('xnu_type_builtins'):
        build_xnu_clang(llvm, jobs, log)
    print('Toolchain ready', flush=True)


def relocate_elf():
    """Replace install-prefix RUNPATH strings in-place; no patchelf dependency."""
    for path in list(build_state.BIN.glob('*')) + list((build_state.PREFIX / 'lib').glob('*.so*')):
        if path.is_symlink() or not path.is_file():
            continue
        data = bytearray(path.read_bytes())
        if data[:6] != b'\x7fELF\x02\x01':
            continue
        section_offset = struct.unpack_from('<Q', data, 40)[0]
        section_size, count = struct.unpack_from('<HH', data, 58)
        sections = [struct.unpack_from('<IIQQQQIIQQ', data, section_offset + i * section_size)
                    for i in range(count)]
        for sec in sections:
            if sec[1] != 6:  # SHT_DYNAMIC
                continue
            strings = sections[sec[6]][4]
            for offset in range(sec[4], sec[4] + sec[5], 16):
                tag, value_offset = struct.unpack_from('<QQ', data, offset)
                if tag not in (15, 29):  # DT_RPATH / DT_RUNPATH
                    continue
                pos = strings + value_offset
                end = data.index(0, pos)
                value = bytes(data[pos:end])
                if str(build_state.PREFIX).encode() in value:
                    new = b'$ORIGIN/../lib:$ORIGIN:/usr/lib'
                    if len(new) <= len(value):
                        data[pos:end] = new + b'\0' * (len(value) - len(new))
        path.write_bytes(data)


def shim(name, args):
    native = build_state.PREFIX / 'libexec/native' / name
    if native.is_file():
        exec_tool(native, args)
    if name == 'iig':
        from project.build.a7 import generate_iig
        generate_iig(args)
        return
    if name in ('clang-arm64', 'clang++-arm64'):
        new = []
        for arg in args:
            if arg == '-enable-trivial-auto-var-init-zero-knowing-it-will-be-removed-from-clang':
                continue
            if arg == '-fno-branch-target-identification':
                new.append('-mbranch-protection=none')
            elif arg in ('-lcc_kext', '-lfirehose_kernel'):
                new.append(str(build_state.SDK / 'usr/local/lib/kernel' / build_state.TARGET.lower() / ('lib' + arg[2:] + '.a')))
            else:
                new.append(arg)
        modes = ['--driver-mode=g++'] if '++' in name else []
        libraries = os.environ.get('LD_LIBRARY_PATH', '').split(os.pathsep)
        bundled = str(build_state.PREFIX / 'lib')
        if build_state.XNU_CONFIG.get('xnu_type_builtins'):
            # The host LLVM used to link this Clang can be newer than stage 0.
            clang = build_state.XNU_CLANG
            resource = []
            libraries = [path for path in libraries if path and path != bundled]
        else:
            clang = compiler('++' in name)
            resource = compiler_resource()
            libraries.insert(0, bundled)
        os.environ['LD_LIBRARY_PATH'] = os.pathsep.join(libraries)
        exec_tool(clang,
                  [*modes, '-no-canonical-prefixes', f"--target=arm64-apple-ios{build_state.RELEASE['version']}",
                   f'-fuse-ld={build_state.BIN}/arm-apple-darwin11-ld',
                   *resource,
                   *new, '-Wno-unknown-warning-option', '-Wno-unused-command-line-argument',
                   f'-I{build_state.TOOLS}/compat',
                   '-Wno-shadow-header', '-Wno-unsafe-buffer-usage', '-Wno-reserved-identifier',
                   '-Wno-pre-c11-compat', '-Wno-deprecated-non-prototype', '-fheinous-gnu-extensions'])
    if name == 'mig':
        os.environ['MIGCOM'] = str(build_state.PREFIX / 'libexec/migcom')
        os.environ['MIGCC'] = str(build_state.BIN / 'clang-arm64')
        exec_tool(build_state.PREFIX / 'libexec/mig-driver', args)
    if name == 'host-cc':
        base = build_state.DEPS / 'cctools-port/cctools'
        flags = ['-D__DARWIN_UNIX03', '-DHAVE_BCMP', '-DHAVE_BZERO', '-DHAVE_BCOPY',
                 '-DHAVE_INDEX', '-DHAVE_RINDEX', '-D__private_extern__=extern', '-DO_SYMLINK=0',
                 '-include', 'bsd/stdlib.h', '-include', 'bsd/string.h', '-include', 'bsd/unistd.h',
                 f'-I{build_state.TOOLS}/compat', f'-I{base}/include', f'-I{base}/include/foreign']
        if '-c' not in args:
            args += [str(build_state.PREFIX / 'lib/libmacho.a'), str(build_state.PREFIX / 'lib/libstuff.a'),
                     '-lbsd', '-luuid', '-lz', '-ldl']
        os.environ['LD_LIBRARY_PATH'] = str(build_state.PREFIX / 'lib') + os.pathsep + os.environ.get('LD_LIBRARY_PATH', '')
        exec_tool(compiler(), ['-no-canonical-prefixes', *compiler_resource(), *flags, *args])
    if name == 'install':
        exec_tool(host('install'), [a for a in args if a != '-S'])
    if name == 'sed':
        out = subprocess.check_output([host('sed'), *args])
        if any('genassym.o' in a for a in args):
            out = re.sub(rb'\s*DEFINITION__define__(\w+):\s*\.byte\s+(\d+)\s*\n',
                         lambda m: (b'\n#define ' + m[1] + b' ' + bytes([int(m[2])]) + b'\n'
                                    + b'#define ' + m[1] + b'_NUM ' + bytes([int(m[2])]) + b'\n'), out)
        sys.stdout.buffer.write(out)
        return
    if name == 'plutil':
        with open(args[-1], 'rb') as f:
            value = plistlib.load(f)
        if args[0] == '-extract':
            for key in args[1].split('.'):
                value = value[key]
            print(value)
        elif args[0] == '-convert':
            output = args[args.index('-o') + 1] if '-o' in args else args[-1]
            with open(output, 'wb') as f:
                plistlib.dump(value, f, fmt=plistlib.FMT_BINARY)
        elif args[0] != '-lint':
            raise RuntimeError(f'unsupported plutil: {args}')
        return
    if name == 'makekdebugevents':
        events = re.findall(r'^0x([0-9a-fA-F]+)\s+(\S+)', Path(args[0]).read_text(), re.M)
        print('typedef struct { uint32_t id; const char *name; } kd_event_t;\nkd_event_t kd_events[] = {')
        for number, label in sorted(events, key=lambda e: int(e[0], 16)):
            print(f'{{0x{number}, "{label}"}},')
        print('};')
        return
    if name == 'xcrun':
        if args[:1] == ['-sdk']:
            args = args[2:]
        if args == ['-show-sdk-path']:
            print(build_state.SDK)
        elif args == ['-show-sdk-version']:
            print(build_state.RELEASE['sdk'])
        elif args == ['-show-sdk-platform-path']:
            print(build_state.BUILD / 'obj/platform/iPhoneOS.platform')
        elif args[:1] == ['-find']:
            tool = args[1]
            mapped = {'clang': 'clang-arm64', 'cc': 'clang-arm64', 'clang++': 'clang++-arm64',
                      'c++': 'clang++-arm64', 'gm4': 'm4'}
            tool = mapped.get(tool, tool)
            if tool in ('strip', 'lipo', 'libtool', 'nm', 'nmedit', 'otool', 'ctf_insert', 'ranlib'):
                print(build_state.BIN / ('arm-apple-darwin11-' + tool))
            elif tool == 'migcom':
                print(build_state.PREFIX / 'libexec/migcom')
            elif (build_state.BIN / tool).exists():
                print(build_state.BIN / tool)
            elif tool in ('embedded_device_map', 'ctfconvert', 'ctfmerge', 'ctfdump',
                          'codesign_allocate', 'dsymutil', 'docc', 'scan-build'):
                print(host('false'))
            else:
                print(host(tool))
        else:
            raise RuntimeError(f'unsupported xcrun: {args}')
        return
    raise RuntimeError(f'unknown tool alias: {name}')
