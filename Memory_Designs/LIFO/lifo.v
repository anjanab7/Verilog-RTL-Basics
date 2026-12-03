module syn_lifo #(
    parameter M = 16,
    parameter N = 32
)(
    input clk,
    input rst_n,

    input push,
    input [(M*8)-1:0] wr_data,
    output full,

    input pop,
    output reg [(M*8)-1:0] rd_data,
    output empty
);

localparam PTR_WIDTH = (N > 1) ? $clog2(N) : 1;
localparam COUNT_WIDTH = $clog2(N+1);

reg [(M*8)-1:0] stack_mem [0:N-1];

reg [PTR_WIDTH-1:0] sp;
reg [COUNT_WIDTH-1:0] count;

assign empty = (count == 0);
assign full = (count == N);

// PUSH operation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        sp <= 0;
    end
    else if (push && !full) begin
        stack_mem[sp] <= wr_data;
        sp <= sp + 1;
    end
    else if (pop && !empty) begin
        sp <= sp - 1;
    end
end

// POP operation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        rd_data <= 0;
    end
    else if (pop && !empty) begin
        rd_data <= stack_mem[sp - 1'b1];
    end
end

// Counter
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        count <= 0;
    end
    else begin
        case ({push && !full, pop && !empty})
            2'b10: count <= count + 1;
            2'b01: count <= count - 1;
            default: count <= count;
        endcase
    end
end

endmodule
