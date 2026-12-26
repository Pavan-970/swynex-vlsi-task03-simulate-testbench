// Small registered gate. Synchronous, active-high reset with priority.
module controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  q
);
    // Written as one expression so an unknown (x) input is not hidden by if/else.
    always @(posedge clk)
        q <= ~reset & enable & input_a & input_b;
endmodule
