`timescale 1ns/1ps

module tb;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;
    reg [4:0] expected;
    integer ai, bi, ci, checks;
    ripple_carry_adder_4bit dut(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        checks = 0;
        // 16 values of a x 16 values of b x 2 carry inputs = 512 checks.
        for (ai = 0; ai < 16; ai = ai + 1) begin
            for (bi = 0; bi < 16; bi = bi + 1) begin
                for (ci = 0; ci < 2; ci = ci + 1) begin
                    a = ai; b = bi; cin = ci;
                    expected = {1'b0, a} + {1'b0, b} + {4'b0000, cin};
                    #10;
                    if ({cout, sum} !== expected)
                        $fatal(1, "FAIL: a=%0d b=%0d cin=%b result=%b_%b expected=%b",
                               a, b, cin, cout, sum, expected);
                    checks = checks + 1;
                    if ((ai == 0 || ai == 15) && (bi == 0 || bi == 15))
                        $display("a=%0d b=%0d cin=%b -> cout=%b sum=%0d", a, b, cin, cout, sum);
                end
            end
        end
        $display("PASS: all %0d ripple-carry-adder cases.", checks);
        $finish;
    end
endmodule
