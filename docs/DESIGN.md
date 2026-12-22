# Design to carry over

Reference: conky-grapes, `master` at
[53c3727](https://github.com/SlrG/conky-grapes/tree/53c3727), file `grapes.lua`,
and the four `screenshot*.png` there. If this page and that code disagree, the
code is right.

## Canvas

512 x 598 units, everything multiplied by one scale factor. All x positions
below are moved right by a margin of 12 (`PAD_L`).

Angles are in degrees, clockwise, 0 is at the top. A ring is given by its
radius to the middle of the line, and its width. Rings run either from 0 to 240
or from 180 to 420 (= 60).

| Block | Centre x, y | Rings: radius / width | Angles |
|---|---|---|---|
| CPU | 165, 120 | temperature 96 / 3; total load 60 / 13; load average 48 / 8; threads between them, see below | 0-240 |
| IO TOP | 330, 110 | 55 / 12, 42 / 11, 30 / 10 | 180-420 |
| MEMORY | 318, 249 | RAM 62 / 15, swap 47 / 12 | 180-420 |
| FILESYSTEM | 182, 292 | 64.5 - (k - 0.5) * 12.5 / 11 for k = 1 to 4 | 0-240 |
| NETWORK | 288, 383 | down 51 / 15, up 36 / 10 | 180-420 |
| Clock | 198, 450 | seconds 37.2 / 14.4, minutes 22.8 / 10.8, hours 12 / 7.2 | 0-240 |
| BATTERY | 268, 508 | 20 / 11; two batteries 22.5 / 6 and 16.5 / 4 | 180-420 |

The system name is centred at y = 564, with the uptime and pending updates
below it.

CPU threads: up to 6 one ring each, 90 - (k - 0.5) * step, with step the
smaller of 11 and 66 / count. Above that an arc with one segment per thread,
P and E cores in groups.

## Colours

The filled part of a ring is the ring colour at 85 %, drawn over the
background of the whole ring: `ring_bg` at `ring_bg_alpha` times a factor per
ring (0.8 outside, less further in).

| Theme | Rings | Titles | Text | Ring background | Alpha | For |
|---|---|---|---|---|---|---|
| purple (default) | d70751 | d70751 | 323232 | 3b3b3b | 1 | light |
| blue | 165cc4 | 8fd3ff | efefef | 3b3b3b | 0.8 | dark blue |
| green | 92b662 | 000000 | efefef | 3b3b3b | 1 | green |
| dark | 92b662 | 92b662 | efefef | ffffff | 0.3 | almost black |

Warning ff7200, critical ff000d (at percent: disk 93 / 98, RAM 80 / 95, swap
50 / 80, battery 30 / 10; temperature 70 / 85 °C). IO TOP and the network have
no warning colours for their rates.

## Text

Titles in Michroma, 12.5; date 13, system name 14. Everything else in Play,
size 10, lines 11 apart.

- Two decimals everywhere, a space before the unit, next unit from 1000 on;
  decimal points and units stand in columns
- NETWORK, below the title: kind of connection (WiFi, Ethernet, VPN, Mobile,
  offline); network symbol and interface; WiFi symbol and name. A long name is
  broken with a small return arrow after the first part. The second part is
  never shorter than the first, centred below it, and moves left only if it
  would pass the right edge
- Addresses: "IPv4" and "IPv6" on the line of Up and Down, "Local" and "Public"
  stand out to the left. IPv6 takes two lines instead of being shortened. "–"
  if there is none
- Address used by another device: "Fixed IPv4 192.0.2.5 already in use" and
  "by 00:00:5E:00:53:01" below it, all in the warning colour. If the first line
  is too long, "use" moves to the second
- DS-Lite or CGNAT instead of a shared public address, a small raised number
  for two or more NAT levels
- IO TOP and network rings are scaled to the recent peak, with a white mark and
  its value along the ring, right of the mark
- Uptime always below the system name, " · N updates pending" after it
- Date and time in the format of the system language

## Start

Nothing is shown until all values are valid, then the whole widget fades in
within a second, the clock running. No building up from top to bottom.

## Lessons from conky-grapes

- Test with the real values of the machine too. Simulated addresses hid a
  fault that showed only with a real network
- Fade by elapsed time, not by counting pictures
- Slow queries (public address, NAT, updates) run in the background, and their
  last answer is shown until the next one; a change of network drops it
- Cut texts between whole characters (UTF-8), WiFi names can hold anything

## Pictures

The moon and Statue of Liberty backgrounds in conky-grapes have no known
licence: do not use them here. Screenshots show test values only, with
documentation addresses (192.0.2.x, 198.51.100.x, 203.0.113.x, 2001:db8::).
