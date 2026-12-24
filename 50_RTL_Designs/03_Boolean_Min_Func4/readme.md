# 4-Variable Boolean Function Minimization

**[View Interactive Waveform — Project 03](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=03)**

A Verilog RTL implementation of a minimized **4-Variable Combinational Boolean Function** derived using Karnaugh Map (K-Map) simplification with don't-care conditions.

## Overview

In digital logic design, **Karnaugh Map (K-Map) minimization** reduces complex sum-of-products (SOP) expressions into minimal gate-level logic by grouping minterms alongside don't-care (`X`) conditions.

### Boolean Specification & Simplification
* **Input Vector (`in[3:0]`):** Mapped as `{A, B, C, D}`, where `A = in[3]`, `B = in[2]`, `C = in[1]`, and `D = in[0]`.
* **Minterms ($\sum m$):** `0, 2, 5, 7, 8, 10, 13, 15`
* **Don't-Care Terms ($\sum d$):** `1, 3, 9`
* **Minimized Logic Equation:**
  $$f(A, B, C, D) = (B \cdot D) + (\overline{B} \cdot \overline{D}) = \overline{B \oplus D}$$
  *(Simplifies to a 2-input **XNOR** operation between inputs `B` and `D`, eliminating dependencies on `A` and `C`. The implemented expression produces `0` for all three don't-care inputs, although the testbench does not constrain their outputs.)*

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `Boolean_Min_Func.v` | Combinational RTL module implementing the minimized 4-variable Boolean function. |
| `tb_Boolean_Min_Func.v` | Self-checking testbench sweeping all 16 input combinations (`0` to `15`), skipping don't-care minterms (`1, 3, 9`), and verifying the remaining 13 cases. |

---
### 1. GTKWave Waveform
![GTKWave Simulation Waveform](./images/Screenshot%202026-12-14%20115956.png)

### 2. Console Monitor Output
![Simulation Console Output](./images/Screenshot%202026-12-14%20120106.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -g2001 -Wall -o sim.out Boolean_Min_Func.v tb_Boolean_Min_Func.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave Boolean.vcd
