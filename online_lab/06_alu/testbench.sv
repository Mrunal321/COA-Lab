`timescale 1ns/1ps

module tb;
    reg [3:0] a, b;
    reg [2:0] opcode;
    wire [3:0] result;
    wire carry, zero;
    reg [4:0] arithmetic;
    reg [3:0] expected_result;
    reg expected_carry, expected_zero;
    integer ai, bi, op, checks;
    alu_4bit dut(.a(a), .b(b), .opcode(opcode), .result(result), .carry(carry), .zero(zero));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        checks = 0;
        for (op = 0; op < 8; op = op + 1) begin
            for (ai = 0; ai < 16; ai = ai + 1) begin
                for (bi = 0; bi < 16; bi = bi + 1) begin
                    a = ai; b = bi; opcode = op;
                    expected_carry = 0;
                    case (opcode)
                        3'b000: begin // ADD: carry means carry-out.
                            arithmetic = {1'b0, a} + {1'b0, b};
                            expected_result = arithmetic[3:0];
                            expected_carry = arithmetic[4];
                        end
                        3'b001: begin // SUB: the original design uses this pin as borrow.
                            expected_result = a - b;
                            expected_carry = (a < b);
                        end
                        3'b010: expected_result = a & b;
                        3'b011: expected_result = a | b;
                        // Reserved starter opcodes intentionally return zero.
                        // Update this reference when implementing a new operation.
                        default: expected_result = 4'd0;
                    endcase
                    expected_zero = (expected_result == 0);
                    #10;
                    if ({carry, zero, result} !== {expected_carry, expected_zero, expected_result})
                        $fatal(1, "FAIL: op=%b a=%0d b=%0d got(c,z,r)=%b_%b_%b expected=%b_%b_%b",
                               opcode, a, b, carry, zero, result, expected_carry, expected_zero, expected_result);
                    checks = checks + 1;
                    if ((ai == 0 || ai == 15) && (bi == 0 || bi == 15))
                        $display("op=%b a=%0d b=%0d -> result=%0d carry/borrow=%b zero=%b",
                                 opcode, a, b, result, carry, zero);
                end
            end
        end
        $display("PASS: all %0d ALU cases (including reserved opcodes).", checks);
        $finish;
    end
endmodule
