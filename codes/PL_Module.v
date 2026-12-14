`timescale 1ns / 1ps
module PL_Module(
    input clk,
    input  PL_axi_en,
    input  PL_ready,
    input  PL_en,
    input  [11:0] PL_frame_size,
	input reset,
	input [31:0] phase_in,
	//output [31:0] Concat
	output [31:0] pl_out
    );
    
    wire [31 : 0] PL_M_AXIS;
    wire [31:0] data_out;
    wire [63:0] MUL1;
    wire [63:0] MUL2;
    wire [31:0] Concat;

    
    clk_wiz clk_inst (
        .clk_in1(clk),
        .reset(reset),
		.locked(open),
        .clk_out1(clk_out1),
        .clk_out2(clk_out2)
    );
    
    //valid_in == 1'b1;
    dds_compiler dds_inst(.aclk (clk_out1),
                          .s_axis_phase_tvalid (1'b1),
                          .s_axis_phase_tdata (phase_in),
                          .m_axis_data_tvalid (open),
                          .m_axis_data_tdata (data_out),
                          .m_axis_phase_tvalid (open),
                          .m_axis_phase_tdata(open)
                          );
                          
    PaterrnGenerator paterrn_inst (.clk(clk_out1),
                     .axi_en(PL_axi_en),
                     .ready(PL_ready),
                     .en(PL_en),
					 .reset(reset),
                     .frame_size(PL_frame_size),
                     .M_AXIS(PL_M_AXIS)
    );
    
    booth_multiplier booth_mul_inst(.A(data_out),
                                    .B(PL_M_AXIS),
                                    .P(MUL1)
    );
	
	assign MUL2 = data_out*PL_M_AXIS;
    
    assign Concat = {MUL2[47:32], MUL1[47:32]};
	
	
	wire [31:0] fifi_out;
	
wire w_prog_full;
	/*
	wire w_prog_full;
	wire w_rd_en;
	wire w_last;
	/*
	pl_controller pl_control_inst(.clk(clk_out2),
								  .reset(reset),
								  .prog_full(w_prog_full),
								  .rd_en(w_rd_en)
								  //.last(w_last)
								);
    */
	
    fifo_generator fifo_inst (.wr_clk(clk_out1),
                              .wr_rst(reset),
                              .rd_clk(clk_out2),
                              .rd_rst(reset),
                              .din (Concat),
                              .wr_en(1),
                              .rd_en(!w_prog_full), // when prog_full==0;
                              .dout(fifi_out),
                              .full(open),
                              .empty(open),
                              .prog_full(w_prog_full)
     );
	 
	 
    wire s_valid;
	wire s_ready;
	wire m_valid;
	wire m_ready;
	
	assign s_valid=1;
	assign m_ready=1;
    
    xfft fft_inst (.aclk(clk_out2),
                   .s_axis_config_tdata(0),
                   .s_axis_config_tvalid(1'b0),
                   .s_axis_config_tready(),
				   
                   .s_axis_data_tdata(fifi_out),
                   .s_axis_data_tvalid(s_valid),
				   
                   .s_axis_data_tready(s_ready),
                   .s_axis_data_tlast(1'b0),
				   
                   .m_axis_data_tdata(pl_out),
				   
                   .m_axis_data_tvalid(m_valid),
                   .m_axis_data_tready(m_valid),
                   .m_axis_data_tlast(),
				   
                   .event_frame_started(open),
                   .event_tlast_unexpected(open),
                   .event_tlast_missing(open),
                   .event_status_channel_halt(open),
                   .event_data_in_channel_halt(open),
                   .event_data_out_channel_halt(open)
    );
    
	
 
    
endmodule