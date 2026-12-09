`timescale 1ns/1ps

module tb;
    reg a, b;
    wire y;
    and_gate dut(.a(a), .b(b), .y(y));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $monitor("a=%b b=%b y=%b", a, b, y);

        a=0; b=0; #10;
        if (y !== 1'b0) $fatal(1, "FAIL: 00");
        a=0; b=1; #10;
        if (y !== 1'b0) $fatal(1, "FAIL: 01");
        a=1; b=0; #10;
        if (y !== 1'b0) $fatal(1, "FAIL: 10");
        a=1; b=1; #10;
        if (y !== 1'b1) $fatal(1, "FAIL: 11");

        $display("PASS: all 4 AND-gate cases.");
        $finish;
    end
endmodule
