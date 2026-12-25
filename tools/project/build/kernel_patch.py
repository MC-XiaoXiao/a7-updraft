import json
from pathlib import Path

from project.analysis import armv8
from project.analysis.kernel_patch import PROFILE, audit, layout, need


def apply(path: Path, source: Path, profile_path=PROFILE):
    if json.loads(profile_path.read_text()).get('engine') == 'legacy_sep':
        from project.build import legacy_sep

        return legacy_sep.apply(path, source)
    data, kernel, images = armv8.context(path)
    changes, _ = layout(data, kernel, images, profile_path)
    result = bytearray(data)
    for change in changes:
        offset, before = change['offset'], change['before']
        need(data[offset:offset + len(before)] == before,
             f"unexpected original bytes: {change['name']} at {change['address']:#x}")
        result[offset:offset + len(change['after'])] = change['after']
    report = audit(result, kernel, images, source, required=True, profile_path=profile_path)
    path.write_bytes(result)
    return report
