`timescale 1ns/1ps

module uart_rec_tb;

reg clk;
reg rst;
reg rx;

wire [7:0] data;
wire done;

uart_rec dut(
    .clk(clk),
    .rst(rst),
    .rx(rx),
    .data(data),
    .done(done)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, uart_rec_tb);

    // Initialize
    clk = 0;
    rst = 1;
    rx = 1;          // UART idle is HIGH

    // Reset
    #10;
    rst = 0;

    //--------------------------------------------------
    // Receive 0xB2 (10110010)
    // UART sends LSB first
    //--------------------------------------------------

    rx = 0;   #10;   // Start bit

    rx = 0;   #10;   // bit0
    rx = 1;   #10;   // bit1
    rx = 0;   #10;   // bit2
    rx = 0;   #10;   // bit3
    rx = 1;   #10;   // bit4
    rx = 1;   #10;   // bit5
    rx = 0;   #10;   // bit6
    rx = 1;   #10;   // bit7

    rx = 1;   #10;   // Stop bit

    //--------------------------------------------------
    // Wait
    //--------------------------------------------------

    #30;

    //--------------------------------------------------
    // Receive 0x55 (01010101)
    //--------------------------------------------------

    rx = 0;   #10;   // Start

    rx = 1;   #10;
    rx = 0;   #10;
    rx = 1;   #10;
    rx = 0;   #10;
    rx = 1;   #10;
    rx = 0;   #10;
    rx = 1;   #10;
    rx = 0;   #10;

    rx = 1;   #10;   // Stop

    #30;

    $finish;

end

endmodule