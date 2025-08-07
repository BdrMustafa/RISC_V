`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 12:19:18 PM
// Design Name: 
// Module Name: THREE_MUX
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


module THREE_MUX#(parameter N =4)
(
    input [N-1:0] i0,i1 ,i2,
    input sel0,sel1,
    output [N-1:0] O 
    );
  /*  reg [N-1:0] O1 ;
    always @ (sel0,sel1) begin
        case ({sel0,sel1}) 
           2'b00 : O1 <= i0 ;
           2'b01 : O1 <= i1 ;
           2'b10 : O1 <= i2  ;
           default : O1 <= 0 ;
        endcase 
    end
    assign O = O1 ;*/
    
    
   assign O = (sel1)? i2 : (sel0) ? i1 : i0 ;
   // assign O = ( {sel0,sel1} == 0 )? i0 : ({sel0,sel1} == 1) ? i1 : ({sel0,sel1} == 2)? i2 :0 ;
endmodule
