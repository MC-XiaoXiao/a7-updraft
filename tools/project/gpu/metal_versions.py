"""Apply standalone user-driver changes registered alongside the runtime and compiler."""
import importlib
from pathlib import Path
import re

from kernel_abi import MachO
from project import ROOT


def patch_metal_versions(path):
    registry = ROOT / 'drivers/gpu/user/AGXMetalVersions.def'
    patched = []
    for line in registry.read_text().splitlines():
        if not line.startswith('AGX_METAL_VERSION('):
            continue
        major, minor, _, _, module = re.fullmatch(
            r'AGX_METAL_VERSION\((\d+),\s*(\d+),\s*(\w+),\s*"([^"]+)",\s*(\w+)\)', line).groups()
        if module != 'none':
            image = MachO(path)
            data = bytearray(image.data)
            importlib.import_module(module).apply(image, data)
            path.write_bytes(data)
            patched.append(f'{major}.{minor}')
    return patched
