`timescale 1ns / 1ps

module ID_EX_Reg(
    input clk,
    input rst,
    input reg_write_in_ID_EX,
    input mem_write_in_ID_EX,
    input mem_read_in_ID_EX,
    input mem_to_reg_in_ID_EX,
    input alu_src_in_ID_EX,
    input return_write_in_ID_EX,
    input [1:0] alu_op_in_ID_EX,
    input [4:0] read_reg_1_in_ID_EX,
    input [4:0] read_reg_2_in_ID_EX,
    input [4:0] write_reg_in_ID_EX,
    input [2:0] func3_in_ID_EX,
    input [6:0] func7_in_ID_EX,
    input [31:0] imm_in_ID_EX,
    input [31:0] data_1_in_ID_EX,
    input [31:0] data_2_in_ID_EX,
    input [31:0] ra_in_ID_EX,
    input branch_in_ID_EX,
    input jalr_in_ID_EX,
    input [31:0] pc_x_in_ID_EX,
    input flush,
    input [1:0] write_addr_in_ID_EX,
    input pc_src_pred_in_ID_EX,
    
    output reg reg_write_out_ID_EX,
    output reg mem_write_out_ID_EX,
    output reg mem_read_out_ID_EX,
    output reg mem_to_reg_out_ID_EX,
    output reg alu_src_out_ID_EX,
    output reg return_write_out_ID_EX,
    output reg [1:0] alu_op_out_ID_EX,
    output reg [4:0] read_reg_1_out_ID_EX,
    output reg [4:0] read_reg_2_out_ID_EX,
    output reg [4:0] write_reg_out_ID_EX,
    output reg [2:0] func3_out_ID_EX,
    output reg [6:0] func7_out_ID_EX,
    output reg [31:0] imm_out_ID_EX,
    output reg [31:0] data_1_out_ID_EX,
    output reg [31:0] data_2_out_ID_EX,
    output reg [31:0] ra_out_ID_EX,
    output reg branch_out_ID_EX,
    output reg jalr_out_ID_EX,
    output reg [31:0] pc_x_out_ID_EX,
    output reg [1:0] write_addr_out_ID_EX,
    output reg pc_src_pred_out_ID_EX
    );
    
    always @(posedge clk or negedge rst)begin
        if(!rst || !flush)begin
            reg_write_out_ID_EX <= 0;
            mem_write_out_ID_EX <= 0;
            mem_read_out_ID_EX <= 0;
            mem_to_reg_out_ID_EX <= 0;
            alu_src_out_ID_EX <= 0;
            return_write_out_ID_EX <= 0;
            alu_op_out_ID_EX <= 0;
            read_reg_1_out_ID_EX <= 0;
            read_reg_2_out_ID_EX <= 0;
            write_reg_out_ID_EX <= 0;
            func3_out_ID_EX <= 0;
            func7_out_ID_EX <= 0;
            imm_out_ID_EX <= 0;
            data_1_out_ID_EX <= 0;
            data_2_out_ID_EX <= 0;
            ra_out_ID_EX <= 0;
            branch_out_ID_EX <= 0;
            jalr_out_ID_EX <= 0;
            pc_x_out_ID_EX <= 0;
            write_addr_out_ID_EX <= 0;
            pc_src_pred_out_ID_EX <= 0;
        end
        else begin
            reg_write_out_ID_EX <= reg_write_in_ID_EX;
            mem_write_out_ID_EX <= mem_write_in_ID_EX;
            mem_read_out_ID_EX <= mem_read_in_ID_EX;
            mem_to_reg_out_ID_EX <= mem_to_reg_in_ID_EX;
            alu_src_out_ID_EX <= alu_src_in_ID_EX;
            return_write_out_ID_EX <= return_write_in_ID_EX;
            alu_op_out_ID_EX <= alu_op_in_ID_EX;
            read_reg_1_out_ID_EX <= read_reg_1_in_ID_EX;
            read_reg_2_out_ID_EX <= read_reg_2_in_ID_EX;
            write_reg_out_ID_EX <= write_reg_in_ID_EX;
            func3_out_ID_EX <= func3_in_ID_EX;
            func7_out_ID_EX <= func7_in_ID_EX;
            imm_out_ID_EX <= imm_in_ID_EX;
            data_1_out_ID_EX <= data_1_in_ID_EX;
            data_2_out_ID_EX <= data_2_in_ID_EX;
            ra_out_ID_EX <= ra_in_ID_EX;
            branch_out_ID_EX <= branch_in_ID_EX;
            jalr_out_ID_EX <= jalr_in_ID_EX;
            pc_x_out_ID_EX <= pc_x_in_ID_EX;
            write_addr_out_ID_EX <= write_addr_in_ID_EX;
            pc_src_pred_out_ID_EX <= pc_src_pred_in_ID_EX;
        end
    end
    
endmodule
