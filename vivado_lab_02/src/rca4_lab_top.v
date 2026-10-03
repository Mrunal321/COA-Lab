`timescale 1ns / 1ps

// Basys 3 wrapper
// SW[3:0] : first operand A
// SW[7:4] : second operand B
// SW[8]   : carry-in
// LED[3:0]: sum
// LED[4]  : carry-out
// LED[5]  : zero flag
module rca4_lab_top (
    input  wire [8:0] sw,
    output wire [5:0] led
);

    wire [3:0] sum;
    wire       cout;

    ripple_carry_adder_4bit rca4 (
        .a   (sw[3:0]),
        .b   (sw[7:4]),
        .cin (sw[8]),
        .sum (sum),
        .cout(cout)
    );

    assign led[3:0] = sum;
    assign led[4]   = cout;
    assign led[5]   = ~|sum;

endmodule
