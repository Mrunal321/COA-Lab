# Half adder

Add two one-bit inputs without a carry-in. `{carry, sum}` is the two-bit answer.

## Files to use

| EDA Playground editor | File |
|---|---|
| Right: circuit | [design.sv](design.sv) |
| Left: testbench | [testbench.sv](testbench.sv) |

Choose **SystemVerilog/Verilog**, **Icarus Verilog**, and compile option `-g2012`. Enable **Open EPWave after run**. Replace both editors and run this activity by itself; the simulation top is `tb`. [Full browser instructions](../README.md#run-in-eda-playground).

## Expected behavior

| a | b | carry | sum |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 0 |

The design is copied from the original half-adder circuit. The testbench exhausts all four cases and retains the arithmetic carry.

Successful final log message:

```text
PASS: all 4 half-adder cases.
```

The supplied testbench checks outputs with `!==`, so an unexpected X or Z fails instead of being silently accepted. It writes `dump.vcd`. In EPWave, select **Get Signals** and add `a`, `b`, `sum`, `carry`. Start with **Zoom Fit**; zoom into individual cases to read values. Testbench `#10` waits space out cases and are not physical propagation-delay measurements.

## Run locally

From the repository root:

```bash
python3 scripts/run_simulations.py --activity half_adder
```

The log and waveform are written to `build/half_adder/`. No local tools are needed for the browser workflow.
