`timescale 1ns / 1ps

module Stalling_Unit(
    input [4:0] read_reg_1_out_IF_ID,
    input [4:0] read_reg_2_out_IF_ID,
    input [4:0] write_reg_out_ID_EX,
    input mem_read_out_ID_EX,
    output pc_stall,
    output IF_ID_stall
    );
    
    wire stall;
    assign stall = (mem_read_out_ID_EX) && ((read_reg_1_out_IF_ID == write_reg_out_ID_EX) || (read_reg_2_out_IF_ID == write_reg_out_ID_EX));
    
    assign pc_stall = stall;
    assign IF_ID_stall = stall;
    
endmodule
