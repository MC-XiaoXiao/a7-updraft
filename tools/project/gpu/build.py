"""Build A7 GPU kernel extensions and userspace programs from drivers/gpu/Build.json."""
import argparse
import json
from pathlib import Path

from project import ROOT
from project.abi.families.ioaccel import DEFAULT_KERNEL, GPU, default_provider
from project.build.context import DEFAULT_BOARD, JOBS, RELEASE, SDK_SOURCE, board_profile
from project.build.drivers import compile_kexts
from project.build.programs import build_programs
from project.gpu.metal_link import native_link_stubs, uses_flat_stubs
from project.gpu.target_root import CACHE, target_root

MANIFEST = GPU / 'Build.json'


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('-j', '--jobs', type=int, default=JOBS)
    parser.add_argument('--board', default=DEFAULT_BOARD)
    parser.add_argument('--output', type=Path)
    parser.add_argument('--source', type=Path, help='native GPU provider for the target')
    parser.add_argument('--kernel-symbols', type=Path, default=DEFAULT_KERNEL)
    parser.add_argument('--system-root', type=Path, help='extracted target root for flat-namespace SDK stubs')
    args = parser.parse_args(argv)
    try:
        board = board_profile(args.board)
    except ValueError as error:
        parser.error(str(error))
    source = args.source or default_provider()
    output = (args.output or ROOT / board['workspace'] / 'gpu').resolve()
    config = json.loads(MANIFEST.read_text())
    compile_kexts(source, args.kernel_symbols, output, config['kexts'], jobs=args.jobs)
    linker_flags = []
    if uses_flat_stubs(SDK_SOURCE):
        system = args.system_root or target_root(RELEASE)
        linker_flags, _ = native_link_stubs(system / CACHE, output / 'generated/link')
    build_programs(MANIFEST, output, capabilities=RELEASE.get('gpu', {}), extra_ldflags=linker_flags)
    component = json.loads((GPU / 'AGXFirmwareKextG3/Build.json').read_text())['firmware_component']
    record = {
        'ios': RELEASE['version'],
        'build': RELEASE['build'],
        'sdk': RELEASE['sdk'],
        'target': 'arm64 / ARMv8.0',
        'provider': str(source.resolve()),
        'board': board['board'],
        'firmware': json.loads((output / 'generated' / f'{component}.json').read_text()),
        'products': list(config['kexts']) + list(config['programs']),
    }
    (output / 'build.json').write_text(json.dumps(record, indent=2) + '\n')
    print(json.dumps(record, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
