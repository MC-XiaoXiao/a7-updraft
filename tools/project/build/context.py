"""Paths, resolved build context, and board profiles for host builds."""
from __future__ import annotations

from dataclasses import dataclass
import json
import os
from pathlib import Path

from project import ROOT
from project.build.releases import (
    DEFAULT_RELEASES,
    firmware_directory,
    firmware_input,
    ios_profile,
    kernel_configuration,
    target_workspace,
)

TOOLS = ROOT / 'tools'
DEPS = ROOT / 'build/deps'
PREFIX = TOOLS / 'prefix'
BIN = PREFIX / 'bin'
XNU_CLANG = ROOT / 'build/host/clang-xnu/bin/clang'
SELF = TOOLS / 'project/build/toolchain.py'
LOCK = TOOLS / 'dependencies-a7.json'
JOBS = max(1, min(4, os.cpu_count() or 1))


@dataclass(frozen=True)
class BuildContext:
    root: Path
    release: dict
    xnu_config: dict
    platform: str
    platform_dir: Path
    patch_dir: Path
    board_registry: Path
    default_board: str
    src: Path
    tools: Path
    libdispatch: Path
    libplatform: Path
    prefix: Path
    bin: Path
    build: Path
    sdk_source: Path
    sdk: Path
    obj: Path
    target: str
    config: Path
    kernel_file: str

    @classmethod
    def resolve(cls, ios: str | None = None, *, workspace: Path | None = None) -> 'BuildContext':
        release = ios_profile(ios)
        xnu_config = kernel_configuration(release)
        build = (workspace.resolve() if workspace is not None
                 else target_workspace(ROOT / 'build' / release['platform'], release['version']))
        sdk = Path(os.environ.get('XNU_KERNEL_SDK', build / 'sdk' / f"iPhoneOS{release['sdk']}.kernel.sdk"))
        obj = build / 'obj' / f"xnu-{release['xnu']}"
        make_config = xnu_config['make']
        target = make_config['MACHINE_CONFIGS']
        config = obj / make_config['BUILD_CONFIGS'].replace('^', '_')
        kernel_file = f"mach.{make_config['KERNEL_CONFIGS'].lower()}.{target.lower()}"
        return cls(
            root=ROOT,
            release=release,
            xnu_config=xnu_config,
            platform=release['platform'],
            platform_dir=ROOT / release['platform_dir'],
            patch_dir=ROOT / release['patch_dir'],
            board_registry=ROOT / release['board_registry'],
            default_board=release['default_board'],
            src=ROOT / release['kernel_source'],
            tools=TOOLS,
            libdispatch=DEPS / xnu_config.get('libdispatch', 'libdispatch-1173.100.2'),
            libplatform=DEPS / xnu_config.get('libplatform', 'libplatform-220.100.1'),
            prefix=PREFIX,
            bin=BIN,
            build=build,
            sdk_source=TOOLS / 'sdk' / release['sdk_source']['directory'],
            sdk=sdk,
            obj=obj,
            target=target,
            config=config,
            kernel_file=kernel_file,
        )

    def board_workspace(self, board: str | None = None) -> Path:
        profile = board_profile(board or self.default_board, self.release['version'])
        return ROOT / profile['workspace']

    def default_kernel_symbols(self) -> Path:
        direct = self.build / 'output' / (self.kernel_file + '.unstripped')
        if direct.is_file():
            return direct
        default_ver = DEFAULT_RELEASES.get(self.release['series'])
        if default_ver:
            fallback = (target_workspace(self.root / 'build' / self.platform, default_ver)
                        / 'output' / (self.kernel_file + '.unstripped'))
            if fallback.is_file():
                return fallback
        return direct


def activate(ios: str | None = None, *, workspace: Path | None = None) -> BuildContext:
    global CONTEXT, RELEASE, SRC, XNU_CONFIG, PLATFORM, PLATFORM_DIR, PATCH_DIR
    global BOARD_REGISTRY, DEFAULT_BOARD, BOARDS, PLATFORMS
    global LIBDISPATCH, LIBPLATFORM, BUILD, SDK_SOURCE, SDK, OBJ, TARGET, CONFIG, KERNEL_FILE
    ctx = BuildContext.resolve(ios, workspace=workspace)
    CONTEXT = ctx
    RELEASE = ctx.release
    SRC = ctx.src
    XNU_CONFIG = ctx.xnu_config
    PLATFORM = ctx.platform
    PLATFORM_DIR = ctx.platform_dir
    PATCH_DIR = ctx.patch_dir
    BOARD_REGISTRY = ctx.board_registry
    DEFAULT_BOARD = ctx.default_board
    BOARDS = ctx.board_registry.parent
    PLATFORMS = ctx.platform_dir.parent
    LIBDISPATCH = ctx.libdispatch
    LIBPLATFORM = ctx.libplatform
    BUILD = ctx.build
    SDK_SOURCE = ctx.sdk_source
    SDK = ctx.sdk
    OBJ = ctx.obj
    TARGET = ctx.target
    CONFIG = ctx.config
    KERNEL_FILE = ctx.kernel_file
    return ctx


def _load_profile(path: Path, boards_root: Path, seen: set[Path] | None = None) -> dict:
    resolved = path.resolve()
    seen = set() if seen is None else seen
    if resolved in seen:
        raise ValueError(f'cyclic board profile inheritance: {path}')
    seen.add(resolved)
    data = json.loads(resolved.read_text())
    parent = data.pop('extends', None)
    if parent is None:
        return data
    parent_path = (resolved.parent / parent) if (resolved.parent / parent).is_file() else (boards_root / parent)
    base = _load_profile(parent_path, boards_root, seen)
    return {**base, **data}


def board_profiles(ios=None) -> dict[str, dict]:
    release = ios_profile(ios)
    registry_path = ROOT / release['board_registry']
    boards_root = registry_path.parent
    registry = json.loads(registry_path.read_text())
    families = registry.get('families', {})
    family_overrides = release.get('family_overrides', {})
    release_boards = release.get('board_overrides', {})
    profiles = {}
    for board, identity in registry['boards'].items():
        family = identity.get('family')
        family_defaults = families.get(family, {}) if family else {}
        overrides = _load_profile(boards_root / identity['profile'], boards_root) if 'profile' in identity else {}
        family_release = family_overrides.get(family, {}) if family else {}
        profile = {**registry['defaults'], **family_defaults, **identity, **overrides,
                   **family_release, **release_boards.get(board, {}), 'board': board}
        profile['roles'] = {}
        for layer in (release, family_defaults, identity, overrides, family_release, release_boards.get(board, {})):
            profile['roles'].update(layer.get('roles', {}))
        fields = {'board': board, 'board_code': profile.get('board_code', board.removesuffix('ap').upper())}
        for key in ('device_tree', 'wifi_firmware_manifest', 'matching_reference', 'evidence', 'system_resources', 'drivers'):
            if isinstance(profile.get(key), str) and '{' in profile[key]:
                profile[key] = profile[key].format_map(fields)
        profile['workspace'] = str(Path(profile['workspace'].format_map(fields)) /
                                   (release.get('workspace_subdir') or release['build'] or release['version']))
        profiles[board] = profile
    return profiles


def board_profile(board: str | None = None, ios=None) -> dict:
    selected = (board or DEFAULT_BOARD).lower()
    try:
        return board_profiles(ios)[selected]
    except KeyError:
        raise ValueError(f'unknown A7 board {board!r}') from None


activate()
