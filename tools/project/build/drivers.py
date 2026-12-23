#!/usr/bin/env python3
"""Package the selected release's native providers and rebuilt kexts for an A7 board."""
from __future__ import annotations

import argparse
import hashlib
from importlib import import_module
import json
from pathlib import Path
import plistlib
import shutil
import struct
import subprocess

from project import ROOT
from project.analysis.kernelcache import architecture_libraries, architecture_property, closure, inspect
from project.build import context
from project.build.context import DEFAULT_BOARD, PLATFORMS, board_profile, board_profiles
from project.build.ipsw import mother_kernelcache
from project.build.kext import build_kext, info_plist, validate_virtual_counts
from project.build.native import digest
from project.build.releases import VERSIONS, ios_abi_major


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
    if 'abi_by_ios' not in entry:
        return entry
    variants = entry['abi_by_ios']
    if str(ios_major) not in variants:
        raise ValueError(f"{entry['name']}: no binding for iOS {ios_major} ABI "
                         f"(available: {', '.join(variants)})")
    return {**entry, 'abi': variants[str(ios_major)]}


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
    if 'drivers' in profile:
        paths['board'] = ROOT / profile['drivers']
    return paths


def selection_settings(path: Path, target: dict) -> dict:
    settings = json.loads(path.read_text())
    replacements = target.get('native_driver_replacements', {})
    for group in settings.values():
        group['native'] = [replacement for name in group['native']
                           if (replacement := replacements.get(name, name)) is not None]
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
            'ipsw': target['ipsw'], 'source': str(source) if source else None,
            'output_directory': str(directory.resolve()),
            'output': f"kernelcache.{profile['board']}", 'native_only': native_only}


def source_link_report(source: Path, kernel: Path, directory: Path, bundles: list[Path], bindings: Path | None) -> dict:
    """Describe real Kext bundles and source/native symbol closure before prelink."""
    from project.analysis.audio import MachOFile
    from project.analysis.native_abi import inspect_classes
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


def provider_plists(entries: list[dict], source_image: Path) -> dict[str, bytes]:
    selected = [entry for entry in entries if entry.get('match_native_library_versions')
                or entry.get('additional_native_libraries_by_ios')
                or entry.get('additional_native_libraries_by_darwin')]
    if not selected:
        return {}
    metadata, native = inspect(source_image)
    darwin = metadata['darwin_version'].split()[3].split('.')[0]
    ios_major = ios_abi_major(metadata['darwin_version'])
    versions = {kext['CFBundleIdentifier']: kext['CFBundleVersion'] for kext in native}
    result = {}
    for entry in selected:
        info = plistlib.loads(info_plist(entry).read_bytes())
        libraries = architecture_libraries(info)
        names = entry.get('native_libraries', []) if entry.get('match_native_library_versions') else []
        by_ios = entry.get('additional_native_libraries_by_ios')
        extra = (by_ios.get(str(ios_major), []) if by_ios is not None
                 else entry.get('additional_native_libraries_by_darwin', {}).get(darwin, []))
        exact = {name: versions[name] for name in [*names, *extra]}
        if any(libraries.get(name) != version for name, version in exact.items()):
            libraries.update(exact)
            result[entry['name']] = plistlib.dumps(info, sort_keys=False)
    return result


def extract_abi(config: dict, entries: list[dict], source_image: Path, kernel: Path,
                generated: Path) -> tuple[dict, dict, list[str]]:
    requested = {entry.get('abi') for entry in entries}
    included = {part: name for name, provider in config['abi_providers'].items() if name in requested
                for part in provider.get('includes', [])}
    abi_records, symbol_sets, binding_parts = {}, {}, []
    for name, provider in config['abi_providers'].items():
        if name in requested and name not in included:
            module = import_module('project.analysis.' + provider['module'])
            result = getattr(module, provider['extractor'])(source_image, kernel, generated)
            if 'symbols_pattern' in provider:
                symbol_sets[name] = [generated / provider['symbols_pattern'].format(stem=stem) for stem in result]
            else:
                abi_records[name] = result
                binding_parts.append((generated / provider['symbols']).read_text())
    abi_records.update({part: abi_records[name] for part, name in included.items() if name in abi_records})
    return abi_records, symbol_sets, binding_parts


def compile_kexts(source_image: Path, kernel: Path, directory: Path, selected: list[str]):
    config = configuration()
    entries = source_entries(config, selected)
    generated = directory / 'generated'
    generated.mkdir(parents=True, exist_ok=True)
    abi_records, symbol_sets, binding_parts = extract_abi(config, entries, source_image, kernel, generated)
    plists = provider_plists(entries, source_image)
    bundles, files = [], [CATALOG]
    for entry in entries:
        files.append(entry['recipe'])
        if 'firmware_component' in entry:
            from project.build.firmware import stage as stage_firmware
            _, fw_files = stage_firmware(entry['firmware_component'], generated)
            files.extend(fw_files)
        bundle, products = build_kext(entry, config, directory, abi_records.get(entry.get('abi')))
        if entry['name'] in plists:
            (bundle / 'Info.plist').write_bytes(plists[entry['name']])
        bundles.append(bundle)
        files.extend(products)
        symbols = symbol_sets.get(entry.get('abi'), ())
        if symbols:
            binding_parts.append(imported_bindings([bundle], symbols))
    bindings = None
    if binding_parts:
        bindings = generated / 'native-symbols.txt'
        bindings.write_text(''.join(binding_parts))
    return bundles, bindings, files


