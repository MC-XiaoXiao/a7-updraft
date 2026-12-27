"""Stage the repository's A7 public and private headers with installhdrs only."""
import json
import os
from pathlib import Path
import shutil
import subprocess

from project import ROOT
from project.build import context, kernel, native
from project.build.context import BIN, DEPS, LOCK, TOOLS

FRAMEWORK = Path('System/Library/Frameworks/Kernel.framework/Versions/A')


def headers_dir():
    return ROOT / 'build/stock-patch/headers' / f"xnu-{context.RELEASE['xnu']}"


def prepare_headers(directory=None, jobs=8):
    directory = (directory or headers_dir()).resolve()
    SDK, XNU = context.SDK_SOURCE, context.SRC
    framework = directory / FRAMEWORK
    stamp = directory / '.installed'
    if stamp.exists():
        return framework
    kernel.ensure_source()
    native.aliases()
    obj = directory / 'obj'
    platform = obj / 'platform/iPhoneOS.platform'
    platform.mkdir(parents=True, exist_ok=True)
    sdk = obj / 'sdk'
    libexec = sdk / 'usr/local/libexec'
    libexec.mkdir(parents=True, exist_ok=True)
    for path in (SDK / 'usr/include', SDK / 'usr/lib', SDK / 'System'):
        link = sdk / path.relative_to(SDK)
        if not link.exists():
            link.symlink_to(path)
    tool = DEPS / 'AvailabilityVersions/availability'
    version = json.loads(LOCK.read_text())['AvailabilityVersions']['version']
    output = libexec / 'availability.pl'
    subprocess.run([native.host('python3'), tool, '--av_version', version, '--preprocess', tool, output], check=True)
    output.chmod(0o755)
    release = context.RELEASE
    settings = dict(context.XNU_CONFIG['make'])
    settings.update(
        OBJROOT=obj, DSTROOT=directory, SYMROOT=obj / 'sym', PLATFORM='iPhoneOS',
        PLATFORMPATH=platform, KDKROOT='', SDKROOT='iphoneos', SDKROOT_RESOLVED=sdk,
        HOST_SDKROOT_RESOLVED='/', SDKVERSION=release['sdk'],
        RC_DARWIN_KERNEL_VERSION=release['darwin'], RC_ProjectSourceVersion=release['xnu'],
        RC_ProjectNameAndSourceVersion=f"xnu-{release['xnu']}",
        SYSCTL_HW_PHYSICALCPU=jobs, SYSCTL_HW_LOGICALCPU=jobs, MEMORY_SIZE=8589934592,
        MAKEJOBS=f'-j{jobs}', HOST_CODESIGN=native.host('true'),
        HOST_CODESIGN_ALLOCATE=native.host('false'), HOST_FLEX=native.host('flex'),
        HOST_BISON=native.host('bison'), HOST_GM4=native.host('m4'), HOST_OS_VERSION='6.0',
        EMBEDDED_DEVICE_MAP=native.host('false'), USE_BINARY_PLIST=0,
        MIGCOM=BIN.parent / 'libexec/migcom', MIGCC=BIN / 'clang-arm64',
        DEPLOYMENT_TARGET_FLAGS=f"-miphoneos-version-min={release['version']} -DXNU_TARGET_OS_IOS")
    for key, name in dict(XCRUN='xcrun', CC='clang-arm64', CXX='clang++-arm64', HOST_CC='host-cc',
                          MIG='mig', IIG='iig', PLUTIL='plutil', UNIFDEF='unifdef',
                          MAKEKDEBUGEVENTS='makekdebugevents').items():
        settings[key] = BIN / name
    env = dict(os.environ, PATH=f"{BIN}:{os.environ['PATH']}", XNU_KERNEL_SDK=str(sdk),
               XNU_MACHINE_CONFIG=context.TARGET, PYTHONDONTWRITEBYTECODE='1')
    with (directory / 'installhdrs.log').open('w') as log:
        subprocess.run(['make', '-C', XNU, f'-j{jobs}', 'installhdrs',
                        *(f'{k}={v}' for k, v in settings.items())],
                       env=env, stdout=log, stderr=subprocess.STDOUT, check=True)
    (directory / 'kmod').mkdir(exist_ok=True)
    for name in ('c_start.c', 'c_stop.c'):
        shutil.copyfile(XNU / 'libkern/kmod' / name, directory / 'kmod' / name)
    stamp.touch()
    return framework
