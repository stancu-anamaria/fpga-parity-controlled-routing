`timescale 1ns / 1ps
module Top(
    input logic in0,
    input logic in1,
    input logic in2,
    input logic in3,
    input logic [1:0] sel,
    input logic [3:0] data,
    output logic out0,
    output logic out1,
    output logic out2,
    output logic out3
    );
logic out_mux4;
logic out_parity;
logic out_mux2;
MUX4 mux4(
    .in0(in0),
    .in1(in1),
    .in2(in2),
    .in3(in3),
    .sel(sel),
    .out(out_mux4));
Parity_calc parity(
    .in(data),
    .out(out_parity));
Mux2 #(.data_size(2))
     mux2 (
    .in0(~sel),
    .in1(sel),
    .sel(out_parity),
    .out(out_mux2));
Demux4 demux4(
    .in(out_mux4),
    .sel(out_mux2),
    .out0(out0),
    .out1(out1),
    .out2(out2),
    .out3(out3));
endmodule
