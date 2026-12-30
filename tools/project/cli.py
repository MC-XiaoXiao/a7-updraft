"""Apple A7 kernel build and USB debugging tools."""
import argparse
import ctypes
import json
import os
from importlib import import_module
from pathlib import Path
import signal
import subprocess
import sys
import threading

from project import ROOT
from project.build.releases import VERSIONS, ios_profile

_PR_SET_PDEATHSIG = 1
_LIBC = None
if sys.platform == 'linux':
    try:
        _LIBC = ctypes.CDLL(None)
        _LIBC.prctl.argtypes = (ctypes.c_int, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong)
        _LIBC.prctl.restype = ctypes.c_int
    except (OSError, AttributeError):
        _LIBC = None


def _child_pdeathsig(parent_pid: int, sig: int):
    def setup() -> None:
        if _LIBC is not None:
            _LIBC.prctl(_PR_SET_PDEATHSIG, sig, 0, 0, 0)
            if os.getppid() != parent_pid:
                os._exit(1)
    return setup


def _run_child(command: list[str], *, cwd: Path) -> int:
    proc = subprocess.Popen(
        command,
        cwd=cwd,
        preexec_fn=_child_pdeathsig(os.getpid(), signal.SIGTERM) if _LIBC is not None else None,
    )
    previous_handlers: dict[int, object] = {}

    def forward(signum: int, _frame) -> None:
        if proc.poll() is None:
            try:
                proc.send_signal(signum)
            except ProcessLookupError:
                pass
        raise SystemExit(128 + signum)

    if threading.current_thread() is threading.main_thread():
        for sig_name in ('SIGTERM', 'SIGHUP'):
            sig = getattr(signal, sig_name, None)
            if sig is not None:
                prev = signal.getsignal(sig)
                if prev != signal.SIG_IGN:
                    previous_handlers[sig] = prev
                    signal.signal(sig, forward)
    try:
        try:
            return proc.wait()
        except KeyboardInterrupt:
            if proc.poll() is None:
                try:
                    proc.send_signal(signal.SIGINT)
                except ProcessLookupError:
                    pass
            return 130
    finally:
        if proc.poll() is None:
            try:
                proc.wait(timeout=3)
            except (subprocess.TimeoutExpired, BaseException):
                try:
                    proc.kill()
                except ProcessLookupError:
                    pass
                while proc.poll() is None:
                    try:
                        proc.wait()
                    except BaseException:
                        try:
                            proc.kill()
                        except ProcessLookupError:
                            pass
        for sig, handler in previous_handlers.items():
            signal.signal(sig, handler)


# Components with their own arguments parse the remainder of the command line.
BUILD_MODULES = {
    'airdrop': 'project.build.airdrop',
    'boot-dt': 'project.build.boot_dt',
    'binary-patch': 'project.build.binary_patch',
    'camera': 'project.build.camera',
    'commcenter': 'project.build.commcenter',
    'drivers': 'project.build.drivers',
    'gpu': 'project.gpu.build',
    'gpu-userspace': 'project.gpu.package_stack',
    'gpu-bindings': 'project.abi.analyzers.ioaccel',
    'graphics-patch': 'project.build.graphics_patch',
    'ramdisk': 'project.build.ramdisk',
    'runtime-system': 'project.build.runtime_system',
    'scheduler': 'project.build.scheduler',
    'shell': 'project.build.debug_shell',
    'shared-cache-patch': 'project.build.shared_cache_patch',
    'system': 'project.build.system',
    'touch-firmware': 'project.build.touch_firmware',
    'usb-ssh': 'project.build.usb_ssh',
    'wifi': 'project.build.wifi',
    'watch-gallery': 'project.build.watch_gallery',
}


