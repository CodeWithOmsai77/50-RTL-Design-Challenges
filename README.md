# 50 RTL Design Challenges

<p align="center">
  <img src="https://img.shields.io/badge/RTL-Verilog--2001-FF4B4B?style=flat-square" alt="Verilog-2001 RTL" />
  <img src="https://img.shields.io/badge/Testbench-SystemVerilog-2563EB?style=flat-square" alt="SystemVerilog testbench" />
  <img src="https://img.shields.io/badge/Simulation-Icarus%20Verilog%20%7C%20VVP-2563EB?style=flat-square" alt="Icarus Verilog and VVP" />
  <img src="https://img.shields.io/badge/Waveforms-GTKWave-orange?style=flat-square" alt="GTKWave" />
  <img src="https://img.shields.io/badge/Lint-Verilator-16A34A?style=flat-square" alt="Verilator" />
  <img src="https://img.shields.io/badge/Environment-Linux%20%7C%20WSL2-0EA5E9?style=flat-square" alt="Linux and WSL2" />
  <img src="https://img.shields.io/badge/Focus-RTL%20Design%20%26%20Verification-7C3AED?style=flat-square" alt="RTL design and verification" />
</p>

## Interactive Waveform Viewer

**[Open the shared RTL waveform viewer](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/)**

Browse waveforms for projects that include a committed `.vcd` file, adjust signals, zoom and slide through timing, and compare actual with expected traces when available. The project selector discovers new VCDs without needing a separate viewer for each challenge.

[How to add waveforms for new projects](./docs/waveform-viewer/README.md) — add a `.vcd` to the project folder; `.gtkw` is optional for desktop GTKWave and is not waveform data.

---

A structured, hands-on journey through **50 RTL design challenges**, progressing from beginner-level combinational logic to advanced sequential systems and integrated hardware blocks.

The repository documents the process of translating hardware specifications into synthesizable Verilog-2001, developing independent testbenches, running simulations, inspecting waveforms, debugging failures, and recording verification evidence.

Designs are primarily written in Verilog HDL. Compilation uses Icarus Verilog with `-g2012` where shown in project instructions. Testbenches may use SystemVerilog features; the applicable language and verification scope are documented per project.

