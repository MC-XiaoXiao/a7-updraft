"""Build A7 GPU kernel extensions and userspace programs from drivers/gpu/Build.json."""
import argparse
import json
from pathlib import Path

from project import ROOT
from project.build.context import BUILD, CONTEXT, DEFAULT_BOARD, JOBS, RELEASE, SDK_SOURCE, board_profile
from project.build.drivers import compile_kexts
from project.build.ipsw import mother_kernelcache
from project.build.programs import build_programs
from project.gpu.metal_link import native_link_stubs, uses_flat_stubs
from project.gpu.target_root import CACHE, target_root

GPU = ROOT / 'drivers/gpu'
MANIFEST = GPU / 'Build.json'


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('-j', '--jobs', type=int, default=JOBS)
    parser.add_argument('--board', default=DEFAULT_BOARD)
    parser.add_argument('--output', type=Path)
    parser.add_argument('--source', type=Path, help='native GPU provider for the target')
    parser.add_argument('--kernel-symbols', type=Path, default=CONTEXT.default_kernel_symbols())
    parser.add_argument('--system-root', type=Path, help='extracted target root for flat-namespace SDK stubs')
    parser.add_argument('--userspace-only', action='store_true',
                        help='build GPU userspace programs only, skipping kernel extensions')
    args = parser.parse_args(argv)
    try:
        board = board_profile(args.board)
    except ValueError as error:
        parser.error(str(error))
    output = (args.output or BUILD / 'gpu').resolve()
    config = json.loads(MANIFEST.read_text())
    source = None
    if not args.userspace_only:
        source = args.source or mother_kernelcache()
        compile_kexts(source, args.kernel_symbols, output, config['kexts'], jobs=args.jobs)
    linker_flags = []
    if uses_flat_stubs(SDK_SOURCE):
        system = args.system_root or target_root(RELEASE)
        linker_flags, _ = native_link_stubs(system / CACHE, output / 'generated/link')
    build_programs(MANIFEST, output, capabilities=RELEASE.get('gpu', {}), extra_ldflags=linker_flags)
    record = {
        'ios': RELEASE['version'],
        'build': RELEASE['build'],
        'sdk': RELEASE['sdk'],
        'target': 'arm64 / ARMv8.0',
        'board': board['board'],
        'products': list(config['programs']) if args.userspace_only else list(config['kexts']) + list(config['programs']),
    }
    if not args.userspace_only:
        component = json.loads((GPU / 'AGXFirmwareKextG3/Build.json').read_text())['firmware_component']
        record['provider'] = str(source.resolve())
        record['firmware'] = json.loads((output / 'generated' / f'{component}.json').read_text())
    (output / 'build.json').write_text(json.dumps(record, indent=2) + '\n')
    print(json.dumps(record, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
