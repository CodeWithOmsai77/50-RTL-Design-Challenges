# 4-Bit Ripple Carry Adder

**[View Interactive Waveform — Project 11](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=11)**

A Verilog implementation of a **4-bit Ripple Carry Adder (RCA)** built structurally using **four 1-bit Full Adder** instances. It computes the 4-bit arithmetic sum and final carry-out of two 4-bit binary inputs (`a`, `b`) and a single-bit carry-in (`cin`).

## Overview

A **4-bit Ripple Carry Adder** adds two 4-bit binary numbers (`a[3:0]`, `b[3:0]`) and an initial carry-in bit (`cin`) by cascading four 1-bit Full Adders in series:
1. The first Full Adder (`F0`) adds the LSBs (`a[0]`, `b[0]`) and `cin`, producing `sum[0]` and intermediate carry `c1`.
2. The second Full Adder (`F1`) adds `a[1]`, `b[1]`, and `c1`, producing `sum[1]` and intermediate carry `c2`.
3. The third Full Adder (`F2`) adds `a[2]`, `b[2]`, and `c2`, producing `sum[2]` and intermediate carry `c3`.
4. The fourth Full Adder (`F3`) adds the MSBs (`a[3]`, `b[3]`) and `c3`, producing `sum[3]` and the final **`cout`**.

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
gtkwave RAC_using_FA.vcd
```

## Verification Scope and Known Limitations

The self-checking testbench iterates all 512 two-state binary combinations of `a[3:0]`, `b[3:0]`, and `cin`. It calculates a five-bit expected result with zero-extended unsigned addition, compares against `{cout, sum}` using `===`, and reports the total passes and failures. The user-reported simulation result is **512 passed, 0 failed**; it has not been independently rerun here.

The top-level module is named `RAC` in the uploaded RTL, whereas Project 11 of the workbook requires `rca4`. The file `tb_RAC_using_FA.v` contains testbench module `tb_FA_using_HA`, a working but misleading name. The full-adder leaf module in this project uses arithmetic addition; the **four-stage top-level connectivity** is structural. These naming distinctions are documented rather than silently altering source code.
