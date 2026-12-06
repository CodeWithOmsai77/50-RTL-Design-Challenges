# 50 RTL Design Challenges

<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog--2001-FF4B4B?style=flat-square" alt="Verilog-2001" />
  <img src="https://img.shields.io/badge/Simulation-Icarus%20Verilog%20%7C%20VVP-2563EB?style=flat-square" alt="Icarus Verilog and VVP" />
  <img src="https://img.shields.io/badge/Waveforms-GTKWave-orange?style=flat-square" alt="GTKWave" />
  <img src="https://img.shields.io/badge/Lint-Verilator-16A34A?style=flat-square" alt="Verilator" />
  <img src="https://img.shields.io/badge/Environment-Linux%20%7C%20WSL2-0EA5E9?style=flat-square" alt="Linux and WSL2" />
  <img src="https://img.shields.io/badge/Focus-RTL%20Design%20%26%20Verification-7C3AED?style=flat-square" alt="RTL design and verification" />
</p>

A structured, hands-on journey through **50 RTL design challenges**, progressing from beginner-level combinational logic to advanced sequential systems and integrated hardware blocks.

The repository documents the process of translating hardware specifications into synthesizable Verilog-2001, developing independent self-checking testbenches, running simulations, inspecting waveforms, debugging failures, and recording verification evidence.

The challenge sequence is followed in the order defined by the project workbook. Implementations are developed incrementally; a project is marked complete only after its design, verification, and results have been reviewed.

**[Open the GitHub repository](https://github.com/CodeWithOmsai77/50-RTL-Design-Challenges)**

---

## Challenge Roadmap

The 50 challenges are organized into three learning levels.

| Level | Project Range | Number of Projects | Verified Complete |
|---|---:|---:|---:|
| Beginner | 01–20 | 20 | 0 |
| Intermediate | 21–40 | 20 | 0 |
| Advanced | 41–50 | 10 | 0 |
| **Total** | **01–50** | **50** | **0** |

The roadmap moves from fundamental combinational circuits toward arithmetic datapaths, sequential logic, counters, finite-state machines, interfaces, FIFOs, arbitration, and integrated designs. Individual project titles and specifications are maintained according to the workbook.

## Project Index

### 01. Combinational Logic

| Project | Description | RTL | Testbench |
|---|---|---|---|
| 01 — 2:1 Multiplexer | Selects one of two 1-bit data inputs using a select signal | [mux_2to1.v](./01_2to1_mux/mux_2to1.v) | [tb_mux_2to1.v](./01_2to1_mux/tb_mux_2to1.v) |

**Project 01 status:** In progress. The current testbench applies all eight binary input combinations. Self-checking PASS/FAIL verification and final functional review are still required before the project can be marked complete.

Further project entries will be added here as the corresponding challenges are implemented and reviewed. The project count will not be treated as completion evidence by itself.

---

## RTL Design and Verification Workflow

Each challenge follows the same engineering workflow:

1. **Specification analysis** — identify the required behavior, interface, constraints, and assumptions.
2. **Architecture** — determine the hardware structure before writing RTL.
3. **Logic derivation** — prepare truth tables, Boolean equations, state diagrams, or timing expectations as applicable.
4. **RTL implementation** — write synthesizable Verilog-2001 and keep simulation-only code out of the design.
5. **Testbench development** — create an independent self-checking testbench with expected results derived separately from the DUT.
6. **Compilation** — compile using Icarus Verilog.
7. **Simulation** — run the compiled simulation using VVP and review PASS/FAIL results.
8. **Waveform analysis** — inspect signal transitions and timing in GTKWave.
9. **Debugging** — identify the root cause of failures, correct the design, and rerun verification.
10. **Documentation** — record test scenarios, results, limitations, and relevant waveform evidence.

A successful compilation or generated VCD file does not, by itself, demonstrate functional correctness.

## Tools and Environment

| Tool | Purpose |
|---|---|
| Verilog-2001 | RTL design and testbench language |
| Icarus Verilog | RTL and testbench compilation |
| VVP | Simulation execution |
| GTKWave | VCD waveform inspection |
| Verilator | Optional linting and additional RTL checks |
| Linux / WSL2 | Development environment |
| Git and GitHub | Version control and project documentation |

## Running Project 01

Run the following commands from the repository root:

```bash
cd 01_2to1_mux

# Compile RTL and testbench
iverilog -g2001 -Wall -o sim.out mux_2to1.v tb_mux_2to1.v

# Run simulation
vvp sim.out

# Open the generated waveform
gtkwave 2to1mux.vcd
```

The commands and filenames may differ between projects. Use each project's own source files and instructions.

## Repository Structure

Current repository layout:

```text
50-RTL-Design-Challenges/
├── 01_2to1_mux/
│   ├── mux_2to1.v
│   ├── tb_mux_2to1.v
│   └── 2to1mux.vcd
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

As the challenge set grows, each project will have a clearly separated location for synthesizable RTL, testbench code, project notes, and intentionally retained verification evidence. See [challenges/README.md](./challenges/README.md) for the proposed per-project organization.

## Verification Criteria

A project is not considered complete merely because the RTL compiles or produces a waveform. Before marking a challenge complete, check that:

- [ ] The implementation follows the project specification.
- [ ] The RTL is synthesizable and uses the required Verilog version.
- [ ] The testbench drives all required inputs and relevant operating conditions.
- [ ] Expected results are calculated independently of the DUT.
- [ ] Boundary cases and specified corner cases are covered.
- [ ] The testbench automatically reports PASS/FAIL and an error count.
- [ ] Compilation completes without unresolved modules or port mismatches.
- [ ] Simulation completes and the results are reviewed.
- [ ] GTKWave inspection confirms the expected signal behavior and timing.
- [ ] A deliberate faulty-DUT test demonstrates that the checker can detect an error.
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

The goal is to develop the ability to take an unfamiliar hardware specification, derive an implementation, write synthesizable RTL, construct an independent testbench, debug failures, and explain the design and verification decisions without relying on a pre-written solution.

> Understand the specification. Derive the logic. Write the RTL. Verify the behavior. Debug with evidence.
