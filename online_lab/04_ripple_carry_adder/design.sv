`timescale 1ns/1ps

// Paste this entire file into the right-hand design.sv editor.
// All required design modules are included below.

// Original circuit from verilog/02_ripple_carry_adder/full_adder.v
module full_adder(
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);

assign sum  = (~a & ~b & cin) |
              (~a &  b & ~cin) |
              ( a & ~b & ~cin) |
              ( a &  b & cin);
assign cout = (a & b) | (b & cin) | (a & cin);

endmodule

// Original circuit from verilog/02_ripple_carry_adder/ripple_carry_adder_4bit.v
module ripple_carry_adder_4bit(
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);

wire c1;
wire c2;
wire c3;

full_adder fa0(a[0], b[0], cin, sum[0], c1);
full_adder fa1(a[1], b[1], c1,  sum[1], c2);
full_adder fa2(a[2], b[2], c2,  sum[2], c3);
full_adder fa3(a[3], b[3], c3,  sum[3], cout);

endmodule
