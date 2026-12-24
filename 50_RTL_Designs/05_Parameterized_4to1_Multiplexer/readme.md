# Project 05 — Parameterized 4-to-1 Multiplexer

**[View Interactive Waveform — Project 05](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=05)**

A Verilog-2001 implementation of a 4-to-1 multiplexer whose data-input and output widths are controlled by the `WIDTH` parameter.

## Design Overview

- Four data inputs: `in0`, `in1`, `in2`, and `in3`.
- One 2-bit select input: `Sel`.
- One `WIDTH`-bit output: `Y`.
- Default parameter: `WIDTH = 8`.
- Combinational implementation using `always @(*)` and `case`.

Changing `WIDTH` changes the number of bits in each data input and the output. It does not change the number of data inputs or select bits.

## Selection Table

| Sel | Output |
|:---:|:---|
| `2'b00` | `Y = in0` |
| `2'b01` | `Y = in1` |
| `2'b10` | `Y = in2` |
| `2'b11` | `Y = in3` |

## Files

| File | Description |
|---|---|
| `param_mux_4to1.v` | Parameterized 4-to-1 MUX RTL |
| `tb_param_mux_4to1.v` | Self-checking testbench |
| `images/` | Simulation console and waveform evidence |

## Testbench

The testbench applies four distinct 8-bit input patterns and checks all four select combinations. It calculates the expected output, compares it with the DUT output using case inequality (`!==`), counts mismatches, and reports the final result.

The current testbench default is `WIDTH = 8`. The testbench source uses parameterized signal declarations, but its stimulus patterns are currently 8-bit values. Additional width configurations require suitable stimulus patterns and separate simulation runs.

## Run Simulation

From this project directory:

```bash
iverilog -g2001 -Wall -o sim.out param_mux_4to1.v tb_param_mux_4to1.v
vvp sim.out
gtkwave param_mux_4to1.vcd
```

## Simulation Evidence

### Console Output

![Simulation console output](./images/Screenshot%202026-12-14%20194153.png)

### GTKWave

![GTKWave waveform](./images/Screenshot%202026-12-14%20195307.png)