**[Open the GitHub repository](https://github.com/CodeWithOmsai77/50-RTL-Design-Challenges)**

---

## Challenge Roadmap

| Level | Project Range | Number of Projects | Verified Complete |
|---|---:|---:|---:|
| Beginner | 01–20 | 20 | 3 |
| Intermediate | 21–40 | 20 | 0 |
| Advanced | 41–50 | 10 | 0 |
| **Total** | **01–50** | **50** | **3** |

The roadmap moves from fundamental combinational circuits toward arithmetic datapaths, sequential logic, counters, finite-state machines, interfaces, FIFOs, arbitration, and integrated designs. Individual project titles and specifications follow the challenge workbook.

## Project Index

### Beginner — Projects 01–20

| No. | Project | Link | No. | Project | Link |
|---:|---|:---:|---:|---|:---:|
| 01 | 2:1 MUX | [Open](./50_RTL_Designs/01_2to1_mux) | 11 | 4-Bit Ripple-Carry Adder | [Open](./50_RTL_Designs/11_4Bit_Ripple_Carry_Adder) |
| 02 | 8-Bit Parity Gen/Checker | [Open](./50_RTL_Designs/02_Parity_Gen_Chk) | 12 | 4-Bit Magnitude Comparator | [Open](./50_RTL_Designs/12_4Bit_Magnitude_Comparator) |
| 03 | Boolean Minimization | [Open](./50_RTL_Designs/03_Boolean_Min_Func4) | 13 | N-Bit Signed Adder/Subtractor | [Open](./50_RTL_Designs/13_Parameterized_NBit_Adder_Subtractor_with_Signed_Overflow) |
| 04 | 1:4 DEMUX | [Open](./50_RTL_Designs/04_1to4_Demultiplexer) | — | — | — |
| 05 | Parameterized 4:1 MUX | [Open](./50_RTL_Designs/05_Parameterized_4to1_Multiplexer) | — | — | — |
| 06 | 2:4 Decoder with Enable | [Open](./50_RTL_Designs/06_Decoder_2to4_With_Active_High_Enable) | — | — | — |
| 07 | 8:3 Encoder with Invalid Flag | [Open](./50_RTL_Designs/07_Encoder_8to3_with_Invalid_Input_Flag) | — | — | — |
| 08 | 8:3 Priority Encoder | [Open](./50_RTL_Designs/08_Encoder_8to3_with_Valid_Output) | — | — | — |
| 09 | Half Adder | [Open](./50_RTL_Designs/09_Half_Adder) | — | — | — |
| 10 | Full Adder (Two HAs) | [Open](./50_RTL_Designs/10_Full_Adder_From_Two_Half_Adder) | — | — | — |

Detailed descriptions, specifications, RTL, testbenches, and waveforms are kept in each project's linked README. Project verification status is tracked separately in [docs/PROGRESS.md](./docs/PROGRESS.md); compilation alone does not establish functional correctness.

---

## RTL Design and Verification Workflow

Each challenge follows this engineering workflow:

1. **Specification analysis** — identify required behavior, interfaces, constraints, and assumptions.
2. **Architecture** — determine the hardware structure before writing RTL.
3. **Logic derivation** — prepare truth tables, Boolean equations, state diagrams, or timing expectations as applicable.
4. **RTL implementation** — write synthesizable Verilog-2001 and keep simulation-only code out of the design.
5. **Testbench development** — create an independent testbench with expected results derived separately from the DUT.
6. **Compilation** — compile the RTL and testbench with the required language standard.
7. **Simulation** — run the simulation using VVP and review PASS/FAIL results.
8. **Waveform analysis** — inspect signal transitions and timing in GTKWave.
9. **Debugging** — identify the root cause of failures, correct the design, and rerun verification.
10. **Documentation** — record test scenarios, results, limitations, and relevant waveform evidence.

A successful compilation or generated VCD file does not, by itself, demonstrate functional correctness.

## Tools and Environment

| Tool | Purpose |
|---|---|
| Verilog-2001 | Synthesizable RTL design |
| SystemVerilog | Testbench features where required |
| Icarus Verilog | RTL and testbench compilation |
| VVP | Simulation execution |
| GTKWave | VCD waveform inspection |
| Verilator | Optional linting and additional RTL checks |
| Linux / WSL2 | Development environment |
| Git and GitHub | Version control and project documentation |

---

## Repository Structure

```text
50-RTL-Design-Challenges/
├── 50_RTL_Designs/
│   ├── 01_2to1_mux/
│   ├── 02_Parity_Gen_Chk/
│   ├── 03_Boolean_Min_Func4/
│   ├── 04_1to4_Demultiplexer/
│   ├── 05_Parameterized_4to1_Multiplexer/
│   ├── 06_Decoder_2to4_With_Active_High_Enable/
│   ├── 07_Encoder_8to3_with_Invalid_Input_Flag/
│   ├── 08_Encoder_8to3_with_Valid_Output/
│   ├── 09_Half_Adder/
│   ├── 10_Full_Adder_From_Two_Half_Adder/
│   ├── 11_4Bit_Ripple_Carry_Adder/
│   ├── 12_4Bit_Magnitude_Comparator/
│   └── 13_Parameterized_NBit_Adder_Subtractor_with_Signed_Overflow/
├── challenges/
│   └── README.md
├── docs/
│   ├── COMMIT_GUIDELINES.md
│   ├── LEARNING_GOALS.md
│   ├── PROGRESS.md
│   ├── PROJECT_TEMPLATE.md
│   ├── TOOL_COMMANDS.md
│   ├── VERIFICATION_CHECKLIST.md
│   └── WORKFLOW.md
├── .gitignore
├── LICENSE
└── README.md
```

Each project folder contains its RTL, testbench, README, and relevant simulation evidence.

## Verification Criteria

Before marking a challenge complete, check that:

- The implementation follows the project specification.
- The RTL is synthesizable and uses the required Verilog version.
- The testbench covers required operating conditions and relevant corner cases.
- Expected results are calculated independently of the DUT.
- The testbench automatically reports PASS/FAIL and an error count.
- Compilation completes without unresolved modules or port mismatches.
- Simulation completes and the results are reviewed.
- GTKWave inspection confirms expected signal behavior and timing.
- A deliberate faulty-DUT test demonstrates that the checker can detect an error, where applicable.
- Debug findings, test coverage, and known limitations are documented.

Verification claims will state exactly what was tested. Exhaustive verification will only be claimed when every combination in the defined input space has actually been checked.

## Progress Tracking and Project Notes

Progress is maintained in [docs/PROGRESS.md](./docs/PROGRESS.md). Project-level design and verification notes should follow [docs/PROJECT_TEMPLATE.md](./docs/PROJECT_TEMPLATE.md).

Additional references:

- [RTL challenge workflow](./docs/WORKFLOW.md)
- [Verification checklist](./docs/VERIFICATION_CHECKLIST.md)
- [Tool commands](./docs/TOOL_COMMANDS.md)
- [Commit guidelines](./docs/COMMIT_GUIDELINES.md)
- [Challenge directory guidance](./challenges/README.md)

## Learning Objective

The goal is to develop the ability to take an unfamiliar hardware specification, derive an implementation, write synthesizable RTL, construct an independent testbench, debug failures, and explain design and verification decisions without relying on a pre-written solution.

> Understand the specification. Derive the logic. Write the RTL. Verify the behavior. Debug with evidence.
