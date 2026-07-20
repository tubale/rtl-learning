module uart_trans(
    input clk,
    input rst,
    input start,
    input [7:0] data,

    output reg tx,
    output reg busy
);

reg [7:0] shift_reg;
reg [3:0] bit_count;

always @(posedge clk) begin
    if (rst) begin
        tx        <= 1'b1;      // UART idle is HIGH
        busy      <= 1'b0;
        shift_reg <= 8'b0;
        bit_count <= 4'd0;
    end
    else begin

        // Load new data when idle
        if (start && !busy) begin
            busy      <= 1'b1;
            shift_reg <= data;
            bit_count <= 4'd0;
            tx        <= 1'b0;          // Start bit
        end

        // Currently transmitting
        else if (busy) begin

            // Send data bits
            if (bit_count < 8) begin
                tx        <= shift_reg[0];                 // Send LSB first
                shift_reg <= {1'b0, shift_reg[7:1]};       // Right shift
                bit_count <= bit_count + 1;
            end

            // Send stop bit
            else begin
                tx        <= 1'b1;
                busy      <= 1'b0;
            end
        end
    end
end

endmodule