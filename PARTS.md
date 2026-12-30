# Parts list

## Electronics

| # | Part | Exact version | Link |
|---|---|---|---|
| 1 | LTE modem dongle | EXVIST with **Quectel EG25-G LCC**, connector **4PIN PH2.0** (not USB-A) | [exvist.com](https://www.exvist.com/products/4g-lte-usb-dongle-eg25g-lcc-sim-gps-usb-ph2/4736458000002067720) |
| 1 | USB-C plug board | Solder Party **SP006**, USB 2.0 version | [Pimoroni](https://shop.pimoroni.com/products/usb-type-c-plug-breakout-usb-2-0), [Lectronz](https://www.lectronz.com/products/usb-type-c-plug-breakout-usb-20-only), [Tindie](https://www.tindie.com/products/arturo182/usb-type-c-plug-breakout-usb-20-only/) |
| 2 | LTE antenna | Quectel **YFCA002HA**, 30 × 20 mm, 86.5 mm cable, IPEX MHF1 (U.FL) | [DigiKey](https://www.digikey.com/en/products/detail/quectel/YFCA002HA/21272692), [DigiKey Austria](https://www.digikey.at/en/products/detail/quectel/YFCA002HA/21272692), [product page](https://www.quectel.com/product/yfca002ha-4g-fpc-antenna/) |
| 1 | 4-wire PH2.0 cable | Plug that fits the socket on the dongle | Check whether it is included with your dongle |
| 1 | SIM card | Micro SIM, or nano SIM with a micro SIM adapter | Your carrier |

### Notes

- **Dongle:** The shop page has several variants. Check that both the EG25-G and the PH2.0 connector are selected. The case leaves room for the small white 4-pin serial connector next to the SIM slot, so versions with it fit too. It is not used.
- **USB-C board:** SP006 comes with the 5.1 kΩ resistor from CC to GND already fitted. No extra resistor is needed.
- **Antennas:** Two are needed. The modem uses both for reception.

## Case

| # | File | Material |
|---|---|---|
| 1 | `stl/base.stl` | PETG or ASA recommended, prototype printed in PLA+ |
| 1 | `stl/lid_pod.stl` | same |
| 1 | `stl/lid_card.stl` | same |

`stl/print_all.stl` holds all three on one plate, 118 × 103 mm.

## Tools

- 3D printer with a 0.4 mm nozzle
- Soldering iron with a fine tip, solder, flux
- Multimeter with a continuity test
- Side cutter and wire stripper
- Calipers, to check your board before printing
- Kapton or clear tape for the antenna cables
