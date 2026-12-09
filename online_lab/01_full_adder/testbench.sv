`timescale 1ns/1ps

module tb;
    reg a, b, cin;
    wire sum, cout;
    reg [1:0] expected;
    integer i;
    full_adder dut(.a(a), .b(b), .cin(cin),
                   .sum(sum), .cout(cout));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i[2:0];
            expected = {1'b0, a} + {1'b0, b} + {1'b0, cin};
            #10;
            if ({cout, sum} !== expected)
                $fatal(1, "FAIL: input=%b%b%b result=%b%b expected=%b",
                       a, b, cin, cout, sum, expected);
            $display("a=%b b=%b cin=%b sum=%b cout=%b",
                     a, b, cin, sum, cout);
        end
        $display("PASS: all 8 full-adder cases.");
        $finish;
    end
endmodule
