# 12 - 4-Bit Magnitude Comparator

A 4-bit magnitude comparator implemented in Verilog RTL that compares two 4-bit unsigned binary inputs (`a` and `b`) and drives three mutually exclusive single-bit outputs indicating whether `a` is greater than, equal to, or less than `b`.

---

## Port Description

| Port | Direction | Width | Description |
|------|-----------|-------|-------------|
| `a`  | Input     | 4-bit (`[3:0]`) | First operand |
| `b`  | Input     | 4-bit (`[3:0]`) | Second operand |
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

An exhaustive self-checking testbench was used to verify all **256** possible input combinations ($2^4 \times 2^4 = 256$), dumping waveforms to `mag_com.vcd`.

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
iverilog -g2012 -Wall -o mag_com.out mag_com.v mag_com_tb.v

# Run the simulation
vvp mag_com.out

# Open the waveform in GTKWave
gtkwave mag_com.vcd
