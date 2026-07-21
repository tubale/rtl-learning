`timescale 1ns/1ps

module fifo_tb;

reg clk;
reg rst;
reg write_en;
reg read_en;
reg [7:0] data_in;

wire [7:0] data_out;
wire full;
wire empty;

fifo dut(
    .clk(clk),
    .rst(rst),
    .write_en(write_en),
    .read_en(read_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    $dumpfile("wave.vcd");
    $dumpvars(0, fifo_tb);

    $monitor("Time=%0t | write=%b read=%b data_in=%d data_out=%d full=%b empty=%b",
             $time, write_en, read_en, data_in, data_out, full, empty);

    // -----------------------
    // Initialize
    // -----------------------
    clk = 0;
    rst = 1;
    write_en = 0;
    read_en = 0;
    data_in = 0;

    #10;
    rst = 0;

    // -----------------------
    // Write 10,20,30,40
    // -----------------------

    write_en = 1;

    data_in = 10; #10;
    data_in = 20; #10;
    data_in = 30; #10;
    data_in = 40; #10;

    write_en = 0;

    #20;

    // -----------------------
    // Read all four values
    // -----------------------

    read_en = 1;

    #10;
    #10;
    #10;
    #10;

    read_en = 0;

    #20;

    // -----------------------
    // Fill entire FIFO
    // -----------------------

    write_en = 1;

    data_in = 1; #10;
    data_in = 2; #10;
    data_in = 3; #10;
    data_in = 4; #10;
    data_in = 5; #10;
    data_in = 6; #10;
    data_in = 7; #10;
    data_in = 8; #10;

    write_en = 0;

    #20;

    // -----------------------
    // Empty FIFO
    // -----------------------

    read_en = 1;

    #10;
    #10;
    #10;
    #10;
    #10;
    #10;
    #10;
    #10;

    read_en = 0;

    #20;

    $finish;

end

endmodule