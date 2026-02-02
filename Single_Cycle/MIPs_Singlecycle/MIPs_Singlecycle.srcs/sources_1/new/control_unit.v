`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/02/2026 10:41:07 PM
// Design Name: 
// Module Name: control_unit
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


module control_unit(
    input [5:0] opcode,
    input [5:0] funct,
    output reg memtoreg,
    output reg memwrite,
    output reg branch,
    output reg [2:0] Alucontrol,
    output reg Alusrc,
    output reg RegDst,
    output reg RegWr,
    output reg jmp
    );
    
    reg [1:0] Aluop;
    
    always @(*) begin
        case(opcode) 
            6'b000000:begin
                 RegWr =1; RegDst = 1; Alusrc = 0; branch = 0; memwrite = 0; memtoreg = 0; Aluop = 2'b10; jmp = 0;
                 end
            6'b100011:begin
                 RegWr =1; RegDst = 0; Alusrc = 1; branch = 0; memwrite = 0; memtoreg = 1; Aluop = 2'b00; jmp = 0;
                 end
            6'b101011:begin
                 RegWr =0; RegDst = 0; Alusrc = 1; branch = 0; memwrite = 1; memtoreg = 0; Aluop = 2'b00; jmp = 0;
                 end
            6'b000100:begin
                 RegWr =0; RegDst = 0; Alusrc = 0; branch = 1; memwrite = 0; memtoreg = 0; Aluop = 2'b01; jmp = 0;
                 end
            6'b001000:begin
                 RegWr =1; RegDst = 0; Alusrc = 1; branch = 0; memwrite = 0; memtoreg = 0; Aluop = 2'b00; jmp = 0;
                 end
            6'b000010:begin
                 RegWr =0; RegDst = 0; Alusrc = 0; branch = 0; memwrite = 0; memtoreg = 0; Aluop = 2'b00; jmp = 1;
                 end
            default: begin
                RegWr =0; RegDst = 0; Alusrc = 0; branch = 0; memwrite = 0; memtoreg = 0; Aluop = 2'b00; jmp = 1;
                end
        endcase
    end
    
    always @(*)
    begin
        casex({Aluop,funct})
            8'b00_xxxxxx: Alucontrol = 3'b010;   
            8'bx1_xxxxxx: Alucontrol = 3'b110;
            8'b1x_100000: Alucontrol = 3'b010;
            8'b1x_100010: Alucontrol = 3'b110;
            8'b1x_100100: Alucontrol = 3'b000;
            8'b1x_100101: Alucontrol = 3'b001;
            8'b1x_101010: Alucontrol = 3'b111;
            default: Alucontrol = 3'b010; 
        endcase
    end
    
endmodule
