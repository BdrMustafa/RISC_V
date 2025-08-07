`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 12:44:55 PM
// Design Name: 
// Module Name: PCMUX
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


module PCMUX(
    input wire [31 : 0] pc_plus4,
    input wire [31 : 0] PCTarget,
    input wire pcsrc ,
    output wire [31 : 0] pc_next
);
assign pc_next = (pcsrc) ? PCTarget : pc_plus4;
endmodule