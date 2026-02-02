`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/02/2026 10:27:26 PM
// Design Name: 
// Module Name: reg_file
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


module reg_file(
    input clk,
    input [4:0] rd_Addr1,rd_Addr2,rd_Addr3,
    input WE3,
    input [31:0] WD3,
    output [31:0] RD1, RD2
    );
    
    reg [31:0] regfile [0:31];
    
    always @(posedge clk) begin
        if(WE3 && rd_Addr3 != 5'b0)
            regfile[rd_Addr3]  <= WD3;
    end
    
    assign RD1 = (rd_Addr1 == 5'b0)? 32'b0 : regfile[rd_Addr1];
    assign RD2 = (rd_Addr2 == 5'b0)? 32'b0 : regfile[rd_Addr2];
    
endmodule
