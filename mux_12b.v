`timescale 1ns / 1ps

module mux_12b(
    input sel,
    input [11:0] i0,
    input [11:0] i1,
    output [11:0]y
    );
    
    assign y = sel ? i1:i0;
    
endmodule

