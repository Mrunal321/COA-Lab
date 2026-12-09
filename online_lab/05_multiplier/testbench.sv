`timescale 1ns/1ps

module tb;
    reg [3:0] a, b;
    wire [7:0] product;
    multiplier_4bit dut(.a(a), .b(b), .product(product));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $monitor("a=%0d b=%0d product=%0d", a, b, product);

        a=4'd0; b=4'd15; #10;
        if (product !== 8'd0) $fatal(1, "FAIL: 0 x 15");
        a=4'd3; b=4'd4; #10;
        if (product !== 8'd12) $fatal(1, "FAIL: 3 x 4");
        a=4'd3; b=4'd5; #10;
        if (product !== 8'd15) $fatal(1, "FAIL: 3 x 5");
        a=4'd7; b=4'd2; #10;
        if (product !== 8'd14) $fatal(1, "FAIL: 7 x 2");
        a=4'd15; b=4'd15; #10;
        if (product !== 8'd225) $fatal(1, "FAIL: 15 x 15");
        a=4'd9; b=4'd6; #10;
        if (product !== 8'd54) $fatal(1, "FAIL: 9 x 6");

        $display("PASS: 6 multiplier cases.");
        $finish;
    end
endmodule
