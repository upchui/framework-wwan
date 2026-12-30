# LTE expansion card for the Framework Laptop 13

A DIY 4G modem in the shape of a Framework expansion card. It combines an off-the-shelf Quectel EG25-G USB dongle, a small USB-C plug board and two flat antennas in a 3D printed snap-fit case. No custom PCB, four solder joints.

**[Open the interactive 3D view](https://upchui.github.io/framework-wwan/)**

![The card in a Framework Laptop 13 (render)](images/in_laptop.jpg)

## Limitations

Please read this before you buy parts.

**Speed and reception**

- **LTE Cat 4 only.** 150 Mbit/s down and 50 Mbit/s up is the theoretical maximum. There is no carrier aggregation and no 5G, so a modern phone will be faster in the same spot.
- **Real speed is much lower.** On the prototype: about 20 Mbit/s with automatic band selection and about 50 Mbit/s locked to band 3, on a 150 Mbit/s plan. The band 3 value was measured with the case not fully closed.
- **The antennas are a compromise.** They sit about 4 mm above the board, side by side. That costs reception.
- **The band lock is lost** every time you unplug the card.

**Size**

- **It is not flush.** The pod sticks out 52 mm from the laptop and is 13.0 mm tall, about 2.5 mm taller than the side of the laptop. Take the card out before you put the laptop in a bag.

**Hardware**

- **Micro SIM only.** A nano SIM works in an adapter.
- **Disconnects were seen** on the prototype right after connecting. It later ran stable, but the cause was never confirmed. See [troubleshooting](docs/linux-setup.md#troubleshooting).
- **The case fits one specific board** (silkscreen `4G LTE USB DONGLE_V1.2`, `20190328`). Measure yours before printing.

**Testing**

- One prototype, one Framework Laptop 13 Pro, one carrier in Austria, CachyOS (Arch Linux) with KDE. Windows, suspend/resume, battery drain and long-term heat are untested.
- This is a hobby project without any certification. Build and use it at your own risk. It is not affiliated with Framework, Quectel, EXVIST or Solder Party.

## What you need

| Part | Quantity |
|---|---|
| EXVIST 4G LTE dongle with Quectel EG25-G, 4-pin PH2.0 version | 1 |
| Solder Party USB-C plug breakout, USB 2.0 (SP006) | 1 |
| Quectel YFCA002HA antenna | 2 |
| Printed case (3 parts) | 1 |

Links, notes and tools are in **[PARTS.md](PARTS.md)**.

## Build it

1. **Print** `stl/print_all.stl`, or the three parts one by one. No supports needed.
2. **Solder** four wires between the dongle cable and the USB-C board. The wire colours are misleading: **yellow is 5V, red is D+**.
3. **Assemble** the boards, antennas and lids.
4. **Set up** the connection in Linux.

The full guide is in **[docs/build-guide.md](docs/build-guide.md)**, the software part in **[docs/linux-setup.md](docs/linux-setup.md)**.

![Wiring](images/wiring.svg)

![Exploded view (render)](images/exploded.jpg)

## Repository layout

| Path | Content |
|---|---|
| `case/framework_lte_card.scad` | Parametric case, OpenSCAD |
| `case/inner_parts.scad`, `case/render_assembly.scad` | Boards and cables, for preview only |
| `stl/` | Ready-to-print files |
| `docs/index.html` | Interactive 3D view, served by GitHub Pages |
| `docs/*.md` | Build guide and Linux setup |

To change the case, edit the parameters at the top of `case/framework_lte_card.scad` and run `make`. The 3D view is a prebuilt snapshot and does not update by itself.

## Credits and licence

Licensed under [CC BY 4.0](LICENSE).

- The case is based on [Parametric Expansion Card](https://github.com/FrameworkComputer/ExpansionCards), © 2021 Nirav Patel, Framework Computer LLC, CC BY 4.0. Changes: extended case for the modem, snap-on lids, SIM slot, antenna routing, recess for the USB-C board.
- The laptop in the 3D view is derived from Framework's official CAD files, CC BY 4.0.
- The 3D view uses [three.js](https://threejs.org) (MIT).
