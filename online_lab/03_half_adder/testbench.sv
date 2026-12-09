`timescale 1ns/1ps

module tb;
    reg a, b;
    wire sum, carry;
    half_adder dut(.a(a), .b(b), .sum(sum), .carry(carry));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $monitor("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);

        a=0; b=0; #10;
        if ({carry,sum} !== 2'b00) $fatal(1, "FAIL: 00");
        a=0; b=1; #10;
        if ({carry,sum} !== 2'b01) $fatal(1, "FAIL: 01");
        a=1; b=0; #10;
        if ({carry,sum} !== 2'b01) $fatal(1, "FAIL: 10");
        a=1; b=1; #10;
        if ({carry,sum} !== 2'b10) $fatal(1, "FAIL: 11");

        $display("PASS: all 4 half-adder cases.");
        $finish;
    end
endmodule
