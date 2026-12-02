# Books & references — TOC Index

One `.md` file per book, each with title, author, year, source path, and extracted table of contents. The PDFs themselves live in the pCloud library (not committed); these files are the searchable index.

Source library: `~/pCloudDrive/iCloud-Migration/Programming/Retro/` (`FPGA/`, `Oric/`, and — for `6502-hardware/` — `Apple II/`, `C64/`, `Hardware/`, `Electornics/`).

**Total: 45 books** — 6 FPGA/HDL + 30 Oric + 9 general 6502/hardware background.

---

## `fpga-hdl/` — FPGA / HDL learning (for reading the MiSTer Oric core) (6)

The core is mixed VHDL + Verilog/SystemVerilog. These cover both languages plus the digital-design fundamentals.

- [`circuit-design-with-vhdl-pedroni-2004.md`](fpga-hdl/circuit-design-with-vhdl-pedroni-2004.md) — Circuit Design with VHDL — Volnei A. Pedroni (MIT Press, 2004)
- [`fundamentals-of-digital-logic-with-vhdl-design-brown-vranesic-2009.md`](fpga-hdl/fundamentals-of-digital-logic-with-vhdl-design-brown-vranesic-2009.md) — Fundamentals of Digital Logic with VHDL Design, 3rd Ed. — Brown & Vranesic (McGraw-Hill, 2009)
- [`verilog-hdl-a-guide-to-digital-design-and-synthesis-palnitkar-1996.md`](fpga-hdl/verilog-hdl-a-guide-to-digital-design-and-synthesis-palnitkar-1996.md) — Verilog HDL: A Guide to Digital Design and Synthesis — Samir Palnitkar (SunSoft, 1996)
- [`fpga-prototyping-by-verilog-examples-chu-2008.md`](fpga-hdl/fpga-prototyping-by-verilog-examples-chu-2008.md) — FPGA Prototyping by Verilog Examples — Pong P. Chu (Wiley, 2008)
- [`digital-design-with-an-introduction-to-the-verilog-hdl-mano-2013.md`](fpga-hdl/digital-design-with-an-introduction-to-the-verilog-hdl-mano-2013.md) — Digital Design, 5th Ed. — Mano & Ciletti (Pearson, 2013)
- [`our-own-6502-gate-by-gate-vol1-robert-2026.md`](fpga-hdl/our-own-6502-gate-by-gate-vol1-robert-2026.md) — Our Own 6502, Gate by Gate. Vol. 1: The Machine — Yves Robert (2026) — *builds a 6502 and a whole computer in Verilog on a Tang Nano 20K; book of `projects/6502-gate-by-gate/`*

---

## `6502-hardware/` — 6502 CPU & related hardware background, not Oric-specific (9)

