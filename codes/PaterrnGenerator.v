`timescale 1ns / 1ps

module PaterrnGenerator(
    input  clk,
    input  axi_en,
    input  ready,
    input  reset,
    input  en,
    input  [9:0] frame_size,
    
    output reg [31:0] M_AXIS  
);
    
    // Internal signals
    wire [31:0] lfsr_q;
    wire [31:0] brom_data;
    wire [9:0] counter;
    wire [9:0] counte_all;
    wire valid, last, rst_counter, rst_counte_all, inc, inc_counte_all, rst_lfsr, rd;
    wire [15:0] read_address;  
    
    blk_mem_gen_0 bram_inst1 (
        .clka(clk),
        .ena(rd),
        .addra(read_address),  
        .douta(brom_data)      
    );

    // LFSR
    lfsr lfsr_inst (
        .clk(clk),
        .reset(rst_lfsr),
        .q(lfsr_q)
    );

    // Counter
    counter #(.WIDTH(16)) counter_inst (
        .clk(clk),
        .inc(inc),
        .counter(counter),
        .rst_counter(rst_counter)
    );

    // Delay Counter
    counte_all #(.WIDTH(16)) counter2_inst (
        .clk(clk),
        .inc(inc_counte_all),
        .counter(counte_all),
        .rst_counter(rst_counte_all)
    );

    // Controller  
    controller fsm_inst (
        .clk(clk),
        .axi_en(axi_en),
        .counter(counter),
        .ready(ready),
        .en(en),
        .counte_all(counte_all),
        .frame_size(frame_size),
        .last(last),
        .valid(valid),
        .rst_counter(rst_counter),
        .rst_counte_all(rst_counte_all),
        .inc_counter(inc),
        .inc_counte_all(inc_counte_all),
        .rst_lfsr(rst_lfsr),
        .rd(rd),
        .read_address(read_address) 
    );

    // Output MUX
    always @(*) begin 
        if (en)
            M_AXIS = brom_data; 
        else
            M_AXIS = lfsr_q;
    end

    
endmodule