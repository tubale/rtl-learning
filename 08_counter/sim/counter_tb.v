module counter_tb;
reg clk;
reg rst;
wire [3:0] count;

counter dut(
    .clk(clk),
    .rst(rst),
    .count(count)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, counter_tb);

    // Intialize
    rst = 1;
    clk = 0;

     // Hold reset for one clock cycle
    #10;

    // Start counting
    rst = 0;

    // Count for 18 clock cycles
    #180;

    // Reset again
    rst = 1;
    #10;

    // Count again
    rst = 0;
    #50;

    $finish;
end


endmodule