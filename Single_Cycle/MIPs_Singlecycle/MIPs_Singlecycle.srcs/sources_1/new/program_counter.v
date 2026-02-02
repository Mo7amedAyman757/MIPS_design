`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/02/2026 10:25:16 PM
// Design Name: 
// Module Name: program_counter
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


module program_counter(
    input clk,
    input reset_n,
    input [31:0] pc_in,
    output reg [31:0] pc_out
    );
    
    always @(posedge clk or negedge reset_n) begin
        if(~reset_n)
            pc_out <= 31'b0;
        else
             pc_out <= pc_in;
    end
    
endmodule
