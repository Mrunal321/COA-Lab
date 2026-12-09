# COA Lab Work

Beginner digital-design exercises with a circuit, a **separate testbench**, and instructions for checking the result. Start in [online_lab/](online_lab/) to run the examples in EDA Playground without installing Vivado.

## Start here: design.sv and testbench.sv

Every browser activity provides these two files:

| File | What it does | EDA Playground editor |
|---|---|---|
| `design.sv` | Describes the circuit | Right: **Design** |
| `testbench.sv` | Applies inputs, checks outputs, and records waveforms | Left: **Testbench** |

Select **SystemVerilog/Verilog** and **Icarus Verilog**, set compile options to `-g2012`, and run **one row below at a time**. The simulation top is `tb`. Replace both editors when changing activities. Enable **Open EPWave after run** to view `dump.vcd`. [Step-by-step setup and troubleshooting](online_lab/README.md).

The `.sv` extension is the browser's SystemVerilog filename. These examples use simple Verilog-compatible constructs such as `wire`, `reg`, and `assign`; they are also valid in SystemVerilog mode. Renaming a circuit file does not create a testbench: copy both supplied files.

## Ready-to-run activities

Click a circuit name for its explanation, expected results, and waveform signals. The two file links go directly to the code to copy.

| Circuit | Right editor: circuit | Left editor: testbench | What is checked |
|---|---|---|---|
| [AND gate](online_lab/00_and_gate/) | [design.sv](online_lab/00_and_gate/design.sv) | [testbench.sv](online_lab/00_and_gate/testbench.sv) | All 4 inputs |
| [Half adder](online_lab/03_half_adder/) | [design.sv](online_lab/03_half_adder/design.sv) | [testbench.sv](online_lab/03_half_adder/testbench.sv) | All 4 inputs |
| [Full adder](online_lab/01_full_adder/) | [design.sv](online_lab/01_full_adder/design.sv) | [testbench.sv](online_lab/01_full_adder/testbench.sv) | All 8 inputs |
| [4-bit counter](online_lab/02_counter/) | [design.sv](online_lab/02_counter/design.sv) | [testbench.sv](online_lab/02_counter/testbench.sv) | Reset, count, wraparound, restart: 20 checks |
| [4-bit ripple-carry adder](online_lab/04_ripple_carry_adder/) | [design.sv](online_lab/04_ripple_carry_adder/design.sv) | [testbench.sv](online_lab/04_ripple_carry_adder/testbench.sv) | All 512 inputs |
| [4-bit multiplier](online_lab/05_multiplier/) | [design.sv](online_lab/05_multiplier/design.sv) | [testbench.sv](online_lab/05_multiplier/testbench.sv) | All 256 inputs |
| [4-bit starter ALU](online_lab/06_alu/) | [design.sv](online_lab/06_alu/design.sv) | [testbench.sv](online_lab/06_alu/testbench.sv) | All 2048 input/opcode combinations, including reserved starter behavior |

Each testbench stops on a mismatch and prints a final `PASS` message only after its checks complete. Each activity saves a waveform. The ripple-carry adder's `design.sv` already includes its full-adder dependency; no extra browser file is needed.

The ALU implements **ADD, SUB, AND, and OR**. During SUB, the output named `carry` reports **borrow** (`a < b`). Opcodes `100`–`111` are reserved student exercises and currently return zero; they are not four additional implemented operations.

## FDP workshop materials

Use [FDP_Online_Verilog_Lab.pdf](handout/FDP_Online_Verilog_Lab.pdf) for the two-hour in-person workshop: browser setup, full adder, counter, functional verification, waveform reading, and debugging. The [instructor guide](online_lab/INSTRUCTOR_GUIDE.md) gives timing, discussion prompts, and deliberate-bug exercises. The [complete lab pack](handout/FDP_Online_Lab_Pack.zip) contains the PDF, editable LaTeX, all seven activity pairs, and teaching notes.

## Run all checks locally

The browser workflow needs no local tools. For local verification, install Python 3 and Icarus Verilog (`iverilog` and `vvp`), then run from the repository root:

```bash
python3 scripts/run_simulations.py --all
```

To list activities or run one:

```bash
python3 scripts/run_simulations.py --list
python3 scripts/run_simulations.py --activity full_adder
```

Logs, `.vvp` executables, and `dump.vcd` waveforms go into separate `build/<activity>/` folders. The runner returns a nonzero status on compilation errors, test failures, missing PASS messages, missing waveforms, or timeouts. [Verification details](online_lab/VERIFICATION.md).

## Original Verilog and Vivado materials

The original files are retained under [verilog/](verilog/). Their testbenches **do exist**: look for `tb_*.v` alongside each circuit. Those original benches are simple stimulus examples; the browser-ready copies above add explicit checks and waveform capture.

[**Vivado Lab 2**](vivado_lab_02/) provides a 4-bit ripple-carry-adder project, a self-checking testbench in `sim/`, Basys 3 constraints, Tcl scripts, and a student handout. Use that folder for synthesis, implementation, and post-implementation timing simulation. Do not add every repository `.v` and `.sv` file to one project: independent exercises reuse module names.

| Folder | Contents |
|---|---|
| `online_lab/` | Complete `.sv` pairs, per-circuit explanations, browser instructions |
| `scripts/` | Local simulation runner and lab-pack builder |
| `handout/` | Original and FDP PDFs with editable LaTeX |
| `verilog/` | Original half/full adder, ripple-carry adder, multiplier, ALU and `tb_*.v` files |
| `vivado_lab_02/` | Separate FPGA implementation lab |
| `demo/` | Original arithmetic demonstration flow |
