`timescale 1ns/1ps

module full_adder(
    input  wire bit_a,
    input  wire bit_b,
    input  wire carry_in,
    output wire sum_bit,
    output wire carry_out
);
    assign sum_bit   = bit_a ^ bit_b ^ carry_in;
    assign carry_out = (bit_a & bit_b) | (bit_a & carry_in) | (bit_b & carry_in);
endmodule
