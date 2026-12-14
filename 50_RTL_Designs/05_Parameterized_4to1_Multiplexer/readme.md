# Parameterized 4-to-1 Multiplexer (`Parameterized 4:1 MUX`)

A Verilog implementation of a **Parameterized 4-to-1 Multiplexer (MUX)** that selects one of four `WIDTH`-bit data inputs and routes it to a single `WIDTH`-bit output based on a 2-bit select line (`sel[1:0]`).

## Overview

A **Parameterized 4-to-1 Multiplexer** generalizes a standard 4:1 MUX across arbitrary bit widths using a parameter (such as `WIDTH = 4` or `WIDTH = 8`), keeping the select logic (`sel[1:0]`) fixed at 2 bits. Because it is a combinational circuit, any change in the active data input or select lines immediately updates the output without waiting for a clock edge.

### Selection & Routing Logic

| Select (`sel[1:0]`) | Selected Input | Output (`y`) |
| :---: | :---: | :---: |
| `2'b00` | Channel `0` (`d0`) | `d0` |
| `2'b01` | Channel `1` (`d1`) | `d1` |
| `2'b10` | Channel `2` (`d2`) | `d2` |
| `2'b11` | Channel `3` (`d3`) | `d3` |

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `param_mux_4to1.v` | Parameterized RTL design module for the `WIDTH`-bit 4-to-1 multiplexer. |
| `tb_param_mux_4to1.v` | Testbench verifying select line combinations (`2'b00` to `2'b11`) and parameterized bus widths. |
| `images/` | Directory storing simulation waveform and console output screenshots. |

---

## Simulation Results

### 1. Console Monitor Output
![GTKWave Simulation Waveform](./images/Screenshot%202026-12-14%20194153.png)

### 2. GTKWave Waveform
![Simulation Console Output](./images/Screenshot%202026-12-14%20195307.png)

---

## How to Run Simulation (Icarus Verilog & GTKWave)

```bash
# Compile the design and testbench
iverilog -o sim.out param_mux_4to1.v tb_param_mux_4to1.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave param_mux_4to1.vcd
