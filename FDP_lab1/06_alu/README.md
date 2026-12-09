# 4-bit starter ALU

Select one of the original four ALU operations using the three-bit `opcode`.

## Files to use

| EDA Playground editor | File |
|---|---|
| Right: circuit | [design.sv](design.sv) |
| Left: testbench | [testbench.sv](testbench.sv) |

Choose **SystemVerilog/Verilog**, **Icarus Verilog**, and compile option `-g2012`. Enable **Open EPWave after run**. Replace both editors and run this activity by itself; the simulation top is `tb`. [Full browser instructions](../README.md#run-in-eda-playground).

## Expected behavior

| Opcode | Operation | `carry` pin |
|---|---|---|
| `000` | ADD, low four bits | Carry-out |
| `001` | SUB, low four bits of a-b | Borrow: 1 exactly when a < b |
| `010` | Bitwise AND | 0 |
| `011` | Bitwise OR | 0 |
| `100`-`111` | Reserved student exercises; starter result is 0 | 0 |

`zero` is 1 exactly when the four-bit result is 0. For example, 0-1 gives result 15, borrow 1, zero 0. The bench checks 12 selected combinations, including the starter behavior of reserved opcodes. Reserved opcodes are not implemented ALU operations; update their expected values in the testbench when adding your own operations. The circuit retains the original wire/assign implementation.

Successful final log message:

```text
PASS: 12 ALU cases (including reserved opcodes).
```

The supplied testbench checks outputs with `!==`, so an unexpected X or Z fails instead of being silently accepted. It writes `dump.vcd`. In EPWave, select **Get Signals** and add `opcode`, `a`, `b`, `result`, `carry`, `zero`. Start with **Zoom Fit**; zoom into individual cases to read values. Testbench `#10` waits space out cases and are not physical propagation-delay measurements.

## Run locally

From the repository root:

```bash
python3 scripts/run_simulations.py --activity alu
```

The log and waveform are written to `build/alu/`. No local tools are needed for the browser workflow.
