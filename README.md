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

A structured, hands-on journey through **50 RTL design challenges**, progressing from beginner-level combinational logic to advanced sequential systems and integrated hardware blocks.

The repository documents the process of translating hardware specifications into synthesizable Verilog-2001, developing independent testbenches, running simulations, inspecting waveforms, debugging failures, and recording verification evidence.

RTL designs use Verilog-2001. Testbenches may use SystemVerilog features where useful; each project documents its language and simulation requirements.

**[Open the GitHub repository](https://github.com/CodeWithOmsai77/50-RTL-Design-Challenges)**

---

## Challenge Roadmap

| Level | Project Range | Number of Projects | Verified Complete |
|---|---:|---:|---:|
| Beginner | 01–20 | 20 | 1 |
| Intermediate | 21–40 | 20 | 0 |
| Advanced | 41–50 | 10 | 0 |
| **Total** | **01–50** | **50** | **1** |

The roadmap moves from fundamental combinational circuits toward arithmetic datapaths, sequential logic, counters, finite-state machines, interfaces, FIFOs, arbitration, and integrated designs. Individual project titles and specifications follow the challenge workbook.

## Project Index

### Beginner — Projects 01–20

| No. | Project | Description | RTL / Testbench | Status |
|---:|---|---|---|---|
| 01 | [2:1 Multiplexer](./50_RTL_Designs/01_2to1_mux/readme.md) | Selects one of two 1-bit inputs using a select signal | [RTL](./50_RTL_Designs/01_2to1_mux/mux_2to1.v) · [Testbench](./50_RTL_Designs/01_2to1_mux/tb_mux_2to1.v) | In progress |
| 02 | [8-Bit Even Parity Generator and Checker](./50_RTL_Designs/02_Parity_Gen_Chk/readme.md) | Generates even parity and detects odd-parity received words | [Generator](./50_RTL_Designs/02_Parity_Gen_Chk/parity_gen.v) · [Checker](./50_RTL_Designs/02_Parity_Gen_Chk/parity_chk.v) · [Testbench](./50_RTL_Designs/02_Parity_Gen_Chk/tb_parity_gen_chk.v) | Verified |

Project status is based on the implementation and verification evidence available in the repository. A project is not marked complete merely because its RTL compiles or a waveform is generated.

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

## Running Simulations

Run each project from its own directory and follow its project README.

### Project 01 — 2:1 Multiplexer

```bash
cd 50_RTL_Designs/01_2to1_mux

iverilog -g2001 -Wall -o sim.out mux_2to1.v tb_mux_2to1.v
vvp sim.out
gtkwave 2to1mux.vcd
```

### Project 02 — Parity Generator and Checker

The RTL is Verilog-2001. The testbench uses the SystemVerilog `$countones` function, so compile with SystemVerilog enabled.

```bash
cd 50_RTL_Designs/02_Parity_Gen_Chk

iverilog -g2012 -Wall -o sim.out parity_gen.v parity_chk.v tb_parity_gen_chk.v
vvp sim.out
gtkwave parity.vcd
```

## Repository Structure

Current tracked layout:

```text
50-RTL-Design-Challenges/
├── 50_RTL_Designs/
│   ├── 01_2to1_mux/
│   │   ├── images/
│   │   ├── mux_2to1.v
│   │   ├── tb_mux_2to1.v
│   │   └── readme.md
│   └── 02_Parity_Gen_Chk/
│       ├── images/
│       ├── parity_gen.v
│       ├── parity_chk.v
│       ├── tb_parity_gen_chk.v
│       └── readme.md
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

As more challenges are implemented, add each project under `50_RTL_Designs/` with its RTL, testbench, project README, and selected verification evidence.

## Verification Criteria

Before marking a challenge complete, check that:

- [ ] The implementation follows the project specification.
- [ ] The RTL is synthesizable and uses the required Verilog version.
- [ ] The testbench covers required operating conditions and relevant corner cases.
- [ ] Expected results are calculated independently of the DUT.
- [ ] The testbench automatically reports PASS/FAIL and an error count.
- [ ] Compilation completes without unresolved modules or port mismatches.
- [ ] Simulation completes and the results are reviewed.
- [ ] GTKWave inspection confirms expected signal behavior and timing.
- [ ] A deliberate faulty-DUT test demonstrates that the checker can detect an error, where applicable.
- [ ] Debug findings, test coverage, and known limitations are documented.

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
