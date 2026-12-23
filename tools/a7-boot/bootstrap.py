"""Restore the pinned A7 USB tools without retaining generated binaries in source."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


def run(*args, cwd=None):
    subprocess.run(list(map(str, args)), cwd=cwd, check=True)


def digest(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def prepare(jobs):
    manifest = json.loads((HERE / 'sources.json').read_text())
    linker = ROOT / 'tools/prefix/bin/arm-apple-darwin11-ld'
    if not linker.is_file():
        raise RuntimeError('Run ./project.sh bootstrap before preparing USB tools')
    for tool in ('curl', 'git', 'make', 'clang', 'llvm-config', 'patch'):
        if not shutil.which(tool):
            raise RuntimeError(f'Missing host dependency: {tool}')
    for name in ('checkra1n-0.1337.3', 'checkra1n-0.1337.2', 'Pongo-2.6.1.bin'):
        info = manifest['artifacts'][name]
        output = HERE / info['path']
        checkra1n = name.startswith('checkra1n-')
        output.parent.mkdir(parents=True, exist_ok=True)
        if not output.exists():
            part = output.with_suffix('.part')
            try:
                run('curl', '-fLsS', '--retry', '3', '--connect-timeout', '30',
                    '--max-time', '300', info['url'], '-o', part)
                part.replace(output)
            finally:
                part.unlink(missing_ok=True)
        if checkra1n:
            output.chmod(0o755)
    spec = manifest['source_checkouts']['pongoOS-usbfix']
    source = ROOT / spec['path']
    if not source.exists():
        source.parent.mkdir(parents=True, exist_ok=True)
        run('git', 'clone', '--filter=blob:none', '--no-checkout', spec['repository'], source)
        run('git', '-C', source, 'checkout', '--detach', spec['commit'])
    commit = subprocess.check_output(['git', '-C', str(source), 'rev-parse', 'HEAD'], text=True).strip()
    if commit != spec['commit']:
        raise RuntimeError(f'Unexpected PongoOS checkout: {commit}')
    run('git', '-C', source, 'submodule', 'update', '--init', '--recursive')
    newlib = subprocess.check_output(['git', '-C', str(source / 'newlib'), 'rev-parse', 'HEAD'], text=True).strip()
    if newlib != spec['newlib_commit']:
        raise RuntimeError(f'Unexpected newlib checkout: {newlib}')
    original = subprocess.check_output(['git', '-C', str(source), 'show', 'HEAD:scripts/pongoterm.c'])
    for name in spec['patches']:
        patch = ROOT / name
        applied = subprocess.run(['git', '-C', str(source), 'apply', '--reverse', '--check', str(patch)],
                                 stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0
        if not applied:
            run('patch', '-d', source, '-p1', '--batch', '--forward', '-i', patch)
    run('make', '-C', source, f'-j{jobs}', 'build/Pongo.bin', 'CC=clang',
        'EMBEDDED_CC=clang', 'LLVM_CONFIG=llvm-config', f'EMBEDDED_LD={linker}',
        'PONGO_VERSION=' + spec.get('device_version', '2.6.3-f7965441-a7stock1'))
    for artifact_name in ('Pongo-a7stock1.bin', 'Pongo-palera1n-usbfix-f7965441.bin'):
        image = HERE / manifest['artifacts'][artifact_name]['path']
        image.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(source / 'build/Pongo.bin', image)
    # Compile the comparison client directly from the pinned original, leaving
    # an existing patched checkout untouched.
    plain = HERE / 'bin/pongoterm'
    subprocess.run(['clang', '-Wall', '-O3', '-DUSE_LIBUSB=1', '-x', 'c', '-',
                    '-o', str(plain), '-lpthread', '-lusb-1.0'], input=original, check=True)
    run('make', '-C', source / 'scripts', '-B', 'CC=clang')
    shutil.copy2(source / 'scripts/pongoterm', HERE / 'bin/pongoterm-a7')
    names = ('Pongo-a7stock1.bin', 'Pongo-palera1n-usbfix-f7965441.bin', 'pongoterm', 'pongoterm-a7')
    record = {'source_commit': commit, 'newlib_commit': newlib,
              'patches': spec['patches'], 'built_at': datetime.now(timezone.utc).isoformat(),
              'artifacts': {name: {'sha256': digest(HERE / manifest['artifacts'][name]['path'])}
                            for name in names}}
    record['device_version'] = spec.get('device_version', '2.6.3-f7965441-a7stock1')
    (HERE / 'local-artifacts.json').write_text(json.dumps(record, indent=2) + '\n')
    print('A7 USB tools ready')
