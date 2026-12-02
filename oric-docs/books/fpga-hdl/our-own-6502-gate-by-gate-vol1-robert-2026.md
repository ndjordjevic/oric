# Our Own 6502, Gate by Gate. Volume 1: The Machine (First Edition)

**Author:** Yves Robert
**Year:** 2026 (first edition, chapters 1–23, November 25, 2026)
**Category:** FPGA / HDL — build a 6502 and a retro computer in Verilog
**Pages:** 622
**Source:** `~/pCloudDrive/iCloud-Migration/Programming/Retro/FPGA/Our-Own-6502-Gate-by-Gate-Vol1-chapters-1-23-2026-11-25.pdf` (also `.epub`, `.kepub.epub`)
**Companion:** videos at yvesrobert.com/6502; code at github.com/yvesrob/6502-gate-by-gate; project `projects/6502-gate-by-gate/`

Writes a 6502 CPU in Verilog on a Sipeed Tang Nano 20K, then a whole computer around it: HDMI
picture, USB keyboard, a monitor program, and Microsoft BASIC. Each chapter matches one folder of
the code repo. Announced next: Volume 2 (our own BASIC, SAVE/LOAD on SD card) and Volume 3
(sprites, sound, an extended 6502, a mouse, high definition).

## Table of Contents

### Part I — The board and the tools

**Chapter 1  An FPGA Is a Box of Gates** — 1
- What you need — 1
- A microcontroller runs your program, an FPGA becomes your circuit — 2
- One gate — 2
- The board — 3
- Installing the tools — 5
- The first circuit, line by line — 7
- Telling the chip which pin is which — 8
- Building it by hand — 9
- Trying it — 11
- A makefile, so that we never type that again — 12
- The blinking light: a heartbeat and a memory — 13
- Where we are — 18
- Go further — 18

**Chapter 2  Logic That Computes** — 21
- What you need — 21
- Six gates at once — 22
- Counting with two symbols — 24
- The half adder — 26
- Testing without the board — 27
- The full adder — 34
- Eight columns in a chain — 37
- On the board — 42
- The makefile of this chapter — 45
- Where we are — 45
- Go further — 46

**Chapter 3  Logic That Remembers** — 47
- What you need — 47
- One bit of memory — 48
- What the arrow means — 51
- A register — 53
- A counter — 54
- Too fast to watch — 56
- The counter on the board — 58
- A machine with two states — 60
- Where we are — 63
- Go further — 64

### Part II — A picture on the screen

**Chapter 4  How a Screen Is Drawn** — 67
- What you need — 67
- A picture is a stream — 68
- What the monitor needs to know — 68
- One tick, one pixel — 69
- Two counters — 70
- Counting instead of looking — 72
- A picture is a function — 74
- The picture, in a file — 78
- The picture our computer will show — 81
- The missing clock — 81
- Two clocks, two lights — 84
- Where we are — 87
- Go further — 87

**Chapter 5  Driving an HDMI Screen** — 89
- What you need — 89
- Four pairs of wires — 89
- A byte travels as ten bits — 91
- The encoder — 94
- A test bench that plays the monitor — 97
- Ten bits on one wire — 99
- Putting it together — 101
- The picture, found back from the codes — 102
- On the monitor — 103
- Where we are — 104
- Go further — 105

**Chapter 6  320 by 200** — 107
- What you need — 107
- A picture, in bytes — 108
- A memory, in Verilog — 108
- Sixteen colors — 111
- From a place to two addresses — 114
- Where the picture comes from — 119
- Testing the whole picture — 120
- On the monitor — 121
- What two colors cost — 122
- Where we are — 123
- Go further — 123

### Part III — The processor

**Chapter 7  What a Processor Really Does** — 127
- What you need — 127
- Fetch, decode, execute — 129
- The 6502 — 130
- Sixty-five thousand addresses — 133
- The first program — 135
- Assembling by hand — 136
- The assembler — 138
- The linker, and a file we write once — 140
- The makefile of this chapter — 142
- The same eleven bytes — 143
- The other way round — 144
- What these bytes will have to do — 145
- Where we are — 147
- Go further — 147

