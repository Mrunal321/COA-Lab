`timescale 1ns/1ps

module tb;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;
    ripple_carry_adder_4bit dut(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $monitor("a=%0d b=%0d cin=%b sum=%0d cout=%b", a, b, cin, sum, cout);

        a=4'd0; b=4'd0; cin=1'b0; #10;
        if ({cout,sum} !== 5'd0) $fatal(1, "FAIL: 0+0+0");
        a=4'd3; b=4'd5; cin=1'b0; #10;
        if ({cout,sum} !== 5'd8) $fatal(1, "FAIL: 3+5+0");
        a=4'd7; b=4'd8; cin=1'b0; #10;
        if ({cout,sum} !== 5'd15) $fatal(1, "FAIL: 7+8+0");
        a=4'd15; b=4'd1; cin=1'b0; #10;
        if ({cout,sum} !== 5'd16) $fatal(1, "FAIL: 15+1+0");
        a=4'd10; b=4'd6; cin=1'b1; #10;
        if ({cout,sum} !== 5'd17) $fatal(1, "FAIL: 10+6+1");
        a=4'd15; b=4'd15; cin=1'b1; #10;
        if ({cout,sum} !== 5'd31) $fatal(1, "FAIL: 15+15+1");

        $display("PASS: 6 ripple-carry-adder cases.");
        $finish;
    end
endmodule