def parser():
    root = argparse.ArgumentParser(prog='./project.sh', description=__doc__)
    root.add_argument('--ios', metavar='VERSION', help='iOS build target')
    commands = root.add_subparsers(dest='command', required=True)
    from project.build.context import BUILD, DEFAULT_BOARD, TARGET
    for name in ('bootstrap', 'build', 'verify'):
        child = commands.add_parser(name, help={
            'bootstrap': 'prepare pinned host tools and the selected SDK',
            'build': 'compile the A7 kernel',
            'verify': 'verify A7 kernel outputs',
        }[name])
        if name != 'bootstrap':
            child.add_argument('component', choices=['kernel', 'kernelcache', *BUILD_MODULES]
                               if name == 'build' else ['kernel', 'kernelcache', 'usb'])
        child.add_argument('--target', choices=[TARGET], default=TARGET)
        child.add_argument('-j', '--jobs', type=int, default=4)
        child.add_argument('--workspace', type=Path, default=BUILD)
    boards = commands.add_parser('boards', help='list board profiles or show one board configuration')
    boards.add_argument('board', nargs='?', help='board identifier')
    ios = commands.add_parser('ios', help='list iOS versions or show the selected version configuration')
    ios.add_argument('version', nargs='?')
    drivers = commands.add_parser('drivers', help='inspect the driver catalog or board defaults')
    actions = drivers.add_subparsers(dest='action', required=True)
    actions.add_parser('list', help='list registered source drivers and native providers')
    plan = actions.add_parser('plan', help='resolve common, platform and board driver selections')
    plan.add_argument('--board', default=DEFAULT_BOARD)
    child = commands.add_parser('device', help='USB status, PongoOS boot and shell')
    child.add_argument('action', choices=['bootstrap', 'info', 'status', 'boot', 'shell', 'console', 'ssh', 'kernel', 'monitor', 'loader', 'trustcache', 'update', 'system', 'touch', 'scheduler'])
    install = commands.add_parser('install', help='apply a package to offline mounted volumes')
    install.add_argument('component', choices=['system'])
    commands.add_parser('abi', help='list or resolve config-driven kernelcache ABI families')
    commands.add_parser('flash', help='prepare, boot SSHRD, flash APFS volumes, and boot/verify A7 devices')
    commands.add_parser('prebuilt', help='fetch, inspect, or package prebuilt A7 kernels and kexts')
    commands.add_parser('dyld-cache', help='extract, pack and rebuild iOS 13–16 arm64 dyld caches')
    commands.add_parser('stock-patch', help='patch a stock arm64 4KB kernelcache for A7 offline')
    return root


def kernelcache_command(action, arguments):
    from project.build import cache
    from project.build.context import BUILD, DEFAULT_BOARD, board_profile
    parser = argparse.ArgumentParser(prog=f'./project.sh {action} kernelcache')
    parser.add_argument('--board', default=DEFAULT_BOARD)
    parser.add_argument('--workspace', type=Path)
    parser.add_argument('--drivers-directory', type=Path, help='directory produced by build drivers')
    parser.add_argument('--source', type=Path, help='decompressed mother kernelcache override')
    parser.add_argument('--kernel-only', action='store_true', help='use a diagnostic kernel without drivers')
    if action == 'build':
        parser.add_argument('-j', '--jobs', type=int, default=4)
    args = parser.parse_args(arguments)
    try:
        workspace = args.workspace or (BUILD if args.kernel_only else ROOT / board_profile(args.board)['workspace'])
    except ValueError as error:
        parser.error(str(error))
    options = dict(board=args.board, drivers_directory=args.drivers_directory,
                   kernel_only=args.kernel_only, source=args.source)
    if action == 'build':
        if args.jobs < 1:
            parser.error('jobs must be positive')
        cache.package(args.jobs, workspace, **options)
    else:
        cache.verify(workspace, **options)
    return 0


