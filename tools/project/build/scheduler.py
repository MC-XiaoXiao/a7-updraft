"""Re-prelink a complete N51 boot package with the Clutch kernel, retaining its drivers."""
from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import plistlib
import shutil
import subprocess
import time

from project import ROOT
from project.build.context import BUILD, KERNEL_FILE
from project.analysis import clpc, legacy_sep, smartio
from project.analysis.audio import MachOFile
from project.analysis.verify_kernelcache import validate
from project.build.drivers import prepare


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def package(base_manifest: Path, kernel: Path, output: Path) -> dict:
    base_manifest, kernel, output = base_manifest.resolve(), kernel.resolve(), output.resolve()
    boot = json.loads(base_manifest.read_text())
    base_image = Path(boot['kernelcache'])
    base = base_image.parent
    if output == base or base in output.parents or output in base.parents:
        raise ValueError('output and base package must be separate directories')
    symbols = MachOFile(kernel).symbols
    required = {'_sched_clutch_dispatch', '_thread_group_init', '_thread_group_set_bank',
                '_task_coalition_thread_group_focal_update'}
    if not required <= symbols.keys():
        raise ValueError('kernel lacks Clutch integration: ' + str(sorted(required - symbols.keys())))
    previous = json.loads((base / 'platform-manifest.json').read_text())
    source = Path(previous['source'])
    output.mkdir(parents=True, exist_ok=True)
    kernel_copy = output / 'mach.development.s5l8960x.unstripped'
    if kernel != kernel_copy:
        shutil.copy2(kernel, kernel_copy)
    rebuilt = []
    for name in (base / 'kexts.txt').read_text().splitlines():
        bundle = (base / name).resolve()
        if base.resolve() not in bundle.parents:
            raise ValueError('driver path escapes base package')
        if bundle.is_dir():
            rebuilt.append(bundle)
    record = prepare(source, output, rebuilt, list(dict.fromkeys(previous['roots'])))
    if {r['bundle'] for r in record['members']} != {r['bundle'] for r in previous['members']}:
        raise ValueError('candidate changed the base provider set')
    bindings = output / 'native-symbols.txt'
    shutil.copy2(base / 'native-symbols.txt', bindings)
    raw, image = output / 'kernelcache.n51-clutch.unpatched', output / 'kernelcache.n51-clutch'
    with (output / 'prelink.log').open('w') as log:
        subprocess.run([str(ROOT / 'build/host/kernelcache_patcher/kernelcache_patcher'),
                        str(kernel_copy), str(source), '@' + str(bindings), str(output), str(raw)],
                       check=True, env=dict(os.environ, PYTHONPATH=str(ROOT / 'tools')),
                       stdout=log, stderr=subprocess.STDOUT)
    shutil.copy2(raw, image)
    record['legacy_sep'] = legacy_sep.apply(image, source)
    record['a7_smartio'] = smartio.apply(image, source)
    record['a7_clpc'] = clpc.apply(image, source)
    local = []
    for bundle in rebuilt:
        info = plistlib.loads((bundle / 'Info.plist').read_bytes())
        if info.get('CFBundleExecutable'):
            local.append((info['CFBundleIdentifier'], str(bundle / info['CFBundleExecutable'])))
    verification = validate(image, [], source, kernel_copy, local, False,
                            list(record['native_library_exposures']))
    Path(str(image) + '.verification.json').write_text(json.dumps(verification, indent=2) + '\n')
    if verification['status'] != 'passed' or verification['errors']:
        raise ValueError('candidate verification failed: ' + str(verification['errors']))
    record.update(status='structurally-verified', verification=verification, image=str(image),
                  base_manifest=str(base_manifest))
    (output / 'platform-manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    fallback = output / 'boot-manifest.before-clutch.json'
    shutil.copy2(base_manifest, fallback)
    boot.update(kernelcache=str(image), kernelcache_sha256=digest(image),
                kernel_symbols=str(kernel_copy), kernel_symbols_sha256=digest(kernel_copy),
                full_system_boot_verified=False,
                fallback_manifest=str(fallback))
    boot['scheduler'] = dict(name='clutch', thread_groups=True, runtime_verified=False,
                             source_reference='xnu-7195.141.2 TG/starvation window/pending CPU ageout/blocked accounting, xnu-10002.1.13 warp fix; J96 17H35 native-priority/EDF comparison',
                             fallback_manifest=str(fallback))
    runtime_report = output / 'runtime-verification.json'
    runtime_report.parent.mkdir(parents=True, exist_ok=True)
    if runtime_report.exists():
        previous_runtime = json.loads(runtime_report.read_text())
        if previous_runtime.get('status') != 'awaiting-hardware-test':
            history = runtime_report.parent / 'runtime-history'
            history.mkdir(exist_ok=True)
            shutil.copy2(runtime_report, history / f'{time.time_ns()}.json')
    runtime_report.write_text(json.dumps(dict(
        status='awaiting-hardware-test',
        candidate_kernelcache_sha256=boot['kernelcache_sha256'],
        candidate_kernel_symbols_sha256=boot['kernel_symbols_sha256'],
        structural_verification='passed', providers=len(record['members']),
        full_system_boot_verified=False), indent=2) + '\n')
    boot['runtime_verification'] = str(runtime_report)
    (output / 'boot-manifest.json').write_text(json.dumps(boot, indent=2) + '\n')
    return dict(image=str(image), sha256=digest(image), providers=len(record['members']),
                verification=verification['status'], hardware_verified=False)


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--base-manifest', type=Path, required=True)
    parser.add_argument('--kernel', type=Path, default=BUILD / 'output' / (KERNEL_FILE + '.unstripped'))
    parser.add_argument('--output-directory', type=Path, default=BUILD / 'clutch')
    args = parser.parse_args(argv)
    print(json.dumps(package(args.base_manifest, args.kernel, args.output_directory), indent=2))
    return 0
