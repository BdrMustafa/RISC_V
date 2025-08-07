`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 12:38:54 PM
// Design Name: 
// Module Name: Adder_Target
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


module Adder_Target(PC, ImmExt, PCTarget);

    input  signed [31:0] PC;
    input  signed [31:0] ImmExt;
    output signed [31:0] PCTarget;

    assign PCTarget = PC + ImmExt;

endmodule
