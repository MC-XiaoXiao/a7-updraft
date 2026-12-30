"""Patch a stock arm64 4KB kernelcache for A7, entirely offline."""
import argparse
import json
from pathlib import Path
import struct
import subprocess
import sys

from project.build.releases import ios_abi_major
from .assemble import assemble
from .config import load_config
from .driver_build import build_drivers, plan_drivers
from .headers import ROOT, prepare_headers
from .identify import identify, identity
from .macho import MachO, load, wrap_im4p
from .models import dumps, write_json
from .verify import verify
from .xnu_patches import load_custom_patch, parse_custom_patch, patch_kernel


def parser():
    root = argparse.ArgumentParser(description=__doc__)
    sub = root.add_subparsers(dest='command', required=True)
    headers = sub.add_parser('prepare-headers', help='stage Kernel.framework without building XNU')
    headers.add_argument('-j', '--jobs', type=int, default=8)
    for name in ('identify', 'patch-kernel', 'build-drivers', 'build', 'verify'):
        cmd = sub.add_parser(name)
        cmd.add_argument('input', nargs='?', type=Path, help='kernelcache, IM4P, IMG4 or IPSW')
        inputs = ('--input', '--patched') if name == 'verify' else ('--input',)
        cmd.add_argument(*inputs, dest='file', type=Path)
        cmd.add_argument('--mother-board')
        cmd.add_argument('--board')
        if name in ('patch-kernel', 'build-drivers', 'build', 'verify'):
            cmd.add_argument('--config', type=Path)
        cmd.add_argument('--work-dir', type=Path)
        cmd.add_argument('--output', '-o', type=Path)
        if name in ('build-drivers', 'build'):
            cmd.add_argument('-j', '--jobs', type=int, default=8)
            cmd.add_argument('--add-kext', type=Path, action='append', default=[])
            cmd.add_argument('--exclude-kext', action='append', default=[])
            selection = cmd.add_mutually_exclusive_group()
            selection.add_argument('--only-drivers', action='append', metavar='NAME[,NAME...]')
            selection.add_argument('--skip-drivers', action='store_true')
        if name in ('patch-kernel', 'build', 'verify'):
            cmd.add_argument('--xnu-patch', '--patch', '--binary-patch', type=Path, action='append', default=[])
        if name in ('build', 'verify'):
            cmd.add_argument('--kext-patch', type=Path, action='append', default=[])
        if name in ('patch-kernel', 'build'):
            cmd.add_argument('--im4p', action='store_true')
        if name == 'verify':
            cmd.add_argument('--mother', '--source', type=Path)
            cmd.add_argument('--manifest', type=Path)
            cmd.add_argument('--xnu-only', action='store_true')
            cmd.add_argument('--expect-kext', action='append', default=[])
            cmd.add_argument('--exclude-kext', action='append', default=[])
    return root


def _print(result, output=None):
    if output:
        output.parent.mkdir(parents=True, exist_ok=True)
        write_json(output, result)
    print(dumps(result))


