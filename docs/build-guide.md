# Build guide

## 1. Check your board

The case is made for a board with the silkscreen `4G LTE USB DONGLE_V1.2` and the date `20190328`. Measure these before you print:

| Dimension | Value in the case |
|---|---|
| Board length without the connector tab | 47.6 mm |
| Board width | 30.0 mm |
| White 4-pin connector, height above the board | 3.4 mm |
| Tallest other part (tantalums, `2R2` inductor) | about 2.2 mm |

If yours differs, change the values at the top of `case/framework_lte_card.scad` and run `make`.

## 2. Print the case

| Setting | Value |
|---|---|
| Material | PETG or ASA recommended. The prototype was printed in PLA+ |
| Nozzle / layer height | 0.4 mm / 0.2 mm |
| Walls | 4 |
| Supports | None. All STL files are already oriented |
| Brim | None, it changes the outer size of the card |
| Elephant foot compensation | About 0.2 mm |

## 3. Solder the USB-C board

![Wiring](../images/wiring.svg)

| Dongle | Wire colour on the prototype | USB-C board |
|---|---|---|
| 5V | yellow | VBUS |
| D- | white | D- |
| D+ | red | D+ |
| GND | black | GND |

> **Warning:** Do not trust the colours. On the prototype **red is D+, not 5V**, and your cable may differ. Swapping 5V with another wire can destroy the modem or the laptop port.

The 3D view uses its own wire colours (red = VBUS). Follow this table when soldering, not the 3D view.

**Test first**, with nothing connected to the laptop, multimeter on continuity:

- 5V wire to the gold `5V` test point on the dongle: must beep.
- GND wire to a `GND` test point: must beep.
- 5V wire to GND wire: must not beep continuously.

**Then solder:**

1. Cut the wires about 25 mm behind the plug, strip 2 mm and tin the ends.
2. Solder white to D-, red to D+ and black to GND.
3. Solder yellow last, across white and red, to VBUS.
4. Leave VCONN and CC open.
5. Trim the wires flush on the bottom. The floor below is only 0.6 mm thick.
6. Check that VBUS has no short to GND or CC.

Use plenty of solder on 5V and GND. The modem draws short current peaks while transmitting.

## 4. Assemble

1. Plug in both antenna cables. The sockets on the dongle are **MAIN**, **GPS** and **DIV**. Use MAIN and DIV, and leave GPS in the middle empty.
2. Place the dongle in the base with the modem module facing **down** and the SIM slot facing up. It rests flat on four posts.
3. Place the USB-C board and plug in the cable.
4. Bring the antenna cables up through the channel in the side wall.
5. Glue both antennas to the inside of the pod lid. Route the cables along the edge, not across the antennas, and fix them with tape.
6. Close the **card lid** first, then the **pod lid**. The step of the pod lid sits on top of the card lid.

To open it again, pull the lid off at the seam with a fingernail.

## 5. Insert the SIM

- The gold contacts face **the board**, away from the lid with the antennas.
- The **cut corner goes in last**. You can still see it from outside when you look into the slot.
- Push the card in all the way, then unplug and replug the expansion card. The modem does not always notice a SIM that was added later.

With a nano SIM in an adapter, put a strip of tape on the back so the SIM cannot slip out.

Before the first use in the laptop, test the card on a USB hub.

Next: [Linux setup](linux-setup.md)
