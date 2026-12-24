# 2-to-1 Multiplexer (2:1 MUX) RTL Design

**[View Interactive Waveform — Project 01](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/?project=01)**

A 2-to-1 multiplexer selects one of two input lines and forwards the selected input to a single output line based on the value of a selection signal (`sel`).

---

## 📌 Truth Table

| `sel` | Output (`y`) |
| :---: | :----------: |
|   0   |     `a`      |
|   1   |     `b`      |

---

---

## 📊 Simulation Results & Waveforms

### 1. Terminal / Simulation Output
<p align="center">
  <img src="images/Screenshot%202026-12-06%20111305.png" alt="Simulation Terminal Output" width="850">
</p>

### 2. GTKWave Timing Diagram
<p align="center">
  <img src="images/Screenshot%202026-12-06%20113224.png" alt="GTKWave Waveform" width="850">
</p>

## 📁 Repository Structure

```text
01_2to1_mux/
├── mux_2to1.v                 # RTL implementation
├── tb_mux_2to1.v              # Testbench
├── mux_sim                    # Simulation executable / compile output
├── 2to1mux.vcd                # Value Change Dump waveform file
├── sim.out                    # Simulation log / output
├── images/                    # Output & waveform screenshots
│   ├── Screenshot 2026-12-06 111305.png
│   └── Screenshot 2026-12-06 113224.png
└── readme.md
