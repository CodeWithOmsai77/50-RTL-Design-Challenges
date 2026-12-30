# Challenge Progress

Update a project only after its RTL and testbench have been run and the results reviewed. Record the actual scope of verification; do not treat compilation alone as completion.

## Beginner — Projects 01–20

| Project | Name | Status |
|---:|---|---|
| 01 | 2:1 Multiplexer | In progress |
| 02 | 8-Bit Even Parity Generator and Checker | Verified |
| 03 | 4-Variable Boolean Function Minimization | Verified |
| 04 | 1-to-4 Demultiplexer | Verified |
| 05 | Parameterized 4-to-1 Multiplexer | In progress |
| 06 | 2-to-4 Decoder with Active-High Enable | In progress |
| 07 | 8-to-3 Encoder with Invalid-Input Flag | In progress |
| 08 | 8-to-3 Priority Encoder with Valid Output | Tested — review pending |
| 09 | Half Adder | Tested — review pending |
| 10 | Full Adder Using Two Half Adders | Tested — review pending |
| 11 | 4-Bit Ripple-Carry Adder (Structural) | Tested — review pending |
| 12 | 4-Bit Magnitude Comparator | Tested — review pending |
| 13 | Parameterized N-Bit Adder/Subtractor with Signed Overflow | Tested — review pending |
| 14 | 4-Bit Combinational ALU | Tested — review pending |
| 15 | Level-Sensitive D Latch | Tested — review pending |
| 16 | D Flip-Flop with Asynchronous Reset | Tested — review pending |
| 17 | Synchronous vs Asynchronous Reset Comparison | Tested — review pending |
| 18 | To be completed | Not started |
| 19 | To be completed | Not started |
| 20 | To be completed | Not started |

## Intermediate — Projects 21–40

| Project | Name | Status |
|---:|---|---|
| 21 | To be completed | Not started |
| 22 | To be completed | Not started |
| 23 | To be completed | Not started |
| 24 | To be completed | Not started |
| 25 | To be completed | Not started |
| 26 | To be completed | Not started |
| 27 | To be completed | Not started |
| 28 | To be completed | Not started |
| 29 | To be completed | Not started |
| 30 | To be completed | Not started |
| 31 | To be completed | Not started |
| 32 | To be completed | Not started |
| 33 | To be completed | Not started |
| 34 | To be completed | Not started |
| 35 | To be completed | Not started |
| 36 | To be completed | Not started |
| 37 | To be completed | Not started |
| 38 | To be completed | Not started |
| 39 | To be completed | Not started |
| 40 | To be completed | Not started |

## Advanced — Projects 41–50

| Project | Name | Status |
|---:|---|---|
| 41 | To be completed | Not started |
| 42 | To be completed | Not started |
| 43 | To be completed | Not started |
| 44 | To be completed | Not started |
| 45 | To be completed | Not started |
| 46 | To be completed | Not started |
| 47 | To be completed | Not started |
| 48 | To be completed | Not started |
| 49 | To be completed | Not started |
| 50 | To be completed | Not started |

## Verification Notes

- **Project 14 — 4-Bit Combinational ALU:** The repository includes `alu.v`, `tb_alu.v`, `alu.vcd`, `alu.gtkw`, and a project README. The self-checking testbench enumerates all **16 × 16 × 8 = 2,048** two-state input/opcode combinations and compares result, carry/no-borrow flag, zero flag, and result MSB flag. The project README reports **2,048 passed, 0 failed**; this result is not independently rerun here. **Tested — review pending** because the implementation uses a custom opcode mapping (`101 = NOT A`, `110 = PASS A`) which differs from the workbook. The report describes the committed implementation, not strict workbook compliance.


