`timescale 1ns/1ps
`include "full_adder.sv"

module ripple_carry_adder_4bit(
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);

    wire c1, c2, c3;

    full_adder fa0 (
        .bit_a(a[0]), .bit_b(b[0]), .carry_in(cin),
        .sum_bit(sum[0]), .carry_out(c1)
    );
    full_adder fa1 (
        .bit_a(a[1]), .bit_b(b[1]), .carry_in(c1),
        .sum_bit(sum[1]), .carry_out(c2)
    );
    full_adder fa2 (
        .bit_a(a[2]), .bit_b(b[2]), .carry_in(c2),
        .sum_bit(sum[2]), .carry_out(c3)
    );
    full_adder fa3 (
        .bit_a(a[3]), .bit_b(b[3]), .carry_in(c3),
        .sum_bit(sum[3]), .carry_out(cout)
    );
endmodule
