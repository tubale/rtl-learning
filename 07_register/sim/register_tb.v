`timescale 1ns/1ps

module register_tb;
reg clk;
reg rst;
reg [3:0] d;

wire [3:0] q;

register dut(
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, register_tb);

    // Initialize
    clk = 0;
    rst = 1;
    d = 4'b0000;

    // Reset register
    #10;

    // Release reset
    rst = 0;

    // Load 1010
    d = 4'b1010;
    #10;

    // Load 0101
    d = 4'b0101;
    #10;

    // Load 1111
    d = 4'b1111;
    #10;

    // Load 0011
    d = 4'b0011;
    #10;

    // Assert reset again
    rst = 1;
    #10;

    // Release reset and load another value
    rst = 0;
    d = 4'b1001;
    #10;

    $finish;
end

endmodule