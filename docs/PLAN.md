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

- CPU temperature: usually needs a helper such as HWiNFO in the background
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
- Scripts: UTF-8 works if the script file itself is UTF-16. Only the loader
  `main.lua` is, the rest stays UTF-8. `SKIN` exists from `Initialize` on
- Scripts cannot measure texts, so `ttf.lua` reads the widths from the fonts
- Nearly all values come from measures of Rainmeter. Only the totals since the
  start, IPv6, the public address and the updates need PowerShell (`info.ps1`)
- Load: running and waiting threads (total load and processor queue), averaged
  over a minute like on Linux
- A blurred shadow behind the texts took 15 % of a processor core, everything
  else less than 2 %. A translucent box is as readable and costs nothing
- Window positions are multiplied by the display scaling too
- Open: `loadfile` and `io.open` fail if the path of the skin has characters
  outside ASCII (tried with "ä" and "日"), such as in a user name. To be solved
  before the package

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
