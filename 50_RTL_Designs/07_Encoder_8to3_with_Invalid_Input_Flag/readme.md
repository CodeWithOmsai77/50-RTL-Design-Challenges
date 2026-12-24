# Project 07 — 8-to-3 Encoder with Invalid-Input Flag

**[View Interactive Waveform — Project 07](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=07)**

## Overview

This project implements a combinational 8-to-3 binary encoder with an active-high `invalid` flag for non-one-hot inputs.

- When exactly one input bit in `d` is asserted (one-hot), `invalid = 0` and `Y` outputs the 3-bit binary index of the active bit.
- When no bits are asserted (`d = 8'b00000000`) or more than one bit is asserted simultaneously, `invalid = 1` and `Y` is driven to `3'b000`.

## RTL Interface

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `d` | Input | 8 bits | One-hot input vector to encode |
| `Y` | Output | 3 bits | 3-bit binary index of the active bit |
| `invalid` | Output | 1 bit | Asserted high when `d` is not one-hot |

## Truth Table

| `d` | `Y` | `invalid` | Status |
|:---:|:---:|:---:|:---|
| `00000000` | `000` | `1` | Invalid (all zeros) |
| `00000001` | `000` | `0` | Valid (`d[0]` active) |
| `00000010` | `001` | `0` | Valid (`d[1]` active) |
| `00000100` | `010` | `0` | Valid (`d[2]` active) |
| `00001000` | `011` | `0` | Valid (`d[3]` active) |
| `00010000` | `100` | `0` | Valid (`d[4]` active) |
| `00100000` | `101` | `0` | Valid (`d[5]` active) |
| `01000000` | `110` | `0` | Valid (`d[6]` active) |
| `10000000` | `111` | `0` | Valid (`d[7]` active) |
| Multiple 1s | `000` | `1` | Invalid (multiple bits active) |

## RTL Implementation

The `invalid` flag detects zero-hot and multi-hot inputs using bitwise reduction and the `d & (d - 1'b1)` power-of-two check:

```verilog
assign invalid = (~|d) | (|(d & (d - 1'b1)));
```
## Simulation Results

### Console Output & Waveform

![Simulation Screenshot 1](images/Screenshot%202026-12-15%20111730.png)

![Simulation Screenshot 2](images/Screenshot%202026-12-15%20111902.png)

## Exhaustive Verification

The self-checking testbench enumerates all 256 possible values of `d`. It independently counts set bits to determine the expected binary index and validity flag, compares both outputs using case-inequality (`!==`), and reports error and valid/invalid counts.

| Test category | Number of binary patterns | Expected result |
|---|---:|---|
| Exactly one set bit | 8 | `invalid=0`, `Y` equals active-bit index |
| Zero bits set | 1 | `invalid=1`, `Y=000` |
| Two or more bits set | 247 | `invalid=1`, `Y=000` |
| **Total** | **256** | All checked |

### Run

```bash
iverilog -g2001 -Wall -o sim.out encoder_8to3_with_invalid_flag.v tb_encoder_8to3_with_invalid_flag.v
vvp sim.out
gtkwave encoder_8to3.vcd
```

## Workbook Compliance / Status

**In progress — functional implementation and exhaustive testbench present.** This repository currently uses module `encoder_8to3_with_invalid_flag` and port `Y` rather than workbook-mandated `enc8to3` and `y`. The RTL also uses a loop with priority-style assignments behind an `!invalid` gate; while it suppresses multi-hot outputs, the workbook explicitly asks for a non-priority structure. Replace the encoding loop with the three Boolean index equations and gate the output to zero for invalid inputs before claiming strict workbook compliance. The two screenshots are retained as supplied simulation evidence, but their exact output has not been independently reviewed here.

The 256-pattern testbench is independent of the RTL invalid-detection expression. To finalize verification, re-run the compiled project and inspect the summary and VCD waveform. A deliberate mutation of the DUT should also cause the testbench to report a failure.
