`timescale 1ns/1ps

module tb;
    reg [3:0] operand_a, operand_b;
    reg tb_cin;
    wire [3:0] tb_sum;
    wire tb_cout;

    // Named connections use .design_port(testbench_signal).
    ripple_carry_adder_4bit dut (
        .a(operand_a),
        .b(operand_b),
        .cin(tb_cin),
        .sum(tb_sum),
        .cout(tb_cout)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $monitor("operand_a=%0d operand_b=%0d tb_cin=%b tb_sum=%0d tb_cout=%b",
                 operand_a, operand_b, tb_cin, tb_sum, tb_cout);

        operand_a=4'd0; operand_b=4'd0; tb_cin=1'b0; #10;
        if ({tb_cout, tb_sum} !== 5'd0) $fatal(1, "FAIL: 0+0+0");
        operand_a=4'd3; operand_b=4'd5; tb_cin=1'b0; #10;
        if ({tb_cout, tb_sum} !== 5'd8) $fatal(1, "FAIL: 3+5+0");
        operand_a=4'd7; operand_b=4'd8; tb_cin=1'b0; #10;
        if ({tb_cout, tb_sum} !== 5'd15) $fatal(1, "FAIL: 7+8+0");
        operand_a=4'd15; operand_b=4'd1; tb_cin=1'b0; #10;
        if ({tb_cout, tb_sum} !== 5'd16) $fatal(1, "FAIL: 15+1+0");
        operand_a=4'd10; operand_b=4'd6; tb_cin=1'b1; #10;
        if ({tb_cout, tb_sum} !== 5'd17) $fatal(1, "FAIL: 10+6+1");
        operand_a=4'd15; operand_b=4'd15; tb_cin=1'b1; #10;
        if ({tb_cout, tb_sum} !== 5'd31) $fatal(1, "FAIL: 15+15+1");

        $display("PASS: 6 ripple-carry-adder cases.");
        $finish;
    end
endmodule
