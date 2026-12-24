# Full Adder Using Two Half Adders

**[View Interactive Waveform — Project 10](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=10)**

A Verilog implementation of a **1-bit Full Adder** built structurally using **two Half Adder** instances and an **OR** gate. It computes the arithmetic sum and carry-out of three single-bit binary inputs (`a`, `b`, and `cin`).

## Overview

A **Full Adder** adds three 1-bit binary numbers: two operand bits (`a`, `b`) and a carry-in bit (`cin`). By instantiating two Half Adders:
1. The first Half Adder adds `a` and `b`, producing an intermediate sum (`sum1`) and carry (`carry1`).
2. The second Half Adder adds `sum1` and `cin`, producing the final **`sum`** and an intermediate carry (`carry2`).
3. An OR gate combines `carry1` and `carry2` to produce the final **`cout`**.

### Truth Table

| Input `a` | Input `b` | Input `cin` | Output `sum` | Output `cout` |
| :---: | :---: | :---: | :---: | :---: |
| `0` | `0` | `0` | `0` | `0` |
| `0` | `0` | `1` | `1` | `0` |
| `0` | `1` | `0` | `1` | `0` |
| `0` | `1` | `1` | `0` | `1` |
| `1` | `0` | `0` | `1` | `0` |
| `1` | `0` | `1` | `0` | `1` |
| `1` | `1` | `0` | `0` | `1` |
| `1` | `1` | `1` | `1` | `1` |

### Boolean Equations

* **`sum = a ^ b ^ cin`**
* **`cout = (a & b) | (cin & (a ^ b))`**

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `half_adder.v` | Sub-module for the 1-bit half adder. |
| `full_adder.v` | Top-level RTL module instantiating two half adders to build the full adder. |
| `tb_FA_using_HA.v` | Exhaustive self-checking testbench covering all 8 binary input combinations. |

---

### 1. Console Monitor Output
![Simulation console output](./images/Screenshot%202026-12-18%20115727.png)

### 2. GTKWave Waveform
![GTKWave simulation waveform](./images/Screenshot%202026-12-18%20115859.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -g2012 -Wall -o sim.out half_adder.v full_adder.v tb_FA_using_HA.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave FA_using_HA.vcd
```

## Verification Scope

The testbench exercises all eight two-state input combinations, derives independent reference outputs (`a ^ b ^ cin` for `sum`, `(a & b) | (b & cin) | (a & cin)` for `cout`), checks for mismatches with `!==`, and reports the final error count. The initial interconnection defect was detected by this testbench; the current committed design uses `sum1` and `cin` as inputs to the second half adder. Simulation screenshots are included, but the corrected run has not been independently reproduced here. X/Z input behavior is not part of the eight binary vectors.
