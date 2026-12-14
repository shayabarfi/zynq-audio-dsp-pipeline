`timescale 1ns / 1ps

module tb_paterrn();
    
    reg clk;
    reg axi_en;
    reg ready;
    reg reset;
    reg en;
    reg [9:0] frame_size;
    
    wire [31:0] M_AXIS;
    
    PaterrnGenerator uut(
        .clk(clk),
        .axi_en(axi_en),
        .ready(ready),
        .reset(reset),
        .en(en),
        .frame_size(frame_size),
        .M_AXIS(M_AXIS)
    );
    
    // Clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    // Test
    initial begin
        reset = 1;
        axi_en = 0;
        ready = 0;
        en = 0;
        frame_size = 10;
        #100;
        
        reset = 0;
        #50;
        
        
        axi_en = 1;
        ready = 1;
        en = 1;
        
        #200;
        
        axi_en = 0;
        #100;
        
        axi_en = 1;
        #200;
        
        #100;
        $finish;
    end
    
    
endmodule