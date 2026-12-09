# Instructor guide for the FDP lab

Use the participant handout alongside the three core activity folders. Four browser-ready extension folders are also supplied. The core learning outcomes are to distinguish a design from its testbench, verify a full adder exhaustively, explain counter state and reset, and support a correctness claim with tests and waveforms.

## Before the session

- Ask participants to log in to EDA Playground and run the AND gate before the session if possible. Check the venue's internet connection and pop-up policy. Use Icarus Verilog for a consistent simulator choice.
- Keep copies of the PDF and the six `.sv` files available locally. Prepare the three playgrounds in your own account and save their URLs after a successful browser run; the repository does not contain pre-created playground links.
- If participant internet access fails, use an instructor simulation and let participants predict outputs and complete observations in pairs. Access to the browser service still requires a working connection; this is a fallback teaching activity.

## Opening statement

“Today we will design digital circuits in Verilog and verify their behaviour through simulation. We will start with a full adder, move to a clocked counter, and use tests and waveforms to explain why a design works. We will then discuss the additional steps needed to implement a design on an FPGA.”

## Suggested delivery

| Minutes | Focus | Evidence to elicit |
|---|---|---|
| 0–10 | FPGA blocks and processor datapath context | A participant explains the difference between a combinational block and stored state |
| 10–30 | Modules, ports, `assign`, testbench, browser warm-up | Four correct AND gate rows and visible signals |
| 30–55 | Full adder | Predictions for `011` and `111`, eight verified rows, PASS message |
| 55–85 | Counter | Reset before a clock edge, counting on rising edges, 15-to-0 wraparound |
| 85–105 | Debugging and observations | One failing case, cause, correction, and successful rerun |
| 105–120 | RTL-to-FPGA flow and discussion | A participant identifies what functional simulation establishes and what implementation must establish |

## Full-adder discussion

Keep the original sum-of-products implementation and derive its equivalence to `a ^ b ^ cin`. The testbench uses arithmetic rather than the same Boolean expression as its reference. Explicitly extend each one-bit operand to two bits to retain carry. Explain `{cout, sum}` and `!==`: an unknown output must fail the check.

For the deliberate bug, replace only the carry equation with `assign cout = a & b;`. The first failure in the supplied sequence is `a=0, b=1, cin=1` (input `011`): the expected result is `10`, while the faulty result is `00`. Restore the original equation and rerun all eight cases. A waveform may not open after `$fatal`; read the Log first.

## Counter discussion

The clock starts at zero, toggles every 5 ns, and has a 10 ns period. Reset is active high and asynchronous. Initial assertion at 2 ns establishes a known count before the first rising edge at 5 ns. Reset is released at 12 ns; counting begins at 15 ns.

The testbench samples 1 ns after each event so that nonblocking assignments have updated. That sampling interval is not a measured propagation delay. The 16th counting edge, at 165 ns, wraps the four-bit count from 15 to 0. The 17th edge, at 175 ns, gives 1. A second reset at 182 ns clears it before the next rising edge at 185 ns. Reset is released at 187 ns; the next count is 1 at 195 ns.

For the reset challenge, change the sensitivity list to `always @(posedge clk)` while keeping `if (rst)`. This is a synchronous-reset variant. The unchanged testbench correctly fails at 3 ns because it expects asynchronous reset before the first edge. To investigate the second reset as well, temporarily replace `$fatal` with `$display` in a separate exploratory copy, rerun, and inspect 182–185 ns. Restore `$fatal` and the original asynchronous design before submitting the final activity.

For a learner extension, add an enable input or make a modulo-10 counter and update the testbench to match the new specification. Changing `<=` to `=` in this isolated counter may still produce the same observed values; use a multi-register example if discussing why nonblocking assignments are preferred for clocked state.

## Closing questions and expected points

1. **Why no clock for the adder?** Its outputs depend on the current inputs; it stores no state.
2. **Does `reg` always mean a hardware register?** No. It is a procedural variable type in Verilog; hardware depends on how it is assigned and used.
3. **Why does 15 become 0?** The count is four bits and retains the result modulo 16.
4. **Why are delays present in the testbench?** To apply stimulus and choose observation times, not to implement hardware waiting.
5. **What does a PASS message establish?** The specified checks passed for the tested behaviours; it does not establish timing closure or board operation.
6. **Where does Vivado enter?** Synthesis for the target device, constraints, placement/routing, timing and utilization reports, bitstream generation, and hardware programming.

## Extensions using the original materials

Use the original ripple-carry adder to discuss hierarchy and carry propagation, the multiplier to discuss result width, and the ALU to discuss opcode selection. Treat these as optional after the core two-hour lab. Do not infer real carry-chain delay from the zero-delay RTL waveform. Use the complete `design.sv` and `testbench.sv` pairs in `03_half_adder`, `04_ripple_carry_adder`, `05_multiplier`, and `06_alu`. They already include helper modules, VCD capture, and exhaustive checks. During ALU subtraction, `carry` means borrow; reserved opcodes remain student exercises. Each extension folder explains its expected behavior. All activities can be checked with `python3 scripts/run_simulations.py --all`.
