# 8-to-3 Priority Encoder with Valid Output

A Verilog implementation of an **8-to-3 Priority Encoder** with a **valid output flag (`valid`)**. It encodes the highest-priority active input line into a 3-bit binary output and asserts a valid signal whenever at least one input is active.

## Overview

In a **Priority Encoder**, if multiple input lines are asserted HIGH (`1`) simultaneously, the encoder outputs the binary index of the input with the **highest priority** (typically MSB `in[7]` down to LSB `in[0]`).

Because an output of `3'b000` can mean either that `in[0]` is active or that no inputs are active at all, the **`valid`** flag resolves this ambiguity:
* **`valid = 1`:** At least one input bit is HIGH (the 3-bit output is valid).
* **`valid = 0`:** All input bits are LOW (`8'b0000_0000`).

### Priority Truth Table (MSB Highest Priority)

| Input `in[7:0]` | Output `out[2:0]` | `valid` |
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
| `tb_pri_enc.v` | Testbench verifying single-bit, multi-bit priority, and all-zero input cases. |

---

### 1. Console Monitor Output
![GTKWave Simulation Waveform](./images/Screenshot%202026-12-17%20210056.png)

### 2. GTKWave Waveform
![Simulation Console Output](./images/Screenshot%202026-12-17%20211025.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -o sim.out pri_enc.v tb_pri_enc.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave pri_enc.vcd
