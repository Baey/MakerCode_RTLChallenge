module sequence_detector #(
    parameter PATTERN = 4'b1011
)(
    input  wire                                clk,
    input  wire                                rst_n,
    input  wire                                data_in,
    output wire                                pattern_detected
);
localparam int PATTERN_WIDTH = 4;
logic [PATTERN_WIDTH-1:0] window = {PATTERN_WIDTH{1'b0}};

always_ff @(posedge clk) begin
    if (!rst_n) window <= {PATTERN_WIDTH{1'b0}};
    else window <= {window[PATTERN_WIDTH-2:0], data_in};
end

assign pattern_detected = (window == PATTERN);

endmodule
