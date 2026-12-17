# 4-bit ripple-carry adder

## Run in EDA Playground

Choose **SystemVerilog/Verilog**, **Icarus Verilog**, and compile option `-g2012`. Start a fresh playground and use these three tabs.

| Pane | File | Purpose |
|---|---|---|
| Design, click **+** | [full_adder.sv](full_adder.sv) | Define a one-bit adder |
| Design, default tab | [design.sv](design.sv) | Include the definition once and connect four instances |
| Testbench | [testbench.sv](testbench.sv) | Drive the inputs and check six results |

Use the exact filename `full_adder.sv` so the include directive finds it. Select **Open EPWave after run** and click **Run**. The simulation top is `tb`.

## Trace the signals

Read each named connection as `.module_port(local_signal)`. For example, `.a(operand_a)` drives the adder input. The connection `.sum(tb_sum)` sends the result back to the testbench.

| Testbench | Adder port | Direction at the adder |
|---|---|---|
| operand_a | a | Input |
| operand_b | b | Input |
| tb_cin | cin | Input |
| tb_sum | sum | Output |
| tb_cout | cout | Output |

In EPWave, use **Get Signals** to add the five testbench signals. Expand `tb.dut` and add `c1`, `c2`, and `c3`. At 30 ns, 15 + 1 produces three internal carries, a high `tb_cout` and a zero `tb_sum`. The five-bit result `{tb_cout, tb_sum}` is 10000 in binary. The 10 ns intervals separate test cases and do not measure hardware delay.

Expected log line: `PASS: 6 ripple-carry-adder cases.`

## Run locally

From this folder, run `iverilog -g2012 -s tb -o adder.vvp design.sv testbench.sv` followed by `vvp adder.vvp`. The include directive loads `full_adder.sv`, so compiling it separately would duplicate the definition.

In Vivado, keep both design files together and use `ripple_carry_adder_4bit` as the synthesis top. If copying sources into a project, copy the included file alongside `design.sv` and mark it as a Verilog Header. The Blackboard XDC still uses the adder ports.
