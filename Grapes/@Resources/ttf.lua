-- Widths and heights of the characters, read from the font files: Rainmeter
-- does not tell a script how wide a text is

local function load_font(path)
    local f = assert(io.open(path, 'rb'))
    local d = f:read('*a')
    f:close()
    local function u16(o) local a, b = d:byte(o + 1, o + 2) return a * 256 + b end
    local function s16(o) local v = u16(o) return v >= 32768 and v - 65536 or v end
    local function u32(o) return u16(o) * 65536 + u16(o + 2) end

    local tab = {}
    for i = 0, u16(4) - 1 do
        local o = 12 + i * 16
        tab[d:sub(o + 1, o + 4)] = u32(o + 8)
    end
    local em, long_loca = u16(tab.head + 18), u16(tab.head + 50) == 1
    local metrics = u16(tab.hhea + 34)

    -- the Unicode table of the basic plane (format 4)
    local map
    for i = 0, u16(tab.cmap + 2) - 1 do
        local o = tab.cmap + u32(tab.cmap + 4 + i * 8 + 4)
        if u16(o) == 4 then map = o end
    end
    local segs = map and u16(map + 6) / 2 or 0
    local function glyph(c)
        for i = 0, segs - 1 do
            if c <= u16(map + 14 + i * 2) then
                local start = u16(map + 16 + segs * 2 + i * 2)
                if c < start then return 0 end
                local delta = u16(map + 16 + segs * 4 + i * 2)
                local ro = map + 16 + segs * 6 + i * 2
                local range = u16(ro)
                if range == 0 then return (c + delta) % 65536 end
                local g = u16(ro + range + (c - start) * 2)
                return g == 0 and 0 or (g + delta) % 65536
            end
        end
        return 0
    end

    local font, widths = {}, {}
    -- advance width of a character (code point) at size 1
    function font.advance(c)
        local w = widths[c]
        if not w then
            local g = glyph(c)
            -- not in this font: Windows takes another one, mostly wider
            w = g == 0 and (c >= 0x2e80 and 1 or 0.6)
                or u16(tab.hmtx + math.min(g, metrics - 1) * 4) / em
            widths[c] = w
        end
        return w
    end
    -- height of a character above the baseline at size 1
    function font.height(c)
        local g = glyph(c)
        local o = long_loca and u32(tab.loca + g * 4) or u16(tab.loca + g * 2) * 2
        return s16(tab.glyf + o + 8) / em
    end
    font.ascent = s16(tab.hhea + 4) / em
    return font
end

return load_font
