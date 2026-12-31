"""Per-Data-volume keybag locker isolation (BAG1 -> RS<NN>) across iOS 13-17."""
from __future__ import annotations

import hashlib
import plistlib
import re
import shlex
import struct
from pathlib import Path

from project.build import binary_patch, ios13, signing
from project.i18n import tr

STOCK_TAG = 'BAG1'
KEYBAG_REMOTE_REL = 'keybags/systembag.kb'
KEYBAGD_REMOTE_REL = 'usr/libexec/keybagd'
EXPECTED_KEYBAGD_SITES = 3


def tag(data_slot: int) -> str:
    if not 1 <= data_slot <= 99:
        raise ValueError(f'Data slice {data_slot} cannot form an RS keybag tag (expected 1..99)')
    return f'RS{data_slot:02d}'


def tag_number(name: str) -> int:
    return int.from_bytes(name.encode('ascii'), 'big')


def patch_keybagd(data: bytes, name: str, expected_count: int = EXPECTED_KEYBAGD_SITES) -> bytes:
    """Replace movz/movk pairs forming BAG1 with name, leaving BAG2 untouched."""
    out = bytearray(data)
    old, new = tag_number(STOCK_TAG), tag_number(name)
    movz = lambda value, reg: 0x52800000 | ((value & 0xffff) << 5) | reg
    movk = lambda value, reg: 0x72a00000 | ((value >> 16) << 5) | reg
    hits: list[int] = []
    for at in range(0, len(out) - 15, 4):
        word, = struct.unpack_from('<I', out, at)
        reg = word & 31
        if word != movz(old, reg):
            continue
        for hi in range(at + 4, at + 16, 4):
            if struct.unpack_from('<I', out, hi)[0] == movk(old, reg):
                struct.pack_into('<I', out, at, movz(new, reg))
                struct.pack_into('<I', out, hi, movk(new, reg))
                hits.append(at)
                break
    if len(hits) != expected_count:
        raise ValueError(
            f'Expected {expected_count} BAG1 sites in keybagd, found {len(hits)}: {[hex(h) for h in hits]}'
        )
    return bytes(out)


def build_keybagd(stock_data: bytes, output: Path, data_slot: int) -> dict:
    """Patch stock keybagd for data_slot's RS<NN> tag and re-sign in native 4K layout."""
    slot_tag = tag(data_slot)
    patched = patch_keybagd(stock_data, slot_tag)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(patched)
    binary_patch.sign(output)
    signed = output.read_bytes()
    entries = signing.code_directory_hashes(signed)
    if not entries:
        raise ValueError(f'No CodeDirectory hashes found in signed {output}')
    return {
        'tag': slot_tag,
        'path': output,
        'data': signed,
        'sha256': hashlib.sha256(signed).hexdigest(),
        'cdhashes': [e[:20].hex() for e in entries],
        'entries': entries,
    }


def _unpack_trust_container(data: bytes) -> list[bytes]:
    count, = struct.unpack_from('<I', data, 0)
    offsets = struct.unpack_from(f'<{count}I', data, 4)
    return [
        data[offsets[i]:(offsets[i + 1] if i + 1 < count else len(data))]
        for i in range(count)
    ]


def _trust_entries(modules: list[bytes]) -> dict[bytes, bytes]:
    entries = {}
    for module in modules:
        _, width = ios13._trust_format(module)
        for at in range(24, len(module), width):
            entries[module[at:at + 20]] = module[at:at + width]
    return entries


def installed_keybagd_entries(sh, trustcache: Path | None) -> list[bytes]:
    """Carry forward only the installed daemon's already trusted records, including v2 constraints."""
    if trustcache:
        trusted = _trust_entries(_unpack_trust_container(trustcache.read_bytes()))
        daemon = sh(f'/bin/cat /mnt6/{KEYBAGD_REMOTE_REL}', timeout=60)
        entries = [trusted[e[:20]] for e in signing.code_directory_hashes(daemon) if e[:20] in trusted]
        if entries:
            return entries
    raise ValueError(tr('No matching keybagd signature in the installed boot trust cache',
                        '已安装系统的引导信任缓存中没有匹配的 keybagd 签名'))


def build_slot_trustcache(base_trustcache: Path, entries: list[bytes], output: Path, major: int) -> dict:
    """Append missing keybagd records once, including when replaying a migration."""
    modules = _unpack_trust_container(base_trustcache.read_bytes())
    present = _trust_entries(modules)
    missing = sorted({e for e in entries if e[:20] not in present})
    if missing:
        version = 2 if major >= 16 else 1
        packed = b''.join(e.ljust(20 + 2 * version, b'\0') for e in missing)
        extra = struct.pack('<I16sI', version, hashlib.sha256(packed).digest()[:16], len(missing)) + packed
        modules.append(extra)
        if major >= 16:
            modules = [ios13.merge_trustcache_v2(modules)]
    combined = ios13.trust_container(modules)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(combined)
    return {'path': str(output.resolve()), 'sha256': hashlib.sha256(combined).hexdigest()}


