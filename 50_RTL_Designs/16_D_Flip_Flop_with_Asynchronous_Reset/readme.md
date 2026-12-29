# Project 16 — D Flip-Flop with Asynchronous Reset

A 1-bit, **positive-edge-triggered D flip-flop** with **active-high asynchronous reset**.

- `rst = 1`: `q` becomes `0` without waiting for a clock edge.
- `rst = 0`: `q` captures `d` on each rising edge of `clk`.

## Files

- [`dff.v`](./dff.v) — RTL design
- [`tb_dff.v`](./tb_dff.v) — self-checking testbench with random data and reset tests
- [`dff.vcd`](./dff.vcd) — waveform data
- [`dff.gtkw`](./dff.gtkw) — GTKWave settings

## Simulation

```bash
iverilog -g2012 -Wall -o sim.out dff.v tb_dff.v
vvp sim.out
gtkwave dff.vcd
```

**[Open interactive waveform](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=16)**

## Screenshots

<p align="center">
  <img src="images/Screenshot%202026-12-29%20115057.png" alt="Project 16 simulation screenshot" width="49%">
  <img src="images/Screenshot%202026-12-29%20115133.png" alt="Project 16 waveform screenshot" width="49%">
</p>