**Chapter 8  Memory, the Bus and the First Fetch** — 149
- What you need — 150
- The ROM — 150
- The RAM — 151
- What the chip makes of them — 154
- The bus — 156
- The first piece of the processor — 161
- Watching it fetch — 164
- The whole computer, in the chip — 170
- The makefile of this chapter — 172
- Where we are — 173
- Go further — 173

**Chapter 9  The ALU** — 175
- What you need — 176
- The part that computes — 176
- Thirteen names — 177
- One adder, five jobs — 179
- The result, and the carry — 183
- Four flags — 186
- Testing all of it — 190
- What the chip makes of it — 195
- The makefile of this chapter — 196
- Where we are — 196
- Go further — 197

**Chapter 10  First Instructions** — 199
- What you need — 199
- Three parts — 200
- What a 6502 does in each cycle — 201
- The processor, piece by piece — 204
- The LEDs get an address — 213
- Watching it run — 215
- What the chip makes of it — 223
- On the board — 224
- The makefile of this chapter — 228
- Where we are — 229
- Go further — 230

**Chapter 11  Addressing Modes** — 231
- What you need — 231
- Two registers, forty-seven opcodes — 232
- A second program, to watch every mode — 233
- The zero page — 234
- An index, in the zero page — 240
- An index on a full address — 242
- Counting with X and Y — 245
- The program of the board — 245
- Watching it run — 248
- On the board — 251
- An address kept in memory — 253
- Read, change, write back — 257
- The rest of the second program — 259
- More faults, and judges from outside — 261
- What the chip makes of it — 262
- The makefile of this chapter — 263
- Where we are — 263
- Go further — 264

**Chapter 12  Arithmetic, Compares and Decimal Mode** — 265
- What you need — 266
- Seventy-six opcodes more — 266
- Numbers wider than a byte — 267
- Comparing — 269
- Bit by bit — 270
- Shifts — 271
- The processor, piece by piece — 272
- Two digits in a byte — 277
- The ALU learns decimal — 278
- SED, CLD, and what a reset leaves — 281
- A stopwatch — 281
- Watching it run — 284
- On the board — 286
- A second program, to watch the flags — 288
- Faults put on purpose, and judges from outside — 290
- What the chip makes of it — 293
- The makefile of this chapter — 294
- Where we are — 294
- Go further — 294

**Chapter 13  Branches and Loops** — 297
- What you need — 297
- Sixteen opcodes more — 298
- A branch — 299
- Copy, test, clear — 301
- The processor, piece by piece — 302
- The sequencer decides — 304
- A loop that computes — 308
- Watching it run — 310
- On the board — 313
- A second program, for every branch — 315
- Faults put on purpose, and judges from outside — 319
- What the chip makes of it — 321
- The makefile of this chapter — 322
- Where we are — 322
- Go further — 322

**Chapter 14  The Stack and Subroutines** — 325
- What you need — 326
- Six opcodes more — 326
- A stack — 327
- Subroutines — 329
- The processor, piece by piece — 330
- The sequencer, and S — 333
- A program made of subroutines — 337
- Watching it run — 339
- On the board — 343
- A second program, for the edges of the stack — 345
- Faults put on purpose, and judges from outside — 348
- What the chip makes of it — 350
- The makefile of this chapter — 351
- Where we are — 351
- Go further — 351

**Chapter 15  Reset and Interrupts** — 353
- What you need — 354
- Six opcodes more — 354
- Starting the way a 6502 does — 355
- P, the flags as one byte — 357
- The processor, piece by piece — 358
- Interrupting — 360
- The sequencer — 364
- A light that walks — 366
- Watching it run — 368
- On the board — 372
- A second program, for the interrupts — 374
- Faults put on purpose, and judges from outside — 376
- What the chip makes of it — 379
- The makefile of this chapter — 380
- Where we are — 380
- Go further — 380

