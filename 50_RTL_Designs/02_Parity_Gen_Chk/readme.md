# 8-Bit Even Parity Generator and Checker

A Verilog RTL implementation of a combinational **8-Bit Even Parity Generator** and **9-Bit Parity Checker** designed for single-bit error detection in digital data transmission.

## Overview

Parity checking is a lightweight error-detection mechanism that ensures the total number of `1`s in a transmitted frame remains even (**Even Parity**). Both modules use Verilog's reduction XOR operator (`^`) to compute parity in a single combinational logic stage.

### Module Specifications
* **`parity_gen` (Even Parity Generator):** Takes an 8-bit input vector (`data[7:0]`) and generates `parity_bit` (`^data`). If the number of `1`s in `data` is odd, `parity_bit` is set to `1` to make the overall 9-bit word even.
* **`parity_chk` (Even Parity Checker):** Takes the 9-bit received word (`rx[8:0] = {data, parity_bit}`) and computes `error` (`^rx`).
  * `error = 0`: Even number of `1`s detected (no single-bit error).
  * `error = 1`: Odd number of `1`s detected (single-bit transmission error flagged).

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `parity_gen.v` | Combinational RTL module for the 8-bit even parity generator. |
| `parity_chk.v` | Combinational RTL module for the 9-bit even parity checker. |
| `tb_parity_gen_chk.v` | Self-checking testbench verifying all 256 generator inputs, all 512 checker inputs, and 50 random words with single-bit and double-bit error injection. |

---

## Simulation Results

### 1. Result
![Simulation Screenshot 1](./images/Screenshot%202026-12-13%20214521.png)

### 2. Generator waveform
![Simulation Screenshot 2](./images/Screenshot%202026-12-13%20215312.png)

### 3. Parity Checker
![Simulation Screenshot 3](./images/Screenshot%202026-12-13%20215439.png)

### 4. 50 Random bits
![Simulation Screenshot 4](./images/Screenshot%202026-12-13%20215653.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -o sim.out parity_gen.v parity_chk.v tb_parity_gen_chk.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave parity.vcd
