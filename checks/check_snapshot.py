#!/usr/bin/env python3
"""Read-only SHA-256 check of the listed research materials, using Python 3.9+."""
from pathlib import Path, PurePosixPath
from hashlib import sha256
import re

root = Path(__file__).resolve().parent.parent
seen = set()
for line in (root / 'MANIFEST.sha256').read_text(encoding='utf8').splitlines():
    expected, name = line.split('  ', 1)
    path = PurePosixPath(name)
    if (not re.fullmatch('[0-9a-f]{64}',expected) or name in seen or
        not path.parts or path.parts[0] not in {'lean','paper','checks','evidence'} or
        '..' in path.parts or '\\' in name or ':' in name):
        raise SystemExit('Invalid entry: '+name)
    file = root / path
    if not file.is_file() or sha256(file.read_bytes()).hexdigest()!=expected:
        raise SystemExit('Missing or changed: '+name)
    seen.add(name)
actual = {p.relative_to(root).as_posix() for p in (root/'lean').rglob('*.lean')}
if len(actual)!=275 or actual!={s for s in seen if s.endswith('.lean')}:
    raise SystemExit('Unexpected Lean source inventory')
print('PASS: all',len(seen),'listed files matched, including 275 Lean modules.')
print('Integrity only. No compiler was invoked.')
