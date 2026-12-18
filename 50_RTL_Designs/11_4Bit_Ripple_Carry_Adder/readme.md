# 4-Bit Ripple Carry Adder

A Verilog implementation of a **4-bit Ripple Carry Adder (RCA)** built structurally using **four 1-bit Full Adder** instances. It computes the 4-bit arithmetic sum and final carry-out of two 4-bit binary inputs (`a`, `b`) and a single-bit carry-in (`cin`).

## Overview

A **4-bit Ripple Carry Adder** adds two 4-bit binary numbers (`a[3:0]`, `b[3:0]`) and an initial carry-in bit (`cin`) by cascading four 1-bit Full Adders in series:
1. The first Full Adder (`FA0`) adds the LSBs (`a[0]`, `b[0]`) and `cin`, producing `sum[0]` and intermediate carry `c1`.
2. The second Full Adder (`FA1`) adds `a[1]`, `b[1]`, and `c1`, producing `sum[1]` and intermediate carry `c2`.
3. The third Full Adder (`FA2`) adds `a[2]`, `b[2]`, and `c2`, producing `sum[2]` and intermediate carry `c3`.
4. The fourth Full Adder (`FA3`) adds the MSBs (`a[3]`, `b[3]`) and `c3`, producing `sum[3]` and the final **`cout`**.

### Single-Bit Full Adder Truth Table (Reference)

| Input `a[i]` | Input `b[i]` | Input `cin` | Output `sum[i]` | Output `cout` |
| :---: | :---: | :---: | :---: | :---: |
| `0` | `0` | `0` | `0` | `0` |
| `0` | `0` | `1` | `1` | `0` |
| `0` | `1` | `0` | `1` | `0` |
| `0` | `1` | `1` | `0` | `1` |
| `1` | `0` | `0` | `1` | `0` |
| `1` | `0` | `1` | `0` | `1` |
| `1` | `1` | `0` | `0` | `1` |
| `1` | `1` | `1` | `1` | `1` |

### Boolean Equations (Per Stage `i`)

* **`sum[i] = a[i] ^ b[i] ^ c[i]`**
* **`c[i+1] = (a[i] & b[i]) | (c[i] & (a[i] ^ b[i]))`**

*(where `c[0] = cin` and `c[4] = cout`)*

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `full_adder.v` | Sub-module for the 1-bit full adder. |
| `RAC.v` | Top-level RTL module instantiating four full adders to build the 4-bit Ripple Carry Adder. |
| `tb_RAC_using_FA.v` | Testbench to simulate and verify the 4-bit Ripple Carry Adder across input combinations. |

---

### 1. Console Monitor Output
![Simulation console output](./images/Screenshot%202026-12-18%20123705.png)

### 2. GTKWave Waveform
![GTKWave simulation waveform](./images/Screenshot%202026-12-18%20124355.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -g2012 -Wall -o sim.out full_adder.v RAC.v tb_RAC_using_FA.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave <dumpfile_name>.vcd
