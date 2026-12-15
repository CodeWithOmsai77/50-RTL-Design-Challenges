# Project 07 — 8-to-3 Encoder with Invalid-Input Flag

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
