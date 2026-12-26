"""Language detection and bilingual text helpers (English / Simplified Chinese)."""
from __future__ import annotations

import os
import re
import subprocess
import sys


def _match_lang(value: str | None) -> str | None:
    if not value:
        return None
    token = value.strip()
    if not token:
        return None
    lower = token.lower()
    if lower == 'zh' or lower.startswith(('zh_', 'zh-', 'zh.', 'zh@')):
        return 'zh'
    if lower in ('en', 'c', 'posix') or lower.startswith((
        'en_', 'en-', 'en.', 'en@', 'c.', 'c@', 'posix.', 'posix@',
    )):
        return 'en'
    return 'other'


def _is_posix_c(value: str | None) -> bool:
    if not value:
        return False
    lower = value.strip().lower()
    return lower in ('c', 'posix') or lower.startswith(('c.', 'c@', 'posix.', 'posix@'))


def detect_lang(env: dict[str, str] | None = None) -> str:
    """Detect active language ('en' or 'zh') from A7_LANG or system locale; defaults to 'en'."""
    source = os.environ if env is None else env
    for key in ('A7_LANG', 'LC_ALL', 'LC_MESSAGES'):
        matched = _match_lang(source.get(key))
        if matched is not None:
            return 'zh' if matched == 'zh' else 'en'

    lang_raw = source.get('LANG')
    if _is_posix_c(lang_raw):
        return 'en'

    language_raw = source.get('LANGUAGE') or ''
    if language_raw:
        saw_entry = False
        for part in language_raw.split(':'):
            matched = _match_lang(part)
            if matched is None:
                continue
            saw_entry = True
            if matched in ('zh', 'en'):
                return matched
        if saw_entry:
            return 'en'

    matched = _match_lang(lang_raw)
    if matched is not None:
        return 'zh' if matched == 'zh' else 'en'

    if env is None and sys.platform == 'darwin':
        try:
            out = subprocess.check_output(
                ['defaults', 'read', '-g', 'AppleLanguages'],
                stderr=subprocess.DEVNULL,
                text=True,
                timeout=2,
            )
            for line in out.splitlines():
                m = re.search(r'"?([A-Za-z][A-Za-z0-9_-]*)"?', line)
                if m:
                    return 'zh' if _match_lang(m.group(1)) == 'zh' else 'en'
        except (OSError, subprocess.SubprocessError):
            pass

    return 'en'


def current_lang() -> str:
    return detect_lang()


def is_zh() -> bool:
    return current_lang() == 'zh'


def tr(en: str, zh: str) -> str:
    return zh if is_zh() else en


def system_label(mode: str | None = None, system_name: str | None = None) -> str:
    if system_name and system_name.startswith('System') and len(system_name) > 6:
        suffix = system_name[6:]
    else:
        suffix = 'C' if mode == 'triple' else 'B'
    return f'系统{suffix}' if is_zh() else f'System {suffix}'
