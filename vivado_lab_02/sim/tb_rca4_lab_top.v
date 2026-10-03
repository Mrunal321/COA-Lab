`timescale 1ns / 1ps

module tb_rca4_lab_top;

    reg  [8:0] sw;
    wire [5:0] led;
    integer    failures;

    rca4_lab_top dut (
        .sw (sw),
        .led(led)
    );

    task apply_and_check;
        input [3:0] a_value;
        input [3:0] b_value;
        input       cin_value;
        input [3:0] expected_sum;
        input       expected_cout;
        begin
            sw = {cin_value, b_value, a_value};
            #20;
            if ({led[4], led[3:0]} !== {expected_cout, expected_sum}) begin
                $display("FAIL: A=%0d B=%0d cin=%0b; got {cout,sum}=%b_%b, expected %b_%b",
                         a_value, b_value, cin_value, led[4], led[3:0],
                         expected_cout, expected_sum);
                failures = failures + 1;
            end
            else begin
                $display("PASS: A=%0d B=%0d cin=%0b -> sum=%0d cout=%0b",
                         a_value, b_value, cin_value, led[3:0], led[4]);
            end
        end
    endtask

    initial begin
        failures = 0;
        sw = 9'b0;

        apply_and_check(4'd3,  4'd5,  1'b0, 4'd8,  1'b0);
        apply_and_check(4'd7,  4'd8,  1'b0, 4'd15, 1'b0);
        apply_and_check(4'd15, 4'd1, 1'b0, 4'd0,  1'b1);
        apply_and_check(4'd10, 4'd6, 1'b1, 4'd1,  1'b1);
        apply_and_check(4'd9,  4'd4, 1'b0, 4'd13, 1'b0);

        if (failures == 0)
            $display("LAB 2 RESULT: ALL TESTS PASSED");
        else
            $display("LAB 2 RESULT: %0d TEST(S) FAILED", failures);

        #20;
        $finish;
    end

endmodule
