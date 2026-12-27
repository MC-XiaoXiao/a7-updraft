"""Link and verify kernelcaches from packaged A7 driver inputs."""
from dataclasses import dataclass
import hashlib
import json
import os
from pathlib import Path
import plistlib
import shutil

from project.abi.adapters import apply_build_adapters, select_build_adapters
from project.build import context as state, native


@dataclass(frozen=True)
class DriverPackage:
    directory: Path
    record: dict
    source: Path
    kernel: Path
    bindings: Path | None
    local_kexts: list[tuple[str, str]]
    kernel_recipes: list[Path]

    def verify(self, image: Path) -> dict:
        from project.analysis.verify_kernelcache import validate

        return validate(image, [member['bundle'] for member in self.record['members']],
                        self.source, self.kernel, self.local_kexts,
                        native_libraries=self.record['native_library_exposures'],
                        kernel_recipes=self.kernel_recipes)


def load_drivers(board, drivers_directory, *, source=None, kernel=None):
    from project.analysis import kernel_patch
    from project.build.ipsw import mother_kernelcache

    profile = state.board_profile(board)
    board, ios = profile['board'], state.RELEASE['version']
    directory = (drivers_directory or state.ROOT / profile['workspace'] / 'drivers').resolve()
    instruction = f'Run ./project.sh --ios {ios} build drivers --board {board} first'
    try:
        record = json.loads((directory / 'platform-manifest.json').read_text())
        if record['status'] != 'drivers-packaged':
            raise ValueError(f'{directory} has no packaged drivers. {instruction}.')
        if (record['board'], record['ios'], record['build']) != (board, ios, state.RELEASE['build']):
            raise ValueError(f'{directory} is packaged for {record["board"]} iOS {record["ios"]}. {instruction}.')
        if 'a7_smartio_firmware' not in record and record.get('a7_smartio_source'):
            raise ValueError(f'{directory} predates the packaged SmartIO firmware. {instruction}.')
        if source is not None:
            resolved_source = Path(source).expanduser().resolve()
        elif record.get('source') and Path(record['source']).is_file():
            resolved_source = Path(record['source'])
        else:
            resolved_source = mother_kernelcache(ios)
        if record.get('source_sha256') and native.digest(resolved_source) != record['source_sha256']:
            raise ValueError(
                f'{directory} drivers were built for a different mother kernelcache ABI '
                f'(expected {record["source_sha256"][:12]}). {instruction}.'
            )
        if kernel is not None:
            resolved_kernel = Path(kernel).expanduser().resolve()
        elif record.get('kernel') and Path(record['kernel']).is_file():
            resolved_kernel = Path(record['kernel'])
        else:
            resolved_kernel = state.CONTEXT.default_kernel_symbols()
        if record.get('kernel_sha256') and native.digest(resolved_kernel) != record['kernel_sha256']:
            raise ValueError(
                f'{directory} drivers do not match kernel {resolved_kernel} '
                f'(expected {record["kernel_sha256"][:12]}). {instruction}.'
            )
        source, kernel = resolved_source, resolved_kernel
        bindings = directory / record['bindings'] if record['bindings'] else None
        files = (directory / record['kexts']).read_text().splitlines()
        local_kexts = []
        for filename, member in zip(files, record['members'], strict=True):
            if member['source'] == 'rebuilt':
                bundle = directory / filename
                info = plistlib.loads((bundle / 'Info.plist').read_bytes())
                if 'CFBundleExecutable' in info:
                    local_kexts.append((member['bundle'], str(bundle / info['CFBundleExecutable'])))
    except FileNotFoundError as error:
        raise ValueError(f'Missing driver package input {error.filename}. {instruction}.') from None
    recipes = kernel_patch.select(source, record['members'])
    recipes.extend(state.ROOT / recipe for recipe in profile.get('kernel_recipes', ()))
    return DriverPackage(directory, record, source, kernel, bindings, local_kexts, recipes)


def build_patcher(jobs, log):
    directory = state.ROOT / 'build/host/kernelcache_patcher'
    native.run(['cmake', '-S', state.TOOLS / 'kernelcache_patcher', '-B', directory,
                '-DCMAKE_BUILD_TYPE=Release'], log=log)
    native.run(['cmake', '--build', directory, f'-j{jobs}'], log=log)
    return directory / 'kernelcache_patcher'


def verification_path(image):
    return image.with_name(image.name + '.verification.json')


