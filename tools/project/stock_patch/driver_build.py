"""Board selection and stock-provider kext compilation sharing project.build helpers."""
import plistlib
import shutil

from project.analysis.kernelcache import architecture_libraries, closure
from project.build.drivers import configuration, extract_abi, imported_bindings, select_abi
from project.build.firmware import stage as stage_firmware
from project.build.kext import build_kext, info_plist
from .config import StockConfig, load_config
from .headers import HEADERS, SDK, prepare_headers
from .models import BuiltKext, DriverPlan, write_json

REPLACED_PROVIDERS = ('com.apple.driver.AppleT7000', 'com.apple.driver.AppleT7000PMGR',
                      'com.apple.driver.AppleT7001', 'com.apple.driver.AppleT7001PMGR')


def plan_drivers(config, only=None, skip=False, additions=(), excluded=(), board=None):
    if not isinstance(config, StockConfig):
        config = load_config(board=config)
    names = tuple(name for name in config.drivers if isinstance(name, str))
    selected = names if only is None else tuple(only)
    external = tuple(path for path in config.drivers if not isinstance(path, str))
    excluded = tuple(dict.fromkeys([*REPLACED_PROVIDERS, *excluded]))
    return DriverPlan(board or config.path.stem, () if skip else selected,
                      tuple(n for n in config.mother_drivers if n not in excluded),
                      tuple(external) + tuple(additions), excluded, config.kext_patches)


def add_kext(path, directory):
    root = path if path.is_dir() else path.parent
    if (root / 'Contents/Info.plist').exists():
        root = root / 'Contents'
    plist = root / 'Info.plist'
    info = plistlib.loads(plist.read_bytes())
    bundle = directory / (info['CFBundleIdentifier'] + '.kext')
    bundle.mkdir(exist_ok=True)
    shutil.copyfile(plist, bundle / 'Info.plist')
    if 'CFBundleExecutable' in info:
        name = info['CFBundleExecutable']
        binary = root / 'MacOS' / name if root.name == 'Contents' else root / name
        shutil.copyfile(binary if path.is_dir() else path, bundle / name)
    return BuiltKext(info['CFBundleIdentifier'], bundle, 'injected')


def build_drivers(plan, source, image, directory, jobs=8):
    directory = directory.resolve()
    generated = directory / 'generated'
    generated.mkdir(parents=True, exist_ok=True)
    config = configuration()
    by_name = {entry['name']: entry for entry in config['drivers']}
    entries = []
    for name in plan.rebuilt:
        entry = select_abi(by_name[name], 13)
        info = plistlib.loads(info_plist(entry).read_bytes())
        if info['CFBundleIdentifier'] not in plan.excluded:
            entries.append({**entry, 'info': info})
    providers = {k['CFBundleIdentifier']: k for k in image.kexts if k['CFBundleIdentifier'] not in plan.excluded}
    records, symbol_sets, parts = extract_abi(config, entries, source, source, generated)
    framework = prepare_headers(jobs=jobs) if entries else None
    built, libraries, runtime = [], set(), []
    for entry in entries:
        info = entry['info']
        libs = entry.get('native_libraries', ())
        libraries.update(libs)
        runtime.extend(entry.get('runtime_roots', ()))
        exact = list(libs) if entry.get('match_native_library_versions') else []
        exact.extend(entry.get('additional_native_libraries_by_ios', {}).get('13', ()))
        for name in exact:
            architecture_libraries(info)[name] = providers[name]['CFBundleVersion']
        if 'firmware_component' in entry:
            stage_firmware(entry['firmware_component'], generated)
        bundle, _ = build_kext(entry, config, directory, records.get(entry.get('abi')),
                               framework=framework, info=info, kmod_dir=HEADERS / 'kmod',
                               sdk=SDK, syslibroot=SDK, jobs=jobs)
        built.append(BuiltKext(info['CFBundleIdentifier'], bundle, 'rebuilt'))
        symbols = symbol_sets.get(entry.get('abi'), ())
        if symbols:
            parts.append(imported_bindings([bundle], symbols))
    injected = [add_kext(path, directory) for path in plan.additions]
    built.extend(injected)
    local = {k.bundle: k.path for k in built}
    if len(local) != len(built):
        raise ValueError('duplicate local bundle ID')
    for name, path in local.items():
        providers[name] = plistlib.loads((path / 'Info.plist').read_bytes())
    for kext in injected:
        libraries.update(architecture_libraries(providers[kext.bundle]))
    # Apple split AppleMultitouchDriver out of AppleMultitouchSPI in iOS 13.4.
    native_roots = [n for n in plan.native if not (
        n == 'com.apple.driver.AppleMultitouchDriver'
        and n not in providers and 'com.apple.driver.AppleMultitouchSPI' in providers)]
    selection = closure(providers, [*native_roots, *local, *runtime])
    if selection['missing']:
        raise ValueError(f"missing kext dependencies: {selection['missing']}")
    order = selection['dependency_order']
    (directory / 'kexts.txt').write_text(''.join((local[n].name if n in local else n) + '\n' for n in order))
    bindings = directory / 'native-symbols.txt'
    bindings.write_text(''.join(parts))
    kept = tuple(n for n in order if n not in local)
    report = dict(plan=plan, directory=directory, built=tuple(built), kept=kept,
                  libraries=tuple(sorted(libraries)), bindings=bindings)
    write_json(directory / 'drivers-manifest.json', report)
    return report
