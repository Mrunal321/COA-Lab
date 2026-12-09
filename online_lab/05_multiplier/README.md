# 4-bit multiplier

Multiply two unsigned four-bit numbers into an eight-bit `product`.

## Files to use

| EDA Playground editor | File |
|---|---|
| Right: circuit | [design.sv](design.sv) |
| Left: testbench | [testbench.sv](testbench.sv) |

Choose **SystemVerilog/Verilog**, **Icarus Verilog**, and compile option `-g2012`. Enable **Open EPWave after run**. Replace both editors and run this activity by itself; the simulation top is `tb`. [Full browser instructions](../README.md#run-in-eda-playground).

## Expected behavior

| a | b | product |
|---|---|---|
| 0 | 15 | 0 |
| 3 | 5 | 15 |
| 15 | 15 | 225 |

The original design uses `assign product = a * b`. All 256 unsigned input pairs are checked. The eight-bit result prevents truncating 15 x 15.

Successful final log message:

```text
PASS: all 256 multiplier cases.
```

The supplied testbench checks outputs with `!==`, so an unexpected X or Z fails instead of being silently accepted. It writes `dump.vcd`. In EPWave, select **Get Signals** and add `a`, `b`, `product`. Start with **Zoom Fit**; zoom into individual cases to read values. Testbench `#10` waits space out cases and are not physical propagation-delay measurements.

## Run locally

From the repository root:

```bash
python3 scripts/run_simulations.py --activity multiplier
```

The log and waveform are written to `build/multiplier/`. No local tools are needed for the browser workflow.
