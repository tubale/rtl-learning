module register_file(
    input clk,
    input rst,

    input write_en,

    input [1:0] write_addr,
    input [7:0] write_data,

    input [1:0] read_addr1,
    input [1:0] read_addr2,

    output reg [7:0] read_data1,
    output reg [7:0] read_data2
);

// Four 8-bit registers
reg [7:0] registers [0:3];

integer i;

always @(posedge clk) begin
    if (rst) begin
        for(i = 0; i < 4; i = i + 1)
            registers[i] <= 8'd0;
    end
    else begin
        if(write_en)
            registers[write_addr] <= write_data;
    end
end

// Read Port 1
always @(*) begin
    read_data1 = registers[read_addr1];
end

// Read Port 2
always @(*) begin
    read_data2 = registers[read_addr2];
end

endmodule