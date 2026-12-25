`timescale 1ns / 1ps

module MEM_WB_Reg(
    input clk,
    input rst,
    input reg_write_in_MEM_WB,
    input mem_to_reg_in_MEM_WB,
    input return_write_in_MEM_WB,
    input [31:0] alu_result_in_MEM_WB,
    input [31:0] mem_data_in_MEM_WB,
    input [4:0] write_reg_in_MEM_WB,
    input [31:0] ra_in_MEM_WB,
    
    output reg reg_write_out_MEM_WB,
    output reg mem_to_reg_out_MEM_WB,
    output reg return_write_out_MEM_WB,
    output reg [31:0] alu_result_out_MEM_WB,
    output reg [31:0] mem_data_out_MEM_WB,
    output reg [4:0] write_reg_out_MEM_WB,
    output reg [31:0] ra_out_MEM_WB
    );
    
    always @(posedge clk or negedge rst)begin
        if(!rst)begin
            reg_write_out_MEM_WB <= 0;
            mem_to_reg_out_MEM_WB <= 0;
            return_write_out_MEM_WB <= 0;
            alu_result_out_MEM_WB <= 0;
            mem_data_out_MEM_WB <= 0;
            write_reg_out_MEM_WB <= 0;
            ra_out_MEM_WB <= 0;
        end
        else begin
            reg_write_out_MEM_WB <= reg_write_in_MEM_WB;
            mem_to_reg_out_MEM_WB <= mem_to_reg_in_MEM_WB;
            return_write_out_MEM_WB <= return_write_in_MEM_WB;
            alu_result_out_MEM_WB <= alu_result_in_MEM_WB;
            mem_data_out_MEM_WB <= mem_data_in_MEM_WB;
            write_reg_out_MEM_WB <= write_reg_in_MEM_WB;
            ra_out_MEM_WB <= ra_in_MEM_WB;
        end
    end
    
endmodule
