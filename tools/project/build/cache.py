"""Link and verify kernelcaches from packaged A7 driver inputs."""
from dataclasses import dataclass
import json
import os
from pathlib import Path
import plistlib
import shutil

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


def load_drivers(board, drivers_directory):
    from project.analysis import kernel_patch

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
        source, kernel = Path(record['source']), Path(record['kernel'])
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


def package(jobs, workspace, *, board=state.DEFAULT_BOARD, drivers_directory=None, kernel_only=False):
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

    drivers = load_drivers(board, drivers_directory)
    record = drivers.record
    output = workspace / 'output' / record['driver_plan']['output']
    output.parent.mkdir(parents=True, exist_ok=True)
    patcher = build_patcher(jobs, log)
    clpc_selected = any(member['bundle'] == 'com.apple.driver.AppleS5L8960XCLPC' for member in record['members'])
    smartio_firmware = record.get('a7_smartio_firmware')
    from project.analysis import kernel_patch

    recipes = drivers.kernel_recipes
    linked_output = output.with_suffix(output.suffix + '.unpatched') if clpc_selected or smartio_firmware or recipes else output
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
            if smartio_firmware:
                from project.analysis import smartio

                result['a7_smartio'] = smartio.apply(pending, drivers.source)
            if clpc_selected:
                from project.analysis import clpc

                result['a7_clpc'] = clpc.apply(pending, drivers.source)
            verification = drivers.verify(pending)
            pending.replace(output)
            verification_path(output).write_text(json.dumps(verification, indent=2) + '\n')
        finally:
            pending.unlink(missing_ok=True)
    result['verification'] = json.loads(verification_path(output).read_text())
    print(json.dumps(result, indent=2))
    return result


def verify(workspace, *, board=state.DEFAULT_BOARD, drivers_directory=None, kernel_only=False):
    workspace = workspace.resolve()
    if kernel_only:
        from project.analysis.verify_kernelcache import validate

        output = workspace / 'output/kernelcache.a7-debug'
        result = validate(output, local=workspace / 'output' / (state.KERNEL_FILE + '.unstripped'),
                          allow_empty_kexts=True)
    else:
        drivers = load_drivers(board, drivers_directory)
        output = workspace / 'output' / drivers.record['driver_plan']['output']
        result = drivers.verify(output)
    verification_path(output).write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))
    return result
