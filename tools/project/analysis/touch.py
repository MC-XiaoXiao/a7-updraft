"""Verify the N51 touch candidate and stage its System firmware offline."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import struct

from project import ROOT
from project.analysis.smartio import host_bundle
from project.analysis.kernelcache import architecture_property, matching_personalities
from project.abi.core import ProviderImage, match_instructions
from project.build.context import BUILD, board_profile
from project.build.ios13 import parse
from project.build.touch_firmware import read_mtprops, stage as stage_watchdog


def single_packet_limit(image: ProviderImage) -> int:
    # MTSPIBootloader_Z2 (also used by N1) calls OSData::getLength, then
    # discards a single packet if its unsigned length exceeds this immediate.
    start, size = image.section('com.apple.driver.AppleMultitouchSPI', b'__TEXT_EXEC', b'__text')
    code = [(start, image.read(start, size))]
    length = 'f94002c8 f9405108 aa1603e0 d63f0100 7100001f/ff8003ff '
    # 20H392 branches over the release and MOV X22, #0 on unsigned <=.
    check, = (match_instructions(code, length + '9a9683f6') +
              match_instructions(code, length + '54000149 aa1603f7 14000003'))
    compare = image.word(check + 16)
    return ((compare >> 10) & 0xfff) << (12 if compare & (1 << 22) else 0)


def verify(image: Path, original: Path | None, tree: Path, mtprops: Path | None, directory: Path,
           *, scan_watchdog: bool = True) -> dict:
    original_sha, source = matching_personalities(original or ROOT / board_profile()['matching_reference'])
    candidate = ProviderImage(image)
    packed = candidate.kexts
    plugin = 'com.apple.driver.AppleMultitouchSPIC1F57'
    expected = source[plugin]['AppleMultitouchSPI - C1,N51']
    actual = packed[plugin]['IOKitPersonalities']
    assert actual == {'AppleMultitouchSPI - C1,N51': expected}, 'N51 personality differs from original'
    assert 'CFBundleExecutable' not in packed[plugin], 'C1F57 must remain codeless'
    required = ['com.apple.driver.AppleMultitouchSPI', 'com.apple.driver.AppleSamsungSPI',
                'com.apple.driver.AppleS5L8920XPWM', 'com.apple.driver.AppleMultitouchDriver',
                'com.apple.iokit.IOHIDFamily', host_bundle(packed),
                'com.apple.driver.AppleD2045PMU', 'org.n51.driver.AppleChestnutDisplayPMU']
    assert all(k in packed for k in required), 'touch provider missing from candidate'
    assert 'org.n51.driver.AppleD2045TouchPower' not in packed, \
        'legacy touch power provider competes with the integrated D2045 PMU factory'
    dt, _ = parse(tree.read_bytes())
    arm = dt.child('arm-io')
    spi = arm.child('spi1')
    touch = spi.child('multi-touch')
    pwm = arm.child('pwm').child('grape-clk')
    pmu, chestnut = arm.child('i2c0').child('pmu'), arm.child('i2c0').child('display-pmu')
    assert touch.properties['compatible'].split(b'\0')[0].decode() in expected['IONameMatch']
    spi_personality = architecture_property(packed['com.apple.driver.AppleSamsungSPI'],
                                            'IOKitPersonalities')['AppleSamsungSPIController']
    assert spi_personality['IONameMatch'].encode() == spi.properties['compatible'].rstrip(b'\0')
    pwm_personality = architecture_property(packed['com.apple.driver.AppleS5L8920XPWM'],
                                            'IOKitPersonalities')['AppleS5L8920XPWM']
    assert pwm_personality['IONameMatch'].encode() in arm.child('pwm').properties['compatible'].split(b'\0')
    phandle = lambda node: struct.unpack('<I', node.properties['AAPL,phandle'])[0]
    ldo = struct.pack('<I', phandle(pmu)) + bytes.fromhex('4c756d700e020000')
    assert touch.properties['function-power_ldo'] == ldo, 'D2045 touch rail contract changed'
    assert touch.properties['function-power_ana'] == struct.pack('<I', phandle(chestnut)) + bytes.fromhex('454c706402030000')
    assert touch.properties['function-clock_enable'] == struct.pack('<I', phandle(pwm)) + b'Cmwp'
    original_mtprops, original_path = read_mtprops(mtprops)
    firmware = plistlib.loads(original_mtprops)[expected['mt-merge-personality']]
    assert firmware['PreconstructedBootloadPacketType'] == 'Z2'
    limit = single_packet_limit(candidate)
    assert len(firmware['Constructed Firmware']) <= limit, 'native Z2 single-image limit'
    relative = Path('usr/share/firmware/multitouch/N51.mtprops')
    watchdog = None
    if scan_watchdog:
        target, watchdog = stage_watchdog(mtprops, directory)
        firmware = plistlib.loads(target.read_bytes())[expected['mt-merge-personality']]
        assert len(firmware['Constructed Firmware']) <= limit, 'staged firmware exceeds native Z2 single-image limit'
    else:
        target = directory / 'system-overlay' / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(original_mtprops)
        target.chmod(0o644)
    system_files = {
        'installation_performed': False,
        'files': [{'path': '/' + str(relative), 'source': str(target.resolve()),
                   'original_source': original_path,
                   'staged': str(target.resolve()), 'uid': 0, 'gid': 0, 'mode': '0644',
                   'original_source_sha256': hashlib.sha256(original_mtprops).hexdigest(),
                   'sha256': hashlib.sha256(target.read_bytes()).hexdigest(),
                   'action': 'Back up the original; install the staged file; keep an existing file with the staged SHA256'}],
        'native_userspace': [
            '/System/Library/PrivateFrameworks/MultitouchSupport.framework/MultitouchSupport',
            '/System/Library/Extensions/AppleMultitouchSPI.kext/PlugIns/MultitouchHID.plugin/MultitouchHID'],
        'native_userspace_action': 'Use the target system versions of MultitouchSupport and MultitouchHID.',
    }
    (directory / 'system-files.json').write_text(json.dumps(system_files, indent=2) + '\n')
    record = {
        'status': 'offline-verified', 'hardware_verified': False,
        'kernelcache': str(image.resolve()), 'sha256': hashlib.sha256(candidate.data).hexdigest(),
        'original_sha256': original_sha,
        'personality': expected, 'providers': required,
        'spi_bundle_version': packed[expected['CFBundleIdentifier']]['CFBundleVersion'],
        'firmware': {'key': expected['mt-merge-personality'], 'single_packet_limit': limit,
                     'version': firmware['Constructed Firmware Version'],
                     'bytes': len(firmware['Constructed Firmware']),
                     'sha256': hashlib.sha256(firmware['Constructed Firmware']).hexdigest()},
        'scan_watchdog': watchdog,
        'system_files': str((directory / 'system-files.json').resolve()),
        'scope': 'Original N51 matching, DeviceTree wiring and packed providers; staged scan-timeout firmware extension when enabled; no device execution',
    }
    (directory / 'touch-verification.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--kernelcache', type=Path, required=True)
    p.add_argument('--original', type=Path)
    p.add_argument('--device-tree', type=Path, default=ROOT / board_profile()['device_tree'])
    p.add_argument('--mtprops', type=Path, help='override the bundled original N51.mtprops')
    p.add_argument('--original-firmware', action='store_true',
                   help='stage the unmodified firmware instead of the scan-progress timeout extension')
    p.add_argument('--output-directory', type=Path, default=BUILD / 'touch')
    a = p.parse_args(argv)
    print(json.dumps(verify(a.kernelcache, a.original, a.device_tree, a.mtprops, a.output_directory,
                           scan_watchdog=not a.original_firmware), indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
