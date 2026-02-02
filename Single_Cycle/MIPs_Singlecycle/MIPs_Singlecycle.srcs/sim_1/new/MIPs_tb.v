`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/03/2026 12:23:39 AM
// Design Name: 
// Module Name: MIPs_tb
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


module MIPs_tb(

    );
    
    //1- Declare local reg and wire
        reg clk;
        reg rst;
        
    
    //2- Instantiate the module under test
        MIPs uut(
            .clk(clk),
            .reset(rst)
        );
    
    //3- Generate general stimuli 
        localparam T = 20;
        
        always begin
            clk = 1'b0;
            #(T/2);
            clk = 1'b1;
            #(T/2);
        end
    
    initial begin
        rst = 1'b0;
        #30 
        rst = 1'b1;
    end
    
    
    
endmodule
