`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 12:43:45 PM
// Design Name: 
// Module Name: J_LMUX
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


module J_LMUX(
    input wire [31 : 0] ALUResult,
    input wire [31 : 0] ReadData,
    input wire [31 : 0] PCPlus4,
    input wire [1 : 0] ResultSrc,
    output reg [31 : 0] Result
    );
    
    always @(*) begin
        case (ResultSrc)
            2'b00: Result = ALUResult; 
            2'b01: Result = ReadData;   
            2'b10: Result = PCPlus4;     
            default: Result = 32'b0; 
        endcase
    end
    
endmodule