module ripple_counter #(
    parameter COUNTER_WIDTH = 4
)(
    input  wire                                clk,
    input  wire                                rst_n,
    output wire [COUNTER_WIDTH-1:0]            count_out
);

logic [COUNTER_WIDTH-1:0] counter_val = 0;

always_ff @(posedge clk) begin
    if (!rst_n) counter_val <= {COUNTER_WIDTH{1'b0}};
    else counter_val <= counter_val + 1'b1;
end

assign count_out = counter_val;

endmodule
