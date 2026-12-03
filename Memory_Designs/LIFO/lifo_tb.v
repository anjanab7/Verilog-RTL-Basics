
module syn_lifo_tb;

parameter M = 16;
parameter N = 32;

reg clk;
reg rst_n;
reg push;
reg [(M*8)-1:0] wr_data;
wire full;

reg pop;
wire [(M*8)-1:0] rd_data;
wire empty;

syn_lifo #(
    .M(M),
    .N(N)
) uut (
    .clk(clk),
    .rst_n(rst_n),
    .push(push),
    .wr_data(wr_data),
    .full(full),
    .pop(pop),
    .rd_data(rd_data),
    .empty(empty)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("syn_lifo.vcd");
    $dumpvars(1);

    $monitor($time,
        " clk=%b, rst_n=%b, push=%b, wr_data=%h, pop=%b, rd_data=%h, full=%b, empty=%b, sp=%0d, count=%0d",
        clk, rst_n, push, wr_data, pop, rd_data, full, empty,
        uut.sp, uut.count
    );

    clk = 0;
    rst_n = 0;
    push = 0;
    pop = 0;
    wr_data = 0;

    #10;
    rst_n = 1;

    #10;

    // PUSH operation

    push = 1;
    wr_data = 128'h11111111111111111111111111111111;
    #10;

    wr_data = 128'h22222222222222222222222222222222;
    #10;

    wr_data = 128'h33333333333333333333333333333333;
    #10;

    wr_data = 128'h44444444444444444444444444444444;
    #10;

    push = 0;

    #10;

    // POP operation

    pop = 1;
    #10;
    #10;
    #10;
    #10;

    pop = 0;

    #20;

    $finish;

end

endmodule
