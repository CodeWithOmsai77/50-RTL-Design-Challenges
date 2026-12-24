# Project 06 — 2-to-4 Decoder with Active-High Enable

**[View Interactive Waveform — Project 06](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=06)**

## Overview

This project implements a combinational 2-to-4 decoder with an active-high enable input.

- When `En = 0`, all four outputs are low, regardless of `I`.
- When `En = 1`, exactly one output bit is high.
- The 2-bit input `I` selects which output bit is asserted.

## RTL Interface

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `I` | Input | 2 bits | Binary input to decode |
| `En` | Input | 1 bit | Active-high enable |
| `Y` | Output | 4 bits | One-hot decoded output |

## Truth Table

| En | I | Y |
|:---:|:---:|:---:|
| 0 | XX | 0000 |
| 1 | 00 | 0001 |
| 1 | 01 | 0010 |
| 1 | 10 | 0100 |
| 1 | 11 | 1000 |

## RTL Implementation

The output is generated using a conditional operator and a left shift:

```verilog
assign Y = En ? (4'b0001 << I) : 4'b0000;
```

The expression shifts a one-hot value by the amount specified by `I`. The enable forces the output to zero when the decoder is disabled.

## Testbench and Verification

The testbench checks all 8 defined input combinations:

- 4 input combinations with `En = 0`, expecting `Y = 4'b0000`.
- 4 input combinations with `En = 1`, expecting the corresponding one-hot output.

The expected output is calculated in the testbench, compared using case inequality/equality semantics (`===`), and failures are counted. A final PASS/FAIL summary is printed.

## Files

| File | Description |
|---|---|
| `decoder_2to4_with_en.v` | Synthesizable Verilog-2001 RTL |
| `tb_decoder_2to4_with_en.v` | Self-checking testbench |
| `images/` | Simulation console and GTKWave screenshots |

## Run Simulation

Run these commands from this project directory:

```bash
iverilog -g2001 -Wall -o sim.out decoder_2to4_with_en.v tb_decoder_2to4_with_en.v
vvp sim.out
gtkwave decoder_2to4_with_en.vcd
```

## Verification Status

The testbench is designed to check all 8 combinations of `En` and `I`. The project remains **In progress** until the corrected testbench is rerun and its result is reviewed.
