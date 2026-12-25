`timescale 1ns / 1ps

module State_Prediction(
    input [1:0] BHT_out,
    input branch_IF,
    output reg pc_src_pred
    );
    
    always @(*)begin
        if(branch_IF)begin
            case(BHT_out)
                2'b00: pc_src_pred <= 1'b0;//Strong NT
                2'b01: pc_src_pred <= 1'b0;//Weak NT
                2'b10: pc_src_pred <= 1'b1;//Weak T
                2'b11: pc_src_pred <= 1'b1;//Strong T
            endcase
        end
        else pc_src_pred <= 1'b0;
    end
    
endmodule
