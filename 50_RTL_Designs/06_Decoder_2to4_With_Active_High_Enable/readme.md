# 2-to-4 Decoder with Active-High Enable (`2:4 Decoder`)

A Verilog implementation of a **2-to-4 Binary Decoder with an Active-High Enable** that decodes a 2-bit input (`a[1:0]`) into one of four active-high output lines (`y[3:0]`) when enabled (`en = 1'b1`), and forces all outputs low (`4'b0000`) when disabled (`en = 1'b0`).

## Overview

A **2-to-4 Decoder** converts a 2-bit binary code into 4 mutually exclusive output lines (one-hot encoding when enabled). Adding an **active-high enable (`en`)** acts as a master gate for the decoder: when `en` is deasserted (`0`), all outputs remain `0` regardless of `a[1:0]`; when `en` is asserted (`1`), the single output line corresponding to the decimal value of `a[1:0]` goes high (`1`). Because this is a combinational circuit, output transitions follow input or enable changes immediately.

### Truth Table

| Enable (`en`) | Input (`a[1:0]`) | Output (`y[3:0]`) | Active Output |
| :---: | :---: | :---: | :---: |
| `1'b0` | `2'bxx` | `4'b0000` | None (Disabled) |
| `1'b1` | `2'b00` | `4'b0001` | `y[0]` |
| `1'b1` | `2'b01` | `4'b0010` | `y[1]` |
| `1'b1` | `2'b10` | `4'b0100` | `y[2]` |
| `1'b1` | `2'b11` | `4'b1000` | `y[3]` |

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `decoder_2to4_with_en.v` | RTL design module for the 2-to-4 decoder with active-high enable. |
| `tb_decoder_2to4_with_en.v` | Testbench verifying enable gating (`en = 0` and `en = 1`) across all input combinations (`2'b00` to `2'b11`). |
| `images/` | Directory storing simulation waveform and console output screenshots. |

---

## Simulation Results

### 1. Console Monitor Output 
![GTKWave Simulation Waveform](./images/Screenshot%202026-12-14%20202106.png)

### 2. GTKWave Waveform
![Simulation Console Output](./images/Screenshot%202026-12-14%20202303.png)

---

## How to Run Simulation (Icarus Verilog & GTKWave)

```bash
# Compile the design and testbench
iverilog -o sim.out decoder_2to4_with_en.v tb_decoder_2to4_with_en.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave decoder_2to4_with_en.vcd
