module dual_edge_dff #(
    parameter DATA_WIDTH = 8
)(
    input  wire                                clk,
    input  wire                                rst_n,
    input  wire [DATA_WIDTH-1:0]               data_in,
    output wire [DATA_WIDTH-1:0]               data_out
);

logic [DATA_WIDTH-1:0] data_buff;

always_ff @(posedge clk, negedge clk) begin
    if (!rst_n) data_buff <= 0;
    else data_buff <= data_in;
end

assign data_out = data_buff;

endmodule
