module uart_rec(
    input clk,
    input rst,
    input rx,

    output reg [7:0] data,
    output reg done
);

reg [7:0] shift_reg;
reg [3:0] bit_count;
reg receiving;

always @(posedge clk) begin
    if (rst) begin
        shift_reg <= 8'b0;
        data      <= 8'b0;
        bit_count <= 4'd0;
        receiving <= 1'b0;
        done      <= 1'b0;
    end
    else begin

        // done is only high for one clock
        done <= 1'b0;

        // Wait for start bit
        if (!receiving) begin
            if (rx == 1'b0) begin
                receiving <= 1'b1;
                bit_count <= 4'd0;
            end
        end

        // Receive 8 data bits
        else begin

            if (bit_count < 8) begin
                shift_reg <= {rx, shift_reg[7:1]};
                bit_count <= bit_count + 1;
            end

            // Finished receiving
            else begin
                data      <= shift_reg;
                done      <= 1'b1;
                receiving <= 1'b0;
            end

        end
    end
end

endmodule