`timescale 1ns/1ps

module shift_register_tb;

reg clk;
reg rst;
reg serial_in;

wire [3:0] q;

shift_register dut(
    .clk(clk),
    .rst(rst),
    .serial_in(serial_in),
    .q(q)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, shift_register_tb);
    // Initialize
    clk = 0;
    rst = 1;
    serial_in = 0;

    // Hold reset
    #10;

    // Begin shifting
    rst = 0;

    // Shift in: 1
    serial_in = 1;
    #10;

    // Shift in: 0
    serial_in = 0;
    #10;

    // Shift in: 1
    serial_in = 1;
    #10;

    // Shift in: 1
    serial_in = 1;
    #10;

    // Shift in: 0
    serial_in = 0;
    #10;

    // Shift in: 1
    serial_in = 1;
    #10;

    // Reset again
    rst = 1;
    #10;

    // Continue shifting
    rst = 0;
    serial_in = 1;
    #10;

    serial_in = 0;
    #10;

    $finish;
end

endmodule