`timescale 1ns / 1ps
module Demux4(
    input logic in,
    input logic [1:0] sel,
    output logic out0,
    output logic out1,
    output logic out2,
    output logic out3
    );
always_comb begin 
    case(sel)
    2'd0: out0=in;
    2'd1: out1=in;
    2'd2: out2=in;
    2'd3: out3=in;
    endcase
end
endmodule
