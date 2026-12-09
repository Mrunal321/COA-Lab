`timescale 1ns/1ps

module tb;
    reg [3:0] a, b;
    wire [7:0] product;
    integer ai, bi, expected, checks;
    multiplier_4bit dut(.a(a), .b(b), .product(product));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        checks = 0;
        for (ai = 0; ai < 16; ai = ai + 1) begin
            for (bi = 0; bi < 16; bi = bi + 1) begin
                a = ai; b = bi;
                expected = ai * bi; // Integer reference keeps the full result.
                #10;
                if (product !== expected[7:0])
                    $fatal(1, "FAIL: a=%0d b=%0d product=%0d expected=%0d", a, b, product, expected);
                checks = checks + 1;
                if ((ai == 0 || ai == 15) && (bi == 0 || bi == 15))
                    $display("a=%0d b=%0d -> product=%0d (%b)", a, b, product, product);
            end
        end
        $display("PASS: all %0d multiplier cases.", checks);
        $finish;
    end
endmodule
