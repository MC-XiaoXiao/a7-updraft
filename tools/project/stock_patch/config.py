"""The self-contained stock-patch configuration format."""
from dataclasses import dataclass
import json
from pathlib import Path

from project.build.drivers import configuration as driver_configuration, driver_plan
from .xnu_patches import KERNEL_PATCHES, KEXT_PATCHES, load_custom_patch, parse_custom_patch

PROFILES = Path(__file__).resolve().parent / 'profiles'


@dataclass(frozen=True)
class StockConfig:
    path: Path
    drivers: tuple
    mother_drivers: tuple[str, ...]
    kernel_patches: tuple
    kext_patches: tuple

    @property
    def patches(self):
        return {'kernel': self.kernel_patches, 'kexts': self.kext_patches}


def _patches(values, names, directory):
    result = []
    for value in values:
        if isinstance(value, dict):
            result.append(parse_custom_patch(value))
        elif value in names:
            result.append(value)
        else:
            candidate = (directory / value).resolve()
            if not (value.endswith('.json') or '/' in value or candidate.exists()):
                raise ValueError(f'unknown built-in patch {value}')
            result.append(load_custom_patch(candidate))
    return tuple(result)


def load_config(board=None, config_path=None, *, ios=None):
    selected_board = board or 'n51ap'
    if config_path is not None:
        path = Path(config_path).resolve()
    else:
        board_file = PROFILES / f'{selected_board}.json'
        path = (board_file if board_file.is_file() else PROFILES / 'default.json').resolve()
    spec = json.loads(path.read_text())
    if 'extends' in spec:
        base = path.parent / spec.pop('extends')
        spec = {**json.loads(base.read_text()), **spec}
    if 'drivers' not in spec or 'mother_drivers' not in spec:
        plan = driver_plan(selected_board, ios=ios)
        extra = spec.pop('extra_mother_drivers', ())
        spec.setdefault('drivers', list(plan['drivers']))
        spec.setdefault('mother_drivers', list(dict.fromkeys([*plan['roots'], *extra])))
    if set(spec) != {'drivers', 'mother_drivers', 'patches'}:
        raise ValueError('profile must contain drivers, mother_drivers (or extra_mother_drivers) and patches')
    patches = spec['patches']
    if set(patches) != {'kernel', 'kexts'}:
        raise ValueError('patches must contain exactly kernel and kexts')
    if not isinstance(spec['drivers'], list) or not isinstance(spec['mother_drivers'], list):
        raise ValueError('drivers and mother_drivers must be lists')
    if any(not isinstance(name, str) for name in spec['mother_drivers']):
        raise ValueError('mother_drivers must contain strings')
    names = {entry['name'] for entry in driver_configuration()['drivers']}
    drivers = []
    for value in spec['drivers']:
        if not isinstance(value, str):
            raise ValueError('drivers must contain strings')
        if value in names:
            drivers.append(value)
            continue
        candidate = (path.parent / value).resolve()
        if value.endswith('.kext') or '/' in value or candidate.exists():
            drivers.append(candidate)
            continue
        raise ValueError(f'unknown driver {value}')
    if not isinstance(patches['kernel'], list) or not isinstance(patches['kexts'], list):
        raise ValueError('patch lists must be lists')
    return StockConfig(path, tuple(drivers), tuple(spec['mother_drivers']),
                       _patches(patches['kernel'], KERNEL_PATCHES, path.parent),
                       _patches(patches['kexts'], KEXT_PATCHES, path.parent))
