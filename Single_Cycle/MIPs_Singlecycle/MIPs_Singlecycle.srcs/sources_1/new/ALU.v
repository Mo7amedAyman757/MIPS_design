`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/02/2026 11:08:01 PM
// Design Name: 
// Module Name: ALU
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


module ALU(
    input [2:0] alucontrol,
    input [31:0] src1,
    input [31:0] src2,
    output zero,
    output reg [31:0] alu_res
    );
    
    always @(*) begin
        case(alucontrol)
            3'b010: alu_res = src1 + src2;
            3'b110: alu_res = src1 - src2; 
            3'b000: alu_res = src1 & src2;
            3'b001: alu_res = src1 | src2;
            3'b111: alu_res = src1 < src2;
            default: alu_res = src1 + src2;
        endcase
    end
    
    assign zero = (alu_res == 32'b0);
    
endmodule
