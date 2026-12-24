# Shared Interactive Waveform Viewer

**[Open the Waveform Viewer](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/)**

This is a single browser-based VCD viewer for the RTL challenges. It automatically discovers uploaded `.vcd` files in `50_RTL_Designs/<project-folder>/` and adds them to the project selector. No per-project HTML/JavaScript modifications are required.

## How to add a waveform for another project

1. Create/run a testbench with `$dumpfile("my_waveform.vcd");` and `$dumpvars(0, tb_module_name);`.
2. In GTKWave, optionally arrange the signals and save `my_waveform.gtkw` in the same project folder.
3. Commit **the generated `.vcd` file** along with the optional `.gtkw` and your RTL/testbench.
4. Open the shared viewer and refresh the page. Use the **Project** selector to choose the VCD.

The viewer scans the public repository for files matching:

```text
50_RTL_Designs/<project-folder>/<waveform-file>.vcd
```

If a project has multiple VCD files, each file will be a selectable entry.

**A `.gtkw` file is not enough:** it contains GTKWave configuration (signals, colors, zoom), not waveform data. The browser viewer reads `.vcd` files directly; it discovers and displays signals from them. The existing ALU `.gtkw` remains useful for the desktop GTKWave application, but the browser viewer does not import its configuration.

## Features

- Automatically discovers project VCD files through GitHub's public repository tree API.
- Displays the selected project's waveform data in a browser.
- Shows available signals and lets visitors select which signals to plot.
- Supports binary, hexadecimal and decimal bus labels.
- Time cursor with values at selected time.
- Zoom, draggable horizontal waveform, navigation buttons and timeline slider.
- Detects `expected_*` signals and compares them with matching actual signals at the cursor.
- Allows loading a local VCD as an alternative to repository data.

These are trace-inspection features, **not** a replacement for RTL simulation, proper self-checking testbenches, assertions, or verification coverage.

## Architecture

- [`index.html`](index.html): shared standalone viewer.
- [`alu.vcd`](alu.vcd): compatibility copy of Project 14 waveform in the GitHub Pages published folder.
- Other project waveforms are fetched from their committed GitHub VCD files using the raw public file URL.

GitHub Pages is configured to publish from the repository's `main /docs` folder. GitHub Pages does not render VCD files as an interactive waveform by itself: the viewer application renders the trace.

## Practical limits

- Committing VCDs may increase Git repository size. Prefer compact, representative waveform traces for very long simulations. For combinational exhaustive tests, including the complete file can be useful if reasonably sized.
- Large VCDs require browser memory and may render slowly; this first version is intended for small/medium educational traces.
- GitHub public API rate limits or raw-file availability can temporarily affect automatic discovery/loading. The **Open local VCD** control remains available.
- The viewer does not execute Verilog and does not execute the `.gtkw` file.
- If the file is ignored by `.gitignore`, it will not appear in the published repository until explicitly staged.

## Recommended project README link

```markdown
[Explore Interactive Waveform](https://codewithomsai77.github.io/50-RTL-Design-Challenges/waveform-viewer/)
```

Use the **Project** selector on the page to choose the right simulation.
