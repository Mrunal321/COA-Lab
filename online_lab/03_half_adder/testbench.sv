`timescale 1ns/1ps

module tb;
    reg a, b;
    wire sum, carry;
    reg [1:0] expected;
    integer i;
    half_adder dut(.a(a), .b(b), .sum(sum), .carry(carry));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $display("a b | carry sum");
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i[1:0];
            // Extend both inputs to two bits so the carry cannot be lost.
            expected = {1'b0, a} + {1'b0, b};
            #10;
            if ({carry, sum} !== expected)
                $fatal(1, "FAIL: a=%b b=%b result=%b%b expected=%b",
                       a, b, carry, sum, expected);
            $display("%b %b |   %b    %b", a, b, carry, sum);
        end
        $display("PASS: all 4 half-adder cases.");
        $finish;
    end
endmodule
