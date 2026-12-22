-- Fixed values, for hardware the machine lacks and for screenshots.
-- Only documentation addresses here. Sizes in bytes, rates in KiB/s.
local G, M = 1024 ^ 3, 1024 ^ 2
local threads = {}
for k = 1, 16 do threads[k] = (k * 37) % 100 end
return {
    cpu = {
        total = 37.25, load = 3.42, freq = 3.61, temp = 71,
        threads = threads, groups = { 8, 8 },
        top = { { 'firefox.exe', 12.25 }, { 'explorer.exe', 3.5 }, { 'dwm.exe', 0.75 } },
    },
    io = {
        scale = 3200, write = 1840, read = 96.5,
        { name = 'MsMpEng.exe', rate = 2900, peak = 3100 },
        { name = 'firefox.exe', rate = 1200, peak = 1900 },
        { name = 'System', rate = 220, peak = 900 },
    },
    memory = {
        ram = { 13.42 * G, 31.82 * G }, swap = { 0.52 * G, 4.75 * G },
        top = { { 'firefox.exe', 8.14 }, { 'MsMpEng.exe', 2.35 }, { 'explorer.exe', 1.27 } },
    },
    fs = {
        { 'C:', 184.09 * G, 475.79 * G }, { 'D:', 881.5 * G, 931.51 * G },
        { 'E:', 8.89 * M, 123.71 * M }, { 'Backup', 1.2 * 1024 * G, 3.64 * 1024 * G },
    },
    net = {
        kind = 'WiFi', iface = 'WLAN', essid = 'Grapes on the terrace_5GHz',
        down = 9870, up = 1060, max_down = 12500, max_up = 1500,
        peak_down = 11800, peak_up = 1280,
        total_down = 377 * G, total_up = 42.3 * G,
        ip = '192.0.2.20', public = '203.0.113.77', levels = 2,
        ip6 = '2001:db8:c0de:2200:4a1f:9bff:fe33:e801',
    },
    battery = { percent = { 65 }, status = 'discharging', time = '3h 12m' },
    system = { name = 'Windows 11 Pro  x64', uptime = '14h 58m', updates = 2 },
}
