`timescale 1ns/1ps

module ripple_carry_adder_tb;

reg [3:0] a;
reg [3:0] b;
reg cin;

wire [3:0] sum;
wire cout;

ripple_carry_adder dut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, ripple_carry_adder_tb);

    // Test 1: 0 + 0
    a = 4'b0000; b = 4'b0000; cin = 0;
    #10;

    // Test 2: 1 + 1 = 2
    a = 4'b0001; b = 4'b0001; cin = 0;
    #10;

    // Test 3: 3 + 5 = 8
    a = 4'b0011; b = 4'b0101; cin = 0;
    #10;

    // Test 4: Carry ripple (7 + 1 = 8)
    a = 4'b0111; b = 4'b0001; cin = 0;
    #10;

    // Test 5: Max + 1
    a = 4'b1111; b = 4'b0001; cin = 0;
    #10;

    // Test 6: Max + Max
    a = 4'b1111; b = 4'b1111; cin = 0;
    #10;

    // Test 7: Carry-in only
    a = 4'b0000; b = 4'b0000; cin = 1;
    #10;

    // Test 8: Carry-in with addition
    a = 4'b0101; b = 4'b0011; cin = 1;
    #10;

    // Test 9: Random
    a = 4'b1010; b = 4'b0101; cin = 0;
    #10;

    // Test 10: Random with carry-in
    a = 4'b1100; b = 4'b0011; cin = 1;
    #10;

    $finish;
end

endmodule