`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/02/2026 10:36:59 PM
// Design Name: 
// Module Name: Data_mem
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


module Data_mem(
    input clk,
    input [31:0] Addr,
    input [31:0] WD,
    input WE,
    output [31:0] RD
    );
    
    reg [7:0] mem [0:3*1023];
    
    always @(posedge clk) begin
        if(WE)
            {mem[Addr+3],mem[Addr+2],mem[Addr+1],mem[Addr]} <= WD;  
    end
    assign RD = {mem[Addr+3],mem[Addr+2],mem[Addr+1],mem[Addr]};

endmodule
