# 1-to-4 Demultiplexer (`1:4 DEMUX`)

A Verilog implementation of a **1-to-4 Demultiplexer (DEMUX)** that routes a single serial data input (`d`) to one of four output lines (`y[3:0]`) based on a 2-bit select line (`sel[1:0]`).

## Overview

A **Demultiplexer** performs the reverse operation of a multiplexer—taking one input signal and distributing it to multiple outputs while keeping all unselected output lines at logic `0`. Because it is a purely combinational circuit, any change in the data input or select lines immediately updates the corresponding output.

### Truth Table & Routing Logic

| Select (`sel[1:0]`) | Active Output | Output Vector (`y[3:0]`) |
| :---: | :---: | :---: |
| `2'b00` | `y[0]` | `{3'b000, d}` |
| `2'b01` | `y[1]` | `{2'b00, d, 1'b0}` |
| `2'b10` | `y[2]` | `{1'b0, d, 2'b00}` |
| `2'b11` | `y[3]` | `{d, 3'b000}` |

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `demux_1to4.v` | RTL design module for the 1-to-4 Demultiplexer. |
| `tb_demux_1to4.v` | Testbench verifying all select line combinations (`00` to `11`) for both `d = 0` and `d = 1`. |

---

## Simulation Results 

### 1. Console Monitor Output
![GTKWave Simulation Waveform](./images/Screenshot%202026-12-14%20133633.png)

### 2. GTKWave Waveform
![Simulation Console Output](./images/Screenshot%202026-12-14%20133722.png)

---

## How to Run Simulation (Icarus Verilog & GTKWave)

```bash
# Compile the design and testbench
iverilog -o sim.out demux_1to4.v tb_demux_1to4.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave demux_1to4.vcd
