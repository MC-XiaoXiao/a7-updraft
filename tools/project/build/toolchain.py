#!/usr/bin/env python3
"""Compiler multicall entry for the A7 kernel toolchain."""
import sys
from pathlib import Path

if __package__ in (None, ''):
    sys.path.insert(0, str(Path(__file__).resolve().parents[2]))


def main():
    name = Path(sys.argv[0]).name
    if name == 'toolchain.py':
        from project.build.a7 import main as build_main
        build_main()
    else:
        from project.build.native import shim
        shim(name, sys.argv[1:])


if __name__ == '__main__':
    main()
