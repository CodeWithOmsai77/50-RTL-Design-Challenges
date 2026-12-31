# 50 RTL Design Challenges

<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog%20%7C%20SystemVerilog-FF4B4B?style=flat-square" alt="Verilog and SystemVerilog RTL" />
  <img src="https://img.shields.io/badge/Verification-Self--checking%20Testbenches-2563EB?style=flat-square" alt="Self-checking testbenches" />
  <img src="https://img.shields.io/badge/Simulation-Icarus%20Verilog%20%7C%20VVP-2563EB?style=flat-square" alt="Icarus Verilog and VVP" />
  <img src="https://img.shields.io/badge/Waveforms-GTKWave-orange?style=flat-square" alt="GTKWave" />
  <img src="https://img.shields.io/badge/Lint-Verilator-16A34A?style=flat-square" alt="Verilator" />
  <img src="https://img.shields.io/badge/Environment-Linux%20%7C%20WSL2-0EA5E9?style=flat-square" alt="Linux and WSL2" />
  <img src="https://img.shields.io/badge/Focus-RTL%20Design%20%26%20Verification-7C3AED?style=flat-square" alt="RTL design and verification" />
</p>

A hands-on collection of **50 RTL design challenges**, covering synthesizable Verilog/SystemVerilog, self-checking testbenches, simulation, and waveform verification.

## Challenge Roadmap

**Beginner:** 01–20 · **Intermediate:** 21–40 · **Advanced:** 41–50

**17/50 project folders implemented** (Projects 01–17). This counts committed RTL/testbench folders, **not 17 independently verified designs**. The [progress tracker](./docs/PROGRESS.md) distinguishes reviewed, tested, and in-progress work.

## Interactive Waveform Viewer

**[Open Interactive Waveform Viewer](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/)**

Inspect committed `.vcd` waveforms in a browser without downloading GTKWave. The viewer discovers available trace files from the project folders; it **does not simulate RTL or prove functional correctness**. [How it works](./docs/waveform-viewer/README.md).

## Project Index

### Beginner — Projects 01–20

| No. | Project | Link | No. | Project | Link |
|---:|---|:---:|---:|---|:---:|
| 01 | 2:1 MUX | [Open](./50_RTL_Designs/01_2to1_mux/readme.md) | 11 | 4-Bit Ripple-Carry Adder | [Open](./50_RTL_Designs/11_4Bit_Ripple_Carry_Adder/readme.md) |
| 02 | 8-Bit Parity Gen/Checker | [Open](./50_RTL_Designs/02_Parity_Gen_Chk/readme.md) | 12 | 4-Bit Magnitude Comparator | [Open](./50_RTL_Designs/12_4Bit_Magnitude_Comparator/readme.md) |
| 03 | Boolean Minimization | [Open](./50_RTL_Designs/03_Boolean_Min_Func4/readme.md) | 13 | N-Bit Adder/Subtractor + Overflow | [Open](./50_RTL_Designs/13_Parameterized_NBit_Adder_Subtractor_with_Signed_Overflow/readme.md) |
| 04 | 1:4 DEMUX | [Open](./50_RTL_Designs/04_1to4_Demultiplexer/readme.md) | 14 | 4-Bit Combinational ALU | [Open](./50_RTL_Designs/14_4Bit_Combinational_ALU) |
| 05 | Parameterized 4:1 MUX | [Open](./50_RTL_Designs/05_Parameterized_4to1_Multiplexer/readme.md) | 15 | Level-Sensitive D Latch | [Open](./50_RTL_Designs/15_Level_Sensitive_D_Latch) |
| 06 | 2:4 Decoder with Enable | [Open](./50_RTL_Designs/06_Decoder_2to4_With_Active_High_Enable/readme.md) | 16 | DFF with Asynchronous Reset | [Open](./50_RTL_Designs/16_D_Flip_Flop_with_Asynchronous_Reset) |
| 07 | 8:3 Encoder + Invalid Flag | [Open](./50_RTL_Designs/07_Encoder_8to3_with_Invalid_Input_Flag/readme.md) | 17 | Synchronous vs Asynchronous Reset | [Open](./50_RTL_Designs/17_Synchronous_vs_Asynchronous_Reset_Comparison/readme.md) |
| 08 | 8:3 Priority Encoder + Valid | [Open](./50_RTL_Designs/08_Encoder_8to3_with_Valid_Output/readme.md) | 18 | Not added | — |
| 09 | Half Adder | [Open](./50_RTL_Designs/09_Half_Adder/readme.md) | 19 | Not added | — |
| 10 | Full Adder (Two HAs) | [Open](./50_RTL_Designs/10_Full_Adder_From_Two_Half_Adder/readme.md) | 20 | Not added | — |

**Projects 18–20:** Remaining beginner challenges. After Project 20, the plan is to pause for deeper digital-electronics, timing, and SystemVerilog study before starting Project 21. **Intermediate (21–40)** and **Advanced (41–50)** remain planned.

Detailed descriptions, specifications, RTL, testbenches, and waveforms are kept in each project's linked README. Project verification status is tracked separately in [docs/PROGRESS.md](./docs/PROGRESS.md); compilation alone does not establish functional correctness.

---

## RTL Design and Verification Workflow