- **Project 01 — 2:1 Multiplexer:** Implementation is present. Keep the status as in progress until the self-checking verification and final review are complete.
- **Project 02 — Parity Generator and Checker:** Testbench covers all 256 generator input values, all 512 checker input values, and 50 random data trials with valid-word, single-bit-flip, and two-bit-flip checks. Even parity detects odd numbers of flipped bits; two-bit errors can pass undetected, which is a limitation of single-bit parity.
- **Project 03 — 4-Variable Boolean Function Minimization:** Testbench checks all 16 input combinations, skips don't-care minterms 1, 3, and 9, and verifies the remaining 13 specified minterms.
- **Project 04 — 1-to-4 Demultiplexer:** Self-checking testbench applies both values of the data input and all four select combinations (8 cases), calculates the expected output, compares using case equality semantics, and reports a final error count.
- **Project 05 — Parameterized 4-to-1 Multiplexer:** Parameterized RTL and a self-checking testbench are present. The current testbench uses the default `WIDTH = 8` and checks all four select combinations with distinct input patterns. Keep the project in progress until the simulation is rerun and additional parameter widths are tested.
- **Project 06 — 2-to-4 Decoder with Active-High Enable:** RTL implements the one-hot decode using a left shift and forces all outputs low when disabled. The testbench checks all four input values with `En = 0` and all four with `En = 1` (8 combinations), compares using `===`, and counts failures. Keep the project in progress until the corrected testbench is rerun and its final PASS/FAIL summary is reviewed.

- **Project 07 — 8-to-3 Encoder with Invalid-Input Flag:** RTL, self-checking testbench, project README, and two simulation screenshots are present in the repository. The testbench enumerates all 256 binary inputs, derives expected index and validity using an independent set-bit count, and tracks 8 valid and 248 invalid patterns. The current RTL uses module `encoder_8to3_with_invalid_flag` and output `Y` instead of workbook-required `enc8to3` and `y`; its gated procedural loop also has a priority-style internal structure, even though multi-hot outputs are correctly invalidated. Keep status **In progress** until naming and non-priority implementation are aligned with the workbook and the final simulation is rerun/reviewed. Screenshots are present but their displayed results have not been independently confirmed here.

- **Project 08 — 8-to-3 Priority Encoder with Valid Output:** RTL (`pri_enc.v`), exhaustive self-checking testbench (`tb_pri_enc.v`), project README, and two simulation screenshots are committed. The reference model scans bits from LSB to MSB, selecting the highest asserted bit; zero input sets `valid = 0` and `Y = 0`. The testbench enumerates all 256 input patterns (255 valid, 1 invalid) and compares `Y` and `valid` using case inequality. The user reports a successful 256-case simulation; the simulation has not been independently rerun here. The implementation retains an unused `integer i` declaration. **Tested — review pending** until results and any workbook-specific naming requirements are fully confirmed.

- **Project 09 — Half Adder:** `half_adder.v`, `tb_half_adder.v`, README, and two simulation screenshots are committed. The RTL adds two single-bit inputs and assigns the two-bit result to `{cout, sum}`. The testbench applies all four binary input combinations, calculates expected `sum = a ^ b` and `cout = a & b`, compares outputs using case inequality (`!==`), counts mismatches, and prints a summary after the loop. The earlier testbench stopped after the first vector, but the committed version places `$finish` after the full loop. **Tested — review pending** because the latest four-vector simulation result has not been independently rerun or inspected here. The README references `cout` as `carry`, which should be aligned for clarity.

- **Project 10 — Full Adder Using Two Half Adders:** The repository contains `half_adder.v`, `full_adder.v`, `tb_FA_using_HA.v`, a project README, and two simulation screenshots. The top-level `full_adder` instantiates two half adders: H1 adds `a` and `b`, H2 adds `sum1` and `cin`, and `cout = carry1 | carry2`. The previous H2 wiring error (`a`, `b` wired twice) caused the self-checking testbench to report four failures; the committed RTL has corrected H2 connections. The testbench enumerates all eight two-state combinations of `a`, `b`, and `cin`, independently computes sum as three-input XOR and carry as majority logic, uses `!==` for comparison, and prints an aggregate PASS/FAIL result. **Tested — review pending:** the latest simulation screenshots are committed, but the corrected eight-case run has not been independently rerun or inspected here. The README's waveform command was corrected to `FA_using_HA.vcd` to match `$dumpfile`.

