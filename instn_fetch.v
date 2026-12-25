`timescale 1ns / 1ps

module instn_fetch(
    input clk,
    input rst,
    input pc_src,
    input jalr_sel,
    input [31:0] jalr,
    input [31:0] imm,
    input [31:0] pc_EX,
    input flush,
    input [31:0] pc_after_flush,
    input pc_stall,
    output [31:0] ra,
    output [31:0] instn,
    output [31:0] pc_x,
    output [31:0] pc_out
    );
    
    wire [31:0] pc_in,pc_4,pc_s,imm_shift,pc_w_o_flush;
    
    
    prog_counter I0(clk,rst,pc_in,pc_stall,pc_out);
    pc_adder I1(pc_out, pc_4);    
    instn_mem I2(rst,pc_out,instn);
    shift_left I3(imm,imm_shift);    
    adder I4(pc_out,imm_shift,pc_s);
    mux I5(jalr_sel,pc_s,jalr,pc_x);//jal Mux
    mux I6(pc_src,pc_4,pc_x,pc_w_o_flush); //PCsrc Mux
    
    mux I7((flush==0),pc_w_o_flush,pc_after_flush,pc_in);
    
    assign ra = pc_4;//Return address for jalr
//    assign pc_in = pc_4;
    
    
endmodule
