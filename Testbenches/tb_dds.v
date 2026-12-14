`timescale 1ns / 1ps
module tb_dds();
    reg clk;
    reg [31:0] phase_in;
    
    
    PL_Module pl_inst1( .clk(clk),
                        .phase_in(phase_in),
                        .PL_axi_en(),
                        .PL_ready(),
                        .PL_en(),
                        .PL_frame_size() 
    );
    
    initial begin
    clk = 0;
    phase_in=32'h40000000;
    end
    
    always #5 clk = ~clk;

endmodule
