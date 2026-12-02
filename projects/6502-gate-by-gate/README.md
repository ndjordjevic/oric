# Our Own 6502, Gate by Gate — start here

A hands-on project: build a 6502 computer from nothing, in Verilog, on a small FPGA board.
We follow Yves Robert's *Gate by Gate* video series and book.

1. [`plan.md`](plan.md) — the phases and what is done. Coming back after a break? Read `notes/` first.
2. [`dev-env.md`](dev-env.md) — the board, the tools, and the commands.
3. Each chapter: watch the video (or read the book), write the code yourself in `my-work/`,
   then compare with `upstream/`.

## Why it is here (the Oric link)

- The Oric uses a 6502 CPU. The MiSTer Oric core uses a ready-made 6502 (`T65.vhd`).
  This series builds one from gates, so you see what is inside that black box.
- The finished machine is a small Oric-like computer: 6502, RAM, video, keyboard, Microsoft BASIC.
- Language: Verilog here. The Oric core is mostly VHDL. The ideas carry over.

## What is where

```
plan.md       ← the plan (phases, checkboxes)
dev-env.md    ← board, tools, commands
notes/        ← short notes per finished phase — read first when you come back
my-work/      ← your own code, one folder per chapter (same names as upstream)
upstream/     ← clone of yvesrob/6502-gate-by-gate (not in git, never edit)
```

## Sources

| What | Link |
|---|---|
| Video series (YouTube) | https://www.youtube.com/@yvesrob — Ep. 1: https://www.youtube.com/watch?v=czPMjs0Y0zc |
| Series page | https://yvesrobert.com/6502 |
| Code (MIT) | https://github.com/yvesrob/6502-gate-by-gate |
| Book, Vol. 1 (622 pages, PDF/EPUB) | https://payhip.com/b/9RyvQ — paperback: https://www.amazon.com/dp/B0HNTL1HGG |
| Book — your copy | `~/pCloudDrive/iCloud-Migration/Programming/Retro/FPGA/Our-Own-6502-Gate-by-Gate-Vol1-*.pdf`; TOC: [`oric-docs/books/fpga-hdl/our-own-6502-gate-by-gate-vol1-robert-2026.md`](../../oric-docs/books/fpga-hdl/our-own-6502-gate-by-gate-vol1-robert-2026.md) |
| Board: Sipeed Tang Nano 20K | https://wiki.sipeed.com/hardware/en/tang/tang-nano-20k/nano-20k.html |
| Tools: OSS CAD Suite | https://github.com/YosysHQ/oss-cad-suite-build/releases/latest |

## About `upstream/`

- Clone of `yvesrob/6502-gate-by-gate` at commit `3d38264` (2026-11-29).
- Each chapter folder holds the code as it is at the end of that chapter. Each folder stands alone.
- To update: `git -C upstream pull`. Never edit files in it — write your own code in `my-work/`.
