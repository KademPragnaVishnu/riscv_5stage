`timescale 1ns / 1ps

module Satn_Counter(

    input branch_out_ID_EX,
    input flush,
    input [1:0] BHT_write_out,
    output reg [1:0] BHT_in_new
    );
    
//Flush = 0; Wrong Prediction
//Flush = 1; Right Prediction
    
    always @(branch_out_ID_EX,flush)begin
        if(branch_out_ID_EX)begin
            if(flush==0)begin
                case(BHT_write_out)
                    2'b00: BHT_in_new <= 2'b01;//Strong NT to Weak NT
                    2'b01: BHT_in_new <= 2'b10;//Weak NT to Weak T
                    2'b10: BHT_in_new <= 2'b01;//Weak T to Weak NT
                    2'b11: BHT_in_new <= 2'b10;//Strong T to Weak T
                 endcase
            end
            else begin
                case(BHT_write_out)
                    2'b00: BHT_in_new <= 2'b00;//Strong NT to Strong NT
                    2'b01: BHT_in_new <= 2'b00;//Weak NT to Strong NT
                    2'b10: BHT_in_new <= 2'b11;//Weak T to Strong NT
                    2'b11: BHT_in_new <= 2'b11;//Strong T to Strong T
                endcase
            end
        end    
    end      
    
endmodule
