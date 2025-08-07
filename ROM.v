`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/27/2025 11:20:34 PM
// Design Name: 
// Module Name: ROM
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


module ROM
#(parameter depth =64 )
(
  input  [31:0] Address,
    output   [31:0] Data_out 
);
wire [29:0] address ;
assign address = Address [31:2];
reg [31:0] mem [63:0];
integer i ;
    initial begin
   
       
         for (i = 0 ; i < depth ; i=i+1)begin
               mem [i] = i ;
         end  
    end 
    assign Data_out = mem [address];
endmodule
