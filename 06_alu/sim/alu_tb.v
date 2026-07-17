`timescale 1ns/1ps

module alu_tb;

reg [3:0] a;
reg [3:0] b;
reg [2:0] op;

wire [3:0] result;

alu dut(
    .a(a),
    .b(b),
    .op(op),
    .result(result)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, alu_tb);

    // ADD: 3 + 5 = 8
    a = 4'b0011; b = 4'b0101; op = 3'b000;
    #10;

    // SUB: 8 - 3 = 5
    a = 4'b1000; b = 4'b0011; op = 3'b001;
    #10;

    // AND
    a = 4'b1010; b = 4'b1100; op = 3'b010;
    #10;

    // OR
    a = 4'b1010; b = 4'b1100; op = 3'b011;
    #10;

    // XOR
    a = 4'b1010; b = 4'b1100; op = 3'b100;
    #10;

    // NOT A
    a = 4'b1010; b = 4'b0000; op = 3'b101;
    #10;

    // Shift Left
    a = 4'b0011; b = 4'b0000; op = 3'b110;
    #10;

    // Shift Right
    a = 4'b1000; b = 4'b0000; op = 3'b111;
    #10;

    $finish;
end

endmodule