"""Resolve native patch anchors in the mother and apply adapters at final linked VAs."""
from project.analysis import clpc, smartio

from . import legacy_mesa, legacy_sep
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
    members = set(drivers['kept'])
    local = {item.bundle for item in drivers['built']}
    selected = set(drivers['plan'].kext_patches)
    reports = {}
    if 'legacy-sep' in selected and legacy_sep.KEYSTORE in members:
        reports['legacy-sep'] = legacy_sep.apply(path, source)
    if 'legacy-mesa' in selected and legacy_mesa.BUNDLE in local:
        reports['legacy-mesa'] = legacy_mesa.apply(path, source, drivers['directory'])
    if 'clpc' in selected and clpc.PERSONALITY in local and clpc.BUNDLE in members:
        reports['clpc'] = clpc.apply(path, source)
    if 'smartio' in selected and smartio.BUNDLE in members:
        reports['smartio'] = smartio.apply(path, source)
    return reports
