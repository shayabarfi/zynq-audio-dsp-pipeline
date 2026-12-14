`timescale 1ns / 1ps
module lfsr #(
    parameter N = 32,
    parameter integer TAP1 = 7,
    parameter integer TAP2 = 1,
    parameter [N-1:0] SEED = 8'b00000001
)(
    input clk,
    input reset,
    output reg [N-1:0] q
);

    wire feedback;
    assign feedback = q[TAP1] ^ q[TAP2];

    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= SEED;
        else
            q <= {q[N-2:0], feedback};
    end
endmodule

