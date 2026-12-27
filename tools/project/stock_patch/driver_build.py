"""Board selection and stock-provider kext compilation sharing project.build helpers."""
import plistlib
import shutil

from project.analysis.kernelcache import architecture_libraries, architecture_property, closure
from project.build import context
from project.build.drivers import compile_kexts, configuration
from project.build.kext import info_plist
from project.build.releases import ios_abi_major
from .config import StockConfig, load_config
from .headers import headers_dir, prepare_headers
from .identify import identity
from .models import BuiltKext, DriverPlan, write_json

# Apple split AppleMultitouchDriver out of AppleMultitouchSPI in iOS 13.4.
NATIVE_ROOT_FALLBACKS = {'com.apple.driver.AppleMultitouchDriver': 'com.apple.driver.AppleMultitouchSPI'}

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
    providers = {k['CFBundleIdentifier']: k for k in image.kexts if k['CFBundleIdentifier'] not in plan.excluded}
    entries = {plistlib.loads(info_plist(entry).read_bytes())['CFBundleIdentifier']: entry
               for entry in configuration()['drivers'] if entry['name'] in plan.rebuilt}
    framework = prepare_headers(jobs=jobs) if entries.keys() - set(plan.excluded) else None
    ios_major = ios_abi_major(identity(image)[0])
    bundles, symbols, _ = compile_kexts(
        source, source, directory, list(plan.rebuilt), jobs=jobs, ios_major=ios_major,
        excluded=plan.excluded, providers=providers, framework=framework,
        kmod_dir=headers_dir() / 'kmod', sdk=context.SDK_SOURCE, syslibroot=context.SDK_SOURCE)
    built, libraries, runtime = [], set(), []
    for bundle in bundles:
        identifier = plistlib.loads((bundle / 'Info.plist').read_bytes())['CFBundleIdentifier']
        entry = entries[identifier]
        libraries.update(entry.get('native_libraries', ()))
        runtime.extend(entry.get('runtime_roots', ()))
        built.append(BuiltKext(identifier, bundle, 'rebuilt'))
    injected = [add_kext(path, directory) for path in plan.additions]
    built.extend(injected)
    local = {k.bundle: k.path for k in built}
    if len(local) != len(built):
        raise ValueError('duplicate local bundle ID')
    for name, path in local.items():
        providers[name] = plistlib.loads((path / 'Info.plist').read_bytes())
    for kext in injected:
        libraries.update(architecture_libraries(providers[kext.bundle]))
    native_roots = [n for n in plan.native if n in providers or NATIVE_ROOT_FALLBACKS.get(n) not in providers]
    selection = closure(providers, [*native_roots, *local, *runtime])
    if selection['missing']:
        raise ValueError(f"missing kext dependencies: {selection['missing']}")
    order = selection['dependency_order']
    (directory / 'kexts.txt').write_text(''.join((local[n].name if n in local else n) + '\n' for n in order))
    exposed = [name for name in sorted(libraries)
               if name not in local and architecture_property(providers[name], 'OSBundleCompatibleVersion') is None]
    (directory / 'native-libraries.txt').write_text(''.join(name + '\n' for name in exposed))
    bindings = directory / 'native-symbols.txt'
    bindings.write_text(symbols.read_text() if symbols else '')
    kept = tuple(n for n in order if n not in local)
    report = dict(plan=plan, directory=directory, built=tuple(built), kept=kept,
                  libraries=tuple(exposed), bindings=bindings)
    write_json(directory / 'drivers-manifest.json', report)
    return report
