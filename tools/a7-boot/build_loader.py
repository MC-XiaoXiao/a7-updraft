#!/usr/bin/env python3
"""Compile the A7 Mach-O loader against the pinned Pongo module API."""
from pathlib import Path
import argparse
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
from project.build.context import BIN, BUILD

OUTPUT = BUILD / 'loader/a7-loader'


def build(output=None, secondary_reset=True):
    output = Path(output) if output is not None else (OUTPUT if secondary_reset else OUTPUT.with_name('a7-loader-basic'))
    output.parent.mkdir(parents=True, exist_ok=True)
    pongo = ROOT / 'boot/pongoOS'
    command = ['clang', '--target=arm64-apple-ios12.0', '-Wall', '-Werror', '-O2',
               '-ffreestanding', '-U__nonnull', '-nostdlibinc', '-DTARGET_OS_OSX=0',
               '-DTARGET_OS_MACCATALYST=0',
               *['-I' + str(pongo / p) for p in ('newlib/aarch64-none-darwin/include',
                                              'apple-include', 'example/include')],
               '-nostdlib', '-static',
               '-fuse-ld=' + str(BIN / 'arm-apple-darwin11-ld'),
               '-Wl,-kext', '-Wl,-Z', '-Wl,-dead_strip', str(ROOT / 'boot/a7-loader/main.c'),
               '-o', str(output)]
    if secondary_reset:
        command += ['-DA7_SECONDARY_RESET=1',
                    str(ROOT / 'boot/a7-loader/secondary_reset.c'),
                    str(ROOT / 'boot/a7-loader/secondary_reset_plan.c')]
    subprocess.run(command, check=True)
    return output


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path)
    parser.add_argument('--secondary-reset',action=argparse.BooleanOptionalAction, default=True,
                        help='Require the isolated Pongo Secure EL1 reset service')
    args=parser.parse_args()
    print(build(args.output,args.secondary_reset))
