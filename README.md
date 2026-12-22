# rainmeter-grapes

The grape-shaped system monitor [conky-grapes](https://github.com/SlrG/conky-grapes) as a skin for [Rainmeter](https://www.rainmeter.net/) on Windows.

**Status: in development. The skin in `Grapes/` shows real values. It has been tried in a virtual machine only, without battery, WiFi and temperature.** See [docs/PLAN.md](docs/PLAN.md) for the steps and [docs/DESIGN.md](docs/DESIGN.md) for the design.

A click on the bar at the right edge of the screen (only an arrow in the transparent look) hides and shows the widget. A right click on it offers two looks: a translucent panel, or transparent with a shadow behind the texts, and moves the widget to the next monitor. Everything else is in `Grapes/@Resources/Settings.inc`.

The scripts are made from `src/` by `python3 tools/build.py`; run it after a change there.
`python3 tools/package.py` does that too and makes the installer `dist/Grapes_<version>.rmskin`.

The design is based on conky-grapes by popindavibe. License: [GPLv3](LICENSE).

The fonts in `Grapes/@Resources/Fonts/` are not made for this project: Play (Jonas Hecksher, Playtypes, e-types AS) and Michroma (Vernon Adams) are under the SIL Open Font License 1.1, see the `OFL-*.txt` files next to them.
