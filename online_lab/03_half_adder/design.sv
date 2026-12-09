`timescale 1ns/1ps

// Paste this entire file into the right-hand design.sv editor.
// All required design modules are included below.

// Original circuit from verilog/01_adders/half_adder.v
module half_adder(
    input  wire a,
    input  wire b,
    output wire sum,
    output wire carry
);

assign sum   = (~a & b) | (a & ~b);
assign carry = a & b;

endmodule
