# Project 13 — Parameterized N-Bit Adder/Subtractor with Signed Overflow

![Verilog RTL](https://img.shields.io/badge/RTL-Verilog-2563EB?style=flat-square)
![Verification](https://img.shields.io/badge/Verification-Exhaustive%208--bit%20Inputs-16A34A?style=flat-square)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog%20%7C%20GTKWave-64748B?style=flat-square)

A parameterized signed arithmetic unit that performs either addition or subtraction and reports **signed overflow** when the mathematical result cannot be represented in the configured result width.

> **Project status:** The author reports **131,072 passed / 0 failed** for the WIDTH=8 exhaustive simulation. The committed RTL and testbench were reviewed, but the simulation was not independently rerun here. The current RTL uses separate arithmetic branches; the workbook's explicitly shared adder datapath remains an architectural improvement.

## Features

- Configurable `WIDTH` parameter (default: **8 bits**).
- Signed two's-complement operands and result.
- `sub = 0`: addition (`a + b`).
- `sub = 1`: subtraction (`a - b`), implemented as `a + ~b + 1`.
- Truncated `WIDTH`-bit result and a separate signed-overflow flag.
- An independently calculated mathematical result in the self-checking testbench.

## Interface

| Signal | Direction | Width | Description |
|---|---|---|---|
| `a` | Input | `WIDTH` | Signed first operand |
| `b` | Input | `WIDTH` | Signed second operand |
| `sub` | Input | 1 | `0` add, `1` subtract |
| `result` | Output | `WIDTH` | Signed result, wrapping modulo 2^WIDTH |
| `ovf` | Output | 1 | Signed arithmetic overflow flag |

For `WIDTH = 8`, the representable signed range is **−128 to +127**.

## Design Logic

### Addition (`sub = 0`)

```verilog
result = a + b;
```

Overflow occurs if two non-negative operands yield a negative result, or two negative operands yield a non-negative result.

### Subtraction (`sub = 1`)

```verilog
result = a + ~b + 1'b1;
```

Overflow occurs if subtracting a negative operand from a non-negative operand produces a negative result, or subtracting a non-negative operand from a negative operand produces a non-negative result.

**Carry-out is not the same as signed overflow.** A mathematically out-of-range answer wraps into the available result width; `ovf` identifies that overflow.

### Arithmetic Examples (`WIDTH = 8`)

| Operation | `a` | `b` | Mathematical answer | Stored `result` | `ovf` |
|---|---:|---:|---:|---:|---:|
| Add | 5 | 3 | 8 | 8 | 0 |
| Add | 127 | 1 | 128 | −128 | 1 |
| Add | −128 | −1 | −129 | 127 | 1 |
| Subtract | 5 | 3 | 2 | 2 | 0 |
| Subtract | 127 | −1 | 128 | −128 | 1 |
| Subtract | −128 | 1 | −129 | 127 | 1 |

## Verification

The committed `tb_addsub.v` sets `WIDTH = 8`, enumerates every value of `a` and `b`, and tests both modes:

| Mode | Input space | Cases |
|---|---|---:|
| Addition | 256 × 256 | 65,536 |
| Subtraction | 256 × 256 | 65,536 |
| **Total** | **256 × 256 × 2** | **131,072** |

Reference-model workflow:

1. Apply the signed inputs and select add/subtract.
2. Compute `full_result = a + b` or `full_result = a - b` using a 32-bit signed `integer`.
3. Truncate this value into `expected_result`.
4. Set `expected_ovf` if the full result exceeds **+127** or is less than **−128**.
5. Wait `#10`, then compare both outputs using case inequality (`!==`) and logical OR (`||`).
6. Count passes and failures, then print the summary.

**Reported simulation summary:**

```text
Total Cases : 131072
Passed      : 131072
Failed      : 0
ALL TEST CASES PASSED
```

The testbench prints a small sample of passing cases from each mode rather than all 131,072 results.

## Files

| File | Purpose |
|---|---|
| [`addsub.v`](./addsub.v) | Parameterized signed adder/subtractor and overflow logic |
| [`tb_addsub.v`](./tb_addsub.v) | Exhaustive WIDTH=8 self-checking testbench |
| [`images/`](./images/) | Committed simulation and waveform screenshots |

## Simulation

Run inside this project directory:

```bash
iverilog -g2012 -Wall -o sim.out addsub.v tb_addsub.v
vvp sim.out
gtkwave addsub.vcd
```

## Simulation Evidence

The following four screenshots are already committed in the `images` folder.

| Evidence | Image |
|---|---|
| Screenshot 1 | [View](./images/Screenshot%202026-12-22%20130040.png) |
| Screenshot 2 | [View](./images/Screenshot%202026-12-22%20130056.png) |
| Screenshot 3 | [View](./images/Screenshot%202026-12-22%20131539.png) |
| Screenshot 4 | [View](./images/Screenshot%202026-12-22%20131920.png) |

<details>
<summary>Open simulation screenshots</summary>

![Simulation screenshot 1](./images/Screenshot%202026-12-22%20130040.png)

![Simulation screenshot 2](./images/Screenshot%202026-12-22%20130056.png)

![Simulation screenshot 3](./images/Screenshot%202026-12-22%20131539.png)

![Simulation screenshot 4](./images/Screenshot%202026-12-22%20131920.png)

</details>

## Known Limitations / Follow-Up

- **Shared datapath:** The current RTL has separate `if/else` arithmetic expressions. Its `modified_b` wire is declared but unused. An explicit shared adder can select `b` or `~b` first, then calculate `a + modified_b + sub`; this change has **not** been applied to the committed source.
- **Diagnostic visibility:** The committed testbench counts failed cases, but its per-case FAIL `$display` statements are commented out. Uncomment these when debugging.
- **Parameter coverage:** Exhaustive simulation evidence is for **WIDTH=8 only**. The testbench hardcodes +127/−128 overflow limits and uses a 32-bit reference integer, so it must be adapted for other widths (especially widths greater than 31).
- **Verification scope:** All **two-state** input combinations at WIDTH=8 are covered by the reported run. There is no separate claim of unknown/X/Z behavior or independently executed synthesis/signoff.

---

[Back to project index](../../README.md) · [Progress tracker](../../docs/PROGRESS.md)
