# Browser-ready Verilog / SystemVerilog lab

Each activity has a complete **design.sv + testbench.sv** pair. Start with the AND gate, then the full adder and counter for the two-hour FDP session. Half adder, ripple-carry adder, multiplier, and ALU are also ready to run. Each folder has a short explanation and expected output.

[Participant handout](../handout/FDP_Online_Verilog_Lab.pdf) · [Instructor guide](INSTRUCTOR_GUIDE.md) · [Verification record](VERIFICATION.md)

## Run in EDA Playground

1. Open <https://www.edaplayground.com/> and log in before the session.
2. Select **SystemVerilog/Verilog** under **Testbench + Design** and **Icarus Verilog** under **Tools & Simulators**. Use the available version and set **Compile Options** to `-g2012`.
3. Pick one activity below. Copy its **complete `design.sv`** into the **right Design editor**. Copy its **complete `testbench.sv`** into the **left Testbench editor**. On GitHub, **Raw** shows a plain-text file that is easy to copy.
4. Run only that pair. Every testbench has the top module name `tb`; set the simulation top to `tb` if the chosen tool asks for it.
5. Enable **Open EPWave after run**, allow pop-ups, and click **Run**.
6. Read the **Log** first. The final `PASS` message means that the specified checks completed. A waveform by itself does not prove the outputs are correct.
7. In EPWave, click **Get Signals**, select signals under `tb` and `dut`, then **Append** them. Use **Zoom Fit**, then zoom into a few cases. Unsigned or hexadecimal radix helps with buses.
8. Save a separate playground for each activity. Replace **both** editors before moving to another activity.

No local Vivado installation or FPGA board is needed. These are functional RTL simulations, not measurements of physical FPGA timing.

## Files for every activity

| Activity | Circuit → right editor | Testbench → left editor | Expected final log |
|---|---|---|---|
| [AND gate](00_and_gate/) | [design.sv](00_and_gate/design.sv) | [testbench.sv](00_and_gate/testbench.sv) | `PASS: all 4 AND-gate cases.` |
| [Full adder](01_full_adder/) | [design.sv](01_full_adder/design.sv) | [testbench.sv](01_full_adder/testbench.sv) | `PASS: all 8 full-adder cases.` |
| [4-bit counter](02_counter/) | [design.sv](02_counter/design.sv) | [testbench.sv](02_counter/testbench.sv) | `PASS: reset, count, wraparound and restart.` |
| [Half adder](03_half_adder/) | [design.sv](03_half_adder/design.sv) | [testbench.sv](03_half_adder/testbench.sv) | `PASS: all 4 half-adder cases.` |
| [4-bit ripple-carry adder](04_ripple_carry_adder/) | [design.sv](04_ripple_carry_adder/design.sv) | [testbench.sv](04_ripple_carry_adder/testbench.sv) | `PASS: all 512 ripple-carry-adder cases.` |
| [4-bit multiplier](05_multiplier/) | [design.sv](05_multiplier/design.sv) | [testbench.sv](05_multiplier/testbench.sv) | `PASS: all 256 multiplier cases.` |
| [4-bit starter ALU](06_alu/) | [design.sv](06_alu/design.sv) | [testbench.sv](06_alu/testbench.sv) | `PASS: all 2048 ALU cases (including reserved opcodes).` |

Folders are independent. The ripple-carry design already contains its full-adder module. The ALU design already contains its helper module. Do not paste a testbench into `design.sv`, mix activities, or add duplicate helper modules.

## What does .sv mean?

`.v` conventionally identifies Verilog; `.sv` identifies SystemVerilog. EDA Playground provides `design.sv` and `testbench.sv` panes. The supplied beginner circuits use Verilog-compatible syntax that also compiles as SystemVerilog with `-g2012`. You do not need to replace every `wire` or `reg` with `logic` to use these files.

The **design** describes the circuit. Its **testbench** is a separate module that supplies inputs, compares the observed outputs to expected results, and calls `$finish`. Simulation-only code such as `$dumpvars` and `$fatal` belongs in the testbench.

## Troubleshooting

| Symptom | What to check |
|---|---|
| “Unknown module” / missing `dut` | Replace both editors with the matching pair; include the entire design file |
| “Module already declared” / duplicate `tb` | Clear old code; do not combine activity folders or paste helper modules twice |
| `FAIL` or `$fatal` in the Log | Read the reported inputs, actual value, and expected value; the checker has found a mismatch |
| No waveform window | Resolve compilation/test failures first, enable EPWave, and allow pop-ups |
| Empty waveform | The bench must run and write `dump.vcd`; use Get Signals to add signals |
| No final PASS / simulation keeps running | Use the matching testbench and its `$finish`; the counter also has a timeout watchdog |
| Unexpected ALU subtraction flag | `carry` means **borrow** during SUB; read the ALU activity's opcode table |
| New ALU opcode makes the old test fail | Update the reference case for that reserved opcode when implementing the exercise |

## Optional local checks

With Python 3 and Icarus Verilog installed, from the repository root:

```bash
python3 scripts/run_simulations.py --all
python3 scripts/run_simulations.py --activity counter
```

The runner selects one design/testbench pair at a time. Results are kept in `build/<activity>/` so waveform files cannot overwrite another exercise's output. `build/simulation_results.json` records the latest invocation.

## Rebuild the workshop PDF and download pack

The LaTeX handout imports the six core `.sv` files directly, keeping those code listings synchronized. It links to the ready-to-run extension pairs.

```bash
latexmk -pdf -interaction=nonstopmode -halt-on-error -cd handout/FDP_Online_Verilog_Lab.tex
python3 scripts/build_lab_pack.py
```

Official browser/waveform reference: [EDA Playground Quick Start](https://eda-playground.readthedocs.io/en/latest/quick-start.html).
