`timescale 1ns / 1ps

module control_blk_mem(
    input clk,
    input rd,
    input reset,
    output reg [15:0] read_address
);
    
    always @(posedge clk) begin
        if (reset) begin
            read_address <= 0;
        end
        else if (rd) begin
            if (read_address == 63999) begin
                read_address <= 0;
            end
            else begin
                read_address <= read_address + 1;
            end
        end
        else begin
            read_address <= read_address;  
        end
    end
    
endmodule

