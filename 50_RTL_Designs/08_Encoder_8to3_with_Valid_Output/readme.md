# 8-to-3 Priority Encoder with Valid Output

**[View Interactive Waveform — Project 08](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=08)**

A Verilog implementation of an **8-to-3 Priority Encoder** with a **valid output flag (`valid`)**. It encodes the highest-priority active input line into a 3-bit binary output and asserts a valid signal whenever at least one input is active.

## Overview

In a **Priority Encoder**, if multiple input lines are asserted HIGH (`1`) simultaneously, the encoder outputs the binary index of the input with the **highest priority** (MSB `d[7]` down to LSB `d[0]`).

Because an output of `3'b000` can mean either that `d[0]` is active or that no inputs are active at all, the **`valid`** flag resolves this ambiguity:
* **`valid = 1`:** At least one input bit is HIGH (the 3-bit output is valid).
* **`valid = 0`:** All input bits are LOW (`8'b0000_0000`).

### Priority Truth Table (MSB Highest Priority)

| Input `d[7:0]` | Output `Y[2:0]` | `valid` |
| :--- | :---: | :---: |
| `1xxxxxxx` | `3'b111` (7) | `1` |
| `01xxxxxx` | `3'b110` (6) | `1` |
| `001xxxxx` | `3'b101` (5) | `1` |
| `0001xxxx` | `3'b100` (4) | `1` |
| `00001xxx` | `3'b011` (3) | `1` |
| `000001xx` | `3'b010` (2) | `1` |
| `0000001x` | `3'b001` (1) | `1` |
| `00000001` | `3'b000` (0) | `1` |
| `00000000` | `3'b000` | `0` |

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `pri_enc.v` | RTL design module for the 8-to-3 priority encoder with valid output. |
| `tb_pri_enc.v` | Exhaustive self-checking testbench for all 256 binary input combinations, including multi-hot and all-zero cases. |

---

### 1. Console Monitor Output
![Simulation console output](./images/Screenshot%202026-12-17%20210056.png)

### 2. GTKWave Waveform
![GTKWave simulation waveform](./images/Screenshot%202026-12-17%20211025.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -g2012 -Wall -o sim.out pri_enc.v tb_pri_enc.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave encoder_8to3.vcd
```

## Verification Scope

The testbench enumerates all **256 possible 8-bit inputs**, independently calculates the index of the highest asserted bit, and checks the `valid` flag. Expected counts: **255 valid** inputs and **1 invalid** (all-zero) input. The testbench reports its error count and PASS/FAIL summary. This is exhaustive for **two-state binary input patterns**; X/Z behavior is not covered. Successful compilation or screenshots alone are not substitutes for running and reviewing the testbench.
