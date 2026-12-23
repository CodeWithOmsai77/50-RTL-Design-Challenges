# Project 14 — 4-Bit Combinational ALU

## Overview

A combinational 4-bit Arithmetic Logic Unit (ALU) performs eight arithmetic and bitwise operations selected by a 3-bit opcode. It also generates carry/no-borrow, zero, and most-significant-bit flags. The design has no clock or reset.

> **Opcode mapping:** This implementation uses a **custom opcode order**, with `101 = NOT A` and `110 = PASS A`. These two codes are reversed compared with the Project 14 workbook.

## Interface

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `A` | Input | 4 | First unsigned operand |
| `B` | Input | 4 | Second unsigned operand |
| `op` | Input | 3 | Operation selector |
| `result` | Output | 4 | Low four bits of the selected operation |
| `Cout` | Output | 1 | ADD carry-out; SUB no-borrow; zero otherwise |
| `zero` | Output | 1 | Asserted when `result == 4'b0000` |
| `neg` | Output | 1 | `result[3]` (MSB, not necessarily a signed arithmetic result) |

Module name: `alu`.

## Operation Table

| `op` | Operation | Result | `Cout` |
|---|---|---|---|
| `000` | ADD | `A + B` (low four bits) | Carry out of bit 3 |
| `001` | SUB | `A - B` (low four bits) | 1 if `A >= B` (unsigned, no borrow) |
| `010` | AND | `A & B` | 0 |
| `011` | OR | `A \| B` | 0 |
| `100` | XOR | `A ^ B` | 0 |
| `101` | NOT A | `~A` | 0 |
| `110` | PASS A | `A` | 0 |
| `111` | PASS B | `B` | 0 |

The `zero` and `neg` flags reflect the output of **every** operation.

## Verification

`tb_alu.v` applies all combinations of two 4-bit operands and all eight opcodes:

```text
16 A values × 16 B values × 8 opcodes = 2,048 tests
```

A self-checking reference model compares all four outputs: `result`, `Cout`, `zero`, and `neg`. For subtraction, the reference model uses `A - B` for the result and `A >= B` for the no-borrow flag, independently from the DUT's two's-complement adder implementation.

**Simulation result reported by the project author:**

```text
Total Cases : 2048
Passed      : 2048
Failed      : 0
ALL TEST CASES PASSED
```

## Run the Simulation

From this project directory:

```bash
iverilog -g2012 -Wall -o sim.out alu.v tb_alu.v
vvp sim.out
```

The testbench generates `alu.vcd`.

## Inspect the Complete GTKWave Session

This project also stores the full waveform data and the GTKWave view configuration:

- `alu.vcd` — simulation signal transitions
- `alu.gtkw` — saved signal selection, order, formats and view settings

To open the interactive waveform locally:

```bash
gtkwave alu.vcd alu.gtkw
```

GTKWave is required to view the interactive session. GitHub displays these files for download; the GitHub README itself cannot run GTKWave.

### Suggested waveform signals

`A[3:0]`, `B[3:0]`, `op[2:0]`, `result[3:0]`, `expected_result[3:0]`, `Cout`, `expected_cout`, `zero`, `expected_zero`, `neg`, `expected_neg`.

## Files

| File | Description |
|---|---|
| [`alu.v`](alu.v) | Combinational ALU RTL |
| [`tb_alu.v`](tb_alu.v) | Exhaustive self-checking testbench |
| [`alu.vcd`](alu.vcd) | Full simulation waveform |
| [`alu.gtkw`](alu.gtkw) | GTKWave session configuration |

**Note:** `sim.out` is a generated simulator executable and does not need to be committed.
