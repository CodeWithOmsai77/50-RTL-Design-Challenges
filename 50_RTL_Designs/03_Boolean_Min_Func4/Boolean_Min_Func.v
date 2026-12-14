`timescale 1ns / 1ps

module Boolean_Min_Func (
    input [3:0] in,
    output f
);

wire B , D;

assign B = in[2];
assign D = in[0];
assign f = (B & D) | ((~B) & (~D));

endmodule 