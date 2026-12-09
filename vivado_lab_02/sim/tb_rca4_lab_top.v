`timescale 1ns / 1ps

module tb_rca4_lab_top;
    reg [8:0] sw;
    wire [5:0] led;
    integer failures;

    rca4_lab_top dut (.sw(sw), .led(led));

    initial begin
        failures = 0;
        $monitor("A=%0d B=%0d cin=%b sum=%0d cout=%b",
                 sw[3:0], sw[7:4], sw[8], led[3:0], led[4]);

        // Switches are {carry-in, B, A}. Allow 20 ns for each case.
        sw = {1'b0, 4'd5, 4'd3};  #20; // 3 + 5 = 8
        if ({led[4], led[3:0]} !== 5'd8) begin
            $display("FAIL: 3 + 5"); failures = failures + 1;
        end
        sw = {1'b0, 4'd8, 4'd7};  #20; // 7 + 8 = 15
        if ({led[4], led[3:0]} !== 5'd15) begin
            $display("FAIL: 7 + 8"); failures = failures + 1;
        end
        sw = {1'b0, 4'd1, 4'd15}; #20; // 15 + 1 = 16
        if ({led[4], led[3:0]} !== 5'd16) begin
            $display("FAIL: 15 + 1"); failures = failures + 1;
        end
        sw = {1'b1, 4'd6, 4'd10}; #20; // 10 + 6 + 1 = 17
        if ({led[4], led[3:0]} !== 5'd17) begin
            $display("FAIL: 10 + 6 + 1"); failures = failures + 1;
        end
        sw = {1'b0, 4'd4, 4'd9};  #20; // 9 + 4 = 13
        if ({led[4], led[3:0]} !== 5'd13) begin
            $display("FAIL: 9 + 4"); failures = failures + 1;
        end

        if (failures == 0)
            $display("LAB 2 RESULT: ALL TESTS PASSED");
        else
            $display("LAB 2 RESULT: %0d TEST(S) FAILED", failures);
        #20;
        $finish;
    end
endmodule
