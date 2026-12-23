# Project 14 — 4-Bit Combinational ALU

## Overview

This project implements a **4-bit combinational Arithmetic Logic Unit (ALU)** supporting eight operations and three status outputs. There is no clock or reset. The RTL module is named `alu`.

> **Custom opcode mapping:** This implementation uses `101 = NOT A` and `110 = PASS A`, which are reversed relative to the original Project 14 workbook. The testbench uses this implementation's operation table.

## Input and Output Signals

| Signal | Direction | Width | Description |
|---|---|---|---|
| `A` | Input | 4 bits | Operand A (unsigned) |
| `B` | Input | 4 bits | Operand B (unsigned) |
| `op` | Input | 3 bits | Operation selector |
| `result` | Output | 4 bits | ALU result |
| `Cout` | Output | 1 bit | ADD carry-out, SUB no-borrow, zero otherwise |
| `zero` | Output | 1 bit | High when `result == 0` |
| `neg` | Output | 1 bit | `result[3]`; highest result bit |

## Operation Table

| `op` | Operation | `result` | `Cout` |
|---|---|---|---|
| `000` | ADD | `A + B` (low 4 bits) | Carry out |
| `001` | SUB | `A - B` (low 4 bits) | 1 if `A >= B` (no borrow) |
| `010` | AND | `A & B` | 0 |
| `011` | OR | `A \| B` | 0 |
| `100` | XOR | `A ^ B` | 0 |
| `101` | NOT A | `~A` | 0 |
| `110` | PASS A | `A` | 0 |
| `111` | PASS B | `B` | 0 |

All operations also update `zero` and `neg`. `neg` reflects the MSB of the **4-bit result**, not necessarily signed mathematical negativity.

## Verification

The self-checking testbench `tb_alu.v` exhaustively tests every combination of operands and opcode:

```text
16 A values × 16 B values × 8 operations = 2048 test cases
```

It compares **all four DUT outputs** (`result`, `Cout`, `zero`, `neg`) with expected values. For SUB, the reference model uses `A - B` and `A >= B`, rather than repeating the DUT's two's-complement addition expression.

**Reported simulation result:**

```text
Total Cases : 2048
Passed      : 2048
Failed      : 0
ALL TEST CASES PASSED
```

## Run

```bash
iverilog -g2012 -Wall -o sim.out alu.v tb_alu.v
vvp sim.out
```

## Interactive Waveform in Your Browser

The project includes a **browser-based waveform viewer** which loads the committed `alu.vcd` file and displays the full 2048-test simulation. You can zoom, pan, select signals and examine the four output flags against their expected values without installing GTKWave.

**[Open the interactive ALU waveform viewer](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/)**

> GitHub Pages must be enabled once for the link above to work. In this repository, go to **Settings → Pages → Build and deployment → Deploy from a branch**, choose **main**, folder **/docs**, and save. The viewer source is in [`docs/waveform-viewer/index.html`](../../docs/waveform-viewer/index.html). The site loads the VCD from the same repository; no external server is required. If Pages is not yet enabled, the link may return 404.

## Open the Complete GTKWave Simulation

Both the waveform data and the saved GTKWave session are included in this folder. Download the files together or clone the repository, then run:

```bash
gtkwave alu.vcd alu.gtkw
```

- [`alu.vcd`](alu.vcd) — recorded waveforms for all 2048 tests
- [`alu.gtkw`](alu.gtkw) — saved GTKWave signal display configuration

The interactive viewer runs locally with GTKWave; GitHub cannot render it directly within the README.

## Project Files

| File | Description |
|---|---|
| [`alu.v`](alu.v) | ALU RTL source |
| [`tb_alu.v`](tb_alu.v) | Exhaustive self-checking testbench |
| [`alu.vcd`](alu.vcd) | Full waveform data |
| [`alu.gtkw`](alu.gtkw) | GTKWave session configuration |

`sim.out` is a generated simulator executable and is intentionally excluded.
