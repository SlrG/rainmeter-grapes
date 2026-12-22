#!/usr/bin/env python3
"""Makes the installer dist/Grapes_<version>.rmskin.

An .rmskin is a zip archive with RMSKIN.ini and the skins, followed by 16 bytes:
the length of the archive (8), flags (1) and the key "RMSKIN" with a zero (7).
"""
import re
import runpy
import struct
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SKIN = ROOT / 'Grapes'

runpy.run_path(str(ROOT / 'tools' / 'build.py'))
version = re.search(r'^Version=(.+)$', (SKIN / 'Grapes.ini').read_text(), re.M).group(1).strip()
info = f'''[rmskin]
Name=Grapes
Author=SlrG
Version={version}
LoadType=Skin
Load=Grapes\\Grapes.ini
VariableFiles=Grapes\\@Resources\\Settings.inc
MinimumRainmeter=5.0.0.0
MinimumWindows=10.0
'''.replace('\n', '\r\n')

target = ROOT / 'dist' / f'Grapes_{version}.rmskin'
target.parent.mkdir(exist_ok=True)
with zipfile.ZipFile(target, 'w', zipfile.ZIP_DEFLATED) as z:
    z.writestr('RMSKIN.ini', info)
    for f in sorted(SKIN.rglob('*')):
        if f.is_file():
            z.write(f, 'Skins/' + f.relative_to(ROOT).as_posix())
    z.write(ROOT / 'LICENSE', 'Skins/Grapes/LICENSE.txt')
size = target.stat().st_size
with target.open('ab') as f:
    f.write(struct.pack('<qB7s', size, 0, b'RMSKIN\0'))
print(target.relative_to(ROOT), size + 16, 'bytes')
