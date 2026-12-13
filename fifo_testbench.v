
module testbench;

    reg clk, rst, wr_en, rd_en;
    reg [7:0] data_in;
    wire [7:0] data_out;
    wire full, empty;

    synchronous_fifo uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        #10 rst = 0;

        // Write data
        @(negedge clk);
        wr_en = 1;
        data_in = 10;

        @(negedge clk);
        data_in = 20;

        @(negedge clk);
        data_in = 30;

        @(negedge clk);
        wr_en = 0;

        // Read data
        rd_en = 1;

        repeat (3) begin
            @(posedge clk);
            #1 $display("Read data = %0d", data_out);
        end

        @(negedge clk);
        rd_en = 0;

        #2;
        $display("FULL = %b, EMPTY = %b", full, empty);

        #10 $finish;
    end

endmodule