Each challenge follows this engineering workflow:

1. **Specification analysis** — identify required behavior, interfaces, constraints, and assumptions.
2. **Architecture** — determine the hardware structure before writing RTL.
3. **Logic derivation** — prepare truth tables, Boolean equations, state diagrams, or timing expectations as applicable.
4. **RTL implementation** — write synthesizable Verilog/SystemVerilog as appropriate and keep simulation-only code out of the design.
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
| Verilog | Synthesizable RTL design (current project sources use `.v`) |
| SystemVerilog (IEEE 1800) | Extended RTL/testbench features supported by the simulator |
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
│   ├── 13_Parameterized_NBit_Adder_Subtractor_with_Signed_Overflow/
│   ├── 14_4Bit_Combinational_ALU/
│   ├── 15_Level_Sensitive_D_Latch/
│   ├── 16_D_Flip_Flop_with_Asynchronous_Reset/
│   └── 17_Synchronous_vs_Asynchronous_Reset_Comparison/
├── 50 Designs Workbook/
│   └── 50_RTL_Design_Challenges.pdf
├── challenges/
│   └── README.md
├── docs/
│   ├── COMMIT_GUIDELINES.md
│   ├── LEARNING_GOALS.md
│   ├── PROGRESS.md
│   ├── PROJECT_TEMPLATE.md
│   ├── TOOL_COMMANDS.md
│   ├── VERIFICATION_CHECKLIST.md
│   ├── WORKFLOW.md
│   └── waveform-viewer/
│       ├── README.md
│       ├── index.html
│       └── alu.vcd
├── .gitignore
├── LICENSE
└── README.md
```

Each committed challenge folder includes RTL (`.v`), a testbench, project notes (`readme.md`), and, where available, a VCD waveform, GTKWave session (`.gtkw`), and screenshots. The browser viewer is hosted from `docs/waveform-viewer/`.

## Verification Criteria

Before marking a challenge complete, check that:

- The implementation follows the project specification.
- The RTL is synthesizable and uses the selected Verilog/SystemVerilog language standard.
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

- [Interactive VCD waveform viewer](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/)
- [50 RTL design challenges workbook](./50%20Designs%20Workbook/50_RTL_Design_Challenges.pdf)
- [RTL challenge workflow](./docs/WORKFLOW.md)
- [Verification checklist](./docs/VERIFICATION_CHECKLIST.md)
- [Tool commands](./docs/TOOL_COMMANDS.md)
- [Commit guidelines](./docs/COMMIT_GUIDELINES.md)
- [Project documentation template](./docs/PROJECT_TEMPLATE.md)

## Learning Objective

The goal is to develop the ability to take an unfamiliar hardware specification, derive an implementation, write synthesizable RTL, construct an independent testbench, debug failures, and explain design and verification decisions without relying on a pre-written solution.

> Understand the specification. Derive the logic. Write the RTL. Verify the behavior. Debug with evidence.


---

## Makefile — Run Any RTL Project

The [root Makefile](./Makefile) provides a reusable interface for compiling, simulating, linting and viewing waveforms. You normally **do not need to update the Makefile for Project 18 or later**, provided new projects use the standard folder and testbench naming conventions.

Run the commands from the **repository root**:

~~~bash
cd ~/vlsi_workspace/50_RTL_Design_Challenge
git pull --ff-only origin main

make list
make compile PROJECT=17
make test PROJECT=17
make wave PROJECT=17
make lint PROJECT=17
make clean PROJECT=17
~~~

| Command | Action |
|---|---|
| `make list` | List available project directories |
| `make compile PROJECT=17` | Compile RTL and testbench with Icarus Verilog |
| `make test PROJECT=17` | Compile, simulate, save output log, and check common FAIL markers |
| `make wave PROJECT=17` | Open generated VCD in Surfer; run `make test` first |
| `make lint PROJECT=17` | Lint the RTL with Verilator |
| `make clean PROJECT=17` | Delete generated build files for that project only |

Replace `17` with another implemented project number (e.g. `PROJECT=18` when Project 18 is added). Short numbers like `PROJECT=1` are also supported.

You may run the Makefile from **another folder** with `-C`:

~~~bash
make -C ~/vlsi_workspace/50_RTL_Design_Challenge test PROJECT=17
~~~

### Protecting existing files

- Simulation products are written to `.build/<project-number>/`, **not into your existing project directories**. Project 17, for example, creates `.build/17/sim.out`, `.build/17/run.log` and a generated `.vcd`.
- `make clean PROJECT=17` removes **only** `.build/17/`. Existing source code, committed VCD files and GTKWave layouts are unchanged.
- The [interactive waveform viewer](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/) reads **committed VCD files from `50_RTL_Designs/<project-folder>/`**, not local `.build/` outputs. To publish a new waveform, copy its generated VCD into the corresponding project directory and explicitly commit it with `git add -f` because `*.vcd` is ignored by `.gitignore`.
- Surfer layout files (`.surf.ron`) and GTKWave layouts (`.gtkw`) are optional; the browser viewer reads the waveform data from `.vcd`.
- The Makefile checks common failure messages, **but absence of a FAIL string does not prove verification passed**. Review each testbench's summary and corner-case coverage.

