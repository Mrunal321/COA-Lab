`timescale 1ns/1ps

module tb;
    reg clk, rst;
    wire [3:0] count;
    counter_4bit dut(.clk(clk), .rst(rst), .count(count));

    always #5 clk = ~clk;  // Clock changes every 5 ns.

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $monitor("time=%0t clk=%b rst=%b count=%0d",
                 $time, clk, rst, count);

        clk = 0; rst = 0;
        #2 rst = 1;                // Reset at 2 ns.
        #1 if (count !== 4'd0) $fatal(1, "FAIL: initial reset");
        #9 rst = 0;                // Release reset at 12 ns.
        #4 if (count !== 4'd1) $fatal(1, "FAIL: count 1");
        #10 if (count !== 4'd2) $fatal(1, "FAIL: count 2");
        #130 if (count !== 4'd15) $fatal(1, "FAIL: count 15");
        #10 if (count !== 4'd0) $fatal(1, "FAIL: wraparound");
        #10 if (count !== 4'd1) $fatal(1, "FAIL: count after wrap");
        #6 rst = 1;                // Reset again at 182 ns.
        #1 if (count !== 4'd0) $fatal(1, "FAIL: second reset");
        #4 rst = 0;                // Release reset at 187 ns.
        #9 if (count !== 4'd1) $fatal(1, "FAIL: restart");

        $display("PASS: reset, count, wraparound and restart.");
        $finish;
    end
endmodule
