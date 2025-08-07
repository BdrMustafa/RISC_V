`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 12:36:53 PM
// Design Name: 
// Module Name: ALUINPUTMUX
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ALUINPUTMUX(
input wire [31 : 0] reg_data,
    input wire [31 : 0] ImmExx ,
    input wire alu_src ,
    output wire [31:0] SrcB   
);
assign SrcB = (alu_src) ? ImmExx : reg_data ;

endmodule
