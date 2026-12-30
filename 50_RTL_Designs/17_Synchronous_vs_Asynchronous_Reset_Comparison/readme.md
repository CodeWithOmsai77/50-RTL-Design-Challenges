# Project 17 — Synchronous vs Asynchronous Reset

Compare two **1-bit registers** driven by the same clock, reset, and data input.

| Condition | Synchronous output (`q_sync`) | Asynchronous output (`q_async`) |
|---|---|---|
| `rst=1` between clock edges | Holds previous value | Clears immediately |
| `rst=1` at a rising clock edge | Clears to 0 | Clears to 0 |
| `rst=0` at a rising clock edge | Captures `d` | Captures `d` |

## Files

- [`sync_async.v`](./sync_async.v) — RTL
- [`tb_sync_async.v`](./tb_sync_async.v) — self-checking testbench
- [`sync_async.vcd`](./sync_async.vcd) · [`sync_async.gtkw`](./sync_async.gtkw) — waveform files

## Run

```bash
iverilog -g2012 -Wall -o sim.out sync_async.v tb_sync_async.v
vvp sim.out
gtkwave sync_async.vcd
```

**[Open interactive waveform](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=17)**

## Screenshots

<p align="center">
  <img src="images/Screenshot%202026-12-30%20113157.png" alt="Project 17 simulation screenshot" width="49%" />
  <img src="images/Screenshot%202026-12-30%20113256.png" alt="Project 17 waveform screenshot" width="49%" />
</p>

**Note:** This implementation uses one module and 1-bit data. The workbook requires separate 4-bit `reg_sync_rst` and `reg_async_rst` modules plus a `reset_compare` wrapper; that expansion is pending.
