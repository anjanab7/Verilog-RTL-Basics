module syn_fifo_tb;

parameter M = 16;
parameter N = 32;

reg clk;
reg rst_n;
reg wr_en;
reg [(M*8)-1:0] wr_data;
wire full;

reg rd_en;
wire [(M*8)-1:0] rd_data;
wire empty;

syn_fifo #(
    .M(M),
    .N(N)
) uut (
    .clk(clk),
    .rst_n(rst_n),
    .wr_en(wr_en),
    .wr_data(wr_data),
    .full(full),
    .rd_en(rd_en),
    .rd_data(rd_data),
    .empty(empty)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("syn_fifo.vcd");
    $dumpvars(1);
  $monitor($time,"clk=%b,rst_n=%b,wr_en=%b,rd_en=%b,wr_data=%h,rd_data=%h,empty=%b,full=%b",
           clk,rst_n,wr_en,rd_en,wr_data,rd_data,empty,full);
    clk = 0;
    rst_n = 0;
    wr_en = 0;
    rd_en = 0;
    wr_data = 0;

    #10;
    rst_n = 1;
    #10;
    
    wr_en = 1;
    wr_data = 128'h11111111111111111111111111111111;
    #10;
    wr_data = 128'h22222222222222222222222222222222;
    #10;
    wr_data = 128'h33333333333333333333333333333333;
    #10;
    wr_data = 128'h44444444444444444444444444444444;
    #10;
    wr_en = 0;
    #10;
    rd_en = 1;
    #50;
    rd_en = 0;
    #20;
    
    $finish;
end
endmodule

endmodule
