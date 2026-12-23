"""Read and stage the original A7 firmware payloads packaged with the platform."""
import hashlib
import json
from pathlib import Path

from project import ROOT
from project.build.context import PLATFORM_DIR, RELEASE

MANIFEST = ROOT / RELEASE.get('donors', {}).get('ios12', {}).get(
    'firmware_manifest', str((PLATFORM_DIR / 'resources/ios12/Firmware.json').relative_to(ROOT)))


def load(component: str) -> tuple[bytes, dict]:
    manifest = json.loads(MANIFEST.read_text())
    record = manifest['components'][component]
    path = MANIFEST.parent / record['file']
    data = path.read_bytes()
    return data, {'component': component, 'source': manifest['source'], **record,
                  'size': len(data), 'sha256': hashlib.sha256(data).hexdigest(),
                  'manifest': str(MANIFEST.relative_to(ROOT)), 'path': str(path.relative_to(ROOT))}


def byte_initializer(data: bytes) -> str:
    lines = [', '.join(f'0x{value:02x}' for value in data[i:i + 16]) + ','
             for i in range(0, len(data), 16)]
    return '\n'.join(lines) + '\n'


def stage(component: str, generated: Path) -> tuple[dict, list[Path]]:
    """Write firmware binary, C byte-array include, and JSON receipt into ``generated``."""
    payload, receipt = load(component)
    binary = generated / receipt['file']
    include = generated / (receipt['file'] + '.inc')
    receipt_file = generated / (component + '.json')
    binary.write_bytes(payload)
    include.write_text(byte_initializer(payload))
    receipt_file.write_text(json.dumps(receipt, indent=2) + '\n')
    return receipt, [ROOT / receipt['manifest'], ROOT / receipt['path'], binary, include, receipt_file]
