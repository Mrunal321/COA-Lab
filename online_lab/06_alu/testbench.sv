`timescale 1ns/1ps

module tb;
    reg [3:0] a, b;
    reg [2:0] opcode;
    wire [3:0] result;
    wire carry, zero;
    alu_4bit dut(.a(a), .b(b), .opcode(opcode), .result(result), .carry(carry), .zero(zero));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $monitor("op=%b a=%0d b=%0d result=%0d carry=%b zero=%b", opcode, a, b, result, carry, zero);

        a=4'd7; b=4'd3; opcode=3'b000; #10;
        if ({carry,zero,result} !== 6'b001010) $fatal(1, "FAIL: op 000, 7, 3");
        a=4'd15; b=4'd1; opcode=3'b000; #10;
        if ({carry,zero,result} !== 6'b110000) $fatal(1, "FAIL: op 000, 15, 1");
        a=4'd7; b=4'd3; opcode=3'b001; #10;
        if ({carry,zero,result} !== 6'b000100) $fatal(1, "FAIL: op 001, 7, 3");
        a=4'd0; b=4'd1; opcode=3'b001; #10;
        if ({carry,zero,result} !== 6'b101111) $fatal(1, "FAIL: op 001, 0, 1");
        a=4'd7; b=4'd3; opcode=3'b010; #10;
        if ({carry,zero,result} !== 6'b000011) $fatal(1, "FAIL: op 010, 7, 3");
        a=4'd0; b=4'd3; opcode=3'b010; #10;
        if ({carry,zero,result} !== 6'b010000) $fatal(1, "FAIL: op 010, 0, 3");
        a=4'd7; b=4'd3; opcode=3'b011; #10;
        if ({carry,zero,result} !== 6'b000111) $fatal(1, "FAIL: op 011, 7, 3");
        a=4'd0; b=4'd0; opcode=3'b011; #10;
        if ({carry,zero,result} !== 6'b010000) $fatal(1, "FAIL: op 011, 0, 0");
        a=4'd7; b=4'd3; opcode=3'b100; #10;
        if ({carry,zero,result} !== 6'b010000) $fatal(1, "FAIL: op 100, 7, 3");
        a=4'd7; b=4'd3; opcode=3'b101; #10;
        if ({carry,zero,result} !== 6'b010000) $fatal(1, "FAIL: op 101, 7, 3");
        a=4'd7; b=4'd3; opcode=3'b110; #10;
        if ({carry,zero,result} !== 6'b010000) $fatal(1, "FAIL: op 110, 7, 3");
        a=4'd7; b=4'd3; opcode=3'b111; #10;
        if ({carry,zero,result} !== 6'b010000) $fatal(1, "FAIL: op 111, 7, 3");

        $display("PASS: 12 ALU cases (including reserved opcodes).");
        $finish;
    end
endmodule
