module syn_fifo #(
    parameter M = 16,
    parameter N = 32
)(
    input clk,
    input rst_n,
    
    input wr_en,
    input [(M*8)-1:0] wr_data,
    output full,
    
    input rd_en,
    output reg [(M*8)-1:0] rd_data,
    output empty
);

  localparam PTR_WIDTH = $clog2(N); //c:cieling
  localparam COUNT_WIDTH = $clog2(N+1);

reg [(M*8)-1:0] fifo_mem [0:N-1];
reg [PTR_WIDTH-1:0] wr_ptr;
reg [PTR_WIDTH-1:0] rd_ptr;
reg [COUNT_WIDTH-1:0] count;

assign empty = (count == 0);
assign full = (count == N);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        wr_ptr <= 0;
    end
    else if (wr_en && !full) begin
        fifo_mem[wr_ptr] <= wr_data;
        wr_ptr <= wr_ptr + 1;
    end
end

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        rd_ptr <= 0;
        rd_data <= 0;
    end
    else if (rd_en && !empty) begin
        rd_data <= fifo_mem[rd_ptr];
        rd_ptr <= rd_ptr + 1;
    end
end

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        count <= 0;
    end
    else if (wr_en && !full && rd_en && !empty) begin
        count <= count;
    end
    else if (wr_en && !full) begin
        count <= count + 1;
    end
    else if (rd_en && !empty) begin
        count <= count - 1;
    end
end

endmodule 
