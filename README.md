# rainmeter-grapes

The grape-shaped system monitor [conky-grapes](https://github.com/SlrG/conky-grapes) as a skin for [Rainmeter](https://www.rainmeter.net/) on Windows.

**On Linux?** Use the original for conky: [conky-grapes](https://github.com/SlrG/conky-grapes).

| Look `transparent`, theme `blue` | Look `panel`, theme `silver` |
|---|---|
| <img src="docs/images/transparent.png" alt="transparent look" width="380"> | <img src="docs/images/panel.png" alt="panel look" width="380"> |

_The pictures show test values with documentation addresses._

**Status: early version.** It has been tried in a virtual machine and on one laptop (Intel Core i7-1270P, WiFi, battery) with Windows 11 and Rainmeter 5.0.1. Not tried so far: several monitors, USB sticks.

The temperature is that of the thermal zone Windows reports, without a further program. It follows the processor some seconds late. Computers without such a zone show "–".

## What it shows

- CPU: load of every thread (up to 6 one ring each, more as segments, P and E cores in groups), total load, clock rate, the three busiest processes
- Disk and memory: reads and writes with the three most active processes, RAM and swap, up to four drives. USB sticks and network drives take the place of other fixed drives while they are connected
- Network: rates and totals, local and public IPv4, IPv6, DS-Lite, CGNAT and the number of NAT levels
- Clock, battery or mains power, Windows version, uptime and pending updates

## Installation

1. Install [Rainmeter](https://www.rainmeter.net/) 5
2. Download `Grapes_<version>.rmskin` from the [releases](https://github.com/SlrG/rainmeter-grapes/releases) and open it with a double click

An update keeps your settings.

## Use

- A click on the bar at the right edge of the screen (only an arrow in the transparent look) hides and shows the widget. Clicks on the widget itself go through to the desktop
- A right click on the bar changes the look, moves the widget to the next monitor and lets Rainmeter start with Windows, or not
- Size, theme and everything else is in `Settings.inc` in `Documents\Rainmeter\Skins\Grapes\@Resources`. Refresh the skin after a change. The theme `auto` takes its colour from the desktop picture

## What it asks on the internet

- `checkip.dyndns.org` once per hour for the public address, and six pings towards `1.1.1.1` to find NAT. `PublicIp=0` turns both off
- Windows Update every 6 hours for the number of pending updates. `Updates=0` turns it off

## Development

The scripts are made from `src/` by `python3 tools/build.py`; run it after a change there. `python3 tools/package.py` does that too and makes the installer `dist/Grapes_<version>.rmskin`. See [docs/PLAN.md](docs/PLAN.md) for the steps and what was found out, and [docs/DESIGN.md](docs/DESIGN.md) for the design.

## License

[GPLv3](LICENSE). The design is based on [conky-grapes by popindavibe](https://github.com/popindavibe/conky-grapes).

The fonts in `Grapes/@Resources/Fonts/` are not made for this project: Play (Jonas Hecksher, Playtypes, e-types AS) and Michroma (Vernon Adams) are under the SIL Open Font License 1.1, see the `OFL-*.txt` files next to them.
