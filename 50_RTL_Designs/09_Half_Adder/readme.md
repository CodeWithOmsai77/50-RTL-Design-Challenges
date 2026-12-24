# Half Adder

**[View Interactive Waveform — Project 09](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=09)**

A Verilog implementation of a **1-bit Half Adder** that computes the arithmetic sum and carry-out of two single-bit binary inputs.

## Overview

A **Half Adder** is a fundamental combinational logic circuit used to add two single-bit binary numbers (`a` and `b`). It produces two outputs:
* **`sum`:** The least significant bit of the addition (`a ^ b`).
* **`cout`:** The carry-out bit generated when both inputs are HIGH (`a & b`).

### Truth Table

| Input `a` | Input `b` | Output `sum` | Output `cout` |
| :---: | :---: | :---: | :---: |
| `0` | `0` | `0` | `0` |
| `0` | `1` | `1` | `0` |
| `1` | `0` | `1` | `0` |
| `1` | `1` | `0` | `1` |

### Boolean Equations

* **`sum = a ^ b`** (XOR)
* **`cout = a & b`** (AND)

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `half_adder.v` | RTL design module for the 1-bit half adder. |
| `tb_half_adder.v` | Exhaustive self-checking testbench covering all 4 binary input combinations. |

---

### 1. Console Monitor Output
![Simulation console output](./images/Screenshot%202026-12-18%20112329.png)

### 2. GTKWave Waveform
![GTKWave simulation waveform](./images/Screenshot%202026-12-18%20112531.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -g2012 -Wall -o sim.out half_adder.v tb_half_adder.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave half_adder.vcd
```

## Verification Scope

The self-checking testbench applies all four two-state binary input combinations (`00`, `01`, `10`, `11`), computes expected XOR sum and AND carry independently from the DUT implementation, compares using `!==`, and prints a final PASS/FAIL summary. Simulation screenshots are provided, but the latest results have not been independently reproduced here. Four-input-vector exhaustiveness does not imply coverage of X/Z values.
