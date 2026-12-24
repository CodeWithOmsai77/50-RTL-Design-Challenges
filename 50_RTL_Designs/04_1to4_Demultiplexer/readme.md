# 1-to-4 Demultiplexer

**[View Interactive Waveform — Project 04](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=04)**

A Verilog-2001 combinational RTL implementation of a 1-to-4 demultiplexer. The circuit routes input `I` to exactly one output of `Y[3:0]`, selected by `Sel[1:0]`. When `I = 0`, all outputs remain low.

## Truth Table

| I | Sel[1:0] | Y[3:0] |
|:---:|:---:|:---:|
| 0 | 00 | 0000 |
| 0 | 01 | 0000 |
| 0 | 10 | 0000 |
| 0 | 11 | 0000 |
| 1 | 00 | 0001 |
| 1 | 01 | 0010 |
| 1 | 10 | 0100 |
| 1 | 11 | 1000 |

## Files

| File | Description |
|---|---|
| `demux_1to4.v` | Combinational demultiplexer RTL. |
| `tb_demux_1to4.v` | Self-checking testbench covering all 8 input combinations. |
| `images/` | Simulation console output and GTKWave waveform screenshots. |

## Verification

The testbench checks all four select values with both possible values of `I`. It independently calculates the expected output, compares it with the DUT using case inequality (`!==`), counts failures, and prints a final PASS/FAIL result.

## Simulation Evidence

### Console and waveform screenshots

![Simulation screenshot 1](./images/Screenshot%202026-12-14%20133633.png)

![Simulation screenshot 2](./images/Screenshot%202026-12-14%20133722.png)

## Run Simulation

Run these commands from this project directory:

```bash
iverilog -g2001 -Wall -o sim.out demux_1to4.v tb_demux_1to4.v
vvp sim.out
gtkwave Demux.vcd
```

The RTL and testbench use Verilog-2001 syntax.