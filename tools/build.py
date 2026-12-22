#!/usr/bin/env python3
"""Builds the scripts of the skin from src/.

Lua cannot open files if their path has characters outside ASCII, such as in a
user name. Rainmeter itself can, so everything the widget needs goes into the
one script file that Rainmeter loads: values, test values, and the widths of
the characters from the font files. UTF-16, because only then does Rainmeter
take the strings of a script as UTF-8.
"""
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / 'Grapes' / '@Resources'
FONTS = {'Play': 'Play-Regular.ttf', 'Michroma': 'Michroma.ttf'}


def metrics(path):
    """Ascent, height of the digit 0 and advance widths, in units of the font."""
    d = path.read_bytes()
    u16 = lambda o: struct.unpack_from('>H', d, o)[0]
    s16 = lambda o: struct.unpack_from('>h', d, o)[0]
    u32 = lambda o: struct.unpack_from('>I', d, o)[0]
    tab = {d[12 + i * 16:16 + i * 16]: u32(20 + i * 16) for i in range(u16(4))}
    cmap = tab[b'cmap']
    subtables = [cmap + u32(cmap + 8 + i * 8) for i in range(u16(cmap + 2))]
    m = next(o for o in subtables if u16(o) == 4)   # Unicode, basic plane
    n = u16(m + 6) // 2
    glyphs = {}
    for i in range(n):
        end, start = u16(m + 14 + i * 2), u16(m + 16 + n * 2 + i * 2)
        delta, ro = u16(m + 16 + n * 4 + i * 2), m + 16 + n * 6 + i * 2
        for c in range(start, min(end, 0xfffe) + 1):
            g = c if u16(ro) == 0 else u16(ro + u16(ro) + (c - start) * 2)
            if g or u16(ro) == 0:
                g = (g + delta) % 65536
            if g:
                glyphs[c] = g
    last = u16(tab[b'hhea'] + 34) - 1
    widths = {c: u16(tab[b'hmtx'] + min(g, last) * 4) for c, g in glyphs.items()}
    loca = tab[b'loca']
    g = glyphs[ord('0')]
    offset = u32(loca + g * 4) if u16(tab[b'head'] + 50) == 1 else u16(loca + g * 2) * 2
    return {'em': u16(tab[b'head'] + 18), 'ascent': s16(tab[b'hhea'] + 4),
            'digit': s16(tab[b'glyf'] + offset + 8), 'widths': widths}


def lua_metrics():
    out = []
    for name, file in FONTS.items():
        f = metrics(RES / 'Fonts' / file)
        w = ','.join(f'[{c}]={v}' for c, v in sorted(f['widths'].items()))
        out.append(f"{name} = {{ em = {f['em']}, ascent = {f['ascent']}, digit = {f['digit']},\nwidths = {{{w}}} }},")
    return '\n'.join(out)


def write(name, text):
    note = f'-- Made by tools/build.py from src/, change it there\n'
    (RES / name).write_bytes(b'\xff\xfe' + (note + text).replace('\n', '\r\n').encode('utf-16-le'))


src = lambda name: (ROOT / 'src' / name).read_text(encoding='utf-8')
write('grapes.lua', f'''local modules = {{}}
modules.metrics = {{
{lua_metrics()}
}}
modules.values = (function()
{src('values.lua')}
end)()
modules.test = function()
{src('test.lua')}
end

{src('grapes.lua')}''')
write('bar.lua', src('bar.lua'))
