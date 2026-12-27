"""Unified config-driven ABI family listing and resolution CLI."""
from __future__ import annotations

import argparse
import json
from pathlib import Path

from project.abi import discover_families, resolve_families
from project.build import context
from project.build.drivers import configuration, driver_plan
from project.build.ipsw import mother_kernelcache


def board_families(board: str, ios: str | None = None) -> list[str]:
    plan = driver_plan(board, ios=ios)
    by_name = {entry['name']: entry for entry in configuration()['drivers']}
    families: list[str] = []
    for name in plan['drivers']:
        families.extend(by_name[name].get('abi_requires', ()))
    return list(dict.fromkeys(families))


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(prog='./project.sh abi', description=__doc__)
    sub = parser.add_subparsers(dest='action', required=True)

    sub.add_parser('list', help='list all discovered ABI families from abi/families/*.json')

    p_res = sub.add_parser('resolve', help='resolve ABI families for a board/iOS config or explicit family names')
    p_res.add_argument('--board', default=context.DEFAULT_BOARD)
    p_res.add_argument('--family', action='append', default=[])
    p_res.add_argument('--source', type=Path)
    p_res.add_argument('--kernel', type=Path)
    p_res.add_argument('--output-directory', type=Path)

    args = parser.parse_args(argv)
    discovered = discover_families()
    if args.action == 'list':
        consumers: dict[str, list[str]] = {name: [] for name in discovered}
        for entry in configuration()['drivers']:
            for fam in entry.get('abi_requires', ()):
                consumers.setdefault(fam, []).append(entry['name'])
        rows = {
            name: {
                'spec': str(meta['path'].relative_to(context.ROOT)),
                'mode': 'hook' if meta.get('resolver') else 'declarative',
                'drivers': consumers.get(name, []),
            }
            for name, meta in sorted(discovered.items())
        }
        print(json.dumps(rows, indent=2))
        return 0

    selected = args.family or board_families(args.board)
    source = args.source or mother_kernelcache()
    kernel = args.kernel or context.CONTEXT.default_kernel_symbols()
    out = (args.output_directory or context.CONTEXT.board_workspace(args.board) / 'abi').resolve()
    out.mkdir(parents=True, exist_ok=True)
    merged = resolve_families(selected, source, kernel, out)
    summary = {
        'board': args.board,
        'ios': context.RELEASE['version'],
        'build': context.RELEASE['build'],
        'families': selected,
        'output_directory': str(out),
        'bindings': len(merged.get('bindings', {})),
        'constants': len(merged.get('constants', {})),
        'slot_maps': sorted(merged.get('slot_maps', {})),
        'symbol_renames': len(merged.get('symbol_renames', {})),
        'headers': sorted(p.name for p in out.iterdir() if p.suffix in ('.h', '.inc')),
    }
    print(json.dumps(summary, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