**Chapter 16  Is It Really a 6502?** — 383
- What you need — 384
- Judges — 384
- The test of Klaus Dormann — 385
- A program that runs the test — 386
- Watching it run — 390
- Full speed — 392
- On the board — 393
- The decimal test of Bruce Clark — 395
- The moment of an interrupt, against perfect6502 — 396
- NMI and I — 399
- The interrupt test of Klaus Dormann — 400
- Another 6502: the core of Arlet Ottens — 401
- Faults put on purpose, and the judges — 402
- What the chip makes of it — 404
- Where we are — 405
- Go further — 405

### Part IV — The computer wakes up

**Chapter 17  The Processor Draws** — 409
- What you need — 410
- The picture moves into memory — 410
- One clock for the whole machine — 414
- The program that draws — 416
- Watching it run — 427
- On the board — 430
- Colors — 431
- Faults put on purpose, and the judges — 432
- What the chip makes of it — 435
- The makefile of this chapter — 435
- Where we are — 436
- Go further — 436

**Chapter 18  Letters Made of Pixels** — 437
- What you need — 438
- A font — 438
- One character — 440
- The console — 443
- Scrolling — 446
- The program of the board — 447
- Watching it run — 451
- On the board — 455
- The text mode of the Commodore 64 — 457
- Faults put on purpose, and the judges — 457
- What the chip and the ROM make of it — 461
- Where we are — 462
- Go further — 462

**Chapter 19  Talking to Your Computer** — 465
- What you need — 466
- The serial link — 466
- The transmitter — 468
- The receiver — 469
- Two ports — 471
- Two routines — 473
- The program that listens — 474
- A program for the RAM — 477
- The tool on the Mac — 480
- On the board — 482
- Watching it run — 482
- What I measured — 485
- The Apple-1, and the 6551 — 486
- Faults put on purpose, and the judges — 487
- What the chip and the ROM make of it — 490
- Where we are — 490
- Go further — 491

**Chapter 20  Our Own Monitor** — 493
- What you need — 494
- A monitor — 494
- The line — 496
- One command a line — 499
- Showing bytes — 502
- Running a program — 505
- A program to type by hand — 506
- The tools on the Mac — 507
- On the board — 510
- Watching it run — 510
- What I measured — 513
- The Apple-1 — 514
- Faults put on purpose, and the judges — 515
- What the chip and the ROM make of it — 517
- Where we are — 518
- Go further — 519

**Chapter 21  A Real USB Keyboard** — 521
- What you need — 522
- The module — 522
- What a keyboard says — 524
- The circuit — 529
- The program — 533
- On the board — 536
- Watching it run — 537
- What I measured — 541
- The Apple II and the Commodore 64 — 542
- Faults put on purpose, and the judges — 542
- What the chip and the ROM make of it — 545
- The makefile — 546
- Where we are — 546
- Go further — 547

**Chapter 22  From Key Codes to Characters** — 549
- What you need — 550
- Codes and characters — 550
- Keys that go down — 552
- Time — 556
- The keyboard and the Mac — 558
- Rubbing out — 560
- A cursor — 562
- The monitor — 564
- On the board — 565
- Watching it run — 566
- What I measured — 570
- The Apple II and the Commodore 64 — 571
- Faults put on purpose, and the judges — 572
- What the chip and the ROM make of it — 576
- The makefile — 577
- Where we are — 577
- Go further — 577

**Chapter 23  Running the BASIC Bill Gates Wrote** — 579
- What you need — 580
- Where this BASIC comes from — 581
- Which BASIC — 583
- What we write: basic.s — 584
- Linked apart — 590
- Starting the BASIC — 592
- The terminal on the Mac — 593
- On the board — 594
- Watching it run — 594
- What I measured — 600
- Machines of the time — 601
- Faults put on purpose, and the judges — 601
- What the chip and the ROM make of it — 604
- The makefile — 605
- Where we are — 605
- Go further — 606

