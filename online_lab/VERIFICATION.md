# Functional verification record

All seven independent `design.sv` / `testbench.sv` pairs were compiled with **Icarus Verilog 12.0 (stable)** using `-g2012 -Wall -s tb` and executed with `vvp`. Each produced its expected final PASS message and a nonempty `dump.vcd` waveform.

| Activity | Checks | Coverage |
|---|---:|---|
| AND gate | 4 | All binary input pairs |
| Full adder | 8 | All binary input triples |
| Counter | 20 | Initial asynchronous reset, 17 counting edges including wraparound, a second asynchronous reset, and restart |
| Half adder | 4 | All binary input pairs |
| Ripple-carry adder | 512 | All 4-bit A/B values and both carry-in values |
| Multiplier | 256 | All 4-bit A/B values |
| Starter ALU | 2048 | All 4-bit A/B values and all eight opcodes, including the specified zero result for reserved opcodes |
| **Total** | **2852** | **2832 exhaustive combinational cases and 20 directed counter checks** |

The extension designs retain the existing circuits in `verilog/`. Helper modules are included in each activity's `design.sv` so it can be copied independently. The ALU retains ADD, SUB, AND, and OR; its subtraction `carry` output means borrow. Reserved opcodes are exercises, not newly implemented operations.

The benches compare arithmetic outputs against widened arithmetic references, check logic outputs directly, and use `!==` so unexpected X/Z values fail. Counter checks sample after state updates and include reset changes away from a clock edge. These are functional RTL checks; the testbench waits and waveforms do not measure FPGA propagation delay or validate a physical board.

## Reproduce

Install Python 3 and Icarus Verilog, then run from the repository root:

```sh
python3 scripts/run_simulations.py --all
```

The runner writes logs and waveforms under `build/<activity>/` and a machine-readable `build/simulation_results.json`. That JSON describes the most recent invocation; a single-activity run replaces the report with that activity's result.

The runner requires a successful compile and simulation, the exact final PASS line, and a nonempty waveform. A failed assertion exits simulation with `$fatal(1, ...)`. Each tool invocation has a 30-second timeout. Deliberate full-adder carry and synchronous-counter-reset mutations were also checked to confirm that the corresponding benches reject them.

Browser instructions follow the [official EDA Playground quick start](https://eda-playground.readthedocs.io/en/latest/quick-start.html). The recorded simulations were run locally, not in a saved EDA Playground session.
