# Plan — our own 6502, gate by gate

## Goal

At the end you have a working 6502 computer on the Tang Nano 20K:
HDMI picture, USB keyboard, Microsoft BASIC. You wrote the processor yourself and you know how it works.

No dates, no time limits. Videos come out one episode at a time; the book and the code already
cover all 23 chapters.

## How we work

For each chapter:

1. Watch the episode (or read the book chapter).
2. Write the code yourself in `my-work/<chapter-folder>/`.
3. Run the tests in the simulator (`make test`), then load it on the board.
4. Compare with `upstream/<chapter-folder>/`. Chat about what is different and why.
5. Tick the box and move on.

At the end of each phase, write a one-page `notes/phase-N-<name>.md`:
what it covered, key ideas, your questions with answers, where to look, still open.

---

## Phase 0 — Set up

- [ ] Get a Tang Nano 20K and a USB-C data cable.
- [ ] Install the OSS CAD Suite (Linux x64, a build from October 2026 or later). See `dev-env.md`.
- [ ] Board connects: `openFPGALoader --detect` finds it.
- [ ] `make test` runs in `upstream/02-logic-that-computes`.

## Phase 1 — Gates and memory (ch. 1–3)

- [ ] 1. An FPGA is a box of gates — one AND gate, a blinking LED
- [ ] 2. Logic that computes — an 8-bit adder
- [ ] 3. Logic that remembers — a counter, a running light
- [ ] Notes: `notes/phase-1-gates.md`

## Phase 2 — A picture on a screen (ch. 4–6)

- [ ] 4. How a screen is drawn — test pattern in the simulator
- [ ] 5. Driving an HDMI screen — the same pattern on a monitor
- [ ] 6. 320 by 200 — 16 colors from block memory
- [ ] Notes: `notes/phase-2-video.md`

## Phase 3 — The processor (ch. 7–16)

- [ ] 7. What a processor really does — 11 bytes by hand and with `ca65`
- [ ] 8. Memory, the bus and the first fetch
- [ ] 9. The ALU — 13 operations, 4 flags
- [ ] 10. First instructions
- [ ] 11. Addressing modes
- [ ] 12. Arithmetic, compares and decimal mode
- [ ] 13. Branches and loops
- [ ] 14. The stack and subroutines
- [ ] 15. Reset and interrupts — all 151 opcodes
- [ ] 16. Is it really a 6502? — Klaus Dormann's functional test
- [ ] Notes: `notes/phase-3-cpu.md`

## Phase 4 — The computer (ch. 17–23)

- [ ] 17. The processor draws
- [ ] 18. Letters made of pixels
- [ ] 19. Talking to your computer — over USB-C serial
- [ ] 20. Our own monitor
- [ ] 21. A real USB keyboard — needs a CH9350 module (KAmod USB HID Extender)
- [ ] 22. From key codes to characters
- [ ] 23. Running the BASIC Bill Gates wrote — `D000R`
- [ ] Notes: `notes/phase-4-computer.md`

## Phase 5 — Back to the Oric (optional)

- [ ] Compare our CPU with `T65.vhd` in the MiSTer Oric core.
- [ ] Compare our video (ch. 4–6, 17–18) with the Oric ULA.

## Phase 6 — Oric-ify the computer (optional)

**Question:** "Can I turn my own 6502 computer into an Oric?"

Add the Oric parts one at a time, easiest first. After each step the computer still runs.

- [ ] 1. **Oric memory map** — RAM at `$0000`, I/O at `$0300`, ROM at `$C000`.
- [ ] 2. **VIA 6522** — timers, ports, IRQ (the Oric's 100 Hz interrupt).
- [ ] 3. **AY-3-8912 sound** — out through the board's audio amp (MAX98357A).
- [ ] 4. **Oric video** — 40×28 text with serial attributes, then 240×200 HIRES, read from main RAM.
- [ ] 5. **Oric keyboard** — USB key codes into a key matrix that the VIA scans.
- [ ] 6. **Boot the Oric Atmos ROM** — at this point it is an Oric clone.
- [ ] Notes: `notes/phase-6-oric-ify.md`

**Room on the chip:** see `dev-env.md`. Logic is 9% used. Block RAM is the tight part, but the Oric
needs no separate picture RAM: 48 KB RAM + 16 KB ROM = 32 of 46 blocks. The 8 MB SDRAM is the backup.

**Shortcut:** the Oric core's VIA and AY files are VHDL. The OSS CAD Suite has GHDL, so you can mix
them with your Verilog instead of writing them from zero.
