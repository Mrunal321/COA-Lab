`timescale 1ns/1ps

module tb;
    reg clk, rst;
    wire [3:0] count;
    integer i;
    counter_4bit dut(.clk(clk), .rst(rst), .count(count));

    always #5 clk = ~clk;

    initial begin
        #300;
        $fatal(1, "FAIL: counter test timed out.");
    end

    task check;
        input [3:0] expected;
        begin
            #1; // Sample after the nonblocking assignment updates.
            if (count !== expected)
                $fatal(1, "FAIL: count=%0d expected=%0d",
                       count, expected);
        end
    endtask

    initial begin
        clk = 0; rst = 0;
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        #2 rst = 1;
        check(4'd0);
        #9 rst = 0;
        for (i = 1; i <= 17; i = i + 1) begin
            @(posedge clk);
            check(i % 16);
        end
        #6 rst = 1; // Assert reset between clock edges, at 182 ns.
        check(4'd0);
        #4 rst = 0;
        @(posedge clk);
        check(4'd1);
        $display("PASS: reset, count, wraparound and restart.");
        $finish;
    end
endmodule
