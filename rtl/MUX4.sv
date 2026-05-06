`timescale 1ns / 1ps
module MUX4(
    input logic in0,
    input logic in1,
    input logic in2,
    input logic in3,
    input logic [1:0] sel,
    output logic out
    );
logic out0;
logic out1;
Mux2 mux0(
    .in0(in0),
    .in1(in1),
    .sel(sel[0]),
    .out(out0));
Mux2 mux1(
    .in0(in2),
    .in1(in3),
    .sel(sel[0]),
    .out(out1));
Mux2 mux2(
    .in0(out0),
    .in1(out1),
    .sel(sel[1]),
    .out(out));
endmodule
