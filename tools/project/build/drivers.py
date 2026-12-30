#!/usr/bin/env python3
"""Package the selected release's native providers and rebuilt kexts for an A7 board."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import shutil
import struct
import subprocess

from project import ROOT
from project.abi.adapters import manifest_metadata
from project.abi import resolve_families
from project.analysis.kernelcache import architecture_libraries, architecture_property, closure, inspect
from project.build import context
from project.build.context import DEFAULT_BOARD, PLATFORMS, board_profile, board_profiles
from project.build.ipsw import mother_kernelcache
from project.build.kext import build_kext, info_plist
from project.build.native import digest
from project.build.releases import VERSIONS, ios_abi_major, resolve_source


CATALOG = ROOT / 'drivers/Build.json'


def configuration() -> dict:
    config = json.loads(CATALOG.read_text())
    entries = []
    for folder in config['drivers']:
        directory = CATALOG.parent / folder
        recipe = directory / 'Build.json'
        entry = json.loads(recipe.read_text())
        entry.update(name=directory.name, recipe=recipe,
                     source=(directory / entry.get('source_dir', '.')).resolve())
        entries.append(entry)
    return {**config, 'drivers': entries}


def select_abi(entry: dict, ios_major: int | None) -> dict:
    supported = entry.get('supported_ios')
    if supported is not None and ios_major not in supported:
        raise ValueError(f"{entry['name']}: no binding for iOS {ios_major} ABI "
                         f"(available: {', '.join(map(str, supported))})")
    return entry


def source_entries(config: dict, selected: list[str], version: str | None = None) -> list[dict]:
    major = int((version or context.RELEASE['version']).split('.')[0])
    entries = [select_abi(entry, major) for entry in config["drivers"] if entry["name"] in selected]
    if set(selected) - {entry["name"] for entry in entries}:
        raise ValueError("unknown driver selection")
    return entries


COMMON_DRIVERS = CATALOG.with_name('Drivers.json')


def selection_paths(profile: dict) -> dict[str, Path]:
    paths = {'common': COMMON_DRIVERS, 'platform': PLATFORMS / profile['soc'] / 'Drivers.json'}
    if 'base_board_drivers' in profile:
        paths['base_board'] = ROOT / profile['base_board_drivers']
    for cap, rel in profile.get('capability_drivers', {}).items():
        if profile.get('capabilities', {}).get(cap):
            paths[f'capability:{cap}'] = ROOT / rel
    if 'drivers' in profile:
        paths['board'] = ROOT / profile['drivers']
    return paths


def selection_settings(path: Path, target: dict) -> dict:
    settings = json.loads(path.read_text())
    replacements = target.get('native_driver_replacements', {})
    carried = target.get('native_to_rebuilt_drivers', {})
    for group in settings.values():
        native = []
        for name in group['native']:
            if name in carried:
                drivers = carried[name]
                group['rebuilt'].extend([drivers] if isinstance(drivers, str) else drivers)
            elif (replacement := replacements.get(name, name)) is not None:
                native.append(replacement)
        group['native'] = native
    if path == COMMON_DRIVERS:
        settings['default']['native'].extend(target.get('additional_native_drivers', ()))
    optional = target.get('optional_rebuilt_drivers', ())
    if optional:
        defaults = settings['default']['rebuilt']
        settings['optional']['rebuilt'].extend(name for name in defaults if name in optional)
        settings['default']['rebuilt'] = [name for name in defaults if name not in optional]
    return settings


def driver_catalog() -> dict:
    rebuilt = [entry['name'] for entry in configuration()['drivers']]
    paths = dict.fromkeys(path for profile in board_profiles().values()
                          for path in selection_paths(profile).values())
    native = set()
    target = context.ios_profile()
    for path in paths:
        layer = selection_settings(path, target)
        for group in layer.values():
            native.update(group['native'])
    return {'counts': {'rebuilt': len(rebuilt), 'native_roots': len(native)},
            'rebuilt': rebuilt, 'native_roots': sorted(native),
            'common': selection_settings(COMMON_DRIVERS, target)}


def driver_plan(board: str = DEFAULT_BOARD, *, ios: str | None = None, selected: list[str] | None = None,
                native_only: bool = False, source: Path | None = None,
                output_directory: Path | None = None, roots: list[str] | None = None) -> dict:
    profile = board_profile(board, ios)
    target = context.ios_profile(ios)
    ipsw = target['ipsw']
    if profile.get('roles', {}).get('kernel') != target.get('roles', {}).get('kernel'):
        ipsw = str(resolve_source(target, 'kernel', profile=profile)['ipsw'])
    paths = selection_paths(profile)
    defaults = {'rebuilt': {}, 'native': {}}
    optional = {'rebuilt': {}, 'native': {}}
    for layer, path in paths.items():
        settings = selection_settings(path, target)
        for mode, group, other in [('default', defaults, optional), ('optional', optional, defaults)]:
            for kind, names in settings[mode].items():
                for name in names:
                    other[kind].pop(name, None)
                    group[kind][name] = layer
    requested = list(defaults['rebuilt']) if selected is None else selected
    entries = [] if native_only else source_entries(configuration(), requested, target['version'])
    root_origins = {**defaults['native'], **dict.fromkeys(roots or [], 'explicit')}
    directory = output_directory or ROOT / profile['workspace'] / 'drivers'
    return {'board': profile['board'], 'ios': target['version'], 'build': target['build'],
            'layers': {layer: str(path.relative_to(ROOT)) for layer, path in paths.items()},
            'default': defaults, 'optional': optional,
            'drivers': [entry['name'] for entry in entries], 'roots': list(root_origins),
            'native_root_selection': root_origins,
            'driver_selection': {entry['name']: defaults['rebuilt'][entry['name']] if selected is None else 'explicit'
                                 for entry in entries},
            'ipsw': ipsw, 'source': str(source) if source else None,
            'output_directory': str(directory.resolve()),
            'output': f"kernelcache.{profile['board']}", 'native_only': native_only}


def source_link_report(source: Path, kernel: Path, directory: Path, bundles: list[Path], bindings: Path | None) -> dict:
    """Describe real Kext bundles and source/native symbol closure before prelink."""
    from project.abi.core import MachOFile
    from project.abi.core import inspect_classes
    available = set()
    if any('CFBundleExecutable' in plistlib.loads((bundle / 'Info.plist').read_bytes())
           for bundle in bundles):
        available.update(inspect_classes(source, kernel, directory / 'generated')['symbols'])
        # inspect-abi names the provider interfaces. Source Kexts also import
        # ordinary symbols defined by this local XNU (e.g. the USB log bridge).
        available.update(MachOFile(kernel).symbols)
    if bindings:
        available.update(line.split(',', 1)[1] for line in bindings.read_text().splitlines())
    records = []
    for bundle in bundles:
        info = plistlib.loads((bundle / 'Info.plist').read_bytes())
        assert info['CFBundlePackageType'] == 'KEXT'
        if 'CFBundleExecutable' not in info:
            continue
        binary = bundle / info['CFBundleExecutable']
        image = MachOFile(binary)
        assert struct.unpack_from('<I', image.data, 12)[0] == 11  # MH_KEXT_BUNDLE
        assert '_kmod_info' in image.symbols
        available.update(image.symbols)
        position, undefined = 32, set()
        for _ in range(struct.unpack_from('<I', image.data, 16)[0]):
            command, size = struct.unpack_from('<II', image.data, position)
            if command == 2:  # LC_SYMTAB
                _, _, offset, count, strings, _ = struct.unpack_from('<6I', image.data, position)
                for index in range(count):
                    name, kind, _, _, _ = struct.unpack_from('<IBBHQ', image.data, offset + index * 16)
                    if not kind & 0xe0 and kind & 0x0e == 0:
                        end = image.data.index(b'\0', strings + name)
                        undefined.add(image.data[strings + name:end].decode())
            position += size
        records.append({'bundle': info['CFBundleIdentifier'], 'path': str(bundle),
                        'executable': str(binary), 'sha256': hashlib.sha256(image.data).hexdigest(),
                        'format': 'iPhoneOS flat KEXT bundle / arm64 MH_KEXT_BUNDLE',
                        'module_entries': [name for name in ('_kmod_info', '__start', '__stop')
                                           if name in image.symbols],
                        'undefined_symbols': sorted(undefined)})
    for record in records:
        record['unresolved_symbols'] = sorted(set(record['undefined_symbols']) - available)
    unresolved = sorted({name for record in records for name in record['unresolved_symbols']})
    record = {'status': 'source-link-incomplete' if unresolved else 'source-link-closed',
              'bundles': records, 'unresolved_symbols': unresolved,
              'scope': 'Standard Kext bundle, KMOD entry points and combined source/native symbol closure only; no prelink, installation or hardware execution',
              'hardware_verified': False}
    (directory / 'source-build.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def imported_bindings(bundles, binding_files):
    undefined = set()
    for bundle in bundles:
        info = plistlib.loads((bundle / 'Info.plist').read_bytes())
        if 'CFBundleExecutable' in info:
            output = subprocess.check_output([context.BIN / 'arm-apple-darwin11-nm', '-u',
                                              bundle / info['CFBundleExecutable']], text=True)
            undefined.update(output.splitlines())
    symbols = {}
    for path in binding_files:
        for line in path.read_text().splitlines():
            address, name = line.split(',', 1)
            if name in undefined:
                value = int(address, 16)
                if name in symbols and symbols[name] != value:
                    raise ValueError(f'Conflicting native binding: {name}')
                symbols[name] = value
    return ''.join(f'{value:x},{name}\n' for name, value in sorted(symbols.items()))


def provider_plists(entries: list[dict], source_image: Path, *, providers: dict[str, dict] | None = None,
                    ios_major: int | None = None) -> dict[str, bytes]:
    selected = [entry for entry in entries if entry.get('match_native_library_versions')
                or entry.get('native_library_replacements_by_ios')
                or entry.get('additional_native_libraries_by_ios')
                or entry.get('additional_native_libraries_by_darwin')]
    if not selected:
        return {}
    if providers is None:
        metadata, native = inspect(source_image)
        darwin = metadata['darwin_version'].split()[3].split('.')[0]
        if ios_major is None:
            ios_major = ios_abi_major(metadata['darwin_version'])
        providers = {kext['CFBundleIdentifier']: kext for kext in native}
    else:
        darwin = str(VERSIONS['series'][str(ios_major)]['darwin_major'])
    result = {}
    for entry in selected:
        info = plistlib.loads(info_plist(entry).read_bytes())
        libraries = architecture_libraries(info)
        replacements = entry.get('native_library_replacements_by_ios', {}).get(str(ios_major), {})
        for old, new in replacements.items():
            del libraries[old]
            if new not in providers:
                rebuilt = next(e for e in entries if e['name'] == new.rsplit('.', 1)[1])
                providers = {**providers, new: plistlib.loads(info_plist(rebuilt).read_bytes())}
            for personality in info.get('IOKitPersonalities', {}).values():
                if personality.get('CFBundleIdentifier') == old:
                    personality['CFBundleIdentifier'] = new
                    personality['IOClass'] = providers[new]['IOKitPersonalities'][new.rsplit('.', 1)[1]]['IOClass']
        names = entry.get('native_libraries', []) if entry.get('match_native_library_versions') else []
        by_ios = entry.get('additional_native_libraries_by_ios')
        extra = (by_ios.get(str(ios_major), []) if by_ios is not None
                 else entry.get('additional_native_libraries_by_darwin', {}).get(darwin, []))
        exact = {name: providers[name]['CFBundleVersion'] for name in [*names, *extra, *replacements.values()]
                 if name not in replacements}
        if any(libraries.get(name) != version for name, version in exact.items()):
            libraries.update(exact)
            result[entry['name']] = plistlib.dumps(info, sort_keys=False)
    return result


def extract_abi(entries: list[dict], source_image: Path, kernel: Path, generated: Path) -> dict:
    cache = {}
    return {
        entry['name']: resolve_families(entry['abi_requires'], source_image, kernel, generated, cache=cache)
        for entry in entries if entry.get('abi_requires')
    }


def compile_kexts(source_image: Path, kernel: Path, directory: Path, selected: list[str], *,
                  jobs: int = 1, ios_major: int | None = None, excluded: set[str] | tuple[str, ...] = (),
                  providers: dict[str, dict] | None = None, framework: Path | None = None,
                  kmod_dir: Path | None = None, sdk: Path | None = None, syslibroot: Path | None = None):
    config = configuration()
    entries = source_entries(config, selected, version=str(ios_major) if ios_major is not None else None)
    if providers is not None:
        by_name = {entry['name']: entry for entry in entries}
        entries = [by_name[name] for name in selected]
    if excluded:
        entries = [entry for entry in entries
                   if plistlib.loads(info_plist(entry).read_bytes())['CFBundleIdentifier'] not in excluded]
    if framework is None and any(not entry.get('codeless') for entry in entries):
        from project.build.a7 import ensure_headers
        ensure_headers(jobs)
    generated = directory / 'generated'
    generated.mkdir(parents=True, exist_ok=True)
    abi_records = extract_abi(entries, source_image, kernel, generated)
    binding_parts = []
    plists = provider_plists(entries, source_image, providers=providers, ios_major=ios_major)
    bundles, files = [], [CATALOG]
    for entry in entries:
        files.append(entry['recipe'])
        if 'firmware_component' in entry:
            from project.build.firmware import stage as stage_firmware
            _, fw_files = stage_firmware(entry['firmware_component'], generated)
            files.extend(fw_files)
        abi_record = abi_records.get(entry['name'])
        info = plistlib.loads(info_plist(entry).read_bytes()) if providers is not None else None
        bundle, products = build_kext(entry, config, directory, abi_record, info=info,
                                      framework=framework, kmod_dir=kmod_dir, sdk=sdk,
                                      syslibroot=syslibroot, jobs=jobs)
        if entry['name'] in plists:
            (bundle / 'Info.plist').write_bytes(plists[entry['name']])
        bundles.append(bundle)
        files.extend(products)
        if abi_record and abi_record.get('bindings'):
            sym_file = generated / f'{entry["name"]}-family-symbols.txt'
            sym_file.write_text(''.join(f'{addr:x},{name}\n' for name, addr in sorted(abi_record['bindings'].items())))
            binding_parts.append(imported_bindings([bundle], [sym_file]))
    bindings = None
    if binding_parts:
        bindings = generated / 'native-symbols.txt'
        bindings.write_text(''.join(binding_parts))
    return bundles, bindings, files


def build_sources(source_image: Path, kernel: Path, directory: Path, selected: list[str], *,
                  board: str = DEFAULT_BOARD, jobs: int = 1) -> tuple[list[Path], Path | None]:
    bundles, bindings, _ = compile_kexts(source_image, kernel, directory, selected, jobs=jobs)
    source_link_report(source_image, kernel, directory, bundles, bindings)
    return bundles, bindings


def prepare(source: Path, directory: Path, rebuilt: list[Path], roots: list[str], *,
            dry_run: bool = False, inspected: tuple[dict, list[dict]] | None = None) -> dict:
    metadata, kexts = inspect(source) if inspected is None else inspected
    providers = {k["CFBundleIdentifier"]: k for k in kexts}
    local = {}
    for bundle in rebuilt:
        info = plistlib.loads((bundle / "Info.plist").read_bytes())
        identifier = info["CFBundleIdentifier"]
        if identifier in local:
            raise ValueError(f"duplicate rebuilt provider {identifier}")
        providers[identifier] = info
        local[identifier] = bundle.resolve()
    # Some services consume ARMFunctions through registry matching rather
    # than linked symbols. Their hardware providers still belong in the
    # driver package, even though OSBundleLibraries cannot describe that edge.
    runtime_roots = {}
    native_libraries = set()
    for entry in configuration()['drivers']:
        if entry.get('runtime_roots') or entry.get('native_libraries') or 'supported_ios' in entry:
            identifier = plistlib.loads(info_plist(entry).read_bytes())['CFBundleIdentifier']
            if identifier in local:
                if 'supported_ios' in entry:
                    select_abi(entry, ios_abi_major(metadata['darwin_version']))
                if entry.get('runtime_roots'):
                    runtime_roots[identifier] = entry['runtime_roots']
                major = ios_abi_major(metadata['darwin_version'])
                replacements = entry.get('native_library_replacements_by_ios', {}).get(str(major), {})
                native_libraries.update(replacements.get(name, name) for name in entry.get('native_libraries', [])
                                        if replacements.get(name) not in local)
    requested = [*roots, *local, *(name for names in runtime_roots.values() for name in names)]
    selection = closure(providers, list(dict.fromkeys(requested)))
    if selection["missing"]:
        raise ValueError(f"missing platform dependencies: {selection['missing']}")
    directory.mkdir(parents=True, exist_ok=True)
    members, manifest = [], []
    darwin = metadata.get('darwin_version') or ''
    major = ios_abi_major(darwin)
    native_source = f'ios{major}' if major is not None else 'native'
    for identifier in selection["dependency_order"]:
        if identifier in local:
            bundle = local[identifier]
            name = providers[identifier].get("CFBundleExecutable", providers[identifier]["CFBundleName"]) + ".kext"
            target = directory / name
            if not dry_run and target.resolve() != bundle:
                shutil.copytree(bundle, target, dirs_exist_ok=True)
            manifest.append(name)
        else:
            manifest.append(identifier)
        members.append({"bundle": identifier, "source": "rebuilt" if identifier in local else native_source,
                        "dependencies": architecture_libraries(providers[identifier])})
    (directory / "kexts.txt").write_text("\n".join(manifest) + "\n")
    # Some native hardware bundles contain shared parent classes without a
    # library declaration. Expose only explicitly selected private providers
    # at their selected versions after recovering the ABI for this build.
    for name in sorted(native_libraries):
        if name not in selection["dependency_order"] or name in local:
            raise ValueError(f"private native library is not a selected native provider: {name}")
    native_libraries = [name for name in sorted(native_libraries)
                        if architecture_property(providers[name], "OSBundleCompatibleVersion") is None]
    (directory / "native-libraries.txt").write_text("".join(name + "\n" for name in native_libraries))
    record = {"source": str(source.resolve()), "source_sha256": metadata["sha256"],
              "roots": selection["roots"], "members": members,
              "runtime_roots": runtime_roots,
              "native_library_exposures": {name: providers[name]["CFBundleVersion"] for name in native_libraries},
              "status": "dependency-closure-only", "hardware_verified": False}
    (directory / "platform-manifest.json").write_text(json.dumps(record, indent=2) + "\n")
    return record


def packaged_files(directory: Path, record: dict) -> dict[str, str]:
    """Hash the manifest's actual prelink inputs, excluding intermediate build products."""
    listing = directory / 'kexts.txt'
    paths = [listing, directory / 'native-libraries.txt']
    if record.get('bindings'):
        paths.append(directory / record['bindings'])
    if listing.is_file():
        for name, member in zip(listing.read_text().splitlines(), record['members']):
            if member['source'] == 'rebuilt':
                paths.extend(sorted((directory / name).rglob('*')))
    return {p.relative_to(directory).as_posix(): digest(p) for p in paths if p.is_file()}


