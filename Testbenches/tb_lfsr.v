`timescale 1ns / 1ps
module tb_lfsr();

	reg clk;
	reg reset;
	wire [31:0] o;

	lfsr lfsr_inst(.clk(clk),
				   .reset(reset),
				   .q(o)
				);
				
	initial clk=0;
    always #10 clk = ~clk; 

    initial begin
		reset=1;
		#20;
		
		reset=0;
		#100;
		
		$stop;
	end

endmodule
