`timescale 1ns / 1ps

module IF_ID_Reg(
    input clk,
    input rst,
    input reg_write_in_IF_ID,
    input mem_write_in_IF_ID,
    input mem_read_in_IF_ID,
    input mem_to_reg_in_IF_ID,
    input alu_src_in_IF_ID,
    input return_write_in_IF_ID,
    input [1:0] alu_op_in_IF_ID,
    input [4:0] read_reg_1_in_IF_ID,
    input [4:0] read_reg_2_in_IF_ID,
    input [4:0] write_reg_in_IF_ID,
    input [2:0] func3_in_IF_ID,
    input [6:0] func7_in_IF_ID,
    input [31:0] imm_in_IF_ID,
    input [31:0] ra_in_IF_ID,
    input branch_in_IF_ID,
    input jalr_in_IF_ID,
    input [31:0] pc_x_in_IF_ID,
    input IF_ID_stall,
    input flush,
    input [1:0] write_addr_in_IF_ID,
    input pc_src_pred_in_IF_ID,
    
    output reg reg_write_out_IF_ID,
    output reg mem_write_out_IF_ID,
    output reg mem_read_out_IF_ID,
    output reg mem_to_reg_out_IF_ID,
    output reg alu_src_out_IF_ID,
    output reg return_write_out_IF_ID,
    output reg [1:0] alu_op_out_IF_ID,
    output reg [4:0] read_reg_1_out_IF_ID,
    output reg [4:0] read_reg_2_out_IF_ID,
    output reg [4:0] write_reg_out_IF_ID,
    output reg [2:0] func3_out_IF_ID,
    output reg [6:0] func7_out_IF_ID,
    output reg [31:0] imm_out_IF_ID,
    output reg [31:0] ra_out_IF_ID,
    output reg branch_out_IF_ID,
    output reg jalr_out_IF_ID,
    output reg [31:0] pc_x_out_IF_ID,
    output reg [1:0] write_addr_out_IF_ID,
    output reg pc_src_pred_out_IF_ID
    );
    
    wire IF_ID_clk;
    and IF0(IF_ID_clk,clk,(!IF_ID_stall));
    
    always @(posedge IF_ID_clk or negedge rst)begin
        if(!rst || !flush)begin
            reg_write_out_IF_ID <= 0;
            mem_write_out_IF_ID <= 0;
            mem_read_out_IF_ID <= 0;
            mem_to_reg_out_IF_ID <= 0;
            alu_src_out_IF_ID <= 0;
            return_write_out_IF_ID <= 0;
            alu_op_out_IF_ID <= 0;
            read_reg_1_out_IF_ID <= 0;
            read_reg_2_out_IF_ID <= 0;
            write_reg_out_IF_ID <= 0;
            func3_out_IF_ID <= 0;
            func7_out_IF_ID <= 0;
            imm_out_IF_ID <= 0;
            ra_out_IF_ID <= 0;
            branch_out_IF_ID <= 0;
            jalr_out_IF_ID <= 0;
            pc_x_out_IF_ID <= 0;
            write_addr_out_IF_ID <= 0;
            pc_src_pred_out_IF_ID <= 0;
        end
        else begin
            reg_write_out_IF_ID <= reg_write_in_IF_ID;
            mem_write_out_IF_ID <= mem_write_in_IF_ID;
            mem_read_out_IF_ID <= mem_read_in_IF_ID;
            mem_to_reg_out_IF_ID <= mem_to_reg_in_IF_ID;
            alu_src_out_IF_ID <= alu_src_in_IF_ID;
            return_write_out_IF_ID <= return_write_in_IF_ID;
            alu_op_out_IF_ID <= alu_op_in_IF_ID;
            read_reg_1_out_IF_ID <= read_reg_1_in_IF_ID;
            read_reg_2_out_IF_ID <= read_reg_2_in_IF_ID;
            write_reg_out_IF_ID <= write_reg_in_IF_ID;
            func3_out_IF_ID <= func3_in_IF_ID;
            func7_out_IF_ID <= func7_in_IF_ID;
            imm_out_IF_ID <= imm_in_IF_ID;
            ra_out_IF_ID <= ra_in_IF_ID;
            branch_out_IF_ID <= branch_in_IF_ID;
            jalr_out_IF_ID <= jalr_in_IF_ID;
            pc_x_out_IF_ID <= pc_x_in_IF_ID;
            write_addr_out_IF_ID <= write_addr_in_IF_ID;
            pc_src_pred_out_IF_ID <= pc_src_pred_in_IF_ID;
        end
    end
endmodule
