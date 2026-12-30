# Linux setup

Tested on CachyOS (Arch Linux) with KDE Plasma and NetworkManager. No driver installation is needed, `qmi_wwan` and `option` are part of the kernel.

## 1. Install and start ModemManager

```sh
sudo pacman -S --needed modemmanager networkmanager usbutils mobile-broadband-provider-info
sudo systemctl enable --now ModemManager
sudo systemctl restart NetworkManager
```

For KDE also install `modemmanager-qt`.

## 2. Check the modem

Plug in the card and wait about 30 seconds.

```sh
mmcli -L
mmcli -m any
```

`mmcli -L` shows the modem number at the end of the path, for example `Modem/1`. The number changes every time you replug the card. The commands below use `1`.

| `state` | Meaning |
|---|---|
| `failed`, `sim-missing` | The SIM has no contact. Usually it is the wrong way round |
| `locked` | The SIM needs its PIN |
| `searching` | No network found, check the antennas |
| `registered` | Network found, not connected yet |
| `connected` | Online |

## 3. Create the connection

**KDE:** System Settings → Wi-Fi & Networking → `+` → Mobile Broadband → "Any GSM device". Then pick your country, carrier and plan.

**Terminal:**

```sh
nmcli connection add type gsm ifname '*' con-name LTE apn YOUR_APN
nmcli connection modify LTE gsm.pin YOUR_PIN   # only if the SIM has a PIN
nmcli connection up LTE
```

`nmtui` cannot create mobile broadband connections.

## 4. Get more speed

The network often puts the modem on a slow band. On the prototype, locking it to band 3 raised the speed from about 20 to about 50 Mbit/s.

```sh
mmcli -m 1 --set-current-bands=eutran-3
```

Which band is best depends on your carrier and location. Compare the signal on each one:

```sh
mmcli -m 1 --signal-setup=5
mmcli -m 1 --signal-get
```

The most important value is `s/n`: above 13 dB is good, below 0 is bad.

Back to automatic, for example when travelling:

```sh
mmcli -m 1 --set-current-bands=any
```

The lock is lost when you unplug the card. To see the band in use, install `libqmi` and run:

```sh
sudo qmicli -p -d /dev/cdc-wdm0 --nas-get-rf-band-info
```

## Troubleshooting

**`sim-missing`**
Check the direction first: contacts towards the board, cut corner last. Then unplug and replug the card. If you use an adapter, make sure the nano SIM sits flat.

**The modem disconnects as soon as it goes online**
Run `sudo dmesg -w` and watch for `USB disconnect`. The likely cause is the supply voltage dropping while the modem transmits, but this was not confirmed. Resolder 5V and GND first. A 470 to 1000 µF capacitor between 5V and GND close to the dongle may help, this has not been tried.

**`lsusb` does not show the modem (`2c7c:0125`)**
Check D+ and D- first, then 5V.

**Slow connection**
Try the other bands as described above. Then compare `s/n` with the lid open and closed, to see how much the case costs.
