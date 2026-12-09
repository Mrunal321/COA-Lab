# Vivado Lab 2 — 4-bit Ripple-Carry Adder

This is a self-contained Vivado project package for the one-hour follow-up lab. It has:

- synthesizable Verilog for a full adder, 4-bit ripple-carry adder, and Basys 3 board wrapper;
- a self-checking testbench for behavioural and post-implementation timing simulation;
- Basys 3 pin constraints;
- a Tcl script that creates a ready-to-run Vivado project; and
- a student handout and instructor guide in the docs folder.

## Prerequisite

The supplied project targets a **Digilent Basys 3** FPGA board:

| Property | Value |
|---|---|
| FPGA part | xc7a35tcpg236-1 |
| Inputs | SW[3:0] = A, SW[7:4] = B, SW[8] = carry-in |
| Outputs | LED[3:0] = sum, LED[4] = carry-out, LED[5] = zero flag |

Simulation works without a board. For implementation or a different board, change the FPGA part in create_project.tcl and replace the pin assignments in constraints/basys3_rca4.xdc.

## Create the project in Vivado

1. Download or clone this repository.
2. Open Vivado. In the Tcl Console, change directory to this folder and run:

   ~~~tcl
   source create_project.tcl
   ~~~

3. Vivado creates build/coa_lab2/coa_lab2.xpr and opens the project.
4. Select **Run Simulation → Run Behavioral Simulation**. The testbench is already selected as the simulation top.

Alternatively, from a terminal where Vivado is on PATH:

~~~bash
vivado -mode batch -source create_project.tcl
vivado build/coa_lab2/coa_lab2.xpr
~~~

Optional batch commands are also supplied:

~~~bash
vivado -mode batch -source run_behavioral_simulation.tcl
vivado -mode batch -source run_implementation.tcl
vivado -mode batch -source run_post_implementation_timing_simulation.tcl
~~~

## Behavioural simulation

In the waveform window, display sw and led. Set both buses to **Unsigned Decimal** or **Binary**, then use **Zoom Fit**. The testbench checks these cases:

| A | B | cin | sum | cout |
|---:|---:|---:|---:|---:|
| 3 | 5 | 0 | 8 | 0 |
| 7 | 8 | 0 | 15 | 0 |
| 15 | 1 | 0 | 0 | 1 |
| 10 | 6 | 1 | 1 | 1 |
| 9 | 4 | 0 | 13 | 0 |

The testbench displays the inputs and outputs, reports any failing vector, and prints a final pass/fail result.

## Post-implementation timing simulation

1. Select **Run Implementation** and wait for it to complete.
2. In the **Flow Navigator**, select **Run Simulation → Run Post-Implementation Timing Simulation**.
3. In the waveform, compare the final settled values with the behavioural simulation. Signal transitions are delayed because the simulation includes routed net and cell delays.
4. Use **Zoom Fit**, then zoom near an input change to observe the propagation delay from sw to led.

This design is combinational and has no clock. Therefore, use the timing simulation to inspect propagation delays rather than to report a clock period or setup/hold slack. The supplied XDC makes the Basys 3 ports implementable; it is not a clock-timing constraint file.

## Folder layout

~~~text
vivado_lab_02/
├── create_project.tcl
├── run_behavioral_simulation.tcl
├── run_implementation.tcl
├── run_post_implementation_timing_simulation.tcl
├── constraints/basys3_rca4.xdc
├── src/
│   ├── full_adder.v
│   ├── ripple_carry_adder_4bit.v
│   └── rca4_lab_top.v
├── sim/tb_rca4_lab_top.v
└── docs/
    ├── LAB2_HANDOUT.pdf
    ├── LAB2_HANDOUT.tex
    └── INSTRUCTOR_GUIDE.md
~~~

Do not commit the generated build directory. The Tcl script recreates it consistently.
