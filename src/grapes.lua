--[[
grapes for Rainmeter: a new implementation of the drawing of conky-grapes
(grapes.lua there, by londonali1010, La-Manoue, popi and others). GPLv3.

Every position is absolute on a canvas of 512 x 598, scaled as a whole.
Rings become shapes (one Shape meter per section), texts take String meters
from a stock. Only what has changed is sent to Rainmeter.
]]

local PAD_L, BASE_W, BASE_H = 12, 512, 598
local SECTIONS = { 'Back', 'Cpu', 'Io', 'Memory', 'Filesystem', 'Network', 'Battery', 'Clock' }
local TEXTS = 160      -- String meters in Meters.inc

local S, fonts, V, read_values = {}, {}, nil, nil

---------------------------------------------------------- drawing layer ----

local shapes, n_text = nil, 0
local shift = 0        -- pixels the widget is moved to the right (0 = open)
local placed = {}      -- where the texts are when it is open
local sent = {}        -- what Rainmeter already knows

local function send(meter, option, value)
    local key = meter .. '.' .. option
    if sent[key] == value then return end
    sent[key] = value
    SKIN:Bang('!SetOption', meter, option, value)
end

local function rgba(c, a)
    return string.format('%d,%d,%d,%d', math.floor(c / 65536) % 256, math.floor(c / 256) % 256,
        c % 256, math.floor((a or 1) * 255 + 0.5))
end

local function sx(x) return (x + PAD_L) * S.scale end
local function sy(y) return y * S.scale end

