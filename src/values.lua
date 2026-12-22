-- The values of this machine, from the measures in Measures.inc, in the form
-- of test.lua. Returns a function that gives them, nil while not yet valid

return function(SKIN)
    local measures = {}
    local function get(name)
        local m = measures[name] or SKIN:GetMeasure(name)
        measures[name] = m
        return m
    end
    local function num(name) return get(name):GetValue() or 0 end
    local function str(name) return get(name):GetStringValue() or '' end

    local threads = math.min(128, tonumber(os.getenv('NUMBER_OF_PROCESSORS')) or 1)
    for k = 1, threads do SKIN:Bang('!EnableMeasure', 'Cpu' .. k) end
    local arch = ({ AMD64 = 'x64', ARM64 = 'ARM64' })[os.getenv('PROCESSOR_ARCHITECTURE') or ''] or ''
    local want_updates = SKIN:GetVariable('Updates') == '1'
    local updates, load = 0, nil

    -- The highest value of the last while, sinking with a half-life
    local kept = {}
    local function highest(key, value, half_life, least)
        kept[key] = math.max(value, (kept[key] or 0) * 0.5 ^ (1 / half_life))
        return math.max(kept[key], least or 0)
    end

    -- Windows names only processes that do something at the moment. With less
    -- than three, those shown last stay with 0, or the lines would come and go
    local last = { CPU = {}, RAM = {}, IO = {} }
    local function top(kind, value)
        local list, seen = {}, {}
        for i = 1, 3 do
            local name = str('Top' .. kind .. i)
            if name ~= '' then
                list[#list + 1] = { name, value(num('Top' .. kind .. i)) }
                seen[name] = true
            end
        end
        for _, name in ipairs(last[kind]) do
            if #list < 3 and not seen[name] then list[#list + 1] = { name, 0 } end
        end
        for i, p in ipairs(list) do last[kind][i] = p[1] end
        return list
    end

    -- Answers of info.ps1: started here, read when they are there
    local function lines(name)
        local t = {}
        for k, v in str(name):gmatch('([%w_]+)=([^\r\n]*)') do t[k] = v end
        return t
    end

    -- Fast cores first, then the efficient ones: the threads in that order and
    -- how many there are of each kind. The numbers of Windows may alternate
    local order, groups = nil, { threads }
    local function find_cores()
        local classes, by_class, found = {}, {}, {}
        for c in (lines('InfoCores').classes or ''):gmatch('%d+') do classes[#classes + 1] = tonumber(c) end
        if #classes ~= threads then return end
        for k, c in ipairs(classes) do
            if not by_class[c] then
                by_class[c] = {}
                found[#found + 1] = c
            end
            table.insert(by_class[c], k)
        end
        table.sort(found, function(a, b) return a > b end)
        order, groups = {}, {}
        for _, c in ipairs(found) do
            groups[#groups + 1] = #by_class[c]
            for _, k in ipairs(by_class[c]) do order[#order + 1] = k end
        end
    end

    local function cpu()
        if not order and threads > 6 then find_cores() end
        local c = { total = num('Cpu'), threads = {}, groups = groups }
        for k = 1, threads do c.threads[k] = num('Cpu' .. (order and order[k] or k)) end
        -- Linux counts running and waiting threads, averaged over a minute
        local now = c.total / 100 * threads + num('Queue')
        load = load and load + (now - load) * (1 - math.exp(-1 / 60)) or now
        c.load = load
        local base, perf = num('BaseMhz') / 1000, num('Performance')
        -- virtual machines give absurd values
        if base > 0 then c.freq = perf > 0 and perf < 300 and base * perf / 100 or base end
        local kelvin = num('ThermalZone')
        if kelvin > 283 and kelvin < 393 then c.temp = math.floor(kelvin - 273.15 + 0.5) end
        c.top = top('CPU', function(v) return v end)
        return c
    end

    local function io_top()
        local io = { read = num('DiskRead') / 1024, write = num('DiskWrite') / 1024 }
        -- the counters of the processes include network and pipes: no process
        -- does more than the disks together
        local list = top('IO', function(v) return math.min(v / 1024, io.read + io.write) end)
        for i = 1, 3 do
            local p = list[i] or { '', 0 }
            io[i] = { name = p[1], rate = p[2], peak = highest('io' .. i, p[2], 20) }
        end
        io.scale = highest('io', io[1].rate, 900, 1024)
        return io
    end

    local function memory()
        local total = num('RamTotal')
        local page = math.max(0, num('CommitTotal') - total)
        return {
            ram = { num('Ram'), total },
            swap = { page * num('PageUsage') / 100, page },
            top = top('RAM', function(v) return total > 0 and v / total * 100 or 0 end),
        }
    end

    -- Four places. What is plugged in or connected is there for a reason: USB
    -- sticks, cards and network drives push out fixed drives, but never the
    -- system drive. EFI and recovery partition fill places that are left
    local LETTERS = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
    local system_drive = (os.getenv('SystemDrive') or 'C:'):sub(1, 1):upper()
    local want_network = SKIN:GetVariable('NetworkDrives') == '1'
    local asked, network_letters, network_next = {}, '', 0
    local volumes_next = 0

    -- Size and name of a drive are only asked for while it is there
    local function ask(d, on)
        if (asked[d] or false) == on then return end
        asked[d] = on
        for _, m in ipairs({ 'Free', 'Size', 'Label' }) do
            SKIN:Bang(on and '!EnableMeasure' or '!DisableMeasure', m .. d)
            if on then SKIN:Bang('!UpdateMeasure', m .. d) end
        end
    end

    local function network_drives(letters, now)
        if letters == '' then return {} end
        if letters ~= network_letters or now >= network_next then
            network_letters, network_next = letters, now + 300
            SKIN:Bang('!CommandMeasure', 'InfoNetwork', 'Run')
        end
        local list, info = {}, lines('InfoNetwork')
        for d in letters:gmatch('.') do
            -- no size: not reachable, or not known
            local used, size, name = (info[d] or ''):match('^([%d?]+),([%d?]+),(.*)$')
            if used then
                list[#list + 1] = { d .. ':' .. (name ~= '' and ' ' .. name or ''), tonumber(used), tonumber(size) }
            end
        end
        return list
    end

    local function drives(now)
        local fixed, removable, letters = {}, {}, ''
        for d in LETTERS:gmatch('.') do
            local kind = num('Type' .. d)   -- 3 removable, 4 fixed, 5 network
            -- removable at A: and B: is a floppy, which would rattle
            local here = kind == 4 or kind == 3 and d > 'B'
            ask(d, here)
            if kind == 5 then letters = letters .. d end
            local size = here and num('Size' .. d) or 0
            if size > 0 then
                local label = d ~= system_drive and str('Label' .. d) or ''
                local fs = { d .. ':' .. (label ~= '' and ' ' .. label or ''), size - num('Free' .. d), size }
                if d == system_drive then table.insert(fixed, 1, fs)
                elseif kind == 4 then fixed[#fixed + 1] = fs
                else removable[#removable + 1] = fs end
            end
        end
        local list, guests = {}, removable
        for _, fs in ipairs(want_network and network_drives(letters, now) or {}) do
            guests[#guests + 1] = fs
        end
        while #fixed > 1 and #fixed + #guests > 4 do table.remove(fixed) end
        for _, group in ipairs({ fixed, guests }) do
            for _, fs in ipairs(group) do
                if #list < 4 then list[#list + 1] = fs end
            end
        end
        if #list < 4 then
            if now >= volumes_next then
                volumes_next = now + 3600
                SKIN:Bang('!CommandMeasure', 'InfoVolumes', 'Run')
            end
            local info = lines('InfoVolumes')
            for _, v in ipairs({ { 'EFI', info.system }, { 'Recovery', info.recovery, true } }) do
                local used, size = (v[2] or ''):match('^(%d+),(%d+)')
                -- a recovery partition is always nearly full: no warning
                if used and #list < 4 then
                    list[#list + 1] = { v[1], tonumber(used), tonumber(size), calm = v[3] }
                end
            end
        end
        return list
    end

    local net_key, net_next, totals = nil, 0, nil
    local function network(now)
        local iface, ip, kind = str('Adapter'), str('Ip'), num('AdapterType')
        if num('AdapterState') ~= 1 or iface == '' then
            net_key = nil
            return { down = 0, up = 0, max_down = 1, max_up = 1 }
        end
        if not ip:match('^%d+%.%d+%.%d+%.%d+$') then ip = nil end
        local n = { iface = iface, ip = ip, down = num('NetDown') / 1024, up = num('NetUp') / 1024 }
        -- interface types: 71 WiFi, 243/244 mobile, 23/53/131 PPP and tunnels
        n.kind = kind == 71 and 'WiFi' or (kind == 243 or kind == 244) and 'Mobile'
            or (kind == 23 or kind == 53 or kind == 131) and 'VPN' or 'Ethernet'
        -- another network: ask at once, what was known is no longer true
        local key = iface .. ' ' .. (ip or '')
        if key ~= net_key then
            net_key, net_next, totals, kept.down, kept.up = key, 0, nil, nil, nil
        end
        if now >= net_next then
            net_next = now + 3600
            SKIN:Bang('!CommandMeasure', 'InfoNet', 'Run')
            totals = nil
        end
        local info = net_next - now < 3598 and lines('InfoNet') or {}
        if info.adapter == iface then
            -- the name of the profile is that of the WiFi network; asking for the
            -- SSID itself needs access to the location since Windows 11 24H2
            if n.kind == 'WiFi' then n.essid = info.name else n.name = info.name end
            n.ip6, n.public = info.ip6, ip and info.public
            n.nat, n.levels = ip and info.nat, tonumber(info.levels)
            if not totals and info.total_down then
                totals = { tonumber(info.total_down) or 0, tonumber(info.total_up) or 0 }
            elseif totals then
                totals = { totals[1] + n.down * 1024, totals[2] + n.up * 1024 }
            end
        end
        n.total_down, n.total_up = totals and totals[1], totals and totals[2]
        n.max_down, n.max_up = highest('down', n.down, 900, 128), highest('up', n.up, 900, 128)
        n.peak_down, n.peak_up = highest('peak_down', n.down, 20), highest('peak_up', n.up, 20)
        return n
    end

    local function span(sec)
        local d, h, m = math.floor(sec / 86400), math.floor(sec / 3600) % 24, math.floor(sec / 60) % 60
        return (d > 0 and d .. 'd ' or '') .. h .. 'h ' .. m .. 'm'
    end

    local function battery()
        local state = num('PowerStatus')   -- 0: no battery, 1: charging
        if state == 0 then return nil end
        local pct, left = num('PowerPercent'), num('PowerLifetime')
        local on_mains = num('PowerACLine') == 1
        return {
            percent = { pct },
            status = state == 1 and 'charging' or on_mains and 'full' or 'discharging',
            time = not on_mains and left > 0 and left < 360000 and span(left) or '',
        }
    end

    local count, updates_next = 0, 0
    return function()
        count = count + 1
        local now = os.time()
        -- rates and loads are differences, the first ones are not valid; the
        -- answers of info.ps1 are waited for, but not for long
        if count == 1 and threads > 6 then SKIN:Bang('!CommandMeasure', 'InfoCores', 'Run') end
        if count < 8 then
            local fs, net = drives(now), network(now)
            if count < 3 or volumes_next > 0 and str('InfoVolumes') == ''
                or net.iface and str('InfoNet') == '' then return nil end
        end
        if want_updates and count > 30 and now >= updates_next then
            updates_next = now + 6 * 3600
            SKIN:Bang('!CommandMeasure', 'InfoUpdates', 'Run')
        end
        updates = tonumber(lines('InfoUpdates').updates) or updates
        return {
            cpu = cpu(), io = io_top(), memory = memory(), fs = drives(now), net = network(now),
            battery = battery(),
            system = { name = str('Product') .. '  ' .. arch, uptime = span(num('Uptime')), updates = updates },
        }
    end
end
