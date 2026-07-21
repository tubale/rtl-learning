`timescale 1ns/1ps

module register_file_tb;

reg clk;
reg rst;
reg write_en;

reg [1:0] write_addr;
reg [7:0] write_data;

reg [1:0] read_addr1;
reg [1:0] read_addr2;

wire [7:0] read_data1;
wire [7:0] read_data2;

register_file dut(
    .clk(clk),
    .rst(rst),
    .write_en(write_en),
    .write_addr(write_addr),
    .write_data(write_data),
    .read_addr1(read_addr1),
    .read_addr2(read_addr2),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    $dumpfile("wave.vcd");
    $dumpvars(0, register_file_tb);

    $monitor("Time=%0t | WE=%b | WA=%d | WD=%d | RA1=%d RD1=%d | RA2=%d RD2=%d",
             $time,
             write_en,
             write_addr,
             write_data,
             read_addr1,
             read_data1,
             read_addr2,
             read_data2);

    // -------------------------
    // Initialize
    // -------------------------
    clk = 0;
    rst = 1;
    write_en = 0;

    write_addr = 0;
    write_data = 0;

    read_addr1 = 0;
    read_addr2 = 0;

    #10;
    rst = 0;

    // -------------------------
    // Write values
    // -------------------------

    write_en = 1;

    write_addr = 0;
    write_data = 8'd10;
    #10;

    write_addr = 1;
    write_data = 8'd20;
    #10;

    write_addr = 2;
    write_data = 8'd30;
    #10;

    write_addr = 3;
    write_data = 8'd40;
    #10;

    write_en = 0;

    #20;

    // -------------------------
    // Read Registers 0 and 1
    // -------------------------

    read_addr1 = 0;
    read_addr2 = 1;

    #20;

    // -------------------------
    // Read Registers 2 and 3
    // -------------------------

    read_addr1 = 2;
    read_addr2 = 3;

    #20;

    // -------------------------
    // Read Registers 1 and 3
    // -------------------------

    read_addr1 = 1;
    read_addr2 = 3;

    #20;

    // -------------------------
    // Overwrite Register 2
    // -------------------------

    write_en = 1;
    write_addr = 2;
    write_data = 8'd99;

    #10;

    write_en = 0;

    // Read Register 2

    read_addr1 = 2;
    read_addr2 = 0;

    #20;

    $finish;

end

endmodule