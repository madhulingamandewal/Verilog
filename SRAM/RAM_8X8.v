
module sram_8x8 (
    input clk,
    input rst,
    input we,
    input re,
    input [2:0] addr,
    input [7:0] data_in,
    output reg [7:0] data_out
);

    reg [7:0] mem [0:7];
    integer i;

    always @(posedge clk)
    begin
        if (rst)
        begin
            for (i = 0; i < 8; i = i + 1)
                mem[i] <= 8'b0;

            data_out <= 8'b0;
        end

        else if (we)
        begin
            mem[addr] <= data_in;
        end

        else if (re)
        begin
            data_out <= mem[addr];
        end
    end

endmodule
