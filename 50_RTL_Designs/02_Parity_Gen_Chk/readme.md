# 8-Bit Even Parity Generator and Checker

**[View Interactive Waveform — Project 02](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=02)**

A Verilog-2001 RTL implementation of a combinational **8-bit even parity generator** and **9-bit parity checker**. The design demonstrates parity generation and error detection for digital data transmission.

## Overview

Even parity ensures that the total number of `1` bits in a transmitted 9-bit word is even. Both RTL modules use the reduction XOR operator (`^`).

### Module Specifications

- **`parity_gen` — Even Parity Generator:** Accepts `data[7:0]` and produces `parity_bit = ^data`. The parity bit makes the total number of `1` bits in `{data, parity_bit}` even.
- **`parity_chk` — Even Parity Checker:** Accepts `rx[8:0]` and produces `error = ^rx`.
  - `error = 0`: The received word has even parity.
  - `error = 1`: The received word has odd parity; a parity error is detected.

The checker detects any odd number of bit flips. It cannot detect an even number of bit flips, including a two-bit error.

---

## Files in This Directory

| File | Description |
|---|---|
| `parity_gen.v` | Combinational RTL for the 8-bit even parity generator. |
| `parity_chk.v` | Combinational RTL for the 9-bit even parity checker. |
| `tb_parity_gen_chk.v` | Self-checking testbench for exhaustive input checks and random error-injection trials. |
| `images/` | Simulation output and waveform screenshots. |

## Verification Scope

The testbench checks:

1. **256 generator cases** — every possible 8-bit input value.
2. **512 checker cases** — every possible 9-bit received word.
3. **50 random trials** — valid parity words, single-bit flips, and two-bit flips.

The random tests expect a single-bit flip to assert `error = 1`. After a second distinct bit is flipped, the checker returns `error = 0`; this is the expected limitation of parity checking, not a testbench failure.

The testbench uses the SystemVerilog `$countones` function to calculate expected parity independently. The RTL modules themselves use Verilog-2001 syntax.

---

## Simulation Results and Waveforms

### 1. Simulation Output

![Simulation output](./images/Screenshot%202026-12-13%20214521.png)

### 2. Generator Waveform

![Generator waveform](./images/Screenshot%202026-12-13%20215312.png)

### 3. Parity Checker Waveform

![Parity checker waveform](./images/Screenshot%202026-12-13%20215439.png)

### 4. Random Error-Injection Tests

![Random error-injection waveform](./images/Screenshot%202026-12-13%20215653.png)

---

## How to Run Simulation

Run these commands from this project directory using Icarus Verilog:

```bash
# Compile RTL and SystemVerilog testbench
iverilog -g2012 -Wall -o sim.out parity_gen.v parity_chk.v tb_parity_gen_chk.v

# Execute simulation
vvp sim.out

# Open waveform
gtkwave parity.vcd
```

The `-g2012` option is required because the testbench uses the SystemVerilog `$countones` function.
