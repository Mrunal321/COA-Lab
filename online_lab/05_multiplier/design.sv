`timescale 1ns/1ps

// Paste this entire file into the right-hand design.sv editor.
// All required design modules are included below.

// Original circuit from verilog/03_multiplier/multiplier_4bit.v
module multiplier_4bit(
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire [7:0] product
);

assign product = a * b;

endmodule