Found while surveying the pCloud library for material to support
`projects/mister-fpga-oric-core-understanding/plan.md`. None of these are about the Oric; they're
6502-family primary-source manuals and same-era 6502-machine hardware books that help ground Days
1–3 of the sprint (CPU, memory map, and — via the Apple II / video-generation titles — the kind of
discrete-logic circuit the Oric's ULA replaces with one custom chip).

- [`mcs6500-hardware-manual-mos-1976.md`](6502-hardware/mcs6500-hardware-manual-mos-1976.md) — MCS6500 Microcomputer Family Hardware Manual — MOS Technology, Inc. (1976) — *the chip manufacturer's own manual; primary source behind `6502-users-manual.md`*
- [`mcs6500-programming-manual-mos-1976.md`](6502-hardware/mcs6500-programming-manual-mos-1976.md) — MCS6500 Microcomputer Family Programming Manual — MOS Technology, Inc. (1976) — *Ch. 9 is the primary source on reset/NMI/IRQ vector mechanics*
- [`programming-the-6502-zaks-1983.md`](6502-hardware/programming-the-6502-zaks-1983.md) — Programming the 6502 — Rodnay Zaks (Sybex, 1983) — *widely regarded as the best general 6502 text; covers the 6522 VIA too*
- [`6502-applications-zaks-1979.md`](6502-hardware/6502-applications-zaks-1979.md) — 6502 Applications — Rodney Zaks (Sybex, 1979) — *hands-on 6522/VIA interfacing*
- [`understanding-the-apple-ii-sather-1983.md`](6502-hardware/understanding-the-apple-ii-sather-1983.md) — Understanding the Apple II — Jim Sather (Quality Software, 1983) — *circuit-level bible for a 6502-based home computer; closest single-machine analog to this project*
- [`the-apple-ii-circuit-description-gayler-1983.md`](6502-hardware/the-apple-ii-circuit-description-gayler-1983.md) — The Apple II Circuit Description — Winston Gayler (Sams, 1983) — *schematic-level clock/video-timing/address-decode reference*
- [`an-introduction-to-microcomputers-vol1-osborne-1976.md`](6502-hardware/an-introduction-to-microcomputers-vol1-osborne-1976.md) — An Introduction to Microcomputers, Vol. 1: Basic Concepts — Adam Osborne (1976) — *architecture-agnostic microprocessor fundamentals*
- [`cheap-video-cookbook-lancaster-1978.md`](6502-hardware/cheap-video-cookbook-lancaster-1978.md) — The Cheap Video Cookbook — Don Lancaster (Sams, 1978) — *TTL-logic video generation, the discrete-chip analog of a ULA*
- [`tv-typewriter-cookbook-lancaster.md`](6502-hardware/tv-typewriter-cookbook-lancaster.md) — TV Typewriter Cookbook — Don Lancaster (Synergetics, 3rd ed. 2010; orig. 1976) — *character-display precursor to Cheap Video, analogous to TEXT-mode generation*

---

## `oric/` — Oric reference (30)

### Hardware, ROM, machine code & CPU (most relevant to the core study) (9)

- [`6502-users-manual.md`](oric/6502-users-manual.md) — 6502 User's Manual — Joseph J. Carr (Reston, 1984) — *the CPU the T65 core implements*
- [`machine-code-for-the-atmos-and-oric-1.md`](oric/machine-code-for-the-atmos-and-oric-1.md) — Machine Code for the Atmos and Oric-1 — Bruce Smith (Shiva, 1984)
- [`oric-atmos-and-oric-1-graphics-and-machine-code-techniques.md`](oric/oric-atmos-and-oric-1-graphics-and-machine-code-techniques.md) — Graphics and Machine Code Techniques — Geoff Phillips (McGraw-Hill, 1984)
- [`oric-graphics-and-machine-code-techniques.md`](oric/oric-graphics-and-machine-code-techniques.md) — *(OCR re-typeset edition of the McGraw-Hill book above)*
- [`oric-advanced-user-guide.md`](oric/oric-advanced-user-guide.md) — Oric Advanced User Guide — Leycester Whewell (Adder, 1984) — *hardware + ROM reference*
- [`oric-advanced-user-guide-rom-disassembly.md`](oric/oric-advanced-user-guide-rom-disassembly.md) — Oric Advanced User Guide: ROM Disassembly — *commented $C000–$FFFF listing*
- [`oric-service-manual.md`](oric/oric-service-manual.md) — Service Manual for the Oric-1 and Oric Atmos — Oric Products Intl. (1984) — *schematics*
- [`getting-more-from-your-oric.md`](oric/getting-more-from-your-oric.md) — Getting More from your Oric — H. E. Hicks (Sigma, 1984) — *6502/6522/memory-map/OS chapters*
- [`advanced-programming-for-the-oric.md`](oric/advanced-programming-for-the-oric.md) — Advanced Programming for the Oric — Gerard Mason (McGraw-Hill, 1984)

### BASIC & general programming (11)

- [`an-introduction-to-programming-the-oric-1.md`](oric/an-introduction-to-programming-the-oric-1.md) — An Introduction to Programming the ORIC-1 — Penfold (Babani, 1983)
- [`computing-with-the-oric-1.md`](oric/computing-with-the-oric-1.md) — Computing with the Oric 1 — Ian Hickman (Newnes, 1984)
- [`easy-programming-for-the-oric-1.md`](oric/easy-programming-for-the-oric-1.md) — Easy Programming for the Oric-1 — Stewart & Jones (Shiva, 1983)
- [`getting-started-on-the-oric-1.md`](oric/getting-started-on-the-oric-1.md) — Getting Started on the ORIC-1 — D. G. J. Cole (Ellis Horwood, 1983)
- [`getting-started-on-your-oric.md`](oric/getting-started-on-your-oric.md) — Getting Started on Your Oric — Hartnell & Shaw (Futura, 1983)
- [`the-oric-programmer.md`](oric/the-oric-programmer.md) — The Oric Programmer — Gee & James (Granada, 1984)
- [`the-atmos-programmer.md`](oric/the-atmos-programmer.md) — The Atmos Programmer — Gee & James (Granada, 1984)
- [`understanding-oric.md`](oric/understanding-oric.md) — Understanding Oric — Ian McLean (Prentice-Hall, 1984)
- [`using-your-oric-atmos-made-easy.md`](oric/using-your-oric-atmos-made-easy.md) — Using Your Oric Atmos Made Easy — Garry Marshall (Arrow, 1984)
- [`oric-1-forth-programming-manual.md`](oric/oric-1-forth-programming-manual.md) — Oric-1 Forth Programming Manual — Tansoft (1983)
- [`exploring-adventures-on-the-oric.md`](oric/exploring-adventures-on-the-oric.md) — Exploring Adventures on the ORIC — Peter Gerrard (Duckworth, 1984)

### Manuals & handbooks (4)

- [`the-oric-handbook.md`](oric/the-oric-handbook.md) — The Oric Handbook — Lupton & Robinson (Century, 1983)
- [`the-oric-atmos-handbook.md`](oric/the-oric-atmos-handbook.md) — The Oric Atmos Handbook — Lupton & Robinson (Century, 1984)
- [`the-companion-to-the-oric-1.md`](oric/the-companion-to-the-oric-1.md) — The Companion to the Oric 1 — Ian Adamson (Pan, 1983)
- [`the-oric-atmos-manual.md`](oric/the-oric-atmos-manual.md) — The Oric Atmos Manual — Ian Adamson (Pan, 1984)

### Games & type-in listings (6)

- [`20-games-for-the-oric-1.md`](oric/20-games-for-the-oric-1.md) — 20 Games for the Oric-1 — Wynford James (Micro Press, 1983)
- [`the-atmos-book-of-games.md`](oric/the-atmos-book-of-games.md) — The Atmos Book of Games — Wynford James (Micro Press, 1984)
- [`sixty-programs-for-the-oric-1.md`](oric/sixty-programs-for-the-oric-1.md) — Sixty Programs for the Oric 1 — Erskine et al. (Pan, 1983)
- [`the-oric-1-program-book.md`](oric/the-oric-1-program-book.md) — The Oric-1 Program Book — Vince Apps (Phoenix, 1983)
- [`games-for-your-oric.md`](oric/games-for-your-oric.md) — Games for Your Oric — Peter Shaw (Virgin, 1983)
- [`more-games-for-your-oric.md`](oric/more-games-for-your-oric.md) — More Games for Your Oric — Peter Shaw (Virgin, 1984)

---

*Compiled 2026-06-21. TOC files extracted by parallel agents from the pCloud PDF library. The PDFs are not committed; only these TOC indexes are.*
