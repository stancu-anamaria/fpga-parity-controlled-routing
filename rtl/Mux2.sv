`timescale 1ns / 1ps
module Mux2#(parameter data_size=1)
    (
    input logic [data_size-1:0] in0,
    input logic [data_size-1:0] in1,
    input logic sel,
    output logic [data_size-1:0] out
    );
always_comb begin 
    case(sel)
    1'd0: out=in0;
    1'd1: out=in1;
    endcase
end
endmodule
