`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 12:38:17 PM
// Design Name: 
// Module Name: Adder_4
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


module Adder_4(PC, PCPlus4);

    input  wire [31 : 0] PC;
    output wire [31 : 0] PCPlus4;
    
    assign PCPlus4 = PC +4;
    
endmodule
