`timescale 1ns / 1ps

module controller (
    input wire clk,
    input wire [9:0] counter,
    input wire axi_en,
    input wire ready,
    input wire en,
    input wire [9:0] counte_all,
    input wire [9:0] frame_size, 
    
    output reg last,
    output reg valid,
    
    output reg rst_counter,
    output reg rst_counte_all,
    output reg inc_counter,
    output reg inc_counte_all,
    
    output reg rst_lfsr,
    output reg rd,
    output reg [15:0] read_address  
);

    // States
    parameter [2:0] 
    IDLE = 3'd0,
    Transaction = 3'd1,
    LastData = 3'd2,
    WAIT = 3'd3,
    DONE = 3'd4;

    reg[2:0]  p_state, n_state;

    // State register
    always @(posedge clk) begin
        if (axi_en==0)
            p_state <= IDLE;
        else
            p_state <= n_state;
    end

    // Next-state logic
    always @(*) begin
        case (p_state)
            IDLE: begin
                if (axi_en) 
                    n_state = Transaction;
                else
                    n_state = IDLE;
            end

            Transaction: begin
                if(counter == frame_size-1) 
                    n_state = LastData;
                else
                    n_state = Transaction;
            end

            WAIT: begin
                if (counter!=49)
                    n_state = WAIT;
                else
                    n_state = Transaction;
            end

            LastData: begin
                n_state = WAIT;
            end

            DONE: begin
                if (!axi_en)
                    n_state = IDLE;
                else
                    n_state = DONE;
            end
        endcase
    end

    // Output logic
    always @(*) begin
        // Defaults
        valid = 0;
        inc_counter = 0;
        rst_counter = 0;
        rst_lfsr = 0;
        last = 0;
        rd = 0;
        rst_counte_all = 0;
        inc_counte_all = 0;
        
        case (p_state)
            IDLE: begin
                rst_counter = 1;
                rst_lfsr = 1;
                rst_counte_all = 1;
            end

            Transaction: begin
                valid = 1;
                rd = 1;  
                
                if(ready) begin
                    inc_counter = 1;
                    inc_counte_all = 1;
                end
            end

            WAIT: begin
                valid = 0;
                last = 0;
                inc_counter = 1;
                inc_counte_all = 0;
                rd = 0;  
            end

            LastData: begin
                valid = 1;
                last = 1;
                rst_counter = 1;
                rd = 1;  
                
                if(ready) begin
                    inc_counte_all = 1;
                end
            end

            DONE: begin
                valid = 0;
                last = 0;
                inc_counter = 0;
                inc_counte_all = 0;
                rd = 0;
            end
        endcase
    end

    // ==================== Address Counter ====================
    always @(posedge clk) begin
        if (axi_en == 0) begin  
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
    end

endmodule