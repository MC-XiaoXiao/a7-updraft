"""The prelinker owns layout and relocation. Compatibility adapters use that final layout."""
import os
import subprocess

from project import ROOT
from project.build.cache import build_patcher
from .kext_patches import apply_linked, patch_source
from .models import AssemblyResult, write_json
from .xnu_patches import KERNEL_PATCHES


def assemble(source, kernel, info, applications, drivers, output, recipes=(), *, kernel_recipes=(), jobs=8):
    directory = drivers['directory'].parent
    native = source
    custom = ()
    if recipes:
        native = directory / 'prelink-source.macho'
        custom = patch_source(source, native, recipes)
    patcher = build_patcher(jobs, directory / 'patcher-build.log')
    args = [patcher, kernel, native, '@' + str(drivers['bindings']), drivers['directory'], output,
            '--same-kernel', '--export-symbol', f'_LowResetVectorBase={info.low_reset_vector_base:#x}']
    output.parent.mkdir(parents=True, exist_ok=True)
    with (directory / 'prelink.log').open('w') as log:
        subprocess.run(args, cwd=ROOT, stdout=log, stderr=subprocess.STDOUT, check=True,
                       env=dict(os.environ, PYTHONPATH=str(ROOT / 'tools'), PYTHONDONTWRITEBYTECODE='1'))
    records = apply_linked(output, native, drivers)
    result = AssemblyResult(output, directory / 'stock-patch-manifest.json',
                            tuple(k.bundle for k in drivers['built'] if k.source == 'rebuilt'),
                            tuple(k.bundle for k in drivers['built'] if k.source == 'injected'),
                            drivers['kept'])
    selected_kernel = tuple(item.name for item in applications if item.target == 'xnu' and item.name in KERNEL_PATCHES)
    write_json(result.manifest, dict(mother=info, source=source, kernel=kernel, board=drivers['plan'].board,
                                    excluded=drivers['plan'].excluded, xnu_patches=applications,
                                    kernel_patches=selected_kernel, custom_kernel_patches=kernel_recipes,
                                    kext_patches=records, custom_kext_patches=custom,
                                    result=result, prelink_source=native, prelink_command=args))
    return result