def packaged_digest(directory: Path) -> str | None:
    manifest = directory / 'platform-manifest.json'
    if not manifest.is_file():
        return None
    files = packaged_files(directory, json.loads(manifest.read_text()))
    files[manifest.name] = digest(manifest)
    return hashlib.sha256(json.dumps(files, sort_keys=True).encode()).hexdigest()


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--board", default=DEFAULT_BOARD, help="A7 board profile (default: %(default)s)")
    parser.add_argument("--source", type=Path, help="native provider kernelcache; defaults to the configured image")
    parser.add_argument("--kernel", type=Path)
    parser.add_argument("--base-manifest", type=Path,
                        help="reuse the providers and rebuilt drivers from an existing boot manifest")
    parser.add_argument("--output-directory", type=Path)
    parser.add_argument("--rebuilt", type=Path, action="append", default=[])
    parser.add_argument("--driver", action="append", help="source driver to build in place of the defaults; repeatable")
    parser.add_argument("--driver-variant", action="append", default=[], metavar="DRIVER=VARIANT")
    parser.add_argument("-j", "--jobs", type=int, default=context.JOBS)
    parser.add_argument("--native-only", action="store_true",
                        help="reuse native providers without compiling drivers; retain rebuilt Kexts when extending a base manifest")
    parser.add_argument("--root", action="append", default=[], help="additional native provider bundle")
    parser.add_argument("--plan-only", action="store_true")
    parser.add_argument("--build-only", action="store_true",
                        help="compile standard source Kext bundles and report unresolved symbols without prelinking a kernelcache")
    parser.add_argument("--usb-debug-peripheral", action="store_true",
                        help="with --driver A7DebugUSB, replace only the native USB device controller")
    args = parser.parse_args(argv)
    try:
        args.source = args.source or mother_kernelcache(None, args.board)
        plan = driver_plan(args.board, selected=args.driver, native_only=args.native_only,
                           source=args.source, output_directory=args.output_directory, roots=args.root)
    except ValueError as error:
        parser.error(str(error))
    directory = Path(plan['output_directory'])
    if args.output_directory is None and (args.plan_only or args.build_only):
        directory = directory.with_name('drivers-plan' if args.plan_only else 'driver-sources')
        plan['output_directory'] = str(directory)
    selected = plan['drivers']
    variants = dict(request.split('=', 1) for request in args.driver_variant)
    if args.usb_debug_peripheral:
        if 'A7DebugUSB' not in selected:
            parser.error('--usb-debug-peripheral requires --driver A7DebugUSB')
        variants['A7DebugUSB'] = 'peripheral'
    base = None
    base_record = None
    if args.base_manifest:
        base = json.loads(args.base_manifest.read_text())
        if base.get('board', DEFAULT_BOARD) != plan['board']:
            parser.error('--base-manifest must use the selected board')
        base_directory = Path(base['kernelcache']).parent
        base_record = json.loads((base_directory / 'platform-manifest.json').read_text())
    args.kernel = args.kernel or (Path(base['kernel_symbols']) if base else
                                 context.CONTEXT.default_kernel_symbols())
    if base and directory == base_directory.resolve():
        parser.error('--output-directory must differ from the base package directory')
    directory.mkdir(parents=True, exist_ok=True)
    bundles, bindings = ([], None) if args.native_only or args.plan_only else build_sources(
        args.source, args.kernel, directory, selected, board=plan['board'], jobs=args.jobs)
    if args.plan_only and not args.native_only:
        entries = source_entries(configuration(), selected, plan['ios'])
        plists = provider_plists(entries, args.source)
        for entry in entries:
            plist = info_plist(entry)
            bundle = plist.parent
            if 'info_plist' in entry or entry['name'] in plists or entry['name'] in variants:
                bundle = directory / 'plan' / (entry['name'] + '.kext')
                bundle.mkdir(parents=True, exist_ok=True)
                (bundle / 'Info.plist').write_bytes(plists.get(entry['name'], plist.read_bytes()))
            bundles.append(bundle)
    roots = plan['roots'][:]
    removed = set()
    replaced = set()
    for entry in configuration()['drivers']:
        name = entry['name']
        if name not in selected:
            if set(entry.get('conflicts_with', ())).intersection(roots):
                removed.add(plistlib.loads(info_plist(entry).read_bytes())['CFBundleIdentifier'])
            continue
        if name in variants:
            variant = entry['variants'][variants[name]]
            replaced.update(variant['replaces_native'])
            info_path = bundles[selected.index(name)] / 'Info.plist'
            info = plistlib.loads(info_path.read_bytes())
            for key, changes in variant['personality_overrides'].items():
                personality = info['IOKitPersonalities'][key]
                personality.update(changes['set'])
                for prop in changes['remove']:
                    personality.pop(prop)
            info_path.write_bytes(plistlib.dumps(info))
    removed.update(replaced)
    roots = [name for name in roots if name not in replaced]
    if args.build_only and not args.plan_only:
        if args.native_only:
            source_link_report(args.source, args.kernel, directory, [], None)
        print((directory / 'source-build.json').read_text())
        return 0
    if not args.native_only and not args.plan_only:
        source_report = json.loads((directory / 'source-build.json').read_text())
        if source_report['unresolved_symbols']:
            raise ValueError(f"source Kext linkage is incomplete: {len(source_report['unresolved_symbols'])} symbols; see {directory / 'source-build.json'}")
    if base:
        replacements = {plistlib.loads((b / 'Info.plist').read_bytes())['CFBundleIdentifier']
                        for b in [*bundles, *args.rebuilt]}
        replacements.update(removed)
        for member in (base_directory / 'kexts.txt').read_text().splitlines():
            bundle = base_directory / member
            if bundle.is_dir() and plistlib.loads((bundle / 'Info.plist').read_bytes())['CFBundleIdentifier'] not in replacements:
                args.rebuilt.append(bundle)
        roots.extend(name for name in base_record['roots'] if name not in removed)
        if not args.plan_only:
            # Native private bindings remain in the original provider's address
            # space. Re-prelink them alongside the new driver's bindings.
            parts = [(base_directory / 'native-symbols.txt').read_text()]
            if bindings:
                parts.append(bindings.read_text())
            bindings = directory / 'native-symbols.txt'
            bindings.write_text('\n'.join(parts))
    record = prepare(args.source, directory, [*bundles, *args.rebuilt], roots, dry_run=args.plan_only)
    member_ids = {row['bundle'] for row in record['members']}
    if replaced & member_ids:
        raise ValueError('driver variant retained a replaced native provider')
    for entry in configuration()['drivers']:
        conflicts = set(entry.get('conflicts_with', ()))
        if not conflicts:
            continue
        identifier = plistlib.loads(info_plist(entry).read_bytes())['CFBundleIdentifier']
        present = sorted(conflicts & member_ids)
        if identifier in member_ids and present:
            hint = ' (use --usb-debug-peripheral to replace only the native USB device controller)' if entry['name'] == 'A7DebugUSB' else ''
            raise ValueError(f"conflicting drivers in package: {identifier} conflicts with {', '.join(present)}{hint}")
    if args.usb_debug_peripheral:
        record['usb_debug_peripheral'] = True
    if base:
        original_ids = {member['bundle'] for member in base_record['members']}
        combined_ids = {member['bundle'] for member in record['members']}
        if original_ids - removed - combined_ids:
            raise ValueError('combined package lost base providers: ' + str(sorted(original_ids - removed - combined_ids)))
        record['base_package'] = {'manifest': str(args.base_manifest.resolve()),
                                  'retained_providers': sorted(original_ids & combined_ids),
                                  'added_providers': sorted(combined_ids - original_ids)}
        if removed:
            record['base_package']['replaced_providers'] = sorted(original_ids - combined_ids)
    record.update(board=plan['board'], ios=plan['ios'], build=plan['build'], driver_plan=plan)
    if not args.plan_only:
        members = {member['bundle'] for member in record['members']}
        record.update(status='drivers-packaged', origin='local',
                      kernel=str(args.kernel.resolve()), kernel_sha256=digest(args.kernel),
                      bindings=str(bindings.relative_to(directory)) if bindings else None,
                      kexts='kexts.txt',
                      **manifest_metadata(members, board_profile(plan['board'])))
        record['rebuilt_files'] = packaged_files(directory, record)
    (directory / "platform-manifest.json").write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps(record, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
