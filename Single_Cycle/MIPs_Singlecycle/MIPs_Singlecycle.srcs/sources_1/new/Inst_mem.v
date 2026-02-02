`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/02/2026 10:34:08 PM
// Design Name: 
// Module Name: Inst_mem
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


module Inst_mem(
    input clk,
    input [31:0] Addr,
    output reg [31:0] RD
    );

    reg [7:0] mem [0:3*1023];
    initial 
        $readmemh("inst_mem.mem",mem);
    
    always @(posedge clk) begin 
        RD <= {mem[Addr+3],mem[Addr+2],mem[Addr+1],mem[Addr]};
    end
endmodule
