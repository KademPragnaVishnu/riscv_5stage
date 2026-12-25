`timescale 1ns / 1ps

module Fwd_Unit(
    input [4:0] read_reg_1_out_ID_EX,
    input [4:0] read_reg_2_out_ID_EX,
    input [4:0] write_reg_out_EX_MEM,
    input [4:0] write_reg_out_MEM_WB,
    input reg_write_out_EX_MEM,
    input reg_write_out_MEM_WB,
    output reg [1:0] forward_read_reg_1,
    output reg [1:0] forward_read_reg_2
    );
    
//-------------------------------------------------------Forward rs1-------------------------------------------------------------
    wire condition_A_1,condition_B_1;
    
    assign condition_A_1 = (reg_write_out_EX_MEM) && (write_reg_out_EX_MEM != 0) && (write_reg_out_EX_MEM == read_reg_1_out_ID_EX);
    assign condition_B_1 = (reg_write_out_MEM_WB) && (write_reg_out_MEM_WB != 0) && (write_reg_out_MEM_WB == read_reg_1_out_ID_EX);
    
    always @(*)begin
        case({condition_B_1,condition_A_1})
            2'b00: forward_read_reg_1 = 2'b00;
            2'b01: forward_read_reg_1 = 2'b01;
            2'b10: forward_read_reg_1 = 2'b10;
            2'b11: forward_read_reg_1 = 2'b01;
        endcase
    end
    
//-------------------------------------------------------Forward rs2-------------------------------------------------------------
    wire condition_A_2,condition_B_2;
    
    assign condition_A_2 = (reg_write_out_EX_MEM) && (write_reg_out_EX_MEM != 0) && (write_reg_out_EX_MEM == read_reg_2_out_ID_EX);
    assign condition_B_2 = (reg_write_out_MEM_WB) && (write_reg_out_MEM_WB != 0) && (write_reg_out_MEM_WB == read_reg_2_out_ID_EX);
        
    always @(*)begin
        case({condition_B_2,condition_A_2})
            2'b00: forward_read_reg_2 = 2'b00;
            2'b01: forward_read_reg_2 = 2'b01;
            2'b10: forward_read_reg_2 = 2'b10;
            2'b11: forward_read_reg_2 = 2'b01;
        endcase
    end
    
endmodule
