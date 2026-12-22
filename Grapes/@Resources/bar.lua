-- Made by tools/build.py from src/, change it there
-- The bar at the edge of the screen that shows and hides the widget

local k, panel, alpha, transparent
local collapsed, hovered, colour = false, false, 'dfe5ec'

local function rgba(hex, a)
    return string.format('%d,%d,%d,%d', tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16),
        tonumber(hex:sub(5, 6), 16), a * 255)
end

local function draw()
    local w, h = 10 * k, 598 * k
    -- transparent look: only the arrow. The area around it is as good as
    -- invisible (1 of 255), but takes the clicks, and shows under the mouse
    local top, bottom, fill = 0, h, alpha + (hovered and 0.2 or 0)
    if transparent then
        top, bottom, fill = h / 2 - 30 * k, h / 2 + 30 * k, hovered and 0.4 or 1 / 255
    end
    local n = 0
    local function shape(s)
        n = n + 1
        SKIN:Bang('!SetOption', 'Bar', n == 1 and 'Shape' or 'Shape' .. n, s)
    end
    -- round corners on the left, unless the open panel joins there
    local r = (collapsed or transparent) and 8 * k or 0
    local edge = string.format('%.2f,%.2f | LineTo %.2f,%.2f | LineTo %.2f,%.2f | LineTo %.2f,%.2f',
        r, top, w, top, w, bottom, r, bottom)
    if r > 0 then
        edge = edge .. string.format(' | ArcTo 0,%.2f,%.2f,%.2f,0,0,0 | LineTo 0,%.2f | ArcTo %.2f,%.2f,%.2f,%.2f,0,0,0',
            bottom - r, r, r, top + r, r, top, r, r)
    end
    SKIN:Bang('!SetOption', 'Bar', 'Edge', edge .. ' | ClosePath 1')
    shape('Path Edge | StrokeWidth 0 | Fill Color ' .. rgba(panel, fill))
    -- an arrow in the direction the widget will move, with a dark edge if
    -- there is no bar behind it
    local x, y, d = w / 2, h / 2, (collapsed and -2 or 2) * k
    local function arrow(width, line_colour)
        for _, side in ipairs({ -1, 1 }) do
            shape(string.format('Line %.2f,%.2f,%.2f,%.2f | StrokeWidth %.2f | Stroke Color %s'
                .. ' | StrokeStartCap Round | StrokeEndCap Round',
                x - d, y + side * 5 * k, x + d, y, width * k, line_colour))
        end
    end
    if transparent then arrow(3.4, rgba('000000', 0.5)) end
    arrow(1.6, rgba(hovered and 'ffffff' or colour, 1))
    SKIN:Bang('!UpdateMeter', 'Bar')
    SKIN:Bang('!Redraw')
end

-- A size of monitor n (0 = the primary one), nil if there is no such monitor
local function size(name, n)
    local v = '#' .. name .. (n > 0 and '@' .. n or '') .. '#'
    return tonumber((SKIN:ReplaceVariables(v)))
end

-- The widget and the bar to the right edge of the monitor in Settings.inc,
-- in the middle of the height the taskbar leaves free
local function place()
    local n = tonumber(SKIN:GetVariable('Monitor')) or 0
    if not size('SCREENAREAHEIGHT', n) then n = 0 end   -- unplugged
    local y = 50
    local work, area, h = size('WORKAREAY', n), size('SCREENAREAY', n), size('SCREENAREAHEIGHT', n)
    if work and area and h and h > 0 then y = (work - area + size('WORKAREAHEIGHT', n) / 2) / h * 100 end
    local at = n > 0 and '@' .. n or ''
    local root = SKIN:GetVariable('ROOTCONFIG')
    for _, config in ipairs({ root, root .. '\\Bar' }) do
        SKIN:Bang('!SetWindowPosition', '100%' .. at, string.format('%.3f%%%s', y, at), '100%', '50%', config)
    end
end

-- Called by grapes.lua
local in_place = false
function state(is_collapsed, new_colour)
    if not in_place then   -- now both skins are there
        in_place = true
        place()
    end
    collapsed, colour = is_collapsed, new_colour
    draw()
end

function hover(on)
    hovered = on
    draw()
end

-- From the menu
function next_monitor()
    local n = (tonumber(SKIN:GetVariable('Monitor')) or 0) + 1
    if not size('SCREENAREAHEIGHT', n) then n = 1 end
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Monitor', n, SKIN:GetVariable('@') .. 'Settings.inc')
    SKIN:Bang('!SetVariable', 'Monitor', n)
    place()
    SKIN:Bang('!Refresh', SKIN:GetVariable('ROOTCONFIG'))   -- other place, other colours
end

function Initialize()
    k = tonumber(SKIN:GetVariable('Scale')) or 1.3
    panel = SKIN:GetVariable('PanelColour', '')
    if not panel:match('^%x%x%x%x%x%x$') then panel = '101418' end
    transparent = SKIN:GetVariable('Look') == 'transparent'
    alpha = 0.75
    collapsed = SKIN:GetVariable('Collapsed') == '1'
end

function Update()
    draw()
    return 0
end
