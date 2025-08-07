`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/28/2025 12:47:16 PM
// Design Name: 
// Module Name: SC_32_RISC_V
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


module SC_32_RISC_V(

       input Clk,Reset
       
    );
    
   
    wire [31:0] Instr,ReadData,Pc,
                DataAdr,WriteData;
    wire MemWrite;
    RV32I_Processor Processor (
            
            .Clk(Clk),                   
            .Reset(Reset),                 
            .Instr(Instr),
            .MemWrite(MemWrite),
            .ReadData(ReadData),
            .Pc(Pc),
            .DataAdr(DataAdr),        
            .WriteData(WriteData)      
            
    );
    
     Instruction_memory Instr_mem (
    
            .A(Pc),
            .RD(Instr)
            
    );
    
    Data_Memory data_mem (
    
            .clk(Clk),     
            .we(MemWrite),      
            .a(DataAdr),
            .wd(WriteData),
            .rd(ReadData)
    );
    
endmodule