`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2026 06:33:43 AM
// Design Name: 
// Module Name: Top_tb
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


module Top_tb();
logic in0;
logic in1;
logic in2;
logic in3;
logic [1:0] sel;
logic [3:0] data;
logic out0;
logic out1;
logic out2;
logic out3;

initial begin
    in0=0;
    #25 
    in0=1;
    #20
    in0=0;
    #10
    in0=1;
end
initial begin
    in1=0;
    #25
    in1=1;
end
initial begin
    in2=0;
    #25 
    in2=1;
    #20
    in2=0;
end
initial begin
    in3=0;
    #25 
    in3=1;
    #20
    in3=0;
    #10
    in3=1;
end
initial begin
    sel=0;
    #10
    sel=1;
    #10
    sel=2;
    #5 
    sel=3;
    #5 
    sel=2;
    #5 
    sel=0;
end
initial begin
    data=0;
    #10
    data=1;
    #10
    data=2;
    #5 
    data=3;
    #5 
    data=4;
    #5 
    data=5;
    #5 
    data=6;
    #5 
    data=7;
    #5 
    data=0;
end
initial #100 $stop();

Top dut(.*);
endmodule
