`timescale 1ns/1ps

// A testbench supplies inputs and checks the circuit's outputs.
module tb;
    reg a, b;
    wire y;
    reg expected;
    integer i;
    and_gate dut(.a(a), .b(b), .y(y));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $display("a b | y");
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i[1:0];
            expected = (i == 3); // Only input 11 should produce 1.
            #10; // Wait before observing outputs; this is not measured gate delay.
            if (y !== expected)
                $fatal(1, "FAIL: a=%b b=%b y=%b expected=%b", a, b, y, expected);
            $display("%b %b | %b", a, b, y);
        end
        $display("PASS: all 4 AND-gate cases.");
        $finish;
    end
endmodule
