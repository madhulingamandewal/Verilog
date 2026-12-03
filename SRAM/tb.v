
module sram_8x8_tb;

    reg clk, rst, we, re;
    reg [2:0] addr;
    reg [7:0] data_in;
    wire [7:0] data_out;

    sram_8x8 dut (
        .clk(clk),
        .rst(rst),
        .we(we),
        .re(re),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial
    begin
        clk = 0;
        rst = 1;
        we = 0;
        re = 0;
        addr = 0;
        data_in = 0;

        // Reset operation
        #10;
        rst = 0;

        // WRITE operation
        we = 1;
        addr = 3'b000;
        data_in = 8'hA5;

        #10;
        addr = 3'b001;
        data_in = 8'hB6;

        #10;
        addr = 3'b010;
        data_in = 8'hC7;

        #10;
        we = 0;

        // READ operation
        re = 1;
        addr = 3'b000;

        #10;
        $display("Address=%b Data=%h", addr, data_out);

        addr = 3'b001;

        #10;
        $display("Address=%b Data=%h", addr, data_out);

        addr = 3'b010;

        #10;
        $display("Address=%b Data=%h", addr, data_out);

        // Reset again
        re = 0;
        rst = 1;

        #10;
        $display("After Reset: Data_out=%h",
                  data_out);

        rst = 0;

        #10;
        $finish;
    end

endmodule
