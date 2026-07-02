`timescale 1ns/1ns

module mux (
    input a,
    input b,
    input sel,
    output out
);

assign out = sel ? b : a;

endmodule