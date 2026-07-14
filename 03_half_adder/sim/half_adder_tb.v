`timescale 1ns/1ps

module half_adder_tb;

reg a;
reg b;

wire out;
wire sum;


half_adder dut(
    .a(a),
    .b(b),
    .sum(sum),
    .out(out)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, half_adder_tb);

    a = 0; b = 0;
    #10;

    a = 0; b = 1;
    #10;

    a = 1; b = 0;
    #10;

    a = 1; b = 1;
    #10;

    $finish;
end

endmodule