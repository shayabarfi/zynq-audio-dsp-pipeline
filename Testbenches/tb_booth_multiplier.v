`timescale 1ns / 1ps
module tb_booth_multiplier();

	reg [31:0] A;
    reg [31:0] B;
    wire [63:0] P;
	
	booth_multiplier booth(
    .A(A),
    .B(B),
    .P(P)
);
	
	initial begin
		A=2;
		B=4;
		#20;
		
		A=123;
		B=75;
		#20;
		
		A=32'hb8000000;
		B=32'hfffe8002;
		#20;
	end

endmodule
