module pri_enc (
    input [7:0] d,
    output reg [2:0] Y,
    output valid
);

assign valid = |d ;

integer i;

always @ (*) begin
    if (valid == 1'b1) begin
        Y[2] = d[7] | d[6] | d[5] | d[4];
        Y[1] = d[7] | d[6] | (~d[5] & ~d[4] & (d[3] | d[2]));
        Y[0] = d[7] | (~d[6] & d[5]) | (~d[6] & ~d[4] & d[3]) | (~d[6] & ~d[4] & ~d[2] & d[1]);
    end
    else begin
        Y = 3'b000;
end
end
endmodule