def main(argv=None):
    arguments = list(sys.argv[1:] if argv is None else argv)
    target = argparse.ArgumentParser(add_help=False, allow_abbrev=False)
    target.add_argument('--ios', metavar='VERSION')
    selection, arguments = target.parse_known_args(arguments)
    try:
        release = ios_profile(selection.ios)
    except ValueError as error:
        target.error(str(error))
    if selection.ios:
        os.environ['A7_IOS_TARGET'] = selection.ios
        if 'project.build.context' in sys.modules:
            sys.modules['project.build.context'].activate(selection.ios)
    if not arguments:
        parser().print_help()
        return 0
    if arguments[:1] == ['abi']:
        from project.abi.cli import main as abi_main
        return abi_main(arguments[1:])
    if arguments[:1] == ['flash']:
        from project.device.flash import main as flash_main
        return flash_main(arguments[1:])
    if arguments[:1] == ['prebuilt']:
        from project.build.prebuilt import main as prebuilt_main
        return prebuilt_main(arguments[1:])
    if len(arguments) >= 2 and arguments[0] in ('build', 'verify') and arguments[1] == 'kernelcache':
        return kernelcache_command(arguments[0], arguments[2:])
    if arguments[:1] == ['dyld-cache']:
        from project.dyld.cache import main as dyld_cache
        return dyld_cache(arguments[1:])
    if arguments[:1] == ['stock-patch']:
        from project.stock_patch.cli import main as stock_patch
        return stock_patch(arguments[1:])
    if arguments[:2] == ['install', 'system']:
        from project.device.system import main as install_system
        return install_system(arguments[2:])
    if arguments[:2] == ['verify', 'usb']:
        from project.analysis.usb import main as verify_usb
        return verify_usb(arguments[2:])
    if len(arguments) >= 2 and arguments[0] == 'build' and arguments[1] in BUILD_MODULES:
        component = import_module(BUILD_MODULES[arguments[1]])
        return component.main(arguments[2:])
    if arguments[:2] == ['device', 'scheduler']:
        return subprocess.call([sys.executable, str(ROOT / 'tools/a7-boot/scheduler.py'), *arguments[2:]], cwd=ROOT)
    if arguments[:2] == ['device', 'console']:
        return subprocess.call([sys.executable, str(ROOT / 'tools/a7-boot/console.py'), *arguments[2:]], cwd=ROOT)
    if arguments[:2] == ['device', 'ssh']:
        return subprocess.call([sys.executable, str(ROOT / 'tools/a7-boot/usb_ssh.py'), *arguments[2:]], cwd=ROOT)
    if arguments[:2] == ['device', 'trustcache']:
        return subprocess.call([sys.executable, str(ROOT / 'tools/a7-boot/runtime_trust.py'), *arguments[2:]], cwd=ROOT)
    if arguments[:2] == ['device', 'update']:
        return subprocess.call([sys.executable, str(ROOT / 'tools/a7-boot/runtime_update.py'), *arguments[2:]], cwd=ROOT)
    if arguments[:2] == ['device', 'system']:
        return subprocess.call([sys.executable, str(ROOT / 'tools/a7-boot/runtime_system.py'), *arguments[2:]], cwd=ROOT)
    if arguments[:2] == ['device', 'touch']:
        return subprocess.call([sys.executable, str(ROOT / 'tools/a7-boot/touch.py'), *arguments[2:]], cwd=ROOT)
    if len(arguments) >= 2 and arguments[0] == 'device' and arguments[1] in ('kernel', 'monitor', 'loader'):
        action = arguments[1]
        script = 'build_loader.py' if action == 'loader' else 'kernel_debug.py'
        extra = ['--monitor-only'] if action == 'monitor' else []
        return subprocess.call([sys.executable, str(ROOT / 'tools/a7-boot' / script),
                                *extra, *arguments[2:]], cwd=ROOT)
    if len(arguments) >= 2 and arguments[0] == 'device' and arguments[1] in (
            'bootstrap', 'info', 'status', 'boot', 'shell'):
        action = 'status' if arguments[1] == 'info' else arguments[1]
        return _run_child([sys.executable, str(ROOT / 'tools/a7-boot/boot.py'),
                           action, *arguments[2:]], cwd=ROOT)
    command_parser = parser()
    args = command_parser.parse_args(arguments)
    if args.command in ('ios', 'boards', 'drivers'):
        from project.build.context import board_profile, board_profiles
        from project.build.drivers import driver_catalog, driver_plan
        try:
            if args.command == 'ios':
                result = ios_profile(args.version) if args.version else {
                    'selected': release['version'],
                    'selected_series': release['series'],
                    'series': VERSIONS['series'],
                    'default_releases': VERSIONS['default_releases'],
                    'releases': VERSIONS['releases'],
                    'versions': VERSIONS['versions'],
                }
            elif args.command == 'boards':
                result = board_profile(args.board) if args.board else list(board_profiles())
            elif args.action == 'list':
                result = driver_catalog()
            else:
                plan = driver_plan(args.board)
                result = {key: plan[key] for key in ('board', 'ios', 'build', 'layers', 'default',
                                                     'optional', 'ipsw', 'output_directory')}
        except ValueError as error:
            command_parser.error(str(error))
        print(json.dumps(result, indent=2))
        return 0
    if args.jobs < 1:
        command_parser.error('jobs must be positive')
    if args.command != 'bootstrap' and args.component != 'kernel':
        command_parser.error(f'place {args.component} immediately after {args.command}')
    command = [sys.executable, '-m', 'project.build.a7', args.command,
               '-j', str(args.jobs), '--workspace', str(args.workspace)]
    return subprocess.call(command, cwd=ROOT)
