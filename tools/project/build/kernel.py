"""Common make arguments and source bootstrap for the A7 kernel build."""
import os
from pathlib import Path
import shlex
import subprocess
import tempfile

from project.build import context as build_state


def ensure_source(destination: Path | None = None, *, xnu: str | None = None) -> Path:
    """Populate the patched XNU source tree from Apple's tag tarball and patches/kernel/."""
    version = xnu or build_state.RELEASE['xnu']
    target = destination or build_state.SRC
    if (target / 'Makefile').is_file():
        return target
    tag = f'xnu-{version}'
    cache = build_state.TOOLS / 'cache' / f'{tag}.tar.gz'
    cache.parent.mkdir(parents=True, exist_ok=True)
    if not cache.is_file():
        url = f'https://github.com/apple-oss-distributions/xnu/archive/refs/tags/{tag}.tar.gz'
        part = cache.with_suffix('.part')
        subprocess.run(['curl', '-fSL', '-o', part, url], check=True)
        part.replace(cache)
    target.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=target.parent, prefix=f'.{tag}-') as work:
        staging = Path(work)
        subprocess.run(['tar', '-xzf', cache, '-C', staging], check=True)
        tree = next(staging.iterdir())
        patch_dir = build_state.ROOT / 'patches/kernel' / tag
        git_env = {k: v for k, v in os.environ.items() if k not in ('GIT_DIR', 'GIT_WORK_TREE', 'GIT_INDEX_FILE')}
        git_env['GIT_CEILING_DIRECTORIES'] = str(staging.resolve())
        for patch in sorted(patch_dir.glob('*.patch')):
            subprocess.run(['git', 'apply', str(patch)], cwd=tree, env=git_env, check=True)
        tree.replace(target)
    return target


def make_args(jobs):
    from project.build import native as _component_native
    release = build_state.RELEASE
    values = {
        'SHELL': '/bin/bash',
        'SYSCTL_HW_PHYSICALCPU': jobs, 'SYSCTL_HW_LOGICALCPU': jobs,
        'MEMORY_SIZE': 8589934592, 'MAKEJOBS': f'-j{jobs}',
        'SDKROOT': 'iphoneos', 'SDKROOT_RESOLVED': build_state.SDK, 'HOST_SDKROOT_RESOLVED': '/',
        'PLATFORM': 'iPhoneOS', 'PLATFORMPATH': build_state.BUILD / 'obj/platform/iPhoneOS.platform',
        'KDKROOT': '',
        'XCRUN': build_state.BIN / 'xcrun', 'CC': build_state.BIN / 'clang-arm64', 'CXX': build_state.BIN / 'clang++-arm64',
        'HOST_CC': build_state.BIN / 'host-cc', 'MIG': build_state.BIN / 'mig', 'MIGCOM': build_state.PREFIX / 'libexec/migcom',
        'MIGCC': build_state.BIN / 'clang-arm64', 'IIG': build_state.BIN / 'iig', 'PLUTIL': build_state.BIN / 'plutil',
        'UNIFDEF': build_state.BIN / 'unifdef', 'HOST_FLEX': _component_native.host('flex'), 'HOST_BISON': _component_native.host('bison'),
        'HOST_GM4': _component_native.host('m4'), 'HOST_OS_VERSION': '6.0', 'HOST_CODESIGN': _component_native.host('true'),
        'HOST_CODESIGN_ALLOCATE': _component_native.host('false'), 'EMBEDDED_DEVICE_MAP': _component_native.host('false'),
        'CTFCONVERT': _component_native.host('false'), 'CTFMERGE': _component_native.host('false'),
        'MAKEKDEBUGEVENTS': build_state.BIN / 'makekdebugevents',
        'OBJROOT': build_state.OBJ, 'DSTROOT': build_state.BUILD / 'obj/dst', 'SYMROOT': build_state.BUILD / 'obj/sym',
        'DO_CTFMERGE': 0,
        'USE_BINARY_PLIST': 0,
        'CFLAGS_EXTRA': f'-DOS_FIREHOSE_SPI=1 -I{build_state.TOOLS}/compat',
    }
    values.update(build_state.XNU_CONFIG['make'])
    values.update(SDKVERSION=release['sdk'], RC_DARWIN_KERNEL_VERSION=release['darwin'],
                  RC_ProjectSourceVersion=release['xnu'],
                  RC_ProjectNameAndSourceVersion=f"xnu-{release['xnu']}",
                  DEPLOYMENT_TARGET_FLAGS=f"-miphoneos-version-min={release['version']} -DXNU_TARGET_OS_IOS",
                  LDFLAGS_KERNEL_DEVELOPMENT=f"-isysroot {shlex.quote(str(build_state.SDK))} "
                                            f"-Wl,-source_version,{release['xnu']}",
                  DSYMUTIL=_component_native.host('dsymutil'))
    for name in ('strip', 'lipo', 'libtool', 'nm', 'nmedit', 'ctf_insert'):
        values[name.upper().replace('CTF_INSERT', 'CTFINSERT')] = build_state.BIN / ('arm-apple-darwin11-' + name)
    return [f'{key}={value}' for key, value in values.items()]
