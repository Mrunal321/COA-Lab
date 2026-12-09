`timescale 1ns/1ps

module tb;
    reg a, b, cin;
    wire sum, cout;
    full_adder dut(.a(a), .b(b), .cin(cin),
                   .sum(sum), .cout(cout));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $monitor("a=%b b=%b cin=%b sum=%b cout=%b",
                 a, b, cin, sum, cout);

        a=0; b=0; cin=0; #10; if ({cout,sum} !== 2'b00) $fatal(1, "FAIL: 000");
        a=0; b=0; cin=1; #10; if ({cout,sum} !== 2'b01) $fatal(1, "FAIL: 001");
        a=0; b=1; cin=0; #10; if ({cout,sum} !== 2'b01) $fatal(1, "FAIL: 010");
        a=0; b=1; cin=1; #10; if ({cout,sum} !== 2'b10) $fatal(1, "FAIL: 011");
        a=1; b=0; cin=0; #10; if ({cout,sum} !== 2'b01) $fatal(1, "FAIL: 100");
        a=1; b=0; cin=1; #10; if ({cout,sum} !== 2'b10) $fatal(1, "FAIL: 101");
        a=1; b=1; cin=0; #10; if ({cout,sum} !== 2'b10) $fatal(1, "FAIL: 110");
        a=1; b=1; cin=1; #10; if ({cout,sum} !== 2'b11) $fatal(1, "FAIL: 111");

        $display("PASS: all 8 full-adder cases.");
        $finish;
    end
endmodule
