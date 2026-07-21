module fifo (
    input clk,
    input rst,

    input write_en,
    input read_en,

    input [7:0] data_in,

    output reg [7:0] data_out,
    output full,
    output empty
);

// FIFO memory (8 locations, each 8 bits)
reg [7:0] memory [0:7];

// Read and write pointers
reg [2:0] write_ptr;
reg [2:0] read_ptr;

// Number of elements currently in FIFO
reg [3:0] count;

// Full and Empty flags
assign full  = (count == 8);
assign empty = (count == 0);

always @(posedge clk) begin
    if (rst) begin
        write_ptr <= 3'd0;
        read_ptr  <= 3'd0;
        count     <= 4'd0;
        data_out  <= 8'd0;
    end
    else begin

        // -------------------
        // WRITE
        // -------------------
        if (write_en && !full) begin
            memory[write_ptr] <= data_in;
            write_ptr <= write_ptr + 1;
            count <= count + 1;
        end

        // -------------------
        // READ
        // -------------------
        if (read_en && !empty) begin
            data_out <= memory[read_ptr];
            read_ptr <= read_ptr + 1;
            count <= count - 1;
        end

    end
end

endmodule