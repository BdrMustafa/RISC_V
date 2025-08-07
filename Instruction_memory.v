`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 12:42:41 PM
// Design Name: 
// Module Name: Instruction_memory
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


module Instruction_memory(
        input  [31:0] A,
        output [31:0] RD
    );
  // modeling an instruction memory with  32 bit width and 64 element depth 
  
    reg [31:0] mem [63:0]; 
    
 /* initialize the instruction memory with some instructions  
  of the program supposed to be executed on our processor from external file  */
  
    initial 
    begin
    $readmemh("inst_mem.txt", mem);
    end 
    
    /*reads the 32-bit data (i.e., instruction) 
    from that address onto the read dataoutput, RD.*/
    
    assign RD = mem [A[31:2]];
    
endmodule