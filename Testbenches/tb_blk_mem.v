`timescale 1ns / 1ps

module tb_blk_mem();
    
    reg clk;
    reg rd;
    reg [15:0] add;  
    
    wire [31:0] brom;
    
    blk_mem_gen_0 bram_inst (
        .clka(clk),
        .ena(rd),
        .addra(add),
        .douta(brom)
    );
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  
    end
    
    initial begin
        rd = 0;
        add = 0;
        #20;
        
        rd = 1;
        add = 16'd0;
        #20;  
		
		for (integer i = 0; i <= 64000; i = i + 1) begin
            add = i;  // Set address
            #10;
		end
		
        #100;
        $finish;
    end
    
endmodule