local function add(shape) shapes[#shapes + 1] = shape end

-- One section into its Shape meter; the first option that is empty ends the list
local function section(name, draw)
    shapes = {}
    draw()
    local meter = 'Shape' .. name
    for i = 1, math.max(#shapes, sent[meter] or 0) do
        send(meter, i == 1 and 'Shape' or 'Shape' .. i, shapes[i] or '')
    end
    sent[meter] = #shapes
end

-- Point on a circle, degrees, 0 = top, clockwise
local function on_ring(cx, cy, r, a)
    a = math.rad(a)
    return cx + r * math.sin(a), cy - r * math.cos(a)
end

local function arc(cx, cy, r, th, a0, a1, colour, alpha)
    if a1 - a0 < 0.05 then return end
    local x0, y0 = on_ring(cx, cy, r, a0)
    local x1, y1 = on_ring(cx, cy, r, a1)
    add(string.format('Arc %.3f,%.3f,%.3f,%.3f,%.3f,%.3f,0,0,%d | Fill Color 0,0,0,0 | StrokeWidth %.3f | Stroke Color %s',
        sx(x0), sy(y0), sx(x1), sy(y1), r * S.scale, r * S.scale, a1 - a0 > 180 and 1 or 0,
        th * S.scale, rgba(colour, alpha)))
end

local function line(x0, y0, x1, y1, width, colour, alpha)
    add(string.format('Line %.3f,%.3f,%.3f,%.3f | StrokeWidth %.3f | Stroke Color %s',
        sx(x0), sy(y0), sx(x1), sy(y1), width * S.scale, rgba(colour, alpha)))
end

local function box(x, y, w, h, colour)
    add(string.format('Rectangle %.3f,%.3f,%.3f,%.3f | StrokeWidth 0 | Fill Color %s',
        sx(x), sy(y), w * S.scale, h * S.scale, rgba(colour)))
end

local function disc(x, y, r, colour, alpha)
    add(string.format('Ellipse %.3f,%.3f,%.3f | StrokeWidth 0 | Fill Color %s',
        sx(x), sy(y), r * S.scale, rgba(colour, alpha)))
end

-- Characters (as strings) and code points of a UTF-8 text
local function chars(s)
    local list = {}
    for ch in s:gmatch('[%z\1-\127\194-\244][\128-\191]*') do
        local c = ch:byte()
        if c >= 0xf0 then c = c - 0xf0 elseif c >= 0xe0 then c = c - 0xe0 elseif c >= 0xc0 then c = c - 0xc0 end
        for i = 2, #ch do c = c * 64 + ch:byte(i) - 128 end
        list[#list + 1] = { ch, c }
    end
    return list
end

local function width(s, size, font)
    local w = 0
    for _, c in ipairs(chars(s)) do w = w + fonts[font or 'Play'].advance(c[2]) end
    return w * (size or 10)
end

local function place(i)
    local p = placed[i]
    send('T' .. i, 'TransformationMatrix', string.format('%s%.3f;%.3f', p[1], p[2] + shift, p[3]))
end

-- Text with its baseline starting at x, y, turned by a (radians)
local function put(x, y, s, size, colour, font, a)
    if s == '' then return end
    n_text = n_text + 1
    if n_text > TEXTS then return end
    local m = 'T' .. n_text
    font = font or 'Play'
    local up = fonts[font].ascent * size * S.scale   -- top of the line to its baseline
    local c, si = math.cos(a or 0), math.sin(a or 0)
    send(m, 'Text', s)
    send(m, 'FontFace', font)
    send(m, 'FontSize', string.format('%.3f', size * S.scale * 0.75))   -- points
    send(m, 'FontColor', rgba(colour or S.text))
    placed[n_text] = { string.format('%.5f;%.5f;%.5f;%.5f;', c, si, -si, c), sx(x) + si * up, sy(y) - c * up }
    place(n_text)
    if S.shadow and S.shadow_soft > 0 then
        for i = 1, S.shadow_soft do
            send(m, i == 1 and 'InlineSetting' or 'InlineSetting' .. i,
                string.format('Shadow | 0 | 0 | %.2f | %s', 1.6 * S.scale, rgba(S.shadow)))
        end
    elseif S.shadow then
        send(m, 'StringEffect', 'Border')
        send(m, 'FontEffectColor', rgba(S.shadow, 0.45))
    end
    send(m, 'Hidden', '0')
end

local function text(x, y, s, size, colour, align, font)
    s = tostring(s or '')
    size = size or 10
    if align == 'r' then x = x - width(s, size, font)
    elseif align == 'c' then x = x - width(s, size, font) / 2 end
    put(x, y, s, size, colour, font)
end

-- Baseline that centres digits of this size on height y
local function mid(y, size, font)
    return y + fonts[font or 'Play'].digit * (size or 10) / 2
end

--------------------------------------------------------------- helpers ----

local function trim(s) return (s or ''):match('^%s*(.-)%s*$') end

local function ring(x, y, r, th, a0, a1, frac, colour, bg_alpha)
    -- the rings get fainter towards the middle
    bg_alpha = 1 - (1 - (bg_alpha or 0.7)) * S.ring_fade
    arc(x, y, r, th, a0, a1, S.ring_bg, bg_alpha * S.ring_bg_alpha)
    frac = math.max(0, math.min(1, frac or 0))
    arc(x, y, r, th, a0, a0 + frac * (a1 - a0), colour or S.rings, 0.85)
end

local function level_colour(v, warn, crit, falling)
    if falling then v, warn, crit = -v, -warn, -crit end
    return v >= crit and S.crit or v >= warn and S.warn or S.rings
end

-- Every digit in a cell as wide as the widest one, so the clock stands still
local function text_tabular(x, y, s, size, colour, font)
    local cell, total, list = 0, 0, chars(s)
    for d = 48, 57 do cell = math.max(cell, fonts[font].advance(d) * size) end
    for _, c in ipairs(list) do
        c.w = fonts[font].advance(c[2]) * size
        c.cell = c[1]:match('%d') and cell or c.w
        total = total + c.cell
    end
    x = x - total
    for _, c in ipairs(list) do
        put(x + (c.cell - c.w) / 2, y, c[1], size, colour, font)
        x = x + c.cell
    end
end

-- A number with its decimal sign at x
local function text_dot(x, y, s)
    local int, frac = s:match('^(%d*)(.*)$')
    text(x, y, int, 10, S.text, 'r')
    text(x, y, frac)
end

-- The space of Michroma is narrow: words stand 1.5 spaces apart
local function title(x, y, s)
    for w in s:gmatch('%S+') do
        put(x, y, w, 12.5, S.title, 'Michroma')
        x = x + width(w, 12.5, 'Michroma') + 1.5 * width(' ', 12.5, 'Michroma')
    end
end

local function title_at_end(cx, cy, r, th, a1, s, gap)
    local a = math.rad(a1)
    title(cx + (r + th / 2) * math.sin(a) + (gap or 4), mid(cy - r * math.cos(a), 12.5, 'Michroma'), s)
end

-- Cut to a width, between whole characters
local function fit(s, w)
    s = trim(s)
    if width(s) <= w then return s end
    while #s > 1 do
        s = s:gsub('[%z\1-\127\194-\244][\128-\191]*$', '')
        if width(s .. '…') <= w then break end
    end
    return s .. '…'
end

-- At most two lines: room for a mark after the first one, the second one is
-- never shorter than the first and may be w2 wide
local function wrap2(s, w, mark, w2)
    s = trim(s)
    if width(s) <= w then return { s } end
    local soft, hard, pos = nil, nil, 0
    for _, c in ipairs(chars(s)) do
        pos = pos + #c[1]
        local a, b = trim(s:sub(1, pos)), trim(s:sub(pos + 1))
        local wa, wb = width(a), width(b)
        if wa > w - mark or wa > wb then break end
        hard = { a, b }
        if c[1]:match('[ _%-]') and wb <= w2 then soft = hard end
    end
    local l = soft or hard or { s, '' }
    return { l[1], fit(l[2], w2) }
end

local function row_dot(x1, x2, y, name, value, value_w, xdot)
    text(x1, y, fit(name, x2 - x1 - value_w - 6))
    text_dot(xdot or (x2 - width('.00%')), y, value)
end

-- Always two decimals, the next unit from 1000 on
local function human_bytes(b)
    local units, i = { 'KiB', 'MiB', 'GiB', 'TiB', 'PiB' }, 1
    b = b / 1024
    while b >= 999.995 and i < #units do b, i = b / 1024, i + 1 end
    return string.format('%.2f %s', b, units[i])
end

-- KiB/s in at most four characters: 548K, 5.3M, 113M, 1.2G
local function short_rate(kib)
    if kib >= 999.5 * 1024 then return string.format('%.1fG', kib / 1024 / 1024) end
    if kib >= 9.95 * 1024 then return string.format('%.0fM', kib / 1024) end
    if kib >= 999.5 then return string.format('%.1fM', kib / 1024) end
    return string.format('%.0fK', kib)
end

-- Amounts separated by ' / ', right-aligned at x2, the decimal signs and the
-- units each in a column; returns the left edge
local function amounts(x2, y, list, digits)
    local uw, fw, gap = 0, width('.00'), width(' ')
    for _, u in ipairs({ 'KiB', 'MiB', 'GiB', 'TiB' }) do uw = math.max(uw, width(u)) end
    local reserve, x = width(string.rep('0', digits or 3)), x2
    for i = #list, 1, -1 do
        local n, u = list[i]:match('^([%d.]+) (%a+)$')
        if n then
            text(x - uw, y, u)
            text_dot(x - uw - gap - fw, y, n)
            x = x - uw - gap - fw - math.max(reserve, width(n:match('^%d*')))
        else
            text(x, y, list[i], 10, S.text, 'r')
            x = x - width(list[i])
        end
        if i > 1 then
            text(x - gap, y, '/', 10, S.text, 'r')
            x = x - width(' / ')
        end
    end
    return x
end

-- used and total; without a total it is unknown
local function pair(v)
    if not v[2] then return { '–' } end
    return { human_bytes(v[1]), human_bytes(v[2]) }
end

local function int_digits(rows)
    local d = 1
    for _, r in ipairs(rows) do
        for _, v in ipairs(r) do d = math.max(d, #v:match('^%d*')) end
    end
    return d
end

-- The white mark of the recent peak on a ring (180 to 420), and its value
-- along the ring right after it, readable on the lower half too
local function peak(cx, cy, r, th, frac, kib, size)
    local a = 180 + math.min(1, frac) * 240
    local x0, y0 = on_ring(cx, cy, r - th / 2, a)
    local x1, y1 = on_ring(cx, cy, r + th / 2, a)
    line(x0, y0, x1, y1, 2, 0xffffff, 0.9)
    if kib < 1 then return end
    local s = short_rate(kib)
    local from, span = a + math.deg(3 / r), math.deg(width(s, size) / r)
    local m = (from + span / 2) % 360
    local flip = m > 90 and m < 270
    local rb = flip and r + size * 0.35 or r - size * 0.35
    local dir = flip and -1 or 1
    local ang = flip and from + span or from
    for _, c in ipairs(chars(s)) do
        local w = width(c[1], size)
        local mid_a = ang + dir * math.deg(w / rb) / 2
        local t = math.rad(mid_a) + (flip and math.pi or 0)
        local x, y = on_ring(cx, cy, rb, mid_a)
        put(x - w / 2 * math.cos(t), y - w / 2 * math.sin(t), c[1], size,
            mid_a > 420 and S.text or 0xffffff, nil, t)
        ang = ang + dir * math.deg(w / rb)
    end
end

-------------------------------------------------------------- sections ----

-- The panel: round corners on the left only, on the right it joins the bar
local function draw_back()
    if not S.back then return end
    local w, h, r = BASE_W * S.scale, BASE_H * S.scale, 14 * S.scale
    send('ShapeBack', 'Panel', string.format('%.2f,0 | LineTo %.2f,0 | LineTo %.2f,%.2f | LineTo %.2f,%.2f'
        .. ' | ArcTo 0,%.2f,%.2f,%.2f,0,0,0 | LineTo 0,%.2f | ArcTo %.2f,0,%.2f,%.2f,0,0,0 | ClosePath 1',
        r, w, w, h, r, h, h - r, r, r, r, r, r, r))
    add('Path Panel | StrokeWidth 0 | Fill Color ' .. rgba(S.back, S.back_alpha))
end

local function cpu_radius(k, count)
    local step = math.min(11, 66 / count)
    return 90 - (k - 0.5) * step, step
end

local function cpu_segments(cx, cy, loads, groups)
    local n, gap_group, gap = #loads, 6, 1.2
    local seg = (240 - gap_group * (#groups - 1) - gap * (n - #groups)) / n
    local a, i = 0, 0
    for _, count in ipairs(groups) do
        for _ = 1, count do
            i = i + 1
            arc(cx, cy, 80, 20, a, a + seg, S.ring_bg, 0.7 * S.ring_bg_alpha)
            -- the load grows outwards
            local h = 20 * math.min(1, loads[i] / 100)
            if h > 0.5 then arc(cx, cy, 70 + h / 2, h, a, a + seg, S.rings, 0.9) end
            a = a + seg + gap
        end
        a = a - gap + gap_group
        if i < n then   -- a small plus between P and E cores
            local m = a - gap_group / 2
            local x, y = on_ring(cx, cy, 80, m)
            local c, s, h = math.cos(math.rad(m)), math.sin(math.rad(m)), 2.6
            line(x - h * c, y - h * s, x + h * c, y + h * s, 1.3, S.text, 0.9)
            line(x - h * s, y + h * c, x + h * s, y - h * c, 1.3, S.text, 0.9)
        end
    end
end

local function draw_cpu()
    local cx, cy, c = 165, 120, V.cpu
    local n, x2 = #c.threads, cx - 13
    ring(cx, cy, 96, 3, 0, 240, (c.temp or 0) / 110,
        c.temp and level_colour(c.temp, 70, 85) or S.rings, 0.5)
    text(x2 - 48, mid(cy - 96), c.freq and string.format('%.2f GHz', c.freq) or '– GHz', 10, S.text, 'r')
    text(x2, mid(cy - 96), (c.temp or '–') .. ' °C', 10, S.text, 'r')
    local xdot = x2 - width('.00 %')
    if n <= 6 then
        for k = 1, n do
            local r, step = cpu_radius(k, n)
            ring(cx, cy, r, step - 1.5, 0, 240, c.threads[k] / 100, S.rings, 0.8 - (k - 1) * 0.4 / n)
            text(x2 - 48, mid(cy - r), 'CPU ' .. k, 10, S.text, 'r')
            text_dot(xdot, mid(cy - r), string.format('%.2f %%', c.threads[k]))
        end
    else
        cpu_segments(cx, cy, c.threads, c.groups)
        ring(cx, cy, 60, 13, 0, 240, c.total / 100, S.rings, 0.8)
        ring(cx, cy, 48, 8, 0, 240, c.load / n, S.rings, 0.6)
        -- performance, efficient and, on some, low power cores
        local kinds = n .. ' threads'
        if #c.groups > 1 then
            local g = {}
            for i, count in ipairs(c.groups) do g[i] = count .. (({ 'P', 'E', 'L' })[i] or '') end
            kinds = kinds .. '  ' .. table.concat(g, '+')
        end
        text(x2, mid(cy - 80), kinds, 10, S.text, 'r')
        local xl = xdot - width('000  ')
        text(xl, mid(cy - 60), 'CPU', 10, S.text, 'r')
        text_dot(xdot, mid(cy - 60), string.format('%.2f %%', c.total))
        text(xl, mid(cy - 48), 'load', 10, S.text, 'r')
        text_dot(xdot, mid(cy - 48), string.format('%.2f', c.load))
    end
    for k, p in ipairs(c.top) do
        local y = mid(cy + (k - 2) * 11)
        text(12, y, fit(p[1], cx - 36))
        text_dot(cx - width('0.00') / 2 + width('0'), y, string.format('%.2f %%', p[2]))
    end
    title(42, cy + 37, 'CPU')
end

local function draw_io()
    local cx, cy = 330, 110
    local x2 = cx + 150
    local xdot = x2 - width('.00 MiB')
    for k, g in ipairs({ { 55, 12, 8 }, { 42, 11, 8 }, { 30, 10, 7 } }) do
        local p = V.io[k]
        ring(cx, cy, g[1], g[2], 180, 420, p.rate / V.io.scale, S.rings, 0.8 - (k - 1) * 0.2)
        if p.peak >= 1 then peak(cx, cy, g[1], g[2], p.peak / V.io.scale, p.peak, g[3]) end
        if p.name ~= '' then
            row_dot(cx + 8, x2, mid(cy + g[1]), p.name, human_bytes(p.rate * 1024), 50, xdot)
        end
    end
    title_at_end(cx, cy, 55, 12, 420, 'IO TOP', 5)
    for _, d in ipairs({ { 'disk writes', V.io.write, -4 }, { 'disk reads', V.io.read, 8 } }) do
        local n, unit = human_bytes(d[2] * 1024):match('^(%S+) (%S+)$')
        text(cx - 6, mid(cy + d[3]), d[1])
        text_dot(xdot, mid(cy + d[3]), n)
        text(xdot + width('.00 '), mid(cy + d[3]), unit)
    end
end

local function draw_memory()
    local cx, cy, m = 318, 249, V.memory
    local x2 = cx + 155
    local function pct(v) return v[2] > 0 and v[1] / v[2] * 100 or 0 end
    ring(cx, cy, 62, 15, 180, 420, pct(m.ram) / 100, level_colour(pct(m.ram), 80, 95), 0.8)
    ring(cx, cy, 47, 12, 180, 420, pct(m.swap) / 100, level_colour(pct(m.swap), 50, 80), 0.6)
    title_at_end(cx, cy, 62, 15, 420, 'MEMORY')
    for k, p in ipairs(m.top) do
        row_dot(cx - 14, x2, cy - 17 + k * 11, p[1], string.format('%.2f %%', p[2]), 44)
    end
    local swap, ram = pair(m.swap), pair(m.ram)
    local digits = int_digits({ swap, ram })
    text(cx + 10, mid(cy + 47), 'SWAP')
    amounts(x2, mid(cy + 47), swap, digits)
    text(cx + 10, mid(cy + 62), 'RAM')
    amounts(x2, mid(cy + 62), ram, digits)
end

local function draw_filesystems()
    local cx, cy = 182, 292
    local x2, values = cx - 9, {}
    for k, fs in ipairs(V.fs) do values[k] = pair({ fs[2], fs[3] }) end
    local xl, digits = x2, int_digits(values)
    for k, fs in ipairs(V.fs) do
        local r, used = 64.5 - (k - 0.5) * 12.5, (fs[3] or 0) > 0 and fs[2] / fs[3] * 100 or 0
        ring(cx, cy, r, 11, 0, 240, used / 100, fs.calm and S.rings or level_colour(used, 93, 98),
            0.8 - (k - 1) * 0.15)
        xl = math.min(xl, amounts(x2, mid(cy - r), values[k], digits))
    end
    for k, fs in ipairs(V.fs) do
        text(xl - 6, mid(cy - 64.5 + (k - 0.5) * 12.5), fit(fs[1], xl - 6 - (2 - PAD_L)), 10, S.text, 'r')
    end
    title(cx - 147, cy + 7, 'FILESYSTEM')
end

local function network_symbol(x, y)
    for _, b in ipairs({ { 2.5, -4, 4, 3 }, { 0, 1, 4, 3 }, { 5, 1, 4, 3 }, { 4.1, -1, 0.8, 1.2 },
        { 1.6, -0.4, 5.8, 0.8 }, { 1.6, 0, 0.8, 1 }, { 6.6, 0, 0.8, 1 } }) do
        box(x + b[1], y + b[2], b[3], b[4], S.text)
    end
end

local function draw_network()
    local cx, cy, n = 288, 383, V.net
    local x1, x2 = cx + 7, cx + 163
    ring(cx, cy, 51, 15, 180, 420, n.down / n.max_down, S.rings, 0.8)
    ring(cx, cy, 36, 10, 180, 420, n.up / n.max_up, S.rings, 0.6)
    title_at_end(cx, cy, 51, 15, 420, 'NETWORK', 8)
    local xt = cx + 58.5 * math.sin(math.rad(60)) + 8
    local xi = xt + 12
    text(xt, mid(cy - 12.5), n.iface and n.kind or 'offline')
    if n.iface then
        peak(cx, cy, 51, 15, n.peak_down / n.max_down, n.peak_down, 8)
        peak(cx, cy, 36, 10, n.peak_up / n.max_up, n.peak_up, 7)
        network_symbol(xt, cy - 1)
        -- the adapter is mostly called Ethernet too, the network says more
        text(xi, mid(cy - 1), fit(n.kind == 'Ethernet' and n.name or n.iface, x2 - xi))
    end
    if n.iface and n.essid then
        disc(xt + 4.5, cy + 14, 1.1, S.text)
        for _, r in ipairs({ 3.4, 6 }) do arc(xt + 4.5, cy + 14, r, 1.1, -45, 45, S.text, 1) end
        local l = wrap2(n.essid, x2 - xi, 11, x2 - x1)
        text(xi, mid(cy + 11), l[1])
        if l[2] then   -- a small return arrow, the rest centred below
            local x, y = xi + width(l[1]) + 4, cy + 12.5
            line(x + 6, y - 4.5, x + 6, y, 0.9, S.text, 0.6)
            line(x + 6, y, x, y, 0.9, S.text, 0.6)
            line(x + 2, y - 2, x, y, 0.9, S.text, 0.6)
            line(x, y, x + 2, y + 2, 0.9, S.text, 0.6)
            local wr = width(l[2])
            text(math.max(x1, math.min(xi + (width(l[1]) - wr) / 2, x2 - wr)), mid(cy + 22), l[2])
        end
    end
    -- addresses in one column; IPv6 on two lines if it is too long
    local xv = x1 + width('IPv4') + 2.5 * width(' ')
    local rows = { { 66, 'Local', 'IPv4', n.ip or '–' }, { 77, 'Public', 'IPv4', n.nat or n.public or '–' } }
    if n.ip6 and width(n.ip6) > x2 - xv then
        local pos = 0
        for _ = 1, 4 do pos = n.ip6:find(':', pos + 1, true) or pos end
        rows[3] = { 88, nil, 'IPv6', n.ip6:sub(1, pos) }
        rows[4] = { 99, nil, nil, n.ip6:sub(pos + 1) }
    else
        rows[3] = { 88, nil, 'IPv6', n.ip6 or '–' }
    end
    for _, r in ipairs(rows) do
        local y = mid(cy + r[1])
        if r[2] then text(x1 - width(' '), y, r[2], 10, S.text, 'r') end
        text(x1, y, r[3])
        text(xv, y, r[4])
    end
    if not n.nat and n.public and (n.levels or 0) >= 2 then
        text(xv + width(n.public) + 1, mid(cy + 77) - 3, n.levels, 7)
    end
    -- rates after the label, totals at the right edge
    local xdot = x1 + width('Down') + 8 + width('000')
    for _, d in ipairs({ { 'Up', 36, n.up, n.total_up }, { 'Down', 51, n.down, n.total_down } }) do
        local y = mid(cy + d[2])
        text(x1, y, d[1])
        text_dot(xdot, y, n.iface and human_bytes(d[3] * 1024) or '–')
        if n.iface and d[4] then
            local xs = amounts(x2, y, { human_bytes(d[4]) }, 1) - width(' ')
            text(xs, mid(cy + d[2], 12), '∑', 12, S.text, 'r')
        end
    end
end

local function draw_battery()
    local cx, cy, b = 268, 508, V.battery
    disc(cx, cy, 11.5, S.ring_bg, 0.6 * S.ring_bg_alpha)
    if not b then
        local p = {}
        for i, q in ipairs({ { 1.5, -8 }, { -4.5, 1 }, { -0.5, 1 }, { -1.5, 8 }, { 4.5, -1 }, { 0.5, -1 } }) do
            p[i] = string.format('%s%.3f,%.3f', i > 1 and 'LineTo ' or '', sx(cx + q[1] * 0.9), sy(cy + q[2] * 0.9))
        end
        send('ShapeBattery', 'Bolt', table.concat(p, ' | ') .. ' | ClosePath 1')
        add('Path Bolt | StrokeWidth 0 | Fill Color 255,255,255,255')
        title(cx + 23, cy + 4, 'AC POWER')
        return
    end
    local two = #b.percent > 1
    for k, g in ipairs(two and { { 22.5, 6, 0.8 }, { 16.5, 4, 0.6 } } or { { 20, 11, 0.8 } }) do
        local p = b.percent[k]
        ring(cx, cy, g[1], g[2], 180, 420, p / 100, level_colour(p, 30, 10, true), g[3])
    end
    title(cx + 23, cy + 4, 'BATTERY')
    text(cx, mid(cy, 11), b.status:sub(1, 1):upper(), 11, 0xffffff, 'c')
    text(cx + 7, mid(cy + 20), (two and string.format('%d %% / %d %%', b.percent[1], b.percent[2])
        or string.format('%d %%', b.percent[1])) .. '  ' .. b.status)
    text(cx + 7, mid(cy + 32), b.time)
end

-- Ticks from the outer edge inwards, every major-th one longer
local function ticks(cx, cy, r, th, n, major, frac)
    for i = 0, n do
        local len = i % major == 0 and th * 0.35 or th * 0.22
        local x0, y0 = on_ring(cx, cy, r + th / 2, 240 * i / n)
        local x1, y1 = on_ring(cx, cy, r + th / 2 - len, 240 * i / n)
        line(x0, y0, x1, y1, 1, i / n < frac and S.ring_bg or S.rings, 1)
    end
end

local function draw_clock()
    local cx, cy, t = 198, 450, os.date('*t')
    for _, g in ipairs({ { 37.2, 14.4, t.sec / 60, 0.8, 60, 5 }, { 22.8, 10.8, t.min / 60, 0.6, 12, 3 },
        { 12, 7.2, t.hour / 24, 0.4, 24, 6 } }) do
        ring(cx, cy, g[1], g[2], 0, 240, g[3], S.rings, g[4])
        ticks(cx, cy, g[1], g[2], g[5], g[6], g[3])
    end
    local M = 'Michroma'
    local xr, y = cx - 17, mid(cy - 44.4, 13, M)   -- y: centre of the date
    text(xr, mid(y, 13, M), SKIN:GetMeasure('Date'):GetStringValue(), 13, S.title, 'r', M)
    local time = trim(SKIN:GetMeasure('Time'):GetStringValue())
    local digits, ampm = time:match('^([%d:.]+)%s+(%a[%a.]*)$')
    text_tabular(xr, mid(y + 22, 22, M), digits or time, 22, S.text, M)
    if ampm then text(xr, mid(y + 39, 11, M), ampm, 11, S.text, 'r', M) end
end

local function draw_system()
    local s, x = V.system, BASE_W / 2 - PAD_L
    text(x, 564, s.name, 14, S.title, 'c', 'Michroma')
    local up = 'up ' .. s.uptime
    if (s.updates or 0) > 0 then
        up = up .. ' · ' .. s.updates .. (s.updates == 1 and ' update pending' or ' updates pending')
    end
    text(x, 581, up, 10, S.text, 'c')
end

---------------------------------------------------------- show and hide ----

local collapsed, slide, shown = false, nil, false

-- The bar is another skin: it gets the state and the colour when they change
local told
local function tell_bar()
    local call = string.format("state(%s, '%06x')", tostring(collapsed), S.title)
    if call == told then return end
    told = call
    SKIN:Bang('!CommandMeasure', 'Script', call, SKIN:GetVariable('ROOTCONFIG') .. '\\Bar')
end

local function draw_all()
    n_text = 0
    local draw = { draw_back, draw_cpu, draw_io, draw_memory, draw_filesystems, draw_network, draw_battery, draw_clock }
    for i, name in ipairs(SECTIONS) do
        section(name, draw[i])
        send('Shape' .. name, 'Hidden', '0')
    end
    draw_system()
    for i = n_text + 1, TEXTS do send('T' .. i, 'Hidden', '1') end
end

local function move(x)
    shift = x
    for _, name in ipairs(SECTIONS) do send('Shape' .. name, 'X', string.format('%.2f', x)) end
    for i = 1, math.min(n_text, TEXTS) do place(i) end
end

local function show_now()
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end

-- What is outside costs nothing
local function hide_all()
    for _, name in ipairs(SECTIONS) do send('Shape' .. name, 'Hidden', '1') end
    for i = 1, TEXTS do send('T' .. i, 'Hidden', '1') end
end

function toggle()
    if not V then return end
    collapsed = not collapsed
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Collapsed', collapsed and '1' or '0', SKIN:GetVariable('@') .. 'Settings.inc')
    tell_bar()
    if not collapsed then draw_all() end
    slide = { from = shift, to = collapsed and BASE_W * S.scale or 0, start = os.clock() }
    SKIN:Bang('!CommandMeasure', 'Slide', 'Stop 1')
    SKIN:Bang('!CommandMeasure', 'Slide', 'Execute 1')
end

function slide_step()
    if not slide then return end
    local p = math.min(1, (os.clock() - slide.start) / 0.3)
    move(slide.from + (slide.to - slide.from) * p * p * (3 - 2 * p))   -- starts and ends gently
    if p == 1 then
        slide = nil
        if collapsed then hide_all() end
    end
    show_now()
end

------------------------------------------------------------------ main ----

function Initialize()
    for name, m in pairs(modules.metrics) do
        fonts[name] = {
            ascent = m.ascent / m.em, digit = m.digit / m.em,
            -- not in this font: Windows takes another one, mostly wider
            advance = function(c) return m.widths[c] and m.widths[c] / m.em or c >= 0x2e80 and 1 or 0.6 end,
        }
    end
    local function colour(name) return tonumber(SKIN:GetVariable(name, ''), 16) end
    S = {
        scale = tonumber(SKIN:GetVariable('Scale')) or 1.3,
        panel = colour('PanelColour') or 0x101418,
        shadow_soft = tonumber(SKIN:GetVariable('ShadowSoft', '0')) or 0,
        back_alpha = tonumber(SKIN:GetVariable('PanelAlpha')) or 0.55,
        rings = colour('Rings'), title = colour('Titles'), text = colour('Text'),
        ring_bg = colour('RingBg'), ring_bg_alpha = tonumber(SKIN:GetVariable('RingBgAlpha')),
        ring_fade = 1, dim = 0.36,
        warn = 0xff7200, crit = 0xff000d,
    }
    if SKIN:GetVariable('Look') == 'transparent' then S.shadow = colour('Shadow') else S.back = S.panel end
    collapsed = SKIN:GetVariable('Collapsed') == '1'
    -- without the dark box, light rings would vanish on light pictures
    S.bare = SKIN:GetVariable('Theme') == 'auto' and not S.back
    set_colours('', '', SKIN:GetVariable('Light'))
    if SKIN:GetVariable('Test') == '1' then
        V = modules.test()
    else
        read_values = modules.values(SKIN)
    end
end

-- Theme auto: colours of the desktop picture, asked for when it changes
local picture

-- The empty part of the rings on a bare picture, made from the ring colour
local function empty_rings()
    if not S.bare then return end
    local c = { math.floor(S.rings / 65536) % 256, math.floor(S.rings / 256) % 256, S.rings % 256 }
    local style, alpha = SKIN:GetVariable('EmptyRings'), 1
    local sum = math.max(c[1], c[2], c[3]) + math.min(c[1], c[2], c[3])
    local function mix(f) return math.floor(f(c[1])) * 65536 + math.floor(f(c[2])) * 256 + math.floor(f(c[3])) end
    if style == 'shade' then           -- the same hue, dark
        S.ring_bg = mix(function(v) return v * S.dim end)
    elseif style == 'contrast' then    -- the opposite hue, dark
        S.ring_bg = mix(function(v) return (sum - v) * 0.42 end)
    elseif style == 'tint' then        -- the same colour, translucent
        S.ring_bg, alpha = S.rings, 0.5
    else
        S.ring_bg = 0x3a3f45
    end
    S.ring_bg_alpha, S.ring_fade = alpha, 0.92
end

function set_colours(rings, titles, light)
    -- darker empty rings on a light picture, lighter ones on a dark picture
    light = tonumber(light)
    if light then S.dim = math.max(0.28, math.min(0.46, 0.5 - light * 0.0024)) end
    S.rings, S.title = tonumber(rings, 16) or S.rings, tonumber(titles, 16) or S.title
    empty_rings()
end

function take_colours()   -- when info.ps1 has finished
    local out = SKIN:GetMeasure('InfoColour'):GetStringValue()
    local rings, titles, light = out:match('rings=(%x+)'), out:match('titles=(%x+)'), out:match('light=(%d+)')
    if not (rings and titles and light) then return end
    set_colours(rings, titles, light)
    -- kept for the next start, so that it does not begin in another colour
    local file = SKIN:GetVariable('@') .. 'Themes\\auto.inc'
    for key, value in pairs({ Rings = rings, Titles = titles, Light = light }) do
        if SKIN:GetVariable(key) ~= value then SKIN:Bang('!WriteKeyValue', 'Variables', key, value, file) end
    end
end

local function watch_picture()
    local now = SKIN:GetMeasure('Wallpaper'):GetStringValue() .. SKIN:GetMeasure('WallpaperHistory'):GetStringValue()
    if now == picture then return end
    picture = now
    -- right edge, middle of the height above the taskbar, as bar.lua places it
    local n = tonumber(SKIN:GetVariable('Monitor')) or 0
    local function size(name)
        return tonumber((SKIN:ReplaceVariables('#' .. name .. (n > 0 and '@' .. n or '') .. '#')))
            or tonumber(SKIN:GetVariable(name))
    end
    local sw, sh = size('SCREENAREAWIDTH'), size('SCREENAREAHEIGHT')
    local w, h = 522 * S.scale / sw, BASE_H * S.scale / sh
    local y = (size('WORKAREAY') - size('SCREENAREAY') + size('WORKAREAHEIGHT') / 2) / sh - h / 2
    SKIN:Bang('!SetVariable', 'Place', string.format('%.3f,%.3f,%.3f,%.3f,%.4f',
        math.max(0, 1 - w), math.max(0, y), math.min(1, w), math.min(1, h), sw / sh))
    SKIN:Bang('!UpdateMeasure', 'InfoColour')
    SKIN:Bang('!CommandMeasure', 'InfoColour', 'Run')
end

local updates = 0
function Update()
    updates = updates + 1
    if SKIN:GetVariable('Theme') == 'auto' then watch_picture() end
    if read_values then V = read_values() end
    if not V then return 0 end   -- nothing is shown until the values are valid
    tell_bar()
    if collapsed and not slide then
        move(BASE_W * S.scale)
        hide_all()
    else
        draw_all()
    end
    -- Values are there: fade in, the bar too. Not in the first update, which
    -- comes before OnRefreshAction hides the skin
    if not shown and updates > 1 then
        shown = true
        show_now()
        SKIN:Bang('!ShowFade')
        SKIN:Bang('!ShowFade', SKIN:GetVariable('ROOTCONFIG') .. '\\Bar')
    end
    return n_text
end
