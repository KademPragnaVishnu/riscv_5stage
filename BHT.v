`timescale 1ns / 1ps

module BHT(
    input rst,
    input [1:0] read_addr,
    input [1:0] write_addr,
    input flush,
    input branch_out_ID_EX,
    output [1:0] BHT_read_out
    );
    
    reg [1:0] BHT [3:0];   
   
    wire [1:0] BHT_write_out,BHT_in_new;
    assign BHT_write_out = BHT[write_addr];
    
    Satn_Counter B0(branch_out_ID_EX,flush,BHT_write_out,BHT_in_new);
    
    always @(negedge rst)begin
        if(!rst)begin
            BHT[0] = 2'b00;
            BHT[1] = 2'b00;
            BHT[2] = 2'b00;
            BHT[3] = 2'b00;
        end
    end
    
    always @(*)begin
        if(branch_out_ID_EX)begin
            if(flush==0)begin
                BHT[write_addr] = BHT_in_new;
            end
        end
    end
    
    assign BHT_read_out = BHT[read_addr];
    
    
endmodule
