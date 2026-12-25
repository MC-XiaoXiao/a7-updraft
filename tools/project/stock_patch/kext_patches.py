"""Resolve native patch anchors in the mother and apply adapters at final linked VAs."""
from project.abi.adapters import apply_stock_adapters

from .macho import MachO
from .xnu_patches import apply_custom_patch


def patch_source(source, output, recipes):
    image = MachO(source.read_bytes())
    buf = bytearray(image.data)
    applications = []
    for recipe in recipes:
        if not recipe.bundle:
            raise ValueError('--kext-patch requires a bundle')
        applications.append(apply_custom_patch(image, buf, recipe))
    output.write_bytes(buf)
    return tuple(applications)


def apply_linked(path, source, drivers):
    return apply_stock_adapters(path, source, drivers)
