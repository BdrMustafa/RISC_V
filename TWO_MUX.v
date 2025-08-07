`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 12:16:25 PM
// Design Name: 
// Module Name: TWO_MUX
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


module TWO_MUX
#(parameter N =4)
(
    input [N-1:0] i0,i1 ,
    input sel,
    output [N-1:0] O 
    );
    
    assign O = (sel)? i1 : i0;
endmodule
