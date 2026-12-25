`timescale 1ns / 1ps

module EX_MEM_Reg(
    input clk,
    input rst,
    input reg_write_in_EX_MEM,
    input mem_write_in_EX_MEM,
    input mem_read_in_EX_MEM,
    input mem_to_reg_in_EX_MEM,
    input return_write_in_EX_MEM,
    input [31:0] alu_result_in_EX_MEM,
    input [4:0] write_reg_in_EX_MEM,
    input [31:0] data_2_in_EX_MEM,
    input [31:0] ra_in_EX_MEM,
    
    output reg reg_write_out_EX_MEM,
    output reg mem_write_out_EX_MEM,
    output reg mem_read_out_EX_MEM,
    output reg mem_to_reg_out_EX_MEM,
    output reg return_write_out_EX_MEM,
    output reg [31:0] alu_result_out_EX_MEM,
    output reg [4:0] write_reg_out_EX_MEM,
    output reg [31:0] data_2_out_EX_MEM,
    output reg [31:0] ra_out_EX_MEM
    );
    
    always @(posedge clk or negedge rst)begin
        if(!rst)begin
            reg_write_out_EX_MEM <= 0;
            mem_write_out_EX_MEM <= 0;
            mem_read_out_EX_MEM <= 0;
            mem_to_reg_out_EX_MEM <= 0;
            return_write_out_EX_MEM <= 0;
            alu_result_out_EX_MEM <= 0;
            write_reg_out_EX_MEM <= 0;
            data_2_out_EX_MEM <= 0;
            ra_out_EX_MEM <= 0;
        end
        else begin
            reg_write_out_EX_MEM <= reg_write_in_EX_MEM;
            mem_write_out_EX_MEM <= mem_write_in_EX_MEM;
            mem_read_out_EX_MEM <= mem_read_in_EX_MEM;
            mem_to_reg_out_EX_MEM <= mem_to_reg_in_EX_MEM;
            return_write_out_EX_MEM <= return_write_in_EX_MEM;
            alu_result_out_EX_MEM <= alu_result_in_EX_MEM;
            write_reg_out_EX_MEM <= write_reg_in_EX_MEM;
            data_2_out_EX_MEM <= data_2_in_EX_MEM; 
            ra_out_EX_MEM <= ra_in_EX_MEM;
        end
    end
    
endmodule
