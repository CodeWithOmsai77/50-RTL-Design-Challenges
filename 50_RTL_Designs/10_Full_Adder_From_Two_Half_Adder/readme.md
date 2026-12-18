# Full Adder Using Two Half Adders

A Verilog implementation of a **1-bit Full Adder** built structurally using **two Half Adder** instances and an **OR** gate. It computes the arithmetic sum and carry-out of three single-bit binary inputs (`a`, `b`, and `cin`).

## Overview

A **Full Adder** adds three 1-bit binary numbers: two operand bits (`a`, `b`) and a carry-in bit (`cin`). By instantiating two Half Adders:
1. The first Half Adder adds `a` and `b`, producing an intermediate sum (`s1`) and carry (`c1`).
2. The second Half Adder adds `s1` and `cin`, producing the final **`sum`** and an intermediate carry (`c2`).
3. An OR gate combines `c1` and `c2` to produce the final **`cout`**.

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
gtkwave full_adder.vcd
