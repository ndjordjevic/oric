# Dev environment

## Hardware

| Item | Needed from | Notes |
|---|---|---|
| Sipeed Tang Nano 20K | ch. 1 | Gowin GW2AR-18: 20,736 LUT4, 828 Kbit block RAM, 64 Mbit SDRAM, HDMI, 27 MHz clock |
| USB-C cable that carries data | ch. 1 | A charge-only cable does not work |
| HDMI monitor + cable | ch. 5 | |
| USB keyboard + KAmod USB HID Extender (CH9350) | ch. 21 | Plus header pins, 3 Dupont wires, soldering iron, multimeter |

A Tang Nano 9K also works (24 KB RAM instead of 32 KB). See `upstream/other-boards/`.

## Software

| Tool | Needed from | Status on this machine |
|---|---|---|
| OSS CAD Suite (Yosys, nextpnr, `gowin_pack`, openFPGALoader, Icarus Verilog) | ch. 1 | Installed in `~/oss-cad-suite` (build 2026-11-30) |
| `make` | ch. 1 | Present |
| Python 3 | ch. 6 | Present |
| cc65 (`ca65`, `ld65`, `da65`) | ch. 7 | Built from source in `~/cc65/bin` (add to `PATH`) |

Use a suite build from October 2026 or later. The author saw a wrong picture in ch. 6 with an April 2026 build.

### Install the OSS CAD Suite (Linux x64)

1. Download `oss-cad-suite-linux-x64-<date>.tgz` from the releases page.
2. Unpack it in your home folder: `tar -xzf oss-cad-suite-linux-x64-*.tgz -C ~`
3. In each terminal: `source ~/oss-cad-suite/environment`. This is a bash script and your login
   shell is fish, so start `bash` first.
4. USB access to the board without root may need a udev rule for the BL616 debugger.

The author works on a Mac and has not tested every chapter on Linux.

## Room on the chip (chapter 23, measured 2026-11-30)

The finished computer uses little logic but most of the block RAM:

| Resource | Used | Free |
|---|---|---|
| LUT4 (logic) | 2,020 / 20,736 (9%) | ~18,700 |
| DFF (flip-flops) | 379 / 15,552 (2%) | ~15,100 |
| BSRAM (2 KB blocks) | 35 / 46 (76%) | 11 blocks (~22 KB) |
| PLL | 1 / 2 | 1 |

Timing passes: 49 MHz max, 25.2 MHz needed. The 8 MB SDRAM is not used yet.

## Commands (in a chapter folder)

```
make test          # run the test benches in the simulator
make <name>        # build a circuit (the top of each Makefile lists the names)
make flash-<name>  # send it to the board (gone after power off)
make keep-<name>   # write it to the board's flash (stays)
```

All build output goes into `build/` inside the chapter folder.