def inputs_digest(board: str, release: dict, kernel_sha: str, *, debug: bool = False) -> str:
    """Hash driver selection, driver/ABI sources, patches, and kernelcache build tooling."""
    from project.build import drivers as drivers_mod

    profile = state.board_profile(board, release['version'])
    plan = drivers_mod.driver_plan(board, ios=release['version'])
    selected = list(dict.fromkeys([*plan['default']['rebuilt'], 'A7DebugUSB'])) if debug else list(plan['drivers'])
    entries = drivers_mod.source_entries(drivers_mod.configuration(), selected, release['version'])
    hasher = hashlib.sha256()
    hasher.update(json.dumps({
        'board': plan['board'],
        'ios': release['version'],
        'build': release['build'],
        'sdk': release['sdk'],
        'debug': debug,
        'kernel_sha256': kernel_sha,
        'drivers': selected,
        'roots': plan['roots'],
        'kernel_patches': release.get('patches', {}).get('kernel', []),
        'board_kernel_recipes': profile.get('kernel_recipes', []),
    }, sort_keys=True).encode())

    paths: set[Path] = {drivers_mod.CATALOG}
    for entry in entries:
        paths.add(entry['recipe'])
        paths.update(p for p in entry['source'].rglob('*') if p.is_file())
        for inc in entry.get('include_dirs', ()):
            inc_dir = (entry['recipe'].parent / inc).resolve()
            if inc_dir.is_dir():
                paths.update(p for p in inc_dir.rglob('*') if p.is_file())
    for folder in (
        state.ROOT / 'drivers/include',
        state.ROOT / 'abi/families',
        state.ROOT / 'patches/platforms' / release['platform'],
    ):
        if folder.is_dir():
            paths.update(p for p in folder.rglob('*') if p.is_file())
    abi_dir = state.TOOLS / 'project/abi'
    if abi_dir.is_dir():
        paths.update(p for p in abi_dir.rglob('*.py') if p.is_file())
    for helper in ('drivers.py', 'kext.py', 'cache.py', 'kernel_patch.py'):
        p = state.TOOLS / 'project/build' / helper
        if p.is_file():
            paths.add(p)
    patcher_dir = state.TOOLS / 'kernelcache_patcher'
    if patcher_dir.is_dir():
        for pattern in ('*.cpp', '*.hpp', '*.h', 'CMakeLists.txt'):
            paths.update(p for p in patcher_dir.rglob(pattern) if p.is_file())

    for path in sorted(paths):
        hasher.update(str(path.relative_to(state.ROOT)).encode() + b'\0')
        with path.open('rb') as stream:
            hasher.update(hashlib.file_digest(stream, 'sha256').digest())
    return hasher.hexdigest()


def package(jobs, workspace, *, board=state.DEFAULT_BOARD, drivers_directory=None, kernel_only=False, source=None):
    workspace = workspace.resolve()
    log = workspace / 'logs/kernelcache-patcher.log'
    env = dict(os.environ, PYTHONPATH=str(state.TOOLS))
    if kernel_only:
        patcher = build_patcher(jobs, log)
        selected = workspace / 'diagnostic-kexts'
        selected.mkdir(parents=True, exist_ok=True)
        (selected / 'kexts.txt').write_text('')
        kernel = workspace / 'output' / (state.KERNEL_FILE + '.unstripped')
        output = workspace / 'output/kernelcache.a7-debug'
        native.run([patcher, kernel, kernel, '-', selected, output, '--kernel-only'], log=log, env=env)
        print(output)
        return {'image': str(output)}

    drivers = load_drivers(board, drivers_directory, source=source)
    record = drivers.record
    output = workspace / 'output' / record['driver_plan']['output']
    output.parent.mkdir(parents=True, exist_ok=True)
    patcher = build_patcher(jobs, log)
    adapters = select_build_adapters(record)

    from project.build import kernel_patch

    recipes = drivers.kernel_recipes
    linked_output = output.with_suffix(output.suffix + '.unpatched') if adapters or recipes else output
    binding_argument = '@' + str(drivers.bindings) if drivers.bindings else '-'
    native.run([patcher, drivers.kernel, drivers.source, binding_argument, drivers.directory, linked_output],
               cwd=state.ROOT, log=log, env=env)

    result = {'status': 'structurally-verified', 'image': str(output), 'board': record['board'],
              'ios': record['ios'], 'build': record['build'], 'driver_manifest': str(drivers.directory / 'platform-manifest.json')}
    if linked_output != output:
        pending = output.with_suffix(output.suffix + '.pending')
        shutil.copyfile(linked_output, pending)
        try:
            if recipes:
                result['kernel_patches'] = [kernel_patch.apply(pending, drivers.source, recipe)
                                            for recipe in recipes]
            result.update(apply_build_adapters(adapters, pending, drivers.source, drivers.directory))
            verification = drivers.verify(pending)
            pending.replace(output)
            verification_path(output).write_text(json.dumps(verification, indent=2) + '\n')
        finally:
            pending.unlink(missing_ok=True)
    else:
        verification = drivers.verify(output)
        verification_path(output).write_text(json.dumps(verification, indent=2) + '\n')
    result['verification'] = verification
    print(json.dumps(result, indent=2))
    return result


def verify(workspace, *, board=state.DEFAULT_BOARD, drivers_directory=None, kernel_only=False, source=None):
    workspace = workspace.resolve()
    if kernel_only:
        from project.analysis.verify_kernelcache import validate

        output = workspace / 'output/kernelcache.a7-debug'
        result = validate(output, local=workspace / 'output' / (state.KERNEL_FILE + '.unstripped'),
                          allow_empty_kexts=True)
    else:
        drivers = load_drivers(board, drivers_directory, source=source)
        output = workspace / 'output' / drivers.record['driver_plan']['output']
        result = drivers.verify(output)
    verification_path(output).write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))
    return result
