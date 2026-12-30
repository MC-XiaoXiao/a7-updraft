from pathlib import Path

from project.analysis import armv8
from project.analysis.smartio import COMPONENT, FIRMWARE_SIZE, HOSTS, _audit, _host, host_bundle, layout, need
from project.build.firmware import load


def apply(path: Path, source: Path) -> dict:
    data, kernel, images = armv8.context(path)
    need(HOSTS.keys() & images.keys(), 'native SmartIO provider is missing')
    host = _host(source, host_bundle(images))
    before = _audit(data, kernel, images, host)
    need(not before['applied'], 'firmware already replaced')
    section, changes = layout(data, kernel, images)
    packaged = load(COMPONENT)
    body, _ = packaged
    need(len(body) == FIRMWARE_SIZE, 'platform firmware size differs from the N51 loader contract')
    result = bytearray(data)
    off = kernel.offset(section['vm'], section['size'])
    result[off:off + section['size']] = body + bytes(section['size'] - len(body))
    for c in changes:
        result[c['offset']:c['offset'] + 4] = c['after']
    report = _audit(result, kernel, images, host, required=True, packaged=packaged)
    path.write_bytes(result)
    return report
