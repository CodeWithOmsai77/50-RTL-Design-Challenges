module decoder_2to4_with_en (
    input [1:0] I,
    input En,
    output [3:0] Y
);

assign Y = En ? (4'b0001 << I) : 4'b0000;
endmodule