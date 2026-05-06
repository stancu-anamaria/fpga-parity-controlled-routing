`timescale 1ns / 1ps
module Parity_calc(
    input logic [3:0] in,
    output logic out
    );
always_comb begin
    if(in%2==0)
    begin 
        out=0;
    end
    else 
    begin 
        out=1;
    end
end
endmodule
