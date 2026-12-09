# 4-bit ripple-carry adder

Chain four full adders to add two unsigned four-bit values plus `cin`. The five-bit answer is `{cout, sum}`.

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
| 15 | 1 | 0 | 1 | 0 |
| 15 | 15 | 1 | 1 | 15 |

Both the full-adder module and its four-bit wrapper are already in `design.sv`. Do not add a second copy of either module. All 512 input combinations are checked. The zero-delay RTL waveform does not measure real carry-chain delay.

Successful final log message:

```text
PASS: all 512 ripple-carry-adder cases.
```

The supplied testbench checks outputs with `!==`, so an unexpected X or Z fails instead of being silently accepted. It writes `dump.vcd`. In EPWave, select **Get Signals** and add `a`, `b`, `cin`, `sum`, `cout`; expand `dut` to view `c1`, `c2`, `c3`. Start with **Zoom Fit**; zoom into individual cases to read values. Testbench `#10` waits space out cases and are not physical propagation-delay measurements.

## Run locally

From the repository root:

```bash
python3 scripts/run_simulations.py --activity ripple_carry_adder
```

The log and waveform are written to `build/ripple_carry_adder/`. No local tools are needed for the browser workflow.
