`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/02/2026 11:03:44 PM
// Design Name: 
// Module Name: MIPs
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


module MIPs(
    input clk,
    input reset
    );
    
    wire [31:0] pc_inst;
    wire [31:0] pc_next = pc_inst + 4;
    wire [31:0] branch_addr = pc_next + (sign_out << 2);
    
    program_counter pc_uut(
        .clk(clk),
        .reset_n(reset),
        .pc_in( jmp_sig ? {pc_next[31:28], inst_out[25:0] ,2'b00} : (branch_sig & zero_flag)? branch_addr : pc_next),
        .pc_out(pc_inst)
    );
    
    wire [31:0] inst_out; 
    Inst_mem Inst_uut(
        .clk(clk),
        .Addr(pc_inst),
        .RD(inst_out)
    );
    
    wire [31:0] rd_data1;
    wire [31:0] rd_data2;
    
    reg_file reg_uut(
        .clk(clk),
        .rd_Addr1(inst_out[25:21]),
        .rd_Addr2(inst_out[20:16]),
        .rd_Addr3(regdst_sig ? inst_out[15:11]:inst_out[20:16]),
        .WE3(regwrite_sig),
        .WD3(memreg_sig? data_out: alu_result),
        .RD1(rd_data1),
        .RD2(rd_data2)
    );
        
        wire [31:0] sign_out;
        
        sign_extend sign_uut(
        .inst_imm(inst_out[15:0]),
        .sign_imm(sign_out)
    );
        
        wire zero_flag;
        wire [31:0] alu_result;
        
        ALU alu_uut(
        .alucontrol(aluctrl_sig),
        .src1(rd_data1),
        .src2(alusrc_sig? sign_out: rd_data2),
        .zero(zero_flag),
        .alu_res(alu_result)
    );
    
    wire [31:0] data_out;
    Data_mem data_uut(
        .clk(clk),
        .Addr(alu_result),
        .WD(rd_data2),
        .WE(memwrite_sig),
        .RD(data_out)
    );
     
    wire regdst_sig;
    wire regwrite_sig;
    wire [2:0] aluctrl_sig;
    wire alusrc_sig;
    wire memwrite_sig;
    wire memreg_sig;
    wire branch_sig;
    wire jmp_sig;
    
    control_unit ctr_uut(
       .opcode(inst_out[31:26]),
       .funct(inst_out[5:0]),
       .memtoreg(memreg_sig),
       .memwrite(memwrite_sig),
       .branch(branch_sig),
       .Alucontrol(aluctrl_sig),
       .Alusrc(alusrc_sig),
       .RegDst(regdst_sig),
       .RegWr(regwrite_sig),
       .jmp(jmp_sig)
    );
    
endmodule