def run(args):
    if args.command == 'prepare-headers':
        _print({'framework': prepare_headers(jobs=args.jobs)})
        return 0
    path = args.input or args.file
    if path is None:
        raise ValueError('provide a kernelcache or IPSW')
    manifest = {}
    if args.command == 'verify' and args.manifest:
        manifest = json.loads(args.manifest.read_text())
    config_path = getattr(args, 'config', None)
    board = args.board or (config_path.stem if config_path else manifest.get('board', 'n51ap'))
    if not args.mother_board:
        from project.build.releases import ios_profile, resolve_source
        args.mother_board = resolve_source(ios_profile(), 'kernel', board=board)['board']
    mother = path
    if args.command == 'verify':
        mother = args.mother or (Path(manifest['source']) if manifest else None)
        if mother is None:
            raise ValueError('verify requires --mother or --manifest')
    image = MachO(load(mother, args.mother_board))
    work = (args.work_dir or ROOT / 'build/stock-patch' / image.mother_id / board).resolve()
    work.mkdir(parents=True, exist_ok=True)
    source = work / 'mother.macho'
    if mother.resolve() != source:
        source.write_bytes(image.data)
    output = args.output.resolve() if args.output else None
    if manifest:
        selected = manifest.get('kernel_patches')
        recipes = tuple(load_custom_patch(Path(item)) if isinstance(item, str) else parse_custom_patch(item)
                        for item in manifest.get('custom_kernel_patches', ()))
        kext_patches = manifest.get('kext_patches', {})
        kext_recipes = tuple(manifest.get('custom_kext_patches', ()))
    else:
        ios_major = ios_abi_major(identity(image)[0])
        config = load_config(board=board, config_path=config_path,
                             ios=str(ios_major) if ios_major is not None else None)
        selected = tuple(value for value in config.kernel_patches if isinstance(value, str))
        recipes = tuple(value for value in config.kernel_patches if not isinstance(value, str))
        kexts = config.kext_patches if args.command != 'verify' or config_path or args.board else ()
        kext_patches = tuple(value for value in kexts if isinstance(value, str))
        kext_recipes = tuple(value for value in kexts if not isinstance(value, str))
    recipes += tuple(load_custom_patch(p) for p in getattr(args, 'xnu_patch', ()))
    kext_recipes += tuple(load_custom_patch(p) for p in getattr(args, 'kext_patch', ()))
    if any(r.bundle for r in recipes):
        raise ValueError('use --kext-patch for bundle recipes')
    if args.command == 'verify':
        target = MachO(load(path, args.mother_board))
        options = {}
        if not args.xnu_only:
            result = manifest.get('result', {})
            expected = [*args.expect_kext, *result.get('rebuilt', ()), *result.get('injected', ()),
                        *result.get('kept', ())]
            linked = path.resolve()
            with linked.open('rb') as stream:
                wrapped = stream.read(4) != target.data[:4]
            if wrapped:
                linked = work / 'linked.macho'
                linked.write_bytes(target.data)
            options = dict(path=linked, source=source, directory=work, kept=result.get('kept'),
                           expected=expected, excluded=(*manifest.get('excluded', ()), *args.exclude_kext),
                           kext_patches=kext_patches, custom_kext_patches=kext_recipes,
                           prelink_source=Path(manifest['prelink_source']) if 'prelink_source' in manifest else None)
        report = verify(image, target, recipes=recipes, selected=selected, **options)
        _print(report, output)
        return int(not report.passed)
    info = identify(image, source, work / 'abi')
    if args.command == 'identify':
        _print(info, output)
        return 0
    if args.command in ('patch-kernel', 'build'):
        data, applications = patch_kernel(image, info.soc, recipes, selected)
        report = verify(image, MachO(data), recipes=recipes, selected=selected)
        if not report.passed:
            _print(report)
            return 1
        kernel = work / 'xnu.macho'
        if args.command == 'patch-kernel':
            kernel = output or (work / 'xnu.im4p' if args.im4p else kernel)
            kernel.parent.mkdir(parents=True, exist_ok=True)
            kernel.write_bytes(wrap_im4p(data) if args.im4p else data)
            receipt = dict(mother=info, source=source, output=kernel, xnu_patches=applications,
                           kernel_patches=selected, custom_kernel_patches=recipes,
                           verification=report)
            write_json(work / 'xnu-patches.json', receipt)
            _print(receipt)
            return 0
        kernel.write_bytes(data)
    only = [name for group in args.only_drivers for name in group.split(',')] if args.only_drivers else None
    plan = plan_drivers(config, only, args.skip_drivers, args.add_kext, args.exclude_kext, board)
    directory = output if args.command == 'build-drivers' and output else work / 'drivers'
    drivers = build_drivers(plan, source, image, directory, args.jobs)
    if args.command == 'build-drivers':
        _print(drivers)
        return 0
    output = output or work / f'kernelcache.{board}'
    result = assemble(source, kernel, info, applications, drivers, output, kext_recipes,
                      kernel_recipes=recipes, jobs=args.jobs)
    manifest = json.loads(result.manifest.read_text())
    target = MachO(output.read_bytes())
    report = verify(image, target, path=output, source=source, directory=work, kept=result.kept,
                    recipes=recipes, selected=selected, expected=(*result.rebuilt, *result.injected, *result.kept),
                    excluded=plan.excluded, kext_patches=manifest['kext_patches'],
                    custom_kext_patches=manifest['custom_kext_patches'],
                    prelink_source=Path(manifest['prelink_source']))
    artifacts = {}
    if args.im4p and report.passed:
        im4p = output.with_name(output.name + '.im4p')
        im4p.write_bytes(wrap_im4p(target.data))
        artifacts['im4p'] = im4p
    write_json(result.manifest, dict(manifest, verification=report, **artifacts))
    _print(dict(result=result, verification=report, **artifacts))
    return int(not report.passed)


def main(argv=None):
    try:
        return run(parser().parse_args(argv))
    except (ValueError, OSError, KeyError, struct.error, subprocess.CalledProcessError) as exc:
        print(f'stock-patch: {exc}', file=sys.stderr)
        return 1
