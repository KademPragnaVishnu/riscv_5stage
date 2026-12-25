`timescale 1ns / 1ps

module mux_3(
    input [1:0] sel,
    input [31:0] i0,
    input [31:0] i1,
    input [31:0] i2,
    output reg [31:0] y
    );
    
    always @(*)begin
        case(sel)
            2'b00: y = i0;
            2'b01: y = i1;
            2'b10: y = i2;
        endcase
    end
   
endmodule
