"""Compile and link a kernel extension from its local Build.json."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import plistlib
import re
import shutil
import subprocess
import sys

from project import ROOT
from project.abi.relink import relink_binary
from project.build import context


def _run_logged(cmd, log_path: Path, *, append: bool = False) -> None:
    offset = log_path.stat().st_size if append and log_path.exists() else 0
    with log_path.open('ab' if append else 'wb') as log:
        result = subprocess.run(cmd, stdout=log, stderr=subprocess.STDOUT)
    if result.returncode != 0:
        output = log_path.read_bytes()[offset:].decode('utf-8', errors='replace').strip()
        if output:
            sys.stderr.write(output + '\n')
            sys.stderr.flush()
        raise subprocess.CalledProcessError(result.returncode, cmd)


def validate_virtual_counts(log: Path, expected: dict[str, int]) -> None:
    """Reject a header/provider ABI mismatch before producing a boot image."""
    dump = log.read_text()
    for name, count in expected.items():
        blocks = re.findall(r"^Vtable for '" + re.escape(name) + r"' \(\d+ entries\)\.\n(.*?)(?=\n\n)",
                            dump, re.MULTILINE | re.DOTALL)
        if not blocks:
            raise ValueError(f"compiler did not report the {name} vtable")
        for block in blocks:
            entries = re.findall(r"^\s*\d+ \| (.*)$", block, re.MULTILINE)
            # Provider class records describe the primary address point.
            # Multiple inheritance adds separate secondary tables, which
            # must not be counted as new primary virtual methods.
            methods = []
            for entry in entries:
                if entry.startswith("offset_to_top") and methods:
                    break
                if not (entry.startswith(("offset_to_top", "vcall_offset", "vbase_offset"))
                        or entry.endswith(" RTTI")):
                    methods.append(entry)
            if len(methods) != count:
                raise ValueError(f"{name} virtual count differs: compiler {len(methods)}, selected provider {count}")


def kmod_units(info, objects, kmod_dir: Path | None = None):
    startup = objects / 'kmod_info.c'
    startup.write_text(
        '#include <mach/mach_types.h>\n'
        'extern kern_return_t _start(kmod_info_t *, void *);\n'
        'extern kern_return_t _stop(kmod_info_t *, void *);\n'
        'static kern_return_t module_stop(kmod_info_t *a, void *b) { return KERN_FAILURE; }\n'
        f'KMOD_EXPLICIT_DECL({info["CFBundleIdentifier"]}, "{info["CFBundleVersion"]}", _start, _stop)\n'
        '__private_extern__ kmod_start_func_t *_realmain = 0;\n'
        '__private_extern__ kmod_stop_func_t *_antimain = module_stop;\n'
        '__private_extern__ int _kext_apple_cc = __APPLE_CC__;\n')
    base = kmod_dir or (context.SRC / 'libkern/kmod')
    return [startup, base / 'c_start.c', base / 'c_stop.c']


def _for_ios(entry, key, default=None):
    variants = entry.get(key + '_by_ios')
    if variants:
        major = context.RELEASE['version'].split('.')[0]
        if major in variants:
            return variants[major]
    return entry.get(key, default)


def info_plist(entry):
    return entry['source'] / _for_ios(entry, 'info_plist', 'Info.plist')


def build_kext(entry, config, directory, abi, *, framework: Path | None = None,
               info: dict | None = None, kmod_dir: Path | None = None,
               sdk: Path | None = None, syslibroot: Path | None = None, jobs: int = 1):
    plist = info_plist(entry)
    plist_data = info if info is not None else plistlib.loads(plist.read_bytes())
    executable = plist_data['CFBundleName'] if entry.get('codeless') else plist_data['CFBundleExecutable']
    bundle = directory / (executable + '.kext')
    if entry.get('codeless'):
        bundle.mkdir(exist_ok=True)
        if info is not None:
            (bundle / 'Info.plist').write_bytes(plistlib.dumps(plist_data, sort_keys=False))
        else:
            shutil.copyfile(plist, bundle / 'Info.plist')
        return bundle, [plist]

    profile = config['profiles'][entry.get('profile', 'kext')]
    source = entry['source']
    objects = directory / 'obj' / executable
    objects.mkdir(parents=True, exist_ok=True)
    kernel_fw = framework or (context.BUILD / 'headers/System/Library/Frameworks/Kernel.framework/Versions/A')
    sdk_path = sdk or context.SDK_SOURCE
    paths = dict(root=ROOT, xnu=context.SRC, sdk=sdk_path, headers=kernel_fw / 'Headers',
                 private_headers=kernel_fw / 'PrivateHeaders', generated=directory / 'generated',
                 source=source, output=directory, objects=objects)
    units = [unit if isinstance(unit, dict) else {'source': unit} for unit in _for_ios(entry, 'source_units')]
    if profile['generate_kmod']:
        units.extend({'source': path} for path in kmod_units(plist_data, objects, kmod_dir))
    generated_sources = abi.get('generated_sources', {}) if abi else {}

    def compile_asm(path):
        compiler = context.BIN / 'clang-arm64'
        flags = [flag.format(**paths) for flag in profile['flags']]
        obj = Path(profile['object'].format(**paths, stem=path.stem, unit=path.name))
        unit_log = objects / (path.name + '.log')
        _run_logged([compiler, *flags, '-c', path, '-o', obj], unit_log)
        return path, obj, unit_log

    def compile_unit(unit):
        if 'binary' in unit:
            path = source / unit['binary']
            if unit['binary'] in generated_sources:
                path = directory / 'generated' / generated_sources[unit['binary']]
            obj = Path(profile['object'].format(**paths, stem=path.stem, unit=path.name))
            unit_log = objects / (path.name + '.log')
            vtable_asm = objects / (path.name + '.vtables.S')
            extra_bindings = abi.setdefault('bindings', {}) if abi is not None else {}
            _, emitted_vtables = relink_binary(
                path, obj, abi or {}, vtable_asm_out=vtable_asm, extra_bindings=extra_bindings
            )
            unit_log.write_text('')
            items = []
            if emitted_vtables is not None:
                items.append(compile_asm(emitted_vtables))
            items.append((path, obj, unit_log))
            return items
        path = source / unit['source']
        if unit['source'] in generated_sources:
            path = directory / 'generated' / generated_sources[unit['source']]
        cpp = path.suffix in ('.cpp', '.cc', '.cxx')
        compiler = context.BIN / ('clang++-arm64' if cpp else 'clang-arm64')
        flags = list(profile['flags'])
        if path.suffix != '.S':
            flags.extend(profile['cxx' if cpp else 'c'])
        for option in unit.get('options', []):
            flags.extend(config['options'][option])
        flags.extend(_for_ios(entry, 'cflags', []))
        flags.extend(unit.get('cflags', []))
        flags = [flag.format(**paths) for flag in flags]
        includes = unit.get('include_dirs', profile.get('include_dirs', []))
        for include in [*entry.get('include_dirs', []), *includes]:
            flags.extend(['-I', (source / include.format(**paths)).resolve()])
        obj = Path(profile['object'].format(**paths, stem=path.stem, unit=path.name))
        unit_log = objects / (path.name + '.log')
        _run_logged([compiler, *flags, '-c', path, '-o', obj], unit_log)
        return [(path, obj, unit_log)]

    if jobs > 1:
        with ThreadPoolExecutor(jobs) as pool:
            nested = list(pool.map(compile_unit, units))
    else:
        nested = [compile_unit(unit) for unit in units]
    products = [item for group in nested for item in group]

    log_path = objects / 'build.log'
    log_path.write_bytes(b''.join(unit_log.read_bytes() for _, _, unit_log in products))
    linked = [obj for _, obj, _ in products]
    files = [item for path, obj, _ in products for item in (path, obj)]
    bundle.mkdir(exist_ok=True)
    binary = bundle / executable
    ldflags = [flag.format(**paths) for flag in entry.get('ldflags', [])]
    link_cmd = [context.BIN / 'arm-apple-darwin11-ld', '-arch', 'arm64']
    if syslibroot is not None:
        link_cmd.extend(['-syslibroot', syslibroot])
    link_cmd.extend(['-kext', '-undefined', 'dynamic_lookup', *ldflags, '-o', binary, *linked])
    _run_logged(link_cmd, log_path, append=True)
    if entry.get('vtable_checks'):
        checks = {name: abi['classes'][parent]['virtual_count'] for name, parent in entry['vtable_checks'].items()}
        validate_virtual_counts(log_path, checks)
    if info is not None:
        (bundle / 'Info.plist').write_bytes(plistlib.dumps(plist_data, sort_keys=False))
    else:
        shutil.copyfile(plist, bundle / 'Info.plist')
    return bundle, [*files, binary, plist]
