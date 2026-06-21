module ring_counter #(
    parameter COUNTER_WIDTH = 4
)(
    input  wire                                clk,
    input  wire                                rst_n,
    output wire [COUNTER_WIDTH-1:0]            count_out
);

localparam logic [COUNTER_WIDTH-1:0] MAX_VAL = $pow(2, COUNTER_WIDTH-1);

logic [COUNTER_WIDTH-1:0] counter = 1;

always_ff @(posedge clk) begin
    if (!rst_n) counter <= 1;
    else counter <= {counter[COUNTER_WIDTH-2:0], counter[COUNTER_WIDTH-1]};
end

assign count_out = counter;

endmodule
