`timescale 1ns/1ps

module uart_trans_tb;

reg clk;
reg rst;
reg start;
reg [7:0] data;

wire tx;
wire busy;

uart_trans dut(
    .clk(clk),
    .rst(rst),
    .start(start),
    .data(data),
    .tx(tx),
    .busy(busy)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, uart_trans_tb);

    $monitor("Time=%0t | rst=%b | start=%b | busy=%b | data=%b | tx=%b",
             $time, rst, start, busy, data, tx);

    // Initialize
    clk = 0;
    rst = 1;
    start = 0;
    data = 8'b00000000;

    // Hold reset
    #10;
    rst = 0;

    // ------------------------
    // Transmit first byte
    // ------------------------
    data = 8'b10110010;
    start = 1;
    #10;
    start = 0;

    // Wait long enough for transmission
    #100;

    // ------------------------
    // Transmit second byte
    // ------------------------
    data = 8'b01010101;
    start = 1;
    #10;
    start = 0;

    // Wait for second transmission
    #100;

    $finish;
end

endmodule