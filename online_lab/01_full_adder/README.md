# Full adder

Add one-bit inputs `a`, `b`, and carry-in `cin`. The two-bit answer is `{cout, sum}`.

## Files to use

| EDA Playground editor | File |
|---|---|
| Right: circuit | [design.sv](design.sv) |
| Left: testbench | [testbench.sv](testbench.sv) |

Choose **SystemVerilog/Verilog**, **Icarus Verilog**, and compile option `-g2012`. Enable **Open EPWave after run**. Replace both editors and run this activity by itself; the simulation top is `tb`. [Full browser instructions](../README.md#run-in-eda-playground).

## Expected behavior

| a | b | cin | cout | sum |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 1 |
| 0 | 1 | 0 | 0 | 1 |
| 0 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 | 1 |
| 1 | 0 | 1 | 1 | 0 |
| 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 1 |

The circuit uses the original sum-of-products equations. The testbench applies all eight input combinations directly and checks the expected two-bit result. Try the deliberate carry bug in the instructor guide.

Successful final log message:

```text
PASS: all 8 full-adder cases.
```

The supplied testbench checks outputs with `!==`, so an unexpected X or Z fails instead of being silently accepted. It writes `dump.vcd`. In EPWave, select **Get Signals** and add `a`, `b`, `cin`, `sum`, `cout`. Start with **Zoom Fit**; zoom into individual cases to read values. Testbench `#10` waits space out cases and are not physical propagation-delay measurements.

## Run locally

From the repository root:

```bash
python3 scripts/run_simulations.py --activity full_adder
```

The log and waveform are written to `build/full_adder/`. No local tools are needed for the browser workflow.
