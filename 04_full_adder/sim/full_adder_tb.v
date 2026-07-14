`timescale 1ns/1ps

module full_adder_tb;

reg a;
reg b;
reg cin;

wire cout;
wire sum;


full_adder dut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, full_adder_tb);

 // Test Case 1: 000
    a = 0; b = 0; cin = 0;
    #10;

    // Test Case 2: 001
    a = 0; b = 0; cin = 1;
    #10;

    // Test Case 3: 010
    a = 0; b = 1; cin = 0;
    #10;

    // Test Case 4: 011
    a = 0; b = 1; cin = 1;
    #10;

    // Test Case 5: 100
    a = 1; b = 0; cin = 0;
    #10;

    // Test Case 6: 101
    a = 1; b = 0; cin = 1;
    #10;

    // Test Case 7: 110
    a = 1; b = 1; cin = 0;
    #10;

    // Test Case 8: 111
    a = 1; b = 1; cin = 1;
    #10;

    $finish;
end

endmodule