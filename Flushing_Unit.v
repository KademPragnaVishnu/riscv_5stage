`timescale 1ns / 1ps

module Flushing_Unit(
    input [31:0] pc_x_out_ID_EX,
    input [31:0] ra_out_ID_EX,//This is pc_4
    input pc_src_actual,
    input pc_src_pred,
    output flush,
    output reg [31:0] pc_after_flush
    );
    
    assign flush = (pc_src_actual != pc_src_pred) ? 1'b0:1'b1;

    always @(*)begin
        if(flush==0)begin
            pc_after_flush = pc_src_actual ? pc_x_out_ID_EX : ra_out_ID_EX;
        end
    end
    
endmodule
