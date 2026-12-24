# 12 - 4-Bit Magnitude Comparator

**[View Interactive Waveform — Project 12](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=12)**

A parameterized magnitude comparator implemented in Verilog RTL that compares two unsigned binary inputs (4 bits each by default) (`a` and `b`) and drives three mutually exclusive single-bit outputs indicating whether `a` is greater than, equal to, or less than `b`.

---

## Port Description

| Port | Direction | Width | Description |
|------|-----------|-------|-------------|
| `a`  | Input     | `WIDTH` bits (`[WIDTH-1:0]`) | First operand |
| `b`  | Input     | `WIDTH` bits (`[WIDTH-1:0]`) | Second operand |
| `gt` | Output    | 1-bit | High (`1`) when `a > b` |
| `eq` | Output    | 1-bit | High (`1`) when `a == b` |
| `lt` | Output    | 1-bit | High (`1`) when `a < b` |

---

## Logic Summary

- `gt = 1` when `a > b`
- `eq = 1` when `a == b`
- `lt = 1` when `a < b`

---

## Verification

The self-checking testbench enumerates **256** input combinations for the default `WIDTH = 4` ($2^4 \times 2^4 = 256$), compares all three outputs against independently calculated expected results, and dumps waveforms to `mag_com.vcd`. The committed project evidence reports all 256 cases passed. Other parameter widths are not documented as tested.

### Simulation Console Output (Truncated)

```text
VCD info: dumpfile mag_com.vcd opened for output.
PASS | a=0000 b=0000 | gt=0 eq=1 lt=0
PASS | a=0000 b=0001 | gt=0 eq=0 lt=1
PASS | a=0000 b=0010 | gt=0 eq=0 lt=1
...
PASS | a=0001 b=0000 | gt=1 eq=0 lt=0
PASS | a=0001 b=0001 | gt=0 eq=1 lt=0
...
PASS | a=0111 b=0111 | gt=0 eq=1 lt=0
PASS | a=1000 b=0111 | gt=1 eq=0 lt=0
...
PASS | a=1111 b=1110 | gt=1 eq=0 lt=0
PASS | a=1111 b=1111 | gt=0 eq=1 lt=0
PASS: All 256 test cases passed
```
### 1. Console Monitor Output
![Simulation console output](./images/console_output.png)

### 2. GTKWave Waveform (Full)
![GTKWave full simulation waveform](./images/waveform_full.png)

### 3. GTKWave Waveform (Detailed)
![GTKWave detailed simulation waveform](./images/waveform_detailed.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -g2012 -Wall -o mag_com.out mag_com.v tb_mag_com.v

# Run the simulation
vvp mag_com.out

# Open the waveform in GTKWave
gtkwave mag_com.vcd
```
