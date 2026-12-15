module encoder_8to3_with_invalid_flag (
    input [7:0] d,
    output reg [2:0] Y,
    output invalid
);

assign invalid = (~|d) | (|(d & (d - 1'b1)));

integer i;

always @ (*) begin
    Y = 3'b000;
    if (!invalid) begin
        for (i = 0 ; i < 8 ; i = i + 1) begin
            if (d[i]) 
                Y = i;
        end
    end
end
endmodule