- **Project 11 — 4-Bit Ripple-Carry Adder (Structural):** The committed `RAC.v` instantiates four `full_adder` stages (F0–F3) and connects their intermediate carries using `c1`, `c2`, and `c3`, with the final carry connected to `cout`. The separately committed `full_adder.v` implements a 1-bit adder using an arithmetic expression, while the top-level adder is structurally instantiated. `tb_RAC_using_FA.v` uses nested loops over both 4-bit operands and `cin`, exhaustively checking all **16 × 16 × 2 = 512 binary combinations**. Its five-bit reference model uses zero-extended arithmetic, compares `{cout, sum}` using `===`, and counts passes and failures. The user supplied a simulation screenshot reporting **512 passed, 0 failed**; the code and testbench have been inspected but not independently executed here. **Tested — review pending:** the workbook explicitly requires the top-level module name `rca4`, while the committed module is named `RAC`; this naming discrepancy remains. The testbench's top-level module is still named `tb_FA_using_HA` despite its `tb_RAC_using_FA.v` filename. The Project 11 README had signal/instance naming and VCD-command discrepancies, now corrected in documentation.

- **Project 12 — 4-Bit Magnitude Comparator:** `mag_com.v` implements a parameterized unsigned comparator with mutually exclusive `gt`, `eq`, and `lt` outputs. `tb_mag_com.v` iterates over both operands, computes expected results independently, waits `#10`, compares all outputs using `!==`, and counts errors. For default `WIDTH = 4`, the testbench covers **16 × 16 = 256 combinations** (120 greater-than, 16 equal, 120 less-than). The project README reports **256 passed**, with console and waveform screenshots committed. The full simulation has not been independently rerun here. **Tested — review pending** until the simulation evidence and workbook requirements are independently reviewed.

- **Project 13 — Parameterized N-Bit Adder/Subtractor with Signed Overflow:** `addsub.v`, `tb_addsub.v`, and four screenshots are committed. The RTL uses signed operands and correct separate addition/subtraction expressions with sign-based overflow conditions. The testbench enumerates all **256 × 256 × 2 = 131,072** two-state input combinations at `WIDTH = 8`, with signed operands, an independent 32-bit integer reference result, range-based expected overflow, case inequality, and logical-OR mismatch checking. The user reports **131,072 passed and 0 failed** after fixing signed declarations; the simulation was not independently rerun here. The current RTL declares but does not use `modified_b`, so an explicitly shared adder datapath remains pending. Per-case FAIL messages are commented out in the committed testbench; overflow bounds +127/−128 are fixed to WIDTH=8, so other widths have not been verified. **Tested — review pending.**

- **Project 15 — Level-Sensitive D Latch:** Committed `dlatch.v`, `tb_dlatch.v`, `dlatch.vcd`, `dlatch.gtkw`, and a concise project README. RTL intentionally infers an active-high transparent latch with no clock or reset. The testbench exercises 10 enabled data changes and 4 disabled hold checks using `q === expected`; the user supplied a GTKWave screenshot demonstrating transparency and hold behavior. The committed simulation has not been independently rerun here, and the testbench does not summarize an aggregate error count. **Tested — review pending.**

- **Project 16 — D Flip-Flop with Asynchronous Reset:** Committed `dff.v`, `tb_dff.v`, `dff.vcd`, `dff.gtkw`, two screenshots and a project README. The RTL samples `d` on `posedge clk` and asynchronously clears `q` on `posedge rst`. The testbench drives two groups of six randomized data samples, applies reset, and compares `q` against a clock/reset-sensitive expected register using case inequality after a 1 ns delay. The simulation result and screenshot contents have not been independently confirmed here, and the testbench does not track an aggregate failure count. **Tested — review pending.**

- **Project 17 — Synchronous vs Asynchronous Reset Comparison:** Committed `sync_async.v`, `tb_sync_async.v`, `sync_async.vcd`, `sync_async.gtkw`, two screenshots, and project README. The design uses a single module with two **1-bit** registers: `q_sync` changes only on a rising clock edge; `q_async` also clears on a rising reset edge. The testbench includes reference models, automatic comparisons, between-edge reset, reset across a clock edge, data changes and PASS/FAIL counters. Simulation and screenshots have not been independently rerun/reviewed here. **Workbook compliance pending:** requires separate `reg_sync_rst` and `reg_async_rst` 4-bit modules with `reset_compare` wrapper. **Tested — review pending.**
