`timescale 1ns/1ns

module mux_tb;

reg a;
reg b;
reg sel;

wire out;

mux dut(
    .a(a),
    .b(b),
    .sel(sel),
    .out(out)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, mux_tb);

    a = 0; b = 0; sel = 0;
    #10;

    a = 0; b = 1; sel = 0;
    #10;

    a = 1; b = 0; sel = 0;
    #10;

    a = 1; b = 1; sel = 0;
    #10;

    a = 0; b = 0; sel = 1;
    #10;

    a = 0; b = 1; sel = 1;
    #10;

    a = 1; b = 0; sel = 1;
    #10;

    a = 1; b = 1; sel = 1;
    #10;
    

    $finish;
end

endmodule