def retag_systembag(raw: bytes, name: str) -> tuple[int, bytes, str]:
    """Return (offset, replacement_bytes, previous_tag) for equal-length _MKBWIPEID update."""
    before = plistlib.loads(raw)
    old = before['_MKBWIPEID']
    new = tag_number(name)
    prev_tag = old.to_bytes(4, 'big').decode('latin1')
    candidates = (
        (b'\x12' + struct.pack('>I', old), b'\x12' + struct.pack('>I', new)),
        (f'<integer>{old}</integer>'.encode(), f'<integer>{new}</integer>'.encode()),
    )
    for src, dst in candidates:
        if raw.count(src) == 1 and len(src) == len(dst):
            at = raw.index(src)
            if plistlib.loads(raw[:at] + dst + raw[at + len(src):]) == {**before, '_MKBWIPEID': new}:
                return at, dst, prev_tag
    raise ValueError('Could not locate unique equal-length _MKBWIPEID in systembag.kb')


def run_locker(sh, remote: str, *args: str) -> tuple[int, str]:
    quoted = ' '.join(shlex.quote(a) for a in args)
    out = sh(f'{shlex.quote(remote)} {quoted} 2>&1; echo "rc=$?"', timeout=60).decode(errors='replace')
    match = re.search(r'rc=(\d+)\s*$', out)
    if not match:
        raise RuntimeError(f'Unexpected locker output: {out!r}')
    return int(match.group(1)), out[:match.start()].strip()


def read_iv(sh, remote: str, name: str) -> bytes | None:
    rc, out = run_locker(sh, remote, 'iv', name)
    if rc != 0:
        return None
    parts = out.split()
    return bytes.fromhex(parts[1]) if len(parts) >= 2 and parts[0] == 'iv' else None


def reserve(sh, remote: str, data_slot: int) -> str:
    slot_tag = tag(data_slot)
    rc, out = run_locker(sh, remote, 'copy', STOCK_TAG, slot_tag, 'new')
    if rc != 0:
        raise RuntimeError(tr(
            f'Failed to reserve effaceable keybag slot {slot_tag}: {out}',
            f'预留可擦除密钥槽位 {slot_tag} 失败: {out}',
        ))
    return slot_tag


def free(sh, remote: str, data_slot: int) -> tuple[bool, str]:
    slot_tag = tag(data_slot)
    rc, out = run_locker(sh, remote, 'free', slot_tag)
    return rc == 0, out


def adopt_systembag(sh, remote: str, data_slot: int, *, mount: str = '/mnt7', local_tmp: Path | None = None) -> dict:
    """Copy current locker key into RS<NN>, verify IV, then retag systembag.kb atomically in length."""
    slot_tag = tag(data_slot)
    bag_path = f'{mount}/{KEYBAG_REMOTE_REL}'
    raw = sh(f'/bin/cat {shlex.quote(bag_path)}', timeout=60)
    info = plistlib.loads(raw)
    current = info['_MKBWIPEID'].to_bytes(4, 'big').decode('latin1')
    expected_iv = bytes(info['_MKBIV'])
    if read_iv(sh, remote, current) != expected_iv:
        raise RuntimeError(tr(
            f'systembag.kb IV does not match effaceable locker {current}',
            f'systembag.kb 的 IV 与可擦除密钥槽位 {current} 不匹配',
        ))
    if current == slot_tag:
        return {
            'previous_tag': current,
            'tag': slot_tag,
            'migrated': False,
            'sha256': hashlib.sha256(raw).hexdigest(),
        }
    rc, out = run_locker(sh, remote, 'copy', current, slot_tag)
    if rc != 0 or read_iv(sh, remote, slot_tag) != expected_iv:
        raise RuntimeError(tr(
            f'Failed to copy locker {current} -> {slot_tag} ({out}); systembag.kb unchanged',
            f'复制密钥槽位 {current} -> {slot_tag} 失败 ({out})；systembag.kb 未改动',
        ))
    at, value, _ = retag_systembag(raw, slot_tag)
    updated = raw[:at] + value + raw[at + len(value):]
    if local_tmp is not None:
        local_tmp.parent.mkdir(parents=True, exist_ok=True)
        local_tmp.write_bytes(raw)
    sh(
        f'/bin/dd of={shlex.quote(bag_path)} bs=1 seek={at} conv=notrunc\n'
        f'/bin/sync',
        value,
        timeout=60,
    )
    readback = sh(f'/bin/cat {shlex.quote(bag_path)}', timeout=60)
    if readback != updated:
        raise RuntimeError(tr(
            f'systembag.kb readback mismatch after retag; both {current} and {slot_tag} lockers are intact',
            f'systembag.kb 回读不一致；{current} 与 {slot_tag} 两个槽位均完好',
        ))
    return {
        'previous_tag': current,
        'tag': slot_tag,
        'migrated': True,
        'sha256': hashlib.sha256(readback).hexdigest(),
    }


def install_keybagd(sh, stock_bytes: bytes, data_slot: int, output: Path, *, mount: str = '/mnt6') -> dict:
    """Write patched RS<NN> keybagd onto mounted System volume and verify readback sha256."""
    info = build_keybagd(stock_bytes, output, data_slot)
    remote = f'{mount}/{KEYBAGD_REMOTE_REL}'
    sh(
        f'cat > {shlex.quote(remote)}\n'
        f'chmod 755 {shlex.quote(remote)}\n'
        f'chown 0:0 {shlex.quote(remote)}\n'
        f'sync',
        info['data'],
        timeout=60,
    )
    readback = sh(f'/bin/cat {shlex.quote(remote)}', timeout=60)
    if hashlib.sha256(readback).hexdigest() != info['sha256']:
        raise RuntimeError(tr(
            f'keybagd readback sha256 mismatch on {remote}',
            f'{remote} 回读校验不一致',
        ))
    return info
