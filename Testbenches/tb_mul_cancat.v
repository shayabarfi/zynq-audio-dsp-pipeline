`timescale 1ns / 1ps
module tb_mul_cancat();

    reg clk;
    reg [31:0] phase_in;
    reg  PL_axi_en;
    reg  PL_ready;
    reg  PL_en;
    reg  [9:0] PL_frame_size;
	reg reset;
	wire [31:0] Concat;
    
    PL_Module pl_inst( .clk(clk),
                        .phase_in(phase_in),
                        .PL_axi_en(PL_axi_en),
                        .PL_ready(PL_ready),
                        .PL_en(PL_en),
                        .PL_frame_size(PL_frame_size),
						.reset(reset),
						.Concat(Concat)
    );
    
    initial begin
    clk = 0;
    phase_in=32'h40000000;
    reset=1;
    PL_axi_en=0;
    PL_ready=0;
    PL_en=0;
    PL_frame_size=5;
    #20;
    
	reset=0;
    PL_axi_en=1;
    PL_ready=1;
    PL_en=1;
    PL_frame_size=5;
    #20;
    
    end
    
    always #5 clk = ~clk;
    

endmodule

