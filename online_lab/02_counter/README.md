# 4-bit counter

Increment a four-bit state on each rising clock edge. `rst` is active-high and asynchronous.

## Files to use

| EDA Playground editor | File |
|---|---|
| Right: circuit | [design.sv](design.sv) |
| Left: testbench | [testbench.sv](testbench.sv) |

Choose **SystemVerilog/Verilog**, **Icarus Verilog**, and compile option `-g2012`. Enable **Open EPWave after run**. Replace both editors and run this activity by itself; the simulation top is `tb`. [Full browser instructions](../README.md#run-in-eda-playground).

## Expected behavior

| Event | Expected count |
|---|---|
| Reset asserted at 2 ns | 0 at 3 ns, before the first clock edge |
| First counting edge at 15 ns | 1 at 16 ns |
| 16th counting edge at 165 ns | 0 at 166 ns (wraparound) |
| Second reset at 182 ns | 0 at 183 ns, before the next clock edge |
| Restart edge at 195 ns | 1 at 196 ns |

The bench makes 20 state checks: initial reset, 17 counting edges, second reset, restart. It samples 1 ns after each event to avoid nonblocking-assignment races. A 300 ns watchdog prevents a stalled exercise from running forever.

Successful final log message:

```text
PASS: reset, count, wraparound and restart.
```

The supplied testbench checks outputs with `!==`, so an unexpected X or Z fails instead of being silently accepted. It writes `dump.vcd`. In EPWave, select **Get Signals** and add `clk`, `rst`, `count`. Start with **Zoom Fit**; zoom into individual cases to read values. The clock toggles every 5 ns, and checks sample 1 ns after an event; these simulation settings are not physical propagation-delay measurements.

## Run locally

From the repository root:

```bash
python3 scripts/run_simulations.py --activity counter
```

The log and waveform are written to `build/counter/`. No local tools are needed for the browser workflow.
