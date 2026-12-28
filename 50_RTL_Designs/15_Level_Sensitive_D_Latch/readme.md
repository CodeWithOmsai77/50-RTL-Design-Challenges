# Project 15 — Level-Sensitive D Latch

A 1-bit **active-high D latch** implemented in Verilog. When `en = 1`, `q` follows `d`; when `en = 0`, `q` holds its previous value. No clock or reset is used.

| Signal | Direction | Function |
|---|---|---|
| `d` | Input | Data |
| `en` | Input | Enable (1 = transparent, 0 = hold) |
| `q` | Output | Stored data |

The incomplete assignment in the RTL is **intentional**: it infers a level-sensitive latch.

## Files

- [`dlatch.v`](./dlatch.v) — RTL
- [`tb_dlatch.v`](./tb_dlatch.v) — self-checking transparency and hold tests
- [`dlatch.vcd`](./dlatch.vcd) — simulation waveform

**[View Project 15 interactive waveform](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=15)** — inspect `d`, `en`, `q`, and `expected` directly in your browser.
- [`dlatch.gtkw`](./dlatch.gtkw) — GTKWave configuration

## Simulate

```bash
iverilog -g2012 -Wall -o sim.out dlatch.v tb_dlatch.v
vvp sim.out
gtkwave dlatch.vcd
```

The testbench exercises data changes with the latch enabled and disabled. Since there is no reset, `q` is initially unknown until a known data value is passed with `en = 1`.