def build_sources(source_image: Path, kernel: Path, directory: Path, selected: list[str], *,
                  board: str = DEFAULT_BOARD) -> tuple[list[Path], Path | None]:
    bundles, bindings, _ = compile_kexts(source_image, kernel, directory, selected)
    source_link_report(source_image, kernel, directory, bundles, bindings)
    return bundles, bindings


def prepare(source: Path, directory: Path, rebuilt: list[Path], roots: list[str], *, dry_run: bool = False) -> dict:
    metadata, kexts = inspect(source)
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
        if entry.get('runtime_roots') or entry.get('native_libraries') or 'abi_by_ios' in entry:
            identifier = plistlib.loads(info_plist(entry).read_bytes())['CFBundleIdentifier']
            if identifier in local:
                if 'abi_by_ios' in entry:
                    select_abi(entry, ios_abi_major(metadata['darwin_version']))
                if entry.get('runtime_roots'):
                    runtime_roots[identifier] = entry['runtime_roots']
                native_libraries.update(entry.get('native_libraries', []))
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
        args.source = args.source or mother_kernelcache()
        plan = driver_plan(args.board, selected=args.driver, native_only=args.native_only,
                           source=args.source, output_directory=args.output_directory, roots=args.root)
    except ValueError as error:
        parser.error(str(error))
    directory = Path(plan['output_directory'])
    if args.output_directory is None and (args.plan_only or args.build_only):
        directory = directory.with_name('drivers-plan' if args.plan_only else 'driver-sources')
        plan['output_directory'] = str(directory)
    selected = plan['drivers']
    if args.usb_debug_peripheral and ('A7DebugUSB' not in selected or args.plan_only):
        parser.error('--usb-debug-peripheral requires --driver A7DebugUSB')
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
        args.source, args.kernel, directory, selected, board=plan['board'])
    roots = plan['roots'][:]
    removed = set()
    if 'com.apple.driver.AppleSynopsysOTGDevice' in roots and 'A7DebugUSB' not in selected:
        removed.add('org.n51.driver.A7DebugUSB')
    if args.usb_debug_peripheral:
        otg = 'com.apple.driver.AppleSynopsysOTGDevice'
        removed.add(otg)
        roots = [name for name in roots if name != otg]
        bundle = next(b for b in bundles if b.name == 'A7DebugUSB.kext')
        info_path = bundle / 'Info.plist'
        info = plistlib.loads(info_path.read_bytes())
        personality = info['IOKitPersonalities']['A7DebugUSB']
        personality.update(IOProviderClass='AppleEmbeddedUSBNub', IONameMatch='usb-device,s5l8960x',
                           A7DebugUSBPeripheralOnly=True)
        personality.pop('IOProbeScore')
        info_path.write_bytes(plistlib.dumps(info))
    if args.build_only and not args.plan_only:
        if args.native_only:
            source_link_report(args.source, args.kernel, directory, [], None)
        print((directory / 'source-build.json').read_text())
        return 0
    if not args.native_only and not args.plan_only:
        source_report = json.loads((directory / 'source-build.json').read_text())
        if source_report['unresolved_symbols']:
            raise ValueError(f"source Kext linkage is incomplete: {len(source_report['unresolved_symbols'])} symbols; see {directory / 'source-build.json'}")
    if args.plan_only and not args.native_only:
        entries = source_entries(configuration(), selected, plan['ios'])
        plists = provider_plists(entries, args.source)
        for entry in entries:
            plist = info_plist(entry)
            bundle = plist.parent
            if 'info_plist' in entry or entry['name'] in plists:
                bundle = directory / 'plan' / (entry['name'] + '.kext')
                bundle.mkdir(parents=True, exist_ok=True)
                (bundle / 'Info.plist').write_bytes(plists.get(entry['name'], plist.read_bytes()))
            bundles.append(bundle)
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
    if args.usb_debug_peripheral:
        if any(row['bundle'] == otg for row in record['members']):
            raise ValueError('USB diagnostic package still contains the native device controller')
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
        smartio_firmware = None
        if board_profile(plan['board']).get('smartio') and 'com.apple.driver.AppleT7000SmartIO' in members:
            from project.build.firmware import load

            _, smartio_firmware = load('AppleS5L8960XSmartIO')
        record.update(status='drivers-packaged',
                      kernel=str(args.kernel.resolve()), kernel_sha256=digest(args.kernel),
                      bindings=str(bindings.relative_to(directory)) if bindings else None,
                      kexts='kexts.txt',
                      a7_smartio_firmware=smartio_firmware)
    (directory / "platform-manifest.json").write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps(record, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
