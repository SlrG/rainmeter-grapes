# Plan

Goal: the design of conky-grapes (state of December 2026) as a Rainmeter skin.
It is a new implementation: `grapes.lua` draws with cairo and reads `/proc` and
`/sys`, neither exists in Rainmeter. The points below are assumptions until
they have been tried on Windows. Sizes, colours and decisions about the look are in
[DESIGN.md](DESIGN.md).

## Can be carried over

- Look: rings, segments, symbols, colours and the four themes (Shape meters),
  the fonts Play and Michroma
- Logic, as Lua script measures: units with two decimals, breaking long WiFi
  names, peak values, scaling of the rings
- Values: load per CPU thread, RAM and swap, drives, network rates and totals,
  WiFi name, IP addresses, battery, uptime, top processes

## Different on Windows

- CPU temperature: from the thermal zone of Windows, if there is one
- Load average: does not exist; processor queue length instead, or no ring
- P and E cores, NAT levels, DS-Lite / CGNAT, pending updates: own scripts
- Peak values along the ring: every character placed and rotated on its own

## Needed before the first step

- A Windows test machine with a snapshot to go back to
- Rainmeter, current release
- Remote access for development (OpenSSH server) and a signed-in desktop
  session, so that the skin can be seen and photographed

To find out first:

- Is WebParser, WiFiStatus, UsageMonitor, SysInfo and PowerPlugin enough for
  the values, or are scripts needed (RunCommand with PowerShell)?
- Do the Shape meters draw rings in the quality of cairo, at any scale?
- How fast can a skin redraw? Needed for the fade-in and the clock
- Can Rainmeter load the fonts from the skin's `@Resources/Fonts`, also Michroma?
- How do Lua script measures read text files with UTF-8 (WiFi names)?

Found out with Rainmeter 5.0.1 on Windows 11:

- Shape meters draw the rings as smoothly as cairo. Rainmeter scales the whole
  skin with the display scaling of Windows, on top of `Scale`
- Both fonts load from `@Resources/Fonts`. While the skin is loaded, the font
  files are locked and cannot be replaced
- Turned characters: `TransformationMatrix`
- `Update=16` gave about 39 updates per second in the test machine, enough for
  the fade-in
- Scripts: UTF-8 works if the script file itself is UTF-16. `SKIN` exists from
  `Initialize` on. `io.open` and `loadfile` fail if the path of the skin has
  characters outside ASCII, such as in a user name; the script file itself is
  loaded. So the sources in `src/` are put together by `tools/build.py` into
  one file, with the widths of the characters, as scripts cannot measure texts
- Nearly all values come from measures of Rainmeter. Only the totals since the
  start, IPv6, the public address and the updates need PowerShell (`info.ps1`)
- Load: running and waiting threads (total load and processor queue), averaged
  over a minute like on Linux
- A blurred shadow behind the texts took about 14 % of a processor core (one
  layer 7 %), a plain dark edge 3 to 4 %, the widget without them 2 %. A
  translucent box is more readable than all of them and costs nothing
- Theme auto: `info.ps1` finds the main hue of the desktop picture behind the
  widget and makes it light enough for the dark box. In the transparent look the
  empty part of the rings is a dark shade of it, darker on a light picture.
  Asked for only when the registry names another picture. Tried with Spotlight
  pictures, not yet with a slide show
- `#WORKAREAY#` is not known in formulas for the window position, hence a
  percentage that leaves room for the taskbar
- The widget lets clicks through to the desktop (`ClickThrough`, active as soon
  as the mouse moves over it). That holds for a whole skin, so the bar that
  shows and hides it is a skin of its own, `Bar/Bar.ini`, started by the main one
- Start: hidden until the values are valid (at most 8 updates), then `!ShowFade` within a second. The
  last colour of the picture is kept, or it would change just after that
- Drives: the kind of a drive (`Type=1`) can be asked for without touching it.
  Sizes of network drives are asked in the background only, as an unreachable
  server would stop the whole skin. Windows gives the size of C: for WebDAV, so
  none is shown; tried with a WebDAV drive at A:. Not yet tried: USB sticks
- Ending Rainmeter through a scheduled task makes it crash, and it then offers a
  safe start. Tasks end by default when a laptop goes on battery: do not start it
  that way in tests
- UsageMonitor names only processes that are active in that second
- NAT levels, DS-Lite and CGNAT: six pings with a time to live of 1 to 6
- Core kinds: `GetSystemCpuSetInformation`. Windows may number P and E cores
  alternately, so the threads are sorted by kind. Right on an i7-1270P (8P+8E)
- Package: `tools/package.py` makes the `.rmskin` without Windows. The installer
  keeps the settings of the user (`VariableFiles`). Started by hand it needs the
  path in quotation marks, else it calls the package invalid
- Temperature: the counter `Thermal Zone Information` works without a helper and
  without administrator rights. On a ThinkPad it rose from 55 to 71 °C with
  12 s of load, about 10 s late. The virtual machine has no such zone
- WiFi name: from the network profile. The SSID (WiFiStatus) makes Windows ask
  for access to the location
- EFI and recovery partition can be read without administrator rights
- Window positions are multiplied by the display scaling too

## Steps

1. Skeleton: canvas of 512 x 598 with a scale factor, fonts, one theme
2. All rings and titles with fixed test values, compared with the screenshots
   of conky-grapes
3. Real values: CPU, memory, drives, network, battery, clock, uptime
4. Top processes and disk IO
5. Special cases: P/E cores, NAT, temperature, updates, long WiFi names
6. Themes, settings, package (.rmskin)

Test values as in conky-grapes (`test` in `settings.lua`) from the start, so
that hardware the test machine lacks can be shown too.
